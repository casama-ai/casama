---
description: "Casama 的架構：存放庫地圖、一則聊天訊息從 App 到機器人電腦再回來的路徑，以及安全邊界的位置。"
---

# Casama 的架構

本頁寫給想閱讀或修改 Casama 程式碼的人。它描繪存放庫的結構，追蹤一則聊天訊息從 App 到電腦再回來的過程，並說明安全邊界在哪裡。若要設定開發環境，請參閱 [為 Casama 做出貢獻](/develop/contributing)。

## 組成元件

Casama 伺服器由一小組服務組成，圍繞著一個 Postgres 資料庫：

| 服務                   | 功能                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | `/v1` 底下的 HTTP API、即時執行串流、傳入的 Webhook、A2A 和代管 MCP 伺服器 |
| **Worker**                | 執行機器人：每次執行都是一個持久的工作流程，即使當機或重新啟動也能延續                      |
| **Supabase**              | Postgres、Auth、Realtime 和 Vault。每個資料表都有資料列層級安全性                          |
| **Supervisor**            | 啟動、停止電腦並與其溝通。它是唯一能存取 Docker socket 的服務             |
| **電腦**             | 每台電腦一個容器，內含 `computerd`                                             |
| **Egress proxy**          | 每台電腦連上網際網路的通道。它會封鎖私人位址                               |
| **TURN 中繼**            | 傳送桌面電腦的即時畫面                                                     |
| **頁面伺服器**          | 從獨立的來源提供機器人製作的頁面                                                   |

API 和 worker 共用同一套 TypeScript 程式碼。`MODE=api` 提供 HTTP 服務，`MODE=worker` 執行工作流程。Casama Cloud 直接以 Node.js 執行 TypeScript 原始碼。自行架設的映像檔則包含打包並壓縮過的相同程式碼。

自行架設版本的 compose 檔案另外加入幾個選用服務：用於 [遠端存取](/self-hosting/remote-access) 的 `connector`、`backup`、用於網頁搜尋的 SearXNG、PDF 轉譯器、提供 HTTPS 的 Caddy，以及用於監控的 Prometheus 和 Grafana。

## 存放庫地圖

| 資料夾                  | 內容                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API（`src/api`，手錶路由在 `src/api/routes/watch.ts`）和 worker（`src/worker`）、帳務、Casama Link（`src/link`）以及頁面伺服器（`src/pages`） |
| `apps/supervisor`       | Supervisor 的 HTTP API 和終端機代理                                                                       |
| `packages/contracts`    | 所有路由和結構描述（Zod），包括手錶的（`src/watch.ts`、`src/routes/watch.ts`）。OpenAPI 文件和 Dart 用戶端都由它產生 |
| `packages/agent`        | Agent 執行環境：執行迴圈、脈絡建構、記憶、工具、模型閘道和整合；手錶的白話文字和快照（`src/watch.ts`） |
| `packages/db`           | 從遷移檔拉取的 Drizzle 結構描述、資料庫用戶端、`withUserSession` 和測試輔助工具           |
| `packages/domain`       | 不含 I/O 的純邏輯：角色、核准、預算、限制，以及手錶可以允許哪些風險（`src/watch.ts`）     |
| `packages/formats`      | 開發者格式及其檢查：技能、Agent Plugins、組合包、外掛程式卡片和即時卡片、精選庫的文件、機器人圖片（Apache-2.0） |
| `packages/safety`       | 安全規則：核准、動作規則、機器人在網站上絕不能做的事、角色、勿擾時段、機密遮蔽 |
| `packages/sandbox`      | 電腦供應者介面、Docker 供應者、`computerd` 用戶端和物件儲存                    |
| `packages/mcp`          | `@casama/mcp`，讓程式設計工具操作你機器人的 MCP 伺服器                                               |
| `packages/plugin-check` | `casama-plugin-check`，外掛程式檢查工具，也以 GitHub Action 形式執行                                              |
| `packages/evals`        | Agent 評估及其任務                                                                                  |
| `packages/observability`| 紀錄、OpenTelemetry 和錯誤回報                                                                         |
| `client`                | 適用於 iOS、Android、macOS、Windows、Linux 和網頁的 Flutter App                                                |
| `client/ios/CasamaWatch` | Apple Watch App（SwiftUI、watchOS 26）。旁邊的 `CasamaWatchWidgets` 包含其複雜功能、智慧型堆疊小工具和控制項；`Shared` 包含兩者共用的內容（API 用戶端、模型、金鑰儲存、文字） |
| `client/wear`           | Wear OS App：獨立的 Gradle 專案，所以建置手機版本時不會建置它。包含 Compose 畫面、資訊方塊、複雜功能和通知 |
| `client/lib/features/watch` | 手機端的手錶功能：讓手錶登入的橋接，以及「設定 → 手錶」                           |
| `dart/casama_api`       | 自動產生的 Dart REST 用戶端。請勿手動編輯                                                              |
| `dart/casama_sdk`       | [Dart SDK](/develop/sdk)：登入、型別化的執行事件、即時監看執行                                         |
| `dart/cli`              | [`casama` CLI](/develop/cli)                                                                                   |
| `dart/computerd`        | 每台電腦內的 Agent，在桌面輔助模式下也會在你自己的電腦上執行                                 |
| `supabase`              | 遷移檔（結構描述的唯一依據）和 `supabase/tests` 中的 pgTAP 測試。手錶金鑰在 `20270207100001_watch_keys.sql` |
| `infra`                 | Compose 檔案、電腦映像檔、egress proxy、TURN、遠端存取連接器、備份、Helm、監控    |
| `ee`                    | 採用獨立授權的企業功能：稽核紀錄匯出和 SAML 單一登入                            |
| `skills`                | 每台伺服器內建的技能                                                                               |
| `gallery`               | 精選庫網站：主題、桌布、技能、應用程式、初始機器人、例行任務點子和外掛程式                       |
| `site`                  | casama.ai 網站                                                                                              |
| `link-site`             | casama.link 自己的頁面：說明 Casama Link 位址是什麼，以及如何檢舉（D-317）                              |
| `docs-site`             | 這份文件（VitePress）                                                                                             |
| `deploy`                | 各託管平台的一鍵部署範本                                                                   |
| `examples`              | 一個範例外掛程式和一個範例 SDK App                                                                               |
| `scripts`               | 開發、測試和封裝用的指令碼。手錶 App 用的有：`package-wear.sh`、`test-watch-swift.sh`、`test-wear-kotlin.sh` |
| `docs`                  | 專案紀錄：架構筆記和決策紀錄                                                          |

