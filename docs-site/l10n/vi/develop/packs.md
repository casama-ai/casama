# Bộ gói

Bộ gói là một [plugin](./plugins.md) mang lại nhiều hơn kỹ năng và công cụ của bot: cả bot, quy trình, ứng dụng để kết nối, kỹ năng cho không gian làm việc và diện mạo, thiết lập chỉ trong một lần cài. Nó vẫn là một thư mục Agent Plugins 1.0 trên GitHub. Các phần bổ sung nằm trong thư mục `com.casama/` mà các ứng dụng khác đọc định dạng này sẽ bỏ qua, nên bộ gói vẫn hoạt động như một plugin bình thường ở nơi khác.

Mọi người tìm bộ gói trên kệ **Bộ gói** trong Kho mẫu, hoặc dán liên kết GitHub vào **Kho mẫu > Thêm bộ gói từ liên kết**. Trước khi cài bất cứ thứ gì, họ thấy mọi bot, kỹ năng, quy trình, ứng dụng và diện mạo, có thể bỏ chọn những gì không muốn, trả lời câu hỏi của bộ gói và xem bộ gói truy cập được những gì. Casama cài đúng commit mà họ đã xem trước.

Bắt đầu từ ví dụ, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), hoặc tạo khung:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Thư mục

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Trường | Chức năng |
|---|---|
| `format`, `version` | Luôn là `"casama.pack"` và `1`. Phiên bản mới hơn sẽ bị máy chủ cũ từ chối, chứ không bị đọc sai |
| `title` | Tên mọi người nhìn thấy, tối đa 64 ký tự. Nếu không có, dùng `name` của plugin ở dạng dễ đọc (`stand-up-kit` → "Stand up kit"). `name` của plugin vẫn là định danh của bộ gói khi cập nhật |
| `icon` | Tên icon Lucide cho kệ |
| `summary` | Một dòng, tối đa 160 ký tự |
| `inputs` | Tối đa 6 câu hỏi được hỏi khi cài, theo định dạng của Kho mẫu (`text`, `number`, `time`, `choice`...). `{{key}}` trong hình mẫu, gợi ý mở đầu, hướng dẫn và lịch của quy trình được điền bằng câu trả lời; câu trả lời `time` còn cho `{{key.hour}}` và `{{key.minute}}` |
| `needs.apps` | Ứng dụng có sẵn hoặc từ Kho mẫu mà bộ gói làm việc tốt nhất cùng; mọi người được nhắc kết nối chúng sau khi cài |
| `includes` | Tối đa 12 mục Kho mẫu được cài kèm (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), hoặc một plugin khác theo `url` và `commit` |
| `workspace_skills` | Các kỹ năng trong `skills/` được cấp cho cả không gian làm việc thay vì một bot. Kỹ năng không bot nào nhắc tới cũng được cấp cho không gian làm việc |
| `examples` | Tối đa 3 câu hỏi gợi ý, hiển thị trên kệ |

