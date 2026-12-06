# 精選庫目錄格式

[精選庫](https://gallery.casama.ai) 是一個由項目組成的資料夾，任何人都可以向 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) 提交 pull request 來新增項目。檢查工具會把這些資料夾轉成幾個 JSON 檔案，供 Casama 伺服器、App 和網頁版精選庫讀取。本頁說明資料夾結構、每個 `item.json` 欄位、技能測試、初始組合，以及檢查工具寫入的檔案。任何結構相同的資料夾都是有效的目錄，所以你也可以執行自己的目錄。

## 資料夾

每個項目都是一個以其 ID 命名的資料夾（小寫字母、數字和連字號）：

| 類型 | 資料夾 | 與 `item.json` 並列的檔案 | 授權 |
| --- | --- | --- | --- |
| 主題 | `themes/<id>/` | `theme.json` | CC0-1.0、CC-BY-4.0 |
| 配色方案 | `schemes/<id>/` | `scheme.json` | CC0-1.0、CC-BY-4.0 |
| 桌布 | `wallpapers/<id>/` | `wallpaper.json` 及其圖片 | CC0-1.0、CC-BY-4.0 |
| 技能 | `skills/<id>/` | `SKILL.md`、它使用的任何檔案，以及選用的 `tests.json` | MIT、Apache-2.0 |
| 應用程式 | `apps/<id>/` | `app.json`，以及選用的 `logo.svg` | CC0-1.0 |
| 初始機器人 | `bots/<id>/` | `bot.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| 例行任務點子 | `routines/<id>/` | `routine.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| 外掛程式 | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| 初始組合 | `sets/<id>/` | `set.json` | CC0-1.0、CC-BY-4.0 |

各類型的文件（`theme.json`、`app.json`、`bot.json` 等）請見目錄的 [README](https://github.com/stackwares/casama-gallery#readme)。

### 封面圖片

技能、初始機器人、例行任務點子、外掛程式和初始組合，可以在 `item.json` 旁放一張選用的手繪封面 `cover.webp`。它必須是真正的 WebP 圖片、正方形、邊長 256 到 1024 px，且最大 80 KB。封面僅供呈現：它不列入項目的 `files`、`sha256` 和 `size`，所以新增或變更封面絕不會改變項目的雜湊值，也不會顯示為更新。有封面時，索引紀錄會加上 `cover`（例如 `"sets/founder-kit/cover.webp"`，相對於目錄根目錄），伺服器會把目錄自身位址上的絕對網址交給 App。App 會在精選庫卡片和選擇器中顯示它。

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

| 欄位 | 格式 | 規則 |
| --- | --- | --- |
| `name` | 字串 | 1 到 60 個字元。 |
| `author` | `{ name, url?, handle? }` | `name` 最多 80 個字元，`url` 須為 https。`handle`（`[a-z0-9-]`，最多 39 個字元）會把作者的項目集中在同一個作者頁面；沒有它時，項目會依名稱產生的 slug 分組。 |
| `license` | 字串 | 上方所列該類型的授權之一。 |
| `tags` | string[] | 最多 8 個，每個為 `[a-z0-9-]`，最多 24 個字元。 |
| `category`、`icon` | 字串 | 技能的目錄分類（技能必填）和 Lucide 圖示名稱。 |
| `featured` | 布林值 | 以精選推薦顯示。 |
| `pick` | 字串 | 最多 140 個字元：推薦它的理由。僅限搭配 `featured: true`。 |
| `retired` | 布林值 | 從清單中隱藏；已加入的人仍可保留。 |
| `replaced_by` | `{ type, id }` | 已停用項目的替代品。必須存在。 |
| `version` | 整數 | 從 1 開始。當項目的變更值得讓大家更新時，就調高它。 |
| `added` | `YYYY-MM-DD` | **必填。** 加入精選庫的日期。 |
| `updated` | `YYYY-MM-DD` | 選填。預設為最新的更新紀錄日期，否則為 `added`。 |
| `changelog` | `[{ version, date, note, breaking? }]` | 最新的在前，版本號遞減，最上面一筆須等於 `version`。`version` 大於 1 後即為必填。`note` 最多 160 個字元。`breaking: true` 會讓 App 在更新前先詢問。 |
| `examples` | string[] | 1 到 3 個大家可以試試的提示，每個最多 160 個字元。適用於技能、應用程式和機器人。 |
| `access` | 物件 | 項目可以存取的範圍。適用於技能、應用程式、例行任務、機器人和外掛程式。請見下文。 |
| `needs` | `{ apps?, skills? }` | 例行任務或機器人需要先具備的東西。請見下文。 |
| `inputs` | question[] | 加入例行任務或機器人時詢問的問題，最多 6 個。請見下文。 |
| `remix_of` | `{ type, id }` | 它所依據的精選庫項目。必須存在。 |
| `min_app`、`min_server` | `x.y.z` | 可使用它的最低 App 或伺服器版本。較舊的 App 會隱藏它；較舊的伺服器會略過它。 |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | 在這段日期之間顯示於季節性列。可以跨年（`12-01` 到 `01-06`）。 |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` 和 `writes`：最多 8 個簡單的短語，每個最多 40 個字元，寫給要加入它的人看（「files you share」、「creates and edits Word files」）。
- `runs_code` 和 `computer`：是否執行程式碼，以及是否需要機器人的電腦。附帶指令碼（`.py`、`.sh`、`.js` 和類似檔案）的技能一律兩者皆為是，寫 `false` 會是錯誤。
- `credits`：`none`、`low`、`medium` 或 `high`，大致說明一次執行的花費。

當更新擴大了 `access`（新的讀取或寫入，或原本沒有程式碼卻新增了程式碼）時，App 會顯示差異並在更新前詢問。

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` 是精選庫應用程式 ID 或內建應用程式 ID（`gmail`、`google_calendar`、`slack`、`github` 等）。`skills` 是精選庫技能 ID。安裝項目時也會安裝這些技能，並引導使用者連接每個應用程式。

### inputs

加入例行任務或機器人時詢問的問題。每個答案會填入例行任務 `instructions_md` 或機器人 `persona` 和 `starters` 中的 `{{key}}`。

| 欄位 | 規則 |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`，不可重複。 |
| `label` | 1 到 60 個字元。 |
| `type` | `text`、`choice`、`time`（`HH:MM`，24 小時制）或 `timezone`（`Europe/Berlin`、`UTC`）。 |
| `options` | 僅限 `choice`：2 到 8 個選項，每個最多 60 個字元。 |
| `default` | 必填，1 到 120 個字元，須符合類型。表單會以它作為初始值，不支援 inputs 的舊伺服器也會使用它。 |
| `help` | 選填，最多 120 個字元。 |

名為 `time` 的 `time` 輸入也可以設定例行任務的排程：

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

每個預留位置都需要一個輸入，每個輸入也都必須被使用。答案不能包含 `{` 或 `}`。

## 技能測試

技能資料夾可以包含 `tests.json`，內含 1 到 5 個案例：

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

`prompt` 最多 500 個字元，`expect`（以白話寫成的評分標準）最多 300 個字元。這個檔案和其他檔案一樣是技能的一部分。在 Casama 存放庫中，`node scripts/gallery-skill-tests.mts` 會在載入技能的情況下執行每個提示，並讓模型依 `expect` 檢查答案（需要 `OPENROUTER_API_KEY`；`GALLERY_TEST_MODEL` 和 `GALLERY_JUDGE_MODEL` 用來選擇模型）。它會寫入 `tested.json`：

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

在目前版本通過測試的技能，其紀錄中會加上 `tested: { version, date }`，App 會將其顯示為 **已審查**。

## 初始組合

`sets/<id>/set.json` 會把大家常一起加入的項目打包在一起：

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

`description` 最多 200 個字元，`icon` 為 Lucide 名稱，以及 2 到 12 個類型為 `app`、`skill`、`routine`、`bot`、`theme`、`scheme`、`wallpaper` 或 `plugin` 的項目。每個項目都必須在精選庫中，且未停用。組合的 `tags`（在 `item.json` 中）也是它在新手引導中的比對字詞：如果組合的標籤和某人說想做的事有相同字詞，就會推薦這個組合。請為組合至少設定三個標籤。

## 清單

`lists/<id>.json` 存放 Casama 會讀取、用來取代其內建內容的資料（D-372）。它不是項目：沒有資料夾也沒有 `item.json`，只有 `name`、`version`、`updated` 日期和清單的欄位。無法讀取的清單或被省略的欄位會改用內建內容，而且精選庫的文字在 App 中只會以英文顯示。

| 檔案 | 內容 |
| --- | --- |
| `search-words.json` | `words`：精選庫搜尋時額外比對的字詞，`{ "email": ["mail", "inbox"] }`，每個鍵最多 12 個。由 App、機器人的 `gallery.search` 和 MCP 伺服器讀取。 |
| `welcome.json` | `focus`：歡迎聊天中依固定 ID 列出的選項（`email_calendar`、`work_projects`、`coding`、`research`、`sales`、`errands`、`health`、`other`），每個都有 `label`、`intro`、`first_task`（`label`、`placeholder`、`prefix`）、最多 4 個 `starters`（機器人 ID）和 4 個 `apps`。 |
| `starters.json` | 空白畫面的入門建議：`library`（最多 9 個，含 `id`、`label`、`prompt`、Lucide `icon`、`hue`）、`tasks` 和 `support`（最多 6 個，含 `id`、`text`）。 |
| `app-curation.json` | 僅限內建應用程式的顯示欄位：`apps`（`id`，以及選用的 `name`、`description`、`color`、`featured`）、`order` 和 `starter_apps`（空白聊天中最多 8 個 ID）。登入、權限範圍和伺服器位址仍保留在程式碼中。 |

檢查工具會把它們以 `{ type: "list", id, name, version, updated, document }` 紀錄寫入 `lists.json`。伺服器只會從主要精選庫讀取 `lists.json`，絕不會從額外加入的目錄讀取。

Casama 內建的 26 個初始機器人也以各自的 ID 存放在 `bots/` 中，且精選庫的版本優先於內建版本。

## 組合包

組合包和任何外掛程式一樣列出：一個固定在已審查 commit 的 `plugins/<id>/plugin.json` 項目。當該 commit 的資料夾中有 `com.casama/pack.json` 時，伺服器會將它顯示在 **組合包** 專區，並列出其內容（從資料夾推算，依 commit 快取），初始組合也會出現在同一個專區。安裝目錄中的組合包會計入該外掛程式項目的使用次數和獎勵。格式請參閱 [組合包](/develop/packs)。

## 檢查工具寫入的檔案

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| 檔案 | 內容 |
| --- | --- |
| `index.json` | 主題、配色方案、桌布和技能。 |
| `apps.json`、`bots.json`、`routines.json`、`plugins.json`、`sets.json` | 其他類型，每種一個檔案。 |
| `lists.json` | [清單](#lists)。 |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`。 |
| `prompts.json` | 主動訊息和設定用的提示：`{ schema: 1, items: [{ id, version, text }] }`（請參閱 [提示](#prompts)）。 |
| `prompts/versions.json` | 每個提示的版本及其文字的 sha256；文字變更後會取得下一個版本。 |
| `manifest.json` | 涵蓋上述所有檔案的 `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`。`created` 是目錄中最新的 `updated` 日期。 |
| `manifest.sig` | 由 CI 中的 `node sign.mjs` 寫入，絕不 commit。 |

`index.json` 永遠只包含最初的四種類型，因為在其他類型出現之前的 App 和伺服器無法讀取它們；每種新類型都有自己的檔案。每個清單檔案都是 `{ "schema": 1, "items": [...] }`，每筆紀錄如下：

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

欄位只有在項目具備時才會出現：`category`、`icon`、`description`、`requires`（風格需要 App 提供什麼）、`changelog`、`pick`、`examples`、`access`、`needs`、`inputs`、`remix_of`、`replaced_by`、`min_app`、`min_server`、`season` 和 `tested`。`document` 是卡片或安裝所需、不用再發出請求的內容；對於有 inputs 的例行任務或機器人，其中已填入預設值，而 `template` 則保留含預留位置的欄位。`sha256` 涵蓋資料夾中的每個檔案（排序後的路徑、長度和位元組），安裝時會檢查它。

## 程式碼 Agent

`coding-agents.json` 是機器人可以使用的 [程式碼 Agent](/guide/coding-agents) 清單。它由 Casama 撰寫；來自外部的 pull request 會被拒絕，檢查工具會驗證它但絕不改寫。伺服器只會從主要精選庫讀取它，且只在已簽署的 manifest 涵蓋它時才讀取，否則會使用內建清單。伺服器無法讀取的項目，或 `min_server` 比伺服器新的項目，會被略過，並保留內建清單中同 ID 的項目。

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

- `command` 為 `where` 中的每個地點（`my_computer`、`bot_computer`）各有一個範本。唯一的預留位置是 `{task}`、`{folder}` 和 `{result_file}`，且必須是完整的字詞；伺服器會為其值加上引號。範本中的每個指令都以 `bin` 開頭；允許使用引號、`;`、`&&`、`||`、`|` 以及像 `2>&1` 這樣的重新導向，但不允許 `$`、反引號和其他預留位置。
- `result`：`json_result`、`marker`（搭配 `{result_file}`）、`json_field:<name>`、`stream_json` 或 `tail`。
- 選用：`browser`（`claude` 或 `codex`，瀏覽器工具的旗標）、`commits_for_agent`、`needs_folder`、`install`、`key_name`、`hint`、`exit_messages`、`min_server`。
- 除了 Claude Code、Codex、Cursor、Pi 和 T3 Code 之外的 Agent，需要在每台電腦上允許一次。

## 提示

`prompts/<id>.md` 存放機器人在主動訊息和設定訪談時遵循的文字（D-374）。伺服器每 15 分鐘會從其主要目錄讀取 `prompts.json`，絕不從額外來源讀取，若有任何提示遺失或未通過檢查，就改用內建版本，所以經過審查的 pull request 不需部署就能改變每個機器人的行為。

| ID | 用途 |
| --- | --- |
| `checkin.brief` | 晨間簡報。 |
| `checkin.scan` | 主動訊息掃描。 |
| `checkin.setup_scan` | 加到設定完成後的第一次掃描。 |
| `checkin.reason.connection`、`checkin.reason.event` | 加到由應用程式連線或應用程式變更所啟動的掃描。 |
| `setup.guide` | 設定訪談。 |

程式碼會檢查的部分不在這些檔案中，也不能放在裡面：簡報的開頭句（「Write my morning brief for today.」）、掃描的開頭句（「Check-in scan.」）、「Quiet day」和 `NOTHING_NEW` 回覆，以及設定摘要的「You're all set.」。伺服器會把它們加在文字的前後，檢查工具也會拒絕包含它們的檔案。文字長度為 20 到 8000 個字元。

`node check.mjs` 會為變更過的提示指定下一個版本；當 `prompts.json` 或 `versions.json` 過時時，`--check` 會失敗。變更提示的 pull request 會以真正的模型執行提示評估（`packages/evals/src/prompts.ts`，即 `.github/workflows/evals.yml` 中的 `prompts` 工作）：平靜日的簡報仍以「Quiet day」開頭，空白的掃描仍回覆 `NOTHING_NEW`，設定訪談仍以卡片開場。它們每晚也會執行。手動執行：

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## 簽署

Casama 伺服器會用目錄的公開金鑰檢查 `manifest.sig`（針對 `manifest.json` 確切位元組的 base64 Ed25519 簽章），再依 manifest 中的雜湊值檢查它讀取的每個 JSON 檔案。若要簽署你自己的目錄：

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` 是 PKCS8 PEM，或 base64 編碼的 32 位元組原始種子；公開金鑰是 base64 編碼的 32 位元組原始資料。請將私密金鑰存放在 CI 的機密中，絕不要放進存放庫。

## 相關內容

- [機器人範本格式](/develop/bot-templates)
- [外掛程式](/develop/plugins)
- [用 AI Agent 開發](/develop/agents)：`casama-gallery` 技能會幫你新增項目
