---
description: "Casama 是如何构建的：仓库地图、一条聊天消息从应用到机器人电脑再返回的路径，以及安全边界所在。"
---

# Casama 是如何构建的

本页面向想要阅读或修改 Casama 代码的人。它梳理了仓库结构，跟随一条聊天消息从应用到电脑再返回，并说明安全边界在哪里。要搭建开发环境，请参见[为 Casama 做贡献](/develop/contributing)。

## 组成部分

一台 Casama 服务器由围绕一个 Postgres 数据库的少量服务组成：

| 服务                   | 作用                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | `/v1` 下的 HTTP API、实时执行流、入站 Webhook、A2A 以及托管 MCP 服务器 |
| **Worker**                | 运行机器人：每次执行都是一个持久化工作流，即使崩溃或重启也能继续                      |
| **Supabase**              | Postgres、Auth、Realtime 和 Vault。每张表都启用了行级安全                          |
| **Supervisor**            | 启动、停止电脑并与之通信。它是唯一持有 Docker 套接字的服务             |
| **电脑**             | 每台电脑一个容器，内部运行 `computerd`                                             |
| **出站代理**          | 每台电脑访问互联网的唯一通道。它会阻止私有地址                               |
| **TURN 中继**            | 传输桌面电脑的实时画面                                                     |
| **页面服务器**          | 从独立的源提供机器人制作的页面                                                   |

API 和 worker 是同一套 TypeScript 代码。`MODE=api` 提供 HTTP 服务，`MODE=worker` 运行工作流。Casama Cloud 直接用 Node.js 运行 TypeScript 源码。自托管镜像包含的是同样的代码，经过打包和压缩。

自托管版本的 compose 文件还加入了几个可选服务：用于[远程访问](/self-hosting/remote-access)的 `connector`、`backup`、用于网页搜索的 SearXNG、PDF 渲染器、用于 HTTPS 的 Caddy，以及用于监控的 Prometheus 和 Grafana。

## 仓库地图

| 文件夹                  | 内容                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API（`src/api`，手表相关路由在 `src/api/routes/watch.ts`）和 worker（`src/worker`）、计费、Casama Link（`src/link`）以及页面服务器（`src/pages`） |
| `apps/supervisor`       | Supervisor 的 HTTP API 和终端代理                                                                       |
| `packages/contracts`    | 所有路由和数据结构（Zod），包括手表相关的（`src/watch.ts`、`src/routes/watch.ts`）。OpenAPI 文档和 Dart 客户端都由它生成 |
| `packages/agent`        | Agent 运行时：执行循环、上下文构建、记忆、工具、模型网关和集成；手表的通俗文案和快照（`src/watch.ts`） |
| `packages/db`           | 从迁移文件拉取的 Drizzle 数据结构、数据库客户端、`withUserSession` 以及测试辅助工具           |
| `packages/domain`       | 不含 I/O 的纯逻辑：角色、批准、预算、限制，以及手表可以允许哪些风险（`src/watch.ts`）     |
| `packages/formats`      | 构建者格式及其检查：技能、Agent 插件、组合包、插件卡片和实时卡片、精选库文档、机器人头像（Apache-2.0） |
| `packages/safety`       | 安全规则：批准、操作规则、机器人在网站上绝不能做的事、角色、免打扰时段、密钥脱敏 |
| `packages/sandbox`      | 电脑提供方接口、Docker 提供方、`computerd` 客户端和对象存储                    |
| `packages/mcp`          | `@casama/mcp`，让编程工具驱动你的机器人的 MCP 服务器                                               |
| `packages/plugin-check` | `casama-plugin-check`，插件检查工具，也可作为 GitHub Action 运行                                              |
| `packages/evals`        | Agent 评测及其任务                                                                                  |
| `packages/observability`| 日志、OpenTelemetry 和错误上报                                                                         |
| `client`                | 适用于 iOS、Android、macOS、Windows、Linux 和网页的 Flutter 应用                                                |
| `client/ios/CasamaWatch` | Apple Watch 应用（SwiftUI，watchOS 26）。旁边的 `CasamaWatchWidgets` 包含它的复杂功能、智能叠放小组件和控制项；`Shared` 包含两者共用的内容（API 客户端、模型、密钥存储、文案） |
| `client/wear`           | Wear OS 应用：一个独立的 Gradle 项目，因此构建手机版时绝不会构建它。包含 Compose 界面、卡片、复杂功能和通知 |
| `client/lib/features/watch` | 手机端的手表功能：为手表登录的桥接，以及“设置 → 手表”                           |
| `dart/casama_api`       | 生成的 Dart REST 客户端。请勿手动编辑                                                              |
| `dart/casama_sdk`       | [Dart SDK](/develop/sdk)：登录、类型化执行事件、实时关注执行                                         |
| `dart/cli`              | [`casama` CLI](/develop/cli)                                                                                   |
| `dart/computerd`        | 每台电脑内部的 Agent，在桌面伴侣模式下也运行在你自己的机器上                                 |
| `supabase`              | 迁移文件（数据结构的唯一来源）以及 `supabase/tests` 中的 pgTAP 测试。手表密钥位于 `20270207100001_watch_keys.sql` |
| `infra`                 | Compose 文件、电脑镜像、出站代理、TURN、远程访问连接器、备份、Helm、监控    |
| `ee`                    | 采用单独许可证的企业功能：审计日志导出和 SAML 单点登录                            |
| `skills`                | 每台服务器都自带的技能                                                                               |
| `gallery`               | 精选库网站：主题、壁纸、技能、应用、初始机器人、例行任务创意和插件                       |
| `site`                  | casama.ai 网站                                                                                              |
| `link-site`             | casama.link 自己的页面：说明 Casama Link 地址是什么，以及如何举报（D-317）                              |
| `docs-site`             | 本文档（VitePress）                                                                                             |
| `deploy`                | 各托管平台的一键部署模板                                                                   |
| `examples`              | 一个示例插件和一个示例 SDK 应用                                                                               |
| `scripts`               | 开发、测试和打包脚本。手表应用相关：`package-wear.sh`、`test-watch-swift.sh`、`test-wear-kotlin.sh` |
| `docs`                  | 项目记录：架构说明和决策日志                                                          |

