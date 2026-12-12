# Indeling van de galerijcatalogus

De [galerij](https://gallery.casama.ai) is een map met items waaraan iedereen kan bijdragen via een pull request naar [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Een controleprogramma maakt van de mappen een paar JSON-bestanden die Casama-servers, de app en de webgalerij lezen. Deze pagina beschrijft de mappen, elk `item.json`-veld, skilltests, startersets en de bestanden die de controle schrijft. Elke map met dezelfde indeling is een geldige catalogus, dus je kunt er zelf een draaien.

## Mappen

Elk item is een map met zijn id als naam (kleine letters, cijfers en streepjes):

| Soort | Map | Bestanden naast `item.json` | Licenties |
| --- | --- | --- | --- |
| Thema | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Kleurenschema | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Achtergrond | `wallpapers/<id>/` | `wallpaper.json`, de afbeelding ervan | CC0-1.0, CC-BY-4.0 |
| Skill | `skills/<id>/` | `SKILL.md`, alle bestanden die het gebruikt, optioneel `tests.json` | MIT, Apache-2.0 |
| App | `apps/<id>/` | `app.json`, optioneel `logo.svg` | CC0-1.0 |
| Starterbot | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 of CC-BY-4.0 |
| Routine-idee | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 of CC-BY-4.0 |
| Plug-in | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Starterset | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

De documenten voor elke soort (`theme.json`, `app.json`, `bot.json` en de rest) worden beschreven in de [README](https://github.com/stackwares/casama-gallery#readme) van de catalogus.

### Omslagafbeeldingen

Skills, starterbots, routine-ideeën, plug-ins en startersets kunnen een optioneel geschilderd omslag meekrijgen, `cover.webp`, naast `item.json`. Het moet een echte WebP-afbeelding zijn, vierkant, 256 tot 1024 px per zijde en maximaal 80 KB. Het omslag is alleen presentatie: het blijft buiten de `files`, `sha256` en `size` van het item, dus een omslag toevoegen of wijzigen verandert nooit de hash van het item en verschijnt niet als update. Als het er is, krijgt het indexrecord `cover` (bijvoorbeeld `"sets/founder-kit/cover.webp"`, relatief aan de catalogusroot), en geeft de server de app een absolute URL op het eigen adres van de catalogus. De app toont het op galerijkaarten en in zijn keuzelijsten.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Veld | Vorm | Regel |
| --- | --- | --- |
| `name` | string | 1 tot 60 tekens. |
| `author` | `{ name, url?, handle? }` | `name` tot 80 tekens, `url` https. `handle` (`[a-z0-9-]`, tot 39) groepeert de items van de auteur op één auteurspagina; zonder die worden items gegroepeerd op een slug van de naam. |
| `license` | string | Een van de licenties van de soort hierboven. |
| `tags` | string[] | Maximaal 8, elk `[a-z0-9-]` van maximaal 24 tekens. |
| `category`, `icon` | string | De cataloguscategorie van een skill (vereist voor skills) en de naam van een Lucide-pictogram. |
| `featured` | boolean | Wordt getoond als uitgelichte keuze. |
| `pick` | string | Maximaal 140 tekens: waarom het een keuze is. Alleen met `featured: true`. |
| `retired` | boolean | Verborgen in lijsten; mensen die het hebben toegevoegd, houden het. |
| `replaced_by` | `{ type, id }` | Voor een buiten gebruik gesteld item: wat je in plaats daarvan gebruikt. Moet bestaan. |
| `version` | integer | Begint bij 1. Verhoog het als het item zo verandert dat mensen moeten updaten. |
| `added` | `YYYY-MM-DD` | **Verplicht.** De dag waarop het in de galerij kwam. |
| `updated` | `YYYY-MM-DD` | Optioneel. Standaard de nieuwste changelogdatum, anders `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Nieuwste eerst, versies aflopend, de bovenste gelijk aan `version`. Verplicht zodra `version` hoger is dan 1. `note` tot 160 tekens. `breaking: true` zorgt ervoor dat de app vraagt voordat hij bijwerkt. |
| `examples` | string[] | 1 tot 3 prompts van maximaal 160 tekens die mensen kunnen proberen. Skills, apps en bots. |
| `access` | object | Waar het item bij kan. Skills, apps, routines, bots en plug-ins. Zie hieronder. |
| `needs` | `{ apps?, skills? }` | Wat een routine of bot eerst nodig heeft. Zie hieronder. |
| `inputs` | question[] | Maximaal 6 vragen die worden gesteld wanneer een routine of bot wordt toegevoegd. Zie hieronder. |
| `remix_of` | `{ type, id }` | Het galerij-item waarop het is gebaseerd. Moet bestaan. |
| `min_app`, `min_server` | `x.y.z` | Laagste app- of serverversie die het kan gebruiken. Oudere apps verbergen het; oudere servers laten het weg. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Wordt tussen deze dagen in de seizoensrij getoond. Mag over de jaarwisseling lopen (`12-01` tot `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` en `writes`: maximaal 8 gewone zinsdelen van hoogstens 40 tekens, geschreven voor de persoon die het toevoegt (“bestanden die je deelt”, “maakt en bewerkt Word-bestanden”).
- `runs_code` en `computer`: of het code uitvoert en de computer van de bot nodig heeft. Een skill die scripts meebrengt (`.py`, `.sh`, `.js` en vergelijkbare bestanden) krijgt altijd allebei, en `false` opgeven is een fout.
- `credits`: `none`, `low`, `medium` of `high`, een grove indicatie van wat een uitvoering kost.

Als een update `access` uitbreidt (een nieuwe leesactie of schrijfactie, of code waar die er eerst niet was), toont de app het verschil en vraagt hij om bevestiging voordat hij bijwerkt.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` zijn id's van galerij-apps of ingebouwde apps (`gmail`, `google_calendar`, `slack`, `github` en de rest). `skills` zijn id's van galerij-skills. Het item installeren installeert ook de skills, en begeleidt de persoon bij het koppelen van elke app.

### inputs

Vragen die worden gesteld wanneer een routine of bot wordt toegevoegd. Elk antwoord vult `{{key}}` in de `instructions_md` van een routine of de `persona` en `starters` van een bot.

| Veld | Regel |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, uniek. |
| `label` | 1 tot 60 tekens. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24-uurs) of `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Alleen `choice`: 2 tot 8 opties van maximaal 60 tekens. |
| `default` | Verplicht, 1 tot 120 tekens, passend bij het type. Het formulier begint ermee, en servers van vóór de invoervragen gebruiken het. |
| `help` | Optioneel, maximaal 120 tekens. |

Een `time`-invoer met de naam `time` kan ook het schema van een routine instellen:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Elke plaatsaanduiding heeft een invoer nodig, en elke invoer moet worden gebruikt. Antwoorden mogen geen `{` of `}` bevatten.

## Skilltests

Een skillmap kan `tests.json` bevatten met 1 tot 5 gevallen:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` is maximaal 500 tekens en `expect`, een rubric in gewone woorden, maximaal 300. Het bestand hoort bij de skill, net als elk ander. In de Casama-repo draait `node scripts/gallery-skill-tests.mts` elke prompt met de skill geladen en laat een model het antwoord controleren aan de hand van `expect` (daarvoor is `OPENROUTER_API_KEY` nodig; `GALLERY_TEST_MODEL` en `GALLERY_JUDGE_MODEL` kiezen de modellen). Het schrijft `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Een skill die in zijn huidige versie slaagde, krijgt `tested: { version, date }` in zijn record, wat de app toont als **Beoordeeld**.

## Startersets

`sets/<id>/set.json` bundelt items die mensen vaak samen toevoegen:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` tot 200 tekens, `icon` een Lucide-naam, en 2 tot 12 items van het type `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` of `plugin`. Elk moet in de galerij staan en mag niet buiten gebruik zijn gesteld. De `tags` van een set (in `item.json`) zijn ook de zoekwoorden voor onboarding: een set waarvan de tags woorden delen met wat iemand zegt te willen doen, wordt voorgesteld. Geef een set minstens drie tags.

## Lijsten

`lists/<id>.json` bevat inhoud die Casama leest in plaats van de ingebouwde kopie (D-372). Het is geen item: geen map of `item.json`, alleen een `name`, een `version`, een `updated`-datum en de velden van de lijst. Een lijst die niet gelezen kan worden, of een weggelaten veld, valt terug op de ingebouwde kopie, en galerijtekst verschijnt in de app alleen in het Engels.

| Bestand | Bevat |
| --- | --- |
| `search-words.json` | `words`: extra woorden waarop een galerijzoekopdracht ook matcht, `{ "email": ["mail", "inbox"] }`, maximaal 12 per sleutel. Gelezen door de app, de `gallery.search` van bots en de MCP-server. |
| `welcome.json` | `focus`: de keuzes van de welkomstchat met vaste id (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), elk met `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), maximaal 4 `starters` (bot-id's) en 4 `apps`. |
| `starters.json` | Starters voor het lege scherm: `library` (maximaal 9 van `id`, `label`, `prompt`, Lucide-`icon`, `hue`), `tasks` en `support` (maximaal 6 van `id`, `text`). |
| `app-curation.json` | Weergavevelden alleen voor ingebouwde apps: `apps` (`id`, optioneel `name`, `description`, `color`, `featured`), `order` en `starter_apps` (maximaal 8 id's voor een lege chat). Inloggen, scopes en serveradressen blijven in de code. |

De controle schrijft ze naar `lists.json` als records `{ type: "list", id, name, version, updated, document }`. Servers lezen `lists.json` alleen uit de hoofdgalerij, nooit uit een toegevoegde catalogus.

De 26 in Casama ingebouwde starterbots staan ook in `bots/` onder hun eigen id's, en de galerijkopie gaat voor op de ingebouwde.

## Pakketten

Een pakket staat in de lijst zoals elke plug-in: een `plugins/<id>/plugin.json`-item vastgezet op een gecontroleerde commit. Als de map op die commit een `com.casama/pack.json` heeft, toont de server het op de rij **Pakketten** met wat erin zit (afgeleid uit de map, per commit gecachet), en startersets verschijnen op dezelfde rij. Een mappakket installeren telt mee voor het gebruik en de beloningen van het plug-in-item. Zie [Pakketten](/develop/packs) voor het formaat.

## Bestanden die de controle schrijft

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Bestand | Bevat |
| --- | --- |
| `index.json` | Thema's, kleurenschema's, achtergronden en skills. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | De andere soorten, elk één bestand. |
| `lists.json` | De [lijsten](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | De prompts voor tussentijdse berichten en de installatie: `{ schema: 1, items: [{ id, version, text }] }` (zie [Prompts](#prompts)). |
| `prompts/versions.json` | De versie van elke prompt en de sha256 van de tekst ervan; een gewijzigde tekst krijgt de volgende versie. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` over elk bestand hierboven. `created` is de nieuwste `updated`-datum in de catalogus. |
| `manifest.sig` | In CI geschreven door `node sign.mjs`, nooit gecommit. |

`index.json` bevat alleen de vier oorspronkelijke typen, omdat apps en servers van vóór de andere soorten ze niet kunnen lezen; elke nieuwe soort krijgt een eigen bestand. Elk lijstbestand is `{ "schema": 1, "items": [...] }`, en elk record ziet er zo uit:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Velden verschijnen alleen als het item ze heeft: `category`, `icon`, `description`, `requires` (wat een stijl van de app nodig heeft), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` en `tested`. `document` is wat een kaart of installatie nodig heeft zonder nog een verzoek; voor een routine of bot met invoervragen zijn de standaardwaarden ingevuld, en `template` bewaart de velden met hun plaatsaanduidingen. `sha256` dekt elk bestand in de map (gesorteerd pad, lengte en bytes), en installaties controleren het.

## Coding agents

`coding-agents.json` is de lijst met [coding agents](/guide/coding-agents) die bots kunnen gebruiken. Casama schrijft hem; pull requests van buiten worden geweigerd, en de controle valideert hem maar herschrijft hem nooit. Een server leest hem alleen uit de hoofdgalerij, alleen als het ondertekende manifest hem dekt, en gebruikt anders zijn ingebouwde lijst. Een item dat de server niet kan lezen, of met een `min_server` die nieuwer is dan de server, wordt overgeslagen en het ingebouwde item met die id blijft behouden.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` heeft één sjabloon per plek in `where` (`my_computer`, `bot_computer`). De enige plaatsaanduidingen zijn `{task}`, `{folder}` en `{result_file}`, als hele woorden; de server zet hun waarden tussen aanhalingstekens. Elke opdracht in een sjabloon begint met `bin`; aanhalingstekens, `;`, `&&`, `||`, `|` en omleidingen zoals `2>&1` zijn toegestaan, terwijl `$`, backticks en andere plaatsaanduidingen dat niet zijn.
- `result`: `json_result`, `marker` (met `{result_file}`), `json_field:<name>`, `stream_json` of `tail`.
- Optioneel: `browser` (`claude` of `codex`, de vlaggen van de browsertools), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Andere agents dan Claude Code, Codex, Cursor, Pi en T3 Code hebben op elke computer één keer Toestaan nodig.

## Prompts

`prompts/<id>.md` bevat de tekst die bots volgen voor tussentijdse berichten en het installatiegesprek (D-374). Een server leest `prompts.json` elke 15 minuten uit zijn hoofdcatalogus, nooit uit een extra bron, en gebruikt de ingebouwde kopie voor elke prompt die ontbreekt of de controle niet doorstaat, zodat een beoordeelde pull request verandert wat elke bot doet zonder een deploy.

| Id | Gebruikt voor |
| --- | --- |
| `checkin.brief` | De ochtendbriefing. |
| `checkin.scan` | Scans voor tussentijdse berichten. |
| `checkin.setup_scan` | Toegevoegd aan de eerste scan na de installatie. |
| `checkin.reason.connection`, `checkin.reason.event` | Toegevoegd aan een scan die door een app-koppeling of een appwijziging is gestart. |
| `setup.guide` | Het installatiegesprek. |

De delen waarop code controleert staan niet in deze bestanden en kunnen dat ook niet: de openingsregel van de briefing (“Write my morning brief for today.”), die van de scan (“Check-in scan.”), de antwoorden “Quiet day” en `NOTHING_NEW` en het “You're all set.” van de installatiesamenvatting. De server voegt ze rond de tekst toe, en de controle weigert een bestand dat ze bevat. Teksten zijn 20 tot 8000 tekens.

`node check.mjs` geeft een gewijzigde prompt zijn volgende versie; `--check` faalt als `prompts.json` of `versions.json` verouderd is. Een pull request die een prompt wijzigt, draait de prompt-evals tegen een live model (`packages/evals/src/prompts.ts`, de `prompts`-job in `.github/workflows/evals.yml`): een rustige briefing begint nog steeds met “Quiet day”, een lege scan antwoordt nog steeds `NOTHING_NEW` en het installatiegesprek opent nog steeds met een kaart. Ze draaien ook elke nacht. Met de hand:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Ondertekenen

Een Casama-server controleert `manifest.sig`, een base64 Ed25519-handtekening over de exacte bytes van `manifest.json`, met de openbare sleutel van de catalogus, en controleert daarna elk JSON-bestand dat hij leest aan de hand van de hashes in het manifest. Zo onderteken je je eigen catalogus:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` is een PKCS8-PEM of een base64 ruwe seed van 32 bytes; de openbare sleutel is de base64 ruwe 32 bytes. Bewaar de privésleutel in de geheimen van je CI, nooit in de repository.

## Gerelateerd

- [Indeling van botsjablonen](/develop/bot-templates)
- [Plug-ins](/develop/plugins)
- [Bouwen met AI-agents](/develop/agents): de skill `casama-gallery` voegt items voor je toe
