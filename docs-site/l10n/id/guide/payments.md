# Pembayaran dengan persetujuan

Bot bisa membayar penjual untukmu, seperti menyelesaikan checkout pesanan di situs web, dengan kartu virtual sekali pakai yang kamu setujui setiap kali. Kartu berasal dari akun Stripe Issuing milik ruang kerjamu sendiri, dan bot tidak pernah melihat nomor kartunya.

## Siapkan pembayaran

Pemilik ruang kerja menghubungkan pembayaran sekali saja.

1. Di Stripe, pastikan akunmu punya Issuing.
2. Di Casama, buka **Pengaturan** → **Pengaturan ruang kerja** → **Pembayaran**.
3. Masukkan **Kunci rahasia Stripe (dengan Issuing)**-mu.
4. Di Stripe, tambahkan webhook yang mengarah ke alamat yang ditampilkan di bawah **Arahkan webhook Stripe ke sini**, untuk peristiwa `issuing_authorization.request` dan `issuing_authorization.created`. Tempel **Rahasia penandatanganan webhook**-nya ke Casama.
5. Isi detail pemegang kartu: **Nama di kartu**, email, alamat, dan negara.
6. Atur batasnya (lihat di bawah), lalu ketuk **Simpan**.

Casama memeriksa kunci sebelum menyimpan, menyimpan kunci dan rahasia penandatanganan dalam keadaan terenkripsi, dan membuat pemegang kartu di akun Stripe-mu.

## Batas pengeluaran

| Batas                                 | Bawaan | Yang dibatasi                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Batas ruang kerja per bulan (USD)**   | $500    | Jumlah yang disetujui untuk semua bot bulan ini   |
| **Batas per bot per bulan (USD)**     | $200    | Jumlah yang disetujui untuk setiap bot bulan ini      |

Batas menghitung jumlah kartu yang diterbitkan dan dipakai di bulan kalender berjalan. Permintaan yang akan melewati batas ditolak sebelum kartu apa pun dibuat. Baris **Pembayaran** menunjukkan berapa banyak yang sudah dibelanjakan bulan ini.

## Cara kerja pembayaran

1. Bot meminta izin membayar, dengan penjual, jumlah, mata uang, dan alasannya.
2. Kamu mendapat kartu persetujuan yang menampilkan jumlah dan penjual, seperti "sebesar $89,50". Setujui atau tolak.
3. Saat kamu menyetujui, Casama menerbitkan kartu virtual untuk satu pembelian itu.
4. Bot mengisi formulir checkout. Bot mendapat placeholder, bukan detail kartu, dan Casama mengisikan nomor asli, tanggal kedaluwarsa, dan kode keamanan ke halaman.
5. Saat penjual menagih kartu, Stripe meminta Casama menyetujuinya secara real time. Casama hanya menyetujui tagihan yang benar, lalu membatalkan kartunya.

::: warning Pembayaran selalu bertanya
Setiap pembayaran bertanya padamu terlebih dahulu, apa pun tingkat otonomi bot, izin "selalu izinkan", atau aturan tindakannya. Memilih "selalu izinkan" pada persetujuan pembayaran tidak berpengaruh.
:::

## Aturan kartu

Setiap kartu:

- **Sekali pakai.** Setelah tagihan pertama disetujui, kartu dibatalkan.
- **Terbatas pada jumlah ditambah 5%**, untuk menutup pajak atau selisih kecil.
- **Terbatas satu jam.** Kartu yang tidak dipakai dibatalkan secara otomatis.
- **Terikat pada penjual.** Tagihan hanya disetujui jika ada kata khas dari nama penjual yang disetujui muncul di nama penjual pada tagihan, mata uangnya cocok, jumlahnya dalam batas 5%, dan kartunya masih berlaku.

Beberapa pembelian tidak pernah diizinkan, dan tidak ada aturan yang bisa melonggarkannya. Casama menolaknya sebelum kartu dibuat, berdasarkan penjual dan alasannya:

- Sekuritas, saham, dan pialang
- Kripto
- Kartu hadiah dan kartu prabayar
- Transfer uang dan wire transfer
- Aplikasi pembayaran untuk membayar perorangan

Sebagai pengaman tambahan, setiap kartu juga memblokir kategori penjual berikut: pialang sekuritas, wesel, isi ulang nilai tersimpan dan kartu hadiah, wire transfer, lembaga keuangan, pencairan tunai, dan perjudian.

## Menjaga detail kartu tetap privat

Bot hanya pernah menangani placeholder. Casama mengisinya hanya:

- di alat yang menerima secret, seperti mengisi formulir web atau membuat permintaan HTTP,
- untuk kartu yang diterbitkan bagi eksekusi yang sama, selama kartu itu masih berlaku.

Nilai yang diisikan dibersihkan dari output alat, jadi detail kartu tidak pernah sampai ke model, linimasa, atau log.

## Tinjau pembayaran

Bagian **Pembayaran** di pengaturan ruang kerja mencantumkan lima kartu terbaru, dengan jumlah, penjual, status, dan alasannya. Statusnya meliputi diterbitkan, dipakai, ditolak, kedaluwarsa, dan dibatalkan.

## Batasan

- Pembayaran hanya berfungsi dengan akun Stripe Issuing milikmu sendiri. Kartu yang diterbitkan Casama di Casama Cloud tidak ditawarkan.
- Hanya pemilik yang bisa menyiapkan pembayaran dan mengubah batasnya.
- Batas per bot berlaku untuk setiap bot. Belum ada pengaturan untuk memberi satu bot batas yang berbeda.
- Batas bulanan diatur dalam dolar AS dan dibandingkan dengan jumlah setiap kartu sesuai permintaan, tanpa konversi mata uang.
- Koneksi Stripe mengikuti dokumentasi API publik Stripe dan sudah diuji dengan pengganti, belum dengan akun Issuing sungguhan.

## Terkait

- [Otonomi dan persetujuan](/guide/autonomy)
- [Aplikasi dan koneksi](/guide/connections)
- [Penggunaan dan anggaran](/guide/usage)
- [Privasi dan data](/guide/privacy)
