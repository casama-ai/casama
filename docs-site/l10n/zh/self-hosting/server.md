# 安装到服务器上

在 Linux 服务器、家用服务器或装有 Docker 的 Mac 上运行 Casama。GitHub 上的自托管版本包含安装所需的一切：一个 compose 文件、Caddy、网关和搜索的配置、`install.sh`，以及固定了每个镜像的 `images.env`。你不需要 GitHub 账号，也不需要登录镜像仓库。

服务器在开始工作之前需要许可证。个人版许可证是免费的。请看[许可证](/self-hosting/licenses)。

<ReelEmbed id="i3" />

## 系统要求

| 项目        | 最低要求                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| 操作系统          | 装有 Docker Engine 的 Linux。装有 Docker Desktop 的 macOS 可用于试用。                                      |
| Docker      | 带有 Docker Compose v2（`docker compose`）的 Docker Engine。你的用户必须能运行 `docker`。           |
| 工具       | `bash`、`openssl`、`curl` 和 `tar`                                                                        |
| CPU 和内存 | 同时运行几台电脑需要 4 个 vCPU 和 8 GB 内存。每台运行中的电脑大约需要 2 GB 内存。             |
| 磁盘        | 40 GB 或更多。镜像下载约 2.5 GB，解压后约占 10 GB；其余空间用于主文件夹和快照。                      |
| 域名      | 公开服务器需要一个指向该机器的 DNS 名称（例如 `casama.example.com`）。               |
| 网络    | 出站 HTTPS，用于下载镜像，以及在 `api.casama.ai` 续期许可证。                           |

当机器内存少于约 8 GB 时，安装程序会发出警告，因为电脑可能无法稳定启动。

### 端口

| 端口            | 协议  | 用途                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP，以及 Let's Encrypt 证书验证                            |
| 443             | TCP       | HTTPS：API 和 Supabase                                           |
| 3478            | UDP、TCP  | 用于实时画面的 TURN 中继                                              |
| 8790            | TCP       | “页面”，当你在端口而不是独立域名上提供它们时      |
| 127.0.0.1:3001  | TCP       | Grafana（monitoring profile），仅限环回接口          |

对于公开服务器，请在防火墙中开放 80、443 和 3478（UDP 和 TCP）。使用 `--local` 时，无需让其他机器访问任何端口。使用 `--lan` 时，只向你的局域网开放 HTTP 端口（如需实时画面还有 3478）。要在没有域名、不开放端口的情况下从手机使用 `--local` 服务器，请看[在手机上使用你的服务器](/self-hosting/remote-access)。

### 域名与 TLS

使用 `--domain` 时，Caddy 会在首次启动时为该名称申请证书。安装前，请确保：

- 域名的 A（或 AAAA）记录指向该服务器，并且
- 80 和 443 端口可以从互联网访问。

