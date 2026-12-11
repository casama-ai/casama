# Komputermu sendiri

Aplikasi desktop Casama untuk macOS, Windows, dan Linux bisa meminjamkan komputermu ke bot yang kamu pilih. Bot bisa menjalankan perintah dan mengedit file di folder yang kamu bagikan, memakai browser di komputermu, memakai aplikasi desktop, dan menjangkau server MCP yang berjalan di komputermu. Pakai ini saat bot butuh file lokal, aplikasi, atau akun yang kamu masuki. Bot tetap punya [komputer](/guide/computers) terisolasinya sendiri, dan komputermu menjadi tempat kedua yang juga bisa ia pakai untuk bekerja.

Semua yang dilakukan bot di komputermu terlihat di layar dan bisa dihentikan, dan tidak ada yang diizinkan sampai kamu menyalakannya.

## Nyalakan

1. Di aplikasi desktop, buka **Pengaturan → Lanjutan → Pakai komputer ini untuk bot**.
2. Ketuk **Pakai komputer ini untuk bot** untuk memasangkan komputer ini dengan akunmu. Komputer ini tercantum dengan namanya sendiri (misalnya **Olivers iMac**), yang bisa kamu ubah.
3. Di bagian **Yang boleh dilakukan bot**, nyalakan hanya kemampuan yang kamu inginkan (lihat di bawah).
4. Di bagian **Folder bersama**, ketuk **Tambah folder** dan pilih setiap folder yang boleh dijangkau bot.
5. Di bagian **Bot yang diizinkan**, centang setiap bot yang boleh memakai komputer ini.

Tombol di bagian atas menyalakan atau mematikan seluruh fitur tanpa melepas pasangan. Statusnya menampilkan **Aktif: bot yang kamu izinkan bisa memakai komputer ini**, **Menghubungkan…**, **Tidak dapat menjangkau Casama; mencoba lagi**, atau **Nonaktif**.

Mengizinkan bot berarti meminjamkan komputer ini kepadanya. Bot tetap punya komputernya sendiri, dan komputer ini menjadi tempat kedua yang juga bisa ia pakai untuk bekerja. Menghapus centang bot akan mengambil kembali komputermu darinya. Komputer ini muncul di daftar komputermu sebagai **Perangkat ini**, dengan sistemnya (misalnya `macOS 26.2 · This device`) dan apa yang boleh dipakai bot di komputer ini.

## Tempat bot bekerja

Untuk setiap bot yang kamu izinkan, kamu memilih di mana bot itu bekerja untukmu. Pengaturan ini bernama **Bekerja di**:

- **Otomatis** (default): bot memilih untuk setiap langkah. Bot memakai komputernya sendiri kecuali tugasnya butuh komputermu: file dan proyek lokalmu, aplikasimu, atau hal-hal yang sudah kamu masuki di komputermu. Menjelajah web, riset, pekerjaan sementara, dan apa pun yang diinstalnya tetap di komputernya sendiri.
- **Hanya komputer bot**: komputermu tidak dipakai sama sekali.
- **Hanya komputer saya**: semuanya terjadi di komputermu, jadi komputermu harus menyala. File yang kamu lampirkan di chat tetap dikirim ke komputer bot sendiri, dan bot membacanya dari sana.

Untuk mengubahnya, buka panel komputer bot dari chat-nya. Saat bot boleh bekerja di komputermu, bilah di bagian atas panel menampilkan komputer yang sedang kamu lihat dan **Bekerja di**. Ketuk untuk mengalihkan panel antara komputer bot dan komputermu (setiap komputermu menunjukkan apakah sedang online). Daftar yang sama diakhiri dengan **Bekerja di**. Kamu juga bisa mengubahnya di profil bot, di baris **Komputermu** di bagian **Komputer**. Mengalihkan komputer yang ditampilkan panel hanya mengubah apa yang kamu lihat. **Bekerja di** yang menentukan di mana bot bekerja.

### Lihat di mana sebuah langkah terjadi

