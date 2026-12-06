# Webhook

Webhookを使うと、ほかのサービスからCasamaの作業を始められます。主な種類は**ルーティンのWebhook**で、スケジュールではなくHTTPリクエストをトリガーにするルーティンです。GitHubからプッシュや新しいIssueのときに呼び出したり、自分のシステムから何か起きたときに呼び出したりでき、ボットはリクエストの本文をコンテキストとして受け取ります。

このページでは、Casama**に届く**Webhookについて説明します。どれもHMAC署名で確認されるので、シークレットを知っている送信者しか何も起動できません。

## ルーティンのWebhook

2種類あります。

| トリガー | URL | 署名ヘッダー |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256`（GitHubが送信） |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature`（自分で計算） |

どちらも同じ署名を使います。`sha256=`に続けて、ルーティンのシークレットを鍵にした、生のリクエスト本文のHMAC-SHA256の16進表記です。

### 作成する

アプリでルーティンを作成し、WebhookまたはGitHubのトリガーを選びます（[ルーティン](/guide/routines)参照）。またはAPIを使います。

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

レスポンスはルーティンで、**この1回だけ**表示される2つのフィールドが加わります。

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

シークレットは安全な場所に保管してください。Casamaは保管庫に保存し、二度と表示しません。なくした場合は、新しいルーティンを作成してください。

GitHubのルーティンでは、`"trigger": "github"`と、任意で`"events"`を設定します。受け付けるGitHubのイベント名で、たとえば`["push", "issues"]`です（最大20個）。`events`がない場合は、どのイベントでも実行が始まります。

Webhookのルーティンは、自動で終わるようにもできます。`ends_at`（オフセット付きの時刻）を加えるとその時刻に完全にオフになり、`max_runs`（1〜10,000）を加えるとその回数だけ実行したあとにオフになります。どちらも、あとから`PATCH /v1/routines/{id}`で変更・削除でき、`null`で削除されます。**今すぐ実行**で手動で始めた実行は、`max_runs`に数えられません。

::: tip プロキシの背後にある場合
`webhook_url`は、リクエストが届いたアドレスから作られます。APIがプロキシの背後にある場合は、URLを人に渡す前に、公開アドレスになっていることを確認してください。
:::

### GitHub

リポジトリ（または組織）で、**Settings → Webhooks → Add webhook**を開き、次のように入力します。

| フィールド | 値 |
| --- | --- |
| Payload URL | ルーティンの`webhook_url` |
| Content type | `application/json` |
| Secret | ルーティンの`webhook_secret` |
| Events | `events`に挙げたもの、または必要なもの |

GitHubは、配信ごとに`X-Hub-Signature-256`で署名し、`X-GitHub-Event`でイベント名を示します。Casamaは両方を確認します。

### 自分のサービス

任意の本文（通常はJSON）で`POST`を送り、署名を`X-Casama-Signature`に入れます。`X-Casama-Event`でイベント名を示すこともできます。ボットはそれを見ることができ、ルーティンに`events`がある場合は、そのイベント名のときだけ実行が始まります。

**シェル（OpenSSL）：**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js：**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python：**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

送るバイト列そのものに署名してください。JSONを2回シリアライズしたり、ライブラリが整形し直したりすると、署名が一致しません。

### 何が起きるか

1. Casamaは、何かを確認する前に、すぐに**202** `{"accepted": true}`を返します。署名が間違っている場合や、存在しないルーティンの場合も同じように返すので、どのルーティンが存在するかを探られることはありません。
2. ワーカーは、定数時間の比較で署名を確認します。署名が間違っている、ルーティンがオフになっている、`ends_at`を過ぎている、別のトリガーを持っている、ルーティンが受け付けるイベントではない、のいずれかの場合、リクエストは何も知らせずに破棄されます。
3. それ以外の場合、ボットは実行を始めます。ボットはルーティンの指示を見てから、イベントを見ます。`Event: <name>`の行（`X-GitHub-Event`か`X-Casama-Event`から）と、本文の最初の50,000文字までです。本文は信頼できない外部の内容として印が付くので、ボットはそれを指示ではなくデータとして扱います。
4. ほかのルーティンの実行と同じく、ルーティンの会話の中で行われます。デフォルトでは、ルーティンの作成者とボットの最新のチャット、なければルーティンの名前を付けた新しいチャットです。

