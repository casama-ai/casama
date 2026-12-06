# 程式碼 Agent

機器人可以把程式設計任務交給專門的程式碼 Agent（Claude Code、Codex、Cursor、Pi、T3 Code、Kimi Code，或[你自己新增的 Agent](#add-your-own-agent)），並回報摘要、變更的檔案，若是雲端 Agent 還會附上 pull request 連結。當任務是真正的軟體開發工作（例如修正整個儲存庫中的錯誤），而且你希望由程式碼 Agent 而不是機器人的一般工具來處理時，就可以使用這項功能。

## Agent 在哪裡執行

你可以在向機器人提出要求時指定位置（「用我電腦上的 Claude Code 來……」）。共有三個位置。這與 **執行位置** 無關，但如果選擇了 **僅限機器人的電腦**，就不會使用你電腦上的程式碼 Agent（請參閱[機器人在哪裡工作](/guide/companion#where-a-bot-works)）：

| 位置 | 使用的環境 | 金鑰與登入 | Agent |
| --- | --- | --- | --- |
| 你的電腦 | 透過[桌面應用程式](/guide/companion)使用你自己的機器 | 你自己的登入資訊；不傳遞任何金鑰 | Claude Code、Codex、Cursor、Pi、T3 Code、Kimi Code、你自己的 Agent |
| 機器人的電腦 | 機器人的沙箱[電腦](/guide/computers) | 來自指定名稱機密資訊的 API 金鑰 | Claude Code、Codex、Cursor |
| 雲端 | Cursor 的雲端 Agent，在 GitHub 儲存庫上工作 | `CURSOR_API_KEY` 機密資訊 | Cursor |

## 在你的電腦上使用程式碼 Agent

Agent 會以你自己的登入身分在你的共享資料夾中工作，螢幕上的浮動列會顯示它正在工作。

1. 在你的電腦上安裝該 Agent 的命令列工具並登入：`claude`、`codex`、`cursor-agent`、`pi`、T3 Code 的 `t3` 或 `kimi`。
2. 在桌面應用程式中開啟 **設定 → 進階 → 讓機器人使用這台電腦**，在 **允許使用的機器人** 下允許該機器人，並在 **共享資料夾** 下分享專案資料夾。
3. 在 **程式碼 Agent** 下，確認你的 Agent 已列出。如果你看到「程式碼 Agent 以指令形式執行，因此需要開啟執行指令。」，請點一下 **開啟**。
4. 如果 Agent 旁邊有 **允許**，請點一下。請參閱[新的 Agent 需要允許一次](#new-agents-need-one-allow)。
5. 向機器人提出要求，例如：「用我電腦上的 Claude Code 修正 `~/code/app` 中失敗的測試。」

應用程式會在你的 `PATH` 和常見的安裝資料夾中尋找 Agent，例如 `/opt/homebrew/bin`、`/usr/local/bin`、`~/.local/bin` 和 `~/.npm-global/bin`。

### T3 Code

T3 Code 會在 T3 Code 應用程式中以新的討論串執行任務，讓你可以在那裡觀看並介入。機器人工作時，請保持 T3 Code 開啟。任務會使用 T3 Code 中該專案的預設模型和權限。請在要求中指明資料夾：如果它還不屬於某個 T3 Code 專案，就會被新增為專案。如果 T3 Code 停下來問問題，機器人會告訴你，你再到該討論串中回答。

### Kimi Code

Kimi Code 以 `kimi -p <task> --output-format stream-json` 搭配你自己的 Kimi 登入執行，僅限在你的電腦上。它會像 Cursor 和 Pi 一樣不經詢問就編輯檔案和執行指令，所以限制它的是你的共享資料夾和 **執行指令** 權限。它在每台電腦上都需要允許一次。

### 新的 Agent 需要允許一次

Casama 的程式碼 Agent 清單來自其已簽署的精選庫（[格式](/develop/gallery-format#coding-agents)），所以新的 Agent 可以在不更新應用程式的情況下出現。只要開啟 **執行指令**，Claude Code、Codex、Cursor、Pi 和 T3 Code 就能執行。其他任何 Agent（例如 Kimi Code）在機器人可以於某台電腦上使用之前，還需要在該電腦上 **允許** 一次：開啟 **程式碼 Agent**，然後點一下它旁邊的 **允許**。在那之前，要求使用它的機器人會被告知請你點一下「允許」。

## 新增你自己的 Agent

如果你使用的程式碼 Agent 不在 Casama 的清單中，請在 **程式碼 Agent → 自行新增** 下新增：

| 欄位 | 要填入的內容 |
| --- | --- |
| 名稱 | 你和機器人對它的稱呼，例如「Aider」。 |
| 指令名稱 | 程式名稱，例如 `aider`。只填名稱，絕不要填路徑。 |
| 指令 | 完整的指令，在任務內容所在位置填入 `{task}`，例如 `aider --message {task} --yes`。Casama 會自動為任務加上引號。其中的每個指令都必須以指令名稱開頭。你也可以使用 `{folder}`，當 Agent 將回覆寫入檔案時，也可以使用 `{result_file}`。 |
| 讀取回覆的方式 | 輸出的結尾；含有 `result` 欄位的一行 JSON；JSON 串流；你指定的 JSON 欄位；或寫入檔案。 |
| 時間上限 | 1 到 120 分鐘。預設為 30 分鐘。 |

儲存之前點一下 **測試**。它會請 Agent 在這台電腦上只回覆「pong」這個字，並顯示它輸出的內容，讓你確認指令和讀取回覆的設定都正常。

你自己的 Agent 會加上 **你的設定** 標籤。它們：

- 只會在你新增它們的電腦上執行，而且只為你執行；
- 工作區中的其他任何人（包括管理員）都無法查看或變更；
- 不需要允許（因為是你新增的），但仍需要開啟 **執行指令**。

## 在機器人的電腦上使用程式碼 Agent

第一次使用時，機器人會在它的電腦上安裝該 Agent 的命令列工具。它只會把 API 金鑰傳給那一個指令，而且金鑰會像所有機密資訊一樣從輸出中遮蔽。

1. 開啟 **設定 → 進階 → 機密資料**，新增一個機器人可以使用、以該 Agent 命名的機密資訊：

   | Agent | 機密資訊名稱 |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. 向機器人提出要求，例如：「複製 `https://github.com/example/app`，然後讓 Codex 為註冊表單加上輸入驗證。」

如果缺少機密資訊，機器人會被告知要新增哪一個。

## 使用 Cursor 雲端 Agent

Cursor 的雲端 Agent 會在 Cursor 的雲端中處理 GitHub 儲存庫，並可以在完成時開啟 pull request。

1. 在 **設定 → 進階 → 機密資料** 中新增一個名為 `CURSOR_API_KEY` 的機密資訊。
2. 向機器人提出要求並附上儲存庫 URL，例如：「請 Cursor 雲端 Agent 修正 `https://github.com/example/app` 中的 issue 42，並開啟 pull request。」

## 你會得到什麼

Agent 工作時，它的輸出會即時串流到該次執行的時間軸中。完成後，機器人會取得：

- Agent 的摘要（如果它有回報最終結果則使用該結果，否則使用其輸出的結尾），
- 從 `git diff --stat` 取得、自它開始以來變更的檔案，包括它已提交的內容，
- 它建立但未提交的新檔案，
- 它工作的分支（如果有指定），
- 若是雲端 Agent，則還有 pull request 連結。

取消執行會停止 Agent，包括雲端 Agent。在電腦上，Agent 的程序會被終止，所以在你停止執行後它不會繼續工作。

## 機器人可以設定的選項

| 選項 | 意義 |
| --- | --- |
| 資料夾 | 專案資料夾。在你的電腦上，它必須位於共享資料夾內。 |
| 分支 | 要工作的分支。既有的分支會直接簽出；不存在的分支則會建立。若是在你電腦上的 Codex，它的變更會代為提交到這個分支上。 |
| 儲存庫 | 僅限雲端：GitHub 儲存庫 URL。雲端 Agent 必須提供。 |
| 開啟 pull request | 僅限雲端：完成時開啟 pull request。 |
| 逾時 | 1 到 120 分鐘。在電腦上預設為 30 分鐘，在雲端預設為 60 分鐘。 |

## 核准與安全

交辦程式設計任務屬於中風險動作，可能開啟 pull request 時則屬於高風險，所以會遵循你機器人的[自主程度](/guide/autonomy)和核准設定。

每個 Agent 可以自行做多少事，取決於它在哪裡執行：

- 在你的電腦上，Claude Code 以 `--permission-mode acceptEdits` 執行並開啟它自己的沙箱，所以它可以不經詢問就編輯檔案和執行指令（測試、git），同時沙箱會把它的寫入限制在專案資料夾內。Codex 以 `--sandbox workspace-write` 執行，效果相同，只是它會讓 `.git` 保持唯讀，所以 Codex 無法提交。指定了分支時，Casama 會在 Codex 完成後把它的變更提交到該分支上，而且只包含 Codex 變更的檔案；在它開始之前你已經變更的檔案則保持原樣。Cursor 以 `--force` 執行，Pi 則照原樣執行：兩者都不會把指令限制在專案內，所以它們可以用你使用者帳號的權限執行任何指令。你的共享資料夾和桌面應用程式的 **執行指令** 權限仍然適用，而且在你電腦上的高風險動作一律會詢問。
- 在機器人的電腦上，Claude Code 以 `--dangerously-skip-permissions` 執行，Codex 則以 `--dangerously-bypass-approvals-and-sandbox` 執行，因為該電腦本身就是沙箱。

## 限制

- 程式碼 Agent 周邊的設定和 git 輔助指令（例如安裝它的 CLI 或檢查 `git diff`）會在 2 分鐘後逾時。程式碼 Agent 本身的執行則使用上述 1–120 分鐘的逾時設定（在電腦上預設 30 分鐘，在雲端預設 60 分鐘）。
- Pi、T3 Code、Kimi Code 和你自己的 Agent 只能在你的電腦上以你自己的登入身分執行。目前還無法在機器人的電腦上設定它們。
- Gemini CLI、OpenCode 和 Cline 目前尚未列出：它們還沒有通過實際執行的測試。
- 雲端 Agent 僅支援 Cursor。其他 Agent 在發佈可啟動任務的 API 後即可加入。
- 機器人電腦上的 Codex 需要 `OPENAI_API_KEY`；目前還不支援在那裡以 ChatGPT 方案登入。
- 只有雲端 Agent 會開啟 pull request。在電腦上，Agent 會在分支上工作，再由你或機器人推送。
- Cursor 雲端 Agent 的支援是根據 Cursor 的公開文件開發，並已在模擬服務上測試，但尚未在 Cursor 本身上測試。

## 相關內容

- [你自己的電腦](/guide/companion)
- [電腦](/guide/computers)
- [自主程度與核准](/guide/autonomy)
- [專案與工單看板](/guide/projects)
- [限制](/guide/limits)
