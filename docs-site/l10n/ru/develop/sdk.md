# Dart SDK

`casama_sdk` — это библиотека Dart и Flutter для Casama. Она даёт типизированный клиент для всего [HTTP API](/develop/api), вход с автоматическим обновлением токена и `watchRun`, который передаёт запуск бота в реальном времени и восстанавливается после обрывов соединения. [CLI](/develop/cli) построен на ней.

Типизированный клиент поставляется отдельным пакетом `casama_api`, сгенерированным из документа OpenAPI. `casama_sdk` реэкспортирует его, так что одного импорта достаточно для всего.

## Установка

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Нужен Dart 3.13 или новее. Держите версию SDK в соответствии с `api_version` вашего сервера (из `GET /v1/config`): клиент сгенерирован по маршрутам именно этой версии сервера.

::: details Использование клона репозитория
Чтобы собирать с ещё не выпущенными изменениями, направьте оба пакета на клон через `dependency_overrides`, как это делает пример приложения:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Подключение и вход

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` загружает [публичную конфигурацию](/develop/api#public-configuration) сервера (`casama.config`), которая сообщает, где входить. После этого каждый вызов API несёт ваш токен доступа, а клиент обновляет его за минуту до истечения.

| Элемент | Что делает |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Подключиться к серверу. Передайте `config`, если он у вас уже есть, чтобы сэкономить запрос. |
| `signIn(email, password)` | Войти по адресу электронной почты и паролю; возвращает `AuthSession` |
| `signUp(email, password)` | Создать аккаунт. Возвращает `null`, если сервер сначала отправляет письмо с подтверждением. Добавляет подтверждение регистрации, когда его запрашивает сервер. |
| `signOut()` | Забыть сессию |
| `currentSession()` | Сессия, обновлённая, если она скоро истечёт, или `null` |
| `config` | `PublicConfig` сервера: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | Более низкоуровневый `AuthClient`: коды для входа по ссылке (`sendMagicLink`, `verifyEmailOtp`), двухэтапный вход (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | Сгенерированный `CasamaApi` и `api.dio` для необработанных запросов |

### Сохранение сессии

По умолчанию сессия хранится в памяти, поэтому ваша программа входит заново при каждом запуске. Передайте `SessionStore`, чтобы её сохранять:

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

В SDK есть также `MemorySessionStore` (по умолчанию) и `CallbackSessionStore`, который читает сессию из другой библиотеки аутентификации. Приложение Flutter, которое уже использует `supabase_flutter`, может передать свою сессию таким способом и позволить этой библиотеке её обновлять.

## Рабочие пространства и боты

У клиента по одному свойству на каждую область API, названному по тегам справочника: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` и другие. Несколько названий отличаются от тега: `signInCodes` (тег `auth`, коды для входа по сканированию), `casamaLink` (`casama-link`), `imports` (`import`) и `localComputer` (`local computer`). Области без свойства, такие как `webhooks` и `gallery`, доступны через сгенерированный клиент: `casama.api.getWebhooksApi()`.

Каждый метод возвращает `Response` из Dio; разобранное тело находится в `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Создайте бота с ключом модели:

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

## Отправка сообщения и потоковая передача запуска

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

- **Сначала догоняет.** Он запрашивает события после `afterSeq`, поэтому вы получаете всё, что уже произошло, а затем живые события по мере их появления.
- **По порядку и по одному разу.** События приходят строго по `seq`, дубликаты отбрасываются.
- **Переподключения.** Если соединение обрывается, он переподключается с задержкой (250 мс, удваивается до 8 секунд) и продолжает после последнего доставленного события. После `maxRetries` неудач подряд поток завершается с ошибкой. Ошибки клиента (4xx, кроме 408 и 429) завершают его сразу.
- **Заканчивается вместе с запуском.** Поток закрывается после `run.completed`, `run.failed` или `run.cancelled`.

Чтобы продолжить наблюдение позже, например после перезапуска программы, передайте последний обработанный `seq` как `afterSeq`.

### Типы событий запуска

Каждое событие — это `RunEventItem`, запечатанный класс с одним подклассом на каждый тип события, поэтому `switch` может проверить, что вы обработали все. У каждого элемента есть `seq`, `type`, `runId`, необработанный `envelope` и, для известных типов, типизированное `event`, у `payload` которого есть поля.

| Класс | Тип события |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Тип, который эта версия SDK не знает |

Есть классы и для остальных типов (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Более новый сервер может присылать типы, которых старый SDK не знает; они приходят как `UnknownRunEventItem`, а не ломают ваше приложение. Каждый тип описан на [странице HTTP API](/develop/api#event-types).

### Свой источник событий

`RunEventBuffer` — это логика упорядочивания, на которой построен `watchRun`: подайте в неё события из любого источника (подписки Realtime, страницы из `GET /v1/runs/{id}/events`), и она выдаст их в порядке `seq`, отбросив дубликаты. `addAll` принимает список, например страницу событий для догонки. `hasGap` сообщает, что какого-то события не хватает и нужно запросить пропуск.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Одобрения

Когда боту нужно, чтобы человек одобрил шаг, вы получаете `ApprovalRequestedItem`. Одобрите или отклоните его, и запуск продолжится:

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

Укажите `alwaysAllow: true`, чтобы больше не спрашивать об этом инструменте для этого бота. Отказ приводит к сбою только этого шага. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` перечисляет всё, что ждёт. См. [Самостоятельность и одобрения](/guide/autonomy).

