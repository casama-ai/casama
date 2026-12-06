# Agent 间通信（A2A）

[A2A](https://a2a-protocol.org) 是一个开放协议，让 AI Agent 之间可以互相分派任务。Casama 在两个方向上都支持它：

- **发布机器人**，让外部 Agent（别家公司的助手、你自己的 Agent 框架、一段脚本）可以给它分派任务。
- **从机器人调用外部 Agent**，把它当作和其他工具一样的工具来用。

Casama 通过 JSON-RPC 绑定实现了 A2A 1.0 版：位于 `/.well-known/agent-card.json` 的 Agent Card，`SendMessage`、`GetTask`、`CancelTask` 和 `ListTasks` 这几个方法，以及文本消息。目前还不支持流式传输和推送通知；Agent Card 中也写明了这一点。

## 发布机器人

发布功能默认关闭，开启需要两步：

1. **为工作区开启 A2A。** 所有者或管理员在工作区设置中开启 **Agent-to-agent (A2A)**，或通过 `PATCH /v1/orgs/{id}/settings` 设置 `a2a_enabled`。之后关闭它会取消发布所有机器人。
2. **发布机器人。** 管理该机器人的人在它的设置中开启 **Publish as an A2A agent**，或调用 API：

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

   在工作区开关关闭时发布，会返回 409 `a2a_off`。`GET /v1/bots/{id}/a2a` 可读取同样的状态。发布和取消发布都会记录在审计日志中。

### 创建工作区 API 密钥

调用方使用**工作区 API 密钥**进行身份验证，也就是[托管 MCP 端点](/guide/mcp)所用的同一种 `ksk_...` 密钥。所有者或管理员可以在工作区设置的 **Connect AI apps** 下创建，或使用 API：

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

响应中的 `key` 只显示一次。用 `DELETE /v1/orgs/{id}/mcp-keys/{key_id}` 撤销密钥。

密钥**以创建它的人的身份行事**，且仅限于该工作区。因此，用它发送的任务就像那个人发来的消息一样运行：沿用机器人平常的批准、预算和操作规则，记录在审计日志中，并且只能用于那个人可以使用的机器人。密钥的创建者离开工作区后，密钥即失效。

::: tip
请用访问权限与调用方应能触及的范围相符的账号来创建密钥，并给每个调用方单独一个密钥，这样撤销其中一个时不会影响其他调用方。
:::

### Agent Card

已发布机器人的 Card 是公开的（不包含任何机密），因此任何 A2A 客户端都能发现它：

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

描述取自机器人指令的开头部分（最多 500 个字符），所以写指令的前几行时要考虑到外部读者。未发布的机器人会返回 404。

## 给机器人发送任务

每次调用都是向 `/a2a/{bot id}` 发送的 JSON-RPC 2.0 `POST` 请求，并以密钥作为 Bearer Token。`A2A-Version` 请求头是可选的；如果发送，其值必须是 `1` 或 `1.x`。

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

- 消息需要包含 `role: "ROLE_USER"`，并且至少有一个带 `text` 的部分。多个文本部分会被拼接起来；其他类型的部分会被忽略。
- 任务会成为与该机器人对话中的一次执行，由密钥对应的人创建，所以它会像其他聊天一样显示在应用中。
- **默认是阻塞的。** 调用最多等待 55 秒，直到机器人完成或需要批准。如果它仍在工作，你会拿到任务的当前状态；之后轮询 `GetTask`。在 `params` 中传入 `"configuration": {"returnImmediately": true}` 可立即拿回任务。
- **后续消息。** 在下一条消息中发送任务里的 `contextId`（必须是 UUID），即可继续同一段对话，机器人会记得你们聊过的内容。也可以发送 `taskId` 来继续该任务所在的对话。

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

返回结果就是任务本身。当状态变为 `TASK_STATE_COMPLETED` 时，答案会以名为 `answer` 的 Artifact 以及最终状态消息的形式返回。

| Casama 执行状态 | 任务状态 |
| --- | --- |
| 排队中 | `TASK_STATE_SUBMITTED` |
| 运行中、等待批准、等待有人接管 | `TASK_STATE_WORKING` |
| 已完成 | `TASK_STATE_COMPLETED` |
| 失败 | `TASK_STATE_FAILED` |
| 已取消 | `TASK_STATE_CANCELED` |

当机器人等待其拥有者批准某个步骤时，状态保持为 `TASK_STATE_WORKING`，状态消息为 "Waiting for the bot's owner to approve a step."。批准在 Casama 中进行，而不是通过 A2A。

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

取消这次执行，并以 `TASK_STATE_CANCELED` 状态返回任务。已经结束的任务会返回错误 `-32002`。

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

返回 `{"tasks": [...], "nextPageToken": ""}`：密钥对应的人发给此机器人的任务，按时间从新到旧排列，可选择只返回某个 `contextId` 中的任务。`pageSize` 为 1 到 100（默认 50）。没有后续分页。

### 错误

错误以 JSON-RPC 错误的形式返回：

| 代码 | HTTP 状态 | 含义 |
| --- | --- | --- |
| `-32600` | 404 | 没有该 ID 的已发布机器人 |
| `-32600` | 401 | 密钥缺失、已撤销或错误，或是来自其他工作区的密钥 |
| `-32600` | 403 | 密钥对应的人无法使用此机器人 |
| `-32600` | 200 | 不是有效的 JSON-RPC 请求 |
| `-32700` | 200 | 请求体不是 JSON |
| `-32601` | 200 | 未知方法 |
| `-32602` | 200 | 参数错误，例如消息中没有 `ROLE_USER` 或文本 |
| `-32001` | 200 | 找不到任务（或任务不属于你） |
| `-32002` | 200 | 任务已经结束，无法取消 |
| `-32009` | 200 | 不支持的 `A2A-Version` |
| `-32603` | 200 | 服务器出错 |

## 从机器人调用外部 Agent

任何发布了带 JSON-RPC 接口的 A2A 1.0 Agent Card 的 Agent，都可以成为你的机器人的工具，包括其他 Casama 服务器上的机器人。

**在应用中：** 添加一个类型为 **AI Agent（A2A）** 的连接，输入该 Agent 的地址或其 Agent Card 的 URL，如有需要再填写访问令牌。然后把这个连接关联到需要使用它的机器人。

**使用 API：** 创建一个 `kind: "a2a"` 的集成，然后将其关联到机器人：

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

| 字段 | 含义 |
| --- | --- |
| `name` | 小写字母、数字和 `_`，以字母开头，最多 40 个字符 |
| `config.url` | Agent 的地址（Casama 会自动加上 `/.well-known/agent-card.json`），或其 Agent Card 的完整 URL（以 `.json` 结尾） |
| `secret` | 可选。以 `Authorization: Bearer <secret>` 发送。存储在保管库中，永远不会返回。 |

只有所有者和管理员可以添加集成。Casama 会立即读取 Agent Card 来检查连接。

### 机器人能得到什么

一个工具 `a2a.<name>.send`，其描述取自 Agent Card 的描述和技能，输入如下：

| 输入 | 含义 |
| --- | --- |
| `task` | 要做什么，以及 Agent 需要的所有信息（必填） |
| `context_id` | 继续与此 Agent 之前的对话 |
| `task_id` | 回复一个请求更多输入的任务 |

该工具发送任务后，每 1.5 秒检查一次，直到任务完成、需要输入或超过 10 分钟。它会返回 Agent 的答案（其 Artifact 或最后一条状态消息）以及用于后续消息的 `context_id`，并在 Agent 需要更多输入、失败或拒绝时说明。

该工具属于**中等风险**，因此在默认的自主程度下，机器人使用它之前可能会先问你，例如在它读过不可信内容之后。你可以像修改其他连接的工具一样修改它的风险等级。参见[自主程度与批准](/guide/autonomy)。

### 连接两台 Casama 服务器

要让一台服务器上的机器人使用另一台服务器上的机器人：

1. 在另一台服务器上，发布该机器人并创建一个工作区 API 密钥。
2. 在你的服务器上，添加一个 A2A 连接，填入已发布机器人的地址（`https://other.example.com/a2a/<bot id>`），并将该密钥作为访问令牌。

如果是互相信任的两个人，[关联机器人](/guide/bots-together#linked-bots)更简单：双方在应用中邀请或接受即可，无需发布或密钥。关联在底层同样使用 A2A，但每个关联有自己的 Token，而不是工作区 API 密钥，因此无论是否发布，关联的机器人都在同一个 `/a2a/{bot id}` 地址上响应。

## 限制

| 项目 | 上限 |
| --- | --- |
| `SendMessage` 等待时间 | 55 秒，之后轮询 `GetTask` |
| `ListTasks` 每页数量 | 100（默认 50） |
| Card 描述 | 500 个字符 |
| 外部 Agent 工具等待时间 | 10 分钟 |
| 来自 Card 的工具描述 | 1,024 个字符 |
| 消息部分 | 仅文本，输入和输出均是 |

## 相关内容

- [托管 MCP](/guide/mcp)：从外部使用机器人的另一种方式，使用相同的密钥
- [连接](/guide/connections)：添加和关联连接
- [自主程度与批准](/guide/autonomy)
- [机器人协作](/guide/bots-together)
- [HTTP API](/develop/api)
