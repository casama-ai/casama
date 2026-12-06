# Plugin

Plugin memberi bot keahlian dan alat baru dalam satu kali instalasi. Casama membaca format terbuka [Agent Plugins 1.0](https://agent-plugins.org), jadi plugin adalah folder di GitHub dengan `plugin.json`, dan opsional `mcp.json` (server alat) serta folder `skills/`. Plugin yang ditulis untuk aplikasi lain yang membaca format ini juga berfungsi di Casama.

Orang menginstal plugin dengan menempelkan tautan GitHub-nya di pengaturan bot, di bagian **Plugin**. Mereka melihat apa yang ditambahkannya sebelum apa pun berjalan, dan Casama menginstal persis commit yang sudah mereka tinjau.

Plugin juga bisa membawa bot utuh, rutinitas, aplikasi, dan tampilan ke ruang kerja: itulah [bundel](./packs.md), folder yang sama dengan tambahan folder `com.casama/`.

Cara tercepat untuk memulai adalah contohnya, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): keahlian stand-up ditambah server catatan kecil dengan satu rahasia.

## Isi sebuah plugin

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` harus alamat 1.0.0 di atas. Versi lain ditolak.
- `name`: huruf kecil, angka, titik, dan tanda hubung, maksimal 64 karakter, diawali dan diakhiri huruf atau angka, tanpa `--` atau `..`. Nama tidak bisa berubah antarversi: pembaruan dengan nama baru ditolak.
- `version`, `description`, `homepage`, `repository` dan `license` berupa string; `keywords` berupa daftar string; `author` hanya punya `name`, `email` dan `url`.
- Kolom tingkat atas lainnya diabaikan, dengan peringatan. Letakkan pengaturan khusus aplikasi di bawah `extensions`.

### Keahlian

Setiap folder langsung di dalam `skills/` yang berisi `SKILL.md` adalah sebuah keahlian, dengan susunan [Agent Skills](https://agentskills.io) yang terbuka:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: huruf kecil, angka, `-` dan `_`, maksimal 63 karakter. Gunakan nama foldernya.
- `description` wajib ada; Casama menyimpan 300 karakter pertama. Bot melihatnya saat memilih keahlian, jadi sebutkan kapan keahlian itu dipakai.
- File lain milik keahlian ikut dibawa ke komputer bot (`~/skills/<name>/`), dengan bit executable tetap terjaga. Maksimal 60 file, masing-masing 1 MB dan total 5 MB, dengan nama yang terdiri dari huruf, angka, `.`, `_`, `-` dan `/`.
- Keahlian yang rusak dilewati dengan peringatan; bagian lain plugin tetap terinstal.

### Server MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Dua jenis server:

| Jenis | Tempat berjalannya | Kolom |
| --- | --- | --- |
| `stdio` | Di dalam komputer bot, dinyalakan oleh Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` atau `sse` | Servermu sendiri, dipanggil oleh Casama | `url`, `headers` |

Aturan untuk server `stdio`:

- `command` adalah satu program (`node`, `python3`) atau path di dalam plugin yang diawali `./` (`./bin/server`). Tanpa baris shell, tanpa spasi.
- `${PLUGIN_ROOT}` (lokasi file plugin) dan `${PLUGIN_DATA}` (folder yang tetap ada setelah pembaruan) diisi otomatis, hanya di `args`, nilai `env`, dan `cwd`. Server juga menerimanya sebagai variabel lingkungan `PLUGIN_ROOT` dan `PLUGIN_DATA`; `env` tidak bisa mengatur keduanya sendiri.
- `cwd` tetap berada di dalam plugin atau folder datanya. Tanpanya, server dimulai di `PLUGIN_ROOT`.

Aturan untuk server jarak jauh:

- `url` memakai https (http biasa hanya untuk `localhost`, `127.x` dan `::1`), tanpa nama pengguna, kata sandi, atau `#fragment`.
- Nama header harus valid dan tidak boleh berulang.

