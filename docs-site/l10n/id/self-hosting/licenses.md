# Lisensi

Server Casama yang dihosting sendiri berjalan dengan kunci lisensi. Ada tiga jenis.

| | Pribadi | Uji coba | Bisnis |
| --- | --- | --- | --- |
| **Untuk siapa** | Satu orang, penggunaan pribadi, di komputer atau servermu sendiri | Menilai Casama untuk bisnis | Kerja dan perusahaan |
| **Harga** | Gratis | Gratis | $29 per pengguna aktif per bulan, atau $24 per bulan jika ditagih tahunan. [Hubungi kami](mailto:partners@casama.ai) |
| **Cara mendapatkannya** | Masuk dengan akun Casama-mu | Minta di [casama.ai/self-hosted](https://casama.ai/self-hosted); kuncinya dikirim lewat email | Kirim email ke [partners@casama.ai](mailto:partners@casama.ai); kuncinya dikirim lewat email |
| **Masa berlaku** | 30 hari, diperpanjang otomatis secara online | 30 hari | Sesuai kesepakatan |
| **Orang** | Satu anggota | Ditentukan oleh kunci | Pengguna aktif sebanyak slot |

## Pribadi

Lisensi pribadi gratis. Lisensi ini untuk satu orang dan untuk penggunaan pribadi, bukan untuk kerja atau bisnis. Lisensi ini mencakup komputermu sendiri atau servermu sendiri.

Isinya sama dengan yang dimiliki pengguna Casama Cloud Pro, tanpa model Casama Cloud: satu anggota, bot sebanyak yang bisa dijalankan mesinmu, kunci penyedia milikmu sendiri dan endpoint yang kompatibel dengan OpenAI (termasuk yang lokal), serta alamat [Casama Link](/self-hosting/remote-access).

Berbagi ruang kerja, single sign-on, dan ekspor audit memerlukan lisensi bisnis. Mengundang orang kedua akan meminta lisensi bisnis.

**Untuk mendapatkannya**, masuk dengan akun Casama-mu saat server memintanya. Di aplikasi desktop, ini adalah salah satu langkah penyiapan. Di server, pakai aplikasi Casama yang terhubung ke server itu, atau jalankan `casama selfhost license personal`. Kalau belum punya akun Casama, kamu bisa membuatnya di langkah yang sama: meminta lisensi pribadi membuat alamat emailmu lolos dari daftar undangan.

## Bisnis

Bisnis memerlukan lisensi berbayar untuk setiap pengguna aktif: $29 per pengguna aktif per bulan, atau $24 per bulan jika ditagih tahunan. Pengguna aktif adalah anggota yang memakai server di bulan itu. Kirim email ke [partners@casama.ai](mailto:partners@casama.ai). Lisensi tahunan bisa menambahkan single sign-on, penerusan log audit, dan kunci offline.

### Coba dulu

Masukkan alamat emailmu di [casama.ai/self-hosted](https://casama.ai/self-hosted) dan kami akan mengirimkan kunci uji coba 30 hari lewat email. Kunci itu mengikatkan diri ke servermu saat pertama kali diperpanjang.

### Slot

Lisensi bisnis menghitung pengguna aktif. Saat semua slot terisi, menambahkan anggota gagal dengan `license_seats` sampai kamu punya slot lebih banyak atau mengeluarkan seseorang.

### Kunci offline

Kunci offline, bagian dari lisensi tahunan, tidak diperpanjang secara online. Masukkan seperti kunci lainnya. Minta yang baru sebelum kedaluwarsa.

## Masukkan kunci

Lakukan salah satu dari ini:

- Buka aplikasi Casama yang terhubung ke servermu dan pilih untuk memasukkan kunci bisnis.
- Jalankan `casama selfhost license` di server.
- Taruh di `.env` sebagai `CASAMA_LICENSE_KEY`, lalu jalankan `casama selfhost up`.

Selama server belum punya lisensi, siapa pun yang bisa menjangkaunya bisa memasukkan lisensi pertama. Setelah itu, hanya pemilik instance yang bisa mengubahnya. Kunci yang kamu tetapkan di aplikasi atau dengan CLI disimpan di database dan mengalahkan kunci di `.env` kalau lebih baru.

## Perpanjangan

Kunci pribadi dan uji coba berlaku 30 hari. Mulai hari ke-20, server memperpanjangnya di latar belakang di `api.casama.ai`. Server sesekali memerlukan HTTPS keluar. Perpanjangan hanya mengirim apa yang dicantumkan di [Apa yang dikirim pulang](/self-hosting/what-goes-home).

## Saat lisensi habis

Datamu tidak pernah dikunci. Masuk, membaca, mengekspor, dan cadangan tetap berfungsi.

| Kapan | Apa yang terjadi |
| --- | --- |
| Sebelum kedaluwarsa | Semua berfungsi |
| 14 hari setelah kedaluwarsa (masa tenggang) | Semua berfungsi, dan banner menjelaskan cara memperpanjang |
| Setelah masa tenggang | Eksekusi bot baru berhenti dengan `license_expired`. Membaca, ekspor, dan cadangan tetap berfungsi |

Perpanjang atau masukkan kunci baru, dan bot akan bekerja lagi.

## Pindah ke komputer baru

Kamu mendapat satu lisensi pribadi per akun. Untuk pindah, instal Casama di komputer atau server baru dan masuk dengan akun Casama yang sama. Lisensi pindah ke sana, dan server lama berhenti memperpanjangnya. Kunci server lama berlaku sampai kedaluwarsa, lalu masa tenggang berlaku.

Untuk membawa datamu, [cadangkan](/self-hosting/operations#back-up-your-server) server lama dan pulihkan di server baru.

## Periksa lisensimu

Aplikasi menunjukkan status lisensi. `casama selfhost license` menunjukkannya di terminal. Server juga menjawab tanpa perlu masuk:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Hasilnya berisi status (`setup`, `active`, `grace`, atau `expired`), edisi, kapan kunci kedaluwarsa, kapan masa tenggang berakhir, anggota dan slot, serta versi engine.

## Ketentuan

Lisensi tidak mengizinkan menghapus atau mengakali pemeriksaan lisensi, membagikan kunci, atau menawarkan engine kepada orang lain sebagai layanan terhosting. Ketentuan lengkapnya disertakan bersama lisensi, dan [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) mencantumkan apa saja yang open source.

## Terkait

- [Hosting mandiri](/self-hosting/)
- [Pembaruan dan rollback](/self-hosting/updates)
- [Apa yang dikirim pulang](/self-hosting/what-goes-home)
