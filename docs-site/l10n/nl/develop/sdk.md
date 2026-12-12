# Dart-SDK

`casama_sdk` is de Dart- en Flutter-bibliotheek voor Casama. Het geeft je een getypeerde client voor de hele [HTTP-API](/develop/api), inloggen met automatische tokenvernieuwing, en `watchRun`, dat de uitvoering van een bot live streamt en herstelt van onderbroken verbindingen. De [CLI](/develop/cli) is erop gebouwd.

De getypeerde client komt uit een aparte package, `casama_api`, gegenereerd uit het OpenAPI-document van de API. `casama_sdk` exporteert die opnieuw, dus één import geeft je alles.

## Installeren

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Het vereist Dart 3.13 of nieuwer. Houd de versie van de SDK gelijk aan de `api_version` van je server (uit `GET /v1/config`): de client wordt gegenereerd uit de routes van die serverversie.

::: details In plaats daarvan een kloon van de repository gebruiken
Om te bouwen tegen niet-uitgebrachte wijzigingen wijs je beide packages met `dependency_overrides` naar een kloon, zoals de voorbeeldapp doet:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Verbinden en inloggen

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` laadt de [openbare configuratie](/develop/api#public-configuration) (`casama.config`) van de server, die zegt waar je inlogt. Daarna draagt elke API-aanroep je toegangstoken, en ververst de client het een minuut voordat het verloopt.

| Lid | Wat het doet |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Verbind met een server. Geef `config` mee als je die al hebt, om een verzoek te besparen. |
| `signIn(email, password)` | Log in met e-mail en wachtwoord; geeft een `AuthSession` terug |
| `signUp(email, password)` | Maak een account aan. Geeft `null` terug als de server eerst een bevestigingsmail stuurt. Voegt een aanmeldbewijs toe als de server erom vraagt. |
| `signOut()` | Vergeet de sessie |
| `currentSession()` | De sessie, ververst als hij bijna verloopt, of `null` |
| `config` | De `PublicConfig` van de server: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | De `AuthClient` van lager niveau: magic-linkcodes (`sendMagicLink`, `verifyEmailOtp`), inloggen in twee stappen (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | De gegenereerde `CasamaApi`, en `api.dio` voor ruwe verzoeken |

### De sessie bewaren

Standaard leeft de sessie in het geheugen, dus je programma logt elke keer in als het start. Geef een `SessionStore` mee om hem te bewaren:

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

De SDK heeft ook `MemorySessionStore` (de standaard) en `CallbackSessionStore`, die de sessie uit een andere auth-bibliotheek leest. Een Flutter-app die al `supabase_flutter` gebruikt, kan zijn sessie zo overdragen en die bibliotheek hem laten verversen.

## Werkruimtes en bots

De client heeft één property per API-gebied, genoemd naar de tags van de referentie: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` en meer. Een paar namen verschillen van hun tag: `signInCodes` (de `auth`-tag, scan-om-in-te-loggen-codes), `casamaLink` (`casama-link`), `imports` (`import`) en `localComputer` (`local computer`). Gebieden zonder property, zoals `webhooks` en `gallery`, staan op de gegenereerde client: `casama.api.getWebhooksApi()`.

Elke methode geeft een Dio-`Response` terug; de geparseerde body staat in `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Maak een bot met een modelsleutel:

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

## Stuur een bericht en stream de uitvoering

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

- **Eerst bijpraten.** Het vraagt om gebeurtenissen na `afterSeq`, dus je krijgt alles wat al is gebeurd, daarna live gebeurtenissen zodra ze komen.
- **In volgorde, één keer.** Gebeurtenissen komen strikt op `seq` binnen, met duplicaten weggelaten.
- **Opnieuw verbinden.** Als de verbinding wegvalt, verbindt het opnieuw met backoff (250 ms, verdubbelend tot 8 seconden) en gaat verder na de laatste gebeurtenis die het heeft afgeleverd. Na `maxRetries` mislukkingen op rij eindigt de stream met de fout. Clientfouten (4xx, behalve 408 en 429) beëindigen hem meteen.
- **Eindigt met de uitvoering.** De stream sluit na `run.completed`, `run.failed` of `run.cancelled`.

Om later verder te kijken, bijvoorbeeld nadat je programma opnieuw is gestart, geef je de laatste `seq` die je hebt verwerkt mee als `afterSeq`.

### Typen uitvoeringsgebeurtenissen

Elke gebeurtenis is een `RunEventItem`, een sealed class met één subklasse per gebeurtenistype, zodat `switch` kan controleren of je ze allemaal hebt afgehandeld. Elk item heeft `seq`, `type`, `runId`, de ruwe `envelope` en, voor bekende typen, een getypeerde `event` waarvan `payload` de velden bevat.

| Klasse | Gebeurtenistype |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Een type dat deze SDK-versie niet kent |

Er zijn ook klassen voor de andere typen (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Een nieuwere server kan typen sturen die een oudere SDK niet kent; ze komen binnen als `UnknownRunEventItem` in plaats van je app te breken. De [pagina over de HTTP-API](/develop/api#event-types) beschrijft elk type.

### Je eigen gebeurtenisbron

`RunEventBuffer` is de ordeningslogica achter `watchRun`: voer er gebeurtenissen uit elke bron aan (een Realtime-abonnement, een pagina uit `GET /v1/runs/{id}/events`) en het geeft ze vrij in `seq`-volgorde met duplicaten weggelaten. `addAll` neemt een lijst, zoals een pagina met inhaalgebeurtenissen. `hasGap` vertelt je wanneer er een gebeurtenis ontbreekt en je het gat moet ophalen.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Goedkeuringen

Als de bot een persoon nodig heeft om een stap goed te keuren, krijg je een `ApprovalRequestedItem`. Keur het goed of weiger het, en de uitvoering gaat verder:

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

Zet `alwaysAllow: true` om niet meer te vragen over die tool voor die bot. Weigeren laat alleen die stap mislukken. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` toont alles wat wacht. Zie [Autonomie en goedkeuringen](/guide/autonomy).

