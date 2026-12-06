# 檔案工具（不需要電腦）

Casama 機器人可以直接在伺服器上建立、讀取、編輯、算繪、查詢、製作圖表、繪製圖解、轉錄、比較、轉換、壓縮、OCR、遮蔽及匯出檔案，不需要喚醒電腦，也不會使用電腦時數。沒有電腦的機器人也可以使用所有這些工具。

<ReelStrip :ids="['a4', 'e3']" />

## 在 worker 和直接 API 中執行的工具（即時）

- **簡報檔（`slides.make`、`slides.edit`）：** 建立寬螢幕 PowerPoint（`.pptx`）簡報檔，支援主題、版面配置、原生表格／圖表、圖片和演講者備忘稿（也可以選擇輸出為 PDF）；直接檢查或編輯現有的 `.pptx`/`.potx` 簡報檔（尋找／取代、刪除／重新排序／複製投影片、取代圖片、更新備忘稿）。
- **圖片（`media.image.look`、`media.image.edit`、`media.image.compose`）：** 裁切、調整大小、旋轉、翻轉、轉換格式（PNG、JPEG、WebP）、壓縮到目標檔案大小、移除 EXIF／位置中繼資料、為保護隱私遮蔽區域（模糊／馬賽克／方塊）、加上註解、加上浮水印、疊加標誌、補邊以符合長寬比、調整色調，以及拼接多張圖片的拼貼。
- **條碼與 QR code（`media.barcode.make`、`media.qr.make`、`media.qr.read`）：** 產生一維／二維條碼（Code128、EAN-13、UPC-A、PDF417、DataMatrix、Aztec、QR）以及讀取 QR code。
- **讀取文件（`documents.read`）：** PDF、Word（`.docx`）、Excel（`.xlsx`）、PowerPoint（`.pptx`）、電子郵件（`.eml`、`.msg`，可選擇擷取附件）、電子書（`.epub`）、CSV、Markdown、HTML 和純文字。
- **PDF（`documents.pdf`）：** 合併 PDF 和圖片、保留／重新排序／刪除頁面、旋轉、分割、檢查或填寫 AcroForm 欄位，以及加蓋文字、浮水印、頁碼或簽名圖片。
- **建立與編輯文件（`documents.make`、`documents.edit`、`documents.diff`）：** 製作 PDF、Word（`.docx`）、行事曆邀請（`.ics`）和聯絡人名片（`.vcf`）；在保留格式的情況下編輯 `.docx` 文字或填寫 `{{placeholder}}` 範本；讀取 Word 註解和追蹤修訂；比較文件或試算表的兩個版本，並可選擇產生標示修訂的 PDF。
- **試算表與資料（`sheets.make`、`sheets.edit`、`data.query`、`data.transform`）：** 建立和編輯 `.xlsx` 活頁簿（公式、多個工作表、數字格式）和 CSV 檔案；對 CSV、Excel、JSON 和 SQLite（`.sqlite`/`.db`）執行唯讀的 DuckDB SQL，並可直接匯出為 `.csv`/`.xlsx`/`.json`（最多 20,000 列）；在 JSON、YAML、TOML、XML、CSV 和 NDJSON 之間轉換。
- **圖表（`media.chart.make`）：** 把 Vega-Lite 圖表算繪為 PNG 或 SVG。
- **壓縮檔（`documents.archive`）：** 安全地壓縮和解壓縮 `.zip` 檔案，並設有 zip 炸彈和路徑穿越防護限制。
- **音訊／影片轉錄（`media.transcribe`）：** 轉錄語音備忘錄、會議、Podcast 或影片（可選擇產生 `.srt`/`.vtt` 字幕）。
- **網頁與檔案匯入（`files.fetch`、`web.rss`、`web.transcript`）：** 把最大 50 MB 的公開檔案（包括 Google 雲端硬碟、Dropbox、OneDrive 和 GitHub 連結）直接下載到聊天／內容庫；解析 RSS／Atom／Podcast 訂閱來源；擷取公開的 YouTube 逐字稿。
- **雲端辦公室匯出（`files.export_to_app`）：** 把產生的檔案直接上傳到已連接的 Google 雲端硬碟（可選擇轉換為原生的 Google 文件／試算表／簡報）、Microsoft OneDrive 或 Dropbox。

