---
description: "Wat Casama is: open-source AI-collega's (bots) met een eigen Linux-computer in een sandbox, geheugen en schema's, die vragen voordat ze iets riskants doen."
---

# Wat is Casama

Casama geeft je AI-collega's, bots genoemd, die doorwerken nadat je de chat hebt gesloten. Elke bot heeft eigen instructies, geheugen, skills en een Linux-computer in een sandbox. De bot kan onderzoeken, schrijven, programmeren, browsen en taken volgens een schema uitvoeren, en vraagt eerst voordat die iets riskants doet. Gebruik Casama op Casama Cloud, of draai het op je eigen computer of server met je eigen modelsleutels, en bereik je bots vanuit apps op elk platform, de terminal, chatapps of je AI-codeertools.

Deze pagina legt de belangrijkste ideeën uit. Om het uit te proberen ga je naar de [Snel aan de slag](/quick-start), of bekijk je de [volledige doorzoekbare functiegids](https://casama.ai/features).

<FilmEmbed />

## De belangrijkste ideeën

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Werkruimtes

Een **werkruimte** bevat je bots, chats, koppelingen en modelsleutels. Je kunt bij meerdere horen, zoals een persoonlijke en een voor je team. Iedereen in een werkruimte heeft een rol (eigenaar, beheerder of lid) die bepaalt wat die persoon kan wijzigen. Zie [Werkruimtes en teams](/guide/workspaces).

### Bots

Een **bot** is een collega met:

- **Instructies**: wie de bot is en hoe die werkt, door jou geschreven, gestart vanuit een persoonlijkheid, of voorgesteld door de bot zelf in een kort kennismakingsgesprek.
- **Een model**: elk model waarvoor je een sleutel hebt (ook een lokaal model of een ChatGPT-abonnement), met terugvalopties als er een niet beschikbaar is. Op Casama Cloud kiest Casama het model.
- **Geheugen**: feiten en voorkeuren die de bot opslaat tijdens het werk en in latere chats weer ophaalt.
- **Skills**: herbruikbare instructies voor taken die de bot vaak doet, geladen als ze relevant zijn.
- **Een computer**: een eigen machine in een sandbox voor bestanden, code en het web.
- **Limieten**: een autonomieniveau, budgetten en de tools die de bot mag gebruiken.

Zie [Bots en modellen](/guide/bots).

### Chats en uitvoeringen

Je praat met een bot in een **chat**. Elke bot heeft één hoofdgesprek met jou, **Algemeen**, waar snelle vragen, ochtendbriefings, routineresultaten en suggesties van de bot terechtkomen. Grotere klussen krijgen een eigen **onderwerp**, dat een resultaat van één regel terugzet in Algemeen als het klaar is. Zie [Chatten met een bot](/guide/chat).

Elke keer dat een bot ergens aan werkt, vanuit een bericht, een schema of een webhook, start er een **uitvoering**. Een uitvoering is een reeks stappen: het model denkt na, roept tools aan, leest de resultaten en antwoordt. Elke stap wordt vastgelegd in de tijdlijn van de uitvoering, zodat je kunt zien wat de bot deed, wat het kostte en waarom. Uitvoeringen overleven herstarts: stopt de server midden in een uitvoering, dan gaat die verder vanaf de laatst voltooide stap.

### Tools en risico

Bots handelen via **tools**: shellopdrachten, bestanden, de browser, geheugen, appkoppelingen, MCP-servers en meer. Elke tool heeft een risiconiveau (laag, gemiddeld of hoog). De instelling **autonomie** van de bot bepaalt welke acties de bot zelf doet en welke wachten op je **goedkeuring**. Goedkeuringen bereiken je in de app, met een pushmelding, en in Telegram en Slack als knoppen in de chat. Zie [Autonomie en goedkeuringen](/guide/autonomy).

### Computers

Elke bot werkt op een **computer**: een geïsoleerde Linux-machine met een shell, bestanden en een browser, en optioneel een volledig bureaublad. Computers gaan slapen als ze niets doen en worden wakker met alles intact. Je kunt live meekijken, de computer overnemen en een herstelpunt terugzetten dat vóór een destructieve opdracht is gemaakt. Bots kunnen ook browsen in de Casama-app op je telefoon, Mac of Linux-computer terwijl je meekijkt, of werken op je eigen machine via de desktopapp. Zie [Computers](/guide/computers), [Ingebouwde browser](/guide/in-app-browser) en [Je eigen computer](/guide/companion).

### Routines en tussentijdse berichten

Een **routine** start een uitvoering zonder jou: volgens een schema, als er een webhook binnenkomt, vóór of na een vergadering, als er een bericht binnenkomt, of als je telefoon meldt dat je ergens bent aangekomen. Een routine kan stoppen op een datum of na een aantal uitvoeringen.

**Tussentijdse berichten** laten een bot als eerste contact opnemen. De bot stuurt een ochtendbriefing, kijkt overdag door je gekoppelde mail en agenda en biedt aan wat die kan doen als suggesties met de knoppen **Doen** en **Niet nu**. Je eerste bot heeft ze aan, en niet-urgente meldingen wachten stille uren af (standaard 22:00 tot 07:00). Zie [Routines en triggers](/guide/routines) en [Meldingen en aandacht](/guide/attention).

### De Bibliotheek en projecten

Alles wat een bot je overhandigt, zoals sites en games, rapporten, documenten, afbeeldingen, video's en geluiden, wordt bewaard in de **Bibliotheek**, met versies, zoeken en deellinks. Een **project** houdt één stuk werk bij elkaar: de chat, het plan, de to-do's en wat ervoor is gemaakt. Een site in de Bibliotheek kan op het web op een eigen adres, op het sitesdomein van Casama of je eigen domein. Zie [De Bibliotheek](/guide/library), [Projecten en tickets](/guide/projects) en [Sites en domeinen](/guide/sites-and-domains).

### Buiten de app

Je hoeft het venster van Casama niet voor je te hebben om te weten wat een bot doet. Een pushmelding laat weten wanneer een antwoord klaar is. Een bot die aan het werk is, staat in de notch en menubalk van je Mac, en op het toegangsscherm van je telefoon als Live-activiteit of live melding op Android, waar je de bot kunt stoppen of een verzoek kunt beantwoorden. Casama voor Chrome brengt je bots naar de pagina waarop je zit. Zie [Meldingen en aandacht](/guide/attention), [Bots in de notch en menubalk](/guide/notch), [Bots op het toegangsscherm](/guide/lock-screen) en [Casama voor Chrome](/guide/chrome).

### Koppelingen

Met **koppelingen** kan een bot je andere tools gebruiken: ingebouwde apps zoals GitHub, Notion, Slack en Google, apps voor vergadernotities, elke MCP-server, plug-ins, chatapps, wachtwoordmanagers en je apparaten. Geheimen worden opgeslagen in een kluis en nooit aan het model getoond. Zie [Apps en koppelingen](/guide/connections).

## Manieren om Casama te draaien

| Optie | Wat het is |
| --- | --- |
| **Zelf gehost** | De hele stack op je eigen computer of server. Gratis voor persoonlijk gebruik door één persoon; een betaalde licentie voor zakelijk gebruik. De engine is gesloten en wordt geïnstalleerd als ondertekende containerimages. Zie [Zelf hosten](/self-hosting/). |
| **Casama Cloud** | De gehoste dienst op [casama.ai](https://casama.ai). Een gratis abonnement, daarna Plus ($15 per maand), Pro ($49) en Max ($99), betaald met credits. Optioneel. Zie [Gebruik, budgetten en abonnementen](/guide/usage). |
| **Casama Link** | Koppelt een zelf gehoste server aan een Casama Cloud-account. Gratis: een adres als `https://k7qm2xfd9abc.casama.link` dat je telefoon kan bereiken zonder domein of open poorten, inloggen door een QR-code te scannen en meldingen in de store-apps. Betaald: de computers en modelcredits van Casama Cloud voor je server. Zie [Je server op je telefoon gebruiken](/self-hosting/remote-access) en [Casama Link](/guide/casama-link). |

## Waar je het gebruikt

- **Apps** voor iOS, iPadOS, Android, macOS, Windows, Linux en het web.
- De **`casama`-CLI** voor de terminal en scripts. Zie [CLI](/develop/cli).
- **Chatapps**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, e-mail en sms. Wijs een bot een Linear- of Jira-issue toe en die gaat ermee aan de slag. Zie [Chatapps](/guide/chat-apps).
- **Spraak**: live gesprekken in de app, en telefoongesprekken. Zie [Spraak en gesprekken](/guide/voice).
- **AI-apps en codeertools** via MCP. Zie [AI-apps koppelen](/guide/mcp).
- De **HTTP-API** en de **Dart-SDK** voor je eigen software. Zie [HTTP-API](/develop/api).

## Hoe alles samenwerkt

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- De **API** handelt verzoeken af, controleert wie je bent en zet werk in de wachtrij.
- De **worker** laat bots draaien: die roept modellen aan, voert tools uit en legt elke stap vast. Uitvoeringen zijn duurzaam, dus na een crash gaat het verder bij de laatst voltooide stap.
- **Postgres** slaat alles op, met row-level security op elke tabel, zodat de ene werkruimte nooit de gegevens van een andere kan lezen. Live-updates bereiken de apps via Realtime.
- De **sandbox-supervisor** start en stopt computers. Het is het enige onderdeel met toegang tot Docker (of een andere computerprovider). Computers bereiken het internet alleen via een egress-proxy die privé- en cloudmetadata-adressen blokkeert.

Voor het volledige plaatje, zie [Hoe Casama is gebouwd](/develop/architecture).

## Open source

Casama is open source. De apps, `computerd`, SDK's, CLI en MCP-server van Casama zijn open source (AGPL-3.0 en Apache-2.0), net als alles wat bepaalt wat een bot mag doen: de veiligheidsregels, de computer van de bot en de netwerkbescherming. Casama Cloud draait op de Casama Engine, die niet open source is. De code staat op [GitHub](https://github.com/casama-ai/casama) en bijdragen zijn welkom.

## Gerelateerd

- [Snel aan de slag](/quick-start)
- [Zelf hosten](/self-hosting/)
- [Bijdragen aan Casama](/develop/contributing)
- [Veelgestelde vragen](/faq)
