# Alat file (tanpa komputer)

Bot Casama bisa membuat, membaca, mengedit, merender, mengkueri, membuat grafik, membuat diagram, mentranskripsi, membandingkan, mengonversi, mengompres, melakukan OCR, menyensor dan mengekspor file langsung di server — tanpa membangunkan komputer atau memakai jam komputer. Bot tanpa komputer juga bisa memakai semua alat ini.

<ReelStrip :ids="['a4', 'e3']" />

## Yang berjalan di worker & API langsung (instan)

- **Presentasi (`slides.make`, `slides.edit`):** buat dek PowerPoint (`.pptx`) layar lebar dengan tema, tata letak, tabel/grafik native, gambar dan catatan pembicara (plus render PDF opsional); periksa atau edit dek `.pptx`/`.potx` yang ada secara langsung (cari/ganti, hapus/urutkan ulang/duplikat slide, ganti gambar, perbarui catatan).
- **Gambar (`media.image.look`, `media.image.edit`, `media.image.compose`):** pangkas, ubah ukuran, putar, balik, konversi (PNG, JPEG, WebP), kompres ke ukuran file tertentu, hapus metadata EXIF/lokasi, samarkan area demi privasi (blur/piksel/kotak), beri anotasi, beri watermark, tumpuk logo, tambah bantalan rasio aspek, sesuaikan nada warna, dan gabungkan kolase multi-gambar.
- **Barcode & kode QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** buat barcode 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) dan baca kode QR.
- **Membaca dokumen (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), email (`.eml`, `.msg`, dengan ekstraksi lampiran opsional), e-book (`.epub`), CSV, Markdown, HTML dan teks biasa.
- **PDF (`documents.pdf`):** gabungkan PDF dan gambar, pertahankan/urutkan ulang/buang halaman, putar, pisahkan, periksa atau isi kolom AcroForm, dan bubuhkan teks, watermark, nomor halaman atau gambar tanda tangan.
- **Membuat & mengedit dokumen (`documents.make`, `documents.edit`, `documents.diff`):** buat PDF, Word (`.docx`), undangan kalender (`.ics`) dan kartu kontak (`.vcf`); edit teks `.docx` atau isi templat `{{placeholder}}` dengan format tetap terjaga; baca komentar dan perubahan terlacak Word; bandingkan dua versi dokumen atau spreadsheet dengan PDF bertanda revisi opsional.
- **Spreadsheet & data (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** buat dan edit workbook `.xlsx` (rumus, banyak sheet, format angka) dan file CSV; jalankan SQL DuckDB baca-saja atas CSV, Excel, JSON dan SQLite (`.sqlite`/`.db`) dengan ekspor langsung ke `.csv`/`.xlsx`/`.json` (hingga 20.000 baris); konversi antara JSON, YAML, TOML, XML, CSV dan NDJSON.
- **Grafik (`media.chart.make`):** render grafik Vega-Lite sebagai PNG atau SVG.
- **Arsip (`documents.archive`):** zip dan unzip file `.zip` dengan aman, dengan batas zip-bomb dan path-traversal.
- **Transkripsi audio/video (`media.transcribe`):** transkripsikan pesan suara, rapat, podcast atau video (dengan subtitel `.srt`/`.vtt` opsional).
- **Pengambilan web & file (`files.fetch`, `web.rss`, `web.transcript`):** unduh file publik (termasuk tautan Google Drive, Dropbox, OneDrive dan GitHub) hingga 50 MB langsung ke chat/Pustaka; urai feed RSS/Atom/podcast; ambil transkrip YouTube publik.
- **Ekspor ke kantor cloud (`files.export_to_app`):** unggah file yang dibuat langsung ke Google Drive yang terhubung (dengan konversi opsional ke Google Docs/Sheets/Slides native), Microsoft OneDrive atau Dropbox.

## Yang berjalan di Chromium terisolasi (sidecar Gotenberg)

Tata letak bergaya berjalan di sidecar Gotenberg yang terisolasi dari jaringan (`PDF_RENDERER_URL`, tanpa akses jaringan keluar sama sekali):

- **HTML/CSS bergaya → PDF atau gambar (`documents.render`):** faktur bermerek, resume, proposal, sertifikat, flyer, menu dan kartu sosial dengan gambar `media:`/`library:` lokal.
- **Diagram & matematika (`media.diagram.make`):** diagram Mermaid offline (flowchart, sequence, Gantt, ER, mindmap), matematika LaTeX KaTeX offline, dan SVG kustom → PNG.
- **Tangkapan halaman web (`web.screenshot`):** tangkap halaman web publik sebagai PNG atau PDF (lewat Cloudflare Browser Rendering bila dikonfigurasi, atau cadangan Gotenberg dengan aset inline yang aman dari SSRF).

## Yang berjalan di kotak tugas terisolasi

Program native yang berat berjalan di container gVisor sekali pakai tanpa jaringan yang langsung dihancurkan setelah tiap tugas:

- **Sandbox kode tanpa status (`code.run`):** jalankan Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) atau Node.js 24 atas `/work/in` → `/work/out`.
- **Video (`media.video.edit`):** pangkas durasi, potong, kompres (CRF atau target MB 2-pass), konversi (MP4, WebM, GIF), crop, putar, ubah kecepatan, bisukan, ekstrak/ganti audio, gabungkan klip, tanamkan subtitel, bagi menjadi beberapa bagian, beri watermark, slideshow gambar dan bingkai diam (ffmpeg).
- **Audio (`media.audio.edit`):** pangkas, konversi (MP3, M4A, WAV, OGG), normalisasi kenyaringan, fade in/out, ubah kecepatan, gabungkan, campuran voiceover+musik, pemangkasan hening dan pemisahan (ffmpeg).
- **Inspeksi media & EXIF (`media.probe`):** periksa stream video/audio (`ffprobe`) dan metadata kamera/EXIF (`exiftool`).
- **Penghapusan latar belakang & pemindaian barcode (`media.image.remove_bg`, `media.barcode.read`):** potongan transparan `rembg` (`u2netp`) offline dan pemindaian barcode berbagai simbologi (`zbarimg`).
- **Konversi dokumen & diagram (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc), dan diagram Graphviz.
- **Keamanan PDF, tabel, gambar, OCR & kompresi (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** enkripsi/dekripsi AES-256 (`qpdf`), ekstraksi tabel terstruktur dengan ekspor CSV/XLSX/JSON (`pdfplumber`), ekstraksi gambar tertanam (`pdfimages`), kompresi PDF (Ghostscript), OCR (Tesseract atau Vision LLM), render halaman, dan penyensoran sungguhan (Poppler).
- **Arsip multi-format & terenkripsi (`documents.archive`):** ekstrak `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2`, dan arsip yang dilindungi kata sandi.
- **Foto HEIC & TIFF (`media.image.edit`):** foto HEIC dan TIFF iPhone otomatis dikonversi lewat `libheif`/ImageMagick.

## Host mandiri

Alat worker berfungsi di mana saja tanpa penyiapan tambahan. Atur `PDF_RENDERER_URL=http://pdf:3000` di worker (sudah ada di `docker-compose.yml`) untuk mengaktifkan render Gotenberg dan diagram Mermaid/KaTeX offline. Kotak tugas memakai ulang image computer headless dan supervisor; atur `FILE_JOBS=off` di supervisor untuk menonaktifkannya (bot beralih ke `files.from_chat` + `shell.exec`).
