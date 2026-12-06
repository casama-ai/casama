# 用 AI Agent 開發

如果你用 Claude Code、Codex 或 Cursor 這類程式設計 Agent 在 Casama 上開發，把下面這些交給它，它就能根據真正的文件和 API 回答，而不是用猜的。每個選項都免費，也不需要 Casama 帳號。

| 項目 | 讓你的 Agent 獲得 | 設定方式 |
| --- | --- | --- |
| [Agent 工具包](#the-agent-kit) | 外掛程式、API、A2A、機器人範本、精選庫和 Casama 存放庫的技能，再加上文件伺服器 | 在 Claude Code 中執行一個指令 |
| [文件伺服器（MCP）](#the-docs-server) | 搜尋文件、閱讀任何頁面、查詢任何 API 操作 | 一個網址 |
| [Markdown 格式的文件](#docs-as-markdown) | `llms.txt`、每個頁面的 Markdown 副本、OpenAPI 文件 | 不需要 |
| [精選庫](#check-the-gallery-first) | 開發前可直接重複使用的現成技能、應用程式、例行任務、機器人、外掛程式和風格 | `gallery_search`，或純 JSON |
| [入門專案](#starter-projects) | 可作為起點的外掛程式、技能、機器人或例行任務，附有 `AGENTS.md` | `casama init` |
| [外掛程式檢查工具](#check-a-plugin) | 與 Casama 安裝時執行的相同檢查 | `npx @casama/plugin-check` |
| [TypeScript 用戶端](/develop/typescript) | 每條 API 路由都有型別化的呼叫 | `npm i @casama/client` |

## Agent 工具包

Agent 工具包是一組技能（每種工作一個），再加上文件伺服器。每個技能都載有該工作確切的格式、限制和步驟，Agent 只在任務需要時才載入。

| 技能 | 用途 |
| --- | --- |
| `casama-overview` | Casama 是什麼、它的概念、文件在哪裡，以及接下來該載入哪個技能 |
| `casama-plugin` | 撰寫、檢查和發布 [外掛程式](/develop/plugins) |
| `casama-api` | 呼叫 [HTTP API](/develop/api)：登入、與機器人聊天、追蹤執行、核准、[Webhook](/develop/webhooks)、SDK 和 CLI |
| `casama-a2a` | 透過 [A2A](/develop/a2a) 發布機器人，或呼叫外部 Agent |
| `casama-bot-template` | [機器人範本](/develop/bot-templates)，以及 [以檔案形式管理例行任務和技能](/develop/workspace-files) |
| `casama-gallery` | 將應用程式、技能、初始機器人、例行任務點子、外掛程式和主題加入 [精選庫](https://gallery.casama.ai) |
| `casama-sites` | 將頁面發布為擁有獨立位址的 [網站](/guide/sites-and-domains)、連接網域、讀取 DNS 紀錄和狀態 |
| `casama-contribute` | 修改 Casama 本身。另請參閱 [為 Casama 做出貢獻](/develop/contributing)。 |

**Claude Code：**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex、Cursor 和其他工具：** 把 [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) 中的資料夾複製到你的工具讀取技能的位置（Codex 為 `~/.codex/skills`），再加入下方的文件伺服器。

**Casama 機器人：** 這個工具包本身也是 Casama 外掛程式。在機器人設定的 **外掛程式** 下，貼上 `https://github.com/casama-ai/casama/tree/main/agent-kit`。

## 文件伺服器

`https://api.casama.ai/mcp/docs` 是提供文件工具的 MCP 伺服器（Streamable HTTP）。不需要登入，也看不到任何帳號。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor（`~/.cursor/mcp.json`）和其他使用 JSON 設定的工具：

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| 工具 | 功能 |
| --- | --- |
| `search_docs` | 以關鍵字搜尋文件，傳回最相符的段落 |
| `read_doc` | 以 Markdown 格式傳回一個頁面，或其中一個段落 |
| `list_doc_pages` | 所有頁面，附上標題和位址 |
| `get_api_operation` | 依 operationId（`sendMessage`）、`METHOD /path`（`POST /v1/routines`）或關鍵字尋找 API 操作，並以型別顯示其參數、請求內容和回應 |

本機伺服器 `npx -y @casama/mcp` 擁有相同的工具，另外還有 `check_plugin` 和 `gallery_search`，登入後還能使用操作你機器人的工具。加上 `--docs-only` 即可不登入執行。請參閱 [連接 AI 應用程式](/guide/mcp#docs-tools-for-building-on-casama)。

自行架設的伺服器也會在 `/mcp/docs` 回應，內容來自隨附的文件。

## Markdown 格式的文件

| 位址 | 內容 |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | 所有頁面的索引，每頁附一行摘要和其 Markdown 連結（[llmstxt.org](https://llmstxt.org)） |
| `docs.casama.ai/<page>.md` | 任何頁面的 Markdown：在位址後面加上 `.md`，例如 [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | 所有頁面合併成一個檔案，約 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | OpenAPI 3.1 格式的 HTTP API。你自己的伺服器會在 `/openapi.json` 提供對應版本。 |

每個頁面頂端的按鈕可以手動做到同樣的事：**複製頁面** 會複製它的 Markdown，**在 Claude 中開啟** 和 **在 ChatGPT 中開啟** 會開始一段讀取該頁面的聊天。

## 先查看精選庫

在你的 Agent 撰寫新的技能、機器人、例行任務、外掛程式或風格之前，先讓它到 [精選庫](https://gallery.casama.ai) 找找看：可能已經有人做好了，而且精選庫的項目都經過檢查，可以直接加入。

- **MCP：** `npx -y @casama/mcp` 的 `gallery_search` 工具接受一般文字，也可以指定要搜尋的類型（`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`）。它會傳回最相符的結果，以及每個項目可存取什麼、需要什麼和它的頁面。
- **終端機：** `casama gallery search "summarize unread email"`，或用 `casama init --from-gallery bot/<id>`（或 `plugin/<id>`）以某個機器人或外掛程式為起點。請參閱 [CLI](/develop/cli#the-gallery-gallery)。
- **純 JSON**，不需要登入：

| 檔案 | 內容 |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | 主題、配色、桌布和技能 |
| [`apps.json`](https://gallery.casama.ai/apps.json) | 機器人可以連接的應用程式 |
| [`bots.json`](https://gallery.casama.ai/bots.json) | 初始機器人 |
| [`routines.json`](https://gallery.casama.ai/routines.json) | 例行任務點子 |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | 經過審查的外掛程式，每個都固定在某個 commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | 搭配使用的初始組合 |
| [`authors.json`](https://gallery.casama.ai/authors.json) | 作者及其項目 |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | 上述每個檔案的 SHA-256，並以 Ed25519 簽署於 `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | 每個項目有多少人使用、哪些正熱門，以及其執行完成的頻率，以 `<type>/<id>` 為鍵。數字太小的會略去。 |

每個項目在 `https://gallery.casama.ai/i/<type>/<id>/` 都有一個頁面，附有 **在 Casama 中開啟** 按鈕。項目格式請參閱 [精選庫目錄格式](/develop/gallery-format)。

Casama 裡的機器人也會這麼做：當有人要求某件機器人沒有技能或應用程式可處理的事時，機器人會搜尋精選庫，並以附有 **新增** 按鈕的卡片提供相符的項目。

## 入門專案

[CLI](/develop/cli) 會產生一個已經通過 Casama 檢查的起點：

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

每個入門專案都附有 `AGENTS.md`，告訴你的程式設計 Agent 該格式的規則、如何檢查成果以及文件在哪裡。`init` 不需要登入，而且除非你傳入 `--force`，否則絕不會覆寫檔案。

存放庫中的範例也附有這個檔案：[`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) 和 [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)。

## 檢查外掛程式

```sh
npx @casama/plugin-check . --strict
```

它會執行 Casama 在有人安裝外掛程式時執行的程式碼，並在 Casama 會拒絕安裝時以代碼 1 結束（加上 `--strict` 時，只要 Casama 會略過任何內容也是如此）。Agent 可以在每次修改後執行它，並修正回報的問題。在 CI 中請使用 GitHub Action，做法請見 [外掛程式](/develop/plugins#check-your-plugin)。

## 與 Agent 合作的訣竅

- 在它規劃任何事之前，請它先載入 `casama-overview`，或閱讀 `llms.txt`。
- 在它建立技能、機器人、例行任務或外掛程式之前，先讓它搜尋精選庫。
- 處理 API 時，讓它用 `get_api_operation` 查詢每個操作，而不是憑記憶撰寫請求內容。API 會隨版本改變，但 OpenAPI 文件不會騙人。
- 讓它指向你自己的伺服器：本機 MCP 伺服器會讀取 `CASAMA_API_URL`，而你伺服器上的 `/openapi.json` 會準確描述它執行的內容。
- 開發外掛程式時，把外掛程式檢查納入循環：撰寫、檢查、修正，然後 commit。

## 相關內容

- [HTTP API](/develop/api)
- [外掛程式](/develop/plugins)
- [連接 AI 應用程式（MCP）](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript 用戶端](/develop/typescript)
