# 许可证

自托管的 Casama 服务器需要许可证密钥才能运行。共有三种。

| | 个人版 | 试用版 | 商业版 |
| --- | --- | --- | --- |
| **适用对象** | 单人个人使用，在你自己的电脑或服务器上 | 为企业评估 Casama | 工作和企业 |
| **价格** | 免费 | 免费 | 每位活跃用户每月 $29，按年计费则为每月 $24。[联系我们](mailto:partners@casama.ai) |
| **如何获取** | 用你的 Casama 账号登录 | 在 [casama.ai/self-hosted](https://casama.ai/self-hosted) 申请；密钥会通过邮件发送 | 写信至 [partners@casama.ai](mailto:partners@casama.ai)；密钥会通过邮件发送 |
| **有效期** | 30 天，在线自动续期 | 30 天 | 按约定 |
| **成员** | 一名成员 | 由密钥决定 | 活跃用户数不超过席位数 |

## 个人版

个人版许可证是免费的。它供一个人个人使用，不可用于工作或企业。适用于你自己的电脑或你自己的服务器。

它包含 Casama Cloud Pro 用户拥有的功能，但不含 Casama Cloud 的模型：一名成员、机器能运行多少就有多少个机器人、你自己的提供方密钥和兼容 OpenAI 的端点（包括本地端点），以及一个 [Casama Link](/self-hosting/remote-access) 地址。

工作区共享、单点登录和审计导出需要商业版许可证。邀请第二个人时会要求提供。

**获取方式：**在服务器提示时用你的 Casama 账号登录。在桌面 App 中，这是设置流程中的一步。在服务器上，请使用连接到它的 Casama App，或运行 `casama selfhost license personal`。如果你还没有 Casama 账号，可以在同一步中注册：申请个人版许可证会让你的邮箱地址绕过邀请名单。

## 商业版

企业需要为每位活跃用户购买付费许可证：每位活跃用户每月 $29，按年计费则为每月 $24。活跃用户是指当月使用过服务器的成员。请写信至 [partners@casama.ai](mailto:partners@casama.ai)。年度许可证可以增加单点登录、审计日志转发和离线密钥。

### 先试一试

在 [casama.ai/self-hosted](https://casama.ai/self-hosted) 输入你的邮箱地址，我们会通过邮件发给你一个 30 天试用密钥。该密钥在第一次续期时会与你的服务器绑定。

### 席位

商业版许可证按活跃用户计算。所有席位都被占用时，添加成员会以 `license_seats` 失败，直到你增加席位或移除某人。

### 离线密钥

离线密钥是年度许可证的一部分，不会在线续期。像其他密钥一样输入即可。请在过期前申请新的。

## 输入密钥

任选一种方式：

- 打开连接到你服务器的 Casama App，选择输入商业版密钥。
- 在服务器上运行 `casama selfhost license`。
- 把它作为 `CASAMA_LICENSE_KEY` 写入 `.env`，然后运行 `casama selfhost up`。

服务器还没有许可证时，任何能访问它的人都可以输入第一个许可证。之后，只有实例所有者能修改。在 App 中或用 CLI 设置的密钥存放在数据库中，如果比 `.env` 中的更新，则以它为准。

## 续期

个人版和试用版密钥有效期为 30 天。从第 20 天起，服务器会在后台通过 `api.casama.ai` 续期。它需要不时进行出站 HTTPS 连接。续期只会发送[哪些数据会回传](/self-hosting/what-goes-home)中列出的内容。

## 许可证到期时

你的数据永远不会被锁定。登录、读取、导出和备份都可以照常进行。

| 时间 | 会怎样 |
| --- | --- |
| 到期前 | 一切正常 |
| 到期后 14 天内（宽限期） | 一切正常，并有一条横幅说明如何续期 |
| 宽限期过后 | 新的机器人运行会以 `license_expired` 停止。读取、导出和备份照常可用 |

续期或输入新密钥后，机器人就能恢复工作。

## 换到新电脑

每个账号只能有一个个人版许可证。要迁移，请在新的电脑或服务器上安装 Casama，并用同一个 Casama 账号登录。许可证会转到那里，旧服务器将不再续期。旧服务器的密钥会用到过期为止，之后进入宽限期。

如果想把数据一起带走，请[备份](/self-hosting/operations#back-up-your-server)旧服务器，然后在新服务器上恢复。

## 查看你的许可证

App 会显示许可证的状态。`casama selfhost license` 会在终端中显示它。服务器也会在未登录时作出回应：

```sh
curl https://casama.example.com/v1/selfhost/status
```

它会返回状态（`setup`、`active`、`grace` 或 `expired`）、版本类型、密钥到期时间、宽限期结束时间、成员数和席位数，以及引擎版本。

## 条款

许可证不允许移除或绕过许可证检查、共享密钥，或将引擎作为托管服务提供给他人。完整条款随许可证提供，[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) 列出了哪些部分是开源的。

## 相关内容

- [自托管](/self-hosting/)
- [更新与回滚](/self-hosting/updates)
- [哪些数据会回传](/self-hosting/what-goes-home)
