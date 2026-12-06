# Catatan rapat

Casama tidak mengirim bot ke dalam panggilanmu. Sebagai gantinya, bot bekerja dari catatan yang sudah dibuat aplikasi rapatmu, atau dari kalendermu, lalu mengubahnya menjadi ringkasan, keputusan, dan item tindakan yang bisa kamu temukan nanti.

## Hubungkan aplikasi catatan

Hubungkan aplikasi yang merekam atau mentranskrip rapatmu, lalu berikan ke bot. Aplikasi ini ada di [galeri terbuka](https://gallery.casama.ai/#app) dan terhubung dengan satu klik:

| Aplikasi | Yang bisa dibaca bot |
| --- | --- |
| Fireflies | Transkrip dan ringkasan rapat |
| Granola | Catatan dan transkrip rapat |
| Circleback | Catatan rapat dan item tindakan |
| Otter | Transkrip dan ringkasan rapat |
| Fathom | Rekaman, catatan, dan ringkasan |
| tl;dv | Rekaman dan catatan |
| MeetGeek | Rekaman dan ringkasan |
| Krisp | Catatan dan transkrip rapat |
| Plaud | Rekaman, transkrip, dan ringkasan |

1. Buka **Pengaturan** → **Integrasi**, pilih tab **Jelajahi**, lalu cari aplikasimu.
2. Hubungkan dan pilih bot mana yang boleh memakainya. Lihat [Aplikasi dan koneksi](/guide/connections).

Kamu juga bisa langsung meminta bot di chat untuk menghubungkannya; bot akan menampilkan tombol **Hubungkan**.

Tanpa aplikasi catatan, bot tetap bisa bekerja dari acara di kalendermu dan dari catatan yang kamu kirim.

## Arsipkan catatan hari itu setiap malam

Ide rutinitas **Catatan rapat** melakukannya untukmu setiap hari kerja pukul 18.00:

- Rutinitas ini mengumpulkan catatan hari itu dari aplikasi catatan yang terhubung, atau dari acara kalender hari ini dan apa pun yang kamu kirim ke bot.
- Untuk setiap rapat, rutinitas ini menulis ringkasan tiga baris, keputusan, dan item tindakan beserta penanggung jawab dan tanggalnya.
- Rutinitas ini menyimpan satu file Markdown per rapat di folder tim, `shared/meetings/`, dan menautkannya di balasannya.
- Rutinitas ini bertanya padamu sebelum mengirim apa pun kepada siapa pun.

Untuk mengaturnya:

1. Buka chat bot, buka menu **Lainnya** dan ketuk **Profil bot**, lalu **Rutinitas**.
2. Ketuk **Rutinitas baru**, lalu **Catatan rapat** di bawah **Ide**.
3. Ubah instruksi atau waktunya jika mau, lalu ketuk **Buat**.

Lihat [Rutinitas](/guide/routines) untuk mengedit, menjeda, dan mengakhiri rutinitas.

## Tepat setelah setiap rapat

Rutinitas rapat juga bisa berjalan pada waktu tertentu setelah setiap rapat berakhir, seperti "5 menit setelah setiap standup selesai", jadi catatannya siap selagi rapat masih segar di ingatan.

Di aplikasi, rutinitas **Rapat** dihitung dari awal rapat (hingga **15 mnt** setelahnya). Untuk menghitung dari akhir, buat rutinitas melalui [API](/develop/api) dengan `anchor: "end"` pada pemicu kalendernya:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Kirim ke `POST /v1/routines`. `offset_minutes` dihitung dari akhir, jadi `5` berarti lima menit setelah rapat berakhir. Filter kalender lainnya bekerja seperti di aplikasi. Lihat [Pemicu rapat](/guide/routines#meeting-triggers).

## Batasan

- Casama tidak punya bot rapat yang ikut panggilan dan merekamnya. Pakai aplikasi catatan untuk itu.
- Menghitung dari akhir rapat hanya bisa diatur lewat API; aplikasi belum menawarkannya.
- Koneksi aplikasi catatan mengikuti dokumentasi publik setiap vendor dan belum semuanya dicoba dengan akun sungguhan.

## Terkait

- [Rutinitas](/guide/routines)
- [Aplikasi dan koneksi](/guide/connections)
- [Komputer](/guide/computers)
- [Pustaka](/guide/library)
