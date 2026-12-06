# Bangun dengan agen AI

Kalau kamu membangun di atas Casama dengan agen coding seperti Claude Code, Codex, atau Cursor, berikan ini kepadanya agar ia bisa menjawab dari dokumentasi dan API yang sebenarnya, bukan menebak. Semua opsi gratis dan tidak memerlukan akun Casama.

| Apa | Memberi agenmu | Penyiapan |
| --- | --- | --- |
| [Kit agen](#the-agent-kit) | Keahlian untuk plugin, API, A2A, template bot, galeri, dan repo Casama, ditambah server dokumentasi | Satu perintah di Claude Code |
| [Server dokumentasi (MCP)](#the-docs-server) | Cari di dokumentasi, baca halaman mana pun, cari operasi API apa pun | Satu URL |
| [Dokumentasi sebagai markdown](#docs-as-markdown) | `llms.txt`, salinan markdown setiap halaman, dokumen OpenAPI | Tidak ada |
| [Galeri](#check-the-gallery-first) | Keahlian, aplikasi, rutinitas, bot, plugin, dan tampilan siap pakai untuk dipakai ulang sebelum membangun | `gallery_search`, atau JSON biasa |
| [Proyek awal](#starter-projects) | Plugin, keahlian, bot, atau rutinitas sebagai titik awal, dengan `AGENTS.md` | `casama init` |
| [Pemeriksa plugin](#check-a-plugin) | Pemeriksaan yang sama dengan yang dijalankan Casama saat instalasi | `npx @casama/plugin-check` |
| [Klien TypeScript](/develop/typescript) | Panggilan bertipe untuk setiap rute API | `npm i @casama/client` |

## Kit agen

Kit agen adalah kumpulan keahlian, satu untuk setiap pekerjaan, ditambah server dokumentasi. Setiap keahlian memuat format, batas, dan langkah yang tepat untuk pekerjaannya, dan agen hanya memuatnya saat tugasnya memerlukan.

| Keahlian | Untuk |
| --- | --- |
| `casama-overview` | Apa itu Casama, konsepnya, di mana dokumentasinya, dan keahlian mana yang dimuat berikutnya |
| `casama-plugin` | Menulis, memeriksa, dan menerbitkan [plugin](/develop/plugins) |
| `casama-api` | Memanggil [HTTP API](/develop/api): masuk, chat dengan bot, mengikuti eksekusi, persetujuan, [webhook](/develop/webhooks), SDK, dan CLI |
| `casama-a2a` | Menerbitkan bot lewat [A2A](/develop/a2a), atau memanggil agen dari luar |
| `casama-bot-template` | [Template bot](/develop/bot-templates), serta [rutinitas dan keahlian sebagai file](/develop/workspace-files) |
| `casama-gallery` | Menambahkan aplikasi, keahlian, bot awal, ide rutinitas, plugin, dan tema ke [galeri](https://gallery.casama.ai) |
| `casama-sites` | Menerbitkan halaman sebagai [situs](/guide/sites-and-domains) di alamatnya sendiri, menghubungkan domain, membaca record DNS dan statusnya |
| `casama-contribute` | Mengubah Casama itu sendiri. Lihat juga [Berkontribusi ke Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor, dan alat lain:** salin folder di [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) ke tempat alatmu membaca keahlian (untuk Codex, `~/.codex/skills`), lalu tambahkan server dokumentasi di bawah.

**Bot Casama:** kit ini juga merupakan plugin Casama. Di pengaturan bot, di bagian **Plugin**, tempel `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Server dokumentasi

`https://api.casama.ai/mcp/docs` adalah server MCP (Streamable HTTP) dengan alat-alat dokumentasi. Server ini tidak perlu login dan tidak bisa melihat akun mana pun.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) dan alat lain yang menerima JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Alat | Fungsinya |
| --- | --- |
| `search_docs` | Mencari di dokumentasi berdasarkan kata kunci dan mengembalikan bagian yang paling cocok |
| `read_doc` | Satu halaman sebagai markdown, atau satu bagiannya |
| `list_doc_pages` | Setiap halaman, dengan judul dan alamatnya |
| `get_api_operation` | Menemukan operasi API berdasarkan operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) atau kata kunci, lalu menampilkan parameter, isi permintaan, dan responsnya sebagai tipe |

Server lokal, `npx -y @casama/mcp`, punya alat yang sama ditambah `check_plugin` dan `gallery_search`, serta alat yang bekerja dengan bot-botmu setelah kamu masuk. Dengan `--docs-only`, server ini berjalan tanpa login. Lihat [Hubungkan aplikasi AI](/guide/mcp#docs-tools-for-building-on-casama).

Server host mandiri juga menjawab di `/mcp/docs`, dari dokumentasi yang disertakan bersamanya.

## Dokumentasi sebagai markdown

| Alamat | Isinya |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Indeks setiap halaman, dengan ringkasan satu baris dan tautan ke versi markdown-nya ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Halaman mana pun sebagai markdown: tambahkan `.md` ke alamatnya, misalnya [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Semua halaman dalam satu file, sekitar 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | HTTP API sebagai OpenAPI 3.1. Servermu sendiri menyajikan versinya di `/openapi.json`. |

Tombol di bagian atas setiap halaman melakukan hal yang sama secara manual: **Salin halaman** menyalin markdown-nya, sedangkan **Buka di Claude** dan **Buka di ChatGPT** memulai chat yang membacanya.

## Periksa galeri dulu

Sebelum agenmu menulis keahlian, bot, rutinitas, plugin, atau tampilan baru, minta ia melihat ke [galeri](https://gallery.casama.ai): mungkin seseorang sudah membuatnya, dan item galeri sudah diperiksa dan siap ditambahkan.

- **MCP:** alat `gallery_search` dari `npx -y @casama/mcp` menerima kata-kata biasa dan, opsional, jenis yang dicari (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Alat ini mengembalikan hasil yang paling cocok beserta apa yang bisa diakses masing-masing, apa yang dibutuhkannya, dan halamannya.
- **Terminal:** `casama gallery search "summarize unread email"`, atau mulai dari bot atau plugin dengan `casama init --from-gallery bot/<id>` (atau `plugin/<id>`). Lihat [CLI](/develop/cli#the-gallery-gallery).
- **JSON biasa**, tanpa login:

| File | Isinya |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Tema, skema warna, wallpaper, dan keahlian |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Aplikasi yang bisa dihubungkan dengan bot |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bot awal |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Ide rutinitas |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugin yang sudah ditinjau, masing-masing dikunci ke satu commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Set awal berisi item yang cocok dipakai bersama |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Pembuat dan item-itemnya |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | SHA-256 dari setiap file di atas, ditandatangani dengan Ed25519 di `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Berapa banyak orang yang memakai setiap item, apa yang sedang tren, dan seberapa sering eksekusinya selesai, dengan kunci `<type>/<id>`. Angka yang kecil tidak ditampilkan. |

Setiap item punya halaman di `https://gallery.casama.ai/i/<type>/<id>/` dengan tombol **Buka di Casama**. Format item ada di [Format daftar galeri](/develop/gallery-format).

Bot di dalam Casama melakukan hal yang sama: saat seseorang meminta sesuatu yang tidak punya keahlian atau aplikasi di bot, bot mencari di galeri dan menawarkan hasil yang cocok sebagai kartu dengan tombol **Tambah**.

## Proyek awal

[CLI](/develop/cli) menulis titik awal yang sudah lolos pemeriksaan Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Masing-masing menyertakan `AGENTS.md` yang memberi tahu agen coding-mu aturan formatnya, cara memeriksa hasil kerjanya, dan di mana dokumentasinya. `init` tidak perlu login dan tidak pernah menimpa file kecuali kamu memberikan `--force`.

Contoh di repositori juga punya file ini: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) dan [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Periksa plugin

```sh
npx @casama/plugin-check . --strict
```

Alat ini menjalankan kode yang dijalankan Casama saat seseorang menginstal plugin, dan keluar dengan kode 1 kalau Casama akan menolaknya (dengan `--strict`, juga kalau ada yang akan dilewati). Agen bisa menjalankannya setelah setiap perubahan dan memperbaiki apa yang dilaporkannya. Di CI, gunakan GitHub Action, seperti dijelaskan di [Plugin](/develop/plugins#check-your-plugin).

## Tips bekerja dengan agen

- Minta ia memuat `casama-overview` dulu, atau membaca `llms.txt`, sebelum merencanakan apa pun.
- Minta ia mencari di galeri sebelum membuat keahlian, bot, rutinitas, atau plugin.
- Untuk pekerjaan API, minta ia mencari setiap operasi dengan `get_api_operation` alih-alih menulis isi permintaan dari ingatan. API berubah antarversi; dokumen OpenAPI tidak berbohong.
- Arahkan ke servermu sendiri: server MCP lokal membaca `CASAMA_API_URL`, dan `/openapi.json` di servermu menjelaskan persis apa yang dijalankannya.
- Untuk plugin, masukkan pemeriksaan plugin ke dalam siklus kerja: tulis, periksa, perbaiki, lalu commit.

## Terkait

- [HTTP API](/develop/api)
- [Plugin](/develop/plugins)
- [Hubungkan aplikasi AI (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Klien TypeScript](/develop/typescript)
