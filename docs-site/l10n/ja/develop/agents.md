# AIエージェントで開発する

Claude Code、Codex、CursorなどのコーディングエージェントでCasamaを使って開発するなら、次のものを渡しておくと、推測ではなく実際のドキュメントとAPIをもとに答えられるようになります。どれも無料で、Casamaのアカウントは要りません。

| 項目 | エージェントが得られるもの | 設定方法 |
| --- | --- | --- |
| [エージェントキット](#the-agent-kit) | プラグイン、API、A2A、ボットテンプレート、ギャラリー、Casamaリポジトリ用のスキルと、ドキュメントサーバー | Claude Codeでコマンド1つ |
| [ドキュメントサーバー（MCP）](#the-docs-server) | ドキュメントの検索、任意のページの読み込み、任意のAPI操作の確認 | URL 1つ |
| [Markdown版ドキュメント](#docs-as-markdown) | `llms.txt`、全ページのMarkdown版、OpenAPIドキュメント | 不要 |
| [ギャラリー](#check-the-gallery-first) | 作る前に再利用できる、既製のスキル、アプリ、ルーティン、ボット、プラグイン、外観 | `gallery_search`、またはプレーンなJSON |
| [スタータープロジェクト](#starter-projects) | 土台にできるプラグイン、スキル、ボット、ルーティン（`AGENTS.md`付き） | `casama init` |
| [プラグインチェッカー](#check-a-plugin) | Casamaがインストール時に行うのと同じチェック | `npx @casama/plugin-check` |
| [TypeScriptクライアント](/develop/typescript) | すべてのAPIルートを型付きで呼び出せます | `npm i @casama/client` |

## エージェントキット

エージェントキットは、作業ごとに1つずつ用意されたスキルと、ドキュメントサーバーのセットです。スキルにはその作業の正確な形式、上限、手順がまとまっていて、エージェントはタスクに必要なときだけ読み込みます。

| スキル | 用途 |
| --- | --- |
| `casama-overview` | Casamaとは何か、その概念、ドキュメントの場所、次に読み込むべきスキル |
| `casama-plugin` | [プラグイン](/develop/plugins)の作成、チェック、公開 |
| `casama-api` | [HTTP API](/develop/api)の呼び出し：サインイン、ボットとのチャット、実行の追跡、承認、[Webhook](/develop/webhooks)、SDK、CLI |
| `casama-a2a` | [A2A](/develop/a2a)でのボットの公開、外部エージェントの呼び出し |
| `casama-bot-template` | [ボットテンプレート](/develop/bot-templates)と、[ファイルとしてのルーティンとスキル](/develop/workspace-files) |
| `casama-gallery` | アプリ、スキル、スターターボット、ルーティンのアイデア、プラグイン、テーマを[ギャラリー](https://gallery.casama.ai)に追加 |
| `casama-sites` | ページを独自のアドレスの[サイト](/guide/sites-and-domains)として公開、ドメインの接続、DNSレコードと状態の確認 |
| `casama-contribute` | Casama自体の変更。[Casamaに貢献する](/develop/contributing)もご覧ください。 |

**Claude Code：**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex、Cursorなどのツール：** [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills)のフォルダーを、ツールがスキルを読み込む場所（Codexなら`~/.codex/skills`）にコピーし、下のドキュメントサーバーを追加します。

**Casamaのボット：** このキットはCasamaのプラグインでもあります。ボットの設定の**プラグイン**に`https://github.com/casama-ai/casama/tree/main/agent-kit`を貼り付けます。

## ドキュメントサーバー

ドキュメント用のツールを備えたMCPサーバー（Streamable HTTP）が`https://api.casama.ai/mcp/docs`にあります。サインインは不要で、どのアカウントの情報も見えません。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor（`~/.cursor/mcp.json`）など、JSONで設定するツールの場合：

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| ツール | できること |
| --- | --- |
| `search_docs` | キーワードでドキュメントを検索し、最も一致するセクションを返します |
| `read_doc` | 1つのページ、またはその中の1つのセクションをMarkdownで返します |
| `list_doc_pages` | すべてのページを、タイトルとアドレス付きで返します |
| `get_api_operation` | API操作をoperationId（`sendMessage`）、`METHOD /path`（`POST /v1/routines`）、キーワードで探し、パラメーター、リクエスト本文、レスポンスを型として表示します |

ローカルサーバー`npx -y @casama/mcp`には、同じツールに加えて`check_plugin`と`gallery_search`、さらにサインイン後に自分のボットを操作するツールがあります。`--docs-only`を付けるとサインインなしで動きます。[AIアプリを接続](/guide/mcp#docs-tools-for-building-on-casama)をご覧ください。

セルフホストのサーバーも、同梱のドキュメントをもとに`/mcp/docs`で応答します。

## Markdown版ドキュメント

| アドレス | 内容 |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | 全ページの索引。各ページの1行の要約と、そのMarkdownへのリンク付き（[llmstxt.org](https://llmstxt.org)） |
| `docs.casama.ai/<page>.md` | 任意のページのMarkdown版。アドレスに`.md`を付けます。例：[`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | 全ページを1つにまとめたファイル（約600 KB） |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | OpenAPI 3.1形式のHTTP API。自分のサーバーは、そのバージョンのものを`/openapi.json`で提供します。 |

各ページ上部のボタンでも同じことが手動でできます。**ページをコピー**でMarkdownをコピーし、**Claudeで開く**と**ChatGPTで開く**で、そのページを読み込んだチャットを始められます。

## まずギャラリーを確認する

エージェントに新しいスキル、ボット、ルーティン、プラグイン、外観を作らせる前に、[ギャラリー](https://gallery.casama.ai)を探させましょう。すでに誰かが作っているかもしれませんし、ギャラリーの項目はチェック済みですぐに追加できます。

- **MCP：** `npx -y @casama/mcp`の`gallery_search`ツールは、普通の言葉と、必要なら検索する種類（`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`）を受け取ります。最も一致する項目を、それぞれがアクセスできるもの、必要なもの、ページとあわせて返します。
- **ターミナル：** `casama gallery search "summarize unread email"`を実行するか、`casama init --from-gallery bot/<id>`（または`plugin/<id>`）でボットやプラグインから始めます。[CLI](/develop/cli#the-gallery-gallery)をご覧ください。
- **プレーンなJSON**（サインイン不要）：

| ファイル | 内容 |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | テーマ、カラースキーム、壁紙、スキル |
| [`apps.json`](https://gallery.casama.ai/apps.json) | ボットが接続できるアプリ |
| [`bots.json`](https://gallery.casama.ai/bots.json) | スターターボット |
| [`routines.json`](https://gallery.casama.ai/routines.json) | ルーティンのアイデア |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | レビュー済みのプラグイン（それぞれ特定のコミットに固定） |
| [`sets.json`](https://gallery.casama.ai/sets.json) | 組み合わせて使う項目のスターターセット |
| [`authors.json`](https://gallery.casama.ai/authors.json) | 作者とその項目 |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | 上記の全ファイルのSHA-256。`manifest.sig`でEd25519署名されています |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | 各項目の利用者数、人気の動向、実行が完了する頻度。キーは`<type>/<id>`です。小さな数値は含まれません。 |

各項目には`https://gallery.casama.ai/i/<type>/<id>/`にページがあり、**Casamaで開く**ボタンがあります。項目の形式は[ギャラリーカタログの形式](/develop/gallery-format)にあります。

Casamaの中のボットも同じことをします。ボットにスキルやアプリがないことを頼まれると、ボットはギャラリーを検索し、一致するものを**追加**ボタン付きのカードで提案します。

## スタータープロジェクト

[CLI](/develop/cli)は、最初からCasamaのチェックに通る土台を書き出します。

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

どれにも`AGENTS.md`が含まれていて、形式のルール、作業のチェック方法、ドキュメントの場所をコーディングエージェントに伝えます。`init`はサインイン不要で、`--force`を付けない限りファイルを上書きしません。

リポジトリの例にも含まれています：[`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin)と[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)。

## プラグインをチェックする

```sh
npx @casama/plugin-check . --strict
```

誰かがプラグインをインストールするときにCasamaが実行するコードを実行し、Casamaが拒否する場合は終了コード1で終わります（`--strict`を付けると、何かがスキップされる場合も同様です）。エージェントは変更のたびに実行して、報告された問題を直せます。CIでは、[プラグイン](/develop/plugins#check-your-plugin)の説明どおりにGitHub Actionを使います。

## エージェントと作業するときのヒント

- 計画を立てる前に、まず`casama-overview`を読み込むか、`llms.txt`を読むよう頼みましょう。
- スキル、ボット、ルーティン、プラグインを作る前に、ギャラリーを検索させましょう。
- APIの作業では、リクエスト本文を記憶で書かせず、操作ごとに`get_api_operation`で確認させましょう。APIはバージョンごとに変わりますが、OpenAPIドキュメントは正確です。
- 自分のサーバーを指定しましょう。ローカルのMCPサーバーは`CASAMA_API_URL`を読み込み、サーバーの`/openapi.json`はそのサーバーで動いている内容を正確に記述しています。
- プラグインでは、プラグインのチェックを作業の流れに組み込みましょう。書く、チェックする、直す、そしてコミットします。

## 関連ページ

- [HTTP API](/develop/api)
- [プラグイン](/develop/plugins)
- [AIアプリを接続（MCP）](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScriptクライアント](/develop/typescript)