Server dengan kolom lain, atau yang melanggar aturan, dilewati dengan peringatan. `mcp.json` yang rusak (bukan JSON, `$schema` lain, tidak ada `mcpServers`, atau ada kolom tingkat atas lain) hanya mematikan server-server plugin; keahliannya tetap terinstal.

## Rahasia

Format ini tidak punya cara untuk mendeklarasikan rahasia, dan melarang menaruhnya di `env` atau `headers`. Casama menambahkan caranya sendiri, di bawah ekstensinya sendiri:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: huruf besar, angka, dan `_`, diawali huruf, maksimal 64 karakter.
- `server`: kunci sebuah server di `mcp.json`.
- Untuk server `stdio`, `env` menyebut variabel lingkungan tempat nilainya dimasukkan. Untuk server jarak jauh, `header` menyebut header-nya, dan `format` (opsional, harus berisi `{{value}}`) membentuknya.
- `description` ditampilkan kepada orang yang menginstal (300 karakter pertama). Sebutkan di mana nilainya bisa didapat.
- Rahasia tanpa `name` yang valid, `server` yang dikenal, atau `env` atau `header` yang dibutuhkan server-nya akan diabaikan dengan peringatan.

Orang yang menginstal dimintai setiap rahasia sebelum instalasi. Nilainya disimpan di vault Casama, tidak pernah di pengaturan plugin dan tidak pernah ditampilkan ke model, dan tetap terbawa saat pembaruan.

## Pengaturan

Nilai yang bukan rahasia, seperti nama folder atau region, adalah pengaturan. Pengaturan dideklarasikan di sebelah rahasia, diisi dengan nilai default, bisa diedit nanti di halaman plugin (atau `PATCH /v1/plugins/{id}/settings`), dan disimpan di pengaturan koneksi, bukan di vault:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Aturannya sama dengan rahasia: `env` untuk server `stdio`, `header` (dan `format` opsional) untuk server jarak jauh. Maksimal 20 pengaturan; pengaturan tidak boleh memakai nama yang sama dengan rahasia, dan nilainya satu baris dengan maksimal 500 karakter. Pengaturan tetap terbawa saat pembaruan.

## Komputer bot

Server `stdio` berjalan di dalam komputer Linux sandbox milik bot, tidak pernah di server Casama. Tulis server untuk lingkungan ini:

- **Ubuntu 24.04** dengan **Node.js 24**, **Python 3** (dengan `pip` dan `venv`), bash, git, curl, jq, dan ripgrep, ditambah Chromium dan Playwright. Selain itu, sertakan di dalam plugin.
- Berjalan sebagai pengguna tanpa hak istimewa (`casama`). Folder home adalah satu-satunya tempat permanen yang bisa ditulis, ditambah `/tmp`. File-filemu ada di `~/.casama/plugins/<name>/` dan datamu di `~/.casama/plugin-data/<name>/`.
- **Tidak ada yang diinstalkan untukmu.** Casama menyalin file plugin; Casama tidak menjalankan `npm install` atau `pip install`. Bundel server-mu menjadi satu file (untuk Node, `esbuild --bundle --platform=node`) atau commit apa yang dibutuhkannya. `npx` bisa dipakai, tetapi mengunduh paket saat pertama kali dijalankan, dan server punya waktu **30 detik** untuk menjawab `initialize`.
- **Jaringan** melewati egress proxy yang memblokir alamat privat dan metadata cloud. Server lokal plugin memang dirancang agar tidak bisa menjangkau jaringan privat.
- Komputer tidur setelah 5 menit tidak aktif secara default (orang bisa memilih 15, 30, atau 60), dan server yang menganggur dihentikan setelah 10 menit; Casama menyalakannya lagi pada panggilan berikutnya. Simpan status di `PLUGIN_DATA`, bukan di memori.
- Tulis log ke stderr. stdout adalah kanal MCP (satu pesan JSON-RPC per baris).
- Tandai file executable sebagai executable di git (`git update-index --chmod=+x bin/server`), atau jalankan dengan `node` atau `python3`.

