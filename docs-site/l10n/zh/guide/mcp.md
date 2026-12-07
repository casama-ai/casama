# 将 AI 应用连接到 Casama（MCP）

Casama 是一个 MCP 服务器，因此 Claude、ChatGPT、Gemini CLI、Cursor 等 AI 应用和其他 MCP 客户端可以列出你的机器人、给它们派任务并读取结果。当你在另一个 AI 应用中工作，又想让一个拥有自己的电脑、记忆和工具的 Casama 机器人完成部分工作时，就可以用它。

连接方式有两种：

| | 托管，通过 URL | 本地，通过 stdio |
| --- | --- | --- |
| 地址 | `https://<your Casama API>/mcp`（Streamable HTTP） | 来自 `@casama/mcp` 的 `casama-mcp` 命令 |
| 最适合 | 只接受 URL 的应用：网页和移动端 AI 应用、自定义连接器 | 桌面编程工具 |
| 登录 | OAuth，或工作区 API 密钥 | 你的 `casama login` 会话，或 `CASAMA_TOKEN` |
| 范围 | 一个工作区 | 你所属的每个工作区 |

两种方式提供相同的工具，你的机器人的批准、操作规则和预算在两种方式下都同样适用。

在 Casama 上开发？[文档工具](#docs-tools-for-building-on-casama)让编程智能代理无需登录即可搜索这些文档和 API 参考。

本页介绍 AI 应用如何使用 Casama。要让你的机器人把其他 MCP 服务器当作工具使用，请参见[连接](/guide/connections)。

<ReelEmbed id="i1" />

## 找到你的地址

1. 打开 **设置 → 工作区设置**，再打开 **高级**。
2. 在 **连接 AI 应用** 下复制地址。

它是你的 API 地址加上 `/mcp`，例如 `https://api.example.com/mcp`。自托管用户可以用 `PUBLIC_API_URL` 设定对外公布的地址；否则 Casama 使用请求进来时的地址。

## 将 Casama 添加到你的 AI 应用

在 Casama Cloud 上，地址是 `https://api.casama.ai/mcp`。在你自己的服务器上，请使用[你的地址](#find-your-address)。下面每个应用都通过 OAuth 登录：你在 Casama 中选择工作区并点 **允许**，与[通过 OAuth 托管连接](#hosted-with-oauth-recommended)中一样。

| 应用 | 在哪里添加 |
| --- | --- |
| Claude（claude.ai 和桌面应用） | **设置 → 连接器 → 添加自定义连接器**。填写名称（Casama）和地址，然后点 **连接**。 |
| ChatGPT | 在 **设置 → 应用 → 高级设置** 中打开开发者模式，然后用该地址和 OAuth 登录创建一个应用。 |
| Gemini（Gemini 应用） | 在 Gemini 应用的设置中打开 **开发者模式**，然后用该地址添加一个远程 MCP 服务器。参见[在 Gemini 中使用 Casama](#use-casama-in-gemini)。 |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`，或 `gemini mcp add --transport http casama https://api.casama.ai/mcp`。然后运行 `/mcp auth casama`。 |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`，然后用 `/mcp` 登录。 |
| VS Code（Copilot） | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | 在 `~/.cursor/mcp.json` 的 `mcpServers` 下把地址作为 `"url"` 添加。 |

这些应用更新后菜单名称可能会变；请找“连接器”“应用”或“MCP 服务器”。无法用 OAuth 登录的应用可以使用 [API 密钥](#hosted-with-an-api-key)。

可以试试这样的请求：

- “列出我的 Casama 机器人。”
- “让我的研究机器人比较三款适合五人面包店的 CRM，并给我一张表格。”
- “我的 Casama 机器人有没有在等我批准的步骤？”

## 通过 OAuth 托管连接（推荐）

1. 在你的 AI 应用中添加自定义连接器或远程 MCP 服务器，并填写地址：

   ```text
   https://api.example.com/mcp
   ```

2. 应用会自动找到 Casama 的登录入口、完成注册，并在浏览器中打开 Casama。
3. 在显示该应用想要使用 Casama 的页面上，选择 **工作区**，然后点 **允许**（或 **拒绝**）。
4. 看到 **完成。你可以回到 AI 应用了。** 后，返回该应用。

该应用以你的身份操作，且仅限那一个工作区。它的访问令牌有效期为一小时。应用会用刷新令牌续期，刷新令牌有效期 60 天，每次使用后都会更换。连接记录会写入工作区的审计日志。

## 通过 API 密钥托管连接

对不支持 OAuth 的应用或脚本，请使用密钥。所有者和管理员可以创建密钥。

1. 打开 **设置 → 工作区设置 → 高级 → 连接 AI 应用**。
2. 点 **新建 API 密钥**，输入 **名称**，然后点 **创建**。
3. 复制密钥（以 `ksk_` 开头）。它不会再次显示。

密钥以创建者的身份操作，且仅限该工作区。你可以随时在那里撤销它。如果创建者离开工作区，密钥或 OAuth 连接也会失效。

Cursor（`~/.cursor/mcp.json`）：

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code：

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

任何支持带自定义请求头的 Streamable HTTP 的客户端都可以用同样的方法。

## 本地，通过 stdio

本地服务器在你的机器上运行，使用与 Casama CLI 相同的登录。`@casama/mcp` 也以 `ai.casama/casama` 的名称收录在官方 MCP Registry 中，因此能浏览该注册表的工具可以直接从那里添加。

1. 用 CLI 登录：

   ```sh
   casama login
   ```

2. 将服务器添加到你的工具中。Claude Code：

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   任何接受 JSON 配置的工具：

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| 环境变量 | 作用 |
| --- | --- |
| `CASAMA_API_URL` | 你的 Casama API。默认：`casama config` 中的地址，否则为 `https://api.casama.ai`。 |
| `CASAMA_TOKEN` | 代替 CLI 已保存会话使用的访问令牌 |
| `CASAMA_CONFIG_DIR` | CLI 已保存会话和配置的位置 |
| `CASAMA_DOCS_URL` | 文档工具读取文档的位置。默认：`https://docs.casama.ai` |

使用 CLI 会话时，服务器会按需刷新你的登录。参见 [CLI](/develop/cli)。

## 工具

**读取** 表示该工具只读取。**更改** 表示它可以更改 Casama 中的内容，**行动** 表示它可能导致 Casama 之外的操作。每个工具都会告诉 AI 应用自己属于哪一类，这样应用可以在调用会更改或行动的工具之前先问你。

| 工具 | 类型 | 作用 |
| --- | --- | --- |
| `list_workspaces` | 读取 | 你所属的工作区，以及你的角色 |
| `list_bots` | 读取 | 工作区中的机器人及其状态。可选择传入工作区的 slug、名称或 id。 |
| `ask_bot` | 行动 | 向机器人（按名称或 id）发送消息，并等待执行完成、失败或需要批准。返回回复、用到的工具、费用，以及对话和执行的 id。传入 `conversation_id` 可继续一个对话，传入 `wait_seconds`（5–120）可缩短等待：届时仍在工作的机器人会回复“仍在工作”并附上执行 id，完成时你会收到通知。机器人可能会使用它的电脑和已连接的应用；有风险的步骤会等待批准。 |
| `get_run` | 读取 | 一次执行的状态和费用，以及最近的事件：工具调用、输出和错误 |
| `react_to_message` | 更改 | 用一个表情回应一条消息，或撤回你的回应（`remove`）。不传 `message_id` 时，会回应对话中机器人的最新回复。👍 或 👎 会告诉机器人这条回复是否有用。 |
| `what_needs_me` | 读取 | 等你处理的事项：批准、接管和建议，每项都附有在 Casama 中打开它的链接 |
| `list_approvals` | 读取 | 工作区中等待批准的操作 |
| `decide_approval` | 行动 | 批准或拒绝一项待处理的操作。机器人会立即继续，或跳过该步骤。Gemini 从不做决定：它只会拿到该批准的链接（[原因](#use-casama-in-gemini)）。 |
| `list_routines` | 读取 | 你的机器人的例行任务，包括时间安排和下次执行。可选择指定机器人。 |
| `run_routine` | 行动 | 按名称或 id 立即启动一个例行任务。传入 `request_id`，一分钟内重试就不会启动两次。结果会像定时执行一样出现在 Casama 中。 |
| `list_sites` | 读取 | 以自己的地址发布到网上的页面，以及它们的主机和状态 |
| `list_domains`、`get_domain` | 读取 | 已连接和已购买的域名：各自显示的网站、状态、需要添加的 DNS 记录以及 DNS 当前的情况 |
| `check_domain` | 更改 | 立即检查域名的 DNS 和证书（管理员） |
| `connect_domain` | 更改 | 连接工作区拥有的域名，可选择连到某个已发布的网站；返回需要添加的记录（管理员） |
| `search_domains` | 读取 | 域名及其可用性和价格。只有人才能购买，而且要在 App 中购买。 |
| `list_packs` | 读取 | 工作区中已安装的组合包 |
| `preview_pack` | 读取 | 来自 GitHub 或插件目录的组合包会添加什么，以及要安装的提交 |
| `install_pack` | 更改 | 按预览时的提交安装组合包。密钥在 App 中添加，绝不通过 MCP 传递。 |

两种服务器都提供[文档工具](#docs-tools-for-building-on-casama)，本地服务器还提供 `check_plugin` 和 `gallery_search`。

`ask_bot` 最多等待 10 分钟，除非你传入 `wait_seconds`。如果机器人需要批准，结果会显示 `waiting_approval`；请在 Casama App 中批准，或者在工作区允许的情况下用 `decide_approval` 批准。

## 用于在 Casama 上开发的文档工具

为在 Casama 上开发的人及其编程 Agent，我们在 `https://api.casama.ai/mcp/docs` 提供了一个只含文档的服务器。它无需登录，也看不到任何账号。自托管服务器也有一个，位于 `/mcp/docs`，读取随该服务器一起发布的文档。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| 工具 | 作用 |
| --- | --- |
| `search_docs` | 按关键词搜索这些文档，返回最匹配的章节及其地址 |
| `read_doc` | 按路径（`/develop/plugins`）或地址以 Markdown 返回一个页面。传入 `section` 可只取一个章节。 |
| `list_doc_pages` | 所有页面及其标题和地址 |
| `get_api_operation` | 按 operationId（`sendMessage`）、`METHOD /path` 或关键词查询 [HTTP API](/develop/api)，并以类型形式显示参数、请求体和响应 |
| `check_plugin` | 仅限本地服务器：按 Casama 安装时的方式检查一个[插件](/develop/plugins)文件夹 |
| `gallery_search` | 仅限本地服务器：在[精选库](https://gallery.casama.ai)中搜索现成的技能、应用、例行任务、机器人、插件、入门套装和风格，让 Agent 先复用已有的，再考虑自己构建 |

本地服务器也有这些工具。若只运行它们，无需登录：

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

智能代理了解 Casama 的其他方式，请参见[借助 AI 智能代理构建](/develop/agents)。

## 允许来自 AI 应用的批准

默认情况下，已连接的应用不能批准或拒绝你的机器人的操作，这样机器人就无法让发起请求的应用来批准它自己的高风险步骤。

如需更改，所有者或管理员可打开 **设置 → 工作区设置 → 高级 → 连接 AI 应用**，并打开 **允许来自 AI 应用的批准**。

| 连接 | 能否使用 `decide_approval` |
| --- | --- |
| OAuth 或 API 密钥 | 仅在 **允许来自 AI 应用的批准** 打开时 |
| 使用你自己登录的本地 stdio | 能，与 App 相同 |
| Gemini（Google 的“已关联的应用”登录） | 不能。它会拿到 Casama 中该批准的链接 |

无论哪种方式，高风险步骤仍会停下来等待决定。参见[自主程度、批准与操作规则](/guide/autonomy)。

## 在 Gemini 中使用 Casama

Gemini 像上面的应用一样通过 OAuth 登录 Casama。Google 的登录通过它自己的“已关联的应用”地址（`oauth-redirect.googleusercontent.com`）返回，Casama 会在 **允许** 页面上把 Gemini 显示为已知应用。目前你可以通过 Gemini 应用的 **开发者模式** 自行添加 Casama：

1. 在 Gemini 应用的设置中打开开发者模式。
2. 添加一个远程 MCP 服务器，地址为 `https://api.casama.ai/mcp`（或[你自己的地址](#find-your-address)）。
3. Gemini 要求时登录 Casama，选择工作区并点 **允许**。

然后你可以这样问：

- “@Casama 问问 Research，发布清单上还剩什么”
- “@Casama 有什么需要我处理？”
- “在 Casama 中运行我的晨间简报”

批准始终留在 Casama 中。Gemini 可以列出等你处理的事项，但 `decide_approval` 从不替 Gemini 做决定，即使[允许来自 AI 应用的批准](#allow-approvals-from-ai-apps)已打开：它会回复一个链接，在 Casama 中打开该批准，由你在那里查看。Gemini 和其他应用一样，可在[已连接的应用](#see-and-disconnect-connected-apps)中断开。

## 已连接的应用能看到什么

已连接的应用以你的身份在一个工作区内操作，并且只能通过上面的[工具](#tools)。它遵循与 Casama App 相同的规则，因此只能访问你在 App 中能访问的内容。没有任何工具会读取你的连接密钥、购买任何东西或更改账单，而且除非所有者或管理员[允许](#allow-approvals-from-ai-apps)，`decide_approval` 会被拒绝。该应用如何处理它读到的内容，受该应用自己的隐私政策约束。参见[隐私与安全](/guide/privacy)和 [casama.ai/privacy](https://casama.ai/privacy)。

## 查看和断开已连接的应用

打开 **设置 → 工作区设置**，打开 **高级**，找到 **已连接的 AI 应用**。这里列出了你通过登录连接的每个应用，以及上次使用的时间。所有者和管理员可以看到工作区中每个人连接的应用，以及是谁连接的。

点应用旁边的 **断开连接**。它会立即失去对工作区的访问：下一次请求会被拒绝，也无法续期登录。要再次使用，请从该应用重新连接。在应用内移除 Casama 也会结束它的访问。

API 密钥在 **连接 AI 应用** 中被撤销后会立即失效，离开工作区则会切断你与它建立的所有连接。有疑问请联系：[support@casama.ai](mailto:support@casama.ai)。

## 限制

- 本地服务器需要 Node.js 20 或更高版本。
- OAuth 连接和 API 密钥不算作两步登录。在要求管理员使用两步登录的工作区中，它们只能获得成员权限。
- **连接 AI 应用** 部分只对所有者和管理员显示。
- OAuth 登录只接受重定向地址为 `https` 或 `localhost` 的应用。

## 目录

Casama 以 `ai.casama/casama` 的名称收录在[官方 MCP 注册表](https://registry.modelcontextprotocol.io/)中，也收录在从中读取数据的各个目录中：

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## 相关内容

- [连接](/guide/connections)
- [自主程度、批准与操作规则](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [借助 AI 智能代理构建](/develop/agents)
- [与外部智能代理对话（A2A）](/develop/a2a)
