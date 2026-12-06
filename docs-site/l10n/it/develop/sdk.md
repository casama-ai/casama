# SDK Dart

`casama_sdk` è la libreria Dart e Flutter per Casama. Ti dà un client tipizzato per l'intera [API HTTP](/develop/api), l'accesso con rinnovo automatico del token e `watchRun`, che segue in streaming l'esecuzione di un bot in diretta e si riprende dalle connessioni interrotte. La [CLI](/develop/cli) è costruita su di essa.

Il client tipizzato viene da un pacchetto separato, `casama_api`, generato dal documento OpenAPI dell'API. `casama_sdk` lo riesporta, quindi con un solo import hai tutto.

## Installazione

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Richiede Dart 3.13 o successivo. Tieni la versione dell'SDK allineata all'`api_version` del tuo server (da `GET /v1/config`): il client è generato dalle route di quella versione del server.

::: details Usare invece un clone del repository
Per compilare con modifiche non ancora rilasciate, fai puntare entrambi i pacchetti a un clone con `dependency_overrides`, come fa l'app di esempio:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Collegati e accedi

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` carica la [configurazione pubblica](/develop/api#public-configuration) del server (`casama.config`), che indica dove accedere. Da lì, ogni chiamata all'API porta con sé il tuo token di accesso, e il client lo rinnova un minuto prima che scada.

| Membro | Cosa fa |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Si collega a un server. Passa `config` se ce l'hai già, per risparmiare una richiesta. |
| `signIn(email, password)` | Accede con email e password; restituisce una `AuthSession` |
| `signUp(email, password)` | Crea un account. Restituisce `null` quando il server invia prima un'email di conferma. Aggiunge una prova di iscrizione quando il server la richiede. |
| `signOut()` | Dimentica la sessione |
| `currentSession()` | La sessione, rinnovata se sta per scadere, oppure `null` |
| `config` | La `PublicConfig` del server: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | L'`AuthClient` di livello più basso: codici magic link (`sendMagicLink`, `verifyEmailOtp`), accesso in due passaggi (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | La `CasamaApi` generata, e `api.dio` per le richieste dirette |

### Conservare la sessione

Per impostazione predefinita la sessione vive in memoria, quindi il tuo programma accede ogni volta che parte. Passa un `SessionStore` per conservarla:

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

L'SDK ha anche `MemorySessionStore` (il predefinito) e `CallbackSessionStore`, che legge la sessione da un'altra libreria di autenticazione. Un'app Flutter che usa già `supabase_flutter` può passare la propria sessione in questo modo e lasciare il rinnovo a quella libreria.

## Spazi di lavoro e bot

Il client ha una proprietà per ogni area dell'API, con il nome dei tag del riferimento: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` e altre. Alcuni nomi sono diversi dal tag: `signInCodes` (il tag `auth`, codici da scansionare per accedere), `casamaLink` (`casama-link`), `imports` (`import`) e `localComputer` (`local computer`). Le aree senza una proprietà, come `webhooks` e `gallery`, si trovano nel client generato: `casama.api.getWebhooksApi()`.

Ogni metodo restituisce una `Response` di Dio; il corpo interpretato è in `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Crea un bot con una chiave del modello:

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

## Inviare un messaggio e seguire l'esecuzione in streaming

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

- **Prima recupera.** Chiede gli eventi successivi a `afterSeq`, così ricevi tutto ciò che è già successo, poi gli eventi in diretta man mano che arrivano.
- **In ordine, una volta sola.** Gli eventi arrivano rigorosamente per `seq`, senza duplicati.
- **Si riconnette.** Se la connessione cade, si riconnette con backoff (250 ms, raddoppiando fino a 8 secondi) e riprende dopo l'ultimo evento consegnato. Dopo `maxRetries` errori di fila, lo stream termina con l'errore. Gli errori del client (4xx, tranne 408 e 429) lo terminano subito.
- **Termina con l'esecuzione.** Lo stream si chiude dopo `run.completed`, `run.failed` o `run.cancelled`.

Per riprendere a seguire più tardi, ad esempio dopo il riavvio del programma, passa come `afterSeq` l'ultimo `seq` elaborato.

### Tipi di evento di esecuzione

Ogni evento è un `RunEventItem`, una classe sealed con una sottoclasse per ogni tipo di evento, così `switch` può verificare che li hai gestiti tutti. Ogni elemento ha `seq`, `type`, `runId`, l'`envelope` grezza e, per i tipi noti, un `event` tipizzato il cui `payload` contiene i campi.

| Classe | Tipo di evento |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Un tipo che questa versione dell'SDK non conosce |

Ci sono classi anche per gli altri tipi (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Un server più recente può inviare tipi che un SDK più vecchio non conosce; arrivano come `UnknownRunEventItem` invece di bloccare la tua app. La [pagina dell'API HTTP](/develop/api#event-types) descrive ogni tipo.

### La tua fonte di eventi

`RunEventBuffer` è la logica di ordinamento dietro `watchRun`: passagli eventi da qualsiasi fonte (una sottoscrizione Realtime, una pagina di `GET /v1/runs/{id}/events`) e li rilascia in ordine di `seq`, senza duplicati. `addAll` accetta un elenco, ad esempio una pagina di eventi da recuperare. `hasGap` ti dice quando manca un evento e dovresti recuperare il buco.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Approvazioni

Quando il bot ha bisogno che una persona approvi un passaggio, ricevi un `ApprovalRequestedItem`. Approvalo o rifiutalo, e l'esecuzione va avanti:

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

Imposta `alwaysAllow: true` per non chiedere più per quello strumento con quel bot. Un rifiuto fa fallire solo quel passaggio. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` elenca tutto ciò che è in attesa. Vedi [Autonomia e approvazioni](/guide/autonomy).