## Di komputer milik seseorang

Saat orang yang menginstal plugin sudah memasangkan aplikasi desktop Casama dan menyalakan **Alat lokal (MCP)** di sana, dan komputer itu online, mereka bisa memilih menjalankan server `stdio` plugin di sana, bukan di komputer bot (`device_id` di `POST /v1/plugins` atau `POST /v1/packs`). Server jarak jauh tidak terpengaruh. Lalu:

- Casama menyalin paket ke `~/.casama/plugins/<name>/` di komputer itu, dengan data di `~/.casama/plugin-data/<name>/`; path `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` dan `./` mengarah ke sana. Folder-folder ini berada di luar folder yang dibagikan orang itu ke bot, jadi bot tidak bisa mengedit kodenya.
- Rahasia dan pengaturan mengisi lingkungan seperti di komputer bot. Perintah berjalan di macOS, Windows, atau Linux milik orang itu dengan apa yang terinstal di sana, jadi sebutkan apa yang dibutuhkan server-mu.
- Hanya eksekusi yang bertindak atas nama orang itu yang bisa memakai alat-alatnya; di chat orang lain alat itu tidak ditawarkan, dan bot menjelaskan alasannya. Saat komputer offline, panggilan akan memberitahukannya.
- Hanya orang itu yang bisa memperbarui plugin atau mengubah pengaturannya; siapa pun yang mengelola bot bisa menghapusnya, yang juga menghapusnya dari komputer itu.
- Halaman plugin menampilkan "Runs on" dengan nama komputernya.

## Alat dan persetujuan

Casama menampilkan alat-alat setiap server saat instalasi (Casama menyalakan komputer bot untuk menampilkan alat `stdio`) dan lagi di setiap pembaruan. Risiko setiap alat berasal dari anotasi MCP-nya:

| Anotasi | Risiko |
| --- | --- |
| `readOnlyHint: true` | rendah |
| `destructiveHint: true` | tinggi |
| tidak keduanya | sedang |

Pengaturan otonomi bot menentukan risiko mana yang perlu persetujuan seseorang lebih dulu (lihat [Otonomi dan persetujuan](/guide/autonomy)), dan orang bisa mengubah risiko alat mana pun, seperti pada koneksi lainnya. Beri anotasi dengan jujur: alat hanya-baca yang berjalan tanpa bertanya membuat plugin nyaman dipakai.

## Kartu untuk alatmu

Hasil alat biasanya sampai ke orang lewat bot, sebagai teks. Plugin bisa menampilkannya sebagai kartu: satu file per alat, `com.casama/cards/<tool>.json`, yang menyebut kartu dari katalog yang sudah digambar aplikasi. Tidak ada widget baru, tanpa HTML, dan tanpa web view: kartu digambar secara native, dengan tampilan aplikasi sendiri.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** wajib dan bernilai `1`. Format yang lebih baru dilewati, jadi Casama versi lama menampilkan teks.
- **`card`** adalah satu komponen dari katalog, dan sisa file berisi kolom-kolomnya: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, kartu live (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` dan lainnya; kartu yang diisi plugin-mu menyebut plugin-mu sebagai sumbernya dan tidak diperbarui oleh Casama), kartu gabungan (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` dan lainnya), atau yang dasar (`Text`, `Image`, `Video`, …). Kolom-kolomnya sama dengan yang diterima alat `ui.show` milik bot (tercantum di [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), referensi yang dibaca bot dengan alat `ui.catalog`-nya). Untuk tata letak beberapa komponen dasar, berikan `"components": [ … ]` sebagai gantinya (daftar datar, salah satunya dengan `"id": "root"`).
- **Binding.** `{{result.path}}` membaca hasil alat: `structuredContent` MCP-nya, atau teksnya yang di-parse sebagai JSON. Path berbentuk `result.a.b` atau `result.items[0].name`. String yang hanya berisi satu binding mempertahankan tipe nilainya (angka, daftar, `true`), jadi `"labels": "{{result.days}}"` memberi label pada grafik. Binding tanpa nilai menghilangkan kolom opsional; di dalam teks lain, binding itu menjadi kosong.
- **Daftar.** Di daftar kartu (`rows`, `items`, `events`, `messages`, `markers`, …), baris dengan `"each": "result.items"` diulang sekali per item, dengan `{{item.x}}` dan `{{index}}` (mulai dari 0). `"max"` membatasinya (default 20, maksimal 60).
- **`when`** (opsional) adalah sebuah path. Kartu hanya ditampilkan jika path itu punya nilai (tidak hilang, kosong, `false` atau daftar kosong); jika tidak, hasilnya tetap berupa teks.
- **Tombol** adalah tombol yang sudah dimiliki kartu, dan seperti setiap tombol di kartu bot, tombol mengirim jawaban orang sebagai pesan. Kartu tidak pernah memanggil alat, jadi persetujuan dan aturan tetap berlaku.

