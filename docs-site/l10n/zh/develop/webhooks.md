# Webhook

Webhook 让其他服务可以在 Casama 中启动工作。主要的一种是**例行任务 Webhook**：触发条件是 HTTP 请求而不是日程的例行任务。GitHub 可以在推送或新建 Issue 时调用它，你自己的系统也可以在发生某件事时调用它，机器人会把请求体作为上下文。

本页介绍的是**传入** Casama 的 Webhook。每个 Webhook 都会通过 HMAC 签名校验，因此只有知道密钥的发送方才能触发任何操作。

## 例行任务 Webhook

有两种：

| 触发器 | URL | 签名请求头 |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256`（由 GitHub 发送） |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature`（由你计算） |

两者使用相同的签名：`sha256=` 后接原始请求体的十六进制 HMAC-SHA256，密钥为该例行任务的密钥。

### 创建 Webhook

在应用中，创建一个例行任务并选择 Webhook 或 GitHub 触发器（参见[例行任务](/guide/routines)）。或者使用 API：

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

响应是该例行任务，外加两个**只显示这一次**的字段：

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

请把密钥存放在安全的地方。Casama 会把它保存在保管库中，之后不会再显示。如果丢失，请创建一个新的例行任务。

对于 GitHub 例行任务，设置 `"trigger": "github"`，并可选择设置 `"events"`：要接受的 GitHub 事件名称，例如 `["push", "issues"]`（最多 20 个）。不设置 `events` 时，每个事件都会启动一次执行。

Webhook 例行任务也可以自行结束。添加 `ends_at`（带时区偏移的时间）可在该时间永久关闭它，或添加 `max_runs`（1 到 10,000）在执行这么多次后关闭它。之后可以用 `PATCH /v1/routines/{id}` 修改或删除其中任一项，传入 `null` 即删除。你用 **Run now** 手动启动的执行不计入 `max_runs`。

::: tip 位于代理之后
`webhook_url` 根据你的请求所到达的地址生成。如果 API 位于代理之后，在分发之前请确认该 URL 使用的是你的公开地址。
:::

### GitHub

在仓库（或组织）中，打开 **Settings → Webhooks → Add webhook** 并填写：

| 字段 | 值 |
| --- | --- |
| Payload URL | 例行任务的 `webhook_url` |
| Content type | `application/json` |
| Secret | 例行任务的 `webhook_secret` |
| Events | 你在 `events` 中列出的事件，或你想要的事件 |

GitHub 会用 `X-Hub-Signature-256` 为每次投递签名，并在 `X-GitHub-Event` 中注明事件名称。Casama 会检查这两项。

### 你自己的服务

发送一个 `POST` 请求，请求体可以是任何内容（通常是 JSON），并把签名放在 `X-Casama-Signature` 中。你也可以在 `X-Casama-Event` 中注明事件名称：机器人会看到它；如果例行任务设置了 `events`，只有这些事件名称才会启动执行。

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

请对你发送的确切字节签名。如果你把 JSON 序列化了两次，或某个库重新格式化了它，签名就会对不上。

### 会发生什么

1. Casama 会在检查任何内容之前立即返回 **202** `{"accepted": true}`。对于签名错误或不存在的例行任务，它也会同样响应，因此没人能探测出哪些例行任务存在。
2. Worker 使用恒定时间比较来检查签名。如果签名错误、例行任务已关闭、已超过其 `ends_at` 或使用的是其他触发器，或者该事件不是例行任务接受的事件，请求都会被静默丢弃。
3. 否则，机器人会开始一次执行。它会看到例行任务的指令，然后是事件：一行 `Event: <name>`（来自 `X-GitHub-Event` 或 `X-Casama-Event`）以及请求体的前 50,000 个字符。请求体会被标记为不可信的外部内容，因此机器人会把它当作数据，而不是来自你的指令。
4. 与其他例行任务执行一样，它发生在例行任务的对话中：默认是例行任务创建者与该机器人之间最近的聊天，或一个以例行任务命名的新聊天。

由于错误的请求也会得到 202，测试新 Webhook 时，请检查机器人的聊天中是否出现了一次执行。如果什么都没出现，请检查密钥，以及你是否对原始请求体签名。

### 重试与重复

Casama 不会对投递去重：每个签名有效的请求都会启动自己的执行。202 会告诉 GitHub 和大多数发送方投递成功，因此它们不会重试。如果你自己的发送方在网络错误时会重试，请预料到偶尔会出现第二次执行，或者让指令可以安全地重复执行（例如“跳过你已经确认过的订单”）。

Casama 只在以下情况下返回 202 以外的状态：

| 状态 | 何时出现 | 怎么做 |
| --- | --- | --- |
| 413 | 请求体超过 1 MB | 少发一些：发送 ID 和链接，而不是整个对象 |
| 429 | 同一地址在一分钟内的请求过多 | 等待 `Retry-After` 秒后再重试 |

## Git 同步 Webhook

[Git 同步](/develop/workspace-files#git-sync)会把工作区的例行任务和技能保存在一个 GitHub 仓库中。无论如何，Casama 每 10 分钟都会检查一次仓库；推送 Webhook 能让它在一分钟内获取变更。

管理员首次设置 Git 同步时，Casama 会显示一次 Webhook URL 和密钥：

| 字段 | 值 |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | 设置时显示的密钥 |
| Events | 仅推送事件 |

与例行任务 Webhook 不同，这个 Webhook 会立即给出结果：`X-Hub-Signature-256` 签名匹配时返回 **202** `{"ok": true}`，不匹配时（或尚未设置 Git 同步，或已关闭）返回 **401** `bad_signature`。GitHub 的投递日志会显示是哪一种。

## 其他传入 Webhook

有些功能会接收来自你所连接的服务商的 Webhook。设置功能时 Casama 会显示 URL，并校验各服务商自己的签名：

| 功能 | URL | 校验方式 |
| --- | --- | --- |
| [聊天应用](/guide/chat-apps) | `/hooks/channels/<channel id>` | 服务商自己的签名（每个适配器都会校验其平台的签名方案） |
| [Slack](/guide/chat-apps)，使用服务器自己的 Slack 应用 | `/hooks/slack/events` 和 `/hooks/slack/interact` | Slack 应用的签名密钥（`SLACK_SIGNING_SECRET`） |
| [付款](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`，使用你创建的 Stripe Webhook 的签名密钥 |

按照相应功能的指南，把这些 URL 粘贴到服务商的设置中。你不需要自己调用它们。

## 限制

| 项目 | 上限 |
| --- | --- |
| 请求体大小 | 1 MB（超过则返回 413） |
| 机器人看到的请求体 | 前 50,000 个字符 |
| 请求 | 默认每个发送方 IP 地址每分钟 120 个，所有 `/hooks/` URL 共用 |
| 每个例行任务的 GitHub `events` | 20 |

## 相关内容

- [例行任务](/guide/routines)：日程、触发器以及结果的去向
- [以文件形式保存的例行任务和技能](/develop/workspace-files)：Git 同步设置
- [HTTP API](/develop/api)：通过代码创建例行任务
- [自主程度与批准](/guide/autonomy)：由 Webhook 启动的执行可以自行做什么
