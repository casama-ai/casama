# Pakketten

Een pakket is een [plug-in](./plugins.md) die meer brengt dan de skills en tools van een bot: complete bots, routines, apps om te koppelen, werkruimteskills en stijlen, in één installatie ingesteld. Het is nog steeds één Agent Plugins 1.0-map op GitHub. De extra onderdelen staan in een `com.casama/`-map die andere apps die het formaat lezen negeren, dus een pakket blijft elders gewoon als plug-in werken.

Mensen vinden pakketten op de **Pakketten**-rij in de galerij, of plakken een GitHub-link onder **Galerij > Pakket toevoegen via een link**. Voordat er iets wordt geïnstalleerd zien ze elke bot, skill, routine, app en stijl, kunnen ze uitvinken wat ze niet willen, de vragen van het pakket beantwoorden en zien wat het kan bereiken. Casama installeert precies de commit die ze hebben bekeken.

Begin met het voorbeeld, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), of maak er zelf een:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## De map

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Veld | Wat het doet |
|---|---|
| `format`, `version` | Altijd `"casama.pack"` en `1`. Een nieuwere versie wordt door oudere servers geweigerd, niet verkeerd gelezen |
| `title` | De naam die mensen zien, maximaal 64 tekens. Zonder titel de `name` van de plug-in in leesbare vorm (`stand-up-kit` → “Stand up kit”). De `name` van de plug-in blijft de identiteit van het pakket voor updates |
| `icon` | Een Lucide-pictogramnaam voor de rij |
| `summary` | Eén regel, maximaal 160 tekens |
| `inputs` | Maximaal 6 vragen bij installatie, in het formaat van de galerij (`text`, `number`, `time`, `choice`...). `{{key}}` in persoonlijkheden, starters, routine-instructies en schema's wordt met het antwoord ingevuld; een `time`-antwoord geeft ook `{{key.hour}}` en `{{key.minute}}` |
| `needs.apps` | Ingebouwde of galerij-apps waarmee het pakket het best werkt; mensen wordt gevraagd ze na het installeren te koppelen |
| `includes` | Maximaal 12 galerij-items die ermee worden geïnstalleerd (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), of een andere plug-in via `url` en `commit` |
| `workspace_skills` | Skills uit `skills/` die naar de hele werkruimte gaan in plaats van naar een bot. Een skill die geen enkele bot noemt, gaat ook naar de werkruimte |
| `examples` | Maximaal 3 dingen om te vragen, getoond op de rij |

