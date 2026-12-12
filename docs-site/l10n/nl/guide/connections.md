# Apps en koppelingen

Koppelingen geven je bots tools buiten hun eigen computer: de apps van je team, elke MCP-server of OpenAPI-bron, logins uit een wachtwoordmanager en sleutels die ze voor je gebruiken. Elke koppeling wordt versleuteld bewaard, en elke bot krijgt alleen de koppelingen die je hem geeft.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Een app koppelen

Casama komt met een catalogus van apps die hun eigen gehoste MCP-servers draaien, zodat je ze direct koppelt, zonder tussenpartij. Eigenaren en beheerders koppelen apps voor de werkruimte.

1. Open **Instellingen** → **Integraties**. Het scherm heet **Apps**. Op een telefoon opent de ronde knop naast de tabbladen het ook.
2. Kies het tabblad **Bladeren** en zoek of filter dan op categorie.
3. Tik op een app. Het koppelvenster toont wat bots ermee kunnen doen.
4. Koppel hem op een van deze manieren, afhankelijk van de app:
   - **Doorgaan met** de app: inloggen met één klik. De inlogpagina van de aanbieder opent: op iPhone en Android in het inlogvenster van het systeem, dat zichzelf sluit als je klaar bent; op computers en het web in je browser. Keur de toegang daar goed en het venster werkt zichzelf bij.
   - **API-sleutel**: volg de stappen in het venster, die linken naar de sleutelpagina van de aanbieder. Casama test de sleutel als je hem opslaat.
   - Zonder inloggen: sommige apps werken zodra je ze toevoegt.
5. Kies onder **Welke bots mogen het gebruiken?** de bots en tik dan op **Klaar**.

De koppeling staat nu op het tabblad **Gekoppeld**. Je kunt een koppeling later ook aan een bot geven via de instellingen van de bot: **Botprofiel** → **Integraties voor deze bot**. De tools verschijnen de volgende keer dat de bot draait.

### Koppelen vanuit een chat

Je hoeft niet naar Instellingen. Vraag het een bot in een willekeurige chat (“koppel mijn Google”, “kun je mijn inbox lezen?”) en als de app nog niet is gekoppeld, toont de bot een kaart met een knop **Koppelen** voor elke app die de bot nodig heeft, maximaal vier, en **Meer apps**, die de volledige catalogus opent. Tik op een knop om in te loggen zoals hierboven. Bots loggen nooit voor je in, en geen beheerder hoeft een app eerst in te schakelen.

- Vraag om “Google” en de bot biedt meestal Google Agenda en Gmail aan.
- Apps die de werkruimte al heeft, krijgen geen knop. De bot gebruikt ze, of voegt ze in plaats daarvan zelf toe.
- De kaart kan ook apps uit de galerij aanbieden.

### Apps die niet in de catalogus staan

Een bot kan ook een app aanbieden die Casama niet ingebouwd heeft, als die app een MCP-server heeft. De bot zoekt de server op in het openbare MCP-register, of gebruikt een adres dat je geeft, en toont dezelfde kaart met een knop **Koppelen**.

1. Tik op **Koppelen**. Het venster toont het adres van de server en zegt dat Casama het niet heeft gecontroleerd.
2. Log in, plak een sleutel, of koppel gewoon. Casama vraagt de server welke daarvoor nodig is, dus je hoeft het niet te weten. Een server die inlogt via de browser accepteert ook een sleutel: tik op **Een sleutel gebruiken**.
3. Zet tools uit die je die bot niet wilt laten gebruiken en tik dan op **Klaar**.

De koppeling hoort bij de werkruimte en staat in **Instellingen** → **Integraties** als **Toegevoegd in chat door** die bot. In eerste instantie krijgt alleen die bot hem.

- Koppel alleen een server die je vertrouwt. Iedereen kan er een draaien en in het openbare register zetten.
- De tools tellen altijd als minstens gemiddeld risico, wat de server er ook over zegt, dus je goedkeuringsinstellingen zijn van toepassing.
- Als het adres zelf een sleutel bevat, laat de bot het adres van de kaart weg en typ je het in het venster. Het wordt versleuteld bewaard en verschijnt nooit in de chat.
- Een server die op je eigen computer draait, opent het formulier om toe te voegen op die computer, al ingevuld. Zie [Je eigen computer](/guide/companion).
- Alleen eigenaren en beheerders kunnen een server koppelen, net als bij apps.

