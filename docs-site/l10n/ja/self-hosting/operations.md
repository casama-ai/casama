# サーバーの運用

このページでは、稼働中のCasamaサーバーでの日々の作業（アップデート、バックアップ、モニタリング、ログ、監査ログの転送、スケーリング）を説明します。コマンドは、インストールに合わせて`docker compose`をラップする[Casama CLI](/develop/cli)を使います。

## よく使うコマンド

インストールフォルダーで実行するか、`--dir ~/casama`を渡します（または`CASAMA_SELFHOST_DIR`を設定します）。

| 作業          | コマンド                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| 状態        | `casama selfhost status`                                                      |
| ログ          | `casama selfhost logs -f`（APIとワーカー）、またはサービスを指定：`logs migrate supervisor` |
| 起動         | `casama selfhost up`                                                          |
| 停止          | `casama selfhost down`（データは保持されます）                                         |
| アップデート        | `casama selfhost update`                                                      |
| ライセンス       | `casama selfhost license`（[ライセンス](/self-hosting/licenses)を参照）            |
| バックアップ       | `casama selfhost backup --out /backups`                                       |
| 復元       | `casama selfhost restore /backups/<timestamp>`                                |
| スマートフォンからのアクセス  | `casama selfhost remote status`（[スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)を参照） |

ほとんどは、そのままのComposeコマンドにも置き換えられます。インストールフォルダーで実行してください。

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down`はスタックを止めますが、動作中のボットのコンピューターはそのままです。スーパーバイザーがComposeの外でコンピューターを作成しているためです。次に`up`したあと、5分間アイドル状態だったものはワーカーがアーカイブして停止します。

::: danger ボリュームを削除しないでください
`docker compose down -v`は、データベース、コンピューターのアーカイブ、証明書を削除します。CLIが`-v`を渡すことはありません。
:::

## サービスごとの利用状況

インスタンスのオーナーは**Admin → Costs**を開くと、任意の期間にサーバーが使った金額を、サービス別、サーバー自身のキー別（値ではなく設定名で表示）、アプリやMCPサーバー別、機能・モデル・ワークスペース別に確認し、CSVでエクスポートできます。数値には、計測、カウント、固定、推定の区別が付き、日付はUTCです。プロバイダーが自身の利用量を報告する場合（OpenRouterはキーごとに報告します）、タブにはその数値がサーバーの数値の横に表示されます。

インスタンスのオーナーは**Admin → Vendors**を開くと、プロバイダーのクォータ、前払い残高、更新日を確認できます。購入したクレジットと更新日は、自分のアカウントに合わせて設定してください。カウントによる利用量はモニタリングを導入した時点から始まり、それより前の呼び出しはさかのぼれません。

**Unknown**の表示は、確認に失敗したことを意味します。プロバイダーにまだクレジットが残っているという意味ではありません。モニタリング用の認証情報がないプロバイダーは、残高を報告できるようにするためのセットアップが必要です。クレジットの購入やプロバイダーのプラン変更は、引き続きプロバイダーの請求ページで行います。

利用量の読み取りには、可能な場合は専用のモニタリング用認証情報を使います。

| プロバイダー | 設定 |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | 既存の`DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`、`VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | 既存のレジストラーの認証情報 |
| Google Maps | `GOOGLE_USAGE_SA_JSON`、`GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`、`VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`、`VENDOR_HERE_KEY_SECRET`、`VENDOR_HERE_REALM`、`VENDOR_HERE_FEATURE_ID` |

認証情報はシークレットストアに保管してください。MapTilerのサービストークンはアカウント全体へのアクセス権を与えるので、渡す前にその範囲を考慮してください。Google Mapsのモニタリングでは、課金対象のタイルメソッドで絞り込む必要があります。セッションやビューポートのリクエストを数えると、タイルの利用量が過大になります。既定では、検証済みのタイルメソッド`maps_api.tas.TileService.GetTileMedia`を読み取ります。

`VENDOR_ALERT_EMAILS`に、アラートの受信者をカンマ区切りで設定します。ない場合、アラートは`INSTANCE_ADMIN_EMAILS`に、そのリストも空ならインスタンスの最初のアカウントに送られます。メールの配信には、設定済みのトランザクションメールの送信者と代替手段を使います。数値には、このサーバーを通じた呼び出しが含まれます。Supabase Authが直接送るZeptoMailのメールは含まれません。

## アップデート

```sh
casama selfhost update
```

バックアップを取り、新しいリリースのイメージをpullし、データベースのマイグレーションを適用し、新しいバージョンを起動してヘルスチェックを行います。チェックに失敗すると、以前に動かしていたイメージに戻します。[アップデートとロールバック](/self-hosting/updates)をご覧ください。

