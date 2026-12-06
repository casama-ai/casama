# 插件

插件只需一次安装，就能为机器人带来新技能和新工具。Casama 读取开放的 [Agent Plugins 1.0](https://agent-plugins.org) 格式，所以插件就是 GitHub 上一个包含 `plugin.json` 的文件夹，还可以包含 `mcp.json`（工具服务器）和 `skills/` 文件夹。为其他读取该格式的应用编写的插件，在 Casama 中也能使用。

用户在机器人设置的 **Plugins** 下粘贴插件的 GitHub 链接即可安装。在任何东西运行之前，他们会看到插件添加的内容，Casama 会安装他们审阅过的那个确切提交。

插件还可以为工作区带来完整的机器人、例行任务、应用和风格：那就是[组合包](./packs.md)，即在同一文件夹中再加一个 `com.casama/` 文件夹。

最快的入门方式是示例 [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin)：一个站会技能，外加一个带一个机密的小型笔记服务器。

## 插件包含什么

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` 必须是上面的 1.0.0 地址。其他版本会被拒绝。
- `name`：小写字母、数字、点和短横线，最多 64 个字符，以字母或数字开头和结尾，不能包含 `--` 或 `..`。它在不同版本之间不能改变：名称改变的更新会被拒绝。
- `version`、`description`、`homepage`、`repository` 和 `license` 为字符串；`keywords` 为字符串列表；`author` 只有 `name`、`email` 和 `url`。
- 其他顶层字段会被忽略，并给出警告。应用专属的设置请放在 `extensions` 下。

### 技能

`skills/` 中每个直接包含 `SKILL.md` 的子文件夹就是一个技能，采用开放的 [Agent Skills](https://agentskills.io) 布局：

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`：小写字母、数字、`-` 和 `_`，最多 63 个字符。请使用文件夹的名称。
- `description` 必填；Casama 保留前 300 个字符。机器人选择技能时会看到它，所以要写明什么时候使用。
- 技能的其他文件会随之复制到机器人的电脑上（`~/skills/<name>/`），并保留可执行位。最多 60 个文件，每个 1 MB，总共 5 MB，文件名由字母、数字、`.`、`_`、`-` 和 `/` 组成。
- 有问题的技能会被跳过并给出警告；插件的其余部分仍会安装。

### MCP 服务器（mcp.json）

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

服务器有两种：

| 类型 | 运行位置 | 字段 |
| --- | --- | --- |
| `stdio` | 在机器人的电脑内，由 Casama 启动 | `command`、`args`、`env`、`cwd` |
| `streamable-http` 或 `sse` | 你自己的服务器，由 Casama 调用 | `url`、`headers` |

`stdio` 服务器的规则：

- `command` 是一个程序（`node`、`python3`），或插件内以 `./` 开头的路径（`./bin/server`）。不能是 Shell 命令行，不能包含空格。
- `${PLUGIN_ROOT}`（插件文件所在位置）和 `${PLUGIN_DATA}`（一个在更新后仍保留的文件夹）会被填入，但仅限 `args`、`env` 的值和 `cwd` 中。服务器也会以 `PLUGIN_ROOT` 和 `PLUGIN_DATA` 环境变量的形式获得它们；`env` 本身不能设置这两个变量。
- `cwd` 必须位于插件或其数据文件夹之内。不设置时，服务器在 `PLUGIN_ROOT` 中启动。

远程服务器的规则：

- `url` 使用 https（纯 http 仅限 `localhost`、`127.x` 和 `::1`），不能包含用户名、密码或 `#fragment`。
- 请求头名称必须有效且不能重复。

包含其他字段或违反规则的服务器会被跳过，并给出警告。有问题的 `mcp.json`（不是 JSON、`$schema` 不同、没有 `mcpServers`，或有其他顶层字段）只会关闭该插件的服务器；其技能仍会安装。

## 机密

该格式没有声明机密的方式，并且禁止把机密放在 `env` 或 `headers` 中。Casama 在自己的扩展下增加了这一功能：

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`：大写字母、数字和 `_`，以字母开头，最多 64 个字符。
- `server`：`mcp.json` 中某个服务器的键。
- 对于 `stdio` 服务器，`env` 指定值所放入的环境变量。对于远程服务器，`header` 指定请求头，`format`（可选，必须包含 `{{value}}`）决定其格式。
- `description` 会显示给安装者（前 300 个字符）。请说明从哪里获取该值。
- 缺少有效 `name`、已知 `server`，或缺少其服务器所需的 `env` 或 `header` 的机密会被忽略，并给出警告。

安装前会要求安装者提供每个机密。这些值保存在 Casama 的保管库中，绝不会放在插件的设置里，也绝不会显示给模型，并且会沿用到后续更新中。

## 设置

不属于机密的值，例如文件夹名称或区域，就是设置。它们与机密并列声明，填有默认值，之后可在插件页面上编辑（或通过 `PATCH /v1/plugins/{id}/settings`），保存在连接的设置中，而不是保管库中：

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

规则与机密相同：`stdio` 服务器用 `env`，远程服务器用 `header`（以及可选的 `format`）。最多 20 个设置；设置不能与机密同名，值为一行，最多 500 个字符。设置会沿用到后续更新中。

## 机器人的电脑

`stdio` 服务器在机器人的沙盒 Linux 电脑中运行，绝不会在 Casama 的服务器上运行。请针对这个环境编写：

- **Ubuntu 24.04**，带有 **Node.js 24**、**Python 3**（含 `pip` 和 `venv`）、bash、git、curl、jq 和 ripgrep，外加 Chromium 和 Playwright。其他任何东西，请随插件一起提供。
- 以非特权用户（`casama`）身份运行。主文件夹是唯一持久且可写的位置，另外还有 `/tmp`。你的文件位于 `~/.casama/plugins/<name>/`，数据位于 `~/.casama/plugin-data/<name>/`。
- **不会替你安装任何东西。** Casama 只复制插件的文件；它不会运行 `npm install` 或 `pip install`。请把服务器打包成一个文件（Node 可用 `esbuild --bundle --platform=node`），或提交它需要的依赖。`npx` 可以使用，但首次启动时会下载软件包，而服务器只有 **30 秒**时间响应 `initialize`。
- **网络**会经过出站代理，它会阻止私有地址和云元数据地址。插件的本地服务器按设计无法访问私有网络。
- 电脑默认空闲 5 分钟后进入睡眠（用户可以选择 15、30 或 60 分钟），空闲的服务器会在 10 分钟后停止；下次调用时 Casama 会重新启动它。请把状态保存在 `PLUGIN_DATA` 中，而不是内存里。
- 把日志写到 stderr。stdout 是 MCP 通道（每行一条 JSON-RPC 消息）。
- 在 git 中把可执行文件标记为可执行（`git update-index --chmod=+x bin/server`），或用 `node` 或 `python3` 启动它们。

## 在个人自己的电脑上

如果安装插件的人已配对 Casama 桌面应用并开启了 **本地工具（MCP）**，且那台电脑在线，此人可以选择在那里运行插件的 `stdio` 服务器，而不是在机器人的电脑上（`POST /v1/plugins` 或 `POST /v1/packs` 上的 `device_id`）。远程服务器不受影响。此时：

- Casama 会把软件包复制到那台电脑的 `~/.casama/plugins/<name>/`，数据放在 `~/.casama/plugin-data/<name>/`；`${PLUGIN_ROOT}`、`${PLUGIN_DATA}` 和 `./` 路径都会在那里解析。这些文件夹位于此人与机器人共享的文件夹之外，因此机器人无法修改代码。
- 机密和设置会像在机器人电脑上一样填入环境变量。命令在此人的 macOS、Windows 或 Linux 上运行，使用那里已安装的程序，所以请说明你的服务器需要什么。
- 只有代表此人的执行才能使用这些工具；在其他人的聊天中不会提供它们，机器人也会说明原因。电脑离线时，调用会提示这一点。
- 只有此人可以更新插件或修改其设置；任何管理该机器人的人都可以移除它，移除时也会从那台电脑上删除。
- 插件页面会显示“运行于”以及电脑名称。

## 工具与批准

Casama 会在安装时以及每次更新时列出每个服务器的工具（为了列出 `stdio` 工具，它会启动机器人的电脑）。每个工具的风险等级来自其 MCP 注解：

| 注解 | 风险 |
| --- | --- |
| `readOnlyHint: true` | 低 |
| `destructiveHint: true` | 高 |
| 都没有 | 中 |

机器人的自主程度设置决定了哪些风险等级需要先获得别人的批准（参见[自主程度与批准](/guide/autonomy)），用户也可以像对待任何连接一样修改任意工具的风险等级。请如实标注：无需询问就能运行的只读工具会让插件用起来很顺手。

## 为你的工具添加卡片

工具的结果通常以文字形式通过机器人传达给用户。插件也可以改为把它显示为卡片：每个工具一个文件 `com.casama/cards/<tool>.json`，指定应用已经能绘制的目录中的一种卡片。没有新的组件，没有 HTML，也没有网页视图：卡片以原生方式、按应用自己的外观绘制。

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** 必填，值为 `1`。较新的格式会被跳过，因此旧版 Casama 会显示文字。
- **`card`** 是目录中的一个组件，文件的其余部分是它的字段：`Details`、`Checklist`、`Event`、`Agenda`、`Schedule`、`Results`、`MessageList`、`Stats`、`Map`、`PersonPicker`、`MessageDraft`，实时卡片（`Weather`、`Quote`、`Watchlist`、`Currency`、`Score`、`Flight`、`Parcel` 等；由你的插件填充的卡片会把你的插件列为来源，Casama 不会刷新它），组合卡片（`Recipe`、`Summary`、`Media`、`Comparison`、`Status`、`Timeline` 等），或基础组件（`Text`、`Image`、`Video`……）。字段就是机器人的 `ui.show` 工具所接受的字段（列在 [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts) 中，机器人通过其 `ui.catalog` 工具读取的参考）。如果要用多个基础组件组成布局，请改为提供 `"components": [ … ]`（一个扁平列表，其中一个带有 `"id": "root"`）。
- **绑定。** `{{result.path}}` 读取工具的结果：其 MCP `structuredContent`，否则将其文本解析为 JSON。路径形如 `result.a.b` 或 `result.items[0].name`。只包含一个绑定的字符串会保留值的类型（数字、列表、`true`），所以 `"labels": "{{result.days}}"` 可以为图表提供标签。没有值的绑定会让可选字段被省略；在其他文本中则变为空。
- **列表。** 在卡片的列表中（`rows`、`items`、`events`、`messages`、`markers`……），带有 `"each": "result.items"` 的行会对每个条目重复一次，可使用 `{{item.x}}` 和 `{{index}}`（从 0 开始）。`"max"` 用于限制数量（默认 20，最多 60）。
- **`when`**（可选）是一个路径。只有当它有值时（不缺失、不为空、不是 `false` 或空列表）才显示卡片；否则结果仍以文字显示。
- **按钮**就是卡片本来就有的按钮，与机器人卡片中的所有按钮一样，它们会把用户的回答作为消息发送。卡片从不调用工具，因此批准和规则依然适用。

工具运行后，Casama 会填充卡片，像检查机器人的 `ui.show` 一样检查填充后的卡片，并将其显示在回复下方。机器人和以前一样获得纯结果，另外还有一行说明它已显示为卡片，这样机器人就不会重复内容。如果卡片无法填充或未通过检查（缺少必填字段、时间不是 ISO 8601 格式、行数过多），结果仍以文字显示，原因会写入服务器日志。不支持该卡片组件的旧版应用会跳过它，所以也要让机器人用文字说一句。

检查工具会拒绝以下卡片：组件不在目录中、存在无法填充的绑定（`{{env.HOME}}`、未闭合的 `{{`、在 `each` 行之外的 `{{item.x}}`），或字段类型错误。被拒绝的卡片会被跳过并给出警告（插件仍会安装），因此 `plugin-check --strict` 会因此失败；plugin-check 还会列出哪些工具有卡片。请让你的工具返回 `structuredContent`，这样卡片就不会依赖文字的措辞。[`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) 把一个拉取请求显示为 Details 卡片，把多个拉取请求的列表显示为 Results。

## 检查你的插件

`casama-plugin-check` 运行与 Casama 安装时相同的检查，并针对那些能顺利安装、但在机器人电脑上会出问题的情况给出提示（缺少文件、镜像中没有的程序、不可执行的脚本、尚未提交的文件）。

在 GitHub 上，把它加入插件的工作流：

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

当 Casama 会拒绝该插件时，以及（在默认的 `strict: true` 下）当它会跳过或忽略任何内容时，检查都会失败。在本地运行（Node 20+）：

```sh
npx @casama/plugin-check ../my-plugin
```

编程 Agent 可以通过 [Casama MCP 服务器](/guide/mcp#docs-tools-for-building-on-casama)的 `check_plugin` 工具运行同样的检查。

加上 `--json` 以 JSON 格式输出结果，加上 `--strict` 则在 Casama 会跳过或忽略某些内容时也判定失败，与 GitHub Action 的默认行为一致。

## 发布与安装

1. 把插件推送到一个**公开的** GitHub 仓库。可以是整个仓库，也可以是其中的一个文件夹。
2. 分享链接：`https://github.com/you/my-plugin`，或用 `https://github.com/you/repo/tree/main/plugins/my-plugin` 指向某个文件夹或分支。
3. 在 Casama 中，打开机器人的设置 → **插件** → **添加插件**，然后粘贴链接。Casama 会显示技能、每个服务器的命令或地址、它访问的主机、它需要的机密以及任何警告，然后安装那个确切的提交。

**插件目录：** 机器人的 **Add a plugin** 面板还会列出来自[开放精选库](https://gallery.casama.ai/#plugin)的 **Reviewed plugins**。要让你的插件上架，请向 [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) 提交拉取请求，加入 `plugins/<id>/plugin.json`，写明仓库文件夹和要审核的确切提交。从目录添加的人会得到那个提交；发布新版本需要再提交一个修改 `commit` 的拉取请求。

机器人也可以在聊天中推荐插件。卡片会打开同样的安装面板，因此用户仍然会看到它添加的内容并输入所需的机密。

**更新：** 推送一个新提交。用户在插件页面上点击 **Check for update**，即可在更新前看到变化（新增、修改或删除的技能和服务器、新主机、新机密）。请为版本打标签并保持 `version` 为最新，让变化一目了然。

**卸载**会删除插件的技能、文件、服务器和机密。

### 通过 API 安装

应用中的步骤都对应 [HTTP API](/develop/api)，方便你用脚本测试插件。先预览；预览会给出要安装的提交：

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

响应列出了 `name`、`version`、`description`、`repo`、`path`、`commit`、`skills`、`servers`、`secrets`、`hosts` 和 `warnings`。为机器人安装该提交，并为每个机密提供值：

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| 端点 | 作用 |
| --- | --- |
| `GET /v1/plugin-directory` | 精选库中经过审核的插件，每个都附带其固定的提交 |
| `POST /v1/plugins/preview` | 某个 GitHub URL 上的插件会添加什么，基于最新提交或你传入的 `commit` |
| `POST /v1/plugins` | 为机器人安装插件，固定到某个提交 |
| `GET /v1/plugins?bot_id=...` | 机器人的插件，以及每个服务器的状态和工具 |
| `GET /v1/plugins/{id}/update` | 最新提交以及会发生的变化 |
| `POST /v1/plugins/{id}/update` | 更新到某个提交（`commit`，新的机密还需提供 `secrets`） |
| `DELETE /v1/plugins/{id}` | 卸载 |

## 限制

- 每个插件最多 400 个文件、10 MB。符号链接会被排除。
- 最多 100 张卡片，每张 64 KB，一张卡片中最多 60 个组件。
- 公开的 GitHub 仓库；如果工作区有一个允许用于 `api.github.com` 的 `GITHUB_TOKEN` 机密，也可以是私有仓库。
- 插件按机器人安装，而不是为整个工作区安装（[组合包](./packs.md)可以一次设置多个机器人）。
- `stdio` 服务器在机器人的电脑上运行，或通过桌面应用在安装者自己的电脑上运行（参见[在个人自己的电脑上](#on-a-person-s-own-computer)）。同一台电脑上装有同一插件的两个机器人会共用其文件夹，因此那里保存的是最后一次安装或更新的版本。

## 相关内容

- [组合包](./packs.md)：带来机器人、例行任务、应用和风格的插件
- [技能](/guide/skills)
- [托管 MCP](/guide/mcp)
- [电脑](/guide/computers)：`stdio` 服务器的运行环境
- [自主程度与批准](/guide/autonomy)
- [连接](/guide/connections)
