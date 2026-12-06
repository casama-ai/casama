# Dart SDK

`casama_sdk` 是 Casama 的 Dart 和 Flutter 程式庫。它提供涵蓋整個 [HTTP API](/develop/api) 的型別化用戶端、會自動重新整理 Token 的登入功能，以及 `watchRun`：即時串流機器人的執行，並能從中斷的連線中復原。[CLI](/develop/cli) 就是以它打造的。

型別化用戶端來自另一個套件 `casama_api`，由 API 的 OpenAPI 文件產生。`casama_sdk` 會重新匯出它，所以一次匯入就能取得全部功能。

## 安裝

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

需要 Dart 3.13 或更新版本。請讓 SDK 的版本與你伺服器的 `api_version`（來自 `GET /v1/config`）保持一致：用戶端是由該伺服器版本的路由產生的。

::: details 改用存放庫的複本
若要針對尚未發行的變更進行建置，請像範例 App 一樣，用 `dependency_overrides` 將兩個套件都指向複本：

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## 連接與登入

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` 會載入伺服器的 [公開設定](/develop/api#public-configuration)（`casama.config`），其中說明要在哪裡登入。之後，每次 API 呼叫都會帶上你的存取 Token，用戶端也會在它過期前一分鐘重新整理。

| 成員 | 功能 |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | 連接到伺服器。如果你已經有 `config`，傳入它可以省下一次請求。 |
| `signIn(email, password)` | 使用電子郵件和密碼登入；傳回 `AuthSession` |
| `signUp(email, password)` | 建立帳號。若伺服器會先寄出確認郵件，則傳回 `null`。伺服器要求時會附上註冊證明。 |
| `signOut()` | 清除工作階段 |
| `currentSession()` | 工作階段（即將過期時會先重新整理），或 `null` |
| `config` | 伺服器的 `PublicConfig`：`productName`、`apiVersion`、`defaultModels`、`billingEnabled`…… |
| `auth` | 較底層的 `AuthClient`：魔術連結驗證碼（`sendMagicLink`、`verifyEmailOtp`）、兩步驟登入（`verifiedTotpFactors`、`verifyTotp`）、`refresh` |
| `api` | 自動產生的 `CasamaApi`，以及用於原始請求的 `api.dio` |

### 保留工作階段

預設情況下，工作階段存放在記憶體中，所以你的程式每次啟動時都要登入。傳入 `SessionStore` 即可保留它：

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

SDK 也提供 `MemorySessionStore`（預設）和 `CallbackSessionStore`，後者會從其他驗證程式庫讀取工作階段。已經使用 `supabase_flutter` 的 Flutter App 可以用這種方式交出工作階段，並讓那個程式庫負責重新整理。

## 工作區與機器人

用戶端為每個 API 領域提供一個屬性，以參考文件的標籤命名：`workspaces`、`bots`、`chat`、`runs`、`credentials`、`approvals`、`memory`、`routines`、`skills`、`projects`、`files`、`computers`、`integrations`、`usage`、`billing`、`privacy` 等。有幾個名稱與其標籤不同：`signInCodes`（`auth` 標籤，掃描登入碼）、`casamaLink`（`casama-link`）、`imports`（`import`）和 `localComputer`（`local computer`）。沒有屬性的領域，例如 `webhooks` 和 `gallery`，則在自動產生的用戶端上：`casama.api.getWebhooksApi()`。

每個方法都會傳回 Dio `Response`；解析後的內容在 `.data` 中。

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

使用模型金鑰建立機器人：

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

## 傳送訊息並串流執行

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

- **先補齊。** 它會請求 `afterSeq` 之後的事件，所以你會先收到所有已發生的事件，接著在事件發生時即時收到。
- **依序且只送一次。** 事件嚴格依 `seq` 順序送達，重複的會被捨棄。
- **自動重新連線。** 如果連線中斷，它會以退避方式重新連線（250 ms，每次加倍，最多 8 秒），並從最後送出的事件之後繼續。連續失敗 `maxRetries` 次後，串流會以該錯誤結束。用戶端錯誤（4xx，408 和 429 除外）會立即結束串流。
- **隨執行一起結束。** 串流會在 `run.completed`、`run.failed` 或 `run.cancelled` 之後關閉。

若之後要繼續監看，例如在程式重新啟動後，請將你最後處理的 `seq` 作為 `afterSeq` 傳入。

### 執行事件類型

每個事件都是 `RunEventItem`，這是一個 sealed class，每種事件類型各有一個子類別，所以 `switch` 可以檢查你是否都處理了。每個項目都有 `seq`、`type`、`runId`、原始的 `envelope`，已知類型還有型別化的 `event`，其 `payload` 包含各欄位。

| 類別 | 事件類型 |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`、`MessageCompletedItem` | `message.delta`、`message.completed` |
| `ToolStartedItem`、`ToolOutputItem`、`ToolCompletedItem`、`ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`、`ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`、`RunFailedItem`、`RunCancelledItem` | `run.completed`、`run.failed`、`run.cancelled` |
| `UnknownRunEventItem` | 這個 SDK 版本不認得的類型 |

