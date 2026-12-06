# Cấu hình

Mọi cài đặt cho bản cài đặt Compose nằm trong một tệp: `.env`. Trình cài đặt ghi tệp này ở lần chạy đầu với các khóa bí mật được tạo sẵn và một vài giá trị mặc định. Trang này liệt kê mọi cài đặt bạn có thể đặt ở đó, nhóm theo chủ đề, kèm giá trị mặc định và tác dụng.

`images.env`, nằm cạnh nó, ghim các image của bản phát hành bạn đang chạy; trình cài đặt và các bản cập nhật ghi tệp này. Xem [Cơ sở dữ liệu và xác thực](#database-and-auth) để biết các cài đặt Compose đặt sẵn cho bạn.

## Thay đổi một cài đặt

1. Sửa `.env`. Mỗi dòng một `NAME=value`. Giá trị trống được coi là chưa đặt.
2. Áp dụng thay đổi:

   ```sh
   casama selfhost up
   ```

   Hoặc, không dùng CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose tạo lại mọi dịch vụ có cài đặt thay đổi. Mọi dịch vụ Casama chỉ đọc cài đặt khi khởi động, nên mọi thay đổi đều cần bước này. `docker compose restart` là không đủ: lệnh này khởi động lại container với cài đặt cũ.

::: tip Profile tùy chọn
`casama selfhost up` không chỉ định profile Compose nào ngoại trừ `link`, được thêm vào khi truy cập từ xa đang bật. Nếu bạn đã thay đổi cài đặt cho giám sát, tìm kiếm, PDF của trang hoặc sao lưu, hãy thêm profile: `docker compose ... --profile monitoring up -d`. Docker Compose cũng đọc `COMPOSE_PROFILES` từ tệp env, nên `COMPOSE_PROFILES=monitoring,web` trong `.env` giữ chúng bật cho mọi lệnh. Chạy lại `./install.sh` sẽ tự thêm profile `backup` khi bạn đã cài đặt với `--backups`.
:::

Một số cài đặt được máy chủ đọc nhưng không được tệp compose đi kèm truyền vào. Chúng được liệt kê trong [Cài đặt nâng cao](#advanced-settings), kèm cách thêm vào.

## Cốt lõi và URL

| Tên                     | Mặc định                         | Tác dụng                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Do trình cài đặt đặt            | Những gì Caddy phục vụ: một tên miền (`casama.example.com`, HTTPS tự động) hoặc `:80` (HTTP thường, cho `--local` hoặc khi đứng sau một proxy khác).      |
| `CASAMA_PUBLIC_URL`      | Do trình cài đặt đặt            | Địa chỉ công khai, ví dụ `https://casama.example.com`. Dùng làm địa chỉ API, ứng dụng và Supabase, và cho chuyển hướng của Auth.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Địa chỉ của ứng dụng web, khi nó được phục vụ trên host riêng (ví dụ `https://app.example.com`). Liên kết trong email và lời mời sẽ đến đó, trừ khi đặt `CASAMA_OPEN_URL`. |
| `CASAMA_OPEN_URL`        | (trống)                         | Một trang mở liên kết trong ứng dụng đã cài, nếu không thì trong ứng dụng web (Casama Cloud dùng `https://casama.ai/open`). Để trống: liên kết đi đến ứng dụng web. |
| `HTTP_PORT`              | `80`                            | Cổng trên host mà Caddy lắng nghe HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Cổng trên host mà Caddy lắng nghe HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Nơi Caddy phục vụ Pages: một tên miền riêng (`pages.example.com`, HTTPS tự động) hoặc một cổng.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Địa chỉ công khai của Pages, dùng trong liên kết đến trang của bot. Đặt cho khớp với `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Cổng trên host mà Caddy công bố cho Pages.                                                                                                  |
| `CORS_ORIGINS`           | (trống)                         | Các origin web bổ sung, phân cách bằng dấu phẩy, được phép gọi API từ trình duyệt. Địa chỉ công khai luôn được phép.                       |
| `CHROME_EXTENSION_IDS`   | ID của Casama cho Chrome         | ID tiện ích mở rộng được phép gọi API từ Chrome hoặc Edge, phân cách bằng dấu phẩy. Mặc định cho phép Casama cho Chrome. Thêm một ID để cho phép bản dựng của riêng bạn. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Cho phép Casama cho Firefox gọi API. Firefox cấp cho mỗi bản cài một địa chỉ riêng, nên không thể liệt kê theo ID; `false` sẽ chặn nó. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Số yêu cầu mỗi phút trên API và webhook, tính theo người dùng đã đăng nhập, nếu không thì theo địa chỉ IP. Các endpoint Casama Link được gấp mười lần. |
| `UPDATE_CHECK_URL`       | (trống: không kiểm tra cập nhật)       | Nơi bảng điều khiển quản trị kiểm tra bản phát hành mới, theo định dạng API latest-release của GitHub.                                         |
| `CASAMA_IMAGE_SERVER` và các `CASAMA_IMAGE_*` khác | Từ bản phát hành, trong `images.env` | Image chính xác mà mỗi dịch vụ chạy, ghim theo digest. Các bản cập nhật sẽ ghi lại chúng. |
| `CASAMA_ENGINE_VERSION`  | Từ bản phát hành, trong `images.env` | Phiên bản engine bạn đang chạy.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Thời gian API đang dừng cho phép các yêu cầu đang trả lời hoàn tất trước khi thoát.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Khi một lần triển khai khởi động API mới trước rồi bàn giao (SIGUSR2), thời gian API cũ tiếp tục duy trì cuộc gọi thoại và cuộc gọi điện thoại.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Thời gian worker đang dừng cho phép bước hiện tại của mỗi bot hoàn tất; các lượt chạy tiếp tục trên worker kế tiếp.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Địa chỉ mà các cổng HTTP, HTTPS và Pages của Caddy lắng nghe. `--behind-proxy` và `--local` đặt `127.0.0.1`; `--lan` đặt `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (trống: `X-Forwarded-For`)    | Header mà lớp biên của bạn đặt kèm địa chỉ của bên gọi, dùng cho giới hạn tốc độ với yêu cầu chưa đăng nhập. Đứng sau Cloudflare thì là `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (trống: mặc định của Auth)         | Tương tự cho giới hạn đăng nhập theo bên gọi của Supabase Auth. Đứng sau Cloudflare thì là `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Tiền tố của các tên container cố định và của container, mạng và volume của máy tính bot. Đổi nó để chạy hai bộ trên một máy. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | Trang mà mã QR đăng nhập mở ra, trang này chuyển mã cho ứng dụng. Mã nằm sau `#`, nên trang không bao giờ nhận được nó.           |

**Pages trên tên miền riêng.** Trang web của bot được phục vụ từ một origin riêng để script của trang không bao giờ dùng chung origin với Casama. Trên máy chủ công khai, hãy cho chúng một tên riêng:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Trỏ DNS của tên đó về máy chủ; Caddy tự động lấy chứng chỉ.

**Đổi địa chỉ sau khi cài đặt.** Chạy lại trình cài đặt không làm thay đổi địa chỉ. Sửa các mục sau cùng lúc, rồi chạy `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Đứng sau một proxy khác

Nếu một bộ cân bằng tải hoặc một reverse proxy khác kết thúc TLS:

1. Đặt `CASAMA_SITE=:80` để Caddy phục vụ HTTP thường. `./install.sh --behind-proxy --domain <name>` làm việc này.
2. Giữ `CASAMA_PUBLIC_URL` ở địa chỉ `https://` công khai.
3. Định tuyến proxy của bạn đến cổng HTTP của Caddy (`HTTP_PORT`), kể cả nâng cấp WebSocket.
4. Đặt `HTTP_BIND=127.0.0.1` (trình cài đặt làm việc này với `--behind-proxy`). Cổng do Docker công bố bỏ qua tường lửa của host, nên `0.0.0.0` sẽ phục vụ HTTP thường cho bất kỳ ai truy cập được IP của máy chủ.
5. Giữ cổng 3478 (UDP và TCP) truy cập trực tiếp được cho xem trực tiếp, và đặt `TURN_PUBLIC_HOST` (`--turn-host`) thành một tên trỏ về máy chủ chỉ qua DNS, không đi qua proxy HTTP. Media nằm gọn trong coturn, nên dải relay 49160–49260 không cần mở.
6. Nếu proxy là một tunnel trên cùng máy (ví dụ Cloudflare Tunnel), mọi yêu cầu đến Caddy đều từ địa chỉ của chính tunnel. Hãy đặt `TRUSTED_CLIENT_IP_HEADER` thành header chứa địa chỉ thật (`cf-connecting-ip` với Cloudflare), nếu không mọi bên gọi chưa đăng nhập sẽ dùng chung một giới hạn tốc độ.

## Giấy phép

| Tên | Mặc định | Tác dụng |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` trong tệp compose tự lưu trữ | Bật kiểm tra giấy phép. |
| `CASAMA_INSTANCE_ID` | Tự tạo | ID ngẫu nhiên của máy chủ này. Trình cài đặt ghi nó một lần; hãy giữ nguyên. Giấy phép của bạn gắn với nó. |
| `CASAMA_LICENSE_KEY` | (trống) | Khóa giấy phép. Ứng dụng máy tính ghi khóa cá nhân của bạn vào đây. Khóa đặt sau đó trong ứng dụng hoặc bằng `casama selfhost license` được lưu trong cơ sở dữ liệu và được ưu tiên nếu mới hơn. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Nơi máy chủ gia hạn giấy phép. |

Xem [Giấy phép](/self-hosting/licenses).

## Khóa bí mật được tạo sẵn

Trình cài đặt tạo các giá trị này ở lần chạy đầu. Đừng sửa chúng trên máy chủ đang chạy trừ khi bảng ghi là an toàn: một số giá trị đã gắn chặt vào cơ sở dữ liệu hoặc vào nhau.

| Tên                     | Là gì                                                                     | Đổi được không?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Mật khẩu cho Postgres và các service role của Supabase                           | Không. Postgres giữ mật khẩu của lần khởi động đầu tiên.              |
| `WORKER_DB_PASSWORD`     | Mật khẩu cho `casama_worker`, vai trò cơ sở dữ liệu với quyền tối thiểu của worker       | Có. Dịch vụ `migrate` đặt lại nó mỗi lần khởi động.                |
| `AUTH_HOOK_SECRET`       | Khóa bí mật dùng chung cho hook đăng ký (`v1,whsec_…`), trên Auth và API         | Có, nếu bạn đổi ở cả hai nơi và khởi động lại Auth và API.      |
| `JWT_SECRET`             | Ký token của Supabase                                                          | Không. `ANON_KEY` và `SERVICE_ROLE_KEY` được ký bằng nó.               |
| `ANON_KEY`               | Anon key của Supabase (một JWT)                                                      | Không                                                                     |
| `SERVICE_ROLE_KEY`       | Service role key của Supabase (một JWT)                                              | Không                                                                     |
| `SECRET_KEY_BASE`        | Khóa bí mật của Supabase Realtime                                                     | Không                                                                     |
| `REALTIME_ENC_KEY`       | Khóa mã hóa của Supabase Realtime                                             | Không                                                                     |
| `SAML_PRIVATE_KEY`       | Khóa ký SAML của Supabase Auth (RSA, PKCS#1, base64 DER)                     | Không                                                                     |
| `SUPERVISOR_TOKEN`       | Token của API và worker cho supervisor (16 ký tự trở lên)                 | Có, với một lần `casama selfhost up` đầy đủ                                   |
| `COMPUTER_TOKEN_SECRET`  | Dùng để tạo token riêng cho từng máy tính                                             | Không. Các máy tính hiện có sẽ ngừng phản hồi.                            |
| `EGRESS_CONTROL_TOKEN`   | Token của supervisor cho API điều khiển của proxy egress                      | Có, với một lần `casama selfhost up` đầy đủ                                   |
| `INTERNAL_TOKEN`         | Khóa bí mật dùng chung cho các endpoint nội bộ của API (32 ký tự trở lên)                | Có, với một lần `casama selfhost up` đầy đủ                                   |
| `TURN_SECRET`            | Khóa bí mật dùng chung của coturn cho thông tin đăng nhập xem trực tiếp có thời hạn ngắn (16 ký tự trở lên)   | Có, với một lần `casama selfhost up` đầy đủ                                   |
| `SEARXNG_SECRET`         | Khóa bí mật riêng của SearXNG (profile search)                                          | Có, với một lần `casama selfhost up` đầy đủ                                   |
| `METRICS_TOKEN`          | Bearer token cho `/metrics` (16 ký tự trở lên)                                   | Có. Prometheus nhận giá trị mới khi khởi động lại.                           |
| `GRAFANA_ADMIN_PASSWORD` | Mật khẩu `admin` của Grafana (profile monitoring)                                | Chỉ trước lần khởi động đầu tiên của Grafana; sau đó hãy đổi trong Grafana.     |

Trình cài đặt cũng tạo `CONTENT_ENCRYPTION_KEY` trừ khi bạn dùng AWS KMS. Xem [Khóa mã hóa](#encryption-keys): không thể đổi nó như các khóa khác.

## Cơ sở dữ liệu và xác thực

Compose nối các giá trị này cho API và worker từ các khóa bí mật được tạo sẵn. Chỉ tự đặt chúng khi dùng thiết lập tùy chỉnh.

| Tên                        | Mặc định                       | Tác dụng                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` hoặc `worker`. API và worker dùng cùng một image.                                                     |
| `PORT`                      | `8787`                        | Cổng HTTP của API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Đặt `production` trong môi trường production (Compose đã làm việc này).                                                                |
| `DATABASE_URL`              | Bắt buộc                      | URL Postgres với toàn quyền truy cập, cho API.                                                                    |
| `WORKER_DATABASE_URL`       | Dùng `DATABASE_URL` nếu không đặt  | URL với quyền tối thiểu của worker (`casama_worker`). Compose tạo nó từ `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Bắt buộc                      | Địa chỉ công khai của Supabase. Compose dùng `CASAMA_PUBLIC_URL`, vì Caddy định tuyến `/auth/v1` và các đường dẫn tương tự.        |
| `SUPABASE_ANON_KEY`         | Bắt buộc                      | Anon key của Supabase. Các ứng dụng lấy nó từ máy chủ.                                                            |
| `SUPABASE_JWT_SECRET`       | (trống: xác minh bằng JWKS)     | Khóa bí mật HS256 của Supabase. Khi chưa đặt, token được kiểm tra theo JWKS của project.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (trống)                       | Cần cho việc quản trị SAML SSO và cho mã đăng nhập (quét để đăng nhập).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Cách chính máy chủ kết nối với Supabase. Compose dùng `http://kong:8000`, vì địa chỉ công khai có thể không phản hồi từ bên trong stack. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Địa chỉ công khai của ứng dụng. Luôn được CORS cho phép.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Điểm bắt đầu của liên kết trong email, lời mời và nội dung chia sẻ, khi một trang cần chuyển chúng sang ứng dụng đã cài (D-326). Compose dùng `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | Origin của yêu cầu          | Địa chỉ công khai của API, dùng trong chuyển hướng OAuth, webhook cuộc gọi điện thoại và xem trực tiếp.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Địa chỉ công khai của Pages. Compose đặt nó từ `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (chưa đặt: không phục vụ Pages)     | Cổng mà tiến trình API phục vụ Pages. Compose dùng `8790` bên trong stack.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Cách worker kết nối với các endpoint nội bộ của API.                                                           |
| `INTERNAL_TOKEN`            | Suy ra từ `DATABASE_URL`   | Khóa bí mật dùng chung cho các endpoint nội bộ. Luôn đặt một giá trị ngẫu nhiên; máy chủ sẽ cảnh báo trong production nếu thiếu.  |
| `SERVER_ALARM_TOKEN`        | (chưa đặt: route tắt)            | Bearer token cho `POST /hooks/server-alarm`: script giám sát riêng của một host dùng nó để gửi cảnh báo đến chủ sở hữu.      |
| `SUPERVISOR_URL`            | (chưa đặt: không có máy tính)         | Địa chỉ của supervisor sandbox. Compose dùng `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (chưa đặt)                       | Token cho supervisor.                                                                                      |

## PDF của trang

**Xuất PDF** trên một trang sẽ in trang đó bằng Chromium không giao diện. Chromium không thể giữ sandbox riêng bên trong một container thông thường, nên nó chạy trong một container riêng (Gotenberg, khoảng 500 MB) không chứa khóa bí mật nào và nằm trên một mạng riêng chỉ có API: không internet, không cơ sở dữ liệu. Trang được in từ nội dung API gửi đến; URL bên ngoài và các tệp khác bị chặn.

1. Thêm `pdf` vào `COMPOSE_PROFILES` trong `.env` (hoặc truyền `--profile pdf`).
2. Đặt `PDF_RENDERER_URL=http://pdf:3000` trong cùng tệp.
3. Chạy `docker compose --env-file .env --env-file images.env up -d`.

| Tên               | Mặc định                 | Tác dụng                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (trống: tắt xuất PDF) | Địa chỉ của sidecar PDF. Compose: `http://pdf:3000`. |

### Tệp PDF và Word do bot tạo

Bot tạo tệp PDF và Word từ văn bản ngay trong worker, không cần sidecar hay máy tính. Image máy chủ có sẵn Noto Sans CJK cho tiếng Trung, tiếng Nhật và tiếng Hàn, nên không cần thiết lập gì. Nếu bạn chạy worker bên ngoài image, hãy cài Noto Sans CJK (`NotoSansCJK-Regular.ttc` và `NotoSansCJK-Bold.ttc`) và trỏ `CJK_FONT_DIR` đến thư mục chứa chúng. Nếu thiếu, PDF có các ngôn ngữ đó sẽ bị từ chối kèm thông báo rõ ràng; mọi thứ khác vẫn hoạt động.

| Tên           | Mặc định                          | Tác dụng                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Thư mục chứa bộ phông Noto Sans CJK.      |

## Liên kết mời

Liên kết mời có dạng `<PUBLIC_APP_URL>/join/<token>`. Khi ứng dụng web đang chạy, nó hiển thị lời mời; nếu không, Caddy chuyển `/join/*` đến một trang nhỏ từ API có nút **Mở trong Casama**. Để liên kết mở thẳng ứng dụng đã cài, hãy công bố các tệp app-link:

| Tên                  | Mặc định            | Tác dụng                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (trống: không có tệp)   | ID ứng dụng iOS (`TEAMID.ai.casama.app`, phân cách bằng dấu phẩy) cho `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Package Android cho `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (trống: không có tệp)   | Dấu vân tay SHA-256 của các chứng chỉ ký Android, phân cách bằng dấu phẩy.                       |
| `APP_STORE_URL`       | (trống)            | Trang App Store được liên kết từ trang mời.                                                      |
| `PLAY_STORE_URL`      | (trống)            | Trang Google Play được liên kết từ trang mời.                                                    |

Ứng dụng chỉ nhận liên kết cho tên miền được tích hợp sẵn, nên trên tên miền của riêng bạn, liên kết sẽ mở trang mời, trong đó nút **Mở trong Casama** mở ứng dụng và trỏ nó đến máy chủ của bạn.

## Email

Supabase Auth gửi liên kết đăng nhập, email xác nhận và đặt lại mật khẩu qua SMTP. Casama gửi lời mời qua cùng máy chủ SMTP đó, hoặc qua Resend khi đặt `RESEND_API_KEY`. Email là tùy chọn: nếu không có, mọi người đăng nhập bằng mật khẩu và lời mời trả về một mã để chia sẻ.

| Tên                | Mặc định                        | Tác dụng                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (trống: Auth không gửi email)   | Máy chủ SMTP của bạn.                                                                                     |
| `SMTP_PORT`         | `587`                          | Cổng SMTP. `465` dùng TLS ngay từ đầu; các cổng khác cần STARTTLS.                                  |
| `SMTP_USER`         | (trống)                        | Tên người dùng SMTP.                                                                                       |
| `SMTP_PASS`         | (trống)                        | Mật khẩu SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (trống)                        | Địa chỉ gửi email của Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Xác nhận tài khoản mới mà không cần email. Đặt `false` khi SMTP đã hoạt động.                                   |
| `RESEND_API_KEY`    | (trống)                        | Khóa Resend cho email mời, dùng thay cho SMTP. Nếu không có cả hai, lời mời trả về một mã để chia sẻ.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Người gửi cho email của chính Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (trống)              | Khóa Resend mà email của chính Casama dùng dự phòng khi máy chủ SMTP hoặc `RESEND_API_KEY` lỗi. Email của Auth không có dự phòng. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Người gửi cho phương án dự phòng. Tên miền của nó phải được xác minh trong Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Nơi liên kết trong email của Auth dẫn đến khi ứng dụng không chỉ định nơi nào. Đặt nó thành địa chỉ ứng dụng web của bạn.  |
| `EMAIL_TEMPLATE_*`  | Mẫu email mang thương hiệu Casama     | URL các mẫu email của Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Ghi đè một mẫu để dùng mẫu của riêng bạn. |

Liên kết trong email của Auth đi đến `<CASAMA_PUBLIC_URL>/auth/v1/verify`, nơi Caddy chuyển tiếp đến Auth.

Để bật xác nhận email và liên kết đăng nhập:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Đăng ký và danh sách cho phép

| Tên                     | Mặc định                          | Tác dụng                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (trống: tài khoản đầu tiên)       | Email của các chủ sở hữu instance, phân cách bằng dấu phẩy; họ có quyền vào bảng điều khiển quản trị.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` tắt đăng ký mới trong Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (trống: bất kỳ ai)                  | Chỉ những email hoặc tên miền này mới đăng ký được, phân cách bằng dấu phẩy: `ana@example.com,@example.org` (`example.org` cũng dùng được cho tên miền).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (trình cài đặt đặt `true`) | `true` khiến Supabase Auth gọi hook đăng ký của Casama. Cần cho danh sách cho phép, và giữ suất của giấy phép khi đăng ký. |
| `SIGNUP_WAITLIST`        | `auto`                           | Danh sách chờ và cổng mời của Casama Cloud. `auto` nghĩa là chỉ áp dụng nơi bật thanh toán, tức là Casama Cloud. Máy chủ tự lưu trữ không bị ảnh hưởng và không có gì thay đổi. Các công tắc của riêng bạn là `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` và `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Nơi ứng dụng và thông báo từ chối đăng ký đưa mọi người đến để tham gia danh sách chờ hoặc nhập mã. Chỉ dùng nơi có danh sách chờ.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Mức chi tiêu tối đa mỗi ngày đặt trên khóa OpenRouter của Casama Cloud, sao chép ở đây. Đợt duyệt hằng ngày của danh sách chờ bỏ qua một ngày sau ngày đã vượt 60% mức đó. Chỉ dùng nơi có danh sách chờ. |
| `AUTH_HOOK_SECRET`       | (trống)                          | Khóa bí mật ký của hook, `v1,whsec_<base64>`. Dùng chung giữa Auth và API.                                                              |
| `SIGNUP_HOOK_URI`        | Do trình cài đặt đặt             | Nơi Auth gọi hook: `http://host.docker.internal:8787/hooks/auth/before-user-created`, tức API trên mạng riêng `signup-hook` của Docker, cho mọi bản cài đặt (máy chủ có từ trước mạng này dùng `https://<domain>/hooks/auth/before-user-created`; `selfhost update` sẽ chuyển chúng sang). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Các URL chuyển hướng mà Supabase Auth chấp nhận sau khi đăng nhập, phân cách bằng dấu phẩy. Giữ mặc định cho các ứng dụng: iPhone, Mac và Android quay lại qua `casama://`, Windows và Linux qua một trình lắng nghe trên `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SAML SSO trong Supabase Auth. Không gian làm việc đăng ký nhà cung cấp danh tính của mình qua API (cần giấy phép doanh nghiệp có bao gồm tính năng này).                    |
| `ABUSE_CONTROLS`         | `auto` (tắt khi tự lưu trữ)    | `auto`, `on` hoặc `off`. Bằng chứng khi đăng ký, xác minh email trước khi máy tính khởi động, và đình chỉ khi lạm dụng egress. Dành cho Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` khiến proxy egress từ chối lưu lượng thư và đào tiền mã hóa từ máy tính, đồng thời báo cáo chúng.                                          |

Để giới hạn đăng ký chỉ cho nhóm của bạn:

1. Tạo một khóa bí mật:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Thêm vào `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Chạy `casama selfhost up`.

Danh sách cho phép áp dụng cho mọi cách đăng nhập, kể cả Google và Apple. Những người khác sẽ thấy “limited to approved email addresses” (chỉ dành cho địa chỉ email được chấp thuận). Danh sách cho phép mà không có khóa bí mật của hook sẽ từ chối mọi lượt đăng ký thay vì cho phép tất cả.

::: warning
`SIGNUP_HOOK_URI` phải để trống, là một địa chỉ `https://` hoặc địa chỉ `http://host.docker.internal:8787/…` của trình cài đặt. Bất kỳ địa chỉ `http://` thường nào khác sẽ khiến Supabase Auth không khởi động được, kể cả khi hook đã tắt.
:::

## Đăng nhập bằng Apple và Google

Màn hình đăng nhập có **Tiếp tục với Apple** và **Tiếp tục với Google**. Máy chủ mới tắt cả hai, nên mọi người đăng nhập bằng email cho đến khi bạn đặt các giá trị này. Đây là những tài khoản mọi người dùng để vào Casama. Google client cho Gmail, Lịch và Drive là một thiết lập khác, ở mục [Tích hợp](#integrations) bên dưới.

| Tên                     | Mặc định | Tác dụng                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` bật Tiếp tục với Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (trống) | Phân cách bằng dấu phẩy. Services ID đứng trước, sau đó là app id `ai.casama.app`. Giá trị đầu dùng cho luồng trên trình duyệt. App id dùng cho bảng hệ thống trên iPhone và Mac.           |
| `APPLE_AUTH_SECRET`      | (trống) | Client secret của Apple, một token đã ký. Nó hết hạn trong vòng sáu tháng. Hãy tạo cái mới từ cùng khóa trước khi hết hạn, nếu không đăng nhập trên trình duyệt sẽ bắt đầu lỗi.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` bật Tiếp tục với Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (trống) | Web client id từ Google Cloud. Để bản dựng ứng dụng của riêng bạn dùng bảng đăng nhập của Google trên iPhone và Mac, hãy thêm iOS client id của nó sau dấu phẩy.           |
| `GOOGLE_AUTH_SECRET`     | (trống) | Secret của client đó.                                                                                                                                                 |

Cả Apple và Google đều đưa mọi người quay lại `https://<your domain>/auth/v1/callback`. Hãy đăng ký chính xác địa chỉ đó. Trên Apple, đó là return URL của Services ID. Trên Google, đó là authorized redirect URI của web client. Nếu Apple và Google kết nối với Auth dưới một tên khác `CASAMA_PUBLIC_URL`, hãy đặt địa chỉ đầy đủ đó trong `AUTH_CALLBACK_URL`.

1. Trong tài khoản Apple Developer, bật Sign in with Apple cho app id `ai.casama.app`. Tạo một Services ID và một khóa. Đặt Services ID đầu tiên trong `APPLE_AUTH_CLIENT_IDS`, rồi đến `ai.casama.app`.
2. Trong Google Cloud, tạo một web OAuth client (không phải iOS hay Android client) và sao chép id và secret của nó.
3. Thêm các giá trị vào `.env` và chạy `casama selfhost up`.

Apple yêu cầu ứng dụng có Sign in with Apple thu hồi token Apple của một người khi họ xóa tài khoản. Hãy cung cấp cho máy chủ cùng khóa Sign in with Apple và máy chủ sẽ làm việc đó: ứng dụng chuyển những gì Apple trả về khi đăng nhập, và việc xóa tài khoản sẽ thu hồi nó với Apple.

| Tên                       | Mặc định                | Tác dụng                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (trống)                | Khóa Sign in with Apple: nội dung tệp `.p8`, hoặc một đường dẫn. |
| `APPLE_SIGNIN_KEY_ID`      | (trống)                | ID của khóa.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (trống)                | Team id Apple của bạn.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | App id mà bảng hệ thống dùng để đăng nhập.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Services ID mà đăng nhập trên trình duyệt dùng.                       |

## Khóa truy cập

Mọi người có thể đăng nhập bằng khóa truy cập (Face ID, vân tay hoặc khóa màn hình) sau khi thêm một khóa trong Cài đặt → Khóa truy cập. Trên máy chủ của riêng bạn, tính năng này hoạt động trên trình duyệt, dưới tên miền của bạn. Ứng dụng trên App Store và Google Play gắn với `casama.ai`, nên chúng ẩn khóa truy cập khi kết nối với máy chủ khác.

| Tên                 | Mặc định               | Tác dụng                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` bật khóa truy cập.                                                               |
| `PASSKEY_RP_ID`      | (trống)               | Tên miền của bạn, không có `https://`, ví dụ `casama.example.com`. Bắt buộc khi bật.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Các địa chỉ phục vụ ứng dụng web, phân cách bằng dấu phẩy, nếu có nhiều hơn địa chỉ công khai. |

Khóa truy cập thuộc về tên miền của nó. Đổi `PASSKEY_RP_ID` sau này đồng nghĩa với việc mọi người phải thêm lại khóa của mình.

iPhone và Mac dùng bảng hệ thống của Apple, nên cần `ai.casama.app` trong danh sách client id. Android, Windows, Linux và web mở trình duyệt, đó là lý do cần secret. Giữ `casama://app/login-callback` (Android) và `http://127.0.0.1:*/auth/callback` (Windows và Linux) trong `ADDITIONAL_REDIRECT_URLS`. Nếu ứng dụng web được phục vụ từ địa chỉ khác, hãy thêm cả địa chỉ đó.

## Mô hình và AI Gateway

Mọi người thêm khóa mô hình của riêng mình trong ứng dụng (Cài đặt → Khóa mô hình) hoặc bằng `casama credential add`. Mọi endpoint tương thích OpenAI đều dùng được, kể cả Ollama chạy cục bộ. Các cài đặt này thay đổi mặc định cho toàn máy chủ.

| Tên                        | Mặc định            | Tác dụng                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Mô hình mặc định cho bot mới trên OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Mô hình mặc định cho bot mới trên OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` hoặc `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bot có nhiều công cụ hơn ngưỡng này sẽ tải phần còn lại khi cần. `0` tắt tính năng này.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (bật)        | `auto`, `on` hoặc `off`. Cho phép mọi người dùng gói ChatGPT của mình thay cho khóa API. Mỗi gói chỉ phục vụ chủ sở hữu của nó. `auto` là bật, trừ khi bật thanh toán. Xem [Kết nối gói ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Số lượt chạy một worker xử lý cùng lúc. Xem [Mở rộng quy mô](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Số lượt chạy trong đó mà một không gian làm việc được có cùng lúc; các lượt chạy khác của nó chờ đến lượt. `0` tắt giới hạn. |
| `AI_GATEWAY_URL`            | (trống)            | Gửi lệnh gọi mô hình qua Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (trống)            | Token cho gateway có xác thực, gửi dưới dạng `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (trống)            | Khóa Google AI cho toàn máy chủ: cuộc gọi trực tiếp trong các không gian làm việc chưa có khóa Gemini hoặc OpenAI riêng sẽ dùng nó. Bạn trả tiền cho Google cho các cuộc gọi đó. |
| `LIVE_CALL_RELAY`           | `on`               | `on` hoặc `off`. Khi bật thanh toán, cuộc gọi trực tiếp trả bằng tín dụng đi qua API (`PUBLIC_API_URL`), nơi tính phí theo số liệu Gemini báo cáo thay vì số liệu ứng dụng báo cáo. Khi không có thanh toán, hoặc đặt `off`, ứng dụng giao tiếp trực tiếp với Gemini. |

Khi đặt `AI_GATEWAY_URL`, lệnh gọi cho các khóa OpenAI, Anthropic, Google, xAI và OpenRouter đi qua gateway, để lưu bộ nhớ đệm, ghi log và giới hạn tốc độ. Thông tin đăng nhập có base URL riêng sẽ giữ nguyên base URL đó.

**Mô hình cục bộ.** Để dùng Ollama chạy trên máy chủ, hãy cho phép máy chủ kết nối với nó bằng [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), rồi thêm nó như một thông tin đăng nhập tương thích OpenAI với địa chỉ mà container worker truy cập được. Trên Docker Desktop, đó là `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Trên Linux, hãy dùng địa chỉ LAN của host thay thế (ví dụ `http://192.168.1.20:11434/v1`).

Thêm `--embedding-model embeddinggemma` (sau `ollama pull embeddinggemma`) để tìm kiếm trí nhớ cũng chạy cục bộ, và `--vision-model <name>` cho mô hình đọc được hình ảnh nhưng không được nhận diện theo tên. [Mô hình cục bộ](/guide/bots#local-models) có thông tin chi tiết.

## Lưu trữ đối tượng

Thư mục home của máy tính được lưu trữ vào kho đối tượng khi chúng ngủ, và điểm khôi phục cũng được giữ ở đó. Theo mặc định, supervisor lưu chúng trên volume Docker `objects`, không cần thêm gì trên một host.

Với kho lưu trữ tương thích S3 (SeaweedFS từ profile `s3`, Cloudflare R2, AWS S3 và các dịch vụ khác), supervisor đọc các cài đặt sau:

| Tên                    | Mặc định                | Tác dụng                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (hệ thống tệp)           | `s3` để dùng kho lưu trữ tương thích S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Thư mục cho kho trên hệ thống tệp.                                     |
| `S3_BUCKET`             | Bắt buộc với `s3`     | Tên bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, ví dụ `http://casama-s3:8333` hoặc `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (trống)                | Region, ví dụ `auto` cho R2.                                   |
| `S3_ACCESS_KEY_ID`      | (trống)                | Access key. Profile `s3` cũng dùng nó để tạo người dùng SeaweedFS.  |
| `S3_SECRET_ACCESS_KEY`  | (trống)                | Secret key.                                                          |
| `S3_PREFIX`             | (trống)                | Tiền tố khóa bên trong bucket.                                        |
| `S3_CREATE_BUCKET`      | (tắt)                  | `true` tạo bucket khi khởi động.                                  |

::: warning Tệp compose đi kèm không truyền các giá trị này cho supervisor
Chỉ `S3_ACCESS_KEY_ID` và `S3_SECRET_ACCESS_KEY` đến được dịch vụ `s3`. Để chuyển supervisor sang S3, hãy thêm cài đặt vào `environment:` của dịch vụ `supervisor` trong tệp compose, như trong [Cài đặt nâng cao](#advanced-settings). Chuyển kho không di chuyển các bản lưu trữ hiện có, nên hãy làm trước khi máy tính ngủ, hoặc tự sao chép nội dung volume `objects` sang bucket.
:::

Với SeaweedFS trên cùng host:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Sau đó khởi động nó với profile:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` chỉ lưu trữ volume `objects`. Với S3, hãy sao lưu bucket bằng công cụ của nhà cung cấp lưu trữ.

### Tệp của Thư viện

API và worker giữ một kho thứ hai: các tệp bot gửi trong câu trả lời, được Thư viện giữ cùng các phiên bản của chúng, và hình ảnh, video, âm thanh trong cuộc trò chuyện. Theo mặc định, đó là volume Docker `library`, gắn tại `/data/library`. Để lưu nó trong kho tương thích S3, hãy đặt các giá trị sau trong `.env`; Compose truyền chúng cho API và worker:

| Tên                            | Mặc định         | Tác dụng                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (hệ thống tệp)    | `s3` để dùng kho lưu trữ tương thích S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Thư mục cho kho trên hệ thống tệp.                   |
| `LIBRARY_S3_BUCKET`             | Bắt buộc với `s3` | Tên bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, ví dụ một địa chỉ R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Region.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (trống)         | Access key.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (trống)         | Secret key.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Tiền tố khóa bên trong bucket.                      |

Container `backup` theo lịch có bao gồm volume `library` (`library.tar.gz`). `casama selfhost backup` thì không; xem [Sao lưu máy chủ](/self-hosting/operations#back-up-your-server).

## Máy tính và sandbox

Các cài đặt này dành cho supervisor. Nhà cung cấp lưu trữ và cài đặt của chúng nằm ở [Nhà cung cấp máy tính](/self-hosting/computers).

| Tên                 | Mặc định                 | Tác dụng                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Bộ nhớ cho mỗi máy tính mới, tính bằng MB. Swap được giới hạn ở cùng mức. API cũng tính máy tính chưa ghi kích thước là dùng mức này. |
| `COMPUTER_HOST_MEMORY_GB` | Do trình cài đặt đặt | Tổng bộ nhớ mà mọi máy tính được lưu trữ có thể dùng, tính bằng GB. Lần khởi động vượt quá mức này sẽ chờ với `capacity_full`. Trình cài đặt đặt bằng bộ nhớ của máy trừ 4 GB (tối thiểu 2). `0` nghĩa là không giới hạn. Xem [Dung lượng máy chủ](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (tắt)               | Số máy tính không giao diện đã khởi động sẵn để chờ, giúp máy tính mới khởi động ngay. Chỉ cho nhà cung cấp Docker.         |
| `SANDBOX_RUNTIME`    | Do trình cài đặt đặt    | Runtime Docker cho máy tính: `runsc` cho gVisor, hoặc để trống cho mặc định của Docker.                                 |

## Mạng và egress

| Tên                    | Mặc định           | Tác dụng                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (trống)           | Các mạng riêng mà API và worker được phép gọi, là các CIDR phân cách bằng dấu phẩy, ví dụ `192.168.1.0/24`. Nếu không, mọi địa chỉ riêng đều bị chặn.     |
| `TURN_PUBLIC_HOST`      | Do trình cài đặt đặt | Tên host mà người xem dùng để kết nối với relay TURN. Là tên miền, `localhost` với `--local`, hoặc địa chỉ LAN với `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Cổng trên host mà relay TURN được công bố, và là cổng cung cấp cho người xem. “Chạy Casama trên máy tính này” sẽ đổi cổng khi 3478 đã bị dùng.              |
| `TURN_BIND`             | `0.0.0.0`         | Địa chỉ mà cổng TURN lắng nghe. `--local` đặt `127.0.0.1`; `--lan` đặt `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` áp dụng cho các lệnh gọi máy chủ thực hiện thay cho bot và mọi người: endpoint mô hình như Ollama, trình quản lý mật khẩu như Vaultwarden, kết nối, máy chủ MCP và backend trí nhớ. Nó không thay đổi những gì máy tính có thể truy cập. Proxy egress luôn chặn các địa chỉ riêng, loopback, link-local (metadata đám mây), CGNAT, multicast và dành riêng đối với máy tính.

## Cuộc gọi thoại và cuộc gọi điện thoại

Tính năng bot gọi đến số điện thoại khác qua tài khoản Twilio riêng của không gian làm việc đã được xây dựng nhưng hiện đang tắt. Để dùng thử, hãy đặt `PHONE_CALLS=true` trên máy chủ (bot có công cụ `voice.call`) và dựng ứng dụng với `--dart-define=PHONE_CALLS=true` (quản trị viên thấy **Cài đặt không gian làm việc** → **Cuộc gọi điện thoại**). Tính năng cần một địa chỉ `https://` công khai, vì Twilio gọi lại `PUBLIC_API_URL` (Compose đặt nó bằng `CASAMA_PUBLIC_URL`).

Để đổ chuông iPhone cho cuộc gọi qua PushKit, và để làm mới tiện ích trên iPhone và Mac ngay khi có thay đổi, máy chủ cần một khóa token APNs cho bundle của ứng dụng:

| Tên            | Mặc định   | Tác dụng                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (trống)   | Khóa token APNs: nội dung tệp `.p8`.     |
| `APNS_KEY_ID`   | (trống)   | ID của khóa.                                      |
| `APNS_TEAM_ID`  | (trống)   | Team id Apple của bạn.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | VoIP push topic của ứng dụng.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Bundle id của ứng dụng. Push cho tiện ích được gửi đến `<bundle id>.push-type.widgets`. |

Nếu không có khóa, máy chủ đã liên kết với Casama Cloud sẽ gửi push làm mới tiện ích qua relay của Casama Cloud, giống như các thông báo khác. Push chỉ cho biết có gì đó thay đổi: sau đó tiện ích tự lấy nội dung hiển thị từ máy chủ của bạn. Khi chưa liên kết và không có khóa, tiện ích trên iPhone và Mac vẫn tự làm mới theo lịch riêng; tiện ích Android làm mới qua `FCM_SERVICE_ACCOUNT`.

Ứng dụng đồng hồ (Apple Watch và Wear OS) kết nối với máy chủ bằng khóa riêng và được đăng nhập qua ứng dụng điện thoại, vì đồng hồ không thể biết địa chỉ máy chủ của bạn. Push của chúng đi qua cùng relay đó. Xem [Casama trên Apple Watch](/guide/apple-watch).

## Thông báo đẩy

| Tên                   | Mặc định   | Tác dụng                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (trống)   | JSON của service account Firebase, trên một dòng, cho project Firebase dùng để dựng các ứng dụng. Chưa đặt: không có push. |
| `FCM_SENDER_ID`        | (trống)   | Mã số của project Firebase đó (sender id). Casama cho Chrome dùng nó để đăng ký nhận push; nếu chưa đặt, tiện ích mở rộng sẽ kiểm tra mỗi phút khi Chrome đang mở. |

Push chỉ đến được ứng dụng dựng với cùng project Firebase với service account. Không có push, hộp thư trong ứng dụng vẫn hiện mọi thông báo.

Ứng dụng từ App Store và Google Play được dựng với project Firebase của Casama, nên khóa của riêng bạn không thể gửi đến chúng. Thay vào đó, hãy liên kết máy chủ với Casama Cloud và, miễn là `FCM_SERVICE_ACCOUNT` để trống, thông báo và chuông cuộc gọi sẽ đi qua đó, miễn phí: `casama selfhost remote on` cho máy chủ trên máy tính của bạn, hoặc `casama selfhost remote link` cho máy chủ có tên miền riêng. Khi bật **Thông báo riêng tư**, thông báo không chứa nội dung văn bản. Xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access#notifications).

## Tích hợp

| Tên                          | Mặc định   | Tác dụng                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (trống)   | Google OAuth client của bạn, cho kết nối Gmail, Lịch và Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (trống)   | Secret của nó.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (trống)   | Zoho OAuth client của bạn, cho ứng dụng Zoho đăng nhập một lần (Mail, CRM, Desk, Books). Xem [Kết nối](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (trống)   | Secret của nó.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (trống)   | OAuth client cho các ứng dụng không hỗ trợ đăng ký tự động, dạng JSON theo app id: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (trống)   | Khóa Composio cho toàn máy chủ. Khi đó, các ứng dụng mà cách đăng nhập riêng cần một client máy chủ chưa có (GitHub, Slack, Asana, các ứng dụng của Google khi không có Google client, và các ứng dụng khác) sẽ có **Đăng nhập qua Composio**. Thẻ Dịch vụ trong bảng điều khiển quản trị có thể chuyển lại sang tài khoản riêng của mọi người. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Nơi nhà cung cấp đưa mọi người quay lại sau khi đăng nhập ứng dụng. Chỉ đổi khi nhà cung cấp buộc phải dùng địa chỉ khác.                                 |
| `SEARXNG_URL`                 | (trống)   | Một instance SearXNG cho tìm kiếm web trong các không gian làm việc chưa có khóa tìm kiếm riêng (Brave Search, Tavily, Parallel hoặc Serper). Miễn phí: `./install.sh --search` chạy một instance (`http://searxng:8080`). Cài đặt của nó phải cho phép kết quả JSON. Nó luôn được thử sau cùng. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Tìm kiếm web của chính máy chủ cho các không gian làm việc chưa có khóa, theo thứ tự thử; khi một dịch vụ lỗi hoặc không tìm thấy gì, dịch vụ tiếp theo sẽ trả lời. Tên: `parallel`, `serper`, `deepseek`, `searxng`. Nhà cung cấp chưa có khóa sẽ bị bỏ qua. Câu trả lời được giữ 6 giờ cho mỗi không gian làm việc. |
| `PARALLEL_API_KEY`            | (trống)   | Khóa [Parallel](https://parallel.ai) Search của máy chủ ($1 cho 1.000 lượt tìm kiếm). Máy chủ trả tiền; mức sử dụng hiện chi phí của từng lượt tìm kiếm. |
| `SERPER_API_KEY`              | (trống)   | Khóa [Serper](https://serper.dev) của máy chủ, kết quả từ Google ($1 cho 1.000 lượt tìm kiếm). |
| `DEEPSEEK_SEARCH_API_KEY`     | (trống)   | Khóa API DeepSeek cho Search API của DeepSeek ($0.75 cho 1.000 lượt). Chỉ dùng khi `deepseek` có trong `SEARCH_PROVIDER_ORDER`: khi đó các lượt tìm kiếm được gửi đến máy chủ của DeepSeek ở Trung Quốc. |
| `UNSPLASH_ACCESS_KEY`         | (trống)   | Tìm ảnh hình nền trong Giao diện. Nếu không có, ứng dụng cung cấp họa tiết và ảnh riêng của nó.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | Kho mẫu mở gồm diện mạo, bảng màu, hình nền, kỹ năng, ứng dụng, bot mẫu, ý tưởng quy trình và plugin đã được duyệt. Đặt `off` để tắt; một bản fork có thể trỏ về đây. Khi không kết nối được, các diện mạo, kỹ năng, ứng dụng và bot có sẵn vẫn còn. |
| `GITHUB_API_TOKEN`            | (trống)                     | Token GitHub để tải plugin, bộ gói và kỹ năng từ GitHub. Nếu không có, GitHub cho máy chủ 60 lệnh gọi API mỗi giờ (Casama đọc tệp công khai từ raw.githubusercontent.com, nên mỗi lần tải chỉ tốn vài lệnh gọi); nếu có, 5.000. Một fine-grained token với quyền kho công khai (chỉ đọc) là đủ. Secret `GITHUB_TOKEN` riêng của không gian làm việc vẫn mở được các kho riêng tư của nó. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (trống)                     | Bot token từ @BotFather cho một bot Telegram dùng chung toàn máy chủ (kết nối và đăng ký bằng một chạm từ Telegram). Xem [Ứng dụng chat](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (trống)                  | Khóa bí mật ngẫu nhiên (16 ký tự trở lên) dùng để xác minh lệnh gọi webhook Telegram cho bot dùng chung. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (trống) | Một ứng dụng Discord dùng chung toàn máy chủ: mọi người đăng nhập bằng Discord một lần, rồi nhắn tin riêng cho bot hoặc dùng `/ask`. Đặt trên API và worker; worker giữ một kết nối Gateway. Xem [Ứng dụng chat](/guide/chat-apps#casama-s-discord-bot) và `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (trống)                  | Lời mời vào máy chủ Discord của bạn, đưa ra khi bot không thể mở tin nhắn riêng với người không chung máy chủ Discord nào với nó. |
| `EMAIL_SIGNUP_NAME`           | (trống)                     | Phần trước @ (ví dụ `get`) trên tên miền thư của bạn, dùng để bắt đầu và trò chuyện qua email. Xem [Gửi email cho Casama](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Số email thiết lập/kết nối tối đa được gửi mỗi ngày từ địa chỉ `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (trống)                     | Access token của Trang Facebook cho bot Messenger dùng chung toàn máy chủ tại `/hooks/messenger/hosted`. Xem [Casama trên Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (trống)                     | App secret của Meta dùng để xác minh `X-Hub-Signature-256` trên webhook Messenger dùng chung. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (trống)                   | Verify token ngẫu nhiên (16 ký tự trở lên) cho bước bắt tay webhook của Meta trên `/hooks/messenger/hosted`. |

Thẻ bản đồ trong cuộc trò chuyện dùng khóa lúc dựng trong ứng dụng, không phải cài đặt máy chủ; xem [Thẻ bản đồ](/develop/contributing#map-cards).

Đăng ký `https://casama.example.com/oauth/callback` làm redirect URI trong mỗi ứng dụng OAuth. Xem [Kết nối](/guide/connections).

### Kho mẫu

Các cài đặt của Kho mẫu ngoài `GALLERY_URL`. Giá trị mặc định phù hợp với hầu hết máy chủ.

| Tên                   | Mặc định                                    | Tác dụng |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Kho mẫu có bắt buộc phải được ký hay không. `required`: máy chủ chỉ tin danh mục có `manifest.sig` khớp với khóa công khai, nếu không thì hiển thị Kho mẫu là không khả dụng. `optional`: kiểm tra chữ ký khi danh mục có chữ ký (chữ ký không khớp vẫn khiến nó không khả dụng). `off`: không bao giờ kiểm tra. Khi không có khóa công khai, giá trị là tắt. |
| `GALLERY_PUBLIC_KEY`   | (trống)                                    | Khóa công khai Ed25519 của danh mục, dạng base64 của 32 byte thô. Để trống: khóa riêng của Casama cho `GALLERY_URL` mặc định, không có khóa cho mọi địa chỉ khác. Đặt nó khi bạn tự ký danh mục của mình (`GALLERY_SIGNING_KEY` trong CI của danh mục). |
| `GALLERY_SOURCES`      | (trống)                                    | Thêm danh mục bên cạnh danh mục chính, phân cách bằng dấu phẩy: `url`, `name=url`, hoặc `name=url#<base64 public key>`. Các mục của chúng hiện với id như `team:weekly-review`. Mỗi thư mục được bố trí giống Kho mẫu và được kiểm tra bằng cùng lệnh `node gallery/check.mjs`. Nếu một danh mục không kết nối được, chỉ các mục của nó bị thiếu. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Nguồn của các con số “120 người đang dùng” trên các mục trong Kho mẫu. Đây là số liệu tổng hợp công khai của Casama (không hiển thị số dưới 10 người). `off` ẩn chúng. Lượt cài đặt trên máy chủ của bạn không được gửi đi đâu cả. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Nơi **Gửi lên Kho mẫu** mở pull request (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (trống)                                    | Token GitHub có thể đẩy nhánh và mở pull request trên kho đó. Để trống: **Gửi lên Kho mẫu** bị tắt trên máy chủ này. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Chỉ Casama Cloud (bật thanh toán): tín dụng cho những người có mục đã gửi đạt đến số người dùng hoạt động tương ứng, dạng JSON (người dùng hoạt động → tín dụng). Mỗi mục nhận mỗi mốc một lần. `off` tắt phần thưởng. Chỉ những người có email đã xác nhận, tài khoản ít nhất 7 ngày tuổi và có lượt chạy thành công với mục đó mới được tính (tác giả của mục thì không bao giờ), và mỗi người đóng góp được trả tối đa $110 mỗi tháng dương lịch (UTC); phần còn lại được ghi nhận và trả vào tháng sau. |

Máy chủ ngoại tuyến có thể đọc một bản sao cục bộ: trỏ `GALLERY_URL` đến một thư mục bạn phục vụ, tạo bằng `casama gallery mirror <dir>`, lệnh này kiểm tra chữ ký khi tải về.

## Thanh toán

Thanh toán dành cho Casama Cloud. Tệp compose đi kèm đặt `BILLING_ENABLED=false` cho API và worker, nên không có gói Cloud, paywall hay giới hạn tín dụng, và không cài đặt thanh toán nào được áp dụng. Những gì máy chủ của bạn cho phép đến từ [giấy phép](/self-hosting/licenses) của nó. Các cài đặt có `auto` theo thanh toán vẫn giữ hành vi tự lưu trữ: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` và `REFERRALS` vẫn tắt, còn `CHATGPT_SIGN_IN` vẫn bật.

Gói miễn phí và mã quà tặng (`scripts/comps.sh`, các route `/v1/admin/comps`) cũng là một phần của thanh toán: chúng tắt cho đến khi chủ sở hữu instance bật lên, và máy chủ không có thanh toán thì không có gì để tặng. `COMP_LINK_BASE` (mặc định `https://casama.ai/g`) là nơi liên kết của mã quà tặng mới trỏ đến.

Thời gian máy tính được ghi theo chi phí của bên vận hành nó: E2B và Daytona theo giá công bố, Docker theo một phần chi phí máy chủ. Đổi giá bằng `COMPUTER_RATES`, dạng JSON theo nhà cung cấp (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), tính bằng USD cho mỗi vCPU-giờ và mỗi GB-giờ: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Mức giá lưu trong bảng chi phí của bảng điều khiển quản trị được ưu tiên hơn `COMPUTER_RATES` (xem bên dưới).

### Mô hình, giá và danh sách trong bảng điều khiển quản trị

Chủ sở hữu instance có thể thay đổi các mục này trong bảng điều khiển quản trị mà không cần bản phát hành hay khởi động lại (D-373, D-374). Mỗi mục mở ra dưới dạng JSON, kèm giá trị có sẵn bên cạnh để sao chép; khi lưu, mọi dòng đều được kiểm tra và toàn bộ giá trị bị từ chối kèm danh sách lỗi nếu có, và mọi tiến trình nhận giá trị đã lưu trong vòng một phút. Giá trị trống nghĩa là dùng giá trị có sẵn. Dòng mà máy chủ mới hơn hoặc cũ hơn không đọc được sẽ bị bỏ qua và giá trị có sẵn được dùng thay.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Ở đâu | Nội dung | Ưu tiên hơn |
| --- | --- | --- |
| Dịch vụ > Danh mục mô hình | Mô hình mặc định, nhỏ, thử nghiệm và nổi bật cho từng nhà cung cấp; các dòng giá và khả năng (một id chính xác, hoặc regex `pattern`); giá hình ảnh cho các mô hình OpenRouter. Giá tính bằng USD cho mỗi triệu token (cho mỗi hình với giá hình ảnh) và từ chối giá trị trên $1,000 ($5 một hình). | Các dòng trong mã. Giá mà bảng giá trực tiếp của nhà cung cấp báo cáo vẫn được ưu tiên hơn một dòng; `DEFAULT_MODEL_OPENROUTER` và `DEFAULT_MODEL_OPENAI` vẫn được ưu tiên hơn mặc định của danh mục. |
| Giá > Bảng chi phí | Giọng nói (chuyển giọng nói thành văn bản theo phút, giọng nói Gemini theo nghìn ký tự, Gemini Live theo phút), giá token Gemini Live, giá máy tính theo nhà cung cấp, media (một hình, video theo giây); và các đuôi tên miền đang bán cùng giới hạn mua (3 trong tháng đầu của không gian làm việc, sau đó 10 mỗi tháng). | Các giá trị trong mã; `COMPUTER_RATES` cho máy tính và `CASAMA_DOMAINS_TLDS` cho đuôi tên miền (cả hai được dùng khi chưa lưu gì). Lưu `"domain_tlds": null` để quay lại dùng chúng. |
| Dịch vụ > Trang web của bộ bảo vệ trình duyệt | Các host được thêm vào những loại mặc định tắt của bộ bảo vệ: `banking`, `health`, `passwords`, `government`. | Không gì cả: chúng chỉ bổ sung. Danh sách trong mã luôn được kiểm tra, và mọi người vẫn có thể bật lại một loại. Tiện ích mở rộng Chrome đọc chúng từ `GET /v1/browser-guard` mỗi giờ một lần. |
| Dịch vụ > Giới hạn cuộc gọi | Cuộc gọi trực tiếp và chuông của bot (D-426): `silence_seconds` (60; 20–900) trước khi cuộc gọi im lặng bị ngắt, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) trước khi máy chủ kết thúc cuộc gọi mà ứng dụng đã ngừng gửi heartbeat, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) trước giới hạn khi bot cảnh báo người dùng, `ring_daily_cap` (3; 0–20, 0 nghĩa là bot không bao giờ gọi) số lần một người được gọi mỗi ngày, `ring_cooldown_minutes` (30; 0–1440) trước khi bot gọi lại cùng người đó. Cũng có `GET`/`PUT /v1/admin/call-limits` với `{"limits": {...}}`. | Giá trị mặc định trong mã. Giá trị ngoài phạm vi bị từ chối khi lưu; heartbeat được giữ tối đa bằng một phần ba `abandoned_seconds`, và cảnh báo tối đa bằng một nửa cuộc gọi dài nhất. Ứng dụng lấy giới hạn im lặng và heartbeat từ cuộc gọi tiếp theo chúng bắt đầu. |

Đổi giá sẽ thay đổi chi phí sử dụng từ thời điểm đó, không thay đổi những gì đã tính phí. Các nhà cung cấp trên màn hình khóa mô hình (nhà cung cấp nào được đưa ra cho trò chuyện và nhà cung cấp nào là khóa khác, theo thứ tự nào, với gợi ý nào) đến từ `/v1/config` của máy chủ dưới dạng `key_providers`; ứng dụng cũ hơn giữ danh sách riêng của chúng.

Prompt tin chủ động và prompt thiết lập không nằm trong bảng điều khiển quản trị: chúng là nội dung của Kho mẫu, được thay đổi qua pull request đã duyệt, với văn bản có sẵn làm phương án dự phòng. Xem [Định dạng danh mục Kho mẫu](/develop/gallery-format#prompts).

### Cài đặt chỉ Casama Cloud dùng

Máy chủ đọc các cài đặt này, và tệp compose truyền phần lớn chúng, nhưng chúng chỉ có tác dụng với `BILLING_ENABLED=true`. Hãy để trống trên máy chủ của bạn.

| Tên | Dùng để làm gì |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Thanh toán trên web, và trong App Store và Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Phần thưởng mời bạn bè |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: mã nhà sáng tạo và hoa hồng (bật cùng thanh toán; chi trả qua Tolt) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Kiểm soát lạm dụng khi đăng ký |
| `CASAMA_LINK_CLOUD` | Cung cấp Casama Link cho các máy chủ khác (bật theo mặc định khi bật thanh toán) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Nơi lệnh gọi mô hình và máy tính của các máy chủ đã liên kết được chuyển đến, và chi phí của chúng |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Những nhà cung cấp OpenRouter nào phục vụ lệnh gọi trên `CLOUD_MODEL_UPSTREAM_KEY`. Một mô hình được nhiều nhà cung cấp bán với giá chênh nhau nhiều lần, và mỗi nhà cung cấp giữ bộ nhớ đệm prompt riêng. `price` (mặc định) thử nhà cung cấp rẻ nhất trước, `throughput` và `latency` xếp hạng theo tốc độ, còn `off` để OpenRouter tự phân bổ giữa các nhà cung cấp. `CLOUD_MODEL_PROVIDERS` là danh sách tag nhà cung cấp phân cách bằng dấu phẩy, được thử trước các nhà cung cấp còn lại, theo thứ tự (ví dụ `wafer,deepinfra/fp8`). Khóa OpenRouter riêng của không gian làm việc không bị ảnh hưởng |
| `CLOUD_MODEL_CHAT_SORT` | Một cách sắp xếp khác (`price`, `throughput` hoặc `latency`) cho các bước mô hình trong cuộc trò chuyện mà một người đang chờ. Trong thử nghiệm của chúng tôi, `throughput` trả lời nhanh hơn khoảng 2,4 lần với giá khoảng gấp 3. Quy trình, tin chủ động và công việc nền vẫn dùng `CLOUD_MODEL_PROVIDER_SORT`. Mặc định chưa đặt: cuộc trò chuyện cũng dùng cách sắp xếp đó |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Các độ chính xác mà OpenRouter có thể dùng để phục vụ các bước trò chuyện đó. Khi chưa đặt, các host 4 và 6 bit (int4, fp4, mxfp4, nvfp4, fp6) bị loại vì chúng tôi chưa kiểm thử lệnh gọi công cụ của chúng, còn các host không công bố thì vẫn được giữ. Danh sách phân cách bằng dấu phẩy (ví dụ `fp8,bf16`) sẽ thay thế mặc định này; `off` cho phép mọi độ chính xác. Quy trình và công việc nền không bị ảnh hưởng |
| `CLOUD_MODEL_SMART` | Mô hình mạnh hơn cho một lệnh gọi mô hình duy nhất khi lượt chạy bị kẹt: cùng một bước thất bại hai lần liên tiếp, hoặc hai bước liên tiếp phải chuyển cho người dùng. Sau đó lượt chạy quay lại mô hình của chính nó. Chỉ những lượt chạy trên khóa OpenRouter dùng chung của máy chủ với mô hình mặc định mới dùng nó, không bao giờ là khóa riêng hay mô hình đã chọn của không gian làm việc. Mô hình phải được cho phép trên khóa OpenRouter đó (khóa có danh sách mô hình cho phép sẽ từ chối nó, và lệnh gọi quay về mô hình của chính lượt chạy). Mặc định chưa đặt: tắt |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | Zone và tài khoản Cloudflare giữ địa chỉ và tunnel của các máy chủ đã liên kết |
| `CASAMA_LINK_SIGN_IN_URL` | Nơi quản trị viên không gian làm việc phê duyệt mã liên kết (mặc định `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Gỡ tunnel của các máy chủ đã ngừng báo trạng thái (`off`, `dry-run` hoặc `on`; sau 14 ngày) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Khi nào chủ sở hữu instance được cảnh báo về số lượng tunnel và bản ghi DNS (700 tunnel, 200 bản ghi) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Relay cho xem trực tiếp khi không ở cạnh máy tính (dịch vụ TURN của Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Bán lại dữ liệu trả phí qua Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Trợ giúp và hỗ trợ: nơi tin nhắn từ ứng dụng được gửi đến (mặc định support@casama.ai, gửi bằng cài đặt email của bạn) và trợ lý hỗ trợ miễn phí, chạy trên `CLOUD_MODEL_UPSTREAM_KEY` (mô hình, mức chi tối đa mỗi ngày $10, 60 tin nhắn mỗi người mỗi ngày, tài liệu mà nó cập nhật từ đó) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Casama Help trên các trang web công khai, cho khách truy cập chưa đăng nhập: trả lời dựa trên tài liệu, không xem được tài khoản nào. Trong production, nó chỉ chạy khi có khóa Cloudflare Turnstile, nên sẽ tắt trừ khi bạn đặt chúng. Khóa mô hình riêng (nếu không thì `CLOUD_MODEL_UPSTREAM_KEY`), mô hình, mức chi tối đa mỗi ngày ($5), số tin nhắn một địa chỉ khách truy cập được gửi mỗi ngày (20) và các trang được phép gọi nó |
| `ABUSE_INBOX` | Nơi báo cáo từ trong ứng dụng được gửi qua email (mặc định abuse@casama.ai); chúng cũng hiện trong Bảng điều khiển quản trị > Báo cáo |
| `WEB_RISK_API_KEY` | Khóa API Google Cloud đã bật Web Risk API. Khi đó, các trang và trang web công khai cũng được kiểm tra với danh sách phần mềm độc hại và lừa đảo của Google khi mới tạo hoặc thay đổi, và kiểm tra lại hằng tuần; trang nằm trong danh sách sẽ bị giữ lại (“This page is under review”) cho đến khi bạn chấp thuận hoặc gỡ nó xuống trong Admin console > Reports (bảng điều khiển quản trị > báo cáo). Miễn phí cho 100.000 lượt tra cứu đầu tiên mỗi tháng (sau đó $0.50 cho 1.000 lượt); worker dừng ở 95.000 lượt mỗi tháng. Chưa đặt: chỉ chạy kiểm tra mẫu lừa đảo có sẵn (trường mật khẩu hoặc thẻ trên trang chưa đầy 7 ngày tuổi, hoặc tên thương hiệu lớn kèm từ đăng nhập trong tiêu đề trang) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Email về gói và giao dịch mua (sắp hết dùng thử, thanh toán thất bại, gói đã kết thúc, sắp hết tín dụng) và một chuỗi email chào mừng ngắn. Email chào mừng và mẹo chỉ được gửi khi đặt `EMAIL_POSTAL_ADDRESS`, và mỗi email đều có nút hủy đăng ký bằng một lần bấm |

## Casama Link

Casama Link kết nối máy chủ của bạn với một không gian làm việc Casama Cloud. Xem [Tổng quan về Casama Link](/guide/casama-link).

| Tên                | Mặc định   | Tác dụng                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (trống)   | Địa chỉ của Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (trống)   | Khóa Casama Link của máy chủ (`kcc_...`). Để trống: Casama Link tắt. Máy chủ lưu nó vào Vault một lần, rồi đọc từ đó. |

Mô hình Casama Cloud không cần hai giá trị này. **Cài đặt → Mô hình → Casama Cloud** (hoặc `casama selfhost cloud-models on`) tự lưu khóa vào Vault và không bao giờ khởi động lại máy chủ. Nếu không có `CASAMA_CLOUD_URL`, máy chủ dùng `CASAMA_LICENSE_SERVER` (mặc định `https://api.casama.ai`) làm địa chỉ của Casama Cloud.

Khi đặt cả hai:

- thông báo đi qua Casama Cloud khi khóa có thể gửi chúng và `FCM_SERVICE_ACCOUNT` để trống;
- nhà cung cấp máy tính `casama-cloud` khả dụng, nếu khóa có phạm vi `computers`;
- không gian làm việc có thể thêm khóa mô hình OpenRouter có base URL là `<cloud>/link/v1/models` và khóa là khóa Casama Link, nếu khóa có phạm vi `models`.

Xem [Máy tính và tín dụng đám mây](/self-hosting/casama-link-cloud).

**Truy cập từ xa.** `casama selfhost remote on` (hoặc **Dùng trên điện thoại** trong ứng dụng máy tính) ghi các cài đặt bên dưới cùng hai cài đặt trên, và thay đổi cài đặt địa chỉ và đăng ký. Đừng tự đặt chúng; xem [Những gì được đặt](/self-hosting/remote-access#what-gets-set).

| Tên                     | Mặc định   | Tác dụng                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: máy chủ giữ một địa chỉ công khai qua Casama Link, container `connector` chạy (profile Compose `link`) và container `turn` chuyển tiếp đến relay của Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (trống)   | ID của máy chủ này tại Casama Cloud. Cùng ID sẽ có cùng địa chỉ.    |
| `CASAMA_LOCAL_URL`       | (trống)   | Địa chỉ trên chính máy tính của máy chủ, mà ứng dụng trên máy đó tiếp tục dùng. |
| `SIGNUP_INVITED_ONLY`    | (trống)   | `true`: chỉ địa chỉ email có lời mời vào không gian làm việc đang chờ mới tạo được tài khoản. Cần hook đăng ký. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Nơi container `turn` chuyển tiếp máy tính của bot cho xem trực tiếp khi không ở cạnh máy tính. Phải khớp với relay của Casama Cloud. |

Compose cũng đặt `CASAMA_LINK_TOKEN_FILE` (`/link/token`, nơi API giữ khóa bí mật của connector trên volume `link`) và `CONNECTOR_URL` (`http://connector:2000`, kiểm tra sẵn sàng của connector) cho API.

## Trang web và tên miền

Trang web là một trang được đưa lên web tại địa chỉ riêng (xem [Trang web và tên miền](/guide/sites-and-domains)). Trang web được phục vụ qua cổng pages (`PAGES_PORT`, 8790 trong Compose), cùng tiến trình phục vụ `PAGES_URL`, được chọn theo tên host của yêu cầu.

Địa chỉ trang web tắt cho đến khi bạn đặt một tên miền cho trang web:

1. Chọn một tên miền chỉ dùng cho trang web, không bao giờ là tên miền của ứng dụng hay API: một trang web ở đó có thể đọc cookie của ứng dụng. Ví dụ `sites.example.com`, hoặc một tên miền riêng.
2. Trỏ một bản ghi wildcard đến cổng pages: `*.sites.example.com` và `sites.example.com` về máy chủ (hoặc về tunnel hay proxy chuyển tiếp chúng đến cổng 8790), với chứng chỉ wildcard. Khi đứng sau Cloudflare Tunnel, một quy tắc ingress bắt mọi địa chỉ đến `http://api:8790` là đủ cho mọi địa chỉ.
3. Đặt `CASAMA_SITES_ZONE=sites.example.com` và khởi động lại API.

| Tên                | Mặc định            | Tác dụng                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (trống: tắt trang web) | Tên miền cho trang web. Mỗi trang web có địa chỉ `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (trống)     | Địa chỉ mà mọi người trỏ tên miền gốc (`example.com`) đến khi kết nối tên miền của riêng họ. |
| `CASAMA_SITES_SERVER_IPV6` | (trống)     | Tương tự cho IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: bản ghi của tên miền gốc trỏ về máy chủ và tên miền được chuyển tiếp sang `www`. `aname`: nhà cung cấp DNS của người dùng làm phẳng CNAME tại tên miền gốc (ALIAS/ANAME), và tên miền gốc được phục vụ trực tiếp. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare và Google | Các resolver DNS-over-HTTPS dùng để kiểm tra bản ghi của tên miền đã kết nối, phân cách bằng dấu phẩy. |

Trang web không thể dùng tên `www`, `mail`, `api` và các tên khác dành riêng cho máy chủ; cũng không thể dùng các tên bắt đầu bằng `d-` theo sau là 16 ký tự, vốn dành cho tên miền đã kết nối.

### Tên miền đã kết nối

Mọi người có thể đặt trang web trên tên miền riêng khi máy chủ của bạn có thể tạo chứng chỉ cho bất kỳ tên host nào. Chọn một cách:

- **Lớp biên của riêng bạn** (`CASAMA_SITES_OWN_EDGE=true`): Caddy của stack tạo chứng chỉ vào lần đầu một tên được mở, sau khi hỏi API (`http://api:8787/internal/tls-ask`), API chỉ đồng ý với địa chỉ trang web đang hoạt động hoặc host của tên miền mà nó có bằng chứng sở hữu. Cùng công tắc đó bật trang bắt mọi địa chỉ của Caddy (`sites-edge-true.caddy`), nên cách này cũng phục vụ các địa chỉ thuộc tên miền trang web của bạn. Cổng 80 và 443 phải đến thẳng Caddy, không qua tunnel. Mọi người thêm bản ghi `A`/`AAAA` trỏ đến `CASAMA_SITES_SERVER_IPV4`/`IPV6` (hoặc CNAME đến host pages của bạn) và một bản ghi `TXT` chứng minh tên miền là của họ.
- **Cloudflare for SaaS** (ba cài đặt `CASAMA_SITES_CF_*`): Cloudflare tạo chứng chỉ cho các tên host tùy chỉnh trên zone của tên miền trang web, và bạn vẫn tiếp tục dùng tunnel.

| Tên                      | Mặc định   | Tác dụng                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: Caddy của riêng bạn tạo chứng chỉ (TLS theo yêu cầu).        |
| `CASAMA_SITES_CF_ZONE_ID` | (trống)   | Zone Cloudflare của tên miền trang web, đã bật Cloudflare for SaaS.      |
| `CASAMA_SITES_CF_API_TOKEN` | (trống) | Token có quyền SSL and Certificates: Edit chỉ trên zone đó.            |
| `CASAMA_SITES_CF_API_URL` | API của Cloudflare | Chỉ dùng cho kiểm thử.                                                 |

Nếu không có cách nào, **Dùng tên miền của bạn** sẽ không hiện. Mua tên miền qua Casama chỉ dành cho Casama Cloud và vẫn tắt trên máy chủ tự lưu trữ trừ khi bạn thiết lập tài khoản nhà đăng ký tên miền (xem `docs/DOMAINS-RUNBOOK.md` trong kho mã).

## Telemetry và khả năng quan sát

| Tên                           | Mặc định                                   | Tác dụng                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` gửi số liệu đếm ẩn danh mỗi tuần một lần (xem bên dưới).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Nơi gửi telemetry.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry nếu đặt `SENTRY_DSN`, nếu không thì PostHog nếu đặt `POSTHOG_API_KEY`, nếu không thì không gì cả), `sentry`, `posthog` hoặc `none`. |
| `SENTRY_DSN`                   | (trống)                                   | DSN theo giao thức Sentry: sentry.io, Sentry tự lưu trữ hoặc GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (trống)                                   | Project key PostHog cho báo cáo lỗi (và cho phân tích sản phẩm khi `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` gửi sự kiện sản phẩm và bản tóm tắt hằng ngày đến công cụ phân tích của bạn: PostHog, Google Analytics 4, hoặc cả hai (Casama Cloud bật tùy chọn này). Cần khóa của ít nhất một công cụ. Người và không gian làm việc đã từ chối sẽ được bỏ qua. |
| `ANALYTICS_PROVIDERS`          | (mọi nhà cung cấp có khóa)                | Những nhà cung cấp nào nhận sự kiện sản phẩm: `posthog`, `ga4`, `posthog,ga4` hoặc `none`. Để trống để dùng mọi nhà cung cấp đã đặt khóa. |
| `GA4_MEASUREMENT_ID`           | (trống)                                   | Google Analytics 4 (miễn phí): measurement id (`G-…`) của một web data stream cho sự kiện máy chủ.                       |
| `GA4_API_SECRET`               | (trống)                                   | Measurement Protocol API secret cho stream đó (Admin → Data streams → stream đó → Measurement Protocol API secrets). |
| `GA4_PROPERTY_ID`              | (trống)                                   | Tùy chọn. Property id GA4 dạng số: cùng với cài đặt bên dưới, tài khoản bị xóa vĩnh viễn cũng sẽ bị xóa khỏi GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (trống)                                   | Khóa JSON của một service account Google có quyền Editor trên property đó, cho các thao tác xóa đó.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Tag `environment` trên sự kiện phân tích và lỗi: `production`, `staging` hoặc `development`.                       |
| `INTERNAL_EMAILS`              | (trống)                                   | Địa chỉ email của các tài khoản riêng và tài khoản thử nghiệm của bạn, phân cách bằng dấu phẩy. Sự kiện của chúng được đánh dấu là nội bộ (`is_internal` trong PostHog, `traffic_type=internal` trong Google Analytics) để bạn lọc ra. Các địa chỉ không bao giờ được gửi đến dịch vụ nào trong hai dịch vụ đó. |
| `INTERNAL_EMAIL_DOMAINS`       | (trống)                                   | Tương tự, cho toàn bộ tên miền (`example.com`). So khớp không phân biệt chữ hoa chữ thường.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (trống)                                   | Tùy chọn. Personal API key PostHog có quyền ghi person: khi một tài khoản bị xóa vĩnh viễn, person và sự kiện PostHog của nó cũng bị xóa. |
| `POSTHOG_PROJECT_ID`           | (trống)                                   | Project PostHog mà khóa trên thuộc về.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Địa chỉ ứng dụng PostHog để xóa person (địa chỉ theo region của bạn hoặc địa chỉ tự lưu trữ).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Địa chỉ ingest của PostHog, cho region khác hoặc PostHog tự lưu trữ.                                               |
| `LOG_LEVEL`                    | `info`                                    | Mức chi tiết log của API và worker: `debug`, `info`, `warn` hoặc `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (trống)                                   | Gửi trace đến một OpenTelemetry collector.                                                                           |
| `LANGFUSE_BASE_URL`            | (trống)                                   | Địa chỉ Langfuse. Khi đặt đủ ba cài đặt Langfuse, các lượt chạy gửi LLM trace (không gian làm việc có thể từ chối).                   |
| `LANGFUSE_PUBLIC_KEY`          | (trống)                                   | Khóa công khai Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (trống)                                   | Khóa bí mật Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Tự tạo                                 | Bearer token cho số liệu Prometheus tại `/metrics`. Nếu không có, `/metrics` tắt trong production.                     |

**Telemetry** tắt trừ khi bạn bật lên. Với `TELEMETRY=on`, mỗi tuần một lần worker gửi một instance id ngẫu nhiên, phiên bản Casama và hai con số: số bot và số người dùng hoạt động trong 7 ngày qua. Không gì khác: không tên, email, nội dung, khóa hay địa chỉ.

**Phân tích sản phẩm** chỉ được gửi đến nơi bạn chỉ định. Mỗi nhà cung cấp được bật khi đặt khóa của nó; `ANALYTICS_PROVIDERS` chọn giữa chúng trong một dòng (ví dụ `ga4` để chỉ dùng Google Analytics, hoặc `none` để dừng tất cả mà vẫn giữ khóa). GA4 chỉ nhận sự kiện gắn với một người: sự kiện cấp không gian làm việc và bản tóm tắt hằng ngày chỉ ở PostHog. Ứng dụng bạn tự dựng chỉ gửi dữ liệu phân tích khi `client/config/telemetry.json` của chúng chỉ định một nhà cung cấp (xem README của client).

**Báo cáo lỗi** được làm sạch trước khi gửi đi: nội dung yêu cầu, header, cookie và người dùng bị loại bỏ, và các giá trị trông giống khóa bí mật cùng email bị che đi. Ứng dụng bạn tự dựng cũng có thể báo cáo đến Firebase Crashlytics của riêng bạn với `CRASHLYTICS_ENABLED=true` trong `client/config/telemetry.json` (iOS, Android và macOS); nó tuân theo công tắc “Chia sẻ dữ liệu sử dụng và báo cáo sự cố” của ứng dụng.

### Trình báo cáo sự cố nào chạy

Mỗi ứng dụng chỉ chạy một trình báo cáo sự cố tại một thời điểm (D-417): Sentry, Firebase Crashlytics hoặc theo dõi lỗi PostHog, hoặc không có. Hai trình cùng lúc sẽ tranh nhau tín hiệu sự cố native và chia cùng một sự cố ra hai bảng điều khiển. Bản dựng ứng dụng của bạn quyết định những gì chúng chạy được: Sentry cần `SENTRY_DSN`, PostHog cần `POSTHOG_API_KEY`, Crashlytics cần `CRASHLYTICS_ENABLED=true` và một project Firebase và chỉ chạy trên iOS, Android và macOS, còn `ERROR_REPORTING=none` loại trừ tất cả.

Bạn có thể đổi trình nào chạy mà không cần bản dựng mới, từ cài đặt ứng dụng từ xa trong Admin → App settings ([Cài đặt ứng dụng từ xa](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Các khóa là `default` và các nền tảng `ios`, `android`, `macos`, `windows`, `linux` và `web`; giá trị là `sentry`, `crashlytics`, `posthog` hoặc `none`. Ở mỗi lần khởi động, trước khi trình báo cáo nào chạy, ứng dụng chọn:

1. giá trị của nền tảng này, nếu không thì `default`, từ cài đặt đã lưu ở lần kiểm tra trước;
2. nếu chưa đặt, hoặc bản dựng không chạy được nó trên nền tảng này, thì dùng `ERROR_REPORTING` của chính bản dựng (`auto` nghĩa là Sentry khi có DSN, nếu không thì PostHog khi có khóa);
3. nếu bản dựng cũng không chạy được cái đó, thì không có trình nào.

`none` luôn tắt báo cáo sự cố. Thay đổi đến ứng dụng trong vòng nửa giờ và có hiệu lực ở lần khởi động tiếp theo; ứng dụng không biết cài đặt này sẽ bỏ qua nó. Công tắc “Chia sẻ dữ liệu sử dụng và báo cáo sự cố” vẫn tắt được trình báo cáo đã chọn. Phân tích sản phẩm của PostHog không phụ thuộc vào cài đặt này. Bản dựng chính thức tải ký hiệu sự cố lên mọi trình báo cáo đã được thiết lập (scripts/upload-symbols.sh), nên việc chuyển đổi không bao giờ khiến sự cố không đọc được. Thông tin hỗ trợ (Cài đặt → Trợ giúp) hiện trình báo cáo đang dùng.

## Sao lưu và cảnh báo

Các cài đặt này được profile `backup` và `monitoring` tùy chọn đọc, không phải máy chủ. Chúng được giải thích trong trang Vận hành.

| Tên | Tác dụng |
| --- | --- |
| `CASAMA_BACKUPS` | `on` khi bạn đã cài đặt với `--backups`, để chạy lại trình cài đặt vẫn giữ profile `backup`. |
| `BACKUP_*` | Nơi và thời điểm container `backup` tải lên. Xem [Sao lưu ngoài máy chủ](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Nơi Alertmanager gửi email cảnh báo, qua các cài đặt SMTP ở trên. Xem [Cảnh báo](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Được `casama selfhost backup` đọc từ shell của bạn, không phải từ `.env`: người nhận age cho `--encrypt`. |

## Kho lưu bí mật

Theo mặc định, các bí mật có tên của bot nằm trong Supabase Vault trong cơ sở dữ liệu của bạn. Quản trị viên không gian làm việc có thể giữ chúng trong Infisical thay thế, ở cài đặt không gian làm việc → **Nơi lưu bí mật**, với client id và secret của một machine identity. Không có cài đặt máy chủ nào cho việc này. Các thông tin đăng nhập khác của Casama (khóa mô hình, token kết nối) vẫn ở trong Vault dù chọn cách nào.

## Khóa mã hóa

Mã hóa khi lưu trữ niêm phong nội dung tin nhắn, sự kiện lượt chạy, ký ức, bản tóm tắt, nội dung phiếu việc, trang và kiến thức trong Postgres. Tính năng này tắt theo mặc định và được chủ sở hữu bật cho từng không gian làm việc, khi máy chủ đã có khóa.

| Tên                               | Mặc định         | Tác dụng                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (tự tạo)     | Khóa máy chủ bọc các khóa của không gian làm việc: 32 byte, base64. `install.sh` tạo một khóa trừ khi đặt KMS; hãy sao lưu nó. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (trống)         | Các khóa cũ hơn trong lúc xoay vòng, phân cách bằng dấu phẩy.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (trống)         | Dùng AWS KMS thay thế: id hoặc ARN của khóa.                                                                       |
| `CONTENT_KMS_REGION`               | (trống)         | Region của khóa KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (trống)         | Thông tin đăng nhập AWS cho KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (trống)         | Thông tin đăng nhập AWS cho KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (trống)         | Session token tùy chọn cho thông tin đăng nhập tạm thời.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (tắt)    | `on` chỉ lưu dữ liệu sức khỏe cho các không gian làm việc đã bật mã hóa khi lưu trữ.                                         |

::: danger Sao lưu khóa
Không có khóa, nội dung đã mã hóa không thể đọc được. Hãy giữ một bản sao ở nơi khác ngoài máy chủ.
:::

**Xoay vòng khóa máy chủ:**

1. Tạo khóa mới bằng `openssl rand -base64 32`.
2. Chuyển giá trị hiện tại sang `CONTENT_ENCRYPTION_KEY_PREVIOUS` và đặt khóa mới vào `CONTENT_ENCRYPTION_KEY`.
3. Chạy `casama selfhost up`.
4. Chờ ít nhất một giờ. Tác vụ bảo trì hằng giờ của worker bọc lại mọi khóa không gian làm việc vẫn còn dùng khóa máy chủ cũ. Chủ sở hữu cũng có thể xoay vòng không gian làm việc của mình ngay trong cài đặt không gian làm việc.
5. Xóa `CONTENT_ENCRYPTION_KEY_PREVIOUS` và chạy lại `casama selfhost up`.

Việc xoay vòng bọc lại khóa không gian làm việc và khóa Giới thiệu về bạn của mọi người; nó không ghi lại các dòng dữ liệu. Tìm kiếm không thể xem bên trong văn bản đã niêm phong: tìm kiếm trí nhớ và kiến thức chỉ dùng embedding, vốn không được mã hóa.

**Nếu cơ sở dữ liệu bị rò rỉ:** xoay vòng khóa máy chủ là không đủ, vì bản sao cơ sở dữ liệu cộng với khóa máy chủ cũ vẫn mở được các khóa dữ liệu cũ. Hãy thay cả khóa dữ liệu:

1. Xoay vòng khóa máy chủ như trên.
2. Với tư cách chủ sở hữu instance, gọi `POST /v1/admin/encryption/replace-keys`. Lệnh này thay khóa dữ liệu của mọi không gian làm việc và khóa Giới thiệu về bạn của mọi người. Chủ sở hữu không gian làm việc có thể làm tương tự cho một không gian làm việc bằng `POST /v1/orgs/{id}/encryption/replace-key`.
3. Worker mã hóa lại mọi dòng sang khóa mới ở chế độ nền, 500 dòng mỗi cột mỗi phút. Các dòng được giải mã và mã hóa lại trong máy chủ, không bao giờ trong Postgres, và vẫn đọc bình thường trong suốt thời gian đó. Trạng thái mã hóa của không gian làm việc hiện `rekeying: true` cho đến khi xong.
4. Khóa cũ bị xóa 15 phút sau khi dòng cuối cùng của nó được chuyển, khi không còn nơi nào trong cơ sở dữ liệu giữ giá trị được mã hóa bằng nó.

Nội dung trong bản sao bị rò rỉ vẫn đọc được với bất kỳ ai có nó; thay khóa bảo vệ mọi thứ từ thời điểm đó trở đi.

## Chuyển tiếp nhật ký kiểm tra và tính năng doanh nghiệp

Đăng nhập một lần SAML, xuất nhật ký kiểm tra và chuyển tiếp nhật ký kiểm tra cần giấy phép doanh nghiệp có bao gồm chúng (giấy phép năm có thêm đăng nhập một lần và chuyển tiếp nhật ký kiểm tra). Khóa được đặt trong `CASAMA_LICENSE_KEY` hoặc nhập trong ứng dụng; xem [Giấy phép](/self-hosting/licenses). Xem [Chuyển tiếp nhật ký kiểm tra](/self-hosting/operations#audit-log-forwarding).

## Quyền riêng tư và lưu giữ

| Tên                           | Mặc định   | Tác dụng                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Số ngày từ khi yêu cầu xóa tài khoản đến khi xóa vĩnh viễn (0 đến 30).                                            |

Tài khoản đã xóa bị xóa vĩnh viễn cùng các không gian làm việc mà họ là chủ sở hữu duy nhất và các snapshot máy tính của họ. Sự kiện lượt chạy được giữ theo cài đặt lưu giữ của từng không gian làm việc (mặc định 180 ngày). Xem [Quyền riêng tư](/guide/privacy).

## Cài đặt nâng cao

Máy chủ và supervisor đọc các cài đặt này, nhưng tệp compose đi kèm không truyền chúng vào. Hãy thêm chúng vào `environment:` của dịch vụ trong tệp compose ở thư mục cài đặt. Bản cập nhật sẽ thay thế tệp đó, nên hãy ghi lại các thay đổi của bạn. API và worker dùng chung khối `x-casama` ở đầu tệp:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Sau đó đặt giá trị trong `.env` và chạy `casama selfhost up`. Bản cập nhật sẽ thay thế tệp compose, nên hãy áp dụng lại chỉnh sửa của bạn sau đó.

**API và worker:**

| Tên                       | Mặc định             | Tác dụng                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Dùng máy của chính mọi người làm máy tính cho bot qua ứng dụng đồng hành trên máy tính.                         |
| `EMBEDDINGS`               | `auto`              | `auto` tạo embedding cho ký ức bằng khóa OpenAI của không gian làm việc nếu có; `none` chỉ dùng tìm kiếm toàn văn. |
| `AI_GATEWAY_PROVIDERS`     | (tất cả)               | Giới hạn AI Gateway cho một số nhà cung cấp, phân cách bằng dấu phẩy: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (trống)             | Liên kết đến trình xem trace có chứa `{trace_id}`, hiện trên dòng thời gian của lượt chạy.                          |
| `TURN_TLS_PORT`            | (trống)             | Cung cấp thêm địa chỉ `turns:` trên cổng này. Relay đi kèm không phục vụ TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (của AWS)             | Endpoint KMS tùy chỉnh, ví dụ một VPC endpoint.                                            |
| `MODEL_PRICES_URL`         | Danh sách mô hình của OpenRouter | Nơi worker đọc giá mô hình mỗi ngày một lần, cho chi phí hiển thị trên lượt chạy và ngân sách. `off` chỉ dùng bảng có sẵn. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Mô hình Gemini Live cho cuộc gọi trực tiếp (dùng khi không gian làm việc có khóa Google AI).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Khi nào cuộc gọi trực tiếp được cắt bớt: khi cuộc trò chuyện vượt ngưỡng kích hoạt, các lượt cũ nhất bị bỏ cho đến khi chỉ còn mức mục tiêu. Nói chuyện hai chiều tốn khoảng 1.500 token mỗi phút, nên mặc định sẽ cắt sau khoảng năm phút nói chuyện và giữ lại hai phút cuối. Gemini Live tính phí mỗi lượt cho toàn bộ cuộc gọi tính đến lúc đó, nên số thấp hơn giúp cuộc gọi dài rẻ hơn còn số cao hơn giúp bot nhớ được nhiều hơn về cuộc gọi. Hướng dẫn và công cụ của bot không được tính; chúng luôn đi kèm mỗi lượt. Cả hai phải ít nhất là `1000`, và mục tiêu phải thấp hơn ngưỡng kích hoạt. |
| `PDF_CHROMIUM_PATH`        | (trống: tắt xuất PDF) | Tệp thực thi Chromium trong chính image của API, dùng khi `PDF_RENDERER_URL` để trống. Chromium không thể giữ sandbox trong container thông thường, nên hãy ưu tiên [sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (trống)             | Khóa bí mật ký của một gói đăng ký webhook Composio đến `<PUBLIC_API_URL>/hooks/composio`. Khi có nó, thư mới và thay đổi lịch trong các ứng dụng kết nối qua Composio sẽ khởi động sớm lượt quét tin chủ động của bot; nếu không có, các lượt quét giữ lịch của chúng. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (trống: dán bot token) | Ứng dụng Slack của riêng bạn để cài bot vào không gian làm việc Slack bằng một lần bấm (manifest trong `infra/slack/`). Nếu không có, mọi người kết nối Slack bằng bot token. Xem [Ứng dụng chat](/guide/chat-apps). |

**Supervisor:**

| Tên                   | Mặc định         | Tác dụng                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | Số CPU cho mỗi máy tính mới.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | Số CPU một máy tính có thể dùng khi máy còn rảnh; phần chia của nó trên máy đang bận vẫn theo kích thước của nó. |
| `DEFAULT_PROVIDER`     | `docker`        | Nhà cung cấp cho các máy tính yêu cầu mặc định. Xem [Nhà cung cấp máy tính](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Thời gian trình phát xem trực tiếp tiếp tục chạy sau khi người xem cuối cùng rời đi.               |
| `OBJECT_STORE`, `S3_*` | Hệ thống tệp      | Xem [Lưu trữ đối tượng](#object-storage).                                                    |
| Cài đặt nhà cung cấp      | (không có)          | Xem [Nhà cung cấp máy tính](/self-hosting/computers).                                        |

**Proxy egress:**

| Tên                    | Mặc định   | Tác dụng                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (trống)   | Thêm các dải địa chỉ cần chặn cho máy tính, ngoài các dải địa chỉ riêng có sẵn. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Với `EGRESS_ABUSE=on`: số kết nối mới mỗi phút mà một máy tính được mở đến một host. Vượt quá, proxy trả về 429 (`X-Casama-Egress: flood`) và báo cáo flood; ba lần trong một giờ sẽ đình chỉ không gian làm việc. `0` tắt tính năng này. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Với `EGRESS_ABUSE=on`: giới hạn tải lên của mỗi máy tính tính bằng Mbit/s, theo mức trung bình khoảng một phút (một đợt tăng vọt tương đương 10 giây vẫn chạy hết tốc độ). Vượt quá, proxy đọc dữ liệu từ máy tính chậm lại thay vì cắt kết nối. Tải xuống không bị giới hạn. `0` tắt tính năng này. |

**Chỉ dành cho kiểm thử và phát triển.** Máy chủ cũng đọc các tên trỏ nó đến dịch vụ giả lập hoặc ghi lại lệnh gọi mô hình. Không bao giờ đặt chúng trên máy chủ thật: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` và `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` cùng `EGRESS_PROXY_PORT` và `NAME_PREFIX` của supervisor được đặt bên trong image hoặc bởi Compose; đừng thay đổi chúng.

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Vận hành](/self-hosting/operations)
- [Nhà cung cấp máy tính](/self-hosting/computers)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
- [Quyền riêng tư](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)
