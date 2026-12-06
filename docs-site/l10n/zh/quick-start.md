# 快速入门

登录，然后给你的第一个机器人派一个任务。大约 15 分钟。

Casama 可以运行在 Casama Cloud 上，也可以运行在你自己的电脑或服务器上。大多数人从 Casama Cloud 开始。

在 App 中或在 [app.casama.ai](https://app.casama.ai) 上获取 [Casama Cloud](https://casama.ai/download)，然后直接跳到[第 5 步](#_5-meet-your-first-bot)。你也可以什么都不安装就开始：在 Telegram 上给 [@casama_ai_bot](https://t.me/casama_ai_bot) 发消息、发邮件到 **get@casama.app**，或在 [Messenger](https://m.me/1539129842611601) 上给 Casama 发消息。参见[聊天应用](/guide/chat-apps)。

<ReelEmbed id="k4" />

## 1. 或者运行你自己的服务器

个人使用（限一人）免费；商业使用需要[许可证](/self-hosting/licenses)。任选一种：

- **在你的电脑上：** 在从 casama.ai 下载的 Mac App 中，或在 Windows 或 Linux App 中，在登录界面选择 **在此 Mac 上运行**（**在此电脑上运行**）。参见[在你的电脑上安装](/self-hosting/desktop)。设置过程涵盖第 2 到第 4 步。
- **在服务器上：** 运行 `casama selfhost install --domain casama.example.com`（或 `--local`）。参见[在服务器上安装](/self-hosting/server)。

## 2. 安装客户端

- **App**：iOS、iPadOS、Android、macOS、Windows、Linux 和网页。在 Mac 上，如果你想让机器人使用你的 Mac 或在上面运行服务器，请从 [casama.ai/download](https://casama.ai/download) 获取 App，而不是从 Mac App Store；参见[该选择哪个 Mac App](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store)。
- **CLI**：`brew install stackwares/tap/casama`，或从[发布页面](https://github.com/casama-ai/casama-releases/releases)下载二进制文件。参见 [CLI](/develop/cli)。

## 3. 登录你的服务器

**在 App 中：**

1. 点 **开始吧**。
2. 点 **更多选项**，然后点显示当前服务器的按钮（**服务器：** 后面跟着一个地址）。输入你服务器的地址（例如 `https://casama.example.com`，或 `--local` 输出的地址），然后点 **连接**。
3. 依次点 **使用电子邮件继续** → **改用密码** → **新用户？创建账号**，然后输入电子邮件和密码。

服务器上的第一个账号会成为它的所有者。

::: info 电子邮件链接、Google 和 Apple
用邮件链接登录需要服务器能发送电子邮件，Google 和 Apple 登录则需要在服务器上进行设置。新服务器两者都没有，所以请先用密码登录。参见[配置](/self-hosting/configuration)。
:::

**使用 CLI：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. 添加模型

机器人需要一个模型。在 Casama Cloud 上，它们已经有了。在你自己的服务器上，打开 **设置** → **模型密钥**，然后选择以下其中一种：

- **使用 ChatGPT 继续**：使用你已经付费的 ChatGPT 方案。这需要桌面应用，或在 CLI 中运行 `casama credential chatgpt`。
- **添加密钥**：用于 OpenRouter、OpenAI、Anthropic、Google 或 xAI。
- **添加密钥** → **兼容 OpenAI 的服务器**：用于由 Ollama、LM Studio 或 vLLM 提供的本地模型。请使用服务器能访问到的地址：在自托管服务器上，应使用模型所在机器的网络地址而不是 `localhost`，并通过 `OUTBOUND_ALLOW_CIDRS` 放行（参见[配置](/self-hosting/configuration)）。调用本地模型不花钱。

使用 CLI：

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. 认识你的第一个机器人

你第一次登录时，App 会问 **机器人应该怎么称呼你？**，然后创建一个以你的名字命名的工作区和一个名为 Casama 的个人机器人，并打开它的聊天。这就是机器人的 **综合** 对话，快速提问、简报和它的建议都会出现在这里。聊天一开始是空的，有 **连接你的应用** 卡片和几个可以点按的开场建议。更想自己设置？在创建工作区时选择 **手动设置**。

你的第一个机器人默认开启主动消息：每天早上它会发送一份简报，白天它会寻找可以帮忙的事，并以建议的形式提出，由你接受或忽略。参见[例行任务与触发器](/guide/routines#check-ins)。

使用 CLI：

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. 给它真正的工作

试一个需要用到它电脑的任务：

> 在 GitHub 上找出星标最多的五个 Rust Web 框架，比较它们的最新版本，并把表格保存到 `frameworks.md`。

打开机器人的电脑，观看它工作。当它想做有风险的事时，聊天中会出现一个批准请求，同时也会收到通知。它制作的内容，比如上面的表格、报告、图片和网站，都会保存在[资料库](/guide/library)中。

::: tip 运行正常吗？
Casama 是开源的。如果它对你有帮助，在 [GitHub 上点一颗星](https://github.com/casama-ai/casama)能帮助更多人发现它。
:::

## 下一步

- 连接你的工具：[应用与连接](/guide/connections)
- 让它按时间安排工作：[例行任务与触发器](/guide/routines)
- 决定它可以自己做什么：[自主程度与批准](/guide/autonomy)
- 邀请你的团队：[工作区与团队](/guide/workspaces)
- 通过 Slack、Teams、Telegram 等联系它：[聊天应用](/guide/chat-apps)
- 在你的编程工具中使用它：[连接 AI 应用](/guide/mcp)
