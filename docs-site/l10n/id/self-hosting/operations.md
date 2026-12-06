# Mengoperasikan servermu

Halaman ini membahas pekerjaan sehari-hari di server Casama yang sedang berjalan: pembaruan, cadangan, pemantauan, log, penerusan log audit, dan penskalaan. Perintahnya memakai [CLI Casama](/develop/cli), yang membungkus `docker compose` untuk instalasimu.

## Perintah sehari-hari

Jalankan dari folder instalasimu, atau berikan `--dir ~/casama` (atau tetapkan `CASAMA_SELFHOST_DIR`).

| Tugas          | Perintah                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Status        | `casama selfhost status`                                                      |
| Log          | `casama selfhost logs -f` (api dan worker), atau sebutkan layanannya: `logs migrate supervisor` |
| Mulai         | `casama selfhost up`                                                          |
| Hentikan          | `casama selfhost down` (data tetap disimpan)                                         |
| Perbarui        | `casama selfhost update`                                                      |
| Lisensi       | `casama selfhost license` (lihat [Lisensi](/self-hosting/licenses))            |
| Cadangkan       | `casama selfhost backup --out /backups`                                       |
| Pulihkan       | `casama selfhost restore /backups/<timestamp>`                                |
| Akses ponsel  | `casama selfhost remote status` (lihat [Pakai servermu di ponsel](/self-hosting/remote-access)) |

