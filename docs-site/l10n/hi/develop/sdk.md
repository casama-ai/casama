# Dart SDK

`casama_sdk` Casama के लिए Dart और Flutter लाइब्रेरी है। यह पूरे [HTTP API](/develop/api) के लिए टाइप्ड क्लाइंट, टोकन के अपने आप रीफ़्रेश वाला साइन-इन, और `watchRun` देती है, जो बॉट के रन को लाइव स्ट्रीम करता है और टूटे कनेक्शन से उबर जाता है। [CLI](/develop/cli) इसी पर बना है।

टाइप्ड क्लाइंट एक अलग पैकेज `casama_api` से आता है, जो API के OpenAPI दस्तावेज़ से जनरेट होता है। `casama_sdk` उसे दोबारा एक्सपोर्ट करता है, इसलिए एक इंपोर्ट से सब मिल जाता है।

## इंस्टॉल करें

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

इसे Dart 3.13 या बाद का चाहिए। SDK का वर्शन अपने सर्वर के `api_version` (`GET /v1/config` से) के साथ मिलाकर रखें: क्लाइंट उसी सर्वर वर्शन के रूट से जनरेट होता है।

::: details इसके बजाय रिपॉज़िटरी के क्लोन का इस्तेमाल
अनरिलीज़ बदलावों पर बनाने के लिए दोनों पैकेज को `dependency_overrides` से किसी क्लोन की ओर इशारा करें, जैसा सैंपल ऐप करता है:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## कनेक्ट करें और साइन इन करें

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` सर्वर का [पब्लिक कॉन्फ़िगरेशन](/develop/api#public-configuration) (`casama.config`) लोड करता है, जो बताता है कि कहाँ साइन इन करना है। उसके बाद हर API कॉल आपका एक्सेस टोकन साथ ले जाती है, और क्लाइंट उसे एक्सपायर होने से एक मिनट पहले रीफ़्रेश करता है।

| मेंबर | यह क्या करता है |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | किसी सर्वर से कनेक्ट करें। अगर `config` पहले से आपके पास है तो उसे दें, एक अनुरोध बचेगा। |
| `signIn(email, password)` | ईमेल और पासवर्ड से साइन इन करें; `AuthSession` लौटाता है |
| `signUp(email, password)` | खाता बनाएँ। जब सर्वर पहले पुष्टि का ईमेल भेजे तो `null` लौटाता है। सर्वर माँगे तो साइन-अप प्रमाण जोड़ देता है। |
| `signOut()` | सेशन भुला दें |
| `currentSession()` | सेशन, एक्सपायर होने वाला हो तो रीफ़्रेश किया हुआ, या `null` |
| `config` | सर्वर का `PublicConfig`: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | निचले स्तर का `AuthClient`: मैजिक-लिंक कोड (`sendMagicLink`, `verifyEmailOtp`), टू-स्टेप साइन-इन (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | जनरेट किया `CasamaApi`, और कच्चे अनुरोधों के लिए `api.dio` |

### सेशन सँभालकर रखें

डिफ़ॉल्ट रूप से सेशन मेमोरी में रहता है, इसलिए आपका प्रोग्राम हर बार शुरू होने पर साइन इन करता है। उसे रखने के लिए `SessionStore` दें:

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

SDK में `MemorySessionStore` (डिफ़ॉल्ट) और `CallbackSessionStore` भी है, जो सेशन किसी दूसरी ऑथ लाइब्रेरी से पढ़ता है। जो Flutter ऐप पहले से `supabase_flutter` इस्तेमाल करता है, वह इस तरह अपना सेशन सौंप सकता है और उस लाइब्रेरी से उसे रीफ़्रेश करा सकता है।

## वर्कस्पेस और बॉट

क्लाइंट में हर API क्षेत्र के लिए एक प्रॉपर्टी है, जिसका नाम रेफ़रेंस के टैग पर है: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` और कई और। कुछ नाम अपने टैग से अलग हैं: `signInCodes` (`auth` टैग, स्कैन करके साइन-इन के कोड), `casamaLink` (`casama-link`), `imports` (`import`) और `localComputer` (`local computer`)। जिन क्षेत्रों की प्रॉपर्टी नहीं है, जैसे `webhooks` और `gallery`, वे जनरेट किए क्लाइंट पर हैं: `casama.api.getWebhooksApi()`।

