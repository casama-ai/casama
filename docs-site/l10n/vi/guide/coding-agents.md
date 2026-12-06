# Coding agent

Bot có thể giao một tác vụ lập trình cho một coding agent chuyên dụng (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, hoặc [agent do bạn tự thêm](#add-your-own-agent)) rồi báo lại kèm bản tóm tắt, các tệp đã thay đổi và, với cloud agent, liên kết pull request. Hãy dùng tính năng này khi tác vụ là công việc phần mềm thực sự, như sửa lỗi trên toàn bộ một kho mã, và bạn muốn coding agent làm thay vì các công cụ chung của bot.

## Agent chạy ở đâu

Bạn chọn nơi chạy bằng cách nói với bot ("dùng Claude Code trên máy tính của tôi để..."). Có ba nơi. Việc này không phụ thuộc vào **Làm việc trên**, ngoại trừ khi chọn **Chỉ máy tính của bot** thì coding agent trên máy tính của bạn sẽ không được dùng (xem [Bot làm việc ở đâu](/guide/companion#where-a-bot-works)):

| Ở đâu | Dùng gì | Khóa và đăng nhập | Agent |
| --- | --- | --- | --- |
| Máy tính của bạn | Máy của chính bạn qua [ứng dụng máy tính](/guide/companion) | Thông tin đăng nhập của chính bạn; không truyền khóa nào | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, agent của bạn |
| Máy tính của bot | [Máy tính](/guide/computers) trong sandbox của bot | Khóa API từ một bí mật có tên | Claude Code, Codex và Cursor |
| Đám mây | Cloud agent của Cursor, làm việc trên một kho GitHub | Bí mật `CURSOR_API_KEY` | Cursor |

## Dùng coding agent trên máy tính của bạn

Agent làm việc trong các thư mục chia sẻ của bạn bằng thông tin đăng nhập của bạn, và lớp phủ trên màn hình cho thấy agent đang làm việc.

1. Cài công cụ dòng lệnh của agent trên máy tính và đăng nhập: `claude`, `codex`, `cursor-agent`, `pi`, `t3` của T3 Code hoặc `kimi`.
2. Trong ứng dụng máy tính, mở **Cài đặt → Nâng cao → Dùng máy tính này cho bot**, cho phép bot trong **Bot được phép**, và chia sẻ thư mục dự án trong **Thư mục chia sẻ**.
3. Trong **Coding agent**, kiểm tra agent của bạn có trong danh sách. Nếu bạn thấy "Coding agent chạy dưới dạng câu lệnh nên cần bật Chạy lệnh.", hãy chạm **Bật**.
4. Nếu agent có nút **Cho phép** bên cạnh, hãy chạm một lần. Xem [Agent mới cần một lần Cho phép](#new-agents-need-one-allow).
5. Nhờ bot, ví dụ: "Dùng Claude Code trên máy tính của tôi để sửa các bài kiểm thử đang lỗi trong `~/code/app`."

Ứng dụng tìm agent trong `PATH` của bạn và trong các thư mục cài đặt thông thường, như `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` và `~/.npm-global/bin`.

### T3 Code

T3 Code chạy tác vụ dưới dạng một thread mới trong ứng dụng T3 Code, để bạn theo dõi và can thiệp ở đó. Hãy giữ T3 Code mở trong lúc bot làm việc. Tác vụ dùng mô hình và quyền mặc định của dự án trong T3 Code. Hãy nêu tên thư mục trong yêu cầu: nếu thư mục chưa thuộc dự án T3 Code nào, nó sẽ được thêm thành một dự án. Nếu T3 Code dừng lại để hỏi, bot sẽ báo cho bạn, và bạn trả lời trong thread đó.

### Kimi Code

Kimi Code chạy bằng `kimi -p <task> --output-format stream-json` với thông tin đăng nhập Kimi của chính bạn, chỉ trên máy tính của bạn. Nó sửa tệp và chạy lệnh mà không hỏi, giống Cursor và Pi, nên thư mục chia sẻ và quyền **Chạy lệnh** là thứ giới hạn nó. Nó cần một lần Cho phép trên mỗi máy tính.

### Agent mới cần một lần Cho phép

Danh sách coding agent của Casama lấy từ Kho mẫu có chữ ký ([định dạng](/develop/gallery-format#coding-agents)), nên agent mới có thể xuất hiện mà không cần cập nhật ứng dụng. Claude Code, Codex, Cursor, Pi và T3 Code chạy bất cứ khi nào **Chạy lệnh** đang bật. Mọi agent khác, như Kimi Code, còn cần một lần **Cho phép** trên mỗi máy tính trước khi bot dùng được ở đó: mở **Coding agent** và chạm **Cho phép** bên cạnh agent. Cho đến lúc đó, bot yêu cầu dùng agent sẽ được báo là cần nhờ bạn chạm Cho phép.

## Thêm agent của riêng bạn

Nếu bạn dùng một coding agent mà Casama không liệt kê, hãy thêm nó trong **Coding agent → Thêm tùy chỉnh**:

| Trường | Nhập gì |
| --- | --- |
| Tên | Tên bạn và bot dùng để gọi nó, ví dụ "Aider". |
| Tên câu lệnh | Chương trình, như `aider`. Chỉ tên, không bao giờ là đường dẫn. |
| Câu lệnh | Câu lệnh đầy đủ, với `{task}` ở chỗ đặt tác vụ, ví dụ `aider --message {task} --yes`. Casama tự đặt tác vụ trong dấu ngoặc kép. Mọi lệnh trong đó đều bắt đầu bằng tên câu lệnh. Bạn cũng có thể dùng `{folder}`, và `{result_file}` khi agent ghi câu trả lời vào một tệp. |
| Đọc câu trả lời | Phần cuối của đầu ra; một dòng JSON có trường `result`; một luồng các dòng JSON; một trường JSON do bạn đặt tên; hoặc ghi vào tệp. |
| Giới hạn thời gian | 1 đến 120 phút. Mặc định là 30. |

Chạm **Kiểm tra** trước khi lưu. Thao tác này yêu cầu agent trả lời đúng một từ pong trên máy tính này và hiển thị những gì nó in ra, để bạn kiểm tra câu lệnh và cài đặt đọc câu trả lời có hoạt động không.

Agent của riêng bạn được hiển thị với nhãn **Của bạn**. Chúng:

- chỉ chạy trên máy tính nơi bạn thêm chúng, và chỉ cho bạn;
- không ai khác trong không gian làm việc xem hay thay đổi được, kể cả quản trị viên;
- không cần Cho phép (vì bạn đã tự thêm), nhưng vẫn cần bật **Chạy lệnh**.

## Dùng coding agent trên máy tính của bot

Lần đầu tiên, bot cài công cụ dòng lệnh của agent trên máy tính của bot. Bot chỉ truyền khóa API cho đúng câu lệnh đó, và khóa được che khỏi đầu ra như mọi bí mật.

1. Mở **Cài đặt → Nâng cao → Bí mật** và thêm một bí mật mà bot được dùng, đặt tên theo agent:

   | Agent | Tên bí mật |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Nhờ bot, ví dụ: "Clone `https://github.com/example/app` và nhờ Codex thêm kiểm tra dữ liệu nhập cho biểu mẫu đăng ký."

Nếu thiếu bí mật, bot sẽ được báo cần thêm bí mật nào.

## Dùng cloud agent của Cursor

Cloud agent của Cursor làm việc trên một kho GitHub trong đám mây của Cursor và có thể mở pull request khi xong.

1. Thêm một bí mật tên `CURSOR_API_KEY` trong **Cài đặt → Nâng cao → Bí mật**.
2. Nhờ bot kèm URL của kho mã, ví dụ: "Nhờ một cloud agent của Cursor sửa issue 42 trong `https://github.com/example/app` và mở pull request."

## Bạn nhận lại gì

Đầu ra của agent được truyền vào dòng thời gian của lượt chạy trong lúc agent làm việc. Khi xong, bot nhận được:

- bản tóm tắt của agent (kết quả cuối cùng nếu agent có báo, nếu không thì phần cuối của đầu ra),
- các tệp đã thay đổi kể từ khi agent bắt đầu, lấy từ `git diff --stat`, bao gồm cả những gì agent đã commit,
- các tệp mới agent đã tạo mà chưa commit,
- nhánh agent đã làm việc, nếu có nêu tên,
- với cloud agent, liên kết pull request.

Hủy lượt chạy sẽ dừng agent, kể cả cloud agent. Trên máy tính, tiến trình của agent bị kết thúc, nên agent không tiếp tục làm việc sau khi bạn dừng lượt chạy.

## Các tùy chọn bot có thể đặt

| Tùy chọn | Ý nghĩa |
| --- | --- |
| Thư mục | Thư mục dự án. Trên máy tính của bạn, thư mục này phải nằm trong một thư mục chia sẻ. |
| Nhánh | Nhánh để làm việc. Nhánh đã có sẽ được checkout nguyên trạng; nhánh chưa có sẽ được tạo. Với Codex trên máy tính của bạn, các thay đổi của Codex sẽ được commit giúp lên nhánh này. |
| Kho mã | Chỉ với đám mây: URL của kho GitHub. Bắt buộc với cloud agent. |
| Mở pull request | Chỉ với đám mây: mở pull request khi xong. |
| Thời gian chờ tối đa | 1 đến 120 phút. Mặc định 30 phút trên máy tính và 60 phút trên đám mây. |

## Phê duyệt và an toàn

Giao một tác vụ lập trình là hành động rủi ro trung bình, và rủi ro cao khi có thể mở pull request, nên tuân theo cài đặt [mức tự chủ](/guide/autonomy) và phê duyệt của bot.

Mức độ mỗi agent được tự làm tùy thuộc vào nơi nó chạy:

- Trên máy tính của bạn, Claude Code chạy với `--permission-mode acceptEdits` và bật sandbox riêng, nên có thể sửa tệp và chạy lệnh (kiểm thử, git) mà không hỏi, trong khi sandbox giữ các thao tác ghi bên trong thư mục dự án. Codex chạy với `--sandbox workspace-write`, tương tự nhưng giữ `.git` ở chế độ chỉ đọc, nên Codex không thể commit. Khi có nêu tên nhánh, Casama commit các thay đổi của Codex lên nhánh đó khi Codex xong, chỉ những tệp Codex đã thay đổi; các tệp bạn đã thay đổi từ trước khi nó bắt đầu được giữ nguyên. Cursor chạy với `--force`, còn Pi chạy nguyên trạng: cả hai đều không giữ lệnh bên trong dự án, nên có thể chạy bất kỳ lệnh nào với quyền truy cập của người dùng của bạn. Thư mục chia sẻ và quyền **Chạy lệnh** của ứng dụng máy tính vẫn được áp dụng, và hành động rủi ro cao trên máy tính của bạn luôn hỏi.
- Trên máy tính của bot, Claude Code chạy với `--dangerously-skip-permissions` và Codex với `--dangerously-bypass-approvals-and-sandbox`, vì máy tính đó là một sandbox.

## Giới hạn

- Các lệnh thiết lập và lệnh git hỗ trợ quanh coding agent (như cài CLI hoặc kiểm tra `git diff`) hết thời gian chờ sau 2 phút. Bản thân lượt chạy coding agent dùng thời gian chờ 1–120 phút ở trên (mặc định 30 phút trên máy tính, 60 phút trên đám mây).
- Pi, T3 Code, Kimi Code và agent của riêng bạn chỉ chạy trên máy tính của bạn, với thông tin đăng nhập của bạn. Chưa thể thiết lập chúng trên máy tính của bot.
- Gemini CLI, OpenCode và Cline chưa có trong danh sách: chúng chưa vượt qua một lượt chạy thật.
- Cloud agent chỉ có Cursor. Các agent khác có thể được thêm khi họ công bố API để bắt đầu tác vụ.
- Codex trên máy tính của bot cần `OPENAI_API_KEY`; chưa hỗ trợ đăng nhập bằng gói ChatGPT ở đó.
- Chỉ cloud agent mới mở pull request. Trên máy tính, agent làm việc trên một nhánh, và bạn hoặc bot sẽ push nhánh đó.
- Hỗ trợ cloud agent của Cursor được xây dựng theo tài liệu công khai của Cursor và đã thử với một dịch vụ giả lập, chưa thử với chính Cursor.

## Liên quan

- [Máy tính của bạn](/guide/companion)
- [Máy tính](/guide/computers)
- [Mức tự chủ và phê duyệt](/guide/autonomy)
- [Dự án và bảng phiếu việc](/guide/projects)
- [Giới hạn](/guide/limits)
