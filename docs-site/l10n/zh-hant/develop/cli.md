# CLI

`casama` 是 Casama 的命令列用戶端。它能連接任何 Casama 伺服器：登入；管理工作區及其成員、模型金鑰和機器人；與機器人聊天並觀看它工作；讀取和管理對話、核准、例行任務、工單、追蹤、記憶、技能、外掛程式、應用程式、機密、知識庫、頻道、專案、內容庫和帳單；存取機器人的電腦；以檔案形式搬移例行任務和技能；以及執行你自己的伺服器。每個指令都能輸出 JSON 供指令碼使用。

## 安裝

### Homebrew（macOS 和 Linux）

```sh
brew install stackwares/tap/casama
```

### 發行版二進位檔

[GitHub](https://github.com/casama-ai/casama-releases/releases) 上的每個 CLI 發行版本（標籤為 `cli-v<version>`）都為各平台提供原生二進位檔，旁邊附有 SHA-256 總和檢查碼檔案：

| 平台 | 檔案 |
| --- | --- |
| macOS，Apple 晶片 | `casama-<version>-darwin-arm64.tar.gz` |
| macOS，Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux，x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux，ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows，x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

二進位檔是獨立完整的：不需要 Dart 執行環境。

### 從原始碼安裝

需要 [Dart SDK](https://dart.dev/get-dart) 3.13 或更新版本，以及存放庫的複本：

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## 連接與登入

在你指向其他地方之前，CLI 會連接 Casama Cloud（`https://api.casama.ai`）。若要使用你自己的伺服器，先儲存一次它的位址，然後登入：

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` 會要求輸入密碼（或讀取 `CASAMA_PASSWORD`）。如果你的帳號啟用了兩步驟登入，它會要求輸入驗證器 App 中的代碼（或使用 `--code`，或 `CASAMA_2FA_CODE`）。加上 `--magic-link` 時，它會寄給你一次性代碼並請你輸入，而不使用密碼。在指令碼中，可以分兩次執行以代碼登入：`casama login -e <email> --magic-link </dev/null` 會寄出郵件後停止（因為輸入中沒有代碼），接著 `casama login -e <email> --magic-code <code>` 就會登入，不會再寄一封。

大多數指令都在單一工作區中運作。設定預設工作區，就不必每次都傳入 `--org`：

```sh
casama org list
casama org use acme
```

### 設定存放位置

| 檔案 | 內容 |
| --- | --- |
| `~/.config/casama/config.json` | 已儲存的 `api_url` 和預設 `org` |
| `~/.config/casama/session.json` | 你的工作階段（存取 Token 和重新整理 Token），只有你能讀取 |

在 Windows 上，資料夾為 `%APPDATA%\casama`。設定 `CASAMA_CONFIG_DIR` 可改用其他資料夾，例如每台伺服器各用一個。CLI 會自行重新整理工作階段；`casama logout` 會刪除它。

API 位址依序取自：`--api`、`CASAMA_API_URL`、已儲存的 `api_url`，最後是 `https://api.casama.ai`（Casama Cloud）。`casama config` 會顯示目前使用的位址。

## 全域選項

| 選項 | 意義 |
| --- | --- |
| `--api <url>` | 這個指令使用的 API 基礎網址 |
| `--json` | 輸出 JSON 而非文字（請參閱 [用 JSON 撰寫指令碼](#scripting-with-json)） |
| `--version` | 輸出 CLI 的版本 |
| `-h`、`--help` | 任何指令的說明，也可以用 `casama help <command>` |

全域選項要放在指令之前：`casama --json bot list`。

許多指令接受 `--org`（`-o`）：工作區的 slug 或 ID。沒有指定時，會使用 `casama org use` 設定的預設值。機器人可以用 ID 或名稱指定（不分大小寫）。

會刪除、撤銷、重設或花錢的指令，除非你傳入 `--yes`（`-y`），否則只會說明它將做什麼。加上 `--json` 時，它們會輸出 `{"would": ..., "confirm": "--yes"}`。較長的文字選項（`--persona`、`--instructions`、`--notes` 等）接受 `@file`，從檔案讀取文字。

## 指令

### 帳號與登入

| 指令 | 功能 |
| --- | --- |
| `casama config [--api-url <url>]` | 顯示 API 位址和設定資料夾；加上 `--api-url` 時會儲存該位址 |
| `casama signup --email <email> [--password <pw>]` | 建立帳號。如果伺服器寄出確認郵件，請先確認，再登入。 |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | 登入。`-e` 是 `--email` 的簡寫。`--code` 是兩步驟登入的代碼；`--magic-code` 是以電子郵件寄出的一次性代碼。 |
| `casama logout` | 清除儲存的工作階段 |
| `casama whoami` | 你的電子郵件和工作區，以及你在每個工作區中的角色 |
| `casama pair` | 在這個 CLI 指向的伺服器上，顯示一個能讓手機以你的身分登入的 QR 碼。只能使用一次，有效五分鐘。請勿分享：任何掃描它的人都會以你的身分登入。 |
| `casama account export [-o <file.zip>]` | 將你看得到的所有內容下載為 JSON 檔案的 ZIP（預設 `casama-export-<date>.zip`） |
| `casama account delete [--confirm <email>]` | 在寬限期後刪除你的帳號，以及你是唯一擁有者的工作區。除非你傳入 `--confirm`，否則會要求你輸入電子郵件。 |

`--email` 也可以取自 `CASAMA_EMAIL`，`--password` 則可取自 `CASAMA_PASSWORD`。

`pair` 適用於任何伺服器，包括 Casama Cloud。如果伺服器只在你自己的電腦或網路上回應，`pair` 會告訴你：在其他地方的手機需要先開啟 [遠端存取](#self-hosting-selfhost)（`casama selfhost remote on`）。

### 工作區：`org` 和 `invite`

| 指令 | 功能 |
| --- | --- |
| `casama org list` | 你的工作區：slug、名稱和角色 |
| `casama org create <name> [--slug <slug>]` | 建立工作區；你會成為它的擁有者 |
| `casama org use <slug or id>` | 設定其他指令的預設工作區 |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | 邀請某人加入預設工作區或 `--org` 指定的工作區（角色預設為 `member`） |
| `casama invite accept <token>` | 用邀請 Token 加入工作區 |
| `casama org members` | 工作區中的成員及其角色 |
| `casama org invites` | 待處理的電子郵件邀請 |
| `casama org invite-resend <invite id>` | 重新寄送待處理的邀請郵件 |
| `casama org invite-revoke <invite id> [--yes]` | 取消待處理的邀請 |
| `casama org invite-batch <file> [--role member\|admin]` | 從電子郵件地址檔案一次邀請多人 |
| `casama org invite-links` | 可供他人加入的邀請連結 |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | 建立邀請連結 |
| `casama org invite-link-delete <link id> [--yes]` | 關閉邀請連結 |
| `casama org requests` | 透過需要核准的連結、正在等待加入的人 |
| `casama org request <request id> approve\|deny` | 核准或拒絕加入請求 |
| `casama org rename <new name>` | 變更工作區名稱 |
| `casama org settings [key=value ...]` | 顯示工作區設定，或變更其中幾項 |
| `casama org mcp-keys` | 其他工具透過 MCP 存取工作區時使用的金鑰 |
| `casama org mcp-key-create <name>` | 建立 MCP 金鑰。金鑰只會顯示一次。 |
| `casama org mcp-key-delete <key id> [--yes]` | 撤銷 MCP 金鑰；使用它的工具將無法運作 |
| `casama org git-sync` | 顯示工作區檔案的 Git 同步狀態 |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | 設定或變更工作區檔案要同步的 Git 存放庫 |
| `casama org git-sync-run` | 立即與 Git 同步 |
| `casama org git-sync-off [--yes]` | 移除 Git 同步設定 |
| `casama org encryption` | 顯示工作區的加密狀態。變更金鑰只能透過 API。 |

除了 `list`、`create` 和 `use` 之外，所有 `org` 指令都接受 `--org`。伺服器沒有電子郵件服務供應商時，`org invite` 會印出 `casama invite accept <token>` 這一行，讓你自己傳給對方。

### 模型金鑰：`credential`

模型金鑰存放在伺服器的保險庫中，之後不會再顯示。`key` 是 `credential` 的別名。

| 指令 | 功能 |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | 新增金鑰。缺少 `--key` 時會提示你輸入（或讀取 `CASAMA_MODEL_KEY`）。`--label` 預設為 `Default`。 |
| `casama credential list` | 工作區中的金鑰：ID、供應商、標籤、最後 4 個字元和測試狀態。ChatGPT 方案則改為顯示其帳號和狀態。 |
| `casama credential test <id> [--model <model>]` | 用一次只耗用一個 Token 的呼叫檢查金鑰。失敗時以代碼 1 結束。 |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | 在瀏覽器中連接你的 ChatGPT 方案，讓你的機器人改用它執行，而不是 API 金鑰。只有你能使用該方案。`--no-browser` 只會印出連結。 |
| `casama credential remove <id>` | 刪除金鑰（ChatGPT 登入會先被撤銷） |

`add`、`list` 和 `chatgpt` 接受 `--org`。`--provider` 為下列其中之一：`openai`、`anthropic`、`google`、`xai`、`openrouter`、`openai_compatible`、`brave_search`、`tavily`、`parallel`、`serper`、`chatgpt`、`treg`、`google_maps`、`mapbox`。使用 `openai_compatible` 時，請傳入 `--base-url`（例如 `http://localhost:11434/v1`）；金鑰可省略。連接 `chatgpt` 請用 `credential chatgpt`，而不是 `credential add`。

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### 機器人：`bot`

| 指令 | 功能 |
| --- | --- |
| `casama bot list` | 你可以使用的機器人：ID、名稱、狀態、主要模型和可見度 |
| `casama bot create <name> --credential <id> [options]` | 建立機器人 |
| `casama bot show <bot>` | 機器人的模型、自主程度、預算、可見度和角色設定 |
| `casama bot export <bot> [--out <file>] [--memories]` | 將機器人匯出為可分享的檔案。檔案不含金鑰，只有加上 `--memories` 時才包含記憶。除非指定 `--out`，否則會直接印出。 |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | 從 `bot export` 產生的檔案建立機器人。除非你關閉，否則記憶和例行任務會一併匯入。 |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | 建立一個讓別人加入該機器人副本的連結。預設有效 30 天（1 到 365）。 |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | 顯示或變更機器人的主動訊息：每日簡報時間、掃描頻率（1 到 24 小時），以及每天最多花費（最多 100） |
| `casama bot starters <bot>` | 機器人空白聊天中建議的第一則訊息 |

`bot create` 的選項：

| 選項 | 意義 |
| --- | --- |
| `-k`、`--credential <id>` | 機器人模型使用的模型金鑰（必填） |
| `-m`、`--model <model>` | 主要模型。預設為伺服器針對該金鑰供應商的預設模型；若沒有（ChatGPT 方案、自訂端點），則使用金鑰列出的第一個模型。 |
| `--fallback <model>` | 同一把金鑰上的備用模型；可重複指定多個，依序使用 |
| `--cheap-model <model>` | 用於摘要、記憶和主動訊息的較便宜模型。若未指定，摘要和記憶會使用供應商的小型模型（不行時改用主要模型），主動訊息則使用主要模型。 |
| `--persona <text>` | 指令，或用 `@file.md` 從檔案讀取 |
| `--autonomy <level>` | `ask_always`、`ask_risky`（預設）或 `autonomous` |
| `--private` | 只有你能看到和使用這個機器人 |
| `--run-budget <usd>` | 單次執行最多可花費的金額 |
| `--daily-budget <usd>` | 機器人每天最多可花費的金額 |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### 聊天：`chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

帶上訊息時，`chat` 會傳送訊息、串流執行過程，然後結束。不帶訊息時，會開始互動式聊天；輸入空白行、`/exit` 或 `/quit` 即可結束。每次呼叫都會開始新的對話並印出其 ID；傳入 `-c <id>`（`--conversation`）可延續某段對話。

回覆會輸出到 stdout。工具步驟（`→ tool`、`✓ result`、`✗ error`）、記憶、技能和費用摘要則輸出到 stderr，所以你可以只把答案透過管線傳出：

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

在終端機中，按一次 Ctrl+C 取消執行，按兩次結束。（在 Windows 上，Ctrl+C 會直接結束 CLI 而不取消執行；請使用 `casama runs cancel`。）

### 對話：`chats`

| 指令 | 功能 |
| --- | --- |
| `casama chats list <bot>` | 機器人的對話，最新的在前 |
| `casama chats show <conversation id> [--limit <n>]` | 印出對話：誰、何時、說了什麼。`-n` 是 `--limit` 的簡寫：只顯示最新的 `n` 則訊息。 |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | 下載對話（預設為 Markdown）。除非指定 `--out`，否則會直接印出。 |
| `casama chats rename <conversation id> <title>` | 為對話設定新標題 |
| `casama chats share <conversation id> [--stop]` | 建立公開的唯讀連結；`--stop` 會讓連結失效 |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | 編輯已傳送的訊息。對話會從那裡分支，機器人會重新回答。 |
| `casama chats branch <conversation id> --from <message id>` | 切換到包含某則訊息的分支（編輯訊息時產生） |
| `casama chats message-delete <conversation id> <message id> --yes` | 刪除一則訊息 |
| `casama chats delete <conversation id> --yes` | 刪除對話 |
| `casama chats clear <bot> --yes` | 刪除機器人的所有對話 |

`list` 和 `clear` 接受 `--org`。

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### 執行：`runs`

| 指令 | 功能 |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | 從 `seq`（預設 0）之後開始串流執行的事件，直到執行結束 |
| `casama runs cancel <run id>` | 取消執行及其啟動的輔助執行 |
| `casama runs show <run id>` | 單次執行：狀態、機器人、時間和費用 |
| `casama runs usage <run id>` | 一次執行用了什麼、花了多少 |

`runs watch` 會先補上你錯過的事件，再即時追蹤，連線中斷時也會自動重新連線。

### 核准：`approvals`

| 指令 | 功能 |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | 機器人正在請求的核准（預設 `pending`） |
| `casama approvals approve <approval id> [--always]` | 允許機器人請求的動作；`--always` 也會從現在起一律允許該工具 |
| `casama approvals deny <approval id>` | 拒絕它 |

### 例行任務：`routines`

| 指令 | 功能 |
| --- | --- |
| `casama routines list [--bot <bot>]` | 工作區中的例行任務，或某個機器人的例行任務 |
| `casama routines show <routine id>` | 單一例行任務：排程、狀態和指令 |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | 為機器人建立例行任務 |
| `casama routines edit <routine id> [options]` | 變更例行任務。只會變更你傳入的選項。 |
| `casama routines run <routine id> [--watch]` | 立即執行例行任務；`-w` 會串流執行過程直到結束 |
| `casama routines delete <routine id> --yes` | 刪除例行任務 |

`routines create` 和 `routines edit` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--name <name>` | 例行任務名稱 |
| `--schedule <cron>` | Cron 排程，例如 `"0 9 * * 1-5"`（平日 9 點） |
| `--at <time>` | 改為在這個時間執行一次，例如 `2026-12-31T09:00:00Z` |
| `--instructions <text>` | 機器人該做什麼，或 `@file` |
| `--timezone <zone>` | IANA 時區，例如 `Europe/Berlin` |
| `--ends-at <date>` | 在這個日期後停止 |
| `--max-runs <n>` | 執行這麼多次後停止 |
| `--notify`、`--no-notify` | 完成時通知你 |
| `--enable`、`--disable` | 僅限 `edit`：開啟或關閉例行任務 |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### 工作單：`tasks`

| 指令 | 功能 |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | 工作區中的工作單。除非你傳入 `--all`，否則已完成的工作單會被隱藏。`-s` 是 `--status` 的簡寫。 |
| `casama tasks add <title> [options]` | 新增工作單 |
| `casama tasks edit <id> [options]` | 變更工作單。只會變更你傳入的選項。 |
| `casama tasks done <id>` | 將工作單標示為完成 |
| `casama tasks comment <id> <text>` | 新增留言 |
| `casama tasks comments <id>` | 顯示工作單的留言 |
| `casama tasks delete <id> --yes` | 刪除工作單及其留言 |

`tasks add` 和 `tasks edit` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--title <title>` | 僅限 `edit`：新標題 |
| `--bot <bot>` | 將工作單交給這個機器人（名稱或 ID） |
| `--due <date>` | 到期日，例如 `2026-12-01` |
| `--notes <text>` | 詳細內容，或 `@file` |
| `--status <status>` | `todo`（`add` 的預設值）、`in_progress`、`in_review`、`blocked` 或 `done` |
| `--priority <level>` | `urgent`、`high`、`medium`、`low` 或 `none` |
| `--label <label>` | 僅限 `add`：標籤；可重複指定多個 |
| `--done` | 僅限 `edit`：標示為完成 |

### 追蹤：`watchers`

追蹤項目會檢查某個頁面，並在頁面變更時喚醒機器人。

| 指令 | 功能 |
| --- | --- |
| `casama watchers list <bot>` | 機器人的追蹤項目 |
| `casama watchers add <bot> <url> [options]` | 監看頁面 |
| `casama watchers edit <id> --pause\|--resume` | 暫時停止檢查，或重新開始 |
| `casama watchers delete <id> --yes` | 停止並刪除追蹤項目 |

`watchers add` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--name <name>` | 追蹤項目的名稱（預設為位址） |
| `--anchor <text>` | 從這段文字開始比對（重要部分前面的標籤） |
| `--chars <n>` | 比對錨點之後的多少個字元 |
| `--condition <words>` | 用文字描述什麼樣的變更值得喚醒機器人 |
| `--every <minutes>` | 每隔幾分鐘檢查一次 |
| `--where server\|mine` | `server` 讀取公開頁面；`mine` 在你自己的瀏覽器中讀取需要登入的頁面 |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### 記憶：`memory`

| 指令 | 功能 |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | 機器人的記憶，已釘選的在前（標示為 `*`）。`-s` 是 `--search` 的簡寫。 |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | 變更記憶的文字，或將其釘選，讓機器人一直記得 |
| `casama memory delete <bot> <memory id> --yes` | 讓機器人忘記一筆記憶 |
| `casama memory import <bot> <file or -> [--dry-run]` | 從另一個 AI 助理對 `import-prompt` 的回答中儲存記憶；`-` 會讀取標準輸入。`--dry-run` 會顯示將儲存的內容，但不會儲存任何東西。 |
| `casama memory import-prompt` | 印出一段提示，貼到另一個 AI 助理（ChatGPT、Claude）中，讓它列出它對你的了解 |

### 用量：`usage`

| 指令 | 功能 |
| --- | --- |
| `casama usage [--period day\|month]` | 從當天或當月開始（預設 `month`），各機器人的費用和 Token。沒有機器人執行的電腦時間會單獨列一行。 |

### 電腦：`computer`

除了 `status` 之外，每個 `computer` 指令都只作用於一台電腦：`--computer <id>`（`-c`），省略時則為工作區的團隊電腦。它們都接受 `--org`。

| 指令 | 功能 |
| --- | --- |
| `casama computer status` | 工作區中的電腦：ID、名稱、狀態、設定檔和最後活動時間 |
| `casama computer start` | 啟動電腦，或將其從睡眠中喚醒 |
| `casama computer stop` | 將其檔案存到儲存空間並讓它進入睡眠 |
| `casama computer shell` | 在其中開啟互動式終端機；輸入 `exit` 離開 |
| `casama computer files ls [path]` | 列出資料夾內容 |
| `casama computer files get <path> [-O <local file>]` | 將檔案下載到 stdout，或用 `-O`（`--output`）存成檔案 |
| `casama computer files put <local file> <path>` | 上傳檔案 |
| `casama computer files rm <path>` | 刪除檔案 |
| `casama computer checkpoints` | 還原點，最新的在前 |
| `casama computer restore <checkpoint id>` | 回到某個檢查點。這會取代電腦上的檔案。 |
| `casama computer checkpoint [--label <name>]` | 立即建立還原點（預設標籤為 `Saved from the CLI`） |
| `casama computer restart` | 進入睡眠後再啟動。檔案會保留。 |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | 重設為全新的系統，保留你的檔案。`--erase` 也會清空主資料夾，就像一台新電腦。除非加上 `--no-checkpoint`，否則會先儲存還原點。 |
| `casama computer update [--force] [--yes]` | 立即在較新的系統上重新啟動。檔案會保留；開啟的視窗和程式會關閉。`--force` 即使有指令正在執行也會重新啟動。 |
| `casama computer processes` | 電腦上正在執行的程式 |
| `casama computer kill <pid>` | 依 PID 停止程式（請參閱 `processes`） |
| `casama computer screenshot [-O <file>]` | 儲存螢幕畫面（預設 `screenshot.png`） |
| `casama computer vitals` | 目前的 CPU、記憶體和磁碟使用量 |
| `casama computer storage` | 依類別列出已使用的磁碟空間 |
| `casama computer storage-clean [--yes]` | 移除快取和暫存檔以釋出空間（絕不動到 `~/workspace`） |
| `casama computer history` | 電腦發生過的事，最新的在前 |
| `casama computer usage` | 本月的電腦使用時間和費用 |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

機器人的電腦是什麼，請參閱 [電腦](/guide/computers)。

### 技能：`skills`

| 指令 | 功能 |
| --- | --- |
| `casama skills catalog [query]` | 可以安裝的技能；加上文字即可搜尋 |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | 安裝目錄中的技能，或來自 GitHub 網址的技能。`--bot` 只為一個機器人安裝；`--gallery` 表示該 ID 是精選庫 ID。GitHub 技能會先顯示預覽；`--yes` 會直接安裝。 |
| `casama skills stats <skill id>` | 技能的使用頻率和成功率 |
| `casama skills update <skill id> [--yes]` | 顯示技能待套用的更新；`--yes` 會套用 |

### 外掛程式：`plugins`

外掛程式會把 Git 存放庫中的技能和工具裝到機器人上。請參閱 [外掛程式](/develop/plugins)。

| 指令 | 功能 |
| --- | --- |
| `casama plugins list --bot <bot>` | 機器人上已安裝的外掛程式 |
| `casama plugins preview <git url> [--commit <sha>]` | 外掛程式會安裝什麼，以及它能存取什麼 |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | 安裝外掛程式。它會先顯示預覽；`--yes` 會直接安裝。只寫 `--secret NAME` 時會要求你輸入值。`--device` 會在你自己的電腦上執行它。 |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | 顯示更新會變更什麼；`--yes` 會套用 |
| `casama plugins settings <plugin id> key=value...` | 變更外掛程式的設定 |
| `casama plugins remove <plugin id> --yes` | 從機器人移除外掛程式 |

### 應用程式：`apps`

| 指令 | 功能 |
| --- | --- |
| `casama apps list [--connected]` | 你可以連接的應用程式（Slack、GitHub……）以及哪些已連接；`--connected` 只顯示你的連線及其 ID |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | 連接應用程式。登入畫面會在你的瀏覽器中開啟，指令最多等待 3 分鐘。方式預設為該應用程式提供的最佳方式；沒有 `--api-key` 時會要求你輸入。 |
| `casama apps test <connection id \| app id \| name>` | 檢查連線是否正常，並列出其工具 |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | 變更工具的風險等級，讓機器人先詢問；重複 `--risk` 可設定多個 |
| `casama apps remove <connection> --yes` | 中斷應用程式的連線 |

### 機密：`secrets`

機密是機器人可以使用的 API 金鑰和密碼。CLI 永遠不會顯示它們的值。

| 指令 | 功能 |
| --- | --- |
| `casama secrets list` | 機密名稱及其可使用的位置 |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | 儲存機密。`--host` 是可傳送到的主機；可重複指定多個。`--bot` 將其限定給某個機器人（預設：全部）；可重複指定多個。`--kind totp` 會儲存兩步驟驗證的種子。沒有 `--value` 時會要求你輸入，且不會顯示任何內容。 |
| `casama secrets remove <id \| name> --yes` | 刪除機密 |
| `casama secrets requests [--all]` | 機器人向你索取的機密；`--all` 包含已回覆和已過期的請求 |
| `casama secrets fulfill <request id> [--value <secret>]` | 把機器人要求的機密交給它。沒有 `--value` 時會要求你輸入。 |
| `casama secrets decline <request id>` | 拒絕機器人的請求 |

### 知識庫：`knowledge`

知識來源是機器人可以搜尋的網站、存放庫和檔案。

| 指令 | 功能 |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | 工作區的知識來源，或某個機器人的知識來源 |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | 新增來源 |
| `casama knowledge sync <id>` | 立即重新讀取來源 |
| `casama knowledge remove <id> --yes` | 刪除來源及從中讀取的內容 |

`knowledge add` 的選項：

| 選項 | 意義 |
| --- | --- |
| `-b`、`--bot <bot>` | 只把來源給一個機器人（預設：整個工作區） |
| `--url <url>` | 要讀取的網站 |
| `--max-pages <n>` | 要從網站讀取的頁數 |
| `--repo <url>` | GitHub 存放庫網址 |
| `--sync-every-hours <n>` | 每隔多久重新讀取存放庫 |
| `-f`、`--file <file>` | 要上傳的檔案；可重複指定多個 |
| `--integration <id>` | 要讀取的連線 ID，搭配 `--documents` 使用 |
| `--documents <json>` | `{tool, args, title}` 的 JSON 清單，或 `@file` |

### 頻道：`channels`

頻道是可以聯絡到機器人的地方。

| 指令 | 功能 |
| --- | --- |
| `casama channels list --bot <bot>` | 機器人的頻道 |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | 新增頻道。`<kind>` 為 `telegram`、`email`、`sms`、`slack`、`whatsapp`、`messenger`、`feishu`、`imessage`、`teams`、`discord`、`linear` 或 `jira`。每個選項都可重複；只寫 `--secret key` 時會要求你輸入值。Slack 請使用 `channels slack`。 |
| `casama channels slack --bot <bot> [--no-browser]` | 將機器人連接到 Slack。會開啟 Slack 安裝頁面。 |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | 重新命名頻道、取代允許的寄件者，或將其開啟或關閉 |
| `casama channels events <id>` | 頻道最近收發的訊息 |
| `casama channels remove <id> --yes` | 刪除頻道 |

### 專案：`projects`

專案有一個目標、一份計畫和多個里程碑，由主導機器人逐步完成。

| 指令 | 功能 |
| --- | --- |
| `casama projects list` | 工作區的專案 |
| `casama projects show <project id>` | 單一專案及其計畫和里程碑 |
| `casama projects create <name> --bot <bot> [options]` | 開始一個由機器人主導的專案 |
| `casama projects edit <project id> [options]` | 變更專案。只會變更你傳入的選項。 |
| `casama projects approve-plan <project id>` | 核准提議的計畫，讓機器人開始工作 |
| `casama projects signoff <project id> <milestone id>` | 簽核已完成的里程碑 |

`projects create` 和 `projects edit` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--title <title>` | 僅限 `edit`：新名稱 |
| `--status <status>` | 僅限 `edit`：`active`、`paused`、`cancelled` 或 `done` |
| `--goal <text>` | 專案的目的，或 `@file` |
| `--done <text>` | 什麼情況算完成，或 `@file` |
| `--plan <markdown>` | 僅限 `edit`：計畫，或 `@file` |
| `--budget <usd>` | 以美元計的花費上限 |
| `--deadline <date>` | 到期日，例如 `2026-12-31` |
| `--autonomous`、`--no-autonomous` | 讓機器人不經詢問持續工作 |

### 內容庫：`library`

內容庫存放你的機器人製作的檔案和頁面。

| 指令 | 功能 |
| --- | --- |
| `casama library list [options]` | 機器人製作的檔案和頁面 |
| `casama library show <id>` | 單一檔案或頁面的詳細資料 |
| `casama library download <id> [--out <path>]` | 將檔案或頁面儲存到這台電腦。`-O` 是 `--out` 的簡寫：檔案或資料夾（預設：以項目名稱存到目前資料夾）。 |
| `casama library duplicate <id>` | 建立副本 |
| `casama library rename <id> <new title>` | 設定新標題 |
| `casama library delete <id> --yes` | 刪除項目。30 天內可以復原，之後就會永久消失。 |
| `casama library restore <id>` | 復原過去 30 天內刪除的項目（請參閱 `list --deleted`） |

`library list` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--project <id>` | 只列出這個專案 |
| `--kind <kind>` | `page`、`image`、`video`、`audio`、`document` 或 `file` |
| `-s`、`--search <words>` | 搜尋標題 |
| `--bot <bot>` | 只列出這個機器人製作的 |
| `--deleted` | 顯示過去 30 天內刪除的項目 |
| `--limit <n>` | 數量，1 到 100 |

### 帳單：`billing`

| 指令 | 功能 |
| --- | --- |
| `casama billing show` | 方案、週期、席位和額度 |
| `casama billing usage` | 本月的計費用量和最近的額度紀錄 |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | 開始某個方案的結帳流程（週期預設為 `monthly`）。變更方案可能會向你收費，所以沒有 `--yes` 時只會說明將發生什麼。除非加上 `--no-browser`，否則會開啟結帳頁面。 |
| `casama billing portal [--no-browser]` | 開啟管理付款方式和發票的頁面。加上 `--no-browser` 時只會印出連結。 |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### 以檔案管理例行任務與技能：`files`

| 指令 | 功能 |
| --- | --- |
| `casama files export <folder>` | 將工作區的例行任務和技能寫入資料夾 |
| `casama files import <folder> [--dry-run]` | 從資料夾建立和更新例行任務與技能。任何檔案有錯誤時，會以代碼 1 結束。 |

兩者都限工作區管理員使用。`import` 會略過名稱以 `.` 開頭的檔案和資料夾（所以 `.git` 不受影響），絕不刪除任何東西，並以 `+` 表示已建立、`~` 表示已更新、`!` 表示錯誤。格式請參閱 [以檔案形式管理例行任務和技能](/develop/workspace-files)。

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### 網站與網域：`sites` 和 `domains`

| 指令 | 功能 |
| --- | --- |
| `casama sites list` | 工作區已發布的網站 |
| `casama sites publish <page id> [--name crumb] [--indexable]` | 將頁面發布到網路上的 `<name>.<sites zone>`；頁面會變成公開 |
| `casama sites unpublish <page id>` | 從網路上撤下；頁面會恢復為私人 |
| `casama domains list` | 網域及其狀態 |
| `casama domains show <domain>` | 主機、狀態和要新增的 DNS 紀錄，以及 DNS 目前顯示的內容 |
| `casama domains connect <name> [--page <page id>]` | 連接你擁有的網域（限管理員），並印出要新增的紀錄 |
| `casama domains check <domain>` | 立即檢查 DNS 和憑證 |
| `casama domains disconnect <domain>` | 中斷連線；購買的網域仍會維持註冊 |

`<domain>` 是名稱或 ID。購買、續約和轉出網域請在 App 中進行。請參閱 [網站與網域](/guide/sites-and-domains)。

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### 自行架設：`selfhost`

`selfhost` 會用 Docker Compose 安裝並執行 [自行架設](/self-hosting/) 的伺服器。它不需要原始碼：`install` 會下載發行版本。其他指令請從你的安裝資料夾執行，或用 `--dir <path>`（或 `CASAMA_SELFHOST_DIR`）指向該資料夾。`--dir` 要緊接在 `selfhost` 之後：`casama selfhost --dir /srv/casama status`。開啟遠端存取時，`up`、`down`、`status` 和 `logs` 會包含 Casama Link 連接器（其服務名稱為 `connector`）。

| 指令 | 功能 |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | 下載最新的發行版本、寫入其設定和機密、拉取映像檔並啟動伺服器 |
| `casama selfhost update` | 備份、安裝最新的發行版本並檢查其健康狀態；檢查失敗時會退回先前的映像檔 |
| `casama selfhost license` | 查看伺服器的授權，或為其提供授權。請參閱 [授權](/self-hosting/licenses) |
| `casama selfhost license personal` | 用你的 Casama 帳號取得免費的個人授權 |
| `casama selfhost cloud-models on [--workspace <name>]` | 讓伺服器的機器人使用 Casama Cloud 的模型，由你的某個 Casama 工作區付費。需要 CLI 以管理員身分登入該伺服器 |
| `casama selfhost cloud-models status` / `off` | 伺服器是否使用 Casama Cloud 的模型，以及由誰付費；`off` 會讓每個機器人改回原本使用的金鑰 |
| `casama selfhost up` | 啟動整套服務 |
| `casama selfhost down` | 停止整套服務；資料會保留 |
| `casama selfhost status` | 各服務及其健康狀態 |
| `casama selfhost logs [service...] [-f]` | 最後 200 行紀錄（預設服務：`api` 和 `worker`）；`-f` 會持續追蹤 |
| `casama selfhost backup [options]` | 將資料庫、其 Vault 金鑰、電腦封存檔、內容庫的檔案和 `.env` 備份到加上時間戳記的資料夾 |
| `casama selfhost restore <backup folder> [--identity <key file>]` | 還原備份。這會取代目前的資料。 |
| `casama selfhost remote on [options]` | 透過 Casama Link，為你自己電腦上的伺服器提供一個手機連得到的位址：不需要網域，也不需要開放連接埠。在瀏覽器中核准一組代碼後，整套服務會以該位址重新啟動。 |
| `casama selfhost remote off [-v]` | 改回只限這台電腦。連結和位址會保留供下次使用。 |
| `casama selfhost remote status` | 位址、從外部是否連得到，以及若連不到，是在哪裡中斷 |
| `casama selfhost remote link [options]` | 將擁有自己網域的伺服器連結到 Casama Cloud，讓它的通知能送達從 App Store 和 Google Play 下載的 App。不會產生位址。 |

`remote on` 和 `remote link` 的選項：

| 選項 | 意義 |
| --- | --- |
| `--name <name>` | 這台伺服器在 Casama Cloud 中的名稱（預設：這台機器的名稱） |
| `--relink` | 即使這台伺服器已有金鑰，也重新連結 |
| `--no-browser` | 只印出連結，不嘗試開啟瀏覽器 |
| `-v`、`--verbose` | 伺服器重新啟動時顯示安裝程式的輸出 |
| `--cloud <url>` | Casama Cloud 的位址，適用於你自己架設的雲端（或 `CASAMA_CLOUD_URL`） |
| `--invites`、`--no-invites` | 僅限 `remote on`。在遠端存取開啟期間，允許你邀請的人建立帳號，或關閉註冊。若省略：新位址預設關閉，已開啟的位址則維持不變。 |

`remote on` 需要整套服務正在執行，且你自己的帳號已在伺服器上：遠端存取會關閉註冊，而在那之前，第一個註冊的帳號就是伺服器的擁有者。請先在 App 中或用 `casama signup` 建立帳號。詳情請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access)。

`install` 選項：`--domain`（使用自動 HTTPS 的公開網域）或 `--local`（只限這台機器，使用一般 HTTP）。請參閱 [安裝在伺服器上](/self-hosting/server)。

`backup` 選項：

| 選項 | 意義 |
| --- | --- |
| `--out <folder>` | 備份存放位置（預設 `casama-backups`） |
| `--encrypt` | 用 [age](https://age-encryption.org) 加密每個檔案 |
| `--recipient <key>` | 用來加密的 age 公開金鑰（`age1...`）或 SSH 公開金鑰；可重複指定多個。也會從 `CASAMA_BACKUP_RECIPIENTS`（以逗號分隔）讀取。 |
| `--keep <n>` | 在 `--out` 中只保留最新的 `n` 份備份 |
| `--keep-days <n>` | 移除超過 `n` 天的備份。若同時使用 `--keep`，只有兩個條件都不符合的備份才會被移除。 |

加密需要安裝 `age` 程式。還原加密的備份需要 `--identity`（你的 age 身分檔案）。沒有 Vault 金鑰的備份仍可還原，但除非新機器已有原本的金鑰，否則儲存的機密（模型金鑰、應用程式登入）都必須重新輸入。備份排程和升級請參閱 [維運](/self-hosting/operations)。

### 開始專案：`init`

`init` 會為在 Casama 上開發建立專案骨架，並附上 `AGENTS.md`，告訴你的程式設計 Agent 該格式的規則和限制、如何檢查成果，以及文件在哪裡。它可離線運作，不需要登入。

| 指令 | 產生的內容 |
| --- | --- |
| `casama init plugin [folder]` | 一個 [Agent Plugins 1.0](/develop/plugins) 外掛程式：`plugin.json`、搭配 `server/` 中無相依套件的 Node MCP 伺服器的 `mcp.json`、`skills/<name>/` 中的一個技能、`README.md`，以及執行外掛程式檢查的 GitHub workflow |
| `casama init pack [folder]` | 一個 [組合包](/develop/packs)：上述外掛程式，再加上含有一個機器人、一個每週例行任務和一個問題的 `com.casama/` |
| `casama init skill [folder]` | 一個 [技能](/guide/skills)：以技能命名、含有 `SKILL.md` 的資料夾 |
| `casama init bot [folder]` | 一個 [機器人範本](/develop/bot-templates) `<name>.casama-bot.json`，附有範例技能和例行任務 |
| `casama init routine [folder]` | 一個 [例行任務檔案](/develop/workspace-files#routine-files) `<name>.md`，供 `casama files import` 使用 |

資料夾預設為目前資料夾，名稱則預設為資料夾名稱，轉成小寫並以連字號連接（`My Plugin` 會變成 `my-plugin`）。`--name <name>`（`-n`）可改為指定名稱：外掛程式或技能的名稱必須本身就是有效名稱；機器人或例行任務的名稱則是顯示名稱，檔案會以它命名。除非你傳入 `--force`，否則 `init` 絕不覆寫檔案；遇到既有檔案時，它不會寫入任何東西並以代碼 1 結束。它會印出寫入的檔案以及下一步該做什麼。

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

每份 `AGENTS.md` 都會指向 [llms.txt](https://docs.casama.ai/llms.txt)、相關頁面的 `.md` 版本、Casama 給 Claude Code 用的 Agent 工具包（`/plugin marketplace add casama-ai/casama`，再執行 `/plugin install casama-dev@casama`），以及位於 `https://api.casama.ai/mcp/docs` 的文件 MCP 伺服器。

### 從精選庫開始：`init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` 會將精選庫的初始機器人寫成 [機器人範本](/develop/bot-templates)（`<id>.casama-bot.json` 和 `AGENTS.md`），每個設定問題都填入預設答案。`casama init --from-gallery plugin/<id> [folder]` 會從 GitHub 複製經過審查的精選庫外掛程式資料夾，版本正是精選庫審查時的那個 commit。資料夾預設為項目的 ID。和其他 `init` 指令一樣，除非你傳入 `--force`，否則絕不覆寫檔案。用 `casama gallery search` 尋找 ID。

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### 組合包：`packs`

[組合包](/develop/packs) 一次安裝就能為工作區帶來機器人、技能、例行任務、應用程式和風格。

| 指令 | 功能 |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | 顯示組合包會帶來什麼：機器人、技能、例行任務、應用程式、風格、工具、問題、機密，以及它能存取什麼 |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | 安裝組合包。使用連結時，會安裝預覽中顯示的那個 commit；這台電腦上的資料夾則會以檔案形式傳送。若該工作區的組合包需由管理員核准，會回應 202 |
| `casama packs list` | 已安裝的組合包 |
| `casama packs update <pack id> [--yes] [--take kind:id]` | 以差異比較顯示較新的版本；`--yes` 會套用。你編輯過的內容會保留你的版本，除非 `--take` 指定了它 |
| `casama packs remove <pack id> [--delete-bots]` | 移除組合包；除非你另有指定，否則它的機器人和你編輯過的內容都會保留 |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | 將機器人轉成組合包資料夾，或 30 天有效的分享連結。看起來像金鑰的行會被列出；除非加上 `--ignore-findings`，否則 `--share` 會拒絕 |

和其他工作區指令一樣，全部都接受 `--org`。

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### 精選庫：`gallery`

| 指令 | 功能 |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | 在 [精選庫](https://gallery.casama.ai) 中搜尋技能、應用程式、例行任務、機器人、外掛程式、組合和風格。`--type`（`-t`）可以指定多次：`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`。會印出每個結果的類型和 ID、描述及頁面。 |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | 為無法上網的伺服器下載精選庫的副本：所有目錄檔案、`manifest.json`、`manifest.sig` 以及每個項目的檔案。 |

`mirror` 在寫入任何東西之前，會依 `manifest.json` 中的 SHA-256 檢查每個目錄檔案，並依目錄紀錄中的雜湊值檢查每個項目的檔案。提供公開金鑰（`--public-key` 或 `CASAMA_GALLERY_PUBLIC_KEY`）時，它也會檢查目錄的 Ed25519 簽章 `manifest.sig`，若簽章遺失或錯誤則拒絕。沒有金鑰時，它會說明這份副本未經簽章檢查。`--json-only` 會略過項目檔案。透過 HTTP 提供該資料夾，並將伺服器的 `GALLERY_URL` 設為其位址（請參閱 [設定](/self-hosting/configuration)）。

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

兩個指令都不需要登入。`--gallery <url>`（或 `CASAMA_GALLERY_URL`）可讓它們以及 `init --from-gallery` 指向另一個結構相同的目錄。

## 用 JSON 撰寫指令碼

加上 `--json` 時，指令會將結果以 JSON 印到 stdout，通常就是 API 本身的回應內容：

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` 和 `runs watch` 每行印出一個執行事件封裝（JSON Lines），格式與 [HTTP API 的事件](/develop/api#the-event-envelope) 相同：

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- 錯誤會以 `{"error": "<code>", "message": "..."}` 輸出到 stderr。有 API problem 代碼時就使用它（`forbidden`、`run_finished`……），否則使用 CLI 自己的代碼：`not_logged_in`、`org_required`、`org_not_found`、`bot_not_found`、`no_computer`、`auth_failed`、`two_step_failed`、`network_error`，以及 `http_<status>`（例如 `http_502`：伺服器回應的錯誤不是 problem 格式，通常是代理伺服器或位址錯誤）。較新的指令另外加入 `file_not_found`（`@file` 或檔案參數不存在）、`not_found`、`routine_not_found`、`app_not_found`、`connection_not_found`、`secret_not_found`、`no_emails`（`org invite-batch` 找不到任何地址）、`bad_bot_file`（`bot import`）、`connect_failed`、`connect_timeout` 和 `connect_expired`（`apps connect`）。`selfhost` 加入 `not_a_checkout`、`backup_failed`、`identity_required`、`not_a_backup`、`restore_failed`、`not_running` 和 `no_account`，`selfhost remote` 則會轉傳 Casama Cloud 的代碼（`plan_limit`、`suspended`、`link_expired`、`unreachable`……）。`init` 加入 `file_exists`。`gallery` 和 `init --from-gallery` 加入 `gallery_unavailable`、`gallery_item_not_found`、`gallery_item_retired`、`manifest_invalid`、`hash_mismatch`、`signature_missing`、`signature_invalid`、`plugin_source` 和 `plugin_too_big`。
- 提示輸入（密碼、兩步驟代碼）會先讀取環境變數，所以指令碼永遠不會卡在等待輸入：`CASAMA_EMAIL`、`CASAMA_PASSWORD`、`CASAMA_2FA_CODE`、`CASAMA_MODEL_KEY`。

### 環境變數

| 變數 | 用途 |
| --- | --- |
| `CASAMA_API_URL` | 未指定 `--api` 時使用的 API 位址 |
| `CASAMA_CONFIG_DIR` | 取代 `~/.config/casama` 的設定資料夾 |
| `CASAMA_EMAIL` | `login` 和 `signup` 的 `--email` |
| `CASAMA_PASSWORD` | `login` 和 `signup` 的密碼 |
| `CASAMA_2FA_CODE` | `login` 的兩步驟登入代碼 |
| `CASAMA_MODEL_KEY` | `credential add` 的金鑰 |
| `CASAMA_APP_KEY` | 未指定 `--api-key` 時，`apps connect --method api_key` 使用的 API 金鑰 |
| `CASAMA_SECRET_VALUE` | 未指定 `--value` 時，`secrets add` 和 `secrets fulfill` 使用的值 |
| `CASAMA_SELFHOST_DIR` | `selfhost` 使用的安裝資料夾 |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt` 的 age 收件者 |
| `CASAMA_CLOUD_URL` | 未指定 `--cloud` 時，`selfhost remote` 使用的 Casama Cloud 位址 |
| `CASAMA_GALLERY_URL` | 未指定 `--gallery` 時，`gallery` 和 `init --from-gallery` 使用的精選庫位址 |
| `CASAMA_GALLERY_PUBLIC_KEY` | 未指定 `--public-key` 時，`gallery mirror` 用來檢查 `manifest.sig` 的公開金鑰 |

## 結束代碼

| 代碼 | 意義 |
| --- | --- |
| 0 | 成功 |
| 1 | 發生錯誤（輸出到 stderr）、執行失敗（`chat`、`runs watch`）、金鑰無效（`credential test`），或檔案有錯誤（`files import`） |
| 64 | 用法錯誤：缺少參數或不明的選項 |
| 130 | 你在執行期間按了兩次 Ctrl+C |

大多數 `selfhost` 指令會以其執行的程式（`docker`）的代碼結束。

## 相關內容

- [HTTP API](/develop/api)：CLI 呼叫的對象
- [Dart SDK](/develop/sdk)：CLI 所使用的程式庫
- [以檔案形式管理例行任務和技能](/develop/workspace-files)
- [自行架設](/self-hosting/)
- [電腦](/guide/computers)
