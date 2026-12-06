# CLI

`casama` adalah klien command-line untuk Casama. Klien ini bisa berbicara dengan server Casama mana pun: masuk, mengelola ruang kerja dan orang-orangnya, kunci model, dan bot, chat dengan bot dan melihatnya bekerja, membaca dan mengelola percakapan, persetujuan, rutinitas, tugas, pemantau, memori, keahlian, plugin, aplikasi, rahasia, pengetahuan, kanal, proyek, Pustaka, dan penagihan, menjangkau komputer bot, memindahkan rutinitas dan keahlian sebagai file, serta menjalankan servermu sendiri. Setiap perintah bisa mencetak JSON untuk skrip.

## Instalasi

### Homebrew (macOS dan Linux)

```sh
brew install stackwares/tap/casama
```

### Binary rilis

Setiap rilis CLI di [GitHub](https://github.com/casama-ai/casama-releases/releases) (dengan tag `cli-v<version>`) punya binary native untuk setiap platform, dengan file checksum SHA-256 di sebelahnya:

| Platform | File |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Binary-nya mandiri: tidak perlu runtime Dart.

### Dari kode sumber

Dengan [Dart SDK](https://dart.dev/get-dart) 3.13 atau yang lebih baru dan clone repositori:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Hubungkan dan masuk

CLI berbicara dengan Casama Cloud (`https://api.casama.ai`) sampai kamu mengarahkannya ke tempat lain. Untuk servermu sendiri, simpan alamatnya sekali, lalu login:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` meminta kata sandimu (atau membaca `CASAMA_PASSWORD`). Jika akunmu memakai login dua langkah, perintah ini meminta kode dari aplikasi autentikatormu (atau menerima `--code`, atau `CASAMA_2FA_CODE`). Dengan `--magic-link`, perintah ini mengirim kode sekali pakai ke emailmu dan memintamu mengetiknya, bukan memakai kata sandi. Dalam skrip, masuk dengan kode dalam dua kali jalan: `casama login -e <email> --magic-link </dev/null` mengirim email lalu berhenti (tidak ada kode di input-nya), lalu `casama login -e <email> --magic-code <code>` masuk tanpa mengirim email lagi.

Sebagian besar perintah bekerja dalam satu ruang kerja. Atur default agar kamu tidak perlu memberikan `--org` setiap kali:

```sh
casama org list
casama org use acme
```

### Lokasi pengaturan

| File | Isinya |
| --- | --- |
| `~/.config/casama/config.json` | `api_url` yang tersimpan dan `org` default |
| `~/.config/casama/session.json` | Sesimu (access token dan refresh token), hanya bisa dibaca olehmu |

Di Windows foldernya adalah `%APPDATA%\casama`. Atur `CASAMA_CONFIG_DIR` untuk memakai folder lain, misalnya satu per server. CLI memperbarui sesinya sendiri; `casama logout` menghapusnya.

Alamat API diambil dari, secara berurutan: `--api`, `CASAMA_API_URL`, `api_url` yang tersimpan, dan terakhir `https://api.casama.ai` (Casama Cloud). `casama config` menampilkan yang sedang dipakai.

## Opsi global

| Opsi | Arti |
| --- | --- |
| `--api <url>` | URL dasar API untuk perintah ini |
| `--json` | Cetak JSON, bukan teks (lihat [Skrip](#scripting-with-json)) |
| `--version` | Cetak versi CLI |
| `-h`, `--help` | Bantuan untuk perintah apa pun, juga `casama help <command>` |

Letakkan opsi global sebelum perintah: `casama --json bot list`.

Banyak perintah menerima `--org` (`-o`): slug atau ID ruang kerja. Tanpa opsi itu, perintah memakai default dari `casama org use`. Bot bisa disebut dengan ID atau nama (tidak peka huruf besar-kecil).

Perintah yang menghapus, mencabut, mereset, atau mengeluarkan uang hanya menyebutkan apa yang akan dilakukannya kecuali kamu memberikan `--yes` (`-y`). Dengan `--json` perintah itu mencetak `{"would": ..., "confirm": "--yes"}`. Opsi teks panjang (`--persona`, `--instructions`, `--notes` dan sejenisnya) menerima `@file` untuk membaca teks dari file.

## Perintah

### Akun dan login

| Perintah | Fungsinya |
| --- | --- |
| `casama config [--api-url <url>]` | Menampilkan alamat API dan folder konfigurasi; dengan `--api-url`, menyimpan alamat itu |
| `casama signup --email <email> [--password <pw>]` | Membuat akun. Jika server mengirim email konfirmasi, konfirmasikan dulu, lalu login. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Login. `-e` adalah singkatan `--email`. `--code` adalah kode login dua langkah; `--magic-code` adalah kode sekali pakai yang dikirim lewat email. |
| `casama logout` | Melupakan sesi yang tersimpan |
| `casama whoami` | Emailmu dan ruang kerjamu beserta peranmu di masing-masing |
| `casama pair` | Menampilkan kode QR yang memasukkan ponsel sebagai dirimu, di server yang dituju CLI ini. Kode hanya berlaku sekali, selama lima menit. Jangan dibagikan: siapa pun yang memindainya akan masuk sebagai dirimu. |
| `casama account export [-o <file.zip>]` | Mengunduh semua yang bisa kamu lihat sebagai ZIP berisi file JSON (default `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Menghapus akunmu dan ruang kerja yang hanya kamu miliki sendiri, setelah masa tenggang. Memintamu mengetik email kecuali kamu memberikan `--confirm`. |

`--email` juga bisa berasal dari `CASAMA_EMAIL`, dan `--password` dari `CASAMA_PASSWORD`.

`pair` bekerja dengan server mana pun, termasuk Casama Cloud. Jika server hanya menjawab di komputer atau jaringanmu sendiri, `pair` akan memberitahukannya: ponsel di tempat lain memerlukan [akses jarak jauh](#self-hosting-selfhost) lebih dulu (`casama selfhost remote on`).

### Ruang kerja: `org` dan `invite`

| Perintah | Fungsinya |
| --- | --- |
| `casama org list` | Ruang kerjamu: slug, nama, dan peran |
| `casama org create <name> [--slug <slug>]` | Membuat ruang kerja; kamu menjadi pemiliknya |
| `casama org use <slug or id>` | Mengatur ruang kerja default untuk perintah lain |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Mengundang seseorang ke ruang kerja default, atau `--org` (peran default-nya `member`) |
| `casama invite accept <token>` | Bergabung ke ruang kerja dengan token undangan |
| `casama org members` | Orang-orang di ruang kerja dan perannya |
| `casama org invites` | Undangan email yang tertunda |
| `casama org invite-resend <invite id>` | Mengirim ulang email undangan yang tertunda |
| `casama org invite-revoke <invite id> [--yes]` | Membatalkan undangan yang tertunda |
| `casama org invite-batch <file> [--role member\|admin]` | Mengundang banyak orang dari file berisi alamat email |
| `casama org invite-links` | Tautan undangan yang bisa dipakai orang untuk bergabung |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Membuat tautan undangan |
| `casama org invite-link-delete <link id> [--yes]` | Menonaktifkan tautan undangan |
| `casama org requests` | Orang yang menunggu untuk bergabung lewat tautan yang memerlukan persetujuan |
| `casama org request <request id> approve\|deny` | Menyetujui atau menolak permintaan bergabung |
| `casama org rename <new name>` | Mengubah nama ruang kerja |
| `casama org settings [key=value ...]` | Menampilkan pengaturan ruang kerja, atau mengubah sebagian |
| `casama org mcp-keys` | Kunci yang dipakai alat lain untuk menjangkau ruang kerja lewat MCP |
| `casama org mcp-key-create <name>` | Membuat kunci MCP. Kunci hanya ditampilkan sekali. |
| `casama org mcp-key-delete <key id> [--yes]` | Mencabut kunci MCP; alat yang memakainya berhenti berfungsi |
| `casama org git-sync` | Menampilkan sinkronisasi Git untuk file ruang kerja |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Mengatur atau mengubah repositori Git yang disinkronkan dengan file ruang kerja |
| `casama org git-sync-run` | Sinkronkan dengan Git sekarang |
| `casama org git-sync-off [--yes]` | Menghapus pengaturan sinkronisasi Git |
| `casama org encryption` | Menampilkan status enkripsi ruang kerja. Perubahan kunci hanya lewat API. |

Semua perintah `org` kecuali `list`, `create` dan `use` menerima `--org`. Jika server tidak punya penyedia email, `org invite` mencetak baris `casama invite accept <token>` untuk kamu kirim sendiri ke orang itu.

### Kunci model: `credential`

Kunci model disimpan di vault server dan tidak pernah ditampilkan lagi. `key` adalah alias untuk `credential`.

| Perintah | Fungsinya |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Menambahkan kunci. Meminta kuncinya (atau membaca `CASAMA_MODEL_KEY`) jika `--key` tidak ada. `--label` default-nya `Default`. |
| `casama credential list` | Kunci di ruang kerja: ID, penyedia, label, 4 karakter terakhir, dan status pengujian. Paket ChatGPT menampilkan akun dan statusnya sebagai gantinya. |
| `casama credential test <id> [--model <model>]` | Memeriksa kunci dengan panggilan satu token. Keluar dengan kode 1 jika gagal. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Menghubungkan paket ChatGPT-mu di browser agar bot-botmu bisa berjalan dengannya, bukan dengan kunci API. Hanya kamu yang bisa memakai paket itu. `--no-browser` hanya mencetak tautannya. |
| `casama credential remove <id>` | Menghapus kunci (login ChatGPT dicabut lebih dulu) |

`add`, `list` dan `chatgpt` menerima `--org`. `--provider` adalah salah satu dari: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Untuk `openai_compatible`, berikan `--base-url` (misalnya `http://localhost:11434/v1`); kuncinya opsional. Hubungkan `chatgpt` dengan `credential chatgpt`, bukan `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bot: `bot`

| Perintah | Fungsinya |
| --- | --- |
| `casama bot list` | Bot yang bisa kamu pakai: ID, nama, status, model utama, dan visibilitas |
| `casama bot create <name> --credential <id> [options]` | Membuat bot |
| `casama bot show <bot>` | Model, otonomi, anggaran, visibilitas, dan persona bot |
| `casama bot export <bot> [--out <file>] [--memories]` | Bot sebagai file yang bisa dibagikan. File ini tidak berisi kunci, dan memori hanya ada dengan `--memories`. Mencetaknya kecuali `--out` diberikan. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Membuat bot dari file buatan `bot export`. Memori dan rutinitas ikut dibawa kecuali kamu mematikannya. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Membuat tautan yang memungkinkan orang lain menambahkan salinan bot. Secara default berlaku 30 hari (1 sampai 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Menampilkan sapaan proaktif bot, atau mengubahnya: waktu ringkasan harian, seberapa sering memindai (1 sampai 24 jam), dan batas pengeluaran per hari (maksimal 100) |
| `casama bot starters <bot>` | Pesan pertama yang disarankan untuk chat bot yang masih kosong |

Opsi untuk `bot create`:

| Opsi | Arti |
| --- | --- |
| `-k`, `--credential <id>` | Kunci model untuk model-model bot (wajib) |
| `-m`, `--model <model>` | Model utama. Default-nya adalah default server untuk penyedia kunci tersebut, atau, jika tidak ada (paket ChatGPT, endpoint kustom), model pertama yang dicantumkan kunci itu. |
| `--fallback <model>` | Model cadangan dengan kunci yang sama; ulangi untuk menambah lebih banyak, secara berurutan |
| `--cheap-model <model>` | Model yang lebih murah untuk ringkasan, memori, dan sapaan. Tanpa opsi ini, ringkasan dan memori memakai model kecil penyedia (dengan fallback ke model utama) dan sapaan memakai model utama. |
| `--persona <text>` | Instruksi, atau `@file.md` untuk membacanya dari file |
| `--autonomy <level>` | `ask_always`, `ask_risky` (default) atau `autonomous` |
| `--private` | Hanya kamu yang bisa melihat dan memakai bot ini |
| `--run-budget <usd>` | Batas pengeluaran untuk satu eksekusi |
| `--daily-budget <usd>` | Batas pengeluaran bot dalam sehari |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Dengan pesan, `chat` mengirimnya, men-stream eksekusinya, lalu keluar. Tanpa pesan, perintah ini memulai chat interaktif; baris kosong, `/exit` atau `/quit` mengakhirinya. Setiap panggilan memulai percakapan baru dan mencetak ID-nya; berikan `-c <id>` (`--conversation`) untuk melanjutkan percakapan.

Balasan dikirim ke stdout. Langkah alat (`→ tool`, `✓ result`, `✗ error`), memori, keahlian, dan ringkasan biaya dikirim ke stderr, jadi kamu bisa mem-pipe jawabannya saja:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Di terminal, tekan Ctrl+C sekali untuk membatalkan eksekusi, dua kali untuk keluar. (Di Windows, Ctrl+C menutup CLI tanpa membatalkan eksekusi; gunakan `casama runs cancel`.)

### Percakapan: `chats`

| Perintah | Fungsinya |
| --- | --- |
| `casama chats list <bot>` | Percakapan bot, dari yang terbaru |
| `casama chats show <conversation id> [--limit <n>]` | Mencetak percakapan: siapa, kapan, dan apa yang dikatakan. `-n` adalah singkatan `--limit`: hanya `n` pesan terbaru. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Mengunduh percakapan (default Markdown). Mencetaknya kecuali `--out` diberikan. |
| `casama chats rename <conversation id> <title>` | Memberi judul baru pada percakapan |
| `casama chats share <conversation id> [--stop]` | Membuat tautan publik hanya-baca; `--stop` membuat tautan berhenti berfungsi |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Mengedit pesan yang sudah terkirim. Percakapan bercabang di titik itu dan bot menjawab lagi. |
| `casama chats branch <conversation id> --from <message id>` | Beralih ke cabang yang berisi sebuah pesan (dibuat dengan mengedit pesan) |
| `casama chats message-delete <conversation id> <message id> --yes` | Menghapus satu pesan |
| `casama chats delete <conversation id> --yes` | Menghapus percakapan |
| `casama chats clear <bot> --yes` | Menghapus semua percakapan sebuah bot |

`list` dan `clear` menerima `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Eksekusi: `runs`

| Perintah | Fungsinya |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Men-stream event eksekusi sampai selesai, mulai setelah `seq` (default 0) |
| `casama runs cancel <run id>` | Membatalkan eksekusi beserta eksekusi pembantu yang dimulainya |
| `casama runs show <run id>` | Satu eksekusi: status, bot, waktu, dan biaya |
| `casama runs usage <run id>` | Apa yang dipakai sebuah eksekusi dan berapa biayanya |

`runs watch` mengejar event yang terlewat, lalu mengikuti secara langsung, dan menyambung ulang sendiri jika koneksi terputus.

### Persetujuan: `approvals`

| Perintah | Fungsinya |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Persetujuan yang diminta bot (default `pending`) |
| `casama approvals approve <approval id> [--always]` | Mengizinkan apa yang diminta bot; `--always` juga mengizinkan alat itu mulai sekarang |
| `casama approvals deny <approval id>` | Menolaknya |

### Rutinitas: `routines`

| Perintah | Fungsinya |
| --- | --- |
| `casama routines list [--bot <bot>]` | Rutinitas di ruang kerja, atau milik satu bot |
| `casama routines show <routine id>` | Satu rutinitas: jadwal, status, dan instruksi |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Membuat rutinitas untuk bot |
| `casama routines edit <routine id> [options]` | Mengubah rutinitas. Hanya opsi yang kamu berikan yang berubah. |
| `casama routines run <routine id> [--watch]` | Menjalankan rutinitas sekarang; `-w` men-stream eksekusinya sampai selesai |
| `casama routines delete <routine id> --yes` | Menghapus rutinitas |

Opsi untuk `routines create` dan `routines edit`:

| Opsi | Arti |
| --- | --- |
| `--name <name>` | Nama rutinitas |
| `--schedule <cron>` | Jadwal cron, seperti `"0 9 * * 1-5"` (hari kerja pukul 9) |
| `--at <time>` | Jalankan sekali pada waktu ini sebagai gantinya, seperti `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Apa yang harus dilakukan bot, atau `@file` |
| `--timezone <zone>` | Zona IANA, seperti `Europe/Berlin` |
| `--ends-at <date>` | Berhenti setelah tanggal ini |
| `--max-runs <n>` | Berhenti setelah sekian kali eksekusi |
| `--notify`, `--no-notify` | Memberitahumu saat selesai |
| `--enable`, `--disable` | Khusus `edit`: menyalakan atau mematikan rutinitas |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Tugas: `tasks`

| Perintah | Fungsinya |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Tugas di ruang kerja. Tugas yang sudah selesai disembunyikan kecuali kamu memberikan `--all`. `-s` adalah singkatan `--status`. |
| `casama tasks add <title> [options]` | Menambahkan tugas |
| `casama tasks edit <id> [options]` | Mengubah tugas. Hanya opsi yang kamu berikan yang berubah. |
| `casama tasks done <id>` | Menandai tugas selesai |
| `casama tasks comment <id> <text>` | Menambahkan komentar |
| `casama tasks comments <id>` | Menampilkan komentar sebuah tugas |
| `casama tasks delete <id> --yes` | Menghapus tugas beserta komentarnya |

Opsi untuk `tasks add` dan `tasks edit`:

| Opsi | Arti |
| --- | --- |
| `--title <title>` | Khusus `edit`: judul baru |
| `--bot <bot>` | Memberikan tugas ke bot ini (nama atau ID) |
| `--due <date>` | Tenggat, seperti `2026-12-01` |
| `--notes <text>` | Detail, atau `@file` |
| `--status <status>` | `todo` (default untuk `add`), `in_progress`, `in_review`, `blocked` atau `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` atau `none` |
| `--label <label>` | Khusus `add`: sebuah label; ulangi untuk menambah lebih banyak |
| `--done` | Khusus `edit`: menandainya selesai |

### Pemantau: `watchers`

Pemantau memeriksa sebuah halaman dan membangunkan bot saat halaman itu berubah.

| Perintah | Fungsinya |
| --- | --- |
| `casama watchers list <bot>` | Pemantau milik sebuah bot |
| `casama watchers add <bot> <url> [options]` | Memantau sebuah halaman |
| `casama watchers edit <id> --pause\|--resume` | Berhenti memeriksa untuk sementara, atau mulai lagi |
| `casama watchers delete <id> --yes` | Menghentikan dan menghapus pemantau |

Opsi untuk `watchers add`:

| Opsi | Arti |
| --- | --- |
| `--name <name>` | Nama untuk pemantau (default: alamatnya) |
| `--anchor <text>` | Bandingkan mulai dari teks ini (label tepat sebelum bagian yang penting) |
| `--chars <n>` | Berapa karakter setelah anchor yang dibandingkan |
| `--condition <words>` | Perubahan seperti apa yang layak membangunkan bot, dalam kata-kata |
| `--every <minutes>` | Periksa setiap sekian menit |
| `--where server\|mine` | `server` membaca halaman publik; `mine` membaca halaman yang memerlukan login di browser milikmu |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Memori: `memory`

| Perintah | Fungsinya |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Memori sebuah bot, yang disematkan lebih dulu (ditandai `*`). `-s` adalah singkatan `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Mengubah teks memori atau menyematkannya agar selalu diingat |
| `casama memory delete <bot> <memory id> --yes` | Membuat bot melupakan satu memori |
| `casama memory import <bot> <file or -> [--dry-run]` | Menyimpan memori dari jawaban yang diberikan asisten lain untuk `import-prompt`; `-` membaca input standar. `--dry-run` menampilkan apa yang akan disimpan tanpa menyimpan apa pun. |
| `casama memory import-prompt` | Mencetak prompt untuk ditempel ke asisten lain (ChatGPT, Claude) agar asisten itu mencantumkan apa yang diketahuinya tentangmu |

### Penggunaan: `usage`

| Perintah | Fungsinya |
| --- | --- |
| `casama usage [--period day\|month]` | Biaya dan token per bot sejak awal hari atau bulan (default `month`). Waktu komputer yang tidak dipakai bot mana pun ditampilkan di barisnya sendiri. |

### Komputer: `computer`

Setiap perintah `computer` kecuali `status` bekerja pada satu komputer: `--computer <id>` (`-c`), atau komputer tim ruang kerja jika kamu tidak menyebutkannya. Semuanya menerima `--org`.

| Perintah | Fungsinya |
| --- | --- |
| `casama computer status` | Komputer di ruang kerja: ID, nama, status, profil, dan aktivitas terakhir |
| `casama computer start` | Menyalakan komputer, atau membangunkannya dari mode tidur |
| `casama computer stop` | Menyimpan file-nya ke penyimpanan dan menidurkannya |
| `casama computer shell` | Membuka terminal interaktif di dalamnya; ketik `exit` untuk keluar |
| `casama computer files ls [path]` | Menampilkan isi folder |
| `casama computer files get <path> [-O <local file>]` | Mengunduh file ke stdout, atau ke file dengan `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Mengunggah file |
| `casama computer files rm <path>` | Menghapus file |
| `casama computer checkpoints` | Titik pembatalan, dari yang terbaru |
| `casama computer restore <checkpoint id>` | Kembali ke sebuah titik simpan. Ini mengganti file-file komputer. |
| `casama computer checkpoint [--label <name>]` | Membuat titik pembatalan sekarang (label default `Saved from the CLI`) |
| `casama computer restart` | Tidur lalu menyala lagi. File tetap tersimpan. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Mereset ke sistem baru, dengan file-filemu tetap tersimpan. `--erase` juga mengosongkan folder home, seperti komputer baru. Titik pemulihan disimpan lebih dulu kecuali `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Memulai ulang dengan sistem yang lebih baru sekarang. File tetap tersimpan; jendela dan program yang terbuka akan ditutup. `--force` memulai ulang meskipun ada perintah yang sedang berjalan. |
| `casama computer processes` | Program yang berjalan di komputer |
| `casama computer kill <pid>` | Menghentikan program berdasarkan PID-nya (lihat `processes`) |
| `casama computer screenshot [-O <file>]` | Menyimpan gambar layar (default `screenshot.png`) |
| `casama computer vitals` | Pemakaian CPU, memori, dan disk saat ini |
| `casama computer storage` | Ruang disk yang terpakai, per kategori |
| `casama computer storage-clean [--yes]` | Mengosongkan ruang dengan menghapus cache dan file sementara (tidak pernah `~/workspace`) |
| `casama computer history` | Apa yang terjadi pada komputer, dari yang terbaru |
| `casama computer usage` | Waktu dan biaya komputer bulan ini |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Lihat [Komputer](/guide/computers) untuk penjelasan tentang komputer bot.

### Keahlian: `skills`

| Perintah | Fungsinya |
| --- | --- |
| `casama skills catalog [query]` | Keahlian yang bisa kamu instal; tambahkan kata untuk mencari |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Menginstal keahlian dari katalog, atau keahlian dari URL GitHub. `--bot` menginstal untuk satu bot saja; `--gallery` berarti ID-nya adalah ID galeri. Keahlian dari GitHub menampilkan pratinjau lebih dulu; `--yes` menginstalnya. |
| `casama skills stats <skill id>` | Seberapa sering keahlian dipakai dan seberapa sering berhasil |
| `casama skills update <skill id> [--yes]` | Menampilkan pembaruan keahlian yang tertunda; `--yes` menerapkannya |

### Plugin: `plugins`

Plugin memasang keahlian dan alat dari repositori Git ke sebuah bot. Lihat [Plugin](/develop/plugins).

| Perintah | Fungsinya |
| --- | --- |
| `casama plugins list --bot <bot>` | Plugin yang terinstal di sebuah bot |
| `casama plugins preview <git url> [--commit <sha>]` | Apa yang akan diinstal sebuah plugin dan apa yang bisa dijangkaunya |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Menginstal plugin. Pratinjau ditampilkan lebih dulu; `--yes` menginstalnya. `--secret NAME` tanpa nilai akan meminta nilainya. `--device` menjalankannya di komputermu sendiri. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Menampilkan apa yang diubah sebuah pembaruan; `--yes` menerapkannya |
| `casama plugins settings <plugin id> key=value...` | Mengubah pengaturan plugin |
| `casama plugins remove <plugin id> --yes` | Menghapus plugin dari botnya |

### Aplikasi: `apps`

| Perintah | Fungsinya |
| --- | --- |
| `casama apps list [--connected]` | Aplikasi yang bisa kamu hubungkan (Slack, GitHub, ...) dan mana yang sudah terhubung; `--connected` hanya menampilkan koneksimu, beserta ID-nya |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Menghubungkan aplikasi. Halaman login terbuka di browsermu dan perintah ini menunggu hingga 3 menit. Metode default-nya adalah yang terbaik yang ditawarkan aplikasi; tanpa `--api-key` perintah ini akan bertanya. |
| `casama apps test <connection id \| app id \| name>` | Memeriksa apakah koneksi berfungsi dan menampilkan alat-alatnya |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Mengubah tingkat risiko alat, agar bot bertanya dulu; ulangi `--risk` untuk menambah lebih banyak |
| `casama apps remove <connection> --yes` | Memutuskan aplikasi |

### Rahasia: `secrets`

Rahasia adalah kunci API dan kata sandi yang bisa dipakai bot. CLI tidak pernah menampilkan nilainya.

| Perintah | Fungsinya |
| --- | --- |
| `casama secrets list` | Nama rahasia dan di mana rahasia itu boleh dipakai |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Menyimpan rahasia. `--host` adalah host tujuan yang diizinkan; ulangi untuk menambah lebih banyak. `--bot` membatasinya ke satu bot (default: semua); ulangi untuk menambah lebih banyak. `--kind totp` menyimpan seed dua langkah. Tanpa `--value` perintah ini akan bertanya, dan tidak ada yang ditampilkan. |
| `casama secrets remove <id \| name> --yes` | Menghapus rahasia |
| `casama secrets requests [--all]` | Rahasia yang diminta bot darimu; `--all` menyertakan permintaan yang sudah dijawab dan kedaluwarsa |
| `casama secrets fulfill <request id> [--value <secret>]` | Memberi bot rahasia yang dimintanya. Tanpa `--value` perintah ini akan bertanya. |
| `casama secrets decline <request id>` | Menolak permintaan bot |

### Pengetahuan: `knowledge`

Sumber pengetahuan adalah situs web, repositori, dan file yang bisa dicari bot.

| Perintah | Fungsinya |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Sumber pengetahuan ruang kerja, atau milik satu bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Menambahkan sumber |
| `casama knowledge sync <id>` | Membaca ulang sumber sekarang |
| `casama knowledge remove <id> --yes` | Menghapus sumber beserta apa yang sudah dibaca darinya |

Opsi untuk `knowledge add`:

| Opsi | Arti |
| --- | --- |
| `-b`, `--bot <bot>` | Memberikan sumber ke satu bot saja (default: seluruh ruang kerja) |
| `--url <url>` | Situs web yang dibaca |
| `--max-pages <n>` | Jumlah halaman yang dibaca dari situs web |
| `--repo <url>` | URL repositori GitHub |
| `--sync-every-hours <n>` | Seberapa sering repositori dibaca ulang |
| `-f`, `--file <file>` | File yang diunggah; ulangi untuk menambah lebih banyak |
| `--integration <id>` | ID koneksi untuk dibaca, dipakai bersama `--documents` |
| `--documents <json>` | Daftar JSON berisi `{tool, args, title}`, atau `@file` |

### Kanal: `channels`

Kanal adalah tempat bot bisa dihubungi.

| Perintah | Fungsinya |
| --- | --- |
| `casama channels list --bot <bot>` | Kanal sebuah bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Menambahkan kanal. `<kind>` adalah `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` atau `jira`. Setiap opsi bisa diulang; `--secret key` tanpa nilai akan meminta nilainya. Untuk Slack gunakan `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Menghubungkan bot ke Slack. Perintah ini membuka halaman instalasi Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Mengganti nama kanal, mengganti pengirim yang diizinkan, atau menyalakan atau mematikannya |
| `casama channels events <id>` | Pesan terbaru yang masuk dan keluar dari kanal |
| `casama channels remove <id> --yes` | Menghapus kanal |

### Proyek: `projects`

Proyek punya tujuan, rencana, dan milestone yang dikerjakan satu per satu oleh bot pemimpin.

| Perintah | Fungsinya |
| --- | --- |
| `casama projects list` | Proyek-proyek di ruang kerja |
| `casama projects show <project id>` | Satu proyek beserta rencana dan milestone-nya |
| `casama projects create <name> --bot <bot> [options]` | Memulai proyek yang dipimpin bot |
| `casama projects edit <project id> [options]` | Mengubah proyek. Hanya opsi yang kamu berikan yang berubah. |
| `casama projects approve-plan <project id>` | Menyetujui rencana yang diusulkan agar bot mulai bekerja |
| `casama projects signoff <project id> <milestone id>` | Mengesahkan milestone yang sudah selesai |

Opsi untuk `projects create` dan `projects edit`:

| Opsi | Arti |
| --- | --- |
| `--title <title>` | Khusus `edit`: nama baru |
| `--status <status>` | Khusus `edit`: `active`, `paused`, `cancelled` atau `done` |
| `--goal <text>` | Untuk apa proyek ini, atau `@file` |
| `--done <text>` | Kapan proyek dianggap selesai, atau `@file` |
| `--plan <markdown>` | Khusus `edit`: rencananya, atau `@file` |
| `--budget <usd>` | Batas pengeluaran dalam USD |
| `--deadline <date>` | Tenggat, seperti `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Membiarkan bot terus bekerja tanpa bertanya |

### Pustaka: `library`

Pustaka berisi file dan halaman yang dibuat bot-botmu.

| Perintah | Fungsinya |
| --- | --- |
| `casama library list [options]` | File dan halaman yang dibuat bot |
| `casama library show <id>` | Detail satu file atau halaman |
| `casama library download <id> [--out <path>]` | Menyimpan file atau halaman ke komputer ini. `-O` adalah singkatan `--out`: sebuah file atau folder (default: nama item, di folder saat ini). |
| `casama library duplicate <id>` | Membuat salinan |
| `casama library rename <id> <new title>` | Memberinya judul baru |
| `casama library delete <id> --yes` | Menghapusnya. Item bisa dipulihkan selama 30 hari, setelah itu hilang. |
| `casama library restore <id>` | Mengembalikan sesuatu yang dihapus dalam 30 hari terakhir (lihat `list --deleted`) |

Opsi untuk `library list`:

| Opsi | Arti |
| --- | --- |
| `--project <id>` | Hanya proyek ini |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` atau `file` |
| `-s`, `--search <words>` | Mencari di judul |
| `--bot <bot>` | Hanya yang dibuat bot ini |
| `--deleted` | Menampilkan yang dihapus dalam 30 hari terakhir |
| `--limit <n>` | Berapa banyak, 1 sampai 100 |

### Penagihan: `billing`

| Perintah | Fungsinya |
| --- | --- |
| `casama billing show` | Paket, periode, slot, dan kredit |
| `casama billing usage` | Penggunaan yang ditagih bulan ini dan entri kredit terbaru |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Memulai checkout untuk sebuah paket (periode default `monthly`). Perubahan paket bisa menimbulkan tagihan, jadi tanpa `--yes` perintah ini hanya menyebutkan apa yang akan terjadi. Perintah ini membuka halaman checkout kecuali `--no-browser`. |
| `casama billing portal [--no-browser]` | Membuka halaman untuk mengelola metode pembayaran dan invoice. Dengan `--no-browser` perintah ini hanya mencetak tautannya. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Rutinitas dan keahlian sebagai file: `files`

| Perintah | Fungsinya |
| --- | --- |
| `casama files export <folder>` | Menulis rutinitas dan keahlian ruang kerja ke sebuah folder |
| `casama files import <folder> [--dry-run]` | Membuat dan memperbarui rutinitas dan keahlian dari sebuah folder. Keluar dengan kode 1 jika ada file yang error. |

Keduanya untuk admin ruang kerja. `import` melewati file dan folder yang namanya diawali `.` (jadi `.git` aman), tidak pernah menghapus apa pun, dan mencetak `+` untuk yang dibuat, `~` untuk yang diperbarui, dan `!` untuk error. Lihat [Rutinitas dan keahlian sebagai file](/develop/workspace-files) untuk formatnya.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Situs dan domain: `sites` dan `domains`

| Perintah | Fungsinya |
| --- | --- |
| `casama sites list` | Situs ruang kerja yang sudah diterbitkan |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Menaruh halaman di web pada `<name>.<sites zone>`; halaman itu menjadi publik |
| `casama sites unpublish <page id>` | Menurunkannya dari web; halaman kembali menjadi privat |
| `casama domains list` | Domain dan statusnya |
| `casama domains show <domain>` | Host, status, dan record DNS yang perlu ditambahkan, beserta apa yang ditampilkan DNS saat ini |
| `casama domains connect <name> [--page <page id>]` | Menghubungkan domain milikmu (admin) dan mencetak record yang perlu ditambahkan |
| `casama domains check <domain>` | Memeriksa DNS dan sertifikat sekarang |
| `casama domains disconnect <domain>` | Memutuskannya; domain yang dibeli tetap terdaftar |

`<domain>` adalah nama atau ID. Membeli, memperpanjang, dan memindahkan domain ke tempat lain dilakukan di aplikasi. Lihat [Situs dan domain](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Host mandiri: `selfhost`

`selfhost` menginstal dan menjalankan server [host mandiri](/self-hosting/) dengan Docker Compose. Tidak perlu kode sumber: `install` mengunduh rilisnya. Jalankan perintah lain dari folder instalasimu, atau arahkan ke folder itu dengan `--dir <path>` (atau `CASAMA_SELFHOST_DIR`). `--dir` diletakkan tepat setelah `selfhost`: `casama selfhost --dir /srv/casama status`. Saat akses jarak jauh aktif, `up`, `down`, `status` dan `logs` menyertakan konektor Casama Link (layanannya bernama `connector`).

| Perintah | Fungsinya |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Mengunduh rilis terbaru, menulis pengaturan dan rahasianya, menarik image, lalu menyalakan server |
| `casama selfhost update` | Mencadangkan, menginstal rilis terbaru, dan memeriksa kesehatannya; kembali ke image sebelumnya jika pemeriksaan gagal |
| `casama selfhost license` | Melihat lisensi server, atau memberinya lisensi. Lihat [Lisensi](/self-hosting/licenses) |
| `casama selfhost license personal` | Mendapatkan lisensi personal gratis dengan akun Casama-mu |
| `casama selfhost cloud-models on [--workspace <name>]` | Menjalankan bot server dengan model Casama Cloud, dibayar oleh salah satu ruang kerja Casama-mu. CLI harus sudah masuk ke server sebagai admin-nya |
| `casama selfhost cloud-models status` / `off` | Apakah server memakai model Casama Cloud dan siapa yang membayar; `off` mengembalikan setiap bot ke kunci yang dipakainya sebelumnya |
| `casama selfhost up` | Menyalakan stack |
| `casama selfhost down` | Menghentikan stack; data tetap tersimpan |
| `casama selfhost status` | Layanan dan kesehatannya |
| `casama selfhost logs [service...] [-f]` | 200 baris log terakhir (layanan default: `api` dan `worker`); `-f` mengikuti terus |
| `casama selfhost backup [options]` | Mencadangkan database, kunci Vault-nya, arsip komputer, file Pustaka, dan `.env` ke folder bertanda waktu |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Memulihkan cadangan. Ini menggantikan data saat ini. |
| `casama selfhost remote on [options]` | Memberi server di komputermu sendiri alamat yang bisa dijangkau ponselmu, lewat Casama Link: tanpa domain, tanpa port terbuka. Setujui kode di browser; stack dimulai ulang dengan alamat itu. |
| `casama selfhost remote off [-v]` | Kembali hanya untuk komputer ini. Tautan dan alamatnya tetap disimpan untuk lain kali. |
| `casama selfhost remote status` | Alamatnya, apakah bisa dijangkau dari luar dan, jika tidak, di mana koneksinya terhenti |
| `casama selfhost remote link [options]` | Menautkan server yang punya domain sendiri ke Casama Cloud, agar notifikasinya sampai ke aplikasi dari App Store dan Google Play. Tidak ada alamat yang dibuat. |

Opsi untuk `remote on` dan `remote link`:

| Opsi | Arti |
| --- | --- |
| `--name <name>` | Nama server ini di Casama Cloud (default: nama mesin ini) |
| `--relink` | Menautkan lagi meskipun server ini sudah punya kunci |
| `--no-browser` | Hanya mencetak tautan; tidak mencoba membuka browser |
| `-v`, `--verbose` | Menampilkan output installer selama server dimulai ulang |
| `--cloud <url>` | Alamat Casama Cloud, untuk cloud yang kamu jalankan sendiri (atau `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Khusus `remote on`. Mengizinkan orang yang kamu undang membuat akun selama akses jarak jauh aktif, atau menutup pendaftaran. Jika tidak diberikan: tertutup untuk alamat baru, tidak berubah untuk alamat yang sudah aktif. |

`remote on` memerlukan stack yang sedang berjalan dan akunmu sendiri sudah ada di server: akses jarak jauh menutup pendaftaran, dan sampai saat itu akun pertama yang mendaftar menjadi pemilik server. Buat akunmu lebih dulu di aplikasi atau dengan `casama signup`. Lihat [Gunakan servermu di ponsel](/self-hosting/remote-access) untuk selengkapnya.

Opsi `install`: `--domain` (domain publik dengan HTTPS otomatis) atau `--local` (hanya mesin ini, HTTP biasa). Lihat [Pasang di server](/self-hosting/server).

Opsi `backup`:

| Opsi | Arti |
| --- | --- |
| `--out <folder>` | Lokasi cadangan (default `casama-backups`) |
| `--encrypt` | Mengenkripsi setiap file dengan [age](https://age-encryption.org) |
| `--recipient <key>` | Kunci publik age (`age1...`) atau kunci publik SSH sebagai tujuan enkripsi; ulangi untuk menambah lebih banyak. Juga dibaca dari `CASAMA_BACKUP_RECIPIENTS` (dipisahkan koma). |
| `--keep <n>` | Hanya menyimpan `n` cadangan terbaru di `--out` |
| `--keep-days <n>` | Menghapus cadangan yang lebih lama dari `n` hari. Jika `--keep` juga dipakai, cadangan hanya dihapus jika berada di luar keduanya. |

Enkripsi memerlukan program `age` terinstal. Cadangan terenkripsi memerlukan `--identity` (file identitas age milikmu) untuk dipulihkan. Cadangan tanpa kunci Vault-nya tetap bisa dipulihkan, tetapi rahasia yang tersimpan (kunci model, login aplikasi) harus dimasukkan lagi kecuali mesin baru sudah punya kunci aslinya. Lihat [Operasional](/self-hosting/operations) untuk jadwal cadangan dan peningkatan versi.

### Memulai proyek: `init`

`init` membuat kerangka proyek untuk membangun di atas Casama, dengan `AGENTS.md` yang memberi tahu agen coding-mu aturan dan batas formatnya, cara memeriksa hasil kerjanya, dan di mana dokumentasinya. Perintah ini bekerja secara offline dan tidak perlu login.

| Perintah | Yang dibuat |
| --- | --- |
| `casama init plugin [folder]` | Plugin [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` dengan server MCP Node tanpa dependensi di `server/`, sebuah keahlian di `skills/<name>/`, `README.md`, dan workflow GitHub yang menjalankan pemeriksaan plugin |
| `casama init pack [folder]` | Sebuah [bundel](/develop/packs): plugin di atas ditambah `com.casama/` dengan satu bot, satu rutinitas mingguan, dan satu pertanyaan |
| `casama init skill [folder]` | Satu [keahlian](/guide/skills): folder dengan `SKILL.md` yang dinamai sesuai foldernya |
| `casama init bot [folder]` | Sebuah [template bot](/develop/bot-templates), `<name>.casama-bot.json`, dengan contoh keahlian dan rutinitas |
| `casama init routine [folder]` | Sebuah [file rutinitas](/develop/workspace-files#routine-files), `<name>.md`, untuk `casama files import` |

Folder default-nya adalah folder saat ini, dan namanya mengikuti nama folder, dalam huruf kecil dengan tanda hubung (`My Plugin` menjadi `my-plugin`). `--name <name>` (`-n`) mengaturnya secara langsung: untuk plugin atau keahlian, nama itu harus sudah valid; untuk bot atau rutinitas, itu adalah nama tampilan, dan file-nya dinamai sesuai nama itu. `init` tidak pernah menimpa file kecuali kamu memberikan `--force`; jika tidak, perintah ini tidak menulis apa pun dan keluar dengan kode 1. Perintah ini mencetak file yang ditulisnya dan langkah berikutnya.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Setiap `AGENTS.md` merujuk ke [llms.txt](https://docs.casama.ai/llms.txt), versi `.md` dari halaman yang relevan, kit agen Casama untuk Claude Code (`/plugin marketplace add casama-ai/casama`, lalu `/plugin install casama-dev@casama`) dan server MCP dokumentasi di `https://api.casama.ai/mcp/docs`.

### Mulai dari galeri: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` menulis bot awal dari galeri sebagai [template bot](/develop/bot-templates) (`<id>.casama-bot.json` dan `AGENTS.md`), dengan setiap pertanyaan penyiapan diisi jawaban default-nya. `casama init --from-gallery plugin/<id> [folder]` menyalin folder plugin galeri yang sudah ditinjau, persis pada commit yang ditinjau galeri, dari GitHub. Folder default-nya adalah ID item. Seperti perintah `init` lainnya, perintah ini tidak pernah menimpa file kecuali kamu memberikan `--force`. Temukan ID dengan `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Bundel: `packs`

[Bundel](/develop/packs) membawa bot, keahlian, rutinitas, aplikasi, dan tampilan ke ruang kerja dalam satu kali instalasi.

| Perintah | Fungsinya |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Menampilkan apa yang dibawa sebuah bundel: bot, keahlian, rutinitas, aplikasi, tampilan, alat, pertanyaan, rahasia, dan apa yang bisa dijangkaunya |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Menginstalnya. Tautan menginstal commit yang ditampilkan di pratinjaunya; folder di komputer ini dikirim sebagai file. Menjawab 202 jika admin menyetujui bundel di ruang kerja itu |
| `casama packs list` | Bundel yang terinstal |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Menampilkan versi yang lebih baru sebagai diff; `--yes` menerapkannya. Apa yang kamu edit tetap milikmu kecuali `--take` menyebutkannya |
| `casama packs remove <pack id> [--delete-bots]` | Menghapusnya; bot-botnya dan apa yang kamu edit tetap ada kecuali kamu meminta sebaliknya |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Mengubah bot menjadi folder bundel, atau tautan berbagi 30 hari. Baris yang terlihat seperti kunci dicantumkan; `--share` menolaknya kecuali `--ignore-findings` |

Semuanya menerima `--org` seperti perintah ruang kerja lainnya.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Galeri: `gallery`

| Perintah | Fungsinya |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Mencari keahlian, aplikasi, rutinitas, bot, plugin, set, dan tampilan di [galeri](https://gallery.casama.ai). `--type` (`-t`) bisa diberikan lebih dari sekali: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Mencetak jenis dan ID, deskripsi, serta halaman setiap hasil yang cocok. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Mengunduh salinan galeri untuk server tanpa internet: setiap file katalog, `manifest.json`, `manifest.sig` dan file setiap item. |

`mirror` memeriksa setiap file katalog terhadap SHA-256 di `manifest.json`, dan file setiap item terhadap hash di catatan katalognya, sebelum menulis apa pun. Dengan kunci publik (`--public-key`, atau `CASAMA_GALLERY_PUBLIC_KEY`) perintah ini juga memeriksa `manifest.sig`, tanda tangan Ed25519 katalog, dan menolak tanda tangan yang tidak ada atau salah. Tanpa kunci, perintah ini memberi tahu bahwa tanda tangan salinannya tidak diperiksa. `--json-only` melewati file item. Sajikan folder itu lewat HTTP dan atur `GALLERY_URL` server ke alamatnya (lihat [Konfigurasi](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Kedua perintah tidak perlu login. `--gallery <url>` (atau `CASAMA_GALLERY_URL`) mengarahkan keduanya, dan `init --from-gallery`, ke katalog lain dengan susunan yang sama.

## Skrip dengan JSON

Dengan `--json`, perintah mencetak hasilnya sebagai JSON di stdout, biasanya isi respons API itu sendiri:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` dan `runs watch` mencetak satu amplop event eksekusi per baris (JSON Lines), dengan bentuk yang sama seperti [event HTTP API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Error dikirim ke stderr sebagai `{"error": "<code>", "message": "..."}`. Kodenya adalah kode masalah dari API jika ada (`forbidden`, `run_finished`, ...), atau salah satu kode milik CLI sendiri: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error`, dan `http_<status>` (misalnya `http_502`: server menjawab dengan error yang bukan isi problem, sering kali karena proxy atau alamat yang salah). Perintah yang lebih baru menambahkan `file_not_found` (`@file` atau argumen file yang tidak ada), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` tidak menemukan alamat), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` dan `connect_expired` (`apps connect`). `selfhost` menambahkan `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` dan `no_account`, dan `selfhost remote` meneruskan kode Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` menambahkan `file_exists`. `gallery` dan `init --from-gallery` menambahkan `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` dan `plugin_too_big`.
- Prompt (kata sandi, kode dua langkah) membaca variabel lingkungan lebih dulu, jadi skrip tidak pernah menunggu input: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Variabel lingkungan

| Variabel | Dipakai untuk |
| --- | --- |
| `CASAMA_API_URL` | Alamat API, jika `--api` tidak diberikan |
| `CASAMA_CONFIG_DIR` | Folder konfigurasi sebagai pengganti `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` untuk `login` dan `signup` |
| `CASAMA_PASSWORD` | Kata sandi untuk `login` dan `signup` |
| `CASAMA_2FA_CODE` | Kode login dua langkah untuk `login` |
| `CASAMA_MODEL_KEY` | Kunci untuk `credential add` |
| `CASAMA_APP_KEY` | Kunci API untuk `apps connect --method api_key`, jika `--api-key` tidak diberikan |
| `CASAMA_SECRET_VALUE` | Nilai untuk `secrets add` dan `secrets fulfill`, jika `--value` tidak diberikan |
| `CASAMA_SELFHOST_DIR` | Checkout untuk `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Penerima age untuk `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Alamat Casama Cloud untuk `selfhost remote`, jika `--cloud` tidak diberikan |
| `CASAMA_GALLERY_URL` | Alamat galeri untuk `gallery` dan `init --from-gallery`, jika `--gallery` tidak diberikan |
| `CASAMA_GALLERY_PUBLIC_KEY` | Kunci publik yang dipakai `gallery mirror` untuk memeriksa `manifest.sig`, jika `--public-key` tidak diberikan |

## Kode keluar

| Kode | Arti |
| --- | --- |
| 0 | Berhasil |
| 1 | Error (dicetak ke stderr), eksekusi yang gagal (`chat`, `runs watch`), kunci yang gagal (`credential test`), atau file yang berisi error (`files import`) |
| 64 | Penggunaan salah: argumen hilang atau opsi tidak dikenal |
| 130 | Kamu menekan Ctrl+C dua kali selama eksekusi |

Sebagian besar perintah `selfhost` keluar dengan kode dari program yang dijalankannya (`docker`).

## Terkait

- [HTTP API](/develop/api): yang dipanggil CLI
- [SDK Dart](/develop/sdk): library yang menjadi dasar CLI
- [Rutinitas dan keahlian sebagai file](/develop/workspace-files)
- [Host mandiri](/self-hosting/)
- [Komputer](/guide/computers)
