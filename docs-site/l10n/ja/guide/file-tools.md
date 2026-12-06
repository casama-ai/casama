# ファイルツール（コンピューター不要）

Casamaのボットは、コンピューターを起動したりコンピューターの利用時間を使ったりせずに、サーバー上で直接ファイルの作成、閲覧、編集、レンダリング、クエリ、グラフ化、図の作成、文字起こし、比較、変換、圧縮、OCR、墨消し、エクスポートができます。コンピューターのないボットも、これらのツールをすべて使えます。

<ReelStrip :ids="['a4', 'e3']" />

## ワーカーと直接のAPIで動くもの（即時）

- **プレゼンテーション（`slides.make`、`slides.edit`）**：テーマ、レイアウト、ネイティブの表とグラフ、画像、スピーカーノート付きのワイドスクリーンのPowerPoint（`.pptx`）資料を作成します（PDFへのレンダリングも可能）。既存の`.pptx`／`.potx`資料をその場で確認・編集できます（検索と置換、スライドの削除・並べ替え・複製、画像の置き換え、ノートの更新）。
- **画像（`media.image.look`、`media.image.edit`、`media.image.compose`）**：切り抜き、サイズ変更、回転、反転、変換（PNG、JPEG、WebP）、目標のファイルサイズへの圧縮、EXIFと位置情報のメタデータの削除、領域のプライバシー保護（ぼかし・モザイク・塗りつぶし）、注釈、透かし、ロゴの重ね合わせ、縦横比に合わせた余白の追加、色調の調整、複数画像のコラージュ。
- **バーコードとQRコード（`media.barcode.make`、`media.qr.make`、`media.qr.read`）**：1次元・2次元バーコード（Code128、EAN-13、UPC-A、PDF417、DataMatrix、Aztec、QR）の生成と、QRコードの読み取り。
- **ドキュメントの読み取り（`documents.read`）**：PDF、Word（`.docx`）、Excel（`.xlsx`）、PowerPoint（`.pptx`）、メール（`.eml`、`.msg`。添付ファイルの抽出も可能）、電子書籍（`.epub`）、CSV、Markdown、HTML、プレーンテキスト。
- **PDF（`documents.pdf`）**：PDFと画像の結合、ページの保持・並べ替え・削除、回転、分割、AcroFormフィールドの確認と入力、テキスト・透かし・ページ番号・署名画像のスタンプ。
- **ドキュメントの作成と編集（`documents.make`、`documents.edit`、`documents.diff`）**：PDF、Word（`.docx`）、カレンダーの招待（`.ics`）、連絡先カード（`.vcf`）の作成。書式を保ったままの`.docx`のテキスト編集や`{{placeholder}}`テンプレートへの入力。Wordのコメントと変更履歴の読み取り。ドキュメントやスプレッドシートの2つのバージョンの比較（赤線入りのPDFも可能）。
- **スプレッドシートとデータ（`sheets.make`、`sheets.edit`、`data.query`、`data.transform`）：**`.xlsx`ブック（数式、複数のシート、数値の書式）とCSVファイルの作成と編集。CSV、Excel、JSON、SQLite（`.sqlite`／`.db`）に対する読み取り専用のDuckDB SQLの実行と、`.csv`／`.xlsx`／`.json`への直接のエクスポート（最大20,000行）。JSON、YAML、TOML、XML、CSV、NDJSONの相互変換。
- **グラフ（`media.chart.make`）**：Vega-LiteのグラフをPNGまたはSVGでレンダリング。
- **アーカイブ（`documents.archive`）**：zip爆弾とパストラバーサルの制限付きで、`.zip`ファイルを安全に圧縮・展開。
- **音声・動画の文字起こし（`media.transcribe`）**：ボイスメモ、会議、ポッドキャスト、動画の文字起こし（`.srt`／`.vtt`字幕も可能）。
- **Webとファイルの取り込み（`files.fetch`、`web.rss`、`web.transcript`）**：公開ファイル（Google Drive、Dropbox、OneDrive、GitHubのリンクを含む）を最大50 MBまでチャットやライブラリに直接ダウンロード。RSS／Atom／ポッドキャストのフィードの解析。公開されているYouTubeの文字起こしの取得。
- **クラウドオフィスへのエクスポート（`files.export_to_app`）**：生成したファイルを、接続済みのGoogle Drive（Googleドキュメント／スプレッドシート／スライドへの変換も可能）、Microsoft OneDrive、Dropboxに直接アップロード。

