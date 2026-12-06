# SDK de Dart

`casama_sdk` es la biblioteca de Dart y Flutter para Casama. Te da un cliente tipado para toda la [API HTTP](/develop/api), inicio de sesión con actualización automática del token y `watchRun`, que transmite en vivo la ejecución de un bot y se recupera de las conexiones caídas. La [CLI](/develop/cli) está construida sobre ella.

El cliente tipado viene de un paquete aparte, `casama_api`, generado a partir del documento OpenAPI de la API. `casama_sdk` lo reexporta, así que con una sola importación tienes todo.

## Instalar

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Necesita Dart 3.13 o posterior. Mantén la versión del SDK alineada con la `api_version` de tu servidor (de `GET /v1/config`): el cliente se genera a partir de las rutas de esa versión del servidor.

::: details Usar un clon del repositorio en su lugar
Para compilar con cambios no publicados, apunta ambos paquetes a un clon con `dependency_overrides`, como hace la app de ejemplo:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Conectar e iniciar sesión

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` carga la [configuración pública](/develop/api#public-configuration) del servidor (`casama.config`), que indica dónde iniciar sesión. A partir de ahí, cada llamada a la API lleva tu token de acceso, y el cliente lo actualiza un minuto antes de que caduque.

| Miembro | Qué hace |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Se conecta a un servidor. Pasa `config` si ya la tienes para ahorrarte una solicitud. |
| `signIn(email, password)` | Inicia sesión con correo y contraseña; devuelve un `AuthSession` |
| `signUp(email, password)` | Crea una cuenta. Devuelve `null` cuando el servidor envía primero un correo de confirmación. Agrega una prueba de registro cuando el servidor la pide. |
| `signOut()` | Olvida la sesión |
| `currentSession()` | La sesión, actualizada si está a punto de caducar, o `null` |
| `config` | El `PublicConfig` del servidor: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | El `AuthClient` de nivel más bajo: códigos de enlace mágico (`sendMagicLink`, `verifyEmailOtp`), inicio de sesión en dos pasos (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | El `CasamaApi` generado, y `api.dio` para solicitudes directas |

### Conservar la sesión

Por defecto, la sesión vive en memoria, así que tu programa inicia sesión cada vez que arranca. Pasa un `SessionStore` para conservarla:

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

El SDK también tiene `MemorySessionStore` (el predeterminado) y `CallbackSessionStore`, que lee la sesión de otra biblioteca de autenticación. Una app de Flutter que ya usa `supabase_flutter` puede pasar su sesión de esta forma y dejar que esa biblioteca la actualice.

## Espacios de trabajo y bots

El cliente tiene una propiedad por cada área de la API, con el nombre de las etiquetas de la referencia: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` y más. Algunos nombres difieren de su etiqueta: `signInCodes` (la etiqueta `auth`, códigos para iniciar sesión escaneando), `casamaLink` (`casama-link`), `imports` (`import`) y `localComputer` (`local computer`). Las áreas sin propiedad, como `webhooks` y `gallery`, están en el cliente generado: `casama.api.getWebhooksApi()`.

Cada método devuelve una `Response` de Dio; el cuerpo interpretado está en `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Crea un bot con una clave de modelo:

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

## Enviar un mensaje y recibir la ejecución en streaming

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

- **Primero se pone al día.** Pide los eventos posteriores a `afterSeq`, así que recibes todo lo que ya pasó y luego los eventos en vivo a medida que llegan.
- **En orden y una sola vez.** Los eventos llegan estrictamente por `seq`, sin duplicados.
- **Se reconecta.** Si la conexión se cae, se reconecta con reintentos espaciados (250 ms, duplicando hasta 8 segundos) y continúa después del último evento que entregó. Tras `maxRetries` fallos seguidos, el flujo termina con el error. Los errores del cliente (4xx, salvo 408 y 429) lo terminan de inmediato.
- **Termina con la ejecución.** El flujo se cierra después de `run.completed`, `run.failed` o `run.cancelled`.

Para seguir mirando más tarde, por ejemplo después de que se reinicie tu programa, pasa como `afterSeq` el último `seq` que procesaste.

### Tipos de evento de ejecución

Cada evento es un `RunEventItem`, una clase sellada con una subclase por tipo de evento, así que `switch` puede comprobar que los manejaste todos. Cada elemento tiene `seq`, `type`, `runId`, el `envelope` sin procesar y, para los tipos conocidos, un `event` tipado cuyo `payload` tiene los campos.

| Clase | Tipo de evento |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Un tipo que esta versión del SDK no conoce |

También hay clases para los demás tipos (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Un servidor más reciente puede enviar tipos que un SDK más antiguo no conoce; llegan como `UnknownRunEventItem` en lugar de romper tu app. La [página de la API HTTP](/develop/api#event-types) describe cada tipo.

### Tu propia fuente de eventos

`RunEventBuffer` es la lógica de ordenación detrás de `watchRun`: pásale eventos de cualquier fuente (una suscripción de Realtime, una página de `GET /v1/runs/{id}/events`) y los entrega en orden de `seq` sin duplicados. `addAll` acepta una lista, como una página de eventos para ponerse al día. `hasGap` te indica cuándo falta un evento y deberías obtener el hueco.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Aprobaciones

Cuando el bot necesita que una persona apruebe un paso, recibes un `ApprovalRequestedItem`. Apruébalo o recházalo, y la ejecución sigue adelante:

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

Define `alwaysAllow: true` para dejar de preguntar por esa herramienta en ese bot. Rechazar hace fallar solo ese paso. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` lista todo lo pendiente. Consulta [Autonomía y aprobaciones](/guide/autonomy).

