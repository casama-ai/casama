# Dart SDK

`casama_sdk` 是 Casama 的 Dart 和 Flutter 库。它为整个 [HTTP API](/develop/api) 提供类型化客户端、可自动刷新令牌的登录，以及 `watchRun`：以流的形式实时接收机器人的执行，并能从断开的连接中恢复。[CLI](/develop/cli) 就是基于它构建的。

类型化客户端来自一个单独的软件包 `casama_api`，由 API 的 OpenAPI 文档生成。`casama_sdk` 会重新导出它，所以一次导入就能得到全部内容。

## 安装

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

它需要 Dart 3.13 或更高版本。请让 SDK 的版本与服务器的 `api_version`（来自 `GET /v1/config`）保持一致：客户端是根据该服务器版本的路由生成的。

::: details 改用仓库的克隆
要基于尚未发布的改动进行构建，请像示例应用那样，用 `dependency_overrides` 把两个软件包都指向一个克隆：

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## 连接并登录

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` 会加载服务器的[公开配置](/develop/api#public-configuration)（`casama.config`），其中说明了在哪里登录。之后，每次 API 调用都会带上你的访问令牌，客户端会在令牌过期前一分钟刷新它。

| 成员 | 作用 |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | 连接到服务器。如果你已经有 `config`，传入它可以省去一次请求。 |
| `signIn(email, password)` | 使用邮箱和密码登录；返回一个 `AuthSession` |
| `signUp(email, password)` | 创建账号。当服务器先发送确认邮件时返回 `null`。服务器要求时会附加注册证明。 |
| `signOut()` | 清除会话 |
| `currentSession()` | 当前会话（即将过期时会先刷新），或 `null` |
| `config` | 服务器的 `PublicConfig`：`productName`、`apiVersion`、`defaultModels`、`billingEnabled`…… |
| `auth` | 底层的 `AuthClient`：魔法链接验证码（`sendMagicLink`、`verifyEmailOtp`）、两步登录（`verifiedTotpFactors`、`verifyTotp`）、`refresh` |
| `api` | 生成的 `CasamaApi`，以及用于原始请求的 `api.dio` |

### 保留会话

默认情况下，会话保存在内存中，所以你的程序每次启动都要重新登录。传入一个 `SessionStore` 即可保留会话：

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

SDK 还提供 `MemorySessionStore`（默认）和 `CallbackSessionStore`，后者从另一个身份验证库读取会话。已经使用 `supabase_flutter` 的 Flutter 应用可以用这种方式交出会话，并让该库负责刷新。

## 工作区与机器人

客户端为每个 API 领域提供一个属性，以参考文档中的标签命名：`workspaces`、`bots`、`chat`、`runs`、`credentials`、`approvals`、`memory`、`routines`、`skills`、`projects`、`files`、`computers`、`integrations`、`usage`、`billing`、`privacy` 等。少数名称与其标签不同：`signInCodes`（`auth` 标签，扫码登录码）、`casamaLink`（`casama-link`）、`imports`（`import`）和 `localComputer`（`local computer`）。没有对应属性的领域，例如 `webhooks` 和 `gallery`，可以在生成的客户端上找到：`casama.api.getWebhooksApi()`。

每个方法都返回一个 Dio `Response`；解析后的响应体在 `.data` 中。

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

用模型密钥创建机器人：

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

## 发送消息并以流的形式接收执行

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

- **先补齐。** 它会请求 `afterSeq` 之后的事件，因此你会先收到已经发生的所有事件，然后在实时事件到来时接收它们。
- **按顺序，只一次。** 事件严格按 `seq` 到达，重复的会被丢弃。
- **自动重连。** 如果连接断开，它会以退避方式重连（250 ms，逐次翻倍，最长 8 秒），并从它送出的最后一个事件之后继续。连续失败 `maxRetries` 次后，流会以该错误结束。客户端错误（4xx，408 和 429 除外）会立即结束流。
- **随执行结束。** 流会在 `run.completed`、`run.failed` 或 `run.cancelled` 之后关闭。

如果之后要继续关注，例如程序重启后，把你处理过的最后一个 `seq` 作为 `afterSeq` 传入。

### 执行事件类型

每个事件都是一个 `RunEventItem`，这是一个密封类，每种事件类型对应一个子类，因此 `switch` 可以检查你是否处理了所有类型。每个条目都有 `seq`、`type`、`runId`、原始的 `envelope`，对于已知类型，还有一个类型化的 `event`，其 `payload` 中包含各个字段。

| 类 | 事件类型 |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`、`MessageCompletedItem` | `message.delta`、`message.completed` |
| `ToolStartedItem`、`ToolOutputItem`、`ToolCompletedItem`、`ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`、`ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`、`RunFailedItem`、`RunCancelledItem` | `run.completed`、`run.failed`、`run.cancelled` |
| `UnknownRunEventItem` | 此 SDK 版本不认识的类型 |