## Отмена запуска

```dart
await casama.runs.cancelRun(id: runId);
```

Запуск останавливается примерно за две секунды, и `watchRun` завершается с `RunCancelledItem`.

## Ошибки

Вызовы API выбрасывают `DioException` из Dio. `problemOf` превращает его в [подробности проблемы](/develop/api#errors) из API со стабильным `code`:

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

Сбои входа выбрасывают `AuthException` с `message` и `statusCode` сервера аутентификации.

## Другие вспомогательные методы

| Метод | Что делает |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Загрузить файл на компьютер бота |
| `downloadComputerFile(computerId, path)` | Скачать файл в виде байтов |
| `terminalEndpoint(computerId, {cols, rows})` | URL WebSocket и заголовки для интерактивного терминала |
| `transcribe(botId, audio, {mime, language})` | Превратить голосовую запись в текст с помощью ключа распознавания речи рабочего пространства |

Сайты и домены (D-329) — такие же сгенерированные API, как и остальные: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) и `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, а для купленных доменов — `listDomainRecords`, `addDomainRecord`, `renewDomain` и остальные). См. [Сайты и домены](/guide/sites-and-domains).

[Наборы](/develop/packs) — это `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` и `listGalleryPacks`.

Ещё две библиотеки требуют `dart:io`, поэтому они подключаются отдельными импортами и не работают в вебе:

- В `package:casama_sdk/chatgpt_sign_in.dart` есть `signInWithChatGpt`, которая подключает тариф ChatGPT через браузер, как это делает `casama credential chatgpt`. Она слушает порт на loopback, пока вход не вернётся, и сдаётся после `timeout` (по умолчанию 10 минут). Токены остаются на сервере. OpenAI отклоняет код первого входа человека на сервере (сервер отвечает `chatgpt_sign_in_retry`), поэтому функция сама запускает второй вход и один раз отправляет ту же вкладку браузера обратно в OpenAI; всё остальное выбрасывается как есть.
- `package:casama_sdk/casama_link.dart` — это Casama Link для сервера, который вы разместили у себя, часть, общая для `casama selfhost remote` и приложения для компьютера: `CasamaLinkClient` для вызовов Casama Cloud и `RemoteAccessSetup`, который привязывает сервер и включает или выключает удалённый доступ для стека в папке. См. [Используйте свой сервер с телефона](/self-hosting/remote-access).

## Пример приложения

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) — небольшая внешняя программа, которая зависит от `casama_sdk` так же, как зависело бы ваше приложение. Она регистрируется (или входит), создаёт рабочее пространство, добавляет ключ OpenRouter, создаёт бота, отправляет одно сообщение и передаёт запуск потоком:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` по умолчанию равен `http://localhost:8787` — серверу, запущенному на вашей машине. `--model` выбирает модель; без него берётся модель сервера по умолчанию для ключей OpenRouter.

В пакете есть и более короткий пример в `dart/casama_sdk/example/example.dart`: отправить сообщение в существующий разговор и вывести ответ.

## Читайте также

- [HTTP API](/develop/api): аутентификация, ошибки и протокол событий
- [Справочник API](/api/): каждая конечная точка, один в один соответствующая методам клиента
- [CLI](/develop/cli): построен на этом SDK
- [Самостоятельность и одобрения](/guide/autonomy)