Di chat, langkah yang dilakukan di komputermu membawa tag kecil dengan nama komputer itu. Langkah di komputer bot sendiri tidak punya tag. Persetujuan untuk sesuatu di komputermu menyebutkan nama komputer di judulnya, misalnya "Jalankan perintah di MacBook Pro milik Oliver".

### Path dan menyalin file

Kalau bot menyebut path yang ada di tempat lain, langkah itu ditolak dan bot diberi tahu di tempat mana path itu berada. Bot lalu mencoba lagi dengan cara yang benar. Kamu tidak perlu melakukan apa-apa.

Bot bisa menyalin satu file atau folder antara komputernya dan komputermu, hingga 50 MB (dan 500 file untuk folder). Menyalin file dari komputermu adalah satu-satunya cara file-mu keluar dari komputermu lewat alat, jadi tindakan ini bertanya dulu untuk bot yang diatur ke **Tanya sebelum bertindak**, dan untuk bot dengan pengaturan default begitu bot sudah membaca konten luar (halaman web, email) di chat itu.

### Saat komputermu mati

Di **Otomatis**, bot melanjutkan dengan komputernya sendiri dan memberitahumu apa yang harus menunggu. Tidak ada yang tampak rusak. Di **Hanya komputer saya**, kamu mendapat pemberitahuan "komputermu sedang offline". Komputermu sendiri tidak pernah memakai jam komputer paketmu.

### Jaga tetap aktif, bahkan saat laptop ditutup

Komputer yang sedang tidur sama saja dengan mati bagi bot. Di **Pengaturan → Gunakan komputer ini untuk bot → Jaga komputer ini tetap aktif**, pilih:

- **Mati** (bawaan): komputermu tidur seperti biasa.
- **Tersambung daya**: komputer tidak tidur sendiri selama tersambung daya. Layar tetap bisa mati. Menutup laptop tetap membuatnya tidur.
- **Laptop ditutup** (laptop): komputer tetap bekerja walau laptop ditutup, selama tersambung daya.

Ini hanya berlaku selama **Gunakan komputer ini** (atau server Casama di komputer ini) aktif, dan hanya saat memakai daya listrik: cabut kabelnya dan komputer tidur seperti biasa. Tutup Casama dan semuanya kembali normal.

- **Mac:** saat pertama kali kamu memilih **Laptop ditutup**, macOS meminta kamu mengizinkan helper Casama di **Pengaturan Sistem → Umum → Item Login**. Helper hanya menonaktifkan mode tidur selama Casama berjalan, Mac tersambung daya, dan suhunya tidak terlalu panas. Versi Mac App Store tidak bisa memakai Mac-mu untuk bot, jadi pengaturan ini tidak ada di sana.
- **Windows:** Casama mengubah nilai rencana daya saat tersambung daya (tidur setelah, hibernasi setelah, aksi saat laptop ditutup) dan mengembalikan nilai milikmu ketika selesai.
- **Linux:** Casama meminta systemd agar tidak masuk mode tidur, termasuk saat laptop ditutup, selama Casama berjalan.

Simpan laptop yang tertutup di tempat yang tetap sejuk, bukan di dalam tas.

### Bot yang sebelumnya ada di komputermu

Bot yang dipindahkan ke komputermu sebelum pembaruan ini sudah kembali ke komputernya sendiri, di **Otomatis**, dan tetap diizinkan di komputermu. Bot memberitahumu sekali di chat-nya. File yang dibuatnya di komputermu tetap ada, dan file di komputernya sendiri bisa dijangkau lagi.

### Jam komputer

Bot di **Otomatis** menyalakan komputernya sendiri saat butuh, dan itu memakai jam komputer (paket Gratis punya 5 jam per bulan). **Hanya komputer saya** menghindari hal itu. Di server host mandiri tanpa komputer cloud, komputermu adalah satu-satunya tempat yang dimiliki bot, jadi bot berperilaku seperti **Hanya komputer saya**.

### Di aplikasi

