# Ứng dụng và kết nối

Kết nối cho bot những công cụ vượt ra ngoài máy tính của chính bot: ứng dụng của nhóm bạn, mọi máy chủ MCP hoặc nguồn OpenAPI, thông tin đăng nhập từ trình quản lý mật khẩu, và các khóa bot dùng thay bạn. Mọi kết nối đều được lưu trữ mã hóa, và mỗi bot chỉ nhận những kết nối bạn cấp cho bot đó.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Kết nối một ứng dụng

Casama có sẵn danh mục các ứng dụng tự chạy máy chủ MCP được lưu trữ sẵn của họ, nên bạn kết nối trực tiếp mà không qua trung gian. Chủ sở hữu và quản trị viên kết nối ứng dụng cho không gian làm việc.

1. Mở **Cài đặt** → **Tích hợp**. Màn hình này có tên **Ứng dụng**. Trên điện thoại, nút tròn bên cạnh các thẻ cũng mở được.
2. Chọn thẻ **Khám phá**, rồi tìm kiếm hoặc lọc theo danh mục.
3. Chạm vào một ứng dụng. Bảng kết nối cho biết bot có thể làm gì với ứng dụng đó.
4. Kết nối theo một trong các cách sau, tùy ứng dụng:
   - **Tiếp tục với** ứng dụng: đăng nhập một chạm. Trang đăng nhập của nhà cung cấp sẽ mở: trên iPhone và Android là bảng đăng nhập của hệ thống, tự đóng khi bạn xong; trên máy tính và web là trong trình duyệt của bạn. Chấp thuận quyền truy cập ở đó và bảng sẽ tự cập nhật.
   - **Khóa API**: làm theo các bước trên bảng, có liên kết tới trang khóa của nhà cung cấp. Casama kiểm tra khóa khi bạn lưu.
   - Không cần đăng nhập: một số ứng dụng hoạt động ngay khi bạn thêm vào.
5. Trong **Bot nào được dùng?**, chọn bot, rồi chạm **Xong**.

Kết nối giờ hiện trên thẻ **Đã kết nối**. Bạn cũng có thể giao kết nối cho bot sau này từ cài đặt của bot: **Hồ sơ bot** → **Tích hợp cho bot này**. Công cụ của kết nối sẽ xuất hiện vào lần chạy tiếp theo của bot.

### Kết nối từ chat

Bạn không cần vào Cài đặt. Hãy nhờ bot trong bất kỳ cuộc chat nào ("kết nối Google của tôi", "bạn đọc được hộp thư của tôi không?") và, nếu ứng dụng chưa được kết nối, bot sẽ hiện một thẻ với nút **Kết nối** cho mỗi ứng dụng bot cần, tối đa bốn, cùng **Ứng dụng khác** để mở toàn bộ danh mục. Chạm một nút để đăng nhập như trên. Bot không bao giờ đăng nhập thay bạn, và không cần quản trị viên bật ứng dụng trước.

- Khi bạn nhờ "Google", bot thường đề xuất Google Calendar và Gmail.
- Ứng dụng không gian làm việc đã có thì không có nút. Thay vào đó, bot dùng chúng, hoặc tự thêm chúng cho mình.
- Thẻ cũng có thể đề xuất ứng dụng từ Kho mẫu.

### Ứng dụng không có trong danh mục

Bot cũng có thể đề xuất một ứng dụng Casama không có sẵn, khi ứng dụng đó có máy chủ MCP. Bot tra máy chủ trong registry MCP công khai, hoặc dùng địa chỉ bạn cung cấp, và hiện cùng loại thẻ với nút **Kết nối**.

1. Chạm **Kết nối**. Bảng hiển thị địa chỉ của máy chủ và cho biết Casama chưa kiểm tra máy chủ đó.
2. Đăng nhập, dán khóa, hoặc chỉ cần kết nối. Casama hỏi máy chủ cần cách nào, nên bạn không cần biết. Máy chủ đăng nhập qua trình duyệt cũng nhận khóa: chạm **Dùng khóa**.
3. Tắt những công cụ bạn không muốn bot đó dùng, rồi chạm **Xong**.