## 一条聊天消息的完整旅程

1. **应用发送消息。** 应用调用 `POST /v1/conversations/{id}/messages`。简单的读取和编辑会在行级安全下直接访问 Supabase；任何需要实际处理的操作都通过 API。
2. **API 记录消息。** 在此人的数据库会话中，API 保存消息、创建一个排队中的执行，并将一个 `agentRun` 工作流加入队列，以执行 ID 作为工作流 ID。它会立即返回执行 ID。
3. **Worker 运行它。** 某个 worker 领取该工作流。它会检查这次执行是否被允许（预算、配额、是否已设置模型），调取记忆并构建上下文。
4. **模型作答。** 模型调用会经过模型网关，遇到速率限制、服务器错误和超时时，网关会退回到下一个模型。每次模型调用和工具调用都是一个独立的持久化步骤，因此崩溃的 worker 会从最后完成的步骤继续，而不是从头开始。
5. **工具操作电脑。** 当某个工具需要电脑时（`shell.exec`、文件、浏览器），worker 会请 supervisor 启动或唤醒机器人的电脑，然后把命令发送给其中的 `computerd`。电脑从互联网获取的任何内容都会经过出站代理。一次执行还可以有第二个工作地点：它所代表的那个人自己的电脑，前提是此人允许该机器人使用（桌面应用在那里运行 `computerd`，API 通过隧道连接到它）。`packages/agent/src/places.ts` 计算出一次执行可用的地点，每个电脑工具调用用 `where` 指定一个地点，或使用执行的默认地点；除非此人另有选择，默认地点总是机器人自己的电脑。
6. **批准让它暂停。** 如果某个工具调用需要人的批准，执行会发出 `approval.requested` 并持久地等待，无论多久。
7. **事件流式返回。** 每一步都会在一个事务中追加一条带编号的执行事件。数据库触发器会把它广播到应用所监听的 Supabase Realtime，以及 Postgres `NOTIFY`；API 再将后者转发到 CLI 和 SDK 使用的 `/v1/runs/{id}/events` 服务器发送事件流。错过事件的客户端可按序号补齐。
8. **执行结束。** Worker 保存答案、提取新记忆、记录用量，并发出 `run.completed`。取消请求在流式传输期间会在半秒内被察觉，否则在下一步时察觉。

例行任务、Webhook、聊天应用、A2A 调用和设备触发器启动执行的方式都一样：创建一次执行，并将同一个工作流加入队列。

## 数据模型要点

数据结构位于 `supabase/migrations`。你最先会遇到的表：

