# Komputer

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Setiap bot bekerja di komputer Linux terisolasinya sendiri: shell, folder home yang tetap ada di antara chat, browser yang tetap dalam keadaan masuk, dan di komputer desktop, layar yang bisa kamu tonton dan kendalikan. Pakai halaman ini untuk memahami apa yang ada di komputer, bagaimana komputer tidur dan bangun, dan cara ikut membantu saat bot butuh bantuan.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Kalau kamu menjalankan servermu sendiri, penyiapan penyedia (Docker, gVisor, E2B, Daytona) ada di [Komputer host mandiri](/self-hosting/computers).

<ReelEmbed id="g3" />

## Komputer tim, pribadi, dan personal

| Jenis | Siapa yang memakainya | Ditampilkan di aplikasi sebagai |
| --- | --- | --- |
| Komputer tim | Setiap bot di ruang kerja yang tidak punya komputer sendiri. Satu per ruang kerja. | **Komputer tim** |
| Komputer pribadi | Satu bot. Filenya tetap terpisah dari komputer tim. | **Komputer {bot}** |
| Komputermu sendiri | Bot yang kamu izinkan, melalui aplikasi desktop. Ini tempat kedua yang bisa mereka pakai untuk bekerja, bukan pengganti komputer mereka sendiri. Lihat [Komputermu sendiri](/guide/companion). | **Perangkat ini** |