Kết nối thuộc về không gian làm việc và hiện trong **Cài đặt** → **Tích hợp** với dòng **Được {bot} thêm trong chat** của bot đó. Ban đầu chỉ bot đó nhận được kết nối.

- Chỉ kết nối máy chủ bạn tin tưởng. Ai cũng có thể chạy một máy chủ và đưa nó lên registry công khai.
- Công cụ của nó luôn được tính ít nhất là rủi ro trung bình, bất kể máy chủ nói gì về chúng, nên cài đặt phê duyệt của bạn được áp dụng.
- Khi địa chỉ chứa khóa riêng của nó, bot không đưa địa chỉ lên thẻ và bạn tự nhập địa chỉ trong bảng. Địa chỉ được lưu mã hóa và không bao giờ xuất hiện trong chat.
- Máy chủ chạy trên máy tính của chính bạn sẽ mở biểu mẫu thêm trên máy tính đó, đã điền sẵn. Xem [Máy tính của bạn](/guide/companion).
- Cũng như ứng dụng, chỉ chủ sở hữu và quản trị viên mới kết nối được máy chủ.

### Nhắc đến ứng dụng bằng `@`

Gõ `@` trong bất kỳ cuộc chat nào để hướng bot thẳng tới một ứng dụng đã kết nối — ví dụ: *"Kiểm tra `@Gmail` tìm hóa đơn từ `@Stripe`."* Casama tải công cụ của ứng dụng đó ngay ở lượt đầu, để bot không mất một bước đi tìm.

- **Chat trực tiếp:** chỉ gõ `@` là luôn mở một danh sách. Danh sách hiện các ứng dụng gắn với bot này (kể cả từng ứng dụng kết nối qua Composio hoặc Pipedream), rồi đến các ứng dụng phổ biến bạn có thể kết nối, nên bot chưa có ứng dụng nào vẫn có thứ để chọn. Chủ sở hữu và quản trị viên không gian làm việc còn thấy **Thêm vào bot này** cho các ứng dụng đã kết nối ở nơi khác trong không gian làm việc, và sau khi gõ hai chữ cái, **Kết nối** sẽ đề xuất các ứng dụng trong danh mục bạn chưa kết nối.
- **Bắt đầu chat nhóm từ chat trực tiếp:** cùng danh sách đó hiện các bot khác của bạn trong **Bắt đầu chat nhóm**. Chọn một bot và Casama mở chat nhóm của hai bot (chat nhóm hiện có nếu bạn đã có), mang theo bản nháp của bạn kèm tên bot trong đó. Xem [Chat nhóm](/guide/group-chats).
- **Chat nhóm:** Cùng menu `@` đó liệt kê **Bot** trước, rồi đến **Ứng dụng** của các bot trong nhóm. Nếu một bot và một ứng dụng trùng tên, cả hai dòng đều có nhãn **Bot** hoặc **Ứng dụng** để bạn chọn đúng thứ mình muốn.
- **Trong ô soạn tin:** một lượt nhắc có hiệu lực (một bot trong nhóm, hoặc một ứng dụng bot có) hiện đậm và được tô sáng khi bạn gõ. Một `@word` không khớp với gì thì vẫn là văn bản thường.
- **Ứng dụng chat:** Gõ `@Gmail` hoặc `@Linear` từ Telegram, Slack, Teams hay iMessage cũng hoạt động khi tên khớp với một ứng dụng đã kết nối của bot.
- Mỗi tin nhắn có thể nhắc tới tối đa ba ứng dụng. Chạm vào bất kỳ nhãn `@App` nào trong tin nhắn đã gửi để mở trang kết nối của ứng dụng đó.

### Hai tài khoản của cùng một ứng dụng

Để kết nối tài khoản thứ hai của cùng một ứng dụng, như Gmail công việc và Gmail cá nhân, hãy chạm lại vào ứng dụng trên thẻ **Khám phá** và kết nối tài khoản kia. Kết nối thứ hai được đặt tên theo kết nối đầu kèm một số, như `gmail_2`, và có công cụ riêng (`mcp.gmail_2.…`), nên bạn có thể giao từng tài khoản cho các bot khác nhau.

