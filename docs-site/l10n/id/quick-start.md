# Mulai cepat

Masuk, lalu beri bot pertamamu tugas. Sekitar 15 menit.

Casama berjalan di Casama Cloud, atau di komputer atau servermu sendiri. Kebanyakan orang memulai dengan Casama Cloud.

Dapatkan [Casama Cloud](https://casama.ai/download) di aplikasi atau di [app.casama.ai](https://app.casama.ai), lalu lompat ke [langkah 5](#_5-meet-your-first-bot). Kamu juga bisa memulai tanpa memasang apa pun dengan mengirim pesan ke [@casama_ai_bot](https://t.me/casama_ai_bot) di Telegram, mengirim email ke **get@casama.app**, atau mengirim pesan ke Casama di [Messenger](https://m.me/1539129842611601). Lihat [Aplikasi chat](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Atau jalankan servermu sendiri

Gratis untuk penggunaan pribadi satu orang; penggunaan bisnis memerlukan [lisensi](/self-hosting/licenses). Pilih salah satu:

- **Di komputermu:** di aplikasi Mac dari casama.ai, atau aplikasi Windows atau Linux, pilih **Jalankan di Mac ini** (**Jalankan di komputer ini**) di layar masuk. Lihat [Memasang di komputermu](/self-hosting/desktop). Penyiapannya mencakup langkah 2 sampai 4.
- **Di server:** jalankan `casama selfhost install --domain casama.example.com` (atau `--local`). Lihat [Memasang di server](/self-hosting/server).

## 2. Pasang klien

- **Aplikasi**: iOS, iPadOS, Android, macOS, Windows, Linux, dan web. Di Mac, ambil aplikasinya dari [casama.ai/download](https://casama.ai/download), bukan dari Mac App Store, kalau kamu ingin bot memakai Mac-mu atau ingin menjalankan server di sana; lihat [aplikasi Mac mana yang sebaiknya diambil](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, atau unduh binary dari [halaman rilis](https://github.com/casama-ai/casama-releases/releases). Lihat [CLI](/develop/cli).

## 3. Masuk ke servermu

**Di aplikasi:**

1. Ketuk **Ayo mulai**.
2. Ketuk **Opsi lainnya**, lalu tombol yang menampilkan server saat ini (**Server:** diikuti alamat). Masukkan alamat servermu (misalnya `https://casama.example.com`, atau alamat yang dicetak `--local`) lalu ketuk **Hubungkan**.
3. Ketuk **Lanjutkan dengan email** → **Pakai kata sandi saja** → **Baru di sini? Buat akun**, lalu masukkan email dan kata sandi.

Akun pertama di server menjadi pemiliknya.

::: info Tautan email, Google, dan Apple
Masuk dengan tautan yang dikirim lewat email memerlukan server yang bisa mengirim email, sedangkan masuk dengan Google dan Apple perlu disiapkan di server. Server baru belum punya keduanya, jadi mulailah dengan kata sandi. Lihat [Konfigurasi](/self-hosting/configuration).
:::

**Dengan CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Tambahkan model

Bot memerlukan model. Di Casama Cloud, bot sudah punya model. Di servermu sendiri, buka **Pengaturan** → **Kunci model** lalu pilih salah satu ini:

- **Lanjutkan dengan ChatGPT** untuk memakai paket ChatGPT yang sudah kamu bayar. Ini memerlukan aplikasi desktop, atau `casama credential chatgpt` di CLI.
- **Tambah kunci** untuk OpenRouter, OpenAI, Anthropic, Google, atau xAI.
- **Tambah kunci** → **OpenAI-compatible server** untuk model lokal yang dijalankan oleh Ollama, LM Studio, atau vLLM. Pakai alamat yang bisa dijangkau server: di server host mandiri, itu adalah alamat jaringan mesin model, bukan `localhost`, yang diizinkan dengan `OUTBOUND_ALLOW_CIDRS` (lihat [Konfigurasi](/self-hosting/configuration)). Panggilan ke model lokal tidak dikenai biaya.

Dengan CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Kenali bot pertamamu

Saat pertama kali masuk, aplikasi bertanya **Bot harus memanggilmu apa?**, lalu membuat ruang kerja dengan namamu dan bot pribadi bernama Casama, dan membuka obrolannya. Ini adalah percakapan **Umum** milik bot, tempat pertanyaan cepat, ringkasan, dan sarannya masuk. Obrolan dimulai kosong, dengan tile untuk **Hubungkan aplikasimu** dan beberapa permintaan pembuka yang bisa kamu ketuk. Lebih suka menyiapkan semuanya sendiri? Pilih **Siapkan secara manual** selagi ruang kerja dibuat.

Bot pertamamu sudah menyalakan sapaan: setiap pagi bot mengirim ringkasan, dan sepanjang hari bot mencari hal yang bisa dibantunya lalu menawarkannya sebagai saran yang bisa kamu terima atau abaikan. Lihat [Rutinitas dan pemicu](/guide/routines#check-ins).

Dengan CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Beri bot pekerjaan sungguhan

Coba tugas yang memerlukan komputernya:

> Cari lima framework web Rust dengan bintang terbanyak di GitHub, bandingkan rilis terbarunya, lalu simpan tabelnya ke `frameworks.md`.

Buka komputer bot untuk menontonnya bekerja. Saat bot ingin melakukan sesuatu yang berisiko, persetujuan muncul di obrolan dan sebagai notifikasi. Apa yang dibuatnya, seperti tabel di atas, laporan, gambar, dan situs, disimpan di [Pustaka](/guide/library).

::: tip Apakah berhasil?
Casama adalah open source. Kalau Casama berguna bagimu, [bintang di GitHub](https://github.com/casama-ai/casama) membantu orang lain menemukannya.
:::

## Langkah berikutnya

- Hubungkan alat-alatmu: [Aplikasi dan koneksi](/guide/connections)
- Jalankan sesuai jadwal: [Rutinitas dan pemicu](/guide/routines)
- Tentukan apa yang boleh dilakukannya sendiri: [Otonomi dan persetujuan](/guide/autonomy)
- Undang timmu: [Ruang kerja dan tim](/guide/workspaces)
- Jangkau dari Slack, Teams, Telegram, dan lainnya: [Aplikasi chat](/guide/chat-apps)
- Pakai dari alat coding-mu: [Menghubungkan aplikasi AI](/guide/mcp)
