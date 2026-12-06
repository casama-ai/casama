# Koneksi perangkat dan kesehatan

Koneksi perangkat memungkinkan botmu memakai data pribadi dari ponsel atau komputermu, seperti kalender, kontak dan ringkasan kesehatan harian. Gunakan saat kamu ingin bot menyusun rencana sesuai jadwalmu, mencari kontak, atau menyadari bahwa kamu tidur lebih sedikit dari biasanya. Data ini hanya milikmu: admin ruang kerja pun tidak bisa melihatnya.

## Bagikan data dari perangkat

1. Di perangkat, buka **Pengaturan** → **Lanjutan** → **Koneksi perangkat**.
2. Nyalakan satu jenis data. Permintaan izin sistem baru muncul pada saat ini.
3. Jika mau, atur **Simpan selama** dan **Hanya model privat** (lihat di bawah).

Tiap jenis mati sampai kamu menyalakannya. Menyalakan satu jenis belum memberi akses ke bot mana pun.

## Izinkan bot membacanya

Saat pertama kali bot butuh suatu jenis data, bot bertanya di chat: "Anna ingin memakai kalendermu". Ketuk **Izinkan** atau **Nanti saja**. Bot tetap melanjutkan apa pun pilihanmu.

Kamu juga bisa mengizinkan bot sebelum bot bertanya: di **Koneksi perangkat**, buka **Lanjutan**, lalu di bawah jenis data ketuk **Izinkan bot** dan pilih salah satu. Bot yang diizinkan juga tampil di sana. Ketuk **×** di samping bot untuk menghentikannya.

Aturannya:

- Bot membaca data perangkatmu hanya di eksekusi yang bertindak untukmu: chat-mu sendiri dan rutinitasmu sendiri. Rekan tim yang mengobrol dengan bot yang sama tidak mendapat apa-apa.
- Kamu hanya bisa mengizinkan bot yang bisa kamu akses.
- Kalau perangkatmu online dalam 15 menit terakhir, bot lebih dulu meminta pembacaan baru dan menunggu hingga 10 detik. Kalau tidak, bot mendapat ringkasan tersimpan terbaru, beserta umurnya.
- Setiap pembacaan tampil di linimasa eksekusi: jenis apa, berapa item, tanggal mana dan perangkat mana.
- Data perangkat sampai ke bot dengan tanda tidak tepercaya, karena judul kalender dan teks serupa berasal dari orang lain.

## Saat izin ponsel mati

Mengizinkan bot adalah satu sakelar; izin ponselmu sendiri adalah sakelar lain. Kalau Casama tidak bisa membaca lokasi, kalender, kontak atau kesehatanmu karena izin ponsel mati, bot menampilkan kartu dengan tombol yang memunculkan permintaan sistem atau halaman pengaturan yang tepat. Kalau kamu mengetuknya di perangkat lain, ponselmu mendapat notifikasi: ketuk di sana untuk menyelesaikan. Pengaturan → Izin mencantumkan setiap izin yang dipakai Casama di perangkat yang sedang kamu pakai.

Tiga izin tidak bekerja seperti yang lain:

