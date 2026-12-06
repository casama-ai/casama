# Dart SDK

`casama_sdk` هي مكتبة Dart وFlutter الخاصة بـ Casama. تعطيك عميلًا محدد الأنواع لكامل [HTTP API](/develop/api)، وتسجيل دخول مع تحديث تلقائي للرمز، و`watchRun`، التي تبث عملية تشغيل البوت مباشرة وتتعافى من انقطاع الاتصال. وقد بُنيت [CLI](/develop/cli) عليها.

يأتي العميل محدد الأنواع من حزمة منفصلة، `casama_api`، مولَّدة من مستند OpenAPI للـ API. وتعيد `casama_sdk` تصديرها، لذا يعطيك استيراد واحد كل شيء.

## التثبيت

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

تحتاج إلى Dart 3.13 أو أحدث. أبقِ إصدار SDK متوافقًا مع `api_version` لخادمك (من `GET /v1/config`): يُولَّد العميل من مسارات إصدار ذلك الخادم.

::: details استخدام نسخة من المستودع بدلًا من ذلك
للبناء على تغييرات لم تُصدر بعد، وجّه الحزمتين إلى نسخة من المستودع بـ `dependency_overrides`، كما يفعل التطبيق النموذجي:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## الاتصال وتسجيل الدخول

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

