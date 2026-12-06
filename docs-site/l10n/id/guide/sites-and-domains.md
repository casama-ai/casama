# Situs dan domain

Situs yang dibuat bot untukmu bisa ditaruh di web dengan alamat yang bisa kamu sebutkan ke orang lain: nama di domain situs Casama dengan satu ketukan, atau domainmu sendiri. Pengunjung membukanya seperti situs web biasa, lewat HTTPS, tanpa masuk.

Situs adalah salah satu [halaman](/guide/pages)-mu: halaman yang sama di [Pustaka](/guide/library)-mu, dengan versi dan perubahan yang sama. Menaruhnya di web menjadikan halaman itu publik.

## Taruh situs di web

<ReelEmbed id="e1" />

1. Minta situs ke bot, misalnya "Buat situs tiga halaman untuk toko roti saya dengan formulir kontak."
2. Buka situs di **Pustaka** lalu ketuk **Terbitkan ke web**.
3. Pilih nama alamatnya. Alamat lengkap tampil saat kamu mengetik, dan Casama memeriksa apakah nama itu tersedia.
4. Ketuk **Terbitkan**.

Alamatnya `https://<name>.<sites domain>`, misalnya `https://crumb-bakery.<sites domain>`. Alamat langsung berfungsi. Setelah di web, layar situs menampilkan alamat dengan **Salin** dan **Buka**, serta:

- **Izinkan mesin pencari menemukannya**: awalnya mati. Selama mati, mesin pencari diminta untuk tidak mencantumkan situs. Di paket Gratis, ini tetap mati.
- **Gunakan domainmu sendiri**: menaruh situs di domain milik ruang kerjamu, jika server menawarkannya.
- **Batalkan penerbitan**: menurunkan situs dari web. Halaman menjadi privat, dan alamatnya tetap milikmu, jadi menerbitkan lagi akan memunculkannya kembali di alamat yang sama.

Bot juga bisa menaruh salah satu halamannya sendiri di web dengan `sites.publish`. Bot selalu bertanya dulu, karena halamannya menjadi publik.

### Nama alamat

- 3 sampai 40 karakter: huruf a sampai z, angka, dan tanda hubung, tidak boleh diawali atau diakhiri tanda hubung.
- Beberapa nama dicadangkan untuk Casama (seperti `www`, `mail`, `api`, `admin`, `login`, `support`), dan nama yang mirip halaman masuk perusahaan lain (bank, perusahaan pembayaran, situs email atau media sosial besar) tidak bisa dipakai.
- Kamu bisa mengubah alamat situs sekali sehari. Nama lama disimpan selama 90 hari, jadi tautan lama tidak pernah menampilkan situs milik orang lain. Ruang kerjamu bisa mengambilnya kembali lebih cepat.

### Yang disajikan situs

