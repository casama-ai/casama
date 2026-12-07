# AIアプリをCasamaに接続する（MCP）

CasamaはMCPサーバーなので、Claude、ChatGPT、Gemini CLI、CursorなどのAIアプリやMCPクライアントから、ボットの一覧を見たり、タスクを任せたり、結果を読んだりできます。別のAIアプリで作業していて、専用のコンピューター、メモリー、ツールを持つCasamaのボットに仕事の一部を任せたいときに使います。

接続方法は2つあります：

| | ホスト型（URLで接続） | ローカル（stdio経由） |
| --- | --- | --- |
| アドレス | `https://<your Casama API>/mcp`（Streamable HTTP） | `@casama/mcp`の`casama-mcp`コマンド |
| 向いている用途 | URLしか受け付けないアプリ：ウェブやモバイルのAIアプリ、カスタムコネクタ | デスクトップのコーディングツール |
| サインイン | OAuth、またはワークスペースのAPIキー | `casama login`のセッション、または`CASAMA_TOKEN` |
| 範囲 | 1つのワークスペース | 所属しているすべてのワークスペース |

どちらでも使えるツールは同じで、ボットの承認、アクションのルール、予算もどちらの場合も適用されます。

Casamaの上で何かを作っていますか？[ドキュメントツール](#docs-tools-for-building-on-casama)を使えば、コーディングエージェントがサインインなしでこのドキュメントとAPIリファレンスを検索できます。

このページは、AIアプリからCasamaを使う方法についてです。ボットがほかのMCPサーバーをツールとして使えるようにするには、[接続](/guide/connections)をご覧ください。

<ReelEmbed id="i1" />

## アドレスを確認する

1. **設定 → ワークスペース設定**を開き、**詳細設定**を開きます。
2. **AIアプリを接続**の下にあるアドレスをコピーします。

APIのアドレスの後ろに`/mcp`がついたものです。セルフホストの場合は`PUBLIC_API_URL`で公開するアドレスを設定でき、設定しなければCasamaはリクエストが届いたアドレスを使います。例：`https://api.example.com/mcp`

## AIアプリにCasamaを追加する

Casama Cloudのアドレスは`https://api.casama.ai/mcp`です。自分のサーバーでは[自分のアドレス](#find-your-address)を使います。以下のアプリはすべてOAuthでサインインします。[OAuthを使うホスト型](#hosted-with-oauth-recommended)のとおり、Casamaでワークスペースを選び**許可**をタップします。

| アプリ | 追加する場所 |
| --- | --- |
| Claude（claude.aiとデスクトップアプリ） | **Settings → Connectors → Add custom connector**。名前（Casama）とアドレスを入れて、**Connect**。 |
| ChatGPT | **Settings → Apps → Advanced settings**で開発者モードをオンにし、アドレスとOAuthのサインインでアプリを作成します。 |
| Gemini（Geminiアプリ） | Geminiアプリの設定で**Developer Mode**をオンにし、アドレスでリモートMCPサーバーを追加します。[GeminiでCasamaを使う](#use-casama-in-gemini)をご覧ください。 |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`、または`gemini mcp add --transport http casama https://api.casama.ai/mcp`。そのあと`/mcp auth casama`。 |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`を実行し、`/mcp`でサインインします。 |
| VS Code（Copilot） | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | `~/.cursor/mcp.json`の`mcpServers`の下に、アドレスを`"url"`として追加します。 |

これらのアプリの更新でメニュー名は変わります。「connectors」「apps」「MCP servers」などを探してください。OAuthでサインインできないアプリは[APIキー](#hosted-with-an-api-key)を使えます。

たとえば次のように頼んでみましょう：

- 「Casamaのボットを一覧にして」
- 「リサーチ担当のボットに、5人のパン屋向けにCRMを3つ比較して表にまとめてもらって」
- 「Casamaのボットで、私の承認を待っているステップはある？」

## OAuthを使うホスト型（おすすめ）

1. AIアプリでカスタムコネクタまたはリモートMCPサーバーを追加し、アドレスを入力します：

   ```text
   https://api.example.com/mcp
   ```

2. アプリが自動でCasamaのサインインを見つけて自身を登録し、ブラウザーでCasamaを開きます。
3. アプリがCasamaを使おうとしていることを示す画面で、**ワークスペース**を選んで**許可**（または**拒否**）をタップします。
4. **完了しました。AIアプリに戻れます。**と表示されたら、アプリに戻ります。

アプリはあなたとして、そのワークスペースの中だけで動きます。アクセストークンの有効期間は1時間です。アプリは60日有効のリフレッシュトークンで更新し、リフレッシュトークンは使うたびに新しくなります。接続はワークスペースの監査ログに記録されます。

## APIキーを使うホスト型

OAuthに対応していないアプリやスクリプトにはキーを使います。キーを作成できるのはオーナーと管理者です。

1. **設定 → ワークスペース設定 → 詳細設定 → AIアプリを接続**を開きます。
2. **新しいAPIキー**をタップし、**名前**を入力して**作成**をタップします。
3. キー（`ksk_`で始まります）をコピーします。再表示はされません。

キーは作成した人として、そのワークスペースの中だけで動きます。いつでもそこで取り消せます。その人がワークスペースを抜けた場合も、キーやOAuthの接続は使えなくなります。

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

カスタムヘッダーつきのStreamable HTTPに対応したクライアントなら、どれも同じ方法で使えます。

## ローカル（stdio経由）

ローカルサーバーは自分のマシンで動き、Casama CLIと同じサインインを使います。`@casama/mcp`は公式のMCP Registryにも`ai.casama/casama`として登録されているので、レジストリを参照するツールならそこから追加できます。

1. CLIでサインインします：

   ```sh
   casama login
   ```

2. ツールにサーバーを追加します。Claude Codeの場合：

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   JSONの設定を受け付けるツールの場合：

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| 環境変数 | 内容 |
| --- | --- |
| `CASAMA_API_URL` | CasamaのAPI。既定は`casama config`のアドレス、なければ`https://api.casama.ai`。 |
| `CASAMA_TOKEN` | CLIに保存されたセッションの代わりに使うアクセストークン |
| `CASAMA_CONFIG_DIR` | CLIに保存されたセッションと設定の場所 |
| `CASAMA_DOCS_URL` | ドキュメントツールがドキュメントを読む場所。既定は`https://docs.casama.ai` |

CLIのセッションを使う場合、サーバーが必要に応じてサインインを更新します。[CLI](/develop/cli)をご覧ください。

## ツール

**読み取り**は読み取るだけのツールです。**変更**はCasamaの中で何かを変えられるもの、**操作**はCasamaの外での操作につながりうるものです。各ツールはどれに当たるかをAIアプリに伝えるので、アプリは変更や操作を伴うツールを呼ぶ前に確認を求められます。

| ツール | 種類 | 内容 |
| --- | --- | --- |
| `list_workspaces` | 読み取り | 所属しているワークスペースと自分の役割 |
| `list_bots` | 読み取り | ワークスペースのボットと、その状態。ワークスペースのスラッグ、名前、IDを任意で指定できます。 |
| `ask_bot` | 操作 | ボット（名前またはID）にメッセージを送り、実行が終わる・失敗する・承認が必要になるまで待ちます。返信、使ったツール、費用、会話と実行のIDを返します。スレッドを続けるには`conversation_id`を、待ち時間を短くするには`wait_seconds`（5〜120）を渡します。その場合、まだ作業中のボットは実行IDとともに「作業中」と答え、終わると通知が届きます。ボットはコンピューターや接続したアプリを使うことがあり、リスクのあるステップは承認を待ちます。 |
| `get_run` | 読み取り | 実行の状態と費用、最近のイベント（ツールの呼び出し、出力、エラー） |
| `react_to_message` | 変更 | メッセージに絵文字を1つつけてリアクションするか、自分のリアクションを取り消します（`remove`）。`message_id`がなければ、会話の中でボットの最新の返信にリアクションします。👍や👎は、その返信が役に立ったかどうかをボットに伝えます。 |
| `what_needs_me` | 読み取り | あなたを待っているもの：承認、操作の交代、提案。それぞれCasamaで開くリンクつき |
| `list_approvals` | 読み取り | ワークスペースで承認を待っている操作 |
| `decide_approval` | 操作 | 保留中の操作を承認または拒否します。ボットはすぐに続行するか、そのステップを飛ばします。Geminiは決定しません。代わりに承認へのリンクを受け取ります（[理由](#use-casama-in-gemini)）。 |
| `list_routines` | 読み取り | ボットのルーティンと、そのスケジュールと次の実行。ボットを任意で指定できます。 |
| `run_routine` | 操作 | 名前またはIDでルーティンを今すぐ始めます。`request_id`を渡すと、1分以内に再試行しても2回始まることはありません。結果は、予定された実行と同じようにCasamaに届きます。 |
| `list_sites` | 読み取り | 独自のアドレスでWebに公開しているページと、そのホストと状態 |
| `list_domains`、`get_domain` | 読み取り | 接続したドメインと購入したドメイン：表示しているサイト、状態、追加すべきDNSレコードと現在のDNSの内容 |
| `check_domain` | 変更 | ドメインのDNSと証明書を今すぐ確認します（管理者） |
| `connect_domain` | 変更 | ワークスペースが持つドメインを接続し、必要なら公開済みのサイトに割り当てます。追加すべきレコードを返します（管理者） |
| `search_domains` | 読み取り | 取得できるかどうかと価格つきのドメイン名。購入できるのは人だけで、アプリから行います。 |
| `list_packs` | 読み取り | ワークスペースにインストールされたパック |
| `preview_pack` | 読み取り | GitHubやプラグインディレクトリのパックが追加する内容と、インストールするコミット |
| `install_pack` | 変更 | プレビューしたコミットでパックをインストールします。シークレットはアプリで追加し、MCP経由では扱いません。 |

どちらのサーバーにも[ドキュメントツール](#docs-tools-for-building-on-casama)があり、ローカルのサーバーには`check_plugin`と`gallery_search`もあります。

`ask_bot`は、`wait_seconds`を渡さない限り最長10分待ちます。ボットが承認を必要とすると、結果は`waiting_approval`になります。Casamaアプリで承認するか、ワークスペースで許可されていれば`decide_approval`で承認します。

## Casamaの上で開発するためのドキュメントツール

Casamaの上で開発する人とそのコーディングエージェント向けに、ドキュメント専用のサーバー`https://api.casama.ai/mcp/docs`があります。サインインは不要で、どのアカウントも見えません。セルフホストのサーバーにも`/mcp/docs`にあり、そのサーバーに同梱されたドキュメントを読みます。

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| ツール | 内容 |
| --- | --- |
| `search_docs` | キーワードでこのドキュメントを検索し、最も合うセクションをアドレスつきで返します |
| `read_doc` | パス（`/develop/plugins`）またはアドレスで指定した1ページをMarkdownで返します。1つのセクションだけなら`section`を渡します。 |
| `list_doc_pages` | すべてのページと、そのタイトルとアドレス |
| `get_api_operation` | operationId（`sendMessage`）、`METHOD /path`、キーワードで[HTTP API](/develop/api)を調べ、パラメーター、リクエストボディ、レスポンスを型として表示します |
| `check_plugin` | ローカルサーバーのみ：Casamaがインストール時に行うのと同じ方法で[プラグイン](/develop/plugins)のフォルダーを確認します |
| `gallery_search` | ローカルサーバーのみ：[ギャラリー](https://gallery.casama.ai)から既成のスキル、アプリ、ルーティン、ボット、プラグイン、スターターセット、見た目を検索します。エージェントが一から作る前に既存のものを再利用できます |

ローカルサーバーにもこれらのツールがあります。サインインなしでこれらだけを動かすには：

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

エージェントがCasamaを学べるほかの方法は、[AIエージェントと作る](/develop/agents)をご覧ください。

## AIアプリからの承認を許可

既定では、接続したアプリはボットの操作を承認も拒否もできません。そのため、ボットが自分のリスクのあるステップを、依頼してきたアプリに承認させることはできません。

これを変えるには、オーナーか管理者が**設定 → ワークスペース設定 → 詳細設定 → AIアプリを接続**を開き、**AIアプリからの承認を許可**をオンにします。

| 接続 | `decide_approval`を使えるか |
| --- | --- |
| OAuthまたはAPIキー | **AIアプリからの承認を許可**がオンのときのみ |
| 自分のサインインを使うローカルのstdio | はい、アプリと同じ |
| Gemini（Googleの接続済みアプリのサインイン） | いいえ。Casamaの承認へのリンクを受け取ります |

どの場合も、リスクの高いステップは止まって判断を待ちます。[自律性、承認、アクションのルール](/guide/autonomy)をご覧ください。

## GeminiでCasamaを使う

Geminiは、上のアプリと同じようにOAuthでCasamaにサインインします。Googleのサインインは独自の接続済みアプリ用のアドレス（`oauth-redirect.googleusercontent.com`）を通って戻り、Casamaは**許可**の画面でGeminiを既知のアプリとして表示します。現在は、Geminiアプリの**Developer Mode**で自分でCasamaを追加できます：

1. Geminiアプリの設定で開発者モードをオンにします。
2. リモートMCPサーバーを追加し、アドレスに`https://api.casama.ai/mcp`（または[自分のアドレス](#find-your-address)）を指定します。
3. Geminiに求められたらCasamaにサインインし、ワークスペースを選んで**許可**をタップします。

あとは、たとえば次のように頼みます：

- 「@Casama リサーチ担当に、ローンチのリストで残っていることを聞いて」
- 「@Casama 確認待ちのものは？」
- 「Casamaで朝のブリーフィングを実行して」

承認はCasamaの中で行います。Geminiはあなたを待っているものを一覧にできますが、[AIアプリからの承認を許可](#allow-approvals-from-ai-apps)がオンでも、`decide_approval`がGeminiの代わりに判断することはありません。Casamaで承認を開くリンクを返すので、そこで内容を確認します。Geminiの接続は、ほかのアプリと同じく[接続済みのアプリ](#see-and-disconnect-connected-apps)から解除できます。

## 接続したアプリから見えるもの

接続したアプリはあなたとして、1つのワークスペースの中で、上の[ツール](#tools)を通してのみ動きます。Casamaアプリと同じルールに従うので、アプリがアクセスできるのは、あなたがCasamaアプリでアクセスできる範囲だけです。接続のシークレットを読んだり、何かを購入したり、請求を変更したりするツールはありません。また、オーナーか管理者が[許可](#allow-approvals-from-ai-apps)しない限り`decide_approval`は拒否されます。アプリが読んだ内容をどう扱うかは、そのアプリのプライバシーポリシーに従います。[プライバシーとセキュリティ](/guide/privacy)と[casama.ai/privacy](https://casama.ai/privacy)をご覧ください。

## 接続済みのアプリを確認・解除する

**設定 → ワークスペース設定**を開き、**詳細設定**を開いて**接続済みのAIアプリ**を探します。サインインして接続した各アプリが、最後に使われた日時とともに並びます。オーナーと管理者には、ワークスペースの全員の接続済みアプリと、それぞれを接続した人が表示されます。

アプリの横の**接続を解除**をタップします。アプリはすぐにワークスペースにアクセスできなくなり、次のリクエストは拒否され、サインインも更新できません。もう一度使うには、アプリから接続し直します。アプリの中でCasamaを削除しても、アクセスは終わります。

APIキーは**AIアプリを接続**で取り消した時点で使えなくなり、ワークスペースを抜けると、そこに対して作ったすべての接続が切れます。お問い合わせ：[support@casama.ai](mailto:support@casama.ai)。

## 制限

- ローカルサーバーにはNode.js 20以降が必要です。
- OAuthの接続とAPIキーは2段階のサインインとして扱われません。管理者に2段階のサインインを求めるワークスペースでは、メンバーとしてのアクセスだけになります。
- **AIアプリを接続**のセクションは、オーナーと管理者にだけ表示されます。
- OAuthのサインインは、リダイレクト先のアドレスが`https`か`localhost`のアプリだけを受け付けます。

## ディレクトリ

Casamaは[公式MCPレジストリ](https://registry.modelcontextprotocol.io/)に`ai.casama/casama`として登録されていて、そこから情報を取得するディレクトリにも載っています：

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## 関連ページ

- [接続](/guide/connections)
- [自律性、承認、アクションのルール](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [AIエージェントと作る](/develop/agents)
- [外部のエージェントと話す（A2A）](/develop/a2a)
