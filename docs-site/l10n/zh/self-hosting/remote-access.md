# 在手机上使用你的服务器（Casama Link）

在你自己的 Mac 或 PC 上运行的 Casama 服务器，通常只在那台电脑上响应。Casama Link 会给它一个 `https://` 地址，让你的手机在任何地方都能访问，无需域名、无需路由器设置，也无需开放端口。你在手机上扫码即可登录，通知也能送达 App Store 和 Google Play 上的 Casama App。

本页会带你从电脑上的服务器开始，一直到在手机上登录它，然后说明数据去向、费用以及如何关闭。Casama Link 还可以为自托管服务器提供 Casama Cloud 的电脑和模型额度；这部分需要付费，有单独的页面：[云电脑与额度](/self-hosting/casama-link-cloud)。

<ReelEmbed id="i2" />

## 开始之前

你需要：

- **这台电脑上的服务器**，由桌面 App 的 **在这台 Mac 上运行** 设置流程启动，或用 `--local` 安装。请看[安装到你的电脑上](/self-hosting/desktop)和[安装到服务器上](/self-hosting/server)。
- **你在该服务器上的账号。**还没有人注册时，远程访问会拒绝开启，因为它会关闭注册，否则第一个账号会归最先找到这个地址的人所有。
- **一个免费的 Casama Cloud 账号**，并且你是某个工作区的所有者或管理员。你可以在批准关联时注册一个：请看[注册](/guide/getting-an-invite)。
- **出站 7844 端口，TCP 和 UDP。**`connector` 容器通过它连接到 Cloudflare。大多数家庭网络都允许，一些公司网络和 VPN 则不允许。
- **一个会分配地址的 Casama Cloud。**CLI 和 App 使用 `https://api.casama.ai`。如果该 Cloud 不分配地址，关联会停止并提示“此 Casama Cloud 不分配地址。”

