# 限制

Casama 中所有預設的限制、逾時、預算和上限，執行或通話達到上限時會發生什麼事，以及你是否可以變更。關於背景執行或聊天執行因達到限制而結束時會發生什麼事，請參閱[執行達到限制時](/guide/usage#when-a-run-hits-a-limit)；關於即時通話，請參閱[即時通話因限制而結束時](#when-a-live-call-ends-for-a-limit)。

## 執行、主動訊息與預算

| 限制 | 預設值 | 達到時 | 可以變更嗎？ | 詳細資訊 |
| --- | --- | --- | --- | --- |
| 每次執行的步驟數 | 依方案而定：免費版 40、Plus 60、Pro 100、Max 150；自行架設時為 100 | 機器人會說明進行到哪裡，執行會以 `max_steps_exceeded` 結束；點一下 **繼續** 即可接著進行 | 隨你的方案而定 | [用量](/guide/usage#other-limits-on-every-run) |
| 每則主動訊息的步驟數（簡報和查看） | 8（每次讀取應用程式另加 8,000 個字元） | 主動訊息會以 `max_steps_exceeded` 結束；過長的應用程式結果會被截斷 | 否（固定） | [例行任務](/guide/routines#check-ins) |
| 每次執行的時間 | 30 分鐘 | 執行會以 `wall_time_exceeded` 結束 | 否（固定） | [用量](/guide/usage#other-limits-on-every-run) |
| 機器人每次執行的預算 | $1 | 執行會以 `budget_exceeded` 結束 | 是（CLI、API，或由管理機器人的機器人設定） | [用量](/guide/usage#bot-budgets) |
| 機器人每日預算 | $10（UTC 日） | 進行中的執行會停止，新的執行會遭到拒絕（`daily_budget_exceeded`），直到 UTC 午夜為止 | 是（CLI、API，或由管理機器人的機器人設定） | [用量](/guide/usage#bot-budgets) |
| 每次執行的付費應用程式呼叫次數（伺服器的 Composio 帳號） | 40 次呼叫 | 後續的呼叫會停止，機器人會先詢問再繼續；你的下一則訊息會重新取得額度。大量工作會使用批次工具 | 否（固定） | [連線](/guide/connections#composio-and-pipedream) |
| 子 Agent 的預算與時間 | 上層剩餘預算的 20%（最少 $0.01）；預設 10 分鐘（最長 1 小時） | 子 Agent 會停止，並把狀態回報給上層 | 上層機器人可以要求較少的預算，或把時間設定為最長 1 小時 | [機器人協同合作](/guide/bots-together#subagents) |
| 平行子 Agent | 最多同時 5 個（共用剩餘預算的 40%） | 機器人會等這一批完成後再啟動更多 | 否（固定） | [機器人協同合作](/guide/bots-together#subagents) |
| 機器人之間的委派深度 | 3 層 | 更深層的委派，或繞回鏈中已有機器人的委派，都會被拒絕 | 否（固定） | [機器人協作](/guide/bots-together#hand-a-task-to-another-bot) |
| 迴圈防護 | 連續第 3 次相同的變更步驟會被擋下；連續 5 個步驟失敗會結束這次執行 | 執行以 `stuck_looping` 停止，說明已完成的部分並提供「繼續」 | 否（固定） | [自主程度](/guide/autonomy#the-loop-guard) |
| 等待核准或接管螢幕 | 24 小時 | 請求逾期，視為已拒絕或已略過 | 否（固定） | [自主程度](/guide/autonomy#approvals) |
| 已連線的 AI 應用程式（`ask_bot`）與外部 A2A Agent 的等待時間 | 10 分鐘 | 呼叫端會收到 `waiting_approval` 或逾時狀態 | 否（固定） | [MCP](/guide/mcp)、[機器人協作](/guide/bots-together) |
| 每個工作區同時進行的執行 | 5 個進行中的執行（每個 worker 20 個） | 多出的執行會排隊，等有空位再開始 | 自行架設：`RUN_WORKSPACE_CONCURRENCY`、`RUN_CONCURRENCY` | [設定](/self-hosting/configuration#models-and-ai-gateway) |

## 工具、程式碼 Agent 與電腦

| 限制 | 預設值 | 達到時 | 可以調整嗎？ | 詳細說明 |
| --- | --- | --- | --- | --- |
| Shell 指令逾時 | 10 分鐘（機器人最多可要求 1 小時） | 指令會被停止，並向這次執行回傳逾時錯誤 | 機器人每個指令最多可設定 3,600 秒 | [電腦](/guide/computers#limits) |
| 瀏覽器動作逾時 | 90 秒 | 步驟失敗並回報瀏覽器錯誤 | 否（固定） | [電腦](/guide/computers#the-browser-and-sign-ins) |
| 跨聊天等待瀏覽器鎖定 | 90 秒 | 第二個聊天或機器人會在沒有瀏覽器的情況下繼續，或告訴你它正在等待 | 否（固定） | [電腦](/guide/computers#the-browser-and-sign-ins) |
| 桌面動作逾時 | 60 秒 | 步驟失敗並回報桌面錯誤 | 否（固定） | [電腦](/guide/computers#limits) |
| 程式碼 Agent 執行 | 在電腦上 30 分鐘；雲端 60 分鐘 | Agent 程序或雲端任務會被停止 | 機器人或自訂 Agent 可設定 1–120 分鐘 | [程式碼 Agent](/guide/coding-agents#options-the-bot-can-set) |
| 程式碼工具輔助指令（install、git diff） | 2 分鐘 | 輔助步驟失敗並回報逾時錯誤 | 否（固定） | [程式碼 Agent](/guide/coding-agents#limits) |
| 電腦閒置休眠 | 5 分鐘未使用 | 儲存主資料夾，電腦停止運作 | 可以，每台電腦可設 5、15、30 或 60 分鐘 | [電腦](/guide/computers#sleep-and-wake) |
| 即時畫面自動暫停 | 5 分鐘沒有輸入，機器人也沒有在工作 | 詢問 **還在觀看嗎？**，接著暫停串流，讓電腦可以休眠 | 否（固定） | [電腦](/guide/computers#live-view) |
| 即時畫面交還控制權 | 15 分鐘沒有輸入 | 控制權會自動交還給機器人 | 否（固定） | [電腦](/guide/computers#take-control-and-hand-back) |
| 即時畫面重新連線 | 約 45 秒 | 改用螢幕截圖，並顯示 **重試** | 否（固定） | [電腦](/guide/computers#live-view) |
| 還原點 | 自動還原點間隔 10 分鐘；保留最近 20 個或 7 天 | 快速連續刪除時不會額外建立自動還原點；最舊的還原點會被刪除 | 機器人或你隨時都能手動儲存還原點 | [電腦](/guide/computers#restore-points) |
| 下載所有檔案的 zip | 1 GB（`~/workspace`） | 更大的資料夾無法一次壓縮下載 | 否（固定） | [電腦](/guide/computers#manage-a-computer) |
| 本機輔助程式的指令／問題逾時 | 等待你回答 10 分鐘 | 問題逾期，視為已拒絕 | 否（固定） | [你自己的電腦](/guide/companion) |

## 語音、即時通話與機器人來電

自行架設伺服器的擁有者可以在 **管理主控台 → 服務 → 通話限制** 中調整通話與來電限制（或使用 `GET`/`PUT /v1/admin/call-limits`）。

| 限制 | 預設值 | 達到時 | 可以調整嗎？ | 詳細說明 |
| --- | --- | --- | --- | --- |
| 靜默通話掛斷 | 60 秒沒有人說話 | App 掛斷（任務執行中或通話保留時會暫停計時） | 管理主控台：`silence_seconds`（20–900 秒） | [語音](/guide/voice#the-call-screen) |
| 最長即時通話 | 60 分鐘 | 機器人在結束前提醒你、道別，然後結束通話 | 管理主控台：`max_call_minutes`（5–240 分鐘） | [語音](/guide/voice#the-call-screen) |
| 達到上限前的提醒 | 在達到時長或花費上限前約 60 秒 | 機器人會在收尾前用一句簡短的話提醒你 | 管理主控台：`warning_seconds`（15–300 秒，最多為通話長度的一半） | [語音](/guide/voice#the-call-screen) |
| 中斷通話清理 | 60 秒沒有收到 App 的心跳訊號 | 伺服器結束通話並結算費用（`heartbeat_seconds` 15 秒，可設 5–60 秒） | 管理主控台：`abandoned_seconds`（60–900 秒） | [語音](/guide/voice#the-call-screen) |
| 每個工作區同時進行的計費即時通話 | 3 通進行中的通話 | 新通話會以 `429 too_many_calls` 被拒絕 | 否（固定） | [語音](/guide/voice) |
| 即時通話開始前的保留額度（Casama Cloud） | 至少 2 分鐘的額度 | 通話在接通前就被拒絕（`out_of_credits`） | 加購額度或升級方案 | [語音](/guide/voice) |
| 機器人來電逾時 | 45 秒 | 停止響鈴並傳送未接來電通知 | 否（固定） | [語音](/guide/voice#when-a-bot-calls-you) |
| 機器人每日來電上限 | 所有機器人合計每天 3 通 | 停止響鈴、傳送通知，並告訴機器人原因。沒有送達任何裝置的來電不算在內 | 管理主控台：`ring_daily_cap`（0–20；`0` 會停用來電） | [語音](/guide/voice#when-a-bot-calls-you) |
| 每個機器人的來電冷卻時間 | 兩次來電間隔 30 分鐘 | 同一個機器人要等一段時間才能再次來電，期間改傳通知。沒有送達任何裝置的來電不算在內 | 管理主控台：`ring_cooldown_minutes`（0–1440 分鐘） | [語音](/guide/voice#when-a-bot-calls-you) |
| 語音工具交接 | 約 12 秒 | 較久的工具會轉到聊天中進行，完成時機器人會告訴你 | 否（固定） | [語音](/guide/voice#the-call-screen) |
| 通話脈絡與角色設定 | 指令的前 1,500 個字元；最多 20 則先前對話（約 600 個 Token）；約 5 分鐘的即時滾動視窗 | 最舊的即時對話會被裁減（8,000 → 3,000 個 Token）；所有內容仍保存在聊天中 | 自行架設：`VOICE_CONTEXT_TRIGGER_TOKENS`、`VOICE_CONTEXT_TARGET_TOKENS` | [語音](/guide/voice#the-call-screen)、[設定](/self-hosting/configuration#advanced-settings) |
| 朗讀片段 | 4,000 個字元 | 較長的回覆只會朗讀到上限為止 | 否（固定） | [語音](/guide/voice) |

## 即時通話因達到限制而結束時

聊天和例行任務的執行會立即結束，並回報失敗代碼（見 [執行達到限制時](/guide/usage#when-a-run-hits-a-limit)）；即時通話則不同，它會試著好好收尾，不會在你話說到一半時突然中斷。

### 通話開始前

在 Casama Cloud（或任何會執行計費／配額的伺服器）上，開始通話前會先檢查剩餘空間，再開啟通話。如果已經達到某個限制，通話就不會開始：

- **額度不足**（`out_of_credits`）：工作區剩下的通話保留額度不到 2 分鐘；App 會開啟額度或付費方案頁面。
- **方案每日上限**（`cloud_daily_cap`）：Casama Cloud 工作區已達到每日模型／語音花費上限（於 UTC 午夜重設）。
- **工作區每月配額**（`quota_exceeded`）：自行架設的工作區已達到每月花費上限。
- **機器人每日預算**（`daily_budget_exceeded`）：機器人已用完當天（UTC）的每日預算。
- **進行中的通話過多**（`too_many_calls`）：工作區已有 3 通計費通話正在進行。

### 通話中

在經由中繼的通話中（Casama Cloud，或設定了 `LIVE_CALL_RELAY=on` 的自行架設伺服器），伺服器每 20 秒檢查一次剩餘時間與空間：

1. **提醒（約剩 60 秒）：** 機器人會收到提示，用一句簡短的話告訴你通話即將達到上限。
2. **道別並順利結束：** 達到上限時（或剩餘空間不到 20 秒），機器人會用 1–2 句簡短的話道別，說明原因，並提醒你已經開始的事情會在聊天中繼續。播放結束後（最多 30 秒），伺服器會順利結束通話（App 不會自動重新連線）、結算用量，並在聊天中貼出通話摘要卡片。

| 結束原因（`end_reason`） | 通話結束的原因 |
| --- | --- |
| `max_length` | 達到最長通話限制（預設 60 分鐘） |
| `credits` | 工作區的額度用完了 |
| `daily_cap` | Casama Cloud 方案達到每日花費上限（於 UTC 午夜重設） |
| `quota` | 工作區達到每月花費配額 |
| `bot_budget` | 機器人達到每日預算（於 UTC 午夜重設） |
| `silent` | 靜默通話閒置掛斷（60 秒沒有人說話，也沒有任務在執行），或中斷通話清理（60 秒沒有 App 心跳訊號） |
| `hung_up` | 你（或取代它的另一通通話）結束了通話 |

如果通話是用你自己的 Google AI 金鑰直接連到 Gemini（`LIVE_CALL_RELAY=off`），伺服器不在音訊路徑中，所以由 App 自己執行閒置靜默掛斷與最長通話收尾，而伺服器的中斷通話清理則會處理斷線的 App。

## 通知、工作區與 Casama Cloud 方案

| 限制 | 預設值 | 達到時 | 可以調整嗎？ | 詳細說明 |
| --- | --- | --- | --- | --- |
| 主動傳送的非緊急推播 | 每個機器人每天 5 則（依使用者時區；不含簡報） | 多出的一般推播會留在你的收件匣，等下一份晨間簡報 | 否（緊急推播與回覆不計入） | [注意力](/guide/attention#attention-rules-when-youre-busy) |
| 勿擾時段 | 22:00 到 07:00 | 非緊急推播與排定的主動訊息會等到勿擾時段結束 | 可以，在「設定」中或針對個別機器人 | [注意力](/guide/attention#set-quiet-hours) |
| 主動訊息占每日上限的比例（Casama Cloud） | 所有主動訊息合計 40% | 當天停止傳送主動訊息，為你自己的聊天保留空間 | 否（固定） | [例行任務](/guide/routines#check-ins) |
| 工作區邀請碼與連結 | 邀請碼：48 小時；電子郵件邀請：7 天；自訂連結：1、7、30 天或永不過期（可用 1、5、25 次或無限次） | 過期的邀請會被拒絕；10 分鐘內輸錯 10 次邀請會被鎖定 | 管理員可為自訂連結選擇期限與使用次數 | [工作區](/guide/workspaces#invite-people) |
| 每人可擁有的 Casama Cloud 工作區 | 最多擁有 5 個工作區 | 無法再建立工作區 | 否（固定） | [用量](/guide/usage#plans) |
| 邀請好友獎勵 | 最多 20 位獲得獎勵的好友（每位 $2 額度）；須在註冊後 7 天內輸入邀請碼 | 超過的邀請不會再獲得額度獎勵 | 否（固定） | [用量](/guide/usage#invite-friends) |
| 自行架設的工作區配額 | 未設定則無上限 | 超過每月花費後，會擋下新的機器人或執行（`quota_exceeded`） | 管理主控台 → **工作區** → **編輯配額** | [用量](/guide/usage#workspace-quotas) |
| 機器人電子郵件地址 | 每個工作區：免費版 1 個、Plus 2 個、Pro 5 個、Max 15 個；每年可申請的次數為該數量再加 3 | 無法再申請新的地址 | 升級，或釋出一個地址 | [機器人的電子郵件地址](/guide/bot-email) |
| 機器人寄出的郵件 | 每天：免費版 20 封、Plus 50 封、Pro 150 封、Max 300 封；寄給新對象：免費版不可，其餘依序為 10、30、100 封 | 當天停止寄送。刪除已寄出的郵件不會重設次數 | 否（固定） | [機器人的電子郵件地址](/guide/bot-email#writing-to-new-people) |
| 機器人信箱容量 | 每個地址：免費版 100 MB、Plus 500 MB、Pro 1 GB、Max 2 GB，包含每封郵件的原始檔及其附件 | 達到 90% 時會通知；容量滿了之後，新郵件會以「mailbox full」被拒收 | 刪除舊郵件，或升級方案 | [機器人的電子郵件地址](/guide/bot-email#limits) |
| 陌生寄件者郵件的保留期限 | 30 天 | 自動刪除 | 否（固定） | [機器人的電子郵件地址](/guide/bot-email) |
| 郵件原始檔（`.eml`） | 30 天 | 自動刪除；內文和附件會保留 | 否（固定） | [機器人的電子郵件地址](/guide/bot-email#storage-and-deleting-mail) |

### Casama Cloud 方案上限

| 方案 | 機器人 | 電腦（同時運作） | 電腦時數／月 | 每日模型與語音上限 | 成員 | 內容庫儲存空間 | Casama Link 伺服器 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **免費版** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | 無上限 | 5 (2) | 100 | $10 | 3（可另外付費加購） | 50 GB | 3 |
| **Max** | 無上限 | 10 (2) | 300 | $25 | 10（可另外付費加購） | 200 GB | 10 |

完整的方案規則、試用用量與主動訊息頻率上限，請參閱 [Casama Cloud 方案與額度](/guide/usage#casama-cloud-plans-and-credits)。

## 相關內容

- [用量、預算與方案](/guide/usage)
- [語音與通話](/guide/voice)
- [電腦](/guide/computers)
- [程式碼 Agent](/guide/coding-agents)
- [例行任務與觸發條件](/guide/routines)
- [自主程度與核准](/guide/autonomy)
- [自行架設設定](/self-hosting/configuration)
