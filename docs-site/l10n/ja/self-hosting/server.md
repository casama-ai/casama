# サーバーにインストールする

Linuxサーバー、ホームサーバー、DockerのあるMacでCasamaを動かします。GitHubのセルフホスト版リリースには、インストールに必要なものがすべて入っています。Composeファイル、Caddy・ゲートウェイ・検索の設定、`install.sh`、そしてすべてのイメージを固定する`images.env`です。GitHubアカウントやレジストリへのログインは不要です。

サーバーが何か処理をするには、ライセンスが必要です。個人ライセンスは無料です。[ライセンス](/self-hosting/licenses)をご覧ください。

<ReelEmbed id="i3" />

## 動作要件

| 項目        | 最小要件                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| OS          | Docker Engineを入れたLinux。試用ならDocker Desktopを入れたmacOSでも動きます。                                      |
| Docker      | Docker Compose v2（`docker compose`）付きのDocker Engine。自分のユーザーで`docker`を実行できる必要があります。           |
| ツール       | `bash`、`openssl`、`curl`、`tar`                                                                        |
| CPUとRAM | 数台のコンピューターを同時に動かすなら4 vCPUと8 GB RAM。動作中のコンピューター1台につき約2 GBのRAMを見込んでください。             |
| ディスク        | 40 GB以上。イメージのダウンロードは約2.5 GBで、展開後は約10 GBになります。残りはホームフォルダーとスナップショットが使います。                      |
| ドメイン      | 公開サーバーの場合、マシンを指すDNS名（例：`casama.example.com`）。               |
| インターネット    | イメージのダウンロードと、`api.casama.ai`でのライセンス更新のための外向きのHTTPS。                           |

マシンのメモリが約8 GBに満たない場合、コンピューターが安定して起動しないことがあるため、インストーラーが警告します。

### ポート

| ポート            | プロトコル  | 用途                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTPと、Let's Encryptの証明書の確認                            |
| 443             | TCP       | HTTPS：APIとSupabase                                           |
| 3478            | UDP、TCP  | ライブビュー用のTURNリレー                                              |
| 8790            | TCP       | Pagesを専用ドメインではなくポートで配信する場合のPages      |
| 127.0.0.1:3001  | TCP       | Grafana（monitoringプロファイル）。ループバックインターフェースのみ          |

公開サーバーでは、ファイアウォールで80、443、3478（UDPとTCP）を開きます。`--local`では、ほかのマシンから到達できるようにする必要はありません。`--lan`では、HTTPのポート（とライブビュー用の3478）をローカルネットワークにだけ開きます。ドメインもポート開放もなしに`--local`のサーバーをスマートフォンから使うには、[スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)をご覧ください。

### ドメインとTLS

`--domain`を指定すると、Caddyは初回起動時にその名前の証明書を要求します。インストール前に、次を確認してください。

- ドメインのA（またはAAAA）レコードがサーバーを指していること
- ポート80と443にインターネットから到達できること

