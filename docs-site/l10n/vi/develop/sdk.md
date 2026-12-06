# Dart SDK

`casama_sdk` là thư viện Dart và Flutter cho Casama. Thư viện cung cấp client có kiểu cho toàn bộ [HTTP API](/develop/api), đăng nhập với tự động làm mới token, và `watchRun`, hàm stream trực tiếp lượt chạy của bot và tự phục hồi khi mất kết nối. [CLI](/develop/cli) được xây dựng trên thư viện này.

Client có kiểu đến từ một gói riêng, `casama_api`, được sinh từ tài liệu OpenAPI của API. `casama_sdk` export lại gói đó, nên một lần import là có mọi thứ.

## Cài đặt

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Cần Dart 3.13 trở lên. Giữ phiên bản SDK khớp với `api_version` của máy chủ (từ `GET /v1/config`): client được sinh từ các route của phiên bản máy chủ đó.

::: details Dùng bản clone của repo thay thế
Để build với các thay đổi chưa phát hành, trỏ cả hai gói tới một bản clone bằng `dependency_overrides`, như ứng dụng mẫu làm:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Kết nối và đăng nhập

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` tải [cấu hình công khai](/develop/api#public-configuration) của máy chủ (`casama.config`), cho biết nơi đăng nhập. Sau đó, mọi lệnh gọi API đều mang access token của bạn, và client làm mới token một phút trước khi hết hạn.

| Thành viên | Chức năng |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Kết nối tới máy chủ. Truyền `config` nếu bạn đã có để tiết kiệm một yêu cầu. |
| `signIn(email, password)` | Đăng nhập bằng email và mật khẩu; trả về một `AuthSession` |
| `signUp(email, password)` | Tạo tài khoản. Trả về `null` khi máy chủ gửi email xác nhận trước. Thêm bằng chứng đăng ký khi máy chủ yêu cầu. |
| `signOut()` | Xóa phiên |
| `currentSession()` | Phiên hiện tại, được làm mới nếu sắp hết hạn, hoặc `null` |
| `config` | `PublicConfig` của máy chủ: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | `AuthClient` cấp thấp hơn: mã magic link (`sendMagicLink`, `verifyEmailOtp`), đăng nhập hai bước (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | `CasamaApi` được sinh tự động, và `api.dio` cho các yêu cầu thô |

### Giữ phiên

Mặc định, phiên nằm trong bộ nhớ, nên chương trình đăng nhập mỗi lần khởi động. Truyền một `SessionStore` để giữ phiên:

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

SDK cũng có `MemorySessionStore` (mặc định) và `CallbackSessionStore`, lớp đọc phiên từ một thư viện xác thực khác. Ứng dụng Flutter đã dùng `supabase_flutter` có thể chuyển phiên qua cách này và để thư viện đó làm mới phiên.

## Không gian làm việc và bot

Client có một thuộc tính cho mỗi khu vực API, đặt tên theo tag trong tài liệu tham chiếu: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` và nhiều hơn nữa. Một vài tên khác với tag: `signInCodes` (tag `auth`, mã quét để đăng nhập), `casamaLink` (`casama-link`), `imports` (`import`) và `localComputer` (`local computer`). Các khu vực không có thuộc tính, như `webhooks` và `gallery`, nằm trên client được sinh: `casama.api.getWebhooksApi()`.

Mỗi phương thức trả về một `Response` của Dio; nội dung đã phân tích nằm trong `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Tạo bot với một khóa mô hình:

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

## Gửi tin nhắn và stream lượt chạy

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

- **Bắt kịp trước.** Hàm yêu cầu các sự kiện sau `afterSeq`, nên bạn nhận mọi thứ đã xảy ra, rồi đến các sự kiện trực tiếp khi chúng tới.
- **Đúng thứ tự, đúng một lần.** Sự kiện đến theo đúng thứ tự `seq`, bản trùng bị loại bỏ.
- **Tự kết nối lại.** Nếu mất kết nối, hàm kết nối lại với backoff (250 ms, nhân đôi tới tối đa 8 giây) và tiếp tục sau sự kiện cuối cùng đã chuyển. Sau `maxRetries` lần thất bại liên tiếp, luồng kết thúc kèm lỗi. Lỗi phía client (4xx, trừ 408 và 429) kết thúc luồng ngay lập tức.
- **Kết thúc cùng lượt chạy.** Luồng đóng sau `run.completed`, `run.failed` hoặc `run.cancelled`.

Để tiếp tục theo dõi sau này, ví dụ sau khi chương trình khởi động lại, hãy truyền `seq` cuối cùng bạn đã xử lý làm `afterSeq`.

### Các loại sự kiện lượt chạy

Mỗi sự kiện là một `RunEventItem`, một sealed class có một lớp con cho mỗi loại sự kiện, nên `switch` có thể kiểm tra bạn đã xử lý hết chưa. Mọi item đều có `seq`, `type`, `runId`, `envelope` thô và, với các loại đã biết, một `event` có kiểu với `payload` chứa các trường.

| Lớp | Loại sự kiện |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Loại mà phiên bản SDK này không biết |

Các loại khác cũng có lớp riêng (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Máy chủ mới hơn có thể gửi những loại mà SDK cũ không biết; chúng đến dưới dạng `UnknownRunEventItem` thay vì làm hỏng ứng dụng của bạn. [Trang HTTP API](/develop/api#event-types) mô tả từng loại.

### Nguồn sự kiện của riêng bạn

`RunEventBuffer` là logic sắp thứ tự đằng sau `watchRun`: đưa vào sự kiện từ bất kỳ nguồn nào (một subscription Realtime, một trang từ `GET /v1/runs/{id}/events`) và nó trả ra theo thứ tự `seq`, loại bỏ bản trùng. `addAll` nhận một danh sách, chẳng hạn một trang sự kiện bắt kịp. `hasGap` cho bạn biết khi thiếu một sự kiện và bạn nên lấy phần còn thiếu.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Phê duyệt

Khi bot cần người phê duyệt một bước, bạn nhận được `ApprovalRequestedItem`. Phê duyệt hoặc từ chối, và lượt chạy tiếp tục:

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

Đặt `alwaysAllow: true` để không hỏi lại về công cụ đó cho bot đó. Từ chối chỉ làm bước đó thất bại. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` liệt kê mọi thứ đang chờ. Xem [Mức tự chủ và phê duyệt](/guide/autonomy).

