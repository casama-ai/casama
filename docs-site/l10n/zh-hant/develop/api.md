# HTTP API

Casama App 做的每件事都經過同一個 HTTP API，你也可以呼叫它：從 shell 指令碼、後端服務或你自己的 App。本頁說明所有請求的共通之處（驗證、錯誤、速率限制、冪等性），以及如何即時追蹤機器人的工作。每個端點和結構描述請參閱 [API 參考](/api/)。

路由只在一個地方定義，也就是 `packages/contracts` 中的 Zod 結構描述，OpenAPI 文件就是由它們產生。所以參考文件、Dart 用戶端和伺服器不會彼此脫節。

## 基礎網址與版本控制

使用你伺服器的 API 位址，例如 `https://casama.example.com`。所有路由都位於 `/v1` 底下：

```sh
curl https://casama.example.com/v1/config
```

| 路徑 | 說明 |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | 這台伺服器的 OpenAPI 3.1 文件 |
| `/docs` | 由該文件產生的互動式參考 |
| `/healthz` | 程序執行中時回傳 `{"status":"ok"}` |
| `/readyz` | 資料庫和其他相依服務有回應時回傳 200，沒有回應時回傳 503 |

`/v1` 前綴只會在破壞性變更時改變。在 `/v1` 內，新的欄位、端點和事件類型隨時可能出現，所以請忽略你不認得的欄位。伺服器的版本可在 `GET /v1/config` 的 `api_version` 和 `/openapi.json` 的 `info.version` 中找到。

## 公開設定

`GET /v1/config` 不需要登入。它會告訴用戶端除了 API 位址以外所需的一切：

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| 欄位 | 意義 |
| --- | --- |
| `supabase_url`、`supabase_anon_key` | 在哪裡以及如何登入（見下文） |
| `billing_enabled` | 這台伺服器是否套用方案和付費牆 |
| `default_models` | 每個模型供應商的預設模型 ID |
| `default_reasoning_effort` | `none`、`low`、`medium`、`high`、`xhigh` 或 `max` |
| `signup_proofs` | 新帳號必須附上的證明（如果有）：`app_check`、`pow` |
| `chatgpt_sign_in` | 這裡是否能連接 ChatGPT 方案 |
| `wallpapers_enabled` | 是否提供桌布相片搜尋 |
| `trace_url_template` | 開啟執行追蹤的位置，其中含有 `{trace_id}`，或為 `null` |
| `server_voice` | 伺服器自有金鑰涵蓋的語音功能：`live`、`read_aloud`、`dictation` |
| `google_client_ids` | Auth 接受的 Google 用戶端 ID，供 App 中 Google 自己的登入畫面使用 |
| `sign_in_codes` | 這台伺服器是否會產生掃描登入碼（見下文） |
| `signups_open` | 無法在這裡建立新帳號時為 `false`，此時用戶端應只提供登入 |
| `signups_by_invitation` | 新帳號是否只限這台伺服器上有人邀請的電子郵件地址。Casama Cloud 的註冊限制開啟時也會是 `true` |
| `signup_gate` | 只在 Casama Cloud 的註冊限制開啟時出現：`{ "mode": "invite_only", "waitlist_url": "…" }`。其他情況下不會出現 |

`default_reasoning_effort` 之後的欄位都是選用的，某些伺服器上可能沒有。

## 驗證

API 接受以 **Supabase 存取 Token**（JWT）作為 bearer token：

```http
Authorization: Bearer eyJhbGciOi...
```

登入 `/v1/config` 中指定的 Supabase Auth 伺服器即可取得。Casama 沒有自己的登入端點；它會驗證 Token 的簽章，並要求 `aud=authenticated` 和 `role=authenticated`。

### 使用電子郵件和密碼登入

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

回應中含有 `access_token`、`refresh_token` 和 `expires_in`（秒）。把存取 Token 傳給 Casama。在它過期前，用重新整理 Token 換取一組新的：

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

這些都是標準的 Supabase Auth 端點，所以任何 Supabase 用戶端程式庫也都能用。[Dart SDK](/develop/sdk) 和 [CLI](/develop/cli) 會幫你處理登入和重新整理，包括魔術連結驗證碼和兩步驟登入。

