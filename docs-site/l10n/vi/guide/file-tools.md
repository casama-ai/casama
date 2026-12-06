# Công cụ tệp (không cần máy tính)

Bot Casama có thể tạo, đọc, sửa, kết xuất, truy vấn, vẽ biểu đồ, vẽ sơ đồ, chép lời, so sánh, chuyển đổi, nén, nhận dạng ký tự (OCR), che thông tin và xuất tệp trực tiếp trên máy chủ — mà không cần đánh thức máy tính hay dùng giờ máy tính. Bot không có máy tính cũng dùng được mọi công cụ này.

<ReelStrip :ids="['a4', 'e3']" />

## Những gì chạy trong worker và API trực tiếp (tức thì)

- **Bản trình bày (`slides.make`, `slides.edit`):** tạo bộ slide PowerPoint (`.pptx`) màn ảnh rộng với chủ đề, bố cục, bảng/biểu đồ gốc, hình ảnh và ghi chú của người thuyết trình (kèm tùy chọn kết xuất PDF); xem hoặc sửa trực tiếp các bộ slide `.pptx`/`.potx` có sẵn (tìm/thay thế, xóa/sắp xếp lại/nhân bản slide, thay hình ảnh, cập nhật ghi chú).
- **Hình ảnh (`media.image.look`, `media.image.edit`, `media.image.compose`):** cắt, đổi kích thước, xoay, lật, chuyển định dạng (PNG, JPEG, WebP), nén về dung lượng tệp mục tiêu, xóa metadata EXIF/vị trí, che vùng để bảo vệ quyền riêng tư (làm mờ/làm vỡ điểm ảnh/che khối), chú thích, đóng dấu bản quyền, chèn logo, thêm viền theo tỉ lệ khung hình, chỉnh tông màu và ghép ảnh nhiều hình.
- **Mã vạch và mã QR (`media.barcode.make`, `media.qr.make`, `media.qr.read`):** tạo mã vạch 1D/2D (Code128, EAN-13, UPC-A, PDF417, DataMatrix, Aztec, QR) và đọc mã QR.
- **Đọc tài liệu (`documents.read`):** PDF, Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), email (`.eml`, `.msg`, kèm tùy chọn trích xuất tệp đính kèm), sách điện tử (`.epub`), CSV, Markdown, HTML và văn bản thuần.
- **PDF (`documents.pdf`):** gộp PDF và hình ảnh, giữ/sắp xếp lại/bỏ trang, xoay, tách, xem hoặc điền trường AcroForm, và đóng dấu văn bản, hình mờ, số trang hoặc ảnh chữ ký.
- **Tạo và sửa tài liệu (`documents.make`, `documents.edit`, `documents.diff`):** tạo PDF, Word (`.docx`), lời mời lịch (`.ics`) và danh thiếp (`.vcf`); sửa văn bản `.docx` hoặc điền mẫu `{{placeholder}}` mà vẫn giữ định dạng; đọc bình luận và thay đổi được theo dõi trong Word; so sánh hai phiên bản của tài liệu hoặc bảng tính, kèm tùy chọn PDF đánh dấu thay đổi.
- **Bảng tính và dữ liệu (`sheets.make`, `sheets.edit`, `data.query`, `data.transform`):** tạo và sửa sổ làm việc `.xlsx` (công thức, nhiều trang tính, định dạng số) và tệp CSV; chạy SQL DuckDB chỉ đọc trên CSV, Excel, JSON và SQLite (`.sqlite`/`.db`) với xuất trực tiếp ra `.csv`/`.xlsx`/`.json` (tối đa 20.000 hàng); chuyển đổi giữa JSON, YAML, TOML, XML, CSV và NDJSON.
- **Biểu đồ (`media.chart.make`):** kết xuất biểu đồ Vega-Lite thành PNG hoặc SVG.
- **Tệp nén (`documents.archive`):** nén và giải nén tệp `.zip` an toàn, có giới hạn chống zip-bomb và path traversal.
- **Chép lời âm thanh/video (`media.transcribe`):** chép lời ghi âm giọng nói, cuộc họp, podcast hoặc video (kèm tùy chọn phụ đề `.srt`/`.vtt`).
- **Nhập dữ liệu từ web và tệp (`files.fetch`, `web.rss`, `web.transcript`):** tải tệp công khai (kể cả liên kết Google Drive, Dropbox, OneDrive và GitHub) tối đa 50 MB thẳng vào chat/Thư viện; phân tích nguồn cấp RSS/Atom/podcast; lấy bản chép lời công khai của YouTube.
- **Xuất sang ứng dụng văn phòng đám mây (`files.export_to_app`):** tải tệp đã tạo thẳng lên Google Drive đã kết nối (kèm tùy chọn chuyển sang Google Docs/Sheets/Slides gốc), Microsoft OneDrive hoặc Dropbox.

