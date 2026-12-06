# 維運你的伺服器

本頁介紹執行中 Casama 伺服器的日常工作：更新、備份、監控、紀錄、稽核紀錄轉送和擴充規模。指令使用 [Casama CLI](/develop/cli)，它為你的安裝包裝了 `docker compose`。

## 日常指令

請在安裝資料夾中執行這些指令，或傳入 `--dir ~/casama`（或設定 `CASAMA_SELFHOST_DIR`）。

| 工作          | 指令                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| 狀態        | `casama selfhost status`                                                      |
| 紀錄          | `casama selfhost logs -f`（api 和 worker），或指定服務：`logs migrate supervisor` |
| 啟動         | `casama selfhost up`                                                          |
| 停止          | `casama selfhost down`（資料會保留）                                         |
| 更新        | `casama selfhost update`                                                      |
| 授權       | `casama selfhost license`（請參閱 [授權](/self-hosting/licenses)）            |
| 備份       | `casama selfhost backup --out /backups`                                       |
| 還原       | `casama selfhost restore /backups/<timestamp>`                                |
| 手機存取  | `casama selfhost remote status`（請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access)） |

如果你偏好，大多數指令都有對應的一般 Compose 指令。請在安裝資料夾中執行：

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` 會停止服務堆疊，但不會動到執行中的機器人電腦，因為 supervisor 是在 Compose 之外建立它們的。下次 `up` 之後，worker 會封存並停止所有閒置超過 5 分鐘的電腦。

::: danger 請勿刪除磁碟區
`docker compose down -v` 會刪除資料庫、電腦封存檔和憑證。CLI 絕不會傳入 `-v`。
:::

## 服務商用量

執行個體擁有者可以開啟 **Admin → Costs**（管理 → 成本），查看伺服器在任何期間的花費，可依服務、伺服器自己的每把金鑰（以設定名稱顯示，絕不顯示值）、App 或 MCP 伺服器、功能、模型和工作區分類，並匯出為 CSV。數字會標示為計量、計數、固定或估算；日期以 UTC 計。若供應商會回報自己的用量（OpenRouter 會依金鑰回報），分頁會在伺服器的數字旁顯示該數字。

執行個體擁有者可以開啟 **管理 → 服務商**，查看供應商配額、預付餘額和續約日期。請將購買的額度和續約日期設定為與你自己的帳號一致。計數用量從安裝監控時開始計算；無法回溯之前的呼叫。

**未知** 讀數表示檢查失敗，並不代表供應商還有餘額。沒有監控憑證的供應商需要先完成設定，才能回報餘額。購買額度和變更供應商方案，仍須在供應商的帳單頁面上操作。

用量讀取程式會盡可能使用獨立的監控憑證：

| 供應商 | 設定 |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | 現有的 `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`、`VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | 現有的註冊商憑證 |
| Google Maps | `GOOGLE_USAGE_SA_JSON`、`GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`、`VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`、`VENDOR_HERE_KEY_SECRET`、`VENDOR_HERE_REALM`、`VENDOR_HERE_FEATURE_ID` |

請將憑證保存在你的機密儲存庫中。MapTiler 服務 Token 會授予完整的帳號存取權；提供之前請考慮這個範圍。Google Maps 監控必須篩選出計費的圖磚方法；若計算工作階段或可視區域請求，會高估圖磚用量。讀取程式預設使用已驗證的圖磚方法 `maps_api.tas.TileService.GetTileMedia`。

將 `VENDOR_ALERT_EMAILS` 設為以逗號分隔的警示收件者。沒有設定時，警示會寄給 `INSTANCE_ADMIN_EMAILS`，若該清單為空白，則寄給執行個體的第一個帳號。電子郵件透過已設定的交易郵件寄件者及其備援寄送。計數涵蓋經由這台伺服器發出的呼叫；Supabase Auth 直接透過 ZeptoMail 寄出的郵件不計入。

## 更新

```sh
casama selfhost update
```

它會先備份、拉取新版本的映像檔、套用資料庫遷移、啟動新版本並檢查其健康狀態。如果檢查失敗，就會退回你之前執行的映像檔。請參閱 [更新與還原](/self-hosting/updates)。

**更新期間大家會注意到什麼**。幾乎沒有。API 重新啟動時，Caddy 會暫留新的請求（最多 30 秒），等 API 回應後再轉送，所以 App 只會稍等一下，而不會顯示錯誤；只有在那幾秒內送出的超過 4 MiB 的上傳會失敗。停止中的 API 會讓正在回應的請求完成（`API_DRAIN_SECONDS`），並通知即時畫面、終端機、桌面 App 和語音通話它正在重新啟動，讓它們自行重新連線。worker 會完成每個機器人目前所在的步驟（`WORKER_DRAIN_SECONDS`），新的 worker 會從那裡接續每個執行。若某個執行在程式碼變更時正在等候某人，會由同一個聊天中的新執行接手。透過 Twilio 進行的電話通話會在 API 重新啟動時結束。

