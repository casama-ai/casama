---
description: "Apa itu Casama: rekan tim AI open source (bot) dengan komputer Linux dalam sandbox, memori, dan jadwalnya sendiri, yang bertanya sebelum melakukan apa pun yang berisiko."
---

# Apa itu Casama

Casama memberimu rekan tim AI, yang disebut bot, yang terus bekerja setelah kamu menutup chat. Setiap bot punya instruksi, memori, keahlian, dan komputer Linux dalam sandbox miliknya sendiri. Bot bisa meriset, menulis, membuat kode, menjelajah web, dan menjalankan tugas sesuai jadwal, dan bertanya sebelum melakukan apa pun yang berisiko. Pakai di Casama Cloud, atau jalankan di komputer atau servermu sendiri dengan kunci modelmu sendiri, dan jangkau bot-botmu dari aplikasi di setiap platform, terminal, aplikasi chat, atau alat coding AI-mu.

Halaman ini menjelaskan ide-ide utamanya. Untuk mencobanya, buka [Mulai cepat](/quick-start), atau jelajahi [direktori fitur lengkap yang bisa dicari](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Ide-ide utama

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Ruang kerja

**Ruang kerja** menyimpan bot, chat, koneksi, dan kunci modelmu. Kamu bisa menjadi anggota beberapa ruang kerja, misalnya satu untuk pribadi dan satu untuk timmu. Setiap orang di ruang kerja punya peran (pemilik, admin, atau anggota) yang menentukan apa yang bisa mereka ubah. Lihat [Ruang kerja dan tim](/guide/workspaces).

### Bot

**Bot** adalah rekan tim dengan:

- **Instruksi**: siapa dirinya dan bagaimana ia bekerja, ditulis olehmu, dimulai dari persona, atau diusulkan oleh bot itu sendiri dalam wawancara penyiapan singkat.
- **Model**: model apa pun yang kuncinya kamu punya (termasuk model lokal atau paket ChatGPT), dengan cadangan kalau salah satunya tidak tersedia. Di Casama Cloud, Casama yang memilih modelnya.
- **Memori**: fakta dan preferensi yang disimpannya saat bekerja dan diingatnya kembali di obrolan berikutnya.
- **Keahlian**: instruksi yang bisa dipakai ulang untuk tugas yang sering dikerjakannya, dimuat saat relevan.
- **Komputer**: komputernya sendiri dalam sandbox untuk file, kode, dan web.
- **Batasan**: tingkat otonomi, anggaran, dan alat yang boleh dipakainya.

Lihat [Bot dan model](/guide/bots).

### Obrolan dan eksekusi

Kamu berbicara dengan bot di **obrolan**. Setiap bot punya satu percakapan utama denganmu, yang disebut **Umum**, tempat pertanyaan cepat, ringkasan pagi, hasil rutinitas, dan sarannya masuk. Pekerjaan yang lebih besar mendapat **topik** sendiri, yang mengirim hasil satu baris kembali ke Umum saat selesai. Lihat [Mengobrol dengan bot](/guide/chat).

Setiap kali bot mengerjakan sesuatu, dari pesan, jadwal, atau webhook, bot memulai **eksekusi**. Eksekusi adalah rangkaian langkah: model berpikir, memanggil alat, membaca hasilnya, dan membalas. Setiap langkah dicatat di linimasa eksekusi, jadi kamu bisa melihat apa yang dilakukan bot, berapa biayanya, dan alasannya. Eksekusi bertahan saat restart: kalau server berhenti di tengah eksekusi, eksekusi berlanjut dari langkah terakhir yang selesai.

### Alat dan risiko

Bot bertindak lewat **alat**: perintah shell, file, browser, memori, koneksi aplikasi, server MCP, dan lainnya. Setiap alat punya tingkat risiko (rendah, sedang, atau tinggi). Pengaturan **otonomi** bot menentukan tindakan mana yang dilakukannya sendiri dan mana yang menunggu **persetujuan**-mu. Persetujuan sampai kepadamu di aplikasi, dengan notifikasi push, dan di Telegram dan Slack sebagai tombol di obrolan. Lihat [Otonomi dan persetujuan](/guide/autonomy).

### Komputer

Setiap bot bekerja di **komputer**: komputer Linux terisolasi dengan shell, file, dan browser, serta desktop lengkap secara opsional. Komputer tidur saat tidak dipakai dan bangun dengan semuanya utuh. Kamu bisa menontonnya langsung, mengambil alih, dan memulihkan checkpoint yang diambil sebelum perintah destruktif. Bot juga bisa menjelajah web langsung di dalam aplikasi Casama di ponsel, Mac, atau komputer Linux-mu sambil kamu tonton, atau bekerja di komputermu sendiri lewat aplikasi desktop. Lihat [Komputer](/guide/computers), [Browser dalam aplikasi](/guide/in-app-browser), dan [Komputermu sendiri](/guide/companion).

### Rutinitas dan sapaan

**Rutinitas** memulai eksekusi tanpa kamu: sesuai jadwal, saat webhook masuk, sebelum atau sesudah rapat, saat pesan masuk, atau saat ponselmu bilang kamu sudah tiba di suatu tempat. Rutinitas bisa berhenti pada tanggal tertentu atau setelah sejumlah eksekusi.

**Sapaan** membuat bot menghubungimu lebih dulu. Bot mengirim ringkasan pagi, memeriksa email dan kalender yang terhubung sepanjang hari, dan menawarkan apa yang bisa dikerjakannya sebagai saran dengan tombol **Lakukan** dan **Nanti saja**. Bot pertamamu sudah menyalakannya, dan notifikasi yang tidak mendesak menunggu sampai jam tenang selesai (22:00 sampai 07:00 secara bawaan). Lihat [Rutinitas dan pemicu](/guide/routines) dan [Notifikasi dan perhatian](/guide/attention).

### Pustaka dan proyek

Semua yang diserahkan bot kepadamu, seperti situs dan game, laporan, dokumen, gambar, video, dan suara, disimpan di **Pustaka**, dengan versi, pencarian, dan tautan berbagi. **Proyek** menyatukan satu pekerjaan: chat-nya, rencana, daftar tugas, dan apa yang dibuat untuknya. Situs di Pustaka bisa tampil di web di alamatnya sendiri, di domain situs Casama atau domainmu sendiri. Lihat [Pustaka](/guide/library), [Proyek dan tiket](/guide/projects), dan [Situs dan domain](/guide/sites-and-domains).

### Jauh dari aplikasi

Kamu tidak perlu jendela Casama terbuka di depanmu untuk tahu apa yang sedang dikerjakan bot. Notifikasi push memberitahumu saat balasan siap. Bot yang sedang bekerja tampil di notch dan bilah menu Mac-mu, serta di Layar Kunci ponselmu sebagai Aktivitas Langsung atau notifikasi langsung Android, tempat kamu bisa menghentikannya atau menjawab permintaan. Casama untuk Chrome membawa bot-botmu ke halaman yang sedang kamu buka. Lihat [Notifikasi dan perhatian](/guide/attention), [Bot di notch dan bilah menu](/guide/notch), [Bot di Layar Kunci](/guide/lock-screen), dan [Casama untuk Chrome](/guide/chrome).

### Koneksi

**Koneksi** membuat bot bisa memakai alat-alatmu yang lain: aplikasi bawaan seperti GitHub, Notion, Slack, dan Google, aplikasi catatan rapat, server MCP apa pun, plugin, aplikasi chat, pengelola kata sandi, dan perangkatmu. Rahasia disimpan di brankas dan tidak pernah ditunjukkan ke model. Lihat [Aplikasi dan koneksi](/guide/connections).

## Cara menjalankan Casama

| Opsi | Apa itu |
| --- | --- |
| **Host mandiri** | Seluruh stack di komputer atau servermu sendiri. Gratis untuk penggunaan pribadi satu orang; lisensi berbayar untuk penggunaan bisnis. Engine-nya tertutup dan dipasang sebagai image kontainer yang ditandatangani. Lihat [Host mandiri](/self-hosting/). |
| **Casama Cloud** | Layanan terkelola di [casama.ai](https://casama.ai). Paket gratis, lalu Plus ($15 sebulan), Pro ($49), dan Max ($99), dibayar dari kredit. Opsional. Lihat [Penggunaan, anggaran, dan paket](/guide/usage). |
| **Casama Link** | Menghubungkan server host mandiri ke akun Casama Cloud. Gratis: alamat seperti `https://k7qm2xfd9abc.casama.link` yang bisa dijangkau ponselmu tanpa domain atau port terbuka, masuk dengan memindai kode QR, dan notifikasi di aplikasi dari toko. Berbayar: komputer dan kredit model Casama Cloud untuk servermu. Lihat [Memakai servermu di ponsel](/self-hosting/remote-access) dan [Casama Link](/guide/casama-link). |

## Tempat kamu memakainya

- **Aplikasi** untuk iOS, iPadOS, Android, macOS, Windows, Linux, dan web.
- **CLI `casama`** untuk terminal dan skrip. Lihat [CLI](/develop/cli).
- **Aplikasi chat**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, email, dan SMS. Tugaskan isu Linear atau Jira ke bot dan bot akan mengerjakannya. Lihat [Aplikasi chat](/guide/chat-apps).
- **Suara**: panggilan langsung di aplikasi, dan panggilan telepon. Lihat [Suara dan panggilan](/guide/voice).
- **Aplikasi AI dan alat coding** lewat MCP. Lihat [Menghubungkan aplikasi AI](/guide/mcp).
- **HTTP API** dan **Dart SDK** untuk perangkat lunakmu sendiri. Lihat [HTTP API](/develop/api).

## Cara semuanya saling terhubung

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** menangani permintaan, memeriksa siapa kamu, dan mengantrekan pekerjaan.
- **Worker** menjalankan bot: memanggil model, menjalankan alat, dan mencatat setiap langkah. Eksekusi bersifat tahan lama, jadi setelah crash eksekusi berlanjut di langkah terakhir yang selesai.
- **Postgres** menyimpan semuanya, dengan keamanan tingkat baris di setiap tabel, jadi satu ruang kerja tidak pernah bisa membaca data ruang kerja lain. Pembaruan langsung sampai ke aplikasi lewat Realtime.
- **Sandbox supervisor** memulai dan menghentikan komputer. Hanya bagian ini yang punya akses ke Docker (atau penyedia komputer lain). Komputer hanya bisa menjangkau internet lewat proxy egress yang memblokir alamat privat dan alamat metadata cloud.

Untuk gambaran lengkapnya, lihat [Cara Casama dibangun](/develop/architecture).

## Open source

Casama adalah open source. Aplikasi Casama, `computerd`, SDK, CLI, dan server MCP adalah open source (AGPL-3.0 dan Apache-2.0), begitu juga semua yang menentukan apa yang boleh dilakukan bot: aturan keamanan, komputer bot, dan pelindung jaringannya. Casama Cloud berjalan di Casama Engine, yang bukan open source. Kodenya ada di [GitHub](https://github.com/casama-ai/casama), dan kontribusi sangat diterima.

## Terkait

- [Mulai cepat](/quick-start)
- [Host mandiri](/self-hosting/)
- [Berkontribusi ke Casama](/develop/contributing)
- [Tanya jawab](/faq)
