# Pembaruan dan rollback

Rilis host mandiri baru keluar bersamaan dengan pembaruan server Casama Cloud, jadi server host mandiri bisa menjalankan apa yang dijalankan Cloud. Setiap rilis mengunci setiap image berdasarkan digest-nya.

## Di aplikasi desktop

Aplikasi memeriksa rilis baru setiap hari. Kalau ada, pilih **Perbarui**. Pembaruan ini:

1. Mencadangkan server.
2. Menarik image baru.
3. Menerapkan migrasi database dan menjalankan versi baru.
4. Menunggu server melaporkan bahwa server sehat.

Kalau pemeriksaan kesehatan gagal, aplikasi kembali ke image yang kamu jalankan sebelumnya.

## Di server

```sh
casama selfhost update
```

Prosesnya sama: cadangan, tarik image, migrasi, jalankan, pemeriksaan kesehatan, dan kembali ke image sebelumnya kalau pemeriksaan gagal. Pengaturanmu di `.env` dan datamu tetap disimpan.

Kalau kamu menginstal secara manual dan tidak memakai CLI, buat cadangan dulu, lalu ekstrak rilis yang lebih baru ke atas folder instalasimu dan jalankan `./install.sh` lagi. Penginstal mempertahankan `.env`. Cara ini tidak kembali ke versi lama dengan sendirinya.

Eksekusi tetap bertahan saat dimulai ulang. Eksekusi yang menunggu persetujuan, kunci, atau pengambilalihan dilanjutkan lagi, dan waktu menunggu tidak dihitung dalam batas waktu eksekusi.

## Setelah pembaruan

- Periksa server dengan `casama selfhost status` dan konsol admin.
- Komputer memakai image komputer baru, beserta file dan info masuknya, saat berikutnya tidur dan bangun atau dimulai ulang.

## Kalau pembaruan di-rollback

Servermu kembali menjalankan versi sebelumnya. Rollback mengembalikan image sebelumnya, bukan database: perubahan database yang sudah dibuat pembaruan tetap ada. Kalau versi sebelumnya tidak bisa berjalan dengan perubahan itu, pulihkan cadangan yang dibuat sebelum pembaruan (di bawah). Baca log, perbaiki apa yang dilaporkan, lalu coba lagi:

```sh
casama selfhost logs migrate api worker
```

Cadangan yang dibuat sebelum pembaruan tetap ada di disk. Untuk mengembalikan datanya juga, lihat [Pulihkan](/self-hosting/operations#restore).

## Versi

Versi berbentuk seperti `2026.11.26-c20edba`: tanggal dan commit asal build-nya. `images.env` di folder instalasimu mencatat versi yang kamu jalankan, sebagai `CASAMA_ENGINE_VERSION`. Rilis terbaru tercantum di `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Terkait

- [Operasional](/self-hosting/operations)
- [Lisensi](/self-hosting/licenses)
- [Pemecahan masalah](/self-hosting/troubleshooting)
