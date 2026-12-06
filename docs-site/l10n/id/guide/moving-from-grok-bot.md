# Pindah dari Grok Bot ke Casama

Panduan ini memetakan konsep Grok Bot ke konsep Casama, dan memandumu memindahkan Bot-mu. Cara tercepat adalah menempelkan pengaturan setiap Bot ke Casama: nama, instruksi, jadwal, keahlian, dan aplikasinya ikut pindah, lalu kamu masuk lagi ke aplikasi-aplikasinya. Kamu juga bisa membangun ulang Bot secara manual.

Casama tidak berafiliasi dengan xAI atau Grok Bot. Grok Bot adalah merek dagang milik pemiliknya.

## Padanan konsepnya

| Di Grok Bot | Di Casama | Baca |
| --- | --- | --- |
| Sebuah Bot | Bot, dengan instruksi, model, memori, keahlian, rutinitas, dan komputernya sendiri | [Bot dan model](/guide/bots) |
| Satu komputer cloud yang dipakai bersama oleh semua Bot-mu | Komputer Linux tersandbox untuk setiap bot | [Komputer](/guide/computers) |
| Jadwal dan peristiwa | Rutinitas: sekali, berulang, rapat, pesan, GitHub, atau webhook | [Rutinitas dan pemicu](/guide/routines) |
| Template dan marketplace template | Galeri terbuka, ditambah Bagikan sebagai templat dan Impor bot | [Template, berbagi, dan impor](/guide/sharing) |
| Bot tim di Slack atau Teams | Aplikasi chat yang terhubung ke bot, dan ruang kerja untuk orang-orangnya | [Aplikasi chat](/guide/chat-apps), [Ruang kerja dan tim](/guide/workspaces) |
| Alur kerja yang kamu rekam sekali | Ajari dengan menunjukkan: rekam di komputer bot dan jadilah keahlian | [Ajari dengan menunjukkan](/guide/teach) |
| Aturan "tanya dulu" | Tingkat otonomi dan aturan tindakan bot | [Otonomi dan persetujuan](/guide/autonomy) |
| Kuota penggunaan mingguan, lalu tagihan sesuai biaya token | Kredit di Casama Cloud dengan anggaran per eksekusi dan per hari, atau kunci model milikmu sendiri saat host mandiri | [Penggunaan, anggaran, dan paket](/guide/usage) |

