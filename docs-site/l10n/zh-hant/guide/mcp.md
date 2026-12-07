# 將 AI 應用程式連線到 Casama（MCP）

Casama 是一個 MCP 伺服器，所以 Claude、ChatGPT、Gemini CLI、Cursor 等 AI 應用程式和其他 MCP 用戶端，都可以列出你的機器人、交辦任務並讀取結果。當你在另一個 AI 應用程式中工作，又想讓一個擁有自己的電腦、記憶和工具的 Casama 機器人負責部分工作時，就可以使用它。

有兩種連線方式：

| | 託管，透過網址 | 本機，透過 stdio |
| --- | --- | --- |
| 位址 | `https://<your Casama API>/mcp`（Streamable HTTP） | 來自 `@casama/mcp` 的 `casama-mcp` 指令 |
| 最適合 | 只接受網址的應用程式：網頁和行動 AI 應用程式、自訂連接器 | 桌面程式開發工具 |
| 登入 | OAuth，或工作區 API 金鑰 | 你的 `casama login` 工作階段，或 `CASAMA_TOKEN` |
| 範圍 | 一個工作區 | 你所屬的每個工作區 |

兩種方式提供相同的工具，而且你的機器人的核准、動作規則和預算都同樣適用。

要在 Casama 上開發東西嗎？[文件工具](#docs-tools-for-building-on-casama) 讓程式碼 Agent 不必登入就能搜尋這些文件和 API 參考資料。

本頁說明 AI 應用程式如何使用 Casama。若要讓你的機器人把其他 MCP 伺服器當作工具使用，請參閱 [連線](/guide/connections)。

<ReelEmbed id="i1" />

## 找到你的位址

1. 開啟 **設定 → 工作區設定**，再開啟 **進階**。
2. 在 **連線 AI 應用程式** 下方複製位址。

它是你的 API 位址後面加上 `/mcp`，例如 `https://api.example.com/mcp`。自行架設者可以用 `PUBLIC_API_URL` 設定對外公布的位址；否則 Casama 會使用請求傳入時的位址。

## 將 Casama 加入你的 AI 應用程式

在 Casama Cloud 上，位址是 `https://api.casama.ai/mcp`。在你自己的伺服器上，請使用 [你的位址](#find-your-address)。下列每個應用程式都以 OAuth 登入：你在 Casama 中選擇工作區並點 **允許**，如 [以 OAuth 託管](#hosted-with-oauth-recommended) 所述。

| 應用程式 | 在哪裡新增 |
| --- | --- |
| Claude（claude.ai 和桌面應用程式） | **Settings → Connectors → Add custom connector**。輸入名稱（Casama）和位址，然後點 **Connect**。 |
| ChatGPT | 在 **Settings → Apps → Advanced settings** 中開啟開發人員模式，然後用該位址和 OAuth 登入建立一個應用程式。 |
| Gemini（Gemini 應用程式） | 在 Gemini 應用程式的設定中開啟 **Developer Mode**，然後用該位址新增一個遠端 MCP 伺服器。請參閱 [在 Gemini 中使用 Casama](#use-casama-in-gemini)。 |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`，或 `gemini mcp add --transport http casama https://api.casama.ai/mcp`。然後執行 `/mcp auth casama`。 |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`，然後執行 `/mcp` 登入。 |
| VS Code（Copilot） | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | 在 `~/.cursor/mcp.json` 的 `mcpServers` 下，以 `"url"` 加入位址。 |

這些應用程式更新時選單名稱也會變；請找「connectors」、「apps」或「MCP servers」。無法以 OAuth 登入的應用程式可以使用 [API 金鑰](#hosted-with-an-api-key)。

試試這樣的請求：

- 「列出我的 Casama 機器人。」
- 「請我的研究機器人比較三款適合五人烘焙坊的 CRM，並給我一張表格。」
- 「我的 Casama 機器人有沒有步驟在等我核准？」

## 以 OAuth 託管（建議）

1. 在你的 AI 應用程式中，新增自訂連接器或遠端 MCP 伺服器，並輸入位址：

   ```text
   https://api.example.com/mcp
   ```

2. 應用程式會自行找到 Casama 的登入方式、完成註冊，並在你的瀏覽器中開啟 Casama。
3. 在顯示該應用程式想使用 Casama 的畫面上，選擇 **工作區** 並點 **允許**（或 **拒絕**）。
4. 看到 **完成，現在可以返回 AI 應用程式了。** 時，就回到該應用程式。

應用程式會以你的身分行動，而且只限於那一個工作區。它的存取權杖有效期為一小時。應用程式會用有效期 60 天的更新權杖續期，而更新權杖每次使用後都會換新。連線紀錄會保存在工作區的稽核紀錄中。

## 以 API 金鑰託管

不支援 OAuth 的應用程式或指令碼，請使用金鑰。擁有者和管理員可以建立金鑰。

1. 開啟 **設定 → 工作區設定 → 進階 → 連線 AI 應用程式**。
2. 點 **新增 API 金鑰**，輸入 **名稱**，再點 **建立**。
3. 複製金鑰（以 `ksk_` 開頭）。它不會再次顯示。

金鑰會以建立者的身分行動，而且只限於那個工作區。你隨時可以在那裡撤銷它。如果那個人離開工作區，金鑰或 OAuth 連線也會失效。

Cursor（`~/.cursor/mcp.json`）：

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code：

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

任何支援帶自訂標頭的 Streamable HTTP 的用戶端，用法都一樣。

## 本機，透過 stdio

本機伺服器在你的電腦上執行，並使用和 Casama CLI 相同的登入。`@casama/mcp` 也以 `ai.casama/casama` 列在官方 MCP Registry 中，所以能瀏覽該登錄的工具可以直接從那裡加入。

1. 用 CLI 登入：

   ```sh
   casama login
   ```

2. 將伺服器加入你的工具。Claude Code：

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   任何接受 JSON 設定的工具：

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| 環境變數 | 作用 |
| --- | --- |
| `CASAMA_API_URL` | 你的 Casama API。預設：`casama config` 中的位址，否則為 `https://api.casama.ai`。 |
| `CASAMA_TOKEN` | 用來取代 CLI 已儲存工作階段的存取權杖 |
| `CASAMA_CONFIG_DIR` | CLI 已儲存工作階段與設定的位置 |
| `CASAMA_DOCS_URL` | 文件工具讀取文件的位置。預設：`https://docs.casama.ai` |

使用 CLI 工作階段時，伺服器會視需要更新你的登入。請參閱 [CLI](/develop/cli)。

## 工具

**讀取** 表示工具只會讀取。**變更** 表示它可以變更 Casama 中的內容，而 **行動** 表示它可能導致 Casama 以外的動作。每個工具都會告訴 AI 應用程式它屬於哪一類，讓應用程式在呼叫會變更或行動的工具前先詢問你。

| 工具 | 類型 | 作用 |
| --- | --- | --- |
| `list_workspaces` | 讀取 | 你所屬的工作區，以及你的角色 |
| `list_bots` | 讀取 | 工作區中的機器人及其狀態。可選擇性接受工作區的 slug、名稱或 ID。 |
| `ask_bot` | 行動 | 傳送訊息給機器人（依名稱或 ID），並等待這次執行完成、失敗或需要核准。回傳回覆、使用的工具、費用，以及對話和執行的 ID。傳入 `conversation_id` 可接續對話串，傳入 `wait_seconds`（5–120）可縮短等待時間：如果機器人那時還在工作，會回覆「仍在處理中」和執行 ID，完成時你會收到通知。機器人可能會使用它的電腦和已連線的應用程式；有風險的步驟會等待核准。 |
| `get_run` | 讀取 | 一次執行的狀態、費用，以及最近的事件：工具呼叫、輸出和錯誤 |
| `react_to_message` | 變更 | 用一個表情符號回應訊息，或收回你的回應（`remove`）。沒有 `message_id` 時，會回應對話中機器人最新的回覆。👍 或 👎 會告訴機器人這則回覆是否有用。 |
| `what_needs_me` | 讀取 | 等你處理的事項：核准、接管和建議，每一項都附有在 Casama 中開啟它的連結 |
| `list_approvals` | 讀取 | 工作區中等待核准的動作 |
| `decide_approval` | 行動 | 核准或拒絕待處理的動作。機器人會立即繼續，或略過該步驟。Gemini 從不做決定：它只會拿到核准的連結（[原因](#use-casama-in-gemini)）。 |
| `list_routines` | 讀取 | 你的機器人的例行任務，以及排程和下次執行時間。可選擇性指定機器人。 |
| `run_routine` | 行動 | 依名稱或 ID 立即開始一項例行任務。傳入 `request_id`，可避免一分鐘內重試時重複開始。結果會出現在 Casama 中，就像排程執行的結果一樣。 |
| `list_sites` | 讀取 | 以自己的網址發布在網路上的頁面，以及它們的主機和狀態 |
| `list_domains`、`get_domain` | 讀取 | 已連結和已購買的網域：各自顯示的網站、狀態、要新增的 DNS 紀錄以及 DNS 目前顯示的內容 |
| `check_domain` | 變更 | 立即檢查網域的 DNS 和憑證（管理員） |
| `connect_domain` | 變更 | 連結工作區擁有的網域，可選擇連到已發布的網站；回覆要新增的紀錄（管理員） |
| `search_domains` | 讀取 | 名稱及其可用狀態和價格。只有人能在 App 中購買。 |
| `list_packs` | 讀取 | 工作區中已安裝的組合包 |
| `preview_pack` | 讀取 | 來自 GitHub 或外掛程式目錄的組合包會新增什麼，以及要安裝的 commit |
| `install_pack` | 變更 | 以預覽時的 commit 安裝組合包。機密資訊要在 App 中新增，絕不透過 MCP 傳送。 |

兩種伺服器也都有 [文件工具](#docs-tools-for-building-on-casama)，本機伺服器還有 `check_plugin` 和 `gallery_search`。

除非你傳入 `wait_seconds`，否則 `ask_bot` 最多等待 10 分鐘。如果機器人需要核准，結果會顯示 `waiting_approval`；請在 Casama App 中核准，或在工作區允許的情況下使用 `decide_approval`。

## 在 Casama 上開發用的文件工具

為了在 Casama 上開發的人和他們的程式碼 Agent，我們提供了一個只含文件的伺服器：`https://api.casama.ai/mcp/docs`。它不需要登入，也看不到任何帳號。自行架設的伺服器也有一個，位於 `/mcp/docs`，讀取的是隨該伺服器提供的文件。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| 工具 | 作用 |
| --- | --- |
| `search_docs` | 以關鍵字搜尋這些文件，回傳最符合的段落及其網址 |
| `read_doc` | 依路徑（`/develop/plugins`）或網址取得單一頁面的 Markdown。傳入 `section` 可只取一個段落。 |
| `list_doc_pages` | 每個頁面及其標題和網址 |
| `get_api_operation` | 依 operationId（`sendMessage`）、`METHOD /path` 或關鍵字查詢 [HTTP API](/develop/api)，並以型別顯示參數、請求內容和回應 |
| `check_plugin` | 僅限本機伺服器：以 Casama 安裝時的方式檢查 [外掛程式](/develop/plugins) 資料夾 |
| `gallery_search` | 僅限本機伺服器：在 [精選庫](https://gallery.casama.ai) 中搜尋現成的技能、應用程式、例行任務、機器人、外掛程式、入門組合和風格，讓 Agent 先重複利用現有的，再考慮自己建立 |

本機伺服器也有這些工具。若只要執行這些工具，不需登入：

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Agent 學習 Casama 的其他方式，請參閱 [用 AI Agent 開發](/develop/agents)。

## 允許來自 AI 應用程式的核准操作

預設情況下，已連線的應用程式無法核准或拒絕你的機器人的動作，所以機器人無法讓提出請求的應用程式核准它自己的高風險步驟。

若要變更，擁有者或管理員可以開啟 **設定 → 工作區設定 → 進階 → 連線 AI 應用程式**，然後開啟 **允許來自 AI 應用程式的核准操作**。

| 連線方式 | 可以使用 `decide_approval` |
| --- | --- |
| OAuth 或 API 金鑰 | 只有在 **允許來自 AI 應用程式的核准操作** 開啟時 |
| 以你自己的登入使用本機 stdio | 可以，和 App 一樣 |
| Gemini（Google 的 Connected Apps 登入） | 永遠不行。它會拿到 Casama 中該核准的連結 |

無論哪種方式，高風險步驟都會停下來等待決定。請參閱 [自主程度、核准與動作規則](/guide/autonomy)。

## 在 Gemini 中使用 Casama

Gemini 和上述應用程式一樣，以 OAuth 登入 Casama。Google 的登入會透過它自己的 Connected Apps 位址（`oauth-redirect.googleusercontent.com`）返回，而 Casama 會在 **允許** 畫面上將 Gemini 顯示為已知的應用程式。目前你可以用 Gemini 應用程式的 **Developer Mode** 自行加入 Casama：

1. 在 Gemini 應用程式的設定中開啟 Developer Mode。
2. 新增一個遠端 MCP 伺服器，位址為 `https://api.casama.ai/mcp`（或 [你自己的位址](#find-your-address)）。
3. Gemini 要求時登入 Casama，選擇工作區並點 **允許**。

然後就可以問，例如：

- 「@Casama 問問 Research 上市清單還剩哪些」
- 「@Casama 有什麼待我處理？」
- 「在 Casama 執行我的晨間簡報」

核准留在 Casama 中。Gemini 可以列出等你處理的事項，但即使 [允許來自 AI 應用程式的核准操作](#allow-approvals-from-ai-apps) 已開啟，`decide_approval` 也絕不會替 Gemini 做決定：它會回傳一個在 Casama 中開啟該核准的連結，讓你在那裡審閱。Gemini 的中斷連線方式和其他應用程式一樣，位於 [已連線的應用程式](#see-and-disconnect-connected-apps)。

## 已連線的應用程式能看到什麼

已連線的應用程式會以你的身分、在一個工作區中行動，而且只能透過上面列出的 [工具](#tools)。它遵守和 Casama App 相同的規則，所以只能存取你在 App 中能存取的內容。沒有任何工具會讀取你連線的機密資訊、購買任何東西或變更帳單，而且除非擁有者或管理員 [允許](#allow-approvals-from-ai-apps)，否則 `decide_approval` 會被拒絕。應用程式如何處理它讀到的內容，由該應用程式自己的隱私權政策規範。請參閱 [隱私權與安全性](/guide/privacy) 和 [casama.ai/privacy](https://casama.ai/privacy)。

## 查看已連線的應用程式並中斷連線

開啟 **設定 → 工作區設定**，開啟 **進階**，找到 **已連線的 AI 應用程式**。這裡會列出你透過登入連線的每個應用程式，以及上次使用的時間。擁有者和管理員可以看到工作區中每個人已連線的應用程式，以及各是誰連線的。

點應用程式旁邊的 **中斷連線**。它會立即失去工作區的存取權：下一個請求會被拒絕，也無法更新登入。若要再次使用，請從該應用程式重新連線。在應用程式中移除 Casama 也會結束它的存取權。

API 金鑰一在 **連線 AI 應用程式** 中撤銷就會立即失效，而離開工作區會切斷你對它建立的所有連線。有問題請聯絡：[support@casama.ai](mailto:support@casama.ai)。

## 限制

- 本機伺服器需要 Node.js 20 或以上版本。
- OAuth 連線和 API 金鑰不算是兩步驟登入。在要求管理員使用兩步驟登入的工作區中，它們只會取得成員權限。
- **連線 AI 應用程式** 區塊只對擁有者和管理員顯示。
- OAuth 登入只接受重新導向位址為 `https` 或 `localhost` 的應用程式。

## 目錄

Casama 以 `ai.casama/casama` 列在 [官方 MCP 登錄](https://registry.modelcontextprotocol.io/) 中，也列在讀取該登錄的目錄中：

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## 相關內容

- [連線](/guide/connections)
- [自主程度、核准與動作規則](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [用 AI Agent 開發](/develop/agents)
- [與外部 Agent 對話（A2A）](/develop/a2a)
