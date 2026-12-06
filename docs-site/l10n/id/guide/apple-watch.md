---
description: "Casama di Apple Watch: jawab botmu, tanyakan sesuatu lewat suara, dan lihat siapa yang sedang bekerja. Butuh watchOS 26 dan berfungsi tanpa iPhone di dekatmu."
---

# Casama di Apple Watch

Aplikasi jam tangan memungkinkanmu menjawab botmu, menanyakan sesuatu lewat suara, dan melihat siapa yang sedang bekerja, langsung dari pergelangan tanganmu. Aplikasi ini masuk dengan sendirinya, tetap berfungsi saat iPhone-mu di luar jangkauan, dan menyerahkan semua hal yang panjang ke ponsel.

Aplikasi ini butuh watchOS 26 atau yang lebih baru. Untuk jam tangan Wear OS, lihat [Casama di Wear OS](./wear-os).

## Yang bisa kamu lakukan

| Layar | Fungsinya |
|---|---|
| **Sekarang** | Layar pertama. **Perlu kamu** lebih dulu, lalu setiap bot yang sedang bekerja beserta langkah dan jamnya, lalu apa yang berjalan berikutnya. Tidak ada yang menunggu: **Semua beres**. |
| **Perlu kamu** | Jawab permintaan dengan **Izinkan** atau **Tolak**, atau saran dengan **Lakukan** atau **Nanti saja**. |
| **Tanya** | Mulai mendengarkan. Ucapkan satu hal, dan bot menjawab. |
| **Bot** | Hingga delapan bot dan status masing-masing. Ketuk salah satu untuk melihat chat terakhirnya. |
| **Berikutnya** | Rutinitas sesuai urutan jalannya, masing-masing dengan **Jalankan sekarang**. |
| **Ringkasan** | Ringkasan pagi ini, dengan **Bacakan**. |
| **Pengaturan** | Siapa yang masuk, bot yang dipakai **Tanya**, dan tombol privasi di bawahnya. |

Balasan ditampilkan sebagai teks biasa, hingga sekitar satu atau dua layar. Balasan yang lebih panjang diakhiri dengan "Lanjut di iPhone". Kartu, halaman, file, atau gambar ditampilkan sebagai satu baris dengan **Buka di iPhone**.

**Buka di iPhone** membukanya di Casama di ponsel saat aplikasi sedang terbuka di depanmu. Kalau tidak, ia meninggalkan notifikasi di ponselmu yang membukanya saat kamu mengetuknya.

## Masuk

**Dari iPhone-mu.** Buka Casama di jam tangan saat Casama sudah masuk di iPhone. Ponsel memasukkan jam tangan untukmu, dan keduanya akan memberi tahu. Kalau aplikasi iPhone tidak berjalan, atau belum ada yang masuk di ponsel, jam tangan akan menampilkan "Buka Casama di iPhone-mu untuk menyelesaikan" dan masuk setelah kamu melakukannya. Kalau [kunci aplikasi](./privacy) aktif, iPhone akan bertanya dulu sebelum memasukkan jam tangan. Kalau kamu menolak di sana, jam tangan menunggu sampai kamu mengetuk **Coba lagi**.

**Dengan kode.** Di jam tangan, pilih **Masuk dengan kode**. Jam tangan menampilkan kode yang berlaku sepuluh menit. Di Casama di ponsel atau komputermu, buka **Pengaturan → Jam tangan → Masukkan jam tangan dengan kode**, ketik kodenya, periksa jam tangan mana yang meminta, lalu ketuk **Masukkan**. Cara ini berfungsi dengan Casama Cloud. Server [host mandiri](/self-hosting/) memasukkan jam tangan melalui iPhone.

Jam tangan tidak pernah menyimpan kata sandimu. Jam tangan membuat kuncinya sendiri dan hanya sidik jari kunci itu yang keluar darinya.

## Jawab permintaan

Saat bot butuh OK darimu, notifikasi masuk ke pergelangan tanganmu dengan **Izinkan** dan **Tolak**. Server menentukan apa yang boleh diizinkan jam tangan:

| Permintaan | Di jam tangan |
|---|---|
| Risiko rendah | **Izinkan** dengan satu ketukan, atau **Tolak** |
| Risiko sedang | **Tahan untuk izinkan**, setelah ditampilkan apa yang akan dikirim atau diubah, atau **Tolak** |
| Risiko tinggi, atau pembayaran | **Tinjau di iPhone**, atau **Tolak** |
| Pengambilalihan, kata sandi, pertanyaan dari aplikasi terhubung, keahlian baru | **Buka di iPhone** |

