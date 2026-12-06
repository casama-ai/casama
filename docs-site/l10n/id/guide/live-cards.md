# Kartu live: cuaca, harga, dan lainnya

Tanyakan ke bot soal cuaca, harga, kurs, atau jam di suatu tempat, dan bot menjawab dengan **kartu berisi data nyata** plus satu kalimat, bukan paragraf yang dirangkai dari hasil pencarian. Setiap kartu menyebutkan dari mana dan kapan angkanya diambil, dan terus diperbarui selama kamu melihatnya.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Yang ditampilkan bot sebagai kartu

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Tanyakan soal | Yang kamu dapat |
|---|---|
| Cuaca sekarang, hari ini, besok, hari tertentu, atau minggu ini | Kartu cuaca dengan kondisi langit saat ini, jam-jam ke depan, peluang hujan, angin, UV, dan matahari terbenam; beralih antara Sekarang, Hari ini, Besok, dan 7 hari |
| Kualitas udara, matahari terbit dan terbenam, bulan | Kualitas udara dengan kategori dan polutannya; kartu matahari dan bulan dengan golden hour dan fase bulan |
| Peringatan cuaca (AS) | Peringatan yang berlaku, beserta apa yang harus dilakukan |
| Saham, indeks, atau koin (AAPL, PSEi, Bitcoin) | Kartu harga dengan grafik yang bisa kamu geser, rentang dari 1 hari sampai 5 tahun, rentang harian dan tahunan; beberapa sekaligus menjadi daftar pantauan |
| Penggerak pasar, pasar hari ini | Kenaikan teratas, penurunan teratas, dan paling aktif; indeks utama, emas, minyak, dan bitcoin |
| Tukar uang (USD ke PHP) | Konverter yang bisa kamu ketik dan tukar arahnya, dengan tren 30 hari |
| Jam di tempat lain, atau waktu rapat lintas zona | Jam dunia yang terus berdetak |
| Hari libur nasional | Yang berikutnya, dengan akhir pekan panjang ditandai |
| Gempa bumi, topan, dan badai | Peta dan daftar, yang terdekat lebih dulu |
| Kata, orang, tempat, atau benda | Kartu kamus (dengan pelafalan) atau ringkasan ensiklopedia |
| Buku | Sampul, penulis, tahun, dan ratingnya |
| Harga penerbangan di tanggal tertentu ("penerbangan termurah Manila ke Tokyo 12–19 Maret") | Kartu tarif dengan harga nyata, maskapai, jam, dan transit; deretan hari di sekitar tanggalmu; urutkan dan filter (termurah, tercepat, langsung, waktu keberangkatan, maskapai, termasuk bagasi); ketuk tarif untuk melihat setiap penerbangan dan transitnya; **Pesan** membuka halaman pemesanan |
| Hari termurah untuk terbang ("kapan paling murah ke Tokyo di bulan Maret?") | Kalender bulan itu dengan harga termurah untuk setiap hari, ditandai rendah, biasa, atau tinggi; ketuk satu hari untuk melihat tarifnya |
| Mau ke mana ("dari Manila bisa terbang ke mana dengan di bawah ₱8.000 di bulan Maret?", "tempat termurah di Jepang") | Peta dan daftar tempat termurah, satu tarif per kota; ketuk tempat untuk melihat tanggalnya |
| Satu opsi secara lengkap ("ceritakan soal yang kedua") | Setiap penerbangan, transit di antaranya, bagasi, dan apa pun yang perlu diperiksa dua kali |
| Pesan sekarang atau tunggu ("apakah ini harga bagus untuk Manila ke Tokyo di bulan Maret?") | Kartu tren harga: tarif termurah saat ini, rentang harga biasa Google Flights untuk perjalanan itu beserta posisi harga hari ini di dalamnya, dan bagaimana harganya bergerak. Ini dihitung sebagai satu pencarian Google Flights |
| Pantauan hargamu ("bagaimana pantauan hargaku?") | Setiap perjalanan, hotel, atau produk yang dipantau dengan harganya sekarang, pergerakannya, targetnya, dan kapan berakhir |
| Tempat menginap ("hotel di Shinjuku 12 sampai 15 Maret di bawah ₱8.000") | Kartu penginapan dengan harga nyata dari banyak situs pemesanan: foto, bintang, rating tamu, jarak, situs termurah dan ketentuannya; urutkan dan filter (termurah, rating tertinggi, terdekat, pembatalan gratis, sarapan), peta dengan pin harga, dan bandingkan hingga empat berdampingan |
| Satu hotel ("berapa harga Hotel Gracery, 12 sampai 15 Maret?", "ceritakan soal yang kedua") | Harga dari setiap situs pemesanan beserta ketentuannya (pembatalan gratis, sarapan, bayar di hotel), fasilitas, dan peta. Minta foto, ulasan, atau apa yang ada di sekitarnya, dan halaman Google-nya ditambahkan, yang dihitung sebagai satu pencarian Google |
| Kapan sebaiknya pergi ("kapan Tokyo paling murah?") | Harga hotel per bulan untuk bintang 3, 4, dan 5, dengan bulan termurah ditandai. Ini perkiraan, bukan harga langsung |
| Barang untuk dibeli ("earbud nirkabel di bawah ₱2.000") | Kartu produk dari toko-toko di negaramu: gambar, harga, diskon jika ada, rating, dan toko; urutkan dan filter berdasarkan toko; bandingkan hingga empat |
| Di mana paling murah ("yang ketiga paling murah di mana?") | Satu produk dengan harga, ongkos kirim, dan total di setiap toko, dari yang terendah, beserta penjelasan produknya dan kata pembeli |
| Memesan penginapan atau membeli sesuatu ("pesan yang kedua", atau **Pesankan untuk saya** di kartu hotel, **Belikan untuk saya** di kartu produk) | Sebelum ada yang dibayar, kartu **Periksa sebelum saya membayar** menampilkan apa yang dibeli, penjual, tanggal atau jumlah, dan totalnya. Tidak ada yang dibayar sampai kamu mengetuk **Konfirmasi**; **Ubah** atau **Batal** menghentikannya. Lalu bot melakukan pemesanan atau pembelian di browsernya |
| Pemesanan atau pesanan yang dibuatnya, atau email konfirmasi yang dibacanya | Kartu **Pemesananmu** (situs, check-in dan check-out, nomor konfirmasi untuk disalin, jumlah yang dibayar) atau kartu pesanan dengan nomornya dan statusnya: dipesan, dikirim, sedang diantar, terkirim |
| Nomor pelacakan paket | Posisi paket, dari DHL atau layanan pelacakan jika server memilikinya; jika tidak, tombol **Lacak di …** untuk halaman milik kurir, yang juga bisa dibuka bot di browser komputernya dan dibacakan untukmu |
| Skor dan klasemen (NBA, EPL, LaLiga, F1, dan lainnya) | Pertandingan hari ini dengan skor langsung, atau klasemennya |
| Tautan resep, produk, film, atau acara | Kartu dari data halaman itu sendiri: bahan resep yang asli menyesuaikan jumlah porsi yang kamu pilih |

