# Bouwen met AI-agents

Bouw je op Casama met een coderingsagent zoals Claude Code, Codex of Cursor, geef hem dan dit mee, dan kan hij antwoorden vanuit de echte docs en API in plaats van te gokken. Elke optie is gratis en heeft geen Casama-account nodig.

| Wat | Geeft je agent | Instellen |
| --- | --- | --- |
| [Agentkit](#the-agent-kit) | Skills voor plug-ins, de API, A2A, bottemplates, de galerij en de Casama-repo, plus de docs-server | Eén opdracht in Claude Code |
| [Docs-server (MCP)](#the-docs-server) | Zoek in de docs, lees elke pagina, zoek elke API-operatie op | Eén URL |
| [Docs als markdown](#docs-as-markdown) | `llms.txt`, een markdownkopie van elke pagina, het OpenAPI-document | Niets |
| [De galerij](#check-the-gallery-first) | Kant-en-klare skills, apps, routines, bots, plug-ins en looks om te hergebruiken voordat je zelf bouwt | `gallery_search`, of gewone JSON |
| [Startprojecten](#starter-projects) | Een plug-in, skill, bot of routine om mee te beginnen, met een `AGENTS.md` | `casama init` |
| [Plug-incontrole](#check-a-plugin) | Dezelfde controles die Casama bij de installatie uitvoert | `npx @casama/plugin-check` |
| [TypeScript-client](/develop/typescript) | Getypeerde aanroepen voor elke API-route | `npm i @casama/client` |

## De agentkit

De agentkit is een set skills, één per taak, plus de docs-server. Een skill bevat de exacte formaten, limieten en stappen voor zijn taak, en de agent laadt hem alleen als de taak erom vraagt.

| Skill | Voor |
| --- | --- |
| `casama-overview` | Wat Casama is, de concepten, waar de docs staan en welke skill je daarna laadt |
| `casama-plugin` | Een [plug-in](/develop/plugins) schrijven, controleren en publiceren |
| `casama-api` | De [HTTP-API](/develop/api) aanroepen: inloggen, chatten met een bot, uitvoeringen volgen, goedkeuringen, [webhooks](/develop/webhooks), SDK's en de CLI |
| `casama-a2a` | Een bot publiceren via [A2A](/develop/a2a), of een externe agent aanroepen |
| `casama-bot-template` | [Bottemplates](/develop/bot-templates), en [routines en skills als bestanden](/develop/workspace-files) |
| `casama-gallery` | Apps, skills, starterbots, routine-ideeën, plug-ins en thema's toevoegen aan de [galerij](https://gallery.casama.ai) |
| `casama-sites` | Pagina's publiceren als [sites](/guide/sites-and-domains) op hun eigen adres, domeinen koppelen, DNS-records en statussen lezen |
| `casama-contribute` | Casama zelf aanpassen. Zie ook [Bijdragen aan Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor en andere tools:** kopieer de mappen in [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) naar de plek waar je tool skills leest (voor Codex `~/.codex/skills`) en voeg de docs-server hieronder toe.

**Een Casama-bot:** de kit is ook een Casama-plug-in. Plak in de instellingen van een bot, onder **Plug-ins**, `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## De docs-server

`https://api.casama.ai/mcp/docs` is een MCP-server (Streamable HTTP) met de docs-tools. Hij heeft geen login nodig en kan geen enkel account zien.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) en andere tools die JSON accepteren:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Tool | Wat het doet |
| --- | --- |
| `search_docs` | Zoekt op trefwoord in de docs en geeft de best passende secties terug |
| `read_doc` | Eén pagina als markdown, of één sectie ervan |
| `list_doc_pages` | Elke pagina, met titel en adres |
| `get_api_operation` | Zoekt API-operaties op operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) of trefwoorden en toont hun parameters, request body en responses als types |

De lokale server, `npx -y @casama/mcp`, heeft dezelfde tools plus `check_plugin` en `gallery_search`, en de tools waarmee je na het inloggen met je bots werkt. Met `--docs-only` draait hij zonder login. Zie [AI-apps koppelen](/guide/mcp#docs-tools-for-building-on-casama).

Een zelf gehoste server antwoordt ook op `/mcp/docs`, met de docs die erbij zijn meegeleverd.

## Docs als markdown

| Adres | Wat er staat |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Een index van elke pagina, met een samenvatting van één regel en een link naar de markdown ervan ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Elke pagina als markdown: voeg `.md` toe aan het adres, bijvoorbeeld [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Elke pagina in één bestand, ongeveer 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | De HTTP-API als OpenAPI 3.1. Je eigen server biedt zijn versie aan op `/openapi.json`. |

De knoppen bovenaan elke pagina doen hetzelfde met de hand: **Pagina kopiëren** kopieert de markdown, en **Openen in Claude** en **Openen in ChatGPT** starten een chat die hem leest.

## Kijk eerst in de galerij

Laat je agent, voordat hij een nieuwe skill, bot, routine, plug-in of look schrijft, in de [galerij](https://gallery.casama.ai) kijken: misschien heeft iemand het al gemaakt, en een item uit de galerij is gecontroleerd en klaar om toe te voegen.

- **MCP:** de tool `gallery_search` van `npx -y @casama/mcp` neemt gewone woorden en eventueel de soorten waarin je zoekt (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Hij geeft de beste treffers terug, met waar elk bij kan, wat het nodig heeft en de pagina ervan.
- **Terminal:** `casama gallery search "summarize unread email"`, of begin met een bot of plug-in via `casama init --from-gallery bot/<id>` (of `plugin/<id>`). Zie de [CLI](/develop/cli#the-gallery-gallery).
- **Gewone JSON**, zonder login:

| Bestand | Wat erin zit |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Thema's, kleurenschema's, achtergronden en skills |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Apps waaraan bots zich kunnen koppelen |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Starterbots |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Routine-ideeën |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Gecontroleerde plug-ins, elk vastgezet op een commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Startersets met items die bij elkaar horen |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Auteurs en hun items |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | De SHA-256 van elk bestand hierboven, ondertekend met Ed25519 in `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Hoeveel mensen elk item gebruiken, wat er trending is en hoe vaak de uitvoeringen ervan slagen, met sleutel `<type>/<id>`. Kleine aantallen zijn weggelaten. |

Elk item heeft een pagina op `https://gallery.casama.ai/i/<type>/<id>/` met een knop **Openen in Casama**. De itemformaten staan in [Catalogusformaat van de galerij](/develop/gallery-format).

Bots in Casama doen hetzelfde: als iemand om iets vraagt waarvoor een bot geen skill of app heeft, zoekt de bot in de galerij en biedt een treffer aan als kaart met een knop **Toevoegen**.

## Startprojecten

De [CLI](/develop/cli) schrijft een beginpunt dat de controles van Casama al doorstaat:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Elk daarvan bevat een `AGENTS.md` die je coderingsagent de regels van het formaat vertelt, hoe hij het werk controleert en waar de docs staan. `init` heeft geen login nodig en overschrijft nooit een bestand, tenzij je `--force` meegeeft.

De voorbeelden in de repository hebben er ook een: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) en [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Een plug-in controleren

```sh
npx @casama/plugin-check . --strict
```

Het voert dezelfde code uit als Casama bij het installeren van een plug-in, en stopt met code 1 als Casama hem zou weigeren (met `--strict` ook als er iets zou worden overgeslagen). Agents kunnen het na elke wijziging draaien en herstellen wat het meldt. Gebruik in CI de GitHub Action, zoals beschreven in [Plug-ins](/develop/plugins#check-your-plugin).

## Tips voor het werken met een agent

- Vraag hem eerst `casama-overview` te laden, of `llms.txt` te lezen, voordat hij iets plant.
- Laat hem in de galerij zoeken voordat hij een skill, bot, routine of plug-in bouwt.
- Laat hem voor API-werk elke operatie opzoeken met `get_api_operation` in plaats van request bodies uit het hoofd te schrijven. De API verandert tussen versies; het OpenAPI-document liegt niet.
- Wijs hem naar je eigen server: de lokale MCP-server leest `CASAMA_API_URL`, en `/openapi.json` op je server beschrijft precies wat daar draait.
- Zet bij plug-ins de plug-incontrole in de lus: schrijven, controleren, herstellen, daarna committen.

## Gerelateerd

- [HTTP-API](/develop/api)
- [Plug-ins](/develop/plugins)
- [AI-apps koppelen (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript-client](/develop/typescript)
