# Vận hành máy chủ

Trang này trình bày công việc hằng ngày trên một máy chủ Casama đang chạy: cập nhật, sao lưu, giám sát, log, chuyển tiếp nhật ký kiểm tra và mở rộng quy mô. Các lệnh dùng [Casama CLI](/develop/cli), công cụ bao bọc `docker compose` cho bản cài đặt của bạn.

## Lệnh thường dùng

Chạy các lệnh này từ thư mục cài đặt, hoặc truyền `--dir ~/casama` (hoặc đặt `CASAMA_SELFHOST_DIR`).

| Tác vụ          | Lệnh                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Trạng thái        | `casama selfhost status`                                                      |
| Log          | `casama selfhost logs -f` (api và worker), hoặc chỉ định dịch vụ: `logs migrate supervisor` |
| Khởi động         | `casama selfhost up`                                                          |
| Dừng          | `casama selfhost down` (dữ liệu được giữ lại)                                         |
| Cập nhật        | `casama selfhost update`                                                      |
| Giấy phép       | `casama selfhost license` (xem [Giấy phép](/self-hosting/licenses))            |
| Sao lưu       | `casama selfhost backup --out /backups`                                       |
| Khôi phục       | `casama selfhost restore /backups/<timestamp>`                                |
| Truy cập từ điện thoại  | `casama selfhost remote status` (xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)) |

