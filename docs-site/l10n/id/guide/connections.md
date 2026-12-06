# Aplikasi dan koneksi

Koneksi memberi botmu alat di luar komputernya sendiri: aplikasi timmu, server MCP atau sumber OpenAPI apa pun, info masuk dari pengelola kata sandi, dan kunci yang dipakai bot untukmu. Setiap koneksi disimpan terenkripsi, dan setiap bot hanya mendapat koneksi yang kamu berikan.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Hubungkan aplikasi

Casama hadir dengan katalog aplikasi yang menjalankan server MCP ter-hosting milik mereka sendiri, jadi kamu menghubungkannya langsung tanpa perantara. Pemilik dan admin menghubungkan aplikasi untuk ruang kerja.

1. Buka **Pengaturan** → **Integrasi**. Layarnya bernama **Aplikasi**. Di ponsel, tombol bulat di samping tab juga membukanya.
2. Pilih tab **Jelajahi**, lalu cari atau saring berdasarkan kategori.
3. Ketuk sebuah aplikasi. Lembar hubungkan menunjukkan apa yang bisa dilakukan bot dengan aplikasi itu.
4. Hubungkan dengan salah satu cara ini, tergantung aplikasinya:
   - **Lanjutkan dengan** aplikasi itu: masuk sekali klik. Halaman masuk vendor terbuka: di iPhone dan Android di lembar masuk sistem, yang tertutup sendiri saat kamu selesai; di komputer dan web di browsermu. Setujui akses di sana dan lembarnya diperbarui sendiri.
   - **Kunci API**: ikuti langkah-langkah di lembar, yang menautkan ke halaman kunci vendor. Casama menguji kunci itu saat kamu menyimpannya.
   - Tanpa masuk: beberapa aplikasi langsung berfungsi begitu kamu menambahkannya.
5. Di bagian **Bot mana yang bisa memakainya?**, pilih botnya, lalu ketuk **Selesai**.

Koneksi itu sekarang muncul di tab **Terhubung**. Kamu juga bisa memberikan koneksi ke bot nanti dari pengaturan bot: **Profil bot** → **Integrasi untuk bot ini**. Alatnya muncul saat bot berjalan berikutnya.

### Hubungkan dari chat

Kamu tidak perlu membuka Pengaturan. Minta ke bot di chat mana pun ("hubungkan Google saya", "bisakah kamu membaca kotak masuk saya?") dan, kalau aplikasinya belum terhubung, bot menampilkan kartu dengan tombol **Hubungkan** untuk setiap aplikasi yang dibutuhkannya, hingga empat, dan **Aplikasi lainnya**, yang membuka katalog lengkap. Ketuk tombol untuk masuk seperti di atas. Bot tidak pernah masuk untukmu, dan tidak perlu ada admin yang mengaktifkan aplikasi lebih dulu.

- Minta "Google" dan bot biasanya menawarkan Google Calendar dan Gmail.
- Aplikasi yang sudah dimiliki ruang kerja tidak mendapat tombol. Bot langsung memakainya, atau menambahkannya ke dirinya sendiri.
- Kartu itu juga bisa menawarkan aplikasi dari galeri.

### Aplikasi yang tidak ada di katalog

Bot juga bisa menawarkan aplikasi yang tidak tersedia bawaan di Casama, kalau aplikasi itu punya server MCP. Bot mencari server itu di registri MCP publik, atau memakai alamat yang kamu berikan, lalu menampilkan kartu yang sama dengan tombol **Hubungkan**.

1. Ketuk **Hubungkan**. Lembarnya menampilkan alamat server dan menyebutkan bahwa Casama belum memeriksanya.
2. Masuk, tempelkan kunci, atau langsung hubungkan. Casama menanyakan ke server cara mana yang dibutuhkannya, jadi kamu tidak perlu tahu. Server yang masuk lewat browser juga menerima kunci: ketuk **Pakai kunci saja**.
3. Matikan alat yang tidak ingin kamu izinkan dipakai bot itu, lalu ketuk **Selesai**.

