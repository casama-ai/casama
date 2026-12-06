# 组合包

组合包是一种[插件](./plugins.md)，带来的不只是机器人的技能和工具：完整的机器人、例行任务、要连接的应用、工作区技能和风格，一次安装全部设置好。它仍然是 GitHub 上的一个 Agent Plugins 1.0 文件夹。额外的部分放在 `com.casama/` 文件夹中，其他读取该格式的应用会忽略它，因此组合包在其他地方仍可作为普通插件使用。

人们可以在精选库的 **Packs** 栏目中找到组合包，或在 **Gallery > Add a pack from a link** 下粘贴 GitHub 链接。在安装任何东西之前，他们会看到每个机器人、技能、例行任务、应用和风格，可以取消勾选不想要的内容，回答组合包的问题，并查看它可以访问的范围。Casama 会安装他们预览的那个确切提交。

从示例 [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack) 开始，或生成一个骨架：

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## 文件夹

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| 字段 | 作用 |
|---|---|
| `format`、`version` | 固定为 `"casama.pack"` 和 `1`。较新的版本会被旧服务器拒绝，而不会被误读 |
| `title` | 用户看到的名称，最多 64 个字符。没有它时，使用插件的 `name` 转成易读形式（`stand-up-kit` → "Stand up kit"）。插件的 `name` 仍是组合包在更新时的身份标识 |
| `icon` | 用于栏目展示的 Lucide 图标名称 |
| `summary` | 一行文字，最多 160 个字符 |
| `inputs` | 安装时询问的问题，最多 6 个，采用精选库的格式（`text`、`number`、`time`、`choice`……）。角色设定、起始建议、例行任务指令和日程中的 `{{key}}` 会填入答案；`time` 类型的答案还会提供 `{{key.hour}}` 和 `{{key.minute}}` |
| `needs.apps` | 与组合包配合效果最好的内置或精选库应用；安装后会请用户连接它们 |
| `includes` | 随之一起安装的精选库条目，最多 12 个（`skill`、`app`、`routine`、`bot`、`theme`、`scheme`、`wallpaper`、`plugin`），或通过 `url` 和 `commit` 指定的另一个插件 |
| `workspace_skills` | `skills/` 中提供给整个工作区而不是某个机器人的技能。没有机器人指定的技能也会提供给工作区 |
| `examples` | 最多 3 个可以问的问题，显示在栏目中 |