## 在隔離的 Chromium 中執行的工具（Gotenberg sidecar）

有樣式的版面會在網路隔離的 Gotenberg sidecar 中執行（`PDF_RENDERER_URL`，完全沒有對外網路存取）：

- **有樣式的 HTML/CSS → PDF 或圖片（`documents.render`）：** 使用本機 `media:`/`library:` 圖片製作品牌發票、履歷、提案、證書、傳單、菜單和社群卡片。
- **圖解與數學式（`media.diagram.make`）：** 離線 Mermaid 圖解（流程圖、循序圖、甘特圖、ER 圖、心智圖）、離線 KaTeX LaTeX 數學式，以及自訂 SVG → PNG。
- **網頁擷取（`web.screenshot`）：** 把公開網頁擷取為 PNG 或 PDF（已設定時透過 Cloudflare Browser Rendering，否則使用內嵌資源、防範 SSRF 的 Gotenberg 備援方案）。

## 在隔離的工作容器中執行的工具

大型原生程式會在一次性、無網路的 gVisor 容器中執行，每項工作完成後容器會立即銷毀：

- **無狀態程式碼沙箱（`code.run`）：** 以 `/work/in` → `/work/out` 執行 Python 3（`pandas`、`numpy`、`scipy`、`matplotlib`、`openpyxl`、`python-docx`、`python-pptx`、`pdfplumber`、`pypdf`、`Pillow`、`beautifulsoup4`、`reportlab`）或 Node.js 24。
- **影片（`media.video.edit`）：** 修剪、剪接、壓縮（CRF 或以 2-pass 壓縮到目標 MB）、轉換格式（MP4、WebM、GIF）、裁切、旋轉、變速、靜音、擷取／取代音訊、串接片段、燒錄字幕、分割成多段、加上浮水印、圖片幻燈片，以及擷取靜態畫面（ffmpeg）。
- **音訊（`media.audio.edit`）：** 修剪、轉換格式（MP3、M4A、WAV、OGG）、音量標準化、淡入／淡出、變速、串接、旁白與音樂混音、修剪靜音片段，以及分割（ffmpeg）。
- **媒體與 EXIF 檢查（`media.probe`）：** 檢查影片／音訊串流（`ffprobe`）以及相機／EXIF 中繼資料（`exiftool`）。
- **去背與條碼掃描（`media.image.remove_bg`、`media.barcode.read`）：** 離線 `rembg`（`u2netp`）透明去背，以及多種條碼格式掃描（`zbarimg`）。
- **文件轉換與圖解（`documents.convert`、`media.diagram.make`）：** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF、Markdown/HTML ↔ Word/EPUB（LibreOffice、pandoc），以及 Graphviz 圖解。
- **PDF 安全性、表格、圖片、OCR 與壓縮（`documents.pdf`、`documents.compress`、`documents.ocr`、`documents.pdf_images`、`documents.redact`）：** AES-256 加密／解密（`qpdf`）、結構化表格擷取並匯出為 CSV/XLSX/JSON（`pdfplumber`）、內嵌圖片擷取（`pdfimages`）、PDF 壓縮（Ghostscript）、OCR（Tesseract 或 Vision LLM）、頁面算繪，以及真正的內容遮蔽（Poppler）。
- **多格式與加密壓縮檔（`documents.archive`）：** 解壓縮 `.tar.gz`、`.tgz`、`.gz`、`.7z`、`.rar`、`.tar.xz`、`.tar.zst`、`.bz2` 以及受密碼保護的壓縮檔。
- **HEIC 與 TIFF 照片（`media.image.edit`）：** iPhone 的 HEIC 和 TIFF 照片會透過 `libheif`/ImageMagick 自動轉換。

## 自行架設

Worker 工具在任何地方都能使用，不需要額外設定。在 worker 上設定 `PDF_RENDERER_URL=http://pdf:3000`（已包含在 `docker-compose.yml` 中），即可啟用 Gotenberg 算繪以及離線 Mermaid/KaTeX 圖解。工作容器會重複使用無頭電腦映像檔和 supervisor；在 supervisor 上設定 `FILE_JOBS=off` 即可停用它們（機器人會改用 `files.from_chat` + `shell.exec`）。
