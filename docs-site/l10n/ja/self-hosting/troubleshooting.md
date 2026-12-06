# トラブルシューティング

自分のCasamaサーバーを運用していて起こりうる問題を、症状、原因、対処法の形でまとめています。たいていは次の2つのコマンドから始めます。

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

インスタンスのオーナーは、設定 → 管理コンソールで各サービスのヘルスも確認できます。

## ライセンス

### 「license_required」

**原因：** サーバーにまだライセンスがなく、セットアップモードになっています。

**対処法：** サーバーに接続したアプリでCasamaアカウントにサインインして個人ライセンスを入手するか、ビジネスキーを入力します。サーバー上で個人ライセンスを入手するには、`casama selfhost license personal`を実行します。[ライセンス](/self-hosting/licenses)をご覧ください。

### 「license_expired」

**原因：** ライセンスの期限が切れてから14日を超えたため、ボットの新しい実行が止まっています。データは残っており、閲覧、エクスポート、バックアップはできます。

**対処法：** 個人またはトライアルのキーを更新できるよう、サーバーから`api.casama.ai`に接続できることを確認するか、新しいキーを入力します。

### 「license_seats」

**原因：** メンバーを追加するにはシートが足りません。個人ライセンスのメンバーは1人です。

**対処法：** 十分なシートのある[ビジネスライセンス](/self-hosting/licenses#business)を入手するか、メンバーを外します。

### ライセンスが更新されなくなった

**原因：** サーバーが`api.casama.ai`に接続できないか、ライセンスが移動しました（別のコンピューターで個人ライセンスのためにサインインした）。

**対処法：** 外向きのHTTPSを確認します。このサーバーをまた使うには、このサーバーで個人ライセンスを入手すれば、ライセンスが戻ってきます。

## インストール

### 「Docker is not running (or this user cannot use it)」

**原因：** Dockerデーモンが動いていないか、自分のユーザーにDockerの使用が許可されていません。

**対処法：** Dockerを起動します（`sudo systemctl start docker`、またはDocker Desktopを開く）。Linuxでは、ユーザーを`docker`グループに追加し（`sudo usermod -aG docker $USER`）、一度サインアウトして再度サインインしてから、`docker info`で確認します。

**Macアプリのガイド付きセットアップ**（このMacにCasamaを設定）では、Dockerの手順は`docker info`が応答するまで待ちます。1分以上待っている場合：

- メニューバーでDockerのクジラのアイコンを探します。クジラが動かなくなれば、Dockerの準備は完了です。
- Dockerが利用規約への同意を求めるウィンドウを表示している場合は、先にそれを済ませます。Dockerへのサインインは任意です。
- ターミナルで`docker info`を実行します。サーバーのバージョンが表示されたら、アプリで**再確認**を押します。エラーが表示されたら、メニューからDockerを終了してもう一度開き、クジラが止まるのを待ちます。
- OrbStackやColimaも使えます。起動して、`docker info`が応答することを確認してください。

### 「Docker Compose v2 is needed」

**原因：** 古い`docker-compose`（v1）しかインストールされていないか、Composeがまったくありません。

**対処法：** `docker compose version`が動くようにDocker Composeプラグインをインストールしてから、インストーラーをもう一度実行します。

### 「Couldn't pull the images」

**原因：** インターネットに接続できないか、レジストリが匿名でのpullにレート制限をかけました。Supabaseのイメージは`public.ecr.aws`から取得しますが、ここでは匿名でのpullは一度に数件しか許可されません。インストーラーはすでに2件ずつpullし、5回まで再試行します。

**対処法：** 数分待ってから、もう一度インストールを実行します。ダウンロードが完了したイメージは残ります。

### 「Warning: less than 8 GB of memory」

**原因：** マシンのメモリが、Casamaで数台のコンピューターを動かすのに必要な量より少なくなっています。

**対処法：** インストールは続きますが、コンピューターが起動しないことがあります。より大きなマシンを使うか、`COMPUTER_MEMORY_MB`を下げるか、コンピューターを別の場所で動かします（[コンピュータープロバイダー](/self-hosting/computers)を参照）。

### 「The API did not become ready」

**原因：** スタック内の何かが3分以内に起動しませんでした。よくある原因は、`migrate`サービス、Supabase Auth、または設定の誤りによるAPIのクラッシュです。

**対処法：**

1. 止まっているサービスを確認します：`casama selfhost status`。
2. そのログを読みます：`casama selfhost logs migrate api auth`。
3. `api`が`Invalid environment: <NAME>: ...`を記録している場合は、`.env`のその設定を直して`casama selfhost up`を実行します。
4. `migrate`が`Auth/Realtime schemas did not appear`を記録している場合は、次の項目をご覧ください。

### マイグレーションが待機したあと「Auth/Realtime schemas did not appear」で失敗する

**原因：** `migrate`は、Casamaのマイグレーションを適用する前に、Supabase AuthとRealtimeがデータベースのスキーマを作成するのを最大4分待ちます。AuthやRealtimeがクラッシュし続けていると、スキーマは作成されません。

**対処法：** `casama selfhost logs auth realtime`を読み、報告されている問題を直します（最もよくあるものは次の項目で説明しています）。そのあと`casama selfhost up`を実行します。`migrate`がもう一度実行され、まだ適用していないマイグレーションだけを適用します（記録は`public.casama_migrations`）。

### Supabase Authが起動しない

**症状：** `auth`が再起動を繰り返し、サインインがゲートウェイのエラーで失敗します。

**原因：** たいていは次のいずれかです。

- `SIGNUP_HOOK_URI`が通常の`http://`アドレスになっている。Supabase Authはフックの`https://`URLしか受け付けず（通常のhttpはlocalhostと`host.docker.internal`のみ）、それ以外ではフックがオフでも起動しません。
- `SAML_PRIVATE_KEY`がPKCS#8形式になっている。AuthにはPKCS#1が必要です。2026年11月より前のインストーラーはPKCS#8で書き込んでいました。

**対処法：** `./install.sh`をもう一度実行します。SAMLキーを変換し、`.env`のほかの部分はそのままにします。`SIGNUP_HOOK_URI`は空（インストーラーが入力します）か、`https://<your domain>/hooks/auth/before-user-created`に設定します。そのあと`casama selfhost up`を実行します。

### `--domain`を付けてインストーラーを再実行したのに、アドレスが変わらない

**原因：** `.env`が存在する場合、インストーラーはそれを保持します。`--domain`、`--local`、`--http-port`が適用されるのは初回の実行だけです。

**対処法：** `.env`のアドレスの設定を自分で編集します。[基本設定とURL](/self-hosting/configuration#core-and-urls)をご覧ください。

### Caddyが証明書を取得できない

**症状：** ブラウザーにTLSのエラーが表示され、`casama selfhost logs caddy`にACMEのエラーが表示されます。

**原因：** ドメインがまだサーバーを指していないか、ポート80と443にインターネットから到達できません。

**対処法：** DNSレコード（`dig +short casama.example.com`）とファイアウォールを確認してから、`docker compose --env-file .env --env-file images.env restart caddy`を実行します。TLSを終端する別のプロキシの背後にある場合は、`CASAMA_SITE=:80`を設定します（[別のプロキシの背後で使う](/self-hosting/configuration#behind-another-proxy)を参照）。

## ヘルスチェック

### ルートページに「Casama is running」と表示されるのに、アプリでサインインできない

**原因：** この表示は、Caddyは動いているもののWebアプリがインストールされていないことを示しています。Caddyはルートページにしか応答しません。ほかのパスでは実際の状態が表示されます。

**対処法：** APIを直接確認します。

```sh
curl -i https://casama.example.com/readyz
```

`"status":"ok"`とともに`200`が返れば、APIとデータベースは正常です。`"degraded"`とともに`503`が返る場合は、APIがデータベースに接続できていません。`casama selfhost logs db api`を確認してください。「Casama isn't ready yet」とともに`502`が返る場合は、Caddyがそのサービスに接続できていません。

## サインインとメール

### 確認メールやサインインのメールが届かない

**原因：** Supabase AuthはSMTPでしかメールを送らず、新しいサーバーにはSMTPの設定がありません。新しいアカウントは自動で確認済みになる（`EMAIL_AUTOCONFIRM=true`）のでパスワードは使えますが、メールでのサインインリンク、コード、パスワードのリセットは使えません。

**対処法：** `SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS`、`SMTP_ADMIN_EMAIL`を設定し（[メール](/self-hosting/configuration#email)を参照）、`casama selfhost up`を実行します。配信の問題は`casama selfhost logs auth`で確認します。

### メールのリンクを開くと存在しないページになる

**原因：** 古いComposeファイルはAuthのリンクを`<address>/verify`として組み立てていましたが、Authは`/auth/v1`の下で配信されています。または、Webアプリを想定していたのに、リンクがAPIのアドレスに届いています。

**対処法：** アップデートしてください。同梱のComposeファイルは、現在はリンクを`<address>/auth/v1/verify`に送ります。リンクを開いた人をWebアプリに案内するには、`AUTH_SITE_URL`にWebアプリのアドレスを設定し（[メール](/self-hosting/configuration#email)を参照）、`casama selfhost up`を実行します。

### 招待でメールが送られず、コードが表示される

**原因：** SMTP（`SMTP_HOST`）もResend（`RESEND_API_KEY`）も設定されていないため、Casamaがメールを送れません。

**対処法：** 相手にコードを伝えるか、SMTPの設定（または`RESEND_API_KEY`）と`EMAIL_FROM`を設定してから再起動します。

### すべてのサインアップが「limited to approved email addresses」で拒否される

**原因：** `SIGNUP_ALLOWED_EMAILS`にそのメールアドレスやドメインが含まれていません。誰もサインアップできない場合は、`AUTH_HOOK_SECRET`がないか、AuthとAPIで値が異なります。有効なシークレットがないと、許可リストは全員を拒否します。

**対処法：** リストを確認し、`SIGNUP_HOOK_ENABLED=true`と`AUTH_HOOK_SECRET=v1,whsec_...`が設定されていることを確かめてから、`casama selfhost up`を実行します。

### 誰も管理コンソールを使えない

**原因：** `INSTANCE_ADMIN_EMAILS`が設定されていない限り、インスタンスのオーナーは最初のアカウントです。設定されている場合は、そのメールアドレスだけがオーナーです。

**対処法：** `INSTANCE_ADMIN_EMAILS=you@example.com`を設定し、`casama selfhost up`を実行します。

## アプリがサーバーに接続できない

### アプリやCLIで「Can't connect」と表示される

**原因：** アプリやCLIが間違ったアドレスを指しているか、そのデバイスからサーバーに到達できません。`--local`のサーバーは、動いているマシン上でしか応答しません。ネットワーク上のほかのデバイスから接続するには、`--lan`でインストールします（[ローカルネットワークから接続する](/self-hosting/server#reach-it-from-your-local-network-lan)を参照）。

**対処法：**

1. アプリで、**その他のオプション** → **サーバー**のチップ（または**別のサーバーを使う**）をタップし、`https://`を含めてアドレスを確認します。
2. CLIでは、`casama config`を確認し、`casama config --api-url <address>`で設定します。
3. そのデバイスのブラウザーで`<address>/healthz`を開きます。`{"status":"ok"}`が返るはずです。

### 別のドメインにあるWebアプリでCORSのエラーが出る

**原因：** 本番環境では、APIはブラウザーからの呼び出しを、自身の公開アドレスと`CORS_ORIGINS`にあるオリジンからしか許可しません。

**対処法：** Webアプリのオリジンを追加し（例：`CORS_ORIGINS=https://app.example.com`）、`casama selfhost up`を実行します。ネイティブアプリとCLIには不要です。

### ボットのページへのリンクが`localhost:8790`を指している

**原因：** Pagesは専用のオリジンから配信され、`CASAMA_PAGES_URL`の既定値は`http://localhost:8790`です。

**対処法：** `CASAMA_PAGES_SITE`と`CASAMA_PAGES_URL`で、Pagesに専用のドメインを設定します（[基本設定とURL](/self-hosting/configuration#core-and-urls)を参照）。

### OAuthの接続、ホスト型MCP、エージェント間の呼び出しが502やWebアプリを返す

**原因：** Caddyは、インストールフォルダーにある`Caddyfile`の`@api`マッチャーのパスだけをAPIに転送し、それ以外はすべてWebアプリに送ります。古いCaddyfileでは、`/oauth/*`（アプリの接続のリダイレクト先）、`/mcp`、`/a2a/*`、`/links/*`、`/link/*`、`/telephony/*`の一部が抜けていました。

**対処法：** アップデートする（`casama selfhost update`）か、足りないパスを自分で`@api`マッチャーに追加します（例：`/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`）。そのあとCaddyを再起動します：`docker compose --env-file .env --env-file images.env restart caddy`。

### トンネルの背後で、サインインしていないリクエストが「rate_limited」になる

**原因：** 同じマシン上のトンネル（Cloudflare Tunnelなど）の背後では、すべてのリクエストがトンネルのアドレスからCaddyに届くため、サインインしていない呼び出し元すべてが1つのレート制限を共有します。

**対処法：** `TRUSTED_CLIENT_IP_HEADER`に呼び出し元の実際のアドレスを運ぶヘッダー（Cloudflareなら`cf-connecting-ip`）を設定し、`casama selfhost up`を実行します。

## コンピューター

### ボットがコンピューターがないと言う

**原因：** APIやワーカーがスーパーバイザーに接続できないか、スーパーバイザーが設定されていません。管理コンソールには「Sandbox supervisor: Not configured」または異常と表示されます。

**対処法：** `casama selfhost logs supervisor`を確認します。スーパーバイザーは、`SUPERVISOR_TOKEN`（16文字以上）、`COMPUTER_TOKEN_SECRET`、`EGRESS_CONTROL_TOKEN`がないと起動しません。`./install.sh`を再実行すると、足りない自動生成の設定が追加されます。`DEFAULT_PROVIDER=<name> isn't configured on this supervisor`が記録されている場合は、そのプロバイダーの設定を追加するか、`DEFAULT_PROVIDER`を削除します。

### コンピューターが起動しない

**原因：** よくあるものは次のとおりです。

- コンピューターのイメージがない。インストールではヘッドレスイメージがpullされます。デスクトップイメージは`--with-desktop`を付けた場合だけです。
- `SANDBOX_RUNTIME=runsc`が設定されているのに、gVisorがインストールされていないか、Dockerに登録されていない。
- ホストのメモリやディスクが不足している。

**対処法：**

1. イメージを確認します：`docker images | grep computer-`。デスクトップイメージは`./install.sh --with-desktop`で入手します。
2. `docker info | grep -i runsc`を確認します。ない場合は、`SANDBOX_RUNTIME=`（空）を設定して`casama selfhost up`を実行するか、gVisorをインストールします。
3. `free -h`と`df -h`、そしてスーパーバイザーのログを確認します。

### 「The computer could not be reached」

**原因：** APIがコンピューターに接続できないとき（停止中、再起動中、復帰中や、スーパーバイザーが止まっているときなど）は、`computer_unavailable`とともに`503`を返します。デスクトップアプリが接続されていない個人のコンピューターの場合は、代わりに`device_offline`とともに`409`を返します。

**対処法：** 少し待ってから再試行します。繰り返し起きる場合は、`casama selfhost logs supervisor`と`docker ps --filter name=casama-c-`を確認します。

### コンピューターがWebサイトに接続できない

**原因：** エグレスプロキシは、プライベート、ループバック、リンクローカル、CGNAT、予約済みのアドレスと、`EGRESS_BLOCKED_CIDRS`にあるものをブロックします。HTTP以外の通信（SSHなど）には外へ出る経路がありません。

**対処法：** 拒否した接続をそれぞれ記録している`casama selfhost logs egress`を確認します。LAN上のサービスには、設計上コンピューターから接続できません。`OUTBOUND_ALLOW_CIDRS`が適用されるのはAPIとワーカーだけです。

### ボットがOllamaやネットワーク上のほかのサービスに接続できない

**原因：** サーバーからの外向きの呼び出しは、許可しない限りプライベートアドレスをブロックします。Linuxでは、既定ではコンテナ内で`host.docker.internal`が名前解決できません。

**対処法：** `OUTBOUND_ALLOW_CIDRS`にネットワーク（例：`192.168.1.0/24`）を設定して`casama selfhost up`を実行し、認証情報のベースURLにはホストのLANアドレスを使います。

### プラグインのサーバーがコンピューター上で起動しない

**症状：** ローカル（stdio）サーバーを持つプラグインのインストールに失敗するか、そのツールが表示されません。

**原因：** プラグインのサーバーは、ボットのコンピューター内で`computerd`が起動します。アップデート前のイメージのままのコンピューターには古い`computerd`があり、これを実行できません。古いイメージから作ったホスト型のテンプレートやスナップショットにも同じ問題があります。

**対処法：** コンピューターのイメージがサーバーと一致するよう`casama selfhost update`を実行し、コンピューターをスリープさせて復帰させるか、アプリから再起動します。ホスト型プロバイダーでは、新しいイメージからテンプレートやスナップショットを作り直します。

### 古いコンピューターのコンテナがたくさん動いたままになっている

**原因：** スーパーバイザーはComposeの外でコンピューターを作成するため、`casama selfhost down`ではそれらは残ります。ワーカーはアイドル状態のコンピューターを5分後に停止しますが、それはワーカーが動いている間だけです。

**対処法：** `casama selfhost up`でスタックをもう一度起動します。確認するには：`docker ps --filter name=casama-c-`。

## ライブビュー

### ライブビューが「接続中」のままになる

**原因：** 視聴者がコンピューターの画面に到達できるのは、ポート3478のTURNリレーを通じてだけです。たいていはファイアウォールでブロックされているか、`TURN_PUBLIC_HOST`が視聴者から到達できないホスト（サーバー上の`localhost`など）を指しています。

**対処法：**

1. サーバーのファイアウォールとクラウドのセキュリティグループで、3478をUDPとTCPの両方で開きます。
2. `.env`の`TURN_PUBLIC_HOST`が、視聴者のデバイスからサーバーに名前解決できることを確認します。
3. 管理コンソールの「Live view relay」の行と、`casama selfhost logs turn`を確認します。
4. コンピューターがデスクトップイメージを使っていることを確認します。

UDPとポート3478の両方をブロックするネットワークでは、ライブビューは使えません。同梱のリレーは5349番ポートでTLSを提供しないからです。ホスト型プロバイダーでは、リレーにインターネットから到達できる必要があります。

### 外出先ではライブビューがスクリーンショットになる

**原因：** サーバーが自分のコンピューター上にあり、Casama Linkのアドレスを通じて接続しています。サーバーのリレーはルーターの内側にあるため、外出先でのライブ映像はCasama Cloudのリレーを経由します。これはPlus以上のプランに含まれます。ない場合、画面は約1秒ごとに表示されます。

**対処法：**

1. `casama selfhost remote status`を実行するか、**設定 → Casama Link**を開きます。コンピューターから離れた場所でのライブビューが含まれているかどうかが表示されます。
2. 含まれているのにスクリーンショットになる場合は、`turn`コンテナがリレーへの転送を始めるよう、スタックを一度再起動し（`casama selfhost up`）、`casama selfhost logs turn`に「forwarding port 3479」があるか確認します。
3. すでにストリーミング中だったボットのコンピューターは、誰かが離れた場所から初めて見るときに、リレーを使うよう再起動されます。ライブビューを閉じて、もう一度開いてください。

## リモートアクセス（Casama Link）

まずは次を実行します。

```sh
casama selfhost remote status
```

スマートフォンのリクエストがたどる経路を、遠い側から順に確認します。Casama Cloudにあるサーバーの記録、コンピューター上の`connector`、そして外部から見たアドレスです。アプリのCasama Linkの画面にも、**再確認**とともに同じ内容が表示されます。

### 「Create your account on this server first」

**原因：** リモートアクセスはサインアップを締め切ります。アカウントがまだない状態では、最初にサインアップした人がサーバーの持ち主になってしまいます。

**対処法：** そのコンピューターでアプリを開き、自分のサーバーにサインアップしてから、リモートアクセスをオンにします。

### 「The server isn't running」

**原因：** `remote on`は最初にデータベースでサーバーのアカウントを確認しますが、スタックが止まっています。

**対処法：** `casama selfhost up`を実行してから、もう一度試します。

### 「This server already has a public address」

**原因：** サーバーの`CASAMA_PUBLIC_URL`が、このマシン以外を指す`https://`アドレス（ドメインや自前のトンネル）になっています。Casama Linkのアドレスは、公開アドレスを持たないサーバー向けです。

**対処法：** 接続のためには何もする必要はありません。ストア版アプリで通知を受け取るには、`casama selfhost remote link`を実行します。

### 「This Casama Cloud does not give out addresses」

**原因：** サーバーのリンク先のCasama Cloud（`CASAMA_CLOUD_URL`、`--cloud`、または`https://api.casama.ai`）が、Casama Linkのアドレスを提供していません。

**対処法：** 指定したアドレスを確認します。自分で運用するCasama Cloudには、[Casama Cloudだけが使う設定](/self-hosting/configuration#settings-only-casama-cloud-uses)に載っている`CASAMA_LINK_*`の設定が必要です。

### 「This server's Casama Cloud key can't hold an address」

**原因：** `CASAMA_CLOUD_KEY`が、Casama Cloudの請求画面で作成したクラウドコンピューターとクレジット用のキーで、`remote_access`スコープがありません。

**対処法：** `casama selfhost remote on --relink`を実行して、リンク用のキーを取得します。古いキーは置き換わるので、クラウドコンピューターとクレジットも使い続けるには、4つのスコープすべてを持つキーを1つ使います。[1サーバーにつきキーは1つ](/self-hosting/casama-link-cloud#_2-configure-your-server)をご覧ください。

### 「That code ran out before it was approved」

**原因：** リンクコードの有効期間は15分です。

**対処法：** コマンドをもう一度実行し（または**スマートフォンで使う**をもう一度選び）、新しいコードを承認します。承認できるのは、Casama Cloudワークスペースのオーナーまたは管理者だけです。

### 「お使いのプランでは1台のサーバーを接続できます。」

**原因：** Casama Cloudのワークスペースが、プランで許可された数のサーバーをすでにリンクしています。

**対処法：** そのワークスペースで使っていないサーバーを削除する（**設定 → 請求**で**サーバー別・Casama Linkサーバー・キー別の請求**、次に**リンク済みサーバー**）か、`casama selfhost remote on --relink`でこのサーバーを別のワークスペースにリンクします。

### コネクターが接続されていない

**症状：** 「The address is set up, but this server's connector hasn't reached it yet」と表示されるか、アプリに「このネットワークが接続をブロックしています。」と表示されます。

**原因：** `connector`コンテナは、外向きのポート7844（TCPとUDP）でCloudflareに接続します。VPN、会社のネットワーク、厳しいファイアウォールでは、ブロックされることがよくあります。

**対処法：**

1. `casama selfhost logs connector`に、試した内容が表示されます。
2. VPNをオフにするか、外向きの7844を許可して、1分待ちます。
3. トンネルのシークレットを待っているとログに出ている場合は、`casama selfhost logs api`で`casama link:`の行を確認します。APIは起動時にCasama Cloudからシークレットを取得し、1時間ごとに連絡します。

### 「コネクターが動作していません」

**原因：** `connector`コンテナがありません。たいていは、`link`プロファイルなしでスタックを起動したためです。

**対処法：** `casama selfhost up`（リモートアクセスがオンの間はプロファイルを追加します）で起動するか、`./install.sh`を再実行します。Composeを直接使う場合は、`--profile link`を追加します。

### コネクターは接続されているのに、アドレスが応答しない

**原因：** 新しいアドレスは使えるようになるまで1分ほどかかることがあります。それ以降は、たいていCaddyかAPIが動いていません。

**対処法：** `casama selfhost status`、次に`casama selfhost logs caddy api`を実行します。

### 「このサーバーのアドレスが変更されました」

**原因：** Casama Cloudが、`.env`にあるものとは別のアドレスをサーバーに割り当てました。サーバーは、サインインリンクやWebhookで使っていないアドレスのトンネルは動かしません。

**対処法：** `casama selfhost remote on`をもう一度実行し、新しいアドレスでスタックを設定し直します。

### スマートフォンに「サーバーがオフラインです」または「Casamaサーバーに接続できません」と表示される

**原因：** 「サーバーがオフラインです」は、Cloudflareは応答したものの、アドレスの先にあるコンピューターが応答しなかったことを意味します。コンピューターがスリープ中、電源オフ、インターネットなしのいずれかか、スタックが止まっています。「Casamaサーバーに接続できません」は、何も応答しなかったことを意味し、スマートフォン自体がオフラインであることがよくあります。

**対処法：** コンピューターを起こし、`casama selfhost status`を確認します。アプリは10秒ごとに再確認し、自動で再接続します。Macでは、Casama Linkの画面で**電源接続中はこのMacをスリープさせない**をオンにします。

### オンにしたあと、コンピューター上のアプリからサインアウトされた

**原因：** サーバー自身のコンピューター上のアプリは、ローカルのアドレスを使い続けるはずです。それには`.env`に`CASAMA_LOCAL_URL`が必要で、`casama selfhost remote on`がこれを設定します。

**対処法：** `CASAMA_LOCAL_URL`が設定されていること（例：`http://localhost:8080`）と、アプリのサーバーが公開アドレスではなくそのアドレスになっていることを確認します。

### スマートフォンに通知が届かない

**原因：** ストア版アプリに通知を届けられるのはリンク済みのサーバーだけで、しかもサーバーが独自のFirebaseキーを持っていない場合に限られます。別のFirebaseプロジェクトの`FCM_SERVICE_ACCOUNT`では届きません。Casama Cloudにキーを拒否されたサーバーは、再起動するまでCasama Cloud経由での送信を止めます。

**対処法：** Casama Linkの画面を確認します。そこに**プライベート通知**が表示されていれば、通知はCasama Cloud経由で届きます。`FCM_SERVICE_ACCOUNT`に別のプロジェクトのキーが入っている場合は空にし、`casama selfhost up`を実行して、`casama selfhost logs worker`に`push relay`の行があるか確認します。

### Casama Cloudによってリモートアクセスがオフにされた

**原因：** サーバーがワークスペースから削除されたか、キーが取り消されたか、報告を受けてアドレスが停止されました。

**対処法：** どれに当たるかは`casama selfhost remote status`で確認できます。削除または取り消しの場合：`casama selfhost remote on --relink`を実行します。停止の場合：`security@casama.ai`にご連絡ください。

## バックアップと復元

### 「age is not installed」

**対処法：** バックアップや復元を実行するマシンに、ageをインストールします（`apt install age`または`brew install age`）。

### 「This backup is encrypted; pass --identity with your age key file」

**対処法：** バックアップの暗号化先のいずれかに対応する秘密鍵を使って、`casama selfhost restore <folder> --identity backup.key`を実行します。「age could not decrypt ... (wrong identity?)」は、キーが一致しないことを意味します。

### 復元中に`pg_restore`が多くの警告を表示する

**原因：** データベースのオブジェクトの一部はSupabaseが所有しており、`pg_restore --clean`では削除や再作成ができません。

**対処法：** 何もする必要はありません。データは復元されています。スタックが再び起動したら、サインインして確認してください。

### 新しいマシンに復元したあと、サインインや暗号化されたコンテンツが使えない

**原因：** `restore`は`.env`を復元しません。新しいインストールで新しいキーが生成されたため、トークン、JWTシークレット、`CONTENT_ENCRYPTION_KEY`がデータと一致しなくなっています。

**対処法：** バックアップの`env`ファイルを`.env`として置き、`./install.sh`を実行して（そのファイルは保持されます）から、もう一度復元します。[復元](/self-hosting/operations#restore)をご覧ください。

### 復元後にライブラリのファイルがない

**原因：** `casama selfhost backup`は`library`ボリュームをアーカイブせず、`restore`は定期バックアップのコンテナが作った`library.tar.gz`を展開しません。

**対処法：** `library.tar.gz`を自分で`library`ボリュームに展開します。たとえば、そのボリュームをマウントした使い捨てのコンテナを使います。[サーバーをバックアップする](/self-hosting/operations#back-up-your-server)をご覧ください。

### 「No install.sh in ...」

**原因：** `casama selfhost`のコマンドにはインストールフォルダーが必要です。`--dir`、`CASAMA_SELFHOST_DIR`、現在のディレクトリーの順に探します。

**対処法：** `--dir /path/to/casama`を渡すか、`CASAMA_SELFHOST_DIR`を設定します。

## 関連ページ

- [セルフホスティング](/self-hosting/)
- [設定](/self-hosting/configuration)
- [運用](/self-hosting/operations)
- [コンピュータープロバイダー](/self-hosting/computers)
- [よくある質問](/faq)
