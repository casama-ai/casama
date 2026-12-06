# Chat grup

Chat grup menempatkan beberapa bot dalam satu percakapan denganmu, sehingga mereka bisa membagi pekerjaan dan melanjutkan hasil kerja satu sama lain. Gunakan saat tugas butuh lebih dari satu spesialis, seperti peneliti, penulis dan desainer yang menggarap peluncuran yang sama.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Buat chat grup

Kamu butuh minimal dua bot di ruang kerja.

1. Di bilah samping, pilih **Tambah** (tombol **+**), lalu **Chat grup baru**.
2. Di bagian **Bot**, pilih 2 sampai 10 bot. Tiap bot menampilkan apa yang sedang dikerjakannya, dan sebuah angka menunjukkan urutan mereka bergabung. Dengan lebih dari enam bot, kolom pencarian membantumu menemukannya. Bot yang diarsipkan tidak ditawarkan.
3. Strip di atas menampilkan grup sejauh ini. Bot pertama yang kamu pilih **Memimpin grup** dan memakai mahkota. Ketuk bot lain di strip untuk menjadikannya pemimpin, atau **x**-nya untuk mengeluarkannya.
4. Opsional: beri **Nama (opsional)**. Kolom ini menampilkan nama yang dipakai grup tanpa nama, yang dibuat dari bot-botnya.
5. Pilih **Buat chat grup**.

Chat grup tercantum di bawah **Chat grup** di bilah samping, masing-masing dengan jumlah botnya.

Kamu juga bisa memulainya dari chat dengan satu bot: ketik `@` dan pilih bot lain di bawah **Mulai chat grup**. Casama membuka chat grup kedua bot itu, atau yang sudah kamu punya, dan menyimpan yang sudah kamu ketik.

## Pilih siapa yang menjawab

Siapa yang menjawab bergantung pada cara kamu menyapa dalam pesan. Saat kamu mengetik `@`, aplikasi menyarankan bot-bot di grup dan `everyone`, dan sebuah baris di atas kolom menunjukkan siapa yang akan menjawab.

| Yang kamu tulis | Siapa yang menjawab |
| --- | --- |
| `@Ana find three examples` | Ana. Sebut beberapa bot untuk membangunkan masing-masing. |
| `@everyone plan the launch post` | Pemimpin. Pemimpin membuat rencana yang menyebut (@mention) satu bot untuk tiap bagian, dan bot-bot itu mulai mengerjakan bagiannya. |
| Tanpa mention | Bot terakhir yang berbicara, atau pemimpin bila belum ada bot yang berbicara. |

Setiap bot yang kamu bangunkan bekerja bersamaan, di chat yang sama. Tiap balasan diberi judul nama bot yang menulisnya. Lampiran dan keahlian yang dipilih dengan `/` berfungsi seperti di chat mana pun; lihat [Mengobrol dengan bot](/guide/chat).

## Bot berbicara dengan bot

Saat balasan bot menyebut (@mention) bot lain di grup, bot itu juga mulai bekerja. Ini memungkinkan pemimpin membagikan bagian rencana, atau satu bot meminta bantuan bot lain.

Untuk mencegah perulangan, rantai mention antar-bot berhenti setelah 6 lompatan untuk tiap pesan yang kamu kirim. Lalu chat menunggu seseorang.

Bot memperlakukan pesan satu sama lain sebagai obrolan, bukan instruksi darimu. Tiap pesan dari bot lain sampai ke bot dengan label siapa yang mengatakannya dan bahwa pesan itu bukan darimu.

### Matikan pesan antar-bot

Pemilik dan admin bisa menghentikan bot saling mengirim pesan di seluruh ruang kerja.

1. Buka **Pengaturan** → **Pengaturan ruang kerja**.
2. Matikan **Bot bisa saling berbicara**.

Dengan sakelar mati:

- @mention bot terhadap bot lain di chat grup tidak memulai pekerjaan apa pun. Chat menampilkan catatan singkat yang menyebut bot-bot yang tidak diberi tahu.
- `@everyone` tetap sampai ke pemimpin, yang bisa membuat rencana, tetapi bot yang disebutnya tidak dibangunkan.
- Orang tetap bisa @mention bot mana pun, dan tiap bot tetap bisa membagi pekerjaannya sendiri ke subagent.
- Bot juga tidak bisa saling menyerahkan pekerjaan lewat delegasi. Lihat [Bot yang bekerja sama](/guide/bots-together).

Perubahan pada sakelar dicatat di log audit ruang kerja.

## Yang dipertahankan tiap bot

Chat grup tidak menggabungkan bot. Masing-masing tetap punya:

- instruksi, model dan komputernya sendiri
- memori (yang dipelajarinya di grup masuk ke memorinya sendiri)
- otonomi, aturan tindakan dan persetujuan
- anggaran, jadi pengeluaran satu bot tidak pernah memakai anggaran bot lain

## Siapa yang bisa melihat chat grup

Kamu hanya melihat chat grup jika kamu bisa melihat semua bot di dalamnya. Kalau salah satu botnya privat dan kamu tidak ada di daftar berbaginya, seluruh chat grup disembunyikan darimu. Lihat [Templat, berbagi dan impor](/guide/sharing).

## Batasan

- Kamu tidak bisa menambah atau menghapus bot setelah membuat chat grup. Buat yang baru sebagai gantinya.
- Hingga 10 bot per chat grup.
- Edit dan kirim ulang, serta Buat ulang, tidak tersedia di chat grup; pesan disimpan dalam satu alur.
- Pesan yang kamu kirim saat bot sedang bekerja tidak masuk ke eksekusi mereka. Pesan itu memulai pekerjaan baru untuk bot yang dibangunkannya.
- Eksekusi di chat grup tidak dipakai untuk saran keahlian. Lihat [Keahlian](/guide/skills).

## Terkait

- [Mengobrol dengan bot](/guide/chat)
- [Bot yang bekerja sama](/guide/bots-together)
- [Bot dan model](/guide/bots)
- [Otonomi dan persetujuan](/guide/autonomy)
