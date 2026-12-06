# Format daftar galeri

[Galeri](https://gallery.casama.ai) adalah folder berisi item yang bisa ditambah siapa pun lewat pull request ke [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Sebuah pemeriksa mengubah folder-folder itu menjadi beberapa file JSON yang dibaca server Casama, aplikasi, dan galeri web. Halaman ini menjelaskan folder-foldernya, setiap kolom `item.json`, pengujian keahlian, set awal, dan file yang ditulis pemeriksa. Folder apa pun dengan susunan yang sama adalah katalog yang valid, jadi kamu bisa menjalankan katalogmu sendiri.

## Folder

Setiap item adalah folder yang dinamai sesuai ID-nya (huruf kecil, angka, dan tanda hubung):

| Jenis | Folder | File di sebelah `item.json` | Lisensi |
| --- | --- | --- | --- |
| Tema | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Skema warna | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Wallpaper | `wallpapers/<id>/` | `wallpaper.json`, beserta gambarnya | CC0-1.0, CC-BY-4.0 |
| Keahlian | `skills/<id>/` | `SKILL.md`, file apa pun yang dipakainya, `tests.json` opsional | MIT, Apache-2.0 |
| Aplikasi | `apps/<id>/` | `app.json`, `logo.svg` opsional | CC0-1.0 |
| Bot awal | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 atau CC-BY-4.0 |
| Ide rutinitas | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 atau CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Set awal | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Dokumen untuk setiap jenis (`theme.json`, `app.json`, `bot.json` dan lainnya) dijelaskan di [README](https://github.com/stackwares/casama-gallery#readme) katalog.

### Gambar sampul

Keahlian, bot awal, ide rutinitas, plugin, dan set awal bisa membawa sampul lukisan opsional, `cover.webp`, di sebelah `item.json`. Sampul harus berupa gambar WebP asli, persegi, 256 sampai 1024 px per sisi, dan maksimal 80 KB. Sampul hanya untuk tampilan: sampul tidak termasuk dalam `files`, `sha256` dan `size` item, jadi menambah atau mengubahnya tidak pernah mengubah hash item atau muncul sebagai pembaruan. Jika ada, catatan indeks mendapat `cover` (misalnya `"sets/founder-kit/cover.webp"`, relatif terhadap root katalog), dan server memberikan URL absolut di alamat katalog itu sendiri ke aplikasi. Aplikasi menampilkannya di kartu galeri dan di pemilihnya.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Kolom | Bentuk | Aturan |
| --- | --- | --- |
| `name` | string | 1 sampai 60 karakter. |
| `author` | `{ name, url?, handle? }` | `name` maksimal 80 karakter, `url` https. `handle` (`[a-z0-9-]`, maksimal 39) mengelompokkan item-item pembuat di satu halaman pembuat; tanpanya, item dikelompokkan berdasarkan slug dari nama. |
| `license` | string | Salah satu lisensi untuk jenis tersebut di atas. |
| `tags` | string[] | Maksimal 8, masing-masing `[a-z0-9-]` maksimal 24 karakter. |
| `category`, `icon` | string | Kategori katalog keahlian (wajib untuk keahlian) dan nama ikon Lucide. |
| `featured` | boolean | Ditampilkan sebagai pilihan. |
| `pick` | string | Maksimal 140 karakter: alasan item ini menjadi pilihan. Hanya dengan `featured: true`. |
| `retired` | boolean | Disembunyikan dari daftar; orang yang sudah menambahkannya tetap menyimpannya. |
| `replaced_by` | `{ type, id }` | Untuk item yang sudah dipensiunkan, apa yang dipakai sebagai gantinya. Harus ada. |
| `version` | integer | Dimulai dari 1. Naikkan saat item berubah dengan cara yang perlu diperbarui orang. |
| `added` | `YYYY-MM-DD` | **Wajib.** Hari item masuk ke galeri. |
| `updated` | `YYYY-MM-DD` | Opsional. Default-nya tanggal changelog terbaru, atau `added` jika tidak ada. |
| `changelog` | `[{ version, date, note, breaking? }]` | Terbaru lebih dulu, versi menurun, dan yang teratas sama dengan `version`. Wajib setelah `version` di atas 1. `note` maksimal 160 karakter. `breaking: true` membuat aplikasi bertanya sebelum memperbarui. |
| `examples` | string[] | 1 sampai 3 prompt, maksimal 160 karakter, yang bisa dicoba orang. Untuk keahlian, aplikasi, dan bot. |
| `access` | object | Apa yang bisa disentuh item. Untuk keahlian, aplikasi, rutinitas, bot, dan plugin. Lihat di bawah. |
| `needs` | `{ apps?, skills? }` | Apa yang dibutuhkan rutinitas atau bot lebih dulu. Lihat di bawah. |
| `inputs` | question[] | Maksimal 6 pertanyaan yang diajukan saat rutinitas atau bot ditambahkan. Lihat di bawah. |
| `remix_of` | `{ type, id }` | Item galeri yang menjadi dasarnya. Harus ada. |
| `min_app`, `min_server` | `x.y.z` | Versi aplikasi atau server terendah yang bisa memakainya. Aplikasi lama menyembunyikannya; server lama tidak menyertakannya. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Ditampilkan di baris musiman di antara tanggal-tanggal ini. Boleh melewati akhir tahun (`12-01` sampai `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` dan `writes`: maksimal 8 frasa sederhana, masing-masing paling banyak 40 karakter, ditulis untuk orang yang menambahkannya ("files you share", "creates and edits Word files").
- `runs_code` dan `computer`: apakah item menjalankan kode dan memerlukan komputer bot. Keahlian yang membawa skrip (file `.py`, `.sh`, `.js` dan sejenisnya) selalu mendapat keduanya, dan menuliskan `false` adalah error.
- `credits`: `none`, `low`, `medium` atau `high`, perkiraan kasar biaya satu eksekusi.

Saat pembaruan memperluas `access` (bacaan atau tulisan baru, atau kode yang sebelumnya tidak ada), aplikasi menampilkan perbedaannya dan bertanya sebelum memperbarui.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` adalah ID aplikasi galeri atau ID aplikasi bawaan (`gmail`, `google_calendar`, `slack`, `github` dan lainnya). `skills` adalah ID keahlian galeri. Menginstal item juga menginstal keahlian-keahlian itu, dan memandu orang untuk menghubungkan setiap aplikasi.

### inputs

Pertanyaan yang diajukan saat rutinitas atau bot ditambahkan. Setiap jawaban mengisi `{{key}}` di `instructions_md` rutinitas atau `persona` dan `starters` bot.

| Kolom | Aturan |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, unik. |
| `label` | 1 sampai 60 karakter. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24 jam) atau `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Khusus `choice`: 2 sampai 8 opsi, masing-masing paling banyak 60 karakter. |
| `default` | Wajib, 1 sampai 120 karakter, sesuai tipenya. Formulir dimulai dengan nilai ini, dan server dari sebelum adanya inputs memakainya. |
| `help` | Opsional, maksimal 120 karakter. |

Input `time` yang bernama `time` juga bisa mengatur jadwal rutinitas:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Setiap placeholder memerlukan input, dan setiap input harus dipakai. Jawaban tidak boleh berisi `{` atau `}`.

## Pengujian keahlian

Folder keahlian boleh berisi `tests.json` dengan 1 sampai 5 kasus:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` maksimal 500 karakter dan `expect`, rubrik dalam kata-kata sederhana, maksimal 300. File ini bagian dari keahlian seperti file lainnya. Di repo Casama, `node scripts/gallery-skill-tests.mts` menjalankan setiap prompt dengan keahlian dimuat dan meminta model memeriksa jawabannya terhadap `expect` (memerlukan `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` dan `GALLERY_JUDGE_MODEL` memilih modelnya). Skrip ini menulis `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Keahlian yang lulus pada versinya saat ini mendapat `tested: { version, date }` di catatannya, yang ditampilkan aplikasi sebagai **Ditinjau**.

## Set awal

`sets/<id>/set.json` menggabungkan item yang sering ditambahkan orang secara bersamaan:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` maksimal 200 karakter, `icon` berupa nama Lucide, dan 2 sampai 12 item bertipe `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` atau `plugin`. Masing-masing harus ada di galeri dan belum dipensiunkan. `tags` sebuah set (di `item.json`) juga menjadi kata pencocoknya saat onboarding: set yang tag-nya berbagi kata dengan apa yang ingin dilakukan seseorang akan disarankan. Beri setiap set minimal tiga tag.

## Daftar

`lists/<id>.json` berisi konten yang dibaca Casama sebagai pengganti salinan bawaannya (D-372). Ini bukan item: tidak ada folder atau `item.json`, hanya `name`, `version`, tanggal `updated`, dan kolom-kolom daftar. Daftar yang tidak bisa dibaca, atau kolom yang tidak ada, kembali ke salinan bawaan, dan teks galeri hanya tampil dalam bahasa Inggris di aplikasi.

| File | Isinya |
| --- | --- |
| `search-words.json` | `words`: kata tambahan yang juga dicocokkan oleh pencarian galeri, `{ "email": ["mail", "inbox"] }`, maksimal 12 per kunci. Dibaca oleh aplikasi, `gallery.search` milik bot, dan server MCP. |
| `welcome.json` | `focus`: pilihan chat sambutan berdasarkan ID tetap (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), masing-masing dengan `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), maksimal 4 `starters` (ID bot) dan 4 `apps`. |
| `starters.json` | Pembuka untuk layar kosong: `library` (maksimal 9 berisi `id`, `label`, `prompt`, `icon` Lucide, `hue`), `tasks` dan `support` (maksimal 6 berisi `id`, `text`). |
| `app-curation.json` | Kolom tampilan khusus untuk aplikasi bawaan: `apps` (`id`, opsional `name`, `description`, `color`, `featured`), `order`, dan `starter_apps` (maksimal 8 ID untuk chat kosong). Login, scope, dan alamat server tetap ada di kode. |

Pemeriksa menulisnya ke `lists.json` sebagai catatan `{ type: "list", id, name, version, updated, document }`. Server membaca `lists.json` hanya dari galeri utama, tidak pernah dari katalog tambahan.

26 bot awal bawaan Casama juga ada di `bots/` dengan ID masing-masing, dan salinan galeri mengalahkan salinan bawaan.

## Bundel

Bundel dicantumkan seperti plugin lainnya: entri `plugins/<id>/plugin.json` yang dikunci ke commit yang sudah ditinjau. Saat folder pada commit itu punya `com.casama/pack.json`, server menampilkannya di rak **Bundel** beserta isinya (diolah dari folder, di-cache per commit), dan set awal muncul di rak yang sama. Menginstal bundel dari direktori dihitung dalam penggunaan dan hadiah entri plugin tersebut. Lihat [Bundel](/develop/packs) untuk formatnya.

## File yang ditulis pemeriksa

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| File | Isinya |
| --- | --- |
| `index.json` | Tema, skema warna, wallpaper, dan keahlian. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Jenis lainnya, masing-masing satu file. |
| `lists.json` | [Daftar](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Prompt sapaan dan penyiapan: `{ schema: 1, items: [{ id, version, text }] }` (lihat [Prompt](#prompts)). |
| `prompts/versions.json` | Versi setiap prompt dan sha256 teksnya; teks yang berubah mendapat versi berikutnya. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` untuk setiap file di atas. `created` adalah tanggal `updated` terbaru di katalog. |
| `manifest.sig` | Ditulis di CI oleh `node sign.mjs`, tidak pernah di-commit. |

`index.json` hanya berisi empat tipe asli, karena aplikasi dan server dari sebelum adanya jenis lain tidak bisa membacanya; setiap jenis baru mendapat file sendiri. Setiap file daftar berbentuk `{ "schema": 1, "items": [...] }`, dan setiap catatan terlihat seperti ini:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Kolom hanya muncul jika item memilikinya: `category`, `icon`, `description`, `requires` (apa yang dibutuhkan tampilan dari aplikasi), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` dan `tested`. `document` adalah apa yang dibutuhkan kartu atau instalasi tanpa permintaan lain; untuk rutinitas atau bot dengan inputs, nilai default-nya sudah diisi, dan `template` menyimpan kolom-kolom dengan placeholder-nya. `sha256` mencakup setiap file di folder (path terurut, panjang, dan byte), dan instalasi memeriksanya.

## Coding agent

`coding-agents.json` adalah daftar [coding agent](/guide/coding-agents) yang bisa dipakai bot. Casama yang menulisnya; pull request dari luar ditolak, dan pemeriksa memvalidasinya tetapi tidak pernah menulis ulang. Server hanya membacanya dari galeri utama, hanya jika manifest yang ditandatangani mencakupnya, dan selain itu memakai daftar bawaannya. Entri yang tidak bisa dibaca server, atau yang `min_server`-nya lebih baru dari server itu, dilewati dan entri bawaan dengan ID tersebut tetap dipakai.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` punya satu template per tempat di `where` (`my_computer`, `bot_computer`). Placeholder yang diizinkan hanya `{task}`, `{folder}` dan `{result_file}`, sebagai kata utuh; server memberi tanda kutip pada nilainya. Setiap perintah dalam template diawali `bin`; tanda kutip, `;`, `&&`, `||`, `|` dan pengalihan seperti `2>&1` diizinkan, sedangkan `$`, backtick, dan placeholder lain tidak.
- `result`: `json_result`, `marker` (dengan `{result_file}`), `json_field:<name>`, `stream_json` atau `tail`.
- Opsional: `browser` (`claude` atau `codex`, flag alat browser), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Agen selain Claude Code, Codex, Cursor, Pi, dan T3 Code memerlukan satu kali Izinkan di setiap komputer.

## Prompt

`prompts/<id>.md` berisi teks yang diikuti bot untuk sapaan dan wawancara penyiapan (D-374). Server membaca `prompts.json` dari katalog utamanya setiap 15 menit, tidak pernah dari sumber tambahan, dan memakai salinan bawaan untuk prompt yang hilang atau gagal diperiksa, jadi pull request yang sudah ditinjau mengubah perilaku setiap bot tanpa deploy.

| ID | Dipakai untuk |
| --- | --- |
| `checkin.brief` | Ringkasan pagi. |
| `checkin.scan` | Pemindaian sapaan. |
| `checkin.setup_scan` | Ditambahkan ke pemindaian pertama setelah penyiapan. |
| `checkin.reason.connection`, `checkin.reason.event` | Ditambahkan ke pemindaian yang dimulai oleh koneksi aplikasi atau perubahan di aplikasi. |
| `setup.guide` | Wawancara penyiapan. |

Bagian yang diperiksa oleh kode tidak ada di file-file ini dan memang tidak boleh ada: kalimat pembuka ringkasan ("Write my morning brief for today."), kalimat pembuka pemindaian ("Check-in scan."), balasan "Quiet day" dan `NOTHING_NEW`, serta "You're all set." di ringkasan penyiapan. Server menambahkannya di sekitar teks, dan pemeriksa menolak file yang memuatnya. Panjang teks 20 sampai 8000 karakter.

`node check.mjs` memberi prompt yang berubah versi berikutnya; `--check` gagal saat `prompts.json` atau `versions.json` tidak mutakhir. Pull request yang mengubah prompt menjalankan evaluasi prompt terhadap model sungguhan (`packages/evals/src/prompts.ts`, job `prompts` di `.github/workflows/evals.yml`): ringkasan yang sepi tetap diawali "Quiet day", pemindaian kosong tetap membalas `NOTHING_NEW`, dan wawancara penyiapan tetap dibuka dengan kartu. Evaluasi ini juga berjalan setiap malam. Secara manual:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Penandatanganan

Server Casama memeriksa `manifest.sig`, tanda tangan Ed25519 dalam base64 atas byte persis dari `manifest.json`, dengan kunci publik katalog, lalu memeriksa setiap file JSON yang dibacanya terhadap hash di manifest. Untuk menandatangani katalogmu sendiri:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` berupa PEM PKCS8 atau seed mentah 32 byte dalam base64; kunci publiknya adalah 32 byte mentah dalam base64. Simpan kunci privat di secrets CI-mu, jangan pernah di repositori.

## Terkait

- [Format template bot](/develop/bot-templates)
- [Plugin](/develop/plugins)
- [Bangun dengan agen AI](/develop/agents): keahlian `casama-gallery` menambahkan item untukmu