Setelah alat berjalan, Casama mengisi kartu, memeriksa kartu yang sudah diisi seperti memeriksa `ui.show` milik bot, lalu menampilkannya di bawah balasan. Bot tetap menerima hasil biasa seperti sebelumnya, ditambah satu baris yang menyatakan hasil itu sudah ditampilkan sebagai kartu, agar bot tidak mengulanginya. Jika kartu tidak terisi atau tidak lolos (kolom wajib hilang, waktu yang bukan ISO 8601, terlalu banyak baris), hasilnya tetap teks dan alasannya dicatat di log server. Aplikasi dari sebelum adanya komponen kartu tersebut akan melewatinya, jadi minta bot juga menuliskan satu baris dalam teks.

Pemeriksa menolak kartu yang komponennya tidak ada di katalog, binding yang tidak bisa diisinya (`{{env.HOME}}`, `{{` yang tidak ditutup, `{{item.x}}` di luar baris `each`) atau kolom dengan jenis yang salah. Kartu yang ditolak dilewati dengan peringatan (plugin tetap terinstal), jadi `plugin-check --strict` gagal karenanya; plugin-check juga mencantumkan alat mana yang punya kartu. Kembalikan `structuredContent` dari alat-alatmu agar kartu tidak bergantung pada susunan kata teksnya. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) menampilkan pull request sebagai kartu Details dan daftar pull request sebagai Results.

## Periksa plugin-mu

`casama-plugin-check` menjalankan pemeriksaan yang sama dengan yang dijalankan Casama saat instalasi, dan menambahkan tips untuk hal-hal yang bisa terinstal tetapi akan gagal di komputer bot (file yang hilang, program yang tidak ada di image, skrip yang tidak executable, file yang belum kamu commit).