Koneksi itu milik ruang kerja dan muncul di **Pengaturan** → **Integrasi** sebagai **Ditambahkan di chat oleh** bot itu. Awalnya hanya bot itu yang mendapatkannya.

- Hanya hubungkan server yang kamu percaya. Siapa pun bisa menjalankan server dan mencantumkannya di registri publik.
- Alatnya selalu dihitung setidaknya berisiko sedang, apa pun yang dikatakan server tentangnya, jadi pengaturan persetujuanmu berlaku.
- Saat alamatnya berisi kuncinya sendiri, bot tidak menampilkan alamat itu di kartu dan kamu mengetiknya di lembar. Alamat itu disimpan terenkripsi dan tidak pernah muncul di chat.
- Server yang berjalan di komputermu sendiri membuka formulir tambah di komputer itu, sudah terisi. Lihat [Komputermu sendiri](/guide/companion).
- Hanya pemilik dan admin yang bisa menghubungkan server, sama seperti aplikasi.

### Sebut aplikasi dengan `@`

Ketik `@` di chat mana pun untuk mengarahkan bot langsung ke aplikasi terhubung — misalnya, *"Periksa `@Gmail` untuk faktur dari `@Stripe`."* Casama memuat alat aplikasi itu di giliran pertama agar bot tidak menghabiskan satu langkah untuk mencarinya.

- **Chat langsung:** `@` saja selalu membuka daftar. Daftar itu menampilkan aplikasi yang terpasang di bot ini (termasuk aplikasi individual yang terhubung lewat Composio atau Pipedream), lalu aplikasi populer yang bisa kamu hubungkan, jadi bot tanpa aplikasi pun tetap punya sesuatu untuk dipilih. Pemilik dan admin ruang kerja juga melihat **Tambahkan ke bot ini** untuk aplikasi yang sudah terhubung di tempat lain di ruang kerja, dan setelah dua huruf diketik, **Hubungkan** menawarkan aplikasi katalog yang belum kamu hubungkan.
- **Mulai chat grup dari chat langsung:** daftar yang sama menampilkan bot-botmu yang lain di bagian **Mulai chat grup**. Pilih salah satu dan Casama membuka chat grup kedua bot itu (chat yang sudah ada kalau kamu sudah punya), dengan drafmu ikut terbawa dan nama bot di dalamnya. Lihat [Chat grup](/guide/group-chats).
- **Chat grup:** Menu `@` yang sama menampilkan **Bot** lebih dulu, lalu **Aplikasi** dari bot-bot di grup itu. Kalau bot dan aplikasi punya nama yang sama, kedua baris diberi badge **Bot** atau **Aplikasi** agar kamu bisa memilih yang kamu maksud.
- **Di kolom tulis:** mention yang akan dihitung (bot di grup, atau aplikasi yang dimiliki bot) tampil tebal dan disorot saat kamu mengetiknya. `@word` yang tidak cocok dengan apa pun tetap teks biasa.
- **Aplikasi chat:** Mengetik `@Gmail` atau `@Linear` dari Telegram, Slack, Teams, atau iMessage juga berfungsi kalau namanya cocok dengan salah satu aplikasi terhubung milik bot.
- Hingga tiga aplikasi bisa disebut per pesan. Ketuk pil `@App` mana pun di pesan terkirim untuk membuka halaman koneksinya.

### Dua akun dari satu aplikasi

Untuk menghubungkan akun kedua dari aplikasi yang sama, seperti Gmail kantor dan pribadi, ketuk aplikasi itu lagi di tab **Jelajahi** dan hubungkan akun lainnya. Koneksi kedua dinamai seperti yang pertama dengan nomor, seperti `gmail_2`, dan punya alatnya sendiri (`mcp.gmail_2.…`), jadi kamu bisa memberikan setiap akun ke bot yang berbeda.

