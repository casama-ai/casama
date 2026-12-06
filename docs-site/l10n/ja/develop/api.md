# HTTP API

Casamaのアプリが行うことはすべて1つのHTTP APIを通っていて、このAPIは誰でも呼び出せます。シェルスクリプト、バックエンドサービス、自分のアプリなどから使えます。このページでは、すべてのリクエストに共通すること（認証、エラー、レート制限、冪等性）と、ボットの作業をリアルタイムで追う方法を説明します。すべてのエンドポイントとスキーマについては、[APIリファレンス](/api/)をご覧ください。

ルートは`packages/contracts`のZodスキーマとして一度だけ定義され、OpenAPIドキュメントはそこから生成されます。そのため、リファレンス、Dartクライアント、サーバーの内容がずれることはありません。

## ベースURLとバージョン管理

サーバーのAPIアドレス（例：`https://casama.example.com`）を使います。すべてのルートは`/v1`の下にあります。

```sh
curl https://casama.example.com/v1/config
```

| パス | 内容 |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | このサーバーのOpenAPI 3.1ドキュメント |
| `/docs` | そのドキュメントから生成した、インタラクティブなリファレンス |
| `/healthz` | プロセスが動いている間は`{"status":"ok"}` |
| `/readyz` | データベースなどの依存先が応答すれば200、応答しなければ503 |

`/v1`のプレフィックスが変わるのは、互換性のない変更があるときだけです。`/v1`の中では、新しいフィールド、エンドポイント、イベントの種類がいつでも追加される可能性があるので、知らないフィールドは無視してください。サーバーのバージョンは、`GET /v1/config`の`api_version`と、`/openapi.json`の`info.version`にあります。

## 公開設定

`GET /v1/config`はサインイン不要です。APIアドレス以外にクライアントが必要とする情報をすべて返します。

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| フィールド | 意味 |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | サインインの場所と方法（下記参照） |
| `billing_enabled` | このサーバーでプランとペイウォールが適用されるかどうか |
| `default_models` | モデルプロバイダーごとのデフォルトのモデルID |
| `default_reasoning_effort` | `none`、`low`、`medium`、`high`、`xhigh`、`max`のいずれか |
| `signup_proofs` | 新しいアカウントに必要な証明（あれば）：`app_check`、`pow` |
| `chatgpt_sign_in` | ここでChatGPTのプランを接続できるかどうか |
| `wallpapers_enabled` | 壁紙の写真検索が使えるかどうか |
| `trace_url_template` | 実行のトレースを開く場所（`{trace_id}`を含む）、または`null` |
| `server_voice` | サーバー自身のキーでまかなえる音声機能：`live`、`read_aloud`、`dictation` |
| `google_client_ids` | Authが受け付けるGoogleのクライアントID。アプリ内のGoogle純正のサインイン画面で使います |
| `sign_in_codes` | このサーバーがスキャンしてサインインするためのコードを発行するかどうか（下記参照） |
| `signups_open` | ここで新しいアカウントを作れない場合は`false`。この場合、クライアントはサインインだけを表示します |
| `signups_by_invitation` | 新しいアカウントを、このサーバーの誰かが招待したメールアドレスだけに限るかどうか。Casama Cloudのサインアップゲートがオンの間も`true`です |
| `signup_gate` | Casama Cloudのゲートがオンの間だけ：`{ "mode": "invite_only", "waitlist_url": "…" }`。それ以外のときは含まれません |

`default_reasoning_effort`より後のフィールドは省略可能で、サーバーによっては含まれないことがあります。

## 認証

APIは、Bearerトークンとして**Supabaseのアクセストークン**（JWT）を受け付けます。

```http
Authorization: Bearer eyJhbGciOi...
```

トークンは、`/v1/config`で示されるSupabase Authサーバーにサインインして取得します。Casamaは独自のサインインエンドポイントを持たず、トークンの署名を検証し、`aud=authenticated`と`role=authenticated`を必須とします。

### メールアドレスとパスワードでサインインする

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

レスポンスには`access_token`、`refresh_token`、`expires_in`（秒）が含まれます。アクセストークンをCasamaに送ってください。期限が切れる前に、リフレッシュトークンを新しいペアと交換します。

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

