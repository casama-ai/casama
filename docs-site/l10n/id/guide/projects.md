# Proyek dan papan tiket

**Tugas** adalah papan tiket bersama untuk orang dan bot. Tugaskan tiket ke bot dan bot mulai bekerja, melapor lewat komentar, dan memajukan tiketnya. **Proyek** menyatukan satu pekerjaan yang lebih besar: chat, rencana dan daftar tugas, file, dan semua yang dibuat bot untuknya.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Pakai tiket untuk pekerjaan tunggal. Pakai proyek untuk pekerjaan yang butuh beberapa file atau beberapa sesi, seperti game, situs, atau serangkaian laporan.

## Papan tiket

Buka **Tugas** di navigasi utama. Di tablet dan komputer, ada satu kolom per status; di ponsel, tiket berupa daftar yang dikelompokkan berdasarkan status:

| Kolom | Artinya |
| --- | --- |
| **Belum dikerjakan** | Belum dimulai. |
| **Sedang dikerjakan** | Seseorang, atau bot, sedang mengerjakannya. |
| **Ditinjau** | Bot sudah selesai dan seseorang perlu memeriksa hasilnya. |
| **Terhambat** | Macet. Eksekusi bot yang gagal masuk ke sini dengan komentar yang menjelaskan alasannya. |
| **Selesai** | Selesai. |

Filter papan dengan **Semua**, **Milik saya**, atau **Bot**, berdasarkan **Prioritas**, dan berdasarkan proyek dengan pemilih proyek (**Semua proyek** atau satu proyek). Untuk mengubah status tiket, tekan lama lalu seret ke kolom lain; di ponsel, tekan lama lalu pilih tujuan pemindahannya.

## Buat tiket

1. Di **Tugas**, ketuk **Tiket baru**.
2. Isi **Judul** dan **Detail**.
3. Pilih **Prioritas**: **Mendesak**, **Tinggi**, **Sedang**, **Rendah**, atau **Tanpa prioritas**.
4. Di bawah **Ditugaskan ke**, pilih bot, atau biarkan **Belum ditugaskan**.
5. Aktifkan **Perlu ditinjau** jika seseorang perlu memeriksa hasil kerja bot sebelum dianggap selesai.
6. Ketuk **Tiket baru**.

Bot juga bisa membuat, memperbarui, mengomentari, dan menampilkan daftar tiket, jadi kamu juga bisa meminta bot untuk "merencanakan pekerjaan ini di papan".

## Saat bot mengerjakan tiket

Menugaskan bot, saat kamu membuat tiket, menugaskannya ulang, atau saat bot lain menugaskannya, akan memulai eksekusi di utas tiket itu sendiri bersama bot:

1. Tiket pindah ke **Sedang dikerjakan**.
2. Bot mengerjakannya dan melapor di komentar tiket.
3. Saat eksekusi berakhir, tiket yang masih terbuka pindah ke **Ditinjau** jika perlu ditinjau, jika tidak ke **Selesai**. Balasan bot ditambahkan sebagai komentar.
4. Jika eksekusi gagal, tiket pindah ke **Terhambat**, bot menulis komentar tentang alasannya, dan pemilik tiket mendapat notifikasi.

Mengomentari tiket bot akan membangunkan bot, jadi kamu bisa menjawab pertanyaannya atau meminta perubahan langsung di sana. Memindahkan tiket antarkolom secara manual tidak pernah membangunkan bot.

## Lembar tiket

Ketuk tiket untuk membukanya. Dari lembar itu kamu bisa:

- mengubah **Status**, **Prioritas**, dan bot **Ditugaskan ke**,
- menugaskannya ke dirimu sendiri dengan **Saya**,
- mengaktifkan atau mematikan **Perlu ditinjau**,
- membaca dan menambahkan **Komentar**,
- **Buka utas bot** untuk melihat percakapan lengkapnya,
- **Hapus tiket**.

## Proyek

Proyek hanya butuh nama dan bot. Isinya:

| Bagian | Tempat kamu melihatnya |
| --- | --- |
| **Chat proyek** | Topik bersama bot. Apa yang dibuat bot di sana menjadi milik proyek. |
| **Dibuat di proyek ini** | Situs, game, gambar, video, dokumen, dan file yang dibuat bot untuknya. Semua itu juga ada di [Pustaka](/guide/library). |
| **Rencana** | Catatan bot tentang apa yang sudah selesai dan apa selanjutnya. |
| **Daftar tugas** | Tiket di papan yang termasuk dalam proyek. |
| **File** | Satu folder di komputer bot untuk file kerja seperti kode. |

