# HTTP API

Mọi việc ứng dụng Casama làm đều đi qua một HTTP API duy nhất, và bạn cũng có thể gọi nó: từ shell script, dịch vụ backend hay ứng dụng của riêng bạn. Trang này trình bày những điểm chung của mọi yêu cầu (xác thực, lỗi, giới hạn tốc độ, idempotency) và cách theo dõi công việc của bot theo thời gian thực. Với mọi endpoint và schema, xem [tài liệu tham chiếu API](/api/).

Các route được định nghĩa một lần, dưới dạng schema Zod trong `packages/contracts`, và tài liệu OpenAPI được sinh ra từ đó. Nhờ vậy, tài liệu tham chiếu, client Dart và máy chủ không thể lệch nhau.

## URL cơ sở và phiên bản

Dùng địa chỉ API của máy chủ, ví dụ `https://casama.example.com`. Mọi route đều nằm dưới `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Đường dẫn | Là gì |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | Tài liệu OpenAPI 3.1 của máy chủ này |
| `/docs` | Tài liệu tham chiếu tương tác được dựng từ tài liệu đó |
| `/healthz` | `{"status":"ok"}` khi tiến trình đang chạy |
| `/readyz` | 200 khi cơ sở dữ liệu và các phụ thuộc khác phản hồi, 503 khi không |

Tiền tố `/v1` chỉ đổi khi có thay đổi phá vỡ tương thích. Trong `/v1`, trường, endpoint và loại sự kiện mới có thể xuất hiện bất cứ lúc nào, nên hãy bỏ qua những trường bạn không biết. Phiên bản của máy chủ nằm trong `api_version` từ `GET /v1/config` và trong `info.version` của `/openapi.json`.

## Cấu hình công khai

`GET /v1/config` không cần đăng nhập. Nó cho client biết mọi thứ cần thiết ngoài địa chỉ API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Trường | Ý nghĩa |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Đăng nhập ở đâu và bằng cách nào (xem bên dưới) |
| `billing_enabled` | Máy chủ này có áp dụng gói và màn hình trả phí hay không |
| `default_models` | Id mô hình mặc định cho từng nhà cung cấp mô hình |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` hoặc `max` |
| `signup_proofs` | Bằng chứng mà tài khoản mới phải kèm theo, nếu có: `app_check`, `pow` |
| `chatgpt_sign_in` | Mọi người có thể kết nối gói ChatGPT ở đây hay không |
| `wallpapers_enabled` | Có tìm ảnh hình nền được hay không |
| `trace_url_template` | Nơi mở trace của một lượt chạy, có chứa `{trace_id}`, hoặc `null` |
| `server_voice` | Các tính năng giọng nói mà khóa riêng của máy chủ đáp ứng: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Các Google client id mà Auth chấp nhận, dùng cho bảng đăng nhập của chính Google trong ứng dụng |
| `sign_in_codes` | Máy chủ này có tạo mã quét để đăng nhập hay không (xem bên dưới) |
| `signups_open` | `false` khi không thể tạo tài khoản mới ở đây, nên client chỉ nên cho phép đăng nhập |
| `signups_by_invitation` | Tài khoản mới có chỉ dành cho địa chỉ email được ai đó trên máy chủ này mời hay không. Cũng là `true` khi cổng đăng ký của Casama Cloud đang bật |
| `signup_gate` | Chỉ có khi cổng của Casama Cloud đang bật: `{ "mode": "invite_only", "waitlist_url": "…" }`. Không có trong các trường hợp khác |

Các trường sau `default_reasoning_effort` là tùy chọn và có thể không có trên một số máy chủ.

## Xác thực

API chấp nhận **access token của Supabase** (một JWT) làm bearer token:

```http
Authorization: Bearer eyJhbGciOi...
```

Bạn nhận token bằng cách đăng nhập vào máy chủ Supabase Auth được nêu trong `/v1/config`. Casama không chạy endpoint đăng nhập riêng; Casama xác minh chữ ký của token và yêu cầu `aud=authenticated` và `role=authenticated`.

