# Mit einem Bot chatten

In einem Chat gibst du einem Bot Arbeit und siehst zu, wie sie erledigt wird: seine Antworten, jeden Schritt, den er macht, die Dateien, die er erstellt, und alle Fragen, die er an dich hat. Jeder Bot hat seine eigenen Unterhaltungen, und was er in einem Chat lernt, kann er in den anderen abrufen.

## Eine Unterhaltung beginnen

1. Wähle einen Bot in der Seitenleiste (auf einem Telefon tippst du ihn in **Chats** an).
2. Tippe in das Nachrichtenfeld und sende.

Auf einem Computer öffnet Casama den Chat, den du zuletzt offen hattest, bereit zum Tippen.

Wenn du einen Bot öffnest, landest du in deinem Chat **Allgemein** mit ihm. Dort sprichst du im Alltag mit ihm, und dort meldet sich der Bot: Morgen-Briefings, Ergebnisse von Routinen und Vorschläge landen dort.

Arbeit, die einen eigenen Raum braucht, läuft in einem **Thema**:

- **Ausführen** bei einem Vorschlag öffnet ein Thema, in dem der Bot die Arbeit erledigt, und postet dann ein einzeiliges Ergebnis mit Link zum Thema zurück in Allgemein.
- Um selbst ein Thema zu beginnen, wähle **Neues Thema**.
- Themen, in denen etwas los ist, erscheinen als Chips oben in Allgemein. **Braucht dich** kommt zuerst, dann die, an denen der Bot gerade arbeitet.
- **Alle Themen** listet jedes auf. Themen, die eine Woche ruhen, wandern unter **Älter**.
- Innerhalb eines Themas bringt dich der Chip **Allgemein** zurück.

Neue Themen bekommen einen Titel aus ihren ersten Nachrichten. Um ein Thema umzubenennen oder anzuheften, öffne **Themen** im Menü **Mehr** (**…**) des Chats und nutze das Menü in seiner Zeile: **Umbenennen**, **Anheften** oder **Lösen**. Angeheftete Themen bleiben weit oben, nach Allgemein und allem, was dich braucht, und wandern nie unter **Älter**. Allgemein lässt sich weder umbenennen noch anheften.

Lange Chats bleiben schnell und günstig: Sobald der Verlauf eines Chats etwa 16.000 Tokens überschreitet, behält der Bot den neuesten Teil wörtlich und vom Rest eine Zusammenfassung.

Ein offener Chat bleibt auf jedem Gerät live. Eine Nachricht, die du vom Telefon sendest, erscheint samt der live einlaufenden Antwort des Bots auf deinem Laptop, wenn dort derselbe Chat offen ist, und dasselbe gilt für ein Teammitglied in einem geteilten Chat oder eine Routine, die dort postet. Auch die Bot-Liste aktualisiert sich live, sodass ein auf einem Gerät erstellter Bot auf den anderen erscheint.

Auf dem Desktop und im Web sendet **Enter**, und **Shift+Enter** beginnt eine neue Zeile. Auf Telefonen nutzt du die Senden-Taste. Eine noch nicht gesendete Nachricht wird als Entwurf aufbewahrt, auch im Web, bis du sie sendest oder dich abmeldest.

## Während der Bot arbeitet

Ein Bot sagt zuerst in einer kurzen Zeile, was er vorhat, und arbeitet dann leise, während jedes Tool, das er nutzt (ein Befehl, eine Datei, der Browser, eine Websuche), als Schritt im Chat erscheint. Kurze Fortschrittszeilen nach der ersten werden zurückgehalten, außer es ist eine ruhige Minute vergangen (oder die Notiz ist lang), sodass der Chat aufgeräumt bleibt, während die Schrittliste den Fortschritt zeigt. Bei längeren Durchläufen werden frühere Schritte hinter **… frühere Schritte anzeigen** eingeklappt.

