# Casamaに貢献する

Casamaはオープンソースで、バグ報告、ドキュメントの修正、テスト、機能追加のどれも歓迎します。このページでは、開発用マシンの準備、チェックの実行方法、変更が取り込まれるまでの流れを説明します。コードの見取り図は、先に[Casamaの構成](/develop/architecture)をお読みください。

- バグを見つけたら、再現手順を添えて[Issueを作成](https://github.com/casama-ai/casama/issues/new/choose)してください。
- 大きな変更を考えているなら、書き始める前に進め方をすり合わせられるよう、まず[ディスカッション](https://github.com/casama-ai/casama/discussions)を始めてください。
- セキュリティの問題を見つけたら、Issueは作成せず、[SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md)に従ってください。
- 小さなことから始めたいなら、[`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue)を探して、担当することを伝えてください。

## リポジトリの内容

アプリ（`client/`。Apple WatchとWear OSのアプリも含む）、ブラウザー拡張機能（`apps/extension`）、`computerd`、CLIとSDK（`dart/`、`packages/client`）、MCPサーバーとプラグインチェッカー、APIのスキーマ（`packages/contracts`）、安全ルール（`packages/safety`）、ボットのコンピューターのイメージとネットワークガード（`infra/`）、Casamaで開発するためのキット、そしてこのドキュメントといった、Casamaのオープンな部分は[`casama-ai/casama`](https://github.com/casama-ai/casama)にあります。すべてのフォルダーは[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)に載っています。

Casama Engine（Casama Cloudを支えるAPI、ワーカー、エージェント、データベース）はオープンソースではなく、リポジトリにも含まれていないため、それに対する変更をプルリクエストで送ることはできません。必要なことはIssueで教えてください。アプリとCLIはCasama Cloudに対して動きます。

## 必要なもの

| ツール    | バージョン                                  | 用途                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24以降（`.nvmrc`参照）               | TypeScriptのパッケージと拡張機能  |
| pnpm    | 12（`package.json`の`packageManager`）  | JavaScriptの依存関係                    |
| Dart    | 3（stable）                               | CLI、SDK、`computerd`              |
| Flutter | 3.50                                     | アプリ                                   |

macOSでは`brew install node pnpm`を実行してから、Flutterをインストールします。UbuntuとDebianでは`npm install -g pnpm@12`（または`corepack enable`）を実行してから、Flutterをインストールします。Linuxのデスクトップアプリを作るには、ビルド用のパッケージもインストールします。

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev`は任意です。ない場合、Linuxアプリからの画面共有にシステムの音声が入りません。

次に、リポジトリをクローンしてJavaScriptの依存関係をインストールします。

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## アプリを実行する

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

お好みで、`macos`の代わりに`-d linux`、`-d chrome`、iOSシミュレーター、Androidエミュレーターを使えます。アプリはほかに必要なものをすべてAPIから取得するので、設定はAPIアドレスだけです。Casamaのアカウントでサインインしてください。ストアの公式ビルドはStackwaresが作成しています。

### 地図カード

ボットがチャットに描く地図は、4つのソースのどれかからタイルを読み込みます。試す順番は、Google Map Tiles、MapTiler、HERE、OpenStreetMapです。キーのないソースはスキップされます。どれかが失敗すると（拒否、レート制限、オフライン）、そのアプリのセッションのそれ以降の地図はすべて次のソースに移ります。

キーはアプリのビルド時に、`--dart-define`か、`--dart-define-from-file`に渡すファイルで指定します。

| 設定 | ソース |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

キーがない場合、地図はOpenStreetMapの公開タイルを使います。Googleのキーには1日の割り当てを設定して、超過したトラフィックが課金ではなく拒否になり、次のソースに移るようにしてください。HEREにはアラートはありますが支出の上限がないので、利用状況を監視しない限りキーは空のままにしておいてください。

## CLIを実行する

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

すべてのコマンドは[CLI](/develop/cli)をご覧ください。

## ドキュメントサイトを起動する

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## チェックを実行する

プッシュする前に、変更に関係するものを実行してください。リポジトリのCIは、すべてのプルリクエストでこれらをすべて実行します。

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

1つのパッケージには、その名前を使います：`pnpm --filter @casama/safety test`。アプリのテストファイル1つなら：`(cd client && flutter test test/<file>_test.dart)`。

- **実際のモデルやCasama Cloudを呼び出すテストはありません。** アプリのテストは偽のバックエンドに対して実行され、CLIのエンドツーエンドテストは`CASAMA_E2E_API`がサーバーを指していない限りスキップされます。
- **Windowsでは、最初の`flutter test`に数分かかります。** Flutterのネイティブビルドフック（sqlite3、flutter_soloud、cnativeapiなど）は`PATH`が変わるたびに再ビルドされるので、PowerShell、Git Bash、別のターミナルを切り替えると、一度に約2.5分かかります。さらに最初のコンパイルでは、Windows Defenderがパッケージのキャッシュをスキャンする間、2〜3分「loading」のまま止まります。その後は、テストファイル1つで約15秒です。速くするには、1種類のシェルからテストを実行し、チェックアウト、`%LOCALAPPDATA%\Pub\Cache`、Flutter SDKをDefenderの除外対象に追加する（管理者権限が必要）か、Dev Driveに置きます。
- **WindowsでのAndroidビルド：** JDK、SDK、エミュレーター、リリース用のツールは、[WindowsでのAndroidビルド](./android-windows.md)のとおりに設定します。

## すべての変更に共通するルール

1. **オープンなフォルダーだけを変更します。** `LICENSING.md`に載っているフォルダーを変更してください。ルートの`package.json`、`pnpm-workspace.yaml`、`pnpm-lock.yaml`などのルートの設定ファイルは同期で書き出されます。変更にそれらの修正が必要な場合は、プルリクエストでそう伝えてください。
2. **コントラクトが先です。** ルートとスキーマは`packages/contracts`で変更し、`pnpm gen`を実行して、書き出されたものをコミットします。生成されたDartクライアント（`dart/casama_api`）を手で編集しないでください。
3. コード、ログ、フィクスチャ、テストの出力に**シークレットを含めない**でください。
4. **変更にはテストを付けます。** テストが失敗したら、テストをスキップせずに原因を直してください。
5. **アプリ内のテキスト**は`client/lib/l10n/app_en.arb`に入れます。
6. **新しい依存関係**は、互換性のある最新バージョンで、フォルダーのライセンスとも両立するものにします。アップグレードは別のコミットにします。
7. **ドキュメントは、説明している動作と一緒に変更します。** ユーザー向けのドキュメントは`docs-site/`にあります。
8. **フォーマットは触ったものだけ。** 変更したTypeScriptには`npx biome check --write <files>`を、作成したDartファイルには`dart format <files>`を実行します。既存のアプリのコードは`dart format`の行幅に合っていないので、既存のDartファイルは手で編集してください。フォルダー全体を再フォーマットしないでください。

## 変更を送る

1. リポジトリをフォークし、`main`からブランチを作ります。
2. テスト付きで、小さくまとまったコミットにして変更します。
3. すべてのコミットにサインオフします。

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   これにより、[Developer Certificate of Origin](https://developercertificate.org/)を証明する`Signed-off-by`の行が追加されます。自分がその変更を書いた、または提出する権利があることの証明です。
4. `casama-ai/casama`でプルリクエストを作成し、テンプレートに沿って、何をなぜ変えたか、どうテストしたかを書きます。
5. 最初のプルリクエストに「I have read the Casama CLA (CLA.md) and I agree to it.」とコメントして、1回限りの[コントリビューターライセンス契約](https://github.com/casama-ai/casama/blob/main/CLA.md)に署名します。

メンテナーがレビューします。通常は数日以内です。小さなプルリクエストほど早くレビューされます。

**取り込まれるときの流れ：** 公開リポジトリはCasamaの非公開リポジトリのコピーで、同期コミットごとに更新されます。メンテナーがあなたのプルリクエストを、あなたを共同作成者として非公開リポジトリにコピーし、そこで全チェックを実行します。その後、変更は次の同期コミットで反映され、そのコミットへのリンクを添えてプルリクエストを閉じます。そのため、プルリクエストはマージ済みではなくクローズ済みと表示されますが、変更とあなたのクレジットはリポジトリに入ります。

## ライセンス

アプリ、`computerd`、安全ルール（ボットが先に確認すべき場合、Webサイトで絶対にしてはいけないこと、ワークスペースで誰が何をできるか、おやすみ時間、シークレットの隠し方に関するルール）、ボットのコンピューターのイメージ、ネットワークガードはAGPL-3.0です。SDK、CLI、MCPサーバー、プラグインキット、サンプル、このドキュメントはApache-2.0なので、Casamaで作ったものにはどんなライセンスでも使えます。Casama CloudはCasama Engineで動いており、これはオープンソースではありません。あなたの貢献は、変更したフォルダーのライセンスで公開され、すべての貢献には1回限りの[コントリビューターライセンス契約](https://github.com/casama-ai/casama/blob/main/CLA.md)が必要です。詳しくは[LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md)に、フォークでのCasamaの名前の扱いは[TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md)にあります。
