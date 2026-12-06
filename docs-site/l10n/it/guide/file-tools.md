# Strumenti per i file (nessun computer necessario)

I bot di Casama possono creare, leggere, modificare, renderizzare, interrogare, trasformare in grafici e diagrammi, trascrivere, confrontare, convertire, comprimere, sottoporre a OCR, oscurare ed esportare file direttamente sul server, senza riattivare un computer né usare ore di computer. Anche i bot senza computer possono usare tutti questi strumenti.

<ReelStrip :ids="['a4', 'e3']" />

## Cosa gira nel worker e nelle API dirette (istantaneo)

- **Presentazioni (`slides.make`, `slides.edit`):** crea presentazioni PowerPoint (`.pptx`) in formato widescreen con temi, layout, tabelle e grafici nativi, immagini e note del relatore (più il rendering PDF facoltativo); esamina o modifica sul posto presentazioni `.pptx`/`.potx` esistenti (trova e sostituisci, elimina, riordina o duplica diapositive, sostituisci immagini, aggiorna le note).
- **Immagini (`media.image.look`, `media.image.edit`, `media.image.compose`):** ritaglia, ridimensiona, ruota, capovolgi, converti (PNG, JPEG, WebP), comprimi fino a una dimensione di file prestabilita, rimuovi i metadati EXIF e di posizione, oscura aree per la privacy (sfocatura, pixelatura, riquadro), annota, aggiungi filigrane, sovrapponi loghi, aggiungi margini per le proporzioni, regola i toni e componi collage di più immagini.
- **Codici a barre e codici QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** genera codici a barre 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) e leggi codici QR.
- **Lettura di documenti (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), email (`.eml`, `.msg`, con estrazione facoltativa degli allegati), e-book (`.epub`), CSV, Markdown, HTML e testo semplice.
- **PDF (`documents.pdf`):** unisci PDF e immagini, conserva, riordina o rimuovi pagine, ruota, dividi, esamina o compila campi AcroForm, e applica testo, filigrane, numeri di pagina o immagini di firma.
- **Creazione e modifica di documenti (`documents.make`, `documents.edit`, `documents.diff`):** crea PDF, Word (`.docx`), inviti di calendario (`.ics`) e schede di contatto (`.vcf`); modifica il testo di `.docx` o compila modelli `{{placeholder}}` mantenendo la formattazione; leggi i commenti e le revisioni di Word; confronta due versioni di un documento o di un foglio di calcolo con un PDF facoltativo delle modifiche evidenziate.
- **Fogli di calcolo e dati (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** crea e modifica cartelle di lavoro `.xlsx` (formule, più fogli, formati numerici) e file CSV; esegui SQL DuckDB in sola lettura su CSV, Excel, JSON e SQLite (`.sqlite`/`.db`) con esportazione diretta in `.csv`/`.xlsx`/`.json` (fino a 20.000 righe); converti tra JSON, YAML, TOML, XML, CSV e NDJSON.
- **Grafici (`media.chart.make`):** renderizza grafici Vega-Lite in PNG o SVG.
- **Archivi (`documents.archive`):** comprimi ed estrai file `.zip` in sicurezza, con limiti contro zip bomb e path traversal.
- **Trascrizione audio/video (`media.transcribe`):** trascrivi note vocali, riunioni, podcast o video (con sottotitoli `.srt`/`.vtt` facoltativi).
- **Acquisizione da web e file (`files.fetch`, `web.rss`, `web.transcript`):** scarica file pubblici (compresi link di Google Drive, Dropbox, OneDrive e GitHub) fino a 50 MB direttamente nella chat o nella Libreria; analizza feed RSS/Atom/podcast; recupera le trascrizioni pubbliche di YouTube.
- **Esportazione verso le app d’ufficio cloud (`files.export_to_app`):** carica i file generati direttamente su Google Drive collegato (con conversione facoltativa in Google Docs/Sheets/Slides nativi), Microsoft OneDrive o Dropbox.

## Cosa gira in Chromium isolato (sidecar Gotenberg)

I layout con stile girano nel sidecar Gotenberg isolato dalla rete (`PDF_RENDERER_URL`, nessun accesso di rete in uscita):

- **HTML/CSS con stile → PDF o immagine (`documents.render`):** fatture con il tuo marchio, curriculum, proposte, certificati, volantini, menu e card social con immagini locali `media:`/`library:`.
- **Diagrammi e formule (`media.diagram.make`):** diagrammi Mermaid offline (diagrammi di flusso, di sequenza, Gantt, ER, mappe mentali), formule LaTeX con KaTeX offline e SVG personalizzati → PNG.
- **Acquisizione di pagine web (`web.screenshot`):** acquisisci pagine web pubbliche in PNG o PDF (tramite Cloudflare Browser Rendering se configurato, oppure con il fallback Gotenberg sicuro contro SSRF con risorse incorporate).

## Cosa gira in contenitori di lavoro isolati

I programmi nativi pesanti girano in contenitori gVisor monouso e senza rete, distrutti subito dopo ogni lavoro:

- **Sandbox di codice senza stato (`code.run`):** esegui Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) o Node.js 24 su `/work/in` → `/work/out`.
- **Video (`media.video.edit`):** accorcia, taglia, comprimi (CRF o dimensione in MB in 2 passaggi), converti (MP4, WebM, GIF), ritaglia, ruota, cambia velocità, disattiva l’audio, estrai o sostituisci l’audio, concatena clip, imprimi i sottotitoli, dividi in parti, aggiungi filigrane, crea presentazioni di immagini ed estrai fotogrammi (ffmpeg).
- **Audio (`media.audio.edit`):** accorcia, converti (MP3, M4A, WAV, OGG), normalizza il volume, dissolvenza in entrata e in uscita, cambia velocità, concatena, mixa voce fuori campo e musica, rimuovi i silenzi e dividi (ffmpeg).
- **Analisi di media ed EXIF (`media.probe`):** esamina i flussi video/audio (`ffprobe`) e i metadati della fotocamera/EXIF (`exiftool`).
- **Rimozione dello sfondo e scansione di codici a barre (`media.image.remove_bg`, `media.barcode.read`):** scontorni trasparenti offline con `rembg` (`u2netp`) e scansione di codici a barre di più simbologie (`zbarimg`).
- **Conversione di documenti e diagrammi (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) e diagrammi Graphviz.
- **Sicurezza, tabelle, immagini, OCR e compressione dei PDF (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** cifratura e decifratura AES-256 (`qpdf`), estrazione strutturata di tabelle con esportazione CSV/XLSX/JSON (`pdfplumber`), estrazione delle immagini incorporate (`pdfimages`), compressione PDF (Ghostscript), OCR (Tesseract o LLM con visione), rendering delle pagine e vero oscuramento (Poppler).
- **Archivi multiformato e cifrati (`documents.archive`):** estrai `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` e archivi protetti da password.
- **Foto HEIC e TIFF (`media.image.edit`):** le foto HEIC dell’iPhone e TIFF vengono convertite automaticamente tramite `libheif`/ImageMagick.

## Self-hosting

Gli strumenti del worker funzionano ovunque senza configurazione aggiuntiva. Imposta `PDF_RENDERER_URL=http://pdf:3000` sul worker (incluso in `docker-compose.yml`) per abilitare il rendering Gotenberg e i diagrammi Mermaid/KaTeX offline. I contenitori di lavoro riutilizzano l’immagine del computer senza desktop e il supervisor; imposta `FILE_JOBS=off` sul supervisor per disattivarli (i bot ripiegano su `files.from_chat` + `shell.exec`).
