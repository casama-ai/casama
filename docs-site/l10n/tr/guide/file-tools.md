# Dosya araçları (bilgisayar gerekmez)

Casama botları dosyaları doğrudan sunucuda oluşturabilir, okuyabilir, düzenleyebilir, işleyebilir, sorgulayabilir, grafiğe ve diyagrama dönüştürebilir, metne dökebilir, karşılaştırabilir, dönüştürebilir, sıkıştırabilir, OCR ile okuyabilir, karartabilir ve dışa aktarabilir; bunun için bir bilgisayarı uyandırmaları veya bilgisayar saati kullanmaları gerekmez. Bilgisayarı olmayan botlar da bu araçların hepsini kullanabilir.

<ReelStrip :ids="['a4', 'e3']" />

## Worker'da ve doğrudan API'lerde çalışanlar (anında)

- **Sunular (`slides.make`, `slides.edit`):** temalar, düzenler, yerel tablolar/grafikler, görseller ve konuşmacı notlarıyla geniş ekran PowerPoint (`.pptx`) sunuları oluşturur (isteğe bağlı PDF çıktısıyla birlikte); mevcut `.pptx`/`.potx` sunularını yerinde inceler veya düzenler (bul/değiştir, slaytları silme/yeniden sıralama/çoğaltma, görselleri değiştirme, notları güncelleme).
- **Resimler (`media.image.look`, `media.image.edit`, `media.image.compose`):** kırpma, yeniden boyutlandırma, döndürme, çevirme, dönüştürme (PNG, JPEG, WebP), hedef dosya boyutuna sıkıştırma, EXIF/konum meta verilerini silme, bölgeleri gizlilik için karartma (bulanıklaştırma/pikselleştirme/kutu), not ekleme, filigran ekleme, logo bindirme, en-boy oranı için dolgu ekleme, ton ayarlama ve çok görselli kolajlar birleştirme.
- **Barkodlar ve QR kodları (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** 1D/2D barkodlar (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) oluşturur ve QR kodlarını okur.
- **Belge okuma (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), e-posta (`.eml`, `.msg`, isteğe bağlı ek çıkarmayla), e-kitaplar (`.epub`), CSV, Markdown, HTML ve düz metin.
- **PDF'ler (`documents.pdf`):** PDF'leri ve görselleri birleştirme, sayfaları tutma/yeniden sıralama/çıkarma, döndürme, bölme, AcroForm alanlarını inceleme veya doldurma ve metin, filigran, sayfa numarası ya da imza görseli basma.
- **Belge oluşturma ve düzenleme (`documents.make`, `documents.edit`, `documents.diff`):** PDF, Word (`.docx`), takvim davetleri (`.ics`) ve kişi kartları (`.vcf`) oluşturma; biçimlendirmeyi koruyarak `.docx` metnini düzenleme veya `{{placeholder}}` şablonlarını doldurma; Word yorumlarını ve izlenen değişiklikleri okuma; bir belgenin veya e-tablonun iki sürümünü isteğe bağlı işaretlenmiş PDF ile karşılaştırma.
- **E-tablolar ve veriler (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** `.xlsx` çalışma kitapları (formüller, birden çok sayfa, sayı biçimleri) ve CSV dosyaları oluşturma ve düzenleme; CSV, Excel, JSON ve SQLite (`.sqlite`/`.db`) üzerinde doğrudan `.csv`/`.xlsx`/`.json` dışa aktarımıyla (en fazla 20.000 satır) salt okunur DuckDB SQL çalıştırma; JSON, YAML, TOML, XML, CSV ve NDJSON arasında dönüştürme.
- **Grafikler (`media.chart.make`):** Vega-Lite grafiklerini PNG veya SVG olarak çizer.
- **Arşivler (`documents.archive`):** `.zip` dosyalarını zip bombası ve yol geçişi sınırlarıyla güvenle sıkıştırır ve açar.
- **Ses/video dökümü (`media.transcribe`):** sesli notları, toplantıları, podcast'leri veya videoları metne döker (isteğe bağlı `.srt`/`.vtt` altyazılarla).
- **Web ve dosya alımı (`files.fetch`, `web.rss`, `web.transcript`):** herkese açık dosyaları (Google Drive, Dropbox, OneDrive ve GitHub bağlantıları dahil) 50 MB'a kadar doğrudan sohbete/Kitaplık'a indirir; RSS/Atom/podcast akışlarını ayrıştırır; herkese açık YouTube dökümlerini getirir.
- **Bulut ofis dışa aktarımı (`files.export_to_app`):** oluşturulan dosyaları doğrudan bağlı Google Drive'a (isteğe bağlı olarak yerel Google Dokümanlar/E-Tablolar/Slaytlar biçimine dönüştürerek), Microsoft OneDrive'a veya Dropbox'a yükler.

## Yalıtılmış Chromium'da çalışanlar (Gotenberg yardımcı hizmeti)

Stilli düzenler, ağdan yalıtılmış Gotenberg yardımcı hizmetinde çalışır (`PDF_RENDERER_URL`, dışarıya sıfır ağ erişimi):

- **Stilli HTML/CSS → PDF veya görsel (`documents.render`):** yerel `media:`/`library:` görselleriyle markalı faturalar, özgeçmişler, teklifler, sertifikalar, el ilanları, menüler ve sosyal medya kartları.
- **Diyagramlar ve matematik (`media.diagram.make`):** çevrimdışı Mermaid diyagramları (akış şemaları, sıralama, Gantt, ER, zihin haritaları), çevrimdışı KaTeX LaTeX matematiği ve özel SVG → PNG.
- **Web sayfası yakalama (`web.screenshot`):** herkese açık web sayfalarını PNG veya PDF olarak yakalar (yapılandırıldığında Cloudflare Browser Rendering ile, aksi halde SSRF'ye karşı güvenli, varlıkları satır içine alan Gotenberg yedeğiyle).

## Yalıtılmış iş kutularında çalışanlar

Ağır yerel programlar, her işten hemen sonra yok edilen, tek seferlik ve ağsız gVisor kapsayıcılarında çalışır:

- **Durumsuz kod korumalı alanı (`code.run`):** `/work/in` → `/work/out` üzerinde Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) veya Node.js 24 çalıştırır.
- **Video (`media.video.edit`):** kırpma, kesme, sıkıştırma (CRF veya 2 geçişli hedef MB), dönüştürme (MP4, WebM, GIF), kadraj kırpma, döndürme, hız, sessize alma, sesi çıkarma/değiştirme, klipleri birleştirme, altyazı gömme, parçalara bölme, filigran, görsel slayt gösterileri ve durağan kareler (ffmpeg).
- **Ses (`media.audio.edit`):** kırpma, dönüştürme (MP3, M4A, WAV, OGG), ses yüksekliği normalleştirme, açılma/kapanma efekti, hız, birleştirme, seslendirme+müzik karışımı, sessizlik kırpma ve bölme (ffmpeg).
- **Medya ve EXIF incelemesi (`media.probe`):** video/ses akışlarını (`ffprobe`) ve kamera/EXIF meta verilerini (`exiftool`) inceler.
- **Arka plan kaldırma ve barkod tarama (`media.image.remove_bg`, `media.barcode.read`):** çevrimdışı `rembg` (`u2netp`) ile şeffaf kesimler ve çoklu sembolojili barkod tarama (`zbarimg`).
- **Belge dönüştürme ve diyagramlar (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) ve Graphviz diyagramları.
- **PDF güvenliği, tablolar, görseller, OCR ve sıkıştırma (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** AES-256 şifreleme/şifre çözme (`qpdf`), CSV/XLSX/JSON dışa aktarımıyla yapılandırılmış tablo çıkarma (`pdfplumber`), gömülü görsel çıkarma (`pdfimages`), PDF sıkıştırma (Ghostscript), OCR (Tesseract veya Vision LLM), sayfa işleme ve gerçek karartma (Poppler).
- **Çok biçimli ve şifreli arşivler (`documents.archive`):** `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` ve parola korumalı arşivleri açar.
- **HEIC ve TIFF fotoğrafları (`media.image.edit`):** iPhone HEIC ve TIFF fotoğrafları `libheif`/ImageMagick ile otomatik olarak dönüştürülür.

## Kendi sunucunuzda barındırma

Worker araçları ek kurulum gerektirmeden her yerde çalışır. Gotenberg işlemeyi ve çevrimdışı Mermaid/KaTeX diyagramlarını etkinleştirmek için worker'da `PDF_RENDERER_URL=http://pdf:3000` değerini ayarlayın (`docker-compose.yml` içinde mevcuttur). İş kutuları ekransız bilgisayar imajını ve supervisor'ı yeniden kullanır; bunları devre dışı bırakmak için supervisor'da `FILE_JOBS=off` değerini ayarlayın (botlar `files.from_chat` + `shell.exec`'e geri döner).