Di GitHub, tambahkan ke workflow plugin-mu:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Pemeriksaan gagal saat Casama akan menolak plugin, dan (dengan default `strict: true`) saat Casama akan melewati atau mengabaikan sesuatu. Secara lokal (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Coding agent bisa menjalankan pemeriksaan yang sama lewat alat `check_plugin` dari [server MCP Casama](/guide/mcp#docs-tools-for-building-on-casama).

Tambahkan `--json` untuk hasil berupa JSON, dan `--strict` agar juga gagal saat Casama akan melewati atau mengabaikan sesuatu, seperti yang dilakukan GitHub Action secara default.

## Menerbitkan dan menginstal

1. Push plugin ke repositori GitHub **publik**. Bisa seluruh repositori atau satu folder di dalamnya.
2. Bagikan tautannya: `https://github.com/you/my-plugin`, atau folder atau branch dengan `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Di Casama, buka pengaturan bot → **Plugin** → **Tambah plugin**, lalu tempel tautannya. Casama menampilkan keahlian, perintah atau alamat setiap server, host yang dihubunginya, rahasia yang dibutuhkannya, dan peringatan apa pun, lalu menginstal commit persis itu.

**Direktori plugin:** lembar **Tambah plugin** di bot juga menampilkan **Plugin tertinjau** dari [galeri terbuka](https://gallery.casama.ai/#plugin). Untuk mencantumkan plugin-mu, buka pull request ke [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) dengan `plugins/<id>/plugin.json` yang menyebut folder repositori dan commit persis yang perlu ditinjau. Orang yang menambahkannya dari direktori mendapat commit itu; versi yang lebih baru berarti pull request lain yang mengubah `commit`.

Bot juga bisa menyarankan plugin di chat. Kartunya membuka lembar instalasi yang sama, jadi orang tetap melihat apa yang ditambahkannya dan memasukkan rahasianya.

**Pembaruan:** push commit baru. Orang menekan **Periksa pembaruan** di halaman plugin dan melihat apa yang berubah (keahlian dan server yang ditambah, diubah, atau dihapus, host baru, rahasia baru) sebelum memperbarui. Beri tag pada rilis dan jaga `version` tetap mutakhir agar perubahannya mudah dibaca.

**Copot** menghapus keahlian, file, server, dan rahasia plugin.

### Instal dengan API

Langkah-langkah di aplikasi sesuai dengan [HTTP API](/develop/api), yang berguna untuk menguji plugin dari skrip. Lihat pratinjau dulu; pratinjau menyebut commit yang akan diinstal:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Respons mencantumkan `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` dan `warnings`. Instal commit itu untuk sebuah bot, dengan nilai untuk setiap rahasia:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Fungsinya |
| --- | --- |
| `GET /v1/plugin-directory` | Plugin yang sudah ditinjau dari galeri, masing-masing dengan commit yang dikunci |
| `POST /v1/plugins/preview` | Apa yang akan ditambahkan plugin di sebuah URL GitHub, pada commit terbaru atau `commit` yang kamu berikan |
| `POST /v1/plugins` | Menginstalnya untuk sebuah bot, dikunci ke satu commit |
| `GET /v1/plugins?bot_id=...` | Plugin sebuah bot, dengan status dan alat setiap server |
| `GET /v1/plugins/{id}/update` | Commit terbaru dan apa yang akan berubah |
| `POST /v1/plugins/{id}/update` | Memperbarui ke sebuah commit (`commit`, ditambah `secrets` untuk rahasia baru) |
| `DELETE /v1/plugins/{id}` | Copot |

## Batas

- Maksimal 400 file dan 10 MB per plugin. Symlink tidak disertakan.
- Maksimal 100 kartu, masing-masing 64 KB, 60 komponen dalam satu kartu.
- Repositori GitHub publik, atau privat jika ruang kerja punya rahasia `GITHUB_TOKEN` yang diizinkan untuk `api.github.com`.
- Plugin diinstal per bot, bukan untuk seluruh ruang kerja ([bundel](./packs.md) bisa menyiapkan beberapa bot sekaligus).
- Server `stdio` berjalan di komputer bot, atau di komputer milik orang yang menginstal lewat aplikasi desktop (lihat [Di komputer milik seseorang](#on-a-person-s-own-computer)). Dua bot dengan plugin yang sama di satu komputer berbagi foldernya, jadi versi yang terakhir diinstal atau diperbarui yang ada di sana.

## Terkait

- [Bundel](./packs.md): plugin yang membawa bot, rutinitas, aplikasi, dan tampilan
- [Keahlian](/guide/skills)
- [MCP yang di-host](/guide/mcp)
- [Komputer](/guide/computers): lingkungan tempat server `stdio` berjalan
- [Otonomi dan persetujuan](/guide/autonomy)
- [Koneksi](/guide/connections)