تحمّل `CasamaClient.connect` [الإعدادات العامة](/develop/api#public-configuration) للخادم (`casama.config`)، التي تحدد أين يتم تسجيل الدخول. بعد ذلك، يحمل كل استدعاء API رمز الوصول الخاص بك، ويحدّثه العميل قبل انتهاء صلاحيته بدقيقة.

| العضو | ما يفعله |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | الاتصال بخادم. مرّر `config` إن كان لديك بالفعل لتوفير طلب. |
| `signIn(email, password)` | تسجيل الدخول بالبريد الإلكتروني وكلمة المرور؛ يُرجع `AuthSession` |
| `signUp(email, password)` | إنشاء حساب. يُرجع `null` عندما يرسل الخادم رسالة تأكيد أولًا. ويضيف إثبات تسجيل عندما يطلبه الخادم. |
| `signOut()` | نسيان الجلسة |
| `currentSession()` | الجلسة، محدّثة إذا كانت على وشك الانتهاء، أو `null` |
| `config` | `PublicConfig` الخاص بالخادم: `productName`، `apiVersion`، `defaultModels`، `billingEnabled`، ... |
| `auth` | `AuthClient` في المستوى الأدنى: رموز الروابط السحرية (`sendMagicLink`، `verifyEmailOtp`)، وتسجيل الدخول بخطوتين (`verifiedTotpFactors`، `verifyTotp`)، و`refresh` |
| `api` | `CasamaApi` المولَّد، و`api.dio` للطلبات الخام |

### الاحتفاظ بالجلسة

افتراضيًا تُحفظ الجلسة في الذاكرة، لذا يسجّل برنامجك الدخول في كل مرة يبدأ فيها. مرّر `SessionStore` للاحتفاظ بها:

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

تتضمن SDK أيضًا `MemorySessionStore` (الافتراضي) و`CallbackSessionStore`، الذي يقرأ الجلسة من مكتبة مصادقة أخرى. ويمكن لتطبيق Flutter يستخدم `supabase_flutter` بالفعل أن يسلّم جلسته بهذه الطريقة ويترك تلك المكتبة تحدّثها.

## مساحات العمل والبوتات

للعميل خاصية واحدة لكل مجال في واجهة API، مسماة على وسوم المرجع: `workspaces`، `bots`، `chat`، `runs`، `credentials`، `approvals`، `memory`، `routines`، `skills`، `projects`، `files`، `computers`، `integrations`، `usage`، `billing`، `privacy` وغيرها. تختلف بعض الأسماء عن وسومها: `signInCodes` (الوسم `auth`، رموز تسجيل الدخول بالمسح)، و`casamaLink` (`casama-link`)، و`imports` (`import`)، و`localComputer` (`local computer`). والمجالات التي ليس لها خاصية، مثل `webhooks` و`gallery`، موجودة على العميل المولَّد: `casama.api.getWebhooksApi()`.

تُرجع كل طريقة `Response` من Dio؛ والنص الأساسي المحلل في `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

إنشاء بوت بمفتاح نموذج:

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

## إرسال رسالة وبث عملية التشغيل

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

- **اللحاق أولًا.** تطلب الأحداث بعد `afterSeq`، فتحصل على كل ما حدث بالفعل، ثم على الأحداث المباشرة فور وصولها.
- **بالترتيب، ومرة واحدة.** تصل الأحداث بترتيب `seq` تمامًا، مع إسقاط المكرر منها.
- **إعادة الاتصال.** إذا انقطع الاتصال، تعيد الاتصال مع تراجع تدريجي (250 ms، تتضاعف حتى 8 ثوانٍ) وتستأنف بعد آخر حدث سلّمته. بعد `maxRetries` من الإخفاقات المتتالية، ينتهي البث بالخطأ. وأخطاء العميل (4xx، باستثناء 408 و429) تنهيه فورًا.
- **ينتهي مع عملية التشغيل.** يُغلق البث بعد `run.completed` أو `run.failed` أو `run.cancelled`.

لاستئناف المتابعة لاحقًا، مثلًا بعد إعادة تشغيل برنامجك، مرّر آخر `seq` عالجته كقيمة `afterSeq`.

### أنواع أحداث التشغيل

كل حدث هو `RunEventItem`، فئة مختومة لها فئة فرعية لكل نوع حدث، لذا يمكن لـ `switch` التحقق من أنك تعاملت معها كلها. لكل عنصر `seq` و`type` و`runId` و`envelope` الخام، وللأنواع المعروفة `event` محدد النوع يحتوي `payload` الخاص به على الحقول.

| الفئة | نوع الحدث |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`، `MessageCompletedItem` | `message.delta`، `message.completed` |
| `ToolStartedItem`، `ToolOutputItem`، `ToolCompletedItem`، `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`، `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`، `RunFailedItem`، `RunCancelledItem` | `run.completed`، `run.failed`، `run.cancelled` |
| `UnknownRunEventItem` | نوع لا يعرفه إصدار SDK هذا |

توجد فئات للأنواع الأخرى أيضًا (`SecretRequestedItem`، `SubrunStartedItem`، `MemoryWrittenItem`، `SkillLoadedItem`، `ModelFallbackItem`، `CheckpointCreatedItem`، `TakeoverRequestedItem`، `UiShownItem`، ...). يمكن لخادم أحدث أن يرسل أنواعًا لا تعرفها SDK أقدم؛ فتصل كـ `UnknownRunEventItem` بدلًا من تعطيل تطبيقك. وتصف [صفحة HTTP API](/develop/api#event-types) كل نوع.

### مصدر أحداث خاص بك

`RunEventBuffer` هو منطق الترتيب وراء `watchRun`: غذّه بالأحداث من أي مصدر (اشتراك Realtime، أو صفحة من `GET /v1/runs/{id}/events`) فيطلقها بترتيب `seq` مع إسقاط المكرر. ويأخذ `addAll` قائمة، مثل صفحة من أحداث اللحاق. ويخبرك `hasGap` عندما يكون هناك حدث مفقود وعليك جلب الفجوة.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## الموافقات

عندما يحتاج البوت إلى موافقة شخص على خطوة، تحصل على `ApprovalRequestedItem`. وافق عليها أو ارفضها، فتواصل عملية التشغيل:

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

اضبط `alwaysAllow: true` للتوقف عن السؤال عن تلك الأداة لذلك البوت. الرفض يُفشل تلك الخطوة وحدها. ويسرد `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` كل ما ينتظر. راجع [الاستقلالية والموافقات](/guide/autonomy).

## إلغاء عملية تشغيل

```dart
await casama.runs.cancelRun(id: runId);
```

تتوقف عملية التشغيل خلال ثانيتين تقريبًا وتنتهي `watchRun` بـ `RunCancelledItem`.

## الأخطاء

ترمي استدعاءات الـ API استثناء `DioException` من Dio. وتحوّله `problemOf` إلى [تفاصيل المشكلة](/develop/api#errors) الخاصة بالـ API، مع `code` ثابت:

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

ترمي إخفاقات تسجيل الدخول `AuthException`، مع `message` و`statusCode` من خادم المصادقة.

## أدوات مساعدة أخرى

| الطريقة | ما تفعله |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | رفع ملف إلى كمبيوتر بوت |
| `downloadComputerFile(computerId, path)` | تنزيل ملف كبايتات |
| `terminalEndpoint(computerId, {cols, rows})` | عنوان URL الخاص بـ WebSocket والترويسات لطرفية تفاعلية |
| `transcribe(botId, audio, {mime, language})` | تحويل تسجيل صوتي إلى نص باستخدام مفتاح تحويل الكلام إلى نص الخاص بمساحة العمل |

المواقع والنطاقات (D-329) واجهات API مولَّدة مثل البقية: `client.sites` (`listSites`، `checkSiteAddress`، `publishSite`، `unpublishSite`) و`client.domains` (`listDomains`، `connectDomain`، `getDomain`، `checkDomain`، `updateDomain`، `deleteDomain`، `searchDomains`، وللنطاقات المشتراة `listDomainRecords` و`addDomainRecord` و`renewDomain` وغيرها). راجع [المواقع والنطاقات](/guide/sites-and-domains).

[الحزم](/develop/packs) موجودة في `client.packs`: `previewPack`، `installPack`، `listPacks`، `getPackUpdate`، `updatePack`، `removePack`، `exportPack`، `sharePack` و`listGalleryPacks`.

مكتبتان أخريان تحتاجان إلى `dart:io`، لذا تُستوردان بشكل منفصل ولا تعملان على الويب:

- تحتوي `package:casama_sdk/chatgpt_sign_in.dart` على `signInWithChatGpt`، التي تربط خطة ChatGPT عبر المتصفح، كما يفعل `casama credential chatgpt`. تستمع على منفذ loopback لعودة تسجيل الدخول وتتوقف بعد `timeout` (الافتراضي 10 دقائق). تبقى الرموز على الخادم. ترفض OpenAI رمز أول تسجيل دخول للشخص على خادم (يرد الخادم بـ `chatgpt_sign_in_retry`)، لذا تبدأ الدالة تسجيل دخول ثانيًا بنفسها وتعيد علامة تبويب المتصفح نفسها إلى OpenAI، مرة واحدة؛ وأي شيء آخر يُرمى كما جاء.
- `package:casama_sdk/casama_link.dart` هي Casama Link لخادم مستضاف ذاتيًا، الجزء المشترك بين `casama selfhost remote` وتطبيق سطح المكتب: `CasamaLinkClient` للاستدعاءات إلى Casama Cloud، و`RemoteAccessSetup`، التي تربط خادمًا وتفعّل الوصول عن بُعد أو توقفه لمجموعة الخدمات الموجودة في مجلد. راجع [استخدام خادمك على هاتفك](/self-hosting/remote-access).

## التطبيق النموذجي

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) برنامج خارجي صغير يعتمد على `casama_sdk` بالطريقة التي سيعتمد بها تطبيقك. ينشئ حسابًا (أو يسجّل الدخول)، وينشئ مساحة عمل، ويضيف مفتاح OpenRouter، وينشئ بوتًا، ويرسل رسالة واحدة ويبث عملية التشغيل:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

القيمة الافتراضية لـ `--api` هي `http://localhost:8787`، خادم يعمل على جهازك. ويختار `--model` النموذج؛ ودونه يُستخدم النموذج الافتراضي للخادم لمفاتيح OpenRouter.

تحتوي الحزمة أيضًا على مثال أقصر في `dart/casama_sdk/example/example.dart`: إرسال رسالة إلى محادثة موجودة وطباعة الرد.

## ذو صلة

- [HTTP API](/develop/api): المصادقة، والأخطاء، وبروتوكول الأحداث
- [مرجع API](/api/): كل نقطة نهاية، وتقابل كل منها طريقة واحدة في العميل
- [CLI](/develop/cli): مبنية على هذه SDK
- [الاستقلالية والموافقات](/guide/autonomy)
