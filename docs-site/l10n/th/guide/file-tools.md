# เครื่องมือไฟล์ (ไม่ต้องใช้คอมพิวเตอร์)

บอต Casama สร้าง อ่าน แก้ไข เรนเดอร์ สืบค้น สร้างแผนภูมิ สร้างไดอะแกรม ถอดเสียง เปรียบเทียบ แปลง บีบอัด OCR ลบข้อมูลสำคัญ และส่งออกไฟล์ได้โดยตรงบนเซิร์ฟเวอร์ โดยไม่ต้องปลุกคอมพิวเตอร์และไม่เสียชั่วโมงคอมพิวเตอร์ บอตที่ไม่มีคอมพิวเตอร์ก็ใช้เครื่องมือเหล่านี้ได้ทั้งหมด

<ReelStrip :ids="['a4', 'e3']" />

## สิ่งที่ทำงานใน worker และ API โดยตรง (ทันที)

- **งานนำเสนอ (`slides.make`, `slides.edit`):** สร้างสไลด์ PowerPoint (`.pptx`) แบบจอกว้างพร้อมธีม เลย์เอาต์ ตารางและแผนภูมิแบบเนทีฟ รูปภาพ และบันทึกของผู้พูด (เลือกเรนเดอร์เป็น PDF ได้) ตรวจสอบหรือแก้ไขสไลด์ `.pptx`/`.potx` ที่มีอยู่ได้ทันที (ค้นหาและแทนที่ ลบ จัดลำดับใหม่ ทำซ้ำสไลด์ เปลี่ยนรูปภาพ อัปเดตบันทึก)
- **รูปภาพ (`media.image.look`, `media.image.edit`, `media.image.compose`):** ครอป ปรับขนาด หมุน พลิก แปลงไฟล์ (PNG, JPEG, WebP) บีบอัดให้ได้ขนาดไฟล์ที่ต้องการ ลบเมตาดาตา EXIF/ตำแหน่ง ปกปิดบริเวณเพื่อความเป็นส่วนตัว (เบลอ/พิกเซล/กล่องทึบ) ใส่คำอธิบายประกอบ ลายน้ำ และโลโก้ เติมขอบให้ได้สัดส่วน ปรับโทนสี และต่อภาพหลายภาพเป็นคอลลาจ
- **บาร์โค้ดและ QR code (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** สร้างบาร์โค้ด 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) และอ่าน QR code
- **อ่านเอกสาร (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), อีเมล (`.eml`, `.msg` ดึงไฟล์แนบได้ถ้าต้องการ), อีบุ๊ก (`.epub`), CSV, Markdown, HTML และข้อความล้วน
- **PDF (`documents.pdf`):** รวม PDF และรูปภาพ เก็บ จัดลำดับใหม่ หรือลบหน้า หมุน แยกไฟล์ ตรวจสอบหรือกรอกช่อง AcroForm และประทับข้อความ ลายน้ำ เลขหน้า หรือรูปลายเซ็น
- **สร้างและแก้ไขเอกสาร (`documents.make`, `documents.edit`, `documents.diff`):** สร้าง PDF, Word (`.docx`), คำเชิญปฏิทิน (`.ics`) และนามบัตรติดต่อ (`.vcf`) แก้ข้อความใน `.docx` หรือกรอกเทมเพลต `{{placeholder}}` โดยคงรูปแบบเดิม อ่านความคิดเห็นและการติดตามการเปลี่ยนแปลงใน Word เปรียบเทียบเอกสารหรือสเปรดชีตสองเวอร์ชัน พร้อมออก PDF แบบมาร์กส่วนที่แก้ไขได้ถ้าต้องการ
- **สเปรดชีตและข้อมูล (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** สร้างและแก้ไขเวิร์กบุ๊ก `.xlsx` (สูตร หลายชีต รูปแบบตัวเลข) และไฟล์ CSV รัน SQL ของ DuckDB แบบอ่านอย่างเดียวกับ CSV, Excel, JSON และ SQLite (`.sqlite`/`.db`) พร้อมส่งออกเป็น `.csv`/`.xlsx`/`.json` โดยตรง (สูงสุด 20,000 แถว) และแปลงระหว่าง JSON, YAML, TOML, XML, CSV และ NDJSON
- **แผนภูมิ (`media.chart.make`):** เรนเดอร์แผนภูมิ Vega-Lite เป็น PNG หรือ SVG
- **ไฟล์บีบอัด (`documents.archive`):** บีบอัดและแตกไฟล์ `.zip` อย่างปลอดภัย โดยมีขีดจำกัดป้องกัน zip bomb และ path traversal
- **ถอดเสียงจากเสียงและวิดีโอ (`media.transcribe`):** ถอดเสียงจากบันทึกเสียง การประชุม พอดแคสต์ หรือวิดีโอ (สร้างคำบรรยาย `.srt`/`.vtt` ได้ถ้าต้องการ)
- **ดึงข้อมูลจากเว็บและไฟล์ (`files.fetch`, `web.rss`, `web.transcript`):** ดาวน์โหลดไฟล์สาธารณะ (รวมลิงก์ Google Drive, Dropbox, OneDrive และ GitHub) ขนาดไม่เกิน 50 MB เข้าแชทหรือคลังโดยตรง อ่านฟีด RSS/Atom/พอดแคสต์ และดึงทรานสคริปต์ YouTube สาธารณะ
- **ส่งออกไปยังออฟฟิศบนคลาวด์ (`files.export_to_app`):** อัปโหลดไฟล์ที่สร้างขึ้นไปยัง Google Drive ที่เชื่อมต่อไว้โดยตรง (แปลงเป็น Google Docs/Sheets/Slides ได้ถ้าต้องการ) Microsoft OneDrive หรือ Dropbox

## สิ่งที่ทำงานใน Chromium แบบแยกส่วน (Gotenberg sidecar)

เลย์เอาต์ที่จัดสไตล์ทำงานใน Gotenberg sidecar ที่แยกจากเครือข่าย (`PDF_RENDERER_URL` ไม่มีการเชื่อมต่อเครือข่ายขาออกเลย):

- **HTML/CSS แบบจัดสไตล์ → PDF หรือรูปภาพ (`documents.render`):** ใบแจ้งหนี้ เรซูเม่ ข้อเสนอ ใบรับรอง แผ่นพับ เมนู และการ์ดโซเชียลตามแบรนด์ พร้อมรูปภาพในเครื่องผ่าน `media:`/`library:`
- **ไดอะแกรมและคณิตศาสตร์ (`media.diagram.make`):** ไดอะแกรม Mermaid แบบออฟไลน์ (ผังงาน sequence, Gantt, ER, mindmap) สูตรคณิตศาสตร์ KaTeX LaTeX แบบออฟไลน์ และ SVG แบบกำหนดเอง → PNG
- **จับภาพหน้าเว็บ (`web.screenshot`):** จับภาพหน้าเว็บสาธารณะเป็น PNG หรือ PDF (ผ่าน Cloudflare Browser Rendering เมื่อตั้งค่าไว้ หรือใช้ Gotenberg สำรองที่ฝังทรัพยากรไว้และป้องกัน SSRF)

## สิ่งที่ทำงานใน job box แบบแยกส่วน

โปรแกรมเนทีฟตัวหนักทำงานใน container gVisor แบบใช้ครั้งเดียวและไม่มีเครือข่าย ระบบจะทำลายทิ้งทันทีหลังจบแต่ละงาน:

- **แซนด์บ็อกซ์รันโค้ดแบบไม่เก็บสถานะ (`code.run`):** รัน Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) หรือ Node.js 24 โดยอ่านจาก `/work/in` → `/work/out`
- **วิดีโอ (`media.video.edit`):** ตัดต่อ ตัดคลิป บีบอัด (CRF หรือขนาดเป้าหมาย MB แบบ 2-pass) แปลงไฟล์ (MP4, WebM, GIF) ครอป หมุน ปรับความเร็ว ปิดเสียง แยกหรือแทนที่เสียง ต่อคลิป ฝังคำบรรยาย แบ่งเป็นส่วน ใส่ลายน้ำ ทำสไลด์โชว์จากรูปภาพ และดึงภาพนิ่ง (ffmpeg)
- **เสียง (`media.audio.edit`):** ตัด แปลงไฟล์ (MP3, M4A, WAV, OGG) ปรับระดับความดังให้สม่ำเสมอ เฟดเข้าและออก ปรับความเร็ว ต่อไฟล์ มิกซ์เสียงพากย์กับเพลง ตัดช่วงเงียบ และแบ่งไฟล์ (ffmpeg)
- **ตรวจสอบสื่อและ EXIF (`media.probe`):** ตรวจสอบสตรีมวิดีโอและเสียง (`ffprobe`) รวมถึงเมตาดาตากล้องและ EXIF (`exiftool`)
- **ลบพื้นหลังและสแกนบาร์โค้ด (`media.image.remove_bg`, `media.barcode.read`):** ตัดพื้นหลังให้โปร่งใสแบบออฟไลน์ด้วย `rembg` (`u2netp`) และสแกนบาร์โค้ดได้หลายระบบ (`zbarimg`)
- **แปลงเอกสารและไดอะแกรม (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc) และไดอะแกรม Graphviz
- **ความปลอดภัยของ PDF ตาราง รูปภาพ OCR และการบีบอัด (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** เข้ารหัสและถอดรหัส AES-256 (`qpdf`) ดึงตารางแบบมีโครงสร้างพร้อมส่งออก CSV/XLSX/JSON (`pdfplumber`) ดึงรูปภาพที่ฝังอยู่ (`pdfimages`) บีบอัด PDF (Ghostscript) OCR (Tesseract หรือ Vision LLM) เรนเดอร์หน้า และลบข้อมูลแบบถาวรจริง (Poppler)
- **ไฟล์บีบอัดหลายรูปแบบและแบบเข้ารหัส (`documents.archive`):** แตกไฟล์ `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` และไฟล์ที่ป้องกันด้วยรหัสผ่าน
- **รูปถ่าย HEIC และ TIFF (`media.image.edit`):** รูปถ่าย HEIC จาก iPhone และ TIFF จะแปลงให้อัตโนมัติผ่าน `libheif`/ImageMagick

## การโฮสต์เอง

เครื่องมือของ worker ใช้ได้ทุกที่โดยไม่ต้องตั้งค่าเพิ่ม ตั้งค่า `PDF_RENDERER_URL=http://pdf:3000` บน worker (มีอยู่แล้วใน `docker-compose.yml`) เพื่อเปิดการเรนเดอร์ด้วย Gotenberg และไดอะแกรม Mermaid/KaTeX แบบออฟไลน์ job box ใช้อิมเมจคอมพิวเตอร์แบบไม่มีเดสก์ท็อปและ supervisor ร่วมกัน ตั้ง `FILE_JOBS=off` บน supervisor เพื่อปิด (บอตจะถอยไปใช้ `files.from_chat` + `shell.exec`)