## Annullare un'esecuzione

```dart
await casama.runs.cancelRun(id: runId);
```

L'esecuzione si ferma entro circa due secondi e `watchRun` termina con un `RunCancelledItem`.

## Errori

Le chiamate all'API lanciano una `DioException` di Dio. `problemOf` la trasforma nei [problem details](/develop/api#errors) dell'API, con un `code` stabile:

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

Gli errori di accesso lanciano `AuthException`, con il `message` e lo `statusCode` del server di autenticazione.

## Altri helper

| Metodo | Cosa fa |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Carica un file sul computer di un bot |
| `downloadComputerFile(computerId, path)` | Scarica un file come byte |
| `terminalEndpoint(computerId, {cols, rows})` | L'URL WebSocket e le intestazioni per un terminale interattivo |
| `transcribe(botId, audio, {mime, language})` | Trasforma una registrazione vocale in testo con la chiave di trascrizione vocale dello spazio di lavoro |

Siti e domini (D-329) sono API generate come le altre: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) e `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` e, per i domini acquistati, `listDomainRecords`, `addDomainRecord`, `renewDomain` e gli altri). Vedi [Siti e domini](/guide/sites-and-domains).

I [pacchetti](/develop/packs) sono `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` e `listGalleryPacks`.

Altre due librerie richiedono `dart:io`, quindi sono import separati e non funzionano sul web:

- `package:casama_sdk/chatgpt_sign_in.dart` contiene `signInWithChatGpt`, che collega un piano ChatGPT tramite il browser, come fa `casama credential chatgpt`. Resta in ascolto su una porta di loopback in attesa del ritorno dall'accesso e rinuncia dopo `timeout` (predefinito 10 minuti). I token restano sul server. OpenAI rifiuta il codice del primo accesso di una persona su un server (il server risponde `chatgpt_sign_in_retry`), quindi la funzione avvia da sola un secondo accesso e rimanda la stessa scheda del browser a OpenAI, una volta; qualsiasi altro errore viene lanciato così com'è arrivato.
- `package:casama_sdk/casama_link.dart` è Casama Link per un server self-hosted, la parte che `casama selfhost remote` e l'app desktop hanno in comune: `CasamaLinkClient` per le chiamate a Casama Cloud, e `RemoteAccessSetup`, che collega un server e attiva o disattiva l'accesso remoto per lo stack in una cartella. Vedi [Usare il tuo server sul telefono](/self-hosting/remote-access).

## L'app di esempio

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) è un piccolo programma esterno che dipende da `casama_sdk` come farebbe la tua app. Si iscrive (o accede), crea uno spazio di lavoro, aggiunge una chiave OpenRouter, crea un bot, invia un messaggio e segue l'esecuzione in streaming:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` vale per impostazione predefinita `http://localhost:8787`, un server in esecuzione sulla tua macchina. `--model` sceglie il modello; senza, si usa quello predefinito del server per le chiavi OpenRouter.

Il pacchetto ha anche un esempio più breve in `dart/casama_sdk/example/example.dart`: invia un messaggio a una conversazione esistente e stampa la risposta.

## Vedi anche

- [API HTTP](/develop/api): autenticazione, errori e protocollo degli eventi
- [Riferimento dell'API](/api/): ogni endpoint, che corrisponde uno a uno ai metodi del client
- [CLI](/develop/cli): costruita su questo SDK
- [Autonomia e approvazioni](/guide/autonomy)
