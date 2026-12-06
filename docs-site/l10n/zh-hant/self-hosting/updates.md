# 更新與還原

新的自架版本會隨 Casama Cloud 的伺服器更新一起推出，讓自架伺服器能執行與 Cloud 相同的內容。每個版本都會以摘要值固定所有映像檔。

## 在桌面 App 中

App 每天都會檢查是否有新版本。有新版本時，請選擇 **更新**。它會：

1. 備份伺服器。
2. 拉取新的映像檔。
3. 套用資料庫遷移並啟動新版本。
4. 等待伺服器回報健康狀態正常。

如果健康檢查失敗，App 會退回你之前執行的映像檔。

## 在伺服器上

```sh
casama selfhost update
```

它的流程相同：備份、拉取、遷移、啟動、健康檢查，若檢查失敗則退回先前的映像檔。你在 `.env` 中的設定和你的資料都會保留。

如果你是手動安裝且沒有使用 CLI，請先備份，然後將較新的版本解壓縮到安裝資料夾上，再執行一次 `./install.sh`。它會保留 `.env`。這種方式不會自動退回舊版本。

執行在重新啟動後仍會保留。等待核准、金鑰或接手的執行會繼續進行，等待的時間不計入執行的時間上限。

## 更新之後

- 用 `casama selfhost status` 和管理主控台檢查伺服器。
- 電腦會在下次睡眠並喚醒或重新啟動時，連同它們的檔案和登入狀態一起套用新的電腦映像檔。

## 如果更新已還原

你的伺服器會再次執行先前的版本。還原只會放回先前的映像檔，不會還原資料庫：更新已經做出的資料庫變更會保留。如果先前的版本無法在這些變更上啟動，請還原更新前所做的備份（見下方）。閱讀紀錄，修正其中回報的問題，然後再試一次：

```sh
casama selfhost logs migrate api worker
```

更新前所做的備份會保留在磁碟上。若也要放回資料，請參閱 [還原](/self-hosting/operations#restore)。

## 版本

版本的格式類似 `2026.11.26-c20edba`：建置日期和建置時所用的 commit。安裝資料夾中的 `images.env` 會以 `CASAMA_ENGINE_VERSION` 記錄你執行的版本。最新版本列在 `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`。

## 相關內容

- [維運](/self-hosting/operations)
- [授權](/self-hosting/licenses)
- [疑難排解](/self-hosting/troubleshooting)
