# Agent-to-agent (A2A)

[A2A](https://a2a-protocol.org) is een open protocol waarmee AI-agents elkaar taken geven. Casama spreekt het in beide richtingen:

- **Publiceer een bot** zodat externe agents (de assistent van een ander bedrijf, je eigen agentframework, een script) hem taken kunnen geven.
- **Roep externe agents aan** vanuit een bot, als een tool die hij net als elke andere gebruikt.

Casama implementeert A2A versie 1.0 via de JSON-RPC-binding: agentkaarten op `/.well-known/agent-card.json`, de methoden `SendMessage`, `GetTask`, `CancelTask` en `ListTasks`, en tekstberichten. Streaming en pushmeldingen worden nog niet aangeboden; de agentkaart vermeldt dat.

## Een bot publiceren

Publiceren staat uit totdat je het aanzet, in twee stappen:

1. **Zet A2A aan voor de werkruimte.** Een eigenaar of beheerder zet **Agent-to-agent (A2A)** aan in de werkruimte-instellingen, of stelt `a2a_enabled` in met `PATCH /v1/orgs/{id}/settings`. Als je het later uitzet, worden alle bots ongepubliceerd.
2. **Publiceer de bot.** Wie de bot beheert, zet **Publiceren als A2A-agent** aan in de instellingen ervan, of roept de API aan:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Publiceren terwijl de schakelaar van de werkruimte uit staat, geeft 409 `a2a_off` terug. `GET /v1/bots/{id}/a2a` leest dezelfde status. Publiceren en publicatie intrekken worden vastgelegd in het auditlogboek.

### Een API-sleutel voor de werkruimte maken

Aanroepers authenticeren met een **API-sleutel voor de werkruimte**, dezelfde `ksk_...`-sleutels die het [gehoste MCP-endpoint](/guide/mcp) gebruikt. Een eigenaar of beheerder maakt er een in de werkruimte-instellingen onder **AI-apps koppelen**, of met de API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

De `key` in het antwoord wordt maar één keer getoond. Trek een sleutel in met `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Een sleutel **handelt als de persoon die hem heeft gemaakt**, alleen in die werkruimte. Een taak die ermee wordt verstuurd, draait dus als een bericht van die persoon: met de gebruikelijke goedkeuringen, budgetten en actieregels van de bot, vastgelegd in het auditlogboek, en alleen op bots die die persoon kan gebruiken. Een sleutel werkt niet meer zodra zijn persoon de werkruimte verlaat.

::: tip
Maak sleutels aan vanuit een account waarvan de toegang past bij wat de aanroeper mag bereiken, en geef elke aanroeper een eigen sleutel, zodat je er één kunt intrekken zonder de andere te breken.
:::

### De agentkaart

De kaart van een gepubliceerde bot is openbaar (er staat niets geheims op), dus elke A2A-client kan hem ontdekken:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

De beschrijving is het begin van de instructies van de bot (maximaal 500 tekens), dus schrijf de eerste regels van zijn instructies met externe lezers in gedachten. Een bot die niet is gepubliceerd, antwoordt met 404.

## Een bot een taak sturen

Elke aanroep is een JSON-RPC 2.0-`POST` naar `/a2a/{bot id}` met de sleutel als bearer-token. De header `A2A-Version` is optioneel; als je hem meestuurt, moet hij `1` of `1.x` zijn.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- Het bericht heeft `role: "ROLE_USER"` nodig en minstens één onderdeel met `text`. Tekstonderdelen worden samengevoegd; andere soorten onderdelen worden genegeerd.
- De taak wordt een uitvoering in een gesprek met de bot, aangemaakt door de persoon van de sleutel, en verschijnt dus in de app zoals elke andere chat.
- **Standaard wachten.** De aanroep wacht maximaal 55 seconden tot de bot klaar is of een goedkeuring nodig heeft. Is hij dan nog bezig, dan krijg je de taak in zijn huidige status terug; vraag `GetTask` periodiek op. Geef `"configuration": {"returnImmediately": true}` mee in `params` om de taak meteen terug te krijgen.
- **Vervolgvragen.** Stuur de `contextId` van een taak (moet een UUID zijn) mee in je volgende bericht om hetzelfde gesprek voort te zetten, zodat de bot onthoudt wat je hebt besproken. Of stuur een `taskId` mee om het gesprek van die taak voort te zetten.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Het resultaat is de taak. Het antwoord komt als artifact met de naam `answer` en als laatste statusbericht, zodra de status `TASK_STATE_COMPLETED` is.

| Status van de Casama-uitvoering | Taakstatus |
| --- | --- |
| In de wachtrij | `TASK_STATE_SUBMITTED` |
| Bezig, wacht op goedkeuring, wacht tot iemand het overneemt | `TASK_STATE_WORKING` |
| Voltooid | `TASK_STATE_COMPLETED` |
| Mislukt | `TASK_STATE_FAILED` |
| Geannuleerd | `TASK_STATE_CANCELED` |

Terwijl de bot wacht tot zijn eigenaar een stap goedkeurt, blijft de status `TASK_STATE_WORKING` met het statusbericht “Waiting for the bot's owner to approve a step.” Goedkeuringen gebeuren in Casama, niet via A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Annuleert de uitvoering en geeft de taak terug als `TASK_STATE_CANCELED`. Een taak die al klaar is, antwoordt met de fout `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Geeft `{"tasks": [...], "nextPageToken": ""}` terug: de taken die de persoon van je sleutel naar deze bot heeft gestuurd, de nieuwste eerst, eventueel alleen die in één `contextId`. `pageSize` is 1 tot 100 (standaard 50). Er zijn geen verdere pagina's.

### Fouten

Fouten komen terug als JSON-RPC-fouten:

| Code | HTTP-status | Betekenis |
| --- | --- | --- |
| `-32600` | 404 | Geen gepubliceerde bot met die ID |
| `-32600` | 401 | Ontbrekende, ingetrokken of verkeerde sleutel, of een sleutel uit een andere werkruimte |
| `-32600` | 403 | De persoon van de sleutel kan deze bot niet gebruiken |
| `-32600` | 200 | Geen geldig JSON-RPC-verzoek |
| `-32700` | 200 | De body is geen JSON |
| `-32601` | 200 | Onbekende methode |
| `-32602` | 200 | Ongeldige parameters, zoals een bericht zonder `ROLE_USER` of tekst |
| `-32001` | 200 | Taak niet gevonden (of niet van jou) |
| `-32002` | 200 | De taak is al klaar en kan niet meer worden geannuleerd |
| `-32009` | 200 | Niet-ondersteunde `A2A-Version` |
| `-32603` | 200 | Er is iets misgegaan op de server |

## Externe agents aanroepen vanuit een bot

Elke agent die een A2A 1.0-agentkaart met een JSON-RPC-interface publiceert, kan een tool voor je bots worden, ook bots op een andere Casama-server.

**In de app:** voeg een koppeling van het soort **AI-agent (A2A)** toe, voer het adres van de agent in of de URL van zijn agentkaart, en zijn toegangstoken als hij er een nodig heeft. Koppel de koppeling daarna aan de bots die hem moeten gebruiken.

**Met de API:** maak een integratie met `kind: "a2a"` en koppel die aan een bot:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Veld | Betekenis |
| --- | --- |
| `name` | Kleine letters, cijfers en `_`, beginnend met een letter, maximaal 40 tekens |
| `config.url` | Het adres van de agent (Casama voegt `/.well-known/agent-card.json` toe) of de volledige URL van zijn agentkaart (eindigend op `.json`) |
| `secret` | Optioneel. Verstuurd als `Authorization: Bearer <secret>`. Opgeslagen in de kluis en nooit teruggegeven. |

Alleen eigenaren en beheerders voegen integraties toe. Casama leest de agentkaart meteen om de koppeling te controleren.

### Wat de bot krijgt

Eén tool, `a2a.<name>.send`, beschreven op basis van de beschrijving en skills op de agentkaart, met deze invoer:

| Invoer | Betekenis |
| --- | --- |
| `task` | Wat er moet gebeuren, met alles wat de agent nodig heeft (verplicht) |
| `context_id` | Een eerder gesprek met deze agent voortzetten |
| `task_id` | Een taak beantwoorden die om meer invoer vroeg |

De tool verstuurt de taak en controleert dan elke 1,5 seconde totdat de agent klaar is, invoer nodig heeft of er 10 minuten voorbij zijn. Hij geeft het antwoord van de agent terug (zijn artifacts, of zijn laatste statusbericht) en de `context_id` voor vervolgvragen, en meldt wanneer de agent meer invoer nodig heeft, is mislukt of heeft geweigerd.

De tool heeft een **gemiddeld risico**, dus bij de standaardautonomie kan de bot eerst vragen voordat hij hem gebruikt, bijvoorbeeld nadat hij onbetrouwbare inhoud heeft gelezen. Je kunt het risico aanpassen zoals bij de tool van elke koppeling. Zie [Autonomie en goedkeuringen](/guide/autonomy).

### Twee Casama-servers koppelen

Zo laat je een bot op de ene server een bot op een andere gebruiken:

1. Publiceer op de andere server de bot en maak een API-sleutel voor de werkruimte.
2. Voeg op de jouwe een A2A-koppeling toe met het adres van de gepubliceerde bot (`https://other.example.com/a2a/<bot id>`) en de sleutel als toegangstoken.

Voor twee mensen die elkaar vertrouwen zijn [gekoppelde bots](/guide/bots-together#linked-bots) eenvoudiger: elke kant nodigt uit of accepteert in de app, zonder publiceren of sleutels. Een koppeling spreekt onderliggend ook A2A, met een eigen token per koppeling in plaats van een API-sleutel voor de werkruimte, dus een gekoppelde bot antwoordt op hetzelfde adres `/a2a/{bot id}`, of hij nu gepubliceerd is of niet.

## Limieten

| Wat | Limiet |
| --- | --- |
| Wachttijd van `SendMessage` | 55 seconden, daarna `GetTask` opvragen |
| Paginagrootte van `ListTasks` | 100 (standaard 50) |
| Beschrijving op de kaart | 500 tekens |
| Wachttijd van de tool voor externe agents | 10 minuten |
| Toolbeschrijving van een kaart | 1.024 tekens |
| Berichtonderdelen | Alleen tekst, in en uit |

## Gerelateerd

- [Gehoste MCP](/guide/mcp): de andere manier om bots van buitenaf te gebruiken, met dezelfde sleutels
- [Koppelingen](/guide/connections): koppelingen toevoegen en aan bots koppelen
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Bots die samenwerken](/guide/bots-together)
- [HTTP-API](/develop/api)