Hầu hết các lệnh tương ứng với lệnh Compose thông thường, nếu bạn thích. Chạy từ thư mục cài đặt:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` dừng stack nhưng không động đến các máy tính bot đang chạy, vì supervisor tạo chúng bên ngoài Compose. Sau lần `up` tiếp theo, worker lưu trữ và dừng những máy tính đã rảnh 5 phút.

::: danger Đừng xóa các volume
`docker compose down -v` xóa cơ sở dữ liệu, bản lưu trữ máy tính và chứng chỉ. CLI không bao giờ truyền `-v`.
:::

## Mức sử dụng của nhà cung cấp

Chủ sở hữu instance có thể mở **Admin → Costs** để xem máy chủ đã chi bao nhiêu trong bất kỳ khoảng thời gian nào, theo dịch vụ, theo từng khóa riêng của máy chủ (hiển thị theo tên cài đặt, không bao giờ hiện giá trị), theo ứng dụng hoặc máy chủ MCP, theo tính năng, mô hình và không gian làm việc, và xuất ra CSV. Các con số được đánh dấu là đo lường, đếm, cố định hoặc ước tính; ngày tính theo UTC. Khi nhà cung cấp tự báo cáo mức sử dụng (OpenRouter có, theo từng khóa), thẻ sẽ hiện con số đó bên cạnh con số của máy chủ.

Chủ sở hữu instance có thể mở **Admin → Vendors** để xem hạn mức của nhà cung cấp, số dư trả trước và ngày gia hạn. Đặt tín dụng đã mua và ngày gia hạn cho khớp với tài khoản của bạn. Mức sử dụng được đếm bắt đầu từ khi cài đặt giám sát; không thể khôi phục các lệnh gọi trước đó.

Giá trị **Unknown** nghĩa là việc kiểm tra đã thất bại. Nó không có nghĩa là nhà cung cấp vẫn còn tín dụng. Nhà cung cấp chưa có thông tin đăng nhập giám sát cần được thiết lập trước khi có thể báo cáo số dư. Mua tín dụng và đổi gói của nhà cung cấp vẫn thực hiện trên trang thanh toán của nhà cung cấp.

Trình đọc mức sử dụng dùng thông tin đăng nhập giám sát riêng khi có:

| Nhà cung cấp | Cài đặt |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | `DEEPSEEK_SEARCH_API_KEY` hiện có |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Thông tin đăng nhập nhà đăng ký tên miền hiện có |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Hãy giữ thông tin đăng nhập trong kho bí mật của bạn. Service token của MapTiler cấp toàn quyền truy cập tài khoản; hãy cân nhắc phạm vi đó trước khi cung cấp. Giám sát Google Maps phải lọc theo tile method được tính phí; đếm cả yêu cầu session hay viewport sẽ thổi phồng mức sử dụng tile. Trình đọc mặc định dùng tile method đã xác minh `maps_api.tas.TileService.GetTileMedia`.

Đặt `VENDOR_ALERT_EMAILS` thành danh sách người nhận cảnh báo, phân cách bằng dấu phẩy. Nếu không có, cảnh báo dùng `INSTANCE_ADMIN_EMAILS`, hoặc tài khoản đầu tiên của instance khi danh sách đó trống. Email được gửi qua người gửi giao dịch đã cấu hình và phương án dự phòng. Số liệu đếm bao gồm các lệnh gọi qua máy chủ này; email ZeptoMail do Supabase Auth gửi trực tiếp không được tính.

## Cập nhật

```sh
casama selfhost update
```

Lệnh này sao lưu, kéo image của bản phát hành mới, áp dụng migration cơ sở dữ liệu, khởi động phiên bản mới và kiểm tra tình trạng. Nếu kiểm tra thất bại, nó quay lại các image bạn đã chạy trước đó. Xem [Cập nhật và khôi phục phiên bản](/self-hosting/updates).

**Mọi người nhận thấy gì trong lúc cập nhật.** Rất ít. Trong khi API khởi động lại, Caddy giữ các yêu cầu mới (tối đa 30 giây) và chuyển tiếp chúng khi API phản hồi, nên ứng dụng chờ một chút thay vì báo lỗi; chỉ những lượt tải lên trên 4 MiB gửi trong mấy giây đó mới thất bại. API đang dừng cho phép các yêu cầu đang trả lời hoàn tất (`API_DRAIN_SECONDS`) và báo cho xem trực tiếp, terminal, ứng dụng máy tính và cuộc gọi thoại rằng nó đang khởi động lại, để chúng tự kết nối lại. Worker hoàn tất bước hiện tại của mỗi bot (`WORKER_DRAIN_SECONDS`) và worker mới tiếp tục mọi lượt chạy từ đó. Lượt chạy đang chờ ai đó khi mã thay đổi sẽ được một lượt chạy mới trong cùng cuộc trò chuyện tiếp nhận. Cuộc gọi điện thoại qua Twilio kết thúc khi API khởi động lại.

Ghi chú:

- Migration chạy tự động trong dịch vụ chạy một lần `migrate` ở mỗi lần khởi động, mỗi migration một lần, theo thứ tự. Chúng được theo dõi trong `public.casama_migrations`.
- Máy tính đang chạy giữ image mà nó khởi động cùng. Khi ngủ, thư mục home của máy tính được lưu trữ và container bị xóa, còn khi đánh thức, một container mới được tạo từ image hiện tại, nên mỗi máy tính nhận image mới, cùng tệp, thông tin đăng nhập và cài đặt của nó, vào lần ngủ và đánh thức hoặc khởi động lại tiếp theo. Đó cũng là cách các công cụ bên trong (agent-browser, Playwright và các công cụ khác) luôn được cập nhật: chúng được ghim trong image và đến cùng bản phát hành mới, không bao giờ qua cập nhật bên trong máy tính đang chạy. Máy tính không bao giờ rảnh 5 phút sẽ giữ image cũ cho đến khi khởi động lại. Máy tính trong warm pool dùng image cũ được thay thế trong vòng một phút.
- Lượt chạy vẫn tồn tại qua các lần khởi động lại. Lượt chạy đang chờ phê duyệt, khóa hoặc tiếp quản sẽ tiếp tục sau khi cập nhật, và thời gian chờ không tính vào giới hạn 30 phút của lượt chạy. Lượt chạy có các bước đã ghi không còn khớp với mã mới sẽ kết thúc với “Casama đã được cập nhật trong lúc việc này đang chờ”. Hành động đang chạy dở khi worker dừng sẽ không bị lặp lại một cách mù quáng: các thao tác tra cứu và công cụ rủi ro thấp được chạy lại, còn mọi thứ khác sẽ báo cho bot rằng Casama đã khởi động lại trong lúc nó chạy, để bot kiểm tra trước. Lượt chạy vẫn được đánh dấu là đang làm việc hai phút sau khi workflow kết thúc sẽ bị đánh dấu thất bại.
- Khi bật truy cập từ xa, bản cập nhật giữ `connector` tiếp tục chạy: nó đọc `CASAMA_REMOTE_ACCESS` từ `.env`.

### Image

Mỗi bản phát hành ghim image theo digest trong `images.env`. Chúng công khai, được ký bằng cosign, dựng cho `linux/amd64` và `linux/arm64`, và không cần đăng nhập registry:

| Image | Là gì |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API và worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Supervisor sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migration cơ sở dữ liệu (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | Đường duy nhất ra internet của máy tính |
| `ghcr.io/casama-ai/turn` | Relay cho xem trực tiếp |
| `ghcr.io/casama-ai/connector` | Connector của Casama Link (truy cập từ xa) |
| `ghcr.io/casama-ai/backup` | Container sao lưu theo lịch |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Máy tính của bot |

Mỗi image được gắn tag theo phiên bản của bản phát hành (ví dụ `2026.11.26-c20edba`) và `latest`.

## Sao lưu máy chủ

```sh
casama selfhost backup --out /backups
```

Mỗi lần chạy ghi một thư mục có dấu thời gian, ví dụ `/backups/2026-11-11T09-30-00`, gồm:

| Tệp              | Nội dung                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Toàn bộ cơ sở dữ liệu (định dạng custom của `pg_dump`)                    |
| `objects.tar.gz`  | Bản lưu trữ máy tính và điểm khôi phục từ volume `objects`     |
| `library.tar.gz`  | Các tệp được Thư viện giữ cùng hình ảnh, video và âm thanh trong cuộc trò chuyện, từ volume `library` (bỏ qua nếu trống) |
| `env`             | Bản sao của `.env`, với mọi khóa                               |
| `vault-key`       | Khóa gốc Vault của cơ sở dữ liệu. Không có nó, các bí mật đã lưu trong bản dump (khóa mô hình, thông tin đăng nhập ứng dụng) không thể đọc được trên máy khác |

`--out` mặc định là `casama-backups` trong thư mục hiện tại. Với lưu trữ đối tượng S3, bản lưu trữ chỉ bao gồm các volume cục bộ, nên hãy sao lưu bucket bằng công cụ của nhà cung cấp.

`library.tar.gz` là cùng tệp mà [sao lưu ngoài máy chủ](#off-site-backups) theo lịch ghi ra, nên `casama selfhost restore` nhận cả hai loại. Bản sao lưu tạo trước khi có tệp này vẫn khôi phục như trước, chỉ không có tệp của Thư viện.

### Mã hóa bản sao lưu và giữ số lượng cố định

Bản sao lưu chứa mọi khóa của máy chủ, nên hãy mã hóa chúng trước khi rời khỏi máy. Casama dùng [age](https://age-encryption.org).

1. Cài age (`apt install age` hoặc `brew install age`).
2. Trên một máy khác, tạo một cặp khóa:

   ```sh
   age-keygen -o backup.key
   ```

   Lệnh sẽ in khóa công khai (`age1...`). Giữ `backup.key` ngoài máy chủ.

3. Sao lưu kèm mã hóa và lưu giữ:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Tùy chọn                 | Tác dụng                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Nơi lưu các thư mục sao lưu (mặc định `casama-backups`).                                               |
| `--encrypt`            | Mã hóa từng tệp bằng age (`postgres.dump.age` và tương tự) và xóa bản không mã hóa.             |
| `--recipient <key>`    | Khóa công khai age (`age1...`) hoặc khóa công khai SSH dùng để mã hóa. Lặp lại để thêm khóa.                    |
| `--keep <n>`           | Chỉ giữ n bản sao lưu mới nhất trong `--out`.                                                         |
| `--keep-days <n>`      | Xóa bản sao lưu cũ hơn n ngày. Khi dùng kèm `--keep`, một bản sao lưu chỉ bị xóa khi nằm ngoài cả hai.    |

`CASAMA_BACKUP_RECIPIENTS` (phân cách bằng dấu phẩy) có thể thay cho `--recipient`. Việc lưu giữ chỉ xóa các thư mục có dấu thời gian do chính CLI ghi.

### Lên lịch sao lưu

Chạy sao lưu hằng ngày bằng cron và sao chép thư mục ra khỏi máy. Ví dụ, trong crontab của một người dùng có thể chạy Docker:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Sau đó đồng bộ `/backups` sang kho lưu trữ khác bằng công cụ bạn vẫn dùng.

### Sao lưu ngoài máy chủ

Tùy chọn `--backups` của trình cài đặt khởi động một container `backup` làm việc này mỗi ngày, không cần cron. Nó dump cơ sở dữ liệu, các tệp của Thư viện, tùy chọn cả bản lưu trữ máy tính, mã hóa từng tệp bằng age, và tải thư mục lên bất kỳ bucket tương thích S3 nào (Cloudflare R2, AWS S3, Backblaze B2, MinIO). `.env` và khóa Vault (`vault-key`) chỉ được đưa vào khi đặt `BACKUP_AGE_RECIPIENTS`, vì vậy hãy đặt nó: không có khóa Vault, việc khôi phục trên máy khác sẽ mất mọi bí mật đã lưu. Nếu mã hóa thất bại, thư mục bị xóa và không có gì được tải lên.

| Cài đặt | Tác dụng |
| --- | --- |
| `BACKUP_S3_BUCKET` | Tên bucket. Để trống thì chỉ giữ bản sao lưu trong volume `backups` cục bộ. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` cho R2. Để trống cho AWS. |
| `BACKUP_S3_REGION` | `auto` cho R2. Region của bucket cho AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | Khóa của bucket. |
| `BACKUP_S3_PREFIX` | Thư mục trong bucket (mặc định `casama`). |
| `BACKUP_TIME` | `HH:MM` theo UTC (mặc định `03:30`). |
| `BACKUP_KEEP_DAYS` | Xóa bản sao lưu cũ hơn số ngày này (mặc định `30`). |
| `BACKUP_AGE_RECIPIENTS` | Các khóa công khai age (`age1…`) hoặc khóa công khai SSH, phân cách bằng dấu phẩy. |
| `BACKUP_OBJECTS` | `true` để bao gồm bản lưu trữ máy tính (tăng dần trong bucket, xem bên dưới). |
| `BACKUP_PING_URL` | Được gọi sau mỗi lần thành công. `/fail` được thêm vào sau khi thất bại. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Bản lưu trữ máy tính được sao lưu tăng dần trong bucket.** Một bản lưu trữ không bao giờ thay đổi sau khi được ghi, nên mỗi bản chỉ được tải lên một lần, được mã hóa riêng, vào `<prefix>/objects/`. Thư mục của mỗi đêm chứa `objects-manifest.txt` thay vào đó, là tên các bản lưu trữ có trong đêm đó. Bản lưu trữ bị xóa trên máy chủ được chuyển sang `<prefix>/objects-deleted/<date>/` và bị xóa sau `BACKUP_KEEP_DAYS`, để mọi đêm được giữ vẫn có thể ghép lại đầy đủ. Không có bucket, mỗi bản sao lưu cục bộ giữ một `objects.tar.gz` đầy đủ.

