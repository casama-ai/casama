# Bots en modellen

Een bot is een AI-collega met eigen instructies, model, geheugen, skills, routines en computer. Maak voor elk soort klus die je uitdeelt een eigen bot, zoals een inbox-assistent, een onderzoeker of een codeur, en geef elke bot het model en de limieten die bij het werk passen.

<ReelStrip :ids="['g6', 'g6b']" />

## Wat een bot heeft

| Onderdeel | Wat het is |
| --- | --- |
| Naam en afbeelding | Een eigen afbeelding, een wolkenmascotte of initialen, getoond in de zijbalk, bij elk antwoord, bij gesprekken, in widgets en op het horloge. |
| Instructies | Vaste instructies (de systeemprompt): zijn rol, hoe hij werkt, zijn stijl en limieten. |
| Model | Een modelsleutel van je werkruimte plus een model-id. Een bot kan ook terugvalmodellen hebben en een goedkoper model voor interne stappen. Op Casama Cloud kiest Casama het model en heb je geen sleutel nodig. |
| Autonomie | Hoe vaak hij vraagt voordat hij handelt. Zie [Autonomie en goedkeuringen](/guide/autonomy). |
| Budget | Een kostenplafond per uitvoering en per dag. Zie [Budgetten en uitvoeringslimieten](#budgets-and-run-limits). |
| Computer | Waar hij opdrachten uitvoert, browst en bestanden bewaart. Zie [Computers](/guide/computers). |
| Geheugen, skills, routines | Wat hij onthoudt, de instructies die hij kan laden en werk dat hij later zelf doet. |

## Een bot maken

Op Casama Cloud draaien bots op de eigen modellen van Casama, dus je hoeft eerst niets in te stellen. Op een zelf gehoste server heb je een modelsleutel nodig; als je werkruimte er geen heeft, toont het scherm **Nieuwe bot** het formulier om er een toe te voegen.

1. Kies in de zijbalk **Toevoegen** (de knop **+**) en dan **Nieuwe bot**.
2. Tik onder **Persoonlijkheid** op een van de snelle keuzes, of op **Alles bekijken** om elke persoonlijkheid te zien (zie [Persoonlijkheden en starterbots](#personas-and-starter-bots)). Laat het op **Leeg** staan om helemaal opnieuw te beginnen. De kaart onder de keuzes toont de persoonlijkheid en bevat de bijbehorende **Instructies**; pas ze aan zoals je wilt.
3. Vul onder **Naam en pictogram** een **Botnaam** in en kies **Afbeelding** (een van jezelf), een wolkenmascotte of **Initialen**. Als je de naam leeg laat, heet de bot Chief.
4. Alleen bij zelf hosten: de modelsleutel en het model die Casama voor je heeft gekozen, staan onder **Geavanceerd**. Wijzig ze daar als je wilt.
5. Kies **Maken**. De chat van de bot opent, klaar voor je eerste bericht.

Nieuwe bots beginnen met de autonomie **Vragen bij risicovolle acties** (tenzij een persoonlijkheid een ander niveau instelt), zijn zichtbaar voor iedereen in de werkruimte en krijgen een budget van $1 per uitvoering en $10 per dag.

Vanuit de CLI heeft `casama bot create` dezelfde keuzes plus een paar die de app niet toont:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Laat `--model` weg om het standaardmodel van de server voor de aanbieder van de sleutel te gebruiken. Zie [CLI](/develop/cli) voor alle vlaggen.

## Een modelsleutel toevoegen

Op een zelf gehoste server denken bots met de sleutels van je eigen modelaanbieder. Sleutels horen bij één werkruimte, worden versleuteld opgeslagen en worden na het opslaan nooit meer getoond.

Op Casama Cloud heet dit scherm **Modellen** (of **Servicesleutels** als eigen modelaanbieders uit staan). Onder **Wie je bots laat draaien** kunnen beheerders van de werkruimte **Casama** houden (inbegrepen in je abonnement, met de [credits](/guide/usage#credits) van de werkruimte) of de standaard van de werkruimte omzetten naar **Je eigen aanbieder**, zodat bots op je eigen API-sleutel draaien zonder creditkosten. Individuele bots kunnen de standaard van de werkruimte volgen, op Casama blijven of een specifieke sleutel gebruiken.

1. Ga naar **Instellingen** → **Modelsleutels** (**Modellen** op Casama Cloud).
2. Kies onder **Sleutel toevoegen** een **Aanbieder**, geef de sleutel een **Label** en plak de **API-sleutel**. Voor je eigen server vul je ook de **Basis-URL** in, bijvoorbeeld `http://localhost:11434/v1`.
3. Kies **Sleutel toevoegen**.
4. Om te controleren open je het menu **Meer** van de sleutel en kies je **Sleutel testen**. Casama doet een aanroep van één token en toont **Sleutel werkt** met het model en de tijd die het kostte.

Elke sleutel toont **Werkt**, **Mislukt** of **Niet getest**. **Verwijderen** verwijdert een sleutel; bots die hem gebruiken, stoppen met werken totdat je ze een andere sleutel geeft.

Deze aanbieders kunnen een bot laten draaien:

| Aanbieder | Opmerkingen |
| --- | --- |
| OpenRouter | Aanbevolen. Met één sleutel bereik je modellen van veel aanbieders. |
| OpenAI | Je eerste OpenAI-sleutel geeft de werkruimte ook embeddings voor het zoeken in geheugen en kennis. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| OpenAI-compatibele server | Ollama, LM Studio, vLLM of elke server met een API in OpenAI-stijl. Vereist een **Basis-URL**. De aanroepen worden in Gebruik vastgelegd voor $0. Zie [Lokale modellen](#local-models). |
| ChatGPT | Je ChatGPT-abonnement, gekoppeld door in te loggen in plaats van met een sleutel. Zie hieronder. |

Hetzelfde scherm accepteert ook sleutels die bots andere mogelijkheden geven maar geen bot kunnen laten draaien: Brave Search, Tavily, Parallel en Serper (zoeken op het web; je eigen sleutel wordt eerst geprobeerd, daarna de zoekfunctie van de server), Treg (betaalde gegevens), en Google Maps en Mapbox (reistijden). Afbeeldingen draaien op een OpenRouter-sleutel, net als video, voorlezen en dicteren. Een Google AI-sleutel is alleen voor live gesprekken.

Vanuit de CLI: `casama credential add --provider openrouter --label Default`.

## Lokale modellen

Een model op je eigen computer of netwerk (Ollama, LM Studio, vLLM) laat je bots gratis draaien, op een zelf gehoste server. Voeg het toe als **OpenAI-compatibele server** met zijn basis-URL, bijvoorbeeld `http://127.0.0.1:11434/v1` voor Ollama op dezelfde machine.

- **Afbeeldingen:** open modellen die afbeeldingen lezen, worden herkend aan hun naam (Gemma 3 en 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral en andere), zodat de afbeeldingen die je stuurt ze bereiken. Markeer elk ander model bij zijn sleutel: `casama credential set <id> --vision-model my-model`.
- **Zoeken in het geheugen:** haal een embeddingmodel op en noem het bij de sleutel, en het zoeken in geheugen en kennis werkt op betekenis op je eigen machine: `ollama pull embeddinggemma`, daarna `casama credential set <id> --embedding-model embeddinggemma`. Zonder embeddingmodel zoekt het op woorden.
- **Wat nog internet of een andere sleutel nodig heeft:** webpagina's en zoeken, cloud-apps, chatapps, pushmeldingen naar je telefoon, afbeeldingen en video maken, voorlezen en dicteren (een OpenRouter-sleutel) en live gesprekken (een Google AI-sleutel).
- **Snelheid:** bij elk antwoord worden de instructies en tools van de bot meegestuurd, een paar duizend tokens. Op een laptop doet een model van 12B er een minuut of langer over per antwoord.

## Een ChatGPT-abonnement koppelen

Met een geschikt ChatGPT-abonnement kun je je bots op dat abonnement laten draaien in plaats van op een API-sleutel. Hun modelaanroepen tellen mee voor de limieten van je abonnement, en alleen jij kunt het gebruiken.

1. Open de desktop-app (macOS, Windows of Linux).
2. Ga naar **Instellingen** → **Modelsleutels** en kies **Doorgaan met ChatGPT**.
3. Log in bij ChatGPT in je browser en sta het gebruik van het abonnement toe. De sleutel verschijnt als **ChatGPT-abonnement**.

Voer vanuit de CLI in plaats daarvan `casama credential chatgpt` uit. Telefoons en de web-app kunnen het inloggen niet starten, omdat OpenAI alleen terugkeert naar een adres op dezelfde computer; ze verwijzen je naar de desktop-app of de CLI.

Hoe een ChatGPT-abonnement in Casama werkt:

- **Alleen jij kunt het gebruiken.** Een uitvoering gebruikt je abonnement alleen als hij voor jou handelt: een bericht dat je stuurde, een routine die je maakte, of werk dat daaruit is gestart. Bij de uitvoeringen van anderen gaat de bot door naar zijn volgende model, of mislukt de uitvoering met een bericht dat het abonnement niet van hen is.
- **Abonnementslimieten.** Als je de limiet van je abonnement bereikt, stopt de uitvoering. Om in plaats daarvan door te gaan op het volgende model van de bot (wat geld kan kosten), zet je **Het volgende model van de bot gebruiken bij de limiet van mijn abonnement** aan in het menu van de sleutel. De chat toont “Overgeschakeld naar het volgende model” als dat gebeurt.
- **Kosten.** Het gebruik van het abonnement wordt in Gebruik vastgelegd voor $0.
- **Status.** De sleutel toont **Verbonden**, **Abonnementsgebruik uit** (je bent ingelogd maar hebt het gebruik van het abonnement niet toegestaan) of **Opnieuw inloggen** (het inloggen werkt niet meer; gebruik **Opnieuw koppelen** vanuit de desktop-app).
- **Gebruik beheren** opent je ChatGPT-instellingen. **Verwijderen** trekt ook het inloggen in.
- Het abonnement levert geen embeddings. Zonder OpenAI API-sleutel (of een OpenAI-compatibele sleutel met een embeddingmodel dat via de API is ingesteld) gebruikt het zoeken in geheugen en kennis alleen full-text matching, tenzij de server een gedeelde OpenRouter-sleutel heeft.

Zelf gehoste servers bieden standaard inloggen met ChatGPT aan; servers met facturering aan doen dat niet. De beheerder van de server regelt dit met `CHATGPT_SIGN_IN` (zie [Configuratie](/self-hosting/configuration)).

## Een model kiezen

Op een zelf gehoste server opent het veld **Model** **Kies een model**, een doorzoekbare lijst van de modellen die de geselecteerde sleutel kan gebruiken. Casama Cloud toont geen modelvelden.

- **Aanbevolen** modellen staan eerst, dan **Alle modellen**.
- De lijst komt live van de aanbieder: de catalogus van OpenRouter; de modellijsten van OpenAI, xAI, Anthropic en Google; of `<base URL>/models` op een OpenAI-compatibele server. Embedding-, afbeeldings-, audio- en batchmodellen blijven weg. Lijsten worden 10 minuten in de cache bewaard.
- Als de aanbieder niet bereikbaar is, zie je “Voorgestelde modellen worden getoond” met de reden.
- Je kunt altijd een willekeurige model-id typen en **Gebruik “…”** kiezen.

Om het model van een bot later te wijzigen, open je zijn profiel en wijzig je **Modelsleutel** of **Model**, en kies je **Wijzigingen opslaan**.

### Het standaardmodel

Overal waar Casama een model voorstelt, gebruikt het:

| Sleutel | Standaardmodel | Model-id |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Andere aanbieders hebben geen standaard, dus je kiest zelf een model. Casama vervangt nooit een model dat je hebt gekozen. Een serverbeheerder kan de suggesties wijzigen met `DEFAULT_MODEL_OPENROUTER` en `DEFAULT_MODEL_OPENAI`.

Deze ingebouwde standaardmodellen draaien met **gemiddelde** redeneerinspanning, tenzij de bot een andere instelt. Via de API accepteert elke modelkeuze een optionele `reasoning_effort`: `none`, `low`, `medium`, `high`, `xhigh` of `max`.

### Terugval- en goedkope modellen

Elke bot heeft een hoofdmodel, tot vijf terugvalmodellen op volgorde en een optioneel goedkoop model.

- **Terugvalmodellen** nemen het over als een modelaanroep mislukt met een fout die het opnieuw proberen waard is (snelheidslimieten, fouten van de aanbieder, of geen antwoord binnen 60 seconden) voordat een antwoord is begonnen.
- **Het goedkope model** doet interne stappen: geheugen uitlezen, gespreksamenvattingen en titels. Zonder zo'n model gebruikt Casama het kleine model van dezelfde aanbieder, met het hoofdmodel als terugval: DeepSeek V4.1 Flash 1017 op OpenRouter, GPT-6 Luna op OpenAI, Claude Haiku 5.5 op Anthropic en Gemini 3.5 Flash-Lite op Google. Andere aanbieders gebruiken het hoofdmodel.

Stel terugvalmodellen en het goedkope model in met `casama bot create` of de API (`model_policy`).

## Persoonlijkheden en starterbots

Een persoonlijkheid vult met één tik de naam, mascotte en instructies van een bot in. Je kunt alles aanpassen, zowel voor als na het maken van de bot. Sommige persoonlijkheden brengen ook skills of routines mee.

1. Tik in het scherm **Nieuwe bot** op een snelle keuze onder **Persoonlijkheid**, of op **Alles bekijken**.
2. Zoek of blader in **Kies een persoonlijkheid** per groep, en kies **Voorbeeld** om de **Instructies** van een persoonlijkheid te lezen en **Probeer te vragen**.
3. Kies **Gebruik …**.

Om de instructies van een bestaande bot te vervangen, open je zijn profiel en kies je **Een persoonlijkheid laden**. Alleen de instructies veranderen; skills en routines blijven zoals ze zijn.

| Groep | Persoonlijkheden |
| --- | --- |
| Werk | Persoonlijke assistent (Casama), Assistent, Briefing (routine voor de ochtendbriefing), Support, Verkoop, Product, Ops (routine voor een uurlijkse gezondheidscheck), Inbox-triage (routine voor de inbox op werkdagochtenden), Outbound-prospector, Recruitment-screener, Coördinator |
| Onderzoek | Onderzoeker (skill research-report), Analist, Tutor |
| Bouwen | Codeur (skill code-change), QA, Ontwerper, Bugtriage |
| Creëren | Schrijver, Marketeer, Social (routine voor een wekelijks contentplan), Vertaler |
| Leven | Reizen, Budget, Coach, Chef, Uitgaven-matcher |

**Persoonlijke assistent** staat overal eerst: het is Casama zelf, de alles-in-één-assistent voor e-mail en agenda, onderzoek, boodschappen, plannen en dingen om te maken, en de bot die hij maakt heet Casama. Elke andere persoonlijkheid vult een eigen voornaam in, zoals Anna voor Assistent of Rome voor Reizen, en geen twee persoonlijkheden van Casama delen er een.

De Coördinator plant grotere klussen, splitst ze op in tickets en geeft ze door aan andere bots. Zie [Bots die samenwerken](/guide/bots-together).

Meer persoonlijkheden komen uit de [open galerij](https://gallery.casama.ai/#bot), zoals Studiemaatje en Huisorganizer, en tonen **Door** wie ze heeft gemaakt. Nieuwe verschijnen zonder app-update. Iedereen kan er een voorstellen via een pull request naar [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); een persoonlijkheid uit de galerij vraagt eerst, in elk geval vóór riskante acties.

## Je eerste bot

Als je voor het eerst inlogt en nog niet bij een werkruimte hoort, vraagt Casama eerst **Hoe moeten bots je noemen?** Daarna maakt het een werkruimte met jouw naam (“ruimte van &lt;je naam&gt;”) en een privébot genaamd Casama, en opent de chat ervan. Hij begint met de instructies van de persoonlijkheid **Persoonlijke assistent**, die je kunt aanpassen zoals die van elke bot. Mensen die via een uitnodiging binnenkomen, slaan dit over. Om stap voor stap zelf een werkruimte te maken of eraan deel te nemen en een sleutel toe te voegen, kies je **Handmatig instellen** terwijl de ruimte wordt gemaakt.

De chat opent leeg, op dezelfde manier als bij een nieuwe bot: “Zeg hallo tegen Casama.”, tegels om **je apps te koppelen** en een paar startverzoeken waarop je kunt tikken. Deze chat is het [Algemeen](/guide/chat)-gesprek van je bot, waar ook zijn briefings en suggesties terechtkomen.

- Op Casama Cloud heeft de bot al een model. Op een zelf gehoste server gebruikt hij de eerste sleutel met een standaardmodel. Heb je nog geen sleutel, voeg er dan eerst een toe in **Instellingen** → **Modelsleutels**; anders mislukt je eerste bericht met een knop **Een modelsleutel toevoegen**.
- De eerste bot begint met [tussentijdse berichten](/guide/routines#check-ins) aan, zodat hij contact kan opnemen als er iets op jou wacht.
- Doe het [setupgesprek](#the-setup-interview) wanneer je maar wilt, zodat de bot zelf zijn instructies, routines en koppelingen voorstelt.

## Het setupgesprek

Het setupgesprek is een paar snelle vragen, waarna de bot zijn eigen instructies, routines en de accounts om te koppelen voorstelt. Een nieuwe bot opent direct in een lege chat, dus je kunt gewoon beginnen met typen; doe het gesprek wanneer je wilt.

1. Open het profiel van de bot en kies **Configuratie opnieuw uitvoeren** (onder **Geavanceerd**).
2. Beantwoord drie tot zes vragen op interactieve kaarten: het werk, hoe je dingen graag geschreven ziet, de tools en accounts die hij moet gebruiken en eventuele schema's.
3. Bekijk het voorstel op de goedkeuringskaart: nieuwe instructies, maximaal vijf herinneringen, maximaal vijf routines (gepland in jouw tijdzone) en de koppelingen om toe te voegen.
4. Keur het goed. De bot kan niet voor jou inloggen bij accounts, dus hij vertelt je welke je moet koppelen.

Je kunt het zo vaak doen als je wilt. Bots die door andere bots zijn gemaakt, beginnen ook met een openstaande setup.

::: tip
Het voorstel heeft hoog risico, dus het wacht op jou onder **Vragen vóór elke actie** en **Vragen bij risicovolle acties**. Een bot die op **Zelfstandig handelen** staat, past het toe zonder te vragen.
:::

## Botprofiel

Open de chat van een bot en tik op zijn naam, of kies **Meer** (de knop **…**) en dan **Botprofiel**. Wijzig de naam, het pictogram, de instructies, het model (alleen bij zelf hosten) of de autonomie en kies dan **Wijzigingen opslaan**.

### Geef je bot een afbeelding

Een bot kan elke afbeelding gebruiken: een foto, het logo van je team, een personage dat je hebt getekend, of een afbeelding die Casama voor hem tekent.

1. Tik op het profiel van de bot op zijn grote afbeelding bovenaan (met een camerabadge), of tik op **Afbeelding**, de eerste keuze onder **Pictogram**.
2. Kies **Foto maken** (telefoons), **Foto kiezen**, **Afbeelding plakken** (als er een op het klembord staat) of **Maak er een met AI**.
3. Verplaats en schaal de afbeelding onder het kader. Sleep om te verplaatsen; knijp, scrol of gebruik de schuifregelaar om te zoomen; tik twee keer om in te zoomen op een plek. **Roteren** en **Spiegelen** staan in de werkbalk, en **Herstellen** zet alles terug. De kleine voorbeelden tonen hoe het eruitziet in de zijbalk, in licht en donker, terwijl je het verplaatst.
4. Kies **Klaar**. De nieuwe afbeelding verschijnt meteen; met **Ongedaan maken** in het bericht zet je de oude terug.

Meer manieren:

- **Sleep een afbeelding** vanaf je bureaublad naar de afbeelding van de bot (Mac, Windows, Linux, de web-app en iPad).
- **Plakken**: tik op de afbeelding van de bot en druk dan op Cmd+V (Ctrl+V op Windows en Linux).
- **Vanuit een chat of de Bibliotheek**: open een afbeelding en kies **Gebruiken als afbeelding van Ada** (of **Gebruiken als afbeelding van een bot** om de bot te kiezen).
- **Vraag het de bot**: “gebruik deze afbeelding als je afbeelding” met een afbeelding in de chat, of “teken zelf een nieuwe afbeelding”. Dat kan alleen voor iemand die de bot beheert, en met “ongedaan maken” ga je terug.

Het scherm toont ook de **Recente** afbeeldingen van de bot (met één tik schakel je terug), **Opnieuw bijsnijden** (opent de afbeelding zoals ze was vóór het bijsnijden, waar je het kader had gelaten) en **Afbeelding verwijderen**, dat teruggaat naar de mascotte die hij eerder had, of naar zijn initialen.

Afbeeldingen met doorzichtige delen, zoals logo's, kunnen kleiner in het kader staan. Kies onder **Achtergrond** **Geen** (geen tegel, zoals bij een mascotte), de eigen kleur van de bot, **Wit** of **Zwart**.

**Maak er een met AI** biedt stijlen zoals **Casama Cloud** (een nieuwe wolkenmascotte), **Zachte 3D**, **Aquarel**, **Plat pictogram**, **Pixelart**, **Lijntekening** en **Foto**. Beschrijf wat erop staat, of laat het leeg en Casama bedenkt het aan de hand van de naam en instructies van de bot. Elke tik tekent er twee; elke kost evenveel beeldcredits als elke afbeelding die Casama maakt, na dezelfde veiligheidscontrole.

De kleuren van de bot (in de chat, bij gesprekken, in widgets) komen uit zijn afbeelding. De afbeelding van een bot blijft in zijn werkruimte: een sjabloon, pakket of A2A-kaart van de bot gebruikt in plaats daarvan de mascotte die hij eerder had. Maximaal 20 nieuwe afbeeldingen per dag per bot.

Tegels bovenaan openen de **Computer**, het **Geheugen**, de **Routines**, de **Apps** (welke integraties van de werkruimte hij mag gebruiken) en de **Bibliotheek** van de bot (alles wat hij maakte; zie [Bibliotheek](/guide/library)). Daaronder:

| Rij | Wat het doet |
| --- | --- |
| **Map** | Groepeert bots in de zijbalk. |
| **Delen** | Wie ermee kan chatten, het kan bewerken of beheren. Zie [Sjablonen, delen en importeren](/guide/sharing). |
| **Computer** | Welke computer de bot gebruikt. **Automatisch** betekent zijn privécomputer als hij die heeft, anders de teamcomputer. |
| **Stem** | Zijn voorleesstem en de tools die hij heeft tijdens gesprekken. Zie [Spraak en gesprekken](/guide/voice). |
| **Kennis** | Documenten die de bot kan doorzoeken en citeren. Zie [Geheugen en kennis](/guide/memory). |
| **Tussentijdse berichten**, **Meldingen van deze bot** | Zijn ochtendbriefing en suggesties, en zijn stille uren. |

Onder **Geavanceerd**:

| Rij | Wat het doet |
| --- | --- |
| **Actieregels**, **Melders** | Wat de bot mag doen zonder te vragen, en waar hij een oogje op houdt. |
| **Plug-ins** | Skills en tools uit plug-inpakketten. Zie [Plug-ins](/develop/plugins). |
| **Chatapps**, **Gekoppelde bots**, **Publiceren als A2A-agent** | Externe chatapps, bots van vertrouwde contacten en externe agents. |
| **Delen als sjabloon** | Een bestand of link met zijn instructies, skills en routines. |
| **Activiteit** | Elke uitvoering, stap voor stap. |
| **Stappenreeksen** | Opgenomen stappen die de bot zonder nadenken uitvoert. Zie [Aanleren door te laten zien](/guide/teach#replays). |
| **Instellingengeschiedenis** | Elke wijziging aan zijn instellingen en wie haar maakte, met **Deze instellingen herstellen**. |
| **Configuratie opnieuw uitvoeren** | Start een nieuw setupgesprek. |

Onderaan:

| Rij | Wat het doet |
| --- | --- |
| **Alle chats verwijderen** | Verwijdert elke chat met de bot die je mag verwijderen. Groepschats en chats waarin hij aan het werk is, blijven staan, net als zijn herinneringen, gebruiksgegevens en wat hij maakte. Zie [Een chat verwijderen](/guide/chat#delete-a-chat). |
| **Bot archiveren** | Haalt hem uit de zijbalk en stopt zijn uitvoeringen. Zijn chats en geschiedenis blijven bewaard; haal hem terug via **Toevoegen** → **Gearchiveerde bots**. |

## Budgetten en uitvoeringslimieten

Elke uitvoering wordt bij de start en vóór elke modelstap aan zijn limieten getoetst. Een uitvoering die een limiet raakt, stopt, mislukt met een duidelijk bericht en behoudt alles wat hij tot dan toe deed.

| Limiet | Standaard | Foutcode |
| --- | --- | --- |
| Kosten van één uitvoering | $1 | `budget_exceeded` |
| De kosten van een bot per dag (UTC) | $10 | `daily_budget_exceeded` |
| Maandelijks kostenquotum van de werkruimte | Geen | `quota_exceeded` |
| Modelstappen in één uitvoering | Per abonnement (Gratis 40, Plus 60, Pro 100, Max 150; 100 bij zelf hosten) | `max_steps_exceeded` |
| Tijd voor één uitvoering | 30 minuten | `wall_time_exceeded` |
| Geen model ingesteld | | `no_model_configured` |

Bij gehoste abonnementen kan een uitvoering ook stoppen met `out_of_credits` of `computer_hours_exceeded`. Zie [Gebruik, budgetten en abonnementen](/guide/usage) voor quota en uitgaven.

Als een chatuitvoering zonder stappen of tijd komt te zitten, wordt de bot niet stil: hij antwoordt nog één keer, zonder tools, met wat hij heeft klaargekregen, wat hem blokkeerde en wat hij voorstelt.

Tijd die je hem laat wachten (op een goedkeuring, een geheim of een overname) telt niet mee voor de 30 minuten. Omdat de controle tussen stappen draait, kan één stap een uitvoering iets over zijn limiet laten gaan. De kosten van een bot van vandaag staan op zijn kaart in de botlijst.

## Hoe bots tools laden

Een bot met veel integraties kan honderden tools hebben. Elke definitie bij elke aanroep meesturen kost tokens, dus als een bot meer dan 30 tools beschikbaar heeft, begint hij met zijn kerntools (geheugen, skills, taken, meldingen, kaarten en setup) plus een index van één regel van de andere toolgroepen. Hij laadt een groep als hij die nodig heeft en houdt hem voor de rest van de uitvoering.

Je ziet dit mogelijk als een stap in de chat. Verder verandert er niets: de bot kan nog steeds elke tool gebruiken die hij mag gebruiken. Serverbeheerders kunnen de drempel wijzigen met `LAZY_TOOLS_THRESHOLD` (`0` zet hem uit).

## Bots die hun eigen setup aanpassen

Vraag een bot om een nieuwe mogelijkheid en hij kan die vaak zelf instellen. Alles waarmee hij meer kan bereiken, toont je eerst altijd een goedkeuringskaart, welke autonomie of regels hij ook heeft. Alles wat hem alleen voorzichtiger of stiller maakt, gebeurt meteen.

| Een bot kan | Hoe hij vraagt |
| --- | --- |
| Een MCP-server voor zichzelf toevoegen: een externe via zijn https-adres, of een die hij op zijn eigen computer draait met een opdracht zoals `npx -y some-mcp-server` | Vraagt altijd |
| Een app aanbieden die niet is ingebouwd, via zijn MCP-server (hij kan er een opzoeken in het openbare MCP-register) | Toont een kaart met **Koppelen**. Daar log je in of plak je een sleutel. Zie [Apps die niet in de catalogus staan](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Beginnen met het gebruik van een van de koppelingen van de werkruimte, eventueel met slechts een deel van de tools | Vraagt altijd |
| Een plug-in voorstellen | Toont een kaart die het installatiescherm van de plug-in opent, waar je hem bekijkt en eventuele sleutels invult |
| Een nieuwe stijl voor de app voorstellen (een thema, kleuren, lettertypen, licht of donker) | Toont een kaart. **Toepassen** wijzigt de stijl alleen op dat apparaat, met **Ongedaan maken** |
| Een actieregel voor zichzelf toevoegen | **Mij eerst vragen** en **Aan mij overdragen** gelden meteen. Regels met **Doorgaan** vragen altijd, en hij kan nooit betalingen of inloggen toestaan |
| Een website of GitHub-repository aan zijn kennis toevoegen | Zoals elke andere actie met gemiddeld risico |
| Je geen meldingen meer sturen, of eigen stille uren instellen | Stiller gaat meteen in. Teruggaan naar je gebruikelijke uren vraagt eerst |
| Een server die hij heeft toegevoegd verwijderen, een koppeling niet meer gebruiken, zijn eigen kennis verwijderen | Vraagt nooit |

Een sleutel voor een server wordt ingevoerd als `{{secret:NAME}}` uit **Instellingen** → **Geavanceerd** → **Geheimen**. Als het geheim nog niet bestaat, vraagt de bot er eerst in de chat naar, en het moet zijn toegestaan voor de host van de server. Nieuwe tools komen beschikbaar vanaf het volgende bericht van de bot.

Bots kunnen geen facturering, leden, versleutelingssleutels, geheimen, delen of hun eigen autonomie of budget wijzigen.

## Beperkingen

- Een bot bewaart een eigen kopie van een sleutel die hij aan een server geeft. Als je het geheim later wijzigt, verwijder je de server en laat je de bot hem opnieuw toevoegen.
- Een server die een bot op zijn computer draait, accepteert alleen gewone instellingen, geen geheimen. Gebruik een plug-in voor een server die een sleutel nodig heeft.
- De app heeft geen velden voor budgetten, terugvalmodellen, het goedkope model of redeneerinspanning. Stel ze in met `casama bot create` als je de bot maakt, of via de API. Een bot kan ook het budget van een andere bot wijzigen met zijn tool `bots.update`, maar nooit hoger dan zijn eigen budget.
- Inloggen met ChatGPT werkt alleen vanuit de desktop-app of de CLI. Gehost Casama heeft de goedkeuring van OpenAI nodig voordat het dit kan aanbieden.

## Gerelateerd

- [Chatten met een bot](/guide/chat)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Gebruik, budgetten en abonnementen](/guide/usage)
- [Sjablonen, delen en importeren](/guide/sharing)
- [CLI](/develop/cli)
