# 快速入門

登入，然後給你的第一個機器人一項任務。大約 15 分鐘。

Casama 可以在 Casama Cloud 上執行，也可以在你自己的電腦或伺服器上執行。大多數人從 Casama Cloud 開始。

在應用程式中或到 [app.casama.ai](https://app.casama.ai) 取得 [Casama Cloud](https://casama.ai/download)，然後直接跳到[步驟 5](#_5-meet-your-first-bot)。你也可以完全不安裝任何東西就開始：在 Telegram 上傳訊息給 [@casama_ai_bot](https://t.me/casama_ai_bot)、寄電子郵件到 **get@casama.app**，或在 [Messenger](https://m.me/1539129842611601) 上傳訊息給 Casama。請參閱[聊天應用程式](/guide/chat-apps)。

<ReelEmbed id="k4" />

## 1. 或執行你自己的伺服器

個人使用免費；商業用途需要[授權](/self-hosting/licenses)。選擇其中一種：

- **在你的電腦上：**在從 casama.ai 下載的 Mac 應用程式，或 Windows、Linux 應用程式中，於登入畫面選擇 **在這台 Mac 上執行**（**在這台電腦上執行**）。請參閱[安裝在你的電腦上](/self-hosting/desktop)。設定流程涵蓋步驟 2 到 4。
- **在伺服器上：** 執行 `casama selfhost install --domain casama.example.com`（或 `--local`）。請參閱[安裝在伺服器上](/self-hosting/server)。

## 2. 安裝用戶端

- **應用程式**：iOS、iPadOS、Android、macOS、Windows、Linux 和網頁。在 Mac 上，如果你想讓機器人使用你的 Mac，或在 Mac 上執行伺服器，請從 [casama.ai/download](https://casama.ai/download) 取得應用程式，而不是 Mac App Store；請參閱[該選哪個 Mac 應用程式](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store)。
- **CLI**：`brew install stackwares/tap/casama`，或從[發行頁面](https://github.com/casama-ai/casama-releases/releases)下載執行檔。請參閱 [CLI](/develop/cli)。

## 3. 登入你的伺服器

**在應用程式中：**

1. 點一下 **立即開始**。
2. 點一下 **更多選項**，再點顯示目前伺服器的按鈕（**Server:** 後面接著一個網址）。輸入你的伺服器網址（例如 `https://casama.example.com`，或 `--local` 印出的網址），然後點一下 **連線**。
3. 點一下 **透過電子郵件繼續** → **改用密碼登入** → **第一次使用？建立帳號**，然後輸入電子郵件和密碼。

伺服器上的第一個帳號會成為它的擁有者。

::: info 電子郵件連結、Google 和 Apple
用電子郵件寄送的連結登入時，伺服器必須能寄送電子郵件；Google 和 Apple 登入則需要先在伺服器上設定。新的伺服器兩者都沒有，所以請先使用密碼。請參閱[設定](/self-hosting/configuration)。
:::

**使用 CLI：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. 新增模型

機器人需要模型。在 Casama Cloud 上，機器人已經有模型了。在你自己的伺服器上，請開啟 **設定** → **模型金鑰**，然後選擇以下其中一種：

- **透過 ChatGPT 繼續**，使用你已經付費的 ChatGPT 方案。這需要桌面應用程式，或在 CLI 中使用 `casama credential chatgpt`。
- **新增金鑰**，用於 OpenRouter、OpenAI、Anthropic、Google 或 xAI。
- **新增金鑰** → **OpenAI-compatible server**（OpenAI 相容伺服器），用於由 Ollama、LM Studio 或 vLLM 提供的本機模型。請使用伺服器能連到的網址：在自行架設的伺服器上，要用模型所在電腦的網路位址，而不是 `localhost`，並透過 `OUTBOUND_ALLOW_CIDRS` 允許連線（請參閱[設定](/self-hosting/configuration)）。呼叫本機模型不需任何費用。

使用 CLI：

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. 認識你的第一個機器人

第一次登入時，應用程式會問 **希望機器人怎麼稱呼你？**，接著建立一個以你命名的工作區，以及一個名為 Casama 的個人機器人，並開啟它的聊天。這是機器人的 **綜合** 對話，快速提問、簡報和它的建議都會出現在這裡。聊天一開始是空的，有 **連結你的應用程式** 資訊方塊和幾個可以點選的入門請求。想自己設定？在工作區建立期間選擇 **手動設定**。

你的第一個機器人已開啟主動訊息：每天早上它會傳送簡報，白天則會找出它能幫忙的事，以建議的形式提出，由你接受或略過。請參閱[例行任務與觸發條件](/guide/routines#check-ins)。

使用 CLI：

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. 交給它真正的工作

試試一項需要用到它電腦的任務：

> 找出 GitHub 上星星數最多的五個 Rust 網頁框架，比較它們的最新版本，並把表格存成 `frameworks.md`。

開啟機器人的電腦，觀看它工作。當它想做有風險的事時，核准請求會出現在聊天中，也會以通知顯示。它做出來的東西，例如上面的表格、報告、圖片和網站，都會保存在[內容庫](/guide/library)中。

::: tip 運作正常嗎？
Casama 是開源的。如果它對你有幫助，在 [GitHub 上給顆星](https://github.com/casama-ai/casama)能幫助更多人找到它。
:::

## 後續步驟

- 連結你的工具：[應用程式與連線](/guide/connections)
- 設定排程：[例行任務與觸發條件](/guide/routines)
- 決定它可以自行做哪些事：[自主程度與核准](/guide/autonomy)
- 邀請你的團隊：[工作區與團隊](/guide/workspaces)
- 從 Slack、Teams、Telegram 等使用它：[聊天應用程式](/guide/chat-apps)
- 從你的程式開發工具使用它：[連結 AI 應用程式](/guide/mcp)
