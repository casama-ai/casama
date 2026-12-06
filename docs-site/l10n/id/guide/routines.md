# Rutinitas

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Rutinitas adalah pekerjaan yang dilakukan bot nanti secara mandiri: sekali pada waktu yang kamu pilih, sesuai jadwal berulang, atau saat sesuatu terjadi, seperti webhook, rapat, pesan, atau peristiwa di ponselmu. Pakai rutinitas untuk pengingat, laporan harian, tindak lanjut, dan apa pun yang kalau tidak harus kamu minta berulang kali.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Halaman ini juga membahas pemantau ("beri tahu saya kalau...") dan sapaan (ringkasan pagi dan saran), yang dibangun di atas mekanisme yang sama.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Buat rutinitas

Cara tercepat adalah meminta bot di chat: "Ingatkan saya 20 menit lagi untuk menelepon Ana" atau "Setiap hari kerja pukul 09.00, ringkas kotak masuk saya". Bot membuat rutinitasnya sendiri, dan membuat atau mengubah rutinitasnya sendiri tidak perlu persetujuanmu, kecuali eksekusinya baru saja membaca konten tidak tepercaya seperti halaman web atau email. Apa yang nanti dilakukan rutinitas itu tetap melewati [persetujuan](/guide/autonomy) seperti biasa.

Untuk membuatnya sendiri:

