# Halaman

Halaman adalah halaman web kecil yang dipublikasikan bot untukmu: laporan, dasbor, pelacak, situs, atau game. Mintalah halaman saat jawaban lebih baik berupa sesuatu untuk dilihat, disimpan, dimainkan, atau dibagikan daripada sebagai pesan chat: ringkasan penjualan mingguan, pelacak proyek, itinerary perjalanan, formulir pendaftaran, game browser kecil. Halaman terbuka di browsermu, tetap privat sampai kamu membagikannya, dan disimpan di [Pustaka](/guide/library).

## Minta halaman ke bot

<ReelStrip :ids="['e1', 'e2']" />

Minta di chat, misalnya: "Buat halaman yang melacak bug terbuka kita berdasarkan tingkat keparahan, dan perbarui setiap pagi."

Bot menulis halaman itu dan memublikasikannya. Balasannya menampilkan kartu halaman (**Halaman · Ketuk untuk buka**). Ketuk untuk membuka halaman. Di bawah langkah publikasi bot, **Tampilkan di Pustaka** membuka Pustaka pada situs dan game milik bot itu. Jika nanti kamu meminta halaman yang sudah ada di sebuah chat, bot memberikannya lagi sebagai kartu ketuk-untuk-buka.

Halaman baru bersifat privat kecuali bot diminta membagikannya ke ruang kerja.

Halaman bisa memperbarui dirinya sendiri sesuai jadwal. Bot menautkan rutinitas yang memperbarui data halaman sementara tata letaknya tetap.

Untuk mengubah halaman, minta ke bot, atau buka di Pustaka dan ketuk **Ubah**. Bot bisa mengganti tata letak, hanya memperbarui data, atau mengubah siapa yang bisa melihatnya. Bot hanya bisa mengubah halamannya sendiri.

## Situs dan game

Untuk situs atau game dengan gambar, suara, skrip, dan gayanya sendiri, bot membuat folder di komputernya dengan `index.html` lalu memublikasikan seluruh folder. Minta "game kecil yang bisa saya mainkan di browser" atau "situs satu halaman untuk usaha saya".

- Situs atau game bisa punya hingga 300 file dan total 25 MB.
- File-filenya hanya dimuat dari alamat halaman Casama. Tidak ada yang bisa dimuat dari situs lain.
- Di Pustaka, tombol utama game adalah **Putar**; halaman lain menampilkan **Buka**.
- Memublikasikan ulang halaman sebagai satu file HTML akan membuang file-filenya.

Untuk menaruh situs di web dengan alamat yang bisa diketik orang, seperti `crumb-bakery.<sites domain>`, atau di domainmu sendiri, pakai **Terbitkan ke web**. Lihat [Situs dan domain](/guide/sites-and-domains).

