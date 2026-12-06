# Bundel

Bundel adalah [plugin](./plugins.md) yang membawa lebih dari sekadar keahlian dan alat bot: bot utuh, rutinitas, aplikasi untuk dihubungkan, keahlian ruang kerja, dan tampilan, disiapkan dalam satu kali instalasi. Bundel tetap berupa satu folder Agent Plugins 1.0 di GitHub. Bagian tambahannya ada di folder `com.casama/` yang diabaikan aplikasi lain yang membaca format ini, jadi bundel tetap berfungsi sebagai plugin biasa di tempat lain.

Orang menemukan bundel di rak **Bundel** di galeri, atau menempelkan tautan GitHub di **Galeri > Tambahkan bundel dari tautan**. Sebelum apa pun diinstal, mereka melihat setiap bot, keahlian, rutinitas, aplikasi, dan tampilan, bisa menghapus centang yang tidak diinginkan, menjawab pertanyaan bundel, dan melihat apa yang bisa dijangkaunya. Casama menginstal persis commit yang mereka lihat di pratinjau.

Mulai dari contohnya, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), atau buat kerangkanya:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Foldernya

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Kolom | Fungsinya |
|---|---|
| `format`, `version` | Selalu `"casama.pack"` dan `1`. Versi yang lebih baru ditolak oleh server lama, bukan salah dibaca |
| `title` | Nama yang dilihat orang, maksimal 64 karakter. Tanpanya, `name` plugin dibuat mudah dibaca (`stand-up-kit` → "Stand up kit"). `name` plugin tetap menjadi identitas bundel untuk pembaruan |
| `icon` | Nama ikon Lucide untuk rak |
| `summary` | Satu baris, maksimal 160 karakter |
| `inputs` | Maksimal 6 pertanyaan yang diajukan saat instalasi, dalam format galeri (`text`, `number`, `time`, `choice`...). `{{key}}` di persona, pembuka, instruksi rutinitas, dan jadwal diisi dengan jawabannya; jawaban `time` juga memberikan `{{key.hour}}` dan `{{key.minute}}` |
| `needs.apps` | Aplikasi bawaan atau galeri yang paling cocok dengan bundel; orang diminta menghubungkannya setelah instalasi |
| `includes` | Maksimal 12 item galeri yang ikut diinstal (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), atau plugin lain lewat `url` dan `commit` |
| `workspace_skills` | Keahlian dari `skills/` yang diberikan ke seluruh ruang kerja, bukan ke satu bot. Keahlian yang tidak disebut bot mana pun juga diberikan ke ruang kerja |
| `examples` | Maksimal 3 hal untuk ditanyakan, ditampilkan di rak |

