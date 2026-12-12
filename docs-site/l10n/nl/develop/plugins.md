# Plug-ins

Een plug-in geeft een bot nieuwe skills en nieuwe tools in één installatie. Casama leest het open formaat [Agent Plugins 1.0](https://agent-plugins.org), dus een plug-in is een map op GitHub met een `plugin.json`, en optioneel een `mcp.json` (toolservers) en een `skills/`-map. Een plug-in die is geschreven voor een andere app die het formaat leest, werkt ook in Casama.

Mensen installeren een plug-in door de GitHub-link in de instellingen van een bot te plakken, onder **Plug-ins**. Ze zien wat hij toevoegt voordat er iets draait, en Casama installeert precies de commit die ze hebben bekeken.

Een plug-in kan ook complete bots, routines, apps en stijlen naar een werkruimte brengen: dat is een [pakket](./packs.md), dezelfde map met een `com.casama/`-map erbij.

De snelste start is het voorbeeld, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): een stand-upskill plus een kleine notitieserver met één geheim.

## Wat er in een plug-in zit

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` moet het 1.0.0-adres hierboven zijn. Andere versies worden geweigerd.
- `name`: kleine letters, cijfers, punten en streepjes, maximaal 64 tekens, beginnend en eindigend met een letter of cijfer, zonder `--` of `..`. Het kan niet veranderen tussen versies: een update met een nieuwe naam wordt geweigerd.
- `version`, `description`, `homepage`, `repository` en `license` zijn strings; `keywords` is een lijst met strings; `author` heeft alleen `name`, `email` en `url`.
- Andere velden op het hoogste niveau worden genegeerd, met een waarschuwing. Zet appspecifieke instellingen onder `extensions`.

### Skills

Elke directe map van `skills/` die een `SKILL.md` bevat, is een skill, in de open indeling van [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: kleine letters, cijfers, `-` en `_`, maximaal 63 tekens. Gebruik de naam van de map.
- `description` is verplicht; Casama bewaart de eerste 300 tekens. De bot ziet het bij het kiezen van een skill, dus zeg wanneer je hem gebruikt.
- De andere bestanden van de skill gaan ermee mee naar de computer van de bot (`~/skills/<name>/`), met behoud van het uitvoerbit. Maximaal 60 bestanden, 1 MB per stuk en 5 MB in totaal, met namen van letters, cijfers, `.`, `_`, `-` en `/`.
- Een kapotte skill wordt met een waarschuwing overgeslagen; de rest van de plug-in wordt gewoon geïnstalleerd.

### MCP-servers (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Twee soorten server:

| Soort | Waar het draait | Velden |
| --- | --- | --- |
| `stdio` | In de computer van de bot, gestart door Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` of `sse` | Je eigen server, aangeroepen door Casama | `url`, `headers` |

Regels voor `stdio`-servers:

- `command` is één programma (`node`, `python3`) of een pad binnen de plug-in dat met `./` begint (`./bin/server`). Geen shellregels, geen spaties.
- `${PLUGIN_ROOT}` (waar de bestanden van de plug-in staan) en `${PLUGIN_DATA}` (een map die updates overleeft) worden alleen ingevuld in `args`, `env`-waarden en `cwd`. De server krijgt ze ook als de omgevingsvariabelen `PLUGIN_ROOT` en `PLUGIN_DATA`; `env` kan die twee zelf niet instellen.
- `cwd` blijft binnen de plug-in of zijn gegevensmap. Zonder die start de server in `PLUGIN_ROOT`.

Regels voor externe servers:

- `url` gebruikt https (gewoon http alleen voor `localhost`, `127.x` en `::1`), zonder gebruikersnaam, wachtwoord of `#fragment`.
- Headernamen moeten geldig zijn en mogen niet worden herhaald.

Een server met een ander veld, of een die een regel overtreedt, wordt met een waarschuwing overgeslagen. Een kapotte `mcp.json` (geen JSON, een andere `$schema`, geen `mcpServers`, of een ander veld op het hoogste niveau) zet alleen de servers van de plug-in uit; de skills worden nog steeds geïnstalleerd.

## Geheimen

Het formaat kent geen manier om geheimen te declareren en verbiedt ze in `env` of `headers` te zetten. Casama voegt er een toe, onder zijn eigen extensie:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: hoofdletters, cijfers en `_`, beginnend met een letter, maximaal 64 tekens.
- `server`: de sleutel van een server in `mcp.json`.
- Bij een `stdio`-server noemt `env` de omgevingsvariabele waarin de waarde komt. Bij een externe server noemt `header` de header, en geeft `format` (optioneel, moet `{{value}}` bevatten) er vorm aan.
- `description` wordt getoond aan de persoon die installeert (eerste 300 tekens). Zeg waar de waarde te vinden is.
- Een geheim zonder geldige `name`, een bekende `server`, of de `env` of `header` die zijn server nodig heeft, wordt met een waarschuwing genegeerd.