- **Kesehatan di iPhone:** iOS hanya sekali menampilkan lembar Health dan tidak pernah memberi tahu aplikasi pembacaan mana yang ditolak. Setelah itu, **Buka Kesehatan** membuka aplikasi Health: ketuk fotomu, lalu **Aplikasi**, lalu **Casama**, dan nyalakan apa saja yang boleh dibaca bot-mu. Baris itu tampil menyala setelah Casama bisa membaca jumlah langkahmu.
- **Kesehatan di Android:** aplikasi di Google Play belum punya fitur Kesehatan (lihat [Data kesehatan](#health-data)). Di build yang menyertakannya, baris ini memeriksa apa yang benar-benar diizinkan Health Connect, dan menawarkan untuk memasang Health Connect bila belum ada.
- **Lokasi selalu di iPhone:** baris ini meminta **Selalu** di atas **While using**. iOS hanya sekali menawarkan peningkatan itu; setelahnya baris ini membuka Pengaturan.

## Yang dibagikan tiap platform

| Jenis              | iOS | Android | macOS | Windows | Linux | Yang dibagikan                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Kalender          | Ya | Ya     |       |         |       | Satu ringkasan per hari, dari kemarin hingga 30 hari ke depan |
| Kontak          | Ya | Ya     | Ya   |         |       | Nama, nomor telepon dan alamat email             |
| Data kesehatan       | Ya | Ya     |       |         |       | Ringkasan harian dan latihan (lihat di bawah)              |
| Tempat            | Ya | Ya     |       |         |       | Tiba di dan meninggalkan tempat bernama (iOS); tempat bernama mana yang sedang kamu datangi saat Casama terbuka (Android) |
| Notifikasi     |     | Ya     |       |         |       | Notifikasi dari aplikasi yang kamu pilih                     |
| Aktivitas komputer |     |         | Ya   | Ya     | Ya   | Menit per aplikasi dan judul jendela teratas, per jam      |

Aplikasi web tidak membagikan data perangkat. Ringkasan kalender memuat hingga 100 acara sehari. Data diperbarui saat aplikasi dibuka atau kembali ke latar depan.

Tempat dan notifikasi terutama menjadi pemicu perangkat, seperti "saat saya pulang kerja". Lihat [Rutinitas](/guide/routines). Aktivitas komputer adalah bagian dari konteks desktop. Lihat [Komputermu sendiri](/guide/companion).

## Bot menambahkan acara

Bot bisa menambahkan acara ke kalendermu. Dengan otonomi bawaan, bot melakukannya tanpa bertanya; atur bot ke **Tanya sebelum bertindak** kalau kamu ingin menyetujui setiap acara. Acara masuk ke kalender bawaan yang bisa ditulisi di perangkat yang terakhir terlihat. Kalau perangkat itu tidak menjawab dalam 20 detik, bot diberi tahu bahwa acara akan ditambahkan saat perangkat itu online lagi.

## Data kesehatan

Kesehatan menghubungkan Apple Health di iPhone dan iPad. Di Android, fitur ini membaca Health Connect, tetapi aplikasi di Google Play untuk sementara tidak menyertakannya dan fitur ini kembali di rilis berikutnya; build yang kamu buat sendiri menyalakannya dengan `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Fitur ini hanya membagikan ringkasan, tidak pernah bacaan mentah seperti deret detak jantung atau segmen tidur. Server menolak data lain.

| Ringkasan | Isinya                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Hari     | Mulai tidur, selesai, menit dan menit per tahap; langkah; energi aktif; jumlah latihan; detak jantung istirahat; variabilitas detak jantung; berat badan |
| Latihan | Aktivitas, mulai, selesai, menit, energi, jarak dan rata-rata detak jantung                                             |

Perangkatmu menyusun ringkasan ini sendiri. Tidur dihitung untuk pagi saat tidur itu berakhir. Unggahan mencakup 7 hari terakhir setiap kali aplikasi dibuka atau kembali, jadi pagi yang terlewat tetap tersusul.

**Pelacakan siklus**, **Glukosa darah** dan **Tekanan darah** adalah sakelar terpisah di bawah Kesehatan, mati secara bawaan. Izin sistemnya baru diminta saat kamu menyalakannya, dan server membuang data itu kecuali kamu menyalakannya.

Saat bot membaca data kesehatan, tiap hari dibandingkan dengan 30 hari sebelumnya milikmu sendiri (dengan minimal 5 hari sebelumnya), dalam kata-kata sederhana: "lebih rendah dari biasanya", "sekitar biasanya" atau "lebih tinggi dari biasanya". Bot tidak pernah memberi nasihat medis.

::: warning Data kesehatan dan enkripsi
Di Casama Cloud, data kesehatan hanya disimpan bila enkripsi saat disimpan menyala untuk ruang kerja milikmu. Jika tidak, unggahan ditolak dengan "Health data needs encryption at rest". Server host mandiri menentukannya dengan `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` atau `off`; `auto` mewajibkannya bila penagihan menyala). Lihat [Privasi dan data](/guide/privacy).
:::

## Pengaturan privasi per jenis

| Pengaturan                  | Fungsinya                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Simpan selama**             | Berapa lama bacaan disimpan: **Hanya langsung**, 7, 30 atau 90 hari, atau satu tahun bila itu bawaannya |
| **Hanya model privat**  | Hanya bot yang semua modelnya berjalan di mesin ini atau jaringan privat yang bisa membacanya            |

Bawaannya satu tahun untuk kalender, kontak dan kesehatan, serta 90 hari untuk tempat dan notifikasi. Dengan **Hanya langsung**, bacaan baru dikirim ke bot tanpa disimpan.

**Hanya model privat** menghitung setiap model dalam penyiapan bot, termasuk cadangannya. Masing-masing harus memakai kunci dengan alamat lokal atau privat, seperti `localhost`, rentang IP privat, atau nama `.local` atau `.internal`.

## Matikan dan lupakan

- Mematikan suatu jenis menghapus bacaan tersimpannya.
- **Lupakan perangkat ini**, di bawah **Perangkat lainmu**, menghapus semua yang dibagikan perangkat itu.
- Bacaan yang kedaluwarsa dihapus otomatis.
- Ekspor privasi mencakup perangkatmu, bacaan dan izin bot, dan menghapus akunmu langsung menghapus data perangkat.

Setiap bacaan perangkat dienkripsi saat disimpan dengan kunci ruang kerja tertua milikmu yang menyalakan enkripsi, bila ada.

## Batasan

- Pengingat dan foto belum punya pengumpul di aplikasi, jadi tidak muncul di **Koneksi perangkat**. Bot yang meminta menambah pengingat tidak bisa menyelesaikannya.
- Kalender di macOS, Windows dan Linux belum dikumpulkan.
- Tidak ada penyegaran latar belakang untuk kalender, kontak dan kesehatan. Data diperbarui saat kamu membuka aplikasi.
- Belum semua pengumpul diuji di ponsel sungguhan.

## Terkait

- [Rutinitas](/guide/routines)
- [Komputermu sendiri](/guide/companion)
- [Privasi dan data](/guide/privacy)
- [Otonomi dan persetujuan](/guide/autonomy)
