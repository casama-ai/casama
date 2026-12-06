# 在手機上使用你的伺服器（Casama Link）

在你自己的 Mac 或 PC 上的 Casama 伺服器，通常只在那台電腦上回應。Casama Link 會給它一個手機能從任何地方連到的 `https://` 網址，不需要網域、不需要設定路由器，也不需要開放連接埠。你在手機上掃描代碼即可登入，通知也會送達 App Store 和 Google Play 上的 Casama App。

本頁會帶你從電腦上的伺服器，一路到手機登入該伺服器，接著說明哪些資料會送到哪裡、費用多少，以及如何關閉。Casama Link 也能讓自架伺服器使用 Casama Cloud 的電腦和模型額度；那部分需要付費，有專屬頁面：[雲端電腦與額度](/self-hosting/casama-link-cloud)。

<ReelEmbed id="i2" />

## 開始之前

你需要：

- **這台電腦上的伺服器**，透過桌面 App 的 **在這台 Mac 上執行** 設定啟動，或以 `--local` 安裝。請參閱 [安裝在你的電腦上](/self-hosting/desktop) 和 [安裝在伺服器上](/self-hosting/server)。
- **你在該伺服器上的帳號**。在還沒有人註冊時，遠端存取會拒絕開啟，因為它會關閉註冊，否則第一個帳號就會屬於最先找到網址的人。
- **一個免費的 Casama Cloud 帳號**，而且你是某個工作區的擁有者或管理員。你可以在核准連結時建立一個：請參閱 [註冊](/guide/getting-an-invite)。
- **對外連接埠 7844，TCP 和 UDP**。`connector` 容器會透過它向外連到 Cloudflare。大多數家用網路都允許，有些公司網路和 VPN 則不允許。
- **會發放網址的 Casama Cloud**。CLI 和 App 使用 `https://api.casama.ai`。如果該雲端不發放網址，連結會停止並顯示「This Casama Cloud does not give out addresses.」

