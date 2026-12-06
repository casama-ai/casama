# Penyedia komputer

Setiap bot bisa punya komputer Linux sendiri: shell, file, browser, dan, dengan image desktop, layar yang bisa kamu tonton secara langsung. Supervisor sandbox membuat komputer ini lewat sebuah **penyedia**. Penyedia bawaan menjalankannya sebagai kontainer Docker di servermu. Kamu juga bisa menjalankannya di E2B, Daytona, Novita, Kubernetes, Incus, Boat, atau Railway, di Casama Cloud lewat Casama Link, atau di mesin milik orang-orang lewat aplikasi pendamping desktop.

Halaman ini membahas penyiapan dan pengaturan setiap penyedia, image komputer, proxy egress, relay TURN untuk tampilan langsung, dan batas sumber daya. Untuk apa yang dilakukan komputer bagi bot, lihat [Komputer](/guide/computers).

## Bagaimana penyedia saling terhubung

API dan worker berkomunikasi dengan satu supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Supervisor menyimpan object store dan rahasia yang menurunkan token setiap komputer, jadi setiap penyedia berjalan di dalamnya:

- **Docker** berjalan di host Docker milik supervisor sendiri. Docker disiapkan saat menjadi penyedia bawaan.
- **Penyedia terhosting** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) dinyalakan lewat pengaturannya di supervisor. Masing-masing menjalankan image komputer Casama sendiri dengan `computerd` di dalamnya, jadi file, perintah, titik simpan, tidur dan bangun, serta tampilan langsung bekerja sama di mana saja.
- **Casama Cloud** (`casama-cloud`) disiapkan di API dan worker, bukan di supervisor. Lihat [Komputer Casama Link](#casama-link-computers).
- **Mesin milik orang-orang** (`local`) terhubung lewat aplikasi pendamping desktop. Ini menyala secara bawaan (`LOCAL_COMPUTERS`). Lihat [Pendamping](/guide/companion).

Setiap komputer mencatat penyedianya saat dibuat. `DEFAULT_PROVIDER` di supervisor menentukan ke mana komputer yang meminta penyedia bawaan (`docker`) ditempatkan, dan itulah yang dilakukan aplikasi. Komputer yang dibuat lewat API bisa menyebut penyedia lain di kolom `provider`-nya, selama penyedia itu dikonfigurasi di supervisor.

::: warning Pengaturan dipasang di supervisor
File compose bawaan hanya meneruskan pengaturan Docker ke layanan `supervisor`. Untuk memakai penyedia terhosting, tambahkan pengaturannya ke `services.supervisor.environment` di file compose dalam folder instalasimu (lihat [Pengaturan lanjutan](/self-hosting/configuration#advanced-settings)), lalu jalankan `casama selfhost up`.
:::

Untuk mengirim setiap komputer baru ke penyedia terhosting, tetapkan pengaturannya dan `DEFAULT_PROVIDER`, misalnya:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Dengan penyedia bawaan yang terhosting, supervisor sama sekali tidak menyiapkan Docker, jadi tidak perlu socket Docker. Supervisor menolak berjalan kalau `DEFAULT_PROVIDER` menyebut penyedia yang belum dikonfigurasi.

## Docker

Penyedia bawaan. Setiap komputer adalah kontainer bernama `casama-c-<id>` dengan volume sendiri untuk `/home/casama` dan jaringan Docker internal sendiri. Supervisor bergabung ke jaringan itu untuk menjangkau `computerd`, proxy egress bergabung untuk memberi komputer akses internet, dan relay TURN bergabung ke jaringan komputer desktop untuk tampilan langsung.

Setiap kontainer berjalan dengan:

- pengguna `1000:1000`, filesystem root yang hanya bisa dibaca, dan `/tmp` sebagai filesystem dalam memori sebesar 1 GB;
- semua capability Linux dicabut dan `no-new-privileges`;
- batas CPU, memori (swap dibatasi sebesar jumlah yang sama), dan 512 proses;
- `HTTP_PROXY` dan `HTTPS_PROXY` yang mengarah ke proxy egress dengan kredensial per komputer.

### gVisor di Linux

Dengan gVisor (`runsc`), setiap komputer mendapat kernel ruang pengguna di antara komputer itu dan host. Penginstal menetapkan `SANDBOX_RUNTIME=runsc` saat pertama kali dijalankan kalau `docker info` mencantumkan `runsc`. Untuk menambahkannya nanti, instal gVisor, daftarkan ke Docker, tetapkan `SANDBOX_RUNTIME=runsc` di `.env`, lalu jalankan `casama selfhost up`. Komputer memakainya saat berikutnya dinyalakan.

### Pengaturan Docker

| Nama                      | Bawaan Compose                         | Fungsinya                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Ditetapkan oleh penginstal                    | Runtime Docker untuk komputer (`runsc` untuk gVisor). Kosong: bawaan Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` dari `images.env` | Image untuk komputer tanpa desktop.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` dari `images.env`  | Image untuk komputer desktop.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Memori untuk setiap komputer baru.                                                |
| `COMPUTER_CPUS`           | `1` (tidak diteruskan oleh Compose)             | CPU untuk setiap komputer baru.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPU yang boleh dipakai komputer selama mesin sedang longgar; saat mesin sibuk, jatah setiap komputer tetap mengikuti ukurannya. Dengan nilai 2, browser menyala sekitar tiga kali lebih cepat di gVisor. |
| `WARM_POOL_SIZE`          | `0`                                     | Komputer tanpa desktop yang sudah dinyalakan dan disiagakan. Lihat [Penskalaan](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Socket Docker yang dipakai supervisor.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nama kontainer proxy egress.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | API kontrol proxy egress.                                              |
| `EGRESS_CONTROL_TOKEN`    | Dibuat otomatis                               | Token untuk API kontrol.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nama kontainer relay TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Nama kontainer supervisor sendiri, agar bisa bergabung ke jaringan komputer.       |
| `COMPUTER_TOKEN_SECRET`   | Dibuat otomatis                               | Menurunkan token setiap komputer. Jangan ubah di server yang sedang berjalan.         |

Compose memberi nama kontainer proxy egress, relay TURN, dan supervisor dengan awalan, `CASAMA_CONTAINER_PREFIX` (bawaan `casama-selfhost`), dan kontainer, jaringan, serta volume komputer bot juga memakainya (`NAME_PREFIX` di supervisor). Untuk menjalankan dua stack Casama di satu host Docker, beri stack kedua awalan dan port sendiri di `.env`-nya.

## E2B

Menjalankan komputer sebagai sandbox E2B dari template yang dibangun dari image Casama.

1. Bangun template E2B dari image tanpa desktop (dan image desktop untuk tampilan langsung), dengan `computerd` sebagai perintah awal. Beri nama `casama-computer-headless` dan `casama-computer-desktop`, atau tetapkan namanya di bawah.
2. Tambahkan pengaturannya ke supervisor dan jalankan `casama selfhost up`.

| Nama                    | Bawaan                     | Fungsinya                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (kosong)                     | Menyalakan penyedia.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Alamat API E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template untuk komputer tanpa desktop. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template untuk komputer desktop.  |

## Daytona

Menjalankan komputer dari snapshot Daytona yang dibangun dari image Casama.

| Nama                         | Bawaan                         | Fungsinya                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (kosong)                         | Menyalakan penyedia.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Alamat API Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (kosong)                         | Organisasi Daytona-mu.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot untuk komputer tanpa desktop. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot untuk komputer desktop.  |

## Novita

Novita Agent Sandbox kompatibel dengan E2B: bangun template dari image seperti untuk E2B.

| Nama                       | Bawaan                            | Fungsinya                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (kosong)                            | Menyalakan penyedia.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Alamat API Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template untuk komputer tanpa desktop. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template untuk komputer desktop.  |

## Penyedia berbasis image

Kubernetes, Incus, Boat, dan Railway menjalankan image komputer langsung dari registry. Keempatnya memakai dua pengaturan yang sama:

| Nama                    | Bawaan                                          | Fungsinya                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Image untuk komputer tanpa desktop.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Image untuk komputer desktop.    |

Kalau kamu membangun image sendiri, push image itu ke registry yang bisa diakses penyedia ini, lalu tetapkan keduanya.

### Kubernetes

Satu pod per komputer, dibuat dalam sebuah namespace lewat API Kubernetes. Di dalam cluster, supervisor memakai service account-nya dan menjangkau pod lewat IP; di luar cluster, supervisor memakai proxy pod milik API server.

| Nama                     | Bawaan                         | Fungsinya                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (kosong)                         | Menyalakan penyedia: namespace untuk pod komputer.             |
| `K8S_API_URL`            | API server di dalam cluster       | Alamat API server, saat supervisor berjalan di luar cluster.   |
| `K8S_TOKEN`              | Token service account milik pod | Bearer token untuk API server.                                    |
| `K8S_CA_FILE`            | CA service account milik pod    | File sertifikat CA untuk API server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (kosong)                         | Image pull secret untuk pod komputer.                                |
| `K8S_RUNTIME_CLASS`      | (kosong)                         | Runtime class untuk pod komputer, misalnya gVisor atau Kata.        |

Supervisor memerlukan izin `create`, `get`, `list`, dan `delete` pada pod, serta akses ke `pods/proxy`, di namespace itu.

### Incus

Satu kontainer per komputer, ditarik dari registry OCI dan dijangkau lewat alamat IPv4 instance-nya.

| Nama                      | Bawaan             | Fungsinya                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (kosong)             | Menyalakan penyedia: alamat API Incus, misalnya `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (kosong)             | Bearer token. Atau pakai sertifikat klien:                          |
| `INCUS_CLIENT_CERT_FILE`  | (kosong)             | File sertifikat klien.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (kosong)             | File kunci klien.                                                    |
| `INCUS_CA_FILE`           | (kosong)             | Sertifikat CA untuk server Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry asal image. Bagian `ghcr.io/` dari nama image dibuang. |
| `INCUS_PROJECT`           | (kosong)             | Proyek Incus.                                                       |

### Boat

Satu VM per komputer. Boat tidak menjalankan image OCI, jadi VM menjalankan image komputer dengan Docker.

| Nama                        | Bawaan                         | Fungsinya                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (kosong)                         | Menyalakan penyedia untuk supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Alamat API Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (kosong)                         | Jenis sandbox Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (kosong)                         | Client ID aplikasi OAuth Boat di sisi server (mengaktifkan “Masuk dengan Boat” sekali klik). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (kosong)                         | Client secret aplikasi OAuth Boat di sisi server (disimpan di server API/worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Pengganti redirect URI opsional yang didaftarkan di aplikasi OAuth Boat-mu.             |

Untuk mengaktifkan **Masuk dengan Boat** di Pengaturan → Komputer → Penyedia sandbox, buat aplikasi OAuth di Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` atau di dasbor Boat di bawah **OAuth apps**), lalu tetapkan `BOAT_OAUTH_CLIENT_ID` dan `BOAT_OAUTH_CLIENT_SECRET` di server API dan worker. Casama hanya meminta cakupan minimum yang diperlukannya (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) dan memperbarui token akses secara otomatis.

### Railway

Satu layanan Railway per komputer, dalam satu proyek dan environment, dengan satu domain Railway per port.

| Nama                             | Bawaan                         | Fungsinya                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (kosong)                         | Token API Railway. Bersama dua pengaturan berikutnya, menyalakan penyedia untuk supervisor.  |
| `RAILWAY_PROJECT_ID`             | (kosong)                         | Proyek untuk layanan komputer.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (kosong)                         | Environment untuk layanan komputer.                                               |
| `RAILWAY_TOKEN_KIND`             | (akun)                       | `project` kalau `RAILWAY_TOKEN` adalah token proyek.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (kosong)                         | Client ID aplikasi OAuth Railway di sisi server (mengaktifkan “Masuk dengan Railway”).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (kosong)                         | Client secret aplikasi OAuth Railway di sisi server (disimpan di server API/worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Pengganti redirect URI opsional yang didaftarkan di aplikasi OAuth Railway-mu.             |

Untuk **Masuk dengan Railway** sekali klik, buat aplikasi Web OAuth di pengaturan ruang kerja Railway → **Developer → New OAuth App** dengan redirect URI `https://<your-api>/oauth/railway/callback`, lalu tetapkan `RAILWAY_OAUTH_CLIENT_ID` dan `RAILWAY_OAUTH_CLIENT_SECRET`. Casama otomatis menemukan proyek yang dipilih dan environment `production`-nya.

### DigitalOcean

| Nama                                | Bawaan                             | Fungsinya                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (kosong)                             | Client ID aplikasi OAuth DigitalOcean di sisi server (mengaktifkan “Masuk dengan DigitalOcean”). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (kosong)                             | Client secret aplikasi OAuth DigitalOcean di sisi server (disimpan di server API/worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Pengganti redirect URI opsional yang didaftarkan di aplikasi OAuth DigitalOcean-mu.         |

### Yang berubah di penyedia terhosting

- **Akses internet.** Komputer terhosting memakai jaringan milik penyedia, jadi pemblokiran rentang privat oleh proxy egress tidak berlaku.
- **Tampilan langsung** memerlukan relay TURN yang bisa dijangkau dari internet. Supervisor memberi komputer terhosting `TURN_PUBLIC_HOST` dan `TURN_PORT`.
- **Batas sumber daya.** `COMPUTER_MEMORY_MB` dan `COMPUTER_CPUS` hanya berlaku untuk Docker. Penyedia terhosting hanya menetapkan CPU dan memori untuk komputer yang punya ukuran sendiri; selain itu, bawaan penyedia yang berlaku.
- **Warm pool** hanya untuk Docker.
- Arsip saat tidur tetap dikirim ke object store milik supervisor.

## Komputer Casama Link

Dengan `CASAMA_CLOUD_URL` dan `CASAMA_CLOUD_KEY` ditetapkan di API dan worker, komputer yang dibuat dengan penyedia `casama-cloud` berjalan di Casama Cloud, dan waktunya ditagihkan ke ruang kerja Casama Cloud yang membuat kunci itu. Kunci perlu cakupan `computers`; kunci yang dibuat dengan menautkan untuk akses jarak jauh tidak punya cakupan ini. Tampilan langsung dan terminal tidak tersedia untuk komputer ini. Lihat [Komputer cloud dan kredit](/self-hosting/casama-link-cloud) dan [Konfigurasi](/self-hosting/configuration#casama-link).

## Image

Casama punya dua image komputer, keduanya dibangun dari `infra/images/computer/`:

| Image                       | Isi                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, alat shell, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf, dan Tesseract |
| `computer-desktop`          | Image tanpa desktop ditambah server X, window manager, alat aksesibilitas, editor teks, dan streamer WebRTC Neko untuk tampilan langsung |

Rilis mengunci kedua image di `images.env`, dan keduanya dibangun dari sumber publik. Dapatkan image desktop dengan opsi penginstal `--with-desktop`.

Untuk membangun image sendiri dari repositori publik:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Keduanya bisa dibangun di x86-64 dan ARM64. `computerd` mendengarkan di port 7070; image tanpa desktop menjalankannya dengan `CMD ["computerd"]`, dan image desktop dengan `desktop-start`. Tetapkan `COMPUTER_IMAGE_HEADLESS` dan `COMPUTER_IMAGE_DESKTOP` untuk memakainya.

Pembaruan membawa image baru. Komputer memakai image baru saat berikutnya tidur dan bangun. Untuk penyedia terhosting, bangun ulang juga template, snapshot, atau image registry-mu.

## Proxy egress

Layanan `egress` adalah satu-satunya jalur dari komputer Docker ke internet. Layanan ini adalah forward proxy HTTP (permintaan biasa dan `CONNECT`):

- Setiap komputer mengautentikasi dengan kredensialnya sendiri, jadi proxy tahu komputer mana yang membuat setiap koneksi.
- Proxy me-resolve nama host sendiri dan menolak kalau ada alamat yang privat, loopback, link-local (metadata cloud), CGNAT, multicast, atau dicadangkan, termasuk IPv6 yang dipetakan dari IPv4. Lalu proxy terhubung ke alamat yang sudah diperiksanya, sehingga DNS rebinding tidak berhasil.
- Lalu lintas non-HTTP, seperti SSH, tidak punya jalur keluar.
- `EGRESS_BLOCKED_CIDRS` di layanan `egress` menambahkan rentang lain untuk diblokir.
- `EGRESS_ABUSE=on` juga menolak port email keluar dan lalu lintas penambangan kripto, lalu melaporkannya. Pengaturan ini mati secara bawaan di server host mandiri.

Komputer tidak bisa menjangkau LAN-mu lewat proxy. `OUTBOUND_ALLOW_CIDRS` membuat API dan worker bisa menjangkau layanan LAN, tetapi tidak berlaku untuk komputer.

## TURN untuk tampilan langsung

Tampilan langsung mengalirkan layar komputer desktop lewat WebRTC melalui layanan `turn` (coturn). Penonton selalu memakai relay; media mengalir penonton ↔ relay ↔ komputer, jadi komputer tidak pernah bisa dijangkau dari luar. Relay menolak setiap alamat peer kecuali miliknya sendiri, jadi relay tidak bisa dipakai untuk menjangkau host lain.

1. Dapatkan image desktop (`./install.sh --with-desktop`).
2. Buka port 3478, UDP dan TCP, di server. Compose memublikasikan keduanya.
3. Pastikan `TURN_PUBLIC_HOST` adalah nama yang bisa di-resolve penonton ke server. Penginstal menetapkannya ke domainmu, atau `localhost` untuk `--local`.

Streamer mulai saat penonton pertama datang dan berhenti 60 detik setelah penonton terakhir pergi (`STREAM_IDLE_STOP_MS` di supervisor). Kredensial berumur pendek dan diturunkan dari `TURN_SECRET`. Relay bawaan tidak melayani TLS (`turns:` di 5349), jadi penonton di jaringan yang memblokir UDP dan port 3478 tidak bisa terhubung.

Dengan akses jarak jauh Casama Link menyala, penonton yang tidak berada di komputer server itu sendiri tidak bisa menjangkau relay ini. Mereka mendapat kredensial untuk relay Casama Cloud, dan kontainer `turn` meneruskan satu port tambahan (3479, tidak dipublikasikan) ke sana, jadi komputer bot bisa menjangkaunya tanpa jalur keluar lain. Lihat [Tampilan langsung dari luar komputer](/self-hosting/remote-access#live-view-away-from-the-computer).

## Batas sumber daya

| Batas              | Bawaan Docker                    | Ditetapkan dengan                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Memori             | 2048 MB (swap dibatasi sama)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (tambahkan ke Compose)          |
| CPU saat longgar    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Proses          | 512                               | Tetap                                        |
| `/tmp`             | 1 GB dalam memori                    | Tetap                                        |
| Memori bersama      | 512 MB                            | Tetap                                        |
| Diam sebelum tidur  | 5 menit                         | Tetap                                        |

Folder home disimpan di volume Docker per komputer, tanpa batas ukuran sendiri; pantau penggunaan disk di host. Komputer tim punya satu layar, jadi admin ruang kerja menetapkan berapa banyak bot yang bisa memakai alat desktop sekaligus dari menu komputer tim (**Pengguna desktop sekaligus**).

## Terkait

- [Komputer](/guide/computers)
- [Komputer cloud dan kredit](/self-hosting/casama-link-cloud)
- [Pendamping](/guide/companion)
- [Konfigurasi](/self-hosting/configuration)
- [Operasional](/self-hosting/operations)
- [Pemecahan masalah](/self-hosting/troubleshooting)