- Halaman itu menjadi beranda, di `/`. File lain di situs ada di path-nya sendiri: `/about.html`, `/img/logo.png`. Tautan ke `/about` membuka `about.html` (atau `about/index.html`).
- `404.html` di file situs ditampilkan untuk alamat yang tidak ada.
- `robots.txt` dan `sitemap.xml` dibuatkan untukmu kecuali situs punya sendiri. Selama mesin pencari tidak diizinkan, `robots.txt` meminta mereka menjauh.
- Formulir berfungsi di setiap halaman situs yang menerima input. Jawaban dikirim ke Casama, tidak pernah ke server lain. Lihat [Halaman yang menerima input](/guide/pages#pages-that-take-input).
- Situs hanya memuat file-filenya sendiri. Skrip, gaya, font, dan gambar dari situs lain tidak dimuat; tautan biasa ke situs lain tetap berfungsi.
- Halaman diperbarui untuk pengunjung dalam satu menit setelah perubahan.

### Minta situs yang bagus ke bot

Bot diberi tahu cara membuat situs untuk web: satu `index.html`, tautan relatif, judul dan deskripsi di setiap halaman, `favicon.ico`, dan `404.html` sendiri jika kamu mau. Untuk membuktikan kepemilikan ke Google Search Console, minta bot menambahkan meta tag atau file yang diberikan Google.

### Lencana dan laporan

Setiap situs di alamat Casama menampilkan tautan kecil **Made with Casama · Report** di salah satu sudutnya. Pengunjung memakai **Report** untuk memberi tahu Casama tentang phishing, malware, atau apa pun yang ilegal. Saat tiga orang berbeda melaporkan sebuah situs, situs itu langsung offline di semua alamat sampai ada yang memeriksanya. Halaman milik domain situs itu sendiri juga menerima laporan berdasarkan alamat.

## Gunakan domainmu sendiri

Situs juga bisa dibuka di domain milik ruang kerjamu, seperti `www.crumbbakery.com`. Admin ruang kerja menghubungkan domain di **Pengaturan** → **Domain**, atau dari layar situs dengan **Gunakan domainmu sendiri**.

1. Ketuk **Hubungkan domain milikmu** lalu ketik domainnya: `crumbbakery.com`, `www.crumbbakery.com`, atau subdomain seperti `shop.crumbbakery.com`. Pilih situs yang akan ditampilkannya.
2. Casama menampilkan data DNS yang perlu ditambahkan, masing-masing dengan **Salin**. Tambahkan di tempat DNS domainmu dikelola (biasanya perusahaan tempat kamu membelinya). Jika Casama mengenal perusahaan itu, langkah-langkahnya ditulis khusus untuknya.
3. Casama memeriksa sendiri: setiap menit selama satu jam pertama, lalu setiap jam. **Periksa lagi** memeriksa sekarang. Di samping setiap data, kamu melihat apakah Casama sudah bisa menemukannya.
4. Setelah datanya ditemukan, domain mendapat sertifikatnya (biasanya beberapa menit), lalu menampilkan **Aktif**. Pengunjung ke alamat Casama situs itu diarahkan ke domainmu sejak saat itu.

### `www` dan domain utama

Mengetik `crumbbakery.com` atau `www.crumbbakery.com` akan menghubungkan keduanya. `www` selalu berfungsi: cukup satu data CNAME. Apakah `crumbbakery.com` sendiri bisa membuka situs tergantung perusahaan DNS-mu:

| DNS-mu | Yang kamu tambahkan untuk `crumbbakery.com` |
|---|---|
| Cloudflare | CNAME di root (Cloudflare meratakannya), diatur ke **DNS only**, ditambah data TXT |
| Lainnya | Aktifkan **forwarding** dari `crumbbakery.com` ke `https://www.crumbbakery.com` di registrarmu |

Layar domain menyebutkan mana yang berlaku. Satu host menjadi **utama**; setiap host lain dari situs itu mengarahkan pengunjung ke sana. **Jadikan utama** mengubahnya.

### Menjaga tetap terhubung

- Data DNS tetap terpasang selama domain menampilkan situsmu. Casama memeriksa sekali sehari bahwa data itu masih ada. Jika hilang selama 7 hari berturut-turut, domain **terputus**, dan kamu mendapat email. Pasang lagi datanya lalu ketuk **Periksa lagi**.
- Data yang tidak pernah ditemukan akan diabaikan setelah 7 hari, begitu juga sertifikat yang tidak kunjung datang setelah 72 jam; domain menampilkan **Perlu perhatian** dan alasannya. **Periksa lagi** memulai dari awal.
- Satu domain hanya milik satu ruang kerja dalam satu waktu. Jika ruang kerja lain mulai menghubungkannya tetapi tidak pernah menambahkan datanya, kamu bisa mengambil alihnya setelah satu jam. Jika ruang kerja lain sudah membuktikannya, Casama menampilkan data TXT untuk ditambahkan sebagai bukti bahwa domain itu milikmu, lalu memindahkannya.
- **Putuskan** menghapus domain yang terhubung dari Casama. Hapus juga datanya di perusahaan DNS-mu.

Bot bisa mengarahkan salah satu situsnya sendiri ke domain yang sudah dimiliki ruang kerja dengan `domains.connect`. Bot selalu bertanya dulu. Bot tidak bisa menghubungkan, membeli, atau memindahkan domain.

## Beli domain

Di Casama Cloud, admin ruang kerja dengan paket berbayar bisa membeli domain untuk situs tanpa menyentuh DNS.

1. Di **Pengaturan** → **Domain**, ketuk **Cari domain** lalu ketik nama atau beberapa kata. Casama menampilkan nama dengan setiap akhiran yang dijualnya (.com .net .org .co .io .app .dev .xyz .me .info), dengan harga tahun pertama dan harga perpanjangannya. Nama yang sudah dipakai dan nama premium ditampilkan abu-abu.
2. Ketuk **Beli**. Pertama kali, isi detail pendaftar: orang atau bisnis tempat domain didaftarkan. Email-nya awalnya memakai email akunmu. Centang bahwa kamu menerima [ketentuan domain](/guide/domain-terms).
3. Bayar di browser. Dengan **Perpanjang otomatis** aktif, pembayaran itu juga menyimpan metode pembayaranmu untuk perpanjangan, dan pembelian berikutnya ditagihkan ke metode itu tanpa langkah browser.
4. Casama mendaftarkan domain, mengatur DNS-nya, dan mengarahkannya ke situs yang kamu pilih. Domain aktif dalam beberapa menit, tanpa ada yang perlu kamu tambahkan.

Yang perlu diketahui:

- **Harga belum termasuk pajak**; penyedia pembayaran menambahkan pajak jika berlaku. Harga perpanjangan dihitung dari biaya registrar pada hari itu dan ditampilkan di layar domain serta di pemberitahuan sebulan sebelumnya.
- **Penjualan bersifat final setelah domain terdaftar.** Jika domain yang sudah dibayar tidak bisa didaftarkan (orang lain mendapatkannya lebih dulu, harganya naik, atau registrar menolaknya), Casama otomatis mengembalikan uangmu sepenuhnya dan memberitahumu.
- **Konfirmasi email pendaftar.** Dalam 15 hari, registrar mengirim email ke alamat pendaftar; buka dan konfirmasi. Aturan domain mewajibkannya, dan domain berhenti berfungsi sampai langkah ini selesai. Layar domain menampilkan langkah ini sampai selesai.
- Domain didaftarkan untuk satu tahun sekaligus dan diperpanjang setiap tahun. Detail pendaftaran bersifat privat: registrar menyembunyikannya dari pencarian publik tanpa biaya.
- Satu ruang kerja bisa membeli 3 domain dalam 30 hari pertamanya dan 10 per bulan setelahnya. Pembelian pertama ruang kerja yang benar-benar baru diperiksa Casama sebelum didaftarkan, yang bisa memakan waktu beberapa jam.
- Pembelian dan perpanjangan tampil di web, aplikasi desktop, serta aplikasi iPhone, iPad, dan Mac di App Store AS. Di aplikasi Android, dan aplikasi App Store di negara lain, kamu bisa melihat, menghubungkan, dan mengelola domainmu serta mematikan perpanjangan otomatis; beli atau perpanjang dari Casama di web atau aplikasi desktop.

Bot bisa mencari nama dan harga dengan `domains.search`, dan balasannya menautkan ke **Cari domain**. Hanya orang yang bisa membeli domain.

## Merawat domain yang dibeli

Semua hal tentang domain yang dibeli ada di layarnya di **Pengaturan** → **Domain**.

### Perpanjangan

- **Perpanjang otomatis** (aktif secara bawaan) menagih metode pembayaran yang disimpan saat pembelian sekitar dua minggu sebelum domain kedaluwarsa, dengan harga perpanjangan hari itu. Jika penagihan gagal, Casama memberitahumu dan mencoba lagi 10, 7, dan 3 hari sebelumnya.
- Kamu mendapat pemberitahuan dan email sebulan sebelumnya (dengan harga dan apakah akan ditagih), seminggu sebelumnya, dan sehari sebelumnya. Ini pemberitahuan wajib tentang sesuatu yang kamu miliki, jadi tetap dikirim meski email lain dimatikan.
- **Perpanjang sekarang** memperpanjang selama setahun kapan saja, di browser. Memperpanjang lebih awal tidak pernah menghilangkan hari: setahun ditambahkan ke tanggal kedaluwarsa saat ini.
- Dengan **Perpanjang otomatis** mati, kamu tetap mendapat setiap pemberitahuan dan tidak ada yang ditagih.

### Jika kedaluwarsa

- Pada tanggal kedaluwarsanya, domain berhenti berfungsi, begitu juga situs di dalamnya.
- Selama 25 hari setelahnya, domain masih bisa diperpanjang dengan harga normal lewat **Perpanjang sekarang**. Kamu mendapat pengingat 3 hari dan 20 hari setelahnya.
- Setelah itu, registrar mengambilnya kembali. Domain mungkin masih bisa dipulihkan untuk sementara waktu, dengan biaya pemulihan, dengan menghubungi dukungan; hal itu tidak dijamin.

### Data DNS

**Data DNS** menampilkan data domain, dibaca langsung dari registrar. Tambah, ubah, atau hapus data A, AAAA, CNAME, MX, TXT, dan SRV: untuk email di penyedia lain (MX, SPF, DKIM, DMARC), subdomain yang diarahkan ke tempat lain, atau data verifikasi situs. Data yang dipakai situs Casama-mu ditandai dan dikunci; memutuskan situs itulah yang menghapusnya.

Menampilkan situs lain di subdomain (`shop.bakery.com`) tidak butuh data apa pun: hubungkan saja, dan Casama menambahkan datanya sendiri.

### Detail kontak dan email pendaftar

**Detail Kontak** mengubah detail pendaftar untuk setiap domain yang dibeli ruang kerja. Email yang diubah harus dikonfirmasi lagi: registrar mengirim email ke alamat baru. Sampai email pendaftar dikonfirmasi, layar domain menampilkan langkah itu, dengan **Kirim lagi**, dan Casama mengingatkanmu 3, 7, dan 12 hari setelah pembelian.

### Memindahkan domain ke registrar lain

1. Di layar domain, ketuk **Pindah ke registrar lain**. Domain baru tidak bisa dipindahkan selama 60 hari setelah pembelian (aturan domain); layar menampilkan tanggalnya.
2. Pemilik ruang kerja mengetik nama domain untuk mengonfirmasi. Kamu mungkin diminta masuk lagi.
3. Casama membuka kunci domain dan menampilkan kode transfernya sekali. Berikan kode itu ke registrar baru. Pemilik mendapat email bahwa kode telah diterbitkan, dan admin mendapat pemberitahuan.
4. **Kunci lagi** mengunci ulang domain jika kamu berubah pikiran; Casama mengunci ulang setelah 14 hari jika belum ada transfer yang dimulai.

Saat pemindahan selesai, domain tampil sebagai terhubung: situs tetap aktif selama DNS domain di registrar baru masih mengarah ke sini.

### Menghapus ruang kerja yang punya domain yang dibeli

Domain tetap terdaftar atas nama pendaftarnya sampai kedaluwarsa, tetapi berhenti diperpanjang dan situsnya offline. Pendaftar mendapat satu email yang memberitahukannya, dan bisa meminta kode transfer ke dukungan untuk memindahkannya.

## Batasan

| | Gratis | Plus | Pro | Max |
|---|---|---|---|---|
| Situs aktif | 1 | 3 | 10 | 50 |
| Domain (terhubung atau dibeli) | 0 | 1 | 5 | 20 |
| Mesin pencari boleh mencantumkan situs | Tidak | Ya | Ya | Ya |

Saat kamu mencapai batas, batalkan penerbitan sebuah situs sebelum menerbitkan yang lain, atau upgrade. Server host mandiri tidak punya batas.

Jika paketmu berubah dan ruang kerjamu punya lebih banyak domain daripada yang disertakan, tidak ada yang berubah selama 14 hari; kamu diberi tahu pada hari pertama dan kesepuluh. Setelah itu, domain terbaru yang melebihi batas **dijeda**: pengunjung diarahkan ke alamat Casama situs itu sendiri, yang tetap berfungsi. Tidak ada yang dihapus, dan upgrade akan mengembalikannya dalam satu jam.

Situs langsung berhenti tayang saat halamannya dijadikan privat, dihapus dari Pustaka, diturunkan setelah dilaporkan, atau saat ruang kerjanya ditangguhkan. Membatalkan penghapusan akan mengembalikannya.

## Siapa yang bisa menerbitkan

Siapa saja yang bisa mengubah halaman: orang yang menjadi tujuan halaman itu dan orang-orang yang mengelola bot. Di Casama Cloud, kamu perlu sudah mengonfirmasi alamat email-mu.

## Server host mandiri

Alamat situs mati sampai server punya domain situs, dan domain yang terhubung memerlukan server yang bisa membuat sertifikat untuknya. Lihat [Konfigurasi](/self-hosting/configuration#sites-and-domains). Di server host mandiri, data TXT selalu wajib.
