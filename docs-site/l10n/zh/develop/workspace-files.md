# 以文件管理例行任务和技能

工作区中的每个例行任务和技能都可以保存为 Markdown 文件。把它们导出到一个文件夹，用任意编辑器编辑，在拉取请求中审阅变更，再导入回来。或者连接一个 GitHub 仓库，让 Casama 保持两边同步。

导出、导入和 Git 同步仅供工作区所有者和管理员使用，因为这些文件涉及工作区中的每个机器人。

## 文件夹结构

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

机器人文件夹以机器人的名称命名（小写，用短横线连接）。`workspace/` 保留给整个工作区共享的技能。

### casama.json

把文件夹与机器人对应起来的索引：

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

导入时，文件夹按 `casama.json` 中的 `id` 与机器人匹配。如果那里没有匹配（或根本没有 `casama.json`），Casama 会用文件夹名与机器人名称进行匹配。只要 `casama.json` 保留其 ID，在应用中重命名机器人就不会断开对应关系。

### 例行任务文件

`<bot>/routines/<name>.md`：位于 `---` 行之间的前置元数据，然后是指令。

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

| 字段 | 必填 | 含义 |
| --- | --- | --- |
| `id` | 否 | 例行任务的 ID。导出时由 Casama 写入；新建例行任务时请省略。 |
| `name` | 是 | 最多 120 个字符 |
| `schedule` | 用于 `schedule` 触发器 | 5 字段的 cron 表达式；其他触发器为 `null` |
| `run_at` | 用于 `once` 触发器 | 一次性例行任务的运行时间，例如 `2027-01-15T09:00:00.000Z`。参见[一次性例行任务](#one-time-routines)。 |
| `timezone` | 否 | IANA 时区，例如 `America/Chicago`。默认为 `UTC`。 |
| `trigger` | 否 | `schedule`（默认）、`once`、`webhook`、`github`、`calendar_event`、`message` 或 `device` |
| `calendar`、`message`、`device` | 用于这些触发器 | 触发器的设置。参见[事件触发器](#event-triggers)。 |
| `enabled` | 否 | `true`（默认）或 `false` |
| `notify` | 否 | 运行时是否通知你：`true`（默认）或 `false` |
| `ends_at` | 否 | 例行任务自行关闭的时间，`null` 表示永不关闭。不适用于 `once`。 |
| `max_runs` | 否 | 自行关闭之前还可以执行多少次（1 到 10,000），`null` 表示不限。不适用于 `once`。 |

前置元数据之后的正文就是指令：必填，最多 20,000 个字符。

#### 一次性例行任务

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

导出时会把待进行的那次执行写为 `run_at`，例行任务执行过后则为 `null`。导入时，`run_at` 会改变这次执行的时间；缺少 `run_at`（或为 `null`）则保留例行任务待进行的执行，因此编辑指令不会取消它。开启一次性例行任务需要一个未来的 `run_at`。在 `schedule` 和 `once` 之间更改 `trigger`，会让例行任务在重复执行和只执行一次之间切换，与应用中一致。

#### 事件触发器

日历、消息和设备例行任务的设置保存在以触发器命名的键下：`calendar_event` 对应 `calendar`，以及 `message` 和 `device`。导出时会把它们写成一行 JSON（同时也是合法的 YAML）；字段与 API 的 [`calendar`、`message` 和 `device` 字段](/develop/api)相同：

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

手动编写时，使用缩进的映射也可以：

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

导入时会像 API 一样检查它们：消息例行任务至少需要一个筛选条件，到达和离开需要 `place`，通知例行任务需要 `app`，文件例行任务需要 `folder`，日历例行任务的 `integration_id` 必须是此工作区中已连接的日历（因此来自其他工作区的日历例行任务需要先修改其 ID）。Git 同步无法创建设备例行任务，因为它们跟随某个人的手机或电脑：请从应用或 CLI 导入这类例行任务。

#### 例行任务何时结束

`ends_at` 和 `max_runs` 的作用与应用中的 **结束条件** 以及 `PATCH /v1/routines/{id}` 相同：

- 除 `once` 外，导出时会为每个例行任务写入这两项，没有结束条件时为 `null`。
- 导入时，`null` 会删除结束条件，缺少该键则保持原样（在结束条件出现之前的文件中不包含它们）。
- 修改过的 `max_runs` 从导入时开始计算，因此 `max_runs: 3` 表示再执行三次。未修改的则继续原来的计数。
- 例行任务一旦超过其 `ends_at`，或已执行满 `max_runs` 次，就不能再开启（`enabled: true`）。该文件会在 `errors` 中报告，例行任务会保持关闭，直到文件推迟结束时间、提高执行次数或删除这些限制。已暂停的例行任务可以保留过去的 `ends_at`，因此已结束例行任务的导出文件可以原样导入回来。

::: warning Webhook 与 GitHub 触发器
文件无法创建 Webhook 或 GitHub 例行任务，也无法把例行任务切换为这两种，因为它们需要一个只有应用才会显示的密钥。请在应用中或通过 API 创建它们（参见 [Webhook](/develop/webhooks)）；之后，它们的文件就可以像其他例行任务一样更新名称、指令和其他字段。
:::

::: tip 更改触发器
文件可以让例行任务在 `schedule` 和 `once` 之间切换。日历、消息、设备、Webhook 和 GitHub 例行任务会保持其触发器类型（其设置可以更改）；要更改类型，请新建一个例行任务。
:::

### 技能文件

`<bot>/skills/<name>/SKILL.md` 表示某个机器人的技能，`workspace/skills/<name>/SKILL.md` 表示工作区中每个机器人都拥有的技能。它是一个普通的 [Agent Skills](https://agentskills.io) `SKILL.md`，外加 Casama 的 `id` 和 `enabled`：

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

| 字段 | 必填 | 含义 |
| --- | --- | --- |
| `name` | 是 | 小写字母、数字、`-` 和 `_`，最多 63 个字符。必须与文件夹名称一致。 |
| `description` | 是 | 什么时候使用该技能。Casama 保留前 300 个字符。 |
| `id` | 否 | 导出时写入 |
| `enabled` | 否 | `true`（默认）或 `false` |

正文是技能的指令（最多 50,000 个字符）。技能文件夹中的其他所有文件都会随之一起提供，机器人可以在自己的电脑上找到它们。以这种方式导入的文件不会被标记为可执行，因此请用解释器来启动脚本（`bash scripts/check.sh`、`python3 tool.py`）。参见[技能](/guide/skills)。

### 不包含的内容

导出会跳过由[插件](/develop/plugins)安装的技能（请改为修改插件）以及由 Casama 替你管理的主动消息例行任务。已归档的机器人不会被导出。

例行任务文件不包含例行任务的执行次数（已计入 `max_runs` 的次数）、Webhook 的密钥或 GitHub 例行任务的事件列表；这些都保持原样。

## 导出

**在应用中：** 工作区设置 → **以文件管理例行任务和技能** → **导出为文件**，会保存一个 ZIP 文件。

**使用 CLI：**

```sh
casama files export ./casama-files --org acme
```

**使用 API：** `POST /v1/orgs/{id}/files/export` 会同时以一个 ZIP 和逐个文件的形式（base64 编码）返回相同的文件：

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

## 导入

**在应用中：** 工作区设置 → **以文件管理例行任务和技能** → **导入文件**，选择一个 ZIP，查看预览（新增、已更改和未更改），然后点 **应用**。

**使用 CLI：**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI 会跳过名称以 `.` 开头的文件和文件夹，例如 `.git`。

**使用 API：** `POST /v1/orgs/{id}/files/import` 接受一个 ZIP 或一个文件列表：

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| 字段 | 含义 |
| --- | --- |
| `zip_base64` | 该文件夹的 ZIP，经过 base64 编码。所有文件都位于同一个顶层文件夹、且其中包含 `casama.json` 的 ZIP 也可以。 |
| `files` | 代替 ZIP：`[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | 设为 `true` 可查看会发生哪些变化，但不做任何更改 |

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

### 导入如何判断

- **匹配。** 例行任务按 `id` 匹配，否则按机器人和名称匹配。技能按机器人和名称匹配。
- **更改。** 修改过的文件会更新对应的例行任务或技能；新文件会创建一个新的。更改日程或时区会改变下一次运行的时间。
- **不会删除任何东西。** 删除文件后再导入，例行任务或技能仍会保留。请在应用中删除它。（Git 同步则不同；见下文。）
- **有问题的文件会被跳过。** 每个文件都会被检查：前置元数据、cron、时区、名称、触发器设置、结束条件（如上所述），以及技能的文件夹是否与其名称一致。问题会列在 `errors` 中，其他文件仍会生效。有错误时，CLI 以代码 1 退出。
- **插件技能保持原样。** 针对来自插件的技能的文件会被报告为错误。

## Git 同步

Git 同步会把工作区的例行任务和技能保存在一个 GitHub 仓库中，并进行双向同步。在应用中编辑例行任务，Casama 会提交该变更；向仓库推送变更，Casama 会应用它。

### 设置 Git 同步

1. **添加 GitHub 令牌。** 在工作区机密中，添加一个名为 `GITHUB_TOKEN` 的机密，允许用于主机 `api.github.com`，使用一个可以推送到该仓库并创建拉取请求的令牌。
2. **连接仓库。** 在工作区设置 → **以文件管理例行任务和技能** → **Git 同步** 中，输入仓库（`owner/name`）、分支（默认 `main`），以及可选的仓库内文件夹。或者使用 API：

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **添加 Webhook。** 首次设置会返回一个 `webhook_url` 和一个 `webhook_secret`，只显示这一次。在仓库的 **Settings → Webhooks** 中，用该 Payload URL 和密钥为推送事件添加一个 Webhook，内容类型为 `application/json`。参见 [Git 同步 Webhook](/develop/webhooks#git-sync-webhook)。

Webhook 是可选的，但有了它，来自仓库的变更会在一分钟内到达，而不是 10 分钟内。

### 同步如何进行

每次同步都会比较每个文件的三个版本：上次同步的版本、Casama 当前的版本，以及分支当前的版本。

| 在哪里修改 | 结果 |
| --- | --- |
| 仅在 Casama 中 | Casama 把变更提交到分支 |
| 仅在仓库中 | Casama 检查文件并应用它。有问题的文件会被报告，修复后会重试。 |
| 两边都改了 | Casama 保留自己的版本，并在 `casama/sync-...` 分支上用它创建一个拉取请求。合并后两边即可一致。 |

- **时间。** Casama 中的变更会在约一分钟内同步。Casama 还会每 10 分钟检查一次仓库，推送 Webhook 则会让它在下一分钟检查。应用中的 **Sync now**（或 `POST /v1/orgs/{id}/git-sync/run`）作用相同。
- **与导入规则相同。** Git 同步会按上述检查应用仓库中的文件，因此推送同样无法开启已超过结束时间或已用完执行次数的例行任务。
- **删除。** 与导入不同，当你从仓库中删除某个文件时，Git 同步会删除对应的例行任务或技能（仅限带有 `id` 的文件）。
- **迁移。** 更改仓库、分支或文件夹会重新开始，就像第一次同步一样。

`GET /v1/orgs/{id}/git-sync` 显示状态：`last_synced_at`、`last_commit`、`last_error`（有问题的文件和其他问题），以及有拉取请求等你处理时的 `open_pr_url`。`has_token` 会告诉你 `GITHUB_TOKEN` 机密是否已就位。`DELETE /v1/orgs/{id}/git-sync` 会停止同步，并让仓库保持原样。

## 限制

| 项目 | 上限 |
| --- | --- |
| 例行任务名称 | 120 个字符 |
| 例行任务指令 | 20,000 个字符 |
| 技能名称 | 63 个字符 |
| 技能描述 | 保留 300 个字符 |
| 技能正文 | 保留 50,000 个字符 |
| API 导入的 `files` 列表中的文件数 | 5,000 |
| 谁可以使用 | 工作区所有者和管理员 |

## 相关内容

- [例行任务](/guide/routines)
- [技能](/guide/skills)
- [Webhook](/develop/webhooks)
- [机器人模板格式](/develop/bot-templates)：把一个机器人保存为可分享的文件
- [CLI](/develop/cli#routines-and-skills-as-files-files)