Bot juga membuat kartu dari yang mereka ketahui atau temukan: resep, perbandingan, kelebihan dan kekurangan, langkah, linimasa, kalkulator pinjaman, tabungan, tip, dan satuan, dadu dan pemilih acak, terjemahan, kontak, kuis, label gizi, dan hitung mundur. Kartu itu bertuliskan **Ditulis oleh bot; mungkin keliru** kecuali menyebutkan sumbernya.

Minta **ringkasan pagi** atau **perjalanan sekilas** dan beberapa kartu tampil bersama dalam satu grid. Ringkasan pagi harianmu dimulai dengan satu grid seperti itu.

Jika kamu menyebut situs tertentu atau meminta bot memakai browsermu sendiri (misalnya "lewat Google Flights" atau "buka di browser saya"), bot memakai yang kamu minta, bukan menggantinya dengan kartu live.

## Yang bisa kamu lakukan dengan kartu

- **Muat ulang:** kartu di layar diperbarui sendiri (cuaca setiap setengah jam, harga setiap menit selama pasar buka). Ketuk tombol muat ulang untuk data terbaru sekarang. Ini tidak memakai bot atau kreditmu.
- **Tampilan lain:** ketuk Hari ini, Besok, atau 7 hari di kartu cuaca, atau 1D sampai 5Y di kartu harga.
- **Menu ⋯:** sematkan kartu ke widget-mu (di sana kartu terus diperbarui sendiri), salin sebagai teks, bagikan sebagai gambar, atau laporkan data yang salah.

**Tarif penerbangan** diambil dari Kiwi.com lebih dulu, lalu dari Google Flights jika Kiwi tidak punya hasil. Pencarian Kiwi gratis. Di Casama Cloud, pencarian Google Flights yang menemukan tarif memakan **kredit $0,05** dan tampil di penggunaan balasan; setiap paket punya jatah beberapa per hari (Gratis 3, Plus 20, Pro 50, Max 100). Tarif diperiksa lagi di situs pemesanan sebelum kamu membayar, dan Casama tidak menjual tiket.

