# 組合包

組合包是一種 [外掛程式](./plugins.md)，帶來的不只是機器人的技能和工具：還有完整的機器人、例行任務、要連接的應用程式、工作區技能和風格，一次安裝就設定好。它仍是 GitHub 上的一個 Agent Plugins 1.0 資料夾。額外的部分放在 `com.casama/` 資料夾中，其他讀取這種格式的應用程式會忽略它，所以組合包在其他地方仍能當成一般外掛程式使用。

大家可以在精選庫的 **組合包** 專區找到組合包，或在 **精選庫 > 從連結新增組合包** 中貼上 GitHub 連結。在安裝任何東西之前，他們會看到每個機器人、技能、例行任務、應用程式和風格，可以取消勾選不想要的項目、回答組合包的問題，並查看它能存取什麼。Casama 會安裝他們預覽的那個 commit，分毫不差。

從範例 [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack) 開始，或建立骨架：

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## 資料夾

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

| 欄位 | 功能 |
|---|---|
| `format`、`version` | 一律為 `"casama.pack"` 和 `1`。較新的版本會被舊伺服器拒絕，而不會被誤讀 |
| `title` | 大家看到的名稱，最多 64 個字元。若未提供，則使用外掛程式的 `name` 轉成易讀形式（`stand-up-kit` → 「Stand up kit」）。外掛程式的 `name` 仍是組合包在更新時的識別 |
| `icon` | 專區使用的 Lucide 圖示名稱 |
| `summary` | 一行文字，最多 160 個字元 |
| `inputs` | 安裝時詢問的問題，最多 6 個，採用精選庫的格式（`text`、`number`、`time`、`choice`……）。角色設定、入門建議、例行任務指令和排程中的 `{{key}}` 會填入答案；`time` 答案還會提供 `{{key.hour}}` 和 `{{key.minute}}` |
| `needs.apps` | 最適合搭配組合包使用的內建或精選庫應用程式；安裝後會請使用者連接它們 |
| `includes` | 一起安裝的精選庫項目，最多 12 個（`skill`、`app`、`routine`、`bot`、`theme`、`scheme`、`wallpaper`、`plugin`），或以 `url` 和 `commit` 指定的另一個外掛程式 |
| `workspace_skills` | `skills/` 中要給整個工作區、而非單一機器人的技能。沒有任何機器人指定的技能也會給工作區 |
| `examples` | 最多 3 個可以問的問題，顯示在專區上 |

