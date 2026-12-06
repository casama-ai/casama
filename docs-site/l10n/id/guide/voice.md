# Suara dan panggilan

Bicara dengan botmu alih-alih mengetik. Dikte pesan, minta balasan dibacakan, telepon bot secara langsung, dan biarkan bot menelepon ponselmu saat ada yang perlu kamu tangani. Bot juga bisa membuat audio lisan untukmu, seperti sulih suara.

Di Casama Cloud, suara berjalan dengan kunci milik Casama sendiri dan dibayar dari [kredit](/guide/usage#credits)-mu, jadi tidak ada kunci yang perlu ditambahkan dan tidak ada penyedia suara yang perlu dipilih. Jika kreditmu habis, dikte memakai pengenalan suara bawaan perangkatmu. Bagian selanjutnya untuk server host mandiri, tempat suara berjalan dengan kunci penyedia milik ruang kerjamu sendiri (atau kunci yang disiapkan admin server untuk semua orang).

## Kunci yang kamu butuhkan

Tambahkan kunci di **Pengaturan** → **Kunci model** → **Tambah kunci**.

| Fitur                      | Memerlukan                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dikte                    | Kunci OpenRouter, atau kunci bersama milik server                                      |
| Bacakan                   | Kunci OpenRouter, atau kunci bersama milik server                                      |
| Audio lisan yang dibuat bot     | Kunci OpenRouter, atau kunci bersama milik server                                      |
| Panggilan langsung                   | Kunci Google AI (Gemini), hanya dipakai untuk panggilan. Sudah termasuk di Casama Cloud, dan di server yang admin-nya mengatur kunci untuk seluruh server |
| Bot menelepon ponselmu         | Kunci Google AI untuk panggilan, ditambah push yang disiapkan di server untuk iOS dan Android |
| Kata pemicu                    | Tanpa kunci: berjalan di perangkatmu                                                     |

Setiap menit, detik, atau karakter suara dicatat di [Penggunaan](/guide/usage). Dengan kuncimu sendiri, penyedia menagih akunmu sendiri.

## Dikte pesan

1. Di chat, ketuk **Dikte** di kotak pesan. Izinkan akses mikrofon saat pertama kali.
2. Bicara, lalu ketuk **Hentikan dan transkripsikan**.
3. Teksnya masuk ke kotak pesan. Edit jika mau, lalu kirim.

Dikte memakai Whisper Large V3 Turbo di OpenRouter: kunci OpenRouter ruang kerja, atau kunci bersama milik server jika ruang kerja tidak punya.

Jika layanan dikte gagal atau tidak tersedia, aplikasi beralih ke pengenalan suara bawaan perangkatmu, jika perangkat memilikinya.

## Minta balasan dibacakan

Buka tindakan pesan bot lalu pilih **Bacakan**. Fitur ini memakai Gemini 3.8 Flash-Lite TTS di OpenRouter, dengan kunci OpenRouter ruang kerja atau kunci bersama milik server. Audio disimpan per pesan dan suara, jadi memutarnya lagi tidak memanggil penyedia lagi.

## Pilih suara bot

Bacakan dan panggilan selalu memakai suara Gemini, dan dikte selalu memakai Whisper, jadi tidak ada layanan yang perlu dipilih.

1. Buka **Profil bot** → **Suara**.
2. Jika mau, isi **Voice id**: salah satu suara bawaan Gemini, seperti Kore atau Puck. Kosongkan untuk memakai Kore.
3. Ketuk **Simpan**.

## Bot yang membuat audio lisan

Minta bot membuat narasi, sulih suara, intro podcast, atau pesan yang dibacakan dengan suara tertentu, dan bot bisa membuat audionya sendiri.

- Bot mengubah hingga 4.000 karakter menjadi ucapan per klip, dengan suara Gemini seperti Kore, Puck, atau Charon. Untuk teks yang lebih panjang, bot membuat beberapa klip dan menggabungkannya di komputernya.
- Audio diputar di bawah balasan bot. Audio disimpan di komputer bot jika ada, dan disimpan di [Pustaka](/guide/library).
- Dengan otonomi bawaan, bot bertanya padamu sebelum membuat audio.
- Fitur ini memakai layanan ucapan yang sama dengan bacakan (Gemini 3.8 Flash-Lite TTS di OpenRouter) dan dihitung dengan cara yang sama di [Penggunaan](/guide/usage). Di Casama Cloud, biayanya dibayar dari kredit.

Musik dan efek suara tidak didukung.

## Telepon bot secara langsung

Panggilan langsung dan panggilan telepon memakai **Gemini Live**, dengan kunci Google AI ruang kerja, atau kunci Google milik server jika ruang kerja tidak punya. Suara bot adalah salah satu suara bawaan Gemini (Kore secara bawaan).

1. Di chat, ketuk **Mulai panggilan suara** (ikon telepon di header).
2. Bot mengangkat dan bicara lebih dulu, seperti orang yang menjawab telepon: menyapa, dengan namamu jika tahu, dan bertanya apa yang bisa dibantu. Lalu bicaralah. Gunakan **Bisukan** dan **Akhiri panggilan** seperti di panggilan telepon.

Di Casama Cloud, panggilan sudah termasuk dan dibayar dari kredit; ruang kerja yang kehabisan kredit melihat paywall sebagai gantinya. Di server host mandiri tanpa kunci panggilan langsung, layar panggilan menyebutkannya, dengan **Dapatkan kunci gratis dari Google** (Google AI Studio) dan **Tambah kunci Google AI** (membuka **Kunci model** dengan Google sudah dipilih). Hanya pemilik dan admin yang bisa menambahkan kunci.

### Tetap dalam panggilan selagi memakai aplikasi

Panggilan tetap berjalan saat kamu meninggalkan layar panggilan. Kembali, ganti tab, buka chat lain, atau ketuk tautan, dan panggilan tetap berlanjut.

- **Di ponsel**, panggilan mengecil menjadi gelembung dengan wajah bot yang melayang di atas setiap layar. Cincin di sekelilingnya berdenyut mengikuti suara bot, dan timer panggilan ada di bawahnya.
  - Seret ke mana saja. Gelembung menempel ke sisi terdekat dan mengingat sisi mana.
  - Ketuk untuk kembali ke panggilan.
  - Tekan dan tahan untuk **Bisukan** dan **Akhiri panggilan**.
  - Lencana mikrofon mati berarti kamu sedang dibisukan. Titik kuning berarti bot butuh OK-mu untuk sesuatu.
- **Di jendela lebar** (Mac, web, dan tablet dalam mode lanskap dengan sidebar), panggilan menempel di bagian bawah sidebar: bot, timer, **Bisukan**, dan **Akhiri panggilan**. Klik untuk membuka panggilan.
- Layar panggilan punya tombol **Perkecil** di header-nya, yang fungsinya sama dengan kembali.
- Chat tempat panggilan itu berada menampilkan bar di bagian atas: "Dalam panggilan dengan Ava, ketuk untuk kembali".
- Selama layar panggilan terbuka di ponsel, layar tetap menyala.

Kamu hanya bisa berada dalam satu panggilan sekaligus. Menelepon bot kedua akan bertanya **Akhiri panggilan dengan Ava dan hubungi Max?**: **Akhiri dan panggil** menyimpan panggilan pertama dan memulai yang kedua. Menelepon bot yang sama lagi hanya membuka panggilannya. Jika bot meneleponmu selama panggilan, menjawabnya akan mengakhiri panggilan saat ini terlebih dahulu; di desktop, tombol jawab di banner bertuliskan **Akhiri dan jawab**.

### Saat bot mengerjakan sesuatu selama panggilan

Minta sesuatu yang lebih besar saat panggilan ("pesan jadwal ke dokter gigi", "cari penerbangan hari Jumat") dan bot memulainya sebagai tugas di chat sambil tetap mengobrol denganmu.

- Kartu **Sedang dikerjakan** dan strip di bawah nama bot ("Sedang dikerjakan: cari penerbangan · 0:42") tetap tampil selama tugas berjalan. Ketuk strip itu untuk menontonnya.
- Panggilan tidak ditutup karena hening selama tugas berjalan atau menunggumu.
- Saat tugas selesai, gagal, atau membutuhkanmu, bot memberitahumu, menunggu sampai tidak ada yang sedang bicara. Jika butuh OK-mu, **Izinkan** dan **Nanti saja** ada langsung di kartunya.
- **Tonton kerjanya:** saat tugas memakai komputer bot, gambar langsung kecil dari layarnya muncul di panggilan (di samping panggilan di jendela lebar). Ketuk untuk melihat layar dalam ukuran penuh dan mengambil alih; panggilan berlanjut di gelembung, dan mengetuk gelembung membawamu kembali. Gambar kecil itu diperbarui sekali per detik; video baru dimulai saat kamu membukanya dalam ukuran penuh.
- Ucapkan **"hentikan itu"** untuk menghentikan apa yang dimulai bot di panggilan ini, atau **"tunjukkan"** untuk melihat layarnya.
- Setelah kamu menutup panggilan, kartu panggilan mencantumkan apa saja yang dimulai di dalamnya, masing-masing dengan tautan ke hasil kerjanya.

### Setelah panggilan

Panggilan tampil di chat-nya sebagai satu kartu, bukan gelembung untuk setiap kalimat:

- **Topiknya:** ringkasan satu sampai tiga kalimat, ditulis bot beberapa detik setelah kamu menutup panggilan. Panggilan di bawah 30 detik tidak mendapat ringkasan.
- **Langkah berikutnya:** hal-hal yang disebutkan akan terjadi selanjutnya. **Lakukan** menyerahkan satu hal ke bot sebagai permintaan chat biasa; ✕ menyimpannya. Tidak ada yang dimulai sampai kamu mengetuk.
- **Dikerjakan saat panggilan:** tugas yang dimulai bot dan hal-hal cepat yang dilakukannya selagi kalian bicara, seperti mengingat fakta, membuat pengingat, atau mencari sesuatu. Ketuk salah satunya untuk membukanya.
- **Transkrip:** ketuk **Transkrip** untuk membaca panggilan kata demi kata di dalam kartu. Panggilan panjang terbuka di lembar tempat kamu bisa mencari dan menyalin.
- **Hubungi balik** menelepon bot lagi di chat yang sama, jadi bot ingat apa yang baru saja kalian bicarakan. Ini tombol utama saat panggilan terputus atau kamu melewatkan panggilan dari bot.
- **⋯** menyalin atau membagikan seluruh panggilan, atau menghapusnya (kartu beserta transkripnya).

Selama panggilan berlangsung, kartunya menampilkan **Dalam panggilan** dengan kalimat terakhir yang diucapkan dan **Kembali ke panggilan**. Panggilan tak terjawab dari bot meninggalkan kartu berisi alasan bot menelepon.

Ringkasannya memakai sedikit model kecil bot, seperti permintaan pembuka di chat kosong. Untuk mematikannya bagi satu bot: pengaturan bot > **Suara** > **Ringkas panggilan**.

### Panggilan dengan layar mati

Panggilan berlanjut seperti panggilan telepon saat kamu mengunci ponsel atau berpindah aplikasi.

- **iPhone:** panggilan tampil di pil hijau dan di layar kunci, seperti panggilan lainnya. Bisukan dan akhiri dari sana, atau dengan tombol AirPods atau headset-mu. (Di Tiongkok daratan, tempat Apple tidak mengizinkan ini, panggilan tetap berlanjut di latar belakang tanpa kontrol layar kunci.)
- **Android:** notifikasi panggilan menampilkan bot, durasi panggilan, **Bisukan**, dan **Akhiri panggilan**. Ketuk untuk kembali ke panggilan.
- **Layar kunci iPhone dan Dynamic Island:** panggilan juga tampil di sana dengan bot, timer, dan apa yang sedang dikerjakan bot. Di iOS 17 dan yang lebih baru, ada **Bisukan** dan **Akhiri panggilan**; ketuk untuk kembali ke panggilan.
- **Bar menu Mac:** bar menu menampilkan nama bot dan durasi panggilan. Menunya menampilkan panggilan di bagian atas, dengan **Bisukan**, **Akhiri panggilan**, dan **Tampilkan panggilan**.
- **Ada panggilan lain masuk** (telepon, FaceTime, Siri, atau alarm): panggilanmu ditahan. Bot menunggu dengan tenang, dan saat kamu kembali, bot melanjutkan. Timer menampilkan "Ditahan" selama itu.
- **Mencabut headphone** memindahkan panggilan ke speaker; panggilan tidak berhenti.
- **Berganti jaringan** (keluar dari Wi-Fi) menampilkan "Menyambung ulang" sebentar, lalu panggilan berlanjut.
- **Di web**, panggilan tetap berjalan di tab latar belakang, dan judul tab menampilkan "Dalam panggilan" beserta waktunya.
- Menggeser aplikasi untuk menutupnya akan mengakhiri panggilan. Apa yang sudah diucapkan sudah tersimpan.

Panggilan di chat yang sudah ada tahu jalannya chat itu: bot mendengar beberapa pesan terakhirnya (diketik atau diucapkan; hingga 20, sekitar 600 token, yang panjang dipotong) sebelum mengangkat, jadi kamu bisa melanjutkan dari titik terakhir.

### Layar panggilan

Bot tampil sebagai maskot awan Casama-nya, dianimasikan untuk panggilan. Bot tanpa ikon maskot tampil sebagai awan Casama berwarna lavender.

- Saat kamu bicara, bot mendengarkan: senyum lembut, berkedip, melirik, dan mengangguk.
- Saat bot bicara, mulutnya bergerak, ia sedikit memantul, dan bolanya berdenyut. Ukurannya sedikit membesar mengikuti suaranya.
- Maskot memudar saat kamu membisukan, dan berubah abu-abu jika panggilan terputus.
- Di ponsel, panggilan diputar lewat speaker. Ketuk tombol audio (**Speaker**) untuk beralih ke earpiece (**Telepon**). Jika headphone Bluetooth atau berkabel terhubung, tombol itu mencantumkannya untuk dipilih.
- **Teks** menampilkan beberapa baris terakhir percakapan di bawah bola. Matikan untuk hanya melihat bolanya; pilihan ini diingat di perangkat.
- Jika kurangi gerakan diaktifkan di pengaturan sistemmu, maskotnya diam.

Yang perlu diketahui:

- Sebelum memakai alat, bot menyebutkannya ("Sebentar, saya cek dulu"), jadi panggilan tidak menjadi hening. Alat yang butuh lebih dari sekitar 12 detik menyerahkan hasilnya ke chat, dan bot memberitahumu.
- Setiap alat tampil sebagai kartu di atas teks, dalam kata-kata sederhana beserta topiknya ("Mencari di web", "waktu terbaik memindahkan pakis ke pot baru"). Kartu berputar selama berjalan, menampilkan tanda centang saat selesai, lalu terlipat. Kartu yang butuh waktu lama menghitung detiknya.
- Saat tindakan butuh OK-mu, kartunya langsung bertanya di sana: ketuk **Izinkan** atau **Nanti saja** tanpa meninggalkan panggilan. Bot mendengar jawabanmu dan melanjutkan.
- Bot menyimpan bagian awal persona-nya (1.500 karakter pertama) dan sekumpulan kecil alat yang cocok untuk bicara: memori, pengetahuan, pencarian web, catatan untukmu, pengingat dan rutinitas, tiket, penggunaan, dan data perangkatmu. Setiap panggilan alat berjalan dengan persetujuan normal bot. Jika tindakan butuh persetujuanmu, bot memberitahumu, dan kamu menyetujuinya di aplikasi.
- Untuk pekerjaan yang lebih besar, apa pun yang butuh komputer, file, browser, atau aplikasi yang terhubung, bot memulai tugas di chat dan memberitahumu. Tugas berjalan di latar belakang dengan semua alat bot, dan hasilnya muncul di percakapan. Mengubah atau menghapus rutinitas dan memantau perubahan sesuatu juga berjalan dengan cara yang sama.
- Pada panggilan panjang, bot mengingat beberapa menit terakhir: setelah sekitar lima menit bicara, bagian terlama dibuang. Semua yang diucapkan tetap tersimpan di chat.
- Agar bot bisa memakai alat aplikasi terhubung tertentu secara langsung, seperti membuat issue GitHub selagi kamu bicara, buka pengaturan bot → **Suara** → **Alat saat panggilan** lalu centang alatnya. Setiap alat yang kamu tambahkan ikut di setiap panggilan, jadi menambah sedikit biaya setiap panggilan; pilih hanya yang akan kamu pakai lewat suara.
- Panggilan tanpa suara dari kedua pihak selama satu menit berakhir dengan sendirinya, jadi panggilan yang terlupa tidak terus berjalan. Panggilan menunggu selama tugas yang dimulainya masih berjalan.
- Panggilan berlangsung paling lama satu jam. Sekitar satu menit sebelumnya, bot memberitahumu bahwa ia harus segera menutup; pada satu jam, bot berpamitan, panggilan ditutup tanpa menyambung ulang, dan rekap seperti biasa muncul di chat.
- Pada panggilan yang dibayar dari kredit ruang kerjamu (atau terkena kuota atau anggaran), server memeriksa sebelum memulai (dan membatasi ruang kerja hingga 3 panggilan berbayar terbuka sekaligus), lalu memantau sisa ruang setiap 20 detik selama panggilan. Sekitar satu menit sebelum kredit, batas pengeluaran harian atau bulanan ruang kerja, atau anggaran harian bot habis, bot memperingatkanmu; saat tercapai, bot mengucapkan salam pamit singkat yang menjelaskan alasannya, menutup dengan rapi tanpa menyambung ulang, dan memasang rekap di chat. Lihat [Saat panggilan langsung berakhir karena batas](/guide/limits#when-a-live-call-ends-for-a-limit).
- Bot juga bisa menutup panggilan: ucapkan salam pamit atau "sudah itu saja" dan bot berpamitan lalu mengakhiri panggilan setelah selesai bicara. Versi aplikasi yang lebih lama tidak bisa, jadi bot memintamu mengetuk **Akhiri panggilan**.
- Di Gemini Live, **Penggunaan** mencatat biaya panggilan yang sebenarnya, dari jumlah token yang dilaporkan Gemini; panggilan lain diperkirakan per menit.
- Kamu bisa menyela. Saat kamu mulai bicara, bot berhenti bicara dan mendengarkan.
- Transkrip panggilan disimpan ke percakapan selagi kamu bicara, satu giliran demi satu giliran, jadi tidak ada yang hilang jika aplikasi tertutup atau crash. Jika aplikasi hilang di tengah panggilan (digeser tutup, kehabisan baterai, tanpa jaringan sama sekali), server mengakhiri panggilan setelah satu menit dan mencatat durasi sebenarnya.
- Alat layar, seperti mengklik di desktop bot, tidak ditawarkan selama panggilan.

## Mulai panggilan dengan kata pemicu

Di desktop dan Android, ucapkan sebuah frasa untuk memulai panggilan langsung dengan bot pilihan.

1. Buka **Pengaturan** → **Kata pemicu**.
2. Aktifkan **Dengarkan kata pemicu**.
3. Atur **Frasa**: dua atau tiga kata, seperti "hey casama".
4. Pilih **Hubungi bot ini**.

Pertama kali, aplikasi mengunduh model on-device open-source, sekitar 18 MB. Pendengaran hanya terjadi di perangkatmu selama Casama terbuka. Tidak ada yang dikirim ke mana pun sampai panggilan dimulai. Kata pemicu berhenti mendengarkan selama kamu dalam panggilan dan mulai lagi saat panggilan berakhir.

## Saat bot meneleponmu

<ReelEmbed id="c3" />

Bot bisa meneleponmu saat ada hal yang layak untuk menyela dan bicara lebih baik daripada pesan. Perangkatmu berdering seperti panggilan biasa, dengan nama bot dan alasannya.

| Perangkat            | Cara berderingnya                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Layar panggilan sistem (CallKit), bahkan saat aplikasi tertutup     |
| Android           | Layar panggilan layar penuh, bahkan saat aplikasi tertutup         |
| Desktop dan web   | Banner berdering di atas setiap layar, dengan **Jawab** dan **Tolak** |

Saat kamu menjawab, panggilan langsung terbuka di percakapan yang sama dan bot bicara lebih dulu. Aturannya:

- Panggilan berdering selama 45 detik. Jika tidak kamu jawab, kamu mendapat notifikasi berisi alasannya.
- Jam tenangmu berlaku. Selama jam tenang tidak ada yang berdering, dan kamu mendapat notifikasi berisi alasannya saat jam tenang berakhir. Lihat [Perhatian dan notifikasi](/guide/attention).
- Hanya satu panggilan yang berdering untukmu dalam satu waktu.
- Panggilan berdering di semua perangkatmu. Begitu kamu menjawab atau menolak di salah satunya, yang lain berhenti berdering. iPhone hanya berhenti selama Casama berjalan di latar belakang; jika tidak, deringnya berhenti sendiri saat waktunya habis.
- Di Android, **Panggilan di Layar Terkunci** tampil di Pengaturan → Aplikasi saat Android mematikan dering layar penuh. Tanpanya, panggilan tampil sebagai notifikasi; **Jawab** di notifikasi itu tetap membuka panggilan.
- Bot hanya bisa menelepon orang yang menjadi tujuan kerjanya.
- Bot bisa meneleponmu paling banyak 3 kali sehari secara total, dan bot yang sama menunggu 30 menit sebelum meneleponmu lagi. Setelah melewati salah satu batas, tidak ada yang berdering: kamu mendapat satu notifikasi berisi alasannya, dan bot diberi tahu mengapa tidak bisa menelepon.
- Dering yang tidak sampai ke perangkat mana pun (tidak ada ponsel yang disiapkan untuk panggilan, dan tidak ada komputer atau browser yang terbuka untuk banner) tidak dihitung terhadap kedua batas. Bot diberi tahu bahwa kamu tidak punya perangkat untuk dihubungi, jadi bot bisa menyebutkannya, dan kamu tetap mendapat notifikasi panggilan tak terjawab.
- Dering dan notifikasi dikirim ke akun yang masuk di ponsel itu. Keluar, dan ponsel itu berhenti menerima panggilan untuk akun lama; masuk sebagai orang lain, dan ponsel langsung menjangkau akun baru, tanpa memulai ulang aplikasi.
- Untuk menghentikan bot meneleponmu sama sekali, buka pengaturan bot lalu matikan **Bisa menelepon saya**. Bot lalu mengirim notifikasi sebagai gantinya.

Pemilik server bisa mengubah batas panggilan dan dering di konsol admin (**Services** → **Call limits**); lihat [Konfigurasi](/self-hosting/configuration).

### Penyiapan server untuk ponsel yang berdering

Jika kamu meng-host sendiri, ponsel memerlukan kredensial push di server:

| Platform | Pengaturan                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (kunci `.p8`, langsung atau path file), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (akun layanan Firebase, teks JSON atau path file)                     |

`APNS_VOIP_TOPIC` bawaannya `ai.casama.app.voip`. Tanpa ini, desktop dan web tetap berdering lewat banner selama aplikasi terbuka. Lihat [Konfigurasi](/self-hosting/configuration).

## Batasan

- Panggilan langsung hanya berjalan di Gemini Live; penyedia suara realtime lain tidak didukung.
- Di Gemini Live, gunakan headphone di komputer desktop jika bot seperti mendengar suaranya sendiri: peredaman gema tergantung perangkat.
- Kata pemicu tidak tersedia di iOS atau di web, dan di Android hanya mendengarkan selama aplikasi terbuka.
- Bot belum bisa menelepon nomor lain, seperti nomor bisnis.
- Koneksi penyedia mengikuti dokumentasi publik setiap penyedia dan sudah diuji dengan pengganti, belum dengan setiap penyedia sungguhan.

## Terkait

- [Chat](/guide/chat)
- [Perhatian dan notifikasi](/guide/attention)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Penggunaan dan anggaran](/guide/usage)
- [Batas](/guide/limits)
- [Aplikasi chat](/guide/chat-apps)
