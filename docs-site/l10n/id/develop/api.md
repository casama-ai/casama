# HTTP API

Semua yang dilakukan aplikasi Casama melewati satu HTTP API, dan kamu juga bisa memanggilnya: dari skrip shell, layanan backend, atau aplikasimu sendiri. Halaman ini membahas hal yang sama di setiap permintaan (autentikasi, error, batas laju, idempotensi) dan cara mengikuti pekerjaan bot secara langsung. Untuk setiap endpoint dan skema, lihat [referensi API](/api/).

Rute didefinisikan sekali, sebagai skema Zod di `packages/contracts`, dan dokumen OpenAPI dibuat dari situ. Jadi referensi, klien Dart, dan server tidak bisa berbeda satu sama lain.

## URL dasar dan pembuatan versi

Gunakan alamat API servermu, misalnya `https://casama.example.com`. Setiap rute ada di bawah `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Path | Isinya |
| --- | --- |
| `/v1/...` | API-nya |
| `/openapi.json` | Dokumen OpenAPI 3.1 untuk server ini |
| `/docs` | Referensi interaktif yang dibuat dari dokumen itu |
| `/healthz` | `{"status":"ok"}` selama prosesnya berjalan |
| `/readyz` | 200 saat database dan dependensi lain menjawab, 503 saat tidak |

Prefiks `/v1` hanya berubah untuk perubahan yang merusak kompatibilitas. Di dalam `/v1`, kolom, endpoint, dan jenis event baru bisa muncul kapan saja, jadi abaikan kolom yang tidak kamu kenal. Versi server ada di `api_version` dari `GET /v1/config` dan di `info.version` dari `/openapi.json`.

## Konfigurasi publik

`GET /v1/config` tidak perlu login. Endpoint ini memberi tahu klien semua yang dibutuhkannya selain alamat API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Kolom | Arti |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Di mana dan bagaimana cara masuk (lihat di bawah) |
| `billing_enabled` | Apakah paket dan paywall berlaku di server ini |
| `default_models` | ID model default untuk setiap penyedia model |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` atau `max` |
| `signup_proofs` | Bukti yang harus dibawa akun baru, jika ada: `app_check`, `pow` |
| `chatgpt_sign_in` | Apakah orang bisa menghubungkan paket ChatGPT di sini |
| `wallpapers_enabled` | Apakah pencarian foto wallpaper tersedia |
| `trace_url_template` | Tempat trace sebuah eksekusi dibuka, dengan `{trace_id}` di dalamnya, atau `null` |
| `server_voice` | Fitur suara yang ditanggung kunci milik server sendiri: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | ID klien Google yang diterima Auth, untuk lembar login Google sendiri di aplikasi |
| `sign_in_codes` | Apakah server ini membuat kode pindai untuk masuk (lihat di bawah) |
| `signups_open` | `false` saat akun baru tidak bisa dibuat di sini, jadi klien sebaiknya hanya menawarkan opsi masuk |
| `signups_by_invitation` | Apakah akun baru hanya untuk alamat email yang diundang seseorang di server ini. Juga `true` selama gerbang pendaftaran Casama Cloud aktif |
| `signup_gate` | Hanya selama gerbang Casama Cloud aktif: `{ "mode": "invite_only", "waitlist_url": "…" }`. Di luar itu, tidak ada |

Kolom setelah `default_reasoning_effort` bersifat opsional dan mungkin tidak ada di beberapa server.

## Autentikasi

API menerima **access token Supabase** (JWT) sebagai bearer token:

```http
Authorization: Bearer eyJhbGciOi...
```

Kamu mendapatkannya dengan masuk ke server Supabase Auth yang disebutkan di `/v1/config`. Casama tidak menjalankan endpoint login sendiri; Casama memverifikasi tanda tangan token dan mewajibkan `aud=authenticated` serta `role=authenticated`.

### Masuk dengan email dan kata sandi

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

Respons berisi `access_token`, `refresh_token`, dan `expires_in` (detik). Kirim access token ke Casama. Sebelum kedaluwarsa, tukar refresh token dengan pasangan baru:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Ini adalah endpoint standar Supabase Auth, jadi library klien Supabase mana pun juga bisa dipakai. [SDK Dart](/develop/sdk) dan [CLI](/develop/cli) menangani login dan refresh untukmu, termasuk kode magic link dan login dua langkah.

