# Model, komputer, dan kredit Casama Cloud

Jalankan server Casama milikmu sendiri, lalu biarkan Casama Cloud membayar panggilan model, menghosting komputer bot, atau keduanya. Bot, chat, memori, dan filemu tetap ada di servermu.

Ada dua cara:

- **[Cara satu sakelar](#use-casama-cloud-models):** nyalakan **Casama Cloud** di **Pengaturan → Model**. Tidak ada kunci yang perlu disalin. Ini paruh pertama halaman ini.
- **[Cara kunci manual](#the-manual-way-a-casama-link-key):** buat kunci Casama Link secara manual. Kamu memerlukannya untuk komputer cloud, dan kunci ini tetap bisa dipakai untuk model. Ini paruh kedua.

Ini bagian berbayar dari Casama Link. Bagian gratisnya, yaitu alamat yang bisa dijangkau ponselmu plus notifikasi, ada di [Pakai servermu di ponsel](/self-hosting/remote-access). Lihat [Ikhtisar Casama Link](/guide/casama-link) untuk tahu bagaimana keduanya saling melengkapi.

Ingin berhenti menjalankan server? Lihat [Pindah ke Casama Cloud](/self-hosting/move-to-cloud).

## Pakai model Casama Cloud

Satu sakelar membuat botmu memakai model Casama, dibayar dengan paket Casama Cloud. Kamu bisa menyalakan atau mematikannya kapan saja.

1. Buka **Pengaturan → Model** dan pilih **Casama Cloud**. Hanya admin server yang melihat sakelar ini. Orang lain melihat siapa yang membayar.
2. Masuk dengan akun Casama-mu. Kalau kamu sudah masuk untuk lisensimu, langkah ini dilewati.
3. Pilih siapa yang membayar. Pilih ruang kerja Casama Cloud yang kamu miliki atau kelola. Kalau belum punya, pilih **Buat baru**.
4. Pilih paket, kecuali ruang kerja itu sudah punya paket yang mencakup ini. Atau pilih **Coba dulu**.
5. Periksa layar tinjauan, lalu pilih **Nyalakan Casama Cloud**.

Dari terminal, untuk server tanpa aplikasi yang terbuka:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` masuk ke Casama Cloud dengan akunmu dan memberi server kode sekali pakai, jadi info masuk Cloud-mu tidak pernah sampai ke server. CLI juga harus masuk ke server sebagai admin. Lihat [CLI](/develop/cli).

### Siapa yang membayar

Ruang kerja Casama Cloud yang kamu pilih yang membayar, bukan lisensimu. Lisensi pribadi, uji coba, atau bisnis tidak ada hubungannya dengan ini. Paket, kuota bawaan, dan batas harian ruang kerja itu dipakai bersama dengan semua hal lain yang dipakainya di Cloud, dan dengan setiap server yang dibayarnya. Tidak ada harga terpisah untuk hosting sendiri. Paket Cloud gratis tidak dihitung: perlu paket berbayar atau kredit yang dibeli.

### Kuota gratis untuk dicoba

**Coba dulu** memberi kuota gratis sekitar $0,50, sekali per akun Casama: cukup untuk beberapa ratus pesan. Tidak perlu membeli apa pun. Saat kuota habis, layar akan memintamu memilih paket.

### Yang diperiksa

Setiap panggilan diperiksa di Casama Cloud sebelum dijalankan:

- **Paket.** Ruang kerja punya paket berbayar, kredit yang dibeli, atau sisa kuota gratis.
- **Slot.** Di server bisnis atau uji coba, orang yang memakai server dihitung seperti slot di Cloud. Di atas jumlah slot paket, setiap orang tambahan ditagih dengan harga orang tambahan di Cloud. Layar tinjauan menunjukkan biayanya sebelum kamu mengonfirmasi.
- **Batas harian.** Satu batas harian dipakai bersama oleh Cloud dan setiap server yang dibayar ruang kerja itu, jadi memakainya di dua tempat tidak bisa menghabiskan lebih dari batas.
- **Kredit** cukup untuk panggilan itu.

### Penagihan

Panggilan ditagih dengan harga yang dikenakan Casama Cloud, diambil dulu dari kuota bawaan ruang kerja, lalu dari kreditnya. Panggilan yang sama muncul di layar **Tagihan** ruang kerja dengan nama servermu, dan di layar **Penggunaan** servermu beserta sisa kuota bawaan dan pengeluaran hari ini dibandingkan dengan batasnya.

### Yang diubah layar tinjauan

- **Chat dan pekerjaan latar belakang** beralih untuk bot yang kamu pilih. Secara bawaan, itu adalah bot yang tidak punya kunci yang berfungsi. Setiap bot menunjukkan apa yang dipakainya sebelumnya dan apa yang dipakainya sekarang, dan memperingatkanmu kalau model baru mungkin menjawab lebih singkat atau kurang teliti. Coba satu bot dulu kalau kamu ragu.
- **Pencarian memori, gambar, bacakan, dan dikte** hanya beralih kalau tidak ada kuncimu sendiri yang menangani tugas itu. Memori adalah pilihan tambahan: memori diindeks ulang di latar belakang, dan pencarian tetap berjalan berdasarkan kata selama proses itu berlangsung.
- **Suara langsung, panggilan telepon, dan video** tetap memakai kuncimu sendiri.

Casama memilih model untuk setiap tugas, dan model itu bisa berganti saat ada yang lebih baik. Tidak ada yang perlu kamu perbarui.

### Anggota di server bisnis atau uji coba

Admin memilih siapa yang boleh memakai Casama Cloud (semua orang, atau orang tertentu) dan bisa menetapkan batas harian per orang. Orang melihat **Casama Cloud, dibayar oleh** nama ruang kerja di model bot, dan mendapat pemberitahuan saat pertama kali salah satu bot mereka menjawab lewat Casama Cloud.

### Kunci sendiri sebagai cadangan

Nyalakan **Kalau Casama Cloud habis atau tidak bisa dijangkau, pakai kunci saya sendiri** agar botmu menjawab dengan kuncimu sendiri saat Cloud tidak bisa. Setiap jawaban seperti itu menyebutkan bahwa jawaban itu berasal dari kuncimu sendiri. Pilihan ini mati secara bawaan dan hanya muncul kalau kamu punya kunci yang berfungsi. Cadangan ke arah sebaliknya (kuncimu sendiri gagal, Cloud yang menjawab) bisa diatur di **Saat Casama Cloud tidak bisa menjawab**.

### Mematikannya

Pilih **Matikan** di layar yang sama. Layar itu mencantumkan setiap bot dan kunci yang akan dipakainya lagi: kunci sebelumnya kalau masih berfungsi, atau kunci bawaan ruang kerja, atau **Perlu kunci**. Konfirmasi, dan model Casama Cloud langsung berhenti. Tidak ada lagi yang berubah, dan kamu bisa menyalakannya lagi kapan saja.

### Saat berhenti

Tidak ada yang gagal diam-diam. Bot membalas sekali dengan kata-kata sederhana, dan rutinitas menunggu lalu berlanjut sendiri setelah penyebabnya diperbaiki. Selama menunggu, server memeriksa Casama Cloud setiap 15 menit.

| Yang terjadi | Yang dilihat orang | Yang perlu dilakukan |
| --- | --- | --- |
| Kuota bawaan atau kredit habis | “Penggunaan Casama Cloud untuk bulan ini sudah habis.” | **Top-up**, atau **Gunakan kunci saya sendiri** |
| Batas harian tercapai | “Batas Casama Cloud hari ini sudah terpakai habis.” Pesan ini menyebutkan kapan batasnya direset | Tunggu, atau **Gunakan kunci saya sendiri** |
| Tidak ada paket berbayar | “Casama Cloud memerlukan paket di” ruang kerja itu | **Lihat paket** |
| Paket berakhir | “Paket Casama Cloud di” ruang kerja itu “sudah berakhir.” Kamu mendapat pemberitahuan 3 hari dan 1 hari sebelumnya | **Perpanjang**, atau **Gunakan kunci saya sendiri** |
| Paket tidak mencakup semua orang | “Paket di” ruang kerja itu “tidak mencakup semua pengguna Casama Cloud di sini.” | Admin: tambah slot atau ganti paket |
| Seseorang mencapai batasnya | “Kamu sudah mencapai batas harian Casama Cloud di server ini.” | **Tanya Admin**, atau tunggu batasnya direset |
| Seseorang tidak diizinkan | “Adminmu belum menyalakan Casama Cloud untukmu.” | **Tanya Admin** |
| Server terputus, atau kunci dicabut | “Casama Cloud terputus dari server ini.” | Admin: **Hubungkan ulang** |
| Casama Cloud tidak bisa dijangkau | Server mencoba tiga kali tanpa memberi tahu, lalu “Casama Cloud tidak bisa dijangkau saat ini. Mencoba lagi.” | **Gunakan kunci saya sendiri**, atau tunggu |
| Lisensi server kedaluwarsa | Layar lisensi, seperti biasa | Perpanjang lisensi |

Kalau cadangan menyala, setiap kasus ini dijawab dengan kuncimu sendiri, dengan pemberitahuan sekali sehari. Sebelum batas tercapai, pada 80% kuota bawaan atau batas harian, kamu mendapat satu banner dan notifikasi dengan **Top-up** atau **Gunakan kunci saya sendiri**.

Apa yang dikirim ke Casama Cloud: lihat [Apa yang dikirim pulang](/self-hosting/what-goes-home#casama-cloud-models).

## Cara manual: kunci Casama Link

Pakai kunci yang kamu buat secara manual untuk komputer cloud, atau untuk model di server yang tidak punya aplikasi untuk menyalakan sakelarnya. Penagihannya sama seperti di atas.

### 1. Buat kunci di Casama Cloud

Kamu harus menjadi pemilik atau admin ruang kerja cloud.

1. Di aplikasi Casama Cloud, buka **Pengaturan → Penagihan**.
2. Buka **Tagihan per server, server Casama Link, dan kunci**.
3. Di bawah **Casama Link**, pilih **Kunci Casama Link baru**.
4. Masukkan **Nama server**, misalnya `home-server`, lalu pilih **Buat**.
5. Salin kuncinya. Kunci ini diawali `kcc_` dan hanya ditampilkan sekali.

Kunci dari aplikasi bisa memakai komputer sekaligus model. Lewat API, kamu bisa memilih apa yang boleh dilakukan sebuah kunci dengan `scopes` di `POST /v1/orgs/{id}/link/keys`:

| Cakupan           | Mengizinkan server                                  | Memakai kredit |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Membuat dan memakai komputer di Casama Cloud         | Ya            |
| `models`        | Memanggil model lewat Casama Cloud                 | Ya            |
| `remote_access` | Memegang alamat `casama.link`                     | Tidak             |
| `push`          | Mengirim notifikasi ke aplikasi dari toko aplikasi             | Tidak             |

Kunci yang dibuat dengan menautkan (`casama selfhost remote on`, atau **Pakai di ponselmu** di aplikasi) hanya punya `remote_access` dan `push`.

### 2. Konfigurasi servermu

Tambahkan kedua nilai ke `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Lalu jalankan `casama selfhost up`. API dan worker sekarang menawarkan penyedia komputer bernama `casama-cloud`.

::: tip Satu kunci per server
Satu server menyimpan satu `CASAMA_CLOUD_KEY`. Untuk memakai komputer cloud atau kredit bersama akses jarak jauh, buat kunci lewat API dengan keempat cakupan, tetapkan di `.env`, lalu jalankan `casama selfhost remote on`, yang mempertahankan kunci yang sudah bisa memegang alamat. Menautkan ulang akan mengganti kunci itu dengan kunci yang tidak bisa memakai kredit.
:::

### 3. Pakai komputer cloud

Buat komputer dengan penyedia `casama-cloud` lewat API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Komputer itu berjalan di Casama Cloud, dan bot memakainya seperti komputer lain: shell, file, browser, tidur dan bangun. Kalau server tidak punya `CASAMA_CLOUD_KEY`, permintaan gagal dengan `link_cloud_off`. Kalau kunci tidak punya cakupan `computers`, Casama Cloud menolak dengan `computers_unavailable`. Lihat [API](/develop/api) dan [Komputer](/guide/computers).

### 4. Pakai kunci untuk model

Dengan kunci di `.env`, server membacanya saat diperlukan. Kalau kamu memakai cara satu sakelar, lewati langkah ini: server sudah punya kunci. Untuk memakai kunci ini sebagai kunci model biasa, tambahkan kunci model OpenRouter yang mengarah ke Casama Cloud, dengan kunci Casama Link sebagai kunci API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Lalu pilih kunci itu dan sebuah model di pengaturan bot. Casama Cloud meneruskan panggilan ke penyedia modelnya sendiri (OpenRouter secara bawaan) dan menagih biaya yang dilaporkan penyedia itu. Satu panggilan bisa meminta paling banyak 32.768 token output (lebih dari itu dipotong), dan memerlukan kredit yang cukup untuk prompt dan output tersebut. Panggilan streaming yang kamu hentikan lebih awal ditagih untuk prompt dan apa yang sudah keluar, termasuk penalarannya.

### Penagihan untuk komputer dan kunci

| Apa                | Cara penagihannya                                              |
| ------------------- | ------------------------------------------------------------ |
| Waktu komputer cloud | Per jam, dari dibuat atau bangun sampai tidur atau dihapus          |
| Panggilan model         | Biaya yang dilaporkan penyedia, ditambah markup Casama Cloud     |

Penggunaan muncul di layar **Penagihan** ruang kerja cloud dengan nama servermu, dan dipotong dari kreditnya. Saat kredit habis, komputer baru, bangun dari tidur, perintah, dan panggilan model ditolak dengan `out_of_credits` sampai kredit ditambahkan. Panggilan model juga berhenti untuk hari itu saat ruang kerja mencapai batas harian kredit model. Lihat [Penggunaan, anggaran, dan paket](/guide/usage).

Komputer cloud mengikuti paket ruang kerja cloud, dihitung bersama komputer yang dihostingnya sendiri: berapa banyak komputer yang bisa dimiliki dan dijalankan sekaligus (`plan_limit`), jam komputer per bulan (`computer_hours_exceeded`), dan ukuran komputernya (ukuran lebih besar yang diminta dipotong ke ukuran paket). Saat ruang kerja kehabisan kredit atau jam komputer, Casama Cloud menidurkan sendiri komputer yang sedang berjalan, dan saat dibangunkan berikutnya komputer itu dipulihkan dari tidurnya.

### Cabut kunci

1. Di Casama Cloud, buka **Pengaturan → Penagihan**, lalu **Tagihan per server, server Casama Link, dan kunci**.
2. Di bawah **Casama Link**, pilih ikon hapus di samping server.
3. Konfirmasi **Cabut**.

Server itu langsung berhenti memakai komputer cloud dan kredit. Kalau kunci itu juga memegang alamat, alamatnya ikut dihapus.

### Batasan

- Tampilan langsung dan terminal untuk komputer cloud tidak tersedia lewat Casama Link. Bot tetap bisa memakai komputernya.
- Aplikasi tidak punya pilihan untuk memilih penyedia `casama-cloud` saat membuat komputer. Pakai API.
- Komputer cloud milik ruang kerja cloud yang pertama kali membuatnya. Ruang kerja cloud lain tidak bisa memakainya.

## Terkait

- [Pindah ke Casama Cloud](/self-hosting/move-to-cloud)
- [Apa yang dikirim pulang](/self-hosting/what-goes-home)
- [Ikhtisar Casama Link](/guide/casama-link)
- [Pakai servermu di ponsel](/self-hosting/remote-access)
- [Penyedia komputer](/self-hosting/computers#casama-link-computers)
- [Konfigurasi](/self-hosting/configuration#casama-link)
- [Penggunaan, anggaran, dan paket](/guide/usage)
- [CLI](/develop/cli)
