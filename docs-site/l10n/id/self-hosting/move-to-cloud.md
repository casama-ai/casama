# Pindah ke Casama Cloud

Pindahkan seluruh ruang kerja dari servermu sendiri ke Casama Cloud, atau sebaliknya. Bot, chat, memori, rutinitas, file, dan komputermu ikut pindah. Tidak ada yang berubah sampai kamu mengonfirmasi layar yang menjelaskan apa yang akan berubah, dan sisi lama tetap utuh sampai pemindahan selesai.

Kalau kamu hanya ingin model Casama dan tetap mempertahankan servermu, lihat [Model Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Hanya pemilik ruang kerja yang bisa memindahkannya.

## Pindah ke Casama Cloud

1. Buka **Pengaturan** dan pilih **Pindah ke Casama Cloud**.
2. Pilih **Pindah ke Casama Cloud**, masuk dengan akun Casama-mu, lalu pilih tujuannya:
   - **Ruang kerja baru** dimulai kosong di Casama Cloud, dinamai sesuai namamu.
   - **Ruang kerja yang sudah kamu punya** menerima item yang dipindahkan di samping isi yang sudah ada. Tidak ada yang ditimpa, dan nama yang bentrok diberi “(moved)”. Ruang kerja yang sudah membayar model Cloud adalah pilihan yang baik.
3. Baca layar pemeriksaan. Pemeriksaan ini gratis, tidak mengubah apa pun, dan butuh kurang dari 30 detik.
4. Pilih **Mulai pindah**.
5. Pantau prosesnya, atau tutup aplikasi. Pemindahan tetap berjalan tanpa aplikasi, dan kamu mendapat notifikasi saat selesai atau saat membutuhkanmu.

Pemindahan berlangsung dari servermu ke Casama Cloud, tidak pernah lewat ponselmu.

### Layar pemeriksaan

- **Siap dipindahkan** menunjukkan ukuran dan perkiraan lamanya, serta berapa lama bot-botmu dijeda menjelang akhir. Kalau jedanya lama, layar ini memberitahumu, dan kamu bisa memilih waktu yang sepi.
- **Yang ikut pindah** menghitung bot, chat, memori, rutinitas, file, komputer, dan orang.
- **Yang perlu kamu lakukan setelahnya** mencantumkan apa yang harus kamu lakukan di sisi lain (lihat di bawah).
- **Ruang kerja ini tidak sesuai dengan paket di sana** menunjukkan apa yang melebihi batas, dan paket mana yang cocok: orang, bot, komputer, atau penyimpanan. Pilih paket di Casama Cloud, lalu pilih **Periksa lagi**.
- **Perbarui server ini dulu** muncul saat servermu lebih lama dari server tujuan. Perbarui (`casama selfhost update`, atau aplikasi desktop), lalu periksa lagi.
- **Bawa kunciku** menyala secara bawaan. Lihat di bawah.

### Yang terjadi selama pemindahan

1. **Menyalin.** File dan folder home komputer disalin sementara semuanya tetap berjalan.
2. **Menjeda.** Bot, rutinitas, dan kanal dijeda sebentar, dan chat menjadi hanya-baca. Perubahan terakhir disalin, lalu semuanya beralih. Biasanya sekitar 2 menit untuk server pribadi.
3. **Mengimpor.** Casama Cloud memasukkannya dan aplikasi beralih ke Cloud dengan sendirinya.

Pengirim yang memanggil webhook server lamamu selama jeda diminta mencoba lagi nanti.

## Apa yang ikut pindah dan apa yang tidak

| Ikut pindah | Yang perlu kamu lakukan setelahnya |
| --- | --- |
| Bot, chat, eksekusi, dan event | Koneksi aplikasi (Google, Slack, dan sejenisnya): masuk lagi ke aplikasi itu. Koneksi ini terikat ke pendaftaran aplikasi milik servermu sendiri dan tidak bisa dipindahkan |
| Memori (langsung bisa dicari berdasarkan kata; **Memori sedang menyusul** sampai pengindeksan ulang selesai, beberapa menit) | Paket ChatGPT yang ditautkan ke seseorang: masuk lagi ke ChatGPT |
| Rutinitas, file, aplikasi dan datanya, plugin, pengaturan | Orang: anggota dicocokkan ke akun Casama berdasarkan email. Yang lain mendapat undangan lewat email dan tampil sebagai “(invited)” sampai menerimanya |
| Folder home setiap komputer | Komputer dimulai dari awal, dengan folder home dipulihkan. Paket yang kamu instal di sistem tidak ada |
| Kunci model dan aplikasi chat, dengan **Bawa kunciku** | Persetujuan, akses penuh, dan akses perangkat dimulai dari nilai bawaan server baru. Periksa untuk setiap bot |

Plugin dan aplikasi melewati pemeriksaan yang sama seperti instalasi dari galeri saat tiba.

### Bawa kunciku

Dengan **Bawa kunciku** menyala, kunci model dan kunci aplikasi chat milikmu (Telegram, Slack, dan sebagainya) dipindahkan dari server ke server, disegel agar hanya server baru yang bisa membacanya. Bot Telegram diarahkan ke rumah barunya saat kuncinya ikut pindah. Kalau mati, kamu menambahkan kunci lagi di sisi lain. Layar pemeriksaan menunjukkan berapa banyak kunci yang dipindahkan.

## Jeda

Untuk server pribadi biasa, jedanya kurang dari 5 menit, dan layar pemeriksaan memberitahumu angka sebenarnya lebih dulu. Selama jeda, bot, rutinitas, dan kanal menunggu, dan chat hanya-baca. Pengirim yang memanggil webhook-mu selama jeda mendapat jawaban “coba lagi nanti” dan mencoba ulang. Tidak ada yang berjalan dua kali: setelah peralihan, hanya satu server yang menjalankan rutinitas dan kanalmu.

## Server lama setelahnya

- Server lama menjadi **hanya-baca**, dengan “Ruang kerja ini sudah pindah” dan tombol untuk masuk ke Casama Cloud, atau untuk **Lihat salinan lama**.
- Rutinitas, kanal, dan model Casama Cloud-nya mati.
- Selama 30 hari, server lama **meneruskan webhook masuk** ke Casama Cloud, selama server itu tetap berjalan. Berikan alamat webhook baru ke setiap pengirim kalau bisa; daftar periksa mencantumkannya.
- Perangkat lain yang masuk ke server itu melihat **Ruang kerja ini sudah pindah**, dengan sekali ketuk untuk beralih.
- Setelah 30 hari, hapus server lama. Di aplikasi desktop, cukup sekali ketuk.
- Aplikasi yang terlalu lama untuk mengenal pemindahan tetap menampilkan pesan sederhana: “Ruang kerja ini sudah pindah. Perbarui aplikasi atau masuk di casama.ai”.

Ruang kerja hanya pindah sekali. Memulai pemindahan yang sama lagi akan memberi tahu kapan ruang kerja itu sudah pindah, alih-alih membuat salinan.

## Saat ada yang salah

Kalau pemindahan berhenti, layar menampilkan **Pemindahan berhenti** dan “Tidak ada yang berubah di sini: ruang kerja ini tetap berjalan.” Server lamamu tetap berjalan dengan sendirinya, salinan setengah jadi di sisi lain dihapus, dan tidak ada biaya yang dikenakan. Pilih **Coba lagi**: pemindahan dilanjutkan dari titik berhentinya, dengan mempertahankan apa yang sudah sampai. Kalau kode pemindahan sudah habis masa berlakunya, kamu akan diminta kode baru.

## Pindah ke server sendiri

Untuk orang yang ingin meninggalkan Casama Cloud, atau pindah di antara dua server miliknya sendiri.

1. Di server yang akan menerima ruang kerja, buka **Pengaturan** dan pilih **Bawa ruang kerja ke sini**. Layar ini menunjukkan alamat server dan kode pemindahan. Kode ini hanya bisa dipakai sekali, sampai waktu yang ditunjukkan. Belum punya server? Di aplikasi desktop yang bisa menginstalnya (aplikasi Mac dari casama.ai, Windows, dan Linux), pilih **Instal Casama Server** lebih dulu. Aplikasi Mac App Store, iOS, Android, dan web hanya menerima alamat server yang sudah berjalan.
2. Di ruang kerja yang kamu pindahkan, buka **Pengaturan** dan pilih **Pindahkan ke server saya sendiri**.
3. Masukkan alamat dan kode pemindahan, lalu pilih **Periksa**.
4. Baca layar pemeriksaan seperti di atas, lalu pilih **Mulai pindah**.

Pemeriksaan, jeda, dan peralihan yang sama berjalan ke arah sebaliknya. Lalu:

- Ruang kerja Casama Cloud menjadi hanya-baca selama 30 hari, lalu mengikuti masa tenggang penghapusan biasa. Lihat [Privasi dan keamanan](/guide/privacy).

## Langganan

Paket tetap di tempatnya. Pemindahan tidak pernah memindahkan pembayaran.

- **Pindah ke Casama Cloud:** bot-botmu berjalan dengan paket Cloud milik ruang kerja. Kalau kamu membayar lisensi bisnis untuk server lama, batalkan setelah tidak diperlukan lagi. Lihat [Lisensi](/self-hosting/licenses).
- **Kembali ke servermu sendiri:** paket Casama Cloud-mu tetap diperpanjang. Pilih **Kelola paket** di layar terakhir dan batalkan setelah semuanya beres. Kalau kamu ingin model Casama di servermu, pertahankan paket itu dan nyalakan model Casama Cloud.
- **Paket yang dibeli di toko aplikasi** tidak bisa dibatalkan oleh Casama. **Kelola paket** membuka halaman langganan toko itu.

## Terkait

- [Model, komputer, dan kredit Casama Cloud](/self-hosting/casama-link-cloud)
- [Apa yang dikirim pulang](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Lisensi](/self-hosting/licenses)
- [Pembaruan dan rollback](/self-hosting/updates)
- [Operasional](/self-hosting/operations)