Ini berlaku untuk aplikasi yang terhubung dengan proses masuknya sendiri atau kunci API. Aplikasi yang terhubung dengan **Masuk lewat Composio** berbagi satu koneksi Composio per ruang kerja, jadi masing-masing hanya memegang satu akun.

### Katalog

Setiap ubin aplikasi menunjukkan cara menghubungkannya: **Satu klik**, **Kunci API**, **Tanpa masuk**, atau **Perlu disiapkan**.

Baris **Populer** diawali dengan aplikasi sehari-hari: Gmail, Google Calendar, Google Drive, Google Docs, Google Sheets, Notion, Slack, dan Zapier (aplikasi Google hanya kalau server ini bisa terhubung ke Google). Lalu kategori-kategorinya, dengan urutan ini:

| Kategori        | Aplikasi                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Calendar, Drive, Docs, Sheets, Slides, dan Contacts                          |
| Produktivitas    | Notion, Slack, Asana, monday.com, Box, Jira & Confluence, Zoho, Zoho Mail, dan Zoho MCP    |
| Data & pencarian   | Exa, Airtable, dan TrustMRR                                                                |
| Otomasi      | Zapier, Composio, dan Pipedream                                                            |
| Desain          | Figma dan Webflow                                                                         |
| Penjualan & dukungan | HubSpot, Intercom, Zoho CRM, dan Zoho Desk                                                 |
| Pembayaran        | Stripe, RevenueCat, Superwall, Adapty, dan Zoho Books                                      |
| Developer       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog, dan Hugging Face |

Cloudflare Docs berfungsi tanpa masuk. Hugging Face, Context7, Exa, dan TrustMRR berfungsi tanpa masuk dan juga menerima kunci API opsional.

### Zoho

**Zoho** menghubungkan Zoho Mail, CRM, Desk, dan Books dengan satu kali masuk: kamu masuk ke Zoho, menyetujui, dan Casama menemukan mana dari keempatnya yang dimiliki akunmu. Bot hanya mendapat alat untuk aplikasi itu: mencari, membaca, mengirim, dan mengarsipkan email; mencari, membuat, dan memperbarui data dan catatan CRM; melihat daftar, memperbarui, dan menjawab tiket Desk; melihat daftar faktur, tagihan, dan pelanggan di Books, membuat pelanggan dan draf faktur, serta mengirim faktur. Mengirim email, membalas pelanggan, dan mengirim faktur selalu bertanya padamu dulu. Kalau akunmu tidak punya sebagian aplikasi itu, Zoho memintamu mencentang "I understand I cannot grant all permissions" sebelum kamu menyetujui; itu memang wajar. Pusat data Zoho mana pun berfungsi (AS, UE, India, Australia, Jepang, Inggris, Kanada, Arab Saudi, UEA, Singapura); Tiongkok belum. Batas API harian Zoho sendiri berlaku (Zoho Books: 1.000 panggilan per hari di paket gratisnya). Untuk memutus akses, hapus koneksi di Casama, atau cabut Casama di **Connected Apps** di akun Zoho-mu.

Di server tanpa klien Zoho sendiri, keempat aplikasi yang sama muncul sebagai **Zoho Mail, Zoho CRM, Zoho Desk, dan Zoho Books**, satu per satu, melalui proses masuk Composio (di server yang admin-nya sudah menambahkan kunci Composio).

