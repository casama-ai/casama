---
description: "Cách Casama được xây dựng: bản đồ repo, hành trình của một tin nhắn từ ứng dụng tới máy tính của bot và quay về, và vị trí các ranh giới bảo mật."
---

# Cách Casama được xây dựng

Trang này dành cho người muốn đọc hoặc thay đổi mã nguồn Casama. Trang vẽ bản đồ repo, theo chân một tin nhắn từ ứng dụng tới máy tính và quay về, và chỉ ra các ranh giới bảo mật. Để thiết lập máy phát triển, xem [Đóng góp cho Casama](/develop/contributing).

## Các thành phần

Một máy chủ Casama là một nhóm nhỏ dịch vụ xoay quanh một cơ sở dữ liệu Postgres:

| Dịch vụ                   | Chức năng                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | HTTP API dưới `/v1`, luồng lượt chạy trực tiếp, webhook gửi đến, A2A và máy chủ MCP được lưu trữ |
| **Worker**                | Chạy bot: mỗi lượt chạy là một workflow bền vững, vẫn tiếp tục được sau sự cố hoặc khởi động lại                      |
| **Supabase**              | Postgres, Auth, Realtime và Vault. Mọi bảng đều có row-level security                          |
| **Supervisor**            | Khởi động, dừng và giao tiếp với máy tính. Đây là dịch vụ duy nhất có Docker socket             |
| **Máy tính**             | Mỗi máy tính là một container, bên trong có `computerd`                                             |
| **Egress proxy**          | Đường ra internet của mọi máy tính. Proxy chặn các địa chỉ riêng tư                               |
| **TURN relay**            | Truyền màn hình trực tiếp của máy tính desktop                                                     |
| **Máy chủ trang**          | Phục vụ các trang bot tạo, từ origin riêng của chúng                                                   |

API và worker dùng chung một codebase TypeScript. `MODE=api` phục vụ HTTP và `MODE=worker` chạy workflow. Casama Cloud chạy trực tiếp mã nguồn TypeScript bằng Node.js. Các image tự lưu trữ chứa cùng mã đó nhưng đã được đóng gói và rút gọn.

Tệp compose của bản phát hành tự lưu trữ thêm vài dịch vụ tùy chọn: `connector` cho [truy cập từ xa](/self-hosting/remote-access), `backup`, SearXNG để tìm kiếm web, trình kết xuất PDF, Caddy cho HTTPS, cùng Prometheus và Grafana để giám sát.

## Bản đồ repo

