# Chat-Apps

Mit Chat-Apps erreichen Menschen einen Bot über die Messaging-Tools, die sie schon nutzen: Telegram, E-Mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams und Discord. Der Bot antwortet im selben Verlauf, und jede Unterhaltung erscheint auch in der Casama-App. Linear und Jira funktionieren genauso: Weise dem Bot ein Issue zu, und er antwortet mit einem Kommentar (siehe [Einem Bot ein Linear- oder Jira-Issue geben](#give-a-bot-a-linear-or-jira-issue)).

## Der Telegram-Bot von Casama

Auf Casama Cloud brauchst du keinen eigenen Telegram-Bot. Casama betreibt einen für alle, und du verbindest ihn mit einem Tippen:

1. Öffne **Einstellungen** → **Chat-Apps** → **Telegram verbinden**, oder öffne einen Bot und dann **Bot-Profil** → **Erweitert** → **Chat-Apps** → **Telegram-Bot von Casama verwenden**.
2. Telegram öffnet sich. Drück auf **Starten**. Tu das in deinem eigenen Telegram-Konto: Der Link verbindet jedes Telegram, das ihn öffnet, mit dir.
3. Die App zeigt **Telegram ist verbunden**.

Oder starte in Telegram: Schick [@casama_ai_bot](https://t.me/casama_ai_bot) die E-Mail-Adresse deines Casama-Kontos. Casama schickt dieser Adresse einen Link per E-Mail; öffne ihn und tippe innerhalb von 15 Minuten auf **Verbinden**. Der Bot antwortet gleich, egal ob zu der Adresse ein Konto existiert oder nicht.

### Neu bei Casama?

Du kannst dich über Telegram registrieren. Die App brauchst du dafür nicht.

1. Schreib [@casama_ai_bot](https://t.me/casama_ai_bot) an und schick deine E-Mail-Adresse.
2. Der Bot sagt, dass er gerade einen Link an deine Adresse gemailt hat. Der Link verbindet dieses Telegram mit deinem Casama-Konto oder legt eines an, wenn du neu bist, und funktioniert 15 Minuten lang. Der Bot sagt dasselbe, egal ob zu der Adresse ein Konto existiert oder nicht.
3. Öffne den Link in der E-Mail. Bist du neu, zeigt die Seite, was passieren wird. Tippe auf **Mein Konto einrichten**.
4. Casama erstellt dein Konto, einen ersten Workspace („Bereich von Ana“) und einen ersten Bot namens Casama und verbindet dieses Telegram mit dir. Du kannst sofort in Telegram loschatten.

Das bloße Öffnen des Links ändert nichts, sodass ein Mail-Scanner nichts einrichten kann. Um später die Apps zu nutzen, melde dich mit derselben E-Mail-Adresse an ([casama.ai/download](https://casama.ai/download)).

Solange die Warteliste von Casama Cloud aktiv ist, setzt ein Tippen auf den Link ohne Einladung deine Adresse stattdessen auf die [Warteliste](/guide/getting-an-invite). Der Bot sagt dir: „Du stehst auf der Warteliste von Casama.“ Wenn du zugelassen wirst, schreibt er dir in Telegram. Schick deine E-Mail-Adresse noch einmal, und er richtet dein Konto ein.

Du hast einen Einladungscode? Schick ihn dem Bot als Nachricht (den 6-stelligen Code eines Freundes, einen Code wie SHOWHN-DEC8 oder einen Einmalcode `XXXX-XXXX`) oder öffne einen Link `t.me/casama_ai_bot?start=CODE`. Der Bot sagt „Einladungscode angenommen“. Schick dann deine E-Mail-Adresse. Der Code wird einen Tag lang aufbewahrt. Ein abgelaufener Code bringt dich trotzdem weit nach vorn auf der Warteliste.

Du kannst von einem Telegram-Konto aus 3 E-Mails pro Stunde anfordern und 3 pro Tag für eine Adresse. Wegwerf-E-Mail-Adressen bekommen keine E-Mail.

Danach:

- Deine Nachrichten gehen an deinen Chat **Allgemein** mit dem Bot, denselben Chat wie in der App, sodass du an beiden Orten weitermachen kannst. Antworten gehen nur bei Nachrichten, die du aus Telegram gesendet hast, zurück an Telegram.
- Die Tasten **Freigeben** und **Ablehnen** erscheinen in Telegram, wenn der Bot dein OK braucht. Aus Telegram gestartete Durchläufe fragen immer wie gewohnt, auch wenn im Workspace Vollzugriff an ist.
- Fotos, Dateien und Sprachnachrichten funktionieren in beide Richtungen.
- Mit mehr als einem Bot beginnst du eine Nachricht mit **@Name**, um sie einmalig an einen anderen Bot zu schicken, oder sendest **/bots**, um zu wechseln. Jede Antwort beginnt dann mit dem Namen des Bots.
- **/stop** stoppt, was der Bot gerade tut. **/help** listet die Befehle auf. **/disconnect** (oder **Einstellungen** → **Chat-Apps** → **Telegram trennen**) trennt die Verbindung; dein Chatverlauf bleibt.
- Ein Telegram-Konto gehört zu einem Casama-Konto. Verbindest du es erneut aus einem anderen Konto oder Workspace, wird es dorthin verschoben.
- Wer nicht verbunden ist, bekommt einen kurzen Hinweis, wie man sich verbindet oder registriert, und sonst nichts.

Selbst gehostete Server können ihren eigenen gemeinsamen Bot betreiben, mit demselben Registrierungsablauf nach den eigenen Regeln des Servers (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` schaltet ihn ab). Erstelle einen Bot mit @BotFather und setze `TELEGRAM_HOSTED_BOT_TOKEN` und `TELEGRAM_HOSTED_WEBHOOK_SECRET` (eine beliebige zufällige Zeichenfolge mit 16 oder mehr Zeichen). Ohne diese verbindest du wie unten beschrieben pro Bot deinen eigenen Bot.

## Casama mailen: get@casama.app

Auf Casama Cloud kannst du auch per E-Mail starten. Schreib aus einer beliebigen Mail-App an **get@casama.app**, worüber du willst. Es muss nichts installiert werden.

1. Casama antwortet einmal im selben Verlauf, mit einer Taste **Mein Konto einrichten**.
2. Tippe darauf und dann auf der sich öffnenden Seite auf **Mein Konto einrichten**. Casama erstellt dein Konto, einen ersten Workspace und einen Bot namens Casama und beantwortet dann die E-Mail, die du geschickt hast.
3. Danach schreibst du einfach jederzeit an get@casama.app. Mails von deiner Adresse gehen an deinen Chat Allgemein mit Casama, denselben Chat wie in der App, und die Antwort kommt per E-Mail zurück. Angehängte Dateien kommen mit, und Dateien, die der Bot erstellt, hängt er an seine Antwort an.

Du hast schon ein Casama-Konto? Schreib von dessen E-Mail-Adresse aus. Casama antwortet dann stattdessen mit einer Taste **Verbinden**; tippe einmal darauf, und die Adresse ist verbunden.

- **Ein anderer Bot:** Beginne den Betreff oder die erste Zeile mit seinem Namen, etwa `@Max what's on today?`.
- **Freigaben:** Wenn ein Bot dein OK braucht, wartet die Anfrage in der App. Eine Antwort mit „ja“ per E-Mail gibt nichts frei.
- **Wer eine Antwort bekommt:** Casama schreibt nur an Mails zurück, deren sendende Domain das bestätigt (SPF, DKIM oder DMARC), nie an automatische Antworten oder Mailinglisten, und sendet höchstens eine Einrichtungsmail pro Tag (drei pro Woche) an eine Adresse. Niemand kann Casama dazu bringen, eine Adresse anzuschreiben, die er nur eingetippt hat.
- **Warteliste:** Solange die Warteliste von Casama Cloud aktiv ist, setzt das Tippen eine neue Adresse auf die Warteliste. Casama schickt ihr einen neuen Link, sobald du zugelassen wirst. Schreib einen Einladungscode in den Betreff deiner ersten Mail, um die Warteschlange zu überspringen.
- **Stoppen:** Antworte auf eine beliebige E-Mail von Casama mit `stop` oder schreib an den Support, um die Adresse zu trennen.

Selbst gehostete Server mit gehostetem Mail-Dienst können dasselbe anbieten: Setze `EMAIL_SIGNUP_NAME` (zum Beispiel `get`) und optional `EMAIL_SIGNUP_DAILY_MAX` (Einrichtungsmails pro Tag, standardmäßig 300).

## WhatsApp (persönlicher Agent)

Verbinde dein eigenes WhatsApp-Konto mit einem Bot – über die native WhatsApp-Funktion **Agents von Drittanbietern** ([WhatsApp-Hilfe](https://faq.whatsapp.com/1022679690578731/)). Du brauchst weder ein Meta-Business-Konto noch eine Telefonnummern-ID oder eine öffentliche Webhook-URL:

1. Öffne in WhatsApp **Einstellungen** → **Agents** → **Agent hinzufügen**, gib ihm einen Namen (und optional ein Foto) und tippe auf **Hinzufügen**. *(In unterstützten Ländern verfügbar; bis zu 5 Agents pro WhatsApp-Konto.)*
2. Öffne den Chat des neuen Agents, tippe auf **Chatinfo** → **API-Schlüssel** und kopiere den Schlüssel.
3. Öffne in Casama den Bot → **Bot-Profil** → **Erweitert** → **Chat-Apps** → **WhatsApp verbinden**, füge den API-Schlüssel ein und tippe auf **WhatsApp verbinden**.
4. Schick deinem neuen Agent in WhatsApp eine Nachricht.

Danach gilt:

- Nur du kannst deinem Agent schreiben (1:1-Chat, keine Gruppen). Deine Nachrichten landen im Chat **Allgemein** des Bots, und Antworten gehen nur bei Nachrichten, die du aus WhatsApp gesendet hast, zurück an WhatsApp.
- Fotos, Audio, Videos und Dokumente funktionieren in beide Richtungen (bis zu 5 MB für Bilder, 16 MB für andere Dateien).
- Wenn ein Schritt deine Freigabe braucht, schickt Casama dir eine Push-Benachrichtigung und eine kurze Nachricht in WhatsApp, damit du sie in der App prüfen kannst.
- Wenn du den Schlüssel in WhatsApp neu erzeugst oder WhatsApp neu installierst, öffne den WhatsApp-Kanal unter **Chat-Apps** und tippe auf **API-Schlüssel aktualisieren**.
- **Hinweis zum Datenschutz:** Chats mit Agents von Drittanbietern werden von Meta im Auftrag des Agents verwaltet und sind nicht Ende-zu-Ende-verschlüsselt.

Du brauchst stattdessen eine Geschäftsnummer für mehrere Kunden? Tippe unter **Chat-Apps** auf **+**, wähle **WhatsApp** und wechsle zu **Business Cloud API (webhook)**.

## Casama im Messenger

Auf Casama Cloud kannst du der Facebook-Seite von Casama auch im Messenger schreiben ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama sagt, dass es ein KI-Assistent ist, und fragt nach deiner E-Mail-Adresse.

1. Schick deine E-Mail-Adresse im Chat. Casama schickt dir einen Link, der 15 Minuten lang funktioniert: **Mein Konto einrichten** für eine neue Adresse, **Verbinden** für eine, zu der schon ein Konto existiert. Die Antwort im Chat ist in beiden Fällen gleich.
2. Tippe auf die Taste auf der Seite, die der Link öffnet. Casama erstellt bei Bedarf das Konto und verbindet dein Messenger-Konto.
3. Deine Nachrichten gehen dann an deinen Chat Allgemein mit deinem Bot, und seine Antworten kommen im Messenger zurück. Fotos und Dateien funktionieren in beide Richtungen.

- Beginne eine Nachricht mit **@Name**, um sie einmalig an einen anderen Bot zu schicken.
- Freigaben warten in der App. Sende **stop** oder **disconnect**, um die Verbindung zu trennen.
- Im Messenger darf eine Seite nur innerhalb von 24 Stunden nach deiner letzten Nachricht antworten, deshalb gehen Meldungen und Warnungen nicht an den Messenger.
- Ein Messenger-Konto gehört zu einem Casama-Konto. Verbindest du es aus einem anderen Konto, wird es dorthin verschoben.

Selbst gehostete Server können ihren eigenen Seiten-Bot betreiben: Erstelle eine Meta-App mit dem Produkt Messenger, verbinde eine Seite und setze `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` und `MESSENGER_HOSTED_VERIFY_TOKEN` (eine beliebige zufällige Zeichenfolge mit 16 oder mehr Zeichen). Richte den Webhook der App mit diesem Verify-Token auf `https://<your server>/hooks/messenger/hosted` und abonniere `messages` und `messaging_postbacks`.

## So funktioniert’s

- Jede Chat-App ist mit einem Bot verbunden.
- Ein Bot antwortet nur Personen auf der Liste **Erlaubte Absender** der Chat-App. Nachrichten von allen anderen bekommen keine Antwort und werden in der **Aktivität** der Chat-App als „Ignoriert: nicht auf der Liste der Erlaubten“ protokolliert.
- Jeder externe Verlauf wird zu einer Casama-Unterhaltung, benannt nach der App und dem Absender oder Betreff, etwa „Telegram: Ana“. Folgenachrichten in diesem Verlauf setzen dieselbe Unterhaltung fort.
- Jede Nachricht erreicht den Bot mit einem Hinweis auf ihre Herkunft, etwa `(Telegram, from Ana)`, und startet einen Durchlauf. Sagt der Bot etwas, bevor er loslegt („Bin dran, ich schneide es jetzt zu.“), geht diese Zeile sofort in den Verlauf; wenn der Durchlauf fertig ist, folgt seine endgültige Antwort. E-Mail-Verläufe sind die Ausnahme: Per E-Mail kommt nur die vollständige Antwort am Ende (mit angehängten Dateien), plus eine kurze „Bin dran“-Mail, wenn eine Aufgabe länger als 60 Sekunden dauert.
- Liefert eine App dieselbe Nachricht zweimal (Slack versucht es zum Beispiel nach ein paar Sekunden erneut), antwortet der Bot nur einmal.
- Die Unterhaltung gehört der Person, die die Chat-App verbunden hat, und Durchläufe handeln für sie. Diese Person sieht diese Chats in der App.

## Eine Chat-App verbinden

Um eine Chat-App zu verbinden, musst du den Bot verwalten.

1. Öffne den Bot, dann **Bot-Profil** → **Erweitert** → **Chat-Apps**.
2. Tippe auf **Chat-App verbinden**.
3. Wähle die **App** und gib der Verbindung einen **Name**.
4. Füge die Zugangsdaten aus den Entwicklereinstellungen der App ein (siehe Tabelle unten). Sie werden verschlüsselt gespeichert und nie wieder angezeigt.
5. Füge unter **Erlaubte Absender** pro Zeile einen Eintrag hinzu: E-Mail-Adressen (oder `*@example.com` für eine ganze Domain), Telefonnummern oder Benutzer-IDs. Du kannst die Liste leer lassen und später Personen hinzufügen; bis dahin antwortet der Bot niemandem.
6. Tippe auf **Hinzufügen**.
7. Casama zeigt die **Webhook-Adresse**. Füge sie in die Webhook-Einstellungen der App ein. Telegram ist die Ausnahme: Dort setzt Casama den Webhook für dich.

| App       | Was du einfügst                                                                  | Wohin der Webhook kommt                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Bot-Token** von @BotFather                                                   | Wird automatisch gesetzt                                          |
| E-Mail     | **E-Mail-Adresse**, Resend-**API-Schlüssel** und das **Signaturgeheimnis** des Webhooks     | Ein eingehender Resend-Webhook für empfangene E-Mails                |
| SMS       | Twilio-**Telefonnummer**, **Konto-SID** und **Auth-Token**                     | Der Webhook für eingehende Nachrichten der Nummer in Twilio            |
| Slack     | **Bot-Token** und **Signaturgeheimnis**                                            | Request-URL der Event Subscriptions, abonniert auf `message.im`, `app_mention`, `reaction_added` und `reaction_removed` |
| WhatsApp  | **Telefonnummern-ID**, **Zugriffstoken** und **App-Secret** aus der Cloud API      | Callback-URL des Meta-Webhooks, mit dem **Bestätigungstoken**       |
| Messenger | **Seiten-Zugriffstoken** und **App-Secret**                                        | Callback-URL des Meta-Webhooks, mit dem **Bestätigungstoken**       |
| Feishu    | **App-ID**, **App-Secret**, **Verschlüsselungsschlüssel** und **Bestätigungstoken**          | Die Request-URL des Event-Abonnements der App                   |
| iMessage  | Nichts; wähle deinen **Mac**                                                      | Keiner                                                       |
| Microsoft Teams | Die **App-ID** und das Client-Secret (**App-Secret**) des Azure-Bots             | Der Messaging-Endpunkt des Azure-Bots                         |
| Discord   | **App-ID** (Application ID), **Öffentlicher Schlüssel** und **Bot-Token**                   | Die Interactions Endpoint URL der Anwendung                |
| Linear    | **Die Benutzer-ID des Bots im Tracker**, ein **API-Schlüssel** und das **Signaturgeheimnis** des Webhooks | Ein Linear-Webhook für Issues und Kommentare           |
| Jira      | **Website-Adresse (https://…)**, **Konto-E-Mail**, **Die Benutzer-ID des Bots im Tracker**, ein **API-Schlüssel** (API-Token) und das **Signaturgeheimnis** des Webhooks | Ein Jira-Webhook für erstellte Issues, aktualisierte Issues und erstellte Kommentare |

Für WhatsApp und Messenger erzeugt Casama ein **Bestätigungstoken** für die Einrichtung bei Meta und zeigt es einmal an, direkt nach dem Verbinden. Kopiere es dann.

Die Anfragen jeder App werden geprüft, bevor etwas passiert: das Secret-Token von Telegram, die Signatur im Svix-Stil bei E-Mail, die Signatur von Twilio bei SMS, die signierten Anfragen von Slack, `X-Hub-Signature-256` von Meta, die Anfragesignatur von Feishu, das signierte Token von Microsoft bei Teams, die Ed25519-Signatur von Discord, `Linear-Signature` und `X-Hub-Signature` von Jira. Eine Anfrage, die die Prüfung nicht besteht, wird abgewiesen. Bei Feishu muss ein Verschlüsselungsschlüssel gesetzt sein; Casama entschlüsselt seine Nachrichten.

::: tip
Du weißt nicht, wie die ID eines Absenders aussieht? Verbinde mit leerer Liste **Erlaubte Absender** und bitte die Person, dem Bot zu schreiben. Die Nachricht erscheint in der **Aktivität** als ignoriert, mit ihrer ID. Tippe dort auf **Erlauben**, um sie zu den **Erlaubte Absender** hinzuzufügen.
:::

## Erlaubte Absender

Der Abgleich ist exakt und ignoriert Groß- und Kleinschreibung. `*@example.com` passt auf jede E-Mail-Adresse dieser Domain.

| App       | Eintrag                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | Die numerische Telegram-Benutzer-ID der Person                                  |
| E-Mail     | Ihre E-Mail-Adresse oder `*@example.com`                                |
| SMS       | Ihre Telefonnummer im internationalen Format, etwa `+13125550123`     |
| Slack     | Ihre Slack-Benutzer-ID                                                    |
| WhatsApp  | Ihre WhatsApp-Nummer so, wie Meta sie sendet: nur Ziffern, ohne `+`            |
| Messenger | Ihre seitenbezogene Absender-ID                                            |
| Feishu    | Ihre Open ID                                                          |
| iMessage  | Die Telefonnummer oder E-Mail-Adresse, von der aus sie schreibt                    |
| Microsoft Teams | Ihre Objekt-ID in Microsoft Entra                                  |
| Discord   | Ihre Discord-Benutzer-ID                                                  |
| Linear    | Ihre Linear-Benutzer-ID                                                   |
| Jira      | Ihre Atlassian-Konto-ID                                             |

Um die Liste später zu ändern, tippe im Bildschirm **Chat-Apps** auf die Chat-App, bearbeite **Erlaubte Absender** und tippe auf **Speichern**.

Bei einer Chat-App mit eigener E-Mail werden erlaubte Absender anhand der Absenderzeile abgeglichen. Der Webhook von Resend enthält keine Ergebnisse der Absenderprüfung, also liest Casama die Ergebnisse, die die API für empfangene E-Mails meldet, wenn es den Inhalt abruft, und der Bot vermerkt in der Aktivität, wenn die Domain des Absenders nicht bestätigt werden konnte. Die [gehostete Adresse](/guide/bot-email) eines Bots weist unbestätigte Mails dagegen ab, statt sie nur zu markieren.

## Verläufe und Antworten

| App       | Eine Unterhaltung pro                                         | Wie die Antwort zurückgeht                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat oder jedes Thema in einer Gruppe mit Themen                   | Eine Nachricht im selben Chat, im selben Thema |
| E-Mail     | Absender plus Betreff (`Re:` und `Fwd:` werden ignoriert)           | Eine Antwort-E-Mail mit `Re:` und Verlaufs-Headern |
| SMS       | Telefonnummer                                                 | Eine SMS                                |
| Slack     | Slack-Thread                                                 | Eine Antwort in diesem Thread                        |
| WhatsApp  | Telefonnummer                                                 | Eine WhatsApp-Nachricht                            |
| Messenger | Absender                                                       | Eine Messenger-Nachricht                           |
| Feishu    | Chat                                                         | Eine Nachricht im selben Chat                    |
| iMessage  | Kennung                                                       | Eine iMessage von deinem Mac                     |
| Microsoft Teams | Teams-Chat oder Kanalunterhaltung                     | Eine Antwort in derselben Unterhaltung              |
| Discord   | Kanal                                                      | Eine Antwort auf den Befehl `/ask` oder nach 15 Minuten eine Nachricht im Kanal |
| Linear    | Issue                                                        | Ein Kommentar zum Issue                        |
| Jira      | Issue                                                        | Ein Kommentar zum Issue                        |

Antworten werden im eigenen Format jeder App gesendet, sodass Fettschrift, Links, Listen und Code richtig erscheinen statt als rohe `**` und `#`: Telegram und E-Mail bekommen Rich Text, Slack und WhatsApp ihre eigenen Zeichen, Jira sein Dokumentformat, und SMS, iMessage, Messenger und Feishu sauberen Klartext mit Links in der Form „Text (URL)“. Discord, Teams und Linear zeigen Markdown so, wie es ist. Tabellen werden zu ausgerichtetem Text, wo die App keine hat.

Während der Bot arbeitet, zeigen Telegram und Messenger an, dass er tippt. In Telegram zeigt eine 👀-Reaktion auf deine Nachricht, dass sie angekommen ist (Slack bekommt dasselbe mit einer Augen-Reaktion).

Lange Antworten werden in Teilen gesendet, getrennt an einem Absatz, einer Zeile, einem Satz oder Wort, sodass nichts abgeschnitten wird. Jeder Teil passt in das Limit der App: 1.600 Zeichen bei SMS, 2.000 bei Messenger und Discord, 4.096 bei Telegram und WhatsApp, 10.000 bei Feishu, 25.000 bei Teams, 39.000 bei Slack, 30.000 bei Jira und 50.000 bei Linear.

## Dateien, Fotos und Sprachnachrichten

Dateien gehen in beide Richtungen, wie in der Casama-App.

- **Vom Bot:** Bilder, Videos, Audios und Dateien, die eine Antwort mitbringt, kommen nach dem Text in den Chat, als Fotos, Videos und Dokumente, wo die App sie unterstützt. Das umfasst Medien, die der Bot erstellt, und Dateien von seinem Computer, auf die die Antwort verlinkt. Bei einer Datei und einer kurzen Antwort wird der Text als Bildunterschrift der Datei gesendet. Eine Antwort sendet bis zu 10 Dateien.
- **Wenn eine App eine Datei nicht annehmen kann** (zu groß, ein abgelehnter Typ oder mehr als 10), sendet der Bot stattdessen einen Link darauf, mit Name und Größe. SMS sendet Bilder bis 5 MB per MMS und alles andere als Link. Teams zeigt Bilder bis 1 MB im Chat und sendet andere Dateien als Links.
- **An den Bot:** Fotos, Dateien und Sprachnachrichten, die Leute senden, werden wie Anhänge in der App gespeichert, sodass der Bot sich ein Bild ansehen oder ein PDF lesen kann. Jede Datei darf bis zu 25 MB groß sein (das eigene Limit von Telegram für Bots liegt bei 20 MB), bis zu 10 pro Nachricht, und sie zählen zum täglichen Anhangskontingent (300 Dateien und 1 GB) der Person, die die Chat-App verbunden hat. Eine Datei, die nicht durchkommt, erreicht den Bot trotzdem als Hinweis, um welche Datei es geht und warum. Sticker, Standorte und Kontakte werden noch nicht weitergegeben.
- **Sprachnachrichten** werden außerdem in Text umgewandelt, wenn der Workspace transkribieren kann, sodass der Bot auf das Gesagte antwortet.
- **Auf Discord** gibst du dem Slash-Befehl eine optionale Anhang-Option, um dem Bot eine Datei zu senden.

Der Bot erfährt, in welcher Chat-App er ist und dass seine Dateien dorthin geliefert werden.

**Zu Links:** Ein Dateilink funktioniert 7 Tage lang für alle, die ihn haben, ohne Anmeldung. Er geht immer nur an den Chat, für den er erstellt wurde. Löschst du die Datei in Casama, funktionieren ihre Links nicht mehr.

Kann eine Antwort nicht gesendet werden, erscheint der Fehler bei der Chat-App in der Liste und in ihrer **Aktivität**.

## Reaktionen

Reaktionen funktionieren in Telegram, Slack und WhatsApp in beide Richtungen:

- **Eingehend:** Reagiert jemand von der Liste der Erlaubten in der Chat-App auf eine Nachricht, erscheint die Reaktion an dieser Nachricht im Casama-Chat, unter dem Namen der Person in der Chat-App. Der Bot sieht sie, wenn er das nächste Mal im Chat arbeitet. Wird sie dort zurückgenommen, verschwindet sie auch in Casama. Reaktionen auf Nachrichten, die vor dieser Funktion gesendet wurden, werden nicht zugeordnet.
- **Ausgehend:** Reagiert der Bot auf eine Nachricht, wird die Reaktion an derselben Nachricht in der Chat-App hinzugefügt. Telegram erlaubt nur seinen eigenen Satz an Reaktions-Emojis: 😂 wird als 🤣 gesendet und 😮 als 😱, und ein Emoji ohne passende Entsprechung wird dort nicht gesendet (in Casama erscheint es trotzdem).

Hinweise zu den einzelnen Apps:

- **Telegram:** In Gruppen erreichen Reaktionen den Bot nur, wenn er Admin ist. Chat-Apps, die vor der Einführung von Reaktionen verbunden wurden, werden bei der nächsten eingehenden Nachricht umgestellt.
- **Slack:** Deine eigene Slack-App braucht den Scope `reactions:read` und die Bot-Events `reaction_added` und `reaction_removed`. Die Slack-App von Casama fordert sie an; Workspaces, die sie vorher installiert haben, müssen sie neu installieren.
- **WhatsApp:** Reaktionen kommen als Reaktionsnachrichten von WhatsApp an; nichts einzurichten.

Discord, Messenger, Teams, Feishu, iMessage, E-Mail, SMS, Linear und Jira geben keine Reaktionen weiter.

## Bots, die zuerst schreiben

Ein Bot kann über eine seiner Chat-Apps eine neue Nachricht beginnen, zum Beispiel um dir zu sagen, dass eine lange Aufgabe fertig ist. Er kann nur Personen auf der Liste der Erlaubten dieser Chat-App schreiben, und Senden ist eine Aktion mit hohem Risiko, also fragt er dich bei der Standard-Autonomie zuerst. Siehe [Autonomie und Freigaben](/guide/autonomy).

## Routinen für Nachrichten

Eine Routine kann starten, wenn eine passende Nachricht ankommt. Filtere nach Chat-App, Absender (`*@example.com` funktioniert), Betreff oder Nachrichtentext. Ohne Absenderfilter hört eine Routine nur auf Personen auf der Liste der Erlaubten der Chat-App. Mit Filter hört sie auch auf diesen Absender, wenn er nicht auf der Liste steht: Eine Routine kann zum Beispiel jede Rechnung ablegen, die ein Lieferant per E-Mail schickt, obwohl der Lieferant nicht mit dem Bot chatten kann. Eine Nachricht, die eine Routine startet, wird nicht zusätzlich beantwortet. Wähle im Routinen-Blatt **Nachrichten**. Siehe [Routinen](/guide/routines).

## Freigaben im Chat

Braucht ein aus Telegram, Slack oder Discord gestarteter Durchlauf deine Freigabe, wird die Anfrage auch im Chat gepostet, mit den Tasten **Freigeben** und **Ablehnen**. Nur Personen auf der Liste der Erlaubten der Chat-App können sie drücken; die Entscheidung gilt als von der Person getroffen, die die Chat-App verbunden hat, und die Tasten werden durch die Angabe ersetzt, wer freigegeben oder abgelehnt hat. Die übliche Benachrichtigung und die Karte in der App funktionieren weiterhin. In Telegram ist nichts einzurichten: Casama fragt Tastendrücke selbst bei Telegram ab. In Discord kommen die Tastendrücke an dieselbe Interactions Endpoint URL wie die Befehle.

## Slack

In Slack können Leute dem Bot direkt schreiben oder ihn in einem Kanal per @ erwähnen. Die Erwähnung wird entfernt, bevor der Bot die Nachricht liest. Eine Augen-Reaktion an der Nachricht zeigt, dass sie angekommen ist.

Braucht ein aus einem Slack-Thread gestarteter Durchlauf deine Freigabe, wird die Anfrage auch in diesem Thread gepostet, mit den Tasten **Freigeben** und **Ablehnen**. Nur Personen auf der Liste der Erlaubten der Chat-App können sie drücken; die Entscheidung gilt als von der Person getroffen, die die Chat-App verbunden hat, und die Nachricht sagt danach, wer freigegeben oder abgelehnt hat. Die übliche Benachrichtigung und die Karte in der App funktionieren weiterhin. Entscheidest du stattdessen in der Casama-App (oder läuft die Anfrage ab), bekommt der Thread eine entsprechende Zeile, etwa „In Casama von Oliver freigegeben.“ Schritte mit hohem Risiko haben in einer Chat-App nie Tasten: Über sie wird in Casama entschieden.

Chat-Apps können die Karten, die ein Bot in der Casama-App zeichnet, nicht anzeigen. Enthält die Antwort eines Bots dort eine, bekommt die Chat-App stattdessen ihren Text: die Frage, Optionen mit Buchstaben und was man antworten soll.

Um die Tasten mit deiner eigenen Slack-App zu nutzen, schalte in den Einstellungen der Slack-App **Interactivity** ein und setze ihre Request-URL auf die **Webhook-Adresse** gefolgt von `/interact`. Gib dem Bot-Token die Scopes `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` und `reactions:write` und abonniere die Bot-Events `app_mention`, `message.im`, `reaction_added` und `reaction_removed`.

### Die Slack-App von Casama installieren

Ein Server kann seine eigene Slack-App betreiben, sodass Leute Slack mit einem Klick verbinden, statt ein Bot-Token einzufügen. Wer den Server betreibt, registriert die Slack-App und setzt `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` und `SLACK_SIGNING_SECRET`. Die Adressen der Slack-App sind, auf der öffentlichen API-Adresse des Servers:

| Slack-Einstellung              | Adresse                |
| -------------------------- | ---------------------- |
| OAuth-Weiterleitungs-URL         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| Request-URL für Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` liefert die Anmeldeadresse von Slack. Nachdem du in Slack zugestimmt hast, wird die Chat-App für diesen Bot angelegt, mit dir auf der Liste der Erlaubten. Jeder Slack-Workspace spricht über die App des Servers mit einem Casama-Bot; eine erneute Installation für einen anderen deiner Bots verschiebt ihn dorthin. Spricht der Workspace schon mit dem Bot von jemand anderem (einem anderen Konto oder einem Teammitglied), wird die Installation abgelehnt, und nichts ändert sich: Die andere Person muss Slack zuerst aus den Chat-Apps ihres Bots entfernen. Ohne diese Einstellungen antwortet die Anfrage, dass der Server keine Slack-App hat, und du verbindest wie oben deine eigene Slack-App mit einem Bot-Token. In der App ist es **Zu Slack hinzufügen** oben in den **Chat-Apps** eines Bots. Ein fertiges Slack-App-Manifest liegt im Repository unter `infra/slack/`.

Anfangs darfst nur du mit dem Bot sprechen. Füge die Slack-Benutzer-IDs von Teammitgliedern zur Liste der Erlaubten hinzu, oder öffne die Chat-App und schalte **Alle in diesem Slack-Workspace** ein: Dann können alle in diesem Slack-Workspace mit ihm sprechen, aber keine Gäste aus anderen Workspaces in einem geteilten Kanal (Slack Connect). Freigabetasten funktionieren weiterhin nur für Personen auf der Liste der Erlaubten.

## Microsoft Teams

Leute schreiben dem Bot in Teams-Chats und -Kanälen. In einem Kanal erwähnst du ihn per @; die Erwähnung wird entfernt, bevor der Bot die Nachricht liest.

1. Erstelle in Azure einen Azure-Bot und ein Client-Secret dafür.
2. Verbinde in Casama **Microsoft Teams** mit der **App-ID** des Bots und dem Client-Secret als **App-Secret**.
3. Füge die **Webhook-Adresse** als Messaging-Endpunkt des Azure-Bots ein und füge dem Azure-Bot den Teams-Kanal hinzu.

## Discord

### Der Discord-Bot von Casama

Auf Casama Cloud brauchst du keine eigene Discord-Anwendung. Casama betreibt eine für alle.

1. Öffne **Einstellungen** → **Chat-Apps** → **Discord verbinden** oder die **Chat-Apps** eines Bots → **Discord-Bot von Casama verwenden**.
2. Die Anmeldung von Discord öffnet sich in deinem Browser. Erlaube Casama. Das fügt deinem Discord-Konto die Befehle von Casama hinzu; den Bot fügt es keinem Server hinzu.
3. Der Casama-Bot schickt dir eine Direktnachricht. Antworte dort wie einem Menschen.

Oder starte in Discord: Füge Casama mit seinem [Installationslink](https://discord.com/oauth2/authorize?client_id=1575022225692827819) zu deinem Discord-Konto hinzu (oder über **App hinzufügen** im Profil des Casama-Bots) und schick dem Bot dann die E-Mail-Adresse deines Casama-Kontos, in einer Direktnachricht oder als Frage von `/ask`. Casama schickt dieser Adresse einen Link per E-Mail; öffne ihn und tippe innerhalb von 15 Minuten auf **Verbinden**. Der Bot antwortet gleich, egal ob zu der Adresse ein Konto existiert oder nicht.

#### Neu bei Casama?

Du kannst dich ohne die App über Discord registrieren. Schick dem Casama-Bot deine E-Mail-Adresse auf dieselbe Weise. Der Link, den Casama dir mailt, richtet dein Konto ein: Tippe auf **Mein Konto einrichten**, und Casama erstellt dein Konto, einen ersten Workspace und einen ersten Bot namens Casama und verbindet dieses Discord-Konto mit dir. Solange die Warteliste von Casama Cloud aktiv ist, setzt der Link ohne Einladung deine Adresse auf die [Warteliste](https://casama.ai/waitlist); Casama mailt dir, wenn du dabei bist, und dann schickst du dem Bot deine E-Mail-Adresse noch einmal. Der Bot sendet höchstens 3 E-Mails pro Stunde an ein Discord-Konto und 3 pro Tag an eine Adresse, und keine an Wegwerfadressen.

Deine Nachrichten gehen an deinen Chat **Allgemein**, denselben Chat wie in der App. Du kannst **/ask** auch überall sonst in Discord nutzen (auf einem Server, in einer anderen DM): Nur du siehst die Antwort, außer du schaltest die Option **share** ein. Beginne eine Nachricht mit **@Name**, um sie einmalig an einen anderen Bot zu schicken. **/bots** wählt, mit welchem Bot du sprichst, **/stop** stoppt, was er gerade tut, **/help** listet die Befehle auf, und **/disconnect** trennt Discord. Braucht ein Bot dein OK, erscheinen die Tasten **Freigeben** und **Ablehnen** in der DM. Aus Discord gestartete Durchläufe fragen immer, auch wenn im Workspace Vollzugriff an ist.

Ein Discord-Konto gehört zu einem Casama-Konto; verbindest du es erneut aus einem anderen Konto, wird es dorthin verschoben. Lässt Discord den Bot dir nicht zuerst schreiben (manchmal braucht es dafür einen gemeinsamen Server), funktioniert `/ask` trotzdem, und wenn du Casama mit dem Installationslink zu deinem Konto hinzufügst, kann der Bot dich erreichen.

Um dasselbe auf deinem eigenen Server anzubieten, registriere eine Discord-Anwendung (Schritte im Repository unter `infra/discord/`) und setze `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` und `DISCORD_BOT_TOKEN` für die API und den Worker. Der Worker hält eine Gateway-Verbindung für Direktnachrichten offen; bei mehreren Workern hält sie nur einer.

### Deine eigene Discord-Anwendung

Discord liefert normale Nachrichten nur an Bots, die eine dauerhafte Verbindung offen halten, was ein Webhook-Server nicht tut. Deshalb sprechen Leute mit deinem eigenen Bot über einen Slash-Befehl wie `/ask`, mit einer Textoption für die Frage.

1. Kopiere im Discord Developer Portal die **Application ID** und den **Public key** der Anwendung sowie das Token des Bots.
2. Verbinde in Casama **Discord** mit diesen Werten als **App-ID**, **Öffentlicher Schlüssel** und **Bot-Token**.
3. Füge die **Webhook-Adresse** als **Interactions Endpoint URL** der Anwendung ein.
4. Registriere für die Anwendung einen Slash-Befehl mit einer Zeichenketten-Option.

Discord zeigt „denkt nach…“, während der Bot arbeitet. Die Antwort beantwortet den Befehl, wenn sie innerhalb von 15 Minuten fertig ist, und kommt sonst als Nachricht im Kanal.

## Einem Bot ein Linear- oder Jira-Issue geben

Verbinde Linear oder Jira als Chat-App, und du kannst einem Bot ein Issue übergeben wie einem Teammitglied.

- **Weise ein Issue** dem Tracker-Benutzer zu, der für den Bot steht, oder erstelle es direkt zugewiesen. Der Bot beginnt mit Titel und Beschreibung des Issues.
- **Kommentiere** ein Issue, das der Bot hat, um die Unterhaltung fortzusetzen. Jedes Issue ist eine Casama-Unterhaltung, sodass der Bot den Kontext behält.
- **Die Antwort des Bots** wird als Kommentar zum Issue gepostet. Änderungen, die der Bot selbst vornimmt, werden ignoriert, sodass er nicht auf seine eigenen Kommentare antwortet.

Wer Issues zuweist oder kommentiert, muss mit Linear-Benutzer-ID oder Atlassian-Konto-ID auf der Liste **Erlaubte Absender** stehen.

### Linear

1. Erstelle einen Linear-Benutzer für den Bot und kopiere seine Benutzer-ID. Erstelle einen persönlichen **API-Schlüssel** für diesen Benutzer; der Bot kommentiert damit.
2. Füge in den Einstellungen von Linear einen Webhook für **Issues** und **Comments** hinzu, der auf die **Webhook-Adresse** zeigt, und kopiere sein Signaturgeheimnis.
3. Verbinde in Casama **Linear** mit **Die Benutzer-ID des Bots im Tracker**, dem **API-Schlüssel** und dem **Signaturgeheimnis**.

### Jira Cloud

1. Erstelle ein Atlassian-Konto für den Bot und ein API-Token dafür.
2. Verbinde in Casama **Jira** mit deiner **Website-Adresse (https://…)**, der **Konto-E-Mail** des Bot-Kontos, seiner Konto-ID als **Die Benutzer-ID des Bots im Tracker**, dem API-Token als **API-Schlüssel** und einem **Signaturgeheimnis**, das du dir ausdenkst.
3. Füge in den Systemeinstellungen von Jira einen Webhook auf die **Webhook-Adresse** mit diesem Geheimnis hinzu, für erstellte Issues, aktualisierte Issues und erstellte Kommentare.

Der Bot ändert den Status des Issues nicht, während er arbeitet; in seinem Kommentar sagt er, wie der Stand ist.

Soll ein Bot Linear oder Jira stattdessen als Tool nutzen (Issues suchen, neue anlegen), verbinde die App über [Apps und Verbindungen](/guide/connections).

## iMessage

iMessage hat keine Bot-API, also erledigt dein eigener Mac die Arbeit über die Desktop-App.

1. Öffne auf deinem Mac die Desktop-App und schalte **Diesen Computer für Bots nutzen** ein.
2. Erlaube unter **Was Bots tun dürfen** die Option **Nachrichten (iMessage)**.
3. Gib der Desktop-App in den macOS-Systemeinstellungen Festplattenvollzugriff, damit sie Nachrichten lesen kann.
4. Verbinde in den **Chat-Apps** des Bots **iMessage** und wähle deinen **Mac**.

Dein Mac liest neue Nachrichten und sendet Antworten über Nachrichten. Casama prüft jede Minute auf neue Nachrichten. Die erste Prüfung setzt nur einen Startpunkt, sodass alte Nachrichten nie beantwortet werden. Nur Einzelunterhaltungen werden gelesen; Gruppenchats bleiben unberührt. Nur der Inhaber des Mac kann ihn verbinden, und nur auf diesem Mac erlaubte Bots können ihn nutzen. Fotos und Dateien gehen in beide Richtungen, sobald der Mac die neueste Desktop-App hat; bis dahin kommen die Dateien des Bots als Links an. Siehe [Dein eigener Computer](/guide/companion).

## Eine Chat-App verwalten

Im Bildschirm **Chat-Apps**:

- Mit dem Schalter neben einer Chat-App schaltest du sie aus und ein.
- Tippe auf eine Chat-App, um ihre **Webhook-Adresse** zu sehen, **Erlaubte Absender** zu bearbeiten und ihre **Aktivität** zu lesen: beantwortet, gesendet, Routine gestartet, ignoriert oder fehlgeschlagen. Tippe bei einer ignorierten Nachricht auf **Erlauben**, um diesen Absender zuzulassen.
- Tippe auf **Trennen**, um sie zu entfernen. Ihre gespeicherten Zugangsdaten werden gelöscht.

## Grenzen

- Feishu hat keine Installation mit einem Klick. Slack hat eine nur auf Servern, die ihre eigene Slack-App betreiben, und vorerst nur über die API.
- Freigabetasten gibt es nur in Telegram und Slack. Anderswo kommen Freigaben wie gewohnt in der App an.
- Auf Discord hört der Bot nur seinen Slash-Befehl, keine normalen Nachrichten.
- Gruppenchats auf WhatsApp und iMessage werden nicht unterstützt.
- iMessage braucht deinen Mac eingeschaltet, mit laufender Desktop-App.
- Die Adapter folgen den öffentlichen Dokumentationen der jeweiligen Anbieter und wurden gegen Nachbildungen getestet, noch nicht gegen jeden echten Anbieter. Teams und Discord wurden nur mit signierten Testanfragen getestet.
- Steht dein Server hinter einem Proxy, setze `PUBLIC_API_URL`, damit Signaturen und Webhook-Adressen deine öffentliche Adresse verwenden. Siehe [Konfiguration](/self-hosting/configuration).

## Verwandte Themen

- [Die E-Mail-Adresse eines Bots](/guide/bot-email)
- [Chat](/guide/chat)
- [Routinen](/guide/routines)
- [Dein eigener Computer](/guide/companion)
- [Autonomie und Freigaben](/guide/autonomy)
- [Sprache und Anrufe](/guide/voice)
