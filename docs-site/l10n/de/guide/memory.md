# Gedächtnis und Wissen

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Bots merken sich, was an dir und deiner Arbeit wichtig ist, damit du dich nicht wiederholen musst: Was du einem Bot in einem Chat sagst, kann er im nächsten wieder abrufen. Wissen ist etwas anderes: Das sind Dokumente, die du einem Bot gibst, etwa Dateien, eine Website oder ein GitHub-Repository, und die er durchsucht und zitiert, wenn sie relevant sind.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Gedächtnis | Wissen |
| --- | --- | --- |
| Was es enthält | Kurze Notizen: Fakten, Vorlieben, Zusammenfassungen früherer Arbeit | Deine Dokumente, in Abschnitte aufgeteilt |
| Woher es kommt | Der Bot schreibt es, während ihr chattet | Du fügst Quellen hinzu; Casama liest sie |
| Wie der Bot es nutzt | Die relevantesten Notizen sind in jedem Durchlauf dabei | Der Bot durchsucht es, wenn eine Frage es erfordert, und nennt die Quelle |
| Wo du es verwaltest | **Gedächtnis** | **Bot-Profil** → **Wissen** |

## Was Bots sich merken

Jeder Bot hat sein eigenes Gedächtnis; Bots lesen nie das Gedächtnis anderer Bots. Eine Erinnerung gehört zu einer dieser Arten:

| Art | Was es ist |
| --- | --- |
| **Fakt** | Etwas, das über dich, deine Arbeit oder die Menschen, mit denen du arbeitest, zutrifft. |
| **Vorliebe** | Wie du Dinge gern erledigt haben möchtest, etwa ein Schreibstil oder ein Format. |
| **Episode** | Eine Zusammenfassung eines früheren Teils einer langen Unterhaltung. |
| **Zusammenfassung** | Eine Zusammenfassung früherer Arbeit. |

Erinnerungen entstehen auf drei Wegen:

- **Nach jedem Durchlauf** liest das günstige Modell des Bots den letzten Austausch und speichert bis zu 10 dauerhafte Fakten und Vorlieben. Smalltalk und einmalige Anfragen werden übersprungen.
- **Wenn du darum bittest**, speichert der Bot selbst eine Erinnerung („merk dir, dass ich in America/Chicago bin“). Das Speichern einer Erinnerung braucht nie deine Freigabe, egal wie autonom der Bot ist.
- **Wenn ein Chat lang wird**, werden ältere Nachrichten zusammengefasst, sobald der Verlauf des Chats etwa 16.000 Tokens überschreitet (oder 70 % des Kontextfensters des Modells, falls das kleiner ist), und die Zusammenfassung wird als Episode gespeichert.

Eine neue Erinnerung, die fast dasselbe sagt wie eine bestehende, aktualisiert diese, statt eine Kopie hinzuzufügen. Ohne Embeddings werden nur exakte Duplikate erkannt.

### Wie Bots sich erinnern

Zu Beginn jedes Durchlaufs bekommt der Bot die 8 Erinnerungen, die am besten zu deiner Nachricht passen, plus alle angehefteten Erinnerungen. Casama findet sie über die Bedeutung und über passende Wörter zusammen.

Die Suche nach Bedeutung braucht Embeddings. Sie nutzen den OpenAI-API-Schlüssel des Workspace oder sonst den gemeinsamen OpenRouter-Schlüssel des Servers (wie auf Casama Cloud). Ohne beides findet das Erinnern nur passende Wörter. Die Anmeldung mit einem ChatGPT-Abo liefert keine Embeddings.

## Gedächtnis ansehen und bearbeiten

1. Öffne den Chat eines Bots, wähle **Mehr** (die Schaltfläche **…**) → **Bot-Profil** und dann **Gedächtnis**.
2. Jede Erinnerung zeigt ihre Art. Tippe etwas ins Suchfeld, um die Liste zu filtern: Jedes eingegebene Wort muss passen, in beliebiger Reihenfolge.
3. Öffne das Menü einer Erinnerung für:
   - **Anheften** oder **Lösen**: Angeheftete Erinnerungen sind immer im Kontext des Bots.
   - **Bearbeiten**: Ändere den Text. Der Bot nutzt die neue Version, wenn sie das nächste Mal relevant ist.
   - **Löschen**: Die Erinnerung ist endgültig weg.

