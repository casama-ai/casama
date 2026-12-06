# Bot dan model

Bot adalah rekan tim AI dengan instruksi, model, memori, keahlian, rutinitas, dan komputernya sendiri. Buat satu bot untuk setiap jenis pekerjaan yang kamu serahkan, seperti pengelola kotak masuk, peneliti, atau programmer, dan berikan masing-masing model dan batas yang sesuai dengan pekerjaannya.

<ReelStrip :ids="['g6', 'g6b']" />

## Yang dimiliki bot

| Bagian | Apa itu |
| --- | --- |
| Nama dan gambar | Gambar miliknya sendiri, maskot awan, atau inisial, yang ditampilkan di sidebar, di setiap balasan, saat panggilan, di widget, dan di jam tangan. |
| Instruksi | Instruksi tetap (system prompt-nya): perannya, cara kerjanya, gayanya, dan batasannya. |
| Model | Kunci model dari ruang kerjamu plus ID model. Bot juga bisa punya model cadangan dan model yang lebih murah untuk langkah internal. Di Casama Cloud, Casama memilih modelnya dan kamu tidak perlu kunci. |
| Otonomi | Seberapa sering bot bertanya sebelum bertindak. Lihat [Otonomi dan persetujuan](/guide/autonomy). |
| Anggaran | Batas biaya per eksekusi dan per hari. Lihat [Anggaran dan batas eksekusi](#budgets-and-run-limits). |
| Komputer | Tempat bot menjalankan perintah, menjelajah web, dan menyimpan file. Lihat [Komputer](/guide/computers). |
| Memori, keahlian, rutinitas | Apa yang diingatnya, instruksi yang bisa dimuatnya, dan pekerjaan yang dilakukannya sendiri nanti. |

## Buat bot

Di Casama Cloud, bot berjalan dengan model milik Casama sendiri, jadi tidak ada yang perlu disiapkan dulu. Di server host mandiri, kamu butuh kunci model; kalau ruang kerjamu belum punya, lembar **Bot baru** langsung menampilkan formulir tambah kunci.

1. Di sidebar, pilih **Tambah** (tombol **+**), lalu **Bot baru**.
2. Di bagian **Persona**, ketuk salah satu pilihan cepat, atau **Jelajahi semua** untuk melihat semua persona (lihat [Persona dan bot awal](#personas-and-starter-bots)). Biarkan di **Kosong** untuk mulai dari nol. Kartu di bawah pilihan menampilkan persona dan menyimpan **Instruksi**-nya; edit sesukamu.
3. Di bagian **Nama dan ikon**, masukkan **Nama bot** dan pilih **Gambar** (milikmu sendiri), maskot awan, atau **Inisial**. Kalau namanya dibiarkan kosong, bot diberi nama Chief.
4. Khusus host mandiri: kunci model dan model yang dipilihkan Casama untukmu ada di **Lanjutan**. Ubah di sana kalau mau.
5. Pilih **Buat**. Chat bot terbuka, siap untuk pesan pertamamu.

Bot baru dimulai dengan otonomi **Tanya untuk tindakan berisiko** (kecuali persona menetapkan tingkat lain), terlihat oleh semua orang di ruang kerja, dan mendapat anggaran $1 per eksekusi dan $10 per hari.

Dari CLI, `casama bot create` menerima pilihan yang sama ditambah beberapa yang tidak ditampilkan aplikasi:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Hilangkan `--model` untuk memakai model default server bagi penyedia kunci itu. Lihat [CLI](/develop/cli) untuk semua flag.

## Tambah kunci model

Di server host mandiri, bot berpikir dengan kunci penyedia model milikmu sendiri. Kunci menjadi milik satu ruang kerja, disimpan terenkripsi, dan tidak pernah ditampilkan lagi setelah kamu menyimpannya.

Di Casama Cloud, layar ini bernama **Model** (atau **Kunci layanan** saat penyedia model sendiri dimatikan). Di **Yang menjalankan botmu**, admin ruang kerja bisa tetap memakai **Casama** (termasuk dalam paketmu, memakai [kredit](/guide/usage#credits) ruang kerja) atau mengganti default ruang kerja ke **Penyediamu sendiri** agar bot berjalan dengan kunci API-mu sendiri tanpa memakai kredit. Setiap bot bisa mengikuti default ruang kerja, tetap di Casama, atau memakai kunci tertentu.

1. Buka **Pengaturan** → **Kunci model** (**Model** di Casama Cloud).
2. Di **Tambah kunci**, pilih **Penyedia**, beri kunci itu **Label**, dan tempelkan **Kunci API**. Untuk servermu sendiri, masukkan juga **URL dasar**-nya, misalnya `http://localhost:11434/v1`.
3. Pilih **Tambah kunci**.
4. Untuk memeriksanya, buka menu **Lainnya** pada kunci dan pilih **Uji kunci**. Casama melakukan panggilan satu token dan menampilkan **Kunci berfungsi** beserta model dan waktu yang dibutuhkan.

Setiap kunci menampilkan **Bekerja**, **Gagal**, atau **Belum diuji**. **Hapus** menghapus kunci; bot yang memakainya berhenti bekerja sampai kamu memberinya kunci lain.

Penyedia ini bisa menjalankan bot:

| Penyedia | Catatan |
| --- | --- |
| OpenRouter | Direkomendasikan. Satu kunci menjangkau model dari banyak penyedia. |
| OpenAI | Kunci OpenAI pertamanya juga memberi ruang kerja embedding untuk pencarian memori dan pengetahuan. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Server yang kompatibel dengan OpenAI | Ollama, LM Studio, vLLM, atau server apa pun dengan API bergaya OpenAI. Butuh **URL dasar**. Panggilannya dicatat di Penggunaan dengan biaya $0. Lihat [Model lokal](#local-models). |
| ChatGPT | Paket ChatGPT-mu, dihubungkan dengan masuk alih-alih memakai kunci. Lihat di bawah. |

Layar yang sama juga menerima kunci yang memberi bot kemampuan lain tapi tidak bisa menjalankan bot: Brave Search, Tavily, Parallel, dan Serper (pencarian web; kuncimu sendiri dicoba dulu, lalu pencarian server), Treg (data berbayar), serta Google Maps dan Mapbox (waktu tempuh). Gambar berjalan dengan kunci OpenRouter, begitu juga video, bacakan, dan dikte. Kunci Google AI hanya untuk panggilan langsung.

Dari CLI: `casama credential add --provider openrouter --label Default`.

## Model lokal

Model di komputer atau jaringanmu sendiri (Ollama, LM Studio, vLLM) menjalankan botmu secara gratis, di server host mandiri. Tambahkan sebagai **Server yang kompatibel dengan OpenAI** dengan URL dasarnya, misalnya `http://127.0.0.1:11434/v1` untuk Ollama di komputer yang sama.

- **Gambar:** model terbuka yang bisa membaca gambar dikenali dari namanya (Gemma 3 dan 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral, dan lainnya), jadi gambar yang kamu kirim sampai ke model itu. Tandai model lain di kuncinya: `casama credential set <id> --vision-model my-model`.
- **Pencarian memori:** unduh model embedding dan sebutkan namanya di kunci, maka pencarian memori dan pengetahuan mencocokkan berdasarkan makna di komputermu sendiri: `ollama pull embeddinggemma`, lalu `casama credential set <id> --embedding-model embeddinggemma`. Tanpa itu, pencarian mencocokkan kata.
- **Yang tetap butuh internet atau kunci lain:** halaman web dan pencarian, aplikasi cloud, aplikasi chat, push ke ponselmu, membuat gambar dan video, bacakan dan dikte (kunci OpenRouter), serta panggilan langsung (kunci Google AI).
- **Kecepatan:** setiap balasan mengirim instruksi dan alat bot, beberapa ribu token. Di laptop, model 12B butuh satu menit atau lebih per balasan.

## Hubungkan paket ChatGPT

Dengan paket ChatGPT yang memenuhi syarat, kamu bisa menjalankan botmu dengan paket itu alih-alih kunci API. Panggilan modelnya dihitung ke batas paketmu, dan hanya kamu yang bisa memakainya.

1. Buka aplikasi desktop (macOS, Windows, atau Linux).
2. Buka **Pengaturan** → **Kunci model** dan pilih **Lanjutkan dengan ChatGPT**.
3. Masuk ke ChatGPT di browsermu dan izinkan penggunaan paket. Kuncinya muncul sebagai **Paket ChatGPT**.

Dari CLI, jalankan `casama credential chatgpt` sebagai gantinya. Ponsel dan aplikasi web tidak bisa memulai proses masuk, karena OpenAI hanya kembali ke alamat di komputer yang sama; keduanya akan mengarahkanmu ke aplikasi desktop atau CLI.

Cara kerja paket ChatGPT di Casama:

- **Hanya kamu yang bisa memakainya.** Eksekusi memakai paketmu hanya saat bertindak untukmu: pesan yang kamu kirim, rutinitas yang kamu buat, atau pekerjaan yang dimulai dari salah satunya. Dalam eksekusi milik orang lain, bot beralih ke model berikutnya, atau eksekusi gagal dengan pesan bahwa paket itu bukan milik mereka.
- **Batas paket.** Saat kamu mencapai batas paketmu, eksekusi berhenti. Untuk melanjutkan dengan model berikutnya dari bot (yang mungkin berbayar), nyalakan **Pakai model berikutnya dari bot saat batas paket saya tercapai** di menu kunci. Chat menampilkan "Beralih ke model berikutnya" saat itu terjadi.
- **Biaya.** Penggunaan paket dicatat di Penggunaan dengan biaya $0.
- **Status.** Kunci menampilkan **Terhubung**, **Penggunaan paket nonaktif** (kamu sudah masuk tapi tidak mengizinkan penggunaan paket), atau **Masuk lagi** (proses masuk berhenti berfungsi; pakai **Hubungkan ulang** dari aplikasi desktop).
- **Kelola penggunaan** membuka pengaturan ChatGPT-mu. **Hapus** juga mencabut proses masuknya.
- Paket ini tidak menyediakan embedding. Tanpa kunci API OpenAI (atau kunci yang kompatibel dengan OpenAI dengan model embedding yang diatur lewat API), pencarian memori dan pengetahuan hanya memakai pencocokan teks penuh, kecuali server punya kunci OpenRouter bersama.

Server host mandiri menawarkan masuk dengan ChatGPT secara default; server dengan penagihan aktif tidak menawarkannya. Admin server mengendalikannya dengan `CHATGPT_SIGN_IN` (lihat [Konfigurasi](/self-hosting/configuration)).

## Pilih model

Di server host mandiri, kolom **Model** membuka **Pilih model**, daftar model yang bisa dicari dan bisa dipakai oleh kunci yang dipilih. Casama Cloud tidak menampilkan kolom model.

- Model **Direkomendasikan** muncul lebih dulu, lalu **Semua model**.
- Daftarnya diambil langsung dari penyedia: katalog OpenRouter; daftar model OpenAI, xAI, Anthropic, dan Google; atau `<base URL>/models` di server yang kompatibel dengan OpenAI. Model embedding, gambar, audio, dan batch tidak disertakan. Daftar disimpan di cache selama 10 menit.
- Kalau penyedia tidak bisa dijangkau, kamu melihat "Menampilkan model yang disarankan" beserta alasannya.
- Kamu selalu bisa mengetik ID model apa pun dan memilih **Pakai "…"**.

Untuk mengubah model bot nanti, buka profilnya dan ubah **Kunci model** atau **Model**, lalu pilih **Simpan perubahan**.

### Model default

Di mana pun Casama menyarankan model, Casama memakai:

| Kunci | Model default | ID model |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Penyedia lain tidak punya default, jadi kamu yang memilih model. Casama tidak pernah mengganti model yang kamu pilih. Admin server bisa mengubah saran dengan `DEFAULT_MODEL_OPENROUTER` dan `DEFAULT_MODEL_OPENAI`.

Default bawaan ini berjalan dengan upaya penalaran **sedang** kecuali bot menetapkan yang lain. Melalui API, setiap pilihan model menerima `reasoning_effort` opsional: `none`, `low`, `medium`, `high`, `xhigh`, atau `max`.

### Model cadangan dan model murah

Setiap bot punya model utama, hingga lima model cadangan secara berurutan, dan model murah opsional.

- **Model cadangan** mengambil alih saat panggilan model gagal dengan error yang layak dicoba ulang (batas laju, error penyedia, atau tidak ada jawaban dalam 60 detik) sebelum balasan apa pun dimulai.
- **Model murah** menangani langkah internal: ekstraksi memori, ringkasan percakapan, dan judul. Tanpa model murah, Casama memakai model kecil dari penyedia yang sama, dengan model utama sebagai cadangannya: DeepSeek V4.1 Flash 1017 di OpenRouter, GPT-6 Luna di OpenAI, Claude Haiku 5.5 di Anthropic, dan Gemini 3.5 Flash-Lite di Google. Penyedia lain memakai model utama.

Atur model cadangan dan model murah dengan `casama bot create` atau API (`model_policy`).

## Persona dan bot awal

Persona mengisi nama, maskot, dan instruksi bot dengan satu ketukan. Kamu bisa mengedit semuanya sebelum dan sesudah membuat bot. Beberapa persona juga membawa keahlian atau rutinitas.

1. Di lembar **Bot baru**, ketuk pilihan cepat di bagian **Persona**, atau **Jelajahi semua**.
2. Di **Pilih persona**, cari atau jelajahi berdasarkan grup, lalu pilih **Pratinjau** untuk membaca **Instruksi** persona dan apa yang bisa kamu **Coba tanyakan**.
3. Pilih **Pakai …**.

Untuk mengganti instruksi bot yang sudah ada, buka profilnya dan pilih **Muat persona**. Hanya instruksinya yang berubah; keahlian dan rutinitas tetap seperti semula.

| Grup | Persona |
| --- | --- |
| Kerja | Personal assistant (Casama), Assistant, Briefing (rutinitas ringkasan pagi), Support, Sales, Product, Ops (rutinitas pemeriksaan kesehatan setiap jam), Inbox triage (rutinitas kotak masuk pagi hari kerja), Outbound prospector, Recruiting screener, Coordinator |
| Riset | Researcher (keahlian research-report), Analyst, Tutor |
| Bangun | Coder (keahlian code-change), QA, Designer, Bug triage |
| Kreasi | Writer, Marketer, Social (rutinitas rencana konten mingguan), Translator |
| Kehidupan | Travel, Budget, Coach, Chef, dan Expense matcher |

**Personal assistant** muncul paling atas di mana-mana: persona ini adalah Casama itu sendiri, asisten serba bisa untuk email dan kalender, riset, urusan sehari-hari, rencana, dan hal-hal untuk dibuat, dan bot yang dibuatnya bernama Casama. Setiap persona lain mengisi nama orangnya sendiri, seperti Anna untuk Assistant atau Rome untuk Travel, dan tidak ada dua persona Casama yang memakai nama yang sama.

Coordinator merencanakan pekerjaan yang lebih besar, memecahnya menjadi tiket, dan menyerahkannya ke bot lain. Lihat [Bot yang bekerja sama](/guide/bots-together).

Persona lainnya berasal dari [galeri terbuka](https://gallery.casama.ai/#bot), seperti Study buddy dan Home organizer, dan menampilkan **Oleh** siapa pun pembuatnya. Persona baru muncul tanpa pembaruan aplikasi. Siapa pun bisa mengusulkan persona lewat pull request ke [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); persona galeri bertanya sebelum bertindak, setidaknya sebelum tindakan berisiko.

## Bot pertamamu

Saat kamu masuk untuk pertama kalinya dan belum tergabung di ruang kerja mana pun, Casama lebih dulu bertanya **Bot harus memanggilmu apa?** Lalu Casama membuat ruang kerja yang dinamai sesuai namamu ("&lt;your name&gt;'s space") dan bot privat bernama Casama, lalu membuka chat-nya. Bot itu dimulai dengan instruksi persona **Personal assistant**, yang bisa kamu edit seperti bot lainnya. Orang yang bergabung lewat undangan melewati langkah ini. Untuk membuat atau bergabung ke ruang kerja dan menambahkan kunci langkah demi langkah, pilih **Siapkan secara manual** selagi ruang kerja sedang dibuat.

Chat terbuka kosong, sama seperti chat bot baru: "Sapa Casama.", ubin untuk **Hubungkan aplikasimu**, dan beberapa permintaan awal yang bisa kamu ketuk. Chat ini adalah percakapan [Umum](/guide/chat) milik botmu, tempat ringkasan dan sarannya juga masuk.

- Di Casama Cloud, bot sudah punya model. Di server host mandiri, bot memakai kunci pertama yang punya model default. Kalau belum ada kunci, tambahkan dulu di **Pengaturan** → **Kunci model**; kalau tidak, pesan pertamamu gagal dengan tombol **Tambah kunci model**.
- Bot pertama dimulai dengan [sapaan](/guide/routines#check-ins) aktif, jadi bot bisa menghubungimu saat ada hal yang perlu kamu tangani.
- Jalankan [wawancara penyiapan](#the-setup-interview) kapan saja agar bot mengusulkan instruksi, rutinitas, dan koneksinya sendiri.

## Wawancara penyiapan

Wawancara penyiapan adalah beberapa pertanyaan singkat, setelah itu bot mengusulkan instruksi, rutinitas, dan akun yang perlu dihubungkan untuk dirinya sendiri. Bot baru langsung terbuka di chat kosong, jadi kamu bisa langsung mengetik; jalankan wawancara kapan saja kamu mau.

1. Buka profil bot dan pilih **Jalankan penyiapan lagi** (di bagian **Lanjutan**).
2. Jawab tiga sampai enam pertanyaan di kartu interaktif: pekerjaannya, gaya tulisan yang kamu suka, alat dan akun yang harus dipakainya, serta jadwal apa pun.
3. Tinjau usulannya di kartu persetujuan: instruksi baru, hingga lima memori, hingga lima rutinitas (dijadwalkan di zona waktumu), dan koneksi yang perlu ditambahkan.
4. Setujui. Bot tidak bisa masuk ke akun untukmu, jadi bot memberi tahu akun mana yang perlu dihubungkan.

Kamu bisa menjalankannya sesering yang kamu mau. Bot yang dibuat oleh bot lain juga dimulai dengan penyiapan yang tertunda.

::: tip
Usulan ini berisiko tinggi, jadi menunggumu di **Tanya sebelum bertindak** dan **Tanya untuk tindakan berisiko**. Bot yang diatur ke **Bertindak sendiri** menerapkannya tanpa bertanya.
:::

## Profil bot

Buka chat bot dan ketuk namanya, atau pilih **Lainnya** (tombol **…**), lalu **Profil bot**. Ubah nama, ikon, instruksi, model (khusus host mandiri), atau otonomi, lalu pilih **Simpan perubahan**.

### Beri botmu gambar

Bot bisa memakai gambar apa pun: foto, logo timmu, karakter yang kamu gambar, atau gambar yang dibuatkan Casama.

1. Di profil bot, ketuk gambar besarnya di bagian atas (ada badge kamera), atau ketuk **Gambar**, pilihan pertama di bagian **Ikon**.
2. Pilih **Ambil foto** (ponsel), **Pilih foto**, **Tempel gambar** (saat ada gambar di papan klip), atau **Buat dengan AI**.
3. Geser dan ubah ukuran gambar di bawah bingkai. Seret untuk menggesernya; cubit, gulir, atau pakai penggeser untuk memperbesar; ketuk dua kali untuk memperbesar satu titik. **Putar** dan **Balikkan** ada di toolbar, dan **Reset** mengembalikannya. Pratinjau kecil menunjukkan tampilannya di sidebar, dalam mode terang dan gelap, selagi kamu menggesernya.
4. Pilih **Selesai**. Gambar baru langsung muncul; **Urungkan** di pesan mengembalikan gambar lama.

Cara lain:

- **Seret gambar** dari desktopmu ke gambar bot (Mac, Windows, Linux, aplikasi web, dan iPad).
- **Tempel**: ketuk gambar bot, lalu tekan Cmd+V (Ctrl+V di Windows dan Linux).
- **Dari chat atau Pustaka**: buka gambar dan pilih **Gunakan sebagai gambar Ada** (atau **Gunakan sebagai gambar bot** untuk memilih botnya).
- **Minta bot**: "pakai gambar ini sebagai gambarmu" dengan gambar di chat, atau "gambar dirimu yang baru". Bot hanya bisa melakukan ini untuk orang yang mengelolanya, dan "urungkan" mengembalikannya.

Lembar itu juga menampilkan gambar **Terbaru** bot (satu ketukan untuk beralih kembali), **Potong ulang** (membuka gambar seperti sebelum dipotong, dengan bingkai di posisi terakhirmu), dan **Hapus gambar**, yang kembali ke maskot sebelumnya, atau inisialnya.

Gambar dengan bagian transparan, seperti logo, bisa ditampilkan lebih kecil di dalam bingkai. Di bagian **Latar belakang**, pilih **Tidak ada** (tanpa ubin, seperti maskot), warna bot itu sendiri, **Putih**, atau **Hitam**.

**Buat dengan AI** menawarkan gaya seperti **Casama Cloud** (maskot awan baru), **3D lembut**, **Cat air**, **Ikon datar**, **Seni piksel**, **Seni garis**, dan **Foto**. Jelaskan apa yang ditampilkan, atau biarkan kosong dan Casama akan menentukannya dari nama dan instruksi bot. Setiap ketukan menggambar dua; masing-masing memakai kredit gambar yang sama seperti gambar lain buatan Casama, setelah pemeriksaan keamanan yang sama.

Warna bot (di chat, saat panggilan, di widget) berasal dari gambarnya. Gambar bot tetap berada di ruang kerjanya: templat, bundel, atau kartu A2A dari bot itu memakai maskot sebelumnya. Hingga 20 gambar baru per hari per bot.

Ubin di bagian atas membuka **Komputer**, **Memori**, **Rutinitas**, **Aplikasi** (integrasi ruang kerja mana yang boleh dipakainya), dan **Pustaka** (semua yang dibuatnya; lihat [Pustaka](/guide/library)) milik bot. Di bawahnya:

| Baris | Fungsinya |
| --- | --- |
| **Folder** | Mengelompokkan bot di sidebar. |
| **Berbagi** | Siapa yang bisa chat, mengedit, atau mengelolanya. Lihat [Templat, berbagi, dan impor](/guide/sharing). |
| **Komputer** | Komputer mana yang dipakai bot. **Otomatis** berarti komputer pribadinya kalau ada, atau komputer tim kalau tidak ada. |
| **Suara** | Suara bacakan dan alat yang dimilikinya saat panggilan. Lihat [Suara dan panggilan](/guide/voice). |
| **Pengetahuan** | Dokumen yang bisa dicari dan dikutipnya. Lihat [Memori dan pengetahuan](/guide/memory). |
| **Sapaan**, **Notifikasi dari bot ini** | Ringkasan pagi dan sarannya, serta jam tenangnya. |

Di bagian **Lanjutan**:

| Baris | Fungsinya |
| --- | --- |
| **Aturan tindakan**, **Pemantau** | Apa yang boleh dilakukannya tanpa bertanya, dan apa yang dipantaunya. |
| **Plugin** | Keahlian dan alat dari paket plugin. Lihat [Plugin](/develop/plugins). |
| **Aplikasi chat**, **Bot tertaut**, **Terbitkan sebagai agen A2A** | Aplikasi chat luar, bot milik kontak tepercaya, dan agent luar. |
| **Bagikan sebagai templat** | File atau tautan berisi instruksi, keahlian, dan rutinitasnya. |
| **Aktivitas** | Setiap eksekusi, langkah demi langkah. |
| **Putar ulang** | Langkah terekam yang dijalankannya tanpa berpikir. Lihat [Ajari dengan menunjukkan](/guide/teach#replays). |
| **Riwayat pengaturan** | Setiap perubahan pada pengaturannya dan siapa yang membuatnya, dengan **Pulihkan pengaturan ini**. |
| **Jalankan penyiapan lagi** | Memulai wawancara penyiapan baru. |

Di bagian bawah:

| Baris | Fungsinya |
| --- | --- |
| **Hapus semua chat** | Menghapus setiap chat dengan bot yang boleh kamu hapus. Chat grup dan chat yang sedang dikerjakannya tetap ada, begitu juga memori, catatan penggunaan, dan hasil buatannya. Lihat [Hapus chat](/guide/chat#delete-a-chat). |
| **Arsipkan bot** | Menghapusnya dari sidebar dan menghentikannya berjalan. Chat dan riwayatnya tetap disimpan; kembalikan dari **Tambah** → **Bot yang diarsipkan**. |

## Anggaran dan batas eksekusi

Setiap eksekusi diperiksa terhadap batasnya saat dimulai dan lagi sebelum setiap langkah model. Eksekusi yang mencapai batas akan berhenti, gagal dengan pesan yang jelas, dan menyimpan semua yang sudah dikerjakannya.

| Batas | Default | Kode error |
| --- | --- | --- |
| Biaya satu eksekusi | $1 | `budget_exceeded` |
| Biaya bot per hari (UTC) | $10 | `daily_budget_exceeded` |
| Kuota biaya bulanan ruang kerja | Tidak ada | `quota_exceeded` |
| Langkah model dalam satu eksekusi | Tergantung paket (Gratis 40, Plus 60, Pro 100, Max 150; 100 untuk host mandiri) | `max_steps_exceeded` |
| Waktu untuk satu eksekusi | 30 menit | `wall_time_exceeded` |
| Model belum diatur | | `no_model_configured` |

Di paket yang di-hosting, eksekusi juga bisa berhenti dengan `out_of_credits` atau `computer_hours_exceeded`. Lihat [Penggunaan, anggaran, dan paket](/guide/usage) untuk kuota dan pengeluaran.

Saat eksekusi chat kehabisan langkah atau waktu, bot tidak diam begitu saja: bot membalas sekali lagi, tanpa alat, dengan apa yang sudah diselesaikannya, apa yang menghalanginya, dan apa yang disarankannya.

Waktu menunggumu (persetujuan, rahasia, atau pengambilalihan) tidak dihitung dalam 30 menit itu. Karena pemeriksaan berjalan di antara langkah, satu langkah bisa membuat eksekusi sedikit melewati batasnya. Biaya bot hari ini ditampilkan di kartunya di daftar bot.

## Cara bot memuat alat

Bot dengan banyak integrasi bisa punya ratusan alat. Mengirim setiap definisi di setiap panggilan memakan token, jadi saat bot punya lebih dari 30 alat yang tersedia, bot dimulai dengan alat intinya (memori, keahlian, tugas, notifikasi, kartu, dan penyiapan) ditambah indeks satu baris dari grup alat lainnya. Bot memuat sebuah grup saat membutuhkannya, dan menyimpannya selama sisa eksekusi.

Kamu mungkin melihat ini sebagai sebuah langkah di chat. Tidak ada hal lain yang berubah: bot tetap bisa memakai alat apa pun yang diizinkan. Admin server bisa mengubah ambangnya dengan `LAZY_TOOLS_THRESHOLD` (`0` mematikannya).

## Bot yang mengubah pengaturannya sendiri

Minta bot untuk kemampuan baru dan sering kali bot bisa menyiapkannya sendiri. Apa pun yang membuatnya bisa menjangkau lebih banyak selalu menampilkan kartu persetujuan dulu, apa pun otonomi atau aturannya. Apa pun yang hanya membuatnya lebih berhati-hati atau lebih tenang langsung berlaku.

| Bot bisa | Cara bot bertanya |
| --- | --- |
| Menambahkan server MCP untuk dirinya sendiri: server jarak jauh dengan alamat https-nya, atau server yang dijalankannya di komputernya sendiri dengan perintah seperti `npx -y some-mcp-server` | Selalu bertanya |
| Menawarkan aplikasi yang tidak tersedia bawaan, lewat server MCP-nya (bot bisa mencarinya di registri MCP publik) | Menampilkan kartu dengan **Hubungkan**. Kamu masuk atau menempelkan kunci di sana. Lihat [Aplikasi yang tidak ada di katalog](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Mulai memakai salah satu koneksi ruang kerja, bisa juga hanya sebagian alatnya | Selalu bertanya |
| Menyarankan plugin | Menampilkan kartu yang membuka layar instalasi plugin, tempat kamu meninjaunya dan memasukkan kunci yang dibutuhkan |
| Menyarankan tampilan baru untuk aplikasi (tema, warna, font, terang atau gelap) | Menampilkan kartu. **Terapkan** mengubah tampilan hanya di perangkat itu, dengan **Urungkan** |
| Menambahkan aturan tindakan untuk dirinya sendiri | **Tanya saya dulu** dan **Serahkan ke saya** langsung berlaku. Aturan **Lanjutkan saja** selalu bertanya, dan bot tidak pernah bisa mengizinkan pembayaran atau proses masuk |
| Menambahkan situs web atau repositori GitHub ke pengetahuannya | Seperti tindakan berisiko sedang lainnya |
| Berhenti memberimu notifikasi, atau mengatur jam tenangnya sendiri | Menjadi lebih tenang langsung berlaku. Kembali ke jam biasamu akan bertanya |
| Menghapus server yang ditambahkannya, berhenti memakai koneksi, menghapus pengetahuannya sendiri | Tidak pernah bertanya |

Kunci untuk server dimasukkan sebagai `{{secret:NAME}}` dari **Pengaturan** → **Lanjutan** → **Rahasia**. Kalau rahasianya belum ada, bot memintanya padamu di chat dulu, dan rahasia itu harus diizinkan untuk host server. Alat baru tersedia mulai pesan bot berikutnya.

Bot tidak bisa mengubah penagihan, anggota, kunci enkripsi, rahasia, berbagi, atau otonomi maupun anggarannya sendiri.

## Batasan

- Bot menyimpan salinannya sendiri dari kunci yang diberikannya ke server. Kalau kamu mengubah rahasianya nanti, hapus servernya dan biarkan bot menambahkannya lagi.
- Server yang dijalankan bot di komputernya hanya menerima pengaturan biasa, bukan rahasia. Untuk server yang butuh kunci, pakai plugin.
- Aplikasi tidak punya kolom untuk anggaran, model cadangan, model murah, atau upaya penalaran. Atur semuanya dengan `casama bot create` saat kamu membuat bot, atau melalui API. Bot juga bisa mengubah anggaran bot lain dengan alat `bots.update`-nya, tapi tidak pernah melebihi anggarannya sendiri.
- Masuk dengan ChatGPT hanya berfungsi dari aplikasi desktop atau CLI. Casama yang di-hosting butuh persetujuan OpenAI sebelum bisa menawarkannya.

## Terkait

- [Chat dengan bot](/guide/chat)
- [Otonomi dan persetujuan](/guide/autonomy)
- [Penggunaan, anggaran, dan paket](/guide/usage)
- [Templat, berbagi, dan impor](/guide/sharing)
- [CLI](/develop/cli)
