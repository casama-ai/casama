# Batasan

Setiap batas bawaan, batas waktu, anggaran dan plafon di Casama, apa yang terjadi saat eksekusi atau panggilan mencapainya, dan apakah kamu bisa mengubahnya. Untuk apa yang terjadi saat eksekusi latar belakang atau chat berakhir karena batas, lihat [Saat eksekusi mencapai batas](/guide/usage#when-a-run-hits-a-limit); untuk panggilan langsung, lihat [Saat panggilan langsung berakhir karena batas](#when-a-live-call-ends-for-a-limit).

## Eksekusi, sapaan dan anggaran

| Batas | Bawaan | Saat tercapai | Bisa kamu ubah? | Detail |
| --- | --- | --- | --- | --- |
| Langkah per eksekusi | Menurut paket: Gratis 40, Plus 60, Pro 100, Max 150; 100 untuk host mandiri | Bot menyebutkan sampai mana pekerjaannya, dan eksekusi berakhir dengan `max_steps_exceeded`; ketuk **Lanjutkan** untuk meneruskan | Mengikuti paketmu | [Penggunaan](/guide/usage#other-limits-on-every-run) |
| Langkah per sapaan (ringkasan dan tinjauan) | 8 (plus 8.000 karakter per pembacaan aplikasi) | Sapaan berakhir dengan `max_steps_exceeded`; hasil aplikasi yang panjang dipangkas | Tidak (tetap) | [Rutinitas](/guide/routines#check-ins) |
| Waktu per eksekusi | 30 menit | Eksekusi berakhir dengan `wall_time_exceeded` | Tidak (tetap) | [Penggunaan](/guide/usage#other-limits-on-every-run) |
| Anggaran bot per eksekusi | $1 | Eksekusi berakhir dengan `budget_exceeded` | Ya (CLI, API, atau bot yang mengelola bot) | [Penggunaan](/guide/usage#bot-budgets) |
| Anggaran harian bot | $10 (hari UTC) | Eksekusi aktif berhenti dan eksekusi baru ditolak (`daily_budget_exceeded`) sampai tengah malam UTC | Ya (CLI, API, atau bot yang mengelola bot) | [Penggunaan](/guide/usage#bot-budgets) |
| Panggilan aplikasi berbayar per eksekusi (akun Composio server) | 40 panggilan | Panggilan berikutnya berhenti dan bot bertanya sebelum melanjutkan; pesanmu berikutnya mendapat jatah baru. Pekerjaan massal memakai alat batch | Tidak (tetap) | [Koneksi](/guide/connections#composio-and-pipedream) |
| Anggaran dan waktu subagent | 20% dari sisa anggaran induk (min $0.01); bawaan 10 menit (hingga 1 jam) | Subagent berhenti dan mengembalikan statusnya ke induk | Bot induk bisa meminta anggaran lebih kecil atau mengatur waktu hingga 1 jam | [Bot bersama](/guide/bots-together#subagents) |
| Subagent paralel | Hingga 5 sekaligus (berbagi 40% dari sisa anggaran) | Bot menunggu kelompok itu selesai sebelum memulai lagi | Tidak (tetap) | [Bot bersama](/guide/bots-together#subagents) |
| Kedalaman delegasi antar-bot | Sedalam 3 tingkat | Delegasi yang lebih dalam atau putaran kembali ke bot yang sudah ada di rantai ditolak | Tidak (tetap) | [Bot bekerja sama](/guide/bots-together#hand-a-task-to-another-bot) |
| Pengaman putaran | Langkah pengubah identik ke-3 berturut-turut diblokir; 5 langkah gagal berturut-turut mengakhiri eksekusi | Eksekusi berhenti dengan `stuck_looping`, menyebutkan apa yang sudah selesai, dan menawarkan Lanjutkan | Tidak (tetap) | [Otonomi](/guide/autonomy#the-loop-guard) |
| Menunggu persetujuan atau pengambilalihan layar | 24 jam | Permintaan kedaluwarsa dan dihitung sebagai ditolak atau diabaikan | Tidak (tetap) | [Otonomi](/guide/autonomy#approvals) |
| Waktu tunggu aplikasi AI yang terhubung (`ask_bot`) dan agen A2A eksternal | 10 menit | Pemanggil menerima `waiting_approval` atau status waktu habis | Tidak (tetap) | [MCP](/guide/mcp), [Bot bekerja sama](/guide/bots-together) |
| Eksekusi bersamaan per ruang kerja | 5 eksekusi aktif (20 per worker) | Eksekusi tambahan menunggu di antrean sampai ada slot kosong | Host mandiri: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Konfigurasi](/self-hosting/configuration#models-and-ai-gateway) |

## Alat, coding agent, dan komputer

| Batas | Bawaan | Saat tercapai | Bisa diubah? | Detail |
| --- | --- | --- | --- | --- |
| Batas waktu perintah shell | 10 menit (bot bisa meminta hingga 1 jam) | Perintah dihentikan dan mengembalikan galat waktu habis ke eksekusi | Bot bisa memberi hingga 3.600 dtk per perintah | [Komputer](/guide/computers#limits) |
| Batas waktu aksi browser | 90 detik | Langkah gagal dengan galat browser | Tidak (tetap) | [Komputer](/guide/computers#the-browser-and-sign-ins) |
| Tunggu kunci browser antar-chat | 90 detik | Chat/bot kedua lanjut tanpa browser atau memberitahumu bahwa ia sedang menunggu | Tidak (tetap) | [Komputer](/guide/computers#the-browser-and-sign-ins) |
| Batas waktu aksi desktop | 60 detik | Langkah gagal dengan galat desktop | Tidak (tetap) | [Komputer](/guide/computers#limits) |
| Eksekusi coding agent | 30 mnt di komputer; 60 mnt di cloud | Proses agen atau tugas cloud dihentikan | Bot atau agen kustom bisa mengatur 1–120 mnt | [Coding agent](/guide/coding-agents#options-the-bot-can-set) |
| Perintah pembantu alat coding (install, git diff) | 2 menit | Langkah pembantu gagal dengan galat waktu habis | Tidak (tetap) | [Coding agent](/guide/coding-agents#limits) |
| Tidur saat komputer menganggur | 5 menit tanpa dipakai | Folder home disimpan dan komputer berhenti | Ya, per komputer: 5, 15, 30, atau 60 mnt | [Komputer](/guide/computers#sleep-and-wake) |
| Jeda otomatis tampilan langsung | 5 menit tanpa input atau kerja bot | Bertanya **Masih menonton?**, lalu menjeda stream agar komputer bisa tidur | Tidak (tetap) | [Komputer](/guide/computers#live-view) |
| Pengembalian kendali tampilan langsung | 15 menit tanpa input | Kendali kembali ke bot secara otomatis | Tidak (tetap) | [Komputer](/guide/computers#take-control-and-hand-back) |
| Sambung ulang tampilan langsung | ~45 detik | Beralih ke tangkapan layar dengan **Coba lagi** | Tidak (tetap) | [Komputer](/guide/computers#live-view) |
| Titik pemulihan | Yang otomatis berjarak 10 mnt; menyimpan 20 terakhir atau 7 hari | Penghapusan beruntun melewati titik otomatis tambahan; titik terlama dihapus | Bot atau orang bisa menyimpan titik pemulihan manual kapan saja | [Komputer](/guide/computers#restore-points) |
| Zip unduh semua file | 1 GB (`~/workspace`) | Folder yang lebih besar tidak bisa di-zip dalam satu unduhan | Tidak (tetap) | [Komputer](/guide/computers#manage-a-computer) |
| Batas waktu perintah / pertanyaan pendamping lokal | 10 menit menunggu jawabanmu | Pertanyaan kedaluwarsa dan dianggap ditolak | Tidak (tetap) | [Komputermu sendiri](/guide/companion) |

## Suara, panggilan langsung, dan dering bot

Pemilik server host mandiri bisa mengubah batas panggilan dan dering di **Admin console → Services → Call limits** (atau `GET`/`PUT /v1/admin/call-limits`).

| Batas | Bawaan | Saat tercapai | Bisa diubah? | Detail |
| --- | --- | --- | --- | --- |
| Tutup panggilan yang sepi | 60 detik tanpa suara | Aplikasi menutup panggilan (dijeda saat tugas berjalan atau panggilan ditahan) | Konsol admin: `silence_seconds` (20–900 dtk) | [Suara](/guide/voice#the-call-screen) |
| Panggilan langsung terlama | 60 menit | Bot memberi peringatan sebelum selesai, berpamitan, lalu panggilan ditutup | Konsol admin: `max_call_minutes` (5–240 mnt) | [Suara](/guide/voice#the-call-screen) |
| Peringatan sebelum batas | ~60 detik sebelum batas durasi atau pengeluaran | Bot memberi peringatan dalam satu kalimat singkat sebelum menutup | Konsol admin: `warning_seconds` (15–300 dtk, maks. setengah durasi panggilan) | [Suara](/guide/voice#the-call-screen) |
| Pembersihan panggilan terbengkalai | 60 detik tanpa heartbeat dari aplikasi | Server mengakhiri panggilan dan menyelesaikan tagihan (`heartbeat_seconds` 15 dtk, 5–60 dtk) | Konsol admin: `abandoned_seconds` (60–900 dtk) | [Suara](/guide/voice#the-call-screen) |
| Panggilan langsung berbayar bersamaan per ruang kerja | 3 panggilan terbuka | Panggilan baru ditolak dengan `429 too_many_calls` | Tidak (tetap) | [Suara](/guide/voice) |
| Cadangan awal panggilan langsung (Casama Cloud) | Kredit untuk minimal 2 menit | Panggilan ditolak (`out_of_credits`) sebelum tersambung | Tambah kredit atau upgrade paket | [Suara](/guide/voice) |
| Batas waktu dering bot | 45 detik | Berhenti berdering dan mengirim notifikasi panggilan tak terjawab | Tidak (tetap) | [Suara](/guide/voice#when-a-bot-calls-you) |
| Batas dering harian bot | 3 dering sehari untuk semua bot | Berhenti berdering, mengirim notifikasi, dan memberi tahu bot alasannya. Dering yang tidak sampai ke perangkat mana pun tidak dihitung | Konsol admin: `ring_daily_cap` (0–20; `0` mematikan dering) | [Suara](/guide/voice#when-a-bot-calls-you) |
| Jeda dering per bot | 30 menit antar-dering | Bot yang sama menunggu sebelum berdering lagi dan mengirim notifikasi sebagai gantinya. Dering yang tidak sampai ke perangkat mana pun tidak dihitung | Konsol admin: `ring_cooldown_minutes` (0–1440 mnt) | [Suara](/guide/voice#when-a-bot-calls-you) |
| Pengalihan alat saat panggilan | ~12 detik | Alat yang lebih lama pindah ke chat dan bot memberitahumu saat sudah siap | Tidak (tetap) | [Suara](/guide/voice#the-call-screen) |
| Konteks panggilan dan persona | 1.500 karakter pertama instruksi; hingga 20 giliran sebelumnya (~600 token); jendela bergulir langsung ~5 mnt | Giliran langsung terlama dipangkas (8.000 → 3.000 token); semuanya tetap tersimpan di chat | Host mandiri: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Suara](/guide/voice#the-call-screen), [Konfigurasi](/self-hosting/configuration#advanced-settings) |
| Klip bacakan | 4.000 karakter | Balasan yang lebih panjang dibacakan sampai batasnya | Tidak (tetap) | [Suara](/guide/voice) |

## Saat panggilan langsung berakhir karena batas

Berbeda dengan eksekusi chat dan rutinitas (yang langsung berakhir dengan kode eksekusi gagal di [Saat eksekusi mencapai batas](/guide/usage#when-a-run-hits-a-limit)), panggilan langsung berusaha ditutup dengan rapi agar kamu tidak terpotong di tengah kalimat.

### Sebelum panggilan dimulai

Di Casama Cloud (atau server mana pun yang menerapkan tagihan/kuota), memulai panggilan akan memeriksa sisa ruang sebelum membuka sesi. Jika batas sudah tercapai, panggilan tidak dimulai:

- **Kredit habis** (`out_of_credits`): cadangan panggilan di ruang kerja tersisa kurang dari 2 menit; aplikasi membuka lembar kredit atau paywall.
- **Batas harian paket** (`cloud_daily_cap`): ruang kerja Casama Cloud mencapai batas pengeluaran harian model/suaranya (direset tengah malam UTC).
- **Kuota bulanan ruang kerja** (`quota_exceeded`): ruang kerja host mandiri mencapai batas pengeluaran bulanannya.
- **Anggaran harian bot** (`daily_budget_exceeded`): bot mencapai anggaran hariannya untuk hari UTC tersebut.
- **Terlalu banyak panggilan terbuka** (`too_many_calls`): sudah ada 3 panggilan berbayar yang aktif di ruang kerja.

### Di tengah panggilan

Pada panggilan yang di-relay (Casama Cloud, atau host mandiri dengan `LIVE_CALL_RELAY=on`), server memeriksa sisa waktu dan ruang setiap 20 detik:

1. **Peringatan (sisa ~60 detik):** Bot mendapat prompt untuk memberitahumu dalam satu kalimat singkat bahwa panggilan hampir mencapai batasnya.
2. **Pamit dan tutup dengan rapi:** Saat batas tercapai (atau sisa ruang kurang dari 20 detik), bot mengucapkan salam pamit singkat 1–2 kalimat yang menjelaskan alasannya dan menyebutkan bahwa apa pun yang sudah dimulai berlanjut di chat. Setelah pemutaran selesai (paling lama 30 detik), server menutup panggilan dengan rapi (aplikasi tidak menyambung ulang otomatis), menyelesaikan penggunaan, dan memasang kartu rekap panggilan di chat.

| Alasan berakhir (`end_reason`) | Mengapa panggilan berakhir |
| --- | --- |
| `max_length` | Mencapai batas panggilan terlama (60 menit secara bawaan) |
| `credits` | Kredit ruang kerja habis |
| `daily_cap` | Paket Casama Cloud mencapai batas pengeluaran hariannya (direset tengah malam UTC) |
| `quota` | Ruang kerja mencapai kuota pengeluaran bulanannya |
| `bot_budget` | Bot mencapai anggaran hariannya (direset tengah malam UTC) |
| `silent` | Panggilan sepi ditutup karena menganggur (60 dtk tanpa suara atau tugas berjalan) atau pembersihan panggilan terbengkalai (60 dtk tanpa heartbeat aplikasi) |
| `hung_up` | Kamu (atau panggilan lain yang menggantikannya) mengakhiri panggilan |

Pada panggilan yang tersambung langsung ke Gemini dengan kunci Google AI milikmu sendiri (`LIVE_CALL_RELAY=off`), server tidak berada di jalur audio, jadi aplikasi sendiri yang menerapkan penutupan saat hening dan penutupan panggilan terlama, sementara pembersihan panggilan terbengkalai di server menangani aplikasi yang terputus.

## Notifikasi, ruang kerja, dan paket Casama Cloud

| Batas | Bawaan | Saat tercapai | Bisa diubah? | Detail |
| --- | --- | --- | --- | --- |
| Push proaktif yang tidak mendesak | 5 per bot per hari (zona waktu pengguna; ringkasan tidak dihitung) | Push tambahan berprioritas normal menunggu di kotak masukmu sampai ringkasan pagi berikutnya | Tidak (push mendesak dan balasan tidak dihitung) | [Perhatian](/guide/attention#attention-rules-when-youre-busy) |
| Jam tenang | 22.00 sampai 07.00 | Push tidak mendesak dan sapaan terjadwal menunggu sampai jam tenang berakhir | Ya, di Pengaturan atau per bot | [Perhatian](/guide/attention#set-quiet-hours) |
| Porsi sapaan dari batas harian (Casama Cloud) | 40% untuk semua sapaan | Sapaan berhenti untuk hari itu agar chat-mu sendiri tetap punya ruang | Tidak (tetap) | [Rutinitas](/guide/routines#check-ins) |
| Kode dan tautan undangan ruang kerja | Kode: 48 jam; undangan email: 7 hari; tautan kustom: 1, 7, 30 hari atau tanpa batas (1, 5, 25 kali atau tak terbatas) | Undangan kedaluwarsa ditolak; percobaan undangan yang salah dikunci setelah 10 kali dalam 10 menit | Admin memilih masa berlaku/jumlah pemakaian untuk tautan kustom | [Ruang kerja](/guide/workspaces#invite-people) |
| Ruang kerja Casama Cloud per orang | Hingga 5 ruang kerja milik sendiri | Membuat ruang kerja lain diblokir | Tidak (tetap) | [Penggunaan](/guide/usage#plans) |
| Hadiah undang teman | Hingga 20 teman berhadiah (masing-masing kredit $2); kode dimasukkan dalam 7 hari setelah daftar | Undangan tambahan tidak memberi hadiah kredit | Tidak (tetap) | [Penggunaan](/guide/usage#invite-friends) |
| Kuota ruang kerja host mandiri | Tak terbatas kecuali diatur | Memblokir bot atau eksekusi baru setelah melewati pengeluaran bulanan (`quota_exceeded`) | Konsol admin → **Workspaces** → **Edit kuota** | [Penggunaan](/guide/usage#workspace-quotas) |
| Alamat email bot | Gratis 1, Plus 2, Pro 5, Max 15 per ruang kerja; klaim per tahun: jumlah itu ditambah 3 | Mengklaim alamat lain diblokir | Upgrade, atau lepaskan satu | [Alamat email bot](/guide/bot-email) |
| Email bot terkirim | Gratis 20, Plus 50, Pro 150, Max 300 sehari; ke orang baru tidak ada di Gratis, lalu 10, 30, 100 | Pengiriman berhenti untuk hari itu. Menghapus email terkirim tidak mereset batasnya | Tidak (tetap) | [Alamat email bot](/guide/bot-email#writing-to-new-people) |
| Ukuran kotak surat bot | Gratis 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB per alamat, termasuk email asli dan file-filenya | Pemberitahuan di 90%; saat penuh, email baru ditolak dengan "mailbox full" | Hapus email lama, atau upgrade | [Alamat email bot](/guide/bot-email#limits) |
| Email dari orang asing yang disimpan | 30 hari | Dihapus otomatis | Tidak (tetap) | [Alamat email bot](/guide/bot-email) |
| Email asli (`.eml`) | 30 hari | Dihapus otomatis; teks dan filenya tetap ada | Tidak (tetap) | [Alamat email bot](/guide/bot-email#storage-and-deleting-mail) |

### Batas paket Casama Cloud

| Paket | Bot | Komputer (berjalan bersamaan) | Jam komputer / bulan | Batas harian model & suara | Orang | Penyimpanan pustaka | Server Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Tak terbatas | 5 (2) | 100 | $10 | 3 (+tambahan berbayar) | 50 GB | 3 |
| **Max** | Tak terbatas | 10 (2) | 300 | $25 | 10 (+tambahan berbayar) | 200 GB | 10 |

Lihat [Paket dan kredit Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) untuk aturan paket lengkap, jatah uji coba, dan batas frekuensi sapaan.

## Terkait

- [Penggunaan, anggaran, dan paket](/guide/usage)
- [Suara dan panggilan](/guide/voice)
- [Komputer](/guide/computers)
- [Coding agent](/guide/coding-agents)
- [Rutinitas dan pemicu](/guide/routines)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Konfigurasi host mandiri](/self-hosting/configuration)
