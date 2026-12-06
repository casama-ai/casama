# Webhook

Webhook memungkinkan layanan lain memulai pekerjaan di Casama. Jenis utamanya adalah **webhook rutinitas**: rutinitas yang pemicunya berupa permintaan HTTP, bukan jadwal. GitHub bisa memanggilnya saat ada push atau issue baru, atau sistemmu sendiri bisa memanggilnya saat sesuatu terjadi, dan bot menerima isi permintaan itu sebagai konteks.

Halaman ini membahas webhook yang masuk **ke** Casama. Setiap webhook diperiksa dengan tanda tangan HMAC, jadi hanya pengirim yang tahu rahasianya yang bisa memicu sesuatu.

## Webhook rutinitas

Ada dua jenis:

| Pemicu | URL | Header tanda tangan |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (dikirim oleh GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (kamu yang menghitungnya) |

Keduanya memakai tanda tangan yang sama: `sha256=` diikuti HMAC-SHA256 dalam hex dari isi permintaan mentah, dengan rahasia rutinitas sebagai kuncinya.

### Membuat webhook

Di aplikasi, buat rutinitas dan pilih pemicu webhook atau GitHub (lihat [Rutinitas](/guide/routines)). Atau gunakan API:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

Responsnya adalah rutinitas itu, ditambah dua kolom yang ditampilkan **hanya kali ini saja**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Simpan rahasianya di tempat yang aman. Casama menyimpannya di vault-nya dan tidak pernah menampilkannya lagi. Jika kamu kehilangannya, buat rutinitas baru.

Untuk rutinitas GitHub, atur `"trigger": "github"` dan opsional `"events"`: nama-nama event GitHub yang diterima, seperti `["push", "issues"]` (maksimal 20). Tanpa `events`, setiap event memulai eksekusi.

Rutinitas webhook juga bisa berakhir sendiri. Tambahkan `ends_at` (waktu dengan offset-nya) untuk mematikannya selamanya pada waktu itu, atau `max_runs` (1 sampai 10.000) untuk mematikannya setelah sekian kali eksekusi. Ubah atau hapus salah satunya nanti dengan `PATCH /v1/routines/{id}`, di mana `null` menghapusnya. Eksekusi yang kamu mulai secara manual dengan **Jalankan sekarang** tidak dihitung dalam `max_runs`.

::: tip Di balik proxy
`webhook_url` dibuat dari alamat yang dicapai permintaanmu. Jika API berada di balik proxy, pastikan URL memakai alamat publikmu sebelum kamu membagikannya.
:::

### GitHub

Di repositori (atau organisasi), buka **Settings → Webhooks → Add webhook** dan isi:

| Kolom | Nilai |
| --- | --- |
| Payload URL | `webhook_url` milik rutinitas |
| Content type | `application/json` |
| Secret | `webhook_secret` milik rutinitas |
| Events | Event yang kamu cantumkan di `events`, atau event yang kamu inginkan |

GitHub menandatangani setiap pengiriman dengan `X-Hub-Signature-256` dan menyebut event-nya di `X-GitHub-Event`. Casama memeriksa keduanya.

### Layananmu sendiri

Kirim `POST` dengan isi apa pun (biasanya JSON) dan tanda tangan di `X-Casama-Signature`. Kamu juga bisa menyebut event-nya di `X-Casama-Event`: bot melihatnya, dan jika rutinitas punya `events`, hanya nama event tersebut yang memulai eksekusi.

**Shell (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

Tandatangani byte persis yang kamu kirim. Jika kamu men-serialize JSON dua kali, atau sebuah library memformat ulangnya, tanda tangannya tidak akan cocok.

### Apa yang terjadi

1. Casama langsung menjawab **202** `{"accepted": true}`, sebelum memeriksa apa pun. Jawabannya sama untuk tanda tangan yang salah atau rutinitas yang tidak ada, jadi tidak ada yang bisa menebak rutinitas mana yang ada.
2. Worker memeriksa tanda tangan dengan perbandingan waktu-konstan. Permintaan dibuang diam-diam jika tanda tangannya salah, rutinitas dimatikan, sudah melewati `ends_at`-nya atau punya pemicu lain, atau event-nya bukan yang diterima rutinitas.
3. Jika tidak, bot memulai eksekusi. Bot melihat instruksi rutinitas, lalu event-nya: baris `Event: <name>` (dari `X-GitHub-Event` atau `X-Casama-Event`) dan isi permintaan, hingga 50.000 karakter pertamanya. Isi itu ditandai sebagai konten luar yang tidak tepercaya, jadi bot memperlakukannya sebagai data, bukan sebagai instruksi darimu.
4. Seperti eksekusi rutinitas lainnya, eksekusi ini terjadi di percakapan rutinitas: secara default chat terbaru antara pembuat rutinitas dan bot, atau chat baru yang dinamai sesuai rutinitas.

Karena permintaan yang salah juga mendapat 202, uji webhook baru dengan memeriksa apakah ada eksekusi yang muncul di chat bot. Jika tidak ada yang muncul, periksa rahasianya dan pastikan kamu menandatangani isi mentahnya.

### Percobaan ulang dan duplikat

Casama tidak menghapus duplikat pengiriman: setiap permintaan dengan tanda tangan valid memulai eksekusinya sendiri. Jawaban 202 memberi tahu GitHub dan sebagian besar pengirim bahwa pengiriman berhasil, jadi mereka tidak akan mengulanginya. Jika pengirimmu sendiri mengulang saat terjadi error jaringan, bersiaplah untuk sesekali ada eksekusi kedua, atau buat instruksinya aman untuk diulang (misalnya "skip orders you've already confirmed").

Casama menjawab selain 202 hanya jika:

| Status | Kapan | Yang perlu dilakukan |
| --- | --- | --- |
| 413 | Isi permintaan lebih dari 1 MB | Kirim lebih sedikit: ID dan tautan, bukan seluruh objek |
| 429 | Terlalu banyak permintaan dari satu alamat dalam semenit | Tunggu selama `Retry-After` detik, lalu coba lagi |

## Webhook sinkronisasi Git

[Sinkronisasi Git](/develop/workspace-files#git-sync) menyimpan rutinitas dan keahlian ruang kerja di repositori GitHub. Casama tetap memeriksa repositori setiap 10 menit; webhook push membuatnya menangkap perubahan dalam satu menit.

Saat admin pertama kali menyiapkan sinkronisasi Git, Casama menampilkan URL webhook dan rahasianya, sekali saja:

| Kolom | Nilai |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Rahasia yang ditampilkan saat penyiapan |
| Events | Hanya event push |

Berbeda dengan webhook rutinitas, webhook ini langsung menjawab: **202** `{"ok": true}` saat tanda tangan `X-Hub-Signature-256` cocok, dan **401** `bad_signature` saat tidak cocok (atau sinkronisasi Git belum disiapkan atau dimatikan). Log pengiriman GitHub menunjukkan yang mana.

## Webhook masuk lainnya

Beberapa fitur menerima webhook dari penyedia yang kamu hubungkan. Casama menampilkan URL-nya saat kamu menyiapkan fitur itu, dan memeriksa tanda tangan milik setiap penyedia:

| Fitur | URL | Diperiksa dengan |
| --- | --- | --- |
| [Aplikasi chat](/guide/chat-apps) | `/hooks/channels/<channel id>` | Tanda tangan milik penyedia (setiap adapter memverifikasi skema platformnya) |
| [Slack](/guide/chat-apps), dengan aplikasi Slack milik server sendiri | `/hooks/slack/events` dan `/hooks/slack/interact` | Signing secret aplikasi Slack (`SLACK_SIGNING_SECRET`) |
| [Pembayaran](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, dengan signing secret dari webhook Stripe yang kamu buat |

Tempel URL ini ke pengaturan penyedia seperti dijelaskan di panduan fitur tersebut. Kamu tidak memanggilnya sendiri.

## Batas

| Apa | Batas |
| --- | --- |
| Ukuran isi | 1 MB (413 jika lebih) |
| Isi yang dilihat bot | 50.000 karakter pertama |
| Permintaan | Default 120 per menit per alamat IP pengirim, dibagi bersama semua URL `/hooks/` |
| `events` GitHub per rutinitas | 20 |

## Terkait

- [Rutinitas](/guide/routines): jadwal, pemicu, dan ke mana hasilnya dikirim
- [Rutinitas dan keahlian sebagai file](/develop/workspace-files): penyiapan sinkronisasi Git
- [HTTP API](/develop/api): membuat rutinitas dari kode
- [Otonomi dan persetujuan](/guide/autonomy): apa yang boleh dilakukan sendiri oleh eksekusi yang dimulai webhook
