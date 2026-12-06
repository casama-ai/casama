# Cài đặt trên máy chủ

Chạy Casama trên máy chủ Linux, máy chủ tại nhà hoặc máy Mac có Docker. Bản phát hành tự lưu trữ trên GitHub chứa mọi thứ cần để cài đặt: tệp compose, cài đặt Caddy, gateway và tìm kiếm, `install.sh`, và `images.env`, tệp ghim mọi image. Bạn không cần tài khoản GitHub hay đăng nhập registry.

Máy chủ cần có giấy phép trước khi làm bất kỳ việc gì. Giấy phép cá nhân là miễn phí. Xem [Giấy phép](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Yêu cầu

| Mục        | Tối thiểu                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Hệ điều hành          | Linux có Docker Engine. macOS có Docker Desktop dùng được để thử nghiệm.                                      |
| Docker      | Docker Engine với Docker Compose v2 (`docker compose`). Người dùng của bạn phải chạy được `docker`.           |
| Công cụ       | `bash`, `openssl`, `curl` và `tar`                                                                        |
| CPU và RAM | 4 vCPU và 8 GB RAM cho vài máy tính chạy cùng lúc. Tính khoảng 2 GB RAM cho mỗi máy tính đang chạy.             |
| Đĩa        | Từ 40 GB trở lên. Các image tải về khoảng 2,5 GB và chiếm khoảng 10 GB sau khi giải nén; thư mục home và snapshot chiếm phần còn lại.                      |
| Tên miền      | Với máy chủ công khai, một tên DNS (ví dụ `casama.example.com`) trỏ đến máy.               |
| Internet    | HTTPS ra ngoài để tải image, và để gia hạn giấy phép tại `api.casama.ai`.                           |

Trình cài đặt cảnh báo khi máy có ít hơn khoảng 8 GB bộ nhớ, vì máy tính có thể khởi động không ổn định.

### Cổng

| Cổng            | Giao thức  | Dùng cho                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP, và kiểm tra chứng chỉ Let's Encrypt                            |
| 443             | TCP       | HTTPS: API và Supabase                                           |
| 3478            | UDP, TCP  | Relay TURN cho xem trực tiếp                                              |
| 8790            | TCP       | Pages, khi bạn phục vụ chúng trên một cổng thay vì tên miền riêng      |
| 127.0.0.1:3001  | TCP       | Grafana (profile monitoring), chỉ trên giao diện loopback          |

Với máy chủ công khai, hãy mở cổng 80, 443 và 3478 (UDP và TCP) trên tường lửa. Với `--local`, không cần cho máy khác truy cập gì cả. Với `--lan`, chỉ mở cổng HTTP (và 3478 cho xem trực tiếp) cho mạng cục bộ. Để dùng máy chủ `--local` từ điện thoại mà không cần tên miền hay mở cổng, xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access).

### Tên miền và TLS

Với `--domain`, Caddy yêu cầu chứng chỉ cho tên đó ở lần khởi động đầu tiên. Trước khi cài đặt, hãy đảm bảo:

- bản ghi A (hoặc AAAA) của tên miền trỏ đến máy chủ, và
- cổng 80 và 443 truy cập được từ internet.

