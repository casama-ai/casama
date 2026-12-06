# ボットテンプレートの形式

ボットテンプレートは、他の人がインポートできるボットを記述する1つのJSONファイルです。指示、スキル、ルーティン、連携して使うサービスを含みます。キー、シークレット、チャットは含まないので、公開して共有しても安全です。ファイルの拡張子は`.casama-bot.json`、形式の名前は`casama.bot`、バージョンは1です。

## テンプレートの入手方法

- **アプリからエクスポートする。** ボットの設定の**テンプレートとして共有**で、ファイルを保存するか共有リンクをコピーします。ボットのメモリーを含めるかどうかを選べます。
- **APIからエクスポートする。** `GET /v1/bots/{id}/export`は、見られるボットのテンプレートを返します。メモリーを含めるには`?memories=true`を付けます。これが効くのは、ボットを管理している人の場合だけです。
- **手で書く。** ただのJSONなので、下の完全な例から始めるとよいでしょう。

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## 完全な例

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## フィールド

| フィールド | 型 | 必須 | ルール |
| --- | --- | --- | --- |
| `format` | string | はい | 常に`"casama.bot"` |
| `version` | integer | はい | 常に`1` |
| `name` | string | はい | 1〜80文字 |
| `description` | string | いいえ | 最大300文字。テンプレートを探している人向けの1行の要約です。 |
| `persona_md` | string | はい | ボットの指示（Markdown）。最大20,000文字（空でもかまいません）。 |
| `autonomy` | string | はい | `ask_always`、`ask_risky`、`autonomous`のいずれか |
| `avatar` | stringまたはnull | いいえ | 組み込みのマスコット`mascot:<name>`、または`null` |
| `skills` | array | いいえ | 最大30。[スキル](#skills)を参照してください。 |
| `routines` | array | いいえ | 最大20。[ルーティン](#routines)を参照してください。 |
| `connections` | array | いいえ | 最大30。[接続](#connections)を参照してください。 |
| `memories` | array | いいえ | 最大200。[メモリー](#memories)を参照してください。 |

任意のリストは省略できます。リストがない場合は、何もないものとして扱われます。

### `autonomy`

ボットが確認なしにどこまで行えるか。[自律性と承認](/guide/autonomy)をご覧ください。

| 値 | 意味 |
| --- | --- |
| `ask_always` | 副作用のある操作の前には必ず確認します |
| `ask_risky` | デフォルト。高リスクの操作、有料のデータ検索、支払いの前と、外部の内容を読んだあとにデータを外に送る中リスクの操作の前に確認します |
| `autonomous` | 個人のコンピューターでの高リスクの操作の前にだけ確認します |

### `avatar`

組み込みのマスコットのいずれか：`mascot:cool`、`mascot:focused`、`mascot:giggly`、`mascot:lovey`、`mascot:shy`、`mascot:sleepy`、`mascot:starry`、`mascot:thinker`、`mascot:winky`、`mascot:wow`。`mascot:`で始まらないものはインポート時に削除され、アップロードした画像はエクスポートされません。

### スキル

ボット独自のスキルで、オープンな[Agent Skills](https://agentskills.io)の形式です。[スキル](/guide/skills)をご覧ください。

| フィールド | 型 | 必須 | ルール |
| --- | --- | --- | --- |
| `name` | string | はい | 英小文字、数字、`-`、`_`。先頭は英字か数字で、最大63文字 |
| `description` | string | はい | 1〜300文字。ボットはスキルを選ぶときにこれを読むので、いつ使うものかを書いてください。 |
| `body_md` | string | はい | スキルの指示。最大50,000文字 |
| `files` | array | いいえ | スキルが使うファイル。最大60個 |

各ファイル：

| フィールド | 型 | 必須 | ルール |
| --- | --- | --- | --- |
| `path` | string | はい | 英字、数字、`.`、`_`、`-`、`/`からなる相対パス。`..`は使えません |
| `content_base64` | string | はい | ファイルのバイト列をbase64でエンコードしたもの。デコード後で1ファイルあたり最大1 MB。 |
| `executable` | boolean | いいえ | 実行可能ビットを保持します（デフォルトは`false`） |

1つのスキルのファイルは合計5 MBまでです。スキル内のスクリプトは、ボット自身のサンドボックス化されたコンピューター上でのみ実行され、Casamaのサーバー上で実行されることはありません。

### ルーティン

繰り返しのスケジュールです。[ルーティン](/guide/routines)をご覧ください。

| フィールド | 型 | 必須 | ルール |
| --- | --- | --- | --- |
| `name` | string | はい | 1〜120文字 |
| `instructions_md` | string | はい | 毎回やること。1〜20,000文字 |
| `schedule_cron` | string | はい | 標準的な5フィールドのcron式。例：`0 9 * * 1`（毎週月曜日の9:00） |

ファイルにはタイムゾーンが含まれず、ルーティンはインポートした人のタイムゾーンで実行されます。終了条件（`ends_at`や`max_runs`）も引き継がれないので、インポートしたルーティンは誰かが設定するまで繰り返されます。

エクスポートには、cronスケジュールを持つすべてのルーティン（一時停止中のものも含む）が含まれます。ただし声かけは、ボットの声かけ設定に属するので除きます。インポートしたルーティンはオンの状態で始まります。

### 接続

ボットが連携して使うサービスです。インポートする人が何を接続すればよいかわかるように含めます。名前だけで、認証情報、トークン、アドレスが引き継がれることはありません。

| フィールド | 型 | ルール |
| --- | --- | --- |
| `kind` | string | 接続の種類（`mcp`、`openapi`、`composio`、`a2a`など）。最大40文字。 |
| `name` | string | エクスポート元のワークスペースでの接続の名前。最大120文字。 |

### メモリー

エクスポートする人が含めることを選んだ場合にだけ存在します。

| フィールド | 型 | ルール |
| --- | --- | --- |
| `kind` | string | `fact`、`episode`、`summary`、`preference`のいずれか |
| `content` | string | 1〜8,000文字 |

エクスポートには、ピン留めしたものと重要なものを先頭に、最大200件のメモリーが含まれます。

## テンプレートに含まれないもの

次のものをCasamaがテンプレートに書き込むことはなく、インポート時にも読み込みません。

- モデルのキー、シークレット、OAuthトークンなどの認証情報
- モデルの選択（インポートする人がキーとモデルを選びます）
- チャットと会話の履歴
- ボットのコンピューター上のファイル
- アップロードしたアバター画像
- ワークスペース全体で共有されているスキル、オフにしたスキル、繰り返しのスケジュールではないルーティン（Webhook、1回限り、その他のトリガー）

## テンプレートをインポートする

アプリで**ボット → ボットをインポート**を開いてファイルを選ぶか、共有リンク（`https://<your app>/import/<token>`）を開きます。Casamaが指示、スキル、ルーティン、接続、メモリーの件数をプレビューするので、モデルのキーとモデルを選び、ルーティンとメモリーを取り込むかどうかを決めます。

APIからは`POST /v1/bots/import`を使います。

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| フィールド | 必須 | 意味 |
| --- | --- | --- |
| `org_id` | はい | ボットを作成するワークスペース |
| `template` | はい | テンプレートファイルの内容 |
| `credential_id` | はい | そのワークスペースのモデルのキー |
| `model` | はい | そのキーでボットが使うモデルID |

Casama Cloudと、課金とCasama独自のモデルアップストリームが有効なサーバーでは、新しいボットは代わりにサーバーのクラウドモデルとクレジットを使います。`credential_id`と`model`は引き続き必須ですが、置き換えられます。 | `include_routines` | いいえ | ルーティンを作成します（デフォルトは`true`） | | `include_memories` | いいえ | メモリーを追加します（デフォルトは`true`） |

`201 Created`を返します。

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

インポートで行われること：

- **最初にチェックします。** ファイルは上のスキーマに一致する必要があり（`validation_failed`が問題点を一覧表示します）、すべてのスキルのファイルが上限と照合され、すべてのルーティンのcronスケジュールが検証されます。問題があると、何も作成されずにインポートが止まります（`skill_too_large`、`skill_bad_path`、`invalid_cron`）。
- **新しいボットを作成します。** 所有者は自分で、テンプレートの名前、指示、自律性、マスコットと、選んだキーとモデルを使います。課金が有効な場合は、プランのボット数の上限に数えられます。
- **スキルを追加します。** ファイルと実行可能ビットも含みます。
- **ルーティンを追加します**（`include_routines`の場合）。タイムゾーンはプロフィールのもの、未設定ならUTCです。
- **メモリーを追加します**（`include_memories`の場合）。
- **何も接続しません。** `connections_to_add`に、自分で接続するサービスが一覧表示されます。[接続](/guide/connections)をご覧ください。

インポートは常に新しいボットを作成し、既存のボットを変更することはありません。よくあるエラー：`forbidden`（そのワークスペースでボットを作成できない）、`credential_not_found`（キーがそのワークスペースにない）、プランのボット数の上限。

## OpenClawやHermes Agentのエージェントを変換する

`POST /v1/agent-imports`は、OpenClawまたはHermes Agentのフォルダーを読み込み、確認用の`casama.bot`テンプレートを返します。この時点では何も作成されません。フォルダーはZIPかファイルのリストとして送ります（最大50 MB、3,000ファイル）。

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| レスポンスのフィールド | 意味 |
| --- | --- |
| `id` | インポートの識別子。残りのファイルをあとでコピーするのに使います |
| `kind` | `openclaw`または`hermes` |
| `template` | `POST /v1/bots/import`ですぐに使える`casama.bot`テンプレート |
| `sources` | 各スキル、ルーティン、メモリーの出どころ。テンプレートと同じ順序です |
| `leftovers` | どこにも対応しなかったファイルと、そのサイズ |
| `skipped` | 読み込まなかったファイル（キー、設定、セッション、ログ）と、その理由 |
| `notes` | 除外または切り詰めたもの。例：一時停止中のジョブ、20,000文字を超えるペルソナ |

`template`から不要なものを取り除き、上と同じように`POST /v1/bots/import`に送ります。残りのファイルを新しいボットのコンピューターの`~/imported/openclaw/`か`~/imported/hermes/`にコピーするには、`{"bot_id": "..."}`を付けて`POST /v1/agent-imports/{id}/files`を呼び出します（ボットを管理する人向け）。ボットにまだコンピューターがない間は`409`が返ります。アップロードしたものは1日保持されます。それぞれの種類が何に対応するかは、[エージェントをインポートする](/guide/sharing#import-an-agent)をご覧ください。

## Grok Bot、Muse、Dots、Duet、Hark、Instinctから貼り付けた設定を変換する

`GET /v1/bot-imports/paste/prompt?source=grok_bot`は`{prompt, version}`を返します。古いボットに自分の設定を説明させるために送るプロンプトです。`source`は`grok_bot`、`muse`、`dots`、`duet`、`hark`、`instinct`、`other`のいずれかです。ボットの返信を`POST /v1/bot-imports/paste`に送ります。

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

エージェントのインポートと同じフィールドを返します。`kind`にはソースが入り、`leftovers`と`skipped`のファイルはありません。何も保存されず、`id`は仮の値にすぎません。100,000文字までのテキストは、モデルを呼び出さずに読み込まれます。キーのように見える行は最初に削除され、形式に従っていないテキストはテンプレートの`persona_md`になります。インポートするものが何もない場合は`400 import_empty`を返します。形式については[ボットの設定を貼り付ける](/guide/sharing#paste-a-bot-s-setup)をご覧ください。

## 共有リンク

`POST /v1/bots/{id}/share`（ボットを管理する人向け）は、テンプレートのスナップショットを保存してリンクを返します。

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days`は1〜365（デフォルトは30）、または期限のないリンクなら`null`です。同じCasamaサーバーにサインインしている人なら、どのワークスペースからでもリンクを開いてスナップショットをプレビューし、インポートできます。`GET /v1/bot-shares/{token}`がそれを返します。あとでボットを編集してもスナップショットは変わらないので、最新のものにするにはもう一度共有してください。

## 制限

| 項目 | 上限 |
| --- | --- |
| 名前 | 80文字 |
| 説明 | 300文字 |
| 指示（`persona_md`） | 20,000文字 |
| スキル | テンプレートあたり30 |
| スキルの本文 | 50,000文字 |
| スキルあたりのファイル数 | 60 |
| ファイルサイズ | 1ファイル1 MB、スキルあたり5 MB |
| ルーティン | テンプレートあたり20 |
| 接続 | テンプレートあたり30 |
| メモリー | テンプレートあたり200件、各8,000文字 |
| 共有リンクの有効期限 | 1〜365日、または無期限 |

## 関連ページ

- [ボット](/guide/bots)
- [スキル](/guide/skills)
- [ルーティン](/guide/routines)
- [共有](/guide/sharing)
- [ファイルとしてのルーティンとスキル](/develop/workspace-files)：ワークスペースのルーティンとスキルをMarkdownファイルとして扱う