## 一則聊天訊息的完整旅程

1. **App 送出訊息。** App 呼叫 `POST /v1/conversations/{id}/messages`。簡單的讀取和編輯會在資料列層級安全性的保護下直接送到 Supabase；任何需要執行工作的操作都經過 API。
2. **API 記錄訊息。** 在該使用者的資料庫工作階段中，API 會儲存訊息、建立一個排隊中的執行，並將 `agentRun` 工作流程加入佇列，以執行 ID 作為工作流程 ID。它會立刻以執行 ID 回應。
3. **Worker 執行它。** 某個 worker 接手這個工作流程。它會檢查這次執行是否被允許（預算、配額、是否已設定模型），喚回記憶並建構脈絡。
4. **模型回答。** 模型呼叫會經過模型閘道，遇到速率限制、伺服器錯誤和逾時時，會改用下一個模型。每次模型呼叫和工具呼叫都是獨立的持久步驟，所以當機的 worker 會從最後完成的步驟繼續，而不是從頭開始。
5. **工具操作電腦。** 當工具需要電腦（`shell.exec`、檔案、瀏覽器）時，worker 會請 supervisor 啟動或喚醒機器人的電腦，再把指令送到其中的 `computerd`。電腦從網際網路取得的任何內容都會經過 egress proxy。一次執行可能有第二個工作地點：它所代表的那個人自己的電腦，前提是那個人允許該機器人進入（桌面 App 在那裡執行 `computerd`，API 透過通道連到它）。`packages/agent/src/places.ts` 會算出一次執行的工作地點，每次電腦工具呼叫都會用 `where` 指定其中一個，或採用執行的預設地點；除非使用者另有選擇，預設地點一律是機器人自己的電腦。
6. **核准讓它暫停。** 如果工具呼叫需要某人核准，執行會發出 `approval.requested` 並持久地等待，不論要等多久。
7. **事件串流回來。** 每個步驟都會在一筆交易中附加一個有編號的執行事件。資料庫觸發程序會在 App 監聽的 Supabase Realtime 上廣播它，也會透過 Postgres `NOTIFY` 廣播，API 再將其轉送到 CLI 和 SDK 使用的 `/v1/runs/{id}/events` 伺服器推送事件串流。漏接事件的用戶端會依序號補齊。
8. **執行結束。** Worker 儲存答案、擷取新記憶、記錄用量並發出 `run.completed`。取消請求在串流期間半秒內就會被察覺，否則會在下一個步驟察覺。

例行任務、Webhook、聊天應用程式、A2A 呼叫和裝置觸發條件都以相同方式啟動執行：建立一次執行，並將同一個工作流程加入佇列。

## 資料模型重點

結構描述位於 `supabase/migrations`。你最先會遇到的資料表：

