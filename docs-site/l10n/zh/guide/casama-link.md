# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link 把你自己运行的 Casama 服务器连接到 Casama Cloud 工作区。它以前叫 Casama Connect，其付费部分叫 Cloud Connect。

它分为两个部分。你可以只用其中一个，也可以两个都用。

| 部分 | 为你的服务器提供什么 | 费用 | 从哪里开始 |
| --- | --- | --- | --- |
| **远程访问** | 一个 `https://….casama.link` 地址，手机无需域名或开放端口即可访问；扫码登录；以及在 App Store 和 Google Play 版应用中接收通知 | 所有方案均免费。离开电脑时观看实时视频需要 Plus 及以上方案。 | [在手机上使用你的服务器](/self-hosting/remote-access) |
| **云电脑与额度** | 在 Casama Cloud 上运行的机器人电脑，以及用 Casama Cloud 额度支付的模型调用 | 向云端工作区计费 | [云电脑与额度](/self-hosting/casama-link-cloud) |

Casama Link 需要一个 Casama Cloud 账号。请参阅[注册](/guide/getting-an-invite)。

无论哪种方式，你的机器人、聊天、记忆和文件都留在你的服务器上。Casama Cloud 会保存已关联服务器的记录（名称、地址和上次联络的时间），并传递你所用部分需要的内容：远程访问需要通知，付费部分需要电脑指令和模型调用。

<ReelEmbed id="i2" />

## 我需要哪一个？

- **我的服务器在我的 Mac 或 PC 上运行，我想在手机上使用。** 选远程访问。运行 `casama selfhost remote on`，或在桌面应用的**设置 → Casama Link** 下选择**在手机上使用**。
- **我的服务器有自己的域名，但通知无法送达商店版应用。** 只需远程访问中的通知部分：`casama selfhost remote link`。请参阅[无地址关联](/self-hosting/remote-access#link-without-an-address)。
- **我不想托管机器人电脑，也不想管理模型密钥。** 选云电脑与额度。
- **我服务器所在的机器无法运行机器人电脑。** 云电脑可以为它的机器人提供运行的地方。请参阅[云电脑与额度](/self-hosting/casama-link-cloud)。

## 密钥

每台已关联的服务器在 `CASAMA_CLOUD_KEY` 中保存一个密钥（`kcc_…`）。该密钥能做什么，取决于它是如何创建的：

| 创建方式 | 可以做什么 | 是否消耗额度 |
| --- | --- | --- |
| 关联（`casama selfhost remote on` 或 `remote link`，或桌面应用） | 持有地址、发送通知 | 否 |
| Casama Cloud“账单”页面中的**新建 Casama Link 密钥** | 云电脑、模型额度 | 是 |
| API（带 `scopes` 的 `POST /v1/orgs/{id}/link/keys`） | 四者任意组合 | 如果包含电脑或模型 |

工作区所有者和管理员可以在 Casama Cloud 的**设置 → 账单**中，在**按服务器计费、Casama Link 服务器与密钥**下查看已关联的服务器和密钥。撤销密钥会立即阻止该服务器继续使用它，如果该服务器有地址，地址也会被移除。

## 相关内容

- [在手机上使用你的服务器](/self-hosting/remote-access)
- [云电脑与额度](/self-hosting/casama-link-cloud)
- [自托管](/self-hosting/)
- [用量、预算与方案](/guide/usage)
- [隐私与安全](/guide/privacy)