Menjelajahi kartu penerbangan tidak perlu menunggu bot. Ketuk hari lain di deretan hari pada kartu tarif, hari atau tanda panah di kalender, atau tempat di kartu peta, dan aplikasi langsung bertanya ke server. Gratis dan hanya butuh sekitar satu detik. Ini selalu memakai Kiwi.com, tidak pernah Google Flights. **Buka di chat** di lembar itu meminta bot melakukan pencarian tersebut, jadi kamu mendapat kartu tarif yang bisa dipantau.

Kalender berlaku untuk sekali jalan, atau pulang-pergi dengan durasi tetap ("selama 5 malam"): harga setiap hari adalah harga untuk berangkat hari itu. Harga di kalender disimpan hingga 6 jam; tarif hari itu sendiri selalu baru.

Penjelajahan bisa untuk "ke mana saja" (kamu bisa bilang hanya luar negeri atau hanya dalam negeri, dan menyebut anggaran) atau untuk satu negara. Kawasan seperti "Eropa" tidak didukung.

Tarif bisa membawa peringatan: **Tiket terpisah** (maskapai berbeda dalam satu arah pada tarif Kiwi.com, jadi sambungan yang terlewat mungkin tidak ditanggung; minta "tanpa tiket terpisah" untuk mengecualikannya), transit menginap, pindah bandara, dan transit kurang dari satu jam atau lebih dari 8 jam.

Saat kamu meminta penerbangan tanpa menyebut tujuan atau waktu, bot menampilkan formulir singkat: tempat dengan pencarian bandara (atau **Ke mana saja**), tanggal atau **Sebulan penuh**, penumpang, dan kelas kabin. **Edit pencarian** di kartu penerbangan mana pun membuka formulir yang sama yang sudah terisi. Kamu juga bisa meminta anggaran, hanya atau tanpa maskapai tertentu, jam berangkat, harga sudah termasuk bagasi tercatat, atau durasi perjalanan maksimal.

Jika Google Flights yang menjawab, kartu tarif juga menampilkan riwayat harga Google untuk rute itu sebagai grafik kecil.

**Paket kiriman** untuk nomor DHL dicari dengan layanan milik DHL sendiri, yang gratis. Untuk kurir lain, Casama Cloud bertanya ke layanan pelacakan: pencarian yang menemukan paket memakan **kredit $0,02**, yang tidak menemukan apa-apa gratis, dan bertanya lagi dalam satu jam atau memuat ulang kartu tidak dikenai biaya. Setiap paket langganan punya jatah beberapa pencarian berbayar per hari (Gratis 3, Plus 15, Pro 40, Max 80). Jika itu tidak tersedia, kartu menautkan ke halaman pelacakan milik kurir.

**Pantau harga:** ketuk **Pantau harga** di kartu tarif, di kartu satu hotel, atau di kartu satu produk, atau minta bot memantaunya. Kamu bisa menetapkan harga yang ditunggu, atau mengosongkannya untuk penurunan besar apa pun (10% atau lebih). Casama memeriksa perjalanan itu setiap beberapa jam, gratis, dan mengirimimu notifikasi saat harganya turun, paling banyak sekali sehari. Pantauan berhenti setelah tanggal keberangkatan atau dalam 60 hari; hentikan lebih awal di kartu atau di **Pengaturan > Kartu**. Hotel dan produk diperiksa dua kali sehari. Produk dipantau di Shopify, atau di halaman toko itu sendiri; jika halaman itu tidak bisa dibaca, kartu menyebutkan bahwa produk tidak bisa dipantau. Satu ruang kerja bisa memantau 10 harga sekaligus. Baris pantauan di kartu dan kartu pantauan menunjukkan pergerakan tarif sejak kamu mulai memantau. Setiap orang hanya melihat pantauannya sendiri, juga di chat bersama.

Beberapa tautan pemesanan mungkin tautan afiliasi. Jika demikian, kartu menyebutkan bahwa Casama mungkin mendapat komisi; harga yang kamu bayar tetap sama.

Harga dari pasar saham tertunda sekitar 15 menit, dan kartu menyebutkannya. Tidak ada isi kartu yang merupakan nasihat keuangan, dan tidak ada kartu yang membeli atau menjual apa pun.

## Kota asal dan satuan

Buka **Pengaturan > Kartu**:

- **Kota asal** dipakai saat kamu bertanya tanpa menyebut tempat ("apakah nanti hujan?"). Yang disimpan hanya kota, tidak pernah alamatmu. Tanpa kota asal, bot memakai kota utama di zona waktumu.
- **Satuan** untuk suhu, angin, hujan, dan jarak. Sampai kamu memilih, satuan mengikuti zona waktumu.
- **Merah berarti naik** menampilkan harga yang naik dengan warna merah, seperti di pasar Tiongkok, Jepang, dan Korea.
- **Sumber data** mencantumkan layanan di balik kartu, beserta kreditnya.