Placeholder không có câu hỏi tương ứng sẽ khiến bộ gói bị từ chối; câu hỏi không được dùng ở đâu chỉ là cảnh báo. Tệp thẻ (`com.casama/cards/`) không được điền khi cài: các binding `{{result…}}` của chúng được điền từ kết quả của công cụ mỗi lần công cụ chạy ([Thẻ cho công cụ của bạn](./plugins.md#cards-for-your-tools)).

### Bot

`com.casama/bots/<id>.json` là định dạng bot của Kho mẫu cộng với những gì bot nhận từ bộ gói:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` chỉ tên các thư mục trong `skills/`, `routines` chỉ tên các tệp trong `com.casama/routines/`, và `tools` chỉ tên các máy chủ trong `mcp.json`. Bot nào chỉ tên công cụ sẽ nhận các máy chủ của plugin; khi không bot nào chỉ tên, mọi bot của bộ gói đều nhận.
- `autonomy` là `ask_always` hoặc `ask_risky`. Bot của bộ gói không bao giờ bắt đầu ở chế độ tự chủ hoàn toàn: `autonomous` bị hạ xuống `ask_risky` kèm cảnh báo.
- `rules` chỉ thu hẹp những gì bot được làm: `ask` (hỏi trước) hoặc `hand_off` (một người làm), khớp theo `tool`, `group` hoặc `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Quy tắc cho phép sẽ bị bỏ qua. Tối đa 20.
- `knowledge` là tối đa 5 nguồn bot đọc: `website` (địa chỉ `https`, `max_pages` tối đa 200, mặc định 20) hoặc `github` (một repo trên `github.com`). Chúng được đồng bộ hằng ngày, tốn một ít chi phí, nên bản xem trước có đếm số trang.

### Quy trình

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Quy trình chạy trên bot liệt kê nó, nếu không thì trên bot người dùng chọn, nếu không nữa thì trên bot đầu tiên của bộ gói. Quy trình từ bộ gói mà Casama chưa duyệt sẽ bắt đầu ở trạng thái tắt.

### Ứng dụng và diện mạo

`com.casama/apps/<id>/app.json` là định dạng ứng dụng của Kho mẫu cộng thêm `name`. Ứng dụng của bộ gói được thêm vào danh sách ứng dụng của không gian làm việc đó dưới tên `<pack>.<id>`. Ứng dụng không được dùng tên của ứng dụng có sẵn hoặc ứng dụng trong Kho mẫu mà làm việc với một host khác.

Diện mạo là các tệp diện mạo, bảng màu và hình nền của Kho mẫu cộng thêm `name`. Chúng được đề xuất trên thiết bị sau khi cài; chúng không bao giờ tự thay đổi diện mạo của bất kỳ ai.

## Bộ gói truy cập được những gì

Bản xem trước và `plugin-check` xác định dựa trên các tệp chứ không dựa vào lời của tác giả:

- có chạy mã không, và trên máy tính của bao nhiêu bot;
- mọi host mà máy chủ, ứng dụng và nguồn kiến thức của nó giao tiếp;
- các bí mật và cài đặt nó yêu cầu;
- số lượt chạy theo lịch mỗi tuần mà các quy trình của nó tạo ra, với câu trả lời mặc định;
- số nguồn kiến thức và số trang mà bot của nó đọc.

Bản cập nhật truy cập rộng hơn (host, bí mật hoặc máy chủ mới) sẽ hỏi lại trước khi cài.

## Cài đặt, cập nhật, gỡ bỏ

- **Cài bộ gói** tạo ra bot, kỹ năng, quy trình và kết nối thông thường. Bot tuân theo cùng giới hạn và chính sách mô hình như bot bạn tự tạo. Kỹ năng cho không gian làm việc cần quản trị viên; với người khác, chúng bị bỏ qua kèm ghi chú. Các quy tắc Kho mẫu của không gian làm việc (**Cài đặt > Kho mẫu**) được áp dụng: bộ gói từ danh mục theo mục plugin của nó (`plugin/<id>`), liên kết theo repo (`repo/<owner>:<repo>`), tệp hoặc liên kết chia sẻ theo tên (`pack/<name>`). Khi cần quản trị viên phê duyệt, cả yêu cầu sẽ chờ họ.
- **Cập nhật** hiển thị diff của mọi bot, kỹ năng, quy trình, ứng dụng, diện mạo và máy chủ. Những gì bạn đã sửa vẫn được giữ, trừ khi bạn chọn phiên bản của bộ gói; những gì phiên bản mới đã bỏ vẫn để lại cho bạn.
- **Gỡ bỏ** lấy đi các công cụ của bộ gói và các mục bạn chưa thay đổi. Bot vẫn được giữ trừ khi bạn yêu cầu xóa, và mọi thứ bạn đã sửa cũng vậy.

## Chia sẻ thành bộ gói

Ai cũng có thể biến bot thành bộ gói: **Chia sẻ thành bộ gói** trong ứng dụng, `casama packs export`, hoặc `POST /v1/orgs/{id}/packs/export`. Thao tác này ghi hình mẫu, kỹ năng (kèm tệp), quy trình theo lịch, các ứng dụng mà bot dùng (theo tên, không bao giờ kèm thông tin đăng nhập), plugin (theo liên kết và commit) và, tùy chọn, diện mạo của thiết bị này. Ký ức, cuộc trò chuyện, tệp và bí mật không bao giờ được đưa vào. Trước khi chia sẻ, mọi tệp đều được quét tìm những thứ trông giống khóa và giá trị bí mật của chính không gian làm việc.

Liên kết chia sẻ (`POST /v1/orgs/{id}/packs/share`) dùng được trong 30 ngày với bất kỳ ai đã đăng nhập, và có thể kết thúc sớm hoặc bị báo cáo.

## Kiểm tra

```sh
npx @casama/plugin-check my-kit --strict
```

Lệnh in ra bot, kỹ năng, quy trình, ứng dụng, diện mạo, quy tắc, câu hỏi và phạm vi truy cập của bộ gói, và thất bại với bất cứ thứ gì Casama sẽ từ chối. GitHub workflow từ `casama init` chạy cùng bước kiểm tra này ở mỗi lần push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Những gì bộ gói mang lại: truyền `url` (và `commit`), `gallery_id`, `share_token` hoặc `files` |
| `POST /v1/packs` | Cài đặt: cùng nguồn cộng với `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 là đã cài, 202 là đang chờ quản trị viên |
| `GET /v1/packs?org_id=` | Các bộ gói đã cài, kèm từng mục và việc bạn đã sửa nó hay chưa |
| `GET`/`POST /v1/packs/{id}/update` | Phiên bản mới hơn dưới dạng diff; áp dụng bằng `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Gỡ bỏ |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Chia sẻ thành bộ gói |
| `GET`/`DELETE /v1/pack-shares/{token}` | Xem trước liên kết chia sẻ; kết thúc liên kết |
| `GET /v1/gallery/packs` | Kệ Bộ gói |

Ngoài ra: `casama packs preview|install|list|update|remove|export` trong [CLI](./cli.md), `client.packs` trong [client TypeScript](./typescript.md), `client.packs` trong [Dart SDK](./sdk.md), và `list_packs`, `preview_pack` và `install_pack` qua MCP.

## Giới hạn

5 bot, 30 kỹ năng, 20 quy trình, 12 ứng dụng, 12 diện mạo, 12 mục includes, 6 câu hỏi, 20 quy tắc và 5 nguồn kiến thức cho mỗi bot; giới hạn của plugin (400 tệp, 10 MB) áp dụng cho cả thư mục.
