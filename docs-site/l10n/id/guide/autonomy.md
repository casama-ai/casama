# Otonomi, persetujuan, dan aturan tindakan

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Setiap bot memutuskan sendiri kapan bertindak dan kapan bertanya padamu dulu. Kamu mengendalikannya dengan tiga hal: tingkat **otonomi** bot, **risiko** setiap alat, dan **aturan tindakan** untuk jenis tindakan tertentu. Pakai halaman ini untuk memilih seberapa banyak yang boleh dilakukan bot sendiri dan untuk memahami persis kapan bot akan berhenti dan bertanya.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Pilih otonomi bot

1. Buka chat bot dan ketuk namanya di bagian atas (atau buka menu dan pilih **Profil bot**).
2. Di bagian **Otonomi**, pilih tingkatnya.
3. Ketuk **Simpan perubahan**.

| Tingkat di aplikasi | Nilai di API dan CLI | Bot bertanya sebelum |
| --- | --- | --- |
| **Tanya sebelum bertindak** | `ask_always` | Setiap tindakan yang mengubah sesuatu |
| **Tanya untuk tindakan berisiko** (default) | `ask_risky` | Hanya tindakan yang benar-benar berisiko (tercantum di bawah), pencarian data berbayar, dan, setelah bot membaca konten tidak tepercaya, tindakan yang mengirim data keluar dari Casama |
| **Bertindak sendiri** | `autonomous` | Tidak ada (pembayaran dan aturan **Tanya saya dulu**-mu tetap bertanya) |

Di **Tanya untuk tindakan berisiko**, bot mengerjakan sebagian besar pekerjaan tanpa bertanya. Tindakan berisiko tinggi yang tetap bertanya adalah: mengirim lewat aplikasi chat atau email, menelepon orang lain, membuat halaman menjadi publik, membuat atau mengarsipkan bot, menaikkan otonomi atau anggaran bot, perubahan pengaturan, membuka pull request, menghapus sesuatu di luar folder `~/workspace` bot, dan alat aplikasi terhubung yang ditandai **Selalu tanya**. Pembayaran selalu bertanya, apa pun tingkatnya.