::: tip 兩步驟登入
工作區可以要求擁有者和管理員使用兩步驟登入。只用密碼登入取得的 Token 仍可用於其他所有操作，但在你驗證第二個要素（`aal2` 工作階段）之前，該工作區中的管理操作會回應 403 和代碼 `mfa_required`。
:::

### 那工作區 API 金鑰呢？

工作區 API 金鑰（`ksk_...`，由管理員在工作區設定中建立）不能用於 `/v1`。它們是給 [代管 MCP 端點](/guide/mcp) 和 [Agent 對 Agent](/develop/a2a) 呼叫使用的。若要用指令碼呼叫 REST API，請以某個人的身分登入（使用專用帳號很合適），並如上所示重新整理 Token。

### 不需要 Token 的端點

有幾個端點不需要 bearer token：

- `GET /v1/config`、`GET /v1/app-config`（擁有者的 [遠端 App 設定](/self-hosting/operations#remote-app-settings)）和 `GET /v1/signup/challenge`
- `GET /v1/join/preview` 和 `GET /v1/referral/preview`，在你加入前顯示邀請會開啟什麼
- [候補名單路由](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`，用掃描到的登入碼換取一次性登入 Token
- `/healthz` 和 `/readyz`
- `/hooks/` 底下的傳入 [Webhook](/develop/webhooks)，改為檢查簽章

有兩個 WebSocket 端點各自攜帶 Token，而不是使用 bearer token：電腦的即時畫面（`GET /v1/computers/{id}/stream`，Token 來自 `POST /v1/computers/{id}/stream-session`），以及桌面 App 的電腦連線（`GET /v1/local-computer/connect`）。

### 用代碼登入另一台裝置

當 `/v1/config` 中的 `sign_in_codes` 為 `true` 時，已登入的用戶端可以用 `POST /v1/auth/pairing-codes` 產生一次性代碼，並顯示為 QR 碼。另一台裝置把掃描到的代碼傳到 `POST /v1/auth/pairing-codes/redeem`，就會拿回一次性登入 Token。App 用這個方式讓手機登入透過 [Casama Link](/guide/casama-link) 連上的伺服器。

## 候補名單（Casama Cloud）

Casama Cloud 可以設定為只接受受邀的新帳號。下列路由只存在於那裡。沒有候補名單的伺服器（例如自行架設的伺服器）對這些路由一律回應 404 `waitlist_off`。註冊限制開啟時，`GET /v1/config` 會帶有 `signup_gate` 和 `signups_by_invitation: true`。

未登入時使用。前兩個需要解開註冊謎題（請參閱 `GET /v1/signup/challenge`）：

| 路由 | 功能 | 錯誤 |
| --- | --- | --- |
| `POST /v1/waitlist` | 將電子郵件地址加入候補名單。不會寄出任何郵件。對每個地址的回應都相同 | 400 `bad_email`、400 `disposable_email`、403 `proof_required`、404 `waitlist_off`、429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | 為某個電子郵件地址兌換邀請碼，之後該地址就能用任何登入方式註冊。接受 `email`，或改用 Apple 或 Google ID Token（見下文） | 400 `bad_email`、400 `disposable_email`、400 `bad_id_token`、400 `provider_off`、403 `proof_required`、404 `invite_not_found`、404 `waitlist_off`、429 `too_many_attempts`，無法取得 Apple 或 Google 的金鑰時為 503 |
| `GET /v1/invites/preview?code=` | 說明邀請碼是什麼，以及是否還有剩餘的邀請 | 404, 429 |
| `POST /v1/waitlist/leave` | 使用「You're in」郵件中的 Token，將地址從候補名單移除 | 400, 404, 429 |

代碼可以是成員的 6 字元代碼、活動代碼、「You're in」郵件中的一次性代碼（`XXXX-XXXX`，可再讓一個地址加入），或邀請連結。回應中的 `kind` 為 `personal`、`campaign` 或 `one_time`。

**使用 ID Token。** 若使用「透過 Apple 登入」和 Google 自己的登入畫面，請傳送 ID Token 代替 `email`，其中的地址就會獲准加入。Apple「隱藏我的電子郵件」地址就是這樣取得邀請的。之後再用同一個 Token 登入。

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

伺服器會以 Apple 或 Google 公開的金鑰檢查 Token 的簽章，並檢查發行者、到期時間和受眾（必須是 Auth 接受的用戶端 ID 之一：Apple 為 `APPLE_SIGNIN_APP_ID` 和 `APPLE_SIGNIN_SERVICES_ID`，Google 為 `GOOGLE_AUTH_CLIENT_ID`）。當 Token 帶有 `nonce` claim 時，請將原始 nonce 以 `token_nonce` 傳送：該 claim 必須是它的十六進位 SHA-256，與 Auth 的檢查方式相同。Google 地址必須經過驗證。

**註冊時。** 註冊可以在使用者中繼資料中帶上代碼，註冊 hook 會當場以同樣方式為註冊的地址兌換它。使用 supabase-js 或 supabase_flutter 時就是 `options.data.invite_code`（`data: { "invite_code": "SHOWHN-DEC8" }`）。已用完的代碼會把該地址加入候補名單，並以一般的說明文字拒絕註冊。電子郵件註冊仍需要 `signup_proof`，且會先檢查證明，再使用代碼。

僅限執行個體擁有者：

| 路由 | 功能 | 錯誤 |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | 數字、註冊限制、每日批次的最後一天（`stats.last_batch`），以及一頁項目 | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | 讓選定的項目或接下來 N 位加入。隨著「You're in」郵件寄出，他們才會獲准加入，且不會超過當天的人數 | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | 手動讓地址加入 | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | 移除一個項目。被移除的地址將無法再註冊 | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | 讀取註冊限制 | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | 開啟或關閉註冊限制，並設定其開放時間和人數。省略的欄位保留原值。15 秒內生效 | 400, 401, 403, 404 |

**每日批次。** 當 `daily_admit` 大於 0 時，worker 每天從 `batch_hour_utc`（UTC，預設 15）起，從候補名單中選出最多 `daily_admit` 人，且不超過當天「You're in」郵件（`daily_emails_max`）的容量。如果前一天很忙碌，它會跳過當天並通知執行個體擁有者：電腦在尖峰時用掉為其保留記憶體（`COMPUTER_HOST_MEMORY_GB`）的 7/9，或 Casama 金鑰上的模型花費超過 `OPENROUTER_DAILY_CAP_USD`（預設 50）的 60%。擁有者仍可手動讓人加入。 | `GET /v1/admin/invite-campaigns` | 列出活動邀請碼 | 401、403、404 | | `POST /v1/admin/invite-campaigns` | 建立有總數的活動代碼 | 400 `bad_code`、401、403、404，代碼已存在時為 409 | | `PATCH /v1/admin/invite-campaigns/{code}` | 變更代碼的總數、日期或名稱，或將其關閉 | 400、401、403、404 |

## 錯誤

錯誤採用 [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) problem details 格式，內容類型為 `application/problem+json`，並附有可供比對的固定 `code`：

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| 欄位 | 意義 |
| --- | --- |
| `code` | 固定且機器可讀。請比對這個欄位，而不是 `title` 或 `detail`。 |
| `status` | 重複一次 HTTP 狀態 |
| `title` | 該狀態的標準名稱 |
| `detail` | 給人看的一句話，內容可能會變。 |
| `instance` | 請求路徑 |
| `errors` | 用於 `validation_failed`：每個錯誤欄位一筆，附上以點分隔的 `path` |

常見代碼：

| 狀態 | 代碼 | 時機 |
| --- | --- | --- |
| 400 | `validation_failed` | 內容、查詢參數或路徑不符合結構描述 |
| 401 | `unauthorized` | 需要 bearer token 的路由沒有帶 Token |
| 401 | `invalid_token` | Token 格式錯誤、已過期或不是使用者 Token |
| 402 | `plan_limit`、`workspace_limit`、`paid_plan_required` | 已達方案限制（僅在啟用帳務時） |
| 402 | `out_of_credits` | 工作區的額度已用完，所以電腦無法啟動（僅在啟用帳務時） |
| 403 | `forbidden` | 你已登入，但無權執行這項操作 |
| 403 | `mfa_required` | 工作區要求這項操作使用兩步驟登入 |
| 403 | `email_unverified` | 啟動電腦前，請先確認你的電子郵件地址 |
| 403 | `workspace_suspended` | 執行個體擁有者已停權此工作區 |
| 403 | `computer_forbidden` | 個人電腦的檔案只限其擁有者和其允許的機器人存取 |
| 404 | `not_found` | 沒有這個路由 |
| 404 | `bot_not_found`、`org_not_found`、`conversation_not_found`…… | 該項目不存在，或你看不到它 |
| 409 | `run_finished` | 你嘗試取消一個已經結束的執行 |
| 409 | `device_offline` | 個人電腦的桌面 App 未連線 |
| 409 | `chat_private` | 含有個人裝置資料的聊天無法公開分享 |
| 422 | `idempotency_key_reused` | 這個 `Idempotency-Key` 已用於其他請求 |
| 429 | `rate_limited` | 請求太多；請參閱 `Retry-After` |
| 429 | `too_many_links` | 工作區今天建立的公開內容庫連結已達上限 |
| 500 | `internal_error` | 伺服器錯誤。請稍後重試；伺服器已記錄這個問題。 |
| 503 | `computer_unavailable` | 無法連上機器人的電腦（正在停止、喚醒或重新啟動）。請稍後重試。 |
| 503 | `capacity_full` | 伺服器目前沒有空間再啟動一台電腦。請過幾分鐘再試。 |

每個回應都帶有 `x-request-id` 標頭。傳送你自己的 `x-request-id` 可將請求和你的紀錄對應起來，回報問題時也請附上它。

## 速率限制

對 `/v1/*` 和 `/hooks/*` 的請求，會依每位已登入使用者（沒有 Token 時則依用戶端 IP 位址）以每分鐘為單位限制。預設為每分鐘 120 個請求；自行架設者可用 `RATE_LIMIT_PER_MINUTE` 調整。

超過限制時，API 會回應 429 和代碼 `rate_limited`，並附上以秒為單位的 `Retry-After` 標頭。等待那段時間後再重試。

計算區間是固定的一分鐘，保存在 API 程序的記憶體中，所以執行多個 API 程序的伺服器會分別計算每個程序。自行架設的伺服器所呼叫的 `/link/` 底下的 [Casama Link](/guide/casama-link) 路徑，限制是十倍。

## 冪等性金鑰

網路錯誤在所難免。若要重試 `POST`、`PUT`、`PATCH` 或 `DELETE` 而不重複執行，請傳送 `Idempotency-Key` 標頭，其值由你為每個動作產生一次（UUID 就很好用）：

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- 第一個非伺服器錯誤（狀態碼低於 500）的回應會被儲存，使用同一個金鑰的重試會拿回相同的狀態和內容，並附上 `idempotent-replayed: true` 標頭。
- 金鑰屬於已登入的使用者，保留 24 小時。
- 將金鑰重複用於不同的方法或路徑，會回應 422 `idempotency_key_reused`。
- 金鑰最多 255 個字元；更長的會回應 400 `validation_failed`。沒有 Token 的請求和 `GET` 請求會忽略這個標頭。

## 清單與分頁

大多數清單端點會在一個回應中傳回你能看到的所有內容，並包在一個物件裡：

```json
{ "items": [ { "id": "..." } ] }
```

有幾個清單有分頁，各自採用適合的方式：

| 清單 | 分頁方式 |
| --- | --- |
| 執行事件（`GET /v1/runs/{id}/events`） | 依序號：`after_seq` 和 `limit`（請見 [下文](#read-events-after-the-fact)） |
| 內容庫（`GET /v1/creations`） | 依游標：將回應中的 `next_cursor` 當作 `cursor` 傳回，直到它變成 `null` |
| 聊天的訊息（`GET /v1/conversations/{id}/thread`） | 不帶 `limit` 時傳回整個分支。帶 `limit`（最多 500）時傳回最新的訊息；加上 `before=<message id>` 可取得前一頁 |

[API 參考](/api/) 列出每個端點的參數。

## 執行與即時事件

你傳送訊息時，機器人會開始一次**執行**：一件工作，從讀取你的訊息到最後的回答。執行的每個步驟都是一個**事件**，按順序儲存。你可以事後讀取，也可以在執行進行時以串流接收。

### 事件封裝

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| 欄位 | 意義 |
| --- | --- |
| `v` | 協定版本，目前為 `1` |
| `run_id`、`bot_id` | 哪次執行、哪個機器人 |
| `seq` | 每次執行依序為 1、2、3……，沒有間隔 |
| `ts` | 發生時間 |
| `type` | 事件類型 |
| `payload` | 依 `type` 而定 |

請忽略你不認得的事件類型：新的類型會在不變更版本的情況下加入。

### 事件類型

大多數用戶端會用到的：

| 類型 | Payload | 意義 |
| --- | --- | --- |
| `run.started` | `trigger`、`model`、`computer_id` | 執行開始 |
| `message.delta` | `message_id`、`text` | 機器人回覆的一部分；請附加 `text` |
| `message.completed` | `message_id`、`content` | 回覆已完成；`content` 是所有部分的完整清單 |
| `tool.started` | `call_id`、`tool`、`args_redacted` | 機器人開始使用工具 |
| `tool.output` | `call_id`、`chunk` | 執行中工具的輸出，例如 shell 指令 |
| `tool.completed` | `call_id`、`result_preview`、`artifact_path`、`duration_ms` | 工具已完成 |
| `tool.failed` | `call_id`、`error_code`、`message` | 工具失敗；執行通常會繼續 |
| `approval.requested` | `approval_id`、`tool`、`args_redacted`、`risk`、`expires_at` | 機器人正在等待有人核准某個步驟 |
| `approval.resolved` | `approval_id`、`decision`、`decided_by` | `approved`、`denied` 或 `expired` |
| `usage` | `tokens_in`、`tokens_out`、`cost_usd` | 這次執行的累計總數 |
| `notice` | `code`、`message` | 關於這次執行，使用者應該知道的事 |
| `run.completed` | `final_message_id` | 已完成。最後一個事件。 |
| `run.failed` | `error_code`、`message` | 已失敗。最後一個事件。 |
| `run.cancelled` | `cancelled_by` | 已取消。最後一個事件。 |

你可能還會看到：`secret.requested` 和 `secret.resolved`（機器人要求提供機密）、`takeover.requested` 和 `takeover.resolved`（機器人請人接管它的電腦）、`lease.changed`、`computer.state`、`checkpoint.created`、`subrun.started` 和 `subrun.completed`（交給助手的工作）、`memory.written`、`skill.loaded`、`model.fallback`、`device.access_requested`、`device.data_used`、`local_mcp.sign_in_needed`（使用者電腦上的某個伺服器需要對方登入）、`mcp.question` 和 `mcp.question_resolved`（已連線的 MCP 伺服器向使用者提問；用 `POST /v1/mcp-questions/{id}/answer` 回答）、`ui.shown`（聊天中的互動式卡片），以及 `screen.pointer`（機器人即將在自己電腦螢幕上點按或輸入的位置：在寬 `width`、高 `height` 的畫面中的 `x` 和 `y`，在該步驟之前送出，用來在螢幕上繪製游標）。[API 參考](/api/) 以結構描述（`RunEvent`）列出每種 payload。

### 事後讀取事件

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq`（預設 0）會傳回 `seq` 較大的事件。`limit` 為 1 到 1000（預設 500）。若要分頁，請將 `after_seq` 設為你拿到的最後一個 `seq` 再呼叫一次。`run_status` 是執行目前的狀態：`queued`、`running`、`waiting_approval`、`waiting_takeover`、`completed`、`failed` 或 `cancelled`。

### 即時串流事件（SSE）

對同一個端點傳送 `Accept: text/event-stream`，即可取得 [伺服器推送事件](https://html.spec.whatwg.org/multipage/server-sent-events.html) 串流：

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- 串流會先送出 `after_seq` 之後的所有已儲存事件，接著在事件發生時即時送出。
- 每個 `run_event` 都以事件的 `seq` 作為其 SSE `id`。
- 沒有任何動靜時，每 15 秒會收到一個 `ping` 事件。忽略它即可。
- 伺服器會在 `run.completed`、`run.failed` 或 `run.cancelled` 之後關閉串流。如果執行已經結束，你會收到已儲存的事件，接著串流就會關閉。

**重新連線。** 如果連線中斷，請將 `Last-Event-ID` 標頭設為你最後處理的 `seq`（或使用 `?after_seq=`）重新連線。你會剛好收到錯過的事件。事件在送出前就已儲存，所以只要你追蹤 `seq`，就不會遺漏，也不會重複收到。Dart SDK 的 `watchRun` 會幫你處理這件事，並帶有退避機制。

::: details App：Supabase Realtime
Casama App 改用 Supabase Realtime 接收即時事件（私人主題 `run:<run id>`），並從 `GET /v1/runs/{id}/events?after_seq=` 補齊缺漏。對指令碼和伺服器來說，SSE 是較簡單的選擇。
:::

### 核准

當執行等待 `approval.requested` 事件時，有權限的人可以核准或拒絕：

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` 為 `approved` 或 `denied`；加上 `"always_allow": true`，這個機器人以後使用這個工具時就不再詢問。拒絕只會讓該步驟失敗，機器人會繼續進行。管理員機器人的核准（名稱為 `admin.*` 的工具）需要執行個體擁有者的一般登入工作階段，且無法設為一律允許（[管理員機器人](/guide/workspaces#the-admin-bot)）；`GET` 和 `PUT /v1/admin/admin-bot` 可讀取和設定由哪個機器人擔任。`GET /v1/approvals?org_id=...&status=pending` 會列出等待中的項目。風險如何決定哪些操作要先詢問，請參閱 [自主程度與核准](/guide/autonomy)。

### 取消執行

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API 會回應 202 和該執行，worker 會在約兩秒內停止它（以及它啟動的所有輔助執行）。之後執行會以 `run.cancelled` 事件結束。取消已經結束的執行會回應 409 `run_finished`。

## 內容庫

機器人製作、你可以再次開啟的所有東西（頁面、圖片、影片、聲音、文件和保留的檔案）都是**作品**，列在內容庫中。列出工作區的作品，最新的在前：

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

可用 `kind`（`page`、`image`、`video`、`audio`、`document` 或 `file`）、`bot_id`、`conversation_id`、`project_id`、`pinned=true`，或在 `q` 中加入搜尋字詞來篩選。`sort=opened` 會依你最近開啟的順序列出。`limit` 為 1 到 100（預設 40）。

用 `GET /v1/creations/{id}` 讀取單一作品。其位元組來自 `GET /v1/creations/{id}/content`（圖片、影片和聲音；支援單一位元組範圍），`has_cover` 為 true 時卡片圖片來自 `/cover`，`has_preview` 為 true 時文件的 PDF 來自 `/preview`。

用 `PATCH` 變更誰可以看到它：

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` 為 `private`、`workspace`（所有成員）或 `public`（任何持有連結的人）。公開連結只會出現在這次回應的 `public_url` 中；再次設為公開會產生新連結，舊連結隨即失效。同一個 `PATCH` 也能重新命名（`title`）、釘選（`pinned`）或歸入某個專案（`project_id`）。`DELETE` 會立即隱藏它，30 天內可用 `POST /v1/creations/{id}/restore` 復原。

公開連結會在伺服器的頁面位址開啟一個唯讀檢視器，不執行任何指令碼。圖片、影片、聲音和 PDF 會直接顯示在頁面中；其他檔案則改為下載。

## 匯出或分享聊天

將聊天下載為 Markdown（預設）或 JSON。內容只包含你看得到的部分：

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

為它建立公開的唯讀連結：

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

只有開始這段聊天的人，或管理其機器人的人，才能分享它。再次分享會產生新連結；`{"public": false}` 會關閉連結並傳回 `{"url": null}`。含有裝置個人資料的聊天會回應 409 `chat_private`。

## 心情回應

和 App 一樣，用一個表情符號回應訊息。每人每則訊息只能有一個回應：換成另一個表情符號會取代你原本的回應。

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

對同一路徑使用 `DELETE` 可收回你的回應。`GET …/messages/$MESSAGE/reactions` 會列出所有回應，附上該人或機器人的名稱和圖片。`GET /v1/conversations/{id}/thread` 中的每則訊息都帶有 `reactions`，依表情符號分組，最多的在前；`users` 包含前 20 位。

心情回應不會啟動執行；機器人下次在該聊天中工作時才會看到。錯誤：文字不是剛好一個表情符號時為 400 `invalid_emoji`，工具步驟和其他使用者不會讀的訊息為 400 `not_reactable`，404 `message_not_found`，每分鐘變更超過 60 次為 429 `rate_limited`。正在監看聊天的 App 會在其 Realtime 主題上收到 `message_reaction` 廣播。

## 找到你要的東西

[API 參考](/api/) 依標籤將端點分組。主要群組如下：

| 領域 | 路徑 |
| --- | --- |
| 工作區、成員、邀請、設定 | `/v1/orgs`、`/v1/orgs/{id}/...`、`/v1/join`、`/v1/me` |
| 機器人及其記憶 | `/v1/bots`、`/v1/bots/{id}/...` |
| 聊天與執行 | `/v1/conversations`、`/v1/runs`、`/v1/approvals`、`/v1/search` |
| 例行任務、工單、追蹤 | `/v1/routines`、`/v1/tasks`、`/v1/watchers` |
| 電腦 | `/v1/computers`、`/v1/local-devices` |
| 內容庫與頁面 | `/v1/creations`、`/v1/pages`、`/v1/projects` |
| 連線與模型金鑰 | `/v1/integrations`、`/v1/apps`、`/v1/credentials` |
| 技能與外掛程式 | `/v1/skills`、`/v1/plugins` |
| 用量與帳務 | `/v1/usage`、`/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`、`/v1/admin/remote-access` |
| 執行個體擁有者 | `/v1/admin/...` |

## 逐步範例：從 shell 與機器人聊天

這裡用 `curl` 和 `jq` 把所有內容串起來。你需要在伺服器上有帳號，以及一個你可以使用的機器人。

**1. 登入。**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. 找到你的工作區和機器人。**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. 開始對話。**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. 傳送訊息。** API 會回應 202 以及它啟動的執行。

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

回應中也有 `message_id` 和 `conversation_id`。如果機器人原本就在這段對話中工作，`joined` 會是 `true`，`run_id` 就是那次執行：它會在下一個步驟前讀取你的訊息。

**5. 串流這次執行**，並在回覆送達時印出：

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. 檢查結果。** `GET /v1/runs/{id}` 會傳回執行的狀態、Token、費用和任何錯誤；`GET /v1/conversations/{id}/thread` 會傳回對話的訊息，最舊的在前。

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## 限制

| 項目 | 限制 |
| --- | --- |
| 請求 | 預設每位使用者或每個 IP 位址每分鐘 120 個（`RATE_LIMIT_PER_MINUTE`） |
| `Idempotency-Key` | 255 個字元；保留 24 小時 |
| 訊息 `text` | 100,000 個字元 |
| 每則訊息的附件數 | 10 |
| 每頁執行事件數 | 1,000（預設 500） |
| 每頁內容庫項目數 | 100（預設 40） |
| 每頁聊天訊息數 | 500 |
| 新的公開內容庫連結 | 每個工作區每天 20 個 |
| 群組聊天中的機器人數 | 10 |

## 相關內容

- [API 參考](/api/)：所有端點和結構描述
- [Dart SDK](/develop/sdk)：具備登入和 `watchRun` 的型別化用戶端
- [CLI](/develop/cli)：在終端機中使用同一個 API
- [Webhook](/develop/webhooks)：從其他服務啟動例行任務
- [Agent 對 Agent（A2A）](/develop/a2a)：用工作區 API 金鑰呼叫機器人
- [代管 MCP](/guide/mcp)：從 AI 應用程式使用機器人
