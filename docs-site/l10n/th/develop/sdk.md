# Dart SDK

`casama_sdk` คือไลบรารี Dart และ Flutter สำหรับ Casama ให้ไคลเอนต์แบบมีชนิดข้อมูลครอบคลุม [HTTP API](/develop/api) ทั้งหมด การลงชื่อเข้าใช้พร้อมรีเฟรชโทเค็นอัตโนมัติ และ `watchRun` ที่สตรีมรอบการทำงานของบอตแบบสดและกู้การเชื่อมต่อที่หลุดได้ [CLI](/develop/cli) สร้างขึ้นบนตัวนี้

ไคลเอนต์แบบมีชนิดข้อมูลมาจากแพ็กเกจแยกต่างหากชื่อ `casama_api` ซึ่งสร้างจากเอกสาร OpenAPI ของ API `casama_sdk` ส่งออกต่อให้ จึงนำเข้าครั้งเดียวก็ได้ทุกอย่าง

## การติดตั้ง

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

ต้องใช้ Dart 3.13 ขึ้นไป ให้เวอร์ชันของ SDK ตรงกับ `api_version` ของเซิร์ฟเวอร์ (จาก `GET /v1/config`) เพราะไคลเอนต์ถูกสร้างจากเส้นทางของเซิร์ฟเวอร์เวอร์ชันนั้น

::: details ใช้โคลนของรีโพซิทอรีแทน
หากต้องการสร้างกับการเปลี่ยนแปลงที่ยังไม่เผยแพร่ ให้ชี้ทั้งสองแพ็กเกจไปที่โคลนด้วย `dependency_overrides` เหมือนที่แอปตัวอย่างทำ:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## เชื่อมต่อและลงชื่อเข้าใช้

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` โหลด[คอนฟิกสาธารณะ](/develop/api#public-configuration) (`casama.config`) ของเซิร์ฟเวอร์ ซึ่งบอกว่าให้ลงชื่อเข้าใช้ที่ไหน หลังจากนั้นทุกการเรียก API จะแนบโทเค็นเข้าถึงของคุณ และไคลเอนต์จะรีเฟรชโทเค็นก่อนหมดอายุหนึ่งนาที

| สมาชิก | ทำอะไร |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | เชื่อมต่อกับเซิร์ฟเวอร์ ส่ง `config` ได้ถ้ามีอยู่แล้ว จะได้ประหยัดหนึ่งคำขอ |
| `signIn(email, password)` | ลงชื่อเข้าใช้ด้วยอีเมลและรหัสผ่าน คืนค่า `AuthSession` |
| `signUp(email, password)` | สร้างบัญชี คืนค่า `null` เมื่อเซิร์ฟเวอร์ส่งอีเมลยืนยันก่อน และเพิ่มหลักฐานการสมัครเมื่อเซิร์ฟเวอร์ขอ |
| `signOut()` | ลืมเซสชัน |
| `currentSession()` | เซสชัน รีเฟรชให้ถ้าใกล้หมดอายุ หรือ `null` |
| `config` | `PublicConfig` ของเซิร์ฟเวอร์: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | `AuthClient` ระดับล่างกว่า: รหัสลิงก์วิเศษ (`sendMagicLink`, `verifyEmailOtp`) การลงชื่อเข้าใช้สองขั้นตอน (`verifiedTotpFactors`, `verifyTotp`) `refresh` |
| `api` | `CasamaApi` ที่สร้างขึ้น และ `api.dio` สำหรับคำขอดิบ |

### เก็บเซสชันไว้

โดยค่าเริ่มต้น เซสชันอยู่ในหน่วยความจำ โปรแกรมของคุณจึงต้องลงชื่อเข้าใช้ใหม่ทุกครั้งที่เริ่ม ส่ง `SessionStore` เพื่อเก็บไว้:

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

SDK ยังมี `MemorySessionStore` (ค่าเริ่มต้น) และ `CallbackSessionStore` ที่อ่านเซสชันจากไลบรารีการยืนยันตัวตนอื่น แอป Flutter ที่ใช้ `supabase_flutter` อยู่แล้วส่งเซสชันต่อมาทางนี้และให้ไลบรารีนั้นรีเฟรชได้

## พื้นที่ทำงานและบอต

ไคลเอนต์มีหนึ่งพร็อพเพอร์ตีต่อหนึ่งส่วนของ API ตั้งชื่อตามแท็กในเอกสารอ้างอิง: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` และอื่นๆ บางชื่อต่างจากแท็ก: `signInCodes` (แท็ก `auth` รหัสสแกนเพื่อลงชื่อเข้าใช้) `casamaLink` (`casama-link`) `imports` (`import`) และ `localComputer` (`local computer`) ส่วนที่ไม่มีพร็อพเพอร์ตี เช่น `webhooks` และ `gallery` อยู่ที่ไคลเอนต์ที่สร้างขึ้น: `casama.api.getWebhooksApi()`

