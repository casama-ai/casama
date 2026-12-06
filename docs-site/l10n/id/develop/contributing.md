# Berkontribusi ke Casama

Casama bersifat open source, dan laporan bug, perbaikan dokumentasi, pengujian, serta fitur semuanya disambut baik. Halaman ini membantumu menyiapkan mesin pengembangan, menunjukkan cara menjalankan pemeriksaan, dan menjelaskan bagaimana sebuah perubahan bisa masuk. Untuk peta kodenya, baca dulu [Cara Casama dibangun](/develop/architecture).

- Menemukan bug? [Buka issue](https://github.com/casama-ai/casama/issues/new/choose) dengan langkah-langkah untuk mereproduksinya.
- Merencanakan perubahan besar? Mulai [diskusi](https://github.com/casama-ai/casama/discussions) dulu, agar kalian sepakat soal pendekatannya sebelum kamu menulisnya.
- Menemukan masalah keamanan? Jangan buka issue. Ikuti [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Ingin mulai dari yang kecil? Cari [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) dan beri tahu bahwa kamu mengambilnya.

## Isi repositori

[`casama-ai/casama`](https://github.com/casama-ai/casama) berisi bagian Casama yang terbuka: aplikasi (`client/`, termasuk aplikasi Apple Watch dan Wear OS), ekstensi browser (`apps/extension`), `computerd`, CLI dan SDK (`dart/`, `packages/client`), server MCP dan pemeriksa plugin, skema API (`packages/contracts`), aturan keamanan (`packages/safety`), image komputer bot dan pengaman jaringan (`infra/`), kit untuk membangun di atas Casama, dan dokumentasi ini. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) mencantumkan setiap folder.

Casama Engine (API, worker, agen, dan database di balik Casama Cloud) tidak open source dan tidak ada di repositori, jadi perubahan untuknya tidak bisa dikirim sebagai pull request. Sampaikan apa yang kamu butuhkan lewat issue. Aplikasi dan CLI berjalan dengan Casama Cloud.

## Yang kamu butuhkan

| Alat    | Versi                                  | Dipakai untuk                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 atau lebih baru (lihat `.nvmrc`)               | Paket TypeScript dan ekstensi  |
| pnpm    | 12 (`packageManager` di `package.json`)  | Dependensi JavaScript                    |
| Dart    | 3 (stabil)                               | CLI, SDK, dan `computerd`              |
| Flutter | 3.50                                     | Aplikasi                                   |

Di macOS: `brew install node pnpm`, lalu instal Flutter. Di Ubuntu dan Debian: `npm install -g pnpm@12` (atau `corepack enable`), lalu Flutter. Untuk aplikasi desktop Linux, instal juga paket build-nya:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` bersifat opsional: tanpanya, berbagi layar dari aplikasi Linux tidak menyertakan audio sistem.

Lalu clone repositori dan instal dependensi JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Menjalankan aplikasi

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Gunakan `-d linux`, `-d chrome`, simulator iOS, atau emulator Android sebagai pengganti `macos` jika kamu mau. Aplikasi mendapatkan semua hal lain yang dibutuhkannya dari API, jadi alamat API adalah satu-satunya pengaturan. Masuk dengan akun Casama-mu. Build resmi untuk toko aplikasi dibuat oleh Stackwares.

### Kartu peta

Peta yang digambar bot di chat memuat tile-nya dari salah satu dari empat sumber, dicoba dengan urutan ini: Google Map Tiles, MapTiler, HERE, lalu OpenStreetMap. Sumber tanpa kunci dilewati. Saat satu sumber gagal (ditolak, terkena batas laju, offline), setiap peta berikutnya dalam sesi aplikasi itu beralih ke sumber selanjutnya.

Berikan kuncinya saat kamu mem-build aplikasi, dengan `--dart-define` atau file yang diberikan ke `--dart-define-from-file`:

| Pengaturan | Sumber |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Tanpa kunci, peta memakai tile publik OpenStreetMap. Pasang kuota harian pada kunci Google agar lalu lintas berlebih mendapat penolakan, yang lalu diteruskan ke sumber berikutnya, bukan tagihan. HERE punya peringatan tetapi tidak punya batas pengeluaran yang pasti, jadi biarkan kuncinya kosong kecuali kamu memantau penggunaannya.

## Menjalankan CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Lihat [CLI](/develop/cli) untuk setiap perintah.

## Menjalankan dokumentasi

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Menjalankan pemeriksaan

Jalankan yang relevan dengan perubahanmu sebelum melakukan push. CI repositori menjalankan semuanya di setiap pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Untuk satu paket, gunakan namanya: `pnpm --filter @casama/safety test`. Untuk satu file pengujian aplikasi: `(cd client && flutter test test/<file>_test.dart)`.

- **Tidak ada pengujian yang memanggil model sungguhan atau Casama Cloud.** Pengujian aplikasi berjalan dengan backend palsu, dan pengujian end-to-end CLI dilewati kecuali `CASAMA_E2E_API` mengarah ke sebuah server.
- **Di Windows, `flutter test` pertama butuh beberapa menit.** Hook build native Flutter (sqlite3, flutter_soloud, cnativeapi, dan lainnya) di-build ulang setiap kali `PATH` berubah, jadi berpindah antara PowerShell, Git Bash, dan terminal lain memakan sekitar 2,5 menit sekali. Selain itu, kompilasi pertama tertahan di "loading" selama 2–3 menit sementara Windows Defender memindai cache paket. Setelah itu satu file pengujian butuh sekitar 15 detik. Agar lebih cepat, jalankan pengujian dari satu jenis shell saja dan tambahkan pengecualian Defender (admin) untuk checkout, `%LOCALAPPDATA%\Pub\Cache` dan Flutter SDK, atau taruh semuanya di Dev Drive.
- **Build Android di Windows:** JDK, SDK, emulator, dan perangkat rilis disiapkan seperti di [Build Android di Windows](./android-windows.md).

## Aturan untuk setiap perubahan

1. **Hanya folder terbuka.** Ubah folder yang tercantum di `LICENSING.md`. `package.json` di root, `pnpm-workspace.yaml`, `pnpm-lock.yaml`, dan file konfigurasi root lainnya ditulis oleh proses sinkronisasi; jika perubahanmu perlu mengubah salah satunya, sebutkan di pull request.
2. **Kontrak lebih dulu.** Ubah rute dan skema di `packages/contracts`, jalankan `pnpm gen`, lalu commit apa yang ditulisnya. Jangan pernah mengedit klien Dart yang dibuat otomatis (`dart/casama_api`) secara manual.
3. **Tanpa rahasia** di kode, log, fixture, atau output pengujian.
4. **Pengujian di setiap perubahan.** Jika pengujian gagal, perbaiki penyebabnya; jangan lewati pengujiannya.
5. **Teks di aplikasi** dimasukkan ke `client/lib/l10n/app_en.arb`.
6. **Dependensi baru** dalam versi kompatibel terbaru, dan sesuai dengan lisensi folder tersebut. Letakkan peningkatan versi di commit tersendiri.
7. **Dokumentasi berubah bersama perilaku** yang dijelaskannya. Dokumentasi pengguna ada di `docs-site/`.
8. **Format hanya yang kamu sentuh.** Jalankan `npx biome check --write <files>` pada TypeScript yang kamu ubah dan `dart format <files>` pada file Dart yang kamu buat. Kode aplikasi yang ada tidak mengikuti lebar `dart format`, jadi edit file Dart yang sudah ada secara manual. Jangan memformat ulang seluruh folder.

## Mengirim perubahan

1. Fork repositori dan buat branch dari `main`.
2. Buat perubahanmu dalam commit kecil yang terfokus, beserta pengujiannya.
3. Tambahkan sign-off di setiap commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Ini menambahkan baris `Signed-off-by` yang menyatakan [Developer Certificate of Origin](https://developercertificate.org/): bahwa kamu yang menulis perubahan itu atau punya hak untuk mengirimkannya.
4. Buka pull request di `casama-ai/casama` dan isi templatnya: apa yang berubah, mengapa, dan bagaimana kamu mengujinya.
5. Tanda tangani [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) sekali saja dengan berkomentar di pull request pertamamu: "I have read the Casama CLA (CLA.md) and I agree to it."

Seorang maintainer meninjaunya, biasanya dalam beberapa hari. Pull request kecil paling cepat ditinjau.

**Apa yang terjadi saat kami menerimanya:** repositori publik adalah salinan dari repositori privat Casama, yang diperbarui satu commit sinkronisasi setiap kali. Seorang maintainer menyalin pull request-mu ke repositori privat, dengan kamu sebagai co-author, dan menjalankan pemeriksaan lengkap di sana. Perubahanmu lalu masuk di commit sinkronisasi berikutnya, dan kami menutup pull request-mu dengan tautan ke commit tersebut. Jadi pull request-nya tampil sebagai ditutup, bukan di-merge, tetapi perubahan dan kreditmu tetap masuk ke repositori.

## Lisensi

Aplikasi, `computerd` dan aturan keamanan (aturan kapan bot harus bertanya dulu, apa yang tidak boleh dilakukannya di situs web, siapa boleh melakukan apa di ruang kerja, jam tenang, dan cara rahasia disembunyikan), image komputer bot, dan pengaman jaringan berlisensi AGPL-3.0. SDK, CLI, server MCP, kit plugin, contoh, dan dokumentasi ini berlisensi Apache-2.0, jadi apa yang kamu bangun di atas Casama bisa memakai lisensi apa pun. Casama Cloud berjalan di atas Casama Engine, yang tidak open source. Kontribusimu dipublikasikan dengan lisensi folder yang kamu ubah, dan setiap kontribusi memerlukan [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) sekali saja. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) berisi detailnya, dan [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) mengatur penggunaan nama Casama untuk fork.