Sebagian besar setara dengan Compose biasa, kalau kamu lebih suka. Jalankan dari folder instalasimu:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` menghentikan stack tetapi membiarkan komputer bot yang sedang berjalan, karena supervisor membuatnya di luar Compose. Setelah `up` berikutnya, worker mengarsipkan dan menghentikan komputer yang diam selama 5 menit.

::: danger Jangan hapus volume
`docker compose down -v` menghapus database, arsip komputer, dan sertifikat. CLI tidak pernah memberikan `-v`.
:::

## Penggunaan vendor

Pemilik instance bisa membuka **Admin → Costs** untuk melihat pengeluaran server dalam periode apa pun, per layanan, per kunci milik server sendiri (ditampilkan dengan nama pengaturannya, tidak pernah nilainya), per aplikasi atau server MCP, per fitur, model, dan ruang kerja, lalu mengekspornya sebagai CSV. Angka ditandai sebagai terukur, terhitung, tetap, atau perkiraan; hari dalam UTC. Kalau penyedia melaporkan penggunaannya sendiri (OpenRouter melakukannya, per kunci), tab ini menampilkan angka itu di samping angka server.

Pemilik instance bisa membuka **Admin → Vendors** untuk melihat kuota penyedia, saldo prabayar, dan tanggal perpanjangan. Tetapkan kredit yang dibeli dan tanggal perpanjangan sesuai akunmu sendiri. Penggunaan terhitung dimulai saat pemantauan diinstal; panggilan sebelum itu tidak bisa dipulihkan.

Hasil **Unknown** berarti pemeriksaan gagal. Itu tidak berarti penyedia masih punya kredit. Penyedia tanpa kredensial pemantauan perlu disiapkan dulu sebelum bisa melaporkan saldo. Membeli kredit dan mengubah paket penyedia tetap dilakukan di halaman penagihan penyedia.

Pembaca penggunaan memakai kredensial pemantauan terpisah jika tersedia:

| Penyedia | Pengaturan |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | `DEEPSEEK_SEARCH_API_KEY` yang sudah ada |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Kredensial registrar yang sudah ada |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Simpan kredensial di penyimpanan rahasiamu. Token layanan MapTiler memberi akses penuh ke akun; pertimbangkan cakupan itu sebelum memberikannya. Pemantauan Google Maps harus menyaring metode tile yang ditagih; menghitung permintaan sesi atau viewport akan membuat penggunaan tile tampak lebih besar. Pembaca memakai metode tile yang sudah diverifikasi `maps_api.tas.TileService.GetTileMedia` secara bawaan.

Tetapkan `VENDOR_ALERT_EMAILS` ke penerima peringatan, dipisahkan koma. Tanpanya, peringatan memakai `INSTANCE_ADMIN_EMAILS`, atau akun pertama di instance kalau daftar itu kosong. Pengiriman email memakai pengirim transaksional dan cadangan yang dikonfigurasi. Hitungan mencakup panggilan yang dibuat lewat server ini; email ZeptoMail yang dikirim langsung oleh Supabase Auth tidak termasuk.

## Perbarui

```sh
casama selfhost update
```

Pembaruan membuat cadangan, menarik image rilis baru, menerapkan migrasi database, menjalankan versi baru, lalu memeriksa kesehatannya. Kalau pemeriksaan gagal, pembaruan kembali ke image yang kamu jalankan sebelumnya. Lihat [Pembaruan dan rollback](/self-hosting/updates).

**Yang dirasakan orang selama pembaruan.** Hampir tidak ada. Selama API dimulai ulang, Caddy menahan permintaan baru (hingga 30 detik) lalu meneruskannya setelah API menjawab, jadi aplikasi menunggu sebentar alih-alih menampilkan error; hanya unggahan lebih dari 4 MiB yang dikirim dalam detik-detik itu yang gagal. API yang sedang berhenti membiarkan permintaan yang sedang dijawabnya selesai (`API_DRAIN_SECONDS`) dan memberi tahu tampilan langsung, terminal, aplikasi desktop, dan panggilan suara bahwa API sedang dimulai ulang, jadi semuanya tersambung kembali dengan sendirinya. Worker menyelesaikan langkah yang sedang dikerjakan setiap bot (`WORKER_DRAIN_SECONDS`) dan worker baru melanjutkan setiap eksekusi dari sana. Eksekusi yang sedang menunggu seseorang saat kodenya berubah dilanjutkan oleh eksekusi baru di chat yang sama. Panggilan telepon lewat Twilio berakhir saat API dimulai ulang.

Catatan:

- Migrasi berjalan otomatis di layanan sekali jalan `migrate` setiap kali mulai, masing-masing sekali, sesuai urutan. Migrasi dicatat di `public.casama_migrations`.
- Komputer yang sedang berjalan tetap memakai image saat mulainya. Tidur mengarsipkan folder home komputer dan menghapus kontainernya, dan bangun membuat kontainer baru dari image terkini, jadi setiap komputer memakai image baru, beserta file, info masuk, dan pengaturannya, saat berikutnya tidur dan bangun atau dimulai ulang. Begitu juga cara alat-alat di dalamnya (agent-browser, Playwright, dan lainnya) tetap mutakhir: alat-alat itu dikunci di dalam image dan datang bersama rilis baru, tidak pernah lewat pembaruan di dalam komputer yang sedang berjalan. Komputer yang tidak pernah diam selama 5 menit tetap memakai image lama sampai dimulai ulang. Komputer warm pool dengan image lama diganti dalam satu menit.
- Eksekusi tetap bertahan saat dimulai ulang. Eksekusi yang menunggu persetujuan, kunci, atau pengambilalihan dilanjutkan setelah pembaruan, dan waktu menunggu tidak dihitung dalam batas 30 menit sebuah eksekusi. Eksekusi yang langkah tercatatnya tidak lagi cocok dengan kode baru berakhir dengan “Casama diperbarui saat ini sedang menunggu”. Tindakan yang sedang berjalan saat worker berhenti tidak diulang begitu saja: pencarian dan alat berisiko rendah dijalankan lagi, dan selebihnya memberi tahu bot bahwa Casama dimulai ulang selama tindakan itu berjalan, jadi bot memeriksa dulu. Eksekusi yang masih ditandai sedang bekerja dua menit setelah workflow-nya berakhir ditandai gagal.
- Dengan akses jarak jauh menyala, pembaruan tetap menjalankan `connector`: pembaruan membaca `CASAMA_REMOTE_ACCESS` dari `.env`.

### Image

Setiap rilis mengunci image-nya berdasarkan digest di `images.env`. Image ini publik, ditandatangani dengan cosign, dibangun untuk `linux/amd64` dan `linux/arm64`, dan tidak memerlukan login registry:

| Image | Apa itu |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API dan worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Supervisor sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migrasi database (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | Satu-satunya jalan komputer ke internet |
| `ghcr.io/casama-ai/turn` | Relay tampilan langsung |
| `ghcr.io/casama-ai/connector` | Connector Casama Link (akses jarak jauh) |
| `ghcr.io/casama-ai/backup` | Kontainer cadangan terjadwal |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Komputer bot |

Masing-masing diberi tag versi rilis (misalnya `2026.11.26-c20edba`) dan `latest`.

## Cadangkan servermu

```sh
casama selfhost backup --out /backups
```

Setiap kali dijalankan, pencadangan menulis folder bertanda waktu, misalnya `/backups/2026-11-11T09-30-00`, berisi:

| File              | Isi                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Seluruh database (format custom `pg_dump`)                    |
| `objects.tar.gz`  | Arsip komputer dan titik simpan dari volume `objects`     |
| `library.tar.gz`  | File yang disimpan Pustaka serta gambar, video, dan suara di chat, dari volume `library` (tidak disertakan kalau kosong) |
| `env`             | Salinan `.env`, dengan semua kuncinya                               |
| `vault-key`       | Kunci root Vault milik database. Rahasia tersimpan di dalam dump (kunci model, info masuk aplikasi) tidak bisa dibaca di mesin lain tanpanya |

`--out` secara bawaan adalah `casama-backups` di direktori saat ini. Dengan penyimpanan objek S3, arsip hanya mencakup volume lokal, jadi cadangkan bucket dengan alat dari penyedianya.

`library.tar.gz` adalah file yang sama dengan yang ditulis [cadangan di luar lokasi](#off-site-backups) terjadwal, jadi `casama selfhost restore` menerima keduanya. Cadangan yang dibuat sebelum file ini disertakan tetap dipulihkan seperti sebelumnya, tanpa file Pustaka.

### Enkripsi cadangan dan simpan dalam jumlah tertentu

Cadangan menyimpan setiap kunci servermu, jadi enkripsi sebelum keluar dari mesin. Casama memakai [age](https://age-encryption.org).

1. Instal age (`apt install age` atau `brew install age`).
2. Di mesin lain, buat pasangan kunci:

   ```sh
   age-keygen -o backup.key
   ```

   Perintah ini mencetak kunci publik (`age1...`). Jangan simpan `backup.key` di server.

3. Cadangkan dengan enkripsi dan retensi:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Opsi                 | Fungsinya                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Tujuan folder cadangan (bawaan `casama-backups`).                                               |
| `--encrypt`            | Mengenkripsi setiap file dengan age (`postgres.dump.age` dan seterusnya) dan menghapus versi teks biasa.             |
| `--recipient <key>`    | Kunci publik age (`age1...`) atau kunci publik SSH tujuan enkripsi. Ulangi untuk menambah.                    |
| `--keep <n>`           | Simpan hanya n cadangan terbaru di `--out`.                                                         |
| `--keep-days <n>`      | Hapus cadangan yang lebih lama dari n hari. Kalau dipakai bersama `--keep`, cadangan hanya dihapus kalau berada di luar keduanya.    |

`CASAMA_BACKUP_RECIPIENTS` (dipisahkan koma) bisa menggantikan `--recipient`. Retensi hanya menghapus folder bertanda waktu yang ditulis CLI sendiri.

### Jadwalkan cadangan

Jalankan pencadangan setiap hari dengan cron dan salin foldernya keluar dari mesin. Misalnya, di crontab pengguna yang bisa menjalankan Docker:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Lalu sinkronkan `/backups` ke penyimpanan lain dengan alat yang biasa kamu pakai.

### Cadangan di luar lokasi

Opsi penginstal `--backups` menjalankan kontainer `backup` yang melakukan ini setiap hari, tanpa cron. Kontainer ini membuat dump database, file Pustaka, dan secara opsional arsip komputer, mengenkripsi setiap file dengan age, lalu mengunggah foldernya ke bucket apa pun yang kompatibel dengan S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). `.env` dan kunci Vault (`vault-key`) hanya disertakan kalau `BACKUP_AGE_RECIPIENTS` ditetapkan, jadi tetapkanlah: tanpa kunci Vault, pemulihan di mesin lain kehilangan semua rahasia tersimpan. Kalau enkripsi gagal, folder dihapus dan tidak ada yang diunggah.

| Pengaturan | Fungsinya |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nama bucket. Kosong berarti cadangan hanya disimpan di volume lokal `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` untuk R2. Kosong untuk AWS. |
| `BACKUP_S3_REGION` | `auto` untuk R2. Region bucket untuk AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | Kunci bucket. |
| `BACKUP_S3_PREFIX` | Folder di dalam bucket (bawaan `casama`). |
| `BACKUP_TIME` | `HH:MM` dalam UTC (bawaan `03:30`). |
| `BACKUP_KEEP_DAYS` | Hapus cadangan yang lebih lama dari jumlah hari ini (bawaan `30`). |
| `BACKUP_AGE_RECIPIENTS` | Kunci publik age (`age1…`) atau kunci publik SSH, dipisahkan koma. |
| `BACKUP_OBJECTS` | `true` untuk menyertakan arsip komputer (bertahap di bucket, lihat di bawah). |
| `BACKUP_PING_URL` | Dipanggil setelah setiap keberhasilan. `/fail` ditambahkan setelah kegagalan. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Arsip komputer dicadangkan secara bertahap di bucket.** Arsip tidak pernah berubah setelah ditulis, jadi masing-masing diunggah sekali, dienkripsi sendiri-sendiri, ke `<prefix>/objects/`. Folder setiap malam berisi `objects-manifest.txt` sebagai gantinya, yaitu nama-nama arsip yang ada malam itu. Arsip yang dihapus di server dipindahkan ke `<prefix>/objects-deleted/<date>/` dan dihapus setelah `BACKUP_KEEP_DAYS`, jadi setiap malam yang disimpan tetap bisa disusun kembali. Tanpa bucket, setiap cadangan lokal menyimpan `objects.tar.gz` lengkap.

Untuk membacanya kembali, `fetch` mengunduh cadangan satu malam ke folder yang bisa diterima [Pulihkan](#restore). Dengan kunci age-mu, perintah ini mendekripsi setiap file dan mengemas arsip komputer ke `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Untuk memeriksa dump secara manual: `age -d -i backup.key -o postgres.dump postgres.dump.age`, lalu `pg_restore --list postgres.dump`.

