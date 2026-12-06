# Routinen und Skills als Dateien

Jede Routine und jeder Skill in einem Workspace kann als Markdown-Datei existieren. Exportiere sie in einen Ordner, bearbeite sie in einem beliebigen Editor, prüfe Änderungen in Pull Requests und importiere sie zurück. Oder verbinde ein GitHub-Repository und lass Casama beide Seiten synchron halten.

Exportieren, Importieren und Git-Synchronisierung sind für Inhaber und Admins des Workspace, weil die Dateien jeden Bot im Workspace umfassen.

## Der Ordneraufbau

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Bot-Ordner sind nach dem Bot benannt (kleingeschrieben, mit Bindestrichen). `workspace/` ist für Skills reserviert, die der ganze Workspace teilt.

### casama.json

Der Index, der Ordner mit Bots verbindet:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Beim Import wird ein Ordner über die `id` in `casama.json` einem Bot zugeordnet. Gibt es dort keinen Treffer (oder gar keine `casama.json`), vergleicht Casama den Ordnernamen mit den Bot-Namen. Ein Bot umzubenennen trennt die Zuordnung nicht, solange `casama.json` seine ID behält.

### Routine-Dateien

`<bot>/routines/<name>.md`: Front Matter zwischen `---`-Zeilen, danach die Anweisungen.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Feld | Pflicht | Bedeutung |
| --- | --- | --- |
| `id` | nein | Die ID der Routine. Casama schreibt sie beim Export; lass sie bei einer neuen Routine weg. |
| `name` | ja | Bis zu 120 Zeichen |
| `schedule` | bei `schedule`-Auslösern | Ein Cron-Ausdruck mit 5 Feldern; `null` bei anderen Auslösern |
| `run_at` | bei `once`-Auslösern | Wann eine einmalige Routine läuft, etwa `2027-01-15T09:00:00.000Z`. Siehe [Einmalige Routinen](#one-time-routines). |
| `timezone` | nein | Eine IANA-Zeitzone, etwa `America/Chicago`. Standard ist `UTC`. |
| `trigger` | nein | `schedule` (Standard), `once`, `webhook`, `github`, `calendar_event`, `message` oder `device` |
| `calendar`, `message`, `device` | bei diesen Auslösern | Die Einstellungen des Auslösers. Siehe [Ereignis-Auslöser](#event-triggers). |
| `enabled` | nein | `true` (Standard) oder `false` |
| `notify` | nein | Ob du benachrichtigt wirst, wenn sie läuft: `true` (Standard) oder `false` |
| `ends_at` | nein | Wann sich die Routine selbst abschaltet, oder `null` für nie. Nicht bei `once`. |
| `max_runs` | nein | Wie viele Durchläufe noch, bevor sie sich selbst abschaltet (1 bis 10.000), oder `null` für kein Limit. Nicht bei `once`. |

Der Text nach dem Front Matter sind die Anweisungen: Pflicht, bis zu 20.000 Zeichen.

#### Einmalige Routinen

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

Der Export schreibt den anstehenden Durchlauf als `run_at`, und `null`, sobald die Routine gelaufen ist. Beim Import verschiebt ein `run_at` den Durchlauf; ein fehlendes `run_at` (oder `null`) behält den anstehenden Durchlauf der Routine, sodass das Bearbeiten der Anweisungen ihn nicht absagt. Eine einmalige Routine einzuschalten braucht ein `run_at` in der Zukunft. Wird `trigger` zwischen `schedule` und `once` geändert, wechselt die Routine wie in der App zwischen wiederholt und einmalig.

#### Ereignis-Auslöser

Kalender-, Nachrichten- und Geräte-Routinen speichern ihre Einstellungen unter einem Schlüssel, der nach dem Auslöser benannt ist: `calendar` für `calendar_event`, `message` und `device`. Der Export schreibt sie als eine Zeile JSON (was auch YAML ist); die Felder sind dieselben wie die [Felder `calendar`, `message` und `device`](/develop/api) der API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

Von Hand geht auch eine eingerückte Map:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

Der Import prüft sie wie die API: Eine Nachrichten-Routine braucht mindestens einen Filter, Ankommen und Verlassen brauchen einen `place`, Benachrichtigungs-Routinen brauchen eine `app`, Datei-Routinen einen `folder`, und die `integration_id` einer Kalender-Routine muss ein in diesem Workspace verbundener Kalender sein (eine Kalender-Routine aus einem anderen Workspace braucht also zuerst eine geänderte ID). Die Git-Synchronisierung kann keine Geräte-Routinen anlegen, weil diese dem Smartphone oder Computer einer bestimmten Person folgen: Importiere sie über die App oder die CLI.

#### Wenn eine Routine endet

`ends_at` und `max_runs` funktionieren wie **Wann sie endet** in der App und `PATCH /v1/routines/{id}`:

- Der Export schreibt beide für jede Routine außer `once`, `null`, wenn es kein Ende gibt.
- Beim Import entfernt `null` das Ende, und ein fehlender Schlüssel lässt es, wie es ist (Dateien aus der Zeit vor den Enden enthalten sie nicht).
- Ein geändertes `max_runs` zählt ab dem Import; `max_runs: 3` bedeutet also drei weitere Durchläufe. Ein unverändertes zählt weiter.
- Eine Routine kann nicht eingeschaltet werden (`enabled: true`), wenn ihr `ends_at` überschritten ist oder sie ihre `max_runs` erreicht hat. Die Datei wird in `errors` gemeldet, und die Routine bleibt aus, bis die Datei das Ende verschiebt, die Zahl der Durchläufe erhöht oder beides entfernt. Eine pausierte Routine darf ein vergangenes `ends_at` behalten; Exporte beendeter Routinen lassen sich also unverändert wieder importieren.

::: warning Webhook- und GitHub-Auslöser
Eine Datei kann keine Webhook- oder GitHub-Routine anlegen und keine Routine darauf umstellen, weil diese ein Geheimnis brauchen, das nur die App anzeigt. Lege sie in der App oder über die API an (siehe [Webhooks](/develop/webhooks)); danach können ihre Dateien Name, Anweisungen und andere Felder wie bei jeder Routine aktualisieren.
:::

::: tip Den Auslöser ändern
Eine Datei kann eine Routine zwischen `schedule` und `once` umstellen. Kalender-, Nachrichten-, Geräte-, Webhook- und GitHub-Routinen behalten ihre Auslöser-Art (ihre Einstellungen können sich ändern); um die Art zu ändern, lege eine neue Routine an.
:::

### Skill-Dateien

`<bot>/skills/<name>/SKILL.md` für den Skill eines Bots oder `workspace/skills/<name>/SKILL.md` für einen Skill, den jeder Bot im Workspace hat. Es ist eine normale `SKILL.md` nach [Agent Skills](https://agentskills.io), plus `id` und `enabled` von Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Feld | Pflicht | Bedeutung |
| --- | --- | --- |
| `name` | ja | Kleinbuchstaben, Ziffern, `-` und `_`, bis zu 63 Zeichen. Muss dem Namen des Ordners entsprechen. |
| `description` | ja | Wann der Skill genutzt werden soll. Casama behält die ersten 300 Zeichen. |
| `id` | nein | Wird beim Export geschrieben |
| `enabled` | nein | `true` (Standard) oder `false` |

Der Text sind die Anweisungen des Skills (bis zu 50.000 Zeichen). Jede andere Datei im Ordner des Skills kommt mit, damit der Bot sie auf seinem Computer findet. Auf diesem Weg importierte Dateien sind nicht als ausführbar markiert; starte Skripte also mit ihrem Interpreter (`bash scripts/check.sh`, `python3 tool.py`). Siehe [Skills](/guide/skills).

### Was weggelassen wird

Der Export überspringt Skills, die von [Plugins](/develop/plugins) installiert wurden (ändere stattdessen das Plugin), und Meldungs-Routinen, die Casama für dich verwaltet. Archivierte Bots werden nicht exportiert.

Routine-Dateien enthalten nicht den Durchlaufzähler einer Routine (wie oft sie in Richtung `max_runs` gelaufen ist), das Geheimnis eines Webhooks oder die Ereignisliste einer GitHub-Routine; diese bleiben, wie sie sind.

## Export

**In der App:** Workspace-Einstellungen → **Routinen und Skills als Dateien** → **Als Dateien exportieren** speichert eine ZIP-Datei.

**Mit der CLI:**

```sh
casama files export ./casama-files --org acme
```

**Mit der API:** `POST /v1/orgs/{id}/files/export` gibt dieselben Dateien zurück, einmal als ZIP und einmal einzeln, Base64-codiert:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Import

**In der App:** Workspace-Einstellungen → **Routinen und Skills als Dateien** → **Dateien importieren**, eine ZIP-Datei wählen, die Vorschau prüfen (neu, geändert und unverändert), dann **Anwenden**.

**Mit der CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

Die CLI überspringt Dateien und Ordner, deren Namen mit `.` beginnen, etwa `.git`.

**Mit der API:** `POST /v1/orgs/{id}/files/import` nimmt entweder eine ZIP-Datei oder eine Liste von Dateien:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Feld | Bedeutung |
| --- | --- |
| `zip_base64` | Eine ZIP-Datei des Ordners, Base64-codiert. Eine ZIP-Datei, deren Dateien alle in einem obersten Ordner mit `casama.json` darin liegen, funktioniert auch. |
| `files` | Statt einer ZIP-Datei: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true`, um zu sehen, was sich ändern würde, ohne etwas zu ändern |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Wie der Import entscheidet

- **Zuordnung.** Eine Routine wird über ihre `id` zugeordnet, sonst über Bot und Name. Ein Skill wird über Bot und Name zugeordnet.
- **Änderungen.** Eine geänderte Datei aktualisiert ihre Routine oder ihren Skill; eine neue Datei legt eine bzw. einen an. Eine Änderung von Zeitplan oder Zeitzone verschiebt den nächsten Durchlauf.
- **Nichts wird gelöscht.** Wird eine Datei entfernt und dann importiert, bleibt die Routine bzw. der Skill bestehen. Lösche sie in der App. (Bei der Git-Synchronisierung ist das anders; siehe unten.)
- **Fehlerhafte Dateien werden übersprungen.** Jede Datei wird geprüft: Front Matter, Cron, Zeitzone, Namen, Auslöser-Einstellungen, Enden (wie oben) und ob der Ordner eines Skills zu seinem Namen passt. Probleme stehen in `errors`, und die anderen Dateien werden trotzdem angewendet. Bei Fehlern endet die CLI mit Code 1.
- **Plugin-Skills bleiben, wie sie sind.** Eine Datei für einen Skill, der aus einem Plugin stammt, wird als Fehler gemeldet.

## Git-Sync

Die Git-Synchronisierung hält die Routinen und Skills eines Workspace in einem GitHub-Repository, in beide Richtungen. Bearbeite eine Routine in der App, und Casama committet die Änderung; pushe eine Änderung ins Repository, und Casama wendet sie an.

### Einrichten

1. **Ein GitHub-Token hinzufügen.** Füge in den Geheimnissen des Workspace ein Geheimnis namens `GITHUB_TOKEN` hinzu, erlaubt für den Host `api.github.com`, mit einem Token, das ins Repository pushen und Pull Requests öffnen kann.
2. **Das Repository verbinden.** Gib unter Workspace-Einstellungen → **Routinen und Skills als Dateien** → **Git-Sync** das Repository (`owner/name`), den Branch (Standard `main`) und optional einen Ordner im Repository ein. Oder nutze die API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Den Webhook hinzufügen.** Die erste Einrichtung gibt eine `webhook_url` und ein `webhook_secret` zurück, die nur dieses eine Mal angezeigt werden. Füge unter **Settings → Webhooks** des Repositorys einen Webhook für Push-Ereignisse mit dieser Payload-URL und diesem Secret hinzu, mit dem Content-Type `application/json`. Siehe [Webhook für die Git-Synchronisierung](/develop/webhooks#git-sync-webhook).

Der Webhook ist optional, sorgt aber dafür, dass Änderungen aus dem Repository innerhalb einer Minute statt innerhalb von 10 Minuten ankommen.

### Wie die Synchronisierung funktioniert

Jede Synchronisierung vergleicht drei Fassungen jeder Datei: was beim letzten Mal synchronisiert wurde, was Casama jetzt hat und was der Branch jetzt hat.

| Geändert in | Ergebnis |
| --- | --- |
| Nur Casama | Casama committet die Änderung in den Branch |
| Nur das Repository | Casama prüft die Datei und wendet sie an. Eine fehlerhafte Datei wird gemeldet und erneut versucht, sobald sie korrigiert ist. |
| Beide | Casama behält seine Fassung und öffnet damit einen Pull Request auf einem Branch `casama/sync-...`. Wird er gemergt, stimmen beide Seiten überein. |

- **Wann.** Änderungen in Casama werden innerhalb von etwa einer Minute synchronisiert. Casama prüft das Repository außerdem alle 10 Minuten, und ein Push-Webhook lässt es in der nächsten Minute prüfen. **Jetzt synchronisieren** in der App (oder `POST /v1/orgs/{id}/git-sync/run`) tut dasselbe.
- **Dieselben Regeln wie beim Import.** Die Git-Synchronisierung wendet die Dateien des Repositorys mit den Prüfungen oben an; auch ein Push kann also keine Routine einschalten, deren Ende überschritten ist oder deren Durchläufe aufgebraucht sind.
- **Löschungen.** Anders als der Import löscht die Git-Synchronisierung eine Routine oder einen Skill, wenn du ihre Datei aus dem Repository entfernst (nur Dateien mit einer `id`).
- **Umziehen.** Eine Änderung von Repository, Branch oder Ordner beginnt von vorn, wie bei der ersten Synchronisierung.

`GET /v1/orgs/{id}/git-sync` zeigt den Zustand: `last_synced_at`, `last_commit`, `last_error` (fehlerhafte Dateien und andere Probleme) und `open_pr_url`, wenn ein Pull Request auf dich wartet. `has_token` sagt dir, ob das Geheimnis `GITHUB_TOKEN` vorhanden ist. `DELETE /v1/orgs/{id}/git-sync` beendet die Synchronisierung und lässt das Repository, wie es ist.

## Limits

| Was | Limit |
| --- | --- |
| Name der Routine | 120 Zeichen |
| Anweisungen der Routine | 20.000 Zeichen |
| Name des Skills | 63 Zeichen |
| Beschreibung des Skills | 300 Zeichen werden behalten |
| Inhalt des Skills | 50.000 Zeichen werden behalten |
| Dateien in der `files`-Liste eines API-Imports | 5,000 |
| Wer | Inhaber und Admins des Workspace |

## Siehe auch

- [Routinen](/guide/routines)
- [Skills](/guide/skills)
- [Webhooks](/develop/webhooks)
- [Format für Bot-Vorlagen](/develop/bot-templates): ein Bot als Datei zum Teilen
- [CLI](/develop/cli#routines-and-skills-as-files-files)
