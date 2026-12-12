# Bestandstools (geen computer nodig)

Casama-bots kunnen rechtstreeks op de server bestanden maken, lezen, bewerken, renderen, doorzoeken, in grafieken en diagrammen zetten, transcriberen, vergelijken, converteren, comprimeren, met OCR lezen, onleesbaar maken en exporteren – zonder een computer wakker te maken of computeruren te gebruiken. Bots zonder computer kunnen al deze tools ook gebruiken.

<ReelStrip :ids="['a4', 'e3']" />

## Wat in de worker en via directe API’s draait (direct)

- **Presentaties (`slides.make`, `slides.edit`):** maak breedbeeld-PowerPoint-presentaties (`.pptx`) met thema’s, indelingen, ingebouwde tabellen en grafieken, afbeeldingen en spreekaantekeningen (plus optioneel pdf-weergave); bekijk of bewerk bestaande `.pptx`/`.potx`-presentaties ter plekke (zoeken en vervangen, dia’s verwijderen, herordenen of dupliceren, afbeeldingen vervangen, aantekeningen bijwerken).
- **Afbeeldingen (`media.image.look`, `media.image.edit`, `media.image.compose`):** bijsnijden, formaat wijzigen, draaien, spiegelen, converteren (PNG, JPEG, WebP), comprimeren tot een gewenste bestandsgrootte, EXIF- en locatiegegevens wissen, gebieden voor privacy onherkenbaar maken (vervagen, pixeleren, vak), annoteren, watermerken, logo’s eroverheen zetten, beeldverhoudingen aanvullen, de toon aanpassen en collages van meerdere afbeeldingen maken.
- **Barcodes en QR-codes (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** 1D- en 2D-barcodes maken (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) en QR-codes lezen.
- **Documenten lezen (`documents.read`):** pdf, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), e-mail (`.eml`, `.msg`, optioneel met bijlagen eruit halen), e-books (`.epub`), CSV, Markdown, HTML en platte tekst.
- **Pdf’s (`documents.pdf`):** pdf’s en afbeeldingen samenvoegen, pagina’s behouden, herordenen of weglaten, draaien, splitsen, AcroForm-velden bekijken of invullen, en tekst, watermerken, paginanummers of handtekeningafbeeldingen opplakken.
- **Documenten maken en bewerken (`documents.make`, `documents.edit`, `documents.diff`):** pdf, Word (`.docx`), agenda-uitnodigingen (`.ics`) en contactkaarten (`.vcf`) maken; `.docx`-tekst bewerken of `{{placeholder}}`-sjablonen invullen met behoud van de opmaak; Word-opmerkingen en bijgehouden wijzigingen lezen; twee versies van een document of spreadsheet vergelijken, optioneel met een pdf met rode markeringen.
- **Spreadsheets en gegevens (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** `.xlsx`-werkmappen (formules, meerdere bladen, getalnotaties) en CSV-bestanden maken en bewerken; alleen-lezen DuckDB-SQL draaien over CSV, Excel, JSON en SQLite (`.sqlite`/`.db`) met directe export naar `.csv`/`.xlsx`/`.json` (tot 20.000 rijen); converteren tussen JSON, YAML, TOML, XML, CSV en NDJSON.
- **Grafieken (`media.chart.make`):** Vega-Lite-grafieken renderen als PNG of SVG.
- **Archieven (`documents.archive`):** `.zip`-bestanden veilig inpakken en uitpakken, met beperkingen tegen zipbombs en path traversal.
- **Audio en video transcriberen (`media.transcribe`):** spraakberichten, vergaderingen, podcasts of video’s transcriberen (optioneel met `.srt`/`.vtt`-ondertitels).
- **Web en bestanden binnenhalen (`files.fetch`, `web.rss`, `web.transcript`):** openbare bestanden (ook links van Google Drive, Dropbox, OneDrive en GitHub) tot 50 MB rechtstreeks in de chat of Bibliotheek downloaden; RSS-, Atom- en podcastfeeds verwerken; openbare YouTube-transcripties ophalen.
- **Export naar cloudkantoor (`files.export_to_app`):** gemaakte bestanden rechtstreeks uploaden naar gekoppelde Google Drive (optioneel omgezet naar Google Documenten, Spreadsheets of Presentaties), Microsoft OneDrive of Dropbox.

## Wat in geïsoleerde Chromium draait (Gotenberg-sidecar)

Opgemaakte lay-outs draaien in de van het netwerk afgeschermde Gotenberg-sidecar (`PDF_RENDERER_URL`, geen uitgaand netwerkverkeer):

- **Opgemaakte HTML/CSS → pdf of afbeelding (`documents.render`):** facturen, cv’s, voorstellen, certificaten, flyers, menukaarten en socialmediakaarten in je eigen huisstijl, met lokale `media:`- en `library:`-afbeeldingen.
- **Diagrammen en wiskunde (`media.diagram.make`):** offline Mermaid-diagrammen (stroomschema’s, sequentie, Gantt, ER, mindmaps), offline KaTeX-LaTeX-formules en eigen SVG → PNG.
- **Webpagina vastleggen (`web.screenshot`):** openbare webpagina’s vastleggen als PNG of pdf (via Cloudflare Browser Rendering als dat is ingesteld, of via de SSRF-veilige Gotenberg-terugvaloptie met ingesloten bestanden).

## Wat in geïsoleerde jobboxen draait

Zware native programma’s draaien in eenmalige gVisor-containers zonder netwerk, die na elke klus meteen worden vernietigd:

- **Code-sandbox zonder status (`code.run`):** voer Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) of Node.js 24 uit over `/work/in` → `/work/out`.
- **Video (`media.video.edit`):** inkorten, knippen, comprimeren (CRF of 2-pass met doel-MB), converteren (MP4, WebM, GIF), bijsnijden, draaien, snelheid aanpassen, dempen, audio eruit halen of vervangen, clips aan elkaar plakken, ondertitels inbranden, in delen splitsen, watermerken, diashows van afbeeldingen en stilstaande beelden (ffmpeg).
- **Audio (`media.audio.edit`):** inkorten, converteren (MP3, M4A, WAV, OGG), volume normaliseren, in- en uitfaden, snelheid aanpassen, aan elkaar plakken, voice-over en muziek mixen, stiltes weghalen en splitsen (ffmpeg).
- **Media en EXIF bekijken (`media.probe`):** video- en audiostreams (`ffprobe`) en camera- en EXIF-metagegevens (`exiftool`) inspecteren.
- **Achtergrond verwijderen en barcodes scannen (`media.image.remove_bg`, `media.barcode.read`):** offline `rembg` (`u2netp`) voor uitgeknipte afbeeldingen met transparante achtergrond en barcodescans voor meerdere symbologieën (`zbarimg`).
- **Documenten converteren en diagrammen (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ pdf, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) en Graphviz-diagrammen.
- **Pdf-beveiliging, tabellen, afbeeldingen, OCR en compressie (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** AES-256-versleuteling en -ontsleuteling (`qpdf`), gestructureerde tabelextractie met export naar CSV, XLSX of JSON (`pdfplumber`), ingesloten afbeeldingen eruit halen (`pdfimages`), pdf-compressie (Ghostscript), OCR (Tesseract of Vision-LLM), pagina’s renderen en echt onleesbaar maken (Poppler).
- **Archieven in meerdere formaten en versleutelde archieven (`documents.archive`):** pak `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` en met een wachtwoord beveiligde archieven uit.
- **HEIC- en TIFF-foto’s (`media.image.edit`):** HEIC- en TIFF-foto’s van de iPhone worden automatisch geconverteerd via `libheif`/ImageMagick.

## Zelf hosten

Worker-tools werken overal zonder extra instellingen. Zet `PDF_RENDERER_URL=http://pdf:3000` op de worker (zit in `docker-compose.yml`) om Gotenberg-rendering en offline Mermaid/KaTeX-diagrammen aan te zetten. Jobboxen gebruiken het computerimage zonder bureaublad en de supervisor opnieuw; zet `FILE_JOBS=off` op de supervisor om ze uit te zetten (bots vallen dan terug op `files.from_chat` + `shell.exec`).
