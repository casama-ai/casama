# コンピュータープロバイダー

どのボットも、自分専用のLinuxコンピューターを持てます。シェル、ファイル、ブラウザー、そしてデスクトップイメージならライブで見られる画面も備えています。サンドボックスのスーパーバイザーは、これらのコンピューターを**プロバイダー**を通じて作成します。既定のプロバイダーは、サーバー上のDockerコンテナとして動かします。E2B、Daytona、Novita、Kubernetes、Incus、Boat、Railwayで動かすことも、Casama Link経由でCasama Cloud上で動かすことも、デスクトップコンパニオン経由で各自のマシンで動かすこともできます。

このページでは、各プロバイダーのセットアップと設定、コンピューターイメージ、エグレスプロキシ、ライブビュー用のTURNリレー、リソース制限について説明します。コンピューターがボットのために何をするかは、[コンピューター](/guide/computers)をご覧ください。

## プロバイダーの全体像

APIとワーカーは1つのスーパーバイザー（`SUPERVISOR_URL`、`SUPERVISOR_TOKEN`）とやり取りします。スーパーバイザーはオブジェクトストアと、各コンピューターのトークンを導出するシークレットを持っているため、すべてのプロバイダーはスーパーバイザーの中で動きます。

- **Docker**は、スーパーバイザー自身のDockerホストで動きます。既定のプロバイダーであれば自動で設定されます。
- **ホスト型プロバイダー**（E2B、Daytona、Novita、Kubernetes、Incus、Boat、Railway）は、スーパーバイザー側の設定でオンになります。いずれも`computerd`を含むCasama独自のコンピューターイメージを起動するので、ファイル、コマンド、チェックポイント、スリープと復帰、ライブビューはどこでも同じように動きます。
- **Casama Cloud**（`casama-cloud`）は、スーパーバイザーではなくAPIとワーカーで設定します。[Casama Linkのコンピューター](#casama-link-computers)をご覧ください。
- **各自のマシン**（`local`）は、デスクトップコンパニオン経由で接続します。既定でオンです（`LOCAL_COMPUTERS`）。[コンパニオン](/guide/companion)をご覧ください。

各コンピューターは、作成時にプロバイダーを記録します。既定（`docker`）を求めるコンピューターの行き先は、スーパーバイザーの`DEFAULT_PROVIDER`で決まります。アプリはこの既定を使います。APIで作成するコンピューターは、`provider`フィールドで別のプロバイダーを指定できます。ただし、そのプロバイダーがスーパーバイザーで設定されている必要があります。

::: warning 設定はスーパーバイザーに入れる
同梱のComposeファイルは、`supervisor`サービスにDockerの設定しか渡しません。ホスト型プロバイダーを使うには、インストールフォルダーにあるComposeファイルの`services.supervisor.environment`にその設定を追加し（[詳細設定](/self-hosting/configuration#advanced-settings)を参照）、`casama selfhost up`を実行します。
:::

新しいコンピューターをすべてホスト型プロバイダーに送るには、その設定と`DEFAULT_PROVIDER`を設定します。例：

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

既定がホスト型の場合、スーパーバイザーはDockerをまったく設定しないので、Dockerソケットは不要です。`DEFAULT_PROVIDER`が設定されていないプロバイダーを指している場合、スーパーバイザーは起動しません。

## Docker

既定のプロバイダーです。各コンピューターは`casama-c-<id>`という名前のコンテナで、`/home/casama`用の専用ボリュームと専用の内部Dockerネットワークを持ちます。スーパーバイザーはそのネットワークに参加して`computerd`に接続し、エグレスプロキシは参加してコンピューターにインターネット接続を提供し、TURNリレーはライブビューのためにデスクトップコンピューターのネットワークに参加します。

どのコンテナも、次の条件で動きます。

- ユーザー`1000:1000`、読み取り専用のルートファイルシステム、1 GBのメモリ上のファイルシステムとしての`/tmp`
- Linuxのケーパビリティをすべて削除し、`no-new-privileges`
- CPU、メモリ（スワップは同じ量が上限）、512プロセスの上限
- コンピューターごとの認証情報でエグレスプロキシを指す`HTTP_PROXY`と`HTTPS_PROXY`

### LinuxでのgVisor

gVisor（`runsc`）を使うと、各コンピューターとホストの間にユーザー空間のカーネルが入ります。インストーラーは初回実行時、`docker info`に`runsc`があれば`SANDBOX_RUNTIME=runsc`を設定します。あとから追加するには、gVisorをインストールしてDockerに登録し、`.env`に`SANDBOX_RUNTIME=runsc`を設定して`casama selfhost up`を実行します。コンピューターは次に起動したときにこれを使います。

### Dockerの設定

| 名前                      | Composeの既定値                         | 内容                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | インストーラーが設定                    | コンピューター用のDockerランタイム（gVisorなら`runsc`）。空ならDockerの既定。  |
| `COMPUTER_IMAGE_HEADLESS` | `images.env`の`CASAMA_IMAGE_COMPUTER_HEADLESS` | ヘッドレスコンピューター用のイメージ。                        |
| `COMPUTER_IMAGE_DESKTOP`  | `images.env`の`CASAMA_IMAGE_COMPUTER_DESKTOP`  | デスクトップコンピューター用のイメージ。                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | 新しいコンピューターごとのメモリ。                                                |
| `COMPUTER_CPUS`           | `1`（Composeからは渡されない）             | 新しいコンピューターごとのCPU数。                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | マシンに空きがあるときにコンピューターが使えるCPU数。混んでいるときは、各コンピューターの割り当ては引き続きサイズに従います。2にすると、gVisor上でブラウザーの起動が約3倍速くなります。 |
| `WARM_POOL_SIZE`          | `0`                                     | 起動済みで待機させておくヘッドレスコンピューターの数。[スケーリング](/self-hosting/operations#scaling)をご覧ください。 |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | スーパーバイザーが使うDockerソケット。                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | エグレスプロキシのコンテナ名。                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | エグレスプロキシの制御API。                                              |
| `EGRESS_CONTROL_TOKEN`    | 自動生成                               | 制御API用のトークン。                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | TURNリレーのコンテナ名。                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | スーパーバイザー自身のコンテナ名。コンピューターのネットワークに参加するために使います。       |
| `COMPUTER_TOKEN_SECRET`   | 自動生成                               | 各コンピューターのトークンを導出します。稼働中のサーバーでは変更しないでください。         |

Composeは、エグレスプロキシ、TURNリレー、スーパーバイザーのコンテナ名にプレフィックス`CASAMA_CONTAINER_PREFIX`（既定は`casama-selfhost`）を付けます。ボットのコンピューターのコンテナ、ネットワーク、ボリュームもこれを使います（スーパーバイザーの`NAME_PREFIX`）。1つのDockerホストで2つのCasamaスタックを動かすには、2つ目の`.env`で専用のプレフィックスと専用のポートを指定してください。

## E2B

Casamaのイメージから作ったテンプレートを使い、コンピューターをE2Bのサンドボックスとして動かします。

1. ヘッドレスイメージ（ライブビューにはデスクトップイメージも）から、`computerd`を起動コマンドにしてE2Bテンプレートを作成します。名前は`casama-computer-headless`と`casama-computer-desktop`にするか、下の設定で名前を指定します。
2. 設定をスーパーバイザーに追加し、`casama selfhost up`を実行します。

| 名前                    | 既定値                     | 内容                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | （空）                     | プロバイダーをオンにします。          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B APIのアドレス。                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | ヘッドレスコンピューター用のテンプレート。 |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | デスクトップコンピューター用のテンプレート。  |

## Daytona

Casamaのイメージから作ったDaytonaのスナップショットでコンピューターを動かします。

| 名前                         | 既定値                         | 内容                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | （空）                         | プロバイダーをオンにします。           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona APIのアドレス。             |
| `DAYTONA_ORGANIZATION_ID`    | （空）                         | Daytonaの組織。       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | ヘッドレスコンピューター用のスナップショット。 |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | デスクトップコンピューター用のスナップショット。  |

## Novita

Novita Agent SandboxはE2B互換です。E2Bと同じようにイメージからテンプレートを作成してください。

| 名前                       | 既定値                            | 内容                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | （空）                            | プロバイダーをオンにします。           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita APIのアドレス。              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | ヘッドレスコンピューター用のテンプレート。 |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | デスクトップコンピューター用のテンプレート。  |

## イメージベースのプロバイダー

Kubernetes、Incus、Boat、Railwayは、レジストリからコンピューターイメージを直接動かします。次の2つの設定を共有します。

| 名前                    | 既定値                                          | 内容                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | ヘッドレスコンピューター用のイメージ。   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | デスクトップコンピューター用のイメージ。    |

独自のイメージをビルドする場合は、これらのプロバイダーがpullできるレジストリにプッシュし、両方を設定してください。

### Kubernetes

コンピューター1台につき1つのポッドを、Kubernetes APIを通じてネームスペース内に作成します。クラスター内では、スーパーバイザーは自身のサービスアカウントを使い、IPでポッドに接続します。クラスター外では、APIサーバーのポッドプロキシを使います。

| 名前                     | 既定値                         | 内容                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | （空）                         | プロバイダーをオンにします。コンピューターのポッド用のネームスペースです。             |
| `K8S_API_URL`            | クラスター内のAPIサーバー       | スーパーバイザーがクラスター外で動く場合のAPIサーバーのアドレス。   |
| `K8S_TOKEN`              | ポッドのサービスアカウントトークン | APIサーバー用のBearerトークン。                                    |
| `K8S_CA_FILE`            | ポッドのサービスアカウントのCA    | APIサーバーのCA証明書ファイル。                             |
| `K8S_IMAGE_PULL_SECRET`  | （空）                         | コンピューターのポッド用のイメージプルシークレット。                                |
| `K8S_RUNTIME_CLASS`      | （空）                         | コンピューターのポッド用のランタイムクラス（gVisorやKataなど）。        |

スーパーバイザーには、そのネームスペースでのポッドに対する`create`、`get`、`list`、`delete`の権限と、`pods/proxy`へのアクセス権が必要です。

### Incus

コンピューター1台につき1つのコンテナを、OCIレジストリからpullして作成し、インスタンスのIPv4アドレスで接続します。

| 名前                      | 既定値             | 内容                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | （空）             | プロバイダーをオンにします。IncusのAPIアドレスで、たとえば`https://incus.example.com:8443`です。 |
| `INCUS_TOKEN`             | （空）             | Bearerトークン。代わりにクライアント証明書も使えます。                          |
| `INCUS_CLIENT_CERT_FILE`  | （空）             | クライアント証明書のファイル。                                            |
| `INCUS_CLIENT_KEY_FILE`   | （空）             | クライアントキーのファイル。                                                    |
| `INCUS_CA_FILE`           | （空）             | IncusサーバーのCA証明書。                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | イメージの取得元のレジストリ。イメージ名の`ghcr.io/`部分は除かれます。 |
| `INCUS_PROJECT`           | （空）             | Incusのプロジェクト。                                                       |

### Boat

コンピューター1台につき1つのVMを使います。BoatはOCIイメージを実行できないため、VMの中でDockerを使ってコンピューターイメージを動かします。

| 名前                        | 既定値                         | 内容                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | （空）                         | スーパーバイザーでプロバイダーをオンにします。                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat APIのアドレス。                                                             |
| `BOAT_SANDBOX_TYPE`         | （空）                         | Boatのサンドボックスの種類。                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | （空）                         | サーバー側のBoat OAuthアプリのクライアントID（ワンクリックの「Boatでサインイン」が使えるようになります）。 |
| `BOAT_OAUTH_CLIENT_SECRET`  | （空）                         | サーバー側のBoat OAuthアプリのクライアントシークレット（API・ワーカーのサーバーに保管）。     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | BoatのOAuthアプリに登録したリダイレクトURIで上書きする場合に指定します（任意）。             |

設定 → コンピューター → サンドボックスプロバイダーで**Boatでサインイン**を使えるようにするには、BoatでOAuthアプリを作成し（`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback`、またはBoatのダッシュボードの**OAuth apps**から）、APIとワーカーのサーバーに`BOAT_OAUTH_CLIENT_ID`と`BOAT_OAUTH_CLIENT_SECRET`を設定します。Casamaは必要最小限のスコープ（`account.read`、`sandbox.read`、`sandbox.create`、`sandbox.delete-own`、`exec`、`host`）だけを要求し、アクセストークンを自動で更新します。

### Railway

コンピューター1台につき1つのRailwayサービスを、1つのプロジェクトと環境の中に作成します。ポートごとにRailwayのドメインが付きます。

| 名前                             | 既定値                         | 内容                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | （空）                         | Railway APIトークン。次の2つと合わせて、スーパーバイザーでプロバイダーをオンにします。  |
| `RAILWAY_PROJECT_ID`             | （空）                         | コンピューターのサービス用のプロジェクト。                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | （空）                         | コンピューターのサービス用の環境。                                               |
| `RAILWAY_TOKEN_KIND`             | （アカウント）                       | `RAILWAY_TOKEN`がプロジェクトトークンの場合は`project`。                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | （空）                         | サーバー側のRailway OAuthアプリのクライアントID（「Railwayでサインイン」が使えるようになります）。        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | （空）                         | サーバー側のRailway OAuthアプリのクライアントシークレット（API・ワーカーのサーバーに保管）。     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | RailwayのOAuthアプリに登録したリダイレクトURIで上書きする場合に指定します（任意）。             |

ワンクリックの**Railwayでサインイン**を使うには、Railwayのワークスペース設定 → **Developer → New OAuth App**で、リダイレクトURI`https://<your-api>/oauth/railway/callback`のWeb OAuthアプリを作成し、`RAILWAY_OAUTH_CLIENT_ID`と`RAILWAY_OAUTH_CLIENT_SECRET`を設定します。Casamaは選ばれたプロジェクトとその`production`環境を自動で見つけます。

### DigitalOcean

| 名前                                | 既定値                             | 内容                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | （空）                             | サーバー側のDigitalOcean OAuthアプリのクライアントID（「DigitalOceanでサインイン」が使えるようになります）。 |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | （空）                             | サーバー側のDigitalOcean OAuthアプリのクライアントシークレット（API・ワーカーのサーバーに保管）。 |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | DigitalOceanのOAuthアプリに登録したリダイレクトURIで上書きする場合に指定します（任意）。         |

### ホスト型プロバイダーで変わること

- **インターネット接続。** ホスト型のコンピューターはプロバイダー自身のネットワークを使うため、エグレスプロキシによるプライベートアドレス範囲のブロックは適用されません。
- **ライブビュー**には、インターネットから到達できるTURNリレーが必要です。スーパーバイザーはホスト型のコンピューターに`TURN_PUBLIC_HOST`と`TURN_PORT`を渡します。
- **リソース制限。** `COMPUTER_MEMORY_MB`と`COMPUTER_CPUS`はDockerにだけ適用されます。ホスト型プロバイダーがCPUとメモリを設定するのは、独自のサイズを持つコンピューターだけです。それ以外はプロバイダーの既定値が使われます。
- **ウォームプール**はDocker専用です。
- スリープ時のアーカイブは、引き続きスーパーバイザーのオブジェクトストアに保存されます。

## Casama Linkのコンピューター

APIとワーカーに`CASAMA_CLOUD_URL`と`CASAMA_CLOUD_KEY`を設定すると、`casama-cloud`プロバイダーで作成したコンピューターはCasama Cloud上で動き、その利用時間はキーを作成したCasama Cloudワークスペースに請求されます。キーには`computers`スコープが必要です。リモートアクセスのためにリンクして作成したキーにはこのスコープがありません。これらのコンピューターでは、ライブビューとターミナルは使えません。[クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud)と[設定](/self-hosting/configuration#casama-link)をご覧ください。

## イメージ

Casamaのコンピューターイメージは2つあり、どちらも`infra/images/computer/`からビルドされます。

| イメージ                       | 内容                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04、`computerd`、シェルツール、git、Node.js 24、Python 3、Chromium、agent-browser、LibreOffice、pandoc、Poppler、qpdf、Tesseract |
| `computer-desktop`          | ヘッドレスイメージに、Xサーバー、ウィンドウマネージャー、アクセシビリティツール、テキストエディター、ライブビュー用のNeko WebRTCストリーマーを加えたもの |

リリースでは両方のイメージが`images.env`で固定されており、公開ソースからビルドされています。デスクトップイメージは、インストーラーのオプション`--with-desktop`で入手できます。

公開リポジトリから自分でビルドするには：

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

どちらもx86-64とARM64でビルドできます。`computerd`はポート7070で待ち受けます。ヘッドレスイメージは`CMD ["computerd"]`で、デスクトップイメージは`desktop-start`でこれを起動します。使うには`COMPUTER_IMAGE_HEADLESS`と`COMPUTER_IMAGE_DESKTOP`を設定します。

アップデートすると新しいイメージが入ります。コンピューターは、次にスリープして復帰したときに新しいイメージを使います。ホスト型プロバイダーでは、テンプレート、スナップショット、レジストリのイメージも作り直してください。

## エグレスプロキシ

`egress`サービスは、Dockerのコンピューターからインターネットへの唯一の経路です。HTTPフォワードプロキシ（通常のリクエストと`CONNECT`）として動きます。

- 各コンピューターは専用の認証情報で認証するため、プロキシはどの接続がどのコンピューターからのものかを把握できます。
- ホスト名はプロキシ自身が解決し、アドレスのいずれかがプライベート、ループバック、リンクローカル（クラウドのメタデータ）、CGNAT、マルチキャスト、予約済み（IPv4射影IPv6アドレスを含む）であれば拒否します。そのうえで確認したアドレスに接続するため、DNSリバインディングを防げます。
- SSHなどHTTP以外の通信には、外へ出る経路がありません。
- `egress`サービスの`EGRESS_BLOCKED_CIDRS`で、ブロックするアドレス範囲を追加できます。
- `EGRESS_ABUSE=on`にすると、外向きのメールポートと暗号資産のマイニング通信も拒否して報告します。セルフホストのサーバーでは既定でオフです。

コンピューターはプロキシ経由でLANに接続できません。`OUTBOUND_ALLOW_CIDRS`は、APIとワーカーがLAN上のサービスに接続できるようにするもので、コンピューター向けではありません。

## ライブビュー用のTURN

ライブビューは、デスクトップコンピューターの画面を`turn`サービス（coturn）経由でWebRTCでストリーミングします。視聴者は常にリレーを使い、メディアは視聴者 ↔ リレー ↔ コンピューターの経路で流れるため、コンピューターが外部から到達可能になることはありません。リレーは自分自身以外のピアアドレスをすべて拒否するので、ほかのホストへの接続には使えません。

1. デスクトップイメージを入手します（`./install.sh --with-desktop`）。
2. サーバーでポート3478をUDPとTCPの両方で開きます。Composeは両方を公開します。
3. `TURN_PUBLIC_HOST`が、視聴者からサーバーに名前解決できる名前になっていることを確認します。インストーラーはこれをドメインに設定します。`--local`の場合は`localhost`です。

ストリーマーは最初の視聴者が来ると起動し、最後の視聴者が離れてから60秒後に停止します（スーパーバイザーの`STREAM_IDLE_STOP_MS`）。認証情報は短時間だけ有効で、`TURN_SECRET`から導出されます。同梱のリレーはTLS（5349番ポートの`turns:`）を提供しないため、UDPとポート3478をブロックするネットワークにいる視聴者は接続できません。

Casama Linkのリモートアクセスがオンの場合、サーバー自身のコンピューター以外にいる視聴者はこのリレーに到達できません。代わりにCasama Cloudのリレー用の認証情報を受け取り、`turn`コンテナが追加のポート1つ（3479、非公開）をそこへ転送します。そのため、ボットのコンピューターはほかに外へ出る経路がなくてもそのリレーに到達できます。[コンピューターから離れた場所でのライブビュー](/self-hosting/remote-access#live-view-away-from-the-computer)をご覧ください。

## リソース制限

| 制限              | Dockerの既定値                    | 設定方法                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| メモリ             | 2048 MB（スワップも同量が上限）     | `COMPUTER_MEMORY_MB`                         |
| CPU数               | 1                                 | `COMPUTER_CPUS`（Composeに追加）          |
| 空いているときのCPU数    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| プロセス数          | 512                               | 固定                                        |
| `/tmp`             | メモリ上に1 GB                    | 固定                                        |
| 共有メモリ      | 512 MB                            | 固定                                        |
| スリープまでの待機時間  | 5分                         | 固定                                        |

ホームフォルダーはコンピューターごとのDockerボリュームに置かれ、独自のサイズ上限はありません。ホストのディスク使用量に注意してください。チームのコンピューターには画面が1つしかないため、同時にデスクトップツールを使えるボットの数は、ワークスペースの管理者がチームのコンピューターのメニュー（**同時使用デスクトップユーザー数**）で設定します。

## 関連ページ

- [コンピューター](/guide/computers)
- [クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud)
- [コンパニオン](/guide/companion)
- [設定](/self-hosting/configuration)
- [運用](/self-hosting/operations)
- [トラブルシューティング](/self-hosting/troubleshooting)