Để đọc lại, `fetch` tải một đêm vào một thư mục mà [Khôi phục](#restore) nhận được. Với khóa age của bạn, nó giải mã mọi tệp và đóng gói bản lưu trữ máy tính vào `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Để tự kiểm tra một bản dump: `age -d -i backup.key -o postgres.dump postgres.dump.age`, rồi `pg_restore --list postgres.dump`.

### Khôi phục

`restore` thay thế dữ liệu hiện tại bằng bản sao lưu.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Lệnh này dừng API và worker, đặt khóa Vault của bản sao lưu vào chỗ và khởi động lại cơ sở dữ liệu để nạp khóa, khôi phục cơ sở dữ liệu bằng `pg_restore --clean` dưới người dùng quản trị của cơ sở dữ liệu (để tài khoản đăng nhập và bí mật đã lưu trở lại cùng chủ sở hữu của chúng), giải nén bản lưu trữ máy tính vào volume `objects` và các tệp của Thư viện (`library.tar.gz`, từ cả hai loại sao lưu) vào volume `library`, rồi khởi động lại stack.

Nếu [khóa mã hóa](/self-hosting/configuration#encryption-keys) của máy chủ đã thay đổi từ lúc sao lưu, hãy đặt lại `CONTENT_ENCRYPTION_KEY` của bản sao lưu (hoặc giữ nó trong `CONTENT_ENCRYPTION_KEY_PREVIOUS`), nếu không nội dung đã niêm phong sẽ không đọc được.

Bản sao lưu tạo trước khi có `vault-key` không có khóa. Nó khôi phục bình thường trên máy đã tạo ra nó; trên máy mới, các bí mật đã lưu (khóa mô hình, thông tin đăng nhập ứng dụng) phải được nhập lại.

`restore` không động đến `.env`. Để khôi phục sang máy mới:

1. Cài cùng bản phát hành trên máy mới (xem [Cài đặt trên máy chủ](/self-hosting/server)).
2. Sao chép tệp `env` của bản sao lưu thành `.env` (giải mã trước bằng `age -d -i backup.key -o .env env.age` nếu đã mã hóa).
3. Chạy `./install.sh` trong thư mục cài đặt. Nó giữ nguyên `.env` đó, nên stack mới dùng cùng các khóa. Giấy phép sẽ chuyển theo máy mới: xem [Chuyển sang máy tính mới](/self-hosting/licenses#moving-to-a-new-computer).
4. Chạy `casama selfhost restore <backup-folder>`.

::: warning Kiểm tra việc khôi phục
Bản sao lưu chứa cơ sở dữ liệu, bản lưu trữ máy tính và `.env`. Nó không bao gồm các volume Docker khác (ví dụ `db-config`, nơi giữ cấu hình riêng của cơ sở dữ liệu, hay chứng chỉ của Caddy). Thỉnh thoảng hãy khôi phục lên một máy dự phòng, và kiểm tra rằng bạn đăng nhập được, bot trả lời được bằng khóa mô hình đã lưu, và máy tính thức dậy với đủ tệp của nó.
:::

## Giám sát

Profile `monitoring` thêm Prometheus, node-exporter và một bảng điều khiển Grafana.

1. Bật nó:

   ```sh
   ./install.sh --monitoring
   ```

   Hoặc thêm profile vào stack đang chạy:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana lắng nghe tại `127.0.0.1:3001` trên máy chủ. Từ máy tính của bạn, mở một SSH tunnel:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Mở `http://localhost:3001` và đăng nhập với tên `admin` và `GRAFANA_ADMIN_PASSWORD` từ `.env`. Bảng điều khiển **Casama overview** đã được cung cấp sẵn.

Prometheus giữ dữ liệu 30 ngày và không được công bố trên host. Nó thu thập `/metrics` của API bên trong stack bằng `METRICS_TOKEN`, và node-exporter cho số liệu host.

### Số liệu

API cung cấp số liệu Prometheus tại `/metrics` với bearer token (`METRICS_TOKEN`). Caddy không định tuyến `/metrics`, nên chỉ truy cập được bên trong stack. Các giá trị được tính từ Postgres ở mỗi lần thu thập.

| Số liệu                                  | Đo gì                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Số lượt chạy được tạo trong 15 phút qua, theo trạng thái          |
| `casama_run_failure_ratio_15m`          | Tỷ lệ lượt chạy thất bại trên lượt chạy đã kết thúc, 15 phút qua       |
| `casama_time_to_first_token_seconds`    | Thời gian từ lúc bắt đầu lượt chạy đến token mô hình đầu tiên, p50 và p95, giờ qua  |
| `casama_computer_start_seconds`         | Thời gian khởi động hoặc đánh thức máy tính, p50 và p95, giờ qua     |
| `casama_computers`                      | Số máy tính theo trạng thái                                      |
| `casama_cost_per_run_usd`               | Chi phí trung bình của các lượt chạy đã hoàn tất, giờ qua               |
| `casama_queue_depth`                    | Workflow đang xếp hàng và đang chạy, theo hàng đợi                  |
| `casama_http_requests_total`            | Phản hồi API theo trạng thái                                 |
| `casama_http_request_seconds_sum`, `_count` | Tổng thời gian phản hồi API và số phản hồi được đo         |

### Cảnh báo

Các quy tắc cảnh báo của profile:

| Cảnh báo                          | Kích hoạt khi                                                         | Mức độ |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Hơn 5% lượt chạy thất bại trong 15 phút (ít nhất 20 lượt đã kết thúc), kéo dài 5 phút | page     |
| `CasamaSandboxMemoryHigh`      | Một host dùng trên 85% bộ nhớ trong 10 phút                          | page     |
| `CasamaTimeToFirstTokenSlow`   | Thời gian đến token đầu tiên p95 trên 3 giây trong 15 phút          | warn     |
| `CasamaQueueBacklog`           | Hơn 200 lượt chạy đang chờ, kéo dài 10 phút                     | warn     |
| `CasamaApiDown`                | Prometheus không thu thập được từ API trong 2 phút                      | page     |
| `CasamaDiskFilling`            | Một ổ đĩa đầy trên 85% trong 15 phút                             | page     |

Profile có bao gồm Alertmanager. Đặt `ALERT_EMAIL` trong `.env` và cảnh báo sẽ được gửi email đến đó qua cùng máy chủ SMTP với email đăng nhập (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, gửi từ `SMTP_ADMIN_EMAIL`). Không có `ALERT_EMAIL`, cảnh báo chỉ hiện trong Prometheus.

### Các giới hạn giúp máy chủ luôn hoạt động

- **Bộ nhớ của máy tính bot:** trình cài đặt đặt `COMPUTER_HOST_MEMORY_GB` bằng bộ nhớ của máy trừ 4 GB (tối thiểu 2 GB), khi giá trị này chưa được đặt. Vượt mức đó, máy tính sẽ chờ khởi động với `capacity_full` thay vì làm cơ sở dữ liệu thiếu tài nguyên. Đổi con số trong `.env`; máy tính chưa ghi kích thước được tính là `COMPUTER_MEMORY_MB` (mặc định 2.048). Xem [Dung lượng máy chủ](#server-capacity).
- **Log:** mỗi container Casama giữ tối đa 5 tệp log 20 MB, và mỗi máy tính bot giữ 3 tệp 10 MB.
- **Tình trạng của worker:** container worker bị coi là không khỏe khi nhịp mỗi phút của nó không chạy trong 3 phút; `casama selfhost status` hiện điều này.
- **Dung lượng đĩa mỗi máy tính:** không bị giới hạn trên kho lưu trữ Docker thông thường. Giới hạn cứng cần XFS project quota trên host sandbox; `CasamaDiskFilling` cảnh báo trước khi đĩa đầy.

### Dung lượng máy chủ

Worker lấy mẫu host mỗi 5 phút: bộ nhớ trống, tải, dung lượng đĩa đã dùng, và bộ nhớ các máy tính bot đang chạy chiếm. Mẫu được giữ 90 ngày.

Trong **Cài đặt → Admin console**, thẻ **Server capacity** hiện bộ nhớ của máy tính so với `COMPUTER_HOST_MEMORY_GB`, bộ nhớ trống, đĩa và tải, mức đỉnh hằng ngày trong 30 ngày, số lần khởi động máy tính bị từ chối, và còn bao nhiêu tuần nữa sẽ đầy theo xu hướng hiện tại. Khi không có ngân sách, thẻ ghi “Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Chủ sở hữu instance (`INSTANCE_ADMIN_EMAILS`, nếu không thì tài khoản đầu tiên) nhận cảnh báo trong hộp thư của ứng dụng, qua push và qua email (Resend hoặc SMTP), mỗi loại tối đa một lần mỗi ngày:

| Cảnh báo          | Khi nào                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Cảnh báo sớm  | Mức đỉnh hằng ngày của máy tính vượt 60% ngân sách vào 3 trong 7 ngày qua |
| Đầy           | Một lần khởi động máy tính bị từ chối vì ngân sách đã đầy                 |
| Bộ nhớ thấp     | Bộ nhớ trống của host dưới 1,5 GB trong 10 phút                             |
| Đĩa           | Đĩa đầy trên 80%                                                |

Các cảnh báo này không cần profile giám sát. Push cho chúng cần `FCM_SERVICE_ACCOUNT` riêng của máy chủ; trên máy chủ liên kết qua Casama Link nhưng không có khóa đó, cảnh báo chỉ đến hộp thư và email.

### Bảng điều khiển quản trị

Chủ sở hữu instance thấy bản tóm tắt tình trạng trong **Cài đặt → Admin console**: cơ sở dữ liệu, worker, supervisor sandbox, relay xem trực tiếp, máy tính cá nhân, email, báo cáo lỗi, giấy phép và telemetry, mỗi mục kèm trạng thái đã cấu hình và hoạt động tốt hay chưa, cùng thẻ [Dung lượng máy chủ](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

Thẻ **Usage margin** dành cho máy chủ tính tín dụng cho các khóa của chính nó (`BILLING_ENABLED`). Trong 7, 30 hoặc 90 ngày, thẻ hiện số tiền đã tính phí, số tiền các nhà cung cấp tính cho máy chủ (bao gồm phí 5,5% của OpenRouter), và biên lợi nhuận. Các số liệu này được chia theo loại và cho 20 không gian làm việc đứng đầu. Thời gian máy tính được tính theo giá của nhà cung cấp từ `COMPUTER_RATES` (trên host Docker của riêng bạn, hãy đặt bằng chi phí máy thực tế; Admin → Pricing chỉ thay đổi mức tính phí cho không gian làm việc). Tìm kiếm web trên các nhà cung cấp của chính máy chủ và mức sử dụng được hoàn lại cho lượt chạy thất bại được tính là chi phí dù không tính phí gì cho chúng. Mọi khoản đã tính phí mà không có chi phí được ghi lại (các dòng cũ hơn) được liệt kê riêng và không tính vào biên lợi nhuận. Cùng các số liệu này có ở `GET /v1/admin/margin?days=30`.

Khi bật **Cài đặt > Hiện mức sử dụng trên câu trả lời**, bảng chi tiết câu trả lời của chủ sở hữu instance còn hiện chi phí của máy chủ và biên lợi nhuận cho câu trả lời đó, trên từng dòng nữa. Không ai khác thấy các con số này: API loại bỏ chúng, và thành viên không đọc được cột chi phí của bảng mức sử dụng.

### Mô hình quyết định

Mô hình quyết định không viết nội dung; nó trả lời các câu hỏi kiểm tra có hoặc không ngắn gọn trong chưa đến một giây, và Casama có thể hỏi nó bên cạnh các quy tắc riêng (D-454). Mọi cách dùng đều **off** cho đến khi bạn đặt, và không có gì thay đổi với ai khi nó tắt hoặc ở chế độ shadow. Nó cần khóa OpenRouter dùng chung của máy chủ (`CLOUD_MODEL_UPSTREAM_KEY`); không có khóa đó, nó vẫn tắt.

| Cách dùng | Tác dụng khi bật |
|---|---|
| `scan_gate` | Kết thúc lượt quét tin chủ động mà không cần mô hình khi thư, lịch và mục trên bảng mới rõ ràng không có gì đáng báo (tối đa 3 lần liên tiếp cho mỗi bot) |
| `reply_check` | Gửi câu trả lời của một lượt chạy ngắn đến bước kiểm tra sẵn có “có nhận làm nhiều hơn thực tế không” khi có vẻ là như vậy; bỏ qua bước ghi nhớ khi rõ ràng không có gì cần nhớ; tính một câu “sai rồi” rõ ràng là sự sửa lỗi để học kỹ năng |
| `push_score` | Giữ một gợi ý thông thường mà người đó khó có thể muốn lúc này cho bản tóm tắt tiếp theo. Gợi ý khẩn không bao giờ bị giữ |
| `tool_gate` | Biến một hành động gửi đi không khớp với yêu cầu của người đó thành một yêu cầu phê duyệt. Nó chỉ thêm yêu cầu phê duyệt, và không động đến Toàn quyền truy cập |
| `long_run` | Bảo lượt chạy cứ lặp đi lặp lại hãy giao những gì nó đã có, sớm hơn |
| `effort` | Cho tin nhắn trò chuyện đơn giản suy nghĩ ở mức thấp |
| `watcher_gate` | Không khởi động lượt chạy cho một thay đổi của trình theo dõi rõ ràng không đáp ứng điều kiện |

Mỗi cách dùng có giá trị `off`, `shadow` (các mô hình shadow được hỏi và câu trả lời được ghi lại cạnh những gì thực sự xảy ra, không có gì hành động theo chúng) hoặc `on` (câu trả lời chắc chắn của mô hình đã chọn sẽ được thực hiện). Đặt chúng bằng `GET` và `PUT /v1/admin/decisions` (chỉ chủ sở hữu); `GET /v1/admin/decisions/results?days=14` cho thấy, theo từng mô hình và từng ngưỡng từ 0,05 đến 0,95, nó lẽ ra đã hành động bao nhiêu lần và bao nhiêu trong số đó sai. Log giữ câu trả lời dưới dạng số, không bao giờ là nội dung, trong 90 ngày.

Trước tiên, hãy thêm mỗi mô hình bạn dùng vào danh sách cho phép trên khóa OpenRouter (nếu có). Lệnh gọi shadow được ghi lại mà không tính phí cho không gian làm việc; lệnh gọi của cách dùng đang bật được tính phí như các lệnh gọi nền khác khi đặt `BILLING_ENABLED`.

### Lời chứng thực

Trong **Cài đặt → Admin console → Testimonials**, chủ sở hữu instance lưu các trích dẫn ngắn từ người thật về dịch vụ của máy chủ, mỗi trích dẫn kèm nguyên văn những gì người đó đã đồng ý. Trích dẫn chỉ hiện khi đã **Live**, và chỉ ở nơi bạn chọn: màn hình đăng nhập và màn hình gói trong ứng dụng (ít nhất hai trích dẫn đang hiển thị, nếu không thì không hiện gì), và bất kỳ trang web nào bạn dựng từ `GET /v1/testimonials` công khai (không cần đăng nhập, lưu bộ nhớ đệm một giờ; trả về trích dẫn, tên và vai trò hiển thị, số sao, nguồn và nhãn, không bao giờ trả về email, tài khoản hay hồ sơ đồng ý).

- Trích dẫn không thể hiển thị khi thiếu văn bản đồng ý, hoặc khi nội dung bắt đầu bằng `[PLACEHOLDER`.
- **Withdrawn** gỡ trích dẫn xuống và giữ lại hồ sơ đồng ý (bản sao trong ứng dụng làm mới trong vòng một ngày); Delete xóa vĩnh viễn. Trích dẫn đã thu hồi chỉ trở lại khi có sự đồng ý mới, và không bao giờ trong lúc tài khoản của nó đang bị xóa. Xóa tài khoản sẽ thu hồi ngay các trích dẫn gắn với tài khoản đó.
- Bất kỳ ai được tặng gì đó để đổi lấy trích dẫn (tháng miễn phí, giảm giá gắn với đánh giá) đều được gắn nhãn, chẳng hạn “Đã nhận ưu đãi giảm giá”.
- Ứng dụng cũng có thể hỏi mọi người “Bạn thích Casama chứ? Hãy kể cho chúng tôi trong một câu.” sau một khoảnh khắc tốt. Tính năng này tắt cho đến khi bạn bật cờ từ xa `testimonial_ask` trong [Cài đặt ứng dụng từ xa](#remote-app-settings). Những gì mọi người gửi được lưu dưới dạng bản nháp (mỗi người một lần trong 90 ngày) và không bao giờ tự hiển thị.

### Cài đặt ứng dụng từ xa

Trong Cài đặt → admin console → **App settings**, chủ sở hữu instance có thể thay đổi mọi ứng dụng đã cài mà không cần bản phát hành. Các cài đặt ở dạng JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: ứng dụng cũ hơn mức này trên một nền tảng sẽ hiện **Đã đến lúc cập nhật Casama** thay cho ứng dụng, với nút **Cập nhật** dẫn đến `update_urls` của nền tảng đó. Nền tảng: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` che mọi ứng dụng bằng thông báo đó cho đến khi giá trị trở lại `null`.
- `announcements`: tối đa 10 biểu ngữ. Mỗi biểu ngữ có `id`, `title`, `body` tùy chọn, `url`, `level` (`info` hoặc `warning`), khoảng thời gian, `platforms` và `min_version` / `max_version`. Biểu ngữ đã đóng sẽ không hiện lại trên thiết bị đó.
- `flags`: các công tắc bật/tắt mà ứng dụng đọc theo tên.
- `links` (D-372): thay một liên kết mà ứng dụng mở, theo tên. Giá trị phải là `https://`; tên bạn bỏ trống sẽ giữ liên kết riêng của ứng dụng. Tên: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, và phim giới thiệu (D-459): `intro_video` (phim 16:9), `intro_video_vertical` (bản cắt 9:16 cho điện thoại cầm dọc; nếu không có, điện thoại phát `intro_video`), và `intro_video_youtube` / `intro_video_youtube_vertical` (**Xem trên YouTube** trong trình phát). Liên kết phim kết thúc bằng `.mp4`, `.m4v`, `.mov`, `.webm` hoặc `.m3u8` phát trong trình phát riêng của ứng dụng; mọi liên kết khác, như trang YouTube, mở trong trình duyệt. Cờ `intro_video` đặt thành `false` sẽ ẩn dòng phim trong cuộc trò chuyện mới.
- `prompts` (D-372): các prompt soạn sẵn của tiện ích mở rộng Chrome, theo tên: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (menu chuột phải) và `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (khi viết trong ô văn bản). Tối đa 40, mỗi prompt từ 1 đến 1.000 ký tự.
- `quick_reactions` (D-372): 1 đến 8 emoji được đưa ra đầu tiên khi bày tỏ cảm xúc với tin nhắn.
- `crash_reporter` (D-417): trình báo cáo sự cố duy nhất mà ứng dụng chạy, `sentry`, `crashlytics`, `posthog` hoặc `none`, dưới dạng `default` và theo từng nền tảng, ví dụ `{ "default": "sentry", "android": "crashlytics" }`. Ứng dụng áp dụng ở lần khởi động tiếp theo. Xem [Trình báo cáo sự cố nào chạy](/self-hosting/configuration#which-crash-reporter-runs).

Máy chủ thêm `names` (tên hiển thị cho ứng dụng gọi công cụ và nhà cung cấp DNS) vào nội dung gửi đi; đây không phải thứ bạn đặt. Ứng dụng cũ hơn bỏ qua mọi trường chúng không biết.

**Email words** (D-372), cạnh App settings, thay đổi câu chữ của email chào mừng (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) và bản tin Kho mẫu (`gallery_digest`): với mỗi loại, có thể đặt `subject`, `preheader` (`{count}` là số mục mới trong bản tin), `title`, `intro` (1 đến 8 đoạn, sau lời chào “Hi …,”) và `button`. Trang mở ra với câu chữ có sẵn; trường bạn xóa sẽ trở về mặc định. Liên kết, lời chào, danh sách mục của bản tin và email về thanh toán và tên miền vẫn giữ như Casama viết.

Ứng dụng đọc cài đặt mà không cần đăng nhập (`GET /v1/app-config`), mỗi nửa giờ và mỗi khi được mở lại lên trước, và giữ bản sao gần nhất để dùng khi ngoại tuyến.

### Endpoint kiểm tra tình trạng

| Endpoint    | Kiểm tra gì                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Tiến trình API có phản hồi. Luôn trả `200` khi đang chạy.               |
| `/readyz`   | API kết nối được với cơ sở dữ liệu. Nếu không thì trả `503` với `"degraded"`. |

Supervisor có `/healthz` riêng trên cổng 8788, bên trong stack.

## Log

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` hiện 200 dòng cuối của mỗi dịch vụ; `-f` theo dõi liên tục. API, worker, supervisor và proxy egress ghi các dòng JSON, mỗi dòng một sự kiện. Proxy egress ghi log mọi kết nối ra ngoài mà máy tính tạo.

Để xem máy tính của bot, vốn chạy bên ngoài Compose:

```sh
docker ps --filter name=casama-c-
```

Đặt mức chi tiết của API và worker bằng `LOG_LEVEL` (xem [Telemetry và khả năng quan sát](/self-hosting/configuration#telemetry-and-observability)). Để có trace theo lượt chạy, hãy dùng Langfuse hoặc một OpenTelemetry collector (xem [Telemetry và khả năng quan sát](/self-hosting/configuration#telemetry-and-observability)).

## Chuyển tiếp nhật ký kiểm tra

Chuyển tiếp nhật ký kiểm tra truyền nhật ký kiểm tra của mỗi không gian làm việc đến hệ thống của riêng bạn. Đây là tính năng doanh nghiệp: cần khóa giấy phép có bao gồm `audit_forwarding`. Nếu không có, các endpoint trả về `402`.

Chủ sở hữu và quản trị viên không gian làm việc quản lý bộ chuyển tiếp qua API tại `/v1/orgs/{id}/audit-forwarders` (`GET` để liệt kê, `POST` để thêm, `DELETE /{forwarder_id}` để xóa). Mỗi bộ chuyển tiếp gửi đến một đích:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Bắt buộc: khóa bí mật ký                                     |
| `otlp`    | `url` (Casama gửi đến `<url>/v1/logs`)                          | Tùy chọn: JSON gồm header bổ sung, ví dụ token xác thực       |
| `s3`      | `bucket`; tùy chọn `endpoint`, `region` (mặc định `us-east-1`), `prefix` (mặc định `casama-audit`) | Bắt buộc: `{"access_key_id":"...","secret_access_key":"..."}` |

Ví dụ, một webhook có ký:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` là access token của một quản trị viên đã đăng nhập (xem [API](/develop/api)). Thêm `"from":"start"` để gửi toàn bộ lịch sử thay vì bắt đầu từ bây giờ.

Cách gửi hoạt động:

- Worker chạy một lượt mỗi phút và gửi các dòng mới theo thứ tự, theo lô tối đa 500.
- **Webhook:** JSON `{forwarder_id, events}` với header `X-Casama-Signature: t=<unix>,v1=<hex>`, là HMAC-SHA256 của `<t>.<body>` với khóa bí mật của bạn.
- **OTLP:** mỗi dòng trở thành một bản ghi log dưới `service.name=casama`, scope `casama.audit`.
- **S3:** mỗi lô một đối tượng JSON Lines tại `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, theo kiểu path-style, nên AWS S3, R2 và MinIO đều hoạt động.
- Việc gửi đảm bảo ít nhất một lần. Lô thất bại được giữ nguyên (`last_error` của bộ chuyển tiếp cho biết lý do) và được gửi lại ở lượt tiếp theo.

Khóa bí mật được lưu trong Supabase Vault.

## Mở rộng quy mô

**Số lượt chạy đồng thời của worker.** `RUN_CONCURRENCY` (mặc định `20`) là số lượt chạy một worker xử lý cùng lúc. Tăng nó trên máy mạnh hơn, rồi chạy `casama selfhost up`. Worker mở tối đa `RUN_CONCURRENCY + 5` kết nối cơ sở dữ liệu. Theo dõi `casama_queue_depth` và cảnh báo `CasamaQueueBacklog` để biết khi nào cần thêm.

**Kích thước máy tính.** `COMPUTER_MEMORY_MB` (mặc định `2048`) đặt bộ nhớ cho mỗi máy tính mới. Mỗi máy tính cũng có 1 CPU, 512 tiến trình, `/tmp` 1 GB và 512 MB bộ nhớ dùng chung. Hãy tính bộ nhớ host khoảng 2 GB cho mỗi máy tính đang chạy, cộng với chính stack.

**Warm pool.** `WARM_POOL_SIZE` giữ sẵn số máy tính không giao diện đó đã khởi động và chưa được gán, để máy tính mới khởi động trong vài giây thay vì phải boot. Máy tính mới với kích thước mặc định sẽ nhận một máy trong pool, và pool được bổ sung sau mỗi lần nhận và mỗi phút. Máy tính desktop và máy tính kích thước tùy chỉnh luôn khởi động nguội. Mỗi máy trong pool dùng bộ nhớ trong lúc chờ. Chỉ hoạt động với nhà cung cấp Docker.

**Máy tính rảnh.** Worker cho máy tính ngủ sau 5 phút không có hoạt động, nên chỉ máy tính đang dùng mới chiếm bộ nhớ và CPU. Terminal đang mở, lệnh đang chạy và người đang xem trực tiếp giữ máy tính thức. Với nhà cung cấp Docker, máy tính đang ngủ giữ thư mục home trên đĩa trong 24 giờ (`COMPUTER_WARM_HOURS`), nên nó thức dậy trong vài giây; sau đó, hoặc sớm hơn khi đĩa còn trống dưới 25%, thư mục home được lưu trữ vào kho đối tượng và xóa đi. Khi đĩa còn trống dưới 10%, mỗi lần ngủ sẽ lưu trữ ngay. `COMPUTER_WARM_SLEEP=off` lưu trữ ở mỗi lần ngủ, như trước đây.

### Chạy máy tính trên một host riêng

Trên máy chủ công khai, hãy giữ mã không đáng tin và Docker socket tách khỏi máy chứa dữ liệu của bạn. Supervisor, proxy egress và relay TURN phải chạy cùng nhau trên host máy tính: supervisor gắn proxy và relay vào mạng của từng máy tính theo tên container.

1. Trên host máy tính, giải nén cùng bản phát hành và sao chép `.env` và `images.env` từ host ứng dụng.
2. Trong tệp compose trên host máy tính, chỉ công bố cổng của supervisor trên giao diện mạng riêng, ví dụ trong `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Chỉ kéo và khởi động các dịch vụ đó:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Trên cả hai host, đặt `TURN_PUBLIC_HOST` thành một tên trỏ đến host máy tính, và mở cổng 3478 (UDP và TCP) ở đó.
5. Trên host ứng dụng, tệp compose đặt `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` trong khối `x-casama` dùng chung. Đổi nó thành địa chỉ riêng của host máy tính (`http://10.0.0.2:8788`), rồi dừng và xóa các dịch vụ `supervisor`, `egress` và `turn` cục bộ.
6. Kết nối hai host qua mạng riêng hoặc WireGuard. Supervisor kiểm tra `SUPERVISOR_TOKEN` ở mọi lệnh gọi, nhưng không bao giờ nên để nó truy cập được từ internet.

Khi máy tính ở trên host khác, bản lưu trữ của chúng nằm trong volume `objects` của host đó. Hãy sao lưu nó ở đó, hoặc chuyển sang [lưu trữ đối tượng S3](/self-hosting/configuration#object-storage) để cả hai host thấy cùng một kho. Thêm node-exporter của host máy tính vào cài đặt Prometheus để nhận cảnh báo bộ nhớ của nó.

## Kubernetes

Helm chart được lên kế hoạch cho bản phát hành sau. Hiện tại, máy chủ tự lưu trữ chạy trên Docker Compose.

## Tài khoản không hoạt động

**Admin → Overview → Inactive accounts** đặt từng bước của quy tắc về tài khoản không sử dụng thành **Off**, **Report** hoặc **On**. Mọi thứ đều **Off** theo mặc định. **Report** chỉ đếm những gì sẽ xảy ra. **On** hành động 14 ngày sau khi bạn nhấn **Email everyone about the rule**. Tác vụ chạy hằng ngày lúc 04:05 UTC. Một lượt dọn bản lưu trữ máy tính hằng ngày cũng xóa các lượt tải lên dở dang và bản lưu trữ không còn được tham chiếu; nó từ chối chạy nếu sẽ xóa quá một nửa kho. Xem [Tài khoản không hoạt động](/guide/privacy#inactive-accounts) để biết quy tắc.

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Cấu hình](/self-hosting/configuration)
- [Nhà cung cấp máy tính](/self-hosting/computers)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