แต่ละเมธอดคืนค่า `Response` ของ Dio โดยเนื้อหาที่แยกแล้วอยู่ใน `.data`

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

สร้างบอตด้วยคีย์โมเดล:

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

## ส่งข้อความและสตรีมรอบการทำงาน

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

- **ตามให้ทันก่อน** มันขอเหตุการณ์หลัง `afterSeq` คุณจึงได้ทุกอย่างที่เกิดไปแล้ว ตามด้วยเหตุการณ์สดเมื่อเกิดขึ้น
- **เรียงลำดับ และครั้งเดียว** เหตุการณ์มาตามลำดับ `seq` อย่างเคร่งครัด และตัดรายการซ้ำทิ้ง
- **เชื่อมต่อใหม่** ถ้าการเชื่อมต่อหลุด มันจะเชื่อมต่อใหม่แบบ backoff (250 ms เพิ่มเป็นสองเท่าจนถึง 8 วินาที) และต่อจากเหตุการณ์สุดท้ายที่ส่งไป หลังล้มเหลวติดกัน `maxRetries` ครั้ง สตรีมจะจบพร้อมข้อผิดพลาด ข้อผิดพลาดฝั่งไคลเอนต์ (4xx ยกเว้น 408 และ 429) จบทันที
- **จบพร้อมรอบการทำงาน** สตรีมปิดหลัง `run.completed`, `run.failed` หรือ `run.cancelled`

หากต้องการกลับมาดูต่อภายหลัง เช่นหลังโปรแกรมของคุณเริ่มใหม่ ให้ส่ง `seq` สุดท้ายที่คุณประมวลผลเป็น `afterSeq`

### ประเภทเหตุการณ์ของรอบการทำงาน

แต่ละเหตุการณ์คือ `RunEventItem` ซึ่งเป็น sealed class ที่มีหนึ่งคลาสย่อยต่อหนึ่งประเภทเหตุการณ์ `switch` จึงช่วยตรวจว่าคุณจัดการครบแล้ว ทุกรายการมี `seq`, `type`, `runId`, `envelope` ดิบ และสำหรับประเภทที่รู้จัก จะมี `event` แบบมีชนิดที่ `payload` ของมันมีฟิลด์ต่างๆ

| คลาส | ประเภทเหตุการณ์ |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | ประเภทที่ SDK เวอร์ชันนี้ไม่รู้จัก |

ยังมีคลาสสำหรับประเภทอื่นอีก (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...) เซิร์ฟเวอร์ที่ใหม่กว่าอาจส่งประเภทที่ SDK เก่ากว่าไม่รู้จัก ซึ่งจะมาเป็น `UnknownRunEventItem` แทนที่จะทำให้แอปของคุณพัง [หน้าเว็บ HTTP API](/develop/api#event-types) อธิบายแต่ละประเภท

### แหล่งเหตุการณ์ของคุณเอง

`RunEventBuffer` คือตรรกะการเรียงลำดับเบื้องหลัง `watchRun`: ป้อนเหตุการณ์จากแหล่งใดก็ได้ (การติดตามผ่าน Realtime หรือหน้าหนึ่งจาก `GET /v1/runs/{id}/events`) แล้วมันจะปล่อยออกตามลำดับ `seq` โดยตัดรายการซ้ำทิ้ง `addAll` รับรายการ เช่นเหตุการณ์ที่ตามให้ทันหนึ่งหน้า `hasGap` บอกเมื่อมีเหตุการณ์ขาดไปและคุณควรดึงช่วงที่ขาดมา

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## การอนุมัติ

เมื่อบอตต้องการให้คนอนุมัติขั้นตอนหนึ่ง คุณจะได้ `ApprovalRequestedItem` อนุมัติหรือปฏิเสธ แล้วรอบการทำงานจะเดินต่อ:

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

ตั้ง `alwaysAllow: true` เพื่อเลิกถามเรื่องเครื่องมือนั้นสำหรับบอตตัวนั้น การปฏิเสธทำให้ล้มเหลวเฉพาะขั้นตอนนั้น `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` แสดงทุกอย่างที่รออยู่ ดู[ความเป็นอิสระและการอนุมัติ](/guide/autonomy)

## ยกเลิกรอบการทำงาน

```dart
await casama.runs.cancelRun(id: runId);
```

รอบการทำงานจะหยุดภายในประมาณสองวินาที และ `watchRun` จบด้วย `RunCancelledItem`

## ข้อผิดพลาด

การเรียก API จะโยน `DioException` ของ Dio `problemOf` แปลงเป็น[รายละเอียดปัญหา](/develop/api#errors)ของ API พร้อม `code` ที่คงที่:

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

การลงชื่อเข้าใช้ที่ล้มเหลวโยน `AuthException` พร้อม `message` และ `statusCode` จากเซิร์ฟเวอร์ยืนยันตัวตน

## ตัวช่วยอื่นๆ

| เมธอด | ทำอะไร |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | อัปโหลดไฟล์ไปยังคอมพิวเตอร์ของบอต |
| `downloadComputerFile(computerId, path)` | ดาวน์โหลดไฟล์เป็นไบต์ |
| `terminalEndpoint(computerId, {cols, rows})` | URL ของ WebSocket และเฮดเดอร์สำหรับเทอร์มินัลแบบโต้ตอบ |
| `transcribe(botId, audio, {mime, language})` | แปลงเสียงที่อัดไว้เป็นข้อความด้วยคีย์แปลงเสียงเป็นข้อความของพื้นที่ทำงาน |

เว็บไซต์และโดเมน (D-329) เป็น API ที่สร้างขึ้นเหมือนส่วนอื่น: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) และ `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` และสำหรับโดเมนที่ซื้อ `listDomainRecords`, `addDomainRecord`, `renewDomain` และอื่นๆ) ดู[เว็บไซต์และโดเมน](/guide/sites-and-domains)