Nếu đã có một proxy khác kết thúc TLS phía trước máy, xem [Đứng sau một proxy khác](/self-hosting/configuration#behind-another-proxy).

## Cài đặt bằng CLI

Cài [`casama` CLI](/develop/cli), rồi chạy một trong các lệnh sau:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Lệnh tải bản phát hành mới nhất, kiểm tra nó, ghi `.env` với các khóa bí mật mới và `images.env` với các image đã ghim, kéo image về, khởi động stack và chờ nó phản hồi. Bạn không cần bản sao mã nguồn nào.

### Truy cập từ mạng cục bộ (`--lan`)

Máy chủ `--local` chỉ phản hồi trên máy mà nó chạy. Để dùng từ các thiết bị khác trong cùng mạng (điện thoại, máy tính khác), hãy cài với `--lan`, hoặc chạy lại với `--lan` trên bản cài `--local` hiện có:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Khi đó máy chủ lắng nghe trên mọi giao diện mạng, và địa chỉ của nó trở thành `http://<LAN address>[:port]`, được lệnh in ra khi xong. Nhập địa chỉ đó vào ứng dụng trên các thiết bị khác. Khóa và dữ liệu của bạn vẫn giữ nguyên.

::: warning HTTP thường
`--lan` phục vụ HTTP thường trên mạng cục bộ: bất kỳ ai trong cùng mạng đều vào được trang đăng nhập, và lưu lượng không được mã hóa. Hãy dùng trên mạng bạn tin cậy. Với mọi trường hợp khác, hãy dùng tên miền (`--domain`) hoặc [truy cập từ xa](/self-hosting/remote-access).
:::

`--lan` là một tùy chọn CLI. Không thể kết hợp với `--domain`, và nó từ chối máy chủ đã có địa chỉ https.

## Cài đặt bằng install.sh

Bản phát hành mới nhất luôn được liệt kê trong một tệp: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Tệp ghi phiên bản, địa chỉ của gói (`bundle_url`) và SHA-256 của nó (`bundle_sha256`).

1. Đọc manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Tải tệp tại `bundle_url`, có tên `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Kiểm tra rằng lệnh này in ra cùng giá trị với `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Giải nén, vào thư mục mới và chạy trình cài đặt:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Hãy giữ thư mục đó. `.env` trong đó chứa các khóa của máy chủ, và `images.env` ghi lại phiên bản bạn đang chạy.

::: warning Sao lưu `.env`
`.env` chứa khóa máy chủ cho mã hóa khi lưu trữ (`CONTENT_ENCRYPTION_KEY`, trừ khi đặt AWS KMS) và instance id của máy chủ. Không có khóa, dữ liệu đã mã hóa không thể đọc được.
:::

| Tùy chọn | Tác dụng |
| --- | --- |
| `--domain <name>` | Máy chủ công khai tại `https://<name>` với HTTPS tự động |
| `--local` | Chỉ máy này, qua HTTP thường |
| `--http-port <n>` | Cổng trên host cho HTTP (mặc định `80`) |
| `--license-key <key>` | Khóa giấy phép để bắt đầu. Nếu không có, máy chủ khởi động ở chế độ thiết lập |
| `--with-desktop` | Kéo thêm image máy tính desktop, cần cho xem trực tiếp. Dung lượng lớn hơn |
| `--monitoring` | Thêm Prometheus và Grafana |
| `--search` | Thêm SearXNG, để bot tìm kiếm web mà không cần khóa tìm kiếm |
| `--backups` | Thêm sao lưu ngoài máy chủ hằng ngày có mã hóa. Xem [Vận hành](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS kết thúc tại một tunnel hoặc proxy khác. Cần `--domain` |
| `--turn-host <name>` | Tên hoặc IP dùng cho xem trực tiếp, khi khác với `--domain` |
| `--admin-email <list>` | Email quản trị viên instance, phân cách bằng dấu phẩy |
| `--settings <file>` | Gộp các dòng `KEY=VALUE` từ một tệp vào `.env` |
| `--no-start` | Ghi `.env` và kéo image mà không khởi động |

`./install.sh --help` cũng liệt kê chúng. Chạy lại sẽ giữ `.env`, nên dữ liệu, khóa và instance id vẫn giữ nguyên.

### `--local` so với `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Địa chỉ             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Không có                                    | Tự động (Let's Encrypt qua Caddy)       |
| Ai truy cập được    | Máy này                            | Bất kỳ ai truy cập được tên miền               |
| Danh sách cho phép đăng ký   | Có (hook chạy qua mạng Docker) | Có                             |
| Host TURN cho xem trực tiếp | `localhost`                             | Tên miền                                    |

## Xác minh image

Mỗi image đều được ký bằng [cosign](https://docs.sigstore.dev). `images.env` ghim từng image theo digest, nên stack chạy đúng những gì bản phát hành liệt kê.

## Lần đăng nhập đầu tiên và chủ sở hữu instance

Tài khoản đầu tiên được tạo trên máy chủ mới trở thành **chủ sở hữu instance**. Chủ sở hữu có bảng điều khiển quản trị trong Cài đặt, nơi họ xem tình trạng từng dịch vụ, quản lý không gian làm việc và kiểm tra cập nhật.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

Bảng điều khiển quản trị tự khóa sau năm phút không hoạt động, khi ứng dụng chuyển xuống nền, và khi bạn rời khỏi nó. **Khóa ngay** khóa lập tức. Mở khóa bằng mật khẩu tài khoản hoặc mã dùng một lần gửi qua email (mã qua email cần SMTP); tài khoản có đăng nhập hai bước cũng phải nhập mã từ ứng dụng xác thực. Phần còn lại của ứng dụng vẫn giữ đăng nhập. Các thay đổi quản trị yêu cầu bạn xác nhận bằng một lần đăng nhập mới, tối đa một lần mỗi 45 giây.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Ngoài mật khẩu, có ba cách để mở khóa bảng điều khiển và xác nhận thay đổi:

- **Screen lock** trong ứng dụng iPhone, iPad và Android, và trong ứng dụng Mac tải từ casama.ai hoặc Mac App Store. Sau khi bạn mở khóa bằng khóa truy cập hoặc mật khẩu, ứng dụng sẽ đề nghị thiết lập (hoặc dùng **Admin → Security**). Thiết bị tạo một khóa trong chip bảo mật, chỉ dùng được sau Face ID, Touch ID, vân tay hoặc mật mã hay mật khẩu của thiết bị; khóa ký một thử thách dùng một lần từ máy chủ, và máy chủ kiểm tra bằng nửa công khai của khóa. Khóa riêng không bao giờ rời khỏi thiết bị. Các thiết bị được liệt kê, và có thể gỡ bỏ, trong **Admin → Security**. Ứng dụng Mac bạn tự dựng mà không có chữ ký của Apple không thể giữ khóa như vậy, nên không có tùy chọn này.
- **Verify with a passkey** ở nơi ứng dụng dùng được khóa truy cập của bạn (web, và ứng dụng iPhone và Android trên máy chủ có khóa truy cập dành cho `casama.ai`): chỉ một lần Face ID, vân tay hoặc mật mã thiết bị.
- **Mã PIN quản trị** gồm 6 chữ số, đặt trong **Admin → Security**. Mã được lưu trên máy chủ của bạn dưới dạng hash có salt, không bao giờ trên thiết bị, và chỉ xác nhận cho thiết bị đã đăng nhập. Mã PIN dễ đoán (000000, 123456, 121212 và tương tự) bị từ chối. Nhập sai năm lần liên tiếp sẽ tắt mã PIN và gửi email cho bạn; hãy đặt mã mới sau đó. Đặt, đổi hoặc xóa mã PIN, hoặc thêm điện thoại, cần Face ID trên điện thoại đã thiết lập, khóa truy cập hoặc mật khẩu, không bao giờ là mã PIN.

Mỗi cách trên được tính là cả hai bước, kể cả với tài khoản có ứng dụng xác thực. Máy chủ ghi lại lần kiểm tra vào phiên bạn đang đăng nhập (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` và `/v1/admin/checks/pin`), và nó được tính như một lần đăng nhập mới chỉ cho phiên đó. Mật khẩu là phương án dự phòng, tiếp theo là mã từ ứng dụng xác thực khi tài khoản có đăng nhập hai bước.

API độc lập yêu cầu một lần đăng nhập trong năm phút gần nhất cho thao tác đọc quản trị và trong một phút gần nhất cho thay đổi, cùng mã hai bước khi tài khoản có ứng dụng xác thực. Làm mới token không kéo dài các khoảng thời gian này, nên ngay cả khi bảng điều khiển đang hoạt động, thỉnh thoảng nó vẫn yêu cầu bạn xác minh lại. Cùng quy tắc một phút áp dụng cho việc phê duyệt hành động của bot quản trị, tạo mã quét để đăng nhập với tư cách chủ sở hữu instance, và thay đổi một yêu cầu Kho mẫu. Bên gọi API và CLI phải xác thực lại khi nhận `admin_reauthentication_required` hoặc `admin_confirmation_required` (HTTP 403). Hook xác thực tùy chỉnh phải giữ nguyên các phương thức xác thực `amr` đã ký cùng dấu thời gian và claim `aal`; thiếu bằng chứng sẽ bị từ chối, kể cả khi token vừa mới được cấp. Trang tổng quan chỉ dành cho chủ sở hữu, dùng để tìm bảng điều khiển trong Cài đặt, vẫn khả dụng với phiên thông thường; số liệu tổng hợp của instance vẫn hiển thị mà không cần mở khóa.

1. Mở ứng dụng Casama và trỏ nó đến máy chủ của bạn (xem phần tiếp theo).
2. Tạo tài khoản bằng email và mật khẩu.
3. Nhận giấy phép: xem [Nhận giấy phép](#get-your-license).
4. Thêm khóa mô hình (hoặc endpoint mô hình cục bộ) và tạo bot đầu tiên.

Máy chủ mới không gửi email, nên hãy bắt đầu bằng mật khẩu: liên kết đăng nhập qua email cần [SMTP](/self-hosting/configuration#email). Tài khoản mới được tự động xác nhận cho đến khi bạn bật xác nhận email.

Để chỉ định rõ chủ sở hữu, hãy đặt `INSTANCE_ADMIN_EMAILS` thành danh sách email phân cách bằng dấu phẩy trong `.env` ở thư mục cài đặt, rồi chạy `casama selfhost up`.

## Nhận giấy phép

Cho đến khi có giấy phép, máy chủ mới ở chế độ thiết lập: bạn có thể đăng nhập, kiểm tra trạng thái và nhập giấy phép. Chưa có gì khác hoạt động.

- **Cá nhân:** mở ứng dụng Casama đã kết nối với máy chủ và đăng nhập bằng tài khoản Casama khi ứng dụng yêu cầu để nhận giấy phép cá nhân miễn phí, hoặc chạy `casama selfhost license personal` trên máy chủ.
- **Doanh nghiệp hoặc dùng thử:** nhập khóa bạn được gửi.

Xem [Giấy phép](/self-hosting/licenses).

## Kết nối ứng dụng và CLI

**Trong ứng dụng** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Trên màn hình đăng nhập, chạm **Tùy chọn khác**.
2. Chạm chip **Máy chủ**, chip hiện máy chủ hiện tại.
3. Nhập địa chỉ máy chủ của bạn, ví dụ `https://casama.example.com`, rồi chạm **Kết nối**.

Ứng dụng ghi nhớ địa chỉ. Nếu không kết nối được với máy chủ, màn hình lỗi cũng có **Dùng máy chủ khác**.

**Với CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Bạn cũng có thể truyền địa chỉ cho một lệnh bằng tùy chọn toàn cục `--api` (`casama --api https://casama.example.com login --email you@example.com`) hoặc đặt `CASAMA_API_URL`.

## Gia cố cho production

### Dùng gVisor cho máy tính

gVisor (`runsc`) cho mỗi máy tính một ranh giới kernel riêng. Cài nó trên host Linux và đăng ký với Docker (xem tài liệu của gVisor), rồi kiểm tra rằng Docker liệt kê nó:

```sh
docker info | grep -i runsc
```

Bản cài đặt đầu tiên tự động dùng nó. Với bản cài đặt hiện có, hãy tự đặt:

1. Trong `.env` ở thư mục cài đặt, đặt `SANDBOX_RUNTIME=runsc`.
2. Chạy `casama selfhost up`.

Máy tính mới khởi động dưới gVisor. Máy tính đang chạy giữ runtime cũ cho đến khi ngủ và thức dậy.

Không có gVisor, máy tính dùng runtime mặc định của Docker (runc) cùng các biện pháp kiểm soát khác: người dùng không phải root, hệ thống tệp gốc chỉ đọc, không có capabilities, `no-new-privileges`, mạng riêng cho từng máy tính, proxy egress và giới hạn tài nguyên.

### Chạy máy tính trên host thứ hai

Với máy chủ công khai, hãy giữ mã không đáng tin và Docker socket tách khỏi máy chứa dữ liệu của bạn. Chạy supervisor, proxy egress và relay TURN trên host thứ hai, rồi trỏ API và worker đến đó qua mạng riêng hoặc WireGuard. Xem [Chạy máy tính trên một host riêng](/self-hosting/operations#run-computers-on-a-separate-host).

### Tường lửa

- Chỉ cho phép kết nối vào 80/tcp, 443/tcp và 3478 (UDP và TCP). Chỉ cho phép 8790/tcp nếu bạn phục vụ Pages trên một cổng.
- Giữ Grafana trên giao diện loopback và truy cập nó qua SSH tunnel.
- Không bao giờ để lộ supervisor (8788), cổng nội bộ của API (8787) hoặc Postgres ra internet.
- Cổng do Docker công bố bỏ qua một số tường lửa của host (ví dụ ufw). Hãy kiểm tra từ một máy khác rằng chỉ các cổng trên phản hồi.

### Kiểm tra khác

- Phục vụ Pages từ tên miền riêng, để trang của bot không bao giờ dùng chung origin với Casama. Xem [Pages](/self-hosting/configuration#core-and-urls).
- Bật xác nhận email và thiết lập [SMTP](/self-hosting/configuration#email).
- Giới hạn người được đăng ký bằng `DISABLE_SIGNUP` hoặc [danh sách cho phép đăng ký](/self-hosting/configuration#sign-ups-and-allowlists).
- Thiết lập [sao lưu có mã hóa](/self-hosting/operations#back-up-your-server) và sao chép chúng ra khỏi máy.
- Cân nhắc [mã hóa khi lưu trữ](/self-hosting/configuration#encryption-keys) cho nội dung không gian làm việc.
- Giữ `COMPUTER_HOST_MEMORY_GB` ở mức máy có thể đáp ứng. Xem [Dung lượng máy chủ](/self-hosting/operations#server-capacity).

## Chưa có trong bản phát hành này

Helm chart cho Kubernetes được lên kế hoạch cho bản phát hành sau. Hiện tại, bản cài đặt máy chủ dùng Docker Compose.

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Giấy phép](/self-hosting/licenses)
- [Cập nhật và khôi phục phiên bản](/self-hosting/updates)
- [Cấu hình](/self-hosting/configuration)
- [Vận hành](/self-hosting/operations)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