Een plaatsaanduiding zonder bijbehorende vraag laat het pakket weigeren; een vraag die nergens wordt gebruikt, is een waarschuwing. Kaartbestanden (`com.casama/cards/`) worden bij installatie niet ingevuld: hun `{{result…}}`-verwijzingen worden elke keer dat een tool draait ingevuld met het resultaat ervan ([Kaarten voor je tools](./plugins.md#cards-for-your-tools)).

### Bots

`com.casama/bots/<id>.json` is het botformaat van de galerij plus wat de bot van het pakket krijgt:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` noemen mappen onder `skills/`, `routines` noemen bestanden onder `com.casama/routines/` en `tools` noemen servers in `mcp.json`. De bots die tools noemen, krijgen de servers van de plug-in; als geen enkele bot er een noemt, krijgt elke bot van het pakket ze.
- `autonomy` is `ask_always` of `ask_risky`. De bot van een pakket begint nooit volledig autonoom: `autonomous` wordt met een waarschuwing verlaagd naar `ask_risky`.
- `rules` beperken alleen wat de bot mag doen: `ask` (eerst vragen) of `hand_off` (een persoon doet het), afgestemd op `tool`, `group` of `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Regels die toestaan worden overgeslagen. Maximaal 20.
- `knowledge` zijn maximaal 5 bronnen die de bot leest: `website` (een `https`-adres, `max_pages` tot 200, standaard 20) of `github` (een `github.com`-repository). Ze synchroniseren dagelijks, wat een beetje kost, dus het voorbeeld telt de pagina's.

### Routines

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Een routine draait op de bot die haar noemt, anders op de bot die de persoon kiest, anders op de eerste bot van het pakket. Routines uit een pakket dat Casama niet heeft beoordeeld, staan in het begin uit.

### Apps en stijlen

`com.casama/apps/<id>/app.json` is het appformaat van de galerij plus een `name`. De app van een pakket komt in de applijst van die werkruimte als `<pack>.<id>`. Een app mag niet de naam gebruiken van een ingebouwde of galerij-app die met een andere host praat.

Stijlen zijn de thema-, schema- en achtergrondbestanden van de galerij plus een `name`. Ze worden na installatie op het apparaat aangeboden; ze veranderen nooit uit zichzelf iemands stijl.

## Wat het kan bereiken

Het voorbeeld en `plugin-check` leiden uit de bestanden af, niet uit het woord van de auteur:

- of het code uitvoert, en op de computers van hoeveel bots;
- elke host waarmee de servers, apps en kennis praten;
- de geheimen en instellingen waar het om vraagt;
- hoeveel geplande uitvoeringen per week de routines maken, met de standaardantwoorden;
- hoeveel kennisbronnen en pagina's de bots lezen.

Een update die verder reikt (nieuwe hosts, geheimen of servers) vraagt opnieuw om bevestiging voordat hij wordt geïnstalleerd.

## Installeren, bijwerken, verwijderen

- **Installeren** maakt gewone bots, skills, routines en koppelingen. Bots volgen dezelfde limieten en hetzelfde modelbeleid als een bot die je zelf maakt. Werkruimteskills vereisen een beheerder; voor anderen worden ze met een opmerking overgeslagen. De galerijregels van de werkruimte (**Instellingen > Galerij**) gelden: een mappakket via zijn plug-in-item (`plugin/<id>`), een link via zijn repository (`repo/<owner>:<repo>`), een bestand of deellink via zijn naam (`pack/<name>`). Als de goedkeuring van een beheerder nodig is, wacht het hele verzoek op die persoon.
- **Bijwerken** toont een diff van elke bot, skill, routine, app, stijl en server. Wat je hebt bewerkt, blijft van jou, tenzij je de versie van het pakket kiest; wat de nieuwere versie heeft laten vallen, blijft bij jou.
- **Verwijderen** haalt de tools van het pakket weg en de items die je niet hebt gewijzigd. Bots blijven staan, tenzij je ze wilt laten gaan, en alles wat je hebt bewerkt ook.

## Delen als pakket

Iedereen kan bots tot een pakket maken: **Delen als pakket** in de app, `casama packs export`, of `POST /v1/orgs/{id}/packs/export`. Het schrijft de persoonlijkheden, skills (met hun bestanden), geplande routines van de bots, de apps die ze gebruiken (op naam, nooit hun inlogs), hun plug-ins (via link en commit) en, optioneel, de stijl van dit apparaat. Herinneringen, chats, bestanden en geheimen gaan er nooit in. Vóór het delen wordt elk bestand gescand op dingen die op sleutels lijken en op de eigen geheime waarden van de werkruimte.

Een deellink (`POST /v1/orgs/{id}/packs/share`) werkt 30 dagen voor iedereen die is ingelogd, en kan eerder worden beëindigd of gemeld.

## Controleer het

```sh
npx @casama/plugin-check my-kit --strict
```

Het toont de bots, skills, routines, apps, stijlen, regels, vragen en reikwijdte van het pakket, en faalt op alles wat Casama zou weigeren. De GitHub-workflow van `casama init` draait dezelfde controle bij elke push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Wat een pakket meebrengt: geef `url` (en `commit`), `gallery_id`, `share_token` of `files` |
| `POST /v1/packs` | Installeren: dezelfde bron plus `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 geïnstalleerd, 202 wacht op een beheerder |
| `GET /v1/packs?org_id=` | Geïnstalleerde pakketten, met elk item en of je het hebt bewerkt |
| `GET`/`POST /v1/packs/{id}/update` | De nieuwere versie als diff; pas hem toe met `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Verwijderen |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Delen als pakket |
| `GET`/`DELETE /v1/pack-shares/{token}` | Het voorbeeld van een deellink; beëindig hem |
| `GET /v1/gallery/packs` | De Pakketten-rij |

Ook: `casama packs preview|install|list|update|remove|export` in de [CLI](./cli.md), `client.packs` in de [TypeScript-client](./typescript.md), `client.packs` in de [Dart-SDK](./sdk.md), en `list_packs`, `preview_pack` en `install_pack` via MCP.

## Limieten

5 bots, 30 skills, 20 routines, 12 apps, 12 stijlen, 12 includes, 6 vragen, 20 regels en 5 kennisbronnen per bot; de plug-inlimieten (400 bestanden, 10 MB) gelden voor de hele map.
