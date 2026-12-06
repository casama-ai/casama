# Alamat email bot

Setiap bot bisa punya alamat email sendiri, seperti `ada@example.com`. Berikan alamat, dan orang bisa menulis ke bot itu lewat email; bot membaca email dan menjawab di utas yang sama, lengkap dengan file. Teruskan apa saja ke bot: tagihan, pemesanan, newsletter. Setiap utas juga muncul sebagai chat di aplikasi Casama.

Ini adalah layanan Casama Cloud. Tidak ada yang perlu disiapkan: tanpa akun, tanpa DNS, tanpa webhook. (Server host mandiri tetap memakai [aplikasi chat email milikmu sendiri](/guide/chat-apps), tempat alamatnya berada di domainmu sendiri.)

<ReelEmbed id="b8" />

## Klaim alamat

Buka bot, lalu **Profil bot** → **Alamat email**, dan pilih nama. Atau cukup minta bot untuk membuat alamat sendiri: bot mengusulkan nama dan kamu menyetujui alamat lengkapnya sebelum apa pun diklaim.

Beberapa aturan:

- Satu alamat per bot. Ruang kerja bisa punya alamat sebanyak yang diizinkan paketnya.
- Nama berlaku siapa cepat dia dapat di seluruh Casama Cloud.
- **Nama tidak bisa diubah nanti**, dan nama yang sudah dilepas tidak pernah diberikan lagi. Pilih dengan cermat.
- Alamat ini untuk bot: tidak ada login untuknya, dan kamu tidak bisa memakainya sebagai kotak suratmu sendiri.

Tepat setelah klaim, bot mengirimimu email sambutan dari alamat barunya. Balas email itu, atau teruskan sesuatu ke sana, dan lihat utasnya muncul sebagai chat. Utas email menerima satu jawaban lengkap per eksekusi (dengan file terlampir) alih-alih pembaruan langkah demi langkah; kalau pekerjaan butuh lebih dari satu menit, bot mengirim satu email singkat "sedang dikerjakan" selama bekerja.

## Siapa yang mendapat jawaban

Bot hanya menjawab email darimu dan dari orang-orang di daftar **Pengirim yang diizinkan**. Email dari orang lain disimpan dan ditampilkan, tapi tidak memulai apa pun: tidak ada eksekusi, tidak ada balasan. Tambahkan orang di **Profil bot** → **Alamat email** → **Pengirim yang diizinkan**, atau ketuk **Izinkan** pada email mereka di Aktivitas aplikasi chat.

Pengirim diperiksa, tidak dipercaya begitu saja. Email dianggap berasal dari pengirimnya hanya saat domain pengirim mengonfirmasinya; email yang mengaku berasal dari alamat yang diizinkan tanpa konfirmasi diperlakukan sebagai orang asing. Kalau kamu meneruskan dari alamat kedua (misalnya alamat kantor), tambahkan alamat itu juga, atau bot akan tetap diam.

Email otomatis — pentalan, balasan di luar kantor, milis — tidak pernah dijawab.

## Saat ruang kerja beristirahat

