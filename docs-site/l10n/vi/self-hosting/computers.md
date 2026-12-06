# Nhà cung cấp máy tính

Mỗi bot có thể có máy tính Linux riêng: shell, tệp, trình duyệt và, với image desktop, một màn hình bạn có thể xem trực tiếp. Supervisor của sandbox tạo các máy tính này thông qua một **nhà cung cấp**. Nhà cung cấp mặc định chạy chúng dưới dạng container Docker trên máy chủ của bạn. Bạn cũng có thể chạy chúng trên E2B, Daytona, Novita, Kubernetes, Incus, Boat hoặc Railway, trên Casama Cloud qua Casama Link, hoặc trên máy của chính mọi người qua ứng dụng đồng hành trên máy tính.

Trang này trình bày cách thiết lập và cài đặt của từng nhà cung cấp, các image máy tính, proxy egress, relay TURN cho xem trực tiếp, và giới hạn tài nguyên. Để biết máy tính làm gì cho bot, xem [Máy tính](/guide/computers).

## Các nhà cung cấp kết hợp với nhau thế nào

API và worker giao tiếp với một supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Supervisor giữ kho đối tượng và khóa bí mật dùng để tạo token cho từng máy tính, nên mọi nhà cung cấp đều chạy bên trong nó:

- **Docker** chạy trên máy chủ Docker của chính supervisor. Nó được thiết lập khi là nhà cung cấp mặc định.
- **Nhà cung cấp lưu trữ** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) được bật bằng cài đặt của chúng trên supervisor. Mỗi nhà cung cấp khởi động image máy tính của Casama với `computerd` bên trong, nên tệp, lệnh, điểm khôi phục, ngủ và đánh thức, và xem trực tiếp hoạt động giống nhau ở mọi nơi.
- **Casama Cloud** (`casama-cloud`) được thiết lập trên API và worker, không phải supervisor. Xem [Máy tính Casama Link](#casama-link-computers).
- **Máy của chính mọi người** (`local`) kết nối qua ứng dụng đồng hành trên máy tính. Tính năng này bật theo mặc định (`LOCAL_COMPUTERS`). Xem [Ứng dụng đồng hành](/guide/companion).

Mỗi máy tính ghi lại nhà cung cấp của nó khi được tạo. `DEFAULT_PROVIDER` trên supervisor quyết định nơi đặt các máy tính yêu cầu nhà cung cấp mặc định (`docker`), đó là điều các ứng dụng làm. Máy tính tạo qua API có thể chỉ định nhà cung cấp khác trong trường `provider`, miễn là nhà cung cấp đó đã được cấu hình trên supervisor.

::: warning Cài đặt nằm trên supervisor
Tệp compose đi kèm chỉ truyền cài đặt Docker cho dịch vụ `supervisor`. Để dùng nhà cung cấp lưu trữ, hãy thêm cài đặt của nó vào `services.supervisor.environment` trong tệp compose ở thư mục cài đặt (xem [Cài đặt nâng cao](/self-hosting/configuration#advanced-settings)), rồi chạy `casama selfhost up`.
:::

Để gửi mọi máy tính mới đến một nhà cung cấp lưu trữ, hãy đặt cài đặt của nó và `DEFAULT_PROVIDER`, ví dụ:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Khi nhà cung cấp mặc định là dịch vụ lưu trữ, supervisor hoàn toàn không thiết lập Docker, nên không cần Docker socket. Supervisor từ chối khởi động nếu `DEFAULT_PROVIDER` chỉ định một nhà cung cấp chưa được cấu hình.

## Docker

Nhà cung cấp mặc định. Mỗi máy tính là một container tên `casama-c-<id>` với volume riêng cho `/home/casama` và mạng Docker nội bộ riêng. Supervisor tham gia mạng đó để kết nối với `computerd`, proxy egress tham gia để cho máy tính truy cập internet, và relay TURN tham gia mạng của các máy tính desktop để xem trực tiếp.

Mỗi container chạy với:

- người dùng `1000:1000`, hệ thống tệp gốc chỉ đọc, và `/tmp` là hệ thống tệp trong bộ nhớ 1 GB;
- bỏ toàn bộ Linux capabilities và `no-new-privileges`;
- giới hạn CPU, bộ nhớ (swap giới hạn bằng cùng mức đó) và 512 tiến trình;
- `HTTP_PROXY` và `HTTPS_PROXY` trỏ đến proxy egress với thông tin đăng nhập riêng cho từng máy tính.

### gVisor trên Linux

Với gVisor (`runsc`), mỗi máy tính có một kernel chạy trong không gian người dùng nằm giữa nó và máy chủ host. Trình cài đặt đặt `SANDBOX_RUNTIME=runsc` ở lần chạy đầu khi `docker info` liệt kê `runsc`. Để thêm sau, hãy cài gVisor, đăng ký với Docker, đặt `SANDBOX_RUNTIME=runsc` trong `.env` và chạy `casama selfhost up`. Máy tính sẽ dùng nó vào lần khởi động tiếp theo.

### Cài đặt Docker

| Tên                      | Mặc định của Compose                         | Tác dụng                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Do trình cài đặt đặt                    | Runtime Docker cho máy tính (`runsc` cho gVisor). Để trống: mặc định của Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` từ `images.env` | Image cho máy tính không giao diện.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` từ `images.env`  | Image cho máy tính desktop.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Bộ nhớ cho mỗi máy tính mới.                                                |
| `COMPUTER_CPUS`           | `1` (Compose không truyền)             | Số CPU cho mỗi máy tính mới.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | Số CPU một máy tính có thể dùng khi máy còn rảnh; khi máy bận, phần chia của mỗi máy tính vẫn theo kích thước của nó. Với giá trị 2, trình duyệt khởi động nhanh hơn khoảng ba lần dưới gVisor. |
| `WARM_POOL_SIZE`          | `0`                                     | Số máy tính không giao diện đã khởi động sẵn để chờ. Xem [Mở rộng quy mô](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Docker socket mà supervisor dùng.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Tên container của proxy egress.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | API điều khiển của proxy egress.                                              |
| `EGRESS_CONTROL_TOKEN`    | Tự tạo                               | Token cho API điều khiển.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Tên container của relay TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Tên container của chính supervisor, để nó có thể tham gia mạng của máy tính.       |
| `COMPUTER_TOKEN_SECRET`   | Tự tạo                               | Dùng để tạo token cho từng máy tính. Đừng thay đổi trên máy chủ đang chạy.         |

Compose đặt tên cho các container proxy egress, relay TURN và supervisor với một tiền tố, `CASAMA_CONTAINER_PREFIX` (mặc định `casama-selfhost`), và container, mạng và volume của máy tính bot cũng dùng tiền tố này (`NAME_PREFIX` trên supervisor). Để chạy hai bộ Casama trên một máy chủ Docker, hãy cho bộ thứ hai tiền tố và cổng riêng trong `.env` của nó.

## E2B

Chạy máy tính dưới dạng sandbox E2B từ các template dựng từ image của Casama.

1. Dựng template E2B từ image không giao diện (và image desktop cho xem trực tiếp), với `computerd` là lệnh khởi động. Đặt tên là `casama-computer-headless` và `casama-computer-desktop`, hoặc đặt tên ở bên dưới.
2. Thêm cài đặt vào supervisor và chạy `casama selfhost up`.

| Tên                    | Mặc định                     | Tác dụng                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (trống)                     | Bật nhà cung cấp.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Địa chỉ API của E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template cho máy tính không giao diện. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template cho máy tính desktop.  |

## Daytona

Chạy máy tính từ các snapshot Daytona dựng từ image của Casama.

| Tên                         | Mặc định                         | Tác dụng                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (trống)                         | Bật nhà cung cấp.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Địa chỉ API của Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (trống)                         | Tổ chức Daytona của bạn.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot cho máy tính không giao diện. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot cho máy tính desktop.  |

## Novita

Novita Agent Sandbox tương thích với E2B: dựng template từ các image giống như với E2B.

| Tên                       | Mặc định                            | Tác dụng                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (trống)                            | Bật nhà cung cấp.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Địa chỉ API của Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template cho máy tính không giao diện. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template cho máy tính desktop.  |

## Nhà cung cấp dựa trên image

Kubernetes, Incus, Boat và Railway chạy image máy tính trực tiếp từ registry. Chúng dùng chung hai cài đặt:

| Tên                    | Mặc định                                          | Tác dụng                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Image cho máy tính không giao diện.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Image cho máy tính desktop.    |

Nếu bạn tự dựng image, hãy đẩy chúng lên registry mà các nhà cung cấp này có thể kéo về, và đặt cả hai.

### Kubernetes

Mỗi máy tính một pod, được tạo trong một namespace qua Kubernetes API. Bên trong cluster, supervisor dùng service account của nó và kết nối với pod qua IP; bên ngoài, nó dùng pod proxy của API server.

| Tên                     | Mặc định                         | Tác dụng                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (trống)                         | Bật nhà cung cấp: namespace cho các pod máy tính.             |
| `K8S_API_URL`            | API server trong cluster       | Địa chỉ API server, khi supervisor chạy bên ngoài cluster.   |
| `K8S_TOKEN`              | Token service account của pod | Bearer token cho API server.                                    |
| `K8S_CA_FILE`            | CA service account của pod    | Tệp chứng chỉ CA cho API server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (trống)                         | Image pull secret cho các pod máy tính.                                |
| `K8S_RUNTIME_CLASS`      | (trống)                         | Runtime class cho các pod máy tính, ví dụ gVisor hoặc Kata.        |

Supervisor cần quyền `create`, `get`, `list` và `delete` trên pod, và quyền truy cập `pods/proxy`, trong namespace đó.

### Incus

Mỗi máy tính một container, kéo từ registry OCI và kết nối qua địa chỉ IPv4 của instance.

| Tên                      | Mặc định             | Tác dụng                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (trống)             | Bật nhà cung cấp: địa chỉ API của Incus, ví dụ `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (trống)             | Bearer token. Hoặc dùng chứng chỉ client:                          |
| `INCUS_CLIENT_CERT_FILE`  | (trống)             | Tệp chứng chỉ client.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (trống)             | Tệp khóa client.                                                    |
| `INCUS_CA_FILE`           | (trống)             | Chứng chỉ CA cho máy chủ Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry chứa các image. Phần `ghcr.io/` trong tên image được bỏ đi. |
| `INCUS_PROJECT`           | (trống)             | Project Incus.                                                       |

### Boat

Mỗi máy tính một VM. Boat không chạy image OCI, nên VM chạy image máy tính bằng Docker.

| Tên                        | Mặc định                         | Tác dụng                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (trống)                         | Bật nhà cung cấp cho supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Địa chỉ API của Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (trống)                         | Loại sandbox Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (trống)                         | Client ID của ứng dụng OAuth Boat phía máy chủ (bật “Đăng nhập bằng Boat” chỉ với một lần bấm). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (trống)                         | Client secret của ứng dụng OAuth Boat phía máy chủ (giữ trên máy chủ API/worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Ghi đè redirect URI tùy chọn, đã đăng ký trên ứng dụng OAuth Boat của bạn.             |

Để bật **Đăng nhập bằng Boat** trong Cài đặt → Máy tính → Nhà cung cấp sandbox, hãy tạo một ứng dụng OAuth trong Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` hoặc trong bảng điều khiển Boat ở mục **OAuth apps**) và đặt `BOAT_OAUTH_CLIENT_ID` và `BOAT_OAUTH_CLIENT_SECRET` trên máy chủ API và worker. Casama chỉ yêu cầu các phạm vi tối thiểu cần thiết (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) và tự động làm mới access token.

### Railway

Mỗi máy tính một service Railway, trong cùng một project và environment, với một tên miền Railway cho mỗi cổng.

| Tên                             | Mặc định                         | Tác dụng                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (trống)                         | API token của Railway. Cùng với hai cài đặt tiếp theo, bật nhà cung cấp cho supervisor.  |
| `RAILWAY_PROJECT_ID`             | (trống)                         | Project cho các service máy tính.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (trống)                         | Environment cho các service máy tính.                                               |
| `RAILWAY_TOKEN_KIND`             | (tài khoản)                       | `project` khi `RAILWAY_TOKEN` là project token.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (trống)                         | Client ID của ứng dụng OAuth Railway phía máy chủ (bật “Đăng nhập bằng Railway”).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (trống)                         | Client secret của ứng dụng OAuth Railway phía máy chủ (giữ trên máy chủ API/worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Ghi đè redirect URI tùy chọn, đã đăng ký trên ứng dụng OAuth Railway của bạn.             |

Để có **Đăng nhập bằng Railway** chỉ với một lần bấm, hãy tạo một ứng dụng Web OAuth trong cài đặt workspace Railway → **Developer → New OAuth App** với redirect URI `https://<your-api>/oauth/railway/callback` và đặt `RAILWAY_OAUTH_CLIENT_ID` và `RAILWAY_OAUTH_CLIENT_SECRET`. Casama tự động tìm project đã chọn và environment `production` của nó.

### DigitalOcean

| Tên                                | Mặc định                             | Tác dụng                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (trống)                             | Client ID của ứng dụng OAuth DigitalOcean phía máy chủ (bật “Đăng nhập bằng DigitalOcean”). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (trống)                             | Client secret của ứng dụng OAuth DigitalOcean phía máy chủ (giữ trên máy chủ API/worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Ghi đè redirect URI tùy chọn, đã đăng ký trên ứng dụng OAuth DigitalOcean của bạn.         |

### Những gì thay đổi với nhà cung cấp lưu trữ

- **Truy cập internet.** Máy tính lưu trữ bên ngoài dùng mạng riêng của nhà cung cấp, nên việc chặn dải địa chỉ riêng của proxy egress không áp dụng.
- **Xem trực tiếp** cần relay TURN truy cập được từ internet. Supervisor cung cấp `TURN_PUBLIC_HOST` và `TURN_PORT` cho máy tính lưu trữ bên ngoài.
- **Giới hạn tài nguyên.** `COMPUTER_MEMORY_MB` và `COMPUTER_CPUS` chỉ áp dụng cho Docker. Nhà cung cấp lưu trữ chỉ đặt CPU và bộ nhớ cho máy tính có kích thước riêng; nếu không, mặc định của nhà cung cấp được áp dụng.
- **Warm pool** chỉ có trên Docker.
- Bản lưu trữ khi ngủ vẫn được đưa vào kho đối tượng của supervisor.

## Máy tính Casama Link

Khi đặt `CASAMA_CLOUD_URL` và `CASAMA_CLOUD_KEY` trên API và worker, máy tính tạo với nhà cung cấp `casama-cloud` sẽ chạy trên Casama Cloud, và thời gian chạy được tính phí cho không gian làm việc Casama Cloud đã tạo khóa. Khóa cần phạm vi `computers`; khóa tạo bằng cách liên kết cho truy cập từ xa không có phạm vi này. Xem trực tiếp và terminal không khả dụng cho các máy tính này. Xem [Máy tính và tín dụng đám mây](/self-hosting/casama-link-cloud) và [Cấu hình](/self-hosting/configuration#casama-link).

## Image

Casama có hai image máy tính, đều được dựng từ `infra/images/computer/`:

| Image                       | Thành phần                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, công cụ shell, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf và Tesseract |
| `computer-desktop`          | Image không giao diện, cộng thêm X server, trình quản lý cửa sổ, công cụ trợ năng, trình soạn thảo văn bản và trình phát Neko WebRTC cho xem trực tiếp |

Bản phát hành ghim cả hai image trong `images.env`, và chúng được dựng từ mã nguồn công khai. Lấy image desktop bằng tùy chọn `--with-desktop` của trình cài đặt.

Để tự dựng từ kho mã công khai:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Cả hai đều dựng được trên x86-64 và ARM64. `computerd` lắng nghe ở cổng 7070; image không giao diện khởi động nó bằng `CMD ["computerd"]`, còn image desktop bằng `desktop-start`. Đặt `COMPUTER_IMAGE_HEADLESS` và `COMPUTER_IMAGE_DESKTOP` để dùng chúng.

Mỗi bản cập nhật mang theo image mới. Máy tính dùng image mới vào lần ngủ và đánh thức tiếp theo. Với nhà cung cấp lưu trữ, hãy dựng lại cả template, snapshot hoặc image trong registry.

## Proxy egress

Dịch vụ `egress` là đường duy nhất từ máy tính Docker ra internet. Đây là một HTTP forward proxy (yêu cầu thông thường và `CONNECT`):

- Mỗi máy tính xác thực bằng thông tin đăng nhập riêng, nên proxy biết máy tính nào tạo ra từng kết nối.
- Proxy tự phân giải tên host và từ chối nếu bất kỳ địa chỉ nào là địa chỉ riêng, loopback, link-local (metadata đám mây), CGNAT, multicast hoặc dành riêng, kể cả IPv6 ánh xạ từ IPv4. Sau đó nó kết nối đến đúng địa chỉ đã kiểm tra, nhờ vậy chặn được DNS rebinding.
- Lưu lượng không phải HTTP, như SSH, không có đường ra ngoài.
- `EGRESS_BLOCKED_CIDRS` trên dịch vụ `egress` thêm các dải địa chỉ cần chặn.
- `EGRESS_ABUSE=on` còn từ chối các cổng gửi thư đi và lưu lượng đào tiền mã hóa, đồng thời báo cáo chúng. Tùy chọn này tắt theo mặc định trên máy chủ tự lưu trữ.

Máy tính không thể truy cập mạng LAN của bạn qua proxy. `OUTBOUND_ALLOW_CIDRS` cho phép API và worker truy cập dịch vụ trong LAN, không phải máy tính.

## TURN cho xem trực tiếp

Xem trực tiếp truyền màn hình của máy tính desktop qua WebRTC thông qua dịch vụ `turn` (coturn). Người xem luôn dùng relay; luồng media đi người xem ↔ relay ↔ máy tính, nên máy tính không bao giờ bị truy cập từ bên ngoài. Relay từ chối mọi địa chỉ peer ngoại trừ chính nó, nên không thể dùng nó để truy cập các host khác.

1. Lấy image desktop (`./install.sh --with-desktop`).
2. Mở cổng 3478, cả UDP và TCP, trên máy chủ. Compose công bố cả hai.
3. Đảm bảo `TURN_PUBLIC_HOST` là một tên mà người xem phân giải được về máy chủ. Trình cài đặt đặt nó thành tên miền của bạn, hoặc `localhost` với `--local`.

Trình phát khởi động khi có người xem đầu tiên và dừng 60 giây sau khi người cuối cùng rời đi (`STREAM_IDLE_STOP_MS` trên supervisor). Thông tin đăng nhập có thời hạn ngắn và được tạo từ `TURN_SECRET`. Relay đi kèm không phục vụ TLS (`turns:` trên 5349), nên người xem trên mạng chặn UDP và cổng 3478 không thể kết nối.

Khi bật truy cập từ xa của Casama Link, người xem không ở trên chính máy tính của máy chủ không thể kết nối với relay này. Thay vào đó, họ nhận thông tin đăng nhập cho relay của Casama Cloud, và container `turn` chuyển tiếp thêm một cổng (3479, không công bố) đến đó, để máy tính của bot có thể kết nối mà không cần đường ra nào khác. Xem [Xem trực tiếp khi không ở cạnh máy tính](/self-hosting/remote-access#live-view-away-from-the-computer).

## Giới hạn tài nguyên

| Giới hạn              | Mặc định của Docker                    | Đặt bằng                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Bộ nhớ             | 2048 MB (swap giới hạn cùng mức)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (thêm vào Compose)          |
| CPU khi máy rảnh    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Tiến trình          | 512                               | Cố định                                        |
| `/tmp`             | 1 GB trong bộ nhớ                    | Cố định                                        |
| Bộ nhớ dùng chung      | 512 MB                            | Cố định                                        |
| Thời gian rảnh trước khi ngủ  | 5 phút                         | Cố định                                        |

Thư mục home nằm trên một volume Docker riêng cho từng máy tính, không có giới hạn dung lượng riêng; hãy theo dõi dung lượng đĩa trên host. Máy tính nhóm chỉ có một màn hình, nên quản trị viên không gian làm việc đặt số bot được dùng công cụ desktop cùng lúc từ menu của máy tính nhóm (**Người dùng màn hình cùng lúc**).

## Liên quan

- [Máy tính](/guide/computers)
- [Máy tính và tín dụng đám mây](/self-hosting/casama-link-cloud)
- [Ứng dụng đồng hành](/guide/companion)
- [Cấu hình](/self-hosting/configuration)
- [Vận hành](/self-hosting/operations)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
