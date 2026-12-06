# Format template bot

Template bot adalah satu file JSON yang menjelaskan bot yang bisa diimpor orang: instruksi, keahlian, rutinitas, dan layanan yang dipakainya. Template tidak pernah membawa kunci, rahasia, atau chat, jadi aman dibagikan secara publik. File memakai ekstensi `.casama-bot.json`, dan formatnya bernama `casama.bot`, versi 1.

## Asal template

- **Ekspor dari aplikasi.** Di pengaturan bot, **Bagikan sebagai templat** menyimpan file atau menyalin tautan berbagi. Kamu memilih apakah memori bot ikut disertakan.
- **Ekspor dari API.** `GET /v1/bots/{id}/export` mengembalikan template untuk bot apa pun yang bisa kamu lihat. Tambahkan `?memories=true` untuk menyertakan memori; ini hanya berlaku untuk orang yang mengelola bot itu.
- **Tulis sendiri.** Isinya JSON biasa; contoh lengkap di bawah adalah titik awal yang baik.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Contoh lengkap

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Kolom

| Kolom | Tipe | Wajib | Aturan |
| --- | --- | --- | --- |
| `format` | string | ya | Selalu `"casama.bot"` |
| `version` | integer | ya | Selalu `1` |
| `name` | string | ya | 1 sampai 80 karakter |
| `description` | string | tidak | Maksimal 300 karakter. Ringkasan satu baris untuk orang yang menelusuri template. |
| `persona_md` | string | ya | Instruksi bot, dalam Markdown. Maksimal 20.000 karakter (boleh kosong). |
| `autonomy` | string | ya | `ask_always`, `ask_risky` atau `autonomous` |
| `avatar` | string atau null | tidak | Maskot bawaan, `mascot:<name>`, atau `null` |
| `skills` | array | tidak | Maksimal 30. Lihat [Keahlian](#skills). |
| `routines` | array | tidak | Maksimal 20. Lihat [Rutinitas](#routines). |
| `connections` | array | tidak | Maksimal 30. Lihat [Koneksi](#connections). |
| `memories` | array | tidak | Maksimal 200. Lihat [Memori](#memories). |

Daftar opsional boleh dihilangkan; daftar yang tidak ada berarti kosong.

### `autonomy`

Seberapa banyak yang boleh dilakukan bot tanpa bertanya. Lihat [Otonomi dan persetujuan](/guide/autonomy).

| Nilai | Arti |
| --- | --- |
| `ask_always` | Bertanya sebelum tindakan apa pun yang punya efek samping |
| `ask_risky` | Default. Bertanya sebelum tindakan berisiko tinggi, pencarian data berbayar, dan pembayaran, serta sebelum tindakan berisiko sedang yang mengirim data keluar setelah membaca konten dari luar |
| `autonomous` | Hanya bertanya sebelum tindakan berisiko tinggi di komputer pribadi |

### `avatar`

Salah satu maskot bawaan: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` atau `mascot:wow`. Apa pun yang tidak diawali `mascot:` dibuang saat impor, dan gambar yang diunggah tidak pernah diekspor.

### Keahlian

Keahlian milik bot sendiri, dalam bentuk [Agent Skills](https://agentskills.io) yang terbuka. Lihat [Keahlian](/guide/skills).

| Kolom | Tipe | Wajib | Aturan |
| --- | --- | --- | --- |
| `name` | string | ya | Huruf kecil, angka, `-` dan `_`, diawali huruf atau angka; maksimal 63 karakter |
| `description` | string | ya | 1 sampai 300 karakter. Bot membacanya saat memilih keahlian, jadi sebutkan kapan keahlian itu dipakai. |
| `body_md` | string | ya | Instruksi keahlian, maksimal 50.000 karakter |
| `files` | array | tidak | File yang dipakai keahlian, maksimal 60 |

Setiap file:

| Kolom | Tipe | Wajib | Aturan |
| --- | --- | --- | --- |
| `path` | string | ya | Path relatif berisi huruf, angka, `.`, `_`, `-` dan `/`, tanpa `..` |
| `content_base64` | string | ya | Byte file, dalam encoding base64. Maksimal 1 MB per file setelah didekode. |
| `executable` | boolean | tidak | Mempertahankan bit executable (default `false`) |

Total file sebuah keahlian bisa mencapai 5 MB. Skrip dalam keahlian hanya pernah berjalan di komputer sandbox milik bot sendiri, tidak pernah di server Casama.

### Rutinitas

Jadwal berulang. Lihat [Rutinitas](/guide/routines).

| Kolom | Tipe | Wajib | Aturan |
| --- | --- | --- | --- |
| `name` | string | ya | 1 sampai 120 karakter |
| `instructions_md` | string | ya | Apa yang dilakukan setiap kali, 1 sampai 20.000 karakter |
| `schedule_cron` | string | ya | Ekspresi cron standar 5 kolom, seperti `0 9 * * 1` (setiap Senin pukul 09.00) |

Tidak ada zona waktu di file: rutinitas berjalan di zona waktu orang yang mengimpornya. Akhir rutinitas (`ends_at` atau `max_runs`) juga tidak ikut terbawa, jadi rutinitas yang diimpor terus berulang sampai seseorang mengaturnya.

Ekspor menyertakan setiap rutinitas yang punya jadwal cron, termasuk yang dijeda, kecuali sapaan, yang termasuk pengaturan sapaan bot. Rutinitas yang diimpor langsung aktif.

### Koneksi

Layanan yang dipakai bot, agar orang yang mengimpor tahu apa yang perlu dihubungkan. Hanya nama: kredensial, token, atau alamat tidak pernah ikut terbawa.

| Kolom | Tipe | Aturan |
| --- | --- | --- |
| `kind` | string | Jenis koneksi, seperti `mcp`, `openapi`, `composio` atau `a2a`. Maksimal 40 karakter. |
| `name` | string | Nama koneksi di ruang kerja yang mengekspor. Maksimal 120 karakter. |

### Memori

Hanya ada jika orang yang mengekspor memilih untuk menyertakannya.

| Kolom | Tipe | Aturan |
| --- | --- | --- |
| `kind` | string | `fact`, `episode`, `summary` atau `preference` |
| `content` | string | 1 sampai 8.000 karakter |

Ekspor menyertakan hingga 200 memori, yang disematkan dan paling penting lebih dulu.

## Tidak pernah ada di template

Casama tidak pernah menulis hal-hal ini ke template, dan impor tidak membacanya:

- kunci model, rahasia, token OAuth, atau kredensial lain apa pun
- pilihan model (orang yang mengimpor memilih kunci dan model)
- chat dan riwayat percakapan
- file dari komputer bot
- gambar avatar yang diunggah
- keahlian yang dibagikan ke seluruh ruang kerja, keahlian yang dimatikan, dan rutinitas yang tidak punya jadwal berulang (webhook, sekali jalan, dan pemicu lain)

## Impor template

Di aplikasi, buka **Bot → Impor bot** lalu pilih file-nya, atau buka tautan berbagi (`https://<your app>/import/<token>`). Casama menampilkan pratinjau instruksi, keahlian, rutinitas, koneksi, dan jumlah memori, lalu kamu memilih kunci model dan model, serta apakah rutinitas dan memori ikut dibawa.

Dari API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Kolom | Wajib | Arti |
| --- | --- | --- |
| `org_id` | ya | Ruang kerja tempat bot dibuat |
| `template` | ya | Isi file template |
| `credential_id` | ya | Kunci model dari ruang kerja itu |
| `model` | ya | ID model yang dipakai bot dengan kunci itu |

Di Casama Cloud, dan di server mana pun yang mengaktifkan penagihan serta upstream model milik Casama, bot baru memakai model cloud dan kredit server sebagai gantinya: `credential_id` dan `model` tetap wajib tetapi diganti. | `include_routines` | tidak | Membuat rutinitas (default `true`) | | `include_memories` | tidak | Menambahkan memori (default `true`) |

Jawabannya `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Yang dilakukan impor:

- **Memeriksa dulu.** File harus cocok dengan skema di atas (`validation_failed` mencantumkan apa yang salah), file setiap keahlian diperiksa terhadap batasnya, dan jadwal cron setiap rutinitas divalidasi. Jika ada masalah, impor dihentikan tanpa membuat apa pun (`skill_too_large`, `skill_bad_path` atau `invalid_cron`).
- **Membuat bot baru** milikmu, dengan nama, instruksi, otonomi, dan maskot dari template, serta kunci dan model yang kamu pilih. Bot ini dihitung dalam batas bot paketmu saat penagihan aktif.
- **Menambahkan keahlian** beserta file dan bit executable-nya.
- **Menambahkan rutinitas** (jika `include_routines`) di zona waktu profilmu, atau UTC jika kamu belum mengaturnya.
- **Menambahkan memori** (jika `include_memories`).
- **Tidak menghubungkan apa pun.** `connections_to_add` mencantumkan layanan yang perlu kamu hubungkan sendiri; lihat [Koneksi](/guide/connections).

Impor selalu membuat bot baru; impor tidak pernah mengubah bot yang sudah ada. Error yang umum: `forbidden` (kamu tidak bisa membuat bot di ruang kerja itu), `credential_not_found` (kuncinya tidak ada di ruang kerja itu) dan batas bot paket.

## Konversi agen dari OpenClaw atau Hermes Agent

`POST /v1/agent-imports` membaca folder OpenClaw atau Hermes Agent dan mengembalikan template `casama.bot` untuk kamu tinjau. Belum ada yang dibuat. Kirim folder sebagai ZIP atau sebagai daftar file, maksimal 50 MB dan 3.000 file:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Kolom respons | Arti |
| --- | --- |
| `id` | Impor ini, untuk menyalin file sisa nanti |
| `kind` | `openclaw` atau `hermes` |
| `template` | Template `casama.bot`, siap untuk `POST /v1/bots/import` |
| `sources` | Asal setiap keahlian, rutinitas, dan memori, dalam urutan yang sama dengan template |
| `leftovers` | File yang tidak dipetakan ke mana pun, beserta ukurannya |
| `skipped` | File yang tidak pernah dibaca (kunci, pengaturan, sesi, log), beserta alasannya |
| `notes` | Apa yang dihilangkan atau dipangkas, seperti job yang dijeda atau persona lebih dari 20.000 karakter |

Buang yang tidak kamu inginkan dari `template`, lalu kirim ke `POST /v1/bots/import` seperti di atas. Untuk menyalin file sisa ke `~/imported/openclaw/` atau `~/imported/hermes/` di komputer bot baru, panggil `POST /v1/agent-imports/{id}/files` dengan `{"bot_id": "..."}` (untuk orang yang mengelola bot). Jawabannya `409` selama bot belum punya komputer. Unggahan disimpan selama sehari. Lihat [Impor agen](/guide/sharing#import-an-agent) untuk apa yang dipetakan dari setiap jenis.

## Konversi setup yang ditempel dari Grok Bot, Muse, Dots, Duet, Hark, atau Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` mengembalikan `{prompt, version}`: prompt yang dikirim ke bot lama agar ia menjelaskan setup-nya sendiri. `source` bernilai `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` atau `other`. Kirim balasan bot itu ke `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Jawabannya berisi kolom yang sama dengan impor agen, dengan `kind` diisi sumbernya, tanpa `leftovers` dan tanpa file `skipped`. Tidak ada yang disimpan, dan `id` hanya placeholder. Teks hingga 100.000 karakter dibaca tanpa panggilan model. Baris yang terlihat seperti kunci dihapus lebih dulu, dan teks yang tidak mengikuti format menjadi `persona_md` template. Jawabannya `400 import_empty` saat tidak ada yang bisa diimpor. Lihat [Tempel setup bot](/guide/sharing#paste-a-bot-s-setup) untuk formatnya.

## Tautan berbagi

`POST /v1/bots/{id}/share` (untuk orang yang mengelola bot) menyimpan snapshot template dan mengembalikan tautan:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` bernilai 1 sampai 365 (default 30), atau `null` untuk tautan yang tidak kedaluwarsa. Siapa pun yang masuk ke server Casama yang sama, di ruang kerja mana pun, bisa membuka tautan itu untuk melihat pratinjau dan mengimpor snapshot-nya; `GET /v1/bot-shares/{token}` mengembalikannya. Snapshot tidak berubah saat kamu mengedit bot nanti: bagikan lagi untuk snapshot baru.

## Batas

| Apa | Batas |
| --- | --- |
| Nama | 80 karakter |
| Deskripsi | 300 karakter |
| Instruksi (`persona_md`) | 20.000 karakter |
| Keahlian | 30 per template |
| Isi keahlian | 50.000 karakter |
| File per keahlian | 60 |
| Ukuran file | 1 MB per file, 5 MB per keahlian |
| Rutinitas | 20 per template |
| Koneksi | 30 per template |
| Memori | 200 per template, masing-masing 8.000 karakter |
| Masa berlaku tautan berbagi | 1 sampai 365 hari, atau tanpa batas |

## Terkait

- [Bot](/guide/bots)
- [Keahlian](/guide/skills)
- [Rutinitas](/guide/routines)
- [Berbagi](/guide/sharing)
- [Rutinitas dan keahlian sebagai file](/develop/workspace-files): rutinitas dan keahlian ruang kerja sebagai file Markdown
