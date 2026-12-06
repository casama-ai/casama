# 外掛程式

外掛程式一次安裝就能為機器人帶來新技能和新工具。Casama 讀取開放的 [Agent Plugins 1.0](https://agent-plugins.org) 格式，所以外掛程式就是 GitHub 上的一個資料夾，含有 `plugin.json`，還可選擇加入 `mcp.json`（工具伺服器）和 `skills/` 資料夾。為其他讀取此格式的應用程式所寫的外掛程式，在 Casama 中也能使用。

大家只要在機器人設定的 **外掛程式** 下貼上 GitHub 連結即可安裝外掛程式。在執行任何東西之前，他們會先看到它會新增什麼，而 Casama 會安裝他們檢視過的那個 commit，分毫不差。

外掛程式也可以為工作區帶來完整的機器人、例行任務、應用程式和風格：這就是 [組合包](./packs.md)，也就是同一個資料夾再加上 `com.casama/` 資料夾。

最快的起點是範例 [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin)：一個站立會議技能，加上一個使用一項機密的小型筆記伺服器。

## 外掛程式包含什麼

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` 必須是上方的 1.0.0 位址。其他版本會被拒絕。
- `name`：小寫字母、數字、點和連字號，最多 64 個字元，以字母或數字開頭和結尾，且不可包含 `--` 或 `..`。它在不同版本之間不能變更：名稱改變的更新會被拒絕。
- `version`、`description`、`homepage`、`repository` 和 `license` 是字串；`keywords` 是字串清單；`author` 只有 `name`、`email` 和 `url`。
- 其他頂層欄位會被忽略，並發出警告。應用程式專屬的設定請放在 `extensions` 底下。

### 技能

`skills/` 中每個含有 `SKILL.md` 的直接子資料夾都是一個技能，採用開放的 [Agent Skills](https://agentskills.io) 結構：

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`：小寫字母、數字、`-` 和 `_`，最多 63 個字元。請使用資料夾的名稱。
- `description` 為必填；Casama 會保留前 300 個字元。機器人在選擇技能時會看到它，所以請寫明何時該使用。
- 技能的其他檔案會跟著它放到機器人的電腦（`~/skills/<name>/`），並保留可執行位元。最多 60 個檔案，每個 1 MB，總計 5 MB，檔名由字母、數字、`.`、`_`、`-` 和 `/` 組成。
- 有問題的技能會被略過並發出警告；外掛程式的其餘部分仍會安裝。

### MCP 伺服器（mcp.json）

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

伺服器有兩種：

| 類型 | 執行位置 | 欄位 |
| --- | --- | --- |
| `stdio` | 在機器人的電腦內，由 Casama 啟動 | `command`、`args`、`env`、`cwd` |
| `streamable-http` 或 `sse` | 你自己的伺服器，由 Casama 呼叫 | `url`、`headers` |

`stdio` 伺服器的規則：

- `command` 是一個程式（`node`、`python3`），或外掛程式內以 `./` 開頭的路徑（`./bin/server`）。不能是 shell 指令列，也不能有空格。
- `${PLUGIN_ROOT}`（外掛程式檔案所在位置）和 `${PLUGIN_DATA}`（更新後仍會保留的資料夾）只會在 `args`、`env` 值和 `cwd` 中被替換。伺服器也會以 `PLUGIN_ROOT` 和 `PLUGIN_DATA` 環境變數取得它們；`env` 本身不能設定這兩個變數。
- `cwd` 必須位於外掛程式或其資料資料夾內。若未指定，伺服器會在 `PLUGIN_ROOT` 中啟動。

遠端伺服器的規則：

- `url` 使用 https（一般 http 只限 `localhost`、`127.x` 和 `::1`），且不可包含使用者名稱、密碼或 `#fragment`。
- 標頭名稱必須有效且不可重複。

含有其他欄位或違反規則的伺服器會被略過，並發出警告。有問題的 `mcp.json`（不是 JSON、`$schema` 不同、沒有 `mcpServers`，或有其他頂層欄位）只會停用外掛程式的伺服器；其技能仍會安裝。

## 機密

這個格式沒有宣告機密的方式，並且禁止把機密放在 `env` 或 `headers` 中。Casama 以自己的擴充欄位加入了這項功能：

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`：大寫字母、數字和 `_`，以字母開頭，最多 64 個字元。
- `server`：`mcp.json` 中某個伺服器的鍵。
- 對於 `stdio` 伺服器，`env` 指定值要放入的環境變數。對於遠端伺服器，`header` 指定標頭，`format`（選用，必須包含 `{{value}}`）則決定其格式。
- `description` 會顯示給安裝的人看（前 300 個字元）。請說明在哪裡取得這個值。
- 缺少有效 `name`、已知 `server`，或其伺服器所需之 `env` 或 `header` 的機密會被忽略，並發出警告。

安裝前，會要求安裝的人提供每一項機密。值會存放在 Casama 的保險庫中，絕不會放在外掛程式的設定裡，也絕不會顯示給模型，並會延續到更新後的版本。

## 設定

不屬於機密的值，例如資料夾名稱或地區，就是設定。它們與機密並列宣告，填入預設值，之後可在外掛程式頁面上編輯（或使用 `PATCH /v1/plugins/{id}/settings`），並存放在連線的設定中，而非保險庫：

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

規則與機密相同：`stdio` 伺服器使用 `env`，遠端伺服器使用 `header`（以及選用的 `format`）。最多 20 項設定；設定不能與機密同名，值為一行、最多 500 個字元。設定會延續到更新後的版本。

## 機器人的電腦

`stdio` 伺服器在機器人的沙箱 Linux 電腦內執行，絕不會在 Casama 的伺服器上執行。請針對這個環境撰寫：

- **Ubuntu 24.04**，附有 **Node.js 24**、**Python 3**（含 `pip` 和 `venv`）、bash、git、curl、jq 和 ripgrep，以及 Chromium 和 Playwright。其他任何東西都請放在外掛程式內一起提供。
- 以非特權使用者（`casama`）執行。主資料夾是唯一能持久保存且可寫入的位置，另外還有 `/tmp`。你的檔案位於 `~/.casama/plugins/<name>/`，資料位於 `~/.casama/plugin-data/<name>/`。
- **不會幫你安裝任何東西。** Casama 會複製外掛程式的檔案，但不會執行 `npm install` 或 `pip install`。請把伺服器打包成單一檔案（Node 可用 `esbuild --bundle --platform=node`），或將它需要的東西 commit 進去。`npx` 可以用，但首次啟動時會下載套件，而伺服器必須在 **30 秒** 內回應 `initialize`。
- **網路** 會經過 egress proxy，它會封鎖私人位址和雲端中繼資料位址。外掛程式的本機伺服器在設計上就無法連到私人網路。
- 電腦預設閒置 5 分鐘後會進入睡眠（可選擇 15、30 或 60 分鐘），閒置的伺服器會在 10 分鐘後停止；下次呼叫時 Casama 會再次啟動它。請將狀態保存在 `PLUGIN_DATA`，而不是記憶體中。
- 紀錄請寫到 stderr。stdout 是 MCP 通道（每行一則 JSON-RPC 訊息）。
- 請在 git 中將可執行檔標示為可執行（`git update-index --chmod=+x bin/server`），或用 `node` 或 `python3` 啟動它們。

## 在使用者自己的電腦上

當安裝外掛程式的人已配對 Casama 桌面 App 並開啟 **本機工具（MCP）**，且那台電腦在線上時，此人可以選擇在那裡執行外掛程式的 `stdio` 伺服器，而不是在機器人的電腦上執行（在 `POST /v1/plugins` 或 `POST /v1/packs` 上使用 `device_id`）。遠端伺服器不受影響。此時：

- Casama 會把套件複製到那台電腦上的 `~/.casama/plugins/<name>/`，資料則放在 `~/.casama/plugin-data/<name>/`；`${PLUGIN_ROOT}`、`${PLUGIN_DATA}` 和 `./` 路徑都會解析到那裡。這些資料夾位於使用者分享給機器人的資料夾之外，所以機器人無法編輯程式碼。
- 機密和設定會像在機器人電腦上一樣填入環境中。指令會在使用者的 macOS、Windows 或 Linux 上，以那裡已安裝的軟體執行，所以請說明你的伺服器需要什麼。
- 只有代表那個人進行的執行才能使用這些工具；在其他人的聊天中不會提供，機器人也會說明原因。電腦離線時，呼叫會如實告知。
- 只有那個人可以更新外掛程式或變更其設定；任何管理該機器人的人都可以移除它，移除時也會從那台電腦上移除。
- 外掛程式頁面會以電腦名稱顯示「執行於」。

## 工具與核准

Casama 會在安裝時列出每個伺服器的工具（它會啟動機器人的電腦來列出 `stdio` 工具），每次更新時也會再列一次。每個工具的風險取自其 MCP 註解：

| 註解 | 風險 |
| --- | --- |
| `readOnlyHint: true` | 低 |
| `destructiveHint: true` | 高 |
| 兩者皆無 | 中 |

機器人的自主程度設定決定哪些風險需要先經過某人核准（請參閱 [自主程度與核准](/guide/autonomy)），而且就像任何連線一樣，大家可以變更任何工具的風險。請誠實註解：不用詢問就能執行的唯讀工具，會讓外掛程式用起來很順手。

## 為你的工具設計卡片

工具的結果通常會透過機器人以文字傳達給使用者。外掛程式也可以改用卡片顯示：每個工具一個檔案 `com.casama/cards/<tool>.json`，指定 App 本來就會繪製的目錄中的一種卡片。沒有新的 widget、沒有 HTML，也沒有網頁檢視：卡片會以 App 自己的風格原生繪製。

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** 為必填，值為 `1`。較新的格式會被略過，所以較舊的 Casama 會顯示文字。
- **`card`** 是目錄中的一個元件，檔案的其餘部分則是它的欄位：`Details`、`Checklist`、`Event`、`Agenda`、`Schedule`、`Results`、`MessageList`、`Stats`、`Map`、`PersonPicker`、`MessageDraft`、即時卡片（`Weather`、`Quote`、`Watchlist`、`Currency`、`Score`、`Flight`、`Parcel` 等；由你的外掛程式填入的卡片會將你的外掛程式列為來源，Casama 不會重新整理它）、組合卡片（`Recipe`、`Summary`、`Media`、`Comparison`、`Status`、`Timeline` 等），或基本元件（`Text`、`Image`、`Video`……）。欄位與機器人的 `ui.show` 工具所接受的相同（列於 [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts)，也就是機器人用 `ui.catalog` 工具讀取的參考）。若要由多個基本元件組成版面，請改為提供 `"components": [ … ]`（扁平清單，其中一個為 `"id": "root"`）。
- **繫結。** `{{result.path}}` 會讀取工具的結果：其 MCP `structuredContent`，否則就是將其文字解析為 JSON。路徑為 `result.a.b` 或 `result.items[0].name`。只包含單一繫結的字串會保留值的型別（數字、清單、`true`），所以 `"labels": "{{result.days}}"` 能為圖表提供標籤。沒有值的繫結會讓選用欄位被省略；在其他文字中則會變成空白。
- **清單。** 在卡片的清單（`rows`、`items`、`events`、`messages`、`markers`……）中，含有 `"each": "result.items"` 的列會依每個項目重複一次，可使用 `{{item.x}}` 和 `{{index}}`（從 0 開始）。`"max"` 設定上限（預設 20，最多 60）。
- **`when`**（選用）是一個路徑。只有當它有值時（不是缺少、空白、`false` 或空清單）才會顯示卡片；否則結果仍維持文字。
- **按鈕** 就是卡片本來就有的按鈕，和機器人卡片中的每個按鈕一樣，會把使用者的回答當作訊息送出。卡片絕不會呼叫工具，所以核准和規則仍然適用。

工具執行後，Casama 會填入卡片，以檢查機器人 `ui.show` 的方式檢查填好的卡片，並將其顯示在回覆下方。機器人仍會像以前一樣取得純結果，外加一行說明它已以卡片顯示，所以不會重複內容。如果卡片無法填入或未通過檢查（缺少必填欄位、時間不是 ISO 8601、列數太多），結果會維持文字，原因會寫入伺服器的紀錄。早於某卡片元件的 App 會略過它，所以請讓機器人也用文字說一句話。

檢查工具會拒絕元件不在目錄中的卡片、無法填入的繫結（`{{env.HOME}}`、未關閉的 `{{`、在 `each` 列之外的 `{{item.x}}`），或類型錯誤的欄位。被拒絕的卡片會被略過並發出警告（外掛程式仍會安裝），所以 `plugin-check --strict` 會因此失敗；plugin-check 也會列出哪些工具有卡片。請讓你的工具傳回 `structuredContent`，這樣卡片就不會依賴文字的措辭。[`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) 會將 pull request 顯示為 Details 卡片，並將多個 pull request 顯示為 Results。

## 檢查你的外掛程式

`casama-plugin-check` 會執行 Casama 安裝時執行的相同檢查，並針對能順利安裝、但在機器人電腦上會出問題的情況提供建議（缺少檔案、映像檔中沒有的程式、不可執行的指令碼、尚未 commit 的檔案）。

在 GitHub 上，將它加入你外掛程式的 workflow：

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

當 Casama 會拒絕該外掛程式時，它就會失敗；（在預設的 `strict: true` 下）當 Casama 會略過或忽略任何內容時也會失敗。在本機（Node 20+）：

```sh
npx @casama/plugin-check ../my-plugin
```

程式碼 Agent 可以透過 [Casama MCP 伺服器](/guide/mcp#docs-tools-for-building-on-casama) 的 `check_plugin` 工具執行相同的檢查。

加上 `--json` 可取得 JSON 格式的結果，加上 `--strict` 則在 Casama 會略過或忽略某些內容時也判定失敗，就像 GitHub Action 的預設行為。

## 發布與安裝

1. 將外掛程式推送到 **公開** 的 GitHub 存放庫。可以是整個存放庫，也可以是其中的一個資料夾。
2. 分享連結：`https://github.com/you/my-plugin`，或用 `https://github.com/you/repo/tree/main/plugins/my-plugin` 指定資料夾或分支。
3. 在 Casama 中，開啟機器人的設定 → **外掛程式** → **新增外掛程式**，並貼上連結。Casama 會顯示技能、每個伺服器的指令或位址、它會連線的主機、它需要的機密以及任何警告，然後安裝那個確切的 commit。

**外掛程式目錄：** 機器人的 **新增外掛程式** 畫面也會列出來自 [開放精選庫](https://gallery.casama.ai/#plugin) 的 **已審查外掛程式**。若要列出你的外掛程式，請向 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) 開立 pull request，以 `plugins/<id>/plugin.json` 指定存放庫資料夾和要審查的確切 commit。從目錄加入的人會取得那個 commit；較新的版本則需要另一個變更 `commit` 的 pull request。

機器人也可以在聊天中推薦外掛程式。卡片會開啟相同的安裝畫面，所以使用者仍會看到它會新增什麼，並輸入其機密。

**更新：** 推送新的 commit。大家在外掛程式頁面上按 **檢查更新**，就能在更新前看到變更內容（新增、變更或移除的技能和伺服器、新的主機、新的機密）。請為發行版本加上標籤並讓 `version` 保持最新，讓變更一目了然。

**解除安裝** 會移除外掛程式的技能、檔案、伺服器和機密。

### 使用 API 安裝

App 中的步驟都對應到 [HTTP API](/develop/api)，用指令碼測試外掛程式時很方便。先預覽；預覽會指出要安裝的 commit：

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

回應會列出 `name`、`version`、`description`、`repo`、`path`、`commit`、`skills`、`servers`、`secrets`、`hosts` 和 `warnings`。為機器人安裝那個 commit，並為每項機密提供值：

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| 端點 | 功能 |
| --- | --- |
| `GET /v1/plugin-directory` | 來自精選庫的已審查外掛程式，每個都附有固定的 commit |
| `POST /v1/plugins/preview` | 某個 GitHub 網址上的外掛程式在最新 commit 或你傳入的 `commit` 會新增什麼 |
| `POST /v1/plugins` | 為機器人安裝，並固定在某個 commit |
| `GET /v1/plugins?bot_id=...` | 機器人的外掛程式，附上每個伺服器的狀態和工具 |
| `GET /v1/plugins/{id}/update` | 最新的 commit 以及會變更的內容 |
| `POST /v1/plugins/{id}/update` | 更新到某個 commit（`commit`，新機密則加上 `secrets`） |
| `DELETE /v1/plugins/{id}` | 解除安裝 |

## 限制

- 每個外掛程式最多 400 個檔案、10 MB。符號連結會被排除。
- 最多 100 張卡片，每張 64 KB，一張卡片最多 60 個元件。
- 公開的 GitHub 存放庫；若工作區有允許用於 `api.github.com` 的 `GITHUB_TOKEN` 機密，也可使用私人存放庫。
- 外掛程式是依機器人安裝，而不是針對整個工作區（[組合包](./packs.md) 可以一次設定多個機器人）。
- `stdio` 伺服器在機器人的電腦上執行，或透過桌面 App 在安裝者自己的電腦上執行（請參閱 [在使用者自己的電腦上](#on-a-person-s-own-computer)）。同一台電腦上安裝相同外掛程式的兩個機器人會共用其資料夾，所以那裡會是最後安裝或更新的版本。

## 相關內容

- [組合包](./packs.md)：帶來機器人、例行任務、應用程式和風格的外掛程式
- [技能](/guide/skills)
- [代管 MCP](/guide/mcp)
- [電腦](/guide/computers)：`stdio` 伺服器執行的環境
- [自主程度與核准](/guide/autonomy)
- [連線](/guide/connections)