## Een uitvoering annuleren

```dart
await casama.runs.cancelRun(id: runId);
```

De uitvoering stopt binnen ongeveer twee seconden en `watchRun` eindigt met een `RunCancelledItem`.

## Fouten

API-aanroepen gooien de `DioException` van Dio. `problemOf` zet die om in de [probleemdetails](/develop/api#errors) van de API, met een stabiele `code`:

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

Inlogfouten gooien `AuthException`, met de `message` en `statusCode` van de authserver.

## Andere hulpfuncties

| Methode | Wat het doet |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Een bestand uploaden naar de computer van een bot |
| `downloadComputerFile(computerId, path)` | Een bestand als bytes downloaden |
| `terminalEndpoint(computerId, {cols, rows})` | De WebSocket-URL en headers voor een interactieve terminal |
| `transcribe(botId, audio, {mime, language})` | Een spraakopname omzetten in tekst met de spraak-naar-tekst-sleutel van de werkruimte |

Sites en domeinen (D-329) zijn gegenereerde API's zoals de rest: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) en `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, en voor gekochte domeinen `listDomainRecords`, `addDomainRecord`, `renewDomain` en de rest). Zie [Sites en domeinen](/guide/sites-and-domains).

[Pakketten](/develop/packs) zijn `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` en `listGalleryPacks`.

Nog twee bibliotheken hebben `dart:io` nodig, dus het zijn aparte imports en ze werken niet op het web:

- `package:casama_sdk/chatgpt_sign_in.dart` heeft `signInWithChatGpt`, dat een ChatGPT-abonnement via de browser koppelt, zoals `casama credential chatgpt` doet. Het luistert op een loopback-poort tot het inloggen terugkomt en geeft op na `timeout` (standaard 10 minuten). De tokens blijven op de server. OpenAI weigert de code van de eerste aanmelding van een persoon op een server (de server antwoordt `chatgpt_sign_in_retry`), dus de functie start zelf een tweede aanmelding en stuurt hetzelfde browsertabblad één keer terug naar OpenAI; al het andere wordt gegooid zoals het kwam.
- `package:casama_sdk/casama_link.dart` is Casama Link voor een zelf gehoste server, het deel dat `casama selfhost remote` en de desktopapp delen: `CasamaLinkClient` voor de aanroepen naar Casama Cloud, en `RemoteAccessSetup`, dat een server koppelt en toegang op afstand aan- of uitzet voor de stack in een map. Zie [Je server gebruiken op je telefoon](/self-hosting/remote-access).

## De voorbeeldapp

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) is een klein extern programma dat van `casama_sdk` afhangt zoals jouw app dat zou doen. Het meldt zich aan (of in), maakt een werkruimte, voegt een OpenRouter-sleutel toe, maakt een bot, stuurt één bericht en streamt de uitvoering:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` is standaard `http://localhost:8787`, een server die op je machine draait. `--model` kiest het model; zonder die optie geldt de standaard van de server voor OpenRouter-sleutels.

De package heeft ook een korter voorbeeld in `dart/casama_sdk/example/example.dart`: stuur een bericht naar een bestaand gesprek en druk het antwoord af.

## Gerelateerd

- [HTTP-API](/develop/api): authenticatie, fouten en het gebeurtenisprotocol
- [API-referentie](/api/): elk endpoint, dat één op één overeenkomt met de methoden van de client
- [CLI](/develop/cli): gebouwd op deze SDK
- [Autonomie en goedkeuringen](/guide/autonomy)
