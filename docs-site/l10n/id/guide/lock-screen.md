# Bot di Layar Kunci

Saat kamu memulai sesuatu dengan bot di ponselmu, progresnya mengikutimu ke Layar Kunci (Aktivitas Langsung di iPhone, notifikasi live di Android), jadi kamu bisa meletakkan ponsel dan tetap melihat perkembangannya.

## iPhone: Aktivitas Langsung

Setiap eksekusi yang kamu mulai mendapat satu Aktivitas Langsung:

- **Di Layar Kunci** (dan di StandBy): bot, apa yang sedang dikerjakannya dalam kata sehari-hari ("Mencari di web"), sudah berapa lama, dan sudah berapa langkah. **Hentikan** dan **Buka** ada di bawahnya.
- **Di Dynamic Island**: tanda bot dan indikator kecil perkembangannya, beserta waktu berjalan. Sentuh dan tahan untuk melihat bot, langkahnya, dan tombol-tombolnya.
- **Butuh OK-mu**: aktivitas berubah oranye dan menawarkan **Izinkan**, **Tolak**, dan **Tinjau**. Izinkan dan Tolak langsung menjawab di sana, setelah Face ID atau kode sandimu, tanpa membuka Casama. Tinjau membuka permintaan di Casama untuk dibaca lengkap. Permintaan berisiko tinggi hanya menawarkan Tinjau, jadi kamu selalu melihat detailnya lebih dulu. Notifikasi permintaan itu sendiri tetap bergetar sekali; aktivitasnya tidak pernah bersuara.
- **Selesai**: aktivitas tetap di Layar Kunci selama 15 menit, lalu hilang sendiri. Eksekusi yang kamu hentikan langsung hilang.

Ketuk aktivitas untuk membuka chat bot. **Hentikan** menghentikan bot saat itu juga, tanpa membuka Casama (tidak perlu Face ID: menghentikan selalu aman). Jika Casama tidak bisa melakukannya di tempat, misalnya tepat setelah ponsel dinyalakan ulang, Casama terbuka dan melakukannya di sana. Izinkan, Tolak, dan Hentikan memerlukan iOS 17 atau lebih baru.

Aktivitas tetap diperbarui saat Casama tertutup: server mengirim setiap langkah baru (paling sering satu per beberapa detik) dan langsung mengirim saat bot membutuhkanmu atau selesai. Jika tidak ada pembaruan selama dua menit, aktivitas meredup dan bertuliskan **Buka Casama untuk yang terbaru**. Eksekusi yang masih berjalan saat kamu membuka Casama mendapatkan aktivitasnya kembali, termasuk yang diakhiri iOS setelah 8 jam.

Eksekusi yang kamu mulai di ponsel ini, atau yang masih berjalan saat kamu membuka aplikasi, akan ditampilkan. Begitu juga eksekusi yang kamu mulai di perangkat lain, seperti Mac atau aplikasi web: beberapa detik setelah dimulai, server juga menampilkannya di ponselmu (lihat [Bot yang kamu mulai di tempat lain](#bots-you-start-elsewhere)). Rutinitas tidak mengambil alih Layar Kuncimu.

### Mematikannya

Aktivitas Langsung adalah pengaturan iPhone: **Pengaturan → Casama → Aktivitas Langsung**. Jika dimatikan, aplikasi tetap menampilkan setiap eksekusi di dalam Casama.

## Android: notifikasi live

Setiap eksekusi yang kamu mulai mendapat satu notifikasi yang bertahan selama bot bekerja:

- **Di Android 16 dan yang lebih baru**, notifikasi ini menjadi **Live Update**: chip di status bar dengan waktu berjalan (atau **Perlu kamu** saat bot menunggumu), dan kartu di bagian atas panel notifikasi serta di layar kunci.
- **Di Android versi lama**, atau jika Live Update dimatikan untuk Casama, ini adalah notifikasi biasa yang tetap di atas dengan bot, langkahnya, dan waktu berjalan. Luaskan untuk melihat langkah-langkah sejauh ini.
- **Tombol:** **Hentikan** dan **Buka** saat bot bekerja. Saat butuh OK-mu: **Izinkan**, **Tolak**, dan **Tinjau** (permintaan berisiko tinggi hanya menawarkan Tinjau). Hentikan, Izinkan, dan Tolak berfungsi tanpa membawa Casama ke depan, setelah ponsel dibuka kuncinya; jika Casama tidak berjalan, tombol itu membukanya di tempat kamu bisa menyelesaikannya.
- **Selesai:** notifikasi tidak lagi disematkan dan hilang sendiri setelah 15 menit. Eksekusi yang kamu hentikan langsung hilang. Geser untuk menutupnya, dan notifikasi itu tidak muncul lagi untuk eksekusi tersebut.

Notifikasi ini tidak pernah bersuara: notifikasi permintaan itu sendiri yang memberitahumu. Notifikasi tetap diperbarui dari server saat Casama tertutup, sama seperti di iPhone.

Widget **Bot** menampilkan bot yang sedang berjalan, langkahnya, dan **Hentikan** saat ada yang berjalan. Untuk semua widget, lihat [Widget dan kontrol](./widgets). Untuk jam tangan, lihat [Casama di Apple Watch](./apple-watch) dan [Casama di Wear OS](./wear-os).

### Mematikannya

Tekan lama notifikasi, atau buka **Setelan → Aplikasi → Casama → Notifikasi**: matikan **Bot sedang bekerja** untuk menyembunyikan notifikasi ini, atau matikan Live Update untuk tetap memakai notifikasi biasa.

## Bot yang kamu mulai di tempat lain

Mulai bot di Mac, aplikasi web, atau ponsel lain, dan beberapa detik kemudian bot itu juga tampil di Layar Kunci ponsel ini, dengan pembaruan yang sama dan status Selesai yang sama. Ponsel yang sudah menampilkan eksekusi itu tidak mendapat yang kedua. Di iPhone, ini memerlukan iOS 17.2 atau lebih baru.

Agar eksekusi dari perangkat lain tidak tampil di ponsel ini, matikan **Pengaturan → Aplikasi → Bot yang kamu mulai di tempat lain** di Casama. Eksekusi yang kamu mulai di ponsel ini tetap tampil. Jika kamu berbagi ponsel, fitur ini mengikuti siapa pun yang terakhir masuk di ponsel itu, dan berhenti saat kamu keluar.

## Yang tampil di Layar Kunci

Di kedua ponsel: nama bot, langkahnya dalam kata-kata umum, dan waktunya. Tidak pernah apa yang dicarinya, nama file, situs, pesan, atau isi permintaan: semua itu tetap di aplikasi. Di server host mandiri dengan **Notifikasi pribadi** aktif, bahkan nama bot dan langkahnya pun tidak keluar dari servermu (lihat [Pakai servermu di ponsel](/self-hosting/remote-access#notifications)).