## Cancelar una ejecución

```dart
await casama.runs.cancelRun(id: runId);
```

La ejecución se detiene en unos dos segundos y `watchRun` termina con un `RunCancelledItem`.

## Errores

Las llamadas a la API lanzan `DioException` de Dio. `problemOf` lo convierte en los [detalles de problema](/develop/api#errors) de la API, con un `code` estable:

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

Los fallos de inicio de sesión lanzan `AuthException`, con el `message` y el `statusCode` del servidor de autenticación.

## Otras utilidades

| Método | Qué hace |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Sube un archivo a la computadora de un bot |
| `downloadComputerFile(computerId, path)` | Descarga un archivo como bytes |
| `terminalEndpoint(computerId, {cols, rows})` | La URL de WebSocket y los encabezados para una terminal interactiva |
| `transcribe(botId, audio, {mime, language})` | Convierte una grabación de voz en texto con la clave de voz a texto del espacio de trabajo |

Los sitios y dominios (D-329) son API generadas como las demás: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) y `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` y, para los dominios comprados, `listDomainRecords`, `addDomainRecord`, `renewDomain` y los demás). Consulta [Sitios y dominios](/guide/sites-and-domains).

Los [paquetes](/develop/packs) son `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` y `listGalleryPacks`.

Hay dos bibliotecas más que necesitan `dart:io`, así que se importan por separado y no funcionan en la web:

- `package:casama_sdk/chatgpt_sign_in.dart` tiene `signInWithChatGpt`, que conecta un plan de ChatGPT a través del navegador, como hace `casama credential chatgpt`. Escucha en un puerto de loopback a que vuelva el inicio de sesión y se rinde después de `timeout` (10 minutos por defecto). Los tokens se quedan en el servidor. OpenAI rechaza el código del primer inicio de sesión de una persona en un servidor (el servidor responde `chatgpt_sign_in_retry`), así que la función inicia por sí sola un segundo inicio de sesión y envía la misma pestaña del navegador de vuelta a OpenAI, una vez; cualquier otra cosa se lanza tal como llegó.
- `package:casama_sdk/casama_link.dart` es Casama Link para un servidor autoalojado, la parte que comparten `casama selfhost remote` y la app de escritorio: `CasamaLinkClient` para las llamadas a Casama Cloud, y `RemoteAccessSetup`, que vincula un servidor y activa o desactiva el acceso remoto del stack de una carpeta. Consulta [Usar tu servidor en el teléfono](/self-hosting/remote-access).

## La app de ejemplo

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) es un pequeño programa externo que depende de `casama_sdk` como lo haría tu app. Se registra (o inicia sesión), crea un espacio de trabajo, agrega una clave de OpenRouter, crea un bot, envía un mensaje y recibe la ejecución en streaming:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` es `http://localhost:8787` por defecto, un servidor que se ejecuta en tu máquina. `--model` elige el modelo; sin él, se usa el predeterminado del servidor para las claves de OpenRouter.

El paquete también tiene un ejemplo más corto en `dart/casama_sdk/example/example.dart`: envía un mensaje a una conversación existente e imprime la respuesta.

## Relacionado

- [API HTTP](/develop/api): autenticación, errores y el protocolo de eventos
- [Referencia de la API](/api/): todos los endpoints, que corresponden uno a uno con los métodos del cliente
- [CLI](/develop/cli): construida sobre este SDK
- [Autonomía y aprobaciones](/guide/autonomy)
