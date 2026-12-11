# Dein eigener Computer

Die Desktop-App von Casama für macOS, Windows und Linux kann deinen Computer den Bots leihen, die du auswählst. Sie können Befehle ausführen und Dateien in Ordnern bearbeiten, die du teilst, einen Browser auf deinem Computer nutzen, Desktop-Apps bedienen und MCP-Server erreichen, die auf deinem Computer laufen. Nutze das, wenn ein Bot deine lokalen Dateien, Apps oder Anmeldungen braucht. Der Bot behält auch seinen eigenen abgeschotteten [Computer](/guide/computers), und deiner ist ein zweiter Ort, an dem er arbeiten darf.

Alles, was ein Bot auf deinem Rechner tut, ist auf dem Bildschirm zu sehen und lässt sich stoppen, und nichts ist erlaubt, bevor du es einschaltest.

## Einschalten

1. Öffne in der Desktop-App **Einstellungen → Erweitert → Diesen Computer für Bots nutzen**.
2. Tippe auf **Diesen Computer für Bots nutzen**, um diesen Computer mit deinem Konto zu koppeln. Er wird unter seinem eigenen Namen aufgeführt (zum Beispiel **Olivers iMac**), den du ändern kannst.
3. Schalte unter **Was Bots tun dürfen** nur die Fähigkeiten ein, die du willst (siehe unten).
4. Tippe unter **Geteilte Ordner** auf **Ordner hinzufügen** und wähle jeden Ordner aus, den Bots erreichen dürfen.
5. Hak unter **Erlaubte Bots** jeden Bot an, der diesen Computer nutzen darf.

Der Schalter oben schaltet die ganze Funktion ein oder aus, ohne zu entkoppeln. Sein Status lautet **Ein: Bots, denen du es erlaubst, können diesen Computer nutzen**, **Verbinde…**, **Casama nicht erreichbar; neuer Versuch** oder **Aus**.

Wenn du einen Bot erlaubst, leihst du ihm diesen Computer. Der Bot behält seinen eigenen Computer, und dieser ist ein zweiter Ort, an dem er auch arbeiten darf. Entfernst du das Häkchen beim Bot, nimmst du ihm deinen Computer wieder weg. Der Computer erscheint in deinen Computerlisten als **Dieses Gerät**, mit seinem System (zum Beispiel `macOS 26.2 · This device`) und dem, was Bots darauf nutzen dürfen.

## Wo ein Bot arbeitet

Für jeden Bot, den du erlaubst, legst du fest, wo er für dich arbeitet. Diese Einstellung heißt **Läuft auf**:

- **Automatisch** (Standard): Der Bot wählt für jeden Schritt. Er nutzt seinen eigenen Computer, außer die Aufgabe braucht deinen: deine lokalen Dateien und Projekte, deine Apps oder Dinge, bei denen du auf deinem Computer angemeldet bist. Surfen, Recherche, Entwürfe und alles, was er installiert, bleiben auf seinem eigenen Computer.
- **Nur der Computer des Bots**: Dein Computer wird gar nicht genutzt.
- **Nur mein Computer**: Alles passiert auf deinem Computer, er muss also an sein. Dateien, die du im Chat anhängst, gehen trotzdem auf den eigenen Computer des Bots, und der Bot liest sie von dort.

Um das zu ändern, öffne das Computer-Panel des Bots aus seinem Chat. Darf der Bot auf deinem Computer arbeiten, zeigt eine Leiste oben im Panel den Computer, den du gerade ansiehst, und **Läuft auf**. Tippe darauf, um das Panel zwischen dem Computer des Bots und deinem umzuschalten (jeder deiner Computer zeigt, ob er online ist). Dieselbe Liste endet mit **Läuft auf**. Du kannst es auch im Profil des Bots ändern, in der Zeile **Dein Computer** unter **Computer**. Welchen Computer das Panel zeigt, ändert nur, was du ansiehst. **Läuft auf** bestimmt, wo der Bot arbeitet.

### Sehen, wo ein Schritt passiert ist

Im Chat trägt ein Schritt, der auf deinem Computer erledigt wurde, ein kleines Etikett mit dem Namen dieses Computers. Schritte auf dem eigenen Computer des Bots haben kein Etikett. Eine Freigabe für etwas auf deinem Computer nennt den Computer im Titel, zum Beispiel „Befehl auf Olivers MacBook Pro ausführen“.

### Pfade und Dateien kopieren