已經有自己 `https://` 網域的伺服器不需要網址。它仍然可以 [只為通知而連結](#link-without-an-address)。

## 開始設定

### 1. 開啟遠端存取

**在桌面 App 中**，在執行伺服器的那台電腦上：

1. 開啟 **設定**，然後開啟 **Casama Link**（位於「外部連線」下）。只有伺服器的執行個體擁有者才會看到這一列。
2. 選擇 **在手機上使用**。
3. 你的瀏覽器會開啟 Casama Cloud 的 **連結伺服器** 頁面。如有要求請登入，確認頁面顯示的代碼與 App 相同，選擇工作區，然後選擇 **連結**。
4. App 會依序進行 **連結此伺服器**、**取得位址**、**重新啟動伺服器** 和 **連線**。重新啟動約需一分鐘。
5. 完成後，App 會顯示一個供手機掃描的 QR 碼。

只有當 App 連到它自己安裝的伺服器時，才會出現 **在手機上使用** 按鈕。若是用其他方式安裝的伺服器，畫面會顯示下方的指令。

**在終端機中**，從伺服器的安裝資料夾：

```sh
casama selfhost remote on
```

它會印出一組代碼和一個連結，並在瀏覽器中開啟該連結。請在那裡核准代碼（15 分鐘內有效）。接著指令會取得網址、以該網址重新啟動服務堆疊、最多等待三分鐘讓 connector 就緒，然後印出網址。

| 選項            | 作用                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | 這台伺服器在 Casama Cloud 中的名稱。預設：機器的名稱。              |
| `--invites`       | 讓你透過電子郵件邀請的人可以建立帳號。請參閱 [誰可以註冊](#who-can-sign-up)。 |
| `--no-invites`    | 再次關閉註冊。                                                               |
| `--relink`        | 即使伺服器已有金鑰也重新連結，例如在金鑰被撤銷之後。         |
| `--no-browser`    | 只印出連結。透過 SSH 操作時很實用。                                               |
| `--cloud <url>`   | 使用其他 Casama Cloud（預設為 `CASAMA_CLOUD_URL`，其次是 `https://api.casama.ai`）。 |
| `-v`、`--verbose` | 在伺服器重新啟動時顯示安裝程式的輸出。                              |

隨時都能檢查：

```sh
casama selfhost remote status
```

它會說明網址是否能從外部連線；若無法連線，則會說明卡在哪裡：Casama Cloud 的紀錄、connector，或網址本身。

### 2. 開啟兩步驟登入

整個網際網路都能連到這個網址。請在 **設定 → 兩步驟登入** 中為你的帳號開啟兩步驟登入，讓猜中密碼也不足以登入。在你開啟之前，Casama Link 畫面會持續提醒你。

### 3. 在手機上登入

1. 從 App Store 或 Google Play 安裝 Casama。
2. 掃描條碼：
   - 用手機的相機掃描，然後開啟連結，或
   - 在 App 的登入畫面上，選擇 **掃描你電腦上的條碼**。
3. App 會詢問是否 **登入** 你伺服器的網址。選擇 **登入**。

條碼包含伺服器的網址和一組一次性登入代碼。它只能使用一次，有效時間五分鐘，而且顯示新的條碼會讓舊的失效。任何人掃描它都會以你的身分登入，所以請不要分享它的照片。每次使用條碼時，你的帳號都會收到「New sign-in」通知。如果你的帳號開啟了兩步驟登入，手機仍會要求第二個步驟。

若要再次顯示條碼：

- 在 App 中：**設定 → 在其他裝置上登入**，或 Casama Link 畫面上的 **顯示登入代碼**，或
- 在已登入 CLI 的終端機中：`casama pair`。

兩者都適用於任何 Casama 伺服器，包括 Casama Cloud。你也可以手動輸入網址：在手機的登入畫面上，選擇 **更多選項**，然後選擇 **伺服器**。

### 4. 讓電腦保持喚醒

只有在電腦開機、喚醒且連上網路時，手機才能連到伺服器。在 Mac 上，請在 Casama Link 畫面上開啟 **插電時保持這台 Mac 喚醒**。它會在 Casama 開啟且接上充電器時讓 Mac 保持喚醒。在其他系統上，請變更電腦本身的電源設定。

## 運作方式

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **連結**。你的伺服器會向 Casama Cloud 要求一組代碼。工作區擁有者或管理員核准後，伺服器會領取一把金鑰（`kcc_…`），只會領取一次。這把金鑰可以持有網址和傳送通知，但無法花費工作區的額度。
2. **網址**。Casama Cloud 會為你的伺服器建立一條 Cloudflare 通道，以及兩個 `casama.link` 上的名稱：App 使用 `https://<12 random characters>.casama.link`，機器人的 [頁面](/guide/pages) 則使用加上 `-p` 的同一名稱，讓它們保持在獨立的來源。
3. **connector**。`connector` 容器（Cloudflare 的 `cloudflared`，版本固定）會保持通道開啟。它只會向外連線，你電腦上的任何東西都不會對網路發布。API 會從 Casama Cloud 取得通道的機密，並透過私有的 Docker 磁碟區交給 connector。
4. **手機的流量** 會送到 Cloudflare 的邊緣節點，再經由通道傳到你的電腦。它絕不會經過 Casama 的伺服器。
5. **狀態回報**。伺服器每小時都會告訴 Casama Cloud 它還在。如果 Cloudflare 的通道被重新建立，伺服器會取得新的機密。如果 connector 持續中斷五分鐘，伺服器會重新要求通道。與 Casama Cloud 失去聯繫絕不會讓運作中的網址停擺：已儲存的機密會讓 connector 繼續執行。
6. **伺服器本機上的 App** 會繼續使用本機網址（`CASAMA_LOCAL_URL`，例如 `http://localhost:8080`）。它會保持登入，沒有網路也能運作。只有其他裝置會使用公開網址。

### 誰能看到什麼

| 項目                     | 誰可以檢視                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| 你的聊天、檔案和 API 呼叫 | 你的伺服器，以及傳輸途中的 Cloudflare：TLS 會在 Cloudflare 的邊緣節點終止，與任何經過 Cloudflare 代理的網站相同，而通往你電腦的通道會再次加密。Casama 的伺服器絕不會傳送或儲存這些內容。 |
| 登入代碼            | 只有你的伺服器。代碼位於連結中 `#` 之後的部分，瀏覽器不會把這部分傳給 `casama.ai`，手機會在你的伺服器上兌換它。Casama Cloud 無法登入你的伺服器。 |
| 通知            | 除非開啟 **隱私通知**，否則 Casama Cloud 會將通知連同文字一起轉交給 Firebase 和 Apple。它不會儲存文字或裝置 Token。 |
| 遠端即時影片     | 中繼會傳遞它無法讀取的影片：WebRTC 會在機器人的電腦和你的手機之間加密影片。 |
| 你伺服器的紀錄     | Casama Cloud 會保存它所連結的工作區、它的名稱和 ID、網址、它回報的平台和版本，以及上次回報狀態的時間。 |

Casama Cloud 能做什麼：它會在自己的 Cloudflare 帳號中執行通道和 `casama.link` 名稱，所以它可以將網址下線或指向其他地方。它無法讀取經過通道的內容。如果你完全不想讓第三方介入傳輸路徑，請為伺服器設定你自己的網域，或改用 VPN 等私有網路。

## 誰可以註冊

開啟遠端存取會設定 `DISABLE_SIGNUP=true`，因為任何知道網址的人都能連到登入畫面。已經有帳號的人可以照常登入；其他人則會在 App 中看到「此伺服器目前不開放註冊新帳號」

若要讓更多人加入，請在 Casama Link 畫面上開啟 **允許受邀者註冊**（或執行 `casama selfhost remote on --invites`）。之後，只有收到你伺服器上某個工作區待處理邀請的電子郵件地址，才能建立帳號。伺服器的註冊 hook 會在帳號建立前檢查，如果無法執行檢查就會拒絕註冊。變更此設定時，伺服器會重新啟動。

## 通知

App Store 和 Google Play 上的 App 只接受以 Casama 自己的 Firebase 金鑰傳送的通知，iPhone 上的來電響鈴也只接受 Casama 自己的 Apple 金鑰。因此，沒有自己 Firebase 金鑰（`FCM_SERVICE_ACCOUNT`）的已連結伺服器，會把通知和來電響鈴交給 Casama Cloud，由它轉送出去。

**隱私通知**（位於 Casama Link 畫面，僅限執行個體擁有者）會把文字留在你的伺服器上。手機上會顯示「New activity」，來電響鈴會顯示「Casama」而不是機器人的名稱，App 會在你開啟時從你的伺服器載入其餘內容。這個開關會在幾秒內生效，不需要重新啟動。

機器人在鎖定畫面上的進度（iPhone 的即時動態，或 Android 的即時通知）也是以相同方式傳送，所以即使 App 關閉，也能持續更新。開啟隱私通知時，Casama Cloud 只會收到機器人是正在工作、需要你處理，還是已經完成：手機會以自己的文字顯示這些狀態，不含機器人的名稱或步驟。完全無法推播的伺服器，仍會在 App 開啟時更新鎖定畫面。

沒有連結時，自架伺服器仍會更新 App 內的收件匣，只是無法推播到商店版 App。

## 不在電腦旁時的即時畫面

機器人桌面的即時畫面是經由中繼傳送的影片。你伺服器自己的中繼只會在你的電腦上監聽，因此：

| 觀看位置                           | 你會看到什麼                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| 在執行伺服器的電腦上       | 一如往常的即時影片。不需要網路。                         |
| 其他任何地方，Casama Cloud Plus 以上方案 | 經由 Casama Cloud 中繼的即時影片，而且你可以接手控制。 |
| 其他任何地方，免費版                   | 大約每秒一張螢幕截圖。                    |

「其他任何地方」也包括連在同一個 Wi-Fi 的手機：它同樣是透過公開網址連到伺服器。方案指的是伺服器所連結的 Casama Cloud 工作區的方案。Casama Link 畫面（**遠端即時畫面**）和 `casama selfhost remote status` 會說明適用哪一種。

如何連到中繼：你的手機會直接連到它。機器人的電腦除了 egress 代理之外沒有任何連上網際網路的路徑，所以開啟遠端存取時，`turn` 容器會多轉送一個連接埠（3479，永不對外發布）到該中繼，不會轉送到其他地方。中繼只接受你的伺服器從 Casama Cloud 取得的短效憑證。憑證最長有效 12 小時，而且一台伺服器每天最多只能要求 24 次。

## 手機無法連到伺服器時

如果 App 開啟時伺服器停止回應，App 上方會出現一條橫列，顯示 **無法連線至你的 Casama 伺服器**；如果 Cloudflare 有回應但你的電腦沒有（電腦處於睡眠、關機或沒有網路），則會顯示 **你的伺服器目前離線**。App 每 10 秒以及你把它切回前景時都會再次檢查，並在伺服器回應後自動重新載入。**重試** 會立即檢查。

## 各方案的伺服器數量

一個 Casama Cloud 工作區可以同時連結以下數量的伺服器：

| 方案 | 伺服器 | 不在電腦旁時的即時影片 |
| ---- | ------- | --------------------------------- |
| 免費版 | 1       | 否（螢幕截圖）                  |
| Plus | 1       | 是                               |
| Pro  | 3       | 是                               |
| Max  | 10      | 是                               |

網址、以 QR 碼登入和通知在所有方案中都是免費的。請參閱 [用量、預算與方案](/guide/usage)。

## 限制

- 透過該網址上傳的每個檔案上限為 100 MB，而且回覆必須在 100 秒內開始。這些是 Cloudflare 的限制。
- 網址是隨機產生的，但並不是祕密。請將伺服器視為公開的：使用安全的密碼並開啟兩步驟登入。
- 經由 Casama Cloud 傳送的通知，每台伺服器每小時上限為 2,000 台裝置。
- 14 天沒有回報狀態的伺服器，其通道可能會被收起。網址會保留，伺服器重新啟動後一分鐘內通道就會恢復。
- 你關閉的網址，或已移除的伺服器，其名稱會保留 90 天。
- 用於網路釣魚或惡意軟體的網址會被下架。請在 [casama.link](https://casama.link/#report) 或寄信至 `security@casama.ai` 檢舉。

## 關閉功能

在 App 中：**設定 → Casama Link → 關閉**。在終端機中：

```sh
casama selfhost remote off
```

網址會停止回應，connector 會停止，伺服器會恢復為只在這台電腦上回應。遠端存取變更過的每項設定都會恢復原狀，註冊設定也一樣。伺服器仍保持連結：再次開啟時會取得相同的網址。

若要完全取消連結，請在你的 Casama Cloud 工作區中移除伺服器：**設定 → 帳單**，開啟 **依伺服器計費、Casama Link 伺服器與金鑰**，在 **已連結的伺服器** 下找到它，然後選擇 **移除**。這會釋出它在方案中占用的名額，即使伺服器已離線或不存在也一樣。

## 不使用網址的連結

使用自己網域的伺服器已經有網址，但沒有自己的 Firebase 金鑰，就無法通知商店版 App。你可以只為了通知和來電響鈴，將它連結到 Casama Cloud：

```sh
casama selfhost remote link
```

它會顯示一組待核准的代碼、儲存金鑰，然後重新啟動伺服器。誰能連到伺服器完全不會改變：沒有網址、沒有通道，註冊設定也維持原樣。**隱私通知** 的運作方式相同。`remote link` 接受 `--name`、`--cloud`、`--relink`、`--no-browser` 和 `--verbose`。

## 會設定哪些項目

`casama selfhost remote on` 和桌面 App 會將這些寫入 `.env`，然後重新執行安裝程式，啟動 `connector` 容器（Compose 設定檔 `link`）。你應該不需要手動編輯它們。

| 名稱                     | 內容                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` 或 `off`。`on` 會啟動 connector 和中繼轉送。             |
| `CASAMA_CLOUD_URL`、`CASAMA_CLOUD_KEY` | 與 Casama Cloud 的連結。連結建立的金鑰可以持有網址和傳送通知，但無法花錢。 |
| `CASAMA_INSTANCE_ID`     | 這台伺服器在 Casama Cloud 的 ID。相同的 ID 會取回相同的網址。      |
| `CASAMA_PUBLIC_URL`、`CASAMA_PAGES_URL` | 公開網址，以及機器人頁面的網址。               |
| `CASAMA_LOCAL_URL`       | 這台電腦上的網址，本機的 App 會繼續使用它。                   |
| `DISABLE_SIGNUP`、`SIGNUP_INVITED_ONLY`、`SIGNUP_HOOK_ENABLED`、`SIGNUP_HOOK_URI` | 誰可以建立帳號。請參閱 [誰可以註冊](#who-can-sign-up)。 |
| `TRUSTED_CLIENT_IP_HEADER`、`AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`，讓速率限制依真正的呼叫者計算。 |
| `CASAMA_REMOTE_ACCESS_BEFORE` | 先前的值，讓關閉時能完全恢復原狀。            |

遠端存取開啟時，`casama selfhost up`、`down` 和 `logs` 會自動加上 `link` 設定檔。

## 疑難排解

先執行 `casama selfhost remote status`，然後參閱「疑難排解」中的 [遠端存取](/self-hosting/troubleshooting#remote-access-casama-link)。它會依請求的路徑逐一說明：手機、Cloudflare、connector 和 Casama Cloud。

## 相關內容

- [Casama Link 總覽](/guide/casama-link)
- [雲端電腦與額度](/self-hosting/casama-link-cloud)
- [自架](/self-hosting/)
- [設定](/self-hosting/configuration#casama-link)
- [疑難排解](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
