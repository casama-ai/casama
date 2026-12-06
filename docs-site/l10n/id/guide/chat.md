# Chat dengan bot

Chat adalah tempat kamu memberi bot pekerjaan dan melihatnya dikerjakan: balasannya, setiap langkah yang diambilnya, file yang dibuatnya, dan pertanyaan apa pun yang dimilikinya untukmu. Setiap bot menyimpan percakapannya sendiri, dan apa yang dipelajarinya di satu chat bisa diingatnya di chat lain.

## Mulai percakapan

1. Pilih bot di sidebar (di ponsel, ketuk bot di **Chat**).
2. Ketik di kolom pesan lalu kirim.

Di komputer, Casama membuka chat yang terakhir kamu buka, siap untuk diketik.

Membuka bot membawamu ke chat **Umum** dengan bot itu. Di sanalah kamu berbicara sehari-hari, dan di sana pula bot menghubungimu: ringkasan pagi, hasil rutinitas, dan saran masuk ke sana.

Pekerjaan yang butuh ruang sendiri berjalan di sebuah **topik**:

- **Lakukan** pada saran membuka topik tempat bot mengerjakan pekerjaannya, lalu memposting hasil satu baris kembali di Umum dengan tautan ke topik itu.
- Untuk memulai topik sendiri, pilih **Topik baru**.
- Topik yang sedang ada aktivitasnya muncul sebagai chip di bagian atas Umum. **Perlu kamu** muncul lebih dulu, lalu topik yang sedang dikerjakan bot.
- **Semua topik** menampilkan semuanya. Topik yang tidak aktif selama seminggu pindah ke **Lebih lama**.
- Di dalam topik, chip **Umum** membawamu kembali.

Topik baru mendapat judul dari pesan-pesan pertamanya. Untuk mengganti nama atau menyematkan topik, buka **Topik** dari menu **Lainnya** (**…**) di chat dan pakai menu di barisnya: **Ganti nama**, **Sematkan**, atau **Lepas sematan**. Topik yang disematkan tetap berada di dekat bagian atas, setelah Umum dan apa pun yang perlu kamu tangani, dan tidak pernah pindah ke **Lebih lama**. Umum tidak bisa diganti namanya atau disematkan.

Chat yang panjang tetap cepat dan hemat: begitu riwayat chat melewati sekitar 16.000 token, bot menyimpan bagian terbaru kata demi kata dan ringkasan dari sisanya.

Chat yang terbuka tetap aktif secara langsung di setiap perangkat. Pesan yang kamu kirim dari ponsel muncul, dengan balasan bot yang mengalir masuk, di laptopmu yang membuka chat yang sama, dan hal yang sama berlaku untuk rekan tim di chat bersama atau rutinitas yang memposting ke chat itu. Daftar bot juga diperbarui secara langsung, jadi bot yang dibuat di satu perangkat muncul di perangkat lain.

Di desktop dan web, **Enter** mengirim dan **Shift+Enter** membuat baris baru. Di ponsel, pakai tombol kirim. Pesan yang belum kamu kirim disimpan sebagai draf, di web juga, sampai kamu mengirimnya atau keluar.

## Selama bot bekerja

Bot lebih dulu menyampaikan dalam satu baris singkat apa yang akan dilakukannya, lalu bekerja dengan tenang sementara setiap alat yang dipakainya (perintah, file, browser, pencarian web) muncul sebagai langkah di chat. Baris progres singkat setelah yang pertama ditahan kecuali sudah lewat satu menit tanpa kabar (atau catatannya panjang), jadi chat tetap rapi sementara daftar langkah menunjukkan progresnya. Eksekusi yang lebih panjang menyembunyikan langkah sebelumnya di balik **Tampilkan … langkah sebelumnya**.