## Hủy lượt chạy

```dart
await casama.runs.cancelRun(id: runId);
```

Lượt chạy dừng trong khoảng hai giây và `watchRun` kết thúc với một `RunCancelledItem`.

## Lỗi

Lệnh gọi API ném `DioException` của Dio. `problemOf` chuyển nó thành [problem details](/develop/api#errors) của API, với một `code` ổn định:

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

Lỗi đăng nhập ném `AuthException`, kèm `message` và `statusCode` của máy chủ xác thực.

## Các helper khác

| Phương thức | Chức năng |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Tải tệp lên máy tính của bot |
| `downloadComputerFile(computerId, path)` | Tải tệp xuống dưới dạng byte |
| `terminalEndpoint(computerId, {cols, rows})` | URL WebSocket và các header cho terminal tương tác |
| `transcribe(botId, audio, {mime, language})` | Chuyển bản ghi âm thành văn bản bằng khóa chuyển giọng nói thành văn bản của không gian làm việc |

Trang web và tên miền (D-329) là các API được sinh tự động như phần còn lại: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) và `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, và với tên miền đã mua là `listDomainRecords`, `addDomainRecord`, `renewDomain` và các phương thức khác). Xem [Trang web và tên miền](/guide/sites-and-domains).

[Bộ gói](/develop/packs) nằm ở `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` và `listGalleryPacks`.

Hai thư viện nữa cần `dart:io`, nên chúng được import riêng và không chạy trên web:

- `package:casama_sdk/chatgpt_sign_in.dart` có `signInWithChatGpt`, hàm kết nối gói ChatGPT qua trình duyệt, giống như `casama credential chatgpt`. Hàm lắng nghe trên một cổng loopback để nhận kết quả đăng nhập trả về và bỏ cuộc sau `timeout` (mặc định 10 phút). Token được giữ trên máy chủ. OpenAI từ chối mã của lần đăng nhập đầu tiên của một người trên máy chủ (máy chủ trả về `chatgpt_sign_in_retry`), nên hàm tự bắt đầu lần đăng nhập thứ hai và đưa chính tab trình duyệt đó quay lại OpenAI, một lần; mọi lỗi khác được ném ra nguyên trạng.
- `package:casama_sdk/casama_link.dart` là Casama Link cho máy chủ tự lưu trữ, phần mà `casama selfhost remote` và ứng dụng desktop dùng chung: `CasamaLinkClient` cho các lệnh gọi tới Casama Cloud, và `RemoteAccessSetup`, lớp liên kết máy chủ và bật hoặc tắt truy cập từ xa cho stack trong một thư mục. Xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access).

## Ứng dụng mẫu

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) là một chương trình nhỏ bên ngoài phụ thuộc vào `casama_sdk` giống như ứng dụng của bạn. Chương trình đăng ký (hoặc đăng nhập), tạo không gian làm việc, thêm khóa OpenRouter, tạo bot, gửi một tin nhắn và stream lượt chạy:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` mặc định là `http://localhost:8787`, một máy chủ chạy trên máy của bạn. `--model` chọn mô hình; nếu không có, dùng mô hình mặc định của máy chủ cho khóa OpenRouter.

Gói cũng có một ví dụ ngắn hơn trong `dart/casama_sdk/example/example.dart`: gửi tin nhắn vào một cuộc trò chuyện có sẵn và in câu trả lời.

## Liên quan

- [HTTP API](/develop/api): xác thực, lỗi và giao thức sự kiện
- [Tài liệu tham chiếu API](/api/): mọi endpoint, tương ứng một-một với các phương thức của client
- [CLI](/develop/cli): được xây dựng trên SDK này
- [Mức tự chủ và phê duyệt](/guide/autonomy)