Nennt ein Bot einen Pfad, der am anderen Ort liegt, wird der Schritt abgelehnt, und der Bot erfährt, an welchem Ort der Pfad liegt. Dann versucht er es richtig. Du musst nichts tun.

Ein Bot kann eine Datei oder einen Ordner zwischen seinem Computer und deinem kopieren, bis zu 50 MB (und bei einem Ordner 500 Dateien). Das Kopieren einer Datei von deinem Computer ist der einzige Weg, auf dem deine Dateien deinen Computer über ein Tool verlassen, deshalb fragt es vorher bei Bots mit **Vor dem Handeln fragen** und bei Bots mit der Standardeinstellung, sobald sie in diesem Chat externe Inhalte gelesen haben (eine Webseite, eine E-Mail).

### Wenn dein Computer aus ist

Bei **Automatisch** macht der Bot mit seinem eigenen Computer weiter und sagt dir, was warten musste. Nichts erscheint als kaputt. Bei **Nur mein Computer** bekommst du den Hinweis „Dein Computer ist offline“. Dein eigener Computer verbraucht nie die Computerstunden deines Abos.

### Wach halten – auch bei geschlossenem Deckel

Ein Computer im Ruhezustand ist für Bots so gut wie aus. Wähle unter **Einstellungen → Diesen Computer für Bots nutzen → Diesen Computer wach halten** eine Option:

- **Aus** (Standard): Dein Computer schläft wie gewohnt ein.
- **Am Strom**: Er schläft nicht von selbst ein, solange er am Strom hängt. Der Bildschirm kann trotzdem ausgehen. Wenn du den Deckel schließt, schläft er weiterhin ein.
- **Deckel zu** (Laptops): Er arbeitet auch bei geschlossenem Deckel weiter, solange er am Strom hängt.

Das gilt nur, solange **Diesen Computer nutzen** (oder ein Casama-Server auf diesem Computer) eingeschaltet ist, und nur am Netzstrom: Ziehst du den Stecker, schläft er wie gewohnt ein. Beende Casama, und alles ist wieder wie vorher.

- **Mac:** Wenn du zum ersten Mal **Deckel zu** wählst, bittet dich macOS, den Helfer von Casama unter **Systemeinstellungen → Allgemein → Anmeldeobjekte** zuzulassen. Der Helfer verhindert den Ruhezustand nur, solange Casama läuft, der Mac am Strom hängt und nicht heiß läuft. Die Version aus dem Mac App Store kann deinen Mac nicht für Bots nutzen und hat diese Einstellung deshalb nicht.
- **Windows:** Casama ändert die Werte deines Energiesparplans für den Netzbetrieb (Standby nach, Ruhezustand nach, Aktion beim Schließen des Deckels) und stellt deine eigenen Werte wieder her, sobald es damit fertig ist.
- **Linux:** Casama bittet systemd, nicht in den Ruhezustand zu gehen – auch nicht beim Schließen des Deckels –, solange Casama läuft.

Lege einen zugeklappten Laptop an einen Ort, an dem er kühl bleibt, nicht in eine Tasche.

### Bots, die vorher auf deinem Computer waren

Bots, die vor diesem Update auf deinen Computer verschoben wurden, sind wieder auf ihrem eigenen Computer, auf **Automatisch**, und weiterhin auf deinem erlaubt. Der Bot sagt dir das einmal in seinem Chat. Dateien, die er auf deinem Computer erstellt hat, sind noch da, und Dateien auf seinem eigenen Computer sind wieder erreichbar.

### Computerstunden

Ein Bot auf **Automatisch** startet seinen eigenen Computer, wenn er einen braucht, und das verbraucht Computerstunden (das Kostenlos-Abo hat 5 pro Monat). **Nur mein Computer** vermeidet das. Auf einem selbst gehosteten Server ohne Cloud-Computer ist dein Computer der einzige Ort, den der Bot hat, also verhält er sich wie bei **Nur mein Computer**.

### In der App

Auf jedem deiner Geräte zeigt das Panel des Computers **Verbunden** oder **Offline** statt wach oder schlafend. Solange er verbunden ist, siehst du einen Screenshot, der sich alle 5 Sekunden aktualisiert, und **Dateien** für deine geteilten Ordner. Dort kannst du selbst Dateien öffnen, abspielen und auflisten, ohne Bot; zum Ändern von Dateien braucht es weiterhin einen Bot, den du erlaubt hast. Das Panel bietet nur, was auf deinem eigenen Computer funktioniert, also keine Live-Ansicht, kein Terminal, keine Wiederherstellungspunkte und keinen Ruhezustand. Ist er offline, steht dort, dass du Casama auf diesem Computer öffnen und die Einstellung einschalten sollst.

