# Skills

Ein Skill ist eine Sammlung von Anweisungen, die ein Bot lädt, wenn eine Aufgabe sie erfordert, etwa dein Hausstil für Berichte oder die Schritte zum Aufräumen einer Tabelle. Skills halten die dauerhaften Anweisungen eines Bots kurz: Der Bot weiß immer, welche Skills er hat, und liest den vollständigen Text erst, wenn er einen braucht.

## So funktionieren Skills

In jedem Durchlauf sieht ein Bot den Namen und die einzeilige Beschreibung jedes eingeschalteten Skills, den er nutzen kann. Passt eine Aufgabe zu einer Beschreibung, lädt der Bot die vollständigen Anweisungen dieses Skills. Der Chat zeigt das als **Skill … geladen**. Dateien, die zum Skill gehören, werden nach `~/skills/<name>/` auf den Computer des Bots kopiert, damit seine Skripte dort laufen können.

Ein Skill gehört entweder dem ganzen Workspace, sodass jeder Bot ihn nutzen kann, oder einem einzelnen Bot.

Du kannst auch dafür sorgen, dass ein Bot einen Skill nutzt: Tippe `/` ins Nachrichtenfeld und wähle ihn aus. Siehe [Mit einem Bot chatten](/guide/chat).

## Das Skill-Format