Dari perangkatmu yang mana pun, panel komputer menampilkan **Terhubung** atau **Offline**, bukan aktif atau tidur. Selama terhubung, kamu melihat tangkapan layar yang diperbarui setiap 5 detik, dan **File** untuk folder bersamamu. Kamu bisa membuka, memutar, dan melihat daftar file di sana sendiri, tanpa bot; mengubah file tetap butuh bot yang kamu izinkan. Panel hanya menawarkan apa yang berfungsi di komputermu sendiri, jadi tidak ada tampilan langsung, terminal, titik pemulihan, atau mode tidur. Saat offline, panel memintamu membuka Casama di komputer itu dan menyalakan pengaturannya.

Untuk berhenti selamanya, ketuk **Berhenti memakai komputer ini dan putuskan pemasangan** di bagian bawah layar.

::: tip
Aplikasi harus berjalan dan online agar bot bisa menjangkau komputermu. Komputermu tidak pernah tidur seperti komputer terisolasi. Saat offline, bot di **Otomatis** melanjutkan dengan komputernya sendiri, dan bot di **Hanya komputer saya** mendapat error yang jelas.
:::

## Kemampuan

Setiap kemampuan mati sampai kamu menyetujuinya.

| Kemampuan | Yang bisa dilakukan bot |
| --- | --- |
| **Jalankan perintah (di dalam folder bersama)** | Menjalankan perintah shell. Folder kerja harus berada di dalam folder bersama. |
| **Baca dan edit file di folder bersama** | Membaca, menulis, dan mencari file, hanya di dalam folder bersama. |
| **Pakai browser (miliknya sendiri, terpisah dari milikmu)** | Menjalankan sesi browser miliknya sendiri di komputermu. Bot tidak pernah menyentuh sesi browsermu yang lain. Lihat [Menjelajah web](#browsing). |
| **Pakai aplikasi desktop** | Membuka dan mengoperasikan aplikasi di desktopmu. |
| **Alat lokal (MCP)** | Memanggil server MCP yang kamu tambahkan di komputer ini. |
| **Pesan (iMessage)** | Khusus Mac. Membaca dan mengirim iMessage untuk aplikasi chat iMessage yang terhubung. |

Tindakan berisiko tinggi di komputermu sendiri, seperti menghapus file di luar ruang kerja bot, meminta persetujuanmu di **Tanya sebelum bertindak** dan **Tanya untuk tindakan berisiko**. Tindakan itu berjalan tanpa bertanya saat bot diatur ke **Bertindak sendiri**, saat kamu mengetuk **Selalu izinkan** untuk alat itu, atau saat ruang kerja menyalakan [akses penuh](/guide/autonomy#full-access).

## Menjelajah web

Secara default, bot menjelajah web di komputernya sendiri. Chrome-mu sendiri (Casama untuk Chrome) tidak berubah. Browser terpisah di komputermu, yang ada di balik **Pakai browser**, hanya dipakai saat:

- bot memintanya secara spesifik, misalnya untuk situs yang memblokir komputernya sendiri, atau
- halaman hanya disajikan oleh komputermu (alamat seperti `localhost:3000`, atau alamat di jaringan rumahmu) dan bot sudah bekerja di komputermu di chat itu, misalnya setelah menjalankan dev server di sana.

Dengan **Hanya komputer saya**, semua aktivitas menjelajah web terjadi di browser terpisah di komputermu itu.

## Folder bersama

Bot hanya bisa menjangkau folder yang kamu bagikan. Path file dan folder kerja diperiksa terhadap folder itu, dengan symbolic link diurai, jadi sebuah link tidak bisa mengarahkan bot ke luar folder bersama. Hapus folder dengan **x** di sebelahnya.

## Overlay dan Hentikan

Selama bot bertindak di komputermu, sebuah bilah tetap berada di atas jendela-jendelamu: "{bot} is working on this computer: {action}". Ketuk **Hentikan** untuk langsung membatalkan eksekusi bot itu. Hanya chat milikmu sendiri yang menjangkau komputermu: chat rekan tim dengan bot yang sama tidak pernah menjangkaunya. Ikon tray (Windows dan Linux) menampilkan setiap bot yang sedang bekerja, dengan **Hentikan**, **Izinkan**, dan **Tolak** (lihat [Windows dan Linux: tray](/guide/notch#windows-and-linux-the-tray)). Di Mac, notch dan bilah menu yang menampilkannya: lihat [Bot di notch dan bilah menu](/guide/notch).

## Server MCP lokal

Bot bisa memakai server MCP yang berjalan di komputermu, seperti alat untuk aplikasi desain atau coding agent, tanpa mengeksposnya ke internet. Token dan nilai environment tetap di komputermu.

1. Nyalakan **Alat lokal (MCP)** di bagian **Yang boleh dilakukan bot**.
2. Di bagian **Alat lokal (MCP)**, ketuk **Tambah server MCP lokal**.
3. Masukkan **Nama**, lalu pilih cara menjangkau server:
   - **Perintah**: **Perintah** yang menjalankannya, misalnya `npx -y @example/mcp-server`. Kamu bisa memilih **Folder kerja (opsional)** di dalam folder bersama dan menambahkan nilai **Lingkungan**, satu `KEY=value` per baris.
   - **Alamat**: **Alamat** seperti `http://127.0.0.1:3845/mcp`, lalu cara server itu masuk (lihat di bawah).
4. Ketuk **Tambah server MCP lokal**.

### Masuk ke sebuah alamat

Di bagian **Masuk**, pilih apa yang diminta server:

- **Tidak ada**: server tidak butuh apa pun.
- **Token**: tempelkan token. Token dikirim sebagai `Authorization: Bearer <token>`.
- **Header**: nama dan nilai header, seperti `X-API-Key`.
- **Browser**: Casama membuka browsermu agar kamu bisa masuk dan menyetujuinya, seperti cara kerja T3 Code dan banyak server yang di-hosting. Casama memperbarui proses masuk dengan sendirinya. Kalau habis masa berlakunya, barisnya menampilkan **Perlu masuk** dan bot yang mencoba server itu menampilkan kartu di chat. Ketuk **Masuk** di baris itu, atau di kartu di komputer ini.

Token, nilai header, dan proses masuk tetap berada di penyimpanan aman aplikasi di komputer ini. Ruang kerjamu hanya tahu jenis proses masuk yang dipakai server.

### Alamat di jaringanmu

Alamat di komputer ini (`127.0.0.1`, `localhost`, `::1`) langsung berfungsi. Kamu juga bisa menambahkan server di tempat lain di jaringanmu, seperti `http://192.168.1.20:8080/mcp`, atau alamat `https` di mana saja. Formulir memperingatkanmu dulu: bot yang bisa memakai komputer ini kemudian bisa menjangkau server itu melaluinya. `http` biasa hanya diterima untuk alamat jaringan lokal.

Server yang hanya mendukung transport HTTP+SSE yang lebih lama (sering dengan alamat yang diakhiri `/sse`) juga berfungsi.

### Tambahkan dari aplikasi lain

Ketuk ikon unduh (**Tambahkan dari aplikasi lain**) di sebelah **Tambah** untuk menemukan server yang sudah kamu siapkan di T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex, atau Windsurf. Pilih yang ingin ditambahkan. Kalau pengaturan itu hanya merujuk ke sebuah nilai, seperti `${GITHUB_TOKEN}`, dan nilainya belum diatur, ketik nilainya. Server di internet tidak dipilih secara default: biasanya lebih baik dijadikan koneksi ruang kerja. T3 Code ditambahkan dengan masuk lewat browser, dan kalau alamatnya berubah, Casama mengikutinya.

### Pertanyaan dari server

Beberapa server menanyakan sesuatu di tengah tugas, seperti environment mana yang akan dipakai untuk deploy. Pertanyaan itu muncul sebagai kartu di chat dengan formulir dari server. **Kirim** jawabanmu atau **Tolak**. Panggilan bot menunggu hingga 10 menit; setelah itu, atau kalau eksekusi berhenti, pertanyaannya ditutup. Hanya orang yang memulai chat atau admin ruang kerja yang bisa menjawab. Jawabanmu dikirim ke server dan tidak disimpan. Ini juga berlaku untuk koneksi MCP yang di-hosting.

Cara kerjanya:

- Server berbasis perintah dimulai saat pertama kali bot memakainya dan berhenti setelah 10 menit tidak dipakai.
- Server baru dipasang ke bot yang diizinkan di komputer ini. Hanya kamu yang bisa memasangnya ke bot lain.
- Server berfungsi sama di komputer mana pun bot diatur untuk bekerja.
- Perintahnya terlihat oleh ruang kerjamu. Nilai environment disimpan di penyimpanan aman aplikasi dan tidak pernah keluar dari komputermu.
- Satu panggilan bisa berjalan hingga 30 menit secara default dan tetap hidup selama server melaporkan progres. Progres muncul di linimasa bot, dan membatalkan eksekusi juga membatalkan panggilan.
- Kalau komputermu offline, bot mendapat error yang jelas dan server tetap terhubung untuk berikutnya.
- Bot bisa memakai server MCP lokal dari perangkat mana pun, termasuk ponsel dan web, selama komputer ini online. Menambahkan server hanya bisa dilakukan di aplikasi desktop.

Untuk server MCP yang di-hosting dan menghubungkan aplikasi AI ke Casama, lihat [MCP](/guide/mcp).

## Coding agent

Bagian **Coding agent** menampilkan coding agent yang ditemukan aplikasi di komputer ini: Claude Code (`claude`), Codex (`codex`), agent command-line Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`), dan agent lain di daftar Casama, yang berasal dari server, jadi agent baru muncul tanpa pembaruan aplikasi. Bot bisa menyerahkan tugas coding ke agent itu, dan agent berjalan dengan akunmu sendiri di folder bersamamu.

Coding agent berjalan sebagai perintah, jadi butuh **Jalankan perintah** aktif. Kalau mati, ketuk **Aktifkan** di bagian ini. Agent dengan **Izinkan** di sebelahnya belum pernah berjalan di komputer ini: ketuk sekali dan bot bisa menyerahkan tugas kepadanya.

**Tambah milikmu sendiri** menambahkan agent yang tidak tercantum di Casama: nama, perintah dengan `{task}`, cara membaca jawabannya, dan batas waktu, dengan **Uji** yang memintanya membalas "pong". Agent milikmu sendiri menampilkan label **Milikmu**, hanya berjalan di komputer ini dan hanya untukmu, dan tidak ada orang lain di ruang kerja yang bisa melihat atau mengubahnya. Lihat [Coding agent](/guide/coding-agents).

## Konteks desktop di Tanya cepat

Tekan Cmd+Shift+K di macOS atau Ctrl+Shift+K di Windows dan Linux untuk membuka **Tanya cepat** dari mana saja. Tepat sebelum jendela Casama muncul ke depan, aplikasi membaca apa yang sedang kamu lihat:

- aplikasi dan judul jendela yang ada di depan,
- teks yang kamu pilih (**Teks terpilih**),
- judul dan alamat tab browser saat ini.

Setiap bagian muncul sebagai chip yang bisa kamu matikan sebelum mengirim. Bagian yang kamu pertahankan ditambahkan setelah pesanmu. Ketuk **Tambahkan tangkapan layar** untuk menyertakan gambar layarmu; jendela Casama menyingkir saat gambar diambil, dan gambarnya diunggah ke komputer bot seperti lampiran chat.

Konteks hanya dibaca saat kamu menekan pintasan dan dipakai sekali. Alat atau izin yang tidak ada berarti konteksnya lebih sedikit, bukan error.

| Platform | Sumber bacaannya |
| --- | --- |
| macOS | System Events untuk aplikasi dan jendela, pilihan dari Aksesibilitas, serta Chrome, Arc, Brave, Edge, Vivaldi, Opera, atau Safari untuk tab |
| Windows | Jendela di latar depan, dan UI Automation untuk pilihan |
| Linux | `xdotool` dan primary selection |

Di macOS, pilihan dan judul jendela butuh izin Aksesibilitas, tab browser butuh izin untuk mengendalikan browser (Otomasi), dan tangkapan layar butuh izin Perekaman Layar.

## Menyalakan izin

Saat bot butuh izin yang belum kamu nyalakan, seperti Aksesibilitas atau Perekaman Layar di Mac, bot menampilkan kartu di chat dengan tombol untuk masing-masing izin. Ketuk tombol dan Casama menampilkan permintaan sistem, atau membuka halaman persis di Pengaturan Sistem yang berisi tombolnya. Kamu selalu menyalakan tombol itu sendiri; tidak ada yang bisa menyalakan izin untukmu. Setiap baris berubah menjadi Aktif begitu komputer mendeteksi perubahannya. Perekaman Layar berlaku setelah Casama dimulai ulang, jadi barisnya menawarkan tombol Mulai ulang. Saat semuanya aktif, Lanjutkan memberi tahu bot untuk melanjutkan.

Kartu ini berfungsi dari perangkatmu yang mana pun: ketuk di ponselmu dan halamannya terbuka di Mac-mu. Nanti saja menghentikan bot itu meminta izin yang sama di komputer itu selama sehari. Kamu bisa melihat dan mengubah setiap izin untuk perangkat yang sedang kamu pakai di Pengaturan → Izin.

## Cari file di komputermu

Saat bot bekerja di komputermu, bot bisa mencari file, hanya di dalam folder bersamamu. Bot memakai Spotlight di macOS, indeks Windows Search di Windows, dan `locate` (atau `find`) di Linux. Hasilnya disaring lagi ke folder bersamamu di server sebelum bot melihatnya.

## Folder yang dipantau dan aktivitas

Dua fitur terkait ada di **Pengaturan → Lanjutan → Koneksi perangkat**:

- **Folder yang dipantau**: file baru di folder yang kamu pilih bisa memulai rutinitas, seperti "arsipkan PDF baru di Downloads". Aplikasi menunggu sampai ukuran file berhenti bertambah dan melewati unduhan yang belum selesai serta file tersembunyi. Hanya nama folder dan file yang dibagikan. Lihat [Rutinitas](/guide/routines#device-triggers).
- **Aktivitas komputer** (mati secara default): ringkasan per jam tentang aplikasi yang kamu pakai dan berapa lama, untuk rekap akhir hari dan pelacakan waktu. Ringkasan ini tidak pernah menyertakan pilihan teks, tangkapan layar, atau ketikan. Lihat [Perangkat](/guide/devices).

## iMessage

iMessage tidak punya API bot, jadi Mac-mu sendiri yang mengerjakannya.

1. Di Mac-mu, di **Pengaturan → Lanjutan → Pakai komputer ini untuk bot**, nyalakan **Pesan (iMessage)**.
2. Berikan Akses Disk Penuh ke Casama di Pengaturan Sistem macOS, agar Casama bisa membaca riwayat Pesan-mu.
3. Hubungkan aplikasi chat iMessage di bot. Lihat [Aplikasi chat](/guide/chat-apps).

Casama memeriksa pesan baru setiap menit melalui Mac-mu dan mengirim balasan dengan AppleScript. Pemeriksaan pertama hanya mencatat titik awal, jadi pesan lama tidak pernah dijawab. Hanya pemilik Mac yang bisa menghubungkannya, dan hanya untuk bot yang diizinkan di Mac itu.

## Batasan

- Komputermu sendiri tidak punya tampilan langsung, terminal, titik simpan, atau mode tidur. Semua itu butuh komputer terisolasi.
- iMessage hanya teks (tanpa lampiran atau gambar), dan chat grup tidak didukung.
- Coding agent dan server MCP lokal butuh aplikasi desktop berjalan dan online. Dengan **Hanya komputer bot**, coding agent di komputermu juga tidak dipakai.
- Di Mac, fitur ini butuh aplikasi dari [casama.ai/download](https://casama.ai/download). Versi Mac App Store berjalan di sandbox Apple, yang tidak mengizinkan menjalankan perintah atau memulai browser di luar aplikasi, jadi versi itu tidak bisa meminjamkan Mac-mu ke bot. Lihat [aplikasi Mac mana yang perlu diunduh](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Belum tersedia: tab browser Windows di konteks Tanya cepat, serta Kalender dan Pengingat macOS.

## Terkait

- [Komputer](/guide/computers)
- [Coding agent](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Aplikasi chat](/guide/chat-apps)
- [Perangkat](/guide/devices)
