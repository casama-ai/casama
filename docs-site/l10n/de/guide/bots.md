# Bots und Modelle

Ein Bot ist ein KI-Teamkollege mit eigenen Anweisungen, eigenem Modell, Gedächtnis, Skills, Routinen und Computer. Erstelle für jede Art von Aufgabe, die du vergibst, einen eigenen Bot, etwa einen Posteingangs-Assistenten, einen Rechercheur oder einen Programmierer, und gib jedem das Modell und die Grenzen, die zur Arbeit passen.

<ReelStrip :ids="['g6', 'g6b']" />

## Was ein Bot hat

| Teil | Was es ist |
| --- | --- |
| Name und Bild | Ein eigenes Bild, ein Wolken-Maskottchen oder Initialen, angezeigt in der Seitenleiste, bei jeder Antwort, bei Anrufen, in Widgets und auf der Watch. |
| Anweisungen | Dauerhafte Anweisungen (sein System-Prompt): seine Rolle, wie er arbeitet, sein Stil und seine Grenzen. |
| Modell | Ein Modellschlüssel aus deinem Workspace plus eine Modell-ID. Ein Bot kann auch Ausweichmodelle und ein günstigeres Modell für interne Schritte haben. Auf Casama Cloud wählt Casama das Modell, und du brauchst keinen Schlüssel. |
| Autonomie | Wie oft er fragt, bevor er handelt. Siehe [Autonomie und Freigaben](/guide/autonomy). |
| Budget | Eine Kostengrenze pro Durchlauf und pro Tag. Siehe [Budgets und Grenzen für Durchläufe](#budgets-and-run-limits). |
| Computer | Wo er Befehle ausführt, surft und Dateien aufbewahrt. Siehe [Computer](/guide/computers). |
| Gedächtnis, Skills, Routinen | Was er sich merkt, die Anweisungen, die er laden kann, und Arbeit, die er später selbstständig erledigt. |

## Einen Bot erstellen

Auf Casama Cloud laufen Bots mit den eigenen Modellen von Casama, du musst also vorher nichts einrichten. Auf einem selbst gehosteten Server brauchst du einen Modellschlüssel; hat dein Workspace keinen, zeigt der Dialog **Neuer Bot** direkt das Formular zum Hinzufügen eines Schlüssels.

1. Wähle in der Seitenleiste **Hinzufügen** (die Taste **+**) und dann **Neuer Bot**.
2. Tippe unter **Persona** auf eine der Schnellauswahlen oder auf **Alle durchsuchen**, um jede Persona zu sehen (siehe [Personas und Starter-Bots](#personas-and-starter-bots)). Lass es auf **Leer**, um bei null anzufangen. Die Karte unter der Auswahl zeigt die Persona und enthält ihre **Anweisungen**; bearbeite sie nach Belieben.
3. Gib unter **Name und Symbol** einen **Bot-Name** ein und wähle **Bild** (ein eigenes), ein Wolken-Maskottchen oder **Initialen**. Lässt du den Namen leer, heißt der Bot Chief.
4. Nur selbst gehostet: Der Modellschlüssel und das Modell, die Casama für dich ausgewählt hat, stehen unter **Erweitert**. Ändere sie dort, wenn du möchtest.
5. Wähle **Erstellen**. Der Chat des Bots öffnet sich, bereit für deine erste Nachricht.

Neue Bots starten mit der Autonomie **Bei riskanten Aktionen fragen** (außer eine Persona legt eine andere Stufe fest), sind für alle im Workspace sichtbar und bekommen ein Budget von $1 pro Durchlauf und $10 pro Tag.

In der CLI nimmt `casama bot create` dieselben Optionen plus ein paar, die die App nicht zeigt:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Lass `--model` weg, um das Standardmodell des Servers für den Anbieter des Schlüssels zu verwenden. Alle Flags findest du unter [CLI](/develop/cli).

## Einen Modellschlüssel hinzufügen

Auf einem selbst gehosteten Server denken Bots mit deinen eigenen Schlüsseln von Modellanbietern. Schlüssel gehören zu einem Workspace, werden verschlüsselt gespeichert und nach dem Speichern nie wieder angezeigt.

Auf Casama Cloud heißt dieser Bildschirm **Modelle** (oder **Dienstschlüssel**, wenn eigene Modellanbieter aus sind). Unter **Wer deine Bots betreibt** können Workspace-Admins bei **Casama** bleiben (in deinem Abo enthalten, mit den [Credits](/guide/usage#credits) des Workspace) oder den Standard des Workspace auf **Dein eigener Anbieter** umstellen, sodass Bots ohne Credit-Kosten mit deinem eigenen API-Schlüssel laufen. Einzelne Bots können dem Standard des Workspace folgen, bei Casama bleiben oder einen bestimmten Schlüssel nutzen.

1. Geh zu **Einstellungen** → **Modellschlüssel** (**Modelle** auf Casama Cloud).
2. Wähle unter **Schlüssel hinzufügen** einen **Anbieter**, gib dem Schlüssel eine **Bezeichnung** und füge den **API-Schlüssel** ein. Für deinen eigenen Server gib außerdem seine **Basis-URL** ein, zum Beispiel `http://localhost:11434/v1`.
3. Wähle **Schlüssel hinzufügen**.
4. Zum Prüfen öffnest du das Menü **Mehr** des Schlüssels und wählst **Schlüssel testen**. Casama macht einen Aufruf mit einem Token und zeigt **Schlüssel funktioniert** mit dem Modell und der benötigten Zeit.

Jeder Schlüssel zeigt **Funktioniert**, **Schlägt fehl** oder **Nicht getestet**. **Entfernen** löscht einen Schlüssel; Bots, die ihn nutzen, funktionieren nicht mehr, bis du ihnen einen anderen Schlüssel gibst.

Diese Anbieter können einen Bot betreiben:

| Anbieter | Hinweise |
| --- | --- |
| OpenRouter | Empfohlen. Ein Schlüssel erreicht Modelle vieler Anbieter. |
| OpenAI | Der erste OpenAI-Schlüssel liefert dem Workspace außerdem Embeddings für die Suche in Gedächtnis und Wissen. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| OpenAI-kompatibler Server | Ollama, LM Studio, vLLM oder jeder Server mit einer API im OpenAI-Stil. Braucht eine **Basis-URL**. Seine Aufrufe werden in der Nutzung mit $0 erfasst. Siehe [Lokale Modelle](#local-models). |
| ChatGPT | Dein ChatGPT-Abo, verbunden per Anmeldung statt mit einem Schlüssel. Siehe unten. |

Derselbe Bildschirm nimmt auch Schlüssel an, die Bots andere Fähigkeiten geben, aber keinen Bot betreiben können: Brave Search, Tavily, Parallel und Serper (Websuche; dein eigener Schlüssel wird zuerst versucht, dann die Suche des Servers), Treg (kostenpflichtige Daten) sowie Google Maps und Mapbox (Reisezeiten). Bilder laufen über einen OpenRouter-Schlüssel, ebenso Video, Vorlesen und Diktieren. Ein Google-AI-Schlüssel ist nur für Live-Anrufe.

In der CLI: `casama credential add --provider openrouter --label Default`.

## Lokale Modelle

Ein Modell auf deinem eigenen Computer oder in deinem Netzwerk (Ollama, LM Studio, vLLM) betreibt deine Bots kostenlos, auf einem selbst gehosteten Server. Füge es als **OpenAI-kompatibler Server** mit seiner Basis-URL hinzu, zum Beispiel `http://127.0.0.1:11434/v1` für Ollama auf demselben Computer.

- **Bilder:** Offene Modelle, die Bilder lesen, werden am Namen erkannt (Gemma 3 und 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral und andere), sodass die Bilder, die du sendest, bei ihnen ankommen. Jedes andere markierst du an seinem Schlüssel: `casama credential set <id> --vision-model my-model`.
- **Gedächtnissuche:** Lade ein Embedding-Modell und trag es am Schlüssel ein, dann findet die Suche in Gedächtnis und Wissen Treffer nach Bedeutung, auf deinem eigenen Rechner: `ollama pull embeddinggemma`, dann `casama credential set <id> --embedding-model embeddinggemma`. Ohne ein solches Modell sucht die Suche nach Wörtern.
- **Was weiterhin Internet oder einen anderen Schlüssel braucht:** Webseiten und Suche, Cloud-Apps, Chat-Apps, Pushes auf dein Telefon, das Erstellen von Bildern und Videos, Vorlesen und Diktieren (ein OpenRouter-Schlüssel) sowie Live-Anrufe (ein Google-AI-Schlüssel).
- **Geschwindigkeit:** Jede Antwort sendet die Anweisungen und Tools des Bots mit, ein paar Tausend Tokens. Auf einem Laptop braucht ein 12B-Modell eine Minute oder länger pro Antwort.

## Ein ChatGPT-Abo verbinden

Mit einem passenden ChatGPT-Abo kannst du deine Bots über das Abo statt über einen API-Schlüssel laufen lassen. Ihre Modellaufrufe zählen auf die Limits deines Abos, und nur du kannst es nutzen.

1. Öffne die Desktop-App (macOS, Windows oder Linux).
2. Geh zu **Einstellungen** → **Modellschlüssel** und wähle **Mit ChatGPT fortfahren**.
3. Melde dich im Browser bei ChatGPT an und erlaube die Abo-Nutzung. Der Schlüssel erscheint als **ChatGPT-Abo**.

In der CLI führst du stattdessen `casama credential chatgpt` aus. Telefone und die Web-App können die Anmeldung nicht starten, weil OpenAI nur zu einer Adresse auf demselben Computer zurückkehrt; sie verweisen dich auf die Desktop-App oder die CLI.

So funktioniert ein ChatGPT-Abo in Casama:

- **Nur du kannst es nutzen.** Ein Durchlauf nutzt dein Abo nur, wenn er für dich handelt: eine Nachricht, die du gesendet hast, eine Routine, die du erstellt hast, oder Arbeit, die von einem davon ausging. In den Durchläufen aller anderen wechselt der Bot zu seinem nächsten Modell, oder der Durchlauf schlägt mit einer Nachricht fehl, dass das Abo nicht ihnen gehört.
- **Abo-Limits.** Erreichst du das Limit deines Abos, stoppt der Durchlauf. Um stattdessen mit dem nächsten Modell des Bots weiterzumachen (was Geld kosten kann), schalte im Menü des Schlüssels **Nächstes Modell des Bots am Abo-Limit nutzen** ein. Der Chat zeigt dann „Zum nächsten Modell gewechselt“.
- **Kosten.** Die Abo-Nutzung wird in der Nutzung mit $0 erfasst.
- **Status.** Der Schlüssel zeigt **Verbunden**, **Abo-Nutzung aus** (du hast dich angemeldet, aber die Abo-Nutzung nicht erlaubt) oder **Erneut anmelden** (die Anmeldung funktioniert nicht mehr; nutze **Erneut verbinden** in der Desktop-App).
- **Nutzung verwalten** öffnet deine ChatGPT-Einstellungen. **Entfernen** widerruft auch die Anmeldung.
- Das Abo liefert keine Embeddings. Ohne OpenAI-API-Schlüssel (oder einen OpenAI-kompatiblen Schlüssel, für den über die API ein Embedding-Modell festgelegt ist) nutzen Gedächtnis- und Wissenssuche nur Volltextsuche, außer der Server hat einen gemeinsamen OpenRouter-Schlüssel.

Selbst gehostete Server bieten die ChatGPT-Anmeldung standardmäßig an; Server mit eingeschalteter Abrechnung nicht. Der Admin des Servers steuert das mit `CHATGPT_SIGN_IN` (siehe [Konfiguration](/self-hosting/configuration)).

## Ein Modell wählen

Auf einem selbst gehosteten Server öffnet das Feld **Modell** die Ansicht **Modell wählen**, eine durchsuchbare Liste der Modelle, die der gewählte Schlüssel nutzen kann. Casama Cloud zeigt keine Modellfelder.

- Zuerst kommen die Modelle unter **Empfohlen**, dann **Alle Modelle**.
- Die Liste kommt live vom Anbieter: der Katalog von OpenRouter; die Modelllisten von OpenAI, xAI, Anthropic und Google; oder `<base URL>/models` auf einem OpenAI-kompatiblen Server. Embedding-, Bild-, Audio- und Batch-Modelle werden ausgelassen. Listen werden 10 Minuten zwischengespeichert.
- Ist der Anbieter nicht erreichbar, siehst du „Vorgeschlagene Modelle werden angezeigt“ mit dem Grund.
- Du kannst immer jede beliebige Modell-ID eintippen und **„…“ verwenden** wählen.

Um das Modell eines Bots später zu ändern, öffne sein Profil, ändere **Modellschlüssel** oder **Modell** und wähle dann **Änderungen speichern**.

### Das Standardmodell

Überall, wo Casama ein Modell vorschlägt, nutzt es:

| Schlüssel | Standardmodell | Modell-ID |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Andere Anbieter haben kein Standardmodell, du wählst also eines aus. Casama ersetzt nie ein Modell, das du gewählt hast. Ein Server-Admin kann die Vorschläge mit `DEFAULT_MODEL_OPENROUTER` und `DEFAULT_MODEL_OPENAI` ändern.

Diese eingebauten Standards laufen mit **mittlerem** Denkaufwand, außer der Bot legt etwas anderes fest. Über die API nimmt jede Modellwahl optional ein `reasoning_effort` an: `none`, `low`, `medium`, `high`, `xhigh` oder `max`.

### Ausweichmodelle und günstige Modelle

Jeder Bot hat ein Hauptmodell, bis zu fünf Ausweichmodelle in fester Reihenfolge und optional ein günstiges Modell.

- **Ausweichmodelle** übernehmen, wenn ein Modellaufruf mit einem Fehler scheitert, bei dem sich ein neuer Versuch lohnt (Ratenlimits, Anbieterfehler oder keine Antwort innerhalb von 60 Sekunden), bevor eine Antwort begonnen hat.
- **Das günstige Modell** übernimmt interne Schritte: Erinnerungen herausziehen, Unterhaltungen zusammenfassen und Titel vergeben. Ohne eines nutzt Casama das kleine Modell desselben Anbieters, mit dem Hauptmodell als Ausweichmodell: DeepSeek V4.1 Flash 1017 bei OpenRouter, GPT-6 Luna bei OpenAI, Claude Haiku 5.5 bei Anthropic und Gemini 3.5 Flash-Lite bei Google. Andere Anbieter nutzen das Hauptmodell.

Ausweichmodelle und das günstige Modell legst du mit `casama bot create` oder über die API (`model_policy`) fest.

## Personas und Starter-Bots

Eine Persona füllt mit einem Tippen Name, Maskottchen und Anweisungen eines Bots aus. Du kannst alles vor und nach dem Erstellen des Bots bearbeiten. Manche Personas bringen auch Skills oder Routinen mit.

1. Tippe im Blatt **Neuer Bot** unter **Persona** auf eine Schnellauswahl oder auf **Alle durchsuchen**.
2. Such in **Persona wählen** oder stöbere nach Gruppe, und wähle **Vorschau**, um die **Anweisungen** einer Persona zu lesen und zu sehen, was du sie fragen kannst (**Frag zum Beispiel**).
3. Wähle **… verwenden**.

Um die Anweisungen eines bestehenden Bots auszutauschen, öffne sein Profil und wähle **Persona laden**. Nur die Anweisungen ändern sich; Skills und Routinen bleiben, wie sie sind.

| Gruppe | Personas |
| --- | --- |
| Arbeit | Persönlicher Assistent (Casama), Assistent, Briefing (Routine für das Morgen-Briefing), Support, Vertrieb, Produkt, Betrieb (stündliche Routine zur Systemprüfung), Posteingang sortieren (Routine für den Posteingang an Werktagen morgens), Kundenakquise, Bewerbervorauswahl, Koordinator |
| Recherche | Rechercheur (Skill für Rechercheberichte), Analyst, Tutor |
| Entwicklung | Programmierer (Skill für Codeänderungen), QA, Designer, Bug-Triage |
| Kreativ | Autor, Marketing, Social Media (Routine für den wöchentlichen Content-Plan), Übersetzer |
| Leben | Reisen, Budget, Coach, Koch, Ausgabenabgleich |

**Persönlicher Assistent** steht überall an erster Stelle: Das ist Casama selbst, der Allround-Assistent für E-Mail und Kalender, Recherche, Besorgungen, Pläne und Dinge zum Erstellen, und der Bot, den er erstellt, heißt Casama. Jede andere Persona trägt einen eigenen Personennamen, etwa Anna für Assistent oder Rome für Reisen, und keine zwei Personas von Casama teilen sich einen.

Der Koordinator plant größere Aufgaben, teilt sie in Tickets auf und übergibt sie an andere Bots. Siehe [Bots, die zusammenarbeiten](/guide/bots-together).

Weitere Personas kommen aus der [offenen Galerie](https://gallery.casama.ai/#bot), etwa Lernpartner und Haushaltsorganisator, und zeigen bei **Von**, wer sie erstellt hat. Neue erscheinen ohne App-Update. Alle können per Pull Request an [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) eine vorschlagen; eine Persona aus der Galerie fragt vor dem Handeln, mindestens vor riskanten Aktionen.

## Dein erster Bot

Wenn du dich zum ersten Mal anmeldest und noch zu keinem Workspace gehörst, fragt Casama zuerst **Wie sollen Bots dich nennen?** Dann erstellt es einen Workspace mit deinem Namen („Bereich von &lt;dein Name&gt;“) und einen privaten Bot namens Casama und öffnet seinen Chat. Er startet mit den Anweisungen der Persona **Persönlicher Assistent**, die du wie bei jedem Bot bearbeiten kannst. Wer per Einladung beitritt, überspringt das. Um stattdessen Schritt für Schritt einen Workspace zu erstellen oder beizutreten und einen Schlüssel hinzuzufügen, wähle **Manuell einrichten**, während der Bereich angelegt wird.

Der Chat öffnet sich leer, genau wie bei einem neuen Bot: „Sag Hallo zu Casama.“, Kacheln für **Verbinde deine Apps** und ein paar Starter-Anfragen, die du antippen kannst. Dieser Chat ist die Unterhaltung [Allgemein](/guide/chat) deines Bots, in der auch seine Briefings und Vorschläge landen.

- Auf Casama Cloud hat der Bot schon ein Modell. Auf einem selbst gehosteten Server nutzt er den ersten Schlüssel, der ein Standardmodell hat. Gibt es noch keinen Schlüssel, füge zuerst unter **Einstellungen** → **Modellschlüssel** einen hinzu; sonst schlägt deine erste Nachricht mit einer Taste **Modellschlüssel hinzufügen** fehl.
- Der erste Bot startet mit eingeschalteten [Meldungen](/guide/routines#check-ins), damit er sich melden kann, wenn etwas dich braucht.
- Führe das [Einrichtungsgespräch](#the-setup-interview) aus, wann immer du willst, damit der Bot seine eigenen Anweisungen, Routinen und Verbindungen vorschlägt.

## Das Einrichtungsgespräch

Das Einrichtungsgespräch besteht aus ein paar kurzen Fragen, nach denen der Bot seine eigenen Anweisungen, Routinen und die zu verbindenden Konten vorschlägt. Ein neuer Bot öffnet sich direkt in einem leeren Chat, du kannst also einfach lostippen; führe das Gespräch aus, wann immer du willst.

1. Öffne das Profil des Bots und wähle **Einrichtung erneut ausführen** (unter **Erweitert**).
2. Beantworte drei bis sechs Fragen auf interaktiven Karten: die Arbeit, wie du Texte geschrieben haben willst, die Tools und Konten, die er nutzen soll, und einen etwaigen Zeitplan.
3. Prüf den Vorschlag auf seiner Freigabekarte: neue Anweisungen, bis zu fünf Erinnerungen, bis zu fünf Routinen (in deiner Zeitzone geplant) und die hinzuzufügenden Verbindungen.
4. Gib ihn frei. Der Bot kann sich nicht für dich bei Konten anmelden, also sagt er dir, welche du verbinden sollst.

Du kannst es so oft ausführen, wie du willst. Bots, die von anderen Bots erstellt wurden, starten ebenfalls mit ausstehender Einrichtung.

::: tip
Der Vorschlag hat ein hohes Risiko und wartet daher unter **Vor dem Handeln fragen** und **Bei riskanten Aktionen fragen** auf dich. Ein Bot mit **Eigenständig handeln** übernimmt ihn ohne Nachfrage.
:::

## Bot-Profil

Öffne den Chat eines Bots und tippe auf seinen Namen, oder wähle **Mehr** (die Taste **…**) und dann **Bot-Profil**. Ändere Name, Symbol, Anweisungen, Modell (nur selbst gehostet) oder Autonomie und wähle dann **Änderungen speichern**.

### Gib deinem Bot ein Bild

Ein Bot kann jedes Bild verwenden: ein Foto, das Logo deines Teams, eine Figur, die du gezeichnet hast, oder eines, das Casama für ihn zeichnet.

1. Tippe im Profil des Bots oben auf sein großes Bild (es hat ein Kamera-Symbol) oder auf **Bild**, die erste Wahl unter **Symbol**.
2. Wähle **Foto aufnehmen** (Telefone), **Foto auswählen**, **Bild einfügen** (wenn eines in der Zwischenablage ist) oder **Mit KI erstellen**.
3. Verschiebe und skaliere das Bild unter dem Rahmen. Ziehen verschiebt es; zum Zoomen die Finger zusammenführen, scrollen oder den Schieberegler nutzen; doppelt tippen zoomt auf eine Stelle. **Drehen** und **Spiegeln** sind in der Werkzeugleiste, und **Zurücksetzen** stellt den Ausgangszustand wieder her. Die kleinen Vorschauen zeigen beim Verschieben, wie es in der Seitenleiste aussieht, hell und dunkel.
4. Wähle **Fertig**. Das neue Bild erscheint sofort; **Rückgängig** in der Nachricht holt das alte zurück.

Weitere Wege:

- **Zieh ein Bild** vom Schreibtisch auf das Bild des Bots (Mac, Windows, Linux, die Web-App und iPad).
- **Einfügen**: Tippe auf das Bild des Bots und drück dann Cmd+V (Strg+V unter Windows und Linux).
- **Aus einem Chat oder der Bibliothek**: Öffne ein Bild und wähle **Als Bild für Ada verwenden** (oder **Als Bild für einen Bot verwenden**, um den Bot auszuwählen).
- **Frag den Bot**: „Nimm dieses Bild als dein Bild“ mit einem Bild im Chat, oder „Zeichne dir ein neues Bild“. Das kann er nur für jemanden tun, der ihn verwaltet, und „rückgängig“ macht es wieder rückgängig.

Das Blatt listet außerdem die **Zuletzt** verwendeten Bilder des Bots auf (ein Tippen wechselt zurück), **Neu zuschneiden** (öffnet das Bild so, wie es vor dem Zuschneiden war, mit dem Rahmen dort, wo du ihn gelassen hast) und **Bild entfernen**, das zum vorherigen Maskottchen oder zu den Initialen zurückkehrt.

Bilder mit durchsichtigen Stellen, etwa Logos, können kleiner im Rahmen sitzen. Wähle unter **Hintergrund** **Keine** (keine Kachel, wie bei einem Maskottchen), die eigene Farbe des Bots, **Weiß** oder **Schwarz**.

**Mit KI erstellen** bietet Stile wie **Casama Cloud** (ein neues Wolken-Maskottchen), **Weiches 3D**, **Aquarell**, **Flaches Icon**, **Pixel-Art**, **Linienzeichnung** und **Foto**. Beschreib, was es zeigen soll, oder lass das Feld leer, und Casama leitet es aus Name und Anweisungen des Bots ab. Jedes Tippen zeichnet zwei; jedes kostet dieselben Bild-Credits wie jedes andere Bild, das Casama erstellt, nach derselben Sicherheitsprüfung.

Die Farben des Bots (im Chat, bei Anrufen, in Widgets) stammen aus seinem Bild. Das Bild eines Bots bleibt in seinem Workspace: Eine Vorlage, ein Paket oder eine A2A-Card des Bots verwendet stattdessen das Maskottchen, das er vorher hatte. Bis zu 20 neue Bilder pro Tag und Bot.

Kacheln oben öffnen **Computer**, **Gedächtnis**, **Routinen**, **Apps** (welche Integrationen des Workspace er nutzen darf) und **Bibliothek** (alles, was er erstellt hat; siehe [Bibliothek](/guide/library)) des Bots. Darunter:

| Zeile | Was sie bewirkt |
| --- | --- |
| **Ordner** | Gruppiert Bots in der Seitenleiste. |
| **Teilen** | Wer mit ihm chatten, ihn bearbeiten oder verwalten kann. Siehe [Vorlagen, Teilen und Import](/guide/sharing). |
| **Computer** | Welchen Computer der Bot nutzt. **Automatisch** bedeutet seinen privaten Computer, falls er einen hat, sonst den Team-Computer. |
| **Stimme** | Seine Vorlesestimme und die Tools, die er bei Anrufen hat. Siehe [Sprache und Anrufe](/guide/voice). |
| **Wissen** | Dokumente, die er durchsuchen und zitieren kann. Siehe [Gedächtnis und Wissen](/guide/memory). |
| **Meldungen**, **Benachrichtigungen von diesem Bot** | Sein Morgen-Briefing und seine Vorschläge sowie seine Ruhezeit. |

Unter **Erweitert**:

| Zeile | Was sie bewirkt |
| --- | --- |
| **Aktionsregeln**, **Beobachtungen** | Was er ohne Nachfrage tun darf und was er im Blick behält. |
| **Plugins** | Skills und Tools aus Plugin-Paketen. Siehe [Plugins](/develop/plugins). |
| **Chat-Apps**, **Verknüpfte Bots**, **Als A2A-Agent veröffentlichen** | Externe Chat-Apps, Bots vertrauter Kontakte und externe Agents. |
| **Als Vorlage teilen** | Eine Datei oder ein Link mit Anweisungen, Skills und Routinen. |
| **Aktivität** | Jeder Durchlauf, Schritt für Schritt. |
| **Replays** | Aufgezeichnete Schritte, die er ohne Nachdenken ausführt. Siehe [Durch Vormachen beibringen](/guide/teach#replays). |
| **Einstellungsverlauf** | Jede Änderung an seinen Einstellungen und wer sie gemacht hat, mit **Diese Einstellungen wiederherstellen**. |
| **Einrichtung erneut ausführen** | Startet ein neues Einrichtungsgespräch. |

Ganz unten:

| Zeile | Was sie bewirkt |
| --- | --- |
| **Alle Chats löschen** | Löscht jeden Chat mit dem Bot, den du löschen darfst. Gruppenchats und Chats, in denen er gerade arbeitet, bleiben, ebenso seine Erinnerungen, Nutzungsdaten und alles, was er erstellt hat. Siehe [Einen Chat löschen](/guide/chat#delete-a-chat). |
| **Bot archivieren** | Entfernt ihn aus der Seitenleiste und stoppt ihn. Seine Chats und sein Verlauf bleiben erhalten; hol ihn über **Hinzufügen** → **Archivierte Bots** zurück. |

## Budgets und Grenzen für Durchläufe

Jeder Durchlauf wird beim Start und noch einmal vor jedem Modellschritt mit seinen Grenzen abgeglichen. Ein Durchlauf, der eine Grenze erreicht, stoppt, schlägt mit einer klaren Meldung fehl und behält alles, was er bis dahin getan hat.

| Grenze | Standard | Fehlercode |
| --- | --- | --- |
| Kosten eines Durchlaufs | $1 | `budget_exceeded` |
| Kosten eines Bots pro Tag (UTC) | $10 | `daily_budget_exceeded` |
| Monatliches Kostenkontingent des Workspace | Keins | `quota_exceeded` |
| Modellschritte in einem Durchlauf | Je nach Abo (Kostenlos 40, Plus 60, Pro 100, Max 150; selbst gehostet 100) | `max_steps_exceeded` |
| Zeit für einen Durchlauf | 30 Minuten | `wall_time_exceeded` |
| Kein Modell festgelegt | | `no_model_configured` |

Bei gehosteten Abos kann ein Durchlauf auch mit `out_of_credits` oder `computer_hours_exceeded` stoppen. Kontingente und Ausgaben findest du unter [Nutzung, Budgets und Abos](/guide/usage).

Gehen einem Chat-Durchlauf die Schritte oder die Zeit aus, verstummt der Bot nicht: Er antwortet noch einmal, ohne Tools, mit dem, was er geschafft hat, was ihn blockiert hat und was er vorschlägt.

Zeit, in der auf dich gewartet wird (eine Freigabe, ein Geheimnis oder eine Übernahme), zählt nicht zu den 30 Minuten. Weil die Prüfung zwischen den Schritten läuft, kann ein einzelner Schritt einen Durchlauf leicht über seine Grenze bringen. Die heutigen Kosten eines Bots stehen auf seiner Karte in der Bot-Liste.

## Wie Bots Tools laden

Ein Bot mit vielen Integrationen kann Hunderte Tools haben. Jede Definition bei jedem Aufruf mitzuschicken kostet Tokens. Hat ein Bot also mehr als 30 Tools zur Verfügung, startet er mit seinen Kern-Tools (Gedächtnis, Skills, Aufgaben, Benachrichtigungen, Karten und Einrichtung) plus einem einzeiligen Verzeichnis der anderen Tool-Gruppen. Eine Gruppe lädt er, wenn er sie braucht, und behält sie für den Rest des Durchlaufs.

Das siehst du eventuell als Schritt im Chat. Sonst ändert sich nichts: Der Bot kann weiterhin jedes Tool nutzen, das ihm erlaubt ist. Server-Admins können den Schwellenwert mit `LAZY_TOOLS_THRESHOLD` ändern (`0` schaltet es aus).

## Bots, die ihre eigene Einrichtung ändern

Bitte einen Bot um eine neue Fähigkeit, und oft kann er sie selbst einrichten. Alles, womit er mehr erreichen kann, zeigt dir immer zuerst eine Freigabekarte, egal welche Autonomie oder Regeln er hat. Alles, was ihn nur vorsichtiger oder leiser macht, passiert sofort.

| Ein Bot kann | Wie er fragt |
| --- | --- |
| Einen MCP-Server für sich hinzufügen: einen entfernten über seine https-Adresse oder einen, den er auf seinem eigenen Computer mit einem Befehl wie `npx -y some-mcp-server` ausführt | Fragt immer |
| Eine App, die nicht eingebaut ist, über ihren MCP-Server anbieten (er kann einen in der öffentlichen MCP-Registry nachschlagen) | Zeigt eine Karte mit **Verbinden**. Dort meldest du dich an oder fügst einen Schlüssel ein. Siehe [Apps, die nicht im Katalog sind](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Eine der Verbindungen des Workspace nutzen, optional nur einige ihrer Tools | Fragt immer |
| Ein Plugin vorschlagen | Zeigt eine Karte, die den Installationsbildschirm des Plugins öffnet, wo du es prüfst und eventuelle Schlüssel eingibst |
| Einen neuen Look für die App vorschlagen (ein Theme, Farben, Schriften, hell oder dunkel) | Zeigt eine Karte. **Anwenden** ändert den Look nur auf diesem Gerät, mit **Rückgängig** |
| Eine Aktionsregel für sich hinzufügen | **Vorher fragen** und **Mir übergeben** gelten sofort. Regeln mit **Einfach machen** fragen immer, und Zahlungen oder Anmeldungen kann er nie erlauben |
| Eine Website oder ein GitHub-Repository zu seinem Wissen hinzufügen | Wie jede andere Aktion mit mittlerem Risiko |
| Keine Benachrichtigungen mehr senden oder eine eigene Ruhezeit festlegen | Leiser gilt sofort. Für die Rückkehr zu deinen üblichen Zeiten fragt er |
| Einen von ihm hinzugefügten Server entfernen, eine Verbindung nicht mehr nutzen, sein eigenes Wissen entfernen | Fragt nie |

Ein Schlüssel für einen Server wird als `{{secret:NAME}}` aus **Einstellungen** → **Erweitert** → **Geheimnisse** eingetragen. Gibt es das Geheimnis noch nicht, fragt dich der Bot zuerst im Chat danach, und es muss für den Host des Servers erlaubt sein. Neue Tools stehen ab der nächsten Nachricht des Bots bereit.

Bots können weder Abrechnung, Mitglieder, Verschlüsselungsschlüssel, Geheimnisse und Teilen noch ihre eigene Autonomie oder ihr Budget ändern.

## Grenzen

- Ein Bot behält seine eigene Kopie eines Schlüssels, den er einem Server gibt. Änderst du das Geheimnis später, entferne den Server und lass den Bot ihn neu hinzufügen.
- Ein Server, den ein Bot auf seinem Computer ausführt, nimmt nur einfache Einstellungen an, keine Geheimnisse. Für einen, der einen Schlüssel braucht, nutze ein Plugin.
- Die App hat keine Felder für Budgets, Ausweichmodelle, das günstige Modell oder den Denkaufwand. Leg sie beim Erstellen des Bots mit `casama bot create` oder über die API fest. Ein Bot kann das Budget eines anderen Bots auch mit seinem Tool `bots.update` ändern, aber nie über sein eigenes hinaus.
- Die ChatGPT-Anmeldung funktioniert nur in der Desktop-App oder der CLI. Das gehostete Casama braucht die Zustimmung von OpenAI, bevor es sie anbieten kann.

## Verwandte Themen

- [Mit einem Bot chatten](/guide/chat)
- [Autonomie und Freigaben](/guide/autonomy)
- [Nutzung, Budgets und Abos](/guide/usage)
- [Vorlagen, Teilen und Import](/guide/sharing)
- [CLI](/develop/cli)
