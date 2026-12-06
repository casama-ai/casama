# Penggunaan, anggaran, dan paket

Casama melacak pengeluaran setiap bot untuk model, komputer cloud, dan layanan terukur lainnya. Gunakan halaman ini untuk melihat ke mana uang pergi, membatasi pengeluaran bot, dan memahami paket serta kredit Casama Cloud. Jika kamu meng-host sendiri, tidak ada paket Cloud atau paywall: kamu membayar penyedia secara langsung dan mengatur batasmu sendiri.

## Lihat penggunaan dan biaya

1. Buka **Pengaturan**. Baris **Penggunaan** menampilkan pengeluaran model bulan ini.
2. Ketuk **Penggunaan**.
3. Pilih periode: **Hari ini**, **Minggu ini**, **Bulan ini**, atau **Tahun ini**.

Angka-angkanya diambil setiap kali kamu membuka **Penggunaan**. Untuk mengambilnya lagi selama layar terbuka, ketuk tombol muat ulang di bagian atas atau tarik ke bawah.

Di Casama Cloud, meteran kredit ada di bagian atas (lihat [Kredit](#credits)). Layar ini menampilkan:

| Bagian | Yang ditampilkan |
| --- | --- |
| **Pengeluaran**, **Eksekusi** | Total untuk periode itu, dalam dolar |
| **Pengeluaran harian** | Pengeluaran per hari (per bulan jika kamu memilih **Tahun ini**) |
| **Per bot** | Pengeluaran per bot. **Tidak terkait bot** mencakup penggunaan tanpa bot. |
| **Per model** | Pengeluaran per model. **Komputer dan lainnya** mencakup penggunaan selain model. |
| **Per sumber** | Pengeluaran dan eksekusi berdasarkan asal pekerjaan: **Chat**, **Aplikasi chat**, **Rutinitas**, **API dan agent lainnya**, atau **Lainnya** (penggunaan yang tidak terkait eksekusi) |
| **Per orang** | Khusus admin ruang kerja: pengeluaran dan eksekusi berdasarkan siapa yang memulai pekerjaan. **Otomatis** adalah pekerjaan yang tidak dimulai langsung oleh siapa pun. |
| **Semua terukur** | Setiap jenis yang terukur, seperti **Model AI** (input dan output digabung), **Waktu komputer cloud**, **Tampilan langsung**, dan **Bacakan** |

### Filter penggunaan

Di bawah periode, chip mempersempit setiap angka di layar:

- **Semua bot**: satu bot (tampil jika ruang kerja punya lebih dari satu).
- **Semua model**: satu model (tampil jika lebih dari satu yang dipakai).
- **Semua sumber**: chat, aplikasi chat, rutinitas, atau API.
- **Semua orang**: **Hanya saya**, atau, untuk admin, anggota mana pun yang memulai pekerjaan.

Kamu juga bisa mengetuk baris di bawah **Per bot**, **Per model**, **Per sumber**, atau **Per orang** untuk memfilternya. Filter bisa digabung, misalnya rutinitas satu bot pada satu model. Ketuk **Hapus** untuk melihat semuanya lagi. Ekspor dan **Tanya bot tentang ini** memakai angka yang sudah difilter dan menyebutkan apa yang difilter.

Untuk menyimpan salinan, ketuk **Ekspor CSV**. Jumlah token dan **Ekspor JSON** ada di bawah **Lanjutan**.

::: tip
Biaya adalah perkiraan dari jumlah token dan harga yang dipublikasikan. Tagihan dari penyedia modelmu yang menjadi acuan akhir.
:::

Dari CLI:

```sh
casama usage --period day    # or month (the default)
```

Perintah ini mencetak total serta biaya dan token setiap bot. Untuk output yang bisa dibaca mesin, taruh `--json` sebelum perintahnya: `casama --json usage`.

## Lihat biaya setiap balasan

Untuk melihat biaya setiap jawaban selagi chat, aktifkan **Pengaturan > Tampilkan penggunaan di balasan**. Ini mati secara bawaan dan disimpan per perangkat.

Jika aktif, baris kecil muncul di bawah pesan terakhir setiap balasan, misalnya `$0.0420 · 18.2K tokens · 32s`. Selama bot bekerja, angka di baris itu terus bertambah. Baris ini mencakup eksekusi pembantu yang dimulai bot untuk balasan itu. Ketuk baris itu untuk melihat:

- apa yang dipotong dari kreditmu, dan apa yang dihabiskan kuncimu sendiri atau paket ChatGPT-mu;
- token, berapa lama balasan dibuat, dan berapa langkah yang diambil bot;
- setiap item terukur, seperti input dan output model untuk setiap model, waktu komputer cloud, dan pencarian web.

**Buka eksekusi** dari lembar itu menampilkan linimasa lengkap balasan. Siapa pun yang bisa melihat chat bisa melihat biayanya. Angka yang sama tersedia dari `GET /v1/runs/{id}/usage`.

## Tanya bot tentang penggunaanmu

1. Di layar **Penggunaan**, ketuk **Tanya bot tentang ini**.
2. Di bawah **Bot mana yang harus memeriksa ini?**, pilih bot.

Casama memulai chat baru dengan bot itu dan mengirim ringkasan periode tersebut. Bot juga bisa memeriksa angka terkini sendiri: setiap bot punya alat penggunaan baca-saja yang melaporkan pengeluaran ruang kerja untuk satu hari, minggu, bulan, atau tahun, per bot, model, hari, dan jenis terukur. Kamu bisa bertanya ke bot mana pun "berapa pengeluaran kita minggu ini?" kapan saja.

## Anggaran bot

Setiap bot punya dua batas pengeluaran:

| Batas | Bawaan | Yang terjadi saat tercapai |
| --- | --- | --- |
| Per eksekusi | $1 | Eksekusi berhenti dengan "This run reached its budget" |
| Per hari | $10 | Eksekusi bot berhenti, dan eksekusi baru ditolak sampai hari berikutnya (tengah malam UTC) |

Atur saat membuat bot dengan CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Atau berikan `budget` (`per_run_usd`, `daily_usd`) saat membuat bot lewat [API](/develop/api).

Bot yang mengelola bot lain bisa mengatur anggaran untuk bot yang dibuat atau diedit olehnya, tetapi tidak pernah lebih tinggi dari anggarannya sendiri. Saat bot menyerahkan pekerjaan ke subagen, subagen itu mendapat 20% dari sisa anggaran eksekusi induknya (minimal satu sen).

### Batas lain di setiap eksekusi

| Batas | Nilai |
| --- | --- |
| Langkah per eksekusi | Sesuai paket: Gratis 40, Plus 60, Pro 100, Max 150; 100 saat host mandiri (8 untuk [sapaan](/guide/routines#check-ins)) |
| Waktu per eksekusi | 30 menit |
| Tindakan berulang | Lihat [pengaman putaran](/guide/autonomy#the-loop-guard) |

Saat eksekusi chat kehabisan langkah atau waktu, bot memberitahumu apa yang sudah selesai dan apa yang tersisa, dan **Lanjutkan** muncul di bawah balasannya. Ketuk untuk memulai eksekusi baru yang melanjutkan tugas dari situ.

Proyek punya anggaran dan tenggatnya sendiri. Lihat [Proyek](/guide/projects). Untuk semua batas waktu, pengaman panggilan, dan batas ruang kerja di satu tempat, lihat [Batas](/guide/limits).

## Kuota ruang kerja

Di server host mandiri, pemilik instance bisa membatasi setiap ruang kerja di konsol admin:

1. Buka **Pengaturan → Admin console → Workspaces**.
2. Cari ruang kerjanya lalu ketuk **Edit quotas**.
3. Atur **Max bots** dan **Monthly spend limit (USD)**. Kosongkan kolom untuk tanpa batas.
4. Ketuk **Save**.

Batas bulanan menghitung pengeluaran ruang kerja sejak awal bulan kalender (UTC). Lihat [Ruang kerja dan tim](/guide/workspaces#the-admin-console).

## Saat eksekusi mencapai batas

Batas diperiksa saat eksekusi dimulai dan sebelum setiap langkah model. Eksekusi yang mencapai batas berakhir sebagai gagal dengan pesan yang jelas dan kode yang tetap (untuk panggilan langsung, lihat [Saat panggilan langsung berakhir karena batas](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Kode | Artinya |
| --- | --- |
| `budget_exceeded` | Eksekusi mencapai anggaran per eksekusinya |
| `daily_budget_exceeded` | Bot mencapai anggaran hariannya |
| `quota_exceeded` | Ruang kerja mencapai batas pengeluaran bulanannya |
| `out_of_credits` | Ruang kerja Casama Cloud sudah tidak punya kredit |
| `cloud_daily_cap` | Ruang kerja Casama Cloud mencapai [batas harian](#daily-limit) paketnya. Batas direset tengah malam UTC. |
| `computer_hours_exceeded` | Ruang kerja Casama Cloud sudah memakai jam komputernya untuk bulan ini, jadi komputernya tidak bisa dinyalakan. Chat tetap berjalan dengan kredit. |
| `plan_limit` | Ruang kerja Casama Cloud melewati batas paket, seperti jumlah komputer yang bisa berjalan |
| `max_steps_exceeded` | Eksekusi sudah memakai semua langkahnya |
| `wall_time_exceeded` | Eksekusi kehabisan waktu |
| `stuck_looping` | Bot terus gagal dengan cara yang sama lalu berhenti. **Lanjutkan** melanjutkan dari titik berhentinya |
| `no_model_configured` | Bot tidak punya model. Tambahkan kunci model dan pilih model di **Profil bot**. |
| `own_provider_required` | Model Casama sedang tidak tersedia di paketmu. Tambahkan kunci modelmu sendiri di **Pengaturan → Model** atau upgrade paketmu. |
| `own_provider_limit` | Kunci modelmu sendiri mencapai batas rate atau batas pengeluarannya di penyedia. Periksa akunmu di penyedia itu, atau aktifkan **Jika penyediaku gagal, gunakan model Casama** pada kunci itu. |

## Paket dan kredit Casama Cloud

Di Casama Cloud, setiap ruang kerja punya paket. Buka **Pengaturan → Tagihan** untuk melihatnya.

- **Paketmu** menampilkan paket, cara penagihannya (**Ditagih lewat web**, **Ditagih lewat App Store**, atau **Ditagih lewat Google Play**), kapan diperpanjang atau berakhir, saldo **Kredit**-mu, dan meteran kredit.
- **Paket** mencantumkan isi setiap paket: jumlah bot, jam komputer per bulan, kredit per bulan, dan alamat email bot.
- **Kredit** (khusus paket berbayar) mencantumkan paket kredit yang bisa kamu beli.
- **Anggota tambahan** (Pro dan Max, langganan web) mengatur berapa banyak orang yang kamu bayar di luar jatah paket.
- Baris penggunaan menampilkan apa yang dipakai bot bulan ini dan biayanya. Setiap tagihan, beserta server asalnya, ada di bawah **Lanjutan**.

Pemilik dan admin bisa mengubah paket dan membeli kredit. Anggota melihat paket dan penggunaannya.

### Paket

| Paket | Harga | Kredit per bulan | Bot | Komputer (berjalan bersamaan) | Jam komputer per bulan | Orang | Penyimpanan pustaka |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | $15 per bulan atau $150 per tahun | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | $49 per bulan atau $490 per tahun | $15 | Tak terbatas | 5 (2) | 100 | 3 | 50 GB |
| **Max** | $99 per bulan atau $899 per tahun | $30 | Tak terbatas | 10 (2) | 300 | 10 | 200 GB |

Setiap paket juga memberi bot [alamat email sendiri](/guide/bot-email):

| Paket | Alamat | Email per hari | Email ke orang baru per hari | Kotak surat per alamat |
| --- | --- | --- | --- | --- |
| **Gratis** | 1 | 20 | tidak ada (balasan ke kamu dan orang yang kamu izinkan) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro, dan Max juga bisa dibayar per minggu ($7,99, $19,99, dan $39,99). Paket mingguan punya batas yang sama dengan paket bulanan dan mendapat seperempat kreditnya setiap minggu yang dibayar; paket ini tidak punya uji coba gratis, dan anggota tambahan tidak dijual untuknya.

Setiap paket juga membatasi berapa yang bisa dibelanjakan botnya pada kunci model Casama sendiri dalam sehari ($0,25 di Gratis, $5 di Plus, $10 di Pro, dan $25 di Max). Paket yang lebih besar juga mendapat komputer yang lebih besar: 1 vCPU dan memori 1 GB di Gratis dan Plus, 2 di Pro, dan 4 di Max. Paket bisa berubah, jadi **Tagihan** selalu menampilkan yang berlaku saat ini.

Penyimpanan pustaka menghitung apa yang disimpan bot di [Pustaka](/guide/library). Dengan [Casama Link](/guide/casama-link), Gratis dan Plus menghubungkan satu server host mandiri, Pro tiga, dan Max sepuluh, dan tampilan langsung saat jauh dari rumah tersedia mulai dari Plus.

**Berjalan bersamaan:** menyalakan komputer lain akan menidurkan komputer yang tidak dipakai siapa pun selama 2 menit. Jika semuanya sedang dipakai, penyalaan ditolak sampai ada yang kosong.

**Uji coba Pro:** Pro gratis selama 7 hari, sekali per orang, jika kamu belum pernah berlangganan. Selama uji coba, ruang kerja mendapat kredit $2 dan 10 jam komputer; pembayaran pertama melengkapi jatah bulan tersebut hingga $15.

**Sekali per orang** berarti sekali per kotak masuk email: akun dengan kotak masuk yang sama (seperti `you+work@gmail.com`, atau Gmail dengan titik) berbagi jatah $1 per bulan paket Gratis, uji coba, dan hadiah undangan, dan menghapus akun lalu mendaftar lagi tidak mengulangnya dari awal. Kredit paket Gratis diberikan ke ruang kerja gratis pertama dari akun pertama kotak masuk itu.

Orang adalah anggota ruang kerja. Gratis dan Plus punya satu, yaitu pemilik, jadi mengundang seseorang memerlukan Pro atau Max. Di web, Pro dan Max bisa menambah orang dengan $12 per bulan per orang ($120 per tahun). Satu orang bisa memiliki hingga lima ruang kerja di Casama Cloud.

### Kredit

Kredit adalah dolar: 1 kredit = $1. Meteran kredit di bagian atas **Penggunaan** dan di kartu paket **Tagihan** menampilkan saldomu (misalnya **Kredit: $7,80**), bilah seberapa banyak kredit bulan ini yang sudah kamu pakai, dan kira-kira berapa eksekusi lagi yang bisa dibeli dengan biaya biasamu. Bilahnya berubah kuning di 80% dan merah saat sudah habis.

**Riwayat kredit** di **Pengaturan → Tagihan** menunjukkan asal saldo: kredit terbaru yang ditambahkan atau dikurangi selain penggunaan, seperti kredit bulanan, paket kredit, hadiah undangan atau bonus sambutan, pengembalian dana, atau kredit yang kedaluwarsa. Biaya setiap chat ada di **Penggunaan**, bukan di sini.

Kredit membayar semua yang dijalankan Casama Cloud untukmu: model AI pada kunci Casama, waktu komputer cloud, tampilan langsung, panggilan langsung, gambar dan video, bacakan dan dikte, serta aplikasi yang terhubung lewat akun konektor milik Casama. Penggunaan dipotong dari saldo setiap menit. Setiap eksekusi di Casama Cloud memerlukan kredit, karena eksekusi singkat pun bisa memakai sebagian dari ini.

Kredit milik ruang kerja, bukan milik perorangan. Sebagian besar tidak berlaku selamanya:

| Kredit | Berlaku sampai |
| --- | --- |
| Kredit bawaan satu bulan | Akhir bulan berikutnya |
| Paket kredit yang dibeli di web atau di aplikasi desktop, dan hadiah | 12 bulan |
| Paket kredit yang dibeli di App Store atau Google Play | Tidak pernah kedaluwarsa |

Kredit yang paling cepat habis masa berlakunya dipakai lebih dulu. Hanya ruang kerja Gratis tertuamu yang mendapat kredit bulanan paket Gratis.

Eksekusi yang gagal karena Casama atau penyedia model tidak memakan kredit model: penggunaan modelnya dibebaskan, atau dikembalikan jika sudah dipotong. Waktu komputer tetap ditagih, karena komputernya berjalan. Eksekusi yang berhenti karena batas, berputar-putar, atau yang kamu hentikan sendiri ditagih seperti biasa.

Saat saldo ruang kerja turun di bawah $1 setelah pemakaian terbaru, pemiliknya mendapat notifikasi, paling banyak sekali seminggu.

### Batas harian

Setiap paket juga punya batas harian untuk apa yang dibelanjakan Casama Cloud untukmu dalam sehari: model pada kunci Casama, panggilan langsung, gambar, bacakan, dan aplikasi. Waktu komputer tidak dihitung di sini; waktu komputer punya jatah jam bulanannya sendiri.

| Paket | Batas harian |
| --- | --- |
| Gratis | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Batas ini menghentikan eksekusi dengan sendirinya, meski kredit masih tersisa. Di bawah meteran kredit, **Batas hari ini** menampilkan apa yang sudah dibelanjakan hari ini dibandingkan batasnya (misalnya **$0,10 dari $0,25**) dan kapan direset. Tampilannya berubah merah saat batas tercapai. Hari direset tengah malam UTC. Untuk melewatinya, upgrade.

### Paywall

Saat ruang kerja kehabisan sesuatu yang termasuk dalam paketnya, paywall terbuka di atas apa pun yang sedang kamu kerjakan, dengan alasannya (misalnya "Paketmu mengizinkan 3 bot. Upgrade untuk menambah lagi.") dan paket berbayar berdampingan. Tutup untuk kembali ke tempatmu tadi, seperti lembar **Bot baru** yang baru setengah diisi. Anggota diminta menghubungi pemilik atau admin untuk upgrade. Ini terjadi saat:

- Saldo kredit nol atau di bawah nol. Eksekusi baru ditolak sampai kamu menambah kredit atau mengganti paket.
- Ruang kerja sudah memakai jam komputernya untuk bulan ini dan bot membutuhkan komputernya. Hanya komputernya yang berhenti; chat tetap berjalan dengan kredit. **Penggunaan** menampilkan jamnya di bawah kredit.
- Membuat bot atau komputer lain, atau menambah anggota lain, akan melewati batas paket.
- Pekerjaan bot mencapai batas paket lain, seperti batas harian pada model Casama.

Ruang kerja berbayar yang kehabisan kredit mendapat lembar paket kredit sebagai gantinya, dengan **Lihat paket** di bawahnya.

Di paket Gratis, **Tagihan** juga menampilkan banner **Upgrade ke Pro** yang membuka paywall.

### Tempat kamu bisa membeli

| Tempat kamu memakai aplikasi | Langganan | Paket kredit |
| --- | --- | --- |
| iPhone, iPad, dan aplikasi Mac App Store | Pembelian dalam aplikasi. Di AS, tersedia juga tautan checkout web. | Pembelian dalam aplikasi |
| Android | Google Play | Google Play |
| Web, Windows, Linux, dan aplikasi Mac dari web | Checkout web | Checkout web |

Paket kredit tersedia senilai $10 dan $25, untuk ruang kerja dengan paket berbayar. Di web, harganya sesuai nilai nominalnya. Di App Store dan Google Play harganya sedikit lebih mahal, karena toko mengambil bagian.

Untuk mengelola atau membatalkan langganan, ketuk **Kelola langganan**. Casama otomatis memeriksa ulang perpanjangan App Store dan Google Play sebelum periode berakhir, jadi biasanya kamu tidak perlu memulihkan setelah perpanjangan atau ganti paket; **Pulihkan pembelian** tetap tersedia sebagai cadangan manual jika kamu memasang ulang aplikasi di ponsel. Membatalkan langganan store tetap memberi akses sampai akhir periode yang sudah dibayar; pengembalian dana langsung mengakhirinya.

**Pembelian uji** (seperti TestFlight atau penguji lisensi Play) mengaktifkan fitur paket dengan batas penguji (kredit $3 per bulan, $1 per hari, 1 komputer, 5 jam komputer) dan tidak memakai jatah uji coba gratismu yang sebenarnya.

### Mengganti paket dan kode diskon

Jika kamu sudah membayar di web dan mengganti paket di Casama, lembar konfirmasi terbuka sebelum kartumu ditagih. Lembar itu menampilkan apa yang ditagih sekarang (termasuk pajak), kredit untuk bagian periode saat ini yang belum terpakai, harga perpanjangan dan tanggal tagihan berikutnya, dan meminta kunci aplikasimu jika sudah diatur. Tidak ada yang ditagih sampai kamu mengetuk **Konfirmasi dan bayar**.

- **Pelanggan baru** bisa memasukkan kode diskon langsung di halaman checkout web.
- **Pelanggan web yang sudah ada** bisa mengetuk **Punya kode?** di lembar konfirmasi ganti paket untuk melihat pratinjau total setelah diskon dan ketentuan perpanjangan sebelum mengonfirmasi.
- **Tempat kolom kode muncul:** hanya di aplikasi web, build desktop unduhan langsung, dan build Android selain Play. Aplikasi App Store dan Google Play tidak pernah menampilkan kolom kode diskon atau kode hadiah; pelanggan store mengganti paket dan menukarkan kode penawaran store di store mereka.

### Undang teman

Di Casama Cloud, setiap orang punya kode dan tautan undangan pribadi di **Pengaturan → Undang teman**. Saat teman mendaftar dengan kodemu dan menyelesaikan chat pertamanya, kalian masing-masing mendapat penggunaan gratis senilai $2 dalam bentuk kredit. Kamu bisa mendapat hadiah untuk maksimal 20 teman. Hadiahnya tampil di bawah **Kuota gratis yang didapat** di layar yang sama, dan sebagai baris di **Riwayat kredit** di **Pengaturan → Tagihan**. Ketuk tombol muat ulang di bagian atas (atau tarik ke bawah) untuk melihat hadiah baru.

Teman yang mendaftar tanpa tautanmu tetap bisa memasukkan kodemu di bawah **Punya kode teman?**, dalam seminggu setelah mendaftar. Server host mandiri tidak menampilkan undangan.

### Paket gratis dari Casama

Casama terkadang memberi ruang kerja paket berbayar secara gratis, untuk sejumlah bulan tertentu: lewat email, atau dengan kode hadiah (`G-XXXXX-XXXXX`, atau tautan casama.ai/g/). **Pengaturan → Tagihan** lalu menampilkan **Gratis dari Casama** dan tanggal berakhirnya. Paket ini bekerja seperti paket berbayar, dengan batas dan kredit bulanannya; tidak ada yang perlu dikelola atau dibatalkan. Paket gratis diberikan ke ruang kerja milikmu: lewat email, yang paling lama; dengan kode, yang kamu pilih.

- **Tukarkan kode** di aplikasi web atau aplikasi desktop yang diunduh dari casama.ai: **Pengaturan → Tagihan → Punya kode hadiah?**, atau buka tautannya. Aplikasi App Store dan Google Play tidak menerima kode, tetapi paketnya tampil di sana setelah ditukarkan. Satu orang hanya bisa menukarkan satu kode hadiah, selamanya.
- **Di minggu terakhir** kamu mendapat satu pengingat, lewat push dan email, dan **Pertahankan Pro** (atau nama paketnya) di layar tagihan untuk mulai membayar sebelum berakhir. Sebelum minggu itu, paket yang sama tidak bisa dibeli; paket lain bisa.
- **Saat berakhir**, ruang kerja kembali ke paket Gratis. Kredit yang sudah diberikan tetap ada. Membeli paket apa pun selama paket gratis berjalan akan menggantikannya.

## Host mandiri: tanpa paket Cloud

<ReelStrip :ids="['g6', 'g6b']" />

Tagihan mati di server host mandiri kecuali kamu mengaktifkannya. **Pengaturan → Tagihan** disembunyikan, dan batas paket Cloud tidak berlaku. Apa yang diizinkan servermu berasal dari [lisensinya](/self-hosting/licenses): lisensi pribadi mencakup satu anggota. Anggaran bot dan kuota apa pun yang diatur pemilik instance tetap berlaku.

## Batasan

- Aplikasi belum bisa mengedit anggaran bot. Atur saat pembuatan dengan CLI atau API, atau minta bot yang mengelola bot untuk menurunkannya. Mengubah anggaran bot yang sudah ada belum tersedia di aplikasi maupun CLI.
- `casama usage` hanya mendukung `day` dan `month`. Gunakan aplikasi untuk minggu dan tahun.
- Biaya penggunaan adalah perkiraan, bukan faktur.
- Harga hanya dalam dolar AS.

## Terkait

- [Batas](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy)
- [Proyek](/guide/projects)
- [Ruang kerja dan tim](/guide/workspaces)
- [Konfigurasi host mandiri](/self-hosting/configuration)

## Isi ulang tersimpan

Administrator bisa memberi ruang kerjamu isi ulang satu kali. Lihat [Isi ulang tersimpan](/guide/saved-resets) untuk cara memakainya, masa berlakunya, dan kontrol untuk pemilik instance.
