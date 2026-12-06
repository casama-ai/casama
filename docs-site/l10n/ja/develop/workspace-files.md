# ファイルとしてのルーティンとスキル

ワークスペースのルーティンとスキルは、すべてMarkdownファイルとして扱えます。フォルダーにエクスポートし、好きなエディターで編集し、変更をプルリクエストでレビューして、インポートし直せます。または、GitHubリポジトリを接続して、Casamaに両方を同期させることもできます。

エクスポート、インポート、Git同期は、ワークスペースのオーナーと管理者向けです。ファイルはワークスペースのすべてのボットに関わるためです。

## フォルダーの構成

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

ボットのフォルダーは、ボットの名前（小文字、ダッシュ区切り）で名付けます。`workspace/`は、ワークスペース全体で共有するスキル用に予約されています。

### casama.json

フォルダーとボットを結び付ける索引です。

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

インポート時、フォルダーは`casama.json`の`id`でボットと照合されます。そこで一致しない場合（または`casama.json`がない場合）、Casamaはフォルダー名をボットの名前と照合します。`casama.json`にIDが残っていれば、アプリでボットの名前を変えても結び付きは切れません。

### ルーティンファイル

`<bot>/routines/<name>.md`：`---`の行の間にフロントマター、そのあとに指示を書きます。

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| フィールド | 必須 | 意味 |
| --- | --- | --- |
| `id` | いいえ | ルーティンのID。エクスポート時にCasamaが書き込みます。新しいルーティンでは省略してください。 |
| `name` | はい | 最大120文字 |
| `schedule` | `schedule`トリガーの場合 | 5フィールドのcron式。ほかのトリガーでは`null` |
| `run_at` | `once`トリガーの場合 | 1回限りのルーティンが実行される日時。例：`2027-01-15T09:00:00.000Z`。[1回限りのルーティン](#one-time-routines)をご覧ください。 |
| `timezone` | いいえ | IANAのタイムゾーン。例：`America/Chicago`。デフォルトは`UTC`です。 |
| `trigger` | いいえ | `schedule`（デフォルト）、`once`、`webhook`、`github`、`calendar_event`、`message`、`device`のいずれか |
| `calendar`, `message`, `device` | それらのトリガーの場合 | トリガーの設定。[イベントトリガー](#event-triggers)をご覧ください。 |
| `enabled` | いいえ | `true`（デフォルト）または`false` |
| `notify` | いいえ | 実行時に通知するかどうか：`true`（デフォルト）または`false` |
| `ends_at` | いいえ | ルーティンが自動でオフになる日時。終わらせない場合は`null`。`once`では使えません。 |
| `max_runs` | いいえ | 自動でオフになるまでの残りの実行回数（1〜10,000）、または上限なしなら`null`。`once`では使えません。 |

フロントマターのあとの本文が指示です。必須で、最大20,000文字です。

#### 1回限りのルーティン

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

エクスポートでは、予定されている実行を`run_at`として書き、ルーティンが実行済みなら`null`を書きます。インポート時、`run_at`があると実行の日時が変わります。`run_at`がない（または`null`の）場合は予定されている実行が保たれるので、指示を編集してもキャンセルされません。1回限りのルーティンをオンにするには、未来の`run_at`が必要です。`trigger`を`schedule`と`once`の間で変えると、アプリと同じく、繰り返しと1回限りが切り替わります。

#### イベントトリガー

カレンダー、メッセージ、デバイスのルーティンは、トリガーにちなんだ名前のキーの下に設定を持ちます。`calendar_event`は`calendar`、そして`message`と`device`です。エクスポートでは1行のJSON（これはYAMLでもあります）として書き出され、フィールドはAPIの[`calendar`、`message`、`device`のフィールド](/develop/api)と同じです。

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

手で書く場合は、インデントしたマップも使えます。

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

インポートではAPIと同じようにチェックされます。メッセージのルーティンにはフィルターが1つ以上必要で、到着と出発には`place`が、通知のルーティンには`app`が、ファイルのルーティンには`folder`が必要です。カレンダーのルーティンの`integration_id`は、このワークスペースで接続済みのカレンダーでなければなりません（そのため、別のワークスペースのカレンダーのルーティンは、先にIDを変える必要があります）。デバイスのルーティンは特定の人のスマートフォンやコンピューターに従うので、Git同期では作成できません。アプリかCLIからインポートしてください。

#### ルーティンが終わるとき

`ends_at`と`max_runs`は、アプリの**終了条件**や`PATCH /v1/routines/{id}`と同じように動きます。

- エクスポートでは、`once`以外のすべてのルーティンに両方を書き出し、終了条件がない場合は`null`にします。
- インポート時、`null`は終了条件を削除し、キーがない場合はそのまま保ちます（終了条件ができる前のファイルには含まれていないためです）。
- 変更した`max_runs`はインポート時点から数えるので、`max_runs: 3`はあと3回の実行を意味します。変更していない場合は、そのまま数え続けます。
- `ends_at`を過ぎたルーティンや、`max_runs`回実行し終えたルーティンはオン（`enabled: true`）にできません。そのファイルは`errors`で報告され、ファイルで終了日時を延ばすか、回数を増やすか、削除するまで、ルーティンはオフのままです。一時停止中のルーティンは過去の`ends_at`を持っていてもかまわないので、終了したルーティンをエクスポートしたものは、そのままインポートし直せます。

::: warning WebhookとGitHubのトリガー
WebhookやGitHubのルーティンには、アプリでしか表示されないシークレットが必要なので、ファイルから作成したり、ルーティンをそれらに切り替えたりはできません。アプリかAPIで作成してください（[Webhook](/develop/webhooks)参照）。作成後は、ほかのルーティンと同じように、ファイルで名前、指示などのフィールドを更新できます。
:::

::: tip トリガーを変更する
ファイルでは、ルーティンを`schedule`と`once`の間で切り替えられます。カレンダー、メッセージ、デバイス、Webhook、GitHubのルーティンは、トリガーの種類を変えられません（設定は変更できます）。種類を変えるには、新しいルーティンを作成してください。
:::

### スキルファイル

1つのボットのスキルなら`<bot>/skills/<name>/SKILL.md`、ワークスペースのすべてのボットが持つスキルなら`workspace/skills/<name>/SKILL.md`です。通常の[Agent Skills](https://agentskills.io)の`SKILL.md`に、Casama独自の`id`と`enabled`を加えたものです。

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| フィールド | 必須 | 意味 |
| --- | --- | --- |
| `name` | はい | 英小文字、数字、`-`、`_`で最大63文字。フォルダーの名前と一致させる必要があります。 |
| `description` | はい | スキルを使う場面。Casamaは最初の300文字を保持します。 |
| `id` | いいえ | エクスポート時に書き込まれます |
| `enabled` | いいえ | `true`（デフォルト）または`false` |

本文はスキルの指示です（最大50,000文字）。スキルのフォルダーにあるほかのファイルもすべて一緒に送られ、ボットは自分のコンピューターでそれを見つけます。この方法でインポートしたファイルには実行可能の印が付かないので、スクリプトはインタープリターから起動してください（`bash scripts/check.sh`、`python3 tool.py`）。[スキル](/guide/skills)をご覧ください。

### 含まれないもの

エクスポートでは、[プラグイン](/develop/plugins)でインストールしたスキル（プラグインのほうを変更してください）と、Casamaが管理する声かけのルーティンはスキップされます。アーカイブしたボットはエクスポートされません。

ルーティンファイルには、ルーティンの実行回数（`max_runs`に向けて何回実行したか）、Webhookのシークレット、GitHubのルーティンのイベントの一覧は含まれません。これらはそのまま保たれます。

## エクスポート

**アプリで：** ワークスペース設定 → **ファイルとしてのルーティンとスキル** → **ファイルとしてエクスポート**でZIPを保存します。

**CLIで：**

```sh
casama files export ./casama-files --org acme
```

**APIで：** `POST /v1/orgs/{id}/files/export`は、同じファイルを1つのZIPと、1つずつのファイルの両方で、base64エンコードして返します。

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## インポート

**アプリで：** ワークスペース設定 → **ファイルとしてのルーティンとスキル** → **ファイルをインポート**でZIPを選び、プレビュー（新規、変更、変更なし）を確認してから**適用**を押します。

**CLIで：**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLIは、`.git`のように名前が`.`で始まるファイルとフォルダーをスキップします。

**APIで：** `POST /v1/orgs/{id}/files/import`は、ZIPかファイルのリストのどちらかを受け取ります。

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| フィールド | 意味 |
| --- | --- |
| `zip_base64` | フォルダーのZIPをbase64エンコードしたもの。すべてのファイルが1つの最上位フォルダーに入っていて、その中に`casama.json`があるZIPも使えます。 |
| `files` | ZIPの代わりに：`[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true`にすると、何も変更せずに、何が変わるかを確認できます |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### インポートの判断方法

- **照合。** ルーティンは`id`で、なければボットと名前で照合されます。スキルはボットと名前で照合されます。
- **変更。** 変更したファイルはそのルーティンやスキルを更新し、新しいファイルは新しく作成します。スケジュールやタイムゾーンを変えると、次の実行の日時が変わります。
- **何も削除されません。** ファイルを削除してインポートしても、ルーティンやスキルは残ります。削除はアプリで行ってください。（Git同期は違います。下記をご覧ください。）
- **不正なファイルはスキップされます。** フロントマター、cron、タイムゾーン、名前、トリガーの設定、終了条件（上記のとおり）、スキルのフォルダーが名前と一致するかどうか、すべてのファイルがチェックされます。問題は`errors`に一覧表示され、ほかのファイルは適用されます。エラーがあると、CLIは終了コード1で終わります。
- **プラグインのスキルはそのままです。** プラグインから来たスキルのファイルは、エラーとして報告されます。

## Git同期

Git同期は、ワークスペースのルーティンとスキルをGitHubリポジトリと双方向に同期します。アプリでルーティンを編集するとCasamaが変更をコミットし、リポジトリに変更をプッシュするとCasamaがそれを適用します。

### 設定する

1. **GitHubのトークンを追加します。** ワークスペースのシークレットに、`GITHUB_TOKEN`という名前で、ホスト`api.github.com`に許可したシークレットを追加します。トークンは、リポジトリにプッシュしてプルリクエストを作成できるものにしてください。
2. **リポジトリを接続します。** ワークスペース設定 → **ルーティンとスキルのファイル管理** → **Git同期**で、リポジトリ（`owner/name`）、ブランチ（デフォルトは`main`）、任意でリポジトリ内のフォルダーを入力します。またはAPIを使います。

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Webhookを追加します。** 最初の設定で、`webhook_url`と`webhook_secret`が一度だけ表示されます。リポジトリの**Settings → Webhooks**で、そのペイロードURLとシークレット、コンテンツタイプ`application/json`を指定して、pushイベントのWebhookを追加します。[Git同期のWebhook](/develop/webhooks#git-sync-webhook)をご覧ください。

Webhookは任意ですが、あるとリポジトリからの変更が10分以内ではなく1分以内に届きます。

### 同期の仕組み

同期のたびに、すべてのファイルについて3つの版を比べます。前回同期したもの、Casamaに今あるもの、ブランチに今あるものです。

| 変更された場所 | 結果 |
| --- | --- |
| Casamaだけ | Casamaが変更をブランチにコミットします |
| リポジトリだけ | Casamaがファイルをチェックして適用します。不正なファイルは報告され、直されると再試行されます。 |
| 両方 | Casamaは自分の版を保ち、`casama/sync-...`ブランチでそれを含むプルリクエストを作成します。それをマージすると両方がそろいます。 |

- **タイミング。** Casamaでの変更は約1分以内に同期されます。Casamaは10分ごとにもリポジトリを確認し、プッシュのWebhookがあると次の1分で確認します。アプリの**今すぐ同期**（または`POST /v1/orgs/{id}/git-sync/run`）でも同じことができます。
- **インポートと同じルール。** Git同期は、上記のチェックを行ってリポジトリのファイルを適用するので、プッシュでも、終了日時を過ぎたルーティンや実行回数を使い切ったルーティンをオンにすることはできません。
- **削除。** インポートと違い、Git同期では、リポジトリからファイルを削除するとルーティンやスキルも削除されます（`id`を持つファイルのみ）。
- **移動。** リポジトリ、ブランチ、フォルダーを変えると、初めて同期するときのように最初からやり直します。

`GET /v1/orgs/{id}/git-sync`は状態を表示します：`last_synced_at`、`last_commit`、`last_error`（不正なファイルやその他の問題）、プルリクエストが確認を待っているときは`open_pr_url`。`has_token`は`GITHUB_TOKEN`シークレットが設定済みかどうかを示します。`DELETE /v1/orgs/{id}/git-sync`は同期を止め、リポジトリはそのまま残ります。

## 制限

| 項目 | 上限 |
| --- | --- |
| ルーティンの名前 | 120文字 |
| ルーティンの指示 | 20,000文字 |
| スキルの名前 | 63文字 |
| スキルの説明 | 300文字まで保持 |
| スキルの本文 | 50,000文字まで保持 |
| APIでのインポートの`files`リストのファイル数 | 5,000 |
| 利用できる人 | ワークスペースのオーナーと管理者 |

## 関連ページ

- [ルーティン](/guide/routines)
- [スキル](/guide/skills)
- [Webhook](/develop/webhooks)
- [ボットテンプレートの形式](/develop/bot-templates)：1つのボットを共有できるファイルにする
- [CLI](/develop/cli#routines-and-skills-as-files-files)
