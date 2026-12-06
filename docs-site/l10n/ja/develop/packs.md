# パック

パックは、ボットのスキルとツール以上のものをまとめた[プラグイン](./plugins.md)です。ボット全体、ルーティン、接続するアプリ、ワークスペースのスキル、外観を、1回のインストールで設定します。中身はGitHub上の1つのAgent Plugins 1.0のフォルダーのままです。追加部分は`com.casama/`フォルダーにあり、この形式を読むほかのアプリはそれを無視するので、パックはほかの場所でも普通のプラグインとして動きます。

パックは、ギャラリーの**パック**の棚で見つけるか、**ギャラリー > リンクからパックを追加**にGitHubのリンクを貼り付けて追加します。インストールの前に、すべてのボット、スキル、ルーティン、アプリ、外観が表示され、不要なもののチェックを外し、パックの質問に答え、アクセスできる範囲を確認できます。Casamaは、プレビューしたコミットをそのままインストールします。

例の[`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack)から始めるか、ひな形を作ります。

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## フォルダー

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| フィールド | できること |
|---|---|
| `format`, `version` | 常に`"casama.pack"`と`1`。新しいバージョンは、古いサーバーでは誤って読まれずに拒否されます |
| `title` | 表示される名前。最大64文字。ない場合は、プラグインの`name`を読みやすくしたもの（`stand-up-kit` → 「Stand up kit」）になります。アップデートの際のパックの識別には、引き続きプラグインの`name`が使われます |
| `icon` | 棚に表示するLucideのアイコン名 |
| `summary` | 1行、最大160文字 |
| `inputs` | インストール時の質問を最大6個、ギャラリーの形式（`text`、`number`、`time`、`choice`など）で。ペルソナ、最初のメッセージの候補、ルーティンの指示とスケジュールの`{{key}}`に回答が入ります。`time`の回答では`{{key.hour}}`と`{{key.minute}}`も使えます |
| `needs.apps` | パックと相性のよい組み込みまたはギャラリーのアプリ。インストール後に接続するよう案内されます |
| `includes` | 一緒にインストールされるギャラリーの項目（`skill`、`app`、`routine`、`bot`、`theme`、`scheme`、`wallpaper`、`plugin`）を最大12個、または`url`と`commit`で指定する別のプラグイン |
| `workspace_skills` | `skills/`のスキルのうち、ボットではなくワークスペース全体に入れるもの。どのボットも指定していないスキルもワークスペースに入ります |
| `examples` | 棚に表示する、頼めることの例を最大3個 |

対応する質問のないプレースホルダーがあると、パックは拒否されます。どこにも使われない質問は警告になります。カードのファイル（`com.casama/cards/`）はインストール時には埋められず、その`{{result…}}`のバインディングは、ツールが実行されるたびにその結果で埋められます（[ツール用のカード](./plugins.md#cards-for-your-tools)）。

### ボット

`com.casama/bots/<id>.json`は、ギャラリーのボットの形式に、ボットがパックから受け取るものを加えたものです。

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills`は`skills/`の下のフォルダーを、`routines`は`com.casama/routines/`の下のファイルを、`tools`は`mcp.json`のサーバーを指定します。ツールを指定したボットはプラグインのサーバーを受け取ります。どのボットも指定していない場合は、パックのすべてのボットが受け取ります。
- `autonomy`は`ask_always`か`ask_risky`です。パックのボットが完全に自律した状態で始まることはありません。`autonomous`は警告とともに`ask_risky`に下げられます。
- `rules`は、ボットができることを狭めるだけです。`ask`（先に確認する）か`hand_off`（人が行う）で、`tool`、`group`、`category`（`send`、`pay`、`delete`、`publish`、`share`、`sign_in`）で照合します。許可するルールはスキップされます。最大20個。
- `knowledge`は、ボットが読むソースを最大5個指定します：`website`（`https`のアドレス。`max_pages`は最大200、デフォルトは20）または`github`（`github.com`のリポジトリ）。毎日同期されて少し費用がかかるので、プレビューにはページ数が表示されます。

### ルーティン

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

ルーティンは、それを挙げているボット、なければその人が選んだボット、それもなければパックの最初のボットで実行されます。Casamaがレビューしていないパックのルーティンは、オフの状態で始まります。

### アプリと外観

`com.casama/apps/<id>/app.json`は、ギャラリーのアプリの形式に`name`を加えたものです。パックのアプリは、`<pack>.<id>`としてそのワークスペースのアプリ一覧に加わります。別のホストと通信する組み込みアプリやギャラリーのアプリと同じ名前は使えません。

外観は、ギャラリーのテーマ、配色、壁紙のファイルに`name`を加えたものです。インストール後にデバイス上で提案されますが、勝手に誰かの外観を変えることはありません。

## アクセスできる範囲

プレビューと`plugin-check`は、作者の申告ではなくファイルから次のことを割り出します。

- コードを実行するかどうか、実行するならいくつのボットのコンピューターで実行するか
- サーバー、アプリ、ナレッジが通信するすべてのホスト
- 求めるシークレットと設定
- デフォルトの回答で、ルーティンが週に何回スケジュール実行されるか
- ボットが読むナレッジソースとページの数

アクセス範囲が広がるアップデート（新しいホスト、シークレット、サーバー）は、インストール前にもう一度確認します。

## インストール、アップデート、削除

- **インストール**すると、通常のボット、スキル、ルーティン、接続が作られます。ボットには、自分で作ったボットと同じ上限とモデルのポリシーが適用されます。ワークスペースのスキルには管理者が必要で、それ以外の人の場合はメモ付きでスキップされます。ワークスペースのギャラリーのルール（**設定 > ギャラリー**）が適用され、ディレクトリのパックはプラグインのエントリー（`plugin/<id>`）、リンクはリポジトリ（`repo/<owner>:<repo>`）、ファイルや共有リンクは名前（`pack/<name>`）で判定されます。管理者の承認が必要な場合は、リクエスト全体が承認を待ちます。
- **アップデート**では、すべてのボット、スキル、ルーティン、アプリ、外観、サーバーの差分が表示されます。自分で編集した部分は、パックの版を選ばない限りそのまま残ります。新しいバージョンで削除されたものは、手元に残ります。
- **削除**すると、パックのツールと、自分で変更していない項目が削除されます。ボットは削除を指定しない限り残り、自分で編集したものも残ります。

## パックとして共有する

誰でもボットをパックにできます。アプリの**パックとして共有**、`casama packs export`、または`POST /v1/orgs/{id}/packs/export`を使います。ボットのペルソナ、スキル（ファイルを含む）、スケジュールされたルーティン、使っているアプリ（名前のみで、サインイン情報は含みません）、プラグイン（リンクとコミット）、任意でこのデバイスの外観が書き出されます。メモリー、チャット、ファイル、シークレットは含まれません。共有の前に、すべてのファイルについて、キーのように見えるものとワークスペースのシークレットの値がスキャンされます。

共有リンク（`POST /v1/orgs/{id}/packs/share`）は、サインインしている人なら誰でも30日間使え、途中で終了したり報告したりできます。

## チェックする

```sh
npx @casama/plugin-check my-kit --strict
```

パックのボット、スキル、ルーティン、アプリ、外観、ルール、質問、アクセス範囲を表示し、Casamaが拒否するものがあれば失敗します。`casama init`で作られるGitHubのワークフローは、プッシュのたびに同じチェックを実行します。

## API

| | |
|---|---|
| `POST /v1/packs/preview` | パックが追加するもの：`url`（と`commit`）、`gallery_id`、`share_token`、`files`のいずれかを渡します |
| `POST /v1/packs` | インストール：同じソースに加えて`skip`、`inputs`、`secrets`、`settings`、`bot_id`、`routines_on`。インストール済みなら201、管理者待ちなら202 |
| `GET /v1/packs?org_id=` | インストール済みのパック。各項目と、自分で編集したかどうか |
| `GET`/`POST /v1/packs/{id}/update` | 新しいバージョンの差分。`commit`、`take_theirs`、`confirm_reach`で適用します |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | 削除 |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | パックとして共有 |
| `GET`/`DELETE /v1/pack-shares/{token}` | 共有リンクのプレビュー、リンクの終了 |
| `GET /v1/gallery/packs` | パックの棚 |

ほかにも、[CLI](./cli.md)の`casama packs preview|install|list|update|remove|export`、[TypeScriptクライアント](./typescript.md)の`client.packs`、[Dart SDK](./sdk.md)の`client.packs`、MCP経由の`list_packs`、`preview_pack`、`install_pack`があります。

## 制限

ボット5体、スキル30個、ルーティン20個、アプリ12個、外観12個、同梱項目12個、質問6個、ルール20個、ボットあたりのナレッジソース5個。フォルダー全体にはプラグインの上限（400ファイル、10 MB）が適用されます。
