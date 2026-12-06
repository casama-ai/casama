# CLI

`casama` ist der Kommandozeilen-Client für Casama. Er spricht mit jedem Casama-Server: anmelden, Workspaces und ihre Mitglieder, Modellschlüssel und Bots verwalten, mit einem Bot chatten und ihm bei der Arbeit zusehen, Unterhaltungen, Freigaben, Routinen, Aufgaben, Beobachtungen, Gedächtnis, Skills, Plugins, Apps, Geheimnisse, Wissen, Kanäle, Projekte, die Bibliothek und die Abrechnung lesen und verwalten, auf den Computer eines Bots zugreifen, Routinen und Skills als Dateien verschieben und deinen eigenen Server betreiben. Jeder Befehl kann JSON für Skripte ausgeben.

## Installation

### Homebrew (macOS und Linux)

```sh
brew install stackwares/tap/casama
```

### Release-Binärdateien

Jedes CLI-Release auf [GitHub](https://github.com/casama-ai/casama-releases/releases) (getaggt als `cli-v<version>`) hat für jede Plattform eine native Binärdatei, mit einer SHA-256-Prüfsummendatei daneben:

| Plattform | Datei |
| --- | --- |
| macOS, Apple Silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Die Binärdatei ist eigenständig: Keine Dart-Laufzeit nötig.

### Aus dem Quellcode

Mit dem [Dart SDK](https://dart.dev/get-dart) 3.13 oder neuer und einem Klon des Repositorys:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Verbinden und anmelden

Die CLI spricht mit Casama Cloud (`https://api.casama.ai`), bis du sie woandershin richtest. Für deinen eigenen Server speicherst du einmal seine Adresse und meldest dich dann an:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` fragt nach deinem Passwort (oder liest `CASAMA_PASSWORD`). Hat dein Konto die zweistufige Anmeldung, fragt es nach dem Code aus deiner Authentifizierungs-App (oder nimmt `--code` bzw. `CASAMA_2FA_CODE`). Mit `--magic-link` schickt es dir statt eines Passworts einen Einmalcode per E-Mail und bittet dich, ihn einzugeben. In einem Skript meldest du dich mit einem Code in zwei Aufrufen an: `casama login -e <email> --magic-link </dev/null` sendet die E-Mail und hört auf (an der Eingabe liegt kein Code), danach meldet `casama login -e <email> --magic-code <code>` dich an, ohne eine weitere zu senden.

Die meisten Befehle arbeiten in einem Workspace. Leg einen Standard fest, damit du nicht jedes Mal `--org` übergeben musst:

```sh
casama org list
casama org use acme
```

### Wo die Einstellungen liegen

| Datei | Was drin ist |
| --- | --- |
| `~/.config/casama/config.json` | Die gespeicherte `api_url` und die Standard-`org` |
| `~/.config/casama/session.json` | Deine Sitzung (Zugriffs- und Refresh-Token), nur für dich lesbar |

Unter Windows ist der Ordner `%APPDATA%\casama`. Setze `CASAMA_CONFIG_DIR`, um einen anderen Ordner zu nutzen, zum Beispiel einen pro Server. Die CLI erneuert die Sitzung selbst; `casama logout` löscht sie.

Die API-Adresse kommt der Reihe nach aus: `--api`, `CASAMA_API_URL`, der gespeicherten `api_url` und zuletzt `https://api.casama.ai` (Casama Cloud). `casama config` zeigt die verwendete.

## Globale Optionen

| Option | Bedeutung |
| --- | --- |
| `--api <url>` | API-Basis-URL für diesen Befehl |
| `--json` | JSON statt Text ausgeben (siehe [Skripte mit JSON](#scripting-with-json)) |
| `--version` | Die Version der CLI ausgeben |
| `-h`, `--help` | Hilfe zu jedem Befehl, auch `casama help <command>` |

Globale Optionen stehen vor dem Befehl: `casama --json bot list`.

Viele Befehle nehmen `--org` (`-o`): einen Workspace-Slug oder eine ID. Ohne diese Option nutzen sie den Standard aus `casama org use`. Bots lassen sich per ID oder Name angeben (Groß- und Kleinschreibung egal).

Befehle, die löschen, widerrufen, zurücksetzen oder Geld ausgeben, sagen nur, was sie tun würden, außer du übergibst `--yes` (`-y`). Mit `--json` geben sie `{"would": ..., "confirm": "--yes"}` aus. Lange Textoptionen (`--persona`, `--instructions`, `--notes` und ähnliche) nehmen `@file`, um den Text aus einer Datei zu lesen.

## Befehle

### Konto und Anmeldung

| Befehl | Was er tut |
| --- | --- |
| `casama config [--api-url <url>]` | API-Adresse und Konfigurationsordner anzeigen; mit `--api-url` die Adresse speichern |
| `casama signup --email <email> [--password <pw>]` | Ein Konto erstellen. Schickt der Server eine Bestätigungs-E-Mail, bestätige sie und melde dich dann an. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Anmelden. `-e` ist kurz für `--email`. `--code` ist der Code für die zweistufige Anmeldung; `--magic-code` ist der per E-Mail gesendete Einmalcode. |
| `casama logout` | Die gespeicherte Sitzung vergessen |
| `casama whoami` | Deine E-Mail-Adresse und deine Workspaces mit deiner Rolle in jedem |
| `casama pair` | Einen QR-Code anzeigen, der ein Smartphone auf dem Server, auf den diese CLI zeigt, als dich anmeldet. Er funktioniert einmal, fünf Minuten lang. Teile ihn nicht: Wer ihn scannt, ist als du angemeldet. |
| `casama account export [-o <file.zip>]` | Alles, was du sehen kannst, als ZIP mit JSON-Dateien herunterladen (Standard `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Dein Konto und die Workspaces, deren alleiniger Inhaber du bist, nach einer Karenzzeit löschen. Fragt nach deiner E-Mail-Adresse, außer du übergibst `--confirm`. |

`--email` kann auch aus `CASAMA_EMAIL` kommen und `--password` aus `CASAMA_PASSWORD`.

`pair` funktioniert mit jedem Server, auch mit Casama Cloud. Antwortet der Server nur auf deinem eigenen Computer oder in deinem Netzwerk, sagt `pair` das: Ein Smartphone woanders braucht zuerst [Fernzugriff](#self-hosting-selfhost) (`casama selfhost remote on`).

### Workspaces: `org` und `invite`

| Befehl | Was er tut |
| --- | --- |
| `casama org list` | Deine Workspaces: Slug, Name und Rolle |
| `casama org create <name> [--slug <slug>]` | Einen Workspace erstellen; du wirst sein Inhaber |
| `casama org use <slug or id>` | Den Standard-Workspace für andere Befehle festlegen |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Jemanden in den Standard-Workspace oder in `--org` einladen (Rolle standardmäßig `member`) |
| `casama invite accept <token>` | Mit einem Einladungstoken einem Workspace beitreten |
| `casama org members` | Die Mitglieder des Workspace und ihre Rollen |
| `casama org invites` | Offene E-Mail-Einladungen |
| `casama org invite-resend <invite id>` | Eine offene Einladungs-E-Mail erneut senden |
| `casama org invite-revoke <invite id> [--yes]` | Eine offene Einladung zurückziehen |
| `casama org invite-batch <file> [--role member\|admin]` | Viele Personen aus einer Datei mit E-Mail-Adressen einladen |
| `casama org invite-links` | Einladungslinks, über die man beitreten kann |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Einen Einladungslink erstellen |
| `casama org invite-link-delete <link id> [--yes]` | Einen Einladungslink abschalten |
| `casama org requests` | Personen, die über einen Link mit Freigabe auf den Beitritt warten |
| `casama org request <request id> approve\|deny` | Eine Beitrittsanfrage freigeben oder ablehnen |
| `casama org rename <new name>` | Den Namen des Workspace ändern |
| `casama org settings [key=value ...]` | Die Workspace-Einstellungen anzeigen oder einige ändern |
| `casama org mcp-keys` | Schlüssel, mit denen andere Tools den Workspace über MCP erreichen |
| `casama org mcp-key-create <name>` | Einen MCP-Schlüssel erstellen. Der Schlüssel wird einmal angezeigt. |
| `casama org mcp-key-delete <key id> [--yes]` | Einen MCP-Schlüssel widerrufen; Tools, die ihn nutzen, funktionieren nicht mehr |
| `casama org git-sync` | Die Git-Synchronisierung der Workspace-Dateien anzeigen |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Das Git-Repository festlegen oder ändern, mit dem sich die Workspace-Dateien synchronisieren |
| `casama org git-sync-run` | Jetzt mit Git synchronisieren |
| `casama org git-sync-off [--yes]` | Die Einrichtung der Git-Synchronisierung entfernen |
| `casama org encryption` | Den Verschlüsselungsstatus des Workspace anzeigen. Schlüsseländerungen gehen nur über die API. |

Alle `org`-Befehle außer `list`, `create` und `use` nehmen `--org`. Hat der Server keinen E-Mail-Anbieter, gibt `org invite` die Zeile `casama invite accept <token>` aus, die du der Person selbst schickst.

### Modellschlüssel: `credential`

Modellschlüssel werden im Tresor des Servers gespeichert und nie wieder angezeigt. `key` ist ein Alias für `credential`.

| Befehl | Was er tut |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Einen Schlüssel hinzufügen. Fragt danach (oder liest `CASAMA_MODEL_KEY`), wenn `--key` fehlt. `--label` ist standardmäßig `Default`. |
| `casama credential list` | Schlüssel im Workspace: ID, Anbieter, Bezeichnung, die letzten 4 Zeichen und Teststatus. Ein ChatGPT-Abo zeigt stattdessen sein Konto und seinen Status. |
| `casama credential test <id> [--model <model>]` | Einen Schlüssel mit einem Aufruf über ein Token prüfen. Endet mit 1, wenn es fehlschlägt. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Dein ChatGPT-Abo im Browser verbinden, damit deine Bots damit statt mit einem API-Schlüssel laufen können. Nur du kannst das Abo nutzen. `--no-browser` gibt nur den Link aus. |
| `casama credential remove <id>` | Einen Schlüssel löschen (eine ChatGPT-Anmeldung wird vorher widerrufen) |

`add`, `list` und `chatgpt` nehmen `--org`. `--provider` ist eins von: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Bei `openai_compatible` übergibst du `--base-url` (zum Beispiel `http://localhost:11434/v1`); der Schlüssel ist optional. `chatgpt` verbindest du mit `credential chatgpt`, nicht mit `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bots: `bot`

| Befehl | Was er tut |
| --- | --- |
| `casama bot list` | Bots, die du nutzen kannst: ID, Name, Status, primäres Modell und Sichtbarkeit |
| `casama bot create <name> --credential <id> [options]` | Einen Bot erstellen |
| `casama bot show <bot>` | Modell, Autonomie, Budget, Sichtbarkeit und Persona eines Bots |
| `casama bot export <bot> [--out <file>] [--memories]` | Der Bot als Datei zum Teilen. Sie enthält keine Schlüssel und Erinnerungen nur mit `--memories`. Wird ausgegeben, außer `--out` ist angegeben. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Einen Bot aus einer Datei von `bot export` erstellen. Erinnerungen und Routinen kommen mit, außer du schaltest sie ab. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Einen Link erstellen, über den jemand anderes eine Kopie des Bots hinzufügen kann. Er gilt standardmäßig 30 Tage (1 bis 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Die proaktiven Meldungen des Bots anzeigen oder ändern: die Uhrzeit des täglichen Briefings, wie oft gescannt wird (1 bis 24 Stunden) und das höchste Tagesbudget (bis 100) |
| `casama bot starters <bot>` | Die vorgeschlagenen ersten Nachrichten für den leeren Chat des Bots |

Optionen für `bot create`:

| Option | Bedeutung |
| --- | --- |
| `-k`, `--credential <id>` | Modellschlüssel für die Modelle des Bots (Pflicht) |
| `-m`, `--model <model>` | Primäres Modell. Standard ist der Server-Standard für den Anbieter des Schlüssels, oder, wenn es keinen gibt (ein ChatGPT-Abo, ein eigener Endpunkt), das erste Modell, das der Schlüssel listet. |
| `--fallback <model>` | Ein Ausweichmodell mit demselben Schlüssel; für weitere wiederholen, in Reihenfolge |
| `--cheap-model <model>` | Ein günstigeres Modell für Zusammenfassungen, Gedächtnis und Meldungen. Ohne es nutzen Zusammenfassungen und Gedächtnis das kleine Modell des Anbieters (mit dem primären als Rückfall), und Meldungen nutzen das primäre. |
| `--persona <text>` | Anweisungen, oder `@file.md`, um sie aus einer Datei zu lesen |
| `--autonomy <level>` | `ask_always`, `ask_risky` (Standard) oder `autonomous` |
| `--private` | Nur du kannst den Bot sehen und nutzen |
| `--run-budget <usd>` | Höchstbetrag, den ein einzelner Durchlauf ausgeben darf |
| `--daily-budget <usd>` | Höchstbetrag, den der Bot pro Tag ausgeben darf |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Mit einer Nachricht sendet `chat` sie, streamt den Durchlauf und endet. Ohne Nachricht startet es einen interaktiven Chat; eine leere Zeile, `/exit` oder `/quit` beendet ihn. Jeder Aufruf beginnt eine neue Unterhaltung und gibt ihre ID aus; übergib `-c <id>` (`--conversation`), um eine fortzusetzen.

Die Antwort geht an stdout. Tool-Schritte (`→ tool`, `✓ result`, `✗ error`), Erinnerungen, Skills und die Kostenübersicht gehen an stderr, sodass du die Antwort allein weiterleiten kannst:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Drück im Terminal einmal Strg+C, um den Durchlauf abzubrechen, zweimal zum Beenden. (Unter Windows beendet Strg+C die CLI, ohne den Durchlauf abzubrechen; nutze `casama runs cancel`.)

### Unterhaltungen: `chats`

| Befehl | Was er tut |
| --- | --- |
| `casama chats list <bot>` | Die Unterhaltungen eines Bots, die neuesten zuerst |
| `casama chats show <conversation id> [--limit <n>]` | Eine Unterhaltung ausgeben: wer, wann und was gesagt wurde. `-n` ist kurz für `--limit`: nur die letzten `n` Nachrichten. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Eine Unterhaltung herunterladen (Standard Markdown). Wird ausgegeben, außer `--out` ist angegeben. |
| `casama chats rename <conversation id> <title>` | Einer Unterhaltung einen neuen Titel geben |
| `casama chats share <conversation id> [--stop]` | Einen öffentlichen, schreibgeschützten Link erstellen; `--stop` schaltet den Link ab |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Eine gesendete Nachricht bearbeiten. Die Unterhaltung verzweigt sich dort, und der Bot antwortet erneut. |
| `casama chats branch <conversation id> --from <message id>` | Zu dem Zweig wechseln, der eine Nachricht enthält (entsteht durch Bearbeiten einer Nachricht) |
| `casama chats message-delete <conversation id> <message id> --yes` | Eine Nachricht löschen |
| `casama chats delete <conversation id> --yes` | Eine Unterhaltung löschen |
| `casama chats clear <bot> --yes` | Alle Unterhaltungen eines Bots löschen |

`list` und `clear` nehmen `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Durchläufe: `runs`

| Befehl | Was er tut |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Die Ereignisse eines Durchlaufs streamen, bis er endet, ab `seq` (Standard 0) |
| `casama runs cancel <run id>` | Einen Durchlauf und die von ihm gestarteten Helfer-Durchläufe abbrechen |
| `casama runs show <run id>` | Ein Durchlauf: Status, Bot, Zeiten und Kosten |
| `casama runs usage <run id>` | Was ein Durchlauf verbraucht und gekostet hat |

`runs watch` holt verpasste Ereignisse nach, folgt dann live und verbindet sich von selbst neu, wenn die Verbindung abbricht.

### Freigaben: `approvals`

| Befehl | Was er tut |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Freigaben, um die Bots bitten (Standard `pending`) |
| `casama approvals approve <approval id> [--always]` | Erlauben, worum ein Bot bittet; `--always` erlaubt dieses Tool außerdem ab sofort |
| `casama approvals deny <approval id>` | Ablehnen |

### Routinen: `routines`

| Befehl | Was er tut |
| --- | --- |
| `casama routines list [--bot <bot>]` | Routinen im Workspace oder die eines Bots |
| `casama routines show <routine id>` | Eine Routine: Zeitplan, Zustand und Anweisungen |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Eine Routine für einen Bot erstellen |
| `casama routines edit <routine id> [options]` | Eine Routine ändern. Nur die übergebenen Optionen ändern sich. |
| `casama routines run <routine id> [--watch]` | Eine Routine jetzt ausführen; `-w` streamt den Durchlauf, bis er endet |
| `casama routines delete <routine id> --yes` | Eine Routine löschen |

Optionen für `routines create` und `routines edit`:

| Option | Bedeutung |
| --- | --- |
| `--name <name>` | Name der Routine |
| `--schedule <cron>` | Cron-Zeitplan, etwa `"0 9 * * 1-5"` (werktags um 9) |
| `--at <time>` | Stattdessen einmal zu diesem Zeitpunkt ausführen, etwa `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Was der Bot tun soll, oder `@file` |
| `--timezone <zone>` | IANA-Zeitzone, etwa `Europe/Berlin` |
| `--ends-at <date>` | Nach diesem Datum aufhören |
| `--max-runs <n>` | Nach so vielen Durchläufen aufhören |
| `--notify`, `--no-notify` | Dich benachrichtigen, wenn sie fertig ist |
| `--enable`, `--disable` | Nur bei `edit`: die Routine ein- oder ausschalten |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Aufgaben: `tasks`

| Befehl | Was er tut |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Aufgaben im Workspace. Erledigte Aufgaben werden ausgeblendet, außer du übergibst `--all`. `-s` ist kurz für `--status`. |
| `casama tasks add <title> [options]` | Eine Aufgabe hinzufügen |
| `casama tasks edit <id> [options]` | Eine Aufgabe ändern. Nur die übergebenen Optionen ändern sich. |
| `casama tasks done <id>` | Eine Aufgabe als erledigt markieren |
| `casama tasks comment <id> <text>` | Einen Kommentar hinzufügen |
| `casama tasks comments <id>` | Die Kommentare einer Aufgabe anzeigen |
| `casama tasks delete <id> --yes` | Eine Aufgabe und ihre Kommentare löschen |

Optionen für `tasks add` und `tasks edit`:

| Option | Bedeutung |
| --- | --- |
| `--title <title>` | Nur bei `edit`: neuer Titel |
| `--bot <bot>` | Die Aufgabe diesem Bot geben (Name oder ID) |
| `--due <date>` | Fälligkeitsdatum, etwa `2026-12-01` |
| `--notes <text>` | Details, oder `@file` |
| `--status <status>` | `todo` (Standard bei `add`), `in_progress`, `in_review`, `blocked` oder `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` oder `none` |
| `--label <label>` | Nur bei `add`: ein Label; für weitere wiederholen |
| `--done` | Nur bei `edit`: als erledigt markieren |

### Beobachtungen: `watchers`

Eine Beobachtung prüft eine Seite und weckt einen Bot, wenn sie sich ändert.

| Befehl | Was er tut |
| --- | --- |
| `casama watchers list <bot>` | Die Beobachtungen eines Bots |
| `casama watchers add <bot> <url> [options]` | Eine Seite beobachten |
| `casama watchers edit <id> --pause\|--resume` | Die Prüfung vorerst anhalten oder wieder starten |
| `casama watchers delete <id> --yes` | Eine Beobachtung stoppen und löschen |

Optionen für `watchers add`:

| Option | Bedeutung |
| --- | --- |
| `--name <name>` | Ein Name für die Beobachtung (Standard: die Adresse) |
| `--anchor <text>` | Ab diesem Text vergleichen (eine Beschriftung direkt vor dem Teil, auf den es ankommt) |
| `--chars <n>` | Wie viele Zeichen nach dem Anker verglichen werden |
| `--condition <words>` | Was als Änderung zählt, für die sich das Wecken des Bots lohnt, in Worten |
| `--every <minutes>` | Alle so viele Minuten prüfen |
| `--where server\|mine` | `server` liest öffentliche Seiten; `mine` liest Seiten, bei denen du angemeldet bist, in deinem eigenen Browser |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Gedächtnis: `memory`

| Befehl | Was er tut |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Die Erinnerungen eines Bots, angeheftete zuerst (mit `*` markiert). `-s` ist kurz für `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Den Text einer Erinnerung ändern oder sie anheften, damit sie immer präsent ist |
| `casama memory delete <bot> <memory id> --yes` | Einen Bot eine Erinnerung vergessen lassen |
| `casama memory import <bot> <file or -> [--dry-run]` | Erinnerungen aus der Antwort speichern, die ein anderer Assistent auf `import-prompt` gegeben hat; `-` liest die Standardeingabe. `--dry-run` zeigt, was gespeichert würde, und speichert nichts. |
| `casama memory import-prompt` | Einen Prompt ausgeben, den du in einen anderen Assistenten (ChatGPT, Claude) einfügst, damit er auflistet, was er über dich weiß |

### Nutzung: `usage`

| Befehl | Was er tut |
| --- | --- |
| `casama usage [--period day\|month]` | Kosten und Tokens pro Bot seit Beginn des Tages oder Monats (Standard `month`). Computerzeit, in der kein Bot lief, erscheint als eigene Zeile. |

### Computer: `computer`

Jeder `computer`-Befehl außer `status` wirkt auf einen Computer: `--computer <id>` (`-c`) oder, wenn du es weglässt, der Team-Computer des Workspace. Alle nehmen `--org`.

| Befehl | Was er tut |
| --- | --- |
| `casama computer status` | Computer im Workspace: ID, Name, Zustand, Profil und letzte Aktivität |
| `casama computer start` | Den Computer starten oder aus dem Ruhezustand wecken |
| `casama computer stop` | Seine Dateien im Speicher sichern und ihn schlafen legen |
| `casama computer shell` | Ein interaktives Terminal darin öffnen; mit `exit` verlassen |
| `casama computer files ls [path]` | Einen Ordner auflisten |
| `casama computer files get <path> [-O <local file>]` | Eine Datei nach stdout herunterladen oder mit `-O` (`--output`) in eine Datei |
| `casama computer files put <local file> <path>` | Eine Datei hochladen |
| `casama computer files rm <path>` | Eine Datei löschen |
| `casama computer checkpoints` | Wiederherstellungspunkte, die neuesten zuerst |
| `casama computer restore <checkpoint id>` | Zu einem Checkpoint zurückkehren. Das ersetzt die Dateien des Computers. |
| `casama computer checkpoint [--label <name>]` | Jetzt einen Wiederherstellungspunkt anlegen (Standard-Bezeichnung `Saved from the CLI`) |
| `casama computer restart` | Schlafen legen und neu starten. Dateien bleiben erhalten. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Auf ein frisches System zurücksetzen, deine Dateien bleiben. `--erase` leert auch den Home-Ordner, wie bei einem neuen Computer. Vorher wird ein Wiederherstellungspunkt gespeichert, außer bei `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Jetzt auf dem neueren System neu starten. Dateien bleiben; offene Fenster und Programme werden geschlossen. `--force` startet neu, auch während ein Befehl läuft. |
| `casama computer processes` | Programme, die auf dem Computer laufen |
| `casama computer kill <pid>` | Ein Programm über seine PID beenden (siehe `processes`) |
| `casama computer screenshot [-O <file>]` | Ein Bild des Bildschirms speichern (Standard `screenshot.png`) |
| `casama computer vitals` | Aktuelle CPU-, Arbeitsspeicher- und Festplattennutzung |
| `casama computer storage` | Belegter Speicherplatz, nach Kategorie |
| `casama computer storage-clean [--yes]` | Platz schaffen, indem Caches und temporäre Dateien entfernt werden (nie `~/workspace`) |
| `casama computer history` | Was mit dem Computer passiert ist, das Neueste zuerst |
| `casama computer usage` | Computerzeit und Kosten in diesem Monat |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Was der Computer eines Bots ist, steht unter [Computer](/guide/computers).

### Skills: `skills`

| Befehl | Was er tut |
| --- | --- |
| `casama skills catalog [query]` | Skills, die du installieren kannst; Wörter hinzufügen, um zu suchen |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Einen Skill aus dem Katalog oder von einer GitHub-URL installieren. `--bot` installiert nur für einen Bot; `--gallery` bedeutet, dass die ID eine Galerie-ID ist. Ein Skill von GitHub zeigt zuerst eine Vorschau; `--yes` installiert ihn. |
| `casama skills stats <skill id>` | Wie oft ein Skill genutzt wird und wie oft er funktioniert |
| `casama skills update <skill id> [--yes]` | Das ausstehende Update eines Skills anzeigen; `--yes` wendet es an |

### Plugins: `plugins`

Plugins bringen Skills und Tools aus einem Git-Repository auf einen Bot. Siehe [Plugins](/develop/plugins).

| Befehl | Was er tut |
| --- | --- |
| `casama plugins list --bot <bot>` | Die auf einem Bot installierten Plugins |
| `casama plugins preview <git url> [--commit <sha>]` | Was ein Plugin installieren würde und worauf es zugreifen kann |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Ein Plugin installieren. Zeigt zuerst die Vorschau; `--yes` installiert. Ein bloßes `--secret NAME` fragt nach dem Wert. `--device` führt es auf deinem eigenen Computer aus. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Zeigen, was ein Update ändert; `--yes` wendet es an |
| `casama plugins settings <plugin id> key=value...` | Die Einstellungen eines Plugins ändern |
| `casama plugins remove <plugin id> --yes` | Ein Plugin von seinem Bot entfernen |

### Apps: `apps`

| Befehl | Was er tut |
| --- | --- |
| `casama apps list [--connected]` | Apps, die du verbinden kannst (Slack, GitHub, …), und welche verbunden sind; `--connected` zeigt nur deine Verbindungen, mit ihren IDs |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Eine App verbinden. Die Anmeldung öffnet sich in deinem Browser, und der Befehl wartet bis zu 3 Minuten darauf. Standard ist die beste Methode, die die App anbietet; ohne `--api-key` fragt er nach. |
| `casama apps test <connection id \| app id \| name>` | Prüfen, ob eine Verbindung funktioniert, und ihre Tools auflisten |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Ändern, wie riskant ein Tool ist, damit Bots vorher fragen; `--risk` für weitere wiederholen |
| `casama apps remove <connection> --yes` | Eine App trennen |

### Geheimnisse: `secrets`

Geheimnisse sind API-Schlüssel und Passwörter, die Bots nutzen können. Die CLI zeigt ihre Werte nie an.

| Befehl | Was er tut |
| --- | --- |
| `casama secrets list` | Namen der Geheimnisse und wo sie verwendet werden dürfen |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Ein Geheimnis speichern. `--host` ist ein Host, an den es gesendet werden darf; für weitere wiederholen. `--bot` beschränkt es auf einen Bot (Standard: alle); für weitere wiederholen. `--kind totp` speichert einen Seed für die zweistufige Anmeldung. Ohne `--value` fragt er nach, und nichts wird angezeigt. |
| `casama secrets remove <id \| name> --yes` | Ein Geheimnis löschen |
| `casama secrets requests [--all]` | Geheimnisse, um die Bots dich bitten; `--all` schließt beantwortete und abgelaufene Anfragen ein |
| `casama secrets fulfill <request id> [--value <secret>]` | Einem Bot das Geheimnis geben, um das er gebeten hat. Ohne `--value` fragt er nach. |
| `casama secrets decline <request id>` | Einem Bot absagen |

### Wissen: `knowledge`

Wissensquellen sind Websites, Repositorys und Dateien, die Bots durchsuchen können.

| Befehl | Was er tut |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Die Wissensquellen des Workspace oder die eines Bots |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Eine Quelle hinzufügen |
| `casama knowledge sync <id>` | Eine Quelle jetzt neu einlesen |
| `casama knowledge remove <id> --yes` | Eine Quelle löschen und alles, was daraus gelesen wurde |

Optionen für `knowledge add`:

| Option | Bedeutung |
| --- | --- |
| `-b`, `--bot <bot>` | Die Quelle nur einem Bot geben (Standard: der ganze Workspace) |
| `--url <url>` | Eine Website zum Einlesen |
| `--max-pages <n>` | Seiten, die von der Website gelesen werden |
| `--repo <url>` | Eine GitHub-Repository-URL |
| `--sync-every-hours <n>` | Das Repository in diesem Abstand neu einlesen |
| `-f`, `--file <file>` | Eine Datei zum Hochladen; für weitere wiederholen |
| `--integration <id>` | Eine Verbindungs-ID, aus der gelesen wird, zusammen mit `--documents` |
| `--documents <json>` | Eine JSON-Liste aus `{tool, args, title}`, oder `@file` |

### Kanäle: `channels`

Über Kanäle ist ein Bot erreichbar.

| Befehl | Was er tut |
| --- | --- |
| `casama channels list --bot <bot>` | Die Kanäle eines Bots |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Einen Kanal hinzufügen. `<kind>` ist `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` oder `jira`. Jede Option kann wiederholt werden; ein bloßes `--secret key` fragt nach dem Wert. Für Slack nutze `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Einen Bot mit Slack verbinden. Öffnet die Installationsseite von Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Einen Kanal umbenennen, die erlaubten Absender ersetzen oder ihn ein- oder ausschalten |
| `casama channels events <id>` | Aktuelle Nachrichten, die über einen Kanal ein- und ausgehen |
| `casama channels remove <id> --yes` | Einen Kanal löschen |

### Projekte: `projects`

Ein Projekt hat ein Ziel, einen Plan und Meilensteine, die ein leitender Bot abarbeitet.

| Befehl | Was er tut |
| --- | --- |
| `casama projects list` | Die Projekte des Workspace |
| `casama projects show <project id>` | Ein Projekt mit seinem Plan und seinen Meilensteinen |
| `casama projects create <name> --bot <bot> [options]` | Ein Projekt starten, das ein Bot leitet |
| `casama projects edit <project id> [options]` | Ein Projekt ändern. Nur die übergebenen Optionen ändern sich. |
| `casama projects approve-plan <project id>` | Den vorgeschlagenen Plan freigeben, damit der Bot mit der Arbeit beginnt |
| `casama projects signoff <project id> <milestone id>` | Einen fertigen Meilenstein abnehmen |

Optionen für `projects create` und `projects edit`:

| Option | Bedeutung |
| --- | --- |
| `--title <title>` | Nur bei `edit`: neuer Name |
| `--status <status>` | Nur bei `edit`: `active`, `paused`, `cancelled` oder `done` |
| `--goal <text>` | Wofür das Projekt da ist, oder `@file` |
| `--done <text>` | Wann es als erledigt gilt, oder `@file` |
| `--plan <markdown>` | Nur bei `edit`: der Plan, oder `@file` |
| `--budget <usd>` | Ausgabenlimit in USD |
| `--deadline <date>` | Fälligkeitsdatum, etwa `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Den Bot weiterarbeiten lassen, ohne zu fragen |

### Bibliothek: `library`

Die Bibliothek enthält die Dateien und Seiten, die deine Bots erstellt haben.

| Befehl | Was er tut |
| --- | --- |
| `casama library list [options]` | Dateien und Seiten, die Bots erstellt haben |
| `casama library show <id>` | Details zu einer Datei oder Seite |
| `casama library download <id> [--out <path>]` | Eine Datei oder Seite auf diesem Computer speichern. `-O` ist kurz für `--out`: eine Datei oder ein Ordner (Standard: der Name des Eintrags, im aktuellen Ordner). |
| `casama library duplicate <id>` | Eine Kopie erstellen |
| `casama library rename <id> <new title>` | Einen neuen Titel geben |
| `casama library delete <id> --yes` | Löschen. 30 Tage lang lässt es sich wiederherstellen, danach ist es weg. |
| `casama library restore <id>` | Etwas zurückholen, das in den letzten 30 Tagen gelöscht wurde (siehe `list --deleted`) |

Optionen für `library list`:

| Option | Bedeutung |
| --- | --- |
| `--project <id>` | Nur dieses Projekt |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` oder `file` |
| `-s`, `--search <words>` | Die Titel durchsuchen |
| `--bot <bot>` | Nur, was dieser Bot erstellt hat |
| `--deleted` | Zeigen, was in den letzten 30 Tagen gelöscht wurde |
| `--limit <n>` | Wie viele, 1 bis 100 |

### Abrechnung: `billing`

| Befehl | Was er tut |
| --- | --- |
| `casama billing show` | Abo, Zeitraum, Plätze und Credits |
| `casama billing usage` | Die abrechenbare Nutzung dieses Monats und die letzten Credit-Buchungen |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Den Checkout für ein Abo starten (Zeitraum standardmäßig `monthly`). Ein Abowechsel kann dir etwas berechnen, daher sagt der Befehl ohne `--yes` nur, was passieren würde. Er öffnet die Checkout-Seite, außer bei `--no-browser`. |
| `casama billing portal [--no-browser]` | Die Seite zur Verwaltung von Zahlungsmethoden und Rechnungen öffnen. Mit `--no-browser` gibt er nur den Link aus. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Routinen und Skills als Dateien: `files`

| Befehl | Was er tut |
| --- | --- |
| `casama files export <folder>` | Die Routinen und Skills des Workspace in einen Ordner schreiben |
| `casama files import <folder> [--dry-run]` | Routinen und Skills aus einem Ordner anlegen und aktualisieren. Endet mit 1, wenn eine Datei einen Fehler hatte. |

Beide sind für Workspace-Admins. `import` überspringt Dateien und Ordner, deren Namen mit `.` beginnen (`.git` ist also sicher), löscht nie etwas und gibt `+` für Angelegtes, `~` für Aktualisiertes und `!` für Fehler aus. Das Format steht unter [Routinen und Skills als Dateien](/develop/workspace-files).

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Websites und Domains: `sites` und `domains`

| Befehl | Was er tut |
| --- | --- |
| `casama sites list` | Die veröffentlichten Websites des Workspace |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Eine Seite unter `<name>.<sites zone>` ins Web stellen; die Seite wird öffentlich |
| `casama sites unpublish <page id>` | Sie aus dem Web nehmen; die Seite wird wieder privat |
| `casama domains list` | Domains und ihre Zustände |
| `casama domains show <domain>` | Hosts, Zustände und die hinzuzufügenden DNS-Einträge, mit dem, was DNS gerade zeigt |
| `casama domains connect <name> [--page <page id>]` | Eine Domain verbinden, die dir gehört (Admins), und die hinzuzufügenden Einträge ausgeben |
| `casama domains check <domain>` | DNS und das Zertifikat jetzt prüfen |
| `casama domains disconnect <domain>` | Sie trennen; eine gekaufte Domain bleibt registriert |

`<domain>` ist ein Name oder eine ID. Kaufen, Verlängern und Umziehen einer Domain gehen in der App. Siehe [Websites und Domains](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Selbst hosten: `selfhost`

`selfhost` installiert und betreibt einen [selbst gehosteten](/self-hosting/) Server mit Docker Compose. Quellcode ist nicht nötig: `install` lädt das Release herunter. Führe die anderen Befehle in deinem Installationsordner aus oder zeige mit `--dir <path>` (oder `CASAMA_SELFHOST_DIR`) darauf. `--dir` steht direkt nach `selfhost`: `casama selfhost --dir /srv/casama status`. Ist der Fernzugriff an, schließen `up`, `down`, `status` und `logs` den Connector von Casama Link ein (sein Dienst heißt `connector`).

| Befehl | Was er tut |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Das neueste Release herunterladen, seine Einstellungen und Geheimnisse schreiben, die Images ziehen und den Server starten |
| `casama selfhost update` | Sichern, das neueste Release installieren und seinen Zustand prüfen; schlägt die Prüfung fehl, geht es zurück auf die vorherigen Images |
| `casama selfhost license` | Die Lizenz des Servers ansehen oder ihm eine geben. Siehe [Lizenzen](/self-hosting/licenses) |
| `casama selfhost license personal` | Die kostenlose persönliche Lizenz mit deinem Casama-Konto holen |
| `casama selfhost cloud-models on [--workspace <name>]` | Die Bots des Servers mit den Modellen von Casama Cloud betreiben, bezahlt über einen deiner Casama-Workspaces. Die CLI muss als Admin beim Server angemeldet sein |
| `casama selfhost cloud-models status` / `off` | Ob der Server die Modelle von Casama Cloud nutzt und wer bezahlt; `off` setzt jeden Bot wieder auf den Schlüssel, den er vorher genutzt hat |
| `casama selfhost up` | Den Stack starten |
| `casama selfhost down` | Den Stack stoppen; die Daten bleiben erhalten |
| `casama selfhost status` | Dienste und ihr Zustand |
| `casama selfhost logs [service...] [-f]` | Die letzten 200 Logzeilen (Standarddienste: `api` und `worker`); `-f` folgt fortlaufend |
| `casama selfhost backup [options]` | Die Datenbank, ihren Vault-Schlüssel, die Computer-Archive, die Dateien der Bibliothek und `.env` in einen Ordner mit Zeitstempel sichern |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Ein Backup wiederherstellen. Das ersetzt die aktuellen Daten. |
| `casama selfhost remote on [options]` | Einem Server auf deinem eigenen Computer über Casama Link eine Adresse geben, die dein Smartphone erreicht: keine Domain, keine offenen Ports. Bestätige einen Code im Browser; der Stack startet mit der Adresse neu. |
| `casama selfhost remote off [-v]` | Zurück auf nur diesen Computer. Verknüpfung und Adresse bleiben fürs nächste Mal erhalten. |
| `casama selfhost remote status` | Die Adresse, ob sie von außen antwortet und, falls nicht, wo es hängt |
| `casama selfhost remote link [options]` | Einen Server mit eigener Domain mit Casama Cloud verknüpfen, damit seine Benachrichtigungen die Apps aus dem App Store und von Google Play erreichen. Es wird keine Adresse erstellt. |

Optionen für `remote on` und `remote link`:

| Option | Bedeutung |
| --- | --- |
| `--name <name>` | Wie dieser Server in Casama Cloud heißen soll (Standard: der Name dieses Rechners) |
| `--relink` | Erneut verknüpfen, auch wenn dieser Server schon einen Schlüssel hat |
| `--no-browser` | Nur den Link ausgeben; nicht versuchen, einen Browser zu öffnen |
| `-v`, `--verbose` | Die Ausgabe des Installers zeigen, während der Server neu startet |
| `--cloud <url>` | Die Adresse von Casama Cloud, für eine Cloud, die du selbst betreibst (oder `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Nur bei `remote on`. Personen, die du eingeladen hast, ein Konto anlegen lassen, solange der Fernzugriff an ist, oder Registrierungen schließen. Weggelassen: geschlossen bei einer neuen Adresse, unverändert bei einer, die schon an ist. |

`remote on` braucht den laufenden Stack und dein eigenes Konto auf dem Server: Der Fernzugriff schließt Registrierungen, und bis dahin gehört der Server dem ersten Konto, das sich registriert. Lege es zuerst in der App oder mit `casama signup` an. Mehr dazu unter [Deinen Server auf dem Smartphone nutzen](/self-hosting/remote-access).

Optionen für `install`: `--domain` (öffentliche Domain mit automatischem HTTPS) oder `--local` (nur dieser Rechner, reines HTTP). Siehe [Auf einem Server installieren](/self-hosting/server).

Optionen für `backup`:

| Option | Bedeutung |
| --- | --- |
| `--out <folder>` | Wohin Backups gehen (Standard `casama-backups`) |
| `--encrypt` | Jede Datei mit [age](https://age-encryption.org) verschlüsseln |
| `--recipient <key>` | Ein öffentlicher age-Schlüssel (`age1...`) oder SSH-Schlüssel, für den verschlüsselt wird; für weitere wiederholen. Wird auch aus `CASAMA_BACKUP_RECIPIENTS` gelesen (kommagetrennt). |
| `--keep <n>` | Nur die neuesten `n` Backups in `--out` behalten |
| `--keep-days <n>` | Backups entfernen, die älter als `n` Tage sind. Zusammen mit `--keep` wird ein Backup nur entfernt, wenn es außerhalb von beidem liegt. |

Zum Verschlüsseln muss das Programm `age` installiert sein. Ein verschlüsseltes Backup braucht zum Wiederherstellen `--identity` (deine age-Identitätsdatei). Ein Backup ohne seinen Vault-Schlüssel lässt sich wiederherstellen, aber gespeicherte Geheimnisse (Modellschlüssel, App-Anmeldungen) müssen neu eingegeben werden, außer der neue Rechner hat schon den ursprünglichen Schlüssel. Backup-Zeitpläne und Upgrades stehen unter [Betrieb](/self-hosting/operations).

### Ein Projekt beginnen: `init`

`init` legt das Gerüst für ein Projekt an, das auf Casama aufbaut, mit einer `AGENTS.md`, die deinem Coding-Agenten die Regeln und Limits des Formats erklärt, wie er seine Arbeit prüft und wo die Doku liegt. Es funktioniert offline und braucht keine Anmeldung.

| Befehl | Was er erstellt |
| --- | --- |
| `casama init plugin [folder]` | Ein Plugin nach [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` mit einem Node-MCP-Server ohne Abhängigkeiten in `server/`, ein Skill in `skills/<name>/`, eine `README.md` und ein GitHub-Workflow, der die Plugin-Prüfung ausführt |
| `casama init pack [folder]` | Ein [Paket](/develop/packs): das Plugin oben plus `com.casama/` mit einem Bot, einer wöchentlichen Routine und einer Frage |
| `casama init skill [folder]` | Ein [Skill](/guide/skills): der Ordner mit einer nach ihm benannten `SKILL.md` |
| `casama init bot [folder]` | Eine [Bot-Vorlage](/develop/bot-templates), `<name>.casama-bot.json`, mit einem Beispiel-Skill und einer Beispiel-Routine |
| `casama init routine [folder]` | Eine [Routine-Datei](/develop/workspace-files#routine-files), `<name>.md`, für `casama files import` |

Der Ordner ist standardmäßig der aktuelle und der Name der Ordnername, kleingeschrieben mit Bindestrichen (`My Plugin` wird zu `my-plugin`). `--name <name>` (`-n`) legt ihn stattdessen fest: Bei einem Plugin oder Skill muss er bereits ein gültiger Name sein; bei einem Bot oder einer Routine ist er der Anzeigename, und die Datei wird danach benannt. `init` überschreibt nie eine Datei, außer du übergibst `--force`; sonst schreibt es nichts und endet mit 1. Es gibt die geschriebenen Dateien aus und was als Nächstes zu tun ist.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Jede `AGENTS.md` verweist auf [llms.txt](https://docs.casama.ai/llms.txt), die `.md`-Version der passenden Seite, das Agent-Kit von Casama für Claude Code (`/plugin marketplace add casama-ai/casama`, dann `/plugin install casama-dev@casama`) und den Doku-MCP-Server unter `https://api.casama.ai/mcp/docs`.

### Aus der Galerie beginnen: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` schreibt einen Starter-Bot aus der Galerie als [Bot-Vorlage](/develop/bot-templates) (`<id>.casama-bot.json` und eine `AGENTS.md`), wobei jede Einrichtungsfrage mit ihrer Standardantwort ausgefüllt ist. `casama init --from-gallery plugin/<id> [folder]` kopiert den Ordner eines geprüften Galerie-Plugins von GitHub, genau im Commit, den die Galerie geprüft hat. Der Ordner ist standardmäßig die ID des Eintrags. Wie die anderen `init`-Befehle überschreibt es nie eine Datei, außer du übergibst `--force`. IDs findest du mit `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Pakete: `packs`

[Pakete](/develop/packs) bringen Bots, Skills, Routinen, Apps und Looks mit einer Installation in einen Workspace.

| Befehl | Was er tut |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Zeigt, was ein Paket mitbringt: Bots, Skills, Routinen, Apps, Looks, Tools, Fragen, Geheimnisse und worauf es zugreifen kann |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Installiert es. Ein Link installiert den Commit, den seine Vorschau zeigt; ein Ordner auf diesem Computer wird als Dateien gesendet. Antwortet mit 202, wenn in diesem Workspace ein Admin Pakete freigibt |
| `casama packs list` | Installierte Pakete |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Zeigt die neuere Version als Diff; `--yes` wendet sie an. Was du bearbeitet hast, bleibt deins, außer `--take` nennt es |
| `casama packs remove <pack id> [--delete-bots]` | Entfernt es; seine Bots und was du bearbeitet hast bleiben, außer du sagst etwas anderes |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Macht aus Bots einen Paketordner oder einen Link zum Teilen, der 30 Tage gilt. Zeilen, die wie Schlüssel aussehen, werden aufgelistet; `--share` lehnt sie ab, außer bei `--ignore-findings` |

Alle nehmen `--org` wie die anderen Workspace-Befehle.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Die Galerie: `gallery`

| Befehl | Was er tut |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Durchsucht die [Galerie](https://gallery.casama.ai) nach Skills, Apps, Routinen, Bots, Plugins, Sets und Looks. `--type` (`-t`) lässt sich mehrfach angeben: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Gibt für jeden Treffer Art und ID, Beschreibung und Seite aus. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Lädt eine Kopie der Galerie für einen Server ohne Internet herunter: jede Katalogdatei, `manifest.json`, `manifest.sig` und die Dateien jedes Eintrags. |

`mirror` prüft jede Katalogdatei gegen den SHA-256 in `manifest.json` und die Dateien jedes Eintrags gegen den Hash in seinem Katalogeintrag, bevor es etwas schreibt. Mit einem öffentlichen Schlüssel (`--public-key` oder `CASAMA_GALLERY_PUBLIC_KEY`) prüft es außerdem `manifest.sig`, die Ed25519-Signatur des Katalogs, und lehnt eine fehlende oder falsche ab. Ohne Schlüssel weist es darauf hin, dass die Signatur der Kopie nicht geprüft ist. `--json-only` überspringt die Dateien der Einträge. Stelle den Ordner per HTTP bereit und setze `GALLERY_URL` des Servers auf seine Adresse (siehe [Konfiguration](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Beide Befehle brauchen keine Anmeldung. `--gallery <url>` (oder `CASAMA_GALLERY_URL`) richtet sie, und auch `init --from-gallery`, auf einen anderen Katalog mit demselben Aufbau.

## Skripte mit JSON

Mit `--json` gibt ein Befehl sein Ergebnis als JSON auf stdout aus, meist den Antwort-Body der API selbst:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` und `runs watch` geben pro Zeile einen Umschlag eines Durchlauf-Ereignisses aus (JSON Lines), in derselben Form wie die [Ereignisse der HTTP-API](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Fehler gehen als `{"error": "<code>", "message": "..."}` an stderr. Der Code ist der Problem-Code der API, wenn es einen gibt (`forbidden`, `run_finished`, …), oder einer der CLI selbst: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` und `http_<status>` (zum Beispiel `http_502`: Der Server hat mit einem Fehler geantwortet, der kein Problem-Body war, oft ein Proxy oder eine falsche Adresse). Die neueren Befehle ergänzen `file_not_found` (ein `@file`- oder Datei-Argument, das es nicht gibt), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` hat keine Adressen gefunden), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` und `connect_expired` (`apps connect`). `selfhost` ergänzt `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` und `no_account`, und `selfhost remote` reicht die Codes von Casama Cloud weiter (`plan_limit`, `suspended`, `link_expired`, `unreachable`, …). `init` ergänzt `file_exists`. `gallery` und `init --from-gallery` ergänzen `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` und `plugin_too_big`.
- Abfragen (Passwort, Code für die zweistufige Anmeldung) lesen zuerst Umgebungsvariablen, damit Skripte nie auf eine Eingabe warten: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Umgebungsvariablen

| Variable | Verwendet für |
| --- | --- |
| `CASAMA_API_URL` | API-Adresse, wenn `--api` nicht angegeben ist |
| `CASAMA_CONFIG_DIR` | Konfigurationsordner statt `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` für `login` und `signup` |
| `CASAMA_PASSWORD` | Passwort für `login` und `signup` |
| `CASAMA_2FA_CODE` | Code für die zweistufige Anmeldung bei `login` |
| `CASAMA_MODEL_KEY` | Schlüssel für `credential add` |
| `CASAMA_APP_KEY` | API-Schlüssel für `apps connect --method api_key`, wenn `--api-key` nicht angegeben ist |
| `CASAMA_SECRET_VALUE` | Wert für `secrets add` und `secrets fulfill`, wenn `--value` nicht angegeben ist |
| `CASAMA_SELFHOST_DIR` | Checkout für `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | age-Empfänger für `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Adresse von Casama Cloud für `selfhost remote`, wenn `--cloud` nicht angegeben ist |
| `CASAMA_GALLERY_URL` | Galerie-Adresse für `gallery` und `init --from-gallery`, wenn `--gallery` nicht angegeben ist |
| `CASAMA_GALLERY_PUBLIC_KEY` | Öffentlicher Schlüssel, mit dem `gallery mirror` `manifest.sig` prüft, wenn `--public-key` nicht angegeben ist |

## Exit-Codes

| Code | Bedeutung |
| --- | --- |
| 0 | Erfolg |
| 1 | Ein Fehler (an stderr ausgegeben), ein fehlgeschlagener Durchlauf (`chat`, `runs watch`), ein nicht funktionierender Schlüssel (`credential test`) oder Dateien mit Fehlern (`files import`) |
| 64 | Falsche Verwendung: ein fehlendes Argument oder eine unbekannte Option |
| 130 | Du hast während eines Durchlaufs zweimal Strg+C gedrückt |

Die meisten `selfhost`-Befehle enden mit dem Code des Programms, das sie ausgeführt haben (`docker`).

## Siehe auch

- [HTTP-API](/develop/api): was die CLI aufruft
- [Dart SDK](/develop/sdk): die Bibliothek, auf der die CLI aufbaut
- [Routinen und Skills als Dateien](/develop/workspace-files)
- [Selbst hosten](/self-hosting/)
- [Computer](/guide/computers)
