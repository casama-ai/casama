# Khắc phục sự cố

Các vấn đề bạn có thể gặp khi chạy máy chủ Casama của riêng mình, mỗi vấn đề gồm triệu chứng, nguyên nhân và cách khắc phục. Hầu hết đều bắt đầu với cùng hai lệnh:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Chủ sở hữu instance cũng có thể kiểm tra tình trạng từng dịch vụ trong Cài đặt → admin console.

## Giấy phép

### “license_required”

**Nguyên nhân:** Máy chủ chưa có giấy phép, nên đang ở chế độ thiết lập.

**Cách khắc phục:** Đăng nhập bằng tài khoản Casama trong ứng dụng đã kết nối với máy chủ để nhận giấy phép cá nhân, hoặc nhập khóa doanh nghiệp. Trên máy chủ, chạy `casama selfhost license personal` để nhận giấy phép cá nhân. Xem [Giấy phép](/self-hosting/licenses).

### “license_expired”

**Nguyên nhân:** Giấy phép đã hết hạn hơn 14 ngày, nên các lượt chạy bot mới bị dừng. Dữ liệu của bạn vẫn còn để đọc, xuất và sao lưu.

**Cách khắc phục:** Đảm bảo máy chủ kết nối được với `api.casama.ai` để khóa cá nhân hoặc dùng thử có thể gia hạn, hoặc nhập khóa mới.

### “license_seats”

**Nguyên nhân:** Thêm thành viên cần thêm suất. Giấy phép cá nhân có một thành viên.

