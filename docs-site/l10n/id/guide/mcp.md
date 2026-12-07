# Hubungkan aplikasi AI ke Casama (MCP)

Casama adalah server MCP, jadi aplikasi AI seperti Claude, ChatGPT, Gemini CLI, Cursor, dan klien MCP lain bisa melihat daftar botmu, memberi mereka tugas, dan membaca hasilnya. Gunakan ini saat kamu bekerja di aplikasi AI lain dan ingin bot Casama, dengan komputer, memori, dan alatnya sendiri, mengerjakan sebagian pekerjaan.

Ada dua cara untuk terhubung:

| | Di-hosting, lewat URL | Lokal, lewat stdio |
| --- | --- | --- |
| Alamat | `https://<your Casama API>/mcp` (Streamable HTTP) | Perintah `casama-mcp` dari `@casama/mcp` |
| Paling cocok untuk | Aplikasi yang hanya menerima URL: aplikasi AI web dan seluler, konektor kustom | Alat coding desktop |
| Masuk | OAuth, atau kunci API ruang kerja | Sesi `casama login`-mu, atau `CASAMA_TOKEN` |
| Cakupan | Satu ruang kerja | Setiap ruang kerja tempatmu bergabung |

Keduanya memberikan alat yang sama, dan persetujuan, aturan tindakan, serta anggaran botmu tetap berlaku.