没有对应问题的占位符会导致组合包被拒绝；没有被使用的问题会产生警告。卡片文件（`com.casama/cards/`）不会在安装时填充：它们的 `{{result…}}` 绑定会在每次工具运行时从工具结果中填充（[为你的工具添加卡片](./plugins.md#cards-for-your-tools)）。

### 机器人

`com.casama/bots/<id>.json` 采用精选库的机器人格式，外加机器人从组合包中获得的内容：

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` 指定 `skills/` 下的文件夹，`routines` 指定 `com.casama/routines/` 下的文件，`tools` 指定 `mcp.json` 中的服务器。指定了工具的机器人会获得插件的服务器；如果没有任何机器人指定，组合包中的每个机器人都会获得它们。
- `autonomy` 为 `ask_always` 或 `ask_risky`。组合包中的机器人从不会一开始就完全自主：`autonomous` 会被降为 `ask_risky`，并给出警告。
- `rules` 只能收窄机器人可以做的事：`ask`（先询问）或 `hand_off`（由人来做），按 `tool`、`group` 或 `category`（`send`、`pay`、`delete`、`publish`、`share`、`sign_in`）匹配。允许类的规则会被跳过。最多 20 条。
- `knowledge` 是机器人读取的来源，最多 5 个：`website`（一个 `https` 地址，`max_pages` 最多 200，默认 20）或 `github`（一个 `github.com` 仓库）。它们每天同步一次，会产生少量费用，所以预览中会统计页数。

### 例行任务

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

例行任务在列出它的机器人上运行，否则在用户选择的机器人上运行，再否则在组合包的第一个机器人上运行。来自 Casama 尚未审核的组合包的例行任务，初始状态为关闭。

### 应用与风格

`com.casama/apps/<id>/app.json` 采用精选库的应用格式，外加一个 `name`。组合包中的应用会以 `<pack>.<id>` 的形式加入该工作区的应用列表。应用不能使用与连接到不同主机的内置或精选库应用相同的名称。

风格就是精选库的主题、配色方案和壁纸文件，外加一个 `name`。它们会在安装后在设备上提供选择；绝不会自行更改任何人的外观。

## 它可以访问什么

预览和 `plugin-check` 会根据文件本身，而不是作者的说法，计算出：

- 它是否运行代码，以及在多少个机器人的电脑上运行；
- 它的服务器、应用和知识来源访问的每个主机；
- 它请求的机密和设置；
- 按默认答案计算，它的例行任务每周安排多少次执行；
- 它的机器人读取多少个知识来源和页面。

访问范围扩大的更新（新的主机、机密或服务器）会在安装前再次询问。

## 安装、更新与移除

- **安装**会创建普通的机器人、技能、例行任务和连接。机器人同样受到限制和模型策略的约束，与你自己创建的机器人一样。工作区技能需要管理员；其他人安装时会跳过并附上说明。工作区的精选库规则（**设置 > 精选库**）同样适用：目录中的组合包按其插件条目（`plugin/<id>`），链接按其仓库（`repo/<owner>:<repo>`），文件或分享链接按其名称（`pack/<name>`）。需要管理员批准时，整个请求都会等待管理员处理。
- **更新**会显示每个机器人、技能、例行任务、应用、风格和服务器的差异。你编辑过的内容会保留你的版本，除非你选择组合包的版本；新版本删掉的内容仍会留给你。
- **移除**会带走组合包的工具和你没有修改过的条目。除非你要求删除，否则机器人会保留，你编辑过的任何内容也会保留。

## 分享为组合包

任何人都可以把机器人做成组合包：在应用中使用 **以组合包分享**、`casama packs export`，或 `POST /v1/orgs/{id}/packs/export`。它会写入机器人的角色设定、技能（连同文件）、定时例行任务、它们使用的应用（只有名称，绝不包含登录信息）、它们的插件（链接和提交），以及（可选）这台设备的风格。记忆、聊天、文件和机密绝不会被包含。分享之前，每个文件都会被扫描，查找看起来像密钥的内容以及工作区自身的机密值。

分享链接（`POST /v1/orgs/{id}/packs/share`）对任何已登录的人有效 30 天，可以提前结束，也可以被举报。

## 检查组合包

```sh
npx @casama/plugin-check my-kit --strict
```

它会输出组合包的机器人、技能、例行任务、应用、风格、规则、问题和访问范围，遇到 Casama 会拒绝的任何内容都会失败。`casama init` 生成的 GitHub 工作流会在每次推送时运行同样的检查。

## API

| | |
|---|---|
| `POST /v1/packs/preview` | 组合包会带来什么：提供 `url`（以及 `commit`）、`gallery_id`、`share_token` 或 `files` |
| `POST /v1/packs` | 安装：同样的来源，外加 `skip`、`inputs`、`secrets`、`settings`、`bot_id`、`routines_on`。201 表示已安装，202 表示等待管理员 |
| `GET /v1/packs?org_id=` | 已安装的组合包，含每个条目以及你是否编辑过它 |
| `GET`/`POST /v1/packs/{id}/update` | 以差异形式显示新版本；用 `commit`、`take_theirs`、`confirm_reach` 应用 |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | 移除 |
| `POST /v1/orgs/{id}/packs/export`、`.../share` | 分享为组合包 |
| `GET`/`DELETE /v1/pack-shares/{token}` | 分享链接的预览；结束分享链接 |
| `GET /v1/gallery/packs` | 组合包栏目 |

此外还有：[CLI](./cli.md) 中的 `casama packs preview|install|list|update|remove|export`、[TypeScript 客户端](./typescript.md)中的 `client.packs`、[Dart SDK](./sdk.md) 中的 `client.packs`，以及 MCP 上的 `list_packs`、`preview_pack` 和 `install_pack`。

## 限制

每个组合包最多 5 个机器人、30 个技能、20 个例行任务、12 个应用、12 个风格、12 个附带条目、6 个问题，每个机器人最多 20 条规则和 5 个知识来源；插件的限制（400 个文件、10 MB）适用于整个文件夹。