### Een app noemen met `@`

Typ `@` in een willekeurige chat om een bot direct naar een gekoppelde app te wijzen, bijvoorbeeld *“Zoek in `@Gmail` naar facturen van `@Stripe`.”* Casama laadt de tools van die app bij de eerste beurt, zodat de bot geen stap kwijt is aan het zoeken ernaar.

- **Directe chats:** een kale `@` opent altijd een lijst. Die toont de apps die aan deze bot zijn gekoppeld (inclusief losse apps die via Composio of Pipedream zijn gekoppeld), en dan populaire apps die je kunt koppelen, zodat een bot zonder apps toch iets heeft om uit te kiezen. Eigenaren en beheerders van de werkruimte zien ook **Aan deze bot toevoegen** voor apps die elders in de werkruimte al zijn gekoppeld, en na twee getypte letters biedt **Koppelen** catalogusapps aan die je nog niet hebt gekoppeld.
- **Een groepschat starten vanuit een directe chat:** dezelfde lijst toont je andere bots onder **Groepschat starten**. Kies er een en Casama opent de groepschat van de twee bots (de bestaande als je die al hebt), met je concept overgenomen en de naam van de bot erin. Zie [Groepschats](/guide/group-chats).
- **Groepschats:** hetzelfde `@`-menu toont eerst **Bots**, daarna **Apps** van alle bots van de groep. Als een bot en een app dezelfde naam hebben, krijgen beide rijen een badge **Bot** of **App**, zodat je de juiste kiest.
- **In het berichtveld:** een vermelding die telt (een bot in de groep, of een app die de bot heeft) verschijnt vet en gemarkeerd terwijl je typt. Een `@word` dat nergens mee overeenkomt, blijft gewone tekst.
- **Chatapps:** `@Gmail` of `@Linear` typen vanuit Telegram, Slack, Teams of iMessage werkt ook als de naam overeenkomt met een van de gekoppelde apps van de bot.
- Per bericht kun je maximaal drie apps noemen. Tik op een `@App`-pil in een verstuurd bericht om de pagina van de koppeling te openen.

### Twee accounts van één app

Om een tweede account van dezelfde app te koppelen, zoals een werk- en een privé-Gmail, tik je op het tabblad **Bladeren** opnieuw op de app en koppel je het andere account. De tweede koppeling is genoemd naar de eerste met een nummer, zoals `gmail_2`, en heeft eigen tools (`mcp.gmail_2.…`), zodat je elk account aan andere bots kunt geven.

Dit werkt voor apps die zijn gekoppeld met een eigen login of een API-sleutel. Apps die zijn gekoppeld met **Inloggen via Composio** delen één Composio-koppeling per werkruimte, dus hebben elk één account.

### De catalogus

Elke apptegel toont hoe hij koppelt: **Met één klik**, **API-sleutel**, **Zonder inloggen** of **Instellen nodig**.

De rij **Populair** begint met alledaagse apps: Gmail, Google Agenda, Google Drive, Google Documenten, Google Spreadsheets, Notion, Slack en Zapier (de Google-apps alleen als deze server Google kan koppelen). Daarna de categorieën, in deze volgorde:

| Categorie        | Apps                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Agenda, Drive, Documenten, Spreadsheets, Presentaties, Contacten                          |
| Productiviteit    | Notion, Slack, Asana, monday.com, Box, Jira en Confluence, Zoho, Zoho Mail, Zoho MCP    |
| Gegevens en zoeken   | Exa, Airtable, TrustMRR                                                                |
| Automatisering      | Zapier, Composio, Pipedream                                                            |
| Ontwerp          | Figma, Webflow                                                                         |
| Verkoop en support | HubSpot, Intercom, Zoho CRM en Zoho Desk                                                 |
| Betalingen        | Stripe, RevenueCat, Superwall, Adapty en Zoho Books                                      |
| Ontwikkelaars       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog en Hugging Face |