De persoon die installeert, wordt vóór de installatie om elk geheim gevraagd. Waarden worden opgeslagen in de vault van Casama, nooit in de instellingen van de plug-in en nooit aan het model getoond, en ze gaan mee naar updates.

## Instellingen

Waarden die niet geheim zijn, zoals een mapnaam of een regio, zijn instellingen. Ze worden naast geheimen gedeclareerd, krijgen een standaardwaarde, zijn later te bewerken op de pagina van de plug-in (of via `PATCH /v1/plugins/{id}/settings`) en worden opgeslagen in de instellingen van de koppeling, niet in de vault:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

De regels komen overeen met die van geheimen: `env` voor een `stdio`-server, `header` (en een optioneel `format`) voor een externe. Maximaal 20 instellingen; een instelling mag niet dezelfde naam hebben als een geheim, en waarden zijn één regel van maximaal 500 tekens. Instellingen gaan mee naar updates.

## De computer van de bot

`stdio`-servers draaien in de Linux-computer in een sandbox van de bot, nooit op de servers van Casama. Schrijf ze voor deze omgeving:

- **Ubuntu 24.04** met **Node.js 24**, **Python 3** (met `pip` en `venv`), bash, git, curl, jq en ripgrep, plus Chromium en Playwright. Al het andere lever je mee in de plug-in.
- Draait als een gebruiker zonder rechten (`casama`). De thuismap is de enige blijvende, beschrijfbare plek, plus `/tmp`. Je bestanden staan in `~/.casama/plugins/<name>/` en je gegevens in `~/.casama/plugin-data/<name>/`.
- **Er wordt niets voor je geïnstalleerd.** Casama kopieert de bestanden van de plug-in; het draait geen `npm install` of `pip install`. Bundel je server in één bestand (voor Node `esbuild --bundle --platform=node`) of commit wat hij nodig heeft. `npx` werkt, maar downloadt de package bij de eerste start, en de server heeft **30 seconden** om `initialize` te beantwoorden.
- **Netwerkverkeer** gaat via een egress-proxy die privé- en cloudmetadata-adressen blokkeert. De lokale servers van een plug-in kunnen privénetwerken niet bereiken, dat is zo bedoeld.
- De computer gaat standaard na 5 minuten inactiviteit slapen (mensen kunnen 15, 30 of 60 kiezen), en een inactieve server wordt na 10 minuten gestopt; Casama start hem bij de volgende aanroep weer op. Bewaar status in `PLUGIN_DATA`, niet in het geheugen.
- Schrijf logs naar stderr. stdout is het MCP-kanaal (één JSON-RPC-bericht per regel).
- Markeer uitvoerbare bestanden als uitvoerbaar in git (`git update-index --chmod=+x bin/server`), of start ze met `node` of `python3`.

## Op de eigen computer van een persoon

Als de persoon die een plug-in installeert de Casama-desktopapp heeft gekoppeld met **Lokale tools (MCP)** aan, en die computer online is, kan die persoon ervoor kiezen de `stdio`-servers van de plug-in daar te draaien in plaats van op de computer van de bot (`device_id` bij `POST /v1/plugins` of `POST /v1/packs`). Externe servers worden hierdoor niet beïnvloed. Dan:

- Casama kopieert de package naar `~/.casama/plugins/<name>/` op die computer, met gegevens in `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` en `./`-paden worden daar omgezet. Deze mappen liggen buiten de mappen die de persoon met bots heeft gedeeld, dus bots kunnen de code niet bewerken.
- Geheimen en instellingen vullen de omgeving zoals op de computer van de bot. De opdrachten draaien op de macOS, Windows of Linux van de persoon, met wat daar is geïnstalleerd, dus zeg wat je server nodig heeft.
- Alleen uitvoeringen namens die persoon kunnen de tools gebruiken; in de chats van anderen worden ze niet aangeboden, en de bot zegt waarom. Als de computer offline is, melden aanroepen dat.
- Alleen die persoon kan de plug-in bijwerken of de instellingen wijzigen; iedereen die de bot beheert, kan de plug-in verwijderen, waarmee die ook van de computer verdwijnt.
- De pagina van de plug-in toont “Draait op” met de naam van de computer.

## Tools en goedkeuringen

Casama toont de tools van elke server bij de installatie (het start de computer van de bot om `stdio`-tools op te sommen) en opnieuw bij elke update. Het risico van elke tool komt van de MCP-annotaties:

