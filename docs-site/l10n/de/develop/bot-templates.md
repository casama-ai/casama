# Format für Bot-Vorlagen

Eine Bot-Vorlage ist eine JSON-Datei, die einen Bot beschreibt, den andere importieren können: seine Anweisungen, Skills, Routinen und die Dienste, mit denen er arbeitet. Sie enthält nie Schlüssel, Geheimnisse oder Chats und kann daher bedenkenlos öffentlich geteilt werden. Dateien haben die Endung `.casama-bot.json`, und das Format heißt `casama.bot`, Version 1.

## Woher Vorlagen kommen

- **Aus der App exportieren.** In den Einstellungen eines Bots speichert **Als Vorlage teilen** die Datei oder kopiert einen Link zum Teilen. Du entscheidest, ob die Erinnerungen des Bots dabei sind.
- **Über die API exportieren.** `GET /v1/bots/{id}/export` gibt die Vorlage für jeden Bot zurück, den du sehen kannst. Füge `?memories=true` hinzu, um Erinnerungen einzuschließen; das wirkt nur für Personen, die den Bot verwalten.
- **Von Hand schreiben.** Es ist reines JSON; das vollständige Beispiel unten ist ein guter Anfang.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Ein vollständiges Beispiel

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Felder

| Feld | Typ | Pflicht | Regeln |
| --- | --- | --- | --- |
| `format` | String | ja | Immer `"casama.bot"` |
| `version` | Integer | ja | Immer `1` |
| `name` | String | ja | 1 bis 80 Zeichen |
| `description` | String | nein | Bis zu 300 Zeichen. Eine einzeilige Zusammenfassung für alle, die Vorlagen durchstöbern. |
| `persona_md` | String | ja | Die Anweisungen des Bots, in Markdown. Bis zu 20.000 Zeichen (darf leer sein). |
| `autonomy` | String | ja | `ask_always`, `ask_risky` oder `autonomous` |
| `avatar` | String oder null | nein | Ein eingebautes Maskottchen, `mascot:<name>`, oder `null` |
| `skills` | Array | nein | Bis zu 30. Siehe [Skills](#skills). |
| `routines` | Array | nein | Bis zu 20. Siehe [Routinen](#routines). |
| `connections` | Array | nein | Bis zu 30. Siehe [Verbindungen](#connections). |
| `memories` | Array | nein | Bis zu 200. Siehe [Erinnerungen](#memories). |

Die optionalen Listen können weggelassen werden; eine fehlende Liste bedeutet keine Einträge.

### `autonomy`

Wie viel der Bot tun darf, ohne zu fragen. Siehe [Autonomie und Freigaben](/guide/autonomy).

| Wert | Bedeutung |
| --- | --- |
| `ask_always` | Fragt vor jeder Aktion mit Nebenwirkungen |
| `ask_risky` | Der Standard. Fragt vor Aktionen mit hohem Risiko, kostenpflichtigen Datenabfragen und Zahlungen sowie vor einer Aktion mit mittlerem Risiko, die nach dem Lesen externer Inhalte Daten nach außen sendet |
| `autonomous` | Fragt nur vor Aktionen mit hohem Risiko auf persönlichen Computern |

### `avatar`

Eines der eingebauten Maskottchen: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` oder `mascot:wow`. Alles, was nicht mit `mascot:` beginnt, wird beim Import verworfen, und hochgeladene Bilder werden nie exportiert.

### Skills

Die eigenen Skills des Bots, im offenen Format von [Agent Skills](https://agentskills.io). Siehe [Skills](/guide/skills).

| Feld | Typ | Pflicht | Regeln |
| --- | --- | --- | --- |
| `name` | String | ja | Kleinbuchstaben, Ziffern, `-` und `_`, beginnend mit einem Buchstaben oder einer Ziffer; bis zu 63 Zeichen |
| `description` | String | ja | 1 bis 300 Zeichen. Der Bot liest sie, wenn er einen Skill auswählt; sag also, wann er ihn nutzen soll. |
| `body_md` | String | ja | Die Anweisungen des Skills, bis zu 50.000 Zeichen |
| `files` | Array | nein | Dateien, die der Skill nutzt, bis zu 60 |

Jede Datei:

| Feld | Typ | Pflicht | Regeln |
| --- | --- | --- | --- |
| `path` | String | ja | Ein relativer Pfad aus Buchstaben, Ziffern, `.`, `_`, `-` und `/`, ohne `..` |
| `content_base64` | String | ja | Die Bytes der Datei, Base64-codiert. Bis zu 1 MB pro Datei nach dem Decodieren. |
| `executable` | Boolean | nein | Das Ausführungsbit beibehalten (Standard `false`) |

Die Dateien eines Skills dürfen zusammen bis zu 5 MB groß sein. Skripte in einem Skill laufen immer nur auf dem eigenen, abgeschotteten Computer des Bots, nie auf dem Casama-Server.

### Routinen

Wiederkehrende Zeitpläne. Siehe [Routinen](/guide/routines).

| Feld | Typ | Pflicht | Regeln |
| --- | --- | --- | --- |
| `name` | String | ja | 1 bis 120 Zeichen |
| `instructions_md` | String | ja | Was jedes Mal zu tun ist, 1 bis 20.000 Zeichen |
| `schedule_cron` | String | ja | Ein normaler Cron-Ausdruck mit 5 Feldern, etwa `0 9 * * 1` (montags um 9:00) |

Die Datei enthält keine Zeitzone: Routinen laufen in der Zeitzone der Person, die importiert. Auch ein Ende (`ends_at` oder `max_runs`) wird nicht übernommen; importierte Routinen wiederholen sich also, bis jemand eins festlegt.

Ein Export enthält jede Routine mit Cron-Zeitplan, auch pausierte, außer Meldungen, die zu den Meldungseinstellungen des Bots gehören. Importierte Routinen starten eingeschaltet.

### Verbindungen

Dienste, mit denen der Bot arbeitet, damit die importierende Person weiß, was sie verbinden muss. Nur Namen: Zugangsdaten, Tokens oder Adressen werden nie mitgenommen.

| Feld | Typ | Regeln |
| --- | --- | --- |
| `kind` | String | Der Verbindungstyp, etwa `mcp`, `openapi`, `composio` oder `a2a`. Bis zu 40 Zeichen. |
| `name` | String | Der Name der Verbindung im exportierenden Workspace. Bis zu 120 Zeichen. |

### Erinnerungen

Nur vorhanden, wenn die exportierende Person sie einschließen wollte.

| Feld | Typ | Regeln |
| --- | --- | --- |
| `kind` | String | `fact`, `episode`, `summary` oder `preference` |
| `content` | String | 1 bis 8.000 Zeichen |

Ein Export enthält bis zu 200 Erinnerungen, angeheftete und wichtigste zuerst.

## Nie in einer Vorlage

Casama schreibt Folgendes nie in eine Vorlage, und der Import liest es nicht:

- Modellschlüssel, Geheimnisse, OAuth-Tokens oder andere Zugangsdaten
- die Modellwahl (die importierende Person wählt einen Schlüssel und ein Modell)
- Chats und Unterhaltungsverläufe
- Dateien vom Computer des Bots
- hochgeladene Profilbilder
- Skills, die der ganze Workspace teilt, ausgeschaltete Skills und Routinen ohne wiederkehrenden Zeitplan (Webhook-, einmalige und andere Auslöser)

## Eine Vorlage importieren

Öffne in der App **Bots → Bot importieren** und wähle die Datei, oder öffne einen Link zum Teilen (`https://<your app>/import/<token>`). Casama zeigt eine Vorschau der Anweisungen, Skills, Routinen, Verbindungen und der Anzahl der Erinnerungen, und du wählst einen Modellschlüssel und ein Modell und ob Routinen und Erinnerungen mitkommen sollen.

Über die API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Feld | Pflicht | Bedeutung |
| --- | --- | --- |
| `org_id` | ja | Der Workspace, in dem der Bot angelegt wird |
| `template` | ja | Der Inhalt der Vorlagendatei |
| `credential_id` | ja | Ein Modellschlüssel aus diesem Workspace |
| `model` | ja | Die Modell-ID, die der Bot mit diesem Schlüssel nutzt |

Auf Casama Cloud und auf jedem Server, auf dem Abrechnung und das eigene Modell-Upstream von Casama eingeschaltet sind, nutzt der neue Bot stattdessen das Cloud-Modell und die Credits des Servers: `credential_id` und `model` sind trotzdem Pflicht, werden aber ersetzt. | `include_routines` | nein | Die Routinen anlegen (Standard `true`) | | `include_memories` | nein | Die Erinnerungen hinzufügen (Standard `true`) |

Die Antwort ist `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Was der Import tut:

- **Er prüft zuerst.** Die Datei muss dem Schema oben entsprechen (`validation_failed` listet, was falsch ist), die Dateien jedes Skills werden gegen die Limits geprüft, und der Cron-Zeitplan jeder Routine wird validiert. Ein Problem stoppt den Import, ohne dass etwas angelegt wird (`skill_too_large`, `skill_bad_path` oder `invalid_cron`).
- **Er legt einen neuen Bot an**, der dir gehört, mit Name, Anweisungen, Autonomie und Maskottchen aus der Vorlage und dem Schlüssel und Modell, die du gewählt hast. Ist Abrechnung aktiv, zählt er zum Bot-Limit deines Abos.
- **Er fügt die Skills hinzu**, mit ihren Dateien und Ausführungsbits.
- **Er fügt die Routinen hinzu** (bei `include_routines`), in der Zeitzone deines Profils oder in UTC, wenn du keine festgelegt hast.
- **Er fügt die Erinnerungen hinzu** (bei `include_memories`).
- **Er verbindet nichts.** `connections_to_add` listet die Dienste, die du selbst verbinden musst; siehe [Verbindungen](/guide/connections).

Ein Import legt immer einen neuen Bot an; er ändert nie einen bestehenden. Häufige Fehler: `forbidden` (du kannst in diesem Workspace keine Bots anlegen), `credential_not_found` (der Schlüssel ist nicht in diesem Workspace) und das Bot-Limit des Abos.

## Einen Agenten aus OpenClaw oder Hermes Agent umwandeln

`POST /v1/agent-imports` liest einen Ordner von OpenClaw oder Hermes Agent und gibt eine `casama.bot`-Vorlage zurück, die du prüfen kannst. Angelegt wird noch nichts. Sende den Ordner als ZIP oder als Liste von Dateien, bis zu 50 MB und 3.000 Dateien:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Feld der Antwort | Bedeutung |
| --- | --- |
| `id` | Der Import, um die übrigen Dateien später zu kopieren |
| `kind` | `openclaw` oder `hermes` |
| `template` | Eine `casama.bot`-Vorlage, bereit für `POST /v1/bots/import` |
| `sources` | Woher jeder Skill, jede Routine und jede Erinnerung stammt, in derselben Reihenfolge wie in der Vorlage |
| `leftovers` | Dateien, denen nichts zugeordnet wurde, mit ihrer Größe |
| `skipped` | Dateien, die nie gelesen wurden (Schlüssel, Einstellungen, Sitzungen, Logs), mit Grund |
| `notes` | Was weggelassen oder gekürzt wurde, etwa pausierte Jobs oder eine Persona über 20.000 Zeichen |

Entferne aus `template`, was du nicht willst, und sende es dann wie oben an `POST /v1/bots/import`. Um die übrigen Dateien nach `~/imported/openclaw/` oder `~/imported/hermes/` auf dem Computer des neuen Bots zu kopieren, rufe `POST /v1/agent-imports/{id}/files` mit `{"bot_id": "..."}` auf (für Personen, die den Bot verwalten). Solange der Bot noch keinen Computer hat, ist die Antwort `409`. Uploads werden einen Tag aufbewahrt. Was jede Art wird, steht unter [Einen Agenten importieren](/guide/sharing#import-an-agent).

## Ein eingefügtes Setup aus Grok Bot, Muse, Dots, Duet, Hark oder Instinct umwandeln

`GET /v1/bot-imports/paste/prompt?source=grok_bot` gibt `{prompt, version}` zurück: den Prompt, den du dem alten Bot schickst, damit er sein eigenes Setup beschreibt. `source` ist `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` oder `other`. Sende die Antwort des Bots an `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Die Antwort hat dieselben Felder wie ein Agent-Import, mit `kind` auf der Quelle, ohne `leftovers` und ohne `skipped`-Dateien. Nichts wird gespeichert, und `id` ist nur ein Platzhalter. Text bis 100.000 Zeichen wird ohne Modellaufruf gelesen. Zeilen, die wie Schlüssel aussehen, werden vorher entfernt, und Text, der nicht dem Format folgt, wird zur `persona_md` der Vorlage. Gibt es nichts zu importieren, ist die Antwort `400 import_empty`. Das Format steht unter [Setup eines Bots einfügen](/guide/sharing#paste-a-bot-s-setup).

## Links zum Teilen

`POST /v1/bots/{id}/share` (für Personen, die den Bot verwalten) speichert einen Schnappschuss der Vorlage und gibt einen Link zurück:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` liegt zwischen 1 und 365 (Standard 30), oder `null` für einen Link, der nicht abläuft. Alle, die auf demselben Casama-Server angemeldet sind, in jedem Workspace, können den Link öffnen, um den Schnappschuss anzusehen und zu importieren; `GET /v1/bot-shares/{token}` gibt ihn zurück. Der Schnappschuss ändert sich nicht, wenn du den Bot später bearbeitest: Teile ihn erneut für einen frischen.

## Limits

| Was | Limit |
| --- | --- |
| Name | 80 Zeichen |
| Beschreibung | 300 Zeichen |
| Anweisungen (`persona_md`) | 20.000 Zeichen |
| Skills | 30 pro Vorlage |
| Inhalt eines Skills | 50.000 Zeichen |
| Dateien pro Skill | 60 |
| Dateigröße | Je 1 MB, 5 MB pro Skill |
| Routinen | 20 pro Vorlage |
| Verbindungen | 30 pro Vorlage |
| Erinnerungen | 200 pro Vorlage, je 8.000 Zeichen |
| Ablauf von Links zum Teilen | 1 bis 365 Tage oder nie |

## Siehe auch

- [Bots](/guide/bots)
- [Skills](/guide/skills)
- [Routinen](/guide/routines)
- [Teilen](/guide/sharing)
- [Routinen und Skills als Dateien](/develop/workspace-files): die Routinen und Skills eines Workspace als Markdown-Dateien
