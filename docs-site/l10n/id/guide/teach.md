# Ajari dengan menunjukkan

Daripada menulis instruksi, kamu bisa menunjukkan ke bot cara mengerjakan tugas. Kerjakan sendiri sekali di komputer desktop bot sementara Casama merekam setiap langkah, dan bot mengubah rekaman itu menjadi [keahlian](/guide/skills) yang bisa dipakai ulang. Kamu juga bisa menyimpan langkah-langkahnya sebagai putar ulang yang berjalan tanpa model, yang lebih cepat dan lebih murah untuk tugas yang tidak berubah.

## Sebelum mulai

- Bot memerlukan [komputer](/guide/computers) desktop. Di komputer tanpa desktop, gunakan **Beralih ke Desktop** terlebih dahulu.
- Pengajaran berlangsung di tampilan langsung, dan hanya selama kamu memegang kendali.

## Ajari tugas

1. Buka komputer bot lalu ketuk **Buka tampilan langsung**.
2. Ketuk **Ambil kendali**.
3. Buka **Lainnya** (**⋯**) lalu ketuk **Ajari tugas**. Di komputer tim, pilih **Bot mana yang harus mempelajari ini?**
4. Banner merah **Merekam** muncul. Kerjakan tugasnya seperti biasa. Banner menampilkan langkah terakhir yang disimpannya.
5. Jika kamu mengetik sesuatu yang sensitif yang bukan di kolom kata sandi, ketuk **Tandai sebagai rahasia** tepat setelah mengetiknya, beri **Nama** seperti `EMPLOYEE_ID`, lalu ketuk **Simpan**.
6. Ketuk **Hentikan** setelah selesai.

Bot lalu menulis draf keahlian dari rekamanmu di chat baru bernama "Teach: draft a skill", dan aplikasi membuka layar **Keahlian baru** selama bot bekerja ("Menulis keahlian dari rekamanmu…").

## Tinjau dan simpan keahlian

Layar **Keahlian baru** menampilkan draf bot:

- **Nama (huruf kecil, tanda hubung)** dan **Deskripsi satu baris**,
- **Instruksi**, termasuk bagian Inputs dan bagian Success checks,
- **Yang kamu contohkan**: langkah-langkah yang direkam, dengan secret yang hanya ditampilkan namanya.

Periksa langkah, input, dan pemeriksaan keberhasilan, lalu pilih:

| Tombol | Fungsinya |
| --- | --- |
| **Simpan** | Menambahkan keahlian ke bot. |
| **Simpan dan coba** | Menambahkan keahlian dan membuka chat yang meminta bot memakainya sekarang. |
| **Simpan juga sebagai putar ulang** | Menyimpan rekaman juga sebagai putar ulang (lihat di bawah). |
| **Buang** | Menghapus rekaman: setiap langkah, snapshot, dan tangkapan layar yang direkamnya. |

Jika bot tidak bisa menulis draf, layar akan menyebutkannya. Kamu tetap bisa menulis keahlian sendiri dari langkah-langkah yang direkam, atau membuangnya.

## Yang direkam

| Yang kamu lakukan | Direkam sebagai |
| --- | --- |
| Klik | Satu langkah, di posisi itu. |
| Ketik | Satu langkah, sampai kamu mengklik, menekan tombol khusus, atau berhenti selama 1,5 detik. |
| Gulir | Dikelompokkan menjadi satu langkah, sama seperti mengetik. |
| Tombol khusus dan pintasan | Langkahnya sendiri, seperti `Tab` atau `Ctrl+c`. |

Setelah setiap langkah, Casama merekam tampilan layar: snapshot aksesibilitas desktop (atau browser bot), alamat browser, dan tangkapan layar. Apa pun yang tidak bisa direkam akan dilewati.

## Privasi dan secret

Tampilan langsung biasanya menjaga semua yang kamu lakukan tetap jauh dari bot. Pengajaran adalah satu-satunya pengecualian, dan Casama membuatnya jelas:

- Perekaman hanya berjalan selama kamu memegang kendali, dan setiap langkah memeriksanya lagi. Jika kamu kehilangan kendali, perekaman berhenti.
- Banner merah **Merekam** dengan **Hentikan** tetap tampil di layar sepanjang waktu.
- Teks yang diketik di kolom kata sandi tidak pernah disimpan. Langkahnya menjadi placeholder bernama seperti `{{secret:PASSWORD}}`, dan bot menanyakan nilainya saat memakai keahlian.
- **Tandai sebagai rahasia** menghapus teks yang terakhir kamu ketik dari rekaman dan mengubahnya menjadi input secret bernama. Kamu hanya bisa menandai secret sebelum **Hentikan**, karena **Hentikan** mengirim rekaman ke model.
- Hanya kamu yang bisa melihat rekamanmu. Memulai perekaman dicatat di log audit ruang kerja.
- Satu rekaman dalam satu waktu per komputer.

Bot menerima rekaman sebagai teks: langkah-langkah dikelompokkan berdasarkan alamat halaman, masing-masing dengan awal snapshot layar setelahnya. Tangkapan layar disimpan untukmu tetapi tidak dikirim ke model.

## Putar ulang

Putar ulang adalah serangkaian langkah browser atau desktop yang direkam dan dijalankan bot apa adanya, tanpa memanggil model. Ini lebih cepat dan lebih murah daripada membiarkan bot memikirkan tugasnya setiap kali. Jika sebuah langkah tidak berfungsi lagi, bot mengambil alih dari langkah itu dan bisa memperbarui putar ulangnya.

Setiap langkah bisa membawa:

- **Parameter** untuk nilai yang berubah antar-eksekusi, dengan nilai bawaan.
- **Secret** sebagai placeholder `{{secret:NAME}}`, masing-masing terbatas pada situs pemiliknya.
- **Target** yang ditemukan berdasarkan peran dan label elemen, bukan posisi, jadi langkahnya tetap berfungsi saat halaman dimuat ulang.
- **Pemeriksaan**, seperti "alamatnya berisi..." atau "layar menampilkan...".

### Simpan putar ulang

- **Dari rekaman pengajaran:** ketuk **Simpan juga sebagai putar ulang** di layar **Keahlian baru**. Klik menjadi klik di posisi yang direkam, teks yang diketik menjadi parameter dengan isian yang kamu ketik sebagai nilai bawaannya (rahasia tetap berupa placeholder), dan setiap alamat halaman menjadi pemeriksaan.
- **Dari chat:** setelah bot mengerjakan tugas browser atau desktop, minta bot menyimpan langkah-langkah yang diambilnya sebagai putar ulang. Bot menyimpan langkah-langkahnya dengan target, pemeriksaan, dan parameter, dan menolak menyimpan teks biasa yang diketik di kolom kata sandi.

### Jalankan putar ulang

1. Buka **Profil bot → Lanjutan → Putar ulang**.
2. Ketuk **Jalankan** pada putar ulang.
3. Periksa nilai yang diisinya, lalu jalankan. Chat eksekusinya terbuka.

Bot juga bisa menjalankan putar ulang sendiri selama chat. Setiap putar ulang menampilkan berapa langkahnya, berapa kali sudah dijalankan, dan berapa eksekusi yang butuh bantuan.

### Saat sebuah langkah gagal

Elemen yang hilang, pemeriksaan yang gagal, atau galat alat menghentikan putar ulang di langkah itu. Bot mendapat informasi di mana dan mengapa berhenti, plus apa yang sudah selesai, lalu melanjutkan dari sana dengan model. Setelah itu bot bisa menawarkan untuk memperbarui putar ulangnya. Eksekusi putar ulang tetap melewati aturan persetujuanmu seperti biasa.

Untuk menghapus putar ulang, gunakan **Hapus** di **Profil bot → Lanjutan → Putar ulang**.

## Batasan

- Pengajaran memerlukan komputer desktop dan tampilan langsung.
- Klik yang direkam dari rekaman pengajaran berupa posisi layar, bukan elemen, jadi biasanya itulah yang pertama butuh bantuan bot saat layar berubah. Putar ulang yang disimpan bot dari chat memakai elemen.
- Tangkapan layar dari rekaman belum dikirim ke model.
- Item pengelola kata sandi di putar ulang belum didukung.

## Terkait

- [Keahlian](/guide/skills)
- [Komputer](/guide/computers)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Rutinitas](/guide/routines)
