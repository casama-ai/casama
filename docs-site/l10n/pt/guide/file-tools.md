# Ferramentas de arquivos (sem precisar de computador)

Os bots do Casama podem criar, ler, editar, renderizar, consultar, fazer gráficos e diagramas, transcrever, comparar, converter, comprimir, aplicar OCR, ocultar informações e exportar arquivos direto no servidor, sem ligar um computador nem gastar horas de computador. Bots sem computador também podem usar todas essas ferramentas.

<ReelStrip :ids="['a4', 'e3']" />

## O que roda no worker e em APIs diretas (instantâneo)

- **Apresentações (`slides.make`, `slides.edit`):** criam apresentações de PowerPoint (`.pptx`) em widescreen com temas, layouts, tabelas e gráficos nativos, imagens e anotações do apresentador (com renderização opcional em PDF); inspecionam ou editam apresentações `.pptx`/`.potx` existentes no próprio arquivo (localizar e substituir, excluir, reordenar ou duplicar slides, trocar imagens, atualizar anotações).
- **Imagens (`media.image.look`, `media.image.edit`, `media.image.compose`):** cortar, redimensionar, girar, espelhar, converter (PNG, JPEG, WebP), comprimir até um tamanho de arquivo, remover metadados EXIF e de localização, ocultar regiões por privacidade (desfoque, pixelização ou tarja), fazer anotações, aplicar marca-d’água, sobrepor logotipos, ajustar proporções com margens, ajustar tons e montar colagens com várias imagens.
- **Códigos de barras e QR codes (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** gerar códigos de barras 1D e 2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) e ler QR codes.
- **Leitura de documentos (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), e-mail (`.eml`, `.msg`, com extração opcional de anexos), e-books (`.epub`), CSV, Markdown, HTML e texto simples.
- **PDFs (`documents.pdf`):** juntar PDFs e imagens, manter, reordenar ou remover páginas, girar, dividir, inspecionar ou preencher campos AcroForm e carimbar texto, marcas-d’água, números de página ou imagens de assinatura.
- **Criação e edição de documentos (`documents.make`, `documents.edit`, `documents.diff`):** criar PDF, Word (`.docx`), convites de agenda (`.ics`) e cartões de contato (`.vcf`); editar texto de `.docx` ou preencher modelos com `{{placeholder}}` mantendo a formatação; ler comentários e alterações controladas do Word; comparar duas versões de um documento ou planilha, com PDF opcional com as alterações marcadas.
- **Planilhas e dados (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** criar e editar pastas de trabalho `.xlsx` (fórmulas, várias planilhas, formatos de número) e arquivos CSV; rodar SQL do DuckDB somente leitura sobre CSV, Excel, JSON e SQLite (`.sqlite`/`.db`), com exportação direta para `.csv`/`.xlsx`/`.json` (até 20.000 linhas); converter entre JSON, YAML, TOML, XML, CSV e NDJSON.
- **Gráficos (`media.chart.make`):** renderizar gráficos Vega-Lite como PNG ou SVG.
- **Arquivos compactados (`documents.archive`):** compactar e descompactar arquivos `.zip` com segurança, com limites contra zip bombs e path traversal.
- **Transcrição de áudio e vídeo (`media.transcribe`):** transcrever mensagens de voz, reuniões, podcasts ou vídeos (com legendas `.srt`/`.vtt` opcionais).
- **Importação da web e de arquivos (`files.fetch`, `web.rss`, `web.transcript`):** baixar arquivos públicos (incluindo links do Google Drive, Dropbox, OneDrive e GitHub) de até 50 MB direto para o chat ou a Biblioteca; ler feeds RSS, Atom e de podcasts; buscar transcrições públicas do YouTube.
- **Exportação para escritório na nuvem (`files.export_to_app`):** enviar arquivos gerados direto para o Google Drive conectado (com conversão opcional para Google Docs, Sheets ou Slides nativos), o Microsoft OneDrive ou o Dropbox.

## O que roda no Chromium isolado (sidecar do Gotenberg)

Layouts com estilo rodam no sidecar do Gotenberg, isolado da rede (`PDF_RENDERER_URL`, sem nenhum acesso de saída à rede):

- **HTML/CSS com estilo → PDF ou imagem (`documents.render`):** faturas com a sua marca, currículos, propostas, certificados, folhetos, cardápios e cards para redes sociais com imagens locais `media:`/`library:`.
- **Diagramas e matemática (`media.diagram.make`):** diagramas Mermaid offline (fluxogramas, sequência, Gantt, ER, mapas mentais), matemática em LaTeX com KaTeX offline e SVG personalizado → PNG.
- **Captura de páginas (`web.screenshot`):** capturar páginas públicas como PNG ou PDF (pelo Cloudflare Browser Rendering quando configurado, ou pela alternativa do Gotenberg com recursos embutidos e proteção contra SSRF).

## O que roda em caixas de tarefa isoladas

Programas nativos pesados rodam em contêineres gVisor de uso único e sem rede, destruídos logo após cada tarefa:

- **Sandbox de código sem estado (`code.run`):** rodar Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) ou Node.js 24 sobre `/work/in` → `/work/out`.
- **Vídeo (`media.video.edit`):** aparar, cortar, comprimir (CRF ou alvo em MB com 2 passagens), converter (MP4, WebM, GIF), recortar, girar, mudar a velocidade, tirar o som, extrair ou substituir o áudio, juntar clipes, gravar legendas no vídeo, dividir em partes, aplicar marca-d’água, criar apresentações de imagens e extrair quadros (ffmpeg).
- **Áudio (`media.audio.edit`):** aparar, converter (MP3, M4A, WAV, OGG), normalizar o volume, fade in e fade out, mudar a velocidade, juntar, mixar narração com música, cortar silêncios e dividir (ffmpeg).
- **Inspeção de mídia e EXIF (`media.probe`):** inspecionar fluxos de vídeo e áudio (`ffprobe`) e metadados da câmera e EXIF (`exiftool`).
- **Remoção de fundo e leitura de códigos de barras (`media.image.remove_bg`, `media.barcode.read`):** recortes transparentes offline com `rembg` (`u2netp`) e leitura de códigos de barras de vários padrões (`zbarimg`).
- **Conversão de documentos e diagramas (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) e diagramas Graphviz.
- **Segurança, tabelas, imagens, OCR e compressão de PDF (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** criptografar e descriptografar com AES-256 (`qpdf`), extração estruturada de tabelas com exportação para CSV, XLSX ou JSON (`pdfplumber`), extração de imagens embutidas (`pdfimages`), compressão de PDF (Ghostscript), OCR (Tesseract ou um LLM de visão), renderização de páginas e ocultação real de conteúdo (Poppler).
- **Arquivos compactados de vários formatos e criptografados (`documents.archive`):** extrair `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` e arquivos protegidos por senha.
- **Fotos HEIC e TIFF (`media.image.edit`):** fotos HEIC do iPhone e TIFF são convertidas automaticamente com `libheif`/ImageMagick.

## Auto-hospedagem

As ferramentas do worker funcionam em qualquer lugar, sem configuração extra. Defina `PDF_RENDERER_URL=http://pdf:3000` no worker (incluído no `docker-compose.yml`) para ativar a renderização do Gotenberg e os diagramas Mermaid/KaTeX offline. As caixas de tarefa reutilizam a imagem de computador headless e o supervisor; defina `FILE_JOBS=off` no supervisor para desativá-las (os bots passam a usar `files.from_chat` + `shell.exec`).
