# ギャラリーカタログの形式

Casamaの[ギャラリー](https://gallery.casama.ai)は項目のフォルダーで、[stackwares/casama-gallery](https://github.com/stackwares/casama-gallery)へのプルリクエストで誰でも追加できます。チェッカーがフォルダーをいくつかのJSONファイルにまとめ、Casamaのサーバー、アプリ、Web版のギャラリーがそれを読み込みます。このページでは、フォルダー、`item.json`の全フィールド、スキルのテスト、スターターセット、チェッカーが書き出すファイルについて説明します。同じ構成のフォルダーなら有効なカタログなので、自分のカタログを運用することもできます。

## フォルダー

各項目は、ID（英小文字、数字、ダッシュ）を名前にしたフォルダーです。

| 種類 | フォルダー | `item.json`と同じ場所のファイル | ライセンス |
| --- | --- | --- | --- |
| テーマ | `themes/<id>/` | `theme.json` | CC0-1.0、CC-BY-4.0 |
| 配色 | `schemes/<id>/` | `scheme.json` | CC0-1.0、CC-BY-4.0 |
| 壁紙 | `wallpapers/<id>/` | `wallpaper.json`と、その画像 | CC0-1.0、CC-BY-4.0 |
| スキル | `skills/<id>/` | `SKILL.md`、それが使うファイル、任意の`tests.json` | MIT、Apache-2.0 |
| アプリ | `apps/<id>/` | `app.json`、任意の`logo.svg` | CC0-1.0 |
| スターターボット | `bots/<id>/` | `bot.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| ルーティンのアイデア | `routines/<id>/` | `routine.json` | MIT、Apache-2.0、CC0-1.0、CC-BY-4.0 |
| プラグイン | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| スターターセット | `sets/<id>/` | `set.json` | CC0-1.0、CC-BY-4.0 |

種類ごとのドキュメント（`theme.json`、`app.json`、`bot.json`など）は、カタログの[README](https://github.com/stackwares/casama-gallery#readme)で説明しています。

### カバー画像

スキル、スターターボット、ルーティンのアイデア、プラグイン、スターターセットには、`item.json`と同じ場所に、任意で描かれたカバー画像`cover.webp`を置けます。本物のWebP画像で、正方形、1辺256〜1024 px、80 KB以下である必要があります。カバーは見た目のためだけのもので、項目の`files`、`sha256`、`size`には含まれません。そのため、追加や変更をしても項目のハッシュは変わらず、アップデートとしても表示されません。カバーがある場合、インデックスのレコードに`cover`（例：カタログのルートからの相対パス`"sets/founder-kit/cover.webp"`）が入り、サーバーはカタログ自身のアドレスでの絶対URLをアプリに渡します。アプリはギャラリーのカードと選択画面にカバーを表示します。

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| フィールド | 形 | ルール |
| --- | --- | --- |
| `name` | string | 1〜60文字。 |
| `author` | `{ name, url?, handle? }` | `name`は最大80文字、`url`はhttps。`handle`（`[a-z0-9-]`、最大39文字）は、作者の項目を1つの作者ページにまとめます。ない場合、項目は名前から作ったスラッグでまとめられます。 |
| `license` | string | 上記のその種類のライセンスのいずれか。 |
| `tags` | string[] | 最大8個。それぞれ`[a-z0-9-]`で最大24文字。 |
| `category`, `icon` | string | スキルのカタログのカテゴリー（スキルでは必須）と、Lucideのアイコン名。 |
| `featured` | boolean | おすすめとして表示されます。 |
| `pick` | string | 最大140文字：おすすめの理由。`featured: true`の場合のみ。 |
| `retired` | boolean | 一覧に表示されなくなります。追加済みの人はそのまま使えます。 |
| `replaced_by` | `{ type, id }` | 廃止した項目の場合に、代わりに使うもの。存在している必要があります。 |
| `version` | integer | 1から始まります。利用者にアップデートしてほしい変更をしたときに上げます。 |
| `added` | `YYYY-MM-DD` | **必須。** ギャラリーに加わった日。 |
| `updated` | `YYYY-MM-DD` | 任意。デフォルトは更新履歴の最新の日付、なければ`added`です。 |
| `changelog` | `[{ version, date, note, breaking? }]` | 新しい順で、バージョンは降順、先頭は`version`と同じにします。`version`が1より大きくなったら必須です。`note`は最大160文字。`breaking: true`にすると、アプリはアップデートの前に確認します。 |
| `examples` | string[] | 試せるプロンプトを1〜3個（各最大160文字）。スキル、アプリ、ボットで使います。 |
| `access` | object | 項目が触れられるもの。スキル、アプリ、ルーティン、ボット、プラグインで使います。下記をご覧ください。 |
| `needs` | `{ apps?, skills? }` | ルーティンやボットに先に必要なもの。下記をご覧ください。 |
| `inputs` | question[] | ルーティンやボットを追加するときの質問（最大6個）。下記をご覧ください。 |
| `remix_of` | `{ type, id }` | 元になったギャラリーの項目。存在している必要があります。 |
| `min_app`, `min_server` | `x.y.z` | 使用できるアプリまたはサーバーの最低バージョン。それより古いアプリでは非表示になり、古いサーバーでは除外されます。 |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | この期間中、季節の行に表示されます。年をまたいでもかまいません（`12-01`〜`01-06`）。 |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads`と`writes`：追加する人向けに書いた、各40文字以内の平易なフレーズを最大8個（「共有したファイル」「Wordファイルを作成・編集」など）。
- `runs_code`と`computer`：コードを実行するかどうかと、ボットのコンピューターが必要かどうか。スクリプト（`.py`、`.sh`、`.js`などのファイル）を含むスキルには常に両方が付き、`false`にするとエラーになります。
- `credits`：`none`、`low`、`medium`、`high`のいずれか。1回の実行にかかる費用の目安です。

アップデートで`access`が増える（新しい読み取りや書き込み、コードがなかったところにコードが加わる）と、アプリは違いを表示し、アップデートの前に確認します。

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps`はギャラリーのアプリIDか、組み込みのアプリID（`gmail`、`google_calendar`、`slack`、`github`など）です。`skills`はギャラリーのスキルIDです。項目をインストールするとスキルもインストールされ、各アプリの接続手順が案内されます。

### inputs

ルーティンやボットを追加するときの質問です。それぞれの回答が、ルーティンの`instructions_md`や、ボットの`persona`と`starters`の`{{key}}`に入ります。

| フィールド | ルール |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`、一意。 |
| `label` | 1〜60文字。 |
| `type` | `text`、`choice`、`time`（`HH:MM`、24時間制）、`timezone`（`Europe/Berlin`、`UTC`）のいずれか。 |
| `options` | `choice`のみ：各60文字以内の選択肢を2〜8個。 |
| `default` | 必須。1〜120文字で、型に合った値。フォームの初期値になり、質問に対応する前のサーバーではこの値が使われます。 |
| `help` | 任意。最大120文字。 |

`time`という名前の`time`型の質問は、ルーティンのスケジュールも設定できます。

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

すべてのプレースホルダーに対応する質問が必要で、すべての質問が使われている必要があります。回答に`{`や`}`は含められません。

## スキルのテスト

スキルのフォルダーには、1〜5件のケースを含む`tests.json`を置けます。

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt`は最大500文字、平易な言葉で書く評価基準の`expect`は最大300文字です。このファイルも、ほかと同じくスキルの一部です。Casamaのリポジトリでは、`node scripts/gallery-skill-tests.mts`がスキルを読み込んだ状態で各プロンプトを実行し、モデルに回答を`expect`と照らし合わせて確認させます（`OPENROUTER_API_KEY`が必要。モデルは`GALLERY_TEST_MODEL`と`GALLERY_JUDGE_MODEL`で選びます）。結果は`tested.json`に書き出されます。

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

現在のバージョンでテストに合格したスキルは、レコードに`tested: { version, date }`が付き、アプリでは**レビュー済み**と表示されます。

## スターターセット

`sets/<id>/set.json`は、よく一緒に追加される項目をまとめます。

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description`は最大200文字、`icon`はLucideの名前、項目は`app`、`skill`、`routine`、`bot`、`theme`、`scheme`、`wallpaper`、`plugin`のいずれかの種類で2〜12個です。どれもギャラリーにあり、廃止されていない必要があります。セットの`tags`（`item.json`内）は、オンボーディングでの照合語にもなります。やりたいことの説明とタグの言葉が重なるセットが提案されるので、セットにはタグを3つ以上付けてください。

## リスト

`lists/<id>.json`には、Casamaが組み込みの文面の代わりに読み込む内容が入ります（D-372）。これは項目ではないので、フォルダーや`item.json`はなく、`name`、`version`、`updated`の日付と、リストのフィールドだけがあります。読み込めないリストや省略されたフィールドは組み込みの文面に戻り、ギャラリーの文面はアプリで英語でのみ表示されます。

| ファイル | 内容 |
| --- | --- |
| `search-words.json` | `words`：ギャラリーの検索で追加で一致させる言葉。`{ "email": ["mail", "inbox"] }`の形で、キーごとに最大12個。アプリ、ボットの`gallery.search`、MCPサーバーが読み込みます。 |
| `welcome.json` | `focus`：ウェルカムチャットの選択肢で、固定のID（`email_calendar`、`work_projects`、`coding`、`research`、`sales`、`errands`、`health`、`other`）ごとに、`label`、`intro`、`first_task`（`label`、`placeholder`、`prefix`）、最大4つの`starters`（ボットのID）、最大4つの`apps`を持ちます。 |
| `starters.json` | 空の画面に表示する候補：`library`（`id`、`label`、`prompt`、Lucideの`icon`、`hue`を最大9個）、`tasks`と`support`（`id`、`text`を最大6個）。 |
| `app-curation.json` | 組み込みアプリ専用の表示用フィールド：`apps`（`id`、任意の`name`、`description`、`color`、`featured`）、`order`、`starter_apps`（空のチャット用に最大8個のID）。サインイン、スコープ、サーバーのアドレスはコードに残ります。 |

チェッカーは、これらを`{ type: "list", id, name, version, updated, document }`のレコードとして`lists.json`に書き出します。サーバーが`lists.json`を読むのはメインのギャラリーからだけで、追加したカタログからは読みません。

Casamaに組み込まれた26体のスターターボットも、それぞれのIDで`bots/`に入っていて、ギャラリー版が組み込み版より優先されます。

## パック

パックは、ほかのプラグインと同じように、レビュー済みのコミットに固定された`plugins/<id>/plugin.json`のエントリーとして掲載されます。そのコミットのフォルダーに`com.casama/pack.json`がある場合、サーバーはそれを中身（フォルダーから算出し、コミットごとにキャッシュ）とともに**パック**の棚に表示し、スターターセットも同じ棚に並びます。ディレクトリのパックをインストールすると、プラグインのエントリーの利用数と報酬に数えられます。形式については[パック](/develop/packs)をご覧ください。

## チェッカーが書き出すファイル

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| ファイル | 内容 |
| --- | --- |
| `index.json` | テーマ、配色、壁紙、スキル。 |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | そのほかの種類。種類ごとに1ファイル。 |
| `lists.json` | [リスト](#lists)。 |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | 声かけとセットアップのプロンプト：`{ schema: 1, items: [{ id, version, text }] }`（[プロンプト](#prompts)参照）。 |
| `prompts/versions.json` | 各プロンプトのバージョンと、そのテキストのsha256。テキストが変わると次のバージョンになります。 |
| `manifest.json` | 上記のすべてのファイルについての`{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }`。`created`はカタログ内で最新の`updated`の日付です。 |
| `manifest.sig` | CIで`node sign.mjs`によって書き出され、コミットはされません。 |

`index.json`には元からある4つの種類だけが入ります。それ以外の種類ができる前のアプリやサーバーは、それらを読めないためです。新しい種類にはそれぞれ専用のファイルがあります。どのリストファイルも`{ "schema": 1, "items": [...] }`で、各レコードは次のようになります。

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

フィールドは、項目にそれがある場合だけ現れます：`category`、`icon`、`description`、`requires`（外観がアプリに求めるもの）、`changelog`、`pick`、`examples`、`access`、`needs`、`inputs`、`remix_of`、`replaced_by`、`min_app`、`min_server`、`season`、`tested`。`document`は、カードやインストールが追加のリクエストなしで必要とするものです。質問のあるルーティンやボットではデフォルトの値が入り、`template`にはプレースホルダー付きのフィールドが残ります。`sha256`はフォルダー内のすべてのファイル（並べ替えたパス、長さ、バイト列）を対象とし、インストール時に確認されます。

## コーディングエージェント

`coding-agents.json`は、ボットが使える[コーディングエージェント](/guide/coding-agents)のリストです。Casamaが書いていて、外部からのプルリクエストは受け付けません。チェッカーは検証はしますが、書き換えることはありません。サーバーはこれをメインのギャラリーから、署名付きのマニフェストに含まれている場合にだけ読み込み、そうでなければ組み込みのリストを使います。サーバーが読めないエントリーや、`min_server`がサーバーより新しいエントリーはスキップされ、同じIDの組み込みのエントリーが使われます。

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command`には、`where`の場所（`my_computer`、`bot_computer`）ごとに1つのテンプレートがあります。使えるプレースホルダーは`{task}`、`{folder}`、`{result_file}`だけで、単語として使い、値はサーバーが引用符で囲みます。テンプレート内のどのコマンドも`bin`で始まります。引用符、`;`、`&&`、`||`、`|`、`2>&1`のようなリダイレクトは使えますが、`$`、バッククォート、ほかのプレースホルダーは使えません。
- `result`：`json_result`、`marker`（`{result_file}`と組み合わせる）、`json_field:<name>`、`stream_json`、`tail`のいずれか。
- 任意：`browser`（`claude`または`codex`。ブラウザーツールのフラグ）、`commits_for_agent`、`needs_folder`、`install`、`key_name`、`hint`、`exit_messages`、`min_server`。
- Claude Code、Codex、Cursor、Pi、T3 Code以外のエージェントは、コンピューターごとに一度「許可」が必要です。

## プロンプト

`prompts/<id>.md`には、ボットが声かけとセットアップの聞き取りで従うテキストが入っています（D-374）。サーバーは15分ごとにメインのカタログから`prompts.json`を読み込み（追加のソースからは読みません）、見つからないかチェックに失敗したプロンプトには組み込みの文面を使います。そのため、レビュー済みのプルリクエストで、デプロイなしにすべてのボットの動きを変えられます。

| ID | 用途 |
| --- | --- |
| `checkin.brief` | 朝のブリーフィング。 |
| `checkin.scan` | 声かけのスキャン。 |
| `checkin.setup_scan` | セットアップ後の最初のスキャンに追加されます。 |
| `checkin.reason.connection`, `checkin.reason.event` | アプリの接続やアプリの変更をきっかけに始まったスキャンに追加されます。 |
| `setup.guide` | セットアップの聞き取り。 |

コードが確認する部分はこれらのファイルに含まれておらず、含めることもできません。ブリーフィングの冒頭の行（「Write my morning brief for today.」）、スキャンの冒頭の行（「Check-in scan.」）、「Quiet day」と`NOTHING_NEW`の返信、セットアップのまとめの「You're all set.」です。サーバーがテキストの前後にこれらを追加し、それを含むファイルはチェッカーが拒否します。テキストは20〜8000文字です。

`node check.mjs`は、変更したプロンプトに次のバージョンを付けます。`--check`は、`prompts.json`か`versions.json`が古いと失敗します。プロンプトを変更するプルリクエストでは、実際のモデルに対してプロンプトの評価（`packages/evals/src/prompts.ts`、`.github/workflows/evals.yml`の`prompts`ジョブ）が実行されます。静かな日のブリーフィングが今でも「Quiet day」で始まること、空のスキャンが今でも`NOTHING_NEW`と返すこと、セットアップの聞き取りが今でもカードで始まることを確認します。毎晩も実行されます。手動で実行するには：

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## 署名

Casamaのサーバーは、`manifest.json`のバイト列そのものに対するbase64のEd25519署名である`manifest.sig`を、カタログの公開鍵で確認し、そのあと読み込む各JSONファイルをマニフェストのハッシュと照合します。自分のカタログに署名するには：

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY`はPKCS8のPEMか、base64の生の32バイトのシードです。公開鍵はbase64の生の32バイトです。秘密鍵はリポジトリではなく、CIのシークレットに保管してください。

## 関連ページ

- [ボットテンプレートの形式](/develop/bot-templates)
- [プラグイン](/develop/plugins)
- [AIエージェントで開発する](/develop/agents)：`casama-gallery`スキルが項目の追加を代わりに行います
