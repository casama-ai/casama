# Tự lưu trữ

::: info Có từ bản phát hành tiếp theo
Tính năng tự lưu trữ sẽ trở lại trong bản phát hành tiếp theo. Cho đến khi phát hành, các bản tải về, lệnh và nút trong ứng dụng ở các trang này vẫn chưa dùng được.
:::

Casama chạy trên Casama Cloud, hoặc trên máy tính hay máy chủ của riêng bạn. Khi tự lưu trữ, một máy có Docker chạy toàn bộ stack: Supabase (Postgres, Auth, REST và Realtime), API và worker của Casama, supervisor sandbox và proxy egress cho máy tính của bot, relay TURN cho xem trực tiếp, và Caddy cho HTTPS. Bạn tự mang khóa mô hình hoặc một mô hình bạn tự chạy.

## Cá nhân và doanh nghiệp

| | Cá nhân | Doanh nghiệp |
| --- | --- | --- |
| **Dành cho** | Một người, dùng cho mục đích cá nhân. Không dành cho công việc hay doanh nghiệp | Công việc và công ty |
| **Giá** | Miễn phí | $29 cho mỗi người dùng hoạt động mỗi tháng, hoặc $24 mỗi tháng khi thanh toán theo năm. [Liên hệ với chúng tôi](mailto:partners@casama.ai) |
| **Cách nhận** | Đăng nhập bằng tài khoản Casama | Một khóa doanh nghiệp. Khóa dùng thử 30 ngày có tại [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Số người** | Một thành viên | Số người dùng hoạt động tối đa bằng số suất trên giấy phép |
| **Bot** | Bao nhiêu tùy máy của bạn chạy được | Bao nhiêu tùy máy của bạn chạy được |
| **Mô hình** | Khóa nhà cung cấp của riêng bạn và endpoint tương thích OpenAI, kể cả endpoint cục bộ, miễn phí. Hoặc [mô hình Casama Cloud](/self-hosting/casama-link-cloud) với bất kỳ gói Cloud nào | Khóa nhà cung cấp của riêng bạn và endpoint tương thích OpenAI, miễn phí. Hoặc [mô hình Casama Cloud](/self-hosting/casama-link-cloud) với bất kỳ gói Cloud nào |
| **Chia sẻ không gian làm việc, SSO, xuất nhật ký kiểm tra** | Không | Doanh nghiệp. SSO và chuyển tiếp nhật ký kiểm tra đi kèm giấy phép năm |

Giấy phép cá nhân bao gồm một địa chỉ [Casama Link](/self-hosting/remote-access) cho điện thoại của bạn. Giấy phép tự gia hạn trực tuyến. Khi giấy phép hết hạn, dữ liệu vẫn là của bạn để đọc và xuất. Xem [Giấy phép](/self-hosting/licenses).

## Phần nào mã nguồn mở và phần nào không

Các ứng dụng, `computerd`, SDK, CLI và máy chủ MCP của Casama là mã nguồn mở (AGPL-3.0 và Apache-2.0), cũng như mọi thứ quyết định bot được làm gì: các quy tắc an toàn, máy tính của bot và lớp bảo vệ mạng của nó. Casama Cloud chạy trên Casama Engine, vốn không phải mã nguồn mở.

Để tự chạy engine, bạn cài nó dưới dạng các container image đã ký theo giấy phép. Các image không cần đăng nhập registry. Các phần mã nguồn mở, bao gồm image máy tính và proxy egress, được dựng từ mã nguồn công khai. Xem [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Hai cách cài đặt

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Trên máy tính của bạn](/self-hosting/desktop):** một lần bấm trong ứng dụng Mac tải từ casama.ai, hoặc trong ứng dụng Windows hay Linux.
- **[Trên máy chủ](/self-hosting/server):** bản phát hành tự lưu trữ từ GitHub, cài bằng `install.sh` hoặc `casama selfhost install`.

Sau đó xem [Cập nhật và khôi phục phiên bản](/self-hosting/updates), [Những gì gửi về Casama](/self-hosting/what-goes-home), [Cấu hình](/self-hosting/configuration) và [Vận hành](/self-hosting/operations).

## Bạn nhận được gì

Bản cài đặt khởi động các dịch vụ sau bằng Docker Compose (project `casama-selfhost`, nên không bao giờ xung đột với stack Casama khác trên cùng máy):

| Dịch vụ         | Tác dụng                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Địa chỉ công khai duy nhất. Tự động lấy chứng chỉ TLS và định tuyến yêu cầu đến API, Supabase hoặc ứng dụng web. |
| `api`           | API của Casama (cổng 8787 bên trong stack), cùng Pages trên cổng 8790.                                         |
| `worker`        | Chạy bot: cuộc trò chuyện, quy trình, trí nhớ, kết nối và tác vụ theo lịch.                                          |
| `db`            | Supabase Postgres 17. Giữ mọi dữ liệu, kể cả các bí mật đã mã hóa trong Supabase Vault.                         |
| `auth`          | Supabase Auth (tài khoản, đăng nhập, đăng nhập hai bước, SAML SSO).                                               |
| `rest`          | PostgREST, được các ứng dụng dùng để đọc dữ liệu.                                                                       |
| `realtime`      | Supabase Realtime, truyền cập nhật cuộc trò chuyện và lượt chạy đến các ứng dụng.                                           |
| `kong`          | Gateway của Supabase đứng trước Auth, REST và Realtime.                                                    |
| `migrate`       | Chạy một lần mỗi khi khởi động. Chờ Auth và Realtime, rồi áp dụng các migration cơ sở dữ liệu của Casama.             |
| `supervisor`    | Tạo, cho ngủ và đánh thức máy tính của bot. Dịch vụ duy nhất có quyền truy cập Docker socket.                   |
| `egress`        | Đường duy nhất từ máy tính ra internet. Chặn các địa chỉ riêng, loopback và metadata đám mây.        |
| `turn`          | Relay coturn cho xem trực tiếp máy tính desktop.                                                           |

Các profile Compose tùy chọn bổ sung thêm:

| Profile      | Dịch vụ                                   | Bật bằng                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter và Grafana      | Tùy chọn `--monitoring` của trình cài đặt                |
| `search`     | SearXNG, tìm kiếm web miễn phí cho bot          | Tùy chọn `--search` của trình cài đặt                            |
| `backup`     | Sao lưu ngoài máy chủ hằng ngày                     | Tùy chọn `--backups` của trình cài đặt                           |
| `link`       | `connector`: tunnel của Casama Link, một địa chỉ công khai không cần tên miền | `casama selfhost remote on`, xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, cho **Xuất PDF** trên các trang     | Xem [PDF của trang](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, kho lưu trữ đối tượng tương thích S3    | Xem [Lưu trữ đối tượng](/self-hosting/configuration#object-storage) |

Luồng đi của một yêu cầu:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Máy tính của bot là các container Docker tên `casama-c-<id>`. Chúng chạy dưới người dùng không phải root, với hệ thống tệp gốc chỉ đọc, không có Linux capabilities, có giới hạn CPU, bộ nhớ và tiến trình, và một mạng riêng mà lối ra duy nhất là proxy egress. Xem [Nhà cung cấp máy tính](/self-hosting/computers) để biết chi tiết và cách chạy máy tính trên E2B, Daytona, Kubernetes và các nền tảng khác.

## Liên quan

- [Cài đặt trên máy tính của bạn](/self-hosting/desktop)
- [Cài đặt trên máy chủ](/self-hosting/server)
- [Giấy phép](/self-hosting/licenses)
- [Cập nhật và khôi phục phiên bản](/self-hosting/updates)
- [Những gì gửi về Casama](/self-hosting/what-goes-home)
- [Cấu hình](/self-hosting/configuration)
- [Vận hành](/self-hosting/operations)
- [Nhà cung cấp máy tính](/self-hosting/computers)
- [Dùng máy chủ trên điện thoại](/self-hosting/remote-access)
- [Mô hình, máy tính và tín dụng của Casama Cloud](/self-hosting/casama-link-cloud)
- [Chuyển sang Casama Cloud](/self-hosting/move-to-cloud)
- [Khắc phục sự cố](/self-hosting/troubleshooting)
- [Bắt đầu nhanh](/quick-start)
- [CLI](/develop/cli)
- [Tự lưu trữ AI agent bằng Docker, từng bước một](https://casama.ai/learn/how-to-self-host-an-ai-agent) (trên casama.ai)
