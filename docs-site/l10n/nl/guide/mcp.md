# AI-apps koppelen aan Casama (MCP)

Casama is een MCP-server, dus AI-apps zoals Claude, ChatGPT, Gemini CLI, Cursor en andere MCP-clients kunnen je bots opsommen, ze taken geven en de resultaten lezen. Gebruik het als je in een andere AI-app werkt en wilt dat een Casama-bot, met zijn eigen computer, geheugen en tools, een deel van het werk doet.

Je kunt op twee manieren koppelen:

| | Gehost, via URL | Lokaal, via stdio |
| --- | --- | --- |
| Adres | `https://<your Casama API>/mcp` (Streamable HTTP) | Het commando `casama-mcp` uit `@casama/mcp` |
| Het best voor | Apps die alleen een URL accepteren: web- en mobiele AI-apps, eigen connectors | Codetools voor op de desktop |
| Inloggen | OAuth, of een API-sleutel van de werkruimte | Je sessie van `casama login`, of `CASAMA_TOKEN` |
| Bereik | Eén werkruimte | Elke werkruimte waar je bij hoort |

Beide geven dezelfde tools, en de goedkeuringen, actieregels en budgetten van je bots gelden in beide gevallen.

Bouw je iets op Casama? Met de [docs-tools](#docs-tools-for-building-on-casama) kan een coding agent deze documentatie en de API-referentie doorzoeken, zonder in te loggen.

Deze pagina gaat over AI-apps die Casama gebruiken. Wil je dat je bots andere MCP-servers als tools gebruiken, zie dan [Koppelingen](/guide/connections).

<ReelEmbed id="i1" />

## Je adres vinden

1. Open **Instellingen → Werkruimte-instellingen** en open **Geavanceerd**.
2. Kopieer onder **AI-apps koppelen** het adres.

Het is het adres van je API gevolgd door `/mcp`, bijvoorbeeld `https://api.example.com/mcp`. Wie zelf host, kan het getoonde adres instellen met `PUBLIC_API_URL`; anders gebruikt Casama het adres waarop het verzoek binnenkwam.

## Casama toevoegen aan je AI-app

Op Casama Cloud is het adres `https://api.casama.ai/mcp`. Gebruik op je eigen server [je adres](#find-your-address). Elke app hieronder logt in met OAuth: je kiest de werkruimte en tikt in Casama op **Toestaan**, zoals bij [Gehost met OAuth](#hosted-with-oauth-recommended).

| App | Waar je het toevoegt |
| --- | --- |
| Claude (claude.ai en de desktopapp) | **Instellingen → Connectors → Eigen connector toevoegen**. Geef hem een naam (Casama) en het adres, en kies dan **Verbinden**. |
| ChatGPT | Zet de ontwikkelaarsmodus aan onder **Instellingen → Apps → Geavanceerde instellingen** en maak dan een app met het adres en OAuth-login. |
| Gemini (de Gemini-app) | Zet **Ontwikkelaarsmodus** aan in de instellingen van de Gemini-app en voeg dan een externe MCP-server toe met het adres. Zie [Casama gebruiken in Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, of `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Daarna `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, en daarna `/mcp` om in te loggen. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Voeg het adres toe onder `mcpServers` in `~/.cursor/mcp.json` als `"url"`. |

Menunamen veranderen als deze apps worden bijgewerkt; zoek naar “connectors”, “apps” of “MCP-servers”. Apps die niet met OAuth kunnen inloggen, kunnen een [API-sleutel](#hosted-with-an-api-key) gebruiken.

Probeer het met een verzoek als:

- “Laat mijn Casama-bots zien.”
- “Vraag mijn onderzoeksbot om drie CRM’s te vergelijken voor een bakkerij met vijf mensen en geef me een tabel.”
- “Hebben mijn Casama-bots stappen die op mijn goedkeuring wachten?”

## Gehost met OAuth (aanbevolen)

1. Voeg in je AI-app een eigen connector of externe MCP-server toe en geef het adres:

   ```text
   https://api.example.com/mcp
   ```

2. De app vindt de login van Casama zelf, registreert zich en opent Casama in je browser.
3. Kies op het scherm dat zegt dat de app Casama wil gebruiken de **Werkruimte** en tik op **Toestaan** (of **Weigeren**).
4. Als je **Klaar. Je kunt teruggaan naar de AI-app.** ziet, ga je terug naar de app.

De app handelt als jij, alleen in die ene werkruimte. Het toegangstoken is een uur geldig. De app vernieuwt het met een vernieuwingstoken dat 60 dagen geldig is en bij elk gebruik wordt vervangen. Koppelingen worden vastgelegd in het auditlogboek van de werkruimte.

## Gehost met een API-sleutel

Gebruik een sleutel voor apps die geen OAuth ondersteunen, of voor scripts. Eigenaren en beheerders maken sleutels.

1. Open **Instellingen → Werkruimte-instellingen → Geavanceerd → AI-apps koppelen**.
2. Tik op **Nieuwe API-sleutel**, vul een **Naam** in en tik op **Aanmaken**.
3. Kopieer de sleutel (hij begint met `ksk_`). Hij wordt niet opnieuw getoond.

De sleutel handelt als de persoon die hem maakte, alleen in die werkruimte. Trek hem daar op elk moment in. Een sleutel of OAuth-koppeling werkt ook niet meer als die persoon de werkruimte verlaat.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Elke client die Streamable HTTP met eigen headers ondersteunt, werkt op dezelfde manier.

## Lokaal via stdio

De lokale server draait op je machine en gebruikt dezelfde login als de Casama CLI. `@casama/mcp` staat ook in het officiële MCP Registry als `ai.casama/casama`, zodat tools die het register doorbladeren het daar kunnen toevoegen.

1. Log in met de CLI:

   ```sh
   casama login
   ```

2. Voeg de server toe aan je tool. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Elke tool die een JSON-configuratie accepteert:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Omgevingsvariabele | Wat het doet |
| --- | --- |
| `CASAMA_API_URL` | Je Casama-API. Standaard: het adres uit `casama config`, anders `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Een toegangstoken dat je gebruikt in plaats van de opgeslagen sessie van de CLI |
| `CASAMA_CONFIG_DIR` | Waar de opgeslagen sessie en configuratie van de CLI staan |
| `CASAMA_DOCS_URL` | Waar de docs-tools de documentatie lezen. Standaard: `https://docs.casama.ai` |

Bij een CLI-sessie vernieuwt de server je login waar nodig. Zie [CLI](/develop/cli).

## Tools

**Leest** betekent dat de tool alleen leest. **Wijzigt** betekent dat hij iets in Casama kan veranderen, en **Handelt** betekent dat hij tot acties buiten Casama kan leiden. Elke tool vertelt de AI-app welke van de drie hij is, zodat apps je kunnen vragen voordat ze er een aanroepen die wijzigt of handelt.

| Tool | Soort | Wat het doet |
| --- | --- | --- |
| `list_workspaces` | Leest | Werkruimtes waar je bij hoort, met je rol |
| `list_bots` | Leest | Bots in een werkruimte, met hun status. Accepteert optioneel de slug, naam of id van een werkruimte. |
| `ask_bot` | Handelt | Stuurt een bericht naar een bot (op naam of id) en wacht tot de uitvoering klaar is, mislukt of goedkeuring nodig heeft. Geeft het antwoord terug, de gebruikte tools, de kosten en de id’s van het gesprek en de uitvoering. Geef `conversation_id` mee om een gesprek voort te zetten, en `wait_seconds` (5–120) om minder lang te wachten: een bot die dan nog bezig is, antwoordt “nog bezig” met de id van de uitvoering, en je krijgt een melding als hij klaar is. De bot kan zijn computer en gekoppelde apps gebruiken; riskante stappen wachten op goedkeuring. |
| `get_run` | Leest | De status en kosten van een uitvoering, en de recente gebeurtenissen: aanroepen van tools, uitvoer en fouten |
| `react_to_message` | Wijzigt | Reageert met één emoji op een bericht, of neemt je reactie terug (`remove`). Zonder `message_id` reageert het op het laatste antwoord van de bot in het gesprek. Een 👍 of 👎 laat de bot weten of het antwoord werkte. |
| `what_needs_me` | Leest | Wat er op je wacht: goedkeuringen, overnames en suggesties, elk met een link die het in Casama opent |
| `list_approvals` | Leest | Acties die in een werkruimte op goedkeuring wachten |
| `decide_approval` | Handelt | Keurt een openstaande actie goed of wijst hem af. De bot gaat meteen verder, of slaat de stap over. Gemini beslist nooit: die krijgt in plaats daarvan de link naar de goedkeuring ([waarom](#use-casama-in-gemini)). |
| `list_routines` | Leest | De routines van je bots, met hun schema en volgende uitvoering. Accepteert optioneel een bot. |
| `run_routine` | Handelt | Start een routine nu, op naam of id. Geef `request_id` mee zodat een nieuwe poging binnen een minuut hem niet twee keer start. Het resultaat komt in Casama aan, zoals bij een geplande uitvoering. |
| `list_sites` | Leest | Pagina’s die op het web zijn gepubliceerd op hun eigen adres, met hun hosts en statussen |
| `list_domains`, `get_domain` | Leest | Gekoppelde en gekochte domeinen: de site die elk toont, de status, de toe te voegen DNS-records en wat DNS nu laat zien |
| `check_domain` | Wijzigt | Controleert nu de DNS en het certificaat van een domein (beheerders) |
| `connect_domain` | Wijzigt | Koppelt een domein van de werkruimte, optioneel aan een gepubliceerde site; geeft de toe te voegen records terug (beheerders) |
| `search_domains` | Leest | Namen met beschikbaarheid en prijzen. Alleen een persoon kan er een kopen, in de app. |
| `list_packs` | Leest | Pakketten die in de werkruimte zijn geïnstalleerd |
| `preview_pack` | Leest | Wat een pakket van GitHub of uit de plug-inmap zou toevoegen, en de commit om te installeren |
| `install_pack` | Wijzigt | Installeert een pakket op de bekeken commit. Geheimen voeg je in de app toe, nooit via MCP. |

Beide servers hebben ook de [docs-tools](#docs-tools-for-building-on-casama), en de lokale heeft `check_plugin` en `gallery_search`.

`ask_bot` wacht tot 10 minuten tenzij je `wait_seconds` meegeeft. Heeft de bot goedkeuring nodig, dan zegt het resultaat `waiting_approval`; keur het goed in de Casama-app, of met `decide_approval` als je werkruimte dat toestaat.

## Docs-tools om op Casama te bouwen

Voor wie op Casama bouwt, en hun coding agents, is er een server met alleen documentatie op `https://api.casama.ai/mcp/docs`. Hij heeft geen login nodig en kan geen account zien. Een zelf gehoste server heeft er ook een, op `/mcp/docs`, die de documentatie leest die met die server wordt meegeleverd.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Tool | Wat het doet |
| --- | --- |
| `search_docs` | Doorzoekt deze documentatie op trefwoord en geeft de best passende onderdelen terug, met hun adres |
| `read_doc` | Eén pagina als markdown, op pad (`/develop/plugins`) of adres. Geef `section` mee voor één onderdeel. |
| `list_doc_pages` | Elke pagina, met titel en adres |
| `get_api_operation` | Zoekt in de [HTTP-API](/develop/api) op operationId (`sendMessage`), `METHOD /path` of trefwoorden, en toont de parameters, de request body en de responses als types |
| `check_plugin` | Alleen op de lokale server: controleert een [plug-in](/develop/plugins)map zoals Casama dat bij het installeren doet |
| `gallery_search` | Alleen op de lokale server: zoekt in de [galerij](https://gallery.casama.ai) naar kant-en-klare skills, apps, routines, bots, plug-ins, startersets en looks, zodat een agent er een hergebruikt voordat hij iets bouwt |

De lokale server heeft deze tools ook. Om alleen die te draaien, zonder login:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Zie [Bouwen met AI-agents](/develop/agents) voor de andere manieren waarop agents Casama kunnen leren kennen.

## Goedkeuringen vanuit AI-apps toestaan

Standaard kunnen gekoppelde apps de acties van je bots niet goedkeuren of afwijzen, zodat een bot een riskante stap niet kan laten goedkeuren door de app die erom vroeg.

Om dat te veranderen, opent een eigenaar of beheerder **Instellingen → Werkruimte-instellingen → Geavanceerd → AI-apps koppelen** en zet **Goedkeuringen vanuit AI-apps toestaan** aan.

| Koppeling | Kan `decide_approval` gebruiken |
| --- | --- |
| OAuth of API-sleutel | Alleen als **Goedkeuringen vanuit AI-apps toestaan** aan staat |
| Lokaal via stdio met je eigen login | Ja, zoals de app |
| Gemini (de Gekoppelde apps-login van Google) | Nooit. Die krijgt een link naar de goedkeuring in Casama |

In beide gevallen stopt een stap met een hoog risico nog steeds en wacht op een beslissing. Zie [Autonomie, goedkeuringen en actieregels](/guide/autonomy).

## Casama gebruiken in Gemini

Gemini logt met OAuth in bij Casama, zoals de apps hierboven. De login van Google komt terug via zijn eigen adressen voor gekoppelde apps (`oauth-redirect.googleusercontent.com`), en Casama toont Gemini als bekende app op het scherm **Toestaan**. Nu kun je Casama zelf toevoegen met de **Ontwikkelaarsmodus** van de Gemini-app:

1. Zet de ontwikkelaarsmodus aan in de instellingen van de Gemini-app.
2. Voeg een externe MCP-server toe met het adres `https://api.casama.ai/mcp` (of [je eigen](#find-your-address)).
3. Log in bij Casama als Gemini erom vraagt, kies de werkruimte en tik op **Toestaan**.

Vraag dan bijvoorbeeld:

- “@Casama vraag Research wat er nog op de lanceringslijst staat”
- “@Casama wat wacht er op mij?”
- “Voer mijn ochtendbriefing uit in Casama”

Goedkeuringen blijven in Casama. Gemini kan laten zien wat er op je wacht, maar `decide_approval` beslist nooit voor Gemini, ook niet als [Goedkeuringen vanuit AI-apps toestaan](#allow-approvals-from-ai-apps) aan staat: het antwoordt met een link die de goedkeuring in Casama opent, waar jij hem bekijkt. Gemini ontkoppel je zoals elke andere app, onder [gekoppelde apps](#see-and-disconnect-connected-apps).

## Wat een gekoppelde app kan zien

Een gekoppelde app handelt als jij, in één werkruimte, en alleen via de [tools](#tools) hierboven. Hij volgt dezelfde regels als de Casama-app, dus hij bereikt alleen wat jij daar kunt bereiken. Geen enkele tool leest de geheimen van je koppelingen, koopt iets of wijzigt de facturering, en `decide_approval` wordt geweigerd tenzij een eigenaar of beheerder het [toestaat](#allow-approvals-from-ai-apps). Wat de app doet met wat hij leest, valt onder het eigen privacybeleid van die app. Zie [Privacy en beveiliging](/guide/privacy) en [casama.ai/privacy](https://casama.ai/privacy).

## Gekoppelde apps bekijken en ontkoppelen

Open **Instellingen → Werkruimte-instellingen**, open **Geavanceerd** en zoek **Gekoppelde AI-apps**. Daar staat elke app die je via inloggen hebt gekoppeld, met wanneer hij het laatst is gebruikt. Eigenaren en beheerders zien de gekoppelde apps van iedereen in de werkruimte, met wie ze heeft gekoppeld.

Tik naast een app op **Ontkoppelen**. Hij verliest meteen de toegang tot de werkruimte: zijn volgende verzoek wordt geweigerd en hij kan zijn login niet vernieuwen. Om hem weer te gebruiken, koppel je hem opnieuw vanuit de app. Casama verwijderen binnen de app beëindigt ook de toegang.

Een API-sleutel werkt niet meer zodra hij is ingetrokken bij **AI-apps koppelen**, en als je de werkruimte verlaat, vervalt elke koppeling die je ermee hebt gemaakt. Vragen: [support@casama.ai](mailto:support@casama.ai).

## Beperkingen

- De lokale server heeft Node.js 20 of nieuwer nodig.
- OAuth-koppelingen en API-sleutels tellen niet als tweestapsverificatie. In een werkruimte die tweestapsverificatie voor beheerders vereist, krijgen ze alleen ledentoegang.
- Het onderdeel **AI-apps koppelen** wordt alleen aan eigenaren en beheerders getoond.
- OAuth-login accepteert alleen apps waarvan het redirect-adres `https` of `localhost` is.

## Mappen

Casama staat in het [officiële MCP Registry](https://registry.modelcontextprotocol.io/) als `ai.casama/casama`, en in mappen die daaruit lezen:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Gerelateerd

- [Koppelingen](/guide/connections)
- [Autonomie, goedkeuringen en actieregels](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Bouwen met AI-agents](/develop/agents)
- [Praten met externe agents (A2A)](/develop/a2a)
