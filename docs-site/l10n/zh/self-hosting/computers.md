# 电脑提供方

每个机器人都可以有自己的 Linux 电脑：shell、文件、浏览器，使用桌面镜像时还有一个可以实时观看的屏幕。沙盒监管程序通过 **提供方** 来创建这些电脑。默认提供方会在你的服务器上以 Docker 容器运行它们。你也可以在 E2B、Daytona、Novita、Kubernetes、Incus、Boat 或 Railway 上运行，通过 Casama Link 在 Casama Cloud 上运行，或通过桌面伴侣程序在大家自己的电脑上运行。

本页介绍每个提供方的设置与配置项、电脑镜像、出站代理、用于实时画面的 TURN 中继，以及资源限制。电脑能为机器人做什么，请看[电脑](/guide/computers)。

## 各提供方如何配合

API 和 worker 与同一个监管程序通信（`SUPERVISOR_URL`、`SUPERVISOR_TOKEN`）。监管程序持有对象存储以及用于派生每台电脑令牌的密钥，所以每个提供方都在它内部运行：

- **Docker** 在监管程序自己的 Docker 主机上运行。当它是默认提供方时就会被设置好。
- **托管提供方**（E2B、Daytona、Novita、Kubernetes、Incus、Boat、Railway）通过监管程序上的配置项开启。每个提供方都会启动 Casama 自己的电脑镜像，其中运行着 `computerd`，因此文件、命令、检查点、休眠与唤醒以及实时画面在各处都一样。
- **Casama Cloud**（`casama-cloud`）在 API 和 worker 上设置，而不是在监管程序上。请看 [Casama Link 电脑](#casama-link-computers)。
- **大家自己的电脑**（`local`）通过桌面伴侣程序连接。默认开启（`LOCAL_COMPUTERS`）。请看[伴侣程序](/guide/companion)。

每台电脑在创建时都会记录它的提供方。监管程序上的 `DEFAULT_PROVIDER` 决定请求默认提供方（`docker`）的电脑去哪里，App 用的就是这种方式。通过 API 创建的电脑可以在 `provider` 字段中指定其他提供方，只要该提供方已在监管程序上配置好。

::: warning 配置项要加在监管程序上
自带的 compose 文件只把 Docker 相关配置传给 `supervisor` 服务。要使用托管提供方，请把它的配置项加到安装文件夹中 compose 文件的 `services.supervisor.environment` 里（请看[高级设置](/self-hosting/configuration#advanced-settings)），然后运行 `casama selfhost up`。
:::

要把每台新电脑都放到某个托管提供方上，请设置它的配置项和 `DEFAULT_PROVIDER`，例如：

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

默认提供方为托管提供方时，监管程序完全不会设置 Docker，因此不需要 Docker 套接字。如果 `DEFAULT_PROVIDER` 指定的提供方没有配置，监管程序会拒绝启动。

## Docker

默认选项。每台电脑是一个名为 `casama-c-<id>` 的容器，有自己用于 `/home/casama` 的卷和自己的内部 Docker 网络。监管程序加入该网络以访问 `computerd`，出站代理加入该网络为电脑提供互联网访问，TURN 中继则加入桌面电脑的网络以提供实时画面。

每个容器运行时都带有：

- 用户 `1000:1000`、只读的根文件系统，以及作为 1 GB 内存文件系统的 `/tmp`；
- 移除所有 Linux capabilities，并启用 `no-new-privileges`；
- CPU、内存（swap 上限与内存相同）以及 512 个进程的限制；
- 指向出站代理的 `HTTP_PROXY` 和 `HTTPS_PROXY`，并带有每台电脑各自的凭证。

### Linux 上的 gVisor

使用 gVisor（`runsc`）时，每台电脑与主机之间都会多一层用户态内核。如果首次运行时 `docker info` 列出了 `runsc`，安装程序会设置 `SANDBOX_RUNTIME=runsc`。如果以后再添加，请安装 gVisor，把它注册到 Docker，在 `.env` 中设置 `SANDBOX_RUNTIME=runsc`，然后运行 `casama selfhost up`。电脑下次启动时就会使用它。

### Docker 配置项

| 名称                      | Compose 默认值                         | 作用                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | 由安装程序设置                    | 电脑使用的 Docker 运行时（gVisor 用 `runsc`）。留空：使用 Docker 默认值。  |
| `COMPUTER_IMAGE_HEADLESS` | 来自 `images.env` 的 `CASAMA_IMAGE_COMPUTER_HEADLESS` | 无桌面电脑使用的镜像。                        |
| `COMPUTER_IMAGE_DESKTOP`  | 来自 `images.env` 的 `CASAMA_IMAGE_COMPUTER_DESKTOP`  | 桌面电脑使用的镜像。                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | 每台新电脑的内存。                                                |
| `COMPUTER_CPUS`           | `1`（Compose 不会传入）             | 每台新电脑的 CPU 数。                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | 机器有空闲 CPU 时，单台电脑最多可用的 CPU 数；机器繁忙时，每台电脑的份额仍按其规格分配。在 gVisor 下设为 2 时，浏览器启动速度大约快三倍。 |
| `WARM_POOL_SIZE`          | `0`                                     | 预先启动并待命的无桌面电脑数量。请看[扩容](/self-hosting/operations#scaling)。 |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | 监管程序使用的 Docker 套接字。                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | 出站代理的容器名称。                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | 出站代理的控制 API。                                              |
| `EGRESS_CONTROL_TOKEN`    | 自动生成                               | 控制 API 的令牌。                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | TURN 中继的容器名称。                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | 监管程序自己的容器名称，以便它加入电脑的网络。       |
| `COMPUTER_TOKEN_SECRET`   | 自动生成                               | 用于派生每台电脑的令牌。服务器运行中请勿更改。         |

Compose 会给出站代理、TURN 中继和监管程序的容器名称加上前缀 `CASAMA_CONTAINER_PREFIX`（默认为 `casama-selfhost`），机器人电脑的容器、网络和卷也使用这个前缀（监管程序上的 `NAME_PREFIX`）。要在一台 Docker 主机上运行两套 Casama，请在第二套的 `.env` 中为它设置单独的前缀和端口。

## E2B

使用由 Casama 镜像构建的模板，以 E2B 沙盒的形式运行电脑。

1. 用无桌面镜像（如需实时画面，还有桌面镜像）构建 E2B 模板，并以 `computerd` 作为启动命令。将它们命名为 `casama-computer-headless` 和 `casama-computer-desktop`，或者设置下方的名称。
2. 把配置项加到监管程序上，然后运行 `casama selfhost up`。

| 名称                    | 默认值                     | 作用                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | （空）                     | 开启该提供方。          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B API 地址。                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | 无桌面电脑的模板。 |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | 桌面电脑的模板。  |

## Daytona

使用由 Casama 镜像构建的 Daytona 快照运行电脑。

| 名称                         | 默认值                         | 作用                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | （空）                         | 开启该提供方。           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona API 地址。             |
| `DAYTONA_ORGANIZATION_ID`    | （空）                         | 你的 Daytona 组织。       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | 无桌面电脑的快照。 |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | 桌面电脑的快照。  |

## Novita

Novita Agent Sandbox 与 E2B 兼容：按 E2B 的方法用镜像构建模板即可。

| 名称                       | 默认值                            | 作用                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | （空）                            | 开启该提供方。           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita API 地址。              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | 无桌面电脑的模板。 |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | 桌面电脑的模板。  |

## 基于镜像的提供方

Kubernetes、Incus、Boat 和 Railway 直接从镜像仓库运行电脑镜像。它们共用两个配置项：

| 名称                    | 默认值                                          | 作用                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | 无桌面电脑的镜像。   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | 桌面电脑的镜像。    |

如果你自己构建镜像，请把它们推送到这些提供方能拉取的镜像仓库，并设置这两项。

### Kubernetes

每台电脑一个 pod，通过 Kubernetes API 在一个命名空间中创建。在集群内部，监管程序使用自己的服务账号并通过 IP 访问 pod；在集群外部，它使用 API 服务器的 pod 代理。

| 名称                     | 默认值                         | 作用                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | （空）                         | 开启该提供方：电脑 pod 所在的命名空间。             |
| `K8S_API_URL`            | 集群内的 API 服务器       | API 服务器地址，用于监管程序在集群外运行时。   |
| `K8S_TOKEN`              | pod 的服务账号令牌 | 用于 API 服务器的 Bearer 令牌。                                    |
| `K8S_CA_FILE`            | pod 的服务账号 CA    | API 服务器的 CA 证书文件。                             |
| `K8S_IMAGE_PULL_SECRET`  | （空）                         | 电脑 pod 使用的镜像拉取密钥。                                |
| `K8S_RUNTIME_CLASS`      | （空）                         | 电脑 pod 的运行时类，例如 gVisor 或 Kata。        |

监管程序需要在该命名空间中对 pod 拥有 `create`、`get`、`list` 和 `delete` 权限，并能访问 `pods/proxy`。

### Incus

每台电脑一个容器，从 OCI 镜像仓库拉取，通过实例的 IPv4 地址访问。

| 名称                      | 默认值             | 作用                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | （空）             | 开启该提供方：Incus API 地址，例如 `https://incus.example.com:8443`。 |
| `INCUS_TOKEN`             | （空）             | Bearer 令牌。也可以使用客户端证书：                          |
| `INCUS_CLIENT_CERT_FILE`  | （空）             | 客户端证书文件。                                            |
| `INCUS_CLIENT_KEY_FILE`   | （空）             | 客户端密钥文件。                                                    |
| `INCUS_CA_FILE`           | （空）             | Incus 服务器的 CA 证书。                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | 镜像来源的镜像仓库。镜像名称中的 `ghcr.io/` 部分会被去掉。 |
| `INCUS_PROJECT`           | （空）             | Incus 项目。                                                       |

### Boat

每台电脑一个虚拟机。Boat 不运行 OCI 镜像，所以虚拟机会用 Docker 来运行电脑镜像。

| 名称                        | 默认值                         | 作用                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | （空）                         | 为监管程序开启该提供方。                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat API 地址。                                                             |
| `BOAT_SANDBOX_TYPE`         | （空）                         | Boat 沙盒类型。                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | （空）                         | 服务器端 Boat OAuth 应用的客户端 ID（开启一键“使用 Boat 登录”）。 |
| `BOAT_OAUTH_CLIENT_SECRET`  | （空）                         | 服务器端 Boat OAuth 应用的客户端密钥（保存在 API/worker 服务器上）。     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | 可选，覆盖在你的 Boat OAuth 应用中注册的重定向 URI。             |

要在 设置 → 电脑 → 沙箱提供商 中启用 **使用 Boat 登录**，请在 Boat 中创建一个 OAuth 应用（`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback`，或在 Boat 控制台的 **OAuth apps** 下创建），并在 API 和 worker 服务器上设置 `BOAT_OAUTH_CLIENT_ID` 和 `BOAT_OAUTH_CLIENT_SECRET`。Casama 只请求所需的最小范围（`account.read`、`sandbox.read`、`sandbox.create`、`sandbox.delete-own`、`exec`、`host`），并会自动刷新访问令牌。

### Railway

每台电脑一个 Railway 服务，都在同一个项目和环境中，每个端口一个 Railway 域名。

| 名称                             | 默认值                         | 作用                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | （空）                         | Railway API 令牌。与接下来的两项一起，为监管程序开启该提供方。  |
| `RAILWAY_PROJECT_ID`             | （空）                         | 电脑服务所在的项目。                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | （空）                         | 电脑服务所在的环境。                                               |
| `RAILWAY_TOKEN_KIND`             | （账号）                       | 当 `RAILWAY_TOKEN` 是项目令牌时设为 `project`。                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | （空）                         | 服务器端 Railway OAuth 应用的客户端 ID（开启“使用 Railway 登录”）。        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | （空）                         | 服务器端 Railway OAuth 应用的客户端密钥（保存在 API/worker 服务器上）。     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | 可选，覆盖在你的 Railway OAuth 应用中注册的重定向 URI。             |

要启用一键 **使用 Railway 登录**，请在 Railway 工作区设置 → **Developer → New OAuth App** 下创建一个 Web OAuth 应用，重定向 URI 设为 `https://<your-api>/oauth/railway/callback`，并设置 `RAILWAY_OAUTH_CLIENT_ID` 和 `RAILWAY_OAUTH_CLIENT_SECRET`。Casama 会自动找到所选项目及其 `production` 环境。

### DigitalOcean

| 名称                                | 默认值                             | 作用                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | （空）                             | 服务器端 DigitalOcean OAuth 应用的客户端 ID（开启“使用 DigitalOcean 登录”）。 |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | （空）                             | 服务器端 DigitalOcean OAuth 应用的客户端密钥（保存在 API/worker 服务器上）。 |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | 可选，覆盖在你的 DigitalOcean OAuth 应用中注册的重定向 URI。         |

### 托管提供方有哪些不同

- **互联网访问。**托管电脑使用提供方自己的网络，因此出站代理对私有地址段的拦截不适用。
- **实时画面** 需要 TURN 中继能从互联网访问。监管程序会把 `TURN_PUBLIC_HOST` 和 `TURN_PORT` 提供给托管电脑。
- **资源限制。**`COMPUTER_MEMORY_MB` 和 `COMPUTER_CPUS` 只适用于 Docker。托管提供方只会为设置了自己规格的电脑设定 CPU 和内存；否则使用提供方的默认值。
- **预热池** 仅适用于 Docker。
- 休眠时的归档仍然存放到监管程序的对象存储中。

## Casama Link 电脑

在 API 和 worker 上设置 `CASAMA_CLOUD_URL` 和 `CASAMA_CLOUD_KEY` 后，用 `casama-cloud` 提供方创建的电脑会在 Casama Cloud 上运行，其时长计入创建该密钥的 Casama Cloud 工作区。密钥需要 `computers` 范围；为远程访问而通过关联创建的密钥没有这个范围。这些电脑不支持实时画面和终端。请看[云电脑与额度](/self-hosting/casama-link-cloud)和[配置](/self-hosting/configuration#casama-link)。

## 镜像

Casama 有两个电脑镜像，都由 `infra/images/computer/` 构建：

| 镜像                       | 内容                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04、`computerd`、shell 工具、git、Node.js 24、Python 3、Chromium、agent-browser、LibreOffice、pandoc、Poppler、qpdf 和 Tesseract |
| `computer-desktop`          | 无桌面镜像的全部内容，再加上 X 服务器、窗口管理器、无障碍工具、文本编辑器，以及用于实时画面的 Neko WebRTC 推流程序 |

每个版本都会在 `images.env` 中固定这两个镜像，它们由公开源代码构建。使用安装程序选项 `--with-desktop` 获取桌面镜像。

从公开仓库自行构建：

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

两个镜像都可以在 x86-64 和 ARM64 上构建。`computerd` 监听 7070 端口；无桌面镜像用 `CMD ["computerd"]` 启动它，桌面镜像则用 `desktop-start`。设置 `COMPUTER_IMAGE_HEADLESS` 和 `COMPUTER_IMAGE_DESKTOP` 即可使用它们。

更新会带来新镜像。电脑会在下次休眠并唤醒时使用新镜像。对于托管提供方，也请重新构建你的模板、快照或镜像仓库中的镜像。

## 出站代理

`egress` 服务是 Docker 电脑访问互联网的唯一通道。它是一个 HTTP 正向代理（支持普通请求和 `CONNECT`）：

- 每台电脑都用自己的凭证进行身份验证，因此代理知道每个连接来自哪台电脑。
- 它会自行解析主机名，只要任何地址是私有、环回、链路本地（云元数据）、CGNAT、组播或保留地址（包括 IPv4 映射的 IPv6），就会拒绝。然后它会连接到自己检查过的那个地址，从而防御 DNS 重绑定。
- 非 HTTP 流量（例如 SSH）没有出口。
- 在 `egress` 服务上设置 `EGRESS_BLOCKED_CIDRS` 可以额外拦截更多地址段。
- `EGRESS_ABUSE=on` 还会拒绝外发邮件端口和挖矿流量，并上报。自托管服务器上默认关闭。

电脑无法通过代理访问你的局域网。`OUTBOUND_ALLOW_CIDRS` 允许的是 API 和 worker 访问局域网服务，而不是电脑。

## 用于实时画面的 TURN

实时画面通过 `turn` 服务（coturn）以 WebRTC 推送桌面电脑的屏幕。观看者始终经过中继；媒体的流向是 观看者 ↔ 中继 ↔ 电脑，所以电脑永远无法从外部直接访问。中继会拒绝除它自己以外的所有对端地址，因此不能被用来访问其他主机。

1. 获取桌面镜像（`./install.sh --with-desktop`）。
2. 在服务器上开放 3478 端口（UDP 和 TCP）。Compose 会同时发布这两个。
3. 确保 `TURN_PUBLIC_HOST` 是观看者能解析到该服务器的名称。安装程序会把它设为你的域名，使用 `--local` 时则设为 `localhost`。

推流程序在第一位观看者进入时启动，在最后一位离开 60 秒后停止（监管程序上的 `STREAM_IDLE_STOP_MS`）。凭证有效期很短，由 `TURN_SECRET` 派生。自带的中继不提供 TLS（5349 端口上的 `turns:`），所以在屏蔽 UDP 和 3478 端口的网络中，观看者无法连接。

开启 Casama Link 远程访问后，不在服务器本机上的观看者无法访问这个中继。他们会改为获得 Casama Cloud 中继的凭证，而 `turn` 容器会额外转发一个端口（3479，不对外发布）到该中继，让机器人的电脑无需其他出口就能访问它。请看[离开电脑时的实时画面](/self-hosting/remote-access#live-view-away-from-the-computer)。

## 资源限制

| 限制项              | Docker 默认值                    | 设置方式                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| 内存             | 2048 MB（swap 上限相同）     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS`（需加到 Compose 中）          |
| 空闲时的 CPU    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| 进程数          | 512                               | 固定                                        |
| `/tmp`             | 1 GB 内存                    | 固定                                        |
| 共享内存      | 512 MB                            | 固定                                        |
| 休眠前的空闲时间  | 5 分钟                         | 固定                                        |

主文件夹存放在每台电脑各自的 Docker 卷上，本身没有大小限制；请留意主机的磁盘用量。团队电脑只有一个屏幕，所以由工作区管理员在团队电脑的菜单中设置同时能有多少个机器人使用桌面工具（**同时使用桌面的人数**）。

## 相关内容

- [电脑](/guide/computers)
- [云电脑与额度](/self-hosting/casama-link-cloud)
- [伴侣程序](/guide/companion)
- [配置](/self-hosting/configuration)
- [运维](/self-hosting/operations)
- [故障排查](/self-hosting/troubleshooting)
