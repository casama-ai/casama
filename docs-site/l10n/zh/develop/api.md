# HTTP API

Casama 应用所做的一切都通过同一个 HTTP API 完成，你也可以调用它：从 Shell 脚本、后端服务或你自己的应用中。本页介绍所有请求的共同点（身份验证、错误、速率限制、幂等性），以及如何实时跟踪机器人的工作。所有端点和数据结构请参见 [API 参考](/api/)。

路由只在一处定义，即 `packages/contracts` 中的 Zod 数据结构，OpenAPI 文档由它们生成。因此参考文档、Dart 客户端和服务器不会彼此脱节。

## Base URL 与版本控制

使用你服务器的 API 地址，例如 `https://casama.example.com`。所有路由都位于 `/v1` 之下：

```sh
curl https://casama.example.com/v1/config
```

| 路径 | 说明 |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | 本服务器的 OpenAPI 3.1 文档 |
| `/docs` | 由该文档生成的交互式参考 |
| `/healthz` | 进程运行时返回 `{"status":"ok"}` |
| `/readyz` | 数据库和其他依赖有响应时返回 200，否则返回 503 |

`/v1` 前缀只在出现破坏性变更时才会改变。在 `/v1` 之内，新的字段、端点和事件类型随时可能出现，所以请忽略你不认识的字段。服务器的版本可在 `GET /v1/config` 的 `api_version` 和 `/openapi.json` 的 `info.version` 中找到。

## 公开配置

`GET /v1/config` 无需登录。它会告诉客户端除 API 地址之外所需的一切：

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

| 字段 | 含义 |
| --- | --- |
| `supabase_url`、`supabase_anon_key` | 在哪里以及如何登录（见下文） |
| `billing_enabled` | 此服务器上是否启用方案和付费墙 |
| `default_models` | 每个模型提供商的默认模型 ID |
| `default_reasoning_effort` | `none`、`low`、`medium`、`high`、`xhigh` 或 `max` |
| `signup_proofs` | 新账号必须附带的证明（如有）：`app_check`、`pow` |
| `chatgpt_sign_in` | 是否可以在这里连接 ChatGPT 方案 |
| `wallpapers_enabled` | 是否可以搜索壁纸照片 |
| `trace_url_template` | 打开执行追踪的地址，其中包含 `{trace_id}`，或为 `null` |
| `server_voice` | 服务器自身密钥支持的语音功能：`live`、`read_aloud`、`dictation` |
| `google_client_ids` | Auth 接受的 Google 客户端 ID，用于应用中 Google 自带的登录面板 |
| `sign_in_codes` | 此服务器是否生成扫码登录码（见下文） |
| `signups_open` | 无法在这里创建新账号时为 `false`，此时客户端应只提供登录 |
| `signups_by_invitation` | 新账号是否仅限于此服务器上有人邀请过的邮箱地址。在 Casama Cloud 的注册限制开启期间也为 `true` |
| `signup_gate` | 仅在 Casama Cloud 的注册限制开启时出现：`{ "mode": "invite_only", "waitlist_url": "…" }`。否则不存在 |

`default_reasoning_effort` 之后的字段是可选的，某些服务器上可能没有。

## 身份验证

API 接受 **Supabase 访问令牌**（JWT）作为 Bearer Token：

```http
Authorization: Bearer eyJhbGciOi...
```

登录 `/v1/config` 中指定的 Supabase Auth 服务器即可获得令牌。Casama 没有自己的登录端点；它会验证令牌的签名，并要求 `aud=authenticated` 和 `role=authenticated`。

### 使用邮箱和密码登录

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

响应中包含 `access_token`、`refresh_token` 和 `expires_in`（秒）。把访问令牌发送给 Casama。在它过期之前，用刷新令牌换取一对新的令牌：

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

这些都是标准的 Supabase Auth 端点，所以任何 Supabase 客户端库也都适用。[Dart SDK](/develop/sdk) 和 [CLI](/develop/cli) 会替你处理登录和刷新，包括魔法链接验证码和两步登录。

