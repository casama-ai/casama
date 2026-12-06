# 自托管

::: info 下个版本开放
自托管将在下个版本回归。在它发布之前，这些页面中的下载、命令和 App 按钮暂时都不可用。
:::

Casama 可以在 Casama Cloud 上运行，也可以在你自己的电脑或服务器上运行。自托管时，一台装有 Docker 的机器就能运行整套服务：Supabase（Postgres、Auth、REST 和 Realtime）、Casama API 和 worker、用于机器人电脑的沙盒监管程序和出站代理、用于实时画面的 TURN 中继，以及提供 HTTPS 的 Caddy。你需要自带模型密钥或自己运行的模型。

## 个人版与商业版

| | 个人版 | 商业版 |
| --- | --- | --- |
| **适用于** | 单人个人使用，不可用于工作或企业 | 工作和企业 |
| **价格** | 免费 | 每位活跃用户每月 $29，按年计费则为每月 $24。[联系我们](mailto:partners@casama.ai) |
| **如何获取** | 用你的 Casama 账号登录 | 商业版密钥。30 天试用密钥可从 [casama.ai/self-hosted](https://casama.ai/self-hosted) 获取 |
| **成员** | 一名成员 | 活跃用户数不超过许可证的席位数 |
| **机器人** | 你的机器能运行多少就有多少 | 你的机器能运行多少就有多少 |
| **模型** | 你自己的提供方密钥和兼容 OpenAI 的端点（包括本地端点），免费。或者搭配任意 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) | 你自己的提供方密钥和兼容 OpenAI 的端点，免费。或者搭配任意 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) |
| **工作区共享、SSO、审计导出** | 否 | 商业版。SSO 和审计转发随年度许可证提供 |

个人版许可证包含一个供手机使用的 [Casama Link](/self-hosting/remote-access) 地址。许可证会在线自动续期。许可证到期后，你的数据仍归你所有，可以读取和导出。请看[许可证](/self-hosting/licenses)。

## 哪些开源，哪些不开源

Casama 的应用、`computerd`、SDK、CLI 和 MCP 服务器都是开源的（AGPL-3.0 和 Apache-2.0），所有决定机器人能做什么的部分也是开源的：安全规则、机器人的电脑及其网络防护。Casama Cloud 运行在 Casama Engine 上，它不是开源的。

要自己运行引擎，你需要按许可证以已签名的容器镜像安装它。这些镜像无需登录镜像仓库。开源部分（包括电脑镜像和出站代理）都由公开源代码构建。请看 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)。

## 两种安装方式

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[安装到你的电脑上](/self-hosting/desktop)：**在从 casama.ai 下载的 Mac App 中，或在 Windows 或 Linux 桌面 App 中，一键完成。
- **[安装到服务器上](/self-hosting/server)：**从 GitHub 获取自托管版本，用 `install.sh` 或 `casama selfhost install` 安装。

之后请看[更新与回滚](/self-hosting/updates)、[哪些数据会回传](/self-hosting/what-goes-home)、[配置](/self-hosting/configuration)和[运维](/self-hosting/operations)。

## 你会得到什么

安装会用 Docker Compose 启动以下服务（项目名为 `casama-selfhost`，因此不会与同一台机器上的其他 Casama 栈冲突）：

| 服务         | 作用                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一的公开地址。自动获取 TLS 证书，并把请求路由到 API、Supabase 或 Web App。 |
| `api`           | Casama API（栈内的 8787 端口），以及 8790 端口上的“页面”。                                         |
| `worker`        | 运行机器人：聊天、例行任务、记忆、连接和定时任务。                                          |
| `db`            | Supabase Postgres 17。保存所有数据，包括 Supabase Vault 中加密的密钥。                         |
| `auth`          | Supabase Auth（账号、登录、两步登录、SAML SSO）。                                               |
| `rest`          | PostgREST，App 用它读取数据。                                                                       |
| `realtime`      | Supabase Realtime，把聊天和运行的更新实时推送给 App。                                           |
| `kong`          | 位于 Auth、REST 和 Realtime 前面的 Supabase 网关。                                                    |
| `migrate`       | 每次启动时运行一次。等待 Auth 和 Realtime 就绪，然后执行 Casama 的数据库迁移。             |
| `supervisor`    | 创建、休眠和唤醒机器人电脑。唯一能访问 Docker 套接字的服务。                   |
| `egress`        | 电脑访问互联网的唯一通道。拦截私有、环回和云元数据地址。        |
| `turn`          | 一个 coturn 中继，用于查看桌面电脑的实时画面。                                                           |

可选的 Compose profile 会增加更多服务：

| Profile      | 服务                                   | 开启方式                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter 和 Grafana      | 安装程序选项 `--monitoring`                |
| `search`     | SearXNG，为机器人提供免费的网页搜索          | 安装程序选项 `--search`                            |
| `backup`     | 每日异地备份                     | 安装程序选项 `--backups`                           |
| `link`       | `connector`：Casama Link 的隧道，无需域名的公开地址 | `casama selfhost remote on`，请看[在手机上使用你的服务器](/self-hosting/remote-access) |
| `pdf`        | Gotenberg，用于页面上的 **导出 PDF**     | 请看[页面 PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS，兼容 S3 的对象存储    | 请看[对象存储](/self-hosting/configuration#object-storage) |

请求的流转过程：

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

机器人电脑是名为 `casama-c-<id>` 的 Docker 容器。它们以非 root 用户运行，根文件系统只读，没有 Linux capabilities，有 CPU、内存和进程数限制，并使用一个私有网络，唯一的出口是出站代理。详情以及在 E2B、Daytona、Kubernetes 等平台上运行电脑的方法，请看[电脑提供商](/self-hosting/computers)。

## 相关内容

- [安装到你的电脑上](/self-hosting/desktop)
- [安装到服务器上](/self-hosting/server)
- [许可证](/self-hosting/licenses)
- [更新与回滚](/self-hosting/updates)
- [哪些数据会回传](/self-hosting/what-goes-home)
- [配置](/self-hosting/configuration)
- [运维](/self-hosting/operations)
- [电脑提供方](/self-hosting/computers)
- [在手机上使用你的服务器](/self-hosting/remote-access)
- [Casama Cloud 的模型、电脑与额度](/self-hosting/casama-link-cloud)
- [迁移到 Casama Cloud](/self-hosting/move-to-cloud)
- [故障排查](/self-hosting/troubleshooting)
- [快速入门](/quick-start)
- [CLI](/develop/cli)
- [用 Docker 自托管 AI 智能代理：分步指南](https://casama.ai/learn/how-to-self-host-an-ai-agent)（在 casama.ai 上）