[ชุดรวม](/develop/packs)คือ `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` และ `listGalleryPacks`

ไลบรารีอีกสองตัวต้องใช้ `dart:io` จึงนำเข้าแยกต่างหากและใช้บนเว็บไม่ได้:

- `package:casama_sdk/chatgpt_sign_in.dart` มี `signInWithChatGpt` ซึ่งเชื่อมต่อแพ็กเกจ ChatGPT ผ่านเบราว์เซอร์ เหมือนที่ `casama credential chatgpt` ทำ มันฟังที่พอร์ต loopback เพื่อรอการลงชื่อเข้าใช้ตอบกลับมา และเลิกรอหลัง `timeout` (ค่าเริ่มต้น 10 นาที) โทเค็นอยู่บนเซิร์ฟเวอร์ OpenAI ปฏิเสธรหัสจากการลงชื่อเข้าใช้ครั้งแรกของคนบนเซิร์ฟเวอร์ (เซิร์ฟเวอร์ตอบ `chatgpt_sign_in_retry`) ฟังก์ชันจึงเริ่มการลงชื่อเข้าใช้ครั้งที่สองเองและส่งแท็บเบราว์เซอร์เดิมกลับไปที่ OpenAI หนึ่งครั้ง ส่วนข้อผิดพลาดอื่นจะถูกโยนออกมาตามที่เป็น
- `package:casama_sdk/casama_link.dart` คือ Casama Link สำหรับเซิร์ฟเวอร์ที่โฮสต์เอง ส่วนที่ `casama selfhost remote` และแอปเดสก์ท็อปใช้ร่วมกัน: `CasamaLinkClient` สำหรับการเรียกไปยัง Casama Cloud และ `RemoteAccessSetup` ที่เชื่อมเซิร์ฟเวอร์และเปิดหรือปิดการเข้าถึงระยะไกลให้สแตกในโฟลเดอร์หนึ่ง ดู[ใช้เซิร์ฟเวอร์ของคุณบนโทรศัพท์](/self-hosting/remote-access)

## แอปตัวอย่าง

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) คือโปรแกรมภายนอกขนาดเล็กที่พึ่งพา `casama_sdk` แบบเดียวกับแอปของคุณ มันสมัคร (หรือลงชื่อเข้าใช้) สร้างพื้นที่ทำงาน เพิ่มคีย์ OpenRouter สร้างบอต ส่งหนึ่งข้อความ และสตรีมรอบการทำงาน:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` มีค่าเริ่มต้นเป็น `http://localhost:8787` ซึ่งเป็นเซิร์ฟเวอร์ที่รันบนเครื่องของคุณ `--model` เลือกโมเดล ถ้าไม่ระบุ จะใช้ค่าเริ่มต้นของเซิร์ฟเวอร์สำหรับคีย์ OpenRouter

แพ็กเกจยังมีตัวอย่างที่สั้นกว่าใน `dart/casama_sdk/example/example.dart`: ส่งข้อความไปยังบทสนทนาที่มีอยู่และพิมพ์คำตอบ

## ที่เกี่ยวข้อง

- [HTTP API](/develop/api): การยืนยันตัวตน ข้อผิดพลาด และโปรโตคอลเหตุการณ์
- [เอกสารอ้างอิง API](/api/): ทุกเอนด์พอยต์ ซึ่งตรงกับเมธอดของไคลเอนต์แบบหนึ่งต่อหนึ่ง
- [CLI](/develop/cli): สร้างขึ้นบน SDK ตัวนี้
- [ความเป็นอิสระและการอนุมัติ](/guide/autonomy)