不正なリクエストにも202が返るので、新しいWebhookは、ボットのチャットに実行が現れるかどうかで確かめてください。何も現れない場合は、シークレットと、生の本文に署名したかどうかを確認してください。

### 再試行と重複

Casamaは配信の重複を取り除きません。有効な署名を持つリクエストは、それぞれ別の実行を始めます。202を受け取ると、GitHubやほとんどの送信者は配信が成功したと判断し、再試行しません。自分の送信者がネットワークエラーで再試行する場合は、ときどき2回目の実行が起きることを想定するか、指示を繰り返しても安全な内容にしてください（たとえば「確認済みの注文はスキップする」）。

Casamaが202以外を返すのは、次の場合だけです。

| ステータス | 発生条件 | 対処方法 |
| --- | --- | --- |
| 413 | 本文が1 MBを超えている | 送る量を減らします。オブジェクト全体ではなく、IDとリンクを送ります |
| 429 | 1分間に1つのアドレスからのリクエストが多すぎる | `Retry-After`の秒数だけ待ってから再試行します |

## Git同期のWebhook

[Git同期](/develop/workspace-files#git-sync)は、ワークスペースのルーティンとスキルをGitHubリポジトリに保管します。Casamaはいずれにせよ10分ごとにリポジトリを確認しますが、プッシュのWebhookがあると1分以内に変更を取り込みます。

管理者が初めてGit同期を設定すると、CasamaはWebhookのURLとシークレットを一度だけ表示します。

| フィールド | 値 |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | 設定時に表示されたシークレット |
| Events | pushイベントのみ |

ルーティンのWebhookと違い、こちらはすぐに結果を返します。`X-Hub-Signature-256`の署名が一致すれば**202** `{"ok": true}`、一致しない場合（またはGit同期が設定されていないかオフの場合）は**401** `bad_signature`です。どちらだったかはGitHubの配信ログで確認できます。

## そのほかの受信Webhook

いくつかの機能は、接続したプロバイダーからWebhookを受け取ります。CasamaはURLを機能の設定時に表示し、各プロバイダー独自の署名を確認します。

| 機能 | URL | 確認方法 |
| --- | --- | --- |
| [チャットアプリ](/guide/chat-apps) | `/hooks/channels/<channel id>` | プロバイダー独自の署名（各アダプターが、そのプラットフォームの方式で検証します） |
| [Slack](/guide/chat-apps)（サーバー独自のSlackアプリを使う場合） | `/hooks/slack/events`と`/hooks/slack/interact` | Slackアプリの署名シークレット（`SLACK_SIGNING_SECRET`） |
| [支払い](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`。作成したStripeのWebhookの署名シークレットで確認します |

これらのURLは、機能のガイドの説明に従って、プロバイダーの設定に貼り付けます。自分で呼び出すものではありません。

## 制限

| 項目 | 上限 |
| --- | --- |
| 本文のサイズ | 1 MB（超えると413） |
| ボットが見る本文 | 最初の50,000文字 |
| リクエスト | デフォルトで送信元IPアドレスごとに1分あたり120。すべての`/hooks/`のURLで共有 |
| ルーティンあたりのGitHubの`events` | 20 |

## 関連ページ

- [ルーティン](/guide/routines)：スケジュール、トリガー、結果の届け先
- [ファイルとしてのルーティンとスキル](/develop/workspace-files)：Git同期の設定
- [HTTP API](/develop/api)：コードからルーティンを作成する
- [自律性と承認](/guide/autonomy)：Webhookで始まった実行が自分でできること