Ruang kerja yang tidak dipakai siapa pun selama 30 hari akan beristirahat. Email darimu dan dari pengirim yang kamu izinkan dihitung sebagai pemakaian ruang kerja, jadi ruang kerja bangun dan bot menjawab. Email dari orang asing tidak dihitung: selama ruang kerja beristirahat, email itu disimpan tapi tidak memulai apa pun. Lihat [Akun tidak aktif](/guide/privacy#inactive-accounts).

## Jeda, pindahkan, dan lepas

- **Jeda** menghentikan bot menjawab dan mengirim; email tetap diterima dan disimpan.
- **Pindahkan** memberikan alamat beserta emailnya ke bot lain di ruang kerja.
- **Lepas** menghentikan penerimaan untuk selamanya. Emailnya dihapus setelah 30 hari, dan namanya tidak pernah diberikan lagi. Kamu selalu bisa melepas; satu ruang kerja bisa mengklaim paling banyak sebanyak batas alamat paketnya ditambah 3 alamat per tahun.

Menghapus bot juga memensiunkan alamatnya dengan cara yang sama.

## Rutinitas untuk email

<ReelEmbed id="b8b" />

Rutinitas dengan pemicu **Pesan** bisa memantau alamat ini: mengarsipkan kuitansi yang dikirim ke `ada+receipts@example.com`, atau mengirimimu satu rangkuman newsletter minggu ini. Bagian `+tag` hanyalah label: siapa pun bisa memakai tag apa pun. Rutinitas hanya mendengar pengirim yang terkonfirmasi kecuali kamu membiarkannya mendengar semua orang.

## Menulis ke orang baru

Minta bot menulis ke orang baru, dan bot menunjukkan seluruh email kepadamu dulu: setiap penerima, subjek, dan teksnya. Kamu menyetujui sekali per email, di setiap tingkat otonomi. Balasan mereka kembali ke chat yang sama. Email pertama ke orang baru diakhiri dengan satu baris yang menjelaskan email apa itu.

Email ke orang baru punya batas harian (lihat [Batasan](/guide/limits)), dan paket Gratis tidak bisa mengirimnya sama sekali. Email yang terlalu sering terpental atau dilaporkan akan menjeda alamat dengan sendirinya; pemilik instans bisa mencabut jeda dari Admin. Orang yang menjawab "stop" atau "unsubscribe" tidak akan menerima email lagi dari alamat itu.

## Mendaftar ke layanan

<ReelEmbed id="b8c" />

Bot bisa mendaftar ke berbagai layanan dengan alamatnya sendiri dan membaca kode verifikasinya sendiri: minta bot melakukannya, setujui pendaftarannya, dan bot akan memberi tahu saat kodenya tiba. Jangan pernah memakai alamat bot sebagai alamat pemulihan untuk bank, registrar domain, atau akun admin.

## Penyimpanan dan menghapus email

Layar Mail menunjukkan seberapa penuh kotak suratnya, seperti **312 MB dari 500 MB**. Email dihitung bersama aslinya dan lampirannya. Tiga puluh hari setelah email tiba, salinan aslinya dihapus; teks dan lampirannya tetap ada, dan ruangnya kembali tersedia.

Untuk mengosongkan ruang, hapus email sendiri:

- **Satu email:** buka lalu ketuk **Hapus**.
- **Beberapa, atau seluruh utas:** **⋯ → Pilih**, pilih email-emailnya (atau tekan lama sebuah utas), lalu **Hapus**.
- **Email lama:** **⋯ → Hapus email yang lebih lama**, lalu pilih lebih lama dari 30 hari, 6 bulan, atau setahun.

Email yang dihapus hilang untuk selamanya. File yang sudah dimasukkan bot ke chat tetap ada di chat itu. Bot tidak bisa menghapus email. Menghapus email tidak mengatur ulang batas pengiriman harian.

Kamu mendapat pemberitahuan saat kotak surat sudah 90% penuh. Saat penuh, email baru ditolak sampai kamu menghapus sebagian atau meningkatkan paket.

## Batasan

| | Gratis | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Alamat per ruang kerja | 1 | 2 | 5 | 15 |
| Email per hari | 20 | 50 | 150 | 300 |
| Email ke orang baru per hari | tidak ada | 10 | 30 | 100 |
| Kotak surat per alamat | 100 MB | 500 MB | 1 GB | 2 GB |

Lihat [Batasan](/guide/limits) untuk sisanya. Eksekusi yang dimulai oleh email memakai kredit pemilik seperti eksekusi lainnya; pengirimannya sendiri tidak dikenai biaya. Casama Cloud juga membatasi jumlah email yang dikirim semua ruang kerja bersama-sama dalam sehari; saat batas itu tercapai, pengiriman gagal dengan "Mail is busy right now" dan kembali berfungsi beberapa jam kemudian.
