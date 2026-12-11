# Aplikasi chat

Aplikasi chat memungkinkan orang menjangkau bot dari alat pesan yang sudah mereka pakai: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams, dan Discord. Bot menjawab di utas yang sama, dan setiap percakapan juga muncul di aplikasi Casama. Linear dan Jira bekerja dengan cara yang sama: tugaskan issue ke bot dan bot membalas dengan komentar (lihat [Beri bot issue Linear atau Jira](#give-a-bot-a-linear-or-jira-issue)).

## Bot Telegram Casama

Di Casama Cloud, kamu tidak perlu bot Telegram sendiri. Casama menjalankan satu bot untuk semua orang, dan kamu menghubungkannya dengan satu ketukan:

1. Buka **Pengaturan** → **Aplikasi chat** → **Hubungkan Telegram**, atau buka bot, lalu **Profil bot** → **Lanjutan** → **Aplikasi chat** → **Gunakan bot Telegram Casama**.
2. Telegram terbuka. Tekan **Start**. Lakukan ini di akun Telegram-mu sendiri: tautan menghubungkan akun Telegram mana pun yang membukanya ke akunmu.
3. Aplikasi menampilkan **Telegram terhubung**.

Atau mulai dari Telegram: kirim pesan ke [@casama_ai_bot](https://t.me/casama_ai_bot) berisi email akun Casama-mu. Casama mengirim tautan ke alamat itu; buka tautannya dan ketuk **Hubungkan** dalam 15 menit. Bot memberi jawaban yang sama, baik alamat itu punya akun maupun tidak.

### Baru di Casama?

Kamu bisa mendaftar dari Telegram. Kamu tidak perlu aplikasinya dulu.

1. Kirim pesan ke [@casama_ai_bot](https://t.me/casama_ai_bot) dan kirim alamat emailmu.
2. Bot memberi tahu bahwa ia baru saja mengirim tautan ke alamatmu. Tautan itu menghubungkan Telegram ini ke akun Casama-mu, atau membuatkan akun kalau kamu baru, dan berlaku selama 15 menit. Bot memberi jawaban yang sama, baik alamat itu punya akun maupun tidak.
3. Buka tautan di email. Kalau kamu baru, halamannya menunjukkan apa yang akan terjadi. Ketuk **Set up my account**.
4. Casama membuat akunmu, ruang kerja pertama ("Ana's space"), dan bot pertama bernama Casama, lalu menghubungkan Telegram ini kepadamu. Langsung mulai chat di Telegram.

Hanya membuka tautan tidak mengubah apa pun, jadi pemindai email tidak bisa menyiapkan apa pun. Untuk memakai aplikasinya nanti, masuk dengan alamat email yang sama ([casama.ai/download](https://casama.ai/download)).

Selama daftar tunggu Casama Cloud aktif, mengetuk tautan tanpa undangan akan memasukkan alamatmu ke [daftar tunggu](/guide/getting-an-invite). Bot memberitahumu: "You're on the Casama waitlist." Saat kamu dipersilakan masuk, bot mengirim pesan di Telegram. Kirim emailmu lagi dan bot akan menyiapkan akunmu.

Punya kode undangan? Kirim ke bot sebagai pesan (kode 6 karakter dari teman, kode seperti SHOWHN-DEC8, atau kode sekali pakai `XXXX-XXXX`), atau buka tautan `t.me/casama_ai_bot?start=CODE`. Bot menjawab "Invite code accepted". Lalu kirim emailmu. Kode disimpan selama sehari. Kode yang sudah kedaluwarsa tetap menempatkanmu di dekat urutan depan daftar tunggu.

Kamu bisa meminta 3 email per jam dari satu akun Telegram dan 3 email per hari untuk satu alamat. Alamat email sekali pakai tidak mendapat email.

Setelah itu:

- Pesanmu masuk ke chat **Umum** dengan bot, chat yang sama seperti di aplikasi, jadi kamu bisa melanjutkan di mana saja. Balasan dikirim kembali ke Telegram hanya untuk pesan yang kamu kirim dari Telegram.
- Tombol **Setujui** dan **Tolak** muncul di Telegram saat bot butuh OK darimu. Eksekusi yang dimulai dari Telegram selalu bertanya seperti biasa, bahkan saat ruang kerja menyalakan Akses penuh.
- Foto, file, dan pesan suara berfungsi dua arah.
- Kalau ada lebih dari satu bot, awali pesan dengan **@Name** untuk mengirimnya sekali ke bot lain, atau kirim **/bots** untuk beralih. Setiap balasan lalu diawali dengan nama bot.
- **/stop** menghentikan apa yang sedang dikerjakan bot. **/help** menampilkan daftar perintah. **/disconnect** (atau **Pengaturan** → **Aplikasi chat** → **Putuskan Telegram**) memutuskannya; riwayat chat-mu tetap ada.
- Satu akun Telegram menjadi milik satu akun Casama. Menghubungkannya lagi dari akun atau ruang kerja lain akan memindahkannya.
- Orang yang belum terhubung mendapat catatan singkat tentang cara menghubungkan atau mendaftar, dan tidak ada yang lain.

Server host mandiri bisa menjalankan bot bersamanya sendiri, dengan alur pendaftaran yang sama sesuai aturan server itu sendiri (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` mematikannya). Buat bot dengan @BotFather dan atur `TELEGRAM_HOSTED_BOT_TOKEN` dan `TELEGRAM_HOSTED_WEBHOOK_SECRET` (string acak apa pun sepanjang 16 karakter atau lebih). Tanpa itu, hubungkan bot milikmu sendiri per bot seperti di bawah.

## Kirim email ke Casama: get@casama.app

Di Casama Cloud, kamu juga bisa mulai lewat email. Tulis ke **get@casama.app** tentang apa saja, dari aplikasi email mana pun. Tidak ada yang perlu diinstal.

1. Casama menjawab sekali, di utas yang sama, dengan tombol **Set up my account**.
2. Ketuk tombol itu, lalu ketuk **Set up my account** di halaman yang terbuka. Casama membuat akunmu, ruang kerja pertama, dan bot bernama Casama, lalu menjawab email yang kamu kirim.
3. Setelah itu, tulis saja ke get@casama.app kapan pun. Email dari alamatmu masuk ke chat Umum-mu dengan Casama, chat yang sama seperti di aplikasi, dan jawabannya kembali lewat email. File yang kamu lampirkan ikut terkirim, dan file yang dibuat bot dilampirkan ke jawabannya.

Sudah punya akun Casama? Tulis dari alamat email akun itu. Casama akan menjawab dengan tombol **Hubungkan**; ketuk sekali, dan alamat itu terhubung.

- **Bot lain:** awali subjek atau baris pertama dengan namanya, seperti `@Max what's on today?`.
- **Persetujuan:** saat bot butuh OK darimu, permintaannya menunggu di aplikasi. Balasan "ya" lewat email tidak menyetujui apa pun.
- **Siapa yang mendapat jawaban:** Casama hanya membalas email yang domain pengirimnya mengonfirmasinya (SPF, DKIM, atau DMARC), tidak pernah ke balasan otomatis atau milis, dan mengirim paling banyak satu email penyiapan per hari (tiga per minggu) ke satu alamat. Tidak ada yang bisa membuat Casama mengirim email ke alamat yang hanya mereka ketik.
- **Daftar tunggu:** selama daftar tunggu Casama Cloud aktif, ketukan itu memasukkan alamat baru ke daftar tunggu. Casama mengirim tautan baru ke alamat itu saat kamu dipersilakan masuk. Masukkan kode undangan di subjek email pertamamu untuk melewati antrean.
- **Berhenti:** balas `stop` ke email Casama mana pun, atau tulis ke dukungan untuk memutuskan alamat itu.

Server host mandiri dengan email yang di-hosting bisa menawarkan hal yang sama: atur `EMAIL_SIGNUP_NAME` (misalnya `get`) dan, kalau mau, `EMAIL_SIGNUP_DAILY_MAX` (email penyiapan per hari, 300 secara default).

## WhatsApp (agen pribadi)

Hubungkan akun WhatsApp-mu sendiri ke bot lewat fitur bawaan WhatsApp **Agen Pihak Ketiga** ([Bantuan WhatsApp](https://faq.whatsapp.com/1022679690578731/)) – tanpa akun Meta Business, ID nomor telepon, atau URL webhook publik:

1. Di WhatsApp, buka **Pengaturan** → **Agen** → **Tambahkan agen**, beri nama (dan foto jika mau), lalu ketuk **Tambahkan**. *(Tersedia di negara yang didukung; maksimal 5 agen per akun WhatsApp.)*
2. Buka chat agen yang baru, ketuk **Info chat** → **Kunci API**, lalu salin kuncinya.
3. Di Casama, buka bot → **Profil bot** → **Lanjutan** → **Aplikasi chat** → **Hubungkan WhatsApp**, tempel kunci API, lalu ketuk **Hubungkan WhatsApp**.
4. Kirim pesan ke agen barumu di WhatsApp.

Setelah itu:

- Hanya kamu yang bisa mengirim pesan ke agenmu (chat 1:1, tanpa grup). Pesanmu masuk ke chat **Umum** milik bot, dan balasan dikirim kembali ke WhatsApp hanya untuk pesan yang kamu kirim dari WhatsApp.
- Foto, audio, video, dan dokumen bisa dikirim dua arah (hingga 5 MB untuk gambar dan 16 MB untuk file lain).
- Saat sebuah langkah membutuhkan persetujuanmu, Casama mengirimkan notifikasi push dan catatan singkat di WhatsApp supaya kamu bisa memeriksanya di aplikasi.
- Kalau kamu membuat ulang kunci di WhatsApp atau memasang ulang WhatsApp, buka kanal WhatsApp di **Aplikasi chat** lalu ketuk **Perbarui kunci API**.
- **Catatan privasi:** percakapan dengan agen pihak ketiga dikelola oleh Meta atas nama agen tersebut dan tidak dienkripsi end-to-end.

Butuh nomor bisnis untuk banyak pelanggan? Ketuk **+** di **Aplikasi chat**, pilih **WhatsApp**, lalu beralih ke **Business Cloud API (webhook)**.

## Casama di Messenger

Di Casama Cloud, kamu juga bisa mengirim pesan ke Halaman Facebook Casama di Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama memberi tahu bahwa ia asisten AI dan meminta alamat emailmu.

1. Kirim alamat emailmu di chat. Casama mengirimimu tautan yang berlaku selama 15 menit: **Set up my account** untuk alamat baru, **Hubungkan** untuk alamat yang sudah punya akun. Jawaban di chat sama saja dalam kedua kasus.
2. Ketuk tombol di halaman yang dibuka tautan itu. Casama membuat akun kalau perlu dan menghubungkan akun Messenger-mu.
3. Pesanmu lalu masuk ke chat Umum dengan botmu, dan jawabannya kembali di Messenger. Foto dan file berfungsi dua arah.

- Awali pesan dengan **@Name** untuk mengirimnya sekali ke bot lain.
- Persetujuan menunggu di aplikasi. Kirim **stop** atau **disconnect** untuk memutuskan.
- Messenger hanya mengizinkan Halaman menjawab dalam 24 jam sejak pesan terakhirmu, jadi sapaan dan peringatan tidak dikirim ke Messenger.
- Satu akun Messenger menjadi milik satu akun Casama. Menghubungkannya dari akun lain akan memindahkannya.

Server host mandiri bisa menjalankan bot Halaman sendiri: buat aplikasi Meta dengan produk Messenger, hubungkan sebuah Halaman, lalu atur `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET`, dan `MESSENGER_HOSTED_VERIFY_TOKEN` (string acak apa pun sepanjang 16 karakter atau lebih). Arahkan webhook aplikasi ke `https://<your server>/hooks/messenger/hosted` dengan verify token itu, berlangganan ke `messages` dan `messaging_postbacks`.

## Cara kerjanya

- Setiap aplikasi chat terhubung ke satu bot.
- Bot hanya menjawab orang yang ada di daftar **Pengirim yang diizinkan** aplikasi chat. Pesan dari orang lain tidak dibalas dan dicatat di **Aktivitas** aplikasi chat sebagai "Ignored: not on the allowed list".
- Setiap utas luar menjadi satu percakapan Casama, berjudul nama aplikasi dan pengirim atau subjeknya, seperti "Telegram: Ana". Pesan lanjutan di utas itu melanjutkan percakapan yang sama.
- Setiap pesan sampai ke bot dengan awalan asalnya, seperti `(Telegram, from Ana)`, dan memulai eksekusi. Saat bot mengatakan sesuatu sebelum mulai bekerja ("Siap, sedang memotong sekarang."), baris itu langsung dikirim ke utas; saat eksekusi selesai, balasan akhirnya menyusul. Utas email adalah pengecualian: email hanya mendapat jawaban akhir yang lengkap (dengan file terlampir), ditambah satu email singkat "sedang dikerjakan" kalau pekerjaan berjalan lebih dari 60 detik.
- Kalau aplikasi mengirim pesan yang sama dua kali (misalnya Slack mencoba ulang setelah beberapa detik), bot menjawabnya sekali.
- Percakapan menjadi milik orang yang menghubungkan aplikasi chat, dan eksekusi bertindak untuk orang itu. Orang itu melihat chat-chat ini di aplikasi.

## Hubungkan aplikasi chat

Kamu perlu mengelola bot untuk menghubungkan aplikasi chat.

1. Buka bot, lalu **Profil bot** → **Lanjutan** → **Aplikasi chat**.
2. Ketuk **Hubungkan aplikasi chat**.
3. Pilih **Aplikasi** dan beri koneksi itu **Nama**.
4. Tempel kredensial dari pengaturan pengembang aplikasi tersebut (lihat tabel di bawah). Kredensial disimpan terenkripsi dan tidak pernah ditampilkan lagi.
5. Di **Pengirim yang diizinkan**, tambahkan satu per baris: alamat email (atau `*@example.com` untuk seluruh domain), nomor telepon, atau ID pengguna. Kamu bisa membiarkannya kosong dan menambahkan orang nanti; sampai saat itu, bot tidak menjawab siapa pun.
6. Ketuk **Tambah**.
7. Casama menampilkan **Alamat webhook**. Tempelkan ke pengaturan webhook aplikasi. Telegram adalah pengecualian: Casama mengatur webhook-nya untukmu.

| Aplikasi       | Yang kamu tempel                                                                  | Tujuan webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token bot** dari @BotFather                                                   | Diatur otomatis                                          |
| Email     | **Alamat email**, **Kunci API** Resend, dan **Rahasia penanda tangan** webhook     | Webhook masuk Resend untuk email yang diterima                |
| SMS       | **Nomor telepon**, **SID akun**, dan **Token autentikasi** Twilio                     | Webhook pesan masuk untuk nomor itu di Twilio            |
| Slack     | **Token bot** dan **Rahasia penanda tangan**                                            | URL permintaan Event Subscriptions, berlangganan ke `message.im`, `app_mention`, `reaction_added`, dan `reaction_removed` |
| WhatsApp  | **ID nomor telepon**, **Token akses**, dan **Rahasia aplikasi** dari Cloud API      | URL callback webhook Meta, dengan **Token verifikasi**       |
| Messenger | **Token akses halaman** dan **Rahasia aplikasi**                                        | URL callback webhook Meta, dengan **Token verifikasi**       |
| Feishu    | **ID aplikasi**, **Rahasia aplikasi**, **Kunci enkripsi**, dan **Token verifikasi**          | URL permintaan langganan event aplikasi                   |
| iMessage  | Tidak ada; pilih **Mac**-mu                                                      | Tidak ada                                                       |
| Microsoft Teams | **ID aplikasi** bot Azure dan client secret-nya (**Rahasia aplikasi**)             | Endpoint pesan bot Azure                         |
| Discord   | **ID aplikasi** (application id), **Kunci publik**, dan **Token bot**                   | Interactions Endpoint URL aplikasi                |
| Linear    | **ID pengguna bot di pelacak**, **Kunci API**, dan **Rahasia penanda tangan** webhook | Webhook Linear untuk issue dan komentar           |
| Jira      | **Alamat situs (https://…)**, **Email akun**, **ID pengguna bot di pelacak**, **Kunci API** (token API), dan **Rahasia penanda tangan** webhook | Webhook Jira untuk issue dibuat, issue diperbarui, dan komentar dibuat |

Untuk WhatsApp dan Messenger, Casama membuat **Token verifikasi** untuk penyiapan Meta dan menampilkannya sekali, tepat setelah kamu menghubungkan. Salin saat itu juga.

Permintaan dari setiap aplikasi diperiksa sebelum apa pun terjadi: token rahasia Telegram, tanda tangan bergaya Svix pada email, tanda tangan Twilio pada SMS, permintaan bertanda tangan Slack, `X-Hub-Signature-256` dari Meta, tanda tangan permintaan Feishu, token bertanda tangan Microsoft di Teams, tanda tangan Ed25519 Discord, `Linear-Signature`, dan `X-Hub-Signature` dari Jira. Permintaan yang gagal diperiksa akan ditolak. Feishu harus punya kunci enkripsi; Casama mendekripsi pesannya.

::: tip
Tidak yakin seperti apa ID pengirim? Hubungkan dengan **Pengirim yang diizinkan** kosong, lalu minta mereka mengirim pesan ke bot. Pesan itu muncul di **Aktivitas** sebagai diabaikan, beserta ID mereka. Ketuk **Izinkan** pada pesan itu untuk menambahkan mereka ke **Pengirim yang diizinkan**.
:::

## Pengirim yang diizinkan

Pencocokan bersifat persis dan tidak membedakan huruf besar-kecil. `*@example.com` cocok dengan alamat email apa pun di domain itu.

| Aplikasi       | Gunakan                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | ID pengguna Telegram berupa angka milik orang itu                                  |
| Email     | Alamat email mereka, atau `*@example.com`                                |
| SMS       | Nomor telepon mereka dalam format internasional, seperti `+13125550123`     |
| Slack     | ID pengguna Slack mereka                                                    |
| WhatsApp  | Nomor WhatsApp mereka seperti yang dikirim Meta: hanya angka, tanpa `+`            |
| Messenger | ID pengirim berbasis halaman milik mereka                                            |
| Feishu    | Open ID mereka                                                          |
| iMessage  | Nomor telepon atau alamat email yang mereka pakai untuk mengirim pesan                    |
| Microsoft Teams | Object ID Microsoft Entra milik mereka                                  |
| Discord   | ID pengguna Discord mereka                                                  |
| Linear    | ID pengguna Linear mereka                                                   |
| Jira      | ID akun Atlassian mereka                                             |

Untuk mengubah daftar nanti, ketuk aplikasi chat di layar **Aplikasi chat**, edit **Pengirim yang diizinkan**, lalu ketuk **Simpan**.

Di aplikasi chat email milikmu sendiri, pengirim yang diizinkan dicocokkan berdasarkan baris From. Webhook Resend tidak membawa hasil pemeriksaan pengirim, jadi Casama membaca hasil yang dilaporkan API email masuknya saat mengambil isi email, dan bot menyampaikan di Aktivitas saat domain pengirim tidak bisa dikonfirmasi. [Alamat yang di-hosting](/guide/bot-email) milik bot menolak email yang tidak terkonfirmasi, bukan sekadar menandainya.

## Utas dan balasan

| Aplikasi       | Satu percakapan per                                         | Cara balasan dikirim kembali                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, atau setiap topik di grup yang memakai topik                   | Pesan di chat yang sama, di topik yang sama |
| Email     | Pengirim ditambah subjek (`Re:` dan `Fwd:` diabaikan)           | Email balasan dengan `Re:` dan header utas |
| SMS       | Nomor telepon                                                 | Pesan teks                                |
| Slack     | Utas Slack                                                 | Balasan di utas itu                        |
| WhatsApp  | Nomor telepon                                                 | Pesan WhatsApp                            |
| Messenger | Pengirim                                                       | Pesan Messenger                           |
| Feishu    | Obrolan                                                         | Pesan di chat yang sama                    |
| iMessage  | Handle pengirim                                                       | iMessage dari Mac-mu                     |
| Microsoft Teams | Chat Teams atau percakapan saluran                     | Balasan di percakapan yang sama              |
| Discord   | Saluran                                                      | Balasan untuk perintah `/ask`, atau pesan saluran setelah 15 menit |
| Linear    | Per issue                                                        | Komentar di issue itu                        |
| Jira      | Per issue                                                        | Komentar di issue itu                        |

Balasan dikirim dalam format masing-masing aplikasi, jadi huruf tebal, tautan, daftar, dan kode tampil dengan benar, bukan `**` dan `#` mentah: Telegram dan email mendapat teks kaya, Slack dan WhatsApp mendapat tanda formatnya sendiri, Jira mendapat format dokumennya, dan SMS, iMessage, Messenger, serta Feishu mendapat teks biasa yang rapi dengan tautan ditulis sebagai "teks (url)". Discord, Teams, dan Linear menampilkan Markdown apa adanya. Tabel menjadi teks yang disejajarkan di aplikasi yang tidak punya tabel.

Selama bot bekerja, Telegram dan Messenger menampilkan bahwa bot sedang mengetik. Di Telegram, reaksi 👀 di pesanmu menunjukkan pesan sudah sampai (Slack mendapat hal yang sama dengan reaksi mata).

Balasan panjang dikirim dalam beberapa bagian, dipotong di paragraf, baris, kalimat, atau kata, jadi tidak ada yang terpotong. Setiap bagian sesuai batas aplikasinya: 1.600 karakter di SMS, 2.000 di Messenger dan Discord, 4.096 di Telegram dan WhatsApp, 10.000 di Feishu, 25.000 di Teams, 39.000 di Slack, 30.000 di Jira, dan 50.000 di Linear.

## File, foto, dan pesan suara

File berfungsi dua arah, seperti di aplikasi Casama.

- **Dari bot:** gambar, video, audio, dan file yang dibawa balasan masuk ke chat setelah teks, sebagai foto, video, dan dokumen kalau aplikasinya mendukung. Itu mencakup media yang dibuat bot dan file dari komputernya yang ditautkan balasan. Dengan satu file dan balasan singkat, teksnya dikirim sebagai keterangan file. Satu balasan mengirim hingga 10 file.
- **Saat aplikasi tidak bisa menerima file** (terlalu besar, jenis yang ditolak, atau lebih dari 10), bot mengirim tautan ke file itu, beserta nama dan ukurannya. SMS mengirim gambar hingga 5 MB lewat MMS dan sisanya sebagai tautan. Teams menampilkan gambar hingga 1 MB di chat dan mengirim file lain sebagai tautan.
- **Ke bot:** foto, file, dan pesan suara yang dikirim orang disimpan seperti lampiran di aplikasi, jadi bot bisa melihat gambar atau membaca PDF. Setiap file bisa sampai 25 MB (batas Telegram sendiri untuk bot adalah 20 MB), hingga 10 per pesan, dan dihitung dalam jatah lampiran harian (300 file dan 1 GB) milik orang yang menghubungkan aplikasi chat. File yang tidak bisa masuk tetap sampai ke bot sebagai catatan yang menyebutkan file mana dan alasannya. Stiker, lokasi, dan kontak belum diteruskan.
- **Pesan suara** juga diubah menjadi teks saat ruang kerja bisa mentranskripsi, jadi bot menjawab apa yang diucapkan.
- **Di Discord**, beri slash command opsi lampiran opsional untuk mengirim file ke bot.

Bot diberi tahu sedang berada di aplikasi chat mana, dan bahwa filenya dikirim ke sana.

**Tentang tautan:** tautan file berfungsi untuk siapa saja yang memilikinya, tanpa masuk, selama 7 hari. Tautan itu hanya dikirim ke chat tempat tautan dibuat. Menghapus file di Casama membuat tautannya berhenti berfungsi.

Kalau balasan tidak bisa dikirim, error-nya muncul pada aplikasi chat di daftar dan di **Aktivitas**-nya.

## Reaksi

Reaksi berfungsi dua arah di Telegram, Slack, dan WhatsApp:

- **Masuk:** saat seseorang di daftar yang diizinkan memberi reaksi pada pesan di aplikasi chat, reaksi itu muncul di pesan yang sama di chat Casama, dengan nama mereka di aplikasi chat. Bot melihatnya saat berikutnya bekerja di chat itu. Membatalkan reaksi di sana juga membatalkannya di Casama. Reaksi pada pesan yang dikirim sebelum fitur ini ada tidak dicocokkan.
- **Keluar:** saat bot memberi reaksi pada pesan, reaksi itu ditambahkan ke pesan yang sama di aplikasi chat. Telegram hanya mengizinkan set emoji reaksinya sendiri: 😂 dikirim sebagai 🤣 dan 😮 sebagai 😱, dan emoji yang tidak punya padanan dekat tidak dikirim ke sana (tetap tampil di Casama).

Catatan untuk setiap aplikasi:

- **Telegram:** di grup, reaksi hanya sampai ke bot saat bot menjadi admin. Aplikasi chat yang terhubung sebelum fitur reaksi ada akan dialihkan saat pesan berikutnya masuk.
- **Slack:** aplikasi Slack milikmu sendiri butuh scope `reactions:read` serta event bot `reaction_added` dan `reaction_removed`. Aplikasi Slack Casama memintanya; ruang kerja yang sudah memasangnya sebelumnya perlu memasangnya lagi.
- **WhatsApp:** reaksi masuk sebagai pesan reaksi WhatsApp; tidak ada yang perlu disiapkan.

Discord, Messenger, Teams, Feishu, iMessage, email, SMS, Linear, dan Jira tidak meneruskan reaksi.

## Bot yang mengirim lebih dulu

Bot bisa memulai pesan baru lewat salah satu aplikasi chatnya, misalnya untuk memberitahumu bahwa pekerjaan panjang sudah selesai. Bot hanya bisa mengirim pesan ke orang di daftar yang diizinkan aplikasi chat itu, dan mengirim adalah tindakan berisiko tinggi, jadi di otonomi default bot akan bertanya dulu padamu. Lihat [Otonomi dan persetujuan](/guide/autonomy).

## Rutinitas untuk pesan

Rutinitas bisa dimulai saat pesan yang cocok masuk. Saring berdasarkan aplikasi chat, pengirim (`*@example.com` bisa dipakai), subjek, atau teks pesan. Tanpa saringan pengirim, rutinitas hanya mendengar orang di daftar yang diizinkan aplikasi chat. Dengan saringan itu, rutinitas juga mendengar pengirim tersebut meski tidak ada di daftar: misalnya, rutinitas bisa mengarsipkan setiap faktur yang dikirim vendor lewat email, walaupun vendor itu tidak bisa chat dengan bot. Pesan yang memulai rutinitas tidak sekaligus dijawab. Di lembar rutinitas, pilih **Pesan**. Lihat [Rutinitas](/guide/routines).

## Persetujuan di chat

Saat eksekusi yang dimulai dari Telegram, Slack, atau Discord butuh persetujuanmu, permintaannya juga diposting di chat dengan tombol **Setujui** dan **Tolak**. Hanya orang di daftar yang diizinkan aplikasi chat yang bisa menekannya; keputusannya dianggap dibuat oleh orang yang menghubungkan aplikasi chat, dan tombolnya diganti dengan siapa yang menyetujui atau menolak. Notifikasi biasa dan kartu di aplikasi tetap berfungsi. Di Telegram, tidak ada yang perlu disiapkan: Casama sendiri yang meminta penekanan tombol dari Telegram. Di Discord, penekanan tombol dikirim ke Interactions Endpoint URL yang sama dengan perintah.

## Slack

Di Slack, orang bisa mengirim pesan langsung ke bot atau @mention bot di saluran. Mention dihapus sebelum bot membaca pesannya. Reaksi mata pada pesan menunjukkan pesan sudah sampai.

Saat eksekusi yang dimulai dari utas Slack butuh persetujuanmu, permintaannya juga diposting di utas itu dengan tombol **Setujui** dan **Tolak**. Hanya orang di daftar yang diizinkan aplikasi chat yang bisa menekannya; keputusannya dianggap dibuat oleh orang yang menghubungkan aplikasi chat, lalu pesannya menyebutkan siapa yang menyetujui atau menolak. Notifikasi biasa dan kartu di aplikasi tetap berfungsi. Kalau kamu memutuskan di aplikasi Casama (atau waktu permintaannya habis), utas mendapat baris yang menyebutkannya, seperti "Approved in Casama by Oliver." Langkah berisiko tinggi tidak pernah punya tombol di aplikasi chat: keputusannya dibuat di Casama.

Aplikasi chat tidak bisa menampilkan kartu yang digambar bot di aplikasi Casama. Saat balasan bot berisi kartu di sana, aplikasi chat mendapat kata-katanya: pertanyaan, opsi berhuruf, dan apa yang perlu dibalas.

Untuk memakai tombol dengan aplikasi Slack milikmu sendiri, nyalakan **Interactivity** di pengaturan aplikasi Slack dan atur URL permintaannya ke **Alamat webhook** diikuti `/interact`. Beri token bot scope `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read`, dan `reactions:write`, lalu berlangganan ke event bot `app_mention`, `message.im`, `reaction_added`, dan `reaction_removed`.

### Pasang aplikasi Slack Casama

Server bisa menjalankan aplikasi Slack sendiri, jadi orang bisa menghubungkan Slack dengan satu klik alih-alih menempelkan token bot. Siapa pun yang menjalankan server mendaftarkan aplikasi Slack dan mengatur `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, dan `SLACK_SIGNING_SECRET`. Alamat aplikasi Slack, di alamat API publik server, adalah:

| Pengaturan Slack              | Alamat                |
| -------------------------- | ---------------------- |
| URL redirect OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| URL permintaan Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` mengembalikan alamat masuk Slack. Setelah kamu menyetujuinya di Slack, aplikasi chat dibuat untuk bot itu, dengan kamu di daftar yang diizinkan. Setiap ruang kerja Slack berbicara dengan satu bot Casama melalui aplikasi server; memasang lagi untuk bot lain milikmu akan memindahkannya. Kalau ruang kerja itu sudah berbicara dengan bot milik orang lain (akun lain, atau milik rekan tim), pemasangan ditolak dan tidak ada yang berubah: mereka harus menghapus Slack dari aplikasi chat bot mereka dulu. Tanpa pengaturan itu, permintaannya menjawab bahwa server tidak punya aplikasi Slack, dan kamu menghubungkan aplikasi Slack milikmu sendiri dengan token bot seperti di atas. Di aplikasi, opsinya adalah **Tambahkan ke Slack** di bagian atas **Aplikasi chat** bot. Manifest aplikasi Slack yang siap pakai ada di `infra/slack/` di repositori.

Awalnya hanya kamu yang boleh berbicara dengan bot. Tambahkan ID pengguna Slack rekan timmu ke daftar yang diizinkan, atau buka aplikasi chat dan nyalakan **Siapa pun di ruang kerja Slack ini**: lalu semua orang di ruang kerja Slack itu bisa berbicara dengan bot, tapi tidak dengan tamu dari ruang kerja lain di saluran bersama (Slack Connect). Tombol persetujuan tetap hanya berfungsi untuk orang di daftar yang diizinkan.

## Microsoft Teams

Orang mengirim pesan ke bot di chat dan saluran Teams. Di saluran, @mention bot; mention dihapus sebelum bot membaca pesannya.

1. Di Azure, buat bot Azure dan client secret untuknya.
2. Di Casama, hubungkan **Microsoft Teams** dengan **ID aplikasi** bot dan client secret sebagai **Rahasia aplikasi**.
3. Tempelkan **Alamat webhook** sebagai endpoint pesan bot Azure, dan tambahkan saluran Teams ke bot Azure.

## Discord

### Bot Discord Casama

Di Casama Cloud, kamu tidak perlu aplikasi Discord sendiri. Casama menjalankan satu untuk semua orang.

1. Buka **Pengaturan** → **Aplikasi chat** → **Hubungkan Discord**, atau **Aplikasi chat** milik bot → **Gunakan bot Discord Casama**.
2. Halaman masuk Discord terbuka di browsermu. Izinkan Casama. Ini menambahkan perintah Casama ke akun Discord-mu; ini tidak menambahkan bot ke server mana pun.
3. Bot Casama mengirimimu pesan langsung. Balas di sana seperti kamu membalas orang.

Atau mulai dari Discord: tambahkan Casama ke akun Discord-mu dengan [tautan instalasinya](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (atau **Add App** di profil bot Casama), lalu kirim ke bot email akun Casama-mu, dalam pesan langsung atau sebagai pertanyaan `/ask`. Casama mengirim tautan ke alamat itu; buka tautannya dan ketuk **Hubungkan** dalam 15 menit. Bot memberi jawaban yang sama, baik alamat itu punya akun maupun tidak.

#### Baru di Casama?

Kamu bisa mendaftar dari Discord tanpa aplikasinya. Kirim alamat emailmu ke bot Casama dengan cara yang sama. Tautan yang dikirim Casama lewat email menyiapkan akunmu: ketuk **Set up my account** dan Casama membuat akunmu, ruang kerja pertama, dan bot pertama bernama Casama, lalu menghubungkan akun Discord ini kepadamu. Selama daftar tunggu Casama Cloud aktif, tautan tanpa undangan menambahkan alamatmu ke [daftar tunggu](https://casama.ai/waitlist); Casama mengirimimu email saat kamu sudah masuk, lalu kamu mengirim emailmu ke bot lagi. Bot mengirim paling banyak 3 email per jam ke satu akun Discord dan 3 per hari ke satu alamat, dan tidak ada ke alamat sekali pakai.

Pesanmu masuk ke chat **Umum**, chat yang sama seperti di aplikasi. Kamu juga bisa memakai **/ask** di mana saja di Discord (server, DM lain): hanya kamu yang melihat jawabannya kecuali kamu menyalakan opsi **Bagikan**-nya. Awali pesan dengan **@Name** untuk mengirimnya sekali ke bot lain. **/bots** memilih bot mana yang kamu ajak bicara, **/stop** menghentikan apa yang sedang dikerjakannya, **/help** menampilkan daftar perintah, dan **/disconnect** memutuskan Discord. Saat bot butuh OK darimu, tombol **Setujui** dan **Tolak** muncul di DM. Eksekusi yang dimulai dari Discord selalu bertanya, bahkan saat ruang kerja menyalakan Akses penuh.

Satu akun Discord menjadi milik satu akun Casama; menghubungkannya lagi dari akun lain akan memindahkannya. Kalau Discord tidak mengizinkan bot mengirim pesan duluan kepadamu (kadang butuh server bersama), `/ask` tetap berfungsi, dan menambahkan Casama ke akunmu dengan tautan instalasi membuat bot bisa menjangkaumu.

Untuk menawarkan hal yang sama di servermu sendiri, daftarkan aplikasi Discord (langkahnya ada di `infra/discord/` di repositori) dan atur `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, dan `DISCORD_BOT_TOKEN` di API dan worker. Worker menjaga satu koneksi Gateway tetap terbuka untuk pesan langsung; dengan beberapa worker, hanya satu yang memegangnya.

### Aplikasi Discord milikmu sendiri

Discord hanya mengirim pesan biasa ke bot yang menjaga koneksi langsung tetap terbuka, dan server webhook tidak melakukannya. Jadi orang berbicara dengan bot milikmu sendiri lewat slash command, seperti `/ask`, dengan satu opsi teks untuk pertanyaannya.

1. Di Discord Developer Portal, salin **Application ID** dan **Kunci publik** aplikasi, serta token bot.
2. Di Casama, hubungkan **Discord** dengan data itu sebagai **ID aplikasi**, **Kunci publik**, dan **Token bot**.
3. Tempelkan **Alamat webhook** sebagai **Interactions Endpoint URL** aplikasi.
4. Daftarkan slash command untuk aplikasi itu dengan satu opsi string.

Discord menampilkan "thinking…" selama bot bekerja. Balasan menjawab perintah itu kalau sudah siap dalam 15 menit, dan kalau tidak, tiba sebagai pesan di saluran.

## Beri bot issue Linear atau Jira

Hubungkan Linear atau Jira sebagai aplikasi chat, dan kamu bisa menyerahkan issue ke bot seperti ke rekan tim.

- **Tugaskan issue** ke pengguna pelacak yang mewakili bot, atau buat issue yang langsung ditugaskan. Bot mulai bekerja dengan judul dan deskripsi issue.
- **Beri komentar** pada issue yang dipegang bot untuk melanjutkan percakapan. Setiap issue adalah satu percakapan Casama, jadi bot tetap memegang konteksnya.
- **Balasan bot** diposting sebagai komentar di issue. Perubahan yang dibuat bot sendiri diabaikan, jadi bot tidak menjawab komentarnya sendiri.

Orang yang menugaskan issue atau berkomentar harus ada di daftar **Pengirim yang diizinkan**, berdasarkan ID pengguna Linear atau ID akun Atlassian mereka.

### Linear

1. Buat pengguna Linear untuk bot dan salin ID penggunanya. Buat **Kunci API** pribadi untuk pengguna itu; bot berkomentar dengan kunci itu.
2. Di pengaturan Linear, tambahkan webhook untuk **Issues** dan **Komentar** yang mengarah ke **Alamat webhook**, lalu salin signing secret-nya.
3. Di Casama, hubungkan **Linear** dengan **ID pengguna bot di pelacak**, **Kunci API**, dan **Rahasia penanda tangan**.

### Jira Cloud

1. Buat akun Atlassian untuk bot dan token API untuknya.
2. Di Casama, hubungkan **Jira** dengan **Alamat situs (https://…)**-mu, **Email akun** milik akun bot, ID akunnya sebagai **ID pengguna bot di pelacak**, token API sebagai **Kunci API**, dan **Rahasia penanda tangan** yang kamu buat sendiri.
3. Di pengaturan sistem Jira, tambahkan webhook ke **Alamat webhook** dengan rahasia itu, untuk issue dibuat, issue diperbarui, dan komentar dibuat.

Bot tidak memindahkan status issue selama bekerja; bot menyampaikan perkembangannya di komentar.

Agar bot memakai Linear atau Jira sebagai alat (mencari issue, membuat issue baru), hubungkan aplikasinya dari [Aplikasi dan koneksi](/guide/connections).

## iMessage

iMessage tidak punya API bot, jadi Mac-mu sendiri yang mengerjakannya lewat aplikasi desktop.

1. Di Mac-mu, buka aplikasi desktop dan nyalakan **Pakai komputer ini untuk bot**.
2. Di bagian **Yang boleh dilakukan bot**, izinkan **Pesan (iMessage)**.
3. Berikan Akses Disk Penuh ke aplikasi desktop di Pengaturan Sistem macOS, agar aplikasi bisa membaca Pesan.
4. Di **Aplikasi chat** bot, hubungkan **iMessage** dan pilih **Mac**-mu.

Mac-mu membaca pesan baru dan mengirim balasan lewat Pesan. Casama memeriksa pesan baru setiap menit. Pemeriksaan pertama hanya menentukan titik awal, jadi pesan lama tidak pernah dijawab. Hanya pesan satu lawan satu yang dibaca; chat grup dibiarkan. Hanya pemilik Mac yang bisa menghubungkannya, dan hanya bot yang diizinkan di Mac itu yang bisa memakainya. Foto dan file berfungsi dua arah begitu Mac punya aplikasi desktop terbaru; sampai saat itu, file bot tiba sebagai tautan. Lihat [Komputermu sendiri](/guide/companion).

## Kelola aplikasi chat

Di layar **Aplikasi chat**:

- Pakai tombol di sebelah aplikasi chat untuk mematikan dan menyalakannya.
- Ketuk aplikasi chat untuk melihat **Alamat webhook**-nya, mengedit **Pengirim yang diizinkan**, dan membaca **Aktivitas**-nya: dijawab, dikirim, memulai rutinitas, diabaikan, atau gagal. Ketuk **Izinkan** pada pesan yang diabaikan untuk mengizinkan pengirim itu.
- Ketuk **Putuskan** untuk menghapusnya. Kredensial yang tersimpan akan dihapus.

## Batasan

- Feishu tidak punya instalasi sekali klik. Slack hanya punya di server yang menjalankan aplikasi Slack sendiri, dan untuk saat ini hanya lewat API.
- Tombol persetujuan hanya ada di Telegram dan Slack. Di tempat lain, persetujuan masuk ke aplikasi seperti biasa.
- Di Discord, bot hanya mendengar slash command-nya, bukan pesan biasa.
- Chat grup di WhatsApp dan iMessage belum didukung.
- iMessage butuh Mac-mu menyala, dengan aplikasi desktop berjalan.
- Adapter-nya mengikuti dokumentasi publik setiap penyedia dan sudah diuji dengan tiruan, belum dengan setiap penyedia secara langsung. Teams dan Discord baru diuji dengan permintaan uji yang ditandatangani.
- Kalau servermu berada di belakang proxy, atur `PUBLIC_API_URL` agar tanda tangan dan alamat webhook memakai alamat publikmu. Lihat [Konfigurasi](/self-hosting/configuration).

## Terkait

- [Alamat email bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Rutinitas](/guide/routines)
- [Komputermu sendiri](/guide/companion)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Suara dan panggilan](/guide/voice)
