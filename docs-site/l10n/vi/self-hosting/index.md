# Tự lưu trữ

Casama chạy trên Casama Cloud, hoặc trên máy tính hay máy chủ của riêng bạn. Khi tự lưu trữ, một máy tính có Docker chạy toàn bộ stack: Supabase (Postgres, Auth, REST và Realtime), API và worker của Casama, supervisor sandbox và egress proxy cho máy tính của bot, TURN relay cho chế độ xem trực tiếp, và Caddy cho HTTPS. Bạn tự mang khóa mô hình của mình, hoặc dùng mô hình do bạn tự chạy.

## Personal và Business

| | Personal | Business |
| --- | --- | --- |
| **Dành cho** | Một người, dùng cho nhu cầu cá nhân. Không dùng cho công việc hay kinh doanh | Công việc và công ty |
| **Giá** | Miễn phí | $29 mỗi người dùng hoạt động mỗi tháng, hoặc $24 mỗi tháng khi thanh toán theo năm. [Liên hệ với chúng tôi](mailto:partners@casama.ai) |
| **Cách có được** | Đăng nhập bằng tài khoản Casama | Khóa Business. Bạn có thể yêu cầu khóa dùng thử 30 ngày tại [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Số người** | Một thành viên | Số người dùng hoạt động tối đa bằng số suất trong giấy phép |
| **Bot** | Nhiều như máy tính của bạn chạy được | Nhiều như máy tính của bạn chạy được |
| **Mô hình** | Khóa nhà cung cấp của riêng bạn và endpoint tương thích OpenAI, kể cả endpoint cục bộ, miễn phí. Hoặc [mô hình Casama Cloud](/self-hosting/casama-link-cloud) với bất kỳ gói Cloud nào | Khóa nhà cung cấp của riêng bạn và endpoint tương thích OpenAI, miễn phí. Hoặc [mô hình Casama Cloud](/self-hosting/casama-link-cloud) với bất kỳ gói Cloud nào |
| **Chia sẻ không gian làm việc, SSO, xuất kiểm toán** | Không | Business. SSO và chuyển tiếp kiểm toán đi kèm giấy phép theo năm |

Giấy phép Personal bao gồm một địa chỉ [Casama Link](/self-hosting/remote-access) cho điện thoại của bạn. Giấy phép tự gia hạn trực tuyến. Khi giấy phép hết hạn, dữ liệu vẫn là của bạn để đọc và xuất. Xem [Giấy phép](/self-hosting/licenses).

## Phần nào mở, phần nào đóng

Các ứng dụng của Casama, `computerd`, SDK, CLI và máy chủ MCP đều là mã nguồn mở (AGPL-3.0 và Apache-2.0), và mọi thứ quyết định bot được làm gì cũng vậy: các quy tắc an toàn, máy tính của bot và lớp bảo vệ mạng của nó. Casama Cloud chạy trên Casama Engine, vốn không phải mã nguồn mở.

Để tự chạy engine, bạn cài nó dưới dạng các container image đã ký, theo giấy phép. Các image không cần đăng nhập registry. Các phần mở, gồm image máy tính và egress proxy, được build từ mã nguồn công khai. Xem [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Hai cách cài đặt

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Trên máy tính của bạn](/self-hosting/desktop):** một cú nhấp trong ứng dụng Mac tải từ casama.ai, hoặc trong ứng dụng máy tính để bàn Windows hay Linux.
- **[Trên máy chủ](/self-hosting/server):** bản phát hành tự lưu trữ từ GitHub, cài bằng `install.sh` hoặc `casama selfhost install`.

Sau đó xem [Cập nhật và khôi phục phiên bản](/self-hosting/updates), [Những gì gửi về Casama](/self-hosting/what-goes-home), [Cấu hình](/self-hosting/configuration) và [Vận hành](/self-hosting/operations).

## Bạn nhận được

Quá trình cài đặt khởi động các dịch vụ này bằng Docker Compose (dự án `casama-selfhost`, nên không bao giờ xung đột với stack Casama khác trên cùng máy tính):

| Dịch vụ         | Tác dụng                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Địa chỉ công khai duy nhất. Tự động lấy chứng chỉ TLS và chuyển yêu cầu đến API, Supabase hoặc ứng dụng web. |
| `api`           | API của Casama (cổng 8787 bên trong stack), cùng các trang ở cổng 8790.                                         |
| `worker`        | Chạy các bot: chat, quy trình, trí nhớ, kết nối và tác vụ theo lịch.                                          |
| `db`            | Supabase Postgres 17. Lưu toàn bộ dữ liệu, gồm cả bí mật được mã hóa trong Supabase Vault.                         |
| `auth`          | Supabase Auth (tài khoản, đăng nhập, đăng nhập hai bước, SAML SSO).                                               |
| `rest`          | PostgREST, ứng dụng dùng để đọc dữ liệu.                                                                       |
| `realtime`      | Supabase Realtime, truyền cập nhật chat và lượt chạy đến các ứng dụng.                                           |
| `kong`          | Cổng Supabase phía trước Auth, REST và Realtime.                                                    |
| `migrate`       | Chạy một lần mỗi lần khởi động. Chờ Auth và Realtime, rồi áp dụng các bản di chuyển cơ sở dữ liệu của Casama.             |
| `supervisor`    | Tạo, cho ngủ và đánh thức máy tính của bot. Là dịch vụ duy nhất có quyền truy cập Docker socket.                   |
| `egress`        | Đường duy nhất từ máy tính ra internet. Chặn các địa chỉ riêng tư, loopback và siêu dữ liệu đám mây.        |
| `turn`          | Một coturn relay cho chế độ xem trực tiếp máy tính để bàn.                                                           |

Các profile Compose tùy chọn bổ sung thêm:

| Profile      | Dịch vụ                                   | Bật bằng                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter và Grafana      | Tùy chọn `--monitoring` của trình cài đặt                |
| `search`     | SearXNG, tìm kiếm web miễn phí cho bot          | Tùy chọn `--search` của trình cài đặt                            |
| `backup`     | Sao lưu ngoài máy chủ hằng ngày                     | Tùy chọn `--backups` của trình cài đặt                           |
| `link`       | `connector`: đường hầm của Casama Link, một địa chỉ công khai không cần tên miền | `casama selfhost remote on`, xem [Dùng máy chủ trên điện thoại](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, cho **Xuất PDF** trên các trang     | Xem [PDF của trang](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, lưu trữ đối tượng tương thích S3    | Xem [Lưu trữ đối tượng](/self-hosting/configuration#object-storage) |

Một yêu cầu đi qua như thế nào:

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

Máy tính của bot là các container Docker có tên `casama-c-<id>`. Chúng chạy bằng người dùng không phải root, với hệ thống tệp gốc chỉ đọc, không có capability Linux, có giới hạn về CPU, bộ nhớ và tiến trình, trong một mạng riêng mà lối ra duy nhất là egress proxy. Xem [Nhà cung cấp máy tính](/self-hosting/computers) để biết chi tiết và cách chạy máy tính trên E2B, Daytona, Kubernetes và các nền tảng khác.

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
- [Bot AI tự lưu trữ với Docker, từng bước](https://casama.ai/learn/how-to-self-host-an-ai-agent) (trên casama.ai)
