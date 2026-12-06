# 安裝在你的電腦上

Casama 桌面 App 只要按一下，就能在你自己的電腦上執行伺服器。你不需要使用終端機。個人授權免費提供給一個人作個人用途；工作用途需要 [企業授權](/self-hosting/licenses)。

<ReelEmbed id="i3b" />

## 哪些 App 可以這樣做

| App | 在這台電腦上執行 |
| --- | --- |
| 從 [casama.ai/download](https://casama.ai/download) 下載的 Mac 版 | 是 |
| Windows 桌面 App | 是 |
| Linux 桌面 App | 是 |
| Mac App Store 版 | 否 |
| iPhone、iPad、Android、網頁版 | 否。它們會連到你的伺服器，請參閱 [在手機上使用你的伺服器](/self-hosting/remote-access) |

## 你需要準備

- **Docker**。Mac 或 Windows 上的 Docker Desktop（Windows 使用 WSL 2），或 Linux 上搭配 Compose v2 的 Docker。App 會協助你安裝。
- **約 10 GB 的可用磁碟空間**。第一次下載約 2.5 GB；加上解壓縮後的內容，映像檔約占 10 GB。機器人的檔案會隨時間占用更多空間。
- **8 GB 以上的記憶體**。每台執行中的電腦約需 2 GB。
- **一個 Casama 帳號**，用來取得你的免費個人授權。
- **一個模型**：你自己的供應商金鑰，或你自行執行的模型，例如 Ollama 中的模型。

## 開始設定

1. 開啟 App。在登入畫面上選擇 **在這台 Mac 上執行**（在 Windows 和 Linux 上為 **在這台電腦上執行**）。
2. **Docker**。App 會尋找 Docker。如果找不到，它會引導你前往安裝程式。Docker 執行後，設定就會繼續。
3. **伺服器**。App 會下載最新的自架版本、寫入設定和新的機密值、拉取映像檔，然後啟動伺服器。第一次啟動需要幾分鐘。
4. **授權**。用你的 Casama 帳號登入，取得免費的個人授權。如果你有企業金鑰，請改為輸入它。
5. **帳號與模型**。建立你在這台伺服器上使用的帳號，然後加入模型金鑰或本機模型網址。
6. **手機（選用）**。開啟 [Casama Link](/self-hosting/remote-access)，然後用手機掃描代碼。

伺服器只會在這台電腦上監聽。如果它需要的連接埠已被占用，App 會改選其他連接埠。

在 Linux 上，如果 Docker 有在執行但你的使用者無權使用，請執行 `sudo usermod -aG docker $USER`，然後登出再重新登入。

## 改從終端機執行

CLI 會安裝相同的版本：

```sh
casama selfhost install --local
```

每個步驟請參閱 [安裝在伺服器上](/self-hosting/server)。

## 保持最新版本

App 每天都會檢查是否有新版本。**更新** 會先備份、安裝新版本，若新版本無法正常啟動，則會退回舊版本。請參閱 [更新與還原](/self-hosting/updates)。

## 相關內容

- [自架](/self-hosting/)
- [授權](/self-hosting/licenses)
- [在手機上使用你的伺服器](/self-hosting/remote-access)
- [哪些資料會傳回](/self-hosting/what-goes-home)
- [疑難排解](/self-hosting/troubleshooting)