| Annotatie | Risico |
| --- | --- |
| `readOnlyHint: true` | laag |
| `destructiveHint: true` | hoog |
| geen van beide | gemiddeld |

De autonomie-instelling van de bot bepaalt welke risico's eerst iemands goedkeuring nodig hebben (zie [Autonomie en goedkeuringen](/guide/autonomy)), en mensen kunnen het risico van elke tool wijzigen, net als bij elke koppeling. Annoteer eerlijk: een alleen-lezen tool die zonder vragen draait, maakt een plug-in prettig in gebruik.

## Kaarten voor je tools

Het resultaat van een tool bereikt de persoon normaal gesproken via de bot, als tekst. Een plug-in kan het in plaats daarvan als kaart tonen: één bestand per tool, `com.casama/cards/<tool>.json`, dat een kaart uit de catalogus noemt die de apps al tekenen. Er zijn geen nieuwe widgets, geen HTML en geen webviews: de kaart wordt native getekend, in de eigen stijl van de app.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** is verplicht en is `1`. Een nieuwer formaat wordt overgeslagen, dus een oudere Casama toont tekst.
- **`card`** is één component uit de catalogus, en de rest van het bestand zijn de velden ervan: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, de live-kaarten (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` en de rest; een kaart die je plug-in vult, noemt je plug-in als bron en wordt niet door Casama ververst), de samengestelde kaarten (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` en de rest), of de basale (`Text`, `Image`, `Video`, …). De velden zijn die welke de `ui.show`-tool van een bot aanneemt (opgesomd in [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), de referentie die een bot leest met zijn `ui.catalog`-tool). Geef voor een indeling met meerdere basiscomponenten `"components": [ … ]` op (een platte lijst, waarvan één met `"id": "root"`).
- **Verwijzingen.** `{{result.path}}` leest het resultaat van de tool: de MCP-`structuredContent`, of anders de tekst ervan geparseerd als JSON. Paden zijn `result.a.b` of `result.items[0].name`. Een string die alleen uit één verwijzing bestaat, behoudt het type van de waarde (een getal, een lijst, `true`), dus `"labels": "{{result.days}}"` geeft een grafiek haar labels. Een verwijzing zonder waarde laat een optioneel veld weg; binnen andere tekst wordt ze leeg.
- **Lijsten.** In de lijst van een kaart (`rows`, `items`, `events`, `messages`, `markers`, …) wordt een rij met `"each": "result.items"` één keer per item herhaald, met `{{item.x}}` en `{{index}}` (vanaf 0). `"max"` begrenst het (standaard 20, hoogstens 60).
- **`when`** (optioneel) is een pad. De kaart wordt alleen getoond als het een waarde heeft (niet ontbrekend, leeg, `false` of een lege lijst); anders blijft het resultaat tekst.
- **Knoppen** zijn die welke de kaart al heeft, en zoals elke knop in de kaart van een bot sturen ze het antwoord van de persoon als bericht. Een kaart roept nooit een tool aan, dus goedkeuringen en regels blijven gelden.

Nadat de tool is uitgevoerd, vult Casama de kaart, controleert de gevulde kaart zoals het de `ui.show` van een bot controleert, en toont hem onder het antwoord. De bot krijgt het gewone resultaat zoals eerder, plus een regel dat het als kaart is getoond, zodat hij het niet herhaalt. Als de kaart niet gevuld kan worden of de controle niet doorstaat (een verplicht veld ontbreekt, een tijd die geen ISO 8601 is, te veel rijen), blijft het resultaat tekst en gaat de reden naar het log van de server. Apps van vóór het component van een kaart slaan hem over, dus laat de bot ook een regel in tekst zeggen.

De controle weigert een kaart waarvan het component niet in de catalogus staat, een verwijzing die ze niet kan vullen (`{{env.HOME}}`, een niet-gesloten `{{`, `{{item.x}}` buiten een `each`-rij) of een veld van het verkeerde soort. Een geweigerde kaart wordt met een waarschuwing overgeslagen (de plug-in wordt nog steeds geïnstalleerd), dus `plugin-check --strict` faalt erop; plugin-check toont ook welke tools kaarten hebben. Geef `structuredContent` terug uit je tools, zodat kaarten niet afhangen van de bewoording van de tekst. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) toont een pull request als een Details-kaart en een lijst ervan als Results.

## Controleer je plug-in

`casama-plugin-check` draait dezelfde controles die Casama bij de installatie draait, en voegt tips toe voor dingen die prima installeren maar op de computer van de bot zouden falen (een ontbrekend bestand, een programma dat het image niet heeft, een script dat niet uitvoerbaar is, bestanden die je niet hebt gecommit).

