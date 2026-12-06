# Pemecahan masalah

Masalah yang mungkin kamu temui saat menjalankan server Casama sendiri, masing-masing berupa gejala, penyebab, dan solusi. Sebagian besar dimulai dengan dua perintah yang sama:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Pemilik instance juga bisa memeriksa kesehatan setiap layanan di Pengaturan → konsol admin.

## Lisensi

### “license_required”

**Penyebab:** Server belum punya lisensi, jadi berada dalam mode penyiapan.

**Solusi:** Masuk dengan akun Casama-mu di aplikasi yang terhubung ke server untuk mendapatkan lisensi pribadi, atau masukkan kunci bisnis. Di server, jalankan `casama selfhost license personal` untuk lisensi pribadi. Lihat [Lisensi](/self-hosting/licenses).

### “license_expired”

**Penyebab:** Lisensi sudah habis lebih dari 14 hari yang lalu, jadi eksekusi bot baru berhenti. Datamu masih ada untuk dibaca, diekspor, dan dicadangkan.

**Solusi:** Pastikan server bisa menjangkau `api.casama.ai` agar kunci pribadi atau uji coba bisa diperpanjang, atau masukkan kunci baru.

### “license_seats”

**Penyebab:** Menambahkan anggota lain memerlukan lebih banyak slot. Lisensi pribadi hanya punya satu anggota.

