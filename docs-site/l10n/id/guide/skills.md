# Keahlian

Keahlian adalah serangkaian instruksi yang dimuat bot saat tugas membutuhkannya, seperti gaya penulisan laporan milikmu atau langkah-langkah merapikan spreadsheet. Keahlian menjaga instruksi tetap bot tetap singkat: bot selalu tahu keahlian apa yang dimilikinya, dan hanya membaca teks lengkapnya saat membutuhkannya.

## Cara kerja keahlian

Di setiap eksekusi, bot melihat nama dan deskripsi satu baris dari setiap keahlian aktif yang bisa dipakainya. Saat tugas cocok dengan sebuah deskripsi, bot memuat instruksi lengkap keahlian itu. Chat menampilkannya sebagai **Memuat keahlian …**. File apa pun yang menyertai keahlian disalin ke `~/skills/<name>/` di komputer bot, jadi skripnya bisa berjalan di sana.

Keahlian bisa milik seluruh ruang kerja, sehingga setiap bot bisa memakainya, atau milik satu bot.

Kamu juga bisa memastikan bot memakai sebuah keahlian: ketik `/` di kolom pesan lalu pilih keahliannya. Lihat [Chat dengan bot](/guide/chat).

## Format keahlian

Casama memakai tata letak terbuka Agent Skills, jadi keahlian yang ditulis untuk aplikasi lain yang membacanya juga berfungsi di sini. Keahlian adalah folder berisi file `SKILL.md` dan, opsional, file lain:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` diawali front matter, lalu instruksinya dalam Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Kolom atau aturan | Ketentuan |
| --- | --- |
| `name` | Huruf kecil, angka, `-` dan `_`, diawali huruf atau angka, hingga 63 karakter. |
| `description` | Satu baris. Bot membacanya untuk memutuskan kapan keahlian berlaku, jadi sebutkan kapan harus dipakai. |
| File tambahan | Hingga 60 file, masing-masing 1 MB dan total 5 MB. |
| Skrip | Hanya berjalan di komputer bot, tidak pernah di server. |

## Buat keahlian

1. Buka **Pengaturan** → **Keahlian** lalu pilih **Keahlian baru**.
2. Isi **Nama (huruf kecil, tanda hubung)**, **Deskripsi satu baris**, dan **Instruksi (Markdown)**.
3. Pilih **Simpan**.

Keahlian yang dibuat di sini milik seluruh ruang kerja. Gunakan tombol di sebelah keahlian untuk mematikannya bagi semua bot tanpa menghapusnya. Untuk mengubah atau menghapus keahlian, pilih keahliannya, lalu **Simpan** atau **Hapus keahlian**.

Kamu juga bisa mengajarkan keahlian ke bot dengan mengerjakan tugasnya sekali sambil ditonton bot. Lihat [Ajari dengan menunjukkan](/guide/teach).

## Pasang dari katalog

Casama menyertakan katalog keahlian siap pakai dalam tujuh kategori: Kerja (catatan rapat, persiapan rapat, laporan mingguan, draf email, triase kotak masuk, memo keputusan, ringkasan harian, spesifikasi fitur, PDF, Word, dan PowerPoint), Menulis (koreksi tulisan, penulisan ulang nada, postingan media sosial, kerangka artikel), Riset (ringkasan riset, perbandingan, cek fakta, ringkasan dokumen, pemeriksaan ulang klaim, ringkasan kompetitor), Data (pembersihan CSV dengan skrip pembersih, rumus spreadsheet, grafik, Excel, dasbor HTML), Uang (tinjauan anggaran, pemeriksaan tagihan), Bangun (tinjauan kode, laporan bug, SQL, pemeriksaan aplikasi web, debugging sistematis), dan Kehidupan (perjalanan, makanan, hadiah, olahraga, mengajarkan suatu topik).

Katalog berasal dari [galeri terbuka](https://gallery.casama.ai/#skill), jadi keahlian baru dan yang diperbarui tersedia tanpa pembaruan aplikasi, dan siapa saja bisa mengusulkannya lewat pull request. Saat galeri tidak bisa dijangkau, salinan bawaan Casama yang ditampilkan.

1. Buka **Pengaturan** → **Keahlian** lalu pilih **Katalog keahlian**. Katalog terbuka sebagai halaman tersendiri.
2. Cari, atau filter berdasarkan kategori. Pilih keahlian untuk membaca instruksi lengkapnya.
3. Pilih **Pasang**, lalu pilih **Seluruh ruang kerja** atau satu bot. Jika belum ada bot, keahlian langsung dipasang untuk seluruh ruang kerja. Keahlian yang terpasang menampilkan tanda centang.

Pemilik dan admin ruang kerja bisa memasang untuk seluruh ruang kerja. Orang yang mengelola bot bisa memasang untuk bot itu.

## Impor dari GitHub

1. Buka **Pengaturan** → **Keahlian** lalu pilih **Impor dari GitHub**.
2. Tempel tautan ke folder yang berisi `SKILL.md`, lalu pilih **Pratinjau**.
3. Tinjau `SKILL.md` dan setiap file di folder. File biner ditandai sebagai biner.
4. Di bawah **Pasang untuk**, pilih **Seluruh ruang kerja** atau satu bot, lalu pilih **Pasang**.

Casama memasang persis commit yang kamu pratinjau, jadi perubahan yang di-push setelah tinjauanmu tidak pernah ikut masuk diam-diam. Keahlian diberi label repositorinya.

Repositori privat memerlukan secret ruang kerja bernama `GITHUB_TOKEN` yang diizinkan untuk `api.github.com`. Lihat [Aplikasi dan koneksi](/guide/connections).

### Perbarui keahlian GitHub

1. Di **Pengaturan** → **Keahlian**, pilih **Periksa pembaruan** pada keahlian.
2. Jika ada commit yang lebih baru, tinjau perubahan baris demi baris pada `SKILL.md` dan file yang **Ditambahkan**, **Diubah**, dan **Dihapus**.
3. Pilih **Perbarui**. Jika tidak, kamu melihat **Sudah terbaru.**

## Keahlian yang ditulis bot

Bot bisa menyimpan keahlian untuk dirinya sendiri, misalnya setelah kamu memandunya mengerjakan tugas, dan menyempurnakan keahlian yang disimpannya. Keahlian yang disimpan bot milik bot itu dan menampilkan **Disimpan oleh bot**.

- Bot hanya bisa mengubah keahliannya sendiri. Keahlian ruang kerja hanya bisa diubah admin.
- Menyimpan atau mengubah keahlian adalah tindakan berisiko sedang. Saat memerlukan persetujuanmu (lihat [Otonomi dan persetujuan](/guide/autonomy)), kartu persetujuan menampilkan seluruh `SKILL.md` untuk keahlian baru, atau diff baris demi baris untuk perubahan.

## Ide keahlian dari pekerjaan bot sendiri

Bot juga belajar dari jalannya eksekusi mereka dan menyarankan keahlian untuk kamu setujui.

- **Keahlian baru.** Saat bot berhasil mengerjakan tugas memakai setidaknya dua alat tanpa keahlian, dan sudah berhasil mengerjakan tugas serupa setidaknya dua kali sebelumnya, bot menuliskan keahlian dari hingga empat eksekusi itu: nama, deskripsi, langkah-langkah, dan alat yang dipakainya. Bot menyarankan setiap ide sekali saja.
- **Keahlian yang lebih baik.** Saat eksekusi yang memakai keahlian gagal, kamu mengoreksi bot di pesan berikutnya ("bukan…", "sebenarnya…", "itu salah"), atau kamu bereaksi pada balasannya dengan 👎, 😢, atau emoji tidak senang lainnya, bot menulis ulang keahlian itu dan menyebutkan apa yang berubah. 👍 atau ❤️ pada balasan berarti berhasil, jadi "bukan" setelahnya tidak dianggap sebagai koreksi atas balasan itu.

Untuk meninjau ide:

1. Kamu mendapat notifikasi. Ketuk **Perlu kamu** di bagian atas **Chat**. Ide tampil sebagai kartu, misalnya "Anna menyarankan keahlian: weekly-report" atau "Anna menyarankan perbaikan weekly-report".
2. Baca langkah-langkahnya, alat yang dipakainya (**Memakai**), atau perubahan baris demi baris.
3. Pilih **Simpan keahlian** atau **Terapkan perubahan**, atau **Tutup**.

Ide menunggu pemilik bot. Untuk menerapkannya tanpa bertanya, tambahkan aturan tindakan yang mengizinkan `skills.create` atau `skills.update` milik bot. Lihat [Otonomi dan persetujuan](/guide/autonomy).

Keahlian dari plugin tidak pernah diubah dengan cara ini.

## Lihat performa keahlian

Di **Pengaturan** → **Keahlian**, pilih **Performa** pada keahlian untuk melihat berapa kali dipakai, seberapa sering berhasil, kegagalan, koreksi, masalah terakhir, dan **Versi sebelumnya**. Setiap perubahan pada keahlian, oleh orang maupun bot, menyimpan teks lamanya.

## Keahlian sebagai file

Setiap keahlian (dan rutinitas) bisa diekspor sebagai file Markdown, diedit di mana saja lalu diimpor kembali, atau disinkronkan dengan repositori GitHub. Lihat [File ruang kerja](/develop/workspace-files).

## Batasan

- Ide keahlian muncul di bawah **Perlu kamu** dan sebagai notifikasi, bukan sebagai kartu di chat.
- Pembelajaran hanya menghitung eksekusi sejak fitur ini tersedia di servermu; riwayat lama tidak dihitung.
- Eksekusi di chat grup tidak menghasilkan ide keahlian.
- Tanpa embedding (kunci API OpenAI, atau kunci OpenRouter bersama milik server), eksekusi serupa hanya dicocokkan berdasarkan kata yang sama.
- Keahlian dari plugin dikelola bersama plugin-nya. Lihat [Plugin](/develop/plugins).

## Terkait

- [Chat dengan bot](/guide/chat)
- [Ajari dengan menunjukkan](/guide/teach)
- [File ruang kerja](/develop/workspace-files)
- [Plugin](/develop/plugins)
- [Otonomi dan persetujuan](/guide/autonomy)
