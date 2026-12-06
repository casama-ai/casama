# Memori dan pengetahuan

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Bot mengingat hal penting tentang kamu dan pekerjaanmu, jadi kamu tidak perlu mengulang: sesuatu yang kamu ceritakan ke bot di satu chat bisa diingatnya di chat berikutnya. Pengetahuan berbeda: itu dokumen yang kamu berikan ke bot, seperti file, situs web, atau repositori GitHub, yang dicari dan dikutipnya saat relevan.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Memori | Pengetahuan |
| --- | --- | --- |
| Isinya | Catatan singkat: fakta, preferensi, ringkasan pekerjaan sebelumnya | Dokumenmu, dipecah menjadi beberapa bagian |
| Asalnya | Bot menulisnya selagi kamu chat | Kamu menambahkan sumber; Casama membacanya |
| Cara bot memakainya | Catatan yang paling relevan ada di setiap eksekusi | Bot mencarinya saat pertanyaan membutuhkannya, dan mengutip sumbernya |
| Tempat mengelolanya | **Memori** | **Profil bot** → **Pengetahuan** |

## Yang diingat bot

Setiap bot punya memorinya sendiri; bot tidak pernah membaca memori bot lain. Memori termasuk salah satu jenis berikut:

| Jenis | Artinya |
| --- | --- |
| **Fakta** | Sesuatu yang benar tentang kamu, pekerjaanmu, atau orang-orang yang bekerja denganmu. |
| **Preferensi** | Cara yang kamu sukai dalam mengerjakan sesuatu, seperti gaya tulisan atau format. |
| **Episode** | Ringkasan dari bagian awal percakapan yang panjang. |
| **Ringkasan** | Ringkasan pekerjaan sebelumnya. |

Memori ditulis dengan tiga cara:

- **Setelah setiap eksekusi**, model murah milik bot membaca percakapan terbaru dan menyimpan hingga 10 fakta dan preferensi yang bertahan lama. Obrolan ringan dan permintaan sekali jalan dilewati.
- **Saat kamu meminta**, bot menyimpan memori sendiri ("ingat bahwa saya di America/Chicago"). Menyimpan memori tidak pernah perlu persetujuanmu, apa pun otonomi bot.
- **Saat chat menjadi panjang**, pesan lama diringkas begitu riwayat chat melewati sekitar 16.000 token (atau 70% dari jendela konteks model, jika lebih kecil), dan ringkasannya disimpan sebagai episode.

Memori baru yang isinya hampir sama dengan memori yang ada akan memperbarui memori itu, bukan menambah salinan. Tanpa embedding, hanya duplikat persis yang terdeteksi.

### Cara bot mengingat

Di awal setiap eksekusi, bot mendapat 8 memori yang paling relevan dengan pesanmu, ditambah setiap memori yang disematkan. Casama menemukannya berdasarkan makna sekaligus kecocokan kata.

Pencocokan berdasarkan makna memerlukan embedding. Embedding memakai kunci API OpenAI ruang kerja, atau kunci OpenRouter bersama milik server (seperti di Casama Cloud). Tanpa keduanya, pengingatan hanya mencocokkan kata. Masuk dengan paket ChatGPT tidak menyediakan embedding.

## Lihat dan edit memori

1. Buka chat bot, pilih **Lainnya** (tombol **…**) → **Profil bot**, lalu **Memori**.
2. Setiap memori menampilkan jenisnya. Ketik di kolom pencarian untuk memfilter daftar: setiap kata yang kamu ketik harus cocok, dalam urutan apa pun.
3. Buka menu memori untuk:
   - **Sematkan** atau **Lepas sematan**: memori yang disematkan selalu ada di konteks bot.
   - **Edit**: ubah teksnya. Bot memakai versi baru saat memori itu relevan lagi.
   - **Hapus**: memori hilang untuk selamanya.

### Tambahkan memori sendiri

1. Di layar **Memori**, pilih **Tambah memori** (tombol **+**).
2. Pilih **Fakta** atau **Preferensi** lalu tulis, misalnya "Tahun fiskal kami dimulai bulan April".
3. Pilih **Simpan**.

Memori ini disimpan seperti memori lain yang disimpan bot. Hanya orang yang mengelola bot yang bisa menambahkan memori di sini. Kamu juga bisa memberi tahu bot di chat, atau mengimpor memori (lihat di bawah).

Dari CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Tentang kamu

Memori bot milik satu bot. **Tentang kamu** milikmu, dan dibaca setiap bot yang kamu pakai, di setiap ruang kerja. Buka dari kartu di bagian atas **Pengaturan**.

Foto profilmu juga diatur di sini: ketuk untuk **Ambil foto**, **Pilih foto**, atau **Hapus foto**. Jika kamu masuk dengan Google, foto Google-mu disalin pertama kali, dan **Gunakan foto Google saya** mengembalikannya. Fotomu tampil di avatarmu dan di daftar anggota ruang kerja.