- **`organizations`**（工作区）、带角色（所有者、管理员、成员）的 **`memberships`**，以及 **`profiles`**。几乎其他每一行都带有 `org_id`。
- **`bots`**，包含指令、模型、自主程度和默认电脑。
- **`conversations`** 和 **`messages`**：聊天。一个对话可以包含多个机器人。
- **`runs`** 和 **`run_events`**：机器人每做一项工作就是一次执行，以及它无间断的事件日志。
- **`computers`** 和 **`checkpoints`**：机器人的电脑及其保存的状态。
- **`memories`**、**`skills`**、**`routines`**、**`tasks`**、**`approvals`**、**`integrations`**、**`secrets`** 和 **`model_credentials`**。
- **`creations`**：资料库，机器人制作的每样东西（页面、图片、文件）各占一行。
- **`usage_ledger`**：每次模型调用和每一秒电脑时长，以及对应费用。
- **`watch_keys`**：每块已登录的手表一行（只保存密钥指纹），另有用于登录码的 **`watch_key_requests`**，以及记录某人的手表可以做什么的 **`watch_prefs`**。

模型密钥和命名密钥保存在 Supabase Vault 中。表里只保存对它们的引用。

## 安全边界

- **工作区隔离由 Postgres 强制执行。** API 在 `withUserSession` 中运行每个请求，它会把事务切换为 `authenticated` 角色，并带上调用方的 JWT 声明。基于 `is_member`、`has_role` 和 `can_access_bot` 等辅助函数构建的行级安全策略，决定这个人能看到什么。即使某个路由有 Bug，也读不到其他工作区的行。
- **Worker 不是超级用户。** 它以自己的数据库角色连接，带有逐表明确定义的策略，无法绕过行级安全。新表通过 `public.allow_worker` 向它授予访问权限。
- **密钥永远不会传给模型。** 密钥通过 API 写入 Vault，且永远不会返回。工具写的是 `{{secret:NAME}}`，只有当目标主机在该密钥的允许列表中时，worker 才会替换成真实值。每个事件、消息和工具结果都会经过一个知道本次执行所有密钥的脱敏器。
- **不可信内容会被标记。** 网页、文件和工具输出在模型上下文中会被标记为不可信，工具发出的 HTTP 请求在 DNS 解析后会拒绝私有地址、回环地址和云元数据地址。
- **电脑被严格限制。** 每台电脑以用户 1000 运行，根文件系统只读，移除了所有 Linux capabilities，启用 `no-new-privileges` 并限制进程数，运行在自己的内部网络上。它唯一的出口是出站代理，并使用每台电脑独立的凭据。只有 supervisor 持有 Docker 套接字。
- **Casama Cloud 的注册限制集中在一处。** Supabase Auth 的“创建用户前”钩子包含一条规则：只有 `waitlist_entries` 中的地址（通过批次、邀请码或手动放行），或持有有效的工作区邀请且有空余席位时，才允许创建新账号。活动代码在 `invite_campaigns` 中，开关是 `signup_gate` 设置，一个 worker 循环负责发送 "You're in" 邮件并把注册与对应条目关联起来。它只在启用计费的地方存在，因此自托管服务器永远不会遇到它。
- **有风险的操作需要人来决定。** `packages/safety` 中的批准规则综合考虑机器人的自主程度、每个工具的风险以及已有的“始终允许”授权。
- **个人电脑只是借用，从不分配。** 机器人的电脑始终是工作区的云端电脑之一（数据库触发器会确保 `bots.default_computer_id` 不指向个人电脑）。个人电脑只在代表该人的执行中才是可用地点，只对其允许列表中的机器人开放，且从不用于后台执行（聊天应用、追踪、Webhook）；例行任务只有在其创建者设置后才能使用它。每次调用时，隧道都会再次检查允许列表。
- **机器人页面拥有独立的源。** 机器人发布的页面由一个单独的地址提供，并设有严格的内容安全策略，因此页面无法接触到应用的会话。
- **内容可以按工作区进行静态加密**，密钥在本地封装或由 AWS KMS 封装。

## 生成的代码

`packages/contracts` 是 API 的唯一来源。`pnpm gen` 会写入 `packages/contracts/openapi.json`（作为 [API 参考](/api/)提供），并重新生成 `dart/casama_api` 和 SDK 的生成文件。`pnpm --filter @casama/db pull` 会根据数据库重新生成 Drizzle 数据结构。任何生成文件过时，CI 都会失败。

## 为什么会是这样

仓库中的 `docs/DECISIONS.md` 记录了每个设计决策及其理由，从 `D-001` 开始编号。`docs/ARCHITECTURE.md` 是详细的实际构建地图，列出了每个功能背后的文件。在修改看起来是刻意为之的东西之前，请先搜索这两份文档。