- **Hentikan** mengakhiri eksekusi saat ini. Tombol ini muncul menggantikan **Kirim** selama kolom pesan kosong. Permintaan yang dihentikan tetap berhenti: bot tidak akan melanjutkannya di pesanmu berikutnya kecuali kamu memintanya lagi.
- **Aktivitas** (buka menu **Lainnya**, lalu **Profil bot** → **Lanjutan** → **Aktivitas**) menampilkan setiap eksekusi bot. Setiap eksekusi membuka **Linimasa eksekusi** dengan setiap peristiwa, biaya, dan tokennya.
- Kalau eksekusi gagal, chat menjelaskan alasannya dengan bahasa sederhana, dengan **Detail** dan **Buka linimasa eksekusi**.
- Kalau eksekusi memakai semua langkah atau waktunya, bot tetap membalas dengan apa yang sudah diselesaikannya, apa yang menghalanginya, dan apa yang disarankannya, dan **Lanjutkan terus** muncul di bawah balasan agar kamu bisa melanjutkan dari titik berhentinya dengan satu ketukan.
- Tanyakan ke bot apa yang sedang dikerjakannya dari chat lain, dan bot tahu tentang pekerjaannya di tempat lain.

### Kirim lagi selagi bot bekerja

Kamu tidak perlu menunggu. Di chat dengan satu bot, mulai mengetik selagi bot bekerja dan **Hentikan** berubah menjadi **Kirim**. Pesanmu bergabung dengan eksekusi yang sedang berjalan: sebelum langkah berikutnya, bot membacanya, ditandai sebagai dikirim selagi ia bekerja, lalu memutuskan apakah akan memasukkannya, beralih ke pesan itu, atau menyelesaikan pekerjaannya dulu. Kalau eksekusi berakhir sebelum bot melihat pesanmu, pesan itu mendapat eksekusi lanjutan sendiri.

Chat grup bekerja secara berbeda: setiap pesan di sana memulai eksekusi baru untuk bot yang dibangunkannya. Lihat [Chat grup](/guide/group-chats).

## Lampirkan file

1. Pilih **Lampirkan**, lalu **File**, **Pustaka foto**, atau **Ambil foto**. Di desktop dan web, kamu juga bisa menjatuhkan file ke chat, atau menempelkan gambar dengan **Cmd+V** (macOS) atau **Ctrl+V**. Di Android, kamu bisa membagikan gambar, video, atau file ke Casama dari aplikasi lain.
2. File langsung diunggah ke `~/workspace/uploads` di komputer bot. Tombol kirim menunggu sampai unggahan selesai.
3. Tulis pesanmu lalu kirim.

| Aturan | Batas |
| --- | --- |
| File per pesan | 10 |
| Ukuran satu file | 25 MB |
| Gambar yang juga ditampilkan ke model vision | 4 pertama, masing-masing hingga 5 MB |

Setiap model melihat daftar file terlampir (path, nama, jenis, dan ukuran) dan bisa membukanya di komputernya. **Pustaka foto** tersedia di seluler dan macOS, dan **Ambil foto** di seluler. Bot tanpa komputer tidak bisa menerima lampiran. File dikirim ke komputer default bot, kalau tidak ada ke komputernya sendiri, kalau tidak ada juga ke komputer tim; tidak pernah ke komputer lain di ruang kerja.

## File yang dibagikan bot

Saat bot membuat file, bot menautkannya dengan path-nya di komputer bot, seperti `[report.md](workspace/report.md)`. File itu muncul di bawah balasan: gambar (PNG, JPEG, GIF, WebP) sebagai thumbnail, dan dokumen, data, kode, arsip, audio, serta video sebagai kartu file, hingga 8 per balasan.

Gambar dan video yang dibuat bot muncul dengan sendirinya di bawah balasannya, bahkan saat bot tidak punya komputer. Video di komputer bot menampilkan frame pertama dan durasinya begitu komputer aktif; melihatnya tidak pernah membangunkan komputer yang sedang tidur.

