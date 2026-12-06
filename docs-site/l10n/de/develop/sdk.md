# Dart SDK

`casama_sdk` ist die Dart- und Flutter-Bibliothek für Casama. Sie bietet einen typisierten Client für die gesamte [HTTP-API](/develop/api), Anmeldung mit automatischer Token-Erneuerung und `watchRun`, das den Durchlauf eines Bots live streamt und sich nach Verbindungsabbrüchen erholt. Die [CLI](/develop/cli) baut darauf auf.

Der typisierte Client stammt aus einem separaten Paket, `casama_api`, das aus dem OpenAPI-Dokument der API erzeugt wird. `casama_sdk` exportiert es erneut, ein Import gibt dir also alles.

## Installation

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Es braucht Dart 3.13 oder neuer. Halte die Version des SDK im Gleichschritt mit der `api_version` deines Servers (aus `GET /v1/config`): Der Client wird aus den Routen dieser Serverversion erzeugt.

::: details Stattdessen einen Klon des Repositorys nutzen
Um gegen unveröffentlichte Änderungen zu bauen, richte beide Pakete mit `dependency_overrides` auf einen Klon aus, wie es die Beispiel-App tut:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Verbinden und anmelden

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` lädt die [öffentliche Konfiguration](/develop/api#public-configuration) des Servers (`casama.config`), die sagt, wo man sich anmeldet. Danach trägt jeder API-Aufruf dein Zugriffstoken, und der Client erneuert es eine Minute vor Ablauf.

| Member | Was es tut |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Mit einem Server verbinden. Übergib `config`, wenn du sie schon hast, um eine Anfrage zu sparen. |
| `signIn(email, password)` | Mit E-Mail und Passwort anmelden; gibt eine `AuthSession` zurück |
| `signUp(email, password)` | Ein Konto erstellen. Gibt `null` zurück, wenn der Server zuerst eine Bestätigungs-E-Mail schickt. Fügt einen Registrierungsnachweis hinzu, wenn der Server danach fragt. |
| `signOut()` | Die Sitzung vergessen |
| `currentSession()` | Die Sitzung, erneuert, falls sie bald abläuft, oder `null` |
| `config` | Die `PublicConfig` des Servers: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, … |
| `auth` | Der tiefer liegende `AuthClient`: Magic-Link-Codes (`sendMagicLink`, `verifyEmailOtp`), zweistufige Anmeldung (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | Die erzeugte `CasamaApi` und `api.dio` für rohe Anfragen |

### Die Sitzung behalten

Standardmäßig liegt die Sitzung im Arbeitsspeicher; dein Programm meldet sich also bei jedem Start neu an. Übergib einen `SessionStore`, um sie zu behalten:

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

Das SDK hat außerdem `MemorySessionStore` (der Standard) und `CallbackSessionStore`, der die Sitzung aus einer anderen Auth-Bibliothek liest. Eine Flutter-App, die bereits `supabase_flutter` nutzt, kann ihre Sitzung so übergeben und diese Bibliothek das Erneuern übernehmen lassen.

## Workspaces und Bots

Der Client hat eine Eigenschaft pro API-Bereich, benannt nach den Tags der Referenz: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` und weitere. Einige Namen weichen von ihrem Tag ab: `signInCodes` (der Tag `auth`, Codes zum Anmelden per Scan), `casamaLink` (`casama-link`), `imports` (`import`) und `localComputer` (`local computer`). Bereiche ohne Eigenschaft, etwa `webhooks` und `gallery`, liegen im erzeugten Client: `casama.api.getWebhooksApi()`.

Jede Methode gibt eine Dio-`Response` zurück; der geparste Body steht in `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Einen Bot mit einem Modellschlüssel erstellen:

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

## Eine Nachricht senden und den Durchlauf streamen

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

- **Erst nachholen.** Es fragt Ereignisse nach `afterSeq` ab; du bekommst also alles, was schon passiert ist, und danach Live-Ereignisse, sobald sie kommen.
- **Geordnet und einmalig.** Ereignisse kommen streng nach `seq`, Duplikate werden verworfen.
- **Neu verbinden.** Bricht die Verbindung ab, verbindet es sich mit Backoff neu (250 ms, verdoppelt bis 8 Sekunden) und macht nach dem letzten gelieferten Ereignis weiter. Nach `maxRetries` Fehlschlägen in Folge endet der Stream mit dem Fehler. Client-Fehler (4xx, außer 408 und 429) beenden ihn sofort.
- **Endet mit dem Durchlauf.** Der Stream schließt nach `run.completed`, `run.failed` oder `run.cancelled`.

Um später weiter zu verfolgen, etwa nach einem Neustart deines Programms, übergib die letzte verarbeitete `seq` als `afterSeq`.

### Typen von Durchlauf-Ereignissen

Jedes Ereignis ist ein `RunEventItem`, eine Sealed Class mit einer Unterklasse pro Ereignistyp; `switch` kann also prüfen, ob du alle behandelt hast. Jedes Item hat `seq`, `type`, `runId`, den rohen `envelope` und bei bekannten Typen ein typisiertes `event`, dessen `payload` die Felder enthält.

| Klasse | Ereignistyp |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Ein Typ, den diese SDK-Version nicht kennt |

Für die anderen Typen gibt es ebenfalls Klassen (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, …). Ein neuerer Server kann Typen senden, die ein älteres SDK nicht kennt; sie kommen als `UnknownRunEventItem` an, statt deine App kaputtzumachen. Die [Seite zur HTTP-API](/develop/api#event-types) beschreibt jeden Typ.

### Deine eigene Ereignisquelle

`RunEventBuffer` ist die Ordnungslogik hinter `watchRun`: Füttere ihn mit Ereignissen aus beliebiger Quelle (einem Realtime-Abo, einer Seite aus `GET /v1/runs/{id}/events`), und er gibt sie in `seq`-Reihenfolge ohne Duplikate weiter. `addAll` nimmt eine Liste, etwa eine Seite nachgeholter Ereignisse. `hasGap` sagt dir, wenn ein Ereignis fehlt und du die Lücke abrufen solltest.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Freigaben

Braucht der Bot die Freigabe einer Person für einen Schritt, bekommst du ein `ApprovalRequestedItem`. Gib es frei oder lehne es ab, und der Durchlauf geht weiter:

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

Setze `alwaysAllow: true`, damit für dieses Tool bei diesem Bot nicht mehr gefragt wird. Eine Ablehnung lässt nur diesen Schritt scheitern. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` listet alles, was wartet. Siehe [Autonomie und Freigaben](/guide/autonomy).

