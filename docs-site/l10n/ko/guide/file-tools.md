# 파일 도구(컴퓨터 필요 없음)

Casama 봇은 컴퓨터를 깨우거나 컴퓨터 시간을 쓰지 않고, 서버에서 바로 파일을 만들고, 읽고, 편집하고, 렌더링하고, 쿼리하고, 차트와 다이어그램을 만들고, 받아쓰고, 비교하고, 변환하고, 압축하고, OCR하고, 가리고, 내보낼 수 있어요. 컴퓨터가 없는 봇도 이 도구를 모두 쓸 수 있어요.

<ReelStrip :ids="['a4', 'e3']" />

## 워커와 직접 API에서 실행되는 것(즉시)

- **프레젠테이션(`slides.make`, `slides.edit`):** 테마, 레이아웃, 네이티브 표/차트, 이미지, 발표자 노트가 있는 와이드스크린 PowerPoint(`.pptx`) 덱을 만들고(선택적으로 PDF 렌더링 포함), 기존 `.pptx`/`.potx` 덱을 그 자리에서 살펴보거나 편집해요(찾기/바꾸기, 슬라이드 삭제/순서 변경/복제, 이미지 교체, 노트 업데이트).
- **사진(`media.image.look`, `media.image.edit`, `media.image.compose`):** 자르기, 크기 조정, 회전, 뒤집기, 변환(PNG, JPEG, WebP), 목표 파일 크기로 압축, EXIF/위치 메타데이터 제거, 개인정보 영역 가리기(흐림/모자이크/상자), 주석, 워터마크, 로고 오버레이, 화면 비율 여백 추가, 색조 조정, 여러 이미지 콜라주 만들기.
- **바코드와 QR 코드(`media.barcode.make`, `media.qr.make`, `media.qr.read`):** 1D/2D 바코드(Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR)를 만들고 QR 코드를 읽어요.
- **문서 읽기(`documents.read`):** PDF, Word(`.docx`), Excel(`.xlsx`), PowerPoint(`.pptx`), 이메일(`.eml`, `.msg`, 선택적으로 첨부 파일 추출), 전자책(`.epub`), CSV, Markdown, HTML, 일반 텍스트.
- **PDF(`documents.pdf`):** PDF와 이미지 합치기, 페이지 유지/순서 변경/삭제, 회전, 분할, AcroForm 필드 살펴보기 또는 채우기, 텍스트, 워터마크, 페이지 번호, 서명 이미지 찍기.
- **문서 만들기와 편집(`documents.make`, `documents.edit`, `documents.diff`):** PDF, Word(`.docx`), 캘린더 초대(`.ics`), 연락처 카드(`.vcf`)를 만들고, 서식을 유지하면서 `.docx` 텍스트를 편집하거나 `{{placeholder}}` 템플릿을 채우고, Word 댓글과 변경 내용 추적을 읽고, 문서나 스프레드시트의 두 버전을 비교해요(선택적으로 변경 표시 PDF 포함).
- **스프레드시트와 데이터(`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** `.xlsx` 통합 문서(수식, 여러 시트, 숫자 서식)와 CSV 파일을 만들고 편집하고, CSV, Excel, JSON, SQLite(`.sqlite`/`.db`)에 대해 읽기 전용 DuckDB SQL을 실행해 `.csv`/`.xlsx`/`.json`으로 바로 내보내고(최대 20,000행), JSON, YAML, TOML, XML, CSV, NDJSON 사이를 변환해요.
- **차트(`media.chart.make`):** Vega-Lite 차트를 PNG나 SVG로 렌더링해요.
- **압축 파일(`documents.archive`):** 압축 폭탄과 경로 탐색 제한을 두고 `.zip` 파일을 안전하게 압축하고 풀어요.
- **오디오/비디오 받아쓰기(`media.transcribe`):** 음성 메모, 회의, 팟캐스트, 동영상을 받아써요(선택적으로 `.srt`/`.vtt` 자막 포함).
- **웹과 파일 가져오기(`files.fetch`, `web.rss`, `web.transcript`):** 공개 파일(Google Drive, Dropbox, OneDrive, GitHub 링크 포함)을 최대 50 MB까지 채팅/라이브러리로 바로 다운로드하고, RSS/Atom/팟캐스트 피드를 파싱하고, 공개 YouTube 자막을 가져와요.
- **클라우드 오피스 내보내기(`files.export_to_app`):** 만든 파일을 연결된 Google Drive(선택적으로 Google Docs/Sheets/Slides 형식으로 변환), Microsoft OneDrive, Dropbox에 바로 업로드해요.

## 격리된 Chromium(Gotenberg 사이드카)에서 실행되는 것

스타일이 적용된 레이아웃은 네트워크가 격리된 Gotenberg 사이드카(`PDF_RENDERER_URL`, 외부 네트워크 접근 없음)에서 실행돼요:

- **스타일이 적용된 HTML/CSS → PDF 또는 이미지(`documents.render`):** 로컬 `media:`/`library:` 이미지를 쓰는 브랜드 인보이스, 이력서, 제안서, 증명서, 전단지, 메뉴, 소셜 카드.
- **다이어그램과 수식(`media.diagram.make`):** 오프라인 Mermaid 다이어그램(순서도, 시퀀스, 간트, ER, 마인드맵), 오프라인 KaTeX LaTeX 수식, 사용자 지정 SVG → PNG.
- **웹 페이지 캡처(`web.screenshot`):** 공개 웹 페이지를 PNG나 PDF로 캡처해요(설정되어 있으면 Cloudflare Browser Rendering으로, 아니면 SSRF에 안전하게 자원을 인라인으로 넣는 Gotenberg 대체 방식으로).

## 격리된 작업 상자에서 실행되는 것

무거운 네이티브 프로그램은 작업마다 바로 폐기되는 일회용, 네트워크 없는 gVisor 컨테이너에서 실행돼요:

- **상태 없는 코드 샌드박스(`code.run`):** `/work/in` → `/work/out`을 대상으로 Python 3(`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`)이나 Node.js 24를 실행해요.
- **동영상(`media.video.edit`):** 트리밍, 자르기, 압축(CRF 또는 2패스 목표 MB), 변환(MP4, WebM, GIF), 크롭, 회전, 속도, 음소거, 오디오 추출/교체, 클립 이어 붙이기, 자막 입히기, 여러 부분으로 분할, 워터마크, 이미지 슬라이드쇼, 정지 프레임(ffmpeg).
- **오디오(`media.audio.edit`):** 트리밍, 변환(MP3, M4A, WAV, OGG), 음량 정규화, 페이드 인/아웃, 속도, 이어 붙이기, 내레이션+음악 믹스, 무음 제거, 분할(ffmpeg).
- **미디어와 EXIF 살펴보기(`media.probe`):** 동영상/오디오 스트림(`ffprobe`)과 카메라/EXIF 메타데이터(`exiftool`)를 살펴봐요.
- **배경 제거와 바코드 스캔(`media.image.remove_bg`, `media.barcode.read`):** 오프라인 `rembg`(`u2netp`)로 투명한 누끼를 만들고, 여러 형식의 바코드를 스캔해요(`zbarimg`).
- **문서 변환과 다이어그램(`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB(LibreOffice, pandoc), Graphviz 다이어그램.
- **PDF 보안, 표, 이미지, OCR, 압축(`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** AES-256 암호화/복호화(`qpdf`), CSV/XLSX/JSON으로 내보내는 구조화된 표 추출(`pdfplumber`), 내장 이미지 추출(`pdfimages`), PDF 압축(Ghostscript), OCR(Tesseract 또는 Vision LLM), 페이지 렌더링, 실제 내용 삭제 가리기(Poppler).
- **여러 형식과 암호화된 압축 파일(`documents.archive`):** `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2`, 비밀번호로 보호된 압축 파일을 풀어요.
- **HEIC와 TIFF 사진(`media.image.edit`):** iPhone HEIC와 TIFF 사진은 `libheif`/ImageMagick으로 자동 변환돼요.

## 자체 호스팅

워커 도구는 추가 설정 없이 어디서나 작동해요. Gotenberg 렌더링과 오프라인 Mermaid/KaTeX 다이어그램을 켜려면 워커에 `PDF_RENDERER_URL=http://pdf:3000`을 설정하세요(`docker-compose.yml`에 포함되어 있어요). 작업 상자는 헤드리스 컴퓨터 이미지와 supervisor를 재사용해요. 끄려면 supervisor에 `FILE_JOBS=off`를 설정하세요(봇은 `files.from_chat` + `shell.exec`로 대신 처리해요).