Bot tanpa pengaturan memakai komputer pribadinya kalau ada, atau komputer tim kalau tidak ada. Untuk memilih yang lain, buka **Profil bot → Komputer** milik bot dan pilih **Otomatis** atau komputer tertentu. Daftar itu hanya menampilkan komputer yang bisa menjadi milik bot itu sendiri. Komputermu sendiri tidak ada di sana: komputermu punya barisnya sendiri, **Komputermu**, tempat kamu memilih di mana bot bekerja untukmu. Lihat [Tempat bot bekerja](/guide/companion#where-a-bot-works).

Admin ruang kerja mengelola komputer tim. Siapa pun yang mengelola bot mengelola komputer pribadinya. Bot tidak pernah berbagi komputer antar-ruang kerja.

## Buat komputer pribadi

1. Buka **Pengaturan → Lanjutan → Komputer**.
2. Ketuk **Komputer baru**.
3. Pilih bot di **Untuk bot** dan beri komputer itu **Nama**.
4. Nyalakan **Dengan desktop** kalau kamu ingin layar yang bisa ditonton secara langsung. Ini memakai lebih banyak memori.
5. Ketuk **Buat**.

Kartu setiap komputer menjelaskan mesin apa itu: milik siapa, sistem dan ukurannya (misalnya `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), label **Tersimpan** saat filenya disimpan selama komputer berhenti, dan kapan terakhir dipakai. Dari daftar yang sama, menu **Lainnya** di setiap komputer menawarkan **Kelola**, **Mulai ulang**, **Reset…**, **Tampilan langsung** (komputer desktop), **Beralih ke Desktop** atau **Beralih ke Tanpa desktop**, **Ganti nama**, dan **Hapus**. Menghapus komputer juga menghapus file, snapshot, dan titik pemulihannya. Komputer tim tidak punya opsi **Hapus**.

## Isi sebuah komputer

Setiap komputer dimulai dari image Casama, berbasis Ubuntu 24.04:

| Area | Termasuk |
| --- | --- |
| Shell dan alat | bash, git, curl, wget, jq, ripgrep, zip dan unzip, nano, vim, klien OpenSSH, ffmpeg, alat build |
| Bahasa | Node.js 24, Python 3 dengan pip dan venv |
| Dokumen | LibreOffice, pandoc, Poppler, qpdf, dan Tesseract, untuk keahlian PDF, Word, Excel, dan PowerPoint |
| Browser | Chromium, dijalankan oleh bot melalui agent-browser |
| Khusus komputer desktop | Desktop dengan taskbar (**Browser**, **Terminal**, **Editor teks**), alat aksesibilitas agar bot bisa memakai aplikasi, dan streamer tampilan langsung |

Bot bekerja sebagai pengguna tanpa hak istimewa bernama `casama`, dan folder home-nya adalah satu-satunya tempat yang tetap tersimpan. Di penyedia Docker default, sisa sistem file bersifat baca saja, jadi instal alat tambahan ke folder home: `pip install` menginstal untuk pengguna, dan `npm install -g` menginstal di `~/.npm-global`. `/tmp` adalah ruang sementara 1 GB yang dikosongkan saat komputer tidur.

Secara default, komputer di penyedia Docker mendapat 1 CPU dan memori 1 GB. Operator servermu bisa mengubah default ini.

Di Casama Cloud, paketmu menentukan ukuran setiap komputer dan berapa banyak yang bisa berjalan sekaligus:

| Paket | Ukuran setiap komputer | Berjalan sekaligus |
| --- | --- | --- |
| **Gratis** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPU, 2 GB | 2 |
| **Max** | 4 CPU, 4 GB | 2 |

Saat kamu mencapai batas dan sesuatu butuh komputer lain, Casama menidurkan komputer yang tidak dipakai siapa pun selama 2 menit. Kalau setiap komputer yang berjalan sedang dipakai, komputer baru tidak dimulai dan aplikasi menawarkan paket yang lebih besar. Lihat [Penggunaan dan paket](/guide/usage). Server host mandiri tidak punya batas seperti ini.

## Komputer tanpa desktop dan komputer desktop

Komputer baru berjenis **Tanpa desktop** kecuali kamu menyalakan desktop. Komputer tanpa desktop punya shell, file, dan browser, tapi tidak punya layar. Tab **Layar**-nya menampilkan halaman browser yang sedang dibuka bot, diperbarui setiap 5 detik, dan tetap kosong sampai bot membuka halaman.

Selama bot bekerja di komputernya di chat yang sedang kamu buka, sebuah **kursor** berwarna bot menunjukkan di mana bot akan mengklik atau mengetik: kursor meluncur ke titik itu, berdenyut saat klik, dan menampilkan tiga titik saat teks dimasukkan. Kamu melihatnya di tab Layar, di tampilan langsung, dan di kartu layar kecil di chat. Aplikasi menggambarnya di atas gambar; ini bukan penunjuk mouse komputer yang sebenarnya, dan tidak pernah menampilkan apa yang sedang diketik. Kursor hilang saat bot selesai atau kamu mengambil kendali. Dengan Kurangi Gerakan aktif, kursor tidak meluncur.

Komputer **Desktop** menambahkan layar sungguhan yang bisa kamu tonton dan kendalikan secara langsung, dan bot bisa memakai aplikasi desktop. Di komputer desktop, browser bot berjalan sebagai jendela yang terlihat, jadi saat kamu ambil alih, kamu melihat persis apa yang dilihat bot.

Untuk beralih, ketuk **Beralih ke Desktop** di tab Layar, atau pakai **Beralih ke Desktop** atau **Beralih ke Tanpa desktop** di menu **Lainnya** komputer. Komputer yang sedang berjalan dimulai ulang ke profil baru, dan filenya tetap disimpan.

Kalau bot di komputer tanpa desktop memintamu ambil alih, misalnya untuk masuk, Casama mengalihkan komputer itu ke profil desktop untukmu dan membuka kembali halaman bot saat ini di jendela yang terlihat. Saat komputer tidur berikutnya setelah pengambilalihan, komputer kembali ke tanpa desktop, karena desktop memakai lebih banyak memori. Desktop yang kamu pilih sendiri tetap menjadi desktop.

## Panel komputer

Buka komputer bot dengan salah satu cara berikut:

- Di chat pada layar lebar, ketuk **Tampilkan komputer** di ujung kanan header. Panel terbuka di samping chat.
- Di chat pada ponsel atau jendela sempit, buka menu **Lainnya** lalu ketuk **Komputer**. Selama bot bekerja di komputernya, tombol komputer dengan titik langsung juga muncul di header chat.
- Dari **Pengaturan → Lanjutan → Komputer**, pilih **Kelola** di menu komputer.

Panel menampilkan nama dan status komputer, dengan **Tidurkan** atau **Bangunkan**, dan empat tab: **Layar**, **Terminal**, **File**, dan **Kelola**. Selama komputer menyala, header menampilkan meteran kecil CPU, memori, dan disk; disk berubah kuning saat 80% dan merah saat 90%, dan mengetuk meteran membuka **Kelola**.

Di layar lebar, kamu bisa mengubah ukuran panel samping: seret tepi kirinya. Panel tetap antara 360 px dan 60% dari jendela, dan chat selalu punya setidaknya 420 px. Klik dua kali tepinya untuk mengatur ulang. Lebarnya diingat di perangkat ini.

### Status yang akan kamu lihat

Status yang ditampilkan diperiksa terhadap sandbox setiap kali aplikasi menampilkan daftar komputer, jadi komputer yang menampilkan **Berjalan** memang benar-benar berjalan. Panel memperbarui dirinya sendiri selama terlihat: setiap 3 detik saat komputer sedang bangun, selain itu setiap 10 detik, dan lagi saat kamu kembali ke aplikasi.

| Status | Artinya |
| --- | --- |
| **Menyiapkan** | Komputer sedang dibuat untuk pertama kalinya. |
| **Memulai** | Komputer sedang bangun dan memulihkan filenya. |
| **Berjalan** / **Diam** | Komputer sudah bangun dan siap. |
| **Akan tidur** | Filenya sedang disimpan sebelum komputer berhenti. |
| **Tidur** | Filenya sudah disimpan dan komputer tidak berjalan. Komputer bangun saat dibutuhkan. |
| **Dihentikan** | Komputer sudah dihentikan. |
| **Kesalahan** | Ada yang salah. Panel menampilkan error-nya, dan **Coba lagi** mencoba ulang. |

## Tidur dan bangun

Komputer tidur setelah 5 menit tanpa bot yang bekerja di dalamnya, tanpa perintah yang berjalan, dan tanpa ada yang memakainya. Memakai berarti mengetik atau mengklik di terminal atau tampilan langsung selagi kamu berada di aplikasi; tampilan langsung atau terminal yang dibiarkan terbuka di latar belakang tidak dihitung. Untuk memilih waktu tunggu yang lebih lama (15, 30, atau 60 menit) untuk satu komputer, atur **Tidur otomatis setelah** di **Kelola**. Waktu tunggu yang lebih lama memakan biaya lebih besar. Tidur menyimpan folder home (file-mu, ruang kerja bot, dan profil browsernya) ke penyimpanan dan menghentikan komputer, jadi komputer yang tidur tidak memakan biaya untuk disimpan.

Komputer bangun sendiri saat berikutnya bot membutuhkannya atau kamu membuka tampilan langsung. Kamu juga bisa mengetuk **Bangunkan** di panel, atau **Tidurkan** untuk menidurkannya sekarang. Semua yang ada di folder home kembali, termasuk status masuk di browser.

### Pembaruan

Saat sistem yang lebih baru (alat dan perbaikan baru) sudah siap, komputer yang berjalan menampilkan **Pembaruan tersedia** di bawah header-nya, dan menu **⋯** di tampilan langsung punya **Perbarui komputer**. Memperbarui akan memulai ulang komputer: file-mu tetap ada, jendela yang terbuka dan program yang berjalan ditutup. Kamu yang memilih waktunya: **Perbarui sekarang**, atau **Nanti** untuk menyembunyikan kartunya selama sehari. Kalau ada bot yang sedang bekerja di komputer itu, atau perintah masih berjalan, aplikasi memberitahukannya dan bertanya sebelum melanjutkan. Komputer juga diperbarui sendiri setiap kali tidur dan bangun, jadi sebagian besar tidak pernah menampilkan kartunya lama-lama. Tidak ada yang memperbarui komputer selagi kamu atau bot sedang memakainya.

## File

Tab **File** menjelajahi folder home komputer. Kamu bisa membuka folder, **Naik**, **Unduh** file, **Unggah** file dari perangkatmu, dan **Hapus** file. File yang dibuat botmu dan file yang kamu unggah sama-sama muncul di sini.

File yang kamu lampirkan di chat diunggah ke `~/workspace/uploads` di komputer bot. Saat bot menautkan file yang dibuatnya, seperti `[report.md](workspace/report.md)`, ketuk tautannya untuk melihat pratinjau dan membuka, menyimpan, atau membagikannya. Lihat [Chat](/guide/chat).

Tab **Terminal** membuka shell di komputer yang sama dengan yang dipakai bot, jadi kamu bisa melihat dan memperbaiki apa yang mereka lakukan. Ketuk **Hubungkan** untuk memulai sesi.

### File tersimpan dari ruang kerja yang tidak dipakai

Kalau tidak ada yang memakai ruang kerja selama 6 bulan, file tersimpan dari komputer cloud-nya (folder home yang disimpan dan titik pemulihan) akan dihapus. Kamu mendapat email dan notifikasi push 14 hari dan 3 hari sebelumnya. Komputernya tetap ada dan dimulai dari awal, dengan catatan yang menjelaskan apa yang terjadi. Untuk menyimpan file-mu, unduh dulu: di komputer yang sedang tidur, buka **Kelola → Datamu** dan ketuk **Unduh file tersimpan** untuk mendapatkan `.tar.gz` dari folder home. Ini tidak membangunkan komputer. Lihat [Akun tidak aktif](/guide/privacy#inactive-accounts).

## Browser dan status masuk

Browser bot menyimpan profilnya di folder home, jadi cookie dan status masuk tetap bertahan saat tidur, bangun, dan pemulihan. Masuk sekali, dan bot tetap dalam keadaan masuk.

Komputer punya satu browser dan satu layar, jadi satu pekerjaan memakainya dalam satu waktu. Saat bot bekerja di dua chat sekaligus dan keduanya butuh browser, yang kedua menunggu hingga satu setengah menit untuk yang pertama; kalau browser masih dipakai, bot melanjutkan hal yang tidak membutuhkannya, atau memberitahumu bahwa ia sedang menunggu. Di komputer tim, hal yang sama berlaku antarbot.

Saat sebuah situs membutuhkanmu, misalnya CAPTCHA, passkey, atau persetujuan di ponselmu, bot bisa memintamu ambil alih. Kamu melakukannya sendiri di tampilan langsung, dan tidak ada yang kamu ketik yang sampai ke bot. Di iPhone, iPad, Android, Mac, dan Linux, bot juga bisa menawarkan untuk membuka situs itu di [browser dalam aplikasi](/guide/in-app-browser) Casama langsung di perangkatmu. Kode dua langkah berbeda: bot menampilkan kartu kode, tidak pernah pengambilalihan (lihat [Kode masuk](./connections.md#sign-in-codes)). Selengkapnya di [Ambil kendali](#take-control-and-hand-back).

## Kelola komputer

Tab **Kelola** adalah tempat kamu memperbaiki komputer, melihat biaya dan isinya, dan mengatur kapan komputer tidur. Melihat tab ini tidak pernah membangunkan komputer atau membuatnya tetap aktif; beberapa bagian hanya terisi saat komputer menyala.

| Bagian | Fungsinya |
| --- | --- |
| **Tidak bekerja dengan benar?** | Perbaikan yang bisa dicoba secara berurutan: **Mulai ulang** (sekitar 20 detik, tidak ada yang hilang), **Reset sistem** (sistem baru; `~/workspace` tetap ada), dan **Hapus semuanya** (seperti baru). |
| **Titik pemulihan** | Salinan tersimpan dari folder home. Ketuk **Pulihkan** di salah satunya, atau **Simpan titik pemulihan sekarang**. |
| **Penyimpanan** | Apa yang mengisi disk: file-mu, aplikasi dan alat, cache, browser, dan lainnya. **Kosongkan ruang** hanya menghapus cache, tidak pernah file, alat, pengaturan, atau status masukmu. |
| **Berjalan sekarang** | Program di komputer, yang paling sibuk lebih dulu. **Hentikan** mengakhiri salah satunya; bagian milik komputer itu sendiri tidak bisa dihentikan. |
| **Tidur otomatis setelah** | 5, 15, 30, atau 60 menit tanpa dipakai. |
| **Bulan ini** | Berapa lama komputer menyala, berapa biayanya, dan grafik batang per hari. |
| **Digunakan oleh** | Bot yang memakai komputer ini. Di halaman komputer personal, daftar yang sama berjudul **Bot yang diizinkan**. |
| **Riwayat** | Apa yang terjadi, dalam bentuk kalimat: bangun, tidur, dimulai ulang, direset, titik pemulihan disimpan, dan siapa yang melakukannya. |
| **Unduh semua file** | File zip dari `~/workspace`, hingga 1 GB. |

Bot tetap punya komputer cloud-nya sendiri, bahkan saat kamu mengizinkannya masuk ke komputermu. Nyalakan bot di **Bot yang diizinkan** dan bot itu juga bisa bekerja di komputermu, tapi hanya dalam tugas yang kamu mulai. Buka bot dan pilih **Bekerja di**: **Otomatis** (komputernya sendiri, kecuali tugasnya butuh komputermu), **Hanya komputer bot**, atau **Hanya komputer saya**. Komputermu harus menyala untuk pilihan terakhir.

Reset lebih dulu menyimpan titik pemulihan "Before reset" (aktif secara default) dan menunjukkan apa yang disimpan dan apa yang dihapus. Menghapus semuanya juga memintamu mengetik nama komputer. Reset berjalan di latar belakang dan menampilkan langkah-langkahnya; saat selesai, **Urungkan** mengembalikan semuanya dari titik pemulihan itu. Hanya orang yang mengelola bot (atau admin, untuk komputer tim) yang bisa mereset-nya.

Saat komputer rusak, chat menampilkan **Mulai ulang** dan perbaikan lainnya. Bot juga bisa memulai ulang komputernya sendiri kalau macet.

## Titik pemulihan

Titik pemulihan (disebut juga titik simpan) menyimpan folder home komputer agar kamu bisa membatalkan perubahan. Bot menyimpan satu secara otomatis sebelum perintah yang merusak data, seperti `rm -r` atau `rm -f`, `git reset --hard`, `git clean -f`, force push, menghapus instalasi paket, `dd`, `mkfs`, dan `truncate -s 0`. Bot juga bisa sengaja menyimpannya sebelum pekerjaan berisiko.

Menyimpan titik pemulihan menyalin seluruh folder home, jadi titik pemulihan otomatis berjarak setidaknya sepuluh menit, dan lebih jauh lagi di komputer dengan folder home yang besar. Perintah yang menghapus sesuatu tak lama setelah titik pemulihan disimpan berjalan tanpa menyimpan yang baru. Titik pemulihan yang diminta olehmu atau bot selalu disimpan.

Untuk memulihkannya:

1. Buka panel komputer dan masuk ke **Kelola**.
2. Di bagian **Titik pemulihan**, ketuk **Pulihkan** di sebelah titik yang kamu inginkan.
3. Konfirmasi. File yang berubah sejak saat itu akan diganti.

Titik simpan juga muncul di chat dan linimasa eksekusi dengan tombol **Pulihkan**.

Setiap komputer menyimpan 20 titik pemulihan terakhir atau titik pemulihan 7 hari terakhir, mana pun yang lebih sedikit. Yang lebih lama dihapus.

## Tampilan langsung

Tampilan langsung men-stream layar komputer desktop ke aplikasi melalui WebRTC. Buka dari tab **Layar** (**Buka tampilan langsung**, atau **Bangunkan dan tonton langsung** kalau sedang tidur), dari **Tampilan langsung** di menu komputer, atau dari permintaan bantuan bot. Membukanya akan membangunkan komputer yang sedang tidur.

Layar komputer tampil lebih dulu. Chip status di header menampilkan **Langsung**, **Tangkapan layar**, **Menghubungkan…**, **Menghubungkan kembali…**, atau **Dijeda**, dengan latensi saat langsung; ketuk untuk detailnya. Di layar lebar, tampilan langsung diputar di dalam panel samping. Ketuk **Layar penuh** untuk memperbesarnya dan **Kembali ke panel samping** untuk kembali. Miringkan ponsel untuk layar yang lebih besar: kontrolnya pindah ke bilah hitam di sampingnya.

Kalau jaringanmu memblokir video langsung, tampilan beralih ke **Tangkapan layar**, yang diperbarui sekitar sekali per detik.

Kalau video langsung terputus setelah sempat diputar (server dimulai ulang untuk pembaruan, atau gangguan jaringan sesaat), chip menampilkan **Menghubungkan kembali…** dan tampilan mencoba lagi selama sekitar 45 detik, sambil menampilkan tangkapan layar. Kalau tidak bisa tersambung kembali, tampilan tetap di tangkapan layar dengan **Coba lagi**. Kalau sebelumnya kamu memegang kendali, kamu mendapatkannya kembali.

Setelah 5 menit tanpa input, dan tanpa bot yang bekerja di komputer, tampilan langsung bertanya **Masih menonton?**. Kalau tidak dijawab, tampilan menampilkan **Dijeda untuk menghemat daya**, agar komputer bisa tidur; **Lanjutkan** membangunkannya lagi. Stream juga dijeda selama aplikasi berada di latar belakang.

### Dok

Kontrol berada di dok di bagian bawah, mudah dijangkau ibu jarimu. Selama kamu menonton, dok menampilkan siapa yang memegang layar dan **Ambil kendali**. Selama kamu memegang kendali:

| Tindakan | Fungsinya |
| --- | --- |
| **Keyboard** | Membuka keyboard ponselmu. Enter mengetik Return di komputer. Hanya di layar sentuh. |
| **Klik kanan pada ketukan berikutnya** | Membuat ketukan berikutnya menjadi klik kanan. Hanya di layar sentuh. |
| **Tempel** | Mengirim papan klip perangkatmu ke komputer dan menekan Ctrl+V. |
| **Salin** | Menekan Ctrl+C di komputer dan menaruh teks yang disalin ke papan klip perangkatmu. |
| **Terminal dan file** | Membiarkan bot tetap memakai terminal dan filenya selagi kamu mengendalikan layar. Mati sampai kamu menyalakannya. |
| **Kembalikan** | Mengembalikan kendali ke bot. |

**Lainnya** (**⋯**) berisi **Simpan tangkapan layar**, dan **Ajari tugas** selagi kamu memegang kendali.

## Ambil kendali dan kembalikan

Kapan saja kamu bisa mengambil mouse dan keyboard dari bot.

1. Di tampilan langsung, ketuk **Ambil kendali**. Statusnya berubah menjadi **Kamu memegang kendali**.
2. Lakukan apa yang perlu kamu lakukan, seperti masuk ke akun.
3. Ketuk **Kembalikan**. Kalau mau, tambahkan **Catatan untuk bot**, misalnya "Saya sudah masuk, lanjutkan".
4. Konfirmasi dengan **Kembalikan**.

Selama kamu memegang kendali, bot berhenti sejenak. Tindakan browser dan desktopnya menunggu, begitu juga perintah shell dan file-nya. Tidak ada yang kamu ketik atau lihat yang dikirim ke bot. Saat kamu mengembalikan kendali, bot membaca catatanmu dan melihat layar lagi sebelum melanjutkan. Selama menunggu, chat menampilkan **Menunggumu mengembalikan layar**.

Kalau bot punya pekerjaan terminal atau file yang bisa dikerjakan sementara itu, ketuk **Terminal dan file** di dok. Bot melanjutkan pekerjaan itu, dan chat memberitahukannya, sementara tindakan browser dan desktopnya tetap menunggumu. Biarkan mati saat kamu mengetik sesuatu yang privat: dari terminal, bot bisa melihat layar.

Kendali kembali ke bot dengan sendirinya setelah 15 menit tanpa input darimu. Hanya satu orang yang bisa memegang kendali dalam satu waktu. Yang lain melihat **Orang lain sedang mengendalikan** dan hanya bisa menonton.

### Saat bot meminta bantuan

Bot bisa memintamu ambil alih, misalnya di halaman masuk atau CAPTCHA. Kamu mendapat notifikasi, dan chat menampilkan permintaannya dengan **Ambil kendali**. Tampilan langsung menampilkan "Bot bertanya: ..." beserta alasannya. Ambil kendali dan kembalikan seperti di atas, atau ketuk **Tutup** untuk menolak. Permintaan yang tidak dijawab siapa pun kedaluwarsa setelah 24 jam.

Di halaman masuk biasa (email atau nama pengguna dan kata sandi), kartunya juga menampilkan **Bagikan info masuk**. Ketuk, ketik info masuknya ke kartu, lalu ketuk **Simpan dan masuk**. Bot lalu masuk sendiri:

- Info masuk disimpan di brankas. Bot tidak pernah melihatnya; bot hanya menulis placeholder, yang diisi di situs itu dan subdomainnya, tidak pernah di tempat lain.
- **Ingat untuk lain kali** aktif pada awalnya, jadi bot bisa memakai info masuk itu lagi nanti. Matikan, dan info masuk dihapus saat tugas ini berakhir. Info masuk yang disimpan tercantum bersama rahasiamu yang lain di pengaturan ruang kerja, tempat kamu bisa menghapusnya.
- Hanya bot yang meminta yang bisa memakainya.
- Info masuk yang kamu pilih untuk diingat bisa ditemukan lagi di tugas berikutnya, dan hanya di situs itu.
- Kalau situs lalu menampilkan CAPTCHA, halaman tantangan, atau meminta kode, bot tetap akan memintamu ambil alih.

Google, Apple, Microsoft, bank, dan CAPTCHA biasa hanya menawarkan **Ambil kendali**: semuanya memblokir proses masuk otomatis atau meminta pemeriksaan yang hanya bisa kamu lakukan.

## Folder komputer tim

Di komputer tim, setiap bot bekerja di foldernya sendiri, `~/workspace/bots/<name>`, dan `~/workspace/shared` menyimpan apa yang dibagikan antarbot. Keduanya dibuat saat pertama kali bot membutuhkannya.

- Nama folder berasal dari nama bot, seperti `research-bot`, dengan `-2`, `-3`, dan seterusnya kalau dua bot akan bentrok. Nama itu dipertahankan saat kamu mengganti nama bot, jadi filenya tidak berpindah.
- Perintah bot dimulai di foldernya sendiri. Path yang diawali `shared/` atau `bots/` mengarah ke ruang kerja, jadi setiap bot menjangkau folder bersama dengan cara yang sama.
- Ini adalah konvensi, bukan tembok. Bot di komputer tim berbagi satu pengguna Linux dan secara teknis bisa menjangkau folder satu sama lain. Berikan bot komputer pribadi saat butuh pemisahan yang sebenarnya.

### Pengguna desktop sekaligus

Komputer tim punya satu layar. **Pengguna desktop sekaligus** (1 hingga 10, default 1) membatasi berapa banyak bot yang memakai alat desktop pada saat yang sama. Saat layar sedang dipakai, bot lain tetap bekerja dengan shell, file, dan browser. Admin mengubahnya dari menu **Lainnya** komputer tim di **Pengaturan → Lanjutan → Komputer**.

## Jaringan dan lalu lintas keluar

Di penyedia Docker default, komputer tidak punya rute langsung ke internet. Semua lalu lintasnya melewati proxy keluar Casama, yang:

- Mengizinkan HTTP dan HTTPS keluar ke alamat publik.
- Menolak alamat privat, loopback, link-local (termasuk metadata cloud), CGNAT, multicast, dan alamat yang dicadangkan. Proxy memeriksa alamat yang benar-benar dihubunginya, jadi trik DNS tidak bisa mengakalinya.
- Tidak punya rute untuk lalu lintas lain. SSH dan protokol non-HTTP lainnya tidak bisa menjangkau internet, jadi clone repositori lewat HTTPS.
- Menerapkan batas laju koneksi dan bandwidth per komputer.

Komputer tidak bisa saling menjangkau atau menjangkau layanan internal Casama.

## Pakai komputer dari CLI

[CLI](/develop/cli) bekerja dengan komputer tim secara default, atau komputer lain dengan `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Batasan

- Perintah shell habis waktu setelah 10 menit secara default; bot bisa meminta hingga 1 jam untuk satu perintah.
- Tindakan browser habis waktu setelah 90 detik, dan tindakan desktop habis waktu setelah 60 detik.
- Ukuran disk 10 GB belum diberlakukan di penyedia Docker.
- Titik pemulihan menyimpan seluruh folder home setiap kali, bukan hanya yang berubah.
- Komputer personal (milikmu sendiri, melalui aplikasi desktop) tidak punya tab **Kelola**. Lihat [Komputermu sendiri](/guide/companion).
- Bot sebagian besar bekerja dari accessibility tree layar dan snapshot halaman. Tangkapan layar yang diambilnya disimpan sebagai file, dan model yang bisa membaca gambar juga melihat dua yang terbaru dalam satu eksekusi.
- Di E2B dan Daytona, komputer punya akses internetnya sendiri, jadi pemblokiran rentang privat oleh proxy keluar tidak berlaku di sana.
- Tidak ada pengaturan di aplikasi untuk daftar izin atau larangan domain per ruang kerja.

Untuk setiap batas waktu dan batasan di seluruh Casama, lihat [Batasan](/guide/limits).

## Terkait

- [Komputermu sendiri](/guide/companion)
- [Browser dalam aplikasi](/guide/in-app-browser)
- [Ajari dengan menunjukkan](/guide/teach)
- [Coding agent](/guide/coding-agents)
- [Komputer host mandiri](/self-hosting/computers)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Batasan](/guide/limits)
- [Computer use agent yang bisa kamu tonton dan ambil alih](https://casama.ai/learn/what-is-a-computer-use-agent) (di casama.ai)