- **Stopp** beendet den aktuellen Durchlauf. Es erscheint anstelle von **Senden**, solange das Nachrichtenfeld leer ist. Eine gestoppte Anfrage bleibt gestoppt: Der Bot nimmt sie bei deiner nächsten Nachricht nicht wieder auf, außer du fragst erneut.
- **Aktivität** (öffne das Menü **Mehr**, dann **Bot-Profil** → **Erweitert** → **Aktivität**) listet jeden Durchlauf des Bots auf. Jeder Durchlauf öffnet ein **Durchlaufprotokoll** mit jedem Ereignis, seinen Kosten und Tokens.
- Schlägt ein Durchlauf fehl, sagt der Chat in einfachen Worten, warum, mit **Details** und **Durchlaufprotokoll öffnen**.
- Verbraucht ein Durchlauf alle seine Schritte oder seine Zeit, antwortet der Bot trotzdem mit dem, was er geschafft hat, was ihn blockiert hat und was er vorschlägt, und unter der Antwort erscheint **Weitermachen**, damit du mit einem Tippen dort weitermachen kannst, wo er aufgehört hat.
- Frag einen Bot aus einem anderen Chat, was er gerade tut, und er weiß über seine Arbeit anderswo Bescheid.

### Mehr senden, während er arbeitet

Du musst nicht warten. Fang in einem Chat mit einem Bot an zu tippen, während er arbeitet, und aus **Stopp** wird **Senden**. Deine Nachricht kommt zum laufenden Durchlauf dazu: Vor seinem nächsten Schritt liest der Bot sie, gekennzeichnet als während der Arbeit gesendet, und entscheidet, ob er sie einbezieht, zu ihr wechselt oder erst fertig macht. Endet der Durchlauf, bevor er deine Nachricht sieht, bekommt die Nachricht einen eigenen Folgedurchlauf.

Gruppenchats funktionieren anders: Dort startet jede Nachricht neue Durchläufe für die Bots, die sie weckt. Siehe [Gruppenchats](/guide/group-chats).

## Dateien anhängen

1. Wähle **Anhängen** und dann **Dateien**, **Fotobibliothek** oder **Foto aufnehmen**. Auf dem Desktop und im Web kannst du Dateien auch in den Chat ziehen oder ein Bild mit **Cmd+V** (macOS) oder **Ctrl+V** einfügen. Unter Android kannst du ein Bild, Video oder eine Datei aus einer anderen App an Casama teilen.
2. Dateien werden sofort nach `~/workspace/uploads` auf dem Computer des Bots hochgeladen. Das Senden wartet, bis sie fertig sind.
3. Schreib deine Nachricht und sende sie.

| Regel | Grenze |
| --- | --- |
| Dateien pro Nachricht | 10 |
| Größe einer Datei | 25 MB |
| Bilder, die zusätzlich Vision-Modellen gezeigt werden | Die ersten 4, jeweils bis 5 MB |

Jedes Modell sieht die Liste der angehängten Dateien (Pfad, Name, Typ und Größe) und kann sie auf seinem Computer öffnen. **Fotobibliothek** gibt es auf Mobilgeräten und macOS, **Foto aufnehmen** auf Mobilgeräten. Ein Bot ohne Computer kann keine Anhänge annehmen. Dateien landen auf dem Standardcomputer des Bots, sonst auf seinem eigenen Computer, sonst auf dem Team-Computer; nie auf einem anderen Computer im Workspace.

## Dateien, die der Bot teilt

Erstellt ein Bot eine Datei, verlinkt er sie über ihren Pfad auf seinem Computer, etwa `[report.md](workspace/report.md)`. Diese Dateien erscheinen unter der Antwort: Bilder (PNG, JPEG, GIF, WebP) als Miniaturen und Dokumente, Daten, Code, Archive, Audio und Video als Dateikarten, bis zu 8 pro Antwort.

Bilder und Videos, die ein Bot generiert, erscheinen von selbst unter seiner Antwort, auch wenn der Bot keinen Computer hat. Videos auf dem Computer eines Bots zeigen ein erstes Bild und ihre Länge, sobald der Computer wach ist; ein Blick darauf weckt nie einen schlafenden Computer.

Casama prüft jede Bild- und Videoanfrage selbst, bevor es sie erstellt, egal welchen Schlüssel oder welches Modell der Bot nutzt: Es erstellt keine sexuellen Inhalte mit Minderjährigen, keine sexuellen oder Nacktbilder echter Menschen (auch nicht aus einem Foto, das du sendest) und keine drastische Gewalt, und der Bot sagt dir, warum.

