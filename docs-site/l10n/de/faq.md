---
description: "Antworten auf häufige Fragen zu Casama: was Bots sind, Preise und Abos, Datenschutz, welche KI-Modelle genutzt werden, Self-Hosting, Apps und Freigaben."
---

# FAQ

## Erste Schritte

### Was ist Casama?

Casama stellt dir KI-Teamkollegen zur Seite, sogenannte Bots, die weiterarbeiten, nachdem du den Chat geschlossen hast. Jeder Bot hat seine eigenen Anweisungen, sein Gedächtnis, Skills und einen abgeschotteten Linux-Computer. Er kann recherchieren, schreiben, programmieren, im Web surfen und Aufgaben nach Zeitplan ausführen – und er fragt nach, bevor er etwas Riskantes tut.

Du kannst es auf Casama Cloud nutzen, dem gehosteten Dienst, oder das Ganze kostenlos auf deinem eigenen Server betreiben. Siehe [Was ist Casama?](/introduction).

### Wie unterscheidet sich Casama von einem Chat-Assistenten?

Ein Chat-Assistent antwortet in einem Textfeld, während du zusiehst. Ein Casama-Bot hat einen eigenen Computer, deine Tools, ein Gedächtnis und einen Zeitplan – er erledigt die Arbeit also selbst: füllt das Formular aus, entwirft die E-Mail, baut die Seite und meldet sich, wenn er fertig ist oder dich braucht.

Er arbeitet nach Zeitplänen und Auslösern, wenn du nicht da bist, meldet sich zuerst mit einem Morgen-Briefing und Vorschlägen, nutzt deine Tools über Verbindungen und fragt dich vor riskanten Schritten. Was er erstellt, landet in der [Bibliothek](/guide/library). Du kannst ihn selbst betreiben, mit jedem beliebigen Modell.

### Was kann mein erster Bot am ersten Tag tun?

Wenn du dich zum ersten Mal anmeldest, fragt Casama, wie Bots dich nennen sollen, erstellt dann einen Workspace mit deinem Namen sowie einen persönlichen Bot namens Casama und öffnet dessen Chat. Auf Casama Cloud hat der Bot bereits ein Modell, sodass du ihm sofort Arbeit geben kannst. Der Chat startet mit Kacheln für **Verbinde deine Apps** und ein paar Starter-Anfragen zum Antippen.

