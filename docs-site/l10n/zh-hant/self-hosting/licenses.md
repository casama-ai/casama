# 授權

自架的 Casama 伺服器需要授權金鑰才能執行。授權分為三種。

| | 個人版 | 試用版 | 企業版 |
| --- | --- | --- | --- |
| **適用對象** | 單人的個人用途，安裝於你自己的電腦或伺服器 | 為企業評估 Casama | 工作與公司 |
| **價格** | 免費 | 免費 | 每位活躍使用者每月 $29，或按年計費每月 $24。[聯絡我們](mailto:partners@casama.ai) |
| **取得方式** | 用你的 Casama 帳號登入 | 在 [casama.ai/self-hosted](https://casama.ai/self-hosted) 申請；金鑰會以電子郵件寄送 | 寫信至 [partners@casama.ai](mailto:partners@casama.ai)；金鑰會以電子郵件寄送 |
| **有效期** | 30 天，會自動在線上續期 | 30 天 | 依雙方約定 |
| **人數** | 一位成員 | 由金鑰決定 | 活躍使用者數上限為席位數 |

## 個人版

個人授權是免費的。它適用於一個人的個人用途，不適用於工作或企業。它涵蓋你自己的電腦或你自己的伺服器。

它包含 Casama Cloud Pro 使用者擁有的功能，但不含 Casama Cloud 的模型：一位成員、你的機器能執行多少機器人就有多少、你自己的供應商金鑰和與 OpenAI 相容的端點（包括本機端點），以及一個 [Casama Link](/self-hosting/remote-access) 網址。

工作區共用、單一登入和稽核匯出需要企業授權。邀請第二個人時，系統會要求企業授權。

**取得方式**：當伺服器提示時，用你的 Casama 帳號登入。在桌面 App 中，這是設定流程的其中一步。在伺服器上，請使用連到它的 Casama App，或執行 `casama selfhost license personal`。如果你還沒有 Casama 帳號，可以在同一步建立：申請個人授權會讓你的電子郵件地址略過邀請名單。

## 企業版

企業需要為每位活躍使用者購買付費授權：每位活躍使用者每月 $29，或按年計費每月 $24。活躍使用者是指當月曾使用該伺服器的成員。請寫信至 [partners@casama.ai](mailto:partners@casama.ai)。年度授權可以加入單一登入、稽核紀錄轉送和離線金鑰。

### 先試用看看

在 [casama.ai/self-hosted](https://casama.ai/self-hosted) 輸入你的電子郵件地址，我們就會寄給你一把 30 天的試用金鑰。金鑰會在第一次續期時與你的伺服器綁定。

### 席位

企業授權依活躍使用者計算。所有席位都被占用時，新增成員會以 `license_seats` 失敗，直到你取得更多席位或移除某人為止。

### 離線金鑰

離線金鑰屬於年度授權的一部分，不會在線上續期。輸入方式與其他金鑰相同。請在到期前申請新的金鑰。

## 輸入金鑰

擇一進行：

- 開啟連到你伺服器的 Casama App，選擇輸入企業金鑰。
- 在伺服器上執行 `casama selfhost license`。
- 將它以 `CASAMA_LICENSE_KEY` 放入 `.env`，然後執行 `casama selfhost up`。

伺服器還沒有授權時，任何能連到它的人都可以輸入第一把金鑰。之後，只有執行個體擁有者能變更它。你在 App 中或用 CLI 設定的金鑰會存在資料庫中，若較新則優先於 `.env` 中的金鑰。

## 續期

個人和試用金鑰的效期為 30 天。從第 20 天起，伺服器會在背景向 `api.casama.ai` 續期。它偶爾需要對外的 HTTPS 連線。續期只會傳送 [哪些資料會傳回](/self-hosting/what-goes-home) 中列出的內容。

## 授權到期時

你的資料永遠不會被鎖住。登入、讀取、匯出和備份都能繼續運作。

| 時間 | 會發生什麼事 |
| --- | --- |
| 到期之前 | 一切正常運作 |
| 到期後 14 天內（寬限期） | 一切正常運作，並有橫幅說明如何續期 |
| 寬限期過後 | 新的機器人執行會以 `license_expired` 停止。讀取、匯出和備份仍能繼續運作 |

續期或輸入新金鑰後，機器人就能再次運作。

## 搬到新電腦

每個帳號可取得一份個人授權。若要搬移，請在新的電腦或伺服器上安裝 Casama，並用同一個 Casama 帳號登入。授權會轉移到那裡，舊伺服器則會停止續期。舊伺服器的金鑰會持續到到期為止，之後適用寬限期。

若要帶走你的資料，請 [備份](/self-hosting/operations#back-up-your-server) 舊伺服器，並在新伺服器上還原。

## 查看你的授權

App 會顯示授權狀態。`casama selfhost license` 會在終端機中顯示。伺服器也會在不需登入的情況下回應：

```sh
curl https://casama.example.com/v1/selfhost/status
```

它會傳回狀態（`setup`、`active`、`grace` 或 `expired`）、版本類型、金鑰到期時間、寬限期結束時間、成員數和席位數，以及引擎版本。

## 條款

授權不允許移除或規避授權檢查、共用金鑰，或將引擎作為代管服務提供給他人。完整條款隨授權提供，而 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) 列出了哪些部分是開放原始碼。

## 相關內容

- [自架](/self-hosting/)
- [更新與還原](/self-hosting/updates)
- [哪些資料會傳回](/self-hosting/what-goes-home)