## 分離されたChromium（Gotenbergサイドカー）で動くもの

スタイル付きのレイアウトは、ネットワークから分離されたGotenbergサイドカー（`PDF_RENDERER_URL`、外部へのネットワークアクセスなし）で動きます：

- **スタイル付きのHTML／CSS → PDFまたは画像（`documents.render`）**：ローカルの`media:`／`library:`画像を使った、ブランド入りの請求書、履歴書、提案書、証明書、チラシ、メニュー、SNS用カード。
- **図と数式（`media.diagram.make`）**：オフラインのMermaid図（フローチャート、シーケンス、ガント、ER、マインドマップ）、オフラインのKaTeXによるLaTeX数式、カスタムSVG → PNG。
- **Webページのキャプチャ（`web.screenshot`）**：公開WebページをPNGまたはPDFでキャプチャ（設定されていればCloudflare Browser Rendering、そうでなければSSRF対策済みでアセットを埋め込むGotenbergのフォールバック）。

## 分離されたジョブボックスで動くもの

重いネイティブプログラムは、ネットワークのない使い捨てのgVisorコンテナで動き、各ジョブの直後に破棄されます：

- **ステートレスなコードサンドボックス（`code.run`）：**`/work/in` → `/work/out`に対してPython 3（`pandas`、`numpy`、`scipy`、`matplotlib`、`openpyxl`、`python-docx`、`python-pptx`、`pdfplumber`、`pypdf`、`Pillow`、`beautifulsoup4`、`reportlab`）またはNode.js 24を実行。
- **動画（`media.video.edit`）**：トリミング、カット、圧縮（CRFまたは目標MBの2パス）、変換（MP4、WebM、GIF）、切り抜き、回転、速度変更、ミュート、音声の抽出と置き換え、クリップの連結、字幕の焼き込み、分割、透かし、画像のスライドショー、静止画の書き出し（ffmpeg）。
- **音声（`media.audio.edit`）**：トリミング、変換（MP3、M4A、WAV、OGG）、ラウドネスの正規化、フェードイン／アウト、速度変更、連結、ナレーションと音楽のミックス、無音部分の削除、分割（ffmpeg）。
- **メディアとEXIFの確認（`media.probe`）**：動画・音声のストリーム（`ffprobe`）と、カメラ／EXIFのメタデータ（`exiftool`）の確認。
- **背景の削除とバーコードの読み取り（`media.image.remove_bg`、`media.barcode.read`）**：オフラインの`rembg`（`u2netp`）による透過の切り抜きと、複数の規格に対応したバーコードの読み取り（`zbarimg`）。
- **ドキュメントの変換と図（`documents.convert`、`media.diagram.make`）**：Word／Excel／PowerPoint／ODF／RTF／HTML ↔ PDF、Markdown／HTML ↔ Word／EPUB（LibreOffice、pandoc）、Graphvizの図。
- **PDFのセキュリティ、表、画像、OCR、圧縮（`documents.pdf`、`documents.compress`、`documents.ocr`、`documents.pdf_images`、`documents.redact`）**：AES-256の暗号化・復号（`qpdf`）、CSV／XLSX／JSONへのエクスポート付きの構造化された表の抽出（`pdfplumber`）、埋め込み画像の抽出（`pdfimages`）、PDFの圧縮（Ghostscript）、OCR（TesseractまたはVision LLM）、ページのレンダリング、完全な墨消し（Poppler）。
- **多形式・暗号化アーカイブ（`documents.archive`）：**`.tar.gz`、`.tgz`、`.gz`、`.7z`、`.rar`、`.tar.xz`、`.tar.zst`、`.bz2`、パスワード保護されたアーカイブの展開。
- **HEICとTIFFの写真（`media.image.edit`）**：iPhoneのHEICとTIFFの写真は`libheif`／ImageMagickで自動的に変換されます。

## セルフホスト

ワーカーのツールは、追加の設定なしでどこでも動きます。Gotenbergのレンダリングと、オフラインのMermaid／KaTeXの図を有効にするには、ワーカーに`PDF_RENDERER_URL=http://pdf:3000`を設定します（`docker-compose.yml`に含まれています）。ジョブボックスはヘッドレスのコンピューターイメージとスーパーバイザーを再利用します。無効にするにはスーパーバイザーに`FILE_JOBS=off`を設定します（ボットは`files.from_chat`＋`shell.exec`にフォールバックします）。
