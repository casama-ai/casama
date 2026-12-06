# Apa yang dikirim ke Casama

Apa yang dikirim Casama host mandiri kepada kami. Chat, file, dan memorimu tetap di servermu.

## Servermu

Setiap server host mandiri, termasuk milik aplikasi desktop, mengirim satu hal ke Casama dengan sendirinya: **laporan lisensi harian**. Laporan ini membawa kunci lisensimu (yang menyebut akun Casama-mu atau perusahaanmu), id instance servermu, versi engine, dan dua angka: berapa anggota dan berapa bot yang dimiliki server. Tidak pernah nama, chat, file, atau memori. Laporan ini dikirim ke `api.casama.ai` (`CASAMA_LICENSE_SERVER`) dan memperpanjang kuncimu. Laporan ini tidak bisa dimatikan selama server memakai kunci online. Kunci bisnis offline tidak melapor.

Kalau laporan gagal karena kamu sedang offline, tidak ada yang berubah sampai kunci habis. Kalau Casama mencabut lisensi, laporan berikutnya membuat server masuk ke status kedaluwarsa: datamu tetap bisa dibaca dan diekspor, dan eksekusi bot baru berhenti.

Semua hal lain dari server mati kecuali kamu menyalakannya:

- **Ping penggunaan:** mati secara bawaan. Dengan `TELEMETRY=on`, server mengirim sekali seminggu id instance acak, versi Casama, dan jumlah bot serta pengguna yang aktif dalam 7 hari terakhir.
- **Analitik produk dan laporan error:** mati kecuali kamu menetapkan kuncimu sendiri. Datanya dikirim ke tempat yang kamu tentukan.
- **`DO_NOT_TRACK=1`** mematikan semua yang opsional.

Heartbeat kesehatan untuk server bisnis direncanakan untuk rilis mendatang: versi, digest image, status migrasi, dan kesehatan layanan, tidak pernah chat, file, atau memori. Fitur ini akan menyala secara bawaan, dengan satu pengaturan untuk mematikannya.

## Hal yang kamu pakai

Fitur-fitur ini berkomunikasi dengan Casama atau pihak lain hanya karena fungsinya:

| Fitur | Yang keluar dari servermu | Mematikannya |
| --- | --- | --- |
| Galeri | Mengunduh katalog publik dari `gallery.casama.ai` dan jumlah penggunaan dari `api.casama.ai`. Instalasimu tidak dikirim | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Nama server, alamat, dan laporan berkalanya | Mati sampai kamu menyalakannya |
| Notifikasi ponsel | Aplikasi dari toko aplikasi hanya bisa mendapat notifikasi lewat relay push milik Casama, jadi notifikasi untuk ponselmu melewati Casama Cloud dalam perjalanannya. Tidak ada yang disimpan di sana: baik token perangkat maupun teksnya | Nyalakan notifikasi privat untuk mengirimnya tanpa kata-kata |
| [Model Casama Cloud](#casama-cloud-models) | Prompt dan balasan untuk bot yang kamu alihkan, hanya lewat | Mati sampai admin menyalakannya |
| [Komputer cloud dan kredit](/self-hosting/casama-link-cloud) | Perintah komputer dan panggilan model | Mati sampai kamu menambahkan kunci |
| [Pindah ke atau dari Casama Cloud](#when-you-move-to-casama-cloud) | Seluruh ruang kerja, sekali | Hanya saat kamu memulai pemindahan |
| Model | Percakapanmu dikirim ke penyedia model yang kamu pilih. Model lokal menyimpannya di mesinmu | Model pilihanmu |
| Aplikasi dan pencarian web | Apa yang dikirim bot ke layanan yang kamu hubungkan | Koneksimu |

Masuk dengan akun Casama-mu untuk mendapatkan lisensi adalah proses masuk biasa ke Casama Cloud, yang diatur oleh [kebijakan privasi](https://casama.ai/privacy) kami.

## Model Casama Cloud

Mati sampai admin server menyalakannya di **Pengaturan → Model → Casama Cloud**. Setelah itu, untuk bot dan tugas yang memakainya:

- **Hanya lewat:** pesan yang dikirim bot ke model, dan balasannya, melewati Casama Cloud menuju penyedia model. Casama tidak menyimpannya.
- **Dicatat:** nama server, model, jumlah token, dan biayanya. Semua itu muncul di tagihan Cloud ruang kerja yang membayar dan di layar Penggunaan servermu. Panggilan yang dibuat untuk seseorang membawa id buram, agar batas harian per orang bisa berfungsi.
- **Juga dikirim:** pemeriksaan harian atas paket, sisa penggunaan, dan slot, serta jumlah anggota server dari laporan lisensi.
- **Tetap di rumah:** bot, chat, memori, file, dan komputer. Tugas yang tetap memakai kuncimu sendiri, seperti suara langsung, panggilan telepon, dan video, tidak pernah dikirim ke Casama.

Anggota server bisnis atau uji coba diberi tahu sekali, saat pertama kali salah satu bot mereka menjawab lewat Casama Cloud. Mematikannya langsung menghentikan semua ini. Lihat [Model Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Saat kamu pindah ke Casama Cloud

Hanya saat kamu memulai pemindahan, server mengirim ruang kerja ke Casama Cloud, dari server ke server, sekali: bot, chat dan eksekusi, memori, rutinitas, file, aplikasi dan datanya, plugin, pengaturan, serta folder home setiap komputer. Kunci model dan aplikasi chat hanya ikut kalau **Bawa kunciku** dicentang, disegel agar hanya Casama Cloud yang bisa membacanya. Casama Cloud lalu menyimpan ruang kerja itu seperti ruang kerja lainnya dan menagihnya sebagai ruang kerja biasa. Kembali ke servermu sendiri mengirimnya ke arah sebaliknya. Lihat [Pindah ke Casama Cloud](/self-hosting/move-to-cloud).

## Aplikasi resmi

Aplikasi Casama yang terhubung ke servermu hanya mengirim laporan crash dan satu ping anonim “aplikasi dipakai hari ini” per hari. Tanpa layar, tanpa event, tanpa id akun. Mematikan **Pengaturan → Privasi → Bagikan data penggunaan** menghentikannya. Lihat [Privasi dan keamanan](/guide/privacy).

## Terkait

- [Lisensi](/self-hosting/licenses)
- [Pindah ke Casama Cloud](/self-hosting/move-to-cloud)
- [Konfigurasi](/self-hosting/configuration#telemetry-and-observability)
- [Privasi dan keamanan](/guide/privacy)