1. Buka chat bot, buka menu **Lainnya** dan ketuk **Profil bot**, lalu **Rutinitas**.
2. Ketuk **Rutinitas baru**.
3. Isi **Nama** dan **Instruksi**: apa yang harus dilakukan bot setiap kali. Atau ketuk salah satu **Ide** di bagian atas (tinjauan mingguan, rencana pagi, pengingat tagihan…) untuk mengisi nama, instruksi, dan jadwal, lalu ubah apa saja. Ide berasal dari [galeri terbuka](https://gallery.casama.ai/#routine).
4. Pilih pemicu: **Sekali**, **Berulang**, **Rapat**, atau **Pesan**, lalu isi opsinya (di bawah). **GitHub** dan **Webhook** ada di bawah **Lanjutan**, bersama ekspresi cron dan zona waktu.
5. Ketuk **Buat**.

## Kelola rutinitas

Setiap rutinitas di daftar menampilkan pemicunya, kapan berjalan **Berikutnya**, dan kapan **Terakhir** berjalan.

- Gunakan tombol untuk mengaktifkan atau mematikan rutinitas. Rutinitas yang mati menampilkan **Nonaktif**.
- Buka menu **Lainnya**-nya lalu ketuk **Jalankan sekarang** untuk langsung memulainya. **Lihat eksekusi** membuka eksekusinya.
- **Edit** di menu yang sama mengubah nama dan instruksinya, jadwal dan zona waktunya (atau, untuk rutinitas sekali jalan, kapan dijalankan), dan mencantumkan eksekusi terbarunya beserta biaya masing-masing.
- **Waktu berakhir** mengatur atau menghapus akhir rutinitas (di bawah).
- **Hapus** menghentikannya untuk selamanya. Hasil yang sudah diposting tetap ada di percakapannya.

Widget **Rutinitas** dan kontrol **Jalankan rutinitas** menampilkan apa yang berjalan berikutnya dan memulai rutinitas tanpa membuka Casama ([Widget dan kontrol](./widgets)).

Kamu juga bisa meminta bot menampilkan daftar, mengubah, atau menghapus rutinitasnya. Bot bisa mengganti nama, mengubah instruksi, jadwal, zona waktu, atau peristiwa perangkat, menjeda atau melanjutkannya, mengatur atau menghapus akhirnya, dan mengubah rutinitas sekali jalan menjadi berulang atau sebaliknya ("jadikan pengingat itu harian", "hentikan standup setelah Jumat").

## Tempat rutinitas bekerja

Rutinitas punya pengaturan **Tempat kerjanya**:

- **Komputer bot** (bawaan): berjalan baik komputermu menyala atau tidak.
- **Komputer saya saat menyala**: untuk pekerjaan pada file dan aplikasimu sendiri. Eksekusi akan menyebutkannya jika komputer sedang mati.

Pilihan ini muncul di lembar edit rutinitas saat salah satu komputermu mengizinkan bot masuk. Hanya orang yang membuat rutinitas yang bisa mengarahkannya ke komputernya sendiri. Jika orang lain mengedit rutinitas itu, rutinitas kembali ke komputer bot. Rutinitas yang sudah ada bekerja di komputer bot. Sapaan, pemantau, dan pesan dari aplikasi chat (Telegram, email, dan lainnya) selalu memakai komputer bot sendiri.

## Mengakhiri rutinitas

Rutinitas berulang atau berbasis peristiwa bisa berakhir sendiri. Di **Rutinitas baru** (atau **Waktu berakhir** pada rutinitas yang sudah ada), atur **Berakhir**:

- **Tidak pernah**: terus berjalan sampai kamu mematikannya.
- **Pada tanggal tertentu**: pilih **Hari terakhir** dan jamnya. Rutinitas tidak berjalan setelah itu.
- **Setelah beberapa kali jalan**: berhenti setelah sejumlah eksekusi itu. Pada rutinitas yang sudah ada, hitungannya dimulai lagi dari sekarang.

Kartunya menampilkan **Berakhir** dengan tanggalnya, atau berapa eksekusi yang tersisa. Setelah berakhir, rutinitas mematikan dirinya sendiri dan menampilkan **Nonaktif**. Untuk memulainya lagi, beri akhir yang lebih lambat atau hapus akhirnya. **Jalankan sekarang** tidak dihitung sebagai salah satu eksekusinya. Rutinitas sekali jalan tidak perlu akhir: rutinitas itu sudah berhenti setelah dijalankan.

## Rutinitas sekali jalan

Pilih **Sekali**, lalu ketuk **Dalam 15 mnt**, **Dalam 1 jam**, atau **Besok 09.00**, atau pilih tanggal dan jam. Rutinitas berjalan satu kali lalu mematikan dirinya sendiri.

Saat kamu meminta pengingat ke bot di chat, bot membuat rutinitas sekali jalan, bukan yang berulang.

## Jadwal berulang

Pilih **Berulang**, lalu pilih **Setiap hari**, **Hari kerja**, **Setiap minggu**, atau **Setiap jam**. Untuk pilihan harian, hari kerja, dan mingguan, atur **Waktu** (dan **Hari** untuk **Setiap minggu**).

Untuk jadwal lainnya, buka **Lanjutan** dan tulis **Ekspresi cron** sendiri. Cron memakai lima kolom: menit, jam, tanggal, bulan, dan hari dalam seminggu. Misalnya, `30 17 * * 5` berjalan pukul 17.30 setiap Jumat. Jadwal yang tidak bisa ditampilkan pilihan akan terbaca sebagai **Kustom** dengan jadwalnya dalam kata-kata.

Kolom **Zona waktu**, juga di bawah **Lanjutan**, menerima nama IANA seperti `America/Chicago`. Jadwal mengikuti zona itu, termasuk perubahan waktu musim panas, dan lembarnya menampilkan **Waktu dalam** beserta zonanya. Periksa sebelum kamu mengetuk **Buat**: aplikasi mengisinya dari perangkatmu jika bisa, dan jika tidak memakai `America/Chicago`.

## Webhook

Rutinitas webhook berjalan setiap kali layanan lain mengirim posting ke URL-nya. Eksekusi mendapat body permintaan, dan nama peristiwa jika pengirim menyertakannya.

1. Buka **Lanjutan** dan pilih **Webhook** untuk layanan apa pun, atau **GitHub** untuk webhook repositori GitHub.
2. Ketuk **Buat**.
3. Salin **URL** dan **Rahasia penandatanganan**. Rahasianya hanya ditampilkan sekali.
4. Tambahkan URL itu sebagai webhook di layanan lain, ditandatangani dengan rahasia tersebut.

Setiap permintaan harus ditandatangani dengan HMAC-SHA256 dari body mentahnya: GitHub mengirim `X-Hub-Signature-256`, dan layanan lain mengirim `X-Casama-Signature: sha256=<hex>`. Permintaan tanpa tanda tangan atau dengan tanda tangan salah diabaikan. Casama tetap menjawab `202 Accepted`, jadi tidak ada yang bisa menebak rutinitas mana yang ada. Lihat [Webhook](/develop/webhooks) untuk contoh penandatanganan.

## Pemicu rapat

Rutinitas rapat berjalan di sekitar acara di kalender yang terhubung, misalnya catatan persiapan 15 menit sebelum setiap rapat dengan pelanggan.

1. Hubungkan Google Calendar atau Outlook terlebih dahulu. Lihat [Koneksi](/guide/connections).
2. Di **Rutinitas baru**, pilih **Rapat** lalu pilih **Kalender**.
3. Pilih kapan dijalankan: **30 mnt**, **15 mnt**, atau **5 mnt** sebelumnya, **Saat mulai**, atau **15 mnt** sesudahnya.
4. Jika perlu, persempit:
   - **Hanya rapat dengan orang di luar perusahaan saya**: setidaknya domain email satu tamu berbeda dari domainmu.
   - **Hanya rapat dengan tautan video**: tautan Meet, Zoom, Teams, Webex, atau Whereby di mana saja dalam acara.
   - **Hanya judul yang berisi (opsional)**.
5. Ketuk **Buat**.

Casama memeriksa kalender setiap 5 menit, melihat 36 jam ke depan, dan melewati acara yang dibatalkan. Setiap acara yang cocok memulai satu eksekusi, dalam satu menit dari waktunya. Jika acaranya bergeser sebelum itu, eksekusinya ikut bergeser. Eksekusi mendapat judul, waktu, tamu, tautan, lokasi, dan deskripsi acara.

## Pemicu pesan

Rutinitas pesan berjalan saat email atau pesan chat ke bot cocok dengan filtermu. Tanpa filter **Dari**, rutinitas hanya mendengar orang yang sudah chat dengan bot. Atur **Dari** (alamat, nomor, `*@company.com`, atau `*` untuk siapa saja) agar bisa mendengar dari orang lain. Misalnya, email tagihan dari vendor bisa memulai rutinitas yang mengarsipkannya.

1. Hubungkan aplikasinya terlebih dahulu di **Profil bot → Lanjutan → Aplikasi chat**. Lihat [Aplikasi chat](/guide/chat-apps).
2. Di **Rutinitas baru**, pilih **Pesan**.
3. Atur setidaknya satu filter:
   - **Aplikasi**: satu aplikasi chat, atau **Aplikasi apa saja**.
   - **Dari (alamat, nomor, atau \*@perusahaan.com)**.
   - **Subjek berisi**.
   - **Pesan berisi**.
4. Ketuk **Buat**.

Pesan yang memulai rutinitas tidak sekaligus dijawab sebagai pesan chat biasa. Eksekusi memperlakukan pesan itu sebagai konten tidak tepercaya, jadi instruksi di dalamnya tidak bisa mengambil alih bot.

## Pemicu perangkat

Rutinitas perangkat berjalan saat sesuatu terjadi di ponsel atau komputermu sendiri. Minta bot mengaturnya, misalnya "Saat saya pulang kerja, kirimi saya daftar belanja" atau "Saat ada PDF masuk ke Downloads, arsipkan". Rutinitas perangkat hanya berjalan untuk orang yang membuatnya; rutinitas rekan tim tidak pernah melihat peristiwamu.

| Peristiwa | Berjalan saat | Memerlukan |
| --- | --- | --- |
| Bangun | Kamu bangun, berdasarkan tidur semalam di data kesehatanmu. Sekali sehari. | Data kesehatan di ponselmu |
| Tiba, pergi | Kamu tiba di atau pergi dari tempat bernama, seperti Rumah atau Kantor. | Tempat di iOS (Android tidak punya lokasi latar belakang) |
| Berangkat sekarang | Sudah waktunya berangkat ke acara kalender berikutnya yang punya lokasi, berdasarkan waktu tempuh langsung ditambah jeda (bawaannya 5 menit). | Tempat, kalender yang terhubung, dan kunci Google Maps atau Mapbox |
| Olahraga selesai | Sesi olahraga selesai dalam 6 jam terakhir. | Data kesehatan di ponselmu |
| Notifikasi | Notifikasi masuk dari aplikasi yang kamu pilih. Kode sekali pakai disamarkan. | Akses notifikasi Android |
| File ditambahkan | File baru muncul di folder yang dipantau, opsional sesuai pola seperti `*.pdf`. | Folder yang dipantau di aplikasi desktop |

Atur tempat, aplikasi yang dipantau, dan folder yang dipantau di **Pengaturan → Lanjutan → Koneksi perangkat**. Casama hanya menyimpan nama tempat dan waktu, tidak pernah jejak lokasi. Lihat [Perangkat](/guide/devices) untuk detail penyiapan dan privasi.

Rutinitas dimulai begitu peristiwa sampai ke server. Unggahan yang dicoba ulang tidak pernah memulainya dua kali.

## Tempat hasilnya dikirim

Rutinitas memposting hasilnya di chat bersamamu, jadi terbaca seperti bagian lain dari percakapanmu:

- Rutinitas yang dibuat bot di chat memposting kembali ke chat itu.
- Rutinitas yang dibuat di **Rutinitas** memposting ke chat **Umum**-mu dengan bot itu (lihat [Chat](/guide/chat)).
- Ringkasan pagi selalu dikirim ke **Umum**.

Awal setiap eksekusi tampil sebagai "Rutinitas “Ringkasan harian” dijalankan", bukan sebagai pesan darimu, dan chat yang terbuka diperbarui saat hasilnya tiba.

Kamu juga mendapat notifikasi berisi hasilnya, yang tertaut ke chat. [Aturan perhatian](/guide/attention) Casama menentukan kapan notifikasi sampai kepadamu, dan notifikasinya menyebutkan rutinitas mana yang mengirimnya.

Eksekusi rutinitas adalah eksekusi biasa, dengan batas langkah, waktu, dan anggaran yang biasa. Lihat [Penggunaan dan anggaran](/guide/usage).

## Pemantau

Pemantau mengawasi sesuatu dan hanya membangunkan bot saat ada perubahan. Tanyakan ke bot "beri tahu saya kalau..." dan bot akan membuatnya.

| Jenis | Yang dipantau |
| --- | --- |
| Halaman | Teks yang terlihat di halaman web, opsional mulai dari judul atau frasa tertentu. Pemantau bisa membaca halaman yang memerlukan login di browser bot saat komputernya menyala. |
| Balasan | Komentar baru dari seseorang di [tiket](/guide/projects). |
| Hasil | Hasil alat baca-saja dari salah satu [koneksi](/guide/connections) bot. |
| Waktu | Satu titik waktu. Berjalan sekali lalu selesai. |

Cara kerja pemantau:

- Pemeriksaan berjalan setiap 15 menit secara bawaan, dan bisa sesering setiap menit.
- Pemeriksaan pertama hanya mencatat titik awal.
- Pemeriksaan tidak memakai model, jadi pemeriksaan tanpa perubahan tidak memakan biaya. Saat ada perubahan, bot mendapat eksekusi berisi apa yang berubah, kondisimu, dan apa yang harus dilakukan, lalu memutuskan apakah perubahan itu dihitung.
- Jika dihitung, bot memberitahumu: satu baris di chat Umum-mu dengan bot yang membuka topik pemantau itu sendiri, dan notifikasi. Pemantau yang kamu minta dari aplikasi chat juga menjawab di sana. Jika perubahannya bukan yang kamu tanyakan, kamu tidak mendengar apa-apa.
- Pemantau bisa kedaluwarsa setelah sejumlah hari tertentu.

Untuk mengelolanya, buka **Profil bot → Pemantau**. Masing-masing menampilkan **Memantau**, **Dijeda**, **Selesai**, atau **Kedaluwarsa** dan berapa kali sudah berjalan. Gunakan **Jeda**, **Lanjutkan**, atau **Hapus**, atau buka untuk melihat percakapannya.

Pemantau mengambil halaman dari luar, jadi membuatnya mengikuti aturan persetujuan bot yang biasa.

## Sapaan

Sapaan adalah cara bot menghubungimu lebih dulu: ringkasan pagi, dan pemeriksaan setiap beberapa jam untuk hal-hal yang perlu kamu tangani, seperti perjalanan yang perlu direncanakan atau email yang perlu dibalas. Bot pribadi yang dibuat Casama untukmu saat pertama kali masuk memulainya dalam keadaan aktif. Bot lain memulainya dalam keadaan mati.

1. Buka **Profil bot → Sapaan**.
2. Aktifkan lalu atur **Ringkasan pagi pukul** (bawaannya 08.00), **Periksa tiap** (1, 2, 3, 4, 6, 12, atau 24 jam; bawaannya 3), dan **Batas harian** (bawaannya $1). Pemeriksaan sekali sehari berjalan enam jam setelah ringkasan.
3. Ketuk **Simpan**.

Ringkasan dan saran dikirim ke orang yang mengaktifkan sapaan, sesuai zona waktunya. Semuanya diposting di chat **Umum**-mu dengan bot. Ringkasan membahas hari ini dan apa yang akan datang, dan kalimat pertamanya menjadi notifikasi yang kamu terima. Pada hari tanpa hal untuk disampaikan, ringkasan menyebutkannya di chat tanpa push. Bot punya satu ringkasan pagi: untuk mengubah isinya, minta ke bot, dan untuk mengubah jamnya, pakai **Sapaan**. Saran yang dibuat ringkasan tampil sebagai kartu di bawahnya, bukan push tersendiri. Saran adalah kartu di sana: **Lakukan** membuka topik tempat bot mengerjakannya dan melapor kembali di Umum, **Nanti saja** menyimpannya. Beberapa saran sekaligus datang sebagai satu kartu dengan **Lakukan** di masing-masing; ketuk satu baris untuk membacanya lengkap. Baris yang sudah dijawab menyebutkan apa yang terjadi (*Dimulai 12.50*, *Disimpan*, atau *Kedaluwarsa*), dan yang sudah dimulai membuka topiknya. Jika bot belum bisa mulai, misalnya karena ruang kerja mencapai batas hariannya, aplikasi menyebutkan alasannya dan sarannya tetap ada, jadi kamu bisa mencoba lagi nanti. Bot menanyakan satu hal dalam satu waktu: selama kartu di Umum belum dijawab, saran baru menunggu di bawah **Perlu kamu**, bukan menumpuk di chat. Saran juga dikumpulkan di bawah **Perlu kamu** di bagian atas **Chat**:

- **Saran**: hal-hal yang menurut bot perlu kamu tindak lanjuti, masing-masing dengan pendapat singkat satu baris dari bot. Ketuk **Lakukan** untuk membuka topik tempat bot mengerjakannya (tindakannya tetap melewati persetujuan), atau **Tutup** lalu pilih **Kali ini saja** atau **Jangan sarankan lagi**.

Saran juga datang sebagai push dari bot, dengan kata-katanya sendiri, mengikuti [aturan perhatian](/guide/attention)-mu: yang tidak mendesak menunggu ringkasanmu, dan saran yang terkait waktu (berangkat ke bandara, memesan kendaraan sebelum pertunjukan) bisa menunggu sampai waktunya. Di iPhone dan Android, push-nya punya tombol **Lakukan** dan **Nanti saja**. **Lakukan** membuka chat dengan bot yang mengerjakannya di sebuah topik; **Nanti saja** menghapus push dan menyisakan saran di bawah **Perlu kamu**.

Bot juga melakukan pemeriksaan tambahan saat ada hal baru untuk dilihat:

- **Setelah kamu menghubungkan aplikasi**, beberapa menit kemudian. Beberapa koneksi yang berdekatan waktunya berbagi satu pemeriksaan.
- **Saat sesuatu terjadi**: email baru dari seseorang atau perubahan kalender dalam 48 jam ke depan di Gmail, Google Calendar, atau Outlook yang terhubung lewat Composio (jika server sudah menyiapkan peristiwa Composio), atau acara baru dalam 48 jam ke depan di kalender yang dibagikan ponselmu. Pemeriksaan ini berjarak setidaknya 2 jam, paling banyak 6 kali sehari untuk setiap bot, menunggu jam tenangmu berakhir, dan tidak tersedia di paket Gratis.

Untuk menghemat biaya, pemeriksaan terjadwal melewati [jam tenang](/guide/attention)-mu (aktif dari 22.00 sampai 07.00 kecuali kamu mengubahnya; ringkasan mencakup malamnya). Jika kamu belum membuka Casama selama seminggu, bot memeriksa paling banyak sekali sehari, dan setelah sebulan berhenti sampai kamu kembali.

Sapaan memakai model murah bot jika ada, dan berhenti untuk hari itu begitu mencapai batas harian. Setiap eksekusi sapaan mendapat hingga 8 langkah (bukan 40 seperti biasa) dan memangkas pembacaan aplikasi di 8.000 karakter agar ringkasan dan pemeriksaan cepat selesai. Biayanya dipotong dari penggunaanmu seperti eksekusi lain. Pemeriksaan yang tidak menemukan apa-apa tidak menulis dan tidak mengirim apa pun. Jika ponselmu membagikan data kesehatan, ringkasan juga bisa berjalan saat kamu bangun, dan waktu terjadwal menjadi cadangannya.

Pemeriksaan dimulai dengan membaca email terbarumu (Gmail), dua hari ke depan di Google Calendar-mu, dan papan, sebelum bot memikirkan semua itu. Saat pemeriksaan terjadwal membaca persis apa yang dibaca pemeriksaan sebelumnya, pemeriksaan berhenti di situ dan hanya memakan biaya pembacaan itu. Pemeriksaan yang diminta olehmu atau oleh aplikasi selalu berjalan penuh, begitu juga pemeriksaan oleh bot yang terhubung dengan aplikasi lain atau yang kamu bagikan data ponsel.

Di Casama Cloud, semua sapaan dalam satu ruang kerja bersama-sama memakai paling banyak 40% batas harian pada model Casama, jadi tidak bisa menghabiskan apa yang dibutuhkan pesanmu sendiri.

Di Casama Cloud, paket membatasi berapa banyak bot yang bisa menyapa dan seberapa sering bot memeriksa:

| Paket | Bot dengan sapaan | Paling sering memeriksa setiap | Memeriksa saat sesuatu terjadi |
| --- | --- | --- | --- |
| **Gratis** | 1 | 24 jam | Tidak |
| **Plus** | 2 | 3 jam | Ya |
| **Pro** | 5 | 1 jam | Ya |
| **Max** | 20 | 1 jam | Ya |

Melewati batas akan membuka paywall. Setelah downgrade, bot yang paling lama tetap mempertahankan sapaannya. Server host mandiri tidak punya batas seperti itu.

## Batasan

- Sapaan (ringkasan pagi dan pemeriksaan) dibatasi 8 langkah per eksekusi, bukan 40. Lihat [Batas](/guide/limits).
- Rutinitas perangkat hanya bisa dibuat dengan meminta bot; **Rutinitas baru** tidak menawarkannya.
- Peristiwa Fokus dan Jangan Ganggu, serta buka kunci pertama di Android sebagai sinyal bangun, belum dikumpulkan.
- Android hanya mendengar notifikasi selama proses aplikasi Casama berjalan.
- Perubahan kalender diambil oleh pemeriksaan 5 menit; Casama belum menerima notifikasi perubahan dari penyedia kalender.
- Pemantau belum bisa memantau balasan email atau chat; balasan di tiket sudah bisa.
- Di aplikasi, **Edit** mengubah nama, instruksi, dan waktu rutinitas, tetapi tidak pemicunya. Untuk memakai pemicu lain, buat rutinitas baru.

## Terkait

- [Webhook](/develop/webhooks)
- [Aplikasi chat](/guide/chat-apps)
- [Perangkat](/guide/devices)
- [Perhatian dan notifikasi](/guide/attention)
- [Proyek dan papan tiket](/guide/projects)
- [Batas](/guide/limits)
