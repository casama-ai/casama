# Bot và mô hình

Bot là một đồng đội AI có hướng dẫn, mô hình, trí nhớ, kỹ năng, quy trình và máy tính riêng. Hãy tạo một bot cho mỗi loại việc bạn giao, như trợ lý hộp thư, người nghiên cứu hay lập trình viên, và cấp cho mỗi bot mô hình cùng giới hạn phù hợp với công việc.

<ReelStrip :ids="['g6', 'g6b']" />

## Bot có những gì

| Thành phần | Là gì |
| --- | --- |
| Tên và ảnh | Ảnh riêng, linh vật đám mây hoặc chữ cái đầu, hiển thị trên thanh bên, trên mọi câu trả lời, trong cuộc gọi, trong tiện ích và trên đồng hồ. |
| Hướng dẫn | Hướng dẫn cố định (system prompt của bot): vai trò, cách làm việc, phong cách và giới hạn. |
| Mô hình | Một khóa mô hình từ không gian làm việc của bạn cùng một mã mô hình. Bot cũng có thể có các mô hình dự phòng và một mô hình rẻ hơn cho các bước nội bộ. Trên Casama Cloud, Casama chọn mô hình và bạn không cần khóa. |
| Mức tự chủ | Bot hỏi trước khi hành động thường xuyên đến đâu. Xem [Mức tự chủ và phê duyệt](/guide/autonomy). |
| Ngân sách | Mức trần chi phí cho mỗi lượt chạy và mỗi ngày. Xem [Ngân sách và giới hạn lượt chạy](#budgets-and-run-limits). |
| Máy tính | Nơi bot chạy lệnh, duyệt web và lưu tệp. Xem [Máy tính](/guide/computers). |
| Trí nhớ, kỹ năng, quy trình | Những gì bot ghi nhớ, các hướng dẫn bot có thể tải, và việc bot tự làm sau này. |

## Tạo bot

Trên Casama Cloud, bot chạy trên các mô hình của chính Casama, nên không cần thiết lập gì trước. Trên máy chủ tự lưu trữ, bạn cần một khóa mô hình; nếu không gian làm việc chưa có, bảng **Bot mới** sẽ hiển thị biểu mẫu thêm khóa ngay tại chỗ.

1. Trên thanh bên, chọn **Thêm** (nút **+**), rồi **Bot mới**.
2. Trong **Hình mẫu**, chạm vào một lựa chọn nhanh, hoặc **Xem tất cả** để xem mọi hình mẫu (xem [Hình mẫu và bot mẫu](#personas-and-starter-bots)). Để ở **Trống** nếu muốn bắt đầu từ đầu. Thẻ dưới các lựa chọn hiển thị hình mẫu và chứa **Hướng dẫn** của nó; hãy sửa tùy ý.
3. Trong **Tên và biểu tượng**, nhập **Tên bot** và chọn **Ảnh đại diện** (ảnh của riêng bạn), một linh vật đám mây hoặc **Chữ cái đầu**. Nếu bạn để trống tên, bot sẽ tên là Chief.
4. Chỉ với tự lưu trữ: khóa mô hình và mô hình mà Casama chọn cho bạn nằm trong **Nâng cao**. Đổi ở đó nếu bạn muốn.
5. Chọn **Tạo**. Chat của bot sẽ mở, sẵn sàng cho tin nhắn đầu tiên của bạn.

Bot mới bắt đầu với mức tự chủ **Hỏi với thao tác rủi ro** (trừ khi hình mẫu đặt mức khác), hiển thị với mọi người trong không gian làm việc, và có ngân sách $1 mỗi lượt chạy và $10 mỗi ngày.

Từ CLI, `casama bot create` nhận các lựa chọn tương tự cùng vài lựa chọn ứng dụng không hiển thị:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Bỏ `--model` để dùng mô hình mặc định của máy chủ cho nhà cung cấp của khóa. Xem [CLI](/develop/cli) để biết mọi cờ.

## Thêm khóa mô hình

Trên máy chủ tự lưu trữ, bot suy nghĩ bằng khóa nhà cung cấp mô hình của riêng bạn. Khóa thuộc về một không gian làm việc, được lưu dưới dạng mã hóa, và không bao giờ hiển thị lại sau khi bạn lưu.

Trên Casama Cloud, màn hình này có tên **Mô hình** (hoặc **Khóa dịch vụ** khi tắt nhà cung cấp mô hình riêng). Trong **Bên vận hành bot của bạn**, quản trị viên không gian làm việc có thể giữ **Casama** (đi kèm gói của bạn, dùng [tín dụng](/guide/usage#credits) của không gian làm việc) hoặc chuyển mặc định của không gian làm việc sang **Nhà cung cấp riêng của bạn** để bot chạy bằng khóa API của bạn mà không tốn tín dụng. Từng bot có thể theo mặc định của không gian làm việc, ở lại với Casama, hoặc dùng một khóa cụ thể.

1. Vào **Cài đặt** → **Khóa mô hình** (**Mô hình** trên Casama Cloud).
2. Trong **Thêm khóa**, chọn **Nhà cung cấp**, đặt **Nhãn** cho khóa và dán **Khóa API**. Với máy chủ của riêng bạn, nhập thêm **URL cơ sở**, ví dụ `http://localhost:11434/v1`.
3. Chọn **Thêm khóa**.
4. Để kiểm tra, mở menu **Thêm** của khóa và chọn **Kiểm tra khóa**. Casama thực hiện một lệnh gọi một token và hiển thị **Khóa hoạt động** kèm mô hình và thời gian đã mất.

Mỗi khóa hiển thị **Đang hoạt động**, **Đang lỗi** hoặc **Chưa kiểm tra**. **Gỡ bỏ** xóa một khóa; các bot dùng khóa đó sẽ ngừng hoạt động cho đến khi bạn cấp khóa khác.

Những nhà cung cấp sau có thể chạy bot:

| Nhà cung cấp | Ghi chú |
| --- | --- |
| OpenRouter | Khuyên dùng. Một khóa truy cập được mô hình của nhiều nhà cung cấp. |
| OpenAI | Khóa OpenAI đầu tiên cũng cấp embedding cho không gian làm việc để tìm kiếm trí nhớ và kiến thức. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Máy chủ tương thích OpenAI | Ollama, LM Studio, vLLM hoặc bất kỳ máy chủ nào có API kiểu OpenAI. Cần **URL cơ sở**. Các lệnh gọi được ghi vào Mức sử dụng với giá $0. Xem [Mô hình cục bộ](#local-models). |
| ChatGPT | Gói ChatGPT của bạn, kết nối bằng cách đăng nhập thay vì dùng khóa. Xem bên dưới. |

Cùng màn hình đó cũng nhận các khóa cho bot thêm khả năng nhưng không chạy được bot: Brave Search, Tavily, Parallel và Serper (tìm kiếm web; khóa của bạn được thử trước, rồi đến tính năng tìm kiếm của máy chủ), Treg (dữ liệu trả phí), cùng Google Maps và Mapbox (thời gian di chuyển). Hình ảnh chạy bằng khóa OpenRouter, video, đọc to và đọc chính tả cũng vậy. Khóa Google AI chỉ dùng cho cuộc gọi trực tiếp.

Từ CLI: `casama credential add --provider openrouter --label Default`.

## Mô hình cục bộ

Mô hình trên máy tính hoặc mạng của riêng bạn (Ollama, LM Studio, vLLM) chạy bot miễn phí, trên máy chủ tự lưu trữ. Thêm nó dưới dạng **Máy chủ tương thích OpenAI** với URL cơ sở, ví dụ `http://127.0.0.1:11434/v1` cho Ollama trên cùng máy.

- **Hình ảnh:** các mô hình mở đọc được hình ảnh được nhận diện theo tên (Gemma 3 và 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral và các mô hình khác), nên hình ảnh bạn gửi sẽ đến được chúng. Đánh dấu mô hình khác trên khóa của nó: `casama credential set <id> --vision-model my-model`.
- **Tìm kiếm trí nhớ:** tải một mô hình embedding và khai báo tên nó trên khóa, khi đó tìm kiếm trí nhớ và kiến thức sẽ khớp theo nghĩa ngay trên máy của bạn: `ollama pull embeddinggemma`, rồi `casama credential set <id> --embedding-model embeddinggemma`. Không có mô hình này, tìm kiếm chỉ khớp theo từ.
- **Những gì vẫn cần internet hoặc khóa khác:** trang web và tìm kiếm, ứng dụng đám mây, ứng dụng chat, thông báo đẩy tới điện thoại, tạo hình ảnh và video, đọc to và đọc chính tả (khóa OpenRouter), và cuộc gọi trực tiếp (khóa Google AI).
- **Tốc độ:** mỗi câu trả lời gửi kèm hướng dẫn và công cụ của bot, vài nghìn token. Trên máy tính xách tay, mô hình 12B mất một phút hoặc hơn cho mỗi câu trả lời.

## Kết nối gói ChatGPT

Với gói ChatGPT đủ điều kiện, bạn có thể chạy bot bằng gói đó thay vì khóa API. Các lệnh gọi mô hình của bot sẽ tính vào giới hạn của gói, và chỉ bạn mới dùng được.

1. Mở ứng dụng máy tính (macOS, Windows hoặc Linux).
2. Vào **Cài đặt** → **Khóa mô hình** và chọn **Tiếp tục với ChatGPT**.
3. Đăng nhập ChatGPT trong trình duyệt và cho phép dùng gói. Khóa sẽ hiện với tên **Gói ChatGPT**.

Từ CLI, hãy chạy `casama credential chatgpt`. Điện thoại và ứng dụng web không thể bắt đầu đăng nhập, vì OpenAI chỉ quay lại một địa chỉ trên cùng máy tính; chúng sẽ hướng bạn sang ứng dụng máy tính hoặc CLI.

Cách gói ChatGPT hoạt động trong Casama:

- **Chỉ bạn mới dùng được.** Một lượt chạy chỉ dùng gói của bạn khi nó hành động cho bạn: tin nhắn bạn gửi, quy trình bạn tạo, hoặc công việc bắt đầu từ những thứ đó. Trong lượt chạy của bất kỳ ai khác, bot sẽ chuyển sang mô hình tiếp theo, hoặc lượt chạy thất bại với thông báo rằng gói này không phải của họ.
- **Giới hạn gói.** Khi bạn chạm giới hạn của gói, lượt chạy dừng lại. Để tiếp tục bằng mô hình tiếp theo của bot (có thể tốn tiền), bật **Dùng mô hình tiếp theo của bot khi chạm giới hạn gói** trong menu của khóa. Chat sẽ hiện "Đã chuyển sang mô hình tiếp theo" khi điều đó xảy ra.
- **Chi phí.** Mức sử dụng gói được ghi vào Mức sử dụng với giá $0.
- **Trạng thái.** Khóa hiển thị **Đã kết nối**, **Đang tắt dùng gói** (bạn đã đăng nhập nhưng chưa cho phép dùng gói) hoặc **Đăng nhập lại** (đăng nhập đã ngừng hoạt động; dùng **Kết nối lại** từ ứng dụng máy tính).
- **Quản lý mức sử dụng** mở phần cài đặt ChatGPT của bạn. **Gỡ bỏ** cũng thu hồi đăng nhập.
- Gói này không cung cấp embedding. Nếu không có khóa API OpenAI (hoặc khóa tương thích OpenAI có mô hình embedding được đặt qua API), tìm kiếm trí nhớ và kiến thức chỉ dùng khớp toàn văn, trừ khi máy chủ có khóa OpenRouter dùng chung.

Máy chủ tự lưu trữ mặc định cho phép đăng nhập ChatGPT; máy chủ bật tính năng thanh toán thì không. Quản trị viên máy chủ điều khiển việc này bằng `CHATGPT_SIGN_IN` (xem [Cấu hình](/self-hosting/configuration)).

## Chọn mô hình

Trên máy chủ tự lưu trữ, trường **Mô hình** mở **Chọn mô hình**, một danh sách có thể tìm kiếm gồm các mô hình mà khóa đã chọn dùng được. Casama Cloud không hiển thị trường mô hình nào.

- Các mô hình **Đề xuất** đứng đầu, rồi đến **Tất cả mô hình**.
- Danh sách được lấy trực tiếp từ nhà cung cấp: danh mục của OpenRouter; danh sách mô hình của OpenAI, xAI, Anthropic và Google; hoặc `<base URL>/models` trên máy chủ tương thích OpenAI. Mô hình embedding, hình ảnh, âm thanh và batch bị loại ra. Danh sách được lưu đệm trong 10 phút.
- Nếu không kết nối được nhà cung cấp, bạn sẽ thấy "Đang hiển thị mô hình gợi ý" kèm lý do.
- Bạn luôn có thể nhập bất kỳ mã mô hình nào và chọn **Dùng "…"**.

Để đổi mô hình của bot sau này, mở hồ sơ của bot và đổi **Khóa mô hình** hoặc **Mô hình**, rồi chọn **Lưu thay đổi**.

### Mô hình mặc định

Ở bất cứ đâu Casama gợi ý mô hình, nó dùng:

| Khóa | Mô hình mặc định | Mã mô hình |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Các nhà cung cấp khác không có mặc định, nên bạn tự chọn mô hình. Casama không bao giờ thay thế mô hình bạn đã chọn. Quản trị viên máy chủ có thể đổi các gợi ý bằng `DEFAULT_MODEL_OPENROUTER` và `DEFAULT_MODEL_OPENAI`.

Các mặc định có sẵn này chạy ở mức suy luận **medium** trừ khi bot đặt mức khác. Qua API, mỗi lựa chọn mô hình nhận một `reasoning_effort` tùy chọn: `none`, `low`, `medium`, `high`, `xhigh` hoặc `max`.

### Mô hình dự phòng và mô hình rẻ

Mỗi bot có một mô hình chính, tối đa năm mô hình dự phòng theo thứ tự, và một mô hình rẻ tùy chọn.

- **Mô hình dự phòng** tiếp quản khi lệnh gọi mô hình thất bại với lỗi đáng thử lại (giới hạn tốc độ, lỗi nhà cung cấp, hoặc không có phản hồi trong 60 giây) trước khi câu trả lời bắt đầu.
- **Mô hình rẻ** xử lý các bước nội bộ: trích xuất trí nhớ, tóm tắt cuộc trò chuyện và đặt tiêu đề. Nếu không có, Casama dùng mô hình nhỏ của cùng nhà cung cấp, với mô hình chính làm dự phòng: DeepSeek V4.1 Flash 1017 trên OpenRouter, GPT-6 Luna trên OpenAI, Claude Haiku 5.5 trên Anthropic và Gemini 3.5 Flash-Lite trên Google. Các nhà cung cấp khác dùng mô hình chính.

Đặt mô hình dự phòng và mô hình rẻ bằng `casama bot create` hoặc API (`model_policy`).

## Hình mẫu và bot mẫu

Hình mẫu điền sẵn tên, linh vật và hướng dẫn của bot chỉ với một lần chạm. Bạn có thể sửa tất cả trước và sau khi tạo bot. Một số hình mẫu còn mang theo kỹ năng hoặc quy trình.

1. Trong bảng **Bot mới**, chạm một lựa chọn nhanh trong **Hình mẫu**, hoặc **Xem tất cả**.
2. Trong **Chọn hình mẫu**, tìm kiếm hoặc duyệt theo nhóm, và chọn **Xem trước** để đọc **Hướng dẫn** của hình mẫu và những gì nên **Thử hỏi**.
3. Chọn **Dùng …**.

Để thay hướng dẫn của một bot có sẵn, mở hồ sơ của bot và chọn **Tải hình mẫu**. Chỉ hướng dẫn thay đổi; kỹ năng và quy trình giữ nguyên.

| Nhóm | Hình mẫu |
| --- | --- |
| Công việc | Trợ lý cá nhân (Casama), Trợ lý, Tóm tắt tin (quy trình tóm tắt buổi sáng), Hỗ trợ khách hàng, Bán hàng, Sản phẩm, Vận hành (quy trình kiểm tra tình trạng mỗi giờ), Phân loại hộp thư (quy trình hộp thư sáng các ngày trong tuần), Tìm khách hàng tiềm năng, Sàng lọc tuyển dụng, Điều phối viên |
| Nghiên cứu | Nhà nghiên cứu (kỹ năng research-report), Nhà phân tích, Gia sư |
| Xây dựng | Lập trình viên (kỹ năng code-change), QA, Nhà thiết kế, Phân loại lỗi |
| Sáng tạo | Người viết, Marketer, Mạng xã hội (quy trình kế hoạch nội dung hằng tuần), Phiên dịch |
| Cuộc sống | Du lịch, Ngân sách, Huấn luyện viên, Đầu bếp, Đối soát chi phí |

**Trợ lý cá nhân** luôn đứng đầu ở mọi nơi: đó chính là Casama, trợ lý tất cả trong một cho email và lịch, nghiên cứu, việc vặt, kế hoạch và những thứ cần làm ra, và bot được tạo từ hình mẫu này tên là Casama. Mỗi hình mẫu khác điền một tên người riêng, như Anna cho Trợ lý hay Rome cho Du lịch, và không có hai hình mẫu nào của Casama trùng tên.

Điều phối viên lên kế hoạch cho những việc lớn hơn, chia nhỏ thành phiếu việc và giao cho các bot khác. Xem [Bot làm việc cùng nhau](/guide/bots-together).

Nhiều hình mẫu khác đến từ [Kho mẫu mở](https://gallery.casama.ai/#bot), như Bạn học và Sắp xếp nhà cửa, và hiển thị **Bởi** người đã tạo ra chúng. Hình mẫu mới xuất hiện mà không cần cập nhật ứng dụng. Bất kỳ ai cũng có thể đề xuất một hình mẫu bằng pull request tới [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); hình mẫu từ Kho mẫu sẽ hỏi trước khi hành động, ít nhất là trước những hành động rủi ro.

## Bot đầu tiên của bạn

Khi bạn đăng nhập lần đầu và chưa thuộc không gian làm việc nào, Casama trước tiên hỏi **Bot nên gọi bạn là gì?** Sau đó, Casama tạo một không gian làm việc mang tên bạn ("&lt;your name&gt;'s space") và một bot riêng tên Casama, rồi mở chat với bot đó. Bot bắt đầu với hướng dẫn của hình mẫu **Trợ lý cá nhân**, mà bạn có thể sửa như với mọi bot. Người tham gia bằng lời mời sẽ bỏ qua bước này. Để tạo hoặc tham gia không gian làm việc và thêm khóa từng bước, hãy chọn **Thiết lập thủ công** trong lúc không gian đang được tạo.

Chat mở ra trống, giống như với một bot mới: "Chào Casama đi.", các ô **Kết nối ứng dụng**, và vài yêu cầu gợi ý để bạn chạm vào. Chat này là cuộc trò chuyện [Chung](/guide/chat) của bot, nơi bản tóm tắt và gợi ý của bot cũng được gửi tới.

- Trên Casama Cloud, bot đã có sẵn mô hình. Trên máy chủ tự lưu trữ, bot dùng khóa đầu tiên có mô hình mặc định. Nếu chưa có khóa nào, hãy thêm trong **Cài đặt** → **Khóa mô hình** trước; nếu không, tin nhắn đầu tiên của bạn sẽ thất bại kèm nút **Thêm khóa mô hình**.
- Bot đầu tiên bắt đầu với [tin chủ động](/guide/routines#check-ins) được bật, để bot có thể liên hệ khi có việc cần bạn.
- Chạy [buổi phỏng vấn thiết lập](#the-setup-interview) bất cứ khi nào bạn muốn để bot tự đề xuất hướng dẫn, quy trình và kết nối cho mình.

## Buổi phỏng vấn thiết lập

Buổi phỏng vấn thiết lập gồm vài câu hỏi nhanh, sau đó bot đề xuất hướng dẫn, quy trình và các tài khoản cần kết nối cho mình. Bot mới mở thẳng vào một chat trống, nên bạn cứ việc gõ; hãy chạy buổi phỏng vấn bất cứ khi nào bạn muốn.

1. Mở hồ sơ của bot và chọn **Chạy lại thiết lập** (trong **Nâng cao**).
2. Trả lời ba đến sáu câu hỏi trên các thẻ tương tác: công việc, cách bạn thích văn bản được viết, công cụ và tài khoản bot nên dùng, và lịch làm việc nếu có.
3. Xem lại đề xuất trên thẻ phê duyệt: hướng dẫn mới, tối đa năm mục ghi nhớ, tối đa năm quy trình (lên lịch theo múi giờ của bạn) và các kết nối cần thêm.
4. Phê duyệt đề xuất. Bot không thể đăng nhập tài khoản thay bạn, nên bot sẽ cho bạn biết cần kết nối những tài khoản nào.

Bạn có thể chạy bao nhiêu lần tùy thích. Bot do bot khác tạo ra cũng bắt đầu với bước thiết lập đang chờ.

::: tip
Đề xuất này có rủi ro cao, nên nó chờ bạn ở mức **Hỏi trước khi làm** và **Hỏi với thao tác rủi ro**. Bot đặt ở mức **Tự hành động** sẽ áp dụng mà không hỏi.
:::

## Hồ sơ bot

Mở chat của bot và chạm vào tên bot, hoặc chọn **Thêm** (nút **…**), rồi **Hồ sơ bot**. Đổi tên, biểu tượng, hướng dẫn, mô hình (chỉ với tự lưu trữ) hoặc mức tự chủ, rồi chọn **Lưu thay đổi**.

### Đặt ảnh cho bot

Bot có thể dùng bất kỳ ảnh nào: một tấm ảnh chụp, logo của nhóm bạn, một nhân vật bạn vẽ, hoặc ảnh Casama vẽ cho bot.

1. Trên hồ sơ của bot, chạm vào ảnh lớn ở trên cùng (có biểu tượng máy ảnh), hoặc chạm **Ảnh đại diện**, lựa chọn đầu tiên trong **Biểu tượng**.
2. Chọn **Chụp ảnh** (điện thoại), **Chọn ảnh**, **Dán ảnh** (khi có ảnh trong bộ nhớ tạm) hoặc **Tạo ảnh bằng AI**.
3. Di chuyển và thu phóng ảnh bên dưới khung. Kéo để di chuyển; chụm, cuộn hoặc dùng thanh trượt để thu phóng; chạm hai lần để phóng to vào một điểm. **Xoay** và **Lật đối xứng** nằm trên thanh công cụ, còn **Đặt lại** đưa ảnh về như cũ. Các bản xem trước nhỏ cho thấy ảnh trông thế nào trên thanh bên, ở chế độ sáng và tối, trong lúc bạn di chuyển.
4. Chọn **Xong**. Ảnh mới hiển thị ngay; **Hoàn tác** trong thông báo sẽ đưa ảnh cũ trở lại.

Thêm vài cách khác:

- **Kéo ảnh** từ màn hình nền thả vào ảnh của bot (Mac, Windows, Linux, ứng dụng web và iPad).
- **Dán**: chạm vào ảnh của bot, rồi nhấn Cmd+V (Ctrl+V trên Windows và Linux).
- **Từ chat hoặc Thư viện**: mở một ảnh và chọn **Dùng làm ảnh của Ada** (hoặc **Dùng làm ảnh của bot** để chọn bot).
- **Nhờ bot**: "dùng ảnh này làm ảnh của bạn" kèm một ảnh trong chat, hoặc "tự vẽ cho mình một ảnh mới". Bot chỉ làm việc này cho người quản lý nó, và "hoàn tác" sẽ quay lại như cũ.

Bảng này cũng liệt kê các ảnh **Gần đây** của bot (một lần chạm để đổi lại), **Cắt lại** (mở ảnh như trước khi cắt, ở đúng chỗ bạn đã để khung), và **Xóa ảnh**, quay về linh vật bot có trước đó, hoặc chữ cái đầu.

Ảnh có phần trong suốt, như logo, có thể nằm nhỏ hơn bên trong khung. Trong **Nền**, chọn **Không có** (không có ô nền, giống linh vật), màu riêng của bot, **Trắng** hoặc **Đen**.

**Tạo ảnh bằng AI** có các phong cách như **Casama Cloud** (linh vật đám mây mới), **3D dịu mắt**, **Màu nước**, **Biểu tượng phẳng**, **Nghệ thuật điểm ảnh**, **Vẽ nét** và **Ảnh chụp**. Mô tả nội dung ảnh, hoặc để trống và Casama sẽ tự suy ra từ tên và hướng dẫn của bot. Mỗi lần chạm vẽ hai ảnh; mỗi ảnh tốn cùng mức tín dụng hình ảnh như mọi ảnh Casama tạo, sau cùng một bước kiểm tra an toàn.

Màu của bot (trong chat, trong cuộc gọi, trong tiện ích) lấy từ ảnh của bot. Ảnh của bot ở lại trong không gian làm việc của nó: mẫu, bộ gói hoặc A2A card của bot sẽ dùng linh vật bot có trước đó. Tối đa 20 ảnh mới mỗi ngày cho mỗi bot.

Các ô ở trên cùng mở **Máy tính**, **Trí nhớ**, **Quy trình**, **Ứng dụng** (bot được dùng những tích hợp nào của không gian làm việc) và **Thư viện** (mọi thứ bot đã làm ra; xem [Thư viện](/guide/library)) của bot. Bên dưới là:

| Mục | Chức năng |
| --- | --- |
| **Thư mục** | Nhóm các bot trên thanh bên. |
| **Chia sẻ** | Ai có thể chat, chỉnh sửa hoặc quản lý bot. Xem [Mẫu, chia sẻ và nhập](/guide/sharing). |
| **Máy tính** | Bot dùng máy tính nào. **Tự động** nghĩa là máy tính riêng của bot nếu có, nếu không thì máy tính nhóm. |
| **Giọng nói** | Giọng đọc to của bot và các công cụ bot có trong cuộc gọi. Xem [Giọng nói và cuộc gọi](/guide/voice). |
| **Kiến thức** | Tài liệu bot có thể tìm kiếm và trích dẫn. Xem [Trí nhớ và kiến thức](/guide/memory). |
| **Tin chủ động**, **Thông báo từ bot này** | Bản tóm tắt sáng và gợi ý của bot, cùng giờ yên lặng của bot. |

Trong **Nâng cao**:

| Mục | Chức năng |
| --- | --- |
| **Quy tắc hành động**, **Trình theo dõi** | Những gì bot được làm mà không hỏi, và những gì bot theo dõi. |
| **Plugin** | Kỹ năng và công cụ từ các gói plugin. Xem [Plugin](/develop/plugins). |
| **Ứng dụng chat**, **Bot liên kết**, **Xuất bản thành Agent A2A** | Ứng dụng chat bên ngoài, bot của người liên hệ đáng tin và agent bên ngoài. |
| **Chia sẻ làm mẫu** | Một tệp hoặc liên kết kèm hướng dẫn, kỹ năng và quy trình của bot. |
| **Hoạt động** | Mọi lượt chạy, từng bước một. |
| **Bản phát lại** | Các bước đã ghi lại mà bot chạy không cần suy nghĩ. Xem [Dạy bằng cách làm mẫu](/guide/teach#replays). |
| **Lịch sử cài đặt** | Mọi thay đổi với cài đặt của bot và người thực hiện, kèm **Khôi phục các cài đặt này**. |
| **Chạy lại thiết lập** | Bắt đầu một buổi phỏng vấn thiết lập mới. |

Ở dưới cùng:

| Mục | Chức năng |
| --- | --- |
| **Xóa tất cả cuộc trò chuyện** | Xóa mọi cuộc chat với bot mà bạn được phép xóa. Chat nhóm và chat bot đang làm việc vẫn được giữ, cùng với ký ức, bản ghi mức sử dụng và những gì bot đã làm ra. Xem [Xóa chat](/guide/chat#delete-a-chat). |
| **Lưu trữ bot** | Gỡ bot khỏi thanh bên và ngừng chạy bot. Chat và lịch sử của bot được giữ lại; khôi phục bot từ **Thêm** → **Bot đã lưu trữ**. |

## Ngân sách và giới hạn lượt chạy

Mỗi lượt chạy được kiểm tra theo giới hạn khi bắt đầu và trước mỗi bước của mô hình. Lượt chạy chạm giới hạn sẽ dừng, báo lỗi kèm thông báo rõ ràng, và giữ lại mọi thứ đã làm đến lúc đó.

| Giới hạn | Mặc định | Mã lỗi |
| --- | --- | --- |
| Chi phí của một lượt chạy | $1 | `budget_exceeded` |
| Chi phí mỗi ngày của một bot (UTC) | $10 | `daily_budget_exceeded` |
| Hạn mức chi phí hằng tháng của không gian làm việc | Không có | `quota_exceeded` |
| Số bước mô hình trong một lượt chạy | Theo gói (Miễn phí 40, Plus 60, Pro 100, Max 150; 100 khi tự lưu trữ) | `max_steps_exceeded` |
| Thời gian cho một lượt chạy | 30 phút | `wall_time_exceeded` |
| Chưa đặt mô hình | | `no_model_configured` |

Với các gói Casama Cloud, lượt chạy cũng có thể dừng với `out_of_credits` hoặc `computer_hours_exceeded`. Xem [Mức sử dụng, ngân sách và gói](/guide/usage) để biết về hạn mức và chi tiêu.

Khi một lượt chạy trong chat hết số bước hoặc hết thời gian, bot không im lặng: bot trả lời thêm một lần, không dùng công cụ, cho biết đã làm được gì, điều gì cản trở và bot đề xuất gì.

Thời gian chờ bạn (phê duyệt, bí mật hoặc tiếp quản) không tính vào 30 phút. Vì việc kiểm tra diễn ra giữa các bước, một bước có thể khiến lượt chạy vượt mức trần một chút. Chi phí hôm nay của bot hiển thị trên thẻ của bot trong danh sách bot.

## Cách bot tải công cụ

Bot có nhiều tích hợp có thể có hàng trăm công cụ. Gửi mọi định nghĩa trong mỗi lệnh gọi sẽ tốn token, nên khi bot có hơn 30 công cụ, bot bắt đầu với các công cụ cốt lõi (trí nhớ, kỹ năng, tác vụ, thông báo, thẻ và thiết lập) cùng một chỉ mục một dòng cho các nhóm công cụ khác. Bot tải một nhóm khi cần và giữ nhóm đó cho đến hết lượt chạy.

Bạn có thể thấy việc này như một bước trong chat. Không có gì khác thay đổi: bot vẫn dùng được mọi công cụ được phép. Quản trị viên máy chủ có thể đổi ngưỡng bằng `LAZY_TOOLS_THRESHOLD` (`0` để tắt).

## Bot tự thay đổi thiết lập của mình

Nhờ bot thêm một khả năng mới và bot thường có thể tự thiết lập. Bất cứ điều gì giúp bot vươn xa hơn đều luôn hiển thị thẻ phê duyệt cho bạn trước, bất kể mức tự chủ hay quy tắc. Bất cứ điều gì chỉ khiến bot cẩn thận hơn hoặc yên lặng hơn sẽ diễn ra ngay.

| Bot có thể | Cách bot hỏi |
| --- | --- |
| Thêm máy chủ MCP cho chính mình: máy chủ từ xa theo địa chỉ https, hoặc máy chủ chạy trên máy tính của bot bằng lệnh như `npx -y some-mcp-server` | Luôn hỏi |
| Đề xuất một ứng dụng chưa có sẵn, qua máy chủ MCP của ứng dụng đó (bot có thể tra cứu trong MCP registry công khai) | Hiển thị thẻ có nút **Kết nối**. Bạn đăng nhập hoặc dán khóa ở đó. Xem [Ứng dụng không có trong danh mục](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Bắt đầu dùng một kết nối của không gian làm việc, tùy chọn chỉ một số công cụ của kết nối đó | Luôn hỏi |
| Gợi ý một plugin | Hiển thị thẻ mở màn hình cài đặt của plugin, nơi bạn xem xét và nhập khóa nếu cần |
| Gợi ý diện mạo mới cho ứng dụng (diện mạo, màu sắc, phông chữ, sáng hoặc tối) | Hiển thị thẻ. **Áp dụng** đổi diện mạo chỉ trên thiết bị đó, kèm **Hoàn tác** |
| Thêm quy tắc hành động cho chính mình | **Hỏi tôi trước** và **Chuyển lại để tôi hoàn tất** có hiệu lực ngay. Quy tắc **Cứ thực hiện** luôn hỏi, và bot không bao giờ được cho phép thanh toán hay đăng nhập |
| Thêm trang web hoặc kho GitHub vào kiến thức của bot | Như mọi hành động rủi ro trung bình khác |
| Ngừng thông báo cho bạn, hoặc đặt giờ yên lặng riêng | Yên lặng hơn có hiệu lực ngay. Quay lại giờ thông thường của bạn thì phải hỏi |
| Gỡ máy chủ bot đã thêm, ngừng dùng một kết nối, xóa kiến thức của chính bot | Không bao giờ hỏi |

Khóa cho máy chủ được đưa vào dưới dạng `{{secret:NAME}}` từ **Cài đặt** → **Nâng cao** → **Bí mật**. Nếu bí mật chưa tồn tại, bot sẽ hỏi bạn trong chat trước, và bí mật phải được phép dùng với host của máy chủ đó. Công cụ mới có hiệu lực từ tin nhắn tiếp theo của bot.

Bot không thể thay đổi thanh toán, thành viên, khóa mã hóa, bí mật, chia sẻ, hay mức tự chủ và ngân sách của chính mình.

## Giới hạn

- Bot giữ bản sao riêng của khóa mà nó cấp cho máy chủ. Nếu sau này bạn đổi bí mật, hãy gỡ máy chủ và để bot thêm lại.
- Máy chủ mà bot chạy trên máy tính của mình chỉ nhận cài đặt thông thường, không nhận bí mật. Với máy chủ cần khóa, hãy dùng plugin.
- Ứng dụng không có trường nào cho ngân sách, mô hình dự phòng, mô hình rẻ hay mức suy luận. Hãy đặt chúng bằng `casama bot create` khi tạo bot, hoặc qua API. Bot cũng có thể đổi ngân sách của bot khác bằng công cụ `bots.update`, nhưng không bao giờ cao hơn ngân sách của chính mình.
- Đăng nhập ChatGPT chỉ hoạt động từ ứng dụng máy tính hoặc CLI. Casama Cloud cần OpenAI chấp thuận trước khi có thể cung cấp tính năng này.

## Liên quan

- [Chat với bot](/guide/chat)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Mức sử dụng, ngân sách và gói](/guide/usage)
- [Mẫu, chia sẻ và nhập](/guide/sharing)
- [CLI](/develop/cli)
