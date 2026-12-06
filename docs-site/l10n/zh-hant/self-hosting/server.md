# 安裝在伺服器上

在 Linux 伺服器、家用伺服器或裝有 Docker 的 Mac 上執行 Casama。GitHub 上的自架版本包含安裝所需的一切：compose 檔、Caddy、閘道和搜尋設定、`install.sh`，以及固定所有映像檔的 `images.env`。你不需要 GitHub 帳號，也不需要登入映像檔倉庫。

伺服器需要授權才能執行任何工作。個人授權是免費的。請參閱 [授權](/self-hosting/licenses)。

<ReelEmbed id="i3" />

## 系統需求

| 項目        | 最低需求                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| 作業系統          | 裝有 Docker Engine 的 Linux。裝有 Docker Desktop 的 macOS 可用於試用。                                      |
| Docker      | 搭配 Docker Compose v2（`docker compose`）的 Docker Engine。你的使用者必須能執行 `docker`。           |
| 工具       | `bash`、`openssl`、`curl` 和 `tar`                                                                        |
| CPU 和 RAM | 4 個 vCPU 和 8 GB RAM，可同時執行幾台電腦。每台執行中的電腦約需 2 GB RAM。             |
| 磁碟        | 40 GB 以上。映像檔下載約 2.5 GB，解壓縮後約占 10 GB；其餘空間供家目錄和快照使用。                      |
| 網域      | 若是公開伺服器，需要一個指向該機器的 DNS 名稱（例如 `casama.example.com`）。               |
| 網際網路    | 需要對外的 HTTPS 連線，以下載映像檔，並在 `api.casama.ai` 續期授權。                           |

當機器的記憶體少於約 8 GB 時，安裝程式會發出警告，因為電腦可能無法穩定啟動。

### 連接埠

| 連接埠            | 通訊協定  | 用途                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP，以及 Let's Encrypt 憑證檢查                            |
| 443             | TCP       | HTTPS：API 和 Supabase                                           |
| 3478            | UDP、TCP  | 即時畫面的 TURN 中繼                                              |
| 8790            | TCP       | Pages，當你以連接埠而非專屬網域提供時      |
| 127.0.0.1:3001  | TCP       | Grafana（monitoring 設定檔），僅限 loopback 介面          |

若是公開伺服器，請在防火牆中開放 80、443 和 3478（UDP 和 TCP）。使用 `--local` 時，不需要讓其他機器連到任何東西。使用 `--lan` 時，請只對你的區域網路開放 HTTP 連接埠（以及即時畫面用的 3478）。若要不靠網域或開放連接埠，從手機使用 `--local` 伺服器，請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access)。

### 網域與 TLS

使用 `--domain` 時，Caddy 會在第一次啟動時為該名稱申請憑證。安裝之前，請確認：

- 該網域的 A（或 AAAA）紀錄指向伺服器，而且
- 連接埠 80 和 443 能從網際網路連到。

