# Dart SDK

`casama_sdk`, Casama için Dart ve Flutter kitaplığıdır. Tüm [HTTP API](/develop/api) için tipli bir istemci, otomatik token yenilemeli oturum açma ve bir botun çalıştırmasını canlı akış olarak veren ve kopan bağlantılardan toparlanan `watchRun` sunar. [CLI](/develop/cli) bunun üzerine kuruludur.

Tipli istemci, API'nin OpenAPI belgesinden üretilen ayrı bir paketten, `casama_api` paketinden gelir. `casama_sdk` onu yeniden dışa aktarır; böylece tek bir içe aktarma size her şeyi verir.

## Kurulum

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Dart 3.13 veya üstü gerekir. SDK'nın sürümünü sunucunuzun `api_version` değeriyle (`GET /v1/config` yanıtından) uyumlu tutun: istemci, o sunucu sürümünün rotalarından üretilir.

::: details Bunun yerine deponun bir klonunu kullanmak
Yayımlanmamış değişikliklere karşı derlemek için, örnek uygulamanın yaptığı gibi `dependency_overrides` ile iki paketi de bir klona yönlendirin:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Bağlanın ve oturum açın

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect`, sunucunun nerede oturum açılacağını söyleyen [herkese açık yapılandırmasını](/develop/api#public-configuration) (`casama.config`) yükler. Bundan sonra her API çağrısı erişim token'ınızı taşır ve istemci token'ın süresi dolmadan bir dakika önce onu yeniler.

| Üye | Ne yapar |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Bir sunucuya bağlanır. Bir isteği kazanmak için `config` elinizde varsa onu verin. |
| `signIn(email, password)` | E-posta ve parolayla oturum açar; bir `AuthSession` döndürür |
| `signUp(email, password)` | Bir hesap oluşturur. Sunucu önce bir onay e-postası gönderdiğinde `null` döndürür. Sunucu isterse bir kayıt kanıtı ekler. |
| `signOut()` | Oturumu unutur |
| `currentSession()` | Oturum (süresi dolmak üzereyse yenilenmiş olarak) ya da `null` |
| `config` | Sunucunun `PublicConfig` değeri: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | Alt düzey `AuthClient`: sihirli bağlantı kodları (`sendMagicLink`, `verifyEmailOtp`), iki adımlı giriş (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | Üretilmiş `CasamaApi` ve ham istekler için `api.dio` |

### Oturumu saklayın

Varsayılan olarak oturum bellekte durur; bu yüzden programınız her başladığında oturum açar. Saklamak için bir `SessionStore` verin:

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

SDK'da ayrıca `MemorySessionStore` (varsayılan) ve oturumu başka bir kimlik doğrulama kitaplığından okuyan `CallbackSessionStore` bulunur. Zaten `supabase_flutter` kullanan bir Flutter uygulaması oturumunu bu şekilde devredebilir ve yenilemeyi o kitaplığa bırakabilir.

## Çalışma alanları ve botlar

İstemcinin, başvurunun etiketlerine göre adlandırılmış, API alanı başına bir özelliği vardır: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` ve daha fazlası. Birkaç ad etiketinden farklıdır: `signInCodes` (`auth` etiketi, taratarak oturum açma kodları), `casamaLink` (`casama-link`), `imports` (`import`) ve `localComputer` (`local computer`). `webhooks` ve `gallery` gibi özelliği olmayan alanlar üretilmiş istemcidedir: `casama.api.getWebhooksApi()`.

Her yöntem bir Dio `Response` döndürür; ayrıştırılmış gövde `.data` içindedir.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Bir model anahtarıyla bot oluşturun:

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

## Bir mesaj gönderin ve çalıştırmayı akış olarak alın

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

- **Önce yetişir.** `afterSeq` sonrasındaki olayları ister; böylece zaten olan her şeyi, ardından canlı olayları geldikçe alırsınız.
- **Sırayla ve bir kez.** Olaylar kesinlikle `seq` sırasına göre gelir, tekrarlar atılır.
- **Yeniden bağlanır.** Bağlantı koparsa geri çekilmeyle (250 ms, iki katına çıkarak en fazla 8 saniye) yeniden bağlanır ve teslim ettiği son olaydan sonra devam eder. Art arda `maxRetries` başarısızlıktan sonra akış hatayla biter. İstemci hataları (408 ve 429 dışındaki 4xx) akışı hemen bitirir.
- **Çalıştırmayla birlikte biter.** Akış `run.completed`, `run.failed` veya `run.cancelled` sonrasında kapanır.

İzlemeyi daha sonra, örneğin programınız yeniden başladıktan sonra sürdürmek için işlediğiniz son `seq` değerini `afterSeq` olarak verin.

### Çalıştırma olayı türleri

Her olay bir `RunEventItem`'dır; olay türü başına bir alt sınıfı olan mühürlü (sealed) bir sınıftır, böylece `switch` hepsini ele alıp almadığınızı denetleyebilir. Her öğede `seq`, `type`, `runId`, ham `envelope` ve bilinen türler için `payload` alanında alanları bulunan tipli bir `event` vardır.

| Sınıf | Olay türü |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Bu SDK sürümünün bilmediği bir tür |

