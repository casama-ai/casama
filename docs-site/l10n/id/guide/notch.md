# Bot di notch dan bar menu

Di Mac, Casama terus memberimu kabar dari bagian atas layar, apa pun aplikasi yang sedang di depan: progres bot di sekitar kamera (notch) dan di bar menu. Kamu bisa menjawab permintaan, menghentikan bot, atau bertanya sesuatu ke bot tanpa membuka jendela Casama.

## Menutup jendela

Menutup jendela Casama tetap membiarkan aplikasi berjalan di bar menu, jadi botmu masih bisa menghubungimu. **Cmd+Q** menutup aplikasi. Klik ikon Dock, ikon bar menu, atau notch untuk memunculkan jendela lagi.

## Notch

Saat bot mengerjakan sesuatu yang kamu mulai, notch membesar untuk menampilkan tanda bot dan indikator kecil. Arahkan kursor ke notch (atau klik) untuk membuka daftarnya:

- **Bekerja:** bot, apa yang sedang dikerjakannya dalam kata sehari-hari ("Mencari di web"), sudah berapa lama, dan **Hentikan**.
- **Butuh OK-mu:** notch terbuka sendiri, bahkan saat aplikasi lain ada di depan, dan menampilkan apa yang diminta bot. **Izinkan** dan **Tolak** langsung menjawab di sana; permintaan berisiko tinggi juga menawarkan **Buka** untuk membacanya lengkap terlebih dahulu. Tidak ada yang dijawab tanpa klik.
- **Ingin kamu mengambil alih:** **Buka** membawamu ke komputer bot.
- **Selesai:** tampil selama dua detik, lalu notch kembali diam.

Notch juga menampilkan permintaan yang ditujukan padamu dari eksekusi milik orang lain, seperti rutinitas rekan tim.

### Bertanya dari notch

Buka notch dan ketik di **Tanya bot…**. Pesan dikirim ke bot yang terakhir kamu tanya (pilih bot lain dari menu di sebelahnya), notch tertutup, dan eksekusinya tampil di notch seperti yang lain. Jika bot tidak bisa dijangkau, jendela Casama terbuka dengan pesanmu.

Seret file ke notch untuk bertanya ke bot tentang file itu: **Lepas untuk bertanya ke bot** membuka Tanya cepat dengan file terlampir.

### Panggilan suara di notch

Saat kamu sedang dalam panggilan suara dengan bot, notch menampilkannya: tanda bot, meteran level yang bergerak mengikuti siapa pun yang berbicara, dan lama panggilan berlangsung. Arahkan kursor untuk **Bisukan** (atau **Bunyikan**) dan **Tutup**, yang sama fungsinya dengan tombol di layar panggilan. Menutup panggilan menyimpan transkrip ke chat, seperti biasa. Klik nama bot untuk memunculkan jendela panggilan lagi.

### Mac tanpa notch

Di Mac tanpa notch, atau di layar eksternal, sebuah pil kecil menggantikannya di bagian atas layar selama bot bekerja, dan hilang saat tidak ada yang berlangsung.

## Bar menu

Ikon Casama di bar menu menampilkan titik saat ada yang perlu kamu tangani. Klik untuk melihat daftar yang sama, ditambah **Tanya cepat…**, **Buka Casama**, **Pengaturan…**, dan **Tutup Casama**.

## Windows dan Linux: tray

Windows dan Linux tidak punya notch, jadi ikon Casama di tray membawa daftar yang sama. Klik untuk melihat setiap bot yang bekerja dan apa yang sedang dikerjakannya, dengan tombol yang sama: **Hentikan** saat bekerja, **Izinkan** dan **Tolak** saat meminta OK, dan **Buka**. Permintaan yang ditujukan padamu dari eksekusi milik orang lain (rutinitas rekan tim) juga tampil di sini. Tooltip-nya menyebutkan hal yang paling penting, dan di Linux nama bot (atau **Perlu kamu**) tampil di samping ikon. **Buka Casama** dan **Tanya cepat…** ada di bagian bawah.

Di GNOME, ikon ini butuh tray sebagai tempatnya. Ubuntu menyertakannya sebagai ekstensi **Ubuntu AppIndicators**, yang mungkin dimatikan: aktifkan di aplikasi Extensions, atau jalankan `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. GNOME standar (Fedora dan lainnya) memerlukan ekstensi AppIndicator and KStatusNotifierItem Support. Tanpa tray, **Perlu kamu** di sidebar aplikasi berisi daftar yang sama.

## Pengaturan

Di **Pengaturan → Aplikasi**, di sebelah **Buka saat login**:

| Pengaturan | Fungsinya |
|---|---|
| **Tampilkan bot di notch** | Matikan notch agar hanya ikon bar menu yang tersisa. Aktif secara bawaan |
| **Buka notch saat kursor diarahkan** | Jika mati: klik notch untuk membukanya. Aktif secara bawaan |

## Privasi

- Notch tidak pernah tampil di tangkapan layar, rekaman layar, atau berbagi layar, jadi bot yang melihat layarmu tidak pernah membaca permintaannya sendiri dari sana.
- Notch tidak memerlukan izin baru: tanpa akses aksesibilitas, tanpa rekaman layar, tanpa pemantauan input.
- Notch hanya bereaksi pada klik. Aplikasi lain tidak bisa menekan tombolnya.

## Aksesibilitas

VoiceOver membacakan setiap baris (bot, apa yang dikerjakannya, berapa lama) dan setiap tombol. Dengan **Kurangi Gerakan** aktif, tidak ada yang berdenyut, dan notch membuka serta menutup dengan efek pudar singkat, bukan pantulan.