हर मेथड एक Dio `Response` लौटाता है; पार्स की हुई बॉडी `.data` में है।

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

मॉडल कुंजी के साथ बॉट बनाएँ:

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

## संदेश भेजें और रन स्ट्रीम करें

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

- **पहले पीछे का सब कुछ।** यह `afterSeq` के बाद के इवेंट माँगता है, इसलिए जो हो चुका वह सब मिलता है, फिर लाइव इवेंट जैसे-जैसे आएँ।
- **क्रम से, एक बार।** इवेंट सख़्ती से `seq` के क्रम में आते हैं, दोहराव हटाकर।
- **दोबारा कनेक्शन।** कनेक्शन टूटे तो यह बैकऑफ़ के साथ फिर जुड़ता है (250 ms, दोगुना होता हुआ 8 सेकंड तक) और आख़िरी दिए इवेंट के बाद से फिर शुरू करता है। लगातार `maxRetries` बार नाकाम होने पर स्ट्रीम एरर के साथ ख़त्म हो जाती है। क्लाइंट एरर (4xx, 408 और 429 को छोड़कर) उसे तुरंत ख़त्म कर देते हैं।
- **रन के साथ ख़त्म।** `run.completed`, `run.failed` या `run.cancelled` के बाद स्ट्रीम बंद हो जाती है।

बाद में देखना फिर शुरू करने के लिए, जैसे आपके प्रोग्राम के रीस्टार्ट के बाद, आख़िरी प्रोसेस किया `seq` `afterSeq` के रूप में दें।

### रन इवेंट के प्रकार

हर इवेंट एक `RunEventItem` है, एक sealed क्लास जिसकी हर इवेंट प्रकार के लिए एक सबक्लास है, इसलिए `switch` जाँच सकता है कि आपने सबको सँभाला है। हर आइटम में `seq`, `type`, `runId`, कच्चा `envelope` और जाने-पहचाने प्रकारों के लिए टाइप्ड `event` होता है, जिसके `payload` में फ़ील्ड हैं।

| क्लास | इवेंट प्रकार |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | ऐसा प्रकार जिसे इस SDK वर्शन ने नहीं जाना |

