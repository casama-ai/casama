---
description: "Hoe Casama is opgebouwd: een kaart van de repository, het pad van één chatbericht van de app naar de computer van een bot en terug, en waar de beveiligingsgrenzen liggen."
---

# Hoe Casama is opgebouwd

Deze pagina is voor mensen die de code van Casama willen lezen of aanpassen. Ze brengt de repository in kaart, volgt één chatbericht van de app naar een computer en terug, en laat zien waar de beveiligingsgrenzen liggen. Om een ontwikkelmachine in te stellen, zie [Bijdragen aan Casama](/develop/contributing).

## De onderdelen

Een Casama-server is een kleine set services rond één Postgres-database:

| Service                   | Wat het doet                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | De HTTP-API onder `/v1`, de live uitvoeringsstream, inkomende webhooks, A2A en de gehoste MCP-server |
| **Worker**                | Voert bots uit: elke uitvoering is een duurzame workflow die een crash of herstart overleeft                      |
| **Supabase**              | Postgres, Auth, Realtime en Vault. Elke tabel heeft beveiliging op rijniveau                          |
| **Supervisor**            | Start en stopt computers en praat ermee. Het is de enige service met de Docker-socket             |
| **Computers**             | Eén container per computer, met `computerd` erin                                             |
| **Egress-proxy**          | De weg naar internet voor elke computer. Blokkeert privéadressen                               |
| **TURN-relay**            | Draagt de liveweergave van een desktopcomputer                                                     |
| **Pagina-server**          | Biedt pagina's die bots maken aan, vanaf hun eigen origin                                                   |

De API en de worker zijn één TypeScript-codebase. `MODE=api` bedient HTTP en `MODE=worker` voert workflows uit. Casama Cloud draait de TypeScript-bronnen rechtstreeks met Node.js. De self-host-images bevatten dezelfde code, gebundeld en geminificeerd.

Het compose-bestand van de self-hostrelease voegt een paar optionele services toe: `connector` voor [externe toegang](/self-hosting/remote-access), `backup`, SearXNG voor zoeken op het web, een pdf-renderer, Caddy voor HTTPS, en Prometheus en Grafana voor monitoring.

## Kaart van de repository