### Selbst eine Erinnerung hinzufügen

1. Wähle auf dem Bildschirm **Gedächtnis** die Option **Erinnerung hinzufügen** (die Schaltfläche **+**).
2. Wähle **Fakt** oder **Vorliebe** und schreib sie auf, zum Beispiel „Unser Geschäftsjahr beginnt im April“.
3. Wähle **Speichern**.

Sie wird wie jede Erinnerung gespeichert, die der Bot gespeichert hat. Nur Personen, die den Bot verwalten, können hier Erinnerungen hinzufügen. Du kannst es dem Bot auch im Chat sagen oder Erinnerungen importieren (siehe unten).

Über die CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Über dich

Das Bot-Gedächtnis gehört zu einem Bot. **Über dich** gehört dir, und jeder Bot, den du nutzt, liest es, in jedem Workspace. Öffne es über die Karte oben in den **Einstellungen**.

Auch dein Profilfoto legst du hier fest: Tippe darauf für **Foto aufnehmen**, **Foto auswählen** oder **Foto entfernen**. Wenn du dich mit Google angemeldet hast, wird dein Google-Foto beim ersten Mal übernommen, und **Mein Google-Foto nutzen** holt es zurück. Dein Foto erscheint auf deinem Avatar und in der Mitgliederliste des Workspace.

| Feld | Wo Bots es nutzen |
| --- | --- |
| **Wie sollen Bots dich nennen?** | Überall. Wird aus deinem Anmeldenamen übernommen und einmal im Willkommens-Chat abgefragt. |
| **Pronomen** (optional) | Überall. |
| **Wie ich Antworten mag** | Überall, zum Beispiel „kurze Antworten, keine Emojis“. |
| **Über mich** | Nur dort, wo es geteilt wird (siehe unten). |
| **Was Bots gelernt haben** | Nur dort, wo es geteilt wird (siehe unten). |

Wenn ein Bot im Chat etwas über dich erfährt (deinen Beruf, deine Familie, Orte, Vorlieben), speichert er es unter „Über dich“ statt in seinem eigenen Gedächtnis, das andere Personen sehen können, die diesen Bot nutzen. Der Chat zeigt **In deinem Profil gespeichert** mit **Rückgängig**. Fakten über die Arbeit, etwa Projekte, Kunden und Tools, bleiben im Gedächtnis des Bots. Bots speichern nichts über Gesundheit, Religion, Politik, Sexualität oder Geldsorgen, es sei denn, du bittest sie, es sich zu merken. Damit Bots keine Fakten mehr über dich speichern, schalte **Aus Chats über mich lernen** aus. Du kannst Fakten selbst hinzufügen, bearbeiten, anheften und löschen, und **Aus ChatGPT oder Claude importieren** füllt sie aus dem Gedächtnis eines anderen Assistenten.

**Wo es geteilt wird:** „Über mich“ und gelernte Fakten werden nur in Workspaces genutzt, in denen du das einzige Mitglied bist. In einem Team-Workspace sind sie aus, bis du für diesen Workspace **Geteiltes in … nutzen** einschaltest, und sie schalten sich von selbst ab, wenn jemand anderes einem deiner Workspaces beitritt. Nur du kannst „Über dich“ sehen. Es ist in deinem Datenexport enthalten und wird mit deinem Konto gelöscht. Solange du zu einem Workspace mit eingeschalteter Verschlüsselung ruhender Daten gehörst, wird „Über dich“ mit einem eigenen Schlüssel verschlüsselt.

