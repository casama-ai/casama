# Narzędzia do plików (komputer niepotrzebny)

Boty Casama mogą tworzyć, czytać, edytować, renderować, przeszukiwać, zamieniać na wykresy i diagramy, transkrybować, porównywać, konwertować, kompresować, rozpoznawać tekst (OCR), zaciemniać dane wrażliwe i eksportować pliki bezpośrednio na serwerze, bez budzenia komputera i bez zużywania godzin komputera. Z tych narzędzi korzystają też boty bez komputera.

<ReelStrip :ids="['a4', 'e3']" />

## Co działa w workerze i bezpośrednich API (natychmiast)

- **Prezentacje (`slides.make`, `slides.edit`):** tworzenie prezentacji PowerPoint (`.pptx`) w formacie panoramicznym z motywami, układami, natywnymi tabelami i wykresami, obrazami oraz notatkami prelegenta (plus opcjonalny rendering do PDF); sprawdzanie i edytowanie istniejących prezentacji `.pptx`/`.potx` na miejscu (znajdź i zamień, usuwanie, zmiana kolejności i duplikowanie slajdów, podmiana obrazów, aktualizacja notatek).
- **Obrazy (`media.image.look`, `media.image.edit`, `media.image.compose`):** przycinanie, zmiana rozmiaru, obracanie, odbijanie, konwersja (PNG, JPEG, WebP), kompresja do docelowego rozmiaru pliku, usuwanie metadanych EXIF i lokalizacji, zaciemnianie wybranych obszarów dla prywatności (rozmycie, pikselizacja, prostokąt), adnotacje, znaki wodne, nakładanie logo, dopełnianie proporcji obrazu, korekta tonów i składanie kolaży z wielu zdjęć.
- **Kody kreskowe i kody QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** generowanie kodów kreskowych 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) i odczytywanie kodów QR.
- **Czytanie dokumentów (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), e-maile (`.eml`, `.msg`, z opcjonalnym wyodrębnianiem załączników), e-booki (`.epub`), CSV, Markdown, HTML i zwykły tekst.
- **PDF-y (`documents.pdf`):** łączenie PDF-ów i obrazów, zachowywanie, zmiana kolejności i usuwanie stron, obracanie, dzielenie, sprawdzanie i wypełnianie pól AcroForm oraz nanoszenie tekstu, znaków wodnych, numerów stron lub obrazów podpisu.
- **Tworzenie i edytowanie dokumentów (`documents.make`, `documents.edit`, `documents.diff`):** tworzenie PDF, Word (`.docx`), zaproszeń do kalendarza (`.ics`) i wizytówek kontaktów (`.vcf`); edytowanie tekstu w `.docx` lub wypełnianie szablonów z `{{placeholder}}` z zachowaniem formatowania; odczyt komentarzy i śledzonych zmian w Wordzie; porównywanie dwóch wersji dokumentu lub arkusza z opcjonalnym PDF-em ze zmianami.
- **Arkusze i dane (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** tworzenie i edytowanie skoroszytów `.xlsx` (formuły, wiele arkuszy, formaty liczb) oraz plików CSV; zapytania DuckDB SQL tylko do odczytu na CSV, Excelu, JSON i SQLite (`.sqlite`/`.db`) z bezpośrednim eksportem do `.csv`/`.xlsx`/`.json` (do 20 000 wierszy); konwersja między JSON, YAML, TOML, XML, CSV i NDJSON.
- **Wykresy (`media.chart.make`):** renderowanie wykresów Vega-Lite jako PNG lub SVG.
- **Archiwa (`documents.archive`):** bezpieczne pakowanie i rozpakowywanie plików `.zip` z zabezpieczeniami przed zip-bombami i path traversal.
- **Transkrypcja audio i wideo (`media.transcribe`):** transkrypcja notatek głosowych, spotkań, podcastów i filmów (z opcjonalnymi napisami `.srt`/`.vtt`).
- **Pobieranie z sieci i plików (`files.fetch`, `web.rss`, `web.transcript`):** pobieranie publicznych plików (także z linków Google Drive, Dropbox, OneDrive i GitHub) do 50 MB bezpośrednio do czatu lub Biblioteki; parsowanie kanałów RSS/Atom i podcastów; pobieranie publicznych transkrypcji z YouTube.
- **Eksport do chmurowych pakietów biurowych (`files.export_to_app`):** przesyłanie wygenerowanych plików bezpośrednio do połączonego Google Drive (z opcjonalną konwersją do natywnych Dokumentów, Arkuszy i Prezentacji Google), Microsoft OneDrive lub Dropbox.

## Co działa w izolowanym Chromium (Gotenberg sidecar)

Układy ze stylami działają w odizolowanym od sieci kontenerze pomocniczym Gotenberg (`PDF_RENDERER_URL`, zero dostępu do sieci na zewnątrz):

- **Stylizowany HTML/CSS → PDF lub obraz (`documents.render`):** faktury z logo firmy, CV, oferty, certyfikaty, ulotki, menu i grafiki do mediów społecznościowych z lokalnymi obrazami `media:`/`library:`.
- **Diagramy i matematyka (`media.diagram.make`):** diagramy Mermaid offline (schematy blokowe, sekwencje, Gantt, ER, mapy myśli), wzory matematyczne KaTeX LaTeX offline oraz własne SVG → PNG.
- **Zrzuty stron internetowych (`web.screenshot`):** zapisywanie publicznych stron jako PNG lub PDF (przez Cloudflare Browser Rendering, jeśli jest skonfigurowany, albo zapasowo przez Gotenberg z zasobami wbudowanymi i ochroną przed SSRF).

## Co działa w odizolowanych kontenerach zadań

Ciężkie programy natywne działają w jednorazowych kontenerach gVisor bez dostępu do sieci, niszczonych zaraz po każdym zadaniu:

- **Bezstanowa piaskownica kodu (`code.run`):** uruchamianie Pythona 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) lub Node.js 24 na `/work/in` → `/work/out`.
- **Wideo (`media.video.edit`):** przycinanie, cięcie, kompresja (CRF lub docelowe MB w 2 przebiegach), konwersja (MP4, WebM, GIF), kadrowanie, obracanie, zmiana prędkości, wyciszanie, wyodrębnianie i podmiana dźwięku, łączenie klipów, wypalanie napisów, dzielenie na części, znaki wodne, pokazy slajdów z obrazów i klatki statyczne (ffmpeg).
- **Dźwięk (`media.audio.edit`):** przycinanie, konwersja (MP3, M4A, WAV, OGG), normalizacja głośności, wyciszanie i wzmacnianie na początku i końcu, zmiana prędkości, łączenie, miks lektora z muzyką, usuwanie ciszy i dzielenie (ffmpeg).
- **Analiza multimediów i EXIF (`media.probe`):** sprawdzanie strumieni wideo i audio (`ffprobe`) oraz metadanych aparatu i EXIF (`exiftool`).
- **Usuwanie tła i skanowanie kodów kreskowych (`media.image.remove_bg`, `media.barcode.read`):** wycinanie z przezroczystym tłem przez `rembg` (`u2netp`) offline oraz skanowanie kodów w wielu standardach (`zbarimg`).
- **Konwersja dokumentów i diagramy (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) oraz diagramy Graphviz.
- **Zabezpieczenia PDF, tabele, obrazy, OCR i kompresja (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** szyfrowanie i odszyfrowywanie AES-256 (`qpdf`), wyodrębnianie tabel z eksportem do CSV/XLSX/JSON (`pdfplumber`), wyodrębnianie osadzonych obrazów (`pdfimages`), kompresja PDF (Ghostscript), OCR (Tesseract lub model wizyjny LLM), renderowanie stron i prawdziwe zaciemnianie treści (Poppler).
- **Archiwa wielu formatów i szyfrowane (`documents.archive`):** rozpakowywanie `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` oraz archiwów chronionych hasłem.
- **Zdjęcia HEIC i TIFF (`media.image.edit`):** zdjęcia HEIC z iPhone'a i TIFF są automatycznie konwertowane przez `libheif`/ImageMagick.

## Hostowanie na własnym serwerze

Narzędzia workera działają wszędzie bez dodatkowej konfiguracji. Ustaw `PDF_RENDERER_URL=http://pdf:3000` na workerze (jest w `docker-compose.yml`), aby włączyć rendering Gotenberg i diagramy Mermaid/KaTeX offline. Kontenery zadań korzystają z obrazu komputera w trybie bez pulpitu i z supervisora; ustaw `FILE_JOBS=off` na supervisorze, aby je wyłączyć (boty wracają wtedy do `files.from_chat` + `shell.exec`).