::: tip 两步登录
工作区可以要求其所有者和管理员使用两步登录。仅凭密码登录获得的令牌仍可用于其他所有操作，但在你验证第二重因素（一个 `aal2` 会话）之前，该工作区中的管理员操作会返回 403，代码为 `mfa_required`。
:::

### 工作区 API 密钥呢？

工作区 API 密钥（`ksk_...`，由管理员在工作区设置中创建）不能用于 `/v1`。它们用于[托管 MCP 端点](/guide/mcp)和 [Agent 间通信](/develop/a2a)调用。对于调用 REST API 的脚本，请以某个人的身份登录（专用账号就很合适），并按上文所示刷新令牌。

### 无需令牌的端点

少数端点不需要 Bearer Token：

- `GET /v1/config`、`GET /v1/app-config`（所有者的[远程应用设置](/self-hosting/operations#remote-app-settings)）和 `GET /v1/signup/challenge`
- `GET /v1/join/preview` 和 `GET /v1/referral/preview`，在你加入之前显示邀请会开启什么
- [候补名单路由](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`，用扫描到的登录码换取一次性登录令牌
- `/healthz` 和 `/readyz`
- `/hooks/` 下的入站 [Webhook](/develop/webhooks)，它们改为校验签名

有两个 WebSocket 端点使用自己的令牌，而不是 Bearer Token：电脑的实时画面（`GET /v1/computers/{id}/stream`，令牌来自 `POST /v1/computers/{id}/stream-session`），以及桌面应用的电脑连接（`GET /v1/local-computer/connect`）。

### 用验证码登录另一台设备

当 `/v1/config` 中的 `sign_in_codes` 为 `true` 时，已登录的客户端可以用 `POST /v1/auth/pairing-codes` 生成一次性验证码，并以二维码显示。另一台设备把扫描到的验证码发送到 `POST /v1/auth/pairing-codes/redeem`，换回一个一次性登录令牌。应用借此让手机登录通过 [Casama Link](/guide/casama-link) 访问的服务器。

## 候补名单（Casama Cloud）

Casama Cloud 可以只通过邀请接受新账号。下面的路由只存在于那里。没有候补名单的服务器（例如自托管服务器）对其中每一个都会返回 404 `waitlist_off`。注册限制开启期间，`GET /v1/config` 会带有 `signup_gate` 和 `signups_by_invitation: true`。

未登录状态。前两个需要先解出注册验证题（参见 `GET /v1/signup/challenge`）：

| 路由 | 作用 | 错误 |
| --- | --- | --- |
| `POST /v1/waitlist` | 将邮箱地址加入候补名单。不发送邮件。对任何地址的响应都相同 | 400 `bad_email`、400 `disposable_email`、403 `proof_required`、404 `waitlist_off`、429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | 为某个邮箱地址兑换邀请码，之后该地址可以用任何登录方式注册。接受 `email`，或改用 Apple 或 Google ID 令牌（见下文） | 400 `bad_email`、400 `disposable_email`、400 `bad_id_token`、400 `provider_off`、403 `proof_required`、404 `invite_not_found`、404 `waitlist_off`、429 `too_many_attempts`，无法获取 Apple 或 Google 的密钥时返回 503 |
| `GET /v1/invites/preview?code=` | 说明邀请码是什么，以及是否还有剩余邀请名额 | 404, 429 |
| `POST /v1/waitlist/leave` | 使用 "You're in" 邮件中的令牌，将地址从候补名单中移除 | 400, 404, 429 |

邀请码可以是成员的 6 位字符代码、活动代码、"You're in" 邮件中的一次性代码（`XXXX-XXXX`，可再邀请一个地址），或邀请链接。响应中的 `kind` 为 `personal`、`campaign` 或 `one_time`。

**使用 ID 令牌。** 对于“通过 Apple 登录”和 Google 自带的登录面板，请发送 ID 令牌而不是 `email`，令牌中的地址即会获准加入。Apple 的“隐藏邮件地址”就是这样获得邀请的。之后用同一个令牌登录。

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

服务器会根据 Apple 或 Google 公布的密钥校验令牌的签名，并校验其签发方、有效期和受众（必须是 Auth 接受的客户端 ID 之一：Apple 为 `APPLE_SIGNIN_APP_ID` 和 `APPLE_SIGNIN_SERVICES_ID`，Google 为 `GOOGLE_AUTH_CLIENT_ID`）。如果令牌带有 `nonce` 声明，请将原始 nonce 作为 `token_nonce` 发送：该声明必须是其十六进制的 SHA-256，与 Auth 的校验方式一致。Google 地址必须经过验证。

**注册时。** 注册请求可以在用户元数据中携带邀请码，注册钩子会当场以同样的方式为注册地址兑换它。在 supabase-js 或 supabase_flutter 中即为 `options.data.invite_code`（`data: { "invite_code": "SHOWHN-DEC8" }`）。如果邀请码已用完，该地址会被加入候补名单，注册会以常规提示被拒绝。邮箱注册仍需提供 `signup_proof`，并且会先校验证明，再使用邀请码。

仅限实例所有者：

| 路由 | 作用 | 错误 |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | 统计数据、注册限制、每日批次的最后一天（`stats.last_batch`）以及一页条目 | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | 放行选定的条目，或接下来的 N 个。随着 "You're in" 邮件发出而放行，绝不超过当天的数量 | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | 手动放行地址 | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | 删除条目。被删除的地址将无法再注册 | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | 读取注册限制 | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | 开启或关闭注册限制，并设置开放时间和数量。未提供的字段保持原值。15 秒内生效 | 400, 401, 403, 404 |

**每日批次。** 当 `daily_admit` 大于 0 时，worker 每天从 `batch_hour_utc`（UTC，默认 15）开始，从候补名单中选出最多 `daily_admit` 人，绝不超过当天 "You're in" 邮件（`daily_emails_max`）的余量。如果前一天很繁忙，它会跳过当天，并向实例所有者发送通知：繁忙指电脑在高峰时用掉了为其预留内存（`COMPUTER_HOST_MEMORY_GB`）的 7/9，或使用 Casama 密钥的模型花费超过了 `OPENROUTER_DAILY_CAP_USD`（默认 50）的 60%。所有者仍可手动放行。 | `GET /v1/admin/invite-campaigns` | 列出活动邀请码 | 401、403、404 | | `POST /v1/admin/invite-campaigns` | 创建带总数的活动代码 | 400 `bad_code`、401、403、404，代码已存在时返回 409 | | `PATCH /v1/admin/invite-campaigns/{code}` | 修改代码的总数、日期或名称，或将其关闭 | 400、401、403、404 |

## 错误

错误采用 [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) 问题详情格式，内容类型为 `application/problem+json`，并带有可供匹配的稳定 `code`：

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

| 字段 | 含义 |
| --- | --- |
| `code` | 稳定、机器可读。请根据它匹配，而不是 `title` 或 `detail`。 |
| `status` | HTTP 状态，重复一次 |
| `title` | 该状态的标准名称 |
| `detail` | 给人看的一句话。可能会变。 |
| `instance` | 请求路径 |
| `errors` | 用于 `validation_failed`：每个有问题的字段一条，附带以点分隔的 `path` |

常见代码：

| 状态 | 代码 | 何时出现 |
| --- | --- | --- |
| 400 | `validation_failed` | 请求体、查询参数或路径与数据结构不符 |
| 401 | `unauthorized` | 需要 Bearer Token 的路由上没有提供令牌 |
| 401 | `invalid_token` | 令牌格式错误、已过期，或不是用户令牌 |
| 402 | `plan_limit`、`workspace_limit`、`paid_plan_required` | 达到了方案的限制（仅在启用计费时） |
| 402 | `out_of_credits` | 工作区额度已用完，因此电脑无法启动（仅在启用计费时） |
| 403 | `forbidden` | 你已登录，但无权执行此操作 |
| 403 | `mfa_required` | 工作区要求此操作使用两步登录 |
| 403 | `email_unverified` | 启动电脑前，请先确认你的邮箱地址 |
| 403 | `workspace_suspended` | 实例所有者已暂停此工作区 |
| 403 | `computer_forbidden` | 个人电脑的文件仅供其拥有者及其允许的机器人使用 |
| 404 | `not_found` | 没有这个路由 |
| 404 | `bot_not_found`、`org_not_found`、`conversation_not_found`…… | 该对象不存在，或你无权查看 |
| 409 | `run_finished` | 你试图取消一次已经结束的执行 |
| 409 | `device_offline` | 个人电脑的桌面应用未连接 |
| 409 | `chat_private` | 包含个人设备数据的聊天无法公开分享 |
| 422 | `idempotency_key_reused` | 该 `Idempotency-Key` 已用于另一个请求 |
| 429 | `rate_limited` | 请求过多；请参见 `Retry-After` |
| 429 | `too_many_links` | 工作区已达到每日公开资料库链接的数量上限 |
| 500 | `internal_error` | 服务器出现 Bug。请稍后重试；服务器已记录该问题。 |
| 503 | `computer_unavailable` | 无法连接机器人的电脑（正在停止、唤醒或重启）。请稍后重试。 |
| 503 | `capacity_full` | 服务器目前没有余量启动另一台电脑。请过几分钟再试。 |

每个响应都带有 `x-request-id` 请求头。你可以发送自己的 `x-request-id`，把请求与你的日志关联起来，报告问题时也请附上它。

## 速率限制

对 `/v1/*` 和 `/hooks/*` 的请求按每分钟、每个已登录用户（没有令牌时按客户端 IP 地址）进行限制。默认每分钟 120 个请求；自托管用户可通过 `RATE_LIMIT_PER_MINUTE` 修改。

超过限制时，API 返回 429，代码为 `rate_limited`，并附带以秒为单位的 `Retry-After` 请求头。等待相应时间后再重试。

计数窗口是保存在 API 进程内存中的固定一分钟，因此运行多个 API 进程的服务器会分别计数。`/link/` 下供自托管服务器调用的 [Casama Link](/guide/casama-link) 路径，限额是普通的十倍。

## 幂等键

网络错误难免发生。要重试 `POST`、`PUT`、`PATCH` 或 `DELETE` 而不重复执行，请发送 `Idempotency-Key` 请求头，其值由你为每个操作生成一次（UUID 就很好用）：

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- 第一个不是服务器错误（状态低于 500）的响应会被保存，使用同一个键的重试会得到相同的状态和响应体，并带有请求头 `idempotent-replayed: true`。
- 键归属于已登录用户，保留 24 小时。
- 将同一个键用于不同的方法或路径，会返回 422 `idempotency_key_reused`。
- 键最长 255 个字符；更长的键会返回 400 `validation_failed`。没有令牌的请求以及 `GET` 请求会忽略该请求头。

## 列表与分页

大多数列表端点会在一个响应中返回你能看到的所有内容，并包装在一个对象里：

```json
{ "items": [ { "id": "..." } ] }
```

少数列表会分页，各自采用最合适的方式：

| 列表 | 分页方式 |
| --- | --- |
| 执行事件（`GET /v1/runs/{id}/events`） | 按序号：`after_seq` 和 `limit`（见[下文](#read-events-after-the-fact)） |
| 资料库（`GET /v1/creations`） | 按游标：把响应中的 `next_cursor` 作为 `cursor` 传回，直到它为 `null` |
| 聊天的消息（`GET /v1/conversations/{id}/thread`） | 不带 `limit` 时返回整个分支。带 `limit`（最多 500）时返回最新的消息；加上 `before=<message id>` 可获取它之前的一页 |

[API 参考](/api/)列出了每个端点的参数。

## 执行与实时事件

当你发送消息时，机器人会开始一次**执行**：从读取你的消息到给出最终答案的一段工作。执行的每一步都是一个**事件**，按顺序保存。你可以事后读取它们，也可以在执行进行时以流的形式接收。

### 事件信封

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

| 字段 | 含义 |
| --- | --- |
| `v` | 协议版本，当前为 `1` |
| `run_id`、`bot_id` | 哪次执行、哪个机器人 |
| `seq` | 每次执行内为 1、2、3……，没有间断 |
| `ts` | 发生时间 |
| `type` | 事件类型 |
| `payload` | 取决于 `type` |

忽略你不认识的事件类型：新增类型不会改变版本号。

### 事件类型

大多数客户端关心的类型：

| 类型 | 载荷 | 含义 |
| --- | --- | --- |
| `run.started` | `trigger`、`model`、`computer_id` | 执行开始 |
| `message.delta` | `message_id`、`text` | 机器人回复的一部分；追加 `text` |
| `message.completed` | `message_id`、`content` | 回复已完成；`content` 是完整的部分列表 |
| `tool.started` | `call_id`、`tool`、`args_redacted` | 机器人开始使用某个工具 |
| `tool.output` | `call_id`、`chunk` | 运行中工具的输出，例如 Shell 命令 |
| `tool.completed` | `call_id`、`result_preview`、`artifact_path`、`duration_ms` | 工具已完成 |
| `tool.failed` | `call_id`、`error_code`、`message` | 工具失败；执行通常会继续 |
| `approval.requested` | `approval_id`、`tool`、`args_redacted`、`risk`、`expires_at` | 机器人正在等待有人批准某个步骤 |
| `approval.resolved` | `approval_id`、`decision`、`decided_by` | `approved`、`denied` 或 `expired` |
| `usage` | `tokens_in`、`tokens_out`、`cost_usd` | 该次执行的累计数据 |
| `notice` | `code`、`message` | 关于这次执行、需要让人知道的事 |
| `run.completed` | `final_message_id` | 已完成。最后一个事件。 |
| `run.failed` | `error_code`、`message` | 已失败。最后一个事件。 |
| `run.cancelled` | `cancelled_by` | 已取消。最后一个事件。 |

你还可能看到：`secret.requested` 和 `secret.resolved`（机器人请求了一项机密）、`takeover.requested` 和 `takeover.resolved`（机器人请人接管它的电脑）、`lease.changed`、`computer.state`、`checkpoint.created`、`subrun.started` 和 `subrun.completed`（交给助手的工作）、`memory.written`、`skill.loaded`、`model.fallback`、`device.access_requested`、`device.data_used`、`local_mcp.sign_in_needed`（此人电脑上的某个服务器需要其登录）、`mcp.question` 和 `mcp.question_resolved`（已连接的 MCP 服务器向此人提了个问题；用 `POST /v1/mcp-questions/{id}/answer` 回答）、`ui.shown`（聊天中的交互式卡片），以及 `screen.pointer`（机器人即将在自己电脑屏幕上点击或输入的位置：在 `width` × `height` 的画面中的 `x` 和 `y`，在该步骤之前发送，用于在屏幕上绘制光标）。[API 参考](/api/)以数据结构（`RunEvent`）列出了所有载荷。

### 事后读取事件

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq`（默认 0）返回 `seq` 更大的事件。`limit` 为 1 到 1000（默认 500）。要分页，请将 `after_seq` 设为你拿到的最后一个 `seq` 再次调用。`run_status` 是该执行当前的状态：`queued`、`running`、`waiting_approval`、`waiting_takeover`、`completed`、`failed` 或 `cancelled`。

### 实时流式接收事件（SSE）

向同一个端点发送 `Accept: text/event-stream`，即可获得[服务器发送事件](https://html.spec.whatwg.org/multipage/server-sent-events.html)流：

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

- 流会先发送 `after_seq` 之后已保存的所有事件，然后在事件发生时发送实时事件。
- 每个 `run_event` 以该事件的 `seq` 作为其 SSE `id`。
- 没有任何动静时，每 15 秒会收到一个 `ping` 事件。忽略即可。
- 服务器会在 `run.completed`、`run.failed` 或 `run.cancelled` 之后关闭流。如果执行早已结束，你会收到已保存的事件，然后流关闭。

**重新连接。** 如果连接断开，请重新连接，并将 `Last-Event-ID` 请求头设为你处理过的最后一个 `seq`（或使用 `?after_seq=`）。你会恰好收到错过的那些事件。事件在发送之前就已保存，因此只要你跟踪 `seq`，就不会丢失也不会重复。Dart SDK 的 `watchRun` 会替你做这件事，并带有退避重试。

::: details 应用：Supabase Realtime
Casama 应用则通过 Supabase Realtime（私有主题 `run:<run id>`）获取实时事件，并从 `GET /v1/runs/{id}/events?after_seq=` 补齐缺漏。对于脚本和服务器，SSE 是更简单的选择。
:::

### 批准

当执行因 `approval.requested` 事件而等待时，有权限的人会批准或拒绝它：

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` 为 `approved` 或 `denied`；加上 `"always_allow": true` 后，此机器人使用该工具时将不再询问。拒绝只会让这一步失败，机器人会继续工作。管理员机器人的批准（名为 `admin.*` 的工具）需要实例所有者的正常登录会话，且不能设为始终允许（[管理员机器人](/guide/workspaces#the-admin-bot)）；`GET` 和 `PUT /v1/admin/admin-bot` 用于读取和设置由哪个机器人担任。`GET /v1/approvals?org_id=...&status=pending` 列出待处理的批准。风险等级如何决定哪些操作需要询问，参见[自主程度与批准](/guide/autonomy)。

### 取消执行

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API 返回 202 和该执行，worker 会在约两秒内停止它（以及它启动的所有助手执行）。随后执行以 `run.cancelled` 事件结束。取消一次已经结束的执行会返回 409 `run_finished`。

## 资料库

机器人制作的、你可以再次打开的所有内容（页面、图片、视频、音频、文档和保存的文件）都是一个**作品**，列在资料库中。按从新到旧列出工作区的作品：

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

可以用 `kind`（`page`、`image`、`video`、`audio`、`document` 或 `file`）、`bot_id`、`conversation_id`、`project_id`、`pinned=true` 或 `q` 中的搜索词进行筛选。`sort=opened` 会按你最近打开的顺序列出。`limit` 为 1 到 100（默认 40）。

用 `GET /v1/creations/{id}` 读取单个作品。它的字节内容来自 `GET /v1/creations/{id}/content`（图片、视频和音频；支持一个字节范围），当 `has_cover` 为 true 时其卡片图片来自 `/cover`，当 `has_preview` 为 true 时文档的 PDF 来自 `/preview`。

用 `PATCH` 修改谁可以查看它：

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` 可以是 `private`、`workspace`（所有成员）或 `public`（任何拥有链接的人）。公开链接只会在这一次响应的 `public_url` 中出现；再次设为公开会生成新链接，旧链接随即失效。同一个 `PATCH` 还可以重命名（`title`）、置顶（`pinned`）或将其归入某个项目（`project_id`）。`DELETE` 会立即隐藏它，`POST /v1/creations/{id}/restore` 可在 30 天内将其恢复。

公开链接会在服务器的页面地址上打开一个只读查看器，不运行任何脚本。图片、视频、音频和 PDF 直接在页面中显示；其他文件则会下载。

## 导出或分享聊天

将聊天下载为 Markdown（默认）或 JSON。其中只包含你能看到的内容：

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

为它创建一个公开的只读链接：

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

只有发起聊天的人或管理其机器人的人才能分享。再次分享会生成新链接；`{"public": false}` 会关闭链接并返回 `{"url": null}`。包含设备个人数据的聊天会返回 409 `chat_private`。

## 表情回应

像在应用中一样，用一个表情符号回应某条消息。每人对每条消息只能有一个回应：换一个表情会替换你原来的回应。

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

对同一路径使用 `DELETE` 可撤回你的回应。`GET …/messages/$MESSAGE/reactions` 列出所有回应，以及回应者（人或机器人）的名字和头像。`GET /v1/conversations/{id}/thread` 中的每条消息都带有 `reactions`，按表情分组，数量多的在前；`users` 包含前 20 个人。

表情回应永远不会启动执行；机器人下次在该聊天中工作时会看到它。错误：文本不是恰好一个表情符号时返回 400 `invalid_emoji`，对工具步骤以及其他不供人阅读的消息返回 400 `not_reactable`，404 `message_not_found`，以及每分钟变更超过 60 次时返回 429 `rate_limited`。正在关注该聊天的应用会在其 Realtime 主题上收到 `message_reaction` 广播。

## 快速了解各部分

[API 参考](/api/)按标签对端点分组。主要分组：

| 领域 | 路径 |
| --- | --- |
| 工作区、成员、邀请、设置 | `/v1/orgs`、`/v1/orgs/{id}/...`、`/v1/join`、`/v1/me` |
| 机器人及其记忆 | `/v1/bots`、`/v1/bots/{id}/...` |
| 聊天与执行 | `/v1/conversations`、`/v1/runs`、`/v1/approvals`、`/v1/search` |
| 例行任务、工单、追踪 | `/v1/routines`、`/v1/tasks`、`/v1/watchers` |
| 电脑 | `/v1/computers`、`/v1/local-devices` |
| 资料库与页面 | `/v1/creations`、`/v1/pages`、`/v1/projects` |
| 连接与模型密钥 | `/v1/integrations`、`/v1/apps`、`/v1/credentials` |
| 技能与插件 | `/v1/skills`、`/v1/plugins` |
| 用量与账单 | `/v1/usage`、`/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`、`/v1/admin/remote-access` |
| 实例所有者 | `/v1/admin/...` |

## 演练：在 Shell 中与机器人聊天

下面用 `curl` 和 `jq` 把所有内容串起来。你需要在该服务器上有一个账号，以及一个你可以使用的机器人。

**1. 登录。**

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

**2. 找到你的工作区和机器人。**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. 开始对话。**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. 发送消息。** API 返回 202 以及它启动的执行。

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

响应中还包含 `message_id` 和 `conversation_id`。如果机器人已经在这个对话中工作，`joined` 为 `true`，`run_id` 就是那次执行：它会在下一步之前读到你的消息。

**5. 以流的形式接收执行**，并在回复到达时打印出来：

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

**6. 查看结果。** `GET /v1/runs/{id}` 返回执行的状态、Token、费用和任何错误；`GET /v1/conversations/{id}/thread` 按从旧到新返回对话中的消息。

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## 限制

| 项目 | 上限 |
| --- | --- |
| 请求 | 默认每个用户或 IP 地址每分钟 120 个（`RATE_LIMIT_PER_MINUTE`） |
| `Idempotency-Key` | 255 个字符；保留 24 小时 |
| 消息 `text` | 100,000 个字符 |
| 每条消息的附件 | 10 |
| 每页执行事件数 | 1,000（默认 500） |
| 每页资料库条目数 | 100（默认 40） |
| 每页聊天消息数 | 500 |
| 新的公开资料库链接 | 每个工作区每天 20 个 |
| 群聊中的机器人 | 10 |

## 相关内容

- [API 参考](/api/)：所有端点和数据结构
- [Dart SDK](/develop/sdk)：带登录和 `watchRun` 的类型化客户端
- [CLI](/develop/cli)：在终端中使用同一套 API
- [Webhook](/develop/webhooks)：从其他服务启动例行任务
- [Agent 间通信（A2A）](/develop/a2a)：用工作区 API 密钥调用机器人
- [托管 MCP](/guide/mcp)：从 AI 应用中使用机器人
