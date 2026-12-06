# 文件工具（无需电脑）

Casama 机器人可以直接在服务器上创建、读取、编辑、渲染、查询、制作图表、绘制图示、转录、比较、转换、压缩、OCR 识别、涂黑和导出文件，无需唤醒电脑，也不消耗电脑时长。没有电脑的机器人也能使用所有这些工具。

<ReelStrip :ids="['a4', 'e3']" />

## 在 worker 和直接 API 中运行的工具（即时）

- **演示文稿（`slides.make`、`slides.edit`）**：构建宽屏 PowerPoint（`.pptx`）演示文稿，支持主题、版式、原生表格/图表、图片和演讲者备注（还可选择渲染为 PDF）；就地检查或编辑现有的 `.pptx`/`.potx` 演示文稿（查找/替换、删除/重新排序/复制幻灯片、替换图片、更新备注）。
- **图片（`media.image.look`、`media.image.edit`、`media.image.compose`）**：裁剪、调整大小、旋转、翻转、转换（PNG、JPEG、WebP）、压缩到目标文件大小、去除 EXIF/位置元数据、对区域进行隐私遮挡（模糊/像素化/方块）、标注、加水印、叠加徽标、填充宽高比、调整色调，以及拼接多图拼贴。
- **条形码和二维码（`media.barcode.make`、`media.qr.make`、`media.qr.read`）**：生成一维/二维条形码（Code128、EAN-13、UPC-A、PDF417、DataMatrix、Aztec、QR），以及读取二维码。
- **读取文档（`documents.read`）**：PDF、Word（`.docx`）、Excel（`.xlsx`）、PowerPoint（`.pptx`）、电子邮件（`.eml`、`.msg`，可选提取附件）、电子书（`.epub`）、CSV、Markdown、HTML 和纯文本。
- **PDF（`documents.pdf`）**：合并 PDF 和图片，保留/重新排序/删除页面，旋转，拆分，检查或填写 AcroForm 字段，以及加盖文字、水印、页码或签名图片。
- **创建和编辑文档（`documents.make`、`documents.edit`、`documents.diff`）**：制作 PDF、Word（`.docx`）、日历邀请（`.ics`）和联系人名片（`.vcf`）；在保留格式的同时编辑 `.docx` 文本或填写 `{{placeholder}}` 模板；读取 Word 批注和修订记录；比较文档或电子表格的两个版本，并可选生成带修订标记的 PDF。
- **电子表格和数据（`sheets.make`、`sheets.edit`、`data.query`、`data.transform`）**：创建和编辑 `.xlsx` 工作簿（公式、多个工作表、数字格式）和 CSV 文件；对 CSV、Excel、JSON 和 SQLite（`.sqlite`/`.db`）运行只读 DuckDB SQL，并直接导出为 `.csv`/`.xlsx`/`.json`（最多 20,000 行）；在 JSON、YAML、TOML、XML、CSV 和 NDJSON 之间转换。
- **图表（`media.chart.make`）**：把 Vega-Lite 图表渲染为 PNG 或 SVG。
- **压缩包（`documents.archive`）**：安全地压缩和解压 `.zip` 文件，带有 zip 炸弹和路径穿越限制。
- **音视频转录（`media.transcribe`）**：转录语音消息、会议、播客或视频（可选生成 `.srt`/`.vtt` 字幕）。
- **网页和文件获取（`files.fetch`、`web.rss`、`web.transcript`）**：把最大 50 MB 的公开文件（包括 Google Drive、Dropbox、OneDrive 和 GitHub 链接）直接下载到聊天/资料库；解析 RSS/Atom/播客订阅源；获取公开的 YouTube 字幕。
- **云端办公导出（`files.export_to_app`）**：把生成的文件直接上传到已连接的 Google Drive（可选转换为原生 Google 文档/表格/幻灯片）、Microsoft OneDrive 或 Dropbox。

## 在隔离的 Chromium 中运行的工具（Gotenberg sidecar）

