# セルフホスティング

::: info 次のリリースから利用可能
セルフホスティングは次のリリースで復活します。リリースされるまで、これらのページにあるダウンロード、コマンド、アプリのボタンはまだ使えません。
:::

Casamaは、Casama Cloudでも、自分のコンピューターやサーバーでも動きます。セルフホストの場合、Dockerが入ったマシン1台でスタック全体が動きます。Supabase（Postgres、Auth、REST、Realtime）、CasamaのAPIとワーカー、ボットのコンピューター用のサンドボックスのスーパーバイザーとエグレスプロキシ、ライブビュー用のTURNリレー、HTTPS用のCaddyです。モデルは、自分のモデルキーか、自分で動かすモデルを用意します。

## 個人とビジネス

| | 個人 | ビジネス |
| --- | --- | --- |
| **対象** | 1人の個人利用。仕事やビジネスには使えません | 仕事と企業 |
| **価格** | 無料 | アクティブユーザー1人あたり月$29、年払いなら月$24。[お問い合わせ](mailto:partners@casama.ai) |
| **入手方法** | Casamaアカウントでサインイン | ビジネスキー。30日間のトライアルキーは[casama.ai/self-hosted](https://casama.ai/self-hosted)から入手できます |
| **人数** | メンバー1人 | ライセンスのシート数までのアクティブユーザー |
| **ボット** | マシンが動かせるだけ | マシンが動かせるだけ |
| **モデル** | 自分のプロバイダーのキーとOpenAI互換のエンドポイント（ローカルのものを含む）を無料で。またはCloudの任意のプランで[Casama Cloudのモデル](/self-hosting/casama-link-cloud) | 自分のプロバイダーのキーとOpenAI互換のエンドポイントを無料で。またはCloudの任意のプランで[Casama Cloudのモデル](/self-hosting/casama-link-cloud) |
| **ワークスペースの共有、SSO、監査ログのエクスポート** | なし | ビジネスで利用可。SSOと監査ログの転送は年間ライセンスに含まれます |

個人ライセンスには、スマートフォン用の[Casama Link](/self-hosting/remote-access)アドレスが含まれます。ライセンスはオンラインで自動更新されます。期限が切れても、データは引き続きあなたのもので、読むこともエクスポートすることもできます。[ライセンス](/self-hosting/licenses)をご覧ください。

## オープンな部分とクローズドな部分

Casamaのアプリ、`computerd`、SDK、CLI、MCPサーバーはオープンソース（AGPL-3.0とApache-2.0）です。ボットに何を許すかを決める部分、つまり安全ルール、ボットのコンピューターとそのネットワークガードもオープンソースです。Casama Cloudは、オープンソースではないCasama Engineで動いています。

エンジンを自分で動かすには、ライセンスのもとで署名付きのコンテナイメージとしてインストールします。イメージの取得にレジストリへのログインは不要です。コンピューターイメージやエグレスプロキシなどのオープンな部分は、公開ソースからビルドされています。[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)をご覧ください。

## インストール方法は2つ

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[自分のコンピューターに](/self-hosting/desktop)：** casama.aiからダウンロードしたMacアプリ、またはWindowsやLinuxのデスクトップアプリでワンクリック。
- **[サーバーに](/self-hosting/server)：** GitHubのセルフホスト版リリースを、`install.sh`または`casama selfhost install`でインストール。

そのあとは、[アップデートとロールバック](/self-hosting/updates)、[Casamaに送られるもの](/self-hosting/what-goes-home)、[設定](/self-hosting/configuration)、[運用](/self-hosting/operations)をご覧ください。

## 含まれるもの

インストールすると、Docker Composeで次のサービスが起動します（プロジェクト名は`casama-selfhost`なので、同じマシン上のほかのCasamaスタックと衝突しません）。

| サービス         | 内容                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | 唯一の公開アドレス。TLS証明書を自動で取得し、リクエストをAPI、Supabase、Webアプリに振り分けます。 |
| `api`           | Casama API（スタック内のポート8787）と、ポート8790のPages。                                         |
| `worker`        | ボットを動かします。チャット、ルーティン、メモリー、接続、スケジュールされたジョブを処理します。                                          |
| `db`            | Supabase Postgres 17。Supabase Vault内の暗号化されたシークレットを含め、すべてのデータを保持します。                         |
| `auth`          | Supabase Auth（アカウント、サインイン、2段階認証、SAML SSO）。                                               |
| `rest`          | PostgREST。アプリが読み込みに使います。                                                                       |
| `realtime`      | Supabase Realtime。チャットと実行の更新をアプリにストリーミングします。                                           |
| `kong`          | Auth、REST、Realtimeの前に置かれるSupabaseのゲートウェイ。                                                    |
| `migrate`       | 起動のたびに1回実行されます。AuthとRealtimeを待ってから、Casamaのデータベースマイグレーションを適用します。             |
| `supervisor`    | ボットのコンピューターを作成し、スリープさせ、復帰させます。Dockerソケットにアクセスできる唯一のサービスです。                   |
| `egress`        | コンピューターからインターネットへの唯一の経路。プライベート、ループバック、クラウドのメタデータのアドレスをブロックします。        |
| `turn`          | デスクトップコンピューターのライブビュー用のcoturnリレー。                                                           |

オプションのComposeプロファイルで、さらにサービスを追加できます。

| プロファイル      | サービス                                   | オンにする方法                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus、node-exporter、Grafana      | インストーラーのオプション`--monitoring`                |
| `search`     | SearXNG（ボット用の無料Web検索）          | インストーラーのオプション`--search`                            |
| `backup`     | 毎日のオフサイトバックアップ                     | インストーラーのオプション`--backups`                           |
| `link`       | `connector`：Casama Linkのトンネル。ドメインなしで公開アドレスを持てます | `casama selfhost remote on`。[スマートフォンから自分のサーバーを使う](/self-hosting/remote-access)をご覧ください |
| `pdf`        | Gotenberg（ページの**PDFをエクスポート**用）     | [ページのPDF](/self-hosting/configuration#page-pdfs)をご覧ください |
| `s3`         | SeaweedFS（S3互換のオブジェクトストレージ）    | [オブジェクトストレージ](/self-hosting/configuration#object-storage)をご覧ください |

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

ボットのコンピューターは、`casama-c-<id>`という名前のDockerコンテナです。root以外のユーザーで動き、ルートファイルシステムは読み取り専用、Linuxのケーパビリティはなし、CPU・メモリ・プロセス数に上限があり、外へ出る唯一の経路がエグレスプロキシというプライベートネットワークを持ちます。詳細と、E2B、Daytona、Kubernetesなどでコンピューターを動かす方法は、[コンピュータープロバイダー](/self-hosting/computers)をご覧ください。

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
- [DockerでAIエージェントをセルフホストする手順](https://casama.ai/learn/how-to-self-host-an-ai-agent)（casama.ai）
