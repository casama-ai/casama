# Đóng góp cho Casama

Casama là mã nguồn mở, và mọi báo cáo lỗi, sửa tài liệu, kiểm thử và tính năng đều được hoan nghênh. Trang này giúp bạn dựng máy phát triển, cho biết cách chạy các bước kiểm tra và giải thích một thay đổi được đưa vào như thế nào. Để xem bản đồ mã nguồn, hãy đọc [Cách Casama được xây dựng](/develop/architecture) trước.

- Phát hiện lỗi? [Mở issue](https://github.com/casama-ai/casama/issues/new/choose) kèm các bước tái hiện.
- Định làm một thay đổi lớn? Hãy mở [thảo luận](https://github.com/casama-ai/casama/discussions) trước, để thống nhất hướng đi trước khi viết mã.
- Phát hiện lỗ hổng bảo mật? Đừng mở issue. Hãy làm theo [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Muốn bắt đầu với việc nhỏ? Hãy tìm [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) và báo rằng bạn nhận nó.

## Repo có gì

[`casama-ai/casama`](https://github.com/casama-ai/casama) chứa các phần mở của Casama: ứng dụng (`client/`, cùng ứng dụng Apple Watch và Wear OS), tiện ích mở rộng trình duyệt (`apps/extension`), `computerd`, CLI và SDK (`dart/`, `packages/client`), máy chủ MCP và trình kiểm tra plugin, schema API (`packages/contracts`), quy tắc an toàn (`packages/safety`), image máy tính của bot và lớp bảo vệ mạng (`infra/`), bộ công cụ xây dựng trên Casama và bộ tài liệu này. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) liệt kê mọi thư mục.

Casama Engine (API, worker, agent và cơ sở dữ liệu đứng sau Casama Cloud) không phải mã nguồn mở và không nằm trong repo, nên không thể gửi thay đổi cho nó qua pull request. Hãy cho chúng tôi biết bạn cần gì trong một issue. Ứng dụng và CLI chạy với Casama Cloud.

## Bạn cần gì

| Công cụ    | Phiên bản                                  | Dùng cho                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 trở lên (xem `.nvmrc`)               | Các gói TypeScript và tiện ích mở rộng  |
| pnpm    | 12 (`packageManager` trong `package.json`)  | Các phụ thuộc JavaScript                    |
| Dart    | 3 (stable)                               | CLI, SDK và `computerd`              |
| Flutter | 3.50                                     | Các ứng dụng                                   |

Trên macOS: `brew install node pnpm`, rồi cài Flutter. Trên Ubuntu và Debian: `npm install -g pnpm@12` (hoặc `corepack enable`), rồi Flutter. Với ứng dụng desktop Linux, cài thêm các gói build của nó:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` là tùy chọn: thiếu gói này, chia sẻ màn hình từ ứng dụng Linux sẽ không có âm thanh hệ thống.

Sau đó clone repo và cài các phụ thuộc JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Chạy ứng dụng

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Bạn có thể dùng `-d linux`, `-d chrome`, trình mô phỏng iOS hoặc trình giả lập Android thay cho `macos`. Ứng dụng lấy mọi thứ khác nó cần từ API, nên địa chỉ API là cài đặt duy nhất. Đăng nhập bằng tài khoản Casama của bạn. Bản dựng chính thức trên các cửa hàng do Stackwares thực hiện.

### Thẻ bản đồ

Bản đồ mà bot vẽ trong cuộc trò chuyện tải ô bản đồ từ một trong bốn nguồn, thử theo thứ tự: Google Map Tiles, MapTiler, HERE, rồi OpenStreetMap. Nguồn không có khóa sẽ bị bỏ qua. Khi một nguồn thất bại (bị từ chối, bị giới hạn tốc độ, ngoại tuyến), mọi bản đồ sau đó trong phiên ứng dụng chuyển sang nguồn kế tiếp.

Truyền khóa khi dựng ứng dụng, bằng `--dart-define` hoặc một tệp truyền cho `--dart-define-from-file`:

| Cài đặt | Nguồn |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Không có khóa nào, bản đồ dùng ô bản đồ công khai của OpenStreetMap. Hãy đặt hạn mức hằng ngày cho khóa Google để lưu lượng vượt mức bị từ chối, chuyển sang nguồn kế tiếp, thay vì bị tính phí. HERE có cảnh báo nhưng không có trần chi tiêu cứng, nên hãy để trống khóa của nó trừ khi bạn theo dõi mức sử dụng.

## Chạy CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Xem [CLI](/develop/cli) để biết mọi lệnh.

## Chạy tài liệu

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Chạy các bước kiểm tra

Chạy những gì áp dụng cho thay đổi của bạn trước khi push. CI của repo chạy toàn bộ trên mọi pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Với một gói, dùng tên của nó: `pnpm --filter @casama/safety test`. Với một tệp kiểm thử của ứng dụng: `(cd client && flutter test test/<file>_test.dart)`.

- **Không kiểm thử nào gọi mô hình thật hay Casama Cloud.** Kiểm thử ứng dụng chạy với backend giả, và kiểm thử end-to-end của CLI bị bỏ qua trừ khi `CASAMA_E2E_API` trỏ tới một máy chủ.
- **Trên Windows, lần `flutter test` đầu tiên mất vài phút.** Các native build hook của Flutter (sqlite3, flutter_soloud, cnativeapi và các hook khác) dựng lại mỗi khi `PATH` thay đổi, nên chuyển giữa PowerShell, Git Bash và terminal khác tốn khoảng 2,5 phút một lần. Thêm vào đó, lần biên dịch đầu tiên đứng ở "loading" khoảng 2–3 phút trong khi Windows Defender quét bộ nhớ đệm gói. Sau đó, mỗi tệp kiểm thử mất khoảng 15 giây. Để nhanh hơn, hãy chạy kiểm thử từ một loại shell duy nhất và thêm ngoại lệ Defender (cần quyền quản trị) cho bản checkout, `%LOCALAPPDATA%\Pub\Cache` và Flutter SDK, hoặc đặt chúng trên Dev Drive.
- **Bản dựng Android trên Windows:** JDK, SDK, trình giả lập và công cụ phát hành được thiết lập như trong [Bản dựng Android trên Windows](./android-windows.md).

## Quy tắc cho mọi thay đổi

1. **Chỉ thư mục mở.** Chỉ thay đổi các thư mục được liệt kê trong `LICENSING.md`. `package.json` gốc, `pnpm-workspace.yaml`, `pnpm-lock.yaml` và các tệp cấu hình gốc khác do quá trình đồng bộ ghi; nếu thay đổi của bạn cần sửa một trong số đó, hãy nói rõ trong pull request.
2. **Contract trước.** Thay đổi route và schema trong `packages/contracts`, chạy `pnpm gen`, và commit những gì lệnh ghi ra. Không bao giờ sửa tay client Dart được sinh tự động (`dart/casama_api`).
3. **Không có bí mật** trong mã, log, fixture hay đầu ra kiểm thử.
4. **Mỗi thay đổi đều kèm kiểm thử.** Nếu kiểm thử thất bại, hãy sửa nguyên nhân; đừng bỏ qua kiểm thử.
5. **Văn bản trong ứng dụng** đặt trong `client/lib/l10n/app_en.arb`.
6. **Phụ thuộc mới** ở phiên bản tương thích mới nhất, và tương thích với giấy phép của thư mục. Đặt việc nâng cấp trong commit riêng.
7. **Tài liệu thay đổi cùng hành vi** mà nó mô tả. Tài liệu người dùng nằm trong `docs-site/`.
8. **Chỉ định dạng những gì bạn sửa.** Chạy `npx biome check --write <files>` trên mã TypeScript bạn đã thay đổi và `dart format <files>` trên các tệp Dart bạn tạo mới. Mã ứng dụng hiện có không theo độ rộng của `dart format`, nên hãy sửa tay các tệp Dart hiện có. Đừng định dạng lại cả thư mục.

## Gửi thay đổi

1. Fork repo và tạo nhánh từ `main`.
2. Thực hiện thay đổi qua các commit nhỏ, tập trung, kèm kiểm thử.
3. Ký xác nhận (sign off) mọi commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Lệnh này thêm dòng `Signed-off-by` xác nhận [Developer Certificate of Origin](https://developercertificate.org/): rằng bạn đã viết thay đổi hoặc có quyền gửi nó.
4. Mở pull request trên `casama-ai/casama` và điền vào mẫu: đã thay đổi gì, vì sao, và bạn đã kiểm thử thế nào.
5. Ký [Thỏa thuận cấp phép cho người đóng góp](https://github.com/casama-ai/casama/blob/main/CLA.md) một lần bằng cách bình luận trên pull request đầu tiên của bạn: "I have read the Casama CLA (CLA.md) and I agree to it."

Người duy trì sẽ xem xét, thường trong vài ngày. Pull request nhỏ được xem xét nhanh nhất.

**Điều gì xảy ra khi chúng tôi nhận thay đổi:** repo công khai là bản sao của repo riêng tư của Casama, được cập nhật qua từng commit đồng bộ. Người duy trì sao chép pull request của bạn vào repo riêng tư, ghi bạn là đồng tác giả, và chạy toàn bộ các bước kiểm tra ở đó. Thay đổi của bạn sau đó xuất hiện trong commit đồng bộ kế tiếp, và chúng tôi đóng pull request của bạn kèm liên kết tới commit đó. Vì vậy pull request hiện là đã đóng chứ không phải đã merge, nhưng thay đổi và ghi công của bạn vẫn vào repo.

## Giấy phép

Các ứng dụng, `computerd` và các quy tắc an toàn (quy tắc khi nào bot phải hỏi trước, những gì bot không bao giờ được làm trên trang web, ai được làm gì trong không gian làm việc, giờ yên tĩnh và cách ẩn bí mật), image máy tính của bot và lớp bảo vệ mạng theo giấy phép AGPL-3.0. SDK, CLI, máy chủ MCP, bộ công cụ plugin, các ví dụ và bộ tài liệu này theo giấy phép Apache-2.0, nên những gì bạn xây dựng trên Casama có thể dùng bất kỳ giấy phép nào. Casama Cloud chạy trên Casama Engine, vốn không phải mã nguồn mở. Đóng góp của bạn được phát hành theo giấy phép của thư mục bạn thay đổi, và mọi đóng góp đều cần [Thỏa thuận cấp phép cho người đóng góp](https://github.com/casama-ai/casama/blob/main/CLA.md) ký một lần. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) có chi tiết, và [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) nói về việc dùng tên Casama cho các bản fork.
