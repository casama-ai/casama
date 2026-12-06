# Dart SDK

`casama_sdk`は、Casama用のDartとFlutterのライブラリです。[HTTP API](/develop/api)全体に対応した型付きのクライアント、トークンの自動更新付きのサインイン、そしてボットの実行をリアルタイムでストリーミングし、接続が切れても復旧する`watchRun`を提供します。[CLI](/develop/cli)はこのライブラリで作られています。

型付きのクライアントは、APIのOpenAPIドキュメントから生成される別のパッケージ`casama_api`にあります。`casama_sdk`はそれを再エクスポートしているので、1つのimportですべて使えます。

## インストール

```yaml
# pubspec.yaml
dependencies:
  casama_sdk: ^0.2.0
```

```sh
dart pub get
```

Dart 3.13以降が必要です。SDKのバージョンは、サーバーの`api_version`（`GET /v1/config`から取得）にそろえてください。クライアントは、そのバージョンのサーバーのルートから生成されています。

::: details 代わりにリポジトリのクローンを使う
未リリースの変更に対してビルドするには、サンプルアプリと同じように、`dependency_overrides`で両方のパッケージをクローンに向けます。

```yaml
dependency_overrides:
  casama_sdk:
    path: ../casama/dart/casama_sdk
  casama_api:
    path: ../casama/dart/casama_api
```
:::

## 接続してサインインする

```dart
import 'package:casama_sdk/casama_sdk.dart';

Future<void> main() async {
  final casama = await CasamaClient.connect('https://casama.example.com');
  await casama.signIn('ana@example.com', 'correct-horse-battery');
  final me = (await casama.workspaces.getMe()).data!;
  print('Signed in as ${me.email}');
}
```

