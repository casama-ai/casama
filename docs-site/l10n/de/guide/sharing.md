# Vorlagen, Teilen und Import

Du kannst einen Bot auf zwei Arten weitergeben: eine Kopie als Vorlage teilen, die alle in ihren eigenen Workspace importieren können, oder Personen in deinem Workspace Zugriff auf den Bot selbst geben. Du kannst auch einen Bot aus einer anderen Agent-App herüberholen.

| Du möchtest | Nutze |
| --- | --- |
| Jemandem eine Kopie eines Bots geben, die die Person als eigenen einrichtet | [Als Vorlage teilen](#share-a-bot-as-a-template) |
| Teammitglieder mit einem deiner Bots chatten, ihn bearbeiten oder verwalten lassen | [Teilen](#share-a-bot-with-people) |
| Einen Agent aus OpenClaw oder Hermes Agent umziehen | [Agent importieren](#import-an-agent) |
| Einen Bot aus Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark oder Instinct umziehen | [Bot-Setup einfügen](#paste-a-bot-s-setup) |
| Mitbringen, was ChatGPT oder Claude über dich weiß | [Erinnerungen importieren](#import-memories-from-chatgpt-or-claude) |
| Eine Seite, ein Bild, ein Dokument oder eine Datei teilen, die ein Bot erstellt hat | [Teilen, was Bots erstellen](#share-what-bots-make) |
| Einen Chat teilen | [Einen Chat teilen oder exportieren](#share-or-export-a-chat) |

## Einen Bot als Vorlage teilen

Eine Vorlage ist eine Kopie der Einrichtung eines Bots: seiner Anweisungen, Skills, Routinen und der Dienste, die er nutzt. Sie enthält nie Schlüssel, Secrets oder Anmeldungen.

1. Öffne das **Bot-Profil** des Bots → **Erweitert** → **Als Vorlage teilen**.
2. Optional: Setze das Häkchen bei **Erinnerungen einbeziehen**. Lass es aus, wenn du den Empfängern nicht vertraust, denn es enthält, was der Bot über dich und deine Arbeit gelernt hat.
3. Wähle, wie du sie teilst:
   - **Als Datei speichern** speichert eine Datei `.casama-bot.json`.
   - **Link kopieren** erstellt einen Link und kopiert ihn. Links funktionieren 30 Tage lang.

Alle, die den Bot sehen können, können ihn als Datei speichern. Einen Link erstellen und Erinnerungen einbeziehen dürfen nur Personen, die den Bot verwalten. Jedes Teilen wird im Audit-Log festgehalten.

Was eine Vorlage enthält:

| Enthalten | Nie enthalten |
| --- | --- |
| Name, Beschreibung und Anweisungen | Modellschlüssel und die Modellwahl |
| Autonomiestufe | Secrets und Passwörter |
| Sein eingebautes Maskottchen | Anmeldungen bei Apps (OAuth-Tokens) |
| Die eigenen Skills des Bots, mit ihren Dateien | Workspace-Skills |
| Seine wiederkehrenden Routinen | Einmalige Routinen |
| Die Apps und Dienste, die er nutzt, nur mit Namen | |
| Erinnerungen, nur wenn du **Erinnerungen einbeziehen** angehakt hast | |

Vorlagen nutzen das offene Format `casama.bot`, das auch das Community-Vorlagen-Repository akzeptiert. Das Dateiformat findest du unter [Bot-Vorlagen](/develop/bot-templates).

## Einen Bot importieren

1. Öffne die Vorlage:
   - **Eine Datei:** Wähle **Hinzufügen** (die Schaltfläche **+**) → **Bot importieren** und wähle dann die Datei aus.
   - **Ein Link:** Öffne ihn. Er funktioniert für alle, die bei Casama angemeldet sind, in jedem Workspace.
2. Prüfe **Was dabei ist**: die Anweisungen, Skills, Routinen, die Apps unter **Nach dem Import verbinden** und wie viele Erinnerungen enthalten sind.
3. Wähle, ob du **Seine Routinen planen** und **Seine Erinnerungen behalten** möchtest.
4. Wähle auf einem selbst gehosteten Server unter **Modell** einen **Modellschlüssel** aus deinem Workspace und ein **Modell**. Das Standardmodell des Schlüssels ist vorausgefüllt. Casama Cloud wählt das Modell für dich und überspringt diesen Schritt.
5. Wähle **Bot importieren**.

Der neue Bot gehört dir, und seine Routinen laufen in deiner Zeitzone. Casama kann sich nicht für dich bei Apps anmelden. Nutzt die Vorlage welche, siehst du unter „Integrationen“, welche du verbinden musst. Der Import zählt zum Bot-Limit deines Workspace.

## Einen Bot mit Personen teilen

Standardmäßig können alle im Workspace mit einem Bot chatten. Mach ihn privat, um genau festzulegen, wer ihn sehen kann, oder füge Personen hinzu, die ihn ändern dürfen sollen.

1. Öffne das **Bot-Profil** des Bots → **Teilen**.
2. Schalte **Privat** ein, um den Bot vor allen außer dir und den aufgeführten Personen zu verbergen.
3. Füge unter **Personen** Mitglieder des Workspace hinzu. Jede Person startet mit **Darf chatten**.
4. Ändere den Zugriff jeder Person oder entferne sie mit **×**.
5. Wähle **Speichern**.

| Zugriff | Was die Person tun kann |
| --- | --- |
| **Darf chatten** | Den Bot sehen und mit ihm chatten. |
| **Darf bearbeiten** | Außerdem seine Einstellungen, sein Gedächtnis, sein Wissen und alles andere ändern, was die Verwalter eines Bots ändern können. |
| **Darf verwalten** | Außerdem ändern, wer Zugriff hat. |

Die Person, die den Bot erstellt hat, und die Admins des Workspace können das Teilen immer ändern. Nur Mitglieder des Workspace können aufgeführt werden, und jede Änderung wird im Audit-Log festgehalten. Über die API lässt sich Zugriff auch einer ganzen Rolle geben (zum Beispiel allen ab der Admin-Rolle); solche Einträge erscheinen als **Alle mit der Rolle …**.

In der CLI erstellt `casama bot create --private` einen Bot, den nur du sehen kannst.

### Ein Bot, der für jemanden arbeitet, nutzt nur dessen Dinge

Wenn mehrere Personen einen Bot nutzen, handelt er für die Person, die die Arbeit gestartet hat, und nutzt nur, was diese Person nutzen darf:

- Lokale Tools (MCP-Server) auf dem eigenen Computer einer Person werden nur in ihren Durchläufen angeboten.
- Ein Bot, dessen Computer der persönliche Computer einer Person ist, nutzt ihn nicht in den Durchläufen anderer Personen.
- Persönliche Passwortmanager und ChatGPT-Abos funktionieren genauso.

Wissen gehört dem Bot oder dem Workspace, daher teilen es alle, die mit dem Bot chatten können.

## Einen Agent importieren

Hol einen Agent aus OpenClaw oder Hermes Agent herüber: seine Persona, Skills, Zeitpläne und Erinnerungen. Du prüfst alles, bevor der Bot erstellt wird, und Schlüssel und Einstellungsdateien werden nie gelesen.

1. Wähle **Hinzufügen** (die Schaltfläche **+**) → **Agent importieren**.
2. Wähle in der Desktop-App **Ordner auswählen**. Überall kannst du **ZIP seines Ordners hochladen** wählen (eine ZIP des ganzen Home-Ordners oder nur seines Workspace-Ordners funktioniert beides).
3. Prüfe, was gefunden wurde. Bearbeite den **Namen**, lies die Persona und entferne das Häkchen bei jedem Skill, jeder Routine oder Erinnerung, die du nicht willst. Nicht importierte Dateien werden mit Grund aufgelistet.
4. Wähle auf einem selbst gehosteten Server einen **Modellschlüssel** und ein **Modell**. Wähle dann **Agent importieren**.

Was woraus wird:

| Von | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Persona | `SOUL.md` und `AGENTS.md`; `IDENTITY.md` liefert den Namen | `SOUL.md`, plus `AGENTS.md` oder `.hermes.md` |
| Fakten | `MEMORY.md` | `memories/MEMORY.md` |
| Vorlieben | `USER.md` | `memories/USER.md` |
| Episoden | Die neuesten 60 Tagesnotizen in `memory/` | |
| Skills | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Routinen | Geplante Jobs in `cron/jobs.json` | Geplante Jobs in `cron/jobs.json` |

Dabei gilt:

- **Nie gelesen:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, Datenbanken, Sitzungen, Logs und der Durchlaufverlauf.
- **Nicht zu Routinen gemacht, mit Hinweis:** pausierte, einmalige, abgeschlossene und unlesbare Jobs. Jobs laufen in deiner Zeitzone.
- **Korrigiert:** Ungültige Skill-Namen werden umbenannt, aus `Weekly Report` wird also `weekly-report`.
- **Andere Dateien** (etwa `HEARTBEAT.md` oder Notizen) können nach `~/imported/openclaw/` oder `~/imported/hermes/` auf dem Computer des neuen Bots kopiert werden. Setze dafür das Häkchen bei **… andere Dateien kopieren**.

Der Import durchläuft dieselbe Prüfung und dieselben Grenzen wie eine Vorlage, sodass es nur einen Weg gibt, einen Bot von außerhalb von Casama zu erstellen.

## Bot-Setup einfügen

Hol einen Bot aus Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet oder Cowork, Hark Pro, Instinct oder einer anderen App herüber, deren Bot sich selbst beschreiben kann. Dein alter Bot beantwortet einen Prompt mit seinem Setup, und du fügst die Antwort in Casama ein. Von den Servern der anderen App wird nichts gelesen.

1. Wähle **Hinzufügen** (die Schaltfläche **+**) → **Agent importieren** → **Bot-Setup einfügen**.
2. Wähle aus, wo dein Bot jetzt ist. **Kopiere** den Prompt und schick ihn an deinen alten Bot.
3. Füge seine ganze Antwort unter **2. Füge seine Antwort ein** ein und wähle dann **Weiter**.
4. Prüfe, was gefunden wurde, entferne das Häkchen bei allem, was du nicht willst, und wähle **Agent importieren**.

Der Prompt verlangt ein festes Format:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Was woraus wird:

| In der Antwort | In Casama |
| --- | --- |
| `NAME`, `ABOUT` | Name und Beschreibung des Bots |
| `INSTRUCTIONS` | Seine Anweisungen |
| `ASK_FIRST` | Eine Liste „Frag mich vorher bei“ in seinen Anweisungen; eine Regel wie „alles“ lässt ihn jedes Mal fragen |
| `SCHEDULE` | Routinen. Zeiten können `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` oder `every 30 minutes` sein und laufen in deiner Zeitzone |
| `EVENT` | Werden nicht zu Routinen. Ein Hinweis nennt den nächstliegenden Auslöser: Termine, Nachrichten, GitHub oder ein Webhook |
| `SKILL` | Skills, mit den Schritten als Anweisungen des Skills |
| `APP` | Als Apps angezeigt, die nach dem Import verbunden werden |
| `MEMORY`, `PREFERENCE` | Erinnerungen |

Dabei gilt:

- **Schlüssel werden entfernt.** Zeilen, die wie Schlüssel, Tokens, Passwörter oder Kartennummern aussehen, werden verworfen, bevor irgendetwas gelesen wird, mit einem Hinweis, wie viele es waren.
- **Markdown ist kein Problem.** Fette Bezeichnungen, Überschriften wie `## Schedules`, Aufzählungen und Codeblöcke funktionieren alle.
- **Jeder Text funktioniert.** Folgt der eingefügte Text nicht dem Format, etwa Text, der von einer Einstellungsseite kopiert wurde, wird alles zu den Anweisungen des Bots, mit einem Hinweis.
- **Was nicht mitkommt:** Computer, Dateien und Anmeldungen der anderen App. Melde dich unter „Integrationen“ erneut bei den Apps des Bots an.
- **ChatGPT Dots** hat keine Zeitpläne, und seine Erinnerungen lassen sich nicht einzeln auflisten, daher besteht ein Dots-Import vor allem aus seinen Anweisungen.
- **Hark Pro** hat im EWR, im Vereinigten Königreich und in der Schweiz kein Gedächtnis, daher enthält ein Import von dort keine Erinnerungen.
- **Instinct** funktioniert per SMS, daher ist sein Prompt kurz und verlangt einfache Zeilen ohne Formatierung. Kommt seine Antwort in mehreren Nachrichten, füge sie alle zusammen in das Feld ein.

Es gelten dieselbe Prüfung und dieselben Grenzen wie bei einer Vorlage.

## Erinnerungen aus ChatGPT oder Claude importieren

1. Öffne den Bildschirm **Gedächtnis** des Bots und wähle die Import-Schaltfläche.
2. **Kopiere** den Prompt in ChatGPT oder Claude, füge dann die Antwort unter **Die Antwort** ein und wähle **Weiter**.
3. Entferne das Häkchen bei allem, was falsch ist, und wähle dann **Speichern**.

Siehe [Gedächtnis und Wissen](/guide/memory).

## Teilen, was Bots erstellen

Seiten, Bilder, Videos, Sounds, Dokumente und Dateien, die ein Bot erstellt, werden in der [Bibliothek](/guide/library) aufbewahrt, und jedes davon lässt sich einzeln teilen.

1. Öffne den Eintrag in der Bibliothek.
2. Wähle unter **Wer es sehen kann** die Option **Nur ich**, **Workspace** oder **Alle mit dem Link**.

**Alle mit dem Link** erzeugt einen öffentlichen Link, den alle ohne Anmeldung öffnen können. Machst du den Eintrag erneut öffentlich, gibt es einen neuen Link, und der alte funktioniert nicht mehr. Ein Workspace kann höchstens 20 neue öffentliche Links pro Tag erstellen, und jeder öffentliche Eintrag hat einen Link, über den man ihn melden kann. Details findest du unter [Bibliothek](/guide/library).

Um eine Website unter einer eigenen Adresse oder auf deiner eigenen Domain ins Web zu stellen, siehe [Websites und Domains](/guide/sites-and-domains).

## Einen Chat teilen oder exportieren

Über die [HTTP-API](/develop/api) kannst du:

- **Einen Chat exportieren**, als Markdown oder JSON (`GET /v1/conversations/{id}/export`). Der Export enthält nur, was du darin sehen kannst.
- **Einen schreibgeschützten Link** zu einem Chat teilen (`POST /v1/conversations/{id}/share` mit `public: true`). Der Link zeigt den Chat so, wie ihn die Person gesehen hat, die ihn begonnen hat, mit Anhängen nur als Namen. Erneutes Teilen erzeugt einen neuen Link; `public: false` schaltet ihn ab. Nur die Person, die den Chat begonnen hat, oder die Verwalter des Bots können ihn teilen, und ein Chat mit persönlichen Daten von einem Gerät kann nicht öffentlich gemacht werden.

Die App hat dafür noch keine Schaltflächen.

## Grenzen

- Eine Vorlage enthält höchstens 30 Skills, 20 Routinen, 200 Erinnerungen und 20.000 Zeichen Anweisungen. Agent-Importe über diesen Grenzen werden gekürzt, mit einem Hinweis.
- Agent-Uploads dürfen bis zu 50 MB und 3.000 Dateien umfassen.
- Teilen-Links für Vorlagen lassen sich in der App nicht widerrufen; sie laufen nach 30 Tagen ab.
- Die App teilt einen Bot nur mit einzelnen Mitgliedern. Zugriff für ganze Rollen braucht die API (`PUT /v1/bots/{id}/access`).
- Neuere OpenClaw-Versionen speichern geplante Jobs in einer Datenbank, die nicht gelesen wird, daher kommen diese Jobs nicht mit.
- Andere Dateien werden nach einem Agent-Import einen Tag lang aufbewahrt. Hat der neue Bot noch keinen Computer, können sie nicht kopiert werden; gib ihm einen Computer und importiere erneut.

## Verwandte Themen

- [Pakete](/guide/packs): mehrere Bots mit ihren Skills und Routinen in einem Link teilen
- [Bot-Vorlagen](/develop/bot-templates)
- [Bots und Modelle](/guide/bots)
- [Gedächtnis und Wissen](/guide/memory)
- [Workspaces und Teams](/guide/workspaces)