マシンの前段ですでに別のプロキシがTLSを終端している場合は、[別のプロキシの背後で使う](/self-hosting/configuration#behind-another-proxy)をご覧ください。

## CLIでインストールする

[`casama` CLI](/develop/cli)をインストールしてから、次のいずれかを実行します。

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

このコマンドは最新のリリースをダウンロードして検証し、新しいシークレットで`.env`を、固定したイメージで`images.env`を書き込み、イメージをpullしてスタックを起動し、応答するまで待ちます。ソースコードのコピーは不要です。

### ローカルネットワークから接続する（`--lan`）

`--local`のサーバーは、動いているマシン上でしか応答しません。同じネットワーク上のほかのデバイス（スマートフォン、別のコンピューター）から使うには、`--lan`でインストールするか、既存の`--local`のインストールで`--lan`を付けてもう一度実行します。

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

するとサーバーはすべてのネットワークインターフェースで待ち受け、アドレスは`http://<LAN address>[:port]`になります。アドレスはコマンドの完了時に表示されます。ほかのデバイスのアプリでそのアドレスを入力してください。キーとデータはそのままです。

::: warning 通常のHTTP
`--lan`はローカルネットワーク上で通常のHTTPで配信します。同じネットワークにいる人なら誰でもサインインページに到達でき、通信は暗号化されません。信頼できるネットワークで使ってください。それ以外の場合は、ドメイン（`--domain`）か[リモートアクセス](/self-hosting/remote-access)を使います。
:::

`--lan`はCLIのオプションです。`--domain`とは組み合わせられず、すでにhttpsのアドレスを持つサーバーでは使えません。

## install.shでインストールする

最新のリリースは、常に1つのファイル`https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`に載っています。このファイルには、バージョン、バンドルのアドレス（`bundle_url`）、そのSHA-256（`bundle_sha256`）が書かれています。

1. マニフェストを読みます。

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. `bundle_url`にあるファイル（`casama-selfhost-<version>.tar.gz`という名前）をダウンロードします。

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. 次のコマンドが`bundle_sha256`と同じ値を表示することを確認します。

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. 展開して新しいフォルダーに移動し、インストーラーを実行します。

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

このフォルダーは残しておいてください。その`.env`にはサーバーのキーが、`images.env`には実行中のバージョンが記録されています。

::: warning `.env`をバックアップする
`.env`には、保存データの暗号化用のサーバーキー（AWS KMSを設定していなければ`CONTENT_ENCRYPTION_KEY`）と、サーバーのインスタンスIDが含まれています。キーがないと、暗号化されたデータは読めません。
:::

| オプション | 内容 |
| --- | --- |
| `--domain <name>` | HTTPSを自動で設定した、`https://<name>`の公開サーバー |
| `--local` | このマシンのみ、通常のHTTPで |
| `--http-port <n>` | HTTP用のホストのポート（既定は`80`） |
| `--license-key <key>` | 最初に使うライセンスキー。ない場合、サーバーはセットアップモードで起動します |
| `--with-desktop` | ライブビューに必要なデスクトップコンピューターのイメージもpullします。サイズは大きめです |
| `--monitoring` | PrometheusとGrafanaを追加します |
| `--search` | SearXNGを追加し、ボットが検索キーなしでWebを検索できるようにします |
| `--backups` | 毎日の暗号化されたオフサイトバックアップを追加します。[運用](/self-hosting/operations#off-site-backups)をご覧ください |
| `--behind-proxy` | TLSはトンネルや別のプロキシで終端します。`--domain`が必要です |
| `--turn-host <name>` | `--domain`と異なる場合に、ライブビューに使う名前またはIP |
| `--admin-email <list>` | インスタンスの管理者のメールアドレス（カンマ区切り） |
| `--settings <file>` | ファイルの`KEY=VALUE`の行を`.env`に統合します |
| `--no-start` | 起動せずに、`.env`を書き込んでイメージをpullします |

`./install.sh --help`でも一覧を表示できます。もう一度実行しても`.env`は保持されるので、データ、キー、インスタンスIDはそのままです。

### `--local`と`--domain`の違い

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| アドレス             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | なし                                    | 自動（Caddy経由でLet's Encrypt）       |
| 到達できる人    | このマシン                            | ドメインに到達できる人全員               |
| サインアップの許可リスト   | 利用可（フックはDockerのネットワーク上で動作） | 利用可                             |
| ライブビューのTURNホスト | `localhost`                             | そのドメイン                                    |

## イメージを検証する

すべてのイメージは[cosign](https://docs.sigstore.dev)で署名されています。`images.env`はそれぞれをダイジェストで固定しているので、スタックはリリースに記載されたものをそのまま実行します。

## 最初のサインインとインスタンスのオーナー

新しいサーバーで最初に作成されたアカウントが、**インスタンスのオーナー**になります。オーナーは設定の中の管理コンソールを使え、各サービスのヘルスの確認、ワークスペースの管理、アップデートの確認ができます。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

管理コンソールは、操作がないまま5分たったとき、アプリがバックグラウンドに移ったとき、コンソールを離れたときにロックされます。**今すぐロック**を押すとすぐにロックされます。ロックの解除には、アカウントのパスワードか、メールで届くワンタイムコード（メールのコードにはSMTPが必要）を使います。2段階サインインを使うアカウントは、認証アプリのコードも入力します。アプリのほかの部分はサインインしたままです。管理用の変更では、新たなサインインでの確認が求められます（最大で45秒に1回）。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

パスワードのほかに、コンソールのロック解除と変更の確認には次の3つの方法があります。

- iPhone、iPad、Androidのアプリと、casama.aiまたはMac App StoreからダウンロードしたMacアプリでの**Screen lock**（画面ロック）。パスキーまたはパスワードでロックを解除すると、アプリが設定を提案します（**Admin → Security**からも設定できます）。デバイスはセキュアチップ内にキーを作ります。このキーはFace ID、Touch ID、指紋、デバイスのパスコードやパスワードで認証した後にしか使えません。キーはサーバーからのワンタイムのチャレンジに署名し、サーバーはキーの公開鍵側でそれを検証します。秘密鍵がデバイスから出ることはありません。デバイスは**Admin → Security**に一覧表示され、そこから削除できます。Appleの署名なしで自分でビルドしたMacアプリはこうしたキーを保持できないため、この方法は表示されません。
- アプリがパスキーを使える環境（Webと、パスキーが`casama.ai`用であるサーバーでのiPhoneとAndroidのアプリ）での**Verify with a passkey**（パスキーで確認）。Face ID、指紋、デバイスのパスコードの確認が1回だけ求められます。
- **Admin → Security**で設定する6桁の**管理者PIN**。PINはソルト付きハッシュとしてサーバーに保存され、デバイスには保存されません。すでにサインインしているデバイスの確認にしか使えません。推測しやすいPIN（000000、123456、121212など）は拒否されます。5回続けて間違えるとPINはオフになり、メールが届きます。その後、新しいPINを設定してください。PINの設定、変更、削除、またはスマートフォンの追加には、設定済みのスマートフォンでのFace ID、パスキー、またはパスワードが必要で、PINは使えません。

これらはいずれも、認証アプリを使うアカウントでも、両方のステップとして数えられます。サーバーはサインイン中のセッションに確認を記録し（`POST /v1/admin/checks/device`、`/v1/admin/checks/passkey`、`/v1/admin/checks/pin`）、そのセッションに限って新たなサインインと同じように扱います。フォールバックはパスワードで、2段階サインインを使うアカウントでは続けて認証アプリのコードを入力します。

APIは独自に、管理用の読み取りには5分以内、変更には1分以内のサインインを求め、認証アプリを使うアカウントでは2段階目のコードも求めます。トークンの更新ではこの時間は延びないので、使用中のコンソールでもときどき再確認が求められます。同じ1分の確認は、管理用ボットのアクションの承認、インスタンスのオーナーとしてのスキャン用サインインコードの作成、ギャラリーのリクエストの変更にも適用されます。APIとCLIの呼び出し元は、`admin_reauthentication_required`または`admin_confirmation_required`（HTTP 403）を受け取ったら、再度認証する必要があります。独自の認証フックは、署名付きの`amr`の認証方法とタイムスタンプ、`aal`クレームを保持する必要があります。証明が欠けている場合は、トークン自体が発行されたばかりでも拒否されます。設定でコンソールを見つけるための、オーナー専用の概要は通常のセッションで使えます。インスタンス全体の集計値は、ロックを解除しなくても表示されます。

1. Casamaアプリを開き、サーバーに接続します（次のセクションを参照）。
2. メールアドレスとパスワードでアカウントを作成します。
3. ライセンスを入手します。[ライセンスを入手する](#get-your-license)をご覧ください。
4. モデルキー（またはローカルモデルのエンドポイント）を追加し、最初のボットを作成します。

新しいサーバーはメールを送らないので、まずはパスワードで始めてください。メールでのサインインリンクには[SMTP](/self-hosting/configuration#email)が必要です。メールでの確認をオンにするまで、新しいアカウントは自動で確認済みになります。

オーナーを明示的に指定するには、インストールフォルダーの`.env`で`INSTANCE_ADMIN_EMAILS`にメールアドレスをカンマ区切りで設定し、`casama selfhost up`を実行します。

## ライセンスを入手する

ライセンスがない間、新しいサーバーはセットアップモードです。サインイン、状態の確認、ライセンスの入力はできますが、それ以外はまだ使えません。

- **個人：** サーバーに接続したCasamaアプリを開き、無料の個人ライセンスを求められたらCasamaアカウントでサインインします。またはサーバーで`casama selfhost license personal`を実行します。
- **ビジネスまたはトライアル：** 送られてきたキーを入力します。

[ライセンス](/self-hosting/licenses)をご覧ください。

## アプリとCLIを接続する

**アプリでは**（iOS、iPadOS、Android、macOS、Windows、Linux）：

1. サインイン画面で**その他のオプション**をタップします。
2. 現在のサーバーを表示している**サーバー**のチップをタップします。
3. サーバーのアドレス（例：`https://casama.example.com`）を入力し、**接続**をタップします。

アプリはアドレスを記憶します。サーバーに接続できない場合は、エラー画面にも**別のサーバーを使う**が表示されます。

**CLIでは：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

グローバルオプションの`--api`で、1回のコマンドだけにアドレスを渡すこともできます（`casama --api https://casama.example.com login --email you@example.com`）。または`CASAMA_API_URL`を設定します。

## 本番環境向けの強化

### コンピューターにgVisorを使う

gVisor（`runsc`）を使うと、各コンピューターに独自のカーネル境界ができます。Linuxのホストにインストールし、Dockerに登録してから（gVisorのドキュメントを参照）、Dockerの一覧に表示されることを確認します。

```sh
docker info | grep -i runsc
```

初回のインストールでは自動で使われます。既存のインストールでは、自分で設定します。

1. インストールフォルダーの`.env`で、`SANDBOX_RUNTIME=runsc`を設定します。
2. `casama selfhost up`を実行します。

新しいコンピューターはgVisorで起動します。動作中のコンピューターは、スリープして復帰するまで元のランタイムを使い続けます。

gVisorがない場合、コンピューターはDockerの既定のランタイム（runc）を使い、ほかの対策と組み合わせて保護されます。root以外のユーザー、読み取り専用のルートファイルシステム、ケーパビリティなし、`no-new-privileges`、コンピューターごとのネットワーク、エグレスプロキシ、リソース制限です。

### コンピューターを2台目のホストで動かす

公開サーバーでは、信頼できないコードとDockerソケットを、データを持つマシンから切り離してください。スーパーバイザー、エグレスプロキシ、TURNリレーを2台目のホストで動かし、APIとワーカーからはプライベートネットワークまたはWireGuard経由でそこを指すようにします。[コンピューターを別のホストで動かす](/self-hosting/operations#run-computers-on-a-separate-host)をご覧ください。

### ファイアウォール

- 受信は80/tcp、443/tcp、3478（UDPとTCP）だけを許可します。8790/tcpは、Pagesをポートで配信する場合にだけ許可します。
- Grafanaはループバックインターフェースに置いたままにし、SSHトンネル経由でアクセスします。
- スーパーバイザー（8788）、APIの内部ポート（8787）、Postgresを、絶対にインターネットに公開しないでください。
- Dockerで公開したポートは、一部のホストのファイアウォール（たとえばufw）を通りません。別のマシンから、上記のポートだけが応答することを確認してください。

### その他の確認事項

- Pagesを専用のドメインから配信し、ボットのページがCasamaとオリジンを共有しないようにします。[Pages](/self-hosting/configuration#core-and-urls)をご覧ください。
- メールでの確認をオンにし、[SMTP](/self-hosting/configuration#email)を設定します。
- `DISABLE_SIGNUP`または[サインアップの許可リスト](/self-hosting/configuration#sign-ups-and-allowlists)で、サインアップできる人を制限します。
- [暗号化したバックアップ](/self-hosting/operations#back-up-your-server)を設定し、マシンの外にコピーします。
- ワークスペースのコンテンツについて、[保存データの暗号化](/self-hosting/configuration#encryption-keys)を検討します。
- `COMPUTER_HOST_MEMORY_GB`は、マシンが耐えられる数値にしておきます。[サーバーの容量](/self-hosting/operations#server-capacity)をご覧ください。

## このリリースに含まれないもの

Kubernetes用のHelmチャートは今後のリリースで提供予定です。現在、サーバーのインストールはDocker Composeです。

## 関連ページ

- [セルフホスティング](/self-hosting/)
- [ライセンス](/self-hosting/licenses)
- [アップデートとロールバック](/self-hosting/updates)
- [設定](/self-hosting/configuration)
- [運用](/self-hosting/operations)
- [トラブルシューティング](/self-hosting/troubleshooting)
