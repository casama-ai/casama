# Outils de fichiers (aucun ordinateur nécessaire)

Les bots Casama peuvent créer, lire, modifier, mettre en page, interroger, transformer en graphiques et en diagrammes, transcrire, comparer, convertir, compresser, passer à l'OCR, caviarder et exporter des fichiers directement sur le serveur, sans réveiller d'ordinateur ni utiliser d'heures d'ordinateur. Les bots sans ordinateur peuvent aussi utiliser tous ces outils.

<ReelStrip :ids="['a4', 'e3']" />

## Ce qui s'exécute dans le worker et via les API directes (instantané)

- **Présentations (`slides.make`, `slides.edit`) :** créez des présentations PowerPoint (`.pptx`) au format large avec thèmes, mises en page, tableaux et graphiques natifs, images et notes de l'orateur (avec rendu PDF en option) ; inspectez ou modifiez sur place des présentations `.pptx`/`.potx` existantes (rechercher/remplacer, supprimer/réordonner/dupliquer des diapositives, remplacer des images, mettre à jour les notes).
- **Images (`media.image.look`, `media.image.edit`, `media.image.compose`) :** recadrer, redimensionner, faire pivoter, retourner, convertir (PNG, JPEG, WebP), compresser jusqu'à une taille de fichier cible, retirer les métadonnées EXIF et de localisation, masquer des zones pour la confidentialité (flou/pixellisation/rectangle), annoter, filigraner, superposer des logos, ajuster le format par des marges, régler la tonalité et assembler des collages de plusieurs images.
- **Codes-barres et codes QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`) :** générer des codes-barres 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) et lire des codes QR.
- **Lecture de documents (`documents.read`) :** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), e-mails (`.eml`, `.msg`, avec extraction des pièces jointes en option), livres numériques (`.epub`), CSV, Markdown, HTML et texte brut.
- **PDF (`documents.pdf`) :** combiner des PDF et des images, conserver/réordonner/retirer des pages, faire pivoter, scinder, inspecter ou remplir des champs AcroForm, et apposer du texte, des filigranes, des numéros de page ou des images de signature.
- **Création et modification de documents (`documents.make`, `documents.edit`, `documents.diff`) :** créer des PDF, des documents Word (`.docx`), des invitations d'agenda (`.ics`) et des fiches de contact (`.vcf`) ; modifier le texte d'un `.docx` ou remplir des modèles `{{placeholder}}` en conservant la mise en forme ; lire les commentaires Word et les modifications suivies ; comparer deux versions d'un document ou d'une feuille de calcul, avec un PDF annoté des différences en option.
- **Feuilles de calcul et données (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`) :** créer et modifier des classeurs `.xlsx` (formules, plusieurs feuilles, formats de nombre) et des fichiers CSV ; exécuter du SQL DuckDB en lecture seule sur des fichiers CSV, Excel, JSON et SQLite (`.sqlite`/`.db`) avec export direct en `.csv`/`.xlsx`/`.json` (jusqu'à 20 000 lignes) ; convertir entre JSON, YAML, TOML, XML, CSV et NDJSON.
- **Graphiques (`media.chart.make`) :** générer des graphiques Vega-Lite en PNG ou en SVG.
- **Archives (`documents.archive`) :** compresser et décompresser des fichiers `.zip` en toute sécurité, avec des limites contre les bombes zip et la traversée de chemins.
- **Transcription audio/vidéo (`media.transcribe`) :** transcrire des notes vocales, des réunions, des podcasts ou des vidéos (avec sous-titres `.srt`/`.vtt` en option).
- **Récupération web et de fichiers (`files.fetch`, `web.rss`, `web.transcript`) :** télécharger des fichiers publics (y compris des liens Google Drive, Dropbox, OneDrive et GitHub) jusqu'à 50 Mo directement dans la discussion ou la Bibliothèque ; analyser des flux RSS/Atom/podcast ; récupérer les transcriptions YouTube publiques.
- **Export vers la bureautique cloud (`files.export_to_app`) :** envoyer les fichiers générés directement vers Google Drive (avec conversion facultative en Google Docs/Sheets/Slides natifs), Microsoft OneDrive ou Dropbox connectés.

## Ce qui s'exécute dans un Chromium isolé (sidecar Gotenberg)

Les mises en page stylées s'exécutent dans le sidecar Gotenberg isolé du réseau (`PDF_RENDERER_URL`, aucun accès réseau sortant) :

- **HTML/CSS stylé → PDF ou image (`documents.render`) :** factures à votre image, CV, propositions, certificats, flyers, menus et cartes pour les réseaux sociaux, avec des images locales `media:`/`library:`.
- **Diagrammes et formules mathématiques (`media.diagram.make`) :** diagrammes Mermaid hors ligne (organigrammes, séquences, Gantt, ER, cartes mentales), formules mathématiques LaTeX avec KaTeX hors ligne, et SVG personnalisé → PNG.
- **Capture de pages web (`web.screenshot`) :** capturer des pages web publiques en PNG ou en PDF (via Cloudflare Browser Rendering lorsqu'il est configuré, ou à défaut via Gotenberg avec ressources intégrées et protection contre le SSRF).

## Ce qui s'exécute dans des conteneurs de tâches isolés

Les programmes natifs lourds s'exécutent dans des conteneurs gVisor à usage unique et sans réseau, détruits immédiatement après chaque tâche :

- **Bac à sable de code sans état (`code.run`) :** exécuter Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) ou Node.js 24 de `/work/in` vers `/work/out`.
- **Vidéo (`media.video.edit`) :** raccourcir, couper, compresser (CRF ou taille cible en Mo en deux passes), convertir (MP4, WebM, GIF), recadrer, faire pivoter, changer la vitesse, couper le son, extraire/remplacer l'audio, enchaîner des clips, incruster des sous-titres, découper en parties, filigraner, créer des diaporamas d'images et extraire des images fixes (ffmpeg).
- **Audio (`media.audio.edit`) :** raccourcir, convertir (MP3, M4A, WAV, OGG), normaliser le volume, fondu en entrée/sortie, changer la vitesse, enchaîner, mixer voix off et musique, supprimer les silences et découper (ffmpeg).
- **Inspection des médias et des EXIF (`media.probe`) :** inspecter les flux vidéo/audio (`ffprobe`) et les métadonnées d'appareil photo/EXIF (`exiftool`).
- **Suppression d'arrière-plan et lecture de codes-barres (`media.image.remove_bg`, `media.barcode.read`) :** détourages transparents hors ligne avec `rembg` (`u2netp`) et lecture de codes-barres multi-symbologies (`zbarimg`).
- **Conversion de documents et diagrammes (`documents.convert`, `media.diagram.make`) :** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc), et diagrammes Graphviz.
- **Sécurité, tableaux, images, OCR et compression des PDF (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`) :** chiffrement/déchiffrement AES-256 (`qpdf`), extraction structurée de tableaux avec export CSV/XLSX/JSON (`pdfplumber`), extraction des images intégrées (`pdfimages`), compression de PDF (Ghostscript), OCR (Tesseract ou LLM de vision), rendu de pages et véritable caviardage (Poppler).
- **Archives multi-formats et chiffrées (`documents.archive`) :** extraire des fichiers `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` et des archives protégées par mot de passe.
- **Photos HEIC et TIFF (`media.image.edit`) :** les photos HEIC d'iPhone et les photos TIFF sont converties automatiquement via `libheif`/ImageMagick.

## Auto-hébergement

Les outils du worker fonctionnent partout sans configuration supplémentaire. Définissez `PDF_RENDERER_URL=http://pdf:3000` sur le worker (inclus dans `docker-compose.yml`) pour activer le rendu Gotenberg et les diagrammes Mermaid/KaTeX hors ligne. Les conteneurs de tâches réutilisent l'image d'ordinateur sans écran et le superviseur ; définissez `FILE_JOBS=off` sur le superviseur pour les désactiver (les bots se rabattent alors sur `files.from_chat` + `shell.exec`).
