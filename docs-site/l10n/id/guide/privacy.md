# Privasi dan keamanan

Chat, memori, dan filemu adalah milikmu. Halaman ini membahas cara mengekspor datamu, menghapus akunmu, mengatur berapa lama riwayat eksekusi disimpan, mengenkripsi konten ruang kerja, dan melindungi proses masukmu. Halaman ini juga menjelaskan apa yang tidak pernah dikirim Casama ke model atau ke mana pun.

<ReelEmbed id="g7" />

## Kartu live

Kartu cuaca, harga, kurs, dan kartu live lainnya hanya meminta layanan data publik untuk apa yang dicari (tempat yang dibulatkan hingga sekitar satu kilometer, kode saham, mata uang, kata; untuk tarif penerbangan, tempat, tanggal, dan jumlah penumpang; untuk paket, nomor pelacakannya), tidak pernah nama, akun, atau chat-mu. Pantauan harga menyimpan perjalanan dan harga terakhir di server Casama sampai berakhir, dan pemeriksaannya hanya mengirim perjalanannya. Jika kartu tarif menyebutkan bahwa tautannya adalah tautan afiliasi, **Pesan** membuka tautan jaringan afiliasi lebih dulu, jadi jaringan itu melihat ketukannya sebelum situs pemesanan terbuka. **Compare on Aviasales** bekerja dengan cara yang sama: tombol itu membuka tautan jaringan afiliasi dengan perjalanannya (tempat, tanggal, penumpang, dan kelas kabin), lalu Aviasales. Kota asalmu untuk kartu (**Pengaturan > Kartu**) adalah kota, bukan alamat. Lihat [Kartu live](/guide/live-cards).

## Laporkan atau blokir

Jika balasan bot berbahaya, tekan lama (atau klik kanan di komputer) lalu pilih **Laporkan balasan**. Kamu juga bisa melaporkan bot yang dibagikan dengan timmu dari profilnya, item galeri dari halamannya, dan seseorang dari **Pengaturan > Orang**. Laporan dikirim ke orang-orang yang menjalankan server, yang meninjau setiap laporan dan bisa menurunkan konten atau menangguhkan ruang kerja.

Ketuk seseorang di **Pengaturan > Orang** untuk **memblokir** mereka. Orang yang diblokir tidak bisa mengundangmu ke ruang kerja, dan melaporkan seseorang juga akan memblokirnya. Lihat dan batalkan blokir di **Pengaturan > Privasi > Orang yang diblokir**.

## Ekspor datamu

1. Buka **Pengaturan**, lalu di bawah **Masuk & keamanan**, ketuk **Privasi**.
2. Di bawah **Datamu**, ketuk **Ekspor data saya**.
3. Simpan atau bagikan file ZIP-nya. Aplikasi menampilkan **Export ready** beserta ukurannya.

Dari CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

Ekspor dibuat dengan izinmu sendiri, jadi isinya persis apa yang bisa kamu lihat. Isinya `account.json`, `workspaces.json`, dan satu folder per ruang kerja dengan file JSON untuk bot, percakapan, pesan, lampiran, eksekusi beserta peristiwanya, persetujuan, memori, keahlian, rutinitas, tiket, komputer, checkpoint, koneksi, penggunaan, catatan tagihan, anggota, dan log audit.

Ekspor tidak pernah berisi nilai secret, kunci model, hash token, token push perangkat, vektor memori, atau audio suara. Secret dan kunci hanya muncul berdasarkan namanya.

Ekspor tidak menyertakan apa yang dibuat bot di [Pustaka](/guide/library), seperti halaman, gambar, dan file yang disimpan. Buka atau unduh dari Pustaka. Untuk menyimpan satu chat, ekspor chat itu sendiri sebagai Markdown atau JSON (`GET /v1/conversations/{id}/export`).

## Hapus akunmu

1. Buka **Pengaturan → Privasi**.
2. Di bawah **Zona bahaya**, ketuk **Hapus akun saya**.
3. Ketik email-mu untuk mengonfirmasi.

Kamu langsung keluar di semua perangkat, perangkatmu berhenti menerima notifikasi push, dan aplikasi menampilkan tanggal datamu akan dihapus. Dari CLI:

