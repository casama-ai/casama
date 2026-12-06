# SDK Dart

`casama_sdk` é a biblioteca Dart e Flutter do Casama. Ela oferece um cliente tipado para toda a [API HTTP](/develop/api), login com renovação automática do token e `watchRun`, que acompanha a execução de um bot ao vivo e se recupera de quedas de conexão. A [CLI](/develop/cli) é construída sobre ela.

O cliente tipado vem de um pacote separado, `casama_api`, gerado a partir do documento OpenAPI da API. `casama_sdk` o reexporta, então um único import traz tudo.

## Instalação

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Requer Dart 3.13 ou mais recente. Mantenha a versão do SDK alinhada com o `api_version` do seu servidor (de `GET /v1/config`): o cliente é gerado a partir das rotas dessa versão do servidor.

::: details Usando um clone do repositório
Para compilar com alterações ainda não lançadas, aponte os dois pacotes para um clone com `dependency_overrides`, como o app de exemplo faz:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Conectar e entrar

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` carrega a [configuração pública](/develop/api#public-configuration) do servidor (`casama.config`), que diz onde entrar. Depois disso, toda chamada à API leva seu token de acesso, e o cliente o renova um minuto antes de ele expirar.

| Membro | O que faz |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Conecta a um servidor. Passe `config` se você já o tiver, para economizar uma requisição. |
| `signIn(email, password)` | Entra com e-mail e senha; retorna um `AuthSession` |
| `signUp(email, password)` | Cria uma conta. Retorna `null` quando o servidor envia antes um e-mail de confirmação. Acrescenta uma prova de cadastro quando o servidor pede uma. |
| `signOut()` | Esquece a sessão |
| `currentSession()` | A sessão, renovada se estiver para expirar, ou `null` |
| `config` | O `PublicConfig` do servidor: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | O `AuthClient` de nível mais baixo: códigos de link mágico (`sendMagicLink`, `verifyEmailOtp`), login em duas etapas (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | O `CasamaApi` gerado, e `api.dio` para requisições diretas |

### Manter a sessão

Por padrão, a sessão fica na memória, então seu programa entra de novo toda vez que inicia. Passe um `SessionStore` para mantê-la:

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

O SDK também tem `MemorySessionStore` (o padrão) e `CallbackSessionStore`, que lê a sessão de outra biblioteca de autenticação. Um app Flutter que já usa `supabase_flutter` pode passar a sessão dele dessa forma e deixar que essa biblioteca a renove.

## Espaços de trabalho e bots

O cliente tem uma propriedade por área da API, com o nome das tags da referência: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` e outras. Alguns nomes diferem da tag: `signInCodes` (a tag `auth`, códigos de login por escaneamento), `casamaLink` (`casama-link`), `imports` (`import`) e `localComputer` (`local computer`). As áreas sem propriedade, como `webhooks` e `gallery`, ficam no cliente gerado: `casama.api.getWebhooksApi()`.

Cada método retorna um `Response` do Dio; o corpo interpretado fica em `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Crie um bot com uma chave de modelo:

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

## Enviar uma mensagem e acompanhar a execução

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

- **Primeiro, recupera o atraso.** Ele pede os eventos depois de `afterSeq`, então você recebe tudo o que já aconteceu e depois os eventos ao vivo conforme chegam.
- **Em ordem, uma vez só.** Os eventos chegam estritamente pelo `seq`, com as duplicatas descartadas.
- **Reconecta.** Se a conexão cair, ele reconecta com backoff (250 ms, dobrando até 8 segundos) e continua depois do último evento que entregou. Depois de `maxRetries` falhas seguidas, o stream termina com o erro. Erros do cliente (4xx, exceto 408 e 429) o encerram na hora.
- **Termina com a execução.** O stream fecha depois de `run.completed`, `run.failed` ou `run.cancelled`.

Para voltar a acompanhar depois, por exemplo depois que seu programa reiniciar, passe o último `seq` que você processou como `afterSeq`.

### Tipos de evento de execução

Cada evento é um `RunEventItem`, uma classe selada com uma subclasse por tipo de evento, então o `switch` pode verificar se você tratou todos. Todo item tem `seq`, `type`, `runId`, o `envelope` bruto e, para os tipos conhecidos, um `event` tipado cujo `payload` tem os campos.

| Classe | Tipo de evento |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Um tipo que esta versão do SDK não conhece |

Também há classes para os outros tipos (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Um servidor mais novo pode enviar tipos que um SDK mais antigo não conhece; eles chegam como `UnknownRunEventItem` em vez de quebrar seu app. A [página da API HTTP](/develop/api#event-types) descreve cada tipo.

### Sua própria fonte de eventos

`RunEventBuffer` é a lógica de ordenação por trás do `watchRun`: alimente-o com eventos de qualquer fonte (uma assinatura do Realtime, uma página de `GET /v1/runs/{id}/events`) e ele os libera na ordem do `seq`, com as duplicatas descartadas. `addAll` aceita uma lista, como uma página de eventos de recuperação. `hasGap` avisa quando falta um evento e você deve buscar a lacuna.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Aprovações

Quando o bot precisa que uma pessoa aprove uma etapa, você recebe um `ApprovalRequestedItem`. Aprove ou recuse, e a execução continua:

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

Defina `alwaysAllow: true` para não perguntar mais sobre essa ferramenta nesse bot. Recusar faz falhar só aquela etapa. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` lista tudo o que está esperando. Veja [Autonomia e aprovações](/guide/autonomy).

