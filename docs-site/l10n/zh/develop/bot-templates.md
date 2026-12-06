# 机器人模板格式

机器人模板是一个 JSON 文件，描述一个可供他人导入的机器人：它的指令、技能、例行任务以及它使用的服务。模板从不携带密钥、机密或聊天记录，因此可以放心公开分享。文件扩展名为 `.casama-bot.json`，格式名为 `casama.bot`，版本 1。

## 模板从哪里来

- **从应用导出。** 在机器人的设置中，**Share as template** 会保存文件或复制分享链接。你可以选择是否包含机器人的记忆。
- **从 API 导出。** `GET /v1/bots/{id}/export` 会返回你能看到的任意机器人的模板。加上 `?memories=true` 可包含记忆；这只对管理该机器人的人生效。
- **手动编写。** 它就是普通的 JSON；下面的完整示例是个不错的起点。

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## 完整示例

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

## 字段

| 字段 | 类型 | 必填 | 规则 |
| --- | --- | --- | --- |
| `format` | string | 是 | 固定为 `"casama.bot"` |
| `version` | integer | 是 | 固定为 `1` |
| `name` | string | 是 | 1 到 80 个字符 |
| `description` | string | 否 | 最多 300 个字符。供浏览模板的人阅读的一行摘要。 |
| `persona_md` | string | 是 | 机器人的指令，使用 Markdown。最多 20,000 个字符（可以为空）。 |
| `autonomy` | string | 是 | `ask_always`、`ask_risky` 或 `autonomous` |
| `avatar` | string 或 null | 否 | 内置吉祥物 `mascot:<name>`，或 `null` |
| `skills` | array | 否 | 最多 30 个。参见[技能](#skills)。 |
| `routines` | array | 否 | 最多 20 个。参见[例行任务](#routines)。 |
| `connections` | array | 否 | 最多 30 个。参见[连接](#connections)。 |
| `memories` | array | 否 | 最多 200 条。参见[记忆](#memories)。 |

可选列表可以省略；缺少某个列表即表示没有。

### `autonomy`

机器人可以在不询问的情况下做多少事。参见[自主程度与批准](/guide/autonomy)。

| 值 | 含义 |
| --- | --- |
| `ask_always` | 执行任何有副作用的操作前都会询问 |
| `ask_risky` | 默认值。在高风险操作、付费数据查询和付款之前询问，在读取外部内容后执行会向外发送数据的中风险操作之前也会询问 |
| `autonomous` | 只在个人电脑上执行高风险操作之前询问 |

### `avatar`

内置吉祥物之一：`mascot:cool`、`mascot:focused`、`mascot:giggly`、`mascot:lovey`、`mascot:shy`、`mascot:sleepy`、`mascot:starry`、`mascot:thinker`、`mascot:winky` 或 `mascot:wow`。任何不以 `mascot:` 开头的值在导入时都会被丢弃，上传的图片永远不会被导出。

### 技能

机器人自己的技能，采用开放的 [Agent Skills](https://agentskills.io) 格式。参见[技能](/guide/skills)。

| 字段 | 类型 | 必填 | 规则 |
| --- | --- | --- | --- |
| `name` | string | 是 | 小写字母、数字、`-` 和 `_`，以字母或数字开头；最多 63 个字符 |
| `description` | string | 是 | 1 到 300 个字符。机器人选择技能时会读它，所以要写明什么时候使用。 |
| `body_md` | string | 是 | 技能的指令，最多 50,000 个字符 |
| `files` | array | 否 | 技能使用的文件，最多 60 个 |

每个文件：

| 字段 | 类型 | 必填 | 规则 |
| --- | --- | --- | --- |
| `path` | string | 是 | 由字母、数字、`.`、`_`、`-` 和 `/` 组成的相对路径，不能包含 `..` |
| `content_base64` | string | 是 | 文件的字节内容，经过 base64 编码。解码后每个文件最大 1 MB。 |
| `executable` | boolean | 否 | 保留可执行位（默认 `false`） |

一个技能的文件总计最多 5 MB。技能中的脚本只会在机器人自己的沙盒电脑上运行，绝不会在 Casama 服务器上运行。

### 例行任务

重复执行的日程。参见[例行任务](/guide/routines)。

| 字段 | 类型 | 必填 | 规则 |
| --- | --- | --- | --- |
| `name` | string | 是 | 1 到 120 个字符 |
| `instructions_md` | string | 是 | 每次要做什么，1 到 20,000 个字符 |
| `schedule_cron` | string | 是 | 标准的 5 字段 cron 表达式，例如 `0 9 * * 1`（每周一 9:00） |

文件中没有时区：例行任务按导入者的时区运行。结束条件（`ends_at` 或 `max_runs`）也不会随之带走，因此导入的例行任务会一直重复，直到有人设置结束条件。

导出会包含所有带 cron 日程的例行任务，包括已暂停的，但主动消息除外，因为它们属于机器人的主动消息设置。导入的例行任务默认是开启的。

### 连接

机器人使用的服务，让导入者知道需要连接什么。只包含名称：凭据、令牌或地址绝不会随之带走。

| 字段 | 类型 | 规则 |
| --- | --- | --- |
| `kind` | string | 连接类型，例如 `mcp`、`openapi`、`composio` 或 `a2a`。最多 40 个字符。 |
| `name` | string | 该连接在导出工作区中的名称。最多 120 个字符。 |

### 记忆

只有在导出者选择包含记忆时才会出现。

| 字段 | 类型 | 规则 |
| --- | --- | --- |
| `kind` | string | `fact`、`episode`、`summary` 或 `preference` |
| `content` | string | 1 到 8,000 个字符 |

导出最多包含 200 条记忆，已置顶的和最重要的排在前面。

## 模板中绝不包含的内容

Casama 绝不会把以下内容写入模板，导入时也不会读取：

- 模型密钥、机密、OAuth 令牌或任何其他凭据
- 模型选择（由导入者选择密钥和模型）
- 聊天和对话记录
- 机器人电脑上的文件
- 上传的头像图片
- 整个工作区共享的技能、已关闭的技能，以及不按重复日程运行的例行任务（Webhook、一次性及其他触发器）

## 导入模板

在应用中，打开 **机器人 → 导入机器人** 并选择文件，或打开分享链接（`https://<your app>/import/<token>`）。Casama 会预览指令、技能、例行任务、连接和记忆数量，由你选择模型密钥和模型，以及是否带入例行任务和记忆。

通过 API，使用 `POST /v1/bots/import`：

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

| 字段 | 必填 | 含义 |
| --- | --- | --- |
| `org_id` | 是 | 要在其中创建机器人的工作区 |
| `template` | 是 | 模板文件的内容 |
| `credential_id` | 是 | 该工作区中的一个模型密钥 |
| `model` | 是 | 机器人在该密钥上使用的模型 ID |

在 Casama Cloud 上，以及任何启用了计费和 Casama 自有模型上游的服务器上，新机器人会改用服务器的云端模型和额度：`credential_id` 和 `model` 仍然必填，但会被替换。 | `include_routines` | 否 | 创建例行任务（默认 `true`） | | `include_memories` | 否 | 添加记忆（默认 `true`） |

它返回 `201 Created`：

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

导入会做什么：

- **先检查。** 文件必须符合上面的数据结构（`validation_failed` 会列出问题所在），每个技能的文件都会按限制检查，每个例行任务的 cron 日程都会被验证。任何问题都会让导入中止，不会创建任何东西（`skill_too_large`、`skill_bad_path` 或 `invalid_cron`）。
- **创建一个新机器人**，归你所有，使用模板中的名称、指令、自主程度和吉祥物，以及你选择的密钥和模型。启用计费时，它会计入你方案的机器人上限。
- **添加技能**，连同其文件和可执行位。
- **添加例行任务**（如果设置了 `include_routines`），使用你个人资料中的时区，如未设置则使用 UTC。
- **添加记忆**（如果设置了 `include_memories`）。
- **不会连接任何东西。** `connections_to_add` 列出了需要你自己连接的服务；参见[连接](/guide/connections)。

导入总是创建一个新机器人；绝不会修改已有的机器人。常见错误：`forbidden`（你不能在该工作区创建机器人）、`credential_not_found`（该密钥不在该工作区中）以及方案的机器人上限。

## 从 OpenClaw 或 Hermes Agent 转换 Agent

`POST /v1/agent-imports` 读取 OpenClaw 或 Hermes Agent 文件夹，并返回一个 `casama.bot` 模板供你审阅。此时还不会创建任何东西。以 ZIP 或文件列表的形式发送文件夹，最大 50 MB、3,000 个文件：

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 响应字段 | 含义 |
| --- | --- |
| `id` | 本次导入，用于之后复制剩余文件 |
| `kind` | `openclaw` 或 `hermes` |
| `template` | 一个 `casama.bot` 模板，可直接用于 `POST /v1/bots/import` |
| `sources` | 每个技能、例行任务和记忆的来源，顺序与模板中一致 |
| `leftovers` | 没有对应到任何内容的文件，附带大小 |
| `skipped` | 从未读取的文件（密钥、设置、会话、日志），附带原因 |
| `notes` | 被省略或截断的内容，例如已暂停的任务或超过 20,000 个字符的角色设定 |

从 `template` 中去掉你不想要的部分，然后按上述方式发送到 `POST /v1/bots/import`。要把剩余文件复制到新机器人电脑上的 `~/imported/openclaw/` 或 `~/imported/hermes/`，请调用 `POST /v1/agent-imports/{id}/files` 并传入 `{"bot_id": "..."}`（仅限管理该机器人的人）。机器人还没有电脑时会返回 `409`。上传内容保留一天。每种类型分别对应什么，参见[导入 Agent](/guide/sharing#import-an-agent)。

## 转换从 Grok Bot、Muse、Dots、Duet、Hark 或 Instinct 粘贴的设置

`GET /v1/bot-imports/paste/prompt?source=grok_bot` 返回 `{prompt, version}`：要发给旧机器人的提示词，让它描述自己的设置。`source` 为 `grok_bot`、`muse`、`dots`、`duet`、`hark`、`instinct` 或 `other`。把机器人的回复发送到 `POST /v1/bot-imports/paste`：

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

它返回的字段与 Agent 导入相同，`kind` 设为来源，没有 `leftovers` 和 `skipped` 文件。不会存储任何内容，`id` 只是占位符。最多 100,000 个字符的文本会在不调用模型的情况下读取。看起来像密钥的行会先被删除，不符合格式的文本会成为模板的 `persona_md`。没有可导入的内容时返回 `400 import_empty`。格式参见[粘贴机器人的设置](/guide/sharing#paste-a-bot-s-setup)。

## 分享链接

`POST /v1/bots/{id}/share`（仅限管理该机器人的人）会保存模板的快照并返回一个链接：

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

`expires_in_days` 为 1 到 365（默认 30），或 `null` 表示链接永不过期。任何登录同一台 Casama 服务器的人，无论在哪个工作区，都可以打开链接预览并导入该快照；`GET /v1/bot-shares/{token}` 会返回它。之后编辑机器人不会改变快照：如需最新版本，请重新分享。

## 限制

| 项目 | 上限 |
| --- | --- |
| 名称 | 80 个字符 |
| 描述 | 300 个字符 |
| 指令（`persona_md`） | 20,000 个字符 |
| 技能 | 每个模板 30 个 |
| 技能正文 | 50,000 个字符 |
| 每个技能的文件数 | 60 |
| 文件大小 | 每个 1 MB，每个技能 5 MB |
| 例行任务 | 每个模板 20 个 |
| 连接 | 每个模板 30 个 |
| 记忆 | 每个模板 200 条，每条 8,000 个字符 |
| 分享链接有效期 | 1 到 365 天，或永不过期 |

## 相关内容

- [机器人](/guide/bots)
- [技能](/guide/skills)
- [例行任务](/guide/routines)
- [分享](/guide/sharing)
- [以文件形式保存的例行任务和技能](/develop/workspace-files)：以 Markdown 文件形式保存的工作区例行任务和技能
