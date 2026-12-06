# Pakai servermu di ponsel (Casama Link)

Server Casama di Mac atau PC milikmu biasanya hanya menjawab di komputer itu. Casama Link memberinya alamat `https://` yang bisa dijangkau ponselmu dari mana saja, tanpa domain, tanpa pengaturan router, dan tanpa port terbuka. Kamu masuk di ponsel dengan memindai kode, dan notifikasi sampai ke aplikasi Casama dari App Store dan Google Play.

Halaman ini memandumu dari server di komputermu sampai ponselmu masuk ke server itu, lalu menjelaskan apa yang dikirim ke mana, berapa biayanya, dan cara mematikannya. Casama Link juga bisa memberi server host mandiri komputer dan kredit model Casama Cloud; bagian itu berbayar dan punya halaman sendiri: [Komputer cloud dan kredit](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Sebelum mulai

Yang kamu perlukan:

- **Server di komputer ini**, dijalankan lewat penyiapan **Jalankan di Mac ini** di aplikasi desktop atau diinstal dengan `--local`. Lihat [Instal di komputermu](/self-hosting/desktop) dan [Instal di server](/self-hosting/server).
- **Akunmu di server itu.** Akses jarak jauh menolak menyala selama belum ada yang mendaftar, karena akses jarak jauh menutup pendaftaran dan akun pertama bisa jatuh ke tangan siapa pun yang pertama kali menemukan alamatnya.
- **Akun Casama Cloud gratis** tempat kamu menjadi pemilik atau admin sebuah ruang kerja. Kamu bisa membuatnya saat menyetujui tautan: lihat [Mendaftar](/guide/getting-an-invite).
- **Port keluar 7844, TCP dan UDP.** Kontainer `connector` menghubungi Cloudflare lewat port ini. Sebagian besar jaringan rumah mengizinkannya. Sebagian jaringan kantor dan VPN tidak.
- **Casama Cloud yang memberikan alamat.** CLI dan aplikasi memakai `https://api.casama.ai`. Kalau cloud itu tidak memberikan alamat, penautan berhenti dengan “Casama Cloud ini tidak memberikan alamat.”

Server yang sudah punya domain `https://` sendiri tidak memerlukan alamat. Server itu tetap bisa [ditautkan hanya untuk notifikasi](#link-without-an-address).

## Siapkan

### 1. Nyalakan akses jarak jauh

**Di aplikasi desktop**, di komputer yang menjalankan server:

1. Buka **Pengaturan**, lalu **Casama Link** (di bawah Koneksi). Baris ini hanya tampil untuk pemilik instance server.
2. Pilih **Gunakan di ponselmu**.
3. Browsermu membuka halaman **Tautkan server** di Casama Cloud. Masuk kalau diminta, periksa bahwa halaman itu menunjukkan kode yang sama dengan aplikasi, pilih ruang kerja, lalu pilih **Tautkan**.
4. Aplikasi menjalankan **Tautkan server ini**, **Dapatkan alamat**, **Mulai ulang server**, dan **Hubungkan**. Mulai ulang butuh sekitar satu menit.
5. Setelah selesai, aplikasi menampilkan kode QR untuk ponselmu.

Tombol **Gunakan di ponselmu** hanya muncul saat aplikasi terhubung ke server yang diinstalnya sendiri. Untuk server yang kamu instal dengan cara lain, layar menampilkan perintah di bawah.

**Di terminal**, dari folder instalasi server:

```sh
casama selfhost remote on
```

Perintah ini mencetak kode dan tautan, lalu membuka tautan itu di browser. Setujui kodenya di sana (berlaku selama 15 menit). Perintah lalu mendapatkan alamat, memulai ulang stack dengan alamat itu, menunggu connector hingga tiga menit, dan mencetak alamatnya.

| Opsi            | Fungsinya                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Nama server ini di Casama Cloud. Bawaan: nama mesin.              |
| `--invites`       | Izinkan orang yang kamu undang lewat email membuat akun. Lihat [Siapa yang bisa mendaftar](#who-can-sign-up). |
| `--no-invites`    | Tutup pendaftaran lagi.                                                               |
| `--relink`        | Tautkan lagi meskipun server sudah punya kunci, misalnya setelah kunci itu dicabut.         |
| `--no-browser`    | Hanya cetak tautannya. Berguna lewat SSH.                                               |
| `--cloud <url>`   | Pakai Casama Cloud lain (bawaan `CASAMA_CLOUD_URL`, lalu `https://api.casama.ai`). |
| `-v`, `--verbose` | Tampilkan output penginstal saat server dimulai ulang.                              |

Periksa kapan saja:

```sh
casama selfhost remote status
```

Perintah ini menunjukkan apakah alamat menjawab dari luar dan, kalau tidak, di mana berhentinya: record Casama Cloud, connector, atau alamat itu sendiri.

### 2. Nyalakan verifikasi dua langkah

Alamat itu bisa dijangkau dari seluruh internet. Nyalakan verifikasi dua langkah untuk akunmu di **Pengaturan → Verifikasi dua langkah**, agar kata sandi yang berhasil ditebak saja tidak cukup. Layar Casama Link terus mengingatkanmu sampai kamu melakukannya.

### 3. Masuk di ponselmu

1. Instal Casama dari App Store atau Google Play.
2. Pindai kodenya:
   - dengan kamera ponsel, lalu buka tautannya, atau
   - di layar masuk aplikasi, pilih **Pindai kode dari komputermu**.
3. Aplikasi menanyakan **Masuk ke** alamat servermu. Pilih **Masuk**.

Kode itu berisi alamat server dan kode masuk sekali pakai. Kode hanya berlaku sekali, selama lima menit, dan menampilkan kode baru mengakhiri kode lama. Siapa pun yang memindainya akan masuk sebagai kamu, jadi jangan bagikan gambarnya. Setiap kali kode dipakai, akunmu mendapat pemberitahuan “Masuk baru”. Kalau akunmu memakai verifikasi dua langkah, ponsel tetap meminta langkah kedua.

Untuk menampilkan kode lagi:

- di aplikasi: **Pengaturan → Masuk di perangkat lain**, atau **Tampilkan kode masuk** di layar Casama Link, atau
- di terminal tempat CLI sudah masuk: `casama pair`.

Keduanya berfungsi di server Casama mana pun, termasuk Casama Cloud. Kamu juga bisa mengetik alamatnya secara manual: di layar masuk ponsel, pilih **Opsi lainnya**, lalu **Server**.

### 4. Jaga komputer tetap bangun

Ponsel hanya bisa menjangkau server selama komputer menyala, tidak tidur, dan online. Di Mac, nyalakan **Jaga Mac ini tetap bangun saat dicolokkan** di layar Casama Link. Ini menjaga Mac tetap bangun selama Casama terbuka dan pengisi daya terhubung. Di sistem lain, ubah pengaturan daya komputer itu sendiri.

## Cara kerjanya

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Menautkan.** Servermu meminta kode dari Casama Cloud. Pemilik atau admin ruang kerja menyetujuinya, dan server mengambil kunci (`kcc_…`) sekali. Kunci itu bisa memegang alamat dan mengirim notifikasi. Kunci itu tidak bisa memakai kredit ruang kerja.
2. **Alamat.** Casama Cloud membuat tunnel Cloudflare untuk servermu dan dua nama di `casama.link`: `https://<12 random characters>.casama.link` untuk aplikasi, dan nama yang sama dengan tambahan `-p` untuk [Halaman](/guide/pages) bot, yang tetap di origin-nya sendiri.
3. **Connector.** Kontainer `connector` (`cloudflared` milik Cloudflare, versinya dikunci) menjaga tunnel tetap terbuka. Kontainer ini hanya menghubungi keluar, dan tidak ada apa pun di komputermu yang dipublikasikan ke jaringan. API mengambil rahasia tunnel dari Casama Cloud dan menyerahkannya ke connector lewat volume Docker privat.
4. **Lalu lintas ponselmu** menuju edge Cloudflare lalu turun lewat tunnel ke komputermu. Lalu lintas ini tidak pernah melewati server Casama.
5. **Laporan berkala.** Setiap jam, server memberi tahu Casama Cloud bahwa server masih ada. Kalau tunnel Cloudflare dibuat ulang, server mengambil rahasia baru. Kalau connector tetap terputus selama lima menit, server meminta tunnel lagi. Kehilangan kontak dengan Casama Cloud tidak pernah mematikan alamat yang berfungsi: rahasia yang tersimpan membuat connector tetap berjalan.
6. **Aplikasi di komputer server itu sendiri** tetap memakai alamat lokal (`CASAMA_LOCAL_URL`, misalnya `http://localhost:8080`). Aplikasi itu tetap masuk dan berfungsi tanpa internet. Hanya perangkat lain yang memakai alamat publik.

### Siapa yang bisa melihat apa

| Bagian                     | Yang bisa melihat                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Chat, file, dan panggilan API-mu | Servermu, dan Cloudflare selama transit: TLS berakhir di edge Cloudflare, seperti di situs mana pun yang diproksikan Cloudflare, dan tunnel ke komputermu dienkripsi lagi. Server Casama tidak pernah membawa atau menyimpannya. |
| Kode masuk            | Hanya servermu. Kode ada di bagian tautan setelah `#`, yang tidak dikirim browser ke `casama.ai`, dan ponsel menukarkannya di servermu. Casama Cloud tidak bisa masuk ke servermu. |
| Notifikasi            | Casama Cloud meneruskannya ke Firebase dan Apple, beserta teksnya, kecuali **Notifikasi privat** menyala. Casama Cloud tidak menyimpan teks maupun token perangkat. |
| Video langsung dari jauh     | Relay meneruskan video yang tidak bisa dibacanya: WebRTC mengenkripsinya antara komputer bot dan ponselmu. |
| Catatan servermu     | Casama Cloud menyimpan ruang kerja yang ditautkan ke server, nama dan id server, alamatnya, platform dan versi yang dilaporkannya, dan kapan terakhir kali server melapor. |

Yang bisa dilakukan Casama Cloud: Casama Cloud menjalankan tunnel dan nama `casama.link` di akun Cloudflare miliknya sendiri, jadi bisa menurunkan alamat atau mengarahkannya ke tempat lain. Casama Cloud tidak bisa membaca apa yang melewati tunnel. Kalau kamu sama sekali tidak ingin ada pihak ketiga di jalurnya, berikan domainmu sendiri ke server atau pakai jaringan privat seperti VPN.

## Siapa yang bisa mendaftar

Menyalakan akses jarak jauh menetapkan `DISABLE_SIGNUP=true`, karena siapa pun yang mengetahui alamatnya bisa menjangkau layar masuk. Orang yang sudah punya akun masuk seperti biasa; aplikasi memberi tahu orang lain “Server ini tidak menerima akun baru.”

Untuk mengizinkan lebih banyak orang, nyalakan **Izinkan orang yang diundang mendaftar** di layar Casama Link (atau jalankan `casama selfhost remote on --invites`). Setelah itu, hanya alamat email dengan undangan ke ruang kerja di servermu yang masih menunggu yang bisa membuat akun. Hook pendaftaran server memeriksanya sebelum akun dibuat, dan menolak pendaftaran kalau pemeriksaan tidak bisa berjalan. Server dimulai ulang untuk mengubah pengaturan ini.

## Notifikasi

Aplikasi dari App Store dan Google Play hanya menerima notifikasi yang dikirim dengan kunci Firebase milik Casama, dan dering panggilan di iPhone dengan kunci Apple milik Casama. Jadi, server tertaut yang tidak punya kunci Firebase sendiri (`FCM_SERVICE_ACCOUNT`) menyerahkan notifikasi dan dering panggilannya ke Casama Cloud, yang meneruskannya.

**Notifikasi privat** (di layar Casama Link, hanya untuk pemilik instance) menyimpan teks di servermu. Ponsel lalu menampilkan “Aktivitas baru”, dering panggilan menampilkan “Casama” alih-alih nama bot, dan aplikasi memuat sisanya dari servermu saat kamu membukanya. Sakelar ini berlaku dalam hitungan detik, tanpa restart.

Progres bot di Layar Terkunci (Aktivitas Langsung di iPhone, atau notifikasi langsung di Android) berjalan dengan cara yang sama, jadi tetap diperbarui saat aplikasi tertutup. Dengan Notifikasi privat menyala, Casama Cloud hanya mendapat informasi apakah bot sedang bekerja, membutuhkanmu, atau sudah selesai: ponsel menampilkannya dengan kata-katanya sendiri, tanpa nama bot atau langkahnya. Server yang sama sekali tidak bisa mengirim push tetap memperbarui Layar Terkunci selama aplikasi terbuka.

Tanpa tautan, server host mandiri tetap mengisi kotak masuk dalam aplikasi; server itu hanya tidak bisa mengirim push ke aplikasi dari toko aplikasi.

## Tampilan langsung dari luar komputer

Tampilan langsung desktop bot adalah video lewat relay. Relay milik servermu hanya mendengarkan di komputermu, jadi:

| Tempat kamu menonton                           | Yang kamu dapatkan                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Di komputer yang menjalankan server       | Video langsung, seperti biasa. Tidak perlu internet.                         |
| Di tempat lain, paket Casama Cloud Plus ke atas | Video langsung lewat relay Casama Cloud, dan kamu bisa mengambil alih kendali. |
| Di tempat lain, paket Gratis                   | Layar berupa tangkapan layar sekitar sekali per detik.                    |

“Di tempat lain” termasuk ponsel di Wi-Fi yang sama: ponsel itu juga menjangkau server lewat alamat publik. Paket yang dimaksud adalah paket ruang kerja Casama Cloud yang ditautkan ke server. Layar Casama Link (**Tampilan langsung dari luar sini**) dan `casama selfhost remote status` menunjukkan mana yang berlaku.

Cara relay dijangkau: ponselmu terhubung langsung ke relay. Komputer bot tidak punya jalur ke internet selain proxy egress, jadi dengan akses jarak jauh menyala, kontainer `turn` meneruskan satu port tambahan (3479, tidak pernah dipublikasikan) ke relay itu dan tidak ke mana pun. Relay hanya menerima kredensial berumur pendek yang didapat servermu dari Casama Cloud. Kredensial itu berlaku hingga 12 jam, dan server bisa memintanya paling banyak 24 kali sehari.

## Saat ponsel tidak bisa menjangkau server

Kalau server berhenti menjawab saat aplikasi terbuka, bilah di atas aplikasi menampilkan **Tidak bisa menjangkau server Casama-mu**, atau **Servermu offline** saat Cloudflare menjawab tetapi komputermu tidak (komputer sedang tidur, mati, atau tanpa internet). Aplikasi memeriksa lagi setiap 10 detik dan saat kamu membukanya kembali, lalu memuat ulang dengan sendirinya setelah server menjawab. **Coba lagi** langsung memeriksa.

## Server per paket

Ruang kerja Casama Cloud bisa menautkan sejumlah server ini sekaligus:

| Paket | Server | Video langsung dari luar komputer |
| ---- | ------- | --------------------------------- |
| Gratis | 1       | Tidak (tangkapan layar)                  |
| Plus | 1       | Ya                               |
| Pro  | 3       | Ya                               |
| Max  | 10      | Ya                               |

Alamat, masuk dengan kode QR, dan notifikasi gratis di setiap paket. Lihat [Penggunaan, anggaran, dan paket](/guide/usage).

## Batasan

- Unggahan lewat alamat ini dibatasi 100 MB masing-masing, dan balasan harus dimulai dalam 100 detik. Ini adalah batas dari Cloudflare.
- Alamatnya acak, tetapi bukan rahasia. Perlakukan server sebagai publik: kata sandi yang kuat dan verifikasi dua langkah.
- Notifikasi lewat Casama Cloud dibatasi 2.000 perangkat per jam per server.
- Server yang tidak melapor selama 14 hari mungkin tunnel-nya disimpan. Alamatnya tetap, dan tunnel kembali dalam satu menit setelah server dijalankan lagi.
- Alamat yang kamu matikan, atau server yang dihapus, tetap dicadangkan namanya selama 90 hari.
- Alamat yang dipakai untuk phishing atau malware akan diturunkan. Laporkan di [casama.link](https://casama.link/#report) atau ke `security@casama.ai`.

## Mematikannya

Di aplikasi: **Pengaturan → Casama Link → Matikan**. Di terminal:

```sh
casama selfhost remote off
```

Alamat berhenti menjawab, connector berhenti, dan server kembali hanya menjawab di komputer ini. Setiap pengaturan yang diubah akses jarak jauh kembali seperti semula, termasuk pendaftaran. Server tetap tertaut: menyalakannya lagi memberinya alamat yang sama.

Untuk melepas tautan sepenuhnya, hapus server di ruang kerja Casama Cloud-mu: **Pengaturan → Penagihan**, buka **Tagihan per server, server Casama Link, dan kunci**, cari server di bawah **Server tertaut**, lalu pilih **Hapus**. Ini membebaskan tempatnya di paket, juga saat server sedang offline atau sudah tidak ada.

## Tautkan tanpa alamat

Server dengan domain sendiri sudah punya alamat, tetapi tanpa kunci Firebase sendiri, server itu tidak bisa mengirim notifikasi ke aplikasi dari toko aplikasi. Tautkan ke Casama Cloud hanya untuk notifikasi dan dering panggilan:

```sh
casama selfhost remote link
```

Perintah ini menampilkan kode untuk disetujui, menyimpan kunci, dan memulai ulang server. Tidak ada yang berubah soal siapa yang bisa menjangkau server: tanpa alamat, tanpa tunnel, dan pendaftaran tetap seperti adanya. **Notifikasi privat** bekerja dengan cara yang sama. `remote link` menerima `--name`, `--cloud`, `--relink`, `--no-browser`, dan `--verbose`.

## Apa yang ditetapkan

`casama selfhost remote on` dan aplikasi desktop menulis ini ke `.env`, lalu menjalankan ulang penginstal, yang menjalankan kontainer `connector` (profil Compose `link`). Kamu seharusnya tidak perlu mengeditnya secara manual.

| Nama                     | Isinya                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` atau `off`. `on` menjalankan connector dan penerus relay.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Tautan ke Casama Cloud. Kunci yang tertaut memegang alamat dan mengirim notifikasi. Kunci ini tidak bisa membelanjakan uang. |
| `CASAMA_INSTANCE_ID`     | Id server ini di Casama Cloud. Id yang sama mendapatkan kembali alamat yang sama.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Alamat publik, dan alamat untuk halaman bot.               |
| `CASAMA_LOCAL_URL`       | Alamat di komputer ini, yang tetap dipakai aplikasinya sendiri.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Siapa yang bisa membuat akun. Lihat [Siapa yang bisa mendaftar](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, agar batas laju menghitung pemanggil yang sebenarnya. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Nilai-nilai sebelumnya, agar mematikan akses jarak jauh mengembalikannya dengan tepat.            |

`casama selfhost up`, `down`, dan `logs` otomatis menambahkan profil `link` selama akses jarak jauh menyala.

## Pemecahan masalah

Mulailah dengan `casama selfhost remote status`, lalu lihat [Akses jarak jauh](/self-hosting/troubleshooting#remote-access-casama-link) di Pemecahan masalah. Panduan itu mengikuti jalur permintaan: ponsel, Cloudflare, connector, dan Casama Cloud.

## Terkait

- [Ikhtisar Casama Link](/guide/casama-link)
- [Komputer cloud dan kredit](/self-hosting/casama-link-cloud)
- [Hosting mandiri](/self-hosting/)
- [Konfigurasi](/self-hosting/configuration#casama-link)
- [Pemecahan masalah](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
