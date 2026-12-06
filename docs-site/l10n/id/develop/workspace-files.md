# Rutinitas dan keahlian sebagai file

Setiap rutinitas dan keahlian di ruang kerja bisa disimpan sebagai file Markdown. Ekspor ke sebuah folder, edit di editor apa pun, tinjau perubahan lewat pull request, lalu impor kembali. Atau hubungkan repositori GitHub dan biarkan Casama menjaga kedua sisi tetap sinkron.

Ekspor, impor, dan sinkronisasi Git hanya untuk pemilik dan admin ruang kerja, karena file-filenya mencakup setiap bot di ruang kerja.

## Susunan folder

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Folder bot dinamai sesuai botnya (huruf kecil, dengan tanda hubung). `workspace/` dicadangkan untuk keahlian yang dibagikan ke seluruh ruang kerja.

### casama.json

Indeks yang mengaitkan folder dengan bot:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Saat impor, folder dicocokkan dengan bot berdasarkan `id` di `casama.json`. Jika tidak ada yang cocok di sana (atau `casama.json` tidak ada sama sekali), Casama mencocokkan nama folder dengan nama bot. Mengganti nama bot di aplikasi tidak memutus kaitannya, selama `casama.json` tetap menyimpan ID-nya.

### File rutinitas

`<bot>/routines/<name>.md`: front matter di antara baris `---`, lalu instruksinya.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Kolom | Wajib | Arti |
| --- | --- | --- |
| `id` | tidak | ID rutinitas. Casama menuliskannya saat ekspor; kosongkan untuk rutinitas baru. |
| `name` | ya | Maksimal 120 karakter |
| `schedule` | untuk pemicu `schedule` | Ekspresi cron 5 kolom; `null` untuk pemicu lain |
| `run_at` | untuk pemicu `once` | Kapan rutinitas sekali jalan dijalankan, seperti `2027-01-15T09:00:00.000Z`. Lihat [Rutinitas sekali jalan](#one-time-routines). |
| `timezone` | tidak | Zona waktu IANA, seperti `America/Chicago`. Default-nya `UTC`. |
| `trigger` | tidak | `schedule` (default), `once`, `webhook`, `github`, `calendar_event`, `message` atau `device` |
| `calendar`, `message`, `device` | untuk pemicu tersebut | Pengaturan pemicu. Lihat [Pemicu event](#event-triggers). |
| `enabled` | tidak | `true` (default) atau `false` |
| `notify` | tidak | Apakah kamu diberi tahu saat rutinitas berjalan: `true` (default) atau `false` |
| `ends_at` | tidak | Kapan rutinitas mematikan dirinya sendiri, atau `null` untuk tidak pernah. Tidak berlaku untuk `once`. |
| `max_runs` | tidak | Berapa kali eksekusi lagi sebelum rutinitas mematikan dirinya sendiri (1 sampai 10.000), atau `null` untuk tanpa batas. Tidak berlaku untuk `once`. |

Isi setelah front matter adalah instruksinya: wajib, maksimal 20.000 karakter.

#### Rutinitas sekali jalan

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

Ekspor menulis eksekusi yang tertunda sebagai `run_at`, dan `null` setelah rutinitas berjalan. Saat impor, `run_at` memindahkan jadwal eksekusinya; `run_at` yang tidak ada (atau `null`) mempertahankan eksekusi yang tertunda, jadi mengedit instruksi tidak membatalkannya. Mengaktifkan rutinitas sekali jalan memerlukan `run_at` di masa depan. Mengubah `trigger` antara `schedule` dan `once` mengalihkan rutinitas antara berulang dan sekali jalan, seperti di aplikasi.

#### Pemicu event

Rutinitas kalender, pesan, dan perangkat menyimpan pengaturannya di bawah kunci yang dinamai sesuai pemicunya: `calendar` untuk `calendar_event`, `message` dan `device`. Ekspor menuliskannya sebagai satu baris JSON (yang juga merupakan YAML); kolomnya sama dengan [kolom `calendar`, `message` dan `device`](/develop/api) di API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

Jika ditulis manual, map dengan indentasi juga bisa dipakai:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

Impor memeriksanya seperti yang dilakukan API: rutinitas pesan memerlukan setidaknya satu filter, tiba dan pergi memerlukan `place`, rutinitas notifikasi memerlukan `app`, rutinitas file memerlukan `folder`, dan `integration_id` rutinitas kalender harus berupa kalender yang terhubung di ruang kerja ini (jadi rutinitas kalender dari ruang kerja lain perlu diubah ID-nya lebih dulu). Sinkronisasi Git tidak bisa membuat rutinitas perangkat, karena rutinitas itu mengikuti ponsel atau komputer satu orang: impor rutinitas itu dari aplikasi atau CLI.

#### Saat rutinitas berakhir

`ends_at` dan `max_runs` bekerja seperti **Waktu berakhir** di aplikasi dan `PATCH /v1/routines/{id}`:

- Ekspor menuliskan keduanya untuk setiap rutinitas kecuali `once`, dengan `null` jika tidak ada akhir.
- Saat impor, `null` menghapus akhirnya dan kunci yang tidak ada membiarkannya seperti semula (file dari sebelum adanya fitur akhir tidak membawanya).
- `max_runs` yang diubah dihitung sejak impor, jadi `max_runs: 3` berarti tiga kali eksekusi lagi. Yang tidak diubah tetap melanjutkan hitungannya.
- Rutinitas tidak bisa diaktifkan (`enabled: true`) setelah melewati `ends_at`-nya atau setelah berjalan sebanyak `max_runs` kali. File tersebut dilaporkan di `errors` dan rutinitas tetap nonaktif sampai file memindahkan akhirnya, menaikkan jumlah eksekusinya, atau menghapusnya. Rutinitas yang dijeda boleh menyimpan `ends_at` yang sudah lewat, jadi hasil ekspor rutinitas yang sudah berakhir bisa diimpor kembali apa adanya.

::: warning Pemicu webhook dan GitHub
File tidak bisa membuat rutinitas webhook atau GitHub, atau mengalihkan rutinitas ke salah satunya, karena keduanya memerlukan rahasia yang hanya ditampilkan aplikasi. Buat di aplikasi atau lewat API (lihat [Webhook](/develop/webhooks)); setelah itu, file-filenya bisa memperbarui nama, instruksi, dan kolom lain seperti rutinitas lainnya.
:::

::: tip Mengubah pemicu
File bisa mengalihkan rutinitas antara `schedule` dan `once`. Rutinitas kalender, pesan, perangkat, webhook, dan GitHub mempertahankan jenis pemicunya (pengaturannya bisa berubah); untuk mengubah jenisnya, buat rutinitas baru.
:::

### File keahlian

`<bot>/skills/<name>/SKILL.md` untuk keahlian satu bot, atau `workspace/skills/<name>/SKILL.md` untuk keahlian yang dimiliki setiap bot di ruang kerja. Ini adalah `SKILL.md` [Agent Skills](https://agentskills.io) biasa, ditambah `id` dan `enabled` milik Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Kolom | Wajib | Arti |
| --- | --- | --- |
| `name` | ya | Huruf kecil, angka, `-` dan `_`, maksimal 63 karakter. Harus sama dengan nama foldernya. |
| `description` | ya | Kapan keahlian dipakai. Casama menyimpan 300 karakter pertama. |
| `id` | tidak | Ditulis saat ekspor |
| `enabled` | tidak | `true` (default) atau `false` |

Isinya adalah instruksi keahlian (maksimal 50.000 karakter). Setiap file lain di folder keahlian ikut dibawa, jadi bot menemukannya di komputernya. File yang diimpor dengan cara ini tidak ditandai executable, jadi jalankan skrip dengan interpreter-nya (`bash scripts/check.sh`, `python3 tool.py`). Lihat [Keahlian](/guide/skills).

### Yang tidak disertakan

Ekspor melewati keahlian yang diinstal oleh [plugin](/develop/plugins) (ubah plugin-nya saja) dan rutinitas sapaan, yang dikelola Casama untukmu. Bot yang diarsipkan tidak diekspor.

File rutinitas tidak membawa jumlah eksekusi rutinitas (berapa kali sudah berjalan menuju `max_runs`), rahasia webhook, atau daftar event rutinitas GitHub; semua itu tetap seperti semula.

## Ekspor

**Di aplikasi:** Pengaturan ruang kerja → **Rutinitas dan keahlian sebagai file** → **Ekspor sebagai file** menyimpan sebuah ZIP.

**Dengan CLI:**

```sh
casama files export ./casama-files --org acme
```

**Dengan API:** `POST /v1/orgs/{id}/files/export` mengembalikan file yang sama, baik sebagai satu ZIP maupun satu per satu, dalam encoding base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Impor

**Di aplikasi:** Pengaturan ruang kerja → **Rutinitas dan keahlian sebagai file** → **Impor file**, pilih ZIP, tinjau pratinjaunya (baru, berubah, dan tidak berubah), lalu **Terapkan**.

**Dengan CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI melewati file dan folder yang namanya diawali `.`, seperti `.git`.

**Dengan API:** `POST /v1/orgs/{id}/files/import` menerima ZIP atau daftar file:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Kolom | Arti |
| --- | --- |
| `zip_base64` | ZIP dari folder, dalam encoding base64. ZIP yang semua file-nya berada di satu folder teratas dengan `casama.json` di dalamnya juga bisa dipakai. |
| `files` | Sebagai pengganti ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` untuk melihat apa yang akan berubah tanpa mengubah apa pun |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Cara impor memutuskan

- **Pencocokan.** Rutinitas dicocokkan berdasarkan `id`-nya, atau jika tidak, berdasarkan bot dan nama. Keahlian dicocokkan berdasarkan bot dan nama.
- **Perubahan.** File yang berubah memperbarui rutinitas atau keahliannya; file baru membuat yang baru. Mengubah jadwal atau zona waktu memindahkan eksekusi berikutnya.
- **Tidak ada yang dihapus.** Menghapus file lalu mengimpor tetap membiarkan rutinitas atau keahliannya. Hapus di aplikasi. (Sinkronisasi Git berbeda; lihat di bawah.)
- **File yang salah dilewati.** Setiap file diperiksa: front matter, cron, zona waktu, nama, pengaturan pemicu, akhir (seperti di atas), dan apakah folder keahlian sesuai dengan namanya. Masalah dicantumkan di `errors`, dan file lain tetap diterapkan. CLI keluar dengan kode 1 jika ada error.
- **Keahlian plugin tetap seperti semula.** File untuk keahlian yang berasal dari plugin dilaporkan sebagai error.

## Sinkronisasi Git

Sinkronisasi Git menyimpan rutinitas dan keahlian ruang kerja di repositori GitHub, dua arah. Edit rutinitas di aplikasi dan Casama meng-commit perubahannya; push perubahan ke repositori dan Casama menerapkannya.

### Menyiapkannya

1. **Tambahkan token GitHub.** Di rahasia ruang kerja, tambahkan rahasia bernama `GITHUB_TOKEN`, diizinkan untuk host `api.github.com`, dengan token yang bisa melakukan push ke repositori dan membuka pull request.
2. **Hubungkan repositori.** Di Pengaturan ruang kerja → **Rutinitas dan keahlian sebagai file** → **Sinkronisasi Git**, masukkan repositori (`owner/name`), branch (default `main`) dan, opsional, folder di dalam repositori. Atau gunakan API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Tambahkan webhook.** Penyiapan pertama mengembalikan `webhook_url` dan `webhook_secret`, yang hanya ditampilkan sekali ini. Di **Settings → Webhooks** repositori, tambahkan webhook untuk event push dengan payload URL dan secret tersebut, serta content type `application/json`. Lihat [Webhook sinkronisasi Git](/develop/webhooks#git-sync-webhook).

Webhook ini opsional, tetapi membuat perubahan dari repositori tiba dalam satu menit, bukan dalam 10 menit.

### Cara kerja sinkronisasi

Setiap sinkronisasi membandingkan tiga versi dari setiap file: yang disinkronkan terakhir kali, yang dimiliki Casama sekarang, dan yang ada di branch sekarang.

| Berubah di | Hasil |
| --- | --- |
| Hanya Casama | Casama meng-commit perubahan ke branch |
| Hanya repositori | Casama memeriksa file dan menerapkannya. File yang salah dilaporkan dan dicoba lagi setelah diperbaiki. |
| Keduanya | Casama mempertahankan versinya dan membuka pull request berisi versi itu di branch `casama/sync-...`. Me-merge-nya membuat kedua sisi sepakat. |

- **Kapan.** Perubahan di Casama disinkronkan dalam sekitar satu menit. Casama juga memeriksa repositori setiap 10 menit, dan webhook push membuatnya memeriksa pada menit berikutnya. **Sinkronkan sekarang** di aplikasi (atau `POST /v1/orgs/{id}/git-sync/run`) melakukan hal yang sama.
- **Aturan yang sama dengan impor.** Sinkronisasi Git menerapkan file dari repositori dengan pemeriksaan di atas, jadi push juga tidak bisa mengaktifkan rutinitas yang sudah lewat akhirnya atau sudah habis jatah eksekusinya.
- **Penghapusan.** Berbeda dengan impor, sinkronisasi Git menghapus rutinitas atau keahlian saat kamu menghapus file-nya dari repositori (hanya file yang membawa `id`).
- **Memindahkan.** Mengubah repositori, branch, atau folder memulai dari awal, seolah menyinkronkan untuk pertama kali.

`GET /v1/orgs/{id}/git-sync` menampilkan statusnya: `last_synced_at`, `last_commit`, `last_error` (file yang salah dan masalah lain) dan `open_pr_url` saat ada pull request yang menunggumu. `has_token` memberi tahu apakah rahasia `GITHUB_TOKEN` sudah ada. `DELETE /v1/orgs/{id}/git-sync` menghentikan sinkronisasi dan membiarkan repositori seperti apa adanya.

## Batas

| Apa | Batas |
| --- | --- |
| Nama rutinitas | 120 karakter |
| Instruksi rutinitas | 20.000 karakter |
| Nama keahlian | 63 karakter |
| Deskripsi keahlian | 300 karakter disimpan |
| Isi keahlian | 50.000 karakter disimpan |
| File dalam daftar `files` impor API | 5,000 |
| Siapa | Pemilik dan admin ruang kerja |

## Terkait

- [Rutinitas](/guide/routines)
- [Keahlian](/guide/skills)
- [Webhook](/develop/webhooks)
- [Format template bot](/develop/bot-templates): satu bot sebagai file yang bisa dibagikan
- [CLI](/develop/cli#routines-and-skills-as-files-files)