**Cách khắc phục:** Nhận [giấy phép doanh nghiệp](/self-hosting/licenses#business) với đủ suất, hoặc xóa bớt một thành viên.

### Giấy phép ngừng gia hạn

**Nguyên nhân:** Máy chủ không kết nối được với `api.casama.ai`, hoặc giấy phép đã chuyển đi: bạn đã đăng nhập nhận giấy phép cá nhân trên một máy tính khác.

**Cách khắc phục:** Kiểm tra kết nối HTTPS ra ngoài. Để dùng lại máy chủ này, hãy nhận giấy phép cá nhân trên nó; giấy phép sẽ chuyển về.

## Cài đặt

### “Docker is not running (or this user cannot use it)”

**Nguyên nhân:** Docker daemon chưa chạy, hoặc người dùng của bạn không được phép dùng nó.

**Cách khắc phục:** Khởi động Docker (`sudo systemctl start docker`, hoặc mở Docker Desktop). Trên Linux, thêm người dùng của bạn vào nhóm `docker` (`sudo usermod -aG docker $USER`), đăng xuất rồi đăng nhập lại, và chạy `docker info` để kiểm tra.

**Trong bước thiết lập có hướng dẫn của ứng dụng Mac** (Thiết lập Casama trên máy Mac này), bước Docker chờ đến khi `docker info` phản hồi. Nếu phải chờ hơn một phút:

- Tìm biểu tượng cá voi của Docker trên thanh menu. Docker sẵn sàng khi biểu tượng ngừng chuyển động.
- Nếu Docker hiện cửa sổ yêu cầu chấp nhận điều khoản, hãy hoàn tất bước đó trước. Đăng nhập Docker là không bắt buộc.
- Chạy `docker info` trong Terminal. Nếu lệnh in ra phiên bản server, nhấn **Kiểm tra lại** trong ứng dụng. Nếu lệnh báo lỗi, thoát Docker từ menu của nó, mở lại, và chờ biểu tượng cá voi.
- OrbStack và Colima cũng dùng được: khởi động chúng, và đảm bảo `docker info` phản hồi.

### “Docker Compose v2 is needed”

**Nguyên nhân:** Chỉ có `docker-compose` cũ (v1) được cài, hoặc hoàn toàn không có Compose.

**Cách khắc phục:** Cài plugin Docker Compose để `docker compose version` hoạt động, rồi chạy lại trình cài đặt.

### “Couldn't pull the images”

**Nguyên nhân:** Không có internet, hoặc registry giới hạn tốc độ kéo ẩn danh. Image của Supabase đến từ `public.ecr.aws`, nơi chỉ cho phép vài lượt kéo ẩn danh cùng lúc. Trình cài đặt đã kéo hai image một lúc và thử lại năm lần.

**Cách khắc phục:** Chờ vài phút và chạy lại cài đặt. Các image đã tải xong được giữ lại.

### “Warning: less than 8 GB of memory”

**Nguyên nhân:** Máy có ít bộ nhớ hơn mức Casama cần cho vài máy tính.

**Cách khắc phục:** Quá trình cài đặt vẫn tiếp tục, nhưng máy tính có thể không khởi động được. Hãy dùng máy mạnh hơn, giảm `COMPUTER_MEMORY_MB`, hoặc chạy máy tính ở nơi khác (xem [Nhà cung cấp máy tính](/self-hosting/computers)).

### “The API did not become ready”

**Nguyên nhân:** Một thành phần trong stack không khởi động được trong vòng ba phút. Thủ phạm thường gặp: dịch vụ `migrate`, Supabase Auth, hoặc API bị lỗi do một cài đặt sai.

**Cách khắc phục:**

1. Kiểm tra dịch vụ nào đang ngừng: `casama selfhost status`.
2. Đọc log của chúng: `casama selfhost logs migrate api auth`.
3. Nếu `api` ghi log `Invalid environment: <NAME>: ...`, hãy sửa cài đặt đó trong `.env` và chạy `casama selfhost up`.
4. Nếu `migrate` ghi log `Auth/Realtime schemas did not appear`, xem mục tiếp theo.

### Migration chờ rồi thất bại với “Auth/Realtime schemas did not appear”

**Nguyên nhân:** `migrate` chờ tối đa bốn phút để Supabase Auth và Realtime tạo schema cơ sở dữ liệu trước khi áp dụng migration của Casama. Nếu Auth hoặc Realtime liên tục bị lỗi, các schema đó không bao giờ xuất hiện.

**Cách khắc phục:** Đọc `casama selfhost logs auth realtime` và sửa những gì chúng báo (mục tiếp theo nói về trường hợp phổ biến nhất). Sau đó chạy `casama selfhost up`; `migrate` chạy lại và chỉ áp dụng các migration chưa được áp dụng (theo dõi trong `public.casama_migrations`).

### Supabase Auth không khởi động

**Triệu chứng:** `auth` khởi động lại liên tục; đăng nhập thất bại với lỗi gateway.

**Nguyên nhân:** Thường là một trong các trường hợp:

- `SIGNUP_HOOK_URI` là một địa chỉ `http://` thường. Supabase Auth chỉ chấp nhận URL hook `https://` (http thường chỉ được trên localhost và `host.docker.internal`), và từ chối khởi động trong trường hợp khác, kể cả khi hook đã tắt.
- `SAML_PRIVATE_KEY` ở định dạng PKCS#8. Auth cần PKCS#1. Các trình cài đặt trước tháng 11 năm 2026 ghi PKCS#8.

**Cách khắc phục:** Chạy lại `./install.sh`: nó chuyển đổi khóa SAML và giữ nguyên phần còn lại của `.env`. Đặt `SIGNUP_HOOK_URI` thành trống (trình cài đặt sẽ điền vào) hoặc thành `https://<your domain>/hooks/auth/before-user-created`. Sau đó chạy `casama selfhost up`.

### Tôi đã chạy lại trình cài đặt với `--domain`, nhưng địa chỉ không thay đổi

**Nguyên nhân:** Khi `.env` đã tồn tại, trình cài đặt giữ nguyên nó. `--domain`, `--local` và `--http-port` chỉ áp dụng ở lần chạy đầu tiên.

**Cách khắc phục:** Tự sửa các cài đặt địa chỉ trong `.env`. Xem [Cốt lõi và URL](/self-hosting/configuration#core-and-urls).

### Caddy không lấy được chứng chỉ

**Triệu chứng:** Trình duyệt báo lỗi TLS; `casama selfhost logs caddy` hiện lỗi ACME.

**Nguyên nhân:** Tên miền chưa trỏ đến máy chủ, hoặc cổng 80 và 443 không truy cập được từ internet.

**Cách khắc phục:** Kiểm tra bản ghi DNS (`dig +short casama.example.com`) và tường lửa, rồi chạy `docker compose --env-file .env --env-file images.env restart caddy`. Khi đứng sau một proxy khác kết thúc TLS, hãy đặt `CASAMA_SITE=:80` (xem [Đứng sau một proxy khác](/self-hosting/configuration#behind-another-proxy)).

## Kiểm tra tình trạng

### Trang gốc ghi “Casama is running”, nhưng ứng dụng không đăng nhập được

**Nguyên nhân:** Dòng đó nghĩa là Caddy đang chạy nhưng ứng dụng web chưa được cài; nó chỉ trả lời trang gốc. Các đường dẫn khác cho thấy trạng thái thật.

**Cách khắc phục:** Kiểm tra API trực tiếp:

```sh
curl -i https://casama.example.com/readyz
```

`200` với `"status":"ok"` nghĩa là API và cơ sở dữ liệu đều ổn. `503` với `"degraded"` nghĩa là API không kết nối được cơ sở dữ liệu: kiểm tra `casama selfhost logs db api`. `502` với “Casama isn't ready yet” nghĩa là Caddy không kết nối được dịch vụ đó.

## Đăng nhập và email

### Email xác nhận và email đăng nhập không bao giờ đến

**Nguyên nhân:** Supabase Auth chỉ gửi email qua SMTP, và máy chủ mới chưa có. Tài khoản mới được tự động xác nhận (`EMAIL_AUTOCONFIRM=true`), nên mật khẩu vẫn dùng được, nhưng liên kết đăng nhập, mã và đặt lại mật khẩu qua email thì không.

**Cách khắc phục:** Đặt `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` và `SMTP_ADMIN_EMAIL` (xem [Email](/self-hosting/configuration#email)), rồi `casama selfhost up`. Kiểm tra sự cố gửi thư trong `casama selfhost logs auth`.

### Liên kết trong email mở ra một trang không tồn tại

**Nguyên nhân:** Các tệp compose cũ tạo liên kết của Auth dạng `<address>/verify`, nhưng Auth được phục vụ dưới `/auth/v1`. Hoặc liên kết dẫn đến địa chỉ API trong khi bạn mong đợi ứng dụng web.

**Cách khắc phục:** Cập nhật: tệp compose đi kèm giờ gửi liên kết đến `<address>/auth/v1/verify`. Để đưa mọi người đến ứng dụng web sau khi mở liên kết, hãy đặt `AUTH_SITE_URL` thành địa chỉ của nó (xem [Email](/self-hosting/configuration#email)), rồi `casama selfhost up`.

### Lời mời hiện mã thay vì gửi email

**Nguyên nhân:** Chưa đặt SMTP (`SMTP_HOST`) lẫn Resend (`RESEND_API_KEY`), nên Casama không gửi được email.

**Cách khắc phục:** Chia sẻ mã cho người đó, hoặc đặt cài đặt SMTP (hoặc `RESEND_API_KEY`) và `EMAIL_FROM`, rồi khởi động lại.

### Mọi lượt đăng ký đều bị từ chối với “limited to approved email addresses”

**Nguyên nhân:** `SIGNUP_ALLOWED_EMAILS` không bao gồm email đó hoặc tên miền của nó. Nếu hoàn toàn không ai đăng ký được, `AUTH_HOOK_SECRET` đang thiếu hoặc khác nhau giữa Auth và API; không có khóa bí mật hợp lệ, danh sách cho phép sẽ từ chối tất cả.

**Cách khắc phục:** Kiểm tra danh sách và đảm bảo đã đặt `SIGNUP_HOOK_ENABLED=true` và `AUTH_HOOK_SECRET=v1,whsec_...`, rồi `casama selfhost up`.

### Không ai có bảng điều khiển quản trị

**Nguyên nhân:** Chủ sở hữu instance là tài khoản đầu tiên, trừ khi đặt `INSTANCE_ADMIN_EMAILS`. Nếu đã đặt, chỉ những email đó là chủ sở hữu.

**Cách khắc phục:** Đặt `INSTANCE_ADMIN_EMAILS=you@example.com` và chạy `casama selfhost up`.

## Ứng dụng không kết nối được máy chủ

### “Không kết nối được” trong ứng dụng hoặc CLI

**Nguyên nhân:** Ứng dụng hoặc CLI trỏ đến sai địa chỉ, hoặc máy chủ không truy cập được từ thiết bị đó. Máy chủ `--local` chỉ phản hồi trên máy mà nó chạy; hãy cài với `--lan` để truy cập từ các thiết bị khác trong mạng (xem [Truy cập từ mạng cục bộ](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Cách khắc phục:**

1. Trong ứng dụng, chạm **Tùy chọn khác** → chip **Máy chủ** (hoặc **Dùng máy chủ khác**) và kiểm tra địa chỉ, kể cả `https://`.
2. Trong CLI, kiểm tra `casama config`, và đặt bằng `casama config --api-url <address>`.
3. Từ thiết bị, mở `<address>/healthz` trong trình duyệt. Kết quả phải là `{"status":"ok"}`.

### Ứng dụng web trên tên miền khác gặp lỗi CORS

**Nguyên nhân:** Trong production, API chỉ cho phép lệnh gọi từ trình duyệt đến từ địa chỉ công khai của nó và các origin trong `CORS_ORIGINS`.

**Cách khắc phục:** Thêm origin của ứng dụng web, ví dụ `CORS_ORIGINS=https://app.example.com`, rồi `casama selfhost up`. Ứng dụng native và CLI không cần việc này.

### Liên kết đến trang của bot trỏ về `localhost:8790`

**Nguyên nhân:** Pages được phục vụ từ origin riêng, và `CASAMA_PAGES_URL` mặc định là `http://localhost:8790`.

**Cách khắc phục:** Cho Pages tên miền riêng bằng `CASAMA_PAGES_SITE` và `CASAMA_PAGES_URL` (xem [Cốt lõi và URL](/self-hosting/configuration#core-and-urls)).

### Kết nối OAuth, MCP được lưu trữ hoặc lệnh gọi agent-to-agent trả về 502 hoặc ứng dụng web

**Nguyên nhân:** Caddy chỉ chuyển các đường dẫn trong matcher `@api` của `Caddyfile` ở thư mục cài đặt đến API; mọi thứ khác đi đến ứng dụng web. Các Caddyfile cũ thiếu một số trong `/oauth/*` (đích chuyển hướng cho kết nối ứng dụng), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` và `/telephony/*`.

**Cách khắc phục:** Cập nhật (`casama selfhost update`), hoặc tự thêm các đường dẫn còn thiếu vào matcher `@api`, ví dụ `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Sau đó khởi động lại Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Yêu cầu chưa đăng nhập nhận “rate_limited” khi đứng sau tunnel

**Nguyên nhân:** Khi đứng sau một tunnel trên cùng máy (ví dụ Cloudflare Tunnel), mọi yêu cầu đến Caddy đều từ địa chỉ của tunnel, nên mọi bên gọi chưa đăng nhập dùng chung một giới hạn tốc độ.

**Cách khắc phục:** Đặt `TRUSTED_CLIENT_IP_HEADER` thành header chứa địa chỉ thật của bên gọi (`cf-connecting-ip` với Cloudflare), rồi `casama selfhost up`.

## Máy tính

### Bot nói rằng chúng không có máy tính

**Nguyên nhân:** API hoặc worker không kết nối được supervisor, hoặc supervisor chưa được cấu hình. Bảng điều khiển quản trị hiện “Sandbox supervisor: Not configured” hoặc không khỏe.

**Cách khắc phục:** Kiểm tra `casama selfhost logs supervisor`. Supervisor từ chối khởi động khi thiếu `SUPERVISOR_TOKEN` (16 ký tự trở lên), `COMPUTER_TOKEN_SECRET` và `EGRESS_CONTROL_TOKEN`; chạy lại `./install.sh` để thêm các cài đặt tự tạo còn thiếu. Nếu nó ghi log `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, hãy thêm cài đặt của nhà cung cấp đó hoặc xóa `DEFAULT_PROVIDER`.

### Máy tính không khởi động được

**Nguyên nhân:** Các trường hợp thường gặp:

- Thiếu image máy tính. Bản cài đặt kéo image không giao diện; image desktop chỉ có khi dùng `--with-desktop`.
- Đã đặt `SANDBOX_RUNTIME=runsc` nhưng gVisor chưa được cài hoặc chưa đăng ký với Docker.
- Host hết bộ nhớ hoặc dung lượng đĩa.

**Cách khắc phục:**

1. Kiểm tra image: `docker images | grep computer-`. Lấy image desktop bằng `./install.sh --with-desktop`.
2. Kiểm tra `docker info | grep -i runsc`. Nếu thiếu, hãy đặt `SANDBOX_RUNTIME=` (trống) và chạy `casama selfhost up`, hoặc cài gVisor.
3. Kiểm tra `free -h` và `df -h`, cùng log của supervisor.

### “The computer could not be reached”

**Nguyên nhân:** API trả về `503` với `computer_unavailable` khi không kết nối được máy tính, ví dụ khi máy tính đang dừng, khởi động lại hoặc đang được đánh thức, hoặc khi supervisor ngừng hoạt động. Máy tính cá nhân có ứng dụng máy tính chưa kết nối sẽ trả về `409` với `device_offline`.

**Cách khắc phục:** Chờ một chút rồi thử lại. Nếu vẫn tiếp diễn, kiểm tra `casama selfhost logs supervisor` và `docker ps --filter name=casama-c-`.

### Máy tính không truy cập được một trang web

**Nguyên nhân:** Proxy egress chặn các địa chỉ riêng, loopback, link-local, CGNAT và dành riêng, cùng mọi thứ trong `EGRESS_BLOCKED_CIDRS`. Lưu lượng không phải HTTP (ví dụ SSH) không có đường ra ngoài.

**Cách khắc phục:** Kiểm tra `casama selfhost logs egress`, nơi ghi log từng kết nối bị từ chối. Theo thiết kế, máy tính không truy cập được dịch vụ trong LAN của bạn; `OUTBOUND_ALLOW_CIDRS` chỉ áp dụng cho API và worker.

### Bot không kết nối được Ollama hoặc dịch vụ khác trong mạng của tôi

**Nguyên nhân:** Lệnh gọi ra ngoài của máy chủ chặn các địa chỉ riêng trừ khi bạn cho phép. Trên Linux, `host.docker.internal` mặc định không phân giải được bên trong container.

**Cách khắc phục:** Đặt `OUTBOUND_ALLOW_CIDRS` thành dải mạng (ví dụ `192.168.1.0/24`), chạy `casama selfhost up`, và dùng địa chỉ LAN của host trong base URL của thông tin đăng nhập.

### Máy chủ của plugin không khởi động trên máy tính

**Triệu chứng:** Cài plugin có máy chủ cục bộ (stdio) thất bại, hoặc công cụ của nó không bao giờ xuất hiện.

**Nguyên nhân:** Máy chủ của plugin chạy bên trong máy tính của bot, do `computerd` khởi động. Máy tính vẫn dùng image từ trước bản cập nhật có `computerd` cũ hơn, không chạy được chúng. Template và snapshot lưu trữ dựng từ image cũ hơn cũng gặp vấn đề tương tự.

**Cách khắc phục:** Chạy `casama selfhost update` để image máy tính khớp với máy chủ, rồi để máy tính ngủ và thức dậy, hoặc khởi động lại nó từ ứng dụng. Với nhà cung cấp lưu trữ, hãy dựng lại template hoặc snapshot từ image mới.

### Nhiều container máy tính cũ vẫn đang chạy

**Nguyên nhân:** Supervisor tạo máy tính bên ngoài Compose, nên `casama selfhost down` không động đến chúng. Worker dừng các máy tính rảnh sau 5 phút, nhưng chỉ khi worker đang chạy.

**Cách khắc phục:** Khởi động lại stack bằng `casama selfhost up`. Để xem chúng: `docker ps --filter name=casama-c-`.

## Xem trực tiếp

### Xem trực tiếp cứ ở trạng thái “connecting”

**Nguyên nhân:** Người xem chỉ kết nối được với màn hình máy tính qua relay TURN trên cổng 3478. Cổng này thường bị tường lửa chặn, hoặc `TURN_PUBLIC_HOST` chỉ định một host mà người xem không truy cập được (ví dụ `localhost` trên máy chủ).

**Cách khắc phục:**

1. Mở cổng 3478, UDP và TCP, trên tường lửa của máy chủ và mọi security group trên đám mây.
2. Kiểm tra rằng `TURN_PUBLIC_HOST` trong `.env` phân giải về máy chủ từ thiết bị của người xem.
3. Kiểm tra dòng “Live view relay” trong bảng điều khiển quản trị, và `casama selfhost logs turn`.
4. Đảm bảo máy tính dùng image desktop.

Mạng chặn cả UDP lẫn cổng 3478 không thể dùng xem trực tiếp: relay đi kèm không phục vụ TLS trên 5349. Với nhà cung cấp lưu trữ, relay phải truy cập được từ internet.

### Khi không ở nhà, xem trực tiếp chỉ hiện ảnh chụp màn hình

**Nguyên nhân:** Máy chủ nằm trên máy tính của bạn và bạn kết nối với nó qua địa chỉ Casama Link. Relay của máy chủ nằm sau router, nên video trực tiếp khi không ở nhà phải đi qua relay tại Casama Cloud, có trong gói Plus trở lên. Không có relay đó, bạn thấy màn hình khoảng mỗi giây một lần.

**Cách khắc phục:**

1. Chạy `casama selfhost remote status`, hoặc mở **Cài đặt → Casama Link**. Nó cho biết xem trực tiếp khi không ở cạnh máy tính có được bao gồm không.
2. Nếu có bao gồm mà bạn vẫn thấy ảnh chụp màn hình, hãy khởi động lại stack một lần (`casama selfhost up`), để container `turn` bắt đầu chuyển tiếp đến relay, và kiểm tra `casama selfhost logs turn` có dòng “forwarding port 3479”.
3. Máy tính của bot đang phát trực tiếp sẽ được khởi động lại với relay vào lần đầu có người xem từ xa. Đóng xem trực tiếp rồi mở lại.

## Truy cập từ xa (Casama Link)

Bắt đầu với:

```sh
casama selfhost remote status
```

Lệnh kiểm tra đường đi mà yêu cầu từ điện thoại đi qua, từ đầu xa trở về: bản ghi về máy chủ của bạn tại Casama Cloud, `connector` trên máy tính của bạn, và địa chỉ như thế giới bên ngoài nhìn thấy. Màn hình Casama Link trong ứng dụng hiện cùng thông tin, với **Kiểm tra lại**.

### “Create your account on this server first”

**Nguyên nhân:** Truy cập từ xa đóng việc đăng ký, và cho đến khi có tài khoản, người đầu tiên đăng ký sẽ sở hữu máy chủ.

**Cách khắc phục:** Mở ứng dụng trên máy tính, đăng ký trên máy chủ của bạn, rồi bật truy cập từ xa.

### “The server isn't running”

**Nguyên nhân:** `remote on` kiểm tra tài khoản của máy chủ trong cơ sở dữ liệu trước, và stack đang ngừng.

**Cách khắc phục:** `casama selfhost up`, rồi thử lại.

### “This server already has a public address”

**Nguyên nhân:** `CASAMA_PUBLIC_URL` của máy chủ là một địa chỉ `https://` không phải máy này: một tên miền, hoặc một tunnel của riêng bạn. Địa chỉ từ Casama Link dành cho máy chủ chưa có địa chỉ.

**Cách khắc phục:** Không cần làm gì để truy cập nó. Để có thông báo trong ứng dụng từ các cửa hàng, hãy chạy `casama selfhost remote link`.

### “This Casama Cloud does not give out addresses”

**Nguyên nhân:** Casama Cloud mà máy chủ liên kết đến (`CASAMA_CLOUD_URL`, `--cloud`, hoặc `https://api.casama.ai`) không vận hành địa chỉ Casama Link.

**Cách khắc phục:** Kiểm tra địa chỉ bạn đã truyền. Casama Cloud do bạn tự chạy cần các cài đặt `CASAMA_LINK_*` được liệt kê trong [Cài đặt chỉ Casama Cloud dùng](/self-hosting/configuration#settings-only-casama-cloud-uses).

### “This server's Casama Cloud key can't hold an address”

**Nguyên nhân:** `CASAMA_CLOUD_KEY` là khóa cho máy tính và tín dụng đám mây, tạo trong màn hình Thanh toán của Casama Cloud. Nó không có phạm vi `remote_access`.

**Cách khắc phục:** Chạy `casama selfhost remote on --relink` để nhận khóa đã liên kết. Việc này thay thế khóa cũ, nên để vẫn giữ máy tính và tín dụng đám mây, hãy dùng một khóa có cả bốn phạm vi. Xem [Mỗi máy chủ một khóa](/self-hosting/casama-link-cloud#_2-configure-your-server).

### “That code ran out before it was approved”

**Nguyên nhân:** Mã liên kết có hiệu lực 15 phút.

**Cách khắc phục:** Chạy lại lệnh (hoặc chọn lại **Dùng trên điện thoại**) và phê duyệt mã mới. Chỉ chủ sở hữu hoặc quản trị viên của không gian làm việc Casama Cloud mới phê duyệt được.

### “Gói của bạn kết nối được 1 máy chủ”

**Nguyên nhân:** Không gian làm việc Casama Cloud đã liên kết số máy chủ tối đa mà gói cho phép.

**Cách khắc phục:** Gỡ một máy chủ không còn dùng trong không gian làm việc đó (**Cài đặt → Thanh toán**, rồi **Phí theo máy chủ, máy chủ Casama Link và khóa**, rồi **Máy chủ đã liên kết**), hoặc liên kết máy chủ này với không gian làm việc khác bằng `casama selfhost remote on --relink`.

### Connector chưa kết nối

**Triệu chứng:** “The address is set up, but this server's connector hasn't reached it yet”, hoặc ứng dụng báo “Mạng này đang chặn kết nối.”

**Nguyên nhân:** Container `connector` kết nối đến Cloudflare qua cổng ra 7844, TCP và UDP. VPN, mạng công ty hoặc tường lửa nghiêm ngặt thường chặn cổng này.

**Cách khắc phục:**

1. `casama selfhost logs connector` cho thấy nó đã thử những gì.
2. Tắt VPN, hoặc cho phép cổng ra 7844, và chờ một phút.
3. Nếu log cho biết nó đang chờ khóa bí mật của tunnel, hãy kiểm tra `casama selfhost logs api` tìm các dòng `casama link:`. API lấy khóa bí mật từ Casama Cloud khi khởi động và báo trạng thái mỗi giờ.

### “The connector isn't running”

**Nguyên nhân:** Container `connector` không có, thường do stack được khởi động mà không có profile `link`.

**Cách khắc phục:** Khởi động nó bằng `casama selfhost up` (lệnh này thêm profile khi truy cập từ xa đang bật), hoặc chạy lại `./install.sh`. Với Compose thông thường, hãy thêm `--profile link`.

### Connector đã kết nối, nhưng địa chỉ không phản hồi

**Nguyên nhân:** Địa chỉ mới có thể mất một phút. Sau đó, thường là do Caddy hoặc API không chạy.

**Cách khắc phục:** `casama selfhost status`, rồi `casama selfhost logs caddy api`.

### “Địa chỉ của máy chủ này đã thay đổi”

**Nguyên nhân:** Casama Cloud đã cấp cho máy chủ một địa chỉ khác với địa chỉ trong `.env`. Máy chủ không chạy tunnel cho một địa chỉ mà liên kết đăng nhập và webhook của nó không dùng.

**Cách khắc phục:** Chạy lại `casama selfhost remote on` để stack được thiết lập với địa chỉ mới.

### Điện thoại báo “Máy chủ của bạn đang ngoại tuyến” hoặc “Không kết nối được máy chủ Casama”

**Nguyên nhân:** “Máy chủ của bạn đang ngoại tuyến” nghĩa là Cloudflare đã trả lời nhưng máy tính đứng sau địa chỉ thì không: máy đang ngủ, đã tắt hoặc không có internet, hoặc stack đang ngừng. “Không kết nối được máy chủ Casama” nghĩa là không có gì trả lời cả, thường vì chính điện thoại đang ngoại tuyến.

**Cách khắc phục:** Đánh thức máy tính và kiểm tra `casama selfhost status`. Ứng dụng kiểm tra lại mỗi 10 giây và tự kết nối lại. Trên máy Mac, hãy bật **Giữ máy Mac này thức khi cắm sạc** trên màn hình Casama Link.

### Ứng dụng trên máy tính đã đăng xuất tôi sau khi bật tính năng này

**Nguyên nhân:** Ứng dụng trên chính máy tính chạy máy chủ nên tiếp tục dùng địa chỉ cục bộ. Việc này cần `CASAMA_LOCAL_URL` trong `.env`, do `casama selfhost remote on` đặt.

**Cách khắc phục:** Kiểm tra rằng `CASAMA_LOCAL_URL` đã được đặt (ví dụ `http://localhost:8080`) và máy chủ của ứng dụng là địa chỉ đó, không phải địa chỉ công khai.

### Thông báo không đến điện thoại

**Nguyên nhân:** Chỉ máy chủ đã liên kết mới gửi được đến ứng dụng từ các cửa hàng, và chỉ khi máy chủ không có khóa Firebase riêng: `FCM_SERVICE_ACCOUNT` từ một dự án Firebase khác không gửi được đến chúng. Máy chủ có khóa bị Casama Cloud từ chối sẽ ngừng gửi qua đó cho đến khi máy chủ khởi động lại.

**Cách khắc phục:** Kiểm tra màn hình Casama Link: thông báo đi qua Casama Cloud khi ở đó có tùy chọn **Thông báo riêng tư**. Để trống `FCM_SERVICE_ACCOUNT` nếu nó chứa khóa của dự án khác, chạy `casama selfhost up`, và kiểm tra `casama selfhost logs worker` tìm các dòng `push relay`.

### Casama Cloud đã tắt truy cập từ xa

**Nguyên nhân:** Máy chủ đã bị gỡ khỏi không gian làm việc, khóa của nó đã bị thu hồi, hoặc địa chỉ đã bị tạm ngưng sau một báo cáo.

**Cách khắc phục:** `casama selfhost remote status` cho biết trường hợp nào. Bị gỡ hoặc thu hồi: chạy `casama selfhost remote on --relink`. Bị tạm ngưng: viết thư đến `security@casama.ai`.

## Sao lưu và khôi phục

### “age is not installed”

**Cách khắc phục:** Cài age (`apt install age` hoặc `brew install age`) trên máy chạy việc sao lưu hoặc khôi phục.

### “This backup is encrypted; pass --identity with your age key file”

**Cách khắc phục:** Chạy `casama selfhost restore <folder> --identity backup.key` với khóa riêng khớp với một người nhận mà bản sao lưu đã được mã hóa cho. “age could not decrypt ... (wrong identity?)” nghĩa là khóa không khớp.

### `pg_restore` in ra nhiều cảnh báo khi khôi phục

**Nguyên nhân:** Supabase sở hữu một số đối tượng cơ sở dữ liệu mà `pg_restore --clean` không xóa hoặc tạo lại được.

**Cách khắc phục:** Không cần làm gì: dữ liệu đã được khôi phục. Hãy kiểm tra bằng cách đăng nhập khi stack chạy lại.

### Sau khi khôi phục trên máy mới, đăng nhập hoặc nội dung được mã hóa bị lỗi

**Nguyên nhân:** `restore` không khôi phục `.env`. Bản cài đặt mới đã tạo khóa mới, nên token, JWT secret hoặc `CONTENT_ENCRYPTION_KEY` không còn khớp với dữ liệu.

**Cách khắc phục:** Đặt tệp `env` của bản sao lưu thành `.env`, chạy `./install.sh` (nó giữ tệp đó), rồi khôi phục lại. Xem [Khôi phục](/self-hosting/operations#restore).

### Tệp trong Thư viện bị thiếu sau khi khôi phục

**Nguyên nhân:** `casama selfhost backup` không lưu trữ volume `library`, và `restore` không giải nén `library.tar.gz` từ container sao lưu theo lịch.

**Cách khắc phục:** Tự giải nén `library.tar.gz` vào volume `library`, ví dụ bằng một container dùng một lần có gắn volume đó. Xem [Sao lưu máy chủ](/self-hosting/operations#back-up-your-server).

### “No install.sh in ...”

**Nguyên nhân:** Các lệnh `casama selfhost` cần thư mục cài đặt của bạn. Chúng tìm theo thứ tự `--dir`, rồi `CASAMA_SELFHOST_DIR`, rồi thư mục hiện tại.

**Cách khắc phục:** Truyền `--dir /path/to/casama` hoặc đặt `CASAMA_SELFHOST_DIR`.

## Liên quan

- [Tự lưu trữ](/self-hosting/)
- [Cấu hình](/self-hosting/configuration)
- [Vận hành](/self-hosting/operations)
- [Nhà cung cấp máy tính](/self-hosting/computers)
- [Câu hỏi thường gặp](/faq)