Cách này áp dụng cho ứng dụng kết nối bằng đăng nhập riêng của chúng hoặc bằng khóa API. Ứng dụng kết nối bằng **Đăng nhập qua Composio** dùng chung một kết nối Composio cho mỗi không gian làm việc, nên mỗi ứng dụng chỉ giữ một tài khoản.

### Danh mục

Mỗi ô ứng dụng cho biết cách kết nối: **Một chạm**, **Khóa API**, **Không cần đăng nhập** hoặc **Cần thiết lập**.

Hàng **Phổ biến** mở đầu bằng các ứng dụng dùng hằng ngày: Gmail, Google Calendar, Google Drive, Google Docs, Google Sheets, Notion, Slack và Zapier (các ứng dụng Google chỉ có ở nơi máy chủ này kết nối được Google). Sau đó là các danh mục, theo thứ tự:

| Danh mục        | Ứng dụng                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Calendar, Drive, Docs, Sheets, Slides và Contacts                          |
| Năng suất    | Notion, Slack, Asana, monday.com, Box, Jira & Confluence, Zoho, Zoho Mail và Zoho MCP    |
| Dữ liệu & tìm kiếm   | Exa, Airtable, TrustMRR                                                                |
| Tự động hóa      | Zapier, Composio, Pipedream                                                            |
| Thiết kế          | Figma, Webflow                                                                         |
| Bán hàng & hỗ trợ | HubSpot, Intercom, Zoho CRM và Zoho Desk                                                 |
| Thanh toán        | Stripe, RevenueCat, Superwall, Adapty và Zoho Books                                      |
| Lập trình       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog và Hugging Face |

Cloudflare Docs hoạt động mà không cần đăng nhập. Hugging Face, Context7, Exa và TrustMRR hoạt động mà không cần đăng nhập và cũng nhận khóa API tùy chọn.

### Zoho

**Zoho** kết nối Zoho Mail, CRM, Desk và Books chỉ với một lần đăng nhập: bạn đăng nhập Zoho, chấp thuận, và Casama tìm xem tài khoản của bạn có những ứng dụng nào trong bốn ứng dụng đó. Bot chỉ nhận công cụ cho những ứng dụng đó: tìm, đọc, gửi và sắp xếp thư; tìm, tạo và cập nhật bản ghi và ghi chú CRM; liệt kê, cập nhật và trả lời phiếu Desk; liệt kê hóa đơn, hóa đơn phải trả và khách hàng trong Books, tạo khách hàng, soạn nháp hóa đơn và gửi hóa đơn. Gửi email, trả lời khách hàng và gửi hóa đơn luôn hỏi bạn trước. Nếu tài khoản của bạn thiếu một số ứng dụng, Zoho sẽ yêu cầu bạn đánh dấu "I understand I cannot grant all permissions" trước khi chấp thuận; điều này là bình thường. Mọi trung tâm dữ liệu Zoho đều dùng được (Mỹ, EU, Ấn Độ, Úc, Nhật Bản, Anh, Canada, Ả Rập Xê Út, UAE, Singapore); Trung Quốc thì chưa. Giới hạn API hằng ngày của chính Zoho vẫn áp dụng (Zoho Books: 1.000 lệnh gọi mỗi ngày với gói miễn phí của họ). Để cắt quyền truy cập, hãy xóa kết nối trong Casama, hoặc thu hồi Casama trong **Connected Apps** ở tài khoản Zoho của bạn.

Trên máy chủ không có client Zoho riêng, bốn ứng dụng này hiện thành **Zoho Mail, Zoho CRM, Zoho Desk và Zoho Books**, từng ứng dụng một, thông qua đăng nhập của Composio (trên máy chủ mà quản trị viên đã thêm khóa Composio).