| Kolom | Tempat bot memakainya |
| --- | --- |
| **Bot harus memanggilmu apa?** | Di mana saja. Diisi dari nama masukmu, dan ditanyakan sekali di chat sambutan. |
| **Kata ganti** (opsional) | Di mana saja. |
| **Gaya balasan yang saya sukai** | Di mana saja, misalnya "jawaban singkat, tanpa emoji". |
| **Tentang saya** | Hanya di tempat yang dibagikan (lihat di bawah). |
| **Yang dipelajari bot** | Hanya di tempat yang dibagikan (lihat di bawah). |

Saat bot mempelajari sesuatu tentang kamu di chat (pekerjaan, keluarga, tempat, selera), bot menyimpannya ke Tentang kamu, bukan ke memorinya sendiri yang bisa dilihat orang lain yang memakai bot itu. Chat menampilkan **Tersimpan ke profilmu** dengan **Urungkan**. Fakta tentang pekerjaan, seperti proyek, klien, dan alat, tetap di memori bot. Bot tidak menyimpan soal kesehatan, agama, politik, seksualitas, atau masalah keuangan kecuali kamu memintanya untuk mengingat. Agar bot berhenti menyimpan fakta tentang kamu, matikan **Pelajari tentang saya dari chat**. Kamu bisa menambah, mengedit, menyematkan, dan menghapus fakta sendiri, dan **Impor dari ChatGPT atau Claude** mengisinya dari memori asisten lain.

**Tempat dibagikan:** Tentang saya dan fakta yang dipelajari hanya dipakai di ruang kerja yang anggotanya cuma kamu. Di ruang kerja tim, keduanya mati sampai kamu mengaktifkan **Gunakan yang saya bagikan di …** untuk ruang kerja itu, dan otomatis mati saat orang lain bergabung ke salah satu ruang kerjamu. Hanya kamu yang bisa melihat Tentang kamu. Isinya ada di ekspor datamu dan dihapus bersama akunmu. Selama kamu berada di ruang kerja yang mengaktifkan enkripsi saat disimpan, Tentang kamu dienkripsi dengan kunci milikmu sendiri.

**Situs dewasa:** mati secara bawaan. Aktifkan di Tentang kamu, atau pilih **Izinkan** saat bot bertanya, dan kamu menyatakan bahwa usiamu 18 tahun atau lebih. Bot lalu membuka situs web dewasa saat kamu minta, dan mencantumkan isinya sebagai teks, tanpa gambar. Ini hanya berfungsi saat kamu meminta dari Casama di web, aplikasi desktop, atau unduhan Android langsung (bukan aplikasi App Store, Google Play, atau Mac App Store), dan hanya di chat yang tidak dibaca orang lain. Tidak ada yang melibatkan anak di bawah umur, materi tanpa persetujuan, atau orang pribadi sungguhan, apa pun pengaturannya.

## Impor memori dari ChatGPT atau Claude

Jika ChatGPT atau Claude sudah mengenalmu, bawa pengetahuan itu ke sini.

1. Buka layar **Memori** bot dan pilih tombol impor (**Impor memori dari ChatGPT atau Claude**).
2. **Salin** prompt ke ChatGPT atau Claude, lalu tempel jawabannya di bawah **Jawabannya** dan pilih **Berikutnya**.
3. Casama mengubah jawaban itu menjadi fakta dan preferensi. Hapus centang pada yang salah, lalu pilih **Simpan**.

Hanya orang yang mengelola bot yang bisa mengimpor memori. Lihat [Template, berbagi, dan impor](/guide/sharing) untuk mengimpor agen secara utuh.

## Tempat memori disimpan

Secara bawaan, memori ada di database Casama-mu. Pemilik dan admin ruang kerja bisa menyimpannya di Honcho atau Supermemory, dengan akun milik ruang kerja itu sendiri. Layar memori, ekspor data, dan penghapusan akun tetap bekerja sama saja.

1. Buka **Pengaturan** → **Pengaturan ruang kerja** → **Tempat memori disimpan**.
2. Pilih **Supermemory** atau **Honcho** lalu tempel **Kunci API**.
3. Opsional: untuk Honcho, **Ruang kerja Honcho** (kosongkan untuk memakai yang dibuat untuk ruang kerja Casama ini). Untuk Honcho atau Supermemory host mandiri, **Alamat server**-nya.
4. Aktifkan **Salin memori saat ini** untuk membawa memori setiap bot, termasuk yang disematkan.
5. Pilih **Simpan**. Casama memeriksa koneksinya sebelum menyimpan.

Untuk kembali, buka lembar yang sama dan pilih **Gunakan memori bawaan lagi**. Memori yang tersimpan di penyedia tetap di sana, dan memori bawaan tidak pernah dihapus.

::: warning Penghapusan di Honcho
Honcho tidak bisa menghapus satu pesan saja, jadi menghapus memori di sana hanya menyembunyikannya, bukan menghapusnya. Menghapus akunmu akan menghapus seluruh sesi Honcho setiap bot.
:::