Cloudflare Docs werkt zonder inloggen. Hugging Face, Context7, Exa en TrustMRR werken zonder inloggen en accepteren ook een optionele API-sleutel.

### Zoho

**Zoho** koppelt Zoho Mail, CRM, Desk en Books met één login: je logt in bij Zoho, keurt goed, en Casama ziet welke van de vier je account heeft. Bots krijgen alleen tools voor die apps: e-mail zoeken, lezen, versturen en archiveren; CRM-records en notities zoeken, maken en bijwerken; Desk-tickets weergeven, bijwerken en beantwoorden; facturen, rekeningen en klanten in Books weergeven, klanten aanmaken en conceptfacturen opstellen, en facturen versturen. E-mail versturen, een klant antwoorden en een factuur versturen vraagt altijd eerst jouw OK. Als je account sommige apps mist, vraagt Zoho je “I understand I cannot grant all permissions” aan te vinken voordat je goedkeurt; dat is normaal. Elk datacenter van Zoho werkt (VS, EU, India, Australië, Japan, VK, Canada, Saoedi-Arabië, VAE, Singapore); China nog niet. De eigen dagelijkse API-limieten van Zoho gelden (Zoho Books: 1.000 aanroepen per dag in het gratis abonnement). Om de toegang te beëindigen, verwijder je de koppeling in Casama, of trek je Casama in onder **Connected Apps** in je Zoho-account.

Op een server zonder eigen Zoho-client verschijnen dezelfde vier apps als **Zoho Mail, Zoho CRM, Zoho Desk en Zoho Books**, één voor één, via de login van Composio (op servers waarvan de beheerder een Composio-sleutel heeft toegevoegd).