**アップデート中に利用者が気づくこと。** ほとんどありません。APIの再起動中、Caddyは新しいリクエストを（最大30秒）保留し、APIが応答するようになったら引き渡します。そのため、アプリはエラーを表示せず少し待つだけです。失敗するのは、その数秒間に送られた4 MiBを超えるアップロードだけです。停止中のAPIは、処理中のリクエストを最後まで処理し（`API_DRAIN_SECONDS`）、ライブビュー、ターミナル、デスクトップアプリ、音声通話に再起動を知らせるので、それらは自動で再接続します。ワーカーは各ボットが処理中のステップを終え（`WORKER_DRAIN_SECONDS`）、新しいワーカーがそこからすべての実行を引き継ぎます。コードが変わったときに誰かを待っていた実行は、同じチャットで新しい実行が引き継ぎます。Twilio経由の電話は、APIの再起動時に切れます。

補足：

- マイグレーションは、起動のたびに1回だけ動く`migrate`サービスで自動的に、1件ずつ順番に実行されます。記録は`public.casama_migrations`に残ります。
- 動作中のコンピューターは、起動時のイメージを使い続けます。スリープするとコンピューターのホームフォルダーがアーカイブされてコンテナが削除され、復帰すると現在のイメージから新しいコンテナが作られます。そのため、各コンピューターは次にスリープして復帰するか再起動したときに、ファイル、サインイン情報、設定を保ったまま新しいイメージを使います。中のツール（agent-browser、Playwrightなど）が最新に保たれるのも同じ仕組みです。ツールはイメージ内で固定されていて、新しいリリースとともに届き、動作中のコンピューター内で更新されることはありません。5分間アイドルになることがないコンピューターは、再起動するまで古いイメージを使い続けます。古いイメージのウォームプールのコンピューターは、1分以内に置き換えられます。
- 実行は再起動を越えて続きます。承認、キー、操作の交代を待っていた実行は、アップデート後に再開し、待っていた時間は実行の30分の上限に含まれません。記録されたステップが新しいコードと合わなくなった実行は、「待機中にCasamaがアップデートされました」で終了します。ワーカーの停止時に実行中だったアクションは、やみくもに繰り返されることはありません。検索やリスクの低いツールはもう一度実行され、それ以外は実行中にCasamaが再起動したことをボットに伝えるので、ボットはまず確認します。ワークフローの終了から2分たっても作業中のままの実行は、失敗として扱われます。
- リモートアクセスがオンの場合、アップデートは`.env`の`CASAMA_REMOTE_ACCESS`を読み、`connector`を動かしたままにします。

### イメージ

各リリースは、`images.env`でイメージをダイジェストで固定しています。イメージは公開されていて、cosignで署名され、`linux/amd64`と`linux/arm64`向けにビルドされており、レジストリへのログインは不要です。

| イメージ | 内容 |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | APIとワーカー（Casama Engine） |
| `ghcr.io/casama-ai/engine-supervisor` | サンドボックスのスーパーバイザー（Casama Engine） |
| `ghcr.io/casama-ai/engine-migrate` | データベースのマイグレーション（Casama Engine） |
| `ghcr.io/casama-ai/egress-proxy` | コンピューターからインターネットへの唯一の経路 |
| `ghcr.io/casama-ai/turn` | ライブビューのリレー |
| `ghcr.io/casama-ai/connector` | Casama Linkのコネクター（リモートアクセス） |
| `ghcr.io/casama-ai/backup` | 定期バックアップ用のコンテナ |
| `ghcr.io/casama-ai/computer-headless`、`computer-desktop` | ボットのコンピューター |

それぞれ、リリースのバージョン（`2026.11.26-c20edba`など）と`latest`のタグが付いています。

## サーバーをバックアップする

```sh
casama selfhost backup --out /backups
```

実行するたびに、タイムスタンプ付きのフォルダー（例：`/backups/2026-11-11T09-30-00`）に次のファイルが書き込まれます。

| ファイル              | 内容                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | データベース全体（`pg_dump`のカスタム形式）                    |
| `objects.tar.gz`  | `objects`ボリュームにあるコンピューターのアーカイブとチェックポイント     |
| `library.tar.gz`  | `library`ボリュームにある、ライブラリが保管するファイルとチャット内の画像、動画、音声（空の場合は含まれません） |
| `env`             | すべてのキーを含む`.env`のコピー                               |
| `vault-key`       | データベースのVaultのルートキー。これがないと、ダンプ内の保存済みシークレット（モデルキー、アプリのサインイン情報）を別のマシンで読めません |

`--out`の既定値は、現在のディレクトリーの`casama-backups`です。S3のオブジェクトストレージを使う場合、アーカイブに含まれるのはローカルのボリュームだけなので、バケットはプロバイダーのツールでバックアップしてください。