Voeg het op GitHub toe aan de workflow van je plug-in:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Het faalt als Casama de plug-in zou weigeren, en (met de standaard `strict: true`) als het iets zou overslaan of negeren. Lokaal (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Coding agents kunnen dezelfde controle draaien via de `check_plugin`-tool van de [Casama MCP-server](/guide/mcp#docs-tools-for-building-on-casama).

Voeg `--json` toe voor het resultaat als JSON, en `--strict` om ook te falen als Casama iets zou overslaan of negeren, zoals de GitHub Action standaard doet.

## Publiceren en installeren

1. Push de plug-in naar een **openbare** GitHub-repository. Het kan de hele repository zijn of één map erin.
2. Deel de link: `https://github.com/you/my-plugin`, of een map of branch met `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Open in Casama de instellingen van de bot → **Plug-ins** → **Een plug-in toevoegen**, en plak de link. Casama toont de skills, het commando of adres van elke server, de hosts waarmee het praat, de geheimen die het nodig heeft en eventuele waarschuwingen, en installeert dan precies die commit.

**Het plug-inoverzicht:** het blad **Een plug-in toevoegen** van een bot toont ook **Beoordeelde plug-ins** uit de [open galerij](https://gallery.casama.ai/#plugin). Om de jouwe te laten vermelden, open je een pull request naar [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) met `plugins/<id>/plugin.json` die de repositorymap en de exacte te beoordelen commit noemt. Mensen die het via het overzicht toevoegen, krijgen die commit; een nieuwere versie is een andere pull request die `commit` wijzigt.

Een bot kan ook in een chat een plug-in voorstellen. De kaart opent hetzelfde installatieblad, dus de persoon ziet nog steeds wat het toevoegt en voert de geheimen in.

**Updates:** push een nieuwe commit. Mensen drukken op **Controleren op updates** op de pagina van de plug-in en zien wat er is veranderd (skills en servers toegevoegd, gewijzigd of verwijderd, nieuwe hosts, nieuwe geheimen) voordat ze bijwerken. Tag releases en houd `version` actueel, zodat de wijziging makkelijk te lezen is.

**Verwijderen** haalt de skills, bestanden, servers en geheimen van de plug-in weg.

### Installeren met de API

De stappen van de app komen overeen met de [HTTP-API](/develop/api), handig om een plug-in vanuit een script te testen. Eerst een voorbeeld; het voorbeeld noemt de te installeren commit:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Het antwoord toont `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` en `warnings`. Installeer die commit voor een bot, met een waarde voor elk geheim:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Wat het doet |
| --- | --- |
| `GET /v1/plugin-directory` | De beoordeelde plug-ins uit de galerij, elk met zijn vastgezette commit |
| `POST /v1/plugins/preview` | Wat een plug-in op een GitHub-URL zou toevoegen, op de nieuwste commit of de `commit` die je meegeeft |
| `POST /v1/plugins` | Installeer hem voor een bot, vastgezet op een commit |
| `GET /v1/plugins?bot_id=...` | De plug-ins van een bot, met de status en tools van elke server |
| `GET /v1/plugins/{id}/update` | De nieuwste commit en wat er zou veranderen |
| `POST /v1/plugins/{id}/update` | Bijwerken naar een commit (`commit`, plus `secrets` voor nieuwe) |
| `DELETE /v1/plugins/{id}` | Verwijderen |

## Limieten

- Maximaal 400 bestanden en 10 MB per plug-in. Symlinks worden weggelaten.
- Maximaal 100 kaarten, 64 KB per stuk, 60 componenten in één kaart.
- Openbare GitHub-repositories, of privérepositories als de werkruimte een `GITHUB_TOKEN`-geheim heeft dat is toegestaan voor `api.github.com`.
- Plug-ins worden per bot geïnstalleerd, niet voor een hele werkruimte (een [pakket](./packs.md) kan meerdere bots tegelijk instellen).
- `stdio`-servers draaien op de computer van de bot, of via de desktopapp op de eigen computer van de installerende persoon (zie [Op de eigen computer van een persoon](#on-a-person-s-own-computer)). Twee bots met dezelfde plug-in op één computer delen de map ervan, dus de laatst geïnstalleerde of bijgewerkte versie is degene die er staat.

## Gerelateerd

- [Pakketten](./packs.md): plug-ins die bots, routines, apps en stijlen meebrengen
- [Skills](/guide/skills)
- [Gehoste MCP](/guide/mcp)
- [Computers](/guide/computers): de omgeving waarin `stdio`-servers draaien
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Koppelingen](/guide/connections)