其他類型也都有對應的類別（`SecretRequestedItem`、`SubrunStartedItem`、`MemoryWrittenItem`、`SkillLoadedItem`、`ModelFallbackItem`、`CheckpointCreatedItem`、`TakeoverRequestedItem`、`UiShownItem`……）。較新的伺服器可能會送出舊版 SDK 不認得的類型；它們會以 `UnknownRunEventItem` 送達，而不會讓你的 App 出錯。[HTTP API 頁面](/develop/api#event-types) 說明了每種類型。

### 你自己的事件來源

`RunEventBuffer` 是 `watchRun` 背後的排序邏輯：從任何來源（Realtime 訂閱、`GET /v1/runs/{id}/events` 的一頁）把事件餵給它，它就會依 `seq` 順序釋出，並捨棄重複的事件。`addAll` 接受清單，例如一頁補齊用的事件。`hasGap` 會在缺少事件、你應該去取回缺口時告訴你。

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## 核准

當機器人需要有人核准某個步驟時，你會收到 `ApprovalRequestedItem`。核准或拒絕它，執行就會繼續：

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

設定 `alwaysAllow: true`，這個機器人以後使用該工具時就不再詢問。拒絕只會讓該步驟失敗。`casama.approvals.listApprovals(orgId: org.id, status: 'pending')` 會列出所有等待中的項目。請參閱 [自主程度與核准](/guide/autonomy)。

## 取消執行

```dart
await casama.runs.cancelRun(id: runId);
```

執行會在約兩秒內停止，`watchRun` 會以 `RunCancelledItem` 結束。

## 錯誤

API 呼叫會擲出 Dio 的 `DioException`。`problemOf` 會將其轉換為 API 的 [problem details](/develop/api#errors)，並附上固定的 `code`：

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

登入失敗會擲出 `AuthException`，附有驗證伺服器的 `message` 和 `statusCode`。

## 其他輔助方法

| 方法 | 功能 |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | 將檔案上傳到機器人的電腦 |
| `downloadComputerFile(computerId, path)` | 以位元組形式下載檔案 |
| `terminalEndpoint(computerId, {cols, rows})` | 互動式終端機的 WebSocket 網址和標頭 |
| `transcribe(botId, audio, {mime, language})` | 用工作區的語音轉文字金鑰，將錄音轉成文字 |

網站與網域（D-329）和其他部分一樣是自動產生的 API：`client.sites`（`listSites`、`checkSiteAddress`、`publishSite`、`unpublishSite`）和 `client.domains`（`listDomains`、`connectDomain`、`getDomain`、`checkDomain`、`updateDomain`、`deleteDomain`、`searchDomains`，以及用於已購買網域的 `listDomainRecords`、`addDomainRecord`、`renewDomain` 等）。請參閱 [網站與網域](/guide/sites-and-domains)。

[組合包](/develop/packs) 位於 `client.packs`：`previewPack`、`installPack`、`listPacks`、`getPackUpdate`、`updatePack`、`removePack`、`exportPack`、`sharePack` 和 `listGalleryPacks`。

另外兩個程式庫需要 `dart:io`，所以要分開匯入，且無法在網頁上使用：

- `package:casama_sdk/chatgpt_sign_in.dart` 提供 `signInWithChatGpt`，它會像 `casama credential chatgpt` 一樣透過瀏覽器連接 ChatGPT 方案。它會在 loopback 連接埠上等待登入結果回傳，並在 `timeout`（預設 10 分鐘）後放棄。Token 會留在伺服器上。OpenAI 會拒絕某人在某台伺服器上首次登入的代碼（伺服器會回應 `chatgpt_sign_in_retry`），所以這個函式會自行開始第二次登入，並將同一個瀏覽器分頁送回 OpenAI，只會重試一次；其他任何錯誤都會原樣擲出。
- `package:casama_sdk/casama_link.dart` 是自行架設伺服器使用的 Casama Link，也就是 `casama selfhost remote` 和桌面 App 共用的部分：`CasamaLinkClient` 負責呼叫 Casama Cloud，`RemoteAccessSetup` 則負責連結伺服器，並為某個資料夾中的整套服務開啟或關閉遠端存取。請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access)。

## 範例 App

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) 是一個小型的外部程式，以你的 App 會採用的方式依賴 `casama_sdk`。它會註冊（或登入）、建立工作區、新增 OpenRouter 金鑰、建立機器人、傳送一則訊息並串流執行過程：

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` 預設為 `http://localhost:8787`，也就是在你電腦上執行的伺服器。`--model` 用來選擇模型；若未指定，則使用伺服器針對 OpenRouter 金鑰的預設模型。

套件中的 `dart/casama_sdk/example/example.dart` 也有一個較短的範例：傳送訊息到現有的對話並印出回覆。

## 相關內容

- [HTTP API](/develop/api)：驗證、錯誤和事件協定
- [API 參考](/api/)：所有端點，與用戶端的方法一一對應
- [CLI](/develop/cli)：以這個 SDK 打造
- [自主程度與核准](/guide/autonomy)
