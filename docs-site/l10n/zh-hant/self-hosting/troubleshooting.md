# 疑難排解

執行自己的 Casama 伺服器時可能遇到的問題，每個都依症狀、原因和解決方法說明。大多數問題都可以從這兩個指令開始：

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

執行個體擁有者也可以在「設定 → 管理主控台」下查看各項服務的健康狀態。

## 授權

### 「license_required」

**原因**：伺服器還沒有授權，所以處於設定模式。

**解決方法**：在連到伺服器的 App 中用你的 Casama 帳號登入以取得個人授權，或輸入企業金鑰。在伺服器上，執行 `casama selfhost license personal` 即可取得個人授權。請參閱 [授權](/self-hosting/licenses)。

### 「license_expired」

**原因**：授權已到期超過 14 天，所以新的機器人執行會停止。你的資料仍然可以讀取、匯出和備份。

**解決方法**：確認伺服器能連到 `api.casama.ai`，讓個人或試用金鑰可以續期，或輸入新的金鑰。

### 「license_seats」

**原因**：新增成員需要更多席位。個人授權只有一位成員。

**解決方法**：取得席位足夠的 [企業授權](/self-hosting/licenses#business)，或移除一位成員。

### 授權停止續期

**原因**：伺服器無法連到 `api.casama.ai`，或授權已轉移：你在另一台電腦上登入取得了個人授權。

**解決方法**：檢查對外的 HTTPS 連線。若要再次使用這台伺服器，請在它上面取得個人授權，授權就會轉移回來。

## 安裝

### 「Docker is not running (or this user cannot use it)」

**原因**：Docker 常駐程式沒有在執行，或你的使用者沒有權限使用它。

**解決方法**：啟動 Docker（`sudo systemctl start docker`，或開啟 Docker Desktop）。在 Linux 上，將你的使用者加入 `docker` 群組（`sudo usermod -aG docker $USER`），登出再重新登入，然後執行 `docker info` 確認。

**在 Mac App 的引導式設定中**（在這台 Mac 上設定 Casama），Docker 步驟會等到 `docker info` 有回應為止。如果等了超過一分鐘：

- 查看選單列上 Docker 的鯨魚圖示。鯨魚停止跳動時就代表 Docker 已就緒。
- 如果 Docker 顯示要求你接受其條款的視窗，請先完成。登入 Docker 是選擇性的。
- 在「終端機」中執行 `docker info`。如果它印出伺服器版本，請在 App 中按下 **再次檢查**。如果印出錯誤，請從 Docker 的選單結束它，再重新開啟，並等待鯨魚圖示。
- OrbStack 和 Colima 也可以使用：啟動它們，並確認 `docker info` 有回應。

### 「Docker Compose v2 is needed」

**原因**：只安裝了舊版的 `docker-compose`（v1），或完全沒有安裝 Compose。

**解決方法**：安裝 Docker Compose 外掛程式，讓 `docker compose version` 可以運作，然後再次執行安裝程式。

### 「Couldn't pull the images」

**原因**：沒有網路連線，或映像檔倉庫限制了匿名拉取的速率。Supabase 的映像檔來自 `public.ecr.aws`，它一次只允許少量的匿名拉取。安裝程式已經會一次拉取兩個，並重試五次。

**解決方法**：等幾分鐘後再執行一次安裝。已下載完成的映像檔會保留。

### 「Warning: less than 8 GB of memory」

**原因**：機器的記憶體少於 Casama 執行幾台電腦所需。

**解決方法**：安裝會繼續，但電腦可能無法啟動。請使用更大的機器、調低 `COMPUTER_MEMORY_MB`，或在其他地方執行電腦（請參閱 [電腦供應商](/self-hosting/computers)）。

### 「The API did not become ready」

**原因**：服務堆疊中有某個服務沒有在三分鐘內啟動。常見的原因：`migrate` 服務、Supabase Auth，或 API 因錯誤的設定而當掉。

**解決方法**：

1. 檢查哪些服務停止了：`casama selfhost status`。
2. 閱讀它們的紀錄：`casama selfhost logs migrate api auth`。
3. 如果 `api` 記錄了 `Invalid environment: <NAME>: ...`，請修正 `.env` 中的該項設定，然後執行 `casama selfhost up`。
4. 如果 `migrate` 記錄了 `Auth/Realtime schemas did not appear`，請參閱下一個項目。

### 遷移等待後失敗，顯示「Auth/Realtime schemas did not appear」

**原因**：`migrate` 會等待最多四分鐘，讓 Supabase Auth 和 Realtime 建立它們的資料庫結構描述，然後才套用 Casama 的遷移。如果 Auth 或 Realtime 不斷當掉，結構描述就永遠不會出現。

**解決方法**：閱讀 `casama selfhost logs auth realtime`，修正它們回報的問題（下一個項目涵蓋最常見的情況）。然後執行 `casama selfhost up`；`migrate` 會再次執行，只套用尚未套用的遷移（記錄在 `public.casama_migrations` 中）。

### Supabase Auth 無法啟動

**症狀**：`auth` 不斷重新啟動；登入失敗並出現閘道錯誤。

**原因**：通常是以下其中之一：

- `SIGNUP_HOOK_URI` 是一般的 `http://` 網址。Supabase Auth 只接受 `https://` 的 hook 網址（一般 http 只限 localhost 和 `host.docker.internal`），否則會拒絕啟動，即使 hook 已關閉也一樣。
- `SAML_PRIVATE_KEY` 是 PKCS#8 格式。Auth 需要 PKCS#1。2026 年 11 月之前的安裝程式寫入的是 PKCS#8。

**解決方法**：再次執行 `./install.sh`：它會轉換 SAML 金鑰，並保留 `.env` 的其他內容。將 `SIGNUP_HOOK_URI` 設為空白（安裝程式會填入），或設為 `https://<your domain>/hooks/auth/before-user-created`。然後執行 `casama selfhost up`。

### 我以 `--domain` 重新執行了安裝程式，但網址沒有改變

**原因**：當 `.env` 已存在時，安裝程式會保留它。`--domain`、`--local` 和 `--http-port` 只在第一次執行時套用。

**解決方法**：自行編輯 `.env` 中的網址設定。請參閱 [核心與網址](/self-hosting/configuration#core-and-urls)。

### Caddy 無法取得憑證

**症狀**：瀏覽器顯示 TLS 錯誤；`casama selfhost logs caddy` 顯示 ACME 錯誤。

**原因**：網域尚未指向伺服器，或連接埠 80 和 443 無法從網際網路連到。

**解決方法**：檢查 DNS 紀錄（`dig +short casama.example.com`）和你的防火牆，然後執行 `docker compose --env-file .env --env-file images.env restart caddy`。若位於其他會終止 TLS 的代理之後，請設定 `CASAMA_SITE=:80`（請參閱 [位於其他代理之後](/self-hosting/configuration#behind-another-proxy)）。

## 健康檢查

### 根頁面顯示「Casama is running」，但 App 無法登入

**原因**：這個訊息表示 Caddy 已啟動，但沒有安裝網頁版 App；它只會回應根頁面。其他路徑會顯示真正的狀態。

**解決方法**：直接檢查 API：

```sh
curl -i https://casama.example.com/readyz
```

回傳 `200` 和 `"status":"ok"` 表示 API 和資料庫都正常。回傳 `503` 和 `"degraded"` 表示 API 無法連到資料庫：請檢查 `casama selfhost logs db api`。回傳 `502` 和「Casama isn't ready yet」表示 Caddy 無法連到該服務。

## 登入與電子郵件

### 一直收不到確認信和登入信

**原因**：Supabase Auth 只透過 SMTP 寄送電子郵件，而新伺服器沒有設定 SMTP。新帳號會自動確認（`EMAIL_AUTOCONFIRM=true`），所以密碼可以使用，但以電子郵件寄送的登入連結、代碼和密碼重設都無法使用。

**解決方法**：設定 `SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS` 和 `SMTP_ADMIN_EMAIL`（請參閱 [電子郵件](/self-hosting/configuration#email)），然後執行 `casama selfhost up`。寄送問題請查看 `casama selfhost logs auth`。

### 電子郵件中的連結開啟了不存在的頁面

**原因**：較舊的 compose 檔會將 Auth 的連結組成 `<address>/verify`，但 Auth 是在 `/auth/v1` 下提供的。或是連結指向 API 的網址，而你預期的是網頁版 App。

**解決方法**：請更新：內建的 compose 檔現在會將連結指向 `<address>/auth/v1/verify`。若要讓大家開啟連結後進入你的網頁版 App，請將 `AUTH_SITE_URL` 設為它的網址（請參閱 [電子郵件](/self-hosting/configuration#email)），然後執行 `casama selfhost up`。

### 邀請顯示代碼，而不是寄出電子郵件

**原因**：SMTP（`SMTP_HOST`）和 Resend（`RESEND_API_KEY`）都沒有設定，所以 Casama 無法寄送電子郵件。

**解決方法**：將代碼分享給對方，或設定 SMTP 設定（或 `RESEND_API_KEY`）和 `EMAIL_FROM`，然後重新啟動。

### 每次註冊都被拒絕，顯示「limited to approved email addresses」

**原因**：`SIGNUP_ALLOWED_EMAILS` 不包含該電子郵件或其網域。如果完全沒有人能註冊，表示缺少 `AUTH_HOOK_SECRET`，或 Auth 和 API 上的值不同；沒有有效的機密值時，允許清單會拒絕所有人。

**解決方法**：檢查清單，並確認已設定 `SIGNUP_HOOK_ENABLED=true` 和 `AUTH_HOOK_SECRET=v1,whsec_...`，然後執行 `casama selfhost up`。

### 沒有人能使用管理主控台

**原因**：除非設定了 `INSTANCE_ADMIN_EMAILS`，否則執行個體擁有者是第一個帳號。若有設定，只有這些電子郵件是擁有者。

**解決方法**：設定 `INSTANCE_ADMIN_EMAILS=you@example.com`，然後執行 `casama selfhost up`。

## App 無法連到伺服器

### App 或 CLI 中顯示「Can't connect」

**原因**：App 或 CLI 指向錯誤的網址，或伺服器無法從該裝置連到。`--local` 伺服器只會在它執行的機器上回應；若要從網路上的其他裝置連線，請以 `--lan` 安裝（請參閱 [從區域網路連線](/self-hosting/server#reach-it-from-your-local-network-lan)）。

**解決方法**：

1. 在 App 中，點一下 **更多選項** → **伺服器** 標籤（或 **使用其他伺服器**），並檢查網址，包括 `https://`。
2. 在 CLI 中，檢查 `casama config`，並用 `casama config --api-url <address>` 設定。
3. 在該裝置上，用瀏覽器開啟 `<address>/healthz`。它應該會傳回 `{"status":"ok"}`。

### 位於其他網域的網頁版 App 出現 CORS 錯誤

**原因**：在正式環境中，API 只允許來自其公開網址和 `CORS_ORIGINS` 中來源的瀏覽器呼叫。

**解決方法**：加入網頁版 App 的來源，例如 `CORS_ORIGINS=https://app.example.com`，然後執行 `casama selfhost up`。原生 App 和 CLI 不需要這項設定。

### 機器人頁面的連結指向 `localhost:8790`

**原因**：Pages 是從獨立的來源提供，而 `CASAMA_PAGES_URL` 預設為 `http://localhost:8790`。

**解決方法**：用 `CASAMA_PAGES_SITE` 和 `CASAMA_PAGES_URL` 為 Pages 設定專屬網域（請參閱 [核心與網址](/self-hosting/configuration#core-and-urls)）。

### OAuth 連線、代管 MCP 或代理對代理呼叫回傳 502 或網頁版 App

**原因**：Caddy 只會把安裝資料夾中 `Caddyfile` 的 `@api` 比對器內的路徑轉送到 API；其他所有路徑都會送到網頁版 App。較舊的 Caddyfile 遺漏了部分 `/oauth/*`（App 連線的重新導向目標）、`/mcp`、`/a2a/*`、`/links/*`、`/link/*` 和 `/telephony/*`。

**解決方法**：請更新（`casama selfhost update`），或自行將缺少的路徑加入 `@api` 比對器，例如 `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`。然後重新啟動 Caddy：`docker compose --env-file .env --env-file images.env restart caddy`。

### 位於通道之後時，未登入的請求收到「rate_limited」

**原因**：位於同一台機器上的通道（例如 Cloudflare Tunnel）之後時，每個請求都會從通道的位址抵達 Caddy，所以所有未登入的呼叫者會共用同一個速率限制。

**解決方法**：將 `TRUSTED_CLIENT_IP_HEADER` 設為帶有呼叫者真實位址的標頭（Cloudflare 為 `cf-connecting-ip`），然後執行 `casama selfhost up`。

## 電腦

### 機器人說它們沒有電腦

**原因**：API 或 worker 無法連到 supervisor，或 supervisor 沒有設定。管理主控台會顯示「Sandbox supervisor: Not configured」或狀態不健康。

**解決方法**：檢查 `casama selfhost logs supervisor`。缺少 `SUPERVISOR_TOKEN`（16 個字元以上）、`COMPUTER_TOKEN_SECRET` 或 `EGRESS_CONTROL_TOKEN` 時，supervisor 會拒絕啟動；重新執行 `./install.sh` 即可補上缺少的自動產生設定。如果它記錄了 `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`，請加入該供應商的設定，或移除 `DEFAULT_PROVIDER`。

### 電腦無法啟動

**原因**：常見的原因：

- 缺少電腦映像檔。安裝時會拉取無桌面映像檔；桌面映像檔只有在使用 `--with-desktop` 時才會拉取。
- 設定了 `SANDBOX_RUNTIME=runsc`，但 gVisor 沒有安裝或沒有向 Docker 註冊。
- 主機的記憶體或磁碟空間不足。

**解決方法**：

1. 檢查映像檔：`docker images | grep computer-`。用 `./install.sh --with-desktop` 取得桌面映像檔。
2. 檢查 `docker info | grep -i runsc`。如果沒有，請設定 `SANDBOX_RUNTIME=`（空白）並執行 `casama selfhost up`，或安裝 gVisor。
3. 檢查 `free -h` 和 `df -h`，以及 supervisor 的紀錄。

### 「The computer could not be reached」

**原因**：當 API 無法連到某台電腦時（例如電腦正在停止、重新啟動或喚醒，或 supervisor 停止運作），會以 `computer_unavailable` 回應 `503`。若是桌面 App 未連線的個人電腦，則會改以 `device_offline` 回應 `409`。

**解決方法**：稍等一下再試一次。如果持續發生，請檢查 `casama selfhost logs supervisor` 和 `docker ps --filter name=casama-c-`。

### 電腦無法連到某個網站

**原因**：egress 代理會封鎖私有、loopback、link-local、CGNAT 和保留位址，以及 `EGRESS_BLOCKED_CIDRS` 中的所有範圍。非 HTTP 流量（例如 SSH）沒有對外的路徑。

**解決方法**：檢查 `casama selfhost logs egress`，它會記錄每條被拒絕的連線。依設計，電腦無法連到你區域網路上的服務；`OUTBOUND_ALLOW_CIDRS` 只適用於 API 和 worker。

### 機器人無法連到我網路上的 Ollama 或其他服務

**原因**：除非你允許，否則伺服器的對外呼叫會封鎖私有位址。在 Linux 上，`host.docker.internal` 預設無法在容器內解析。

**解決方法**：將 `OUTBOUND_ALLOW_CIDRS` 設為該網路（例如 `192.168.1.0/24`），執行 `casama selfhost up`，並在憑證的基礎網址中使用主機的區域網路位址。

### 外掛程式的伺服器無法在電腦上啟動

**症狀**：安裝具有本機（stdio）伺服器的外掛程式失敗，或它的工具一直沒有出現。

**原因**：外掛程式伺服器在機器人的電腦內執行，由 `computerd` 啟動。若電腦仍在使用你更新之前的映像檔，它的 `computerd` 版本較舊，無法執行它們。由較舊映像檔建置的代管範本和快照也有同樣的問題。

**解決方法**：執行 `casama selfhost update`，讓電腦映像檔與伺服器一致，然後讓電腦睡眠再喚醒，或從 App 重新啟動它。若使用代管供應商，請從新的映像檔重新建置範本或快照。

### 許多舊的電腦容器仍在執行

**原因**：supervisor 是在 Compose 之外建立電腦的，所以 `casama selfhost down` 不會動到它們。worker 會停止閒置 5 分鐘的電腦，但只有在 worker 執行時才會這樣做。

**解決方法**：用 `casama selfhost up` 再次啟動服務堆疊。若要查看它們：`docker ps --filter name=casama-c-`。

## 即時畫面

### 即時畫面一直停在「連線中」

**原因**：觀看者只能透過連接埠 3478 上的 TURN 中繼看到電腦的螢幕。它通常被防火牆封鎖，或 `TURN_PUBLIC_HOST` 指定了觀看者無法連到的主機（例如伺服器上的 `localhost`）。

**解決方法**：

1. 在伺服器的防火牆和所有雲端安全性群組中，開放 3478 的 UDP 和 TCP。
2. 確認 `.env` 中的 `TURN_PUBLIC_HOST` 能從觀看者的裝置解析到伺服器。
3. 檢查管理主控台中的「Live view relay」一行，以及 `casama selfhost logs turn`。
4. 確認電腦使用的是桌面映像檔。

同時封鎖 UDP 和連接埠 3478 的網路無法使用即時畫面：內建的中繼不會在 5349 上提供 TLS。若使用代管供應商，中繼必須能從網際網路連到。

### 不在家時，即時畫面只顯示螢幕截圖

**原因**：伺服器位於你自己的電腦上，而你是透過它的 Casama Link 網址連線。伺服器的中繼位於你的路由器之後，所以不在家時的即時影片會經過 Casama Cloud 的中繼，而這項功能隨 Plus 以上方案提供。沒有的話，你大約每秒會看到一次畫面。

**解決方法**：

1. 執行 `casama selfhost remote status`，或開啟 **設定 → Casama Link**。它會說明是否包含不在電腦旁時的即時畫面。
2. 如果已包含但你仍然只看到螢幕截圖，請重新啟動服務堆疊一次（`casama selfhost up`），讓 `turn` 容器開始轉送到中繼，並在 `casama selfhost logs turn` 中確認是否有「forwarding port 3479」。
3. 已經在串流的機器人電腦，會在第一次有人從遠端觀看時以該中繼重新啟動。請關閉即時畫面後再重新開啟。

## 遠端存取（Casama Link）

先執行：

```sh
casama selfhost remote status
```

它會從遠端往回檢查手機請求經過的路徑：Casama Cloud 中你伺服器的紀錄、你電腦上的 `connector`，以及外界看到的網址。App 中的 Casama Link 畫面也會顯示相同內容，並提供 **再次檢查**。

### 「Create your account on this server first」

**原因**：遠端存取會關閉註冊，而在帳號建立之前，第一個註冊的人就會擁有這台伺服器。

**解決方法**：在電腦上開啟 App，在你的伺服器上註冊，然後開啟遠端存取。

### 「The server isn't running」

**原因**：`remote on` 會先在伺服器的資料庫中檢查帳號，而服務堆疊已停止。

**解決方法**：執行 `casama selfhost up`，然後再試一次。

### 「This server already has a public address」

**原因**：伺服器的 `CASAMA_PUBLIC_URL` 是一個不指向這台機器的 `https://` 網址：網域，或你自己的通道。Casama Link 的網址是給沒有網址的伺服器使用的。

**解決方法**：連線方面不需要做任何事。若要讓商店版 App 收到通知，請執行 `casama selfhost remote link`。

### 「This Casama Cloud does not give out addresses」

**原因**：伺服器所連結的 Casama Cloud（`CASAMA_CLOUD_URL`、`--cloud` 或 `https://api.casama.ai`）沒有提供 Casama Link 網址。

**解決方法**：檢查你傳入的網址。你自行執行的 Casama Cloud 需要 [只有 Casama Cloud 使用的設定](/self-hosting/configuration#settings-only-casama-cloud-uses) 中列出的 `CASAMA_LINK_*` 設定。

### 「This server's Casama Cloud key can't hold an address」

**原因**：`CASAMA_CLOUD_KEY` 是在 Casama Cloud「帳單」畫面中建立、用於雲端電腦和額度的金鑰。它沒有 `remote_access` 範圍。

**解決方法**：執行 `casama selfhost remote on --relink` 取得連結金鑰。這會取代舊金鑰，所以若也要保留雲端電腦和額度，請使用一把具備全部四個範圍的金鑰。請參閱 [每台伺服器一把金鑰](/self-hosting/casama-link-cloud#_2-configure-your-server)。

### 「That code ran out before it was approved」

**原因**：連結代碼的有效時間為 15 分鐘。

**解決方法**：再次執行指令（或再次選擇 **在手機上使用**），並核准新的代碼。只有 Casama Cloud 工作區的擁有者或管理員可以核准。

### 「Your plan connects 1 server」

**原因**：該 Casama Cloud 工作區連結的伺服器數量，已達其方案允許的上限。

**解決方法**：在該工作區中移除一台不再使用的伺服器（**設定 → 帳單**，然後開啟 **依伺服器計費、Casama Link 伺服器與金鑰**，再到 **已連結的伺服器**），或用 `casama selfhost remote on --relink` 將這台伺服器連結到另一個工作區。

### connector 沒有連線

**症狀**：「The address is set up, but this server's connector hasn't reached it yet」，或 App 顯示「目前網路封鎖了連線。」

**原因**：`connector` 容器會透過對外連接埠 7844（TCP 和 UDP）連到 Cloudflare。VPN、公司網路或嚴格的防火牆經常會封鎖它。

**解決方法**：

1. `casama selfhost logs connector` 會顯示它嘗試過的連線。
2. 關閉 VPN，或允許對外的 7844，然後等待一分鐘。
3. 如果紀錄顯示它在等待通道機密，請在 `casama selfhost logs api` 中查看 `casama link:` 開頭的行。API 會在啟動時從 Casama Cloud 取得機密，並每小時回報一次狀態。

### 「The connector isn't running」

**原因**：`connector` 容器不存在，通常是因為服務堆疊在啟動時沒有加上 `link` 設定檔。

**解決方法**：用 `casama selfhost up` 啟動它（遠端存取開啟時會加上該設定檔），或重新執行 `./install.sh`。使用一般 Compose 時，請加上 `--profile link`。

### connector 已連線，但網址沒有回應

**原因**：新的網址可能需要一分鐘才會生效。之後若仍無回應，通常是 Caddy 或 API 沒有在執行。

**解決方法**：執行 `casama selfhost status`，然後執行 `casama selfhost logs caddy api`。

### 「This server's address changed」

**原因**：Casama Cloud 給伺服器的網址與它 `.env` 中的網址不同。伺服器不會為登入連結和 Webhook 都沒有使用的網址執行通道。

**解決方法**：再次執行 `casama selfhost remote on`，讓服務堆疊以新的網址設定。

### 手機顯示「你的伺服器目前離線」或「無法連線至你的 Casama 伺服器」

**原因**：「你的伺服器目前離線」表示 Cloudflare 有回應，但網址背後的電腦沒有：它處於睡眠、關機或沒有網路，或服務堆疊已停止。「無法連線至你的 Casama 伺服器」表示完全沒有任何回應，通常是因為手機本身離線。

**解決方法**：喚醒電腦並檢查 `casama selfhost status`。App 每 10 秒會再檢查一次，並自動重新連線。在 Mac 上，請在 Casama Link 畫面上開啟 **插電時保持這台 Mac 喚醒**。

### 開啟後，電腦上的 App 把我登出了

**原因**：伺服器本機上的 App 應該繼續使用本機網址。這需要 `.env` 中的 `CASAMA_LOCAL_URL`，而 `casama selfhost remote on` 會設定它。

**解決方法**：確認已設定 `CASAMA_LOCAL_URL`（例如 `http://localhost:8080`），而且 App 的伺服器是該網址，而不是公開網址。

### 手機收不到通知

**原因**：只有已連結的伺服器才能送達商店版 App，而且只有在伺服器沒有自己的 Firebase 金鑰時才行：來自其他 Firebase 專案的 `FCM_SERVICE_ACCOUNT` 無法送達它們。若伺服器的金鑰被 Casama Cloud 拒絕，在伺服器重新啟動之前，都會停止經由 Casama Cloud 傳送。

**解決方法**：查看 Casama Link 畫面：如果那裡提供 **隱私通知**，表示通知會經由 Casama Cloud 傳送。如果 `FCM_SERVICE_ACCOUNT` 存放的是其他專案的金鑰，請將它清空，執行 `casama selfhost up`，然後在 `casama selfhost logs worker` 中查看 `push relay` 開頭的行。

### 遠端存取被 Casama Cloud 關閉了

**原因**：伺服器已從其工作區移除、金鑰已被撤銷，或網址在被檢舉後遭到停用。

**解決方法**：`casama selfhost remote status` 會說明是哪一種。已移除或已撤銷：執行 `casama selfhost remote on --relink`。已停用：寫信至 `security@casama.ai`。

## 備份與還原

### 「age is not installed」

**解決方法**：在執行備份或還原的機器上安裝 age（`apt install age` 或 `brew install age`）。

### 「This backup is encrypted; pass --identity with your age key file」

**解決方法**：使用與備份加密對象相符的私密金鑰，執行 `casama selfhost restore <folder> --identity backup.key`。「age could not decrypt ... (wrong identity?)」表示金鑰不相符。

### 還原期間 `pg_restore` 印出許多警告

**原因**：Supabase 擁有一些 `pg_restore --clean` 無法刪除或重新建立的資料庫物件。

**解決方法**：不需要處理：資料已經還原。服務堆疊重新啟動後，登入一次確認即可。

### 在新機器上還原後，登入或加密內容失敗

**原因**：`restore` 不會還原 `.env`。新的安裝產生了新的金鑰，所以 Token、JWT 機密值或 `CONTENT_ENCRYPTION_KEY` 與資料不再相符。

**解決方法**：將備份的 `env` 檔案放到 `.env`，執行 `./install.sh`（它會保留該檔案），然後再還原一次。請參閱 [還原](/self-hosting/operations#restore)。

### 還原後內容庫的檔案不見了

**原因**：`casama selfhost backup` 不會封存 `library` 磁碟區，而 `restore` 不會解壓縮排程備份容器產生的 `library.tar.gz`。

**解決方法**：自行將 `library.tar.gz` 解壓縮到 `library` 磁碟區，例如使用掛載該磁碟區的一次性容器。請參閱 [備份你的伺服器](/self-hosting/operations#back-up-your-server)。

### 「No install.sh in ...」

**原因**：`casama selfhost` 指令需要你的安裝資料夾。它們會依序查看 `--dir`、`CASAMA_SELFHOST_DIR`，然後是目前的目錄。

**解決方法**：傳入 `--dir /path/to/casama`，或設定 `CASAMA_SELFHOST_DIR`。

## 相關內容

- [自架](/self-hosting/)
- [設定](/self-hosting/configuration)
- [維運](/self-hosting/operations)
- [電腦供應商](/self-hosting/computers)
- [常見問題](/faq)
