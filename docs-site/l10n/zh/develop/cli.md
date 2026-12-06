# CLI

`casama` 是 Casama 的命令行客户端。它可以连接任何 Casama 服务器：登录；管理工作区及其成员、模型密钥和机器人；与机器人聊天并观察它工作；查看和管理对话、批准、例行任务、任务、追踪、记忆、技能、插件、应用、机密、知识、频道、项目、资料库和账单；访问机器人的电脑；以文件形式迁移例行任务和技能；以及运行你自己的服务器。每个命令都可以输出 JSON 供脚本使用。

## 安装

### Homebrew（macOS 和 Linux）

```sh
brew install stackwares/tap/casama
```

### 发布版二进制文件

[GitHub](https://github.com/casama-ai/casama-releases/releases) 上的每个 CLI 版本（标签为 `cli-v<version>`）都为各个平台提供了原生二进制文件，旁边附有 SHA-256 校验和文件：

| 平台 | 文件 |
| --- | --- |
| macOS，Apple 芯片 | `casama-<version>-darwin-arm64.tar.gz` |
| macOS，Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux，x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux，ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows，x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

二进制文件是独立的：无需 Dart 运行时。

### 从源码安装

需要 [Dart SDK](https://dart.dev/get-dart) 3.13 或更高版本，以及仓库的克隆：

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## 连接并登录

在你指向其他地方之前，CLI 会连接 Casama Cloud（`https://api.casama.ai`）。如果用你自己的服务器，先保存一次它的地址，然后登录：

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` 会要求输入密码（或读取 `CASAMA_PASSWORD`）。如果你的账号启用了两步登录，它会要求输入身份验证器应用中的验证码（或使用 `--code`，或 `CASAMA_2FA_CODE`）。使用 `--magic-link` 时，它会给你发一封包含一次性验证码的邮件，并让你输入该验证码，而不用密码。在脚本中，可以分两次运行用验证码登录：`casama login -e <email> --magic-link </dev/null` 发送邮件后停止（因为其输入中没有验证码），然后 `casama login -e <email> --magic-code <code>` 登录，不会再发送邮件。

大多数命令在一个工作区内运行。设置一个默认工作区，就不必每次都传 `--org`：

```sh
casama org list
casama org use acme
```

### 设置保存在哪里

| 文件 | 内容 |
| --- | --- |
| `~/.config/casama/config.json` | 保存的 `api_url` 和默认 `org` |
| `~/.config/casama/session.json` | 你的会话（访问令牌和刷新令牌），只有你可以读取 |

在 Windows 上，该文件夹为 `%APPDATA%\casama`。设置 `CASAMA_CONFIG_DIR` 可使用其他文件夹，例如每台服务器一个。CLI 会自行刷新会话；`casama logout` 会删除它。

API 地址按以下顺序确定：`--api`、`CASAMA_API_URL`、保存的 `api_url`，最后是 `https://api.casama.ai`（Casama Cloud）。`casama config` 会显示当前使用的地址。

## 全局选项

| 选项 | 含义 |
| --- | --- |
| `--api <url>` | 本次命令使用的 API 基础 URL |
| `--json` | 输出 JSON 而不是文本（参见[脚本编写](#scripting-with-json)） |
| `--version` | 输出 CLI 的版本 |
| `-h`、`--help` | 任意命令的帮助，也可以用 `casama help <command>` |

全局选项要放在命令之前：`casama --json bot list`。

许多命令接受 `--org`（`-o`）：工作区的 slug 或 ID。不提供时使用 `casama org use` 设置的默认值。机器人可以用 ID 或名称指定（不区分大小写）。

会删除、撤销、重置或花钱的命令，除非你传入 `--yes`（`-y`），否则只会说明它们将做什么。使用 `--json` 时会输出 `{"would": ..., "confirm": "--yes"}`。长文本选项（`--persona`、`--instructions`、`--notes` 等）接受 `@file`，从文件中读取文本。

## 命令

### 账号与登录

| 命令 | 作用 |
| --- | --- |
| `casama config [--api-url <url>]` | 显示 API 地址和配置文件夹；加上 `--api-url` 则保存该地址 |
| `casama signup --email <email> [--password <pw>]` | 创建账号。如果服务器发送了确认邮件，请先确认，然后登录。 |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | 登录。`-e` 是 `--email` 的简写。`--code` 是两步登录验证码；`--magic-code` 是邮件中的一次性验证码。 |
| `casama logout` | 清除已保存的会话 |
| `casama whoami` | 你的邮箱、你的工作区以及你在每个工作区中的角色 |
| `casama pair` | 显示一个二维码，用它可以在此 CLI 指向的服务器上以你的身份登录手机。它只能用一次，有效期五分钟。请勿分享：任何扫描它的人都会以你的身份登录。 |
| `casama account export [-o <file.zip>]` | 将你能看到的所有内容下载为 JSON 文件的 ZIP 包（默认 `casama-export-<date>.zip`） |
| `casama account delete [--confirm <email>]` | 在宽限期后删除你的账号以及仅由你拥有的工作区。除非传入 `--confirm`，否则会要求你输入邮箱。 |

`--email` 也可以来自 `CASAMA_EMAIL`，`--password` 可以来自 `CASAMA_PASSWORD`。

`pair` 适用于任何服务器，包括 Casama Cloud。如果服务器只在你自己的电脑或网络上响应，`pair` 会告诉你：其他地方的手机需要先开启[远程访问](#self-hosting-selfhost)（`casama selfhost remote on`）。

### 工作区：`org` 和 `invite`

| 命令 | 作用 |
| --- | --- |
| `casama org list` | 你的工作区：slug、名称和角色 |
| `casama org create <name> [--slug <slug>]` | 创建工作区；你将成为其所有者 |
| `casama org use <slug or id>` | 为其他命令设置默认工作区 |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | 邀请某人加入默认工作区或 `--org` 指定的工作区（角色默认为 `member`） |
| `casama invite accept <token>` | 使用邀请令牌加入工作区 |
| `casama org members` | 工作区中的人员及其角色 |
| `casama org invites` | 待处理的邮件邀请 |
| `casama org invite-resend <invite id>` | 重新发送待处理的邀请邮件 |
| `casama org invite-revoke <invite id> [--yes]` | 取消待处理的邀请 |
| `casama org invite-batch <file> [--role member\|admin]` | 从邮箱地址文件中批量邀请 |
| `casama org invite-links` | 可供他人加入的邀请链接 |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | 创建邀请链接 |
| `casama org invite-link-delete <link id> [--yes]` | 关闭邀请链接 |
| `casama org requests` | 通过需要批准的链接等待加入的人 |
| `casama org request <request id> approve\|deny` | 批准或拒绝加入请求 |
| `casama org rename <new name>` | 修改工作区名称 |
| `casama org settings [key=value ...]` | 显示工作区设置，或修改其中一些 |
| `casama org mcp-keys` | 其他工具通过 MCP 访问该工作区所用的密钥 |
| `casama org mcp-key-create <name>` | 创建 MCP 密钥。密钥只显示一次。 |
| `casama org mcp-key-delete <key id> [--yes]` | 撤销 MCP 密钥；使用它的工具将停止工作 |
| `casama org git-sync` | 显示工作区文件的 Git 同步 |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | 设置或更改工作区文件同步的 Git 仓库 |
| `casama org git-sync-run` | 立即与 Git 同步 |
| `casama org git-sync-off [--yes]` | 移除 Git 同步设置 |
| `casama org encryption` | 显示工作区的加密状态。更换密钥只能通过 API 进行。 |

除 `list`、`create` 和 `use` 之外，所有 `org` 命令都接受 `--org`。如果服务器没有邮件服务，`org invite` 会输出 `casama invite accept <token>` 这一行，供你自己发给对方。

### 模型密钥：`credential`

模型密钥保存在服务器的保管库中，之后不会再显示。`key` 是 `credential` 的别名。

| 命令 | 作用 |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | 添加密钥。缺少 `--key` 时会提示输入（或读取 `CASAMA_MODEL_KEY`）。`--label` 默认为 `Default`。 |
| `casama credential list` | 工作区中的密钥：ID、提供商、标签、最后 4 个字符和测试状态。ChatGPT 方案则显示其账号和状态。 |
| `casama credential test <id> [--model <model>]` | 用一次单 Token 调用检查密钥。失败时以 1 退出。 |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | 在浏览器中连接你的 ChatGPT 方案，让你的机器人改用它运行，而不是 API 密钥。只有你可以使用该方案。`--no-browser` 只输出链接。 |
| `casama credential remove <id>` | 删除密钥（ChatGPT 登录会先被撤销） |

`add`、`list` 和 `chatgpt` 接受 `--org`。`--provider` 为以下之一：`openai`、`anthropic`、`google`、`xai`、`openrouter`、`openai_compatible`、`brave_search`、`tavily`、`parallel`、`serper`、`chatgpt`、`treg`、`google_maps`、`mapbox`。对于 `openai_compatible`，请传入 `--base-url`（例如 `http://localhost:11434/v1`）；密钥是可选的。用 `credential chatgpt` 连接 `chatgpt`，而不是 `credential add`。

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### 机器人：`bot`

| 命令 | 作用 |
| --- | --- |
| `casama bot list` | 你可以使用的机器人：ID、名称、状态、主模型和可见性 |
| `casama bot create <name> --credential <id> [options]` | 创建机器人 |
| `casama bot show <bot>` | 机器人的模型、自主程度、预算、可见性和角色设定 |
| `casama bot export <bot> [--out <file>] [--memories]` | 将机器人导出为可分享的文件。其中不含密钥，只有加上 `--memories` 才包含记忆。未指定 `--out` 时直接输出。 |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | 根据 `bot export` 生成的文件创建机器人。除非你关闭，否则记忆和例行任务会一并带入。 |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | 创建一个链接，让别人可以添加该机器人的副本。默认有效期 30 天（1 到 365）。 |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | 显示或修改机器人的主动消息：每日简报时间、扫描频率（1 到 24 小时）以及每天的最高花费（最多 100） |
| `casama bot starters <bot>` | 机器人空白聊天中建议的第一条消息 |

`bot create` 的选项：

| 选项 | 含义 |
| --- | --- |
| `-k`、`--credential <id>` | 机器人模型使用的模型密钥（必填） |
| `-m`、`--model <model>` | 主模型。默认为服务器针对该密钥提供商的默认模型；如果没有（ChatGPT 方案、自定义端点），则使用该密钥列出的第一个模型。 |
| `--fallback <model>` | 同一密钥上的备用模型；可重复使用以按顺序添加多个 |
| `--cheap-model <model>` | 用于摘要、记忆和主动消息的更便宜的模型。不设置时，摘要和记忆使用提供商的小模型（不可用时退回主模型），主动消息使用主模型。 |
| `--persona <text>` | 指令，或用 `@file.md` 从文件读取 |
| `--autonomy <level>` | `ask_always`、`ask_risky`（默认）或 `autonomous` |
| `--private` | 只有你可以查看和使用该机器人 |
| `--run-budget <usd>` | 单次执行的最高花费 |
| `--daily-budget <usd>` | 机器人每天的最高花费 |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### 聊天：`chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

带上消息时，`chat` 会发送它、以流的形式输出执行过程，然后退出。不带消息时，它会开启交互式聊天；输入空行、`/exit` 或 `/quit` 即可结束。每次调用都会开始一个新对话并输出其 ID；传入 `-c <id>`（`--conversation`）可继续某个对话。

回复输出到 stdout。工具步骤（`→ tool`、`✓ result`、`✗ error`）、记忆、技能和费用摘要输出到 stderr，因此你可以只把答案通过管道传出：

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

在终端中，按一次 Ctrl+C 取消执行，按两次退出。（在 Windows 上，Ctrl+C 会直接退出 CLI 而不取消执行；请使用 `casama runs cancel`。）

### 对话：`chats`

| 命令 | 作用 |
| --- | --- |
| `casama chats list <bot>` | 机器人的对话，按从新到旧排列 |
| `casama chats show <conversation id> [--limit <n>]` | 输出一段对话：谁、何时、说了什么。`-n` 是 `--limit` 的简写：只显示最新的 `n` 条消息。 |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | 下载对话（默认 Markdown）。未指定 `--out` 时直接输出。 |
| `casama chats rename <conversation id> <title>` | 给对话起一个新标题 |
| `casama chats share <conversation id> [--stop]` | 创建公开的只读链接；`--stop` 会让链接失效 |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | 编辑已发送的消息。对话会从这里分叉，机器人会重新回答。 |
| `casama chats branch <conversation id> --from <message id>` | 切换到包含某条消息的分支（通过编辑消息产生） |
| `casama chats message-delete <conversation id> <message id> --yes` | 删除一条消息 |
| `casama chats delete <conversation id> --yes` | 删除对话 |
| `casama chats clear <bot> --yes` | 删除机器人的所有对话 |

`list` 和 `clear` 接受 `--org`。

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### 执行：`runs`

| 命令 | 作用 |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | 从 `seq`（默认 0）之后开始，以流的形式输出执行事件，直到执行结束 |
| `casama runs cancel <run id>` | 取消一次执行及其启动的助手执行 |
| `casama runs show <run id>` | 单次执行：状态、机器人、耗时和费用 |
| `casama runs usage <run id>` | 一次执行的用量及其费用 |

`runs watch` 会先补上你错过的事件，然后实时跟进，连接断开时会自动重连。

### 批准：`approvals`

| 命令 | 作用 |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | 机器人正在请求的批准（默认 `pending`） |
| `casama approvals approve <approval id> [--always]` | 允许机器人请求做的事；`--always` 还会从此允许该工具 |
| `casama approvals deny <approval id>` | 拒绝请求 |

### 例行任务：`routines`

| 命令 | 作用 |
| --- | --- |
| `casama routines list [--bot <bot>]` | 工作区中的例行任务，或某个机器人的例行任务 |
| `casama routines show <routine id>` | 单个例行任务：日程、状态和指令 |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | 为机器人创建例行任务 |
| `casama routines edit <routine id> [options]` | 修改例行任务。只有你传入的选项会改变。 |
| `casama routines run <routine id> [--watch]` | 立即运行例行任务；`-w` 会以流的形式输出执行过程，直到结束 |
| `casama routines delete <routine id> --yes` | 删除例行任务 |

`routines create` 和 `routines edit` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--name <name>` | 例行任务名称 |
| `--schedule <cron>` | Cron 日程，例如 `"0 9 * * 1-5"`（工作日 9 点） |
| `--at <time>` | 改为在此时间运行一次，例如 `2026-12-31T09:00:00Z` |
| `--instructions <text>` | 机器人要做什么，或 `@file` |
| `--timezone <zone>` | IANA 时区，例如 `Europe/Berlin` |
| `--ends-at <date>` | 在此日期之后停止 |
| `--max-runs <n>` | 运行这么多次后停止 |
| `--notify`、`--no-notify` | 完成时通知你 |
| `--enable`、`--disable` | 仅限 `edit`：开启或关闭该例行任务 |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### 任务：`tasks`

| 命令 | 作用 |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | 工作区中的任务。除非传入 `--all`，否则已完成的任务会被隐藏。`-s` 是 `--status` 的简写。 |
| `casama tasks add <title> [options]` | 添加任务 |
| `casama tasks edit <id> [options]` | 修改任务。只有你传入的选项会改变。 |
| `casama tasks done <id>` | 将任务标记为已完成 |
| `casama tasks comment <id> <text>` | 添加评论 |
| `casama tasks comments <id>` | 显示任务的评论 |
| `casama tasks delete <id> --yes` | 删除任务及其评论 |

`tasks add` 和 `tasks edit` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--title <title>` | 仅限 `edit`：新标题 |
| `--bot <bot>` | 把任务交给这个机器人（名称或 ID） |
| `--due <date>` | 截止日期，例如 `2026-12-01` |
| `--notes <text>` | 详细说明，或 `@file` |
| `--status <status>` | `todo`（`add` 的默认值）、`in_progress`、`in_review`、`blocked` 或 `done` |
| `--priority <level>` | `urgent`、`high`、`medium`、`low` 或 `none` |
| `--label <label>` | 仅限 `add`：标签；可重复使用以添加多个 |
| `--done` | 仅限 `edit`：标记为已完成 |

### 追踪：`watchers`

追踪项会检查某个页面，并在页面变化时唤醒机器人。

| 命令 | 作用 |
| --- | --- |
| `casama watchers list <bot>` | 机器人的追踪项 |
| `casama watchers add <bot> <url> [options]` | 监视页面 |
| `casama watchers edit <id> --pause\|--resume` | 暂停检查，或重新开始 |
| `casama watchers delete <id> --yes` | 停止并删除追踪项 |

`watchers add` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--name <name>` | 追踪项的名称（默认为地址） |
| `--anchor <text>` | 从这段文本开始比较（紧挨在关键部分之前的标签） |
| `--chars <n>` | 比较锚点之后的多少个字符 |
| `--condition <words>` | 用文字描述什么样的变化值得唤醒机器人 |
| `--every <minutes>` | 每隔多少分钟检查一次 |
| `--where server\|mine` | `server` 读取公开页面；`mine` 在你自己的浏览器中读取需要登录的页面 |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### 记忆：`memory`

| 命令 | 作用 |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | 机器人的记忆，已置顶的排在前面（标有 `*`）。`-s` 是 `--search` 的简写。 |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | 修改记忆的文本，或将其置顶，让它始终被记住 |
| `casama memory delete <bot> <memory id> --yes` | 让机器人忘掉一条记忆 |
| `casama memory import <bot> <file or -> [--dry-run]` | 从另一个助手对 `import-prompt` 给出的回答中保存记忆；`-` 表示读取标准输入。`--dry-run` 会显示将要保存的内容，但不保存任何东西。 |
| `casama memory import-prompt` | 输出一段提示词，粘贴到另一个助手（ChatGPT、Claude）中，让它列出它所了解的关于你的信息 |

### 用量：`usage`

| 命令 | 作用 |
| --- | --- |
| `casama usage [--period day\|month]` | 自当天或当月开始以来按机器人统计的费用和 Token（默认 `month`）。没有机器人运行的电脑时长单独列为一行。 |

### 电脑：`computer`

除 `status` 外，每个 `computer` 命令都作用于一台电脑：用 `--computer <id>`（`-c`）指定，省略时则为工作区的团队电脑。它们都接受 `--org`。

| 命令 | 作用 |
| --- | --- |
| `casama computer status` | 工作区中的电脑：ID、名称、状态、配置和最近活动 |
| `casama computer start` | 启动电脑，或将其从睡眠中唤醒 |
| `casama computer stop` | 将其文件保存到存储并让它进入睡眠 |
| `casama computer shell` | 在其中打开交互式终端；输入 `exit` 退出 |
| `casama computer files ls [path]` | 列出文件夹内容 |
| `casama computer files get <path> [-O <local file>]` | 将文件下载到 stdout，或用 `-O`（`--output`）下载到文件 |
| `casama computer files put <local file> <path>` | 上传文件 |
| `casama computer files rm <path>` | 删除文件 |
| `casama computer checkpoints` | 撤销点，按从新到旧排列 |
| `casama computer restore <checkpoint id>` | 回到某个检查点。这会替换电脑上的文件。 |
| `casama computer checkpoint [--label <name>]` | 立即创建一个撤销点（默认标签为 `Saved from the CLI`） |
| `casama computer restart` | 进入睡眠后重新启动。文件会保留。 |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | 重置为全新的系统，保留你的文件。`--erase` 还会清空主文件夹，就像一台新电脑。除非使用 `--no-checkpoint`，否则会先保存一个还原点。 |
| `casama computer update [--force] [--yes]` | 立即在更新的系统上重启。文件会保留；打开的窗口和程序会关闭。`--force` 即使有命令正在运行也会重启。 |
| `casama computer processes` | 电脑上正在运行的程序 |
| `casama computer kill <pid>` | 按 PID 停止程序（参见 `processes`） |
| `casama computer screenshot [-O <file>]` | 保存屏幕截图（默认 `screenshot.png`） |
| `casama computer vitals` | 当前的 CPU、内存和磁盘使用情况 |
| `casama computer storage` | 按类别统计的已用磁盘空间 |
| `casama computer storage-clean [--yes]` | 通过删除缓存和临时文件释放空间（绝不会动 `~/workspace`） |
| `casama computer history` | 电脑上发生过的事，按从新到旧排列 |
| `casama computer usage` | 本月的电脑时长和费用 |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

机器人的电脑是什么，参见[电脑](/guide/computers)。

### 技能：`skills`

| 命令 | 作用 |
| --- | --- |
| `casama skills catalog [query]` | 可以安装的技能；加上关键词即可搜索 |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | 安装目录中的技能，或来自 GitHub URL 的技能。`--bot` 只为一个机器人安装；`--gallery` 表示该 ID 是精选库 ID。GitHub 技能会先显示预览；`--yes` 即安装。 |
| `casama skills stats <skill id>` | 技能的使用频率和成功率 |
| `casama skills update <skill id> [--yes]` | 显示技能待处理的更新；`--yes` 即应用 |

### 插件：`plugins`

插件会把来自 Git 仓库的技能和工具添加到机器人上。参见[插件](/develop/plugins)。

| 命令 | 作用 |
| --- | --- |
| `casama plugins list --bot <bot>` | 机器人上已安装的插件 |
| `casama plugins preview <git url> [--commit <sha>]` | 插件将安装什么以及它可以访问什么 |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | 安装插件。它会先显示预览；`--yes` 即安装。只写 `--secret NAME` 会提示你输入值。`--device` 会让它在你自己的电脑上运行。 |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | 显示更新会改变什么；`--yes` 即应用 |
| `casama plugins settings <plugin id> key=value...` | 修改插件的设置 |
| `casama plugins remove <plugin id> --yes` | 从机器人上移除插件 |

### 应用：`apps`

| 命令 | 作用 |
| --- | --- |
| `casama apps list [--connected]` | 可以连接的应用（Slack、GitHub……）以及已连接的应用；`--connected` 只显示你的连接及其 ID |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | 连接应用。登录页会在你的浏览器中打开，命令最多等待 3 分钟。方式默认为该应用提供的最佳方式；没有 `--api-key` 时会提示你输入。 |
| `casama apps test <connection id \| app id \| name>` | 检查连接是否正常并列出其工具 |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | 修改工具的风险等级，让机器人先询问；可重复 `--risk` 设置多个 |
| `casama apps remove <connection> --yes` | 断开应用 |

### 机密：`secrets`

机密是机器人可以使用的 API 密钥和密码。CLI 永远不会显示它们的值。

| 命令 | 作用 |
| --- | --- |
| `casama secrets list` | 机密名称及其可使用的地方 |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | 保存机密。`--host` 是它可以被发送到的主机；可重复以添加多个。`--bot` 将其限定于某个机器人（默认：全部）；可重复以添加多个。`--kind totp` 保存两步验证种子。没有 `--value` 时会提示输入，且不会回显任何内容。 |
| `casama secrets remove <id \| name> --yes` | 删除机密 |
| `casama secrets requests [--all]` | 机器人向你索要的机密；`--all` 包括已回应和已过期的请求 |
| `casama secrets fulfill <request id> [--value <secret>]` | 把机器人索要的机密交给它。没有 `--value` 时会提示输入。 |
| `casama secrets decline <request id>` | 拒绝机器人的请求 |

### 知识库：`knowledge`

知识来源是机器人可以搜索的网站、仓库和文件。

| 命令 | 作用 |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | 工作区的知识来源，或某个机器人的知识来源 |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | 添加来源 |
| `casama knowledge sync <id>` | 立即重新读取来源 |
| `casama knowledge remove <id> --yes` | 删除来源以及从中读取的内容 |

`knowledge add` 的选项：

| 选项 | 含义 |
| --- | --- |
| `-b`、`--bot <bot>` | 只把来源提供给一个机器人（默认：整个工作区） |
| `--url <url>` | 要读取的网站 |
| `--max-pages <n>` | 从网站读取的页面数 |
| `--repo <url>` | GitHub 仓库 URL |
| `--sync-every-hours <n>` | 每隔这么久重新读取仓库 |
| `-f`、`--file <file>` | 要上传的文件；可重复以添加多个 |
| `--integration <id>` | 要读取的连接 ID，与 `--documents` 一起使用 |
| `--documents <json>` | `{tool, args, title}` 的 JSON 列表，或 `@file` |

### 频道：`channels`

频道是可以联系到机器人的地方。

| 命令 | 作用 |
| --- | --- |
| `casama channels list --bot <bot>` | 机器人的频道 |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | 添加频道。`<kind>` 为 `telegram`、`email`、`sms`、`slack`、`whatsapp`、`messenger`、`feishu`、`imessage`、`teams`、`discord`、`linear` 或 `jira`。每个选项都可以重复；只写 `--secret key` 会提示输入值。Slack 请使用 `channels slack`。 |
| `casama channels slack --bot <bot> [--no-browser]` | 将机器人连接到 Slack。它会打开 Slack 安装页面。 |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | 重命名频道、替换允许的发送者，或开启或关闭频道 |
| `casama channels events <id>` | 频道中最近收发的消息 |
| `casama channels remove <id> --yes` | 删除频道 |

### 项目：`projects`

项目有一个目标、一份计划和若干里程碑，由一个主导机器人逐步完成。

| 命令 | 作用 |
| --- | --- |
| `casama projects list` | 工作区的项目 |
| `casama projects show <project id>` | 单个项目及其计划和里程碑 |
| `casama projects create <name> --bot <bot> [options]` | 开始一个由机器人主导的项目 |
| `casama projects edit <project id> [options]` | 修改项目。只有你传入的选项会改变。 |
| `casama projects approve-plan <project id>` | 批准提议的计划，让机器人开始工作 |
| `casama projects signoff <project id> <milestone id>` | 确认已完成的里程碑 |

`projects create` 和 `projects edit` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--title <title>` | 仅限 `edit`：新名称 |
| `--status <status>` | 仅限 `edit`：`active`、`paused`、`cancelled` 或 `done` |
| `--goal <text>` | 项目的目的，或 `@file` |
| `--done <text>` | 什么情况下算完成，或 `@file` |
| `--plan <markdown>` | 仅限 `edit`：计划，或 `@file` |
| `--budget <usd>` | 以美元计的花费上限 |
| `--deadline <date>` | 截止日期，例如 `2026-12-31` |
| `--autonomous`、`--no-autonomous` | 让机器人无需询问就持续工作 |

### 资料库：`library`

资料库保存着你的机器人制作的文件和页面。

| 命令 | 作用 |
| --- | --- |
| `casama library list [options]` | 机器人制作的文件和页面 |
| `casama library show <id>` | 单个文件或页面的详细信息 |
| `casama library download <id> [--out <path>]` | 将文件或页面保存到这台电脑。`-O` 是 `--out` 的简写：一个文件或文件夹（默认：该条目的名称，位于当前文件夹）。 |
| `casama library duplicate <id>` | 创建副本 |
| `casama library rename <id> <new title>` | 起一个新标题 |
| `casama library delete <id> --yes` | 删除它。30 天内可以恢复，之后将永久删除。 |
| `casama library restore <id>` | 恢复过去 30 天内删除的内容（参见 `list --deleted`） |

`library list` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--project <id>` | 仅限此项目 |
| `--kind <kind>` | `page`、`image`、`video`、`audio`、`document` 或 `file` |
| `-s`、`--search <words>` | 搜索标题 |
| `--bot <bot>` | 仅限此机器人制作的内容 |
| `--deleted` | 显示过去 30 天内删除的内容 |
| `--limit <n>` | 数量，1 到 100 |

### 账单：`billing`

| 命令 | 作用 |
| --- | --- |
| `casama billing show` | 方案、周期、席位和额度 |
| `casama billing usage` | 本月的计费用量和最近的额度记录 |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | 开始为某个方案结账（周期默认为 `monthly`）。更换方案可能会向你收费，所以没有 `--yes` 时只会说明将会发生什么。除非使用 `--no-browser`，否则会打开结账页面。 |
| `casama billing portal [--no-browser]` | 打开管理付款方式和发票的页面。使用 `--no-browser` 时只输出链接。 |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### 以文件管理例行任务和技能：`files`

| 命令 | 作用 |
| --- | --- |
| `casama files export <folder>` | 将工作区的例行任务和技能写入一个文件夹 |
| `casama files import <folder> [--dry-run]` | 从文件夹创建和更新例行任务和技能。任何文件出错时以 1 退出。 |

两者都供工作区管理员使用。`import` 会跳过名称以 `.` 开头的文件和文件夹（因此 `.git` 不受影响），绝不会删除任何东西，并用 `+` 表示已创建、`~` 表示已更新、`!` 表示出错。格式参见[以文件形式保存的例行任务和技能](/develop/workspace-files)。

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### 网站与域名：`sites` 和 `domains`

| 命令 | 作用 |
| --- | --- |
| `casama sites list` | 工作区已发布的网站 |
| `casama sites publish <page id> [--name crumb] [--indexable]` | 将页面发布到 `<name>.<sites zone>`；页面将变为公开 |
| `casama sites unpublish <page id>` | 将其从网上撤下；页面重新变为私密 |
| `casama domains list` | 域名及其状态 |
| `casama domains show <domain>` | 主机、状态和需要添加的 DNS 记录，以及 DNS 当前显示的内容 |
| `casama domains connect <name> [--page <page id>]` | 连接你拥有的域名（仅限管理员），并输出需要添加的记录 |
| `casama domains check <domain>` | 立即检查 DNS 和证书 |
| `casama domains disconnect <domain>` | 断开连接；购买的域名仍保持注册 |

`<domain>` 是名称或 ID。购买、续费和转出域名请在应用中操作。参见[网站与域名](/guide/sites-and-domains)。

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### 自托管：`selfhost`

`selfhost` 使用 Docker Compose 安装并运行[自托管](/self-hosting/)服务器。它不需要源代码：`install` 会下载发布版本。其他命令请在你的安装文件夹中运行，或用 `--dir <path>`（或 `CASAMA_SELFHOST_DIR`）指向它。`--dir` 紧跟在 `selfhost` 之后：`casama selfhost --dir /srv/casama status`。开启远程访问时，`up`、`down`、`status` 和 `logs` 会包括 Casama Link 连接器（其服务名为 `connector`）。

| 命令 | 作用 |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | 下载最新版本，写入其设置和密钥，拉取镜像并启动服务器 |
| `casama selfhost update` | 备份、安装最新版本并检查其健康状况；如果检查失败，则回退到之前的镜像 |
| `casama selfhost license` | 查看服务器的许可证，或为其提供许可证。参见[许可证](/self-hosting/licenses) |
| `casama selfhost license personal` | 用你的 Casama 账号获取免费的个人许可证 |
| `casama selfhost cloud-models on [--workspace <name>]` | 让服务器的机器人使用 Casama Cloud 的模型运行，费用由你的某个 Casama 工作区支付。需要 CLI 以管理员身份登录该服务器 |
| `casama selfhost cloud-models status` / `off` | 服务器是否使用 Casama Cloud 的模型以及由谁付费；`off` 会让每个机器人改回之前使用的密钥 |
| `casama selfhost up` | 启动整套服务 |
| `casama selfhost down` | 停止整套服务；数据会保留 |
| `casama selfhost status` | 各服务及其健康状况 |
| `casama selfhost logs [service...] [-f]` | 最近 200 行日志（默认服务：`api` 和 `worker`）；`-f` 持续跟踪 |
| `casama selfhost backup [options]` | 将数据库、其 Vault 密钥、电脑归档、资料库的文件和 `.env` 备份到一个带时间戳的文件夹 |
| `casama selfhost restore <backup folder> [--identity <key file>]` | 恢复备份。这会替换当前数据。 |
| `casama selfhost remote on [options]` | 通过 Casama Link，为你自己电脑上的服务器提供一个手机可以访问的地址：无需域名，无需开放端口。在浏览器中批准一个验证码后，整套服务会带着新地址重启。 |
| `casama selfhost remote off [-v]` | 恢复为仅限本机访问。关联和地址会保留，以便下次使用。 |
| `casama selfhost remote status` | 地址、从外部访问是否有响应，如果没有，则显示在哪里中断 |
| `casama selfhost remote link [options]` | 将拥有自己域名的服务器关联到 Casama Cloud，让它的通知能送达从 App Store 和 Google Play 安装的应用。不会生成地址。 |

`remote on` 和 `remote link` 的选项：

| 选项 | 含义 |
| --- | --- |
| `--name <name>` | 这台服务器在 Casama Cloud 中的名称（默认：这台机器的名称） |
| `--relink` | 即使这台服务器已有密钥，也重新关联 |
| `--no-browser` | 只输出链接；不尝试打开浏览器 |
| `-v`、`--verbose` | 服务器重启时显示安装程序的输出 |
| `--cloud <url>` | Casama Cloud 的地址，适用于你自己运行的云（或 `CASAMA_CLOUD_URL`） |
| `--invites`、`--no-invites` | 仅限 `remote on`。在远程访问开启期间，允许你邀请的人创建账号，或关闭注册。不指定时：新地址默认关闭注册，已开启的地址保持不变。 |

`remote on` 需要整套服务正在运行，并且你自己的账号已在服务器上：远程访问会关闭注册，而在此之前，第一个注册的账号将拥有这台服务器。请先在应用中或用 `casama signup` 创建账号。更多内容参见[在手机上使用你的服务器](/self-hosting/remote-access)。

`install` 选项：`--domain`（带自动 HTTPS 的公开域名）或 `--local`（仅限本机，纯 HTTP）。参见[在服务器上安装](/self-hosting/server)。

`backup` 选项：

| 选项 | 含义 |
| --- | --- |
| `--out <folder>` | 备份存放位置（默认 `casama-backups`） |
| `--encrypt` | 用 [age](https://age-encryption.org) 加密每个文件 |
| `--recipient <key>` | 用于加密的 age 公钥（`age1...`）或 SSH 公钥；可重复以添加多个。也会从 `CASAMA_BACKUP_RECIPIENTS`（以逗号分隔）读取。 |
| `--keep <n>` | 在 `--out` 中只保留最新的 `n` 个备份 |
| `--keep-days <n>` | 删除超过 `n` 天的备份。同时使用 `--keep` 时，只有两个条件都不满足的备份才会被删除。 |

加密需要安装 `age` 程序。恢复加密的备份需要 `--identity`（你的 age 身份文件）。没有 Vault 密钥的备份也能恢复，但除非新机器已有原来的密钥，否则保存的机密（模型密钥、应用登录）需要重新输入。备份计划和升级参见[运维](/self-hosting/operations)。

### 开始项目：`init`

`init` 会为在 Casama 上开发生成项目骨架，并附带一个 `AGENTS.md`，告诉你的编程 Agent 该格式的规则和限制、如何检查成果以及文档在哪里。它可离线运行，无需登录。

| 命令 | 生成内容 |
| --- | --- |
| `casama init plugin [folder]` | 一个 [Agent Plugins 1.0](/develop/plugins) 插件：`plugin.json`、带有 `server/` 中无依赖 Node MCP 服务器的 `mcp.json`、`skills/<name>/` 中的一个技能、`README.md`，以及一个运行插件检查的 GitHub 工作流 |
| `casama init pack [folder]` | 一个[组合包](/develop/packs)：上面的插件，外加 `com.casama/`，其中包含一个机器人、一个每周例行任务和一个问题 |
| `casama init skill [folder]` | 一个[技能](/guide/skills)：一个文件夹，内含以其命名的 `SKILL.md` |
| `casama init bot [folder]` | 一个[机器人模板](/develop/bot-templates) `<name>.casama-bot.json`，附带示例技能和例行任务 |
| `casama init routine [folder]` | 一个[例行任务文件](/develop/workspace-files#routine-files) `<name>.md`，用于 `casama files import` |

文件夹默认为当前文件夹，名称默认为文件夹名，转为小写并用短横线连接（`My Plugin` 会变成 `my-plugin`）。`--name <name>`（`-n`）可以改为指定名称：对于插件或技能，它必须已经是有效的名称；对于机器人或例行任务，它是显示名称，文件也会以它命名。除非你传入 `--force`，否则 `init` 绝不会覆盖文件；遇到已有文件时它不会写入任何内容，并以 1 退出。它会输出写入的文件以及下一步该做什么。

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

每个 `AGENTS.md` 都会指向 [llms.txt](https://docs.casama.ai/llms.txt)、相关页面的 `.md` 版本、Casama 面向 Claude Code 的 Agent 工具包（`/plugin marketplace add casama-ai/casama`，然后 `/plugin install casama-dev@casama`），以及位于 `https://api.casama.ai/mcp/docs` 的文档 MCP 服务器。

### 从精选库开始：`init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` 会把精选库中的初始机器人写成一个[机器人模板](/develop/bot-templates)（`<id>.casama-bot.json` 和一个 `AGENTS.md`），每个设置问题都填入默认答案。`casama init --from-gallery plugin/<id> [folder]` 会从 GitHub 复制精选库中经过审核的插件文件夹，版本正是精选库审核时的那个提交。文件夹默认为该条目的 ID。与其他 `init` 命令一样，除非传入 `--force`，否则它绝不会覆盖文件。用 `casama gallery search` 查找 ID。

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### 组合包：`packs`

[组合包](/develop/packs)只需一次安装，即可为工作区带来机器人、技能、例行任务、应用和风格。

| 命令 | 作用 |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | 显示组合包带来的内容：机器人、技能、例行任务、应用、风格、工具、问题、机密以及它可以访问的范围 |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | 安装组合包。链接会安装其预览中显示的那个提交；本机上的文件夹会以文件形式发送。如果该工作区中由管理员批准组合包，则返回 202 |
| `casama packs list` | 已安装的组合包 |
| `casama packs update <pack id> [--yes] [--take kind:id]` | 以差异形式显示新版本；`--yes` 即应用。你编辑过的内容会保留你的版本，除非用 `--take` 指定 |
| `casama packs remove <pack id> [--delete-bots]` | 移除组合包；除非你另有说明，否则其机器人和你编辑过的内容都会保留 |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | 把机器人打包成组合包文件夹，或一个 30 天有效的分享链接。看起来像密钥的行会被列出；除非使用 `--ignore-findings`，否则 `--share` 会拒绝执行 |

与其他工作区命令一样，它们都接受 `--org`。

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### 精选库：`gallery`

| 命令 | 作用 |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | 在[精选库](https://gallery.casama.ai)中搜索技能、应用、例行任务、机器人、插件、组合和风格。`--type`（`-t`）可以指定多次：`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`。会输出每个匹配项的类型和 ID、描述和页面。 |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | 为无法联网的服务器下载一份精选库副本：所有目录文件、`manifest.json`、`manifest.sig` 以及每个条目的文件。 |

在写入任何内容之前，`mirror` 会根据 `manifest.json` 中的 SHA-256 检查每个目录文件，并根据目录记录中的哈希检查每个条目的文件。提供公钥（`--public-key` 或 `CASAMA_GALLERY_PUBLIC_KEY`）时，它还会检查 `manifest.sig`（目录的 Ed25519 签名），签名缺失或错误时会拒绝。没有公钥时，它会说明该副本未经签名校验。`--json-only` 会跳过条目文件。通过 HTTP 提供该文件夹，并将服务器的 `GALLERY_URL` 设为其地址（参见[配置](/self-hosting/configuration)）。

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

这两个命令都无需登录。`--gallery <url>`（或 `CASAMA_GALLERY_URL`）可以让它们以及 `init --from-gallery` 指向另一个结构相同的目录。

## 用 JSON 编写脚本

使用 `--json` 时，命令会把结果以 JSON 输出到 stdout，通常就是 API 自身的响应体：

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` 和 `runs watch` 每行输出一个执行事件信封（JSON Lines），格式与 [HTTP API 的事件](/develop/api#the-event-envelope)相同：

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- 错误以 `{"error": "<code>", "message": "..."}` 的形式输出到 stderr。如果有 API 的问题代码（`forbidden`、`run_finished`……），代码就是它，否则是 CLI 自己的代码之一：`not_logged_in`、`org_required`、`org_not_found`、`bot_not_found`、`no_computer`、`auth_failed`、`two_step_failed`、`network_error`，以及 `http_<status>`（例如 `http_502`：服务器返回了一个不是问题详情格式的错误，通常是代理或地址错误）。较新的命令还增加了 `file_not_found`（`@file` 或文件参数不存在）、`not_found`、`routine_not_found`、`app_not_found`、`connection_not_found`、`secret_not_found`、`no_emails`（`org invite-batch` 没有找到地址）、`bad_bot_file`（`bot import`）、`connect_failed`、`connect_timeout` 和 `connect_expired`（`apps connect`）。`selfhost` 增加了 `not_a_checkout`、`backup_failed`、`identity_required`、`not_a_backup`、`restore_failed`、`not_running` 和 `no_account`，`selfhost remote` 会转发 Casama Cloud 的代码（`plan_limit`、`suspended`、`link_expired`、`unreachable`……）。`init` 增加了 `file_exists`。`gallery` 和 `init --from-gallery` 增加了 `gallery_unavailable`、`gallery_item_not_found`、`gallery_item_retired`、`manifest_invalid`、`hash_mismatch`、`signature_missing`、`signature_invalid`、`plugin_source` 和 `plugin_too_big`。
- 提示输入（密码、两步验证码）时会先读取环境变量，因此脚本永远不会卡在等待输入上：`CASAMA_EMAIL`、`CASAMA_PASSWORD`、`CASAMA_2FA_CODE`、`CASAMA_MODEL_KEY`。

### 环境变量

| 变量 | 用途 |
| --- | --- |
| `CASAMA_API_URL` | 未提供 `--api` 时使用的 API 地址 |
| `CASAMA_CONFIG_DIR` | 代替 `~/.config/casama` 的配置文件夹 |
| `CASAMA_EMAIL` | `login` 和 `signup` 的 `--email` |
| `CASAMA_PASSWORD` | `login` 和 `signup` 的密码 |
| `CASAMA_2FA_CODE` | `login` 的两步登录验证码 |
| `CASAMA_MODEL_KEY` | `credential add` 的密钥 |
| `CASAMA_APP_KEY` | 未提供 `--api-key` 时，`apps connect --method api_key` 使用的 API 密钥 |
| `CASAMA_SECRET_VALUE` | 未提供 `--value` 时，`secrets add` 和 `secrets fulfill` 使用的值 |
| `CASAMA_SELFHOST_DIR` | `selfhost` 使用的检出目录 |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt` 的 age 接收方 |
| `CASAMA_CLOUD_URL` | 未提供 `--cloud` 时，`selfhost remote` 使用的 Casama Cloud 地址 |
| `CASAMA_GALLERY_URL` | 未提供 `--gallery` 时，`gallery` 和 `init --from-gallery` 使用的精选库地址 |
| `CASAMA_GALLERY_PUBLIC_KEY` | 未提供 `--public-key` 时，`gallery mirror` 用来检查 `manifest.sig` 的公钥 |

## 退出代码

| 代码 | 含义 |
| --- | --- |
| 0 | 成功 |
| 1 | 出错（输出到 stderr）、执行失败（`chat`、`runs watch`）、密钥检查失败（`credential test`），或文件有错误（`files import`） |
| 64 | 用法错误：缺少参数或选项未知 |
| 130 | 你在执行期间按了两次 Ctrl+C |

大多数 `selfhost` 命令会以其所运行程序（`docker`）的代码退出。

## 相关内容

- [HTTP API](/develop/api)：CLI 调用的接口
- [Dart SDK](/develop/sdk)：CLI 所基于的库
- [以文件形式保存的例行任务和技能](/develop/workspace-files)
- [自托管](/self-hosting/)
- [电脑](/guide/computers)
