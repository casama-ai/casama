# Formaat van bottemplates

Een bottemplate is één JSON-bestand dat een bot beschrijft die mensen kunnen importeren: zijn instructies, skills, routines en de services waarmee hij werkt. Het bevat nooit sleutels, geheimen of chats, dus het is veilig om openbaar te delen. Bestanden gebruiken de extensie `.casama-bot.json` en het formaat heet `casama.bot`, versie 1.

## Waar templates vandaan komen

- **Exporteren vanuit de app.** In de instellingen van een bot slaat **Delen als template** het bestand op of kopieert een deellink. Jij kiest of de herinneringen van de bot worden meegenomen.
- **Exporteren vanuit de API.** `GET /v1/bots/{id}/export` geeft het template van elke bot die je kunt zien. Voeg `?memories=true` toe om herinneringen mee te nemen; dat geldt alleen voor mensen die de bot beheren.
- **Met de hand schrijven.** Het is gewone JSON; het volledige voorbeeld hieronder is een goed begin.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Een volledig voorbeeld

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

## Velden

| Veld | Type | Verplicht | Regels |
| --- | --- | --- | --- |
| `format` | string | ja | Altijd `"casama.bot"` |
| `version` | integer | ja | Altijd `1` |
| `name` | string | ja | 1 tot 80 tekens |
| `description` | string | nee | Maximaal 300 tekens. Een samenvatting van één regel voor mensen die templates bekijken. |
| `persona_md` | string | ja | De instructies van de bot, in Markdown. Maximaal 20.000 tekens (mag leeg zijn). |
| `autonomy` | string | ja | `ask_always`, `ask_risky` of `autonomous` |
| `avatar` | string of null | nee | Een ingebouwde mascotte, `mascot:<name>`, of `null` |
| `skills` | array | nee | Maximaal 30. Zie [Skills](#skills). |
| `routines` | array | nee | Maximaal 20. Zie [Routines](#routines). |
| `connections` | array | nee | Maximaal 30. Zie [Koppelingen](#connections). |
| `memories` | array | nee | Maximaal 200. Zie [Herinneringen](#memories). |

De optionele lijsten mogen worden weggelaten; een ontbrekende lijst betekent geen items.

### `autonomy`

Hoeveel de bot mag doen zonder te vragen. Zie [Autonomie en goedkeuringen](/guide/autonomy).

| Waarde | Betekenis |
| --- | --- |
| `ask_always` | Vraagt vóór elke actie met neveneffecten |
| `ask_risky` | De standaard. Vraagt vóór acties met hoog risico, betaalde gegevensopvragingen en betalingen, en vóór een actie met gemiddeld risico die gegevens naar buiten stuurt na het lezen van externe inhoud |
| `autonomous` | Vraagt alleen vóór acties met hoog risico op persoonlijke computers |

### `avatar`

Een van de ingebouwde mascottes: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` of `mascot:wow`. Alles wat niet met `mascot:` begint, wordt bij het importeren weggelaten, en geüploade afbeeldingen worden nooit geëxporteerd.

### Skills

De eigen skills van de bot, in de open vorm van [Agent Skills](https://agentskills.io). Zie [Skills](/guide/skills).

| Veld | Type | Verplicht | Regels |
| --- | --- | --- | --- |
| `name` | string | ja | Kleine letters, cijfers, `-` en `_`, beginnend met een letter of cijfer; maximaal 63 tekens |
| `description` | string | ja | 1 tot 300 tekens. De bot leest het bij het kiezen van een skill, dus zeg wanneer je hem gebruikt. |
| `body_md` | string | ja | De instructies van de skill, maximaal 50.000 tekens |
| `files` | array | nee | Bestanden die de skill gebruikt, maximaal 60 |

Elk bestand:

| Veld | Type | Verplicht | Regels |
| --- | --- | --- | --- |
| `path` | string | ja | Een relatief pad van letters, cijfers, `.`, `_`, `-` en `/`, zonder `..` |
| `content_base64` | string | ja | De bytes van het bestand, base64-gecodeerd. Maximaal 1 MB per bestand na het decoderen. |
| `executable` | boolean | nee | Behoud de uitvoerbaar-bit (standaard `false`) |

De bestanden van een skill mogen samen maximaal 5 MB zijn. Scripts in een skill draaien alleen op de eigen sandbox-computer van de bot, nooit op de Casama-server.

### Routines

Terugkerende schema's. Zie [Routines](/guide/routines).

| Veld | Type | Verplicht | Regels |
| --- | --- | --- | --- |
| `name` | string | ja | 1 tot 120 tekens |
| `instructions_md` | string | ja | Wat er elke keer moet gebeuren, 1 tot 20.000 tekens |
| `schedule_cron` | string | ja | Een standaard cron-expressie met 5 velden, zoals `0 9 * * 1` (maandag om 9:00) |

Er staat geen tijdzone in het bestand: routines draaien in de tijdzone van de persoon die importeert. Een einde (`ends_at` of `max_runs`) reist ook niet mee, dus geïmporteerde routines herhalen zich totdat iemand er een instelt.

Een export bevat elke routine met een cron-schema, ook gepauzeerde, behalve tussentijdse berichten, die bij de instellingen daarvoor van de bot horen. Geïmporteerde routines starten ingeschakeld.

### Koppelingen

Services waarmee de bot werkt, zodat degene die importeert weet wat hij moet koppelen. Alleen namen: er reizen nooit inloggegevens, tokens of adressen mee.

| Veld | Type | Regels |
| --- | --- | --- |
| `kind` | string | Het type koppeling, zoals `mcp`, `openapi`, `composio` of `a2a`. Maximaal 40 tekens. |
| `name` | string | De naam van de koppeling in de werkruimte waaruit is geëxporteerd. Maximaal 120 tekens. |

### Herinneringen

Alleen aanwezig als de persoon die exporteert ervoor koos ze mee te nemen.

| Veld | Type | Regels |
| --- | --- | --- |
| `kind` | string | `fact`, `episode`, `summary` of `preference` |
| `content` | string | 1 tot 8.000 tekens |

Een export bevat maximaal 200 herinneringen, vastgezette en belangrijkste eerst.

## Nooit in een template

Casama schrijft deze nooit in een template en importeren leest ze niet:

- modelsleutels, geheimen, OAuth-tokens of enige andere inloggegevens
- de modelkeuze (degene die importeert kiest een sleutel en model)
- chats en gespreksgeschiedenis
- bestanden van de computer van de bot
- geüploade avatarafbeeldingen
- skills die de hele werkruimte deelt, uitgezette skills en routines die niet op een terugkerend schema draaien (webhook, eenmalig en andere triggers)

## Een template importeren

Open in de app **Bots → Een bot importeren** en kies het bestand, of open een deellink (`https://<your app>/import/<token>`). Casama toont een voorbeeld van de instructies, skills, routines, koppelingen en het aantal herinneringen, en jij kiest een modelsleutel en model, en of je de routines en herinneringen meeneemt.

Vanuit de API, `POST /v1/bots/import`:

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

| Veld | Verplicht | Betekenis |
| --- | --- | --- |
| `org_id` | ja | De werkruimte waarin de bot wordt aangemaakt |
| `template` | ja | De inhoud van het templatebestand |
| `credential_id` | ja | Een modelsleutel uit die werkruimte |
| `model` | ja | De model-ID die de bot met die sleutel gebruikt |

Op Casama Cloud, en op elke server waar facturering en Casama's eigen modelupstream aan staan, gebruikt de nieuwe bot in plaats daarvan het cloudmodel en de credits van de server: `credential_id` en `model` zijn dan nog steeds verplicht maar worden vervangen. | `include_routines` | nee | De routines aanmaken (standaard `true`) | | `include_memories` | nee | De herinneringen toevoegen (standaard `true`) |

Het antwoord is `201 Created`:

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

Wat importeren doet:

- **Eerst controleren.** Het bestand moet overeenkomen met het schema hierboven (`validation_failed` toont wat er mis is), de bestanden van elke skill worden aan de limieten getoetst en het cron-schema van elke routine wordt gevalideerd. Bij een probleem stopt de import en wordt er niets aangemaakt (`skill_too_large`, `skill_bad_path` of `invalid_cron`).
- **Maakt een nieuwe bot** aan met jou als eigenaar, met de naam, instructies, autonomie en mascotte van het template, en de sleutel en het model die je koos. Hij telt mee voor de botlimiet van je abonnement als facturering aan staat.
- **Voegt de skills toe** met hun bestanden en uitvoerbaar-bits.
- **Voegt de routines toe** (als `include_routines`) in de tijdzone van je profiel, of UTC als je er geen hebt ingesteld.
- **Voegt de herinneringen toe** (als `include_memories`).
- **Koppelt niets.** `connections_to_add` toont de services die je zelf moet koppelen; zie [Koppelingen](/guide/connections).

Importeren maakt altijd een nieuwe bot aan; het wijzigt nooit een bestaande. Veelvoorkomende fouten: `forbidden` (je mag in die werkruimte geen bots aanmaken), `credential_not_found` (de sleutel staat niet in die werkruimte) en de botlimiet van het abonnement.

## Een agent van OpenClaw of Hermes Agent converteren

`POST /v1/agent-imports` leest een OpenClaw- of Hermes Agent-map en geeft een `casama.bot`-template terug dat je kunt nakijken. Er wordt nog niets aangemaakt. Stuur de map als ZIP of als lijst met bestanden, tot 50 MB en 3.000 bestanden:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Antwoordveld | Betekenis |
| --- | --- |
| `id` | De import, voor het later kopiëren van de overgebleven bestanden |
| `kind` | `openclaw` of `hermes` |
| `template` | Een `casama.bot`-template, klaar voor `POST /v1/bots/import` |
| `sources` | Waar elke skill, routine en herinnering vandaan kwam, in dezelfde volgorde als in het template |
| `leftovers` | Bestanden waaraan niets is gekoppeld, met hun grootte |
| `skipped` | Bestanden die nooit zijn gelezen (sleutels, instellingen, sessies, logs), met de reden |
| `notes` | Wat is weggelaten of ingekort, zoals gepauzeerde taken of een persoonlijkheid van meer dan 20.000 tekens |

Haal uit `template` weg wat je niet wilt en stuur het dan naar `POST /v1/bots/import` zoals hierboven. Om de overgebleven bestanden te kopiëren naar `~/imported/openclaw/` of `~/imported/hermes/` op de computer van de nieuwe bot, roep je `POST /v1/agent-imports/{id}/files` aan met `{"bot_id": "..."}` (voor mensen die de bot beheren). Dat antwoordt met `409` zolang de bot nog geen computer heeft. Uploads worden een dag bewaard. Zie [Een agent importeren](/guide/sharing#import-an-agent) voor wat elk soort wordt.

## Een geplakte setup van Grok Bot, Muse, Dots, Duet, Hark of Instinct converteren

`GET /v1/bot-imports/paste/prompt?source=grok_bot` geeft `{prompt, version}` terug: de prompt die je naar de oude bot stuurt zodat die zijn eigen setup beschrijft. `source` is `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` of `other`. Stuur het antwoord van de bot naar `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Het antwoord heeft dezelfde velden als een agentimport, met `kind` op de bron, zonder `leftovers` en zonder `skipped`-bestanden. Er wordt niets opgeslagen en `id` is alleen een plaatshouder. Tekst tot 100.000 tekens wordt gelezen zonder modelaanroep. Regels die op sleutels lijken, worden eerst verwijderd, en tekst die het formaat niet volgt, wordt de `persona_md` van het template. Het antwoord is `400 import_empty` als er niets te importeren is. Zie [De setup van een bot plakken](/guide/sharing#paste-a-bot-s-setup) voor het formaat.

## Deellinks

`POST /v1/bots/{id}/share` (voor mensen die de bot beheren) slaat een momentopname van het template op en geeft een link terug:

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

`expires_in_days` is 1 tot 365 (standaard 30), of `null` voor een link die niet verloopt. Iedereen die is ingelogd op dezelfde Casama-server, in welke werkruimte ook, kan de link openen om de momentopname te bekijken en te importeren; `GET /v1/bot-shares/{token}` geeft hem terug. De momentopname verandert niet als je de bot later bewerkt: deel opnieuw voor een verse.

## Limieten

| Wat | Limiet |
| --- | --- |
| Naam | 80 tekens |
| Beschrijving | 300 tekens |
| Instructies (`persona_md`) | 20.000 tekens |
| Skills | 30 per template |
| Skill-inhoud | 50.000 tekens |
| Bestanden per skill | 60 |
| Bestandsgrootte | 1 MB per stuk, 5 MB per skill |
| Routines | 20 per template |
| Koppelingen | 30 per template |
| Herinneringen | 200 per template, elk 8.000 tekens |
| Verlooptijd van een deellink | 1 tot 365 dagen, of nooit |

## Gerelateerd

- [Bots](/guide/bots)
- [Skills](/guide/skills)
- [Routines](/guide/routines)
- [Delen](/guide/sharing)
- [Routines en skills als bestanden](/develop/workspace-files): de routines en skills van een werkruimte als Markdown-bestanden
