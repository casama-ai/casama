# 設定

Composeでインストールした場合、すべての設定は1つのファイル`.env`にあります。インストーラーは初回実行時に、生成したシークレットといくつかの既定値でこのファイルを書き込みます。このページでは、ここに書けるすべての設定を、トピック別に既定値と内容つきで紹介します。

その隣にある`images.env`は、実行中のリリースのイメージを固定するファイルで、インストーラーとアップデートが書き込みます。Composeが自動で設定する項目は、[データベースと認証](#database-and-auth)をご覧ください。

## 設定を変更する

1. `.env`を編集します。1行に1つずつ`NAME=value`の形で書きます。値が空の場合は未設定として扱われます。
2. 変更を適用します。

   ```sh
   casama selfhost up
   ```

   CLIを使わない場合は：

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Composeは、設定が変わったサービスをすべて作り直します。Casamaのサービスはどれも起動時にしか設定を読まないので、変更のたびにこの手順が必要です。`docker compose restart`では不十分です。古い設定のままコンテナを再起動してしまいます。

::: tip オプションのプロファイル
`casama selfhost up`はComposeのプロファイルを指定しません。例外は`link`で、リモートアクセスがオンの間は自動で追加されます。モニタリング、検索、ページのPDF、バックアップの設定を変えた場合は、プロファイルを追加してください：`docker compose ... --profile monitoring up -d`。Docker Composeはenvファイルから`COMPOSE_PROFILES`も読むので、`.env`に`COMPOSE_PROFILES=monitoring,web`と書いておけば、どのコマンドでも有効なままになります。`--backups`付きでインストールした場合、`./install.sh`を再実行すると`backup`プロファイルが自動で追加されます。
:::

一部の設定はサーバーが読み込みますが、同梱のComposeファイルからは渡されません。それらは追加方法とともに[詳細設定](#advanced-settings)に載っています。

## 基本設定とURL

| 名前                     | 既定値                         | 内容                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | インストーラーが設定            | Caddyが配信する対象。ドメイン（`casama.example.com`、HTTPSは自動）または`:80`（通常のHTTP。`--local`や別のプロキシの背後で使う場合）。      |
| `CASAMA_PUBLIC_URL`      | インストーラーが設定            | 公開アドレス（例：`https://casama.example.com`）。API、アプリ、Supabaseのアドレスとして、また認証のリダイレクトに使われます。       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Webアプリを専用のホストで配信する場合のアドレス（例：`https://app.example.com`）。`CASAMA_OPEN_URL`が設定されていなければ、メールや招待のリンクはここに向かいます。 |
| `CASAMA_OPEN_URL`        | （空）                         | リンクをインストール済みのアプリで、なければWebアプリで開くページ（Casama Cloudは`https://casama.ai/open`を使用）。空の場合、リンクはWebアプリに向かいます。 |
| `HTTP_PORT`              | `80`                            | CaddyがHTTPで待ち受けるホストのポート。                                                                                                  |
| `HTTPS_PORT`             | `443`                           | CaddyがHTTPSで待ち受けるホストのポート。                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | CaddyがPagesを配信する場所。専用のドメイン（`pages.example.com`、HTTPSは自動）またはポート。                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Pagesの公開アドレス。ボットのページへのリンクに使われます。`CASAMA_PAGES_SITE`に合わせて設定してください。                                        |
| `PAGES_PORT`             | `8790`                          | CaddyがPages用に公開するホストのポート。                                                                                                  |
| `CORS_ORIGINS`           | （空）                         | ブラウザーからAPIを呼び出せる追加のWebオリジン（カンマ区切り）。公開アドレスは常に許可されます。                       |
| `CHROME_EXTENSION_IDS`   | Casama for ChromeのID         | ChromeまたはEdgeからAPIを呼び出せる拡張機能のID（カンマ区切り）。既定ではCasama for Chromeが許可されます。自分でビルドした拡張機能を許可するにはIDを追加します。 |
| `FIREFOX_EXTENSIONS`     | `true`                          | Casama for FirefoxからAPIを呼び出せるようにします。Firefoxはインストールごとに異なるアドレスを割り当てるため、IDで指定できません。`false`にすると許可しません。 |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | APIとWebhookへの1分あたりのリクエスト数。サインイン中のユーザーごと、それ以外はIPアドレスごとに数えます。Casama Linkのエンドポイントにはその10倍が適用されます。 |
| `UPDATE_CHECK_URL`       | （空：アップデートを確認しない）       | 管理コンソールが新しいリリースを確認する場所。GitHubのlatest-release APIと同じ形式です。                                         |
| `CASAMA_IMAGE_SERVER`とその他の`CASAMA_IMAGE_*` | リリースから（`images.env`内） | 各サービスが実行するイメージを、ダイジェストで正確に固定したもの。アップデートで書き換えられます。 |
| `CASAMA_ENGINE_VERSION`  | リリースから（`images.env`内） | 実行中のエンジンのバージョン。                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | 停止中のAPIが終了する前に、処理中のリクエストの完了を待つ時間。                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | デプロイで新しいAPIを先に起動して引き継ぐ（SIGUSR2）とき、古いAPIが音声通話と電話を処理し続ける時間。              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | 停止中のワーカーが、各ボットが処理中のステップの完了を待つ時間。実行は次のワーカーで続きます。                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | CaddyのHTTP、HTTPS、Pagesのポートが待ち受けるアドレス。`--behind-proxy`と`--local`は`127.0.0.1`を、`--lan`は`0.0.0.0`を設定します。                              |
| `TRUSTED_CLIENT_IP_HEADER` | （空：`X-Forwarded-For`）    | エッジが呼び出し元のアドレスを入れるヘッダー。サインインしていないリクエストのレート制限に使います。Cloudflareの背後では`cf-connecting-ip`です。      |
| `AUTH_RATE_LIMIT_HEADER` | （空：Authの既定値）         | Supabase Authの呼び出し元ごとのサインイン制限用の同様のヘッダー。Cloudflareの背後では`cf-connecting-ip`です。                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | 固定のコンテナ名と、ボットのコンピューターのコンテナ、ネットワーク、ボリュームに付くプレフィックス。1台のマシンで2つのスタックを動かす場合に変更します。 |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | サインイン用QRコードで開くページ。このページがコードをアプリに渡します。コードは`#`の後ろに付くので、ページ自体がコードを受け取ることはありません。           |

**Pagesを専用ドメインで配信する。** ボットのWebページは別のオリジンから配信されるため、ページのスクリプトがCasamaとオリジンを共有することはありません。公開サーバーでは、専用の名前を付けてください。

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

その名前のDNSをサーバーに向けます。Caddyが自動で証明書を取得します。

**インストール後にアドレスを変更する。** インストーラーを再実行してもアドレスは変わりません。次の項目をまとめて編集してから、`casama selfhost up`を実行します。

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### 別のプロキシの背後で使う

ロードバランサーや別のリバースプロキシでTLSを終端する場合：

1. Caddyが通常のHTTPで配信するよう、`CASAMA_SITE=:80`を設定します。`./install.sh --behind-proxy --domain <name>`でこの設定が行われます。
2. `CASAMA_PUBLIC_URL`は公開の`https://`アドレスのままにします。
3. プロキシからCaddyのHTTPポート（`HTTP_PORT`）へ、WebSocketのアップグレードも含めてルーティングします。
4. `HTTP_BIND=127.0.0.1`を設定します（`--behind-proxy`を付けるとインストーラーが設定します）。Dockerで公開したポートはホストのファイアウォールを通らないため、`0.0.0.0`のままだと、サーバーのIPに到達できる誰にでも通常のHTTPで配信されてしまいます。
5. ライブビューのために、ポート3478（UDPとTCP）には直接到達できるようにしておき、`TURN_PUBLIC_HOST`（`--turn-host`）には、HTTPプロキシを経由せずDNSだけでサーバーを指す名前を設定します。メディアはcoturnの中にとどまるので、リレーの範囲49160–49260を開ける必要はありません。
6. プロキシが同じマシン上のトンネル（Cloudflare Tunnelなど）の場合、すべてのリクエストはトンネル自身のアドレスからCaddyに届きます。`TRUSTED_CLIENT_IP_HEADER`に実際のアドレスを運ぶヘッダー（Cloudflareなら`cf-connecting-ip`）を設定してください。設定しないと、サインインしていない呼び出し元すべてが1つのレート制限を共有することになります。

## ライセンス

| 名前 | 既定値 | 内容 |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | セルフホスト用Composeファイルでは`on` | ライセンスの確認をオンにします。 |
| `CASAMA_INSTANCE_ID` | 自動生成 | このサーバーのランダムなID。インストーラーが一度だけ書き込みます。変更しないでください。ライセンスはこのIDに結び付いています。 |
| `CASAMA_LICENSE_KEY` | （空） | ライセンスキー。デスクトップアプリは個人用のキーをここに書き込みます。あとからアプリや`casama selfhost license`で設定したキーはデータベースに保存され、そちらが新しければ優先されます。 |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | サーバーがライセンスを更新する先。 |

[ライセンス](/self-hosting/licenses)をご覧ください。

## 自動生成されるシークレット

インストーラーは初回実行時にこれらを生成します。表で安全とされているもの以外は、稼働中のサーバーで編集しないでください。いくつかはデータベースに組み込まれていたり、互いに依存していたりします。

| 名前                     | 内容                                                                     | 変更しても安全か                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | PostgresとSupabaseのサービスロールのパスワード                           | いいえ。Postgresは最初の起動時のパスワードを保持します。              |
| `WORKER_DB_PASSWORD`     | ワーカー用の最小権限のデータベースロール`casama_worker`のパスワード       | はい。`migrate`サービスが起動のたびに設定し直します。                |
| `AUTH_HOOK_SECRET`       | サインアップフック用の共有シークレット（`v1,whsec_…`）。AuthとAPIで使用         | はい。両方で変更し、AuthとAPIを再起動すれば変更できます。      |
| `JWT_SECRET`             | Supabaseのトークンに署名する                                                          | いいえ。`ANON_KEY`と`SERVICE_ROLE_KEY`はこれで署名されています。               |
| `ANON_KEY`               | Supabaseのanonキー（JWT）                                                      | なし                                                                     |
| `SERVICE_ROLE_KEY`       | Supabaseのサービスロールキー（JWT）                                              | なし                                                                     |
| `SECRET_KEY_BASE`        | Supabase Realtimeのシークレット                                                     | なし                                                                     |
| `REALTIME_ENC_KEY`       | Supabase Realtimeの暗号化キー                                             | なし                                                                     |
| `SAML_PRIVATE_KEY`       | Supabase AuthのSAML署名キー（RSA、PKCS#1、base64 DER）                     | なし                                                                     |
| `SUPERVISOR_TOKEN`       | APIとワーカーがスーパーバイザーに使うトークン（16文字以上）                 | はい。`casama selfhost up`を完全に実行すれば変更できます                                   |
| `COMPUTER_TOKEN_SECRET`  | 各コンピューター専用のトークンを導出する                                             | いいえ。既存のコンピューターが応答しなくなります。                            |
| `EGRESS_CONTROL_TOKEN`   | スーパーバイザーがエグレスプロキシの制御APIに使うトークン                      | はい。`casama selfhost up`を完全に実行すれば変更できます                                   |
| `INTERNAL_TOKEN`         | APIの内部エンドポイント用の共有シークレット（32文字以上）                | はい。`casama selfhost up`を完全に実行すれば変更できます                                   |
| `TURN_SECRET`            | 短時間だけ有効なライブビューの認証情報に使う、coturnの共有シークレット（16文字以上）   | はい。`casama selfhost up`を完全に実行すれば変更できます                                   |
| `SEARXNG_SECRET`         | SearXNG自身のシークレット（searchプロファイル）                                          | はい。`casama selfhost up`を完全に実行すれば変更できます                                   |
| `METRICS_TOKEN`          | `/metrics`用のBearerトークン（16文字以上）                                   | はい。Prometheusが再起動時に読み込みます。                           |
| `GRAFANA_ADMIN_PASSWORD` | Grafanaの`admin`のパスワード（monitoringプロファイル）                                | Grafanaの初回起動前のみ。それ以降はGrafana上で変更します。     |

AWS KMSを使わない場合、インストーラーは`CONTENT_ENCRYPTION_KEY`も生成します。[暗号化キー](#encryption-keys)をご覧ください。これはほかのシークレットのようには変更できません。

## データベースと認証

Composeは、生成したシークレットからAPIとワーカー用にこれらを設定します。自分で設定するのは、独自の構成の場合だけです。

| 名前                        | 既定値                       | 内容                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api`または`worker`。APIとワーカーは同じイメージです。                                                     |
| `PORT`                      | `8787`                        | APIのHTTPポート。                                                                                          |
| `NODE_ENV`                  | `development`                 | 本番環境では`production`を設定します（Composeが設定します）。                                                                |
| `DATABASE_URL`              | 必須                      | API用の、フルアクセス権を持つPostgresのURL。                                                                    |
| `WORKER_DATABASE_URL`       | 未設定なら`DATABASE_URL`を使用  | ワーカー用の最小権限のURL（`casama_worker`）。Composeは`WORKER_DB_PASSWORD`から組み立てます。               |
| `SUPABASE_URL`              | 必須                      | Supabaseの公開アドレス。Caddyが`/auth/v1`などをルーティングするので、Composeは`CASAMA_PUBLIC_URL`を使います。        |
| `SUPABASE_ANON_KEY`         | 必須                      | Supabaseのanonキー。アプリはサーバーからこれを受け取ります。                                                            |
| `SUPABASE_JWT_SECRET`       | （空：JWKSで検証）     | SupabaseのHS256シークレット。未設定の場合、トークンはプロジェクトのJWKSで検証されます。                           |
| `SUPABASE_SERVICE_ROLE_KEY` | （空）                       | SAML SSOの管理と、サインインコード（スキャンしてサインイン）に必要です。                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | サーバー自身がSupabaseに接続する方法。スタック内からは公開アドレスが応答しないことがあるため、Composeは`http://kong:8000`を使います。 |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | アプリの公開アドレス。CORSで常に許可されます。                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | ページからインストール済みのアプリにリンクを渡す場合の、メール、招待、共有のリンクの起点（D-326）。Composeは`CASAMA_OPEN_URL`を使います。 |
| `PUBLIC_API_URL`            | リクエストのオリジン          | APIの公開アドレス。OAuthのリダイレクト、電話のWebhook、ライブビューに使われます。                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Pagesの公開アドレス。Composeは`CASAMA_PAGES_URL`から設定します。                                              |
| `PAGES_PORT`                | （未設定：Pagesを配信しない）     | APIのプロセスがPagesを配信するポート。Composeはスタック内で`8790`を使います。                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | ワーカーがAPIの内部エンドポイントに接続する方法。                                                           |
| `INTERNAL_TOKEN`            | `DATABASE_URL`から導出   | 内部エンドポイント用の共有シークレット。必ずランダムな値を設定してください。本番環境で未設定だとサーバーが警告します。  |
| `SERVER_ALARM_TOKEN`        | （未設定：ルートはオフ）            | `POST /hooks/server-alarm`用のBearerトークン。ホスト側のモニタリングスクリプトがこれを使ってオーナーにアラートを出します。      |
| `SUPERVISOR_URL`            | （未設定：コンピューターなし）         | サンドボックスのスーパーバイザーのアドレス。Composeは`http://casama-selfhost-supervisor:8788`を使います。                               |
| `SUPERVISOR_TOKEN`          | （未設定）                       | スーパーバイザー用のトークン。                                                                                      |

## ページのPDF

ページの**PDFをエクスポート**は、ヘッドレスのChromiumで印刷します。Chromiumは通常のコンテナ内では自身のサンドボックスを維持できないため、専用のコンテナ（Gotenberg、約500 MB）で動きます。このコンテナはシークレットを持たず、APIだけがいるプライベートネットワーク上にあります。インターネットにもデータベースにも接続できません。ページはAPIが送った内容から印刷され、外部のURLやほかのファイルはブロックされます。

1. `.env`の`COMPOSE_PROFILES`に`pdf`を追加します（または`--profile pdf`を渡します）。
2. 同じファイルに`PDF_RENDERER_URL=http://pdf:3000`を設定します。
3. `docker compose --env-file .env --env-file images.env up -d`を実行します。

| 名前               | 既定値                 | 内容                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | （空：PDFエクスポートはオフ） | PDFサイドカーのアドレス。Composeでは`http://pdf:3000`。 |

### ボットが作るPDFとWordファイル

ボットは、サイドカーもコンピューターも使わず、ワーカー自体でテキストからPDFとWordファイルを作ります。サーバーのイメージには中国語、日本語、韓国語用のNoto Sans CJKが含まれているので、設定は不要です。ワーカーをイメージの外で動かす場合は、Noto Sans CJK（`NotoSansCJK-Regular.ttc`と`NotoSansCJK-Bold.ttc`）をインストールし、`CJK_FONT_DIR`でそのフォルダーを指定します。ない場合、これらの言語を含むPDFはわかりやすいメッセージとともに拒否されます。それ以外はすべて通常どおり動きます。

| 名前           | 既定値                          | 内容                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Noto Sans CJKのコレクションがあるフォルダー。      |

## 招待リンク

招待リンクは`<PUBLIC_APP_URL>/join/<token>`です。Webアプリが動いていればWebアプリが招待を表示し、動いていなければCaddyが`/join/*`を、**Casamaで開く**ボタンのあるAPIの小さなページに送ります。リンクからインストール済みのアプリを直接開くには、アプリリンク用のファイルを公開します。

| 名前                  | 既定値            | 内容                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | （空：ファイルなし）   | `/.well-known/apple-app-site-association`用のiOSアプリID（`TEAMID.ai.casama.app`、カンマ区切り）。 |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | `/.well-known/assetlinks.json`用のAndroidパッケージ。                                              |
| `ANDROID_CERT_SHA256` | （空：ファイルなし）   | Androidの署名証明書のSHA-256フィンガープリント（カンマ区切り）。                       |
| `APP_STORE_URL`       | （空）            | 招待ページからリンクするApp Storeのページ。                                                      |
| `PLAY_STORE_URL`      | （空）            | 招待ページからリンクするGoogle Playのページ。                                                    |

アプリが受け取るのは、アプリに組み込まれたドメインのリンクだけです。そのため、独自ドメインのリンクは招待ページで開きます。招待ページの**Casamaで開く**ボタンを押すと、アプリが開いてあなたのサーバーに接続します。

## メール

Supabase Authは、サインインリンク、確認メール、パスワードリセットをSMTPで送ります。Casamaは招待を同じSMTPサーバーで、または`RESEND_API_KEY`が設定されていればResendで送ります。メールは必須ではありません。メールがなければ、パスワードでサインインし、招待では共有用のコードが返されます。

| 名前                | 既定値                        | 内容                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | （空：Authはメールを送らない）   | SMTPサーバー。                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTPのポート。`465`は最初からTLSを使い、ほかのポートはSTARTTLSが必要です。                                  |
| `SMTP_USER`         | （空）                        | SMTPのユーザー名。                                                                                       |
| `SMTP_PASS`         | （空）                        | SMTPのパスワード。                                                                                        |
| `SMTP_ADMIN_EMAIL`  | （空）                        | Authのメールの送信元アドレス。                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | 新しいアカウントをメールなしで確認済みにします。SMTPが使えるようになったら`false`にしてください。                                   |
| `RESEND_API_KEY`    | （空）                        | 招待メール用のResendキー。SMTPの代わりに使われます。どちらもない場合、招待では共有用のコードが返されます。  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Casama自身のメールの送信者。                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | （空）              | SMTPサーバーや`RESEND_API_KEY`が失敗したときに、Casama自身のメールが代わりに使うResendキー。Authのメールには代替手段はありません。 |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | 代替手段の送信者。そのドメインはResendで認証済みである必要があります。                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | アプリが行き先を指定しなかった場合に、Authのメールのリンクが開く場所。Webアプリのアドレスを設定してください。  |
| `EMAIL_TEMPLATE_*`  | Casamaのブランドテンプレート     | AuthのメールテンプレートのURL（`_MAGIC_LINK`、`_CONFIRMATION`、`_INVITE`、`_RECOVERY`、`_EMAIL_CHANGE`、`_REAUTHENTICATION`）。独自のテンプレートを使うには、該当するものを上書きします。 |

Authのメール内のリンクは`<CASAMA_PUBLIC_URL>/auth/v1/verify`に向かい、CaddyがそれをAuthに送ります。

メールでの確認とサインインリンクをオンにするには：

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## サインアップと許可リスト

| 名前                     | 既定値                          | 内容                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | （空：最初のアカウント）       | インスタンスのオーナーのメールアドレス（カンマ区切り）。オーナーは管理コンソールを使えます。                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true`にすると、Supabase Authで新規サインアップを受け付けなくなります。                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | （空：誰でも）                  | サインアップできるメールアドレスまたはドメイン（カンマ区切り）：`ana@example.com,@example.org`（ドメインは`example.org`でも可）。       |
| `SIGNUP_HOOK_ENABLED`    | `false`（インストーラーは`true`を設定） | `true`にすると、Supabase AuthがCasamaのサインアップフックを呼び出します。許可リストに必要で、サインアップ時にライセンスのシートを確保します。 |
| `SIGNUP_WAITLIST`        | `auto`                           | Casama Cloudの順番待ちと招待による制限。`auto`は請求がオンの場合（つまりCasama Cloud）だけ有効という意味です。セルフホストのサーバーでは何もせず、何も変わりません。自分で使うスイッチは`SIGNUP_ALLOWED_EMAILS`、`SIGNUP_INVITED_ONLY`、`DISABLE_SIGNUP`です。 |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | アプリやサインアップ拒否の画面から、順番待ちへの登録やコードの入力のために案内する先。順番待ちがある場合にだけ使われます。               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Casama CloudのOpenRouterキーに設定された1日の支出上限を、ここにも反映したもの。順番待ちの1日ごとの受け入れは、前日にこの60%を超えた場合は1日休みます。順番待ちがある場合にだけ使われます。 |
| `AUTH_HOOK_SECRET`       | （空）                          | フックの署名シークレット（`v1,whsec_<base64>`）。AuthとAPIで共有します。                                                              |
| `SIGNUP_HOOK_URI`        | インストーラーが設定             | Authがフックを呼び出す先。すべてのインストールで`http://host.docker.internal:8787/hooks/auth/before-user-created`、つまりDockerのプライベートな`signup-hook`ネットワーク上のAPIです（このネットワークより前のサーバーは`https://<domain>/hooks/auth/before-user-created`を使っていました。`selfhost update`で移行されます）。 |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | サインイン後にSupabase Authが受け付けるリダイレクトURL（カンマ区切り）。アプリのために既定値を残してください。iPhone、Mac、Androidは`casama://`で、WindowsとLinuxは`127.0.0.1`のリスナーで戻ってきます。 |
| `SAML_ENABLED`           | `true`                           | Supabase AuthのSAML SSO。ワークスペースはAPIでIDプロバイダーを登録します（SAML SSOを含むビジネスライセンスが必要です）。                    |
| `ABUSE_CONTROLS`         | `auto`（セルフホストではオフ）    | `auto`、`on`、`off`のいずれか。サインアップ時の証明、コンピューター起動前のメール認証、エグレスの不正利用による利用停止を行います。Casama Cloud向けの設定です。    |
| `EGRESS_ABUSE`           | `off`                            | `on`にすると、エグレスプロキシがコンピューターからのメールと暗号資産のマイニング通信を拒否して報告します。                                          |

サインアップをチームに限定するには：

1. シークレットを生成します。

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. `.env`に追加します。

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. `casama selfhost up`を実行します。

許可リストは、GoogleやAppleを含むすべてのサインイン方法に適用されます。それ以外の人には「承認されたメールアドレスに限定されています」と表示されます。フックのシークレットがない状態で許可リストを設定すると、全員を許可するのではなく、すべてのサインアップを拒否します。

::: warning
`SIGNUP_HOOK_URI`は、空、`https://`アドレス、またはインストーラーが設定する`http://host.docker.internal:8787/…`アドレスのいずれかにしてください。それ以外の`http://`アドレスだと、フックをオフにしていてもSupabase Authが起動しません。
:::

## AppleとGoogleでのサインイン

サインイン画面には**Appleで続ける**と**Googleで続ける**があります。新しいサーバーではどちらもオフなので、これらを設定するまではメールでサインインします。これらは、Casamaに入るためのアカウントです。Gmail、カレンダー、ドライブ用のGoogleクライアントは別の設定で、下の[連携](#integrations)で説明します。

| 名前                     | 既定値 | 内容                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true`にすると、「Appleで続ける」がオンになります。                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | （空） | カンマ区切り。最初にServices ID、次にアプリID`ai.casama.app`を書きます。最初のものはブラウザーでのサインイン用で、アプリIDはiPhoneとMacのシステムシート用です。           |
| `APPLE_AUTH_SECRET`      | （空） | Appleのクライアントシークレット（署名付きトークン）。6か月以内に期限が切れます。切れる前に同じキーから新しいものを作成してください。そうしないと、ブラウザーでのサインインが失敗するようになります。             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true`にすると、「Googleで続ける」がオンになります。                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | （空） | Google CloudのWebクライアントID。自分でビルドしたアプリでiPhoneとMacのGoogleサインインシートを使うには、カンマのあとにそのiOSクライアントIDを追加します。           |
| `GOOGLE_AUTH_SECRET`     | （空） | そのクライアントのシークレット。                                                                                                                                                 |

AppleもGoogleも、`https://<your domain>/auth/v1/callback`に戻ってきます。このアドレスを正確に登録してください。Appleでは、Services IDの戻り先URLです。Googleでは、WebクライアントのリダイレクトURIとして承認するものです。AppleとGoogleが`CASAMA_PUBLIC_URL`とは別の名前でAuthに到達する場合は、そのアドレス全体を`AUTH_CALLBACK_URL`に設定します。

1. Apple Developerアカウントで、アプリID`ai.casama.app`のSign in with Appleをオンにします。Services IDとキーを作成し、`APPLE_AUTH_CLIENT_IDS`の最初にServices ID、次に`ai.casama.app`を書きます。
2. Google Cloudで、WebのOAuthクライアント（iOSやAndroidのクライアントではありません）を作成し、そのIDとシークレットをコピーします。
3. 値を`.env`に追加し、`casama selfhost up`を実行します。

Appleは、Sign in with Appleを使うアプリに対し、アカウントを削除した人のAppleトークンを取り消すよう求めています。同じSign in with Appleのキーをサーバーに渡すと、サーバーがこれを行います。アプリはサインイン時にAppleから返された情報を渡し、アカウントを削除するとAppleでそれが取り消されます。

| 名前                       | 既定値                | 内容                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | （空）                | Sign in with Appleのキー。`.p8`ファイルの内容、またはそのパス。 |
| `APPLE_SIGNIN_KEY_ID`      | （空）                | キーのID。                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | （空）                | AppleのチームID。                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | システムシートでのサインインに使うアプリID。                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | ブラウザーでのサインインに使うServices ID。                       |

## パスキー

設定 → パスキーでパスキーを追加すると、パスキー（Face ID、指紋、画面ロック）でサインインできます。自分のサーバーでは、ブラウザー上で自分のドメインのもとで使えます。App StoreとGoogle Playのアプリは`casama.ai`に結び付いているため、ほかのサーバーに接続しているときはパスキーを表示しません。

| 名前                 | 既定値               | 内容                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true`にすると、パスキーがオンになります。                                                               |
| `PASSKEY_RP_ID`      | （空）               | `https://`を除いたドメイン（例：`casama.example.com`）。オンにする場合は必須です。     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | 公開アドレス以外からもWebアプリを配信する場合の、配信元のアドレス（カンマ区切り）。 |

パスキーはドメインに属します。あとで`PASSKEY_RP_ID`を変えると、全員がパスキーを追加し直すことになります。

iPhoneとMacはAppleのシステムシートを使うため、クライアントIDの一覧に`ai.casama.app`が必要です。Android、Windows、Linux、Webはブラウザーを開くので、シークレットはそのために使われます。`ADDITIONAL_REDIRECT_URLS`には`casama://app/login-callback`（Android）と`http://127.0.0.1:*/auth/callback`（WindowsとLinux）を残してください。Webアプリを別のアドレスから配信する場合は、そのアドレスも追加します。

## モデルとAI Gateway

各自のモデルキーは、アプリ（設定 → モデルキー）または`casama credential add`で追加します。ローカルのOllamaを含め、OpenAI互換のエンドポイントならどれでも使えます。ここの設定はサーバー全体の既定値を変えます。

| 名前                        | 既定値            | 内容                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | OpenRouterでの新しいボットの既定モデル。                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | OpenAIでの新しいボットの既定モデル。                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`、`low`、`medium`、`high`、`xhigh`、`max`のいずれか。                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | ツールがこの数より多いボットは、残りを必要に応じて読み込みます。`0`でオフになります。                                                       |
| `CHATGPT_SIGN_IN`           | `auto`（オン）        | `auto`、`on`、`off`のいずれか。APIキーの代わりにChatGPTのプランを使えるようにします。各プランはその所有者だけが使えます。`auto`は、請求がオンでなければオンです。[ChatGPTのプランを接続する](/guide/bots#connect-a-chatgpt-plan)をご覧ください。 |
| `RUN_CONCURRENCY`           | `20`               | 1つのワーカーが同時に処理する実行の数。[スケーリング](/self-hosting/operations#scaling)をご覧ください。                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | そのうち1つのワークスペースが同時に進められる実行の数。ほかの実行は順番を待ちます。`0`で制限がオフになります。 |
| `AI_GATEWAY_URL`            | （空）            | モデルの呼び出しをCloudflare AI Gateway経由で送ります：`https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`。                     |
| `AI_GATEWAY_TOKEN`          | （空）            | 認証付きゲートウェイ用のトークン。`cf-aig-authorization`として送られます。                                                              |
| `GOOGLE_AI_API_KEY`         | （空）            | サーバー全体で使うGoogle AIキー。自前のGeminiキーやOpenAIキーがないワークスペースのライブ通話で使われます。それらの通話の料金はGoogleに支払います。 |
| `LIVE_CALL_RELAY`           | `on`               | `on`または`off`。請求がオンの場合、クレジットで支払うライブ通話はAPI（`PUBLIC_API_URL`）を経由し、アプリの報告ではなくGeminiが報告した量で請求されます。請求がない場合や`off`の場合、アプリはGeminiと直接やり取りします。 |

`AI_GATEWAY_URL`を設定すると、OpenAI、Anthropic、Google、xAI、OpenRouterのキーでの呼び出しがゲートウェイを経由し、キャッシュ、ログ、レート制限が使えます。独自のベースURLを持つ認証情報は、そのURLを使い続けます。

**ローカルモデル。** サーバー上で動くOllamaを使うには、[`OUTBOUND_ALLOW_CIDRS`](#network-and-egress)でサーバーからOllamaに接続できるようにし、ワーカーのコンテナから到達できるアドレスでOpenAI互換の認証情報として追加します。Docker Desktopでは`host.docker.internal`です。

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Linuxでは、代わりにホストのLANアドレスを使います（例：`http://192.168.1.20:11434/v1`）。

メモリー検索もローカルで動かすには`--embedding-model embeddinggemma`を（`ollama pull embeddinggemma`のあとで）追加し、画像を読めるのに名前で認識されないモデルには`--vision-model <name>`を追加します。詳しくは[ローカルモデル](/guide/bots#local-models)をご覧ください。

## オブジェクトストレージ

コンピューターのホームフォルダーはスリープ時にオブジェクトストレージにアーカイブされ、チェックポイントもそこに保存されます。既定では、スーパーバイザーはこれらを`objects` Dockerボリュームに保存します。ホストが1台なら追加の設定は不要です。

S3互換ストレージ（`s3`プロファイルのSeaweedFS、Cloudflare R2、AWS S3など）を使う場合、スーパーバイザーは次の設定を読み込みます。

| 名前                    | 既定値                | 内容                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | （ファイルシステム）           | S3互換ストレージを使う場合は`s3`。                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | ファイルシステムストア用のフォルダー。                                     |
| `S3_BUCKET`             | `s3`の場合は必須     | バケット名。                                                         |
| `S3_ENDPOINT`           | （AWS）                  | エンドポイント（例：`http://casama-s3:8333`、`https://<account>.r2.cloudflarestorage.com`）。 |
| `S3_REGION`             | （空）                | リージョン（例：R2では`auto`）。                                   |
| `S3_ACCESS_KEY_ID`      | （空）                | アクセスキー。`s3`プロファイルは、これを使ってSeaweedFSのユーザーも作成します。  |
| `S3_SECRET_ACCESS_KEY`  | （空）                | シークレットキー。                                                          |
| `S3_PREFIX`             | （空）                | バケット内のキーのプレフィックス。                                        |
| `S3_CREATE_BUCKET`      | （オフ）                  | `true`にすると、起動時にバケットを作成します。                                  |

::: warning 同梱のComposeファイルは、これらをスーパーバイザーに渡しません
`s3`サービスに届くのは`S3_ACCESS_KEY_ID`と`S3_SECRET_ACCESS_KEY`だけです。スーパーバイザーをS3に切り替えるには、[詳細設定](#advanced-settings)のとおり、Composeファイルの`supervisor`サービスの`environment:`に設定を追加します。ストアを切り替えても既存のアーカイブは移動しないので、コンピューターがスリープする前に切り替えるか、`objects`ボリュームの中身を自分でバケットにコピーしてください。
:::

同じホストでSeaweedFSを使う場合：

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

次に、プロファイルを指定して起動します。

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup`がアーカイブするのは`objects`ボリュームだけです。S3を使う場合は、ストレージプロバイダーのツールでバケットをバックアップしてください。

### ライブラリのファイル

APIとワーカーはもう1つのストアを持っています。ボットが返信で渡すファイル（ライブラリがバージョンごとに保管します）と、チャット内の画像、動画、音声です。既定では`library` Dockerボリュームで、`/data/library`にマウントされます。代わりにS3互換ストレージに保存するには、`.env`に次を設定します。ComposeがAPIとワーカーに渡します。

| 名前                            | 既定値         | 内容                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | （ファイルシステム）    | S3互換ストレージを使う場合は`s3`。                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | ファイルシステムストア用のフォルダー。                   |
| `LIBRARY_S3_BUCKET`             | `s3`の場合は必須 | バケット名。                                    |
| `LIBRARY_S3_ENDPOINT`           | （AWS）           | エンドポイント（例：R2のアドレス）。               |
| `LIBRARY_S3_REGION`             | `auto`          | リージョン。                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | （空）         | アクセスキー。                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | （空）         | シークレットキー。                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | バケット内のキーのプレフィックス。                      |

定期実行の`backup`コンテナには`library`ボリューム（`library.tar.gz`）が含まれます。`casama selfhost backup`には含まれません。[サーバーをバックアップする](/self-hosting/operations#back-up-your-server)をご覧ください。

## コンピューターとサンドボックス

これらはスーパーバイザーに設定します。ホスト型プロバイダーとその設定は[コンピュータープロバイダー](/self-hosting/computers)にあります。

| 名前                 | 既定値                 | 内容                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | 新しいコンピューターごとのメモリ（MB）。スワップも同じ量が上限です。APIは、サイズが記録されていないコンピューターもこの量として数えます。 |
| `COMPUTER_HOST_MEMORY_GB` | インストーラーが設定 | ホストするすべてのコンピューターが合計で使えるメモリ（GB）。これを超える起動は`capacity_full`で待機します。インストーラーは、マシンのメモリから4 GBを引いた値（最低2）を設定します。`0`は無制限です。[サーバーの容量](/self-hosting/operations#server-capacity)をご覧ください。 |
| `WARM_POOL_SIZE`     | `0`（オフ）               | 起動済みで待機させておくヘッドレスコンピューターの数。これにより新しいコンピューターがすぐに起動します。Dockerプロバイダー専用です。         |
| `SANDBOX_RUNTIME`    | インストーラーが設定    | コンピューター用のDockerランタイム。gVisorなら`runsc`、Dockerの既定なら空。                                 |

## ネットワークとエグレス

| 名前                    | 既定値           | 内容                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | （空）           | APIとワーカーが呼び出せるプライベートネットワーク（カンマ区切りのCIDR、例：`192.168.1.0/24`）。それ以外のプライベートアドレスはすべてブロックされます。     |
| `TURN_PUBLIC_HOST`      | インストーラーが設定 | 視聴者がTURNリレーに接続するときのホスト名。ドメイン、`--local`なら`localhost`、`--lan`ならLANアドレスです。                                                 |
| `TURN_HOST_PORT`        | `3478`            | TURNリレーを公開するホストのポートで、視聴者に渡されるポートでもあります。3478が使用中の場合、「このコンピューターでCasamaを実行」が別のポートに移します。              |
| `TURN_BIND`             | `0.0.0.0`         | TURNのポートが待ち受けるアドレス。`--local`は`127.0.0.1`を、`--lan`は`0.0.0.0`を設定します。                                                                            |

`OUTBOUND_ALLOW_CIDRS`は、サーバーがボットや人のために行う呼び出しに適用されます。たとえば、Ollamaなどのモデルのエンドポイント、Vaultwardenなどのパスワードマネージャー、接続、MCPサーバー、メモリーのバックエンドです。コンピューターが接続できる先は変わりません。エグレスプロキシは、コンピューターに対してプライベート、ループバック、リンクローカル（クラウドのメタデータ）、CGNAT、マルチキャスト、予約済みのアドレスを常にブロックします。

## 音声通話と電話

ボットがワークスペース自身のTwilioアカウントでほかの番号に電話をかける機能は、実装済みですが現在はオフです。試すには、サーバーで`PHONE_CALLS=true`を設定し（ボットが`voice.call`ツールを使えるようになります）、アプリを`--dart-define=PHONE_CALLS=true`でビルドします（管理者には**ワークスペース設定** → **電話発信**が表示されます）。Twilioが`PUBLIC_API_URL`にコールバックするため、公開された`https://`アドレスが必要です（Composeは`PUBLIC_API_URL`を`CASAMA_PUBLIC_URL`に設定します）。

PushKitでiPhoneに着信を鳴らしたり、変更があったときにすぐiPhoneとMacのウィジェットを更新したりするには、サーバーにアプリのバンドル用のAPNsトークンキーが必要です。

| 名前            | 既定値   | 内容                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | （空）   | APNsトークンキー。`.p8`ファイルの内容です。     |
| `APNS_KEY_ID`   | （空）   | キーのID。                                      |
| `APNS_TEAM_ID`  | （空）   | AppleのチームID。                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | アプリのVoIPプッシュのトピック。              |
| `APNS_TOPIC_APP` | `ai.casama.app` | アプリのバンドルID。ウィジェットのプッシュは`<bundle id>.push-type.widgets`に送られます。 |

キーがない場合、Casama Cloudにリンクしたサーバーは、ほかの通知と同じようにCasama Cloudのリレー経由でウィジェット更新のプッシュを送ります。プッシュが伝えるのは何かが変わったということだけで、ウィジェットは表示する内容をあなたのサーバーから取得します。リンクしておらずキーもない場合でも、iPhoneとMacのウィジェットは独自のスケジュールで更新されます。Androidのウィジェットは`FCM_SERVICE_ACCOUNT`で更新されます。

ウォッチアプリ（Apple WatchとWear OS）は、ウォッチではサーバーのアドレスを知ることができないため、専用のキーでサーバーに接続し、スマートフォンのアプリを通じてサインインします。プッシュは同じリレーを経由します。[Apple WatchでCasamaを使う](/guide/apple-watch)をご覧ください。

## プッシュ通知

| 名前                   | 既定値   | 内容                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | （空）   | アプリのビルドに使ったFirebaseプロジェクトのサービスアカウントJSON（1行で）。未設定ならプッシュなし。 |
| `FCM_SENDER_ID`        | （空）   | そのFirebaseプロジェクトの番号（送信者ID）。Casama for Chromeはこれを使ってプッシュを登録します。未設定の場合、Chromeが開いている間、拡張機能は1分ごとに確認します。 |

プッシュが届くのは、サービスアカウントと同じFirebaseプロジェクトでビルドされたアプリだけです。プッシュがなくても、アプリ内の受信トレイにはすべての通知が表示されます。

App StoreとGoogle PlayのアプリはCasamaのFirebaseプロジェクトでビルドされているため、自分のキーではそれらに届きません。代わりにサーバーをCasama Cloudにリンクすると、`FCM_SERVICE_ACCOUNT`が空である限り、通知と着信はそこを経由して無料で届きます。自分のコンピューター上のサーバーなら`casama selfhost remote on`、独自ドメインを持つサーバーなら`casama selfhost remote link`です。**プライベート通知**をオンにすると、通知にテキストは含まれません。[スマートフォンから自分のサーバーを使う](/self-hosting/remote-access#notifications)をご覧ください。

## 連携

| 名前                          | 既定値   | 内容                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | （空）   | Gmail、カレンダー、ドライブの接続に使う、自分のGoogle OAuthクライアント。                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | （空）   | そのシークレット。                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | （空）   | 1回のサインインで使えるZohoアプリ（Mail、CRM、Desk、Books）用の、自分のZoho OAuthクライアント。[接続](/guide/connections#zoho)をご覧ください。                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | （空）   | そのシークレット。                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | （空）   | 自動登録に対応していないアプリ用のOAuthクライアント。アプリIDごとのJSONで指定します：`{"slack":{"client_id":"...","client_secret":"..."}}`。                     |
| `COMPOSIO_API_KEY`            | （空）   | サーバー全体で使うComposioキー。サインインにサーバーが持っていないクライアントを必要とするアプリ（GitHub、Slack、Asana、Googleクライアントがない場合のGoogleのアプリなど）で、**Composioでサインイン**が表示されるようになります。管理コンソールのServicesタブで、各自のアカウントに戻すこともできます。 |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | アプリへのサインイン後に、各サービスが人を戻す先。サービス側で別のアドレスを使う必要がある場合にだけ変更します。                                 |
| `SEARXNG_URL`                 | （空）   | 独自の検索キー（Brave Search、Tavily、Parallel、Serper）を持たないワークスペースのWeb検索に使うSearXNGインスタンス。無料です。`./install.sh --search`で1つ起動できます（`http://searxng:8080`）。設定でJSON形式の結果を許可しておく必要があります。常に最後に試されます。 |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | キーを持たないワークスペース向けにサーバーが提供するWeb検索を、試す順に並べたもの。1つが失敗するか何も見つからなければ、次のものが応答します。名前は`parallel`、`serper`、`deepseek`、`searxng`です。キーのないプロバイダーはスキップされます。結果はワークスペースごとに6時間保持されます。 |
| `PARALLEL_API_KEY`            | （空）   | サーバーの[Parallel](https://parallel.ai) Searchキー（1,000回の検索につき$1）。サーバー側が支払い、利用状況には各検索の費用が表示されます。 |
| `SERPER_API_KEY`              | （空）   | サーバーの[Serper](https://serper.dev)キー。Googleの検索結果です（1,000回の検索につき$1）。 |
| `DEEPSEEK_SEARCH_API_KEY`     | （空）   | DeepSeekのSearch API用のDeepSeek APIキー（1,000回につき$0.75）。`SEARCH_PROVIDER_ORDER`に`deepseek`がある場合にだけ使われ、その場合、検索は中国にあるDeepSeekのサーバーに送られます。 |
| `UNSPLASH_ACCESS_KEY`         | （空）   | 外観での壁紙写真の検索。ない場合、アプリは独自のパターンと写真を表示します。                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | テーマ、カラースキーム、壁紙、スキル、アプリ、スターターボット、ルーティンのアイデア、レビュー済みプラグインを集めたオープンなギャラリー。`off`にするとオフになります。フォークでは代わりに独自の場所を指定できます。接続できないときも、組み込みのスタイル、スキル、アプリ、ボットは使えます。 |
| `GITHUB_API_TOKEN`            | （空）                     | GitHubからプラグイン、パック、スキルを取得するためのGitHubトークン。ない場合、GitHubがサーバーに許可するAPI呼び出しは1時間に60回です（Casamaは公開ファイルをraw.githubusercontent.comから読むので、1回の取得は数回の呼び出しで済みます）。ある場合は5,000回です。公開リポジトリ（読み取り専用）の権限を持つfine-grainedトークンで十分です。ワークスペース独自の`GITHUB_TOKEN`シークレットがあれば、引き続きそのプライベートリポジトリを開けます。 |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | （空）                     | サーバー全体で共有するTelegramボット（Telegramからワンタップで接続・サインアップ）用の、@BotFatherから取得したボットトークン。[チャットアプリ](/guide/chat-apps#casama-s-telegram-bot)をご覧ください。 |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | （空）                  | ホスト型ボットへのTelegram Webhookの呼び出しを検証するランダムなシークレット（16文字以上）。 |
| `DISCORD_CLIENT_ID`、`DISCORD_CLIENT_SECRET`、`DISCORD_PUBLIC_KEY`、`DISCORD_BOT_TOKEN` | （空） | サーバー全体で共有するDiscordアプリ。一度Discordでサインインすれば、ボットにDMを送ったり`/ask`を使ったりできます。APIとワーカーに設定します。ワーカーはGatewayへの接続を1つ維持します。[チャットアプリ](/guide/chat-apps#casama-s-discord-bot)と`infra/discord/`をご覧ください。 |
| `DISCORD_SERVER_INVITE_URL` | （空）                  | 自分のDiscordサーバーへの招待。共通のサーバーがない相手にボットがDMを開けないときに案内されます。 |
| `EMAIL_SIGNUP_NAME`           | （空）                     | メールで利用を始めたりチャットしたりするための、ホストしているメールドメインのローカル部（例：`get`）。[Casamaにメールする](/guide/chat-apps#email-casama-get-casama-app)をご覧ください。 |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | `EMAIL_SIGNUP_NAME`のアドレスから1日に送るセットアップ・接続メールの上限。 |
| `MESSENGER_HOSTED_PAGE_TOKEN` | （空）                     | `/hooks/messenger/hosted`で動く、サーバー全体のMessengerボット用のFacebookページのアクセストークン。[MessengerでCasamaを使う](/guide/chat-apps#casama-in-messenger)をご覧ください。 |
| `MESSENGER_HOSTED_APP_SECRET` | （空）                     | ホスト型MessengerのWebhookで`X-Hub-Signature-256`を検証するMetaアプリのシークレット。 |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | （空）                   | `/hooks/messenger/hosted`でのMetaのWebhookハンドシェイク用の、ランダムな検証トークン（16文字以上）。 |

チャット内の地図カードは、サーバーの設定ではなく、アプリのビルド時のキーを使います。[地図カード](/develop/contributing#map-cards)をご覧ください。

各OAuthアプリで、`https://casama.example.com/oauth/callback`をリダイレクトURIとして登録します。[接続](/guide/connections)をご覧ください。

### ギャラリー

`GALLERY_URL`以外のギャラリーの設定。ほとんどのサーバーでは既定値のままで問題ありません。

| 名前                   | 既定値                                    | 内容 |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | ギャラリーに署名を必須にするかどうか。`required`：サーバーは、`manifest.sig`が公開鍵で正しく検証できたカタログだけを信頼し、そうでなければギャラリーを利用不可と表示します。`optional`：カタログに署名があれば検証します（検証に失敗した署名があれば利用不可になります）。`off`：検証しません。公開鍵がない場合はオフです。 |
| `GALLERY_PUBLIC_KEY`   | （空）                                    | カタログのEd25519公開鍵（生の32バイトをbase64にしたもの）。空の場合、既定の`GALLERY_URL`ではCasama自身の鍵を使い、それ以外のアドレスでは鍵を使いません。独自のカタログに署名する場合（CIで`GALLERY_SIGNING_KEY`を使う）に設定します。 |
| `GALLERY_SOURCES`      | （空）                                    | メインのカタログに加えて使うカタログ（カンマ区切り）：`url`、`name=url`、または`name=url#<base64 public key>`。その項目は`team:weekly-review`のようなIDで表示されます。各フォルダーはギャラリーと同じ構成にし、同じ`node gallery/check.mjs`で確認します。接続できないカタログがあっても、欠けるのはその項目だけです。 |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | ギャラリーの項目に表示される「120人が利用中」などの数字の取得元。Casamaが公開している集計値です（10人未満は表示されません）。`off`にすると非表示になります。あなたのサーバー自身のインストール数はどこにも送られません。 |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | **ギャラリーに投稿**がプルリクエストを作成する先（`owner/repo`）。 |
| `GALLERY_SUBMIT_TOKEN` | （空）                                    | そのリポジトリでブランチのプッシュとプルリクエストの作成ができるGitHubトークン。空の場合、このサーバーでは**ギャラリーに投稿**がオフになります。 |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Casama Cloud専用（請求がオンの場合）：投稿した項目のアクティブユーザーが指定の人数に達した人に贈るクレジット。JSON（アクティブユーザー数 → クレジット）で指定します。各項目はそれぞれの段階を1回だけ獲得します。`off`で報酬がオフになります。数えるのは、メールアドレスを確認済みで、作成から7日以上たったアカウントを持ち、その項目を使った実行が成功した人だけです（項目の作者自身は数えません）。1人の投稿者に支払われるのは暦月（UTC）あたり最大$110で、残りは記録されて翌月に支払われます。 |

オフラインのサーバーはローカルのコピーを読み込めます。`casama gallery mirror <dir>`で作成したフォルダーを配信し、`GALLERY_URL`でそこを指定します。このコマンドはダウンロード時に署名を検証します。

## 請求

請求はCasama Cloud向けの機能です。同梱のComposeファイルはAPIとワーカーに`BILLING_ENABLED=false`を設定するため、Cloudのプラン、ペイウォール、クレジットの上限はなく、支払い関連の設定はどれも適用されません。サーバーで何ができるかは[ライセンス](/self-hosting/licenses)で決まります。`auto`が請求の有無に従う設定は、セルフホスト時の動作を保ちます。`ABUSE_CONTROLS`、`HEALTH_REQUIRES_ENCRYPTION`、`REFERRALS`はオフのまま、`CHATGPT_SIGN_IN`はオンのままです。

無料プランとギフトコード（`scripts/comps.sh`、`/v1/admin/comps`のルート）も請求の一部です。インスタンスのオーナーがオンにするまではオフで、請求のないサーバーでは贈れるものがありません。`COMP_LINK_BASE`（既定は`https://casama.ai/g`）は、新しいギフトコードのリンク先です。

コンピューターの利用時間は、それを動かす側にかかる費用で記録されます。E2BとDaytonaは公開価格で、Dockerはサーバーの按分です。価格は`COMPUTER_RATES`で変更できます。プロバイダー（`docker`、`e2b`、`daytona`、`local`、`casama-cloud`）ごとのJSONで、vCPU時間あたりとGB時間あたりのUSDで指定します：`{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`。管理コンソールの費用表に保存した料金は、`COMPUTER_RATES`より優先されます（下記参照）。

### 管理コンソールでのモデル、価格、リスト

インスタンスのオーナーは、リリースや再起動なしに管理コンソールでこれらを変更できます（D-373、D-374）。それぞれJSONで開き、横にコピー元として組み込みの値が表示されます。保存時にはすべての行が確認され、問題があれば一覧つきで値全体が拒否されます。保存した値は、1分以内にすべてのプロセスに反映されます。空の値は組み込みの値を意味します。新しいサーバーや古いサーバーが読めない行はスキップされ、組み込みの値が代わりに使われます。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| 場所 | 項目 | 優先される対象 |
| --- | --- | --- |
| Services > Model catalog（モデルカタログ） | プロバイダーごとの既定・小型・テスト・おすすめのモデル、価格と機能の行（正確なID、または`pattern`の正規表現）、OpenRouterのモデルの画像価格。価格は100万トークンあたりのUSD（画像価格は1枚あたり）で、$1,000（画像は1枚$5）を超える値は拒否されます。 | コード内の行。プロバイダーのリアルタイムの価格表が報告する価格は、引き続き行より優先されます。`DEFAULT_MODEL_OPENROUTER`と`DEFAULT_MODEL_OPENAI`は、引き続きカタログの既定値より優先されます。 |
| Pricing > Cost tables（費用表） | 音声（音声認識は1分あたり、Geminiの音声合成は1,000文字あたり、Gemini Liveは1分あたり）、Gemini Liveのトークン価格、プロバイダー別のコンピューター料金、メディア（画像1枚、動画1秒）、販売するドメインの末尾と購入上限（ワークスペースの最初の月は3件、その後は月10件）。 | コード内の値。コンピューターには`COMPUTER_RATES`、ドメインの末尾には`CASAMA_DOMAINS_TLDS`（どちらも何も保存されていないときに使われます）。`"domain_tlds": null`を保存すると、これらに戻ります。 |
| Services > Browser guard sites（ブラウザーガードのサイト） | ガードの既定でオフの種類（`banking`、`health`、`passwords`、`government`）に追加するホスト。 | なし（追加するだけです）。コード内のリストは常に確認され、各自が種類をオンに戻すこともできます。Chrome拡張機能は1時間に1回、`GET /v1/browser-guard`からこれを読み込みます。 |
| Services > Call limits（通話の上限） | ライブ通話とボットからの着信（D-426）：静かな通話を切るまでの`silence_seconds`（60、20–900）、`heartbeat_seconds`（15、5–60）、アプリからハートビートが途絶えた通話をサーバーが終了するまでの`abandoned_seconds`（60、60–900）、`max_call_minutes`（60、5–240）、上限の何秒前にボットが相手に知らせるかの`warning_seconds`（60、15–300）、1人が1日に受ける着信数の`ring_daily_cap`（3、0–20、0はボットが着信を鳴らさない）、ボットが同じ人に再び着信を鳴らすまでの`ring_cooldown_minutes`（30、0–1440）。`{"limits": {...}}`を使った`GET`/`PUT /v1/admin/call-limits`でも設定できます。 | コード内の既定値。範囲外の値は保存時に拒否されます。ハートビートは最大で`abandoned_seconds`の3分の1、警告は最大で最長通話時間の半分に抑えられます。アプリは、次に始める通話から無音の上限とハートビートを使います。 |

価格を変えると、それ以降の利用料金が変わります。すでに請求された分は変わりません。モデルキー画面のプロバイダー（どれをチャット用に、どれをその他のキーとして、どの順で、どんなヒントつきで表示するか）は、サーバーの`/v1/config`の`key_providers`から取得されます。古いアプリは独自のリストを使います。

声かけとセットアップのプロンプトは管理コンソールにはありません。これらはギャラリーのコンテンツで、レビュー済みのプルリクエストで変更し、組み込みのテキストがフォールバックになります。[ギャラリーカタログの形式](/develop/gallery-format#prompts)をご覧ください。

### Casama Cloudだけが使う設定

サーバーはこれらを読み込み、Composeファイルもほとんどを渡しますが、効果があるのは`BILLING_ENABLED=true`の場合だけです。自分のサーバーでは空のままにしてください。

| 名前 | 用途 |
| --- | --- |
| `DODO_*`、`REVENUECAT_*` | Web、App Store、Google Playでの支払い |
| `REFERRALS`、`REFERRAL_REWARD_USD`、`REFERRAL_WELCOME_USD`、`REFERRAL_REWARD_CAP`、`REFERRAL_REDEEM_DAYS`、`REFERRAL_LINK_BASE` | 友だち招待のクレジット |
| `PARTNERS`、`PARTNER_RATE`、`PARTNER_HOLD_DAYS`、`PARTNER_CLAIM_DAYS`、`PARTNER_WINDOW_MONTHS`、`PARTNER_LINK_BASE`、`TOLT_API_KEY`、`TOLT_PROGRAM_ID`、`TOLT_API_URL` | Casama Partners：クリエイターコードと報酬（請求がオンなら有効。支払いにはToltを使用） |
| `SIGNUP_PROOFS`、`SIGNUP_POW_DIFFICULTY`、`APP_CHECK_PROJECT_NUMBER` | サインアップの不正利用対策 |
| `CASAMA_LINK_CLOUD` | ほかのサーバーへのCasama Linkの提供（請求がオンなら既定でオン） |
| `CLOUD_MODEL_UPSTREAM_URL`、`CLOUD_MODEL_UPSTREAM_KEY`、`CLOUD_MODEL_MARKUP`、`CLOUD_COMPUTER_USD_PER_HOUR` | リンクしたサーバーのモデル呼び出しとコンピューターの送り先と料金 |
| `CLOUD_MODEL_PROVIDER_SORT`、`CLOUD_MODEL_PROVIDERS` | `CLOUD_MODEL_UPSTREAM_KEY`での呼び出しを、どのOpenRouterプロバイダーが処理するか。1つのモデルを多くのプロバイダーが数倍も違う価格で販売しており、それぞれが独自のプロンプトキャッシュを持っています。`price`（既定）は最も安いものから試し、`throughput`と`latency`は速さで順位を付け、`off`はOpenRouter自身のプロバイダー間の振り分けに任せます。`CLOUD_MODEL_PROVIDERS`は、ほかより先に順番に試すプロバイダーのタグをカンマ区切りで並べたものです（例：`wafer,deepinfra/fp8`）。ワークスペース独自のOpenRouterキーには影響しません |
| `CLOUD_MODEL_CHAT_SORT` | 人が応答を待っているチャットのモデルステップに使う別の並べ方（`price`、`throughput`、`latency`）。私たちのテストでは、`throughput`は約3倍の価格で約2.4倍速く応答しました。ルーティン、声かけ、バックグラウンドの作業は`CLOUD_MODEL_PROVIDER_SORT`のままです。既定では未設定で、チャットもその並べ方を使います |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | それらのチャットステップでOpenRouterが使ってよい精度。未設定の場合、ツール呼び出しを未検証の4ビット・6ビットのホスト（int4、fp4、mxfp4、nvfp4、fp6）を除外し、精度を明示しないホストは残します。カンマ区切りのリスト（例：`fp8,bf16`）を指定するとそれに置き換わり、`off`ならすべて許可します。ルーティンとバックグラウンドの作業には影響しません |
| `CLOUD_MODEL_SMART` | 実行が行き詰まったとき（同じステップが2回続けて失敗した、または2つのステップが続けて人に引き渡された）に、1回のモデル呼び出しだけに使う、より強力なモデル。その後、実行は元のモデルに戻ります。使うのは、サーバー共有のOpenRouterキーと既定のモデルで動く実行だけで、ワークスペース独自のキーや選んだモデルでは使いません。モデルはそのOpenRouterキーで許可されている必要があります（モデルの許可リストを持つキーでは拒否され、呼び出しは実行自身のモデルに戻ります）。既定では未設定で、オフです |
| `CASAMA_LINK_ZONE`、`CASAMA_LINK_CF_ACCOUNT_ID`、`CASAMA_LINK_CF_ZONE_ID`、`CASAMA_LINK_CF_API_TOKEN` | リンクしたサーバーのアドレスとトンネルを管理するゾーンとCloudflareアカウント |
| `CASAMA_LINK_SIGN_IN_URL` | ワークスペースの管理者がリンクコードを承認する場所（既定は`<PUBLIC_APP_URL>/link`） |
| `CASAMA_LINK_PARKING`、`CASAMA_LINK_PARK_AFTER_DAYS` | 連絡が途絶えたサーバーのトンネルの削除（`off`、`dry-run`、`on`。14日後） |
| `CASAMA_LINK_TUNNEL_ALERT`、`CASAMA_LINK_RECORD_LIMIT` | トンネル数とDNSレコード数についてインスタンスのオーナーに警告するタイミング（トンネル700件、レコード200件） |
| `CASAMA_LINK_TURN_KEY_ID`、`CASAMA_LINK_TURN_API_TOKEN` | コンピューターから離れた場所でのライブビュー用のリレー（CloudflareのTURNサービス） |
| `TREG_API_KEY`、`TREG_RESALE` | Tregを通じた有料データの再販 |
| `SUPPORT_INBOX`、`SUPPORT_ASSISTANT`、`SUPPORT_MODEL`、`SUPPORT_DAILY_USD`、`SUPPORT_MESSAGES_PER_DAY`、`DOCS_URL` | ヘルプとサポート：アプリからのメッセージの送り先（既定はsupport@casama.aiで、メール設定を使って送信）と、`CLOUD_MODEL_UPSTREAM_KEY`で動く無料のサポートアシスタント（モデル、1日の支出上限$10、1人1日60件のメッセージ、更新元のドキュメント） |
| `SUPPORT_WEB`、`SUPPORT_WEB_UPSTREAM_KEY`、`SUPPORT_WEB_MODEL`、`SUPPORT_WEB_DAILY_USD`、`SUPPORT_WEB_MESSAGES_PER_DAY`、`SUPPORT_WEB_ORIGINS`、`TURNSTILE_SITE_KEY`、`TURNSTILE_SECRET_KEY` | 公開Webページ上のCasama Help。サインインしていない訪問者向けで、ドキュメントをもとに回答し、アカウントは見ません。本番環境ではCloudflare Turnstileのキーがある場合にだけ動くので、設定しない限りオフです。専用のモデルキー（なければ`CLOUD_MODEL_UPSTREAM_KEY`）、モデル、1日の支出上限（$5）、訪問者のアドレスごとの1日のメッセージ数（20）、呼び出しを許可するページ |
| `ABUSE_INBOX` | アプリ内からの報告をメールで送る先（既定はabuse@casama.ai）。報告は管理コンソール > Reportsにも表示されます |
| `WEB_RISK_API_KEY` | Web Risk APIを有効にしたGoogle CloudのAPIキー。設定すると、公開ページとサイトは新規作成時や変更時、さらに毎週、Googleのマルウェアとフィッシングのリストとも照合されます。リストに載ったページは、管理コンソール > Reportsで承認するか取り下げるまで保留されます（「このページは審査中です」）。月10万回までの照会は無料（それ以降は1,000回につき$0.50）で、ワーカーは月95,000回で止めます。未設定の場合は、組み込みのフィッシングパターンの確認だけが行われます（作成から7日未満のページにあるパスワードやカードの入力欄、またはページのタイトルに大手ブランド名とサインイン関連の語がある場合） |
| `ACCOUNT_EMAILS`、`EMAIL_POSTAL_ADDRESS` | プランと購入に関するメール（トライアル終了、支払い失敗、プラン終了、クレジット残りわずか）と、短いウェルカムメールのシリーズ。ウェルカムメールとヒントのメールは`EMAIL_POSTAL_ADDRESS`が設定されている場合にだけ送られ、それぞれにワンクリックの配信停止が付きます |

## Casama Link

Casama Linkは、あなたのサーバーをCasama Cloudのワークスペースにつなぎます。[Casama Linkの概要](/guide/casama-link)をご覧ください。

| 名前                | 既定値   | 内容                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | （空）   | Casama Cloudのアドレス：`https://api.casama.ai`。                             |
| `CASAMA_CLOUD_KEY`  | （空）   | サーバーのCasama Linkキー（`kcc_...`）。空の場合、Casama Linkはオフです。サーバーはこれを一度だけVaultに保存し、以降はそこから読み込みます。 |

Casama Cloudのモデルには、この2つは不要です。**設定 → モデル → Casama Cloud**（または`casama selfhost cloud-models on`）は、キーを自分でVaultに保存し、サーバーを再起動することもありません。`CASAMA_CLOUD_URL`がない場合、サーバーは`CASAMA_LICENSE_SERVER`（既定は`https://api.casama.ai`）をCasama Cloudのアドレスとして使います。

両方を設定すると：

- キーで通知を送れて、`FCM_SERVICE_ACCOUNT`が空であれば、通知はCasama Cloud経由で届きます。
- キーに`computers`スコープがあれば、`casama-cloud`コンピュータープロバイダーが使えます。
- キーに`models`スコープがあれば、ワークスペースは、ベースURLが`<cloud>/link/v1/models`でキーがCasama LinkキーのOpenRouterモデルキーを追加できます。

[クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud)をご覧ください。

**リモートアクセス。** `casama selfhost remote on`（またはデスクトップアプリの**スマートフォンで使う**）は、上の2つとあわせて下の設定を書き込み、アドレスとサインアップの設定を変更します。これらは手動で設定しないでください。[設定される内容](/self-hosting/remote-access#what-gets-set)をご覧ください。

| 名前                     | 既定値   | 内容                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`：サーバーはCasama Linkを通じて公開アドレスを保持し、`connector`コンテナが動き（Composeプロファイル`link`）、`turn`コンテナがCasama Cloudのリレーに転送します。 |
| `CASAMA_INSTANCE_ID`     | （空）   | Casama CloudでのこのサーバーのID。同じIDなら同じアドレスになります。    |
| `CASAMA_LOCAL_URL`       | （空）   | サーバー自身のコンピューター上でのアドレス。そのコンピューターのアプリは引き続きこちらを使います。 |
| `SIGNUP_INVITED_ONLY`    | （空）   | `true`：ワークスペースへの招待が保留中のメールアドレスだけがアカウントを作成できます。サインアップフックが必要です。 |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | コンピューターから離れた場所でのライブビューのために、`turn`コンテナがボットのコンピューターを転送する先。Casama Cloudのリレーと一致している必要があります。 |

ComposeはAPI用に`CASAMA_LINK_TOKEN_FILE`（`/link/token`。APIが`link`ボリュームにコネクターのシークレットを保管する場所）と`CONNECTOR_URL`（`http://connector:2000`。コネクターの準備完了チェック）も設定します。

## サイトとドメイン

サイトとは、専用のアドレスでWebに公開したページです（[サイトとドメイン](/guide/sites-and-domains)を参照）。サイトはPagesのポート（`PAGES_PORT`、Composeでは8790）から配信されます。これは`PAGES_URL`を配信するのと同じプロセスで、リクエストのホスト名で振り分けます。

サイトのアドレスは、サイト用ドメインを設定するまでオフです。

1. サイト専用のドメインを選び、アプリやAPIのドメインは絶対に使わないでください。そこにあるサイトがアプリのCookieを読めてしまいます。たとえば`sites.example.com`や、専用のドメインを使います。
2. ワイルドカードレコードをPagesのポートに向けます。`*.sites.example.com`と`sites.example.com`をサーバー（または、それらをポート8790に転送するトンネルやプロキシ）に向け、ワイルドカード証明書を用意します。Cloudflare Tunnelの背後では、`http://api:8790`へのキャッチオールのイングレスルール1つで、すべてのアドレスをカバーできます。
3. `CASAMA_SITES_ZONE=sites.example.com`を設定し、APIを再起動します。

| 名前                | 既定値            | 内容                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | （空：サイトはオフ） | サイト用ドメイン。各サイトに`https://<name>.<zone>`が割り当てられます。            |
| `CASAMA_SITES_SERVER_IPV4` | （空）     | 独自ドメインを接続する人が、ネイキッドドメイン（`example.com`）を向けるアドレス。 |
| `CASAMA_SITES_SERVER_IPV6` | （空）     | 同じくIPv6用。                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`：ネイキッドドメインのレコードはサーバーを指し、ドメインは`www`に転送されます。`aname`：その人のDNSホストがネイキッドドメインのCNAMEをフラット化し（ALIAS/ANAME）、ネイキッドドメインから直接配信されます。 |
| `CASAMA_SITES_DOH_URLS` | CloudflareとGoogle | 接続したドメインのレコードの確認に使うDNS-over-HTTPSリゾルバー（カンマ区切り）。 |

`www`、`mail`、`api`など、サーバー用に確保された名前はサイトでは使えません。`d-`のあとに16文字が続く名前も、接続したドメイン用に確保されているため使えません。

### 接続したドメイン

サーバーが任意のホスト名の証明書を作成できるようになると、各自のドメインにサイトを置けるようになります。次のどちらかを選んでください。

- **自前のエッジ**（`CASAMA_SITES_OWN_EDGE=true`）：名前が初めて開かれたときに、スタックのCaddyがAPI（`http://api:8787/internal/tls-ask`）に確認したうえで証明書を作成します。APIが許可するのは、有効なサイトのアドレスか、証明のあるドメインのホストだけです。同じスイッチでCaddyのキャッチオールのサイト（`sites-edge-true.caddy`）もオンになるので、サイト用ドメインのアドレスもこれで配信されます。ポート80と443は、トンネルを経由せず直接Caddyに届く必要があります。各自は`CASAMA_SITES_SERVER_IPV4`/`IPV6`への`A`/`AAAA`レコード（またはPagesのホストへのCNAME）と、ドメインの所有を証明する`TXT`レコードを追加します。
- **Cloudflare for SaaS**（3つの`CASAMA_SITES_CF_*`設定）：Cloudflareが、サイト用ドメインのゾーンでカスタムホスト名の証明書を作成します。トンネルはそのまま使えます。

| 名前                      | 既定値   | 内容                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`：自前のCaddyが証明書を作成します（オンデマンドTLS）。        |
| `CASAMA_SITES_CF_ZONE_ID` | （空）   | Cloudflare for SaaSを有効にした、サイト用ドメインのCloudflareゾーン。      |
| `CASAMA_SITES_CF_API_TOKEN` | （空） | そのゾーンだけに「SSL and Certificates: Edit」の権限を持つトークン。            |
| `CASAMA_SITES_CF_API_URL` | CloudflareのAPI | テスト専用。                                                 |

どちらもない場合、**自分のドメインを使う**は表示されません。Casamaでのドメイン購入はCasama Cloud専用で、レジストラーのアカウントを設定しない限り、セルフホストのサーバーではオフのままです（リポジトリの`docs/DOMAINS-RUNBOOK.md`を参照）。

## テレメトリーと可観測性

| 名前                           | 既定値                                   | 内容                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on`にすると、週に1回匿名の集計値を送ります（下記参照）。                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | テレメトリーの送信先。                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto`（`SENTRY_DSN`が設定されていればSentry、なければ`POSTHOG_API_KEY`が設定されていればPostHog、どちらもなければなし）、`sentry`、`posthog`、`none`のいずれか。 |
| `SENTRY_DSN`                   | （空）                                   | Sentryプロトコルに対応したDSN（sentry.io、セルフホストのSentry、GlitchTip）。                                                   |
| `POSTHOG_API_KEY`              | （空）                                   | エラーレポート用（`PRODUCT_ANALYTICS=on`の場合はプロダクト分析用にも）のPostHogプロジェクトキー。                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on`にすると、プロダクトのイベントと日次サマリーを分析サービス（PostHog、Google Analytics 4、またはその両方）に送ります（Casama Cloudではオン）。少なくとも1つのキーが必要です。オプトアウトした人とワークスペースは除外されます。 |
| `ANALYTICS_PROVIDERS`          | （キーのあるすべてのプロバイダー）                | プロダクトのイベントを受け取るプロバイダー：`posthog`、`ga4`、`posthog,ga4`、`none`のいずれか。空にすると、キーが設定されている各プロバイダーを使います。 |
| `GA4_MEASUREMENT_ID`           | （空）                                   | Google Analytics 4（無料）：サーバーのイベント用のWebデータストリームの測定ID（`G-…`）。                       |
| `GA4_API_SECRET`               | （空）                                   | そのストリーム用のMeasurement Protocol APIシークレット（管理 → データストリーム → 該当ストリーム → Measurement Protocol APIシークレット）。 |
| `GA4_PROPERTY_ID`              | （空）                                   | 任意。数字のGA4プロパティID。下の設定とあわせると、完全削除したアカウントがGA4からも削除されます。            |
| `GA4_SERVICE_ACCOUNT_JSON`     | （空）                                   | その削除のための、該当プロパティの編集者権限を持つGoogleサービスアカウントのJSONキー。                              |
| `ANALYTICS_ENVIRONMENT`        | （`NODE_ENV`）                              | 分析とエラーのイベントに付く`environment`タグ：`production`、`staging`、`development`のいずれか。                       |
| `INTERNAL_EMAILS`              | （空）                                   | 自分のアカウントやテスト用アカウントのメールアドレス（カンマ区切り）。これらのイベントには内部用の印（PostHogでは`is_internal`、Google Analyticsでは`traffic_type=internal`）が付くので、除外して集計できます。アドレス自体はどちらのサービスにも送られません。 |
| `INTERNAL_EMAIL_DOMAINS`       | （空）                                   | 同じく、ドメイン単位（`example.com`）で指定します。大文字と小文字は区別しません。                                           |
| `POSTHOG_PERSONAL_API_KEY`     | （空）                                   | 任意。personの書き込みスコープを持つPostHogの個人APIキー。アカウントを完全削除すると、PostHogのpersonとイベントも削除されます。 |
| `POSTHOG_PROJECT_ID`           | （空）                                   | 上のキーが属するPostHogプロジェクト。                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | personの削除に使うPostHogのアプリのアドレス（リージョン、またはセルフホストのアドレス）。                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | PostHogのデータ取り込みアドレス。別のリージョンやセルフホストのPostHogを使う場合に指定します。                                               |
| `LOG_LEVEL`                    | `info`                                    | APIとワーカーのログの詳細度：`debug`、`info`、`warn`、`error`のいずれか。                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | （空）                                   | トレースをOpenTelemetryのコレクターに送ります。                                                                           |
| `LANGFUSE_BASE_URL`            | （空）                                   | Langfuseのアドレス。Langfuseの3つの設定がすべてそろうと、実行がLLMのトレースを送ります（ワークスペースはオプトアウトできます）。                   |
| `LANGFUSE_PUBLIC_KEY`          | （空）                                   | Langfuseの公開キー。                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | （空）                                   | Langfuseのシークレットキー。                                                                                                 |
| `METRICS_TOKEN`                | 自動生成                                 | `/metrics`のPrometheusメトリクス用のBearerトークン。ない場合、本番環境では`/metrics`はオフです。                     |

**テレメトリー**は、オンにしない限りオフです。`TELEMETRY=on`にすると、ワーカーは週に1回、ランダムなインスタンスID、Casamaのバージョン、2つの数値（過去7日間にアクティブだったボット数とユーザー数）を送ります。それ以外は何も送りません。名前、メールアドレス、コンテンツ、キー、アドレスは含まれません。

**プロダクト分析**は、指定した送信先にだけ送られます。各プロバイダーはキーを設定するとオンになり、`ANALYTICS_PROVIDERS`の1行でその中から選べます（たとえばGoogle Analyticsだけを使うなら`ga4`、キーを残したまま全部止めるなら`none`）。GA4が受け取るのは個人に結び付いたイベントだけで、ワークスペース単位のイベントと日次サマリーはPostHogにだけ送られます。自分でビルドしたアプリは、`client/config/telemetry.json`でプロバイダーを指定した場合にだけ分析データを送ります（クライアントのREADMEを参照）。

**エラーレポート**は送信前に整理されます。リクエストの本文、ヘッダー、Cookie、ユーザーは除かれ、シークレットらしき値とメールアドレスは伏せられます。自分でビルドしたアプリは、`client/config/telemetry.json`で`CRASHLYTICS_ENABLED=true`にすると、自分のFirebase Crashlyticsにもレポートできます（iOS、Android、macOS）。これはアプリの「利用状況データとクラッシュレポートを共有」スイッチに従います。

### どのクラッシュレポーターを動かすか

アプリが一度に動かすクラッシュレポーターは1つです（D-417）。Sentry、Firebase Crashlytics、PostHogのエラー追跡のいずれか、またはなしです。2つ同時に動かすと、ネイティブのクラッシュシグナルを取り合い、同じクラッシュが2つのダッシュボードに分かれてしまいます。アプリで何が動かせるかはビルドで決まります。Sentryには`SENTRY_DSN`、PostHogには`POSTHOG_API_KEY`が必要です。Crashlyticsには`CRASHLYTICS_ENABLED=true`とFirebaseプロジェクトが必要で、iOS、Android、macOSでしか動きません。`ERROR_REPORTING=none`にするとすべて無効になります。

どれを動かすかは、新しいビルドなしで、管理 → アプリ設定のリモートアプリ設定から切り替えられます（[リモートアプリ設定](/self-hosting/operations#remote-app-settings)）。

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

キーは`default`と、プラットフォームの`ios`、`android`、`macos`、`windows`、`linux`、`web`です。値は`sentry`、`crashlytics`、`posthog`、`none`のいずれかです。アプリは起動のたびに、どのレポーターも起動する前に、次の順で選びます。

1. 前回の確認時に保存した設定のうち、このプラットフォームの値、なければ`default`。
2. それが未設定か、ビルドがこのプラットフォームでそれを動かせない場合は、ビルド自身の`ERROR_REPORTING`（`auto`は、DSNがあればSentry、なければキーがある場合にPostHog）。
3. ビルドがそれも動かせない場合は、なし。

`none`にすると、クラッシュレポートは常にオフになります。変更は30分以内にアプリに届き、次の起動時に反映されます。この設定を知らないアプリは無視します。「利用状況データとクラッシュレポートを共有」スイッチは、引き続き選ばれたレポーターをオフにします。PostHogのプロダクト分析はこの設定に左右されません。公式ビルドは、設定されているすべてのレポーターにクラッシュのシンボルをアップロードする（scripts/upload-symbols.sh）ので、切り替えてもクラッシュが読めなくなることはありません。サポート情報（設定 → ヘルプ）に、使用中のレポーターが表示されます。

## バックアップとアラート

これらはサーバーではなく、オプションの`backup`プロファイルと`monitoring`プロファイルが読み込みます。運用のページで説明しています。

| 名前 | 内容 |
| --- | --- |
| `CASAMA_BACKUPS` | `--backups`付きでインストールすると`on`になり、インストーラーを再実行しても`backup`プロファイルが維持されます。 |
| `BACKUP_*` | `backup`コンテナがアップロードする場所とタイミング。[オフサイトバックアップ](/self-hosting/operations#off-site-backups)をご覧ください。 |
| `ALERT_EMAIL` | Alertmanagerが上記のSMTP設定を使ってアラートをメールで送る先。[アラート](/self-hosting/operations#alerts)をご覧ください。 |
| `CASAMA_BACKUP_RECIPIENTS` | `casama selfhost backup`が`.env`ではなくシェルから読み込みます。`--encrypt`用のageの受信者です。 |

## シークレットの保存先

ボットの名前付きシークレットは、既定ではデータベース内のSupabase Vaultに保存されます。ワークスペースの管理者は、ワークスペース設定 → **シークレットの保存場所**で、マシンアイデンティティのクライアントIDとシークレットを使ってInfisicalに保存するよう切り替えられます。サーバー側の設定はありません。Casamaのほかの認証情報（モデルキー、接続のトークン）は、どちらの場合もVaultに残ります。

## 暗号化キー

保存データの暗号化は、Postgres内のメッセージの内容、実行イベント、メモリー、要約、チケットのテキスト、ページ、ナレッジを封印します。既定ではオフで、サーバーにキーがあれば、ワークスペースごとにオーナーがオンにします。

| 名前                               | 既定値         | 内容                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | （自動生成）     | ワークスペースのキーを包むサーバーキー（32バイト、base64）。KMSが設定されていなければ`install.sh`が作成します。バックアップしておいてください。 |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | （空）         | ローテーション中の古いキー（カンマ区切り）。                                                                  |
| `CONTENT_KMS_KEY_ID`               | （空）         | 代わりにAWS KMSを使う場合の、キーのIDまたはARN。                                                                       |
| `CONTENT_KMS_REGION`               | （空）         | KMSキーのリージョン。                                                                                           |
| `AWS_ACCESS_KEY_ID`                | （空）         | KMS用のAWS認証情報。                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | （空）         | KMS用のAWS認証情報。                                                                                        |
| `AWS_SESSION_TOKEN`                | （空）         | 一時的な認証情報用のセッショントークン（任意）。                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto`（オフ）    | `on`にすると、保存データの暗号化がオンのワークスペースにだけヘルスケアデータを保存します。                                         |

::: danger キーをバックアップする
キーがないと、暗号化されたコンテンツは読めません。サーバー以外の場所にコピーを保管してください。
:::

**サーバーキーをローテーションする：**

1. `openssl rand -base64 32`で新しいキーを生成します。
2. 現在の値を`CONTENT_ENCRYPTION_KEY_PREVIOUS`に移し、新しいキーを`CONTENT_ENCRYPTION_KEY`に入れます。
3. `casama selfhost up`を実行します。
4. 1時間以上待ちます。ワーカーの1時間ごとのメンテナンスが、まだ古いサーバーキーを使っているワークスペースのキーをすべて包み直します。オーナーは、ワークスペース設定ですぐにワークスペースのローテーションを行うこともできます。
5. `CONTENT_ENCRYPTION_KEY_PREVIOUS`を削除し、もう一度`casama selfhost up`を実行します。

ローテーションでは、ワークスペースのキーと各自の「あなたについて」のキーを包み直しますが、行は書き換えません。検索では封印されたテキストの中を見られません。メモリーとナレッジの検索は埋め込みだけを使い、埋め込みは暗号化されません。

**データベースが漏えいした場合：** サーバーキーのローテーションだけでは不十分です。データベースのコピーと古いサーバーキーがあれば、古いデータキーを開けてしまうからです。データキーも置き換えてください。

1. 上記の手順でサーバーキーをローテーションします。
2. インスタンスのオーナーとして`POST /v1/admin/encryption/replace-keys`を呼び出します。すべてのワークスペースのデータキーと、すべての人の「あなたについて」のキーが置き換わります。ワークスペースのオーナーは、`POST /v1/orgs/{id}/encryption/replace-key`で1つのワークスペースについて同じことができます。
3. ワーカーはバックグラウンドで、1列あたり1分に500行のペースで、すべての行を新しいキーで暗号化し直します。行の復号と再暗号化はPostgresではなくサーバーで行われ、その間も行は通常どおり読み込めます。完了するまで、ワークスペースの暗号化の状態には`rekeying: true`と表示されます。
4. 古いキーは、最後の行が移ってから15分後、データベース内のどこにもそのキーで暗号化された値が残っていない状態になった時点で削除されます。

漏えいしたコピー内のコンテンツは、それを持つ人には読めたままです。キーの置き換えで保護されるのは、それ以降のすべてのデータです。

## 監査ログの転送とエンタープライズ機能

SAMLシングルサインオン、監査ログのエクスポート、監査ログの転送には、それらを含むビジネスライセンスが必要です（年間ライセンスにはシングルサインオンと監査ログの転送が加わります）。キーは`CASAMA_LICENSE_KEY`に入れるか、アプリで入力します。[ライセンス](/self-hosting/licenses)と[監査ログの転送](/self-hosting/operations#audit-log-forwarding)をご覧ください。

## プライバシーと保持期間

| 名前                           | 既定値   | 内容                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | アカウント削除のリクエストから完全削除までの日数（0〜30）。                                            |

削除されたアカウントは、単独で所有するワークスペースとコンピューターのスナップショットとともに完全削除されます。実行イベントは、各ワークスペースの保持期間の設定（既定は180日）に従って保持されます。[プライバシー](/guide/privacy)をご覧ください。

## 詳細設定

サーバーとスーパーバイザーはこれらを読み込みますが、同梱のComposeファイルからは渡されません。インストールフォルダーにあるComposeファイルで、該当サービスの`environment:`に追加してください。アップデートでそのファイルは置き換わるので、変更内容をメモしておきましょう。APIとワーカーは、先頭の`x-casama`ブロックを共有しています。

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

次に、`.env`で値を設定し、`casama selfhost up`を実行します。アップデートでComposeファイルは置き換わるので、そのあとで編集をやり直してください。

**APIとワーカー：**

| 名前                       | 既定値             | 内容                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | デスクトップコンパニオンを通じて、各自のマシンをボットのコンピューターとして使います。                         |
| `EMBEDDINGS`               | `auto`              | `auto`は、ワークスペースにOpenAIキーがあればそれでメモリーを埋め込みます。`none`は全文検索だけを使います。 |
| `AI_GATEWAY_PROVIDERS`     | （すべて）               | AI Gatewayを使うプロバイダーを限定します（カンマ区切り）：`openai`、`anthropic`、`google`、`xai`、`openrouter`。 |
| `TRACE_URL_TEMPLATE`       | （空）             | `{trace_id}`を含むトレースビューアーのリンク。実行のタイムラインに表示されます。                          |
| `TURN_TLS_PORT`            | （空）             | このポートで`turns:`アドレスも提供します。同梱のリレーはTLSを提供しません。              |
| `CONTENT_KMS_ENDPOINT`     | （AWSのもの）             | カスタムのKMSエンドポイント（VPCエンドポイントなど）。                                            |
| `MODEL_PRICES_URL`         | OpenRouterのモデル一覧 | 実行と予算に表示する費用のために、ワーカーが1日1回モデルの価格を読み込む場所。`off`にすると組み込みの表だけを使います。 |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | ライブ通話に使うGemini Liveモデル（ワークスペースにGoogle AIキーがある場合に使用）。   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`、`VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | ライブ通話を切り詰めるタイミング。会話がトリガーを超えると、ターゲットまで減るように古いやり取りから削除されます。双方向の会話は1分あたり約1,500トークンなので、既定値では約5分話したあとに切り詰め、直近の2分ほどを残します。Gemini Liveは各やり取りについてそれまでの通話全体を請求するので、数値を小さくすると長い通話が安くなり、大きくするとボットが通話をより多く覚えていられます。ボットの指示とツールは数えません。それらはどちらにしても毎回送られます。どちらも`1000`以上で、ターゲットはトリガーより小さくする必要があります。 |
| `PDF_CHROMIUM_PATH`        | （空：PDFエクスポートはオフ） | APIのイメージ内にあるChromiumのバイナリ。`PDF_RENDERER_URL`が空の場合に使われます。Chromiumは通常のコンテナ内ではサンドボックスを維持できないので、[サイドカー](#page-pdfs)をおすすめします。 |
| `COMPOSIO_WEBHOOK_SECRET`  | （空）             | `<PUBLIC_API_URL>/hooks/composio`へのComposio Webhookのサブスクリプションの署名シークレット。設定すると、Composioで接続したアプリで新着メールやカレンダーの変更があったときに、ボットの声かけのスキャンが早めに始まります。設定しなければ、スキャンは予定どおりに行われます。 |
| `SLACK_CLIENT_ID`、`SLACK_CLIENT_SECRET`、`SLACK_SIGNING_SECRET` | （空：ボットトークンを貼り付け） | ボットをSlackワークスペースにワンクリックでインストールするための自前のSlackアプリ（マニフェストは`infra/slack/`）。ない場合、各自はボットトークンでSlackを接続します。[チャットアプリ](/guide/chat-apps)をご覧ください。 |

**スーパーバイザー：**

| 名前                   | 既定値         | 内容                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | 新しいコンピューターごとのCPU数。                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | マシンに空きがあるときにコンピューターが使えるCPU数。混んでいるマシンでの割り当ては、引き続きサイズに従います。 |
| `DEFAULT_PROVIDER`     | `docker`        | 既定を求めるコンピューターに使うプロバイダー。[コンピュータープロバイダー](/self-hosting/computers)をご覧ください。 |
| `STREAM_IDLE_STOP_MS`  | `60000`         | 最後の視聴者が離れたあと、ライブビューのストリーマーが動き続ける時間。               |
| `OBJECT_STORE`、`S3_*` | ファイルシステム      | [オブジェクトストレージ](#object-storage)をご覧ください。                                                    |
| プロバイダーの設定      | （なし）          | [コンピュータープロバイダー](/self-hosting/computers)をご覧ください。                                        |

**エグレスプロキシ：**

| 名前                    | 既定値   | 内容                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | （空）   | 組み込みのプライベートアドレス範囲に加えて、コンピューターに対してブロックするアドレス範囲。 |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | `EGRESS_ABUSE=on`の場合：1台のコンピューターが1つのホストに1分間に開ける新しい接続の数。超えるとプロキシは429（`X-Casama-Egress: flood`）で応答してフラッドを報告し、1時間に3回でワークスペースが利用停止になります。`0`でオフになります。 |
| `EGRESS_UPLOAD_MBPS`    | `50`      | `EGRESS_ABUSE=on`の場合：コンピューターごとのアップロード上限（Mbit/s、約1分間の平均）。10秒分のバーストはフルスピードで送れます。上限を超えると、プロキシは接続を切らずに、コンピューターからの読み込みを遅くします。ダウンロードには制限がありません。`0`でオフになります。 |

**テストと開発専用。** サーバーは、自身を偽のサービスに向けたり、モデルの呼び出しを記録したりするための名前も読み込みます。実際のサーバーでは絶対に設定しないでください：`APP_CHECK_JWKS_URL`、`APP_CHECK_ISSUER_BASE`、`APNS_URL`、`CASAMA_LICENSE_PUBLIC_KEY`、`CASAMA_LINK_CF_API_URL`、`CASAMA_LINK_TURN_API_URL`、`CASAMA_MAX_OUTPUT_TOKENS`、`CASAMA_MODEL_FIXTURES`、`CASAMA_MODEL_RECORD`、`CHATGPT_API_URL`、`CHATGPT_AUTH_URL`、`COMPOSIO_API_URL`、`DODO_API_URL`、`GITHUB_API_URL`、`REVENUECAT_API_URL`、`SLACK_API_BASE`、`DISCORD_API_BASE`、`DISCORD_GATEWAY_URL`、`STRIPE_API_URL`、`TREG_API_URL`、`TWILIO_API_URL`、`UNSPLASH_API_URL`。`FFMPEG_PATH`、`SKILLS_CATALOG_DIR`、スーパーバイザーの`EGRESS_PROXY_PORT`と`NAME_PREFIX`は、イメージ内またはComposeで設定されます。変更しないでください。

## 関連ページ

- [セルフホスティング](/self-hosting/)
- [運用](/self-hosting/operations)
- [コンピュータープロバイダー](/self-hosting/computers)
- [トラブルシューティング](/self-hosting/troubleshooting)
- [プライバシー](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)