::: tip Login dua langkah
Ruang kerja bisa mewajibkan login dua langkah untuk pemilik dan admin-nya. Token dari login yang hanya memakai kata sandi tetap berfungsi untuk hal lainnya, tetapi tindakan admin di ruang kerja itu menjawab 403 dengan kode `mfa_required` sampai kamu memverifikasi faktor kedua (sesi `aal2`).
:::

### Bagaimana dengan kunci API ruang kerja?

Kunci API ruang kerja (`ksk_...`, dibuat admin di pengaturan ruang kerja) tidak berfungsi di `/v1`. Kunci ini untuk [endpoint MCP yang di-host](/guide/mcp) dan untuk panggilan [agent-to-agent](/develop/a2a). Untuk skrip yang memanggil REST API, masuklah sebagai orang (akun khusus cocok untuk ini) dan perbarui token seperti di atas.

### Endpoint tanpa token

Beberapa endpoint tidak memerlukan bearer token:

- `GET /v1/config`, `GET /v1/app-config` ([pengaturan aplikasi jarak jauh](/self-hosting/operations#remote-app-settings) milik pemilik) dan `GET /v1/signup/challenge`
- `GET /v1/join/preview` dan `GET /v1/referral/preview`, yang menunjukkan apa yang dibuka sebuah undangan sebelum kamu bergabung
- [rute daftar tunggu](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, yang menukar kode login yang dipindai dengan token login sekali pakai
- `/healthz` dan `/readyz`
- [webhook](/develop/webhooks) masuk di bawah `/hooks/`, yang memeriksa tanda tangan sebagai gantinya

Dua endpoint WebSocket membawa tokennya sendiri, bukan bearer token: tampilan langsung komputer (`GET /v1/computers/{id}/stream`, dengan token dari `POST /v1/computers/{id}/stream-session`) dan koneksi komputer aplikasi desktop (`GET /v1/local-computer/connect`).

### Masuk di perangkat lain dengan kode

Saat `sign_in_codes` bernilai `true` di `/v1/config`, klien yang sudah masuk bisa membuat kode sekali pakai dengan `POST /v1/auth/pairing-codes` dan menampilkannya sebagai kode QR. Perangkat lain mengirim kode yang dipindai ke `POST /v1/auth/pairing-codes/redeem` dan menerima token login sekali pakai. Aplikasi memakai ini untuk memasukkan ponsel ke server yang dijangkau lewat [Casama Link](/guide/casama-link).

## Daftar tunggu (Casama Cloud)

Casama Cloud bisa menerima akun baru hanya lewat undangan. Rute di bawah ini hanya ada di sana. Server tanpa daftar tunggu, misalnya server host mandiri, menjawab semuanya dengan 404 `waitlist_off`. Selama gerbang aktif, `GET /v1/config` membawa `signup_gate` dan `signups_by_invitation: true`.

Tanpa login. Dua yang pertama memerlukan teka-teki pendaftaran yang sudah dipecahkan (lihat `GET /v1/signup/challenge`):

| Rute | Fungsinya | Error |
| --- | --- | --- |
| `POST /v1/waitlist` | Menambahkan alamat email ke daftar tunggu. Tidak mengirim email. Jawabannya sama untuk setiap alamat | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Mengklaim kode undangan untuk alamat email, yang kemudian bisa mendaftar dengan metode login apa pun. Menerima `email`, atau sebagai gantinya ID token Apple atau Google (di bawah) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 saat kunci Apple atau Google tidak bisa diambil |
| `GET /v1/invites/preview?code=` | Menjelaskan apa itu kode undangan dan apakah masih ada sisa undangan | 404, 429 |
| `POST /v1/waitlist/leave` | Mengeluarkan alamat dari daftar tunggu, dengan token dari email "You're in"-nya | 400, 404, 429 |

Kode bisa berupa kode 6 karakter milik anggota, kode kampanye, kode sekali pakai dari email "You're in" (`XXXX-XXXX`, berlaku untuk satu alamat lagi), atau tautan undangan. `kind` di jawaban bernilai `personal`, `campaign` atau `one_time`.

**Dengan ID token.** Untuk Sign in with Apple dan lembar login Google sendiri, kirim ID token alih-alih `email`, dan alamat di dalamnya akan diizinkan masuk. Begitulah alamat "Hide My Email" Apple mendapat undangan. Lalu masuk dengan token yang sama.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

Server memeriksa tanda tangan token terhadap kunci yang dipublikasikan Apple atau Google, penerbitnya, masa berlakunya, dan audiensnya (salah satu ID klien yang diterima Auth: `APPLE_SIGNIN_APP_ID` dan `APPLE_SIGNIN_SERVICES_ID` untuk Apple, `GOOGLE_AUTH_CLIENT_ID` untuk Google). Saat token membawa klaim `nonce`, kirim nonce mentahnya sebagai `token_nonce`: klaim itu harus berupa SHA-256-nya dalam hex, sebagaimana diperiksa Auth. Alamat Google harus sudah terverifikasi.

**Saat pendaftaran.** Pendaftaran bisa membawa kode di metadata penggunanya, dan hook pendaftaran langsung mengklaimnya untuk alamat pendaftaran itu, dengan cara yang sama. Dengan supabase-js atau supabase_flutter, itu adalah `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Kode yang sudah habis memasukkan alamat ke daftar tunggu dan pendaftaran ditolak dengan kalimat yang biasa. Pendaftaran lewat email tetap memerlukan `signup_proof`-nya, dan bukti itu diperiksa sebelum kode dipakai.

Khusus pemilik instance:

| Rute | Fungsinya | Error |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Angka, gerbang, hari terakhir batch harian (`stats.last_batch`) dan satu halaman entri | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Mengizinkan masuk entri yang dipilih, atau N entri berikutnya. Mereka diizinkan masuk saat email "You're in" mereka terkirim, tidak pernah lebih dari jatah hari itu | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Mengizinkan masuk alamat secara manual | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Menghapus entri. Alamat yang dihapus tidak bisa lagi mendaftar | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Membaca gerbang pendaftaran | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Menyalakan atau mematikan gerbang dan mengatur waktu pembukaan serta angkanya. Kolom yang tidak dikirim tetap memakai nilainya. Berlaku dalam 15 detik | 400, 401, 403, 404 |

**Batch harian.** Dengan `daily_admit` di atas 0, sekali sehari mulai `batch_hour_utc` (UTC, default 15) worker memilih hingga `daily_admit` orang dari daftar tunggu, tidak pernah lebih dari kapasitas email "You're in" hari itu (`daily_emails_max`). Worker melewati hari itu dan mengirim notifikasi ke pemilik instance saat hari sebelumnya sibuk: komputer memakai 7/9 dari memori yang disisihkan untuknya (`COMPUTER_HOST_MEMORY_GB`) pada puncaknya, atau pengeluaran model dengan kunci Casama melewati 60% dari `OPENROUTER_DAILY_CAP_USD` (default 50). Pemilik tetap bisa mengizinkan orang masuk secara manual. | `GET /v1/admin/invite-campaigns` | Menampilkan daftar kode undangan kampanye | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Membuat kode kampanye dengan total tertentu | 400 `bad_code`, 401, 403, 404, 409 saat kodenya sudah ada | | `PATCH /v1/admin/invite-campaigns/{code}` | Mengubah total, tanggal, atau nama kode, atau menonaktifkannya | 400, 401, 403, 404 |

## Error

Error memakai problem details [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), dengan content type `application/problem+json` dan `code` stabil yang bisa kamu cocokkan:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Kolom | Arti |
| --- | --- |
| `code` | Stabil, bisa dibaca mesin. Cocokkan dengan ini, bukan dengan `title` atau `detail`. |
| `status` | Status HTTP, diulang |
| `title` | Nama standar status tersebut |
| `detail` | Kalimat untuk manusia. Bisa berubah. |
| `instance` | Path permintaan |
| `errors` | Untuk `validation_failed`: satu entri per kolom yang salah, dengan `path` bertitiknya |

Kode umum:

| Status | Kode | Kapan |
| --- | --- | --- |
| 400 | `validation_failed` | Isi, query, atau path tidak cocok dengan skema |
| 401 | `unauthorized` | Tidak ada bearer token di rute yang memerlukannya |
| 401 | `invalid_token` | Token rusak, kedaluwarsa, atau bukan token pengguna |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Batas paket tercapai (hanya saat penagihan aktif) |
| 402 | `out_of_credits` | Kredit ruang kerja habis, jadi komputer tidak akan menyala (hanya saat penagihan aktif) |
| 403 | `forbidden` | Kamu sudah masuk tetapi tidak diizinkan melakukan ini |
| 403 | `mfa_required` | Ruang kerja mewajibkan login dua langkah untuk ini |
| 403 | `email_unverified` | Konfirmasikan alamat emailmu sebelum menyalakan komputer |
| 403 | `workspace_suspended` | Pemilik instance menangguhkan ruang kerja ini |
| 403 | `computer_forbidden` | File komputer pribadi hanya untuk pemiliknya dan bot yang diizinkannya |
| 404 | `not_found` | Rute tidak ada |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Hal itu tidak ada atau kamu tidak bisa melihatnya |
| 409 | `run_finished` | Kamu mencoba membatalkan eksekusi yang sudah berakhir |
| 409 | `device_offline` | Aplikasi desktop komputer pribadi tidak terhubung |
| 409 | `chat_private` | Chat yang berisi data perangkat pribadi tidak bisa dibagikan secara publik |
| 422 | `idempotency_key_reused` | `Idempotency-Key` sudah dipakai untuk permintaan lain |
| 429 | `rate_limited` | Terlalu banyak permintaan; lihat `Retry-After` |
| 429 | `too_many_links` | Ruang kerja sudah mencapai jumlah harian tautan Pustaka publik |
| 500 | `internal_error` | Bug di server. Coba lagi nanti; server sudah mencatatnya. |
| 503 | `computer_unavailable` | Komputer bot tidak bisa dijangkau (sedang berhenti, bangun, atau memulai ulang). Coba lagi sebentar lagi. |
| 503 | `capacity_full` | Server tidak punya ruang untuk menyalakan komputer lain saat ini. Coba lagi dalam beberapa menit. |

Setiap respons membawa header `x-request-id`. Kirim `x-request-id`-mu sendiri untuk mengaitkan permintaan dengan log-mu, dan sertakan saat melaporkan masalah.

## Batas laju

Permintaan ke `/v1/*` dan `/hooks/*` dibatasi per menit, per pengguna yang masuk (atau per alamat IP klien tanpa token). Defaultnya 120 permintaan per menit; pengguna host mandiri bisa mengubahnya dengan `RATE_LIMIT_PER_MINUTE`.

Jika melewati batas, API menjawab 429 dengan kode `rate_limited` dan header `Retry-After` dalam detik. Tunggu selama itu, lalu coba lagi.

Jendelanya adalah satu menit tetap yang disimpan di memori proses API, jadi server yang menjalankan beberapa proses API menghitung masing-masing secara terpisah. Path [Casama Link](/guide/casama-link) di bawah `/link/`, yang dipanggil server host mandiri, mendapat batas sepuluh kali lipat.

## Kunci idempotensi

Error jaringan bisa terjadi. Untuk mengulang `POST`, `PUT`, `PATCH` atau `DELETE` tanpa menjalankannya dua kali, kirim header `Idempotency-Key` dengan nilai yang kamu buat sekali per tindakan (UUID cocok untuk ini):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Respons pertama yang bukan error server (status di bawah 500) disimpan, dan percobaan ulang dengan kunci yang sama mendapat status dan isi yang sama, dengan header `idempotent-replayed: true`.
- Kunci milik pengguna yang masuk dan disimpan selama 24 jam.
- Memakai ulang kunci untuk metode atau path lain dijawab dengan 422 `idempotency_key_reused`.
- Panjang kunci maksimal 255 karakter; yang lebih panjang dijawab dengan 400 `validation_failed`. Permintaan tanpa token, dan permintaan `GET`, mengabaikan header ini.

## Daftar dan paginasi

Sebagian besar endpoint daftar mengembalikan semua yang bisa kamu lihat dalam satu respons, dibungkus dalam objek:

```json
{ "items": [ { "id": "..." } ] }
```

Beberapa daftar dibagi per halaman, masing-masing dengan cara yang sesuai:

| Daftar | Cara paginasi |
| --- | --- |
| Event eksekusi (`GET /v1/runs/{id}/events`) | Berdasarkan nomor urut: `after_seq` dan `limit` (lihat [di bawah](#read-events-after-the-fact)) |
| Pustaka (`GET /v1/creations`) | Berdasarkan kursor: kirim kembali `next_cursor` dari respons sebagai `cursor` sampai nilainya `null` |
| Pesan dalam chat (`GET /v1/conversations/{id}/thread`) | Tanpa `limit`, seluruh cabang. Dengan `limit` (hingga 500), pesan terbaru; tambahkan `before=<message id>` untuk halaman sebelumnya |

[Referensi API](/api/) mencantumkan parameter setiap endpoint.

## Eksekusi dan event langsung

Saat kamu mengirim pesan, bot memulai **eksekusi**: satu pekerjaan, dari membaca pesanmu sampai jawaban akhirnya. Setiap langkah eksekusi adalah **event**, disimpan berurutan. Kamu bisa membacanya setelahnya, atau men-stream-nya selama eksekusi berjalan.

### Amplop event

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Kolom | Arti |
| --- | --- |
| `v` | Versi protokol, saat ini `1` |
| `run_id`, `bot_id` | Eksekusi mana, bot mana |
| `seq` | 1, 2, 3, ... per eksekusi, tanpa celah |
| `ts` | Kapan terjadinya |
| `type` | Jenis event |
| `payload` | Bergantung pada `type` |

Abaikan jenis event yang tidak kamu kenal: jenis baru ditambahkan tanpa perubahan versi.

### Jenis event

Yang paling diperhatikan kebanyakan klien:

| Jenis | Payload | Arti |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Eksekusi dimulai |
| `message.delta` | `message_id`, `text` | Potongan balasan bot; tambahkan `text` |
| `message.completed` | `message_id`, `content` | Balasan sudah lengkap; `content` adalah daftar lengkap bagiannya |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Bot mulai memakai alat |
| `tool.output` | `call_id`, `chunk` | Output dari alat yang sedang berjalan, seperti perintah shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Alat selesai |
| `tool.failed` | `call_id`, `error_code`, `message` | Alat gagal; eksekusi biasanya tetap berlanjut |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Bot menunggu seseorang menyetujui suatu langkah |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` atau `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Total berjalan untuk eksekusi ini |
| `notice` | `code`, `message` | Hal yang perlu diketahui orang tentang eksekusi ini |
| `run.completed` | `final_message_id` | Selesai. Event terakhir. |
| `run.failed` | `error_code`, `message` | Gagal. Event terakhir. |
| `run.cancelled` | `cancelled_by` | Dibatalkan. Event terakhir. |

Event lain yang mungkin kamu lihat: `secret.requested` dan `secret.resolved` (bot meminta rahasia), `takeover.requested` dan `takeover.resolved` (bot meminta seseorang mengambil alih komputernya), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` dan `subrun.completed` (pekerjaan yang diserahkan ke pembantu), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (server di komputer orang itu memintanya untuk masuk), `mcp.question` dan `mcp.question_resolved` (server MCP yang terhubung menanyakan sesuatu kepada orang itu; jawab dengan `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (kartu interaktif di chat), dan `screen.pointer` (tempat di layar komputernya sendiri yang akan diklik atau diketik bot: `x` dan `y` dalam gambar berukuran `width` kali `height`, dikirim tepat sebelum langkah itu, untuk menggambar kursor di atas layar). [Referensi API](/api/) memuat setiap payload sebagai skema (`RunEvent`).

### Membaca event setelahnya

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (default 0) mengembalikan event dengan `seq` yang lebih tinggi. `limit` bernilai 1 sampai 1000 (default 500). Untuk paginasi, panggil lagi dengan `after_seq` diisi `seq` terakhir yang kamu terima. `run_status` adalah status eksekusi saat ini: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` atau `cancelled`.

### Stream event secara langsung (SSE)

Kirim `Accept: text/event-stream` ke endpoint yang sama untuk mendapatkan stream [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- Stream pertama-tama mengirim setiap event tersimpan setelah `after_seq`, lalu event langsung saat terjadi.
- Setiap `run_event` memakai `seq` event sebagai `id` SSE-nya.
- Selama tidak ada yang terjadi, event `ping` datang setiap 15 detik. Abaikan saja.
- Server menutup stream setelah `run.completed`, `run.failed` atau `run.cancelled`. Jika eksekusi sudah berakhir, kamu menerima event yang tersimpan lalu stream ditutup.

**Menyambung ulang.** Jika koneksi terputus, sambungkan lagi dengan header `Last-Event-ID` diisi `seq` terakhir yang kamu proses (atau `?after_seq=`). Kamu menerima persis event yang terlewat. Event disimpan sebelum dikirim, jadi tidak ada yang hilang dan tidak ada yang terkirim dua kali jika kamu melacak `seq`. `watchRun` di SDK Dart melakukan ini untukmu, dengan backoff.

::: details Aplikasi: Supabase Realtime
Aplikasi Casama menerima event langsung lewat Supabase Realtime (topik privat `run:<run id>`) dan mengisi celah dari `GET /v1/runs/{id}/events?after_seq=`. SSE adalah pilihan yang lebih sederhana untuk skrip dan server.
:::

### Persetujuan

Saat eksekusi menunggu event `approval.requested`, orang yang punya akses menyetujui atau menolaknya:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` bernilai `approved` atau `denied`; tambahkan `"always_allow": true` agar tidak ditanya lagi tentang alat ini untuk bot ini. Penolakan hanya menggagalkan langkah itu, dan bot tetap melanjutkan. Persetujuan bot admin (alat bernama `admin.*`) memerlukan sesi login biasa milik pemilik instance dan tidak bisa diizinkan selalu ([bot admin](/guide/workspaces#the-admin-bot)); `GET` dan `PUT /v1/admin/admin-bot` membaca dan mengatur bot mana itu. `GET /v1/approvals?org_id=...&status=pending` menampilkan apa yang sedang menunggu. Lihat [Otonomi dan persetujuan](/guide/autonomy) untuk cara risiko menentukan apa yang perlu ditanyakan.

### Batalkan eksekusi

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API menjawab 202 dengan eksekusinya, dan worker menghentikannya (beserta eksekusi pembantu yang dimulainya) dalam sekitar dua detik. Eksekusi lalu berakhir dengan event `run.cancelled`. Membatalkan eksekusi yang sudah berakhir dijawab dengan 409 `run_finished`.

## Pustaka

Semua yang dibuat bot dan bisa kamu buka lagi (halaman, gambar, video, suara, dokumen, dan file yang disimpan) adalah **kreasi**, tercantum di Pustaka. Tampilkan kreasi sebuah ruang kerja, dari yang terbaru:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Saring dengan `kind` (`page`, `image`, `video`, `audio`, `document` atau `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` atau kata pencarian di `q`. `sort=opened` menampilkan yang paling baru kamu buka. `limit` bernilai 1 sampai 100 (default 40).

Baca satu kreasi dengan `GET /v1/creations/{id}`. Byte-nya berasal dari `GET /v1/creations/{id}/content` (gambar, video, dan suara; mendukung satu rentang byte), gambar kartunya dari `/cover` saat `has_cover` bernilai true, dan PDF dokumen dari `/preview` saat `has_preview` bernilai true.

Ubah siapa yang bisa melihatnya dengan `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` bernilai `private`, `workspace` (setiap anggota) atau `public` (siapa pun yang punya tautannya). Tautan publik hanya ada di `public_url` dalam respons ini saja; membuatnya publik lagi menghasilkan tautan baru dan tautan lama berhenti berfungsi. `PATCH` yang sama bisa mengganti namanya (`title`), menyematkannya (`pinned`) atau memasukkannya ke sebuah proyek (`project_id`). `DELETE` langsung menyembunyikannya, dan `POST /v1/creations/{id}/restore` mengembalikannya dalam 30 hari.

Tautan publik membuka penampil hanya-baca di alamat halaman server, tanpa skrip. Gambar, video, suara, dan PDF ditampilkan di halaman; file lain akan diunduh.

## Ekspor atau bagikan chat

Unduh chat sebagai Markdown (default) atau JSON. Isinya hanya yang bisa kamu lihat:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Buat tautan publik hanya-baca ke chat itu:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Hanya orang yang memulai chat, atau orang yang mengelola botnya, yang bisa membagikannya. Membagikan lagi menghasilkan tautan baru; `{"public": false}` mematikan tautan dan mengembalikan `{"url": null}`. Chat yang berisi data pribadi dari perangkat menjawab 409 `chat_private`.

## Reaksi

Beri reaksi ke pesan dengan satu emoji, seperti di aplikasi. Satu reaksi per orang per pesan: emoji lain akan menggantikan reaksimu.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` di path yang sama menarik kembali reaksimu. `GET …/messages/$MESSAGE/reactions` menampilkan setiap reaksi beserta nama dan gambar orang atau botnya. Setiap pesan di `GET /v1/conversations/{id}/thread` membawa `reactions`-nya, dikelompokkan per emoji, dari yang terbanyak; `users` berisi 20 orang pertama.

Reaksi tidak pernah memulai eksekusi; bot melihatnya saat berikutnya ia bekerja di chat itu. Error: 400 `invalid_emoji` saat teksnya bukan tepat satu emoji, 400 `not_reactable` untuk langkah alat dan pesan lain yang tidak dibaca orang, 404 `message_not_found`, dan 429 `rate_limited` setelah lebih dari 60 perubahan per menit. Aplikasi yang memantau chat menerima siaran `message_reaction` di topik Realtime-nya.

## Menjelajahi API

[Referensi API](/api/) mengelompokkan endpoint berdasarkan tag. Kelompok utamanya:

| Area | Path |
| --- | --- |
| Ruang kerja, anggota, undangan, pengaturan | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Bot dan memorinya | `/v1/bots`, `/v1/bots/{id}/...` |
| Chat dan eksekusi | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Rutinitas, tiket, pemantau | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Komputer | `/v1/computers`, `/v1/local-devices` |
| Pustaka dan halaman | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Koneksi dan kunci model | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Keahlian dan plugin | `/v1/skills`, `/v1/plugins` |
| Penggunaan dan penagihan | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Pemilik instance | `/v1/admin/...` |

## Panduan langkah demi langkah: chat dengan bot dari shell

Bagian ini merangkai semuanya dengan `curl` dan `jq`. Kamu perlu akun di server dan bot yang bisa kamu pakai.

**1. Masuk.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Temukan ruang kerja dan botmu.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Mulai percakapan.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Kirim pesan.** API menjawab 202 dengan eksekusi yang dimulainya.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Respons juga berisi `message_id` dan `conversation_id`. Jika bot sudah bekerja di percakapan ini, `joined` bernilai `true` dan `run_id` adalah eksekusi tersebut: bot membaca pesanmu sebelum langkah berikutnya.

**5. Stream eksekusinya** dan cetak balasan saat tiba:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Periksa hasilnya.** `GET /v1/runs/{id}` mengembalikan status, token, biaya, dan error eksekusi; `GET /v1/conversations/{id}/thread` mengembalikan pesan-pesan percakapan, dari yang terlama.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Batas

| Apa | Batas |
| --- | --- |
| Permintaan | Default 120 per menit per pengguna atau alamat IP (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 karakter; disimpan 24 jam |
| `text` pesan | 100.000 karakter |
| Lampiran per pesan | 10 |
| Event eksekusi per halaman | 1.000 (default 500) |
| Item Pustaka per halaman | 100 (default 40) |
| Pesan chat per halaman | 500 |
| Tautan Pustaka publik baru | 20 per ruang kerja per hari |
| Bot dalam chat grup | 10 |

## Terkait

- [Referensi API](/api/): setiap endpoint dan skema
- [SDK Dart](/develop/sdk): klien bertipe dengan login dan `watchRun`
- [CLI](/develop/cli): API yang sama dari terminalmu
- [Webhook](/develop/webhooks): memulai rutinitas dari layanan lain
- [Agent-to-Agent (A2A)](/develop/a2a): memanggil bot dengan kunci API ruang kerja
- [MCP yang di-host](/guide/mcp): memakai bot dari aplikasi AI
