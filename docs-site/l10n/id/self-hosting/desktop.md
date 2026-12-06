# Instal di komputermu

Aplikasi desktop Casama bisa menjalankan server di komputermu sendiri dengan sekali klik. Kamu tidak perlu terminal. Lisensi pribadi gratis untuk penggunaan pribadi satu orang; penggunaan untuk kerja memerlukan [lisensi bisnis](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Aplikasi mana yang bisa melakukan ini

| Aplikasi | Jalankan di komputer ini |
| --- | --- |
| Mac, diunduh dari [casama.ai/download](https://casama.ai/download) | Ya |
| Aplikasi desktop Windows | Ya |
| Aplikasi desktop Linux | Ya |
| Mac App Store | Tidak |
| iPhone, iPad, Android, web | Tidak. Aplikasi ini terhubung ke servermu, lihat [Pakai servermu di ponsel](/self-hosting/remote-access) |

## Yang kamu perlukan

- **Docker.** Docker Desktop di Mac atau Windows (Windows memakai WSL 2), atau Docker dengan Compose v2 di Linux. Aplikasi membantumu menginstalnya.
- **Ruang disk kosong sekitar 10 GB.** Unduhan pertama sekitar 2,5 GB; dengan hasil ekstraknya, image memakan sekitar 10 GB. File bot-botmu akan bertambah seiring waktu.
- **Memori 8 GB atau lebih.** Siapkan sekitar 2 GB untuk setiap komputer yang sedang berjalan.
- **Akun Casama**, untuk lisensi pribadimu yang gratis.
- **Sebuah model:** kunci penyedia milikmu sendiri, atau model yang kamu jalankan sendiri, misalnya di Ollama.

## Siapkan

1. Buka aplikasi. Di layar masuk, pilih **Jalankan di Mac ini** (**Jalankan di komputer ini** di Windows dan Linux).
2. **Docker.** Aplikasi mencari Docker. Kalau tidak ada, aplikasi mengarahkanmu ke penginstalnya. Penyiapan berlanjut setelah Docker berjalan.
3. **Server.** Aplikasi mengunduh rilis host mandiri terbaru, menulis pengaturan dan rahasia baru, menarik image, lalu menjalankan server. Mulai pertama kali butuh beberapa menit.
4. **Lisensi.** Masuk dengan akun Casama-mu untuk mendapatkan lisensi pribadi gratis. Kalau kamu punya kunci bisnis, masukkan kunci itu.
5. **Akun dan model.** Buat akun yang kamu pakai di server ini, lalu tambahkan kunci model atau alamat model lokal.
6. **Ponsel (opsional).** Nyalakan [Casama Link](/self-hosting/remote-access) dan pindai kodenya dengan ponselmu.

Server hanya mendengarkan di komputer ini. Kalau port yang diperlukannya sudah dipakai, aplikasi memilih port lain.

Di Linux, kalau Docker berjalan tetapi penggunamu tidak boleh memakainya, jalankan `sudo usermod -aG docker $USER`, lalu keluar dan masuk lagi.

## Jalankan dari terminal saja

CLI menginstal rilis yang sama:

```sh
casama selfhost install --local
```

Lihat [Instal di server](/self-hosting/server) untuk setiap langkahnya.

## Selalu perbarui

Aplikasi memeriksa rilis baru setiap hari. **Perbarui** membuat cadangan, menginstal versi baru, dan kembali ke versi lama kalau versi baru tidak berjalan dengan benar. Lihat [Pembaruan dan rollback](/self-hosting/updates).

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Lisensi](/self-hosting/licenses)
- [Pakai servermu di ponsel](/self-hosting/remote-access)
- [Apa yang dikirim pulang](/self-hosting/what-goes-home)
- [Pemecahan masalah](/self-hosting/troubleshooting)