带样式的版面在网络隔离的 Gotenberg sidecar（`PDF_RENDERER_URL`，完全没有出站网络访问）中运行：

- **带样式的 HTML/CSS → PDF 或图片（`documents.render`）**：使用本地 `media:`/`library:` 图片制作带品牌的发票、简历、提案、证书、传单、菜单和社交卡片。
- **图示和数学公式（`media.diagram.make`）**：离线 Mermaid 图示（流程图、时序图、甘特图、ER 图、思维导图）、离线 KaTeX LaTeX 数学公式，以及自定义 SVG → PNG。
- **网页截图（`web.screenshot`）**：把公开网页截取为 PNG 或 PDF（已配置时通过 Cloudflare Browser Rendering，否则使用防 SSRF、内联资源的 Gotenberg 作为后备）。

## 在隔离任务盒中运行的工具

较重的原生程序在一次性、无网络的 gVisor 容器中运行，每个任务结束后容器会立即销毁：

- **无状态代码沙盒（`code.run`）**：运行 Python 3（`pandas`、`numpy`、`scipy`、`matplotlib`、`openpyxl`、`python-docx`、`python-pptx`、`pdfplumber`、`pypdf`、`Pillow`、`beautifulsoup4`、`reportlab`）或 Node.js 24，处理 `/work/in` → `/work/out`。
- **视频（`media.video.edit`）**：剪辑、裁切、压缩（CRF 或两遍编码目标 MB）、转换（MP4、WebM、GIF）、裁剪画面、旋转、变速、静音、提取/替换音频、拼接片段、烧录字幕、分割成多段、加水印、图片幻灯片，以及静帧（ffmpeg）。
- **音频（`media.audio.edit`）**：剪辑、转换（MP3、M4A、WAV、OGG）、响度标准化、淡入/淡出、变速、拼接、旁白与音乐混音、去除静音，以及分割（ffmpeg）。
- **媒体和 EXIF 检查（`media.probe`）**：检查视频/音频流（`ffprobe`）和相机/EXIF 元数据（`exiftool`）。
- **背景移除和条形码扫描（`media.image.remove_bg`、`media.barcode.read`）**：离线 `rembg`（`u2netp`）透明抠图，以及多码制条形码扫描（`zbarimg`）。
- **文档转换和图示（`documents.convert`、`media.diagram.make`）**：Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF、Markdown/HTML ↔ Word/EPUB（LibreOffice、pandoc），以及 Graphviz 图示。
- **PDF 安全、表格、图片、OCR 和压缩（`documents.pdf`、`documents.compress`、`documents.ocr`、`documents.pdf_images`、`documents.redact`）**：AES-256 加密/解密（`qpdf`）、结构化表格提取并导出为 CSV/XLSX/JSON（`pdfplumber`）、内嵌图片提取（`pdfimages`）、PDF 压缩（Ghostscript）、OCR（Tesseract 或 Vision LLM）、页面渲染，以及真正的涂黑（Poppler）。
- **多格式和加密压缩包（`documents.archive`）**：解压 `.tar.gz`、`.tgz`、`.gz`、`.7z`、`.rar`、`.tar.xz`、`.tar.zst`、`.bz2` 以及受密码保护的压缩包。
- **HEIC 和 TIFF 照片（`media.image.edit`）**：iPhone 的 HEIC 和 TIFF 照片会通过 `libheif`/ImageMagick 自动转换。

## 自托管

Worker 工具在任何地方都可用，无需额外设置。在 worker 上设置 `PDF_RENDERER_URL=http://pdf:3000`（已包含在 `docker-compose.yml` 中）即可启用 Gotenberg 渲染和离线 Mermaid/KaTeX 图示。任务盒复用无桌面电脑镜像和 supervisor；在 supervisor 上设置 `FILE_JOBS=off` 即可禁用它们（机器人会退回使用 `files.from_chat` + `shell.exec`）。