Để máy chủ tự lưu trữ có ứng dụng Zoho một lần đăng nhập, hãy tạo một client **Server-based Applications** tại [api-console.zoho.com](https://api-console.zoho.com) với `<your API address>/oauth/callback` làm redirect URI. Trong **Settings**, bật *Use the same OAuth credentials for all data centers* và mọi trung tâm dữ liệu. Sau đó đặt `ZOHO_OAUTH_CLIENT_ID` và `ZOHO_OAUTH_CLIENT_SECRET`.

Với mọi ứng dụng Zoho khác, hoặc trên máy chủ không có Composio, **Zoho MCP** kết nối qua máy chủ Zoho MCP của riêng bạn, miễn phí với tài khoản Zoho. Mở [mcp.zoho.com](https://mcp.zoho.com), tạo một máy chủ và thêm các công cụ bot được dùng từ Zoho Mail, CRM, Desk, Projects, Books và các ứng dụng Zoho khác. Sau đó sao chép URL MCP từ trang **Connect** của máy chủ và dán vào Casama. URL chứa khóa của bạn, nên Casama giữ nó như một bí mật và không bao giờ hiển thị lại. Lần đầu bot dùng một công cụ Zoho, Zoho có thể trả về liên kết để đăng nhập vào ứng dụng đó. Để thay đổi công cụ bot có, hãy chỉnh máy chủ trên mcp.zoho.com; để cắt quyền truy cập, hãy tạo lại khóa ở đó.

Thêm nhiều ứng dụng khác đến từ [Kho mẫu mở](https://gallery.casama.ai/#app), như Canva và DeepWiki. Chúng nằm trong cùng danh sách, với cùng kiểu ô, và ứng dụng mới xuất hiện mà không cần cập nhật ứng dụng Casama.

### Thêm ứng dụng vào danh mục

Ai cũng có thể đề xuất máy chủ MCP được lưu trữ sẵn của một nhà cung cấp cho danh mục chung:

1. Tạo fork của [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Thêm một thư mục trong `apps/` với `item.json`, `app.json` và, nếu muốn, `logo.svg` một màu của nhà cung cấp. README của Kho mẫu liệt kê mọi trường.
3. Chạy `node check.mjs`, rồi mở pull request.

Casama kiểm tra máy chủ theo tài liệu của chính nhà cung cấp trước khi merge. Sau khi merge, ứng dụng xuất hiện trong Kết nối cho mọi người trong khoảng 15 phút. Chỉ chấp nhận máy chủ do chính nhà cung cấp vận hành; với máy chủ khác, hãy dùng [máy chủ tùy chỉnh](#add-a-custom-server).

### Khi ứng dụng báo "Cần thiết lập"

Một số nhà cung cấp không cho ứng dụng tự đăng ký để đăng nhập một chạm. Với những nhà cung cấp đó, người vận hành máy chủ Casama của bạn cần đăng ký một OAuth client với nhà cung cấp một lần. Bảng kết nối sẽ báo điều này và hiển thị địa chỉ chuyển hướng cần đăng ký, là `<your API address>/oauth/callback`.

| Ứng dụng                                          | Máy chủ cần gì                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Calendar, Drive, Docs, Sheets, Slides và Contacts | `GOOGLE_OAUTH_CLIENT_ID` và `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box và Figma    | Một mục trong `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk, Books gộp làm một)         | `ZOHO_OAUTH_CLIENT_ID` và `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Cho đến khi việc đó xong, có hai cách khác:

- **Máy chủ có khóa Composio** (`COMPOSIO_API_KEY`, như trên Casama Cloud): các ứng dụng này hiện **Đăng nhập qua Composio**. Chỉ một chạm, bạn đăng nhập vào chính ứng dụng đó; Composio xử lý kết nối bằng tài khoản của máy chủ, và bot nhận được công cụ của ứng dụng.
- **Không có khóa Composio:** bảng kết nối đề xuất **Composio**, **Pipedream** hoặc **Zapier** chỉ với một chạm (đăng nhập bằng tài khoản của chính bạn ở đó), rồi bạn nhờ bot dùng ứng dụng thông qua dịch vụ đó.

Nhà cung cấp chỉ chuyển người dùng quay lại địa chỉ `https` hoặc `localhost`. Máy chủ ở địa chỉ mạng riêng qua `http` (phát triển cục bộ) dùng `http://localhost:<port>/oauth/callback`, nên hãy hoàn tất đăng nhập trong trình duyệt trên chính máy đó. Đặt `OAUTH_REDIRECT_URL` để dùng địa chỉ khác.

`MCP_OAUTH_CLIENTS` là JSON có khóa là id của ứng dụng:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub cũng nhận fine-grained personal access token, nên dùng được mà không cần thiết lập này. Xem [Cấu hình](/self-hosting/configuration) để biết cài đặt máy chủ nằm ở đâu.

## Quản lý kết nối

Chạm vào một kết nối trên thẻ **Đã kết nối** để mở trang của nó. Từ đó bạn có thể:

- Xem tình trạng (**Sẵn sàng** hoặc **Cần chú ý**) và **Kiểm tra kết nối**, thao tác này cũng làm mới danh sách công cụ.
- **Kết nối lại** khi phiên đăng nhập hết hạn hoặc bị thu hồi.
- Thay đổi **Bot có quyền truy cập**.
- Đặt mức phê duyệt cho từng công cụ trong **Công cụ**:

| Mức             | Điều gì xảy ra                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Chỉ đọc**     | Tự chạy.                                                                    |
| **Có thay đổi** | Với mức tự chủ mặc định, công cụ tự chạy, nhưng sẽ hỏi trước khi bot đã đọc nội dung không đáng tin, vì nó có thể gửi dữ liệu ra ngoài. Luôn hỏi mỗi lần ở mức **Hỏi trước khi làm**. |
| **Luôn hỏi**   | Lần nào cũng chờ bạn.                                                           |

- **Ngắt kết nối**. Bot mất công cụ của kết nối ngay lập tức, và thông tin đăng nhập đã lưu bị xóa.

Kết nối có đăng nhập tự làm mới token ngay trước khi hết hạn.

Trên dòng thời gian của lượt chạy, công cụ của một kết nối được đặt tên theo kết nối đó, như `mcp.github.create_issue`.

## Quyền Google

Casama dùng máy chủ MCP của chính Google và xin ít quyền nhất có thể:

| Kết nối          | Phạm vi (scope) Google                                               | Bot làm được gì                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Tìm và đọc email, soạn nháp trả lời, gắn nhãn chuỗi thư |
| **Google Calendar** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Xem lịch của bạn, tạo và dời sự kiện, tìm thời gian rảnh |
| **Google Drive**    | `drive.file`                                                | Chỉ các tệp bạn chọn hoặc tệp do bot tạo        |
| **Google Docs**     | `documents`                                                 | Đọc và sửa tài liệu                            |
| **Google Sheets**   | `spreadsheets`                                              | Đọc và cập nhật bảng tính                       |
| **Google Slides**   | `presentations`                                             | Đọc và sửa bản trình bày                        |
| **Google Contacts** | `contacts.readonly`, `directory.readonly`                   | Tra cứu người                                     |

Máy chủ Gmail của Google không gửi được email: bot soạn thư nháp và bạn gửi chúng từ Gmail. Mỗi ứng dụng Google là một kết nối riêng với sự đồng ý riêng.

::: warning Google Developer Preview
Máy chủ MCP của Google đang ở giai đoạn Developer Preview. Lệnh gọi công cụ chỉ hoạt động khi dự án Google Cloud của máy chủ bạn đã đăng ký [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), chương trình này cần tài khoản Google Workspace. Khi thiết lập Google client, hãy bật **Use this client for an AI-powered agent**, bật API và MCP API của từng sản phẩm (ví dụ `gmail.googleapis.com` và `gmailmcp.googleapis.com`), và thêm địa chỉ chuyển hướng của bạn.
:::

Trên Casama Cloud, Gmail kết nối qua đăng nhập Google của Composio cho đến khi máy chủ của Google ra mắt chính thức.

## Composio và Pipedream

Composio và Pipedream mỗi bên đăng nhập vào hàng trăm hoặc hàng nghìn ứng dụng thay bạn, nên bạn không bao giờ phải xử lý khóa của các ứng dụng đó. Cách nhanh nhất là ô **Composio** hoặc **Pipedream** trong danh mục: một chạm, đăng nhập bằng tài khoản của bạn ở đó, và mỗi ứng dụng được kết nối vào lần đầu bot cần đến.

Nếu bạn muốn dùng khóa API riêng hoặc dự án Pipedream Connect của mình:

1. Mở **Cài đặt** → **Tích hợp** → **Khám phá**, rồi cuộn tới **More ways to connect**.
2. Chạm **Composio** hoặc **Pipedream**.
3. Chạm **Lấy khóa miễn phí** để mở trang của nhà cung cấp, rồi dán khóa của bạn. Pipedream cần **ID dự án**, **Client ID** và **Client secret**.
4. Chạm **Kết nối**.
5. Chạm **Thêm ứng dụng**, tìm trong danh bạ ứng dụng của nhà cung cấp và chạm **Kết nối** bên cạnh một ứng dụng. Trang đăng nhập của chính nhà cung cấp sẽ mở ra.

Các tài khoản đã kết nối hiện kèm trạng thái: đã kết nối, đang chờ hoặc lỗi.

Với các việc hàng loạt trên ứng dụng kết nối qua tài khoản Composio của máy chủ (như dọn dẹp nhiều email), bot dùng công cụ xử lý theo lô khi có, và tạm dừng để hỏi sau 40 lệnh gọi ứng dụng tính phí trong một lượt chạy, để một vòng lặp không thể âm thầm làm tăng chi phí. Tin nhắn tiếp theo của bạn bắt đầu một hạn mức mới.

## Thêm máy chủ tùy chỉnh

Kết nối bất kỳ máy chủ MCP, đặc tả OpenAPI hoặc agent AI nào khác.

1. Mở **Cài đặt** → **Tích hợp**, rồi chạm **Máy chủ tùy chỉnh**.
2. Chọn **Loại**:

| Loại               | Bạn điền                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Máy chủ MCP**     | **URL máy chủ**, và **Authorization header** tùy chọn                       |
| **OpenAPI** (đặc tả API)        | **URL đặc tả OpenAPI**, **URL cơ sở** tùy chọn, và tên một bí mật tùy chọn  |
| **Agent AI (A2A)** | **Địa chỉ agent hoặc URL agent card**, và **Access token** tùy chọn          |
| Composio           | Các bộ công cụ (toolkit), như `github, gmail`, và một khóa API                              |
| Pipedream Connect  | ID dự án, client ID, client secret và các ứng dụng                                  |

3. Đặt **Tên**: chữ thường, chữ số và dấu gạch dưới. Công cụ của máy chủ được đặt tên theo tên này.
4. Chạm **Lưu**, rồi giao cho bot từ trang của máy chủ hoặc từ **Tích hợp cho bot này**.

Máy chủ MCP có thể dùng Streamable HTTP hoặc SSE kiểu cũ. Với OpenAPI, tên bí mật trỏ tới một bí mật trong **Cài đặt** → **Nâng cao** → **Bí mật** và được gửi dưới dạng bearer token.

Bot cũng có thể tự thêm máy chủ MCP cho mình, xem [Bot tự thay đổi thiết lập của mình](/guide/bots#bots-that-change-their-own-setup).

Máy chủ MCP chạy trên máy tính của chính bạn được thêm từ ứng dụng máy tính. Xem [Máy tính của bạn](/guide/companion). Về agent, xem [Các bot làm việc cùng nhau](/guide/bots-together).

## Bí mật

Bí mật là token hoặc mật khẩu mà bot có thể đưa vào một yêu cầu mà không bao giờ nhìn thấy nó. Mỗi bí mật chỉ được gửi tới các máy chủ bạn cho phép.

1. Mở **Cài đặt** → **Nâng cao** → **Bí mật** và chạm **Thêm bí mật**.
2. Chọn **Khóa hoặc mật khẩu**.
3. Nhập **Tên** viết hoa, như `GITHUB_TOKEN`, và **Giá trị**.
4. Trong **Máy chủ được phép**, liệt kê những nơi bí mật được gửi tới, cách nhau bằng dấu phẩy, như `api.github.com`.
5. Chạm **Lưu**.

Bot viết `{{secret:GITHUB_TOKEN}}` trong yêu cầu. Casama chỉ điền giá trị thật khi yêu cầu được gửi tới một máy chủ được phép hoặc tên miền con của nó, và từ chối trong các trường hợp khác. Bí mật có thể dùng trong `http.request` (header hoặc body) và được gõ vào trang web bằng `browser.fill`. Giá trị đã điền được xóa khỏi đầu ra của công cụ, nên không bao giờ tới được mô hình hay dòng thời gian.

Chủ sở hữu và quản trị viên thêm bí mật. Quản trị viên cũng có thể giữ bí mật trong dự án Infisical riêng của không gian làm việc: **Cài đặt** → **Cài đặt không gian làm việc** → **Nơi lưu bí mật**.

### Khi bot xin một bí mật

Nếu bot cần một khóa bạn chưa lưu, bot có thể xin trong chat. Một thẻ được bảo vệ xuất hiện: "Anna cần một khóa Stripe", kèm các máy chủ dùng khóa đó và lý do của bot.

1. Dán giá trị vào ô được che. Ô này không bao giờ gợi ý, tự sửa hay ghi nhớ.
2. Chạm **Lưu**, hoặc **Từ chối**.

Giá trị được đưa thẳng vào kho bảo mật, chỉ dành cho bot đó và các máy chủ đó. Bot chỉ được báo rằng bí mật đã được lưu và cách dùng. Lượt chạy chờ câu trả lời tối đa 24 giờ.

Người bắt đầu lượt chạy hoặc quản trị viên có thể trả lời. Bot chỉ có thể xin cho các máy chủ trong cùng một tên miền, như `api.stripe.com` và `files.stripe.com`. Nếu đã có bí mật cùng tên, chỉ quản trị viên mới thay thế được.

## Mã đăng nhập

Bot có thể đăng nhập vào các trang dùng mã xác minh hai bước mà không cần giữ khóa hai bước.

1. Mở **Cài đặt** → **Nâng cao** → **Bí mật** → **Thêm bí mật** và chọn **Mã đăng nhập**.
2. Dán khóa hai bước hoặc liên kết otpauth:// của trang vào **Khóa thiết lập, liên kết otpauth:// hoặc mã hiện tại**. Trên điện thoại, chạm **Quét mã QR** thay thế. Tên được gợi ý theo trang web.
3. Thêm **Máy chủ được phép** và chạm **Lưu**.

Bot viết `{{totp:NAME}}` và nhận mã hiện tại đúng lúc công cụ chạy, chỉ trên các máy chủ được phép. Bản thân khóa không bao giờ rời khỏi kho bảo mật: `{{secret:NAME}}` dùng với mã đăng nhập sẽ bị từ chối. Bot cũng có thể xin mã đăng nhập trong chat, với cùng loại thẻ.

Ở bước xác minh hai bước, bot hiện thẻ mã, không bao giờ nhờ tiếp quản. Dán khóa thiết lập (để bot tạo được mọi mã sau này) hoặc mã bạn đang thấy. Một tin nhắn chỉ gồm mã 6 đến 8 chữ số, gửi khi thẻ mã đang mở hoặc khi bot đang đăng nhập, cũng được dùng làm câu trả lời, và chat hiện dấu chấm thay cho các chữ số. Mã dùng một lần bị xóa khi lượt chạy kết thúc.

Mã mà trang web gửi qua email khi đăng ký cũng hoạt động như vậy: bot tìm trong hộp thư riêng của nó, Gmail hoặc Outlook bạn đã kết nối (một lượt tìm theo người gửi đó, kể từ khi lượt chạy bắt đầu) và chat, và chỉ nhận lại một chỗ giữ chỗ. Casama chỉ gõ mã vào đúng trang đã gửi nó (cùng tên miền, như `sitegpt.ai` cho `app.sitegpt.ai`), một lần, trong lượt chạy đó.

Casama hỗ trợ mã theo thời gian: SHA-1, SHA-256 hoặc SHA-512, 6 đến 8 chữ số, chu kỳ từ 10 đến 300 giây.

## Trình quản lý mật khẩu

Bot có thể đăng nhập bằng thông tin đăng nhập từ 1Password hoặc Bitwarden. Bot không bao giờ thấy mật khẩu.

1. Mở **Cài đặt** → **Cài đặt không gian làm việc** → **Trình quản lý mật khẩu**.
2. Chạm **Kết nối trình quản lý mật khẩu** và chọn một trình:
   - **1Password**: **Địa chỉ máy chủ Connect** của bạn và **Connect token** của một tài khoản dịch vụ.
   - **Bitwarden**: **Địa chỉ bw serve** của bạn và **Access token** tùy chọn. Cách này dùng Vault Management API của Bitwarden cho các collection của tổ chức bạn.
3. Chọn **Chỉ mình tôi** hoặc, nếu là quản trị viên, **Cho toàn không gian làm việc**.
4. Trong **Các két bot được phép dùng**, đánh dấu các két hoặc collection. Không có gì dùng được cho đến khi bạn làm bước này.

Casama kiểm tra token trước khi lưu, và không bao giờ hiển thị lại.

Cách bot dùng thông tin đăng nhập:

- Bot liệt kê thông tin đăng nhập theo tên, kèm các trang web của từng thông tin đăng nhập và việc nó có mã dùng một lần hay không.
- Bot viết `{{login:Name:username}}`, `{{login:Name:password}}` hoặc `{{login:Name:otp}}` vào `browser.fill`.
- Casama chỉ điền giá trị khi trang đang ở một trong các trang web của chính thông tin đăng nhập đó hoặc tên miền con của chúng. Ở bất kỳ nơi nào khác, Casama từ chối và nêu các trang web của thông tin đăng nhập đó.
- Giá trị đã điền được xóa khỏi đầu ra.

Trình quản lý mật khẩu **Chỉ mình tôi** chỉ hoạt động trong các lượt chạy thay mặt bạn, như chat của bạn và quy trình của bạn.

## Dịch vụ dữ liệu trả phí

Bot có thể mua từng lệnh gọi tới API dữ liệu trả phí (địa điểm, email, SEO và nhiều hơn nữa) qua danh mục của Treg.

1. Mở **Cài đặt** → **Khóa mô hình** (**Khóa dịch vụ** trên Casama Cloud) → **Thêm khóa**.
2. Chọn **Treg** làm **Nhà cung cấp** và dán khóa Treg của bạn.

Bot tìm trong danh mục, và mỗi kết quả hiện giá. Với mức tự chủ mặc định, việc mua một lệnh gọi sẽ hỏi trước, với tên dịch vụ và giá trên thẻ phê duyệt, như "với giá $0.0040 mỗi lệnh gọi". Treg tính phí trực tiếp vào tài khoản của bạn, Casama không cộng thêm, và mỗi lệnh gọi hiện trong [Mức dùng](/guide/usage). Một lệnh gọi không thể tốn nhiều hơn đáng kể so với giá đã duyệt, và lệnh gọi thất bại không bị tính phí.

## Plugin

Plugin gói kỹ năng và công cụ MCP trong một lần cài từ GitHub. Mở **Hồ sơ bot** → **Plugin** để thêm. Máy chủ của plugin chạy trên máy tính của bot, không bao giờ trên máy chủ của Casama. Để tự xây dựng, xem [Xây dựng plugin](/develop/plugins).

## Giới hạn

- Kết nối Composio và Pipedream tuân theo tài liệu API công khai của các nhà cung cấp và chưa được kiểm tra với tài khoản thật.
- Kết nối Treg tuân theo hướng dẫn công khai của Treg và chưa được kiểm tra với tài khoản thật. Chưa hỗ trợ mua lệnh gọi dữ liệu bằng tín dụng Casama Cloud.
- Ứng dụng từ Kho mẫu không thể dùng đăng nhập Google, client đăng nhập do chủ máy chủ đăng ký, hay Composio. Những ứng dụng đó được tích hợp sẵn.
- Mỗi không gian làm việc chứa tối đa 25 máy chủ được thêm từ chat. Gỡ một máy chủ để thêm máy chủ khác.
- Máy chủ được đề xuất trong chat mà đăng nhập qua trình duyệt phải cho phép ứng dụng mới tự đăng ký (hầu hết đều cho phép). Máy chủ không cho phép thì kết nối bằng khóa.
- Chưa hỗ trợ Bitwarden Secrets Manager. Hãy dùng bí mật có tên cho các bí mật dạng khóa-giá trị.
- Trong ứng dụng, mỗi bí mật dùng được cho mọi bot trong không gian làm việc. Chỉ có thể giới hạn bí mật cho một số bot qua API.

## Liên quan

- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Máy tính của bạn](/guide/companion)
- [Các bot làm việc cùng nhau](/guide/bots-together)
- [Xây dựng plugin](/develop/plugins)
- [Quyền riêng tư và dữ liệu](/guide/privacy)