## Những gì chạy trong Chromium cách ly (sidecar Gotenberg)

Bố cục có định dạng chạy trong sidecar Gotenberg cách ly mạng (`PDF_RENDERER_URL`, hoàn toàn không có truy cập mạng ra ngoài):

- **HTML/CSS có định dạng → PDF hoặc hình ảnh (`documents.render`):** hóa đơn mang thương hiệu, sơ yếu lý lịch, đề xuất, chứng nhận, tờ rơi, thực đơn và thẻ mạng xã hội với hình ảnh cục bộ `media:`/`library:`.
- **Sơ đồ và công thức toán (`media.diagram.make`):** sơ đồ Mermaid ngoại tuyến (lưu đồ, sơ đồ tuần tự, Gantt, ER, sơ đồ tư duy), công thức toán LaTeX bằng KaTeX ngoại tuyến, và SVG tùy chỉnh → PNG.
- **Chụp trang web (`web.screenshot`):** chụp trang web công khai thành PNG hoặc PDF (qua Cloudflare Browser Rendering khi được cấu hình, hoặc phương án dự phòng Gotenberg nhúng sẵn tài nguyên, an toàn trước SSRF).

## Những gì chạy trong hộp tác vụ cách ly

Các chương trình gốc nặng chạy trong container gVisor dùng một lần, không có mạng, và bị hủy ngay sau mỗi tác vụ:

- **Sandbox mã không trạng thái (`code.run`):** chạy Python 3 (`pandas`, `numpy`, `scipy`, `matplotlib`, `openpyxl`, `python-docx`, `python-pptx`, `pdfplumber`, `pypdf`, `Pillow`, `beautifulsoup4`, `reportlab`) hoặc Node.js 24 trên `/work/in` → `/work/out`.
- **Video (`media.video.edit`):** cắt đầu đuôi, cắt đoạn, nén (CRF hoặc 2 lượt theo số MB mục tiêu), chuyển định dạng (MP4, WebM, GIF), cắt khung, xoay, đổi tốc độ, tắt tiếng, trích xuất/thay âm thanh, nối clip, ghép cứng phụ đề, chia thành nhiều phần, đóng dấu bản quyền, trình chiếu ảnh và ảnh tĩnh từ video (ffmpeg).
- **Âm thanh (`media.audio.edit`):** cắt đầu đuôi, chuyển định dạng (MP3, M4A, WAV, OGG), chuẩn hóa độ lớn, tăng/giảm âm dần, đổi tốc độ, nối, trộn lời thoại với nhạc, cắt khoảng lặng và chia đoạn (ffmpeg).
- **Kiểm tra media và EXIF (`media.probe`):** xem luồng video/âm thanh (`ffprobe`) và metadata máy ảnh/EXIF (`exiftool`).
- **Xóa phông nền và quét mã vạch (`media.image.remove_bg`, `media.barcode.read`):** tách nền trong suốt ngoại tuyến bằng `rembg` (`u2netp`) và quét mã vạch nhiều chuẩn (`zbarimg`).
- **Chuyển đổi tài liệu và sơ đồ (`documents.convert`, `media.diagram.make`):** Word/Excel/PowerPoint/ODF/RTF/HTML ↔ PDF, Markdown/HTML ↔ Word/EPUB (LibreOffice, pandoc), và sơ đồ Graphviz.
- **Bảo mật, bảng, hình ảnh, OCR và nén PDF (`documents.pdf`, `documents.compress`, `documents.ocr`, `documents.pdf_images`, `documents.redact`):** mã hóa/giải mã AES-256 (`qpdf`), trích xuất bảng có cấu trúc kèm xuất CSV/XLSX/JSON (`pdfplumber`), trích xuất hình ảnh nhúng (`pdfimages`), nén PDF (Ghostscript), OCR (Tesseract hoặc Vision LLM), kết xuất trang, và che thông tin thật sự (Poppler).
- **Tệp nén nhiều định dạng và được mã hóa (`documents.archive`):** giải nén `.tar.gz`, `.tgz`, `.gz`, `.7z`, `.rar`, `.tar.xz`, `.tar.zst`, `.bz2` và tệp nén có mật khẩu.
- **Ảnh HEIC và TIFF (`media.image.edit`):** ảnh HEIC của iPhone và ảnh TIFF được tự động chuyển đổi qua `libheif`/ImageMagick.

## Tự lưu trữ

Công cụ của worker hoạt động ở mọi nơi mà không cần thiết lập thêm. Đặt `PDF_RENDERER_URL=http://pdf:3000` trên worker (có sẵn trong `docker-compose.yml`) để bật kết xuất Gotenberg và sơ đồ Mermaid/KaTeX ngoại tuyến. Hộp tác vụ dùng lại image máy tính không giao diện và supervisor; đặt `FILE_JOBS=off` trên supervisor để tắt chúng (bot quay về dùng `files.from_chat` + `shell.exec`).
