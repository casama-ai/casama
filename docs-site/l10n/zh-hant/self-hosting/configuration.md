# 設定

Compose 安裝的所有設定都放在同一個檔案裡：`.env`。安裝程式會在第一次執行時寫入它，內含自動產生的機密值和幾個預設值。本頁依主題分組，列出你可以放在其中的每個設定、它的預設值和作用。

旁邊的 `images.env` 會固定你所執行版本的映像檔；安裝程式和更新會寫入它。Compose 會替你設定哪些項目，請參閱 [資料庫與驗證](#database-and-auth)。

## 變更設定

1. 編輯 `.env`。每行一個 `NAME=value`。空白的值視為未設定。
2. 套用變更：

   ```sh
   casama selfhost up
   ```

   或者，不使用 CLI：

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose 會重新建立每個設定有變更的服務。所有 Casama 服務只在啟動時讀取設定，所以每次變更都需要這個步驟。`docker compose restart` 不夠：它會以舊設定重新啟動容器。

::: tip 選用設定檔
`casama selfhost up` 除了 `link` 之外不會指定任何 Compose 設定檔，而 `link` 只在遠端存取開啟時加入。如果你變更了監控、搜尋、頁面 PDF 或備份的設定，請加上該設定檔：`docker compose ... --profile monitoring up -d`。Docker Compose 也會從 env 檔讀取 `COMPOSE_PROFILES`，所以在 `.env` 中設定 `COMPOSE_PROFILES=monitoring,web`，每個指令都會保持啟用它們。如果你安裝時用了 `--backups`，重新執行 `./install.sh` 會自動加入 `backup` 設定檔。
:::

有些設定伺服器會讀取，但內建的 compose 檔不會傳入。這些設定列在 [進階設定](#advanced-settings) 下，並說明如何加入。

## 核心與網址

| 名稱                     | 預設值                         | 作用                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | 由安裝程式設定            | Caddy 提供的對象：網域（`casama.example.com`，自動 HTTPS）或 `:80`（一般 HTTP，用於 `--local` 或位於其他代理之後）。      |
| `CASAMA_PUBLIC_URL`      | 由安裝程式設定            | 公開網址，例如 `https://casama.example.com`。用作 API、App 和 Supabase 的網址，以及驗證的重新導向。       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | 網頁版 App 的網址，適用於它由獨立主機提供時（例如 `https://app.example.com`）。除非設定了 `CASAMA_OPEN_URL`，否則電子郵件和邀請中的連結都會指向這裡。 |
| `CASAMA_OPEN_URL`        | （空白）                         | 一個會在已安裝的 App 中開啟連結的頁面，若沒有安裝則在網頁版 App 中開啟（Casama Cloud 使用 `https://casama.ai/open`）。留空：連結會指向網頁版 App。 |
| `HTTP_PORT`              | `80`                            | Caddy 監聽 HTTP 的主機連接埠。                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Caddy 監聽 HTTPS 的主機連接埠。                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Caddy 提供 Pages 的位置：專屬網域（`pages.example.com`，自動 HTTPS）或連接埠。                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Pages 的公開網址，用於機器人頁面的連結。請設為與 `CASAMA_PAGES_SITE` 一致。                                        |
| `PAGES_PORT`             | `8790`                          | Caddy 為 Pages 發布的主機連接埠。                                                                                                  |
| `CORS_ORIGINS`           | （空白）                         | 其他允許從瀏覽器呼叫 API 的網頁來源，以逗號分隔。公開網址一律允許。                       |
| `CHROME_EXTENSION_IDS`   | Casama for Chrome 的 ID         | 允許從 Chrome 或 Edge 呼叫 API 的擴充功能 ID，以逗號分隔。預設值允許 Casama for Chrome。加入 ID 即可允許你自己建置的版本。 |
| `FIREFOX_EXTENSIONS`     | `true`                          | 允許 Casama for Firefox 呼叫 API。Firefox 會給每次安裝不同的位址，所以無法依 ID 列出；設為 `false` 則會阻擋它。 |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | API 和 Webhook 每分鐘的請求數上限，依已登入的使用者計算，否則依 IP 位址計算。Casama Link 端點的上限是十倍。 |
| `UPDATE_CHECK_URL`       | （空白：不檢查更新）       | 管理主控台檢查新版本的位置，格式與 GitHub 的 latest-release API 相同。                                         |
| `CASAMA_IMAGE_SERVER` 和其他 `CASAMA_IMAGE_*` | 來自版本，位於 `images.env` | 每個服務執行的確切映像檔，以摘要值（digest）固定。更新時會改寫它們。 |
| `CASAMA_ENGINE_VERSION`  | 來自版本，位於 `images.env` | 你執行的引擎版本。                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | 停止中的 API 在結束前，讓正在回應的請求完成的時間。                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | 部署時先啟動新的 API 再交接（SIGUSR2），舊的 API 繼續承載語音和電話通話的時間。              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | 停止中的 worker 讓每個機器人完成目前步驟的時間；執行會在下一個 worker 上繼續。                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Caddy 的 HTTP、HTTPS 和 Pages 連接埠監聽的位址。`--behind-proxy` 和 `--local` 會設為 `127.0.0.1`；`--lan` 會設為 `0.0.0.0`。                              |
| `TRUSTED_CLIENT_IP_HEADER` | （空白：`X-Forwarded-For`）    | 由你的邊緣節點設定、帶有呼叫者位址的標頭，用於未登入請求的速率限制。位於 Cloudflare 之後時為 `cf-connecting-ip`。      |
| `AUTH_RATE_LIMIT_HEADER` | （空白：Auth 的預設值）         | 作用同上，但用於 Supabase Auth 依呼叫者計算的登入限制。位於 Cloudflare 之後時為 `cf-connecting-ip`。                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | 固定容器名稱，以及機器人電腦的容器、網路和磁碟區所用的前綴。若要在同一台機器上執行兩套服務，請變更它。 |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | 登入 QR 碼開啟的頁面，它會把代碼交給 App。代碼位於 `#` 之後，因此頁面本身永遠不會收到它。           |

**Pages 使用專屬網域**。機器人的網頁從獨立的來源提供，讓頁面的指令碼永遠不會與 Casama 共用來源。在公開伺服器上，請為它們設定專屬名稱：

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

將該名稱的 DNS 指向伺服器；Caddy 會自動取得憑證。

**安裝後變更網址**。重新執行安裝程式不會變更網址。請一起編輯以下項目，然後執行 `casama selfhost up`：

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### 位於其他代理之後

如果由負載平衡器或其他反向代理終止 TLS：

1. 設定 `CASAMA_SITE=:80`，讓 Caddy 提供一般 HTTP。`./install.sh --behind-proxy --domain <name>` 會這樣設定。
2. 讓 `CASAMA_PUBLIC_URL` 保持為公開的 `https://` 網址。
3. 將你的代理導向 Caddy 的 HTTP 連接埠（`HTTP_PORT`），包括 WebSocket 升級。
4. 設定 `HTTP_BIND=127.0.0.1`（安裝程式使用 `--behind-proxy` 時會這樣設定）。Docker 發布的連接埠會略過主機防火牆，所以 `0.0.0.0` 會讓任何能連到伺服器 IP 的人取得一般 HTTP。
5. 讓連接埠 3478（UDP 和 TCP）能直接連線以使用即時畫面，並將 `TURN_PUBLIC_HOST`（`--turn-host`）設為一個僅以 DNS 指向伺服器、不經過 HTTP 代理的名稱。媒體只在 coturn 內部流動，所以不需要開放中繼範圍 49160–49260。
6. 如果代理是同一台機器上的通道（例如 Cloudflare Tunnel），每個請求都會從通道自己的位址抵達 Caddy。請將 `TRUSTED_CLIENT_IP_HEADER` 設為帶有真實位址的標頭（Cloudflare 為 `cf-connecting-ip`），否則所有未登入的呼叫者會共用同一個速率限制。

## 授權

| 名稱 | 預設值 | 作用 |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | 在自架 compose 檔中為 `on` | 啟用授權檢查。 |
| `CASAMA_INSTANCE_ID` | 自動產生 | 這台伺服器的隨機 ID。安裝程式只會寫入一次；請保留它。你的授權與它綁定。 |
| `CASAMA_LICENSE_KEY` | （空白） | 授權金鑰。桌面 App 會把你的個人金鑰寫在這裡。之後在 App 中或以 `casama selfhost license` 設定的金鑰會存在資料庫中，若較新則以它為準。 |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | 伺服器續期授權的位置。 |

請參閱 [授權](/self-hosting/licenses)。

## 自動產生的機密值

安裝程式會在第一次執行時產生這些值。除非表格標明可以安全變更，否則請勿在執行中的伺服器上編輯：其中有幾個已寫入資料庫，或彼此相依。

| 名稱                     | 說明                                                                     | 可以安全變更嗎？                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Postgres 和 Supabase 服務角色的密碼                           | 否。Postgres 會保留第一次啟動時的密碼。              |
| `WORKER_DB_PASSWORD`     | `casama_worker` 的密碼，這是 worker 權限最小的資料庫角色       | 是。`migrate` 服務每次啟動時都會重新設定它。                |
| `AUTH_HOOK_SECRET`       | 註冊 hook 的共用機密（`v1,whsec_…`），位於 Auth 和 API 上         | 是，前提是兩個地方都要變更，並重新啟動 Auth 和 API。      |
| `JWT_SECRET`             | 用於簽署 Supabase Token                                                          | 否。`ANON_KEY` 和 `SERVICE_ROLE_KEY` 是用它簽署的。               |
| `ANON_KEY`               | Supabase anon 金鑰（JWT）                                                      | 否                                                                     |
| `SERVICE_ROLE_KEY`       | Supabase 服務角色金鑰（JWT）                                              | 否                                                                     |
| `SECRET_KEY_BASE`        | Supabase Realtime 的機密值                                                     | 否                                                                     |
| `REALTIME_ENC_KEY`       | Supabase Realtime 的加密金鑰                                             | 否                                                                     |
| `SAML_PRIVATE_KEY`       | Supabase Auth 的 SAML 簽署金鑰（RSA、PKCS#1、base64 DER）                     | 否                                                                     |
| `SUPERVISOR_TOKEN`       | API 和 worker 用於 supervisor 的 Token（16 個字元以上）                 | 是，需完整執行 `casama selfhost up`                                   |
| `COMPUTER_TOKEN_SECRET`  | 用來衍生每台電腦自己的 Token                                             | 否。現有的電腦會停止回應。                            |
| `EGRESS_CONTROL_TOKEN`   | supervisor 用於 egress 代理控制 API 的 Token                      | 是，需完整執行 `casama selfhost up`                                   |
| `INTERNAL_TOKEN`         | API 內部端點的共用機密（32 個字元以上）                | 是，需完整執行 `casama selfhost up`                                   |
| `TURN_SECRET`            | coturn 用於短效即時畫面憑證的共用機密（16 個字元以上）   | 是，需完整執行 `casama selfhost up`                                   |
| `SEARXNG_SECRET`         | SearXNG 自己的機密值（search 設定檔）                                          | 是，需完整執行 `casama selfhost up`                                   |
| `METRICS_TOKEN`          | `/metrics` 的 Bearer Token（16 個字元以上）                                   | 是。Prometheus 重新啟動時會套用。                           |
| `GRAFANA_ADMIN_PASSWORD` | Grafana 的 `admin` 密碼（monitoring 設定檔）                                | 只能在 Grafana 第一次啟動前變更；之後請在 Grafana 中變更。     |

除非你使用 AWS KMS，否則安裝程式也會產生 `CONTENT_ENCRYPTION_KEY`。請參閱 [加密金鑰](#encryption-keys)：它無法像其他值一樣變更。

## 資料庫與驗證

Compose 會用自動產生的機密值為 API 和 worker 設定這些項目。只有在自訂部署時才需要自行設定。

| 名稱                        | 預設值                       | 作用                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` 或 `worker`。API 和 worker 使用同一個映像檔。                                                     |
| `PORT`                      | `8787`                        | API 的 HTTP 連接埠。                                                                                          |
| `NODE_ENV`                  | `development`                 | 在正式環境中設為 `production`（Compose 會這樣設定）。                                                                |
| `DATABASE_URL`              | 必填                      | 具完整權限的 Postgres URL，供 API 使用。                                                                    |
| `WORKER_DATABASE_URL`       | 未設定時使用 `DATABASE_URL`  | worker 權限最小的 URL（`casama_worker`）。Compose 會用 `WORKER_DB_PASSWORD` 組成它。               |
| `SUPABASE_URL`              | 必填                      | Supabase 的公開網址。Compose 使用 `CASAMA_PUBLIC_URL`，因為 Caddy 會轉送 `/auth/v1` 等路徑。        |
| `SUPABASE_ANON_KEY`         | 必填                      | Supabase anon 金鑰。App 會從伺服器取得它。                                                            |
| `SUPABASE_JWT_SECRET`       | （空白：使用 JWKS 驗證）     | Supabase 的 HS256 機密值。未設定時，會依專案的 JWKS 驗證 Token。                           |
| `SUPABASE_SERVICE_ROLE_KEY` | （空白）                       | SAML SSO 管理和登入代碼（掃描登入）需要用到。                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | 伺服器本身連到 Supabase 的方式。Compose 使用 `http://kong:8000`，因為從服務堆疊內部連公開網址不一定有回應。 |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | App 的公開網址。CORS 一律允許。                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | 當頁面應將連結交給已安裝的 App 時，電子郵件、邀請和分享中的連結從哪裡開始（D-326）。Compose 使用 `CASAMA_OPEN_URL`。 |
| `PUBLIC_API_URL`            | 請求的來源          | API 的公開網址，用於 OAuth 重新導向、電話通話 Webhook 和即時畫面。                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Pages 的公開網址。Compose 會從 `CASAMA_PAGES_URL` 設定它。                                              |
| `PAGES_PORT`                | （未設定：不提供 Pages）     | API 程序提供 Pages 的連接埠。Compose 在服務堆疊內部使用 `8790`。                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | worker 連到 API 內部端點的方式。                                                           |
| `INTERNAL_TOKEN`            | 從 `DATABASE_URL` 衍生   | 內部端點的共用機密。請一律設定隨機值；在正式環境中若未設定，伺服器會發出警告。  |
| `SERVER_ALARM_TOKEN`        | （未設定：路由關閉）            | `POST /hooks/server-alarm` 的 Bearer Token：主機自己的監控指令碼可以用它向擁有者發出警示。      |
| `SUPERVISOR_URL`            | （未設定：沒有電腦）         | 沙箱 supervisor 的網址。Compose 使用 `http://casama-selfhost-supervisor:8788`。                               |
| `SUPERVISOR_TOKEN`          | （未設定）                       | supervisor 的 Token。                                                                                      |

## 頁面 PDF

頁面上的 **匯出 PDF** 會用無桌面的 Chromium 列印頁面。Chromium 無法在一般容器內保有自己的沙箱，所以它在專屬的容器中執行（Gotenberg，約 500 MB）。這個容器不持有任何機密，並位於只有 API 的私有網路上：沒有網際網路，也沒有資料庫。頁面依 API 傳送的內容列印；外部網址和其他檔案都會被封鎖。

1. 在 `.env` 的 `COMPOSE_PROFILES` 中加入 `pdf`（或傳入 `--profile pdf`）。
2. 在同一個檔案中設定 `PDF_RENDERER_URL=http://pdf:3000`。
3. 執行 `docker compose --env-file .env --env-file images.env up -d`。

| 名稱               | 預設值                 | 作用                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | （空白：關閉 PDF 匯出） | PDF sidecar 的網址。Compose：`http://pdf:3000`。 |

### 機器人製作的 PDF 和 Word 檔

機器人直接在 worker 中把文字製作成 PDF 和 Word 檔，不需要 sidecar，也不需要電腦。伺服器映像檔內含支援中文、日文和韓文的 Noto Sans CJK，所以不需要任何設定。如果你在映像檔之外執行 worker，請安裝 Noto Sans CJK（`NotoSansCJK-Regular.ttc` 和 `NotoSansCJK-Bold.ttc`），並將 `CJK_FONT_DIR` 指向它們所在的資料夾。少了這些字型，含有這些語言的 PDF 會被拒絕並顯示清楚的訊息；其他功能都照常運作。

| 名稱           | 預設值                          | 作用                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | 存放 Noto Sans CJK 字型集的資料夾。      |

## 邀請連結

邀請連結的格式是 `<PUBLIC_APP_URL>/join/<token>`。如果網頁版 App 有在執行，它會顯示邀請；沒有的話，Caddy 會把 `/join/*` 導向 API 提供的小頁面，上面有 **在 Casama 中開啟**。若要讓連結直接開啟已安裝的 App，請發布 App 連結檔案：

| 名稱                  | 預設值            | 作用                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | （空白：不提供檔案）   | 用於 `/.well-known/apple-app-site-association` 的 iOS App ID（`TEAMID.ai.casama.app`，以逗號分隔）。 |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | 用於 `/.well-known/assetlinks.json` 的 Android 套件名稱。                                              |
| `ANDROID_CERT_SHA256` | （空白：不提供檔案）   | Android 簽署憑證的 SHA-256 指紋，以逗號分隔。                       |
| `APP_STORE_URL`       | （空白）            | 邀請頁面上連結的 App Store 頁面。                                                      |
| `PLAY_STORE_URL`      | （空白）            | 邀請頁面上連結的 Google Play 頁面。                                                    |

App 只會認領內建網域的連結，所以在你自己的網域上，連結會開啟邀請頁面，頁面上的 **在 Casama 中開啟** 按鈕會開啟 App，並將它指向你的伺服器。

## 電子郵件

Supabase Auth 透過 SMTP 寄送登入連結、確認信和密碼重設信。Casama 透過同一個 SMTP 伺服器寄送邀請，或在設定了 `RESEND_API_KEY` 時透過 Resend 寄送。電子郵件是選用的：沒有它，大家就用密碼登入，邀請則會傳回一組可分享的代碼。

| 名稱                | 預設值                        | 作用                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | （空白：Auth 不寄送電子郵件）   | 你的 SMTP 伺服器。                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP 連接埠。`465` 從一開始就使用 TLS；其他連接埠需要 STARTTLS。                                  |
| `SMTP_USER`         | （空白）                        | SMTP 使用者名稱。                                                                                       |
| `SMTP_PASS`         | （空白）                        | SMTP 密碼。                                                                                        |
| `SMTP_ADMIN_EMAIL`  | （空白）                        | Auth 電子郵件的寄件地址。                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | 不需電子郵件就確認新帳號。SMTP 可以運作後，請設為 `false`。                                   |
| `RESEND_API_KEY`    | （空白）                        | 用於邀請郵件的 Resend 金鑰，取代 SMTP。兩者都沒有時，邀請會傳回一組可分享的代碼。  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Casama 自己的郵件的寄件者。                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | （空白）              | 當 SMTP 伺服器或 `RESEND_API_KEY` 失敗時，Casama 自己的郵件改用的 Resend 金鑰。Auth 的郵件不會改用備援。 |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | 備援的寄件者。它的網域必須在 Resend 中完成驗證。                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | App 沒有指定目的地時，Auth 郵件連結會前往的位置。請設為你的網頁版 App 網址。  |
| `EMAIL_TEMPLATE_*`  | Casama 的品牌範本     | Auth 郵件範本的網址（`_MAGIC_LINK`、`_CONFIRMATION`、`_INVITE`、`_RECOVERY`、`_EMAIL_CHANGE`、`_REAUTHENTICATION`）。覆寫其中一個即可使用你自己的範本。 |

Auth 郵件中的連結會前往 `<CASAMA_PUBLIC_URL>/auth/v1/verify`，Caddy 會把它轉給 Auth。

若要開啟電子郵件確認和登入連結：

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## 註冊與允許清單

| 名稱                     | 預設值                          | 作用                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | （空白：第一個帳號）       | 執行個體擁有者的電子郵件，以逗號分隔，他們可以使用管理主控台。                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` 會關閉 Supabase Auth 的新註冊。                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | （空白：任何人）                  | 只有這些電子郵件或網域可以註冊，以逗號分隔：`ana@example.com,@example.org`（網域也可以寫成 `example.org`）。       |
| `SIGNUP_HOOK_ENABLED`    | `false`（安裝程式會設為 `true`） | `true` 會讓 Supabase Auth 呼叫 Casama 的註冊 hook。允許清單需要它，它也會在註冊時保留授權的席位。 |
| `SIGNUP_WAITLIST`        | `auto`                           | Casama Cloud 的候補名單和邀請關卡。`auto` 表示只在啟用計費的地方生效，也就是 Casama Cloud。自架伺服器不受影響，什麼都不會改變。你自己的開關是 `SIGNUP_ALLOWED_EMAILS`、`SIGNUP_INVITED_ONLY` 和 `DISABLE_SIGNUP`。 |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | App 和註冊被拒時，引導大家加入候補名單或輸入代碼的位置。只在有候補名單的地方使用。               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Casama Cloud 的 OpenRouter 金鑰所設的每日花費上限，在此同步設定。如果前一天的用量超過上限的 60%，候補名單的每日批次就會跳過一天。只在有候補名單的地方使用。 |
| `AUTH_HOOK_SECRET`       | （空白）                          | hook 的簽署機密，`v1,whsec_<base64>`。由 Auth 和 API 共用。                                                              |
| `SIGNUP_HOOK_URI`        | 由安裝程式設定             | Auth 呼叫 hook 的位置：`http://host.docker.internal:8787/hooks/auth/before-user-created`，也就是位於 Docker 私有 `signup-hook` 網路上的 API，所有安裝都一樣（在該網路出現之前的伺服器使用 `https://<domain>/hooks/auth/before-user-created`；`selfhost update` 會把它們遷移過來）。 |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Supabase Auth 在登入後接受的重新導向網址，以逗號分隔。為了 App，請保留預設值：iPhone、Mac 和 Android 會經由 `casama://` 返回，Windows 和 Linux 則經由 `127.0.0.1` 上的監聽程式返回。 |
| `SAML_ENABLED`           | `true`                           | Supabase Auth 中的 SAML SSO。工作區透過 API 註冊自己的身分提供者（需要包含此功能的企業授權）。                    |
| `ABUSE_CONTROLS`         | `auto`（自架時關閉）    | `auto`、`on` 或 `off`。註冊驗證、電腦啟動前需驗證電子郵件，以及在 egress 濫用時停權。專為 Casama Cloud 設計。    |
| `EGRESS_ABUSE`           | `off`                            | `on` 會讓 egress 代理拒絕來自電腦的郵件和挖礦流量，並加以回報。                                          |

若要將註冊限制在你的團隊：

1. 產生一組機密值：

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. 加入 `.env`：

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. 執行 `casama selfhost up`。

允許清單適用於所有登入方式，包括 Google 和 Apple。其他人會看到「僅限核准的電子郵件地址」。有允許清單但沒有 hook 機密時，會拒絕所有註冊，而不是允許所有人。

::: warning
`SIGNUP_HOOK_URI` 必須是空白、`https://` 網址，或安裝程式的 `http://host.docker.internal:8787/…` 網址。任何其他一般 `http://` 網址都會讓 Supabase Auth 無法啟動，即使 hook 已關閉也一樣。
:::

## Apple 和 Google 登入

登入畫面提供 **透過 Apple 繼續** 和 **透過 Google 繼續**。新伺服器預設兩者都關閉，所以在你設定好之前，大家都用電子郵件登入。這些是大家用來進入 Casama 的帳號。用於 Gmail、Google 日曆和 Google 雲端硬碟的 Google 用戶端是另一套設定，請見下方的 [整合](#integrations)。

| 名稱                     | 預設值 | 作用                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` 會開啟「透過 Apple 繼續」。                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | （空白） | 以逗號分隔。先放 Services ID，再放 App ID `ai.casama.app`。前者用於瀏覽器流程，App ID 則用於 iPhone 和 Mac 上的系統面板。           |
| `APPLE_AUTH_SECRET`      | （空白） | Apple 的用戶端密碼，是一個已簽署的 Token。它會在六個月內到期。請在到期前用同一把金鑰產生新的，否則瀏覽器登入會開始失敗。             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` 會開啟「透過 Google 繼續」。                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | （空白） | Google Cloud 的網頁用戶端 ID。若要讓你自己建置的 App 在 iPhone 和 Mac 上使用 Google 的登入面板，請在逗號後加上它的 iOS 用戶端 ID。           |
| `GOOGLE_AUTH_SECRET`     | （空白） | 該用戶端的密碼。                                                                                                                                                 |

Apple 和 Google 都會把大家送回 `https://<your domain>/auth/v1/callback`。請註冊這個完全相同的網址。在 Apple 上，它是 Services ID 的返回網址；在 Google 上，它是網頁用戶端的已授權重新導向 URI。如果 Apple 和 Google 連到 Auth 時使用的名稱不是 `CASAMA_PUBLIC_URL`，請在 `AUTH_CALLBACK_URL` 中設定那個完整網址。

1. 在 Apple Developer 帳號中，為 App ID `ai.casama.app` 開啟「使用 Apple 登入」。建立一個 Services ID 和一把金鑰。在 `APPLE_AUTH_CLIENT_IDS` 中先放 Services ID，再放 `ai.casama.app`。
2. 在 Google Cloud 中建立網頁 OAuth 用戶端（不是 iOS 或 Android 用戶端），並複製它的 ID 和密碼。
3. 將這些值加入 `.env`，然後執行 `casama selfhost up`。

Apple 要求使用「使用 Apple 登入」的 App，在使用者刪除帳號時撤銷其 Apple Token。只要把同一把「使用 Apple 登入」金鑰交給伺服器，它就會處理：App 會轉交 Apple 在登入時傳回的內容，刪除帳號時就會向 Apple 撤銷它。

| 名稱                       | 預設值                | 作用                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | （空白）                | 「使用 Apple 登入」金鑰：`.p8` 檔案的內容，或其路徑。 |
| `APPLE_SIGNIN_KEY_ID`      | （空白）                | 金鑰的 ID。                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | （空白）                | 你的 Apple 團隊 ID。                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | 系統面板登入時使用的 App ID。                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | 瀏覽器登入使用的 Services ID。                       |

## 通行密鑰

大家在「設定 → 通行密鑰」中加入通行密鑰後，就能用它登入（Face ID、指紋或螢幕鎖定）。在你自己的伺服器上，這項功能可在瀏覽器中、你的網域下使用。App Store 和 Google Play 上的 App 綁定 `casama.ai`，所以連到其他伺服器時會隱藏通行密鑰。

| 名稱                 | 預設值               | 作用                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` 會開啟通行密鑰。                                                               |
| `PASSKEY_RP_ID`      | （空白）               | 你的網域，不含 `https://`，例如 `casama.example.com`。開啟時為必填。     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | 提供網頁版 App 的網址，以逗號分隔，適用於除了公開網址之外還有其他網址時。 |

通行密鑰屬於它的網域。之後若變更 `PASSKEY_RP_ID`，每個人都得重新加入通行密鑰。

iPhone 和 Mac 使用 Apple 的系統面板，所以用戶端 ID 清單中需要有 `ai.casama.app`。Android、Windows、Linux 和網頁版會開啟瀏覽器，用戶端密碼就是為此而設。請在 `ADDITIONAL_REDIRECT_URLS` 中保留 `casama://app/login-callback`（Android）和 `http://127.0.0.1:*/auth/callback`（Windows 和 Linux）。如果網頁版 App 由其他網址提供，也請加入該網址。

## 模型與 AI Gateway

大家可以在 App 中（設定 → 模型金鑰）或用 `casama credential add` 加入自己的模型金鑰。任何與 OpenAI 相容的端點都可以，包括本機的 Ollama。這些設定會變更整台伺服器的預設值。

| 名稱                        | 預設值            | 作用                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | OpenRouter 上新機器人的預設模型。                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | OpenAI 上新機器人的預設模型。                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`、`low`、`medium`、`high`、`xhigh` 或 `max`。                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | 工具數量超過此值的機器人，會在需要時才載入其餘工具。`0` 表示關閉。                                                       |
| `CHATGPT_SIGN_IN`           | `auto`（開啟）        | `auto`、`on` 或 `off`。讓大家使用自己的 ChatGPT 方案，而不是 API 金鑰。每個方案只服務它的擁有者。除非啟用計費，否則 `auto` 為開啟。請參閱 [連結 ChatGPT 方案](/guide/bots#connect-a-chatgpt-plan)。 |
| `RUN_CONCURRENCY`           | `20`               | 一個 worker 同時處理的執行數量。請參閱 [擴充規模](/self-hosting/operations#scaling)。                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | 在這些執行中，一個工作區同時可以進行多少個；其他執行會排隊等候。`0` 表示不設限。 |
| `AI_GATEWAY_URL`            | （空白）            | 將模型呼叫經由 Cloudflare AI Gateway 傳送：`https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`。                     |
| `AI_GATEWAY_TOKEN`          | （空白）            | 需驗證的閘道所用的 Token，以 `cf-aig-authorization` 傳送。                                                              |
| `GOOGLE_AI_API_KEY`         | （空白）            | 全伺服器共用的 Google AI 金鑰：沒有自己的 Gemini 或 OpenAI 金鑰的工作區，即時通話會使用它。這些通話的費用由你支付給 Google。 |
| `LIVE_CALL_RELAY`           | `on`               | `on` 或 `off`。啟用計費時，以額度支付的即時通話會經由 API（`PUBLIC_API_URL`），依 Gemini 回報的用量計費，而不是依 App 回報的用量。未啟用計費或設為 `off` 時，App 會直接與 Gemini 溝通。 |

設定 `AI_GATEWAY_URL` 後，OpenAI、Anthropic、Google、xAI 和 OpenRouter 金鑰的呼叫都會經由閘道，以使用快取、紀錄和速率限制。有自己基礎網址的憑證會保留該網址。

**本機模型**。若要使用在伺服器上執行的 Ollama，請用 [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) 允許伺服器連到它，然後以 worker 容器能連到的位址，將它加為與 OpenAI 相容的憑證。在 Docker Desktop 上是 `host.docker.internal`：

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

在 Linux 上，請改用主機的區域網路位址（例如 `http://192.168.1.20:11434/v1`）。

加上 `--embedding-model embeddinggemma`（先執行 `ollama pull embeddinggemma`），讓記憶搜尋也在本機執行；若某個模型能讀取圖片但無法從名稱辨識，請加上 `--vision-model <name>`。詳情請見 [本機模型](/guide/bots#local-models)。

## 物件儲存空間

電腦睡眠時，其家目錄會封存到物件儲存空間，檢查點也保存在那裡。預設情況下，supervisor 會把它們存在 `objects` Docker 磁碟區中，在單一主機上不需要額外設定。

若使用與 S3 相容的儲存空間（`s3` 設定檔中的 SeaweedFS、Cloudflare R2、AWS S3 等），supervisor 會讀取以下設定：

| 名稱                    | 預設值                | 作用                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | （檔案系統）           | 設為 `s3` 即可使用與 S3 相容的儲存空間。                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | 檔案系統儲存空間的資料夾。                                     |
| `S3_BUCKET`             | 使用 `s3` 時必填     | Bucket 名稱。                                                         |
| `S3_ENDPOINT`           | （AWS）                  | 端點，例如 `http://casama-s3:8333` 或 `https://<account>.r2.cloudflarestorage.com`。 |
| `S3_REGION`             | （空白）                | 區域，例如 R2 使用 `auto`。                                   |
| `S3_ACCESS_KEY_ID`      | （空白）                | 存取金鑰。`s3` 設定檔也會用它建立 SeaweedFS 的使用者。  |
| `S3_SECRET_ACCESS_KEY`  | （空白）                | 私密存取金鑰。                                                          |
| `S3_PREFIX`             | （空白）                | Bucket 內的金鑰前綴。                                        |
| `S3_CREATE_BUCKET`      | （關閉）                  | `true` 會在啟動時建立 Bucket。                                  |

::: warning 內建的 compose 檔不會將這些設定傳給 supervisor
只有 `S3_ACCESS_KEY_ID` 和 `S3_SECRET_ACCESS_KEY` 會傳到 `s3` 服務。若要讓 supervisor 改用 S3，請依 [進階設定](#advanced-settings) 的說明，將設定加入 compose 檔中 `supervisor` 服務的 `environment:`。切換儲存空間不會搬移現有的封存檔，所以請在電腦睡眠之前切換，或自行將 `objects` 磁碟區的內容複製到 Bucket。
:::

在同一台主機上使用 SeaweedFS：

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

然後以該設定檔啟動：

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` 只會封存 `objects` 磁碟區。使用 S3 時，請用儲存空間供應商的工具備份 Bucket。

### 內容庫的檔案

API 和 worker 還有第二個儲存空間：機器人在回覆中交付的檔案（內容庫會連同其版本一起保存），以及聊天中的圖片、影片和音訊。預設是掛載在 `/data/library` 的 `library` Docker 磁碟區。若要改存在與 S3 相容的儲存空間，請在 `.env` 中設定以下項目；Compose 會把它們傳給 API 和 worker：

| 名稱                            | 預設值         | 作用                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | （檔案系統）    | 設為 `s3` 即可使用與 S3 相容的儲存空間。                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | 檔案系統儲存空間的資料夾。                   |
| `LIBRARY_S3_BUCKET`             | 使用 `s3` 時必填 | Bucket 名稱。                                    |
| `LIBRARY_S3_ENDPOINT`           | （AWS）           | 端點，例如 R2 網址。               |
| `LIBRARY_S3_REGION`             | `auto`          | 區域。                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | （空白）         | 存取金鑰。                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | （空白）         | 私密存取金鑰。                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Bucket 內的金鑰前綴。                      |

排程執行的 `backup` 容器會包含 `library` 磁碟區（`library.tar.gz`）。`casama selfhost backup` 則不會；請參閱 [備份你的伺服器](/self-hosting/operations#back-up-your-server)。

## 電腦與沙箱

這些設定是給 supervisor 的。代管供應商及其設定請見 [電腦供應商](/self-hosting/computers)。

| 名稱                 | 預設值                 | 作用                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | 每台新電腦的記憶體，單位為 MB。swap 上限與此相同。沒有記錄規格的電腦，API 也會以此數值計算。 |
| `COMPUTER_HOST_MEMORY_GB` | 由安裝程式設定 | 所有代管電腦合計可使用的記憶體，單位為 GB。超過時啟動電腦會以 `capacity_full` 等候。安裝程式會設為機器記憶體減去 4 GB（至少 2）。`0` 表示不設限。請參閱 [伺服器容量](/self-hosting/operations#server-capacity)。 |
| `WARM_POOL_SIZE`     | `0`（關閉）               | 預先啟動並待命的無桌面電腦數量，讓新電腦能立即啟動。僅限 Docker 供應商。         |
| `SANDBOX_RUNTIME`    | 由安裝程式設定    | 電腦使用的 Docker 執行環境：gVisor 用 `runsc`，留空則使用 Docker 的預設值。                                 |

## 網路與對外連線

| 名稱                    | 預設值           | 作用                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | （空白）           | API 和 worker 可以呼叫的私有網路，以逗號分隔的 CIDR，例如 `192.168.1.0/24`。除此之外，所有私有位址都會被封鎖。     |
| `TURN_PUBLIC_HOST`      | 由安裝程式設定 | 觀看者連到 TURN 中繼時使用的主機名稱。可以是網域，使用 `--local` 時為 `localhost`，使用 `--lan` 時為區域網路位址。                                                 |
| `TURN_HOST_PORT`        | `3478`            | TURN 中繼發布的主機連接埠，也是提供給觀看者的連接埠。3478 已被占用時，「在這台電腦上執行 Casama」會改用其他連接埠。              |
| `TURN_BIND`             | `0.0.0.0`         | TURN 連接埠監聽的位址。`--local` 會設為 `127.0.0.1`；`--lan` 會設為 `0.0.0.0`。                                                                            |

`OUTBOUND_ALLOW_CIDRS` 涵蓋伺服器為機器人和使用者發出的呼叫：模型端點（例如 Ollama）、密碼管理工具（例如 Vaultwarden）、連線、MCP 伺服器和記憶後端。它不會改變電腦能連到哪裡。egress 代理一律會為電腦封鎖私有、loopback、link-local（雲端中繼資料）、CGNAT、多播和保留位址。

## 語音與電話通話

讓機器人透過工作區自己的 Twilio 帳號撥打其他號碼的功能已經完成，但目前是關閉的。若要試用，請在伺服器上設定 `PHONE_CALLS=true`（機器人會取得 `voice.call` 工具），並以 `--dart-define=PHONE_CALLS=true` 建置 App（管理員會看到 **工作區設定** → **電話撥打**）。它需要公開的 `https://` 網址，因為 Twilio 會回呼 `PUBLIC_API_URL`（Compose 會將它設為 `CASAMA_PUBLIC_URL`）。

若要透過 PushKit 讓 iPhone 響鈴接聽來電，並在有變動時立即更新 iPhone 和 Mac 的小工具，伺服器需要該 App bundle 的 APNs Token 金鑰：

| 名稱            | 預設值   | 作用                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | （空白）   | APNs Token 金鑰：`.p8` 檔案的內容。     |
| `APNS_KEY_ID`   | （空白）   | 金鑰的 ID。                                      |
| `APNS_TEAM_ID`  | （空白）   | 你的 Apple 團隊 ID。                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | App 的 VoIP 推播主題。              |
| `APNS_TOPIC_APP` | `ai.casama.app` | App 的 bundle ID。小工具推播會傳送到 `<bundle id>.push-type.widgets`。 |

沒有金鑰時，已連結 Casama Cloud 的伺服器會像傳送其他通知一樣，透過 Casama Cloud 的中繼傳送小工具更新推播。推播只會告知有東西變動了，小工具接著會從你的伺服器取得要顯示的內容。未連結也沒有金鑰時，iPhone 和 Mac 的小工具仍會依自己的排程更新；Android 小工具則透過 `FCM_SERVICE_ACCOUNT` 更新。

手錶 App（Apple Watch 和 Wear OS）使用自己的金鑰連到你的伺服器，並透過手機 App 登入，因為手錶無法得知你伺服器的網址。它們的推播也經由同一個中繼。請參閱 [在 Apple Watch 上使用 Casama](/guide/apple-watch)。

## 推播通知

| 名稱                   | 預設值   | 作用                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | （空白）   | 建置 App 所用 Firebase 專案的 Firebase 服務帳戶 JSON，寫成一行。未設定：沒有推播。 |
| `FCM_SENDER_ID`        | （空白）   | 該 Firebase 專案的編號（它的寄件者 ID）。Casama for Chrome 會用它註冊推播；未設定時，擴充功能會在 Chrome 開啟期間每分鐘檢查一次。 |

推播只會送達與服務帳戶使用同一個 Firebase 專案建置的 App。沒有推播時，App 內的收件匣仍會顯示每則通知。

App Store 和 Google Play 上的 App 是以 Casama 的 Firebase 專案建置的，所以你自己的金鑰無法送達它們。請改為將伺服器連結到 Casama Cloud，只要 `FCM_SERVICE_ACCOUNT` 為空白，它的通知和來電響鈴就會免費經由那裡傳送：在你自己電腦上的伺服器使用 `casama selfhost remote on`，有自己網域的伺服器使用 `casama selfhost remote link`。開啟 **隱私通知** 後，通知不會帶有任何文字。請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access#notifications)。

## 整合

| 名稱                          | 預設值   | 作用                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | （空白）   | 你的 Google OAuth 用戶端，用於 Gmail、Google 日曆和 Google 雲端硬碟連線。                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | （空白）   | 它的用戶端密碼。                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | （空白）   | 你的 Zoho OAuth 用戶端，用於一次登入即可使用的 Zoho App（Mail、CRM、Desk、Books）。請參閱 [外部連線](/guide/connections#zoho)。                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | （空白）   | 它的用戶端密碼。                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | （空白）   | 不支援自動註冊的 App 所用的 OAuth 用戶端，以 App ID 為鍵的 JSON：`{"slack":{"client_id":"...","client_secret":"..."}}`。                     |
| `COMPOSIO_API_KEY`            | （空白）   | 全伺服器共用的 Composio 金鑰。設定後，自身登入需要伺服器所沒有的用戶端的 App（GitHub、Slack、Asana、沒有 Google 用戶端時的 Google App 等）會提供 **透過 Composio 登入**。管理主控台的「服務」分頁可以切換回使用大家自己的帳號。 |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | App 登入後，服務商把大家送回的位置。只有在服務商必須使用其他網址時才需要變更。                                 |
| `SEARXNG_URL`                 | （空白）   | 用於網頁搜尋的 SearXNG 執行個體，供沒有自己搜尋金鑰（Brave Search、Tavily、Parallel 或 Serper）的工作區使用。免費：`./install.sh --search` 會執行一個（`http://searxng:8080`）。它的設定必須允許 JSON 結果。它一律最後才嘗試。 |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | 伺服器為沒有金鑰的工作區提供的網頁搜尋，依嘗試順序排列；某個失敗或找不到結果時，由下一個回答。名稱：`parallel`、`serper`、`deepseek`、`searxng`。沒有金鑰的供應商會被略過。答案會依工作區保留 6 小時。 |
| `PARALLEL_API_KEY`            | （空白）   | 伺服器的 [Parallel](https://parallel.ai) Search 金鑰（每 1,000 次搜尋 $1）。費用由伺服器支付；用量會顯示每次搜尋的費用。 |
| `SERPER_API_KEY`              | （空白）   | 伺服器的 [Serper](https://serper.dev) 金鑰，提供 Google 搜尋結果（每 1,000 次搜尋 $1）。 |
| `DEEPSEEK_SEARCH_API_KEY`     | （空白）   | 用於 DeepSeek Search API 的 DeepSeek API 金鑰（每 1,000 次 $0.75）。只有在 `SEARCH_PROVIDER_ORDER` 中有 `deepseek` 時才會使用：搜尋會送到 DeepSeek 位於中國的伺服器。 |
| `UNSPLASH_ACCESS_KEY`         | （空白）   | 「外觀」中的桌布相片搜尋。沒有它時，App 會提供自己的圖樣和相片。                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | 開放的精選庫，包含主題、配色、桌布、技能、App、初始機器人、例行任務點子和經過審核的外掛程式。設為 `off` 即可關閉；分支版本可以改指向這裡。無法連線時，內建的外觀、技能、App 和機器人仍會保留。 |
| `GITHUB_API_TOKEN`            | （空白）                     | 用於從 GitHub 取得外掛程式、組合包和技能的 GitHub Token。沒有它時，GitHub 每小時只允許伺服器呼叫 60 次 API（Casama 從 raw.githubusercontent.com 讀取公開檔案，所以一次取得只需幾次呼叫）；有它時則為 5,000 次。具有公開儲存庫唯讀權限的細部權限 Token 就足夠了。工作區自己的 `GITHUB_TOKEN` 機密仍可開啟它的私有儲存庫。 |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | （空白）                     | 來自 @BotFather 的 Bot Token，用於全伺服器共用的 Telegram 機器人（在 Telegram 中一鍵連線和註冊）。請參閱 [聊天應用程式](/guide/chat-apps#casama-s-telegram-bot)。 |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | （空白）                  | 隨機機密值（16 個字元以上），用於驗證代管機器人收到的 Telegram Webhook 呼叫。 |
| `DISCORD_CLIENT_ID`、`DISCORD_CLIENT_SECRET`、`DISCORD_PUBLIC_KEY`、`DISCORD_BOT_TOKEN` | （空白） | 全伺服器共用的 Discord App：大家用 Discord 登入一次後，就能私訊機器人或使用 `/ask`。請在 API 和 worker 上設定；worker 會維持一條 Gateway 連線。請參閱 [聊天應用程式](/guide/chat-apps#casama-s-discord-bot) 和 `infra/discord/`。 |
| `DISCORD_SERVER_INVITE_URL` | （空白）                  | 你的 Discord 伺服器邀請連結，當機器人無法與沒有共同伺服器的人開啟私訊時提供。 |
| `EMAIL_SIGNUP_NAME`           | （空白）                     | 你代管的郵件網域上的本機部分（例如 `get`），用於透過電子郵件開始使用和聊天。請參閱 [寄信給 Casama](/guide/chat-apps#email-casama-get-casama-app)。 |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | 從 `EMAIL_SIGNUP_NAME` 地址每天寄出的設定／連線郵件上限。 |
| `MESSENGER_HOSTED_PAGE_TOKEN` | （空白）                     | Facebook 粉絲專頁存取權杖，用於位於 `/hooks/messenger/hosted` 的全伺服器 Messenger 機器人。請參閱 [在 Messenger 中使用 Casama](/guide/chat-apps#casama-in-messenger)。 |
| `MESSENGER_HOSTED_APP_SECRET` | （空白）                     | Meta App 密碼，用於驗證代管 Messenger Webhook 上的 `X-Hub-Signature-256`。 |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | （空白）                   | 隨機驗證 Token（16 個字元以上），用於 Meta 在 `/hooks/messenger/hosted` 上的 Webhook 交握。 |

聊天中的地圖卡片使用 App 建置時的金鑰，而不是伺服器設定；請參閱 [地圖卡片](/develop/contributing#map-cards)。

在每個 OAuth App 中，將 `https://casama.example.com/oauth/callback` 註冊為重新導向 URI。請參閱 [外部連線](/guide/connections)。

### 精選庫

`GALLERY_URL` 以外的精選庫設定。預設值適合幾乎所有伺服器。

| 名稱                   | 預設值                                    | 作用 |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | 精選庫是否必須經過簽署。`required`：伺服器只信任 `manifest.sig` 與公開金鑰驗證相符的目錄，否則會將精選庫顯示為無法使用。`optional`：目錄有簽章時就檢查（簽章驗證不符時，仍會被視為無法使用）。`off`：一律不檢查。沒有公開金鑰時為關閉。 |
| `GALLERY_PUBLIC_KEY`   | （空白）                                    | 目錄的 Ed25519 公開金鑰，為原始 32 位元組的 base64。留空：預設 `GALLERY_URL` 使用 Casama 自己的金鑰，其他網址則不使用。當你簽署自己的目錄時（在其 CI 中使用 `GALLERY_SIGNING_KEY`），請設定此項。 |
| `GALLERY_SOURCES`      | （空白）                                    | 主目錄之外的其他目錄，以逗號分隔：`url`、`name=url` 或 `name=url#<base64 public key>`。其中的項目會以類似 `team:weekly-review` 的 ID 顯示。每個資料夾的結構都和精選庫相同，並以同一個 `node gallery/check.mjs` 檢查。如果其中一個無法連線，只會缺少它的項目。 |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | 精選庫項目上「120 人使用中」這類數字的來源。這些是 Casama 公開的彙總統計（不到 10 人時不會顯示）。`off` 會隱藏它們。你伺服器自己的安裝數不會傳送到任何地方。 |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | **提交至精選庫** 開啟 Pull Request 的位置（`owner/repo`）。 |
| `GALLERY_SUBMIT_TOKEN` | （空白）                                    | 能在該儲存庫推送分支並開啟 Pull Request 的 GitHub Token。留空：這台伺服器會關閉 **提交至精選庫**。 |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | 僅限 Casama Cloud（啟用計費）：當使用者提交的項目達到指定的活躍使用者人數時給予額度，格式為 JSON（活躍使用者 → 額度）。每個項目的每個門檻只會獎勵一次。`off` 會關閉獎勵。只計算已確認電子郵件、帳號已滿 7 天，且曾成功執行該項目的人（項目作者本人一律不計），每位貢獻者每個曆月（UTC）最多支付 $110；其餘部分會記錄下來，於下個月支付。 |

離線伺服器可以讀取本機副本：將 `GALLERY_URL` 指向你提供的資料夾，該資料夾以 `casama gallery mirror <dir>` 建立，下載時會檢查簽章。

## 計費

計費功能是為 Casama Cloud 設計的。內建的 compose 檔會為 API 和 worker 設定 `BILLING_ENABLED=false`，因此沒有 Cloud 方案、付費牆或額度上限，所有付款設定也都不適用。你的伺服器允許什麼，取決於它的 [授權](/self-hosting/licenses)。`auto` 跟隨計費狀態的設定會維持自架時的行為：`ABUSE_CONTROLS`、`HEALTH_REQUIRES_ENCRYPTION` 和 `REFERRALS` 保持關閉，`CHATGPT_SIGN_IN` 保持開啟。

免費方案和禮物碼（`scripts/comps.sh`、`/v1/admin/comps` 路由）也屬於計費功能：在執行個體擁有者開啟之前都是關閉的，而沒有計費的伺服器也沒有東西可以贈送。`COMP_LINK_BASE`（預設為 `https://casama.ai/g`）是新禮物碼連結指向的位置。

電腦時間會依執行者的實際成本記錄：E2B 和 Daytona 依其公開價格，Docker 依伺服器成本的分攤。可以用 `COMPUTER_RATES` 變更價格，格式為以供應商（`docker`、`e2b`、`daytona`、`local`、`casama-cloud`）為鍵的 JSON，單位為每 vCPU 小時和每 GB 小時的美元：`{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`。在管理主控台成本表中儲存的費率會優先於 `COMPUTER_RATES`（見下方）。

### 管理主控台中的模型、價格與清單

執行個體擁有者可以在管理主控台中變更這些項目，不需要發布新版本或重新啟動（D-373、D-374）。每一項都會以 JSON 開啟，旁邊附有內建值可供複製；儲存時會檢查每一列，若有錯誤就拒絕整個值並列出問題，而每個程序會在一分鐘內套用已儲存的值。空白值表示使用內建值。較新或較舊的伺服器無法讀取的列會被略過，改用內建值。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| 位置 | 內容 | 優先於 |
| --- | --- | --- |
| 服務 > 模型目錄 | 每個供應商的預設、小型、測試和精選模型；價格與能力列（確切的 ID，或 `pattern` 正規表示式）；OpenRouter 模型的圖片價格。價格單位為每百萬 Token 的美元（圖片價格則為每張圖片），超過 $1,000（圖片為每張 $5）的值會被拒絕。 | 程式碼中的列。供應商即時價目表回報的價格仍優先於列；`DEFAULT_MODEL_OPENROUTER` 和 `DEFAULT_MODEL_OPENAI` 仍優先於目錄的預設值。 |
| 定價 > 成本表 | 語音（語音轉文字每分鐘、Gemini 語音每千字元、Gemini Live 每分鐘）、Gemini Live Token 價格、各供應商的電腦費率、媒體（每張圖片、影片每秒）；以及開放購買的網域結尾和購買上限（工作區第一個月 3 個，之後每月 10 個）。 | 程式碼中的值；電腦使用 `COMPUTER_RATES`，網域結尾使用 `CASAMA_DOMAINS_TLDS`（兩者都在沒有儲存任何值時使用）。儲存 `"domain_tlds": null` 即可改回使用它們。 |
| 服務 > 瀏覽器防護網站 | 加入防護中預設關閉類別的主機：`banking`、`health`、`passwords`、`government`。 | 無：它們只會新增。程式碼中的清單一律會檢查，而大家仍可以把某個類別切換回開啟。Chrome 擴充功能每小時會從 `GET /v1/browser-guard` 讀取一次。 |
| 服務 > 通話限制 | 即時通話和機器人來電（D-426）：`silence_seconds`（60；20–900）為安靜的通話掛斷前的秒數，`heartbeat_seconds`（15；5–60），`abandoned_seconds`（60；60–900）為 App 停止傳送心跳訊號後伺服器結束通話前的秒數，`max_call_minutes`（60；5–240），`warning_seconds`（60；15–300）為達到上限前機器人提醒對方的秒數，`ring_daily_cap`（3；0–20，0 表示機器人永遠不會撥打）為一個人每天會接到的來電次數，`ring_cooldown_minutes`（30；0–1440）為機器人再次撥給同一個人前的分鐘數。也可以用 `GET`／`PUT /v1/admin/call-limits` 搭配 `{"limits": {...}}`。 | 程式碼中的預設值。超出範圍的值在儲存時會被拒絕；心跳間隔最多為 `abandoned_seconds` 的三分之一，提醒時間最多為最長通話時間的一半。App 會在下一通開始的通話中套用安靜上限和心跳間隔。 |

變更價格會改變從那時起的用量費用，而不是已經計費的部分。模型金鑰畫面上的供應商（哪些提供給聊天使用、哪些作為其他金鑰、順序和提示文字）來自伺服器 `/v1/config` 中的 `key_providers`；較舊的 App 會使用自己的清單。

主動訊息和設定提示詞不在管理主控台中：它們屬於精選庫內容，透過經審核的 Pull Request 變更，並以內建文字作為備援。請參閱 [精選庫目錄格式](/develop/gallery-format#prompts)。

### 只有 Casama Cloud 使用的設定

伺服器會讀取這些設定，compose 檔也會傳入大部分，但它們只有在 `BILLING_ENABLED=true` 時才有作用。在你自己的伺服器上請保留空白。

| 名稱 | 用途 |
| --- | --- |
| `DODO_*`、`REVENUECAT_*` | 網頁、App Store 和 Google Play 上的付款 |
| `REFERRALS`、`REFERRAL_REWARD_USD`、`REFERRAL_WELCOME_USD`、`REFERRAL_REWARD_CAP`、`REFERRAL_REDEEM_DAYS`、`REFERRAL_LINK_BASE` | 邀請好友獎勵額度 |
| `PARTNERS`、`PARTNER_RATE`、`PARTNER_HOLD_DAYS`、`PARTNER_CLAIM_DAYS`、`PARTNER_WINDOW_MONTHS`、`PARTNER_LINK_BASE`、`TOLT_API_KEY`、`TOLT_PROGRAM_ID`、`TOLT_API_URL` | Casama Partners：創作者代碼和佣金（隨計費開啟；以 Tolt 處理撥款） |
| `SIGNUP_PROOFS`、`SIGNUP_POW_DIFFICULTY`、`APP_CHECK_PROJECT_NUMBER` | 註冊濫用防護 |
| `CASAMA_LINK_CLOUD` | 為其他伺服器提供 Casama Link（啟用計費時預設開啟） |
| `CLOUD_MODEL_UPSTREAM_URL`、`CLOUD_MODEL_UPSTREAM_KEY`、`CLOUD_MODEL_MARKUP`、`CLOUD_COMPUTER_USD_PER_HOUR` | 已連結伺服器的模型呼叫和電腦要送往哪裡、費用多少 |
| `CLOUD_MODEL_PROVIDER_SORT`、`CLOUD_MODEL_PROVIDERS` | 哪些 OpenRouter 供應商處理 `CLOUD_MODEL_UPSTREAM_KEY` 上的呼叫。同一個模型由許多供應商販售，價格可能相差好幾倍，而且各自保有自己的提示快取。`price`（預設）會先嘗試最便宜的，`throughput` 和 `latency` 依速度排序，`off` 則交由 OpenRouter 自行分配到各供應商。`CLOUD_MODEL_PROVIDERS` 是以逗號分隔的供應商標籤清單，會依序優先嘗試（例如 `wafer,deepinfra/fp8`）。工作區自己的 OpenRouter 金鑰不受影響 |
| `CLOUD_MODEL_CHAT_SORT` | 用於使用者正在等候的聊天模型步驟的另一種排序（`price`、`throughput` 或 `latency`）。在我們的測試中，`throughput` 的回答速度約快 2.4 倍，價格約為 3 倍。例行任務、主動訊息和背景工作仍使用 `CLOUD_MODEL_PROVIDER_SORT`。預設未設定：聊天也使用該排序 |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | OpenRouter 可以用哪些精度處理這些聊天步驟。未設定時會排除 4 位元和 6 位元的主機（int4、fp4、mxfp4、nvfp4、fp6），因為我們尚未測試它們的工具呼叫，並保留未標明精度的主機。以逗號分隔的清單（例如 `fp8,bf16`）會取代此預設；`off` 允許任何精度。例行任務和背景工作不受影響 |
| `CLOUD_MODEL_SMART` | 當執行卡住時（同一步驟連續失敗兩次，或連續兩個步驟都必須交給使用者處理），用於單次模型呼叫的較強模型。之後執行會回到它自己的模型。只有使用伺服器共用 OpenRouter 金鑰和預設模型的執行才會用到它，絕不會用於工作區自己的金鑰或所選模型。該模型必須在那把 OpenRouter 金鑰上獲得允許（有模型允許清單的金鑰會拒絕它，呼叫則會退回執行自己的模型）。預設未設定：關閉 |
| `CASAMA_LINK_ZONE`、`CASAMA_LINK_CF_ACCOUNT_ID`、`CASAMA_LINK_CF_ZONE_ID`、`CASAMA_LINK_CF_API_TOKEN` | 存放已連結伺服器網址和通道的區域及 Cloudflare 帳號 |
| `CASAMA_LINK_SIGN_IN_URL` | 工作區管理員核准連結代碼的位置（預設為 `<PUBLIC_APP_URL>/link`） |
| `CASAMA_LINK_PARKING`、`CASAMA_LINK_PARK_AFTER_DAYS` | 移除已停止回報狀態的伺服器的通道（`off`、`dry-run` 或 `on`；14 天後） |
| `CASAMA_LINK_TUNNEL_ALERT`、`CASAMA_LINK_RECORD_LIMIT` | 何時就通道和 DNS 紀錄數量警告執行個體擁有者（700 個通道、200 筆紀錄） |
| `CASAMA_LINK_TURN_KEY_ID`、`CASAMA_LINK_TURN_API_TOKEN` | 不在電腦旁時即時畫面所用的中繼（Cloudflare 的 TURN 服務） |
| `TREG_API_KEY`、`TREG_RESALE` | 透過 Treg 轉售付費資料 |
| `SUPPORT_INBOX`、`SUPPORT_ASSISTANT`、`SUPPORT_MODEL`、`SUPPORT_DAILY_USD`、`SUPPORT_MESSAGES_PER_DAY`、`DOCS_URL` | 說明與支援：App 中的訊息要送往哪裡（預設為 support@casama.ai，以你的電子郵件設定寄出），以及免費的支援助理，它使用 `CLOUD_MODEL_UPSTREAM_KEY` 執行（模型、每日花費上限 $10、每人每天 60 則訊息、用來更新的文件來源） |
| `SUPPORT_WEB`、`SUPPORT_WEB_UPSTREAM_KEY`、`SUPPORT_WEB_MODEL`、`SUPPORT_WEB_DAILY_USD`、`SUPPORT_WEB_MESSAGES_PER_DAY`、`SUPPORT_WEB_ORIGINS`、`TURNSTILE_SITE_KEY`、`TURNSTILE_SECRET_KEY` | 公開網頁上的 Casama 支援，提供給未登入的訪客：根據文件回答，看不到任何帳號。在正式環境中，它只有在設定 Cloudflare Turnstile 金鑰時才會執行，所以除非你設定，否則它是關閉的。包括它自己的模型金鑰（否則使用 `CLOUD_MODEL_UPSTREAM_KEY`）、模型、每日花費上限（$5）、每個訪客位址每天可傳送的訊息數（20），以及允許呼叫它的頁面 |
| `ABUSE_INBOX` | App 內檢舉以電子郵件寄送的位置（預設為 abuse@casama.ai）；它們也會顯示在「管理主控台 > 檢舉」中 |
| `WEB_RISK_API_KEY` | 已開啟 Web Risk API 的 Google Cloud API 金鑰。設定後，公開頁面和網站在新建立或變更時，以及每週一次，也會依 Google 的惡意軟體和網路釣魚清單進行檢查；被列入清單的頁面會被暫停（「此頁面正在審核中」），直到你在「管理主控台 > 檢舉」中核准或將它下架。每月前 100,000 次查詢免費（之後每 1,000 次 $0.50）；worker 會在每月 95,000 次時停止。未設定：只執行內建的網路釣魚模式檢查（建立未滿 7 天的頁面上有密碼或信用卡欄位，或頁面標題中有大品牌名稱加上登入相關字詞） |
| `ACCOUNT_EMAILS`、`EMAIL_POSTAL_ADDRESS` | 關於方案和購買的電子郵件（試用即將結束、付款失敗、方案已結束、額度不足），以及簡短的歡迎系列郵件。歡迎和秘訣郵件只有在設定 `EMAIL_POSTAL_ADDRESS` 時才會寄出，而且每封都有一鍵取消訂閱 |

## Casama Link

Casama Link 會將你的伺服器連結到 Casama Cloud 工作區。請參閱 [Casama Link 總覽](/guide/casama-link)。

| 名稱                | 預設值   | 作用                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | （空白）   | Casama Cloud 的網址：`https://api.casama.ai`。                             |
| `CASAMA_CLOUD_KEY`  | （空白）   | 伺服器的 Casama Link 金鑰（`kcc_...`）。留空：Casama Link 關閉。伺服器會將它存入 Vault 一次，之後從那裡讀取。 |

Casama Cloud 模型不需要這兩項。**設定 → 模型 → Casama Cloud**（或 `casama selfhost cloud-models on`）會自行把金鑰存入 Vault，而且絕不會重新啟動伺服器。沒有 `CASAMA_CLOUD_URL` 時，伺服器會使用 `CASAMA_LICENSE_SERVER`（預設為 `https://api.casama.ai`）作為 Casama Cloud 的網址。

兩者都設定時：

- 當金鑰可以傳送通知，且 `FCM_SERVICE_ACCOUNT` 為空白時，通知會經由 Casama Cloud 傳送；
- 如果金鑰具有 `computers` 範圍，就能使用 `casama-cloud` 電腦供應商；
- 如果金鑰具有 `models` 範圍，工作區可以新增一把 OpenRouter 模型金鑰，其基礎網址為 `<cloud>/link/v1/models`，金鑰則是 Casama Link 金鑰。

請參閱 [雲端電腦與額度](/self-hosting/casama-link-cloud)。

**遠端存取**。`casama selfhost remote on`（或桌面 App 中的 **在手機上使用**）會寫入下列設定以及上面兩項，並變更網址和註冊設定。請勿手動設定這些項目；請參閱 [會設定哪些項目](/self-hosting/remote-access#what-gets-set)。

| 名稱                     | 預設值   | 作用                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`：伺服器透過 Casama Link 保有一個公開網址，`connector` 容器會執行（Compose 設定檔 `link`），而 `turn` 容器會轉送到 Casama Cloud 的中繼。 |
| `CASAMA_INSTANCE_ID`     | （空白）   | 這台伺服器在 Casama Cloud 的 ID。相同的 ID 會取得相同的網址。    |
| `CASAMA_LOCAL_URL`       | （空白）   | 伺服器本機上的網址，本機的 App 會繼續使用它。 |
| `SIGNUP_INVITED_ONLY`    | （空白）   | `true`：只有收到待處理工作區邀請的電子郵件地址才能建立帳號。需要註冊 hook。 |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | 不在電腦旁使用即時畫面時，`turn` 容器將機器人電腦轉送到的位置。它必須與 Casama Cloud 的中繼一致。 |

Compose 也會為 API 設定 `CASAMA_LINK_TOKEN_FILE`（`/link/token`，API 在 `link` 磁碟區上存放 connector 機密的位置）和 `CONNECTOR_URL`（`http://connector:2000`，connector 的就緒檢查）。

## 網站與網域

網站是放在網路上、擁有自己網址的頁面（請參閱 [網站與網域](/guide/sites-and-domains)）。網站由 Pages 連接埠（`PAGES_PORT`，Compose 中為 8790）提供，也就是提供 `PAGES_URL` 的同一個程序，依請求的主機名稱選擇。

在你設定網站網域之前，網站網址都是關閉的：

1. 選一個只用於網站的網域，絕不要用你 App 或 API 的網域：放在那裡的網站可能會讀取 App 的 Cookie。例如 `sites.example.com`，或一個專屬網域。
2. 將萬用字元紀錄指向 Pages 連接埠：`*.sites.example.com` 和 `sites.example.com` 指向伺服器（或指向會把它們轉送到連接埠 8790 的通道或代理），並使用萬用字元憑證。若位於 Cloudflare Tunnel 之後，一條指向 `http://api:8790` 的全域 ingress 規則就能涵蓋所有網址。
3. 設定 `CASAMA_SITES_ZONE=sites.example.com`，然後重新啟動 API。

| 名稱                | 預設值            | 作用                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | （空白：網站關閉） | 網站網域。每個網站會取得 `https://<name>.<zone>`。            |
| `CASAMA_SITES_SERVER_IPV4` | （空白）     | 大家連結自己的網域時，將裸網域（`example.com`）指向的位址。 |
| `CASAMA_SITES_SERVER_IPV6` | （空白）     | 同上，用於 IPv6。                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`：裸網域的紀錄指向伺服器，並將該網域轉址到 `www`。`aname`：對方的 DNS 代管服務會在裸網域上攤平 CNAME（ALIAS／ANAME），裸網域會直接提供內容。 |
| `CASAMA_SITES_DOH_URLS` | Cloudflare 和 Google | 用來檢查已連結網域紀錄的 DNS-over-HTTPS 解析器，以逗號分隔。 |

`www`、`mail`、`api` 和其他保留給伺服器的名稱，網站都無法使用；以 `d-` 開頭後接 16 個字元的名稱也不行，它們保留給已連結的網域。

### 已連結的網域

只要你的伺服器能為任何主機名稱製作憑證，大家就能把網站放在自己的網域上。請擇一：

- **你自己的邊緣**（`CASAMA_SITES_OWN_EDGE=true`）：服務堆疊中的 Caddy 會在某個名稱第一次被開啟時製作憑證，製作前會先詢問 API（`http://api:8787/internal/tls-ask`），API 只會對有效的網站網址或有證明的網域主機回答同意。同一個開關也會開啟 Caddy 的全域網站（`sites-edge-true.caddy`），因此也會提供你網站網域下的網址。連接埠 80 和 443 必須直接連到 Caddy，不能經過通道。大家要新增一筆指向 `CASAMA_SITES_SERVER_IPV4`／`IPV6` 的 `A`／`AAAA` 紀錄（或指向你 Pages 主機的 CNAME），以及一筆證明網域屬於自己的 `TXT` 紀錄。
- **Cloudflare for SaaS**（三個 `CASAMA_SITES_CF_*` 設定）：由 Cloudflare 為你網站網域區域上的自訂主機名稱製作憑證，你可以繼續使用通道。

| 名稱                      | 預設值   | 作用                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`：由你自己的 Caddy 製作憑證（隨選 TLS）。        |
| `CASAMA_SITES_CF_ZONE_ID` | （空白）   | 網站網域的 Cloudflare 區域，需開啟 Cloudflare for SaaS。      |
| `CASAMA_SITES_CF_API_TOKEN` | （空白） | 僅在該區域具有「SSL and Certificates: Edit」權限的 Token。            |
| `CASAMA_SITES_CF_API_URL` | Cloudflare 的 API | 僅供測試使用。                                                 |

兩者都沒有時，不會提供 **使用你自己的網域**。透過 Casama 購買網域僅限 Casama Cloud，在自架伺服器上會保持關閉，除非你設定註冊商帳號（請參閱儲存庫中的 `docs/DOMAINS-RUNBOOK.md`）。

## 遙測與可觀測性

| 名稱                           | 預設值                                   | 作用                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` 會每週傳送一次匿名計數（見下方）。                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | 遙測資料傳送的位置。                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto`（設定了 `SENTRY_DSN` 時使用 Sentry，否則設定了 `POSTHOG_API_KEY` 時使用 PostHog，再不然就不使用）、`sentry`、`posthog` 或 `none`。 |
| `SENTRY_DSN`                   | （空白）                                   | Sentry 協定的 DSN：sentry.io、自架的 Sentry 或 GlitchTip。                                                   |
| `POSTHOG_API_KEY`              | （空白）                                   | 用於錯誤報告的 PostHog 專案金鑰（`PRODUCT_ANALYTICS=on` 時也用於產品分析）。                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` 會將產品事件和每日摘要傳送到你的分析服務：PostHog、Google Analytics 4，或兩者（Casama Cloud 會開啟它）。至少需要其中一個的金鑰。已選擇退出的使用者和工作區會被略過。 |
| `ANALYTICS_PROVIDERS`          | （所有已設定金鑰的供應商）                | 哪些供應商會收到產品事件：`posthog`、`ga4`、`posthog,ga4` 或 `none`。留空則使用每個已設定金鑰的供應商。 |
| `GA4_MEASUREMENT_ID`           | （空白）                                   | Google Analytics 4（免費）：用於伺服器事件的網站資料串流評估 ID（`G-…`）。                       |
| `GA4_API_SECRET`               | （空白）                                   | 該串流的 Measurement Protocol API 密碼（管理 → 資料串流 → 該串流 → Measurement Protocol API 密碼）。 |
| `GA4_PROPERTY_ID`              | （空白）                                   | 選用。數字格式的 GA4 資源 ID：搭配下一項設定，清除的帳號也會從 GA4 刪除。            |
| `GA4_SERVICE_ACCOUNT_JSON`     | （空白）                                   | 對該資源具有編輯者權限的 Google 服務帳戶 JSON 金鑰，用於上述刪除作業。                              |
| `ANALYTICS_ENVIRONMENT`        | （`NODE_ENV`）                              | 分析和錯誤事件上的 `environment` 標籤：`production`、`staging` 或 `development`。                       |
| `INTERNAL_EMAILS`              | （空白）                                   | 你自己的帳號和測試帳號的電子郵件地址，以逗號分隔。它們的事件會被標示為內部（PostHog 中為 `is_internal`，Google Analytics 中為 `traffic_type=internal`），讓你可以將它們篩選掉。這些地址絕不會傳送給任何一個服務。 |
| `INTERNAL_EMAIL_DOMAINS`       | （空白）                                   | 同上，但適用於整個網域（`example.com`）。比對時不區分大小寫。                                           |
| `POSTHOG_PERSONAL_API_KEY`     | （空白）                                   | 選用。具有 person 寫入範圍的 PostHog 個人 API 金鑰：清除帳號時，它在 PostHog 中的 person 和事件也會一併刪除。 |
| `POSTHOG_PROJECT_ID`           | （空白）                                   | 上述金鑰所屬的 PostHog 專案。                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | 用於刪除 person 的 PostHog App 網址（你的區域或自架網址）。                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | PostHog 的資料接收網址，用於其他區域或自架的 PostHog。                                               |
| `LOG_LEVEL`                    | `info`                                    | API 和 worker 的紀錄詳細程度：`debug`、`info`、`warn` 或 `error`。                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | （空白）                                   | 將追蹤資料傳送到 OpenTelemetry 收集器。                                                                           |
| `LANGFUSE_BASE_URL`            | （空白）                                   | Langfuse 網址。三個 Langfuse 設定都設好時，執行會傳送 LLM 追蹤資料（工作區可以選擇退出）。                   |
| `LANGFUSE_PUBLIC_KEY`          | （空白）                                   | Langfuse 公開金鑰。                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | （空白）                                   | Langfuse 私密金鑰。                                                                                                 |
| `METRICS_TOKEN`                | 自動產生                                 | 位於 `/metrics` 的 Prometheus 指標所用的 Bearer Token。沒有它時，正式環境中的 `/metrics` 會關閉。                     |

**遙測**預設為關閉，除非你開啟它。設定 `TELEMETRY=on` 後，worker 每週會傳送一次隨機的執行個體 ID、Casama 版本和兩個數字：過去 7 天內活躍的機器人數和使用者數。除此之外什麼都沒有：沒有名稱、電子郵件、內容、金鑰或網址。

**產品分析**只會傳送到你指定的地方。每個供應商在設定金鑰後就會啟用；`ANALYTICS_PROVIDERS` 可以用一行設定從中挑選（例如 `ga4` 只使用 Google Analytics，或 `none` 在保留金鑰的同時全部停用）。GA4 只會收到與個人相關的事件：工作區層級的事件和每日摘要只會留在 PostHog。你自行建置的 App 只有在 `client/config/telemetry.json` 指定了供應商時才會傳送分析資料（請參閱用戶端的 README）。

**錯誤報告**在送出前會先清理：請求本文、標頭、Cookie 和使用者資訊都會被移除，看起來像機密的值和電子郵件也會被遮蔽。你自行建置的 App 也可以在 `client/config/telemetry.json` 中設定 `CRASHLYTICS_ENABLED=true`，向你自己的 Firebase Crashlytics 回報（iOS、Android 和 macOS）；它會遵循 App 的「分享用量資料」開關。

### 使用哪一個當機回報工具

App 一次只會執行一個當機回報工具（D-417）：Sentry、Firebase Crashlytics 或 PostHog 錯誤追蹤，或都不用。同時執行兩個會爭奪原生當機訊號，並把同一次當機分散到兩個儀表板上。你的 App 建置決定它們能執行哪些：Sentry 需要 `SENTRY_DSN`，PostHog 需要 `POSTHOG_API_KEY`，Crashlytics 需要 `CRASHLYTICS_ENABLED=true` 和 Firebase 專案，而且只能在 iOS、Android 和 macOS 上執行，`ERROR_REPORTING=none` 則會排除所有工具。

你不需要重新建置，就能從「管理 → App 設定」中的遠端 App 設定切換要執行哪一個（[遠端 App 設定](/self-hosting/operations#remote-app-settings)）：

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

鍵為 `default` 以及平台 `ios`、`android`、`macos`、`windows`、`linux` 和 `web`；值為 `sentry`、`crashlytics`、`posthog` 或 `none`。每次啟動時，在任何回報工具啟動之前，App 會依下列順序選擇：

1. 從上次檢查時儲存的設定中，取這個平台的值，否則取 `default`；
2. 如果沒有設定，或建置無法在此平台上執行它，就使用建置本身的 `ERROR_REPORTING`（`auto` 表示有 DSN 時使用 Sentry，否則有金鑰時使用 PostHog）；
3. 如果建置也無法執行那一個，就都不用。

`none` 一律會關閉當機報告。變更會在半小時內送達 App，並在下次啟動時生效；不認得此設定的 App 會忽略它。「分享用量資料」開關仍可關閉所選的回報工具。PostHog 的產品分析不受此設定影響。官方建置會將當機符號上傳到所有已設定的回報工具（scripts/upload-symbols.sh），所以切換後當機紀錄也一定能閱讀。支援詳細資料（設定 → 說明與支援）會顯示使用中的回報工具。

## 備份與警示

這些設定由選用的 `backup` 和 `monitoring` 設定檔讀取，而不是伺服器。相關說明請見「維運」。

| 名稱 | 作用 |
| --- | --- |
| `CASAMA_BACKUPS` | 以 `--backups` 安裝後為 `on`，讓重新執行安裝程式時保留 `backup` 設定檔。 |
| `BACKUP_*` | `backup` 容器上傳的位置和時間。請參閱 [異地備份](/self-hosting/operations#off-site-backups)。 |
| `ALERT_EMAIL` | Alertmanager 透過上述 SMTP 設定寄送警示郵件的地址。請參閱 [警示](/self-hosting/operations#alerts)。 |
| `CASAMA_BACKUP_RECIPIENTS` | 由 `casama selfhost backup` 從你的 Shell 讀取，而不是從 `.env`：`--encrypt` 使用的 age 收件者。 |

## 機密儲存

機器人的具名機密預設存放在你資料庫中的 Supabase Vault。工作區管理員可以在工作區設定 → **機密資料儲存位置** 中，使用機器身分的用戶端 ID 和密碼，改為存放在 Infisical。這沒有對應的伺服器設定。無論如何，Casama 的其他憑證（模型金鑰、連線 Token）都會留在 Vault 中。

## 加密金鑰

靜態加密會封存 Postgres 中的訊息內容、執行事件、記憶、摘要、工單文字、頁面和知識庫。它預設為關閉，在伺服器有金鑰後，由各工作區的擁有者個別開啟。

| 名稱                               | 預設值         | 作用                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | （自動產生）     | 包裝工作區金鑰的伺服器金鑰：32 位元組，base64。除非設定了 KMS，否則 `install.sh` 會產生一把；請備份它。 |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | （空白）         | 輪替期間的舊金鑰，以逗號分隔。                                                                  |
| `CONTENT_KMS_KEY_ID`               | （空白）         | 改用 AWS KMS：金鑰的 ID 或 ARN。                                                                       |
| `CONTENT_KMS_REGION`               | （空白）         | KMS 金鑰的區域。                                                                                           |
| `AWS_ACCESS_KEY_ID`                | （空白）         | 用於 KMS 的 AWS 憑證。                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | （空白）         | 用於 KMS 的 AWS 憑證。                                                                                        |
| `AWS_SESSION_TOKEN`                | （空白）         | 選用：臨時憑證的工作階段 Token。                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto`（關閉）    | `on` 只會為開啟靜態加密的工作區儲存健康資料。                                         |

::: danger 備份金鑰
沒有金鑰，就無法讀取已加密的內容。請在伺服器以外的地方保留一份副本。
:::

**輪替伺服器金鑰**：

1. 用 `openssl rand -base64 32` 產生新的金鑰。
2. 將目前的值移到 `CONTENT_ENCRYPTION_KEY_PREVIOUS`，並把新金鑰放入 `CONTENT_ENCRYPTION_KEY`。
3. 執行 `casama selfhost up`。
4. 等待至少一小時。worker 每小時的維護作業會重新包裝所有仍使用舊伺服器金鑰的工作區金鑰。擁有者也可以在工作區設定中立即輪替自己的工作區。
5. 移除 `CONTENT_ENCRYPTION_KEY_PREVIOUS`，然後再次執行 `casama selfhost up`。

輪替會重新包裝工作區金鑰和每個人的「關於你」金鑰，但不會改寫資料列。搜尋無法查看封存的文字：記憶和知識庫搜尋只使用嵌入向量，而嵌入向量不會加密。

**如果資料庫外洩**：只輪替伺服器金鑰還不夠，因為資料庫副本加上舊的伺服器金鑰，仍然能開啟舊的資料金鑰。請同時更換資料金鑰：

1. 依上述方式輪替伺服器金鑰。
2. 以執行個體擁有者身分呼叫 `POST /v1/admin/encryption/replace-keys`。它會更換每個工作區的資料金鑰和每個人的「關於你」金鑰。工作區擁有者也可以用 `POST /v1/orgs/{id}/encryption/replace-key` 對單一工作區執行相同操作。
3. worker 會在背景將每一列重新加密到新金鑰上，每個欄位每分鐘 500 列。資料列是在伺服器中解密再重新加密，絕不會在 Postgres 中進行，而且整個過程中都能正常讀取。工作區的加密狀態會顯示 `rekeying: true`，直到完成為止。
4. 舊金鑰會在最後一列搬移完成 15 分鐘後刪除，前提是資料庫中已沒有任何地方仍保存以它加密的值。

外洩副本中的內容，持有者仍然能讀取；更換金鑰會保護從那時起的所有內容。

## 稽核轉送與企業功能

SAML 單一登入、稽核紀錄匯出和稽核紀錄轉送，需要包含這些功能的企業授權（年度授權會加入單一登入和稽核轉送）。金鑰可放在 `CASAMA_LICENSE_KEY` 中，或在 App 中輸入；請參閱 [授權](/self-hosting/licenses)。另請參閱 [稽核紀錄轉送](/self-hosting/operations#audit-log-forwarding)。

## 隱私與保留

| 名稱                           | 預設值   | 作用                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | 從要求刪除帳號到清除之間的天數（0 到 30）。                                            |

已刪除的帳號會連同它單獨擁有的工作區及其電腦快照一起清除。執行事件會依各工作區的保留設定保存（預設為 180 天）。請參閱 [隱私](/guide/privacy)。

## 進階設定

伺服器和 supervisor 會讀取這些設定，但內建的 compose 檔不會傳入。請將它們加入安裝資料夾中 compose 檔裡該服務的 `environment:`。更新會取代該檔案，所以請記下你的變更。API 和 worker 共用最上方的 `x-casama` 區塊：

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

接著在 `.env` 中設定值，然後執行 `casama selfhost up`。更新會取代 compose 檔，所以更新後請重新套用你的編輯。

**API 和 worker：**

| 名稱                       | 預設值             | 作用                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | 透過桌面配套程式，將大家自己的電腦當作機器人電腦使用。                         |
| `EMBEDDINGS`               | `auto`              | `auto` 會在工作區有 OpenAI 金鑰時用它嵌入記憶；`none` 只使用全文搜尋。 |
| `AI_GATEWAY_PROVIDERS`     | （全部）               | 將 AI Gateway 限制在部分供應商，以逗號分隔：`openai`、`anthropic`、`google`、`xai`、`openrouter`。 |
| `TRACE_URL_TEMPLATE`       | （空白）             | 包含 `{trace_id}` 的追蹤檢視器連結，顯示在執行時間軸上。                          |
| `TURN_TLS_PORT`            | （空白）             | 同時在此連接埠提供 `turns:` 位址。內建的中繼不提供 TLS。              |
| `CONTENT_KMS_ENDPOINT`     | （AWS 的）             | 自訂 KMS 端點，例如 VPC 端點。                                            |
| `MODEL_PRICES_URL`         | OpenRouter 的模型清單 | worker 每天讀取一次模型價格的位置，用於執行和預算上顯示的費用。`off` 只使用內建的價格表。 |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | 即時通話使用的 Gemini Live 模型（工作區有 Google AI 金鑰時使用）。   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`、`VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | 即時通話何時會被裁剪：對話超過觸發值後，會刪除最舊的對話輪次，直到剩下目標值為止。雙向對話每分鐘約 1,500 個 Token，所以預設值會在大約五分鐘的對話後開始裁剪，並保留最後兩分鐘。Gemini Live 每一輪都會依整通通話到目前為止的內容計費，所以數值越低，長通話越便宜；數值越高，機器人能記得越多通話內容。機器人的指示和工具不計入；無論如何它們都會隨每一輪傳送。兩者都必須至少為 `1000`，且目標值要低於觸發值。 |
| `PDF_CHROMIUM_PATH`        | （空白：關閉 PDF 匯出） | API 自身映像檔中的 Chromium 執行檔，在 `PDF_RENDERER_URL` 為空白時使用。Chromium 無法在一般容器中保有自己的沙箱，所以建議使用 [sidecar](#page-pdfs)。 |
| `COMPOSIO_WEBHOOK_SECRET`  | （空白）             | 訂閱 `<PUBLIC_API_URL>/hooks/composio` 的 Composio Webhook 的簽署機密。設定後，透過 Composio 連線的 App 中若有新郵件或行事曆變更，就會提早啟動機器人的主動訊息掃描；沒有設定時，掃描會依原排程進行。 |
| `SLACK_CLIENT_ID`、`SLACK_CLIENT_SECRET`、`SLACK_SIGNING_SECRET` | （空白：貼上 Bot Token） | 你自己的 Slack App，可一鍵將機器人安裝到 Slack 工作區（資訊清單位於 `infra/slack/`）。沒有它們時，大家要用 Bot Token 連結 Slack。請參閱 [聊天應用程式](/guide/chat-apps)。 |

**Supervisor：**

| 名稱                   | 預設值         | 作用                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | 每台新電腦的 CPU 數。                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | 機器有空閒 CPU 時，電腦可以使用的 CPU 數；機器忙碌時，它分到的份額仍依其規格而定。 |
| `DEFAULT_PROVIDER`     | `docker`        | 要求預設值的電腦所使用的供應商。請參閱 [電腦供應商](/self-hosting/computers)。 |
| `STREAM_IDLE_STOP_MS`  | `60000`         | 最後一位觀看者離開後，即時畫面串流程式繼續執行的時間。               |
| `OBJECT_STORE`、`S3_*` | 檔案系統      | 請參閱 [物件儲存空間](#object-storage)。                                                    |
| 供應商設定      | （無）          | 請參閱 [電腦供應商](/self-hosting/computers)。                                        |

**egress 代理：**

| 名稱                    | 預設值   | 作用                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | （空白）   | 除了內建的私有範圍之外，要為電腦額外封鎖的位址範圍。 |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | 在 `EGRESS_ABUSE=on` 時：一台電腦每分鐘可對同一主機開啟的新連線數。超過時，代理會回應 429（`X-Casama-Egress: flood`）並回報洪流；一小時內發生三次，工作區就會被停權。`0` 表示關閉。 |
| `EGRESS_UPLOAD_MBPS`    | `50`      | 在 `EGRESS_ABUSE=on` 時：每台電腦的上傳速度上限，單位為 Mbit/s，以約一分鐘的平均值計算（相當於 10 秒用量的突發流量可全速傳送）。超過時，代理會放慢從電腦讀取的速度，而不是切斷連線。下載不受限制。`0` 表示關閉。 |

**僅供測試與開發使用**。伺服器也會讀取一些讓它指向模擬服務或記錄模型呼叫的名稱。絕對不要在正式伺服器上設定它們：`APP_CHECK_JWKS_URL`、`APP_CHECK_ISSUER_BASE`、`APNS_URL`、`CASAMA_LICENSE_PUBLIC_KEY`、`CASAMA_LINK_CF_API_URL`、`CASAMA_LINK_TURN_API_URL`、`CASAMA_MAX_OUTPUT_TOKENS`、`CASAMA_MODEL_FIXTURES`、`CASAMA_MODEL_RECORD`、`CHATGPT_API_URL`、`CHATGPT_AUTH_URL`、`COMPOSIO_API_URL`、`DODO_API_URL`、`GITHUB_API_URL`、`REVENUECAT_API_URL`、`SLACK_API_BASE`、`DISCORD_API_BASE`、`DISCORD_GATEWAY_URL`、`STRIPE_API_URL`、`TREG_API_URL`、`TWILIO_API_URL` 和 `UNSPLASH_API_URL`。`FFMPEG_PATH`、`SKILLS_CATALOG_DIR` 以及 supervisor 的 `EGRESS_PROXY_PORT` 和 `NAME_PREFIX` 由映像檔內部或 Compose 設定；請不要更動。

## 相關內容

- [自架](/self-hosting/)
- [維運](/self-hosting/operations)
- [電腦供應商](/self-hosting/computers)
- [疑難排解](/self-hosting/troubleshooting)
- [隱私](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [在手機上使用你的伺服器](/self-hosting/remote-access)
