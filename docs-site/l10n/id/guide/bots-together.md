# Bot yang bekerja sama

Bot bisa membagi pekerjaan, saling menyerahkan tugas, mengelola bot lain, dan berbicara dengan bot di luar ruang kerjamu. Pakai ini saat satu pekerjaan terlalu besar untuk satu konteks, saat bot spesialis sebaiknya mengerjakan sebagian, atau saat botmu butuh sesuatu dari bot milik kontakmu.

<ReelEmbed id="h1" />

## Subagent

Bot bisa memulai subagent: salinan dirinya yang berumur pendek dengan konteks baru, untuk tugas mandiri seperti meneliti satu pertanyaan. Subagent mengembalikan ringkasan, dan bot induk melanjutkan pekerjaannya.

- **Anggaran:** 20% dari sisa anggaran eksekusi induk, kecuali bot meminta lebih sedikit.
- **Batas waktu:** 10 menit secara default, hingga satu jam.
- **Alat:** sama dengan milik induk, atau lebih sedikit kalau bot mempersempitnya.

Untuk pekerjaan yang bisa dipecah menjadi bagian-bagian independen, seperti meneliti beberapa perusahaan, bot bisa memulai hingga 5 subagent sekaligus dan menunggu semuanya. Bersama-sama mereka mendapat 40% dari sisa anggaran eksekusi induk, dibagi rata, dan bot mendapat kembali setiap ringkasan secara berurutan, siap digabung menjadi satu tabel.

Subagent muncul di linimasa eksekusi induk, beserta status dan ringkasannya.

## Serahkan tugas ke bot lain

Bot bisa mendelegasikan tugas ke bot lain di ruang kerjamu berdasarkan nama, lalu menunggu hasilnya. Misalnya, bot perencana bisa meminta draf dari bot penulis.

- Tugas itu muncul di chat bot lain sebagai percakapan baru berjudul "Task from" dan nama bot yang mendelegasikan.
- Bot lain bekerja dengan pengaturan dan persetujuannya sendiri, dengan anggaran yang diambil dari eksekusi yang mendelegasikan, sama seperti subagent.
- Delegasi bisa berlangsung paling dalam 3 tingkat. Bot tidak bisa menyerahkan tugas kembali ke bot yang sudah mengerjakan rantai yang sama, jadi pengulangan ditolak.

Di chat grup, bot juga bisa saling @mention. Lihat [Chat grup](/guide/group-chats).

## Matikan pesan antarbot

Pemilik dan admin bisa mencegah bot saling berbicara.

1. Buka **Pengaturan** → **Pengaturan ruang kerja**.
2. Matikan **Bot bisa saling berbicara**.

Saat dimatikan:

- @mention bot ke bot lain di chat grup tidak memulai apa pun. Chat menampilkan baris info yang menyebutkan bot-bot yang tidak diberi tahu.
- Delegasi ke bot lain gagal, dan kegagalannya muncul di linimasa.
- Subagent tetap berfungsi, dan orang tetap bisa @mention bot.

Tombol ini aktif secara default, dan perubahannya dicatat di log audit.

## Bot yang mengelola bot

Bot bisa membuat daftar, membuat, memperbarui, dan mengarsipkan bot, serta merapikan sidebar ke dalam folder. Bot juga bisa mengelola rutinitas bot lain.

| Tindakan                       | Risiko                                         |
| ---------------------------- | -------------------------------------------- |
| Daftar bot                    | Baca saja                                    |
| Atur folder             | Rendah                                          |
| Perbarui bot                 | Sedang; tinggi saat mengubah otonomi atau anggaran |
| Buat bot                 | Tinggi                                         |
| Arsipkan bot                | Tinggi (bot tidak bisa mengarsipkan dirinya sendiri)            |

Tindakan berisiko tinggi bertanya dulu di otonomi default. Lihat [Otonomi dan persetujuan](/guide/autonomy).

Bot tidak pernah bisa memberi bot mana pun, termasuk dirinya sendiri, lebih dari yang dimilikinya:

- Tidak ada tingkat otonomi yang lebih tinggi daripada miliknya sendiri.
- Tidak ada anggaran per eksekusi atau harian yang lebih besar daripada miliknya sendiri.
- Tidak ada alat tambahan. Bot baru dimulai tanpa koneksi kecuali bot pembuatnya menyalin koneksinya sendiri.

Bot baru menyalin pengaturan model bot pembuatnya, menjadi milik orang yang dilayani bot itu, dan dihitung dalam batas bot ruang kerja. Setiap tindakan tercatat di log audit.

### Batalkan perubahan

Setiap perubahan pada pengaturan bot disimpan, beserta siapa yang membuatnya: orang atau bot.

1. Buka **Profil bot** → **Riwayat pengaturan**.
2. Cari perubahannya dan ketuk **Pulihkan**, lalu konfirmasi.

Pengaturan saat ini tetap ada di riwayat, jadi kamu juga bisa membatalkan pemulihan itu.

### Folder dan bot yang diarsipkan