Tippe auf eine Datei, um die Vorschau zu öffnen, und wähle dann **Öffnen**, **Speichern** oder **Teilen**. Dateien ohne Vorschau lassen sich trotzdem öffnen oder speichern. Alles, was ein Bot auf seinem Computer erstellt, bleibt außerdem in seinen **Dateien**; siehe [Computer](/guide/computers). Dateien, auf die eine Antwort verlinkt, werden auch in der [Bibliothek](/guide/library) aufbewahrt. Verlinkt die Antwort eines Bots auf eine Datei, die es nicht gibt, lässt Casama den Bot die Antwort korrigieren, bevor du sie siehst.

## Bilder und Dokumente ohne Computer bearbeiten

Ein Bot kann aus dem Chat heraus an einem Bild oder Dokument arbeiten, auch wenn er keinen Computer hat oder deinen eigenen Computer nutzt und du keine Ordner geteilt hast. Die neue Kopie erscheint unter seiner Antwort, und das Original bleibt, wie es war.

- **Bilder:** auf einen Ausschnitt oder eine Form zuschneiden (quadratisch, 16:9, 4:5 und so weiter), skalieren, drehen, spiegeln, zwischen PNG, JPEG und WebP umwandeln oder eine kleinere Datei erzeugen. Standort- und Kameradaten werden aus der Kopie entfernt.
- **Dokumente:** den Text einer PDF-, Word- (.docx), CSV-, Markdown-, HTML- oder Textdatei lesen. Gescannte PDFs haben keinen lesbaren Text.
- **PDFs:** PDFs und Fotos zu einem PDF zusammenfügen (Belege, Scans), Seiten behalten, umsortieren oder entfernen, Seiten drehen oder ein PDF in Teile aufteilen.
- **Neue PDF- und Word-Dateien:** Bitte um etwas „als PDF“ oder „als Word-Dokument“, und der Bot schreibt es: Überschriften, Listen, Tabellen, Zitate, Code und Bilder aus dem Chat, mit Seitenzahlen. Chinesisch, Japanisch und Koreanisch funktionieren auch.
- **QR-Codes:** einen für einen Link, Text oder ein WLAN erstellen oder den in einem Foto lesen.

Jede Datei darf bis zu 50 MB groß sein, Bilder bis etwa 50 Megapixel. HEIC-Fotos vom iPhone brauchen den Computer des Bots. Videobearbeitung braucht ebenfalls seinen Computer.

