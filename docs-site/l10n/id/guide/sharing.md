# Template, berbagi, dan impor

Kamu bisa meneruskan bot dengan dua cara: membagikan salinannya sebagai template yang bisa diimpor siapa saja ke ruang kerja mereka sendiri, atau memberi orang di ruang kerjamu akses ke bot itu sendiri. Kamu juga bisa membawa bot dari aplikasi agen lain.

| Kamu ingin | Pakai |
| --- | --- |
| Memberi seseorang salinan bot untuk diatur sebagai miliknya sendiri | [Bagikan sebagai template](#share-a-bot-as-a-template) |
| Mengizinkan rekan tim chat dengan, mengedit, atau mengelola salah satu botmu | [Berbagi](#share-a-bot-with-people) |
| Memindahkan agen dari OpenClaw atau Hermes Agent | [Impor agen](#import-an-agent) |
| Memindahkan bot dari Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark, atau Instinct | [Tempel pengaturan bot](#paste-a-bot-s-setup) |
| Membawa apa yang diketahui ChatGPT atau Claude tentang kamu | [Impor memori](#import-memories-from-chatgpt-or-claude) |
| Membagikan halaman, gambar, dokumen, atau file yang dibuat bot | [Bagikan hasil buatan bot](#share-what-bots-make) |
| Membagikan chat | [Bagikan atau ekspor chat](#share-or-export-a-chat) |

## Bagikan bot sebagai template

Template adalah salinan pengaturan bot: instruksi, keahlian, rutinitas, dan layanan yang dipakainya. Template tidak pernah berisi kunci, secret, atau proses masuk.

1. Buka **Profil bot** → **Lanjutan** → **Bagikan sebagai templat**.
2. Opsional: centang **Sertakan memori**. Biarkan mati kecuali kamu memercayai orang yang kamu ajak berbagi, karena memori membawa apa yang sudah dipelajari bot tentang kamu dan pekerjaanmu.
3. Pilih cara membagikannya:
   - **Simpan sebagai file** menyimpan file `.casama-bot.json`.
   - **Salin tautan** membuat tautan dan menyalinnya. Tautan berlaku 30 hari.

Siapa saja yang bisa melihat bot bisa menyimpannya sebagai file. Membuat tautan, dan menyertakan memori, hanya untuk orang yang mengelola bot. Setiap pembagian dicatat di log audit.

Isi template:

| Disertakan | Tidak pernah disertakan |
| --- | --- |
| Nama, deskripsi, dan instruksi | Kunci model dan pilihan model |
| Tingkat otonomi | Secret dan kata sandi |
| Maskot bawaannya | Proses masuk ke aplikasi (token OAuth) |
| Keahlian milik bot sendiri, beserta file-filenya | Keahlian ruang kerja |
| Rutinitas berulangnya | Rutinitas sekali jalan |
| Aplikasi dan layanan yang dipakainya, hanya namanya | |
| Memori, hanya jika kamu mencentang **Sertakan memori** | |

Template memakai format terbuka `casama.bot`, yang juga diterima oleh repositori template komunitas. Lihat [Template bot](/develop/bot-templates) untuk format file-nya.

## Impor bot

1. Buka template-nya:
   - **File:** pilih **Tambah** (tombol **+**) → **Impor bot**, lalu pilih file-nya.
   - **Tautan:** buka tautannya. Tautan berfungsi untuk siapa saja yang masuk ke Casama, di ruang kerja mana pun.
2. Tinjau **Yang ikut masuk**: instruksi, keahlian, rutinitas, aplikasi yang perlu **Hubungkan setelah mengimpor**, dan berapa banyak memorinya.
3. Pilih apakah ingin **Jadwalkan rutinitasnya** dan **Simpan memorinya**.
4. Di server host mandiri, di bawah **Model**, pilih **Kunci model** dari ruang kerjamu dan **Model**. Model bawaan kunci itu sudah terisi. Casama Cloud memilih model untukmu dan melewati langkah ini.
5. Pilih **Impor bot**.

Bot baru itu milikmu, dan rutinitasnya berjalan di zona waktumu. Casama tidak bisa masuk ke aplikasi atas namamu, jadi jika template memakai aplikasi, kamu akan melihat mana saja yang perlu dihubungkan di Integrasi. Mengimpor dihitung terhadap batas bot ruang kerjamu.

## Bagikan bot dengan orang lain

Secara bawaan, semua orang di ruang kerja bisa chat dengan bot. Jadikan bot privat untuk memilih siapa saja yang bisa melihatnya, atau tambahkan orang yang boleh mengubahnya.

1. Buka **Profil bot** → **Berbagi**.
2. Aktifkan **Privat** untuk menyembunyikan bot dari semua orang kecuali kamu dan orang yang kamu cantumkan.
3. Di bawah **Orang**, tambahkan anggota ruang kerja. Masing-masing dimulai dengan **Bisa chat**.
4. Ubah akses setiap orang, atau hapus mereka dengan **×**.
5. Pilih **Simpan**.

| Akses | Yang bisa mereka lakukan |
| --- | --- |
| **Bisa chat** | Melihat bot dan chat dengannya. |
| **Bisa edit** | Juga mengubah pengaturan, memori, pengetahuan, dan hal lain yang bisa diubah pengelola bot. |
| **Bisa kelola** | Juga mengubah siapa yang punya akses. |

Pembuat bot dan admin ruang kerja selalu bisa mengubah pembagian. Hanya anggota ruang kerja yang bisa dicantumkan, dan setiap perubahan dicatat di log audit. Akses juga bisa diberikan ke satu peran secara keseluruhan (misalnya semua orang yang berperan admin atau lebih tinggi) lewat API; entri seperti itu tampil sebagai **Everyone Who Is …**.

Dari CLI, `casama bot create --private` membuat bot yang hanya bisa kamu lihat.

### Bot yang bekerja untuk seseorang hanya memakai milik orang itu

Saat beberapa orang memakai satu bot, bot bertindak untuk siapa pun yang memulai pekerjaan, dan hanya memakai apa yang boleh dipakai orang itu:

- Alat lokal (server MCP) di komputer milik seseorang hanya ditawarkan dalam eksekusi orang itu.
- Bot yang komputernya adalah komputer pribadi seseorang tidak akan memakainya dalam eksekusi orang lain.
- Pengelola kata sandi pribadi dan paket ChatGPT bekerja dengan cara yang sama.

Pengetahuan milik bot atau ruang kerja, jadi semua orang yang bisa chat dengan bot ikut memakainya.

## Impor agen

Bawa agen dari OpenClaw atau Hermes Agent: persona, keahlian, jadwal, dan memorinya. Kamu meninjau semuanya sebelum bot dibuat, dan kunci serta file pengaturan tidak pernah dibaca.

1. Pilih **Tambah** (tombol **+**) → **Impor agent**.
2. Di aplikasi desktop, pilih **Pilih foldernya**. Di mana saja, kamu bisa memilih **Unggah ZIP foldernya** (ZIP dari seluruh folder home atau hanya folder ruang kerjanya sama-sama bisa).
3. Tinjau apa yang ditemukan. Edit **Nama**, baca persona-nya, dan hapus centang keahlian, rutinitas, atau memori yang tidak kamu inginkan. File yang tidak diimpor dicantumkan beserta alasannya.
4. Di server host mandiri, pilih **Kunci model** dan **Model**. Lalu pilih **Impor agent**.

Apa menjadi apa:

| Dari | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Persona | `SOUL.md` dan `AGENTS.md`; `IDENTITY.md` memberi namanya | `SOUL.md`, ditambah `AGENTS.md` atau `.hermes.md` |
| Fakta | `MEMORY.md` | `memories/MEMORY.md` |
| Preferensi | `USER.md` | `memories/USER.md` |
| Episode | 60 catatan harian terbaru di `memory/` | |
| Keahlian | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Rutinitas | Tugas terjadwal di `cron/jobs.json` | Tugas terjadwal di `cron/jobs.json` |

Selama prosesnya:

- **Tidak pernah dibaca:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, database, sesi, log, dan riwayat eksekusi.
- **Tidak dijadikan rutinitas, dengan catatan:** tugas yang dijeda, sekali jalan, sudah selesai, dan tidak bisa dibaca. Tugas berjalan di zona waktumu.
- **Diperbaiki:** nama keahlian yang tidak valid diganti, jadi `Weekly Report` menjadi `weekly-report`.
- **File lain** (seperti `HEARTBEAT.md` atau catatan) bisa disalin ke `~/imported/openclaw/` atau `~/imported/hermes/` di komputer bot baru. Centang **Salin … file lain** untuk melakukannya.

Impor melewati tinjauan dan batas yang sama dengan template, jadi hanya ada satu cara untuk membuat bot dari luar Casama.

## Tempel pengaturan bot

Bawa bot dari Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet atau Cowork, Hark Pro, Instinct, atau aplikasi lain yang botnya bisa menjelaskan dirinya sendiri. Bot lamamu menjawab sebuah prompt dengan pengaturannya, lalu kamu menempelkan jawabannya ke Casama. Tidak ada yang dibaca dari server aplikasi lain.

1. Pilih **Tambah** (tombol **+**) → **Impor agent** → **Tempel pengaturan bot**.
2. Pilih tempat botmu berada sekarang. **Salin** prompt-nya dan kirim ke bot lamamu.
3. Tempel seluruh balasannya di bawah **2. Tempel balasannya**, lalu pilih **Berikutnya**.
4. Tinjau apa yang ditemukan, hapus centang yang tidak kamu inginkan, lalu pilih **Impor agent**.

Prompt-nya meminta format tetap:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Apa menjadi apa:

| Di balasan | Di Casama |
| --- | --- |
| `NAME`, `ABOUT` | Nama dan deskripsi bot |
| `INSTRUCTIONS` | Instruksinya |
| `ASK_FIRST` | Daftar "Tanya saya dulu sebelum" di instruksinya; aturan seperti "apa saja" membuatnya bertanya setiap kali |
| `SCHEDULE` | Rutinitas. Waktunya bisa `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours`, atau `every 30 minutes`, dan berjalan di zona waktumu |
| `EVENT` | Tidak dijadikan rutinitas. Sebuah catatan menyebutkan pemicu yang paling mirip: Rapat, Pesan, GitHub, atau webhook |
| `SKILL` | Keahlian, dengan langkah-langkahnya sebagai instruksi keahlian |
| `APP` | Ditampilkan sebagai aplikasi untuk dihubungkan setelah mengimpor |
| `MEMORY`, `PREFERENCE` | Memori |

Selama prosesnya:

- **Kunci dihapus.** Baris yang tampak seperti kunci, token, kata sandi, atau nomor kartu dibuang sebelum apa pun dibaca, dengan catatan berapa banyak yang dibuang.
- **Markdown tidak masalah.** Label tebal, judul seperti `## Schedules`, daftar berpoin, dan blok kode semuanya bisa.
- **Teks apa pun bisa.** Jika tempelan tidak mengikuti format, misalnya teks yang disalin dari halaman pengaturan, semuanya menjadi instruksi bot, dengan catatan.
- **Yang tidak ikut pindah:** komputer, file, dan proses masuk aplikasi lain. Masuk lagi ke aplikasi bot di Integrasi.
- **ChatGPT Dots** tidak punya jadwal, dan memorinya tidak bisa dicantumkan satu per satu, jadi impor Dots sebagian besar berisi instruksinya.
- **Hark Pro** tidak punya memori di EEA, Inggris, atau Swiss, jadi impor dari sana tidak berisi memori.
- **Instinct** bekerja lewat pesan teks, jadi prompt-nya singkat dan meminta baris biasa tanpa format. Jika jawabannya datang sebagai beberapa pesan, tempel semuanya ke kotak itu sekaligus.

Tinjauan dan batas yang sama dengan template berlaku.

## Impor memori dari ChatGPT atau Claude

1. Buka layar **Memori** bot dan pilih tombol impor.
2. **Salin** prompt ke ChatGPT atau Claude, lalu tempel jawabannya di bawah **Jawabannya** dan pilih **Berikutnya**.
3. Hapus centang pada yang salah, lalu pilih **Simpan**.

Lihat [Memori dan pengetahuan](/guide/memory).

## Bagikan hasil buatan bot

Halaman, gambar, video, suara, dokumen, dan file yang dibuat bot disimpan di [Pustaka](/guide/library), dan masing-masing bisa dibagikan sendiri-sendiri.

1. Buka item di Pustaka.
2. Di bawah **Yang bisa melihat**, pilih **Hanya saya**, **Ruang kerja**, atau **Siapa saja yang punya tautan**.

**Siapa saja yang punya tautan** memberi tautan publik yang bisa dibuka siapa saja tanpa masuk. Menjadikannya publik lagi memberi tautan baru, dan tautan lama berhenti berfungsi. Satu ruang kerja bisa membuat paling banyak 20 tautan publik baru per hari, dan setiap item publik punya tautan bagi pengunjung untuk melaporkannya. Lihat [Pustaka](/guide/library) untuk detailnya.

Untuk menaruh situs di web dengan alamatnya sendiri, atau di domainmu sendiri, lihat [Situs dan domain](/guide/sites-and-domains).

## Bagikan atau ekspor chat

Melalui [HTTP API](/develop/api), kamu bisa:

- **Mengekspor chat** sebagai Markdown atau JSON (`GET /v1/conversations/{id}/export`). Ekspornya hanya berisi apa yang bisa kamu lihat.
- **Membagikan tautan hanya-baca** ke chat (`POST /v1/conversations/{id}/share` dengan `public: true`). Tautan menampilkan chat seperti yang dilihat pembuatnya, dengan lampiran yang dicantumkan namanya saja. Membagikan lagi memberi tautan baru; `public: false` mematikannya. Hanya orang yang memulai chat atau pengelola bot yang bisa membagikannya, dan chat yang berisi data pribadi dari perangkat tidak bisa dijadikan publik.

Aplikasi belum punya tombol untuk ini.

## Batasan

- Template berisi paling banyak 30 keahlian, 20 rutinitas, 200 memori, dan 20.000 karakter instruksi. Impor agen yang melebihi batas ini dipangkas, dengan catatan.
- Unggahan agen bisa sampai 50 MB dan 3.000 file.
- Tautan berbagi template tidak bisa dicabut dari aplikasi; tautan kedaluwarsa setelah 30 hari.
- Aplikasi hanya membagikan bot ke anggota perorangan. Akses untuk seluruh peran memerlukan API (`PUT /v1/bots/{id}/access`).
- Versi OpenClaw yang lebih baru menyimpan tugas terjadwal di database, yang tidak dibaca, jadi tugas tersebut tidak ikut pindah.
- File lain disimpan selama satu hari setelah impor agen. Jika bot baru belum punya komputer, file itu tidak bisa disalin; beri bot komputer lalu impor lagi.

## Terkait

- [Bundel](/guide/packs): bagikan beberapa bot beserta keahlian dan rutinitasnya dalam satu tautan
- [Template bot](/develop/bot-templates)
- [Bot dan model](/guide/bots)
- [Memori dan pengetahuan](/guide/memory)
- [Ruang kerja dan tim](/guide/workspaces)