`library.tar.gz`は定期的な[オフサイトバックアップ](#off-site-backups)が書き込むのと同じファイルなので、`casama selfhost restore`はどちらも受け付けます。これが含まれるようになる前のバックアップは、これまでどおりライブラリのファイルなしで復元されます。

### バックアップを暗号化し、保持数を決める

バックアップにはサーバーのすべてのキーが含まれるので、マシンの外に出す前に暗号化してください。Casamaは[age](https://age-encryption.org)を使います。

1. ageをインストールします（`apt install age`または`brew install age`）。
2. 別のマシンでキーペアを作成します。

   ```sh
   age-keygen -o backup.key
   ```

   公開鍵（`age1...`）が表示されます。`backup.key`はサーバーに置かないでください。

3. 暗号化と保持の設定を付けてバックアップします。

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| オプション                 | 内容                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | バックアップのフォルダーの保存先（既定は`casama-backups`）。                                               |
| `--encrypt`            | 各ファイルをageで暗号化し（`postgres.dump.age`など）、平文のファイルを削除します。             |
| `--recipient <key>`    | 暗号化先のage公開鍵（`age1...`）またはSSH公開鍵。複数指定するには繰り返します。                    |
| `--keep <n>`           | `--out`に最新のn個のバックアップだけを残します。                                                         |
| `--keep-days <n>`      | n日より古いバックアップを削除します。`--keep`も指定した場合は、両方の範囲から外れたバックアップだけが削除されます。    |

`--recipient`の代わりに`CASAMA_BACKUP_RECIPIENTS`（カンマ区切り）も使えます。保持の設定で削除されるのは、CLI自身が書き込んだタイムスタンプ付きのフォルダーだけです。

### バックアップをスケジュールする

cronで毎日バックアップを実行し、フォルダーをマシンの外にコピーします。たとえば、Dockerを実行できるユーザーのcrontabに次のように書きます。

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

そのあと、いつものツールで`/backups`をほかのストレージに同期します。

### オフサイトバックアップ

インストーラーのオプション`--backups`を使うと、cronなしで毎日これを行う`backup`コンテナが起動します。データベース、ライブラリのファイル、必要に応じてコンピューターのアーカイブをダンプし、各ファイルをageで暗号化して、フォルダーを任意のS3互換バケット（Cloudflare R2、AWS S3、Backblaze B2、MinIO）にアップロードします。`.env`とVaultのキー（`vault-key`）が含まれるのは`BACKUP_AGE_RECIPIENTS`を設定した場合だけなので、必ず設定してください。Vaultのキーがないと、別のマシンで復元したときに保存済みのシークレットがすべて失われます。暗号化に失敗した場合、フォルダーは削除され、何もアップロードされません。

| 設定 | 内容 |
| --- | --- |
| `BACKUP_S3_BUCKET` | バケット名。空の場合、バックアップはローカルの`backups`ボリュームにだけ保存されます。 |
| `BACKUP_S3_ENDPOINT` | R2なら`https://<account>.r2.cloudflarestorage.com`。AWSなら空。 |
| `BACKUP_S3_REGION` | R2なら`auto`。AWSならバケットのリージョン。 |
| `BACKUP_S3_ACCESS_KEY_ID`、`BACKUP_S3_SECRET_ACCESS_KEY` | バケットのキー。 |
| `BACKUP_S3_PREFIX` | バケット内のフォルダー（既定は`casama`）。 |
| `BACKUP_TIME` | UTCの`HH:MM`（既定は`03:30`）。 |
| `BACKUP_KEEP_DAYS` | この日数より古いバックアップを削除します（既定は`30`）。 |
| `BACKUP_AGE_RECIPIENTS` | age公開鍵（`age1…`）またはSSH公開鍵（カンマ区切り）。 |
| `BACKUP_OBJECTS` | `true`にすると、コンピューターのアーカイブも含めます（バケットでは増分。下記参照）。 |
| `BACKUP_PING_URL` | 成功するたびに呼び出されます。失敗した場合は末尾に`/fail`が付きます。 |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**バケットでは、コンピューターのアーカイブは増分で保存されます。** アーカイブは一度書き込まれると変わらないので、それぞれ1回だけ個別に暗号化されて`<prefix>/objects/`にアップロードされます。代わりに、毎晩のフォルダーには`objects-manifest.txt`（その夜に存在していたアーカイブの名前）が入ります。サーバー上で削除されたアーカイブは`<prefix>/objects-deleted/<date>/`に移り、`BACKUP_KEEP_DAYS`を過ぎると削除されるので、保持しているどの夜の状態も元どおりに組み立てられます。バケットがない場合、各ローカルバックアップには完全な`objects.tar.gz`が残ります。

読み戻すには、`fetch`で1晩分を[復元](#restore)が受け付けるフォルダーにダウンロードします。ageのキーがあれば、すべてのファイルを復号し、コンピューターのアーカイブを`objects.tar.gz`にまとめます。

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

ダンプを手動で確認するには、`age -d -i backup.key -o postgres.dump postgres.dump.age`を実行してから、`pg_restore --list postgres.dump`を実行します。

### 復元

`restore`は、現在のデータをバックアップで置き換えます。

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

APIとワーカーを止め、バックアップのVaultキーを配置し、それを読み込むためにデータベースを再起動します。次に、データベースの管理者ユーザーとして`pg_restore --clean`でデータベースを復元し（サインイン用のアカウントと保存済みのシークレットが所有者とともに戻ります）、コンピューターのアーカイブを`objects`ボリュームに、ライブラリのファイル（どちらの種類のバックアップでも`library.tar.gz`）を`library`ボリュームに展開して、スタックを再び起動します。

バックアップ以降にサーバーの[暗号化キー](/self-hosting/configuration#encryption-keys)を変更した場合は、バックアップ時の`CONTENT_ENCRYPTION_KEY`を戻すか、`CONTENT_ENCRYPTION_KEY_PREVIOUS`に入れておいてください。そうしないと、封印されたコンテンツは読めないままです。

`vault-key`が追加される前に作られたバックアップには、キーがありません。元のマシンでは問題なく復元できますが、新しいマシンでは保存済みのシークレット（モデルキー、アプリのサインイン情報）を入力し直す必要があります。

`restore`は`.env`には手を付けません。新しいマシンに復元するには：

1. 新しいマシンに同じリリースをインストールします（[サーバーにインストールする](/self-hosting/server)を参照）。
2. バックアップの`env`ファイルを`.env`にコピーします（暗号化されている場合は、先に`age -d -i backup.key -o .env env.age`で復号します）。
3. インストールフォルダーで`./install.sh`を実行します。その`.env`はそのまま使われるので、新しいスタックは同じキーを使います。ライセンスは新しいマシンに移ります。[新しいコンピューターへの移行](/self-hosting/licenses#moving-to-a-new-computer)をご覧ください。
4. `casama selfhost restore <backup-folder>`を実行します。

::: warning 復元をテストする
バックアップには、データベース、コンピューターのアーカイブ、`.env`が含まれます。ほかのDockerボリューム（たとえば、データベース自身の設定を持つ`db-config`や、Caddyの証明書）は含まれません。ときどき予備のマシンに復元して、サインインできること、ボットが保存済みのモデルキーで応答すること、コンピューターがファイルを保ったまま復帰することを確認してください。
:::

## モニタリング

`monitoring`プロファイルで、Prometheus、node-exporter、Grafanaのダッシュボードが加わります。

1. オンにするには：

   ```sh
   ./install.sh --monitoring
   ```

   または、動作中のスタックにプロファイルを追加します。

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafanaはサーバーの`127.0.0.1:3001`で待ち受けます。自分のコンピューターからSSHトンネルを開きます。

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. `http://localhost:3001`を開き、`admin`として`.env`の`GRAFANA_ADMIN_PASSWORD`でサインインします。**Casama overview**ダッシュボードはあらかじめ用意されています。

Prometheusは30日分のデータを保持し、ホスト上には公開されません。スタック内でAPIの`/metrics`を`METRICS_TOKEN`で収集し、ホストのメトリクスはnode-exporterから収集します。

### メトリクス

APIは、Bearerトークン（`METRICS_TOKEN`）付きで`/metrics`にPrometheusのメトリクスを提供します。Caddyは`/metrics`をルーティングしないので、スタック内からしか到達できません。値は収集のたびにPostgresから計算されます。

| メトリクス                                  | 測定する内容                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | 過去15分間に作成された実行（状態別）          |
| `casama_run_failure_ratio_15m`          | 過去15分間に終了した実行のうち、失敗したものの割合       |
| `casama_time_to_first_token_seconds`    | 実行の開始からモデルの最初のトークンまでの時間（p50とp95、過去1時間）  |
| `casama_computer_start_seconds`         | コンピューターの起動または復帰の時間（p50とp95、過去1時間）     |
| `casama_computers`                      | 状態別のコンピューター数                                      |
| `casama_cost_per_run_usd`               | 過去1時間に完了した実行の平均費用               |
| `casama_queue_depth`                    | キュー別の、待機中と実行中のワークフロー                  |
| `casama_http_requests_total`            | ステータス別のAPIの応答                                 |
| `casama_http_request_seconds_sum`、`_count` | APIの応答時間の合計と、計測した応答数         |

### アラート

このプロファイルのアラートルール：

| アラート                          | 発生条件                                                         | 重要度 |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | 15分間に実行の5%超が失敗（終了した実行が20件以上）した状態が5分間続いた | page     |
| `CasamaSandboxMemoryHigh`      | ホストのメモリ使用率が10分間85%を超えている                          | page     |
| `CasamaTimeToFirstTokenSlow`   | 最初のトークンまでの時間のp95が15分間3秒を超えている          | warn     |
| `CasamaQueueBacklog`           | 200件を超える実行が10分間待機している                     | warn     |
| `CasamaApiDown`                | PrometheusがAPIから2分間メトリクスを収集できない                      | page     |
| `CasamaDiskFilling`            | ディスクの使用率が15分間85%を超えている                             | page     |

このプロファイルにはAlertmanagerが含まれます。`.env`に`ALERT_EMAIL`を設定すると、サインインのメールと同じSMTPサーバー（`SMTP_HOST`、`SMTP_PORT`、`SMTP_USER`、`SMTP_PASS`、送信元は`SMTP_ADMIN_EMAIL`）を通じてアラートがそこにメールで届きます。`ALERT_EMAIL`がない場合、アラートはPrometheusにだけ表示されます。

### サーバーを安定させる上限

- **ボットのコンピューターのメモリ：** `COMPUTER_HOST_MEMORY_GB`が未設定の場合、インストーラーはマシンのメモリから4 GBを引いた値（最低2 GB）を設定します。これを超えると、コンピューターはデータベースのメモリを奪う代わりに`capacity_full`で起動を待ちます。数値は`.env`で変更できます。サイズが記録されていないコンピューターは`COMPUTER_MEMORY_MB`（既定は2,048）として数えられます。[サーバーの容量](#server-capacity)をご覧ください。
- **ログ：** Casamaの各コンテナが保持するログファイルは最大で20 MBのものが5個、各ボットのコンピューターは10 MBのものが3個です。
- **ワーカーのヘルス：** 毎分の処理が3分間動いていないと、ワーカーのコンテナは異常と見なされます。`casama selfhost status`で確認できます。
- **コンピューターごとのディスク：** 通常のDockerストレージでは上限がありません。厳密な上限を設けるには、サンドボックスのホストでXFSのプロジェクトクォータが必要です。ディスクがいっぱいになる前に`CasamaDiskFilling`が警告します。

### サーバーの容量

ワーカーは5分ごとにホストの状態（空きメモリ、負荷、ディスク使用量、動作中のボットのコンピューターが使うメモリ）を記録します。記録は90日間保持されます。

**設定 → Admin console**の**Server capacity**カードには、`COMPUTER_HOST_MEMORY_GB`に対するコンピューターのメモリ、空きメモリ、ディスク、負荷、30日間の日ごとのピーク、拒否されたコンピューターの起動、現在の傾向でいっぱいになるまでの週数が表示されます。上限が設定されていない場合は「Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.」と表示されます。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

インスタンスのオーナー（`INSTANCE_ADMIN_EMAILS`、なければ最初のアカウント）には、アプリの受信トレイ、プッシュ、メール（ResendまたはSMTP）でアラートが届きます。同じ種類のアラートは1日1回までです。

| アラート          | タイミング                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| 早期警告  | 過去7日のうち3日、コンピューターの日ごとのピークが上限の60%を超えた |
| 満杯           | 上限に達したため、コンピューターの起動が拒否された                 |
| メモリ不足     | ホストの空きメモリが10分間1.5 GBを下回った                             |
| ディスク           | ディスクの使用率が80%を超えた                                                |

これらのアラートにモニタリングプロファイルは不要です。プッシュで受け取るには、サーバー自身の`FCM_SERVICE_ACCOUNT`が必要です。Casama Linkでリンクしていても`FCM_SERVICE_ACCOUNT`がないサーバーでは、受信トレイとメールにだけ届きます。

### 管理コンソール

インスタンスのオーナーには、**設定 → Admin console**にヘルスの概要が表示されます。データベース、ワーカー、サンドボックスのスーパーバイザー、ライブビューのリレー、個人のコンピューター、メール、エラーレポート、ライセンス、テレメトリーについて、それぞれ設定済みか、正常かが示され、[Server capacity](#server-capacity)カードもあります。

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

**Usage margin**カードは、サーバー自身のキーの利用にクレジットを課金するサーバー（`BILLING_ENABLED`）向けです。7日、30日、90日の期間で、課金した額、プロバイダーがサーバーに請求した額（OpenRouterの5.5%の手数料を含む）、その差額を表示します。種類別と、上位20のワークスペース別の内訳も表示します。コンピューターの利用時間は、`COMPUTER_RATES`のプロバイダー料金で計算されます（自前のDockerホストでは、マシンにかかる実際の費用を設定してください。Admin → Pricingで変わるのは、ワークスペースへの課金額だけです）。サーバー自身のプロバイダーでのWeb検索と、失敗した実行で返還した利用分は、何も課金していなくても費用として数えます。費用の記録がないまま課金されたもの（古い行）は別に一覧表示され、差額の計算からは除かれます。同じ数値は`GET /v1/admin/margin?days=30`でも取得できます。

**設定 > 返信に利用状況を表示**をオンにすると、インスタンスのオーナーの返信の内訳には、その返信にかかったサーバーの費用と差額も、各行ごとに表示されます。この数値はほかの誰にも表示されません。APIはこれらを省き、メンバーは利用状況の表の費用の列を読めません。

### 判定モデル

判定モデルは文章を書かず、短い「はい・いいえ」の判定に1秒よりずっと短い時間で答えます。Casamaは自身のルールと並べてこれに問い合わせることができます（D-454）。どの用途も設定するまでは**オフ**で、オフやシャドーの間は誰にとっても何も変わりません。サーバー共有のOpenRouterキー（`CLOUD_MODEL_UPSTREAM_KEY`）が必要で、ない場合はオフのままです。

| 用途 | オンのときの動作 |
|---|---|
| `scan_gate` | 新着のメール、カレンダー、ボードの項目に伝える価値のあるものが明らかにない場合、モデルを使わずに声かけのスキャンを終了します（1体のボットにつき連続3回まで） |
| `reply_check` | 短い実行の返信が、実際にしたこと以上を主張していそうな場合に、既存の「実際以上のことを主張していないか」の確認に回します。明らかに覚えることがない場合はメモリーの処理を飛ばします。明確な「それは違う」をスキル学習のための訂正として数えます |
| `push_score` | 今は求められていなさそうな通常の提案を、次のブリーフィングまで保留します。緊急のものは保留しません |
| `tool_gate` | 人が頼んだことと合わない外向きのアクションを、承認の依頼に変えます。依頼を追加するだけで、フルアクセスには手を付けません |
| `long_run` | 同じことを繰り返している実行に、手元の成果を早めに届けるよう伝えます |
| `effort` | 簡単なチャットのメッセージを、低い推論レベルで考えさせます |
| `watcher_gate` | 条件を明らかに満たさないウォッチャーの変化では、実行を始めません |

各用途は`off`、`shadow`（シャドーモデルに問い合わせ、その回答を実際に起きたことと並べて記録しますが、回答に基づいて何かを行うことはありません）、`on`（選んだモデルの確信度の高い回答に基づいて動作）のいずれかです。設定は`GET`と`PUT /v1/admin/decisions`（オーナーのみ）で行います。`GET /v1/admin/decisions/results?days=14`では、モデルごと、0.05から0.95までのしきい値ごとに、いくつ判定に基づいて動作したはずか、そのうちいくつが誤りだったかが表示されます。ログは内容ではなく数値だけを90日間保持します。

使うモデルは、先にOpenRouterキーの許可リストに追加してください。シャドーの呼び出しはワークスペースの費用なしで記録されます。オンの用途の呼び出しは、`BILLING_ENABLED`が設定されている場合、ほかのバックグラウンドの呼び出しと同じように課金されます。

### お客様の声

**設定 → Admin console → Testimonials**では、インスタンスのオーナーが、サーバーのサービスについての実在の人々の短い声を、それぞれの人が同意した内容とともに一字一句そのまま管理します。声が表示されるのは**公開中**になってからで、表示されるのは選んだ場所だけです。アプリのサインイン画面とプラン画面（公開中の声が2件以上なければ何も表示されません）、そして公開の`GET /v1/testimonials`から作る任意のWebサイト（サインイン不要、1時間キャッシュ。返されるのは声、表示する名前と役割、星の数、出典、ラベルで、メールアドレス、アカウント、同意の記録は返されません）です。

- 同意の文面がない場合や、本文が`[PLACEHOLDER`で始まっている間は、公開できません。
- **取り下げ済み**にすると掲載を取りやめ、同意の記録は残ります（アプリ内のコピーは1日以内に更新されます）。削除すると完全に消えます。取り下げた声は、新たな同意がなければ復活せず、そのアカウントの削除中も復活しません。アカウントを削除すると、それに結び付いた声はすぐに取り下げられます。
- 声と引き換えに何か（無料の月、レビューに結び付いた割引）を受け取った人には、「割引を受け取りました」などのラベルが付きます。
- アプリは、よい体験のあとに「Casamaを気に入りましたか？一言で教えてください。」と尋ねることもできます。これは[リモートアプリ設定](#remote-app-settings)でリモートフラグ`testimonial_ask`をオンにするまでオフです。送られた内容は下書きとして届き（1人につき90日に1件）、自動で表示されることはありません。

### リモートアプリ設定

設定 → Admin console → **App settings**では、インスタンスのオーナーがリリースなしに、インストール済みのすべてのアプリを変更できます。設定はJSONです。

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`：あるプラットフォームでこれより古いアプリは、アプリの代わりに**Casamaのアップデートが必要です**を表示し、そのプラットフォームの`update_urls`を開く**アップデート**ボタンを示します。プラットフォーム：`ios`、`android`、`macos`、`windows`、`linux`、`web`。
- `maintenance`：`{ "message": "Back at 3 pm UTC." }`を設定すると、再び`null`にするまで、すべてのアプリをそのメッセージで覆います。
- `announcements`：最大10件のバナー。それぞれに`id`、`title`、任意の`body`、`url`、`level`（`info`または`warning`）、表示期間、`platforms`、`min_version` / `max_version`があります。閉じたバナーは、そのデバイスでは閉じたままです。
- `flags`：アプリが名前で読むオン・オフのスイッチ。
- `links`（D-372）：アプリが開くリンクを名前で置き換えます。値は`https://`である必要があります。指定しなかった名前は、アプリ自身のリンクのままです。名前：`status`、`docs`、`terms`、`privacy`、`domain_terms`、`chatgpt_usage`、`openrouter_keys`、`gemini_keys`、`composio_keys`、`pipedream_keys`、`manage_subscription_app_store`、`manage_subscription_play`、`docker_linux`、`docker_mac_arm64`、`docker_mac_amd64`、そして紹介映像（D-459）の`intro_video`（16:9の映像）、`intro_video_vertical`（スマートフォンを縦にしたとき用の9:16版。ない場合、スマートフォンは`intro_video`を再生）、`intro_video_youtube` / `intro_video_youtube_vertical`（プレーヤーの**YouTubeで見る**）。映像のリンクが`.mp4`、`.m4v`、`.mov`、`.webm`、`.m3u8`で終わる場合はアプリ内のプレーヤーで再生され、YouTubeのページなどそれ以外のリンクはブラウザーで開きます。`intro_video`フラグを`false`にすると、新しいチャットで映像の行が非表示になります。
- `prompts`（D-372）：Chrome拡張機能の既成のプロンプトを名前で指定します。`selection.explain`、`selection.summarize`、`selection.translate`、`selection.rewrite`（右クリックメニュー）と、`write.draft`、`write.rewrite`、`write.shorten`、`write.reply`（テキストボックスでの入力）です。最大40件、それぞれ1〜1,000文字です。
- `quick_reactions`（D-372）：メッセージにリアクションするときに最初に表示される1〜8個の絵文字。
- `crash_reporter`（D-417）：アプリが動かすクラッシュレポーター（`sentry`、`crashlytics`、`posthog`、`none`のいずれか1つ）を、`default`とプラットフォームごとに指定します。例：`{ "default": "sentry", "android": "crashlytics" }`。アプリは次の起動時にこれを反映します。[どのクラッシュレポーターを動かすか](/self-hosting/configuration#which-crash-reporter-runs)をご覧ください。

サーバーは、送信する内容に`names`（ツール呼び出しのアプリとDNSプロバイダーの表示名）を加えます。これは設定するものではありません。古いアプリは、知らないフィールドをすべて無視します。

App settingsの隣にある**Email words**（D-372）では、ウェルカムメール（`welcome`、`first_bot_nudge`、`week_one_tips`、`come_back`）とギャラリーのダイジェスト（`gallery_digest`）の文言を変更できます。種類ごとに、任意の`subject`、`preheader`（`{count}`はダイジェスト内の新しい項目の数）、`title`、`intro`（「Hi …,」のあいさつのあとに続く1〜8段落）、`button`を指定します。シートは組み込みの文言で開き、削除したフィールドは組み込みの文言に戻ります。リンク、あいさつ、ダイジェストの項目一覧、請求とドメインのメールは、Casamaが書いたままです。

アプリは、サインインせずに（`GET /v1/app-config`）30分ごとと、前面に戻るたびに設定を読み込み、オフライン時のために最後のコピーを保持します。

### ヘルスチェックのエンドポイント

| エンドポイント    | 確認する内容                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | APIのプロセスが応答すること。起動している間は常に`200`です。               |
| `/readyz`   | APIがデータベースに接続できること。できない場合は`"degraded"`とともに`503`を返します。 |

スーパーバイザーは、スタック内のポート8788に独自の`/healthz`を持っています。

## ログ

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs`は各サービスの最後の200行を表示し、`-f`でその後も追い続けます。API、ワーカー、スーパーバイザー、エグレスプロキシは、1イベントにつき1行のJSONで書き込みます。エグレスプロキシは、コンピューターが行う外向きの接続をそれぞれ記録します。

Composeの外で動くボットのコンピューターを確認するには：

```sh
docker ps --filter name=casama-c-
```

APIとワーカーの詳細度は`LOG_LEVEL`で設定します（[テレメトリーと可観測性](/self-hosting/configuration#telemetry-and-observability)を参照）。実行単位のトレースには、LangfuseかOpenTelemetryのコレクターを使います（[テレメトリーと可観測性](/self-hosting/configuration#telemetry-and-observability)を参照）。

## 監査ログの転送

監査ログの転送は、各ワークスペースの監査ログを自分のシステムにストリーミングします。ビジネス向けの機能で、`audit_forwarding`を含むライセンスキーが必要です。ない場合、エンドポイントは`402`を返します。

ワークスペースのオーナーと管理者は、APIの`/v1/orgs/{id}/audit-forwarders`で転送先を管理します（`GET`で一覧、`POST`で追加、`DELETE /{forwarder_id}`で削除）。各転送先は1つの宛先に送ります。

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | 必須：署名シークレット                                     |
| `otlp`    | `url`（Casamaは`<url>/v1/logs`に送信）                          | 任意：追加ヘッダーのJSON（例：認証トークン）       |
| `s3`      | `bucket`。任意で`endpoint`、`region`（既定は`us-east-1`）、`prefix`（既定は`casama-audit`） | 必須：`{"access_key_id":"...","secret_access_key":"..."}` |

たとえば、署名付きWebhookの場合：

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN`は、サインイン中の管理者のアクセストークンです（[API](/develop/api)を参照）。今から始めるのではなく履歴全体を送るには、`"from":"start"`を追加します。

配信の仕組み：

- ワーカーは毎分処理を実行し、新しい行を順番に、最大500件ずつまとめて送ります。
- **Webhook：** JSON`{forwarder_id, events}`に、`X-Casama-Signature: t=<unix>,v1=<hex>`ヘッダー（シークレットを使った`<t>.<body>`のHMAC-SHA256）を付けて送ります。
- **OTLP：** 各行が、`service.name=casama`、スコープ`casama.audit`のログレコードになります。
- **S3：** バッチごとに1つのJSON Linesオブジェクトを、パス形式の`<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`に書き込みます。そのため、AWS S3、R2、MinIOで使えます。
- 配信は少なくとも1回行われます。失敗したバッチはそのまま残り（転送先の`last_error`に理由が記録されます）、次の処理で再送されます。

シークレットはSupabase Vaultに保存されます。

## スケーリング

**ワーカーの同時実行数。** `RUN_CONCURRENCY`（既定は`20`）は、1つのワーカーが同時に処理する実行の数です。大きなマシンではこれを増やし、`casama selfhost up`を実行します。ワーカーは最大`RUN_CONCURRENCY + 5`個のデータベース接続を開きます。増やす必要があるかどうかは、`casama_queue_depth`と`CasamaQueueBacklog`アラートで判断します。

**コンピューターのサイズ。** `COMPUTER_MEMORY_MB`（既定は`2048`）で、新しいコンピューターごとのメモリを設定します。各コンピューターには、ほかにCPU 1個、512プロセス、1 GBの`/tmp`、512 MBの共有メモリが割り当てられます。ホストのメモリは、動作中のコンピューター1台あたり約2 GBに、スタック自体の分を加えて見積もってください。

**ウォームプール。** `WARM_POOL_SIZE`で指定した数のヘッドレスコンピューターを、起動済みで未割り当ての状態で待機させます。新しいコンピューターは起動処理を待たずに数秒で使えるようになります。既定サイズの新しいコンピューターが1台を取り、取られるたびと毎分、プールが補充されます。デスクトップやカスタムサイズのコンピューターは、常に最初から起動します。プールの各コンピューターは、待機中もメモリを使います。Dockerプロバイダー専用です。

**アイドル状態のコンピューター。** ワーカーは、操作のない状態が5分続いたコンピューターをスリープさせるので、メモリとCPUを使うのは使用中のコンピューターだけです。開いているターミナル、実行中のコマンド、ライブビューの視聴者がいると、コンピューターは起きたままです。Dockerプロバイダーでは、スリープ中のコンピューターはホームフォルダーを24時間（`COMPUTER_WARM_HOURS`）ディスク上に残すので、数秒で復帰します。その後、またはディスクの空きが25%を下回るとそれより早く、ホームフォルダーはオブジェクトストレージにアーカイブされて削除されます。空きが10%を下回ると、スリープ時にすぐアーカイブします。`COMPUTER_WARM_SLEEP=off`にすると、以前のようにスリープのたびにアーカイブします。

### コンピューターを別のホストで動かす

公開サーバーでは、信頼できないコードとDockerソケットを、データのあるマシンから切り離してください。スーパーバイザー、エグレスプロキシ、TURNリレーは、コンピューター用のホスト上で一緒に動かす必要があります。スーパーバイザーがコンテナ名を使って、プロキシとリレーを各コンピューターのネットワークにつなぐためです。

1. コンピューター用のホストで同じリリースを展開し、アプリ用のホストから`.env`と`images.env`をコピーします。
2. コンピューター用のホストのComposeファイルで、スーパーバイザーのポートをプライベートなインターフェースにだけ公開します。たとえば`services.supervisor`の下に次のように書きます。

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. それらのサービスだけをpullして起動します。

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. 両方のホストで、`TURN_PUBLIC_HOST`をコンピューター用のホストを指す名前に設定し、そのホストで3478（UDPとTCP）を開きます。
5. アプリ用のホストでは、Composeファイルの共有の`x-casama`ブロックで`SUPERVISOR_URL: http://casama-selfhost-supervisor:8788`が設定されています。これをコンピューター用のホストのプライベートアドレス（`http://10.0.0.2:8788`）に変えてから、ローカルの`supervisor`、`egress`、`turn`サービスを停止して削除します。
6. 2つのホストをプライベートネットワークまたはWireGuardでつなぎます。スーパーバイザーはすべての呼び出しで`SUPERVISOR_TOKEN`を確認しますが、インターネットから到達できる状態にはしないでください。

コンピューターが別のホストにある場合、そのアーカイブはそのホストの`objects`ボリュームに置かれます。そこでバックアップするか、両方のホストが同じストアを見られるよう[S3のオブジェクトストレージ](/self-hosting/configuration#object-storage)に切り替えてください。コンピューター用のホストのnode-exporterをPrometheusの設定に追加すると、そのホストのメモリのアラートも受け取れます。

## Kubernetes

Helmチャートは今後のリリースで提供予定です。現在、セルフホストのサーバーはDocker Composeで動きます。

## 使われていないアカウント

**Admin → Overview → Inactive accounts**では、未使用アカウントのルールの各段階を**Off**、**Report**、**On**のいずれかに設定します。既定はすべて**Off**です。**Report**は、何が起きるかを数えるだけです。**On**は、**Email everyone about the rule**を押してから14日後に実行されます。このジョブは毎日04:05（UTC）に動きます。毎日のコンピューターのアーカイブの整理では、書きかけのアップロードと参照されていないアーカイブも削除されます。ストアの半分以上を削除することになる場合は実行しません。ルールについては[使われていないアカウント](/guide/privacy#inactive-accounts)をご覧ください。

## 関連ページ

- [セルフホスティング](/self-hosting/)
- [設定](/self-hosting/configuration)
- [コンピュータープロバイダー](/self-hosting/computers)
- [トラブルシューティング](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