已经有自己 `https://` 域名的服务器不需要地址。它仍然可以[只为通知进行关联](#link-without-an-address)。

## 开始设置

### 1. 开启远程访问

**在桌面 App 中**，在运行服务器的那台电脑上：

1. 打开 **设置**，然后打开 **Casama Link**（在“连接”下）。这一行只对服务器的实例所有者显示。
2. 选择 **在手机上使用**。
3. 你的浏览器会打开 Casama Cloud 的 **关联服务器** 页面。如有需要请登录，确认它显示的代码与 App 中的相同，选择工作区，然后选择 **关联**。
4. App 会依次完成 **关联此服务器**、**获取地址**、**重启服务器** 和 **连接**。重启大约需要一分钟。
5. 完成后，App 会显示一个供手机扫描的二维码。

只有当 App 连接的是它自己安装的服务器时，才会出现 **在手机上使用** 按钮。如果服务器是用其他方式安装的，页面会显示下面的命令。

**在终端中**，在服务器的安装文件夹下：

```sh
casama selfhost remote on
```

它会打印一个代码和一个链接，并在浏览器中打开该链接。在那里批准这个代码（15 分钟内有效）。之后命令会获取地址，用它重启服务栈，最多等待三分钟让 connector 就绪，然后打印出地址。

| 选项            | 作用                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | 这台服务器在 Casama Cloud 中的名称。默认为机器名。              |
| `--invites`       | 允许你通过邮件邀请的人创建账号。请看[谁可以注册](#who-can-sign-up)。 |
| `--no-invites`    | 重新关闭注册。                                                               |
| `--relink`        | 即使服务器已有密钥也重新关联，例如在密钥被撤销之后。         |
| `--no-browser`    | 只打印链接。通过 SSH 操作时很有用。                                               |
| `--cloud <url>`   | 使用另一个 Casama Cloud（默认 `CASAMA_CLOUD_URL`，其次 `https://api.casama.ai`）。 |
| `-v`、`--verbose` | 在服务器重启时显示安装程序的输出。                              |

随时检查：

```sh
casama selfhost remote status
```

它会告诉你地址能否从外部访问；如果不能，会指出卡在哪里：Casama Cloud 的记录、connector，还是地址本身。

### 2. 开启两步登录

这个地址可以从整个互联网访问。请在 **设置 → 两步登录** 中为你的账号开启两步登录，这样仅猜中密码是不够的。在你开启之前，Casama Link 页面会一直提醒你。

### 3. 在手机上登录

1. 从 App Store 或 Google Play 安装 Casama。
2. 扫描代码：
   - 用手机相机扫描，然后打开链接，或者
   - 在 App 的登录页面，选择 **扫描电脑上的代码**。
3. App 会询问 **登录到** 你服务器的地址。选择 **登录**。

这个代码包含服务器的地址和一个一次性登录码。它只能用一次，五分钟内有效，显示新代码会使旧代码失效。任何扫描它的人都会以你的身份登录，所以不要分享它的截图。每次使用代码时，你的账号都会收到一条“新的登录”通知。如果你的账号开启了两步登录，手机仍会要求完成第二步。

再次显示代码：

- 在 App 中：**设置 → 在其他设备上登录**，或在 Casama Link 页面上选择 **显示登录代码**，或者
- 在已登录 CLI 的终端中：`casama pair`。

两种方式都适用于任何 Casama 服务器，包括 Casama Cloud。你也可以手动输入地址：在手机的登录页面，选择 **更多选项**，然后选择 **服务器**。

### 4. 让电脑保持唤醒

只有在电脑开机、处于唤醒状态并联网时，手机才能访问服务器。在 Mac 上，请在 Casama Link 页面上开启 **接通电源时让这台 Mac 保持唤醒**。它会在 Casama 打开且连接着充电器时让 Mac 保持唤醒。在其他系统上，请修改电脑自身的电源设置。

## 工作原理

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **关联。**你的服务器向 Casama Cloud 请求一个代码。工作区所有者或管理员批准后，服务器会领取一次密钥（`kcc_…`）。这个密钥可以持有地址并发送通知，但不能消耗工作区的额度。
2. **地址。**Casama Cloud 会为你的服务器创建一个 Cloudflare 隧道，并在 `casama.link` 上创建两个名称：`https://<12 random characters>.casama.link` 用于 App，同名加上 `-p` 的那个用于机器人的[页面](/guide/pages)，让它们保持在独立的来源上。
3. **connector。**`connector` 容器（固定版本的 Cloudflare `cloudflared`）负责保持隧道开启。它只向外连接，你电脑上的任何东西都不会暴露到网络上。API 从 Casama Cloud 获取隧道的密钥，并通过一个私有 Docker 卷交给 connector。
4. **你手机的流量** 会先到 Cloudflare 的边缘节点，再经隧道到达你的电脑。它从不经过 Casama 的服务器。
5. **报到。**服务器每小时告诉 Casama Cloud 自己还在。如果 Cloudflare 的隧道被重新创建，服务器会获取新的密钥。如果 connector 连续五分钟断开，服务器会重新请求隧道。与 Casama Cloud 失去联系永远不会让一个正常工作的地址下线：已保存的密钥会让 connector 继续运行。
6. **服务器本机上的 App** 会继续使用本地地址（`CASAMA_LOCAL_URL`，例如 `http://localhost:8080`）。它保持登录状态，无需联网也能使用。只有其他设备才使用公开地址。

### 谁能看到什么

| 部分                     | 谁能看到                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| 你的聊天、文件和 API 调用 | 你的服务器，以及传输途中的 Cloudflare：TLS 在 Cloudflare 的边缘节点终止，与任何经 Cloudflare 代理的网站一样，通往你电脑的隧道会再次加密。Casama 的服务器从不传输或存储这些内容。 |
| 登录码            | 只有你的服务器。代码位于链接中 `#` 之后的部分，浏览器不会把它发送给 `casama.ai`，手机会直接在你的服务器上兑换它。Casama Cloud 无法登录你的服务器。 |
| 通知            | 除非开启了 **私密通知**，否则 Casama Cloud 会把通知连同文字一起转给 Firebase 和 Apple。它不会存储文字或设备令牌。 |
| 远程实时视频     | 中继传递的是它无法读取的视频：WebRTC 会在机器人的电脑和你的手机之间加密视频。 |
| 你的服务器记录     | Casama Cloud 会保存它所关联的工作区、它的名称和 ID、地址、它报告的平台和版本，以及上次报到的时间。 |

Casama Cloud 能做什么：它在自己的 Cloudflare 账号中运行隧道和 `casama.link` 名称，所以它可以让某个地址下线或把它指向别处。它无法读取经过隧道的内容。如果你不希望路径中有任何第三方，请给服务器设置你自己的域名，或改用 VPN 等私有网络。

## 谁可以注册

开启远程访问会设置 `DISABLE_SIGNUP=true`，因为任何知道地址的人都能打开登录页面。已经有账号的人照常登录；其他人会看到 App 提示“此服务器不接受新账号。”

要让更多人加入，请在 Casama Link 页面上开启 **允许受邀者注册**（或运行 `casama selfhost remote on --invites`）。这样只有收到你服务器上某个工作区待接受邀请的邮箱地址才能创建账号。服务器的注册钩子会在创建账号前进行检查，如果检查无法运行，就会拒绝注册。更改此设置时服务器会重启。

## 通知

App Store 和 Google Play 上的 App 只接受用 Casama 自己的 Firebase 密钥发送的通知，iPhone 上的来电响铃也只接受 Casama 自己的 Apple 密钥。因此，没有自己 Firebase 密钥（`FCM_SERVICE_ACCOUNT`）的已关联服务器会把通知和来电响铃交给 Casama Cloud，由它转发出去。

**私密通知**（在 Casama Link 页面上，仅限实例所有者）会把文字保留在你的服务器上。手机上只会显示“新动态”，来电响铃显示“Casama”而不是机器人的名字，打开 App 时再从你的服务器加载其余内容。这个开关几秒内生效，无需重启。

机器人在锁定屏幕上的进度（iPhone 的实时活动，或 Android 的实时通知）也走同样的路径，所以即使 App 关闭也能保持更新。开启私密通知时，Casama Cloud 只会得知机器人是在工作、待你处理还是已完成：手机会用它自己的措辞显示这些状态，不包含机器人的名字或步骤。完全无法推送的服务器，仍会在 App 打开时更新锁定屏幕。

没有关联时，自托管服务器仍会填充 App 内的收件箱；只是无法向商店版 App 推送。

## 离开电脑时的实时画面

机器人桌面的实时画面是经过中继的视频。你服务器自己的中继只在你的电脑上监听，所以：

| 在哪里观看                           | 你会得到什么                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| 在运行服务器的那台电脑上       | 实时视频，一如既往。无需联网。                         |
| 其他任何地方，Casama Cloud Plus 及以上方案 | 通过 Casama Cloud 中继的实时视频，并且你可以接管控制。 |
| 其他任何地方，免费版                   | 屏幕截图，大约每秒一张。                    |

“其他任何地方”也包括在同一 Wi-Fi 下的手机：它同样通过公开地址访问服务器。方案指的是服务器所关联的 Casama Cloud 工作区的方案。Casama Link 页面（**离开这里时的实时画面**）和 `casama selfhost remote status` 会说明适用哪一种。

如何访问中继：你的手机会直接连接它。机器人的电脑除了出站代理之外没有通往互联网的路径，所以开启远程访问后，`turn` 容器会额外转发一个端口（3479，从不对外发布）到那个中继，且只转发到那里。中继只接受你的服务器从 Casama Cloud 获取的短期凭证。凭证最长有效 12 小时，每台服务器每天最多申请 24 次。

## 手机无法访问服务器时

如果 App 打开时服务器停止响应，App 顶部会出现一条提示：**无法连接你的 Casama 服务器**；如果 Cloudflare 有响应而你的电脑没有（电脑处于睡眠、关机或没有联网），则显示 **你的服务器已离线**。App 每 10 秒以及回到前台时都会重新检查，服务器一响应就会自动重新加载。**重试** 会立即检查。

## 各方案可关联的服务器数

一个 Casama Cloud 工作区可以同时关联这么多台服务器：

| 方案 | 服务器 | 离开电脑时的实时视频 |
| ---- | ------- | --------------------------------- |
| Free | 1       | 否（截图）                  |
| Plus | 1       | 是                               |
| Pro  | 3       | 是                               |
| Max  | 10      | 是                               |

地址、二维码登录和通知在每个方案中都是免费的。请看[用量、预算与方案](/guide/usage)。

## 限制

- 通过该地址的每次上传限制为 100 MB，回复必须在 100 秒内开始。这些是 Cloudflare 的限制。
- 地址是随机的，但并不是秘密。请把服务器当作公开的来对待：使用强密码并开启两步登录。
- 通过 Casama Cloud 发送的通知，每台服务器每小时最多 2,000 台设备。
- 14 天没有报到的服务器，其隧道可能会被收起。地址会保留，服务器重新启动后一分钟内隧道就会恢复。
- 你关闭的地址或被移除的服务器，其名称会保留 90 天。
- 用于钓鱼或恶意软件的地址会被下架。可以在 [casama.link](https://casama.link/#report) 举报，或发送至 `security@casama.ai`。

## 关闭

在 App 中：**设置 → Casama Link → 关闭**。在终端中：

```sh
casama selfhost remote off
```

地址停止响应，connector 停止，服务器恢复为只在这台电脑上响应。远程访问更改过的所有设置都会恢复原样，包括注册设置。服务器仍保持关联：再次开启会得到同一个地址。

要彻底解除关联，请在你的 Casama Cloud 工作区中移除该服务器：**设置 → 账单**，打开 **按服务器计费、Casama Link 服务器与密钥**，在 **已关联的服务器** 下找到它，然后选择 **移除**。这样会释放它在方案中占用的名额，即使服务器已离线或已不存在也可以。

## 不使用地址进行关联

使用自己域名的服务器已经有地址了，但如果没有自己的 Firebase 密钥，就无法通知商店版 App。只为通知和来电响铃把它关联到 Casama Cloud：

```sh
casama selfhost remote link
```

它会显示一个待批准的代码，保存密钥并重启服务器。谁能访问服务器不会有任何变化：没有地址、没有隧道，注册设置保持不变。**私密通知** 的工作方式相同。`remote link` 支持 `--name`、`--cloud`、`--relink`、`--no-browser` 和 `--verbose`。

## 会设置哪些内容

`casama selfhost remote on` 和桌面 App 会把这些写入 `.env`，然后重新运行安装程序，由它启动 `connector` 容器（Compose profile `link`）。你应该不需要手动编辑它们。

| 名称                     | 内容                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` 或 `off`。`on` 会启动 connector 和中继转发。             |
| `CASAMA_CLOUD_URL`、`CASAMA_CLOUD_KEY` | 与 Casama Cloud 的关联。关联密钥可以持有地址并发送通知，但不能花钱。 |
| `CASAMA_INSTANCE_ID`     | 这台服务器在 Casama Cloud 上的 ID。同一个 ID 会拿回同一个地址。      |
| `CASAMA_PUBLIC_URL`、`CASAMA_PAGES_URL` | 公开地址，以及机器人页面使用的地址。               |
| `CASAMA_LOCAL_URL`       | 这台电脑上的地址，本机的 App 会继续使用它。                   |
| `DISABLE_SIGNUP`、`SIGNUP_INVITED_ONLY`、`SIGNUP_HOOK_ENABLED`、`SIGNUP_HOOK_URI` | 谁可以创建账号。请看[谁可以注册](#who-can-sign-up)。 |
| `TRUSTED_CLIENT_IP_HEADER`、`AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`，让速率限制按真实调用方计算。 |
| `CASAMA_REMOTE_ACCESS_BEFORE` | 之前的值，以便关闭时能完全恢复。            |

远程访问开启期间，`casama selfhost up`、`down` 和 `logs` 会自动加上 `link` profile。

## 故障排查

先运行 `casama selfhost remote status`，然后查看故障排查中的[远程访问](/self-hosting/troubleshooting#remote-access-casama-link)。它会沿着请求的路径排查：手机、Cloudflare、connector，以及 Casama Cloud。

## 相关内容

- [Casama Link 概览](/guide/casama-link)
- [云电脑与额度](/self-hosting/casama-link-cloud)
- [自托管](/self-hosting/)
- [配置](/self-hosting/configuration#casama-link)
- [故障排查](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
