# Instal di server

Jalankan Casama di server Linux, server rumahan, atau Mac dengan Docker. Rilis host mandiri di GitHub berisi semua yang diperlukan instalasi: file compose, pengaturan Caddy, gateway, dan pencarian, `install.sh`, serta `images.env`, yang mengunci setiap image. Kamu tidak memerlukan akun GitHub atau login registry.

Server memerlukan lisensi sebelum bisa bekerja. Lisensi pribadi gratis. Lihat [Lisensi](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Persyaratan

| Apa        | Minimum                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| OS          | Linux dengan Docker Engine. macOS dengan Docker Desktop bisa dipakai untuk uji coba.                                      |
| Docker      | Docker Engine dengan Docker Compose v2 (`docker compose`). Penggunamu harus bisa menjalankan `docker`.           |
| Alat       | `bash`, `openssl`, `curl`, dan `tar`                                                                        |
| CPU dan RAM | 4 vCPU dan RAM 8 GB untuk beberapa komputer sekaligus. Siapkan sekitar 2 GB RAM per komputer yang berjalan.             |
| Disk        | 40 GB atau lebih. Image diunduh sekitar 2,5 GB dan memakan sekitar 10 GB setelah diekstrak; folder home dan snapshot memakan sisanya.                      |
| Domain      | Untuk server publik, nama DNS (misalnya `casama.example.com`) yang mengarah ke mesin itu.               |
| Internet    | HTTPS keluar untuk mengunduh image, dan untuk memperpanjang lisensi di `api.casama.ai`.                           |

Penginstal memberi peringatan kalau mesin punya memori kurang dari sekitar 8 GB, karena komputer mungkin tidak bisa berjalan dengan andal.

### Port

| Port            | Protokol  | Dipakai untuk                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP, dan pemeriksaan sertifikat Let's Encrypt                            |
| 443             | TCP       | HTTPS: API dan Supabase                                           |
| 3478            | UDP, TCP  | Relay TURN untuk tampilan langsung                                              |
| 8790            | TCP       | Pages, saat kamu melayaninya di port alih-alih di domain tersendiri      |
| 127.0.0.1:3001  | TCP       | Grafana (profil monitoring), hanya di antarmuka loopback          |

Untuk server publik, buka port 80, 443, dan 3478 (UDP dan TCP) di firewall-mu. Dengan `--local`, tidak ada yang perlu bisa dijangkau dari mesin lain. Dengan `--lan`, buka port HTTP (dan 3478 untuk tampilan langsung) hanya untuk jaringan lokalmu. Untuk memakai server `--local` dari ponselmu tanpa domain atau port terbuka, lihat [Pakai servermu di ponsel](/self-hosting/remote-access).

### Domain dan TLS

Dengan `--domain`, Caddy meminta sertifikat untuk nama itu saat pertama kali dijalankan. Sebelum menginstal, pastikan:

- record A (atau AAAA) domain mengarah ke server, dan
- port 80 dan 443 bisa dijangkau dari internet.

Kalau sudah ada proxy lain yang menangani TLS di depan mesin, lihat [Di belakang proxy lain](/self-hosting/configuration#behind-another-proxy).

## Instal dengan CLI

Instal [CLI `casama`](/develop/cli), lalu jalankan salah satu dari ini:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Perintah ini mengunduh rilis terbaru, memeriksanya, menulis `.env` dengan rahasia baru dan `images.env` dengan image yang dikunci, menarik image, menjalankan stack, dan menunggu sampai stack menjawab. Kamu tidak memerlukan salinan kode sumber apa pun.

### Jangkau dari jaringan lokalmu (`--lan`)

Server `--local` hanya menjawab di mesin tempatnya berjalan. Untuk memakainya dari perangkat lain di jaringan yang sama (ponsel, komputer lain), instal dengan `--lan`, atau jalankan lagi dengan `--lan` pada instalasi `--local` yang sudah ada:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Server lalu mendengarkan di setiap antarmuka jaringan, dan alamatnya menjadi `http://<LAN address>[:port]`, yang dicetak perintah setelah selesai. Masukkan alamat itu di aplikasi pada perangkat lain. Kunci dan datamu tetap seperti semula.

::: warning HTTP biasa
`--lan` melayani HTTP biasa di jaringan lokalmu: siapa pun di jaringan yang sama bisa menjangkau halaman masuk, dan lalu lintasnya tidak dienkripsi. Pakai di jaringan yang kamu percayai. Untuk selain itu, pakai domain (`--domain`) atau [akses jarak jauh](/self-hosting/remote-access).
:::

`--lan` adalah opsi CLI. Opsi ini tidak bisa digabungkan dengan `--domain`, dan menolak server yang sudah punya alamat https.

## Instal dengan install.sh

Rilis terbaru selalu tercantum di satu file: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. File ini menyebutkan versi, alamat bundel (`bundle_url`), dan SHA-256-nya (`bundle_sha256`).

1. Baca manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Unduh file di `bundle_url`, bernama `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Periksa bahwa perintah ini mencetak nilai yang sama dengan `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Ekstrak, masuk ke folder baru, lalu jalankan penginstal:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Simpan folder itu. `.env`-nya menyimpan kunci servermu, dan `images.env` mencatat versi yang kamu jalankan.

::: warning Cadangkan `.env`
`.env` berisi kunci server untuk enkripsi saat disimpan (`CONTENT_ENCRYPTION_KEY`, kecuali AWS KMS ditetapkan) dan id instance servermu. Data terenkripsi tidak bisa dibaca tanpa kunci itu.
:::

| Opsi | Fungsinya |
| --- | --- |
| `--domain <name>` | Server publik di `https://<name>` dengan HTTPS otomatis |
| `--local` | Hanya mesin ini, lewat HTTP biasa |
| `--http-port <n>` | Port host untuk HTTP (bawaan `80`) |
| `--license-key <key>` | Kunci lisensi untuk memulai. Tanpanya, server mulai dalam mode penyiapan |
| `--with-desktop` | Juga menarik image komputer desktop, yang diperlukan untuk tampilan langsung. Ukurannya lebih besar |
| `--monitoring` | Menambahkan Prometheus dan Grafana |
| `--search` | Menambahkan SearXNG, agar bot bisa mencari di web tanpa kunci pencarian |
| `--backups` | Menambahkan cadangan harian terenkripsi di luar lokasi. Lihat [Operasional](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS berakhir di tunnel atau proxy lain. Memerlukan `--domain` |
| `--turn-host <name>` | Nama atau IP yang dipakai untuk tampilan langsung, kalau berbeda dari `--domain` |
| `--admin-email <list>` | Email admin instance, dipisahkan koma |
| `--settings <file>` | Menggabungkan baris `KEY=VALUE` dari sebuah file ke `.env` |
| `--no-start` | Menulis `.env` dan menarik image tanpa menjalankannya |

`./install.sh --help` juga mencantumkannya. Menjalankannya lagi mempertahankan `.env`, jadi data, kunci, dan id instance-mu tetap.

### `--local` dibandingkan `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Alamat             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Tidak ada                                    | Otomatis (Let's Encrypt lewat Caddy)       |
| Siapa yang bisa menjangkaunya    | Mesin ini                            | Siapa pun yang bisa menjangkau domain itu               |
| Daftar izin pendaftaran   | Tersedia (hook berjalan lewat jaringan Docker) | Tersedia                             |
| Host TURN tampilan langsung | `localhost`                             | Domain tersebut                                    |

## Verifikasi image

Setiap image ditandatangani dengan [cosign](https://docs.sigstore.dev). `images.env` mengunci masing-masing berdasarkan digest, jadi stack menjalankan persis apa yang dicantumkan rilis.

## Masuk pertama kali dan pemilik instance

Akun pertama yang dibuat di server baru menjadi **pemilik instance**. Pemilik mendapat konsol admin di Pengaturan, tempat mereka bisa melihat kesehatan setiap layanan, mengelola ruang kerja, dan memeriksa pembaruan.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

Konsol admin terkunci setelah lima menit tanpa aktivitas, saat aplikasi masuk ke latar belakang, dan saat kamu meninggalkannya. **Kunci sekarang** langsung menguncinya. Buka kuncinya dengan kata sandi akunmu atau kode sekali pakai yang dikirim lewat email (kode lewat email memerlukan SMTP); akun dengan verifikasi dua langkah juga memasukkan kode authenticator-nya. Bagian aplikasi lainnya tetap masuk. Perubahan admin memintamu mengonfirmasi dengan masuk ulang, paling sering sekali setiap 45 detik.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Selain kata sandimu, ada tiga cara untuk membuka kunci konsol dan mengonfirmasi perubahan:

- **Screen lock** (kunci layar) di aplikasi iPhone, iPad, dan Android, serta di aplikasi Mac yang diunduh dari casama.ai atau Mac App Store. Setelah kamu membuka kunci dengan kunci sandi atau kata sandimu, aplikasi menawarkan untuk menyiapkannya (atau pakai **Admin → Security**). Perangkat membuat kunci di chip amannya yang hanya berfungsi setelah Face ID, Touch ID, sidik jari, atau kode sandi atau kata sandi perangkat; kunci ini menandatangani tantangan sekali pakai dari servermu, yang memeriksanya dengan bagian publik kunci itu. Kunci privat tidak pernah meninggalkan perangkat. Perangkat dicantumkan, dan bisa dihapus, di **Admin → Security**. Aplikasi Mac yang kamu bangun sendiri tanpa tanda tangan Apple tidak bisa menyimpan kunci seperti itu, jadi tidak menawarkan cara ini.
- **Verify with a passkey** (verifikasi dengan kunci sandi) di tempat aplikasi bisa memakai kunci sandimu (web, serta aplikasi iPhone dan Android di server yang kunci sandinya untuk `casama.ai`): satu permintaan Face ID, sidik jari, atau kode sandi perangkat.
- **PIN admin** 6 digit, ditetapkan di **Admin → Security**. PIN disimpan di servermu sebagai hash bergaram, tidak pernah di perangkat, dan hanya mengonfirmasi perangkat yang sudah masuk. PIN yang mudah ditebak (000000, 123456, 121212, dan sejenisnya) ditolak. Lima kali PIN salah berturut-turut akan mematikannya dan mengirim email kepadamu; tetapkan PIN baru setelahnya. Menetapkan, mengubah, atau menghapus PIN, atau menambahkan ponsel, memerlukan Face ID di ponsel yang sudah disiapkan, kunci sandi, atau kata sandimu, tidak pernah PIN.

Masing-masing cara ini dihitung sebagai kedua langkah, juga di akun yang memakai authenticator. Server mencatat pemeriksaan pada sesi yang sedang kamu pakai (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey`, dan `/v1/admin/checks/pin`), dan pemeriksaan itu dihitung seperti masuk ulang hanya untuk sesi tersebut. Kata sandimu adalah cadangannya, diikuti kode authenticator kalau akun memakai verifikasi dua langkah.

API secara terpisah mewajibkan masuk dalam lima menit terakhir untuk membaca data admin dan dalam satu menit terakhir untuk perubahan, serta kode dua langkah kalau akun memakai authenticator. Penyegaran token tidak memperpanjang jangka waktu ini, jadi konsol yang aktif pun sesekali memintamu memverifikasi lagi. Pemeriksaan satu menit yang sama berlaku untuk menyetujui tindakan bot admin, membuat kode pindai-untuk-masuk sebagai pemilik instance, dan mengubah permintaan galeri. Pemanggil API dan CLI harus mengautentikasi ulang saat menerima `admin_reauthentication_required` atau `admin_confirmation_required` (HTTP 403). Hook autentikasi khusus harus mempertahankan metode autentikasi `amr` yang ditandatangani beserta stempel waktunya dan klaim `aal`; bukti yang hilang ditolak, bahkan saat token itu sendiri baru saja diterbitkan. Ikhtisar khusus pemilik yang dipakai untuk menemukan konsol di Pengaturan tetap tersedia dengan sesi biasa; jumlah agregat instance di sana tetap terlihat tanpa membuka kunci.

1. Buka aplikasi Casama dan arahkan ke servermu (lihat bagian berikutnya).
2. Buat akun dengan email dan kata sandi.
3. Dapatkan lisensimu: lihat [Dapatkan lisensimu](#get-your-license).
4. Tambahkan kunci model (atau endpoint model lokal) dan buat bot pertamamu.

Server baru tidak mengirim email, jadi mulailah dengan kata sandi: tautan masuk lewat email memerlukan [SMTP](/self-hosting/configuration#email). Akun baru dikonfirmasi otomatis sampai kamu menyalakan konfirmasi email.

Untuk menyebutkan pemilik secara eksplisit, tetapkan `INSTANCE_ADMIN_EMAILS` ke daftar email yang dipisahkan koma di `.env` dalam folder instalasimu, lalu jalankan `casama selfhost up`.

## Dapatkan lisensimu

Selama belum punya lisensi, server baru berada dalam mode penyiapan: kamu bisa masuk, memeriksa statusnya, dan memasukkan lisensi. Belum ada hal lain yang berfungsi.

- **Pribadi:** buka aplikasi Casama yang terhubung ke servermu dan masuk dengan akun Casama-mu saat diminta untuk lisensi pribadi gratismu, atau jalankan `casama selfhost license personal` di server.
- **Bisnis atau uji coba:** masukkan kunci yang dikirimkan kepadamu.

Lihat [Lisensi](/self-hosting/licenses).

## Hubungkan aplikasi dan CLI

**Di aplikasi** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Di layar masuk, ketuk **Opsi lainnya**.
2. Ketuk chip **Server**, yang menunjukkan server saat ini.
3. Masukkan alamat servermu, misalnya `https://casama.example.com`, lalu ketuk **Hubungkan**.

Aplikasi mengingat alamatnya. Kalau tidak bisa menjangkau server, layar error juga menawarkan **Pakai server lain**.

**Dengan CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Kamu juga bisa memberikan alamat untuk satu perintah dengan opsi global `--api` (`casama --api https://casama.example.com login --email you@example.com`) atau menetapkan `CASAMA_API_URL`.

## Pengamanan untuk produksi

### Pakai gVisor untuk komputer

gVisor (`runsc`) memberi setiap komputer batas kernel sendiri. Instal di host Linux dan daftarkan ke Docker (lihat dokumentasi gVisor), lalu periksa bahwa Docker mencantumkannya:

```sh
docker info | grep -i runsc
```

Instalasi pertama otomatis memakainya. Pada instalasi yang sudah ada, tetapkan sendiri:

1. Di `.env` dalam folder instalasimu, tetapkan `SANDBOX_RUNTIME=runsc`.
2. Jalankan `casama selfhost up`.

Komputer baru dimulai di bawah gVisor. Komputer yang sedang berjalan tetap memakai runtime-nya sampai tidur dan bangun.

Tanpa gVisor, komputer memakai runtime bawaan Docker (runc) bersama kontrol lainnya: pengguna non-root, filesystem root yang hanya bisa dibaca, tanpa capability, `no-new-privileges`, jaringan per komputer, proxy egress, dan batas sumber daya.

### Jalankan komputer di host kedua

Untuk server publik, jauhkan kode yang tidak tepercaya dan socket Docker dari mesin yang menyimpan datamu. Jalankan supervisor, proxy egress, dan relay TURN di host kedua, lalu arahkan API dan worker ke sana lewat jaringan privat atau WireGuard. Lihat [Jalankan komputer di host terpisah](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Izinkan hanya koneksi masuk 80/tcp, 443/tcp, dan 3478 (UDP dan TCP). Izinkan 8790/tcp hanya kalau kamu melayani Pages di sebuah port.
- Biarkan Grafana di antarmuka loopback dan jangkau lewat tunnel SSH.
- Jangan pernah membuka supervisor (8788), port internal API (8787), atau Postgres ke internet.
- Port yang dipublikasikan Docker melewati sebagian firewall host (misalnya ufw). Periksa dari mesin lain bahwa hanya port di atas yang menjawab.

### Pemeriksaan lain

- Layani Pages dari domain tersendiri, agar halaman bot tidak pernah berbagi origin dengan Casama. Lihat [Pages](/self-hosting/configuration#core-and-urls).
- Nyalakan konfirmasi email dan siapkan [SMTP](/self-hosting/configuration#email).
- Batasi siapa yang bisa mendaftar dengan `DISABLE_SIGNUP` atau [daftar izin pendaftaran](/self-hosting/configuration#sign-ups-and-allowlists).
- Siapkan [cadangan terenkripsi](/self-hosting/operations#back-up-your-server) dan salin keluar dari mesin.
- Pertimbangkan [enkripsi saat disimpan](/self-hosting/configuration#encryption-keys) untuk konten ruang kerja.
- Tetapkan `COMPUTER_HOST_MEMORY_GB` pada angka yang sanggup ditampung mesin. Lihat [Kapasitas server](/self-hosting/operations#server-capacity).

## Belum ada di rilis ini

Helm chart untuk Kubernetes direncanakan untuk rilis mendatang. Saat ini, instalasi server memakai Docker Compose.

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Lisensi](/self-hosting/licenses)
- [Pembaruan dan rollback](/self-hosting/updates)
- [Konfigurasi](/self-hosting/configuration)
- [Operasional](/self-hosting/operations)
- [Pemecahan masalah](/self-hosting/troubleshooting)
