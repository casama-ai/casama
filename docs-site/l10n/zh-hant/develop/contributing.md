# 為 Casama 做出貢獻

Casama 是開源軟體，歡迎各種錯誤回報、文件修正、測試和新功能。本頁說明如何讓開發環境跑起來、如何執行檢查，以及變更如何被採納。若想了解程式碼的全貌，請先閱讀 [Casama 的架構](/develop/architecture)。

- 發現錯誤了嗎？請 [開立 issue](https://github.com/casama-ai/casama/issues/new/choose)，並附上重現步驟。
- 打算做大型變更嗎？請先發起 [討論](https://github.com/casama-ai/casama/discussions)，在動手撰寫前先就做法取得共識。
- 發現安全性問題嗎？請不要開立 issue，而是依照 [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md) 處理。
- 想從小事做起？找找 [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue)，並說一聲你要接手。

## 存放庫裡有什麼

[`casama-ai/casama`](https://github.com/casama-ai/casama) 存放 Casama 的開源部分：App（`client/`，包含 Apple Watch 和 Wear OS App）、瀏覽器擴充功能（`apps/extension`）、`computerd`、CLI 和 SDK（`dart/`、`packages/client`）、MCP 伺服器和外掛程式檢查工具、API 結構描述（`packages/contracts`）、安全規則（`packages/safety`）、機器人的電腦映像檔和網路防護（`infra/`）、在 Casama 上開發的工具包，以及這份文件。[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) 列出了每個資料夾。

Casama Engine（Casama Cloud 背後的 API、worker、Agent 和資料庫）不是開源軟體，也不在存放庫中，所以無法透過 pull request 修改它。有需要請在 issue 中告訴我們。App 和 CLI 會連接 Casama Cloud 執行。

## 你需要的工具

| 工具    | 版本                                  | 用途                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 或更新版本（請參閱 `.nvmrc`）               | TypeScript 套件和擴充功能  |
| pnpm    | 12（`package.json` 中的 `packageManager`）  | JavaScript 相依套件                    |
| Dart    | 3（穩定版）                               | CLI、SDK 和 `computerd`              |
| Flutter | 3.50                                     | App                                   |

在 macOS 上：`brew install node pnpm`，再安裝 Flutter。在 Ubuntu 和 Debian 上：`npm install -g pnpm@12`（或 `corepack enable`），再安裝 Flutter。若要建置 Linux 桌面 App，還需安裝其建置套件：

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` 是選用的：沒有它的話，從 Linux App 分享螢幕時不會有系統音訊。

接著複製存放庫並安裝 JavaScript 相依套件：

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## 執行 App

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

若你偏好，也可以用 `-d linux`、`-d chrome`、iOS 模擬器或 Android 模擬器取代 `macos`。App 所需的其他一切都從 API 取得，所以 API 位址是唯一的設定。用你的 Casama 帳號登入。官方商店版本由 Stackwares 建置。

### 地圖卡片

機器人在聊天中繪製的地圖，會依序從四個來源之一載入圖磚：Google Map Tiles、MapTiler、HERE，最後是 OpenStreetMap。沒有金鑰的來源會被略過。當某個來源失敗（被拒絕、受速率限制、離線）時，該 App 工作階段中之後的所有地圖都會改用下一個來源。

建置 App 時傳入金鑰，可以用 `--dart-define`，或用交給 `--dart-define-from-file` 的檔案：

| 設定 | 來源 |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

沒有金鑰時，地圖會使用 OpenStreetMap 的公開圖磚。請為 Google 金鑰設定每日配額，讓超出的流量被拒絕並改用下一個來源，而不是被收費。HERE 有警示但沒有硬性的花費上限，所以除非你會留意用量，否則請把它的金鑰留空。

## 執行 CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

所有指令請參閱 [CLI](/develop/cli)。

## 執行文件網站

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## 執行檢查

推送前，請執行與你的變更相關的檢查。存放庫的 CI 會在每個 pull request 上執行全部檢查。

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

若只針對一個套件，請使用其名稱：`pnpm --filter @casama/safety test`。若只針對一個 App 測試檔案：`(cd client && flutter test test/<file>_test.dart)`。

- **沒有任何測試會呼叫真正的模型或 Casama Cloud。** App 測試會針對模擬的後端執行，而 CLI 的端對端測試除非 `CASAMA_E2E_API` 指向某台伺服器，否則會略過。
- **在 Windows 上，第一次 `flutter test` 要花好幾分鐘。** 每當 `PATH` 改變，Flutter 的原生建置 hook（sqlite3、flutter_soloud、cnativeapi 等）就會重新建置，所以在 PowerShell、Git Bash 和其他終端機之間切換，每次會多花約 2.5 分鐘。此外，第一次編譯時會在「loading」停留 2 到 3 分鐘，因為 Windows Defender 正在掃描套件快取。之後每個測試檔案約需 15 秒。若要加快速度，請固定從同一種 shell 執行測試，並為 checkout、`%LOCALAPPDATA%\Pub\Cache` 和 Flutter SDK 加入 Defender 排除項目（需要系統管理員），或將它們放在 Dev Drive 上。
- **在 Windows 上建置 Android：** JDK、SDK、模擬器和發行工具的設定方式請見 [在 Windows 上建置 Android](./android-windows.md)。

## 每項變更都要遵守的規則

1. **只修改開放的資料夾。** 請修改 `LICENSING.md` 中列出的資料夾。根目錄的 `package.json`、`pnpm-workspace.yaml`、`pnpm-lock.yaml` 和其他根目錄設定檔由同步程序寫入；如果你的變更需要修改其中某個檔案，請在 pull request 中說明。
2. **先改 contracts。** 在 `packages/contracts` 中變更路由和結構描述，執行 `pnpm gen`，並 commit 它產生的內容。絕不要手動編輯自動產生的 Dart 用戶端（`dart/casama_api`）。
3. 程式碼、紀錄、測試資料或測試輸出中**不得有機密**。
4. **每項變更都要附測試。** 如果測試失敗，請修正原因，不要略過測試。
5. **App 中的文字** 放在 `client/lib/l10n/app_en.arb`。
6. **新的相依套件** 要使用最新的相容版本，且須與該資料夾的授權相容。升級請放在獨立的 commit 中。
7. **文件要隨著它描述的行為一起更新。** 使用者文件位於 `docs-site/`。
8. **只格式化你動到的部分。** 對你修改過的 TypeScript 執行 `npx biome check --write <files>`，對你新建的 Dart 檔案執行 `dart format <files>`。現有的 App 程式碼並未依照 `dart format` 的寬度排版，所以請手動編輯現有的 Dart 檔案。不要重新格式化整個資料夾。

## 提交變更

1. Fork 存放庫，並從 `main` 建立分支。
2. 以小而專注的 commit 進行變更，並附上測試。
3. 為每個 commit 簽署：

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   這會加上一行 `Signed-off-by`，證明你遵守 [Developer Certificate of Origin](https://developercertificate.org/)：這個變更是你寫的，或你有權提交它。
4. 在 `casama-ai/casama` 上開立 pull request，並填寫範本：變更了什麼、為什麼，以及你如何測試。
5. 在你的第一個 pull request 中留言，簽署一次性的 [貢獻者授權協議](https://github.com/casama-ai/casama/blob/main/CLA.md)：「I have read the Casama CLA (CLA.md) and I agree to it.」

維護者會審查它，通常在幾天內。小型 pull request 審查得最快。

**我們採納後會發生什麼：** 公開存放庫是 Casama 私有存放庫的副本，每次以一個同步 commit 更新。維護者會將你的 pull request 複製到私有存放庫，並將你列為共同作者，再在那裡執行完整檢查。接著你的變更會出現在下一個同步 commit 中，我們會附上該 commit 的連結並關閉你的 pull request。所以 pull request 會顯示為已關閉而非已合併，但變更和你的貢獻署名都會進入存放庫。

## 授權

App、`computerd` 和安全規則（機器人何時必須先詢問、在網站上絕不能做什麼、工作區中誰可以做什麼、勿擾時段，以及機密如何隱藏的規則）、機器人的電腦映像檔和網路防護採用 AGPL-3.0 授權。SDK、CLI、MCP 伺服器、外掛程式工具包、範例和這份文件採用 Apache-2.0 授權，所以你在 Casama 上打造的東西可以使用任何授權。Casama Cloud 執行於 Casama Engine 之上，而它不是開源軟體。你的貢獻會以你所修改資料夾的授權發布，且每項貢獻都需要簽署一次性的 [貢獻者授權協議](https://github.com/casama-ai/casama/blob/main/CLA.md)。詳情請見 [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)，而 [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) 說明了分支專案如何使用 Casama 名稱。
