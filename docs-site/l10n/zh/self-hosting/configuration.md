# 配置

Compose 安装的所有配置项都在一个文件里：`.env`。安装程序会在首次运行时写入它，包括生成的密钥和一些默认值。本页按主题列出你能在其中设置的每一项，以及它的默认值和作用。

旁边的 `images.env` 固定了你所运行版本的镜像；安装程序和更新会写入它。Compose 为你设置的配置项请看[数据库与认证](#database-and-auth)。

## 修改配置项

1. 编辑 `.env`。每行一个 `NAME=value`。空值视为未设置。
2. 应用修改：

   ```sh
   casama selfhost up
   ```

   或者不用 CLI：

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose 会重新创建配置有变化的每个服务。所有 Casama 服务只在启动时读取配置，所以每次修改都需要这一步。`docker compose restart` 不够：它会用旧配置重启容器。

::: tip 可选 profile
`casama selfhost up` 不会指定任何 Compose profile，只有在开启远程访问时会加上 `link`。如果你修改了监控、搜索、页面 PDF 或备份相关的配置项，请加上对应的 profile：`docker compose ... --profile monitoring up -d`。Docker Compose 也会从 env 文件读取 `COMPOSE_PROFILES`，所以在 `.env` 中写 `COMPOSE_PROFILES=monitoring,web` 就能让每条命令都启用它们。如果你安装时用了 `--backups`，重新运行 `./install.sh` 会自动加上 `backup` profile。
:::

有些配置项服务器会读取，但自带的 compose 文件不会传入。它们列在[高级设置](#advanced-settings)中，并说明了添加方法。

## 核心与网址

| 名称                     | 默认值                         | 作用                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | 由安装程序设置            | Caddy 提供服务的地址：一个域名（`casama.example.com`，自动 HTTPS）或 `:80`（纯 HTTP，用于 `--local` 或位于另一个代理之后）。      |
| `CASAMA_PUBLIC_URL`      | 由安装程序设置            | 公开地址，例如 `https://casama.example.com`。用作 API、App 和 Supabase 的地址，以及 Auth 重定向。       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Web App 的地址，当它在独立主机上提供服务时设置（例如 `https://app.example.com`）。除非设置了 `CASAMA_OPEN_URL`，邮件和邀请中的链接都会指向这里。 |
| `CASAMA_OPEN_URL`        | （空）                         | 一个页面，会在已安装的 App 中打开链接，否则在 Web App 中打开（Casama Cloud 使用 `https://casama.ai/open`）。留空：链接指向 Web App。 |
| `HTTP_PORT`              | `80`                            | Caddy 监听 HTTP 的主机端口。                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Caddy 监听 HTTPS 的主机端口。                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Caddy 提供“页面”服务的地址：独立域名（`pages.example.com`，自动 HTTPS）或一个端口。                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | “页面”的公开地址，用于指向机器人页面的链接。请设置为与 `CASAMA_PAGES_SITE` 一致。                                        |
| `PAGES_PORT`             | `8790`                          | Caddy 为“页面”发布的主机端口。                                                                                                  |
| `CORS_ORIGINS`           | （空）                         | 额外允许从浏览器调用 API 的 Web 来源，以逗号分隔。公开地址始终允许。                       |
| `CHROME_EXTENSION_IDS`   | Casama for Chrome 的 ID         | 允许从 Chrome 或 Edge 调用 API 的扩展程序 ID，以逗号分隔。默认值允许 Casama for Chrome。加上一个 ID 即可允许你自己构建的版本。 |
| `FIREFOX_EXTENSIONS`     | `true`                          | 允许 Casama for Firefox 调用 API。Firefox 会给每次安装分配各自的地址，所以无法按 ID 列出；设为 `false` 则禁止它。 |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | API 和 webhook 每分钟的请求数上限，按已登录用户计，否则按 IP 地址计。Casama Link 端点的上限是它的十倍。 |
| `UPDATE_CHECK_URL`       | （空：不检查更新）       | 管理控制台检查新版本的地址，格式与 GitHub 的 latest-release API 相同。                                         |
| `CASAMA_IMAGE_SERVER` 及其他 `CASAMA_IMAGE_*` | 来自发布版本，位于 `images.env` | 每个服务运行的确切镜像，按 digest 固定。更新时会改写它们。 |
| `CASAMA_ENGINE_VERSION`  | 来自发布版本，位于 `images.env` | 你运行的引擎版本。                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | API 停止时，等待正在处理的请求完成的时长，之后才退出。                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | 部署时先启动新的 API 再交接（SIGUSR2），旧 API 继续承载语音通话和电话的时长。              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | worker 停止时，等待每个机器人完成当前步骤的时长；运行会在下一个 worker 上继续。                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Caddy 的 HTTP、HTTPS 和“页面”端口监听的地址。`--behind-proxy` 和 `--local` 设为 `127.0.0.1`；`--lan` 设为 `0.0.0.0`。                              |
| `TRUSTED_CLIENT_IP_HEADER` | （空：`X-Forwarded-For`）    | 由你的边缘代理设置、包含调用方地址的请求头，用于未登录请求的速率限制。在 Cloudflare 后面时，设为 `cf-connecting-ip`。      |
| `AUTH_RATE_LIMIT_HEADER` | （空：Auth 的默认值）         | 作用相同，用于 Supabase Auth 按调用方计算的登录限制。在 Cloudflare 后面时，设为 `cf-connecting-ip`。                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | 固定容器名称以及机器人电脑的容器、网络和卷的前缀。要在一台机器上运行两套服务，请修改它。 |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | 登录二维码打开的页面，它会把代码交给 App。代码放在 `#` 之后，所以该页面永远收不到它。           |

**页面使用独立域名。**机器人的网页从一个单独的来源提供，这样页面中的脚本永远不会与 Casama 共用同一来源。在公开服务器上，请为它们设置一个独立的名称：

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

把该名称的 DNS 指向服务器；Caddy 会自动获取证书。

**安装后更改地址。**重新运行安装程序不会更改地址。请一起修改以下各项，然后运行 `casama selfhost up`：

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### 位于另一个代理之后

如果由负载均衡器或另一个反向代理终止 TLS：

1. 设置 `CASAMA_SITE=:80`，让 Caddy 提供纯 HTTP 服务。`./install.sh --behind-proxy --domain <name>` 会帮你完成这一步。
2. 让 `CASAMA_PUBLIC_URL` 保持为公开的 `https://` 地址。
3. 把你的代理路由到 Caddy 的 HTTP 端口（`HTTP_PORT`），包括 WebSocket 升级。
4. 设置 `HTTP_BIND=127.0.0.1`（使用 `--behind-proxy` 时安装程序会自动设置）。Docker 发布的端口会绕过主机防火墙，所以 `0.0.0.0` 会让任何能访问服务器 IP 的人都能用纯 HTTP 访问。
5. 让 3478 端口（UDP 和 TCP）可以被直接访问，以支持实时画面，并把 `TURN_PUBLIC_HOST`（`--turn-host`）设为一个仅通过 DNS 指向服务器、不经过 HTTP 代理的名称。媒体流量留在 coturn 内部，所以无需开放中继端口范围 49160–49260。
6. 如果代理是同一台机器上的隧道（例如 Cloudflare Tunnel），每个请求都会从隧道自己的地址到达 Caddy。请把 `TRUSTED_CLIENT_IP_HEADER` 设为携带真实地址的请求头（Cloudflare 为 `cf-connecting-ip`），否则所有未登录的调用方会共用同一个速率限制。

## 许可证

| 名称 | 默认值 | 作用 |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | 自托管 compose 文件中为 `on` | 开启许可证检查。 |
| `CASAMA_INSTANCE_ID` | 自动生成 | 这台服务器的随机 ID。安装程序只写入一次；请保留它。你的许可证与它绑定。 |
| `CASAMA_LICENSE_KEY` | （空） | 许可证密钥。桌面 App 会把你的个人密钥写在这里。之后在 App 中或用 `casama selfhost license` 设置的密钥会存放在数据库中，如果更新则以它为准。 |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | 服务器续订许可证的地址。 |

请看[许可证](/self-hosting/licenses)。

## 自动生成的密钥

安装程序会在首次运行时生成这些密钥。除非表格中说明可以安全修改，否则不要在运行中的服务器上编辑它们：其中有几个已写入数据库，或彼此相互依赖。

| 名称                     | 是什么                                                                     | 可以安全修改吗？                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Postgres 和 Supabase 服务角色的密码                           | 否。Postgres 会一直使用首次启动时的密码。              |
| `WORKER_DB_PASSWORD`     | `casama_worker` 的密码，这是 worker 的最小权限数据库角色       | 是。`migrate` 服务每次启动时都会重新设置它。                |
| `AUTH_HOOK_SECRET`       | 注册钩子的共享密钥（`v1,whsec_…`），用于 Auth 和 API         | 是，前提是两处都修改并重启 Auth 和 API。      |
| `JWT_SECRET`             | 为 Supabase 令牌签名                                                          | 否。`ANON_KEY` 和 `SERVICE_ROLE_KEY` 是用它签名的。               |
| `ANON_KEY`               | Supabase anon 密钥（一个 JWT）                                                      | 否                                                                     |
| `SERVICE_ROLE_KEY`       | Supabase 服务角色密钥（一个 JWT）                                              | 否                                                                     |
| `SECRET_KEY_BASE`        | Supabase Realtime 的密钥                                                     | 否                                                                     |
| `REALTIME_ENC_KEY`       | Supabase Realtime 的加密密钥                                             | 否                                                                     |
| `SAML_PRIVATE_KEY`       | Supabase Auth 的 SAML 签名密钥（RSA、PKCS#1、base64 DER）                     | 否                                                                     |
| `SUPERVISOR_TOKEN`       | API 和 worker 访问监管程序所用的令牌（16 个字符以上）                 | 是，需完整运行一次 `casama selfhost up`                                   |
| `COMPUTER_TOKEN_SECRET`  | 用于派生每台电脑各自的令牌                                             | 否。现有的电脑会停止响应。                            |
| `EGRESS_CONTROL_TOKEN`   | 监管程序访问出站代理控制 API 所用的令牌                      | 是，需完整运行一次 `casama selfhost up`                                   |
| `INTERNAL_TOKEN`         | API 内部端点的共享密钥（32 个字符以上）                | 是，需完整运行一次 `casama selfhost up`                                   |
| `TURN_SECRET`            | coturn 用于短期实时画面凭证的共享密钥（16 个字符以上）   | 是，需完整运行一次 `casama selfhost up`                                   |
| `SEARXNG_SECRET`         | SearXNG 自己的密钥（search profile）                                          | 是，需完整运行一次 `casama selfhost up`                                   |
| `METRICS_TOKEN`          | `/metrics` 的 Bearer 令牌（16 个字符以上）                                   | 是。Prometheus 重启时会使用新值。                           |
| `GRAFANA_ADMIN_PASSWORD` | Grafana 的 `admin` 密码（monitoring profile）                                | 仅限 Grafana 首次启动前；之后请在 Grafana 中修改。     |

除非你使用 AWS KMS，安装程序还会生成 `CONTENT_ENCRYPTION_KEY`。请看[加密密钥](#encryption-keys)：它不能像其他密钥那样修改。

## 数据库与认证

Compose 会用生成的密钥为 API 和 worker 配好这些项。只有在自定义部署时才需要自己设置。

| 名称                        | 默认值                       | 作用                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` 或 `worker`。API 和 worker 使用同一个镜像。                                                     |
| `PORT`                      | `8787`                        | API 的 HTTP 端口。                                                                                          |
| `NODE_ENV`                  | `development`                 | 在生产环境中设为 `production`（Compose 会设置）。                                                                |
| `DATABASE_URL`              | 必填                      | 拥有完全访问权限的 Postgres URL，供 API 使用。                                                                    |
| `WORKER_DATABASE_URL`       | 未设置时使用 `DATABASE_URL`  | worker 的最小权限 URL（`casama_worker`）。Compose 会用 `WORKER_DB_PASSWORD` 生成它。               |
| `SUPABASE_URL`              | 必填                      | Supabase 的公开地址。Compose 使用 `CASAMA_PUBLIC_URL`，因为 Caddy 会路由 `/auth/v1` 等路径。        |
| `SUPABASE_ANON_KEY`         | 必填                      | Supabase anon 密钥。App 会从服务器获取它。                                                            |
| `SUPABASE_JWT_SECRET`       | （空：用 JWKS 验证）     | Supabase 的 HS256 密钥。未设置时，会根据项目的 JWKS 校验令牌。                           |
| `SUPABASE_SERVICE_ROLE_KEY` | （空）                       | SAML SSO 管理和登录码（扫码登录）需要它。                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | 服务器自己访问 Supabase 的方式。Compose 使用 `http://kong:8000`，因为公开地址在栈内部可能无法响应。 |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | App 的公开地址。CORS 始终允许它。                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | 邮件、邀请和分享中链接的起始地址，用于由一个页面把链接交给已安装的 App（D-326）。Compose 使用 `CASAMA_OPEN_URL`。 |
| `PUBLIC_API_URL`            | 请求的来源          | API 的公开地址，用于 OAuth 重定向、电话 webhook 和实时画面。                          |
| `PAGES_URL`                 | `http://localhost:8790`       | “页面”的公开地址。Compose 根据 `CASAMA_PAGES_URL` 设置它。                                              |
| `PAGES_PORT`                | （未设置：不提供“页面”服务）     | API 进程提供“页面”服务的端口。Compose 在栈内使用 `8790`。                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | worker 访问 API 内部端点的方式。                                                           |
| `INTERNAL_TOKEN`            | 由 `DATABASE_URL` 派生   | 内部端点的共享密钥。请始终设置一个随机值；生产环境中未设置时服务器会发出警告。  |
| `SERVER_ALARM_TOKEN`        | （未设置：关闭该路由）            | `POST /hooks/server-alarm` 的 Bearer 令牌：主机自己的监控脚本用它向所有者发出警报。      |
| `SUPERVISOR_URL`            | （未设置：没有电脑）         | 沙盒监管程序的地址。Compose 使用 `http://casama-selfhost-supervisor:8788`。                               |
| `SUPERVISOR_TOKEN`          | （未设置）                       | 访问监管程序的令牌。                                                                                      |

## 页面 PDF

页面上的 **导出 PDF** 会用无桌面 Chromium 打印它。Chromium 无法在普通容器内保留自己的沙盒，所以它在一个独立的容器中运行（Gotenberg，约 500 MB）。这个容器不持有任何密钥，位于一个只有 API 的私有网络中：无法访问互联网，也无法访问数据库。页面根据 API 发送的内容打印；外部 URL 和其他文件都会被拦截。

1. 在 `.env` 的 `COMPOSE_PROFILES` 中加上 `pdf`（或传入 `--profile pdf`）。
2. 在同一个文件中设置 `PDF_RENDERER_URL=http://pdf:3000`。
3. 运行 `docker compose --env-file .env --env-file images.env up -d`。

| 名称               | 默认值                 | 作用                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | （空：关闭 PDF 导出） | PDF 边车容器的地址。Compose：`http://pdf:3000`。 |

### 机器人生成的 PDF 和 Word 文件

机器人直接在 worker 中把文本生成 PDF 和 Word 文件，无需边车容器，也无需电脑。服务器镜像已包含用于中文、日文和韩文的 Noto Sans CJK，所以无需任何设置。如果你在镜像之外运行 worker，请安装 Noto Sans CJK（`NotoSansCJK-Regular.ttc` 和 `NotoSansCJK-Bold.ttc`），并把 `CJK_FONT_DIR` 指向它们所在的文件夹。缺少这些字体时，包含这些语言的 PDF 会被拒绝并给出明确提示；其他功能照常可用。

| 名称           | 默认值                          | 作用                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | 存放 Noto Sans CJK 字体集的文件夹。      |

## 邀请链接

邀请链接的格式是 `<PUBLIC_APP_URL>/join/<token>`。如果 Web App 在运行，它会显示邀请；否则，Caddy 会把 `/join/*` 转到 API 提供的一个小页面，上面有 **在 Casama 中打开** 按钮。要让链接直接打开已安装的 App，请发布 App 链接文件：

| 名称                  | 默认值            | 作用                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | （空：不生成文件）   | 用于 `/.well-known/apple-app-site-association` 的 iOS App ID（`TEAMID.ai.casama.app`，以逗号分隔）。 |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | 用于 `/.well-known/assetlinks.json` 的 Android 包名。                                              |
| `ANDROID_CERT_SHA256` | （空：不生成文件）   | Android 签名证书的 SHA-256 指纹，以逗号分隔。                       |
| `APP_STORE_URL`       | （空）            | 邀请页面上链接的 App Store 页面。                                                      |
| `PLAY_STORE_URL`      | （空）            | 邀请页面上链接的 Google Play 页面。                                                    |

App 只会认领内置域名的链接，所以在你自己的域名上，链接会打开邀请页面，页面上的 **在 Casama 中打开** 按钮会打开 App 并让它指向你的服务器。

## 邮件

Supabase Auth 通过 SMTP 发送登录链接、确认邮件和密码重置邮件。Casama 通过同一个 SMTP 服务器发送邀请，设置了 `RESEND_API_KEY` 时则通过 Resend 发送。邮件是可选的：没有邮件时，大家用密码登录，邀请会返回一个可以分享的代码。

| 名称                | 默认值                        | 作用                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | （空：Auth 不发送邮件）   | 你的 SMTP 服务器。                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP 端口。`465` 从一开始就使用 TLS；其他端口需要 STARTTLS。                                  |
| `SMTP_USER`         | （空）                        | SMTP 用户名。                                                                                       |
| `SMTP_PASS`         | （空）                        | SMTP 密码。                                                                                        |
| `SMTP_ADMIN_EMAIL`  | （空）                        | Auth 邮件的发件地址。                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | 无需邮件即可确认新账号。SMTP 可用后请设为 `false`。                                   |
| `RESEND_API_KEY`    | （空）                        | 用于发送邀请邮件的 Resend 密钥，代替 SMTP。两者都没有时，邀请会返回一个可以分享的代码。  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Casama 自身邮件的发件人。                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | （空）              | 当 SMTP 服务器或 `RESEND_API_KEY` 失败时，Casama 自身邮件改用的 Resend 密钥。Auth 的邮件不会改用它。 |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | 备用通道的发件人。其域名必须在 Resend 中完成验证。                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | App 未指定跳转位置时，Auth 邮件中链接的落地地址。请设为你的 Web App 地址。  |
| `EMAIL_TEMPLATE_*`  | Casama 的品牌模板     | Auth 邮件模板的 URL（`_MAGIC_LINK`、`_CONFIRMATION`、`_INVITE`、`_RECOVERY`、`_EMAIL_CHANGE`、`_REAUTHENTICATION`）。覆盖其中一个即可使用你自己的模板。 |

Auth 邮件中的链接指向 `<CASAMA_PUBLIC_URL>/auth/v1/verify`，Caddy 会把它转给 Auth。

开启邮件确认和登录链接：

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## 注册与白名单

| 名称                     | 默认值                          | 作用                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | （空：第一个账号）       | 实例所有者的邮箱，以逗号分隔，他们可以使用管理控制台。                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | 设为 `true` 会在 Supabase Auth 中关闭新用户注册。                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | （空：任何人）                  | 只有这些邮箱或域名可以注册，以逗号分隔：`ana@example.com,@example.org`（域名也可以写成 `example.org`）。       |
| `SIGNUP_HOOK_ENABLED`    | `false`（安装程序会设为 `true`） | 设为 `true` 时，Supabase Auth 会调用 Casama 的注册钩子。白名单需要它，它还会在注册时占用许可证的席位。 |
| `SIGNUP_WAITLIST`        | `auto`                           | Casama Cloud 的候补名单和邀请门槛。`auto` 表示只在开启计费的地方生效，也就是 Casama Cloud。自托管服务器不受影响，一切照旧。你自己能用的开关是 `SIGNUP_ALLOWED_EMAILS`、`SIGNUP_INVITED_ONLY` 和 `DISABLE_SIGNUP`。 |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | App 和注册被拒时，把人引导去加入候补名单或输入代码的地址。只在有候补名单的地方使用。               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Casama Cloud 的 OpenRouter 密钥上设置的每日消费上限，在这里同步一份。如果某天用量超过它的 60%，候补名单的每日放行会跳过下一天。只在有候补名单的地方使用。 |
| `AUTH_HOOK_SECRET`       | （空）                          | 钩子的签名密钥，`v1,whsec_<base64>`。由 Auth 和 API 共用。                                                              |
| `SIGNUP_HOOK_URI`        | 由安装程序设置             | Auth 调用钩子的地址：`http://host.docker.internal:8787/hooks/auth/before-user-created`，即位于 Docker 私有 `signup-hook` 网络上的 API，所有安装都一样（在该网络出现之前的服务器使用 `https://<domain>/hooks/auth/before-user-created`；`selfhost update` 会迁移它们）。 |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Supabase Auth 在登录后接受的重定向 URL，以逗号分隔。为了 App 请保留默认值：iPhone、Mac 和 Android 通过 `casama://` 返回，Windows 和 Linux 通过 `127.0.0.1` 上的监听程序返回。 |
| `SAML_ENABLED`           | `true`                           | Supabase Auth 中的 SAML SSO。工作区通过 API 注册自己的身份提供方（需要包含此功能的商业版许可证）。                    |
| `ABUSE_CONTROLS`         | `auto`（自托管时关闭）    | `auto`、`on` 或 `off`。包括注册验证、电脑启动前需验证邮箱，以及出站滥用时暂停账号。供 Casama Cloud 使用。    |
| `EGRESS_ABUSE`           | `off`                            | 设为 `on` 时，出站代理会拒绝来自电脑的邮件和挖矿流量，并上报。                                          |

把注册限制在你的团队内：

1. 生成一个密钥：

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. 加到 `.env` 中：

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. 运行 `casama selfhost up`。

白名单适用于所有登录方式，包括 Google 和 Apple。其他人会看到“仅限已批准的邮箱地址”。没有钩子密钥的白名单会拒绝所有注册，而不是允许所有人。

::: warning
`SIGNUP_HOOK_URI` 必须为空、一个 `https://` 地址，或安装程序设置的 `http://host.docker.internal:8787/…` 地址。其他任何纯 `http://` 地址都会导致 Supabase Auth 无法启动，即使钩子已关闭也一样。
:::

## Apple 和 Google 登录

登录页面提供 **通过 Apple 继续** 和 **通过 Google 继续**。新服务器上两者都是关闭的，所以在你设置这些项之前，大家只能用邮箱登录。它们是大家用来进入 Casama 的账号。用于 Gmail、日历和云端硬盘的 Google 客户端是另一套设置，见下方的[集成](#integrations)。

| 名称                     | 默认值 | 作用                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | 设为 `true` 开启“通过 Apple 继续”。                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | （空） | 以逗号分隔。先写 Services ID，再写 App ID `ai.casama.app`。前者用于浏览器流程，App ID 用于 iPhone 和 Mac 上的系统面板。           |
| `APPLE_AUTH_SECRET`      | （空） | Apple 的客户端密钥，是一个签名令牌，六个月内会过期。请在过期前用同一个密钥生成新的，否则浏览器登录会开始失败。             |
| `GOOGLE_AUTH_ENABLED`    | `false` | 设为 `true` 开启“通过 Google 继续”。                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | （空） | 来自 Google Cloud 的 Web 客户端 ID。要让你自己构建的 App 在 iPhone 和 Mac 上使用 Google 的登录面板，请在后面加一个逗号，再加上它的 iOS 客户端 ID。           |
| `GOOGLE_AUTH_SECRET`     | （空） | 该客户端的密钥。                                                                                                                                                 |

Apple 和 Google 都会把用户送回 `https://<your domain>/auth/v1/callback`。请注册这个确切的地址。在 Apple 上，它是 Services ID 的返回 URL；在 Google 上，它是 Web 客户端的授权重定向 URI。如果 Apple 和 Google 通过 `CASAMA_PUBLIC_URL` 以外的名称访问 Auth，请在 `AUTH_CALLBACK_URL` 中设置完整地址。

1. 在 Apple Developer 账号中，为 App ID `ai.casama.app` 开启“通过 Apple 登录”。创建一个 Services ID 和一个密钥。在 `APPLE_AUTH_CLIENT_IDS` 中先写 Services ID，再写 `ai.casama.app`。
2. 在 Google Cloud 中，创建一个 Web OAuth 客户端（不是 iOS 或 Android 客户端），并复制它的 ID 和密钥。
3. 把这些值加到 `.env` 中，然后运行 `casama selfhost up`。

Apple 要求支持“通过 Apple 登录”的 App 在用户删除账号时撤销其 Apple 令牌。把同一个“通过 Apple 登录”密钥交给服务器，它就会这样做：App 会交出登录时 Apple 返回的内容，删除账号时服务器会向 Apple 撤销它。

| 名称                       | 默认值                | 作用                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | （空）                | “通过 Apple 登录”的密钥：`.p8` 文件的内容，或文件路径。 |
| `APPLE_SIGNIN_KEY_ID`      | （空）                | 该密钥的 ID。                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | （空）                | 你的 Apple 团队 ID。                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | 系统面板登录时使用的 App ID。                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | 浏览器登录使用的 Services ID。                       |

## 通行密钥

在 设置 → 通行密钥 中添加通行密钥后，大家就可以用它登录（面容 ID、指纹或屏幕锁）。在你自己的服务器上，这在浏览器中、你的域名下可用。App Store 和 Google Play 上的 App 与 `casama.ai` 绑定，所以连接到其他服务器时会隐藏通行密钥。

| 名称                 | 默认值               | 作用                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | 设为 `true` 开启通行密钥。                                                               |
| `PASSKEY_RP_ID`      | （空）               | 你的域名，不带 `https://`，例如 `casama.example.com`。开启时必填。     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | 如果 Web App 不只在公开地址上提供服务，在这里列出所有地址，以逗号分隔。 |

通行密钥属于它的域名。以后更改 `PASSKEY_RP_ID` 意味着每个人都要重新添加。

iPhone 和 Mac 使用 Apple 的系统面板，所以客户端 ID 列表中需要有 `ai.casama.app`。Android、Windows、Linux 和 Web 会打开浏览器，这就是密钥的用途。请在 `ADDITIONAL_REDIRECT_URLS` 中保留 `casama://app/login-callback`（Android）和 `http://127.0.0.1:*/auth/callback`（Windows 和 Linux）。如果 Web App 在其他地址上提供服务，也把那个地址加进去。

## 模型与 AI Gateway

大家可以在 App 中（设置 → 模型密钥）或用 `casama credential add` 添加自己的模型密钥。任何兼容 OpenAI 的端点都可以，包括本地的 Ollama。这些配置项修改的是整个服务器的默认值。

| 名称                        | 默认值            | 作用                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | OpenRouter 上新机器人的默认模型。                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | OpenAI 上新机器人的默认模型。                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`、`low`、`medium`、`high`、`xhigh` 或 `max`。                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | 工具数量超过此值的机器人会按需加载其余工具。设为 `0` 则关闭。                                                       |
| `CHATGPT_SIGN_IN`           | `auto`（开启）        | `auto`、`on` 或 `off`。允许大家用自己的 ChatGPT 方案代替 API 密钥。每个方案只为它的拥有者服务。除非开启了计费，`auto` 都是开启的。请看[连接 ChatGPT 方案](/guide/bots#connect-a-chatgpt-plan)。 |
| `RUN_CONCURRENCY`           | `20`               | 一个 worker 同时处理的运行数。请看[扩容](/self-hosting/operations#scaling)。                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | 其中一个工作区同时最多能有多少个运行；它的其他运行会排队等候。设为 `0` 则不限制。 |
| `AI_GATEWAY_URL`            | （空）            | 通过 Cloudflare AI Gateway 发送模型调用：`https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`。                     |
| `AI_GATEWAY_TOKEN`          | （空）            | 用于需要认证的网关的令牌，以 `cf-aig-authorization` 发送。                                                              |
| `GOOGLE_AI_API_KEY`         | （空）            | 整个服务器共用的 Google AI 密钥：没有自己的 Gemini 或 OpenAI 密钥的工作区，实时通话会使用它。这些通话的费用由你支付给 Google。 |
| `LIVE_CALL_RELAY`           | `on`               | `on` 或 `off`。开启计费时，用额度支付的实时通话会经过 API（`PUBLIC_API_URL`），按 Gemini 报告的用量计费，而不是按 App 报告的。未开启计费或设为 `off` 时，App 会直接与 Gemini 通信。 |

设置 `AI_GATEWAY_URL` 后，使用 OpenAI、Anthropic、Google、xAI 和 OpenRouter 密钥的调用都会经过该网关，以便缓存、记录日志和限速。带有自己 base URL 的凭证会保留它。

**本地模型。**要使用在服务器上运行的 Ollama，请先用 [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) 允许服务器访问它，然后把它添加为兼容 OpenAI 的凭证，地址要用 worker 容器能访问的地址。在 Docker Desktop 上是 `host.docker.internal`：

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

在 Linux 上，请改用主机的局域网地址（例如 `http://192.168.1.20:11434/v1`）。

加上 `--embedding-model embeddinggemma`（先运行 `ollama pull embeddinggemma`），让记忆搜索也在本地运行；对于能读取图片但无法按名称识别的模型，加上 `--vision-model <name>`。详情请看[本地模型](/guide/bots#local-models)。

## 对象存储

电脑休眠时，其主文件夹会归档到对象存储中，检查点也保存在那里。默认情况下，监管程序把它们存放在 `objects` Docker 卷上，单台主机无需额外设置。

对于兼容 S3 的存储（来自 `s3` profile 的 SeaweedFS、Cloudflare R2、AWS S3 等），监管程序会读取以下配置项：

| 名称                    | 默认值                | 作用                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | （文件系统）           | 设为 `s3` 使用兼容 S3 的存储。                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | 文件系统存储使用的文件夹。                                     |
| `S3_BUCKET`             | 使用 `s3` 时必填     | 存储桶名称。                                                         |
| `S3_ENDPOINT`           | （AWS）                  | 端点，例如 `http://casama-s3:8333` 或 `https://<account>.r2.cloudflarestorage.com`。 |
| `S3_REGION`             | （空）                | 区域，例如 R2 使用 `auto`。                                   |
| `S3_ACCESS_KEY_ID`      | （空）                | 访问密钥。`s3` profile 也会用它创建 SeaweedFS 的用户。  |
| `S3_SECRET_ACCESS_KEY`  | （空）                | 私密密钥。                                                          |
| `S3_PREFIX`             | （空）                | 存储桶内的键前缀。                                        |
| `S3_CREATE_BUCKET`      | （关闭）                  | 设为 `true` 会在启动时创建存储桶。                                  |

::: warning 自带的 compose 文件不会把这些传给监管程序
只有 `S3_ACCESS_KEY_ID` 和 `S3_SECRET_ACCESS_KEY` 会传到 `s3` 服务。要让监管程序改用 S3，请把配置项加到 compose 文件中 `supervisor` 服务的 `environment:` 下，方法见[高级设置](#advanced-settings)。切换存储不会迁移现有的归档，所以请在电脑休眠之前切换，或者自己把 `objects` 卷的内容复制到存储桶中。
:::

在同一台主机上使用 SeaweedFS：

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

然后用该 profile 启动：

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` 只归档 `objects` 卷。使用 S3 时，请用存储服务商的工具备份存储桶。

### 资料库的文件

API 和 worker 还有第二个存储：机器人在回复中交给你的文件（资料库会连同各个版本一起保存），以及聊天中的图片、视频和声音。默认使用 `library` Docker 卷，挂载在 `/data/library`。如果想改存到兼容 S3 的存储中，请在 `.env` 中设置以下各项；Compose 会把它们传给 API 和 worker：

| 名称                            | 默认值         | 作用                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | （文件系统）    | 设为 `s3` 使用兼容 S3 的存储。                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | 文件系统存储使用的文件夹。                   |
| `LIBRARY_S3_BUCKET`             | 使用 `s3` 时必填 | 存储桶名称。                                    |
| `LIBRARY_S3_ENDPOINT`           | （AWS）           | 端点，例如一个 R2 地址。               |
| `LIBRARY_S3_REGION`             | `auto`          | 区域。                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | （空）         | 访问密钥。                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | （空）         | 私密密钥。                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | 存储桶内的键前缀。                      |

定时运行的 `backup` 容器会包含 `library` 卷（`library.tar.gz`）。`casama selfhost backup` 不包含；请看[备份你的服务器](/self-hosting/operations#back-up-your-server)。

## 电脑与沙盒

这些配置项加在监管程序上。托管提供方及其配置项请看[电脑提供方](/self-hosting/computers)。

| 名称                 | 默认值                 | 作用                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | 每台新电脑的内存，单位 MB。swap 上限与之相同。没有记录规格的电脑，API 也按这个值计算。 |
| `COMPUTER_HOST_MEMORY_GB` | 由安装程序设置 | 所有托管电脑总共可用的内存，单位 GB。超出时，新启动的电脑会以 `capacity_full` 等待。安装程序会设为机器内存减去 4 GB（至少 2）。`0` 表示不限制。请看[服务器容量](/self-hosting/operations#server-capacity)。 |
| `WARM_POOL_SIZE`     | `0`（关闭）               | 预先启动并待命的无桌面电脑数量，让新电脑可以立即启动。仅适用于 Docker 提供方。         |
| `SANDBOX_RUNTIME`    | 由安装程序设置    | 电脑使用的 Docker 运行时：gVisor 用 `runsc`，留空则使用 Docker 默认值。                                 |

## 网络与出站

| 名称                    | 默认值           | 作用                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | （空）           | API 和 worker 可以访问的私有网络，以逗号分隔的 CIDR，例如 `192.168.1.0/24`。否则所有私有地址都会被拦截。     |
| `TURN_PUBLIC_HOST`      | 由安装程序设置 | 观看者访问 TURN 中继所用的主机名。可以是域名，`--local` 时为 `localhost`，`--lan` 时为局域网地址。                                                 |
| `TURN_HOST_PORT`        | `3478`            | TURN 中继发布的主机端口，也是提供给观看者的端口。当 3478 被占用时，“在这台电脑上运行 Casama”会更换它。              |
| `TURN_BIND`             | `0.0.0.0`         | TURN 端口监听的地址。`--local` 设为 `127.0.0.1`；`--lan` 设为 `0.0.0.0`。                                                                            |

`OUTBOUND_ALLOW_CIDRS` 适用于服务器为机器人和用户发起的调用：Ollama 等模型端点、Vaultwarden 等密码管理器、连接、MCP 服务器和记忆后端。它不会改变电脑能访问什么。出站代理始终会为电脑拦截私有、环回、链路本地（云元数据）、CGNAT、组播和保留地址。

## 语音通话与电话

机器人通过工作区自己的 Twilio 账号拨打其他号码的功能已经做好，但暂时关闭。想试用的话，请在服务器上设置 `PHONE_CALLS=true`（机器人会获得 `voice.call` 工具），并用 `--dart-define=PHONE_CALLS=true` 构建 App（管理员会看到 **工作区设置** → **电话**）。它需要一个公开的 `https://` 地址，因为 Twilio 会回调 `PUBLIC_API_URL`（Compose 会把它设为 `CASAMA_PUBLIC_URL`）。

要通过 PushKit 让 iPhone 响铃接听通话，并在内容变化时立即刷新 iPhone 和 Mac 的小组件，服务器需要该 App bundle 的 APNs 令牌密钥：

| 名称            | 默认值   | 作用                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | （空）   | APNs 令牌密钥：`.p8` 文件的内容。     |
| `APNS_KEY_ID`   | （空）   | 该密钥的 ID。                                      |
| `APNS_TEAM_ID`  | （空）   | 你的 Apple 团队 ID。                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | App 的 VoIP 推送主题。              |
| `APNS_TOPIC_APP` | `ai.casama.app` | App 的 bundle ID。小组件推送会发往 `<bundle id>.push-type.widgets`。 |

没有密钥时，已关联 Casama Cloud 的服务器会像发送其他通知一样，通过 Casama Cloud 的中继发送小组件刷新推送。推送只说明有内容变化，小组件随后会从你的服务器获取要显示的内容。既未关联也没有密钥时，iPhone 和 Mac 的小组件仍会按自己的计划刷新；Android 小组件则通过 `FCM_SERVICE_ACCOUNT` 刷新。

手表 App（Apple Watch 和 Wear OS）用自己的密钥访问你的服务器，并通过手机 App 登录，因为手表无法得知你服务器的地址。它们的推送也经过同一个中继。请看 [Apple Watch 上的 Casama](/guide/apple-watch)。

## 推送通知

| 名称                   | 默认值   | 作用                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | （空）   | Firebase 服务账号的 JSON（写成一行），对应构建 App 所用的 Firebase 项目。未设置：不推送。 |
| `FCM_SENDER_ID`        | （空）   | 该 Firebase 项目的编号（即 sender ID）。Casama for Chrome 用它注册推送；未设置时，扩展程序会在 Chrome 打开期间每分钟检查一次。 |

推送只能送达与服务账号使用同一个 Firebase 项目构建的 App。没有推送时，App 内的收件箱仍会显示每条通知。

App Store 和 Google Play 上的 App 是用 Casama 的 Firebase 项目构建的，所以你自己的密钥无法送达它们。请改为把服务器关联到 Casama Cloud，只要 `FCM_SERVICE_ACCOUNT` 为空，它的通知和来电响铃就会免费经由 Casama Cloud 发送：在你自己电脑上的服务器用 `casama selfhost remote on`，有自己域名的服务器用 `casama selfhost remote link`。开启 **私密通知** 后，通知不会包含任何文字。请看[在手机上使用你的服务器](/self-hosting/remote-access#notifications)。

## 集成

| 名称                          | 默认值   | 作用                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | （空）   | 你的 Google OAuth 客户端，用于连接 Gmail、日历和云端硬盘。                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | （空）   | 它的密钥。                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | （空）   | 你的 Zoho OAuth 客户端，用于一次登录即可使用的 Zoho 应用（Mail、CRM、Desk、Books）。请看[连接](/guide/connections#zoho)。                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | （空）   | 它的密钥。                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | （空）   | 用于不支持自动注册的应用的 OAuth 客户端，以应用 ID 为键的 JSON：`{"slack":{"client_id":"...","client_secret":"..."}}`。                     |
| `COMPOSIO_API_KEY`            | （空）   | 整个服务器共用的 Composio 密钥。设置后，那些自身登录需要服务器所没有的客户端的应用（GitHub、Slack、Asana、没有 Google 客户端时的 Google 应用等）会提供 **通过 Composio 登录**。在管理控制台的“服务”标签页中可以切换回使用大家自己的账号。 |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | 应用登录后，服务商把用户送回的地址。只有当服务商必须使用其他地址时才需要修改。                                 |
| `SEARXNG_URL`                 | （空）   | 一个 SearXNG 实例，用于没有自己搜索密钥（Brave Search、Tavily、Parallel 或 Serper）的工作区进行网页搜索。免费：`./install.sh --search` 会运行一个（`http://searxng:8080`）。它的设置必须允许 JSON 结果。它始终最后尝试。 |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | 服务器为没有密钥的工作区提供的网页搜索，按尝试顺序排列；某个失败或没有结果时，由下一个接手。可用名称：`parallel`、`serper`、`deepseek`、`searxng`。没有密钥的提供方会被跳过。每个工作区的结果会保留 6 小时。 |
| `PARALLEL_API_KEY`            | （空）   | 服务器的 [Parallel](https://parallel.ai) Search 密钥（每 1,000 次搜索 $1）。由服务器付费；用量中会显示每次搜索的费用。 |
| `SERPER_API_KEY`              | （空）   | 服务器的 [Serper](https://serper.dev) 密钥，提供 Google 结果（每 1,000 次搜索 $1）。 |
| `DEEPSEEK_SEARCH_API_KEY`     | （空）   | 用于 DeepSeek Search API 的 DeepSeek API 密钥（每 1,000 次 $0.75）。只有 `SEARCH_PROVIDER_ORDER` 中包含 `deepseek` 时才会使用：此时搜索会发送到 DeepSeek 位于中国的服务器。 |
| `UNSPLASH_ACCESS_KEY`         | （空）   | 用于“外观”中的壁纸照片搜索。没有它时，App 会提供自带的图案和照片。                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | 开放精选库，包含主题、配色方案、壁纸、技能、应用、初始机器人、例行任务创意和经过审核的插件。设为 `off` 即可关闭；fork 版本也可以指向自己的地址。无法访问时，内置的外观、技能、应用和机器人仍然保留。 |
| `GITHUB_API_TOKEN`            | （空）                     | 用于从 GitHub 获取插件、组合包和技能的 GitHub 令牌。没有它时，GitHub 每小时只允许服务器调用 60 次 API（Casama 从 raw.githubusercontent.com 读取公开文件，所以每次获取只需几次调用）；有它时则为 5,000 次。一个只读公开仓库的细粒度令牌就够了。工作区自己的 `GITHUB_TOKEN` 密钥仍可访问它的私有仓库。 |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | （空）                     | 来自 @BotFather 的 Bot 令牌，用于整个服务器共用的 Telegram 机器人（在 Telegram 中一键连接和注册）。请看[聊天应用](/guide/chat-apps#casama-s-telegram-bot)。 |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | （空）                  | 用于验证托管机器人 Telegram webhook 调用的随机密钥（16 个字符以上）。 |
| `DISCORD_CLIENT_ID`、`DISCORD_CLIENT_SECRET`、`DISCORD_PUBLIC_KEY`、`DISCORD_BOT_TOKEN` | （空） | 整个服务器共用的 Discord 应用：大家用 Discord 登录一次后，就可以私信机器人或使用 `/ask`。在 API 和 worker 上都要设置；worker 会保持一个 Gateway 连接。请看[聊天应用](/guide/chat-apps#casama-s-discord-bot)和 `infra/discord/`。 |
| `DISCORD_SERVER_INVITE_URL` | （空）                  | 你的 Discord 服务器的邀请链接，当机器人无法与某个和它没有共同服务器的人开启私信时提供。 |
| `EMAIL_SIGNUP_NAME`           | （空）                     | 你托管的邮件域名上用于通过邮件开始使用和聊天的本地部分（例如 `get`）。请看[给 Casama 发邮件](/guide/chat-apps#email-casama-get-casama-app)。 |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | `EMAIL_SIGNUP_NAME` 地址每天最多发送的设置/连接邮件数。 |
| `MESSENGER_HOSTED_PAGE_TOKEN` | （空）                     | 用于 `/hooks/messenger/hosted` 上整个服务器共用的 Messenger 机器人的 Facebook 主页访问令牌。请看[在 Messenger 中使用 Casama](/guide/chat-apps#casama-in-messenger)。 |
| `MESSENGER_HOSTED_APP_SECRET` | （空）                     | 用于验证托管 Messenger webhook 上 `X-Hub-Signature-256` 的 Meta 应用密钥。 |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | （空）                   | 用于 `/hooks/messenger/hosted` 上 Meta webhook 握手的随机验证令牌（16 个字符以上）。 |

聊天中的地图卡片使用的是 App 构建时的密钥，而不是服务器配置项；请看[地图卡片](/develop/contributing#map-cards)。

在每个 OAuth 应用中把 `https://casama.example.com/oauth/callback` 注册为重定向 URI。请看[连接](/guide/connections)。

### 精选库

除 `GALLERY_URL` 之外的精选库配置项。默认值几乎适合所有服务器。

| 名称                   | 默认值                                    | 作用 |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | 精选库是否必须签名。`required`：服务器只信任 `manifest.sig` 能通过公钥验证的目录，否则显示精选库不可用。`optional`：目录带签名时会检查（签名验证不通过时仍会显示不可用）。`off`：从不检查。没有公钥时为关闭。 |
| `GALLERY_PUBLIC_KEY`   | （空）                                    | 目录的 Ed25519 公钥，为原始 32 字节的 base64。留空：默认的 `GALLERY_URL` 使用 Casama 自己的公钥，其他地址则没有公钥。当你为自己的目录签名时（在其 CI 中使用 `GALLERY_SIGNING_KEY`）请设置它。 |
| `GALLERY_SOURCES`      | （空）                                    | 主目录之外的更多目录，以逗号分隔：`url`、`name=url` 或 `name=url#<base64 public key>`。它们的条目会以 `team:weekly-review` 这样的 ID 显示。每个文件夹的结构与精选库相同，并用同样的 `node gallery/check.mjs` 检查。如果某个目录无法访问，只会缺少它的条目。 |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | 精选库条目上“120 人在用”这类数字的来源。它们是 Casama 公开的汇总计数（少于 10 人时不显示）。设为 `off` 则隐藏。你服务器自己的安装数据不会发送到任何地方。 |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | **提交到精选库** 发起拉取请求的仓库（`owner/repo`）。 |
| `GALLERY_SUBMIT_TOKEN` | （空）                                    | 一个能在该仓库推送分支并发起拉取请求的 GitHub 令牌。留空：此服务器上的 **提交到精选库** 关闭。 |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | 仅限 Casama Cloud（开启计费）：当某人提交的条目达到一定活跃用户数时奖励额度，格式为 JSON（活跃用户数 → 额度）。每个条目每档奖励只能获得一次。设为 `off` 关闭奖励。只计算已确认邮箱、账号注册满 7 天且用该条目成功运行过的用户（条目作者本人不计）；每位贡献者每个自然月（UTC）最多获得 $110，超出部分会记录下来，在下个月发放。 |

离线服务器可以读取本地副本：用 `casama gallery mirror <dir>` 创建一个文件夹（它在下载时会检查签名），由你提供服务，再把 `GALLERY_URL` 指向它。

## 计费

计费是为 Casama Cloud 准备的。自带的 compose 文件为 API 和 worker 设置了 `BILLING_ENABLED=false`，因此没有 Cloud 方案、付费墙或额度限制，所有付款相关配置项都不适用。你的服务器允许什么，由它的[许可证](/self-hosting/licenses)决定。那些 `auto` 取决于计费的配置项会保持自托管时的行为：`ABUSE_CONTROLS`、`HEALTH_REQUIRES_ENCRYPTION` 和 `REFERRALS` 保持关闭，`CHATGPT_SIGN_IN` 保持开启。

免费赠送的方案和礼品码（`scripts/comps.sh`、`/v1/admin/comps` 路由）也属于计费：在实例所有者开启之前它们是关闭的，而没有计费的服务器也没有东西可送。`COMP_LINK_BASE`（默认 `https://casama.ai/g`）是新礼品码链接指向的地址。

电脑时长按运行方的实际成本记录：E2B 和 Daytona 按其公布的价格，Docker 按服务器成本的一部分。用 `COMPUTER_RATES` 修改价格，格式为按提供方（`docker`、`e2b`、`daytona`、`local`、`casama-cloud`）的 JSON，单位为每 vCPU 小时和每 GB 小时的美元：`{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`。管理控制台成本表中保存的费率优先于 `COMPUTER_RATES`（见下文）。

### 管理控制台中的模型、价格和列表

实例所有者可以在管理控制台中修改这些内容，无需发布新版本或重启（D-373、D-374）。每一项都以 JSON 打开，旁边附有内置值供复制；保存时会检查每一行，有错误时会拒绝整个值并列出问题，每个进程会在一分钟内采用已保存的值。空值表示使用内置值。较新或较旧的服务器读不懂的行会被跳过，改用内置值。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| 位置 | 内容 | 优先于 |
| --- | --- | --- |
| 服务 > 模型目录 | 每个提供方的默认、小型、测试和推荐模型；价格和能力行（精确 ID 或 `pattern` 正则表达式）；OpenRouter 模型的图片价格。价格单位为每百万 Token 的美元（图片价格为每张），超过 $1,000（每张图片 $5）的值会被拒绝。 | 代码中的行。提供方实时价格表报告的价格仍优先于这些行；`DEFAULT_MODEL_OPENROUTER` 和 `DEFAULT_MODEL_OPENAI` 仍优先于目录中的默认值。 |
| 定价 > 成本表 | 语音（语音转文字按分钟、Gemini 语音按每千字符、Gemini Live 按分钟）、Gemini Live 的 Token 价格、各提供方的电脑费率、媒体（图片按张、视频按秒）；以及在售的域名后缀和购买上限（工作区第一个月 3 个，之后每月 10 个）。 | 代码中的值；电脑用 `COMPUTER_RATES`，域名后缀用 `CASAMA_DOMAINS_TLDS`（两者都在未保存任何值时使用）。保存 `"domain_tlds": null` 即可恢复使用它们。 |
| 服务 > 浏览器防护网站 | 添加到防护中默认关闭类别的主机：`banking`、`health`、`passwords`、`government`。 | 无：它们只会增加。代码中的列表始终会检查，大家仍然可以重新开启某个类别。Chrome 扩展程序每小时从 `GET /v1/browser-guard` 读取一次。 |
| 服务 > 通话限制 | 实时通话和机器人来电（D-426）：`silence_seconds`（60；20–900），安静多久后挂断；`heartbeat_seconds`（15；5–60）；`abandoned_seconds`（60；60–900），App 停止发送心跳多久后服务器结束通话；`max_call_minutes`（60；5–240）；`warning_seconds`（60；15–300），达到上限前多久机器人提醒对方；`ring_daily_cap`（3；0–20，0 表示机器人从不来电），每人每天最多接到几次来电；`ring_cooldown_minutes`（30；0–1440），机器人再次给同一个人打电话前的间隔。也可以用 `GET`/`PUT /v1/admin/call-limits` 加上 `{"limits": {...}}`。 | 代码中的默认值。超出范围的值在保存时会被拒绝；心跳最多为 `abandoned_seconds` 的三分之一，提醒最多为最长通话时长的一半。App 会在下一次发起通话时采用新的静默上限和心跳。 |

修改价格只会改变此后用量的费用，不会影响已经计费的部分。模型密钥页面上的提供方（哪些用于聊天、哪些作为其他密钥、顺序和提示）来自服务器 `/v1/config` 中的 `key_providers`；旧版 App 保留自己的列表。

主动消息和设置提示词不在管理控制台中：它们属于精选库内容，通过经过审核的拉取请求修改，内置文本作为后备。请看[精选库目录格式](/develop/gallery-format#prompts)。

### 只有 Casama Cloud 使用的配置项

服务器会读取这些项，compose 文件也会传入其中大部分，但它们只在 `BILLING_ENABLED=true` 时才起作用。在你自己的服务器上请留空。

| 名称 | 用途 |
| --- | --- |
| `DODO_*`、`REVENUECAT_*` | 网页上以及 App Store 和 Google Play 中的付款 |
| `REFERRALS`、`REFERRAL_REWARD_USD`、`REFERRAL_WELCOME_USD`、`REFERRAL_REWARD_CAP`、`REFERRAL_REDEEM_DAYS`、`REFERRAL_LINK_BASE` | 邀请好友的奖励 |
| `PARTNERS`、`PARTNER_RATE`、`PARTNER_HOLD_DAYS`、`PARTNER_CLAIM_DAYS`、`PARTNER_WINDOW_MONTHS`、`PARTNER_LINK_BASE`、`TOLT_API_KEY`、`TOLT_PROGRAM_ID`、`TOLT_API_URL` | Casama 合作伙伴计划：创作者代码和佣金（随计费开启；通过 Tolt 支付） |
| `SIGNUP_PROOFS`、`SIGNUP_POW_DIFFICULTY`、`APP_CHECK_PROJECT_NUMBER` | 注册防滥用控制 |
| `CASAMA_LINK_CLOUD` | 为其他服务器提供 Casama Link（开启计费时默认开启） |
| `CLOUD_MODEL_UPSTREAM_URL`、`CLOUD_MODEL_UPSTREAM_KEY`、`CLOUD_MODEL_MARKUP`、`CLOUD_COMPUTER_USD_PER_HOUR` | 已关联服务器的模型调用和电脑发往哪里、费用多少 |
| `CLOUD_MODEL_PROVIDER_SORT`、`CLOUD_MODEL_PROVIDERS` | 哪些 OpenRouter 提供方处理使用 `CLOUD_MODEL_UPSTREAM_KEY` 的调用。同一个模型由许多提供方销售，价格可能相差数倍，而且各自保留自己的提示词缓存。`price`（默认）先尝试最便宜的，`throughput` 和 `latency` 按速度排序，`off` 则交给 OpenRouter 自己在提供方之间分配。`CLOUD_MODEL_PROVIDERS` 是一个以逗号分隔的提供方标签列表，会按顺序优先尝试（例如 `wafer,deepinfra/fp8`）。工作区自己的 OpenRouter 密钥不受影响 |
| `CLOUD_MODEL_CHAT_SORT` | 为用户正在等待的聊天中的模型步骤使用另一种排序（`price`、`throughput` 或 `latency`）。在我们的测试中，`throughput` 的回答速度约快 2.4 倍，价格约为 3 倍。例行任务、主动消息和后台工作仍使用 `CLOUD_MODEL_PROVIDER_SORT`。默认未设置：聊天也使用那个排序 |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | OpenRouter 可以用哪些精度处理这些聊天步骤。未设置时会排除 4 位和 6 位的主机（int4、fp4、mxfp4、nvfp4、fp6），因为我们还没测试过它们的工具调用，并保留未说明精度的主机。以逗号分隔的列表（例如 `fp8,bf16`）会替换默认值；`off` 允许任何精度。例行任务和后台工作不受影响 |
| `CLOUD_MODEL_SMART` | 运行卡住时，用于单次模型调用的更强模型：同一步骤连续失败两次，或连续两个步骤不得不交给用户处理。之后运行会切回它自己的模型。只有使用服务器共享 OpenRouter 密钥和默认模型的运行才会用到它，工作区自己的密钥或所选模型永远不会。该模型必须在那个 OpenRouter 密钥上被允许（带模型白名单的密钥会拒绝它，调用会退回到运行自己的模型）。默认未设置：关闭 |
| `CASAMA_LINK_ZONE`、`CASAMA_LINK_CF_ACCOUNT_ID`、`CASAMA_LINK_CF_ZONE_ID`、`CASAMA_LINK_CF_API_TOKEN` | 存放已关联服务器地址和隧道的区域及 Cloudflare 账号 |
| `CASAMA_LINK_SIGN_IN_URL` | 工作区管理员批准关联代码的地址（默认 `<PUBLIC_APP_URL>/link`） |
| `CASAMA_LINK_PARKING`、`CASAMA_LINK_PARK_AFTER_DAYS` | 移除已停止报到的服务器的隧道（`off`、`dry-run` 或 `on`；14 天后） |
| `CASAMA_LINK_TUNNEL_ALERT`、`CASAMA_LINK_RECORD_LIMIT` | 隧道和 DNS 记录数量达到多少时提醒实例所有者（700 条隧道，200 条记录） |
| `CASAMA_LINK_TURN_KEY_ID`、`CASAMA_LINK_TURN_API_TOKEN` | 离开电脑时实时画面使用的中继（Cloudflare 的 TURN 服务） |
| `TREG_API_KEY`、`TREG_RESALE` | 通过 Treg 转售付费数据 |
| `SUPPORT_INBOX`、`SUPPORT_ASSISTANT`、`SUPPORT_MODEL`、`SUPPORT_DAILY_USD`、`SUPPORT_MESSAGES_PER_DAY`、`DOCS_URL` | 帮助与支持：App 中的消息发往哪里（默认 support@casama.ai，使用你的邮件设置发送），以及免费的支持助手，它使用 `CLOUD_MODEL_UPSTREAM_KEY` 运行（模型、每日消费上限 $10、每人每天 60 条消息、它从哪里刷新文档） |
| `SUPPORT_WEB`、`SUPPORT_WEB_UPSTREAM_KEY`、`SUPPORT_WEB_MODEL`、`SUPPORT_WEB_DAILY_USD`、`SUPPORT_WEB_MESSAGES_PER_DAY`、`SUPPORT_WEB_ORIGINS`、`TURNSTILE_SITE_KEY`、`TURNSTILE_SECRET_KEY` | 公开网页上为未登录访客提供的 Casama 助手：根据文档回答，看不到任何账号。在生产环境中，它只在配置了 Cloudflare Turnstile 密钥时运行，所以除非你设置它们，否则是关闭的。包括它自己的模型密钥（否则用 `CLOUD_MODEL_UPSTREAM_KEY`）、模型、每日消费上限（$5）、每个访客地址每天可发送的消息数（20），以及允许调用它的页面 |
| `ABUSE_INBOX` | App 内举报的邮件发送地址（默认 abuse@casama.ai）；举报也会显示在 管理控制台 > 举报 中 |
| `WEB_RISK_API_KEY` | 一个开启了 Web Risk API 的 Google Cloud API 密钥。设置后，公开页面和网站在新建或修改时，以及每周一次，还会对照 Google 的恶意软件和钓鱼列表进行检查；被列入的页面会被暂扣（“此页面正在审核中”），直到你在 管理控制台 > 举报 中批准或将其下架。每月前 100,000 次查询免费（之后每 1,000 次 $0.50）；worker 每月到 95,000 次时停止。未设置：只运行内置的钓鱼模式检查（创建不到 7 天的页面上有密码或银行卡输入框，或页面标题中同时出现大品牌名称和登录相关字眼） |
| `ACCOUNT_EMAILS`、`EMAIL_POSTAL_ADDRESS` | 关于方案和购买的邮件（试用即将结束、付款失败、方案已结束、额度不足），以及一组简短的欢迎邮件。欢迎和小贴士邮件只在设置了 `EMAIL_POSTAL_ADDRESS` 时才会发送，并且每封都带有一键退订 |

## Casama Link

Casama Link 会把你的服务器连接到一个 Casama Cloud 工作区。请看 [Casama Link 概览](/guide/casama-link)。

| 名称                | 默认值   | 作用                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | （空）   | Casama Cloud 的地址：`https://api.casama.ai`。                             |
| `CASAMA_CLOUD_KEY`  | （空）   | 服务器的 Casama Link 密钥（`kcc_...`）。留空：Casama Link 关闭。服务器会把它保存到自己的 Vault 中一次，之后从那里读取。 |

Casama Cloud 模型不需要这两项。**设置 → 模型 → Casama Cloud**（或 `casama selfhost cloud-models on`）会自己把密钥存入 Vault，而且从不重启服务器。没有 `CASAMA_CLOUD_URL` 时，服务器会把 `CASAMA_LICENSE_SERVER`（默认 `https://api.casama.ai`）用作 Casama Cloud 的地址。

两项都设置后：

- 当密钥能发送通知且 `FCM_SERVICE_ACCOUNT` 为空时，通知会经由 Casama Cloud 发送；
- 如果密钥有 `computers` 范围，就可以使用 `casama-cloud` 电脑提供方；
- 如果密钥有 `models` 范围，工作区可以添加一个 OpenRouter 模型密钥，其 base URL 为 `<cloud>/link/v1/models`，密钥为 Casama Link 密钥。

请看[云电脑与额度](/self-hosting/casama-link-cloud)。

**远程访问。**`casama selfhost remote on`（或桌面 App 中的 **在手机上使用**）会写入下面的配置项以及上面两项，并更改地址和注册设置。请不要手动设置这些项；请看[会设置哪些内容](/self-hosting/remote-access#what-gets-set)。

| 名称                     | 默认值   | 作用                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`：服务器通过 Casama Link 保持一个公开地址，`connector` 容器会运行（Compose profile `link`），`turn` 容器会转发到 Casama Cloud 的中继。 |
| `CASAMA_INSTANCE_ID`     | （空）   | 这台服务器在 Casama Cloud 上的 ID。同一个 ID 会得到同一个地址。    |
| `CASAMA_LOCAL_URL`       | （空）   | 服务器本机上的地址，本机的 App 会继续使用它。 |
| `SIGNUP_INVITED_ONLY`    | （空）   | `true`：只有收到待接受工作区邀请的邮箱地址才能创建账号。需要注册钩子。 |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | 离开电脑时查看实时画面，`turn` 容器把机器人电脑的流量转发到的地址。它必须与 Casama Cloud 的中继一致。 |

Compose 还会为 API 设置 `CASAMA_LINK_TOKEN_FILE`（`/link/token`，API 在 `link` 卷上保存 connector 密钥的位置）和 `CONNECTOR_URL`（`http://connector:2000`，connector 的就绪检查）。

## 网站与域名

网站是放到网上、有自己地址的页面（请看[网站与域名](/guide/sites-and-domains)）。网站由页面端口提供服务（`PAGES_PORT`，Compose 中为 8790），与提供 `PAGES_URL` 的是同一个进程，按请求的主机名区分。

在你设置网站域名之前，网站地址处于关闭状态：

1. 选一个只用于网站的域名，绝不要用 App 或 API 的域名：那里的网站可能读取到 App 的 Cookie。例如 `sites.example.com`，或一个独立的域名。
2. 把一条通配符记录指向页面端口：把 `*.sites.example.com` 和 `sites.example.com` 指向服务器（或指向会把它们转发到 8790 端口的隧道或代理），并配上通配符证书。如果在 Cloudflare Tunnel 后面，一条指向 `http://api:8790` 的兜底入口规则就能覆盖所有地址。
3. 设置 `CASAMA_SITES_ZONE=sites.example.com` 并重启 API。

| 名称                | 默认值            | 作用                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | （空：关闭网站） | 网站域名。每个网站会得到 `https://<name>.<zone>`。            |
| `CASAMA_SITES_SERVER_IPV4` | （空）     | 大家连接自己的域名时，把根域名（`example.com`）指向的地址。 |
| `CASAMA_SITES_SERVER_IPV6` | （空）     | 同上，用于 IPv6。                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`：根域名的记录指向服务器，访问会被转到 `www`。`aname`：用户的 DNS 服务商在根域名上展平 CNAME（ALIAS/ANAME），根域名直接提供服务。 |
| `CASAMA_SITES_DOH_URLS` | Cloudflare 和 Google | 用于检查已连接域名记录的 DNS-over-HTTPS 解析器，以逗号分隔。 |

名称 `www`、`mail`、`api` 以及其他为服务器保留的名称不能被网站使用；以 `d-` 开头、后跟 16 个字符的名称也不能用，它们保留给已连接的域名。

### 已连接的域名

只要你的服务器能为任何主机名生成证书，大家就可以把网站放到自己的域名上。二选一：

- **自有边缘节点**（`CASAMA_SITES_OWN_EDGE=true`）：栈中的 Caddy 会在某个名称第一次被访问时生成证书，前提是先询问 API（`http://api:8787/internal/tls-ask`），API 只会对有效的网站地址或已证明所有权的域名主机说“可以”。同一个开关还会开启 Caddy 的兜底站点（`sites-edge-true.caddy`），所以它也会为你网站域名下的地址提供服务。80 和 443 端口必须能直接到达 Caddy，不能经过隧道。用户需要添加一条指向 `CASAMA_SITES_SERVER_IPV4`/`IPV6` 的 `A`/`AAAA` 记录（或一条指向你页面主机的 CNAME），以及一条证明域名归自己所有的 `TXT` 记录。
- **Cloudflare for SaaS**（三个 `CASAMA_SITES_CF_*` 配置项）：Cloudflare 会为你网站域名所在区域上的自定义主机名生成证书，你可以继续使用隧道。

| 名称                      | 默认值   | 作用                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`：由你自己的 Caddy 生成证书（按需 TLS）。        |
| `CASAMA_SITES_CF_ZONE_ID` | （空）   | 网站域名所在的 Cloudflare 区域，需开启 Cloudflare for SaaS。      |
| `CASAMA_SITES_CF_API_TOKEN` | （空） | 一个仅在该区域上拥有 SSL and Certificates: Edit 权限的令牌。            |
| `CASAMA_SITES_CF_API_URL` | Cloudflare 的 API | 仅用于测试。                                                 |

两者都没有时，不会提供 **使用你自己的域名**。通过 Casama 购买域名仅限 Casama Cloud，在自托管服务器上保持关闭，除非你设置了域名注册商账号（请看仓库中的 `docs/DOMAINS-RUNBOOK.md`）。

## 遥测与可观测性

| 名称                           | 默认值                                   | 作用                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | 设为 `on` 会每周发送一次匿名计数（见下文）。                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | 遥测数据的发送地址。                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto`（设置了 `SENTRY_DSN` 时用 Sentry，否则设置了 `POSTHOG_API_KEY` 时用 PostHog，否则不报告）、`sentry`、`posthog` 或 `none`。 |
| `SENTRY_DSN`                   | （空）                                   | 一个 Sentry 协议的 DSN：sentry.io、自托管的 Sentry 或 GlitchTip。                                                   |
| `POSTHOG_API_KEY`              | （空）                                   | 用于错误报告的 PostHog 项目密钥（`PRODUCT_ANALYTICS=on` 时也用于产品分析）。                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | 设为 `on` 会把产品事件和每日汇总发送到你的分析工具：PostHog、Google Analytics 4 或两者（Casama Cloud 开启了它）。至少需要其中一个的密钥。已选择退出的用户和工作区会被跳过。 |
| `ANALYTICS_PROVIDERS`          | （所有设置了密钥的提供方）                | 哪些提供方接收产品事件：`posthog`、`ga4`、`posthog,ga4` 或 `none`。留空则使用每个设置了密钥的提供方。 |
| `GA4_MEASUREMENT_ID`           | （空）                                   | Google Analytics 4（免费）：用于服务器事件的 Web 数据流的衡量 ID（`G-…`）。                       |
| `GA4_API_SECRET`               | （空）                                   | 该数据流的 Measurement Protocol API 密钥（管理 → 数据流 → 该数据流 → Measurement Protocol API 密钥）。 |
| `GA4_PROPERTY_ID`              | （空）                                   | 可选。GA4 媒体资源的数字 ID：配合下面的配置项，被彻底清除的账号也会从 GA4 中删除。            |
| `GA4_SERVICE_ACCOUNT_JSON`     | （空）                                   | 一个 Google 服务账号的 JSON 密钥，在该媒体资源上拥有 Editor 权限，用于执行这些删除。                              |
| `ANALYTICS_ENVIRONMENT`        | （`NODE_ENV`）                              | 分析和错误事件上的 `environment` 标签：`production`、`staging` 或 `development`。                       |
| `INTERNAL_EMAILS`              | （空）                                   | 你自己和测试账号的邮箱地址，以逗号分隔。它们的事件会被标记为内部（PostHog 中为 `is_internal`，Google Analytics 中为 `traffic_type=internal`），方便你过滤掉。这些地址永远不会发送给任何一个服务。 |
| `INTERNAL_EMAIL_DOMAINS`       | （空）                                   | 同上，用于整个域名（`example.com`）。匹配不区分大小写。                                           |
| `POSTHOG_PERSONAL_API_KEY`     | （空）                                   | 可选。一个带有 person 写入范围的 PostHog 个人 API 密钥：账号被彻底清除时，其在 PostHog 中的 person 和事件也会被删除。 |
| `POSTHOG_PROJECT_ID`           | （空）                                   | 上述密钥所属的 PostHog 项目。                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | 用于删除 person 的 PostHog 应用地址（你所在区域的地址或自托管地址）。                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | PostHog 的数据接收地址，用于其他区域或自托管的 PostHog。                                               |
| `LOG_LEVEL`                    | `info`                                    | API 和 worker 的日志详细程度：`debug`、`info`、`warn` 或 `error`。                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | （空）                                   | 把追踪数据发送到 OpenTelemetry 收集器。                                                                           |
| `LANGFUSE_BASE_URL`            | （空）                                   | Langfuse 地址。三个 Langfuse 配置项都设置后，运行会发送 LLM 追踪数据（工作区可以选择退出）。                   |
| `LANGFUSE_PUBLIC_KEY`          | （空）                                   | Langfuse 公钥。                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | （空）                                   | Langfuse 私钥。                                                                                                 |
| `METRICS_TOKEN`                | 自动生成                                 | `/metrics` 上 Prometheus 指标的 Bearer 令牌。没有它时，生产环境中的 `/metrics` 处于关闭状态。                     |

**遥测** 默认关闭，除非你主动开启。设置 `TELEMETRY=on` 后，worker 每周发送一次：一个随机实例 ID、Casama 版本，以及两个数字：过去 7 天内活跃的机器人数和用户数。除此之外什么都不发送：没有名称、邮箱、内容、密钥或地址。

**产品分析** 只发送到你指定的地方。每个提供方在设置了密钥后开启；`ANALYTICS_PROVIDERS` 可以用一行在其中选择（例如 `ga4` 表示只用 Google Analytics，`none` 表示保留密钥但全部停止）。GA4 只接收与个人关联的事件：工作区级别的事件和每日汇总只发往 PostHog。你自己构建的 App 只有在其 `client/config/telemetry.json` 指定了提供方时才会发送分析数据（请看 client 的 README）。

**错误报告** 在发出前会被清理：请求正文、请求头、Cookie 和用户信息都会被丢弃，看起来像密钥的值和邮箱会被遮盖。你自己构建的 App 还可以在 `client/config/telemetry.json` 中设置 `CRASHLYTICS_ENABLED=true`，向你自己的 Firebase Crashlytics 报告（iOS、Android 和 macOS）；它遵循 App 中的“共享用量数据”开关。

### 运行哪个崩溃报告工具

一个 App 同一时间只运行一个崩溃报告工具（D-417）：Sentry、Firebase Crashlytics 或 PostHog 错误追踪，或者都不运行。同时运行两个会争抢原生崩溃信号，还会把同一次崩溃拆到两个面板上。你的 App 构建决定了它能运行哪些：Sentry 需要 `SENTRY_DSN`，PostHog 需要 `POSTHOG_API_KEY`，Crashlytics 需要 `CRASHLYTICS_ENABLED=true` 和一个 Firebase 项目，并且只在 iOS、Android 和 macOS 上运行，而 `ERROR_REPORTING=none` 会排除所有工具。

你无需重新构建，就可以在 管理 → App 设置 的远程 App 设置中切换运行哪一个（[远程 App 设置](/self-hosting/operations#remote-app-settings)）：

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

键为 `default` 以及平台 `ios`、`android`、`macos`、`windows`、`linux` 和 `web`；值为 `sentry`、`crashlytics`、`posthog` 或 `none`。每次启动时，在任何报告工具启动之前，App 会这样选择：

1. 从上次检查时保存的设置中，取当前平台的值，否则取 `default`；
2. 如果没有设置，或者该构建无法在此平台上运行它，就用构建自身的 `ERROR_REPORTING`（`auto` 表示有 DSN 时用 Sentry，否则有密钥时用 PostHog）；
3. 如果构建也无法运行那个，就都不运行。

`none` 始终会关闭崩溃报告。更改会在半小时内送达 App，并在下次启动时生效；不认识此设置的 App 会忽略它。“共享用量数据”开关仍然可以关闭所选的报告工具。PostHog 的产品分析不受此设置影响。官方构建会把崩溃符号上传到它配置的每一个报告工具（scripts/upload-symbols.sh），所以切换后崩溃信息也不会无法解读。支持信息（设置 → 帮助与支持）会显示正在使用的报告工具。

## 备份与警报

这些由可选的 `backup` 和 `monitoring` profile 读取，而不是由服务器读取。运维页面中有详细说明。

| 名称 | 作用 |
| --- | --- |
| `CASAMA_BACKUPS` | 安装时用了 `--backups` 后为 `on`，这样重新运行安装程序会保留 `backup` profile。 |
| `BACKUP_*` | `backup` 容器上传的位置和时间。请看[异地备份](/self-hosting/operations#off-site-backups)。 |
| `ALERT_EMAIL` | Alertmanager 通过上面的 SMTP 设置发送警报邮件的地址。请看[警报](/self-hosting/operations#alerts)。 |
| `CASAMA_BACKUP_RECIPIENTS` | 由 `casama selfhost backup` 从你的 shell 读取，而不是从 `.env` 读取：用于 `--encrypt` 的 age 接收方。 |

## 密钥存储

机器人的具名密钥默认存放在你数据库中的 Supabase Vault 里。工作区管理员也可以在工作区设置 → **密钥存储位置** 中，用一个机器身份的客户端 ID 和密钥，把它们改存到 Infisical。这没有对应的服务器配置项。无论哪种方式，Casama 的其他凭证（模型密钥、连接令牌）都保存在 Vault 中。

## 加密密钥

静态加密会封存 Postgres 中的消息内容、运行事件、记忆、摘要、工单文本、页面和知识库。默认关闭，服务器有密钥后，由各工作区的所有者自行开启。

| 名称                               | 默认值         | 作用                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | （自动生成）     | 用于封装工作区密钥的服务器密钥：32 字节，base64。除非设置了 KMS，否则 `install.sh` 会生成一个；请备份它。 |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | （空）         | 轮换期间的旧密钥，以逗号分隔。                                                                  |
| `CONTENT_KMS_KEY_ID`               | （空）         | 改用 AWS KMS：密钥的 ID 或 ARN。                                                                       |
| `CONTENT_KMS_REGION`               | （空）         | KMS 密钥所在的区域。                                                                                           |
| `AWS_ACCESS_KEY_ID`                | （空）         | 用于 KMS 的 AWS 凭证。                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | （空）         | 用于 KMS 的 AWS 凭证。                                                                                        |
| `AWS_SESSION_TOKEN`                | （空）         | 可选，用于临时凭证的会话令牌。                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto`（关闭）    | 设为 `on` 时，只为开启了静态加密的工作区存储健康数据。                                         |

::: danger 备份密钥
没有密钥，加密内容就无法读取。请在服务器以外的地方保留一份副本。
:::

**轮换服务器密钥：**

1. 用 `openssl rand -base64 32` 生成新密钥。
2. 把当前值移到 `CONTENT_ENCRYPTION_KEY_PREVIOUS`，把新密钥放进 `CONTENT_ENCRYPTION_KEY`。
3. 运行 `casama selfhost up`。
4. 至少等待一小时。worker 每小时的维护会重新封装所有仍在使用旧服务器密钥的工作区密钥。所有者也可以在工作区设置中立即轮换自己的工作区。
5. 删除 `CONTENT_ENCRYPTION_KEY_PREVIOUS`，然后再次运行 `casama selfhost up`。

轮换会重新封装工作区密钥和个人的“关于你”密钥，但不会重写数据行。搜索无法查看被封存的文本：记忆和知识库搜索只使用嵌入向量，而它们保持不加密。

**如果数据库泄露了：**只轮换服务器密钥是不够的，因为数据库副本加上旧的服务器密钥仍然能打开旧的数据密钥。还需要替换数据密钥：

1. 按上述方法轮换服务器密钥。
2. 以实例所有者身份调用 `POST /v1/admin/encryption/replace-keys`。它会替换每个工作区的数据密钥和每个人的“关于你”密钥。工作区所有者也可以用 `POST /v1/orgs/{id}/encryption/replace-key` 对单个工作区执行同样的操作。
3. worker 会在后台用新密钥重新加密每一行，每列每分钟 500 行。数据行在服务器中解密并重新加密，绝不会在 Postgres 中进行，整个过程中都能正常读取。工作区的加密状态会一直显示 `rekeying: true`，直到完成。
4. 旧密钥会在最后一行迁移 15 分钟后、数据库中不再有任何用它加密的值时被删除。

已泄露副本中的内容，对持有它的人来说仍然可读；替换密钥能保护此后的一切。

## 审计转发与企业功能

SAML 单点登录、审计日志导出和审计日志转发需要包含这些功能的商业版许可证（年度许可证会附带单点登录和审计转发）。密钥填在 `CASAMA_LICENSE_KEY` 中，或在 App 中输入；请看[许可证](/self-hosting/licenses)。另请看[审计日志转发](/self-hosting/operations#audit-log-forwarding)。

## 隐私与保留

| 名称                           | 默认值   | 作用                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | 从请求删除账号到彻底清除之间的天数（0 到 30）。                                            |

已删除的账号会与其单独拥有的工作区以及电脑快照一起被彻底清除。运行事件按每个工作区的保留设置保存（默认 180 天）。请看[隐私](/guide/privacy)。

## 高级设置

服务器和监管程序会读取这些项，但自带的 compose 文件不会传入它们。请把它们加到安装文件夹中 compose 文件对应服务的 `environment:` 下。更新会替换该文件，所以请记下你的修改。API 和 worker 共用顶部的 `x-casama` 块：

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

然后在 `.env` 中设置值，并运行 `casama selfhost up`。更新会替换 compose 文件，所以更新后请重新应用你的修改。

**API 和 worker：**

| 名称                       | 默认值             | 作用                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | 通过桌面伴侣程序，把大家自己的电脑用作机器人电脑。                         |
| `EMBEDDINGS`               | `auto`              | `auto` 会在工作区有 OpenAI 密钥时用它为记忆生成嵌入；`none` 只使用全文搜索。 |
| `AI_GATEWAY_PROVIDERS`     | （全部）               | 只让部分提供方使用 AI Gateway，以逗号分隔：`openai`、`anthropic`、`google`、`xai`、`openrouter`。 |
| `TRACE_URL_TEMPLATE`       | （空）             | 包含 `{trace_id}` 的追踪查看器链接，显示在运行时间线上。                          |
| `TURN_TLS_PORT`            | （空）             | 同时在这个端口上提供 `turns:` 地址。自带的中继不提供 TLS。              |
| `CONTENT_KMS_ENDPOINT`     | （AWS 的）             | 自定义的 KMS 端点，例如 VPC 端点。                                            |
| `MODEL_PRICES_URL`         | OpenRouter 的模型列表 | worker 每天读取一次模型价格的地址，用于运行和预算中显示的费用。设为 `off` 则只使用内置价格表。 |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | 实时通话使用的 Gemini Live 模型（工作区有 Google AI 密钥时使用）。   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`、`VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | 实时通话何时裁剪：对话超过触发值后，会丢弃最早的轮次，直到剩下目标值。双方对话大约每分钟 1,500 个 Token，所以默认值会在对话约五分钟后裁剪，并保留最后两分钟。Gemini Live 每一轮都会按到目前为止的整段通话计费，所以数值越低，长通话越便宜；数值越高，机器人能记住的通话内容越多。机器人的指令和工具不计算在内；无论如何它们都会随每一轮发送。两者都必须至少为 `1000`，且目标值要低于触发值。 |
| `PDF_CHROMIUM_PATH`        | （空：关闭 PDF 导出） | API 自身镜像中的 Chromium 可执行文件，在 `PDF_RENDERER_URL` 为空时使用。Chromium 无法在普通容器中保留自己的沙盒，所以建议使用[边车容器](#page-pdfs)。 |
| `COMPOSIO_WEBHOOK_SECRET`  | （空）             | 订阅 `<PUBLIC_API_URL>/hooks/composio` 的 Composio webhook 的签名密钥。有了它，通过 Composio 连接的应用中有新邮件或日历变化时，机器人会提前开始主动消息扫描；没有它，扫描按原计划进行。 |
| `SLACK_CLIENT_ID`、`SLACK_CLIENT_SECRET`、`SLACK_SIGNING_SECRET` | （空：粘贴 Bot 令牌） | 你自己的 Slack 应用，用于一键把机器人安装到 Slack 工作区（manifest 在 `infra/slack/` 中）。没有它们时，大家用 Bot 令牌连接 Slack。请看[聊天应用](/guide/chat-apps)。 |

**监管程序：**

| 名称                   | 默认值         | 作用                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | 每台新电脑的 CPU 数。                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | 机器有空闲 CPU 时，单台电脑最多可用的 CPU 数；机器繁忙时，它的份额仍按其规格分配。 |
| `DEFAULT_PROVIDER`     | `docker`        | 请求默认提供方的电脑所用的提供方。请看[电脑提供方](/self-hosting/computers)。 |
| `STREAM_IDLE_STOP_MS`  | `60000`         | 最后一位观看者离开后，实时画面推流程序继续运行的时长。               |
| `OBJECT_STORE`、`S3_*` | 文件系统      | 请看[对象存储](#object-storage)。                                                    |
| 提供方配置项      | （无）          | 请看[电脑提供方](/self-hosting/computers)。                                        |

**出站代理：**

| 名称                    | 默认值   | 作用                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | （空）   | 在内置私有地址段之外，为电脑额外拦截的地址段。 |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | 在 `EGRESS_ABUSE=on` 时：单台电脑每分钟可以向同一主机新建的连接数。超过时代理会返回 429（`X-Casama-Egress: flood`）并上报洪泛；一小时内三次会暂停该工作区。设为 `0` 则关闭。 |
| `EGRESS_UPLOAD_MBPS`    | `50`      | 在 `EGRESS_ABUSE=on` 时：每台电脑的上传上限，单位 Mbit/s，约为一分钟的平均值（10 秒以内的突发流量全速通过）。超过时，代理会放慢从电脑读取数据的速度，而不是切断连接。下载不受限制。设为 `0` 则关闭。 |

**仅用于测试和开发。**服务器还会读取一些让它指向模拟服务或录制模型调用的配置项。切勿在真实服务器上设置它们：`APP_CHECK_JWKS_URL`、`APP_CHECK_ISSUER_BASE`、`APNS_URL`、`CASAMA_LICENSE_PUBLIC_KEY`、`CASAMA_LINK_CF_API_URL`、`CASAMA_LINK_TURN_API_URL`、`CASAMA_MAX_OUTPUT_TOKENS`、`CASAMA_MODEL_FIXTURES`、`CASAMA_MODEL_RECORD`、`CHATGPT_API_URL`、`CHATGPT_AUTH_URL`、`COMPOSIO_API_URL`、`DODO_API_URL`、`GITHUB_API_URL`、`REVENUECAT_API_URL`、`SLACK_API_BASE`、`DISCORD_API_BASE`、`DISCORD_GATEWAY_URL`、`STRIPE_API_URL`、`TREG_API_URL`、`TWILIO_API_URL` 和 `UNSPLASH_API_URL`。`FFMPEG_PATH`、`SKILLS_CATALOG_DIR` 以及监管程序的 `EGRESS_PROXY_PORT` 和 `NAME_PREFIX` 由镜像内部或 Compose 设置；请不要改动。

## 相关内容

- [自托管](/self-hosting/)
- [运维](/self-hosting/operations)
- [电脑提供方](/self-hosting/computers)
- [故障排查](/self-hosting/troubleshooting)
- [隐私](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [在手机上使用你的服务器](/self-hosting/remote-access)
