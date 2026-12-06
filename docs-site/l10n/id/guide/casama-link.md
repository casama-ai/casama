# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link menghubungkan server Casama yang kamu jalankan sendiri ke ruang kerja Casama Cloud. Dulu namanya Casama Connect, dan bagian berbayarnya Cloud Connect.

Ada dua bagian. Kamu bisa memakai salah satunya, atau keduanya.

| Bagian | Yang diberikannya ke servermu | Biaya | Mulai dari mana |
| --- | --- | --- | --- |
| **Akses jarak jauh** | Alamat `https://….casama.link` yang bisa dijangkau ponselmu tanpa domain atau port terbuka, masuk dengan memindai kode, dan notifikasi di aplikasi dari App Store dan Google Play | Gratis di semua paket. Video langsung dari luar komputer tersedia mulai paket Plus. | [Pakai servermu di ponsel](/self-hosting/remote-access) |
| **Komputer cloud dan kredit** | Komputer bot yang berjalan di Casama Cloud, dan panggilan model yang dibayar dari kredit Casama Cloud | Ditagihkan ke ruang kerja cloud | [Komputer cloud dan kredit](/self-hosting/casama-link-cloud) |

Casama Link butuh akun Casama Cloud. Lihat [Mendaftar](/guide/getting-an-invite).

Bot, chat, memori, dan filemu tetap di servermu, apa pun pilihannya. Casama Cloud menyimpan catatan server yang tertaut (namanya, alamatnya, dan kapan terakhir kali melapor) dan meneruskan apa yang dibutuhkan bagian yang kamu pakai: notifikasi untuk akses jarak jauh, perintah komputer dan panggilan model untuk bagian berbayar.

<ReelEmbed id="i2" />

## Mana yang saya butuhkan?

- **Server saya berjalan di Mac atau PC saya, dan saya ingin memakainya dari ponsel.** Akses jarak jauh. Jalankan `casama selfhost remote on`, atau pilih **Gunakan di ponselmu** di **Pengaturan → Casama Link** di aplikasi desktop.
- **Server saya punya domain sendiri, tapi notifikasi tidak sampai ke aplikasi dari toko aplikasi.** Cukup bagian notifikasi dari akses jarak jauh: `casama selfhost remote link`. Lihat [Tautkan tanpa alamat](/self-hosting/remote-access#link-without-an-address).
- **Saya tidak ingin meng-hosting komputer bot atau mengelola kunci model.** Komputer cloud dan kredit.
- **Mesin server saya tidak bisa menjalankan komputer bot.** Komputer cloud memberi bot-botnya tempat untuk berjalan. Lihat [Komputer cloud dan kredit](/self-hosting/casama-link-cloud).

## Kunci

Setiap server yang tertaut memegang satu kunci (`kcc_…`) di `CASAMA_CLOUD_KEY`. Apa yang boleh dilakukan kunci itu bergantung pada cara pembuatannya:

| Dibuat oleh | Bisa melakukan | Memakai kredit |
| --- | --- | --- |
| Menautkan (`casama selfhost remote on` atau `remote link`, atau aplikasi desktop) | Memegang alamat, mengirim notifikasi | Tidak |
| **Kunci Casama Link baru** di layar Tagihan Casama Cloud | Komputer cloud, kredit model | Ya |
| API (`POST /v1/orgs/{id}/link/keys` dengan `scopes`) | Kombinasi apa pun dari keempatnya | Kalau mencakup komputer atau model |

Pemilik dan admin ruang kerja melihat server dan kunci yang tertaut di Casama Cloud di **Pengaturan → Tagihan**, pada **Tagihan per server, server Casama Link, dan kunci**. Mencabut kunci langsung menghentikan server itu memakainya, dan menghapus alamatnya kalau ada.

## Terkait

- [Pakai servermu di ponsel](/self-hosting/remote-access)
- [Komputer cloud dan kredit](/self-hosting/casama-link-cloud)
- [Host mandiri](/self-hosting/)
- [Penggunaan, anggaran, dan paket](/guide/usage)
- [Privasi dan keamanan](/guide/privacy)