**Websites für Erwachsene:** standardmäßig aus. Schalte es unter „Über dich“ ein oder wähle **Erlauben**, wenn ein Bot fragt, und bestätige, dass du mindestens 18 Jahre alt bist. Bots öffnen dann auf deinen Wunsch Websites für Erwachsene und geben den Inhalt als Text wieder, ohne Bilder. Das funktioniert nur, wenn du über Casama im Web, in der Desktop-App oder im direkten Android-Download fragst (nicht in den Apps aus dem App Store, von Google Play oder aus dem Mac App Store), und nur in einem Chat, den niemand sonst liest. Nichts mit Minderjährigen, ohne Einwilligung entstandenem Material oder echten Privatpersonen, egal wie die Einstellung ist.

## Erinnerungen aus ChatGPT oder Claude importieren

Wenn ChatGPT oder Claude dich schon kennt, hol dieses Wissen herüber.

1. Öffne den Bildschirm **Gedächtnis** des Bots und wähle die Import-Schaltfläche (**Erinnerungen aus ChatGPT oder Claude importieren**).
2. **Kopiere** den Prompt in ChatGPT oder Claude, füge dann die Antwort unter **Die Antwort** ein und wähle **Weiter**.
3. Casama macht aus der Antwort Fakten und Vorlieben. Entferne das Häkchen bei allem, was falsch ist, und wähle dann **Speichern**.

Nur Personen, die den Bot verwalten, können Erinnerungen importieren. Wie du ganze Agents importierst, steht unter [Vorlagen, Teilen und Import](/guide/sharing).

## Wo das Gedächtnis liegt

Standardmäßig liegt das Gedächtnis in deiner Casama-Datenbank. Inhaber und Admins eines Workspace können es stattdessen in Honcho oder Supermemory ablegen, mit dem eigenen Konto des Workspace. Der Gedächtnis-Bildschirm, der Datenexport und das Löschen des Kontos funktionieren in beiden Fällen gleich.

1. Geh zu **Einstellungen** → **Workspace-Einstellungen** → **Wo das Gedächtnis liegt**.
2. Wähle **Supermemory** oder **Honcho** und füge den **API-Schlüssel** ein.
3. Optional: für Honcho einen **Honcho-Workspace** (leer lassen, um einen für diesen Casama-Workspace erstellten zu nutzen). Für ein selbst gehostetes Honcho oder Supermemory die **Serveradresse**.
4. Schalte **Aktuelle Erinnerungen kopieren** ein, um die Erinnerungen aller Bots mitzunehmen, angeheftete eingeschlossen.
5. Wähle **Speichern**. Casama prüft die Verbindung vor dem Speichern.

Um zurückzuwechseln, öffne dasselbe Panel und wähle **Wieder integriertes Gedächtnis nutzen**. Beim Anbieter gespeicherte Erinnerungen bleiben dort, und die integrierten Erinnerungen wurden nie entfernt.

::: warning Löschen bei Honcho
Honcho kann keine einzelne Nachricht löschen, daher wird eine dort gelöschte Erinnerung ausgeblendet statt gelöscht. Wenn du dein Konto löschst, wird die gesamte Honcho-Sitzung jedes Bots gelöscht.
:::

## Wissen hinzufügen

Gib einem Bot Dokumente zum Durchsuchen, und er antwortet daraus und nennt die Quelle.

1. Öffne **Bot-Profil** → **Wissen**, dann **Wissen hinzufügen**.
2. Wähle, was du hinzufügen möchtest:
   - **Dateien**: Wähle **Dateien wählen** und such PDF-, Word- (`.docx`), Markdown-, HTML-, CSV- oder Textdateien aus, bis zu 50 auf einmal.
   - **Website**: Gib die **Website-Adresse** ein. Casama liest bis zu 50 Seiten derselben Website.
   - **GitHub**: Füge einen **GitHub-Link** zu einem Repository ein. Casama liest bis zu 300 seiner Markdown-, Text-, HTML- und CSV-Dateien.
3. Inhaber und Admins eines Workspace können **Mit jedem Bot im Workspace teilen** einschalten.
4. Wähle **Hinzufügen**.

Quellen werden innerhalb von etwa einer Minute eingelesen. Jede zeigt **Wartet auf das Einlesen**, **Liest…**, die Anzahl der Dokumente und Abschnitte oder den Grund, warum sie nicht gelesen werden konnte. Mit **Jetzt synchronisieren** liest du eine Quelle erneut ein, mit **Löschen** entfernst du sie.

