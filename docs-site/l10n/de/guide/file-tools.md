# Datei-Tools (kein Computer nötig)

Casama-Bots können Dateien direkt auf dem Server erstellen, lesen, bearbeiten, rendern, abfragen, in Diagramme umsetzen, transkribieren, vergleichen, konvertieren, komprimieren, per OCR erfassen, schwärzen und exportieren, ohne einen Computer aufzuwecken oder Computerstunden zu verbrauchen. Auch Bots ohne Computer können all diese Tools nutzen.

<ReelStrip :ids="['a4', 'e3']" />

## Was im Worker und über direkte APIs läuft (sofort)

- **Präsentationen (`slides.make`, `slides.edit`):** PowerPoint-Präsentationen (`.pptx`) im Breitbildformat mit Designs, Layouts, nativen Tabellen und Diagrammen, Bildern und Sprechernotizen erstellen (optional auch als PDF gerendert); bestehende `.pptx`/`.potx`-Präsentationen direkt prüfen oder bearbeiten (Suchen und Ersetzen, Folien löschen, umsortieren oder duplizieren, Bilder ersetzen, Notizen aktualisieren).
- **Bilder (`media.image.look`, `media.image.edit`, `media.image.compose`):** zuschneiden, skalieren, drehen, spiegeln, konvertieren (PNG, JPEG, WebP), auf eine Zieldateigröße komprimieren, EXIF- und Standort-Metadaten entfernen, Bereiche zum Datenschutz schwärzen (Weichzeichnen, Verpixeln, Abdecken), beschriften, mit Wasserzeichen versehen, Logos überlagern, Seitenverhältnisse auffüllen, Farbton anpassen und Collagen aus mehreren Bildern zusammensetzen.
- **Barcodes und QR-Codes (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** 1D- und 2D-Barcodes erzeugen (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) und QR-Codes lesen.
- **Dokumente lesen (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), E-Mail (`.eml`, `.msg`, optional mit Extraktion der Anhänge), E-Books (`.epub`), CSV, Markdown, HTML und Klartext.
- **PDFs (`documents.pdf`):** PDFs und Bilder zusammenfügen, Seiten behalten, umsortieren oder entfernen, drehen, aufteilen, AcroForm-Felder prüfen oder ausfüllen und Text, Wasserzeichen, Seitenzahlen oder Unterschriftsbilder aufbringen.
- **Dokumente erstellen und bearbeiten (`documents.make`, `documents.edit`, `documents.diff`):** PDF, Word (`.docx`), Kalendereinladungen (`.ics`) und Visitenkarten (`.vcf`) erstellen; Text in `.docx` bearbeiten oder `{{placeholder}}`-Vorlagen ausfüllen, ohne die Formatierung zu verlieren; Word-Kommentare und nachverfolgte Änderungen lesen; zwei Versionen eines Dokuments oder einer Tabelle vergleichen, optional mit einem PDF, in dem die Änderungen markiert sind.
- **Tabellen und Daten (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** `.xlsx`-Arbeitsmappen (Formeln, mehrere Tabellenblätter, Zahlenformate) und CSV-Dateien erstellen und bearbeiten; schreibgeschütztes DuckDB-SQL über CSV, Excel, JSON und SQLite (`.sqlite`/`.db`) ausführen, mit direktem Export als `.csv`/`.xlsx`/`.json` (bis zu 20,000 Zeilen); zwischen JSON, YAML, TOML, XML, CSV und NDJSON konvertieren.
- **Diagramme (`media.chart.make`):** Vega-Lite-Diagramme als PNG oder SVG rendern.
- **Archive (`documents.archive`):** `.zip`-Dateien sicher packen und entpacken, mit Grenzen gegen Zip-Bomben und Path Traversal.
- **Transkription von Audio und Video (`media.transcribe`):** Sprachnachrichten, Meetings, Podcasts oder Videos transkribieren (optional mit Untertiteln als `.srt`/`.vtt`).
- **Web- und Dateiimport (`files.fetch`, `web.rss`, `web.transcript`):** öffentliche Dateien (auch Links zu Google Drive, Dropbox, OneDrive und GitHub) bis 50 MB direkt in den Chat oder die Bibliothek herunterladen; RSS-, Atom- und Podcast-Feeds auslesen; öffentliche YouTube-Transkripte abrufen.
- **Export in Cloud-Office (`files.export_to_app`):** erzeugte Dateien direkt in ein verbundenes Google Drive (optional umgewandelt in native Google Docs, Sheets oder Slides), Microsoft OneDrive oder Dropbox hochladen.

## Was in isoliertem Chromium läuft (Gotenberg-Sidecar)

Gestaltete Layouts laufen im netzwerkisolierten Gotenberg-Sidecar (`PDF_RENDERER_URL`, keinerlei ausgehender Netzwerkzugriff):

- **Gestaltetes HTML/CSS → PDF oder Bild (`documents.render`):** Rechnungen im eigenen Design, Lebensläufe, Angebote, Urkunden, Flyer, Speisekarten und Social-Media-Karten mit lokalen `media:`/`library:`-Bildern.
- **Diagramme und Mathematik (`media.diagram.make`):** Mermaid-Diagramme offline (Flussdiagramme, Sequenz-, Gantt- und ER-Diagramme, Mindmaps), LaTeX-Formeln offline mit KaTeX und eigenes SVG → PNG.
- **Webseiten-Aufnahme (`web.screenshot`):** öffentliche Webseiten als PNG oder PDF aufnehmen (über Cloudflare Browser Rendering, wenn eingerichtet, sonst über einen SSRF-sicheren Gotenberg-Ersatz mit eingebetteten Ressourcen).

## Was in isolierten Job-Boxen läuft

Schwere native Programme laufen in einmaligen gVisor-Containern ohne Netzwerk, die nach jedem Job sofort zerstört werden:

- **Zustandslose Code-Sandbox (`code.run`):** Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) oder Node.js 24 über `/work/in` → `/work/out` ausführen.
- **Video (`media.video.edit`):** kürzen, schneiden, komprimieren (CRF oder 2-Pass mit Ziel-MB), konvertieren (MP4, WebM, GIF), zuschneiden, drehen, Geschwindigkeit ändern, stummschalten, Ton extrahieren oder ersetzen, Clips aneinanderhängen, Untertitel einbrennen, in Teile aufteilen, Wasserzeichen, Diashows aus Bildern und Standbilder (ffmpeg).
- **Audio (`media.audio.edit`):** kürzen, konvertieren (MP3, M4A, WAV, OGG), Lautheit normalisieren, ein- und ausblenden, Geschwindigkeit ändern, aneinanderhängen, Sprecherstimme und Musik mischen, Stille entfernen und aufteilen (ffmpeg).
- **Medien- und EXIF-Prüfung (`media.probe`):** Video- und Audiostreams (`ffprobe`) und Kamera- bzw. EXIF-Metadaten (`exiftool`) prüfen.
- **Hintergrund entfernen und Barcodes scannen (`media.image.remove_bg`, `media.barcode.read`):** transparente Freisteller offline mit `rembg` (`u2netp`) und Scannen von Barcodes vieler Symbologien (`zbarimg`).
- **Dokumentkonvertierung und Diagramme (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) und Graphviz-Diagramme.
- **PDF-Sicherheit, Tabellen, Bilder, OCR und Komprimierung (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** AES-256-Verschlüsselung und -Entschlüsselung (`qpdf`), strukturierte Tabellenextraktion mit Export als CSV/XLSX/JSON (`pdfplumber`), Extraktion eingebetteter Bilder (`pdfimages`), PDF-Komprimierung (Ghostscript), OCR (Tesseract oder Vision-LLM), Rendern von Seiten und echtes Schwärzen (Poppler).
- **Archive in vielen Formaten und verschlüsselte Archive (`documents.archive`):** `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` und passwortgeschützte Archive entpacken.
- **HEIC- und TIFF-Fotos (`media.image.edit`):** HEIC-Fotos vom iPhone und TIFF-Fotos werden automatisch über `libheif`/ImageMagick konvertiert.

## Selbst hosten

Worker-Tools funktionieren überall ohne zusätzliche Einrichtung. Setze `PDF_RENDERER_URL=http://pdf:3000` auf dem Worker (in `docker-compose.yml` enthalten), um das Rendern mit Gotenberg und Mermaid- und KaTeX-Diagramme offline zu aktivieren. Job-Boxen nutzen das Headless-Computer-Image und den Supervisor mit; setze `FILE_JOBS=off` auf dem Supervisor, um sie abzuschalten (Bots weichen dann auf `files.from_chat` + `shell.exec` aus).