如果机器前面已经有另一个代理负责终止 TLS，请看[位于另一个代理之后](/self-hosting/configuration#behind-another-proxy)。

## 用 CLI 安装

安装 [`casama` CLI](/develop/cli)，然后运行以下命令之一：

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

该命令会下载最新版本并进行校验，写入包含新密钥的 `.env` 和包含固定镜像的 `images.env`，拉取镜像，启动服务栈并等待它响应。你不需要任何源代码。

### 从局域网访问（`--lan`）

`--local` 服务器只在运行它的那台机器上响应。要在同一网络中的其他设备（手机、另一台电脑）上使用它，请用 `--lan` 安装，或者在现有的 `--local` 安装上加 `--lan` 再运行一次：

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

之后服务器会在所有网卡上监听，地址变为 `http://<LAN address>[:port]`，命令完成时会打印出来。在其他设备的 App 中输入这个地址即可。你的密钥和数据保持不变。

::: warning 纯 HTTP
`--lan` 在你的局域网上提供纯 HTTP 服务：同一网络中的任何人都能打开登录页面，流量也不加密。请在你信任的网络中使用。其他情况请使用域名（`--domain`）或[远程访问](/self-hosting/remote-access)。
:::

`--lan` 是 CLI 选项。它不能与 `--domain` 一起使用，并且会拒绝已经有 https 地址的服务器。

## 用 install.sh 安装

最新版本始终列在一个文件中：`https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`。其中写明了版本号、安装包地址（`bundle_url`）及其 SHA-256（`bundle_sha256`）。

1. 读取 manifest：

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. 下载 `bundle_url` 指向的文件，文件名为 `casama-selfhost-<version>.tar.gz`：

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. 检查下面这条命令打印的值与 `bundle_sha256` 相同：

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. 解压，进入新文件夹，然后运行安装程序：

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

请保留这个文件夹。其中的 `.env` 保存着你服务器的密钥，`images.env` 记录了你运行的版本。

::: warning 备份 `.env`
`.env` 包含用于静态加密的服务器密钥（`CONTENT_ENCRYPTION_KEY`，除非设置了 AWS KMS）以及你服务器的实例 ID。没有这个密钥，加密数据就无法读取。
:::

| 选项 | 作用 |
| --- | --- |
| `--domain <name>` | 位于 `https://<name>` 的公开服务器，自动 HTTPS |
| `--local` | 仅限本机，使用纯 HTTP |
| `--http-port <n>` | HTTP 的主机端口（默认 `80`） |
| `--license-key <key>` | 初始使用的许可证密钥。没有的话，服务器会以设置模式启动 |
| `--with-desktop` | 同时拉取实时画面所需的桌面电脑镜像。体积较大 |
| `--monitoring` | 增加 Prometheus 和 Grafana |
| `--search` | 增加 SearXNG，让机器人无需搜索密钥就能搜索网页 |
| `--backups` | 增加每日加密异地备份。请看[运维](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS 在隧道或另一个代理处终止。需要 `--domain` |
| `--turn-host <name>` | 用于实时画面的名称或 IP，当它与 `--domain` 不同时设置 |
| `--admin-email <list>` | 以逗号分隔的实例管理员邮箱 |
| `--settings <file>` | 把文件中的 `KEY=VALUE` 行合并到 `.env` 中 |
| `--no-start` | 写入 `.env` 并拉取镜像，但不启动 |

`./install.sh --help` 也会列出这些选项。再次运行会保留 `.env`，所以你的数据、密钥和实例 ID 都不会变。

### `--local` 与 `--domain` 对比

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| 地址             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | 无                                    | 自动（通过 Caddy 使用 Let's Encrypt）       |
| 谁能访问    | 本机                            | 任何能访问该域名的人               |
| 注册白名单   | 可用（钩子通过 Docker 网络运行） | 可用                             |
| 实时画面的 TURN 主机 | `localhost`                             | 该域名                                    |

## 验证镜像

每个镜像都用 [cosign](https://docs.sigstore.dev) 签名。`images.env` 按 digest 固定每个镜像，所以服务栈运行的正是版本中列出的内容。

## 首次登录与实例所有者

新服务器上创建的第一个账号会成为 **实例所有者**。所有者可以在“设置”中使用管理控制台，查看每个服务的健康状况、管理工作区并检查更新。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

管理控制台会在五分钟没有活动、App 进入后台或你离开它时锁定。**立即锁定** 会马上锁定它。用你的账号密码或通过邮件发送的一次性代码解锁（邮件代码需要 SMTP）；开启了两步登录的账号还需输入验证器代码。App 的其他部分保持登录状态。管理操作会要求你通过一次新的登录来确认，最多每 45 秒一次。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

除了密码之外，还有三种方式可以解锁控制台并确认更改：

- **屏幕锁定**：适用于 iPhone、iPad 和 Android App，以及从 casama.ai 或 Mac App Store 下载的 Mac App。用通行密钥或密码解锁后，App 会提示你设置它（也可以在 **管理 → 安全** 中设置）。设备会在其安全芯片中生成一个密钥，只有通过面容 ID、触控 ID、指纹或设备密码后才能使用；它会对来自你服务器的一次性挑战进行签名，服务器再用密钥的公钥部分验证。私钥永远不会离开设备。设备会列在 **管理 → 安全** 中，也可以在那里移除。你自己构建、没有 Apple 签名的 Mac App 无法保存这样的密钥，所以不提供此功能。
- **用通行密钥验证**：适用于 App 能使用你通行密钥的地方（Web，以及在通行密钥属于 `casama.ai` 的服务器上的 iPhone 和 Android App）：只需一次面容 ID、指纹或设备密码确认。
- **管理员 PIN**：6 位数字，在 **管理 → 安全** 中设置。它以加盐哈希的形式保存在你的服务器上，从不保存在设备上，并且只能确认已经登录的设备。过于简单的 PIN（000000、123456、121212 等）会被拒绝。连续输错五次会关闭 PIN 并发邮件通知你；之后请设置一个新的。设置、更改或删除 PIN，或添加手机时，需要在已设置好的手机上使用面容 ID、通行密钥或密码，绝不能用 PIN。

这些方式中的每一种都同时算作两步验证，即使账号开启了验证器也一样。服务器会把这次检查记录在你当前登录的会话上（`POST /v1/admin/checks/device`、`/v1/admin/checks/passkey` 和 `/v1/admin/checks/pin`），它只对该会话算作一次新的登录。密码是后备方式，账号开启了两步登录时，还需输入验证器代码。

API 会独立要求：管理读取操作需要五分钟内的登录，更改操作需要一分钟内的登录；账号有验证器时还需要两步验证码。刷新令牌不会延长这些时间窗口，所以即使控制台一直在使用，偶尔也会要求你重新验证。同样的一分钟检查也适用于批准管理员机器人的操作、以实例所有者身份生成扫码登录代码，以及更改精选库请求。API 和 CLI 调用方在收到 `admin_reauthentication_required` 或 `admin_confirmation_required`（HTTP 403）时必须重新认证。自定义认证钩子必须保留已签名的 `amr` 认证方式和时间戳以及 `aal` 声明；缺少证明会被拒绝，即使令牌本身刚刚签发也一样。用于在“设置”中发现控制台的仅限所有者的概览，在普通会话下仍然可用；其中的实例汇总计数无需解锁即可查看。

1. 打开 Casama App，让它指向你的服务器（见下一节）。
2. 用邮箱和密码创建账号。
3. 获取许可证：请看[获取许可证](#get-your-license)。
4. 添加一个模型密钥（或本地模型端点），然后创建你的第一个机器人。

新服务器不会发送邮件，所以请先使用密码：通过邮件发送的登录链接需要 [SMTP](/self-hosting/configuration#email)。在你开启邮件确认之前，新账号会自动确认。

如果想明确指定所有者，请在安装文件夹的 `.env` 中把 `INSTANCE_ADMIN_EMAILS` 设为以逗号分隔的邮箱列表，然后运行 `casama selfhost up`。

## 获取许可证

在获得许可证之前，新服务器处于设置模式：你可以登录、查看状态和输入许可证，其他功能暂时都不可用。

- **个人版：**打开连接到你服务器的 Casama App，在它要求获取免费个人版许可证时用你的 Casama 账号登录，或在服务器上运行 `casama selfhost license personal`。
- **商业版或试用版：**输入你收到的密钥。

请看[许可证](/self-hosting/licenses)。

## 连接 App 和 CLI

**在 App 中**（iOS、iPadOS、Android、macOS、Windows、Linux）：

1. 在登录页面，轻点 **更多选项**。
2. 轻点显示当前服务器的 **服务器** 标签。
3. 输入你服务器的地址，例如 `https://casama.example.com`，然后轻点 **连接**。

App 会记住这个地址。如果无法访问服务器，错误页面还会提供 **使用其他服务器**。

**使用 CLI：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

你也可以用全局选项 `--api` 为单条命令指定地址（`casama --api https://casama.example.com login --email you@example.com`），或者设置 `CASAMA_API_URL`。

## 生产环境加固

### 为电脑使用 gVisor

gVisor（`runsc`）为每台电脑提供独立的内核边界。在 Linux 主机上安装它并注册到 Docker（请看 gVisor 文档），然后检查 Docker 是否列出了它：

```sh
docker info | grep -i runsc
```

首次安装会自动启用它。在现有安装上，请自己设置：

1. 在安装文件夹的 `.env` 中，设置 `SANDBOX_RUNTIME=runsc`。
2. 运行 `casama selfhost up`。

新电脑会在 gVisor 下启动。运行中的电脑会保持原来的运行时，直到休眠并唤醒。

没有 gVisor 时，电脑使用 Docker 的默认运行时（runc），并配合其他控制措施：非 root 用户、只读根文件系统、无 capabilities、`no-new-privileges`、每台电脑独立的网络、出站代理和资源限制。

### 在第二台主机上运行电脑

对于公开服务器，请让不受信任的代码和 Docker 套接字远离存放你数据的机器。在第二台主机上运行监管程序、出站代理和 TURN 中继，并通过私有网络或 WireGuard 让 API 和 worker 指向它。请看[在单独的主机上运行电脑](/self-hosting/operations#run-computers-on-a-separate-host)。

### 防火墙

- 只允许入站 80/tcp、443/tcp 和 3478（UDP 和 TCP）。只有在端口上提供“页面”服务时，才允许 8790/tcp。
- 让 Grafana 留在环回接口上，通过 SSH 隧道访问它。
- 切勿把监管程序（8788）、API 的内部端口（8787）或 Postgres 暴露到互联网。
- Docker 发布的端口会绕过某些主机防火墙（例如 ufw）。请从另一台机器检查，确认只有上述端口有响应。

### 其他检查

- 让“页面”使用独立的域名，这样机器人的页面永远不会与 Casama 共用来源。请看[页面](/self-hosting/configuration#core-and-urls)。
- 开启邮件确认并设置 [SMTP](/self-hosting/configuration#email)。
- 用 `DISABLE_SIGNUP` 或[注册白名单](/self-hosting/configuration#sign-ups-and-allowlists)限制谁可以注册。
- 设置[加密备份](/self-hosting/operations#back-up-your-server)，并把备份复制到机器之外。
- 考虑为工作区内容开启[静态加密](/self-hosting/configuration#encryption-keys)。
- 把 `COMPUTER_HOST_MEMORY_GB` 设为机器能承受的数值。请看[服务器容量](/self-hosting/operations#server-capacity)。

## 本版本暂不包含

用于 Kubernetes 的 Helm chart 计划在以后的版本中提供。目前服务器安装使用 Docker Compose。

## 相关内容

- [自托管](/self-hosting/)
- [许可证](/self-hosting/licenses)
- [更新与回滚](/self-hosting/updates)
- [配置](/self-hosting/configuration)
- [运维](/self-hosting/operations)
- [故障排查](/self-hosting/troubleshooting)