如果機器前方已有其他代理終止 TLS，請參閱 [位於其他代理之後](/self-hosting/configuration#behind-another-proxy)。

## 使用 CLI 安裝

安裝 [`casama` CLI](/develop/cli)，然後執行下列其中一個指令：

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

這個指令會下載最新版本、加以檢查、寫入含有新機密值的 `.env` 和含有固定映像檔的 `images.env`、拉取映像檔、啟動服務堆疊，並等待它回應。你不需要任何原始碼的副本。

### 從區域網路連線（`--lan`）

`--local` 伺服器只會在它執行的機器上回應。若要從同一個網路上的其他裝置（手機、另一台電腦）使用它，請以 `--lan` 安裝，或在現有的 `--local` 安裝上再以 `--lan` 執行一次：

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

之後伺服器會在每個網路介面上監聽，它的網址會變成 `http://<LAN address>[:port]`，指令完成時會印出這個網址。請在其他裝置的 App 中輸入該網址。你的金鑰和資料都會維持原樣。

::: warning 一般 HTTP
`--lan` 會在你的區域網路上提供一般 HTTP：同一個網路上的任何人都能連到登入頁面，流量也沒有加密。請在你信任的網路上使用。其他情況請使用網域（`--domain`）或 [遠端存取](/self-hosting/remote-access)。
:::

`--lan` 是 CLI 選項。它無法與 `--domain` 一起使用，而且會拒絕已有 https 網址的伺服器。

## 使用 install.sh 安裝

最新版本一律列在同一個檔案中：`https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`。其中會列出版本、套件的網址（`bundle_url`）及其 SHA-256（`bundle_sha256`）。

1. 讀取資訊清單：

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. 下載位於 `bundle_url`、名為 `casama-selfhost-<version>.tar.gz` 的檔案：

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. 確認以下指令印出的值與 `bundle_sha256` 相同：

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. 解壓縮，進入新的資料夾，然後執行安裝程式：

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

請保留那個資料夾。它的 `.env` 保存你伺服器的金鑰，`images.env` 則記錄你執行的版本。

::: warning 備份 `.env`
`.env` 包含用於靜態加密的伺服器金鑰（`CONTENT_ENCRYPTION_KEY`，除非設定了 AWS KMS）以及伺服器的執行個體 ID。沒有金鑰就無法讀取加密的資料。
:::

| 選項 | 作用 |
| --- | --- |
| `--domain <name>` | 位於 `https://<name>`、自動啟用 HTTPS 的公開伺服器 |
| `--local` | 僅限這台機器，使用一般 HTTP |
| `--http-port <n>` | HTTP 的主機連接埠（預設為 `80`） |
| `--license-key <key>` | 一開始就使用的授權金鑰。沒有的話，伺服器會以設定模式啟動 |
| `--with-desktop` | 同時拉取即時畫面所需的桌面電腦映像檔。檔案較大 |
| `--monitoring` | 加入 Prometheus 和 Grafana |
| `--search` | 加入 SearXNG，讓機器人不需要搜尋金鑰就能搜尋網頁 |
| `--backups` | 加入每日加密的異地備份。請參閱 [維運](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS 在通道或其他代理處終止。需要 `--domain` |
| `--turn-host <name>` | 即時畫面使用的名稱或 IP（與 `--domain` 不同時） |
| `--admin-email <list>` | 以逗號分隔的執行個體管理員電子郵件 |
| `--settings <file>` | 將檔案中的 `KEY=VALUE` 行合併到 `.env` |
| `--no-start` | 寫入 `.env` 並拉取映像檔，但不啟動 |

`./install.sh --help` 也會列出這些選項。再次執行時會保留 `.env`，所以你的資料、金鑰和執行個體 ID 都會保留。

### `--local` 與 `--domain` 的比較

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| 網址             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | 無                                    | 自動（透過 Caddy 使用 Let's Encrypt）       |
| 誰能連到它    | 這台機器                            | 任何能連到該網域的人               |
| 註冊允許清單   | 可使用（hook 透過 Docker 網路執行） | 可使用                             |
| 即時畫面 TURN 主機 | `localhost`                             | 該網域                                    |

## 驗證映像檔

每個映像檔都以 [cosign](https://docs.sigstore.dev) 簽署。`images.env` 會以摘要值固定每個映像檔，讓服務堆疊執行的內容與版本所列完全一致。

## 第一次登入與執行個體擁有者

在新伺服器上建立的第一個帳號會成為**執行個體擁有者**。擁有者可以在「設定」下使用管理主控台，查看各項服務的健康狀態、管理工作區，以及檢查更新。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

管理主控台會在閒置五分鐘、App 進入背景，以及你離開時鎖定。**立即鎖定** 會馬上鎖定。你可以用帳號密碼或以電子郵件寄送的一次性代碼解鎖（以電子郵件寄送代碼需要 SMTP）；開啟兩步驟登入的帳號也要輸入驗證器代碼。App 的其他部分會保持登入。管理變更會要求你以重新登入確認，最多每 45 秒一次。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

除了密碼之外，還有三種方式可以解鎖主控台並確認變更：

- iPhone、iPad 和 Android App，以及從 casama.ai 或 Mac App Store 下載的 Mac App 中的**螢幕鎖定**。在你用通行密鑰或密碼解鎖後，App 會提議幫你設定（或使用 **管理 → 安全性**）。裝置會在其安全晶片中建立一把金鑰，只有在通過 Face ID、Touch ID、指紋或裝置的密碼後才能使用；它會簽署來自你伺服器的一次性挑戰，伺服器再用金鑰的公開部分驗證。私密金鑰永遠不會離開裝置。裝置會列在 **管理 → 安全性** 下，也可以在那裡移除。你自行建置、沒有 Apple 簽署的 Mac App 無法保存這種金鑰，所以不會提供此選項。
- 在 App 能使用你通行密鑰的地方（網頁版，以及通行密鑰屬於 `casama.ai` 的伺服器上的 iPhone 和 Android App）**使用通行密鑰驗證**：只需一次 Face ID、指紋或裝置密碼驗證。
- **管理員 PIN 碼**，6 位數字，在 **管理 → 安全性** 下設定。它以加鹽雜湊的形式保存在你的伺服器上，絕不會存在裝置上，而且只能確認已登入的裝置。太容易猜到的 PIN 碼（000000、123456、121212 等）會被拒絕。連續輸入錯誤五次會將它關閉並寄信通知你；之後請設定新的 PIN 碼。設定、變更或移除 PIN 碼，或新增手機，需要在已設定好的手機上通過 Face ID、使用通行密鑰或密碼，絕不能用 PIN 碼。

以上每一種都同時算作兩個步驟，即使帳號有驗證器也一樣。伺服器會將這次檢查記錄在你目前登入的工作階段上（`POST /v1/admin/checks/device`、`/v1/admin/checks/passkey` 和 `/v1/admin/checks/pin`），並只對該工作階段視為重新登入。密碼是備援方式，若帳號開啟了兩步驟登入，接著還要輸入驗證器代碼。

API 會另外要求：管理讀取需在五分鐘內登入過，變更則需在一分鐘內登入過，若帳號有驗證器，還需要兩步驟代碼。Token 更新不會延長這些時限，所以即使主控台持續在使用，偶爾也會要求你重新驗證。同樣的一分鐘檢查也適用於核准管理機器人的動作、以執行個體擁有者身分建立掃描登入代碼，以及變更精選庫請求。API 和 CLI 呼叫端在收到 `admin_reauthentication_required` 或 `admin_confirmation_required`（HTTP 403）時必須重新驗證。自訂驗證 hook 必須保留已簽署的 `amr` 驗證方式和時間戳記，以及 `aal` 宣告；缺少證明會被拒絕，即使 Token 本身才剛核發也一樣。用來在「設定」中找到主控台、僅限擁有者的總覽，在一般工作階段下仍可使用；其中的執行個體彙總數量不需解鎖也能看到。

1. 開啟 Casama App，並將它指向你的伺服器（見下一節）。
2. 用電子郵件和密碼建立帳號。
3. 取得授權：請參閱 [取得授權](#get-your-license)。
4. 加入模型金鑰（或本機模型端點），然後建立你的第一個機器人。

新伺服器不會寄送電子郵件，所以請先使用密碼：以電子郵件寄送的登入連結需要 [SMTP](/self-hosting/configuration#email)。在你開啟電子郵件確認之前，新帳號都會自動確認。

若要明確指定擁有者，請在安裝資料夾的 `.env` 中，將 `INSTANCE_ADMIN_EMAILS` 設為以逗號分隔的電子郵件清單，然後執行 `casama selfhost up`。

## 取得授權

在取得授權之前，新伺服器處於設定模式：你可以登入、查看狀態並輸入授權，其他功能都還無法使用。

- **個人版**：開啟連到你伺服器的 Casama App，在它要求取得免費個人授權時用你的 Casama 帳號登入，或在伺服器上執行 `casama selfhost license personal`。
- **企業版或試用版**：輸入寄給你的金鑰。

請參閱 [授權](/self-hosting/licenses)。

## 連結 App 和 CLI

**在 App 中**（iOS、iPadOS、Android、macOS、Windows、Linux）：

1. 在登入畫面上，點一下 **更多選項**。
2. 點一下顯示目前伺服器的 **伺服器** 標籤。
3. 輸入你伺服器的網址，例如 `https://casama.example.com`，然後點一下 **連線**。

App 會記住這個網址。如果無法連到伺服器，錯誤畫面也會提供 **使用其他伺服器**。

**使用 CLI：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

你也可以用全域的 `--api` 選項為單一指令指定網址（`casama --api https://casama.example.com login --email you@example.com`），或設定 `CASAMA_API_URL`。

## 正式環境強化

### 為電腦使用 gVisor

gVisor（`runsc`）會為每台電腦提供各自的核心邊界。請在 Linux 主機上安裝它並向 Docker 註冊（請參閱 gVisor 的說明文件），然後確認 Docker 有列出它：

```sh
docker info | grep -i runsc
```

第一次安裝時會自動套用。在現有的安裝上，請自行設定：

1. 在安裝資料夾的 `.env` 中，設定 `SANDBOX_RUNTIME=runsc`。
2. 執行 `casama selfhost up`。

新的電腦會在 gVisor 下啟動。執行中的電腦會保留它們的執行環境，直到睡眠並喚醒為止。

沒有 gVisor 時，電腦會使用 Docker 的預設執行環境（runc），並搭配其他防護措施：非 root 使用者、唯讀的根檔案系統、不具任何 capabilities、`no-new-privileges`、每台電腦專屬的網路、egress 代理和資源限制。

### 在第二台主機上執行電腦

若是公開伺服器，請讓不受信任的程式碼和 Docker socket 遠離保存你資料的機器。在第二台主機上執行 supervisor、egress 代理和 TURN 中繼，並透過私有網路或 WireGuard 讓 API 和 worker 指向它。請參閱 [在獨立主機上執行電腦](/self-hosting/operations#run-computers-on-a-separate-host)。

### 防火牆

- 只允許傳入的 80/tcp、443/tcp 和 3478（UDP 和 TCP）。只有在以連接埠提供 Pages 時，才允許 8790/tcp。
- 讓 Grafana 只監聽 loopback 介面，並透過 SSH 通道連線。
- 絕對不要將 supervisor（8788）、API 的內部連接埠（8787）或 Postgres 暴露在網際網路上。
- Docker 發布的連接埠會略過某些主機防火牆（例如 ufw）。請從另一台機器確認只有上述連接埠會回應。

### 其他檢查

- 用專屬網域提供 Pages，讓機器人的頁面永遠不會與 Casama 共用來源。請參閱 [Pages](/self-hosting/configuration#core-and-urls)。
- 開啟電子郵件確認並設定 [SMTP](/self-hosting/configuration#email)。
- 用 `DISABLE_SIGNUP` 或 [註冊允許清單](/self-hosting/configuration#sign-ups-and-allowlists) 限制誰可以註冊。
- 設定 [加密備份](/self-hosting/operations#back-up-your-server)，並將備份複製到機器以外的地方。
- 考慮為工作區內容啟用 [靜態加密](/self-hosting/configuration#encryption-keys)。
- 將 `COMPUTER_HOST_MEMORY_GB` 維持在機器能負荷的數值。請參閱 [伺服器容量](/self-hosting/operations#server-capacity)。

## 此版本尚未提供

Kubernetes 的 Helm chart 預計在之後的版本推出。目前伺服器安裝使用 Docker Compose。

## 相關內容

- [自架](/self-hosting/)
- [授權](/self-hosting/licenses)
- [更新與還原](/self-hosting/updates)
- [設定](/self-hosting/configuration)
- [維運](/self-hosting/operations)
- [疑難排解](/self-hosting/troubleshooting)