これらは標準的なSupabase Authのエンドポイントなので、Supabaseのクライアントライブラリならどれでも使えます。[Dart SDK](/develop/sdk)と[CLI](/develop/cli)は、マジックリンクのコードや2段階サインインも含めて、サインインと更新を代わりに処理します。

::: tip 2段階サインイン
ワークスペースは、オーナーと管理者に2段階サインインを必須にできます。パスワードだけでサインインしたトークンもほかの操作にはそのまま使えますが、そのワークスペースでの管理操作は、2つ目の要素を確認する（`aal2`セッションになる）まで、コード`mfa_required`付きの403を返します。
:::

### ワークスペースのAPIキーは？

ワークスペースのAPIキー（`ksk_...`、管理者がワークスペース設定で作成）は`/v1`では使えません。[ホスト型MCPエンドポイント](/guide/mcp)と[Agent-to-Agent](/develop/a2a)の呼び出し用です。REST APIを呼び出すスクリプトでは、人としてサインインし（専用のアカウントがおすすめです）、上のようにトークンを更新してください。

### トークン不要のエンドポイント

次のエンドポイントはBearerトークンが不要です。

- `GET /v1/config`、`GET /v1/app-config`（オーナーの[リモートのアプリ設定](/self-hosting/operations#remote-app-settings)）、`GET /v1/signup/challenge`
- `GET /v1/join/preview`と`GET /v1/referral/preview`。参加する前に、招待で何が開くかを表示します
- [順番待ちのルート](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`。スキャンしたサインインコードを、1回限りのサインイントークンと交換します
- `/healthz`と`/readyz`
- `/hooks/`の下の受信用[Webhook](/develop/webhooks)。代わりに署名を確認します

2つのWebSocketエンドポイントは、Bearerトークンではなく独自のトークンを使います。コンピューターのライブビュー（`GET /v1/computers/{id}/stream`。トークンは`POST /v1/computers/{id}/stream-session`から取得）と、デスクトップアプリのコンピューター接続（`GET /v1/local-computer/connect`）です。

### コードで別のデバイスにサインインする

`/v1/config`の`sign_in_codes`が`true`なら、サインイン済みのクライアントは`POST /v1/auth/pairing-codes`で1回限りのコードを作り、QRコードとして表示できます。もう一方のデバイスは、スキャンしたコードを`POST /v1/auth/pairing-codes/redeem`に送り、1回限りのサインイントークンを受け取ります。アプリはこの仕組みを使って、[Casama Link](/guide/casama-link)経由でつながるサーバーにスマートフォンをサインインさせます。

## 順番待ち（Casama Cloud）

Casama Cloudでは、新しいアカウントを招待制にできます。以下のルートはCasama Cloudにだけあります。セルフホストのサーバーなど順番待ちのないサーバーは、どのルートにも404 `waitlist_off`を返します。ゲートがオンの間、`GET /v1/config`には`signup_gate`と`signups_by_invitation: true`が含まれます。

サインアウト状態で使えます。最初の2つには、サインアップ用のパズルを解いておく必要があります（`GET /v1/signup/challenge`参照）。

| ルート | できること | エラー |
| --- | --- | --- |
| `POST /v1/waitlist` | メールアドレスを順番待ちに追加します。メールは送りません。どのアドレスにも同じ応答を返します | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | メールアドレスに招待コードを割り当てます。そのアドレスは、どのサインイン方法でもサインアップできるようになります。`email`、または代わりにAppleかGoogleのIDトークンを受け取ります（下記） | 400 `bad_email`、400 `disposable_email`、400 `bad_id_token`、400 `provider_off`、403 `proof_required`、404 `invite_not_found`、404 `waitlist_off`、429 `too_many_attempts`、AppleかGoogleの鍵を取得できないときは503 |
| `GET /v1/invites/preview?code=` | 招待コードの種類と、招待の残りがあるかどうかを返します | 404, 429 |
| `POST /v1/waitlist/leave` | 「You're in」メールのトークンを使って、アドレスを順番待ちから外します | 400, 404, 429 |

コードは、メンバーの6文字のコード、キャンペーンコード、「You're in」メールの1回限りのコード（`XXXX-XXXX`、もう1つのアドレスに使えます）、または招待リンクです。応答の`kind`は`personal`、`campaign`、`one_time`のいずれかです。

**IDトークンを使う場合。** Appleでサインインと、Google純正のサインイン画面では、`email`の代わりにIDトークンを送ると、その中のアドレスが受け入れられます。Appleの「メールを非公開」のアドレスはこの方法で招待を受けます。そのあと、同じトークンでサインインします。

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

サーバーは、トークンの署名をAppleまたはGoogleが公開している鍵で確認し、発行者、有効期限、オーディエンス（Authが受け付けるクライアントIDのいずれか。Appleは`APPLE_SIGNIN_APP_ID`と`APPLE_SIGNIN_SERVICES_ID`、Googleは`GOOGLE_AUTH_CLIENT_ID`）も確認します。トークンに`nonce`クレームが含まれる場合は、生のnonceを`token_nonce`として送ってください。Authの確認と同じく、クレームはそのSHA-256の16進表記である必要があります。Googleのアドレスは確認済みでなければなりません。

**サインアップ時。** サインアップのユーザーメタデータにコードを含めると、サインアップのフックが同じ方法で、そのアドレスにすぐコードを割り当てます。supabase-jsやsupabase_flutterでは`options.data.invite_code`です（`data: { "invite_code": "SHOWHN-DEC8" }`）。使い切ったコードの場合、アドレスは順番待ちに追加され、サインアップはいつもの文言で拒否されます。メールでのサインアップには引き続き`signup_proof`が必要で、証明はコードを使う前に確認されます。

インスタンスオーナー専用：

| ルート | できること | エラー |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | 数値、ゲート、毎日のバッチの最終日（`stats.last_batch`）、エントリーの1ページ | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | 選んだエントリー、または次のN件を受け入れます。「You're in」メールが送られた時点で受け入れられ、その日の上限を超えることはありません | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | アドレスを手動で受け入れます | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | エントリーを削除します。削除されたアドレスはサインアップできなくなります | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | サインアップゲートを読み取ります | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | ゲートのオン・オフを切り替え、開始時刻と数値を設定します。省略したフィールドは値がそのまま保たれます。15秒以内に反映されます | 400, 401, 403, 404 |

**毎日のバッチ。** `daily_admit`が0より大きい場合、ワーカーは1日1回、`batch_hour_utc`（UTC、デフォルトは15）から、順番待ちの中から最大`daily_admit`人を選びます。その日の「You're in」メール（`daily_emails_max`）の余裕を超えることはありません。前日が混み合っていた場合、つまりコンピューターがピーク時に割り当てメモリ（`COMPUTER_HOST_MEMORY_GB`）の7/9を使ったか、Casamaのキーでのモデル費用が`OPENROUTER_DAILY_CAP_USD`（デフォルトは50）の60%を超えた場合は、その日をスキップしてインスタンスオーナーに通知します。オーナーは手動で受け入れることもできます。 | `GET /v1/admin/invite-campaigns` | キャンペーンの招待コードを一覧表示します | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | 総数を指定してキャンペーンコードを作成します | 400 `bad_code`, 401, 403, 404, コードが存在する場合は409 | | `PATCH /v1/admin/invite-campaigns/{code}` | コードの総数、日付、名前を変更するか、オフにします | 400, 401, 403, 404 |

## エラー

エラーは[RFC 9457](https://www.rfc-editor.org/rfc/rfc9457)の問題詳細形式で返ります。コンテンツタイプは`application/problem+json`で、照合に使える安定した`code`が付きます。

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| フィールド | 意味 |
| --- | --- |
| `code` | 安定した機械可読の値です。`title`や`detail`ではなく、これで照合してください。 |
| `status` | HTTPステータス（再掲） |
| `title` | ステータスの標準名 |
| `detail` | 人向けの文章です。変わることがあります。 |
| `instance` | リクエストのパス |
| `errors` | `validation_failed`の場合：不正なフィールドごとに1件、ドット区切りの`path`付き |

よくあるコード：

| ステータス | コード | 発生条件 |
| --- | --- | --- |
| 400 | `validation_failed` | 本文、クエリ、パスがスキーマに一致しませんでした |
| 401 | `unauthorized` | 必要なルートにBearerトークンがありません |
| 401 | `invalid_token` | トークンの形式が不正、期限切れ、またはユーザーのトークンではありません |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | プランの上限に達しました（課金が有効な場合のみ） |
| 402 | `out_of_credits` | ワークスペースのクレジットがなくなったため、コンピューターを起動できません（課金が有効な場合のみ） |
| 403 | `forbidden` | サインインしていますが、この操作は許可されていません |
| 403 | `mfa_required` | この操作には、ワークスペースが2段階サインインを求めています |
| 403 | `email_unverified` | コンピューターを起動する前にメールアドレスを確認してください |
| 403 | `workspace_suspended` | インスタンスオーナーがこのワークスペースを停止しました |
| 403 | `computer_forbidden` | 個人のコンピューターのファイルは、その所有者と、所有者が許可したボットだけが使えます |
| 404 | `not_found` | そのようなルートはありません |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | 対象が存在しないか、見る権限がありません |
| 409 | `run_finished` | すでに終わった実行をキャンセルしようとしました |
| 409 | `device_offline` | 個人のコンピューターのデスクトップアプリが接続されていません |
| 409 | `chat_private` | 個人のデバイスのデータを含むチャットは、一般公開できません |
| 422 | `idempotency_key_reused` | `Idempotency-Key`が別のリクエストに使われていました |
| 429 | `rate_limited` | リクエストが多すぎます。`Retry-After`を確認してください |
| 429 | `too_many_links` | ワークスペースが、1日に作れるライブラリの公開リンクの数に達しました |
| 500 | `internal_error` | サーバーのバグです。あとでもう一度お試しください。サーバーに記録されています。 |
| 503 | `computer_unavailable` | ボットのコンピューターに接続できませんでした（停止中、起動中、再起動中）。少し待ってからもう一度お試しください。 |
| 503 | `capacity_full` | 今はサーバーに別のコンピューターを起動する余裕がありません。数分後にもう一度お試しください。 |

すべてのレスポンスには`x-request-id`ヘッダーが付きます。自分の`x-request-id`を送ると、リクエストを自分のログと結び付けられます。問題を報告するときは、この値も添えてください。

## レート制限

`/v1/*`と`/hooks/*`へのリクエストは、サインインしたユーザーごと（トークンがない場合はクライアントのIPアドレスごと）に1分あたりの数が制限されます。デフォルトは1分あたり120リクエストで、セルフホストの場合は`RATE_LIMIT_PER_MINUTE`で変更できます。

上限を超えると、APIはコード`rate_limited`と、秒数を示す`Retry-After`ヘッダー付きの429を返します。その時間だけ待ってから再試行してください。

時間枠はAPIプロセスのメモリ内に保持される固定の1分間なので、複数のAPIプロセスを動かすサーバーでは、プロセスごとに別々に数えられます。セルフホストのサーバーが呼び出す`/link/`の下の[Casama Link](/guide/casama-link)のパスは、上限が10倍になります。

## 冪等キー

ネットワークエラーは起こるものです。`POST`、`PUT`、`PATCH`、`DELETE`を二重に実行せずに再試行するには、操作ごとに一度だけ生成した値（UUIDが便利です）を`Idempotency-Key`ヘッダーで送ります。

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- サーバーエラー以外（ステータスが500未満）の最初のレスポンスが保存され、同じキーでの再試行には同じステータスと本文が、`idempotent-replayed: true`ヘッダー付きで返ります。
- キーはサインインしたユーザーに属し、24時間保持されます。
- 別のメソッドやパスでキーを再利用すると、422 `idempotency_key_reused`が返ります。
- キーは最大255文字です。それより長いと400 `validation_failed`が返ります。トークンのないリクエストと`GET`リクエストでは、このヘッダーは無視されます。

## 一覧とページ分割

ほとんどの一覧エンドポイントは、見られるものをすべて1つのレスポンスで、オブジェクトに包んで返します。

```json
{ "items": [ { "id": "..." } ] }
```

いくつかの一覧はページ分割され、それぞれに合った方法を使います。

| 一覧 | ページの進め方 |
| --- | --- |
| 実行のイベント（`GET /v1/runs/{id}/events`） | シーケンス番号で：`after_seq`と`limit`（[下記](#read-events-after-the-fact)参照） |
| ライブラリ（`GET /v1/creations`） | カーソルで：レスポンスの`next_cursor`を、`null`になるまで`cursor`として渡します |
| チャットのメッセージ（`GET /v1/conversations/{id}/thread`） | `limit`なしならブランチ全体。`limit`（最大500）を付けると最新のメッセージ。その前のページは`before=<message id>`を付けます |

各エンドポイントのパラメーターは[APIリファレンス](/api/)にあります。

## 実行とライブイベント

メッセージを送ると、ボットは**実行**を始めます。メッセージを読むところから最終的な回答までの、ひとまとまりの作業です。実行の各ステップは**イベント**として順番に保存されます。あとから読むことも、実行中にストリーミングすることもできます。

### イベントのエンベロープ

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| フィールド | 意味 |
| --- | --- |
| `v` | プロトコルのバージョン。現在は`1` |
| `run_id`, `bot_id` | どの実行か、どのボットか |
| `seq` | 実行ごとに1、2、3…と、欠番なしで続きます |
| `ts` | 発生した日時 |
| `type` | イベントの種類 |
| `payload` | `type`によって異なります |

知らないイベントの種類は無視してください。新しい種類はバージョンを変えずに追加されます。

### イベントの種類

ほとんどのクライアントが扱うもの：

| 種類 | ペイロード | 意味 |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | 実行が始まりました |
| `message.delta` | `message_id`, `text` | ボットの返信の一部。`text`を追加していきます |
| `message.completed` | `message_id`, `content` | 返信が完成しました。`content`はパートの完全な一覧です |
| `tool.started` | `call_id`, `tool`, `args_redacted` | ボットがツールを使い始めました |
| `tool.output` | `call_id`, `chunk` | シェルコマンドなど、実行中のツールからの出力 |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | ツールが終わりました |
| `tool.failed` | `call_id`, `error_code`, `message` | ツールが失敗しました。通常、実行は続きます |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | ボットは、誰かがステップを承認するのを待っています |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`、`denied`、`expired`のいずれか |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | 実行のその時点までの合計 |
| `notice` | `code`, `message` | 実行について、その人が知っておくべきこと |
| `run.completed` | `final_message_id` | 完了。最後のイベントです。 |
| `run.failed` | `error_code`, `message` | 失敗。最後のイベントです。 |
| `run.cancelled` | `cancelled_by` | キャンセル。最後のイベントです。 |

ほかに目にする可能性があるもの：`secret.requested`と`secret.resolved`（ボットがシークレットを求めた）、`takeover.requested`と`takeover.resolved`（ボットが自分のコンピューターの操作を代わるよう人に頼んだ）、`lease.changed`、`computer.state`、`checkpoint.created`、`subrun.started`と`subrun.completed`（ヘルパーに渡した作業）、`memory.written`、`skill.loaded`、`model.fallback`、`device.access_requested`、`device.data_used`、`local_mcp.sign_in_needed`（その人のコンピューター上のサーバーがサインインを必要としている）、`mcp.question`と`mcp.question_resolved`（接続したMCPサーバーがその人に質問した。`POST /v1/mcp-questions/{id}/answer`で回答します）、`ui.shown`（チャット内のインタラクティブなカード）、`screen.pointer`（ボットが自分のコンピューターの画面でこれからクリックや入力をする位置。幅`width`×高さ`height`の画像内の`x`と`y`で、ステップの直前に送られ、画面にカーソルを描くのに使います）。すべてのペイロードは、[APIリファレンス](/api/)にスキーマ（`RunEvent`）としてあります。

### あとからイベントを読む

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq`（デフォルトは0）より大きい`seq`のイベントを返します。`limit`は1〜1000（デフォルトは500）です。次のページを読むには、受け取った最後の`seq`を`after_seq`に設定して、もう一度呼び出します。`run_status`は実行の現在の状態で、`queued`、`running`、`waiting_approval`、`waiting_takeover`、`completed`、`failed`、`cancelled`のいずれかです。

### イベントをリアルタイムでストリーミングする（SSE）

同じエンドポイントに`Accept: text/event-stream`を送ると、[サーバー送信イベント](https://html.spec.whatwg.org/multipage/server-sent-events.html)のストリームを受け取れます。

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- ストリームは、まず`after_seq`より後に保存されたすべてのイベントを送り、その後は発生したイベントをリアルタイムで送ります。
- 各`run_event`には、イベントの`seq`がSSEの`id`として付きます。
- 何も起きていない間は、15秒ごとに`ping`イベントが届きます。無視してください。
- サーバーは、`run.completed`、`run.failed`、`run.cancelled`のあとにストリームを閉じます。実行がすでに終わっていた場合は、保存済みのイベントを受け取ったあとストリームが閉じます。

**再接続。** 接続が切れたら、最後に処理した`seq`を`Last-Event-ID`ヘッダーに設定して（または`?after_seq=`で）再接続します。見逃したイベントだけが正確に届きます。イベントは送信前に保存されるので、`seq`を追跡していれば、失われることも二重に届くこともありません。Dart SDKの`watchRun`は、バックオフも含めてこれを代わりに行います。

::: details アプリ：Supabase Realtime
Casamaのアプリは、代わりにSupabase Realtime（プライベートトピック`run:<run id>`）でライブイベントを受け取り、抜けた部分を`GET /v1/runs/{id}/events?after_seq=`で補います。スクリプトやサーバーには、SSEのほうが簡単です。
:::

### 承認

実行が`approval.requested`イベントで待っているときは、アクセス権のある人が承認または拒否します。

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision`は`approved`か`denied`です。`"always_allow": true`を付けると、このボットのこのツールについては今後確認しなくなります。拒否するとそのステップだけが失敗し、ボットは作業を続けます。管理ボットの承認（`admin.*`という名前のツール）には、インスタンスオーナーの通常のサインインセッションが必要で、常に許可することはできません（[管理ボット](/guide/workspaces#the-admin-bot)）。どのボットが管理ボットかは、`GET`と`PUT /v1/admin/admin-bot`で読み取り・設定します。`GET /v1/approvals?org_id=...&status=pending`で、待っているものを一覧表示できます。リスクによって何に確認が必要になるかは、[自律性と承認](/guide/autonomy)をご覧ください。

### 実行をキャンセルする

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

APIは実行とともに202を返し、ワーカーは約2秒以内に実行（と、それが始めたヘルパーの実行）を止めます。その後、実行は`run.cancelled`イベントで終わります。すでに終わった実行をキャンセルしようとすると、409 `run_finished`が返ります。

## ライブラリ

ボットが作ったもので、あとから開き直せるもの（ページ、画像、動画、音声、ドキュメント、保存したファイル）はすべて**作成物**で、ライブラリに一覧表示されます。ワークスペースの作成物を、新しい順に一覧表示します。

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

`kind`（`page`、`image`、`video`、`audio`、`document`、`file`）、`bot_id`、`conversation_id`、`project_id`、`pinned=true`、または`q`の検索語で絞り込めます。`sort=opened`で最近開いた順に並びます。`limit`は1〜100（デフォルトは40）です。

1件を読むには`GET /v1/creations/{id}`を使います。データ本体は`GET /v1/creations/{id}/content`（画像、動画、音声。バイト範囲の指定は1つまで対応）、カード画像は`has_cover`がtrueなら`/cover`、ドキュメントのPDFは`has_preview`がtrueなら`/preview`から取得します。

閲覧できる人は`PATCH`で変更します。

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility`は`private`、`workspace`（全メンバー）、`public`（リンクを知っている全員）のいずれかです。公開リンクは、このレスポンスの`public_url`にだけ含まれます。もう一度公開すると新しいリンクになり、古いリンクは使えなくなります。同じ`PATCH`で、名前の変更（`title`）、ピン留め（`pinned`）、プロジェクトへの整理（`project_id`）もできます。`DELETE`はすぐに非表示にし、`POST /v1/creations/{id}/restore`で30日以内なら元に戻せます。

公開リンクを開くと、サーバーのページ用アドレスで、スクリプトなしの読み取り専用ビューアーが表示されます。画像、動画、音声、PDFはページ内に表示され、それ以外のファイルはダウンロードされます。

## チャットをエクスポート・共有する

チャットをMarkdown（デフォルト）またはJSONでダウンロードします。含まれるのは、自分が見られる内容だけです。

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

公開の読み取り専用リンクを作成します。

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

共有できるのは、チャットを始めた人か、そのボットを管理している人だけです。もう一度共有すると新しいリンクになります。`{"public": false}`でリンクをオフにすると、`{"url": null}`が返ります。デバイスの個人データを含むチャットは、409 `chat_private`を返します。

## リアクション

アプリと同じように、メッセージに絵文字を1つ付けてリアクションします。リアクションは1人につき1メッセージ1つで、別の絵文字を付けると置き換わります。

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

同じパスに`DELETE`を送ると、自分のリアクションを取り消せます。`GET …/messages/$MESSAGE/reactions`は、すべてのリアクションを、人またはボットの名前と画像付きで一覧表示します。`GET /v1/conversations/{id}/thread`の各メッセージには、絵文字ごとにまとめて多い順に並べた`reactions`が含まれ、`users`には最初の20人が入ります。

リアクションで実行が始まることはありません。ボットは、次にそのチャットで作業するときにリアクションを確認します。エラー：テキストがちょうど1つの絵文字でない場合は400 `invalid_emoji`、ツールのステップなど人が読まないメッセージには400 `not_reactable`、404 `message_not_found`、1分あたり60回を超える変更には429 `rate_limited`。チャットを監視しているアプリには、そのRealtimeトピックで`message_reaction`がブロードキャストされます。

## 全体の見取り図

[APIリファレンス](/api/)では、エンドポイントがタグごとにまとめられています。主なグループ：

| 分野 | パス |
| --- | --- |
| ワークスペース、メンバー、招待、設定 | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| ボットとそのメモリー | `/v1/bots`, `/v1/bots/{id}/...` |
| チャットと実行 | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| ルーティン、チケット、ウォッチャー | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| コンピューター | `/v1/computers`, `/v1/local-devices` |
| ライブラリとページ | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| 接続とモデルのキー | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| スキルとプラグイン | `/v1/skills`, `/v1/plugins` |
| 利用状況と請求 | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| インスタンスオーナー | `/v1/admin/...` |

## 手順例：シェルからボットとチャットする

`curl`と`jq`を使って、ここまでの内容をまとめて試します。サーバーのアカウントと、使えるボットが必要です。

**1. サインインします。**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. ワークスペースとボットを探します。**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. 会話を始めます。**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. メッセージを送ります。** APIは、開始した実行とともに202を返します。

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

レスポンスには`message_id`と`conversation_id`も含まれます。ボットがすでにこの会話で作業していた場合、`joined`は`true`、`run_id`はその実行になり、ボットは次のステップの前にメッセージを読みます。

**5. 実行をストリーミングし**、届いた返信を表示します。

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. 結果を確認します。** `GET /v1/runs/{id}`は実行の状態、トークン、費用、エラーを返し、`GET /v1/conversations/{id}/thread`は会話のメッセージを古い順に返します。

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## 制限

| 項目 | 上限 |
| --- | --- |
| リクエスト | デフォルトでユーザーまたはIPアドレスごとに1分あたり120（`RATE_LIMIT_PER_MINUTE`） |
| `Idempotency-Key` | 255文字。24時間保持 |
| メッセージの`text` | 100,000文字 |
| メッセージあたりの添付ファイル | 10 |
| 1ページあたりの実行イベント | 1,000（デフォルトは500） |
| 1ページあたりのライブラリの項目 | 100（デフォルトは40） |
| 1ページあたりのチャットメッセージ | 500 |
| ライブラリの新しい公開リンク | ワークスペースごとに1日20 |
| グループチャットのボット | 10 |

## 関連ページ

- [APIリファレンス](/api/)：すべてのエンドポイントとスキーマ
- [Dart SDK](/develop/sdk)：サインインと`watchRun`を備えた型付きクライアント
- [CLI](/develop/cli)：同じAPIをターミナルから
- [Webhook](/develop/webhooks)：ほかのサービスからルーティンを開始
- [Agent-to-Agent（A2A）](/develop/a2a)：ワークスペースのAPIキーでボットを呼び出す
- [ホスト型MCP](/guide/mcp)：AIアプリからボットを使う