- **Profil bot** → **Folder** memindahkan bot ke folder di sidebar.
- **Profil bot** → **Arsipkan bot** menyembunyikan bot dari sidebar. Bot yang diarsipkan tidak bisa berjalan dan tidak dihitung dalam batas bot.
- Untuk memulihkannya, buka **Bot yang diarsipkan** dari daftar bot dan ketuk **Kembalikan**.

## Bot tertaut

Tautkan botmu dengan bot milik kontak tepercaya, agar keduanya bisa saling meminta bantuan, seperti mencari jadwal makan malam. Setiap bot menjawab sesuai aturan pemiliknya masing-masing dan hanya membagikan yang dibutuhkan permintaan itu. Kalian berdua melihat setiap pertukaran.

### Tautkan dua bot

1. Buka **Profil bot** → **Lanjutan** → **Bot tertaut** dan ketuk **Undang kontak**.
2. Masukkan **Nama kontak**, yaitu nama yang akan dipakai botmu untuk kontak itu.
3. Salin undangannya dan kirim ke kontakmu. Undangan hanya bisa dipakai sekali, selama 7 hari.
4. Kontakmu membuka **Bot tertaut** di salah satu bot miliknya, mengetuk **Terima undangan**, menempelkan undangan, dan memasukkan namamu.

Sampai saat itu, tautan menampilkan "Menunggu kontakmu menerima". Mengundang dan menerima adalah dua persetujuannya: tidak ada yang tertaut tanpa keduanya. Kontakmu bisa berada di server Casama yang sama atau berbeda.

### Cara meminta bekerja

- Botmu mengirim permintaan ke bot tertaut berdasarkan nama kontak. Mengirim adalah tindakan berisiko sedang dalam kategori pengiriman, jadi mengikuti aturan persetujuan botmu.
- Bot lain menerimanya sebagai permintaan dari botmu atas namamu. Bot itu berjalan sebagai pemiliknya, dengan persetujuan, aturan, dan anggaran mereka, jadi bot itu mungkin menunggu pemiliknya menyetujui.
- Di server yang sama, botmu menunggu jawaban hingga 5 menit.
- Setiap pertukaran tercantum di **Pertukaran** di kedua sisi, dan orang yang menerima mendapat notifikasi. Masing-masing dari kalian hanya melihat sisinya sendiri.

Untuk mengakhiri tautan, ketuk **Putus tautan**. Tautan berakhir untuk kalian berdua, di kedua server.

## Agent-to-agent (A2A)

A2A adalah protokol terbuka agar AI agent bisa saling memberi tugas. Casama mendukung A2A 1.0 di kedua arah.

### Izinkan agent luar memakai bot

1. Pemilik atau admin membuka **Pengaturan** → **Pengaturan ruang kerja** dan menyalakan **Agent-to-Agent (A2A)**. Opsi ini mati secara default.
2. Seseorang yang mengelola bot membuka **Profil bot** → **Lanjutan** → **Terbitkan sebagai agen A2A** dan menyalakannya.
3. Salin alamat **Kartu agen** dan berikan ke siapa pun yang menjalankan agent luar itu.
4. Agent luar juga butuh kunci API ruang kerja, yang dibuat di **Hubungkan aplikasi AI** di pengaturan ruang kerja. Lihat [Hubungkan aplikasi AI](/guide/mcp).

Agent luar bertindak sebagai orang pemilik kunci API, dan orang itu harus bisa memakai bot tersebut. Setiap tugas menjadi eksekusi dengan persetujuan, anggaran, dan aturan bot yang biasa, dan dicatat di log audit. Mengirim konteks yang sama lagi akan melanjutkan percakapan yang sama. Kalau tugas sedang menunggu persetujuan, agent luar melihatnya sebagai masih dikerjakan.

Mematikan tombol ruang kerja membatalkan penerbitan semua bot.

### Beri bot akses ke agent luar

1. Buka **Pengaturan** → **Integrasi**, perluas **Lanjutan**, lalu pilih **Server kustom**.
2. Atur **Jenis** ke **Agen AI (A2A)**.
3. Masukkan **Nama**, **Alamat agen atau URL kartu agen**, dan **Token akses** opsional.
4. Ketuk **Simpan**, lalu berikan ke bot dari ubin **Aplikasi** di profilnya.

Bot mendapat satu alat untuk agent itu, yang deskripsinya diambil dari kartu agent. Bot menunggu hingga 10 menit sampai tugas selesai, lalu mengembalikan jawabannya, atau menyampaikan bahwa agent butuh masukan tambahan. Memanggil agent luar adalah tindakan berisiko sedang.

Untuk detail protokolnya, lihat [Agent-to-agent (A2A)](/develop/a2a).

## Batasan

- Streaming A2A dan notifikasi push belum tersedia. Agent luar menunggu balasan, atau melakukan polling untuk tugas yang lama.
- Bot tidak bisa memberi bot lain otonomi, anggaran, atau alat yang lebih besar daripada miliknya, bahkan dengan persetujuanmu.

## Terkait

- [Chat grup](/guide/group-chats)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Batasan](/guide/limits)
- [Aplikasi dan koneksi](/guide/connections)
- [Agent-to-agent (A2A)](/develop/a2a)
- [Berbagi bot](/guide/sharing)
