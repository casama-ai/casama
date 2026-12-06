# Ruang kerja dan tim

Ruang kerja menyimpan bot-botmu, komputer mereka, memori, koneksi, rahasia, tagihan, dan orang-orang yang bekerja denganmu. Pakai ruang kerja terpisah untuk memisahkan hal-hal, misalnya kerja dan rumah, atau satu per tim. Tidak ada yang dibagikan antar-ruang kerja.

## Membuat dan berpindah ruang kerja

Ruang kerja pertamamu dibuatkan saat kamu pertama kali masuk, dinamai sesuai namamu (misalnya "Ana's space"). Kalau nanti kamu mengubah namamu di **Pengaturan → Tentang kamu**, ruang kerja yang masih memakai nama pemberian Casama akan diganti namanya agar cocok. Nama yang kamu pilih sendiri tidak pernah diubah.

Pengalih ruang kerja ada di bagian atas bilah samping di layar besar, di rail pada layar sedang, dan di header pada ponsel. Titik di sana berarti ada ruang kerja lain dengan persetujuan tertunda atau notifikasi yang belum dibaca.

Untuk membuatnya:

1. Buka pengalih ruang kerja.
2. Ketuk **Ruang kerja baru**.
3. Masukkan **Nama ruang kerja**, pilih **Ikon** dan **Warna**, lalu konfirmasi.

Kamu menjadi pemilik ruang kerja itu. Untuk berpindah, buka pengalih lalu pilih ruang kerja. Aplikasi mengingat pilihanmu di setiap perangkat.

Dari CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Untuk mengganti nama ruang kerja atau mengubah tampilannya, pemilik atau admin membuka **Pengaturan → Pengaturan ruang kerja**.

## Peran

Setiap anggota punya satu peran: **Pemilik**, **Admin**, atau **Anggota**. Setiap peran bisa melakukan semua yang bisa dilakukan peran di bawahnya.

| Peran | Yang bisa dilakukan |
| --- | --- |
| **Anggota** | Membuat bot dan mengelola bot yang mereka buat; memakai bot tim; menjawab persetujuan untuk bot yang bisa mereka pakai; melihat penggunaan dan paket; mengelola jam tenang, masuk dua langkah, dan data mereka sendiri |
| **Admin** | Mengundang orang (lewat tautan, kode, atau email) sebagai anggota atau admin; menyetujui permintaan bergabung; membuka ruang kerja untuk domain email mereka; mengganti nama ruang kerja dan mengubah tampilannya; mengelola semua bot tim; menambahkan aturan tindakan ruang kerja; mengatur masa simpan riwayat eksekusi; mewajibkan masuk dua langkah; mengelola pengaturan ruang kerja seperti bot yang saling berbicara, panggilan telepon, tempat rahasia dan memori disimpan, koneksi aplikasi AI, dan file ruang kerja; membeli paket dan kredit serta membuat kunci Casama Link di Casama Cloud |
| **Pemilik** | Semua yang di atas, ditambah menyalakan enkripsi dan menyiapkan pembayaran |

Di server [host mandiri](/self-hosting/), lisensi pribadi memiliki satu anggota. Mengundang orang kedua, dan berbagi ruang kerja, memerlukan [lisensi bisnis](/self-hosting/licenses).

