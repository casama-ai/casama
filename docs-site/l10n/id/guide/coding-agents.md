# Coding agent

Bot bisa menyerahkan tugas coding ke coding agent khusus (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, atau [yang kamu tambahkan sendiri](#add-your-own-agent)) lalu melapor kembali dengan ringkasan, file yang berubah, dan, untuk cloud agent, tautan pull request. Pakai ini saat tugasnya benar-benar pekerjaan software, seperti memperbaiki bug di seluruh repositori, dan kamu lebih memilih coding agent yang mengerjakannya daripada alat umum bot.

## Tempat agent berjalan

Kamu memilih tempatnya dengan meminta ke bot ("pakai Claude Code di komputer saya untuk..."). Ada tiga tempat. Ini tidak bergantung pada **Bekerja di**, kecuali saat **Hanya komputer bot** dipilih, coding agent di komputermu tidak dipakai (lihat [Tempat bot bekerja](/guide/companion#where-a-bot-works)):

| Tempat | Yang dipakai | Kunci dan akun | Agent |
| --- | --- | --- | --- |
| Komputermu | Mesinmu sendiri melalui [aplikasi desktop](/guide/companion) | Akunmu sendiri; tidak ada kunci yang diteruskan | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, milikmu sendiri |
| Komputer bot | [Komputer](/guide/computers) bot yang terisolasi | Kunci API dari rahasia bernama | Claude Code, Codex, dan Cursor |
| Cloud | Cloud agent Cursor, yang bekerja di repositori GitHub | Rahasia `CURSOR_API_KEY` | Cursor |

## Pakai coding agent di komputermu

Agent bekerja di folder bersamamu dengan akunmu sendiri, dan overlay di layar menunjukkan agent sedang bekerja.

1. Instal alat command-line agent itu di komputermu dan masuk ke dalamnya: `claude`, `codex`, `cursor-agent`, `pi`, `t3` dari T3 Code, atau `kimi`.
2. Di aplikasi desktop, buka **Pengaturan → Lanjutan → Pakai komputer ini untuk bot**, izinkan bot di **Bot yang diizinkan**, dan bagikan folder proyek di **Folder bersama**.
3. Di bagian **Coding agent**, pastikan agent-mu tercantum. Kalau kamu melihat "Coding agents run as commands, so they need Run commands turned on.", ketuk **Aktifkan**.
4. Kalau ada **Izinkan** di sebelah agent itu, ketuk sekali. Lihat [Agent baru butuh satu Izinkan](#new-agents-need-one-allow).
5. Minta ke bot, misalnya: "Pakai Claude Code di komputer saya untuk memperbaiki tes yang gagal di `~/code/app`."

Aplikasi mencari agent di `PATH`-mu dan di folder instalasi yang umum, seperti `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin`, dan `~/.npm-global/bin`.

### T3 Code

T3 Code menjalankan tugas sebagai thread baru di aplikasi T3 Code, jadi kamu bisa menontonnya dan ikut campur di sana. Biarkan T3 Code tetap terbuka selama bot bekerja. Tugas itu memakai model default dan izin proyek di T3 Code. Sebutkan folder di permintaanmu: kalau folder itu belum menjadi bagian dari proyek T3 Code, folder itu ditambahkan sebagai proyek. Kalau T3 Code berhenti untuk bertanya, bot memberitahumu, dan kamu menjawab di thread itu.

### Kimi Code

Kimi Code berjalan dengan `kimi -p <task> --output-format stream-json` dan akun Kimi-mu sendiri, hanya di komputermu. Kimi Code mengedit file dan menjalankan perintah tanpa bertanya, seperti Cursor dan Pi, jadi folder bersamamu dan **Jalankan perintah** yang membatasinya. Kimi Code butuh satu Izinkan di setiap komputer.

### Agent baru butuh satu Izinkan

Daftar coding agent Casama berasal dari galerinya yang ditandatangani ([format](/develop/gallery-format#coding-agents)), jadi agent baru bisa muncul tanpa pembaruan aplikasi. Claude Code, Codex, Cursor, Pi, dan T3 Code berjalan kapan pun **Jalankan perintah** aktif. Agent lain, seperti Kimi Code, juga butuh satu **Izinkan** di setiap komputer sebelum bot bisa memakainya di sana: buka **Coding agent** dan ketuk **Izinkan** di sebelahnya. Sampai saat itu, bot yang memintanya diberi tahu untuk memintamu mengetuk Izinkan.

## Tambah agent milikmu

Kalau kamu memakai coding agent yang tidak tercantum di Casama, tambahkan di **Coding agent → Tambah milikmu sendiri**:

| Kolom | Yang perlu diisi |
| --- | --- |
| Nama | Sebutan untuknya bagimu dan bot, misalnya "Aider". |
| Nama perintah | Programnya, seperti `aider`. Hanya nama, tidak pernah path. |
| Perintah | Perintah lengkap, dengan `{task}` di tempat tugas berada, misalnya `aider --message {task} --yes`. Casama mengutip tugasnya. Setiap perintah di dalamnya diawali dengan nama perintah. Kamu juga bisa memakai `{folder}`, dan `{result_file}` saat agent menulis jawabannya ke file. |
| Membaca jawaban | Akhir output-nya; baris JSON dengan kolom `result`; aliran baris JSON; kolom JSON yang kamu sebutkan; atau ditulis ke file. |
| Batas waktu | 1 hingga 120 menit. Default-nya 30. |

Ketuk **Uji** sebelum menyimpan. Ini meminta agent membalas hanya dengan kata pong di komputer ini dan menampilkan apa yang dicetaknya, jadi kamu bisa memeriksa bahwa perintah dan pengaturan jawabannya berfungsi.

Agent milikmu sendiri ditampilkan dengan label **Milikmu**. Agent ini:

- hanya berjalan di komputer tempat kamu menambahkannya, dan hanya untukmu;
- tidak bisa dilihat atau diubah oleh siapa pun di ruang kerja, termasuk admin;
- tidak butuh Izinkan (kamu yang menambahkannya), tapi tetap butuh **Jalankan perintah** aktif.

## Pakai coding agent di komputer bot

Pertama kali, bot menginstal alat command-line agent di komputernya. Bot meneruskan kunci API hanya ke satu perintah itu, dan kunci disamarkan dari output seperti setiap rahasia.

1. Buka **Pengaturan → Lanjutan → Rahasia** dan tambahkan rahasia yang bisa dipakai bot, dinamai sesuai agent:

   | Agent | Nama rahasia |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Minta ke bot, misalnya: "Clone `https://github.com/example/app` lalu minta Codex menambahkan validasi input ke formulir pendaftaran."

Kalau rahasianya tidak ada, bot diberi tahu rahasia mana yang perlu ditambahkan.

## Pakai cloud agent Cursor

Cloud agent Cursor bekerja di repositori GitHub di cloud Cursor dan bisa membuka pull request saat selesai.

1. Tambahkan rahasia bernama `CURSOR_API_KEY` di **Pengaturan → Lanjutan → Rahasia**.
2. Minta ke bot dengan URL repositori, misalnya: "Minta cloud agent Cursor memperbaiki issue 42 di `https://github.com/example/app` dan membuka pull request."

## Yang kamu dapatkan kembali

Output agent mengalir ke linimasa eksekusi selama agent bekerja. Saat selesai, bot mendapat:

- ringkasan agent (hasil akhirnya kalau agent melaporkannya, kalau tidak, akhir output-nya),
- file yang berubah sejak agent mulai, dari `git diff --stat`, termasuk yang sudah di-commit,
- file baru yang dibuatnya dan belum di-commit,
- branch tempatnya bekerja, kalau ada yang disebutkan,
- untuk cloud agent, tautan pull request.

Membatalkan eksekusi menghentikan agent, termasuk cloud agent. Di komputer, proses agent dihentikan paksa, jadi agent tidak terus bekerja setelah kamu menghentikan eksekusi.

## Opsi yang bisa diatur bot

| Opsi | Artinya |
| --- | --- |
| Folder | Folder proyek. Di komputermu, folder ini harus berada di dalam folder bersama. |
| Branch | Branch tempat bekerja. Branch yang sudah ada di-checkout apa adanya; branch yang belum ada akan dibuat. Untuk Codex di komputermu, perubahannya di-commit di branch ini untuknya. |
| Repositori | Khusus cloud: URL repositori GitHub. Wajib untuk cloud agent. |
| Buka pull request | Khusus cloud: buka pull request saat selesai. |
| Batas waktu | 1 hingga 120 menit. Default-nya 30 menit di komputer dan 60 menit di cloud. |

## Persetujuan dan keamanan

Menyerahkan tugas coding adalah tindakan berisiko sedang, dan berisiko tinggi saat mungkin membuka pull request, jadi mengikuti pengaturan [otonomi](/guide/autonomy) dan persetujuan botmu.

Seberapa banyak yang boleh dilakukan setiap agent sendiri bergantung pada tempatnya berjalan:

- Di komputermu, Claude Code berjalan dengan `--permission-mode acceptEdits` dan sandbox-nya sendiri aktif, jadi Claude Code bisa mengedit file dan menjalankan perintah (tes, git) tanpa bertanya, sementara sandbox menjaga penulisannya tetap di dalam folder proyek. Codex berjalan dengan `--sandbox workspace-write`, yang melakukan hal yang sama kecuali menjaga `.git` tetap baca saja, jadi Codex tidak bisa melakukan commit. Saat sebuah branch disebutkan, Casama meng-commit perubahan Codex di branch itu saat Codex selesai, hanya file yang diubah Codex; file yang sudah kamu ubah sebelum Codex mulai dibiarkan apa adanya. Cursor berjalan dengan `--force`, dan Pi apa adanya: keduanya tidak menjaga perintah tetap di dalam proyek, jadi bisa menjalankan perintah apa pun dengan akses penggunamu. Folder bersamamu dan izin **Jalankan perintah** di aplikasi desktop tetap berlaku, dan tindakan berisiko tinggi di komputermu selalu bertanya.
- Di komputer bot, Claude Code berjalan dengan `--dangerously-skip-permissions` dan Codex dengan `--dangerously-bypass-approvals-and-sandbox`, karena komputer itu sendiri adalah sandbox.

## Batasan

- Perintah penyiapan dan pembantu git di sekitar coding agent (seperti menginstal CLI-nya atau memeriksa `git diff`) habis waktu setelah 2 menit. Eksekusi coding agent itu sendiri memakai batas waktu 1–120 menit di atas (default 30 menit di komputer, 60 di cloud).
- Pi, T3 Code, Kimi Code, dan agent milikmu sendiri hanya berjalan di komputermu, dengan akunmu sendiri. Semuanya belum bisa disiapkan di komputer bot.
- Gemini CLI, OpenCode, dan Cline belum tercantum: semuanya belum lolos uji coba nyata.
- Cloud agent hanya Cursor. Agent lain bisa ditambahkan saat mereka menerbitkan API untuk memulai tugas.
- Codex di komputer bot butuh `OPENAI_API_KEY`; masuk dengan paket ChatGPT di sana belum didukung.
- Hanya cloud agent yang membuka pull request. Di komputer, agent bekerja di sebuah branch, dan kamu atau bot yang mem-push-nya.
- Dukungan cloud agent Cursor dibuat dari dokumentasi publik Cursor dan diuji dengan layanan tiruan, belum dengan Cursor itu sendiri.

## Terkait

- [Komputermu sendiri](/guide/companion)
- [Komputer](/guide/computers)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Proyek dan papan tiket](/guide/projects)
- [Batasan](/guide/limits)
