# 编程 Agent

机器人可以把编程任务交给专门的编程 Agent（Claude Code、Codex、Cursor、Pi、T3 Code、Kimi Code，或[你自己添加的 Agent](#add-your-own-agent)），然后汇报摘要、修改过的文件，如果是云端 Agent，还会附上拉取请求链接。当任务是真正的软件开发工作（比如修复涉及整个仓库的缺陷），而且你希望交给编程 Agent 而不是机器人的通用工具来做时，就可以使用它。

## Agent 在哪里运行

你可以通过告诉机器人来选择位置（“用我电脑上的 Claude Code 来……”）。共有三个位置。这与**运行位置**无关，只有一个例外：选择**仅使用机器人的电脑**时，不会使用你电脑上的编程 Agent（请参阅[机器人在哪里工作](/guide/companion#where-a-bot-works)）：

| 位置 | 使用什么 | 密钥和登录 | Agent |
| --- | --- | --- | --- |
| 你的电脑 | 通过[桌面应用](/guide/companion)使用你自己的电脑 | 使用你自己的登录；不传递任何密钥 | Claude Code、Codex、Cursor、Pi、T3 Code、Kimi Code、你自己的 Agent |
| 机器人的电脑 | 机器人的沙盒[电脑](/guide/computers) | 来自指定密钥的 API 密钥 | Claude Code、Codex、Cursor |
| 云端 | Cursor 的云端 Agent，在 GitHub 仓库上工作 | `CURSOR_API_KEY` 密钥 | Cursor |

## 在你的电脑上使用编程 Agent

Agent 会用你自己的登录在你的共享文件夹中工作，屏幕上的浮层会显示它正在工作。

1. 在你的电脑上安装 Agent 的命令行工具并登录：`claude`、`codex`、`cursor-agent`、`pi`、T3 Code 的 `t3` 或 `kimi`。
2. 在桌面应用中打开**设置 → 高级 → 让机器人使用这台电脑**，在**允许的机器人**下允许该机器人，并在**共享文件夹**下共享项目文件夹。
3. 在**编程 Agent** 下，确认你的 Agent 已列出。如果看到“编程 Agent 以命令方式运行，所以需要开启‘运行命令’。”，请轻点**开启**。
4. 如果 Agent 旁边有**允许**，请轻点一次。请参阅[新 Agent 需要允许一次](#new-agents-need-one-allow)。
5. 向机器人提出请求，例如：“用我电脑上的 Claude Code 修复 `~/code/app` 中失败的测试。”

应用会在你的 `PATH` 以及常用的安装文件夹中查找 Agent，例如 `/opt/homebrew/bin`、`/usr/local/bin`、`~/.local/bin` 和 `~/.npm-global/bin`。

### T3 Code

T3 Code 会把任务作为 T3 Code 应用中的一个新线程来运行，所以你可以在那里观看并介入。机器人工作期间，请保持 T3 Code 打开。该任务使用 T3 Code 中项目的默认模型和权限。请在请求中写明文件夹：如果它还不属于某个 T3 Code 项目，会被添加为一个项目。如果 T3 Code 停下来提问，机器人会告诉你，你在该线程中回答即可。

### Kimi Code

Kimi Code 以 `kimi -p <task> --output-format stream-json` 运行，使用你自己的 Kimi 登录，且只在你的电脑上运行。它和 Cursor、Pi 一样，编辑文件和运行命令时不会询问，所以限制它的是你的共享文件夹和**运行命令**权限。它需要在每台电脑上被允许一次。

### 新 Agent 需要允许一次

Casama 的编程 Agent 列表来自其经过签名的精选库（[格式](/develop/gallery-format#coding-agents)），所以无需更新应用就能出现新的 Agent。只要开启**运行命令**，Claude Code、Codex、Cursor、Pi 和 T3 Code 就能运行。其他任何 Agent（比如 Kimi Code）在机器人可以在某台电脑上使用它之前，还需要在该电脑上**允许**一次：打开**编程 Agent**，轻点它旁边的**允许**。在此之前，请求使用它的机器人会被告知请你轻点“允许”。

## 添加你自己的 Agent

如果你使用的编程 Agent 不在 Casama 的列表中，可以在**编程 Agent → 添加你自己的 Agent** 下添加：

| 字段 | 填写内容 |
| --- | --- |
| 名称 | 你和机器人对它的称呼，例如“Aider”。 |
| 命令名称 | 程序名，例如 `aider`。只写名称，不要写路径。 |
| 命令 | 完整的命令，在任务内容的位置写 `{task}`，例如 `aider --message {task} --yes`。Casama 会为任务加上引号。其中的每条命令都以该命令名称开头。你也可以使用 `{folder}`；当 Agent 把回答写入文件时，还可以使用 `{result_file}`。 |
| 读取回答 | 输出的末尾；带 `result` 字段的一行 JSON；一连串 JSON 行；你指定的某个 JSON 字段；或写入文件。 |
| 时间限制 | 1 到 120 分钟。默认为 30 分钟。 |

保存前请轻点**测试**。它会让 Agent 在这台电脑上只回复单词 pong，并显示它输出的内容，方便你检查命令和读取回答的设置是否有效。

你自己的 Agent 会带有**你的**标签。它们：

- 只在你添加它们的那台电脑上运行，而且只为你运行；
- 工作区中的其他任何人（包括管理员）都无法查看或更改；
- 不需要“允许”（是你添加的），但仍需开启**运行命令**。

## 在机器人的电脑上使用编程 Agent

第一次使用时，机器人会在它的电脑上安装 Agent 的命令行工具。它只把 API 密钥传给这一条命令，而且和所有密钥一样，该密钥会从输出中隐去。

1. 打开**设置 → 高级 → 密钥**，添加一个机器人可以使用、以 Agent 命名的密钥：

   | Agent | 密钥名称 |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. 向机器人提出请求，例如：“克隆 `https://github.com/example/app`，让 Codex 为注册表单添加输入验证。”

如果缺少密钥，机器人会被告知需要添加哪一个。

## 使用 Cursor 云端 Agent

Cursor 的云端 Agent 在 Cursor 的云端处理 GitHub 仓库，完成后可以发起拉取请求。

1. 在**设置 → 高级 → 密钥**中添加一个名为 `CURSOR_API_KEY` 的密钥。
2. 向机器人提出请求并附上仓库 URL，例如：“让 Cursor 云端 Agent 修复 `https://github.com/example/app` 中的第 42 号议题，并发起拉取请求。”

## 你会得到什么

Agent 工作时，它的输出会实时流入执行时间线。完成后，机器人会得到：

- Agent 的摘要（如果它报告了最终结果则为最终结果，否则为其输出的末尾），
- 自它开始以来更改过的文件（来自 `git diff --stat`），包括它已提交的内容，
- 它创建但未提交的新文件，
- 它工作的分支（如果指定了分支），
- 对于云端 Agent，还有拉取请求链接。

取消执行会停止 Agent，包括云端 Agent。在电脑上，Agent 的进程会被终止，所以你停止执行后它不会继续工作。

## 机器人可以设置的选项

| 选项 | 含义 |
| --- | --- |
| 文件夹 | 项目文件夹。在你的电脑上，它必须位于共享文件夹内。 |
| 分支 | 要工作的分支。已有的分支会按原样检出；不存在的分支会被创建。对于你电脑上的 Codex，它的更改会被代为提交到这个分支上。 |
| 仓库 | 仅限云端：GitHub 仓库 URL。云端 Agent 必须填写。 |
| 发起拉取请求 | 仅限云端：完成后发起拉取请求。 |
| 超时 | 1 到 120 分钟。在电脑上默认为 30 分钟，在云端默认为 60 分钟。 |

## 批准与安全

交出编程任务属于中等风险操作，可能发起拉取请求时则属于高风险操作，所以它遵循你机器人的[自主程度](/guide/autonomy)和批准设置。

每个 Agent 能自主做多少，取决于它在哪里运行：

- 在你的电脑上，Claude Code 以 `--permission-mode acceptEdits` 运行并开启自带的沙盒，因此它可以在不询问的情况下编辑文件和运行命令（测试、git），而沙盒会把它的写入限制在项目文件夹内。Codex 以 `--sandbox workspace-write` 运行，效果相同，只是它会让 `.git` 保持只读，所以 Codex 无法提交。如果指定了分支，Codex 完成后，Casama 会把 Codex 的更改提交到该分支上，且只提交 Codex 更改过的文件；在它开始之前你已经更改过的文件会保持原样。Cursor 以 `--force` 运行，Pi 则按原样运行：两者都不会把命令限制在项目内，所以它们可以以你的用户权限运行任何命令。你的共享文件夹和桌面应用的**运行命令**权限仍然适用，而且在你电脑上的高风险操作始终会询问。
- 在机器人的电脑上，Claude Code 以 `--dangerously-skip-permissions` 运行，Codex 以 `--dangerously-bypass-approvals-and-sandbox` 运行，因为那台电脑本身就是沙盒。

## 限制

- 编程 Agent 相关的设置和 git 辅助命令（例如安装其 CLI 或检查 `git diff`）会在 2 分钟后超时。编程 Agent 的执行本身使用上文的 1–120 分钟超时（在电脑上默认 30 分钟，在云端默认 60 分钟）。
- Pi、T3 Code、Kimi Code 和你自己的 Agent 只在你的电脑上运行，使用你自己的登录。目前还不能在机器人的电脑上设置它们。
- Gemini CLI、OpenCode 和 Cline 暂未列出：它们还没有通过真实运行测试。
- 云端 Agent 目前只有 Cursor。其他 Agent 发布用于启动任务的 API 后即可添加。
- 机器人电脑上的 Codex 需要 `OPENAI_API_KEY`；那里暂不支持用 ChatGPT 方案登录。
- 只有云端 Agent 会发起拉取请求。在电脑上，Agent 在分支上工作，由你或机器人推送该分支。
- 对 Cursor 云端 Agent 的支持是根据 Cursor 的公开文档构建的，并在模拟服务上测试过，尚未在 Cursor 本身上测试。

## 相关内容

- [你自己的电脑](/guide/companion)
- [电脑](/guide/computers)
- [自主程度与批准](/guide/autonomy)
- [项目与工单看板](/guide/projects)
- [限制](/guide/limits)
