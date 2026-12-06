---
description: "Casama 是什么：开源的 AI 队友（机器人），拥有自己的沙盒化 Linux 电脑、记忆和时间安排，在做任何高风险的事之前都会先询问。"
---

# Casama 是什么

Casama 为你提供 AI 队友，也就是机器人，你关掉聊天后它们仍会继续工作。每个机器人都有自己的指令、记忆、技能和一台沙盒化的 Linux 电脑。它可以研究、写作、编程、浏览网页并按时间安排执行任务，在做任何高风险的事之前都会先问你。你可以在 Casama Cloud 上使用它，也可以用自己的模型密钥在你自己的电脑或服务器上运行，并通过各平台的 App、终端、聊天应用或 AI 编程工具找到你的机器人。

本页介绍主要概念。想要试用，请前往[快速入门](/quick-start)，或浏览[完整的可搜索功能目录](https://casama.ai/features)。

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## 主要概念

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### 工作区

**工作区** 包含你的机器人、聊天、连接和模型密钥。你可以属于多个工作区，比如一个个人工作区和一个团队工作区。工作区中的每个人都有一个角色（所有者、管理员或成员），决定他们可以更改什么。参见[工作区与团队](/guide/workspaces)。

### 机器人

**机器人** 是一位拥有以下内容的队友：

- **指令**：它是谁、如何工作，由你编写、从某个角色设定开始，或由机器人在简短的设置访谈中自己提议。
- **模型**：任何你有密钥的模型（包括本地模型或 ChatGPT 方案），某个模型不可用时还有备用模型。在 Casama Cloud 上，由 Casama 选择模型。
- **记忆**：它在工作中保存、并在之后的聊天中回忆起来的事实和偏好。
- **技能**：用于常做任务的可复用指令，在相关时加载。
- **电脑**：它自己的沙盒化机器，用于处理文件、代码和网页。
- **限制**：自主程度、预算以及它可以使用的工具。

参见[机器人与模型](/guide/bots)。

### 聊天与执行

你在 **聊天** 中与机器人交谈。每个机器人都有一个与你的主对话，叫做 **综合**，快速提问、晨间简报、例行任务结果和它的建议都会出现在这里。较大的工作会有自己的 **话题**，完成时会在综合中发回一行结果。参见[与机器人聊天](/guide/chat)。

机器人每次处理一件事，无论来自消息、时间安排还是 webhook，都会启动一次 **执行**。执行是一系列步骤：模型思考、调用工具、读取结果并回复。每一步都会记录在执行的时间线中，因此你可以看到机器人做了什么、花了多少钱以及为什么这样做。执行在重启后也能继续：如果服务器在执行中途停止，执行会从最后完成的步骤继续。

### 工具与风险

机器人通过 **工具** 行动：shell 命令、文件、浏览器、记忆、应用连接、MCP 服务器等等。每个工具都有一个风险等级（低、中或高）。机器人的 **自主程度** 设置决定哪些操作它可以自己完成、哪些需要等待你的 **批准**。批准请求会在 App 中通过推送通知送达你，在 Telegram 和 Slack 中则以聊天中的按钮形式出现。参见[自主程度与批准](/guide/autonomy)。

### 电脑

每个机器人都在一台 **电脑** 上工作：一台带有 shell、文件和浏览器的隔离的 Linux 电脑，还可选配完整桌面。电脑闲置时会休眠，唤醒后一切如初。你可以实时观看、接管，并恢复到破坏性命令执行前创建的检查点。机器人也可以在你观看时，直接在手机、Mac 或 Linux 电脑上的 Casama App 内浏览网页，或通过桌面应用在你自己的电脑上工作。参见[电脑](/guide/computers)、[App 内浏览器](/guide/in-app-browser)和[你自己的电脑](/guide/companion)。

### 例行任务与主动消息

**例行任务** 可以在没有你参与的情况下启动执行：按时间安排、收到 webhook 时、会议前后、收到消息时，或手机显示你到达某地时。例行任务可以在某个日期或运行若干次后停止。

**主动消息** 让机器人主动联系你。它会发送晨间简报，在白天浏览你已连接的邮件和日历，并以建议的形式提出它可以做的事，附有 **去做吧** 和 **以后再说** 按钮。你的第一个机器人默认开启主动消息，不紧急的通知会等勿扰时段（默认 22:00 到 07:00）结束后再发送。参见[例行任务与触发器](/guide/routines)和[通知与提醒](/guide/attention)。

### 资料库与项目

机器人交给你的一切，比如网站和游戏、报告、文档、图片、视频和声音，都会保存在 **资料库** 中，支持版本、搜索和分享链接。**项目** 把一项工作集中在一起：它的聊天、计划、待办事项和为它制作的内容。资料库中的网站可以发布到网上，使用自己的网址，可以在 Casama 的网站域名下，也可以在你自己的域名上。参见[资料库](/guide/library)、[项目与工单](/guide/projects)和[网站与域名](/guide/sites-and-domains)。

### 不在 App 中时

你不需要把 Casama 窗口放在眼前，也能知道机器人在做什么。回复准备好时，推送会通知你。正在工作的机器人会显示在 Mac 的刘海区域和菜单栏中，以及手机锁屏上的实时活动或 Android 实时通知中，你可以在那里停止它或答复请求。Casama for Chrome 会把你的机器人带到你正在浏览的页面上。参见[通知与提醒](/guide/attention)、[刘海区域和菜单栏中的机器人](/guide/notch)、[锁屏上的机器人](/guide/lock-screen)和 [Casama for Chrome](/guide/chrome)。

### 连接

**连接** 让机器人使用你的其他工具：GitHub、Notion、Slack 和 Google 等内置应用、会议笔记应用、任何 MCP 服务器、插件、聊天应用、密码管理器以及你的设备。密钥保存在保险库中，永远不会展示给模型。参见[应用与连接](/guide/connections)。

## 运行 Casama 的方式

| 选项 | 说明 |
| --- | --- |
| **自托管** | 整套系统运行在你自己的电脑或服务器上。个人使用（限一人）免费；商业使用需购买付费许可证。引擎是闭源的，以签名的容器镜像形式安装。参见[自托管](/self-hosting/)。 |
| **Casama Cloud** | 位于 [casama.ai](https://casama.ai) 的托管服务。提供免费方案，以及 Plus（每月 $15）、Pro（$49）和 Max（$99），费用从额度中支付。可选。参见[用量、预算与方案](/guide/usage)。 |
| **Casama Link** | 把自托管服务器关联到 Casama Cloud 账号。免费部分：一个类似 `https://k7qm2xfd9abc.casama.link` 的地址，无需域名或开放端口，手机就能访问；扫码登录；以及商店版 App 中的通知。付费部分：为你的服务器使用 Casama Cloud 的电脑和模型额度。参见[在手机上使用你的服务器](/self-hosting/remote-access)和 [Casama Link](/guide/casama-link)。 |

## 在哪里使用

- 适用于 iOS、iPadOS、Android、macOS、Windows、Linux 和网页的 **App**。
- 用于终端和脚本的 **`casama` CLI**。参见 [CLI](/develop/cli)。
- **聊天应用**：Slack、Microsoft Teams、Discord、Telegram、WhatsApp、Messenger、Feishu、iMessage、电子邮件和短信。把 Linear 或 Jira 的 issue 分配给机器人，它就会去处理。参见[聊天应用](/guide/chat-apps)。
- **语音**：App 中的实时通话，以及电话。参见[语音与通话](/guide/voice)。
- 通过 MCP 使用的 **AI 应用和编程工具**。参见[连接 AI 应用](/guide/mcp)。
- 供你自己的软件使用的 **HTTP API** 和 **Dart SDK**。参见 [HTTP API](/develop/api)。

## 各部分如何协同

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** 处理请求、验证你的身份，并把工作排入队列。
- **worker** 运行机器人：它调用模型、运行工具并记录每一步。执行是持久的，因此崩溃后会从最后完成的步骤继续。
- **Postgres** 存储所有数据，每张表都启用了行级安全，因此一个工作区永远无法读取另一个工作区的数据。实时更新通过 Realtime 送达各个 App。
- **沙盒监管程序** 负责启动和停止电脑。它是唯一能访问 Docker（或其他电脑提供方）的部分。电脑只能通过一个出口代理访问互联网，该代理会屏蔽私有地址和云元数据地址。

完整架构请参见 [Casama 是如何构建的](/develop/architecture)。

## 开源

Casama 是开源的。Casama 的 App、`computerd`、SDK、CLI 和 MCP 服务器都是开源的（AGPL-3.0 和 Apache-2.0），所有决定机器人能做什么的组件也同样开源：安全规则、机器人的电脑及其网络防护。Casama Cloud 运行在 Casama Engine 上，而 Casama Engine 不是开源的。代码托管在 [GitHub](https://github.com/casama-ai/casama) 上，欢迎贡献。

## 相关内容

- [快速入门](/quick-start)
- [自托管](/self-hosting/)
- [为 Casama 做贡献](/develop/contributing)
- [常见问题](/faq)
