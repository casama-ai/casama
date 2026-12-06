# 會議紀錄

Casama 不會派機器人加入你的通話。機器人會根據你的會議 App 已經做好的筆記，或你的行事曆，整理出摘要、決議和待辦事項，讓你之後可以找到。

## 連結筆記 App

連結會錄製或轉錄你會議的 App，再把它交給機器人。這些來自 [開放精選庫](https://gallery.casama.ai/#app)，一鍵即可連結：

| 應用程式 | 機器人能讀取的內容 |
| --- | --- |
| Fireflies | 會議逐字稿和摘要 |
| Granola | 會議筆記和逐字稿 |
| Circleback | 會議筆記和待辦事項 |
| Otter | 會議逐字稿和摘要 |
| Fathom | 錄音、筆記和摘要 |
| tl;dv | 錄音和筆記 |
| MeetGeek | 錄音和摘要 |
| Krisp | 會議筆記和逐字稿 |
| Plaud | 錄音、逐字稿和摘要 |

1. 開啟 **設定** → **整合服務**，選擇 **瀏覽** 分頁並搜尋你的 App。
2. 連結它，並選擇哪些機器人可以使用。請參閱 [應用程式與連線](/guide/connections)。

你也可以直接在聊天中請機器人連結它；它會顯示一個 **連線** 按鈕。

就算沒有筆記 App，機器人還是可以根據你的行事曆活動和你傳給它的筆記來工作。

## 每天傍晚整理當天的筆記

**會議紀錄** 例行任務點子會在每個平日下午 6 點幫你完成這件事：

- 它會從你已連結的筆記 App 收集當天的筆記，如果沒有，就從今天的行事曆活動和你傳給機器人的任何內容收集。
- 每場會議，它都會寫出三行摘要、決議，以及附負責人和日期的待辦事項。
- 它會在團隊資料夾 `shared/meetings/` 中為每場會議儲存一個 Markdown 檔案，並在回覆中附上連結。
- 它在傳送任何東西給任何人之前都會先問你。

設定方式：

1. 開啟機器人的聊天，開啟 **更多** 選單並點 **機器人個人資料**，再點 **例行任務**。
2. 點 **新增例行任務**，再點 **靈感點子** 下的 **會議紀錄**。
3. 視需要修改指令或時間，然後點 **建立**。

編輯、暫停和結束例行任務的方式，請參閱 [例行任務](/guide/routines)。

## 每場會議結束後立即處理

會議例行任務也可以在每場會議結束後的固定時間執行，例如「每次站立會議結束後 5 分鐘」，趁會議內容還新鮮時就把筆記準備好。

在 App 中，**會議** 例行任務是從會議開始時起算（最多開始後 **15 分鐘**）。若要從結束時起算，請透過 [API](/develop/api) 建立例行任務，並在它的行事曆觸發條件上加上 `anchor: "end"`：

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

傳送到 `POST /v1/routines`。`offset_minutes` 從結束時起算，所以 `5` 是會議結束後五分鐘。其他行事曆篩選條件的用法和 App 中一樣。請參閱 [會議觸發條件](/guide/routines#meeting-triggers)。

## 限制

- Casama 沒有會加入通話並錄音的會議機器人。這件事請用筆記 App。
- 從會議結束時起算只能透過 API 設定；App 目前還不提供。
- 筆記 App 的連線是依照各廠商的公開文件製作，尚未全部用真實帳號測試過。

## 相關內容

- [例行任務](/guide/routines)
- [應用程式與連線](/guide/connections)
- [電腦](/guide/computers)
- [內容庫](/guide/library)
