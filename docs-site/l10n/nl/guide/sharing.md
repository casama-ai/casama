# Sjablonen, delen en importeren

Je kunt een bot op twee manieren doorgeven: deel een kopie als sjabloon die iedereen in zijn eigen werkruimte kan importeren, of geef mensen in je werkruimte toegang tot de bot zelf. Je kunt ook een bot overzetten vanuit een andere agent-app.

| Je wilt | Gebruik |
| --- | --- |
| Iemand een kopie van een bot geven om als eigen bot in te stellen | [Delen als sjabloon](#share-a-bot-as-a-template) |
| Collega’s laten chatten met, bewerken of beheren van een van je bots | [Delen](#share-a-bot-with-people) |
| Een agent overzetten vanuit OpenClaw of Hermes Agent | [Een agent importeren](#import-an-agent) |
| Een bot overzetten vanuit Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark of Instinct | [De configuratie van een bot plakken](#paste-a-bot-s-setup) |
| Meenemen wat ChatGPT of Claude over je weet | [Herinneringen importeren](#import-memories-from-chatgpt-or-claude) |
| Een pagina, afbeelding, document of bestand delen dat een bot heeft gemaakt | [Delen wat bots maken](#share-what-bots-make) |
| Een chat delen | [Een chat delen of exporteren](#share-or-export-a-chat) |

## Een bot delen als sjabloon

Een sjabloon is een kopie van de configuratie van een bot: zijn instructies, skills, routines en de diensten die hij gebruikt. Er zitten nooit sleutels, geheimen of logins in.

1. Open het **Botprofiel** van de bot → **Geavanceerd** → **Delen als sjabloon**.
2. Optioneel: vink **Herinneringen meenemen** aan. Laat het uit tenzij je degene met wie je deelt vertrouwt, want het bevat wat de bot over jou en je werk heeft geleerd.
3. Kies hoe je het deelt:
   - **Opslaan als bestand** slaat een bestand `.casama-bot.json` op.
   - **Link kopiëren** maakt een link en kopieert hem. Links werken 30 dagen.

Iedereen die de bot kan zien, kan hem als bestand opslaan. Een link maken en herinneringen meenemen is voor mensen die de bot beheren. Elke keer delen wordt vastgelegd in het auditlogboek.

Wat een sjabloon bevat:

| Inbegrepen | Nooit inbegrepen |
| --- | --- |
| Naam, beschrijving en instructies | Modelsleutels en de modelkeuze |
| Autonomieniveau | Geheimen en wachtwoorden |
| Zijn ingebouwde mascotte | Logins bij apps (OAuth-tokens) |
| De eigen skills van de bot, met hun bestanden | Werkruimte-skills |
| Zijn herhalende routines | Eenmalige routines |
| De apps en diensten die hij gebruikt, alleen bij naam | |
| Herinneringen, alleen als je **Herinneringen meenemen** hebt aangevinkt | |

Sjablonen gebruiken het open formaat `casama.bot`, dat ook de communityrepository voor sjablonen accepteert. Zie [Botsjablonen](/develop/bot-templates) voor het bestandsformaat.

## Een bot importeren

1. Open het sjabloon:
   - **Een bestand:** kies **Toevoegen** (de knop **+**) → **Bot importeren** en kies dan het bestand.
   - **Een link:** open hem. Hij werkt voor iedereen die bij Casama is ingelogd, in elke werkruimte.
2. Bekijk **Wat erbij zit**: de instructies, skills, routines, de apps die je **Na het importeren moet koppelen** en hoeveel herinneringen hij heeft.
3. Kies of je **Zijn routines inplant** en **Zijn herinneringen behoudt**.
4. Kies op een zelf gehoste server onder **Model** een **Modelsleutel** uit je werkruimte en een **Model**. Het standaardmodel van de sleutel is al ingevuld. Casama Cloud kiest het model voor je en slaat deze stap over.
5. Kies **Bot importeren**.

De nieuwe bot is van jou en zijn routines draaien in jouw tijdzone. Casama kan niet voor je inloggen bij apps, dus als het sjabloon er gebruikt, zie je bij Integraties welke je moet koppelen. Importeren telt mee voor de botlimiet van je werkruimte.

## Een bot delen met mensen

Standaard kan iedereen in de werkruimte met een bot chatten. Maak hem privé om precies te kiezen wie hem kan zien, of voeg mensen toe die hem moeten kunnen wijzigen.

1. Open het **Botprofiel** van de bot → **Delen**.
2. Zet **Privé** aan om de bot te verbergen voor iedereen behalve jou en de mensen die je opsomt.
3. Voeg onder **Mensen** leden van de werkruimte toe. Elk begint met **Kan chatten**.
4. Wijzig de toegang van elke persoon, of verwijder hem met **×**.
5. Kies **Opslaan**.

| Toegang | Wat ze kunnen doen |
| --- | --- |
| **Kan chatten** | De bot zien en ermee chatten. |
| **Kan bewerken** | Ook de instellingen, het geheugen, de kennis en andere dingen wijzigen die de beheerders van een bot kunnen wijzigen. |
| **Kan beheren** | Ook wijzigen wie toegang heeft. |

De maker van de bot en beheerders van de werkruimte kunnen het delen altijd wijzigen. Alleen leden van de werkruimte kunnen worden opgesomd en elke wijziging wordt vastgelegd in het auditlogboek. Via de API kan ook toegang worden gegeven aan een hele rol (bijvoorbeeld iedereen die beheerder of hoger is); zulke items verschijnen als **Iedereen die … is**.

Vanuit de CLI maakt `casama bot create --private` een bot die alleen jij kunt zien.

### Een bot die voor iemand werkt, gebruikt alleen diens dingen

Als meerdere mensen één bot gebruiken, handelt hij voor wie het werk is begonnen en gebruikt hij alleen wat die persoon mag gebruiken:

- Lokale tools (MCP-servers) op de eigen computer van iemand worden alleen aangeboden in zijn eigen uitvoeringen.
- Een bot waarvan de computer iemands persoonlijke computer is, gebruikt die niet in uitvoeringen van andere mensen.
- Persoonlijke wachtwoordmanagers en ChatGPT-abonnementen werken op dezelfde manier.

Kennis hoort bij de bot of de werkruimte, dus iedereen die met de bot kan chatten, deelt die.

## Een agent importeren

Zet een agent over vanuit OpenClaw of Hermes Agent: zijn persoonlijkheid, skills, planningen en herinneringen. Je controleert alles voordat de bot wordt aangemaakt, en sleutels en instellingenbestanden worden nooit gelezen.

1. Kies **Toevoegen** (de knop **+**) → **Agent importeren**.
2. Kies in de desktop-app **Zijn map kiezen**. Overal kun je **Een zip van zijn map uploaden** kiezen (een zip van de hele thuismap of alleen van zijn werkruimtemap werkt allebei).
3. Bekijk wat is gevonden. Bewerk de **Naam**, lees de persoonlijkheid en haal het vinkje weg bij elke skill, routine of herinnering die je niet wilt. Bestanden die niet zijn geïmporteerd, worden met de reden getoond.
4. Kies op een zelf gehoste server een **Modelsleutel** en **Model**. Kies dan **Agent importeren**.

Wat wordt wat:

| Van | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Persoonlijkheid | `SOUL.md` en `AGENTS.md`; `IDENTITY.md` geeft de naam | `SOUL.md`, plus `AGENTS.md` of `.hermes.md` |
| Feiten | `MEMORY.md` | `memories/MEMORY.md` |
| Voorkeuren | `USER.md` | `memories/USER.md` |
| Gebeurtenissen | De nieuwste 60 dagnotities in `memory/` | |
| Skills | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Routines | Geplande taken in `cron/jobs.json` | Geplande taken in `cron/jobs.json` |

Onderweg:

- **Nooit gelezen:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, databases, sessies, logboeken en de uitvoeringsgeschiedenis.
- **Niet omgezet in routines, met een notitie:** gepauzeerde, eenmalige, afgeronde en onleesbare taken. Taken draaien in jouw tijdzone.
- **Rechtgezet:** ongeldige skillnamen worden hernoemd, dus `Weekly Report` wordt `weekly-report`.
- **Andere bestanden** (zoals `HEARTBEAT.md` of notities) kunnen worden gekopieerd naar `~/imported/openclaw/` of `~/imported/hermes/` op de computer van de nieuwe bot. Vink **… andere bestanden kopiëren** aan om dat te doen.

De import doorloopt dezelfde controle en limieten als een sjabloon, zodat er maar één manier is om een bot van buiten Casama te maken.

## De configuratie van een bot plakken

Zet een bot over vanuit Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet of Cowork, Hark Pro, Instinct of een andere app waarvan de bot zichzelf kan beschrijven. Je oude bot beantwoordt een prompt met zijn configuratie en jij plakt het antwoord in Casama. Er wordt niets gelezen van de servers van de andere app.

1. Kies **Toevoegen** (de knop **+**) → **Agent importeren** → **De configuratie van een bot plakken**.
2. Kies waar je bot nu is. **Kopieer** de prompt en stuur hem naar je oude bot.
3. Plak zijn hele antwoord onder **2. Plak zijn antwoord** en kies dan **Volgende**.
4. Bekijk wat is gevonden, haal het vinkje weg bij wat je niet wilt en kies **Agent importeren**.

De prompt vraagt om een vast formaat:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Wat wordt wat:

| In het antwoord | In Casama |
| --- | --- |
| `NAME`, `ABOUT` | De naam en beschrijving van de bot |
| `INSTRUCTIONS` | Zijn instructies |
| `ASK_FIRST` | Een lijst “Eerst met mij overleggen” in zijn instructies; een regel als “alles” zet hem zo dat hij elke keer vraagt |
| `SCHEDULE` | Routines. Tijden kunnen `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` of `every 30 minutes` zijn en draaien in jouw tijdzone |
| `EVENT` | Niet omgezet in routines. Een notitie noemt de dichtstbijzijnde trigger: Vergaderingen, Berichten, GitHub of een webhook |
| `SKILL` | Skills, met de stappen als instructies van de skill |
| `APP` | Getoond als apps om na het importeren te koppelen |
| `MEMORY`, `PREFERENCE` | Herinneringen |

Onderweg:

- **Sleutels worden verwijderd.** Regels die op sleutels, tokens, wachtwoorden of kaartnummers lijken, worden weggelaten voordat iets wordt gelezen, met een notitie over hoeveel het er waren.
- **Markdown is prima.** Vette labels, koppen zoals `## Schedules`, opsommingen en codeblokken werken allemaal.
- **Elke tekst werkt.** Als de geplakte tekst het formaat niet volgt, bijvoorbeeld tekst die van een instellingenpagina is gekopieerd, worden de instructies van de bot daar helemaal uit gemaakt, met een notitie.
- **Wat niet meekomt:** de computer, bestanden en logins van de andere app. Log bij Integraties opnieuw in bij de apps van de bot.
- **ChatGPT Dots** heeft geen planningen en je kunt de herinneringen niet één voor één opsommen, dus een Dots-import bestaat vooral uit de instructies.
- **Hark Pro** heeft geen geheugen in de EER, het VK of Zwitserland, dus een import van daar bevat geen herinneringen.
- **Instinct** werkt per sms, dus de prompt is kort en vraagt om gewone regels zonder opmaak. Als het antwoord in meerdere berichten komt, plak je ze allemaal samen in het vak.

Dezelfde controle en limieten als bij een sjabloon gelden.

## Herinneringen importeren uit ChatGPT of Claude

1. Open het scherm **Geheugen** van de bot en kies de importknop.
2. **Kopieer** de prompt naar ChatGPT of Claude, plak het antwoord onder **Zijn antwoord** en kies **Volgende**.
3. Haal het vinkje weg bij alles wat niet klopt en kies dan **Opslaan**.

Zie [Geheugen en kennis](/guide/memory).

## Delen wat bots maken

Pagina’s, afbeeldingen, video’s, geluiden, documenten en bestanden die een bot maakt, worden bewaard in de [Bibliotheek](/guide/library) en elk ervan kan afzonderlijk worden gedeeld.

1. Open het item in de Bibliotheek.
2. Kies onder **Wie dit kan zien** voor **Alleen ik**, **Werkruimte** of **Iedereen met de link**.

**Iedereen met de link** geeft een openbare link die iedereen kan openen zonder in te loggen. Als je het opnieuw openbaar maakt, krijg je een nieuwe link en werkt de oude niet meer. Een werkruimte kan per dag maximaal 20 nieuwe openbare links maken en elk openbaar item heeft een link waarmee bezoekers het kunnen melden. Zie [Bibliotheek](/guide/library) voor details.

Om een site op het web te zetten op een eigen adres, of op je eigen domein, zie [Sites en domeinen](/guide/sites-and-domains).

## Een chat delen of exporteren

Via de [HTTP-API](/develop/api) kun je:

- **Een chat exporteren** als Markdown of JSON (`GET /v1/conversations/{id}/export`). De export bevat alleen wat je erin kunt zien.
- **Een alleen-lezenlink delen** naar een chat (`POST /v1/conversations/{id}/share` met `public: true`). De link toont de chat zoals de starter hem zag, met bijlagen die alleen bij naam worden genoemd. Opnieuw delen geeft een nieuwe link; `public: false` zet hem uit. Alleen de persoon die de chat is begonnen of de beheerders van de bot kunnen hem delen, en een chat met persoonsgegevens van een apparaat kan niet openbaar worden gemaakt.

De app heeft hier nog geen knoppen voor.

## Beperkingen

- Een sjabloon bevat maximaal 30 skills, 20 routines, 200 herinneringen en 20.000 tekens aan instructies. Agent-imports die over deze limieten gaan, worden ingekort, met een notitie.
- Agent-uploads mogen maximaal 50 MB en 3.000 bestanden zijn.
- Deellinks voor sjablonen kunnen niet vanuit de app worden ingetrokken; ze verlopen na 30 dagen.
- De app deelt een bot alleen met individuele leden. Toegang voor een hele rol vereist de API (`PUT /v1/bots/{id}/access`).
- Nieuwere versies van OpenClaw bewaren geplande taken in een database, die niet wordt gelezen, dus die taken komen niet mee.
- Andere bestanden worden na een agent-import één dag bewaard. Als de nieuwe bot nog geen computer heeft, kunnen ze niet worden gekopieerd; geef hem een computer en importeer opnieuw.

## Gerelateerd

- [Pakketten](/guide/packs): deel meerdere bots met hun skills en routines in één link
- [Botsjablonen](/develop/bot-templates)
- [Bots en modellen](/guide/bots)
- [Geheugen en kennis](/guide/memory)
- [Werkruimtes en teams](/guide/workspaces)