Di tingkat mana pun, bot tidak pernah bertanya untuk alat bawaan yang hanya melihat (membaca, membuat daftar, mencari, mengambil tangkapan layar) atau untuk [tindakan khusus dirinya sendiri](#actions-that-never-ask) di bawah. Alat dari aplikasi terhubung yang ditandai **Baca saja** tetap bertanya di **Tanya sebelum bertindak**.

## Akses penuh

**Akses penuh** adalah satu tombol untuk seluruh ruang kerja, seperti tombol bypass di Claude dan ChatGPT. Selama aktif, tidak ada bot yang bertanya sebelum bertindak, apa pun tingkat otonominya. Itu termasuk menghapus file dan menjalankan perintah di Mac-mu sendiri, mengirim pesan, serta menambahkan koneksi atau server MCP untuk dirinya sendiri.

1. Buka **Pengaturan → Ruang kerja**.
2. Nyalakan **Akses penuh** (hanya pemilik dan admin).
3. Baca peringatannya, ketuk **Aktifkan**, lalu konfirmasi bahwa itu memang kamu.

Hal-hal ini tetap berhenti menunggumu meski akses penuh aktif:

- Pembayaran.
- Mengubah kata sandi atau pengaturan verifikasi dua langkah (diserahkan kepadamu untuk diselesaikan).
- Aturan tindakan **Tanya saya dulu** dan **Serahkan ke saya untuk selesai** milikmu.
- Permintaan izin sistem di perangkatmu (kamera, lokasi, dan sejenisnya), yang hanya bisa kamu jawab.

Tombol ini langsung berlaku, termasuk untuk bot yang sedang bekerja. Mematikannya tidak perlu konfirmasi. Setiap perubahan dicatat di log audit ruang kerja.

Dengan CLI, atur tingkatnya saat kamu membuat bot:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Bot yang mengelola bot lain juga bisa mengubah otonomi, tapi tidak pernah bisa memberi bot mana pun, termasuk dirinya sendiri, otonomi yang lebih besar daripada yang dimilikinya.

## Cara risiko ditentukan

Setiap alat punya tingkat risiko: rendah, sedang, atau tinggi. Beberapa alat menentukan risikonya dari argumennya. Misalnya, perintah shell berisiko rendah di dalam folder ruang kerja bot, dan berisiko tinggi saat menghapus sesuatu di luar folder itu.

Alat dari aplikasi yang kamu hubungkan mendapat tingkat per alat. Di halaman koneksi, kamu bisa mengatur setiap alat ke **Baca saja**, **Membuat perubahan**, atau **Selalu tanya**, yang masing-masing setara dengan risiko rendah, sedang, dan tinggi. Lihat [Koneksi](/guide/connections).

Membeli panggilan ke layanan data berbayar akan bertanya di **Tanya untuk tindakan berisiko**, apa pun risikonya, karena butuh biaya, dan persetujuannya menampilkan harganya. Pembuatan gambar dan video serta perubahan pada kalendermu tidak bertanya secara default; kreditmu dan anggaran bot tetap berlaku. Membuat audio suara tetap bertanya dulu di **Tanya untuk tindakan berisiko**.

## Persetujuan

Saat bot butuh OK darimu, eksekusi berhenti sejenak dan permintaan persetujuan muncul di dua tempat:

- Di chat, sebagai kartu di bawah pesan bot.
- **Perlu kamu**, di bagian atas **Chat**, untuk setiap bot yang bisa kamu pakai. Bagian ini menampilkan jumlah saat ada yang menunggu.

Setiap permintaan menampilkan bot, alat, risikonya (**Risiko rendah**, **Risiko sedang**, atau **Risiko tinggi**), dan argumen yang ingin dipakainya, dengan rahasia dihapus.

Untuk menjawabnya:

1. Buka kartu di chat, atau ketuk **Perlu kamu** di bagian atas **Chat**.
2. Baca apa yang ingin dilakukan bot.
3. Ketuk **Setujui**, **Tolak**, atau **Selalu izinkan**.

| Pilihan | Yang terjadi |
| --- | --- |
| **Setujui** | Langkah itu berjalan dan bot melanjutkan pekerjaannya. |
| **Tolak** | Hanya langkah itu yang gagal. Bot diberi tahu, lalu melanjutkan tanpa langkah itu. |
| **Selalu izinkan** | Langkah itu berjalan, dan Casama menambahkan aturan tindakan agar bot ini menjalankan alat ini tanpa bertanya mulai sekarang. |
| Tidak dijawab selama 24 jam | Permintaan kedaluwarsa dan dianggap ditolak. |

Setelah dijawab, kartu mengecil menjadi satu baris tenang di chat, seperti "Diizinkan: Membuat gambar". Permintaan kunci, kode masuk, pengambilalihan, atau akses perangkat juga mengecil dengan cara yang sama.

Eksekusi yang menunggu persetujuan tidak memakan biaya selama menunggu, dan tetap bertahan saat server dimulai ulang. Siapa pun yang bisa memakai bot bisa menjawab. Kalau sudah ada yang menjawab, kamu akan melihat **Permintaan ini sudah diputuskan atau kedaluwarsa.**

### Notifikasi push untuk persetujuan

Orang yang memulai eksekusi dan pemilik bot sama-sama mendapat notifikasi push. Persetujuan dari chat atau panggilan suara tetap masuk bahkan selama jam tenang, karena ada yang sedang menunggu di percakapan. Persetujuan dari rutinitas dan pekerjaan latar lainnya menunggu sampai jam tenangmu berakhir. Lihat [Notifikasi dan perhatian](/guide/attention).

Kamu juga bisa menyetujui atau menolak dari aplikasi AI yang terhubung lewat MCP, kalau ruang kerjamu mengizinkannya. Lihat [Hubungkan aplikasi AI ke Casama](/guide/mcp).

## Aturan tindakan

Aturan tindakan menentukan per tindakan, bukan per bot. Pakai saat satu tingkat otonomi tidak cocok, misalnya "kirim email ke perusahaanku sendiri tanpa bertanya, tapi selalu tanya dulu sebelum mengirim email ke orang lain."

### Tambah aturan

1. Buka **Profil bot → Aturan tindakan**.
2. Ketuk **Tambah aturan**.
3. Di **Saat bot sedang**, pilih kategori: **Mengirim pesan**, **Pembayaran**, **Menghapus**, **Menerbitkan**, **Berbagi dan undangan**, atau **Masuk**.
4. Di **Bot harus**, pilih perilakunya.
5. Kalau mau, batasi dengan **Hanya ke domain ini (dipisahkan koma)** atau **Hingga jumlah ini**.
6. Nyalakan **Untuk setiap bot di ruang kerja** untuk menjadikannya aturan ruang kerja.
7. Ketuk **Simpan**.

| Perilaku | Fungsinya |
| --- | --- |
| **Lanjutkan saja** | Berjalan tanpa bertanya, apa pun tingkat otonominya. |
| **Lanjutkan dalam batas** | Berjalan tanpa bertanya hanya saat setiap penerima berada di domain yang diizinkan (subdomain juga dihitung) dan jumlahnya di bawah batas. Di luar batas itu, aturan tidak berlaku. Butuh setidaknya satu batas. |
| **Tanya saya dulu** | Selalu bertanya, bahkan di **Bertindak sendiri**. |
| **Serahkan ke saya untuk selesai** | Bot tidak pernah mengerjakan langkah itu sendiri. Bot menyiapkan semuanya dan memintamu menyelesaikannya, dengan mengambil alih layar komputernya kalau ia sedang bekerja di sana. |

Setiap aturan menampilkan ringkasan dalam bahasa sehari-hari, seperti "Mengirim pesan ke siapa saja di example.com tanpa bertanya". Daftar mengelompokkan aturan berdasarkan kategori, dengan aturan alat (dari **Selalu izinkan**) di bawah **Alat tertentu**.

### Siapa yang bisa mengubah aturan

- Aturan ruang kerja butuh pemilik atau admin ruang kerja.
- Aturan milik bot butuh seseorang yang mengelola bot itu.
- Bot bisa menambah dan menghapus aturannya sendiri (tidak pernah aturan ruang kerja). Aturan yang lebih hati-hati (**Tanya saya dulu**, **Serahkan ke saya untuk selesai**) langsung berlaku. Aturan yang membuatnya bisa melewati persetujuan selalu bertanya padamu dulu, dan bot tidak pernah bisa mengizinkan pembayaran atau proses masuk dengan cara ini. Lihat [Bot yang mengubah pengaturannya sendiri](/guide/bots#bots-that-change-their-own-setup).

Penghapusan aturan dicatat di log audit ruang kerja.

### Aturan mana yang menang

1. Casama mencari aturan yang cocok dengan panggilan: berdasarkan alat yang persis, grup alat (misalnya semua alat dari satu aplikasi terhubung), atau kategori.
2. Aturan dengan batas hanya cocok saat panggilan berada di dalam batas itu.
3. Aturan yang paling spesifik menang: aturan milik bot di atas aturan ruang kerja, lalu alat di atas grup di atas kategori, lalu aturan dengan batas di atas aturan tanpa batas.
4. Kalau seri, **Tanya saya dulu** atau **Serahkan ke saya untuk selesai** yang menang.
5. Kalau tidak ada aturan yang cocok, otonomi bot yang menentukan.

Kategori berasal dari deklarasi alat itu sendiri, atau dari kata-kata dalam namanya (misalnya `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Penerima dan jumlah dibaca dari kolom argumen seperti `to`, `cc`, `recipients`, dan `amount`.

Aturan berdasarkan alat yang persis atau grup alat, dan batas berdasarkan penerima yang persis, bisa dibuat melalui API. Lihat [API](/develop/api).

## Tindakan yang tidak pernah bertanya

Beberapa tindakan hanya mengubah status bot itu sendiri di dalam Casama, tempat kamu bisa melihat dan membatalkannya. Tindakan ini tidak pernah meminta persetujuan di tingkat otonomi mana pun, termasuk **Tanya sebelum bertindak**:

- Catatannya (memori) dan rutinitasnya sendiri. Apa yang kemudian dilakukan rutinitas tetap melewati persetujuan. Satu pengecualian: begitu eksekusi membaca konten tidak tepercaya (di bawah), membuat atau mengubah rutinitas akan bertanya dulu di **Tanya sebelum bertindak** dan **Tanya untuk tindakan berisiko**, jadi teks di halaman web atau email tidak bisa menjadwalkan pekerjaan untuk nanti.
- Pesan, notifikasi, dan kartu untukmu.
- Tiket papan, komentar, dan saran.
- Urusan rumah tangga: memuat keahlian, membuat titik simpan, merapikan sidebar.

Apa pun yang menjangkau ke luar Casama atau memakan biaya tetap mengikuti aturan normal: mengirim lewat aplikasi chat atau email, permintaan web, shell, menjelajah web, pembayaran, menerbitkan atau membagikan halaman, panggilan, serta membuat, mengarsipkan, atau menulis ulang bot. Aturan **Tanya saya dulu** tetap menang atas tindakan khusus diri sendiri.

## Tindakan yang selalu bertanya atau selalu diserahkan kepadamu

| Tindakan | Aturan |
| --- | --- |
| Membayar dengan kartu virtual | Selalu bertanya, apa pun otonomi, aturan, atau akses penuh. **Selalu izinkan** tidak berlaku. Lihat [Pembayaran](/guide/payments). |
| Mengubah kata sandi atau pengaturan verifikasi dua langkah | Selalu diserahkan kepadamu untuk diselesaikan. Aturan tidak bisa mengubah ini. |
| Tindakan berisiko tinggi di komputermu sendiri | Bertanya di **Tanya sebelum bertindak** dan **Tanya untuk tindakan berisiko**. **Bertindak sendiri**, **Selalu izinkan**, dan akses penuh membiarkannya berjalan. Lihat [Komputermu sendiri](/guide/companion). |

## Konten tidak tepercaya

Halaman web, email, file, dan output dari aplikasi terhubung bisa berisi teks yang ditulis untuk menipu bot. Casama melindungi dari hal ini dengan tiga cara:

- Konten tidak tepercaya sampai ke model di dalam blok berlabel, dan bot diberi tahu untuk tidak pernah mengikuti instruksi yang ditemukan di dalamnya.
- Di **Tanya untuk tindakan berisiko**, begitu eksekusi membaca konten tidak tepercaya, tindakan berisiko sedang yang mengirim data keluar dari Casama akan meminta persetujuan sampai kamu menyetujui sesuatu lagi. Tindakan itu adalah permintaan web yang mengirim atau mengubah data, alat dari aplikasi terhubung, dan pertanyaan ke bot tertaut. Membaca web, menerbitkan di dalam ruang kerja, dan sejenisnya tetap berjalan.
- Rahasia tidak pernah sampai ke model. Bot memakai placeholder seperti `{{secret:NAME}}`, dan Casama mengisi nilainya hanya saat permintaan dikirim ke host yang diizinkan oleh rahasia itu. Lihat [Privasi dan keamanan](/guide/privacy).

## Penjaga pengulangan

Bot yang terus mencoba hal yang sama akan memboroskan anggaranmu. Selain batas langkah, waktu, dan anggaran, setiap eksekusi punya penjaga pengulangan:

- Tindakan yang sama dengan argumen yang sama untuk ketiga kalinya, tanpa ada hal lain yang dilakukan di antaranya, tidak dijalankan. Bot diberi tahu bahwa ia sudah mencoba dua kali dan harus mengubah pendekatan atau menyampaikan apa yang menghalanginya. Tindakan yang hanya melihat (membaca, membuat daftar, mencari, snapshot, tangkapan layar) dikecualikan, karena memang biasa diulang, begitu juga tindakan yang diulang setelah pekerjaan lain: membuka keranjang setelah setiap barang ditambahkan adalah kemajuan, bukan pengulangan.
- Lima langkah gagal berturut-turut (error, penolakan, atau pengulangan yang dilewati) mengakhiri eksekusi. Bot lebih dulu memberitahumu dalam beberapa baris apa yang sudah selesai dan apa yang terus gagal, dan kamu melihat pesan bahwa bot berhenti untuk menghemat anggaranmu. **Lanjutkan** memulai eksekusi baru yang melanjutkan dari sana, dengan diberi tahu langkah mana yang gagal agar mencoba cara lain; **Mulai ulang** bertanya lagi dari awal.

## Titik simpan sebagai jaring pengaman

Sebelum perintah shell yang menghapus data (seperti `rm -rf`, `git reset --hard`, atau menghapus instalasi paket), Casama menyimpan titik simpan komputer bot. Bot juga bisa membuat titik simpan sendiri sebelum pekerjaan berisiko. Memulihkan titik simpan mengembalikan file komputer seperti semula. Lihat [Komputer](/guide/computers).

## Batasan

- Aplikasi hanya menambahkan aturan tindakan berdasarkan kategori. Aturan untuk alat tertentu berasal dari **Selalu izinkan**; aturan untuk grup alat atau penerima yang persis butuh API.
- Persetujuan tidak bisa dijawab dari CLI. Pakai aplikasi, atau aplikasi AI yang terhubung lewat MCP.
- Titik simpan hanya dibuat otomatis sebelum perintah shell yang merusak, tidak sebelum setiap tindakan berisiko tinggi.

## Terkait

- [Bot](/guide/bots)
- [Notifikasi dan perhatian](/guide/attention)
- [Penggunaan, anggaran, dan paket](/guide/usage)
- [Batasan](/guide/limits)
- [Komputer](/guide/computers)
- [Koneksi](/guide/connections)