`CasamaClient.connect`は、サーバーの[公開設定](/develop/api#public-configuration)（`casama.config`）を読み込みます。そこにサインインする場所が書かれています。その後、すべてのAPI呼び出しにアクセストークンが付き、クライアントは期限切れの1分前にトークンを更新します。

| メンバー | できること |
| --- | --- |
| `CasamaClient.connect(url, {sessions, config})` | サーバーに接続します。すでに`config`を持っている場合は、渡すとリクエストを1回省けます。 |
| `signIn(email, password)` | メールアドレスとパスワードでサインインし、`AuthSession`を返します |
| `signUp(email, password)` | アカウントを作成します。サーバーが先に確認メールを送る場合は`null`を返します。サーバーが求める場合は、サインアップの証明を付けます。 |
| `signOut()` | セッションを削除します |
| `currentSession()` | セッション（期限切れが近ければ更新済み）、または`null` |
| `config` | サーバーの`PublicConfig`：`productName`、`apiVersion`、`defaultModels`、`billingEnabled`など |
| `auth` | 下位レベルの`AuthClient`：マジックリンクのコード（`sendMagicLink`、`verifyEmailOtp`）、2段階サインイン（`verifiedTotpFactors`、`verifyTotp`）、`refresh` |
| `api` | 生成された`CasamaApi`と、生のリクエスト用の`api.dio` |

### セッションを保持する

デフォルトではセッションはメモリ上にあるので、プログラムは起動するたびにサインインします。保持するには`SessionStore`を渡します。

```dart
class FileStore implements SessionStore {
  FileStore(this.file);
  final File file;

  @override
  Future<AuthSession?> load() async => file.existsSync()
      ? AuthSession.fromAuthResponse(jsonDecode(file.readAsStringSync()))
      : null;

  @override
  Future<void> save(AuthSession s) async => file.writeAsStringSync(jsonEncode(s.toJson()));

  @override
  Future<void> clear() async {
    if (file.existsSync()) file.deleteSync();
  }
}

final casama = await CasamaClient.connect(url, sessions: FileStore(File('session.json')));
```

SDKには、`MemorySessionStore`（デフォルト）と、別の認証ライブラリからセッションを読み込む`CallbackSessionStore`もあります。すでに`supabase_flutter`を使っているFlutterアプリは、この方法でセッションを渡し、更新をそのライブラリに任せられます。

## ワークスペースとボット

クライアントには、APIの分野ごとに、リファレンスのタグにちなんだ名前のプロパティがあります：`workspaces`、`bots`、`chat`、`runs`、`credentials`、`approvals`、`memory`、`routines`、`skills`、`projects`、`files`、`computers`、`integrations`、`usage`、`billing`、`privacy`など。いくつかはタグと名前が違います：`signInCodes`（`auth`タグ、スキャンしてサインインするためのコード）、`casamaLink`（`casama-link`）、`imports`（`import`）、`localComputer`（`local computer`）。`webhooks`や`gallery`など、プロパティのない分野は生成されたクライアントにあります：`casama.api.getWebhooksApi()`。

各メソッドはDioの`Response`を返し、解析された本文は`.data`にあります。

```dart
final orgs = (await casama.workspaces.listOrgs()).data!.items;
final org = orgs.firstWhere((o) => o.slug == 'acme');

final bots = (await casama.bots.listBots(orgId: org.id)).data!.items;
for (final b in bots) {
  print('${b.name}: ${b.status.value}');
}
```

モデルのキーを使ってボットを作成します。

```dart
final key = (await casama.credentials.createCredential(
  createCredentialRequest: CreateCredentialRequest(
    orgId: org.id,
    provider: ProviderId.openrouter,
    label: 'Main',
    apiKey: openRouterKey,
  ),
)).data!;

final bot = (await casama.bots.createBot(
  createBotRequest: CreateBotRequest(
    orgId: org.id,
    name: 'Invoicer',
    personaMd: 'You chase unpaid invoices politely.',
    modelPolicy: ModelPolicy(
      primary: ModelChoice(
        credentialId: key.id,
        model: casama.config.defaultModels['openrouter']!,
      ),
    ),
  ),
)).data!;
```

## メッセージを送って実行をストリーミングする

```dart
final conversation = (await casama.chat.createConversation(
  createConversationRequest: CreateConversationRequest(botId: bot.id),
)).data!;

final sent = (await casama.chat.sendMessage(
  id: conversation.id,
  sendMessageRequest: SendMessageRequest(text: 'Which invoices are overdue?'),
)).data!;

await for (final e in watchRun(casama, sent.runId)) {
  switch (e) {
    case MessageDeltaItem(:final event):
      stdout.write(event.payload.text);
    case ToolStartedItem(:final event):
      print('\n[tool] ${event.payload.tool}');
    case RunFailedItem(:final event):
      print('\nFailed: ${event.payload.message} (${event.payload.errorCode})');
    case RunCompletedItem():
      print('');
    default:
      break;
  }
}
```

### `watchRun`

```dart
Stream<RunEventItem> watchRun(CasamaClient client, String runId, {int afterSeq = 0, int maxRetries = 8})
```

- **まず追いつきます。** `afterSeq`より後のイベントを要求するので、すでに起きたことをすべて受け取ってから、ライブのイベントを受け取ります。
- **順番どおり、1回ずつ。** イベントは`seq`の順に厳密に届き、重複は取り除かれます。
- **再接続します。** 接続が切れると、バックオフ（250ミリ秒から倍々に、最大8秒）で再接続し、最後に渡したイベントの後から再開します。`maxRetries`回続けて失敗すると、ストリームはエラーで終わります。クライアントエラー（408と429を除く4xx）では、すぐに終わります。
- **実行とともに終わります。** ストリームは、`run.completed`、`run.failed`、`run.cancelled`のあとに閉じます。

あとで監視を再開するには（プログラムの再起動後など）、最後に処理した`seq`を`afterSeq`として渡します。

### 実行イベントの種類

各イベントは`RunEventItem`です。イベントの種類ごとにサブクラスを持つsealedクラスなので、`switch`ですべて処理したかを確認できます。どの項目にも`seq`、`type`、`runId`、生の`envelope`があり、既知の種類なら、`payload`にフィールドを持つ型付きの`event`もあります。

| クラス | イベントの種類 |
| --- | --- |
| `RunStartedItem` | `run.started` |
| `MessageDeltaItem`, `MessageCompletedItem` | `message.delta`, `message.completed` |
| `ToolStartedItem`, `ToolOutputItem`, `ToolCompletedItem`, `ToolFailedItem` | `tool.*` |
| `ApprovalRequestedItem`, `ApprovalResolvedItem` | `approval.*` |
| `UsageItem` | `usage` |
| `NoticeItem` | `notice` |
| `RunCompletedItem`, `RunFailedItem`, `RunCancelledItem` | `run.completed`, `run.failed`, `run.cancelled` |
| `UnknownRunEventItem` | このバージョンのSDKが知らない種類 |

ほかの種類にもクラスがあります（`SecretRequestedItem`、`SubrunStartedItem`、`MemoryWrittenItem`、`SkillLoadedItem`、`ModelFallbackItem`、`CheckpointCreatedItem`、`TakeoverRequestedItem`、`UiShownItem`など）。新しいサーバーは、古いSDKが知らない種類を送ることがありますが、アプリを壊すことはなく、`UnknownRunEventItem`として届きます。各種類については[HTTP APIのページ](/develop/api#event-types)で説明しています。

### 独自のイベントソース

`RunEventBuffer`は、`watchRun`の裏にある並べ替えのロジックです。どのソース（Realtimeのサブスクリプション、`GET /v1/runs/{id}/events`のページ）からのイベントでも渡せば、重複を取り除いて`seq`の順に出力します。`addAll`は、追いつくためのイベントのページなどのリストを受け取ります。`hasGap`は、イベントが欠けていて、その部分を取得すべきときに知らせます。

```dart
final buffer = RunEventBuffer(lastSeq: 0);
for (final e in buffer.add(incoming)) {
  render(e);
}
```

## 承認

ボットがステップに人の承認を必要とすると、`ApprovalRequestedItem`が届きます。承認または拒否すると、実行は続きます。

```dart
await for (final e in watchRun(casama, runId)) {
  if (e is ApprovalRequestedItem) {
    final p = e.event.payload;
    final ok = await askUser('Allow ${p.tool} (${p.risk.value} risk)?');
    await casama.approvals.decideApproval(
      id: p.approvalId,
      approvalDecisionRequest: ApprovalDecisionRequest(
        decision: ok
            ? ApprovalDecisionRequestDecisionEnum.approved
            : ApprovalDecisionRequestDecisionEnum.denied,
      ),
    );
  }
}
```

`alwaysAllow: true`を設定すると、そのボットのそのツールについては今後確認しなくなります。拒否するとそのステップだけが失敗します。`casama.approvals.listApprovals(orgId: org.id, status: 'pending')`で、待っているものをすべて一覧表示します。[自律性と承認](/guide/autonomy)をご覧ください。

## 実行をキャンセルする

```dart
await casama.runs.cancelRun(id: runId);
```

実行は約2秒以内に止まり、`watchRun`は`RunCancelledItem`で終わります。

## エラー

API呼び出しはDioの`DioException`を投げます。`problemOf`はそれを、安定した`code`を持つAPIの[問題詳細](/develop/api#errors)に変換します。

```dart
try {
  await casama.runs.cancelRun(id: runId);
} on DioException catch (e) {
  final problem = problemOf(e);
  if (problem?.code == 'run_finished') {
    print('Already done.');
  } else if (problem != null) {
    print('${problem.code}: ${problem.detail ?? problem.title}');
    for (final field in problem.errors ?? const []) {
      print('  ${field.path}: ${field.message}');
    }
  } else {
    rethrow; // a network error, not an API answer
  }
}
```

サインインの失敗は、認証サーバーの`message`と`statusCode`を持つ`AuthException`を投げます。

## そのほかのヘルパー

| メソッド | できること |
| --- | --- |
| `uploadComputerFile(computerId, path, bytes)` | ボットのコンピューターにファイルをアップロードします |
| `downloadComputerFile(computerId, path)` | ファイルをバイト列としてダウンロードします |
| `terminalEndpoint(computerId, {cols, rows})` | 対話型ターミナル用のWebSocketのURLとヘッダー |
| `transcribe(botId, audio, {mime, language})` | ワークスペースの音声認識のキーを使って、録音をテキストにします |

サイトとドメイン（D-329）も、ほかと同じく生成されたAPIです：`client.sites`（`listSites`、`checkSiteAddress`、`publishSite`、`unpublishSite`）と`client.domains`（`listDomains`、`connectDomain`、`getDomain`、`checkDomain`、`updateDomain`、`deleteDomain`、`searchDomains`、購入したドメイン用の`listDomainRecords`、`addDomainRecord`、`renewDomain`など）。[サイトとドメイン](/guide/sites-and-domains)をご覧ください。

[パック](/develop/packs)は`client.packs`です：`previewPack`、`installPack`、`listPacks`、`getPackUpdate`、`updatePack`、`removePack`、`exportPack`、`sharePack`、`listGalleryPacks`。

次の2つのライブラリは`dart:io`が必要なので、別にimportする必要があり、Webでは動きません。

- `package:casama_sdk/chatgpt_sign_in.dart`には`signInWithChatGpt`があり、`casama credential chatgpt`と同じように、ブラウザーでChatGPTのプランを接続します。ループバックのポートでサインインの戻りを待ち、`timeout`（デフォルトは10分）が過ぎるとあきらめます。トークンはサーバーに残ります。OpenAIは、その人がサーバーで初めてサインインしたときのコードを拒否する（サーバーは`chatgpt_sign_in_retry`を返します）ので、この関数は自分で2回目のサインインを始め、同じブラウザーのタブをOpenAIに一度だけ戻します。それ以外のエラーは、そのまま投げます。
- `package:casama_sdk/casama_link.dart`は、セルフホストのサーバー用のCasama Linkで、`casama selfhost remote`とデスクトップアプリが共有する部分です。Casama Cloudへの呼び出し用の`CasamaLinkClient`と、サーバーをリンクし、フォルダー内のスタックのリモートアクセスをオン・オフする`RemoteAccessSetup`があります。[スマートフォンでサーバーを使う](/self-hosting/remote-access)をご覧ください。

## サンプルアプリ

自分のアプリと同じように`casama_sdk`に依存する小さな外部プログラムで、サインアップ（またはサインイン）し、ワークスペースを作成し、OpenRouterのキーを追加し、ボットを作成し、メッセージを1つ送って、実行をストリーミングするのが[`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample)です。

```sh
cd examples/sdk_sample
dart pub get
dart run bin/sample.dart --api https://casama.example.com \
  --email ana@example.com --password correct-horse-battery \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--api`のデフォルトは`http://localhost:8787`で、自分のマシンで動いているサーバーです。`--model`でモデルを選びます。指定しない場合は、OpenRouterのキーに対するサーバーのデフォルトです。

パッケージには、`dart/casama_sdk/example/example.dart`に短い例もあります。既存の会話にメッセージを送り、返信を表示します。

## 関連ページ

- [HTTP API](/develop/api)：認証、エラー、イベントのプロトコル
- [APIリファレンス](/api/)：すべてのエンドポイント。クライアントのメソッドと1対1で対応します
- [CLI](/develop/cli)：このSDKで作られています
- [自律性と承認](/guide/autonomy)