| Map                  | Wat erin zit                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | De API (`src/api`, met de watchroutes in `src/api/routes/watch.ts`) en de worker (`src/worker`), facturering, Casama Link (`src/link`) en de paginaserver (`src/pages`) |
| `apps/supervisor`       | De HTTP-API en terminalproxy van de supervisor                                                                       |
| `packages/contracts`    | Elke route en elk schema (Zod), inclusief die van de watch (`src/watch.ts`, `src/routes/watch.ts`). Het OpenAPI-document en de Dart-client worden daaruit gegenereerd |
| `packages/agent`        | De agentruntime: de uitvoeringslus, contextopbouw, geheugen, tools, de modelgateway en integraties; de eenvoudige woorden en snapshots van de watch (`src/watch.ts`) |
| `packages/db`           | Het Drizzle-schema uit de migraties, de databaseclient, `withUserSession` en testhulpjes           |
| `packages/domain`       | Pure logica zonder I/O: rollen, goedkeuringen, budgetten, limieten en welke risico's een watch mag toestaan (`src/watch.ts`)     |
| `packages/formats`      | De bouwformaten en hun controles: skills, Agent Plugins, pakketten, plug-in- en live-kaarten, de documenten van de galerij, botafbeeldingen (Apache-2.0) |
| `packages/safety`       | De veiligheidsregels: goedkeuringen, actieregels, wat een bot nooit mag doen op websites, rollen, stille uren, het verbergen van geheimen |
| `packages/sandbox`      | De interface voor computerproviders, de Docker-provider, de `computerd`-client en objectopslag                    |
| `packages/mcp`          | `@casama/mcp`, de MCP-server waarmee codeertools je bots kunnen aansturen                                               |
| `packages/plugin-check` | `casama-plugin-check`, de plug-incontrole, ook te draaien als GitHub Action                                              |
| `packages/evals`        | Agentevaluaties en hun taken                                                                                  |
| `packages/observability`| Logging, OpenTelemetry en foutrapportage                                                                         |
| `client`                | De Flutter-app voor iOS, Android, macOS, Windows, Linux en het web                                                |
| `client/ios/CasamaWatch` | De Apple Watch-app (SwiftUI, watchOS 26). `CasamaWatchWidgets` ernaast bevat de complicaties, widgets voor de Slimme stapel en bedieningen; `Shared` bevat wat beide gebruiken (API-client, modellen, sleutelopslag, teksten) |
| `client/wear`           | De Wear OS-app: een eigen Gradle-project, zodat telefoonbuilds hem nooit bouwen. Compose-schermen, tiles, complicaties, meldingen |
| `client/lib/features/watch` | De kant van de telefoon voor horloges: de brug die een horloge inlogt, en Instellingen → Horloge                           |
| `dart/casama_api`       | De gegenereerde Dart REST-client. Pas hem niet met de hand aan                                                              |
| `dart/casama_sdk`       | De [Dart-SDK](/develop/sdk): inloggen, getypeerde uitvoeringsgebeurtenissen, live meekijken met uitvoeringen                                         |
| `dart/cli`              | De [`casama`-CLI](/develop/cli)                                                                                   |
| `dart/computerd`        | De agent in elke computer, en op je eigen machine in desktopmodus als metgezel                                 |
| `supabase`              | Migraties (de bron van waarheid voor het schema) en pgTAP-tests in `supabase/tests`. De watchsleutels staan in `20270207100001_watch_keys.sql` |
| `infra`                 | Compose-bestanden, computerimages, de egress-proxy, TURN, de connector voor externe toegang, back-ups, Helm, monitoring    |
| `ee`                    | Enterprise-functies onder een aparte licentie: export van het auditlogboek en SAML-single-sign-on                            |
| `skills`                | De skills die met elke server worden meegeleverd                                                                               |
| `gallery`               | De galerijsite: thema's, achtergronden, skills, apps, starterbots, routine-ideeën en plug-ins                       |
| `site`                  | De website casama.ai                                                                                              |
| `link-site`             | De eigen pagina van casama.link: wat een Casama Link-adres is en hoe je er een meldt (D-317)                              |
| `docs-site`             | Deze docs (VitePress)                                                                                             |
| `deploy`                | Deploysjablonen met één klik voor hostingplatforms                                                                   |
| `examples`              | Een voorbeeldplug-in en een voorbeeld-SDK-app                                                                               |
| `scripts`               | Scripts voor ontwikkeling, tests en verpakken. Voor de watch-apps: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Projectdocumentatie: architectuurnotities en het besluitenlogboek                                                          |

## Eén chatbericht, van begin tot eind

