# クイックスタート

サインインして、最初のボットにタスクを任せましょう。所要時間は約15分です。

CasamaはCasama Cloudで、または自分のコンピューターやサーバーで動きます。ほとんどの人はCasama Cloudから始めます。

[Casama Cloud](https://casama.ai/download) はアプリか[app.casama.ai](https://app.casama.ai)で入手できます。入手したら[ステップ5](#_5-meet-your-first-bot)に進んでください。何もインストールせずに始めることもできます。Telegramで[@casama_ai_bot](https://t.me/casama_ai_bot)にメッセージを送るか、**get@casama.app**にメールするか、[Messenger](https://m.me/1539129842611601)でCasamaにメッセージを送ってください。[チャットアプリ](/guide/chat-apps)をご覧ください。

<ReelEmbed id="k4" />

## 1. または自分のサーバーを動かす

1人の個人利用は無料です。ビジネス利用には[ライセンス](/self-hosting/licenses)が必要です。次のいずれかを選びます：

- **自分のコンピューターで：**casama.aiから入手したMacアプリ、またはWindowsやLinuxのアプリで、サインイン画面の**このMacで実行**（**このコンピューターで実行**）を選びます。[コンピューターにインストールする](/self-hosting/desktop)をご覧ください。セットアップでステップ2から4までが完了します。
- **サーバーで：**`casama selfhost install --domain casama.example.com`（または`--local`）を実行します。[サーバーにインストールする](/self-hosting/server)をご覧ください。

## 2. クライアントをインストールする

- **アプリ**：iOS、iPadOS、Android、macOS、Windows、Linux、Web。Macでは、ボットにMacを使わせたい場合やMacでサーバーを動かしたい場合は、Mac App Storeではなく[casama.ai/download](https://casama.ai/download)からアプリを入手してください。[どちらのMacアプリを入手するか](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store)をご覧ください。
- **CLI**：`brew install stackwares/tap/casama`を実行するか、[リリースページ](https://github.com/casama-ai/casama-releases/releases)からバイナリをダウンロードします。[CLI](/develop/cli)をご覧ください。

## 3. サーバーにサインインする

**アプリで：**

1. **始めましょう**をタップします。
2. **その他のオプション**をタップし、次に現在のサーバーを示すボタン（**サーバー：**のあとにアドレス）をタップします。サーバーのアドレス（例：`https://casama.example.com`、または`--local`が表示したアドレス）を入力し、**接続**をタップします。
3. **メールで続ける** → **パスワードを使う** → **初めてですか？アカウントを作成**の順にタップし、メールアドレスとパスワードを入力します。

サーバーで最初に作られたアカウントが、そのサーバーのオーナーになります。

::: info メールのリンク、Google、Apple
メールで届くリンクでサインインするには、サーバーがメールを送れる必要があります。GoogleとAppleでのサインインには、サーバーでの設定が必要です。新しいサーバーにはどちらもないので、まずはパスワードで始めてください。[設定](/self-hosting/configuration)をご覧ください。
:::

**CLIで：**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. モデルを追加する

ボットにはモデルが必要です。Casama Cloudでは最初から用意されています。自分のサーバーでは、**設定** → **モデルキー**を開き、次のいずれかを選びます：

- すでに料金を払っているChatGPTのプランを使うには、**ChatGPTで続ける**。デスクトップアプリか、CLIの`casama credential chatgpt`が必要です。
- OpenRouter、OpenAI、Anthropic、Google、xAIには**キーを追加**。
- Ollama、LM Studio、vLLMで提供するローカルモデルには、**キーを追加** → **OpenAI互換サーバー**。サーバーから到達できるアドレスを使ってください。セルフホストのサーバーでは、`localhost`ではなくモデルを動かすマシンのネットワークアドレスで、`OUTBOUND_ALLOW_CIDRS`で許可したものです（[設定](/self-hosting/configuration)を参照）。ローカルモデルの呼び出しは無料です。

CLIで：

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. 最初のボットに会う

初めてサインインすると、アプリが**ボットに何と呼んでほしいですか？**と尋ね、あなたの名前をつけたワークスペースと、Casamaという名前の個人用ボットを作り、そのチャットを開きます。これがボットの**一般**の会話で、ちょっとした質問、ブリーフィング、ボットからの提案はここに届きます。チャットは空の状態で始まり、**アプリを接続**のタイルと、タップできるいくつかのおすすめリクエストが表示されます。自分で設定したい場合は、ワークスペースの作成中に**手動で設定**を選んでください。

最初のボットでは声かけがオンになっています。毎朝ブリーフィングを送り、日中は手伝えそうなことを探して、受け入れるか却下するかを選べる提案として届けます。[ルーティンとトリガー](/guide/routines#check-ins)をご覧ください。

CLIで：

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. 実際の仕事を任せる

コンピューターが必要なタスクを試してみましょう：

> GitHubでスター数の多いRustのWebフレームワーク上位5つを探し、最新リリースを比較して、表を`frameworks.md`に保存して。

ボットのコンピューターを開くと、作業の様子を見られます。危険なことをしようとすると、チャットと通知に承認の依頼が表示されます。上の表、レポート、画像、サイトなど、ボットが作ったものは[ライブラリ](/guide/library)に保管されます。

::: tip うまく動いていますか？
Casamaはオープンソースです。役に立ったら、[GitHubでスター](https://github.com/casama-ai/casama)を付けていただけると、ほかの人にも見つけてもらいやすくなります。
:::

## 次のステップ

- ツールを接続する：[アプリと接続](/guide/connections)
- スケジュールで動かす：[ルーティンとトリガー](/guide/routines)
- 自分で行ってよいことを決める：[自律性と承認](/guide/autonomy)
- チームを招待する：[ワークスペースとチーム](/guide/workspaces)
- Slack、Teams、Telegramなどから使う：[チャットアプリ](/guide/chat-apps)
- コーディングツールから使う：[AIアプリを接続する](/guide/mcp)
