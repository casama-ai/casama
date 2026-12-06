# 运维你的服务器

本页介绍运行中的 Casama 服务器的日常工作：更新、备份、监控、日志、审计日志转发和扩容。命令使用 [Casama CLI](/develop/cli)，它为你的安装封装了 `docker compose`。

## 常用命令

在安装文件夹中运行这些命令，或者传入 `--dir ~/casama`（或设置 `CASAMA_SELFHOST_DIR`）。

| 任务          | 命令                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| 状态        | `casama selfhost status`                                                      |
| 日志          | `casama selfhost logs -f`（api 和 worker），或指定服务：`logs migrate supervisor` |
| 启动         | `casama selfhost up`                                                          |
| 停止          | `casama selfhost down`（数据会保留）                                         |
| 更新        | `casama selfhost update`                                                      |
| 许可证       | `casama selfhost license`（请看[许可证](/self-hosting/licenses)）            |
| 备份       | `casama selfhost backup --out /backups`                                       |
| 恢复       | `casama selfhost restore /backups/<timestamp>`                                |
| 手机访问  | `casama selfhost remote status`（请看[在手机上使用你的服务器](/self-hosting/remote-access)） |

如果你愿意，大多数命令都有对应的普通 Compose 命令。在安装文件夹中运行：

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` 会停止整套服务，但不会动正在运行的机器人电脑，因为它们是监管程序在 Compose 之外创建的。下次 `up` 之后，worker 会归档并停止已空闲 5 分钟的电脑。

::: danger 不要删除卷
`docker compose down -v` 会删除数据库、电脑归档和证书。CLI 永远不会传入 `-v`。
:::

## 服务商用量

实例所有者可以打开 **Admin → Costs**（管理 → 费用），查看服务器在任意时段的花费：按服务、按服务器自己的每个密钥（显示配置项名称，绝不显示值）、按应用或 MCP 服务器、按功能、模型和工作区，并可导出为 CSV。数字会标注为计量、计数、固定或估算；日期为 UTC。如果提供方会报告自己的用量（OpenRouter 会按密钥报告），该标签页会把那个数字显示在服务器数字旁边。

实例所有者可以打开 **管理 → 供应商**，查看提供方的配额、预付余额和续订日期。请把已购买的额度和续订日期设置为与你自己的账号一致。计数用量从安装监控时开始；无法追溯此前的调用。

读数为 **未知** 表示检查失败，并不代表提供方还有余额。没有监控凭证的提供方需要先设置，才能报告余额。购买额度和更换提供方方案仍需在提供方的账单页面上操作。

在可行的情况下，用量读取程序会使用单独的监控凭证：

| 提供方 | 配置项 |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | 已有的 `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`、`VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | 已有的域名注册商凭证 |
| Google Maps | `GOOGLE_USAGE_SA_JSON`、`GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`、`VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`、`VENDOR_HERE_KEY_SECRET`、`VENDOR_HERE_REALM`、`VENDOR_HERE_FEATURE_ID` |

请把凭证保存在你的密钥存储中。MapTiler 服务令牌拥有账号的完全访问权限；提供之前请考虑这个范围。Google Maps 监控必须筛选计费的瓦片方法；统计会话或视口请求会高估瓦片用量。读取程序默认使用已验证的瓦片方法 `maps_api.tas.TileService.GetTileMedia`。

把 `VENDOR_ALERT_EMAILS` 设为以逗号分隔的警报接收人。未设置时，警报会发给 `INSTANCE_ADMIN_EMAILS`，该列表为空时则发给第一个实例账号。邮件通过已配置的事务性发件人及其备用通道发送。计数涵盖通过此服务器发起的调用；Supabase Auth 直接发送的 ZeptoMail 邮件不计入。

## 更新

```sh
casama selfhost update
```

它会先备份，拉取新版本的镜像，执行数据库迁移，启动新版本并检查健康状况。如果检查失败，会恢复到你之前运行的镜像。请看[更新与回滚](/self-hosting/updates)。

**更新期间大家会注意到什么。**几乎没有。API 重启时，Caddy 会先挂起新的请求（最多 30 秒），等 API 能响应后再转交，所以 App 只会稍等片刻，而不会报错；只有在那几秒内发送的超过 4 MiB 的上传会失败。正在停止的 API 会让正在处理的请求完成（`API_DRAIN_SECONDS`），并通知实时画面、终端、桌面 App 和语音通话它正在重启，让它们自行重新连接。worker 会完成每个机器人当前的步骤（`WORKER_DRAIN_SECONDS`），新的 worker 会从那一步接着完成每个运行。如果某个运行在等待别人时代码发生了变化，会由同一聊天中的一个新运行接手。通过 Twilio 的电话会在 API 重启时结束。

