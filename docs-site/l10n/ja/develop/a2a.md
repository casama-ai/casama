# Agent-to-Agent（A2A）

[A2A](https://a2a-protocol.org)は、AIエージェント同士がタスクを受け渡すためのオープンなプロトコルです。Casamaは双方向に対応しています。

- **ボットを公開**して、外部のエージェント（他社のアシスタント、自前のエージェントフレームワーク、スクリプトなど）からタスクを受け取れるようにします。
- ボットから**外部のエージェントを呼び出し**ます。ほかのツールと同じように使えます。

Casamaは、A2Aバージョン1.0をJSON-RPCバインディングで実装しています。`/.well-known/agent-card.json`のエージェントカード、`SendMessage`、`GetTask`、`CancelTask`、`ListTasks`の各メソッド、テキストメッセージに対応しています。ストリーミングとプッシュ通知にはまだ対応しておらず、エージェントカードにもそのように記載されます。

## ボットを公開する

公開は、次の2つの手順で有効にするまでオフのままです。

1. **ワークスペースでA2Aをオンにします。** オーナーまたは管理者が、ワークスペース設定で**Agent-to-Agent（A2A）**をオンにするか、`PATCH /v1/orgs/{id}/settings`で`a2a_enabled`を設定します。あとでオフにすると、すべてのボットの公開が解除されます。
2. **ボットを公開します。** ボットを管理する人が、ボットの設定で**A2Aエージェントとして公開**をオンにするか、APIを呼び出します。

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   ワークスペースのスイッチがオフのまま公開しようとすると、409 `a2a_off`が返ります。`GET /v1/bots/{id}/a2a`でも同じ状態を確認できます。公開と公開解除は監査ログに記録されます。

### ワークスペースのAPIキーを作成する

呼び出し側は**ワークスペースのAPIキー**で認証します。[ホスト型MCPエンドポイント](/guide/mcp)と同じ`ksk_...`キーです。オーナーまたは管理者が、ワークスペース設定の**AIアプリを接続**で作成するか、APIで作成します。

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

レスポンスの`key`は一度しか表示されません。キーを取り消すには`DELETE /v1/orgs/{id}/mcp-keys/{key_id}`を使います。

キーは、そのワークスペースの中でだけ**作成した人として動作**します。そのため、このキーで送ったタスクは、その人からのメッセージと同じように実行されます。ボットの通常の承認、予算、アクションのルールが適用され、監査ログに記録され、その人が使えるボットだけが対象になります。キーを作成した人がワークスペースを離れると、キーは使えなくなります。

::: tip
キーは、呼び出し側に許可したい範囲に合ったアクセス権を持つアカウントで作成してください。また、呼び出し側ごとに別のキーを発行すれば、ほかに影響を与えずに1つだけ取り消せます。
:::

### エージェントカード

公開したボットのカードは公開情報（秘密の情報は含みません）なので、どのA2Aクライアントからでも見つけられます。

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

説明はボットの指示の冒頭部分（最大500文字）です。指示の最初の数行は、外部の読み手を意識して書いてください。公開されていないボットは404を返します。

## ボットにタスクを送る

すべての呼び出しは、`/a2a/{bot id}`へのJSON-RPC 2.0の`POST`で、キーをBearerトークンとして付けます。`A2A-Version`ヘッダーは省略できます。送る場合は`1`または`1.x`にしてください。

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- メッセージには`role: "ROLE_USER"`と、`text`を含むパートが1つ以上必要です。テキストのパートは連結され、ほかの種類のパートは無視されます。
- タスクは、キーの作成者が始めたボットとの会話の中で実行になります。そのため、ほかのチャットと同じようにアプリに表示されます。
- **デフォルトでは待機します。** 呼び出しは、ボットが終わるか承認が必要になるまで最大55秒待ちます。まだ作業中なら、その時点の状態のタスクが返るので、`GetTask`でポーリングしてください。すぐにタスクを受け取るには、`params`に`"configuration": {"returnImmediately": true}`を渡します。
- **続きのやり取り。** 次のメッセージにタスクの`contextId`（UUIDである必要があります）を付けて送ると、同じ会話を続けられ、ボットはそれまでの話を覚えています。または`taskId`を送ると、そのタスクの会話を続けられます。

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

結果はタスクです。状態が`TASK_STATE_COMPLETED`になると、回答が`answer`という名前のアーティファクトと、最後のステータスメッセージとして届きます。

| Casamaの実行ステータス | タスクの状態 |
| --- | --- |
| 待機中 | `TASK_STATE_SUBMITTED` |
| 実行中、承認待ち、人による操作の交代待ち | `TASK_STATE_WORKING` |
| 完了 | `TASK_STATE_COMPLETED` |
| 失敗 | `TASK_STATE_FAILED` |
| キャンセル済み | `TASK_STATE_CANCELED` |

ボットがオーナーによる手順の承認を待っている間、状態は`TASK_STATE_WORKING`のままで、ステータスメッセージは「Waiting for the bot's owner to approve a step.」になります。承認はA2Aではなく、Casamaの中で行います。

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

実行をキャンセルし、タスクを`TASK_STATE_CANCELED`として返します。すでに終わったタスクには、エラー`-32002`が返ります。

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

`{"tasks": [...], "nextPageToken": ""}`を返します。キーの作成者がこのボットに送ったタスクが新しい順に並び、1つの`contextId`のものだけに絞り込むこともできます。`pageSize`は1〜100（デフォルトは50）です。次のページはありません。

### エラー

エラーはJSON-RPCのエラーとして返ります。

| コード | HTTPステータス | 意味 |
| --- | --- | --- |
| `-32600` | 404 | そのIDの公開済みボットがありません |
| `-32600` | 401 | キーがない、取り消された、間違っている、または別のワークスペースのキー |
| `-32600` | 403 | キーの作成者はこのボットを使えません |
| `-32600` | 200 | 有効なJSON-RPCリクエストではありません |
| `-32700` | 200 | 本文がJSONではありません |
| `-32601` | 200 | 不明なメソッド |
| `-32602` | 200 | パラメーターが不正です（`ROLE_USER`やテキストのないメッセージなど） |
| `-32001` | 200 | タスクが見つかりません（または自分のタスクではありません） |
| `-32002` | 200 | タスクはすでに終わっていて、キャンセルできません |
| `-32009` | 200 | サポートされていない`A2A-Version` |
| `-32603` | 200 | サーバーで問題が発生しました |

## ボットから外部のエージェントを呼び出す

JSON-RPCインターフェースを備えたA2A 1.0のエージェントカードを公開しているエージェントなら、別のCasamaサーバー上のボットも含めて、どれでもボットのツールにできます。

**アプリで：** 種類が**AIエージェント（A2A）**の接続を追加し、エージェントのアドレスかエージェントカードのURL、必要ならアクセストークンを入力します。次に、その接続を使わせたいボットに接続を追加します。

**APIで：** `kind: "a2a"`でインテグレーションを作成し、ボットに追加します。

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| フィールド | 意味 |
| --- | --- |
| `name` | 英小文字、数字、`_`。先頭は英字で、最大40文字 |
| `config.url` | エージェントのアドレス（Casamaが`/.well-known/agent-card.json`を付け足します）、またはエージェントカードの完全なURL（末尾は`.json`） |
| `secret` | 省略可能。`Authorization: Bearer <secret>`として送られます。保管庫に保存され、返されることはありません。 |

インテグレーションを追加できるのはオーナーと管理者だけです。Casamaはすぐにエージェントカードを読み込んで、接続を確認します。

### ボットが使えるもの

`a2a.<name>.send`というツールが1つ追加されます。説明はエージェントカードの説明とスキルから作られ、入力は次のとおりです。

| 入力 | 意味 |
| --- | --- |
| `task` | やること。エージェントに必要な情報をすべて含めます（必須） |
| `context_id` | このエージェントとの以前の会話を続けます |
| `task_id` | 追加の入力を求めたタスクに答えます |

ツールはタスクを送り、終わるか、入力が必要になるか、10分たつまで1.5秒ごとに確認します。エージェントの回答（アーティファクト、または最後のステータスメッセージ）と、続きのやり取り用の`context_id`を返し、エージェントが追加の入力を必要としているとき、失敗したとき、断ったときはそのことを伝えます。

このツールは**中リスク**なので、デフォルトの自律性では、信頼できない内容を読んだあとなどに、ボットが使う前に確認を求めることがあります。ほかの接続のツールと同じように、リスクは変更できます。[自律性と承認](/guide/autonomy)をご覧ください。

### 2つのCasamaサーバーをつなぐ

あるサーバーのボットから、別のサーバーのボットを使えるようにするには：

1. 相手のサーバーでボットを公開し、ワークスペースのAPIキーを作成します。
2. 自分のサーバーで、公開されたボットのアドレス（`https://other.example.com/a2a/<bot id>`）と、アクセストークンとしてそのキーを指定して、A2Aの接続を追加します。

互いに信頼している2人なら、[リンクしたボット](/guide/bots-together#linked-bots)のほうが簡単です。それぞれがアプリで招待するか受けるだけで、公開もキーも要りません。リンクも内部ではA2Aを使いますが、ワークスペースのAPIキーではなくリンクごとのトークンを使うので、リンクしたボットは公開しているかどうかにかかわらず、同じ`/a2a/{bot id}`のアドレスで応答します。

## 制限

| 項目 | 上限 |
| --- | --- |
| `SendMessage`の待ち時間 | 55秒。その後は`GetTask`でポーリング |
| `ListTasks`のページサイズ | 100（デフォルトは50） |
| カードの説明 | 500文字 |
| 外部エージェントのツールの待ち時間 | 10分 |
| カードから作るツールの説明 | 1,024文字 |
| メッセージのパート | テキストのみ（入力・出力とも） |

## 関連ページ

- [ホスト型MCP](/guide/mcp)：同じキーで外部からボットを使う、もう1つの方法
- [接続](/guide/connections)：接続の追加とボットへの割り当て
- [自律性と承認](/guide/autonomy)
- [ボット同士の連携](/guide/bots-together)
- [HTTP API](/develop/api)
