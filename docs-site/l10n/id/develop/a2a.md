# Agent-to-Agent (A2A)

[A2A](https://a2a-protocol.org) adalah protokol terbuka agar agen AI bisa saling menyerahkan tugas. Casama mendukungnya dua arah:

- **Terbitkan bot** agar agen dari luar (asisten milik perusahaan lain, framework agenmu sendiri, atau skrip) bisa memberinya tugas.
- **Panggil agen dari luar** dari bot, sebagai alat yang dipakainya seperti alat lain.

Casama menerapkan A2A versi 1.0 lewat binding JSON-RPC-nya: kartu agen di `/.well-known/agent-card.json`, metode `SendMessage`, `GetTask`, `CancelTask` dan `ListTasks`, serta pesan teks. Streaming dan notifikasi push belum tersedia; kartu agen menyebutkannya.

## Terbitkan bot

Penerbitan nonaktif sampai kamu menyalakannya, dalam dua langkah:

1. **Nyalakan A2A untuk ruang kerja.** Pemilik atau admin menyalakan **Agent-to-Agent (A2A)** di pengaturan ruang kerja, atau mengatur `a2a_enabled` dengan `PATCH /v1/orgs/{id}/settings`. Kalau nanti dimatikan, semua bot otomatis batal diterbitkan.
2. **Terbitkan bot.** Orang yang mengelola bot menyalakan **Terbitkan sebagai agen A2A** di pengaturannya, atau memanggil API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Penerbitan saat sakelar ruang kerja mati dijawab dengan 409 `a2a_off`. `GET /v1/bots/{id}/a2a` membaca status yang sama. Penerbitan dan pembatalannya dicatat di log audit.

### Buat kunci API ruang kerja

Pemanggil melakukan autentikasi dengan **kunci API ruang kerja**, yaitu kunci `ksk_...` yang sama dengan yang dipakai [endpoint MCP yang di-host](/guide/mcp). Pemilik atau admin membuatnya di pengaturan ruang kerja, di bagian **Hubungkan aplikasi AI**, atau dengan API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

`key` dalam respons hanya ditampilkan sekali. Cabut kunci dengan `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Kunci **bertindak sebagai orang yang membuatnya**, hanya di ruang kerja itu. Jadi tugas yang dikirim dengan kunci itu berjalan seperti pesan dari orang tersebut: dengan persetujuan, anggaran, dan aturan tindakan bot yang biasa, dicatat di log audit, dan hanya pada bot yang bisa dipakai orang itu. Kunci berhenti berfungsi saat pemiliknya keluar dari ruang kerja.

::: tip
Buat kunci dari akun yang aksesnya sesuai dengan apa yang boleh dijangkau pemanggil, dan beri setiap pemanggil kuncinya sendiri agar kamu bisa mencabut satu tanpa merusak yang lain.
:::

### Kartu agen

Kartu bot yang diterbitkan bersifat publik (tidak berisi rahasia apa pun), jadi klien A2A mana pun bisa menemukannya:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

Deskripsinya adalah awal instruksi bot (maksimal 500 karakter), jadi tulis baris pertama instruksinya dengan memikirkan pembaca dari luar. Bot yang tidak diterbitkan menjawab 404.

## Kirim tugas ke bot

Setiap panggilan adalah `POST` JSON-RPC 2.0 ke `/a2a/{bot id}` dengan kunci sebagai bearer token. Header `A2A-Version` opsional; kalau kamu mengirimnya, nilainya harus `1` atau `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- Pesan memerlukan `role: "ROLE_USER"` dan setidaknya satu bagian dengan `text`. Bagian teks digabungkan; jenis bagian lain diabaikan.
- Tugas menjadi eksekusi dalam percakapan dengan bot, dibuat atas nama pemilik kunci, jadi muncul di aplikasi seperti chat lainnya.
- **Memblokir secara default.** Panggilan menunggu hingga 55 detik sampai bot selesai atau butuh persetujuan. Kalau bot masih bekerja, kamu menerima tugas dalam statusnya saat itu; lakukan polling dengan `GetTask`. Kirim `"configuration": {"returnImmediately": true}` di `params` untuk langsung menerima tugasnya kembali.
- **Tindak lanjut.** Kirim `contextId` dari sebuah tugas (harus berupa UUID) di pesan berikutnya untuk melanjutkan percakapan yang sama, sehingga bot ingat apa yang sudah kalian bahas. Atau kirim `taskId` untuk melanjutkan percakapan tugas itu.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Hasilnya adalah tugas itu. Jawaban datang sebagai artefak bernama `answer` dan sebagai pesan status terakhir, setelah statusnya `TASK_STATE_COMPLETED`.

| Status eksekusi Casama | Status tugas |
| --- | --- |
| Dalam antrean | `TASK_STATE_SUBMITTED` |
| Berjalan, menunggu persetujuan, menunggu seseorang mengambil alih | `TASK_STATE_WORKING` |
| Selesai | `TASK_STATE_COMPLETED` |
| Gagal | `TASK_STATE_FAILED` |
| Dibatalkan | `TASK_STATE_CANCELED` |

Selama bot menunggu pemiliknya menyetujui suatu langkah, statusnya tetap `TASK_STATE_WORKING` dengan pesan status "Waiting for the bot's owner to approve a step." Persetujuan dilakukan di Casama, bukan lewat A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Membatalkan eksekusi dan mengembalikan tugas sebagai `TASK_STATE_CANCELED`. Tugas yang sudah selesai menjawab dengan error `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Mengembalikan `{"tasks": [...], "nextPageToken": ""}`: tugas yang dikirim pemilik kuncimu ke bot ini, dari yang terbaru, opsional hanya yang ada dalam satu `contextId`. `pageSize` bernilai 1 sampai 100 (default 50). Tidak ada halaman berikutnya.

### Error

Error dikembalikan sebagai error JSON-RPC:

| Kode | Status HTTP | Arti |
| --- | --- | --- |
| `-32600` | 404 | Tidak ada bot yang diterbitkan dengan ID itu |
| `-32600` | 401 | Kunci tidak ada, sudah dicabut, salah, atau berasal dari ruang kerja lain |
| `-32600` | 403 | Pemilik kunci tidak bisa memakai bot ini |
| `-32600` | 200 | Bukan permintaan JSON-RPC yang valid |
| `-32700` | 200 | Isi permintaan bukan JSON |
| `-32601` | 200 | Metode tidak dikenal |
| `-32602` | 200 | Parameter salah, misalnya pesan tanpa `ROLE_USER` atau teks |
| `-32001` | 200 | Tugas tidak ditemukan (atau bukan milikmu) |
| `-32002` | 200 | Tugas sudah selesai dan tidak bisa dibatalkan |
| `-32009` | 200 | `A2A-Version` tidak didukung |
| `-32603` | 200 | Terjadi kegagalan di server |

## Panggil agen dari luar dari bot

Agen apa pun yang menerbitkan kartu agen A2A 1.0 dengan antarmuka JSON-RPC bisa menjadi alat untuk bot-botmu, termasuk bot di server Casama lain.

**Di aplikasi:** tambahkan koneksi berjenis **Agen AI (A2A)**, masukkan alamat agen atau URL kartu agennya, serta token aksesnya kalau diperlukan. Lalu pasang koneksi itu ke bot yang perlu memakainya.

**Dengan API:** buat integrasi dengan `kind: "a2a"`, lalu pasang ke bot:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Kolom | Arti |
| --- | --- |
| `name` | Huruf kecil, angka, dan `_`, diawali huruf, maksimal 40 karakter |
| `config.url` | Alamat agen (Casama menambahkan `/.well-known/agent-card.json`) atau URL lengkap kartu agennya (diakhiri `.json`) |
| `secret` | Opsional. Dikirim sebagai `Authorization: Bearer <secret>`. Disimpan di vault, tidak pernah dikembalikan. |

Hanya pemilik dan admin yang bisa menambahkan integrasi. Casama langsung membaca kartu agen untuk memeriksa koneksinya.

### Apa yang didapat bot

Satu alat, `a2a.<name>.send`, yang deskripsinya diambil dari deskripsi dan keahlian di kartu agen, dengan input berikut:

| Input | Arti |
| --- | --- |
| `task` | Apa yang harus dilakukan, dengan semua yang dibutuhkan agen (wajib) |
| `context_id` | Melanjutkan percakapan sebelumnya dengan agen ini |
| `task_id` | Menjawab tugas yang meminta input tambahan |

Alat ini mengirim tugas, lalu memeriksanya setiap 1,5 detik sampai selesai, butuh input, atau 10 menit berlalu. Alat ini mengembalikan jawaban agen (artefaknya, atau pesan status terakhirnya) dan `context_id` untuk tindak lanjut, serta memberi tahu kalau agen butuh input tambahan, gagal, atau menolak.

Alat ini berisiko **sedang**, jadi dengan otonomi default bot mungkin bertanya dulu sebelum memakainya, misalnya setelah membaca konten yang tidak tepercaya. Kamu bisa mengubah risikonya seperti alat koneksi lainnya. Lihat [Otonomi dan persetujuan](/guide/autonomy).

### Hubungkan dua server Casama

Agar bot di satu server bisa memakai bot di server lain:

1. Di server lain, terbitkan bot dan buat kunci API ruang kerja.
2. Di servermu, tambahkan koneksi A2A dengan alamat bot yang diterbitkan (`https://other.example.com/a2a/<bot id>`) dan kunci itu sebagai token aksesnya.

Untuk dua orang yang saling percaya, [bot tertaut](/guide/bots-together#linked-bots) lebih sederhana: masing-masing pihak mengundang atau menerima di aplikasi, tanpa perlu penerbitan atau kunci. Tautan juga memakai A2A di balik layar, dengan token per tautan sendiri alih-alih kunci API ruang kerja, jadi bot tertaut menjawab di alamat `/a2a/{bot id}` yang sama, baik diterbitkan atau tidak.

## Batas

| Apa | Batas |
| --- | --- |
| Waktu tunggu `SendMessage` | 55 detik, lalu polling `GetTask` |
| Ukuran halaman `ListTasks` | 100 (default 50) |
| Deskripsi kartu | 500 karakter |
| Waktu tunggu alat agen luar | 10 menit |
| Deskripsi alat dari kartu | 1.024 karakter |
| Bagian pesan | Hanya teks, masuk dan keluar |

## Terkait

- [MCP yang di-host](/guide/mcp): cara lain memakai bot dari luar, dengan kunci yang sama
- [Koneksi](/guide/connections): tambahkan dan pasang koneksi
- [Otonomi dan persetujuan](/guide/autonomy)
- [Bot yang bekerja sama](/guide/bots-together)
- [HTTP API](/develop/api)