1. **De app verstuurt het.** De app roept `POST /v1/conversations/{id}/messages` aan. Eenvoudige lees- en bewerkacties gaan rechtstreeks naar Supabase onder beveiliging op rijniveau; alles wat werk doet, loopt via de API.
2. **De API legt het vast.** Binnen de databasesessie van de persoon slaat de API het bericht op, maakt een uitvoering in de wachtrij aan en zet een `agentRun`-workflow in de wachtrij, met de uitvoerings-ID als workflow-ID. Hij antwoordt meteen met de uitvoerings-ID.
3. **De worker voert het uit.** Een worker pakt de workflow op. Hij controleert of de uitvoering is toegestaan (budget, quotum, een model is ingesteld), haalt herinneringen op en bouwt de context op.
4. **Het model antwoordt.** Modelaanroepen lopen via de modelgateway, die bij snelheidslimieten, serverfouten en time-outs terugvalt op het volgende model. Elke modelaanroep en toolaanroep is een eigen duurzame stap, dus een gecrashte worker gaat verder bij de laatste voltooide stap in plaats van opnieuw te beginnen.
5. **Tools raken een computer.** Heeft een tool een computer nodig (`shell.exec`, bestanden, de browser), dan vraagt de worker de supervisor om de computer van de bot te starten of wakker te maken en stuurt daarna de opdracht naar `computerd` erin. Alles wat de computer van internet ophaalt, loopt via de egress-proxy. Een uitvoering kan een tweede plek hebben om te werken: de eigen computer van de persoon voor wie hij handelt, als die persoon die bot toelaat (de desktopapp draait daar `computerd` en de API tunnelt ernaartoe). `packages/agent/src/places.ts` bepaalt de plekken van een uitvoering, elke computertoolaanroep noemt er een met `where` of neemt de standaard van de uitvoering, en de eigen computer van de bot is altijd die standaard, tenzij de persoon iets anders koos.
6. **Goedkeuringen pauzeren het.** Heeft een toolaanroep de goedkeuring van een persoon nodig, dan geeft de uitvoering `approval.requested` af en wacht duurzaam, zo lang als nodig is.
7. **Gebeurtenissen stromen terug.** Elke stap voegt in één transactie een genummerde uitvoeringsgebeurtenis toe. Een databasetrigger zendt die uit via Supabase Realtime, waarnaar de app luistert, en via Postgres `NOTIFY`, dat de API doorstuurt naar de server-sent-eventsstream op `/v1/runs/{id}/events` die de CLI en SDK gebruiken. Clients die gebeurtenissen missen, halen ze in op volgnummer.
8. **De uitvoering eindigt.** De worker slaat het antwoord op, haalt nieuwe herinneringen eruit, legt het gebruik vast en geeft `run.completed` af. Een annuleerverzoek wordt tijdens het streamen binnen een halve seconde opgemerkt, of bij de volgende stap.

Routines, webhooks, chatapps, A2A-aanroepen en apparaattriggers starten allemaal uitvoeringen op dezelfde manier: ze maken een uitvoering aan en zetten dezelfde workflow in de wachtrij.

## De kern van het datamodel

Het schema staat in `supabase/migrations`. De tabellen die je als eerste tegenkomt:

- **`organizations`** (werkruimtes), **`memberships`** met een rol (eigenaar, beheerder, lid) en **`profiles`**. Bijna elke andere rij heeft een `org_id`.
- **`bots`**, met hun instructies, model, autonomieniveau en standaardcomputer.
- **`conversations`** en **`messages`**: chats. Een gesprek kan meer dan één bot bevatten.
- **`runs`** en **`run_events`**: één uitvoering per stuk botwerk, en het logboek van gebeurtenissen zonder gaten.
- **`computers`** en **`checkpoints`**: de computer van een bot en zijn opgeslagen herstelpunten.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** en **`model_credentials`**.
- **`creations`**: de Bibliotheek, één rij per ding dat een bot heeft gemaakt (pagina's, afbeeldingen, bestanden).
- **`usage_ledger`**: elke modelaanroep en elke seconde computertijd, met de kosten.
- **`watch_keys`**: één rij per ingelogd horloge (alleen de vingerafdruk van de sleutel), met **`watch_key_requests`** voor inlogcodes en **`watch_prefs`** voor wat de horloges van een persoon mogen doen.

Modelsleutels en benoemde geheimen staan in Supabase Vault. Tabellen bevatten alleen een verwijzing ernaar.

## Beveiligingsgrenzen

- **Isolatie van werkruimtes wordt afgedwongen door Postgres.** De API voert elk verzoek uit binnen `withUserSession`, dat de transactie omschakelt naar de rol `authenticated` met de JWT-claims van de aanroeper. Beleidsregels voor beveiliging op rijniveau, gebouwd op hulpfuncties als `is_member`, `has_role` en `can_access_bot`, bepalen wat die persoon kan zien. Een bug in een route kan de rijen van een andere werkruimte niet lezen.
- **De worker is geen superuser.** Hij verbindt als een eigen databaserol met expliciete beleidsregels per tabel en zonder manier om beveiliging op rijniveau te omzeilen. Nieuwe tabellen geven hem toegang met `public.allow_worker`.
- **Geheimen bereiken het model nooit.** Sleutels worden via de API naar Vault geschreven en nooit teruggegeven. Tools schrijven `{{secret:NAME}}`, en de worker vult de waarde pas in als de doelhost op de toegestane lijst van dat geheim staat. Elke gebeurtenis, elk bericht en elk toolresultaat gaat door een redactor die de geheimen van de uitvoering kent.
- **Onbetrouwbare inhoud wordt gemarkeerd.** Webpagina's, bestanden en tooluitvoer worden in de context van het model als onbetrouwbaar verpakt, en uitgaand HTTP-verkeer van tools weigert privé-, loopback- en cloudmetadata-adressen na DNS-resolutie.
- **Computers zijn afgesloten.** Elke computer draait als gebruiker 1000 met een alleen-lezen root-bestandssysteem, alle Linux-capabilities weggenomen, `no-new-privileges` en een proceslimiet, op een eigen intern netwerk. De enige weg naar buiten is de egress-proxy, met inloggegevens per computer. Alleen de supervisor heeft de Docker-socket.
- **De aanmeldpoort van Casama Cloud zit op één plek.** De hook “before user created” van Supabase Auth bevat een regel die een nieuw account alleen toelaat voor een adres in `waitlist_entries` (toegelaten door een batch, een uitnodigingscode of met de hand), of met een openstaande uitnodiging voor een werkruimte en een vrije plek. Campagnecodes staan in `invite_campaigns`, de aan/uit-schakelaar is de instelling `signup_gate`, en een worker-lus verstuurt de e-mails “Je mag erin” en koppelt aanmeldingen aan hun inzendingen. Hij bestaat alleen waar facturering aan staat, dus een zelf gehoste server komt hem nooit tegen.
- **Riskante acties vragen een mens.** De goedkeuringsregels in `packages/safety` combineren het autonomieniveau van de bot, het risico van elke tool en blijvende “altijd toestaan”-toestemmingen.
- **De eigen computer van een persoon wordt uitgeleend, nooit toegewezen.** De computer van een bot is altijd een van de cloudcomputers van de werkruimte (een databasetrigger houdt `bots.default_computer_id` van persoonlijke af). Een persoonlijke computer is alleen een plek in uitvoeringen die voor die persoon handelen, alleen voor bots op zijn toestemmingslijst, en nooit in achtergronduitvoeringen (chatapps, melders, webhooks); een routine bereikt hem alleen als de maker dat zo heeft ingesteld. De tunnel controleert de toestemmingslijst bij elke aanroep opnieuw.
- **Pagina's van bots krijgen een eigen origin.** Pagina's die bots publiceren, worden vanaf een apart adres aangeboden met een strikt contentbeveiligingsbeleid, zodat een pagina de sessie van de app niet kan bereiken.
- **Inhoud kan in rust worden versleuteld** per werkruimte, met sleutels die lokaal of door AWS KMS worden ingepakt.

## Gegenereerde code

`packages/contracts` is de enige bron voor de API. `pnpm gen` schrijft `packages/contracts/openapi.json` (aangeboden als [API-referentie](/api/)) en genereert `dart/casama_api` en de gegenereerde bestanden van de SDK opnieuw. `pnpm --filter @casama/db pull` genereert het Drizzle-schema opnieuw uit de database. CI faalt als een gegenereerd bestand verouderd is.

## Waarom dingen zijn zoals ze zijn

`docs/DECISIONS.md` in de repository legt elk ontwerpbesluit met zijn redenering vast, genummerd vanaf `D-001`. `docs/ARCHITECTURE.md` is de gedetailleerde kaart van wat er is gebouwd, met de bestanden achter elke functie. Doorzoek beide voordat je iets verandert wat bewust lijkt.