## Privasi

Saat kartu dibuat atau dimuat ulang, layanan data hanya menerima apa yang dicari: tempat yang dibulatkan hingga sekitar satu kilometer, kode saham, mata uang, kata, perjalanan (tempat, tanggal, jumlah penumpang), penginapan (tempat, tanggal, tamu), atau barang yang kamu cari beserta negaramu. Layanan itu tidak pernah menerima nama, akun, atau chat-mu. Lihat [Privasi dan keamanan](/guide/privacy).

## Host mandiri

Kartu live berfungsi tanpa kunci: cuaca, kurs, kripto, gempa bumi, badai, hari libur, dan referensi berasal dari layanan publik gratis. Server yang menagih pengguna perlu kunci sendiri untuk beberapa di antaranya, karena sebagian layanan gratis hanya untuk penggunaan nonkomersial. Lihat `LIVE_*` di `.env.example`.

Tarif penerbangan berfungsi tanpa kunci melalui server MCP Kiwi.com. Untuk menambahkan Google Flights, atur `LIVE_SERPAPI_KEY` (kunci SerpApi) dan jaga `LIVE_SERPAPI_MONTHLY_CAP` di bawah paket SerpApi-mu; `LIVE_FARES=off` mematikan tarif. Pantauan harga tidak butuh apa-apa lagi; hanya memakai Kiwi.com. Untuk mendapat penghasilan dari pemesanan, atur `LIVE_FARES_AFFILIATE_URL` ke tautan jaringan afiliasimu dengan `{url}` di posisi halaman pemesanan (`LIVE_FARES_AFFILIATE_HOSTS` mencantumkan situs pemesanan yang berlaku, bawaan `kiwi.com`). Untuk tombol **Compare on Aviasales** di bawah setiap kartu tarif, atur `LIVE_FARES_COMPARE_URL` ke tautan afiliasimu dengan `{url}` di posisi halaman pencarian Aviasales, misalnya tautan Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Harga hotel berfungsi tanpa kunci melalui server MCP trivago, dan harga produk melalui katalog Shopify. Dengan `LIVE_SERPAPI_KEY` diatur, Google Hotels menjawab saat trivago tidak bisa, dan Google Shopping menjawab pencarian produk lebih dulu (ini satu-satunya sumber yang punya semua toko di suatu negara); setiap pencarian Google dihitung terhadap `LIVE_SERPAPI_MONTHLY_CAP` dan, di server yang menagih, memakan kredit ruang kerja seperti pencarian Google Flights. `LIVE_STAYS=off` dan `LIVE_PRODUCTS=off` mematikannya; `LIVE_STAYS_ORDER` dan `LIVE_PRODUCTS_ORDER` mengatur urutannya (`trivago`, `google`, `shopify`). Shopify menanyakan siapa yang memanggil: `LIVE_SHOPIFY_PROFILE_URL` menyebut file publik yang menjelaskannya (bawaannya milik Casama). Pantauan harga hotel dan produk hanya memakai sumber gratis. Untuk mendapat penghasilan dari tautan, atur `LIVE_STAYS_COMPARE_URL` (tautan **Compare on Booking.com**, tautan afiliasi dengan `{url}`) atau `LIVE_PRODUCTS_AFFILIATE` (tautan toko per host, sebagai JSON); kartu yang memakainya akan menyebutkannya.

Kalender, kartu tempat, deretan hari, dan ketukan di dalamnya membutuhkan Kiwi.com (bawaan). Server yang diatur ke `LIVE_FARES_ORDER=serpapi` hanya menyimpan kartu tarif dan detailnya. Tidak ada yang baru untuk dikonfigurasi.

Pelacakan paket berfungsi tanpa kunci: kartu menautkan ke halaman pelacakan kurir. Untuk status langsung, atur `LIVE_DHL_KEY` (Shipment Tracking API gratis dari DHL di developer.dhl.com, 250 panggilan sehari, untuk nomor DHL), `LIVE_SHIP24_KEY` (Ship24, kurir apa pun; paket gratisnya 100 panggilan sebulan, jadi jaga `LIVE_SHIP24_MONTHLY_CAP` di bawah paketmu) atau `LIVE_17TRACK_KEY` (17TRACK, berbayar, kurir apa pun). Bot juga bisa menawarkan server MCP pelacakan gratis dari AfterShip untuk penggunaan pribadi.