- **`organizations`**（工作區）、帶有角色（擁有者、管理員、成員）的 **`memberships`**，以及 **`profiles`**。幾乎所有其他資料列都帶有 `org_id`。
- **`bots`**，包含其指令、模型、自主程度和預設電腦。
- **`conversations`** 和 **`messages`**：聊天。一段對話可以包含多個機器人。
- **`runs`** 和 **`run_events`**：機器人每件工作一次執行，以及其不間斷的事件紀錄。
- **`computers`** 和 **`checkpoints`**：機器人的電腦及其儲存的狀態。
- **`memories`**、**`skills`**、**`routines`**、**`tasks`**、**`approvals`**、**`integrations`**、**`secrets`** 和 **`model_credentials`**。
- **`creations`**：內容庫，機器人製作的每樣東西（頁面、圖片、檔案）各一列。
- **`usage_ledger`**：每次模型呼叫和每一秒電腦使用時間，以及其費用。
- **`watch_keys`**：每支已登入的手錶一列（只存金鑰的指紋），另有存放登入碼的 **`watch_key_requests`**，以及記錄某人的手錶可以做什麼的 **`watch_prefs`**。

模型金鑰和具名機密存放在 Supabase Vault 中。資料表只保存對它們的參照。

## 安全邊界

- **工作區隔離由 Postgres 強制執行。** API 在 `withUserSession` 中執行每個請求，它會把交易切換為 `authenticated` 角色，並帶入呼叫者的 JWT claims。以 `is_member`、`has_role` 和 `can_access_bot` 等輔助函式建構的資料列層級安全性原則，決定那個人能看到什麼。即使路由有錯誤，也無法讀取其他工作區的資料列。
- **Worker 不是超級使用者。** 它以自己的資料庫角色連線，每個資料表都有明確的原則，無法繞過資料列層級安全性。新的資料表要用 `public.allow_worker` 授予它存取權。
- **機密永遠不會送到模型。** 金鑰透過 API 寫入 Vault，且永遠不會傳回。工具寫的是 `{{secret:NAME}}`，只有當目的地主機在該機密的允許清單上時，worker 才會換成實際值。每個事件、訊息和工具結果都會經過一個知道這次執行有哪些機密的遮蔽器。
- **不受信任的內容會被標記。** 網頁、檔案和工具輸出在模型的脈絡中會被標示為不受信任，而工具發出的 HTTP 請求在 DNS 解析後，會拒絕私人、loopback 和雲端中繼資料位址。
- **電腦受到嚴格限制。** 每台電腦以使用者 1000 的身分執行，根檔案系統為唯讀，移除所有 Linux capabilities，設定 `no-new-privileges` 和程序數上限，並位於自己的內部網路上。它唯一的對外通道是 egress proxy，且每台電腦有各自的憑證。只有 supervisor 握有 Docker socket。
- **Casama Cloud 的註冊限制集中在一個地方。** Supabase Auth 的「before user created」hook 中有一條規則：只有當地址在 `waitlist_entries` 中（經由批次、邀請碼或手動加入），或擁有有效的工作區邀請且還有可用席位時，才允許建立新帳號。活動代碼在 `invite_campaigns` 中，開關是 `signup_gate` 設定，另有一個 worker 迴圈負責寄出「You're in」郵件，並將註冊與其項目對應起來。它只存在於啟用帳務的地方，所以自行架設的伺服器永遠不會遇到。
- **有風險的動作需要人來決定。** `packages/safety` 中的核准規則會綜合考量機器人的自主程度、每個工具的風險，以及已授予的「一律允許」權限。
- **個人的電腦是借用，絕不指派。** 機器人的電腦一律是工作區的雲端電腦之一（資料庫觸發程序會防止 `bots.default_computer_id` 指向個人電腦）。個人的電腦只會在代表那個人進行的執行中成為工作地點，只限其允許清單上的機器人，且絕不用於背景執行（聊天應用程式、追蹤、Webhook）；例行任務只有在建立者設定後才能使用它。通道在每次呼叫時都會再次檢查允許清單。
- **機器人頁面有自己的來源。** 機器人發布的頁面從獨立的位址提供，並套用嚴格的內容安全性原則，所以頁面無法存取 App 的工作階段。
- **內容可在靜態時加密**，以工作區為單位，金鑰在本機或由 AWS KMS 包裝。

## 自動產生的程式碼

`packages/contracts` 是 API 的唯一來源。`pnpm gen` 會寫入 `packages/contracts/openapi.json`（以 [API 參考](/api/) 提供），並重新產生 `dart/casama_api` 和 SDK 的自動產生檔案。`pnpm --filter @casama/db pull` 會從資料庫重新產生 Drizzle 結構描述。只要有任何自動產生的檔案過時，CI 就會失敗。

## 為什麼會是這樣

存放庫中的 `docs/DECISIONS.md` 記錄每一項設計決策及其理由，從 `D-001` 開始編號。`docs/ARCHITECTURE.md` 是詳細的實際架構地圖，列出每項功能背後的檔案。在修改看起來是刻意設計的東西之前，請先搜尋這兩份文件。
