# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link 會把你自行架設的 Casama 伺服器連接到 Casama Cloud 工作區。它以前稱為 Casama Connect，而其付費部分稱為 Cloud Connect。

它分為兩個部分。你可以擇一使用，也可以兩者都用。

| 部分 | 為你的伺服器提供什麼 | 費用 | 從哪裡開始 |
| --- | --- | --- | --- |
| **遠端存取** | 一個手機可以連到的 `https://….casama.link` 位址（不需要網域或開放連接埠）、掃描代碼登入，以及 App Store 和 Google Play 版應用程式中的通知 | 每個方案都免費。不在電腦旁時觀看即時影像需要 Plus 及以上方案。 | [在手機上使用你的伺服器](/self-hosting/remote-access) |
| **雲端電腦與額度** | 在 Casama Cloud 上執行的機器人電腦，以及以 Casama Cloud 額度支付的模型呼叫 | 向雲端工作區計費 | [雲端電腦與額度](/self-hosting/casama-link-cloud) |

Casama Link 需要 Casama Cloud 帳號。請參閱[註冊](/guide/getting-an-invite)。

無論使用哪一種，你的機器人、聊天、記憶和檔案都會留在你的伺服器上。Casama Cloud 會保留已連結伺服器的紀錄（名稱、位址和上次回報的時間），並傳遞你所使用的部分需要的資料：遠端存取的通知，以及付費部分的電腦指令和模型呼叫。

<ReelEmbed id="i2" />

## 我需要哪一個？

- **我的伺服器在我的 Mac 或 PC 上執行，我想從手機使用它**。遠端存取。執行 `casama selfhost remote on`，或在桌面應用程式的 **設定 → Casama Link** 下選擇 **在手機上使用**。
- **我的伺服器有自己的網域，但通知無法送達商店版應用程式**。只使用遠端存取的通知部分：`casama selfhost remote link`。請參閱[不使用位址進行連結](/self-hosting/remote-access#link-without-an-address)。
- **我不想自己架設機器人電腦或管理模型金鑰**。雲端電腦與額度。
- **我的伺服器所在的機器無法執行機器人電腦**。雲端電腦讓它的機器人有地方可以執行。請參閱[雲端電腦與額度](/self-hosting/casama-link-cloud)。

## 金鑰

每台已連結的伺服器都在 `CASAMA_CLOUD_KEY` 中保存一把金鑰（`kcc_…`）。金鑰能做什麼，取決於它的建立方式：

| 建立方式 | 可以做的事 | 是否花費額度 |
| --- | --- | --- |
| 連結（`casama selfhost remote on` 或 `remote link`，或桌面應用程式） | 保有位址、傳送通知 | 否 |
| Casama Cloud「帳單」畫面中的 **新增 Casama Link 金鑰** | 雲端電腦、模型額度 | 是 |
| API（`POST /v1/orgs/{id}/link/keys` 搭配 `scopes`） | 四者的任意組合 | 若包含電腦或模型則會 |

工作區擁有者和管理員可以在 Casama Cloud 的 **設定 → 帳單** 中，於 **依伺服器計費、Casama Link 伺服器與金鑰** 查看已連結的伺服器和金鑰。撤銷金鑰會讓該伺服器立即無法使用它，並移除其位址（如果有的話）。

## 相關內容

- [在手機上使用你的伺服器](/self-hosting/remote-access)
- [雲端電腦與額度](/self-hosting/casama-link-cloud)
- [自行架設](/self-hosting/)
- [用量、預算與方案](/guide/usage)
- [隱私權與安全性](/guide/privacy)