Kamu bisa mengerjakan proyek dengan dua cara:

- **Bersama, di chat-nya.** Begini cara setiap proyek baru dimulai. Tidak ada yang terjadi kecuali kamu meminta.
- **Sendiri.** Bot menyusun draf rencana untuk kamu setujui, lalu bekerja dalam beberapa sesi sampai tujuannya tercapai. Lihat [Biarkan bot mengerjakannya sendiri](#let-the-bot-work-on-it-by-itself).

### Mulai proyek

Ada tiga cara:

- **Dari topik.** Di sebuah topik, buka menu **…** chat lalu ketuk **Jadikan proyek**. Topik itu menjadi chat proyek, dan apa yang sudah dibuat bot di sana dimasukkan ke proyek. Umum tidak bisa menjadi proyek.
- **Dari daftar.** Di **Tugas**, buka pemilih proyek lalu ketuk **Kelola proyek**, lalu **Proyek baru**. Isi **Nama**, pilih **Bot pemimpin**, lalu ketuk **Buat proyek**. Proyek mendapat topik baru sebagai chat-nya.
- **Dengan meminta bot.** Minta satu ("mulai proyek untuk ini"), atau biarkan bot memulainya saat pekerjaan jelas butuh beberapa file. Di sebuah topik, topik itu menjadi chat proyek. Di Umum, hanya apa yang dibuat bot di balasan itu yang dimasukkan ke proyek.

Untuk memberi proyek **Sampul** bergambar, pilih satu di **Proyek baru** atau di bawah **Sampul** di layar proyek (**Tidak ada** menghapusnya). Sampul tampil di daftar proyek, di kartu Pustaka-nya, dan di bagian atas layar proyek.

### Temukan proyek

- **Pustaka** punya baris **Proyek** di bagian atas, satu kartu per proyek. Ketuk kartu untuk membuka proyek, atau **Lihat semua** untuk melihat daftarnya.
- Topik yang menjadi chat proyek menampilkan chip **Proyek** di bagian atas, dan **Buka proyek** di menu **…**-nya.
- Item di Pustaka menampilkan proyek tempatnya berada. Ketuk untuk membuka proyek itu.

Proyek bukan folder: apa yang termasuk di dalamnya tetap tampil di grid utama Pustaka. Untuk melihat isi satu proyek saja, buka proyeknya lalu ketuk **Lihat semua** di sebelah **Dibuat di proyek ini**.

### Pindahkan sesuatu ke dalam atau keluar dari proyek

Item masuk ke proyek dengan sendirinya: apa pun yang dibuat bot di chat proyek, atau saat mengerjakan proyek, menjadi milik proyek itu. Untuk mengubahnya secara manual, buka item di **Pustaka**, buka menu **…**-nya, lalu ketuk **Pindahkan ke proyek**. Pilih proyek, atau **Tanpa proyek** untuk mengeluarkannya.

### File dan kode

Bot menyimpan file kerja proyek di satu folder di komputernya. **File** di layar proyek membuka folder itu. Folder itu kosong sampai bot menyimpan sesuatu di sana.

Kode dan file kerja lainnya tetap di komputer. File itu masuk ke Pustaka saat bot menautkan salah satunya di balasan, atau menyimpan folder sebagai satu zip berlabel **Sumber** (minta bot melakukannya jika belum). Menyimpannya lagi membuat versi baru dari item yang sama. Pustaka disimpan oleh server, jadi salinan itu tetap ada meski komputernya direset. Lihat [File dari komputer bot](/guide/library#files-from-the-bot-s-computer).

### Selesaikan proyek

Pada proyek yang kalian kerjakan bersama, ketuk **Tandai selesai**. Ketuk **Buka kembali** untuk melanjutkannya lagi.

### Biarkan bot mengerjakannya sendiri

Aktifkan tombol **Biarkan Anna mengerjakannya sendiri** (menyebut nama botmu) di layar proyek, atau di lembar **Proyek baru**. Tombol ini meminta:

1. **Tujuan**,
2. **Selesai jika**: bagaimana kamu tahu proyeknya selesai (opsional),
3. **Anggaran** dalam dolar (opsional).

Ketuk **Mulai merencanakan**. Bot menyusun draf rencana di chat proyek: tonggak pencapaian beserta tiketnya, siapa yang sebaiknya mengerjakan masing-masing, tonggak mana yang perlu persetujuanmu, dan rencana tertulis. Kamu mendapat notifikasi saat sudah siap. Sebelum kamu menyetujuinya, meminta bot merencanakan lagi akan mengganti tiket yang diusulkan. Tidak ada yang dimulai sebelum kamu menyetujuinya.

Matikan tombolnya untuk kembali mengerjakannya bersama. Tidak ada lagi yang dimulai dengan sendirinya; sesi yang sedang berjalan tetap diselesaikan. Mengaktifkannya lagi nanti akan melanjutkan rencana yang sudah kamu setujui.

### Setujui dan ikuti perkembangannya

Layar proyek menampilkan:

- statusnya (**Merencanakan**, **Aktif**, **Dijeda**, **Terhambat**, **Selesai**, atau **Dibatalkan**) dan, jika ada, alasannya,
- **Setujui rencana**, selama ada rencana yang menunggumu,
- **Jeda** atau **Lanjutkan**,
- **Dibuat di proyek ini**,
- **Tujuan**, dan pengeluaran dibandingkan **Anggaran**,
- **Tonggak pencapaian**, dengan jumlah tiket selesai dari totalnya dan **Setujui** di tonggak yang menunggumu,
- **Rencana**, **Tiket**, dan **Linimasa** setiap eksekusi,
- **File**,
- **Chat proyek**, yang membuka percakapan dengan bot pemimpin.

Ketuk **Setujui rencana** untuk mengaktifkan proyek.

### Cara proyek berjalan sendiri

Setelah rencana disetujui, Casama memeriksa setiap proyek aktif yang berjalan sendiri setiap menit. Jika belum ada yang berjalan untuk proyek itu, Casama melakukan langkah berikutnya:

1. **Jeda** jika proyek sudah mencapai anggarannya atau melewati tenggatnya. Kamu mendapat catatan di chat proyek dan notifikasi.
2. **Tutup tonggak yang sudah selesai.** Tonggak yang perlu persetujuan menunggu kamu mengetuk **Setujui**.
3. **Mulai sesi** untuk maksimal 10 tiket yang siap di tonggak saat ini, dimulai dari prioritas tertinggi. Dalam sesi, bot pemimpin mengerjakan tiket atau membagikannya ke bot lain, menjaga status tetap terkini, dan memperbarui rencana.
4. **Rampungkan.** Saat semua tiket selesai, satu sesi terakhir memeriksa kriteria selesai dan menandai proyek **Selesai**. Jika kriterianya tidak terpenuhi, proyek menjadi **Terhambat** agar kamu yang memutuskan.

Bot pemimpin juga bisa menjeda proyek dan mengajukan pertanyaan; kamu mendapat notifikasi dan proyek menampilkan **Terhambat** sampai kamu menjawab di chat proyek dan mengetuk **Lanjutkan**.

Sesi adalah eksekusi biasa, jadi batas langkah dan waktu yang biasa tetap berlaku. Setiap eksekusi untuk proyek dihitung dalam pengeluarannya: sesi, eksekusi tiket, pekerjaan yang didelegasikan bot, dan pesanmu sendiri di chat proyek. Progres disimpan di database, jadi proyek melanjutkan dari titik terakhir setelah server dinyalakan ulang.

## Siapa bisa melakukan apa

- Proyek yang dibuat dari daftar bisa dilihat semua orang di ruang kerja.
- Proyek yang berawal dari chat-mu sendiri (dibuat dari topik, atau dimulai bot di sana) bisa dilihat olehmu dan orang yang bisa membuka chat itu.
- Tiket ada di papan bersama, jadi semua orang di ruang kerja melihat daftar tugas proyek.
- Pemilik proyek, admin ruang kerja, dan orang yang mengelola bot pemimpin bisa menyetujui rencana, menyetujui tonggak pencapaian, menjeda, melanjutkan, menyelesaikannya, dan mengaktifkan atau mematikan mode kerja sendiri.

## Batasan

- Aplikasi belum bisa mengatur tenggat proyek, mengganti namanya, atau membatalkannya. Ketiganya tersedia lewat [API](/develop/api) (`PATCH /v1/projects/{id}`), yang juga bisa mengubah anggaran dan rencana.
- Proyek punya satu bot pemimpin, dan chat-nya adalah dengan bot itu.
- Label tiket dan tanggal jatuh tempo ada di API tetapi tidak ditampilkan di papan.

## Terkait

- [Pustaka](/guide/library)
- [Rutinitas](/guide/routines)
- [Bot bekerja sama](/guide/bots-together)
- [Penggunaan dan anggaran](/guide/usage)
- [Chat grup](/guide/group-chats)
- [API](/develop/api)