注意事項：

- 每次啟動時，遷移都會在一次性的 `migrate` 服務中自動依序執行，每個只執行一次。它們記錄在 `public.casama_migrations` 中。
- 執行中的電腦會保留它們啟動時使用的映像檔。睡眠時會封存電腦的家目錄並移除其容器，喚醒時則以目前的映像檔建立全新的容器，因此每台電腦會在下次睡眠並喚醒或重新啟動時，連同它的檔案、登入狀態和設定一起套用新映像檔。內部的工具（agent-browser、Playwright 等）也是這樣保持最新：它們被固定在映像檔中，隨新版本一起送達，絕不會在執行中的電腦內更新。從未閒置超過 5 分鐘的電腦，在重新啟動前都會保留舊映像檔。使用舊映像檔的預熱池電腦會在一分鐘內被取代。
- 執行在重新啟動後仍會保留。等待核准、金鑰或接手的執行會在更新後繼續，等待的時間不計入執行的 30 分鐘上限。若執行已記錄的步驟與新程式碼不再相符，會以「Casama was updated while this was waiting」結束。worker 停止時正在進行中的動作不會被盲目重複：查詢和低風險工具會再執行一次，其他動作則會告知機器人 Casama 在執行期間重新啟動過，讓它先確認。工作流程結束兩分鐘後仍標示為進行中的執行，會被標示為失敗。
- 開啟遠端存取時，更新會讓 `connector` 保持執行：它會從 `.env` 讀取 `CASAMA_REMOTE_ACCESS`。

### 映像檔

每個版本都會在 `images.env` 中以摘要值固定其映像檔。它們是公開的，以 cosign 簽署，為 `linux/amd64` 和 `linux/arm64` 建置，而且不需要登入映像檔倉庫：

| 映像檔 | 說明 |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API 和 worker（Casama Engine） |
| `ghcr.io/casama-ai/engine-supervisor` | 沙箱 supervisor（Casama Engine） |
| `ghcr.io/casama-ai/engine-migrate` | 資料庫遷移（Casama Engine） |
| `ghcr.io/casama-ai/egress-proxy` | 電腦連上網際網路的唯一途徑 |
| `ghcr.io/casama-ai/turn` | 即時畫面中繼 |
| `ghcr.io/casama-ai/connector` | Casama Link 的 connector（遠端存取） |
| `ghcr.io/casama-ai/backup` | 排程備份容器 |
| `ghcr.io/casama-ai/computer-headless`、`computer-desktop` | 機器人電腦 |

每個映像檔都會標上版本號（例如 `2026.11.26-c20edba`）和 `latest`。

## 備份你的伺服器

```sh
casama selfhost backup --out /backups
```

每次執行都會寫入一個帶有時間戳記的資料夾，例如 `/backups/2026-11-11T09-30-00`，內含：

| 檔案              | 內容                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | 整個資料庫（`pg_dump` 自訂格式）                    |
| `objects.tar.gz`  | `objects` 磁碟區中的電腦封存檔和檢查點     |
| `library.tar.gz`  | `library` 磁碟區中內容庫保存的檔案，以及聊天中的圖片、影片和音訊（為空時不包含） |
| `env`             | `.env` 的副本，內含所有金鑰                               |
| `vault-key`       | 資料庫的 Vault 根金鑰。沒有它，傾印中儲存的機密（模型金鑰、App 登入資訊）在其他機器上就無法讀取 |

`--out` 預設為目前目錄中的 `casama-backups`。使用 S3 物件儲存空間時，封存檔只涵蓋本機磁碟區，所以請用供應商的工具備份 Bucket。