**Selalu izinkan** tidak ada di jam tangan: tombol ini mengubah cara bot berperilaku sejak saat itu, dan itu urusan ponsel. **Tolak** selalu berfungsi. Permintaan yang sudah dijawab orang lain menampilkan "Sudah dijawab".

Jam tangan masuk ke satu ruang kerja, yaitu ruang kerja yang sedang dipakai iPhone-mu. Notifikasi dari ruang kerjamu yang lain tetap sampai ke pergelangan tanganmu, tanpa tombol: notifikasi itu menyebutkan bahwa ia berasal dari ruang kerja lain, dan **Buka di iPhone** membawamu ke sana. Ganti ruang kerja di ponsel, dan jam tangan ikut berganti.

Kalau jawaban dari notifikasi tidak terkirim (tidak ada koneksi, masalah server), permintaan terbuka di jam tangan dan menjelaskan alasannya, jadi kamu bisa mencoba lagi.

**Perlu kamu** menampilkan hal-hal yang bisa dijawab dari jam tangan. Kalau yang menunggu lebih banyak daripada yang bisa ditampilkan (keahlian baru, pertanyaan dari aplikasi terhubung), jam tangan menyebutkan berapa banyak lagi yang ada di ponselmu.

Di jam tangan dengan Double Tap, gerakan mencubit menekan **Izinkan** pada permintaan berisiko rendah. Dengan VoiceOver, **Tahan untuk izinkan** menjadi ketukan dengan pertanyaan konfirmasi.

Untuk mengizinkan, jam tangan harus terpasang di pergelangan tanganmu dan tidak terkunci. Jam tangan tanpa kode sandi bisa membaca dan menolak, tapi tidak bisa mengizinkan.

Pilih seberapa banyak yang boleh diizinkan dari jam tangan di **Pengaturan → Jam tangan → Izinkan dari jam tangan**: **Risiko rendah dan sedang** (default), **Hanya risiko rendah**, atau **Tidak pernah**.

## Bertanya lewat suara

Ketuk **Tanya** lalu bicara. Jam tangan berhenti mendengarkan setelah hening sejenak, atau saat kamu mengetuk. Apa yang didengarnya ditampilkan sebentar dengan **Urungkan**, lalu hilang. Pembuka buatanmu sendiri ada di bawah mikrofon, dan **Ketik saja** membuka keyboard, Scribble, dan dikte jam tangan.

Setiap pertanyaan memulai chat baru, seperti tanya cepat di ponsel. **Balas** pada jawaban bot melanjutkan chat itu. Kalau jam tangan sedang offline, pertanyaan disimpan dan dikirim saat koneksi kembali, dan layar memberitahukannya. Kalau server tidak bisa menerima pertanyaan yang disimpan setelah beberapa kali mencoba, jam tangan membuangnya dan memberitahumu.

Dikte dan **Bacakan** memakai layanan suara yang sama dengan ponsel dan biayanya juga sama. **Bicara**, yaitu panggilan langsung, masih dimulai di ponsel: panggilan di pergelangan tangan belum dibuat.

## Di tampilan jam

**Komplikasi** yang bisa kamu tambahkan ke tampilan jam:

| Bentuk | Komplikasi | Menampilkan |
|---|---|---|
| Sebaris | **Casama** | "2 perlu kamu", kalau tidak ada maka rutinitas berikutnya, kalau tidak ada juga maka "Semua beres" |
| Lingkaran | **Perlu kamu** | Jumlahnya |
| Lingkaran | **Tanya** | Wajah bot; ketuk untuk bertanya padanya |
| Lingkaran | **Kredit** | Seberapa banyak yang sudah kamu pakai di periode ini |
| Sudut | **Perlu kamu** | Jumlahnya |
| Persegi panjang | **Perlu kamu** | Siapa butuh apa, dengan **Izinkan** langsung di tempat untuk permintaan berisiko rendah dan **Tinjau** untuk sisanya |
| Persegi panjang | **Bot** | Satu bot, statusnya, dan langkahnya |
| Persegi panjang | **Berikutnya** | Rutinitas berikutnya dan hitung mundurnya |

**Tumpukan Cerdas.** Putar Digital Crown di tampilan jam. **Perlu kamu** muncul saat ada yang menunggu, **Bekerja** saat bot yang kamu mulai sedang bekerja, **Berikutnya** sesaat sebelum rutinitas, dan **Ringkasan** setelah ringkasan tiba.

