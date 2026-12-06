# Hosting mandiri

::: info Tersedia mulai rilis berikutnya
Hosting mandiri kembali di rilis berikutnya. Sampai rilis itu tersedia, unduhan, perintah, dan tombol aplikasi di halaman-halaman ini belum bisa dipakai.
:::

Casama berjalan di Casama Cloud, atau di komputer atau servermu sendiri. Kalau dihosting sendiri, satu mesin dengan Docker menjalankan seluruh stack: Supabase (Postgres, Auth, REST, dan Realtime), API dan worker Casama, supervisor sandbox dan proxy egress untuk komputer bot, relay TURN untuk tampilan langsung, serta Caddy untuk HTTPS. Kamu membawa kunci model sendiri atau model yang kamu jalankan sendiri.

## Pribadi dan bisnis

| | Pribadi | Bisnis |
| --- | --- | --- |
| **Untuk** | Satu orang, penggunaan pribadi. Bukan untuk kerja atau bisnis | Kerja dan perusahaan |
| **Harga** | Gratis | $29 per pengguna aktif per bulan, atau $24 per bulan jika ditagih tahunan. [Hubungi kami](mailto:partners@casama.ai) |
| **Cara mendapatkannya** | Masuk dengan akun Casama-mu | Kunci bisnis. Kunci uji coba 30 hari bisa didapat dari [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Orang** | Satu anggota | Pengguna aktif sebanyak slot di lisensi |
| **Bot** | Sebanyak yang bisa dijalankan mesinmu | Sebanyak yang bisa dijalankan mesinmu |
| **Model** | Kunci penyedia milikmu sendiri dan endpoint yang kompatibel dengan OpenAI, termasuk yang lokal, gratis. Atau [model Casama Cloud](/self-hosting/casama-link-cloud) dengan paket Cloud apa pun | Kunci penyedia milikmu sendiri dan endpoint yang kompatibel dengan OpenAI, gratis. Atau [model Casama Cloud](/self-hosting/casama-link-cloud) dengan paket Cloud apa pun |
| **Berbagi ruang kerja, SSO, ekspor audit** | Tidak | Bisnis. SSO dan penerusan audit tersedia dengan lisensi tahunan |

Lisensi pribadi menyertakan alamat [Casama Link](/self-hosting/remote-access) untuk ponselmu. Lisensi memperpanjang dirinya sendiri secara online. Saat lisensi habis, datamu tetap milikmu untuk dibaca dan diekspor. Lihat [Lisensi](/self-hosting/licenses).

## Apa yang terbuka dan apa yang tertutup

Aplikasi Casama, `computerd`, SDK, CLI, dan server MCP adalah open source (AGPL-3.0 dan Apache-2.0), begitu juga semua yang menentukan apa yang boleh dilakukan bot: aturan keamanan, komputer bot, dan penjaga jaringannya. Casama Cloud berjalan di Casama Engine, yang bukan open source.

Untuk menjalankan engine sendiri, kamu menginstalnya sebagai image kontainer bertanda tangan di bawah lisensi. Image ini tidak memerlukan login registry. Bagian yang terbuka, termasuk image komputer dan proxy egress, dibangun dari sumber publik. Lihat [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Dua cara menginstal

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Di komputermu](/self-hosting/desktop):** sekali klik di aplikasi Mac yang diunduh dari casama.ai, atau di aplikasi desktop Windows atau Linux.
- **[Di server](/self-hosting/server):** rilis host mandiri dari GitHub, diinstal dengan `install.sh` atau `casama selfhost install`.

Lalu lihat [Pembaruan dan rollback](/self-hosting/updates), [Apa yang dikirim pulang](/self-hosting/what-goes-home), [Konfigurasi](/self-hosting/configuration), dan [Operasional](/self-hosting/operations).

## Yang kamu dapatkan

Instalasi menjalankan layanan berikut dengan Docker Compose (proyek `casama-selfhost`, jadi tidak pernah bentrok dengan stack Casama lain di mesin yang sama):

| Layanan         | Fungsinya                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Satu-satunya alamat publik. Mendapatkan sertifikat TLS secara otomatis dan merutekan permintaan ke API, Supabase, atau aplikasi web. |
| `api`           | API Casama (port 8787 di dalam stack), plus Pages di port 8790.                                         |
| `worker`        | Menjalankan bot: chat, rutinitas, memori, koneksi, dan tugas terjadwal.                                          |
| `db`            | Supabase Postgres 17. Menyimpan semua data, termasuk rahasia terenkripsi di Supabase Vault.                         |
| `auth`          | Supabase Auth (akun, masuk, verifikasi dua langkah, SAML SSO).                                               |
| `rest`          | PostgREST, dipakai aplikasi untuk membaca data.                                                                       |
| `realtime`      | Supabase Realtime, yang mengalirkan pembaruan chat dan eksekusi ke aplikasi.                                           |
| `kong`          | Gateway Supabase di depan Auth, REST, dan Realtime.                                                    |
| `migrate`       | Berjalan sekali setiap kali mulai. Menunggu Auth dan Realtime, lalu menerapkan migrasi database Casama.             |
| `supervisor`    | Membuat, menidurkan, dan membangunkan komputer bot. Satu-satunya layanan yang punya akses ke socket Docker.                   |
| `egress`        | Satu-satunya jalur dari komputer ke internet. Memblokir alamat privat, loopback, dan metadata cloud.        |
| `turn`          | Relay coturn untuk tampilan langsung komputer desktop.                                                           |

Profil Compose opsional menambahkan lebih banyak:

| Profil      | Layanan                                   | Nyalakan dengan                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter, dan Grafana      | Opsi penginstal `--monitoring`                |
| `search`     | SearXNG, pencarian web gratis untuk bot          | Opsi penginstal `--search`                            |
| `backup`     | Cadangan harian di luar lokasi                     | Opsi penginstal `--backups`                           |
| `link`       | `connector`: tunnel Casama Link, alamat publik tanpa domain | `casama selfhost remote on`, lihat [Pakai servermu di ponsel](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, untuk **Ekspor PDF** di halaman     | Lihat [PDF halaman](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, penyimpanan objek yang kompatibel dengan S3    | Lihat [Penyimpanan objek](/self-hosting/configuration#object-storage) |

Alur sebuah permintaan:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Komputer bot adalah kontainer Docker bernama `casama-c-<id>`. Kontainer ini berjalan sebagai pengguna non-root dengan filesystem root yang hanya bisa dibaca, tanpa capability Linux, dengan batas CPU, memori, dan proses, serta jaringan privat yang satu-satunya jalan keluarnya adalah proxy egress. Lihat [Penyedia komputer](/self-hosting/computers) untuk detailnya dan untuk menjalankan komputer di E2B, Daytona, Kubernetes, dan lainnya.

## Terkait

- [Instal di komputermu](/self-hosting/desktop)
- [Instal di server](/self-hosting/server)
- [Lisensi](/self-hosting/licenses)
- [Pembaruan dan rollback](/self-hosting/updates)
- [Apa yang dikirim pulang](/self-hosting/what-goes-home)
- [Konfigurasi](/self-hosting/configuration)
- [Operasional](/self-hosting/operations)
- [Penyedia komputer](/self-hosting/computers)
- [Pakai servermu di ponsel](/self-hosting/remote-access)
- [Model, komputer, dan kredit Casama Cloud](/self-hosting/casama-link-cloud)
- [Pindah ke Casama Cloud](/self-hosting/move-to-cloud)
- [Pemecahan masalah](/self-hosting/troubleshooting)
- [Mulai cepat](/quick-start)
- [CLI](/develop/cli)
- [Agen AI host mandiri dengan Docker, langkah demi langkah](https://casama.ai/learn/how-to-self-host-an-ai-agent) (di casama.ai)
