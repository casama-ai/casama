# Konfigurasi

Setiap pengaturan untuk instalasi Compose ada di satu file: `.env`. Penginstal menulisnya saat pertama kali dijalankan, dengan rahasia yang dibuat otomatis dan beberapa nilai bawaan. Halaman ini mencantumkan setiap pengaturan yang bisa kamu taruh di sana, dikelompokkan per topik, beserta nilai bawaan dan fungsinya.

`images.env`, di sebelahnya, mengunci image dari rilis yang kamu jalankan; penginstal dan pembaruan yang menulisnya. Lihat [Database dan autentikasi](#database-and-auth) untuk pengaturan yang ditetapkan Compose untukmu.

## Ubah pengaturan

1. Edit `.env`. Pakai satu `NAME=value` per baris. Nilai kosong dianggap tidak ditetapkan.
2. Terapkan:

   ```sh
   casama selfhost up
   ```

   Atau, tanpa CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose membuat ulang setiap layanan yang pengaturannya berubah. Semua layanan Casama hanya membaca pengaturan saat mulai, jadi setiap perubahan memerlukan langkah ini. `docker compose restart` tidak cukup: perintah itu memulai ulang kontainer dengan pengaturan lamanya.

::: tip Profil opsional
`casama selfhost up` tidak menyebut profil Compose apa pun kecuali `link`, yang ditambahkannya selama akses jarak jauh menyala. Kalau kamu mengubah pengaturan untuk pemantauan, pencarian, PDF halaman, atau cadangan, tambahkan profilnya: `docker compose ... --profile monitoring up -d`. Docker Compose juga membaca `COMPOSE_PROFILES` dari file env, jadi `COMPOSE_PROFILES=monitoring,web` di `.env` membuat profil itu tetap aktif untuk setiap perintah. Menjalankan ulang `./install.sh` otomatis menambahkan profil `backup` kalau kamu menginstal dengan `--backups`.
:::

Beberapa pengaturan dibaca server tetapi tidak diteruskan oleh file compose bawaan. Pengaturan itu dicantumkan di [Pengaturan lanjutan](#advanced-settings), beserta cara menambahkannya.

## Inti dan URL

| Nama                     | Bawaan                         | Fungsinya                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Ditetapkan oleh penginstal            | Yang dilayani Caddy: domain (`casama.example.com`, HTTPS otomatis) atau `:80` (HTTP biasa, untuk `--local` atau di belakang proxy lain).      |
| `CASAMA_PUBLIC_URL`      | Ditetapkan oleh penginstal            | Alamat publik, misalnya `https://casama.example.com`. Dipakai sebagai alamat API, aplikasi, dan Supabase, serta untuk redirect Auth.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Alamat aplikasi web, kalau dilayani di host sendiri (misalnya `https://app.example.com`). Tautan di email dan undangan mengarah ke sana kecuali `CASAMA_OPEN_URL` ditetapkan. |
| `CASAMA_OPEN_URL`        | (kosong)                         | Halaman yang membuka tautan di aplikasi yang terinstal, atau di aplikasi web kalau tidak ada (Casama Cloud memakai `https://casama.ai/open`). Kosong: tautan mengarah ke aplikasi web. |
| `HTTP_PORT`              | `80`                            | Port host tempat Caddy mendengarkan HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Port host tempat Caddy mendengarkan HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Tempat Caddy melayani Pages: domain tersendiri (`pages.example.com`, HTTPS otomatis) atau sebuah port.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Alamat publik Pages, dipakai di tautan ke halaman bot. Tetapkan agar sesuai dengan `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Port host yang dipublikasikan Caddy untuk Pages.                                                                                                  |
| `CORS_ORIGINS`           | (kosong)                         | Origin web tambahan, dipisahkan koma, yang boleh memanggil API dari browser. Alamat publik selalu diizinkan.                       |
| `CHROME_EXTENSION_IDS`   | Id Casama for Chrome         | Id ekstensi yang boleh memanggil API dari Chrome atau Edge, dipisahkan koma. Nilai bawaan mengizinkan Casama for Chrome. Tambahkan id untuk mengizinkan build-mu sendiri. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Mengizinkan Casama for Firefox memanggil API. Firefox memberi setiap instalasi alamatnya sendiri, jadi tidak bisa didaftarkan berdasarkan id; `false` memblokirnya. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Permintaan per menit di API dan webhook, per pengguna yang sudah masuk, atau per alamat IP kalau belum. Endpoint Casama Link mendapat sepuluh kali lipatnya. |
| `UPDATE_CHECK_URL`       | (kosong: tidak ada pemeriksaan pembaruan)       | Tempat konsol admin memeriksa rilis baru, dalam bentuk API latest-release GitHub.                                         |
| `CASAMA_IMAGE_SERVER` dan `CASAMA_IMAGE_*` lainnya | Dari rilis, di `images.env` | Image persis yang dijalankan setiap layanan, dikunci berdasarkan digest. Pembaruan menulis ulang nilainya. |
| `CASAMA_ENGINE_VERSION`  | Dari rilis, di `images.env` | Versi engine yang kamu jalankan.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Berapa lama API yang sedang berhenti membiarkan permintaan yang sedang dijawabnya selesai sebelum keluar.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Saat deploy menjalankan API baru lebih dulu lalu menyerahkan alih (SIGUSR2), berapa lama API lama tetap membawa panggilan suara dan telepon.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Berapa lama worker yang sedang berhenti membiarkan langkah yang sedang dikerjakan setiap bot selesai; eksekusi berlanjut di worker berikutnya.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Alamat tempat port HTTP, HTTPS, dan Pages milik Caddy mendengarkan. `--behind-proxy` dan `--local` menetapkan `127.0.0.1`; `--lan` menetapkan `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (kosong: `X-Forwarded-For`)    | Header yang ditetapkan edge-mu berisi alamat pemanggil, untuk batas laju permintaan yang belum masuk. Di belakang Cloudflare, `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (kosong: bawaan Auth)         | Sama, untuk batas masuk per pemanggil milik Supabase Auth. Di belakang Cloudflare, `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Awalan nama kontainer tetap serta kontainer, jaringan, dan volume komputer bot. Ubah untuk menjalankan dua stack di satu mesin. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | Halaman yang dibuka kode QR masuk, yang menyerahkan kode ke aplikasi. Kode itu ada setelah `#`, jadi halaman tidak pernah menerimanya.           |

**Pages di domain tersendiri.** Halaman web bot dilayani dari origin terpisah agar skrip sebuah halaman tidak pernah berbagi origin dengan Casama. Di server publik, beri Pages nama tersendiri:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Arahkan DNS nama itu ke server; Caddy mendapatkan sertifikatnya secara otomatis.

**Ubah alamat setelah instalasi.** Menjalankan ulang penginstal tidak mengubah alamat. Edit semua ini bersamaan, lalu jalankan `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Di belakang proxy lain

Kalau load balancer atau reverse proxy lain yang menangani TLS:

1. Tetapkan `CASAMA_SITE=:80` agar Caddy melayani HTTP biasa. `./install.sh --behind-proxy --domain <name>` melakukannya.
2. Biarkan `CASAMA_PUBLIC_URL` tetap di alamat publik `https://`.
3. Arahkan proxy-mu ke port HTTP Caddy (`HTTP_PORT`), termasuk upgrade WebSocket.
4. Tetapkan `HTTP_BIND=127.0.0.1` (penginstal melakukannya dengan `--behind-proxy`). Port yang dipublikasikan Docker melewati firewall host, jadi `0.0.0.0` akan melayani HTTP biasa ke siapa pun yang bisa menjangkau IP server.
5. Biarkan port 3478 (UDP dan TCP) bisa dijangkau langsung untuk tampilan langsung, dan tetapkan `TURN_PUBLIC_HOST` (`--turn-host`) ke nama yang mengarah ke server hanya lewat DNS, bukan melalui proxy HTTP. Media tetap di dalam coturn, jadi rentang relay 49160–49260 tidak perlu dibuka.
6. Kalau proxy-nya adalah tunnel di mesin yang sama (misalnya Cloudflare Tunnel), setiap permintaan sampai ke Caddy dari alamat tunnel itu sendiri. Tetapkan `TRUSTED_CLIENT_IP_HEADER` ke header yang membawa alamat asli (`cf-connecting-ip` untuk Cloudflare), atau semua pemanggil yang belum masuk akan berbagi satu batas laju.

## Lisensi

| Nama | Bawaan | Fungsinya |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` di file compose host mandiri | Menyalakan pemeriksaan lisensi. |
| `CASAMA_INSTANCE_ID` | Dibuat otomatis | Id acak untuk server ini. Penginstal menulisnya sekali; simpan baik-baik. Lisensimu terikat padanya. |
| `CASAMA_LICENSE_KEY` | (kosong) | Kunci lisensi. Aplikasi desktop menulis kunci pribadimu di sini. Kunci yang ditetapkan kemudian di aplikasi atau dengan `casama selfhost license` disimpan di database dan dipakai kalau lebih baru. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Tempat server memperpanjang lisensinya. |

Lihat [Lisensi](/self-hosting/licenses).

## Rahasia yang dibuat otomatis

Penginstal membuat ini saat pertama kali dijalankan. Jangan edit di server yang sedang berjalan kecuali tabel menyatakan aman: beberapa di antaranya tertanam di database atau saling bergantung.

| Nama                     | Apa itu                                                                     | Aman diubah?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Kata sandi untuk Postgres dan peran layanan Supabase                           | Tidak. Postgres mempertahankan kata sandi yang dipakai saat pertama kali dijalankan.              |
| `WORKER_DB_PASSWORD`     | Kata sandi untuk `casama_worker`, peran database worker dengan hak minimum       | Ya. Layanan `migrate` menetapkannya lagi setiap kali mulai.                |
| `AUTH_HOOK_SECRET`       | Rahasia bersama untuk hook pendaftaran (`v1,whsec_…`), di Auth dan API         | Ya, kalau kamu mengubahnya di kedua tempat lalu memulai ulang Auth dan API.      |
| `JWT_SECRET`             | Menandatangani token Supabase                                                          | Tidak. `ANON_KEY` dan `SERVICE_ROLE_KEY` ditandatangani dengannya.               |
| `ANON_KEY`               | Kunci anon Supabase (sebuah JWT)                                                      | Tidak                                                                     |
| `SERVICE_ROLE_KEY`       | Kunci service role Supabase (sebuah JWT)                                              | Tidak                                                                     |
| `SECRET_KEY_BASE`        | Rahasia Supabase Realtime                                                     | Tidak                                                                     |
| `REALTIME_ENC_KEY`       | Kunci enkripsi Supabase Realtime                                             | Tidak                                                                     |
| `SAML_PRIVATE_KEY`       | Kunci penandatanganan SAML Supabase Auth (RSA, PKCS#1, DER base64)                     | Tidak                                                                     |
| `SUPERVISOR_TOKEN`       | Token API dan worker untuk supervisor (16+ karakter)                 | Ya, dengan `casama selfhost up` penuh                                   |
| `COMPUTER_TOKEN_SECRET`  | Menurunkan token milik setiap komputer                                             | Tidak. Komputer yang sudah ada akan berhenti merespons.                            |
| `EGRESS_CONTROL_TOKEN`   | Token supervisor untuk API kontrol proxy egress                      | Ya, dengan `casama selfhost up` penuh                                   |
| `INTERNAL_TOKEN`         | Rahasia bersama untuk endpoint internal API (32+ karakter)                | Ya, dengan `casama selfhost up` penuh                                   |
| `TURN_SECRET`            | Rahasia bersama coturn untuk kredensial tampilan langsung berumur pendek (16+ karakter)   | Ya, dengan `casama selfhost up` penuh                                   |
| `SEARXNG_SECRET`         | Rahasia milik SearXNG (profil search)                                          | Ya, dengan `casama selfhost up` penuh                                   |
| `METRICS_TOKEN`          | Bearer token untuk `/metrics` (16+ karakter)                                   | Ya. Prometheus memakainya saat dimulai ulang.                           |
| `GRAFANA_ADMIN_PASSWORD` | Kata sandi `admin` Grafana (profil monitoring)                                | Hanya sebelum Grafana pertama kali dijalankan; setelah itu ubah di Grafana.     |

Penginstal juga membuat `CONTENT_ENCRYPTION_KEY` kecuali kamu memakai AWS KMS. Lihat [Kunci enkripsi](#encryption-keys): kunci ini tidak bisa diubah seperti yang lain.

## Database dan autentikasi

Compose menyambungkan ini untuk API dan worker dari rahasia yang dibuat otomatis. Tetapkan sendiri hanya pada penyiapan khusus.

| Nama                        | Bawaan                       | Fungsinya                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` atau `worker`. API dan worker memakai image yang sama.                                                     |
| `PORT`                      | `8787`                        | Port HTTP API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Tetapkan `production` di produksi (Compose melakukannya).                                                                |
| `DATABASE_URL`              | Wajib diisi                      | URL Postgres dengan akses penuh, untuk API.                                                                    |
| `WORKER_DATABASE_URL`       | Kembali ke `DATABASE_URL`  | URL worker dengan hak minimum (`casama_worker`). Compose membuatnya dari `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Wajib diisi                      | Alamat publik Supabase. Compose memakai `CASAMA_PUBLIC_URL`, karena Caddy merutekan `/auth/v1` dan sejenisnya.        |
| `SUPABASE_ANON_KEY`         | Wajib diisi                      | Kunci anon Supabase. Aplikasi mendapatkannya dari server.                                                            |
| `SUPABASE_JWT_SECRET`       | (kosong: verifikasi dengan JWKS)     | Rahasia HS256 Supabase. Kalau tidak ditetapkan, token diperiksa terhadap JWKS proyek.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (kosong)                       | Diperlukan untuk administrasi SAML SSO dan untuk kode masuk (pindai untuk masuk).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Cara server menjangkau Supabase sendiri. Compose memakai `http://kong:8000`, karena alamat publik mungkin tidak menjawab dari dalam stack. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Alamat publik aplikasi. Selalu diizinkan oleh CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Titik awal tautan di email, undangan, dan berbagi, kalau sebuah halaman perlu menyerahkannya ke aplikasi yang terinstal (D-326). Compose memakai `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | Origin permintaan          | Alamat publik API, dipakai di redirect OAuth, webhook panggilan telepon, dan tampilan langsung.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Alamat publik Pages. Compose menetapkannya dari `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (tidak ditetapkan: Pages tidak dilayani)     | Port tempat proses API melayani Pages. Compose memakai `8790` di dalam stack.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Cara worker menjangkau endpoint internal API.                                                           |
| `INTERNAL_TOKEN`            | Diturunkan dari `DATABASE_URL`   | Rahasia bersama untuk endpoint internal. Selalu tetapkan nilai acak; server memberi peringatan di produksi kalau tidak ada.  |
| `SERVER_ALARM_TOKEN`        | (tidak ditetapkan: rute mati)            | Bearer token untuk `POST /hooks/server-alarm`: skrip pemantauan milik host memakainya untuk memunculkan peringatan ke pemilik.      |
| `SUPERVISOR_URL`            | (tidak ditetapkan: tidak ada komputer)         | Alamat supervisor sandbox. Compose memakai `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (tidak ditetapkan)                       | Token untuk supervisor.                                                                                      |

## PDF halaman

**Ekspor PDF** di sebuah halaman mencetaknya dengan Chromium tanpa desktop. Chromium tidak bisa mempertahankan sandbox-nya sendiri di dalam kontainer biasa, jadi Chromium berjalan di kontainernya sendiri (Gotenberg, sekitar 500 MB) yang tidak menyimpan rahasia apa pun dan berada di jaringan privat yang hanya berisi API: tanpa internet, tanpa database. Halaman dicetak dari apa yang dikirim API; URL luar dan file lain diblokir.

1. Tambahkan `pdf` ke `COMPOSE_PROFILES` di `.env` (atau berikan `--profile pdf`).
2. Tetapkan `PDF_RENDERER_URL=http://pdf:3000` di file yang sama.
3. Jalankan `docker compose --env-file .env --env-file images.env up -d`.

| Nama               | Bawaan                 | Fungsinya                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (kosong: ekspor PDF mati) | Alamat sidecar PDF. Compose: `http://pdf:3000`. |

### File PDF dan Word buatan bot

Bot membuat file PDF dan Word dari teks di dalam worker itu sendiri, tanpa sidecar dan tanpa komputer. Image server sudah menyertakan Noto Sans CJK untuk bahasa Mandarin, Jepang, dan Korea, jadi tidak ada yang perlu disiapkan. Kalau kamu menjalankan worker di luar image, instal Noto Sans CJK (`NotoSansCJK-Regular.ttc` dan `NotoSansCJK-Bold.ttc`) lalu arahkan `CJK_FONT_DIR` ke foldernya. Tanpa font itu, PDF dalam bahasa-bahasa tersebut ditolak dengan pesan yang jelas; semua yang lain tetap berfungsi.

| Nama           | Bawaan                          | Fungsinya                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Folder berisi koleksi Noto Sans CJK.      |

## Tautan undangan

Tautan undangan berbentuk `<PUBLIC_APP_URL>/join/<token>`. Kalau aplikasi web berjalan, aplikasi itu menampilkan undangannya; kalau tidak, Caddy mengirim `/join/*` ke halaman kecil dari API dengan **Buka di Casama**. Agar tautan langsung membuka aplikasi yang terinstal, publikasikan file app-link:

| Nama                  | Bawaan            | Fungsinya                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (kosong: tidak ada file)   | Id aplikasi iOS (`TEAMID.ai.casama.app`, dipisahkan koma) untuk `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Paket Android untuk `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (kosong: tidak ada file)   | Sidik jari SHA-256 dari sertifikat penandatanganan Android, dipisahkan koma.                       |
| `APP_STORE_URL`       | (kosong)            | Halaman App Store yang ditautkan dari halaman undangan.                                                      |
| `PLAY_STORE_URL`      | (kosong)            | Halaman Google Play yang ditautkan dari halaman undangan.                                                    |

Aplikasi hanya mengklaim tautan untuk domain yang tertanam di dalamnya, jadi di domainmu sendiri tautan membuka halaman undangan, yang tombol **Buka di Casama**-nya membuka aplikasi dan mengarahkannya ke servermu.

## Email

Supabase Auth mengirim tautan masuk, konfirmasi, dan reset kata sandi lewat SMTP. Casama mengirim undangan lewat server SMTP yang sama, atau lewat Resend kalau `RESEND_API_KEY` ditetapkan. Email bersifat opsional: tanpanya, orang masuk dengan kata sandi dan undangan menghasilkan kode untuk dibagikan.

| Nama                | Bawaan                        | Fungsinya                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (kosong: Auth tidak mengirim email)   | Server SMTP-mu.                                                                                     |
| `SMTP_PORT`         | `587`                          | Port SMTP. `465` memakai TLS sejak awal; port lain memerlukan STARTTLS.                                  |
| `SMTP_USER`         | (kosong)                        | Nama pengguna SMTP.                                                                                       |
| `SMTP_PASS`         | (kosong)                        | Kata sandi SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (kosong)                        | Alamat pengirim email Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Konfirmasi akun baru tanpa email. Tetapkan `false` setelah SMTP berfungsi.                                   |
| `RESEND_API_KEY`    | (kosong)                        | Kunci Resend untuk email undangan, dipakai sebagai pengganti SMTP. Tanpa keduanya, undangan menghasilkan kode untuk dibagikan.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Pengirim email milik Casama sendiri.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (kosong)              | Kunci Resend cadangan untuk email Casama sendiri saat server SMTP atau `RESEND_API_KEY` gagal. Email Auth tidak punya cadangan. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Pengirim untuk cadangan. Domainnya harus sudah diverifikasi di Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Tujuan tautan di email Auth saat aplikasi tidak meminta tujuan tertentu. Tetapkan ke alamat aplikasi webmu.  |
| `EMAIL_TEMPLATE_*`  | Template bermerek Casama     | URL template email Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Ganti salah satunya untuk memakai template sendiri. |

Tautan di email Auth mengarah ke `<CASAMA_PUBLIC_URL>/auth/v1/verify`, yang diteruskan Caddy ke Auth.

Untuk menyalakan konfirmasi email dan tautan masuk:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Pendaftaran dan daftar izin

| Nama                     | Bawaan                          | Fungsinya                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (kosong: akun pertama)       | Email pemilik instance, dipisahkan koma, yang mendapat konsol admin.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` mematikan pendaftaran baru di Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (kosong: siapa saja)                  | Hanya email atau domain ini yang bisa mendaftar, dipisahkan koma: `ana@example.com,@example.org` (`example.org` juga bisa untuk domain).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (penginstal menetapkan `true`) | `true` membuat Supabase Auth memanggil hook pendaftaran Casama. Diperlukan untuk daftar izin, dan memegang slot lisensi saat pendaftaran. |
| `SIGNUP_WAITLIST`        | `auto`                           | Daftar tunggu dan gerbang undangan Casama Cloud. `auto` berarti hanya di tempat penagihan menyala, yaitu Casama Cloud. Server host mandiri tidak tersentuh dan tidak ada yang berubah. Sakelarmu sendiri adalah `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`, dan `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Tempat aplikasi dan penolakan pendaftaran mengarahkan orang untuk bergabung ke daftar tunggu atau memasukkan kode. Hanya dipakai di tempat daftar tunggu ada.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Batas pengeluaran harian yang ditetapkan pada kunci OpenRouter Casama Cloud, dicerminkan di sini. Gelombang harian daftar tunggu melewatkan satu hari setelah hari yang melewati 60% batas itu. Hanya dipakai di tempat daftar tunggu ada. |
| `AUTH_HOOK_SECRET`       | (kosong)                          | Rahasia penandatanganan hook, `v1,whsec_<base64>`. Dipakai bersama oleh Auth dan API.                                                              |
| `SIGNUP_HOOK_URI`        | Ditetapkan oleh penginstal             | Tempat Auth memanggil hook: `http://host.docker.internal:8787/hooks/auth/before-user-created`, yaitu API di jaringan privat Docker `signup-hook`, untuk setiap instalasi (server dari sebelum jaringan itu ada memakai `https://<domain>/hooks/auth/before-user-created`; `selfhost update` memindahkannya). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | URL redirect yang diterima Supabase Auth setelah masuk, dipisahkan koma. Pertahankan nilai bawaan untuk aplikasi: iPhone, Mac, dan Android kembali lewat `casama://`, Windows dan Linux lewat listener di `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SAML SSO di Supabase Auth. Ruang kerja mendaftarkan penyedia identitasnya lewat API (memerlukan lisensi bisnis yang mencakupnya).                    |
| `ABUSE_CONTROLS`         | `auto` (mati di host mandiri)    | `auto`, `on`, atau `off`. Bukti pendaftaran, email terverifikasi sebelum komputer berjalan, dan penangguhan atas penyalahgunaan egress. Ditujukan untuk Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` membuat proxy egress menolak lalu lintas email dan penambangan kripto dari komputer, lalu melaporkannya.                                          |

Untuk membatasi pendaftaran hanya untuk timmu:

1. Buat rahasia:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Tambahkan ke `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Jalankan `casama selfhost up`.

Daftar izin berlaku untuk setiap cara masuk, termasuk Google dan Apple. Orang lain melihat “terbatas untuk alamat email yang disetujui”. Daftar izin tanpa rahasia hook akan menolak setiap pendaftaran, bukan mengizinkan semua orang.

::: warning
`SIGNUP_HOOK_URI` harus kosong, berupa alamat `https://`, atau alamat `http://host.docker.internal:8787/…` dari penginstal. Alamat `http://` biasa lainnya membuat Supabase Auth gagal berjalan, bahkan saat hook dimatikan.
:::

## Masuk dengan Apple dan Google

Layar masuk menawarkan **Lanjutkan dengan Apple** dan **Lanjutkan dengan Google**. Server baru mematikan keduanya, jadi orang masuk dengan email sampai kamu menetapkan pengaturan ini. Ini adalah akun yang dipakai orang untuk masuk ke Casama. Klien Google untuk Gmail, Kalender, dan Drive adalah penyiapan yang berbeda, di bagian [Integrasi](#integrations) di bawah.

| Nama                     | Bawaan | Fungsinya                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` menyalakan Lanjutkan dengan Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (kosong) | Dipisahkan koma. Services ID lebih dulu, lalu id aplikasi `ai.casama.app`. Yang pertama untuk alur browser. Id aplikasi untuk sheet sistem di iPhone dan Mac.           |
| `APPLE_AUTH_SECRET`      | (kosong) | Client secret Apple, berupa token yang ditandatangani. Token ini kedaluwarsa dalam enam bulan. Buat yang baru dari kunci yang sama sebelum itu, atau masuk lewat browser akan mulai gagal.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` menyalakan Lanjutkan dengan Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (kosong) | Id klien web dari Google Cloud. Agar build aplikasimu sendiri bisa memakai sheet masuk Google di iPhone dan Mac, tambahkan id klien iOS-nya setelah koma.           |
| `GOOGLE_AUTH_SECRET`     | (kosong) | Secret klien tersebut.                                                                                                                                                 |

Apple dan Google sama-sama mengembalikan orang ke `https://<your domain>/auth/v1/callback`. Daftarkan alamat persis itu. Di Apple, ini adalah return URL dari Services ID. Di Google, ini adalah authorized redirect URI dari klien web. Kalau Apple dan Google menjangkau Auth dengan nama selain `CASAMA_PUBLIC_URL`, tetapkan alamat lengkap itu di `AUTH_CALLBACK_URL`.

1. Di akun Apple Developer, nyalakan Sign in with Apple untuk id aplikasi `ai.casama.app`. Buat Services ID dan sebuah kunci. Taruh Services ID di urutan pertama dalam `APPLE_AUTH_CLIENT_IDS`, lalu `ai.casama.app`.
2. Di Google Cloud, buat klien OAuth web (bukan klien iOS atau Android) lalu salin id dan secret-nya.
3. Tambahkan nilainya ke `.env` dan jalankan `casama selfhost up`.

Apple meminta aplikasi yang memakai Sign in with Apple untuk mencabut token Apple seseorang saat orang itu menghapus akunnya. Berikan server kunci Sign in with Apple yang sama dan server akan melakukannya: aplikasi menyerahkan apa yang dikembalikan Apple saat masuk, dan menghapus akun akan mencabutnya di Apple.

| Nama                       | Bawaan                | Fungsinya                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (kosong)                | Kunci Sign in with Apple: isi file `.p8`, atau path-nya. |
| `APPLE_SIGNIN_KEY_ID`      | (kosong)                | Id kunci.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (kosong)                | Id tim Apple-mu.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | Id aplikasi yang dipakai sheet sistem untuk masuk.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Services ID yang dipakai untuk masuk lewat browser.                       |

## Kunci sandi

Orang bisa masuk dengan kunci sandi (Face ID, sidik jari, atau kunci layar) setelah menambahkannya di Pengaturan → Kunci sandi. Di servermu sendiri, ini berfungsi di browser, di bawah domainmu. Aplikasi App Store dan Google Play terikat ke `casama.ai`, jadi aplikasi itu menyembunyikan kunci sandi saat terhubung ke server lain.

| Nama                 | Bawaan               | Fungsinya                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` menyalakan kunci sandi.                                                               |
| `PASSKEY_RP_ID`      | (kosong)               | Domainmu tanpa `https://`, misalnya `casama.example.com`. Wajib diisi saat menyala.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Alamat tempat aplikasi web dilayani, dipisahkan koma, kalau lebih dari alamat publik. |

Kunci sandi terikat ke domainnya. Mengubah `PASSKEY_RP_ID` nanti berarti semua orang harus menambahkan kunci sandinya lagi.

iPhone dan Mac memakai sheet sistem Apple, jadi keduanya memerlukan `ai.casama.app` dalam daftar id klien. Android, Windows, Linux, dan web membuka browser, dan untuk itulah secret diperlukan. Pertahankan `casama://app/login-callback` (Android) dan `http://127.0.0.1:*/auth/callback` (Windows dan Linux) di `ADDITIONAL_REDIRECT_URLS`. Kalau aplikasi web dilayani dari alamat lain, tambahkan juga alamat itu.

## Model dan AI Gateway

Orang menambahkan kunci model mereka sendiri di aplikasi (Pengaturan → Kunci model) atau dengan `casama credential add`. Endpoint apa pun yang kompatibel dengan OpenAI bisa dipakai, termasuk Ollama lokal. Pengaturan ini mengubah nilai bawaan untuk seluruh server.

| Nama                        | Bawaan            | Fungsinya                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Model bawaan untuk bot baru di OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Model bawaan untuk bot baru di OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh`, atau `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bot dengan alat lebih banyak dari angka ini memuat sisanya saat diperlukan. `0` mematikannya.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (menyala)        | `auto`, `on`, atau `off`. Memungkinkan orang memakai paket ChatGPT mereka sebagai pengganti kunci API. Setiap paket hanya melayani pemiliknya. `auto` menyala kecuali penagihan menyala. Lihat [Hubungkan paket ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Berapa banyak eksekusi yang diproses satu worker sekaligus. Lihat [Penskalaan](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Berapa banyak dari eksekusi itu yang boleh berjalan sekaligus untuk satu ruang kerja; eksekusi lainnya menunggu giliran. `0` mematikan batas ini. |
| `AI_GATEWAY_URL`            | (kosong)            | Kirim panggilan model lewat Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (kosong)            | Token untuk gateway yang memerlukan autentikasi, dikirim sebagai `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (kosong)            | Kunci Google AI untuk seluruh server: panggilan langsung di ruang kerja yang tidak punya kunci Gemini atau OpenAI sendiri memakainya. Kamu membayar Google untuk panggilan itu. |
| `LIVE_CALL_RELAY`           | `on`               | `on` atau `off`. Dengan penagihan menyala, panggilan langsung yang dibayar dari kredit melewati API (`PUBLIC_API_URL`), yang menagih sesuai laporan Gemini, bukan laporan aplikasi. Tanpa penagihan, atau dengan `off`, aplikasi berkomunikasi langsung dengan Gemini. |

Dengan `AI_GATEWAY_URL` ditetapkan, panggilan untuk kunci OpenAI, Anthropic, Google, xAI, dan OpenRouter melewati gateway, untuk caching, log, dan batas laju. Kredensial yang punya base URL sendiri tetap memakainya.

**Model lokal.** Untuk memakai Ollama yang berjalan di server, izinkan server menjangkaunya dengan [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), lalu tambahkan sebagai kredensial yang kompatibel dengan OpenAI dengan alamat yang bisa dijangkau kontainer worker. Di Docker Desktop, alamatnya `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Di Linux, pakai alamat LAN host (misalnya `http://192.168.1.20:11434/v1`).

Tambahkan `--embedding-model embeddinggemma` (setelah `ollama pull embeddinggemma`) agar pencarian memori juga berjalan secara lokal, dan `--vision-model <name>` untuk model yang bisa membaca gambar tetapi tidak dikenali dari namanya. [Model lokal](/guide/bots#local-models) berisi detailnya.

## Penyimpanan objek

Folder home komputer diarsipkan ke penyimpanan objek saat tidur, dan titik simpan juga disimpan di sana. Secara bawaan, supervisor menyimpannya di volume Docker `objects`, yang tidak memerlukan apa pun lagi di satu host.

Untuk penyimpanan yang kompatibel dengan S3 (SeaweedFS dari profil `s3`, Cloudflare R2, AWS S3, dan lainnya), supervisor membaca pengaturan berikut:

| Nama                    | Bawaan                | Fungsinya                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (filesystem)           | `s3` untuk memakai penyimpanan yang kompatibel dengan S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Folder untuk penyimpanan filesystem.                                     |
| `S3_BUCKET`             | Wajib dengan `s3`     | Nama bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, misalnya `http://casama-s3:8333` atau `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (kosong)                | Region, misalnya `auto` untuk R2.                                   |
| `S3_ACCESS_KEY_ID`      | (kosong)                | Access key. Profil `s3` juga membuat pengguna SeaweedFS dengannya.  |
| `S3_SECRET_ACCESS_KEY`  | (kosong)                | Secret key.                                                          |
| `S3_PREFIX`             | (kosong)                | Awalan kunci di dalam bucket.                                        |
| `S3_CREATE_BUCKET`      | (mati)                  | `true` membuat bucket saat mulai.                                  |

::: warning File compose bawaan tidak meneruskan pengaturan ini ke supervisor
Hanya `S3_ACCESS_KEY_ID` dan `S3_SECRET_ACCESS_KEY` yang sampai ke layanan `s3`. Untuk mengalihkan supervisor ke S3, tambahkan pengaturannya ke `environment:` layanan `supervisor` di file compose, seperti yang ditunjukkan di [Pengaturan lanjutan](#advanced-settings). Berganti penyimpanan tidak memindahkan arsip yang sudah ada, jadi lakukan sebelum komputer pernah tidur, atau salin sendiri isi volume `objects` ke bucket.
:::

Dengan SeaweedFS di host yang sama:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Lalu jalankan dengan profilnya:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` hanya mengarsipkan volume `objects`. Dengan S3, cadangkan bucket dengan alat dari penyedia penyimpananmu.

### File Pustaka

API dan worker menyimpan penyimpanan kedua: file yang diserahkan bot dalam balasan, yang disimpan Pustaka beserta versinya, serta gambar, video, dan suara di chat. Secara bawaan, ini adalah volume Docker `library`, yang dipasang di `/data/library`. Untuk menyimpannya di penyimpanan yang kompatibel dengan S3, tetapkan pengaturan berikut di `.env`; Compose meneruskannya ke API dan worker:

| Nama                            | Bawaan         | Fungsinya                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (filesystem)    | `s3` untuk memakai penyimpanan yang kompatibel dengan S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Folder untuk penyimpanan filesystem.                   |
| `LIBRARY_S3_BUCKET`             | Wajib dengan `s3` | Nama bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, misalnya alamat R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Region.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (kosong)         | Access key.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (kosong)         | Secret key.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Awalan kunci di dalam bucket.                      |

Kontainer `backup` terjadwal menyertakan volume `library` (`library.tar.gz`). `casama selfhost backup` tidak; lihat [Cadangkan servermu](/self-hosting/operations#back-up-your-server).

## Komputer dan sandbox

Pengaturan ini ditujukan untuk supervisor. Penyedia terhosting dan pengaturannya ada di [Penyedia komputer](/self-hosting/computers).

| Nama                 | Bawaan                 | Fungsinya                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Memori untuk setiap komputer baru, dalam MB. Swap dibatasi sebesar jumlah yang sama. API juga menghitung komputer tanpa ukuran tercatat sebesar ini. |
| `COMPUTER_HOST_MEMORY_GB` | Ditetapkan oleh penginstal | Memori yang boleh dipakai semua komputer terhosting bersama-sama, dalam GB. Komputer yang mulai melebihi batas ini menunggu dengan `capacity_full`. Penginstal menetapkan memori mesin dikurangi 4 GB (minimal 2). `0` berarti tanpa batas. Lihat [Kapasitas server](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (mati)               | Berapa banyak komputer tanpa desktop yang sudah dinyalakan dan disiagakan, agar komputer baru langsung siap. Hanya untuk penyedia Docker.         |
| `SANDBOX_RUNTIME`    | Ditetapkan oleh penginstal    | Runtime Docker untuk komputer: `runsc` untuk gVisor, atau kosong untuk bawaan Docker.                                 |

## Jaringan dan egress

| Nama                    | Bawaan           | Fungsinya                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (kosong)           | Jaringan privat yang boleh dipanggil API dan worker, berupa CIDR yang dipisahkan koma, misalnya `192.168.1.0/24`. Selain itu, semua alamat privat diblokir.     |
| `TURN_PUBLIC_HOST`      | Ditetapkan oleh penginstal | Nama host yang dipakai penonton untuk menjangkau relay TURN. Domainnya, `localhost` untuk `--local`, atau alamat LAN untuk `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Port host tempat relay TURN dipublikasikan, sekaligus port yang diberikan ke penonton. “Jalankan Casama di komputer ini” memindahkannya kalau 3478 sudah dipakai.              |
| `TURN_BIND`             | `0.0.0.0`         | Alamat tempat port TURN mendengarkan. `--local` menetapkan `127.0.0.1`; `--lan` menetapkan `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` mencakup panggilan yang dibuat server untuk bot dan orang: endpoint model seperti Ollama, pengelola kata sandi seperti Vaultwarden, koneksi, server MCP, dan backend memori. Pengaturan ini tidak mengubah apa yang bisa dijangkau komputer. Proxy egress selalu memblokir alamat privat, loopback, link-local (metadata cloud), CGNAT, multicast, dan yang dicadangkan untuk komputer.

## Panggilan suara dan telepon

Fitur bot menelepon nomor lain lewat akun Twilio milik ruang kerja sudah dibuat tetapi untuk sementara dimatikan. Untuk mencobanya, tetapkan `PHONE_CALLS=true` di server (bot mendapat alat `voice.call`) dan bangun aplikasi dengan `--dart-define=PHONE_CALLS=true` (admin melihat **Pengaturan ruang kerja** → **Panggilan telepon**). Fitur ini memerlukan alamat `https://` publik, karena Twilio memanggil balik ke `PUBLIC_API_URL` (Compose menetapkannya ke `CASAMA_PUBLIC_URL`).

Untuk membunyikan iPhone saat ada panggilan lewat PushKit, dan untuk menyegarkan widget iPhone dan Mac saat ada perubahan, server memerlukan kunci token APNs untuk bundle aplikasi:

| Nama            | Bawaan   | Fungsinya                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (kosong)   | Kunci token APNs: isi file `.p8`.     |
| `APNS_KEY_ID`   | (kosong)   | Id kunci.                                      |
| `APNS_TEAM_ID`  | (kosong)   | Id tim Apple-mu.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Topik push VoIP aplikasi.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Bundle id aplikasi. Push widget dikirim ke `<bundle id>.push-type.widgets`. |

Tanpa kunci, server yang ditautkan ke Casama Cloud mengirim push penyegaran widget lewat relay Casama Cloud, seperti notifikasi lainnya. Push itu hanya menyatakan ada yang berubah: widget lalu mengambil apa yang ditampilkannya dari servermu. Kalau tidak ditautkan dan tanpa kunci, widget iPhone dan Mac tetap menyegarkan diri sesuai jadwalnya sendiri; widget Android disegarkan lewat `FCM_SERVICE_ACCOUNT`.

Aplikasi jam tangan (Apple Watch dan Wear OS) menjangkau servermu dengan kuncinya sendiri dan masuk lewat aplikasi ponsel, karena jam tangan tidak bisa mengetahui alamat servermu. Push-nya melewati relay yang sama. Lihat [Casama di Apple Watch](/guide/apple-watch).

## Notifikasi push

| Nama                   | Bawaan   | Fungsinya                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (kosong)   | JSON service account Firebase, dalam satu baris, untuk proyek Firebase yang dipakai membangun aplikasi. Tidak ditetapkan: tidak ada push. |
| `FCM_SENDER_ID`        | (kosong)   | Nomor proyek Firebase itu (sender id-nya). Casama for Chrome mendaftar push dengannya; kalau tidak ditetapkan, ekstensi memeriksa setiap menit selama Chrome terbuka. |

Push hanya sampai ke aplikasi yang dibangun dengan proyek Firebase yang sama dengan service account. Tanpa push, kotak masuk dalam aplikasi tetap menampilkan setiap notifikasi.

Aplikasi dari App Store dan Google Play dibangun dengan proyek Firebase milik Casama, jadi kuncimu sendiri tidak bisa menjangkaunya. Sebagai gantinya, tautkan server ke Casama Cloud dan, selama `FCM_SERVICE_ACCOUNT` kosong, notifikasi dan dering panggilannya dikirim lewat sana, gratis: `casama selfhost remote on` untuk server di komputermu sendiri, atau `casama selfhost remote link` untuk server dengan domain sendiri. Dengan **Notifikasi privat** menyala, notifikasi tidak membawa teks. Lihat [Pakai servermu di ponsel](/self-hosting/remote-access#notifications).

## Integrasi

| Nama                          | Bawaan   | Fungsinya                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (kosong)   | Klien OAuth Google-mu, untuk koneksi Gmail, Kalender, dan Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (kosong)   | Secret-nya.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (kosong)   | Klien OAuth Zoho-mu, untuk aplikasi Zoho dengan satu kali masuk (Mail, CRM, Desk, Books). Lihat [Koneksi](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (kosong)   | Secret-nya.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (kosong)   | Klien OAuth untuk aplikasi yang tidak mendukung pendaftaran otomatis, sebagai JSON per id aplikasi: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (kosong)   | Kunci Composio untuk seluruh server. Aplikasi yang cara masuknya memerlukan klien yang tidak dimiliki server (GitHub, Slack, Asana, aplikasi Google tanpa klien Google, dan lainnya) lalu menawarkan **Masuk lewat Composio**. Tab Layanan di konsol admin bisa mengembalikannya ke akun milik orang-orang sendiri. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Tempat vendor mengembalikan orang setelah masuk ke aplikasi. Ubah hanya kalau vendor harus memakai alamat lain.                                 |
| `SEARXNG_URL`                 | (kosong)   | Instance SearXNG untuk pencarian web di ruang kerja yang tidak punya kunci pencarian sendiri (Brave Search, Tavily, Parallel, atau Serper). Gratis: `./install.sh --search` menjalankan satu instance (`http://searxng:8080`). Pengaturannya harus mengizinkan hasil JSON. Instance ini selalu dicoba paling akhir. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Pencarian web milik server untuk ruang kerja tanpa kunci, sesuai urutan yang dicoba; penyedia berikutnya menjawab kalau satu gagal atau tidak menemukan apa pun. Nama: `parallel`, `serper`, `deepseek`, `searxng`. Penyedia tanpa kunci dilewati. Jawaban disimpan selama 6 jam per ruang kerja. |
| `PARALLEL_API_KEY`            | (kosong)   | Kunci [Parallel](https://parallel.ai) Search milik server ($1 per 1.000 pencarian). Server yang membayar; penggunaan menunjukkan biaya setiap pencarian. |
| `SERPER_API_KEY`              | (kosong)   | Kunci [Serper](https://serper.dev) milik server, hasil Google ($1 per 1.000 pencarian). |
| `DEEPSEEK_SEARCH_API_KEY`     | (kosong)   | Kunci API DeepSeek untuk Search API DeepSeek ($0,75 per 1.000). Hanya dipakai kalau `deepseek` ada di `SEARCH_PROVIDER_ORDER`: pencarian lalu dikirim ke server DeepSeek di Tiongkok. |
| `UNSPLASH_ACCESS_KEY`         | (kosong)   | Pencarian foto wallpaper di Tampilan. Tanpanya, aplikasi menawarkan pola dan fotonya sendiri.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | Galeri terbuka berisi tema, skema warna, wallpaper, keahlian, aplikasi, bot awal, ide rutinitas, dan plugin yang sudah ditinjau. Tetapkan ke `off` untuk mematikannya; fork bisa mengarahkannya ke galerinya sendiri. Saat galeri tidak bisa dijangkau, gaya, keahlian, aplikasi, dan bot bawaan tetap ada. |
| `GITHUB_API_TOKEN`            | (kosong)                     | Token GitHub untuk mengambil plugin, bundel, dan keahlian dari GitHub. Tanpa token, GitHub mengizinkan server 60 panggilan API per jam (Casama membaca file publik dari raw.githubusercontent.com, jadi satu pengambilan hanya beberapa panggilan); dengan token, 5.000. Token fine-grained dengan repositori publik (hanya baca) sudah cukup. Rahasia `GITHUB_TOKEN` milik ruang kerja tetap membuka repositori privatnya. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (kosong)                     | Token bot dari @BotFather untuk bot Telegram bersama di seluruh server (hubungkan dan daftar sekali ketuk dari Telegram). Lihat [Aplikasi chat](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (kosong)                  | Rahasia acak (16+ karakter) yang memverifikasi panggilan webhook Telegram untuk bot terhosting. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (kosong) | Aplikasi Discord bersama di seluruh server: orang masuk dengan Discord sekali, lalu mengirim DM ke bot atau memakai `/ask`. Tetapkan di API dan worker; worker mempertahankan satu koneksi Gateway. Lihat [Aplikasi chat](/guide/chat-apps#casama-s-discord-bot) dan `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (kosong)                  | Undangan ke server Discord-mu, ditawarkan saat bot tidak bisa membuka DM dengan seseorang yang tidak berada di server yang sama dengannya. |
| `EMAIL_SIGNUP_NAME`           | (kosong)                     | Bagian lokal (misalnya `get`) di domain email terhostingmu untuk memulai dan chat lewat email. Lihat [Email Casama](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Jumlah maksimum email penyiapan/penghubungan yang dikirim per hari dari alamat `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (kosong)                     | Token akses Halaman Facebook untuk bot Messenger di seluruh server di `/hooks/messenger/hosted`. Lihat [Casama di Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (kosong)                     | App secret Meta yang memverifikasi `X-Hub-Signature-256` pada webhook Messenger terhosting. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (kosong)                   | Verify token acak (16+ karakter) untuk handshake webhook Meta di `/hooks/messenger/hosted`. |

Kartu peta di chat memakai kunci saat build di aplikasi, bukan pengaturan server; lihat [Kartu peta](/develop/contributing#map-cards).

Daftarkan `https://casama.example.com/oauth/callback` sebagai redirect URI di setiap aplikasi OAuth. Lihat [Koneksi](/guide/connections).

### Galeri

Pengaturan galeri selain `GALLERY_URL`. Nilai bawaannya cocok untuk hampir semua server.

| Nama                   | Bawaan                                    | Fungsinya |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Apakah galeri wajib ditandatangani. `required`: server hanya memercayai katalog yang `manifest.sig`-nya cocok dengan kunci publik, dan menampilkan galeri sebagai tidak tersedia kalau tidak cocok. `optional`: server memeriksa tanda tangan kalau katalog punya (tanda tangan yang tidak cocok tetap membuatnya tidak tersedia). `off`: tidak pernah diperiksa. Tanpa kunci publik, ini mati. |
| `GALLERY_PUBLIC_KEY`   | (kosong)                                    | Kunci publik Ed25519 katalog, base64 dari 32 byte mentah. Kosong: kunci milik Casama untuk `GALLERY_URL` bawaan, tidak ada untuk alamat lain. Tetapkan saat kamu menandatangani katalogmu sendiri (`GALLERY_SIGNING_KEY` di CI-nya). |
| `GALLERY_SOURCES`      | (kosong)                                    | Katalog tambahan di samping katalog utama, dipisahkan koma: `url`, `name=url`, atau `name=url#<base64 public key>`. Item-itemnya muncul dengan id seperti `team:weekly-review`. Setiap folder disusun seperti folder galeri dan diperiksa dengan `node gallery/check.mjs` yang sama. Kalau salah satunya tidak bisa dijangkau, hanya item dari katalog itu yang hilang. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Asal angka “Dipakai oleh 120 orang” di item galeri. Angka itu adalah hitungan agregat publik milik Casama (di bawah 10 orang tidak ditampilkan). `off` menyembunyikannya. Instalasi di servermu sendiri tidak dikirim ke mana pun. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Tempat **Kirim ke galeri** membuka pull request (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (kosong)                                    | Token GitHub yang bisa push branch dan membuka pull request di repositori itu. Kosong: **Kirim ke galeri** mati di server ini. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Hanya Casama Cloud (penagihan menyala): kredit untuk orang yang item kirimannya mencapai sejumlah pengguna aktif tertentu, sebagai JSON (pengguna aktif → kredit). Setiap item mendapatkan setiap hadiah sekali. `off` mematikan hadiah. Hanya orang dengan email terkonfirmasi, akun berumur minimal 7 hari, dan eksekusi yang berhasil dengan item itu yang dihitung (penulis item tidak pernah dihitung), dan satu kontributor dibayar paling banyak $110 per bulan kalender (UTC); sisanya dicatat dan dibayar bulan berikutnya. |

Server offline bisa membaca salinan lokal: arahkan `GALLERY_URL` ke folder yang kamu layani, dibuat dengan `casama gallery mirror <dir>`, yang memeriksa tanda tangan saat mengunduh.

## Penagihan

Penagihan ditujukan untuk Casama Cloud. File compose bawaan menetapkan `BILLING_ENABLED=false` untuk API dan worker, jadi tidak ada paket Cloud, paywall, atau batas kredit, dan tidak ada pengaturan pembayaran yang berlaku. Apa yang diizinkan servermu berasal dari [lisensinya](/self-hosting/licenses). Pengaturan yang `auto`-nya mengikuti penagihan tetap berperilaku seperti host mandiri: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION`, dan `REFERRALS` tetap mati, dan `CHATGPT_SIGN_IN` tetap menyala.

Paket gratis dan kode hadiah (`scripts/comps.sh`, rute `/v1/admin/comps`) juga bagian dari penagihan: fitur ini mati sampai pemilik instance menyalakannya, dan server tanpa penagihan tidak punya apa pun untuk diberikan. `COMP_LINK_BASE` (bawaan `https://casama.ai/g`) adalah tujuan tautan kode hadiah baru.

Waktu komputer dicatat sesuai biaya bagi siapa pun yang menjalankannya: E2B dan Daytona sesuai harga yang mereka publikasikan, Docker sebagai bagian dari server. Ubah harganya dengan `COMPUTER_RATES`, sebagai JSON per penyedia (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), dalam USD per vCPU-jam dan per GB-jam: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Tarif yang disimpan di tabel biaya konsol admin mengalahkan `COMPUTER_RATES` (lihat di bawah).

### Model, harga, dan daftar di konsol admin

Pemilik instance bisa mengubah ini di konsol admin tanpa rilis atau restart (D-373, D-374). Masing-masing terbuka sebagai JSON dengan nilai bawaan di sampingnya untuk disalin; menyimpan akan memeriksa setiap baris dan menolak seluruh nilai beserta daftar kesalahannya, dan setiap proses memakai nilai yang tersimpan dalam satu menit. Nilai kosong berarti nilai bawaan. Baris yang tidak bisa dibaca server yang lebih baru atau lebih lama dilewati, dan nilai bawaan yang dipakai.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Di mana | Apa | Mengalahkan |
| --- | --- | --- |
| Layanan > Katalog model | Model bawaan, kecil, uji, dan unggulan per penyedia; baris harga dan kemampuan (id persis, atau regex `pattern`); harga gambar untuk model OpenRouter. Harga dalam USD per juta token (per gambar untuk harga gambar) dan menolak nilai di atas $1.000 ($5 per gambar). | Baris di dalam kode. Harga yang dilaporkan daftar harga langsung penyedia tetap mengalahkan baris; `DEFAULT_MODEL_OPENROUTER` dan `DEFAULT_MODEL_OPENAI` tetap mengalahkan bawaan katalog. |
| Harga > Tabel biaya | Suara (speech-to-text per menit, ucapan Gemini per seribu karakter, Gemini Live per menit), harga token Gemini Live, tarif komputer per penyedia, media (satu gambar, video per detik); serta akhiran domain yang dijual dan batas pembelian (3 di bulan pertama ruang kerja, 10 per bulan setelahnya). | Nilai di dalam kode; `COMPUTER_RATES` untuk komputer dan `CASAMA_DOMAINS_TLDS` untuk akhiran domain (keduanya dipakai kalau tidak ada yang disimpan). Simpan `"domain_tlds": null` untuk kembali memakainya. |
| Layanan > Situs penjaga browser | Host yang ditambahkan ke jenis-jenis penjaga yang mati secara bawaan: `banking`, `health`, `passwords`, `government`. | Tidak ada: pengaturan ini hanya menambah. Daftar di dalam kode selalu diperiksa, dan orang tetap bisa menyalakan kembali suatu jenis. Ekstensi Chrome membacanya dari `GET /v1/browser-guard` sekali per jam. |
| Layanan > Batas panggilan | Panggilan langsung dan dering bot (D-426): `silence_seconds` (60; 20–900) sebelum panggilan yang hening ditutup, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) sebelum server mengakhiri panggilan yang aplikasinya berhenti mengirim heartbeat, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) sebelum batas saat bot memperingatkan orangnya, `ring_daily_cap` (3; 0–20, 0 berarti bot tidak pernah berdering) jumlah dering yang diterima seseorang per hari, `ring_cooldown_minutes` (30; 0–1440) sebelum bot berdering lagi ke orang yang sama. Juga `GET`/`PUT /v1/admin/call-limits` dengan `{"limits": {...}}`. | Nilai bawaan di dalam kode. Nilai di luar rentang ditolak saat disimpan; heartbeat dibatasi paling banyak sepertiga `abandoned_seconds`, dan peringatan paling banyak setengah panggilan terlama. Aplikasi memakai batas hening dan heartbeat pada panggilan berikutnya yang dimulainya. |

Mengubah harga mengubah biaya penggunaan sejak saat itu, bukan apa yang sudah ditagih. Penyedia di layar kunci model (mana yang ditawarkan untuk chat dan mana sebagai kunci lain, dengan urutan apa, dengan petunjuk apa) berasal dari `/v1/config` milik server sebagai `key_providers`; aplikasi lama tetap memakai daftarnya sendiri.

Prompt sapaan dan penyiapan tidak ada di konsol admin: keduanya adalah konten galeri, diubah lewat pull request yang ditinjau, dengan teks bawaan sebagai cadangan. Lihat [Format daftar galeri](/develop/gallery-format#prompts).

### Pengaturan yang hanya dipakai Casama Cloud

Server membaca pengaturan ini, dan file compose meneruskan sebagian besarnya, tetapi pengaturan ini hanya berfungsi dengan `BILLING_ENABLED=true`. Biarkan kosong di servermu sendiri.

| Nama | Kegunaannya |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Pembayaran di web, serta di App Store dan Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Bonus ajak teman |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: kode kreator dan komisi (menyala bersama penagihan; Tolt untuk pembayaran) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Kontrol penyalahgunaan pendaftaran |
| `CASAMA_LINK_CLOUD` | Menyediakan Casama Link untuk server lain (menyala secara bawaan saat penagihan menyala) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Tujuan dan biaya panggilan model dan komputer dari server yang ditautkan |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Penyedia OpenRouter mana yang melayani panggilan dengan `CLOUD_MODEL_UPSTREAM_KEY`. Satu model dijual oleh banyak penyedia dengan harga yang bisa berbeda beberapa kali lipat, dan masing-masing punya cache prompt sendiri. `price` (bawaan) mencoba yang termurah lebih dulu, `throughput` dan `latency` mengurutkan berdasarkan kecepatan, dan `off` membiarkan OpenRouter membagi sendiri ke berbagai penyedia. `CLOUD_MODEL_PROVIDERS` adalah daftar tag penyedia, dipisahkan koma, yang dicoba sebelum yang lain, sesuai urutan (misalnya `wafer,deepinfra/fp8`). Kunci OpenRouter milik ruang kerja sendiri tidak terpengaruh |
| `CLOUD_MODEL_CHAT_SORT` | Pengurutan lain (`price`, `throughput`, atau `latency`) untuk langkah model dalam chat yang sedang ditunggu seseorang. Dalam pengujian kami, `throughput` menjawab sekitar 2,4 kali lebih cepat dengan harga sekitar 3 kali lipat. Rutinitas, sapaan, dan pekerjaan latar belakang tetap memakai `CLOUD_MODEL_PROVIDER_SORT`. Tidak ditetapkan secara bawaan: chat juga memakai pengurutan itu |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Presisi yang boleh dipakai OpenRouter untuk melayani langkah chat tersebut. Kalau tidak ditetapkan, host 4 dan 6 bit (int4, fp4, mxfp4, nvfp4, fp6), yang panggilan alatnya belum kami uji, tidak dipakai, sedangkan host yang tidak menyebutkan presisinya tetap dipakai. Daftar yang dipisahkan koma (misalnya `fp8,bf16`) menggantikannya; `off` mengizinkan apa saja. Rutinitas dan pekerjaan latar belakang tidak terpengaruh |
| `CLOUD_MODEL_SMART` | Model yang lebih kuat untuk satu panggilan model saat eksekusi macet: langkah yang sama gagal dua kali berturut-turut, atau dua langkah berturut-turut harus diserahkan ke orangnya. Setelah itu eksekusi kembali ke modelnya sendiri. Hanya eksekusi dengan kunci OpenRouter bersama milik server dan model bawaan yang memakainya, tidak pernah kunci atau model pilihan milik ruang kerja. Model itu harus diizinkan pada kunci OpenRouter tersebut (kunci dengan daftar izin model akan menolaknya, dan panggilan kembali ke model eksekusi itu sendiri). Tidak ditetapkan secara bawaan: mati |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | Zona dan akun Cloudflare yang menyimpan alamat dan tunnel server yang ditautkan |
| `CASAMA_LINK_SIGN_IN_URL` | Tempat admin ruang kerja menyetujui kode tautan (bawaan `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Menghapus tunnel server yang berhenti melapor (`off`, `dry-run`, atau `on`; setelah 14 hari) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Kapan pemilik instance diperingatkan soal jumlah tunnel dan record DNS (700 tunnel, 200 record) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Relay untuk tampilan langsung dari luar komputer (layanan TURN Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Penjualan kembali data berbayar lewat Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Bantuan & dukungan: tujuan pesan dari aplikasi (bawaan support@casama.ai, dikirim dengan pengaturan emailmu) dan asisten dukungan gratis, yang berjalan dengan `CLOUD_MODEL_UPSTREAM_KEY` (model, batas pengeluaran harian $10, 60 pesan per orang per hari, dokumentasi tempatnya menyegarkan diri) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Casama Help di halaman web publik, untuk pengunjung yang belum masuk: menjawab dari dokumentasi, tidak melihat akun apa pun. Di produksi, fitur ini hanya berjalan dengan kunci Cloudflare Turnstile, jadi mati kecuali kamu menetapkannya. Kunci modelnya sendiri (atau `CLOUD_MODEL_UPSTREAM_KEY`), model, batas pengeluaran harian ($5), jumlah pesan yang boleh dikirim alamat seorang pengunjung per hari (20), dan halaman yang boleh memanggilnya |
| `ABUSE_INBOX` | Tujuan email laporan dari dalam aplikasi (bawaan abuse@casama.ai); laporan juga muncul di Konsol admin > Laporan |
| `WEB_RISK_API_KEY` | Kunci API Google Cloud dengan Web Risk API menyala. Halaman dan situs publik lalu juga diperiksa terhadap daftar malware dan phishing Google saat baru atau berubah, dan lagi setiap minggu; halaman yang terdaftar ditahan (“This page is under review”) sampai kamu menyetujuinya atau menurunkannya di Admin console > Reports. Gratis untuk 100.000 pencarian pertama per bulan (lalu $0,50 per 1.000); worker berhenti di 95.000 per bulan. Tidak ditetapkan: hanya pemeriksaan pola phishing bawaan yang berjalan (kolom kata sandi atau kartu di halaman yang berumur kurang dari 7 hari, atau nama merek besar dengan kata masuk di judul halaman) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Email tentang paket dan pembelian (uji coba berakhir, pembayaran gagal, paket berakhir, kredit menipis) dan rangkaian email sambutan singkat. Email sambutan dan tips hanya dikirim kalau `EMAIL_POSTAL_ADDRESS` ditetapkan, dan masing-masing punya tautan berhenti berlangganan sekali klik |

## Casama Link

Casama Link menghubungkan servermu ke ruang kerja Casama Cloud. Lihat [Ikhtisar Casama Link](/guide/casama-link).

| Nama                | Bawaan   | Fungsinya                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (kosong)   | Alamat Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (kosong)   | Kunci Casama Link milik server (`kcc_...`). Kosong: Casama Link mati. Server menyimpannya di Vault-nya sekali, lalu membacanya dari sana. |

Model Casama Cloud tidak memerlukan kedua pengaturan ini. **Pengaturan → Model → Casama Cloud** (atau `casama selfhost cloud-models on`) menyimpan kunci di Vault sendiri dan tidak pernah memulai ulang server. Tanpa `CASAMA_CLOUD_URL`, server memakai `CASAMA_LICENSE_SERVER` (`https://api.casama.ai` secara bawaan) sebagai alamat Casama Cloud.

Dengan keduanya ditetapkan:

- notifikasi dikirim lewat Casama Cloud kalau kunci bisa mengirimnya dan `FCM_SERVICE_ACCOUNT` kosong;
- penyedia komputer `casama-cloud` tersedia, kalau kunci punya cakupan `computers`;
- ruang kerja bisa menambahkan kunci model OpenRouter yang base URL-nya `<cloud>/link/v1/models` dan kuncinya adalah kunci Casama Link, kalau kunci punya cakupan `models`.

Lihat [Komputer cloud dan kredit](/self-hosting/casama-link-cloud).

**Akses jarak jauh.** `casama selfhost remote on` (atau **Pakai di ponselmu** di aplikasi desktop) menulis pengaturan di bawah bersama dua pengaturan di atas, serta mengubah pengaturan alamat dan pendaftaran. Jangan tetapkan secara manual; lihat [Apa yang ditetapkan](/self-hosting/remote-access#what-gets-set).

| Nama                     | Bawaan   | Fungsinya                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: server mempertahankan alamat publik lewat Casama Link, kontainer `connector` berjalan (profil Compose `link`), dan kontainer `turn` meneruskan ke relay Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (kosong)   | Id server ini di Casama Cloud. Id yang sama mendapat alamat yang sama.    |
| `CASAMA_LOCAL_URL`       | (kosong)   | Alamat di komputer server itu sendiri, yang tetap dipakai aplikasinya sendiri. |
| `SIGNUP_INVITED_ONLY`    | (kosong)   | `true`: hanya alamat email dengan undangan ruang kerja yang masih menunggu yang bisa membuat akun. Memerlukan hook pendaftaran. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Tujuan kontainer `turn` meneruskan komputer bot untuk tampilan langsung dari luar komputer. Harus sesuai dengan relay Casama Cloud. |

Compose juga menetapkan `CASAMA_LINK_TOKEN_FILE` (`/link/token`, tempat API menyimpan rahasia connector di volume `link`) dan `CONNECTOR_URL` (`http://connector:2000`, pemeriksaan kesiapan connector) untuk API.

## Situs dan domain

Situs adalah halaman yang dipasang di web dengan alamatnya sendiri (lihat [Situs dan domain](/guide/sites-and-domains)). Situs dilayani oleh port pages (`PAGES_PORT`, 8790 di Compose), proses yang sama yang melayani `PAGES_URL`, dipilih berdasarkan nama host permintaan.

Alamat situs mati sampai kamu menetapkan domain situs:

1. Pilih domain yang hanya dipakai untuk situs, jangan pernah domain aplikasi atau API-mu: situs di sana bisa membaca cookie aplikasi. Misalnya `sites.example.com`, atau domain tersendiri.
2. Arahkan record wildcard ke port pages: `*.sites.example.com` dan `sites.example.com` ke server (atau ke tunnel atau proxy yang meneruskannya ke port 8790), dengan sertifikat wildcard. Di belakang Cloudflare Tunnel, satu aturan ingress catch-all ke `http://api:8790` mencakup setiap alamat.
3. Tetapkan `CASAMA_SITES_ZONE=sites.example.com` dan mulai ulang API.

| Nama                | Bawaan            | Fungsinya                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (kosong: situs mati) | Domain situs. Setiap situs mendapat `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (kosong)     | Alamat tujuan domain polos (`example.com`) saat orang menghubungkan domain mereka sendiri. |
| `CASAMA_SITES_SERVER_IPV6` | (kosong)     | Sama, untuk IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: record domain polos mengarah ke server dan domain diteruskan ke `www`. `aname`: host DNS milik orang itu meratakan CNAME di domain polos (ALIAS/ANAME), dan domain polos dilayani langsung. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare dan Google | Resolver DNS-over-HTTPS untuk memeriksa record domain yang terhubung, dipisahkan koma. |

Nama `www`, `mail`, `api`, dan nama lain yang dicadangkan untuk server tidak bisa dipakai situs; begitu juga nama yang diawali `d-` diikuti 16 karakter, yang dicadangkan untuk domain yang terhubung.

### Domain yang terhubung

Orang bisa memasang situs di domain mereka sendiri setelah servermu bisa membuat sertifikat untuk nama host apa pun. Pilih salah satu:

- **Edge milikmu sendiri** (`CASAMA_SITES_OWN_EDGE=true`): Caddy di stack membuat sertifikat saat sebuah nama pertama kali dibuka, setelah bertanya ke API (`http://api:8787/internal/tls-ask`), yang hanya menjawab ya untuk alamat situs yang aktif atau host domain yang sudah punya bukti. Sakelar yang sama menyalakan situs catch-all Caddy (`sites-edge-true.caddy`), jadi ini juga melayani alamat domain situsmu. Port 80 dan 443 harus menjangkau Caddy secara langsung, bukan lewat tunnel. Orang menambahkan record `A`/`AAAA` ke `CASAMA_SITES_SERVER_IPV4`/`IPV6` (atau CNAME ke host pages-mu) dan record `TXT` yang membuktikan domain itu milik mereka.
- **Cloudflare for SaaS** (tiga pengaturan `CASAMA_SITES_CF_*`): Cloudflare membuat sertifikat untuk nama host khusus di zona domain situsmu, dan kamu tetap memakai tunnel.

| Nama                      | Bawaan   | Fungsinya                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: Caddy milikmu sendiri yang membuat sertifikat (TLS sesuai permintaan).        |
| `CASAMA_SITES_CF_ZONE_ID` | (kosong)   | Zona Cloudflare domain situs, dengan Cloudflare for SaaS menyala.      |
| `CASAMA_SITES_CF_API_TOKEN` | (kosong) | Token dengan izin SSL and Certificates: Edit hanya di zona itu.            |
| `CASAMA_SITES_CF_API_URL` | API Cloudflare | Hanya untuk pengujian.                                                 |

Tanpa keduanya, **Pakai domainmu sendiri** tidak ditawarkan. Membeli domain lewat Casama hanya untuk Casama Cloud dan tetap mati di server host mandiri kecuali kamu menyiapkan akun registrar (lihat `docs/DOMAINS-RUNBOOK.md` di repositori).

## Telemetri dan observabilitas

| Nama                           | Bawaan                                   | Fungsinya                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` mengirim hitungan anonim sekali seminggu (lihat di bawah).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Tujuan telemetri.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry kalau `SENTRY_DSN` ditetapkan, atau PostHog kalau `POSTHOG_API_KEY` ditetapkan, atau tidak ada), `sentry`, `posthog`, atau `none`. |
| `SENTRY_DSN`                   | (kosong)                                   | DSN berprotokol Sentry: sentry.io, Sentry yang dihosting sendiri, atau GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (kosong)                                   | Kunci proyek PostHog untuk laporan error (dan untuk analitik produk saat `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` mengirim event produk dan ringkasan harian ke analitikmu: PostHog, Google Analytics 4, atau keduanya (Casama Cloud menyalakannya). Memerlukan kunci setidaknya salah satunya. Orang dan ruang kerja yang memilih keluar dilewati. |
| `ANALYTICS_PROVIDERS`          | (setiap penyedia yang punya kunci)                | Penyedia mana yang menerima event produk: `posthog`, `ga4`, `posthog,ga4`, atau `none`. Biarkan kosong untuk memakai setiap penyedia yang kuncinya ditetapkan. |
| `GA4_MEASUREMENT_ID`           | (kosong)                                   | Google Analytics 4 (gratis): measurement id (`G-…`) dari aliran data web untuk event server.                       |
| `GA4_API_SECRET`               | (kosong)                                   | API secret Measurement Protocol untuk aliran itu (Admin → Data streams → aliran tersebut → Measurement Protocol API secrets). |
| `GA4_PROPERTY_ID`              | (kosong)                                   | Opsional. Id properti GA4 berupa angka: bersama pengaturan di bawah, akun yang dibersihkan juga dihapus dari GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (kosong)                                   | Kunci JSON service account Google dengan peran Editor di properti itu, untuk penghapusan tersebut.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Tag `environment` pada event analitik dan error: `production`, `staging`, atau `development`.                       |
| `INTERNAL_EMAILS`              | (kosong)                                   | Alamat email akun milikmu sendiri dan akun uji, dipisahkan koma. Event dari akun ini ditandai internal (`is_internal` di PostHog, `traffic_type=internal` di Google Analytics) agar bisa kamu saring. Alamatnya tidak pernah dikirim ke layanan mana pun. |
| `INTERNAL_EMAIL_DOMAINS`       | (kosong)                                   | Sama, untuk seluruh domain (`example.com`). Pencocokan tidak membedakan huruf besar dan kecil.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (kosong)                                   | Opsional. Kunci API pribadi PostHog dengan cakupan tulis person: saat akun dibersihkan, person dan event PostHog-nya juga dihapus. |
| `POSTHOG_PROJECT_ID`           | (kosong)                                   | Proyek PostHog tempat kunci di atas berada.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Alamat aplikasi PostHog untuk penghapusan person (alamat region-mu atau yang dihosting sendiri).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Alamat ingest PostHog, untuk region lain atau PostHog yang dihosting sendiri.                                               |
| `LOG_LEVEL`                    | `info`                                    | Tingkat detail log API dan worker: `debug`, `info`, `warn`, atau `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (kosong)                                   | Kirim trace ke collector OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (kosong)                                   | Alamat Langfuse. Dengan ketiga pengaturan Langfuse, eksekusi mengirim trace LLM (ruang kerja bisa memilih keluar).                   |
| `LANGFUSE_PUBLIC_KEY`          | (kosong)                                   | Kunci publik Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (kosong)                                   | Kunci rahasia Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Dibuat otomatis                                 | Bearer token untuk metrik Prometheus di `/metrics`. Tanpanya, `/metrics` mati di produksi.                     |

**Telemetri** mati kecuali kamu menyalakannya. Dengan `TELEMETRY=on`, worker mengirim sekali seminggu id instance acak, versi Casama, dan dua angka: bot dan pengguna yang aktif dalam 7 hari terakhir. Tidak ada yang lain: tanpa nama, email, konten, kunci, atau alamat.

**Analitik produk** hanya dikirim ke tempat yang kamu tentukan. Setiap penyedia menyala saat kuncinya ditetapkan; `ANALYTICS_PROVIDERS` memilih di antaranya dalam satu baris (misalnya `ga4` untuk hanya memakai Google Analytics, atau `none` untuk menghentikan semuanya sambil tetap menyimpan kunci). GA4 hanya mendapat event yang terkait dengan seseorang: event tingkat ruang kerja dan ringkasan harian tetap di PostHog. Aplikasi yang kamu bangun sendiri hanya mengirim analitik kalau `client/config/telemetry.json`-nya menyebut sebuah penyedia (lihat README client).

**Laporan error** dibersihkan sebelum dikirim: isi permintaan, header, cookie, dan pengguna dibuang, dan nilai yang tampak seperti rahasia serta email disamarkan. Aplikasi yang kamu bangun sendiri juga bisa melapor ke Firebase Crashlytics milikmu dengan `CRASHLYTICS_ENABLED=true` di `client/config/telemetry.json` (iOS, Android, dan macOS); ini mengikuti sakelar “Bagikan data penggunaan dan laporan crash” di aplikasi.

### Pelapor crash mana yang berjalan

Aplikasi menjalankan satu pelapor crash dalam satu waktu (D-417): Sentry, Firebase Crashlytics, atau pelacakan error PostHog, atau tidak ada. Dua sekaligus akan berebut sinyal crash native dan memecah crash yang sama ke dua dasbor. Build aplikasimu menentukan apa yang bisa dijalankannya: Sentry memerlukan `SENTRY_DSN`, PostHog memerlukan `POSTHOG_API_KEY`, Crashlytics memerlukan `CRASHLYTICS_ENABLED=true` dan proyek Firebase serta hanya berjalan di iOS, Android, dan macOS, dan `ERROR_REPORTING=none` menonaktifkan semuanya.

Kamu bisa mengganti pelapor yang berjalan tanpa build baru, dari pengaturan aplikasi jarak jauh di Admin → Pengaturan aplikasi ([Pengaturan aplikasi jarak jauh](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Kuncinya adalah `default` dan platform `ios`, `android`, `macos`, `windows`, `linux`, dan `web`; nilainya `sentry`, `crashlytics`, `posthog`, atau `none`. Setiap kali diluncurkan, sebelum pelapor mana pun mulai, aplikasi memilih:

1. nilai untuk platform ini, atau `default`, dari pengaturan yang disimpannya saat pemeriksaan terakhir;
2. kalau itu tidak ditetapkan, atau build tidak bisa menjalankannya di platform ini, `ERROR_REPORTING` milik build itu sendiri (`auto` berarti Sentry kalau ada DSN, atau PostHog kalau ada kunci);
3. kalau build juga tidak bisa menjalankan itu, tidak ada.

`none` selalu mematikan laporan crash. Perubahan sampai ke aplikasi dalam setengah jam dan berlaku saat aplikasi dimulai berikutnya; aplikasi yang tidak mengenal pengaturan ini mengabaikannya. Sakelar “Bagikan data penggunaan dan laporan crash” tetap bisa mematikan pelapor yang dipilih. Analitik produk PostHog tidak bergantung pada pengaturan ini. Build resmi mengunggah simbol crash ke setiap pelapor yang disiapkan untuknya (scripts/upload-symbols.sh), jadi berganti pelapor tidak pernah membuat crash tidak terbaca. Detail dukungan (Pengaturan → Bantuan) menunjukkan pelapor yang sedang dipakai.

## Cadangan dan peringatan

Pengaturan ini dibaca oleh profil opsional `backup` dan `monitoring`, bukan oleh server. Penjelasannya ada di Operasional.

| Nama | Fungsinya |
| --- | --- |
| `CASAMA_BACKUPS` | `on` setelah kamu menginstal dengan `--backups`, agar menjalankan ulang penginstal tetap mempertahankan profil `backup`. |
| `BACKUP_*` | Ke mana dan kapan kontainer `backup` mengunggah. Lihat [Cadangan di luar lokasi](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Tujuan email peringatan dari Alertmanager, lewat pengaturan SMTP di atas. Lihat [Peringatan](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Dibaca oleh `casama selfhost backup` dari shell-mu, bukan dari `.env`: penerima age untuk `--encrypt`. |

## Penyimpanan rahasia

Rahasia bernama milik bot disimpan di Supabase Vault di databasemu secara bawaan. Admin ruang kerja bisa menyimpannya di Infisical, di pengaturan ruang kerja → **Tempat rahasia disimpan**, dengan client id dan secret dari machine identity. Tidak ada pengaturan server untuk ini. Kredensial Casama lainnya (kunci model, token koneksi) tetap di Vault apa pun pilihannya.

## Kunci enkripsi

Enkripsi saat disimpan menyegel isi pesan, event eksekusi, memori, ringkasan, teks tiket, halaman, dan pengetahuan di Postgres. Enkripsi ini mati secara bawaan dan dinyalakan per ruang kerja oleh pemiliknya, setelah server punya kunci.

| Nama                               | Bawaan         | Fungsinya                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (dibuat otomatis)     | Kunci server yang membungkus kunci ruang kerja: 32 byte, base64. `install.sh` membuatnya kecuali KMS ditetapkan; cadangkan kunci ini. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (kosong)         | Kunci lama selama rotasi, dipisahkan koma.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (kosong)         | Pakai AWS KMS sebagai gantinya: id atau ARN kunci.                                                                       |
| `CONTENT_KMS_REGION`               | (kosong)         | Region kunci KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (kosong)         | Kredensial AWS untuk KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (kosong)         | Kredensial AWS untuk KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (kosong)         | Session token opsional untuk kredensial sementara.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (mati)    | `on` hanya menyimpan data kesehatan untuk ruang kerja yang enkripsi saat disimpannya menyala.                                         |

::: danger Cadangkan kuncinya
Tanpa kunci, konten terenkripsi tidak bisa dibaca. Simpan salinannya di tempat selain server.
:::

**Rotasi kunci server:**

1. Buat kunci baru dengan `openssl rand -base64 32`.
2. Pindahkan nilai saat ini ke `CONTENT_ENCRYPTION_KEY_PREVIOUS` dan taruh kunci baru di `CONTENT_ENCRYPTION_KEY`.
3. Jalankan `casama selfhost up`.
4. Tunggu setidaknya satu jam. Pemeliharaan per jam milik worker membungkus ulang setiap kunci ruang kerja yang masih memakai kunci server lama. Pemilik juga bisa langsung merotasi ruang kerjanya di pengaturan ruang kerja.
5. Hapus `CONTENT_ENCRYPTION_KEY_PREVIOUS` dan jalankan `casama selfhost up` lagi.

Rotasi membungkus ulang kunci ruang kerja dan kunci Tentang kamu milik orang-orang; rotasi tidak menulis ulang baris. Pencarian tidak bisa melihat isi teks yang disegel: pencarian memori dan pengetahuan hanya memakai embedding, yang tetap tidak dienkripsi.

**Kalau database bocor:** merotasi kunci server saja tidak cukup, karena salinan database ditambah kunci server lama tetap bisa membuka kunci data lama. Ganti juga kunci datanya:

1. Rotasi kunci server seperti di atas.
2. Sebagai pemilik instance, panggil `POST /v1/admin/encryption/replace-keys`. Ini mengganti kunci data setiap ruang kerja dan kunci Tentang kamu milik setiap orang. Pemilik ruang kerja bisa melakukan hal yang sama untuk satu ruang kerja dengan `POST /v1/orgs/{id}/encryption/replace-key`.
3. Worker mengenkripsi ulang setiap baris ke kunci baru di latar belakang, 500 baris per kolom setiap menit. Baris didekripsi dan dienkripsi lagi di server, tidak pernah di Postgres, dan tetap bisa dibaca seperti biasa selama proses berlangsung. Status enkripsi ruang kerja menunjukkan `rekeying: true` sampai selesai.
4. Kunci lama dihapus 15 menit setelah baris terakhirnya dipindahkan, setelah tidak ada lagi tempat di database yang menyimpan nilai yang dienkripsi dengannya.

Konten dalam salinan yang bocor tetap bisa dibaca oleh siapa pun yang memilikinya; mengganti kunci melindungi semuanya sejak saat itu.

## Penerusan audit dan fitur enterprise

SAML single sign-on, ekspor log audit, dan penerusan log audit memerlukan lisensi bisnis yang mencakupnya (lisensi tahunan menambahkan single sign-on dan penerusan audit). Kuncinya dimasukkan ke `CASAMA_LICENSE_KEY` atau di aplikasi; lihat [Lisensi](/self-hosting/licenses). Lihat [Penerusan log audit](/self-hosting/operations#audit-log-forwarding).

## Privasi dan retensi

| Nama                           | Bawaan   | Fungsinya                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Jumlah hari antara permintaan penghapusan akun dan pembersihannya (0 sampai 30).                                            |

Akun yang dihapus dibersihkan bersama ruang kerja yang hanya dimilikinya dan snapshot komputernya. Event eksekusi disimpan sesuai pengaturan retensi setiap ruang kerja (bawaan 180 hari). Lihat [Privasi](/guide/privacy).

## Pengaturan lanjutan

Server dan supervisor membaca pengaturan ini, tetapi file compose bawaan tidak meneruskannya. Tambahkan ke `environment:` layanan di file compose dalam folder instalasimu. Pembaruan mengganti file itu, jadi catat perubahanmu. API dan worker berbagi blok `x-casama` di bagian atas:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Lalu tetapkan nilainya di `.env` dan jalankan `casama selfhost up`. Pembaruan mengganti file compose, jadi terapkan lagi editanmu setelahnya.

**API dan worker:**

| Nama                       | Bawaan             | Fungsinya                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Mesin milik orang-orang sebagai komputer bot lewat aplikasi pendamping desktop.                         |
| `EMBEDDINGS`               | `auto`              | `auto` membuat embedding memori dengan kunci OpenAI milik ruang kerja kalau ada; `none` hanya memakai pencarian teks lengkap. |
| `AI_GATEWAY_PROVIDERS`     | (semua)               | Batasi AI Gateway ke beberapa penyedia, dipisahkan koma: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (kosong)             | Tautan penampil trace yang berisi `{trace_id}`, ditampilkan di linimasa eksekusi.                          |
| `TURN_TLS_PORT`            | (kosong)             | Tawarkan juga alamat `turns:` di port ini. Relay bawaan tidak melayani TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (milik AWS)             | Endpoint KMS khusus, misalnya endpoint VPC.                                            |
| `MODEL_PRICES_URL`         | Daftar model OpenRouter | Tempat worker membaca harga model sekali sehari, untuk biaya yang ditampilkan di eksekusi dan anggaran. `off` hanya memakai tabel bawaan. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Model Gemini Live untuk panggilan langsung (dipakai saat ruang kerja punya kunci Google AI).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Kapan panggilan langsung dipangkas: setelah percakapan melewati pemicu, giliran bicara tertua dibuang sampai tersisa sebanyak target. Obrolan dua arah sekitar 1.500 token per menit, jadi nilai bawaan memangkas setelah sekitar lima menit obrolan dan menyisakan dua menit terakhir. Gemini Live menagih setiap giliran untuk seluruh panggilan sejauh itu, jadi angka yang lebih kecil membuat panggilan panjang lebih murah, sedangkan angka yang lebih besar membuat bot mengingat lebih banyak isi panggilan. Instruksi dan alat bot tidak dihitung; keduanya tetap ikut di setiap giliran. Keduanya harus minimal `1000`, dan target di bawah pemicu. |
| `PDF_CHROMIUM_PATH`        | (kosong: ekspor PDF mati) | Binary Chromium di image milik API, dipakai saat `PDF_RENDERER_URL` kosong. Chromium tidak bisa mempertahankan sandbox-nya di kontainer biasa, jadi lebih baik pakai [sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (kosong)             | Rahasia penandatanganan langganan webhook Composio ke `<PUBLIC_API_URL>/hooks/composio`. Dengan rahasia ini, email baru dan perubahan kalender di aplikasi yang terhubung lewat Composio memulai pemindaian sapaan bot lebih awal; tanpanya, pemindaian tetap sesuai jadwal. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (kosong: tempel token bot) | Aplikasi Slack milikmu sendiri untuk memasang bot ke ruang kerja Slack dengan sekali klik (manifest di `infra/slack/`). Tanpanya, orang menghubungkan Slack dengan token bot. Lihat [Aplikasi chat](/guide/chat-apps). |

**Supervisor:**

| Nama                   | Bawaan         | Fungsinya                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPU untuk setiap komputer baru.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPU yang boleh dipakai komputer selama mesin sedang longgar; jatahnya di mesin yang sibuk tetap mengikuti ukurannya. |
| `DEFAULT_PROVIDER`     | `docker`        | Penyedia untuk komputer yang meminta penyedia bawaan. Lihat [Penyedia komputer](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Berapa lama streamer tampilan langsung tetap berjalan setelah penonton terakhir pergi.               |
| `OBJECT_STORE`, `S3_*` | Filesystem      | Lihat [Penyimpanan objek](#object-storage).                                                    |
| Pengaturan penyedia      | (tidak ada)          | Lihat [Penyedia komputer](/self-hosting/computers).                                        |

**Proxy egress:**

| Nama                    | Bawaan   | Fungsinya                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (kosong)   | Rentang alamat tambahan yang diblokir untuk komputer, selain rentang privat bawaan. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Dengan `EGRESS_ABUSE=on`: jumlah koneksi baru per menit yang boleh dibuka satu komputer ke satu host. Kalau lebih, proxy menjawab 429 (`X-Casama-Egress: flood`) dan melaporkan banjir koneksi; tiga kali dalam satu jam akan menangguhkan ruang kerja. `0` mematikannya. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Dengan `EGRESS_ABUSE=on`: batas unggah setiap komputer dalam Mbit/s, rata-rata sekitar satu menit (lonjakan senilai 10 detik tetap berjalan dengan kecepatan penuh). Kalau lebih, proxy membaca lebih lambat dari komputer alih-alih memutusnya. Unduhan tidak dibatasi. `0` mematikannya. |

**Hanya untuk pengujian dan pengembangan.** Server juga membaca nama-nama yang mengarahkannya ke layanan tiruan atau merekam panggilan model. Jangan pernah tetapkan di server sungguhan: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL`, dan `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR`, serta `EGRESS_PROXY_PORT` dan `NAME_PREFIX` milik supervisor ditetapkan di dalam image atau oleh Compose; biarkan saja.

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Operasional](/self-hosting/operations)
- [Penyedia komputer](/self-hosting/computers)
- [Pemecahan masalah](/self-hosting/troubleshooting)
- [Privasi](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Pakai servermu di ponsel](/self-hosting/remote-access)