`library.tar.gz` 與排程 [異地備份](#off-site-backups) 寫入的檔案相同，所以 `casama selfhost restore` 兩者都能使用。在納入此檔案之前建立的備份，會照舊還原，但不含內容庫的檔案。

### 加密備份並保留固定數量

備份包含你伺服器的所有金鑰，所以在它們離開機器之前請先加密。Casama 使用 [age](https://age-encryption.org)。

1. 安裝 age（`apt install age` 或 `brew install age`）。
2. 在另一台機器上建立金鑰組：

   ```sh
   age-keygen -o backup.key
   ```

   它會印出公開金鑰（`age1...`）。請不要把 `backup.key` 放在伺服器上。

3. 以加密和保留設定進行備份：

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| 選項                 | 作用                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | 備份資料夾的存放位置（預設為 `casama-backups`）。                                               |
| `--encrypt`            | 以 age 加密每個檔案（`postgres.dump.age` 等），並移除明文檔案。             |
| `--recipient <key>`    | 要加密給的 age 公開金鑰（`age1...`）或 SSH 公開金鑰。可重複指定多個。                    |
| `--keep <n>`           | 在 `--out` 中只保留最新的 n 份備份。                                                         |
| `--keep-days <n>`      | 移除超過 n 天的備份。同時使用 `--keep` 時，備份必須兩個條件都不符合才會被移除。    |

`CASAMA_BACKUP_RECIPIENTS`（以逗號分隔）可以取代 `--recipient`。保留設定只會移除 CLI 自己寫入的時間戳記資料夾。

### 排程備份

用 cron 每天執行備份，並將資料夾複製到機器以外的地方。例如，在能執行 Docker 的使用者的 crontab 中：

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

然後用你慣用的工具將 `/backups` 同步到其他儲存空間。

### 異地備份

安裝程式選項 `--backups` 會啟動一個 `backup` 容器，不需要 cron 就能每天執行這些工作。它會傾印資料庫、內容庫的檔案，並可選擇加入電腦封存檔，以 age 加密每個檔案，然後將資料夾上傳到任何與 S3 相容的 Bucket（Cloudflare R2、AWS S3、Backblaze B2、MinIO）。只有在設定了 `BACKUP_AGE_RECIPIENTS` 時，才會包含 `.env` 和 Vault 金鑰（`vault-key`），所以請設定它：沒有 Vault 金鑰，在其他機器上還原時會遺失所有已儲存的機密。如果加密失敗，資料夾會被刪除，也不會上傳任何東西。

| 設定 | 作用 |
| --- | --- |
| `BACKUP_S3_BUCKET` | Bucket 名稱。留空則只把備份保存在本機的 `backups` 磁碟區。 |
| `BACKUP_S3_ENDPOINT` | R2 使用 `https://<account>.r2.cloudflarestorage.com`。AWS 則留空。 |
| `BACKUP_S3_REGION` | R2 使用 `auto`。AWS 則使用 Bucket 所在的區域。 |
| `BACKUP_S3_ACCESS_KEY_ID`、`BACKUP_S3_SECRET_ACCESS_KEY` | Bucket 的金鑰。 |
| `BACKUP_S3_PREFIX` | Bucket 中的資料夾（預設為 `casama`）。 |
| `BACKUP_TIME` | UTC 時間的 `HH:MM`（預設為 `03:30`）。 |
| `BACKUP_KEEP_DAYS` | 刪除超過此天數的備份（預設為 `30`）。 |
| `BACKUP_AGE_RECIPIENTS` | 以逗號分隔的 age 公開金鑰（`age1…`）或 SSH 公開金鑰。 |
| `BACKUP_OBJECTS` | 設為 `true` 即可包含電腦封存檔（在 Bucket 中為增量備份，見下方）。 |
| `BACKUP_PING_URL` | 每次成功後呼叫。失敗時會在後面加上 `/fail`。 |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**電腦封存檔在 Bucket 中採增量備份**。封存檔寫入後就不會再變更，所以每個封存檔只會個別加密並上傳一次，存到 `<prefix>/objects/`。每晚的資料夾改為保存 `objects-manifest.txt`，也就是當晚存在的封存檔名稱。在伺服器上被刪除的封存檔會移到 `<prefix>/objects-deleted/<date>/`，並在 `BACKUP_KEEP_DAYS` 後刪除，因此每個保留的夜晚都仍能完整重建。沒有 Bucket 時，每份本機備份都會保留完整的 `objects.tar.gz`。

若要讀回某一份，`fetch` 會將某一晚的備份下載到 [還原](#restore) 可以使用的資料夾。搭配你的 age 金鑰，它會解密每個檔案，並將電腦封存檔打包成 `objects.tar.gz`：

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

若要手動檢查傾印：`age -d -i backup.key -o postgres.dump postgres.dump.age`，然後執行 `pg_restore --list postgres.dump`。

### 還原

`restore` 會以備份取代目前的資料。

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

它會停止 API 和 worker，放入備份的 Vault 金鑰並重新啟動資料庫以載入它，以資料庫的管理使用者身分用 `pg_restore --clean` 還原資料庫（讓登入帳號和已儲存的機密連同其擁有者一起恢復），將電腦封存檔解壓縮到 `objects` 磁碟區、將內容庫的檔案（`library.tar.gz`，兩種備份都適用）解壓縮到 `library` 磁碟區，然後重新啟動服務堆疊。

如果伺服器的 [加密金鑰](/self-hosting/configuration#encryption-keys) 在備份後有變更，請把備份的 `CONTENT_ENCRYPTION_KEY` 放回去（或保留在 `CONTENT_ENCRYPTION_KEY_PREVIOUS` 中），否則封存的內容仍將無法讀取。

在加入 `vault-key` 之前建立的備份沒有金鑰。它可以在原本的機器上正常還原；在新機器上，已儲存的機密（模型金鑰、App 登入資訊）必須重新輸入。

`restore` 不會動到 `.env`。若要還原到新機器：

1. 在新機器上安裝相同的版本（請參閱 [安裝在伺服器上](/self-hosting/server)）。
2. 將備份的 `env` 檔案複製為 `.env`（如果已加密，請先用 `age -d -i backup.key -o .env env.age` 解密）。
3. 在安裝資料夾中執行 `./install.sh`。它會保留那個 `.env`，讓新的服務堆疊使用相同的金鑰。你的授權會隨新機器轉移：請參閱 [搬到新電腦](/self-hosting/licenses#moving-to-a-new-computer)。
4. 執行 `casama selfhost restore <backup-folder>`。

::: warning 測試你的還原
備份包含資料庫、電腦封存檔和 `.env`。它不包含其他 Docker 磁碟區（例如存放資料庫本身設定的 `db-config`，或 Caddy 的憑證）。請不時在備用機器上還原，並確認你能登入、機器人能用已儲存的模型金鑰回答，以及電腦喚醒後檔案都在。
:::

## 監控

`monitoring` 設定檔會加入 Prometheus、node-exporter 和 Grafana 儀表板。

1. 開啟方式：

   ```sh
   ./install.sh --monitoring
   ```

   或將設定檔加入執行中的服務堆疊：

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana 在伺服器上監聽 `127.0.0.1:3001`。從你的電腦開啟 SSH 通道：

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. 開啟 `http://localhost:3001`，以 `admin` 身分並使用 `.env` 中的 `GRAFANA_ADMIN_PASSWORD` 登入。**Casama overview** 儀表板已預先佈建好。

Prometheus 會保留 30 天的資料，且不會發布在主機上。它會在服務堆疊內使用 `METRICS_TOKEN` 抓取 API 的 `/metrics`，並透過 node-exporter 取得主機指標。

### 指標

API 會在 `/metrics` 以 Bearer Token（`METRICS_TOKEN`）提供 Prometheus 指標。Caddy 不會轉送 `/metrics`，所以只能在服務堆疊內存取。每次抓取時，數值都會從 Postgres 計算。

| 指標                                  | 測量內容                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | 過去 15 分鐘內建立的執行數，依狀態區分          |
| `casama_run_failure_ratio_15m`          | 過去 15 分鐘內，失敗的執行占已完成執行的比例       |
| `casama_time_to_first_token_seconds`    | 從執行開始到第一個模型 Token 的時間，p50 和 p95，過去一小時  |
| `casama_computer_start_seconds`         | 電腦啟動或喚醒時間，p50 和 p95，過去一小時     |
| `casama_computers`                      | 依狀態區分的電腦數                                      |
| `casama_cost_per_run_usd`               | 過去一小時內已完成執行的平均費用               |
| `casama_queue_depth`                    | 排隊中和執行中的工作流程，依佇列區分                  |
| `casama_http_requests_total`            | 依狀態區分的 API 回應                                 |
| `casama_http_request_seconds_sum`、`_count` | API 回應總時間和已計時的回應數         |

### 警示

此設定檔的警示規則：

| 警示                          | 觸發條件                                                         | 嚴重程度 |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | 15 分鐘內超過 5% 的執行失敗（至少 20 個已完成），持續 5 分鐘 | page（緊急通知）     |
| `CasamaSandboxMemoryHigh`      | 某台主機的記憶體使用率超過 85%，持續 10 分鐘                          | page（緊急通知）     |
| `CasamaTimeToFirstTokenSlow`   | 第一個 Token 的 p95 時間超過 3 秒，持續 15 分鐘          | warn（警告）     |
| `CasamaQueueBacklog`           | 超過 200 個執行在等候，持續 10 分鐘                     | warn（警告）     |
| `CasamaApiDown`                | Prometheus 無法抓取 API，持續 2 分鐘                      | page（緊急通知）     |
| `CasamaDiskFilling`            | 某個磁碟使用率超過 85%，持續 15 分鐘                             | page（緊急通知）     |

此設定檔包含 Alertmanager。在 `.env` 中設定 `ALERT_EMAIL`，警示就會透過與登入郵件相同的 SMTP 伺服器寄到那裡（`SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS`，從 `SMTP_ADMIN_EMAIL` 寄出）。沒有 `ALERT_EMAIL` 時，警示只會顯示在 Prometheus 中。

### 讓伺服器持續運作的限制

- **機器人電腦的記憶體**：若尚未設定 `COMPUTER_HOST_MEMORY_GB`，安裝程式會將它設為機器記憶體減去 4 GB（至少 2 GB）。超過此值時，電腦會以 `capacity_full` 等候啟動，而不會讓資料庫資源不足。請在 `.env` 中變更數值；沒有記錄規格的電腦會以 `COMPUTER_MEMORY_MB`（預設為 2,048）計算。請參閱 [伺服器容量](#server-capacity)。
- **紀錄**：每個 Casama 容器最多保留 5 個 20 MB 的紀錄檔，每台機器人電腦最多保留 3 個 10 MB 的紀錄檔。
- **worker 的健康狀態**：worker 的每分鐘排程超過 3 分鐘沒有執行時，worker 容器會被視為不健康；`casama selfhost status` 會顯示這個狀態。
- **每台電腦的磁碟**：在一般的 Docker 儲存空間上沒有上限。硬性限制需要在沙箱主機上使用 XFS 專案配額；`CasamaDiskFilling` 會在磁碟滿之前發出警告。

### 伺服器容量

worker 每 5 分鐘會對主機取樣一次：可用記憶體、負載、磁碟用量，以及執行中的機器人電腦所占用的記憶體。樣本會保留 90 天。

在 **設定 → Admin console** 下，**Server capacity**（伺服器容量）卡片會顯示電腦記憶體與 `COMPUTER_HOST_MEMORY_GB` 的比較、可用記憶體、磁碟和負載、30 天內的每日高峰、被拒絕的電腦啟動次數，以及依目前趨勢還有幾週會滿。沒有預算時會顯示「Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.」

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

執行個體擁有者（`INSTANCE_ADMIN_EMAILS`，否則為第一個帳號）會透過 App 收件匣、推播和電子郵件（Resend 或 SMTP）收到警示，每種警示每天最多一次：

| 警示          | 時機                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| 提前警告  | 過去 7 天中有 3 天，電腦的每日高峰超過預算的 60% |
| 已滿           | 因預算已滿，有電腦啟動被拒絕                 |
| 記憶體不足     | 主機可用記憶體低於 1.5 GB，持續 10 分鐘                             |
| 磁碟           | 磁碟使用率超過 80%                                                |

這些警示不需要監控設定檔。推播需要伺服器自己的 `FCM_SERVICE_ACCOUNT`；在透過 Casama Link 連結但沒有它的伺服器上，警示只會送到收件匣和電子郵件。

### 管理主控台

執行個體擁有者可以在 **設定 → 管理主控台** 下看到健康狀態摘要：資料庫、worker、沙箱 supervisor、即時畫面中繼、個人電腦、電子郵件、錯誤回報、授權和遙測，每一項都會顯示是否已設定且運作正常，另外還有 [伺服器容量](#server-capacity) 卡片。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

**用量毛利** 卡片適用於以自己的金鑰收取額度的伺服器（`BILLING_ENABLED`）。它會顯示 7、30 或 90 天內收取的金額、供應商向伺服器收取的費用（包含 OpenRouter 的 5.5% 手續費），以及毛利。這些數字會依類型及前 20 個工作區細分。電腦時間依 `COMPUTER_RATES` 中的供應商費率計算（在你自己的 Docker 主機上，請設為這台機器實際的成本；「管理 → 定價」只會改變向工作區收取的費用）。使用伺服器自己供應商的網頁搜尋，以及因執行失敗而退回的用量，即使沒有收費也會計入成本。沒有記錄成本的收費項目（較舊的資料列）會另外列出，不計入毛利。同樣的數字也可以從 `GET /v1/admin/margin?days=30` 取得。

開啟 **設定 > 在回覆下方顯示用量** 時，執行個體擁有者的回覆明細也會顯示該則回覆的伺服器成本和毛利，每一行也會顯示。其他人都看不到這些數字：API 會略過它們，成員也無法讀取用量表的成本欄位。

### 判斷模型

判斷模型不負責撰寫內容；它會在遠低於一秒的時間內回答簡短的是非檢查，Casama 可以在自己的規則之外再詢問它（D-454）。每種用途在你設定之前都是**關閉**的，在關閉或影子模式期間，對任何人都不會有任何改變。它需要伺服器共用的 OpenRouter 金鑰（`CLOUD_MODEL_UPSTREAM_KEY`）；沒有的話會保持關閉。

| 用途 | 開啟時的作用 |
|---|---|
| `scan_gate` | 當新的郵件、行事曆和看板項目明顯沒有值得告知的內容時，不使用模型就結束主動訊息掃描（每個機器人最多連續 3 次） |
| `reply_check` | 當簡短執行的回覆看起來言過其實時，把它送交既有的「宣稱是否超過實際所做」檢查；明顯沒有需要記住的內容時，略過記憶步驟；將明確的「這是錯的」計為技能學習的更正 |
| `push_score` | 將對方現在不太可能想看的一般建議，保留到下一次簡報。緊急的建議絕不會被保留 |
| `tool_gate` | 將與對方要求不符的對外動作，改為詢問核准。它只會增加詢問，不會更動「完整取用」 |
| `long_run` | 讓一直重複自己的執行提早交出已有的成果 |
| `effort` | 讓簡單的聊天訊息以低強度思考 |
| `watcher_gate` | 對明顯不符合條件的監看變更，不啟動執行 |

每種用途可設為 `off`、`shadow`（會詢問影子模型並將答案與實際發生的情況並列記錄，但不會據此採取任何行動）或 `on`（所選模型有把握的答案會被採用）。以 `GET` 和 `PUT /v1/admin/decisions` 設定（僅限擁有者）；`GET /v1/admin/decisions/results?days=14` 會依模型和從 0.05 到 0.95 的每個門檻，顯示它原本會採取行動的次數，以及其中有多少是錯的。紀錄只以數字保存答案，絕不保存內容，保留 90 天。

請先將你使用的每個模型加入 OpenRouter 金鑰上的允許清單（若有）。影子呼叫會被記錄，但不向工作區收費；設定 `BILLING_ENABLED` 時，已開啟用途的呼叫會像其他背景呼叫一樣收費。

### 使用者見證

在 **設定 → 管理主控台 → 使用者見證** 下，執行個體擁有者可以保存真實使用者對伺服器服務的簡短評語，每則都附上對方逐字同意的內容。評語只有在 **已上架** 後才會顯示，而且只會出現在你選擇的地方：App 中的登入畫面和方案畫面（至少要有兩則已上架的評語，否則都不顯示），以及你用公開的 `GET /v1/testimonials` 建立的任何網站（不需登入，快取一小時；它會傳回評語、顯示的姓名和職稱、星等、來源和標籤，絕不會傳回電子郵件、帳號或同意紀錄）。

- 沒有同意文字，或評語內容以 `[PLACEHOLDER` 開頭時，評語無法上架。
- **已撤回** 會將評語下架並保留同意紀錄（App 中的副本會在一天內更新）；「刪除」則會永久移除。已撤回的評語只有在取得新的同意後才能恢復，而且在其帳號刪除期間絕不會恢復。刪除帳號會立即撤回與它相關的評語。
- 凡是因評語而獲得回饋的人（免費月份、與評論相關的折扣），都會加上標籤，例如「Received a discount」。
- App 也可以在使用者有好體驗之後詢問「Enjoying Casama? Tell us in a sentence.」。在你於 [遠端 App 設定](#remote-app-settings) 中開啟遠端旗標 `testimonial_ask` 之前，此功能是關閉的。使用者送出的內容會存為草稿（每人每 90 天一則），絕不會自行顯示。

### 遠端 App 設定

在「設定 → 管理主控台 → **App 設定**」下，執行個體擁有者不需要發布新版本，就能變更所有已安裝的 App。設定格式為 JSON：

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

- `min_versions`：某個平台上比此版本舊的 App 會顯示 **該更新 Casama 了**，而不是 App 本身，並附上一個 **更新** 按鈕，連到該平台的 `update_urls`。平台：`ios`、`android`、`macos`、`windows`、`linux`、`web`。
- `maintenance`：`{ "message": "Back at 3 pm UTC." }` 會以該訊息覆蓋所有 App，直到它再次設為 `null` 為止。
- `announcements`：最多 10 則橫幅。每則都有 `id`、`title`、選用的 `body`、`url`、`level`（`info` 或 `warning`）、時間範圍、`platforms`，以及 `min_version`／`max_version`。在某台裝置上關閉的橫幅，在該裝置上會保持關閉。
- `flags`：App 依名稱讀取的開關。
- `links`（D-372）：依名稱取代 App 開啟的連結。值必須是 `https://`；你沒有列出的名稱會保留 App 自己的連結。名稱：`status`、`docs`、`terms`、`privacy`、`domain_terms`、`chatgpt_usage`、`openrouter_keys`、`gemini_keys`、`composio_keys`、`pipedream_keys`、`manage_subscription_app_store`、`manage_subscription_play`、`docker_linux`、`docker_mac_arm64`、`docker_mac_amd64`，以及介紹影片（D-459）：`intro_video`（16:9 影片）、`intro_video_vertical`（給直向手機的 9:16 版本；沒有時手機會播放 `intro_video`），以及 `intro_video_youtube`／`intro_video_youtube_vertical`（播放器中的 **在 YouTube 上觀看**）。結尾為 `.mp4`、`.m4v`、`.mov`、`.webm` 或 `.m3u8` 的影片連結會在 App 自己的播放器中播放；其他連結（例如 YouTube 頁面）則會在瀏覽器中開啟。將 `intro_video` 旗標設為 `false` 會隱藏新聊天中的影片列。
- `prompts`（D-372）：Chrome 擴充功能的現成提示詞，依名稱：`selection.explain`、`selection.summarize`、`selection.translate`、`selection.rewrite`（右鍵選單）以及 `write.draft`、`write.rewrite`、`write.shorten`、`write.reply`（在文字方塊中撰寫）。最多 40 則，每則 1 到 1,000 個字元。
- `quick_reactions`（D-372）：回應訊息時優先提供的 1 到 8 個表情符號。
- `crash_reporter`（D-417）：App 要執行哪一個當機回報工具，`sentry`、`crashlytics`、`posthog` 或 `none`，可設定 `default` 及個別平台，例如 `{ "default": "sentry", "android": "crashlytics" }`。App 會在下次啟動時套用。請參閱 [使用哪一個當機回報工具](/self-hosting/configuration#which-crash-reporter-runs)。

伺服器會在傳送的內容中加入 `names`（工具呼叫 App 和 DNS 供應商的顯示名稱）；這不是你要設定的項目。較舊的 App 會忽略所有不認得的欄位。

**Email words**（郵件文字，D-372）位於「App settings」旁邊，可變更歡迎郵件（`welcome`、`first_bot_nudge`、`week_one_tips`、`come_back`）和精選庫摘要（`gallery_digest`）的文字：每種類型都可選擇設定 `subject`、`preheader`（`{count}` 是摘要中新項目的數量）、`title`、`intro`（1 到 8 段，放在「Hi …,」問候語之後）和 `button`。編輯表單會以內建文字開啟；你移除的欄位會恢復為內建文字。連結、問候語、摘要的項目清單，以及帳單和網域郵件，都會維持 Casama 撰寫的內容。

App 會在不登入的情況下讀取設定（`GET /v1/app-config`），每半小時一次，以及每次回到前景時，並保留最後一份副本供離線時使用。

### 健康檢查端點

| 端點    | 檢查項目                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | API 程序有回應。只要它在運作，一律回傳 `200`。               |
| `/readyz`   | API 能連到資料庫。否則回傳 `503` 和 `"degraded"`。 |

supervisor 在服務堆疊內的連接埠 8788 上有自己的 `/healthz`。

## 紀錄

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` 會顯示每個服務的最後 200 行；`-f` 會持續追蹤。API、worker、supervisor 和 egress 代理會寫入 JSON 行，每行一個事件。egress 代理會記錄電腦建立的每條對外連線。

若要查看在 Compose 之外執行的機器人電腦：

```sh
docker ps --filter name=casama-c-
```

以 `LOG_LEVEL` 設定 API 和 worker 的紀錄詳細程度（請參閱 [遙測與可觀測性](/self-hosting/configuration#telemetry-and-observability)）。若需要執行層級的追蹤，請使用 Langfuse 或 OpenTelemetry 收集器（請參閱 [遙測與可觀測性](/self-hosting/configuration#telemetry-and-observability)）。

## 稽核紀錄轉送

稽核紀錄轉送會將每個工作區的稽核紀錄串流到你自己的系統。這是企業功能：需要包含 `audit_forwarding` 的授權金鑰。沒有的話，端點會回應 `402`。

工作區擁有者和管理員可以透過 `/v1/orgs/{id}/audit-forwarders` 的 API 管理轉送器（`GET` 列出、`POST` 新增、`DELETE /{forwarder_id}` 移除）。每個轉送器會傳送到一個目的地：

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | 必填：簽署機密                                     |
| `otlp`    | `url`（Casama 會發布到 `<url>/v1/logs`）                          | 選填：額外標頭的 JSON，例如驗證 Token       |
| `s3`      | `bucket`；選填 `endpoint`、`region`（預設為 `us-east-1`）、`prefix`（預設為 `casama-audit`） | 必填：`{"access_key_id":"...","secret_access_key":"..."}` |

例如，已簽署的 Webhook：

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` 是已登入管理員的存取權杖（請參閱 [API](/develop/api)）。加上 `"from":"start"` 即可傳送完整歷史紀錄，而不是從現在開始。

傳送方式：

- worker 每分鐘執行一次，依序傳送新的資料列，每批最多 500 列。
- **Webhook**：JSON `{forwarder_id, events}`，附有 `X-Casama-Signature: t=<unix>,v1=<hex>` 標頭，也就是以你的機密對 `<t>.<body>` 計算的 HMAC-SHA256。
- **OTLP**：每一列都會成為 `service.name=casama` 下、範圍為 `casama.audit` 的紀錄。
- **S3**：每批一個 JSON Lines 物件，位於 `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`，採路徑樣式，因此 AWS S3、R2 和 MinIO 都能使用。
- 傳送保證至少一次。失敗的批次會留在原處（轉送器的 `last_error` 會說明原因），並在下一輪再次傳送。

機密儲存在 Supabase Vault 中。

## 擴充規模

**worker 並行數**。`RUN_CONCURRENCY`（預設為 `20`）是一個 worker 同時處理的執行數量。在較大的機器上可以調高，然後執行 `casama selfhost up`。worker 最多會開啟 `RUN_CONCURRENCY + 5` 條資料庫連線。留意 `casama_queue_depth` 和 `CasamaQueueBacklog` 警示，就能知道何時需要更多。

**電腦規格**。`COMPUTER_MEMORY_MB`（預設為 `2048`）設定每台新電腦的記憶體。每台電腦也會取得 1 個 CPU、512 個處理程序、1 GB 的 `/tmp` 和 512 MB 的共用記憶體。規劃主機記憶體時，每台執行中的電腦約需 2 GB，再加上服務堆疊本身。

**預熱池**。`WARM_POOL_SIZE` 會讓指定數量的無桌面電腦保持啟動且未指派，讓新電腦在幾秒內就能啟動，而不需開機。使用預設規格的新電腦會取用其中一台，預熱池會在每次取用後及每分鐘補充。桌面電腦和自訂規格的電腦一律冷啟動。預熱池中的每台電腦在等待時都會占用記憶體。它只適用於 Docker 供應商。

**閒置的電腦**。worker 會讓 5 分鐘沒有活動的電腦進入睡眠，所以只有使用中的電腦會占用記憶體和 CPU。開啟的終端機、執行中的指令和即時觀看者都會讓電腦保持喚醒。使用 Docker 供應商時，睡眠中的電腦會將家目錄保留在磁碟上 24 小時（`COMPUTER_WARM_HOURS`），所以幾秒內就能喚醒；之後，或磁碟可用空間低於 25% 時更早，它的家目錄會封存到物件儲存空間並移除。可用空間低於 10% 時，睡眠會立即封存。`COMPUTER_WARM_SLEEP=off` 會像以前一樣在每次睡眠時封存。

### 在獨立主機上執行電腦

在公開伺服器上，請讓不受信任的程式碼和 Docker socket 遠離存放你資料的機器。supervisor、egress 代理和 TURN 中繼必須一起在電腦主機上執行：supervisor 會依容器名稱，將代理和中繼連接到每台電腦的網路。

1. 在電腦主機上，解壓縮相同的版本，並從 App 主機複製 `.env` 和 `images.env`。
2. 在電腦主機上的 compose 檔中，只在私有介面上發布 supervisor 的連接埠，例如在 `services.supervisor` 下：

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. 只拉取並啟動這些服務：

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. 在兩台主機上，將 `TURN_PUBLIC_HOST` 設為指向電腦主機的名稱，並在那裡開放 3478（UDP 和 TCP）。
5. 在 App 主機上，compose 檔會在共用的 `x-casama` 區塊中設定 `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788`。將它改為電腦主機的私有位址（`http://10.0.0.2:8788`），然後停止並移除本機的 `supervisor`、`egress` 和 `turn` 服務。
6. 透過私有網路或 WireGuard 連接兩台主機。supervisor 會在每次呼叫時檢查 `SUPERVISOR_TOKEN`，但它絕不應該能從網際網路連到。

電腦位於另一台主機時，它們的封存檔會存在那台主機的 `objects` 磁碟區中。請在那裡備份，或改用 [S3 物件儲存空間](/self-hosting/configuration#object-storage)，讓兩台主機看到同一個儲存空間。將電腦主機的 node-exporter 加入你的 Prometheus 設定，即可取得它的記憶體警示。

## Kubernetes

Helm chart 預計在之後的版本推出。目前自架伺服器在 Docker Compose 上執行。

## 閒置帳號

**管理 → 總覽 → 閒置帳號** 可以將閒置帳號規則的每個步驟設為 **關閉**、**僅回報** 或 **開啟**。所有步驟預設都是 **關閉**。**僅回報** 只會計算會發生什麼事。**開啟** 會在你按下 **寄信通知所有人此規則** 14 天後開始執行。此工作每天 04:05 UTC 執行。每日的電腦封存清理也會移除寫到一半的上傳和沒有被參照的封存檔；如果它會刪除超過一半的儲存空間，就會拒絕執行。規則請參閱 [閒置帳號](/guide/privacy#inactive-accounts)。

## 相關內容

- [自架](/self-hosting/)
- [設定](/self-hosting/configuration)
- [電腦供應商](/self-hosting/computers)
- [疑難排解](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
