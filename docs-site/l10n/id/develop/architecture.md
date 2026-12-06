---
description: "Cara Casama dibangun: peta repositori, perjalanan satu pesan chat dari aplikasi ke komputer bot dan kembali, serta letak batas-batas keamanannya."
---

# Cara Casama dibangun

Halaman ini untuk orang yang ingin membaca atau mengubah kode Casama. Halaman ini memetakan repositori, mengikuti satu pesan chat dari aplikasi ke komputer dan kembali, serta menunjukkan letak batas-batas keamanan. Untuk menyiapkan mesin pengembangan, lihat [Berkontribusi ke Casama](/develop/contributing).

## Komponennya

Server Casama adalah sekumpulan kecil layanan di sekitar satu database Postgres:

| Layanan                   | Fungsinya                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | HTTP API di bawah `/v1`, stream eksekusi langsung, webhook masuk, A2A, dan server MCP yang di-host |
| **Worker**                | Menjalankan bot: setiap eksekusi adalah workflow tahan lama yang bertahan dari crash atau restart                      |
| **Supabase**              | Postgres, Auth, Realtime, dan Vault. Setiap tabel punya row-level security                          |
| **Supervisor**            | Menyalakan, menghentikan, dan berkomunikasi dengan komputer. Ini satu-satunya layanan yang punya socket Docker             |
| **Komputer**             | Satu container per komputer, dengan `computerd` di dalamnya                                             |
| **Egress proxy**          | Jalan setiap komputer ke internet. Proxy ini memblokir alamat privat                               |
| **TURN relay**            | Membawa tampilan langsung komputer desktop                                                     |
| **Server halaman**          | Menyajikan halaman yang dibuat bot, dari origin-nya sendiri                                                   |

API dan worker adalah satu codebase TypeScript. `MODE=api` menyajikan HTTP dan `MODE=worker` menjalankan workflow. Casama Cloud menjalankan sumber TypeScript langsung dengan Node.js. Image host mandiri berisi kode yang sama dalam bentuk bundel dan minified.

File compose rilis host mandiri menambahkan beberapa layanan opsional: `connector` untuk [akses jarak jauh](/self-hosting/remote-access), `backup`, SearXNG untuk pencarian web, renderer PDF, Caddy untuk HTTPS, serta Prometheus dan Grafana untuk pemantauan.

## Peta repositori