## Einen Durchlauf abbrechen

```dart
await casama.runs.cancelRun(id: runId);
```

Der Durchlauf stoppt innerhalb von etwa zwei Sekunden, und `watchRun` endet mit einem `RunCancelledItem`.

## Fehler

API-Aufrufe werfen die `DioException` von Dio. `problemOf` macht daraus die [Problem Details](/develop/api#errors) der API, mit einem stabilen `code`:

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

Fehler bei der Anmeldung werfen `AuthException`, mit `message` und `statusCode` des Auth-Servers.

## Weitere Helfer

| Methode | Was sie tut |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Eine Datei auf den Computer eines Bots hochladen |
| `downloadComputerFile(computerId, path)` | Eine Datei als Bytes herunterladen |
| `terminalEndpoint(computerId, {cols, rows})` | Die WebSocket-URL und die Header für ein interaktives Terminal |
| `transcribe(botId, audio, {mime, language})` | Eine Sprachaufnahme mit dem Spracherkennungs-Schlüssel des Workspace in Text umwandeln |

Websites und Domains (D-329) sind erzeugte APIs wie alle anderen: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) und `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` und für gekaufte Domains `listDomainRecords`, `addDomainRecord`, `renewDomain` und die übrigen). Siehe [Websites und Domains](/guide/sites-and-domains).

[Pakete](/develop/packs) sind `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` und `listGalleryPacks`.

Zwei weitere Bibliotheken brauchen `dart:io`; sie sind daher separate Imports und funktionieren nicht im Web:

- `package:casama_sdk/chatgpt_sign_in.dart` hat `signInWithChatGpt`, das ein ChatGPT-Abo über den Browser verbindet, so wie `casama credential chatgpt`. Es lauscht auf einem Loopback-Port, bis die Anmeldung zurückkommt, und gibt nach `timeout` auf (Standard 10 Minuten). Die Tokens bleiben auf dem Server. OpenAI lehnt den Code der ersten Anmeldung einer Person auf einem Server ab (der Server antwortet mit `chatgpt_sign_in_retry`); die Funktion startet daher selbst eine zweite Anmeldung und schickt denselben Browser-Tab einmal zurück zu OpenAI. Alles andere wird so geworfen, wie es kam.
- `package:casama_sdk/casama_link.dart` ist Casama Link für einen selbst gehosteten Server, der Teil, den `casama selfhost remote` und die Desktop-App gemeinsam nutzen: `CasamaLinkClient` für die Aufrufe an Casama Cloud und `RemoteAccessSetup`, das einen Server verknüpft und den Fernzugriff für den Stack in einem Ordner ein- oder ausschaltet. Siehe [Deinen Server auf dem Smartphone nutzen](/self-hosting/remote-access).

## Die Beispiel-App

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) ist ein kleines externes Programm, das so von `casama_sdk` abhängt, wie es deine App tun würde. Es registriert sich (oder meldet sich an), erstellt einen Workspace, fügt einen OpenRouter-Schlüssel hinzu, erstellt einen Bot, sendet eine Nachricht und streamt den Durchlauf:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` ist standardmäßig `http://localhost:8787`, ein Server auf deinem Rechner. `--model` wählt das Modell; ohne die Option der Server-Standard für OpenRouter-Schlüssel.

Das Paket hat außerdem ein kürzeres Beispiel in `dart/casama_sdk/example/example.dart`: eine Nachricht an eine bestehende Unterhaltung senden und die Antwort ausgeben.

## Siehe auch

- [HTTP-API](/develop/api): Authentifizierung, Fehler und das Ereignisprotokoll
- [API-Referenz](/api/): jeder Endpunkt, eins zu eins den Methoden des Clients zugeordnet
- [CLI](/develop/cli): baut auf diesem SDK auf
- [Autonomie und Freigaben](/guide/autonomy)
