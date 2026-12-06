# Herramientas de archivos (sin necesidad de computadora)

Los bots de Casama pueden crear, leer, editar, renderizar, consultar, graficar, diagramar, transcribir, comparar, convertir, comprimir, aplicar OCR, censurar y exportar archivos directamente en el servidor, sin despertar una computadora ni usar horas de computadora. Los bots sin computadora también pueden usar todas estas herramientas.

<ReelStrip :ids="['a4', 'e3']" />

## Lo que se ejecuta en el worker y en las API directas (al instante)

- **Presentaciones (`slides.make`, `slides.edit`):** crear presentaciones de PowerPoint (`.pptx`) en formato panorámico con temas, diseños, tablas y gráficos nativos, imágenes y notas del orador (y, si quieres, renderizarlas en PDF); revisar o editar presentaciones `.pptx`/`.potx` existentes ahí mismo (buscar y reemplazar, eliminar, reordenar o duplicar diapositivas, reemplazar imágenes, actualizar notas).
- **Imágenes (`media.image.look`, `media.image.edit`, `media.image.compose`):** recortar, cambiar el tamaño, rotar, voltear, convertir (PNG, JPEG, WebP), comprimir hasta un tamaño de archivo objetivo, quitar los metadatos EXIF y de ubicación, censurar zonas por privacidad (desenfoque, pixelado, recuadro), anotar, poner marcas de agua, superponer logos, rellenar para ajustar proporciones, ajustar el tono y unir varias imágenes en collages.
- **Códigos de barras y QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** generar códigos de barras 1D y 2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) y leer códigos QR.
- **Lectura de documentos (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), correo (`.eml`, `.msg`, con extracción opcional de adjuntos), libros electrónicos (`.epub`), CSV, Markdown, HTML y texto plano.
- **PDF (`documents.pdf`):** combinar PDF e imágenes, conservar, reordenar o quitar páginas, rotar, dividir, revisar o completar campos AcroForm, y estampar texto, marcas de agua, números de página o imágenes de firma.
- **Creación y edición de documentos (`documents.make`, `documents.edit`, `documents.diff`):** crear PDF, Word (`.docx`), invitaciones de calendario (`.ics`) y tarjetas de contacto (`.vcf`); editar el texto de un `.docx` o completar plantillas con `{{placeholder}}` conservando el formato; leer comentarios y control de cambios de Word; comparar dos versiones de un documento o una hoja de cálculo, con un PDF opcional con los cambios marcados.
- **Hojas de cálculo y datos (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** crear y editar libros `.xlsx` (fórmulas, varias hojas, formatos de número) y archivos CSV; ejecutar SQL de DuckDB de solo lectura sobre CSV, Excel, JSON y SQLite (`.sqlite`/`.db`) con exportación directa a `.csv`/`.xlsx`/`.json` (hasta 20,000 filas); convertir entre JSON, YAML, TOML, XML, CSV y NDJSON.
- **Gráficos (`media.chart.make`):** renderizar gráficos de Vega-Lite como PNG o SVG.
- **Archivos comprimidos (`documents.archive`):** comprimir y descomprimir archivos `.zip` de forma segura, con límites contra bombas zip y recorrido de rutas.
- **Transcripción de audio y video (`media.transcribe`):** transcribir notas de voz, reuniones, pódcasts o videos (con subtítulos `.srt`/`.vtt` opcionales).
- **Ingesta de la web y de archivos (`files.fetch`, `web.rss`, `web.transcript`):** descargar archivos públicos (incluidos enlaces de Google Drive, Dropbox, OneDrive y GitHub) de hasta 50 MB directamente al chat o a la Biblioteca; leer feeds RSS, Atom y de pódcasts; obtener transcripciones públicas de YouTube.
- **Exportación a ofimática en la nube (`files.export_to_app`):** subir los archivos generados directamente a Google Drive (con conversión opcional a Google Docs, Sheets o Slides nativos), Microsoft OneDrive o Dropbox conectados.

## Lo que se ejecuta en Chromium aislado (sidecar de Gotenberg)

Los diseños con estilo se ejecutan en el sidecar de Gotenberg aislado de la red (`PDF_RENDERER_URL`, sin ningún acceso saliente a la red):

- **HTML/CSS con estilo → PDF o imagen (`documents.render`):** facturas con tu marca, currículums, propuestas, certificados, folletos, menús y tarjetas para redes sociales con imágenes locales `media:`/`library:`.
- **Diagramas y matemáticas (`media.diagram.make`):** diagramas de Mermaid sin conexión (diagramas de flujo, de secuencia, de Gantt, ER, mapas mentales), matemáticas en LaTeX con KaTeX sin conexión y SVG personalizado → PNG.
- **Captura de páginas web (`web.screenshot`):** capturar páginas web públicas como PNG o PDF (mediante Cloudflare Browser Rendering cuando está configurado, o con Gotenberg como alternativa, con recursos incrustados y protección contra SSRF).

## Lo que se ejecuta en contenedores de trabajo aislados

Los programas nativos pesados se ejecutan en contenedores gVisor de un solo uso y sin red, que se destruyen justo después de cada trabajo:

- **Sandbox de código sin estado (`code.run`):** ejecutar Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) o Node.js 24 sobre `/work/in` → `/work/out`.
- **Video (`media.video.edit`):** recortar, cortar, comprimir (CRF o MB objetivo en 2 pasadas), convertir (MP4, WebM, GIF), encuadrar, rotar, cambiar la velocidad, silenciar, extraer o reemplazar el audio, unir clips, incrustar subtítulos, dividir en partes, poner marcas de agua, presentaciones de imágenes y fotogramas fijos (ffmpeg).
- **Audio (`media.audio.edit`):** recortar, convertir (MP3, M4A, WAV, OGG), normalizar el volumen, fundidos de entrada y salida, cambiar la velocidad, unir, mezclar locución y música, recortar silencios y dividir (ffmpeg).
- **Inspección de medios y EXIF (`media.probe`):** revisar las pistas de video y audio (`ffprobe`) y los metadatos de cámara y EXIF (`exiftool`).
- **Eliminación de fondo y escaneo de códigos de barras (`media.image.remove_bg`, `media.barcode.read`):** recortes con transparencia sin conexión con `rembg` (`u2netp`) y escaneo de códigos de barras de varias simbologías (`zbarimg`).
- **Conversión de documentos y diagramas (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) y diagramas de Graphviz.
- **Seguridad, tablas, imágenes, OCR y compresión de PDF (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** cifrar y descifrar con AES-256 (`qpdf`), extraer tablas estructuradas con exportación a CSV, XLSX o JSON (`pdfplumber`), extraer imágenes incrustadas (`pdfimages`), comprimir PDF (Ghostscript), OCR (Tesseract o un LLM con visión), renderizar páginas y censurar de verdad (Poppler).
- **Archivos comprimidos de varios formatos y cifrados (`documents.archive`):** extraer `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` y archivos comprimidos protegidos con contraseña.
- **Fotos HEIC y TIFF (`media.image.edit`):** las fotos HEIC del iPhone y las TIFF se convierten automáticamente con `libheif`/ImageMagick.

## Autoalojamiento

Las herramientas del worker funcionan en todas partes sin configuración adicional. Configura `PDF_RENDERER_URL=http://pdf:3000` en el worker (incluido en `docker-compose.yml`) para habilitar el renderizado con Gotenberg y los diagramas de Mermaid y KaTeX sin conexión. Los contenedores de trabajo reutilizan la imagen de computadora sin escritorio y el supervisor; configura `FILE_JOBS=off` en el supervisor para desactivarlos (los bots recurren a `files.from_chat` + `shell.exec`).
