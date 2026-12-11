# セルフホスト

CasamaはCasama Cloudのほか、自分のコンピューターやサーバーでも動かせます。セルフホストでは、Dockerを入れたコンピューター1台でスタック全体が動きます。Supabase（Postgres、Auth、REST、Realtime）、CasamaのAPIとワーカー、ボットのコンピューター用のサンドボックススーパーバイザーと送信プロキシ、ライブ表示用のTURNリレー、HTTPS用のCaddyです。モデルのキーは自分で用意するか、自分で動かすモデルを使います。

## PersonalとBusiness

| | Personal | Business |
| --- | --- | --- |
| **対象** | 1名・個人利用。仕事や事業での利用は対象外 | 仕事・企業 |
| **価格** | 無料 | アクティブユーザー1名あたり月額$29（年払いは月額$24）。[お問い合わせください](mailto:partners@casama.ai) |
| **利用開始の方法** | Casamaアカウントでサインイン | ビジネスキー。30日間のトライアルキーは[casama.ai/self-hosted](https://casama.ai/self-hosted)で申し込めます |
| **人数** | メンバー1名 | ライセンスのシート数までのアクティブユーザー |
| **ボット** | コンピューターが動かせる数まで | コンピューターが動かせる数まで |
| **モデル** | 自分のプロバイダーのキーとOpenAI互換のエンドポイント（ローカルのものを含む）を無料で。またはCloudの任意のプランで[Casama Cloudのモデル](/self-hosting/casama-link-cloud) | 自分のプロバイダーのキーとOpenAI互換のエンドポイントを無料で。またはCloudの任意のプランで[Casama Cloudのモデル](/self-hosting/casama-link-cloud) |
| **ワークスペースの共有、SSO、監査ログのエクスポート** | なし | Business。SSOと監査の転送は年間ライセンスに含まれます |

Personalライセンスには、スマートフォン用の[Casama Link](/self-hosting/remote-access)アドレスが含まれます。ライセンスはオンラインで自動更新されます。期限が切れても、データは引き続きあなたのもので、閲覧とエクスポートができます。[ライセンス](/self-hosting/licenses)をご覧ください。

## オープンな部分とクローズドな部分

Casamaのアプリ、`computerd`、SDK、CLI、MCPサーバーはオープンソース（AGPL-3.0とApache-2.0）で、ボットに何を許すかを決めるもの、つまり安全ルール、ボットのコンピューター、そのネットワークガードもすべてオープンソースです。Casama CloudはCasama Engineで動いており、これはオープンソースではありません。

エンジンを自分で動かすには、ライセンスのもとで署名済みのコンテナイメージとしてインストールします。イメージの取得にレジストリへのログインは不要です。コンピューターのイメージや送信プロキシなど、オープンな部分は公開ソースからビルドされます。[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)をご覧ください。

## インストール方法は2つ

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[自分のコンピューターに](/self-hosting/desktop)：**casama.aiからダウンロードしたMacアプリ、またはWindowsかLinuxのデスクトップアプリでワンクリック。
- **[サーバーに](/self-hosting/server)：**GitHubのセルフホストリリースを、`install.sh`または`casama selfhost install`でインストールします。

続いて、[アップデートとロールバック](/self-hosting/updates)、[Casamaに送られるもの](/self-hosting/what-goes-home)、[設定](/self-hosting/configuration)、[運用](/self-hosting/operations)をご覧ください。

## 利用できるもの

インストールすると、Docker Composeで次のサービスが起動します（プロジェクト名は`casama-selfhost`なので、同じコンピューター上の別のCasamaスタックとぶつかることはありません）：

| サービス         | 役割                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一の公開アドレスです。TLS証明書を自動で取得し、リクエストをAPI、Supabase、Webアプリに振り分けます。 |
| `api`           | CasamaのAPI（スタック内ではポート8787）と、ポート8790のページ配信です。                                         |
| `worker`        | ボットを実行します：チャット、ルーティン、メモリー、接続、スケジュールされたジョブ。                                          |
| `db`            | Supabase Postgres 17。暗号化されたシークレットをSupabase Vaultに保存するなど、すべてのデータを保持します。                         |
| `auth`          | Supabase Auth（アカウント、サインイン、2段階サインイン、SAML SSO）。                                               |
| `rest`          | PostgREST。アプリがデータの読み取りに使います。                                                                       |
| `realtime`      | Supabase Realtime。チャットと実行の更新をアプリにストリーミングします。                                           |
| `kong`          | Auth、REST、Realtimeの手前にあるSupabaseのゲートウェイです。                                                    |
| `migrate`       | 起動のたびに1回だけ実行されます。AuthとRealtimeを待ってから、Casamaのデータベースマイグレーションを適用します。             |
| `supervisor`    | ボットのコンピューターを作成し、スリープさせ、起こします。Dockerソケットにアクセスできる唯一のサービスです。                   |
| `egress`        | コンピューターからインターネットへの唯一の経路です。プライベートアドレス、ループバックアドレス、クラウドのメタデータアドレスをブロックします。        |
| `turn`          | デスクトップのコンピューターをライブ表示するためのcoturnリレーです。                                                           |

オプションのComposeプロファイルで、さらに追加できます：

| プロファイル      | サービス                                   | オンにするには                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter、Grafana      | インストーラーのオプション`--monitoring`                |
| `search`     | SearXNG。ボット向けの無料Web検索          | インストーラーのオプション`--search`                            |
| `backup`     | 毎日のオフサイトバックアップ                     | インストーラーのオプション`--backups`                           |
| `link`       | `connector`：Casama Linkのトンネル。ドメイン不要の公開アドレスです | `casama selfhost remote on`。[スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)をご覧ください |
| `pdf`        | Gotenberg。ページの**PDFをエクスポート**に使います     | [ページのPDF](/self-hosting/configuration#page-pdfs)をご覧ください |
| `s3`         | SeaweedFS。S3互換のオブジェクトストレージ    | [オブジェクトストレージ](/self-hosting/configuration#object-storage)をご覧ください |

リクエストの流れ：

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

ボットのコンピューターは、`casama-c-<id>`という名前のDockerコンテナです。rootではないユーザーで動き、ルートファイルシステムは読み取り専用で、Linuxケーパビリティはなく、CPU・メモリー・プロセスに上限があり、外へ出る唯一の道が送信プロキシであるプライベートネットワークに置かれます。詳細や、E2B、Daytona、Kubernetesなどでコンピューターを動かす方法は、[コンピュータープロバイダー](/self-hosting/computers)をご覧ください。

## 関連ページ

- [自分のコンピューターにインストールする](/self-hosting/desktop)
- [サーバーにインストールする](/self-hosting/server)
- [ライセンス](/self-hosting/licenses)
- [アップデートとロールバック](/self-hosting/updates)
- [Casamaに送られるもの](/self-hosting/what-goes-home)
- [設定](/self-hosting/configuration)
- [運用](/self-hosting/operations)
- [コンピュータープロバイダー](/self-hosting/computers)
- [スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)
- [Casama Cloudのモデル、コンピューター、クレジット](/self-hosting/casama-link-cloud)
- [Casama Cloudへの移行](/self-hosting/move-to-cloud)
- [トラブルシューティング](/self-hosting/troubleshooting)
- [クイックスタート](/quick-start)
- [CLI](/develop/cli)
- [DockerでセルフホストするAIボットをステップごとに解説](https://casama.ai/learn/how-to-self-host-an-ai-agent)（casama.ai）