## Sebelum mulai

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Pilih tempat Casama berjalan.** Casama Cloud punya paket gratis, dan bot berjalan di model yang dipilih Casama. Di servermu sendiri, kamu membawa kunci model dan bisa memakai penyedia apa pun, paket ChatGPT, atau model lokal. Lihat [host mandiri](/self-hosting/) dan [harga](https://casama.ai/pricing).
2. **Kumpulkan isi setiap Bot.** Dari Grok Bot, catat instruksi setiap Bot, jadwalnya, aplikasi yang dipakainya, dan kanal tempat ia menjawab. Jika kamu pernah membagikan Bot sebagai template, konfigurasinya ada di tautan template itu.
3. **Hapus secret dari yang kamu salin.** Jangan tempel kunci atau kata sandi ke dalam instruksi. Casama menyimpan kredensial secara terpisah, dan kredensial tidak pernah ikut di dalam template.

## Tempel pengaturan Bot

1. Di Casama, pilih **Tambah**, lalu **Impor agent**, lalu **Tempel pengaturan bot**, dan pilih **Grok Bot**.
2. **Salin** prompt-nya dan kirim ke Grok Bot-mu. Bot itu menjawab dengan pengaturannya dalam format tetap.
3. Tempel seluruh balasan ke Casama lalu pilih **Berikutnya**.
4. Tinjau nama, instruksi, rutinitas, keahlian, dan memori, hapus centang yang tidak kamu inginkan, lalu impor.

Jadwal menjadi rutinitas. Peristiwa tidak ikut pindah, dan sebuah catatan menyebutkan pemicu Casama yang paling mirip untuk masing-masing. Baris yang tampak seperti kunci atau kata sandi dihapus. Lihat [Tempel pengaturan bot](/guide/sharing#paste-a-bot-s-setup) untuk formatnya dan apa menjadi apa.

Jika Bot-mu tidak menjawab dalam format itu, tempel instruksinya dari Grok Bot saja: instruksi itu menjadi instruksi bot baru.

## Membuat bot secara manual

1. Di sidebar, pilih **Tambah**, lalu **Bot baru**.
2. Di bawah **Persona**, pilih titik awal atau biarkan **Kosong**, lalu tempel instruksi Grok Bot ke **Instruksi**. Galeri punya [bot awal](https://gallery.casama.ai/#bot) untuk pekerjaan umum.
3. Beri nama, dan di server host mandiri pilih kunci model dan model di bawah **Lanjutan**.
4. Atur seberapa sering bot bertanya sebelum bertindak. Bot baru dimulai dengan **Tanya untuk tindakan berisiko**.

Perbedaan utamanya: setiap bot punya komputernya sendiri. Di Grok Bot, satu komputer serta satu set file dan proses masuk dipakai bersama oleh semua Bot milik seseorang. Di Casama, komputer, file, dan proses masuk sebuah bot adalah milik bot itu, dan kamu bisa menontonnya secara langsung dan mengambil alih. Bot di ruang kerja yang tidak punya komputer sendiri memakai komputer tim ruang kerja, satu per ruang kerja. Lihat [Komputer](/guide/computers).

Kamu bisa mengatur batas biaya untuk setiap bot, per eksekusi dan per hari, di profilnya. Lihat [Bot dan model](/guide/bots#budgets-and-run-limits).

## Jadwal dan peristiwa menjadi rutinitas

Minta bot di chat ("Setiap hari kerja pukul 09.00, ringkas kotak masuk saya") dan bot membuat rutinitasnya sendiri, atau buka profil bot, lalu **Rutinitas**, lalu **Rutinitas baru**.

- Jadwal menjadi **Berulang**, atau **Sekali** untuk satu waktu saja.
- Peristiwa menjadi **Rapat** atau **Pesan**, atau pemicu webhook atau GitHub di bawah **Lanjutan**.
- Kamu bisa mengatur rutinitas agar berakhir pada tanggal tertentu atau setelah sejumlah eksekusi.

Casama tidak menjanjikan padanan satu-satu untuk setiap jenis peristiwa Grok Bot. Periksa masing-masing terhadap daftar pemicu di [Rutinitas dan pemicu](/guide/routines). Galeri punya [ide](https://gallery.casama.ai/#routine) rutinitas, seperti rencana pagi atau tinjauan mingguan.

## Template menjadi galeri

Grok Bot membagikan Bot sebagai tautan yang ditambahkan orang lain sebagai salinan. Casama melakukan hal yang sama dengan **Profil bot**, lalu **Lanjutan**, lalu **Bagikan sebagai templat**: simpan file atau salin tautan, berlaku 30 hari. Penerima melihat apa saja yang ikut, lalu mengimpornya. Kunci dan proses masuk tidak pernah ikut dalam template.

Untuk mulai dari bot, rutinitas, keahlian, atau aplikasi yang siap pakai, jelajahi [galeri](https://gallery.casama.ai). Padanan untuk template Grok Bot tercantum di [Template Grok Bot dan padanannya di Casama](https://casama.ai/compare/grok-bot-templates).

## Bot tim di Slack atau Teams menjadi aplikasi chat

Di Casama, aplikasi chat menghubungkan satu bot ke satu alat pesan: Telegram, email, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams, atau Discord.

1. Buka bot, lalu **Profil bot**, **Lanjutan**, **Aplikasi chat**, **Hubungkan aplikasi chat**.
2. Pilih Slack atau Microsoft Teams, lalu tempel kredensial dari aplikasi Slack atau bot Azure-mu. Aplikasi chat menampilkan alamat webhook untuk ditempel kembali ke alat tersebut.
3. Di bawah **Pengirim yang diizinkan**, tambahkan orang yang boleh berbicara dengan bot. Sebelum itu, bot tidak menjawab siapa pun.

Kamu membuat aplikasi Slack atau Teams sendiri, karena Casama tidak memasangnya untukmu. Setiap utas menjadi satu percakapan yang juga dilihat orang-orang di ruang kerja dalam aplikasi Casama. Agar beberapa orang bisa berbagi bot di dalam Casama, undang mereka ke [ruang kerja](/guide/workspaces): secara bawaan semua orang di sana bisa chat dengan bot, dan kamu bisa membuat bot privat untuk orang-orang tertentu. Perannya adalah Pemilik, Admin, dan Anggota. Kamu juga bisa menaruh beberapa bot dalam satu [chat grup](/guide/group-chats).

## Alur kerja yang direkam menjadi fitur ajari

Grok Bot bisa mempelajari alur kerja dari satu rekaman. Casama juga bisa, pada bot yang punya komputer desktop:

1. Buka komputer bot, lalu **Buka tampilan langsung**, lalu **Ambil kendali**.
2. Buka **Lainnya**, lalu **Ajari tugas**, dan lakukan tugas itu sekali. Tandai apa pun yang sensitif sebagai secret.
3. Ketuk **Hentikan**. Bot menyusun draf keahlian dari langkah-langkahmu, lalu kamu meninjau, menyimpan, dan mencobanya.

Kamu juga bisa menyimpan langkah-langkah itu sebagai putar ulang yang berjalan tanpa model. Lihat [Ajari dengan menunjukkan](/guide/teach).

## Alamat email Bot menjadi alamat email bot

Grok Bot memberi setiap akun satu alamat yang dipakai bersama oleh semua Bot-nya. Casama memberi setiap bot alamatnya sendiri: buka bot, lalu **Profil bot** → **Alamat email**, dan pilih nama. Email darimu masuk sebagai pesan chat yang dijawab bot; email dari orang tak dikenal disimpan, tapi tidak memulai apa pun. Alamat dengan tanda plus (`ada+shop@`) memberi setiap pekerjaan jalurnya sendiri, dan rutinitas bisa memantaunya. Lihat [Alamat email bot](/guide/bot-email).

## Yang berbeda

- **Model.** Di Casama Cloud, Casama yang memilih model. Di server host mandiri, kamu yang memilihnya, per bot.
- **Hosting.** Grok Bot hanya berjalan di cloud xAI. Casama berjalan di Casama Cloud, atau di komputer atau servermu sendiri (gratis untuk penggunaan pribadi; lisensi berbayar untuk bisnis).
- **Pengeluaran.** Casama menampilkan biaya setiap balasan, dan eksekusi berhenti saat mencapai anggarannya.
- **Kematangan.** Casama masih baru dan komunitasnya lebih kecil daripada Grok Bot.

## Selanjutnya

- Perbandingan harga: [Harga Grok Bot](https://casama.ai/compare/grok-bot-pricing) dan [Apakah Grok Bot gratis?](https://casama.ai/compare/is-grok-bot-free)
- Perbandingan lengkap: [Casama vs Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