Om een zelf gehoste server de Zoho-app met één login te geven, maak je bij [api-console.zoho.com](https://api-console.zoho.com) een client van het type **Server-based Applications** met `<your API address>/oauth/callback` als redirect-URI. Zet onder **Settings** *Use the same OAuth credentials for all data centers* en elk datacenter aan. Stel dan `ZOHO_OAUTH_CLIENT_ID` en `ZOHO_OAUTH_CLIENT_SECRET` in.

Voor elke andere Zoho-app, of op een server zonder Composio, koppelt **Zoho MCP** via je eigen Zoho MCP-server, die gratis is met een Zoho-account. Open [mcp.zoho.com](https://mcp.zoho.com), maak een server en voeg de tools toe die de bot mag gebruiken uit Zoho Mail, CRM, Desk, Projects, Books en andere Zoho-apps. Kopieer dan de MCP-URL van de pagina **Connect** van de server en plak hem in Casama. In de URL zit je sleutel, dus Casama bewaart hem als geheim en toont hem nooit meer. De eerste keer dat een bot een Zoho-tool gebruikt, kan Zoho antwoorden met een link om in te loggen bij die app. Om te wijzigen welke tools de bot heeft, bewerk je de server op mcp.zoho.com; om de toegang te beëindigen, genereer je daar de sleutel opnieuw.

Meer apps komen uit de [open galerij](https://gallery.casama.ai/#app), zoals Canva en DeepWiki. Ze staan in dezelfde lijst, met dezelfde tegels, en nieuwe verschijnen zonder app-update.

### Een app aan de catalogus toevoegen

Iedereen kan de gehoste MCP-server van een aanbieder voorstellen voor de catalogus van iedereen:

1. Maak een fork van [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Voeg een map toe onder `apps/` met `item.json`, `app.json` en, als je wilt, het eenkleurige `logo.svg` van de aanbieder. De README van de galerij vermeldt elk veld.
3. Voer `node check.mjs` uit en open dan een pull request.

Casama controleert de server aan de hand van de eigen documentatie van de aanbieder voordat het samenvoegt. Na het samenvoegen verschijnt de app binnen ongeveer 15 minuten voor iedereen bij Koppelingen. Alleen servers die de aanbieder zelf draait, worden geaccepteerd; voor elke andere server gebruik je [een aangepaste server](#add-a-custom-server).

### Als een app “Instellen nodig” zegt

Sommige aanbieders laten apps zichzelf niet registreren voor inloggen met één klik. Daarvoor registreert wie je Casama-server beheert, eenmalig een OAuth-client bij de aanbieder. Het koppelvenster zegt dat en toont het redirectadres dat je moet registreren, namelijk `<your API address>/oauth/callback`.

| App                                          | Wat de server nodig heeft                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Agenda, Drive, Documenten, Spreadsheets, Presentaties, Contacten | `GOOGLE_OAUTH_CLIENT_ID` en `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box en Figma    | Een vermelding in `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk, Books in één)         | `ZOHO_OAUTH_CLIENT_ID` en `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Zolang dat niet is gedaan, zijn er twee andere manieren:

- **De server heeft een Composio-sleutel** (`COMPOSIO_API_KEY`, zoals op Casama Cloud): deze apps tonen **Inloggen via Composio**. Eén klik, en je logt in bij de app zelf; Composio regelt de koppeling op het account van de server, en de bot krijgt de tools van de app.
- **Geen Composio-sleutel:** het koppelvenster biedt **Composio**, **Pipedream** of **Zapier** aan met één klik (log daar in met je eigen account), en dan vraag je je bot de app via die dienst te gebruiken.

Aanbieders sturen mensen alleen terug naar `https`- of `localhost`-adressen. Een server op een privénetwerkadres via `http` (lokale ontwikkeling) gebruikt `http://localhost:<port>/oauth/callback`, dus rond het inloggen af in een browser op die machine. Stel `OAUTH_REDIRECT_URL` in om een ander adres te gebruiken.

`MCP_OAUTH_CLIENTS` is JSON met de app-id als sleutel:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub accepteert ook een fijnmazig persoonlijk toegangstoken, dus het werkt zonder deze setup. Zie [Configuratie](/self-hosting/configuration) voor waar serverinstellingen heen gaan.

## Een koppeling beheren

Tik op het tabblad **Gekoppeld** op een koppeling om de pagina ervan te openen. Daar kun je:

- de gezondheid ervan zien (**Klaar** of **Aandacht nodig**) en **Koppeling testen**, wat ook de lijst met tools ververst.
- **Opnieuw koppelen** als een login is verlopen of ingetrokken.
- **Bots met toegang** wijzigen.
- Per tool het goedkeuringsniveau instellen onder **Tools**:

| Niveau             | Wat er gebeurt                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Alleen lezen**     | Draait zelfstandig.                                                                    |
| **Brengt wijzigingen aan** | Bij de standaardautonomie draait het zelfstandig, maar vraagt het eerst als de bot iets onbetrouwbaars heeft gelezen, omdat het gegevens naar buiten zou kunnen sturen. Vraagt elke keer bij **Vragen vóór elke actie**. |
| **Vraagt altijd**   | Wacht elke keer op je.                                                           |

- **Ontkoppelen**. Bots verliezen meteen de tools ervan en de opgeslagen login wordt verwijderd.

Koppelingen met login vernieuwen hun tokens automatisch kort voordat ze verlopen.

In de tijdlijn van een uitvoering zijn tools van een koppeling naar de koppeling genoemd, zoals `mcp.github.create_issue`.

## Google-machtigingen

Casama gebruikt de eigen MCP-servers van Google en vraagt om zo min mogelijk:

| Koppeling          | Google-scopes                                               | Wat een bot kan doen                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | E-mail zoeken en lezen, antwoorden opstellen, threads labelen |
| **Google Agenda** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Je agenda bekijken, afspraken maken en verplaatsen, vrije tijd vinden |
| **Google Drive**    | `drive.file`                                                | Alleen bestanden die je kiest of die de bot maakt        |
| **Google Documenten**     | `documents`                                                 | Documenten lezen en bewerken                            |
| **Google Spreadsheets**   | `spreadsheets`                                              | Spreadsheets lezen en bijwerken                       |
| **Google Presentaties**   | `presentations`                                             | Presentaties lezen en bewerken                        |
| **Google Contacten** | `contacts.readonly`, `directory.readonly`                   | Mensen opzoeken                                     |

De Gmail-server van Google kan geen e-mail versturen: de bot schrijft concepten en je verstuurt ze vanuit Gmail. Elke Google-app is een eigen koppeling met eigen toestemming.

::: warning Google Developer Preview
De MCP-servers van Google zitten in Developer Preview. Tool-aanroepen werken pas als het Google Cloud-project van je server is aangemeld voor het [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), waarvoor een Google Workspace-account nodig is. Zet bij het instellen van de Google-client **Use this client for an AI-powered agent** aan, schakel de API en MCP-API van elk product in (bijvoorbeeld `gmail.googleapis.com` en `gmailmcp.googleapis.com`), en voeg je redirectadres toe.
:::

Op Casama Cloud koppelt Gmail via de Google-login van Composio, tot de servers van Google algemeen beschikbaar zijn.

## Composio en Pipedream

Composio en Pipedream loggen allebei voor je in bij honderden of duizenden apps, dus je hoeft de sleutels van die apps nooit te beheren. De snelste manier is de tegel **Composio** of **Pipedream** in de catalogus: één klik, log daar in met je account, en elke app wordt gekoppeld de eerste keer dat een bot hem nodig heeft.

Als je liever je eigen API-sleutel of Pipedream Connect-project gebruikt:

1. Open **Instellingen** → **Integraties** → **Bladeren** en scrol naar **Meer manieren om te koppelen**.
2. Tik op **Composio** of **Pipedream**.
3. Tik op **Gratis sleutel aanvragen** om de site van de aanbieder te openen en plak dan je sleutel. Pipedream heeft een **Project ID**, **Client ID** en **Client secret** nodig.
4. Tik op **Koppelen**.
5. Tik op **App toevoegen**, zoek in de map van de aanbieder en tik op **Koppelen** naast een app. De eigen inlogpagina van de aanbieder opent.

Gekoppelde accounts tonen hun status: gekoppeld, in afwachting of fout.

Voor bulkwerk aan apps die via het Composio-account van de server zijn gekoppeld (zoals het opruimen van veel e-mails), gebruiken bots batchtools waar die er zijn en pauzeren ze om te vragen na 40 betaalde app-aanroepen in één uitvoering, zodat een lus niet ongemerkt kosten kan opbouwen. Je volgende bericht begint een nieuwe ruimte.

## Een aangepaste server toevoegen

Koppel een willekeurige MCP-server, een OpenAPI-spec of een andere AI-agent.

1. Open **Instellingen** → **Integraties** en tik op **Aangepaste server**.
2. Kies een **Type**:

| Type               | Dit vul je in                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **MCP-server**     | **Server-URL**, en een optionele **Authorization-header**                       |
| **OpenAPI**        | **OpenAPI-spec-URL**, een optionele **Basis-URL** en de naam van een optioneel geheim  |
| **AI-agent (A2A)** | **Agentadres of agentkaart-URL**, en een optioneel **Toegangstoken**          |
| Composio           | Toolkits, zoals `github, gmail`, en een API-sleutel                              |
| Pipedream Connect  | Project-ID, client-ID, client secret en apps                                  |

3. Geef het een **Naam**: kleine letters, cijfers en underscores. De tools zijn ernaar genoemd.
4. Tik op **Opslaan** en geef het dan aan bots via de pagina ervan of via **Integraties voor deze bot**.

MCP-servers kunnen Streamable HTTP of oude SSE gebruiken. Bij OpenAPI verwijst de naam van het geheim naar een geheim uit **Instellingen** → **Geavanceerd** → **Geheimen** en wordt hij verstuurd als bearer-token.

Een bot kan ook zelf een MCP-server voor zichzelf toevoegen, zie [Bots die hun eigen setup wijzigen](/guide/bots#bots-that-change-their-own-setup).

MCP-servers die op je eigen computer draaien, voeg je toe vanuit de desktop-app. Zie [Je eigen computer](/guide/companion). Voor agents, zie [Bots die samenwerken](/guide/bots-together).

## Geheimen

Een geheim is een token of wachtwoord dat een bot in een verzoek kan zetten zonder het ooit te zien. Elk geheim wordt alleen verstuurd naar de hosts die je toestaat.

1. Open **Instellingen** → **Geavanceerd** → **Geheimen** en tik op **Geheim toevoegen**.
2. Kies **Sleutel of wachtwoord**.
3. Vul een **Naam** in hoofdletters in, zoals `GITHUB_TOKEN`, en de **Waarde**.
4. Geef onder **Toegestane hosts** op waarheen het mag, gescheiden door komma's, zoals `api.github.com`.
5. Tik op **Opslaan**.

Bots schrijven `{{secret:GITHUB_TOKEN}}` in een verzoek. Casama vult de echte waarde alleen in als het verzoek naar een toegestane host of een van zijn subdomeinen gaat, en weigert anders. Geheimen kunnen worden gebruikt in `http.request` (headers of body) en worden getypt in webpagina's met `browser.fill`. Ingevulde waarden worden uit de uitvoer van tools gehaald, zodat ze het model of de tijdlijn nooit bereiken.

Eigenaren en beheerders voegen geheimen toe. Beheerders kunnen geheimen ook bewaren in het eigen Infisical-project van de werkruimte: **Instellingen** → **Werkruimte-instellingen** → **Waar geheimen worden bewaard**.

### Als een bot om een geheim vraagt

Als een bot een sleutel nodig heeft die je niet hebt opgeslagen, kan de bot er in de chat om vragen. Er verschijnt een beschermde kaart: “Anna heeft een Stripe-sleutel nodig”, met de hosts waarvoor en de reden van de bot.

1. Plak de waarde in het afgeschermde veld. Het veld doet nooit suggesties, corrigeert niets automatisch en leert niets.
2. Tik op **Opslaan**, of op **Weigeren**.

De waarde gaat rechtstreeks de kluis in, beperkt tot die bot en die hosts. De bot hoort alleen dat het geheim is opgeslagen en hoe het te gebruiken. De uitvoering wacht maximaal 24 uur op een antwoord.

Wie de uitvoering heeft gestart of een beheerder kan antwoorden. Een bot kan alleen om hosts onder één domein vragen, zoals `api.stripe.com` en `files.stripe.com`. Als er al een geheim met die naam bestaat, kan alleen een beheerder het vervangen.

## Inlogcodes

Bots kunnen inloggen op sites die tweestapscodes gebruiken, zonder de tweestapssleutel in handen te hebben.

1. Open **Instellingen** → **Geavanceerd** → **Geheimen** → **Geheim toevoegen** en kies **Inlogcode**.
2. Plak de tweestapssleutel of otpauth://-link van de site in **Setupsleutel, otpauth://-link of de code die je nu ziet**. Tik op een telefoon in plaats daarvan op **QR-code scannen**. De naam wordt voorgesteld op basis van de site.
3. Voeg de **Toegestane hosts** toe en tik op **Opslaan**.

Bots schrijven `{{totp:NAME}}` en krijgen de huidige code op het moment dat de tool draait, alleen op de toegestane hosts. De sleutel zelf verlaat de kluis nooit: `{{secret:NAME}}` op een inlogcode wordt geweigerd. Een bot kan ook in de chat om een inlogcode vragen, met dezelfde kaart.

Bij een tweestapsvraag toont de bot een codekaart, nooit een overname. Plak de setupsleutel (zodat de bot elke latere code kan maken) of de code die je nu ziet. Een bericht dat alleen een code van 6 tot 8 cijfers is, verstuurd terwijl een codekaart openstaat of terwijl de bot inlogt, beantwoordt het ook, en de chat toont puntjes in plaats van de cijfers. Eenmalige codes worden verwijderd als de uitvoering eindigt.

Codes die een site tijdens een aanmelding per e-mail stuurt, werken op dezelfde manier: de bot kijkt in zijn eigen mailbox, je gekoppelde Gmail of Outlook (één zoekopdracht naar die afzender, sinds de uitvoering begon) en de chat, en krijgt alleen een plaatshouder terug. Casama typt de code alleen in de site die hem stuurde (hetzelfde domein, zoals `sitegpt.ai` voor `app.sitegpt.ai`), één keer, tijdens die uitvoering.

Casama ondersteunt tijdgebonden codes: SHA-1, SHA-256 of SHA-512, 6 tot 8 cijfers, met perioden van 10 tot 300 seconden.

## Wachtwoordmanagers

Bots kunnen inloggen met logins uit 1Password of Bitwarden. Ze zien nooit een wachtwoord.

1. Open **Instellingen** → **Werkruimte-instellingen** → **Wachtwoordmanagers**.
2. Tik op **Wachtwoordmanager koppelen** en kies er een:
   - **1Password**: je **Connect-serveradres** en het **Connect-token** van een service-account.
   - **Bitwarden**: je **bw serve-adres** en een optioneel **Toegangstoken**. Dit gebruikt de Vault Management API van Bitwarden voor de collecties van je organisatie.
3. Kies **Alleen ik** of, als beheerder, **Voor de hele werkruimte**.
4. Vink onder **Kluizen die bots mogen gebruiken** de kluizen of collecties aan. Niets is beschikbaar tot je dat doet.

Casama controleert het token voordat het wordt opgeslagen en toont het nooit meer.

Hoe bots logins gebruiken:

- Een bot toont logins op naam, met de sites van elke login en of er eenmalige codes zijn.
- De bot schrijft `{{login:Name:username}}`, `{{login:Name:password}}` of `{{login:Name:otp}}` in `browser.fill`.
- Casama vult de waarde alleen in als de pagina op een van de eigen sites van die login staat, of op hun subdomeinen. Overal anders weigert het en noemt het de sites van de login.
- Ingevulde waarden worden uit de uitvoer gehaald.

Een wachtwoordmanager voor **Alleen ik** werkt alleen in uitvoeringen die voor jou handelen, zoals je eigen chats en je eigen routines.

## Betaalde gegevensdiensten

Bots kunnen losse aanroepen kopen van betaalde gegevens-API's (plekken, e-mails, SEO en meer) via de catalogus van Treg.

1. Open **Instellingen** → **Modelsleutels** (**Servicesleutels** op Casama Cloud) → **Sleutel toevoegen**.
2. Kies **Treg** als **Aanbieder** en plak je Treg-sleutel.

Een bot doorzoekt de catalogus en elk resultaat toont zijn prijs. Een aanroep kopen vraagt bij de standaardautonomie eerst, met de dienst en de prijs op de goedkeuringskaart, zoals “voor $0,0040 per aanroep”. Treg rekent rechtstreeks af op je eigen account, zonder Casama-opslag, en elke aanroep staat in [Gebruik](/guide/usage). Een aanroep kan niet veel meer kosten dan de goedgekeurde prijs, en mislukte aanroepen worden niet in rekening gebracht.

## Plug-ins

Een plug-in bundelt skills en MCP-tools in één installatie vanuit GitHub. Open **Botprofiel** → **Plug-ins** om er een toe te voegen. Plug-inservers draaien op de computer van de bot, nooit op de servers van Casama. Om er een te bouwen, zie [Plug-ins bouwen](/develop/plugins).

## Beperkingen

- De koppelingen met Composio en Pipedream volgen de openbare API-documentatie van de aanbieders en zijn nog niet getest met echte accounts.
- De koppeling met Treg volgt de openbare handleidingen van Treg en is nog niet getest met een echt account. Gegevensaanroepen kopen met credits van Casama Cloud wordt niet aangeboden.
- Apps uit de galerij kunnen niet de Google-login gebruiken, een login-client die door de eigenaar van de server is geregistreerd, of Composio. Die apps zijn ingebouwd.
- Een werkruimte heeft maximaal 25 servers die vanuit chats zijn toegevoegd. Verwijder er een om een andere toe te voegen.
- Een server die in een chat wordt aangeboden en inlogt via de browser, moet nieuwe apps zichzelf laten registreren (de meeste doen dat). Een server die dat niet doet, koppelt met een sleutel.
- Bitwarden Secrets Manager wordt niet ondersteund. Gebruik geheimen met een naam voor sleutel-waarde-geheimen.
- In de app is een geheim beschikbaar voor elke bot in de werkruimte. Een geheim beperken tot bepaalde bots kan alleen via de API.

## Gerelateerd

- [Autonomie en goedkeuringen](/guide/autonomy)
- [Je eigen computer](/guide/companion)
- [Bots die samenwerken](/guide/bots-together)
- [Plug-ins bouwen](/develop/plugins)
- [Privacy en gegevens](/guide/privacy)