## Cancelar uma execução

```dart
await casama.runs.cancelRun(id: runId);
```

A execução para em cerca de dois segundos, e o `watchRun` termina com um `RunCancelledItem`.

## Erros

As chamadas à API lançam a `DioException` do Dio. `problemOf` a transforma nos [problem details](/develop/api#errors) da API, com um `code` estável:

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

As falhas de login lançam `AuthException`, com a `message` e o `statusCode` do servidor de autenticação.

## Outros auxiliares

| Método | O que faz |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Envia um arquivo para o computador de um bot |
| `downloadComputerFile(computerId, path)` | Baixa um arquivo como bytes |
| `terminalEndpoint(computerId, {cols, rows})` | A URL WebSocket e os cabeçalhos para um terminal interativo |
| `transcribe(botId, audio, {mime, language})` | Transforma uma gravação de voz em texto com a chave de reconhecimento de fala do espaço de trabalho |

Sites e domínios (D-329) são APIs geradas como as demais: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) e `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` e, para domínios comprados, `listDomainRecords`, `addDomainRecord`, `renewDomain` e os demais). Veja [Sites e domínios](/guide/sites-and-domains).

Os [pacotes](/develop/packs) ficam em `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` e `listGalleryPacks`.

Mais duas bibliotecas precisam de `dart:io`, então são imports separados e não funcionam na web:

- `package:casama_sdk/chatgpt_sign_in.dart` tem `signInWithChatGpt`, que conecta um plano do ChatGPT pelo navegador, como `casama credential chatgpt` faz. Ela escuta em uma porta de loopback a volta do login e desiste depois de `timeout` (padrão 10 minutos). Os tokens ficam no servidor. A OpenAI recusa o código do primeiro login de uma pessoa em um servidor (o servidor responde `chatgpt_sign_in_retry`), então a função inicia sozinha um segundo login e manda a mesma aba do navegador de volta para a OpenAI, uma vez; qualquer outro erro é lançado como veio.
- `package:casama_sdk/casama_link.dart` é o Casama Link para um servidor auto-hospedado, a parte que `casama selfhost remote` e o app desktop compartilham: `CasamaLinkClient` para as chamadas ao Casama Cloud, e `RemoteAccessSetup`, que vincula um servidor e ativa ou desativa o acesso remoto para o stack de uma pasta. Veja [Usar seu servidor no celular](/self-hosting/remote-access).

## O app de exemplo

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) é um pequeno programa externo que depende de `casama_sdk` do jeito que o seu app dependeria. Ele se cadastra (ou entra), cria um espaço de trabalho, adiciona uma chave do OpenRouter, cria um bot, envia uma mensagem e acompanha a execução em streaming:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` tem como padrão `http://localhost:8787`, um servidor rodando na sua máquina. `--model` escolhe o modelo; sem ele, usa o padrão do servidor para chaves do OpenRouter.

O pacote também tem um exemplo mais curto em `dart/casama_sdk/example/example.dart`: enviar uma mensagem para uma conversa existente e imprimir a resposta.

## Relacionados

- [API HTTP](/develop/api): autenticação, erros e o protocolo de eventos
- [Referência da API](/api/): todos os endpoints, que correspondem um a um aos métodos do cliente
- [CLI](/develop/cli): construída sobre este SDK
- [Autonomia e aprovações](/guide/autonomy)
