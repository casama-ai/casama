# 自托管

Casama 可以运行在 Casama Cloud 上，也可以运行在你自己的电脑或服务器上。自托管时，一台装有 Docker 的电脑就能运行整套服务：Supabase（Postgres、Auth、REST 和 Realtime）、Casama API 和 worker、为机器人的电脑提供沙盒的 supervisor 和出站代理、用于实时查看的 TURN 中继，以及负责 HTTPS 的 Caddy。模型密钥由你自己提供，也可以使用你自己运行的模型。

## 个人版和商业版

| | 个人版 | 商业版 |
| --- | --- | --- |
| **适用对象** | 单人，个人使用。不用于工作或商业用途 | 工作和企业 |
| **价格** | 免费版 | 每位活跃用户每月 $29，按年计费则为每月 $24。[联系我们](mailto:partners@casama.ai) |
| **开通方式** | 使用你的 Casama 账号登录 | 商业版密钥。30 天试用密钥可在 [casama.ai/self-hosted](https://casama.ai/self-hosted) 申请 |
| **人员** | 一位成员 | 活跃用户数不超过许可证的席位数 |
| **机器人** | 取决于你的电脑能运行多少个 | 取决于你的电脑能运行多少个 |
| **模型** | 你自己的提供方密钥和兼容 OpenAI 的端点（包括本地端点），免费。或者搭配任意 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) | 你自己的提供方密钥和兼容 OpenAI 的端点，免费。或者搭配任意 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) |
| **共享工作区、SSO、导出审计记录** | 无 | 商业版。SSO 和审计转发包含在年度许可证中 |

个人版许可证包含一个供手机使用的 [Casama Link](/self-hosting/remote-access) 地址。许可证会在线自动续期。许可证到期后，你的数据仍归你所有，可以读取和导出。请看[许可证](/self-hosting/licenses)。

## 哪些开源，哪些闭源

Casama 的 App、`computerd`、SDK、CLI 和 MCP 服务器都是开源的（AGPL-3.0 和 Apache-2.0），所有决定机器人能做什么的组件也同样开源：安全规则、机器人的电脑及其网络防护。Casama Cloud 运行在 Casama Engine 上，而 Casama Engine 不是开源的。

要自己运行引擎，你需要按许可协议以已签名的容器镜像安装。镜像无需登录镜像仓库。开源部分（包括电脑镜像和出站代理）由公开源码构建。请看 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)。

## 两种安装方式

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[在你的电脑上](/self-hosting/desktop)：**在从 casama.ai 下载的 Mac 应用，或 Windows、Linux 桌面应用中，点一下即可。
- **[在服务器上](/self-hosting/server)：**使用 GitHub 上的自托管发行版，通过 `install.sh` 或 `casama selfhost install` 安装。

接下来请看[更新与回滚](/self-hosting/updates)、[哪些数据会回传](/self-hosting/what-goes-home)、[配置](/self-hosting/configuration)和[运维](/self-hosting/operations)。

## 你会得到什么

安装程序会通过 Docker Compose 启动这些服务（项目名为 `casama-selfhost`，因此绝不会与同一台电脑上的其他 Casama 服务冲突）：

| 服务         | 作用                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一的公开地址。自动获取 TLS 证书，并把请求转发到 API、Supabase 或网页版应用。 |
| `api`           | Casama API（栈内端口 8787），以及端口 8790 上的页面。                                         |
| `worker`        | 运行机器人：聊天、例行任务、记忆、连接和计划任务。                                          |
| `db`            | Supabase Postgres 17。保存所有数据，包括 Supabase Vault 中加密的密钥。                         |
| `auth`          | Supabase Auth（账号、登录、两步登录、SAML SSO）。                                               |
| `rest`          | PostgREST，应用用它读取数据。                                                                       |
| `realtime`      | Supabase Realtime，把聊天和运行更新推送给应用。                                           |
| `kong`          | 位于 Auth、REST 和 Realtime 前面的 Supabase 网关。                                                    |
| `migrate`       | 每次启动时运行一次。等待 Auth 和 Realtime 就绪，然后应用 Casama 的数据库迁移。             |
| `supervisor`    | 创建、休眠和唤醒机器人的电脑。唯一能访问 Docker 套接字的服务。                   |
| `egress`        | 电脑通往互联网的唯一路径。拦截私有地址、回环地址和云元数据地址。        |
| `turn`          | 用于实时查看桌面电脑的 coturn 中继。                                                           |

可选的 Compose profile 可以添加更多服务：

| Profile      | 服务                                   | 开启方式                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter 和 Grafana      | 安装程序选项 `--monitoring`                |
| `search`     | SearXNG，供机器人使用的免费网页搜索          | 安装程序选项 `--search`                            |
| `backup`     | 每日异地备份                     | 安装程序选项 `--backups`                           |
| `link`       | `connector`：Casama Link 的隧道，无需域名的公开地址 | `casama selfhost remote on`，请看[在手机上使用你的服务器](/self-hosting/remote-access) |
| `pdf`        | Gotenberg，用于页面上的**导出 PDF**     | 请看[页面 PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS，兼容 S3 的对象存储    | 请看[对象存储](/self-hosting/configuration#object-storage) |

请求的流转方式：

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

机器人的电脑是名为 `casama-c-<id>` 的 Docker 容器。它们以非 root 用户运行，根文件系统只读，没有 Linux capabilities，CPU、内存和进程数都有限制，并且处在一个私有网络中，唯一的出口是出站代理。详情以及在 E2B、Daytona、Kubernetes 等平台上运行电脑的方法，请看[电脑提供方](/self-hosting/computers)。

## 相关

- [安装到你的电脑上](/self-hosting/desktop)
- [安装到服务器上](/self-hosting/server)
- [许可证](/self-hosting/licenses)
- [更新与回滚](/self-hosting/updates)
- [哪些数据会回传](/self-hosting/what-goes-home)
- [配置](/self-hosting/configuration)
- [运维](/self-hosting/operations)
- [电脑提供方](/self-hosting/computers)
- [在手机上使用你的服务器](/self-hosting/remote-access)
- [Casama Cloud 模型、电脑与额度](/self-hosting/casama-link-cloud)
- [迁移到 Casama Cloud](/self-hosting/move-to-cloud)
- [故障排查](/self-hosting/troubleshooting)
- [快速开始](/quick-start)
- [CLI](/develop/cli)
- [用 Docker 自托管 AI 机器人，一步步来](https://casama.ai/learn/how-to-self-host-an-ai-agent)（见 casama.ai）