Diğer türler için de sınıflar vardır (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Daha yeni bir sunucu, eski bir SDK'nın bilmediği türler gönderebilir; bunlar uygulamanızı bozmak yerine `UnknownRunEventItem` olarak gelir. [HTTP API sayfası](/develop/api#event-types) her türü anlatır.

### Kendi olay kaynağınız

`RunEventBuffer`, `watchRun` arkasındaki sıralama mantığıdır: ona herhangi bir kaynaktan (bir Realtime aboneliği, `GET /v1/runs/{id}/events` yanıtından bir sayfa) olay verin; olayları tekrarlar atılmış halde `seq` sırasıyla bırakır. `addAll`, yetişme olaylarından oluşan bir sayfa gibi bir liste alır. `hasGap`, bir olay eksik olduğunda ve boşluğu getirmeniz gerektiğinde bunu söyler.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Onaylar

Bot bir adımın bir kişi tarafından onaylanmasına ihtiyaç duyduğunda bir `ApprovalRequestedItem` alırsınız. Onaylayın veya reddedin; çalıştırma devam eder:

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

O bot için o araç hakkında artık sorulmaması için `alwaysAllow: true` ayarlayın. Reddetmek yalnızca o adımı başarısız kılar. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')`, bekleyen her şeyi listeler. Bkz. [Otonomi ve onaylar](/guide/autonomy).

## Bir çalıştırmayı iptal edin

```dart
await casama.runs.cancelRun(id: runId);
```

Çalıştırma yaklaşık iki saniye içinde durur ve `watchRun` bir `RunCancelledItem` ile biter.

## Hatalar

API çağrıları Dio'nun `DioException` istisnasını fırlatır. `problemOf`, onu sabit bir `code` içeren API'nin [sorun ayrıntılarına](/develop/api#errors) dönüştürür:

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

Oturum açma hataları, kimlik doğrulama sunucusunun `message` ve `statusCode` değerleriyle `AuthException` fırlatır.

## Diğer yardımcılar

| Yöntem | Ne yapar |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Bir botun bilgisayarına dosya yükler |
| `downloadComputerFile(computerId, path)` | Bir dosyayı bayt olarak indirir |
| `terminalEndpoint(computerId, {cols, rows})` | Etkileşimli bir terminal için WebSocket URL'si ve başlıkları |
| `transcribe(botId, audio, {mime, language})` | Çalışma alanının konuşmayı metne dönüştürme anahtarıyla bir ses kaydını metne çevirir |

Siteler ve alan adları (D-329) diğerleri gibi üretilmiş API'lerdir: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) ve `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains` ve satın alınmış alan adları için `listDomainRecords`, `addDomainRecord`, `renewDomain` ve diğerleri). Bkz. [Siteler ve alan adları](/guide/sites-and-domains).

[Paketler](/develop/packs), `client.packs` altındadır: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` ve `listGalleryPacks`.

İki kitaplık daha `dart:io` gerektirir; bu yüzden ayrı içe aktarılırlar ve web'de çalışmazlar:

- `package:casama_sdk/chatgpt_sign_in.dart`, `casama credential chatgpt` gibi bir ChatGPT planını tarayıcı üzerinden bağlayan `signInWithChatGpt` işlevini içerir. Oturum açmanın geri dönmesi için bir loopback portunu dinler ve `timeout` süresinden (varsayılan 10 dakika) sonra vazgeçer. Token'lar sunucuda kalır. OpenAI, bir kişinin bir sunucudaki ilk oturum açma kodunu reddeder (sunucu `chatgpt_sign_in_retry` yanıtı verir); bu yüzden işlev ikinci bir oturum açmayı kendisi başlatır ve aynı tarayıcı sekmesini bir kez OpenAI'a geri gönderir; diğer her hata geldiği gibi fırlatılır.
- `package:casama_sdk/casama_link.dart`, kendi sunucunuzda barındırılan bir sunucu için Casama Link'tir; `casama selfhost remote` ile masaüstü uygulamasının paylaştığı kısımdır: Casama Cloud'a yapılan çağrılar için `CasamaLinkClient` ve bir sunucuyu bağlayıp bir klasördeki yığın için uzaktan erişimi açan veya kapatan `RemoteAccessSetup`. Bkz. [Sunucunuzu telefonunuzda kullanın](/self-hosting/remote-access).

## Örnek uygulama

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample), `casama_sdk` paketine sizin uygulamanızın bağlanacağı şekilde bağlanan küçük, harici bir programdır. Kaydolur (veya oturum açar), bir çalışma alanı oluşturur, bir OpenRouter anahtarı ekler, bir bot oluşturur, bir mesaj gönderir ve çalıştırmayı akış olarak alır:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` varsayılan olarak makinenizde çalışan bir sunucu olan `http://localhost:8787` adresidir. `--model` modeli seçer; verilmezse sunucunun OpenRouter anahtarları için varsayılanı kullanılır.

Pakette `dart/casama_sdk/example/example.dart` içinde daha kısa bir örnek de vardır: mevcut bir sohbete mesaj gönderir ve yanıtı yazdırır.

## İlgili

- [HTTP API](/develop/api): kimlik doğrulama, hatalar ve olay protokolü
- [API başvurusu](/api/): istemcinin yöntemleriyle birebir eşleşen tüm uç noktalar
- [CLI](/develop/cli): bu SDK üzerine kuruludur
- [Otonomi ve onaylar](/guide/autonomy)
