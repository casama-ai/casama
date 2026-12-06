---
description: "Jawaban atas pertanyaan umum tentang Casama: apa itu bot, harga dan paket, privasi, model AI yang dipakai, host mandiri, aplikasi, dan persetujuan."
---

# Tanya jawab

## Memulai

### Apa itu Casama?

Casama memberimu rekan tim AI bernama bot, yang tetap bekerja setelah kamu menutup chat. Setiap bot punya instruksi, memori, keahlian, dan komputer Linux dalam sandbox sendiri. Bot bisa meriset, menulis, mengode, menjelajah web, dan menjalankan tugas sesuai jadwal, serta bertanya dulu sebelum melakukan apa pun yang berisiko.

Kamu bisa memakainya di Casama Cloud, layanan terkelola kami, atau menjalankan semuanya di server milikmu sendiri secara gratis. Lihat [Apa itu Casama](/introduction).

### Apa bedanya Casama dengan asisten chat?

Asisten chat hanya menjawab di kotak teks sambil kamu menonton. Bot Casama punya komputernya sendiri, alatmu, memori, dan jadwal, sehingga bot mengerjakan tugasnya sendiri: mengisi formulir, membuat draf email, membangun halaman, lalu kembali saat selesai atau membutuhkanmu.

Bot bekerja berdasarkan jadwal dan pemicu saat kamu tidak ada, menyapa duluan dengan ringkasan pagi dan saran, memakai alatmu lewat koneksi, dan bertanya dulu sebelum langkah berisiko. Hasil buatannya disimpan di [Pustaka](/guide/library). Kamu juga bisa menjalankannya sendiri, dengan model apa saja.

### Apa yang bisa dilakukan bot pertama saya di hari pertama?

Saat pertama kali masuk, Casama menanyakan panggilan yang kamu inginkan untuk bot, lalu membuat ruang kerja dengan namamu dan satu bot pribadi bernama Casama, kemudian membuka chat-nya. Di Casama Cloud, bot sudah memiliki model, jadi kamu bisa langsung memberinya pekerjaan. Chat dimulai dengan kartu **Hubungkan aplikasimu** dan beberapa contoh permintaan yang bisa langsung kamu ketuk.