PDFs werden Seite für Seite gelesen, und der eigene Titel einer PDF wird genutzt, wenn sie einen hat. Eine gescannte PDF enthält keinen lesbaren Text, daher schlägt sie mit „Diese PDF enthält keinen lesbaren Text, wahrscheinlich weil sie ein Scan ist“ fehl, statt leer hinzugefügt zu werden. Lade eine Version mit markierbarem Text hoch.

Website-Crawls folgen der `robots.txt` der Website und geben sich als `CasamaBot` zu erkennen. Private Repositorys nutzen das Secret `GITHUB_TOKEN` des Workspace (erlaubt für `api.github.com`). Siehe [Apps und Verbindungen](/guide/connections).

### Wie Wissen aktuell bleibt

- Hochgeladene Dateien werden einmal gelesen.
- Websites, Repositorys und Verbindungsquellen werden alle 24 Stunden aktualisiert. Über die API kannst du beim Hinzufügen einer Quelle jedes Intervall von 1 bis 168 Stunden wählen (`sync_every_hours`).
- Eine Aktualisierung bettet nur geänderte Abschnitte neu ein, und eine Quelle ohne Änderungen wird gar nicht neu geschrieben. Häufige Aktualisierungen einer Website, die sich selten ändert, kosten daher fast nichts.
- Eine Quelle, die fehlschlägt, wird nach 6 Stunden erneut versucht. Eine unlesbare Datei wird gemeldet, ohne den Rest aufzuhalten.

### Wie Bots Wissen nutzen

Wenn eine Frage es erfordert, durchsucht der Bot seine eigenen Quellen und die gemeinsamen des Workspace, mit derselben Suche nach Bedeutung und Wörtern wie beim Gedächtnis. Ergebnisse kommen als nummerierte Abschnitte zurück, mit dem Dokument, der Stelle darin (eine Überschrift, eine Seite oder Zeilen einer CSV) und einem Link, und der Bot wird gebeten, sie zu zitieren. Im Chat listet der Suchschritt die genutzten Quellen auf.

Alle, die mit einem Bot chatten können, teilen sein Wissen, denn Quellen gehören dem Bot oder dem Workspace, nicht einer Person. Nur die Verwalter des Bots können seine Quellen ändern, und nur Admins können gemeinsame Quellen ändern.

## Verschlüsselung

Bei eingeschalteter Verschlüsselung ruhender Daten werden Erinnerungen und Wissensabschnitte vor dem Speichern verschlüsselt. Die Suche findet dann nach Bedeutung, nicht nach exakten Wörtern im verschlüsselten Text. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Grenzen

- **Gescannte PDFs** können nicht gelesen werden: Texterkennung (OCR) wird nicht unterstützt.
- **Verbindungsquellen** (das Indexieren dessen, was eine verbundene App wie Notion oder Google Drive liefert) funktionieren nur über die API (`POST /v1/knowledge-sources` mit `kind: connection`). Änderungen in der App werden bei der nächsten Aktualisierung übernommen, nicht sofort.
- Die App kann nicht ändern, wie oft eine Quelle aktualisiert wird, und das Intervall lässt sich nach dem Hinzufügen einer Quelle nicht mehr ändern.
- Die App kann das Seitenlimit einer Website nicht ändern. Über die API geht `max_pages` bis 200.
- Honcho und Supermemory erkennen nur exakt doppelte Erinnerungen, keine fast gleichen. Erinnerungen lassen sich nicht von einem Anbieter zurück ins integrierte Gedächtnis verschieben.
- Die Suche im Chat zeigt Quellen beim Suchschritt, nicht als eigene Liste unter der Antwort.

## Verwandte Themen

- [Mit einem Bot chatten](/guide/chat)
- [Vorlagen, Teilen und Import](/guide/sharing)
- [Datenschutz und Sicherheit](/guide/privacy)
- [Bots und Modelle](/guide/bots)