**Solusi:** Dapatkan [lisensi bisnis](/self-hosting/licenses#business) dengan slot yang cukup, atau keluarkan seorang anggota.

### Lisensi berhenti diperpanjang

**Penyebab:** Server tidak bisa menjangkau `api.casama.ai`, atau lisensinya pindah: kamu masuk untuk lisensi pribadi di komputer lain.

**Solusi:** Periksa HTTPS keluar. Untuk memakai server ini lagi, dapatkan lisensi pribadi di server ini; lisensinya akan pindah kembali.

## Instalasi

### “Docker is not running (or this user cannot use it)”

**Penyebab:** Daemon Docker tidak berjalan, atau penggunamu tidak diizinkan memakainya.

**Solusi:** Jalankan Docker (`sudo systemctl start docker`, atau buka Docker Desktop). Di Linux, tambahkan penggunamu ke grup `docker` (`sudo usermod -aG docker $USER`), keluar dan masuk lagi, lalu jalankan `docker info` untuk memeriksa.

**Di penyiapan terpandu aplikasi Mac** (Siapkan Casama di Mac ini), langkah Docker menunggu sampai `docker info` menjawab. Kalau menunggu lebih dari satu menit:

- Cari ikon paus Docker di bar menu. Docker siap saat ikon paus berhenti bergerak.
- Kalau Docker menampilkan jendela yang memintamu menyetujui ketentuannya, selesaikan itu dulu. Masuk ke Docker bersifat opsional.
- Jalankan `docker info` di Terminal. Kalau mencetak versi server, tekan **Periksa lagi** di aplikasi. Kalau mencetak error, tutup Docker dari menunya, buka lagi, lalu tunggu ikon paus.
- OrbStack dan Colima juga bisa: jalankan, lalu pastikan `docker info` menjawab.

### “Docker Compose v2 is needed”

**Penyebab:** Hanya `docker-compose` lama (v1) yang terinstal, atau tidak ada Compose sama sekali.

**Solusi:** Instal plugin Docker Compose agar `docker compose version` berfungsi, lalu jalankan penginstal lagi.

### “Couldn't pull the images”

**Penyebab:** Tidak ada akses internet, atau registry membatasi laju penarikan anonim. Image Supabase berasal dari `public.ecr.aws`, yang hanya mengizinkan sedikit penarikan anonim sekaligus. Penginstal sudah menarik dua sekaligus dan mencoba ulang lima kali.

**Solusi:** Tunggu beberapa menit dan jalankan instalasi lagi. Image yang sudah selesai diunduh tetap disimpan.

### “Warning: less than 8 GB of memory”

**Penyebab:** Mesin punya memori lebih sedikit dari yang diperlukan Casama untuk beberapa komputer.

**Solusi:** Instalasi tetap berlanjut, tetapi komputer mungkin gagal berjalan. Pakai mesin yang lebih besar, turunkan `COMPUTER_MEMORY_MB`, atau jalankan komputer di tempat lain (lihat [Penyedia komputer](/self-hosting/computers)).

### “The API did not become ready”

**Penyebab:** Ada bagian stack yang gagal berjalan dalam tiga menit. Biasanya: layanan `migrate`, Supabase Auth, atau API yang crash karena pengaturan yang salah.

**Solusi:**

1. Periksa layanan mana yang mati: `casama selfhost status`.
2. Baca log-nya: `casama selfhost logs migrate api auth`.
3. Kalau `api` mencatat `Invalid environment: <NAME>: ...`, perbaiki pengaturan itu di `.env` dan jalankan `casama selfhost up`.
4. Kalau `migrate` mencatat `Auth/Realtime schemas did not appear`, lihat entri berikutnya.

### Migrasi menunggu, lalu gagal dengan “Auth/Realtime schemas did not appear”

**Penyebab:** `migrate` menunggu hingga empat menit agar Supabase Auth dan Realtime membuat skema database-nya sebelum menerapkan migrasi Casama. Kalau Auth atau Realtime terus crash, skema itu tidak pernah muncul.

**Solusi:** Baca `casama selfhost logs auth realtime` dan perbaiki apa yang dilaporkannya (entri berikutnya membahas yang paling umum). Lalu jalankan `casama selfhost up`; `migrate` berjalan lagi dan hanya menerapkan migrasi yang belum diterapkan (dicatat di `public.casama_migrations`).

### Supabase Auth tidak mau berjalan

**Gejala:** `auth` terus-menerus dimulai ulang; masuk gagal dengan error gateway.

**Penyebab:** Biasanya salah satu dari ini:

- `SIGNUP_HOOK_URI` adalah alamat `http://` biasa. Supabase Auth hanya menerima URL hook `https://` (http biasa hanya di localhost dan `host.docker.internal`), dan menolak berjalan kalau tidak, bahkan saat hook mati.
- `SAML_PRIVATE_KEY` berformat PKCS#8. Auth memerlukan PKCS#1. Penginstal sebelum November 2026 menulis PKCS#8.

**Solusi:** Jalankan `./install.sh` lagi: penginstal mengonversi kunci SAML dan tidak menyentuh bagian `.env` lainnya. Tetapkan `SIGNUP_HOOK_URI` ke kosong (penginstal akan mengisinya) atau ke `https://<your domain>/hooks/auth/before-user-created`. Lalu jalankan `casama selfhost up`.

### Saya menjalankan ulang penginstal dengan `--domain`, tetapi alamatnya tidak berubah

**Penyebab:** Kalau `.env` sudah ada, penginstal mempertahankannya. `--domain`, `--local`, dan `--http-port` hanya berlaku pada saat pertama kali dijalankan.

**Solusi:** Edit sendiri pengaturan alamat di `.env`. Lihat [Inti dan URL](/self-hosting/configuration#core-and-urls).

### Caddy tidak bisa mendapatkan sertifikat

**Gejala:** Browser menampilkan error TLS; `casama selfhost logs caddy` menampilkan error ACME.

**Penyebab:** Domain belum mengarah ke server, atau port 80 dan 443 tidak bisa dijangkau dari internet.

**Solusi:** Periksa record DNS (`dig +short casama.example.com`) dan firewall-mu, lalu jalankan `docker compose --env-file .env --env-file images.env restart caddy`. Di belakang proxy lain yang menangani TLS, tetapkan `CASAMA_SITE=:80` (lihat [Di belakang proxy lain](/self-hosting/configuration#behind-another-proxy)).

## Pemeriksaan kesehatan

### Halaman utama menampilkan “Casama is running”, tetapi aplikasi tidak bisa masuk

**Penyebab:** Catatan itu berarti Caddy berjalan tetapi aplikasi web belum terinstal; Caddy hanya menjawab halaman utama. Path lain menunjukkan status sebenarnya.

**Solusi:** Periksa API secara langsung:

```sh
curl -i https://casama.example.com/readyz
```

`200` dengan `"status":"ok"` berarti API dan database baik-baik saja. `503` dengan `"degraded"` berarti API tidak bisa menjangkau database: periksa `casama selfhost logs db api`. `502` dengan “Casama isn't ready yet” berarti Caddy tidak bisa menjangkau layanan itu.

## Masuk dan email

### Email konfirmasi dan masuk tidak pernah sampai

**Penyebab:** Supabase Auth hanya mengirim email lewat SMTP, dan server baru belum punya SMTP. Akun baru dikonfirmasi otomatis (`EMAIL_AUTOCONFIRM=true`), jadi kata sandi berfungsi, tetapi tautan masuk, kode, dan reset kata sandi lewat email tidak.

**Solusi:** Tetapkan `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, dan `SMTP_ADMIN_EMAIL` (lihat [Email](/self-hosting/configuration#email)), lalu `casama selfhost up`. Periksa masalah pengiriman di `casama selfhost logs auth`.

### Tautan email membuka halaman yang tidak ada

**Penyebab:** File compose lama membuat tautan Auth sebagai `<address>/verify`, padahal Auth dilayani di bawah `/auth/v1`. Atau tautan mendarat di alamat API padahal kamu mengharapkan aplikasi webmu.

**Solusi:** Perbarui: file compose bawaan sekarang mengirim tautan ke `<address>/auth/v1/verify`. Agar orang mendarat di aplikasi webmu setelah membuka tautan, tetapkan `AUTH_SITE_URL` ke alamatnya (lihat [Email](/self-hosting/configuration#email)), lalu `casama selfhost up`.

### Undangan menampilkan kode alih-alih mengirim email

**Penyebab:** SMTP (`SMTP_HOST`) maupun Resend (`RESEND_API_KEY`) tidak ditetapkan, jadi Casama tidak bisa mengirim email.

**Solusi:** Bagikan kodenya ke orang itu, atau tetapkan pengaturan SMTP (atau `RESEND_API_KEY`) dan `EMAIL_FROM`, lalu mulai ulang.

### Setiap pendaftaran ditolak dengan “terbatas untuk alamat email yang disetujui”

**Penyebab:** `SIGNUP_ALLOWED_EMAILS` tidak mencakup email itu atau domainnya. Kalau tidak ada seorang pun yang bisa mendaftar, `AUTH_HOOK_SECRET` tidak ada atau berbeda antara Auth dan API; tanpa rahasia yang valid, daftar izin menolak semua orang.

**Solusi:** Periksa daftarnya dan pastikan `SIGNUP_HOOK_ENABLED=true` dan `AUTH_HOOK_SECRET=v1,whsec_...` sudah ditetapkan, lalu `casama selfhost up`.

### Tidak ada yang punya konsol admin

**Penyebab:** Pemilik instance adalah akun pertama, kecuali `INSTANCE_ADMIN_EMAILS` ditetapkan. Kalau ditetapkan, hanya email-email itu yang menjadi pemilik.

**Solusi:** Tetapkan `INSTANCE_ADMIN_EMAILS=you@example.com` dan jalankan `casama selfhost up`.

## Aplikasi tidak bisa menjangkau server

### “Tidak bisa terhubung” di aplikasi atau CLI

**Penyebab:** Aplikasi atau CLI mengarah ke alamat yang salah, atau server tidak bisa dijangkau dari perangkat itu. Server `--local` hanya menjawab di mesin tempatnya berjalan; instal dengan `--lan` untuk menjangkaunya dari perangkat lain di jaringanmu (lihat [Jangkau dari jaringan lokalmu](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Solusi:**

1. Di aplikasi, ketuk **Opsi lainnya** → chip **Server** (atau **Pakai server lain**) dan periksa alamatnya, termasuk `https://`.
2. Di CLI, periksa `casama config`, dan tetapkan dengan `casama config --api-url <address>`.
3. Dari perangkat itu, buka `<address>/healthz` di browser. Hasilnya seharusnya `{"status":"ok"}`.

### Aplikasi web di domain lain mendapat error CORS

**Penyebab:** Di produksi, API hanya mengizinkan panggilan browser dari alamat publiknya dan origin di `CORS_ORIGINS`.

**Solusi:** Tambahkan origin aplikasi web, misalnya `CORS_ORIGINS=https://app.example.com`, lalu `casama selfhost up`. Aplikasi native dan CLI tidak memerlukan ini.

### Tautan ke halaman bot mengarah ke `localhost:8790`

**Penyebab:** Pages dilayani dari origin tersendiri, dan `CASAMA_PAGES_URL` secara bawaan adalah `http://localhost:8790`.

**Solusi:** Beri Pages domain tersendiri dengan `CASAMA_PAGES_SITE` dan `CASAMA_PAGES_URL` (lihat [Inti dan URL](/self-hosting/configuration#core-and-urls)).

### Koneksi OAuth, MCP terhosting, atau panggilan antar-agen mengembalikan 502 atau aplikasi web

**Penyebab:** Caddy hanya meneruskan path dalam matcher `@api` di `Caddyfile` pada folder instalasimu ke API; selebihnya dikirim ke aplikasi web. Caddyfile lama tidak menyertakan sebagian dari `/oauth/*` (tujuan redirect untuk koneksi aplikasi), `/mcp`, `/a2a/*`, `/links/*`, `/link/*`, dan `/telephony/*`.

**Solusi:** Perbarui (`casama selfhost update`), atau tambahkan sendiri path yang hilang ke matcher `@api`, misalnya `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Lalu mulai ulang Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Permintaan tanpa masuk mendapat “rate_limited” di belakang tunnel

**Penyebab:** Di belakang tunnel di mesin yang sama (misalnya Cloudflare Tunnel), setiap permintaan sampai ke Caddy dari alamat tunnel, jadi semua pemanggil yang belum masuk berbagi satu batas laju.

**Solusi:** Tetapkan `TRUSTED_CLIENT_IP_HEADER` ke header yang membawa alamat asli pemanggil (`cf-connecting-ip` untuk Cloudflare), lalu `casama selfhost up`.

## Komputer

### Bot bilang tidak punya komputer

**Penyebab:** API atau worker tidak bisa menjangkau supervisor, atau supervisor belum dikonfigurasi. Konsol admin menampilkan “Sandbox supervisor: Not configured” atau tidak sehat.

**Solusi:** Periksa `casama selfhost logs supervisor`. Supervisor menolak berjalan tanpa `SUPERVISOR_TOKEN` (16+ karakter), `COMPUTER_TOKEN_SECRET`, dan `EGRESS_CONTROL_TOKEN`; jalankan ulang `./install.sh` untuk menambahkan pengaturan yang dibuat otomatis yang hilang. Kalau mencatat `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, tambahkan pengaturan penyedia itu atau hapus `DEFAULT_PROVIDER`.

### Komputer gagal berjalan

**Penyebab:** Yang umum:

- Image komputer tidak ada. Instalasi menarik image tanpa desktop; image desktop hanya dengan `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` ditetapkan tetapi gVisor tidak terinstal atau tidak terdaftar di Docker.
- Host kehabisan memori atau disk.

**Solusi:**

1. Periksa image: `docker images | grep computer-`. Dapatkan image desktop dengan `./install.sh --with-desktop`.
2. Periksa `docker info | grep -i runsc`. Kalau tidak ada, tetapkan `SANDBOX_RUNTIME=` (kosong) dan jalankan `casama selfhost up`, atau instal gVisor.
3. Periksa `free -h` dan `df -h`, serta log supervisor.

### “The computer could not be reached”

**Penyebab:** API menjawab `503` dengan `computer_unavailable` saat tidak bisa menjangkau komputer, misalnya saat komputer sedang berhenti, dimulai ulang, atau bangun, atau saat supervisor mati. Komputer pribadi yang aplikasi desktopnya tidak terhubung menjawab `409` dengan `device_offline`.

**Solusi:** Tunggu sebentar dan coba lagi. Kalau terus terjadi, periksa `casama selfhost logs supervisor` dan `docker ps --filter name=casama-c-`.

### Komputer tidak bisa menjangkau sebuah situs web

**Penyebab:** Proxy egress memblokir alamat privat, loopback, link-local, CGNAT, dan yang dicadangkan, plus apa pun di `EGRESS_BLOCKED_CIDRS`. Lalu lintas non-HTTP (misalnya SSH) tidak punya jalur keluar.

**Solusi:** Periksa `casama selfhost logs egress`, yang mencatat setiap koneksi yang ditolak. Layanan di LAN-mu memang sengaja tidak bisa dijangkau dari komputer; `OUTBOUND_ALLOW_CIDRS` hanya berlaku untuk API dan worker.

### Bot tidak bisa menjangkau Ollama atau layanan lain di jaringan saya

**Penyebab:** Panggilan keluar server memblokir alamat privat kecuali kamu mengizinkannya. Di Linux, `host.docker.internal` tidak di-resolve di dalam kontainer secara bawaan.

**Solusi:** Tetapkan `OUTBOUND_ALLOW_CIDRS` ke jaringannya (misalnya `192.168.1.0/24`), jalankan `casama selfhost up`, dan pakai alamat LAN host di base URL kredensial.

### Server plugin tidak berjalan di komputer

**Gejala:** Menginstal plugin dengan server lokal (stdio) gagal, atau alatnya tidak pernah muncul.

**Penyebab:** Server plugin berjalan di dalam komputer bot, dijalankan oleh `computerd`. Komputer yang masih memakai image dari sebelum pembaruanmu punya `computerd` lama yang tidak bisa menjalankannya. Template dan snapshot terhosting yang dibangun dari image lama punya masalah yang sama.

**Solusi:** Jalankan `casama selfhost update` agar image komputer sesuai dengan servermu, lalu biarkan komputer tidur dan bangun, atau mulai ulang dari aplikasi. Untuk penyedia terhosting, bangun ulang template atau snapshot-mu dari image baru.

### Banyak kontainer komputer lama masih berjalan

**Penyebab:** Supervisor membuat komputer di luar Compose, jadi `casama selfhost down` membiarkannya. Worker menghentikan komputer yang diam setelah 5 menit, tetapi hanya selama worker berjalan.

**Solusi:** Jalankan stack lagi dengan `casama selfhost up`. Untuk melihatnya: `docker ps --filter name=casama-c-`.

## Tampilan langsung

### Tampilan langsung terus “menghubungkan”

**Penyebab:** Penonton hanya bisa menjangkau layar komputer lewat relay TURN di port 3478. Port ini biasanya diblokir firewall, atau `TURN_PUBLIC_HOST` menyebut host yang tidak bisa dijangkau penonton (misalnya `localhost` di server).

**Solusi:**

1. Buka 3478, UDP dan TCP, di firewall server dan security group cloud mana pun.
2. Periksa bahwa `TURN_PUBLIC_HOST` di `.env` di-resolve ke server dari perangkat penonton.
3. Periksa baris “Relay tampilan langsung” di konsol admin, dan `casama selfhost logs turn`.
4. Pastikan komputer memakai image desktop.

Jaringan yang memblokir UDP sekaligus port 3478 tidak bisa memakai tampilan langsung: relay bawaan tidak melayani TLS di 5349. Untuk penyedia terhosting, relay harus bisa dijangkau dari internet.

### Di luar rumah, tampilan langsung menampilkan tangkapan layar

**Penyebab:** Server ada di komputermu sendiri dan kamu menjangkaunya lewat alamat Casama Link-nya. Relay server berada di belakang router-mu, jadi video langsung dari luar rumah melewati relay di Casama Cloud, yang tersedia di paket Plus ke atas. Tanpanya, kamu melihat layar sekitar sekali per detik.

**Solusi:**

1. Jalankan `casama selfhost remote status`, atau buka **Pengaturan → Casama Link**. Keduanya menunjukkan apakah tampilan langsung dari luar komputer sudah termasuk.
2. Kalau sudah termasuk tetapi kamu masih melihat tangkapan layar, mulai ulang stack sekali (`casama selfhost up`), agar kontainer `turn` mulai meneruskan ke relay, lalu periksa `casama selfhost logs turn` untuk “forwarding port 3479”.
3. Komputer bot yang sudah melakukan streaming dimulai ulang dengan relay saat pertama kali seseorang menonton dari luar. Tutup tampilan langsung lalu buka lagi.

## Akses jarak jauh (Casama Link)

Mulai dengan:

```sh
casama selfhost remote status
```

Perintah ini memeriksa jalur yang ditempuh permintaan ponsel, dari ujung terjauh ke belakang: catatan Casama Cloud tentang servermu, `connector` di komputermu, dan alamat seperti yang dilihat dunia luar. Layar Casama Link di aplikasi menunjukkan hal yang sama, dengan **Periksa lagi**.

### “Buat akunmu di server ini dulu”

**Penyebab:** Akses jarak jauh menutup pendaftaran, dan selama belum ada akun, orang pertama yang mendaftar akan memiliki server itu.

**Solusi:** Buka aplikasi di komputer, daftar di servermu, lalu nyalakan akses jarak jauh.

### “Server tidak berjalan”

**Penyebab:** `remote on` memeriksa akun server di database-nya lebih dulu, dan stack sedang mati.

**Solusi:** `casama selfhost up`, lalu coba lagi.

### “Server ini sudah punya alamat publik”

**Penyebab:** `CASAMA_PUBLIC_URL` server adalah alamat `https://` yang bukan mesin ini: sebuah domain, atau tunnel milikmu sendiri. Alamat dari Casama Link ditujukan untuk server yang belum punya alamat seperti itu.

**Solusi:** Tidak ada yang perlu dilakukan untuk menjangkaunya. Untuk notifikasi di aplikasi dari toko aplikasi, jalankan `casama selfhost remote link`.

### “Casama Cloud ini tidak memberikan alamat”

**Penyebab:** Casama Cloud yang ditautkan server (`CASAMA_CLOUD_URL`, `--cloud`, atau `https://api.casama.ai`) tidak menjalankan alamat Casama Link.

**Solusi:** Periksa alamat yang kamu berikan. Casama Cloud yang kamu jalankan sendiri memerlukan pengaturan `CASAMA_LINK_*` yang tercantum di [Pengaturan yang hanya dipakai Casama Cloud](/self-hosting/configuration#settings-only-casama-cloud-uses).

### “Kunci Casama Cloud server ini tidak bisa memegang alamat”

**Penyebab:** `CASAMA_CLOUD_KEY` adalah kunci untuk komputer cloud dan kredit, dibuat di layar Penagihan Casama Cloud. Kunci itu tidak punya cakupan `remote_access`.

**Solusi:** Jalankan `casama selfhost remote on --relink` untuk mendapatkan kunci tertaut. Ini mengganti kunci lama, jadi untuk tetap memakai komputer cloud dan kredit, pakai satu kunci dengan keempat cakupan. Lihat [Satu kunci per server](/self-hosting/casama-link-cloud#_2-configure-your-server).

### “Kode itu habis masa berlakunya sebelum disetujui”

**Penyebab:** Kode tautan berlaku selama 15 menit.

**Solusi:** Jalankan perintahnya lagi (atau pilih **Gunakan di ponselmu** lagi) dan setujui kode baru. Hanya pemilik atau admin ruang kerja Casama Cloud yang bisa menyetujuinya.

### “Paketmu menghubungkan 1 server”

**Penyebab:** Ruang kerja Casama Cloud sudah menautkan server sebanyak yang diizinkan paketnya.

**Solusi:** Hapus server yang tidak lagi kamu pakai di ruang kerja itu (**Pengaturan → Penagihan**, lalu **Tagihan per server, server Casama Link, dan kunci**, lalu **Server tertaut**), atau tautkan server ini ke ruang kerja lain dengan `casama selfhost remote on --relink`.

### Connector tidak terhubung

**Gejala:** “Alamat sudah disiapkan, tetapi connector server ini belum menjangkaunya”, atau aplikasi menampilkan “Jaringan ini memblokir koneksi.”

**Penyebab:** Kontainer `connector` menjangkau Cloudflare lewat port keluar 7844, TCP dan UDP. VPN, jaringan kantor, atau firewall yang ketat sering memblokirnya.

**Solusi:**

1. `casama selfhost logs connector` menunjukkan apa yang sudah dicobanya.
2. Matikan VPN, atau izinkan port keluar 7844, lalu tunggu satu menit.
3. Kalau log menyatakan sedang menunggu rahasia tunnel, periksa baris `casama link:` di `casama selfhost logs api`. API mengambil rahasia dari Casama Cloud saat mulai dan melapor setiap jam.

### “Connector tidak berjalan”

**Penyebab:** Kontainer `connector` tidak ada, biasanya karena stack dijalankan tanpa profil `link`.

**Solusi:** Jalankan dengan `casama selfhost up` (yang menambahkan profil itu selama akses jarak jauh menyala), atau jalankan ulang `./install.sh`. Dengan Compose biasa, tambahkan `--profile link`.

### Connector terhubung, tetapi alamatnya tidak menjawab

**Penyebab:** Alamat baru bisa butuh satu menit. Setelah itu, biasanya Caddy atau API tidak berjalan.

**Solusi:** `casama selfhost status`, lalu `casama selfhost logs caddy api`.

### “Alamat server ini berubah”

**Penyebab:** Casama Cloud memberi server alamat yang berbeda dari yang ada di `.env`-nya. Server tidak mau menjalankan tunnel untuk alamat yang tidak dipakai tautan masuk dan webhook-nya.

**Solusi:** Jalankan `casama selfhost remote on` lagi, agar stack disiapkan dengan alamat baru.

### Ponsel menampilkan “Servermu offline” atau “Tidak bisa menjangkau server Casama-mu”

**Penyebab:** “Servermu offline” berarti Cloudflare menjawab tetapi komputer di balik alamat itu tidak: komputer sedang tidur, mati, atau tanpa internet, atau stack sedang mati. “Tidak bisa menjangkau server Casama-mu” berarti tidak ada yang menjawab sama sekali, sering kali karena ponselnya sendiri sedang offline.

**Solusi:** Bangunkan komputer dan periksa `casama selfhost status`. Aplikasi memeriksa lagi setiap 10 detik dan tersambung kembali dengan sendirinya. Di Mac, nyalakan **Jaga Mac ini tetap bangun saat dicolokkan** di layar Casama Link.

### Aplikasi di komputer mengeluarkan saya setelah fitur ini dinyalakan

**Penyebab:** Aplikasi di komputer server itu sendiri seharusnya tetap memakai alamat lokal. Itu memerlukan `CASAMA_LOCAL_URL` di `.env`, yang ditetapkan oleh `casama selfhost remote on`.

**Solusi:** Periksa bahwa `CASAMA_LOCAL_URL` sudah ditetapkan (misalnya `http://localhost:8080`) dan bahwa server di aplikasi adalah alamat itu, bukan alamat publik.

### Notifikasi tidak sampai ke ponsel

**Penyebab:** Hanya server tertaut yang bisa menjangkau aplikasi dari toko aplikasi, dan hanya kalau server tidak punya kunci Firebase sendiri: `FCM_SERVICE_ACCOUNT` dari proyek Firebase lain tidak bisa menjangkaunya. Server yang kuncinya ditolak Casama Cloud berhenti mengirim lewat Casama Cloud sampai server dimulai ulang.

**Solusi:** Periksa layar Casama Link: notifikasi dikirim lewat Casama Cloud kalau **Notifikasi privat** ditawarkan di sana. Kosongkan `FCM_SERVICE_ACCOUNT` kalau berisi kunci untuk proyek lain, jalankan `casama selfhost up`, lalu periksa baris `push relay` di `casama selfhost logs worker`.

### Akses jarak jauh dimatikan oleh Casama Cloud

**Penyebab:** Server dihapus dari ruang kerjanya, kuncinya dicabut, atau alamatnya ditangguhkan setelah ada laporan.

**Solusi:** `casama selfhost remote status` menunjukkan penyebabnya. Dihapus atau dicabut: jalankan `casama selfhost remote on --relink`. Ditangguhkan: kirim email ke `security@casama.ai`.

## Cadangan dan pemulihan

### “age is not installed”

**Solusi:** Instal age (`apt install age` atau `brew install age`) di mesin yang menjalankan pencadangan atau pemulihan.

### “This backup is encrypted; pass --identity with your age key file”

**Solusi:** Jalankan `casama selfhost restore <folder> --identity backup.key` dengan kunci privat yang cocok dengan salah satu penerima yang dipakai saat cadangan dienkripsi. “age could not decrypt ... (wrong identity?)” berarti kuncinya tidak cocok.

### `pg_restore` mencetak banyak peringatan selama pemulihan

**Penyebab:** Supabase memiliki beberapa objek database yang tidak bisa dihapus atau dibuat ulang oleh `pg_restore --clean`.

**Solusi:** Tidak perlu apa-apa: datanya sudah dipulihkan. Periksa dengan masuk setelah stack berjalan lagi.

### Setelah memulihkan di mesin baru, masuk atau konten terenkripsi gagal

**Penyebab:** `restore` tidak memulihkan `.env`. Instalasi baru membuat kunci baru, jadi token, rahasia JWT, atau `CONTENT_ENCRYPTION_KEY` tidak lagi cocok dengan datanya.

**Solusi:** Taruh file `env` dari cadangan sebagai `.env`, jalankan `./install.sh` (penginstal mempertahankan file itu), lalu pulihkan lagi. Lihat [Pulihkan](/self-hosting/operations#restore).

### File Pustaka hilang setelah pemulihan

**Penyebab:** `casama selfhost backup` tidak mengarsipkan volume `library`, dan `restore` tidak mengekstrak `library.tar.gz` dari kontainer cadangan terjadwal.

**Solusi:** Ekstrak sendiri `library.tar.gz` ke volume `library`, misalnya dengan kontainer sekali jalan yang memasang volume itu. Lihat [Cadangkan servermu](/self-hosting/operations#back-up-your-server).

### “No install.sh in ...”

**Penyebab:** Perintah `casama selfhost` memerlukan folder instalasimu. Perintah ini mencarinya di `--dir`, lalu `CASAMA_SELFHOST_DIR`, lalu direktori saat ini.

**Solusi:** Berikan `--dir /path/to/casama` atau tetapkan `CASAMA_SELFHOST_DIR`.

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Konfigurasi](/self-hosting/configuration)
- [Operasional](/self-hosting/operations)
- [Penyedia komputer](/self-hosting/computers)
- [Tanya jawab](/faq)