Placeholder tanpa pertanyaan yang cocok membuat bundel ditolak; pertanyaan yang tidak dipakai apa pun hanya menjadi peringatan. File kartu (`com.casama/cards/`) tidak diisi saat instalasi: binding `{{result…}}`-nya diisi dari hasil alat setiap kali alat itu berjalan ([Kartu untuk alatmu](./plugins.md#cards-for-your-tools)).

### Bot

`com.casama/bots/<id>.json` adalah format bot galeri ditambah apa yang didapat bot dari bundel:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` menyebut folder di bawah `skills/`, `routines` menyebut file di bawah `com.casama/routines/`, dan `tools` menyebut server di `mcp.json`. Bot yang menyebut tools mendapat server-server plugin; jika tidak ada bot yang menyebutnya, setiap bot di bundel mendapatkannya.
- `autonomy` bernilai `ask_always` atau `ask_risky`. Bot dari bundel tidak pernah dimulai dengan otonomi penuh: `autonomous` diturunkan menjadi `ask_risky` dengan peringatan.
- `rules` hanya mempersempit apa yang boleh dilakukan bot: `ask` (bertanya dulu) atau `hand_off` (seseorang yang melakukannya), dicocokkan berdasarkan `tool`, `group` atau `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Aturan yang mengizinkan dilewati. Maksimal 20.
- `knowledge` berisi maksimal 5 sumber yang dibaca bot: `website` (alamat `https`, `max_pages` maksimal 200, default 20) atau `github` (repositori `github.com`). Sumber disinkronkan setiap hari, yang memakan sedikit biaya, jadi pratinjau menghitung jumlah halamannya.

### Rutinitas

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Rutinitas berjalan di bot yang mencantumkannya, atau bot yang dipilih orang, atau bot pertama di bundel. Rutinitas dari bundel yang belum ditinjau Casama dimulai dalam keadaan nonaktif.

### Aplikasi dan tampilan

`com.casama/apps/<id>/app.json` adalah format aplikasi galeri ditambah `name`. Aplikasi dari bundel masuk ke daftar aplikasi ruang kerja itu sebagai `<pack>.<id>`. Aplikasi tidak boleh memakai nama aplikasi bawaan atau galeri yang berkomunikasi dengan host lain.

Tampilan adalah file tema, skema, dan wallpaper galeri ditambah `name`. Tampilan ditawarkan di perangkat setelah instalasi; tampilan tidak pernah mengubah tampilan siapa pun dengan sendirinya.

## Apa yang bisa dijangkaunya

Pratinjau dan `plugin-check` menyimpulkan, dari file-filenya, bukan dari klaim pembuatnya:

- apakah bundel menjalankan kode, dan di komputer berapa bot;
- setiap host yang diajak berkomunikasi oleh server, aplikasi, dan pengetahuannya;
- rahasia dan pengaturan yang dimintanya;
- berapa eksekusi terjadwal per minggu yang dibuat rutinitasnya, dengan jawaban default;
- berapa sumber pengetahuan dan halaman yang dibaca bot-botnya.

Pembaruan yang menjangkau lebih jauh (host, rahasia, atau server baru) bertanya lagi sebelum diinstal.

## Menginstal, memperbarui, menghapus

- **Instalasi** membuat bot, keahlian, rutinitas, dan koneksi biasa. Bot melewati batas dan kebijakan model yang sama seperti bot yang kamu buat sendiri. Keahlian ruang kerja memerlukan admin; untuk orang lain, keahlian itu dilewati dengan catatan. Aturan galeri ruang kerja (**Pengaturan > Galeri**) berlaku: bundel dari direktori berdasarkan entri plugin-nya (`plugin/<id>`), tautan berdasarkan repositorinya (`repo/<owner>:<repo>`), file atau tautan berbagi berdasarkan namanya (`pack/<name>`). Jika perlu persetujuan admin, seluruh permintaan menunggu mereka.
- **Pembaruan** menampilkan diff setiap bot, keahlian, rutinitas, aplikasi, tampilan, dan server. Apa yang kamu edit tetap milikmu kecuali kamu memilih versi bundel; apa yang dihapus versi terbaru tetap ada padamu.
- **Penghapusan** mengambil alat bundel dan item yang tidak kamu ubah. Bot tetap ada kecuali kamu memintanya dihapus, begitu juga apa pun yang sudah kamu edit.

## Bagikan sebagai bundel

Siapa pun bisa mengubah bot menjadi bundel: **Bagikan sebagai bundel** di aplikasi, `casama packs export`, atau `POST /v1/orgs/{id}/packs/export`. Proses ini menulis persona bot, keahlian (beserta file-nya), rutinitas terjadwal, aplikasi yang dipakai (berdasarkan nama, tidak pernah login-nya), plugin-nya (berdasarkan tautan dan commit) dan, opsional, tampilan perangkat ini. Memori, chat, file, dan rahasia tidak pernah ikut. Sebelum dibagikan, setiap file dipindai untuk mencari hal yang terlihat seperti kunci dan nilai rahasia milik ruang kerja.

Tautan berbagi (`POST /v1/orgs/{id}/packs/share`) berlaku 30 hari untuk siapa pun yang sudah masuk, dan bisa diakhiri lebih awal atau dilaporkan.

## Memeriksanya

```sh
npx @casama/plugin-check my-kit --strict
```

Perintah ini mencetak bot, keahlian, rutinitas, aplikasi, tampilan, aturan, pertanyaan, dan jangkauan bundel, dan gagal pada apa pun yang akan ditolak Casama. Workflow GitHub dari `casama init` menjalankan pemeriksaan yang sama di setiap push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Apa yang dibawa bundel: berikan `url` (dan `commit`), `gallery_id`, `share_token` atau `files` |
| `POST /v1/packs` | Instal: sumber yang sama ditambah `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 terinstal, 202 menunggu admin |
| `GET /v1/packs?org_id=` | Bundel yang terinstal, dengan setiap item dan apakah kamu sudah mengeditnya |
| `GET`/`POST /v1/packs/{id}/update` | Versi yang lebih baru sebagai diff; terapkan dengan `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Hapus |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Bagikan sebagai bundel |
| `GET`/`DELETE /v1/pack-shares/{token}` | Pratinjau tautan berbagi; mengakhirinya |
| `GET /v1/gallery/packs` | Rak Bundel |

Juga: `casama packs preview|install|list|update|remove|export` di [CLI](./cli.md), `client.packs` di [klien TypeScript](./typescript.md), `client.packs` di [SDK Dart](./sdk.md), serta `list_packs`, `preview_pack` dan `install_pack` lewat MCP.

## Batas

5 bot, 30 keahlian, 20 rutinitas, 12 aplikasi, 12 tampilan, 12 includes, 6 pertanyaan, 20 aturan, dan 5 sumber pengetahuan per bot; batas plugin (400 file, 10 MB) berlaku untuk seluruh folder.
