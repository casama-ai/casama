# Agent 對 Agent（A2A）

[A2A](https://a2a-protocol.org) 是一套開放協定，讓 AI Agent 彼此交付任務。Casama 兩個方向都支援：

- **發布機器人**，讓外部 Agent（別家公司的 AI 助理、你自己的 Agent 框架或一段指令碼）可以交給它任務。
- **從機器人呼叫外部 Agent**，把它當成和其他工具一樣的工具來用。

Casama 透過 JSON-RPC 繫結實作 A2A 1.0 版：Agent Card 位於 `/.well-known/agent-card.json`，支援 `SendMessage`、`GetTask`、`CancelTask` 和 `ListTasks` 方法，以及文字訊息。目前還不提供串流和推播通知，Agent Card 上也會註明。

## 發布機器人

發布功能預設關閉，要分兩步開啟：

1. **為工作區開啟 A2A。** 擁有者或管理員在工作區設定中開啟 **Agent 對 Agent（A2A）**，或用 `PATCH /v1/orgs/{id}/settings` 設定 `a2a_enabled`。之後若關閉，所有機器人都會取消發布。
2. **發布機器人。** 管理該機器人的人在它的設定中開啟 **發布為 A2A Agent**，或呼叫 API：

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   工作區開關關閉時發布，會回應 409 `a2a_off`。`GET /v1/bots/{id}/a2a` 可讀取相同的狀態。發布和取消發布都會記錄在稽核紀錄中。

### 建立工作區 API 金鑰

呼叫端以 **工作區 API 金鑰** 驗證，也就是 [代管 MCP 端點](/guide/mcp) 使用的同一種 `ksk_...` 金鑰。擁有者或管理員可在工作區設定的 **連接 AI 應用程式** 下建立，或用 API 建立：

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

回應中的 `key` 只會顯示一次。用 `DELETE /v1/orgs/{id}/mcp-keys/{key_id}` 撤銷金鑰。

金鑰**以建立者的身分行事**，而且只限該工作區。因此用它送出的任務，執行起來就像那個人傳的訊息：套用機器人平常的核准、預算和動作規則，記錄在稽核紀錄中，也只能用在那個人可使用的機器人上。金鑰的擁有人離開工作區後，金鑰就會失效。

::: tip
請用權限符合呼叫端所需範圍的帳號來建立金鑰，並為每個呼叫端各建一把，這樣撤銷其中一把時不會影響其他的。
:::

### Agent Card

已發布機器人的 Card 是公開的（裡面沒有任何機密），所以任何 A2A 用戶端都能找到它：

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

描述取自機器人指令的開頭（最多 500 個字元），所以撰寫指令的前幾行時，要考慮到外部讀者。未發布的機器人會回應 404。

## 交給機器人任務

每次呼叫都是對 `/a2a/{bot id}` 發出的 JSON-RPC 2.0 `POST`，並以金鑰作為 bearer token。`A2A-Version` 標頭可省略；若有傳送，必須是 `1` 或 `1.x`。

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- 訊息需要 `role: "ROLE_USER"`，以及至少一個含 `text` 的部分。文字部分會串接起來，其他類型的部分會被忽略。
- 任務會在與機器人的對話中成為一次執行，由金鑰的擁有人建立，所以會像其他聊天一樣出現在 App 裡。
- **預設為阻塞式。** 呼叫最多會等 55 秒，直到機器人完成或需要核准。如果它還在工作，你會拿到任務目前的狀態；接著輪詢 `GetTask`。在 `params` 中傳入 `"configuration": {"returnImmediately": true}`，即可立刻取回任務。
- **後續訊息。** 在下一則訊息中帶上任務的 `contextId`（必須是 UUID），即可延續同一段對話，讓機器人記得你們討論過的內容。也可以傳送 `taskId`，延續該任務的對話。

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

結果就是任務本身。狀態變成 `TASK_STATE_COMPLETED` 後，答案會以名為 `answer` 的 artifact 和最終狀態訊息送達。

| Casama 執行狀態 | 任務狀態 |
| --- | --- |
| 排隊中 | `TASK_STATE_SUBMITTED` |
| 執行中、等待核准、等待有人接管 | `TASK_STATE_WORKING` |
| 已完成 | `TASK_STATE_COMPLETED` |
| 失敗 | `TASK_STATE_FAILED` |
| 已取消 | `TASK_STATE_CANCELED` |

機器人等待擁有者核准某個步驟時，狀態會維持 `TASK_STATE_WORKING`，狀態訊息為「Waiting for the bot's owner to approve a step.」。核准在 Casama 中進行，不經由 A2A。

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

取消執行，並以 `TASK_STATE_CANCELED` 傳回任務。已經結束的任務會回應錯誤 `-32002`。

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

傳回 `{"tasks": [...], "nextPageToken": ""}`：金鑰擁有人傳給這個機器人的任務，最新的在前，也可以只列出某個 `contextId` 中的任務。`pageSize` 為 1 到 100（預設 50）。沒有後續分頁。

### 錯誤

錯誤會以 JSON-RPC 錯誤傳回：

| 代碼 | HTTP 狀態 | 意義 |
| --- | --- | --- |
| `-32600` | 404 | 找不到該 ID 的已發布機器人 |
| `-32600` | 401 | 金鑰缺少、已撤銷或錯誤，或是來自其他工作區的金鑰 |
| `-32600` | 403 | 金鑰的擁有人無法使用這個機器人 |
| `-32600` | 200 | 不是有效的 JSON-RPC 請求 |
| `-32700` | 200 | 內容不是 JSON |
| `-32601` | 200 | 未知的方法 |
| `-32602` | 200 | 參數錯誤，例如訊息缺少 `ROLE_USER` 或文字 |
| `-32001` | 200 | 找不到任務（或不是你的） |
| `-32002` | 200 | 任務已經結束，無法取消 |
| `-32009` | 200 | 不支援的 `A2A-Version` |
| `-32603` | 200 | 伺服器發生錯誤 |

## 從機器人呼叫外部 Agent

任何發布 A2A 1.0 Agent Card 並提供 JSON-RPC 介面的 Agent，都能成為你機器人的工具，包括其他 Casama 伺服器上的機器人。

**在 App 中：** 新增一個類型為 **AI Agent（A2A）** 的連線，輸入 Agent 的位址或其 Agent Card 的網址，需要的話再填入存取 Token。接著把這個連線附加到要使用它的機器人上。

**使用 API：** 以 `kind: "a2a"` 建立整合，再把它附加到機器人：

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| 欄位 | 意義 |
| --- | --- |
| `name` | 小寫字母、數字和 `_`，以字母開頭，最多 40 個字元 |
| `config.url` | Agent 的位址（Casama 會加上 `/.well-known/agent-card.json`），或其 Agent Card 的完整網址（以 `.json` 結尾） |
| `secret` | 選填。以 `Authorization: Bearer <secret>` 傳送。存放在保險庫中，永遠不會傳回。 |

只有擁有者和管理員可以新增整合。Casama 會立即讀取 Agent Card 來檢查連線。

### 機器人會得到什麼

一個工具 `a2a.<name>.send`，其說明取自 Agent Card 的描述和技能，輸入如下：

| 輸入 | 意義 |
| --- | --- |
| `task` | 要做什麼，附上 Agent 需要的所有資訊（必填） |
| `context_id` | 延續先前與這個 Agent 的對話 |
| `task_id` | 回覆要求更多輸入的任務 |

工具會送出任務，然後每 1.5 秒檢查一次，直到任務完成、需要輸入或經過 10 分鐘。它會傳回 Agent 的答案（其 artifact 或最後一則狀態訊息）以及供後續使用的 `context_id`，並在 Agent 需要更多輸入、失敗或拒絕時告知。

這個工具屬於**中度風險**，所以在預設的自主程度下，機器人使用前可能會先詢問，例如在讀過不受信任的內容之後。你可以像調整任何連線的工具一樣，變更它的風險等級。請參閱 [自主程度與核准](/guide/autonomy)。

### 連接兩台 Casama 伺服器

讓一台伺服器上的機器人使用另一台上的機器人：

1. 在另一台伺服器上，發布該機器人並建立工作區 API 金鑰。
2. 在你的伺服器上，新增 A2A 連線，填入已發布機器人的位址（`https://other.example.com/a2a/<bot id>`），並以該金鑰作為存取 Token。

如果是兩個互相信任的人，[連結的機器人](/guide/bots-together#linked-bots) 更簡單：雙方在 App 中邀請或接受即可，不需要發布或金鑰。連結底層同樣使用 A2A，但用的是每條連結專屬的 Token，而不是工作區 API 金鑰，所以不論是否發布，連結的機器人都會在同一個 `/a2a/{bot id}` 位址回應。

## 限制

| 項目 | 限制 |
| --- | --- |
| `SendMessage` 等待時間 | 55 秒，之後輪詢 `GetTask` |
| `ListTasks` 每頁筆數 | 100（預設 50） |
| Card 描述 | 500 個字元 |
| 外部 Agent 工具等待時間 | 10 分鐘 |
| 取自 Card 的工具說明 | 1,024 個字元 |
| 訊息部分 | 僅限文字，輸入和輸出皆同 |

## 相關內容

- [代管 MCP](/guide/mcp)：從外部使用機器人的另一種方式，使用相同的金鑰
- [連線](/guide/connections)：新增和附加連線
- [自主程度與核准](/guide/autonomy)
- [機器人協同合作](/guide/bots-together)
- [HTTP API](/develop/api)