Untuk memberi server host mandiri aplikasi Zoho dengan satu kali masuk, buat klien **Server-based Applications** di [api-console.zoho.com](https://api-console.zoho.com) dengan `<your API address>/oauth/callback` sebagai redirect URI-nya. Di **Pengaturan**, nyalakan *Use the same OAuth credentials for all data centers* dan setiap pusat data. Lalu atur `ZOHO_OAUTH_CLIENT_ID` dan `ZOHO_OAUTH_CLIENT_SECRET`.

Untuk aplikasi Zoho lainnya, atau di server tanpa Composio, **Zoho MCP** terhubung melalui server Zoho MCP milikmu sendiri, yang gratis dengan akun Zoho. Buka [mcp.zoho.com](https://mcp.zoho.com), buat server, dan tambahkan alat yang boleh dipakai bot dari Zoho Mail, CRM, Desk, Projects, Books, dan aplikasi Zoho lainnya. Lalu salin URL MCP dari halaman **Hubungkan** server itu dan tempelkan ke Casama. URL itu berisi kuncimu, jadi Casama menyimpannya sebagai rahasia dan tidak pernah menampilkannya lagi. Saat pertama kali bot memakai alat Zoho, Zoho mungkin menjawab dengan tautan untuk masuk ke aplikasi itu. Untuk mengubah alat yang dimiliki bot, edit server di mcp.zoho.com; untuk memutus akses, buat ulang kuncinya di sana.

Aplikasi lainnya berasal dari [galeri terbuka](https://gallery.casama.ai/#app), seperti Canva dan DeepWiki. Aplikasi itu ada di daftar yang sama, dengan ubin yang sama, dan aplikasi baru muncul tanpa pembaruan aplikasi.

### Tambahkan aplikasi ke katalog

Siapa pun bisa mengusulkan server MCP ter-hosting milik vendor untuk katalog semua orang:

1. Fork repo [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Tambahkan folder di bawah `apps/` dengan `item.json`, `app.json`, dan, kalau mau, `logo.svg` satu warna milik vendor. README galeri mencantumkan setiap kolomnya.
3. Jalankan `node check.mjs`, lalu buka pull request.

Casama memeriksa server itu terhadap dokumentasi vendor sendiri sebelum menggabungkannya. Setelah digabung, aplikasi itu muncul di Koneksi untuk semua orang dalam sekitar 15 menit. Hanya server yang dijalankan vendor itu sendiri yang diterima; untuk server lain, pakai [server kustom](#add-a-custom-server).

### Saat aplikasi menampilkan "Perlu disiapkan"

Beberapa vendor tidak mengizinkan aplikasi mendaftarkan dirinya sendiri untuk masuk sekali klik. Untuk vendor itu, siapa pun yang menjalankan server Casama-mu mendaftarkan klien OAuth ke vendor sekali saja. Lembar hubungkan memberitahukannya dan menampilkan alamat redirect yang perlu didaftarkan, yaitu `<your API address>/oauth/callback`.

| Aplikasi                                          | Yang dibutuhkan server                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Calendar, Drive, Docs, Sheets, Slides, dan Contacts | `GOOGLE_OAUTH_CLIENT_ID` dan `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box, dan Figma    | Entri di `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk, Books dalam satu)         | `ZOHO_OAUTH_CLIENT_ID` dan `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Sampai itu selesai, ada dua cara lain:

- **Server punya kunci Composio** (`COMPOSIO_API_KEY`, seperti di Casama Cloud): aplikasi ini menampilkan **Masuk lewat Composio**. Sekali klik, kamu masuk ke aplikasinya sendiri; Composio menangani koneksinya dengan akun server, dan bot mendapatkan alat aplikasi itu.
- **Tanpa kunci Composio:** lembar koneksi menawarkan **Composio**, **Pipedream** atau **Zapier** dengan sekali klik (masuk dengan akunmu sendiri di sana), lalu minta bot-mu memakai aplikasi itu lewat layanan tersebut.

Vendor hanya mengarahkan orang kembali ke alamat `https` atau `localhost`. Server dengan alamat jaringan privat lewat `http` (pengembangan lokal) memakai `http://localhost:<port>/oauth/callback`, jadi selesaikan proses masuk di browser pada mesin itu. Atur `OAUTH_REDIRECT_URL` untuk memakai alamat lain.

`MCP_OAUTH_CLIENTS` berupa JSON dengan kunci id aplikasi:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub juga menerima fine-grained personal access token, jadi GitHub berfungsi tanpa penyiapan ini. Lihat [Konfigurasi](/self-hosting/configuration) untuk tempat pengaturan server.

## Kelola koneksi

Ketuk koneksi di tab **Terhubung** untuk membuka halamannya. Dari sana kamu bisa:

- Melihat kondisinya (**Siap** atau **Perlu perhatian**) dan **Uji koneksi**, yang juga menyegarkan daftar alatnya.
- **Hubungkan ulang** saat info masuk kedaluwarsa atau dicabut.
- Mengubah **Bot dengan akses**.
- Mengatur tingkat persetujuan tiap alat di bagian **Alat**:

| Tingkat             | Yang terjadi                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Baca saja**     | Berjalan sendiri.                                                                    |
| **Membuat perubahan** | Dengan otonomi bawaan, berjalan sendiri, tetapi bertanya dulu setelah bot membaca sesuatu yang tidak tepercaya, karena alat ini bisa mengirim data keluar. Selalu bertanya dengan **Tanya sebelum bertindak**. |
| **Selalu tanya**   | Selalu menunggumu.                                                           |

- **Putuskan**. Bot langsung kehilangan alatnya, dan info masuk yang tersimpan dihapus.

Koneksi yang sudah masuk menyegarkan tokennya otomatis sesaat sebelum kedaluwarsa.

Di linimasa eksekusi, alat dari sebuah koneksi dinamai menurut koneksinya, seperti `mcp.github.create_issue`.

## Izin Google

Casama memakai server MCP milik Google sendiri dan meminta izin sesedikit mungkin:

| Koneksi          | Cakupan Google                                               | Yang bisa dilakukan bot                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Mencari dan membaca email, membuat draf balasan, memberi label pada utas |
| **Google Calendar** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Melihat jadwalmu, membuat dan memindahkan acara, mencari waktu luang |
| **Google Drive**    | `drive.file`                                                | Hanya file yang kamu pilih atau yang dibuat bot        |
| **Google Docs**     | `documents`                                                 | Membaca dan mengedit dokumen                            |
| **Google Sheets**   | `spreadsheets`                                              | Membaca dan memperbarui spreadsheet                       |
| **Google Slides**   | `presentations`                                             | Membaca dan mengedit presentasi                        |
| **Google Contacts** | `contacts.readonly`, `directory.readonly`                   | Mencari orang                                     |

Server Gmail milik Google tidak bisa mengirim email: bot menulis draf dan kamu mengirimnya dari Gmail. Tiap aplikasi Google adalah koneksi tersendiri dengan persetujuannya sendiri.

::: warning Developer Preview Google
Server MCP Google masih dalam Developer Preview. Panggilan alat baru berfungsi setelah proyek Google Cloud server-mu terdaftar di [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), yang memerlukan akun Google Workspace. Saat menyiapkan klien Google, nyalakan **Use this client for an AI-powered agent**, aktifkan API dan MCP API tiap produk (misalnya `gmail.googleapis.com` dan `gmailmcp.googleapis.com`), lalu tambahkan alamat pengalihanmu.
:::

Di Casama Cloud, Gmail terhubung lewat proses masuk Google milik Composio sampai server Google tersedia untuk umum.

## Composio dan Pipedream

Composio dan Pipedream masing-masing masuk ke ratusan atau ribuan aplikasi untukmu, jadi kamu tidak pernah mengurus kunci aplikasi tersebut. Cara tercepat adalah ubin **Composio** atau **Pipedream** di katalog: sekali klik, masuk dengan akunmu di sana, dan tiap aplikasi terhubung saat pertama kali dibutuhkan bot.

Kalau kamu lebih suka memakai kunci API atau proyek Pipedream Connect sendiri:

1. Buka **Pengaturan** → **Integrasi** → **Jelajahi**, lalu gulir ke **More ways to connect**.
2. Ketuk **Composio** atau **Pipedream**.
3. Ketuk **Dapatkan kunci gratis** untuk membuka situs penyedia, lalu tempel kuncimu. Pipedream memerlukan **ID proyek**, **Client ID** dan **Client secret**.
4. Ketuk **Hubungkan**.
5. Ketuk **Tambah aplikasi**, cari di direktori penyedia, lalu ketuk **Hubungkan** di samping aplikasi. Halaman masuk milik penyedia akan terbuka.

Akun yang terhubung tampil dengan statusnya: terhubung, tertunda atau error.

Untuk pekerjaan massal pada aplikasi yang terhubung lewat akun Composio server (misalnya membereskan banyak email), bot memakai alat batch bila tersedia dan berhenti untuk bertanya setelah 40 panggilan aplikasi berbayar dalam satu eksekusi, supaya perulangan tidak menumpuk biaya tanpa disadari. Pesanmu berikutnya memulai jatah baru.

## Tambahkan server kustom

Hubungkan server MCP apa pun, spesifikasi OpenAPI atau agen AI lain.

1. Buka **Pengaturan** → **Integrasi**, lalu ketuk **Server kustom**.
2. Pilih **Jenis**:

| Jenis               | Yang kamu isi                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Server MCP**     | **URL server**, dan **Authorization header** opsional                       |
| **OpenAPI**        | **URL spesifikasi OpenAPI**, **URL dasar** opsional, dan nama rahasia opsional  |
| **Agen AI (A2A)** | **Alamat agen atau URL kartu agen**, dan **Token akses** opsional          |
| Composio           | Toolkit, seperti `github, gmail`, dan kunci API                              |
| Pipedream Connect  | Project ID, client ID, client secret dan aplikasi                                  |

3. Beri **Nama**: huruf kecil, angka dan garis bawah. Alat-alatnya dinamai menurut nama ini.
4. Ketuk **Simpan**, lalu berikan ke bot dari halamannya atau dari **Integrations for this bot**.

Server MCP bisa memakai Streamable HTTP atau SSE lama. Untuk OpenAPI, nama rahasia merujuk ke rahasia dari **Pengaturan** → **Lanjutan** → **Rahasia** dan dikirim sebagai bearer token.

Bot juga bisa menambahkan server MCP untuk dirinya sendiri, lihat [Bot yang mengubah penyiapannya sendiri](/guide/bots#bots-that-change-their-own-setup).

Server MCP yang berjalan di komputermu sendiri ditambahkan dari aplikasi desktop. Lihat [Komputermu sendiri](/guide/companion). Untuk agen, lihat [Bot yang bekerja sama](/guide/bots-together).

## Rahasia

Rahasia adalah token atau kata sandi yang bisa dimasukkan bot ke dalam permintaan tanpa pernah melihatnya. Tiap rahasia hanya dikirim ke host yang kamu izinkan.

1. Buka **Pengaturan** → **Lanjutan** → **Rahasia** dan ketuk **Tambah rahasia**.
2. Pilih **Kunci atau kata sandi**.
3. Masukkan **Nama** dalam huruf kapital, seperti `GITHUB_TOKEN`, dan **Nilai**-nya.
4. Di bagian **Host yang diizinkan**, tulis ke mana rahasia boleh dikirim, dipisahkan koma, seperti `api.github.com`.
5. Ketuk **Simpan**.

Bot menulis `{{secret:GITHUB_TOKEN}}` dalam permintaan. Casama mengisi nilai aslinya hanya saat permintaan dikirim ke host yang diizinkan atau salah satu subdomainnya, dan menolak dalam kasus lain. Rahasia bisa dipakai di `http.request` (header atau body) dan diketik ke halaman web dengan `browser.fill`. Nilai yang sudah diisi dihapus dari keluaran alat, jadi tidak pernah sampai ke model atau linimasa.

Pemilik dan admin menambahkan rahasia. Admin juga bisa menyimpan rahasia di proyek Infisical milik ruang kerja: **Pengaturan** → **Pengaturan ruang kerja** → **Tempat rahasia disimpan**.

### Saat bot meminta rahasia

Kalau bot butuh kunci yang belum kamu simpan, bot bisa memintanya di chat. Kartu terlindungi muncul: "Anna butuh kunci Stripe", beserta host tujuannya dan alasan bot.

1. Tempel nilainya ke kolom tersamar. Kolom ini tidak pernah memberi saran, mengoreksi otomatis atau belajar.
2. Ketuk **Simpan**, atau **Tolak**.

Nilainya langsung masuk ke brankas, terbatas untuk bot itu dan host tersebut. Bot hanya diberi tahu bahwa rahasia sudah disimpan dan cara memakainya. Eksekusi menunggu jawaban hingga 24 jam.

Orang yang memulai eksekusi atau admin bisa menjawab. Bot hanya bisa meminta host di bawah satu domain, seperti `api.stripe.com` dan `files.stripe.com`. Kalau rahasia dengan nama itu sudah ada, hanya admin yang bisa menggantinya.

## Kode masuk

Bot bisa masuk ke situs yang memakai kode dua langkah, tanpa memegang kunci dua langkahnya.

1. Buka **Pengaturan** → **Lanjutan** → **Rahasia** → **Tambah rahasia** dan pilih **Kode masuk**.
2. Tempel kunci dua langkah situs atau tautan otpauth:// ke **Kunci penyiapan, tautan otpauth://, atau kode yang kamu lihat sekarang**. Di ponsel, ketuk **Pindai kode QR**. Namanya disarankan dari situs tersebut.
3. Tambahkan **Host yang diizinkan** lalu ketuk **Simpan**.

Bot menulis `{{totp:NAME}}` dan mendapatkan kode saat itu tepat ketika alat berjalan, hanya di host yang diizinkan. Kuncinya sendiri tidak pernah keluar dari brankas: `{{secret:NAME}}` pada kode masuk ditolak. Bot juga bisa meminta kode masuk di chat, dengan kartu yang sama.

Di layar dua langkah, bot menampilkan kartu kode, tidak pernah pengambilalihan. Tempel kunci penyiapan (supaya bot bisa membuat semua kode berikutnya) atau kode yang kamu lihat sekarang. Pesan yang hanya berisi kode 6 sampai 8 digit, yang dikirim saat kartu kode terbuka atau saat bot sedang masuk, juga menjawabnya, dan chat menampilkan titik-titik, bukan digitnya. Kode sekali pakai dihapus saat eksekusi berakhir.

Kode yang dikirim situs lewat email saat pendaftaran bekerja dengan cara yang sama: bot mencari di kotak suratnya sendiri, Gmail atau Outlook yang kamu hubungkan (satu pencarian untuk pengirim itu, sejak eksekusi dimulai) dan chat, lalu hanya mendapatkan placeholder. Casama mengetik kode itu hanya ke situs yang mengirimnya (domain yang sama, seperti `sitegpt.ai` untuk `app.sitegpt.ai`), sekali, selama eksekusi itu.

Casama mendukung kode berbasis waktu: SHA-1, SHA-256 atau SHA-512, 6 sampai 8 digit, dengan periode 10 hingga 300 detik.

## Pengelola kata sandi

Bot bisa masuk dengan login dari 1Password atau Bitwarden. Bot tidak pernah melihat kata sandi.

1. Buka **Pengaturan** → **Pengaturan ruang kerja** → **Pengelola kata sandi**.
2. Ketuk **Hubungkan pengelola kata sandi** dan pilih salah satu:
   - **1Password**: **Alamat server Connect** milikmu dan **Token Connect** dari akun layanan.
   - **Bitwarden**: **Alamat bw serve** milikmu dan **Token akses** opsional. Ini memakai Vault Management API Bitwarden untuk koleksi organisasimu.
3. Pilih **Hanya saya** atau, sebagai admin, **Untuk seluruh ruang kerja**.
4. Di bagian **Brankas yang boleh dipakai bot**, centang brankas atau koleksinya. Tidak ada yang tersedia sampai kamu melakukannya.

Casama memeriksa token sebelum menyimpannya, dan tidak pernah menampilkannya lagi.

Cara bot memakai login:

- Bot mencantumkan login menurut nama, beserta situs tiap login dan apakah login itu punya kode sekali pakai.
- Bot menulis `{{login:Name:username}}`, `{{login:Name:password}}` atau `{{login:Name:otp}}` ke dalam `browser.fill`.
- Casama mengisi nilainya hanya saat halaman berada di salah satu situs milik login itu atau subdomainnya. Di tempat lain, Casama menolak dan menyebutkan situs login tersebut.
- Nilai yang sudah diisi dihapus dari keluaran.

Pengelola kata sandi **Hanya saya** hanya berfungsi di eksekusi yang bertindak untukmu, seperti chat-mu sendiri dan rutinitasmu sendiri.

## Layanan data berbayar

Bot bisa membeli panggilan tunggal ke API data berbayar (tempat, email, SEO dan lainnya) lewat katalog Treg.

1. Buka **Pengaturan** → **Kunci model** (**Kunci layanan** di Casama Cloud) → **Tambah kunci**.
2. Pilih **Treg** sebagai **Penyedia** dan tempel kunci Treg-mu.

Bot mencari di katalog, dan tiap hasil menampilkan harganya. Membeli panggilan akan bertanya dulu dengan otonomi bawaan, dengan layanan dan harga di kartu persetujuan, seperti "for $0.0040 per call". Treg menagih akunmu sendiri secara langsung, tanpa markup Casama, dan tiap panggilan tampil di [Penggunaan](/guide/usage). Panggilan tidak bisa jauh lebih mahal dari harga yang disetujui, dan panggilan yang gagal tidak ditagih.

## Plugin

Plugin menggabungkan keahlian dan alat MCP dalam satu pemasangan dari GitHub. Buka **Profil bot** → **Plugin** untuk menambahkannya. Server plugin berjalan di komputer bot, tidak pernah di server Casama. Untuk membuatnya, lihat [Membuat plugin](/develop/plugins).

## Batasan

- Koneksi Composio dan Pipedream mengikuti dokumentasi API publik penyedianya dan belum diuji dengan akun sungguhan.
- Koneksi Treg mengikuti panduan publik Treg dan belum diuji dengan akun sungguhan. Membeli panggilan data dengan kredit Casama Cloud belum tersedia.
- Aplikasi dari galeri tidak bisa memakai proses masuk Google, klien masuk yang didaftarkan pemilik server, atau Composio. Aplikasi-aplikasi itu sudah bawaan.
- Satu ruang kerja menampung hingga 25 server yang ditambahkan dari chat. Hapus satu untuk menambah yang lain.
- Server yang ditawarkan di chat dan masuk lewat browser harus mengizinkan aplikasi baru mendaftarkan diri (kebanyakan mengizinkan). Yang tidak mengizinkan terhubung dengan kunci.
- Bitwarden Secrets Manager tidak didukung. Gunakan rahasia bernama untuk rahasia kunci-nilai.
- Di aplikasi, rahasia tersedia untuk semua bot di ruang kerja. Membatasi rahasia ke bot tertentu hanya bisa lewat API.

## Terkait

- [Otonomi dan persetujuan](/guide/autonomy)
- [Komputermu sendiri](/guide/companion)
- [Bot yang bekerja sama](/guide/bots-together)
- [Membuat plugin](/develop/plugins)
- [Privasi dan data](/guide/privacy)