## Tambahkan pengetahuan

Beri bot dokumen untuk dicari, dan bot menjawab berdasarkan dokumen itu serta menyebutkan sumbernya.

1. Buka **Profil bot** → **Pengetahuan**, lalu **Tambah pengetahuan**.
2. Pilih yang ingin ditambahkan:
   - **File**: pilih **Pilih file** lalu pilih file PDF, Word (`.docx`), Markdown, HTML, CSV, atau teks, hingga 50 sekaligus.
   - **Situs web**: masukkan **Alamat situs web**. Casama membaca hingga 50 halaman di situs yang sama.
   - **GitHub**: tempel **Tautan GitHub** ke sebuah repositori. Casama membaca hingga 300 file Markdown, teks, HTML, dan CSV di dalamnya.
3. Pemilik dan admin ruang kerja bisa mengaktifkan **Bagikan ke semua bot di ruang kerja**.
4. Pilih **Tambah**.

Sumber dibaca dalam sekitar satu menit. Masing-masing menampilkan **Menunggu dibaca**, **Membaca…**, jumlah dokumen dan bagiannya, atau alasan tidak bisa dibaca. Pakai **Sinkronkan sekarang** untuk membaca sumber lagi, atau **Hapus** untuk menghapusnya.

PDF dibaca per halaman, dan judul PDF itu sendiri dipakai jika ada. PDF hasil pindaian tidak punya teks untuk dibaca, jadi gagal dengan pesan "This PDF has no text to read, probably because it's a scan", alih-alih ditambahkan dalam keadaan kosong. Unggah versi dengan teks yang bisa dipilih.

Perayapan situs web mengikuti `robots.txt` situs itu dan mengidentifikasi diri sebagai `CasamaBot`. Repositori privat memakai secret `GITHUB_TOKEN` milik ruang kerja (diizinkan untuk `api.github.com`). Lihat [Aplikasi dan koneksi](/guide/connections).

### Cara pengetahuan tetap terbaru

- File yang diunggah dibaca sekali.
- Situs web, repositori, dan sumber koneksi diperbarui setiap 24 jam. Melalui API kamu bisa memilih interval berapa pun dari 1 hingga 168 jam saat menambahkan sumber (`sync_every_hours`).
- Pembaruan hanya membuat ulang embedding untuk bagian yang berubah, dan sumber tanpa perubahan sama sekali tidak ditulis ulang, jadi pembaruan yang sering untuk situs yang jarang berubah hampir tidak memakan biaya.
- Sumber yang gagal dicoba lagi dalam 6 jam. Satu file yang tidak bisa dibaca dilaporkan tanpa menghentikan yang lain.

### Cara bot memakai pengetahuan

Saat pertanyaan membutuhkannya, bot mencari di sumbernya sendiri dan sumber bersama ruang kerja, memakai pencarian makna dan kata yang sama dengan memori. Hasilnya kembali sebagai bagian bernomor beserta dokumennya, lokasinya di dalam dokumen (judul, halaman, atau baris CSV), dan tautan, lalu bot diminta mengutipnya. Di chat, langkah pencarian mencantumkan sumber yang dipakainya.

Semua orang yang bisa chat dengan bot berbagi pengetahuannya, karena sumber milik bot atau ruang kerja, bukan milik perorangan. Hanya pengelola bot yang bisa mengubah sumbernya, dan hanya admin yang bisa mengubah sumber bersama.

## Enkripsi

Jika enkripsi saat disimpan diaktifkan, memori dan bagian pengetahuan dienkripsi sebelum disimpan. Pencarian lalu mencocokkan berdasarkan makna, bukan kata persis di teks terenkripsi. Lihat [Privasi dan keamanan](/guide/privacy).

## Batasan

- **PDF hasil pindaian** tidak bisa dibaca: pengenalan teks (OCR) tidak didukung.
- **Sumber koneksi** (mengindeks apa yang dikembalikan aplikasi terhubung seperti Notion atau Google Drive) hanya bisa lewat API (`POST /v1/knowledge-sources` dengan `kind: connection`). Perubahan di aplikasi itu diambil pada pembaruan berikutnya, tidak langsung.
- Aplikasi tidak bisa mengubah seberapa sering sumber diperbarui, dan intervalnya tidak bisa diubah setelah sumber ditambahkan.
- Aplikasi tidak bisa mengubah batas halaman situs web. Melalui API, `max_pages` bisa sampai 200.
- Honcho dan Supermemory hanya mendeteksi memori yang duplikat persis, bukan yang hampir sama. Memori tidak bisa dipindahkan kembali dari penyedia ke memori bawaan.
- Pencarian di chat menampilkan sumber pada langkah pencarian, bukan sebagai daftar terpisah di bawah balasan.

## Terkait

- [Chat dengan bot](/guide/chat)
- [Template, berbagi, dan impor](/guide/sharing)
- [Privasi dan keamanan](/guide/privacy)
- [Bot dan model](/guide/bots)
