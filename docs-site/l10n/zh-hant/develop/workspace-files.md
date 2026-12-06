# 以檔案管理例行任務與技能

工作區中的每個例行任務和技能都可以存成 Markdown 檔案。將它們匯出到資料夾、用任何編輯器編輯、在 pull request 中檢視變更，再匯入回來。或者連接 GitHub 存放庫，讓 Casama 保持兩邊同步。

匯出、匯入和 Git 同步只限工作區擁有者和管理員使用，因為這些檔案涵蓋工作區中的每個機器人。

## 資料夾結構

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

機器人資料夾以機器人命名（小寫，以連字號連接）。`workspace/` 保留給整個工作區共用的技能。

### casama.json

將資料夾與機器人對應起來的索引：

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

匯入時，資料夾會依 `casama.json` 中的 `id` 對應到機器人。若那裡沒有對應（或根本沒有 `casama.json`），Casama 會以資料夾名稱比對機器人名稱。只要 `casama.json` 保留其 ID，在 App 中重新命名機器人並不會破壞對應關係。

### 例行任務檔案

`<bot>/routines/<name>.md`：`---` 行之間的 front matter，接著是指令。

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| 欄位 | 必填 | 意義 |
| --- | --- | --- |
| `id` | 否 | 例行任務的 ID。Casama 匯出時會寫入；新的例行任務請省略。 |
| `name` | 是 | 最多 120 個字元 |
| `schedule` | `schedule` 觸發條件必填 | 5 欄位的 cron 運算式；其他觸發條件為 `null` |
| `run_at` | `once` 觸發條件必填 | 單次例行任務的執行時間，例如 `2027-01-15T09:00:00.000Z`。請參閱 [單次例行任務](#one-time-routines)。 |
| `timezone` | 否 | IANA 時區，例如 `America/Chicago`。預設為 `UTC`。 |
| `trigger` | 否 | `schedule`（預設）、`once`、`webhook`、`github`、`calendar_event`、`message` 或 `device` |
| `calendar`、`message`、`device` | 對應的觸發條件必填 | 觸發條件的設定。請參閱 [事件觸發條件](#event-triggers)。 |
| `enabled` | 否 | `true`（預設）或 `false` |
| `notify` | 否 | 執行時是否通知你：`true`（預設）或 `false` |
| `ends_at` | 否 | 例行任務自行關閉的時間，或設為 `null` 表示永不關閉。不適用於 `once`。 |
| `max_runs` | 否 | 再執行幾次後自行關閉（1 到 10,000），或設為 `null` 表示不限次數。不適用於 `once`。 |

front matter 之後的內容就是指令：必填，最多 20,000 個字元。

#### 單次例行任務

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

匯出時會將待執行的那次執行寫為 `run_at`，例行任務執行過後則為 `null`。匯入時，`run_at` 會移動那次執行；缺少 `run_at`（或為 `null`）則會保留例行任務待執行的那次執行，所以編輯指令不會取消它。開啟單次例行任務需要未來的 `run_at`。在 `schedule` 和 `once` 之間變更 `trigger`，會讓例行任務在重複執行和單次執行之間切換，與 App 中相同。

#### 事件觸發條件

行事曆、訊息和裝置例行任務會將設定存放在以觸發條件命名的鍵底下：`calendar_event` 用 `calendar`，另外還有 `message` 和 `device`。匯出時會將它們寫成一行 JSON（同時也是 YAML）；欄位與 API 的 [`calendar`、`message` 和 `device` 欄位](/develop/api) 相同：

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

手動撰寫時，也可以使用縮排的對應：

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

匯入時會像 API 一樣檢查它們：訊息例行任務至少需要一個篩選條件，抵達和離開需要 `place`，通知例行任務需要 `app`，檔案例行任務需要 `folder`，而行事曆例行任務的 `integration_id` 必須是這個工作區中已連接的行事曆（所以來自其他工作區的行事曆例行任務需要先變更其 ID）。Git 同步無法建立裝置例行任務，因為它們依附於某個人的手機或電腦：請從 App 或 CLI 匯入。

#### 例行任務何時結束

`ends_at` 和 `max_runs` 的運作方式與 App 中的 **何時結束** 和 `PATCH /v1/routines/{id}` 相同：

- 除了 `once` 之外，匯出時會為每個例行任務寫入這兩者，沒有結束條件時為 `null`。
- 匯入時，`null` 會移除結束條件，缺少的鍵則維持原狀（在結束條件推出前建立的檔案不會帶有它們）。
- 變更後的 `max_runs` 會從匯入時開始計算，所以 `max_runs: 3` 代表再執行三次。未變更的則繼續累計。
- 已超過 `ends_at` 或已執行滿 `max_runs` 次的例行任務，無法開啟（`enabled: true`）。該檔案會列在 `errors` 中，例行任務會維持關閉，直到檔案延後結束時間、提高執行次數或移除結束條件。已暫停的例行任務可以保留過去的 `ends_at`，所以已結束例行任務的匯出檔案可以原樣匯入回來。

::: warning Webhook 和 GitHub 觸發條件
檔案無法建立 Webhook 或 GitHub 例行任務，也無法將例行任務切換成這兩種，因為它們需要只有 App 會顯示的機密金鑰。請在 App 中或透過 API 建立它們（請參閱 [Webhook](/develop/webhooks)）；之後，它們的檔案就能像任何例行任務一樣更新名稱、指令和其他欄位。
:::

::: tip 變更觸發條件
檔案可以讓例行任務在 `schedule` 和 `once` 之間切換。行事曆、訊息、裝置、Webhook 和 GitHub 例行任務會保留其觸發條件類型（其設定可以變更）；若要變更類型，請建立新的例行任務。
:::

### 技能檔案

單一機器人的技能使用 `<bot>/skills/<name>/SKILL.md`，工作區中每個機器人都具備的技能則使用 `workspace/skills/<name>/SKILL.md`。它就是一般的 [Agent Skills](https://agentskills.io) `SKILL.md`，再加上 Casama 的 `id` 和 `enabled`：

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| 欄位 | 必填 | 意義 |
| --- | --- | --- |
| `name` | 是 | 小寫字母、數字、`-` 和 `_`，最多 63 個字元。必須與資料夾名稱相符。 |
| `description` | 是 | 何時使用這個技能。Casama 會保留前 300 個字元。 |
| `id` | 否 | 匯出時寫入 |
| `enabled` | 否 | `true`（預設）或 `false` |

內容是技能的指令（最多 50,000 個字元）。技能資料夾中的其他所有檔案都會一起帶過去，讓機器人在它的電腦上找到。以這種方式匯入的檔案不會被標示為可執行，所以請以直譯器啟動指令碼（`bash scripts/check.sh`、`python3 tool.py`）。請參閱 [技能](/guide/skills)。

### 不包含的內容

匯出時會略過由 [外掛程式](/develop/plugins) 安裝的技能（請改為修改外掛程式），以及由 Casama 代為管理的主動訊息例行任務。已封存的機器人不會被匯出。

例行任務檔案不會帶有例行任務的執行次數（已朝 `max_runs` 執行了幾次）、Webhook 的機密金鑰或 GitHub 例行任務的事件清單；這些都會維持原狀。

## 匯出

**在 App 中：** 工作區設定 → **以檔案管理例行任務與技能** → **匯出為檔案**，會儲存一個 ZIP。

**使用 CLI：**

```sh
casama files export ./casama-files --org acme
```

**使用 API：** `POST /v1/orgs/{id}/files/export` 會傳回相同的檔案，同時提供一個 ZIP 和逐一列出的檔案，以 base64 編碼：

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## 匯入

**在 App 中：** 工作區設定 → **以檔案管理例行任務與技能** → **匯入檔案**，選取 ZIP，檢視預覽（新增、變更和未變更），然後按 **套用**。

**使用 CLI：**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI 會略過名稱以 `.` 開頭的檔案和資料夾，例如 `.git`。

**使用 API：** `POST /v1/orgs/{id}/files/import` 接受 ZIP 或檔案清單：

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 欄位 | 意義 |
| --- | --- |
| `zip_base64` | 以 base64 編碼的資料夾 ZIP。所有檔案都放在同一個頂層資料夾、且其中含有 `casama.json` 的 ZIP 也可以使用。 |
| `files` | 取代 ZIP：`[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | 設為 `true` 可查看會變更什麼，而不實際變更任何東西 |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### 匯入如何判斷

- **比對。** 例行任務依其 `id` 比對，否則依機器人和名稱比對。技能依機器人和名稱比對。
- **變更。** 有變更的檔案會更新其例行任務或技能；新檔案會建立新的。變更排程或時區會移動下一次執行。
- **不會刪除任何東西。** 移除檔案後再匯入，例行任務或技能仍會保留。請在 App 中刪除。（Git 同步則不同；請見下文。）
- **有問題的檔案會被略過。** 每個檔案都會經過檢查：front matter、cron、時區、名稱、觸發條件設定、結束條件（如上所述），以及技能的資料夾是否與其名稱相符。問題會列在 `errors` 中，其他檔案仍會套用。有錯誤時，CLI 會以代碼 1 結束。
- **外掛程式技能維持原狀。** 來自外掛程式之技能的檔案會被回報為錯誤。

## Git 同步

Git 同步會將工作區的例行任務和技能保存在 GitHub 存放庫中，雙向同步。在 App 中編輯例行任務，Casama 就會 commit 這項變更；將變更推送到存放庫，Casama 就會套用它。

### 設定

1. **新增 GitHub Token。** 在工作區機密中，新增名為 `GITHUB_TOKEN` 的機密，允許用於主機 `api.github.com`，並使用一個可以推送到存放庫和開立 pull request 的 Token。
2. **連接存放庫。** 在工作區設定 → **以檔案管理例行任務與技能** → **Git 同步** 中，輸入存放庫（`owner/name`）、分支（預設 `main`），以及選用的存放庫內資料夾。或使用 API：

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **新增 Webhook。** 第一次設定會傳回 `webhook_url` 和 `webhook_secret`，只會顯示這一次。在存放庫的 **Settings → Webhooks** 中，為推送事件新增 Webhook，填入該 payload URL 和機密金鑰，內容類型設為 `application/json`。請參閱 [Git 同步 Webhook](/develop/webhooks#git-sync-webhook)。

Webhook 是選用的，但能讓存放庫的變更在一分鐘內送達，而不是 10 分鐘內。

### 同步如何運作

每次同步都會比較每個檔案的三個版本：上次同步的版本、Casama 目前的版本，以及分支目前的版本。

| 變更位置 | 結果 |
| --- | --- |
| 只有 Casama | Casama 將變更 commit 到分支 |
| 只有存放庫 | Casama 檢查檔案並套用。有問題的檔案會被回報，修正後會重試。 |
| 兩者皆有 | Casama 保留自己的版本，並以它在 `casama/sync-...` 分支上開立 pull request。合併後兩邊就會一致。 |

- **時機。** Casama 中的變更約在一分鐘內同步。Casama 也會每 10 分鐘檢查一次存放庫，推送 Webhook 則會讓它在下一分鐘檢查。App 中的 **立即同步**（或 `POST /v1/orgs/{id}/git-sync/run`）也有相同效果。
- **與匯入相同的規則。** Git 同步會以上述檢查套用存放庫的檔案，所以推送同樣無法開啟已超過結束時間或執行次數已用完的例行任務。
- **刪除。** 和匯入不同，當你從存放庫移除檔案時，Git 同步會刪除對應的例行任務或技能（只限帶有 `id` 的檔案）。
- **搬移。** 變更存放庫、分支或資料夾會重新開始，就像第一次同步一樣。

`GET /v1/orgs/{id}/git-sync` 會顯示狀態：`last_synced_at`、`last_commit`、`last_error`（有問題的檔案和其他問題），以及有 pull request 等待你處理時的 `open_pr_url`。`has_token` 會告訴你 `GITHUB_TOKEN` 機密是否已就緒。`DELETE /v1/orgs/{id}/git-sync` 會停止同步，並讓存放庫維持原狀。

## 限制

| 項目 | 限制 |
| --- | --- |
| 例行任務名稱 | 120 個字元 |
| 例行任務指令 | 20,000 個字元 |
| 技能名稱 | 63 個字元 |
| 技能描述 | 保留 300 個字元 |
| 技能內容 | 保留 50,000 個字元 |
| API 匯入 `files` 清單中的檔案數 | 5,000 |
| 適用對象 | 工作區擁有者和管理員 |

## 相關內容

- [例行任務](/guide/routines)
- [技能](/guide/skills)
- [Webhook](/develop/webhooks)
- [機器人範本格式](/develop/bot-templates)：將單一機器人存成可分享的檔案
- [CLI](/develop/cli#routines-and-skills-as-files-files)
