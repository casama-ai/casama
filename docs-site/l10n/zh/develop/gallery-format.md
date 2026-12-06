# 精选库目录格式

[精选库](https://gallery.casama.ai)是一个由条目组成的文件夹，任何人都可以向 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) 提交拉取请求来添加内容。检查工具会把这些文件夹转换成几个 JSON 文件，供 Casama 服务器、应用和网页版精选库读取。本页介绍这些文件夹、`item.json` 的每个字段、技能测试、初始组合以及检查工具写出的文件。任何结构相同的文件夹都是有效的目录，所以你也可以运行自己的目录。

## 文件夹

每个条目都是一个以其 ID 命名的文件夹（小写字母、数字和短横线）：

| 类型 | 文件夹 | 与 `item.json` 并列的文件 | 许可证 |
| --- | --- | --- | --- |
| 主题 | `themes/<id>/` | `theme.json` | CC0-1.0、CC-BY-4.0 |
| 配色方案 | `schemes/<id>/` | `scheme.json` | CC0-1.0、CC-BY-4.0 |
| 壁纸 | `wallpapers/<id>/` | `wallpaper.json` 及其图片 | CC0-1.0、CC-BY-4.0 |
| 技能 | `skills/<id>/` | `SKILL.md`、它使用的所有文件，以及可选的 `tests.json` | MIT、Apache-2.0 |
| 应用 | `apps/<id>/` | `app.json`，以及可选的 `logo.svg` | CC0-1.0 |
| 初始机器人 | `bots/<id>/` | `bot.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| 例行任务创意 | `routines/<id>/` | `routine.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| 插件 | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| 初始组合 | `sets/<id>/` | `set.json` | CC0-1.0、CC-BY-4.0 |

每种类型的文档（`theme.json`、`app.json`、`bot.json` 等）在目录的 [README](https://github.com/stackwares/casama-gallery#readme) 中有说明。

### 封面图片

技能、初始机器人、例行任务创意、插件和初始组合可以在 `item.json` 旁边附带一张可选的手绘封面 `cover.webp`。它必须是真正的 WebP 图片，正方形，边长 256 到 1024 px，最大 80 KB。封面只用于展示：它不计入条目的 `files`、`sha256` 和 `size`，因此添加或更换封面永远不会改变条目的哈希，也不会显示为更新。有封面时，索引记录会带有 `cover`（例如 `"sets/founder-kit/cover.webp"`，相对于目录根目录），服务器会向应用提供一个位于目录自身地址上的绝对 URL。应用会在精选库卡片和选择器中显示它。

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| 字段 | 结构 | 规则 |
| --- | --- | --- |
| `name` | string | 1 到 60 个字符。 |
| `author` | `{ name, url?, handle? }` | `name` 最多 80 个字符，`url` 须为 https。`handle`（`[a-z0-9-]`，最多 39 个字符）会把作者的条目归到同一个作者页面；没有它时，条目按名称生成的 slug 分组。 |
| `license` | string | 上表中该类型允许的许可证之一。 |
| `tags` | string[] | 最多 8 个，每个为 `[a-z0-9-]`，最多 24 个字符。 |
| `category`、`icon` | string | 技能的目录分类（技能必填）和一个 Lucide 图标名称。 |
| `featured` | boolean | 作为精选推荐展示。 |
| `pick` | string | 最多 140 个字符：为什么推荐它。仅在 `featured: true` 时使用。 |
| `retired` | boolean | 在列表中隐藏；已经添加它的人仍可继续使用。 |
| `replaced_by` | `{ type, id }` | 对于已停用的条目，指明改用什么。必须存在。 |
| `version` | integer | 从 1 开始。当条目的变化值得大家更新时，提高该值。 |
| `added` | `YYYY-MM-DD` | **必填。** 加入精选库的日期。 |
| `updated` | `YYYY-MM-DD` | 可选。默认为最新的更新日志日期，否则为 `added`。 |
| `changelog` | `[{ version, date, note, breaking? }]` | 最新的在前，版本号递减，最上面一条等于 `version`。`version` 大于 1 时必填。`note` 最多 160 个字符。`breaking: true` 会让应用在更新前先询问。 |
| `examples` | string[] | 1 到 3 条可供尝试的提示，每条最多 160 个字符。适用于技能、应用和机器人。 |
| `access` | object | 该条目可以接触的范围。适用于技能、应用、例行任务、机器人和插件。见下文。 |
| `needs` | `{ apps?, skills? }` | 例行任务或机器人需要先具备什么。见下文。 |
| `inputs` | question[] | 添加例行任务或机器人时询问的问题，最多 6 个。见下文。 |
| `remix_of` | `{ type, id }` | 它所基于的精选库条目。必须存在。 |
| `min_app`、`min_server` | `x.y.z` | 可以使用它的最低应用或服务器版本。旧版应用会隐藏它；旧版服务器会将其排除。 |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | 在这两个日期之间显示在季节性栏目中。可以跨越年末（`12-01` 到 `01-06`）。 |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` 和 `writes`：最多 8 个通俗短语，每个最多 40 个字符，写给添加它的人看（“你分享的文件”“创建和编辑 Word 文件”）。
- `runs_code` 和 `computer`：它是否运行代码，以及是否需要机器人的电脑。带有脚本（`.py`、`.sh`、`.js` 等文件）的技能总是两者都有，写 `false` 会报错。
- `credits`：`none`、`low`、`medium` 或 `high`，大致说明一次执行的花费。

当更新扩大了 `access`（新增读取或写入，或原本没有代码现在有了）时，应用会显示差异，并在更新前询问。

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` 是精选库应用 ID 或内置应用 ID（`gmail`、`google_calendar`、`slack`、`github` 等）。`skills` 是精选库技能 ID。安装该条目时也会安装这些技能，并引导用户逐一连接每个应用。

### inputs

添加例行任务或机器人时询问的问题。每个答案会填入例行任务 `instructions_md` 中，或机器人 `persona` 和 `starters` 中的 `{{key}}`。

| 字段 | 规则 |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`，不可重复。 |
| `label` | 1 到 60 个字符。 |
| `type` | `text`、`choice`、`time`（`HH:MM`，24 小时制）或 `timezone`（`Europe/Berlin`、`UTC`）。 |
| `options` | 仅限 `choice`：2 到 8 个选项，每个最多 60 个字符。 |
| `default` | 必填，1 到 120 个字符，需符合类型。表单以它作为初始值，不支持 inputs 的旧版服务器也会使用它。 |
| `help` | 可选，最多 120 个字符。 |

名为 `time` 的 `time` 类型输入还可以设置例行任务的日程：

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

每个占位符都需要对应的输入，每个输入也都必须被用到。答案中不能包含 `{` 或 `}`。

## 技能测试

技能文件夹中可以有一个 `tests.json`，包含 1 到 5 个用例：

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` 最多 500 个字符，`expect`（一段通俗的评判标准）最多 300 个字符。该文件和其他文件一样属于技能的一部分。在 Casama 仓库中，`node scripts/gallery-skill-tests.mts` 会在加载技能的情况下运行每个提示，并让一个模型根据 `expect` 检查答案（需要 `OPENROUTER_API_KEY`；`GALLERY_TEST_MODEL` 和 `GALLERY_JUDGE_MODEL` 用于选择模型）。它会写入 `tested.json`：

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

当前版本通过测试的技能，其记录中会带有 `tested: { version, date }`，应用会将其显示为 **Reviewed**。

## 初始组合

`sets/<id>/set.json` 把人们经常一起添加的条目打包在一起：

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` 最多 200 个字符，`icon` 为 Lucide 名称，包含 2 到 12 个类型为 `app`、`skill`、`routine`、`bot`、`theme`、`scheme`、`wallpaper` 或 `plugin` 的条目。每个条目都必须在精选库中且未停用。组合的 `tags`（在 `item.json` 中）同时也是新手引导中的匹配词：如果组合的标签与某人说想做的事有相同的词，就会推荐这个组合。请给每个组合至少三个标签。

## 列表

`lists/<id>.json` 保存 Casama 用来代替内置文案的内容（D-372）。它不是条目：没有文件夹或 `item.json`，只有 `name`、`version`、`updated` 日期和列表的字段。无法读取的列表或缺少的字段会退回到内置文案，精选库的文字在应用中只以英文显示。

| 文件 | 内容 |
| --- | --- |
| `search-words.json` | `words`：精选库搜索时额外匹配的词，`{ "email": ["mail", "inbox"] }`，每个键最多 12 个。由应用、机器人的 `gallery.search` 和 MCP 服务器读取。 |
| `welcome.json` | `focus`：欢迎聊天中的选项，按固定 ID（`email_calendar`、`work_projects`、`coding`、`research`、`sales`、`errands`、`health`、`other`）排列，每个都包含 `label`、`intro`、`first_task`（`label`、`placeholder`、`prefix`），最多 4 个 `starters`（机器人 ID）和 4 个 `apps`。 |
| `starters.json` | 空白界面的起始建议：`library`（最多 9 个，含 `id`、`label`、`prompt`、Lucide `icon`、`hue`）、`tasks` 和 `support`（最多 6 个，含 `id`、`text`）。 |
| `app-curation.json` | 仅用于内置应用的展示字段：`apps`（`id`，可选的 `name`、`description`、`color`、`featured`）、`order`，以及 `starter_apps`（空白聊天中最多 8 个 ID）。登录、权限范围和服务器地址仍保留在代码中。 |

检查工具会把它们以 `{ type: "list", id, name, version, updated, document }` 记录的形式写入 `lists.json`。服务器只从主精选库读取 `lists.json`，绝不会从添加的目录中读取。

Casama 内置的 26 个初始机器人也以各自的 ID 存放在 `bots/` 中，精选库中的版本优先于内置版本。

## 组合包

组合包和其他插件一样列出：一个固定到已审核提交的 `plugins/<id>/plugin.json` 条目。当该提交下的文件夹中有 `com.casama/pack.json` 时，服务器会把它显示在 **Packs** 栏目中，并列出其中的内容（根据文件夹计算，按提交缓存），初始组合也会出现在同一栏目中。安装目录中的组合包会计入该插件条目的使用量和奖励。格式参见[组合包](/develop/packs)。

## 检查工具写出的文件

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| 文件 | 内容 |
| --- | --- |
| `index.json` | 主题、配色方案、壁纸和技能。 |
| `apps.json`、`bots.json`、`routines.json`、`plugins.json`、`sets.json` | 其他类型，每种一个文件。 |
| `lists.json` | [列表](#lists)。 |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`。 |
| `prompts.json` | 主动消息和设置用的提示词：`{ schema: 1, items: [{ id, version, text }] }`（参见[提示词](#prompts)）。 |
| `prompts/versions.json` | 每个提示词的版本及其文本的 sha256；文本改变后会获得下一个版本号。 |
| `manifest.json` | 覆盖以上所有文件的 `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`。`created` 是目录中最新的 `updated` 日期。 |
| `manifest.sig` | 由 CI 中的 `node sign.mjs` 写入，从不提交。 |

`index.json` 永远只包含最初的四种类型，因为在其他类型出现之前的应用和服务器无法读取它们；每种新类型都有自己的文件。每个列表文件都是 `{ "schema": 1, "items": [...] }`，每条记录如下所示：

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

字段只在条目具备时出现：`category`、`icon`、`description`、`requires`（风格需要应用提供什么）、`changelog`、`pick`、`examples`、`access`、`needs`、`inputs`、`remix_of`、`replaced_by`、`min_app`、`min_server`、`season` 和 `tested`。`document` 是卡片或安装无需再次请求就需要的内容；对于带输入的例行任务或机器人，其中已填入默认值，而 `template` 保留带占位符的字段。`sha256` 覆盖文件夹中的所有文件（排序后的路径、长度和字节），安装时会对其进行校验。

## 编程 Agent

`coding-agents.json` 是机器人可以使用的[编程 Agent](/guide/coding-agents) 列表。它由 Casama 编写；来自外部的拉取请求会被拒绝，检查工具会验证它，但绝不会改写它。服务器只从主精选库读取它，且只有在签名清单覆盖它时才读取，否则使用内置列表。服务器无法读取的条目，或 `min_server` 比服务器更新的条目会被跳过，并保留具有相同 ID 的内置条目。

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` 为 `where` 中的每个位置（`my_computer`、`bot_computer`）各提供一个模板。唯一的占位符是 `{task}`、`{folder}` 和 `{result_file}`，必须作为完整的词出现；服务器会为它们的值加引号。模板中的每个命令都以 `bin` 开头；允许使用引号、`;`、`&&`、`||`、`|` 以及 `2>&1` 这样的重定向，但不允许使用 `$`、反引号和其他占位符。
- `result`：`json_result`、`marker`（配合 `{result_file}`）、`json_field:<name>`、`stream_json` 或 `tail`。
- 可选：`browser`（`claude` 或 `codex`，浏览器工具的标志）、`commits_for_agent`、`needs_folder`、`install`、`key_name`、`hint`、`exit_messages`、`min_server`。
- 除 Claude Code、Codex、Cursor、Pi 和 T3 Code 之外的 Agent，需要在每台电脑上点一次“允许”。

## 提示词

`prompts/<id>.md` 保存机器人在主动消息和设置访谈中遵循的文本（D-374）。服务器每 15 分钟从其主目录读取一次 `prompts.json`，绝不会从额外来源读取；对于缺失或未通过检查的提示词，则使用内置版本。因此，一个经过审核的拉取请求无需部署就能改变每个机器人的行为。

| ID | 用途 |
| --- | --- |
| `checkin.brief` | 早间简报。 |
| `checkin.scan` | 主动消息扫描。 |
| `checkin.setup_scan` | 添加到设置后的第一次扫描中。 |
| `checkin.reason.connection`、`checkin.reason.event` | 添加到由应用连接或应用变化触发的扫描中。 |
| `setup.guide` | 设置访谈。 |

代码会检查的部分不在这些文件中，也不能放进去：简报的开场白（"Write my morning brief for today."）、扫描的开场白（"Check-in scan."）、"Quiet day" 和 `NOTHING_NEW` 回复，以及设置总结中的 "You're all set."。服务器会在文本前后加上它们，检查工具会拒绝包含它们的文件。文本长度为 20 到 8000 个字符。

`node check.mjs` 会为修改过的提示词分配下一个版本号；当 `prompts.json` 或 `versions.json` 过时时，`--check` 会失败。修改提示词的拉取请求会针对真实模型运行提示词评测（`packages/evals/src/prompts.ts`，即 `.github/workflows/evals.yml` 中的 `prompts` 任务）：平淡的简报仍以 "Quiet day" 开头，空的扫描仍回复 `NOTHING_NEW`，设置访谈仍以一张卡片开场。这些评测每晚也会运行。手动运行：

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## 签名

Casama 服务器会用目录的公钥检查 `manifest.sig`（针对 `manifest.json` 精确字节的 base64 Ed25519 签名），然后根据清单中的哈希检查它读取的每个 JSON 文件。为你自己的目录签名：

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` 是 PKCS8 PEM 或 base64 编码的 32 字节原始种子；公钥是 base64 编码的 32 字节原始数据。请把私钥保存在 CI 的机密中，绝不要放在仓库里。

## 相关内容

- [机器人模板格式](/develop/bot-templates)
- [插件](/develop/plugins)
- [借助 AI Agent 开发](/develop/agents)：`casama-gallery` 技能可以替你添加条目
