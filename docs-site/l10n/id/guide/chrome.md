# Casama untuk Chrome

Casama untuk Chrome menghubungkan browsermu ke bot Casama-mu. Tanyakan ke bot tentang halaman yang sedang kamu buka, kirimkan hal untuk disimpan atau dikerjakan, dan jawab kebutuhan botmu tanpa membuka aplikasi. Ekstensi ini berfungsi di Chrome, dan di browser yang menginstal dari Chrome Web Store (Brave, Arc, Vivaldi, Opera). Ekstensi ini juga tersedia untuk [Edge dan Firefox](#edge-and-firefox).

Ekstensi ini membaca halaman hanya saat kamu memintanya: saat kamu memulai pesan tentang halaman itu, menyalakan chip, memakai menunya atau pintasan, atau menyimpannya. Berpindah tab hanya memperbarui chip dengan alamat dan judul tab baru. Tidak ada yang dibaca di latar belakang, dan tidak ada yang keluar dari browsermu sampai kamu mengirim atau menyimpan.

## Instal dan masuk

1. Instal **Casama** dari [Chrome Web Store](https://casama.ai/get/chrome) (atau [Edge Add-ons](https://casama.ai/get/edge) di Microsoft Edge), lalu sematkan ke toolbar dari menu kepingan puzzle.
2. Pengaturan ekstensi terbuka. Baca apa yang dikirimnya lalu ketuk **Setuju dan lanjutkan**.
3. Pilih di mana ekstensi boleh membaca halaman (lihat [Akses situs](#site-access)). **Di semua situs** direkomendasikan.
4. Masuk dengan salah satu dari tiga cara:
   - **Dengan aplikasi web**: di [app.casama.ai](https://app.casama.ai), buka **Masuk di perangkat lain** dan ketuk **Hubungkan Chrome**. Aplikasi web menyerahkan proses masuk ke ekstensi.
   - **Dengan tautan masuk**: di aplikasi, ketuk **Masuk di perangkat lain**, salin tautannya, dan tempelkan ke ekstensi.
   - **Dengan kode lewat email**: ketik alamat emailmu, lalu kode enam digitnya.

Untuk memakai server host mandiri, ketuk **Ubah** di sebelah server sebelum masuk dan masukkan alamatnya. Kamu bisa menambahkan akun dan server lain nanti dari menu **Akun**, dan berganti ruang kerja di sana juga.

## Panel samping

Klik tombol Casama di toolbar, atau tekan <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, untuk membuka panel samping. Panel ini punya empat tab.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Pilih bot atau chat grup dan percakapan di bagian atas, ketik, lalu tekan <kbd>Enter</kbd>. Kamu juga bisa berganti ruang kerja langsung dari header panel. Balasan mengalir masuk dengan linimasa alat yang bisa diciutkan (termasuk tempat komputer mana yang dipakai bot), kartu data yang kaya dan diperbarui langsung (cuaca, penerbangan dengan pantauan harga, penginapan, produk, paket kiriman, grafik, tabel, daftar periksa, pesanan, dan lainnya), serta kartu Ambil alih / Bagikan info masuk, rahasia, dan MCP-di-chat langsung di dalam chat. **Hentikan** mengakhiri balasan. Di bawah balasan, **Salin** menyalinnya, **Bacakan** memutarnya (dengan tombol Hentikan), dan kamu bisa **Edit**, **Buat ulang**, **Branch**, **Hapus**, atau **Laporkan** pesan. Arahkan kursor ke pesan dan klik ikon senyum untuk memberi reaksi dengan salah satu dari enam emoji; klik chip reaksi untuk menambahkannya, atau milikmu untuk menariknya kembali (lihat [Reaksi](/guide/chat#reactions)). Selama bot memakai layar komputer cloud, **Kartu layar** yang bisa diciutkan dengan kursor bot beranimasi muncul di atas chat.

Di atas kotak, chip menunjukkan apa yang ikut dengan pesanmu:

| Chip | Yang dikirimnya | Aktif secara default |
|---|---|---|
| **Halaman** | Alamat dan judul tab | Ya |
| **Pilihan** | Teks yang kamu pilih, hingga 8.000 karakter | Ya |
| **Teks halaman** | Teks halaman yang bisa dibaca, hingga 60.000 karakter. Di PDF, chip ini menjadi **Teks PDF**; di video YouTube, menjadi **Transkrip**, dengan posisimu di video | Tidak |
| **Tangkapan layar** | Apa yang terlihat di tab | Tidak |

Ketuk chip untuk menyalakan atau mematikannya untuk pesan ini; ubah default-nya di Pengaturan. Begitu kamu mulai menulis, setiap chip menampilkan ukurannya, karena halaman panjang berarti banyak yang harus dibaca bot dan memakai lebih banyak kredit. Chip pilihan juga muncul saat itu, kalau kamu sudah memilih sesuatu.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Tambahkan file dengan **Lampirkan**, dengan menempelkan gambar, atau dengan menjatuhkan file atau gambar dari halaman ke panel. **Wilayah** memungkinkanmu menyeret kotak di atas halaman untuk mengirim bagian itu saja. **Mikrofon** menuliskan apa yang kamu ucapkan (Pengaturan meminta izin mikrofon sekali).

Di bawah setiap pesan yang kamu kirim, **Yang dikirim** menampilkan persis apa yang ikut bersamanya, dan menautkan ke linimasa eksekusinya di aplikasi.

Lainnya di kotak:

- Ketik **/** untuk [perintah halaman](#page-commands) dan keahlian bot; pilih salah satu untuk mengisi kotak.
- Ketik **@** untuk menyebut aplikasi terhubung (`@App`), bot (`@Bot` di chat grup), atau menambahkan tab atau grup tab lain yang terbuka ke pesan. Chrome meminta izin sekali agar Casama bisa melihat judul tab-tabmu; sebuah tab hanya dibaca saat kamu memilihnya.
- **Tunjuk** memungkinkanmu mengklik tabel, tombol, atau bagian halaman untuk berarti "yang ini".
- Saat kamu sudah memilih teks dan model AI bawaan Chrome ada di komputermu, **Di komputer ini** menawarkan Ringkas, Jelaskan, dan Terjemahkan. Jawabannya dibuat di komputermu dan tidak ada yang dikirim. Tanpa model itu, opsi ini tidak muncul.
- **Kirim lebih sedikit dari halaman panjang** (aktif secara default di Pengaturan) memangkas halaman panjang, di komputermu, menjadi bagian-bagian yang cocok dengan pertanyaanmu sebelum dikirim. "Yang dikirim" memberi tahu saat hal ini dilakukan.

**Panggilan** di bagian atas memulai panggilan langsung dengan bot selagi kamu melihat halaman. Bot mengetahui alamat dan judul halaman (saat chip Halaman aktif), dan apa yang dibicarakan disimpan ke percakapan saat kamu menutup panggilan.

Saat kamu kembali ke halaman yang pernah kamu bahas di chat atau kamu sorot, **Halaman ini sebelumnya** akan memberitahumu. Ketuk **Tampilkan** untuk melihat daftar chat dan sorotan itu; baru saat itulah panel bertanya ke servermu.

### Kotak masuk

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Saring berdasarkan **Semua**, **Perlu kamu**, **Ringkasan**, atau **Pembaruan**. Ringkasan hari ini ada di paling atas, diikuti semua yang menunggumu: permintaan ambil alih (dengan **Bagikan info masuk**), langkah yang menunggu persetujuan (dengan pratinjau argumen yang disamarkan dan badge tempat komputer — **Setujui**, **Tolak**, atau **Selalu izinkan**), rahasia yang diminta bot, usulan keahlian, saran (dengan masa berlaku dan **Jangan sarankan lagi**), pembaruan dengan status dibaca, dan eksekusi yang sedang berjalan dengan **Hentikan**. Badge tombol toolbar menghitung apa yang menunggu.

### Pustaka

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Simpan halaman ke [Pustaka](/guide/library) sebagai **Markdown**, **PDF**, atau **Tangkapan layar**, ke dalam proyek kalau kamu memilihnya. PDF adalah salinan teks halaman yang bersih dan mudah dibaca; gambar tetap berupa tautan. Jelajahi kreasimu dengan pencarian, saringan jenis (**Gambar**, **Dokumen**, **Catatan**, **File**), thumbnail sampul, hapus, dan tugas terbuka yang bisa kamu centang langsung. Di bawahnya, kirim halaman ke bot: **Tambahkan halaman ke pengetahuan**, **Tambahkan seluruh situs**, atau **Buat tugas**. Simpanan yang dibuat saat kamu offline akan menunggu dan dikirim begitu kamu kembali online.

### Lainnya

**Halaman ini:** **Terjemahkan halaman** (langsung di tempat, di komputermu, kalau Chrome bisa; kalau tidak, bot menerjemahkannya di chat), **Bacakan halaman** dengan suara komputermu, **Pantau bagian halaman ini** (klik bagiannya, seperti harga, dan bot memberitahumu saat bagian itu berubah; servermu memeriksa halaman publik, tanpa cookie-mu, jadi halaman yang butuh masuk tidak bisa dipantau dengan cara ini; pemantau berhenti sendiri setelah 90 hari, kamu bisa menyimpan hingga 25 sekaligus, dan kamu bisa menjeda atau menghentikan yang kamu buat dari pemantau bot), **Bacakan untukku nanti** (bot merangkumnya di ringkasan berikutnya), dan **Kirim tab-tab ini** (grup tab tempatmu berada, atau tab di jendela ini, ikut dengan pesan berikutnya).

Di bawahnya: cari percakapanmu, jalankan atau jeda rutinitas, tonton komputer cloud bot (**Tampilan langsung**: **Tonton** di sini, **Pop out** ke jendela kecil dengan video WebRTC langsung opsional di komputer desktop, atau **Ambil alih di Casama**), lihat kreditmu, hitung mundur batas harian, **Gunakan isi ulang** sekali klik, jam komputer, dan kunci penyedia sendiri yang terhubung, serta buka Pengaturan.

**Rekam** di kotak chat merekam tab yang sedang kamu buka, beserta suaranya, hingga dua menit (tekan lagi untuk berhenti). Chrome menunjukkan bahwa tab sedang dibagikan selama merekam; videonya ikut dengan pesan berikutnya. Menutup panel akan menghentikannya.

## Di halaman

Dengan akses situs di semua situs atau di situs yang kamu pilih, Casama bisa menambahkan beberapa hal ke halaman. Masing-masing punya tombolnya sendiri di Pengaturan, di bagian **Di halaman**, dan tidak satu pun membaca apa-apa sampai kamu mengetuknya.

- **Bilah pilihan** (mati sampai kamu menyalakannya): pilih teks dan bilah kecil menawarkan Tanya, Jelaskan, Ringkas, Terjemahkan, Sorot, dan perintah halaman pertamamu.
- **Tombol tulis** (mati sampai kamu menyalakannya): di kotak teks, tombol bulat **C** menawarkan Draf, Tulis ulang, Persingkat, dan Balas dengan gaya saya. Teks bot dimasukkan ke kotak agar kamu periksa dan kirim sendiri. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> di kotak teks melakukan hal yang sama.
- **Pembantu situs**: di video YouTube (ringkasan, bab), utas Gmail (ringkasan, draf balasan), pull request dan issue GitHub (ringkasan, catatan tinjauan), hasil pencarian (jawaban), utas panjang di X, LinkedIn, dan Reddit, serta halaman belanja (bandingkan, pantau harga). Kalau situs mengubah halamannya sehingga pembantu tidak bisa menemukan tempatnya, pembantu menyembunyikan dirinya sendiri.
- **Sorotan**: **Sorot** di bilah pilihan menyimpan teksnya. Sorotan muncul lagi di kunjungan berikutnya, dan botmu bisa menemukannya saat kamu bertanya tentang sesuatu yang pernah kamu baca.

## Perintah halaman

Prompt tersimpan yang kamu jalankan dengan **/** di panel, seperti "tldr: Ringkas halaman ini dalam tiga poin untuk timku". Tambahkan dan hapus di Pengaturan, di bagian **Perintah halaman**. Prompt ini disimpan di akunmu, jadi setiap browser tempat kamu masuk memilikinya.

Menu klik kanan juga punya **Kirim file dari tautan ini ke komputer bot** (hanya file publik, ke komputer milik bot itu), **Bacakan untukku (di ringkasan berikutnya)**, dan **Pantau perubahan di bagian halaman ini**.

## Klik kanan, pintasan, dan bilah alamat

Klik kanan pada pilihan, tautan, gambar, atau halaman untuk tindakan **Casama**: tanya, jelaskan, ringkas, terjemahkan, atau tulis ulang pilihan; ingat; simpan catatan, tautan, gambar, atau halaman ke Pustaka; tambahkan halaman ke pengetahuan bot; buat tugas.

| Pintasan | Fungsinya |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Buka panel samping |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Tanya tentang pilihan |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Ambil tangkapan layar sebagian halaman |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Simpan halaman ke Pustaka |

Ubah di `chrome://extensions/shortcuts`.

Di bilah alamat, ketik `ca`, spasi, lalu pertanyaanmu untuk bertanya ke bot yang terakhir kamu pakai.

## Notifikasi

Saat bot membutuhkanmu atau selesai, Chrome menampilkan notifikasi. Persetujuan punya tombol **Setujui** dan **Tolak** langsung di notifikasinya; klik di bagian lain untuk membuka panel. Matikan notifikasi di Pengaturan ekstensi. Browsermu muncul di daftar perangkat di Pengaturan, tempat **Keluar di semua perangkat** mengeluarkan semua browser dan perangkat sekaligus.

## Akses situs

Chrome hanya mengizinkan ekstensi membaca tab dengan izinmu. Pilih salah satu di Pengaturan:

- **Di semua situs** (direkomendasikan): panel mengikutimu dari tab ke tab dan bisa membaca tab yang sedang kamu buka saat kamu memintanya.
- **Di situs yang kamu pilih**: sama, tapi hanya di situs yang kamu daftarkan.
- **Saat kamu mengklik**: ekstensi hanya bisa membaca tab setelah kamu mengklik tombolnya, atau memakai menunya atau pintasan di sana. Saat tidak bisa, panel menampilkan **Izinkan di situs ini**.

Apa pun pilihanmu, ekstensi hanya membaca saat kamu memintanya.

## Halaman yang tidak pernah dibacanya

- Halaman milik Casama sendiri, termasuk alamat servermu sendiri kalau kamu memakai host mandiri.
- Halaman apa pun yang punya kolom kata sandi atau kartu. Tangkapan layar dan penyimpanan juga melewatinya.
- Situs perbankan dan pembayaran, kesehatan, pengelola kata sandi, dan identitas pemerintah, secara default.
- Situs di **daftar larangan**-mu di Pengaturan, satu per baris.

Di situs-situs itu, chip menjelaskan kenapa tidak ada yang dikirim.

## Privasi

Apa yang kamu kirim menjadi bagian dari percakapan di server Casama-mu, seperti pesan lainnya. Ekstensi menyimpan status masuk dan pengaturanmu hanya di browser ini dan tidak pernah menyinkronkannya ke komputermu yang lain. Lihat [Privasi dan keamanan](/guide/privacy) dan [kebijakan privasi](https://casama.ai/privacy#chrome).

## Bot di browsermu

Bot yang kamu pilih bisa membuka halaman dan bertindak di browser ini, tempat kamu sudah masuk ke situs-situsmu, jadi bot tidak pernah butuh kata sandimu.

**Pasangkan.** Di panel, buka **Lainnya**, pilih bot di bagian **Browsermu**, lalu tekan **Izinkan bot memakai browser ini**. Browser lalu muncul di aplikasi di Pengaturan, Koneksi perangkat, tempat kamu juga bisa melepas pasangannya. Pemilik ruang kerja bisa mematikan fitur ini untuk semua orang di pengaturan ruang kerja.

**Browser mana yang dipakai bot.** Chat yang kamu mulai dari ekstensi memakai browsermu selama browser online; chat lain memakai komputer bot sendiri. Ucapkan "di browser saya" untuk meminta browsermu. Rutinitas atau pemantau halaman bisa diatur untuk memakai browsermu, dan menunggunya (atau memakai komputer bot) saat browser offline. Hanya orang yang membuat rutinitas yang bisa mengarahkannya ke browsernya sendiri: kalau orang lain mengeditnya, rutinitas kembali ke komputer bot. Pemantau halaman berjalan sendiri, jadi hanya membaca situs yang kamu atur ke **Selalu izinkan** dan tidak pernah bertanya.

**Yang kamu lihat.**

- Setiap bot bekerja di grup tabnya sendiri, dinamai sesuai bot itu, biasanya diciutkan selama kamu menjelajah. Bot hanya melihat tab di grup itu: seret tab ke dalam untuk membagikannya, seret keluar untuk mengambilnya kembali.
- Tab tempat bot bekerja punya bingkai berwarna dan banner dengan **Hentikan**.
- Chrome menampilkan bilah yang menyebutkan bahwa Casama mulai men-debug browser ini. Begitulah cara bot mengklik dan mengetik. Tombol **Batal**-nya juga menghentikan bot.
- Tab **Lainnya** di panel menampilkan langkah setiap bot selagi berjalan, dengan **Hentikan**.

**Mengambil alih.** Klik atau ketik di tab dan bot berhenti sejenak ("Kamu mengambil alih"). Tekan **Kembalikan** di banner atau panel saat kamu selesai.

**Yang bertanya dulu padamu.** Jendela Casama kecil (dan notifikasi) bertanya sebelum:

- bot memakai sebuah situs untuk pertama kalinya: **Izinkan sekali ini**, **Selalu izinkan**, atau **Tidak pernah**;
- klik yang mengirim, menghapus, menerbitkan, membagikan, atau masuk, atau tombol Enter di formulir yang melakukan hal itu;
- menekan Enter (atau Ctrl atau Cmd dengan Enter) di kotak teks selain kotak pencarian, karena kotak chat dan komentar mengirim dengan cara itu;
- mengetik teks yang dibacanya di satu situs ke situs lain;
- memasukkan file ke kolom unggahan di halaman.

Tidak ada jawaban dalam 5 menit dianggap tidak.

**Yang tidak pernah dilakukan bot.** Pembelian, perubahan kata sandi, kolom kata sandi, nomor kartu, dan kode sekali pakai diserahkan kepadamu: bot berhenti dan menyampaikan apa yang tersisa. Halaman milik Casama sendiri selalu dinonaktifkan, jadi bot tidak bisa menyetujui langkahnya sendiri. Situs perbankan dan pembayaran, kesehatan, pengelola kata sandi, dan identitas pemerintah juga dinonaktifkan; kamu bisa mengizinkan bot meminta izin untuk memakai suatu jenis situs di **Pengaturan**, di bagian **Browsermu**, tempat kamu juga mendaftarkan situs yang boleh dipakai bot tanpa bertanya dan situs yang tidak boleh dipakai sama sekali. Daftar laranganmu juga berlaku untuk bot. Teks yang disembunyikan halaman dari orang (tak terlihat, di luar halaman, sangat kecil) tidak disertakan dalam apa yang dibaca bot.

**Hal lain yang bisa dilakukannya.** Membaca halaman, mengisi formulir (dari Tentang kamu, memori, atau file), menyalin tabel ke CSV, mengunduh file dengan akunmu ke Pustaka, memasukkan file Pustaka ke kolom unggahan, menjawab dialog halaman, dan, untuk developer, membaca console dan permintaan jaringan tab.

**Menghentikan.** Salah satu dari ini langsung menghentikan pekerjaan bot di browsermu dan membatalkan tugasnya: **Hentikan** di banner, **Hentikan** di panel, **Batal** di Chrome, menutup grup tab bot, atau melepas pasangan. Kalau browser kehilangan koneksi, langkah yang sedang berjalan berakhir dan bot melanjutkan begitu koneksi kembali.

**Ajari dengan menunjukkan.** Di bagian **Browsermu**, pilih bot dan tekan **Ajari di tab ini**, lalu lakukan tugasnya sekali. Casama merekam halaman yang kamu buka berdasarkan alamatnya, apa yang kamu klik, dan apa yang kamu ketik (tidak pernah kata sandi), lalu menulis keahlian; **Simpan keahlian** menyimpannya. Langkah-langkahnya diputar ulang di browsermu tanpa model.

**Untuk administrator.** Kebijakan enterprise Chrome bisa mengatur `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites`, dan `ExtensionDisabled` untuk Casama untuk Chrome.

Injeksi prompt: halaman mungkin mencoba membujuk bot melakukan sesuatu. Permintaan izin di atas, filter teks tersembunyi, dan tempat yang diblokir membuat hal itu jauh lebih sulit, tapi tidak mustahil, jadi tetap awasi apa yang dilakukan bot di situs yang penting.

## Browser ini sebagai perangkat

Bot yang kamu izinkan bisa menanyakan beberapa hal ke browser ini dari mana saja: Telegram, ponselmu, rutinitas. Masing-masing mati sampai kamu menyalakannya di **Pengaturan**, di bagian **Browser ini sebagai perangkat**, dan saat itu Chrome akan meminta izinnya.

- **Tab di depan:** untuk "apa yang sedang saya lihat?". Alamatnya, judulnya, pilihanmu, dan, dengan akses situs, teksnya. Hanya dibaca saat bot bertanya, tidak pernah disimpan. Tanya cepat di aplikasi desktop di Windows dan Linux juga memakainya, untuk mengetahui tab mana yang sedang kamu buka.
- **Riwayat dan bookmark:** untuk "artikel yang saya baca minggu lalu". Hanya halaman yang cocok dengan pencarian yang dikirim, paling banyak 50; tidak pernah disimpan.
- **Mulai rutinitas:** rutinitas bisa dimulai saat kamu membuka situs yang disebutkannya, unduhan selesai, atau kamu menambahkan bookmark. Hanya peristiwa itu yang dikirim, dan hanya saat salah satu rutinitasmu dimulai dari peristiwa itu. Situs perbankan, kesehatan, pengelola kata sandi, dan identitas pemerintah, serta situs milik Casama sendiri, tidak pernah memulai rutinitas.
- **Rekap aktivitas:** menit per situs, per jam (hanya nama situs, tidak pernah halaman atau judul), untuk rekap akhir hari. Disimpan selama 30 hari.

Bot mana yang boleh bertanya ada di aplikasi di Pengaturan, Koneksi perangkat, tempat kamu bisa menghentikan bot bertanya. **Hanya model privat** mengirim apa yang dibagikan browser ini, dan konten halaman yang kamu kirim dari panel, hanya ke bot yang semua modelnya berjalan secara privat; kalau tidak, model bawaan Chrome menjawab di komputer ini kalau bisa ("Tidak ada yang dikirim"), atau tidak ada yang dikirim.

**Bawa bookmark-mu** memasukkan bookmark (dan daftar bacaan)-mu ke pengetahuan bot sebagai satu daftar judul dan alamat, sekali saja. Tidak ada yang disinkronkan setelah itu.

**Catatan rapat dari teks**, kalau ruang kerjamu punya fitur ini: di panggilan Google Meet, buka tab **Lainnya** di panel dan tekan **Buat catatan dari teks** setelah memberi tahu peserta lain (ada catatan untuk ditempelkan ke chat Meet). Banner tampil di layarmu selama fitur ini berjalan. Nyalakan teks di Meet dulu: catatan dibuat dari teks itu, dan tidak ada audio yang direkam. **Berhenti dan tulis catatan** mengirim transkrip ke bot; **Berhenti tanpa mengirim** tidak mengirim apa pun. Merekam ucapan orang lain mungkin butuh persetujuan mereka di tempatmu berada.

## Coding agent di browsermu

Saat bot menjalankan Claude Code atau Codex di komputermu dan browser ini sudah dipasangkan serta mengizinkan bot itu, coding agent bisa membuka halaman di browsermu untuk memeriksa hasil kerjanya, termasuk alamat lokal seperti `http://localhost:3000`. Coding agent bekerja di grup tab bot dengan aturan yang sama seperti bot: permintaan izin yang sama, situs yang diblokir, dan Hentikan. Aksesnya berakhir saat tugas bot berakhir.

## Edge dan Firefox

**Edge**: instal **Casama** dari [Edge Add-ons](https://casama.ai/get/edge). Ini ekstensi yang sama, dengan panel samping dan semua yang ada di halaman ini. Ada dua perbedaan: Edge tidak punya layanan push untuk ekstensi, jadi notifikasi persetujuan tiba dalam satu menit, bukan seketika, dan kabar lain (hasil rutinitas, pesan bot) muncul di panel dan badge toolbar tanpa notifikasi; dan jawaban cepat di komputermu memakai model bawaan Edge sendiri kalau Edge-mu punya.

**Firefox** (140 atau yang lebih baru): instal **Casama** dari Firefox Add-ons. Ekstensi ini mencakup bertanya tentang halaman, menyimpan, perintah halaman, menu klik kanan, pintasan, dan Kotak masuk. Ekstensi ini tidak punya [bot di browsermu](#bots-in-your-browser) (Firefox tidak punya antarmuka untuk itu), [browser ini sebagai perangkat](#this-browser-as-a-device), merekam tab, catatan rapat, atau pembantu [di halaman](#on-pages) (bilah pilihan, tombol tulis, pembantu situs, dan sorotan): Firefox tidak bisa menjauhkan status masuk ekstensi dari jangkauan skrip yang berjalan di halaman. Selain itu:

- Panelnya adalah sidebar Firefox. Tombol toolbar dan <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> membukanya.
- Masuk dengan tautan masuk atau kode lewat email. Tidak ada langkah **Hubungkan Chrome**: Firefox tidak mengizinkan halaman web menyerahkan proses masuk ke ekstensi.
- Notifikasi persetujuan tidak punya tombol **Setujui** dan **Tolak**. Mengkliknya membuka persetujuan di aplikasi web, dan notifikasi tiba dalam satu menit. Kabar lain muncul di sidebar dan badge.
- **Bacakan** diputar di sidebar, jadi berhenti saat kamu menutup sidebar.
- Saat instalasi, Firefox menampilkan apa yang dikirim ekstensi ke server Casama-mu: status masukmu, pesanmu, dan konten halaman yang kamu kirim. Membawa bookmark meminta izin secara terpisah.

