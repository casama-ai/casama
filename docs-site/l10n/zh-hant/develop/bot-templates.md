# 機器人範本格式

機器人範本是一個 JSON 檔案，描述一個其他人可以匯入的機器人：它的指令、技能、例行任務，以及它搭配使用的服務。範本絕不會包含金鑰、機密或聊天內容，所以可以放心公開分享。檔案副檔名為 `.casama-bot.json`，格式名稱為 `casama.bot`，版本 1。

## 範本從哪裡來

- **從 App 匯出。** 在機器人的設定中，**分享為範本** 會儲存檔案或複製分享連結。你可以選擇是否包含機器人的記憶。
- **從 API 匯出。** `GET /v1/bots/{id}/export` 會傳回任何你看得到的機器人的範本。加上 `?memories=true` 可包含記憶；這只對管理該機器人的人有效。
- **手動撰寫。** 它就是一般的 JSON；下方的完整範例是很好的起點。

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## 完整範例

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## 欄位

| 欄位 | 類型 | 必填 | 規則 |
| --- | --- | --- | --- |
| `format` | 字串 | 是 | 一律為 `"casama.bot"` |
| `version` | 整數 | 是 | 一律為 `1` |
| `name` | 字串 | 是 | 1 到 80 個字元 |
| `description` | 字串 | 否 | 最多 300 個字元。給瀏覽範本的人看的一行摘要。 |
| `persona_md` | 字串 | 是 | 機器人的指令，使用 Markdown。最多 20,000 個字元（可以是空的）。 |
| `autonomy` | 字串 | 是 | `ask_always`、`ask_risky` 或 `autonomous` |
| `avatar` | 字串或 null | 否 | 內建吉祥物 `mascot:<name>`，或 `null` |
| `skills` | 陣列 | 否 | 最多 30 個。請參閱 [技能](#skills)。 |
| `routines` | 陣列 | 否 | 最多 20 個。請參閱 [例行任務](#routines)。 |
| `connections` | 陣列 | 否 | 最多 30 個。請參閱 [連線](#connections)。 |
| `memories` | 陣列 | 否 | 最多 200 個。請參閱 [記憶](#memories)。 |

選用的清單可以省略；沒有清單就代表沒有任何項目。

### `autonomy`

機器人不經詢問可以做多少事。請參閱 [自主程度與核准](/guide/autonomy)。

| 值 | 意義 |
| --- | --- |
| `ask_always` | 執行任何有副作用的動作前都會詢問 |
| `ask_risky` | 預設值。在高風險動作、付費資料查詢和付款之前會詢問，在讀取外部內容後要對外傳送資料的中度風險動作之前也會詢問 |
| `autonomous` | 只在個人電腦上執行高風險動作前詢問 |

### `avatar`

內建吉祥物之一：`mascot:cool`、`mascot:focused`、`mascot:giggly`、`mascot:lovey`、`mascot:shy`、`mascot:sleepy`、`mascot:starry`、`mascot:thinker`、`mascot:winky` 或 `mascot:wow`。匯入時，任何不是以 `mascot:` 開頭的值都會被捨棄，上傳的圖片也永遠不會被匯出。

### 技能

機器人自己的技能，採用開放的 [Agent Skills](https://agentskills.io) 格式。請參閱 [技能](/guide/skills)。

| 欄位 | 類型 | 必填 | 規則 |
| --- | --- | --- | --- |
| `name` | 字串 | 是 | 小寫字母、數字、`-` 和 `_`，以字母或數字開頭；最多 63 個字元 |
| `description` | 字串 | 是 | 1 到 300 個字元。機器人在選擇技能時會讀它，所以請寫明何時該使用。 |
| `body_md` | 字串 | 是 | 技能的指令，最多 50,000 個字元 |
| `files` | 陣列 | 否 | 技能使用的檔案，最多 60 個 |

每個檔案：

| 欄位 | 類型 | 必填 | 規則 |
| --- | --- | --- | --- |
| `path` | 字串 | 是 | 由字母、數字、`.`、`_`、`-` 和 `/` 組成的相對路徑，不可包含 `..` |
| `content_base64` | 字串 | 是 | 檔案的位元組，以 base64 編碼。解碼後每個檔案最多 1 MB。 |
| `executable` | 布林值 | 否 | 保留可執行位元（預設 `false`） |

一個技能的檔案總計最多 5 MB。技能中的指令碼只會在機器人自己的沙箱電腦上執行，絕不會在 Casama 伺服器上執行。

### 例行任務

重複的排程。請參閱 [例行任務](/guide/routines)。

| 欄位 | 類型 | 必填 | 規則 |
| --- | --- | --- | --- |
| `name` | 字串 | 是 | 1 到 120 個字元 |
| `instructions_md` | 字串 | 是 | 每次要做什麼，1 到 20,000 個字元 |
| `schedule_cron` | 字串 | 是 | 標準的 5 欄位 cron 運算式，例如 `0 9 * * 1`（每週一 9:00） |

檔案中不含時區：例行任務會以匯入者的時區執行。結束條件（`ends_at` 或 `max_runs`）也不會一起帶過去，所以匯入的例行任務會一直重複，直到有人設定結束條件。

匯出會包含所有使用 cron 排程的例行任務，已暫停的也包括在內，但主動訊息除外，因為它們屬於機器人的主動訊息設定。匯入的例行任務一開始就是開啟的。

### 連線

機器人搭配使用的服務，讓匯入的人知道要連接什麼。只有名稱：憑證、Token 或位址一律不會帶過去。

| 欄位 | 類型 | 規則 |
| --- | --- | --- |
| `kind` | 字串 | 連線類型，例如 `mcp`、`openapi`、`composio` 或 `a2a`。最多 40 個字元。 |
| `name` | 字串 | 連線在匯出工作區中的名稱。最多 120 個字元。 |

### 記憶

只有在匯出的人選擇包含記憶時才會出現。

| 欄位 | 類型 | 規則 |
| --- | --- | --- |
| `kind` | 字串 | `fact`、`episode`、`summary` 或 `preference` |
| `content` | 字串 | 1 到 8,000 個字元 |

匯出最多包含 200 筆記憶，已釘選和最重要的排在前面。

## 範本中絕不會有的內容

Casama 絕不會把這些寫進範本，匯入時也不會讀取：

- 模型金鑰、機密、OAuth Token 或任何其他憑證
- 模型選擇（由匯入的人挑選金鑰和模型）
- 聊天和對話紀錄
- 機器人電腦上的檔案
- 上傳的頭像圖片
- 整個工作區共用的技能、已關閉的技能，以及不是重複排程的例行任務（Webhook、單次和其他觸發條件）

## 匯入範本

在 App 中開啟 **機器人 → 匯入機器人** 並選取檔案，或開啟分享連結（`https://<your app>/import/<token>`）。Casama 會預覽指令、技能、例行任務、連線和記憶數量，你可以選擇模型金鑰和模型，以及是否一併匯入例行任務和記憶。

使用 API，`POST /v1/bots/import`：

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 欄位 | 必填 | 意義 |
| --- | --- | --- |
| `org_id` | 是 | 要在其中建立機器人的工作區 |
| `template` | 是 | 範本檔案的內容 |
| `credential_id` | 是 | 該工作區中的模型金鑰 |
| `model` | 是 | 機器人在該金鑰上使用的模型 ID |

在 Casama Cloud，以及任何啟用帳務和 Casama 自有模型上游的伺服器上，新機器人會改用伺服器的雲端模型和額度：`credential_id` 和 `model` 仍為必填，但會被取代。 | `include_routines` | 否 | 建立例行任務（預設 `true`） | | `include_memories` | 否 | 加入記憶（預設 `true`） |

它會回應 `201 Created`：

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

匯入會做的事：

- **先檢查。** 檔案必須符合上述結構描述（`validation_failed` 會列出錯誤之處），每個技能的檔案都會依限制檢查，每個例行任務的 cron 排程也會經過驗證。任何問題都會中止匯入，不會建立任何東西（`skill_too_large`、`skill_bad_path` 或 `invalid_cron`）。
- **建立新機器人**，由你擁有，採用範本的名稱、指令、自主程度和吉祥物，以及你選擇的金鑰和模型。啟用帳務時，它會計入你方案的機器人數量上限。
- **加入技能**，連同其檔案和可執行位元。
- **加入例行任務**（若 `include_routines`），使用你個人資料中的時區；若你尚未設定，則使用 UTC。
- **加入記憶**（若 `include_memories`）。
- **不連接任何東西。** `connections_to_add` 會列出需要你自己連接的服務；請參閱 [連線](/guide/connections)。

匯入一律會建立新的機器人，絕不會變更現有的機器人。常見錯誤：`forbidden`（你無法在該工作區建立機器人）、`credential_not_found`（金鑰不在該工作區中），以及方案的機器人數量上限。

## 從 OpenClaw 或 Hermes Agent 轉換 Agent

`POST /v1/agent-imports` 會讀取 OpenClaw 或 Hermes Agent 資料夾，並傳回一個 `casama.bot` 範本供你檢視。此時還不會建立任何東西。以 ZIP 或檔案清單的形式傳送資料夾，最多 50 MB、3,000 個檔案：

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 回應欄位 | 意義 |
| --- | --- |
| `id` | 這次匯入，供之後複製剩餘檔案使用 |
| `kind` | `openclaw` 或 `hermes` |
| `template` | 一個 `casama.bot` 範本，可直接用於 `POST /v1/bots/import` |
| `sources` | 每個技能、例行任務和記憶的來源，順序與範本相同 |
| `leftovers` | 沒有對應到任何項目的檔案，附上大小 |
| `skipped` | 從未讀取的檔案（金鑰、設定、工作階段、紀錄），附上原因 |
| `notes` | 被省略或刪減的內容，例如已暫停的工作，或超過 20,000 個字元的角色設定 |

從 `template` 中刪除你不要的部分，再如上所述傳送到 `POST /v1/bots/import`。若要將剩餘檔案複製到新機器人電腦上的 `~/imported/openclaw/` 或 `~/imported/hermes/`，請以 `{"bot_id": "..."}` 呼叫 `POST /v1/agent-imports/{id}/files`（限管理該機器人的人）。機器人還沒有電腦時，它會回應 `409`。上傳的檔案會保留一天。各類型分別對應到什麼，請參閱 [匯入 Agent](/guide/sharing#import-an-agent)。

## 轉換從 Grok Bot、Muse、Dots、Duet、Hark 或 Instinct 貼上的設定

`GET /v1/bot-imports/paste/prompt?source=grok_bot` 會傳回 `{prompt, version}`：要傳給舊機器人的提示，讓它描述自己的設定。`source` 為 `grok_bot`、`muse`、`dots`、`duet`、`hark`、`instinct` 或 `other`。將機器人的回覆傳送到 `POST /v1/bot-imports/paste`：

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

它會以與 Agent 匯入相同的欄位回應，`kind` 設為來源，沒有 `leftovers`，也沒有 `skipped` 檔案。不會儲存任何東西，`id` 只是預留位置。最多 100,000 個字元的文字會在不呼叫模型的情況下讀取。看起來像金鑰的行會先被移除，不符合格式的文字會成為範本的 `persona_md`。沒有可匯入的內容時，它會回應 `400 import_empty`。格式請參閱 [貼上機器人的設定](/guide/sharing#paste-a-bot-s-setup)。

## 分享連結

`POST /v1/bots/{id}/share`（限管理該機器人的人）會儲存範本的快照並傳回連結：

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` 為 1 到 365（預設 30），或設為 `null` 讓連結永不過期。任何登入同一台 Casama 伺服器的人，不論在哪個工作區，都能開啟連結來預覽和匯入快照；`GET /v1/bot-shares/{token}` 會傳回它。之後編輯機器人時，快照不會改變：請再分享一次以取得新的快照。

## 限制

| 項目 | 限制 |
| --- | --- |
| 名稱 | 80 個字元 |
| 描述 | 300 個字元 |
| 指令（`persona_md`） | 20,000 個字元 |
| 技能 | 每個範本 30 個 |
| 技能內容 | 50,000 個字元 |
| 每個技能的檔案數 | 60 |
| 檔案大小 | 每個 1 MB，每個技能 5 MB |
| 例行任務 | 每個範本 20 個 |
| 連線 | 每個範本 30 個 |
| 記憶 | 每個範本 200 筆，每筆 8,000 個字元 |
| 分享連結有效期限 | 1 到 365 天，或永不過期 |

## 相關內容

- [機器人](/guide/bots)
- [技能](/guide/skills)
- [例行任務](/guide/routines)
- [分享](/guide/sharing)
- [以檔案形式管理例行任務和技能](/develop/workspace-files)：將工作區的例行任務和技能作為 Markdown 檔案