Bot bisa memakai komputernya untuk meriset, menulis, mengode, dan menyimpan file, membuat halaman dan dokumen, serta menyiapkan pengingat dan rutinitas dari permintaan sederhana seperti "Ingatkan aku 20 menit lagi untuk menelepon Ana". Sapaannya aktif secara default: setiap pagi bot mengirim ringkasan, dan sepanjang hari menawarkan saran yang bisa kamu terima atau abaikan. Lihat [Bot pertamamu](/guide/bots#your-first-bot).

### Di perangkat apa saja Casama bisa dipakai?

Tersedia aplikasi untuk iPhone, iPad, Android, Mac, Windows, dan Linux, serta aplikasi web di [app.casama.ai](https://app.casama.ai). CLI `casama` bekerja di terminal dan skrip: instal dengan `brew install stackwares/tap/casama` atau unduh dari [halaman rilis](https://github.com/casama-ai/casama-releases/releases).

Kamu juga bisa menghubungi bot-mu lewat aplikasi chat seperti Slack, Telegram, dan WhatsApp, serta dari alat coding AI melalui MCP. Beberapa hal memerlukan aplikasi desktop: masuk dengan paket ChatGPT, meminjamkan komputermu sendiri ke bot, dan iMessage yang memerlukan Mac. Lihat [Mulai cepat](/quick-start).

### Sebaiknya saya mengunduh aplikasi Mac dari situs web atau Mac App Store?

Unduh dari situs web ([casama.ai/download](https://casama.ai/download)) kecuali kamu lebih suka App Store. Versi situs web bisa melakukan semuanya. App Store Apple mewajibkan sandbox yang membatasi aplikasi di dalam ruangnya sendiri, sehingga versi App Store tidak menyertakan fitur yang menjangkau luar aplikasi:

| | Dari situs web | Mac App Store |
| --- | --- | --- |
| Chat, bot, suara, widget, notifikasi | Ya | Ya |
| Mengizinkan bot memakai Mac kamu (terminal, file, browser, aplikasi desktop) | Ya | Tidak |
| Coding agent dan server MCP lokal di Mac kamu | Ya | Tidak |
| Menjalankan server Casama sendiri di Mac ini (**Jalankan di Mac ini**) | Ya | Tidak |
| Tanya cepat membaca jendela paling depan dan teks pilihanmu | Ya | Tidak |
| Memantau folder untuk file baru | Ya | Tidak |
| Pembaruan | Aplikasi memperbarui dirinya sendiri | Lewat App Store |
| Cara membayar | Checkout web | Pembelian dalam aplikasi (di AS, tersedia juga tautan checkout web) |

Akun, bot, dan chat-mu tersimpan di server, jadi kamu bisa beralih nanti: instal versi lainnya lalu masuk. Paket yang kamu beli di satu versi tetap terikat ke toko tempat kamu membelinya. Untuk mengelola atau membatalkannya, kembali ke toko tersebut (lihat [Di mana saya membayar?](#where-do-i-pay)).

### Bahasa apa saja yang didukung Casama?

Untuk saat ini, aplikasi hanya tersedia dalam bahasa Inggris.

### Apakah saya perlu keahlian teknis?

Tidak untuk Casama Cloud. Masuk dengan Google, Apple, atau email-mu dan minta apa yang kamu butuhkan kepada bot dengan bahasa sehari-hari. Bot menyiapkan rutinitasnya sendiri saat kamu meminta, dan sebagian besar aplikasi terhubung hanya dengan sekali masuk. Menghubungkan beberapa aplikasi chat memerlukan penempelan kunci dari pengaturan pengembang aplikasi tersebut.

Menjalankan Casama sendiri membutuhkan sedikit langkah tambahan: kamu perlu Docker, meski aplikasi desktop menyiapkannya dalam satu klik. Lihat [Host mandiri](/self-hosting/).

### Apakah Casama open source?

Ya, sebagian. Aplikasi Casama, `computerd`, SDK, CLI, dan server MCP bersifat open source (AGPL-3.0 dan Apache-2.0), begitu juga semua komponen yang menentukan apa yang boleh dilakukan bot: aturan keamanan, komputer bot, dan penjaga jaringannya. Casama Cloud berjalan di Casama Engine, yang tidak open source. Jika kamu mengubah bagian AGPL dan membiarkan orang lain memakainya, kamu harus membagikan perubahanmu di bawah AGPL-3.0 juga. Lisensi komersial tersedia. Kodenya ada di [GitHub](https://github.com/casama-ai/casama). Lihat [Open source](https://casama.ai/open-source) dan [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Bagaimana cara mendaftar?

Dapatkan aplikasinya di [casama.ai/download](https://casama.ai/download) (atau buka [app.casama.ai](https://app.casama.ai)) lalu lanjutkan dengan Google, Apple, atau email-mu. Tidak ada daftar tunggu dan tidak perlu undangan. Kamu juga bisa mulai dari Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), email (**get@casama.app**), atau Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Lihat [Mendaftar](/guide/getting-an-invite).

### Saya punya kode undangan. Sekarang bagaimana?

Buka tautan undangan temanmu, atau masukkan kodenya di [casama.ai/waitlist](https://casama.ai/waitlist) bersama email-mu. Lalu daftar dengan alamat tersebut — Google, Apple, dan tautan email semuanya bisa dipakai, asalkan alamatnya sama. Kamu dan temanmu sama-sama mendapat kredit setelah chat pertamamu. Kamu juga bisa mengirim kodemu ke [@casama_ai_bot](https://t.me/casama_ai_bot) di Telegram atau menaruhnya di subjek email ke **get@casama.app**.

## Paket & tagihan

### Apakah Casama gratis?

Host mandiri gratis untuk penggunaan pribadi satu orang; bisnis memerlukan [lisensi](/self-hosting/licenses) berbayar. Kamu membayar penyedia model dan servermu sendiri. Model lokal tidak punya tagihan model. [Casama Link](/self-hosting/remote-access), yang menghubungkan server di komputermu sendiri ke ponselmu, juga gratis.

Casama Cloud, layanan terkelola kami, punya paket Gratis yang tidak berakhir: kredit $1 setiap bulan, 3 bot, dan satu komputer cloud dengan 5 jam waktu komputer. Tiga paket berbayar menambah kapasitasnya. Lihat [Penggunaan, anggaran, dan paket](/guide/usage).

### Paket apa saja yang tersedia dan berapa harganya?

Casama Cloud punya empat paket:

- **Gratis**: $0. Kredit $1 per bulan, 3 bot, 1 komputer, 5 jam komputer per bulan, 1 orang, 1 GB penyimpanan Pustaka.
- **Plus**: $15 per bulan atau $150 per tahun. Kredit $5 per bulan, 10 bot, 2 komputer, 30 jam komputer, 1 orang, 10 GB.
- **Pro**: $49 per bulan atau $490 per tahun. Kredit $15 per bulan, bot tanpa batas, 5 komputer, 100 jam komputer, 3 orang, 50 GB.
- **Max**: $99 per bulan atau $899 per tahun. Kredit $30 per bulan, bot tanpa batas, 10 komputer, 300 jam komputer, 10 orang, 200 GB.

Plus, Pro, dan Max juga bisa dibayar mingguan: $7,99, $19,99, dan $39,99, dengan seperempat kredit bulanan setiap minggu.

Paket yang lebih besar juga mendapat komputer yang lebih bertenaga. Paket bisa berubah, jadi **Pengaturan → Tagihan** selalu menampilkan paket yang berlaku saat ini. Lihat [Harga](https://casama.ai/pricing) dan [Paket](/guide/usage#plans).

### Kredit dipakai untuk apa saja?

Di Casama Cloud, satu kredit bernilai satu dolar. Kredit dipakai untuk hal-hal yang berbiaya setiap kali bot bekerja: model AI, waktu komputer cloud di luar jatah jam paketmu, panggilan langsung, gambar dan video, baca keras dan dikte, aplikasi yang terhubung lewat akun konektor milik Casama sendiri, serta pencarian data berbayar yang selalu tanya dulu dan menampilkan harganya.

Eksekusi yang menunggu persetujuanmu, atau komputer yang sedang tidur, tidak memakan biaya apa pun. Eksekusi yang gagal karena Casama atau penyedia model tidak memakan kredit model. Server host mandiri tidak memakai kredit: kamu membayar penyediamu secara langsung.

Kredit adalah milik ruang kerja. Kredit bulanan yang termasuk dalam paket berlaku sampai akhir bulan berikutnya, sedangkan paket kredit yang dibeli di web dan hadiah berlaku 12 bulan. Paket kredit yang dibeli di App Store atau Google Play tidak pernah kedaluwarsa. Kredit yang paling cepat kedaluwarsa dipakai lebih dulu. Lihat [Kredit](/guide/usage#credits).

### Apa yang terjadi jika kredit saya habis?

Bot berhenti memulai pekerjaan berbayar baru dan memberitahumu alasannya. Tidak ada yang ditagih tanpa kamu membeli paket kredit atau mengganti paket. Pada paket berbayar kamu bisa membeli paket kredit $10 atau $25. Pada paket Gratis, layar langganan menampilkan paket-paket berbayar.

Setiap paket juga punya batas harian untuk pengeluaran Casama Cloud atas namamu ($0,25 di paket Gratis, $5 di Plus, $10 di Pro, dan $25 di Max), yang direset pada tengah malam UTC, serta jatah jam komputer per bulan. Kalau jamnya habis, hanya komputer bot yang berhenti; chat tetap berjalan memakai kredit. Saat saldo ruang kerja turun di bawah $1, pemiliknya mendapat notifikasi, paling sering seminggu sekali. Lihat [Saat eksekusi mencapai batas](/guide/usage#when-a-run-hits-a-limit).

### Bisakah saya membatasi pengeluaran bot?

Ya. Setiap bot punya anggaran per eksekusi (default $1) dan per hari (default $10). Saat eksekusi mencapai anggarannya, proses berhenti dan memberitahumu. Layar **Penggunaan** menampilkan pengeluaran per bot, per model, per hari, dan dari mana pekerjaan berasal, serta **Pengaturan > Tampilkan penggunaan di balasan** menaruh biaya di bawah tiap balasan. Lihat [Anggaran bot](/guide/usage#bot-budgets).

### Apakah ada uji coba gratis?

Pro gratis selama 7 hari, sekali per orang, jika kamu belum pernah berlangganan. Selama uji coba, ruang kerja mendapat kredit $2 dan 10 jam komputer; pembayaran pertama melengkapi jatah bulan tersebut hingga $15.

Sekali per orang berarti sekali per kotak masuk email, jadi akun di kotak masuk yang sama berbagi uji coba tersebut, dan menghapus akun lalu mendaftar lagi tidak mengulanginya dari awal. Lihat [Paket](/guide/usage#plans).

### Bisakah saya menambahkan orang ke ruang kerja saya?

Pro mencakup 3 orang dan Max mencakup 10 orang. Di web, Pro dan Max bisa menambah lebih banyak orang seharga $12 per bulan per orang ($120 per tahun). Paket Gratis dan Plus hanya untuk satu orang, sang pemilik, jadi mengundang seseorang memerlukan Pro atau Max. Lihat [Ruang kerja dan tim](/guide/workspaces).

### Di mana saya membayar?

Tergantung di mana kamu memakai aplikasinya. Di iPhone, iPad, dan aplikasi Mac App Store, kamu membayar lewat pembelian dalam aplikasi, dan di AS tersedia juga tautan checkout web. Di Android kamu membayar lewat Google Play. Di web, Windows, Linux, dan aplikasi Mac dari web, kamu memakai checkout web.

Paket kredit di web berharga sesuai nilai nominalnya, dan sedikit lebih mahal di App Store serta Google Play karena toko mengambil bagian. Detail kartu ditangani oleh Apple, Google, atau Dodo Payments; Casama tidak pernah melihat nomor kartumu. Lihat [Tempat pembelian](/guide/usage#where-you-can-buy).

### Bagaimana cara membatalkan?

Buka **Pengaturan → Tagihan** lalu ketuk **Kelola langganan**. Langganan yang dibeli di toko dikelola dan dibatalkan di toko tersebut: di iPhone lewat **Pengaturan > Akun Apple > Langganan**, dan di Android lewat **Play Store > Pembayaran & langganan**.

Membatalkan langganan toko tetap mempertahankan akses hingga akhir periode yang sudah dibayar. Lihat [Penggunaan, anggaran, dan paket](/guide/usage#where-you-can-buy).

### Bisakah saya mendapat pengembalian dana?

Tidak. Pembayaran tidak dapat dikembalikan, kecuali jika diwajibkan oleh hukum atau aturan toko. Kami tidak mengembalikan dana untuk periode yang terpakai sebagian, kredit yang belum terpakai, atau perubahan pikiran. Membatalkan akan menghentikan perpanjangan berikutnya; langganan toko tetap mempertahankan akses hingga akhir periode yang sudah dibayar.

Pembelian di App Store dan Google Play ditagih oleh Apple dan Google, yang memutuskan pengembalian dana sesuai aturannya masing-masing. Jika pembayaran dikembalikan atau ditarik balik (chargeback), paket berakhir untuk periode yang dibayarnya dan kredit yang ditambahkan bulan itu ditarik kembali. Jika paket kredit dikembalikan dananya, kreditnya ikut ditarik kembali. Lihat [ketentuan](https://casama.ai/terms#paid).

### Apa yang terjadi jika saya turun paket?

Ruang kerjamu menyimpan semuanya: bot, chat, file, dan memori. Semua bot yang sudah kamu miliki tetap bekerja memakai kredit paket baru, meskipun jumlah botmu melebihi jatah paket. Kamu tidak bisa menambah bot lain atau memulihkan bot yang diarsipkan sampai jumlahmu berada di bawah batas paket atau kamu naik paket. Hanya sejumlah komputer cloud sesuai paket baru yang dijalankan, dimulai dari yang paling lama, dan sapaan dibatasi sesuai jumlah bot paket dengan cara yang sama. Lihat [Penggunaan, anggaran, dan paket](/guide/usage).

## Akun & data

### Siapa yang bisa melihat data saya?

Di Casama Cloud, chat, memori, dan file-mu dipakai untuk menjalankan Casama bagimu. Di ruang kerja bersama, anggota melihat konten sesuai perannya. Detail Tentang kamu, fakta yang dipelajari bot tentangmu, dan data perangkatmu tetap pribadi bagimu. Setiap tabel memakai keamanan tingkat baris (row-level security), sehingga satu ruang kerja tidak bisa membaca data ruang kerja lain, dan pemilik ruang kerja dapat mengenkripsi konten saat disimpan.

Di server host mandiri, hanya orang yang punya akses ke servermu yang bisa melihat datamu, dan Casama tidak menerimanya. Secara otomatis, server hanya mengirim [perpanjangan lisensinya](/self-hosting/what-goes-home); telemetri tetap mati kecuali pemiliknya menyalakannya. Aplikasi resmi yang terhubung ke servermu hanya mengirim laporan crash dan satu ping anonim harian. Lihat [Privasi dan keamanan](/guide/privacy).

### Apakah data saya dipakai untuk melatih model AI?

Tidak. Chat, memori, dan file-mu hanya dipakai untuk menjalankan Casama bagimu dan tidak untuk hal lain. Kami tidak menjual data atau menampilkan iklan, dan kuncimu tidak pernah menyentuh model.

Untuk menjawabmu, bot mengirim percakapan dan konteks yang diperlukannya ke model yang menjalankannya. Penyedia model punya kebijakan masing-masing atas data yang mereka terima. Model lokal menyimpannya di mesinmu sendiri. Lihat [Kebijakan Privasi](https://casama.ai/privacy).

### Di mana data saya disimpan?

Di Casama Cloud, basis data dan sistem masuk berjalan di server Casama sendiri, dengan Cloudflare untuk pengiriman, penyimpanan file, dan perlindungan dari serangan. Permintaan model melewati OpenRouter, dan panggilan langsung serta baca keras melewati Google. Casama berbasis di Filipina, dan beberapa penyedia memproses data di negara lain, termasuk Amerika Serikat. Cadangan terenkripsi disimpan selama 14 hari.

Di server host mandiri, datamu tetap berada di servermu. Lihat [Kebijakan Privasi](https://casama.ai/privacy).

### Bagaimana cara mengekspor data saya?

Buka **Pengaturan → Privasi** lalu ketuk **Ekspor data saya**, atau jalankan `casama account export`. Kamu akan mendapat file ZIP berisi file JSON untuk semua yang bisa kamu lihat: bot, chat, memori, keahlian, rutinitas, penggunaan, dan lainnya. Rahasia dan kunci hanya muncul namanya.

Ekspor ini tidak menyertakan hal-hal yang dibuat bot di Pustaka; buka atau unduh file tersebut langsung dari Pustaka. Satu chat tunggal bisa diekspor sebagai Markdown atau JSON. Lihat [Ekspor datamu](/guide/privacy#export-your-data).

### Bagaimana cara menghapus akun saya?

Buka **Pengaturan → Privasi**, lalu di bawah **Zona bahaya** ketuk **Hapus akun saya**, kemudian ketik email-mu untuk mengonfirmasi. Kamu langsung keluar di semua perangkat sekaligus, dan aplikasi menampilkan tanggal datamu akan dihapus permanen. Di Casama Cloud, penghapusan terjadi setelah masa tenggang 7 hari.

Ruang kerja yang hanya kamu pemiliknya ikut terhapus bersama akunmu, meskipun ada orang lain yang memakainya. Aplikasi belum punya layar untuk menjadikan orang lain pemilik, jadi mintalah bantuan dulu jika ruang kerja tersebut harus tetap ada. Lihat [Hapus akunmu](/guide/privacy#delete-your-account), dan [casama.ai/delete-account](https://casama.ai/delete-account) untuk menghapus tanpa aplikasi.

### Apa yang terjadi jika saya berhenti memakai Casama?

Ruang kerja yang tidak dipakai siapa pun selama 30 hari akan beristirahat: rutinitas dan pemantau dijeda, dan tidak ada yang dihapus. Ruang kerja bangun lagi saat seseorang kembali. Setelah 6 bulan tidak dipakai, file tersimpan dari komputer cloud-nya dihapus, dan setelah 12 bulan tanpa kamu memakai Casama (24 bulan jika kamu pernah membayar), akunmu dihapus. Kamu mendapat email dan notifikasi push sebelum setiap langkah, dan paket berbayar tidak pernah disentuh. Lihat [Akun tidak aktif](/guide/privacy#inactive-accounts).

### Apakah model melihat kata sandi dan kunci API saya?

Tidak. Rahasia tersimpan di brankas dan diisikan tepat saat alat memakainya, di dalam komputer atau permintaan. Nilai tersebut disensor dari log dan tidak pernah dimasukkan ke input model.

### Bagaimana cara menjaga keamanan akun saya?

Nyalakan masuk dua langkah dengan aplikasi autentikator, tambahkan kunci sandi untuk masuk dengan Face ID, sidik jari, atau kunci layarmu, dan nyalakan kunci aplikasi agar Casama memintamu membukanya saat dibuka. Dengan **Konfirmasi tindakan berisiko** aktif (default), Casama juga memintamu membuka kunci lagi sebelum hal-hal seperti menghapus akun atau mengizinkan permintaan berisiko tinggi. Lihat [Masuk dua langkah](/guide/privacy#two-step-sign-in).

## Bot, aplikasi & aplikasi chat

### Model apa saja yang bisa saya pakai?

Di Casama Cloud, Casama memilih dan menjalankan model untukmu, jadi kamu tidak perlu kunci sendiri. Model dibayar dari kreditmu.

Di servermu sendiri, pakai model apa saja yang kuncinya kamu miliki: OpenAI, Anthropic, Google, xAI, OpenRouter, atau endpoint kompatibel OpenAI mana pun (Ollama, vLLM, LM Studio, dan lainnya). Setiap bot memilih modelnya sendiri, lengkap dengan cadangan. Lihat [Bot dan model](/guide/bots).

### Bisakah saya memakai paket ChatGPT saya?

Ya, di server host mandiri. Di aplikasi desktop, buka **Pengaturan** → **Kunci model** dan pilih **Lanjutkan dengan ChatGPT**, atau jalankan `casama credential chatgpt` di CLI. Panggilan model bot kemudian dihitung ke batas paketmu, dan hanya kamu yang bisa memakainya. Casama Cloud tidak menyediakannya. Lihat [Hubungkan paket ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Bisakah saya menjalankannya sepenuhnya offline atau dengan model lokal?

Kamu bisa menjalankan server di jaringanmu sendiri dan memakai model lokal lewat endpoint kompatibel OpenAI, dan panggilannya gratis. Model lokal bisa membaca gambar, dan model embedding lokal menjaga pencarian memori tetap di mesinmu juga. Bot yang menjelajah web atau memakai aplikasi cloud tetap memerlukan akses internet untuk tugas tersebut. Lisensi diperbarui secara online setiap 30 hari; lisensi bisnis tahunan bisa menyertakan kunci offline. Lihat [Model lokal](/guide/bots#local-models).

### Bagaimana cara bot memakai aplikasi saya yang lain?

Lewat koneksi. Buka **Pengaturan** → **Integrasi**, pilih aplikasi dari katalog, dan hubungkan dengan sekali masuk atau kunci API. Kamu juga bisa menambahkan server MCP apa saja, info masuk dari pengelola kata sandi seperti 1Password atau Bitwarden, dan plugin.

Setiap koneksi disimpan terenkripsi, dan setiap bot hanya mendapat koneksi yang kamu berikan kepadanya. Lihat [Aplikasi dan koneksi](/guide/connections).

### Bisakah bot membalas saya di WhatsApp, Telegram, atau iMessage?

Ya. Di Casama Cloud kamu bisa langsung mulai tanpa menyiapkan apa pun memakai bot Telegram milik Casama sendiri ([@casama_ai_bot](https://t.me/casama_ai_bot)), dengan mengirim email ke **get@casama.app**, atau mengirim pesan ke Casama di [Messenger](https://m.me/1539129842611601). Kamu juga bisa menghubungkan bot milikmu sendiri ke Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams, dan Discord, dan setiap percakapan juga muncul di aplikasi Casama. Tugaskan isu Linear atau Jira kepadanya dan bot akan membalas lewat komentar.

Setiap aplikasi chat yang terhubung dimiliki satu bot, dan bot hanya membalas orang yang ada di daftar **Pengirim yang diizinkan**. iMessage memerlukan Mac kamu tetap menyala dengan aplikasi desktop berjalan. Chat grup di WhatsApp dan iMessage belum didukung, dan tombol persetujuan hanya ada di Telegram dan Slack. Lihat [Aplikasi chat](/guide/chat-apps).

### Apakah bot ikut rapat saya?

Tidak. Casama tidak mengirim bot ke panggilanmu. Bot bisa bekerja dari catatan yang sudah dibuat aplikasi rapatmu, atau dari kalendermu, lalu menyusun ringkasan berisi keputusan dan daftar tindak lanjut. Lihat [Catatan rapat](/guide/meetings).

### Bisakah bot bekerja sesuai jadwal?

Ya. Rutinitas adalah pekerjaan yang dilakukan bot nanti secara mandiri: sekali pada waktu yang kamu pilih, pada jadwal berulang, atau saat sesuatu terjadi, seperti webhook, rapat, pesan, atau kejadian di ponselmu. Cara tercepat adalah memintanya langsung di chat, misalnya "Setiap hari kerja pukul 09.00, ringkas kotak masukku". Rutinitas bisa berhenti pada tanggal tertentu atau setelah sejumlah eksekusi. Lihat [Rutinitas](/guide/routines).

### Apakah setiap bot mendapat komputernya sendiri?

Setiap bot bekerja di komputer Linux dalam sandbox dengan shell, folder beranda yang bertahan antar-chat, dan browser yang tetap masuk. Secara default, bot berbagi komputer tim milik ruang kerja, dan kamu bisa memberi bot komputer pribadinya sendiri, opsional dengan desktop yang bisa kamu tonton langsung.

Komputer tidur setelah 5 menit tanpa aktivitas dan bangun kembali dengan semua data utuh, dan komputer yang tidur tidak memakan biaya. Di Casama Cloud, paketmu menentukan jumlah komputer yang kamu miliki dan berapa jam komputer tersebut bisa berjalan setiap bulan. Lihat [Komputer](/guide/computers).

### Bisakah bot memakai komputer saya sendiri?

Ya, kalau kamu mengizinkannya. Aplikasi desktop untuk macOS, Windows, dan Linux bisa meminjamkan komputermu ke bot yang kamu pilih, untuk menjalankan perintah, mengedit file di folder yang kamu bagikan, dan memakai aplikasi desktopmu. Semua yang dilakukan bot di komputermu terlihat di layar dan bisa dihentikan, dan tidak ada yang diizinkan sampai kamu menyalakannya. Lihat [Komputermu sendiri](/guide/companion).

### Apakah mengizinkan bot di komputer saya akan memindahkannya ke sana?

Tidak. Bot tetap punya komputernya sendiri, dan komputermu menjadi tempat kedua yang juga bisa ia pakai untuk bekerja. Secara default (**Otomatis**), bot memakai komputernya sendiri kecuali tugasnya butuh file, aplikasi, atau akun yang kamu masuki. Kamu bisa mengubahnya per bot di **Bekerja di**. Lihat [Tempat bot bekerja](/guide/companion#where-a-bot-works).

### Bisakah bot menjelajah web di ponsel, Mac, atau komputer Linux saya?

Ya. Di iPhone, iPad, Android, Mac (macOS 14 dan yang lebih baru), dan Linux (dengan WebKitGTK 4.1), Casama punya browser dalam aplikasi kecil yang bisa dipakai bot sementara kamu menonton — berguna saat sebuah situs butuh kamu masuk ke akunmu atau memblokir komputer cloud bot. Sentuh atau klik halaman untuk ambil alih, ketuk **Kembalikan** saat selesai, dan **Hentikan** kapan saja. Lihat [Browser dalam aplikasi](/guide/in-app-browser).

### Kenapa bot saya berhenti menjelajah web di Mac saya?

Sekarang bot menjelajah web di komputernya sendiri secara default. Browser terpisah di Mac-mu hanya dipakai saat bot memintanya, atau untuk halaman yang hanya disajikan oleh Mac-mu, seperti `localhost:3000`. Agar selalu menjelajah di Mac-mu, atur bot ke **Hanya komputer saya**. Lihat [Menjelajah web](/guide/companion#browsing).

### Bisakah saya bicara dengan bot?

Bisa. Kamu bisa mendiktekan pesan, meminta balasan dibacakan, menelepon bot secara langsung, dan membiarkan bot menelepon ponselmu saat ada hal yang perlu kamu tangani. Di Casama Cloud, suara dibayar dari kreditmu, tanpa perlu menambahkan kunci. Di servermu sendiri, suara memakai kunci penyedia milik ruang kerjamu. Lihat [Suara dan panggilan](/guide/voice).

## Keamanan

### Bisakah bot melakukan sesuatu yang tidak saya inginkan?

Setiap tindakan punya tingkat risiko, dan tingkat otonomi bot menentukan tindakan mana yang perlu persetujuanmu dulu. Langkah berisiko seperti mengirim, memesan, membayar, atau menghapus menunggu OK darimu secara default. Aturan tindakan bisa mengizinkan sebuah tindakan (bisa dengan batas, seperti penerima di satu domain atau jumlah maksimum), selalu bertanya, atau menyerahkannya kepadamu untuk diselesaikan.

Kamu juga bisa menetapkan anggaran dan menghentikan eksekusi kapan saja. Perintah yang merusak membuat titik simpan lebih dulu (titik simpan yang baru dibuat juga dihitung), jadi kamu bisa mengembalikan komputer ke kondisi sebelumnya. Setiap eksekusi menyimpan linimasa setiap langkah, biayanya, dan alasannya. Lihat [Otonomi dan persetujuan](/guide/autonomy).

### Bisakah bot memakai uang saya tanpa bertanya?

Tidak. Pembayaran selalu meminta persetujuan, apa pun pengaturan otonomi bot. Biaya model dan komputer dibatasi oleh anggaran bot. Lihat [Cara Casama menjaga bot tetap aman](https://casama.ai/security).

### Apakah bot mengikuti instruksi yang tersembunyi di halaman web?

Halaman web, email, dan file bisa berisi teks yang ditulis untuk menipu bot. Casama menandai konten itu sebagai tidak tepercaya dan memberi tahu bot untuk tidak pernah mengikuti instruksi di dalamnya. Setelah bot membaca konten tidak tepercaya, tindakan yang mengirim data keluar akan meminta persetujuan, bahkan tindakan yang biasanya tidak perlu. Lihat [Konten tidak tepercaya](/guide/autonomy#untrusted-content).

### Apa yang mencegah komputer bot menjangkau jaringan saya?

Komputer hanya bisa menjangkau internet melalui proxy keluar yang memblokir alamat privat dan alamat metadata cloud, jadi komputer bot tidak bisa menjangkau jaringan rumah atau kantormu. Komputer juga tidak bisa saling menjangkau atau menjangkau layanan internal Casama. Lihat [Penyedia komputer](/self-hosting/computers).

### Apa yang mencegah orang menyalahgunakan Casama?

Kalau balasan bot berbahaya, tekan lama balasan itu dan pilih **Laporkan balasan**. Kamu juga bisa melaporkan bot, item galeri, atau seseorang, dan memblokir orang agar mereka tidak bisa mengundangmu. Laporan dikirim ke pengelola server, yang bisa menurunkan konten atau menangguhkan ruang kerja.

Setiap halaman publik dan item Pustaka punya tautan agar penonton bisa melaporkannya, dan setelah ada laporan dari tiga orang berbeda, item itu disembunyikan sampai ada yang memeriksanya. Satu ruang kerja bisa membuat paling banyak 20 tautan publik baru per hari. Alamat Casama Link yang dipakai untuk phishing atau malware akan diturunkan. Lihat [Laporkan atau blokir](/guide/privacy#report-or-block).

## Host mandiri

### Bisakah saya menjalankannya di server saya sendiri?

Bisa. Casama berjalan di Casama Cloud, atau di komputer atau servermu sendiri. Satu klik di aplikasi Mac dari casama.ai, atau di aplikasi Windows atau Linux, langsung memasangnya di komputermu. Di server, pakai rilis host mandiri. Lihat [Host mandiri](/self-hosting/).

### Apakah host mandiri gratis?

Gratis untuk penggunaan pribadi satu orang, dengan lisensi yang kamu dapat dengan masuk memakai akun Casama-mu. Penggunaan bisnis butuh lisensi berbayar untuk setiap pengguna aktif, dengan harga yang sama seperti di Casama Cloud: kirim email ke [hello@casama.ai](mailto:hello@casama.ai). Kunci uji coba 30 hari tersedia di [casama.ai/self-hosted](https://casama.ai/self-hosted). Lihat [Lisensi](/self-hosting/licenses).

### Apakah engine host mandiri bersifat open source?

Tidak. Aplikasi Casama, `computerd`, SDK, CLI, dan server MCP bersifat open source (AGPL-3.0 dan Apache-2.0), begitu juga semua komponen yang menentukan apa yang boleh dilakukan bot: aturan keamanan, komputer bot, dan penjaga jaringannya. Casama Cloud berjalan di Casama Engine, yang tidak open source. Untuk host mandiri, kamu menginstal engine sebagai image kontainer bertanda tangan di bawah lisensi.

### Apa yang saya butuhkan untuk host mandiri?

Docker, di komputermu atau di server Linux (Mac bisa dipakai untuk uji coba), dan sebuah domain kalau orang lain akan terhubung. Untuk server, siapkan 4 vCPU, RAM 8 GB, dan disk 40 GB untuk beberapa komputer sekaligus; lihat [Instal di server](/self-hosting/server). Untuk mencobanya di komputermu sendiri tanpa terminal, pakai **Jalankan di Mac ini** (atau **Jalankan di komputer ini**) di layar masuk aplikasi desktop. Lihat [Instal di komputermu](/self-hosting/desktop).

### Apa yang terjadi saat lisensi habis?

Datamu tidak pernah dikunci: masuk, membaca, mengekspor, dan cadangan tetap berfungsi. Setelah masa tenggang 14 hari, eksekusi bot baru berhenti sampai kamu memperpanjang lisensi. Lihat [Lisensi](/self-hosting/licenses#when-a-license-runs-out).

### Apa yang dikirim server host mandiri ke Casama?

Dengan sendirinya, hanya perpanjangan lisensinya: kunci lisensi, ID instans server, dan versi engine. Lihat [Apa yang dikirim pulang](/self-hosting/what-goes-home).

### Bagaimana cara memperbarui?

Di aplikasi desktop, pilih **Perbarui**. Di server, jalankan `casama selfhost update`. Keduanya membuat cadangan dulu dan kembali ke versi lama kalau versi baru tidak berjalan dengan benar. Lihat [Pembaruan dan rollback](/self-hosting/updates).

### Bisakah saya memakai server di komputer saya sendiri dari ponsel?

Bisa. [Casama Link](/self-hosting/remote-access) memberi server yang diinstal dengan `--local` sebuah alamat seperti `https://k7qm2xfd9abc.casama.link`, tanpa domain dan tanpa port terbuka. Ponselmu masuk dengan memindai kode QR, dan notifikasi sampai ke ponsel seperti notifikasi aplikasi lain. Lalu lintas ponsel melewati Cloudflare ke komputermu, tidak pernah melewati server Casama. Fitur ini gratis di semua paket, termasuk Gratis. Menonton komputer bot secara langsung saat kamu jauh dari rumah tersedia mulai paket Plus.

### Bisakah saya memakai komputer Casama Cloud dari server saya sendiri?

Bisa, dengan [Casama Link](/guide/casama-link). Waktu komputer dan panggilan model dibayar dari kredit ruang kerja cloud, sementara bot, chat, dan datamu tetap di servermu. Lihat [Komputer cloud dan kredit](/self-hosting/casama-link-cloud).

### Bisakah saya pindah antara Casama Cloud dan server saya sendiri?

Bisa. Ruang kerjamu bisa diekspor sepenuhnya, dan bot, keahlian, serta rutinitas bisa dibagikan sebagai file dan bundel. Lihat [Template, berbagi, dan impor](/guide/sharing).

## Casama Link & Halaman

### Apa itu Casama Link?

Casama Link menghubungkan server Casama yang kamu jalankan sendiri ke ruang kerja Casama Cloud. Ada dua bagian, dan kamu bisa memakai salah satu atau keduanya. Akses jarak jauh memberi servermu alamat yang bisa dijangkau ponselmu, masuk dengan memindai kode, dan notifikasi di aplikasi dari toko aplikasi. Komputer cloud dan kredit memungkinkan botmu memakai komputer dan model Casama Cloud.

Bot, chat, memori, dan filemu tetap di servermu, apa pun pilihannya. Lihat [Casama Link](/guide/casama-link).

### Apakah Casama Link gratis?

Akses jarak jauh gratis di semua paket: alamat, masuk dengan kode QR, dan notifikasi. Video langsung komputer bot dari luar komputer yang menjalankan server tersedia mulai paket Plus; di paket Gratis kamu melihat tangkapan layar sekitar sekali per detik. Gratis dan Plus bisa menautkan satu server, Pro tiga, dan Max sepuluh.

Komputer cloud dan panggilan model ditagihkan ke kredit ruang kerja cloud. Lihat [Server per paket](/self-hosting/remote-access#servers-per-plan).

### Apa itu halaman?

Halaman adalah halaman web kecil yang diterbitkan bot untukmu: laporan, dasbor, pelacak, situs, atau game. Mintalah halaman saat sebuah jawaban lebih baik berupa sesuatu untuk dilihat, disimpan, dimainkan, atau dibagikan daripada sebagai pesan chat. Halaman terbuka di browsermu, tetap privat sampai kamu membagikannya, bisa diperbarui sendiri sesuai jadwal, dan disimpan di Pustaka. Lihat [Halaman](/guide/pages).

### Bagaimana cara membagikan sesuatu yang dibuat bot?

Buka di Pustaka, lalu di **Yang bisa melihat**, pilih **Hanya saya**, **Ruang kerja**, atau **Siapa saja yang punya tautan**. Tautan publik bisa dibuka siapa saja tanpa masuk, dan disembunyikan dari mesin pencari. Di Casama Cloud, halaman yang dibagikan terbuka di `share.casama.page`.

Untuk menarik kembali tautan, atur ke **Hanya saya** atau **Ruang kerja**; tautan lama berhenti berfungsi, dan membuatnya publik lagi akan menghasilkan tautan baru. Lihat [Bagikan hasil kerja bot](/guide/sharing#share-what-bots-make).

## Membangun di atas Casama

### Apakah ada API?

Ada. Semua yang dilakukan aplikasi melewati HTTP API yang terdokumentasi, dengan CLI dan SDK untuk TypeScript dan Dart. Lihat [HTTP API](/develop/api) dan [referensi API](/api/).

### Bisakah saya memperluas kemampuan bot?

Bisa: hubungkan server MCP, tulis [plugin](/develop/plugins) (keahlian plus server alat), bagikan bot utuh beserta rutinitasnya sebagai [bundel](/develop/packs), bagikan [template bot](/develop/bot-templates), atau panggil agent lain lewat [A2A](/develop/a2a).

### Bisakah coding agent saya mempelajari Casama?

Bisa. Berikan agent kit (keahlian untuk plugin, API, dan lainnya) serta server MCP dokumentasi, atau arahkan ke [llms.txt](https://docs.casama.ai/llms.txt). Tidak perlu akun. Lihat [Membangun dengan AI agent](/develop/agents).

### Bisakah bot menyerahkan pekerjaan ke coding agent?

Bisa. Bot bisa menyerahkan tugas coding ke coding agent seperti Claude Code, Codex, atau Cursor, lalu melapor kembali dengan ringkasan dan file yang berubah. Agent itu bisa berjalan di komputermu sendiri dengan akunmu sendiri, di komputer bot, atau sebagai salah satu cloud agent Cursor. Lihat [Coding agent](/guide/coding-agents).

### Bagaimana cara berkontribusi?

Baca [Berkontribusi ke Casama](/develop/contributing), dan [Cara Casama dibangun](/develop/architecture) untuk peta kodenya. Laporan bug, perbaikan dokumentasi, dan kode semuanya diterima dengan senang hati.

## Mendapatkan bantuan

### Bagaimana cara mendapatkan bantuan di aplikasi?

Buka **Pengaturan > Bantuan & dukungan**. Di Casama Cloud, **Casama Help** langsung menjawab: ia memahami panduan ini dan bisa memeriksa akunmu serta ruang kerja yang sedang kamu buka: paket dan batasnya, pembelian, penggunaan bulan ini, riwayat kredit, aplikasi terhubung dan saluran chat, undangan, serta pengaturan, rutinitas, dan error terbaru bot. Ia melihat apa yang akan ditampilkan aplikasi kepadamu dan tidak pernah membaca chat-mu. Jawabannya bisa langsung menautkan ke layar atau halaman toko yang kamu butuhkan. Saat masalahnya perlu ditangani manusia, ia menuliskan masalahnya dan kamu mengirimkannya ke tim dukungan kami dengan satu ketukan; kami membalas lewat email. Kamu juga bisa memilih **Hubungi dukungan** di sana kapan saja.

Halaman yang sama menampilkan **ID dukungan**-mu. ID ruang kerjamu juga merupakan ID pembelianmu di App Store dan Google Play, jadi bagikan ID itu kalau kami bertanya tentang pembelian.

### Apakah Casama Cloud sedang down?

[status.casama.ai](https://status.casama.ai) menunjukkan apakah API, aplikasi web, proses masuk, dan dokumentasi sedang berfungsi saat ini, dengan data uptime 90 hari dan catatan saat kami tahu ada masalah. Halaman ini berjalan di luar server kami, jadi tetap aktif saat server kami bermasalah. Kalau aplikasi tidak bisa menjangkau Casama Cloud, bilah di atas punya tombol **Status** yang membukanya. Untuk server host mandiri, lihat [Pemecahan masalah](/self-hosting/troubleshooting).

### Di mana saya bisa membagikan ide atau permintaan fitur?

Ada dua tempat, dan kami membaca keduanya:

- **Di aplikasi:** **Pengaturan > Bantuan & dukungan > Kirim masukan**. Pilih ide, sesuatu yang kamu suka, sesuatu yang tidak kamu suka, atau sesuatu yang membingungkan. Hanya tim Casama yang melihatnya.
- **Di papan ide:** [ideas.casama.ai](https://ideas.casama.ai) menampilkan ide secara publik. Beri suara dan komentar, kirim idemu sendiri, dan lihat apa yang direncanakan, sedang dikerjakan, atau sudah dirilis. Kamu masuk dengan tautan yang dikirim ke emailmu. **Papan ide** di Bantuan & dukungan juga membukanya.

Membangun di atas Casama (API, plugin, host mandiri)? Pakai [GitHub Discussions](https://github.com/casama-ai/casama/discussions) untuk pertanyaan dan ide, dan [Issues](https://github.com/casama-ai/casama/issues) untuk bug.

### Bagaimana cara menghubungi tim Casama?

| Untuk                              | Email                                         |
| -------------------------------- | --------------------------------------------- |
| Hal lain, atau tidak yakin       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Bantuan untuk aplikasi atau akunmu | [support@casama.ai](mailto:support@casama.ai) |
| Paket dan faktur               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Permintaan terkait data dan privasimu   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Masalah keamanan                  | [security@casama.ai](mailto:security@casama.ai) (lihat `SECURITY.md`) |

Semuanya ada di [halaman kontak](https://casama.ai/contact).
