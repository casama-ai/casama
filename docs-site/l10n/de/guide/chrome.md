# Casama für Chrome

Casama für Chrome verbindet deinen Browser mit deinen Casama-Bots. Frag einen Bot zur Seite, auf der du gerade bist, schick ihm Dinge zum Aufbewahren oder Bearbeiten und beantworte, was deine Bots brauchen, ohne die App zu öffnen. Es funktioniert in Chrome und in Browsern, die aus dem Chrome Web Store installieren (Brave, Arc, Vivaldi, Opera). Es gibt es auch für [Edge und Firefox](#edge-and-firefox).

Es liest eine Seite nur, wenn du darum bittest: wenn du eine Nachricht dazu beginnst, einen Chip einschaltest, sein Menü oder eine Tastenkombination nutzt oder sie speicherst. Ein Tabwechsel aktualisiert nur die Chips mit Adresse und Titel des neuen Tabs. Im Hintergrund wird nichts gelesen, und nichts verlässt deinen Browser, bis du sendest oder speicherst.

## Installieren und anmelden

1. Installiere **Casama** aus dem [Chrome Web Store](https://casama.ai/get/chrome) (oder unter Microsoft Edge aus den [Edge-Add-ons](https://casama.ai/get/edge)) und hefte es über das Puzzleteil-Menü an die Symbolleiste.
2. Die Einstellungen der Erweiterung öffnen sich. Lies, was sie sendet, und tippe auf **Zustimmen und fortfahren**.
3. Wähle, wo sie Seiten lesen darf (siehe [Website-Zugriff](#site-access)). **Auf allen Websites** wird empfohlen.
4. Melde dich auf eine von drei Arten an:
   - **Mit der Web-App**: Öffne in [app.casama.ai](https://app.casama.ai) **Auf anderem Gerät anmelden** und tippe auf **Chrome verbinden**. Die Web-App gibt die Anmeldung an die Erweiterung weiter.
   - **Mit einem Anmeldelink**: Tippe in der App auf **Auf anderem Gerät anmelden**, kopiere den Link und füge ihn in die Erweiterung ein.
   - **Mit einem per E-Mail gesendeten Code**: Gib deine E-Mail-Adresse ein und dann den sechsstelligen Code.

Um einen selbst gehosteten Server zu nutzen, tippe vor der Anmeldung neben dem Server auf **Ändern** und gib seine Adresse ein. Weitere Konten und Server kannst du später im Menü **Konto** hinzufügen und dort auch Workspaces wechseln.

## Die Seitenleiste

Klick auf die Casama-Taste in der Symbolleiste oder drück <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, um die Seitenleiste zu öffnen. Sie hat vier Tabs.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Wähle oben einen Bot oder Gruppenchat und eine Unterhaltung, tippe und drück <kbd>Enter</kbd>. Du kannst Workspaces auch direkt in der Kopfzeile der Leiste wechseln. Die Antwort läuft live ein, mit einer einklappbaren Tool-Zeitleiste (einschließlich des Computer-Orts, den ein Bot genutzt hat), reichhaltigen Live-Datenkarten (Wetter, Flüge mit Preisbeobachtung, Unterkünfte, Produkte, Sendungen, Diagramme, Tabellen, Checklisten, Bestellungen und mehr) sowie Karten für Übernahme / Login teilen, Geheimnisse und MCP im Chat direkt im Verlauf. **Stopp** beendet eine Antwort. Unter einer Antwort kopiert **Kopieren** sie, **Vorlesen** spielt sie ab (mit einer Stopp-Taste), und du kannst Nachrichten **Bearbeiten**, **Neu generieren**, **Abzweigen**, **Löschen** oder **Melden**. Fahr über eine Nachricht und klick auf den Smiley, um mit einem von sechs Emojis zu reagieren; klick auf einen Reaktions-Chip, um ihn hinzuzufügen, oder auf deinen, um ihn zurückzunehmen (siehe [Reaktionen](/guide/chat#reactions)). Während ein Bot den Bildschirm eines Cloud-Computers nutzt, erscheint über dem Chat eine einklappbare **Bildschirmansicht** mit einem animierten Bot-Cursor.

Über dem Eingabefeld zeigen Chips, was mit deiner Nachricht mitgeht:

| Chip | Was er sendet | Standardmäßig an |
|---|---|---|
| **Seite** | Adresse und Titel des Tabs | Ja |
| **Auswahl** | Der Text, den du ausgewählt hast, bis zu 8.000 Zeichen | Ja |
| **Seitentext** | Der lesbare Text der Seite, bis zu 60.000 Zeichen. Bei einem PDF heißt er **PDF-Text**; bei einem YouTube-Video **Transkript**, mit der Stelle, an der du im Video bist | Nein |
| **Screenshot** | Was im Tab sichtbar ist | Nein |

Tippe auf einen Chip, um ihn für diese Nachricht ein- oder auszuschalten; die Standards änderst du in den Einstellungen. Sobald du zu schreiben beginnst, zeigt jeder Chip seine Größe, denn eine lange Seite ist viel Lesestoff für einen Bot und verbraucht mehr Credits. Dann erscheint auch der Auswahl-Chip, falls du etwas ausgewählt hast.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Füge Dateien mit **Anhängen** hinzu, indem du ein Bild einfügst oder Dateien oder Bilder von der Seite auf die Leiste ziehst. Mit **Bereich** ziehst du einen Rahmen über die Seite, um nur diesen Teil zu senden. **Mikro** schreibt mit, was du sagst (die Einstellungen fragen einmal nach dem Mikrofon).

Unter jeder gesendeten Nachricht listet **Was gesendet wurde** genau auf, was mitging, und verlinkt auf die Zeitleiste des Durchlaufs in der App.

Mehr im Eingabefeld:

- Tippe **/** für deine [Seitenbefehle](#page-commands) und die Skills des Bots; wähle einen aus, um das Feld zu füllen.
- Tippe **@**, um eine verbundene App (`@App`) oder einen Bot (`@Bot` in Gruppenchats) zu erwähnen oder einen anderen offenen Tab oder eine Tabgruppe zur Nachricht hinzuzufügen. Chrome fragt einmal, ob Casama die Titel deiner Tabs sehen darf; ein Tab wird nur gelesen, wenn du ihn auswählst.
- Mit **Zeigen** klickst du auf eine Tabelle, eine Taste oder einen Teil der Seite, um „das hier“ zu meinen.
- Hast du Text ausgewählt und ist das eingebaute KI-Modell von Chrome auf deinem Computer, bietet **Auf diesem Computer** Zusammenfassen, Erklären und Übersetzen an. Die Antwort entsteht auf deinem Computer, und es wird nichts gesendet. Ohne das Modell erscheinen diese Optionen nicht.
- **Bei langen Seiten weniger senden** (in den Einstellungen standardmäßig an) kürzt eine lange Seite auf deinem Computer auf die Teile, die zu deiner Frage passen, bevor sie gesendet wird. „Was gesendet wurde“ sagt, wenn das passiert ist.

**Anruf** oben startet einen Live-Anruf mit dem Bot, während du dir die Seite ansiehst. Der Bot kennt Adresse und Titel der Seite (wenn der Chip Seite an ist), und das Gesagte wird beim Auflegen in der Unterhaltung gespeichert.

Kommst du zu einer Seite zurück, über die du gechattet oder in der du etwas markiert hast, sagt **Diese Seite früher** Bescheid. Tippe auf **Anzeigen**, um diese Chats und Markierungen aufzulisten; erst dann fragt die Leiste deinen Server.

### Posteingang

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtere nach **Alle**, **Braucht dich**, **Briefings** oder **Updates**. Das heutige Briefing steht oben, gefolgt von allem, was auf dich wartet: Übernahmeanfragen (mit **Login teilen**), Schritte, die auf eine Freigabe warten (mit geschwärzten Vorschauen der Argumente und Kennzeichen für den Computer-Ort – **Freigeben**, **Ablehnen** oder **Immer erlauben**), Geheimnisse, um die Bots gebeten haben, Skill-Vorschläge, Vorschläge (mit Ablaufdatum und **Nicht mehr vorschlagen**), Updates mit Gelesen-Status und laufende Durchläufe mit **Stopp**. Das Kennzeichen an der Symbolleisten-Taste zählt, was wartet.

### Bibliothek

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Speichere die Seite in der [Bibliothek](/guide/library) als **Markdown**, **PDF** oder **Screenshot**, in ein Projekt, wenn du eines wählst. Ein PDF ist eine saubere, gut lesbare Kopie des Seitentexts; Bilder bleiben Links. Durchstöbere deine Werke mit Suche, Filtern nach Art (**Images**, **Docs**, **Notes**, **Files**), Titelbildern, Löschen und offenen Aufgaben, die du direkt abhaken kannst. Darunter schickst du die Seite an einen Bot: **Add page to knowledge**, **Add whole site** oder **Make a task**. Was du offline speicherst, wartet und geht raus, sobald du wieder online bist.

### Mehr

**This page:** **Translate the page** (direkt auf der Seite, auf deinem Computer, wenn Chrome das kann; sonst übersetzt der Bot sie im Chat), **Read the page aloud** mit der Stimme deines Computers, **Watch part of this page** (klick auf den Teil, etwa einen Preis, und der Bot sagt dir, wenn er sich ändert; dein Server prüft öffentliche Seiten ohne deine Cookies, eine Seite hinter einer Anmeldung lässt sich so also nicht beobachten; eine Beobachtung endet nach 90 Tagen von selbst, du kannst bis zu 25 gleichzeitig haben und die von dir angelegten in den Beobachtungen des Bots pausieren oder beenden), **Read it for me later** (der Bot fasst sie in deinem nächsten Briefing zusammen) und **Send these tabs** (die Tabgruppe, in der du bist, oder die Tabs dieses Fensters gehen mit deiner nächsten Nachricht mit).

Darunter: deine Unterhaltungen durchsuchen, Routinen ausführen oder pausieren, den Cloud-Computer eines Bots beobachten (**Live-Ansicht**: **Zusehen** hier, **Abkoppeln** in ein kleines Fenster mit optionalem Live-Video per WebRTC auf Desktop-Computern oder **In Casama übernehmen**), deine Credits sehen, den Countdown des Tageslimits, **Reset nutzen** mit einem Klick, Computerstunden und verbundene Schlüssel eigener Anbieter, und die Einstellungen öffnen.

**Aufnehmen** im Chat-Eingabefeld nimmt den Tab, auf dem du bist, mit Ton bis zu zwei Minuten lang auf (drück noch einmal, um zu stoppen). Chrome zeigt während der Aufnahme an, dass der Tab geteilt wird; das Video geht mit deiner nächsten Nachricht mit. Schließen der Leiste stoppt die Aufnahme.

## Auf Seiten

Mit Website-Zugriff auf allen Websites oder auf ausgewählten Websites kann Casama Seiten ein paar Dinge hinzufügen. Jedes hat in den Einstellungen unter **Auf Seiten** einen eigenen Schalter, und keines liest etwas, bevor du darauf tippst.

- **Auswahlleiste** (aus, bis du sie einschaltest): Wähle Text aus, und eine kleine Leiste bietet Fragen, Erklären, Zusammenfassen, Übersetzen, Markieren und deine ersten Seitenbefehle an.
- **Schreibtaste** (aus, bis du sie einschaltest): In einem Textfeld bietet die runde Taste **C** Entwerfen, Umschreiben, Kürzen und In meinem Stil antworten an. Der Text des Bots wird in das Feld eingesetzt, damit du ihn prüfst und selbst sendest. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> in einem Textfeld macht dasselbe.
- **Site helpers**: bei YouTube-Videos (Zusammenfassung, Kapitel), Gmail-Verläufen (Zusammenfassung, Antwortentwurf), GitHub-Pull-Requests und -Issues (Zusammenfassung, Review-Notizen), Suchergebnissen (eine Antwort), langen Threads auf X, LinkedIn und Reddit sowie Shopping-Seiten (vergleichen, Preis beobachten). Ändert eine Website ihre Seite so, dass ein Helfer seinen Platz nicht findet, blendet sich der Helfer aus.
- **Markierungen**: **Markieren** in der Auswahlleiste bewahrt den Text auf. Er erscheint bei deinem nächsten Besuch wieder, und deine Bots finden ihn, wenn du nach etwas fragst, das du gelesen hast.

## Seitenbefehle

Gespeicherte Prompts, die du mit **/** in der Leiste ausführst, etwa „tldr: Fasse diese Seite in drei Stichpunkten für mein Team zusammen“. Füge sie in den Einstellungen unter **Seitenbefehle** hinzu oder lösche sie. Sie werden in deinem Konto gespeichert, sodass jeder Browser, in dem du angemeldet bist, sie hat.

Das Rechtsklick-Menü hat außerdem **Datei dieses Links an den Computer des Bots senden** (nur öffentliche Dateien, auf den eigenen Computer dieses Bots), **Für mich lesen (im nächsten Briefing)** und **Teil dieser Seite auf Änderungen beobachten**.

## Rechtsklick, Tastenkombinationen und die Adressleiste

Klick mit der rechten Maustaste auf eine Auswahl, einen Link, ein Bild oder die Seite für **Casama**-Aktionen: eine Auswahl erfragen, erklären, zusammenfassen, übersetzen oder umschreiben; sie merken; eine Notiz, einen Link, ein Bild oder die Seite in der Bibliothek speichern; die Seite zum Wissen eines Bots hinzufügen; eine Aufgabe erstellen.

| Tastenkombination | Bewirkt |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Seitenleiste öffnen |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Zur Auswahl fragen |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Screenshot eines Teils der Seite |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Seite in der Bibliothek speichern |

Ändern kannst du sie unter `chrome://extensions/shortcuts`.

Tippe in der Adressleiste `ca`, ein Leerzeichen und dann deine Frage, um deinen zuletzt genutzten Bot zu fragen.

## Benachrichtigungen

Wenn ein Bot dich braucht oder fertig ist, zeigt Chrome eine Benachrichtigung. Eine Freigabe hat die Tasten **Freigeben** und **Ablehnen** direkt in der Benachrichtigung; klick irgendwo anders darauf, um die Leiste zu öffnen. Benachrichtigungen schaltest du in den Einstellungen der Erweiterung aus. Dein Browser erscheint in den Einstellungen in der Geräteliste, wo **Überall abmelden** jeden Browser und jedes Gerät auf einmal abmeldet.

## Website-Zugriff

Chrome lässt eine Erweiterung einen Tab nur mit deiner Erlaubnis lesen. Wähle in den Einstellungen eine Option:

- **Auf allen Websites** (empfohlen): Die Leiste folgt dir von Tab zu Tab und kann den Tab lesen, auf dem du bist, wenn du darum bittest.
- **Auf ausgewählten Websites**: genauso, aber nur auf den Websites, die du auflistest.
- **Wenn du klickst**: Die Erweiterung kann einen Tab erst lesen, nachdem du dort auf ihre Taste klickst oder ihr Menü oder eine Tastenkombination nutzt. Wenn sie es nicht kann, zeigt die Leiste **Auf dieser Website erlauben**.

Was du auch wählst: Sie liest nur, wenn du darum bittest.

## Seiten, die sie nie liest

- Die eigenen Seiten von Casama, auch die Adresse deines eigenen Servers, wenn du selbst hostest.
- Jede Seite mit einem Passwort- oder Kartenfeld. Screenshots und Speichern überspringen auch diese.
- Standardmäßig Websites für Banking und Zahlungen, Gesundheit, Passwortmanager und amtliche Ausweise.
- Websites auf deiner **Sperrliste** in den Einstellungen, eine pro Zeile.

Auf diesen Seiten sagen die Chips, warum nichts gesendet wird.

## Datenschutz

Was du sendest, wird Teil der Unterhaltung auf deinem Casama-Server, wie jede Nachricht. Die Erweiterung speichert deine Anmeldung und deine Einstellungen nur in diesem Browser und synchronisiert sie nie auf deine anderen Computer. Siehe [Datenschutz und Sicherheit](/guide/privacy) und die [Datenschutzerklärung](https://casama.ai/privacy#chrome).

## Bots in deinem Browser

Bots, die du auswählst, können in diesem Browser Seiten öffnen und handeln, wo du bei deinen Websites schon angemeldet bist, sodass sie nie deine Passwörter brauchen.

**Koppeln.** Öffne in der Leiste **Mehr**, wähle die Bots unter **Dein Browser** aus und drück **Bots diesen Browser nutzen lassen**. Der Browser erscheint dann in der App unter Einstellungen, Geräteverbindungen, wo du ihn auch wieder entkoppeln kannst. Ein Inhaber des Workspace kann das in den Workspace-Einstellungen für alle abschalten.

**Welchen Browser ein Bot nutzt.** Ein Chat, den du aus der Erweiterung startest, nutzt deinen Browser, solange er online ist; andere Chats nutzen den eigenen Computer des Bots. Sag „in meinem Browser“, um deinen anzufordern. Eine Routine oder eine Seitenbeobachtung kann so eingestellt werden, dass sie deinen Browser nutzt und auf ihn wartet (oder den Computer des Bots nimmt), wenn er offline ist. Nur die Person, die eine Routine erstellt hat, kann sie auf ihren eigenen Browser richten: Bearbeitet jemand anderes sie, geht sie zurück auf den Computer des Bots. Eine Seitenbeobachtung läuft selbstständig, liest also nur Websites, die du auf **Immer erlauben** gesetzt hast, und fragt nie.

**Was du siehst.**

- Jeder Bot arbeitet in seiner eigenen Tabgruppe, die nach ihm benannt ist und beim Surfen meist eingeklappt bleibt. Er sieht immer nur die Tabs in dieser Gruppe: Zieh einen Tab hinein, um ihn zu teilen, und wieder heraus, um ihn zurückzunehmen.
- Ein Tab, in dem ein Bot arbeitet, hat einen farbigen Rahmen und ein Banner mit **Stopp**.
- Chrome zeigt eine Leiste mit dem Hinweis, dass Casama das Debugging dieses Browsers gestartet hat. So klicken und tippen Bots. Ihr **Abbrechen** stoppt auch den Bot.
- Der Tab **Mehr** der Leiste listet die Schritte jedes Bots laufend auf, mit **Stopp**.

**Übernehmen.** Klick oder tippe in den Tab, und der Bot pausiert („Du hast übernommen“). Drück **Zurückgeben** im Banner oder in der Leiste, wenn du fertig bist.

**Was dich zuerst fragt.** Ein kleines Casama-Fenster (und eine Benachrichtigung) fragt, bevor:

- ein Bot eine Website zum ersten Mal nutzt: **Einmal erlauben**, **Immer erlauben** oder **Nie**;
- ein Klick etwas sendet, löscht, veröffentlicht, teilt oder anmeldet, oder die Enter-Taste in einem Formular das tut;
- Enter (oder Strg bzw. Cmd mit Enter) in einem Textfeld außerhalb eines Suchfelds gedrückt wird, da Chat- und Kommentarfelder so senden;
- Text, der auf einer Website gelesen wurde, auf einer anderen Website eingetippt wird;
- eine Datei in das Upload-Feld einer Seite gelegt wird.

Keine Antwort innerhalb von 5 Minuten zählt als Nein.

**Was Bots nie tun.** Käufe, Passwortänderungen, Passwortfelder, Kartennummern und Einmalcodes werden dir übergeben: Der Bot hält an und sagt, was noch zu tun ist. Die eigenen Seiten von Casama sind immer gesperrt, sodass ein Bot seine eigenen Schritte nicht freigeben kann. Websites für Banking und Zahlungen, Gesundheit, Passwortmanager und amtliche Ausweise sind ebenfalls gesperrt; in den **Einstellungen** unter **Dein Browser** kannst du Bots erlauben, für eine dieser Arten nachzufragen, und dort auch die Websites auflisten, die sie ohne Nachfrage nutzen dürfen, und die, die sie nie nutzen dürfen. Deine Sperrliste gilt auch für Bots. Text, den eine Seite vor Menschen verbirgt (unsichtbar, außerhalb der Seite, winzig), wird aus dem herausgelassen, was der Bot liest.

**Was er noch kann.** Die Seite lesen, Formulare ausfüllen (aus „Über dich“, dem Gedächtnis oder einer Datei), Tabellen in eine CSV kopieren, Dateien mit deiner Anmeldung in die Bibliothek herunterladen, Dateien aus der Bibliothek in Upload-Felder legen, Seitendialoge beantworten und, für Entwickler, die Konsole und Netzwerkanfragen des Tabs lesen.

**Stoppen.** Jede dieser Aktionen stoppt die Arbeit des Bots in deinem Browser sofort und bricht seine Aufgabe ab: **Stopp** im Banner, **Stopp** in der Leiste, **Abbrechen** in Chrome, das Schließen der Tabgruppe des Bots oder das Entkoppeln. Verliert der Browser die Verbindung, endet der laufende Schritt, und der Bot macht weiter, sobald sie wieder da ist.

**Durch Vormachen beibringen.** Wähle unter **Dein Browser** einen Bot, drück **In diesem Tab beibringen** und erledige die Aufgabe einmal. Casama zeichnet die Seiten, die du öffnest, anhand ihrer Adresse auf, dazu, was du klickst und was du tippst (nie Passwörter), und schreibt daraus einen Skill; **Skill speichern** bewahrt ihn auf. Die Schritte laufen ohne das Modell in deinem Browser erneut ab.

**Für Administratoren.** Die Unternehmensrichtlinien von Chrome können `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` und `ExtensionDisabled` für Casama für Chrome festlegen.

Prompt-Injection: Eine Seite kann versuchen, einen Bot zu etwas zu überreden. Die Rückfragen oben, der Filter für versteckten Text und die gesperrten Orte machen das deutlich schwerer, aber nicht unmöglich, also behalte im Blick, was ein Bot auf Websites tut, die dir wichtig sind.

## Dieser Browser als Gerät

Bots, denen du es erlaubst, können diesen Browser von überall aus ein paar Dinge fragen: aus Telegram, von deinem Telefon, aus einer Routine. Jede Option ist aus, bis du sie in den **Einstellungen** unter **Dieser Browser als Gerät** einschaltest, und Chrome fragt dann nach seiner Berechtigung.

- **Der Tab im Vordergrund:** für „Was sehe ich mir gerade an?“. Seine Adresse, sein Titel, deine Auswahl und, mit Website-Zugriff, sein Text. Wird nur gelesen, wenn ein Bot fragt, und nie aufbewahrt. Die Schnellanfrage der Desktop-App unter Windows und Linux nutzt ihn auch, um zu wissen, auf welchem Tab du bist.
- **Verlauf und Lesezeichen:** für „den Artikel, den ich letzte Woche gelesen habe“. Nur die zur Suche passenden Seiten gehen raus, höchstens 50; nie aufbewahrt.
- **Routinen starten:** Eine Routine kann starten, wenn du eine von ihr genannte Website öffnest, ein Download fertig wird oder du ein Lesezeichen hinzufügst. Nur diese Ereignisse werden gesendet, und nur, wenn eine deiner Routinen darauf startet. Websites für Banking, Gesundheit, Passwortmanager und amtliche Ausweise sowie die von Casama selbst starten nie Routinen.
- **Aktivitätsrückblick:** Minuten pro Website, pro Stunde (nur Websitenamen, nie Seiten oder Titel), für Rückblicke am Ende des Tages. 30 Tage aufbewahrt.

Welche Bots fragen dürfen, steht in der App unter Einstellungen, Geräteverbindungen, wo du einem Bot das Fragen auch verbieten kannst. **Nur private Modelle** sendet, was dieser Browser teilt, und Seiteninhalte, die du aus der Leiste sendest, nur an Bots, deren Modelle alle privat laufen; sonst antwortet das eingebaute Modell von Chrome auf diesem Computer, wo es kann („Es wurde nichts gesendet“), oder es wird nichts gesendet.

**Deine Lesezeichen übernehmen** legt deine Lesezeichen (und Leseliste) einmalig als eine Liste von Titeln und Adressen ins Wissen eines Bots. Danach wird nichts synchronisiert.

**Besprechungsnotizen aus Untertiteln**, wo dein Workspace das hat: Öffne in einem Google-Meet-Anruf den Tab **Mehr** der Leiste und drück **Notizen aus Untertiteln erstellen**, nachdem du den anderen Bescheid gesagt hast (es gibt einen Hinweis zum Einfügen in den Meet-Chat). Ein Banner erscheint auf deinem Bildschirm, solange es läuft. Schalte in Meet zuerst die Untertitel ein: Die Notizen entstehen daraus, und es wird kein Ton aufgenommen. **Stoppen und Notizen schreiben** sendet das Transkript an den Bot; **Stoppen ohne Senden** sendet nichts. Je nachdem, wo du bist, kann das Aufzeichnen dessen, was andere sagen, ihre Einwilligung erfordern.

## Coding-Agents in deinem Browser

Wenn ein Bot Claude Code oder Codex auf deinem Computer ausführt und dieser Browser gekoppelt ist und diesen Bot zulässt, kann der Coding-Agent Seiten in deinem Browser öffnen, um seine Arbeit zu prüfen, auch lokale Adressen wie `http://localhost:3000`. Er arbeitet in der Tabgruppe des Bots nach denselben Regeln wie der Bot: dieselben Rückfragen, gesperrten Websites und Stopp. Sein Zugriff endet mit der Aufgabe des Bots.

## Edge und Firefox

**Edge**: Installiere **Casama** aus den [Edge-Add-ons](https://casama.ai/get/edge). Es ist dieselbe Erweiterung, mit der Seitenleiste und allem auf dieser Seite. Zwei Unterschiede: Edge hat keinen Push-Dienst für Erweiterungen, also kommen Benachrichtigungen zu Freigaben innerhalb einer Minute statt sofort, und andere Neuigkeiten (das Ergebnis einer Routine, die Nachricht eines Bots) erscheinen in der Leiste und am Kennzeichen der Symbolleiste ohne Benachrichtigung; und schnelle Antworten auf deinem Computer nutzen das eingebaute Modell von Edge, wo dein Edge eines hat.

**Firefox** (140 oder neuer): Installiere **Casama** aus den Firefox-Add-ons. Es deckt Fragen zu Seiten, Speichern, Seitenbefehle, das Rechtsklick-Menü, Tastenkombinationen und den Posteingang ab. Es hat keine [Bots in deinem Browser](#bots-in-your-browser) (Firefox hat dafür keine Schnittstelle), kein [Dieser Browser als Gerät](#this-browser-as-a-device), keine Tab-Aufnahme, keine Besprechungsnotizen und keine Helfer [auf Seiten](#on-pages) (Auswahlleiste, Schreibtaste, Website-Helfer und Markierungen): Firefox kann die Anmeldung der Erweiterung nicht vor Skripten schützen, die auf Seiten laufen. Außerdem:

- Die Leiste ist die Seitenleiste von Firefox. Die Taste in der Symbolleiste und <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> öffnen sie.
- Melde dich mit einem Anmeldelink oder einem per E-Mail gesendeten Code an. Es gibt keinen Schritt **Chrome verbinden**: Firefox lässt eine Webseite keine Anmeldung an die Erweiterung übergeben.
- Benachrichtigungen zu Freigaben haben keine Tasten **Freigeben** und **Ablehnen**. Ein Klick darauf öffnet die Freigabe in der Web-App, und sie kommen innerhalb einer Minute an. Andere Neuigkeiten erscheinen in der Seitenleiste und am Kennzeichen.
- **Vorlesen** läuft in der Seitenleiste und stoppt daher, wenn du die Seitenleiste schließt.
- Bei der Installation zeigt Firefox, was die Erweiterung an deinen Casama-Server sendet: deine Anmeldung, deine Nachrichten und die Seiteninhalte, die du sendest. Für das Übernehmen von Lesezeichen wird separat gefragt.