### Đăng nhập bằng email và mật khẩu

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

Phản hồi chứa `access_token`, `refresh_token` và `expires_in` (giây). Gửi access token cho Casama. Trước khi token hết hạn, hãy đổi refresh token lấy một cặp mới:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Đây là các endpoint Supabase Auth tiêu chuẩn, nên mọi thư viện client của Supabase đều dùng được. [Dart SDK](/develop/sdk) và [CLI](/develop/cli) tự lo việc đăng nhập và làm mới token cho bạn, kể cả mã magic link và đăng nhập hai bước.

::: tip Đăng nhập hai bước
Không gian làm việc có thể yêu cầu chủ sở hữu và quản trị viên đăng nhập hai bước. Token từ lần đăng nhập chỉ bằng mật khẩu vẫn dùng được cho mọi việc khác, nhưng các thao tác quản trị trong không gian làm việc đó sẽ trả về 403 với mã `mfa_required` cho đến khi bạn xác minh yếu tố thứ hai (phiên `aal2`).
:::

### Còn khóa API của không gian làm việc thì sao?

Khóa API của không gian làm việc (`ksk_...`, do quản trị viên tạo trong cài đặt không gian làm việc) không dùng được trên `/v1`. Chúng dành cho [endpoint MCP được lưu trữ](/guide/mcp) và các lệnh gọi [agent-to-agent](/develop/a2a). Với script gọi REST API, hãy đăng nhập như một người (dùng tài khoản riêng cho việc này là tốt) và làm mới token như trên.

### Endpoint không cần token

Một số endpoint không cần bearer token:

