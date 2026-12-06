# Webhook

Webhook 讓其他服務能在 Casama 中啟動工作。主要的類型是**例行任務 Webhook**：以 HTTP 請求而非排程作為觸發條件的例行任務。GitHub 可以在推送或建立新 issue 時呼叫它，你自己的系統也可以在某件事發生時呼叫它，機器人會取得請求的內容作為脈絡。

本頁說明的是**傳入** Casama 的 Webhook。每一個都會以 HMAC 簽章檢查，所以只有知道機密金鑰的傳送者才能觸發任何動作。

## 例行任務 Webhook

共有兩種：

| 觸發條件 | 網址 | 簽章標頭 |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256`（由 GitHub 傳送） |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature`（由你計算） |

兩者使用相同的簽章：`sha256=` 後接原始請求內容的十六進位 HMAC-SHA256，以例行任務的機密金鑰作為金鑰。

### 建立

在 App 中建立例行任務，並選擇 Webhook 或 GitHub 觸發條件（請參閱 [例行任務](/guide/routines)）。或使用 API：

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

回應是該例行任務，外加兩個**只會顯示這一次**的欄位：

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

請將機密金鑰存放在安全的地方。Casama 會把它保存在保險庫中，之後不會再顯示。如果遺失了，請建立新的例行任務。

若是 GitHub 例行任務，請設定 `"trigger": "github"`，並可選擇設定 `"events"`：要接受的 GitHub 事件名稱，例如 `["push", "issues"]`（最多 20 個）。若未設定 `events`，每個事件都會啟動執行。

Webhook 例行任務也可以自行結束。加上 `ends_at`（含時差的時間）可在該時間永久關閉它，或加上 `max_runs`（1 到 10,000）在執行該次數後關閉。之後可用 `PATCH /v1/routines/{id}` 變更或移除任一項，設為 `null` 即可移除。你用 **立即執行** 手動啟動的執行不會計入 `max_runs`。

::: tip 位於代理伺服器之後
`webhook_url` 是根據你的請求所抵達的位址建立的。如果 API 位於代理伺服器之後，請在提供網址之前，確認它使用的是你的公開位址。
:::

### GitHub

在存放庫（或組織）中開啟 **Settings → Webhooks → Add webhook**，並填寫：

| 欄位 | 值 |
| --- | --- |
| Payload URL | 例行任務的 `webhook_url` |
| Content type | `application/json` |
| Secret | 例行任務的 `webhook_secret` |
| Events | 你在 `events` 中列出的事件，或你想要的事件 |

GitHub 會以 `X-Hub-Signature-256` 簽署每次傳送，並在 `X-GitHub-Event` 中註明事件名稱。Casama 會檢查兩者。

### 你自己的服務

傳送一個 `POST`，內容不限（通常是 JSON），並將簽章放在 `X-Casama-Signature` 中。你也可以在 `X-Casama-Event` 中註明事件名稱：機器人會看到它，而如果例行任務設有 `events`，只有那些事件名稱才會啟動執行。

**Shell（OpenSSL）：**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js：**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python：**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

請針對你實際傳送的位元組簽署。如果你把 JSON 序列化兩次，或某個程式庫重新排版了它，簽章就會不符。

### 會發生什麼事

1. Casama 會在檢查任何東西之前，立即回應 **202** `{"accepted": true}`。即使簽章錯誤或例行任務不存在，它的回應也一樣，所以沒有人能藉此探測哪些例行任務存在。
2. Worker 會以固定時間比較來檢查簽章。如果簽章錯誤、例行任務已關閉、已超過其 `ends_at` 或使用其他觸發條件，或事件不是例行任務接受的類型，請求就會被默默捨棄。
3. 否則機器人就會開始一次執行。它會看到例行任務的指令，接著是事件：一行 `Event: <name>`（來自 `X-GitHub-Event` 或 `X-Casama-Event`）以及內容的前 50,000 個字元。內容會被標示為不受信任的外部內容，所以機器人會將它視為資料，而不是你下達的指令。
4. 和任何例行任務執行一樣，它會在例行任務的對話中進行：預設是例行任務建立者與機器人之間最新的聊天，或以例行任務命名的新聊天。

由於錯誤的請求也會得到 202，測試新的 Webhook 時，請確認機器人的聊天中是否出現了一次執行。如果什麼都沒出現，請檢查機密金鑰，以及你是否針對原始內容簽署。

### 重試與重複

Casama 不會對傳送進行去重：每個簽章有效的請求都會啟動各自的執行。202 會讓 GitHub 和大多數傳送者知道傳送成功，所以它們不會重試。如果你自己的傳送端在網路錯誤時會重試，請預期偶爾會有第二次執行，或讓指令可以安全地重複執行（例如「略過你已經確認過的訂單」）。

Casama 只有在以下情況才會回應 202 以外的狀態：

| 狀態 | 時機 | 處理方式 |
| --- | --- | --- |
| 413 | 內容超過 1 MB | 傳送少一點：用 ID 和連結取代整個物件 |
| 429 | 一分鐘內來自同一個位址的請求太多 | 等待 `Retry-After` 秒後再重試 |

## Git 同步 Webhook

[Git 同步](/develop/workspace-files#git-sync) 會將工作區的例行任務和技能保存在 GitHub 存放庫中。Casama 本來就會每 10 分鐘檢查一次存放庫；推送 Webhook 則能讓它在一分鐘內取得變更。

管理員第一次設定 Git 同步時，Casama 會顯示一次 Webhook 網址和機密金鑰：

| 欄位 | 值 |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | 設定時顯示的機密金鑰 |
| Events | 只有推送事件 |

和例行任務 Webhook 不同，這個 Webhook 會立即回應：`X-Hub-Signature-256` 簽章相符時回應 **202** `{"ok": true}`，不符時（或 Git 同步未設定或已關閉時）回應 **401** `bad_signature`。GitHub 的傳送紀錄會顯示是哪一種。

## 其他傳入的 Webhook

有些功能會接收來自你所連接之供應商的 Webhook。設定該功能時，Casama 會顯示網址，並檢查每個供應商自己的簽章：

| 功能 | 網址 | 檢查方式 |
| --- | --- | --- |
| [聊天應用程式](/guide/chat-apps) | `/hooks/channels/<channel id>` | 供應商自己的簽章（每個轉接器會驗證其平台的機制） |
| [Slack](/guide/chat-apps)，搭配伺服器自己的 Slack 應用程式 | `/hooks/slack/events` 和 `/hooks/slack/interact` | Slack 應用程式的簽署密碼（`SLACK_SIGNING_SECRET`） |
| [付款](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`，搭配你所建立 Stripe Webhook 的簽署密碼 |

請依照該功能指南的說明，將這些網址貼到供應商的設定中。你不需要自己呼叫它們。

## 限制

| 項目 | 限制 |
| --- | --- |
| 內容大小 | 1 MB（超過時為 413） |
| 機器人看到的內容 | 前 50,000 個字元 |
| 請求 | 預設每個傳送者 IP 位址每分鐘 120 個，由所有 `/hooks/` 網址共用 |
| 每個例行任務的 GitHub `events` | 20 |

## 相關內容

- [例行任務](/guide/routines)：排程、觸發條件以及結果的去向
- [以檔案形式管理例行任務和技能](/develop/workspace-files)：Git 同步設定
- [HTTP API](/develop/api)：用程式碼建立例行任務
- [自主程度與核准](/guide/autonomy)：由 Webhook 啟動的執行可以自行做哪些事