其他类型也有对应的类（`SecretRequestedItem`、`SubrunStartedItem`、`MemoryWrittenItem`、`SkillLoadedItem`、`ModelFallbackItem`、`CheckpointCreatedItem`、`TakeoverRequestedItem`、`UiShownItem`……）。较新的服务器可能会发送旧版 SDK 不认识的类型；它们会以 `UnknownRunEventItem` 的形式到达，而不会让你的应用出错。[HTTP API 页面](/develop/api#event-types)介绍了每种类型。

### 你自己的事件源

`RunEventBuffer` 是 `watchRun` 背后的排序逻辑：从任意来源（Realtime 订阅、`GET /v1/runs/{id}/events` 的一页结果）向它输入事件，它会按 `seq` 顺序释放事件，并丢弃重复项。`addAll` 接受一个列表，例如一页补齐事件。`hasGap` 会告诉你何时缺少事件、需要去获取缺口。

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## 批准

当机器人需要有人批准某个步骤时，你会收到一个 `ApprovalRequestedItem`。批准或拒绝它，执行就会继续：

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

设置 `alwaysAllow: true` 后，该机器人使用该工具时将不再询问。拒绝只会让这一步失败。`casama.approvals.listApprovals(orgId: org.id, status: 'pending')` 会列出所有待处理的批准。参见[自主程度与批准](/guide/autonomy)。

## 取消执行

```dart
await casama.runs.cancelRun(id: runId);
```

执行会在约两秒内停止，`watchRun` 会以一个 `RunCancelledItem` 结束。

## 错误

API 调用会抛出 Dio 的 `DioException`。`problemOf` 会把它转换为 API 的[问题详情](/develop/api#errors)，并带有稳定的 `code`：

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

登录失败会抛出 `AuthException`，附带身份验证服务器的 `message` 和 `statusCode`。

## 其他辅助方法

| 方法 | 作用 |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | 把文件上传到机器人的电脑 |
| `downloadComputerFile(computerId, path)` | 以字节形式下载文件 |
| `terminalEndpoint(computerId, {cols, rows})` | 交互式终端的 WebSocket URL 和请求头 |
| `transcribe(botId, audio, {mime, language})` | 用工作区的语音转文字密钥把录音转换成文字 |

网站和域名（D-329）与其他部分一样是生成的 API：`client.sites`（`listSites`、`checkSiteAddress`、`publishSite`、`unpublishSite`）和 `client.domains`（`listDomains`、`connectDomain`、`getDomain`、`checkDomain`、`updateDomain`、`deleteDomain`、`searchDomains`，以及用于已购买域名的 `listDomainRecords`、`addDomainRecord`、`renewDomain` 等）。参见[网站与域名](/guide/sites-and-domains)。

[组合包](/develop/packs)对应 `client.packs`：`previewPack`、`installPack`、`listPacks`、`getPackUpdate`、`updatePack`、`removePack`、`exportPack`、`sharePack` 和 `listGalleryPacks`。

另外两个库需要 `dart:io`，所以要单独导入，并且不能在网页上使用：

- `package:casama_sdk/chatgpt_sign_in.dart` 提供 `signInWithChatGpt`，它像 `casama credential chatgpt` 一样通过浏览器连接 ChatGPT 方案。它在一个回环端口上监听登录结果，超过 `timeout`（默认 10 分钟）后放弃。令牌保存在服务器上。某人第一次在某台服务器上登录时，OpenAI 会拒绝其授权码（服务器返回 `chatgpt_sign_in_retry`），因此该函数会自行发起第二次登录，并把同一个浏览器标签页再送回 OpenAI 一次；其他任何错误都会原样抛出。
- `package:casama_sdk/casama_link.dart` 是用于自托管服务器的 Casama Link，也就是 `casama selfhost remote` 和桌面应用共用的部分：用于调用 Casama Cloud 的 `CasamaLinkClient`，以及 `RemoteAccessSetup`，后者负责关联服务器，并为某个文件夹中的整套服务开启或关闭远程访问。参见[在手机上使用你的服务器](/self-hosting/remote-access)。

## 示例应用

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) 是一个小型外部程序，它像你的应用一样依赖 `casama_sdk`。它会注册（或登录）、创建工作区、添加一个 OpenRouter 密钥、创建机器人、发送一条消息并以流的形式接收执行：

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` 默认为 `http://localhost:8787`，即在你本机上运行的服务器。`--model` 用于选择模型；不指定时使用服务器为 OpenRouter 密钥设定的默认模型。

该软件包在 `dart/casama_sdk/example/example.dart` 中还有一个更短的示例：向已有对话发送一条消息并输出回复。

## 相关内容

- [HTTP API](/develop/api)：身份验证、错误和事件协议
- [API 参考](/api/)：所有端点，与客户端的方法一一对应
- [CLI](/develop/cli)：基于此 SDK 构建
- [自主程度与批准](/guide/autonomy)
