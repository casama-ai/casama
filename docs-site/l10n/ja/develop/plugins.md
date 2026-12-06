# プラグイン

プラグインは、1回のインストールでボットに新しいスキルとツールを追加します。Casamaはオープンな[Agent Plugins 1.0](https://agent-plugins.org)形式を読み込むので、プラグインは`plugin.json`と、任意で`mcp.json`（ツールサーバー）と`skills/`フォルダーを持つ、GitHub上のフォルダーです。この形式を読むほかのアプリ向けに書かれたプラグインも、Casamaで動きます。

プラグインは、ボットの設定の**プラグイン**にGitHubのリンクを貼り付けてインストールします。何かが動く前に追加されるものを確認でき、Casamaは確認したコミットをそのままインストールします。

プラグインは、ボット全体、ルーティン、アプリ、外観をワークスペースに追加することもできます。それが[パック](./packs.md)で、同じフォルダーに`com.casama/`フォルダーを加えたものです。

いちばん手早いのは、例の[`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin)から始めることです。スタンドアップ用のスキルと、シークレットを1つ使う小さなメモ用サーバーが入っています。

## プラグインの中身

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema`は上の1.0.0のアドレスでなければなりません。ほかのバージョンは拒否されます。
- `name`：英小文字、数字、ドット、ダッシュで最大64文字。先頭と末尾は英字か数字で、`--`や`..`は使えません。バージョン間で変えることはできず、名前の違うアップデートは拒否されます。
- `version`、`description`、`homepage`、`repository`、`license`は文字列、`keywords`は文字列のリスト、`author`は`name`、`email`、`url`だけを持ちます。
- そのほかのトップレベルのフィールドは、警告とともに無視されます。アプリ固有の設定は`extensions`の下に置いてください。

### スキル

`skills/`の直下のフォルダーで`SKILL.md`を含むものが、それぞれスキルになります。オープンな[Agent Skills](https://agentskills.io)の構成です。

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`：英小文字、数字、`-`、`_`で最大63文字。フォルダーの名前を使ってください。
- `description`は必須で、Casamaは最初の300文字を保持します。ボットはスキルを選ぶときにこれを見るので、いつ使うものかを書いてください。
- スキルのほかのファイルも、実行可能ビットを保ったまま一緒にボットのコンピューター（`~/skills/<name>/`）に送られます。最大60ファイル、1ファイル1 MB、合計5 MBまでで、名前には英字、数字、`.`、`_`、`-`、`/`を使います。
- 壊れたスキルは警告とともにスキップされ、プラグインの残りはインストールされます。

### MCPサーバー（mcp.json）

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

サーバーには2種類あります。

| 種類 | 動く場所 | フィールド |
| --- | --- | --- |
| `stdio` | ボットのコンピューターの中で、Casamaが起動します | `command`, `args`, `env`, `cwd` |
| `streamable-http`または`sse` | 自分のサーバーで、Casamaが呼び出します | `url`, `headers` |

`stdio`サーバーのルール：

- `command`は1つのプログラム（`node`、`python3`）か、`./`で始まるプラグイン内のパス（`./bin/server`）です。シェルの行やスペースは使えません。
- `${PLUGIN_ROOT}`（プラグインのファイルがある場所）と`${PLUGIN_DATA}`（アップデート後も残るフォルダー）は、`args`、`env`の値、`cwd`の中でだけ置き換えられます。サーバーには`PLUGIN_ROOT`と`PLUGIN_DATA`の環境変数としても渡され、`env`でこの2つを設定することはできません。
- `cwd`はプラグインかそのデータフォルダーの中に限られます。指定がなければ、サーバーは`PLUGIN_ROOT`で起動します。

リモートサーバーのルール：

- `url`はhttpsを使います（通常のhttpは`localhost`、`127.x`、`::1`のみ）。ユーザー名、パスワード、`#fragment`は含められません。
- ヘッダー名は有効で、重複していない必要があります。

ほかのフィールドがあるサーバーや、ルールに反するサーバーは、警告とともにスキップされます。壊れた`mcp.json`（JSONでない、別の`$schema`、`mcpServers`がない、別のトップレベルのフィールドがある）は、プラグインのサーバーだけをオフにし、スキルはインストールされます。

## シークレット

この形式にはシークレットを宣言する方法がなく、`env`や`headers`に入れることも禁止されています。Casamaは独自の拡張でこれを追加しています。

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`：英大文字、数字、`_`で、先頭は英字、最大64文字。
- `server`：`mcp.json`のサーバーのキー。
- `stdio`サーバーの場合、`env`には値を入れる環境変数の名前を指定します。リモートサーバーの場合、`header`にヘッダー名を指定し、`format`（任意、`{{value}}`を含む必要があります）で形を整えます。
- `description`はインストールする人に表示されます（最初の300文字）。値の入手方法を書いてください。
- 有効な`name`、既知の`server`、サーバーに必要な`env`か`header`のどれかが欠けているシークレットは、警告とともに無視されます。

インストールする人は、インストールの前にすべてのシークレットの入力を求められます。値はCasamaの保管庫に保存され、プラグインの設定に入ることもモデルに見せることもなく、アップデート後も引き継がれます。

## 設定

フォルダー名やリージョンなど、秘密ではない値は設定です。シークレットの隣で宣言し、デフォルトの値を入れておくと、あとからプラグインのページ（または`PATCH /v1/plugins/{id}/settings`）で編集でき、保管庫ではなく接続の設定に保存されます。

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

ルールはシークレットと同じで、`stdio`サーバーには`env`、リモートサーバーには`header`（と任意の`format`）を使います。設定は最大20個で、シークレットと同じ名前は使えず、値は500文字までの1行です。設定はアップデート後も引き継がれます。

## ボットのコンピューター

`stdio`サーバーは、Casamaのサーバーではなく、ボットのサンドボックス化されたLinuxコンピューターの中で動きます。この環境に合わせて書いてください。

- **Ubuntu 24.04**に**Node.js 24**、**Python 3**（`pip`と`venv`付き）、bash、git、curl、jq、ripgrep、さらにChromiumとPlaywrightが入っています。それ以外のものはプラグインに同梱してください。
- 権限のないユーザー（`casama`）として動きます。永続的に書き込める場所はホームフォルダーだけで、ほかには`/tmp`があります。ファイルは`~/.casama/plugins/<name>/`に、データは`~/.casama/plugin-data/<name>/`に置かれます。
- **何もインストールされません。** Casamaはプラグインのファイルをコピーするだけで、`npm install`や`pip install`は実行しません。サーバーを1つのファイルにバンドルする（Nodeなら`esbuild --bundle --platform=node`）か、必要なものをコミットしてください。`npx`も使えますが、最初の起動時にパッケージをダウンロードするうえ、サーバーは**30秒**以内に`initialize`に応答する必要があります。
- **ネットワーク**は、プライベートアドレスとクラウドのメタデータのアドレスをブロックする送信プロキシを通ります。プラグインのローカルサーバーは、設計上プライベートネットワークに届きません。
- コンピューターはデフォルトで5分間何もしないとスリープし（15分、30分、60分も選べます）、何もしないサーバーは10分後に停止されます。次の呼び出しでCasamaが再び起動します。状態はメモリではなく`PLUGIN_DATA`に保存してください。
- ログは標準エラー出力に書いてください。標準出力はMCPのチャンネル（1行に1つのJSON-RPCメッセージ）です。
- 実行ファイルはgitで実行可能にしておく（`git update-index --chmod=+x bin/server`）か、`node`や`python3`で起動してください。

## 個人のコンピューター上で

プラグインをインストールする人が、**ローカルツール（MCP）**をオンにしてCasamaのデスクトップアプリをペアリングしていて、そのコンピューターがオンラインなら、プラグインの`stdio`サーバーをボットのコンピューターではなくそこで動かすことを選べます（`POST /v1/plugins`または`POST /v1/packs`の`device_id`）。リモートサーバーには影響しません。その場合：

- Casamaはパッケージをそのコンピューターの`~/.casama/plugins/<name>/`にコピーし、データは`~/.casama/plugin-data/<name>/`に置きます。`${PLUGIN_ROOT}`、`${PLUGIN_DATA}`、`./`のパスはそこを指します。これらのフォルダーは、その人がボットと共有したフォルダーの外にあるので、ボットがコードを編集することはできません。
- シークレットと設定は、ボットのコンピューターと同じように環境に入ります。コマンドはその人のmacOS、Windows、Linuxで、そこにインストールされているものを使って動くので、サーバーに必要なものを明記してください。
- ツールを使えるのは、その人の代わりに動く実行だけです。ほかの人のチャットでは提供されず、ボットがその理由を伝えます。コンピューターがオフラインのときは、呼び出しがそう伝えます。
- プラグインのアップデートや設定の変更ができるのはその人だけです。ボットを管理している人なら誰でも削除でき、その場合はコンピューターからも削除されます。
- プラグインのページには、「実行場所」としてコンピューターの名前が表示されます。

## ツールと承認

Casamaは、インストール時とアップデートのたびに、各サーバーのツールを一覧にします（`stdio`のツールを一覧にするためにボットのコンピューターを起動します）。各ツールのリスクはMCPのアノテーションで決まります。

| アノテーション | リスク |
| --- | --- |
| `readOnlyHint: true` | 低 |
| `destructiveHint: true` | 高 |
| どちらもなし | 中 |

どのリスクに先に誰かの承認が必要かは、ボットの自律性の設定で決まります（[自律性と承認](/guide/autonomy)参照）。また、ほかの接続と同じように、どのツールのリスクも変更できます。アノテーションは正直に付けてください。確認なしで動く読み取り専用のツールがあると、プラグインが使いやすくなります。

## ツール用のカード

ツールの結果は通常、ボットを通じてテキストとして届きます。プラグインは、代わりにカードとして表示できます。ツールごとに1つのファイル`com.casama/cards/<tool>.json`で、アプリがすでに描画できるカタログのカードを指定します。新しいウィジェットもHTMLもWebビューもなく、カードはアプリ自身の見た目でネイティブに描画されます。

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`**は必須で、値は`1`です。新しい形式はスキップされるので、古いCasamaではテキストが表示されます。
- **`card`**はカタログのコンポーネントの1つで、ファイルの残りはそのフィールドです。`Details`、`Checklist`、`Event`、`Agenda`、`Schedule`、`Results`、`MessageList`、`Stats`、`Map`、`PersonPicker`、`MessageDraft`、ライブカード（`Weather`、`Quote`、`Watchlist`、`Currency`、`Score`、`Flight`、`Parcel`など。プラグインが埋めるカードは、そのプラグインをソースとして表示し、Casamaが更新することはありません）、組み合わせのカード（`Recipe`、`Summary`、`Media`、`Comparison`、`Status`、`Timeline`など）、基本のカード（`Text`、`Image`、`Video`、…）があります。フィールドは、ボットの`ui.show`ツールが受け取るものと同じです（[`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts)に一覧があり、ボットは`ui.catalog`ツールでこのリファレンスを読みます）。複数の基本コンポーネントを並べるレイアウトにするには、代わりに`"components": [ … ]`を指定します（フラットなリストで、1つは`"id": "root"`を持ちます）。
- **バインディング。** `{{result.path}}`はツールの結果を読み取ります。MCPの`structuredContent`、なければJSONとして解析したテキストです。パスは`result.a.b`や`result.items[0].name`の形です。1つのバインディングだけの文字列は値の型（数値、リスト、`true`）を保つので、`"labels": "{{result.days}}"`でグラフにラベルを渡せます。値のないバインディングは、任意のフィールドなら省略され、ほかのテキストの中なら空になります。
- **リスト。** カードのリスト（`rows`、`items`、`events`、`messages`、`markers`、…）で、`"each": "result.items"`を持つ行は項目ごとに繰り返され、`{{item.x}}`と`{{index}}`（0から）が使えます。`"max"`で上限を設定します（デフォルトは20、最大60）。
- **`when`**（任意）はパスです。そこに値がある（欠けていない、空でない、`false`でない、空のリストでない）ときだけカードが表示され、そうでなければ結果はテキストのままです。
- **ボタン**はカードにもともとあるもので、ボットのカードのすべてのボタンと同じく、その人の答えをメッセージとして送ります。カードがツールを呼び出すことはないので、承認とルールは引き続き適用されます。

ツールの実行後、Casamaはカードを埋め、ボットの`ui.show`と同じ方法で埋めたカードを確認し、返信の下に表示します。ボットはこれまでどおりの結果に加えて、カードとして表示したことを伝える1行を受け取るので、同じ内容を繰り返しません。カードが埋まらない、または確認に通らない（必須のフィールドがない、時刻がISO 8601ではない、行が多すぎる）場合、結果はテキストのままで、理由はサーバーのログに記録されます。カードのコンポーネントができる前のアプリはそのカードをスキップするので、ボットにはテキストでも一言添えさせてください。

チェッカーは、コンポーネントがカタログにないカード、埋められないバインディング（`{{env.HOME}}`、閉じていない`{{`、`each`の行の外の`{{item.x}}`）、種類の違うフィールドを持つカードを拒否します。拒否されたカードは警告とともにスキップされる（プラグインはインストールされる）ので、`plugin-check --strict`はそれで失敗します。plugin-checkは、どのツールにカードがあるかも一覧にします。カードがテキストの言い回しに左右されないよう、ツールからは`structuredContent`を返してください。[`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit)では、プルリクエストをDetailsカードとして、その一覧をResultsとして表示しています。

## プラグインをチェックする

`casama-plugin-check`は、Casamaがインストール時に行うのと同じチェックを実行し、インストールはできてもボットのコンピューターでは失敗しそうなもの（ないファイル、イメージにないプログラム、実行可能になっていないスクリプト、コミットしていないファイル）についてのヒントも加えます。

GitHubでは、プラグインのワークフローに追加します。

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Casamaがプラグインを拒否する場合と、（デフォルトの`strict: true`では）何かをスキップまたは無視する場合に失敗します。ローカル（Node 20以降）では：

```sh
npx @casama/plugin-check ../my-plugin
```

コーディングエージェントは、[CasamaのMCPサーバー](/guide/mcp#docs-tools-for-building-on-casama)の`check_plugin`ツールで同じチェックを実行できます。

結果をJSONで得るには`--json`を、GitHub Actionのデフォルトと同じく、Casamaが何かをスキップまたは無視する場合にも失敗させるには`--strict`を付けます。

## 公開とインストール

1. プラグインを**公開**のGitHubリポジトリにプッシュします。リポジトリ全体でも、その中の1つのフォルダーでもかまいません。
2. リンクを共有します：`https://github.com/you/my-plugin`、またはフォルダーやブランチなら`https://github.com/you/repo/tree/main/plugins/my-plugin`。
3. Casamaでボットの設定 → **プラグイン** → **プラグインを追加**を開き、リンクを貼り付けます。Casamaはスキル、各サーバーのコマンドやアドレス、通信するホスト、必要なシークレット、警告を表示し、そのコミットをそのままインストールします。

**プラグインのディレクトリ：** ボットの**プラグインを追加**のシートには、[公開ギャラリー](https://gallery.casama.ai/#plugin)の**レビュー済みのプラグイン**も表示されます。自分のプラグインを掲載するには、リポジトリのフォルダーとレビューしてほしいコミットを指定した`plugins/<id>/plugin.json`を含むプルリクエストを、[stackwares/casama-gallery](https://github.com/stackwares/casama-gallery)に送ります。ディレクトリから追加した人はそのコミットを受け取ります。新しいバージョンは、`commit`を変更する別のプルリクエストで送ります。

ボットがチャットでプラグインを提案することもあります。カードからは同じインストール用のシートが開くので、追加されるものを確認し、シークレットを入力する流れは変わりません。

**アップデート：** 新しいコミットをプッシュします。利用者はプラグインのページで**アップデートを確認**を押し、アップデートの前に変更点（追加、変更、削除されたスキルとサーバー、新しいホスト、新しいシークレット）を確認します。変更が読みやすいよう、リリースにタグを付け、`version`を最新に保ってください。

**アンインストール**すると、プラグインのスキル、ファイル、サーバー、シークレットが削除されます。

### APIでインストールする

アプリの手順は[HTTP API](/develop/api)に対応しているので、スクリプトからプラグインを試すのに便利です。まずプレビューします。プレビューで、インストールするコミットがわかります。

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

レスポンスには`name`、`version`、`description`、`repo`、`path`、`commit`、`skills`、`servers`、`secrets`、`hosts`、`warnings`が含まれます。各シークレットの値を付けて、そのコミットをボットにインストールします。

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| エンドポイント | できること |
| --- | --- |
| `GET /v1/plugin-directory` | ギャラリーのレビュー済みのプラグイン。それぞれ固定されたコミット付き |
| `POST /v1/plugins/preview` | GitHubのURLにあるプラグインが追加するもの。最新のコミット、または渡した`commit`の時点のもの |
| `POST /v1/plugins` | ボットにインストールし、コミットに固定します |
| `GET /v1/plugins?bot_id=...` | ボットのプラグイン。各サーバーの状態とツール付き |
| `GET /v1/plugins/{id}/update` | 最新のコミットと、変わる内容 |
| `POST /v1/plugins/{id}/update` | 指定したコミットにアップデートします（`commit`と、新しいシークレットには`secrets`） |
| `DELETE /v1/plugins/{id}` | アンインストール |

## 制限

- プラグインあたり最大400ファイル、10 MB。シンボリックリンクは除外されます。
- カードは最大100個、1つ64 KBまで、1枚のカードにコンポーネント60個まで。
- 公開のGitHubリポジトリ、またはワークスペースに`api.github.com`向けに許可された`GITHUB_TOKEN`シークレットがあれば、非公開のリポジトリ。
- プラグインはワークスペース全体ではなく、ボットごとにインストールされます（[パック](./packs.md)なら複数のボットをまとめて設定できます）。
- `stdio`サーバーはボットのコンピューター、またはデスクトップアプリを通じてインストールした人自身のコンピューターで動きます（[個人のコンピューター上で](#on-a-person-s-own-computer)参照）。同じコンピューター上で同じプラグインを使う2つのボットはフォルダーを共有するので、最後にインストールまたはアップデートしたバージョンがそこに置かれます。

## 関連ページ

- [パック](./packs.md)：ボット、ルーティン、アプリ、外観を追加するプラグイン
- [スキル](/guide/skills)
- [ホスト型MCP](/guide/mcp)
- [コンピューター](/guide/computers)：`stdio`サーバーが動く環境
- [自律性と承認](/guide/autonomy)
- [接続](/guide/connections)