Er kann seinen Computer nutzen, um zu recherchieren, zu schreiben, zu programmieren und Dateien aufzubewahren, Seiten und Dokumente zu erstellen sowie Erinnerungen und Routinen aus einer einfachen Bitte einzurichten, etwa „Erinnere mich in 20 Minuten daran, Ana anzurufen“. Seine Meldungen sind aktiviert: Jeden Morgen sendet er ein Briefing und tagsüber macht er Vorschläge, die du annehmen oder verwerfen kannst. Siehe [Dein erster Bot](/guide/bots#your-first-bot).

### Auf welchen Geräten kann ich es nutzen?

Es gibt Apps für iPhone, iPad, Android, Mac, Windows und Linux sowie eine Web-App unter [app.casama.ai](https://app.casama.ai). Die CLI `casama` funktioniert im Terminal und in Skripten: Installiere sie mit `brew install stackwares/tap/casama` oder lade sie von der [Releases-Seite](https://github.com/casama-ai/casama-releases/releases) herunter.

Du erreichst deine Bots auch über Chat-Apps wie Slack, Telegram und WhatsApp sowie aus KI-Coding-Tools per MCP. Ein paar Dinge erfordern die Desktop-App: das Anmelden mit einem ChatGPT-Abo, das Ausleihen deines eigenen Computers an Bots und iMessage, wofür ein Mac nötig ist. Siehe [Schnellstart](/quick-start).

### Sollte ich die Mac-App von der Website oder aus dem Mac App Store laden?

Lade sie von der Website ([casama.ai/download](https://casama.ai/download)), außer du bevorzugst den App Store. Die Website-Version kann alles. Apples App Store verlangt eine Sandbox, die eine App in ihrem eigenen Bereich einsperrt, daher lässt die App-Store-Version die Funktionen weg, die über die App hinausgreifen:

| | Von der Website | Mac App Store |
| --- | --- | --- |
| Chat, Bots, Sprache, Widgets, Benachrichtigungen | Ja | Ja |
| Bots deinen Mac nutzen lassen (Terminal, Dateien, Browser, Desktop-Apps) | Ja | Nein |
| Coding-Agents und lokale MCP-Server auf deinem Mac | Ja | Nein |
| Deinen eigenen Casama-Server auf diesem Mac betreiben (**Auf diesem Mac ausführen**) | Ja | Nein |
| Die Schnellanfrage liest das vorderste Fenster und deine Auswahl | Ja | Nein |
| Ordner auf neue Dateien überwachen | Ja | Nein |
| Updates | Die App aktualisiert sich selbst | Über den App Store |
| Wie du zahlst | Web-Checkout | In-App-Kauf (in den USA auch ein Web-Checkout-Link) |

Dein Konto, deine Bots und Chats liegen auf dem Server, du kannst also später wechseln: Installiere die andere Version und melde dich an. Ein Abo, das du in einer Version gekauft hast, bleibt bei dem Store, in dem du es abgeschlossen hast. Zum Verwalten oder Kündigen gehst du zurück in diesen Store (siehe [Wo zahle ich?](#where-do-i-pay)).

### Welche Sprachen unterstützt Casama?

Die Apps sind vorerst nur auf Englisch verfügbar.

### Brauche ich technisches Wissen?

Nicht für Casama Cloud. Melde dich mit Google, Apple oder deiner E-Mail-Adresse an und bitte einen Bot in ganz normalen Worten um das, was du brauchst. Er richtet seine eigenen Routinen ein, wenn du ihn bittest, und die meisten Apps verbindest du mit einer einzigen Anmeldung. Um manche Chat-Apps zu verbinden, musst du Schlüssel aus den Entwicklereinstellungen der jeweiligen App einfügen.

Casama selbst zu betreiben erfordert etwas mehr: Du brauchst Docker, wobei die Desktop-Apps ihn mit einem Klick einrichten. Siehe [Self-Hosting](/self-hosting/).

### Ist Casama Open Source?

Ja, zum Teil. Casamas Apps, `computerd`, SDKs, CLI und MCP-Server sind Open Source (AGPL-3.0 und Apache-2.0) – ebenso alles, was bestimmt, was ein Bot darf: die Sicherheitsregeln, der Computer des Bots und sein Netzwerkschutz. Casama Cloud läuft auf der Casama Engine, die nicht Open Source ist. Wenn du einen AGPL-Teil änderst und andere ihn nutzen lässt, teilst du deine Änderungen ebenfalls unter AGPL-3.0. Eine kommerzielle Lizenz ist verfügbar. Der Code liegt auf [GitHub](https://github.com/casama-ai/casama). Siehe [Open Source](https://casama.ai/open-source) und [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Wie melde ich mich an?

Hol dir die App unter [casama.ai/download](https://casama.ai/download) (oder öffne [app.casama.ai](https://app.casama.ai)) und fahre mit Google, Apple oder deiner E-Mail-Adresse fort. Es gibt keine Warteliste, und du brauchst keine Einladung. Du kannst auch über Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), per E-Mail (**get@casama.app**) oder über den Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)) starten. Siehe [Anmelden](/guide/getting-an-invite).

### Ich habe einen Einladungscode. Wie geht es weiter?

Öffne den Einladungslink, den du bekommen hast, oder gib den Code unter [casama.ai/waitlist](https://casama.ai/waitlist) zusammen mit deiner E-Mail-Adresse ein. Melde dich dann mit derselben Adresse an – Google, Apple und der E-Mail-Link funktionieren alle, solange es dieselbe Adresse ist. Nach deinem ersten Chat bekommt ihr beide Credits. Du kannst deinen Code auch an [@casama_ai_bot](https://t.me/casama_ai_bot) auf Telegram senden oder in den Betreff einer E-Mail an **get@casama.app** schreiben.

## Abos & Abrechnung

### Ist es kostenlos?

Self-Hosting ist für eine Person privat kostenlos; ein Unternehmen braucht eine bezahlte [Lizenz](/self-hosting/licenses). Du bezahlst deinen Modellanbieter und deinen Server. Ein lokales Modell verursacht keine Modellkosten. [Casama Link](/self-hosting/remote-access), womit du einen Server auf deinem eigenen Computer auf dein Telefon holst, ist ebenfalls kostenlos.

Casama Cloud, der gehostete Dienst, hat ein Kostenlos-Abo, das nicht endet: 1 $ Credits jeden Monat, 3 Bots und einen Cloud-Computer mit 5 Stunden Computerzeit. Drei bezahlte Abos bieten mehr. Siehe [Nutzung, Budgets und Abos](/guide/usage).

### Welche Abos gibt es und was kosten sie?

Casama Cloud bietet vier Abos:

- **Kostenlos**: 0 $. 1 $ Credits pro Monat, 3 Bots, 1 Computer, 5 Computerstunden pro Monat, 1 Person, 1 GB Speicher für die Bibliothek.
- **Plus**: 15 $ im Monat oder 150 $ im Jahr. 5 $ Credits pro Monat, 10 Bots, 2 Computer, 30 Computerstunden, 1 Person, 10 GB.
- **Pro**: 49 $ im Monat oder 490 $ im Jahr. 15 $ Credits pro Monat, unbegrenzt viele Bots, 5 Computer, 100 Computerstunden, 3 Personen, 50 GB.
- **Max**: 99 $ im Monat oder 899 $ im Jahr. 30 $ Credits pro Monat, unbegrenzt viele Bots, 10 Computer, 300 Computerstunden, 10 Personen, 200 GB.

Plus, Pro und Max lassen sich auch wöchentlich zahlen: 7,99 $, 19,99 $ und 39,99 $, mit einem Viertel der monatlichen Credits pro Woche.

Größere Abos bekommen auch größere Computer. Abos können sich ändern, daher zeigt **Einstellungen → Abrechnung** immer die aktuellen Konditionen. Siehe [Preise](https://casama.ai/pricing) und [Abos](/guide/usage#plans).

### Wofür zahlen Credits?

Auf Casama Cloud entspricht ein Credit einem Dollar. Mit Credits zahlst du alles, was bei jeder Arbeit eines Bots Geld kostet: KI-Modelle, Cloud-Computerzeit über die Stunden deines Abos hinaus, Live-Anrufe, Bilder und Videos, Vorlesen und Diktat, Apps, die über das eigene Connector-Konto von Casama verbunden sind, sowie kostenpflichtige Datenabfragen, die vorher immer fragen und den Preis anzeigen.

Ein Durchlauf, der auf deine Freigabe wartet, oder ein Computer, der schläft, kostet nichts. Ein Durchlauf, der wegen Casama oder eines Modellanbieters fehlschlägt, kostet keine Modell-Credits. Ein selbst gehosteter Server verbraucht keine Credits: Du zahlst deine Anbieter direkt.

Credits gehören dem Workspace. Monatlich enthaltene Credits gelten bis zum Ende des Folgemonats; im Web gekaufte Credit-Pakete und Prämien gelten 12 Monate. Credit-Pakete aus dem App Store oder von Google Play verfallen nie. Credits, die am ehesten ablaufen, werden zuerst verbraucht. Siehe [Credits](/guide/usage#credits).

### Was passiert, wenn mir die Credits ausgehen?

Bots starten keine neuen kostenpflichtigen Aufgaben mehr und sagen dir warum. Es wird nichts berechnet, solange du kein Credit-Paket kaufst oder das Abo wechselst. In einem bezahlten Abo kannst du Pakete mit 10 $ oder 25 $ Credits kaufen. Im Kostenlos-Abo zeigt die Bezahlschranke die bezahlten Abos an.

Jedes Abo hat außerdem ein Tageslimit für das, was Casama Cloud pro Tag für dich ausgibt (0,25 $ bei Kostenlos, 5 $ bei Plus, 10 $ bei Pro und 25 $ bei Max), das um Mitternacht UTC zurückgesetzt wird, sowie ein monatliches Kontingent an Computerstunden. Sind die Stunden aufgebraucht, stoppen nur die Computer der Bots; der Chat läuft weiter über Credits. Sinkt das Guthaben eines Workspace unter 1 $, erhalten die Inhaber höchstens einmal pro Woche eine Benachrichtigung. Siehe [Wenn ein Durchlauf an ein Limit stößt](/guide/usage#when-a-run-hits-a-limit).

### Kann ich begrenzen, was ein Bot ausgibt?

Ja. Jeder Bot hat ein Budget pro Durchlauf (standardmäßig 1 $) und pro Tag (standardmäßig 10 $). Erreicht ein Durchlauf sein Budget, stoppt er und gibt dir Bescheid. Der Bildschirm **Nutzung** zeigt die Ausgaben nach Bot, Modell, Tag und Herkunft der Arbeit, und **Einstellungen > Nutzung bei Antworten zeigen** blendet unter jeder Antwort die Kosten ein. Siehe [Bot-Budgets](/guide/usage#bot-budgets).

### Gibt es eine kostenlose Testphase?

Pro ist 7 Tage lang kostenlos, einmal pro Person, wenn du noch nie ein Abonnement hattest. Während der Testphase erhält der Workspace 2 $ Credits und 10 Computerstunden; die erste Zahlung stockt den Monat auf 15 $ auf.

Einmal pro Person bedeutet einmal pro E-Mail-Postfach – Konten mit demselben Postfach teilen sich also die Testphase, und wer sein Konto löscht und sich neu anmeldet, startet sie nicht von vorn. Siehe [Abos](/guide/usage#plans).

### Kann ich Personen zu meinem Workspace hinzufügen?

Pro enthält 3 Personen und Max enthält 10. Im Web können Pro und Max weitere Personen für je 12 $ im Monat (120 $ im Jahr) hinzufügen. Kostenlos und Plus sind für eine Person, den Inhaber – zum Einladen brauchst du also Pro oder Max. Siehe [Workspaces und Teams](/guide/workspaces).

### Wo zahle ich?

Das hängt davon ab, wo du die App nutzt. Auf dem iPhone, iPad und in der App aus dem Mac App Store zahlst du per In-App-Kauf, und in den USA gibt es auch einen Web-Checkout-Link. Unter Android zahlst du über Google Play. Im Web, unter Windows, Linux und in der Mac-App von der Website nutzt du den Web-Checkout.

Credit-Pakete kosten im Web ihren Nennwert und im App Store sowie bei Google Play etwas mehr, weil die Stores einen Anteil einbehalten. Kartendaten werden von Apple, Google oder Dodo Payments verarbeitet; Casama sieht deine Kartennummer nie. Siehe [Wo du kaufen kannst](/guide/usage#where-you-can-buy).

### Wie kündige ich?

Öffne **Einstellungen → Abrechnung** und tippe auf **Abo verwalten**. Ein im Store abgeschlossenes Abo wird in diesem Store verwaltet und gekündigt: auf dem iPhone unter **Einstellungen > Apple Account > Abonnements** und unter Android im **Play Store > Zahlungen & Abos**.

Wenn du ein Store-Abo kündigst, bleibt der Zugriff bis zum Ende des bezahlten Zeitraums erhalten. Siehe [Nutzung, Budgets und Abos](/guide/usage#where-you-can-buy).

### Kann ich eine Erstattung bekommen?

Nein. Zahlungen sind nicht erstattungsfähig, außer das Gesetz oder die Regeln des Stores schreiben eine Erstattung vor. Wir erstatten keine teilweise genutzten Zeiträume, ungenutzten Credits oder Meinungsänderungen. Mit einer Kündigung stoppst du die nächste Verlängerung; bei Store-Abos bleibt der Zugriff bis zum Ende des bezahlten Zeitraums erhalten.

Käufe über den App Store und Google Play werden von Apple und Google abgerechnet, die nach ihren eigenen Regeln über Erstattungen entscheiden. Wird eine Zahlung erstattet oder zurückgebucht, endet das Abo für den bezahlten Zeitraum und die in diesem Monat gutgeschriebenen Credits werden zurückgenommen. Bei einem erstatteten Credit-Paket werden dessen Credits zurückgenommen. Siehe die [Nutzungsbedingungen](https://casama.ai/terms#paid).

### Was passiert bei einem Downgrade?

Dein Workspace behält alles: Bots, Chats, Dateien und Erinnerungen. Jeder Bot, den du bereits hast, arbeitet mit den Credits des neuen Abos weiter – selbst wenn du mehr Bots hast, als das Abo enthält. Du kannst erst dann einen weiteren Bot hinzufügen oder einen archivierten zurückholen, wenn du unter dem Limit des Abos liegst oder ein Upgrade machst. Es starten nur so viele Cloud-Computer wie im neuen Abo enthalten, die ältesten zuerst, und Meldungen sind auf die gleiche Weise auf die Bot-Anzahl des Abos begrenzt. Siehe [Nutzung, Budgets und Abos](/guide/usage).

## Konto & Daten

### Wer kann meine Daten sehen?

Auf Casama Cloud werden deine Chats, Erinnerungen und Dateien genutzt, um Casama für dich auszuführen. In einem geteilten Workspace sehen Mitglieder Inhalte entsprechend ihrer Rollen. Deine Angaben unter „Über dich“, die Fakten, die Bots über dich lernen, und deine Gerätedaten bleiben für dich privat. Jede Tabelle nutzt Row-Level Security, sodass kein Workspace die Daten eines anderen lesen kann, und Workspace-Inhaber können Inhalte im Ruhezustand verschlüsseln.

Auf einem selbst gehosteten Server können nur Personen mit Zugriff auf deinen Server deine Daten sehen, und Casama erhält sie nicht. Von sich aus sendet der Server nur seine [Lizenzverlängerung](/self-hosting/what-goes-home); Telemetrie bleibt aus, sofern ihr Inhaber sie nicht einschaltet. Die offiziellen Apps, die mit deinem Server verbunden sind, senden nur Absturzberichte und einen anonymen täglichen Ping. Siehe [Datenschutz und Sicherheit](/guide/privacy).

### Werden meine Daten zum Trainieren von KI-Modellen genutzt?

Nein. Deine Chats, Erinnerungen und Dateien werden nur genutzt, um Casama für dich auszuführen – für nichts sonst. Wir verkaufen keine Daten, zeigen keine Werbung, und deine eigenen Schlüssel erreichen nie das Modell.

Um dir zu antworten, sendet ein Bot die Unterhaltung und den benötigten Kontext an das Modell, das ihn antreibt. Modellanbieter haben ihre eigenen Richtlinien für die Daten, die sie erhalten. Ein lokales Modell hält alles auf deinem Gerät. Siehe [Datenschutzerklärung](https://casama.ai/privacy).

### Wo werden meine Daten gespeichert?

Auf Casama Cloud laufen die Datenbank und die Anmeldung auf Casamas eigenen Servern, mit Cloudflare für die Auslieferung, Dateispeicherung und Schutz vor Angriffen. Modellanfragen laufen über OpenRouter, Live-Anrufe und Vorlesen über Google. Casama hat seinen Sitz auf den Philippinen, und einige Anbieter verarbeiten Daten in anderen Ländern, einschließlich der Vereinigten Staaten. Verschlüsselte Backups werden 14 Tage lang aufbewahrt.

Auf einem selbst gehosteten Server bleiben deine Daten auf deinem Server. Siehe [Datenschutzerklärung](https://casama.ai/privacy).

### Wie exportiere ich meine Daten?

Öffne **Einstellungen → Datenschutz** und tippe auf **Meine Daten exportieren**, oder führe `casama account export` aus. Du bekommst ein ZIP aus JSON-Dateien mit allem, was du sehen kannst: Bots, Chats, Erinnerungen, Skills, Routinen, Nutzung und mehr. Geheimnisse und Schlüssel erscheinen nur mit ihrem Namen.

Der Export enthält nicht das, was Bots in der Bibliothek erstellt haben; öffne oder lade diese Dinge direkt aus der Bibliothek herunter. Ein einzelner Chat lässt sich als Markdown oder JSON exportieren. Siehe [Deine Daten exportieren](/guide/privacy#export-your-data).

### Wie lösche ich mein Konto?

Öffne **Einstellungen → Datenschutz**, tippe unter **Gefahrenbereich** auf **Mein Konto löschen** und gib zur Bestätigung deine E-Mail-Adresse ein. Du wirst sofort überall abgemeldet, und die App zeigt das Datum, an dem deine Daten gelöscht werden. Auf Casama Cloud gilt eine 7-tägige Kulanzfrist.

Ein Workspace, bei dem du der einzige Inhaber bist, wird zusammen mit deinem Konto gelöscht, auch wenn andere Personen ihn nutzen. Die App hat noch keinen Bildschirm, um jemand anderen zum Inhaber zu machen – bitte also zuerst um Hilfe, wenn der Workspace bestehen bleiben soll. Siehe [Dein Konto löschen](/guide/privacy#delete-your-account) und [casama.ai/delete-account](https://casama.ai/delete-account) für das Löschen ohne die App.

### Was passiert, wenn ich Casama nicht mehr nutze?

Ein Workspace, den 30 Tage lang niemand nutzt, ruht: Routinen und Beobachtungen pausieren, und es wird nichts gelöscht. Er wacht auf, sobald wieder jemand da ist. Nach 6 Monaten ohne Nutzung werden die gespeicherten Dateien seiner Cloud-Computer entfernt, und nach 12 Monaten ohne deine Nutzung von Casama (24, falls du jemals gezahlt hast) wird das Konto gelöscht. Vor jedem Schritt bekommst du eine E-Mail und eine Push-Benachrichtigung, und bezahlte Abos werden nie angetastet. Siehe [Inaktive Konten](/guide/privacy#inactive-accounts).

### Sieht das Modell meine Passwörter und API-Schlüssel?

Nein. Geheimnisse liegen in einem Tresor und werden genau in dem Moment eingesetzt, in dem ein Tool sie verwendet – im Computer oder in der Anfrage. Sie werden aus Protokollen geschwärzt und gelangen nie in die Eingabe des Modells.

### Wie schütze ich mein Konto?

Aktiviere die Zwei-Schritt-Anmeldung mit einer Authenticator-App, füge einen Passkey hinzu, um dich mit Face ID, Fingerabdruck oder deiner Bildschirmsperre anzumelden, und schalte die App-Sperre ein, damit Casama dich beim Öffnen zum Entsperren auffordert. Wenn **Riskante Aktionen bestätigen** aktiviert ist (Standard), fordert Casama dich außerdem vor Dingen wie dem Löschen deines Kontos oder dem Freigeben einer hochriskanten Anfrage erneut zum Entsperren auf. Siehe [Zwei-Schritt-Anmeldung](/guide/privacy#two-step-sign-in).

## Bots, Apps & Chat-Apps

### Welche Modelle kann ich nutzen?

Auf Casama Cloud wählt und betreibt Casama die Modelle für dich, du brauchst also keinen eigenen Schlüssel. Modelle werden über deine Credits bezahlt.

Auf deinem eigenen Server kannst du jedes Modell verwenden, für das du einen Schlüssel hast: OpenAI, Anthropic, Google, xAI, OpenRouter oder jeden OpenAI-kompatiblen Endpunkt (Ollama, vLLM, LM Studio und andere). Jeder Bot wählt sein eigenes Modell samt Fallbacks. Siehe [Bots und Modelle](/guide/bots).

### Kann ich mein ChatGPT-Abo nutzen?

Ja, auf einem selbst gehosteten Server. Öffne in der Desktop-App **Einstellungen** → **Modellschlüssel** und wähle **Mit ChatGPT fortfahren**, oder führe `casama credential chatgpt` in der CLI aus. Die Modellaufrufe der Bots werden dann auf die Limits deines ChatGPT-Abos angerechnet, und nur du kannst es nutzen. Casama Cloud bietet das nicht an. Siehe [Ein ChatGPT-Abo verbinden](/guide/bots#connect-a-chatgpt-plan).

### Kann ich es komplett offline oder mit lokalen Modellen betreiben?

Du kannst den Server in deinem eigenen Netzwerk betreiben und ein lokales Modell über einen OpenAI-kompatiblen Endpunkt nutzen; Aufrufe an dieses Modell sind kostenlos. Ein lokales Modell kann Bilder lesen, und ein lokales Embedding-Modell hält auch die Erinnerungssuche auf deinem Gerät. Bots, die im Web surfen oder Cloud-Apps nutzen, brauchen für diese Aufgaben weiterhin Internetzugang. Die Lizenz wird alle 30 Tage online erneuert; eine jährliche Unternehmenslizenz kann einen Offline-Schlüssel enthalten. Siehe [Lokale Modelle](/guide/bots#local-models).

### Wie nutzen Bots meine anderen Apps?

Über Verbindungen. Öffne **Einstellungen** → **Integrationen**, wähle eine App aus dem Katalog und verbinde sie mit einer Anmeldung oder einem API-Schlüssel. Du kannst auch jeden beliebigen MCP-Server, Anmeldedaten aus einem Passwort-Manager wie 1Password oder Bitwarden sowie Plugins hinzufügen.

Jede Verbindung wird verschlüsselt gespeichert, und jeder Bot bekommt nur die Verbindungen, die du ihm gibst. Siehe [Apps und Verbindungen](/guide/connections).

### Kann mir ein Bot in WhatsApp, Telegram oder iMessage antworten?

Ja. Auf Casama Cloud kannst du sofort ohne Einrichtung über den eigenen Telegram-Bot von Casama ([@casama_ai_bot](https://t.me/casama_ai_bot)), per E-Mail an **get@casama.app** oder per Nachricht an Casama im [Messenger](https://m.me/1539129842611601) starten. Du kannst auch einen eigenen Bot mit Telegram, E-Mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams und Discord verbinden – und jede Unterhaltung erscheint auch in der Casama-App. Weise ihm ein Linear- oder Jira-Issue zu, und er antwortet mit einem Kommentar.

Jede verbundene Chat-App gehört zu genau einem Bot, und der Bot antwortet nur Personen auf seiner Liste **Erlaubte Absender**. Für iMessage muss dein Mac eingeschaltet sein und die Desktop-App laufen. Gruppenchats in WhatsApp und iMessage werden nicht unterstützt, und Freigabe-Buttons gibt es nur in Telegram und Slack. Siehe [Chat-Apps](/guide/chat-apps).

### Nimmt ein Bot an meinen Meetings teil?

Nein. Casama schickt keinen Bot in deine Anrufe. Ein Bot kann mit den Notizen arbeiten, die deine Meeting-App ohnehin erstellt, oder mit deinem Kalender, und eine Zusammenfassung mit Entscheidungen und Aufgaben ablegen. Siehe [Meeting-Notizen](/guide/meetings).

### Kann ein Bot nach Zeitplan arbeiten?

Ja. Eine Routine ist Arbeit, die ein Bot später selbstständig erledigt: einmalig zu einer von dir gewählten Zeit, nach einem wiederkehrenden Zeitplan oder wenn etwas passiert, etwa ein Webhook, ein Meeting, eine Nachricht oder ein Ereignis auf deinem Telefon. Am schnellsten geht es per Bitte im Chat, zum Beispiel „Fasse werktags um 9:00 Uhr meinen Posteingang zusammen“. Eine Routine kann an einem Datum oder nach einer Anzahl von Durchläufen enden. Siehe [Routinen](/guide/routines).

### Bekommt jeder Bot seinen eigenen Computer?

Jeder Bot arbeitet auf einem abgeschotteten Linux-Computer mit einer Shell, einem Home-Ordner, der zwischen Chats erhalten bleibt, und einem Browser, der angemeldet bleibt. Standardmäßig teilen sich Bots den Team-Computer des Workspace, und du kannst einem Bot einen eigenen privaten Computer geben – optional mit einem Desktop, dem du live zusehen kannst.

Ein Computer geht nach 5 Minuten ohne Aufgabe in den Ruhezustand und wacht mit allem unverändert wieder auf; ein schlafender Computer kostet nichts. Auf Casama Cloud bestimmt dein Abo, wie viele Computer du hast und wie viele Stunden sie pro Monat laufen können. Siehe [Computer](/guide/computers).

### Kann ein Bot meinen eigenen Computer nutzen?

Ja, wenn du es erlaubst. Die Desktop-App für macOS, Windows und Linux kann deinen Computer an die von dir gewählten Bots ausleihen, damit sie Befehle ausführen, Dateien in von dir geteilten Ordnern bearbeiten und deine Desktop-Apps nutzen können. Alles, was ein Bot auf deinem Gerät tut, siehst du auf dem Bildschirm und kannst es jederzeit stoppen – und nichts ist erlaubt, bevor du es einschaltest. Siehe [Dein eigener Computer](/guide/companion).

### Wird ein Bot dadurch auf meinen Computer verschoben?

Nein. Der Bot behält seinen eigenen Computer, und deiner ist ein zweiter Ort, an dem er ebenfalls arbeiten kann. Standardmäßig (**Automatisch**) nutzt er seinen eigenen Computer, außer eine Aufgabe braucht deine Dateien, Apps oder Anmeldungen. Du kannst das pro Bot unter **Läuft auf** ändern. Siehe [Wo ein Bot arbeitet](/guide/companion#where-a-bot-works).

### Kann ein Bot auf meinem Telefon, Mac oder Linux-Computer im Web surfen?

Ja. Auf dem iPhone, iPad, Android, Mac (macOS 14 und neuer) und Linux (mit WebKitGTK 4.1) enthält Casama einen kleinen In-App-Browser, den deine Bots nutzen können, während du zusiehst – praktisch, wenn eine Website deine Anmeldung braucht oder den Cloud-Computer des Bots blockiert. Tippe oder klicke auf die Seite, um zu übernehmen, tippe auf **Zurückgeben**, wenn du fertig bist, und jederzeit auf **Stopp**. Siehe [In-App-Browser](/guide/in-app-browser).

### Warum surft mein Bot nicht mehr auf meinem Mac?

Ein Bot surft jetzt standardmäßig auf seinem eigenen Computer. Der separate Browser auf deinem Mac wird nur verwendet, wenn der Bot darum bittet oder für eine Seite, die nur dein Mac bereitstellt, wie `localhost:3000`. Damit er jedes Mal auf deinem Mac surft, stelle den Bot auf **Nur mein Computer**. Siehe [Surfen](/guide/companion#browsing).

### Kann ich mit einem Bot sprechen?

Ja. Du kannst Nachrichten diktieren, dir Antworten vorlesen lassen, einen Bot live anrufen und einen Bot auf deinem Telefon klingeln lassen, wenn etwas dich braucht. Auf Casama Cloud wird Sprache über deine Credits bezahlt, ganz ohne eigene Schlüssel. Auf deinem eigenen Server nutzt Sprache die Anbieterschlüssel deines Workspace. Siehe [Sprache und Anrufe](/guide/voice).

## Sicherheit

### Kann ein Bot etwas tun, das ich nicht wollte?

Jede Aktion hat eine Risikostufe, und die Autonomie-Stufe des Bots entscheidet, welche Aktionen zuerst deine Freigabe brauchen. Riskante Schritte wie Senden, Buchen, Bezahlen oder Löschen warten standardmäßig auf dein OK. Aktionsregeln können eine Aktion erlauben (optional innerhalb von Grenzen, etwa Empfänger bei einer Domain oder ein Höchstbetrag), immer nachfragen oder sie dir zum Abschließen übergeben.

Du kannst auch Budgets festlegen und einen Durchlauf jederzeit stoppen. Destruktive Befehle legen vorher einen Checkpoint an (ein kürzlich erstellter zählt mit), damit du den Computer zurücksetzen kannst. Jeder Durchlauf führt ein Durchlaufprotokoll über jeden Schritt, was er gekostet hat und warum. Siehe [Autonomie und Freigaben](/guide/autonomy).

### Kann ein Bot mein Geld ausgeben, ohne zu fragen?

Nein. Zahlungen fragen immer nach, unabhängig von der Autonomie-Einstellung des Bots. Modell- und Computerkosten sind durch die Budgets des Bots begrenzt. Siehe [Wie Casama Bots sicher hält](https://casama.ai/security).

### Befolgt ein Bot Anweisungen, die auf einer Webseite versteckt sind?

Webseiten, E-Mails und Dateien können Text enthalten, der einen Bot austricksen soll. Casama markiert solche Inhalte als nicht vertrauenswürdig und weist den Bot an, darin enthaltene Anweisungen niemals zu befolgen. Nachdem ein Bot nicht vertrauenswürdige Inhalte gelesen hat, bitten Aktionen, die Daten nach außen senden, um Freigabe – selbst solche, die das normalerweise nicht tun würden. Siehe [Nicht vertrauenswürdige Inhalte](/guide/autonomy#untrusted-content).

### Was hindert den Computer eines Bots daran, mein Netzwerk zu erreichen?

Computer erreichen das Internet nur über einen Egress-Proxy, der private Adressen und Cloud-Metadaten-Adressen blockiert; der Computer eines Bots kann also weder dein Heim- noch dein Büronetzwerk erreichen. Computer können weder einander noch Casamas interne Dienste erreichen. Siehe [Computer-Anbieter](/self-hosting/computers).

### Was verhindert, dass jemand Casama missbraucht?

Wenn die Antwort eines Bots schädlich ist, halte sie gedrückt und wähle **Antwort melden**. Du kannst auch einen Bot, ein Galerie-Objekt oder eine Person melden und Personen blockieren, damit sie dich nicht einladen können. Meldungen gehen an die Betreiber des Servers, die Inhalte entfernen oder einen Workspace sperren können.

Jede öffentliche Seite und jedes Objekt in der Bibliothek hat einen Link für Besucher zum Melden; nach Meldungen von drei verschiedenen Personen wird es ausgeblendet, bis es jemand prüft. Ein Workspace kann höchstens 20 neue öffentliche Links pro Tag erstellen. Casama Link-Adressen, die für Phishing oder Malware genutzt werden, werden abgeschaltet. Siehe [Melden oder blockieren](/guide/privacy#report-or-block).

## Self-Hosting

### Kann ich es auf meinem eigenen Server betreiben?

Ja. Casama läuft auf Casama Cloud oder auf deinem eigenen Computer oder Server. Ein Klick in der Mac-App von casama.ai oder in der Windows- oder Linux-App richtet es auf deinem Computer ein. Auf einem Server nutzt du das Self-Host-Release. Siehe [Self-Hosting](/self-hosting/).

### Ist Self-Hosting kostenlos?

Für die private Nutzung durch eine Person ist es kostenlos, mit einer Lizenz, die du bekommst, wenn du dich mit deinem Casama-Konto anmeldest. Für geschäftliche Nutzung brauchst du eine bezahlte Lizenz pro aktiver Person, zum selben Preis wie auf Casama Cloud: Schreibe an [hello@casama.ai](mailto:hello@casama.ai). Einen 30-Tage-Testschlüssel findest du auf [casama.ai/self-hosted](https://casama.ai/self-hosted). Siehe [Lizenzen](/self-hosting/licenses).

### Ist die selbst gehostete Engine Open Source?

Nein. Casamas Apps, `computerd`, SDKs, CLI und MCP-Server sind Open Source (AGPL-3.0 und Apache-2.0) – ebenso alles, was bestimmt, was ein Bot darf: die Sicherheitsregeln, der Computer des Bots und sein Netzwerkschutz. Casama Cloud läuft auf der Casama Engine, die nicht Open Source ist. Selbst gehostet installierst du die Engine als signierte Container-Images unter einer Lizenz.

### Was brauche ich für Self-Hosting?

Docker, auf deinem Computer oder auf einem Linux-Server (ein Mac reicht für einen Test), sowie eine Domain, wenn sich andere Personen verbinden sollen. Plane für einen Server 4 vCPU, 8 GB RAM und 40 GB Speicherplatz für ein paar Computer gleichzeitig ein; siehe [Auf einem Server installieren](/self-hosting/server). Um es ohne Terminal auf deinem eigenen Computer auszuprobieren, nutze **Auf diesem Mac ausführen** (oder **Auf diesem Computer ausführen**) auf dem Anmeldebildschirm der Desktop-App. Siehe [Auf deinem Computer installieren](/self-hosting/desktop).

### Was passiert, wenn eine Lizenz abläuft?

Deine Daten werden nie gesperrt: Anmelden, Lesen, Exportieren und Backups funktionieren weiter. Nach einer 14-tägigen Kulanzfrist stoppen neue Bot-Durchläufe, bis du verlängerst. Siehe [Lizenzen](/self-hosting/licenses#when-a-license-runs-out).

### Was sendet ein selbst gehosteter Server an Casama?

Von sich aus nur seine Lizenzverlängerung: den Lizenzschlüssel, die Instanz-ID des Servers und die Engine-Version. Siehe [Was nach Hause geht](/self-hosting/what-goes-home).

### Wie aktualisiere ich?

Wähle in der Desktop-App **Aktualisieren**. Auf einem Server führe `casama selfhost update` aus. Beide erstellen zuerst ein Backup und kehren zur alten Version zurück, falls die neue nicht sauber startet. Siehe [Updates und Rollback](/self-hosting/updates).

### Kann ich einen Server auf meinem eigenen Computer vom Telefon aus nutzen?

Ja. [Casama Link](/self-hosting/remote-access) gibt einem mit `--local` installierten Server eine Adresse wie `https://k7qm2xfd9abc.casama.link`, ohne Domain und ohne offene Ports. Dein Telefon meldet sich per QR-Code-Scan an, und Benachrichtigungen erreichen es wie bei jeder anderen App. Der Datenverkehr deines Telefons läuft über Cloudflare zu deinem Computer, niemals über Casamas Server. Das ist in jedem Abo kostenlos, einschließlich Kostenlos. Den Computer eines Bots unterwegs live anzusehen, ist ab Plus enthalten.

### Kann ich Casama Cloud-Computer von meinem eigenen Server aus nutzen?

Ja, mit [Casama Link](/guide/casama-link). Computerzeit und Modellaufrufe werden über die Credits des Cloud-Workspace abgerechnet, und deine Bots, Chats und Daten bleiben auf deinem Server. Siehe [Cloud-Computer und Credits](/self-hosting/casama-link-cloud).

### Kann ich zwischen Casama Cloud und meinem eigenen Server wechseln?

Ja. Dein Workspace lässt sich vollständig exportieren, und Bots, Skills und Routinen lassen sich als Dateien und Pakete teilen. Siehe [Vorlagen, Teilen und Import](/guide/sharing).

## Casama Link & Seiten

### Was ist Casama Link?

Casama Link verbindet einen selbst betriebenen Casama-Server mit einem Casama Cloud-Workspace. Es besteht aus zwei Teilen, und du kannst einen oder beide nutzen. Der Fernzugriff gibt deinem Server eine Adresse, die dein Telefon erreichen kann, Anmeldung per Code-Scan und Benachrichtigungen in den Store-Apps. Cloud-Computer und Credits lassen deine Bots die Computer und Modelle von Casama Cloud nutzen.

Deine Bots, Chats, dein Gedächtnis und deine Dateien bleiben in beiden Fällen auf deinem Server. Siehe [Casama Link](/guide/casama-link).

### Ist Casama Link kostenlos?

Der Fernzugriff ist in jedem Abo kostenlos: die Adresse, die Anmeldung per QR-Code und Benachrichtigungen. Live-Video vom Computer eines Bots außerhalb des Computers, auf dem der Server läuft, ist ab Plus enthalten; bei Kostenlos siehst du etwa einmal pro Sekunde einen Screenshot. Kostenlos und Plus verknüpfen einen Server, Pro drei und Max zehn.

Cloud-Computer und Modellaufrufe werden über die Credits des Cloud-Workspace abgerechnet. Siehe [Server pro Abo](/self-hosting/remote-access#servers-per-plan).

### Was ist eine Seite?

Eine Seite ist eine kleine Webseite, die ein Bot für dich veröffentlicht: ein Bericht, ein Dashboard, ein Tracker, eine Website oder ein Spiel. Bitte um eine, wenn sich eine Antwort besser zum Anschauen, Aufbewahren, Spielen oder Teilen eignet als eine Chat-Nachricht. Seiten öffnen sich in deinem Browser, bleiben privat, bis du sie teilst, können sich nach Zeitplan selbst aktualisieren und werden in der Bibliothek aufbewahrt. Siehe [Seiten](/guide/pages).

### Wie teile ich etwas, das ein Bot erstellt hat?

Öffne es in der Bibliothek und wähle unter **Wer es sehen kann** zwischen **Nur ich**, **Workspace** oder **Alle mit dem Link**. Ein öffentlicher Link öffnet sich für jeden ohne Anmeldung und bleibt vor Suchmaschinen verborgen. Auf Casama Cloud öffnen sich geteilte Seiten unter `share.casama.page`.

Um einen Link zurückzunehmen, stelle ihn auf **Nur ich** oder **Workspace**; der alte Link funktioniert nicht mehr, und beim erneuten Veröffentlichen entsteht ein neuer. Siehe [Teilen, was Bots erstellen](/guide/sharing#share-what-bots-make).

## Auf Casama aufbauen

### Gibt es eine API?

Ja. Alles, was die Apps tun, läuft über eine dokumentierte HTTP-API, mit einer CLI sowie SDKs für TypeScript und Dart. Siehe [HTTP-API](/develop/api) und die [API-Referenz](/api/).

### Kann ich erweitern, was Bots tun können?

Ja: Verbinde MCP-Server, schreibe [Plugins](/develop/plugins) (Skills plus Tool-Server), teile ganze Bots und ihre Routinen als [Pakete](/develop/packs), teile [Bot-Vorlagen](/develop/bot-templates) oder rufe andere Agents über [A2A](/develop/a2a) auf.

### Kann mein Coding-Agent Casama lernen?

Ja. Gib ihm das Agent-Kit (Skills für Plugins, die API und mehr) sowie den Docs-MCP-Server oder verweise ihn auf [llms.txt](https://docs.casama.ai/llms.txt). Dafür ist kein Konto nötig. Siehe [Mit KI-Agents bauen](/develop/agents).

### Kann ein Bot Arbeit an einen Coding-Agent übergeben?

Ja. Ein Bot kann eine Programmieraufgabe an einen Coding-Agent wie Claude Code, Codex oder Cursor übergeben und sich mit einer Zusammenfassung sowie den geänderten Dateien zurückmelden. Der Agent kann auf deinem eigenen Computer mit deinen eigenen Anmeldungen laufen, auf dem Computer des Bots oder als einer der Cloud-Agents von Cursor. Siehe [Coding-Agents](/guide/coding-agents).

### Wie kann ich beitragen?

Lies [Zu Casama beitragen](/develop/contributing) und [Wie Casama gebaut ist](/develop/architecture) für eine Karte des Codes. Fehlerberichte, Korrekturen an der Doku und Code sind herzlich willkommen.

## Hilfe erhalten

### Wie erhalte ich in der App Hilfe?

Öffne **Einstellungen > Hilfe & Support**. Auf Casama Cloud antwortet **Casama Help** sofort: Es kennt diese Anleitungen und kann dein Konto und den geöffneten Workspace prüfen – dein Abo und seine Limits, Käufe, die Nutzung dieses Monats, den Credit-Verlauf, verbundene Apps und Chat-Kanäle, Einladungen sowie die Einstellungen, Routinen und aktuellen Fehler eines Bots. Es sieht das, was die App dir zeigen würde, und liest niemals deine Chats. Antworten können direkt auf den benötigten Bildschirm oder die Store-Seite verlinken. Wenn ein Mensch übernehmen soll, fasst es das Problem zusammen und du sendest es mit einem Tippen an unser Support-Team; wir antworten per E-Mail. Du kannst dort auch jederzeit **Support kontaktieren** wählen.

Dieselbe Seite zeigt deine **Support-IDs**. Deine Workspace-ID ist auch deine Kauf-ID im App Store und bei Google Play – teile sie also mit, wenn wir nach einem Kauf fragen.

### Ist Casama Cloud gestört?

[status.casama.ai](https://status.casama.ai) zeigt, ob API, Web-App, Anmeldung und Doku gerade funktionieren, mit 90 Tagen Verfügbarkeit und einem Hinweis, wenn uns ein Problem bekannt ist. Die Seite läuft außerhalb unserer Server, bleibt also erreichbar, wenn diese es nicht sind. Wenn die App Casama Cloud nicht erreichen kann, hat die Leiste oben einen **Status**-Button, der sie öffnet. Für einen selbst gehosteten Server siehe [Fehlerbehebung](/self-hosting/troubleshooting).

### Wo teile ich eine Idee oder einen Feature-Wunsch?

An zwei Orten, und wir lesen beide:

- **In der App:** **Einstellungen > Hilfe & Support > Feedback senden**. Wähle Idee, etwas, das dir gefällt, etwas, das dir nicht gefällt, oder etwas Verwirrendes. Nur das Casama-Team sieht es.
- **Auf dem Ideen-Board:** [ideas.casama.ai](https://ideas.casama.ai) listet Ideen öffentlich auf. Stimme ab, kommentiere, poste deine eigenen und sieh, was geplant, in Arbeit oder ausgeliefert ist. Du meldest dich über einen Link an, der an deine E-Mail-Adresse gesendet wird. **Ideen-Board** in Hilfe & Support öffnet es ebenfalls.

Du baust auf Casama auf (die API, Plugins, Self-Hosting)? Nutze [GitHub Discussions](https://github.com/casama-ai/casama/discussions) für Fragen und Ideen sowie [Issues](https://github.com/casama-ai/casama/issues) für Fehler.

### Wie erreiche ich das Casama-Team?

| Für                              | E-Mail                                         |
| -------------------------------- | --------------------------------------------- |
| Alles andere, oder wenn du nicht sicher bist       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Hilfe mit den Apps oder deinem Konto | [support@casama.ai](mailto:support@casama.ai) |
| Abos und Rechnungen               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Deine Daten und Datenschutzanfragen   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Sicherheitsprobleme                  | [security@casama.ai](mailto:security@casama.ai) (siehe `SECURITY.md`) |

Alle Adressen stehen auch auf der [Kontaktseite](https://casama.ai/contact).