Casama sendiri memeriksa setiap permintaan gambar dan video sebelum membuatnya, apa pun kunci atau model yang dipakai bot: Casama tidak akan membuat konten seksual yang melibatkan anak di bawah umur, gambar seksual atau telanjang orang sungguhan (termasuk dari foto yang kamu kirim), atau kekerasan grafis dan sadis, dan bot memberitahumu alasannya.

Ketuk file untuk membuka pratinjau, lalu pilih **Buka**, **Simpan**, atau **Bagikan**. File tanpa pratinjau tetap bisa dibuka atau disimpan. Semua yang dibuat bot di komputernya juga tetap ada di **File**-nya; lihat [Komputer](/guide/computers). File yang ditautkan balasan juga disimpan di [Pustaka](/guide/library). Kalau balasan bot menautkan file yang tidak ada, Casama membuat bot memperbaiki balasannya sebelum kamu melihatnya.

## Edit gambar dan dokumen tanpa komputer

Bot bisa mengerjakan gambar atau dokumen dari chat bahkan saat bot tidak punya komputer, atau saat bot memakai komputermu sendiri dan kamu belum membagikan folder apa pun. Salinan barunya muncul di bawah balasan, dan aslinya tetap seperti semula.

- **Gambar:** potong ke kotak atau bentuk (persegi, 16:9, 4:5, dan seterusnya), ubah ukuran, putar, balik, konversi antara PNG, JPEG, dan WebP, atau buat file yang lebih kecil. Detail lokasi dan kamera dihapus dari salinannya.
- **Dokumen:** baca teks dari file PDF, Word (.docx), CSV, Markdown, HTML, atau teks. PDF hasil pindaian tidak punya teks untuk dibaca.
- **PDF:** gabungkan PDF dan foto menjadi satu PDF (kuitansi, pindaian), simpan, urutkan ulang, atau buang halaman, putar halaman, atau pecah PDF menjadi beberapa bagian.
- **File PDF dan Word baru:** minta sesuatu "sebagai PDF" atau "sebagai dokumen Word" dan bot akan menulisnya: judul, daftar, tabel, kutipan, kode, dan gambar dari chat, dengan nomor halaman. Bahasa Tionghoa, Jepang, dan Korea juga didukung.
- **Kode QR:** buat kode QR untuk tautan, teks, atau jaringan Wi-Fi, atau baca kode yang ada di foto.

Setiap file bisa sampai 50 MB, dan gambar hingga sekitar 50 megapiksel. Foto HEIC dari iPhone butuh komputer bot. Perubahan video juga butuh komputernya.