沒有對應問題的預留位置會讓組合包被拒絕；沒有被使用的問題則會產生警告。卡片檔案（`com.casama/cards/`）不會在安裝時填入：它們的 `{{result…}}` 繫結會在每次工具執行時以其結果填入（[為你的工具設計卡片](./plugins.md#cards-for-your-tools)）。

### 機器人

`com.casama/bots/<id>.json` 採用精選庫的機器人格式，再加上機器人從組合包取得的內容：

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

- `skills` 指定 `skills/` 底下的資料夾，`routines` 指定 `com.casama/routines/` 底下的檔案，`tools` 指定 `mcp.json` 中的伺服器。指定了工具的機器人會取得外掛程式的伺服器；若沒有任何機器人指定，組合包的每個機器人都會取得。
- `autonomy` 為 `ask_always` 或 `ask_risky`。組合包的機器人一開始絕不會是完全自主：`autonomous` 會被降為 `ask_risky` 並發出警告。
- `rules` 只能縮小機器人可做的範圍：`ask`（先詢問）或 `hand_off`（由人來做），依 `tool`、`group` 或 `category`（`send`、`pay`、`delete`、`publish`、`share`、`sign_in`）比對。允許類的規則會被略過。最多 20 條。
- `knowledge` 是機器人讀取的來源，最多 5 個：`website`（`https` 位址，`max_pages` 最多 200，預設 20）或 `github`（`github.com` 存放庫）。它們每天同步，會產生少許費用，所以預覽會計算頁數。

### 例行任務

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

例行任務會在列出它的機器人上執行；若沒有，則在使用者選擇的機器人上；再沒有，則在組合包的第一個機器人上。來自 Casama 未審查之組合包的例行任務，一開始是關閉的。

### 應用程式與風格

`com.casama/apps/<id>/app.json` 採用精選庫的應用程式格式，再加上 `name`。組合包的應用程式會以 `<pack>.<id>` 加入該工作區的應用程式清單。應用程式不能使用與其他主機通訊的內建或精選庫應用程式的名稱。

風格就是精選庫的主題、配色方案和桌布檔案，再加上 `name`。安裝後會在裝置上提供這些風格；它們絕不會自行變更任何人的外觀。

## 它能存取什麼

預覽和 `plugin-check` 會從檔案（而非作者的說法）推算出：

- 它是否執行程式碼，以及在多少個機器人的電腦上執行；
- 它的伺服器、應用程式和知識來源會連線的每一台主機；
- 它要求的機密和設定；
- 以預設答案計算，它的例行任務每週會排定多少次執行；
- 它的機器人會讀取多少個知識來源和頁面。

存取範圍擴大的更新（新的主機、機密或伺服器）在安裝前會再次詢問。

## 安裝、更新、移除

- **安裝** 會建立一般的機器人、技能、例行任務和連線。機器人會套用和你自己建立的機器人相同的限制和模型原則。工作區技能需要管理員；其他人安裝時會略過並附上說明。工作區的精選庫規則（**設定 > 精選庫**）同樣適用：目錄中的組合包依其外掛程式項目（`plugin/<id>`），連結依其存放庫（`repo/<owner>:<repo>`），檔案或分享連結依其名稱（`pack/<name>`）。需要管理員核准時，整個請求都會等待他們處理。
- **更新** 會顯示每個機器人、技能、例行任務、應用程式、風格和伺服器的差異。你編輯過的內容會保留你的版本，除非你選擇組合包的版本；較新版本移除的內容則會留給你。
- **移除** 會拿走組合包的工具和你沒有變更過的項目。除非你要求移除，否則機器人會保留，你編輯過的任何內容也會保留。

## 分享為組合包

任何人都能把機器人做成組合包：在 App 中使用 **分享為組合包**、`casama packs export` 或 `POST /v1/orgs/{id}/packs/export`。它會寫入機器人的角色設定、技能（連同其檔案）、排程的例行任務、它們使用的應用程式（只有名稱，絕不包含登入資訊）、它們的外掛程式（以連結和 commit 表示），以及這台裝置的風格（選用）。記憶、聊天、檔案和機密絕不會放進去。分享前，每個檔案都會被掃描，檢查是否有看起來像金鑰的內容，以及工作區自己的機密值。

分享連結（`POST /v1/orgs/{id}/packs/share`）對任何已登入的人有效 30 天，可以提前終止或檢舉。

## 檢查

```sh
npx @casama/plugin-check my-kit --strict
```

它會列出組合包的機器人、技能、例行任務、應用程式、風格、規則、問題和存取範圍，若有任何 Casama 會拒絕的內容就會失敗。`casama init` 產生的 GitHub workflow 會在每次推送時執行相同的檢查。

## API

| | |
|---|---|
| `POST /v1/packs/preview` | 組合包會帶來什麼：提供 `url`（和 `commit`）、`gallery_id`、`share_token` 或 `files` |
| `POST /v1/packs` | 安裝：相同的來源，再加上 `skip`、`inputs`、`secrets`、`settings`、`bot_id`、`routines_on`。201 表示已安裝，202 表示等待管理員處理 |
| `GET /v1/packs?org_id=` | 已安裝的組合包，附上每個項目以及你是否編輯過 |
| `GET`/`POST /v1/packs/{id}/update` | 以差異比較顯示較新版本；用 `commit`、`take_theirs`、`confirm_reach` 套用 |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | 移除 |
| `POST /v1/orgs/{id}/packs/export`、`.../share` | 分享為組合包 |
| `GET`/`DELETE /v1/pack-shares/{token}` | 分享連結的預覽；終止它 |
| `GET /v1/gallery/packs` | 組合包專區 |

另外還有：[CLI](./cli.md) 中的 `casama packs preview|install|list|update|remove|export`、[TypeScript 用戶端](./typescript.md) 中的 `client.packs`、[Dart SDK](./sdk.md) 中的 `client.packs`，以及透過 MCP 使用的 `list_packs`、`preview_pack` 和 `install_pack`。

## 限制

5 個機器人、30 個技能、20 個例行任務、12 個應用程式、12 個風格、12 個 includes、6 個問題、20 條規則，以及每個機器人 5 個知識來源；外掛程式的限制（400 個檔案、10 MB）適用於整個資料夾。