Casama nutzt das offene Agent-Skills-Format, sodass Skills, die für andere Apps mit diesem Format geschrieben wurden, auch hier funktionieren. Ein Skill ist ein Ordner mit einer Datei `SKILL.md` und optional weiteren Dateien:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` beginnt mit Front Matter, danach folgen die Anweisungen in Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Feld oder Regel | Anforderung |
| --- | --- |
| `name` | Kleinbuchstaben, Ziffern, `-` und `_`, beginnend mit einem Buchstaben oder einer Ziffer, bis zu 63 Zeichen. |
| `description` | Eine Zeile. Bots lesen sie, um zu entscheiden, wann der Skill passt, also schreib hinein, wann er genutzt werden soll. |
| Zusätzliche Dateien | Bis zu 60 Dateien, je 1 MB und insgesamt 5 MB. |
| Skripte | Laufen nur auf dem Computer eines Bots, nie auf dem Server. |

## Einen Skill erstellen

1. Geh zu **Einstellungen** → **Skills** und wähle **Neuer Skill**.
2. Fülle **Name (Kleinbuchstaben, Bindestriche)**, **Einzeilige Beschreibung** und **Anweisungen (Markdown)** aus.
3. Wähle **Speichern**.

Hier erstellte Skills gehören dem ganzen Workspace. Mit dem Schalter neben einem Skill schaltest du ihn für alle Bots aus, ohne ihn zu löschen. Um einen Skill zu ändern oder zu entfernen, wähle ihn aus und dann **Speichern** oder **Skill löschen**.

Du kannst einem Bot einen Skill auch beibringen, indem du die Aufgabe einmal erledigst, während er zusieht. Siehe [Durch Vormachen beibringen](/guide/teach).

## Aus dem Katalog installieren

Casama liefert einen Katalog fertiger Skills in sieben Kategorien mit: Arbeit (Besprechungsnotizen, Meeting-Vorbereitung, Wochenbericht, E-Mail-Entwürfe, Posteingang sortieren, Entscheidungsvorlagen, eine tägliche Zusammenfassung, Feature-Spezifikationen, PDF, Word und PowerPoint), Schreiben (Korrekturlesen, Umschreiben im passenden Ton, Social-Media-Posts, Artikelgliederungen), Recherche (Recherche-Briefings, Vergleiche, Faktenchecks, Dokumentzusammenfassungen, eine zweite Prüfung von Behauptungen, Wettbewerbs-Briefings), Daten (CSV-Bereinigung mit einem Bereinigungsskript, Tabellenformeln, Diagramme, Excel, ein HTML-Dashboard), Finanzen (Budgetprüfungen, Rechnungsprüfungen), Entwicklung (Code-Review, Fehlerberichte, SQL, Web-App-Prüfungen, systematisches Debugging) und Alltag (Reisen, Mahlzeiten, Geschenke, Workouts, ein Thema erklären).

Der Katalog stammt aus der [offenen Galerie](https://gallery.casama.ai/#skill), sodass neue und verbesserte Skills ohne App-Update ankommen und alle per Pull Request einen vorschlagen können. Ist die Galerie nicht erreichbar, wird die mit Casama ausgelieferte Kopie angezeigt.

1. Geh zu **Einstellungen** → **Skills** und wähle **Skill-Katalog**. Der Katalog öffnet sich als eigene Seite.
2. Suche oder filtere nach Kategorie. Wähle einen Skill aus, um seine vollständigen Anweisungen zu lesen.
3. Wähle **Installieren** und dann **Den gesamten Workspace** oder einen einzelnen Bot. Gibt es noch keine Bots, wird er direkt für den ganzen Workspace installiert. Installierte Skills zeigen ein Häkchen.

Inhaber und Admins eines Workspace können für den ganzen Workspace installieren. Personen, die einen Bot verwalten, können für diesen Bot installieren.

## Von GitHub importieren

1. Geh zu **Einstellungen** → **Skills** und wähle **Von GitHub importieren**.
2. Füge einen Link zu einem Ordner ein, der eine `SKILL.md` enthält, und wähle dann **Vorschau**.
3. Prüfe `SKILL.md` und jede Datei im Ordner. Binärdateien sind als solche markiert.
4. Wähle unter **Installieren für** die Option **Den gesamten Workspace** oder einen einzelnen Bot und dann **Installieren**.

Casama installiert genau den Commit, den du in der Vorschau gesehen hast, sodass sich eine nach deiner Prüfung gepushte Änderung nie einschleicht. Der Skill wird mit seinem Repository gekennzeichnet.

Private Repositorys brauchen ein Workspace-Secret namens `GITHUB_TOKEN`, das für `api.github.com` erlaubt ist. Siehe [Apps und Verbindungen](/guide/connections).

### Einen GitHub-Skill aktualisieren

1. Wähle unter **Einstellungen** → **Skills** beim Skill **Nach Updates suchen**.
2. Gibt es einen neueren Commit, prüfe die zeilenweisen Änderungen an `SKILL.md` und die Dateien unter **Hinzugefügt**, **Geändert** und **Entfernt**.
3. Wähle **Aktualisieren**. Andernfalls siehst du **Bereits aktuell.**

## Skills, die Bots schreiben

Ein Bot kann einen Skill für sich selbst speichern, etwa nachdem du ihn durch eine Aufgabe geführt hast, und die gespeicherten Skills verbessern. Skills, die ein Bot speichert, gehören diesem Bot und zeigen **Von einem Bot gespeichert**.

- Ein Bot kann nur seine eigenen Skills ändern. Workspace-Skills ändern die Admins.
- Einen Skill zu speichern oder zu ändern, ist eine Aktion mit mittlerem Risiko. Braucht sie deine Freigabe (siehe [Autonomie und Freigaben](/guide/autonomy)), zeigt die Freigabekarte bei einem neuen Skill die ganze `SKILL.md`, bei einer Änderung einen zeilenweisen Vergleich.

## Skill-Ideen aus der eigenen Arbeit eines Bots

Bots lernen auch daraus, wie ihre Durchläufe laufen, und schlagen Skills vor, die du freigibst.

- **Ein neuer Skill.** Wenn ein Bot eine Aufgabe mit mindestens zwei Tools und ohne Skill erfolgreich erledigt und ähnliche Aufgaben schon mindestens zweimal erfolgreich erledigt hat, schreibt er aus bis zu vier dieser Durchläufe einen Skill: einen Namen, eine Beschreibung, die Schritte und die genutzten Tools. Jede Idee schlägt er einmal vor.
- **Ein besserer Skill.** Wenn ein Durchlauf, der einen Skill genutzt hat, fehlschlägt, du den Bot in deiner nächsten Nachricht korrigierst („nein …“, „eigentlich …“, „das ist falsch“) oder auf seine Antwort mit 👎, 😢 oder einem anderen unzufriedenen Emoji reagierst, schreibt der Bot den Skill neu und sagt, was sich geändert hat. Ein 👍 oder ❤️ auf eine Antwort heißt, dass sie gepasst hat, daher wird ein „nein“ danach nicht als Korrektur dieser Antwort gewertet.

So prüfst du Ideen:

1. Du bekommst eine Benachrichtigung. Tippe oben in **Chats** auf **Braucht dich**. Ideen erscheinen als Karten, zum Beispiel „Anna schlägt einen Skill vor: weekly-report“ oder „Anna schlägt vor, weekly-report zu verbessern“.
2. Lies die Schritte, die Tools unter **Verwendungen** oder die zeilenweise Änderung.
3. Wähle **Skill speichern** oder **Änderung anwenden** oder **Schließen**.

Ideen warten auf die Person, der der Bot gehört. Um sie ohne Nachfrage anzuwenden, füge eine Aktionsregel hinzu, die `skills.create` oder `skills.update` des Bots erlaubt. Siehe [Autonomie und Freigaben](/guide/autonomy).

Plugin-Skills werden auf diese Weise nie geändert.

## Sehen, wie ein Skill abschneidet

Wähle unter **Einstellungen** → **Skills** bei einem Skill **Wie es läuft**, um zu sehen, wie oft er genutzt wurde, wie oft es gut lief, Fehlschläge, Korrekturen, das letzte Problem und **Frühere Versionen**. Jede Änderung an einem Skill, ob durch eine Person oder einen Bot, behält den alten Text.

## Skills als Dateien

Jeder Skill (und jede Routine) lässt sich als Markdown-Dateien exportieren, überall bearbeiten und wieder importieren oder mit einem GitHub-Repository synchron halten. Siehe [Workspace-Dateien](/develop/workspace-files).

## Grenzen

- Skill-Ideen erscheinen unter **Braucht dich** und als Benachrichtigung, nicht als Karte im Chat.
- Das Lernen zählt nur Durchläufe, seit die Funktion auf deinem Server verfügbar ist; älterer Verlauf zählt nicht.
- Durchläufe in Gruppenchats führen nicht zu Skill-Ideen.
- Ohne Embeddings (einen OpenAI-API-Schlüssel oder den gemeinsamen OpenRouter-Schlüssel des Servers) werden ähnliche Durchläufe nur über gemeinsame Wörter erkannt.
- Skills aus Plugins werden mit dem Plugin verwaltet. Siehe [Plugins](/develop/plugins).

## Verwandte Themen

- [Mit einem Bot chatten](/guide/chat)
- [Durch Vormachen beibringen](/guide/teach)
- [Workspace-Dateien](/develop/workspace-files)
- [Plugins](/develop/plugins)
- [Autonomie und Freigaben](/guide/autonomy)
