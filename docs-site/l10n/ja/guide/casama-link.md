# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Linkは、自分で運用しているCasamaサーバーをCasama Cloudのワークスペースにつなぎます。以前はCasama Connectという名前で、その有料部分はCloud Connectと呼ばれていました。

2つの機能があり、どちらか一方でも両方でも使えます。

| 機能 | サーバーに加わるもの | 費用 | 始め方 |
| --- | --- | --- | --- |
| **リモートアクセス** | ドメインもポートの開放もなしでスマートフォンから届く`https://….casama.link` のアドレス、コードを読み取るだけのサインイン、App StoreとGoogle Playのアプリへの通知 | すべてのプランで無料。コンピューターから離れた場所でのライブ映像はPlus以上に含まれます。 | [スマートフォンでサーバーを使う](/self-hosting/remote-access) |
| **クラウドコンピューターとクレジット** | Casama Cloud上で動くボットのコンピューターと、Casama Cloudのクレジットで支払うモデルの呼び出し | クラウドのワークスペースに請求 | [クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud) |

Casama LinkにはCasama Cloudのアカウントが必要です。詳しくは[登録](/guide/getting-an-invite)をご覧ください。

どちらの場合も、ボット、チャット、メモリー、ファイルは自分のサーバーに残ります。Casama Cloudは、リンクしたサーバーの記録（名前、アドレス、最後に接続した時刻）を保持し、使う機能に必要なものだけを中継します。リモートアクセスなら通知、有料部分ならコンピューターへのコマンドとモデルの呼び出しです。

<ReelEmbed id="i2" />

## どちらが必要？

- **サーバーをMacやPCで動かしていて、スマートフォンから使いたい。**リモートアクセスです。`casama selfhost remote on`を実行するか、デスクトップアプリの**設定 → Casama Link**で**スマートフォンで使う**を選びます。
- **サーバーに独自のドメインはあるが、ストア版アプリに通知が届かない**。リモートアクセスの通知機能だけを使います：`casama selfhost remote link`。詳しくは[アドレスなしでリンクする](/self-hosting/remote-access#link-without-an-address)をご覧ください。
- **ボットのコンピューターをホストしたくない、モデルキーを管理したくない**。クラウドコンピューターとクレジットです。
- **サーバーのマシンではボットのコンピューターを動かせない**。クラウドコンピューターなら、ボットに動く場所ができます。詳しくは[クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud)をご覧ください。

## キー

リンクしたサーバーは、それぞれ`CASAMA_CLOUD_KEY`に1つのキー（`kcc_…`）を持ちます。キーでできることは、作り方によって異なります：

| 作成方法 | できること | クレジットの消費 |
| --- | --- | --- |
| リンク（`casama selfhost remote on`または`remote link`、またはデスクトップアプリ） | アドレスの保持、通知の送信 | なし |
| Casama Cloudの請求画面の**新しいCasama Linkキー** | クラウドコンピューター、モデルのクレジット | あり |
| API（`scopes`を指定した`POST /v1/orgs/{id}/link/keys`） | 4つの任意の組み合わせ | コンピューターかモデルを含む場合 |

ワークスペースのオーナーと管理者は、Casama Cloudの**設定 → 請求**の**サーバー別・Casama Linkサーバー・キー別の請求**で、リンクしたサーバーとキーを確認できます。キーを取り消すと、そのサーバーはすぐにキーを使えなくなり、アドレスがあれば削除されます。

## 関連項目

- [スマートフォンでサーバーを使う](/self-hosting/remote-access)
- [クラウドコンピューターとクレジット](/self-hosting/casama-link-cloud)
- [セルフホスト](/self-hosting/)
- [利用状況、予算、プラン](/guide/usage)
- [プライバシーとセキュリティ](/guide/privacy)
