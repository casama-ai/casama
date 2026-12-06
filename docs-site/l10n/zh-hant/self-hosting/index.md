# 自架

::: info 下一個版本起提供
自架功能將在下一個版本回歸。在推出之前，這些頁面中的下載、指令和 App 按鈕都還無法使用。
:::

Casama 可以在 Casama Cloud 上執行，也可以在你自己的電腦或伺服器上執行。自架時，一台裝有 Docker 的機器就能執行整套服務：Supabase（Postgres、Auth、REST 和 Realtime）、Casama API 和 worker、機器人電腦所用的沙箱 supervisor 和 egress 代理、即時畫面所用的 TURN 中繼，以及提供 HTTPS 的 Caddy。你需要自備模型金鑰，或使用你自行執行的模型。

## 個人版與企業版

| | 個人版 | 企業版 |
| --- | --- | --- |
| **適用對象** | 單人的個人用途。不適用於工作或企業 | 工作與公司 |
| **價格** | 免費 | 每位活躍使用者每月 $29，或按年計費每月 $24。[聯絡我們](mailto:partners@casama.ai) |
| **取得方式** | 用你的 Casama 帳號登入 | 企業金鑰。30 天試用金鑰可從 [casama.ai/self-hosted](https://casama.ai/self-hosted) 取得 |
| **人數** | 一位成員 | 活躍使用者數上限為授權的席位數 |
| **機器人** | 你的機器能執行多少就有多少 | 你的機器能執行多少就有多少 |
| **模型** | 你自己的供應商金鑰和與 OpenAI 相容的端點（包括本機端點），免費。或搭配任何 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) | 你自己的供應商金鑰和與 OpenAI 相容的端點，免費。或搭配任何 Cloud 方案使用 [Casama Cloud 模型](/self-hosting/casama-link-cloud) |
| **工作區共用、SSO、稽核匯出** | 否 | 企業版。SSO 和稽核轉送隨年度授權提供 |

個人授權包含一個供手機使用的 [Casama Link](/self-hosting/remote-access) 網址。授權會自動在線上續期。授權到期時，你的資料仍然屬於你，可以讀取和匯出。請參閱 [授權](/self-hosting/licenses)。

## 哪些開放、哪些不開放

Casama 的 App、`computerd`、SDK、CLI 和 MCP 伺服器都是開放原始碼（AGPL-3.0 和 Apache-2.0），所有決定機器人能做什麼的部分也是：安全規則、機器人的電腦及其網路防護。Casama Cloud 執行於 Casama Engine，而 Casama Engine 不是開放原始碼。

若要自行執行引擎，你需要依授權安裝已簽署的容器映像檔。這些映像檔不需要登入映像檔倉庫。開放的部分（包括電腦映像檔和 egress 代理）都由公開原始碼建置。請參閱 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)。

## 兩種安裝方式

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[在你的電腦上](/self-hosting/desktop)**：在從 casama.ai 下載的 Mac App，或 Windows、Linux 桌面 App 中按一下即可。
- **[在伺服器上](/self-hosting/server)**：從 GitHub 取得自架版本，以 `install.sh` 或 `casama selfhost install` 安裝。

接著請參閱 [更新與還原](/self-hosting/updates)、[哪些資料會傳回](/self-hosting/what-goes-home)、[設定](/self-hosting/configuration) 和 [維運](/self-hosting/operations)。

## 你會得到什麼

安裝程式會用 Docker Compose 啟動以下服務（專案名稱為 `casama-selfhost`，因此絕不會與同一台機器上的其他 Casama 服務堆疊衝突）：

| 服務         | 作用                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一的公開網址。自動取得 TLS 憑證，並將請求轉送到 API、Supabase 或網頁版 App。 |
| `api`           | Casama API（服務堆疊內的連接埠 8787），以及連接埠 8790 上的 Pages。                                         |
| `worker`        | 執行機器人：聊天、例行任務、記憶、連線和排程工作。                                          |
| `db`            | Supabase Postgres 17。保存所有資料，包括 Supabase Vault 中加密的機密。                         |
| `auth`          | Supabase Auth（帳號、登入、兩步驟登入、SAML SSO）。                                               |
| `rest`          | PostgREST，App 用它來讀取資料。                                                                       |
| `realtime`      | Supabase Realtime，將聊天和執行的更新即時串流到 App。                                           |
| `kong`          | 位於 Auth、REST 和 Realtime 前面的 Supabase 閘道。                                                    |
| `migrate`       | 每次啟動時執行一次。等待 Auth 和 Realtime 就緒後，套用 Casama 的資料庫遷移。             |
| `supervisor`    | 建立機器人電腦，並讓它們睡眠和喚醒。唯一能存取 Docker socket 的服務。                   |
| `egress`        | 電腦連上網際網路的唯一途徑。封鎖私有、loopback 和雲端中繼資料位址。        |
| `turn`          | 用於桌面電腦即時畫面的 coturn 中繼。                                                           |

選用的 Compose 設定檔可以加入更多服務：

| 設定檔      | 服務                                   | 啟用方式                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter 和 Grafana      | 安裝程式選項 `--monitoring`                |
| `search`     | SearXNG，供機器人使用的免費網頁搜尋          | 安裝程式選項 `--search`                            |
| `backup`     | 每日異地備份                     | 安裝程式選項 `--backups`                           |
| `link`       | `connector`：Casama Link 的通道，不需要網域的公開網址 | `casama selfhost remote on`，請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access) |
| `pdf`        | Gotenberg，用於頁面上的 **匯出 PDF**     | 請參閱 [頁面 PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS，與 S3 相容的物件儲存空間    | 請參閱 [物件儲存空間](/self-hosting/configuration#object-storage) |

請求的流向：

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

機器人電腦是名為 `casama-c-<id>` 的 Docker 容器。它們以非 root 使用者執行，具有唯讀的根檔案系統、沒有任何 Linux capabilities、有 CPU、記憶體和處理程序上限，以及唯一出口為 egress 代理的私有網路。詳細資訊以及如何在 E2B、Daytona、Kubernetes 等平台上執行電腦，請參閱 [電腦供應商](/self-hosting/computers)。

## 相關內容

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
- [用 Docker 自架 AI 代理，一步步教學](https://casama.ai/learn/how-to-self-host-an-ai-agent)（位於 casama.ai）