बाकी प्रकारों के लिए भी क्लास हैं (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...)। नया सर्वर ऐसे प्रकार भेज सकता है जिन्हें पुराना SDK नहीं जानता; वे आपके ऐप को तोड़ने की जगह `UnknownRunEventItem` के रूप में आते हैं। हर प्रकार का वर्णन [HTTP API पेज](/develop/api#event-types) में है।

### आपका अपना इवेंट स्रोत

`RunEventBuffer` `watchRun` के पीछे का क्रम तय करने वाला तर्क है: उसे किसी भी स्रोत से इवेंट दें (Realtime सब्सक्रिप्शन, `GET /v1/runs/{id}/events` का कोई पेज) और वह उन्हें `seq` के क्रम में, दोहराव हटाकर, आगे देता है। `addAll` सूची लेता है, जैसे पीछे के इवेंट का पेज। `hasGap` बताता है कि कोई इवेंट छूटा है और आपको खाली जगह मँगवानी चाहिए।

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## मंज़ूरियाँ

जब बॉट को किसी चरण के लिए व्यक्ति की मंज़ूरी चाहिए, तो आपको `ApprovalRequestedItem` मिलता है। उसे मंज़ूर करें या अस्वीकार करें, और रन आगे बढ़ता है:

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

उस बॉट के उस टूल के बारे में पूछना बंद करने के लिए `alwaysAllow: true` सेट करें। अस्वीकार करने से सिर्फ़ वही चरण फ़ेल होता है। `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` इंतज़ार कर रही हर चीज़ की सूची देता है। [आज़ादी और मंज़ूरियाँ](/guide/autonomy) देखें।

## रन रद्द करें

```dart
await casama.runs.cancelRun(id: runId);
```

रन करीब दो सेकंड में रुक जाता है और `watchRun` एक `RunCancelledItem` के साथ ख़त्म होता है।

## एरर

API कॉल Dio का `DioException` फेंकती हैं। `problemOf` उसे API के [प्रॉब्लम डिटेल](/develop/api#errors) में बदलता है, जिसमें एक स्थिर `code` होता है:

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

साइन-इन की नाकामी `AuthException` फेंकती है, जिसमें ऑथ सर्वर का `message` और `statusCode` होता है।

## दूसरे हेल्पर

| मेथड | यह क्या करता है |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | बॉट के कंप्यूटर पर फ़ाइल अपलोड करें |
| `downloadComputerFile(computerId, path)` | फ़ाइल बाइट के रूप में डाउनलोड करें |
| `terminalEndpoint(computerId, {cols, rows})` | इंटरैक्टिव टर्मिनल के लिए WebSocket URL और हेडर |
| `transcribe(botId, audio, {mime, language})` | वर्कस्पेस की स्पीच-टू-टेक्स्ट कुंजी से आवाज़ की रिकॉर्डिंग को टेक्स्ट में बदलें |

साइट और डोमेन (D-329) बाकी की तरह जनरेट किए API हैं: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) और `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, और खरीदे डोमेन के लिए `listDomainRecords`, `addDomainRecord`, `renewDomain` और बाकी)। [साइट और डोमेन](/guide/sites-and-domains) देखें।

[पैक](/develop/packs) `client.packs` हैं: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` और `listGalleryPacks`।

दो और लाइब्रेरी को `dart:io` चाहिए, इसलिए वे अलग इंपोर्ट हैं और वेब पर नहीं चलतीं:

- `package:casama_sdk/chatgpt_sign_in.dart` में `signInWithChatGpt` है, जो ब्राउज़र के ज़रिए ChatGPT प्लान कनेक्ट करता है, जैसे `casama credential chatgpt` करता है। यह साइन-इन के लौटने के लिए लूपबैक पोर्ट पर सुनता है और `timeout` (डिफ़ॉल्ट 10 मिनट) के बाद हार मान लेता है। टोकन सर्वर पर ही रहते हैं। OpenAI किसी व्यक्ति के सर्वर पर पहले साइन-इन का कोड ठुकरा देता है (सर्वर `chatgpt_sign_in_retry` जवाब देता है), इसलिए फ़ंक्शन खुद दूसरा साइन-इन शुरू करता है और उसी ब्राउज़र टैब को एक बार फिर OpenAI पर भेजता है; बाकी जो हो, वह जैसा आया वैसा ही फेंका जाता है।
- `package:casama_sdk/casama_link.dart` सेल्फ़-होस्टेड सर्वर के लिए Casama Link है, वह हिस्सा जो `casama selfhost remote` और डेस्कटॉप ऐप साझा करते हैं: Casama Cloud को कॉल के लिए `CasamaLinkClient`, और `RemoteAccessSetup`, जो सर्वर को लिंक करता है और किसी फ़ोल्डर के स्टैक के लिए रिमोट एक्सेस चालू या बंद करता है। [अपने फ़ोन पर अपना सर्वर इस्तेमाल करें](/self-hosting/remote-access) देखें।

## सैंपल ऐप

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) एक छोटा बाहरी प्रोग्राम है जो `casama_sdk` पर वैसे ही निर्भर है जैसे आपका ऐप होगा। यह साइन-अप (या साइन-इन) करता है, वर्कस्पेस बनाता है, OpenRouter कुंजी जोड़ता है, बॉट बनाता है, एक संदेश भेजता है और रन स्ट्रीम करता है:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` का डिफ़ॉल्ट `http://localhost:8787` है, यानी आपकी मशीन पर चलता सर्वर। `--model` मॉडल चुनता है; उसके बिना OpenRouter कुंजियों के लिए सर्वर का डिफ़ॉल्ट।

पैकेज में `dart/casama_sdk/example/example.dart` में एक और छोटा उदाहरण भी है: मौजूदा बातचीत को संदेश भेजें और जवाब प्रिंट करें।

## संबंधित

- [HTTP API](/develop/api): ऑथेंटिकेशन, एरर और इवेंट प्रोटोकॉल
- [API रेफ़रेंस](/api/): हर एंडपॉइंट, जो क्लाइंट के मेथड से एक-एक करके मेल खाता है
- [CLI](/develop/cli): इसी SDK पर बना
- [आज़ादी और मंज़ूरियाँ](/guide/autonomy)