Bot juga bisa membuat audio suara, seperti voiceover, yang diputar di bawah balasannya. Lihat [Suara dan panggilan](/guide/voice#bots-that-make-spoken-audio).

## Kartu interaktif

Untuk pilihan dan formulir singkat, bot bisa menampilkan kartu interaktif di chat alih-alih memintamu mengetik: tombol, chip opsi, beberapa kolom. Wawancara penyiapan dan chat sambutan memakainya.

- Ketuk tombol atau isi kolomnya lalu kirim. Jawabanmu dikirim sebagai pesan biasa yang merangkum pilihanmu.
- Daftar jawaban diberi huruf (A, B, C…). Kartu dengan dua pertanyaan atau lebih menanyakannya satu per satu: jawab lalu ketuk **Berikutnya**, atau **Lewati**; langkah terakhir memakai tombol kartu itu sendiri.
- Kartu yang sudah dijawab tetap ada di utas, diredupkan dan ditandai **Terkirim**.
- Bot menampilkan satu kartu dalam satu waktu dan menunggu jawabanmu sebelum melanjutkan.
- Tombol kirim pada formulir bisa tetap nonaktif sampai kolom yang dibutuhkan terisi dengan benar, seperti nama atau email yang valid. Arahkan kursor atau tekan lama tombol itu untuk melihat apa yang kurang.
- Kartu bisa menampilkan peta, atau memutar klip video atau audio dengan tombol putar.
- Bot tidak meminta kata sandi atau kunci lewat kartu, karena apa yang kamu kirim tetap ada di chat. Sebagai gantinya, bot memintanya dengan kartu terlindungi yang menyimpan nilainya ke rahasiamu.
- Tautan di kartu terbuka di browsermu, dan hanya untuk alamat web.
- Kalau kartu tidak bisa digambar, kamu melihat "Bagian balasan ini tidak bisa ditampilkan."

Kartu memakai protokol terbuka A2UI dan digambar secara native oleh aplikasi, dengan temanya sendiri. Menampilkan kartu tidak pernah butuh persetujuanmu.

## Pakai keahlian dengan /

Untuk memastikan bot mengikuti keahlian tertentu, lampirkan keahlian itu ke pesanmu.

1. Ketik `/` di kolom pesan yang kosong. Keahlian bot yang aktif muncul di bawah **Lampirkan keahlian**.
2. Terus ketik untuk menyaring, lalu pilih keahlian. Keahlian itu muncul sebagai chip di atas kolom.
3. Tulis pesanmu lalu kirim.

Bot memuat instruksi keahlian sebelum mulai. Kamu bisa melampirkan hingga lima keahlian ke satu pesan. Lihat [Keahlian](/guide/skills).

## Edit dan kirim ulang

Kamu bisa mengubah pesan yang sudah dikirim dan menjalankan ulang percakapan dari titik itu.

1. Tekan lama pesanmu (atau klik kanan dengan mouse) dan pilih **Edit**.
2. Ubah teksnya lalu kirim. Bot menjawab versi barunya.

Versi asli dan balasannya tetap disimpan. Pesan dengan lebih dari satu versi menampilkan panah (**Versi sebelumnya**, **Versi berikutnya**) untuk beralih di antaranya. Lampiran dan keahlian dari versi asli ikut terbawa. Hanya versi yang ditampilkan yang sampai ke model.

Edit berfungsi untuk pesanmu sendiri di chat dengan satu bot, dan tidak selama eksekusi sedang berjalan.

## Tindakan pesan

Dengan mouse, arahkan kursor ke pesan untuk melihat tindakannya di bilah kecil di bawahnya. Klik kanan menambahkannya ke menu teks. Di layar sentuh, tekan lama pesan: gelembung pesan sedikit mengecil saat kamu menahannya, lalu menu terbuka.

| Tindakan | Fungsinya |
| --- | --- |
| **Salin** | Menyalin teks. |
| **Edit** | Hanya pesanmu sendiri; lihat di atas. |
| **Bacakan** | Membacakan balasan dengan suara bot. Lihat [Suara dan panggilan](/guide/voice). |
| **Pilih teks** | Membuka teks agar kamu bisa memilih sebagiannya (hanya di menu). |
| **Bagikan** | Membuka lembar berbagi sistemmu. |
| **Buat ulang** | Pada balasan bot: menanyakan pertanyaan yang sama lagi. Balasan lama tetap bisa dilihat dengan satu panah, seperti hasil edit. Hanya di chat dengan satu bot. |
| **Hapus pesan** | Menghapus satu pesan untuk semua orang di chat. Pesan-pesan di sekitarnya tetap ada. |

Buat ulang dan Hapus pesan disembunyikan selama bot bekerja. Kamu bisa menghapus pesanmu sendiri; orang yang memulai chat dan pengelola bot bisa menghapus pesan apa pun di dalamnya.

## Kapan pesan dikirim

Chat menaruh label kecil saat hari berganti ("Hari ini · 15.42", "Kemarin · 09.05", "Sen, 16 Nov · 08.15") dan, dalam satu hari, waktu setelah jeda satu jam atau lebih. Waktu pesan itu sendiri ada di menunya: di bagian atas saat kamu menekannya lama, atau di ujung bilah hover dengan mouse (arahkan kursor ke waktunya untuk tanggal lengkap). Pembaca layar membacakan waktu setelah setiap pesan.

## Reaksi

Beri reaksi pada pesan apa pun, milikmu atau milik bot, dengan emoji:

- **Sentuh:** tekan lama pesan lalu ketuk salah satu dari 👍 ❤️ 😂 😮 😢 👎 di bagian atas menu, atau **+** untuk emoji apa pun. Ketuk dua kali pesan untuk mengirim ❤️.
- **Mouse:** arahkan kursor ke pesan lalu klik ikon senyum di bilahnya, atau klik kanan dan pilih **Beri reaksi**.

Setiap emoji muncul sebagai chip di bawah pesan beserta jumlah yang memberi reaksi; milikmu diberi garis tepi. Ketuk chip untuk menambahkan reaksi itu, atau ketuk milikmu untuk menariknya kembali. Tahan chip (klik kanan dengan mouse) untuk melihat siapa yang memberi reaksi, dengan tab untuk setiap emoji; ketuk barismu sendiri di sana untuk menghapus reaksimu.

Kamu punya satu reaksi per pesan: memilih emoji lain akan menggantinya. Semua orang di chat melihat reaksi saat itu juga, di setiap perangkat. Reaksi tidak mengirim notifikasi.

**Bot melihatnya.** Reaksi tidak pernah memulai eksekusi; saat berikutnya bot bekerja di chat itu, riwayatnya mencatat reaksi pada pesan-pesan sebelumnya. 👍 atau ❤️ memberi tahu bot bahwa balasannya berhasil; 👎 atau 😢 dihitung seperti koreksi, dan pada balasan yang memakai keahlian, reaksi itu bisa membuat bot mengusulkan versi keahlian yang lebih baik (lihat [Keahlian](/guide/skills)).

**Bot juga sesekali memberi reaksi.** Saat pesanmu membawa perasaan (kabar baik, lelucon, sesuatu yang baik, sesuatu yang berat), bot mungkin menaruh emoji di pesan itu dan tetap menulis balasannya. Bot memilih emoji apa pun yang cocok, tidak hanya enam emoji cepat. Pesan yang tidak butuh jawaban, seperti "makasih", mungkin hanya mendapat 👍. Sebagian besar pesan tidak mendapat reaksi: setelah memberi reaksi pada salah satu pesanmu, bot membiarkan tiga pesanmu berikutnya. Minta bot berhenti memberi reaksi, dan bot akan berhenti serta mengingatnya untuk chat selanjutnya. Di chat yang berasal dari aplikasi chat, reaksi bot juga muncul di sana (lihat [Aplikasi chat](/guide/chat-apps#reactions)).

## Cari di chat

Buka menu **Lainnya** (**…**) dan pilih **Cari di chat**, atau tekan **Cmd+F** (macOS) atau **Ctrl+F**. Ketik untuk melihat hasil yang cocok dan telusuri satu per satu. Pencarian ini melihat pesan yang sudah dimuat; gulir ke atas untuk memuat pesan yang lebih lama.

## Hapus chat

1. Di chat, buka menu **Lainnya** (**…**) dan pilih **Hapus chat**. Kamu juga bisa menghapus chat dari **Topik**: pakai menu di barisnya. Kalau kamu menghapus Umum, topik terbarumu menjadi Umum.
2. Kalau bot membuat sesuatu di chat ini, konfirmasinya menghitungnya dan menawarkan **Hapus juga N hal yang dibuat di sini**. Opsi ini mati kecuali kamu mencentangnya.
3. Konfirmasi.

Pesan, foto, dan file di chat itu dihapus untuk semua orang yang bisa melihatnya. Catatan penggunaan tetap ada, dan apa pun yang diingat bot dari chat itu tetap ada di memorinya. Chat dengan satu bot yang dihapus dimulai dari awal; chat grup yang dihapus membawamu kembali ke daftar chat. Kamu tidak bisa menghapus chat selama bot sedang bekerja di dalamnya.

Kamu bisa menghapus chat yang kamu mulai. Orang yang mengelola bot bisa menghapus chat apa pun dengan bot itu. Untuk menghapus semuanya sekaligus, buka profil bot dan pilih **Hapus semua chat**; chat grup dan chat yang sedang dikerjakan bot dibiarkan. Untuk menghapus satu pesan saja, pakai **Hapus pesan** (lihat [Tindakan pesan](#message-actions)).

## Ekspor atau bagikan chat

Untuk saat ini, fitur ini berfungsi melalui [API](/develop/api); aplikasi belum punya tombolnya.

- **Ekspor:** `GET /v1/conversations/{id}/export` mengunduh chat sebagai Markdown, atau sebagai JSON dengan `?format=json`. Setiap pesan berisi penulis, waktu, teks, dan nama file terlampirnya. Ekspor hanya memuat versi chat yang ditampilkan, dan hanya apa yang bisa kamu lihat.
- **Tautan baca saja:** `POST /v1/conversations/{id}/share` dengan `{"public": true}` mengembalikan tautan yang menampilkan chat dalam mode baca saja ke siapa pun yang memilikinya. Lampiran dicantumkan berdasarkan nama, tidak dibagikan. Membagikan lagi menghasilkan tautan baru dan menghentikan tautan lama; `{"public": false}` menghentikan berbagi.

Hanya orang yang memulai chat dan pengelola bot yang bisa membagikannya. Chat privat yang berisi data pribadi dari perangkatmu tidak bisa dibagikan.

## Rutinitas di chat-mu

Saat kamu meminta bot di chat untuk melakukan sesuatu nanti ("ingatkan aku sejam lagi", "setiap hari kerja jam 9"), bot membuat rutinitas tanpa bertanya dulu. Hasil rutinitas kembali ke chat yang sama, dengan notifikasi. Di utas, eksekusi yang dimulai oleh rutinitas tampil sebagai **Rutinitas "…" berjalan**, bukan sebagai pesan darimu.

Rutinitas yang dibuat di Pengaturan, dan ringkasan pagi, diposting ke chat **Umum**-mu dengan bot itu. Lihat [Rutinitas](/guide/routines).

## Pencarian

Pencarian menemukan pesan, chat, memori, keahlian, rutinitas, tiket, dan file di seluruh ruang kerja.

- **Desktop dan web:** tekan **Cmd+K** (macOS) atau **Ctrl+K**, atau pakai tombol cari di sidebar.
- **Ponsel:** tombol cari di header **Chat**, di sebelah **+**.

Sebelum kamu mengetik, pencarian menyarankan tujuan: pencarian **Terbaru** (disimpan di perangkat ini), **Lanjutkan lagi** dengan bot yang terakhir kamu ajak bicara, **Perlu kamu** saat ada yang menunggumu, dan **Buka** untuk Tanya cepat, Tugas, Keahlian, dan Pengaturan.

Sejak huruf pertama, bot dan tempat yang cocok muncul di **Hasil teratas**. Sejak dua huruf, hasil dari server ikut bergabung, dikelompokkan berdasarkan jenis. Ketuk chip di bawah kolom (**Semua**, **Chat**, **Memori**, **Keahlian**, **Rutinitas**, **Tiket**, atau **File**) untuk mencari jenis itu saja; setiap chip menampilkan jumlah yang ditemukannya. Kalau tidak ada yang cocok, **Tanya … tentang "…"** memulai Tanya cepat dengan bot yang terakhir kamu ajak bicara.

Hasil membuka item itu sendiri: pesan membuka chat-nya dan menggulir ke pesan itu, memori membuka editornya, rutinitas disorot di daftarnya, tiket membuka lembarnya, dan file terbuka di pratinjau. Di tablet atau komputer, pakai tombol panah dan **Enter** untuk membuka hasil, dan **Esc** untuk menghapus atau menutup. Pencarian hanya mencakup bot dan chat yang bisa kamu lihat.

Pencarian file melihat nama dan isi di dalam `~/workspace` di maksimal tiga komputer yang sedang aktif. Komputer yang sedang tidur tidak dibangunkan untuk pencarian; nyalakan komputer itu agar filenya ikut dicari. Dengan enkripsi saat disimpan aktif, pencarian mencocokkan judul dan makna, bukan kata persis di teks yang terenkripsi. Lihat [Privasi dan keamanan](/guide/privacy).

## Pintasan

| Pintasan | Tempat | Fungsinya |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Aplikasi desktop dan web | Membuka pencarian. |
| **Cmd+F** / **Ctrl+F** | Di chat, aplikasi desktop dan web | Cari di chat. |
| **Cmd+V** / **Ctrl+V** | Di chat, aplikasi desktop dan web | Melampirkan gambar dari papan klip. |
| **Cmd+Shift+K** atau **Ctrl+Shift+K** | Aplikasi desktop, di mana saja di komputer | Membuka **Tanya cepat**: permintaan cepat yang memulai chat baru dengan bot pilihanmu. |
| **Tanya bot**, **Jalankan rutinitas**, **Apa yang perlu saya tangani** | Siri, Spotlight, dan Pintasan di iOS 16 dan macOS 13 atau yang lebih baru. Kirim, Draf, Cari, dan Buka chat butuh iOS 27 atau macOS 27. | Lihat [Siri](#siri). |
| **Tanya cepat**, **Tanya …**, **Jalankan …** | Tekan lama ikon aplikasi di Android | Tanya cepat, tanya salah satu dari dua bot pertamamu, atau jalankan rutinitas pertamamu. |

## Siri

**Hadir di pembaruan aplikasi berikutnya.** Aplikasi di toko aplikasi belum punya tindakan Siri ini.

Di iPhone atau Mac, ucapkan "Tanya Casama", "Jalankan rutinitas di Casama", atau "Apa yang perlu saya tangani di Casama", atau pakai tindakan yang sama di Pintasan dan Spotlight. Siri memintamu membuka kunci dulu.

Di iPhone, Siri butuh aplikasi **Pintasan** dari Apple terinstal. Kalau kamu sudah menghapusnya, Siri tidak tahu tindakan Casama: instal ulang dari App Store. Pertama kali, iOS bertanya "Aktifkan pintasan Casama dengan Siri?": ketuk **Aktifkan**.

- **Tanya bot** memulai chat baru dengan bot yang kamu sebut, atau bot yang terakhir kamu ajak bicara (Siri menyebutkan bot mana yang menjawab), dan membacakan balasannya tanpa membuka aplikasi. Balasan yang butuh waktu lebih lama tetap berjalan: Siri memberi tahu bahwa bot masih bekerja dan kamu mendapat notifikasi saat selesai.
- Bertanya butuh dua langkah di Siri yang baru: ucapkan "Ask Casama", tunggu Siri menanyakan apa yang ingin kamu tanyakan, lalu ucapkan pertanyaanmu. Kalau kamu mengucapkan semuanya sekaligus, Siri sering menjawab sendiri atau memakai aplikasi lain (untuk "email me …", Mail).
- **Jalankan rutinitas** langsung memulainya; hasilnya tiba seperti saat rutinitas berjalan sendiri.
- **Apa yang perlu saya tangani** menyebutkan berapa banyak permintaan, pengambilalihan, dan saran yang menunggumu.
- Kalau bot butuh OK darimu dulu, Siri akan memberitahumu: jawab di aplikasi.
- Dengan kunci aplikasi atau **Sembunyikan teks balasan** aktif, Siri tidak membacakan balasan. Lihat [Privasi](/guide/privacy#siri-and-spotlight).

Di iOS 27 dan macOS 27, Siri juga memakai tindakan pesan dan pencarian Apple dengan Casama:

- **Kirim pesan**: ucapkan "Tell Milo in Casama to check the weather" (pakai nama bot mana pun). Siri menampilkan pratinjau berisi kata-katamu, **Batal**, dan **Kirim**. Setelah **Kirim**, Siri memberi tahu bahwa pesan terkirim. Ini memulai chat baru dengan bot itu. Balasannya tiba di aplikasi dan sebagai notifikasi; Siri tidak menunggunya. Suara hanya mengirim teks: tambahkan foto, file, tempat, dan pengiriman terjadwal di aplikasi.
- **Buat draf pesan**: ucapkan "Draft a message to Milo in Casama saying …". Siri menampilkan pratinjau yang sama. Di iOS 27, Siri mengirimnya saat kamu mengetuk **Kirim**.
- **Cari**: ucapkan "Search Casama for invoices" untuk membuka pencarian Casama dengan kata-kata itu.
- **Buka chat**: Siri bisa membuka salah satu chat-mu berdasarkan judulnya.
- Untuk menemukan bot berdasarkan nama, Siri memakai nama yang dimasukkan Casama ke Spotlight. Jadi mengirim lewat suara butuh **Tampilkan di Spotlight dan Siri** aktif dan kunci aplikasi mati. Dengan kunci aplikasi aktif, tidak ada yang dibagikan dengan Spotlight atau Siri, dan Siri tidak bisa menemukan botmu berdasarkan nama: Siri mungkin memilih kontak dengan nama yang mirip dan mengatakan ada yang salah.

Di iOS 18 dan macOS 15 atau yang lebih baru, bot, rutinitas, dan judul chat-mu muncul di Spotlight. Di iOS 27 dan macOS 27, setiap bot dan chat muncul sekali. Mengetuk bot membuka chat-nya, mengetuk rutinitas membuka layar **Rutinitas** bot itu, dan mengetuk judul chat membuka chat itu. **Pengaturan → Privasi → Tampilkan di Spotlight dan Siri** mematikan fitur ini.

## Offline

Aplikasi seluler dan desktop menyimpan salinan dari apa yang sudah ditampilkan kepadamu: ruang kerjamu, botmu, dan 100 pesan terakhir dari setiap chat yang pernah kamu buka. Chat langsung terbuka dari salinan ini lalu diperbarui dari server.

Saat kamu offline, aplikasi tetap terbuka dan kamu tetap masuk. Bot dan pesan yang tersimpan tetap terlihat, dan chat menampilkan **Offline. Menampilkan pesan tersimpan.** dengan **Coba lagi**. Kartu interaktif tidak disimpan. Salinan ini dihapus saat kamu keluar.

## Batasan

- Aplikasi web tidak menyimpan salinan offline, hanya draf yang belum kamu kirim.
- Edit dan kirim ulang, serta Buat ulang, hanya berfungsi di chat dengan satu bot. Di chat grup, pesan disimpan dalam satu alur.
- Berbagi file ke Casama dari aplikasi lain meneruskan file di Android. Di iOS, hanya teks yang diteruskan.
- Ekspor dan tautan baca saja belum ada di aplikasi; pakai API.
- Keahlian yang kamu pilih dengan `/` tidak ikut terbawa pada pesan yang kamu kirim selagi bot bekerja.
- Reaksi tidak muncul di pencarian, ekspor, atau tautan baca saja.
- Ringkasan percakapan yang dibuat sebelum edit (chat panjang diringkas seiring bertambah panjangnya) mungkin masih menyebut versi lainnya.
- Frasa Siri butuh iOS 16 atau macOS 13; sistem yang lebih lama tidak menawarkannya. Spotlight butuh iOS 18 atau macOS 15.
- **Tanya bot** dan **Kirim pesan** di Siri memulai chat baru setiap kali; keduanya belum bisa melanjutkan chat yang sudah ada.
- Siri menunggu sekitar 20 detik untuk balasan **Tanya bot**; balasan yang lebih lama tiba sebagai notifikasi.

## Terkait

- [Bot dan model](/guide/bots)
- [Chat grup](/guide/group-chats)
- [Keahlian](/guide/skills)
- [Rutinitas](/guide/routines)
- [Otonomi dan persetujuan](/guide/autonomy)
