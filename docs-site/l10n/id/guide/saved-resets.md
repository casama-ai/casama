# Isi ulang tersimpan

Isi ulang tersimpan mengisi kembali kredit bawaan ruang kerjamu. Administrator servermu mungkin memberimu satu setelah gangguan layanan atau sebagai tanda niat baik. Isi ulang ini tidak bisa dibeli atau didapat dengan cara lain.

Lihat di bawah meteran kredit di **Penggunaan** atau **Tagihan**. Pesannya menampilkan waktu kedaluwarsa yang tepat dalam waktu setempatmu. Pemilik ruang kerja bisa memilih **Gunakan isi ulang** dan meninjau jumlah pengisian sebelum mengonfirmasi. Anggota ruang kerja lain bisa melihat isi ulang itu tetapi tidak bisa memakainya.

Isi ulang menambah jatah bawaan; memakainya saat hampir penuh hanya memberi sedikit kredit. Isi ulang tidak pernah mengisi melebihi jumlah yang benar-benar diberikan untuk periode itu, seperti jumlah uji coba yang lebih kecil, dan ruang kerja gratis kedua yang tidak mendapat kredit gratis juga tidak mendapat apa pun dari isi ulang. Kredit yang dibeli tidak tersentuh. Jika saldo negatif, sebagian pengisian melunasi utang lebih dulu. Kredit hasil isi ulang kedaluwarsa di akhir periode tagihan berjalan. Isi ulang juga bisa menghapus batas model harian atau mengisi ulang jam komputer bulanan jika administrator menyertakan opsi itu. Batas harian yang dihapus berlaku di mana saja: chat, panggilan suara, Casama Link, dan sapaan. Konfirmasinya tidak bisa dibatalkan oleh pemilik ruang kerja.

Kampanye yang dijeda, anggaran kampanye yang habis, jatah periode ruang kerja, atau belum adanya yang perlu diisi bisa membuat isi ulang sementara tidak tersedia; baris di bawah meteran menyebutkan penyebabnya. Waktu kedaluwarsanya tetap berjalan mundur. Jika ada beberapa isi ulang tersimpan, yang tersedia dan paling cepat kedaluwarsa dipakai lebih dulu.

## Untuk pemilik instance

Buka **Admin → Resets**. Aktifkan isi ulang tersimpan, atur jatah periode dan batas isi ulang yang bisa disimpan, lalu buat kampanye. Pilih audiens, waktu mulai dan kedaluwarsa, persentase pengisian, batas per pemakaian (opsional), total anggaran (opsional), dan notifikasi kedatangan/pengingat. Pratinjau jumlah penerima dan eksposur kredit maksimum sebelum menyimpan. Kampanye baru berupa draf; pilih **Schedule** untuk meluncurkannya.

Filter audiens saling beririsan. Daftar paket atau ruang kerja yang kosong membuat filter itu tidak dibatasi. Daftar ruang kerja ditetapkan saat kampanye dimulai. Ruang kerja yang sudah memegang jumlah maksimum dilewati. Tidak ada isi ulang yang ditambahkan ke ruang kerja yang berlangganan setelah peluncuran.

Kampanye draf dan terjadwal bisa diedit sepenuhnya. Setelah diluncurkan, pengaturan audiens dan pengisian menjadi tetap. Jeda menghentikan penukaran sementara waktu kedaluwarsa tetap berjalan. Batalkan menghentikan setiap isi ulang yang belum dipakai. Hanya draf yang bisa dihapus. Untuk mengubah audiens yang sudah diluncurkan, batalkan lalu buat kampanye lain.

Selama isi ulang tersimpan dimatikan, tidak ada yang dibagikan: kampanye terjadwal menunggu dan diluncurkan begitu fitur ini diaktifkan (jika belum kedaluwarsa), dan isi ulang satuan ditolak.

Gunakan kolom ID ruang kerja untuk memberi isi ulang satuan, memuat riwayat, menarik kembali isi ulang yang belum dipakai, atau membatalkan pengisian yang belum terpakai dari isi ulang yang sudah dipakai. **Copy CSV** menyalin seluruh riwayat audit yang difilter. Riwayatnya tetap ada setelah draf atau ruang kerja dihapus.

Developer memakai `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` dengan `CASAMA_API_URL` dan `CASAMA_ACCESS_TOKEN_FILE` yang mengarah ke file token pemilik instance. Ini memakai otorisasi dan jejak audit yang sama dengan aplikasi. Jangan taruh token di argumen perintah. Endpoint `/v1/admin/limit-resets/events.csv` mengalirkan seluruh log yang difilter. Endpoint peristiwa JSON menerima filter `campaign_id`, `org_id`, dan `limit` untuk mengekspor riwayat yang lebih terfokus.

[Bot admin](./workspaces.md#the-admin-bot) milik pemilik instance juga bisa melakukan semua ini dari chat. Bot itu membaca tanpa bertanya; setiap perubahan menunggu persetujuan pemilik, dan kampanye yang diusulkannya selalu punya total anggaran.

Isi ulang tersimpan disembunyikan di server yang tagihannya dinonaktifkan.
