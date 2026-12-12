# Dart SDK

`casama_sdk` to biblioteka Dart i Flutter dla Casama. Daje typowanego klienta całego [API HTTP](/develop/api), logowanie z automatycznym odświeżaniem tokenu oraz `watchRun`, który na żywo strumieniuje uruchomienie bota i odzyskuje się po zerwanych połączeniach. Na niej zbudowano [CLI](/develop/cli).

Typowany klient pochodzi z osobnego pakietu, `casama_api`, wygenerowanego z dokumentu OpenAPI tego API. `casama_sdk` go re-eksportuje, więc jeden import daje wszystko.

## Instalacja

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Wymaga Dart 3.13 lub nowszego. Utrzymuj wersję SDK zgodną z `api_version` Twojego serwera (z `GET /v1/config`): klient jest generowany z tras tej wersji serwera.

::: details Użycie sklonowanego repozytorium
Żeby budować na niewydanych zmianach, wskaż oba pakiety na klon przez `dependency_overrides`, tak jak robi to przykładowa aplikacja:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Połączenie i logowanie

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` wczytuje [publiczną konfigurację](/develop/api#public-configuration) serwera (`casama.config`), która mówi, gdzie się logować. Potem każde wywołanie API niesie Twój token dostępu, a klient odświeża go minutę przed wygaśnięciem.

| Element | Co robi |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Łączy z serwerem. Podaj `config`, jeśli już go masz, żeby zaoszczędzić jedno żądanie. |
| `signIn(email, password)` | Loguje e-mailem i hasłem; zwraca `AuthSession` |
| `signUp(email, password)` | Tworzy konto. Zwraca `null`, gdy serwer najpierw wysyła e-mail z potwierdzeniem. Dodaje dowód rejestracji, gdy serwer o niego prosi. |
| `signOut()` | Zapomina sesję |
| `currentSession()` | Sesja, odświeżona, jeśli zaraz wygaśnie, albo `null` |
| `config` | `PublicConfig` serwera: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | Niższopoziomowy `AuthClient`: kody z magicznych linków (`sendMagicLink`, `verifyEmailOtp`), dwuetapowe logowanie (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | Wygenerowany `CasamaApi` oraz `api.dio` do surowych żądań |

### Zachowanie sesji

Domyślnie sesja żyje w pamięci, więc program loguje się przy każdym starcie. Przekaż `SessionStore`, żeby ją zachować:

```dart
class FileStore implements SessionStore {
  FileStore(this.file);
  final File file;

  @override
  Future<AuthSession?> load() async => file.existsSync()
      ? AuthSession.fromAuthResponse(jsonDecode(file.readAsStringSync()))
      : null;

  @override
  Future<void> save(AuthSession s) async => file.writeAsStringSync(jsonEncode(s.toJson()));

  @override
  Future<void> clear() async {
    if (file.existsSync()) file.deleteSync();
  }
}

final casama = await CasamaClient.connect(url, sessions: FileStore(File('session.json')));
```

SDK ma też `MemorySessionStore` (domyślny) i `CallbackSessionStore`, który odczytuje sesję z innej biblioteki uwierzytelniania. Aplikacja Flutter, która już używa `supabase_flutter`, może w ten sposób przekazać swoją sesję i pozwolić tej bibliotece ją odświeżać.

## Przestrzenie robocze i boty

Klient ma jedną właściwość na każdy obszar API, nazwaną od tagów dokumentacji: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` i inne. Kilka nazw różni się od tagu: `signInCodes` (tag `auth`, kody logowania przez skan), `casamaLink` (`casama-link`), `imports` (`import`) i `localComputer` (`local computer`). Obszary bez właściwości, takie jak `webhooks` i `gallery`, są w wygenerowanym kliencie: `casama.api.getWebhooksApi()`.

Każda metoda zwraca `Response` z Dio; sparsowana treść jest w `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Utwórz bota z kluczem modelu:

```dart
final key = (await casama.credentials.createCredential(
  createCredentialRequest: CreateCredentialRequest(
    orgId: org.id,
    provider: ProviderId.openrouter,
    label: 'Main',
    apiKey: openRouterKey,
  ),
)).data!;