```sh
casama account delete --confirm ana@example.com
```

### Yang dihapus

| Apa | Kapan |
| --- | --- |
| Sesimu, perangkat push, dan data perangkat bersama | Langsung |
| Perpanjangan paket yang kamu bayar di web | Langsung (lihat [Paket berbayar](#paid-plans)) |
| Ruang kerja yang pemiliknya hanya kamu, beserta bot, chat, dan komputernya (termasuk snapshot komputer) | Setelah masa tenggang |
| Akunmu | Setelah masa tenggang |
| Keanggotaanmu di ruang kerja yang punya pemilik lain | Setelah masa tenggang; ruang kerja dan datanya tetap ada |

Masa tenggang diatur oleh server dengan `ACCOUNT_DELETION_GRACE_DAYS` (0 sampai 30 hari, bawaan 7). Layar konfirmasi menampilkan tanggal pastinya.

::: warning
Ruang kerja yang pemiliknya hanya kamu akan dihapus bersama akunmu, meskipun dipakai orang lain. Belum ada layar untuk menjadikan orang lain pemilik, jadi minta bantuan dulu jika ruang kerja itu harus tetap ada.
:::

### Paket berbayar

- **Paket yang dibeli di web dibatalkan untukmu.** Ini mencakup ruang kerja yang pemiliknya hanya kamu dan paket lain yang ditagihkan ke alamat email-mu. Paket tidak akan diperpanjang, dan uji coba gratis tidak akan berubah menjadi tagihan. Pembayaran yang sudah dilakukan tidak dikembalikan. Pembayaran yang masih gagal atau ditahan langsung dibatalkan.
- **Paket yang dibeli di App Store atau Google Play tetap ditagih sampai kamu membatalkannya di sana.** Hanya kamu yang bisa membatalkannya. Saat menghapus akun, kamu diberi tahu paket mana yang masih diperpanjang, beserta tautannya, dan email konfirmasi mengulanginya: [Langganan App Store](https://apps.apple.com/account/subscriptions) atau [Langganan Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Daftar ini mencakup ruang kerja yang pemiliknya hanya kamu, jadi jika kamu membeli paket untuk ruang kerja bersama, periksa juga store-mu.

Kamu mendapat email yang mengonfirmasi penghapusan, beserta tanggal datamu akan dihapus.

## Gambar

Foto profil dan gambar bot dipotong di perangkatmu. Server menghapus metadatanya (kamera, tempat foto diambil) sebelum menyimpannya, dan menyajikannya hanya melalui alamat yang berubah setiap ada gambar baru dan hanya diberikan kepada orang yang bisa melihat profil atau bot tersebut. Bot menyimpan lima gambar terakhirnya dan salinan yang belum dipotong dari dua gambar terbarunya (untuk **Potong ulang**); semuanya dihapus bersama bot. Lihat [Beri botmu gambar](/guide/bots#give-your-bot-a-picture).

## Akun tidak aktif

Ruang kerja yang tidak dipakai siapa pun selama 30 hari akan beristirahat: rutinitas, pemantau, sinkronisasi terjadwal, dan eksekusi yang dipicu email dijeda, dan tidak ada yang dihapus. Ruang kerja aktif lagi saat seorang anggota membuka Casama, seseorang mengirim pesan ke bot di aplikasi chat yang terhubung, atau kunci API ruang kerja dipakai. Rutinitas berlanjut dari jadwal berikutnya, tanpa eksekusi susulan. Email ke alamat bot dihitung sebagai pemakaian jika berasal dari pengirim yang diizinkan bot dan domain pengirim mengonfirmasinya, pemeriksaan yang sama yang menentukan apakah bot menjawab. Email dari alamat akunmu sendiri dihitung sebagai kamu memakai Casama. Email dari orang asing, atau email yang tidak terkonfirmasi, tidak pernah dihitung; selama ruang kerja beristirahat, email itu disimpan tetapi tidak memulai apa pun.

Dua langkah berikutnya menghapus data. Setelah 6 bulan tidak dipakai, file tersimpan di komputer ruang kerja dihapus (komputernya sendiri tetap ada dan mulai dari awal). Setelah 12 bulan orang itu tidak memakai Casama (24 bulan jika pernah membayar), akunnya dihapus melalui penghapusan akun biasa, diikuti masa tenggang 7 hari di mana masuk akan membatalkannya.

Di server host mandiri, semuanya **Off** secara bawaan. Pemilik instance mengatur setiap langkah ke **Off**, **Report**, atau **On** di **Admin → Overview → Inactive accounts**. **Report** hanya menghitung apa yang akan terjadi, dan kartunya menampilkan angkanya. **Admin → Users** menampilkan status setiap akun dan punya tombol **Keep**. Langkah yang diatur ke **On** baru bertindak 14 hari setelah pemilik menekan **Email everyone about the rule**. Tugas ini berjalan setiap hari pukul 04.05 UTC.

Ruang kerja berbayar, pemberian paket gratis yang masih aktif, kredit yang dibeli dan belum kedaluwarsa, akun yang memegang domain yang dibeli lewat Casama, admin instance, akun yang ditandai **Keep**, pembuat item galeri, dan ruang kerja dengan laporan konten yang masih terbuka tidak pernah disentuh.

## Penyimpanan riwayat eksekusi

Setiap eksekusi menyimpan linimasa peristiwa: panggilan alat, output, dan galat. Pemilik dan admin ruang kerja memilih berapa lama menyimpannya.

1. Buka **Pengaturan → Privasi**.
2. Di bawah **Ruang kerja**, atur **Simpan riwayat eksekusi selama**: 30, 90, 180, 365, atau 730 hari.

Bawaannya 180 hari. Peristiwa eksekusi yang lebih lama dihapus otomatis setiap hari. Lewat API kamu bisa mengatur nilai berapa pun dari 7 sampai 3650 hari (`run_event_retention_days`).

Email ke [alamat email](/guide/bot-email) bot disimpan seperti konten chat: diamankan dengan cara yang sama, dihapus bersama ruang kerja, dan tidak pernah dipakai untuk analitik. Email dari orang asing kedaluwarsa setelah 30 hari. Melepaskan alamat akan menghapus email-nya setelah 30 hari, dan menghapus bot, ruang kerja, atau akun akan menghapusnya bersama data lainnya.

## Enkripsi konten ruang kerja

Pemilik ruang kerja bisa mengenkripsi konten sebelum disimpan di database, dengan kunci milik ruang kerja.

1. Buka **Pengaturan → Pengaturan ruang kerja**.
2. Di bawah **Enkripsi konten**, ketuk **Aktifkan** lalu konfirmasi.

Statusnya menampilkan **Menyalakan: mengenkripsi data yang sudah tersimpan** selama konten yang ada dienkripsi di latar belakang, lalu **Aktif, dengan kunci server** atau **Aktif, dengan AWS KMS**. Mematikannya akan mendekripsi semuanya dengan cara yang sama, lalu menghapus kuncinya setelah tidak ada lagi yang memakainya.

Yang dienkripsi: pesan, detail peristiwa eksekusi, memori, ringkasan percakapan, tiket beserta komentarnya, halaman (beserta versinya), dan teks pengetahuan.

Yang berubah saat aktif:

- Pencarian kata persis tidak lagi mencocokkan teks di dalam konten terenkripsi. Judul dan nama tetap cocok, dan pencarian memori serta pengetahuan tetap bekerja berdasarkan makna.
- Jika ruang kerja dihapus, kuncinya dimusnahkan dan kontennya tidak bisa dipulihkan.
- Kamu tidak perlu menyimpan atau menyalin kunci apa pun. Casama membuat kunci ruang kerja dan membungkusnya dengan kunci server.

Untuk merotasi, ketuk **Putar kunci**. Ini membungkus ulang kunci ruang kerja dengan kunci server saat ini; konten tetap bisa dibaca dan tidak ada yang dienkripsi ulang.

Jika kamu menduga salinan database bocor, rotasi saja tidak cukup: siapa pun yang punya salinan itu dan kunci server lama masih bisa membukanya. Sebagai gantinya, pemilik bisa mengganti kunci ruang kerja lewat API (`POST /v1/orgs/{id}/encryption/replace-key`). Konten baru langsung memakai kunci baru, dan konten yang ada dipindahkan ke kunci itu di latar belakang; semuanya tetap bisa dibaca selama proses berlangsung. Ini juga mengganti kunci Tentang kamu milik anggota ruang kerja. Di server host mandiri, pemilik instance bisa mengganti semua kunci di server sekaligus. Belum ada tombol untuk ini di aplikasi.

::: tip Host mandiri
Enkripsi memerlukan `CONTENT_ENCRYPTION_KEY` (32 byte, base64) atau kunci AWS KMS di server. `install.sh` membuat kunci untuk instalasi baru dan mengisinya di instalasi lama saat dijalankan berikutnya. Tanpa kunci, pengaturan ini bertuliskan **Tidak tersedia: server ini belum memiliki kunci enkripsi**. Lihat [Konfigurasi](/self-hosting/configuration).
:::

## Masuk dua langkah

Masuk dua langkah meminta kode 6 digit dari aplikasi autentikator setiap kali kamu masuk.

1. Buka **Pengaturan → Masuk dua langkah**.
2. Ketuk **Siapkan aplikasi autentikator**.
3. Pindai kode QR dengan aplikasi autentikator (seperti 1Password, Google Authenticator, atau Authy), atau ketik **Kunci penyiapan**.
4. Masukkan **Kode 6 digit** lalu ketuk **Verifikasi**.

Kamu bisa menambahkan lebih dari satu autentikator dengan **Tambah autentikator lain**, dan mengganti nama atau menghapus masing-masing. Menghapus satu-satunya autentikatormu akan mematikan masuk dua langkah.

Setelah kamu memasukkan kata sandi, aplikasi meminta **Masukkan kodemu** sebelum hal lainnya. CLI juga meminta kodenya, atau mengambilnya dari `casama login --code` atau variabel lingkungan `CASAMA_2FA_CODE`.

Ruang kerja bisa mewajibkan masuk dua langkah untuk pemilik dan admin. Lihat [Ruang kerja dan tim](/guide/workspaces#require-two-step-sign-in-for-admins).

## Kunci sandi

Kunci sandi membuatmu bisa masuk dengan Face ID, sidik jari, atau kunci layar, tanpa kata sandi atau email.

1. Buka **Pengaturan**, lalu di bawah **Masuk & keamanan**, ketuk **Kunci sandi**.
2. Ketuk **Tambah kunci sandi** dan ikuti petunjuk di perangkatmu.

Setiap ponsel, komputer, atau pengelola kata sandi menyimpan kunci sandinya sendiri. Tambahkan lebih banyak dengan **Tambah kunci sandi lain**, dan ganti nama atau hapus masing-masing.

## Kunci aplikasi

Kunci aplikasi memintamu membuka kunci Casama saat aplikasi dibuka dan setelah ditinggal beberapa saat, jadi orang yang memegang ponselmu yang tidak terkunci atau duduk di depan komputermu tidak bisa membaca chat-mu.

1. Buka **Pengaturan**, lalu di bawah **Masuk & keamanan**, ketuk **Kunci aplikasi**.
2. Aktifkan **Kunci Casama** dan lewati pemeriksaannya sekali.

Cara membuka kuncinya tergantung perangkat:

| Perangkat | Dibuka dengan |
| --- | --- |
| iPhone dan iPad | Face ID, Touch ID, atau kode sandimu |
| Android (9 dan yang lebih baru) | Sidik jari, wajah, atau kunci layarmu |
| Mac | Touch ID atau kata sandi Mac kamu |
| Windows | Windows Hello |
| Linux, Android 8, dan perangkat tanpa kunci layar | PIN 6 digit yang kamu pilih |
| Web | Salah satu [kunci sandi](#passkeys)-mu (Casama menawarkan untuk menambahkannya) |

**Kunci setelah** mengatur berapa lama Casama boleh ditinggal sebelum meminta lagi: **Langsung**, 1, 5, atau 15 menit, atau 1 jam. Ditinggal berarti berada di latar belakang atau diminimalkan, dan di komputer juga berada di belakang aplikasi lain atau saat komputer tidur atau layarnya terkunci.

Selama kunci aktif:

- Pengalih aplikasi menampilkan penutup polos, bukan chat-mu. Di Android 13 dan yang lebih baru, Terbaru juga begitu. Di Android kamu juga bisa mengaktifkan **Blokir tangkapan layar**, yang mencegah Casama muncul di tangkapan layar, rekaman layar, dan berbagi layar.
- Proses masukmu disimpan di keychain perangkat, bukan di file pengaturan aplikasi.
- Tautan, berbagi, dan ketukan notifikasi tetap membuka halamannya, yang tampil setelah kamu membuka kunci. Panggilan tetap berdering, dan layar kunci memberi tahu saat ada panggilan yang menunggu.
- Notch Mac, bar menu, serta tray Windows dan Linux tidak mengirim apa pun atau menjawab permintaan. **Izinkan**, **Tolak**, dan bertanya ke bot akan membuka Casama. **Hentikan** tetap berfungsi.
- Izinkan dan Tolak di Layar Kunci ponsel dan di notifikasi tetap memerlukan Face ID, kode sandi, atau kunci layar, seperti sebelumnya.
- [Widget](./widgets) hanya menampilkan jumlah, nama bot, dan waktu, dan tombolnya membuka Casama, kecuali kamu mengaktifkan **Tampilkan detail di widget** di Pengaturan → Widget. Widget **Kanvas** hanya menampilkan nama dan bot setiap kanvas.
- [Jam tangan](./apple-watch)-mu hanya menampilkan jumlah dan nama bot, bukan apa yang ditulis bot, sampai kamu mengaktifkan **Tampilkan detail di jam tangan** di Pengaturan → Jam tangan. Jam tangan punya kuncinya sendiri yang bisa menjawab permintaan berisiko rendah dan sedang, tidak lebih dari itu; hapus kuncinya di Pengaturan → Jam tangan.

Jika membuka kunci tidak bisa dilakukan (kamu menghapus kode sandi perangkat, atau salah memasukkan PIN lima kali), ketuk **Keluar** di layar kunci lalu masuk lagi. Keluar dari layar kunci akan mematikan kunci di perangkat itu. Kunci ini milik satu akun di satu perangkat: orang lain yang masuk di perangkat yang sama memulainya dalam keadaan mati.

Kunci ini melindungi Casama di perangkat itu. Kunci ini tidak mengenkripsi salinan offline chat-mu di aplikasi, dan tidak menggantikan kunci layar perangkatmu sendiri.

### Konfirmasi tindakan berisiko

Dengan **Konfirmasi tindakan berisiko** aktif (bawaannya aktif, dengan atau tanpa kunci aplikasi), Casama memintamu membuka kunci lagi sebelum kamu:

- menghapus akunmu atau mengekspor datamu,
- membuat kunci aplikasi AI, kunci Casama Link, atau tautan bot,
- membuka portal tagihan atau mengubah slot tambahan,
- merotasi kunci enkripsi ruang kerja,
- mengizinkan permintaan berisiko tinggi (menolak tidak pernah ditanya),
- mengambil kendali komputer.

Jika perangkat tidak punya cara untuk bertanya (tanpa kunci layar, tanpa PIN, tanpa kunci sandi di web), tindakan ini berjalan tanpa pemeriksaan. Permintaan berisiko tinggi yang diizinkan dari notch Mac atau tray akan terbuka di Casama, jadi pemeriksaannya terjadi di sana.

### Sembunyikan teks balasan

**Sembunyikan teks balasan** di halaman yang sama membuat notifikasi balasan hanya menyebutkan bot mana yang membalas, tanpa isi balasannya. Ini tombol yang sama dengan di **Pengaturan → Notifikasi** dan berlaku untuk semua perangkatmu.

Ruang kerja bisa mewajibkan kunci aplikasi. Lihat [Ruang kerja dan tim](/guide/workspaces#require-the-app-lock).

## Siri dan Spotlight

**Hadir di pembaruan aplikasi berikutnya.** Aplikasi di store belum punya Siri dan Spotlight.

Di iPhone atau Mac, Siri bisa bertanya ke bot, menjalankan rutinitas, dan menyebutkan apa yang perlu kamu tangani (lihat [Chat](/guide/chat#siri)). Di iOS 27 dan macOS 27, Siri juga bisa mengirim atau membuat draf pesan ke bot, mencari di Casama, dan membuka chat. Apa yang dibacakan Siri keluar dari Casama: Siri dan Apple Intelligence milik Apple menangani balasan bot seperti menangani apa pun yang diucapkan Siri. Siri memintamu membuka kunci perangkat terlebih dahulu.

- Pesan yang kamu kirim lewat suara sampai ke bot seperti pesan apa pun yang kamu ketik.
- Dengan kunci aplikasi aktif, atau **Sembunyikan teks balasan** aktif, Siri menyebutkan bot mana yang membalas, tidak pernah isi balasannya. Dengan kunci aplikasi aktif, Siri tidak mengirim apa pun: Casama terbuka di balik layar kuncinya sebagai gantinya.
- **Pengaturan → Privasi → Tampilkan di Spotlight dan Siri** (aktif secara bawaan) memungkinkan Spotlight dan Siri menemukan bot, rutinitas, dan chat-mu berdasarkan nama di perangkat ini. Yang dimasukkan hanya nama bot, nama rutinitas, dan judul chat, tidak pernah isi percakapan di chat. Tidak ada yang dimasukkan selama kunci aplikasi aktif, jadi Siri tidak bisa menemukan botmu untuk mengirim pesan lewat suara. Daftarnya dikosongkan saat kamu keluar, berganti ruang kerja, atau mematikan tombolnya.

## Tautan publik

Apa pun yang kamu bagikan dengan tautan publik bisa dibuka siapa saja yang punya tautannya, tanpa masuk. Ini mencakup item Pustaka, halaman, dan tautan chat hanya-baca. Tautan chat publik menampilkan chat seperti yang dilihat pembuatnya, dan mencantumkan lampiran berdasarkan nama tanpa menyajikannya. Chat yang berisi data perangkat pribadimu tidak bisa dijadikan publik.

Untuk item Pustaka dan chat, menjadikan sesuatu publik lagi akan memberi tautan baru, dan tautan lama berhenti berfungsi. Halaman publik dan item Pustaka bisa dilaporkan siapa saja. Setelah dilaporkan oleh tiga orang berbeda, item disembunyikan sampai pemilik instance server memeriksanya. Lihat [Berbagi](/guide/sharing) dan [Pustaka](/guide/library).

## Yang tidak pernah dilihat model

- **Secret.** Bot merujuk ke secret dengan placeholder seperti `{{secret:NAME}}`. Casama mengisi nilai aslinya hanya saat permintaan menuju host yang diizinkan secret itu, setelah model menulis panggilannya. Seed dua langkah hanya pernah menghasilkan kode. Nilai secret yang diketahui diganti dengan `[secret:NAME]` sebelum apa pun sampai ke model, linimasa eksekusi, atau log.
- **Kunci model dan token koneksi.** Semua ini tetap di vault server dan dipakai oleh server, bukan oleh bot.

Lihat [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy#untrusted-content) untuk cara Casama menangani konten yang tidak tepercaya.

## Pelacakan eksekusi

Setiap eksekusi mendapat trace id, yang ditampilkan di linimasa eksekusi dengan **Salin**. Jika server menjalankan collector OpenTelemetry, setiap eksekusi, langkah model, dan panggilan alat menjadi span dengan model, jumlah token, biaya, nama alat, risiko, dan hasilnya. Span tidak pernah membawa prompt, pesan, argumen, atau hasil.

Server host mandiri juga bisa mengirim panggilan model ke Langfuse untuk debugging. Panggilan itu menyertakan input dan output model, dengan secret dan kunci model dihapus. Ruang kerja bisa menolak ikut dengan pengaturan ruang kerja `llm_tracing` melalui [API](/develop/api).

## Telemetri dan analitik penggunaan

- **Ping penggunaan:** mati secara bawaan. Server host mandiri hanya mengirim [perpanjangan lisensinya](/self-hosting/what-goes-home) kecuali pemiliknya mengatur `TELEMETRY=on`. Setelah itu, seminggu sekali, server juga mengirim id instance acak, versi Casama, serta jumlah bot dan pengguna yang aktif dalam 7 hari terakhir. Tidak ada yang lain. Konsol admin menunjukkan apakah ping ini aktif.
- **Analitik produk:** Di Casama Cloud, aplikasi resmi dan server mencatat metrik penggunaan (tampilan layar, pencapaian tonggak, rangkuman aktivitas harian) ke PostHog, dan peristiwa yang sama (tanpa rangkuman ruang kerja) ke Google Analytics 4, untuk meningkatkan aplikasi. Google Analytics berjalan tanpa id iklan, Google Signals, atau personalisasi iklan. Satu tombol mencakup keduanya: kamu bisa berhenti ikut kapan saja di **Pengaturan → Privasi → Bagikan data penggunaan**. Di server host mandiri, analitik produk sepenuhnya dinonaktifkan kecuali pemilik server secara eksplisit mengatur `PRODUCT_ANALYTICS=on` dan menyediakan kunci PostHog atau Google Analytics (`ANALYTICS_PROVIDERS` memilih yang mana).
- **Siapa yang dihitung:** seseorang hanya dikenali melalui id akunnya, hanya di Casama Cloud, dan hanya selama tombolnya aktif. Admin ruang kerja juga bisa mematikan data penggunaan untuk seluruh ruang kerja di **Pengaturan → Privasi → Data penggunaan untuk ruang kerja ini**. Pekerjaan otomatis (rutinitas, pemantau, aplikasi chat) dihitung per ruang kerja, tidak pernah sebagai orang yang sedang aktif. Menghapus akunmu juga menghapus data analitikmu.
- **Di server orang lain:** aplikasi resmi yang terhubung ke server host mandiri mengirim laporan kerusakan dan satu ping anonim "aplikasi dipakai hari ini" per hari. Tanpa layar, tanpa peristiwa, tanpa id akun.
- **Laporan galat:** Aplikasi mengirim laporan kerusakan ke satu layanan dalam satu waktu: Sentry, PostHog, atau, di aplikasi resmi iOS, Android, Wear OS, dan macOS, Firebase Crashlytics (Apple Watch dan ekstensi browser memakai Sentry, dengan PostHog juga tersedia di ekstensi). Layanan mana yang dipakai bisa berubah tanpa pembaruan aplikasi; laporannya sendiri tetap sama, tanpa id akunmu. Laporan tidak pernah membawa teks pesan, prompt, secret, data perangkat pribadi, URL halaman browser, atau alamat email. Mematikan **Bagikan data penggunaan** (atau **Bagikan laporan kerusakan** di jam tanganmu atau di ekstensi browser) juga menghentikan laporan kerusakan, dan menghapus laporan Crashlytics yang belum terkirim. Build yang kamu buat sendiri tidak mengirim apa pun kecuali kamu mengonfigurasi kuncimu sendiri.
- **Situs web Casama:** casama.ai, dokumentasi ini, galeri, dan halaman aplikasi web mengirim galat skrip ke Sentry: galatnya, alamat halaman tanpa query-nya, dan browser-mu. Tidak ada yang dimuat sampai halaman rusak, tidak ada yang disimpan di perangkatmu, dan tidak ada yang dikirim jika browser-mu mengirim Do Not Track atau Global Privacy Control.

## Mengukur iklan kami

Casama beriklan di Facebook dan Instagram milik Meta. Casama tidak pernah menampilkan iklan di dalam Casama. Untuk mengetahui iklan mana yang berhasil, server Casama Cloud memberi tahu Meta saat seseorang yang datang dari salah satu iklan itu bergabung ke daftar tunggu, membuat akun, mulai memakai Casama, memulai uji coba, atau membayar. Aturan lengkapnya ada di [kebijakan privasi](https://casama.ai/privacy#ads).

- **Yang diterima Meta:** nama dan waktu langkahnya, dan untuk pembayaran, jumlah dan mata uangnya. Untuk kunjungan ke situs web, juga click id iklan (`fbclid`), alamat IP, dan browser. Untuk aplikasi iPhone, iPad, dan Android, id anonim Meta untuk aplikasi serta detail aplikasi dan perangkat; di Android juga install referrer Google Play dan, selama tombolnya aktif, ID iklan melalui SDK Meta; di iPhone dan iPad, pengenal iklan melalui SDK Meta hanya setelah kamu mengizinkan pelacakan.
- **SDK Meta** di aplikasi iPhone, iPad, dan Android hanya melaporkan pemasangan dan pembukaan aplikasi.
- **iPhone dan iPad bertanya dulu.** Sekali, setelah layar penyiapan pertama, aplikasi menampilkan prompt pelacakan Apple. Hanya setelah **Izinkan**, SDK Meta berjalan dan server memberi tahu Meta tentang langkah-langkahmu. Setelah **Minta App Agar Tidak Melacak** (atau tidak ada jawaban), tidak ada apa pun tentang kamu yang dikirim ke Meta lewat jalur mana pun. Aplikasi tetap melaporkan pemasangannya ke SKAdNetwork Apple, yang hanya memberi total anonim. Ubah jawabannya di app Pengaturan (Casama → Izinkan Pelacakan); **Pengaturan → Privasi → Izinkan pelacakan** di Casama menampilkannya.
- **Yang tidak pernah diterima Meta:** nama, alamat email (di-hash atau tidak), chat, file, konten bot atau ruang kerja, data perangkat, data kesehatan, atau data pengguna Google.
- **Saat tidak ada yang dikirim ke Meta:** di EEA, Inggris, dan Swiss; dari aplikasi iPhone dan iPad tanpa Izinkan; dari aplikasi Mac, Windows, Linux, dan jam tangan serta ekstensi browser; dari server host mandiri dan build komunitas; saat browser mengirim Global Privacy Control atau Do Not Track.
- **Tombolnya:** **Pengaturan → Privasi → Bantu ukur iklan kami**, aktif secara bawaan jika hukum mengizinkan. Mematikan **Bagikan data penggunaan** juga mematikannya, begitu pula jika admin ruang kerja mematikan data penggunaan untuk ruang kerja.
- **casama.ai** tetap tidak memasang cookie dan tidak menjalankan skrip iklan atau pelacakan: tidak ada Meta Pixel. Situs ini menyimpan label yang dibawa kunjungan (`utm_*`, `fbclid`) dan nama host situs perujuk di session storage tab, lalu meneruskannya saat kamu bergabung ke daftar tunggu atau membuka aplikasi.

## Batasan

- Aplikasi belum punya layar untuk mengubah peran anggota, jadi menjadikan orang lain pemilik sebelum menghapus akunmu belum bisa dilakukan di aplikasi.
- Penghapusan tidak bisa dibatalkan dari aplikasi setelah diminta.
- Penolakan `llm_tracing` tidak punya tombol di aplikasi.

## Pencegahan penyalahgunaan paket gratis

Casama Cloud menyimpan hash berkunci dari alamat email yang dinormalisasi, domain email kustom, pengenal pemasangan aplikasi, dan pengenal akun OAuth untuk mencegah klaim gratis berulang dan referral ke diri sendiri. Casama Cloud menyimpan alamat IP dan prefiks jaringan yang di-hash hingga 30 hari. Hash klaim bisa tetap ada setelah akun dihapus untuk mencegah klaim ganda. Server host mandiri tidak menjalankan pemeriksaan Cloud ini.

## Pertanyaan tentang datamu

Kirim email ke [privacy@casama.ai](mailto:privacy@casama.ai) untuk pertanyaan atau permintaan privasi tentang data yang disimpan Casama Cloud. Di server host mandiri, tanyakan ke siapa pun yang menjalankannya.

## Terkait

- [Ruang kerja dan tim](/guide/workspaces)
- [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy)
- [Memori](/guide/memory)
- [Konfigurasi host mandiri](/self-hosting/configuration)
- [Operasional](/self-hosting/operations)
