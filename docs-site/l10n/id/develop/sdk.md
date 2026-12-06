# SDK Dart

`casama_sdk` adalah library Dart dan Flutter untuk Casama. Library ini memberimu klien bertipe untuk seluruh [HTTP API](/develop/api), login dengan refresh token otomatis, dan `watchRun`, yang men-stream eksekusi bot secara langsung dan pulih dari koneksi yang terputus. [CLI](/develop/cli) dibangun di atasnya.

Klien bertipe berasal dari paket terpisah, `casama_api`, yang dibuat dari dokumen OpenAPI milik API. `casama_sdk` mengekspor ulang paket itu, jadi satu import memberimu semuanya.

## Instalasi

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Memerlukan Dart 3.13 atau yang lebih baru. Selaraskan versi SDK dengan `api_version` server-mu (dari `GET /v1/config`): klien dibuat dari rute versi server tersebut.

::: details Memakai clone repositori sebagai gantinya
Untuk build dengan perubahan yang belum dirilis, arahkan kedua paket ke clone dengan `dependency_overrides`, seperti yang dilakukan aplikasi contoh:

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## Hubungkan dan masuk

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect` memuat [konfigurasi publik](/develop/api#public-configuration) server (`casama.config`), yang menyebutkan tempat untuk masuk. Setelah itu, setiap panggilan API membawa access token-mu, dan klien memperbaruinya satu menit sebelum kedaluwarsa.

| Anggota | Fungsinya |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | Terhubung ke server. Berikan `config` jika kamu sudah memilikinya untuk menghemat satu permintaan. |
| `signIn(email, password)` | Masuk dengan email dan kata sandi; mengembalikan `AuthSession` |
| `signUp(email, password)` | Membuat akun. Mengembalikan `null` saat server mengirim email konfirmasi lebih dulu. Menambahkan bukti pendaftaran saat server memintanya. |
| `signOut()` | Melupakan sesi |
| `currentSession()` | Sesi, diperbarui jika hampir kedaluwarsa, atau `null` |
| `config` | `PublicConfig` milik server: `productName`, `apiVersion`, `defaultModels`, `billingEnabled`, ... |
| `auth` | `AuthClient` tingkat lebih rendah: kode magic link (`sendMagicLink`, `verifyEmailOtp`), login dua langkah (`verifiedTotpFactors`, `verifyTotp`), `refresh` |
| `api` | `CasamaApi` yang dibuat otomatis, dan `api.dio` untuk permintaan mentah |

### Menyimpan sesi

Secara default sesi ada di memori, jadi programmu masuk setiap kali dijalankan. Berikan `SessionStore` untuk menyimpannya:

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

SDK juga punya `MemorySessionStore` (default) dan `CallbackSessionStore`, yang membaca sesi dari library autentikasi lain. Aplikasi Flutter yang sudah memakai `supabase_flutter` bisa menyerahkan sesinya dengan cara ini dan membiarkan library itu yang memperbaruinya.

## Ruang kerja dan bot

Klien punya satu properti per area API, dinamai sesuai tag di referensi: `workspaces`, `bots`, `chat`, `runs`, `credentials`, `approvals`, `memory`, `routines`, `skills`, `projects`, `files`, `computers`, `integrations`, `usage`, `billing`, `privacy` dan lainnya. Beberapa nama berbeda dari tag-nya: `signInCodes` (tag `auth`, kode pindai untuk masuk), `casamaLink` (`casama-link`), `imports` (`import`) dan `localComputer` (`local computer`). Area tanpa properti, seperti `webhooks` dan `gallery`, ada di klien yang dibuat otomatis: `casama.api.getWebhooksApi()`.

Setiap metode mengembalikan `Response` Dio; isi yang sudah di-parse ada di `.data`.

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

Membuat bot dengan kunci model:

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

## Mengirim pesan dan men-stream eksekusi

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

- **Mengejar ketertinggalan dulu.** Metode ini meminta event setelah `afterSeq`, jadi kamu mendapat semua yang sudah terjadi, lalu event langsung saat datang.
- **Berurutan, sekali saja.** Event datang ketat berdasarkan `seq`, dengan duplikat dibuang.
- **Menyambung ulang.** Jika koneksi terputus, metode ini menyambung ulang dengan backoff (250 ms, berlipat dua hingga 8 detik) dan melanjutkan setelah event terakhir yang dikirimnya. Setelah `maxRetries` kegagalan berturut-turut, stream berakhir dengan error. Error klien (4xx, kecuali 408 dan 429) langsung mengakhirinya.
- **Berakhir bersama eksekusi.** Stream ditutup setelah `run.completed`, `run.failed` atau `run.cancelled`.

Untuk melanjutkan pemantauan nanti, misalnya setelah programmu dimulai ulang, berikan `seq` terakhir yang kamu proses sebagai `afterSeq`.

### Jenis event eksekusi

Setiap event adalah `RunEventItem`, sealed class dengan satu subclass per jenis event, jadi `switch` bisa memeriksa apakah kamu sudah menangani semuanya. Setiap item punya `seq`, `type`, `runId`, `envelope` mentah dan, untuk jenis yang dikenal, `event` bertipe yang `payload`-nya berisi kolom-kolomnya.

| Class | Jenis event |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | Jenis yang tidak dikenal versi SDK ini |

Ada juga class untuk jenis lainnya (`SecretRequestedItem`, `SubrunStartedItem`, `MemoryWrittenItem`, `SkillLoadedItem`, `ModelFallbackItem`, `CheckpointCreatedItem`, `TakeoverRequestedItem`, `UiShownItem`, ...). Server yang lebih baru bisa mengirim jenis yang tidak dikenal SDK lama; jenis itu datang sebagai `UnknownRunEventItem` alih-alih merusak aplikasimu. [Halaman HTTP API](/develop/api#event-types) menjelaskan setiap jenis.

### Sumber event milikmu sendiri

`RunEventBuffer` adalah logika pengurutan di balik `watchRun`: beri event dari sumber mana pun (langganan Realtime, satu halaman dari `GET /v1/runs/{id}/events`) dan ia melepaskannya sesuai urutan `seq` dengan duplikat dibuang. `addAll` menerima daftar, seperti satu halaman event untuk mengejar ketertinggalan. `hasGap` memberi tahu saat ada event yang hilang dan kamu perlu mengambil celahnya.

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## Persetujuan

Saat bot memerlukan seseorang untuk menyetujui suatu langkah, kamu menerima `ApprovalRequestedItem`. Setujui atau tolak, dan eksekusi berlanjut:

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

Atur `alwaysAllow: true` agar tidak ditanya lagi tentang alat itu untuk bot itu. Penolakan hanya menggagalkan langkah itu. `casama.approvals.listApprovals(orgId: org.id, status: 'pending')` menampilkan semua yang sedang menunggu. Lihat [Otonomi dan persetujuan](/guide/autonomy).

## Batalkan eksekusi

```dart
await casama.runs.cancelRun(id: runId);
```

Eksekusi berhenti dalam sekitar dua detik dan `watchRun` berakhir dengan `RunCancelledItem`.

## Error

Panggilan API melempar `DioException` milik Dio. `problemOf` mengubahnya menjadi [problem details](/develop/api#errors) API, dengan `code` yang stabil:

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

Kegagalan login melempar `AuthException`, dengan `message` dan `statusCode` dari server autentikasi.

## Helper lain

| Metode | Fungsinya |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | Mengunggah file ke komputer bot |
| `downloadComputerFile(computerId, path)` | Mengunduh file sebagai byte |
| `terminalEndpoint(computerId, {cols, rows})` | URL WebSocket dan header untuk terminal interaktif |
| `transcribe(botId, audio, {mime, language})` | Mengubah rekaman suara menjadi teks dengan kunci speech-to-text ruang kerja |

Situs dan domain (D-329) adalah API yang dibuat otomatis seperti lainnya: `client.sites` (`listSites`, `checkSiteAddress`, `publishSite`, `unpublishSite`) dan `client.domains` (`listDomains`, `connectDomain`, `getDomain`, `checkDomain`, `updateDomain`, `deleteDomain`, `searchDomains`, dan untuk domain yang dibeli `listDomainRecords`, `addDomainRecord`, `renewDomain` dan lainnya). Lihat [Situs dan domain](/guide/sites-and-domains).

[Bundel](/develop/packs) ada di `client.packs`: `previewPack`, `installPack`, `listPacks`, `getPackUpdate`, `updatePack`, `removePack`, `exportPack`, `sharePack` dan `listGalleryPacks`.

Dua library lain memerlukan `dart:io`, jadi keduanya diimpor terpisah dan tidak berfungsi di web:

- `package:casama_sdk/chatgpt_sign_in.dart` punya `signInWithChatGpt`, yang menghubungkan paket ChatGPT lewat browser, seperti `casama credential chatgpt`. Fungsi ini mendengarkan di port loopback sampai login kembali dan menyerah setelah `timeout` (default 10 menit). Token tetap ada di server. OpenAI menolak kode dari login pertama seseorang di sebuah server (server menjawab `chatgpt_sign_in_retry`), jadi fungsi ini memulai login kedua sendiri dan mengirim tab browser yang sama kembali ke OpenAI, sekali saja; hal lain dilempar apa adanya.
- `package:casama_sdk/casama_link.dart` adalah Casama Link untuk server host mandiri, bagian yang dipakai bersama oleh `casama selfhost remote` dan aplikasi desktop: `CasamaLinkClient` untuk panggilan ke Casama Cloud, dan `RemoteAccessSetup`, yang menautkan server serta menyalakan atau mematikan akses jarak jauh untuk stack di sebuah folder. Lihat [Gunakan servermu di ponsel](/self-hosting/remote-access).

## Aplikasi contoh

[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample) adalah program eksternal kecil yang bergantung pada `casama_sdk` seperti aplikasimu nanti. Program ini mendaftar (atau masuk), membuat ruang kerja, menambahkan kunci OpenRouter, membuat bot, mengirim satu pesan, dan men-stream eksekusinya:

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api` default-nya `http://localhost:8787`, server yang berjalan di mesinmu. `--model` memilih model; tanpanya, dipakai default server untuk kunci OpenRouter.

Paket ini juga punya contoh yang lebih singkat di `dart/casama_sdk/example/example.dart`: mengirim pesan ke percakapan yang sudah ada dan mencetak balasannya.

## Terkait

- [HTTP API](/develop/api): autentikasi, error, dan protokol event
- [Referensi API](/api/): setiap endpoint, yang sesuai satu per satu dengan metode klien
- [CLI](/develop/cli): dibangun di atas SDK ini
- [Otonomi dan persetujuan](/guide/autonomy)
