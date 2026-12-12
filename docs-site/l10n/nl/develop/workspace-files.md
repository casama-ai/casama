# Routines en skills als bestanden

Elke routine en skill in een werkruimte kan als Markdown-bestand bestaan. Exporteer ze naar een map, bewerk ze in elke editor, bekijk wijzigingen in pull requests en importeer ze terug. Of koppel een GitHub-repository en laat Casama beide kanten gelijk houden.

Exporteren, importeren en git-sync zijn voor eigenaren en beheerders van de werkruimte, omdat de bestanden elke bot in de werkruimte omvatten.

## De mapindeling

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

Botmappen zijn vernoemd naar de bot (kleine letters, met streepjes). `workspace/` is gereserveerd voor skills die de hele werkruimte deelt.

### casama.json

De index die mappen aan bots koppelt:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Bij het importeren komt een map overeen met een bot via de `id` in `casama.json`. Zonder overeenkomst daar (of zonder `casama.json`) vergelijkt Casama de mapnaam met de botnamen. Een bot hernoemen in de app breekt de koppeling niet, zolang `casama.json` zijn id behoudt.

### Routinebestanden

`<bot>/routines/<name>.md`: front matter tussen `---`-regels, daarna de instructies.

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

| Veld | Verplicht | Betekenis |
| --- | --- | --- |
| `id` | nee | De id van de routine. Casama schrijft hem bij het exporteren; laat hem weg voor een nieuwe routine. |
| `name` | ja | Maximaal 120 tekens |
| `schedule` | voor `schedule`-triggers | Een cron-expressie met 5 velden; `null` voor andere triggers |
| `run_at` | voor `once`-triggers | Wanneer een eenmalige routine draait, zoals `2027-01-15T09:00:00.000Z`. Zie [Eenmalige routines](#one-time-routines). |
| `timezone` | nee | Een IANA-tijdzone, zoals `America/Chicago`. Standaard `UTC`. |
| `trigger` | nee | `schedule` (standaard), `once`, `webhook`, `github`, `calendar_event`, `message` of `device` |
| `calendar`, `message`, `device` | voor die triggers | De instellingen van de trigger. Zie [Gebeurtenistriggers](#event-triggers). |
| `enabled` | nee | `true` (standaard) of `false` |
| `notify` | nee | Of je een melding krijgt als hij draait: `true` (standaard) of `false` |
| `ends_at` | nee | Wanneer de routine zichzelf uitzet, of `null` voor nooit. Niet voor `once`. |
| `max_runs` | nee | Hoeveel uitvoeringen er nog zijn voordat hij zichzelf uitzet (1 tot 10.000), of `null` voor geen limiet. Niet voor `once`. |

De body na de front matter zijn de instructies: verplicht, maximaal 20.000 tekens.

#### Eenmalige routines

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

Bij het exporteren wordt de geplande uitvoering als `run_at` geschreven, en `null` zodra de routine heeft gedraaid. Bij het importeren verplaatst een `run_at` de uitvoering; een ontbrekende `run_at` (of `null`) behoudt de geplande uitvoering van de routine, dus het bewerken van de instructies annuleert hem niet. Een eenmalige routine aanzetten vereist een `run_at` in de toekomst. `trigger` wisselen tussen `schedule` en `once` laat de routine wisselen tussen herhalen en eenmalig draaien, zoals in de app.

#### Gebeurtenistriggers

Agenda-, bericht- en apparaatroutines bewaren hun instellingen onder een sleutel die naar de trigger is vernoemd: `calendar` voor `calendar_event`, `message` en `device`. Bij het exporteren worden ze als één regel JSON geschreven (wat ook YAML is); de velden zijn dezelfde als de [velden `calendar`, `message` en `device`](/develop/api) van de API:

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

Met de hand werkt een ingesprongen map ook:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

Bij het importeren worden ze gecontroleerd zoals de API dat doet: een berichtroutine heeft minstens één filter nodig, aankomen en vertrekken hebben een `place` nodig, meldingsroutines hebben een `app` nodig, bestandsroutines hebben een `folder` nodig, en de `integration_id` van een agendaroutine moet een in deze werkruimte gekoppelde agenda zijn (dus een agendaroutine uit een andere werkruimte heeft eerst een andere id nodig). Git-sync kan geen apparaatroutines maken, omdat die de telefoon of computer van één persoon volgen: importeer die vanuit de app of de CLI.

#### Wanneer een routine eindigt

`ends_at` en `max_runs` werken zoals in **Wanneer het eindigt** in de app en `PATCH /v1/routines/{id}`:

- Bij het exporteren worden beide geschreven voor elke routine behalve `once`, `null` als er geen einde is.
- Bij het importeren verwijdert `null` het einde en laat een ontbrekende sleutel het zoals het is (bestanden van vóór het bestaan van einden bevatten ze niet).
- Een gewijzigde `max_runs` telt vanaf de import, dus `max_runs: 3` betekent drie uitvoeringen meer. Een ongewijzigde blijft doortellen.
- Een routine kan niet worden aangezet (`enabled: true`) voorbij zijn `ends_at` of nadat hij zijn `max_runs` keer heeft gedraaid. Het bestand wordt gemeld in `errors` en de routine blijft uit totdat het bestand het einde verschuift, de uitvoeringen verhoogt of ze verwijdert. Een gepauzeerde routine mag een `ends_at` uit het verleden houden, zodat exports van beëindigde routines weer ongewijzigd worden geïmporteerd.

::: warning Webhook- en GitHub-triggers
Een bestand kan geen webhook- of GitHub-routine maken, of een routine daarnaar omzetten, omdat daarvoor een geheim nodig is dat alleen de app toont. Maak ze in de app of de API (zie [Webhooks](/develop/webhooks)); daarna kunnen hun bestanden de naam, instructies en andere velden bijwerken zoals bij elke routine.
:::

::: tip De trigger wijzigen
Een bestand kan een routine laten wisselen tussen `schedule` en `once`. Agenda-, bericht-, apparaat-, webhook- en GitHub-routines houden hun triggersoort (hun instellingen kunnen wijzigen); maak een nieuwe routine om de soort te veranderen.
:::

### Skillbestanden

`<bot>/skills/<name>/SKILL.md` voor de skill van één bot, of `workspace/skills/<name>/SKILL.md` voor een skill die elke bot in de werkruimte heeft. Het is een gewone `SKILL.md` van [Agent Skills](https://agentskills.io), plus de `id` en `enabled` van Casama:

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

| Veld | Verplicht | Betekenis |
| --- | --- | --- |
| `name` | ja | Kleine letters, cijfers, `-` en `_`, maximaal 63 tekens. Moet overeenkomen met de naam van de map. |
| `description` | ja | Wanneer je de skill gebruikt. Casama bewaart de eerste 300 tekens. |
| `id` | nee | Wordt bij het exporteren geschreven |
| `enabled` | nee | `true` (standaard) of `false` |

De body zijn de instructies van de skill (maximaal 50.000 tekens). Elk ander bestand in de map van de skill gaat ermee mee, zodat de bot het op zijn computer vindt. Op deze manier geïmporteerde bestanden worden niet als uitvoerbaar gemarkeerd, dus start scripts met hun interpreter (`bash scripts/check.sh`, `python3 tool.py`). Zie [Skills](/guide/skills).

### Wat wordt weggelaten

Export slaat skills over die door [plug-ins](/develop/plugins) zijn geïnstalleerd (wijzig in plaats daarvan de plug-in) en routines voor tussentijdse berichten, die Casama voor je beheert. Gearchiveerde bots worden niet geëxporteerd.

Routinebestanden bevatten niet het aantal uitvoeringen van een routine (hoe vaak hij draaide richting `max_runs`), het geheim van een webhook of de gebeurtenislijst van een GitHub-routine; die blijven zoals ze zijn.

## Exporteren

**In de app:** Werkruimte-instellingen → **Routines en skills als bestanden** → **Exporteren als bestanden** slaat een ZIP op.

**Met de CLI:**

```sh
casama files export ./casama-files --org acme
```

**Met de API:** `POST /v1/orgs/{id}/files/export` geeft dezelfde bestanden terug, zowel als één ZIP als één voor één, base64-gecodeerd:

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

## Importeren

**In de app:** Werkruimte-instellingen → **Routines en skills als bestanden** → **Bestanden importeren**, kies een ZIP, bekijk het voorbeeld (nieuw, gewijzigd en ongewijzigd), en kies dan **Toepassen**.

**Met de CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

De CLI slaat bestanden en mappen over waarvan de naam met `.` begint, zoals `.git`.

**Met de API:** `POST /v1/orgs/{id}/files/import` neemt een ZIP of een lijst met bestanden aan:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Veld | Betekenis |
| --- | --- |
| `zip_base64` | Een ZIP van de map, base64-gecodeerd. Een ZIP waarvan alle bestanden in één bovenliggende map staan met `casama.json` erin, werkt ook. |
| `files` | In plaats van een ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` om te zien wat er zou veranderen, zonder iets te wijzigen |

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

### Hoe het importeren beslist

- **Overeenkomsten.** Een routine komt overeen via zijn `id`, anders via bot en naam. Een skill komt overeen via bot en naam.
- **Wijzigingen.** Een gewijzigd bestand werkt zijn routine of skill bij; een nieuw bestand maakt er een. Een schema of tijdzone wijzigen verplaatst de volgende uitvoering.
- **Er wordt niets verwijderd.** Een bestand verwijderen en importeren laat de routine of skill gewoon staan. Verwijder hem in de app. (Git-sync werkt anders; zie hieronder.)
- **Slechte bestanden worden overgeslagen.** Elk bestand wordt gecontroleerd: front matter, cron, tijdzone, namen, triggerinstellingen, einden (zoals hierboven) en of de map van een skill bij zijn naam past. Problemen staan in `errors`, en de andere bestanden worden nog steeds toegepast. De CLI stopt met code 1 als er fouten zijn.
- **Plug-inskills blijven zoals ze zijn.** Een bestand voor een skill die uit een plug-in komt, wordt als fout gemeld.

## Git-sync

Git-sync houdt de routines en skills van een werkruimte in een GitHub-repository, in beide richtingen. Bewerk een routine in de app en Casama commit de wijziging; push een wijziging naar de repository en Casama past hem toe.

### Instellen

1. **Voeg een GitHub-token toe.** Voeg in de geheimen van de werkruimte een geheim toe met de naam `GITHUB_TOKEN`, toegestaan voor de host `api.github.com`, met een token dat naar de repository kan pushen en pull requests kan openen.
2. **Koppel de repository.** Voer in Werkruimte-instellingen → **Routines en skills als bestanden** → **Git-sync** de repository (`owner/name`), de branch (standaard `main`) en, optioneel, een map in de repository in. Of gebruik de API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Voeg de webhook toe.** De eerste installatie geeft een `webhook_url` en een `webhook_secret` terug, die maar één keer worden getoond. Voeg in **Settings → Webhooks** van de repository een webhook voor push-gebeurtenissen toe met die payload-URL en dat geheim, en het contenttype `application/json`. Zie [Git-syncwebhook](/develop/webhooks#git-sync-webhook).

De webhook is optioneel, maar laat wijzigingen uit de repository binnen een minuut aankomen in plaats van binnen 10 minuten.

### Hoe synchroniseren werkt

Elke sync vergelijkt drie versies van elk bestand: wat de vorige keer is gesynchroniseerd, wat Casama nu heeft en wat de branch nu heeft.

| Gewijzigd in | Resultaat |
| --- | --- |
| Alleen Casama | Casama commit de wijziging naar de branch |
| Alleen de repository | Casama controleert het bestand en past het toe. Een slecht bestand wordt gemeld en opnieuw geprobeerd zodra het is hersteld. |
| Beide | Casama houdt zijn versie en opent er een pull request mee op een `casama/sync-...`-branch. Door die samen te voegen zijn beide kanten het weer eens. |

- **Wanneer.** Wijzigingen in Casama worden binnen ongeveer een minuut gesynchroniseerd. Casama controleert de repository ook elke 10 minuten, en een push-webhook laat het de volgende minuut controleren. **Nu synchroniseren** in de app (of `POST /v1/orgs/{id}/git-sync/run`) doet hetzelfde.
- **Dezelfde regels als bij importeren.** Git-sync past de bestanden van de repository toe met de controles hierboven, dus een push kan een routine ook niet aanzetten voorbij zijn einde of zonder resterende uitvoeringen.
- **Verwijderingen.** In tegenstelling tot importeren verwijdert git-sync een routine of skill wanneer je het bestand ervan uit de repository haalt (alleen bestanden met een `id`).
- **Verhuizen.** Als je de repository, branch of map wijzigt, begint het opnieuw, alsof het voor het eerst synchroniseert.

`GET /v1/orgs/{id}/git-sync` toont de status: `last_synced_at`, `last_commit`, `last_error` (slechte bestanden en andere problemen) en `open_pr_url` als er een pull request op je wacht. `has_token` vertelt je of het `GITHUB_TOKEN`-geheim aanwezig is. `DELETE /v1/orgs/{id}/git-sync` stopt het synchroniseren en laat de repository zoals hij is.

## Limieten

| Wat | Limiet |
| --- | --- |
| Naam van de routine | 120 tekens |
| Instructies van de routine | 20.000 tekens |
| Naam van de skill | 63 tekens |
| Beschrijving van de skill | 300 tekens bewaard |
| Body van de skill | 50.000 tekens bewaard |
| Bestanden in de `files`-lijst van een API-import | 5,000 |
| Wie | Eigenaren en beheerders van de werkruimte |

## Gerelateerd

- [Routines](/guide/routines)
- [Skills](/guide/skills)
- [Webhooks](/develop/webhooks)
- [Indeling van botsjablonen](/develop/bot-templates): één bot als deelbaar bestand
- [CLI](/develop/cli#routines-and-skills-as-files-files)
