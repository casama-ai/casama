# Định dạng danh mục Kho mẫu

[Kho mẫu](https://gallery.casama.ai) là một thư mục gồm các mục mà bất kỳ ai cũng có thể thêm vào bằng pull request tới [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Một trình kiểm tra biến các thư mục thành vài tệp JSON mà máy chủ Casama, ứng dụng và Kho mẫu trên web đọc. Trang này mô tả các thư mục, mọi trường `item.json`, kiểm thử kỹ năng, bộ mẫu và các tệp trình kiểm tra ghi ra. Bất kỳ thư mục nào có cùng cấu trúc đều là danh mục hợp lệ, nên bạn có thể tự vận hành danh mục của mình.

## Thư mục

Mỗi mục là một thư mục mang tên theo id của nó (chữ thường, chữ số và dấu gạch ngang):

| Loại | Thư mục | Tệp nằm cạnh `item.json` | Giấy phép |
| --- | --- | --- | --- |
| Diện mạo | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Bảng màu | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Hình nền | `wallpapers/<id>/` | `wallpaper.json`, kèm ảnh của nó | CC0-1.0, CC-BY-4.0 |
| Kỹ năng | `skills/<id>/` | `SKILL.md`, mọi tệp nó dùng, `tests.json` tùy chọn | MIT, Apache-2.0 |
| Ứng dụng | `apps/<id>/` | `app.json`, `logo.svg` tùy chọn | CC0-1.0 |
| Bot mẫu | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 hoặc CC-BY-4.0 |
| Ý tưởng quy trình | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 hoặc CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Bộ bot mẫu | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Tài liệu cho từng loại (`theme.json`, `app.json`, `bot.json` và các tệp còn lại) được mô tả trong [README](https://github.com/stackwares/casama-gallery#readme) của danh mục.

### Ảnh bìa

Kỹ năng, bot mẫu, ý tưởng quy trình, plugin và bộ mẫu có thể kèm một ảnh bìa vẽ tay tùy chọn, `cover.webp`, đặt cạnh `item.json`. Ảnh phải là WebP thật, hình vuông, mỗi cạnh 256 đến 1024 px và tối đa 80 KB. Ảnh bìa chỉ để trình bày: nó nằm ngoài `files`, `sha256` và `size` của mục, nên thêm hay đổi ảnh bìa không bao giờ làm đổi mã băm của mục hay hiện thành bản cập nhật. Khi có ảnh bìa, bản ghi chỉ mục có thêm `cover` (ví dụ `"sets/founder-kit/cover.webp"`, tương đối với thư mục gốc của danh mục), và máy chủ đưa cho ứng dụng một URL tuyệt đối trên chính địa chỉ của danh mục. Ứng dụng hiển thị ảnh bìa trên thẻ Kho mẫu và trong các bộ chọn.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Trường | Cấu trúc | Quy tắc |
| --- | --- | --- |
| `name` | string | 1 đến 60 ký tự. |
| `author` | `{ name, url?, handle? }` | `name` tối đa 80 ký tự, `url` dạng https. `handle` (`[a-z0-9-]`, tối đa 39) gom các mục của tác giả vào một trang tác giả; nếu không có, các mục được gom theo slug của tên. |
| `license` | string | Một trong các giấy phép của loại tương ứng ở trên. |
| `tags` | string[] | Tối đa 8, mỗi tag dạng `[a-z0-9-]` tối đa 24 ký tự. |
| `category`, `icon` | string | Danh mục của kỹ năng trong danh mục (bắt buộc với kỹ năng) và tên một icon Lucide. |
| `featured` | boolean | Hiển thị dưới dạng mục được chọn. |
| `pick` | string | Tối đa 140 ký tự: vì sao mục được chọn. Chỉ dùng cùng `featured: true`. |
| `retired` | boolean | Ẩn khỏi danh sách; người đã thêm vẫn giữ được. |
| `replaced_by` | `{ type, id }` | Với mục đã ngừng, nên dùng gì thay thế. Mục đó phải tồn tại. |
| `version` | integer | Bắt đầu từ 1. Tăng lên khi mục thay đổi theo cách mà mọi người nên cập nhật. |
| `added` | `YYYY-MM-DD` | **Bắt buộc.** Ngày mục được đưa vào Kho mẫu. |
| `updated` | `YYYY-MM-DD` | Tùy chọn. Mặc định là ngày mới nhất trong changelog, nếu không thì là `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Mới nhất trước, phiên bản giảm dần, mục trên cùng bằng `version`. Bắt buộc khi `version` lớn hơn 1. `note` tối đa 160 ký tự. `breaking: true` khiến ứng dụng hỏi trước khi cập nhật. |
| `examples` | string[] | 1 đến 3 prompt, mỗi prompt tối đa 160 ký tự, để mọi người thử. Dành cho kỹ năng, ứng dụng và bot. |
| `access` | object | Những gì mục có thể chạm tới. Dành cho kỹ năng, ứng dụng, quy trình, bot và plugin. Xem bên dưới. |
| `needs` | `{ apps?, skills? }` | Những gì quy trình hoặc bot cần có trước. Xem bên dưới. |
| `inputs` | question[] | Tối đa 6 câu hỏi được hỏi khi thêm quy trình hoặc bot. Xem bên dưới. |
| `remix_of` | `{ type, id }` | Mục Kho mẫu mà mục này dựa trên. Mục đó phải tồn tại. |
| `min_app`, `min_server` | `x.y.z` | Phiên bản ứng dụng hoặc máy chủ thấp nhất có thể dùng mục. Ứng dụng cũ hơn sẽ ẩn mục; máy chủ cũ hơn sẽ bỏ qua mục. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Hiển thị ở hàng theo mùa trong khoảng các ngày này. Có thể vắt qua cuối năm (`12-01` đến `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` và `writes`: tối đa 8 cụm từ đơn giản, mỗi cụm tối đa 40 ký tự, viết cho người thêm mục ("files you share", "creates and edits Word files").
- `runs_code` và `computer`: mục có chạy mã không và có cần máy tính của bot không. Kỹ năng mang theo script (tệp `.py`, `.sh`, `.js` và tương tự) luôn có cả hai, và đặt `false` là lỗi.
- `credits`: `none`, `low`, `medium` hoặc `high`, ước lượng sơ bộ chi phí của một lượt chạy.

Khi bản cập nhật mở rộng `access` (thêm quyền đọc hoặc ghi mới, hoặc chạy mã khi trước đây không có), ứng dụng hiển thị khác biệt và hỏi trước khi cập nhật.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` là id ứng dụng trong Kho mẫu hoặc id ứng dụng có sẵn (`gmail`, `google_calendar`, `slack`, `github` và các ứng dụng khác). `skills` là id kỹ năng trong Kho mẫu. Cài mục cũng sẽ cài các kỹ năng đó, và hướng dẫn người dùng kết nối từng ứng dụng.

### inputs

Các câu hỏi được hỏi khi thêm quy trình hoặc bot. Mỗi câu trả lời điền vào `{{key}}` trong `instructions_md` của quy trình hoặc `persona` và `starters` của bot.

| Trường | Quy tắc |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, không trùng lặp. |
| `label` | 1 đến 60 ký tự. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24 giờ) hoặc `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Chỉ với `choice`: 2 đến 8 lựa chọn, mỗi lựa chọn tối đa 60 ký tự. |
| `default` | Bắt buộc, 1 đến 120 ký tự, phù hợp với kiểu. Biểu mẫu bắt đầu với giá trị này, và các máy chủ có trước tính năng inputs sẽ dùng nó. |
| `help` | Tùy chọn, tối đa 120 ký tự. |

Đầu vào `time` tên là `time` cũng có thể đặt lịch cho quy trình:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Mỗi placeholder cần một đầu vào, và mỗi đầu vào đều phải được dùng. Câu trả lời không được chứa `{` hoặc `}`.

## Kiểm thử kỹ năng

Thư mục kỹ năng có thể chứa `tests.json` với 1 đến 5 trường hợp:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` tối đa 500 ký tự và `expect`, tiêu chí chấm bằng lời thường, tối đa 300. Tệp này là một phần của kỹ năng như mọi tệp khác. Trong repo Casama, `node scripts/gallery-skill-tests.mts` chạy từng prompt với kỹ năng đã tải và nhờ một mô hình kiểm tra câu trả lời theo `expect` (cần `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` và `GALLERY_JUDGE_MODEL` chọn mô hình). Lệnh ghi ra `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Kỹ năng đạt kiểm thử ở phiên bản hiện tại sẽ có `tested: { version, date }` trong bản ghi, và ứng dụng hiển thị là **Đã duyệt**.

## Bộ mẫu

`sets/<id>/set.json` gom các mục mọi người thường thêm cùng nhau:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` tối đa 200 ký tự, `icon` là tên Lucide, và 2 đến 12 mục thuộc loại `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` hoặc `plugin`. Mỗi mục phải có trong Kho mẫu và chưa bị ngừng. `tags` của bộ (trong `item.json`) cũng là từ khóa khớp khi làm quen: bộ có tag trùng từ với điều ai đó nói họ muốn làm sẽ được gợi ý. Hãy cho mỗi bộ ít nhất ba tag.

## Danh sách

`lists/<id>.json` chứa nội dung mà Casama đọc thay cho bản có sẵn (D-372). Đây không phải là mục: không có thư mục hay `item.json`, chỉ có `name`, `version`, ngày `updated` và các trường của danh sách. Danh sách không đọc được, hoặc trường bị bỏ trống, sẽ quay về bản có sẵn, và văn bản từ Kho mẫu chỉ hiển thị trong ứng dụng bằng tiếng Anh.

| Tệp | Chứa |
| --- | --- |
| `search-words.json` | `words`: các từ bổ sung mà tìm kiếm Kho mẫu cũng khớp, `{ "email": ["mail", "inbox"] }`, tối đa 12 từ mỗi khóa. Được ứng dụng, `gallery.search` của bot và máy chủ MCP đọc. |
| `welcome.json` | `focus`: các lựa chọn của cuộc trò chuyện chào mừng theo id cố định (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), mỗi lựa chọn có `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), tối đa 4 `starters` (id bot) và 4 `apps`. |
| `starters.json` | Gợi ý cho màn hình trống: `library` (tối đa 9 mục gồm `id`, `label`, `prompt`, `icon` Lucide, `hue`), `tasks` và `support` (tối đa 6 mục gồm `id`, `text`). |
| `app-curation.json` | Các trường hiển thị chỉ cho ứng dụng có sẵn: `apps` (`id`, `name` tùy chọn, `description`, `color`, `featured`), `order`, và `starter_apps` (tối đa 8 id cho cuộc trò chuyện trống). Đăng nhập, phạm vi quyền và địa chỉ máy chủ vẫn nằm trong mã. |

Trình kiểm tra ghi chúng vào `lists.json` dưới dạng các bản ghi `{ type: "list", id, name, version, updated, document }`. Máy chủ chỉ đọc `lists.json` từ Kho mẫu chính, không bao giờ từ danh mục được thêm vào.

26 bot mẫu có sẵn trong Casama cũng nằm trong `bots/` dưới id riêng của chúng, và bản trong Kho mẫu được ưu tiên hơn bản có sẵn.

## Bộ gói

Bộ gói được liệt kê như mọi plugin: một mục `plugins/<id>/plugin.json` được ghim vào một commit đã duyệt. Khi thư mục tại commit đó có `com.casama/pack.json`, máy chủ hiển thị nó trên kệ **Bộ gói** cùng những gì bên trong (xác định từ thư mục, lưu bộ nhớ đệm theo commit), và các bộ mẫu xuất hiện trên cùng kệ. Cài một bộ gói từ danh mục được tính vào lượt dùng và phần thưởng của mục plugin. Xem [Bộ gói](/develop/packs) để biết định dạng.

## Các tệp trình kiểm tra ghi ra

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Tệp | Chứa |
| --- | --- |
| `index.json` | Diện mạo, bảng màu, hình nền và kỹ năng. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Các loại còn lại, mỗi loại một tệp. |
| `lists.json` | Các [danh sách](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Các prompt cho tin chủ động và thiết lập: `{ schema: 1, items: [{ id, version, text }] }` (xem [Prompt](#prompts)). |
| `prompts/versions.json` | Phiên bản của từng prompt và sha256 của văn bản; văn bản thay đổi sẽ nhận phiên bản kế tiếp. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` cho mọi tệp ở trên. `created` là ngày `updated` mới nhất trong danh mục. |
| `manifest.sig` | Được ghi trong CI bằng `node sign.mjs`, không bao giờ commit. |

`index.json` chỉ chứa bốn loại ban đầu, vì ứng dụng và máy chủ có trước các loại khác không đọc được chúng; mỗi loại mới có tệp riêng. Mọi tệp danh sách đều là `{ "schema": 1, "items": [...] }`, và mỗi bản ghi trông như sau:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Các trường chỉ xuất hiện khi mục có chúng: `category`, `icon`, `description`, `requires` (những gì một diện mạo cần từ ứng dụng), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` và `tested`. `document` là những gì thẻ hoặc bước cài đặt cần mà không phải gửi thêm yêu cầu; với quy trình hoặc bot có inputs, nó đã điền sẵn giá trị mặc định, còn `template` giữ các trường cùng placeholder. `sha256` bao trùm mọi tệp trong thư mục (đường dẫn đã sắp xếp, độ dài và byte), và các lượt cài sẽ kiểm tra nó.

## Coding agent

`coding-agents.json` là danh sách [coding agent](/guide/coding-agents) mà bot có thể dùng. Casama viết tệp này; pull request từ bên ngoài bị từ chối, và trình kiểm tra xác thực nhưng không bao giờ ghi lại nó. Máy chủ chỉ đọc tệp từ Kho mẫu chính, chỉ khi manifest đã ký bao trùm nó, và nếu không thì dùng danh sách có sẵn. Mục mà máy chủ không đọc được, hoặc có `min_server` mới hơn máy chủ, sẽ bị bỏ qua và mục có sẵn cùng id được giữ lại.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` có một mẫu cho mỗi nơi trong `where` (`my_computer`, `bot_computer`). Các placeholder duy nhất là `{task}`, `{folder}` và `{result_file}`, đứng thành từ riêng; máy chủ đặt giá trị của chúng trong dấu nháy. Mọi lệnh trong mẫu đều bắt đầu bằng `bin`; dấu nháy, `;`, `&&`, `||`, `|` và chuyển hướng như `2>&1` được phép, còn `$`, dấu backtick và các placeholder khác thì không.
- `result`: `json_result`, `marker` (kèm `{result_file}`), `json_field:<name>`, `stream_json` hoặc `tail`.
- Tùy chọn: `browser` (`claude` hoặc `codex`, các cờ của công cụ trình duyệt), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Các agent ngoài Claude Code, Codex, Cursor, Pi và T3 Code cần được Cho phép một lần trên mỗi máy tính.

## Prompt

`prompts/<id>.md` chứa văn bản mà bot làm theo cho tin chủ động và buổi phỏng vấn thiết lập (D-374). Máy chủ đọc `prompts.json` từ danh mục chính của nó mỗi 15 phút, không bao giờ từ nguồn bổ sung, và dùng bản có sẵn cho prompt nào bị thiếu hoặc không qua kiểm tra, nên một pull request đã duyệt sẽ thay đổi cách mọi bot làm việc mà không cần triển khai.

| Id | Dùng cho |
| --- | --- |
| `checkin.brief` | Bản tóm tắt buổi sáng. |
| `checkin.scan` | Các lượt quét tin chủ động. |
| `checkin.setup_scan` | Được thêm vào lượt quét đầu tiên sau khi thiết lập. |
| `checkin.reason.connection`, `checkin.reason.event` | Được thêm vào lượt quét do kết nối ứng dụng hoặc thay đổi từ ứng dụng khởi động. |
| `setup.guide` | Buổi phỏng vấn thiết lập. |

Những phần mà mã kiểm tra không nằm trong các tệp này và không được phép nằm ở đó: câu mở đầu của bản tóm tắt ("Write my morning brief for today."), của lượt quét ("Check-in scan."), các câu trả lời "Quiet day" và `NOTHING_NEW` và câu "You're all set." của phần tóm tắt thiết lập. Máy chủ thêm chúng quanh văn bản, và trình kiểm tra từ chối tệp có chứa chúng. Văn bản dài từ 20 đến 8000 ký tự.

`node check.mjs` gán phiên bản kế tiếp cho prompt đã thay đổi; `--check` thất bại khi `prompts.json` hoặc `versions.json` đã lỗi thời. Pull request thay đổi prompt sẽ chạy bài đánh giá prompt với một mô hình thật (`packages/evals/src/prompts.ts`, job `prompts` trong `.github/workflows/evals.yml`): bản tóm tắt ngày yên ả vẫn bắt đầu bằng "Quiet day", lượt quét trống vẫn trả lời `NOTHING_NEW`, và buổi phỏng vấn thiết lập vẫn mở đầu bằng một thẻ. Các bài này cũng chạy hằng đêm. Chạy bằng tay:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Ký

Máy chủ Casama kiểm tra `manifest.sig`, một chữ ký Ed25519 dạng base64 trên đúng các byte của `manifest.json`, bằng khóa công khai của danh mục, rồi kiểm tra từng tệp JSON nó đọc với mã băm trong manifest. Để ký danh mục của riêng bạn:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` là PEM PKCS8 hoặc seed thô 32 byte dạng base64; khóa công khai là 32 byte thô dạng base64. Giữ khóa riêng trong phần bí mật của CI, không bao giờ để trong repo.

## Liên quan

- [Định dạng mẫu bot](/develop/bot-templates)
- [Plugin](/develop/plugins)
- [Xây dựng cùng AI agent](/develop/agents): kỹ năng `casama-gallery` thêm mục giúp bạn