注意：

- 迁移会在每次启动时由一次性的 `migrate` 服务自动按顺序执行，每个只执行一次。它们记录在 `public.casama_migrations` 中。
- 正在运行的电脑会继续使用启动时的镜像。休眠会归档电脑的主文件夹并删除其容器，唤醒时会用当前镜像创建一个新容器，所以每台电脑会在下次休眠并唤醒或重启时用上新镜像，同时保留它的文件、登录状态和设置。其中的工具（agent-browser、Playwright 等）也是这样保持最新的：它们固定在镜像中，随新版本一起到来，绝不会在运行中的电脑内部更新。从不空闲满 5 分钟的电脑会一直使用旧镜像，直到重启。使用旧镜像的预热池电脑会在一分钟内被替换。
- 运行可以在重启后继续。等待批准、密钥或接管的运行会在更新后继续，等待的时间不计入运行的 30 分钟上限。如果某个运行记录的步骤与新代码不再匹配，它会以“等待期间 Casama 已更新”结束。worker 停止时正在执行的操作不会被盲目重复：查询和低风险工具会重新运行，其他操作则会告诉机器人 Casama 在执行期间重启过，让它先检查一下。工作流结束两分钟后仍标记为进行中的运行会被标记为失败。
- 开启远程访问时，更新会保持 `connector` 运行：它会从 `.env` 读取 `CASAMA_REMOTE_ACCESS`。

### 镜像

每个版本都会在 `images.env` 中按 digest 固定它的镜像。这些镜像是公开的，用 cosign 签名，为 `linux/amd64` 和 `linux/arm64` 构建，无需登录镜像仓库：

| 镜像 | 是什么 |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API 和 worker（Casama Engine） |
| `ghcr.io/casama-ai/engine-supervisor` | 沙盒监管程序（Casama Engine） |
| `ghcr.io/casama-ai/engine-migrate` | 数据库迁移（Casama Engine） |
| `ghcr.io/casama-ai/egress-proxy` | 电脑访问互联网的唯一通道 |
| `ghcr.io/casama-ai/turn` | 实时画面中继 |
| `ghcr.io/casama-ai/connector` | Casama Link 的 connector（远程访问） |
| `ghcr.io/casama-ai/backup` | 定时备份容器 |
| `ghcr.io/casama-ai/computer-headless`、`computer-desktop` | 机器人电脑 |

每个镜像都带有版本号标签（例如 `2026.11.26-c20edba`）和 `latest`。

## 备份你的服务器

```sh
casama selfhost backup --out /backups
```

每次运行都会写入一个带时间戳的文件夹，例如 `/backups/2026-11-11T09-30-00`，其中包括：

| 文件              | 内容                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | 整个数据库（`pg_dump` 自定义格式）                    |
| `objects.tar.gz`  | 来自 `objects` 卷的电脑归档和检查点     |
| `library.tar.gz`  | 来自 `library` 卷的资料库保存的文件，以及聊天中的图片、视频和声音（为空时不包含） |
| `env`             | `.env` 的副本，包含所有密钥                               |
| `vault-key`       | 数据库的 Vault 根密钥。没有它，转储中保存的密钥（模型密钥、应用登录信息）在另一台机器上无法读取 |

`--out` 默认为当前目录下的 `casama-backups`。使用 S3 对象存储时，归档只涵盖本地卷，所以请用存储服务商的工具备份存储桶。