| Folder                  | Isinya                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API (`src/api`, dengan rute jam tangan di `src/api/routes/watch.ts`) dan worker (`src/worker`), penagihan, Casama Link (`src/link`) dan server halaman (`src/pages`) |
| `apps/supervisor`       | HTTP API dan proxy terminal milik supervisor                                                                       |
| `packages/contracts`    | Setiap rute dan skema (Zod), termasuk milik jam tangan (`src/watch.ts`, `src/routes/watch.ts`). Dokumen OpenAPI dan klien Dart dibuat dari sini |
| `packages/agent`        | Runtime agen: loop eksekusi, pembangunan konteks, memori, alat, gateway model, dan integrasi; kata-kata sederhana dan snapshot untuk jam tangan (`src/watch.ts`) |
| `packages/db`           | Skema Drizzle yang ditarik dari migrasi, klien database, `withUserSession`, dan helper pengujian           |
| `packages/domain`       | Logika murni tanpa I/O: peran, persetujuan, anggaran, batas, dan risiko mana yang boleh diizinkan jam tangan (`src/watch.ts`)     |
| `packages/formats`      | Format builder dan pemeriksaannya: keahlian, Agent Plugins, bundel, plugin dan kartu live, dokumen galeri, gambar bot (Apache-2.0) |
| `packages/safety`       | Aturan keamanan: persetujuan, aturan tindakan, apa yang tidak boleh dilakukan bot di situs web, peran, jam tenang, penyamaran rahasia |
| `packages/sandbox`      | Antarmuka penyedia komputer, penyedia Docker, klien `computerd`, dan object store                    |
| `packages/mcp`          | `@casama/mcp`, server MCP yang memungkinkan alat coding mengendalikan bot-botmu                                               |
| `packages/plugin-check` | `casama-plugin-check`, pemeriksa plugin, yang juga dijalankan sebagai GitHub Action                                              |
| `packages/evals`        | Evaluasi agen dan tugas-tugasnya                                                                                  |
| `packages/observability`| Logging, OpenTelemetry, dan pelaporan error                                                                         |
| `client`                | Aplikasi Flutter untuk iOS, Android, macOS, Windows, Linux, dan web                                                |
| `client/ios/CasamaWatch` | Aplikasi Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets` di sebelahnya berisi komplikasi, widget Tumpukan Cerdas, dan kontrolnya; `Shared` berisi yang dipakai keduanya (klien API, model, penyimpanan kunci, teks) |
| `client/wear`           | Aplikasi Wear OS: proyek Gradle tersendiri, jadi build ponsel tidak pernah ikut mem-build-nya. Layar Compose, tile, komplikasi, notifikasi |
| `client/lib/features/watch` | Sisi ponsel untuk jam tangan: jembatan yang memasukkan jam tangan ke akun, dan Pengaturan → Jam tangan                           |
| `dart/casama_api`       | Klien REST Dart yang dibuat otomatis. Jangan diedit manual                                                              |
| `dart/casama_sdk`       | [SDK Dart](/develop/sdk): login, event eksekusi bertipe, pemantauan eksekusi secara langsung                                         |
| `dart/cli`              | [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | Agen di dalam setiap komputer, dan di komputermu sendiri dalam mode pendamping desktop                                 |
| `supabase`              | Migrasi (sumber kebenaran untuk skema) dan pengujian pgTAP di `supabase/tests`. Kunci jam tangan ada di `20270207100001_watch_keys.sql` |
| `infra`                 | File compose, image komputer, egress proxy, TURN, konektor akses jarak jauh, cadangan, Helm, pemantauan    |
| `ee`                    | Fitur enterprise dengan lisensi terpisah: ekspor log audit dan single sign-on SAML                            |
| `skills`                | Keahlian yang disertakan di setiap server                                                                               |
| `gallery`               | Situs galeri: tema, wallpaper, keahlian, aplikasi, bot awal, ide rutinitas, dan plugin                       |
| `site`                  | Situs web casama.ai                                                                                              |
| `link-site`             | Halaman casama.link sendiri: apa itu alamat Casama Link, dan cara melaporkannya (D-317)                              |
| `docs-site`             | Dokumentasi ini (VitePress)                                                                                             |
| `deploy`                | Template deploy sekali klik untuk platform hosting                                                                   |
| `examples`              | Contoh plugin dan contoh aplikasi SDK                                                                               |
| `scripts`               | Skrip pengembangan, pengujian, dan pengemasan. Untuk aplikasi jam tangan: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Catatan proyek: catatan arsitektur dan log keputusan                                                          |

## Satu pesan chat, dari awal sampai akhir

1. **Aplikasi mengirimnya.** Aplikasi memanggil `POST /v1/conversations/{id}/messages`. Pembacaan dan pengeditan sederhana langsung ke Supabase di bawah row-level security; apa pun yang melakukan pekerjaan melewati API.
2. **API mencatatnya.** Di dalam sesi database orang itu, API menyimpan pesan, membuat eksekusi dalam antrean, dan memasukkan workflow `agentRun` ke antrean, dengan ID eksekusi sebagai ID workflow. API langsung menjawab dengan ID eksekusi.
3. **Worker menjalankannya.** Sebuah worker mengambil workflow itu. Worker memeriksa apakah eksekusi diizinkan (anggaran, kuota, model sudah diatur), memanggil kembali memori, dan menyusun konteks.
4. **Model menjawab.** Panggilan model melewati gateway model, yang beralih ke model berikutnya saat terkena batas laju, error server, dan timeout. Setiap panggilan model dan panggilan alat adalah langkah tahan lama tersendiri, jadi worker yang crash melanjutkan dari langkah terakhir yang selesai, bukan mulai dari awal.
5. **Alat memakai komputer.** Saat alat memerlukan komputer (`shell.exec`, file, browser), worker meminta supervisor menyalakan atau membangunkan komputer bot, lalu mengirim perintah ke `computerd` di dalamnya. Apa pun yang diambil komputer dari internet melewati egress proxy. Sebuah eksekusi bisa punya tempat kerja kedua: komputer milik orang yang diwakilinya, kalau orang itu mengizinkan bot tersebut masuk (aplikasi desktop menjalankan `computerd` di sana dan API membuat tunnel ke sana). `packages/agent/src/places.ts` menentukan tempat-tempat sebuah eksekusi, setiap panggilan alat komputer menyebut satu tempat dengan `where` atau memakai default eksekusi, dan komputer bot sendiri selalu menjadi default itu kecuali orangnya memilih lain.
6. **Persetujuan menjedanya.** Jika panggilan alat memerlukan persetujuan seseorang, eksekusi mengirim `approval.requested` dan menunggu, secara tahan lama, selama apa pun yang diperlukan.
7. **Event dialirkan kembali.** Setiap langkah menambahkan event eksekusi bernomor dalam satu transaksi. Trigger database menyiarkannya di Supabase Realtime, yang didengarkan aplikasi, dan di Postgres `NOTIFY`, yang diteruskan API ke stream server-sent events di `/v1/runs/{id}/events` yang dipakai CLI dan SDK. Klien yang melewatkan event bisa mengejar ketertinggalan berdasarkan nomor urut.
8. **Eksekusi berakhir.** Worker menyimpan jawaban, mengekstrak memori baru, mencatat penggunaan, dan mengirim `run.completed`. Permintaan pembatalan terdeteksi dalam setengah detik saat streaming, atau pada langkah berikutnya.

Rutinitas, webhook, aplikasi chat, panggilan A2A, dan pemicu perangkat semuanya memulai eksekusi dengan cara yang sama: membuat eksekusi dan memasukkan workflow yang sama ke antrean.

## Dasar-dasar model data

Skemanya ada di `supabase/migrations`. Tabel yang akan pertama kali kamu temui:

- **`organizations`** (ruang kerja), **`memberships`** dengan peran (pemilik, admin, anggota), dan **`profiles`**. Hampir setiap baris lain membawa `org_id`.
- **`bots`**, dengan instruksi, model, tingkat otonomi, dan komputer default-nya.
- **`conversations`** dan **`messages`**: chat. Satu percakapan bisa melibatkan lebih dari satu bot.
- **`runs`** dan **`run_events`**: satu eksekusi per pekerjaan bot, beserta log event-nya yang tanpa celah.
- **`computers`** dan **`checkpoints`**: komputer bot dan status-status tersimpannya.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** dan **`model_credentials`**.
- **`creations`**: Pustaka, satu baris per hal yang dibuat bot (halaman, gambar, file).
- **`usage_ledger`**: setiap panggilan model dan setiap detik waktu komputer, beserta biayanya.
- **`watch_keys`**: satu baris per jam tangan yang sudah masuk (hanya sidik jari kuncinya), dengan **`watch_key_requests`** untuk kode login dan **`watch_prefs`** untuk apa yang boleh dilakukan jam tangan seseorang.

Kunci model dan rahasia bernama disimpan di Supabase Vault. Tabel hanya menyimpan referensinya.

## Batas keamanan

- **Isolasi ruang kerja ditegakkan oleh Postgres.** API menjalankan setiap permintaan di dalam `withUserSession`, yang mengalihkan transaksi ke peran `authenticated` dengan klaim JWT pemanggil. Kebijakan row-level security, yang dibangun di atas helper seperti `is_member`, `has_role` dan `can_access_bot`, menentukan apa yang bisa dilihat orang itu. Bug di sebuah rute tidak bisa membaca baris milik ruang kerja lain.
- **Worker bukan superuser.** Worker terhubung sebagai peran database-nya sendiri dengan kebijakan per tabel yang eksplisit dan tanpa cara melewati row-level security. Tabel baru memberinya akses dengan `public.allow_worker`.
- **Rahasia tidak pernah sampai ke model.** Kunci ditulis ke Vault lewat API dan tidak pernah dikembalikan. Alat menulis `{{secret:NAME}}`, dan worker menggantinya dengan nilai asli hanya saat host tujuan ada di allowlist rahasia itu. Setiap event, pesan, dan hasil alat melewati penyamar yang mengenal rahasia-rahasia eksekusi tersebut.
- **Konten tidak tepercaya ditandai.** Halaman web, file, dan output alat dibungkus sebagai tidak tepercaya di konteks model, dan HTTP keluar dari alat menolak alamat privat, loopback, dan metadata cloud setelah resolusi DNS.
- **Komputer dikunci rapat.** Setiap komputer berjalan sebagai pengguna 1000 dengan root filesystem hanya-baca, semua kapabilitas Linux dicabut, `no-new-privileges` dan batas proses, di jaringan internalnya sendiri. Satu-satunya jalan keluar adalah egress proxy, dengan kredensial per komputer. Hanya supervisor yang memegang socket Docker.
- **Gerbang pendaftaran Casama Cloud ada di satu tempat.** Hook "before user created" di Supabase Auth memuat aturan yang hanya mengizinkan akun baru untuk alamat yang ada di `waitlist_entries` (diizinkan lewat batch, kode undangan, atau manual), atau yang punya undangan ruang kerja yang masih berlaku dan slot kosong. Kode kampanye ada di `invite_campaigns`, sakelar nyala/matinya adalah pengaturan `signup_gate`, dan loop worker mengirim email "You're in" serta mengaitkan pendaftaran dengan entrinya. Gerbang ini hanya ada di tempat penagihan aktif, jadi server host mandiri tidak pernah menemuinya.
- **Tindakan berisiko memerlukan manusia.** Aturan persetujuan di `packages/safety` menggabungkan tingkat otonomi bot, risiko setiap alat, dan izin "always allow" yang masih berlaku.
- **Komputer pribadi seseorang dipinjamkan, tidak pernah diberikan.** Komputer bot selalu salah satu komputer cloud milik ruang kerja (trigger database menjaga `bots.default_computer_id` agar tidak menunjuk komputer pribadi). Komputer seseorang hanya menjadi tempat kerja dalam eksekusi yang bertindak atas nama orang itu, hanya untuk bot yang ada di daftar izinnya, dan tidak pernah dalam eksekusi latar belakang (aplikasi chat, pemantau, webhook); rutinitas hanya menjangkaunya jika pembuatnya mengaturnya begitu. Tunnel memeriksa daftar izin lagi di setiap panggilan.
- **Halaman bot punya origin sendiri.** Halaman yang diterbitkan bot disajikan dari alamat terpisah dengan content security policy yang ketat, jadi halaman tidak bisa menjangkau sesi aplikasi.
- **Konten bisa dienkripsi saat disimpan** per ruang kerja, dengan kunci yang dibungkus secara lokal atau oleh AWS KMS.

## Kode yang dibuat otomatis

`packages/contracts` adalah satu-satunya sumber untuk API. `pnpm gen` menulis `packages/contracts/openapi.json` (disajikan sebagai [referensi API](/api/)) dan membuat ulang `dart/casama_api` serta file-file SDK yang dibuat otomatis. `pnpm --filter @casama/db pull` membuat ulang skema Drizzle dari database. CI gagal jika ada file yang dibuat otomatis tidak mutakhir.

## Alasan di balik semuanya

`docs/DECISIONS.md` di repositori mencatat setiap keputusan desain beserta alasannya, bernomor mulai `D-001`. `docs/ARCHITECTURE.md` adalah peta rinci sesuai yang dibangun, dengan file di balik setiap fitur. Cari di keduanya sebelum mengubah sesuatu yang terlihat disengaja.
