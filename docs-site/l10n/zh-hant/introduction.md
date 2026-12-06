---
description: "Casama 是什麼：開源的 AI 隊友（機器人），各自擁有沙箱 Linux 電腦、記憶和排程，執行任何有風險的事之前都會先詢問。"
---

# 什麼是 Casama

Casama 給你稱為機器人的 AI 隊友，在你關掉聊天後也會繼續工作。每個機器人都有自己的指令、記憶、技能和一台沙箱 Linux 電腦。它可以研究、寫作、寫程式、瀏覽網頁，並依排程執行任務；做任何有風險的事之前都會先詢問。你可以在 Casama Cloud 上使用，或用自己的模型金鑰在你自己的電腦或伺服器上執行，並透過各平台的應用程式、終端機、聊天應用程式或 AI 程式開發工具使用你的機器人。

本頁說明主要概念。想實際試用，請前往[快速入門](/quick-start)，或瀏覽[完整、可搜尋的功能目錄](https://casama.ai/features)。

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## 主要概念

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### 工作區

**工作區** 存放你的機器人、聊天、連線和模型金鑰。你可以加入好幾個工作區，例如一個個人用、一個團隊用。工作區裡的每個人都有角色（擁有者、管理員或成員），決定他們能變更哪些內容。請參閱[工作區與團隊](/guide/workspaces)。

### 機器人

**機器人** 是一位隊友，具備：

- **指令**：它是誰、如何工作，可以由你撰寫、從角色設定開始，或由機器人在簡短的設定訪談中自己提出。
- **模型**：任何你有金鑰的模型（包括本機模型或 ChatGPT 方案），並在模型無法使用時有備援。在 Casama Cloud 上，模型由 Casama 挑選。
- **記憶**：它在工作時保存、並在之後的聊天中想起的事實和偏好。
- **技能**：針對常做任務的可重複使用指令，在相關時載入。
- **電腦**：它專屬的沙箱電腦，用來處理檔案、程式碼和網頁。
- **限制**：自主程度、預算和它可以使用的工具。

請參閱[機器人與模型](/guide/bots)。

### 聊天與執行

你在 **聊天** 中與機器人交談。每個機器人都有一個與你的主要對話，稱為 **綜合**，快速提問、晨間簡報、例行任務結果和它的建議都會出現在這裡。較大的工作會有自己的 **主題**，完成時會在綜合中貼出一行結果。請參閱[與機器人聊天](/guide/chat)。

機器人每次處理某件事，不論是來自訊息、排程或 Webhook，都會開始一次 **執行**。一次執行是一連串步驟：模型思考、呼叫工具、讀取結果並回覆。每個步驟都會記錄在執行的時間軸中，讓你看到機器人做了什麼、花了多少、為什麼這麼做。執行在重新啟動後仍會延續：如果伺服器在執行途中停止，執行會從最後完成的步驟繼續。

### 工具與風險

機器人透過 **工具** 採取行動：Shell 指令、檔案、瀏覽器、記憶、應用程式連線、MCP 伺服器等。每個工具都有風險等級（低、中或高）。機器人的 **自主程度** 設定決定哪些動作它會自行執行、哪些要等你 **核准**。核准請求會出現在應用程式中並附帶推播通知，在 Telegram 和 Slack 中則以聊天中的按鈕呈現。請參閱[自主程度與核准](/guide/autonomy)。

### 電腦

每個機器人都在一台 **電腦** 上工作：一台隔離的 Linux 電腦，有 Shell、檔案和瀏覽器，也可以選擇完整桌面。電腦閒置時會休眠，喚醒後一切完好如初。你可以即時觀看、接管控制，並還原在執行破壞性指令前建立的檢查點。機器人也能在你看著的時候，直接在手機、Mac 或 Linux 電腦上的 Casama 應用程式內瀏覽網頁，或透過桌面應用程式在你自己的電腦上工作。請參閱[電腦](/guide/computers)、[應用程式內瀏覽器](/guide/in-app-browser)和[你自己的電腦](/guide/companion)。

### 例行任務與主動訊息

**例行任務** 會在你不參與的情況下開始執行：依排程、收到 Webhook 時、會議前後、有訊息傳入時，或手機回報你抵達某處時。例行任務可以在某個日期或執行一定次數後停止。

**主動訊息** 讓機器人主動聯絡你。它會傳送晨間簡報，在白天瀏覽你已連結的郵件和行事曆，並以建議的形式提出它能做的事，附有 **執行** 和 **稍後再說** 按鈕。你的第一個機器人預設開啟這項功能，非緊急通知會等勿擾時段結束（預設為 22:00 到 07:00）再送出。請參閱[例行任務與觸發條件](/guide/routines)和[通知與注意力](/guide/attention)。

### 內容庫與專案

機器人交給你的所有東西，例如網站和遊戲、報告、文件、圖片、影片和音效，都保存在 **內容庫** 中，具備版本、搜尋和分享連結。**專案** 把一項工作集中在一起：它的聊天、計畫、待辦事項和為它製作的內容。內容庫中的網站可以在自己的網址上線，使用 Casama 的網站網域或你自己的網域。請參閱[內容庫](/guide/library)、[專案與工單](/guide/projects)和[網站與網域](/guide/sites-and-domains)。

### 不開應用程式時

不必打開 Casama 視窗，也能知道機器人在做什麼。回覆準備好時，推播會通知你。工作中的機器人會顯示在 Mac 的瀏海和選單列，並以即時動態或 Android 即時通知顯示在手機的鎖定畫面上，你可以在那裡停止它或回應請求。Casama for Chrome 會把你的機器人帶到你正在瀏覽的頁面。請參閱[通知與注意力](/guide/attention)、[瀏海與選單列中的機器人](/guide/notch)、[鎖定畫面上的機器人](/guide/lock-screen)和[Casama for Chrome](/guide/chrome)。

### 連線

**連線** 讓機器人使用你的其他工具：GitHub、Notion、Slack 和 Google 等內建應用程式、會議筆記應用程式、任何 MCP 伺服器、外掛程式、聊天應用程式、密碼管理工具和你的裝置。機密資訊存放在保險庫中，絕不會顯示給模型。請參閱[應用程式與連線](/guide/connections)。

## 執行 Casama 的方式

| 選項 | 說明 |
| --- | --- |
| **自行架設** | 整套系統都在你自己的電腦或伺服器上。個人使用免費；商業用途需要付費授權。引擎不開源，以已簽署的容器映像檔安裝。請參閱[自行架設](/self-hosting/)。 |
| **Casama Cloud** | 位於 [casama.ai](https://casama.ai) 的代管服務。提供免費版，之後有 Plus（每月 $15）、Pro（$49）和 Max（$99），從額度支付。可自由選用。請參閱[用量、預算與方案](/guide/usage)。 |
| **Casama Link** | 把自行架設的伺服器連結到 Casama Cloud 帳號。免費提供：像 `https://k7qm2xfd9abc.casama.link` 這樣的網址，手機不需網域或開放連接埠就能連到；掃描 QR 碼登入；以及商店版應用程式的通知。需付費：讓你的伺服器使用 Casama Cloud 的電腦和模型額度。請參閱[在手機上使用你的伺服器](/self-hosting/remote-access)和[Casama Link](/guide/casama-link)。 |

## 在哪裡使用

- 適用於 iOS、iPadOS、Android、macOS、Windows、Linux 和網頁的 **應用程式**。
- 給終端機和指令碼使用的 **`casama` CLI**。請參閱 [CLI](/develop/cli)。
- **聊天應用程式**：Slack、Microsoft Teams、Discord、Telegram、WhatsApp、Messenger、Feishu、iMessage、電子郵件和簡訊。把 Linear 或 Jira 議題指派給機器人，它就會處理。請參閱[聊天應用程式](/guide/chat-apps)。
- **語音**：應用程式內的即時通話，以及電話通話。請參閱[語音與通話](/guide/voice)。
- 透過 MCP 使用的 **AI 應用程式與程式開發工具**。請參閱[連結 AI 應用程式](/guide/mcp)。
- 給你自己的軟體使用的 **HTTP API** 和 **Dart SDK**。請參閱 [HTTP API](/develop/api)。

## 各部分如何搭配

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- **API** 處理請求、確認你的身分，並把工作排入佇列。
- **Worker** 執行機器人：呼叫模型、執行工具並記錄每個步驟。執行具備持久性，所以當機後會從最後完成的步驟繼續。
- **Postgres** 儲存所有資料，每個資料表都有資料列層級安全性，因此一個工作區永遠無法讀取另一個工作區的資料。即時更新透過 Realtime 傳送到應用程式。
- **沙箱監管程式** 負責啟動和停止電腦。它是唯一能存取 Docker（或其他電腦供應商）的部分。電腦只能透過出口代理伺服器連上網際網路，代理伺服器會封鎖私人位址和雲端中繼資料位址。

完整架構請參閱 [Casama 的架構](/develop/architecture)。

## 開放原始碼

Casama 是開源的。Casama 的應用程式、`computerd`、SDK、CLI 和 MCP 伺服器都是開源的（AGPL-3.0 和 Apache-2.0），所有決定機器人能做什麼的部分也一樣：安全規則、機器人的電腦和它的網路防護。Casama Cloud 執行於 Casama Engine 之上，而 Casama Engine 並非開源。程式碼放在 [GitHub](https://github.com/casama-ai/casama) 上，歡迎貢獻。

## 相關內容

- [快速入門](/quick-start)
- [自行架設](/self-hosting/)
- [為 Casama 貢獻](/develop/contributing)
- [常見問題](/faq)
