# Notifikasi dan perhatian

Bot memberitahumu saat mereka butuh keputusan, saat pekerjaan selesai, dan saat mereka melihat sesuatu. Casama menentukan seberapa keras memberitahumu: notifikasi push sekarang, push nanti, atau catatan tenang di kotak masukmu yang menunggu ringkasan berikutnya. Pakai halaman ini untuk mengatur jam tenang, memilih bot mana yang boleh menyela, dan memahami kenapa sebuah pesan membuat ponselmu bergetar atau tidak.

## Ke mana notifikasi pergi

Setiap notifikasi masuk ke salah satu dari tiga tempat di bagian atas **Chat**:

| Tempat | Isinya |
| --- | --- |
| Chat bot | Apa yang disampaikan bot: ringkasan, hasil rutinitas, saran, dan balasannya masuk ke chat **Umum**-mu dengan bot itu (atau ke topik yang sesuai). Membuka chat menandainya sudah dibaca. |
| **Perlu kamu** | Persetujuan, permintaan ambil alih dan rahasia, saran, dan ide keahlian, dari semua botmu. Bagian ini hanya muncul saat ada yang menunggu. Lihat [Otonomi dan persetujuan](/guide/autonomy). |
| **Pembaruan** | Pemberitahuan ruang kerja yang tidak termasuk chat mana pun (ada yang bergabung, panggilan tak terjawab, referal, peringatan server) dan halaman yang diterbitkan botmu. Semua yang dibuat bot juga ada di [Pustaka](/guide/library). |

Di **Pembaruan**, ketuk **Tandai semua sudah dibaca** untuk menghapus jumlah belum dibacanya. Persetujuan, permintaan ambil alih, dan permintaan rahasia otomatis ditandai sudah dibaca begitu ada yang menjawabnya, dan membuka chat bot menandai hasilnya sudah dibaca.

Kalau kamu tergabung di beberapa ruang kerja, pengalih ruang kerja menampilkan titik saat ruang kerja lain punya persetujuan tertunda atau notifikasi yang belum dibaca.

## Aktifkan notifikasi push

Saat pertama kali aplikasi punya sesuatu yang layak diberitahukan, aplikasi menampilkan **Aktifkan notifikasi**.

1. Ketuk **Aktifkan**.
2. Izinkan notifikasi di permintaan sistemmu.

Ketuk **Nanti saja** untuk melewati; aplikasi akan menawarkan lagi nanti.

Push berfungsi di aplikasi iOS, Android, dan macOS, serta di aplikasi web kalau build server menyertakan web push. Aplikasi Windows dan Linux menampilkan notifikasi sistem selama Casama berjalan, di jendelanya atau di tray. Aplikasi ini tidak punya layanan push, jadi tidak ada yang masuk saat aplikasi ditutup.

Notifikasi dikirim ke akun yang masuk di ponsel. Saat kamu keluar, ponsel itu berhenti menerima notifikasi akun lama; saat seseorang masuk, ponsel langsung mulai menerima notifikasi orang itu, tanpa perlu memulai ulang aplikasi.

Selama aplikasi terbuka di depanmu, tidak ada yang bergetar. Sebagai gantinya, banner di bagian atas aplikasi menampilkan apa yang masuk, dengan **Tinjau** untuk hal yang perlu kamu tangani dan **Buka** untuk balasan.

## Saat bot membalas

Tanyakan sesuatu ke bot, tinggalkan chat atau kunci ponselmu, dan kamu akan mendapat notifikasi saat jawabannya siap. Notifikasi menampilkan awal balasan, dan mengetuknya membuka chat. Kalau bot tidak bisa menyelesaikannya, notifikasi menampilkan **Tidak bisa diselesaikan** beserta alasannya.

- Hanya untuk hal yang kamu tanyakan di chat (atau dengan menyebut bot), dan hanya saat bot butuh setidaknya 10 detik. Jawaban cepat sudah tiba selagi kamu masih melihat.
- Tidak pernah untuk chat yang sedang kamu buka, di perangkatmu yang mana pun. Kalau chat itu terbuka di Mac-mu, ponselmu juga tetap diam.
- Satu notifikasi per chat: balasan yang lebih baru menggantikan yang lebih lama, dan membuka chat menghapusnya.
- Balasan tidak dihitung dalam batas harian bot, karena kamu yang memintanya. Jam tenang tetap menahannya, dan balasan yang sudah kamu baca sebelum jam tenang berakhir tidak dikirim sebagai push sama sekali.
- Di chat bersama, hanya orang yang bertanya yang mendapat notifikasi.
- Balasan di aplikasi chat seperti Telegram atau Slack datang dari aplikasi itu, bukan dari Casama.

Agar teks balasan tidak muncul di layar kuncimu, nyalakan **Sembunyikan teks balasan** (lihat di bawah). Notifikasi lalu hanya menyebutkan bot mana yang membalas.

## Pilih apa yang dikirim sebagai push