final bot = (await casama.bots.createBot(
  createBotRequest: CreateBotRequest(
    orgId: org.id,
    name: 'Invoicer',
    personaMd: 'You chase unpaid invoices politely.',
    modelPolicy: ModelPolicy(
      primary: ModelChoice(
        credentialId: key.id,
        model: casama.config.defaultModels['openrouter']!,
      ),
    ),
  ),
)).data!;
```

## Wyślij wiadomość i strumieniuj uruchomienie

```dart
final conversation = (await casama.chat.createConversation(
  createConversationRequest: CreateConversationRequest(botId: bot.id),
)).data!;

final sent = (await casama.chat.sendMessage(
  id: conversation.id,
  sendMessageRequest: SendMessageRequest(text: 'Which invoices are overdue?'),
)).data!;

await for (final e in watchRun(casama, sent.runId)) {
  switch (e) {
    case MessageDeltaItem(:final event):
      stdout.write(event.payload.text);
    case ToolStartedItem(:final event):
      print('\n[tool] ${event.payload.tool}');
    case RunFailedItem(:final event):
      print('\nFailed: ${event.payload.message} (${event.payload.errorCode})');
    case RunCompletedItem():
      print('');
    default:
      break;
  }
}
```

### `watchRun`

```dart
Stream<RunEventItem> watchRun(CasamaClient client, String runId, {int afterSeq = 0, int maxRetries = 8})
```

- **Najpierw nadrabianie.** Prosi o zdarzenia po `afterSeq`, więc dostajesz wszystko, co już się wydarzyło, a potem zdarzenia na żywo, gdy się pojawiają.
- **W kolejności, raz.** Zdarzenia przychodzą ściśle według `seq`, a duplikaty są odrzucane.
- **Ponowne łączenie.** Gdy połączenie padnie, łączy się ponownie z narastającym odstępem (250 ms, podwajany do 8 sekund) i wznawia po ostatnim dostarczonym zdarzeniu. Po `maxRetries` kolejnych niepowodzeniach strumień kończy się błędem. Błędy klienta (4xx, poza 408 i 429) kończą go od razu.
- **Kończy się wraz z uruchomieniem.** Strumień zamyka się po `run.completed`, `run.failed` lub `run.cancelled`.

Żeby wznowić obserwowanie później, na przykład po restarcie programu, przekaż ostatnie przetworzone `seq` jako `afterSeq`.

### Typy zdarzeń uruchomienia

Każde zdarzenie to `RunEventItem`, klasa zapieczętowana (sealed) z jedną podklasą na typ zdarzenia, dzięki czemu `switch` może sprawdzić, czy obsłużyłeś wszystkie. Każdy element ma `seq`, `type`, `runId`, surową kopertę `envelope` oraz, dla znanych typów, typowane `event`, którego `payload` zawiera pola.

| Klasa | Typ zdarzenia |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Typ, którego ta wersja SDK nie zna |

Istnieją klasy także dla pozostałych typów (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Nowszy serwer może wysyłać typy, których starsze SDK nie zna; trafiają one jako `UnknownRunEventItem` zamiast psuć Twoją aplikację. Każdy typ opisuje [strona API HTTP](/develop/api#event-types).

### Własne źródło zdarzeń

`RunEventBuffer` to logika porządkowania stojąca za `watchRun`: podaj mu zdarzenia z dowolnego źródła (subskrypcji Realtime, strony z `GET /v1/runs/{id}/events`), a wyda je w kolejności `seq`, bez duplikatów. `addAll` przyjmuje listę, na przykład stronę zdarzeń do nadrobienia. `hasGap` mówi, kiedy brakuje zdarzenia i trzeba pobrać lukę.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Zatwierdzenia

Gdy bot potrzebuje, żeby człowiek zatwierdził krok, dostajesz `ApprovalRequestedItem`. Zatwierdź go lub odrzuć, a uruchomienie pójdzie dalej:

```dart
await for (final e in watchRun(casama, runId)) {
  if (e is ApprovalRequestedItem) {
    final p = e.event.payload;
    final ok = await askUser('Allow ${p.tool} (${p.risk.value} risk)?');
    await casama.approvals.decideApproval(
      id: p.approvalId,
      approvalDecisionRequest: ApprovalDecisionRequest(
        decision: ok
            ? ApprovalDecisionRequestDecisionEnum.approved
            : ApprovalDecisionRequestDecisionEnum.denied,
      ),
    );
  }
}
```

Ustaw `alwaysAllow: true`, żeby przestać pytać o to narzędzie dla tego bota. Odrzucenie przerywa tylko ten krok. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` wyświetla wszystko, co czeka. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