Sedang membangun sesuatu di atas Casama? [Alat dokumentasi](#docs-tools-for-building-on-casama) memungkinkan coding agent mencari di dokumentasi ini dan referensi API, tanpa perlu masuk.

Halaman ini membahas aplikasi AI yang memakai Casama. Agar botmu bisa memakai server MCP lain sebagai alat, lihat [Koneksi](/guide/connections).

<ReelEmbed id="i1" />

## Temukan alamatmu

1. Buka **Pengaturan → Pengaturan ruang kerja** lalu buka **Lanjutan**.
2. Di bawah **Hubungkan aplikasi AI**, salin alamatnya.

Alamatnya adalah alamat API-mu diikuti `/mcp`, misalnya `https://api.example.com/mcp`. Yang meng-host sendiri bisa mengatur alamat yang diumumkan dengan `PUBLIC_API_URL`; jika tidak, Casama memakai alamat tempat permintaan masuk.

## Tambahkan Casama ke aplikasi AI-mu

Di Casama Cloud, alamatnya `https://api.casama.ai/mcp`. Di servermu sendiri, pakai [alamatmu](#find-your-address). Setiap aplikasi di bawah masuk dengan OAuth: kamu memilih ruang kerja dan mengetuk **Izinkan** di Casama, seperti di [Di-hosting dengan OAuth](#hosted-with-oauth-recommended).

| Aplikasi | Tempat menambahkannya |
| --- | --- |
| Claude (claude.ai dan aplikasi desktop) | **Settings → Connectors → Add custom connector**. Beri nama (Casama) dan alamatnya, lalu **Connect**. |
| ChatGPT | Aktifkan mode developer di **Settings → Apps → Advanced settings**, lalu buat aplikasi dengan alamat tersebut dan masuk lewat OAuth. |
| Gemini (aplikasi Gemini) | Aktifkan **Developer Mode** di pengaturan aplikasi Gemini, lalu tambahkan server MCP jarak jauh dengan alamat tersebut. Lihat [Pakai Casama di Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, atau `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Lalu `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, lalu `/mcp` untuk masuk. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Tambahkan alamat di bawah `mcpServers` di `~/.cursor/mcp.json` sebagai `"url"`. |

Nama menu berubah seiring pembaruan aplikasi ini; cari "connectors", "apps", atau "MCP servers". Aplikasi yang tidak bisa masuk dengan OAuth bisa memakai [kunci API](#hosted-with-an-api-key).

Coba dengan permintaan seperti:

- "Tampilkan daftar bot Casama saya."
- "Minta bot riset saya membandingkan tiga CRM untuk toko roti lima orang dan beri saya tabelnya."
- "Apakah ada bot Casama saya yang punya langkah menunggu persetujuan saya?"

## Di-hosting dengan OAuth (disarankan)

1. Di aplikasi AI-mu, tambahkan konektor kustom atau server MCP jarak jauh dan masukkan alamatnya:

   ```text
   https://api.example.com/mcp
   ```

2. Aplikasi menemukan halaman masuk Casama sendiri, mendaftarkan dirinya, dan membuka Casama di browsermu.
3. Di layar yang menyebutkan bahwa aplikasi ingin memakai Casama, pilih **Ruang kerja** lalu ketuk **Izinkan** (atau **Tolak**).
4. Saat kamu melihat **Selesai. Kamu bisa kembali ke aplikasi AI.**, kembali ke aplikasi.

Aplikasi bertindak atas namamu, hanya di satu ruang kerja itu. Token aksesnya berlaku satu jam. Aplikasi memperbaruinya dengan refresh token yang berlaku 60 hari dan diganti setiap kali dipakai. Koneksi dicatat di log audit ruang kerja.

## Di-hosting dengan kunci API

Pakai kunci untuk aplikasi yang tidak mendukung OAuth, atau untuk skrip. Pemilik dan admin yang membuat kunci.

1. Buka **Pengaturan → Pengaturan ruang kerja → Lanjutan → Hubungkan aplikasi AI**.
2. Ketuk **Kunci API baru**, isi **Nama**, lalu ketuk **Buat**.
3. Salin kuncinya (diawali `ksk_`). Kunci ini tidak ditampilkan lagi.

Kunci bertindak atas nama orang yang membuatnya, hanya di ruang kerja itu. Cabut di sana kapan saja. Kunci atau koneksi OAuth juga berhenti berfungsi jika orang tersebut keluar dari ruang kerja.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Klien apa pun yang mendukung Streamable HTTP dengan header kustom bekerja dengan cara yang sama.

## Lokal lewat stdio

Server lokal berjalan di mesinmu dan memakai proses masuk yang sama dengan Casama CLI. `@casama/mcp` juga terdaftar di MCP Registry resmi sebagai `ai.casama/casama`, jadi alat yang menjelajahi registry bisa menambahkannya dari sana.

1. Masuk dengan CLI:

   ```sh
   casama login
   ```

2. Tambahkan server ke alatmu. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Alat apa pun yang menerima konfigurasi JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Variabel lingkungan | Fungsinya |
| --- | --- |
| `CASAMA_API_URL` | API Casama-mu. Bawaan: alamat dari `casama config`, atau `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Token akses yang dipakai sebagai pengganti sesi tersimpan CLI |
| `CASAMA_CONFIG_DIR` | Lokasi sesi tersimpan dan konfigurasi CLI |
| `CASAMA_DOCS_URL` | Tempat alat dokumentasi membaca dokumentasi. Bawaan: `https://docs.casama.ai` |

Dengan sesi CLI, server memperbarui proses masukmu sesuai kebutuhan. Lihat [CLI](/develop/cli).

## Alat

**Membaca** berarti alat hanya membaca. **Mengubah** berarti alat bisa mengubah sesuatu di Casama, dan **Bertindak** berarti alat bisa memicu tindakan di luar Casama. Setiap alat memberi tahu aplikasi AI jenisnya, jadi aplikasi bisa bertanya padamu sebelum memanggil alat yang mengubah atau bertindak.

| Alat | Jenis | Fungsinya |
| --- | --- | --- |
| `list_workspaces` | Membaca | Ruang kerja tempatmu bergabung, beserta peranmu |
| `list_bots` | Membaca | Bot di ruang kerja, beserta statusnya. Menerima slug, nama, atau id ruang kerja (opsional). |
| `ask_bot` | Bertindak | Mengirim pesan ke bot (berdasarkan nama atau id) dan menunggu eksekusinya selesai, gagal, atau butuh persetujuan. Mengembalikan balasan, alat yang dipakai, biaya, serta id percakapan dan eksekusi. Berikan `conversation_id` untuk melanjutkan utas, dan `wait_seconds` (5–120) untuk menunggu lebih singkat: bot yang masih bekerja lalu menjawab "still working" dengan id eksekusinya, dan kamu mendapat notifikasi saat selesai. Bot bisa memakai komputer dan aplikasi yang terhubung; langkah berisiko menunggu persetujuan. |
| `get_run` | Membaca | Status dan biaya eksekusi, serta peristiwa terbarunya: panggilan alat, output, dan galat |
| `react_to_message` | Mengubah | Memberi reaksi pada pesan dengan satu emoji, atau menarik kembali reaksimu (`remove`). Tanpa `message_id`, alat ini bereaksi pada balasan terbaru bot di percakapan. 👍 atau 👎 memberi tahu bot apakah balasannya berhasil. |
| `what_needs_me` | Membaca | Apa yang menunggumu: persetujuan, pengambilalihan, dan saran, masing-masing dengan tautan yang membukanya di Casama |
| `list_approvals` | Membaca | Tindakan yang menunggu persetujuan di ruang kerja |
| `decide_approval` | Bertindak | Menyetujui atau menolak tindakan yang tertunda. Bot langsung melanjutkan, atau melewati langkah itu. Gemini tidak pernah memutuskan: Gemini mendapat tautan persetujuan sebagai gantinya ([alasannya](#use-casama-in-gemini)). |
| `list_routines` | Membaca | Rutinitas botmu, beserta jadwal dan eksekusi berikutnya. Menerima bot (opsional). |
| `run_routine` | Bertindak | Memulai rutinitas sekarang, berdasarkan nama atau id. Berikan `request_id` agar percobaan ulang dalam satu menit tidak memulainya dua kali. Hasilnya muncul di Casama, sama seperti eksekusi terjadwal. |
| `list_sites` | Membaca | Halaman yang dipublikasikan di web dengan alamatnya sendiri, beserta host dan statusnya |
| `list_domains`, `get_domain` | Membaca | Domain yang terhubung dan dibeli: situs yang ditampilkan masing-masing, statusnya, data DNS yang perlu ditambahkan beserta yang ditunjukkan DNS saat ini |
| `check_domain` | Mengubah | Memeriksa DNS dan sertifikat domain sekarang (admin) |
| `connect_domain` | Mengubah | Menghubungkan domain milik ruang kerja, opsional ke situs yang sudah dipublikasikan; menjawab dengan data yang perlu ditambahkan (admin) |
| `search_domains` | Membaca | Nama beserta ketersediaan dan harganya. Hanya orang yang bisa membelinya, di aplikasi. |
| `list_packs` | Membaca | Bundel yang terpasang di ruang kerja |
| `preview_pack` | Membaca | Apa yang akan ditambahkan bundel dari GitHub atau direktori plugin, dan commit yang akan dipasang |
| `install_pack` | Mengubah | Memasang bundel pada commit yang sudah dipratinjau. Secret ditambahkan di aplikasi, tidak pernah lewat MCP. |

Kedua server juga punya [alat dokumentasi](#docs-tools-for-building-on-casama), dan server lokal punya `check_plugin` dan `gallery_search`.

`ask_bot` menunggu hingga 10 menit kecuali kamu memberikan `wait_seconds`. Jika bot butuh persetujuan, hasilnya bertuliskan `waiting_approval`; setujui di aplikasi Casama, atau dengan `decide_approval` jika ruang kerjamu mengizinkannya.

## Alat dokumentasi untuk membangun di atas Casama

Untuk orang yang membangun di atas Casama, dan coding agent mereka, ada server khusus dokumentasi di `https://api.casama.ai/mcp/docs`. Server ini tidak perlu masuk dan tidak bisa melihat akun apa pun. Server host mandiri juga punya satu, di `/mcp/docs`, yang membaca dokumentasi bawaan server itu.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Alat | Fungsinya |
| --- | --- |
| `search_docs` | Mencari di dokumentasi ini berdasarkan kata kunci dan mengembalikan bagian yang paling cocok, beserta alamatnya |
| `read_doc` | Satu halaman sebagai markdown, berdasarkan path (`/develop/plugins`) atau alamat. Berikan `section` untuk satu bagian saja. |
| `list_doc_pages` | Setiap halaman, beserta judul dan alamatnya |
| `get_api_operation` | Mencari [HTTP API](/develop/api) berdasarkan operationId (`sendMessage`), `METHOD /path`, atau kata kunci, lalu menampilkan parameter, body permintaan, dan respons sebagai tipe |
| `check_plugin` | Khusus server lokal: memeriksa folder [plugin](/develop/plugins) dengan cara yang sama seperti Casama saat memasang |
| `gallery_search` | Khusus server lokal: mencari di [galeri](https://gallery.casama.ai) untuk keahlian, aplikasi, rutinitas, bot, plugin, set awal, dan tampilan yang siap pakai, agar agen memakai ulang yang sudah ada sebelum membuatnya sendiri |

Server lokal juga punya alat-alat ini. Untuk menjalankan alat ini saja, tanpa masuk:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Lihat [Membangun dengan agen AI](/develop/agents) untuk cara lain agen bisa mempelajari Casama.

## Izinkan persetujuan dari aplikasi AI

Secara bawaan, aplikasi yang terhubung tidak bisa menyetujui atau menolak tindakan botmu, jadi bot tidak bisa membuat langkah berisikonya sendiri disetujui oleh aplikasi yang memintanya.

Untuk mengubahnya, pemilik atau admin membuka **Pengaturan → Pengaturan ruang kerja → Lanjutan → Hubungkan aplikasi AI** dan mengaktifkan **Izinkan persetujuan dari aplikasi AI**.

| Koneksi | Bisa memakai `decide_approval` |
| --- | --- |
| OAuth atau kunci API | Hanya jika **Izinkan persetujuan dari aplikasi AI** aktif |
| stdio lokal dengan proses masukmu sendiri | Ya, seperti di aplikasi |
| Gemini (masuk lewat Connected Apps Google) | Tidak pernah. Gemini mendapat tautan ke persetujuan di Casama |

Apa pun caranya, langkah berisiko tinggi tetap berhenti dan menunggu keputusan. Lihat [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy).

## Pakai Casama di Gemini

Gemini masuk ke Casama dengan OAuth seperti aplikasi di atas. Proses masuk Google kembali melalui alamat Connected Apps miliknya sendiri (`oauth-redirect.googleusercontent.com`), dan Casama menampilkan Gemini sebagai aplikasi yang dikenal di layar **Izinkan**. Saat ini kamu bisa menambahkan Casama sendiri dengan **Developer Mode** di aplikasi Gemini:

1. Aktifkan Developer Mode di pengaturan aplikasi Gemini.
2. Tambahkan server MCP jarak jauh dengan alamat `https://api.casama.ai/mcp` (atau [alamatmu sendiri](#find-your-address)).
3. Masuk ke Casama saat Gemini memintanya, pilih ruang kerja, lalu ketuk **Izinkan**.

Lalu tanyakan, misalnya:

- "@Casama tanya Research apa yang tersisa di daftar peluncuran"
- "@Casama apa yang perlu saya tangani?"
- "Jalankan ringkasan pagi saya di Casama"

Persetujuan tetap di Casama. Gemini bisa menampilkan daftar yang menunggumu, tetapi `decide_approval` tidak pernah mengambil keputusan atas permintaan Gemini, bahkan saat [Izinkan persetujuan dari aplikasi AI](#allow-approvals-from-ai-apps) aktif: alat ini menjawab dengan tautan yang membuka persetujuan di Casama, tempat kamu meninjaunya. Koneksi Gemini diputus seperti aplikasi lain, di bawah [aplikasi yang terhubung](#see-and-disconnect-connected-apps).

## Yang bisa dilihat aplikasi yang terhubung

Aplikasi yang terhubung bertindak atas namamu, di satu ruang kerja, dan hanya melalui [alat](#tools) di atas. Aplikasi itu melewati aturan yang sama dengan aplikasi Casama, jadi hanya bisa menjangkau apa yang bisa kamu jangkau di sana. Tidak ada alat yang membaca rahasia koneksimu, membeli apa pun, atau mengubah tagihan, dan `decide_approval` ditolak kecuali pemilik atau admin [mengizinkannya](#allow-approvals-from-ai-apps). Apa yang dilakukan aplikasi itu dengan yang dibacanya diatur oleh kebijakan privasi aplikasi itu sendiri. Lihat [Privasi dan keamanan](/guide/privacy) dan [casama.ai/privacy](https://casama.ai/privacy).

## Lihat dan putuskan koneksi aplikasi yang terhubung

Buka **Pengaturan → Pengaturan ruang kerja**, buka **Lanjutan**, dan cari **Aplikasi AI terhubung**. Di sana tercantum setiap aplikasi yang kamu hubungkan dengan masuk, beserta kapan terakhir dipakai. Pemilik dan admin melihat aplikasi terhubung milik setiap orang di ruang kerja, beserta siapa yang menghubungkan masing-masing.

Ketuk **Putuskan** di samping aplikasi. Aplikasi itu langsung kehilangan akses ke ruang kerja: permintaan berikutnya ditolak dan proses masuknya tidak bisa diperbarui. Untuk memakainya lagi, hubungkan lagi dari aplikasi itu. Menghapus Casama di dalam aplikasi itu juga mengakhiri aksesnya.

Kunci API berhenti berfungsi begitu dicabut di **Hubungkan aplikasi AI**, dan keluar dari ruang kerja memutus setiap koneksi yang kamu buat ke sana. Pertanyaan: [support@casama.ai](mailto:support@casama.ai).

## Batasan

- Server lokal memerlukan Node.js 20 atau yang lebih baru.
- Koneksi OAuth dan kunci API tidak dihitung sebagai masuk dua langkah. Di ruang kerja yang mewajibkan masuk dua langkah untuk admin, koneksi itu hanya mendapat akses anggota.
- Bagian **Hubungkan aplikasi AI** hanya ditampilkan untuk pemilik dan admin.
- Masuk dengan OAuth hanya menerima aplikasi yang alamat redirect-nya `https` atau `localhost`.

## Direktori

Casama ada di [registry MCP resmi](https://registry.modelcontextprotocol.io/) sebagai `ai.casama/casama`, dan di direktori yang membaca darinya:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Terkait

- [Koneksi](/guide/connections)
- [Otonomi, persetujuan, dan aturan tindakan](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Membangun dengan agen AI](/develop/agents)
- [Berbicara dengan agen luar (A2A)](/develop/a2a)