Buka **Pengaturan**, lalu di bagian **Aplikasi**, ketuk **Notifikasi**. Setiap jenis punya tombolnya sendiri. Jenis yang dimatikan tetap masuk ke aplikasi; hanya saja tidak bergetar.

| Jenis | Cakupannya |
| --- | --- |
| **Balasan** | Balasan siap dan tidak bisa diselesaikan |
| **Perlu kamu** | Persetujuan, kata sandi, dan pengambilalihan yang ditunggu botmu, serta panggilan tak terjawab. Kalau ini dimatikan, bot menunggu sampai kamu membuka aplikasi. |
| **Rutinitas dan ringkasan** | Hasil rutinitas, ringkasan pagimu, dan pesan yang dikirim bot kepadamu |
| **Saran dan sapaan** | Apa yang ditawarkan botmu untuk dikerjakan |
| **Akun** | Kredit hampir habis, proyek, Casama Link, dan servermu |

Di Android, setiap jenis juga merupakan saluran notifikasi tersendiri, jadi kamu bisa mengubah suara atau tingkat pentingnya di pengaturan sistem.

## Setujui dari notifikasi

Notifikasi persetujuan punya tombol **Setujui** dan **Tolak** di iPhone, Mac, dan Android. Kamu harus membuka kunci perangkat dulu. Aplikasi terbuka di persetujuan itu dan menampilkan jawabannya. Persetujuan berisiko tinggi hanya punya **Tinjau**, yang membukanya agar kamu bisa membaca semuanya dulu.

Di jam tangan, tombolnya adalah **Izinkan** dan **Tolak**, dan berfungsi tanpa ponsel: lihat [Casama di Apple Watch](./apple-watch) dan [Casama di Wear OS](./wear-os).

::: tip Host mandiri
Push butuh proyek Firebase: server butuh akun layanannya dan aplikasi harus di-build dengan proyek yang sama. Tanpa itu, kotak masuk dalam aplikasi tetap berfungsi. Lihat [Konfigurasi](/self-hosting/configuration).
:::

## Atur jam tenang

Jam tenang menahan push semalaman (atau kapan pun kamu pilih). Aplikasi tetap terisi; push-nya tiba saat jendela waktu itu berakhir. Jam tenang **aktif secara default, dari 22.00 sampai 07.00** di zona waktumu, yang mengikuti ponselmu. Bot juga tidak menjalankan sapaan terjadwal selama jam tenang; ringkasan pagimu mencakup apa yang terjadi semalam.

Untuk mengubahnya:

1. Buka **Pengaturan**, lalu di bagian **Aplikasi**, ketuk **Jam tenang**.
2. Nyalakan atau matikan jam tenang.
3. Atur **Dari** dan **Hingga**. Jendela waktunya bisa melewati tengah malam, misalnya 22.00 sampai 07.00.
4. Ketuk **Simpan**.

Saat jam tenang berakhir, Casama mengirim push yang tertunda, kecuali yang sudah kamu baca di aplikasi.

### Pilih per bot

1. Buka chat bot, ketuk namanya, lalu ketuk **Notifikasi dari bot ini**. Kamu juga bisa meminta bot untuk diam; membuat dirinya lebih tenang langsung berlaku, tapi kembali ke jam biasamu akan meminta persetujuanmu dulu.
2. Pilih salah satu:

| Opsi | Fungsinya |
| --- | --- |
| **Ikuti jam tenang saya** (default) | Memakai jam tenangmu dari Pengaturan |
| **Selalu beri tahu saya** | Bot ini tetap mengirim push bahkan selama jam tenangmu |
| **Jam tenangnya sendiri** | Bot ini memakai jendela waktunya sendiri, bukan milikmu |

Pengaturan ini hanya milikmu. Orang lain di ruang kerja mengatur milik mereka sendiri.

## Apa yang menyelamu, dan kapan

Notifikasi terbagi menjadi tiga kelompok.

**Yang mendesak langsung dikirim sebagai push**, bahkan selama jam tenang:

- Persetujuan dari chat atau panggilan suara, karena ada yang sedang menunggu di percakapan.
- Panggilan tak terjawab dari bot.
- Pesan proaktif yang ditandai mendesak oleh bot, seperti saran yang mendesak.

**Pembaruan langsung mengikuti jam tenang**: persetujuan dari rutinitas dan pekerjaan latar lainnya, pesan yang dikirim bot kepadamu, permintaan ambil alih dan rahasia, dan sejenisnya. Semuanya dikirim sekarang, atau saat jam tenangmu berakhir.

**Pesan proaktif mengikuti aturan perhatian.** Ini adalah pesan yang tidak kamu minta pada saat itu: hasil rutinitas, saran dari sapaan, dan sejenisnya. Push sebuah saran datang dari bot, dengan kata-katanya sendiri ("Mau saya pesankan tumpangan ke pertunjukan jam 7?"), dan beberapa menunggu sampai waktunya penting, misalnya satu jam sebelum acara. Masing-masing punya tingkat urgensi:

| Urgensi | Yang terjadi |
| --- | --- |
| Mendesak | Dikirim sekarang, bahkan selama jam tenang |
| Normal | Dikirim, kecuali kamu sedang sibuk (lihat di bawah). Selama jam tenang, push menunggu sampai jendela waktunya berakhir. |
| Rendah | Tidak pernah dikirim sebagai push. Pesan menunggu di kotak masukmu untuk ringkasan berikutnya. |

## Aturan perhatian: saat kamu sibuk

Pesan proaktif dengan urgensi normal tidak dikirim sebagai push selama salah satu kondisi ini berlaku. Pesan itu masuk ke kotak masukmu dan menunggu ringkasan berikutnya.

| Kamu sibuk saat | Cara Casama mengetahuinya |
| --- | --- |
| Fokus aktif | Peristiwa Fokus terbaru dari perangkatmu dalam 12 jam terakhir adalah "aktif" |
| Kamu sedang menyetir | Peristiwa menyetir terbaru dalam 3 jam terakhir adalah "aktif" |
| Kamu sedang rapat | Acara berjadwal di kalender yang kamu bagikan dari perangkatmu sedang berlangsung |
| Bot sudah cukup banyak bicara hari ini | Bot itu sudah mengirim 5 push yang tidak mendesak hari ini, menurut zona waktumu (ringkasan pagi tidak dihitung) |

Data Fokus, menyetir, dan kalender berasal dari apa yang kamu bagikan di **Pengaturan → Lanjutan → Koneksi perangkat**. Lihat [Perangkatmu](/guide/devices). Batas harian dihitung per bot, jadi satu bot yang banyak bicara tidak menghabiskan jatah bot lain.

### Ringkasanmu membawa yang tertunda

Ringkasan pagimu berasal dari **Sapaan** bot (di **Profil bot**-nya). Saat ringkasan berjalan, ringkasan itu menyertakan pesan yang tertunda dalam 36 jam terakhir, masing-masing dengan alasan kenapa tertunda, jadi tidak ada yang hilang. Lihat [Rutinitas](/guide/routines).

## Kenapa saya melihat ini?

Pesan proaktif di kotak masuk punya tombol info. Ketuk untuk membuka **Kenapa saya melihat ini?**, yang menampilkan:

- Aturan yang mengirimnya: rutinitas dan pemicunya dalam kata-kata (misalnya "saat kamu tiba di Rumah"), ringkasan pagimu, atau saran dari sapaan.
- **Dipakai:** jenis data perangkat yang dilihat bot, kalau ada.
- **Urgensi:** rendah, normal, atau mendesak.
- Kenapa pesan itu tertunda, kalau memang tertunda. Misalnya: "Pesan ini menunggu saat kamu sedang rapat dan datang bersama ringkasanmu."

Agar lebih jarang mendengar dari sebuah bot, ketuk **Kurangi yang seperti ini**. Bot menyimpan preferensi yang disematkan untuk mengirim pesan seperti ini hanya saat benar-benar penting, atau memasukkannya ke ringkasanmu. Hanya kamu yang bisa melakukan ini untuk notifikasimu sendiri.

## Email bulanan Casama

Di Casama Cloud, kamu bisa menerima paling banyak satu email per bulan tentang hal baru dan rencana berikutnya di Casama. Email ini mati kecuali kamu menyalakannya.

1. Buka **Pengaturan**, lalu di bagian **Aplikasi**, cari **Email bulanan Casama**.
2. Nyalakan atau matikan.

Kamu juga bisa mencentang kotaknya saat membuat akun, atau menjawab kartu kecil di atas chat-mu. Setiap email punya tautan untuk berhenti berlangganan, dan berhenti berlangganan di sana juga mematikan tombolnya di aplikasi. Menghapus akunmu akan mengeluarkanmu dari daftar. Server host mandiri tidak menampilkan opsi ini.

## Batasan

- Jam tenang mengikuti zona waktu yang dilaporkan perangkatmu. Aplikasi menyimpannya setelah kamu masuk dan setiap kali kamu kembali ke aplikasi, jadi setelah bepergian, buka aplikasi sekali untuk memindahkan jam tenang, ringkasan, dan rutinitas di zona lamamu ke zona baru.
- Pesan yang menunggu ringkasan hanya dikirim lewat ringkasan. Kalau tidak ada bot yang menyalakan **Sapaan**, pesan itu tetap di kotak masukmu tanpa push.
- Fokus dan menyetir butuh perangkat yang melaporkannya. Lihat [Perangkatmu](/guide/devices) untuk platform mana saja yang melaporkannya.
- Di Windows dan Linux, notifikasi hanya muncul selama Casama berjalan (di jendelanya atau di tray). Notifikasinya tidak punya tombol Setujui atau Tolak.
- Badge ikon aplikasi (iPhone dan Mac) menghitung apa yang menunggumu: persetujuan, pengambilalihan, dan notifikasi yang belum dibaca.

## Terkait

- [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy)
- [Rutinitas](/guide/routines)
- [Perangkatmu](/guide/devices)
- [Suara](/guide/voice)