## Anulowanie uruchomienia

```dart
await casama.runs.cancelRun(id: runId);
```

Uruchomienie zatrzymuje się w ciągu około dwóch sekund, a `watchRun` kończy się z `RunCancelledItem`.

## Błędy

Wywołania API rzucają `DioException` z Dio. `problemOf` zamienia go na [szczegóły problemu](/develop/api#errors) z API, ze stabilnym `code`:

```dart
try {
  await casama.runs.cancelRun(id: runId);
} on DioException catch (e) {
  final problem = problemOf(e);
  if (problem?.code == 'run_finished') {
    print('Already done.');
  } else if (problem != null) {
    print('${problem.code}: ${problem.detail ?? problem.title}');
    for (final field in problem.errors ?? const []) {
      print('  ${field.path}: ${field.message}');
    }
  } else {
    rethrow; // a network error, not an API answer
  }
}
```

Błędy logowania rzucają `AuthException`, z `message` i `statusCode` serwera uwierzytelniania.

## Inne pomocniki

| Metoda | Co robi |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Wysyła plik na komputer bota |
| `downloadComputerFile(computerId, path)` | Pobiera plik jako bajty |
| `terminalEndpoint(computerId, {cols, rows})` | Adres WebSocket i nagłówki dla interaktywnego terminala |
| `transcribe(botId, audio, {mime, language})` | Zamienia nagranie głosu na tekst kluczem zamiany mowy na tekst przestrzeni roboczej |

Witryny i domeny (D-329) to generowane API jak pozostałe: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) oraz `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, a dla kupionych domen `listDomainRecords`, `addDomainRecord`, `renewDomain` i reszta). Zobacz [Witryny i domeny](/guide/sites-and-domains).

[Paczki](/develop/packs) to `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` i `listGalleryPacks`.

Dwie kolejne biblioteki wymagają `dart:io`, więc są osobnymi importami i nie działają w sieci (web):

- `package:casama_sdk/chatgpt_sign_in.dart` zawiera `signInWithChatGpt`, które łączy plan ChatGPT przez przeglądarkę, tak jak `casama credential chatgpt`. Nasłuchuje na porcie pętli zwrotnej, aż logowanie wróci, i rezygnuje po `timeout` (domyślnie 10 minut). Tokeny zostają na serwerze. OpenAI odrzuca kod z pierwszego logowania osoby na serwerze (serwer odpowiada `chatgpt_sign_in_retry`), więc funkcja sama rozpoczyna drugie logowanie i jednorazowo odsyła tę samą kartę przeglądarki do OpenAI; wszystko inne jest rzucane tak, jak przyszło.
- `package:casama_sdk/casama_link.dart` to Casama Link dla serwera na własnym sprzęcie, czyli część wspólna `casama selfhost remote` i aplikacji desktopowej: `CasamaLinkClient` do wywołań Casama Cloud oraz `RemoteAccessSetup`, który łączy serwer i włącza lub wyłącza zdalny dostęp dla stosu w danym folderze. Zobacz [Używaj swojego serwera na telefonie](/self-hosting/remote-access).

## Przykładowa aplikacja

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) to mały zewnętrzny program, który zależy od `casama_sdk` tak, jak zależałaby Twoja aplikacja. Rejestruje się (lub loguje), tworzy przestrzeń roboczą, dodaje klucz OpenRouter, tworzy bota, wysyła jedną wiadomość i strumieniuje uruchomienie:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` domyślnie wskazuje `http://localhost:8787`, serwer działający na Twoim komputerze. `--model` wybiera model; bez niego używany jest domyślny model serwera dla kluczy OpenRouter.

Pakiet ma też krótszy przykład w `dart/casama_sdk/example/example.dart`: wyślij wiadomość do istniejącej rozmowy i wypisz odpowiedź.

## Powiązane

- [API HTTP](/develop/api): uwierzytelnianie, błędy i protokół zdarzeń
- [Dokumentacja API](/api/): każdy endpoint, odpowiadający jeden do jednego metodom klienta
- [CLI](/develop/cli): zbudowane na tym SDK
- [Autonomia i zatwierdzenia](/guide/autonomy)
