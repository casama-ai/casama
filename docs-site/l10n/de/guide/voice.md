# Sprache und Anrufe

Sprich mit deinen Bots, statt zu tippen. Diktiere Nachrichten, lass dir Antworten vorlesen, ruf einen Bot live an und lass einen Bot bei dir anrufen, wenn etwas dich braucht. Bots können auch gesprochenes Audio für dich erstellen, etwa ein Voiceover.

Auf Casama Cloud läuft Sprache über die eigenen Schlüssel von Casama und wird aus deinen [Credits](/guide/usage#credits) bezahlt, daher musst du keine Schlüssel hinzufügen und keine Sprachanbieter auswählen. Hast du keine Credits mehr, nutzt das Diktieren stattdessen die Spracherkennung deines Geräts. Der Rest dieses Abschnitts gilt für selbst gehostete Server, auf denen Sprache über die eigenen Anbieterschlüssel deines Workspace läuft (oder über Schlüssel, die die Server-Admins für alle eingerichtet haben).

## Welche Schlüssel du brauchst

Füge Schlüssel unter **Einstellungen** → **Modellschlüssel** → **Schlüssel hinzufügen** hinzu.

| Funktion                      | Braucht                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Diktieren                    | Einen OpenRouter-Schlüssel oder den gemeinsamen des Servers                                      |
| Vorlesen                   | Einen OpenRouter-Schlüssel oder den gemeinsamen des Servers                                      |
| Gesprochenes Audio, das ein Bot erstellt     | Einen OpenRouter-Schlüssel oder den gemeinsamen des Servers                                      |
| Live-Anrufe                   | Einen Google-AI-Schlüssel (Gemini), der nur für Anrufe genutzt wird. Auf Casama Cloud enthalten und auf Servern, deren Admins einen serverweiten Schlüssel eingerichtet haben |
| Bot ruft dein Handy an         | Einen Google-AI-Schlüssel für den Anruf, plus auf dem Server eingerichtete Push-Benachrichtigungen für iOS und Android |
| Aktivierungswort                    | Kein Schlüssel: Es läuft auf deinem Gerät                                                     |

Jede Minute, jede Sekunde und jedes Zeichen Sprache wird unter [Nutzung](/guide/usage) erfasst. Mit deinen eigenen Schlüsseln rechnet der Anbieter über dein eigenes Konto ab.

## Eine Nachricht diktieren

1. Tippe in einem Chat im Nachrichtenfeld auf **Diktieren**. Erlaube beim ersten Mal den Zugriff auf das Mikrofon.
2. Sprich und tippe dann auf **Stoppen und transkribieren**.
3. Der Text landet im Nachrichtenfeld. Bearbeite ihn bei Bedarf und sende ihn dann.

Das Diktieren nutzt Whisper Large V3 Turbo über OpenRouter: den OpenRouter-Schlüssel des Workspace oder, wenn der Workspace keinen hat, den gemeinsamen des Servers.

Fällt der Diktierdienst aus oder ist er nicht verfügbar, greift die App auf die Spracherkennung deines Geräts zurück, sofern das Gerät eine hat.

## Eine Antwort vorlesen lassen

Öffne die Aktionen einer Bot-Nachricht und wähle **Vorlesen**. Das nutzt Gemini 3.8 Flash-Lite TTS über OpenRouter, mit dem OpenRouter-Schlüssel des Workspace oder dem gemeinsamen des Servers. Das Audio wird pro Nachricht und Stimme gespeichert, sodass erneutes Abspielen den Anbieter nicht noch einmal aufruft.

## Die Stimme eines Bots wählen

Vorlesen und Anrufe nutzen immer Gemini-Stimmen, und das Diktieren nutzt immer Whisper, daher gibt es keinen Dienst auszuwählen.

1. Öffne **Bot-Profil** → **Stimme**.
2. Gib optional eine **Stimmen-ID** ein: eine der integrierten Stimmen von Gemini, etwa Kore oder Puck. Lass das Feld leer für Kore.
3. Tippe auf **Speichern**.

## Bots, die gesprochenes Audio erstellen

Bitte einen Bot um eine Erzählung, ein Voiceover, ein Podcast-Intro oder eine mit einer Stimme vorgelesene Nachricht, und er kann das Audio selbst erstellen.

- Er wandelt bis zu 4.000 Zeichen pro Clip in Sprache um, mit einer Gemini-Stimme wie Kore, Puck oder Charon. Für längere Stücke erstellt er mehrere Clips und fügt sie auf seinem Computer zusammen.
- Das Audio wird unter der Antwort des Bots abgespielt. Es wird auf dem Computer des Bots gespeichert, wenn er einen hat, und in der [Bibliothek](/guide/library) aufbewahrt.
- Bei der Standard-Autonomie fragt der Bot dich, bevor er Audio erstellt.
- Er nutzt denselben Sprachdienst wie das Vorlesen (Gemini 3.8 Flash-Lite TTS über OpenRouter) und wird unter [Nutzung](/guide/usage) genauso erfasst. Auf Casama Cloud wird es aus Credits bezahlt.

Musik und Soundeffekte werden nicht unterstützt.

## Einen Bot live anrufen

Live-Anrufe und Telefonanrufe nutzen **Gemini Live**, mit dem Google-AI-Schlüssel des Workspace oder, wenn der Workspace keinen hat, dem eigenen Google-Schlüssel des Servers. Die Stimme des Bots ist eine der integrierten Stimmen von Gemini (standardmäßig Kore).

1. Tippe in einem Chat auf **Sprachanruf starten** (das Telefonsymbol in der Kopfzeile).
2. Der Bot nimmt ab und spricht zuerst, wie jemand, der ans Telefon geht: Er grüßt dich, mit deinem Namen, wenn er ihn kennt, und fragt, was er tun kann. Dann sprich. Nutze **Mikro aus** und **Auflegen** wie bei einem Telefonat.

Auf Casama Cloud sind Anrufe enthalten und werden aus Credits bezahlt; ein Workspace ohne Credits sieht stattdessen die Bezahlschranke. Auf einem selbst gehosteten Server ohne Schlüssel für Live-Anrufe sagt der Anrufbildschirm das, mit **Kostenlosen Schlüssel von Google holen** (Google AI Studio) und **Google-KI-Schlüssel hinzufügen** (öffnet **Modellschlüssel** mit Google ausgewählt). Nur Inhaber und Admins können Schlüssel hinzufügen.

### Einen Anruf weiterlaufen lassen, während du die App nutzt

Ein Anruf läuft weiter, wenn du den Anrufbildschirm verlässt. Geh zurück, wechsle den Tab, öffne einen anderen Chat oder tippe auf einen Link, und der Anruf läuft weiter.

- **Auf Handys** schrumpft der Anruf zu einer Blase mit dem Gesicht des Bots, die über jedem Bildschirm schwebt. Ein Ring darum pulsiert mit der Stimme des Bots, und der Timer des Anrufs steht darunter.
  - Zieh sie an eine beliebige Stelle. Sie rastet an der nächsten Seite ein und merkt sich, an welcher.
  - Tippe darauf, um zum Anruf zurückzukehren.
  - Halte sie gedrückt für **Mikro aus** und **Anruf beenden**.
  - Ein durchgestrichenes Mikrofon bedeutet, dass du stummgeschaltet bist. Ein gelber Punkt bedeutet, dass der Bot für etwas dein OK braucht.
- **In breiten Fenstern** (Mac, Web und Tablets im Querformat mit Seitenleiste) dockt der Anruf stattdessen unten in der Seitenleiste an: der Bot, der Timer, **Mikro aus** und **Anruf beenden**. Klicke darauf, um den Anruf zu öffnen.
- Der Anrufbildschirm hat in seiner Kopfzeile eine Schaltfläche **Minimieren**, die dasselbe tut wie Zurückgehen.
- Der Chat, zu dem der Anruf gehört, zeigt oben eine Leiste: „Im Anruf mit Ava, zum Zurückkehren tippen“.
- Solange der Anrufbildschirm auf einem Handy offen ist, bleibt der Bildschirm an.

Du kannst jeweils nur in einem Anruf sein. Rufst du einen zweiten Bot an, fragt die App **Anruf mit Ava beenden und Max anrufen?**: **Beenden und anrufen** speichert den ersten Anruf und startet den zweiten. Rufst du denselben Bot erneut an, öffnet sich einfach sein Anruf. Ruft dich ein Bot während eines Anrufs an, beendet das Annehmen zuerst den laufenden Anruf; am Desktop heißt die Annehmen-Schaltfläche im Banner **Beenden und annehmen**.

### Wenn der Bot während eines Anrufs an etwas arbeitet

Bitte während eines Anrufs um etwas Größeres („buch den Zahnarzt“, „such einen Flug am Freitag“), und der Bot startet es als Aufgabe im Chat und spricht weiter mit dir.

- Eine Karte **Arbeitet daran** und ein Streifen unter dem Namen des Bots („Arbeitet an: Flug suchen · 0:42“) bleiben, solange sie läuft. Tippe auf den Streifen, um zuzusehen.
- Der Anruf legt wegen Stille nicht auf, solange eine Aufgabe läuft oder auf dich wartet.
- Wenn die Aufgabe fertig ist, fehlschlägt oder dich braucht, sagt der Bot es dir und wartet, bis niemand spricht. Braucht er dein OK, stehen **Erlauben** und **Nicht jetzt** direkt auf seiner Karte.
- **Bei der Arbeit zusehen:** Nutzt die Aufgabe den Computer des Bots, erscheint im Anruf ein kleines Livebild seines Bildschirms (in breiten Fenstern neben dem Anruf). Tippe darauf, um den Bildschirm in voller Größe zu sehen und zu übernehmen; der Anruf läuft in der Blase weiter, und ein Tippen auf die Blase bringt dich zurück. Das kleine Bild aktualisiert sich einmal pro Sekunde; Video startet erst, wenn du es in voller Größe öffnest.
- Sag **„hör auf damit“**, um zu stoppen, was der Bot in diesem Anruf gestartet hat, oder **„zeig mal“**, um seinen Bildschirm zu sehen.
- Nachdem du aufgelegt hast, listet die Karte des Anrufs auf, was darin gestartet wurde, jeweils mit einem Link zu dem, was es getan hat.

### Nach einem Anruf

Ein Anruf erscheint in seinem Chat als eine Karte statt als Blase für jeden Satz:

- **Worum es ging:** eine Zusammenfassung in ein bis drei Sätzen, die der Bot ein paar Sekunden nach dem Auflegen schreibt. Anrufe unter 30 Sekunden bekommen keine.
- **Nächste Schritte:** Dinge, von denen gesagt wurde, dass sie als Nächstes passieren. **Machen** übergibt einen davon dem Bot als normale Chat-Anfrage; das ✕ legt ihn beiseite. Nichts startet, bevor du tippst.
- **Im Anruf erledigt:** Aufgaben, die der Bot gestartet hat, und kleine Dinge, die er während des Gesprächs erledigt hat, etwa sich einen Fakt merken, eine Erinnerung einrichten oder etwas nachschlagen. Tippe auf einen Eintrag, um ihn zu öffnen.
- **Transkript:** Tippe auf **Transkript**, um den Anruf Wort für Wort in der Karte zu lesen. Lange Anrufe öffnen sich in einem Panel, in dem du suchen und kopieren kannst.
- **Zurückrufen** ruft den Bot im selben Chat erneut an, sodass er sich erinnert, worüber ihr gerade gesprochen habt. Es ist die Hauptschaltfläche, wenn der Anruf abgebrochen ist oder du den Anruf des Bots verpasst hast.
- **⋯** kopiert oder teilt den ganzen Anruf oder löscht ihn (die Karte und ihr Transkript).

Solange ein Anruf läuft, zeigt seine Karte **Im Anruf** mit dem zuletzt Gesagten und **Zurück zum Anruf**. Ein verpasster Anruf des Bots hinterlässt eine Karte mit dem Grund für den Anruf.

Die Zusammenfassung nutzt ein wenig vom kleinen Modell des Bots, wie die Startvorschläge in einem leeren Chat. Um sie für einen Bot auszuschalten: Einstellungen des Bots > **Stimme** > **Anrufe zusammenfassen**.

### Anrufe bei ausgeschaltetem Bildschirm

Ein Anruf läuft wie ein Telefonat weiter, wenn du das Handy sperrst oder die App wechselst.

- **iPhone:** Der Anruf erscheint in der grünen Pille und auf dem Sperrbildschirm, wie jeder Anruf. Schalte das Mikrofon dort stumm oder beende den Anruf, oder nutze die Tasten deiner AirPods oder deines Headsets. (Auf dem chinesischen Festland, wo Apple das nicht erlaubt, läuft der Anruf trotzdem im Hintergrund weiter, ohne die Steuerung auf dem Sperrbildschirm.)
- **Android:** Eine Anrufbenachrichtigung zeigt den Bot, die Dauer des Anrufs, **Mikro aus** und **Anruf beenden**. Tippe darauf, um zum Anruf zurückzukehren.
- **Sperrbildschirm und Dynamic Island des iPhone:** Der Anruf erscheint auch dort, mit dem Bot, dem Timer und dem, woran der Bot arbeitet. Ab iOS 17 hat er **Mikro aus** und **Anruf beenden**; tippe darauf, um zum Anruf zurückzukehren.
- **Menüleiste des Mac:** Die Menüleiste zeigt den Namen des Bots und die Dauer des Anrufs. Ihr Menü hat den Anruf ganz oben, mit **Mikro aus**, **Anruf beenden** und **Anruf zeigen**.
- **Ein anderer Anruf kommt rein** (ein Telefonanruf, FaceTime, Siri oder ein Wecker): Dein Anruf wird gehalten. Der Bot wartet still, und wenn du zurück bist, macht er weiter. Der Timer zeigt währenddessen „Gehalten“.
- **Kopfhörer abziehen** schaltet den Anruf auf den Lautsprecher um; er endet nicht.
- **Netzwerkwechsel** (WLAN verlassen) zeigt kurz „Verbinde erneut“, dann geht der Anruf weiter.
- **Im Web** läuft der Anruf in einem Hintergrund-Tab weiter, und der Titel des Tabs zeigt „Im Anruf“ mit der Zeit.
- Wenn du die App wegwischst, endet der Anruf. Was gesagt wurde, ist bereits gespeichert.

Ein Anruf in einem bestehenden Chat weiß, wie dieser Chat verlaufen ist: Der Bot hört die letzten Nachrichten (getippt oder gesprochen; bis zu 20, etwa 600 Tokens, lange werden gekürzt), bevor er abnimmt, sodass du dort weitermachen kannst, wo du aufgehört hast.

### Der Anrufbildschirm

Der Bot erscheint als sein Casama-Wolkenmaskottchen, animiert für den Anruf. Bots ohne Maskottchen-Symbol erscheinen als lavendelfarbene Casama-Wolke.

- Während du sprichst, hört es zu: ein sanftes Lächeln, Blinzeln, Blicke und ein Nicken.
- Während es spricht, bewegt sich sein Mund, es hüpft ein wenig, und seine Kugel pulsiert. Mit seiner Stimme wird es etwas größer.
- Es verblasst, wenn du stummschaltest, und wird grau, wenn der Anruf abbricht.
- Auf Handys laufen Anrufe über den Lautsprecher. Tippe auf die Audio-Schaltfläche (**Lautsprecher**), um auf die Hörmuschel (**Telefon**) umzuschalten. Sind Bluetooth- oder kabelgebundene Kopfhörer verbunden, werden sie zur Auswahl aufgelistet.
- **Untertitel** zeigt die letzten Zeilen des Gesprächs unter der Kugel. Schalte sie aus, um nur die Kugel zu sehen; die Wahl wird auf dem Gerät gespeichert.
- Ist in deinen Systemeinstellungen „Bewegung reduzieren“ eingeschaltet, bleibt das Maskottchen still.

Gut zu wissen:

- Bevor der Bot ein Tool nutzt, sagt er es („Ich schau mal nach“), damit es im Anruf nicht still wird. Ein Tool, das länger als etwa 12 Sekunden braucht, gibt sein Ergebnis an den Chat, und der Bot sagt es dir.
- Jedes Tool erscheint als Karte über den Untertiteln, in einfachen Worten mit seinem Thema („Sucht im Web“, „beste Zeit, um einen Farn umzutopfen“). Sie dreht sich, solange es läuft, zeigt ein Häkchen, wenn es fertig ist, und klappt sich dann weg. Karten, die länger dauern, zählen die Sekunden.
- Braucht eine Aktion dein OK, fragt ihre Karte direkt dort: Tippe auf **Erlauben** oder **Nicht jetzt**, ohne den Anruf zu verlassen. Der Bot hört deine Antwort und macht weiter.
- Der Bot behält den Anfang seiner Persona (die ersten 1.500 Zeichen) und eine kleine Auswahl an Tools, die zum Sprechen passen: Gedächtnis, Wissen, Websuche, Notizen an dich, Erinnerungen und Routinen, Tickets, Nutzung und deine Gerätedaten. Jeder Tool-Aufruf läuft mit den normalen Freigaben des Bots. Braucht eine Aktion deine Freigabe, sagt der Bot es dir, und du gibst sie in der App frei.
- Für größere Aufgaben, alles, was seinen Computer, Dateien, den Browser oder verbundene Apps braucht, startet der Bot die Aufgabe im Chat und sagt es dir. Sie läuft im Hintergrund mit allen Tools des Bots, und das Ergebnis erscheint in der Unterhaltung. Eine Routine ändern oder löschen und etwas auf Änderungen beobachten läuft genauso.
- In einem langen Anruf behält der Bot die letzten Minuten im Kopf: Nach etwa fünf Minuten Gespräch fällt der älteste Teil weg. Alles Gesagte wird trotzdem im Chat gespeichert.
- Damit der Bot bestimmte Tools verbundener Apps live nutzen kann, etwa ein GitHub-Issue anlegen, während ihr sprecht, öffne die Einstellungen des Bots → **Stimme** → **Tools bei Anrufen** und hake sie an. Jedes hinzugefügte Tool geht in jeden Anruf mit und erhöht so die Kosten jedes Anrufs etwas; wähle nur die, die du per Sprache nutzen wirst.
- Ein Anruf, in dem eine Minute lang keine Seite spricht, endet von selbst, damit ein vergessener Anruf nicht weiterläuft. Er wartet, solange eine Aufgabe läuft, die er gestartet hat.
- Ein Anruf dauert höchstens eine Stunde. Etwa eine Minute vorher sagt dir der Bot, dass er bald auflegen muss; zur vollen Stunde verabschiedet er sich, der Anruf schließt ohne erneute Verbindung, und die übliche Zusammenfassung landet im Chat.
- Bei einem Anruf, der aus den Credits deines Workspace bezahlt wird (oder Kontingenten oder Budgets unterliegt), prüft der Server vor dem Start (und begrenzt einen Workspace auf 3 gleichzeitig offene abrechenbare Anrufe) und überwacht dann während des Anrufs alle 20 Sekunden den Spielraum. Etwa eine Minute bevor die Credits, das tägliche oder monatliche Ausgabenlimit des Workspace oder das Tagesbudget des Bots ausgehen, warnt dich der Bot; ist es erreicht, verabschiedet er sich kurz mit dem Grund, beendet den Anruf sauber ohne erneute Verbindung und postet die Zusammenfassung im Chat. Siehe [Wenn ein Live-Anruf wegen eines Limits endet](/guide/limits#when-a-live-call-ends-for-a-limit).
- Auch der Bot kann auflegen: Verabschiede dich oder sag „das war's“, und er verabschiedet sich und beendet den Anruf, sobald er fertig gesprochen hat. Eine ältere App-Version kann das nicht, daher bittet dich der Bot, auf **Anruf beenden** zu tippen.
- Bei Gemini Live erfasst **Nutzung**, was der Anruf tatsächlich gekostet hat, anhand der Token-Anzahlen, die Gemini meldet; andere Anrufe werden pro Minute geschätzt.
- Du kannst unterbrechen. Sobald du sprichst, hört der Bot auf zu reden und hört zu.
- Das Transkript des Anrufs wird während des Gesprächs Zug um Zug in der Unterhaltung gespeichert, sodass nichts verloren geht, wenn die App sich schließt oder abstürzt. Verschwindet die App mitten im Anruf (weggewischt, Akku leer, dauerhaft kein Netz), beendet der Server den Anruf nach einer Minute und erfasst seine tatsächliche Länge.
- Bildschirm-Tools, etwa das Herumklicken auf dem Desktop des Bots, werden während eines Anrufs nicht angeboten.

## Einen Anruf mit einem Aktivierungswort starten

Am Desktop und unter Android sagst du einen Satz, um einen Live-Anruf mit einem ausgewählten Bot zu starten.

1. Öffne **Einstellungen** → **Aktivierungswort**.
2. Schalte **Auf Aktivierungswort hören** ein.
3. Lege den **Ausdruck** fest: zwei oder drei Wörter, etwa „hey casama“.
4. Wähle **Diesen Bot anrufen**.

Beim ersten Mal lädt die App ein quelloffenes Modell für das Gerät herunter, etwa 18 MB. Das Zuhören findet nur auf deinem Gerät statt, solange Casama geöffnet ist. Nichts wird irgendwohin gesendet, bis der Anruf beginnt. Das Aktivierungswort hört während eines Anrufs nicht zu und beginnt wieder, wenn der Anruf endet.

## Wenn ein Bot dich anruft

<ReelEmbed id="c3" />

Ein Bot kann dich anrufen, wenn etwas eine Unterbrechung wert ist und ein Gespräch besser ist als eine Nachricht. Dein Gerät klingelt wie bei einem normalen Anruf, mit dem Namen des Bots und dem Grund.

| Gerät            | Wie es klingelt                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Der Anrufbildschirm des Systems (CallKit), auch wenn die App geschlossen ist     |
| Android           | Ein Anrufbildschirm im Vollbild, auch wenn die App geschlossen ist         |
| Desktop und Web   | Ein klingelndes Banner über jedem Bildschirm, mit **Annehmen** und **Ablehnen** |

Wenn du annimmst, öffnet sich der Live-Anruf in derselben Unterhaltung, und der Bot spricht zuerst. Die Regeln:

- Es klingelt 45 Sekunden lang. Nimmst du nicht an, bekommst du eine Benachrichtigung mit dem Grund.
- Deine Ruhezeiten gelten. Während der Ruhezeiten klingelt nichts, und du bekommst nach ihrem Ende eine Benachrichtigung mit dem Grund. Siehe [Aufmerksamkeit und Benachrichtigungen](/guide/attention).
- Es klingelt immer nur ein Anruf gleichzeitig für dich.
- Es klingelt auf allen deinen Geräten. Sobald du auf einem annimmst oder ablehnst, hören die anderen auf zu klingeln. Ein iPhone hört nur auf, solange Casama im Hintergrund läuft; sonst läuft sein Klingeln von selbst aus.
- Unter Android erscheint **Anrufe auf dem Sperrbildschirm** unter Einstellungen → App, wenn Android Klingeln im Vollbild ausgeschaltet hat. Ohne diese Einstellung erscheint ein Anruf als Benachrichtigung; **Annehmen** darauf öffnet den Anruf trotzdem.
- Der Bot kann nur die Person anrufen, für die er arbeitet.
- Bots können dich insgesamt höchstens 3-mal am Tag anrufen, und derselbe Bot wartet 30 Minuten, bevor er dich erneut anruft. Über einem dieser Limits klingelt nichts: Du bekommst eine Benachrichtigung mit dem Grund, und der Bot erfährt, warum er nicht anrufen konnte.
- Ein Klingeln, das keines deiner Geräte erreicht hat (kein Handy für Anrufe eingerichtet und kein Computer oder Browser für das Banner geöffnet), zählt für keines der Limits. Der Bot erfährt, dass bei dir nichts zum Klingeln eingerichtet ist, damit er das sagen kann, und du bekommst trotzdem die Benachrichtigung über den verpassten Anruf.
- Klingeln und Benachrichtigungen gehen an das Konto, das auf dem Handy angemeldet ist. Meldest du dich ab, bekommt dieses Handy die Anrufe des alten Kontos nicht mehr; meldest du dich als jemand anderes an, erreicht es sofort das neue Konto, ohne die App neu zu starten.
- Damit ein Bot dich gar nicht mehr anruft, öffne die Einstellungen des Bots und schalte **Darf mich anrufen** aus. Er schickt dann stattdessen eine Benachrichtigung.

Die Person, der der Server gehört, kann die Anruf- und Klingel-Limits in der Admin-Konsole ändern (**Services** → **Call limits**); siehe [Konfiguration](/self-hosting/configuration).

### Server-Einrichtung für klingelnde Handys

Wenn du selbst hostest, brauchen Handys Push-Zugangsdaten auf dem Server:

| Plattform | Einstellungen                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (der `.p8`-Schlüssel, direkt oder als Dateipfad), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (ein Firebase-Dienstkonto, als JSON-Text oder Dateipfad)                     |

`APNS_VOIP_TOPIC` ist standardmäßig `ai.casama.app.voip`. Ohne diese Angaben klingeln Desktop und Web trotzdem über das Banner, solange die App geöffnet ist. Siehe [Konfiguration](/self-hosting/configuration).

## Grenzen

- Live-Anrufe laufen nur über Gemini Live; andere Echtzeit-Sprachanbieter werden nicht unterstützt.
- Nutze bei Gemini Live am Desktop-Computer Kopfhörer, wenn der Bot sich selbst zu hören scheint: Die Echounterdrückung hängt vom Gerät ab.
- Das Aktivierungswort ist unter iOS und im Web nicht verfügbar, und unter Android hört es nur zu, solange die App geöffnet ist.
- Bots können noch keine anderen Nummern anrufen, etwa ein Geschäft.
- Die Anbindungen an Anbieter folgen der öffentlichen Dokumentation des jeweiligen Anbieters und wurden gegen Simulationen getestet, noch nicht gegen jeden echten Anbieter.

## Verwandte Themen

- [Chat](/guide/chat)
- [Aufmerksamkeit und Benachrichtigungen](/guide/attention)
- [Autonomie und Freigaben](/guide/autonomy)
- [Nutzung und Budgets](/guide/usage)
- [Grenzen](/guide/limits)
- [Chat-Apps](/guide/chat-apps)
