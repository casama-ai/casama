# 故障排查

运行自己的 Casama 服务器时可能遇到的问题，每一条都按症状、原因和解决方法列出。大多数都从同样的两条命令开始：

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

实例所有者也可以在 设置 → 管理控制台 中查看每个服务的健康状况。

## 许可证

### “license_required”

**原因：**服务器还没有许可证，因此处于设置模式。

**解决方法：**在连接到该服务器的 App 中用你的 Casama 账号登录以获取个人版许可证，或输入商业版密钥。在服务器上，运行 `casama selfhost license personal` 获取个人版许可证。请看[许可证](/self-hosting/licenses)。

### “license_expired”

**原因：**许可证已过期超过 14 天，因此新的机器人运行会停止。你的数据仍然在，可以读取、导出和备份。

**解决方法：**确保服务器能访问 `api.casama.ai`，让个人版或试用版密钥可以续期，或者输入新的密钥。

### “license_seats”

**原因：**添加更多成员需要更多席位。个人版许可证只有一名成员。

**解决方法：**获取一个席位足够的[商业版许可证](/self-hosting/licenses#business)，或者移除一名成员。

### 许可证不再续期

**原因：**服务器无法访问 `api.casama.ai`，或者许可证已经转移：你在另一台电脑上登录获取了个人版许可证。

**解决方法：**检查出站 HTTPS。要重新使用这台服务器，请在它上面获取个人版许可证；许可证会转移回来。

## 安装

### “Docker is not running (or this user cannot use it)”

**原因：**Docker 守护进程没有运行，或者你的用户无权使用它。

**解决方法：**启动 Docker（`sudo systemctl start docker`，或打开 Docker Desktop）。在 Linux 上，把你的用户加入 `docker` 组（`sudo usermod -aG docker $USER`），注销并重新登录，然后运行 `docker info` 检查。

**在 Mac App 的引导设置中**（在这台 Mac 上设置 Casama），Docker 这一步会一直等到 `docker info` 有响应。如果等待超过一分钟：

- 在菜单栏中找到 Docker 的小鲸鱼图标。小鲸鱼停止动弹时，Docker 就准备好了。
- 如果 Docker 弹出窗口要求你接受条款，请先完成那一步。登录 Docker 是可选的。
- 在终端中运行 `docker info`。如果它打印出服务器版本，就在 App 中按 **重新检查**。如果打印出错误，请从菜单中退出 Docker，再重新打开，然后等待小鲸鱼。
- OrbStack 和 Colima 也可以：启动它们，并确保 `docker info` 有响应。

### “Docker Compose v2 is needed”

**原因：**只安装了旧版 `docker-compose`（v1），或者根本没有安装 Compose。

**解决方法：**安装 Docker Compose 插件，让 `docker compose version` 可以运行，然后重新运行安装程序。

### “Couldn't pull the images”

**原因：**无法联网，或者镜像仓库对匿名拉取进行了限速。Supabase 的镜像来自 `public.ecr.aws`，它同时只允许少量匿名拉取。安装程序已经一次只拉取两个，并会重试五次。

**解决方法：**等几分钟，再重新运行安装。已经下载完成的镜像会保留。

### “Warning: less than 8 GB of memory”

**原因：**机器的内存少于 Casama 运行几台电脑所需的量。

**解决方法：**安装会继续，但电脑可能无法启动。请使用更大的机器、调低 `COMPUTER_MEMORY_MB`，或者在其他地方运行电脑（请看[电脑提供商](/self-hosting/computers)）。

### “The API did not become ready”

**原因：**服务栈中有某个服务未能在三分钟内启动。常见原因：`migrate` 服务、Supabase Auth，或 API 因错误的配置项而崩溃。

**解决方法：**

1. 查看哪些服务停止了：`casama selfhost status`。
2. 阅读它们的日志：`casama selfhost logs migrate api auth`。
3. 如果 `api` 的日志中出现 `Invalid environment: <NAME>: ...`，请在 `.env` 中修正该配置项，然后运行 `casama selfhost up`。
4. 如果 `migrate` 的日志中出现 `Auth/Realtime schemas did not appear`，请看下一条。

### 迁移等待后失败，提示“Auth/Realtime schemas did not appear”

**原因：**`migrate` 会在执行 Casama 的迁移之前，最多等待四分钟让 Supabase Auth 和 Realtime 创建它们的数据库 schema。如果 Auth 或 Realtime 一直崩溃，这些 schema 就永远不会出现。

**解决方法：**阅读 `casama selfhost logs auth realtime` 并修复其中报告的问题（下一条介绍了最常见的情况）。然后运行 `casama selfhost up`；`migrate` 会再次运行，只执行尚未执行过的迁移（记录在 `public.casama_migrations` 中）。

### Supabase Auth 无法启动

**症状：**`auth` 反复重启；登录时出现网关错误。

**原因：**通常是以下之一：

- `SIGNUP_HOOK_URI` 是一个纯 `http://` 地址。Supabase Auth 只接受 `https://` 钩子 URL（纯 http 仅限 localhost 和 `host.docker.internal`），否则会拒绝启动，即使钩子已关闭也一样。
- `SAML_PRIVATE_KEY` 是 PKCS#8 格式。Auth 需要 PKCS#1。2026 年 11 月之前的安装程序写入的是 PKCS#8。

**解决方法：**重新运行 `./install.sh`：它会转换 SAML 密钥，`.env` 的其他部分保持不变。把 `SIGNUP_HOOK_URI` 设为空（安装程序会填写）或 `https://<your domain>/hooks/auth/before-user-created`。然后运行 `casama selfhost up`。

### 我用 `--domain` 重新运行了安装程序，但地址没有变

**原因：**`.env` 已存在时，安装程序会保留它。`--domain`、`--local` 和 `--http-port` 只在首次运行时生效。

**解决方法：**自己在 `.env` 中编辑地址相关的配置项。请看[核心与网址](/self-hosting/configuration#core-and-urls)。

### Caddy 无法获取证书

**症状：**浏览器显示 TLS 错误；`casama selfhost logs caddy` 显示 ACME 错误。

**原因：**域名还没有指向该服务器，或者 80 和 443 端口无法从互联网访问。

**解决方法：**检查 DNS 记录（`dig +short casama.example.com`）和防火墙，然后运行 `docker compose --env-file .env --env-file images.env restart caddy`。如果位于另一个终止 TLS 的代理之后，请设置 `CASAMA_SITE=:80`（请看[位于另一个代理之后](/self-hosting/configuration#behind-another-proxy)）。

## 健康检查

### 根页面显示“Casama is running”，但 App 无法登录

**原因：**这条提示表示 Caddy 已运行，但没有安装 Web App；它只会响应根页面。其他路径会显示真实状态。

**解决方法：**直接检查 API：

```sh
curl -i https://casama.example.com/readyz
```

返回 `200` 和 `"status":"ok"` 表示 API 和数据库都正常。返回 `503` 和 `"degraded"` 表示 API 无法访问数据库：请检查 `casama selfhost logs db api`。返回 `502` 和“Casama isn't ready yet”表示 Caddy 无法访问该服务。

## 登录与邮件

### 确认邮件和登录邮件一直收不到

**原因：**Supabase Auth 只通过 SMTP 发送邮件，而新服务器没有配置 SMTP。新账号会自动确认（`EMAIL_AUTOCONFIRM=true`），所以密码可以使用，但通过邮件发送的登录链接、代码和密码重置都不行。

**解决方法：**设置 `SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS` 和 `SMTP_ADMIN_EMAIL`（请看[邮件](/self-hosting/configuration#email)），然后运行 `casama selfhost up`。投递问题请在 `casama selfhost logs auth` 中查看。

### 邮件中的链接打开了一个不存在的页面

**原因：**较旧的 compose 文件把 Auth 的链接生成为 `<address>/verify`，但 Auth 是在 `/auth/v1` 下提供服务的。或者，链接落在了 API 的地址上，而你期望的是 Web App。

**解决方法：**更新：自带的 compose 文件现在会把链接发送到 `<address>/auth/v1/verify`。要让大家打开链接后进入你的 Web App，请把 `AUTH_SITE_URL` 设为它的地址（请看[邮件](/self-hosting/configuration#email)），然后运行 `casama selfhost up`。

### 邀请显示的是代码，而不是发送邮件

**原因：**既没有设置 SMTP（`SMTP_HOST`），也没有设置 Resend（`RESEND_API_KEY`），所以 Casama 无法发送邮件。

**解决方法：**把代码分享给对方，或者设置 SMTP 配置项（或 `RESEND_API_KEY`）和 `EMAIL_FROM`，然后重启。

### 所有注册都被拒绝，提示“limited to approved email addresses”

**原因：**`SIGNUP_ALLOWED_EMAILS` 不包含该邮箱或其域名。如果完全没有人能注册，说明 `AUTH_HOOK_SECRET` 缺失，或者 Auth 和 API 中的值不一致；没有有效的密钥，白名单会拒绝所有人。

**解决方法：**检查列表，并确认已设置 `SIGNUP_HOOK_ENABLED=true` 和 `AUTH_HOOK_SECRET=v1,whsec_...`，然后运行 `casama selfhost up`。

### 没有人能使用管理控制台

**原因：**除非设置了 `INSTANCE_ADMIN_EMAILS`，否则实例所有者是第一个账号。如果设置了它，只有这些邮箱是所有者。

**解决方法：**设置 `INSTANCE_ADMIN_EMAILS=you@example.com`，然后运行 `casama selfhost up`。

## App 无法访问服务器

### App 或 CLI 中出现“Can't connect”

**原因：**App 或 CLI 指向了错误的地址，或者该设备无法访问服务器。`--local` 服务器只在运行它的机器上响应；要从网络中的其他设备访问，请用 `--lan` 安装（请看[从局域网访问](/self-hosting/server#reach-it-from-your-local-network-lan)）。

**解决方法：**

1. 在 App 中，轻点 **更多选项** → **服务器** 标签（或 **使用其他服务器**），检查地址，包括 `https://`。
2. 在 CLI 中，检查 `casama config`，并用 `casama config --api-url <address>` 设置。
3. 在该设备上，用浏览器打开 `<address>/healthz`。它应该返回 `{"status":"ok"}`。

### 另一个域名上的 Web App 出现 CORS 错误

**原因：**在生产环境中，API 只允许来自其公开地址和 `CORS_ORIGINS` 中来源的浏览器调用。

**解决方法：**加上 Web App 的来源，例如 `CORS_ORIGINS=https://app.example.com`，然后运行 `casama selfhost up`。原生 App 和 CLI 不需要这一步。

### 指向机器人页面的链接指向了 `localhost:8790`

**原因：**“页面”从独立的来源提供服务，而 `CASAMA_PAGES_URL` 默认为 `http://localhost:8790`。

**解决方法：**用 `CASAMA_PAGES_SITE` 和 `CASAMA_PAGES_URL` 为“页面”设置独立的域名（请看[核心与网址](/self-hosting/configuration#core-and-urls)）。

### OAuth 连接、托管 MCP 或智能体间调用返回 502 或 Web App

**原因：**Caddy 只会把安装文件夹中 `Caddyfile` 的 `@api` 匹配器里的路径转发给 API；其他一切都发往 Web App。较旧的 Caddyfile 漏掉了 `/oauth/*`（应用连接的重定向目标）、`/mcp`、`/a2a/*`、`/links/*`、`/link/*` 和 `/telephony/*` 中的一部分。

**解决方法：**更新（`casama selfhost update`），或者自己把缺少的路径加到 `@api` 匹配器中，例如 `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`。然后重启 Caddy：`docker compose --env-file .env --env-file images.env restart caddy`。

### 在隧道后面时，未登录的请求收到“rate_limited”

**原因：**在同一台机器上的隧道（例如 Cloudflare Tunnel）后面时，每个请求都从隧道的地址到达 Caddy，所以所有未登录的调用方共用同一个速率限制。

**解决方法：**把 `TRUSTED_CLIENT_IP_HEADER` 设为携带调用方真实地址的请求头（Cloudflare 为 `cf-connecting-ip`），然后运行 `casama selfhost up`。

## 电脑

### 机器人说自己没有电脑

**原因：**API 或 worker 无法访问监管程序，或者监管程序没有配置。管理控制台显示“沙盒监管程序：未配置”或运行不正常。

**解决方法：**检查 `casama selfhost logs supervisor`。没有 `SUPERVISOR_TOKEN`（16 个字符以上）、`COMPUTER_TOKEN_SECRET` 和 `EGRESS_CONTROL_TOKEN` 时，监管程序会拒绝启动；重新运行 `./install.sh` 即可补上缺失的自动生成配置项。如果日志中出现 `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`，请添加该提供方的配置项，或删除 `DEFAULT_PROVIDER`。

### 电脑无法启动

**原因：**常见原因：

- 缺少电脑镜像。安装时会拉取无桌面镜像；桌面镜像只在使用 `--with-desktop` 时拉取。
- 设置了 `SANDBOX_RUNTIME=runsc`，但 gVisor 没有安装或没有注册到 Docker。
- 主机的内存或磁盘不足。

**解决方法：**

1. 检查镜像：`docker images | grep computer-`。用 `./install.sh --with-desktop` 获取桌面镜像。
2. 检查 `docker info | grep -i runsc`。如果没有，请设置 `SANDBOX_RUNTIME=`（留空）并运行 `casama selfhost up`，或者安装 gVisor。
3. 检查 `free -h` 和 `df -h`，以及监管程序的日志。

### “无法连接到电脑”

**原因：**当 API 无法访问某台电脑时（例如电脑正在停止、重启或唤醒，或者监管程序已停止），会返回 `503` 和 `computer_unavailable`。如果是桌面 App 未连接的个人电脑，则改为返回 `409` 和 `device_offline`。

**解决方法：**稍等片刻再试。如果一直出现，请检查 `casama selfhost logs supervisor` 和 `docker ps --filter name=casama-c-`。

### 电脑无法访问某个网站

**原因：**出站代理会拦截私有、环回、链路本地、CGNAT 和保留地址，以及 `EGRESS_BLOCKED_CIDRS` 中的任何地址。非 HTTP 流量（例如 SSH）没有出口。

**解决方法：**检查 `casama selfhost logs egress`，它会记录每个被拒绝的连接。按照设计，电脑无法访问你局域网上的服务；`OUTBOUND_ALLOW_CIDRS` 只适用于 API 和 worker。

### 机器人无法访问我网络中的 Ollama 或其他服务

**原因：**除非你允许，服务器的出站调用会拦截私有地址。在 Linux 上，`host.docker.internal` 默认无法在容器内解析。

**解决方法：**把 `OUTBOUND_ALLOW_CIDRS` 设为该网络（例如 `192.168.1.0/24`），运行 `casama selfhost up`，并在凭证的 base URL 中使用主机的局域网地址。

### 插件的服务器无法在电脑上启动

**症状：**安装带有本地（stdio）服务器的插件失败，或者它的工具一直没有出现。

**原因：**插件服务器在机器人的电脑内运行，由 `computerd` 启动。仍在使用更新前镜像的电脑带有较旧的 `computerd`，无法运行它们。用旧镜像构建的托管模板和快照也有同样的问题。

**解决方法：**运行 `casama selfhost update`，让电脑镜像与你的服务器一致，然后让电脑休眠再唤醒，或在 App 中重启它。对于托管提供方，请用新镜像重新构建你的模板或快照。

### 许多旧的电脑容器仍在运行

**原因：**监管程序在 Compose 之外创建电脑，所以 `casama selfhost down` 不会停止它们。worker 会在电脑空闲 5 分钟后停止它们，但前提是 worker 在运行。

**解决方法：**用 `casama selfhost up` 重新启动服务栈。查看这些容器：`docker ps --filter name=casama-c-`。

## 实时画面

### 实时画面一直停在“连接中”

**原因：**观看者只能通过 3478 端口上的 TURN 中继访问电脑的屏幕。通常是被防火墙拦截了，或者 `TURN_PUBLIC_HOST` 指定的主机观看者无法访问（例如服务器上的 `localhost`）。

**解决方法：**

1. 在服务器的防火墙和任何云安全组中开放 3478（UDP 和 TCP）。
2. 检查 `.env` 中的 `TURN_PUBLIC_HOST` 能否从观看者的设备解析到该服务器。
3. 检查管理控制台中的“实时画面中继”一行，以及 `casama selfhost logs turn`。
4. 确保电脑使用的是桌面镜像。

同时屏蔽 UDP 和 3478 端口的网络无法使用实时画面：自带的中继不在 5349 上提供 TLS。对于托管提供方，中继必须能从互联网访问。

### 在外面时，实时画面只显示截图

**原因：**服务器在你自己的电脑上，而你是通过它的 Casama Link 地址访问的。服务器的中继位于你的路由器之后，所以在外面观看实时视频需要经过 Casama Cloud 的中继，这包含在 Plus 及以上方案中。没有它时，你大约每秒看到一次屏幕画面。

**解决方法：**

1. 运行 `casama selfhost remote status`，或打开 **设置 → Casama Link**。它会说明是否包含离开电脑时的实时画面。
2. 如果已包含但你仍然只看到截图，请重启一次服务栈（`casama selfhost up`），让 `turn` 容器开始转发到中继，并在 `casama selfhost logs turn` 中查找“forwarding port 3479”。
3. 已经在推流的机器人电脑，会在第一次有人从外面观看时带着中继重启。关闭实时画面，然后重新打开。

## 远程访问（Casama Link）

先运行：

```sh
casama selfhost remote status
```

它会从远端往回检查手机请求经过的路径：Casama Cloud 中你服务器的记录、你电脑上的 `connector`，以及外界看到的地址。App 中的 Casama Link 页面也会显示同样的信息，并提供 **重新检查**。

### “Create your account on this server first”

**原因：**远程访问会关闭注册，而在有账号之前，第一个注册的人会拥有这台服务器。

**解决方法：**在这台电脑上打开 App，在你的服务器上注册，然后再开启远程访问。

### “The server isn't running”

**原因：**`remote on` 会先在服务器的数据库中检查账号，而服务栈没有运行。

**解决方法：**运行 `casama selfhost up`，然后再试一次。

### “This server already has a public address”

**原因：**服务器的 `CASAMA_PUBLIC_URL` 是一个不指向本机的 `https://` 地址：一个域名，或你自己的隧道。Casama Link 的地址是给没有公开地址的服务器用的。

**解决方法：**访问方面无需任何操作。如果想让商店版 App 收到通知，请运行 `casama selfhost remote link`。

### “This Casama Cloud does not give out addresses”

**原因：**服务器关联的 Casama Cloud（`CASAMA_CLOUD_URL`、`--cloud` 或 `https://api.casama.ai`）没有运行 Casama Link 的地址服务。

**解决方法：**检查你传入的地址。你自己运行的 Casama Cloud 需要[只有 Casama Cloud 使用的配置项](/self-hosting/configuration#settings-only-casama-cloud-uses)中列出的 `CASAMA_LINK_*` 配置项。

### “This server's Casama Cloud key can't hold an address”

**原因：**`CASAMA_CLOUD_KEY` 是在 Casama Cloud 的“账单”页面中创建的、用于云电脑和额度的密钥。它没有 `remote_access` 范围。

**解决方法：**运行 `casama selfhost remote on --relink` 获取关联密钥。这会替换旧密钥，所以如果还想继续使用云电脑和额度，请使用一个带全部四个范围的密钥。请看[每台服务器一个密钥](/self-hosting/casama-link-cloud#_2-configure-your-server)。

### “That code ran out before it was approved”

**原因：**关联代码的有效期为 15 分钟。

**解决方法：**重新运行命令（或再次选择 **在手机上使用**），然后批准新的代码。只有 Casama Cloud 工作区的所有者或管理员才能批准。

### “Your plan connects 1 server”

**原因：**该 Casama Cloud 工作区已关联的服务器数已达到其方案的上限。

**解决方法：**在该工作区中移除一台不再使用的服务器（**设置 → 账单**，然后 **按服务器计费、Casama Link 服务器与密钥**，再到 **已关联的服务器**），或者用 `casama selfhost remote on --relink` 把这台服务器关联到另一个工作区。

### connector 未连接

**症状：**显示“The address is set up, but this server's connector hasn't reached it yet”，或者 App 提示“当前网络阻止了连接。”

**原因：**`connector` 容器通过出站 7844 端口（TCP 和 UDP）连接 Cloudflare。VPN、公司网络或严格的防火墙经常会拦截它。

**解决方法：**

1. `casama selfhost logs connector` 会显示它尝试了什么。
2. 关闭 VPN，或允许出站 7844 端口，然后等一分钟。
3. 如果日志显示它在等待隧道密钥，请在 `casama selfhost logs api` 中查找 `casama link:` 开头的行。API 会在启动时从 Casama Cloud 获取密钥，并每小时报到一次。

### “The connector isn't running”

**原因：**`connector` 容器不存在，通常是因为启动服务栈时没有带上 `link` profile。

**解决方法：**用 `casama selfhost up` 启动它（远程访问开启时它会自动加上该 profile），或重新运行 `./install.sh`。如果使用普通 Compose，请加上 `--profile link`。

### connector 已连接，但地址没有响应

**原因：**新地址可能需要一分钟才能生效。之后如果还不行，通常是 Caddy 或 API 没有运行。

**解决方法：**运行 `casama selfhost status`，然后 `casama selfhost logs caddy api`。

### “This server's address changed”

**原因：**Casama Cloud 给服务器分配的地址与其 `.env` 中的不同。服务器不会为一个登录链接和 webhook 都不使用的地址运行隧道。

**解决方法：**重新运行 `casama selfhost remote on`，让服务栈用新地址完成设置。

### 手机提示“你的服务器已离线”或“无法连接你的 Casama 服务器”

**原因：**“你的服务器已离线”表示 Cloudflare 有响应，但地址背后的电脑没有响应：电脑处于睡眠、关机或没有联网，或者服务栈已停止。“无法连接你的 Casama 服务器”表示完全没有任何响应，通常是因为手机本身没有联网。

**解决方法：**唤醒电脑并检查 `casama selfhost status`。App 每 10 秒会重新检查一次，并自动重新连接。在 Mac 上，请在 Casama Link 页面上开启 **接通电源时让这台 Mac 保持唤醒**。

### 开启后，电脑上的 App 把我登出了

**原因：**服务器本机上的 App 应该继续使用本地地址。这需要 `.env` 中有 `CASAMA_LOCAL_URL`，而它由 `casama selfhost remote on` 设置。

**解决方法：**检查是否设置了 `CASAMA_LOCAL_URL`（例如 `http://localhost:8080`），以及 App 使用的服务器是这个地址，而不是公开地址。

### 手机收不到通知

**原因：**只有已关联的服务器才能把通知送达商店版 App，而且前提是服务器没有自己的 Firebase 密钥：来自其他 Firebase 项目的 `FCM_SERVICE_ACCOUNT` 无法送达它们。如果 Casama Cloud 拒绝了某台服务器的密钥，该服务器会停止通过它发送，直到服务器重启。

**解决方法：**查看 Casama Link 页面：如果那里提供 **私密通知**，说明通知是经由 Casama Cloud 发送的。如果 `FCM_SERVICE_ACCOUNT` 中是其他项目的密钥，请清空它，运行 `casama selfhost up`，并在 `casama selfhost logs worker` 中查找 `push relay` 开头的行。

### 远程访问被 Casama Cloud 关闭了

**原因：**服务器已从它的工作区中移除、它的密钥已被撤销，或者地址在被举报后已被暂停。

**解决方法：**`casama selfhost remote status` 会说明是哪一种。已移除或已撤销：运行 `casama selfhost remote on --relink`。已暂停：请写信至 `security@casama.ai`。

## 备份与恢复

### “age is not installed”

**解决方法：**在运行备份或恢复的机器上安装 age（`apt install age` 或 `brew install age`）。

### “This backup is encrypted; pass --identity with your age key file”

**解决方法：**运行 `casama selfhost restore <folder> --identity backup.key`，使用与备份加密时某个接收方匹配的私钥。如果提示“age could not decrypt ... (wrong identity?)”，说明密钥不匹配。

### 恢复期间 `pg_restore` 打印出许多警告

**原因：**Supabase 拥有某些数据库对象，`pg_restore --clean` 无法删除或重新创建它们。

**解决方法：**无需处理：数据已经恢复。服务栈重新运行后，登录一下即可确认。

### 在新机器上恢复后，登录或加密内容出错

**原因：**`restore` 不会恢复 `.env`。新的安装生成了新的密钥，所以令牌、JWT 密钥或 `CONTENT_ENCRYPTION_KEY` 与数据不再匹配。

**解决方法：**把备份中的 `env` 文件放到 `.env`，运行 `./install.sh`（它会保留该文件），然后再恢复一次。请看[恢复](/self-hosting/operations#restore)。

### 恢复后资料库的文件不见了

**原因：**`casama selfhost backup` 不会归档 `library` 卷，`restore` 也不会解压定时备份容器生成的 `library.tar.gz`。

**解决方法：**自己把 `library.tar.gz` 解压到 `library` 卷中，例如用一个挂载了该卷的一次性容器。请看[备份你的服务器](/self-hosting/operations#back-up-your-server)。

### “No install.sh in ...”

**原因：**`casama selfhost` 命令需要你的安装文件夹。它们依次查找 `--dir`、`CASAMA_SELFHOST_DIR`，然后是当前目录。

**解决方法：**传入 `--dir /path/to/casama`，或设置 `CASAMA_SELFHOST_DIR`。

## 相关内容

- [自托管](/self-hosting/)
- [配置](/self-hosting/configuration)
- [运维](/self-hosting/operations)
- [电脑提供方](/self-hosting/computers)
- [常见问题](/faq)
