# 借助 AI Agent 开发

如果你用 Claude Code、Codex 或 Cursor 等编程 Agent 在 Casama 上开发，把这些交给它，它就能根据真实的文档和 API 回答，而不是靠猜。每个选项都免费，并且不需要 Casama 账号。

| 项目 | 为你的 Agent 提供 | 设置方式 |
| --- | --- | --- |
| [Agent 工具包](#the-agent-kit) | 用于插件、API、A2A、机器人模板、精选库和 Casama 仓库的技能，外加文档服务器 | 在 Claude Code 中运行一条命令 |
| [文档服务器（MCP）](#the-docs-server) | 搜索文档、阅读任意页面、查找任意 API 操作 | 一个 URL |
| [Markdown 格式的文档](#docs-as-markdown) | `llms.txt`、每个页面的 Markdown 副本、OpenAPI 文档 | 无需设置 |
| [精选库](#check-the-gallery-first) | 现成的技能、应用、例行任务、机器人、插件和风格，开发之前可以先拿来复用 | `gallery_search`，或纯 JSON |
| [入门项目](#starter-projects) | 可作为起点的插件、技能、机器人或例行任务，附带 `AGENTS.md` | `casama init` |
| [插件检查工具](#check-a-plugin) | 与 Casama 安装时运行的检查相同 | `npx @casama/plugin-check` |
| [TypeScript 客户端](/develop/typescript) | 为每个 API 路由提供类型化调用 | `npm i @casama/client` |

## Agent 工具包

Agent 工具包是一组技能（每项工作一个），外加文档服务器。每个技能包含对应工作的确切格式、限制和步骤，Agent 只在任务需要时才加载它。

| 技能 | 用途 |
| --- | --- |
| `casama-overview` | Casama 是什么、它的概念、文档在哪里，以及接下来该加载哪个技能 |
| `casama-plugin` | 编写、检查并发布[插件](/develop/plugins) |
| `casama-api` | 调用 [HTTP API](/develop/api)：登录、与机器人聊天、跟踪执行、批准、[Webhook](/develop/webhooks)、SDK 和 CLI |
| `casama-a2a` | 通过 [A2A](/develop/a2a) 发布机器人，或调用外部 Agent |
| `casama-bot-template` | [机器人模板](/develop/bot-templates)，以及[以文件形式保存的例行任务和技能](/develop/workspace-files) |
| `casama-gallery` | 向[精选库](https://gallery.casama.ai)添加应用、技能、初始机器人、例行任务创意、插件和主题 |
| `casama-sites` | 将页面作为[网站](/guide/sites-and-domains)发布到独立地址、连接域名、读取 DNS 记录和状态 |
| `casama-contribute` | 修改 Casama 本身。另请参阅[为 Casama 做贡献](/develop/contributing)。 |

**Claude Code：**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex、Cursor 和其他工具：** 把 [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) 中的文件夹复制到你的工具读取技能的位置（Codex 为 `~/.codex/skills`），再添加下面的文档服务器。

**Casama 机器人：** 这个工具包也是一个 Casama 插件。在机器人的设置中，于 **Plugins** 下粘贴 `https://github.com/casama-ai/casama/tree/main/agent-kit`。

## 文档服务器

`https://api.casama.ai/mcp/docs` 是一个提供文档工具的 MCP 服务器（Streamable HTTP）。它无需登录，也看不到任何账号。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor（`~/.cursor/mcp.json`）及其他使用 JSON 配置的工具：

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| 工具 | 作用 |
| --- | --- |
| `search_docs` | 按关键词搜索文档，返回最匹配的章节 |
| `read_doc` | 以 Markdown 返回某个页面或其中的某一节 |
| `list_doc_pages` | 所有页面，含标题和地址 |
| `get_api_operation` | 按 operationId（`sendMessage`）、`METHOD /path`（`POST /v1/routines`）或关键词查找 API 操作，并以类型形式显示其参数、请求体和响应 |

本地服务器 `npx -y @casama/mcp` 拥有相同的工具，另有 `check_plugin` 和 `gallery_search`，以及登录后可操作你的机器人的工具。加上 `--docs-only` 后无需登录即可运行。参见[连接 AI 应用](/guide/mcp#docs-tools-for-building-on-casama)。

自托管服务器同样在 `/mcp/docs` 上响应，使用随它一起发布的文档。

## Markdown 格式的文档

| 地址 | 内容 |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | 所有页面的索引，每页附一行摘要和指向其 Markdown 的链接（[llmstxt.org](https://llmstxt.org)） |
| `docs.casama.ai/<page>.md` | 任意页面的 Markdown：在地址后加上 `.md`，例如 [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | 所有页面合成一个文件，约 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | OpenAPI 3.1 格式的 HTTP API。你自己的服务器会在 `/openapi.json` 提供它自己的版本。 |

每个页面顶部的按钮可以手动完成同样的事：**Copy page** 复制页面的 Markdown，**Open in Claude** 和 **Open in ChatGPT** 会开启一个读取该页面的聊天。

## 先看看精选库

在你的 Agent 编写新的技能、机器人、例行任务、插件或风格之前，让它先到[精选库](https://gallery.casama.ai)里找找：可能已经有人做过了，而且精选库中的条目都经过检查，可以直接添加。

- **MCP：** `npx -y @casama/mcp` 的 `gallery_search` 工具接受普通文字，并可选择要搜索的类型（`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`）。它会返回最佳匹配结果，包括每项可以访问什么、需要什么以及它的页面。
- **终端：** `casama gallery search "summarize unread email"`，或用 `casama init --from-gallery bot/<id>`（或 `plugin/<id>`）从某个机器人或插件开始。参见 [CLI](/develop/cli#the-gallery-gallery)。
- **纯 JSON**，无需登录：

| 文件 | 内容 |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | 主题、配色方案、壁纸和技能 |
| [`apps.json`](https://gallery.casama.ai/apps.json) | 机器人可以连接的应用 |
| [`bots.json`](https://gallery.casama.ai/bots.json) | 初始机器人 |
| [`routines.json`](https://gallery.casama.ai/routines.json) | 例行任务创意 |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | 经过审核的插件，每个都固定到某个提交 |
| [`sets.json`](https://gallery.casama.ai/sets.json) | 搭配使用的条目组成的初始组合 |
| [`authors.json`](https://gallery.casama.ai/authors.json) | 作者及其条目 |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | 以上每个文件的 SHA-256，并在 `manifest.sig` 中用 Ed25519 签名 |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | 每个条目有多少人使用、哪些正在流行，以及其执行的完成率，以 `<type>/<id>` 为键。数值过小的不会列出。 |

每个条目都有一个页面 `https://gallery.casama.ai/i/<type>/<id>/`，上面有 **Open in Casama** 按钮。条目格式参见[精选库目录格式](/develop/gallery-format)。

Casama 中的机器人也会这样做：当有人要求机器人做它没有相应技能或应用的事时，机器人会搜索精选库，并以带 **Add** 按钮的卡片形式推荐匹配项。

## 入门项目

[CLI](/develop/cli) 会生成一个已经通过 Casama 检查的起点：

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

每个起点都包含一个 `AGENTS.md`，告诉你的编程 Agent 该格式的规则、如何检查成果以及文档在哪里。`init` 无需登录，除非传入 `--force`，否则绝不会覆盖文件。

仓库中的示例也都带有一个：[`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) 和 [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)。

## 检查插件

```sh
npx @casama/plugin-check . --strict
```

它运行的是有人安装插件时 Casama 运行的代码，当 Casama 会拒绝该插件时以 1 退出（加上 `--strict` 后，在会跳过任何内容时也以 1 退出）。Agent 可以在每次修改后运行它，并修复它报告的问题。在 CI 中，请使用 GitHub Action，详见[插件](/develop/plugins#check-your-plugin)。

## 与 Agent 协作的技巧

- 在它做任何规划之前，让它先加载 `casama-overview`，或先阅读 `llms.txt`。
- 在它开发技能、机器人、例行任务或插件之前，让它先搜索精选库。
- 做 API 相关工作时，让它用 `get_api_operation` 查找每个操作，而不是凭记忆写请求体。API 会随版本变化；OpenAPI 文档不会出错。
- 把它指向你自己的服务器：本地 MCP 服务器会读取 `CASAMA_API_URL`，而你服务器上的 `/openapi.json` 准确描述了它运行的内容。
- 对于插件，把插件检查放进循环：编写、检查、修复，然后提交。

## 相关内容

- [HTTP API](/develop/api)
- [插件](/develop/plugins)
- [连接 AI 应用（MCP）](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript 客户端](/develop/typescript)