- `GET /v1/config`, `GET /v1/app-config` ([cài đặt ứng dụng từ xa](/self-hosting/operations#remote-app-settings) của chủ sở hữu) và `GET /v1/signup/challenge`
- `GET /v1/join/preview` và `GET /v1/referral/preview`, cho biết lời mời mở ra những gì trước khi bạn tham gia
- các [route danh sách chờ](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, đổi mã đăng nhập đã quét lấy token đăng nhập dùng một lần
- `/healthz` và `/readyz`
- các [webhook](/develop/webhooks) gửi đến dưới `/hooks/`, vốn kiểm tra chữ ký thay cho token

Hai endpoint WebSocket dùng token riêng thay vì bearer token: màn hình trực tiếp của máy tính (`GET /v1/computers/{id}/stream`, với token từ `POST /v1/computers/{id}/stream-session`) và kết nối máy tính của ứng dụng desktop (`GET /v1/local-computer/connect`).

### Đăng nhập thiết bị khác bằng mã

Khi `sign_in_codes` là `true` trong `/v1/config`, client đã đăng nhập có thể tạo mã dùng một lần bằng `POST /v1/auth/pairing-codes` và hiển thị dưới dạng mã QR. Thiết bị kia gửi mã đã quét tới `POST /v1/auth/pairing-codes/redeem` và nhận lại token đăng nhập dùng một lần. Ứng dụng dùng cách này để đăng nhập điện thoại vào máy chủ được truy cập qua [Casama Link](/guide/casama-link).

## Danh sách chờ (Casama Cloud)

Casama Cloud có thể chỉ nhận tài khoản mới theo lời mời. Các route dưới đây chỉ có ở đó. Máy chủ không có danh sách chờ, chẳng hạn máy chủ tự lưu trữ, sẽ trả về 404 `waitlist_off` cho mọi route này. Khi cổng đang bật, `GET /v1/config` có `signup_gate` và `signups_by_invitation: true`.

Khi chưa đăng nhập. Hai route đầu cần giải xong câu đố đăng ký (xem `GET /v1/signup/challenge`):

| Route | Chức năng | Lỗi |
| --- | --- | --- |
| `POST /v1/waitlist` | Thêm một địa chỉ email vào danh sách chờ. Không gửi email. Trả lời giống nhau cho mọi địa chỉ | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Nhận mã mời cho một địa chỉ email, sau đó địa chỉ này có thể đăng ký bằng bất kỳ cách đăng nhập nào. Nhận `email`, hoặc thay vào đó là ID token của Apple hay Google (bên dưới) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 khi không lấy được khóa của Apple hoặc Google |
| `GET /v1/invites/preview?code=` | Cho biết mã mời là gì và còn lượt mời hay không | 404, 429 |
| `POST /v1/waitlist/leave` | Gỡ một địa chỉ khỏi danh sách chờ, bằng token trong email "You're in" của địa chỉ đó | 400, 404, 429 |

Mã có thể là mã 6 ký tự của thành viên, mã chiến dịch, mã dùng một lần trong email "You're in" (`XXXX-XXXX`, dùng được cho thêm một địa chỉ), hoặc một liên kết mời. `kind` trong câu trả lời là `personal`, `campaign` hoặc `one_time`.

**Bằng ID token.** Với Đăng nhập bằng Apple và bảng đăng nhập của chính Google, hãy gửi ID token thay vì `email`, và địa chỉ bên trong token sẽ được cho vào. Đó là cách một địa chỉ "Ẩn địa chỉ email" của Apple nhận được lời mời. Sau đó đăng nhập bằng chính token ấy.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

Máy chủ kiểm tra chữ ký của token với khóa công bố của Apple hoặc Google, cùng bên phát hành, thời hạn và audience của token (một trong các client id mà Auth chấp nhận: `APPLE_SIGNIN_APP_ID` và `APPLE_SIGNIN_SERVICES_ID` cho Apple, `GOOGLE_AUTH_CLIENT_ID` cho Google). Khi token có claim `nonce`, hãy gửi nonce gốc dưới dạng `token_nonce`: claim phải là SHA-256 dạng hex của nonce đó, đúng như Auth kiểm tra. Địa chỉ Google phải đã được xác minh.

**Khi đăng ký.** Lượt đăng ký có thể mang mã trong user metadata, và hook đăng ký sẽ nhận mã cho địa chỉ đăng ký ngay lập tức, theo cùng cách. Với supabase-js hoặc supabase_flutter, đó là `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Mã đã hết lượt sẽ đưa địa chỉ vào danh sách chờ và lượt đăng ký bị từ chối với câu thông báo thường lệ. Đăng ký bằng email vẫn cần `signup_proof`, và bằng chứng được kiểm tra trước khi dùng mã.

Chỉ dành cho chủ sở hữu máy chủ:

| Route | Chức năng | Lỗi |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Số liệu, cổng, ngày gần nhất của đợt hằng ngày (`stats.last_batch`) và một trang danh sách mục | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Cho vào những mục được chọn, hoặc N mục kế tiếp. Họ được cho vào khi email "You're in" được gửi đi, không bao giờ vượt quá số lượng của ngày | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Cho các địa chỉ vào bằng tay | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Xóa một mục. Địa chỉ đã bị xóa không thể đăng ký nữa | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Đọc cổng đăng ký | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Bật hoặc tắt cổng, đặt thời điểm mở và các con số. Trường nào bỏ trống thì giữ nguyên giá trị. Có hiệu lực trong vòng 15 giây | 400, 401, 403, 404 |

**Đợt hằng ngày.** Khi `daily_admit` lớn hơn 0, mỗi ngày một lần từ `batch_hour_utc` (UTC, mặc định 15), worker chọn tối đa `daily_admit` người từ danh sách chờ, không bao giờ nhiều hơn số email "You're in" còn chỗ trong ngày (`daily_emails_max`). Worker bỏ qua ngày đó và gửi thông báo cho chủ sở hữu máy chủ khi ngày hôm trước bận rộn: lúc cao điểm, máy tính dùng 7/9 bộ nhớ dành cho chúng (`COMPUTER_HOST_MEMORY_GB`), hoặc chi phí mô hình trên khóa của Casama vượt 60% `OPENROUTER_DAILY_CAP_USD` (mặc định 50). Chủ sở hữu vẫn có thể cho người vào bằng tay. | `GET /v1/admin/invite-campaigns` | Liệt kê mã mời của chiến dịch | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Tạo mã chiến dịch với tổng số lượt | 400 `bad_code`, 401, 403, 404, 409 khi mã đã tồn tại | | `PATCH /v1/admin/invite-campaigns/{code}` | Đổi tổng số lượt, ngày hoặc tên của mã, hoặc tắt mã | 400, 401, 403, 404 |

## Lỗi

Lỗi dùng problem details theo [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), với content type `application/problem+json` và một `code` ổn định để bạn đối chiếu:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Trường | Ý nghĩa |
| --- | --- |
| `code` | Ổn định, máy đọc được. Hãy đối chiếu theo trường này, không theo `title` hay `detail`. |
| `status` | Mã trạng thái HTTP, lặp lại |
| `title` | Tên chuẩn của mã trạng thái |
| `detail` | Một câu dành cho người đọc. Có thể thay đổi. |
| `instance` | Đường dẫn của yêu cầu |
| `errors` | Với `validation_failed`: mỗi trường sai một mục, kèm `path` dạng dấu chấm |

Các mã thường gặp:

| Trạng thái | Mã | Khi nào |
| --- | --- | --- |
| 400 | `validation_failed` | Nội dung, query hoặc đường dẫn không khớp schema |
| 401 | `unauthorized` | Không có bearer token trên route cần token |
| 401 | `invalid_token` | Token sai định dạng, đã hết hạn hoặc không phải token người dùng |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Đã chạm giới hạn của gói (chỉ khi bật thanh toán) |
| 402 | `out_of_credits` | Không gian làm việc đã hết tín dụng nên máy tính sẽ không khởi động (chỉ khi bật thanh toán) |
| 403 | `forbidden` | Bạn đã đăng nhập nhưng không được phép làm việc này |
| 403 | `mfa_required` | Không gian làm việc yêu cầu đăng nhập hai bước cho thao tác này |
| 403 | `email_unverified` | Hãy xác nhận địa chỉ email trước khi khởi động máy tính |
| 403 | `workspace_suspended` | Chủ sở hữu máy chủ đã đình chỉ không gian làm việc này |
| 403 | `computer_forbidden` | Tệp trên máy tính cá nhân chỉ dành cho chủ sở hữu và những bot họ cho phép |
| 404 | `not_found` | Không có route này |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Đối tượng không tồn tại hoặc bạn không xem được |
| 409 | `run_finished` | Bạn đã cố hủy một lượt chạy đã kết thúc |
| 409 | `device_offline` | Ứng dụng desktop của máy tính cá nhân chưa kết nối |
| 409 | `chat_private` | Cuộc trò chuyện chứa dữ liệu cá nhân từ thiết bị không thể chia sẻ công khai |
| 422 | `idempotency_key_reused` | `Idempotency-Key` đã được dùng cho một yêu cầu khác |
| 429 | `rate_limited` | Quá nhiều yêu cầu; xem `Retry-After` |
| 429 | `too_many_links` | Không gian làm việc đã tạo đủ số liên kết Thư viện công khai trong ngày |
| 500 | `internal_error` | Lỗi máy chủ. Hãy thử lại sau; máy chủ đã ghi log lỗi này. |
| 503 | `computer_unavailable` | Không kết nối được máy tính của bot (đang dừng, đang thức dậy hoặc đang khởi động lại). Hãy thử lại sau ít phút. |
| 503 | `capacity_full` | Máy chủ hiện không còn chỗ để khởi động thêm máy tính. Hãy thử lại sau vài phút. |

Mọi phản hồi đều có header `x-request-id`. Gửi `x-request-id` của riêng bạn để gắn yêu cầu với log của bạn, và kèm nó khi báo lỗi.

## Giới hạn tốc độ

Yêu cầu tới `/v1/*` và `/hooks/*` bị giới hạn theo phút, theo từng người dùng đã đăng nhập (hoặc theo địa chỉ IP của client khi không có token). Mặc định là 120 yêu cầu mỗi phút; người tự lưu trữ thay đổi bằng `RATE_LIMIT_PER_MINUTE`.

Khi vượt giới hạn, API trả về 429 với mã `rate_limited` và header `Retry-After` tính bằng giây. Hãy chờ đúng khoảng đó rồi thử lại.

Cửa sổ là một phút cố định được giữ trong bộ nhớ của tiến trình API, nên máy chủ chạy nhiều tiến trình API sẽ đếm riêng từng tiến trình. Các đường dẫn [Casama Link](/guide/casama-link) dưới `/link/`, mà máy chủ tự lưu trữ gọi tới, có giới hạn gấp mười lần.

## Khóa idempotency

Lỗi mạng là chuyện bình thường. Để thử lại `POST`, `PUT`, `PATCH` hoặc `DELETE` mà không thực hiện hai lần, hãy gửi header `Idempotency-Key` với giá trị bạn tạo một lần cho mỗi thao tác (UUID là lựa chọn tốt):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Phản hồi đầu tiên không phải lỗi máy chủ (mã trạng thái dưới 500) được lưu lại, và lần thử lại với cùng khóa sẽ nhận lại đúng mã trạng thái và nội dung đó, kèm header `idempotent-replayed: true`.
- Khóa thuộc về người dùng đã đăng nhập và được giữ trong 24 giờ.
- Dùng lại khóa cho phương thức hoặc đường dẫn khác sẽ trả về 422 `idempotency_key_reused`.
- Khóa dài tối đa 255 ký tự; khóa dài hơn sẽ trả về 400 `validation_failed`. Yêu cầu không có token và yêu cầu `GET` bỏ qua header này.

## Danh sách và phân trang

Hầu hết endpoint danh sách trả về mọi thứ bạn xem được trong một phản hồi, bọc trong một object:

```json
{ "items": [ { "id": "..." } ] }
```

Một số danh sách có phân trang, mỗi loại theo cách phù hợp với nó:

| Danh sách | Cách phân trang |
| --- | --- |
| Sự kiện của lượt chạy (`GET /v1/runs/{id}/events`) | Theo số thứ tự: `after_seq` và `limit` (xem [bên dưới](#read-events-after-the-fact)) |
| Thư viện (`GET /v1/creations`) | Theo con trỏ: truyền `next_cursor` của phản hồi lại dưới dạng `cursor` cho đến khi nó là `null` |
| Tin nhắn của một cuộc trò chuyện (`GET /v1/conversations/{id}/thread`) | Không có `limit`: toàn bộ nhánh. Có `limit` (tối đa 500): các tin nhắn mới nhất; thêm `before=<message id>` để lấy trang trước đó |

[Tài liệu tham chiếu API](/api/) liệt kê tham số của từng endpoint.

## Lượt chạy và sự kiện trực tiếp

Khi bạn gửi tin nhắn, bot bắt đầu một **lượt chạy**: một phần công việc, từ lúc đọc tin nhắn của bạn đến câu trả lời cuối cùng. Mỗi bước của lượt chạy là một **sự kiện**, được lưu theo thứ tự. Bạn có thể đọc lại sau, hoặc stream trực tiếp trong khi lượt chạy đang làm việc.

### Phong bì sự kiện

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Trường | Ý nghĩa |
| --- | --- |
| `v` | Phiên bản giao thức, hiện là `1` |
| `run_id`, `bot_id` | Lượt chạy nào, bot nào |
| `seq` | 1, 2, 3, ... cho mỗi lượt chạy, không có khoảng trống |
| `ts` | Thời điểm xảy ra |
| `type` | Loại sự kiện |
| `payload` | Tùy theo `type` |

Hãy bỏ qua các loại sự kiện bạn không biết: loại mới được thêm vào mà không đổi phiên bản.

### Các loại sự kiện

Những loại mà hầu hết client quan tâm:

| Loại | Payload | Ý nghĩa |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Lượt chạy đã bắt đầu |
| `message.delta` | `message_id`, `text` | Một đoạn trong câu trả lời của bot; nối thêm `text` |
| `message.completed` | `message_id`, `content` | Câu trả lời đã xong; `content` là danh sách đầy đủ các phần |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Bot bắt đầu dùng một công cụ |
| `tool.output` | `call_id`, `chunk` | Đầu ra từ một công cụ đang chạy, chẳng hạn lệnh shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Công cụ đã chạy xong |
| `tool.failed` | `call_id`, `error_code`, `message` | Công cụ thất bại; lượt chạy thường vẫn tiếp tục |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Bot đang chờ ai đó phê duyệt một bước |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` hoặc `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Tổng cộng dồn của lượt chạy |
| `notice` | `code`, `message` | Điều người dùng nên biết về lượt chạy |
| `run.completed` | `final_message_id` | Đã xong. Sự kiện cuối cùng. |
| `run.failed` | `error_code`, `message` | Thất bại. Sự kiện cuối cùng. |
| `run.cancelled` | `cancelled_by` | Đã hủy. Sự kiện cuối cùng. |

Các loại khác bạn có thể gặp: `secret.requested` và `secret.resolved` (bot yêu cầu một bí mật), `takeover.requested` và `takeover.resolved` (bot nhờ một người tiếp quản máy tính của bot), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` và `subrun.completed` (việc giao cho bot phụ), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (một máy chủ trên máy tính của người dùng cần họ đăng nhập), `mcp.question` và `mcp.question_resolved` (một máy chủ MCP đã kết nối hỏi người dùng điều gì đó; trả lời bằng `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (một thẻ tương tác trong cuộc trò chuyện), và `screen.pointer` (vị trí trên màn hình máy tính của bot mà bot sắp nhấp hoặc gõ: `x` và `y` trong ảnh kích thước `width` × `height`, gửi ngay trước bước đó, để vẽ con trỏ lên màn hình). [Tài liệu tham chiếu API](/api/) có mọi payload dưới dạng schema (`RunEvent`).

### Đọc sự kiện sau khi xảy ra

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (mặc định 0) trả về các sự kiện có `seq` lớn hơn. `limit` từ 1 đến 1000 (mặc định 500). Để phân trang, gọi lại với `after_seq` đặt bằng `seq` cuối cùng bạn nhận được. `run_status` là trạng thái hiện tại của lượt chạy: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` hoặc `cancelled`.

### Stream sự kiện trực tiếp (SSE)

Gửi `Accept: text/event-stream` tới cùng endpoint để nhận một luồng [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- Luồng trước tiên gửi mọi sự kiện đã lưu sau `after_seq`, rồi đến các sự kiện trực tiếp khi chúng xảy ra.
- Mỗi `run_event` có `seq` của sự kiện làm `id` SSE.
- Khi không có gì xảy ra, cứ 15 giây lại có một sự kiện `ping`. Hãy bỏ qua nó.
- Máy chủ đóng luồng sau `run.completed`, `run.failed` hoặc `run.cancelled`. Nếu lượt chạy đã kết thúc từ trước, bạn nhận các sự kiện đã lưu rồi luồng đóng lại.

**Kết nối lại.** Nếu mất kết nối, hãy kết nối lại với header `Last-Event-ID` đặt bằng `seq` cuối cùng bạn đã xử lý (hoặc `?after_seq=`). Bạn nhận đúng những sự kiện đã bỏ lỡ. Sự kiện được lưu trước khi gửi, nên nếu bạn theo dõi `seq` thì không mất gì và không có gì bị gửi hai lần. `watchRun` của Dart SDK làm việc này cho bạn, kèm backoff.

::: details Ứng dụng: Supabase Realtime
Ứng dụng Casama nhận sự kiện trực tiếp qua Supabase Realtime (topic riêng tư `run:<run id>`) và lấp các khoảng trống bằng `GET /v1/runs/{id}/events?after_seq=`. SSE là lựa chọn đơn giản hơn cho script và máy chủ.
:::

### Phê duyệt

Khi lượt chạy chờ ở sự kiện `approval.requested`, một người có quyền truy cập sẽ phê duyệt hoặc từ chối:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` là `approved` hoặc `denied`; thêm `"always_allow": true` để không hỏi lại về công cụ này cho bot này. Từ chối chỉ làm bước đó thất bại, và bot vẫn tiếp tục. Phê duyệt của bot quản trị (công cụ tên `admin.*`) cần phiên đăng nhập thông thường của chủ sở hữu máy chủ và không thể đặt luôn cho phép ([bot quản trị](/guide/workspaces#the-admin-bot)); `GET` và `PUT /v1/admin/admin-bot` đọc và đặt bot nào là bot quản trị. `GET /v1/approvals?org_id=...&status=pending` liệt kê những gì đang chờ. Xem [Mức tự chủ và phê duyệt](/guide/autonomy) để biết mức rủi ro quyết định điều gì cần hỏi.

### Hủy lượt chạy

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API trả về 202 kèm lượt chạy, và worker dừng nó (cùng mọi lượt chạy phụ nó đã khởi động) trong khoảng hai giây. Lượt chạy sau đó kết thúc với sự kiện `run.cancelled`. Hủy một lượt chạy đã kết thúc sẽ trả về 409 `run_finished`.

## Thư viện

Mọi thứ bot tạo ra mà bạn có thể mở lại (trang, hình ảnh, video, âm thanh, tài liệu và tệp đã giữ) là một **sản phẩm**, được liệt kê trong Thư viện. Liệt kê sản phẩm của một không gian làm việc, mới nhất trước:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Lọc bằng `kind` (`page`, `image`, `video`, `audio`, `document` hoặc `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` hoặc từ khóa tìm kiếm trong `q`. `sort=opened` liệt kê những gì bạn mở gần đây nhất. `limit` từ 1 đến 100 (mặc định 40).

Đọc một sản phẩm bằng `GET /v1/creations/{id}`. Dữ liệu byte lấy từ `GET /v1/creations/{id}/content` (hình ảnh, video và âm thanh; hỗ trợ một khoảng byte), ảnh thẻ từ `/cover` khi `has_cover` là true, và bản PDF của tài liệu từ `/preview` khi `has_preview` là true.

Thay đổi ai được xem bằng `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` là `private`, `workspace` (mọi thành viên) hoặc `public` (bất kỳ ai có liên kết). Liên kết công khai chỉ có trong `public_url` ở đúng phản hồi này; công khai lại sẽ tạo liên kết mới và liên kết cũ ngừng hoạt động. Cũng `PATCH` đó dùng để đổi tên (`title`), ghim (`pinned`) hoặc xếp vào một dự án (`project_id`). `DELETE` ẩn ngay lập tức, và `POST /v1/creations/{id}/restore` khôi phục trong vòng 30 ngày.

Liên kết công khai mở một trình xem chỉ đọc trên địa chỉ trang của máy chủ, không có script. Hình ảnh, video, âm thanh và PDF hiển thị ngay trong trang; các tệp khác sẽ được tải xuống.

## Xuất hoặc chia sẻ cuộc trò chuyện

Tải cuộc trò chuyện xuống dạng Markdown (mặc định) hoặc JSON. Tệp chỉ chứa những gì bạn xem được:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Tạo liên kết công khai, chỉ đọc tới cuộc trò chuyện:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Chỉ người bắt đầu cuộc trò chuyện, hoặc người quản lý bot của nó, mới chia sẻ được. Chia sẻ lại sẽ tạo liên kết mới; `{"public": false}` tắt liên kết và trả về `{"url": null}`. Cuộc trò chuyện chứa dữ liệu cá nhân từ thiết bị sẽ trả về 409 `chat_private`.

## Biểu tượng cảm xúc

Thả một emoji vào tin nhắn, giống như trong ứng dụng. Mỗi người chỉ có một biểu tượng cảm xúc cho mỗi tin nhắn: emoji khác sẽ thay thế emoji của bạn.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` trên cùng đường dẫn sẽ gỡ biểu tượng của bạn. `GET …/messages/$MESSAGE/reactions` liệt kê mọi biểu tượng cảm xúc kèm tên và ảnh của người hoặc bot. Mỗi tin nhắn trong `GET /v1/conversations/{id}/thread` có `reactions`, nhóm theo emoji, nhiều nhất trước; `users` chứa 20 người đầu tiên.

Biểu tượng cảm xúc không bao giờ khởi động lượt chạy; bot thấy nó vào lần tới làm việc trong cuộc trò chuyện. Lỗi: 400 `invalid_emoji` khi nội dung không phải đúng một emoji, 400 `not_reactable` cho các bước công cụ và tin nhắn khác mà người dùng không đọc, 404 `message_not_found`, và 429 `rate_limited` khi quá 60 thay đổi mỗi phút. Ứng dụng đang theo dõi cuộc trò chuyện sẽ nhận broadcast `message_reaction` trên topic Realtime của nó.

## Định hướng

[Tài liệu tham chiếu API](/api/) nhóm các endpoint theo tag. Các nhóm chính:

| Khu vực | Đường dẫn |
| --- | --- |
| Không gian làm việc, thành viên, lời mời, cài đặt | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Bot và trí nhớ của bot | `/v1/bots`, `/v1/bots/{id}/...` |
| Cuộc trò chuyện và lượt chạy | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Quy trình, phiếu việc, trình theo dõi | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Máy tính | `/v1/computers`, `/v1/local-devices` |
| Thư viện và trang | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Kết nối và khóa mô hình | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Kỹ năng và plugin | `/v1/skills`, `/v1/plugins` |
| Mức sử dụng và thanh toán | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Chủ sở hữu máy chủ | `/v1/admin/...` |

## Hướng dẫn từng bước: trò chuyện với bot từ shell

Phần này kết hợp mọi thứ với `curl` và `jq`. Bạn cần một tài khoản trên máy chủ và một bot bạn được dùng.

**1. Đăng nhập.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Tìm không gian làm việc và bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Bắt đầu cuộc trò chuyện.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Gửi tin nhắn.** API trả về 202 kèm lượt chạy vừa bắt đầu.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Phản hồi cũng có `message_id` và `conversation_id`. Nếu bot đang làm việc trong cuộc trò chuyện này, `joined` là `true` và `run_id` là lượt chạy đó: bot đọc tin nhắn của bạn trước bước tiếp theo.

**5. Stream lượt chạy** và in câu trả lời khi nó đến:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Kiểm tra kết quả.** `GET /v1/runs/{id}` trả về trạng thái, token, chi phí và lỗi (nếu có) của lượt chạy; `GET /v1/conversations/{id}/thread` trả về các tin nhắn của cuộc trò chuyện, cũ nhất trước.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Giới hạn

| Hạng mục | Giới hạn |
| --- | --- |
| Yêu cầu | Mặc định 120 yêu cầu mỗi phút cho mỗi người dùng hoặc địa chỉ IP (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 ký tự; giữ 24 giờ |
| `text` của tin nhắn | 100.000 ký tự |
| Tệp đính kèm mỗi tin nhắn | 10 |
| Sự kiện lượt chạy mỗi trang | 1.000 (mặc định 500) |
| Mục Thư viện mỗi trang | 100 (mặc định 40) |
| Tin nhắn trò chuyện mỗi trang | 500 |
| Liên kết Thư viện công khai mới | 20 mỗi không gian làm việc mỗi ngày |
| Số bot trong chat nhóm | 10 |

## Liên quan

- [Tài liệu tham chiếu API](/api/): mọi endpoint và schema
- [Dart SDK](/develop/sdk): client có kiểu, kèm đăng nhập và `watchRun`
- [CLI](/develop/cli): cùng API đó từ terminal
- [Webhook](/develop/webhooks): khởi động quy trình từ dịch vụ khác
- [Agent-to-Agent (A2A)](/develop/a2a): gọi bot bằng khóa API của không gian làm việc
- [MCP được lưu trữ](/guide/mcp): dùng bot từ ứng dụng AI