Ein Bot kann auch gesprochene Audios erstellen, etwa einen Voiceover, der unter seiner Antwort abgespielt wird. Siehe [Sprache und Anrufe](/guide/voice#bots-that-make-spoken-audio).

## Interaktive Karten

Für Auswahlen und kurze Formulare kann ein Bot eine interaktive Karte im Chat zeigen, statt dich tippen zu lassen: Tasten, Options-Chips, ein paar Felder. Das Einrichtungsgespräch und der Willkommens-Chat nutzen sie.

- Tippe auf eine Taste oder füll die Felder aus und sende ab. Deine Antwort wird als normale Nachricht gesendet, die zusammenfasst, was du gewählt hast.
- Eine Liste von Antworten ist mit Buchstaben versehen (A, B, C…). Eine Karte mit zwei oder mehr Fragen stellt sie nacheinander: antworte und tippe auf **Weiter** oder **Überspringen**; der letzte Schritt hat die eigene Taste der Karte.
- Eine beantwortete Karte bleibt im Verlauf, abgedunkelt und als **Gesendet** markiert.
- Ein Bot zeigt immer nur eine Karte und wartet auf deine Antwort, bevor er weitermacht.
- Die Senden-Taste eines Formulars kann ausgegraut bleiben, bis die nötigen Felder richtig ausgefüllt sind, etwa ein Name oder eine gültige E-Mail-Adresse. Fahr mit der Maus darüber oder halte sie gedrückt, um zu sehen, was fehlt.
- Eine Karte kann einen Kartenausschnitt zeigen oder ein Video oder einen Audioclip mit einer Wiedergabetaste abspielen.
- Bots fragen auf einer Karte nicht nach Passwörtern oder Schlüsseln, weil das, was du sendest, im Chat bleibt. Sie fragen stattdessen mit einer geschützten Karte, die den Wert in deinen Geheimnissen speichert.
- Links auf einer Karte öffnen sich in deinem Browser, und nur bei Webadressen.
- Kann eine Karte nicht gezeichnet werden, siehst du „Dieser Teil der Antwort konnte nicht angezeigt werden.“

Karten nutzen das offene Protokoll A2UI und werden von der App nativ gezeichnet, in ihrem eigenen Theme. Das Anzeigen einer Karte braucht nie deine Freigabe.

## Einen Skill mit / nutzen

Damit ein Bot sicher einem bestimmten Skill folgt, häng ihn an deine Nachricht an.

1. Tippe `/` in ein leeres Nachrichtenfeld. Die aktivierten Skills des Bots erscheinen unter **Skill anhängen**.
2. Tipp weiter, um zu filtern, und wähle dann einen Skill. Er erscheint als Chip über dem Feld.
3. Schreib deine Nachricht und sende sie.

Der Bot lädt die Anweisungen des Skills, bevor er anfängt. Du kannst bis zu fünf Skills an eine Nachricht anhängen. Siehe [Skills](/guide/skills).

## Bearbeiten und erneut senden

Du kannst eine gesendete Nachricht ändern und die Unterhaltung ab dieser Stelle neu laufen lassen.

1. Halte deine Nachricht gedrückt (oder klick sie mit der Maus rechts an) und wähle **Bearbeiten**.
2. Ändere den Text und sende. Der Bot antwortet auf die neue Fassung.

Die ursprüngliche Fassung und ihre Antworten bleiben erhalten. Nachrichten mit mehr als einer Fassung zeigen Pfeile (**Vorherige Version**, **Nächste Version**), um zwischen ihnen zu wechseln. Anhänge und Skills aus dem Original kommen mit. Nur die angezeigte Fassung erreicht das Modell.

Bearbeiten funktioniert bei deinen eigenen Nachrichten in Chats mit einem Bot und nicht, während ein Durchlauf läuft.

## Aktionen für Nachrichten

Mit einer Maus fährst du über eine Nachricht, um ihre Aktionen in einer kleinen Leiste darunter zu sehen. Ein Rechtsklick fügt sie dem Textmenü hinzu. Auf einem Touchscreen hältst du eine Nachricht gedrückt: Die Blase schrumpft beim Halten ein wenig, dann öffnet sich das Menü.

| Aktion | Was sie bewirkt |
| --- | --- |
| **Kopieren** | Kopiert den Text. |
| **Bearbeiten** | Nur deine eigenen Nachrichten; siehe oben. |
| **Vorlesen** | Liest eine Antwort mit der Stimme des Bots vor. Siehe [Sprache und Anrufe](/guide/voice). |
| **Text auswählen** | Öffnet den Text, damit du einen Teil davon auswählen kannst (nur im Menü). |
| **Teilen** | Öffnet das Teilen-Menü deines Systems. |
| **Neu generieren** | Bei der Antwort eines Bots: stellt dieselbe Frage noch einmal. Die alte Antwort bleibt einen Pfeil entfernt, wie bei einer Bearbeitung. Nur in Chats mit einem Bot. |
| **Nachricht löschen** | Entfernt eine Nachricht für alle im Chat. Die Nachrichten drumherum bleiben. |

Neu generieren und Nachricht löschen sind ausgeblendet, während der Bot arbeitet. Du kannst deine eigenen Nachrichten löschen; die Person, die den Chat begonnen hat, und die Verwalter des Bots können jede Nachricht darin löschen.

## Wann Nachrichten gesendet wurden

Der Chat setzt eine kleine Beschriftung, wo der Tag wechselt („Heute · 15:42“, „Gestern · 9:05“, „Mo., 16. Nov. · 8:15“), und innerhalb eines Tages die Uhrzeit nach einer Pause von einer Stunde oder mehr. Die Uhrzeit einer einzelnen Nachricht steht in ihrem Menü: oben, wenn du sie gedrückt hältst, oder mit der Maus am Ende der Hover-Leiste (fahr über die Uhrzeit für das vollständige Datum). Screenreader lesen die Uhrzeit nach jeder Nachricht vor.

## Reaktionen

Reagiere auf jede Nachricht, deine oder die des Bots, mit einem Emoji:

- **Touch:** Halte eine Nachricht gedrückt und tippe oben im Menü auf eines von 👍 ❤️ 😂 😮 😢 👎 oder auf **+** für ein beliebiges Emoji. Tippe doppelt auf eine Nachricht, um ❤️ zu senden.
- **Maus:** Fahr über eine Nachricht und klick auf den Smiley in ihrer Leiste, oder klick rechts und wähle **Reagieren**.

Jedes Emoji erscheint als Chip unter der Nachricht, mit der Anzahl der Reaktionen; deines ist umrandet. Tippe auf einen Chip, um diese Reaktion hinzuzufügen, oder auf deinen, um sie zurückzunehmen. Halte einen Chip gedrückt (Rechtsklick mit der Maus), um zu sehen, wer reagiert hat, mit einem Tab pro Emoji; tippe dort auf deine eigene Zeile, um deine zu entfernen.

Du hast eine Reaktion pro Nachricht: Wählst du ein anderes Emoji, ersetzt es die alte. Alle im Chat sehen Reaktionen sofort, auf jedem Gerät. Reaktionen senden keine Benachrichtigungen.

**Der Bot sieht sie.** Eine Reaktion startet nie einen Durchlauf; wenn der Bot das nächste Mal in diesem Chat arbeitet, vermerkt sein Verlauf die Reaktionen auf frühere Nachrichten. Ein 👍 oder ❤️ sagt ihm, dass eine Antwort gut ankam; ein 👎 oder 😢 zählt wie eine Korrektur und kann bei einer Antwort, die einen Skill genutzt hat, dazu führen, dass der Bot eine bessere Fassung des Skills vorschlägt (siehe [Skills](/guide/skills)).

**Der Bot reagiert auch ab und zu.** Steckt in deiner Nachricht ein Gefühl (gute Nachrichten, ein Witz, etwas Nettes, etwas Schweres), setzt der Bot vielleicht ein Emoji darauf und schreibt trotzdem seine Antwort. Er wählt das Emoji, das passt, nicht nur eines der sechs schnellen. Eine Nachricht, die keine Antwort braucht, etwa „danke“, bekommt vielleicht nur ein 👍. Die meisten Nachrichten bekommen keine Reaktion: Nachdem er auf eine deiner Nachrichten reagiert hat, lässt der Bot deine nächsten drei in Ruhe. Sag dem Bot, dass er nicht mehr reagieren soll, dann hört er auf und merkt sich das für spätere Chats. In Chats, die aus einer Chat-App kommen, erscheint die Reaktion des Bots auch dort (siehe [Chat-Apps](/guide/chat-apps#reactions)).

## In einem Chat suchen

Öffne das Menü **Mehr** (**…**) und wähle **Im Chat suchen**, oder drück **Cmd+F** (macOS) bzw. **Ctrl+F**. Tippe, um Treffer zu sehen und durch sie zu springen. Die Suche durchsucht die bisher geladenen Nachrichten; scroll nach oben, um ältere zu laden.

## Einen Chat löschen

1. Öffne im Chat das Menü **Mehr** (**…**) und wähle **Chat löschen**. Du kannst einen Chat auch über **Themen** löschen: Nutze das Menü in seiner Zeile. Löschst du Allgemein, wird dein neuestes Thema zu Allgemein.
2. Hat der Bot in diesem Chat Dinge erstellt, zählt die Bestätigung sie auf und bietet **Auch die N hier erstellten Dinge löschen** an. Das ist aus, außer du setzt das Häkchen.
3. Bestätige.

Die Nachrichten, Fotos und Dateien des Chats werden für alle gelöscht, die ihn sehen können. Nutzungsdaten bleiben, und alles, was sich der Bot aus dem Chat gemerkt hat, bleibt in seinem Gedächtnis. Ein gelöschter Chat mit einem Bot beginnt neu; ein gelöschter Gruppenchat bringt dich zurück zu deinen Chats. Du kannst einen Chat nicht löschen, während der Bot darin arbeitet.

Du kannst Chats löschen, die du begonnen hast. Wer einen Bot verwaltet, kann jeden Chat mit ihm löschen. Um alles auf einmal zu leeren, öffne das Profil des Bots und wähle **Alle Chats löschen**; Gruppenchats und Chats, in denen der Bot gerade beschäftigt ist, bleiben unberührt. Um stattdessen eine einzelne Nachricht zu entfernen, nutze **Nachricht löschen** (siehe [Aktionen für Nachrichten](#message-actions)).

## Einen Chat exportieren oder teilen

Das geht vorerst über die [API](/develop/api); die App hat noch keine Taste dafür.

- **Export:** `GET /v1/conversations/{id}/export` lädt den Chat als Markdown herunter oder mit `?format=json` als JSON. Jede Nachricht hat Autor, Uhrzeit, Text und die Namen angehängter Dateien. Er enthält nur die angezeigte Fassung des Chats und nur das, was du sehen kannst.
- **Schreibgeschützter Link:** `POST /v1/conversations/{id}/share` mit `{"public": true}` liefert einen Link, der den Chat allen, die ihn haben, schreibgeschützt zeigt. Anhänge werden mit Namen aufgelistet, aber nicht geteilt. Erneutes Teilen erzeugt einen neuen Link und deaktiviert den alten; `{"public": false}` beendet das Teilen.

Nur die Person, die den Chat begonnen hat, und die Verwalter des Bots können ihn teilen. Ein privater Chat mit persönlichen Daten von deinen Geräten lässt sich nicht teilen.

## Routinen in deinem Chat

Bittest du einen Bot im Chat, etwas später zu tun („erinnere mich in einer Stunde“, „jeden Werktag um 9“), erstellt er eine Routine, ohne dich vorher zu fragen. Die Ergebnisse der Routine kommen in denselben Chat zurück, mit einer Benachrichtigung. Im Verlauf erscheint ein von einer Routine gestarteter Durchlauf als **Routine „…“ ausgeführt** statt als Nachricht von dir.

Routinen aus den Einstellungen und Morgen-Briefings posten in deinen Chat **Allgemein** mit diesem Bot. Siehe [Routinen](/guide/routines).

## Suche

Die Suche findet Nachrichten, Chats, Erinnerungen, Skills, Routinen, Tickets und Dateien im ganzen Workspace.

- **Desktop und Web:** Drück **Cmd+K** (macOS) oder **Ctrl+K**, oder nutze die Suchtaste in der Seitenleiste.
- **Telefone:** die Suchtaste in der Kopfzeile von **Chats**, neben **+**.

Bevor du tippst, schlägt die Suche Ziele vor: **Zuletzt** gesuchte Begriffe (auf diesem Gerät gespeichert), **Wieder einsteigen** mit den Bots, mit denen du zuletzt gesprochen hast, **Braucht dich**, wenn etwas auf dich wartet, und **Gehe zu** für Schnellanfrage, Aufgaben, Skills und Einstellungen.

Ab dem ersten Buchstaben erscheinen passende Bots und Orte unter **Top-Treffer**. Ab zwei Buchstaben kommen die Ergebnisse des Servers dazu, nach Typ gruppiert. Tippe auf einen Chip unter dem Feld (**Alle**, **Chats**, **Erinnerungen**, **Skills**, **Routinen**, **Tickets** oder **Dateien**), um nur diese Art zu durchsuchen; jeder Chip zeigt, wie viele er gefunden hat. Passt nichts, startet **… zu „…“ fragen** eine Schnellanfrage mit dem Bot, mit dem du zuletzt gesprochen hast.

Ergebnisse öffnen das Element selbst: Eine Nachricht öffnet ihren Chat an der richtigen Stelle, eine Erinnerung ihren Editor, eine Routine wird in ihrer Liste hervorgehoben, ein Ticket öffnet sein Blatt, und Dateien öffnen sich in der Vorschau. Auf einem Tablet oder Computer öffnest du ein Ergebnis mit den Pfeiltasten und **Enter**, und **Esc** leert oder schließt. Die Suche umfasst nur Bots und Chats, die du sehen kannst.

Die Dateisuche durchsucht Namen und Inhalte unter `~/workspace` auf bis zu drei wachen Computern. Schlafende Computer werden für eine Suche nicht geweckt; starte einen, um seine Dateien einzubeziehen. Mit eingeschalteter Verschlüsselung ruhender Daten findet die Suche Titel und Bedeutung, aber keine exakten Wörter in verschlüsseltem Text. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Tastenkombinationen

| Tastenkombination | Wo | Was sie bewirkt |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Desktop- und Web-App | Öffnet die Suche. |
| **Cmd+F** / **Ctrl+F** | In einem Chat, Desktop- und Web-App | Im Chat suchen. |
| **Cmd+V** / **Ctrl+V** | In einem Chat, Desktop- und Web-App | Hängt ein Bild aus der Zwischenablage an. |
| **Cmd+Umschalt+K** / **Strg+Umschalt+K** | Desktop-App, überall auf dem Computer | Öffnet die **Schnellanfrage**: eine schnelle Anfrage, die einen neuen Chat mit dem Bot startet, den du wählst. |
| **Bot fragen**, **Routine ausführen**, **Was mich braucht** | Siri, Spotlight und Kurzbefehle ab iOS 16 und macOS 13. Senden, Entwurf, Suche und Chat öffnen brauchen iOS 27 oder macOS 27. | Siehe [Siri](#siri). |
| **Schnellanfrage**, **… fragen**, **… ausführen** | App-Symbol unter Android gedrückt halten | Schnellanfrage, einen deiner ersten beiden Bots fragen oder deine erste Routine ausführen. |

## Siri

**Kommt mit dem nächsten App-Update.** Die Apps in den Stores haben diese Siri-Aktionen noch nicht.

Sag auf einem iPhone oder Mac „Frag Casama“, „Starte eine Routine in Casama“ oder „Was braucht mich in Casama“, oder nutze dieselben Aktionen in Kurzbefehlen und Spotlight. Siri bittet dich zuerst, das Gerät zu entsperren.

Auf einem iPhone braucht Siri die App **Kurzbefehle** von Apple. Hast du sie gelöscht, kennt Siri die Aktionen von Casama nicht: Installiere sie aus dem App Store neu. Beim ersten Mal fragt iOS „Casama-Kurzbefehle mit Siri aktivieren?“: Tippe auf **Aktivieren**.

- **Bot fragen** startet einen neuen Chat mit dem Bot, den du nennst, oder dem, mit dem du zuletzt gesprochen hast (Siri sagt, welcher geantwortet hat), und liest die Antwort vor, ohne die App zu öffnen. Eine Antwort, die länger dauert, läuft weiter: Siri sagt, dass der Bot noch arbeitet, und du bekommst eine Benachrichtigung, wenn er fertig ist.
- Fragen geht beim neuen Siri in zwei Schritten: Sag „Frag Casama“, warte, bis Siri fragt, was du fragen willst, und sag dann deine Frage. Sagst du alles in einem Atemzug, antwortet Siri oft selbst oder nutzt eine andere App (bei „Mail mir …“ die App Mail).
- **Routine ausführen** startet sie sofort; das Ergebnis kommt an wie bei einem selbstständigen Lauf.
- **Was mich braucht** sagt, wie viele Anfragen, Übernahmen und Vorschläge auf dich warten.
- Braucht der Bot zuerst dein OK, sagt Siri das: Antworte darauf in der App.
- Mit eingeschalteter App-Sperre oder **Antworttext verbergen** liest Siri keine Antworten vor. Siehe [Datenschutz](/guide/privacy#siri-and-spotlight).

Ab iOS 27 und macOS 27 nutzt Siri außerdem die Nachrichten- und Suchaktionen von Apple mit Casama:

- **Nachricht senden**: Sag „Sag Milo in Casama, er soll das Wetter prüfen“ (mit dem Namen eines beliebigen Bots). Siri zeigt eine Vorschau mit deinen Worten, **Abbrechen** und **Senden**. Nach **Senden** sagt Siri, dass sie gesendet ist. Das startet einen neuen Chat mit diesem Bot. Die Antwort kommt in der App und als Benachrichtigung an; Siri wartet nicht darauf. Per Sprache wird nur Text gesendet: Fotos, Dateien, Orte und geplantes Senden fügst du in der App hinzu.
- **Nachricht entwerfen**: Sag „Entwirf eine Nachricht an Milo in Casama mit dem Text …“. Siri zeigt dieselbe Vorschau. Unter iOS 27 sendet Siri sie, wenn du auf **Senden** tippst.
- **Suche**: Sag „Suche in Casama nach Rechnungen“, um die Suche von Casama mit diesen Wörtern zu öffnen.
- **Chat öffnen**: Siri kann einen deiner Chats über seinen Titel öffnen.
- Um einen Bot am Namen zu finden, nutzt Siri die Namen, die Casama in Spotlight einträgt. Senden per Sprache braucht also **In Spotlight und Siri anzeigen** eingeschaltet und die App-Sperre aus. Mit eingeschalteter App-Sperre wird nichts mit Spotlight oder Siri geteilt, und Siri kann deine Bots nicht am Namen finden: Siri wählt dann vielleicht einen Kontakt mit ähnlichem Namen und sagt, dass etwas schiefgegangen ist.

Ab iOS 18 und macOS 15 erscheinen deine Bots, Routinen und Chattitel in Spotlight. Ab iOS 27 und macOS 27 erscheint jeder Bot und Chat nur einmal. Ein Tippen auf einen Bot öffnet seinen Chat, auf eine Routine den Bildschirm **Routinen** ihres Bots und auf einen Chattitel diesen Chat. **Einstellungen → Datenschutz → In Spotlight und Siri anzeigen** schaltet das aus.

## Offline

Die Apps für Mobilgeräte und Desktop speichern eine Kopie dessen, was sie dir gezeigt haben: deine Workspaces, deine Bots und die letzten 100 Nachrichten jedes Chats, den du geöffnet hast. Chats öffnen sich sofort aus dieser Kopie und werden dann vom Server aktualisiert.

Bist du offline, öffnet sich die App trotzdem und bleibt angemeldet. Gespeicherte Bots und Nachrichten bleiben sichtbar, und der Chat zeigt **Offline. Gespeicherte Nachrichten werden angezeigt.** mit **Erneut versuchen**. Interaktive Karten werden nicht gespeichert. Die Kopie wird gelöscht, wenn du dich abmeldest.

## Grenzen

- Die Web-App speichert keine Offline-Kopie, nur deine nicht gesendeten Entwürfe.
- Bearbeiten und erneut senden sowie Neu generieren funktionieren nur in Chats mit einem Bot. In Gruppenchats bleiben Nachrichten in einer einzigen Abfolge.
- Das Teilen von Dateien aus einer anderen App an Casama gibt unter Android Dateien weiter. Unter iOS wird nur Text weitergegeben.
- Export und schreibgeschützte Links gibt es noch nicht in der App; nutze die API.
- Skills, die du mit `/` auswählst, kommen bei einer Nachricht, die du sendest, während der Bot arbeitet, nicht mit.
- Reaktionen erscheinen nicht in der Suche, in Exporten oder schreibgeschützten Links.
- Eine Zusammenfassung der Unterhaltung, die vor einer Bearbeitung entstanden ist (lange Chats werden beim Wachsen zusammengefasst), kann noch die andere Fassung erwähnen.
- Siri-Befehle brauchen iOS 16 oder macOS 13; ältere Systeme bieten sie nicht an. Spotlight braucht iOS 18 oder macOS 15.
- **Bot fragen** und **Nachricht senden** in Siri starten jedes Mal einen neuen Chat; einen bestehenden Chat können sie noch nicht fortsetzen.
- Siri wartet bei **Bot fragen** etwa 20 Sekunden auf eine Antwort; längere kommen als Benachrichtigung.

## Verwandte Themen

- [Bots und Modelle](/guide/bots)
- [Gruppenchats](/guide/group-chats)
- [Skills](/guide/skills)
- [Routinen](/guide/routines)
- [Autonomie und Freigaben](/guide/autonomy)