**Kontrol** (Pusat Kontrol, Tumpukan Cerdas, dan tombol Tindakan di Apple Watch Ultra): **Tanya Casama**, **Bicara dengan bot**, **Jalankan rutinitas**.

**Siri.** Ucapkan "Tanya Casama", "Jalankan ringkasan pagi saya di Casama" (dengan nama rutinitas), atau "Apa yang perlu saya tangani di Casama".

**Pengaturan → Jam tangan** di Casama di iPhone-mu menunjukkan cara menambahkan masing-masing. Sentuh lama tampilan jammu, ketuk **Edit**, lalu pilih Casama.

Komplikasi diperbarui sesuai jadwal jam tangan itu sendiri dan setiap kali aplikasi jam tangan berjalan. Komplikasi yang tidak bisa diperbarui selama setengah jam berhenti menampilkan informasi lamanya seolah-olah itu terjadi sekarang: komplikasi besar menyebutkan seberapa lama datanya ("per 9.12") serta menghilangkan jam berjalan dan tombol **Izinkan**-nya, dan komplikasi kecil menampilkan logo Casama. Server belum mengirim pembaruan ke tampilan jam.

## Privasi

- Saat pergelangan tanganmu turun, jumlah, nama bot, dan jam tetap terlihat, sementara kata-katamu disembunyikan. Ini adalah **Sembunyikan detail saat pergelangan tanganku turun** di **Pengaturan** jam tangan, aktif secara default.
- **Tampilkan detail di jam tangan** di Casama di iPhone-mu (**Pengaturan → Jam tangan**) mematikan tampilan tulisan bot di semua jam tangan: jam tangan lalu hanya menampilkan jumlah dan nama bot. Opsi ini mati saat kunci aplikasi aktif, sampai kamu menyalakannya. Saat mati, notifikasi yang dibuka di jam tangan menampilkan bot dan "Butuh OK darimu" tanpa isi teksnya. Tampilan sekilas pertama dari notifikasi yang diteruskan iPhone ke jam tangan digambar oleh sistem dari salinan di ponsel, jadi sembunyikan juga pratinjau notifikasi di iPhone.
- **Sembunyikan teks balasan** (Pengaturan → Notifikasi) menyembunyikan teks balasan di jam tangan seperti di ponsel.
- Tidak ada bagian rekaman yang disimpan di jam tangan. Jam tangan menyimpan ringkasan terakhir dan chat terakhir yang ditampilkannya, lalu menghapus keduanya saat kamu mengeluarkannya.

## Hapus jam tangan

Di Casama di iPhone-mu, buka **Pengaturan → Jam tangan**, cari jam tangan di **Jam tangan yang sudah masuk**, lalu ketuk **Hapus**. Jam tangan langsung keluar. Kamu juga bisa mengetuk **Keluar dari jam tangan ini** di jam tangan, atau keluar dari Casama di ponsel. Komplikasi jam tangan yang sudah dihapus menampilkan "Buka Casama untuk masuk". Jam tangan yang sudah keluar tetap keluar sampai kamu mengetuk **Masuk** di jam tangan itu.

## Host mandiri

Jam tangan berkomunikasi dengan servermu sendiri, jadi server harus bisa dijangkau dari jam tangan. Saat jauh dari rumah, pakai alamat [Casama Link](./casama-link). Masuklah melalui iPhone, karena jam tangan tidak bisa mengetahui alamat server dengan sendirinya. Jam tangan butuh https, kecuali untuk server di jaringan rumahmu (alamat seperti `192.168.1.20`, nama `.local`, atau nama polos), yang juga bisa dijangkaunya lewat http. Push dikirim melalui relay Casama Cloud, sama seperti untuk ponsel; dengan notifikasi privat aktif, push tidak membawa isi teks dan jam tangan mengambil sisanya sendiri.

## Batasan

- Jam tangan bukan aplikasi lengkap. Tidak ada pengaturan bot, tidak ada Pustaka, tidak ada penagihan.
- Persetujuan dari jam tangan belum bisa dimatikan untuk seluruh ruang kerja. Setiap orang mengatur miliknya sendiri.
- Apple Watch yang tetap di watchOS 10 atau versi lebih lama hanya mendapat notifikasi yang dicerminkan, tidak lebih.
- Fitur ini baru: belum dicoba di semua jam tangan.

## Terkait

- [Casama di Wear OS](./wear-os)
- [Widget dan kontrol](./widgets)
- [Bot di Layar Terkunci](./lock-screen)
- [Notifikasi dan perhatian](./attention)