Um endgültig aufzuhören, tippe unten auf dem Bildschirm auf **Diesen Computer nicht mehr nutzen und entkoppeln**.

::: tip
Die App muss laufen und online sein, damit Bots deinen Computer erreichen. Dein Computer schläft nie so, wie ein abgeschotteter Computer es tut. Ist er offline, macht ein Bot auf **Automatisch** mit seinem eigenen Computer weiter, und ein Bot auf **Nur mein Computer** bekommt einen klaren Fehler.
:::

## Fähigkeiten

Jede Fähigkeit ist aus, bis du sie freigibst.

| Fähigkeit | Was Bots tun können |
| --- | --- |
| **Befehle ausführen (in geteilten Ordnern)** | Shell-Befehle ausführen. Der Arbeitsordner muss in einem geteilten Ordner liegen. |
| **Dateien in geteilten Ordnern lesen und bearbeiten** | Dateien lesen, schreiben und durchsuchen, nur in geteilten Ordnern. |
| **Browser nutzen (einen eigenen, getrennt von deinem)** | Eine eigene Browsersitzung auf deinem Computer steuern. Deine anderen Browsersitzungen berührt er nie. Siehe [Surfen](#browsing). |
| **Desktop-Apps nutzen** | Apps auf deinem Desktop öffnen und bedienen. |
| **Lokale Tools (MCP)** | MCP-Server aufrufen, die du auf diesem Computer hinzufügst. |
| **Nachrichten (iMessage)** | Nur Mac. iMessages für eine verbundene iMessage-Chat-App lesen und senden. |

Aktionen mit hohem Risiko auf deinem eigenen Computer, etwa das Löschen von Dateien außerhalb des Workspace des Bots, fragen unter **Vor dem Handeln fragen** und **Bei riskanten Aktionen fragen** nach deiner Freigabe. Ohne Nachfrage laufen sie, wenn der Bot auf **Eigenständig handeln** steht, wenn du für dieses Tool auf **Immer erlauben** getippt hast oder wenn im Workspace [Vollzugriff](/guide/autonomy#full-access) an ist.

## Surfen

Standardmäßig surft ein Bot auf seinem eigenen Computer. Dein eigenes Chrome (Casama für Chrome) bleibt unverändert. Der separate Browser auf deinem Computer, der hinter **Browser nutzen**, wird nur genutzt, wenn:

- der Bot ihn ausdrücklich anfordert, zum Beispiel für eine Website, die seinen eigenen Computer aussperrt, oder
- eine Seite nur von deinem Computer bereitgestellt wird (eine Adresse wie `localhost:3000` oder eine in deinem Heimnetz) und der Bot in diesem Chat schon auf deinem Computer gearbeitet hat, zum Beispiel nachdem er dort einen Entwicklungsserver gestartet hat.

Mit **Nur mein Computer** findet alles Surfen in diesem separaten Browser auf deinem Computer statt.

## Geteilte Ordner

Bots erreichen nur die Ordner, die du teilst. Dateipfade und Arbeitsordner werden damit abgeglichen, wobei symbolische Links aufgelöst werden, sodass ein Link einen Bot nicht aus einem geteilten Ordner herausführen kann. Entferne einen Ordner mit dem **x** daneben.

## Die Einblendung und Stopp

Während ein Bot auf deinem Computer handelt, bleibt eine Leiste über deinen Fenstern: „{bot} arbeitet auf diesem Computer: {action}“. Tippe auf **Stopp**, um den Durchlauf dieses Bots sofort abzubrechen. Nur deine eigenen Chats erreichen deinen Computer: Der Chat eines Teammitglieds mit demselben Bot nie. Das Symbol im Infobereich (Windows und Linux) listet jeden arbeitenden Bot auf, mit **Stopp**, **Erlauben** und **Ablehnen** (siehe [Windows und Linux: der Infobereich](/guide/notch#windows-and-linux-the-tray)). Auf einem Mac zeigen das stattdessen die Notch und die Menüleiste: siehe [Bots in der Notch und der Menüleiste](/guide/notch).

## Lokale MCP-Server

Bots können MCP-Server nutzen, die auf deinem Computer laufen, etwa Tools für eine Design-App oder einen Coding-Agent, ohne sie dem Internet auszusetzen. Tokens und Umgebungswerte bleiben auf deinem Computer.

1. Schalte unter **Was Bots tun dürfen** die Option **Lokale Tools (MCP)** ein.
2. Tippe unter **Lokale Tools (MCP)** auf **Lokalen MCP-Server hinzufügen**.
3. Gib einen **Name** ein und wähle dann, wie der Server erreicht wird:
   - **Ein Befehl**: der **Befehl**, der ihn startet, zum Beispiel `npx -y @example/mcp-server`. Du kannst einen **Arbeitsordner (optional)** in einem geteilten Ordner wählen und Werte unter **Umgebung** hinzufügen, ein `KEY=value` pro Zeile.
   - **Eine Adresse**: eine **Adresse** wie `http://127.0.0.1:3845/mcp` und dann, wie er sich anmeldet (siehe unten).
4. Tippe auf **Lokalen MCP-Server hinzufügen**.

### Bei einer Adresse anmelden

Wähle unter **Anmeldung**, was der Server verlangt:

- **Keine**: Er braucht nichts.
- **Token**: Füge das Token ein. Es wird als `Authorization: Bearer <token>` gesendet.
- **Header**: ein Header-Name und -Wert, etwa `X-API-Key`.
- **Browser**: Casama öffnet deinen Browser, damit du dich anmelden und zustimmen kannst, so wie es bei T3 Code und vielen gehosteten Servern funktioniert. Casama erneuert die Anmeldung selbst. Läuft sie ab, steht in der Zeile **Anmeldung nötig**, und ein Bot, der den Server nutzen will, zeigt eine Karte im Chat. Tippe auf **Anmelden** in der Zeile oder auf der Karte auf diesem Computer.

Tokens, Header-Werte und Anmeldungen bleiben im sicheren Speicher der App auf diesem Computer. Dein Workspace weiß nur, welche Art von Anmeldung ein Server nutzt.

### Adressen in deinem Netzwerk

Eine Adresse auf diesem Computer (`127.0.0.1`, `localhost`, `::1`) funktioniert so, wie sie ist. Du kannst auch einen Server an anderer Stelle in deinem Netzwerk hinzufügen, etwa `http://192.168.1.20:8080/mcp`, oder eine `https`-Adresse irgendwo. Das Formular warnt dich vorher: Bots, die diesen Computer nutzen können, erreichen diesen Server dann darüber. Reines `http` wird nur für Adressen im lokalen Netzwerk akzeptiert.

Server, die nur den älteren Transport HTTP+SSE sprechen (oft mit einer Adresse, die auf `/sse` endet), funktionieren auch.

### Aus anderen Apps hinzufügen

Tippe auf das Download-Symbol (**Aus anderen Apps hinzufügen**) neben **Hinzufügen**, um Server zu finden, die du schon in T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex oder Windsurf eingerichtet hast. Wähle die aus, die du hinzufügen willst. Verweisen diese Einstellungen nur auf einen Wert, etwa `${GITHUB_TOKEN}`, und ist er nicht gesetzt, tipp ihn ein. Server im Internet sind standardmäßig nicht ausgewählt: Sie sind meist als Verbindung des Workspace besser aufgehoben. T3 Code wird mit Browser-Anmeldung hinzugefügt, und ändert sich seine Adresse, zieht Casama mit.

### Fragen von einem Server

Manche Server fragen dich mitten in einer Aufgabe etwas, etwa in welche Umgebung deployt werden soll. Die Frage erscheint als Karte im Chat mit dem Formular des Servers. **Sende** deine Antwort oder **Lehne ab**. Der Aufruf des Bots wartet bis zu 10 Minuten; danach, oder wenn der Durchlauf stoppt, wird die Frage geschlossen. Nur die Person, die den Chat begonnen hat, oder ein Admin des Workspace kann antworten. Deine Antwort geht an den Server und wird nicht aufbewahrt. Das funktioniert auch bei gehosteten MCP-Verbindungen.

So funktioniert’s:

- Ein befehlsbasierter Server startet, wenn ein Bot ihn zum ersten Mal nutzt, und stoppt nach 10 Minuten ohne Aktivität.
- Neue Server werden den Bots zugeordnet, die dieser Computer erlaubt. Nur du kannst sie anderen Bots zuordnen.
- Sie funktionieren gleich, egal auf welchem Computer ein Bot arbeiten soll.
- Der Befehl ist für deinen Workspace sichtbar. Umgebungswerte werden im sicheren Speicher der App aufbewahrt und verlassen deinen Rechner nie.
- Ein Aufruf kann standardmäßig bis zu 30 Minuten laufen und bleibt aktiv, solange der Server Fortschritt meldet. Der Fortschritt erscheint in der Zeitleiste des Bots, und wenn du den Durchlauf abbrichst, wird der Aufruf abgebrochen.
- Ist dein Computer offline, bekommt der Bot einen klaren Fehler, und der Server bleibt für das nächste Mal verbunden.
- Bots können lokale MCP-Server von jedem Gerät aus nutzen, auch von Telefonen und im Web, solange dieser Computer online ist. Hinzufügen geht nur in der Desktop-App.

Zu gehosteten MCP-Servern und zum Verbinden von KI-Apps mit Casama siehe [MCP](/guide/mcp).

## Coding-Agents

Der Abschnitt **Coding-Agents** listet die Coding-Agents auf, die die App auf diesem Computer findet: Claude Code (`claude`), Codex (`codex`), den Kommandozeilen-Agent von Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) und alle anderen auf der Liste von Casama, die vom Server kommt, sodass neue Agents ohne App-Update erscheinen. Bots können ihnen Programmieraufgaben übergeben, und sie laufen mit deinen eigenen Anmeldungen in deinen geteilten Ordnern.

Coding-Agents laufen als Befehle und brauchen deshalb eingeschaltetes **Befehle ausführen**. Ist es aus, tippe in diesem Abschnitt auf **Einschalten**. Ein Agent mit **Erlauben** daneben ist auf diesem Computer noch nicht gelaufen: Tippe einmal darauf, dann können Bots ihm Aufgaben übergeben.

**Eigenen hinzufügen** fügt einen Agent hinzu, den Casama nicht aufführt: ein Name, der Befehl mit `{task}`, wie seine Antwort gelesen wird, und ein Zeitlimit, mit einem **Testen**, das ihn bittet, mit „pong“ zu antworten. Deine eigenen Agents tragen das Label **Deine**, laufen nur auf diesem Computer und nur für dich, und niemand sonst im Workspace kann sie sehen oder ändern. Siehe [Coding-Agents](/guide/coding-agents).

## Desktop-Kontext in der Schnellanfrage

Drück Cmd+Shift+K unter macOS oder Strg+Shift+K unter Windows und Linux, um die **Schnellanfrage** von überall aus zu öffnen. Kurz bevor das Fenster von Casama nach vorn kommt, liest die App, was du gerade angesehen hast:

- die App und den Fenstertitel im Vordergrund,
- den Text, den du ausgewählt hattest (**Ausgewählter Text**),
- Titel und Adresse des aktuellen Browser-Tabs.

Jeder Teil erscheint als Chip, den du vor dem Senden ausschalten kannst. Die Teile, die du behältst, werden nach deiner Nachricht angefügt. Tippe auf **Screenshot hinzufügen**, um ein Bild deines Bildschirms mitzuschicken; das Fenster von Casama tritt zur Seite, während es aufgenommen wird, und das Bild wird wie ein Chat-Anhang auf den Computer des Bots hochgeladen.

Der Kontext wird nur gelesen, wenn du die Tastenkombination drückst, und einmal verwendet. Fehlende Tools oder Berechtigungen bedeuten weniger Kontext, keinen Fehler.

| Plattform | Woher gelesen wird |
| --- | --- |
| macOS | System Events für App und Fenster, die Bedienungshilfen für die Auswahl und Chrome, Arc, Brave, Edge, Vivaldi, Opera oder Safari für den Tab |
| Windows | Das Fenster im Vordergrund und UI Automation für die Auswahl |
| Linux | `xdotool` und die primäre Auswahl |

Unter macOS brauchen Auswahl und Fenstertitel die Berechtigung für Bedienungshilfen, der Browser-Tab die Berechtigung, den Browser zu steuern (Automation), und Screenshots die Berechtigung für Bildschirmaufnahme.

## Berechtigungen einschalten

Braucht ein Bot eine Berechtigung, die du nicht eingeschaltet hast, etwa Bedienungshilfen oder Bildschirmaufnahme auf einem Mac, zeigt er eine Karte im Chat mit einer Taste für jede. Tippe auf eine Taste, und Casama zeigt die Abfrage des Systems oder öffnet genau die Seite in den Systemeinstellungen mit dem Schalter. Den Schalter legst du immer selbst um; nichts kann eine Berechtigung für dich einschalten. Jede Zeile springt auf Ein, sobald der Computer die Änderung sieht. Bildschirmaufnahme wirkt erst nach einem Neustart von Casama, deshalb bietet ihre Zeile eine Taste zum Neustarten. Ist alles an, sagt Weiter dem Bot, dass er weitermachen soll.

Die Karte funktioniert auf jedem deiner Geräte: Tippe auf dem Telefon darauf, und die Seite öffnet sich auf deinem Mac. Nicht jetzt hält diesen Bot einen Tag lang davon ab, auf diesem Computer erneut nach derselben Berechtigung zu fragen. Alle Berechtigungen des Geräts, auf dem du bist, siehst und änderst du unter Einstellungen → Berechtigungen.

## Dateien auf deinem Computer suchen

Arbeitet ein Bot auf deinem Computer, kann er nach Dateien suchen, nur in deinen geteilten Ordnern. Er nutzt Spotlight unter macOS, den Windows-Suchindex unter Windows und `locate` (oder `find`) unter Linux. Die Ergebnisse werden auf dem Server noch einmal auf deine geteilten Ordner gefiltert, bevor der Bot sie sieht.

## Beobachtete Ordner und Aktivität

Zwei verwandte Funktionen findest du unter **Einstellungen → Erweitert → Geräteverbindungen**:

- **Beobachtete Ordner**: Eine neue Datei in einem Ordner, den du auswählst, kann eine Routine starten, etwa „neue PDFs in Downloads ablegen“. Die App wartet, bis die Datei nicht mehr wächst, und überspringt unvollständige Downloads und versteckte Dateien. Nur Ordner- und Dateinamen werden geteilt. Siehe [Routinen](/guide/routines#device-triggers).
- **Computeraktivität** (standardmäßig aus): eine stündliche Übersicht, welche Apps du wie lange genutzt hast, für Rückblicke am Ende des Tages und Zeiterfassung. Sie enthält nie Auswahlen, Screenshots oder Tastenanschläge. Siehe [Geräte](/guide/devices).

## iMessage

iMessage hat keine Bot-API, also erledigt dein eigener Mac die Arbeit.

1. Schalte auf deinem Mac unter **Einstellungen → Erweitert → Diesen Computer für Bots nutzen** die Option **Nachrichten (iMessage)** ein.
2. Gib Casama in den macOS-Systemeinstellungen Festplattenvollzugriff, damit es deinen Nachrichtenverlauf lesen kann.
3. Verbinde beim Bot eine iMessage-Chat-App. Siehe [Chat-Apps](/guide/chat-apps).

Casama prüft jede Minute über deinen Mac auf neue Nachrichten und sendet Antworten mit AppleScript. Die erste Prüfung merkt sich nur, wo es anfangen soll, sodass alte Nachrichten nie beantwortet werden. Nur der Inhaber des Mac kann ihn verbinden, und nur für einen Bot, der auf diesem Mac erlaubt ist.

## Grenzen

- Dein eigener Computer hat keine Live-Ansicht, kein Terminal, keine Checkpoints und keinen Ruhezustand. Dafür braucht es einen abgeschotteten Computer.
- iMessage ist nur Text (keine Anhänge oder Bilder), und Gruppenchats werden nicht unterstützt.
- Coding-Agents und lokale MCP-Server brauchen die laufende Desktop-App und eine Internetverbindung. Mit **Nur der Computer des Bots** werden Coding-Agents auf deinem Computer ebenfalls nicht genutzt.
- Auf einem Mac braucht es dafür die App von [casama.ai/download](https://casama.ai/download). Die Version aus dem Mac App Store läuft in der Sandbox von Apple, die weder Befehle noch einen Browser außerhalb der App starten lässt, sie kann deinen Mac also nicht an Bots verleihen. Siehe [welche Mac-App du nehmen solltest](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Noch nicht: der Browser-Tab unter Windows im Kontext der Schnellanfrage sowie Kalender und Erinnerungen unter macOS.

## Verwandte Themen

- [Computer](/guide/computers)
- [Coding-Agents](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Chat-Apps](/guide/chat-apps)
- [Geräte](/guide/devices)