`library.tar.gz` 与定时[异地备份](#off-site-backups)写入的是同一个文件，所以 `casama selfhost restore` 两者都能使用。在加入它之前做的备份照常恢复，只是不包含资料库的文件。

### 加密备份并保留固定数量

备份中包含你服务器的所有密钥，所以在它们离开机器之前请先加密。Casama 使用 [age](https://age-encryption.org)。

1. 安装 age（`apt install age` 或 `brew install age`）。
2. 在另一台机器上创建密钥对：

   ```sh
   age-keygen -o backup.key
   ```

   它会打印出公钥（`age1...`）。不要把 `backup.key` 放在服务器上。

3. 带加密和保留策略进行备份：

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| 选项                 | 作用                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | 备份文件夹的存放位置（默认 `casama-backups`）。                                               |
| `--encrypt`            | 用 age 加密每个文件（`postgres.dump.age` 等），并删除明文。             |
| `--recipient <key>`    | 用于加密的 age 公钥（`age1...`）或 SSH 公钥。可重复使用以添加多个。                    |
| `--keep <n>`           | 在 `--out` 中只保留最新的 n 个备份。                                                         |
| `--keep-days <n>`      | 删除超过 n 天的备份。同时使用 `--keep` 时，只有两个条件都不满足的备份才会被删除。    |

`CASAMA_BACKUP_RECIPIENTS`（以逗号分隔）可以代替 `--recipient`。保留策略只会删除 CLI 自己写入的带时间戳的文件夹。

### 定时备份

用 cron 每天运行备份，并把文件夹复制到机器之外。例如，在一个能运行 Docker 的用户的 crontab 中：

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

然后用你常用的工具把 `/backups` 同步到其他存储。

### 异地备份

安装程序选项 `--backups` 会启动一个 `backup` 容器，每天执行这些操作，无需 cron。它会转储数据库、资料库的文件，以及（可选的）电脑归档，用 age 加密每个文件，再把文件夹上传到任意兼容 S3 的存储桶（Cloudflare R2、AWS S3、Backblaze B2、MinIO）。只有设置了 `BACKUP_AGE_RECIPIENTS` 时才会包含 `.env` 和 Vault 密钥（`vault-key`），所以请设置它：没有 Vault 密钥，在另一台机器上恢复时会丢失所有已保存的密钥。如果加密失败，文件夹会被删除，不会上传任何内容。

| 配置项 | 作用 |
| --- | --- |
| `BACKUP_S3_BUCKET` | 存储桶名称。留空则只把备份保存在本地的 `backups` 卷中。 |
| `BACKUP_S3_ENDPOINT` | R2 用 `https://<account>.r2.cloudflarestorage.com`。AWS 留空。 |
| `BACKUP_S3_REGION` | R2 用 `auto`。AWS 用存储桶所在区域。 |
| `BACKUP_S3_ACCESS_KEY_ID`、`BACKUP_S3_SECRET_ACCESS_KEY` | 存储桶的密钥。 |
| `BACKUP_S3_PREFIX` | 存储桶中的文件夹（默认 `casama`）。 |
| `BACKUP_TIME` | UTC 时间的 `HH:MM`（默认 `03:30`）。 |
| `BACKUP_KEEP_DAYS` | 删除超过这么多天的备份（默认 `30`）。 |
| `BACKUP_AGE_RECIPIENTS` | 以逗号分隔的 age 公钥（`age1…`）或 SSH 公钥。 |
| `BACKUP_OBJECTS` | 设为 `true` 以包含电脑归档（在存储桶中为增量备份，见下文）。 |
| `BACKUP_PING_URL` | 每次成功后调用。失败后会在末尾加上 `/fail`。 |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**电脑归档在存储桶中是增量备份。**归档一旦写入就不会改变，所以每个归档只上传一次，单独加密，存放到 `<prefix>/objects/`。每晚的文件夹中改为存放 `objects-manifest.txt`，即当晚存在的归档名称。在服务器上被删除的归档会移到 `<prefix>/objects-deleted/<date>/`，并在 `BACKUP_KEEP_DAYS` 之后删除，所以每一个保留下来的夜晚都仍然可以完整还原。没有存储桶时，每个本地备份都会保留一个完整的 `objects.tar.gz`。

要读取备份，`fetch` 会把某一晚的备份下载到一个文件夹中，供[恢复](#restore)使用。有了你的 age 密钥，它会解密每个文件，并把电脑归档打包成 `objects.tar.gz`：

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

手动检查转储：`age -d -i backup.key -o postgres.dump postgres.dump.age`，然后 `pg_restore --list postgres.dump`。

### 恢复

`restore` 会用备份替换当前数据。

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

它会停止 API 和 worker，放入备份的 Vault 密钥并重启数据库以加载它，以数据库管理员用户身份用 `pg_restore --clean` 恢复数据库（这样登录账号和已保存的密钥会连同其所有者一起恢复），把电脑归档解压到 `objects` 卷，把资料库的文件（`library.tar.gz`，来自任一种备份）解压到 `library` 卷，然后重新启动整套服务。

如果服务器的[加密密钥](/self-hosting/configuration#encryption-keys)在备份之后有变化，请把备份时的 `CONTENT_ENCRYPTION_KEY` 放回去（或保留在 `CONTENT_ENCRYPTION_KEY_PREVIOUS` 中），否则被封存的内容将无法读取。

在加入 `vault-key` 之前做的备份没有这个密钥。它可以在原来的机器上正常恢复；在新机器上，已保存的密钥（模型密钥、应用登录信息）需要重新输入。

`restore` 不会修改 `.env`。要恢复到新机器上：

1. 在新机器上安装同一个版本（请看[安装到服务器上](/self-hosting/server)）。
2. 把备份中的 `env` 文件复制为 `.env`（如果已加密，先用 `age -d -i backup.key -o .env env.age` 解密）。
3. 在安装文件夹中运行 `./install.sh`。它会保留那个 `.env`，所以新的服务栈会使用相同的密钥。你的许可证会随新机器一起迁移：请看[换到新电脑](/self-hosting/licenses#moving-to-a-new-computer)。
4. 运行 `casama selfhost restore <backup-folder>`。

::: warning 测试你的恢复
备份包含数据库、电脑归档和 `.env`。它不包含其他 Docker 卷（例如保存数据库自身配置的 `db-config`，或 Caddy 的证书）。请不时在一台备用机器上恢复一次，检查能否登录、机器人能否用已保存的模型密钥回答，以及电脑能否带着它的文件唤醒。
:::

## 监控

`monitoring` profile 会增加 Prometheus、node-exporter 和一个 Grafana 面板。

1. 开启：

   ```sh
   ./install.sh --monitoring
   ```

   或者把该 profile 加到正在运行的服务栈中：

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana 在服务器上监听 `127.0.0.1:3001`。在你的电脑上开一个 SSH 隧道：

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. 打开 `http://localhost:3001`，以 `admin` 身份用 `.env` 中的 `GRAFANA_ADMIN_PASSWORD` 登录。**Casama overview** 面板已经预先配置好。

Prometheus 保留 30 天的数据，不在主机上对外发布。它在服务栈内用 `METRICS_TOKEN` 抓取 API 的 `/metrics`，并通过 node-exporter 抓取主机指标。

### 指标

API 在 `/metrics` 上提供 Prometheus 指标，需要 Bearer 令牌（`METRICS_TOKEN`）。Caddy 不会路由 `/metrics`，所以只能在服务栈内访问。每次抓取时都会根据 Postgres 计算这些值。

| 指标                                  | 衡量内容                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | 过去 15 分钟内创建的运行，按状态区分          |
| `casama_run_failure_ratio_15m`          | 过去 15 分钟内，失败的运行占已结束运行的比例       |
| `casama_time_to_first_token_seconds`    | 从运行开始到第一个模型 Token 的时间，p50 和 p95，过去一小时  |
| `casama_computer_start_seconds`         | 电脑启动或唤醒的时间，p50 和 p95，过去一小时     |
| `casama_computers`                      | 按状态区分的电脑数                                      |
| `casama_cost_per_run_usd`               | 过去一小时内已完成运行的平均费用               |
| `casama_queue_depth`                    | 排队中和运行中的工作流，按队列区分                  |
| `casama_http_requests_total`            | 按状态区分的 API 响应                                 |
| `casama_http_request_seconds_sum`、`_count` | API 总响应时间和已计时的响应数         |

### 警报

该 profile 的警报规则：

| 警报                          | 触发条件                                                         | 严重程度 |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | 15 分钟内超过 5% 的运行失败（至少 20 个已结束），并持续 5 分钟 | 紧急     |
| `CasamaSandboxMemoryHigh`      | 某台主机的内存使用超过 85% 并持续 10 分钟                          | 紧急     |
| `CasamaTimeToFirstTokenSlow`   | 首个 Token 时间的 p95 超过 3 秒并持续 15 分钟          | 警告     |
| `CasamaQueueBacklog`           | 超过 200 个运行在等待，并持续 10 分钟                     | 警告     |
| `CasamaApiDown`                | Prometheus 连续 2 分钟无法抓取 API                      | 紧急     |
| `CasamaDiskFilling`            | 某个磁盘使用超过 85% 并持续 15 分钟                             | 紧急     |

该 profile 包含 Alertmanager。在 `.env` 中设置 `ALERT_EMAIL` 后，警报会通过与登录邮件相同的 SMTP 服务器（`SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS`，发件人为 `SMTP_ADMIN_EMAIL`）发送到该地址。没有 `ALERT_EMAIL` 时，警报只显示在 Prometheus 中。

### 保持服务器正常运行的限制

- **机器人电脑的内存：**如果尚未设置，安装程序会把 `COMPUTER_HOST_MEMORY_GB` 设为机器内存减去 4 GB（至少 2 GB）。超出后，新电脑会以 `capacity_full` 等待启动，而不会挤占数据库的资源。可以在 `.env` 中修改这个数字；没有记录规格的电脑按 `COMPUTER_MEMORY_MB`（默认 2,048）计算。请看[服务器容量](#server-capacity)。
- **日志：**每个 Casama 容器最多保留 5 个 20 MB 的日志文件，每台机器人电脑最多 3 个 10 MB 的。
- **worker 的健康状况：**worker 的每分钟心跳 3 分钟没有运行时，worker 容器会被标记为不健康；`casama selfhost status` 会显示出来。
- **每台电脑的磁盘：**在普通的 Docker 存储上没有上限。硬性限制需要在沙盒主机上使用 XFS 项目配额；`CasamaDiskFilling` 会在磁盘写满之前发出警告。

### 服务器容量

worker 每 5 分钟采样一次主机：可用内存、负载、磁盘用量，以及正在运行的机器人电脑占用的内存。样本保留 90 天。

在 **设置 → Admin console** 中，**Server capacity**（服务器容量）卡片会显示电脑内存与 `COMPUTER_HOST_MEMORY_GB` 的对比、可用内存、磁盘和负载、30 天内的每日峰值、被拒绝的电脑启动次数，以及按当前趋势还有几周会满。没有设置预算时，它会显示“Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

实例所有者（`INSTANCE_ADMIN_EMAILS`，否则为第一个账号）会在 App 的收件箱中、通过推送和邮件（Resend 或 SMTP）收到警报，每种警报每天最多一次：

| 警报          | 触发时机                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| 提前预警  | 过去 7 天中有 3 天，电脑的每日峰值超过预算的 60% |
| 已满           | 因预算已满，有电脑启动被拒绝                 |
| 内存不足     | 主机可用内存低于 1.5 GB 并持续 10 分钟                             |
| 磁盘           | 磁盘使用超过 80%                                                |

这些警报不需要 monitoring profile。它们的推送需要服务器自己的 `FCM_SERVICE_ACCOUNT`；对于已通过 Casama Link 关联但没有它的服务器，警报只会送达收件箱和邮件。

### 管理控制台

实例所有者可以在 **设置 → 管理控制台** 中看到健康摘要：数据库、worker、沙盒监管程序、实时画面中继、个人电脑、邮件、错误报告、许可证和遥测，每一项都显示是否已配置且运行正常，此外还有[服务器容量](#server-capacity)卡片。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

**Usage margin**（用量利润）卡片适用于用自己的密钥收取额度的服务器（`BILLING_ENABLED`）。它会显示 7 天、30 天或 90 天内向用户收取的费用、提供方向服务器收取的费用（包括 OpenRouter 5.5% 的手续费），以及利润。这些数据会按类别和前 20 个工作区分别列出。电脑时长按 `COMPUTER_RATES` 中提供方的费率计算（在你自己的 Docker 主机上，请把它设为这台机器的实际成本；Admin → Pricing（管理 → 定价）只会改变向工作区收取的费用）。使用服务器自己的提供方进行的网页搜索，以及因运行失败而退回的用量，即使没有收费也会计入成本。没有记录成本的收费（较旧的行）会单独列出，不计入利润。同样的数字也可以通过 `GET /v1/admin/margin?days=30` 获取。

开启 **设置 > 在回复中显示用量** 后，实例所有者看到的回复明细中还会显示该回复的服务器成本和利润，每一行都有。其他人都看不到这些数字：API 会把它们去掉，成员也无法读取用量表中的成本列。

### 决策模型

决策模型不负责写作；它会在远不到一秒内回答简短的是非判断，Casama 可以在自身规则之外再询问它（D-454）。每种用途在你设置之前都是 **关闭** 的，关闭或处于影子模式时不会对任何人产生影响。它需要服务器共享的 OpenRouter 密钥（`CLOUD_MODEL_UPSTREAM_KEY`）；没有的话会保持关闭。

| 用途 | 开启后的作用 |
|---|---|
| `scan_gate` | 当新邮件、日历和看板条目显然没有值得告知的内容时，不调用模型就结束主动消息扫描（每个机器人最多连续 3 次） |
| `reply_check` | 当一次简短运行的回复看起来夸大了自己做过的事时，把它交给现有的“是否夸大”检查；显然没有需要记住的内容时，跳过记忆处理；把明确的“那不对”算作一次纠正，用于技能学习 |
| `push_score` | 把对方此刻不太可能想看的普通建议留到下一次简报。紧急的建议从不会被暂缓 |
| `tool_gate` | 把与用户要求不符的对外操作变成一次批准请求。它只会增加请求，不会影响完全访问 |
| `long_run` | 让一直在重复自己的运行提前交出已有的成果 |
| `effort` | 让简单的聊天消息以低强度思考 |
| `watcher_gate` | 对显然不满足条件的监视变化，不启动运行 |

每种用途可设为 `off`、`shadow`（会询问影子模型，并把它们的回答记录在实际发生的情况旁边，但不会据此执行任何操作）或 `on`（所选模型有把握的回答会被执行）。用 `GET` 和 `PUT /v1/admin/decisions` 设置（仅限所有者）；`GET /v1/admin/decisions/results?days=14` 会按模型和从 0.05 到 0.95 的每个阈值，显示它本会执行多少次，以及其中有多少次是错的。日志只以数字形式保存回答，从不保存内容，保留 90 天。

请先把你使用的每个模型加入 OpenRouter 密钥的白名单（如有）。影子调用会被记录，但不向工作区收费；设置了 `BILLING_ENABLED` 时，已开启用途的调用会像其他后台调用一样收费。

### 用户评价

在 **设置 → 管理控制台 → 用户评价** 中，实例所有者可以保存真实用户对该服务器服务的简短评价，每条都附有对方逐字同意的内容。评价只有在 **已上线** 后才会显示，而且只显示在你选择的位置：App 中的登录页面和方案页面（至少要有两条已上线的评价，否则不显示），以及你用公开接口 `GET /v1/testimonials` 构建的任何网站（无需登录，缓存一小时；它返回评价内容、显示的姓名和角色、星级、来源和标签，绝不返回邮箱、账号或同意记录）。

- 没有同意文本，或者评价文字以 `[PLACEHOLDER` 开头时，评价无法上线。
- **已撤回** 会下架评价，但保留同意记录（App 中的副本会在一天内刷新）；删除则会永久移除。已撤回的评价只有在获得新的同意后才能恢复，而且在其账号正在删除时绝不会恢复。删除账号会立即撤回与之关联的评价。
- 凡是因评价而获得好处的人（免费月份、与评价挂钩的折扣），都会带有一个标签，例如“已获得折扣”。
- App 还可以在用户有良好体验后问一句：“喜欢 Casama 吗？用一句话告诉我们。”在你于[远程 App 设置](#remote-app-settings)中开启远程开关 `testimonial_ask` 之前，它是关闭的。用户提交的内容会作为草稿保存（每人每 90 天一条），绝不会自动显示。

### 远程 App 设置

在 设置 → 管理控制台 → **App 设置** 中，实例所有者无需发布新版本，就能修改所有已安装的 App。设置为 JSON：

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`：某个平台上低于此版本的 App 会显示 **是时候更新 Casama 了**，而不是 App 本身，并带有一个指向该平台 `update_urls` 的 **更新** 按钮。平台：`ios`、`android`、`macos`、`windows`、`linux`、`web`。
- `maintenance`：`{ "message": "Back at 3 pm UTC." }` 会用这条消息覆盖所有 App，直到它再次变为 `null`。
- `announcements`：最多 10 条横幅。每条都有 `id`、`title`、可选的 `body`、`url`、`level`（`info` 或 `warning`）、一个时间窗口、`platforms` 以及 `min_version` / `max_version`。在某台设备上关闭的横幅会在该设备上保持关闭。
- `flags`：App 按名称读取的开关。
- `links`（D-372）：按名称替换 App 打开的链接。值必须是 `https://`；未填写的名称继续使用 App 自带的链接。名称：`status`、`docs`、`terms`、`privacy`、`domain_terms`、`chatgpt_usage`、`openrouter_keys`、`gemini_keys`、`composio_keys`、`pipedream_keys`、`manage_subscription_app_store`、`manage_subscription_play`、`docker_linux`、`docker_mac_arm64`、`docker_mac_amd64`，以及介绍短片（D-459）：`intro_video`（16:9 短片）、`intro_video_vertical`（手机竖握时的 9:16 版本；没有它时手机播放 `intro_video`），以及 `intro_video_youtube` / `intro_video_youtube_vertical`（播放器中的 **在 YouTube 上观看**）。以 `.mp4`、`.m4v`、`.mov`、`.webm` 或 `.m3u8` 结尾的短片链接会在 App 自带的播放器中播放；其他链接（例如 YouTube 页面）会在浏览器中打开。把 `intro_video` 开关设为 `false` 会在新聊天中隐藏短片那一行。
- `prompts`（D-372）：Chrome 扩展程序的预设提示词，按名称：`selection.explain`、`selection.summarize`、`selection.translate`、`selection.rewrite`（右键菜单），以及 `write.draft`、`write.rewrite`、`write.shorten`、`write.reply`（在文本框中写作）。最多 40 条，每条 1 到 1,000 个字符。
- `quick_reactions`（D-372）：对消息作出反应时优先显示的 1 到 8 个表情。
- `crash_reporter`（D-417）：App 运行哪一个崩溃报告工具，`sentry`、`crashlytics`、`posthog` 或 `none`，可设置 `default` 并按平台设置，例如 `{ "default": "sentry", "android": "crashlytics" }`。App 会在下次启动时采用。请看[运行哪个崩溃报告工具](/self-hosting/configuration#which-crash-reporter-runs)。

服务器会在发送的内容中加上 `names`（工具调用应用和 DNS 服务商的显示名称）；这不是你需要设置的。旧版 App 会忽略所有不认识的字段。

**Email words**（邮件文字，D-372）位于“App settings”旁边，用于修改欢迎邮件（`welcome`、`first_bot_nudge`、`week_one_tips`、`come_back`）和精选库摘要（`gallery_digest`）的文字：每种邮件可选设置 `subject`、`preheader`（`{count}` 是摘要中新条目的数量）、`title`、`intro`（1 到 8 段，位于“Hi …,”问候语之后）和 `button`。编辑页面会以内置文字打开；删除某个字段即恢复内置文字。链接、问候语、摘要的条目列表，以及账单和域名邮件，仍按 Casama 的原文发送。

App 无需登录即可读取这些设置（`GET /v1/app-config`），每半小时一次，以及每次回到前台时，并保留最后一份副本以供离线时使用。

### 健康检查端点

| 端点    | 检查内容                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | API 进程能否响应。只要它在运行，始终返回 `200`。               |
| `/readyz`   | API 能否访问数据库。否则返回 `503` 和 `"degraded"`。 |

监管程序在服务栈内的 8788 端口上有自己的 `/healthz`。

## 日志

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` 显示每个服务的最后 200 行；`-f` 会持续跟踪。API、worker、监管程序和出站代理写入 JSON 行，每行一个事件。出站代理会记录电脑发起的每一个出站连接。

查看在 Compose 之外运行的机器人电脑：

```sh
docker ps --filter name=casama-c-
```

用 `LOG_LEVEL` 设置 API 和 worker 的日志详细程度（请看[遥测与可观测性](/self-hosting/configuration#telemetry-and-observability)）。要获取运行级别的追踪数据，请使用 Langfuse 或 OpenTelemetry 收集器（请看[遥测与可观测性](/self-hosting/configuration#telemetry-and-observability)）。

## 审计日志转发

审计日志转发会把每个工作区的审计日志实时发送到你自己的系统。这是商业版功能：需要包含 `audit_forwarding` 的许可证密钥。没有的话，相关端点会返回 `402`。

工作区所有者和管理员通过 API 在 `/v1/orgs/{id}/audit-forwarders` 管理转发器（`GET` 列出、`POST` 添加、`DELETE /{forwarder_id}` 删除）。每个转发器发送到一个目标：

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | 必填：签名密钥                                     |
| `otlp`    | `url`（Casama 会 POST 到 `<url>/v1/logs`）                          | 可选：额外请求头的 JSON，例如一个认证令牌       |
| `s3`      | `bucket`；可选 `endpoint`、`region`（默认 `us-east-1`）、`prefix`（默认 `casama-audit`） | 必填：`{"access_key_id":"...","secret_access_key":"..."}` |

例如，一个带签名的 webhook：

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` 是一位已登录管理员的访问令牌（请看 [API](/develop/api)）。加上 `"from":"start"` 可以发送全部历史记录，而不是从现在开始。

投递方式：

- worker 每分钟运行一轮，按顺序发送新的行，每批最多 500 行。
- **Webhook：**JSON `{forwarder_id, events}`，带有 `X-Casama-Signature: t=<unix>,v1=<hex>` 请求头，即用你的密钥对 `<t>.<body>` 计算的 HMAC-SHA256。
- **OTLP：**每一行都会成为 `service.name=casama`、范围 `casama.audit` 下的一条日志记录。
- **S3：**每批一个 JSON Lines 对象，位于 `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`，使用路径风格，因此 AWS S3、R2 和 MinIO 都可用。
- 投递至少一次。失败的批次会保留（转发器的 `last_error` 会说明原因），并在下一轮重新发送。

密钥存放在 Supabase Vault 中。

## 扩容

**worker 并发数。**`RUN_CONCURRENCY`（默认 `20`）是一个 worker 同时处理的运行数。在更大的机器上可以调高，然后运行 `casama selfhost up`。worker 最多会打开 `RUN_CONCURRENCY + 5` 个数据库连接。留意 `casama_queue_depth` 和 `CasamaQueueBacklog` 警报，就能知道何时需要更多。

**电脑规格。**`COMPUTER_MEMORY_MB`（默认 `2048`）设置每台新电脑的内存。每台电脑还有 1 个 CPU、512 个进程、1 GB 的 `/tmp` 和 512 MB 共享内存。规划主机内存时，按每台运行中的电脑约 2 GB，再加上服务栈本身。

**预热池。**`WARM_POOL_SIZE` 会让这么多台无桌面电脑保持启动且未分配的状态，这样新电脑几秒钟就能启动，而不用从头开机。使用默认规格的新电脑会占用其中一台，每次占用后以及每分钟，预热池都会补充。桌面电脑和自定义规格的电脑始终冷启动。预热池中的每台电脑在等待时都会占用内存。仅适用于 Docker 提供方。

**空闲电脑。**worker 会在 5 分钟没有活动后让电脑休眠，所以只有正在使用的电脑会占用内存和 CPU。打开的终端、正在运行的命令和实时观看者都会让电脑保持唤醒。使用 Docker 提供方时，休眠的电脑会把主文件夹在磁盘上保留 24 小时（`COMPUTER_WARM_HOURS`），所以几秒钟就能唤醒；此后，或在磁盘可用空间低于 25% 时提前，它的主文件夹会归档到对象存储并从磁盘删除。可用空间低于 10% 时，休眠会立即归档。`COMPUTER_WARM_SLEEP=off` 会像以前一样在每次休眠时都归档。

### 在单独的主机上运行电脑

在公开服务器上，请让不受信任的代码和 Docker 套接字远离存放你数据的机器。监管程序、出站代理和 TURN 中继必须一起在电脑主机上运行：监管程序会按容器名称把代理和中继接入每台电脑的网络。

1. 在电脑主机上，解压同一个版本，并从 App 主机复制 `.env` 和 `images.env`。
2. 在电脑主机的 compose 文件中，只在私有网卡上发布监管程序的端口，例如在 `services.supervisor` 下：

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. 只拉取并启动这些服务：

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. 在两台主机上，都把 `TURN_PUBLIC_HOST` 设为指向电脑主机的名称，并在电脑主机上开放 3478（UDP 和 TCP）。
5. 在 App 主机上，compose 文件在共享的 `x-casama` 块中设置了 `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788`。把它改为电脑主机的私有地址（`http://10.0.0.2:8788`），然后停止并移除本地的 `supervisor`、`egress` 和 `turn` 服务。
6. 通过私有网络或 WireGuard 连接两台主机。监管程序会在每次调用时检查 `SUPERVISOR_TOKEN`，但它绝不应该能从互联网访问。

电脑在另一台主机上时，它们的归档存放在那台主机的 `objects` 卷中。请在那里备份它，或者改用 [S3 对象存储](/self-hosting/configuration#object-storage)，让两台主机看到同一个存储。把电脑主机的 node-exporter 加到你的 Prometheus 设置中，以获取它的内存警报。

## Kubernetes

Helm chart 计划在以后的版本中提供。目前自托管服务器运行在 Docker Compose 上。

## 不活跃账号

**管理 → 概览 → 不活跃账号** 可以把未使用账号规则的每一步设为 **关闭**、**仅报告** 或 **开启**。默认全部为 **关闭**。**仅报告** 只统计将会发生什么。**开启** 会在你按下 **向所有人发送规则邮件** 14 天后生效。该任务每天 04:05 UTC 运行。每天还会有一次电脑归档清理，移除写了一半的上传和没有被引用的归档；如果它要删除超过一半的存储，就会拒绝运行。规则详情请看[不活跃账号](/guide/privacy#inactive-accounts)。

## 相关内容

- [自托管](/self-hosting/)
- [配置](/self-hosting/configuration)
- [电脑提供方](/self-hosting/computers)
- [故障排查](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