Ruang kerja selalu punya setidaknya satu pemilik. Hanya pemilik yang bisa menjadikan orang lain pemilik, dan belum ada layar untuk itu (lihat [Batasan](#limits)). Bot privat hanya terlihat oleh orang yang membuatnya dan orang-orang yang diajak berbagi. Lihat [Berbagi](/guide/sharing).

## Mengundang orang

Pemilik dan admin mengundang orang dari **Pengaturan → Orang**. Pengalih ruang kerja punya pintasan, **Undang orang**. Anggota juga bisa membuka **Orang**, untuk melihat siapa saja yang ada di ruang kerja.

### Tautan undangan

Setiap ruang kerja punya satu tautan undangan tetap. Siapa pun yang membukanya bisa bergabung sebagai anggota.

1. Buka **Pengaturan → Orang**.
2. Di bawah **Tautan undangan**, ketuk **Salin tautan** atau **Bagikan**. Untuk mengundang orang yang ada di ruangan, atau untuk berpindah dari komputer ke ponselmu, ketuk **Kode QR** dan biarkan mereka memindainya.

Tautannya tetap sama, jadi kamu bisa menyalinnya lagi kapan pun perlu. Untuk menghentikannya, ketuk **Reset tautan**. Tautan lama langsung berhenti berfungsi dan kamu mendapat tautan baru; orang yang sudah bergabung tetap ada.

Nyalakan **Tanya saya sebelum orang bergabung** agar tautan aman dipasang di tempat yang semi-publik. Orang yang memakainya lalu meminta bergabung, dan permintaan mereka menunggu di bawah **Menunggu bergabung**, tempat pemilik atau admin mengetuk **Setujui** atau **Tolak**. Admin mendapat notifikasi untuk setiap permintaan.

### Kode undangan

Untuk dibacakan saat panggilan atau diketik di perangkat lain, ketuk **Dapatkan kode**. Kamu mendapat kode pendek seperti `7F3Q-9XWD`. Kode ini berlaku 48 jam dan tidak rewel soal cara mengetiknya: huruf kecil, spasi, atau huruf O sebagai pengganti nol, semuanya bisa. Kode tidak memakai huruf yang mirip satu sama lain.

### Lewat email

1. Di bawah **Undang lewat email**, tempel satu alamat atau lebih, dipisahkan koma atau baris baru.
2. Nyalakan **Undang sebagai Admin** kalau mereka sebaiknya menjadi admin.
3. Ketuk **Kirim undangan** (atau **Kirim 3 undangan**).

Apa yang terjadi berikutnya bergantung pada apakah server bisa mengirim email:

- **Dengan email yang sudah disiapkan**, setiap orang mendapat email berisi tautan. Tautan itu berlaku 7 hari, hanya untuk alamat tujuannya.
- **Tanpa email**, aplikasi mencantumkan setiap orang dengan tautannya. Salin lalu kirimkan sendiri kepada mereka.

Undangan yang belum diterima tercantum di bawah **Undangan belum diterima**. Buka menu di sebelahnya untuk **Kirim ulang** (tautan baru, berlaku 7 hari lagi) atau **Batalkan undangan**.

Dari CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Bergabung lewat domain email

Kalau kamu masuk dengan email kerja yang terverifikasi, nyalakan **Anyone with a verified @example.com email can join** di bawah **Bergabung lewat domain email**. Orang dengan alamat terverifikasi di domain itu lalu melihat ruang kerja tanpa undangan: orang baru ditawari ruang kerja itu sebelum ruang kerja pertama mereka dibuat, dan orang lain menemukannya di bawah **Ruang kerja yang dapat kamu ikuti** di pengalih ruang kerja. Admin mendapat notifikasi saat seseorang bergabung dengan cara ini.

Kamu hanya bisa membuka ruang kerja untuk domainmu sendiri, dan tidak pernah untuk domain bersama seperti gmail.com atau outlook.com.

### Tautan kustom

Di bawah **Tautan kustom**, buat tautan dengan **Peran** sendiri (**Anggota** atau **Admin**), **Kedaluwarsa** (1, 7, atau 30 hari, atau **Tidak pernah**), dan **Pemakaian** (1, 5, 25, atau **Tanpa batas**). Salin atau bagikan segera: demi keamanan, tautan kustom tidak ditampilkan lagi. Daftarnya menampilkan setiap tautan dan kode dengan peran, pemakaian, dan apakah sudah **Dicabut**; ketuk **Cabut** untuk menghentikannya.

### Bergabung

Buka tautannya. Casama menampilkan ruang kerjanya dulu: namanya, siapa yang mengundangmu, berapa anggotanya, dan peran yang akan kamu dapat. Ketuk **Gabung** (atau **Minta bergabung** kalau admin menyetujui orang baru). Setelah bergabung, kamu tiba di halaman sambutan berisi bot-bot ruang kerja itu.

- **Belum masuk:** ketuk **Masuk untuk bergabung**. Casama mengingat undangannya dan menampilkannya lagi setelah kamu masuk, bahkan kalau aplikasi dimulai ulang.
- **Mendapat kode atau tautan di pesan:** buka pengalih ruang kerja, ketuk **Bergabung dengan tautan atau kode**, lalu tempel atau ketik. Di ponsel kamu juga bisa memindai kode QR. Di Android dan desktop, tautan yang kamu salin terisi sendiri.
- **Tautannya untuk server lain:** aplikasi menawarkan untuk beralih ke server itu.

Orang yang membuat undangan mendapat notifikasi saat kamu bergabung.

**Membuka tautan di aplikasi.** Saat aplikasi terpasang, tautan undangan langsung membukanya setelah server memublikasikan file tautan aplikasi (lihat [Konfigurasi](/self-hosting/configuration)). Kalau tidak, tautan membuka halaman di browser dengan **Buka di Casama**. Di server host mandiri tanpa aplikasi web, halaman itu berasal dari API.

## Mewajibkan masuk dua langkah untuk admin

Pemilik dan admin bisa mewajibkan masuk dua langkah untuk semua orang yang punya wewenang admin di ruang kerja.

1. Siapkan masuk dua langkah untuk dirimu sendiri dulu. Lihat [Privasi dan keamanan](/guide/privacy#two-step-sign-in).
2. Buka **Pengaturan → Masuk dua langkah**.
3. Di bawah **Ruang kerja**, nyalakan **Wajibkan masuk dua langkah untuk pemilik dan admin**.

Kamu hanya bisa menyalakannya dari sesi tempat kamu masuk dengan kodemu, jadi kamu tidak bisa mengunci dirimu sendiri di luar. Setelah aktif:

- Pemilik dan admin yang tidak masuk dengan kode hanya mendapat akses anggota. Pengaturan memberi tahu mereka untuk menyiapkan masuk dua langkah atau masuk lagi dengan kode mereka.
- Anggota tidak terpengaruh.

## Mewajibkan kunci aplikasi

Pemilik dan admin bisa mewajibkan [kunci aplikasi](/guide/privacy#app-lock) di setiap perangkat yang membuka Casama dengan ruang kerja itu.

1. Nyalakan dulu kunci aplikasi di perangkatmu sendiri.
2. Buka **Pengaturan → Kunci aplikasi**.
3. Di bawah **Ruang kerja**, nyalakan **Wajibkan kunci aplikasi**.

Setelah aktif, anggota yang perangkatnya belum memakai kunci akan melihat **Nyalakan kunci aplikasi** sebelum apa pun, dan tidak bisa mematikan kunci selama berada di ruang kerja itu. Anggota di web memerlukan kunci sandi, jadi server tanpa kunci sandi tidak bisa dipakai dari browser selama kewajiban ini aktif.

Kewajiban ini diperiksa oleh aplikasi. Kewajiban ini menjaga perangkat milik anggota tetap terkunci; ini tidak bisa menghentikan orang yang memakai API atau aplikasi versi lama.

## Single sign-on perusahaan (SAML)

Single sign-on SAML adalah fitur bisnis. Fitur ini memerlukan lisensi yang mencakupnya (lisensi bisnis tahunan; untuk host mandiri, kuncinya dimasukkan di `CASAMA_LICENSE_KEY` atau di aplikasi) dan, saat host mandiri, `SUPABASE_SERVICE_ROLE_KEY` dengan SAML diaktifkan di layanan autentikasi. Tanpa kunci yang valid, endpoint perusahaan menjawab `402 license_required`; bagian lain Casama tetap berfungsi seperti biasa.

Pemilik dan admin menyiapkannya lewat API:

1. Dapatkan record verifikasi untuk setiap domain email: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Tambahkan record TXT yang dikembalikan (`casama-verification=...`) ke DNS domain itu.
3. Daftarkan penyedia identitasmu dengan URL metadata-nya (atau XML) dan domain-domainmu:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Orang masuk dengan mengetuk **Lanjutkan dengan SSO** di layar masuk dan memasukkan email kerja mereka. Casama mengarahkan mereka ke penyedia identitasmu.

`GET /v1/orgs/{id}/sso` menampilkan penyiapannya dan `DELETE` menghapusnya. Satu domain hanya bisa menjadi bagian dari SSO satu ruang kerja.

Dengan lisensi yang sama, pemilik dan admin juga bisa mengunduh log audit ruang kerja sebagai CSV atau JSON (`GET /v1/orgs/{id}/audit-log/export`, dengan `from`, `to`, dan `format=json` opsional; secara bawaan 90 hari terakhir).

## Konsol admin

Di server host mandiri, pemilik instans punya konsol admin untuk seluruh server. Pemilik instans adalah siapa pun yang tercantum di `INSTANCE_ADMIN_EMAILS`, atau orang pertama yang mendaftar kalau variabel itu tidak diatur.

Buka **Pengaturan → Admin console**. Konsol mengunci dirinya sendiri setelah diam sebentar (terlihat di chip hitung mundur) dan dibuka dengan satu metode setiap kali — kunci layar perangkatmu (termasuk Face ID, sidik jari, atau Touch ID / kata sandi Mac pada build Mac yang ditandatangani), kunci sandi, PIN, kata sandi, atau kode email.

Bagian-bagiannya dikelompokkan di bawah **Money**, **People**, dan **System** (daftar samping dengan lencana perhatian di layar lebar, atau beranda ringkasan di ponsel; tekan **Cmd+K** / **Ctrl+K** untuk langsung lompat ke suatu bagian):

| Grup | Bagian dan yang bisa kamu lakukan |
| --- | --- |
| **Overview** | Total seperti bot, **Komputer berjalan**, dan **Komputer pribadi online**; hal yang perlu perhatian; kontrol akun tidak aktif; kapasitas server; versi Casama dan pemberitahuan pembaruan |
| **Growth** | Pendaftaran dan orang aktif per hari, eksekusi bot per jenis beserta kegagalannya, langkah pertama orang baru (membuat bot, mengirim pesan, mendapat hasil yang berguna, kembali lagi), grup orang yang kembali per minggu, pelanggan berbayar dan pendapatan bulanan dengan harga daftar, alasan eksekusi gagal, dan kecepatan balasan, selama 7, 30, atau 90 hari. Akun yang ditandai **Count as team** di **Users** (dan pemilik server) tidak dihitung |
| **Money** | **Pricing** (nama paket, harga, batas, produk toko, paket kredit, dan bawaan paywall), **Costs** (pengeluaran per layanan, kunci, aplikasi, model, dan ruang kerja dengan ekspor CSV), **Vendors** (saldo penyedia, kuota, dan tanggal perpanjangan), **Resets** ([isi ulang tersimpan](/guide/saved-resets)), **Free plans** (paket gratis dan kode hadiah), dan **Domains** (pesanan dan perpanjangan domain) |
| **People** | **Users** (akun, ruang kerja, waktu masuk terakhir, status tidak aktif, **Keep** dan **Count as team**), **Workspaces** (anggota, bot, **Edit kuota**, **Tangguhkan** / **Cabut penangguhan**), **Waitlist** (antrean dan undangan), **Support** (tiket terbuka), **Reports** (laporan konten), dan **Abuse** (aktivitas mencurigakan) |
| **System** | **Services** (status layanan opsional, **App settings** untuk versi minimum, pemeliharaan, pengumuman, feature flag, dan tautan, **Email words** untuk teks sambutan dan ringkasan email, serta batas panggilan) |

Pemberitahuan pembaruan hanya muncul saat server mengatur `UPDATE_CHECK_URL`; kalau tidak, server tidak pernah memeriksa pembaruan.

### Bot admin

Pemilik instans bisa membiarkan salah satu botnya sendiri membantu menjalankan server dari obrolan: mencari akun dan daftar tunggu, mengizinkan orang masuk, memblokir dan membuka blokir akun, menangguhkan atau mencabut penangguhan ruang kerja, mengelola [isi ulang tersimpan](./saved-resets.md), dan memberikan paket gratis. Bot hanya mengusulkan; **setiap perubahan menunggu persetujuan pemilik di aplikasi**, apa pun otonomi bot, Akses penuh, atau aturan tindakannya.

Fitur ini hanya berfungsi kalau semua hal ini benar:

- `INSTANCE_ADMIN_EMAILS` diatur (cadangan "orang pertama yang mendaftar" tidak dihitung) dan email pemilik sudah dikonfirmasi;
- pemilik menyalakannya untuk bot itu (`PUT /v1/admin/admin-bot` dengan `{"enabled": true, "bot_id": "..."}`, atau `scripts/admin-bot.sh on BOT_ID`);
- semua orang di ruang kerja bot itu adalah pemilik instans;
- itu adalah obrolan empat mata pemilik sendiri dengan bot di aplikasi Casama: bukan rutinitas, sapaan, obrolan grup, panggilan, atau aplikasi obrolan seperti Telegram atau Slack.

Persetujuan admin tidak bisa dijawab dari jam tangan, widget, notifikasi, aplikasi obrolan, atau klien MCP, dan tidak bisa "selalu diizinkan". Setiap tindakan memeriksa persetujuannya lagi saat dijalankan, paling banyak 25 orang per tindakan dan 60 tindakan per jam. Setiap tindakan tercatat di log audit sebagai `admin_bot.<action>`.

Blokir menghentikan proses masuk, mengakhiri sesi orang itu, dan menangguhkan ruang kerja yang hanya dimilikinya sendiri. Ruang kerja yang dimilikinya bersama orang lain tetap berjalan untuk semua orang lain. Membuka blokir mencabut blokir dan penangguhan itu.

Untuk isi ulang tersimpan, tanpa bertanya bot bisa menunjukkan apakah fitur itu aktif dan setiap kampanye beserta angkanya, isi ulang dan riwayat satu ruang kerja, log-nya, serta pratinjau siapa yang akan dijangkau pembagian dan berapa biayanya. Setiap perubahan menampilkan kartu persetujuan dulu: menyalakan atau mematikan isi ulang tersimpan dan batasnya, membuat kampanye (selalu dengan anggaran total), mengedit, menjadwalkan, menjeda, melanjutkan, membatalkan, atau menghapus kampanye, memberi satu ruang kerja isi ulang, dan menarik kembali atau mengurungkan isi ulang. Semuanya mengikuti aturan yang sama dengan Admin → Resets, dan log isi ulang tersimpan mencantumkan pemilik yang menyetujuinya.

Untuk paket gratis (Casama Cloud), tanpa bertanya bot bisa menampilkan sakelarnya, paket gratis yang sedang berjalan, dan kode hadiah. Memberikan paket, memperpanjangnya, mengakhirinya, membuat kode hadiah, serta menonaktifkan atau mengaktifkan kembali kode hadiah masing-masing menampilkan kartu persetujuan dulu. Kode hadiah baru muncul sekali saja, di hasil di dalam obrolan pemilik sendiri.

## Membatasi siapa yang bisa mendaftar

Di server host mandiri, kamu bisa menutup pendaftaran atau hanya mengizinkan orang tertentu:

- `DISABLE_SIGNUP=true` membuat server hanya bisa dimasuki lewat undangan setelah akun-akun pertama ada.
- `SIGNUP_ALLOWED_EMAILS` hanya mengizinkan email atau domain yang tercantum (misalnya `ana@example.com,@example.com`). Ini berlaku untuk semua metode masuk, termasuk Google. Ini memerlukan hook pendaftaran yang sudah disiapkan; tanpanya, pendaftaran ditolak alih-alih terbuka untuk semua orang.

Lihat [Konfigurasi](/self-hosting/configuration).

## Batasan

- **Orang** mencantumkan anggota, tetapi mengubah peran seseorang, mengeluarkan anggota, atau keluar dari ruang kerja belum tersedia di aplikasi maupun CLI.
- Bergabung lewat domain email memerlukan alamat email terverifikasi, dan hanya menerima anggota.
- Undangan yang salah dibatasi 10 percobaan dalam 10 menit per orang (atau per alamat, saat belum masuk).
- Di Casama Cloud, slot paket membatasi berapa banyak orang yang bisa ada di satu ruang kerja. Paket Gratis dan Plus punya satu slot, yaitu pemiliknya; Pro dan Max bisa membeli lebih banyak. Lihat [Penggunaan, anggaran, dan paket](/guide/usage#plans).
- Di Casama Cloud, satu orang bisa memiliki hingga lima ruang kerja.
- Masuk dengan SSO tidak menambahkan siapa pun ke ruang kerja. Undang orang seperti biasa.
- Penyiapan SSO dan ekspor log audit belum punya layar di aplikasi; gunakan API.

## Terkait

- [Privasi dan keamanan](/guide/privacy)
- [Berbagi](/guide/sharing)
- [Penggunaan, anggaran, dan paket](/guide/usage)
- [Konfigurasi host mandiri](/self-hosting/configuration)
- [API](/develop/api)