| Thư mục                  | Nội dung                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API (`src/api`, với các route cho đồng hồ trong `src/api/routes/watch.ts`) và worker (`src/worker`), thanh toán, Casama Link (`src/link`) và máy chủ trang (`src/pages`) |
| `apps/supervisor`       | HTTP API của supervisor và proxy terminal                                                                       |
| `packages/contracts`    | Mọi route và schema (Zod), kể cả của đồng hồ (`src/watch.ts`, `src/routes/watch.ts`). Tài liệu OpenAPI và client Dart được sinh ra từ đây |
| `packages/agent`        | Runtime của agent: vòng lặp lượt chạy, dựng ngữ cảnh, trí nhớ, công cụ, cổng mô hình và tích hợp; câu chữ và snapshot cho đồng hồ (`src/watch.ts`) |
| `packages/db`           | Schema Drizzle lấy từ các migration, client cơ sở dữ liệu, `withUserSession` và các helper kiểm thử           |
| `packages/domain`       | Logic thuần, không có I/O: vai trò, phê duyệt, ngân sách, giới hạn, và những mức rủi ro đồng hồ được phép cho qua (`src/watch.ts`)     |
| `packages/formats`      | Các định dạng dành cho người xây dựng cùng bước kiểm tra của chúng: kỹ năng, Agent Plugin, bộ gói, thẻ plugin và thẻ trực tiếp, tài liệu của Kho mẫu, ảnh bot (Apache-2.0) |
| `packages/safety`       | Các quy tắc an toàn: phê duyệt, quy tắc hành động, những điều bot không bao giờ được làm trên trang web, vai trò, giờ yên tĩnh, che giấu bí mật |
| `packages/sandbox`      | Giao diện nhà cung cấp máy tính, nhà cung cấp Docker, client `computerd` và kho lưu trữ đối tượng                    |
| `packages/mcp`          | `@casama/mcp`, máy chủ MCP cho phép công cụ lập trình điều khiển bot của bạn                                               |
| `packages/plugin-check` | `casama-plugin-check`, trình kiểm tra plugin, cũng chạy được dưới dạng GitHub Action                                              |
| `packages/evals`        | Các bài đánh giá agent và tác vụ của chúng                                                                                  |
| `packages/observability`| Ghi log, OpenTelemetry và báo cáo lỗi                                                                         |
| `client`                | Ứng dụng Flutter cho iOS, Android, macOS, Windows, Linux và web                                                |
| `client/ios/CasamaWatch` | Ứng dụng Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets` bên cạnh chứa complication, tiện ích Ngăn xếp thông minh và điều khiển; `Shared` chứa những gì cả hai dùng chung (API client, model, kho khóa, câu chữ) |
| `client/wear`           | Ứng dụng Wear OS: là một dự án Gradle riêng, nên bản dựng điện thoại không bao giờ dựng nó. Gồm màn hình Compose, tile, complication, thông báo |
| `client/lib/features/watch` | Phía điện thoại của đồng hồ: cầu nối đăng nhập cho đồng hồ, và Cài đặt → Đồng hồ                           |
| `dart/casama_api`       | Client REST Dart được sinh tự động. Đừng sửa bằng tay                                                              |
| `dart/casama_sdk`       | [Dart SDK](/develop/sdk): đăng nhập, sự kiện lượt chạy có kiểu, theo dõi lượt chạy trực tiếp                                         |
| `dart/cli`              | [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | Agent bên trong mỗi máy tính, và trên máy của riêng bạn ở chế độ đồng hành desktop                                 |
| `supabase`              | Migration (nguồn chuẩn của schema) và kiểm thử pgTAP trong `supabase/tests`. Khóa đồng hồ nằm trong `20270207100001_watch_keys.sql` |
| `infra`                 | Tệp compose, image máy tính, egress proxy, TURN, connector truy cập từ xa, sao lưu, Helm, giám sát    |
| `ee`                    | Tính năng doanh nghiệp theo giấy phép riêng: xuất nhật ký kiểm tra và đăng nhập một lần SAML                            |
| `skills`                | Các kỹ năng đi kèm mọi máy chủ                                                                               |
| `gallery`               | Trang Kho mẫu: diện mạo, hình nền, kỹ năng, ứng dụng, bot mẫu, ý tưởng quy trình và plugin                       |
| `site`                  | Trang web casama.ai                                                                                              |
| `link-site`             | Trang riêng của casama.link: địa chỉ Casama Link là gì, và cách báo cáo một địa chỉ (D-317)                              |
| `docs-site`             | Bộ tài liệu này (VitePress)                                                                                             |
| `deploy`                | Mẫu triển khai một cú nhấp cho các nền tảng hosting                                                                   |
| `examples`              | Một plugin mẫu và một ứng dụng SDK mẫu                                                                               |
| `scripts`               | Script phát triển, kiểm thử và đóng gói. Cho ứng dụng đồng hồ: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Hồ sơ dự án: ghi chú kiến trúc và nhật ký quyết định                                                          |

## Một tin nhắn, từ đầu đến cuối

1. **Ứng dụng gửi tin nhắn.** Ứng dụng gọi `POST /v1/conversations/{id}/messages`. Các thao tác đọc và sửa đơn giản đi thẳng tới Supabase dưới row-level security; mọi việc cần xử lý đều đi qua API.
2. **API ghi nhận tin nhắn.** Trong phiên cơ sở dữ liệu của người dùng, API lưu tin nhắn, tạo một lượt chạy đang xếp hàng và đưa workflow `agentRun` vào hàng đợi, dùng id lượt chạy làm id workflow. API trả lời ngay kèm id lượt chạy.
3. **Worker chạy nó.** Một worker nhận workflow. Worker kiểm tra lượt chạy có được phép không (ngân sách, hạn mức, đã thiết lập mô hình chưa), gợi lại ký ức và dựng ngữ cảnh.
4. **Mô hình trả lời.** Lệnh gọi mô hình đi qua cổng mô hình, cổng này chuyển sang mô hình kế tiếp khi gặp giới hạn tốc độ, lỗi máy chủ hoặc hết thời gian chờ. Mỗi lệnh gọi mô hình và lệnh gọi công cụ là một bước bền vững riêng, nên worker gặp sự cố sẽ tiếp tục từ bước đã xong gần nhất thay vì làm lại từ đầu.
5. **Công cụ dùng tới máy tính.** Khi một công cụ cần máy tính (`shell.exec`, tệp, trình duyệt), worker nhờ supervisor khởi động hoặc đánh thức máy tính của bot, rồi gửi lệnh tới `computerd` bên trong. Mọi thứ máy tính tải từ internet đều đi qua egress proxy. Một lượt chạy có thể có nơi làm việc thứ hai: chính máy tính của người mà bot hành động thay, khi họ cho bot đó vào (ứng dụng desktop chạy `computerd` ở đó và API tạo tunnel tới nó). `packages/agent/src/places.ts` xác định các nơi làm việc của một lượt chạy, mỗi lệnh gọi công cụ máy tính chọn một nơi bằng `where` hoặc dùng nơi mặc định của lượt chạy, và máy tính của bot luôn là nơi mặc định trừ khi người dùng chọn khác.
6. **Phê duyệt tạm dừng nó.** Nếu một lệnh gọi công cụ cần người phê duyệt, lượt chạy phát `approval.requested` và chờ, một cách bền vững, bao lâu cũng được.
7. **Sự kiện truyền ngược về.** Mỗi bước thêm một sự kiện lượt chạy có đánh số trong một transaction. Một trigger cơ sở dữ liệu broadcast sự kiện đó trên Supabase Realtime, nơi ứng dụng lắng nghe, và trên `NOTIFY` của Postgres, mà API chuyển tiếp tới luồng server-sent events tại `/v1/runs/{id}/events` mà CLI và SDK dùng. Client bỏ lỡ sự kiện sẽ bắt kịp theo số thứ tự.
8. **Lượt chạy kết thúc.** Worker lưu câu trả lời, rút ra ký ức mới, ghi nhận mức sử dụng và phát `run.completed`. Yêu cầu hủy được nhận ra trong vòng nửa giây khi đang stream, hoặc ở bước kế tiếp.

Quy trình, webhook, ứng dụng chat, lệnh gọi A2A và trình kích hoạt từ thiết bị đều khởi động lượt chạy theo cùng một cách: tạo lượt chạy và đưa cùng workflow đó vào hàng đợi.

## Những điều cốt lõi về mô hình dữ liệu

Schema nằm trong `supabase/migrations`. Những bảng bạn sẽ gặp đầu tiên:

- **`organizations`** (không gian làm việc), **`memberships`** kèm vai trò (owner, admin, member), và **`profiles`**. Hầu như mọi dòng khác đều mang `org_id`.
- **`bots`**, với hướng dẫn, mô hình, mức tự chủ và máy tính mặc định.
- **`conversations`** và **`messages`**: các cuộc trò chuyện. Một cuộc trò chuyện có thể có nhiều bot.
- **`runs`** và **`run_events`**: mỗi phần việc của bot là một lượt chạy, kèm nhật ký sự kiện liền mạch của nó.
- **`computers`** và **`checkpoints`**: máy tính của bot và các trạng thái đã lưu.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** và **`model_credentials`**.
- **`creations`**: Thư viện, mỗi thứ bot tạo ra (trang, hình ảnh, tệp) là một dòng.
- **`usage_ledger`**: mọi lệnh gọi mô hình và mọi giây thời gian máy tính, kèm chi phí.
- **`watch_keys`**: mỗi đồng hồ đã đăng nhập một dòng (chỉ lưu dấu vân tay của khóa), cùng **`watch_key_requests`** cho mã đăng nhập và **`watch_prefs`** cho những gì đồng hồ của một người được phép làm.

Khóa mô hình và các bí mật có tên nằm trong Supabase Vault. Các bảng chỉ giữ tham chiếu tới chúng.

## Ranh giới bảo mật

- **Postgres đảm bảo tách biệt các không gian làm việc.** API chạy mỗi yêu cầu bên trong `withUserSession`, hàm này chuyển transaction sang vai trò `authenticated` với các claim JWT của bên gọi. Các chính sách row-level security, dựng trên helper như `is_member`, `has_role` và `can_access_bot`, quyết định người đó xem được gì. Lỗi trong một route không thể đọc dữ liệu của không gian làm việc khác.
- **Worker không phải superuser.** Worker kết nối bằng vai trò cơ sở dữ liệu riêng với chính sách rõ ràng cho từng bảng và không có cách nào vượt qua row-level security. Bảng mới cấp quyền cho worker bằng `public.allow_worker`.
- **Bí mật không bao giờ tới được mô hình.** Khóa được ghi vào Vault qua API và không bao giờ trả về. Công cụ viết `{{secret:NAME}}`, và worker chỉ thay bằng giá trị thật khi host đích nằm trong danh sách cho phép của bí mật đó. Mọi sự kiện, tin nhắn và kết quả công cụ đều đi qua bộ che giấu biết các bí mật của lượt chạy.
- **Nội dung không đáng tin cậy được đánh dấu.** Trang web, tệp và đầu ra công cụ được bọc là không đáng tin cậy trong ngữ cảnh của mô hình, và HTTP gửi ra từ công cụ sẽ từ chối địa chỉ riêng tư, loopback và metadata đám mây sau khi phân giải DNS.
- **Máy tính được khóa chặt.** Mỗi máy tính chạy dưới user 1000 với hệ thống tệp gốc chỉ đọc, bỏ hết Linux capabilities, `no-new-privileges` và giới hạn số tiến trình, trên mạng nội bộ riêng. Đường ra duy nhất là egress proxy, với thông tin xác thực riêng cho từng máy tính. Chỉ supervisor giữ Docker socket.
- **Cổng đăng ký của Casama Cloud nằm ở một chỗ.** Hook "before user created" của Supabase Auth chứa quy tắc chỉ cho tài khoản mới vào khi địa chỉ có trong `waitlist_entries` (được cho vào theo đợt, bằng mã mời hoặc bằng tay), hoặc có lời mời vào không gian làm việc còn hiệu lực và còn suất trống. Mã chiến dịch nằm trong `invite_campaigns`, công tắc bật/tắt là cài đặt `signup_gate`, và một vòng lặp worker gửi email "You're in" và gắn lượt đăng ký với mục tương ứng. Cổng chỉ tồn tại khi bật thanh toán, nên máy chủ tự lưu trữ không bao giờ gặp nó.
- **Hành động rủi ro cần có người duyệt.** Các quy tắc phê duyệt trong `packages/safety` kết hợp mức tự chủ của bot, mức rủi ro của từng công cụ và các quyền "luôn cho phép" đã cấp.
- **Máy tính riêng của một người chỉ được cho mượn, không bao giờ được giao hẳn.** Máy tính của bot luôn là một trong các máy tính đám mây của không gian làm việc (một trigger cơ sở dữ liệu giữ `bots.default_computer_id` không trỏ tới máy cá nhân). Máy tính của một người chỉ là nơi làm việc trong các lượt chạy hành động thay người đó, chỉ cho các bot trong danh sách cho phép của nó, và không bao giờ trong các lượt chạy nền (ứng dụng chat, trình theo dõi, webhook); một quy trình chỉ dùng tới nó khi người tạo quy trình đã đặt như vậy. Tunnel kiểm tra lại danh sách cho phép ở mọi lệnh gọi.
- **Trang của bot có origin riêng.** Các trang bot xuất bản được phục vụ từ một địa chỉ riêng với content security policy nghiêm ngặt, nên trang không thể chạm tới phiên của ứng dụng.
- **Nội dung có thể được mã hóa khi lưu trữ** theo từng không gian làm việc, với khóa được bọc cục bộ hoặc bằng AWS KMS.

## Mã được sinh tự động

`packages/contracts` là nguồn duy nhất của API. `pnpm gen` ghi `packages/contracts/openapi.json` (được phục vụ dưới dạng [tài liệu tham chiếu API](/api/)) và sinh lại `dart/casama_api` cùng các tệp được sinh của SDK. `pnpm --filter @casama/db pull` sinh lại schema Drizzle từ cơ sở dữ liệu. CI thất bại nếu có tệp được sinh nào đã lỗi thời.

## Vì sao mọi thứ lại như vậy

`docs/DECISIONS.md` trong repo ghi lại mọi quyết định thiết kế kèm lý do, đánh số từ `D-001` trở đi. `docs/ARCHITECTURE.md` là bản đồ chi tiết theo đúng hiện trạng, kèm các tệp đứng sau từng tính năng. Hãy tìm trong cả hai trước khi thay đổi điều gì trông có vẻ cố ý.
