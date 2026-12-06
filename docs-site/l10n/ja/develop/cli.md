# CLI

`casama`は、Casamaのコマンドラインクライアントです。どのCasamaサーバーとも通信できます。サインイン、ワークスペースとそのメンバー、モデルのキー、ボットの管理、ボットとのチャットと作業の確認、会話、承認、ルーティン、タスク、ウォッチャー、メモリー、スキル、プラグイン、アプリ、シークレット、ナレッジ、チャンネル、プロジェクト、ライブラリ、請求の確認と管理、ボットのコンピューターの操作、ルーティンとスキルのファイルとしての移動、そして自分のサーバーの運用ができます。どのコマンドも、スクリプト向けにJSONを出力できます。

## インストール

### Homebrew（macOSとLinux）

```sh
brew install stackwares/tap/casama
```

### リリースバイナリ

[GitHub](https://github.com/casama-ai/casama-releases/releases)のCLIの各リリース（タグは`cli-v<version>`）には、プラットフォームごとのネイティブバイナリと、その横にSHA-256のチェックサムファイルがあります。

| プラットフォーム | ファイル |
| --- | --- |
| macOS、Appleシリコン | `casama-<version>-darwin-arm64.tar.gz` |
| macOS、Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux、x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux、ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows、x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

バイナリは単体で動き、Dartのランタイムは不要です。

### ソースから

[Dart SDK](https://dart.dev/get-dart) 3.13以降と、リポジトリのクローンを用意して：

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## 接続してサインインする

CLIは、別の場所を指定するまでCasama Cloud（`https://api.casama.ai`）と通信します。自分のサーバーを使う場合は、そのアドレスを一度保存してからログインします。

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login`はパスワードを尋ねます（または`CASAMA_PASSWORD`を読み込みます）。アカウントで2段階サインインが有効なら、認証アプリのコードを尋ねます（または`--code`か`CASAMA_2FA_CODE`を使います）。`--magic-link`を付けると、パスワードの代わりに1回限りのコードをメールで送り、それを入力するよう求めます。スクリプトでは、コードによるサインインを2回に分けて実行します。`casama login -e <email> --magic-link </dev/null`でメールを送って止まり（入力にコードがないため）、次に`casama login -e <email> --magic-code <code>`で、メールを再送せずにサインインします。

ほとんどのコマンドは1つのワークスペースで動きます。毎回`--org`を渡さずに済むよう、デフォルトを設定しましょう。

```sh
casama org list
casama org use acme
```

### 設定の保存場所

| ファイル | 内容 |
| --- | --- |
| `~/.config/casama/config.json` | 保存した`api_url`と、デフォルトの`org` |
| `~/.config/casama/session.json` | セッション（アクセストークンとリフレッシュトークン）。自分だけが読み取れます |

Windowsではフォルダーは`%APPDATA%\casama`です。別のフォルダー（たとえばサーバーごとのフォルダー）を使うには、`CASAMA_CONFIG_DIR`を設定します。CLIはセッションを自動で更新します。`casama logout`で削除します。

APIアドレスは、`--api`、`CASAMA_API_URL`、保存した`api_url`、最後に`https://api.casama.ai`（Casama Cloud）の順で決まります。`casama config`で、使われているアドレスを確認できます。

## グローバルオプション

| オプション | 意味 |
| --- | --- |
| `--api <url>` | このコマンドで使うAPIのベースURL |
| `--json` | テキストの代わりにJSONを出力します（[スクリプト](#scripting-with-json)を参照） |
| `--version` | CLIのバージョンを表示します |
| `-h`, `--help` | 任意のコマンドのヘルプ。`casama help <command>`も使えます |

グローバルオプションはコマンドの前に置きます：`casama --json bot list`。

多くのコマンドは`--org`（`-o`）を受け取ります。ワークスペースのスラッグかIDです。省略すると、`casama org use`で設定したデフォルトが使われます。ボットはIDか名前（大文字と小文字を区別しない）で指定できます。

削除、取り消し、リセット、支払いを伴うコマンドは、`--yes`（`-y`）を渡さない限り、何をするかを表示するだけです。`--json`を付けると`{"would": ..., "confirm": "--yes"}`を出力します。長いテキストのオプション（`--persona`、`--instructions`、`--notes`など）は、`@file`でファイルからテキストを読み込めます。

## コマンド

### アカウントとサインイン

| コマンド | できること |
| --- | --- |
| `casama config [--api-url <url>]` | APIアドレスと設定フォルダーを表示します。`--api-url`を付けるとアドレスを保存します |
| `casama signup --email <email> [--password <pw>]` | アカウントを作成します。サーバーから確認メールが届いたら確認してから、ログインします。 |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | ログインします。`-e`は`--email`の短縮形です。`--code`は2段階サインインのコード、`--magic-code`はメールで届いた1回限りのコードです。 |
| `casama logout` | 保存されたセッションを削除します |
| `casama whoami` | 自分のメールアドレスと、各ワークスペースでのロール |
| `casama pair` | このCLIが指しているサーバーに、自分としてスマートフォンをサインインさせるQRコードを表示します。1回限り、5分間有効です。共有しないでください。スキャンした人は誰でも自分としてサインインできます。 |
| `casama account export [-o <file.zip>]` | 見られるものすべてを、JSONファイルのZIPとしてダウンロードします（デフォルトは`casama-export-<date>.zip`） |
| `casama account delete [--confirm <email>]` | 猶予期間のあと、アカウントと、自分だけがオーナーのワークスペースを削除します。`--confirm`を渡さない場合は、メールアドレスの入力を求めます。 |

`--email`は`CASAMA_EMAIL`から、`--password`は`CASAMA_PASSWORD`からも取得できます。

`pair`はCasama Cloudを含め、どのサーバーでも使えます。サーバーが自分のコンピューターやネットワークの中でしか応答しない場合は、`pair`がそう伝えます。別の場所にあるスマートフォンには、まず[リモートアクセス](#self-hosting-selfhost)が必要です（`casama selfhost remote on`）。

### ワークスペース：`org`と`invite`

| コマンド | できること |
| --- | --- |
| `casama org list` | 自分のワークスペース：スラッグ、名前、ロール |
| `casama org create <name> [--slug <slug>]` | ワークスペースを作成します。自分がオーナーになります |
| `casama org use <slug or id>` | ほかのコマンドで使うデフォルトのワークスペースを設定します |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | デフォルトのワークスペース、または`--org`に人を招待します（ロールのデフォルトは`member`） |
| `casama invite accept <token>` | 招待トークンでワークスペースに参加します |
| `casama org members` | ワークスペースのメンバーとロール |
| `casama org invites` | 保留中のメール招待 |
| `casama org invite-resend <invite id>` | 保留中の招待メールを再送します |
| `casama org invite-revoke <invite id> [--yes]` | 保留中の招待をキャンセルします |
| `casama org invite-batch <file> [--role member\|admin]` | メールアドレスのファイルから、まとめて招待します |
| `casama org invite-links` | 参加に使える招待リンク |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | 招待リンクを作成します |
| `casama org invite-link-delete <link id> [--yes]` | 招待リンクをオフにします |
| `casama org requests` | 承認が必要なリンクから参加を待っている人 |
| `casama org request <request id> approve\|deny` | 参加リクエストを承認または拒否します |
| `casama org rename <new name>` | ワークスペースの名前を変更します |
| `casama org settings [key=value ...]` | ワークスペースの設定を表示、または一部を変更します |
| `casama org mcp-keys` | ほかのツールがMCPでワークスペースにアクセスするためのキー |
| `casama org mcp-key-create <name>` | MCPキーを作成します。キーは一度だけ表示されます。 |
| `casama org mcp-key-delete <key id> [--yes]` | MCPキーを取り消します。それを使っているツールは動かなくなります |
| `casama org git-sync` | ワークスペースのファイルのGit同期を表示します |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | ワークスペースのファイルと同期するGitリポジトリを設定・変更します |
| `casama org git-sync-run` | 今すぐGitと同期します |
| `casama org git-sync-off [--yes]` | Git同期の設定を削除します |
| `casama org encryption` | ワークスペースの暗号化の状態を表示します。キーの変更はAPIでのみ行えます。 |

`list`、`create`、`use`以外の`org`コマンドはすべて`--org`を受け取ります。サーバーにメールプロバイダーがない場合、`org invite`は、自分で相手に送るための`casama invite accept <token>`の行を出力します。

### モデルのキー：`credential`

モデルのキーはサーバーの保管庫に保存され、二度と表示されません。`key`は`credential`の別名です。

| コマンド | できること |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | キーを追加します。`--key`がない場合は入力を求めます（または`CASAMA_MODEL_KEY`を読み込みます）。`--label`のデフォルトは`Default`です。 |
| `casama credential list` | ワークスペースのキー：ID、プロバイダー、ラベル、末尾4文字、テストの状態。ChatGPTのプランの場合は、代わりにアカウントと状態を表示します。 |
| `casama credential test <id> [--model <model>]` | 1トークンの呼び出しでキーを確認します。失敗すると終了コード1で終わります。 |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | ブラウザーでChatGPTのプランを接続し、APIキーの代わりにそのプランでボットを動かせるようにします。プランを使えるのは自分だけです。`--no-browser`はリンクを表示するだけです。 |
| `casama credential remove <id>` | キーを削除します（ChatGPTのサインインは先に取り消されます） |

`add`、`list`、`chatgpt`は`--org`を受け取ります。`--provider`は`openai`、`anthropic`、`google`、`xai`、`openrouter`、`openai_compatible`、`brave_search`、`tavily`、`parallel`、`serper`、`chatgpt`、`treg`、`google_maps`、`mapbox`のいずれかです。`openai_compatible`の場合は`--base-url`を渡します（例：`http://localhost:11434/v1`）。キーは省略できます。`chatgpt`は、`credential add`ではなく`credential chatgpt`で接続します。

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### ボット：`bot`

| コマンド | できること |
| --- | --- |
| `casama bot list` | 使えるボット：ID、名前、状態、メインのモデル、公開範囲 |
| `casama bot create <name> --credential <id> [options]` | ボットを作成します |
| `casama bot show <bot>` | ボットのモデル、自律性、予算、公開範囲、ペルソナ |
| `casama bot export <bot> [--out <file>] [--memories]` | ボットを共有できるファイルとして出力します。キーは含まれず、メモリーは`--memories`を付けた場合だけ含まれます。`--out`がなければ画面に表示します。 |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | `bot export`で作ったファイルからボットを作成します。オフにしない限り、メモリーとルーティンも一緒に取り込まれます。 |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | ほかの人がボットのコピーを追加できるリンクを作成します。デフォルトで30日間（1〜365日）有効です。 |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | ボットの自発的な声かけを表示、または変更します。毎日のブリーフィングの時刻、確認の間隔（1〜24時間）、1日に使える最大額（100まで）を設定できます |
| `casama bot starters <bot>` | ボットの空のチャットに表示する、最初のメッセージの候補 |

`bot create`のオプション：

| オプション | 意味 |
| --- | --- |
| `-k`, `--credential <id>` | ボットのモデルに使うモデルのキー（必須） |
| `-m`, `--model <model>` | メインのモデル。デフォルトは、キーのプロバイダーに対するサーバーのデフォルトです。それがない場合（ChatGPTのプラン、カスタムのエンドポイント）は、キーが最初に挙げるモデルです。 |
| `--fallback <model>` | 同じキーで使う代替モデル。複数指定する場合は順に繰り返します |
| `--cheap-model <model>` | 要約、メモリー、声かけに使う安価なモデル。指定しない場合、要約とメモリーにはプロバイダーの小型モデル（なければメインのモデル）が、声かけにはメインのモデルが使われます。 |
| `--persona <text>` | 指示。`@file.md`でファイルから読み込むこともできます |
| `--autonomy <level>` | `ask_always`、`ask_risky`（デフォルト）、`autonomous`のいずれか |
| `--private` | ボットを見て使えるのは自分だけになります |
| `--run-budget <usd>` | 1回の実行で使える最大額 |
| `--daily-budget <usd>` | ボットが1日に使える最大額 |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### チャット：`chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

メッセージを付けると、`chat`はそれを送り、実行をストリーミングして終了します。メッセージがなければ対話型のチャットを始めます。空行、`/exit`、`/quit`で終了します。呼び出すたびに新しい会話が始まり、そのIDが表示されます。会話を続けるには`-c <id>`（`--conversation`）を渡します。

返信は標準出力に出ます。ツールのステップ（`→ tool`、`✓ result`、`✗ error`）、メモリー、スキル、費用のまとめは標準エラー出力に出るので、回答だけをパイプで渡せます。

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

ターミナルでは、Ctrl+Cを1回押すと実行をキャンセルし、2回押すと終了します。（Windowsでは、Ctrl+Cは実行をキャンセルせずにCLIを終了します。`casama runs cancel`を使ってください。）

### 会話：`chats`

| コマンド | できること |
| --- | --- |
| `casama chats list <bot>` | ボットの会話（新しい順） |
| `casama chats show <conversation id> [--limit <n>]` | 会話を表示します：誰が、いつ、何を言ったか。`-n`は`--limit`の短縮形で、最新の`n`件のメッセージだけを表示します。 |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | 会話をダウンロードします（デフォルトはMarkdown）。`--out`がなければ画面に表示します。 |
| `casama chats rename <conversation id> <title>` | 会話に新しいタイトルを付けます |
| `casama chats share <conversation id> [--stop]` | 公開の読み取り専用リンクを作成します。`--stop`でリンクを無効にします |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | 送信したメッセージを編集します。会話はそこで分岐し、ボットがもう一度答えます。 |
| `casama chats branch <conversation id> --from <message id>` | メッセージを含むブランチ（メッセージの編集で作られたもの）に切り替えます |
| `casama chats message-delete <conversation id> <message id> --yes` | メッセージを1件削除します |
| `casama chats delete <conversation id> --yes` | 会話を削除します |
| `casama chats clear <bot> --yes` | ボットの会話をすべて削除します |

`list`と`clear`は`--org`を受け取ります。

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### 実行：`runs`

| コマンド | できること |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | 実行のイベントを、`seq`（デフォルトは0）の後から終わるまでストリーミングします |
| `casama runs cancel <run id>` | 実行と、それが始めたヘルパーの実行をキャンセルします |
| `casama runs show <run id>` | 1つの実行：状態、ボット、所要時間、費用 |
| `casama runs usage <run id>` | 実行が使ったものと、その費用 |

`runs watch`は、見逃したイベントに追いついてからリアルタイムで追跡し、接続が切れても自動で再接続します。

### 承認：`approvals`

| コマンド | できること |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | ボットが求めている承認（デフォルトは`pending`） |
| `casama approvals approve <approval id> [--always]` | ボットがしようとしていることを許可します。`--always`を付けると、今後もそのツールを許可します |
| `casama approvals deny <approval id>` | 拒否します |

### ルーティン：`routines`

| コマンド | できること |
| --- | --- |
| `casama routines list [--bot <bot>]` | ワークスペース、または1つのボットのルーティン |
| `casama routines show <routine id>` | 1つのルーティン：スケジュール、状態、指示 |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | ボットのルーティンを作成します |
| `casama routines edit <routine id> [options]` | ルーティンを変更します。変わるのは渡したオプションだけです。 |
| `casama routines run <routine id> [--watch]` | 今すぐルーティンを実行します。`-w`を付けると、終わるまで実行をストリーミングします |
| `casama routines delete <routine id> --yes` | ルーティンを削除します |

`routines create`と`routines edit`のオプション：

| オプション | 意味 |
| --- | --- |
| `--name <name>` | ルーティンの名前 |
| `--schedule <cron>` | cronスケジュール。例：`"0 9 * * 1-5"`（平日の9時） |
| `--at <time>` | 代わりに、この時刻に1回だけ実行します。例：`2026-12-31T09:00:00Z` |
| `--instructions <text>` | ボットにしてほしいこと。`@file`も使えます |
| `--timezone <zone>` | IANAのタイムゾーン。例：`Europe/Berlin` |
| `--ends-at <date>` | この日付を過ぎたら停止します |
| `--max-runs <n>` | この回数だけ実行したら停止します |
| `--notify`, `--no-notify` | 終わったときに通知します |
| `--enable`, `--disable` | `edit`のみ：ルーティンをオンまたはオフにします |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### タスク：`tasks`

| コマンド | できること |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | ワークスペースのタスク。`--all`を渡さない限り、完了したタスクは表示されません。`-s`は`--status`の短縮形です。 |
| `casama tasks add <title> [options]` | タスクを追加します |
| `casama tasks edit <id> [options]` | タスクを変更します。変わるのは渡したオプションだけです。 |
| `casama tasks done <id>` | タスクを完了にします |
| `casama tasks comment <id> <text>` | コメントを追加します |
| `casama tasks comments <id>` | タスクのコメントを表示します |
| `casama tasks delete <id> --yes` | タスクとそのコメントを削除します |

`tasks add`と`tasks edit`のオプション：

| オプション | 意味 |
| --- | --- |
| `--title <title>` | `edit`のみ：新しいタイトル |
| `--bot <bot>` | タスクをこのボット（名前かID）に割り当てます |
| `--due <date>` | 期日。例：`2026-12-01` |
| `--notes <text>` | 詳細。`@file`も使えます |
| `--status <status>` | `todo`（`add`のデフォルト）、`in_progress`、`in_review`、`blocked`、`done`のいずれか |
| `--priority <level>` | `urgent`、`high`、`medium`、`low`、`none`のいずれか |
| `--label <label>` | `add`のみ：ラベル。複数付けるには繰り返します |
| `--done` | `edit`のみ：完了にします |

### ウォッチャー：`watchers`

ウォッチャーはページを確認し、変化があるとボットを起こします。

| コマンド | できること |
| --- | --- |
| `casama watchers list <bot>` | ボットのウォッチャー |
| `casama watchers add <bot> <url> [options]` | ページを監視します |
| `casama watchers edit <id> --pause\|--resume` | 確認を一時的に止める、または再開します |
| `casama watchers delete <id> --yes` | ウォッチャーを停止して削除します |

`watchers add`のオプション：

| オプション | 意味 |
| --- | --- |
| `--name <name>` | ウォッチャーの名前（デフォルトはアドレス） |
| `--anchor <text>` | このテキスト以降を比較します（重要な部分のすぐ前にあるラベル） |
| `--chars <n>` | アンカーの後ろの何文字を比較するか |
| `--condition <words>` | ボットを起こすべき変化とは何かを、言葉で指定します |
| `--every <minutes>` | この分数ごとに確認します |
| `--where server\|mine` | `server`は公開ページを、`mine`は自分のブラウザーでサインインした状態のページを読みます |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### メモリー：`memory`

| コマンド | できること |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | ボットのメモリー。ピン留めしたもの（`*`印付き）が先頭です。`-s`は`--search`の短縮形です。 |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | メモリーのテキストを変更する、またはピン留めして常に覚えておくようにします |
| `casama memory delete <bot> <memory id> --yes` | ボットにメモリーを1つ忘れさせます |
| `casama memory import <bot> <file or -> [--dry-run]` | 別のアシスタントが`import-prompt`に答えた内容からメモリーを保存します。`-`は標準入力から読み込みます。`--dry-run`は保存される内容を表示するだけで、何も保存しません。 |
| `casama memory import-prompt` | 別のアシスタント（ChatGPT、Claude）に貼り付けるプロンプトを表示します。そのアシスタントが自分について知っていることを一覧にしてくれます |

### 利用状況：`usage`

| コマンド | できること |
| --- | --- |
| `casama usage [--period day\|month]` | その日またはその月の初めからの、ボットごとの費用とトークン（デフォルトは`month`）。どのボットも実行していなかったコンピューターの時間は、別の行に表示されます。 |

### コンピューター：`computer`

`status`以外のすべての`computer`コマンドは、1台のコンピューターに対して動きます。`--computer <id>`（`-c`）で指定し、省略するとワークスペースのチーム用コンピューターが対象になります。どれも`--org`を受け取ります。

| コマンド | できること |
| --- | --- |
| `casama computer status` | ワークスペースのコンピューター：ID、名前、状態、プロファイル、最後のアクティビティ |
| `casama computer start` | コンピューターを起動、またはスリープから復帰させます |
| `casama computer stop` | ファイルをストレージに保存してスリープさせます |
| `casama computer shell` | 対話型のターミナルを開きます。終了するには`exit`と入力します |
| `casama computer files ls [path]` | フォルダーの中身を一覧表示します |
| `casama computer files get <path> [-O <local file>]` | ファイルを標準出力に、または`-O`（`--output`）でファイルにダウンロードします |
| `casama computer files put <local file> <path>` | ファイルをアップロードします |
| `casama computer files rm <path>` | ファイルを削除します |
| `casama computer checkpoints` | 復元ポイント（新しい順） |
| `casama computer restore <checkpoint id>` | チェックポイントに戻します。コンピューターのファイルは置き換えられます。 |
| `casama computer checkpoint [--label <name>]` | 今すぐ復元ポイントを作ります（デフォルトのラベルは`Saved from the CLI`） |
| `casama computer restart` | スリープしてから起動し直します。ファイルは保持されます。 |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | ファイルを残したまま、新しいシステムにリセットします。`--erase`を付けると、新しいコンピューターのようにホームフォルダーも空にします。`--no-checkpoint`を付けない限り、先に復元ポイントが保存されます。 |
| `casama computer update [--force] [--yes]` | 今すぐ新しいシステムで再起動します。ファイルは保持されますが、開いているウィンドウとプログラムは閉じます。`--force`を付けると、コマンドの実行中でも再起動します。 |
| `casama computer processes` | コンピューターで動いているプログラム |
| `casama computer kill <pid>` | PIDを指定してプログラムを止めます（`processes`参照） |
| `casama computer screenshot [-O <file>]` | 画面の画像を保存します（デフォルトは`screenshot.png`） |
| `casama computer vitals` | 現在のCPU、メモリ、ディスクの使用量 |
| `casama computer storage` | 使用中のディスク容量（カテゴリー別） |
| `casama computer storage-clean [--yes]` | キャッシュと一時ファイルを削除して空き容量を作ります（`~/workspace`は削除しません） |
| `casama computer history` | コンピューターに起きたこと（新しい順） |
| `casama computer usage` | 今月のコンピューターの利用時間と費用 |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

ボットのコンピューターについては、[コンピューター](/guide/computers)をご覧ください。

### スキル：`skills`

| コマンド | できること |
| --- | --- |
| `casama skills catalog [query]` | インストールできるスキル。言葉を加えると検索します |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | カタログのスキル、またはGitHubのURLのスキルをインストールします。`--bot`を付けると1つのボットにだけインストールし、`--gallery`はIDがギャラリーのIDであることを示します。GitHubのスキルは先にプレビューが表示され、`--yes`でインストールします。 |
| `casama skills stats <skill id>` | スキルが使われる頻度と、うまくいく頻度 |
| `casama skills update <skill id> [--yes]` | スキルの保留中のアップデートを表示します。`--yes`で適用します |

### プラグイン：`plugins`

プラグインは、Gitリポジトリのスキルとツールをボットに追加します。[プラグイン](/develop/plugins)をご覧ください。

| コマンド | できること |
| --- | --- |
| `casama plugins list --bot <bot>` | ボットにインストールされているプラグイン |
| `casama plugins preview <git url> [--commit <sha>]` | プラグインがインストールするものと、アクセスできる範囲 |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | プラグインをインストールします。先にプレビューを表示し、`--yes`でインストールします。値なしの`--secret NAME`は値の入力を求めます。`--device`を付けると自分のコンピューターで実行します。 |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | アップデートで変わる内容を表示します。`--yes`で適用します |
| `casama plugins settings <plugin id> key=value...` | プラグインの設定を変更します |
| `casama plugins remove <plugin id> --yes` | ボットからプラグインを削除します |

### アプリ：`apps`

| コマンド | できること |
| --- | --- |
| `casama apps list [--connected]` | 接続できるアプリ（Slack、GitHubなど）と、接続済みのもの。`--connected`を付けると、自分の接続だけをIDとともに表示します |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | アプリを接続します。サインインはブラウザーで開き、コマンドは最大3分間待ちます。方法のデフォルトは、そのアプリが提供する最適なものです。`--api-key`がない場合は入力を求めます。 |
| `casama apps test <connection id \| app id \| name>` | 接続が動くか確認し、そのツールを一覧表示します |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | ツールのリスクの高さを変更し、ボットが先に確認するようにします。複数指定するには`--risk`を繰り返します |
| `casama apps remove <connection> --yes` | アプリの接続を解除します |

### シークレット：`secrets`

シークレットは、ボットが使えるAPIキーやパスワードです。CLIがその値を表示することはありません。

| コマンド | できること |
| --- | --- |
| `casama secrets list` | シークレットの名前と、使える場所 |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | シークレットを保存します。`--host`は送信してよいホストで、複数指定するには繰り返します。`--bot`は使えるボットを限定します（デフォルトはすべて）。複数指定するには繰り返します。`--kind totp`は2段階認証のシードを保存します。`--value`がない場合は入力を求め、入力内容は表示されません。 |
| `casama secrets remove <id \| name> --yes` | シークレットを削除します |
| `casama secrets requests [--all]` | ボットが求めているシークレット。`--all`を付けると、回答済みと期限切れのリクエストも含みます |
| `casama secrets fulfill <request id> [--value <secret>]` | ボットが求めたシークレットを渡します。`--value`がない場合は入力を求めます。 |
| `casama secrets decline <request id>` | ボットに断ります |

### ナレッジ：`knowledge`

ナレッジソースは、ボットが検索できるWebサイト、リポジトリ、ファイルです。

| コマンド | できること |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | ワークスペース、または1つのボットのナレッジソース |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | ソースを追加します |
| `casama knowledge sync <id>` | 今すぐソースを読み込み直します |
| `casama knowledge remove <id> --yes` | ソースと、そこから読み込んだ内容を削除します |

`knowledge add`のオプション：

| オプション | 意味 |
| --- | --- |
| `-b`, `--bot <bot>` | ソースを1つのボットにだけ割り当てます（デフォルトはワークスペース全体） |
| `--url <url>` | 読み込むWebサイト |
| `--max-pages <n>` | Webサイトから読み込むページ数 |
| `--repo <url>` | GitHubリポジトリのURL |
| `--sync-every-hours <n>` | リポジトリを読み込み直す間隔 |
| `-f`, `--file <file>` | アップロードするファイル。複数指定するには繰り返します |
| `--integration <id>` | 読み込み元の接続ID。`--documents`と一緒に使います |
| `--documents <json>` | `{tool, args, title}`のJSONリスト、または`@file` |

### チャンネル：`channels`

チャンネルは、ボットに連絡できる場所です。

| コマンド | できること |
| --- | --- |
| `casama channels list --bot <bot>` | ボットのチャンネル |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | チャンネルを追加します。`<kind>`は`telegram`、`email`、`sms`、`slack`、`whatsapp`、`messenger`、`feishu`、`imessage`、`teams`、`discord`、`linear`、`jira`のいずれかです。どのオプションも繰り返せます。値なしの`--secret key`は値の入力を求めます。Slackには`channels slack`を使います。 |
| `casama channels slack --bot <bot> [--no-browser]` | ボットをSlackに接続します。Slackのインストールページが開きます。 |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | チャンネルの名前を変える、許可する送信者を置き換える、またはオン・オフを切り替えます |
| `casama channels events <id>` | チャンネルで最近やり取りされたメッセージ |
| `casama channels remove <id> --yes` | チャンネルを削除します |

### プロジェクト：`projects`

プロジェクトには目標、計画、マイルストーンがあり、リーダーのボットがそれを進めます。

| コマンド | できること |
| --- | --- |
| `casama projects list` | ワークスペースのプロジェクト |
| `casama projects show <project id>` | 1つのプロジェクトと、その計画とマイルストーン |
| `casama projects create <name> --bot <bot> [options]` | ボットが率いるプロジェクトを始めます |
| `casama projects edit <project id> [options]` | プロジェクトを変更します。変わるのは渡したオプションだけです。 |
| `casama projects approve-plan <project id>` | 提案された計画を承認し、ボットが作業を始められるようにします |
| `casama projects signoff <project id> <milestone id>` | 終わったマイルストーンを承認します |

`projects create`と`projects edit`のオプション：

| オプション | 意味 |
| --- | --- |
| `--title <title>` | `edit`のみ：新しい名前 |
| `--status <status>` | `edit`のみ：`active`、`paused`、`cancelled`、`done`のいずれか |
| `--goal <text>` | プロジェクトの目的。`@file`も使えます |
| `--done <text>` | 完了とみなす条件。`@file`も使えます |
| `--plan <markdown>` | `edit`のみ：計画。`@file`も使えます |
| `--budget <usd>` | 支出の上限（USD） |
| `--deadline <date>` | 期日。例：`2026-12-31` |
| `--autonomous`, `--no-autonomous` | ボットが確認なしに作業を続けられるようにします |

### ライブラリ：`library`

ライブラリには、ボットが作ったファイルやページが入っています。

| コマンド | できること |
| --- | --- |
| `casama library list [options]` | ボットが作ったファイルとページ |
| `casama library show <id>` | 1つのファイルまたはページの詳細 |
| `casama library download <id> [--out <path>]` | ファイルやページをこのコンピューターに保存します。`-O`は`--out`の短縮形で、ファイルかフォルダーを指定します（デフォルトは現在のフォルダーに項目の名前で保存）。 |
| `casama library duplicate <id>` | コピーを作ります |
| `casama library rename <id> <new title>` | 新しいタイトルを付けます |
| `casama library delete <id> --yes` | 削除します。30日間は復元でき、その後は完全に削除されます。 |
| `casama library restore <id>` | 過去30日以内に削除したものを元に戻します（`list --deleted`参照） |

`library list`のオプション：

| オプション | 意味 |
| --- | --- |
| `--project <id>` | このプロジェクトのみ |
| `--kind <kind>` | `page`、`image`、`video`、`audio`、`document`、`file`のいずれか |
| `-s`, `--search <words>` | タイトルを検索します |
| `--bot <bot>` | このボットが作ったものだけ |
| `--deleted` | 過去30日以内に削除したものを表示します |
| `--limit <n>` | 件数（1〜100） |

### 請求：`billing`

| コマンド | できること |
| --- | --- |
| `casama billing show` | プラン、期間、シート、クレジット |
| `casama billing usage` | 今月の請求対象の利用状況と、最近のクレジットの記録 |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | プランの購入手続きを始めます（期間のデフォルトは`monthly`）。プランを変更すると請求が発生することがあるため、`--yes`がなければ何が起きるかを表示するだけです。`--no-browser`がない限り、購入手続きのページを開きます。 |
| `casama billing portal [--no-browser]` | 支払い方法と請求書を管理するページを開きます。`--no-browser`を付けると、リンクを表示するだけです。 |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### ファイルとしてのルーティンとスキル：`files`

| コマンド | できること |
| --- | --- |
| `casama files export <folder>` | ワークスペースのルーティンとスキルをフォルダーに書き出します |
| `casama files import <folder> [--dry-run]` | フォルダーからルーティンとスキルを作成・更新します。エラーのあるファイルが1つでもあれば、終了コード1で終わります。 |

どちらもワークスペースの管理者向けです。`import`は名前が`.`で始まるファイルとフォルダーをスキップし（なので`.git`があっても安全です）、何も削除せず、作成したものに`+`、更新したものに`~`、エラーに`!`を表示します。形式については[ファイルとしてのルーティンとスキル](/develop/workspace-files)をご覧ください。

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### サイトとドメイン：`sites`と`domains`

| コマンド | できること |
| --- | --- |
| `casama sites list` | ワークスペースの公開済みサイト |
| `casama sites publish <page id> [--name crumb] [--indexable]` | ページを`<name>.<sites zone>`でWebに公開します。ページは公開状態になります |
| `casama sites unpublish <page id>` | Webから取り下げます。ページは非公開に戻ります |
| `casama domains list` | ドメインとその状態 |
| `casama domains show <domain>` | ホスト、状態、追加するDNSレコードと、現在DNSに表示されている内容 |
| `casama domains connect <name> [--page <page id>]` | 所有しているドメインを接続し（管理者）、追加するレコードを表示します |
| `casama domains check <domain>` | 今すぐDNSと証明書を確認します |
| `casama domains disconnect <domain>` | 接続を解除します。購入したドメインは登録されたままです |

`<domain>`は名前かIDです。ドメインの購入、更新、移管はアプリで行います。[サイトとドメイン](/guide/sites-and-domains)をご覧ください。

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### セルフホスト：`selfhost`

`selfhost`は、Docker Composeで[セルフホスト](/self-hosting/)のサーバーをインストールして運用します。ソースコードは不要で、`install`がリリースをダウンロードします。ほかのコマンドはインストールフォルダーから実行するか、`--dir <path>`（または`CASAMA_SELFHOST_DIR`）で指定します。`--dir`は`selfhost`の直後に置きます：`casama selfhost --dir /srv/casama status`。リモートアクセスがオンのときは、`up`、`down`、`status`、`logs`にCasama Linkのコネクター（サービス名は`connector`）も含まれます。

| コマンド | できること |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | 最新のリリースをダウンロードし、設定とシークレットを書き込み、イメージを取得してサーバーを起動します |
| `casama selfhost update` | バックアップを取り、最新のリリースをインストールして正常性を確認します。確認に失敗した場合は、以前のイメージに戻します |
| `casama selfhost license` | サーバーのライセンスを確認、または設定します。[ライセンス](/self-hosting/licenses)をご覧ください |
| `casama selfhost license personal` | Casamaのアカウントで、無料の個人ライセンスを取得します |
| `casama selfhost cloud-models on [--workspace <name>]` | サーバーのボットを、Casama Cloudのモデルで動かします。費用は自分のCasamaワークスペースのどれかで支払います。CLIがそのサーバーに管理者としてサインインしている必要があります |
| `casama selfhost cloud-models status` / `off` | サーバーがCasama Cloudのモデルを使っているかどうかと、誰が支払うか。`off`は各ボットを以前のキーに戻します |
| `casama selfhost up` | スタックを起動します |
| `casama selfhost down` | スタックを停止します。データは保持されます |
| `casama selfhost status` | サービスとその正常性 |
| `casama selfhost logs [service...] [-f]` | 最新200行のログ（デフォルトのサービスは`api`と`worker`）。`-f`で追跡します |
| `casama selfhost backup [options]` | データベース、そのVaultの鍵、コンピューターのアーカイブ、ライブラリのファイル、`.env`を、タイムスタンプ付きのフォルダーにバックアップします |
| `casama selfhost restore <backup folder> [--identity <key file>]` | バックアップを復元します。現在のデータは置き換えられます。 |
| `casama selfhost remote on [options]` | 自分のコンピューター上のサーバーに、スマートフォンから届くアドレスをCasama Link経由で割り当てます。ドメインも、ポートの開放も不要です。ブラウザーでコードを承認すると、そのアドレスでスタックが再起動します。 |
| `casama selfhost remote off [-v]` | このコンピューターだけに戻します。リンクとアドレスは次回のために保持されます。 |
| `casama selfhost remote status` | アドレス、外部から応答するかどうか、応答しない場合はどこで止まっているか |
| `casama selfhost remote link [options]` | 独自のドメインを持つサーバーをCasama Cloudにリンクし、App StoreやGoogle Playのアプリに通知が届くようにします。アドレスは作られません。 |

`remote on`と`remote link`のオプション：

| オプション | 意味 |
| --- | --- |
| `--name <name>` | Casama Cloudでのこのサーバーの呼び名（デフォルトはこのマシンの名前） |
| `--relink` | このサーバーがすでにキーを持っていても、もう一度リンクします |
| `--no-browser` | リンクを表示するだけで、ブラウザーを開こうとしません |
| `-v`, `--verbose` | サーバーの再起動中に、インストーラーの出力を表示します |
| `--cloud <url>` | 自分で運用しているクラウドの場合の、Casama Cloudのアドレス（または`CASAMA_CLOUD_URL`） |
| `--invites`, `--no-invites` | `remote on`のみ。リモートアクセスがオンの間、招待した人がアカウントを作れるようにするか、サインアップを閉じます。省略した場合、新しいアドレスでは閉じ、すでにオンのアドレスでは変更しません。 |

`remote on`には、スタックが動いていて、自分のアカウントがすでにサーバーにあることが必要です。リモートアクセスはサインアップを閉じますが、それまでは最初にサインアップしたアカウントがサーバーのオーナーになるためです。先にアプリか`casama signup`でアカウントを作ってください。詳しくは[スマートフォンでサーバーを使う](/self-hosting/remote-access)をご覧ください。

`install`のオプション：`--domain`（HTTPSが自動で有効になる公開ドメイン）または`--local`（このマシンのみ、通常のHTTP）。[サーバーにインストールする](/self-hosting/server)をご覧ください。

`backup`のオプション：

| オプション | 意味 |
| --- | --- |
| `--out <folder>` | バックアップの保存先（デフォルトは`casama-backups`） |
| `--encrypt` | すべてのファイルを[age](https://age-encryption.org)で暗号化します |
| `--recipient <key>` | 暗号化に使うageの公開鍵（`age1...`）またはSSHの公開鍵。複数指定するには繰り返します。`CASAMA_BACKUP_RECIPIENTS`（カンマ区切り）からも読み込みます。 |
| `--keep <n>` | `--out`には最新の`n`件のバックアップだけを残します |
| `--keep-days <n>` | `n`日より古いバックアップを削除します。`--keep`も指定した場合、両方の範囲外になったバックアップだけが削除されます。 |

暗号化には`age`プログラムのインストールが必要です。暗号化したバックアップを復元するには`--identity`（ageのIDファイル）が必要です。Vaultの鍵がないバックアップも復元できますが、新しいマシンに元の鍵がない限り、保存したシークレット（モデルのキー、アプリのサインイン）はもう一度入力する必要があります。バックアップのスケジュールとアップグレードについては、[運用](/self-hosting/operations)をご覧ください。

### プロジェクトを始める：`init`

`init`は、Casamaで開発するためのプロジェクトのひな形を作ります。`AGENTS.md`付きで、形式のルールと上限、作業のチェック方法、ドキュメントの場所をコーディングエージェントに伝えます。オフラインで動き、サインインは不要です。

| コマンド | 作られるもの |
| --- | --- |
| `casama init plugin [folder]` | [Agent Plugins 1.0](/develop/plugins)のプラグイン：`plugin.json`、`server/`に依存関係のないNodeのMCPサーバーを持つ`mcp.json`、`skills/<name>/`のスキル、`README.md`、プラグインのチェックを実行するGitHubのワークフロー |
| `casama init pack [folder]` | [パック](/develop/packs)：上のプラグインに加えて、ボット、毎週のルーティン、質問1つを含む`com.casama/` |
| `casama init skill [folder]` | 1つの[スキル](/guide/skills)：フォルダーと、その名前を持つ`SKILL.md` |
| `casama init bot [folder]` | [ボットテンプレート](/develop/bot-templates)の`<name>.casama-bot.json`。サンプルのスキルとルーティン付き |
| `casama init routine [folder]` | `casama files import`用の[ルーティンファイル](/develop/workspace-files#routine-files)`<name>.md` |

フォルダーのデフォルトは現在のフォルダー、名前のデフォルトはフォルダー名を小文字とダッシュにしたものです（`My Plugin`は`my-plugin`になります）。代わりに`--name <name>`（`-n`）で指定できます。プラグインやスキルの場合は、すでに有効な名前である必要があります。ボットやルーティンの場合は表示名で、ファイル名はそれに基づきます。`init`は`--force`を渡さない限りファイルを上書きせず、その場合は何も書かずに終了コード1で終わります。書き出したファイルと、次にやることを表示します。

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

どの`AGENTS.md`も、ドキュメント用のMCPサーバー（`https://api.casama.ai/mcp/docs`）、[llms.txt](https://docs.casama.ai/llms.txt)、関連ページの`.md`版、Claude Code用のCasamaのエージェントキット（`/plugin marketplace add casama-ai/casama`、続けて`/plugin install casama-dev@casama`）を案内しています。

### ギャラリーから始める：`init --from-gallery`

`casama init --from-gallery bot/<id> [folder]`は、ギャラリーのスターターボットを[ボットテンプレート](/develop/bot-templates)（`<id>.casama-bot.json`と`AGENTS.md`）として書き出し、セットアップの質問にはすべてデフォルトの回答を入れます。`casama init --from-gallery plugin/<id> [folder]`は、レビュー済みのギャラリーのプラグインのフォルダーを、ギャラリーがレビューしたコミットそのままでGitHubからコピーします。フォルダーのデフォルトは項目のIDです。ほかの`init`コマンドと同じく、`--force`を渡さない限りファイルを上書きしません。IDは`casama gallery search`で探せます。

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### パック：`packs`

[パック](/develop/packs)は、ボット、スキル、ルーティン、アプリ、外観を、1回のインストールでワークスペースに追加します。

| コマンド | できること |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | パックが追加するものを表示します：ボット、スキル、ルーティン、アプリ、外観、ツール、質問、シークレット、アクセスできる範囲 |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | インストールします。リンクの場合はプレビューに表示されたコミットをインストールし、このコンピューター上のフォルダーはファイルとして送られます。そのワークスペースで管理者がパックを承認する設定の場合は202を返します |
| `casama packs list` | インストール済みのパック |
| `casama packs update <pack id> [--yes] [--take kind:id]` | 新しいバージョンを差分で表示します。`--yes`で適用します。自分で編集した部分は、`--take`で指定しない限りそのまま残ります |
| `casama packs remove <pack id> [--delete-bots]` | 削除します。特に指定しない限り、そのボットと自分で編集した部分は残ります |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | ボットをパックのフォルダー、または30日間有効な共有リンクにします。キーのように見える行は一覧表示され、`--share`は`--ignore-findings`がない限りそれを拒否します |

どれも、ほかのワークスペースのコマンドと同じく`--org`を受け取ります。

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### ギャラリー：`gallery`

| コマンド | できること |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | [ギャラリー](https://gallery.casama.ai)で、スキル、アプリ、ルーティン、ボット、プラグイン、セット、外観を検索します。`--type`（`-t`）は複数回指定できます：`skill`、`app`、`routine`、`bot`、`plugin`、`set`、`theme`、`scheme`、`wallpaper`。一致した項目ごとに、種類とID、説明、ページを表示します。 |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | インターネットのないサーバー用に、ギャラリーのコピーをダウンロードします。すべてのカタログファイル、`manifest.json`、`manifest.sig`、各項目のファイルです。 |

`mirror`は、何かを書き込む前に、すべてのカタログファイルを`manifest.json`のSHA-256と、各項目のファイルをカタログのレコードにあるハッシュと照合します。公開鍵（`--public-key`または`CASAMA_GALLERY_PUBLIC_KEY`）がある場合は、カタログのEd25519署名である`manifest.sig`も確認し、ないか正しくない場合は拒否します。鍵がない場合は、コピーの署名が確認されていないことを伝えます。`--json-only`は項目のファイルをスキップします。フォルダーをHTTPで公開し、サーバーの`GALLERY_URL`をそのアドレスに設定してください（[設定](/self-hosting/configuration)参照）。

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

どちらのコマンドもサインインは不要です。`--gallery <url>`（または`CASAMA_GALLERY_URL`）で、これらのコマンドと`init --from-gallery`が、同じ構成の別のカタログを使うようにできます。

## JSONを使ったスクリプト

`--json`を付けると、コマンドは結果をJSONで標準出力に出します。通常はAPI自体のレスポンス本文です。

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat`と`runs watch`は、実行イベントのエンベロープを1行に1つずつ（JSON Lines）出力します。[HTTP APIのイベント](/develop/api#the-event-envelope)と同じ形です。

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- エラーは`{"error": "<code>", "message": "..."}`として標準エラー出力に出ます。コードは、APIの問題コードがあればそれ（`forbidden`、`run_finished`など）、なければCLI独自のもので、`not_logged_in`、`org_required`、`org_not_found`、`bot_not_found`、`no_computer`、`auth_failed`、`two_step_failed`、`network_error`、`http_<status>`（例：`http_502`。サーバーが問題詳細の形式ではないエラーを返したもので、多くはプロキシか間違ったアドレスが原因です）のいずれかです。新しいコマンドでは、`file_not_found`（`@file`やファイル引数が存在しない）、`not_found`、`routine_not_found`、`app_not_found`、`connection_not_found`、`secret_not_found`、`no_emails`（`org invite-batch`がアドレスを見つけられなかった）、`bad_bot_file`（`bot import`）、`connect_failed`、`connect_timeout`、`connect_expired`（`apps connect`）が加わります。`selfhost`では`not_a_checkout`、`backup_failed`、`identity_required`、`not_a_backup`、`restore_failed`、`not_running`、`no_account`が加わり、`selfhost remote`はCasama Cloudのコード（`plan_limit`、`suspended`、`link_expired`、`unreachable`など）をそのまま返します。`init`では`file_exists`が加わります。`gallery`と`init --from-gallery`では、`gallery_unavailable`、`gallery_item_not_found`、`gallery_item_retired`、`manifest_invalid`、`hash_mismatch`、`signature_missing`、`signature_invalid`、`plugin_source`、`plugin_too_big`が加わります。
- 入力の要求（パスワード、2段階認証のコード）は先に環境変数を読むので、スクリプトが入力待ちで止まることはありません：`CASAMA_EMAIL`、`CASAMA_PASSWORD`、`CASAMA_2FA_CODE`、`CASAMA_MODEL_KEY`。

### 環境変数

| 変数 | 用途 |
| --- | --- |
| `CASAMA_API_URL` | `--api`がないときのAPIアドレス |
| `CASAMA_CONFIG_DIR` | `~/.config/casama`の代わりに使う設定フォルダー |
| `CASAMA_EMAIL` | `login`と`signup`の`--email` |
| `CASAMA_PASSWORD` | `login`と`signup`のパスワード |
| `CASAMA_2FA_CODE` | `login`の2段階サインインのコード |
| `CASAMA_MODEL_KEY` | `credential add`のキー |
| `CASAMA_APP_KEY` | `--api-key`がないときの、`apps connect --method api_key`のAPIキー |
| `CASAMA_SECRET_VALUE` | `--value`がないときの、`secrets add`と`secrets fulfill`の値 |
| `CASAMA_SELFHOST_DIR` | `selfhost`のチェックアウト |
| `CASAMA_BACKUP_RECIPIENTS` | `selfhost backup --encrypt`のageの受信者 |
| `CASAMA_CLOUD_URL` | `--cloud`がないときの、`selfhost remote`のCasama Cloudのアドレス |
| `CASAMA_GALLERY_URL` | `--gallery`がないときの、`gallery`と`init --from-gallery`のギャラリーのアドレス |
| `CASAMA_GALLERY_PUBLIC_KEY` | `--public-key`がないときに、`gallery mirror`が`manifest.sig`の確認に使う公開鍵 |

## 終了コード

| コード | 意味 |
| --- | --- |
| 0 | 成功 |
| 1 | エラー（標準エラー出力に表示）、失敗した実行（`chat`、`runs watch`）、使えないキー（`credential test`）、エラーのあるファイル（`files import`） |
| 64 | 使い方の誤り：引数の不足や不明なオプション |
| 130 | 実行中にCtrl+Cを2回押した |

ほとんどの`selfhost`コマンドは、実行したプログラム（`docker`）の終了コードで終わります。

## 関連ページ

- [HTTP API](/develop/api)：CLIが呼び出すもの
- [Dart SDK](/develop/sdk)：CLIの土台になっているライブラリ
- [ファイルとしてのルーティンとスキル](/develop/workspace-files)
- [セルフホスト](/self-hosting/)
- [コンピューター](/guide/computers)