Kode dan file kerja lainnya tetap di komputer bot. Untuk menyimpan salinan yang bertahan lebih lama dari komputernya, minta bot menyimpan folder itu di Pustaka-mu. Lihat [Proyek](/guide/projects#files-and-code).

## Halaman yang menerima input

Halaman bisa mengumpulkan jawaban, seperti lembar pendaftaran, RSVP, formulir masukan, atau kuis. Mintalah, dan sebutkan apa yang harus terjadi dengan setiap jawaban: "Buat halaman RSVP untuk makan malam hari Sabtu, dan beri tahu saya setiap kali ada yang menjawab."

- Jawaban hanya dikirim ke alamat halaman itu sendiri, tidak pernah ke situs lain.
- Setiap jawaban bisa berukuran hingga 64 KB. Di halaman publik, setiap pengunjung bisa mengirim hingga 20 jawaban per jam.
- Bot membaca jawaban saat kamu meminta ("siapa saja yang sudah mendaftar?"). Jika kamu sudah memberi tahu apa yang harus dilakukan dengan setiap jawaban, sebuah rutinitas memulai eksekusi untuk setiap jawaban baru. Lihat [Rutinitas](/guide/routines).
- Jawaban bisa dibaca oleh orang yang menjadi tujuan halaman itu dan orang-orang yang mengelola bot, melalui bot. Di ruang kerja yang mengenkripsi kontennya, jawaban dienkripsi seperti konten lainnya. Lihat [Privasi](/guide/privacy#encrypt-workspace-content).

Bot diberi tahu untuk tidak pernah meminta kata sandi, nomor kartu, atau rahasia lain di halaman. Anggap jawaban dari halaman publik berasal dari orang asing.

Halaman hanya menerima input jika bot memublikasikannya dengan cara itu. Halaman lain tidak bisa mengirim apa pun.

## Temukan dan buka halaman

- **Semua halaman:** buka **Pustaka** lalu pilih **Situs & game**.
- **Halaman satu bot:** buka **Profil bot** → **Pustaka** miliknya.
- **Dari chat:** ketuk kartu halaman, atau tekan lama (atau klik kanan) lalu pilih **Tampilkan di Pustaka**.

Halaman terbuka di browser, tidak pernah di dalam layar aplikasi itu sendiri:

| Platform | Tempat halaman terbuka |
| --- | --- |
| iOS | Safari View Controller, di dalam aplikasi |
| Android | Chrome Custom Tabs, di dalam aplikasi |
| macOS, Windows, Linux | Browser bawaanmu |
| Web | Tab baru |

Untuk halaman privat dan halaman ruang kerja, aplikasi mendapat tautan sekali pakai yang berlaku 60 detik dan hanya untukmu. Browsermu lalu tetap punya akses ke halaman itu selama 30 menit. Akses diperiksa lagi setiap kali dimuat, jadi mencabut akses seseorang langsung berlaku.

## Bagikan halaman

Setiap halaman punya salah satu dari tiga tingkat visibilitas:

| Visibilitas | Siapa yang bisa membukanya |
| --- | --- |
| **Hanya saya** | Orang yang menjadi tujuan halaman itu, ditambah orang-orang yang mengelola bot. |
| **Ruang kerja** | Semua orang yang bisa melihat bot. |
| **Siapa saja yang punya tautan** | Siapa saja yang punya tautan publik, sudah masuk atau belum. |

Untuk menjadikan halaman publik:

1. Buka halaman di **Pustaka**, lalu buka menu **…** → **Yang bisa melihat** → **Siapa saja yang punya tautan**.
2. Konfirmasi **Jadikan publik**. **Tautan publik** muncul dan otomatis disalin.

Tautan publik disembunyikan dari mesin pencari, dan setiap halaman publik punya cara bagi pengunjung untuk melaporkannya. Untuk menarik kembali tautan, atur halaman ke **Hanya saya** atau **Ruang kerja**; tautan lama berhenti berfungsi. Menjadikannya publik lagi akan membuat tautan baru.

Bot juga bisa membagikan halaman. Menjadikan halaman publik adalah tindakan berisiko tinggi dan membagikannya ke ruang kerja berisiko sedang. Keduanya mengikuti otonomi bot dan aturan tindakan **Berbagi dan undangan** jika ada. Lihat [Otonomi dan persetujuan](/guide/autonomy).

Siapa saja yang bisa membuka halaman bisa mengekspornya. Mengubah visibilitas atau menghapusnya hanya bisa dilakukan oleh orang yang menjadi tujuan halaman itu, orang-orang yang mengelola bot, dan admin ruang kerja. Menjadikan halaman publik, atau menariknya kembali, dicatat di log audit.

Lihat [Bagikan sesuatu](/guide/library#share-something) untuk tautan publik dan laporan.

## Ekspor PDF

Buka halaman di **Pustaka**, lalu buka menu **…** → **Ekspor PDF**. PDF-nya adalah halaman yang sama, dicetak oleh server, dan terbuka di tempat halaman biasa terbuka.

## Hapus halaman

Buka halaman di **Pustaka**, lalu buka menu **…** → **Hapus**. Halaman langsung hilang dari Pustaka, dan **Urungkan** mengembalikannya. Setelah 30 hari, halaman dihapus untuk selamanya.

Sampai saat itu, tautan publiknya tetap berfungsi dan rutinitas pembaruannya tetap berjalan. Untuk menghentikannya seketika, atur halaman ke **Hanya saya** dan matikan rutinitasnya di **Rutinitas** sebelum menghapusnya.

## Yang bisa dan tidak bisa dilakukan halaman

Halaman adalah dokumen HTML dengan satu blok data JSON, ditambah file-filenya sendiri untuk situs atau game. Halaman yang sama melayani aplikasi, tautan publik, dan ekspor PDF.

- **Tanpa permintaan keluar.** Halaman tidak bisa memuat skrip, gaya, gambar, atau data dari situs lain. Halaman satu file harus menyertakan gambar dan font-nya di dalamnya; situs atau game memuatnya dari file-filenya sendiri. Hanya [halaman yang menerima input](#pages-that-take-input) yang bisa mengirim sesuatu, dan hanya ke alamatnya sendiri.
- **Tanpa tindakan Casama.** Tombol di halaman tidak bisa memanggil Casama atau bot. Untuk bertindak berdasarkan apa yang kamu lihat, kembali ke chat.
- **Tema.** Halaman tidak mengikuti tema aplikasimu. Bot diminta memakai warna terang dan gelap yang disediakan Casama, jadi halaman mengikuti mode terang atau gelap sistemmu.
- **Ukuran.** HTML bisa sampai 2 MB dan datanya sampai 1 MB. File situs atau game bisa sampai 25 MB lagi.
- **Versi.** Casama menyimpan 20 versi terakhir dari setiap halaman.
- **Penyimpanan.** Halaman dihitung dalam penyimpanan Pustaka ruang kerja di Casama Cloud. Lihat [Penyimpanan](/guide/library#storage).

## Untuk yang meng-host sendiri

Halaman disajikan dari alamatnya sendiri, terpisah dari aplikasi, jadi halaman tidak pernah bisa menyentuh sesi Casama-mu. Atur `PAGES_URL` ke alamat publiknya dan `PAGES_PORT` untuk menyajikannya dari proses API. File situs atau game disimpan di object store Pustaka; lihat [Pustaka untuk yang meng-host sendiri](/guide/library#for-self-hosters). Ekspor PDF berjalan di container terpisah: aktifkan profil Compose `pdf` dan atur `PDF_RENDERER_URL=http://pdf:3000`. Lihat [PDF halaman](/self-hosting/configuration#page-pdfs).

## Batasan

- Di server host mandiri, **Ekspor PDF** gagal sampai admin server mengaktifkan profil `pdf`.
- Aplikasi tidak bisa mengatur masa berlaku tautan publik, memulihkan versi lama, atau menampilkan daftar jawaban halaman. Masa berlaku dan versi lama tersedia lewat API (`PATCH /v1/pages/{id}` dengan `expires_in_days`, dan `POST /v1/pages/{id}/revert`); minta jawabannya ke bot.
- Situs tidak bisa menjalankan kode di server. Untuk domain kustom, lihat [Situs dan domain](/guide/sites-and-domains).
- Saat situs dipublikasikan lagi, file dari versi lamanya tetap tersimpan sampai halaman dihapus.

## Terkait

- [Pustaka](/guide/library)
- [Chat dengan bot](/guide/chat)
- [Rutinitas](/guide/routines)
- [Otonomi dan persetujuan](/guide/autonomy)
- [API](/develop/api)
