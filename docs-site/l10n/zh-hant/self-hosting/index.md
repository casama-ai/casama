# 自行架設

Casama 可以執行在 Casama Cloud 上，也可以執行在你自己的電腦或伺服器上。自行架設時，一台安裝了 Docker 的電腦就能執行整套服務：Supabase（Postgres、Auth、REST 和 Realtime）、Casama API 和 worker、為機器人的電腦提供沙盒的 supervisor 和對外流量代理、用於即時檢視的 TURN 中繼，以及負責 HTTPS 的 Caddy。模型金鑰由你自己提供，也可以使用你自己執行的模型。

## Personal 與 Business

| | Personal | Business |
| --- | --- | --- |
| **適用對象** | 單人個人使用，不用於工作或商業用途 | 工作與企業 |
| **價格** | 免費版 | 每位活躍使用者每月 $29，年繳則為每月 $24。[聯絡我們](mailto:partners@casama.ai) |
| **取得方式** | 使用你的 Casama 帳號登入 | Business 金鑰。30 天試用金鑰請至 [casama.ai/self-hosted](https://casama.ai/self-hosted) 申請 |
| **成員** | 一位成員 | 活躍使用者數上限為授權的席位數 |
| **機器人** | 取決於你的電腦能執行多少個 | 取決於你的電腦能執行多少個 |
| **模型** | 你自己的供應商金鑰和與 OpenAI 相容的端點（包括本機端點），免費。或搭配任何 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) | 你自己的供應商金鑰和與 OpenAI 相容的端點，免費。或搭配任何 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) |
| **共用工作區、SSO、匯出稽核紀錄** | 無 | Business。SSO 和稽核轉送已包含在年度授權中 |

Personal 授權包含一個供手機使用的 [Casama Link](/self-hosting/remote-access) 位址。授權會在線上自動續期。授權到期後，你的資料仍歸你所有，可以讀取和匯出。請參閱[授權](/self-hosting/licenses)。

## 哪些開源，哪些不開源

Casama 的應用程式、`computerd`、SDK、CLI 和 MCP 伺服器都是開源的（AGPL-3.0 和 Apache-2.0），所有決定機器人能做什麼的元件也同樣開源：安全規則、機器人的電腦及其網路防護。Casama Cloud 執行於 Casama Engine 之上，而 Casama Engine 並非開源。

要自己執行引擎，你需要依授權以已簽署的容器映像檔安裝。映像檔不需要登入映像檔倉庫。開源的部分（包括電腦映像檔和對外流量代理）由公開原始碼建置。請參閱 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)。

## 兩種安裝方式

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[安裝在你的電腦上](/self-hosting/desktop)：**在從 casama.ai 下載的 Mac 應用程式，或 Windows、Linux 桌面應用程式中，點一下即可。
- **[安裝在伺服器上](/self-hosting/server)：**使用 GitHub 上的自行架設發行版，透過 `install.sh` 或 `casama selfhost install` 安裝。

接下來請參閱[更新與還原](/self-hosting/updates)、[哪些資料會傳回](/self-hosting/what-goes-home)、[設定](/self-hosting/configuration)和[維運](/self-hosting/operations)。

## 你會得到什麼

安裝程式會透過 Docker Compose 啟動這些服務（專案名稱為 `casama-selfhost`，因此絕不會與同一台電腦上的其他 Casama 服務衝突）：

| 服務         | 作用                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一的對外位址。自動取得 TLS 憑證，並把請求轉送到 API、Supabase 或網頁版應用程式。 |
| `api`           | Casama API（服務堆疊內的連接埠 8787），以及連接埠 8790 上的頁面。                                         |
| `worker`        | 執行機器人：聊天、例行任務、記憶、連線和排程工作。                                          |
| `db`            | Supabase Postgres 17。儲存所有資料，包括 Supabase Vault 中加密的金鑰。                         |
| `auth`          | Supabase Auth（帳號、登入、兩步驟驗證、SAML SSO）。                                               |
| `rest`          | PostgREST，應用程式用它讀取資料。                                                                       |
| `realtime`      | Supabase Realtime，把聊天和執行更新推送到應用程式。                                           |
| `kong`          | 位於 Auth、REST 和 Realtime 前面的 Supabase 閘道。                                                    |
| `migrate`       | 每次啟動時執行一次。等待 Auth 和 Realtime 就緒，然後套用 Casama 的資料庫遷移。             |
| `supervisor`    | 建立、休眠和喚醒機器人的電腦。唯一能存取 Docker socket 的服務。                   |
| `egress`        | 電腦通往網際網路的唯一路徑。會封鎖私有位址、迴路位址和雲端中繼資料位址。        |
| `turn`          | 用於即時檢視桌面電腦的 coturn 中繼。                                                           |

選用的 Compose profile 可以加入更多服務：

| Profile      | 服務                                   | 啟用方式                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter 和 Grafana      | 安裝程式選項 `--monitoring`                |
| `search`     | SearXNG，供機器人使用的免費網頁搜尋          | 安裝程式選項 `--search`                            |
| `backup`     | 每日異地備份                     | 安裝程式選項 `--backups`                           |
| `link`       | `connector`：Casama Link 的通道，不需網域的公開位址 | `casama selfhost remote on`，請參閱[在手機上使用你的伺服器](/self-hosting/remote-access) |
| `pdf`        | Gotenberg，用於頁面上的**匯出 PDF**     | 請參閱[頁面 PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS，相容 S3 的物件儲存空間    | 請參閱[物件儲存空間](/self-hosting/configuration#object-storage) |

請求的流轉方式：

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

機器人的電腦是名為 `casama-c-<id>` 的 Docker 容器。它們以非 root 使用者執行，根檔案系統唯讀，沒有 Linux capabilities，CPU、記憶體和程序數都有限制，並且處在一個私有網路中，唯一的出口是對外流量代理。詳情以及在 E2B、Daytona、Kubernetes 等平台上執行電腦的方法，請參閱[電腦供應商](/self-hosting/computers)。

## 相關

- [安裝在你的電腦上](/self-hosting/desktop)
- [安裝在伺服器上](/self-hosting/server)
- [授權](/self-hosting/licenses)
- [更新與還原](/self-hosting/updates)
- [哪些資料會傳回](/self-hosting/what-goes-home)
- [設定](/self-hosting/configuration)
- [維運](/self-hosting/operations)
- [電腦供應商](/self-hosting/computers)
- [在手機上使用你的伺服器](/self-hosting/remote-access)
- [Casama Cloud 模型、電腦與額度](/self-hosting/casama-link-cloud)
- [遷移至 Casama Cloud](/self-hosting/move-to-cloud)
- [疑難排解](/self-hosting/troubleshooting)
- [快速入門](/quick-start)
- [CLI](/develop/cli)
- [用 Docker 自行架設 AI 機器人，一步一步來](https://casama.ai/learn/how-to-self-host-an-ai-agent)（見 casama.ai）
