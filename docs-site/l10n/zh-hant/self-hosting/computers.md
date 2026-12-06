# 電腦供應商

每個機器人都可以擁有自己的 Linux 電腦：Shell、檔案、瀏覽器，若使用桌面映像檔，還有一個可以即時觀看的螢幕。沙箱 supervisor 會透過**供應商**建立這些電腦。預設供應商會在你的伺服器上以 Docker 容器執行它們。你也可以在 E2B、Daytona、Novita、Kubernetes、Incus、Boat 或 Railway 上執行，或透過 Casama Link 在 Casama Cloud 上執行，或透過桌面配套程式在大家自己的電腦上執行。

本頁介紹每個供應商的設定方式與設定項目、電腦映像檔、egress 代理、用於即時畫面的 TURN 中繼，以及資源限制。關於電腦能為機器人做什麼，請參閱 [電腦](/guide/computers)。

## 各供應商如何搭配運作

API 和 worker 會與一個 supervisor 溝通（`SUPERVISOR_URL`、`SUPERVISOR_TOKEN`）。supervisor 持有物件儲存空間，以及用來衍生每台電腦 Token 的祕密金鑰，因此每個供應商都在它裡面執行：

- **Docker** 在 supervisor 自己的 Docker 主機上執行。當它是預設供應商時就會完成設定。
- **代管供應商**（E2B、Daytona、Novita、Kubernetes、Incus、Boat、Railway）由 supervisor 上的設定啟用。每個供應商都會啟動 Casama 自己的電腦映像檔，內含 `computerd`，因此檔案、指令、檢查點、睡眠與喚醒，以及即時畫面在各處的運作方式都相同。
- **Casama Cloud**（`casama-cloud`）是在 API 和 worker 上設定，而不是在 supervisor 上。請參閱 [Casama Link 電腦](#casama-link-computers)。
- **大家自己的電腦**（`local`）透過桌面配套程式連線。此功能預設為開啟（`LOCAL_COMPUTERS`）。請參閱 [配套程式](/guide/companion)。

每台電腦在建立時都會記錄它的供應商。supervisor 上的 `DEFAULT_PROVIDER` 決定要求預設值（`docker`）的電腦會去哪裡，而 App 就是這樣要求的。透過 API 建立的電腦可以在 `provider` 欄位中指定其他供應商，只要該供應商已在 supervisor 上設定即可。

::: warning 設定要加在 supervisor 上
內建的 compose 檔只會將 Docker 設定傳給 `supervisor` 服務。若要使用代管供應商，請將它的設定加入安裝資料夾中 compose 檔的 `services.supervisor.environment`（請參閱 [進階設定](/self-hosting/configuration#advanced-settings)），然後執行 `casama selfhost up`。
:::

若要讓每台新電腦都使用某個代管供應商，請設定它的設定項目和 `DEFAULT_PROVIDER`，例如：

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

預設為代管供應商時，supervisor 完全不會設定 Docker，因此不需要 Docker socket。如果 `DEFAULT_PROVIDER` 指定的供應商尚未設定，supervisor 會拒絕啟動。

## Docker

預設選項。每台電腦都是一個名為 `casama-c-<id>` 的容器，擁有自己的 `/home/casama` 磁碟區和自己的內部 Docker 網路。supervisor 會加入該網路以連到 `computerd`，egress 代理會加入它以讓電腦連上網際網路，而 TURN 中繼會加入桌面電腦的網路以提供即時畫面。

每個容器執行時都具備：

- 使用者 `1000:1000`、唯讀的根檔案系統，以及作為 1 GB 記憶體內檔案系統的 `/tmp`；
- 移除所有 Linux capabilities，並設定 `no-new-privileges`；
- CPU、記憶體（swap 上限與記憶體相同）以及 512 個處理程序的上限；
- 指向 egress 代理的 `HTTP_PROXY` 和 `HTTPS_PROXY`，並使用每台電腦專屬的憑證。

### Linux 上的 gVisor

使用 gVisor（`runsc`）時，每台電腦與主機之間都會多一層使用者空間核心。如果 `docker info` 列出了 `runsc`，安裝程式會在第一次執行時設定 `SANDBOX_RUNTIME=runsc`。若之後才要加入，請安裝 gVisor、向 Docker 註冊它、在 `.env` 中設定 `SANDBOX_RUNTIME=runsc`，然後執行 `casama selfhost up`。電腦會在下次啟動時套用。

### Docker 設定

| 名稱                      | Compose 預設值                         | 作用                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | 由安裝程式設定                    | 電腦使用的 Docker 執行環境（gVisor 為 `runsc`）。留空：使用 Docker 的預設值。  |
| `COMPUTER_IMAGE_HEADLESS` | 來自 `images.env` 的 `CASAMA_IMAGE_COMPUTER_HEADLESS` | 無桌面電腦的映像檔。                        |
| `COMPUTER_IMAGE_DESKTOP`  | 來自 `images.env` 的 `CASAMA_IMAGE_COMPUTER_DESKTOP`  | 桌面電腦的映像檔。                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | 每台新電腦的記憶體。                                                |
| `COMPUTER_CPUS`           | `1`（Compose 不會傳入）             | 每台新電腦的 CPU 數。                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | 機器有空閒 CPU 時，電腦可以使用的 CPU 數；機器忙碌時，每台電腦分到的份額仍依其規格而定。設為 2 時，瀏覽器在 gVisor 下的啟動速度約快三倍。 |
| `WARM_POOL_SIZE`          | `0`                                     | 預先啟動並待命的無桌面電腦數量。請參閱 [擴充規模](/self-hosting/operations#scaling)。 |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | supervisor 使用的 Docker socket。                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | egress 代理的容器名稱。                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | egress 代理的控制 API。                                              |
| `EGRESS_CONTROL_TOKEN`    | 自動產生                               | 控制 API 的 Token。                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | TURN 中繼的容器名稱。                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | supervisor 自己的容器名稱，讓它能加入電腦的網路。       |
| `COMPUTER_TOKEN_SECRET`   | 自動產生                               | 用來衍生每台電腦的 Token。伺服器執行中時請勿變更。         |

Compose 會以前綴 `CASAMA_CONTAINER_PREFIX`（預設為 `casama-selfhost`）命名 egress 代理、TURN 中繼和 supervisor 的容器，機器人電腦的容器、網路和磁碟區也會使用它（supervisor 上的 `NAME_PREFIX`）。若要在同一台 Docker 主機上執行兩套 Casama，請在第二套的 `.env` 中為它設定自己的前綴和連接埠。

## E2B

以 E2B 沙箱執行電腦，沙箱使用由 Casama 映像檔建置的範本。

1. 從無桌面映像檔（若要即時畫面，還有桌面映像檔）建置 E2B 範本，並以 `computerd` 作為啟動指令。將它們命名為 `casama-computer-headless` 和 `casama-computer-desktop`，或在下方設定名稱。
2. 將設定加入 supervisor，然後執行 `casama selfhost up`。

| 名稱                    | 預設值                     | 作用                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | （空白）                     | 啟用此供應商。          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B API 位址。                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | 無桌面電腦的範本。 |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | 桌面電腦的範本。  |

## Daytona

從由 Casama 映像檔建置的 Daytona 快照執行電腦。

| 名稱                         | 預設值                         | 作用                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | （空白）                         | 啟用此供應商。           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona API 位址。             |
| `DAYTONA_ORGANIZATION_ID`    | （空白）                         | 你的 Daytona 組織。       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | 無桌面電腦的快照。 |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | 桌面電腦的快照。  |

## Novita

Novita Agent Sandbox 與 E2B 相容：比照 E2B，從映像檔建置範本。

| 名稱                       | 預設值                            | 作用                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | （空白）                            | 啟用此供應商。           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita API 位址。              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | 無桌面電腦的範本。 |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | 桌面電腦的範本。  |

## 以映像檔為基礎的供應商

Kubernetes、Incus、Boat 和 Railway 會直接從映像檔倉庫執行電腦映像檔。它們共用兩個設定：

| 名稱                    | 預設值                                          | 作用                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | 無桌面電腦的映像檔。   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | 桌面電腦的映像檔。    |

如果你自行建置映像檔，請將它們推送到這些供應商能拉取的映像檔倉庫，並設定這兩項。

### Kubernetes

每台電腦一個 Pod，透過 Kubernetes API 建立在某個命名空間中。在叢集內部，supervisor 使用自己的服務帳戶，並透過 IP 連到 Pod；在叢集外部，則使用 API 伺服器的 Pod 代理。

| 名稱                     | 預設值                         | 作用                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | （空白）                         | 啟用此供應商：電腦 Pod 所在的命名空間。             |
| `K8S_API_URL`            | 叢集內的 API 伺服器       | supervisor 在叢集外部執行時的 API 伺服器位址。   |
| `K8S_TOKEN`              | Pod 的服務帳戶 Token | API 伺服器的 Bearer Token。                                    |
| `K8S_CA_FILE`            | Pod 的服務帳戶 CA    | API 伺服器的 CA 憑證檔。                             |
| `K8S_IMAGE_PULL_SECRET`  | （空白）                         | 電腦 Pod 的映像檔拉取密碼（image pull secret）。                                |
| `K8S_RUNTIME_CLASS`      | （空白）                         | 電腦 Pod 的執行環境類別，例如 gVisor 或 Kata。        |

supervisor 需要在該命名空間中對 Pod 擁有 `create`、`get`、`list` 和 `delete` 權限，以及 `pods/proxy` 的存取權。

### Incus

每台電腦一個容器，從 OCI 映像檔倉庫拉取，並透過執行個體的 IPv4 位址連線。

| 名稱                      | 預設值             | 作用                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | （空白）             | 啟用此供應商：Incus API 位址，例如 `https://incus.example.com:8443`。 |
| `INCUS_TOKEN`             | （空白）             | Bearer Token。或改用用戶端憑證：                          |
| `INCUS_CLIENT_CERT_FILE`  | （空白）             | 用戶端憑證檔。                                            |
| `INCUS_CLIENT_KEY_FILE`   | （空白）             | 用戶端金鑰檔。                                                    |
| `INCUS_CA_FILE`           | （空白）             | Incus 伺服器的 CA 憑證。                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | 映像檔來源的倉庫。映像檔名稱中的 `ghcr.io/` 部分會被去除。 |
| `INCUS_PROJECT`           | （空白）             | Incus 專案。                                                       |

### Boat

每台電腦一台 VM。Boat 不會執行 OCI 映像檔，所以 VM 會用 Docker 執行電腦映像檔。

| 名稱                        | 預設值                         | 作用                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | （空白）                         | 為 supervisor 啟用此供應商。                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat API 位址。                                                             |
| `BOAT_SANDBOX_TYPE`         | （空白）                         | Boat 沙箱類型。                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | （空白）                         | 伺服器端 Boat OAuth App 的用戶端 ID（啟用一鍵「使用 Boat 登入」）。 |
| `BOAT_OAUTH_CLIENT_SECRET`  | （空白）                         | 伺服器端 Boat OAuth App 的用戶端密碼（保存在 API／worker 伺服器上）。     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | 選用：覆寫在你的 Boat OAuth App 上註冊的重新導向 URI。             |

若要在「設定 → 電腦 → 沙箱供應商」中啟用 **使用 Boat 登入**，請在 Boat 中建立 OAuth App（`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback`，或在 Boat 主控台的 **OAuth apps** 下建立），並在 API 和 worker 伺服器上設定 `BOAT_OAUTH_CLIENT_ID` 和 `BOAT_OAUTH_CLIENT_SECRET`。Casama 只會要求所需的最少範圍（`account.read`、`sandbox.read`、`sandbox.create`、`sandbox.delete-own`、`exec`、`host`），並自動更新存取權杖。

### Railway

每台電腦一個 Railway 服務，全都位於同一個專案和環境中，每個連接埠各有一個 Railway 網域。

| 名稱                             | 預設值                         | 作用                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | （空白）                         | Railway API Token。與接下來兩項一起設定時，會為 supervisor 啟用此供應商。  |
| `RAILWAY_PROJECT_ID`             | （空白）                         | 電腦服務所在的專案。                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | （空白）                         | 電腦服務所在的環境。                                               |
| `RAILWAY_TOKEN_KIND`             | （account）                       | 當 `RAILWAY_TOKEN` 是專案 Token 時設為 `project`。                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | （空白）                         | 伺服器端 Railway OAuth App 的用戶端 ID（啟用「使用 Railway 登入」）。        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | （空白）                         | 伺服器端 Railway OAuth App 的用戶端密碼（保存在 API／worker 伺服器上）。     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | 選用：覆寫在你的 Railway OAuth App 上註冊的重新導向 URI。             |

若要使用一鍵 **使用 Railway 登入**，請在 Railway 工作區設定 → **Developer → New OAuth App** 下建立 Web OAuth App，重新導向 URI 設為 `https://<your-api>/oauth/railway/callback`，並設定 `RAILWAY_OAUTH_CLIENT_ID` 和 `RAILWAY_OAUTH_CLIENT_SECRET`。Casama 會自動找到所選的專案及其 `production` 環境。

### DigitalOcean

| 名稱                                | 預設值                             | 作用                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | （空白）                             | 伺服器端 DigitalOcean OAuth App 的用戶端 ID（啟用「使用 DigitalOcean 登入」）。 |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | （空白）                             | 伺服器端 DigitalOcean OAuth App 的用戶端密碼（保存在 API／worker 伺服器上）。 |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | 選用：覆寫在你的 DigitalOcean OAuth App 上註冊的重新導向 URI。         |

### 代管供應商有哪些不同

- **網際網路存取**。代管電腦使用供應商自己的網路，因此 egress 代理對私有位址範圍的封鎖不適用。
- **即時畫面**需要能從網際網路連到 TURN 中繼。supervisor 會將 `TURN_PUBLIC_HOST` 和 `TURN_PORT` 提供給代管電腦。
- **資源限制**。`COMPUTER_MEMORY_MB` 和 `COMPUTER_CPUS` 只適用於 Docker。代管供應商只會為有自訂規格的電腦設定 CPU 和記憶體，其他情況則套用供應商的預設值。
- **預熱池**僅限 Docker。
- 睡眠時的封存檔仍會存到 supervisor 的物件儲存空間。

## Casama Link 電腦

在 API 和 worker 上設定 `CASAMA_CLOUD_URL` 和 `CASAMA_CLOUD_KEY` 後，以 `casama-cloud` 供應商建立的電腦會在 Casama Cloud 上執行，其使用時間會向建立該金鑰的 Casama Cloud 工作區計費。金鑰需要 `computers` 範圍；為遠端存取而連結建立的金鑰沒有此範圍。這些電腦無法使用即時畫面和終端機。請參閱 [雲端電腦與額度](/self-hosting/casama-link-cloud) 和 [設定](/self-hosting/configuration#casama-link)。

## 映像檔

Casama 有兩個電腦映像檔，都由 `infra/images/computer/` 建置：

| 映像檔                       | 內容                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04、`computerd`、Shell 工具、git、Node.js 24、Python 3、Chromium、agent-browser、LibreOffice、pandoc、Poppler、qpdf 和 Tesseract |
| `computer-desktop`          | 無桌面映像檔，再加上 X 伺服器、視窗管理員、無障礙工具、文字編輯器，以及用於即時畫面的 Neko WebRTC 串流程式 |

每個版本都會在 `images.env` 中固定這兩個映像檔，而且它們都由公開原始碼建置。使用安裝程式選項 `--with-desktop` 取得桌面映像檔。

若要從公開儲存庫自行建置：

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

兩者都可以在 x86-64 和 ARM64 上建置。`computerd` 會監聽連接埠 7070；無桌面映像檔以 `CMD ["computerd"]` 啟動它，桌面映像檔則以 `desktop-start` 啟動。設定 `COMPUTER_IMAGE_HEADLESS` 和 `COMPUTER_IMAGE_DESKTOP` 即可使用它們。

更新會帶來新的映像檔。電腦會在下次睡眠並喚醒時套用新映像檔。若使用代管供應商，也請重新建置你的範本、快照或倉庫映像檔。

## egress 代理

`egress` 服務是 Docker 電腦連上網際網路的唯一途徑。它是一個 HTTP 正向代理（一般請求和 `CONNECT`）：

- 每台電腦都以自己的憑證進行驗證，因此代理知道每條連線是哪台電腦建立的。
- 它會自行解析主機名稱，只要任何位址屬於私有、loopback、link-local（雲端中繼資料）、CGNAT、多播或保留位址（包括 IPv4 對應的 IPv6），就會拒絕。接著它會連到它檢查過的那個位址，藉此防範 DNS rebinding。
- 非 HTTP 流量（例如 SSH）沒有對外的路徑。
- `egress` 服務上的 `EGRESS_BLOCKED_CIDRS` 可以加入更多要封鎖的範圍。
- `EGRESS_ABUSE=on` 也會拒絕對外郵件連接埠和挖礦流量，並加以回報。在自架伺服器上預設為關閉。

電腦無法透過代理連到你的區域網路。`OUTBOUND_ALLOW_CIDRS` 讓 API 和 worker 能連到區域網路服務，但電腦不行。

## 用於即時畫面的 TURN

即時畫面會透過 `turn` 服務（coturn），以 WebRTC 串流桌面電腦的螢幕。觀看者一律經由中繼；媒體的流向是觀看者 ↔ 中繼 ↔ 電腦，因此外部永遠無法直接連到電腦。中繼會拒絕自己以外的所有對等位址，所以無法被用來連到其他主機。

1. 取得桌面映像檔（`./install.sh --with-desktop`）。
2. 在伺服器上開放連接埠 3478 的 UDP 和 TCP。Compose 兩者都會發布。
3. 確認 `TURN_PUBLIC_HOST` 是觀看者能解析到該伺服器的名稱。安裝程式會將它設為你的網域，使用 `--local` 時則設為 `localhost`。

串流程式會在第一位觀看者加入時啟動，並在最後一位離開 60 秒後停止（supervisor 上的 `STREAM_IDLE_STOP_MS`）。憑證效期很短，由 `TURN_SECRET` 衍生。內建的中繼不提供 TLS（5349 上的 `turns:`），因此在封鎖 UDP 和連接埠 3478 的網路上，觀看者無法連線。

開啟 Casama Link 遠端存取後，不在伺服器本機上的觀看者無法連到這個中繼。他們會改為取得 Casama Cloud 中繼的憑證，而 `turn` 容器會多轉送一個連接埠（3479，不對外發布）到該中繼，讓機器人的電腦不需要其他對外途徑也能連到它。請參閱 [不在電腦旁時的即時畫面](/self-hosting/remote-access#live-view-away-from-the-computer)。

## 資源限制

| 限制              | Docker 預設值                    | 設定方式                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| 記憶體             | 2048 MB（swap 上限相同）     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS`（需加入 Compose）          |
| 空閒時的 CPU    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| 處理程序          | 512                               | 固定                                        |
| `/tmp`             | 1 GB，位於記憶體中                    | 固定                                        |
| 共用記憶體      | 512 MB                            | 固定                                        |
| 進入睡眠前的閒置時間  | 5 分鐘                         | 固定                                        |

家目錄存放在每台電腦各自的 Docker 磁碟區中，本身沒有大小限制；請留意主機上的磁碟用量。團隊電腦只有一個螢幕，因此工作區管理員可以在團隊電腦的選單中（**可同時使用桌面的機器人上限**）設定一次可以有多少個機器人使用桌面工具。

## 相關內容

- [電腦](/guide/computers)
- [雲端電腦與額度](/self-hosting/casama-link-cloud)
- [配套程式](/guide/companion)
- [設定](/self-hosting/configuration)
- [維運](/self-hosting/operations)
- [疑難排解](/self-hosting/troubleshooting)