### Pulihkan

`restore` mengganti data saat ini dengan cadangan.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Perintah ini menghentikan API dan worker, memasang kunci Vault dari cadangan dan memulai ulang database untuk memuatnya, memulihkan database dengan `pg_restore --clean` sebagai pengguna admin database (agar akun masuk dan rahasia tersimpan kembali bersama pemiliknya), mengekstrak arsip komputer ke volume `objects` dan file Pustaka (`library.tar.gz`, dari kedua jenis cadangan) ke volume `library`, lalu menjalankan stack lagi.

Kalau [kunci enkripsi](/self-hosting/configuration#encryption-keys) server berubah sejak pencadangan, kembalikan `CONTENT_ENCRYPTION_KEY` dari cadangan (atau simpan di `CONTENT_ENCRYPTION_KEY_PREVIOUS`), atau konten yang disegel tetap tidak bisa dibaca.

Cadangan yang dibuat sebelum `vault-key` ditambahkan tidak punya kunci. Cadangan itu bisa dipulihkan dengan baik di mesin asalnya; di mesin baru, rahasia tersimpan (kunci model, info masuk aplikasi) harus dimasukkan lagi.

`restore` tidak menyentuh `.env`. Untuk memulihkan ke mesin baru:

1. Instal rilis yang sama di mesin baru (lihat [Instal di server](/self-hosting/server)).
2. Salin file `env` dari cadangan ke `.env` (dekripsi dulu dengan `age -d -i backup.key -o .env env.age` kalau terenkripsi).
3. Jalankan `./install.sh` di folder instalasi. Penginstal mempertahankan `.env` itu, jadi stack baru memakai kunci yang sama. Lisensimu ikut pindah ke mesin baru: lihat [Pindah ke komputer baru](/self-hosting/licenses#moving-to-a-new-computer).
4. Jalankan `casama selfhost restore <backup-folder>`.

::: warning Uji pemulihanmu
Cadangan berisi database, arsip komputer, dan `.env`. Cadangan tidak menyertakan volume Docker lain (misalnya `db-config`, yang berisi konfigurasi database itu sendiri, atau sertifikat Caddy). Sesekali pulihkan ke mesin cadangan, lalu periksa bahwa kamu bisa masuk, bot menjawab dengan kunci model tersimpannya, dan komputer bangun dengan file-filenya.
:::

## Pemantauan

Profil `monitoring` menambahkan Prometheus, node-exporter, dan dasbor Grafana.

1. Nyalakan:

   ```sh
   ./install.sh --monitoring
   ```

   Atau tambahkan profilnya ke stack yang sedang berjalan:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana mendengarkan di `127.0.0.1:3001` di server. Dari komputermu, buka tunnel SSH:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Buka `http://localhost:3001` dan masuk sebagai `admin` dengan `GRAFANA_ADMIN_PASSWORD` dari `.env`. Dasbor **Casama overview** sudah disiapkan.

Prometheus menyimpan data 30 hari dan tidak dipublikasikan di host. Prometheus mengambil `/metrics` milik API di dalam stack dengan `METRICS_TOKEN`, dan node-exporter untuk metrik host.

### Metrik

API menyajikan metrik Prometheus di `/metrics` dengan bearer token (`METRICS_TOKEN`). Caddy tidak merutekan `/metrics`, jadi hanya bisa dijangkau di dalam stack. Nilainya dihitung dari Postgres setiap kali diambil.

| Metrik                                  | Yang diukur                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Eksekusi yang dibuat dalam 15 menit terakhir, per status          |
| `casama_run_failure_ratio_15m`          | Eksekusi gagal dari eksekusi yang selesai, 15 menit terakhir       |
| `casama_time_to_first_token_seconds`    | Dari mulai eksekusi hingga token model pertama, p50 dan p95, satu jam terakhir  |
| `casama_computer_start_seconds`         | Waktu mulai atau bangun komputer, p50 dan p95, satu jam terakhir     |
| `casama_computers`                      | Komputer per status                                      |
| `casama_cost_per_run_usd`               | Biaya rata-rata eksekusi yang selesai, satu jam terakhir               |
| `casama_queue_depth`                    | Workflow yang mengantre dan berjalan, per antrean                  |
| `casama_http_requests_total`            | Respons API per status                                 |
| `casama_http_request_seconds_sum`, `_count` | Total waktu respons API dan jumlah respons yang diukur         |

### Peringatan

Aturan peringatan dalam profil ini:

| Peringatan                          | Muncul saat                                                         | Tingkat keparahan |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Lebih dari 5% eksekusi gagal dalam 15 menit (minimal 20 selesai), selama 5 menit | page     |
| `CasamaSandboxMemoryHigh`      | Sebuah host memakai lebih dari 85% memori selama 10 menit                          | page     |
| `CasamaTimeToFirstTokenSlow`   | Waktu p95 hingga token pertama di atas 3 detik selama 15 menit          | warn     |
| `CasamaQueueBacklog`           | Lebih dari 200 eksekusi menunggu, selama 10 menit                     | warn     |
| `CasamaApiDown`                | Prometheus tidak bisa mengambil data dari API selama 2 menit                      | page     |
| `CasamaDiskFilling`            | Sebuah disk terisi lebih dari 85% selama 15 menit                             | page     |

Profil ini menyertakan Alertmanager. Tetapkan `ALERT_EMAIL` di `.env` dan peringatan dikirim ke sana lewat server SMTP yang sama dengan email masuk (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, dikirim dari `SMTP_ADMIN_EMAIL`). Tanpa `ALERT_EMAIL`, peringatan hanya muncul di Prometheus.

### Batas yang menjaga server tetap berjalan

- **Memori komputer bot:** penginstal menetapkan `COMPUTER_HOST_MEMORY_GB` ke memori mesin dikurangi 4 GB (minimal 2 GB), kalau belum ditetapkan. Kalau sudah melewatinya, komputer menunggu untuk mulai dengan `capacity_full` alih-alih membuat database kekurangan memori. Ubah angkanya di `.env`; komputer tanpa ukuran tercatat dihitung sebesar `COMPUTER_MEMORY_MB` (2.048 secara bawaan). Lihat [Kapasitas server](#server-capacity).
- **Log:** setiap kontainer Casama menyimpan paling banyak 5 file log berukuran 20 MB, dan setiap komputer bot 3 file berukuran 10 MB.
- **Kesehatan worker:** kontainer worker dianggap tidak sehat kalau detak per menitnya tidak berjalan selama 3 menit; `casama selfhost status` menunjukkannya.
- **Disk per komputer:** tidak dibatasi pada penyimpanan Docker biasa. Batas keras memerlukan kuota proyek XFS di host sandbox; `CasamaDiskFilling` memperingatkan sebelum disk penuh.

### Kapasitas server

Worker mengambil sampel host setiap 5 menit: memori bebas, beban, penggunaan disk, dan memori yang dipakai komputer bot yang sedang berjalan. Sampel disimpan selama 90 hari.

Di **Pengaturan → Konsol admin**, kartu **Kapasitas server** menunjukkan memori komputer dibandingkan dengan `COMPUTER_HOST_MEMORY_GB`, memori bebas, disk dan beban, puncak harian selama 30 hari, komputer yang ditolak saat mulai, dan berapa minggu lagi sampai penuh dengan tren saat ini. Tanpa anggaran, kartu ini menampilkan “Tetapkan COMPUTER_HOST_MEMORY_GB di server untuk mengukur komputer terhadap kapasitasnya.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Pemilik instance (`INSTANCE_ADMIN_EMAILS`, atau akun pertama) mendapat peringatan di kotak masuk aplikasi, lewat push dan email (Resend atau SMTP), masing-masing jenis paling banyak sekali sehari:

| Peringatan          | Kapan                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Peringatan dini  | Puncak harian komputer melebihi 60% anggaran pada 3 dari 7 hari terakhir |
| Penuh           | Komputer ditolak saat mulai karena anggaran penuh                 |
| Memori rendah     | Memori host bebas di bawah 1,5 GB selama 10 menit                             |
| Disk           | Disk terisi lebih dari 80%                                                |

Peringatan ini tidak memerlukan profil monitoring. Push untuk peringatan ini memerlukan `FCM_SERVICE_ACCOUNT` milik server sendiri; di server yang ditautkan dengan Casama Link tetapi tanpa itu, peringatan hanya sampai ke kotak masuk dan email.

### Konsol admin

Pemilik instance melihat ringkasan kesehatan di **Pengaturan → Konsol admin**: database, worker, supervisor sandbox, relay tampilan langsung, komputer pribadi, email, pelaporan error, lisensi, dan telemetri, masing-masing dengan status apakah sudah dikonfigurasi dan sehat, plus kartu [Kapasitas server](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

Kartu **Usage margin** ditujukan untuk server yang menagih kredit atas kuncinya sendiri (`BILLING_ENABLED`). Untuk 7, 30, atau 90 hari, kartu ini menunjukkan apa yang ditagihkan, apa yang ditagihkan penyedia ke server (termasuk biaya OpenRouter 5,5%), dan marginnya. Semuanya dirinci per jenis dan untuk 20 ruang kerja teratas. Waktu komputer dihitung dengan tarif penyedia dari `COMPUTER_RATES` (di host Docker milikmu sendiri, tetapkan sesuai biaya mesin itu bagimu; Admin → Pricing hanya mengubah apa yang ditagihkan ke ruang kerja). Pencarian web dengan penyedia milik server dan penggunaan yang dikembalikan untuk eksekusi gagal dihitung sebagai biaya meskipun tidak ada yang ditagihkan. Apa pun yang ditagihkan tanpa biaya tercatat (baris lama) dicantumkan terpisah dan tidak dimasukkan ke margin. Angka yang sama didapat dari `GET /v1/admin/margin?days=30`.

Dengan **Pengaturan > Tampilkan penggunaan di balasan** menyala, rincian balasan pemilik instance juga menunjukkan biaya server dan margin untuk balasan itu, juga di setiap baris. Tidak ada orang lain yang mendapat angka ini: API tidak menyertakannya, dan anggota tidak bisa membaca kolom biaya di tabel penggunaan.

### Model keputusan

Model keputusan tidak menulis; model ini menjawab pemeriksaan ya-atau-tidak singkat dalam waktu jauh di bawah satu detik, dan Casama bisa menanyakannya di samping aturannya sendiri (D-454). Setiap penggunaan **mati** sampai kamu menetapkannya, dan tidak ada yang berubah bagi siapa pun selama mati atau dalam mode shadow. Model ini memerlukan kunci OpenRouter bersama milik server (`CLOUD_MODEL_UPSTREAM_KEY`); tanpanya, tetap mati.

| Penggunaan | Fungsinya saat menyala |
|---|---|
| `scan_gate` | Mengakhiri pemindaian sapaan tanpa model saat email, kalender, dan item papan baru jelas tidak berisi apa pun yang layak diberitahukan (paling banyak 3 kali berturut-turut per bot) |
| `reply_check` | Mengirim balasan eksekusi singkat ke pemeriksaan “apakah balasan ini mengklaim lebih dari yang dilakukan” yang sudah ada saat tampaknya begitu; melewati proses memori saat jelas tidak ada yang perlu diingat; menghitung “itu salah” yang jelas sebagai koreksi untuk pembelajaran keahlian |
| `push_score` | Menahan saran biasa yang kemungkinan tidak diinginkan orang itu sekarang untuk ringkasan berikutnya. Saran mendesak tidak pernah ditahan |
| `tool_gate` | Mengubah tindakan keluar yang tidak sesuai dengan permintaan orang itu menjadi permintaan persetujuan. Ini hanya pernah menambahkan permintaan, dan tidak menyentuh Akses penuh |
| `long_run` | Memberi tahu eksekusi yang terus mengulang dirinya untuk menyerahkan apa yang sudah dimilikinya, lebih awal |
| `effort` | Membiarkan pesan chat sederhana berpikir dengan upaya rendah |
| `watcher_gate` | Tidak memulai eksekusi untuk perubahan pemantau yang jelas tidak memenuhi kondisinya |

Setiap penggunaan bisa `off`, `shadow` (model shadow ditanya dan jawabannya dicatat di samping apa yang benar-benar terjadi, tanpa ada tindakan berdasarkan jawaban itu), atau `on` (jawaban yakin dari model yang dipilih dijalankan). Tetapkan dengan `GET` dan `PUT /v1/admin/decisions` (hanya pemilik); `GET /v1/admin/decisions/results?days=14` menunjukkan, per model dan per ambang dari 0,05 hingga 0,95, berapa banyak yang akan ditindaklanjuti dan berapa banyak di antaranya yang salah. Log menyimpan jawaban sebagai angka, tidak pernah isinya, selama 90 hari.

Tambahkan dulu setiap model yang kamu pakai ke daftar izin di kunci OpenRouter-mu. Panggilan shadow dicatat tanpa biaya bagi ruang kerja; panggilan dari penggunaan yang menyala ditagih seperti panggilan latar belakang lainnya saat `BILLING_ENABLED` ditetapkan.

### Testimoni

Di **Pengaturan → Konsol admin → Testimoni**, pemilik instance menyimpan kutipan singkat dari orang sungguhan tentang layanan server, masing-masing beserta persetujuan orang itu, kata demi kata. Kutipan hanya tampil setelah berstatus **Tayang**, dan hanya di tempat yang kamu pilih: layar masuk dan layar paket di aplikasi (minimal dua kutipan tayang, atau tidak ada yang tampil), dan situs web mana pun yang kamu bangun dari `GET /v1/testimonials` publik (tanpa masuk, di-cache selama satu jam; mengembalikan kutipan, nama dan peran yang ditampilkan, bintang, asalnya, dan label, tidak pernah email, akun, atau catatan persetujuan).

- Kutipan tidak bisa tayang tanpa teks persetujuan, atau selama kata-katanya diawali `[PLACEHOLDER`.
- **Ditarik** menurunkan kutipan dan menyimpan catatan persetujuannya (salinan di aplikasi diperbarui dalam sehari); Hapus menghapusnya untuk selamanya. Kutipan yang ditarik hanya bisa kembali dengan persetujuan baru, dan tidak pernah selama akunnya sedang dihapus. Menghapus akun langsung menarik kutipan yang terkait dengannya.
- Siapa pun yang diberi sesuatu untuk kutipannya (bulan gratis, diskon yang terkait dengan ulasan) mendapat label, misalnya “Menerima diskon”.
- Aplikasi juga bisa bertanya kepada orang “Suka Casama? Ceritakan dalam satu kalimat.” setelah momen yang menyenangkan. Fitur ini mati sampai kamu menyalakan flag jarak jauh `testimonial_ask` di [Pengaturan aplikasi jarak jauh](#remote-app-settings). Apa yang dikirim orang masuk sebagai draf (satu per orang setiap 90 hari) dan tidak pernah tampil dengan sendirinya.

### Pengaturan aplikasi jarak jauh

Di Pengaturan → konsol admin → **Pengaturan aplikasi**, pemilik instance bisa mengubah setiap aplikasi yang terinstal tanpa rilis. Pengaturannya berupa JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: aplikasi yang lebih lama dari versi ini di suatu platform menampilkan **Saatnya memperbarui Casama** alih-alih aplikasinya, dengan tombol **Perbarui** ke `update_urls` untuk platform itu. Platform: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` menutupi setiap aplikasi dengan pesan itu sampai nilainya `null` lagi.
- `announcements`: hingga 10 banner. Masing-masing punya `id`, `title`, `body` opsional, `url`, `level` (`info` atau `warning`), rentang waktu, `platforms`, dan `min_version` / `max_version`. Banner yang ditutup tetap tertutup di perangkat itu.
- `flags`: sakelar nyala/mati yang dibaca aplikasi berdasarkan nama.
- `links` (D-372): mengganti tautan yang dibuka aplikasi, berdasarkan nama. Nilainya harus `https://`; nama yang tidak kamu sertakan tetap memakai tautan bawaan aplikasi. Nama: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, dan film perkenalan (D-459): `intro_video` (film 16:9), `intro_video_vertical` (potongan 9:16 untuk ponsel yang dipegang tegak; tanpanya ponsel memutar `intro_video`), serta `intro_video_youtube` / `intro_video_youtube_vertical` (**Tonton di YouTube** di pemutar). Tautan film yang berakhiran `.mp4`, `.m4v`, `.mov`, `.webm`, atau `.m3u8` diputar di pemutar milik aplikasi; tautan lain, seperti halaman YouTube, dibuka di browser. Flag `intro_video` yang ditetapkan ke `false` menyembunyikan baris film di chat baru.
- `prompts` (D-372): prompt siap pakai ekstensi Chrome, berdasarkan nama: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (menu klik kanan) dan `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (menulis di kotak teks). Hingga 40, masing-masing 1 sampai 1.000 karakter.
- `quick_reactions` (D-372): 1 sampai 8 emoji yang ditawarkan pertama saat bereaksi pada pesan.
- `crash_reporter` (D-417): satu pelapor crash yang dijalankan aplikasi, `sentry`, `crashlytics`, `posthog`, atau `none`, sebagai `default` dan per platform, misalnya `{ "default": "sentry", "android": "crashlytics" }`. Aplikasi memakainya saat diluncurkan berikutnya. Lihat [Pelapor crash mana yang berjalan](/self-hosting/configuration#which-crash-reporter-runs).

Server menambahkan `names` (nama tampilan untuk aplikasi panggilan alat dan penyedia DNS) ke apa yang dikirimnya; ini bukan sesuatu yang kamu tetapkan. Aplikasi lama mengabaikan setiap kolom yang tidak dikenalnya.

**Kata-kata email** (D-372), di samping Pengaturan aplikasi, mengubah kata-kata email sambutan (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) dan ringkasan galeri (`gallery_digest`): per jenis, `subject`, `preheader` opsional (`{count}` adalah jumlah item baru dalam ringkasan), `title`, `intro` (1 sampai 8 paragraf, setelah sapaan “Hi …,”), dan `button`. Lembar ini terbuka dengan kata-kata bawaan; kolom yang kamu hapus kembali ke kata-kata itu. Tautan, sapaan, daftar item ringkasan, serta email penagihan dan domain tetap seperti yang ditulis Casama.

Aplikasi membaca pengaturan tanpa masuk (`GET /v1/app-config`), setiap setengah jam dan setiap kali kembali ke depan, dan menyimpan salinan terakhir untuk saat offline.

### Endpoint kesehatan

| Endpoint    | Yang diperiksa                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Proses API menjawab. Selalu `200` selama berjalan.               |
| `/readyz`   | API bisa menjangkau database. Kalau tidak, `503` dengan `"degraded"`. |

Supervisor punya `/healthz` sendiri di port 8788, di dalam stack.

## Log

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` menampilkan 200 baris terakhir setiap layanan; `-f` mengikutinya. API, worker, supervisor, dan proxy egress menulis baris JSON, satu event per baris. Proxy egress mencatat setiap koneksi keluar yang dibuat komputer.

Untuk melihat komputer bot, yang berjalan di luar Compose:

```sh
docker ps --filter name=casama-c-
```

Atur tingkat detail API dan worker dengan `LOG_LEVEL` (lihat [Telemetri dan observabilitas](/self-hosting/configuration#telemetry-and-observability)). Untuk trace tingkat eksekusi, pakai Langfuse atau collector OpenTelemetry (lihat [Telemetri dan observabilitas](/self-hosting/configuration#telemetry-and-observability)).

## Penerusan log audit

Penerusan log audit mengalirkan log audit setiap ruang kerja ke sistemmu sendiri. Ini fitur bisnis: memerlukan kunci lisensi yang mencakup `audit_forwarding`. Tanpanya, endpoint menjawab `402`.

Pemilik dan admin ruang kerja mengelola forwarder lewat API di `/v1/orgs/{id}/audit-forwarders` (`GET` untuk melihat daftar, `POST` untuk menambah, `DELETE /{forwarder_id}` untuk menghapus). Setiap forwarder mengirim ke satu tujuan:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Wajib: rahasia penandatanganan                                     |
| `otlp`    | `url` (Casama mengirim ke `<url>/v1/logs`)                          | Opsional: JSON berisi header tambahan, misalnya token autentikasi       |
| `s3`      | `bucket`; opsional `endpoint`, `region` (bawaan `us-east-1`), `prefix` (bawaan `casama-audit`) | Wajib: `{"access_key_id":"...","secret_access_key":"..."}` |

Misalnya, webhook yang ditandatangani:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` adalah token akses admin yang sudah masuk (lihat [API](/develop/api)). Tambahkan `"from":"start"` untuk mengirim seluruh riwayat alih-alih mulai dari sekarang.

Cara pengirimannya:

- Worker menjalankan satu putaran setiap menit dan mengirim baris baru secara berurutan, dalam kelompok hingga 500.
- **Webhook:** JSON `{forwarder_id, events}` dengan header `X-Casama-Signature: t=<unix>,v1=<hex>`, yaitu HMAC-SHA256 dari `<t>.<body>` dengan rahasiamu.
- **OTLP:** setiap baris menjadi catatan log di bawah `service.name=casama`, cakupan `casama.audit`.
- **S3:** satu objek JSON Lines per kelompok di `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, gaya path, jadi AWS S3, R2, dan MinIO bisa dipakai.
- Pengiriman setidaknya sekali. Kelompok yang gagal tetap di tempatnya (`last_error` milik forwarder menjelaskan penyebabnya) dan dikirim lagi pada putaran berikutnya.

Rahasia disimpan di Supabase Vault.

## Penskalaan

**Konkurensi worker.** `RUN_CONCURRENCY` (bawaan `20`) adalah jumlah eksekusi yang diproses satu worker sekaligus. Naikkan di mesin yang lebih besar, lalu jalankan `casama selfhost up`. Worker membuka hingga `RUN_CONCURRENCY + 5` koneksi database. Pantau `casama_queue_depth` dan peringatan `CasamaQueueBacklog` untuk tahu kapan kamu perlu lebih banyak.

**Ukuran komputer.** `COMPUTER_MEMORY_MB` (bawaan `2048`) menetapkan memori setiap komputer baru. Setiap komputer juga mendapat 1 CPU, 512 proses, `/tmp` sebesar 1 GB, dan memori bersama 512 MB. Rencanakan memori host sekitar 2 GB per komputer yang berjalan, ditambah stack itu sendiri.

**Warm pool.** `WARM_POOL_SIZE` menjaga sejumlah komputer tanpa desktop tetap menyala dan belum ditugaskan, jadi komputer baru siap dalam hitungan detik alih-alih booting. Komputer baru dengan ukuran bawaan mengambil satu, dan pool terisi ulang setelah setiap pengambilan dan setiap menit. Komputer desktop dan berukuran khusus selalu mulai dari awal. Setiap anggota pool memakai memori selama menunggu. Ini hanya berfungsi dengan penyedia Docker.

**Komputer yang diam.** Worker menidurkan komputer setelah 5 menit tanpa aktivitas, jadi hanya komputer yang dipakai yang memakan memori dan CPU. Terminal yang terbuka, perintah yang berjalan, dan penonton langsung membuat komputer tetap bangun. Dengan penyedia Docker, komputer yang tidur menyimpan folder home-nya di disk selama 24 jam (`COMPUTER_WARM_HOURS`), jadi bisa bangun dalam beberapa detik; setelah itu, atau lebih cepat saat ruang disk kosong di bawah 25%, folder home-nya diarsipkan ke penyimpanan objek lalu dihapus. Kalau ruang kosong di bawah 10%, komputer yang tidur langsung diarsipkan. `COMPUTER_WARM_SLEEP=off` mengarsipkan setiap kali tidur, seperti sebelumnya.

### Jalankan komputer di host terpisah

Di server publik, jauhkan kode yang tidak tepercaya dan socket Docker dari mesin yang menyimpan datamu. Supervisor, proxy egress, dan relay TURN harus berjalan bersama di host komputer: supervisor memasang proxy dan relay ke jaringan setiap komputer berdasarkan nama kontainer.

1. Di host komputer, ekstrak rilis yang sama dan salin `.env` serta `images.env` dari host aplikasi.
2. Di file compose pada host komputer, publikasikan port supervisor hanya di antarmuka privat, misalnya di bawah `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Tarik dan jalankan hanya layanan-layanan itu:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Di kedua host, tetapkan `TURN_PUBLIC_HOST` ke nama yang mengarah ke host komputer, dan buka 3478 (UDP dan TCP) di sana.
5. Di host aplikasi, file compose menetapkan `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` di blok bersama `x-casama`. Ubah ke alamat privat host komputer (`http://10.0.0.2:8788`), lalu hentikan dan hapus layanan lokal `supervisor`, `egress`, dan `turn`.
6. Hubungkan kedua host lewat jaringan privat atau WireGuard. Supervisor memeriksa `SUPERVISOR_TOKEN` di setiap panggilan, tetapi tetap tidak boleh bisa dijangkau dari internet.

Dengan komputer di host lain, arsipnya disimpan di volume `objects` milik host itu. Cadangkan di sana, atau beralih ke [penyimpanan objek S3](/self-hosting/configuration#object-storage) agar kedua host melihat penyimpanan yang sama. Tambahkan node-exporter host komputer ke pengaturan Prometheus-mu untuk mendapat peringatan memorinya.

## Kubernetes

Helm chart direncanakan untuk rilis mendatang. Saat ini, server host mandiri berjalan di Docker Compose.

## Akun tidak aktif

**Admin → Ikhtisar → Akun tidak aktif** menetapkan setiap langkah aturan akun yang tidak dipakai ke **Mati**, **Laporkan**, atau **Nyala**. Semuanya **Mati** secara bawaan. **Laporkan** hanya menghitung apa yang akan terjadi. **Nyala** bertindak 14 hari setelah kamu menekan **Email semua orang tentang aturan ini**. Tugas ini berjalan setiap hari pukul 04.05 UTC. Pembersihan arsip komputer harian juga menghapus unggahan setengah jadi dan arsip yang tidak dirujuk; pembersihan ini menolak berjalan kalau akan menghapus lebih dari setengah penyimpanan. Lihat [Akun tidak aktif](/guide/privacy#inactive-accounts) untuk aturannya.

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Konfigurasi](/self-hosting/configuration)
- [Penyedia komputer](/self-hosting/computers)
- [Pemecahan masalah](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
