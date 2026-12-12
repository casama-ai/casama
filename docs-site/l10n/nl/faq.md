---
description: "Antwoorden op veelgestelde vragen over Casama: wat bots zijn, prijzen en abonnementen, privacy, welke AI-modellen het gebruikt, zelf hosten, apps en goedkeuringen."
---

# Veelgestelde vragen

## Aan de slag

### Wat is Casama?

Casama geeft je AI-collega's, bots genoemd, die doorwerken nadat je de chat sluit. Elke bot heeft eigen instructies, een eigen geheugen, eigen skills en een afgeschermde Linux-computer. Een bot kan onderzoek doen, schrijven, code maken, browsen en taken volgens een schema uitvoeren, en vraagt het eerst als iets riskant is.

Je kunt Casama gebruiken op Casama Cloud, de gehoste dienst, of het geheel gratis op je eigen server draaien. Zie [Wat is Casama](/introduction).

### Waarin verschilt Casama van een chatassistent?

Een chatassistent antwoordt in een tekstvak terwijl jij toekijkt. Een Casama-bot heeft een eigen computer, je tools, een geheugen en een schema, en doet het werk dus zelf: het formulier invullen, de e-mail opstellen, de pagina bouwen. Daarna komt de bot terug als het klaar is of als hij je nodig heeft.

Een bot werkt volgens schema's en op triggers als je er niet bent, neemt zelf het initiatief met een ochtendbriefing en suggesties, gebruikt je tools via koppelingen en vraagt het eerst voordat er iets riskants gebeurt. Wat een bot maakt, vind je in de [Bibliotheek](/guide/library). Je kunt Casama ook zelf draaien, met elk model.

### Wat kan mijn eerste bot op dag één?

Als je voor het eerst inlogt, vraagt Casama hoe de bots je moeten noemen. Daarna maakt Casama een werkruimte met jouw naam en een persoonlijke bot genaamd Casama, en opent de chat ervan. Op Casama Cloud heeft de bot al een model, dus je kunt meteen aan de slag. De chat begint met tegels om **je apps te koppelen** en een paar startverzoeken waarop je kunt tikken.

De bot kan zijn computer gebruiken om onderzoek te doen, te schrijven, code te maken en bestanden te bewaren, pagina's en documenten te maken, en herinneringen en routines in te stellen met een gewoon verzoek zoals “Herinner me over 20 minuten om Ana te bellen”. Tussentijdse berichten staan aan: elke ochtend stuurt de bot een briefing en overdag doet hij suggesties die je accepteert of negeert. Zie [Je eerste bot](/guide/bots#your-first-bot).

### Op welke apparaten kan ik het gebruiken?

Er zijn apps voor iPhone, iPad, Android, Mac, Windows en Linux, en een web-app op [app.casama.ai](https://app.casama.ai). De `casama`-CLI werkt in de terminal en in scripts: installeer hem met `brew install stackwares/tap/casama` of download hem van de [releasepagina](https://github.com/casama-ai/casama-releases/releases).

Je kunt je bots ook bereiken via chatapps zoals Slack, Telegram en WhatsApp, en vanuit AI-codeertools via MCP. Een paar dingen vragen om de desktop-app: inloggen met een ChatGPT-abonnement, je eigen computer uitlenen aan bots en iMessage, dat een Mac nodig heeft. Zie [Snelstart](/quick-start).

### Moet ik de Mac-app van de website halen of uit de Mac App Store?

Download hem van de website ([casama.ai/download](https://casama.ai/download)), tenzij je liever de App Store gebruikt. De versie van de website kan alles. Apple verplicht in de App Store een sandbox, die een app binnen zijn eigen afgeschermde omgeving houdt. Daarom mist de App Store-versie de functies die buiten de app reiken:

| | Van de website | Mac App Store |
| --- | --- | --- |
| Chat, bots, spraak, widgets, meldingen | Ja | Ja |
| Bots je Mac laten gebruiken (terminal, bestanden, browser, desktop-apps) | Ja | Nee |
| Coding agents en lokale MCP-servers op je Mac | Ja | Nee |
| Je eigen Casama-server draaien op deze Mac (**Uitvoeren op deze Mac**) | Ja | Nee |
| Snelle vraag leest het voorste venster en je selectie | Ja | Nee |
| Mappen in de gaten houden voor nieuwe bestanden | Ja | Nee |
| Updates | De app werkt zichzelf bij | Via de App Store |
| Hoe je betaalt | Web-checkout | In-app aankoop (in de VS ook een link naar de web-checkout) |

Je account, bots en chats staan op de server, dus je kunt later overstappen: installeer de andere versie en log in. Een abonnement dat je in de ene versie hebt gekocht, blijft bij de winkel waar je het hebt gekocht. Ga voor beheren of opzeggen terug naar die winkel (zie [Waar betaal ik?](#where-do-i-pay)).

### Welke talen ondersteunt Casama?

De apps zijn voorlopig alleen in het Engels.

### Heb ik technische kennis nodig?

Niet voor Casama Cloud. Log in met Google, Apple of je e-mailadres en vraag een bot in gewone woorden om wat je nodig hebt. De bot zet zelf routines op als je erom vraagt, en de meeste apps koppel je met één keer inloggen. Voor sommige chatapps plak je sleutels uit de ontwikkelaarsinstellingen van die app.

Casama zelf draaien vraagt iets meer: je hebt Docker nodig, al zetten de desktop-apps dat met één klik voor je klaar. Zie [Zelf hosten](/self-hosting/).

### Is Casama open source?

Ja, deels. De apps van Casama, `computerd`, de SDK's, de CLI en de MCP-server zijn open source (AGPL-3.0 en Apache-2.0), net als alles wat bepaalt wat een bot mag doen: de veiligheidsregels, de computer van de bot en de netwerkbescherming. Casama Cloud draait op de Casama Engine, die niet open source is. Als je een AGPL-onderdeel aanpast en anderen het laat gebruiken, deel je je wijzigingen ook onder AGPL-3.0. Een commerciële licentie is beschikbaar. De code staat op [GitHub](https://github.com/casama-ai/casama). Zie [Open source](https://casama.ai/open-source) en [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Hoe meld ik me aan?

Haal de app op via [casama.ai/download](https://casama.ai/download) (of open [app.casama.ai](https://app.casama.ai)) en ga verder met Google, Apple of je e-mailadres. Er is geen wachtlijst en je hebt geen uitnodiging nodig. Je kunt ook beginnen via Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), e-mail (**get@casama.app**) of Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Zie [Aanmelden](/guide/getting-an-invite).

### Ik heb een uitnodigingscode. Wat nu?

Open de uitnodigingslink van je vriend, of vul de code in op [casama.ai/waitlist](https://casama.ai/waitlist) met je e-mailadres. Meld je daarna aan met dat adres. Google, Apple en de e-maillink werken allemaal, zolang het maar hetzelfde adres is. Jij en je vriend krijgen allebei credits na je eerste chat. Je kunt je code ook sturen naar [@casama_ai_bot](https://t.me/casama_ai_bot) op Telegram of in het onderwerp van een e-mail naar **get@casama.app** zetten.

## Abonnementen en facturering

### Is het gratis?

Zelf hosten is gratis voor persoonlijk gebruik door één persoon; een bedrijf heeft een betaalde [licentie](/self-hosting/licenses) nodig. Je betaalt je modelaanbieder en je server. Een lokaal model kost niets aan modelkosten. [Casama Link](/self-hosting/remote-access), waarmee een server op je eigen computer op je telefoon verschijnt, is ook gratis.

Casama Cloud, de gehoste dienst, heeft een Gratis-abonnement dat niet afloopt: elke maand $1 aan credits, 3 bots en één cloudcomputer met 5 uur computertijd. Drie betaalde abonnementen voegen meer toe. Zie [Gebruik, budgetten en abonnementen](/guide/usage).

### Welke abonnementen zijn er en wat kosten ze?

Casama Cloud heeft vier abonnementen:

- **Gratis**: $0. $1 aan credits per maand, 3 bots, 1 computer, 5 computeruren per maand, 1 persoon, 1 GB Bibliotheekopslag.
- **Plus**: $15 per maand of $150 per jaar. $5 aan credits per maand, 10 bots, 2 computers, 30 computeruren, 1 persoon, 10 GB.
- **Pro**: $49 per maand of $490 per jaar. $15 aan credits per maand, onbeperkt bots, 5 computers, 100 computeruren, 3 mensen, 50 GB.
- **Max**: $99 per maand of $899 per jaar. $30 aan credits per maand, onbeperkt bots, 10 computers, 300 computeruren, 10 mensen, 200 GB.

Plus, Pro en Max kun je ook per week betalen: $7,99, $19,99 en $39,99, met elke week een kwart van de maandelijkse credits.

Grotere abonnementen krijgen ook krachtigere computers. Abonnementen kunnen wijzigen, dus **Instellingen → Facturering** toont altijd de actuele. Zie [Prijzen](https://casama.ai/pricing) en [Abonnementen](/guide/usage#plans).

### Waar betaal ik credits voor?

Op Casama Cloud is een credit een dollar. Credits betalen alles wat elke keer geld kost als een bot aan het werk is: AI-modellen, cloudcomputertijd boven de uren van je abonnement, spraakgesprekken, beeld en video, voorlezen en dicteren, apps die via het eigen koppelaccount van Casama zijn gekoppeld, en betaalde gegevensopzoekingen, waarbij de bot altijd eerst vraagt en de prijs toont.

Een uitvoering die op je goedkeuring wacht, of een computer die slaapt, kost niets. Een uitvoering die mislukt door Casama of een modelaanbieder kost geen modelcredits. Een zelf gehoste server gebruikt geen credits: je betaalt je aanbieders rechtstreeks.

Credits horen bij de werkruimte. De inbegrepen credits van een maand blijven geldig tot het einde van de volgende maand, en op het web gekochte creditpakketten en beloningen blijven 12 maanden geldig. Creditpakketten die in de App Store of Google Play zijn gekocht, verlopen nooit. Credits die het eerst verlopen, worden het eerst opgemaakt. Zie [Credits](/guide/usage#credits).

### Wat gebeurt er als mijn credits op zijn?

Bots starten geen nieuw betaald werk meer en vertellen je waarom. Er wordt niets in rekening gebracht zonder dat je een creditpakket koopt of van abonnement wisselt. Met een betaald abonnement kun je pakketten van $10 of $25 aan credits kopen. In het Gratis-abonnement toont de betaalmuur de betaalde abonnementen.

Elk abonnement heeft ook een daglimiet voor wat Casama Cloud per dag voor je uitgeeft ($0,25 bij Gratis, $5 bij Plus, $10 bij Pro en $25 bij Max), die om middernacht UTC reset, en een aantal computeruren per maand. Als de uren op zijn, stoppen alleen de computers van de bots; chatten blijft werken op credits. Zodra het saldo van een werkruimte onder $1 zakt, krijgen de eigenaren een melding, hoogstens één keer per week. Zie [Als een uitvoering een limiet raakt](/guide/usage#when-a-run-hits-a-limit).

### Kan ik beperken wat een bot uitgeeft?

Ja. Elke bot heeft een budget per uitvoering (standaard $1) en per dag (standaard $10). Zodra een uitvoering het budget bereikt, stopt die en laat de bot het je weten. Het scherm **Gebruik** toont uitgaven per bot, per model, per dag en per herkomst van het werk, en **Instellingen > Gebruik tonen bij antwoorden** zet de kosten onder elk antwoord. Zie [Botbudgetten](/guide/usage#bot-budgets).

### Is er een gratis proefperiode?

Pro is 7 dagen gratis, één keer per persoon, als je nog nooit een abonnement hebt gehad. Tijdens de proefperiode krijgt de werkruimte $2 aan credits en 10 computeruren; de eerste betaling vult de maand aan tot $15.

Eén keer per persoon betekent één keer per e-mailinbox, dus accounts op dezelfde inbox delen de proefperiode, en een account verwijderen en je opnieuw aanmelden start die niet opnieuw. Zie [Abonnementen](/guide/usage#plans).

### Kan ik mensen aan mijn werkruimte toevoegen?

Pro bevat 3 mensen en Max bevat 10. Op het web kunnen Pro en Max meer mensen toevoegen voor $12 per maand per persoon ($120 per jaar). Gratis en Plus zijn voor één persoon, de eigenaar, dus om iemand uit te nodigen heb je Pro of Max nodig. Zie [Werkruimtes en teams](/guide/workspaces).

### Waar betaal ik?

Dat hangt af van waar je de app gebruikt. Op iPhone, iPad en in de Mac App Store-app betaal je met een in-app aankoop, en in de VS is er ook een link naar de web-checkout. Op Android betaal je via Google Play. Op het web, in Windows, op Linux en met de Mac-app van de website gebruik je de web-checkout.

Creditpakketten kosten op het web de nominale waarde en in de App Store en Google Play iets meer, omdat de winkels een deel inhouden. Apple, Google of Dodo Payments verwerken je kaartgegevens; Casama ziet nooit je kaartnummer. Zie [Waar je kunt kopen](/guide/usage#where-you-can-buy).

### Hoe zeg ik op?

Open **Instellingen → Facturering** en tik op **Abonnement beheren**. Een abonnement dat in een winkel is gekocht, wordt in die winkel beheerd en opgezegd: op iPhone via **Instellingen > Apple Account > Abonnementen** en op Android via **Play Store > Betalingen en abonnementen**.

Als je een winkelabonnement opzegt, houd je toegang tot het einde van de betaalde periode. Zie [Gebruik, budgetten en abonnementen](/guide/usage#where-you-can-buy).

### Kan ik mijn geld terugkrijgen?

Nee. Betalingen worden niet terugbetaald, behalve waar de wet of de regels van de winkel een terugbetaling verplichten. We betalen geen deels gebruikte periodes, ongebruikte credits of bedenktijd terug. Opzeggen stopt de volgende verlenging; bij winkelabonnementen houd je toegang tot het einde van de betaalde periode.

Aankopen in de App Store en Google Play worden gefactureerd door Apple en Google, die elke terugbetaling volgens hun eigen regels beoordelen. Als een betaling wordt terugbetaald of gestorneerd, eindigt het abonnement voor de betaalde periode en worden de credits die het die maand toevoegde teruggenomen. Bij een terugbetaald creditpakket worden de credits teruggenomen. Zie de [voorwaarden](https://casama.ai/terms#paid).

### Wat gebeurt er als ik downgrade?

Je werkruimte behoudt alles: bots, chats, bestanden en geheugen. Elke bot die je al hebt blijft werken op de credits van het nieuwe abonnement, ook als je meer bots hebt dan het abonnement bevat. Je kunt geen extra bot toevoegen of een gearchiveerde terughalen tot je onder het aantal van het abonnement zit of upgradet. Alleen het aantal cloudcomputers van het nieuwe abonnement start op, de oudste eerst, en tussentijdse berichten worden op dezelfde manier beperkt tot het aantal bots van het abonnement. Zie [Gebruik, budgetten en abonnementen](/guide/usage).

## Account en gegevens

### Wie kan mijn gegevens zien?

Op Casama Cloud worden je chats, herinneringen en bestanden gebruikt om Casama voor je te laten draaien. In een gedeelde werkruimte zien leden content volgens hun rol. Je gegevens onder Over jou, de feiten die bots over je leren en je apparaatgegevens blijven privé voor jou. Elke tabel gebruikt beveiliging op rijniveau, dus de ene werkruimte kan de gegevens van een andere niet lezen, en eigenaren van een werkruimte kunnen content versleuteld opslaan.

Op een zelf gehoste server kunnen alleen mensen met toegang tot je server je gegevens zien, en Casama ontvangt ze niet. Uit zichzelf stuurt de server alleen zijn [licentieverlenging](/self-hosting/what-goes-home); telemetrie blijft uit tenzij de eigenaar die aanzet. De officiële apps die met je server verbonden zijn, sturen alleen crashrapporten en één anonieme dagelijkse ping. Zie [Privacy en beveiliging](/guide/privacy).

### Worden mijn gegevens gebruikt om AI-modellen te trainen?

Nee. Je chats, herinneringen en bestanden worden alleen gebruikt om Casama voor je te laten draaien, en voor niets anders. We verkopen geen gegevens en tonen geen advertenties, en je eigen sleutels bereiken het model nooit.

Om je te antwoorden stuurt een bot het gesprek en de context die het nodig heeft naar het model waarop het draait. Modelaanbieders hebben hun eigen beleid voor de gegevens die ze ontvangen. Een lokaal model houdt alles op je eigen apparaat. Zie [Privacybeleid](https://casama.ai/privacy).

### Waar worden mijn gegevens opgeslagen?

Op Casama Cloud draaien de database en het inloggen op de eigen servers van Casama, met Cloudflare voor levering, bestandsopslag en bescherming tegen aanvallen. Modelverzoeken lopen via OpenRouter, en spraakgesprekken en voorlezen via Google. Casama is gevestigd in de Filipijnen, en sommige aanbieders verwerken gegevens in andere landen, waaronder de Verenigde Staten. Versleutelde back-ups worden 14 dagen bewaard.

Op een zelf gehoste server blijven je gegevens op je eigen server. Zie [Privacybeleid](https://casama.ai/privacy).

### Hoe exporteer ik mijn gegevens?

Open **Instellingen → Privacy** en tik op **Mijn gegevens exporteren**, of voer `casama account export` uit. Je krijgt een ZIP met JSON-bestanden met alles wat je kunt zien: bots, chats, herinneringen, skills, routines, gebruik en meer. Geheimen en sleutels staan er alleen met hun naam in.

De export bevat niet wat bots in de Bibliotheek hebben gemaakt; open of download dat vanuit de Bibliotheek. Een enkele chat kun je exporteren als Markdown of JSON. Zie [Je gegevens exporteren](/guide/privacy#export-your-data).

### Hoe verwijder ik mijn account?

Open **Instellingen → Privacy**, tik onder **Gevarenzone** op **Mijn account verwijderen** en typ ter bevestiging je e-mailadres. Je wordt overal tegelijk uitgelogd en de app toont de datum waarop je gegevens worden gewist. Op Casama Cloud is dat na een bedenktijd van 7 dagen.

Een werkruimte waarvan jij de enige eigenaar bent, wordt samen met je account verwijderd, ook als anderen haar gebruiken. De app heeft nog geen scherm om iemand anders eigenaar te maken, dus vraag eerst om hulp als de werkruimte moet blijven. Zie [Je account verwijderen](/guide/privacy#delete-your-account), en [casama.ai/delete-account](https://casama.ai/delete-account) om te verwijderen zonder de app.

### Wat gebeurt er als ik Casama niet meer gebruik?

Een werkruimte die 30 dagen door niemand wordt gebruikt, gaat rusten: routines en melders pauzeren en er wordt niets verwijderd. Zodra iemand terug is, wordt ze weer actief. Na 6 maanden zonder gebruik worden de opgeslagen bestanden van de cloudcomputers verwijderd, en na 12 maanden zonder dat je Casama gebruikt (24 als je ooit hebt betaald) wordt het account verwijderd. Je krijgt vóór elke stap een e-mail en een pushmelding, en betaalde abonnementen worden nooit aangeraakt. Zie [Inactieve accounts](/guide/privacy#inactive-accounts).

### Ziet het model mijn wachtwoorden en API-sleutels?

Nee. Geheimen staan in een kluis en worden ingevuld op het moment dat een tool ze gebruikt, binnen de computer of het verzoek. Ze worden uit logboeken gehaald en komen nooit in de invoer van het model terecht.

### Hoe houd ik mijn account veilig?

Zet inloggen in twee stappen aan met een authenticator-app, voeg een passkey toe om in te loggen met Face ID, een vingerafdruk of je schermvergrendeling, en zet de appvergrendeling aan zodat Casama je om te ontgrendelen vraagt als de app opent. Met **Riskante acties bevestigen** aan (de standaardinstelling) vraagt Casama je ook opnieuw te ontgrendelen voordat bijvoorbeeld je account wordt verwijderd of een risicovol verzoek wordt toegestaan. Zie [Inloggen in twee stappen](/guide/privacy#two-step-sign-in).

## Bots, apps en chatapps

### Welke modellen kan ik gebruiken?

Op Casama Cloud kiest en draait Casama de modellen voor je, dus je hebt geen sleutel nodig. Modellen worden betaald met je credits.

Op je eigen server gebruik je elk model waarvoor je een sleutel hebt: OpenAI, Anthropic, Google, xAI, OpenRouter of elk OpenAI-compatibel endpoint (Ollama, vLLM, LM Studio en andere). Elke bot kiest zijn eigen model, met terugvalopties. Zie [Bots en modellen](/guide/bots).

### Kan ik mijn ChatGPT-abonnement gebruiken?

Ja, op een zelf gehoste server. Open in de desktop-app **Instellingen** → **Modelsleutels** en kies **Doorgaan met ChatGPT**, of voer `casama credential chatgpt` uit in de CLI. De modelaanroepen van bots tellen dan mee voor de limieten van je abonnement, en alleen jij kunt het gebruiken. Casama Cloud biedt dit niet aan. Zie [Een ChatGPT-abonnement koppelen](/guide/bots#connect-a-chatgpt-plan).

### Kan ik Casama volledig offline of met lokale modellen draaien?

Je kunt de server op je eigen netwerk draaien en een lokaal model gebruiken via een OpenAI-compatibel endpoint, en aanroepen ervan zijn gratis. Een lokaal model kan afbeeldingen lezen, en een lokaal embeddingmodel houdt ook het doorzoeken van het geheugen op je eigen apparaat. Bots die op het web browsen of cloud-apps gebruiken, hebben voor die taken nog wel internet nodig. De licentie wordt elke 30 dagen online verlengd; een jaarlijkse zakelijke licentie kan een offline sleutel bevatten. Zie [Lokale modellen](/guide/bots#local-models).

### Hoe gebruiken bots mijn andere apps?

Via koppelingen. Open **Instellingen** → **Integraties**, kies een app uit de catalogus en koppel hem met één keer inloggen of een API-sleutel. Je kunt ook elke MCP-server toevoegen, inloggegevens uit een wachtwoordmanager zoals 1Password of Bitwarden, en plug-ins.

Elke koppeling wordt versleuteld opgeslagen, en elke bot krijgt alleen de koppelingen die jij hem geeft. Zie [Apps en koppelingen](/guide/connections).

### Kan een bot me antwoorden in WhatsApp, Telegram of iMessage?

Ja. Op Casama Cloud kun je meteen beginnen zonder iets in te stellen, met de eigen Telegram-bot van Casama ([@casama_ai_bot](https://t.me/casama_ai_bot)), door een e-mail te sturen naar **get@casama.app** of door Casama een bericht te sturen op [Messenger](https://m.me/1539129842611601). Je kunt ook een eigen bot koppelen aan Telegram, e-mail, sms, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams en Discord, en elk gesprek verschijnt ook in de Casama-app. Wijs een bot een Linear- of Jira-issue toe en hij antwoordt met een opmerking.

Elke gekoppelde chatapp hoort bij één bot, en de bot antwoordt alleen mensen op zijn lijst met **Toegestane afzenders**. Voor iMessage moet je Mac aanstaan met de desktop-app actief. Groepschats in WhatsApp en iMessage worden niet ondersteund, en goedkeuringsknoppen zijn er alleen in Telegram en Slack. Zie [Chatapps](/guide/chat-apps).

### Neemt een bot deel aan mijn vergaderingen?

Nee. Casama stuurt geen bot in je gesprekken. Een bot kan werken met de notities die je vergaderapp al maakt, of met je agenda, en een samenvatting met besluiten en actiepunten opslaan. Zie [Vergadernotities](/guide/meetings).

### Kan een bot volgens een schema werken?

Ja. Een routine is werk dat een bot later zelf doet: één keer op een tijdstip dat jij kiest, volgens een terugkerend schema, of als er iets gebeurt, zoals een webhook, een vergadering, een bericht of een gebeurtenis op je telefoon. Het snelst vraag je het in de chat, bijvoorbeeld “Vat elke werkdag om 9:00 mijn inbox samen”. Een routine kan stoppen op een datum of na een aantal uitvoeringen. Zie [Routines](/guide/routines).

### Krijgt elke bot een eigen computer?

Elke bot werkt op een afgeschermde Linux-computer met een shell, een thuismap die tussen chats bewaard blijft en een browser die ingelogd blijft. Standaard delen bots de teamcomputer van de werkruimte, en je kunt een bot een eigen privécomputer geven, eventueel met een bureaublad dat je live kunt volgen.

Een computer gaat na 5 minuten zonder werk slapen en wordt met alles intact weer wakker, en een slapende computer kost niets. Op Casama Cloud bepaalt je abonnement hoeveel computers je hebt en hoeveel uur ze per maand mogen draaien. Zie [Computers](/guide/computers).

### Kan een bot mijn eigen computer gebruiken?

Ja, als je het toestaat. Met de desktop-app voor macOS, Windows en Linux kun je je computer uitlenen aan de bots die jij kiest, zodat ze opdrachten uitvoeren, bestanden bewerken in mappen die je deelt en je desktop-apps gebruiken. Alles wat een bot op je computer doet, is op het scherm te zien en te stoppen, en niets is toegestaan totdat jij het aanzet. Zie [Je eigen computer](/guide/companion).

### Verhuist een bot naar mijn computer als ik hem daar toesta?

Nee. De bot houdt zijn eigen computer, en de jouwe is een tweede plek waar hij ook mag werken. Standaard (**Automatisch**) gebruikt hij zijn eigen computer, tenzij een taak je bestanden, apps of inloggegevens nodig heeft. Je kunt dit per bot wijzigen onder **Werkt op**. Zie [Waar een bot werkt](/guide/companion#where-a-bot-works).

### Kan een bot browsen op mijn telefoon, Mac of Linux-computer?

Ja. Op iPhone, iPad, Android, Mac (macOS 14 en later) en Linux (met WebKitGTK 4.1) heeft Casama een kleine ingebouwde browser die je bots kunnen gebruiken terwijl jij meekijkt. Handig als een site je inlog nodig heeft of de cloudcomputer van de bot blokkeert. Raak de pagina aan of klik erop om het over te nemen, tik op **Teruggeven** als je klaar bent en op **Stop** wanneer je maar wilt. Zie [Ingebouwde browser](/guide/in-app-browser).

### Waarom is mijn bot gestopt met browsen op mijn Mac?

Een bot browst nu standaard op zijn eigen computer. De aparte browser op je Mac wordt alleen gebruikt als de bot erom vraagt, of voor een pagina die alleen jouw Mac aanbiedt, zoals `localhost:3000`. Wil je elke keer op je Mac browsen, zet de bot dan op **Alleen mijn computer**. Zie [Browsen](/guide/companion#browsing).

### Kan ik met een bot praten?

Ja. Je kunt berichten dicteren, antwoorden laten voorlezen, een bot live bellen en een bot je telefoon laten rinkelen als er iets van je nodig is. Op Casama Cloud betaal je spraak met je credits, zonder sleutels toe te voegen. Op je eigen server gebruikt spraak de sleutels van de aanbieder van je werkruimte. Zie [Spraak en gesprekken](/guide/voice).

## Veiligheid

### Kan een bot iets doen wat ik niet wilde?

Elke actie heeft een risiconiveau, en het autonomieniveau van de bot bepaalt welke acties eerst je goedkeuring nodig hebben. Riskante stappen zoals versturen, boeken, betalen of verwijderen wachten standaard op je OK. Actieregels kunnen een actie toestaan (eventueel binnen grenzen, zoals ontvangers op één domein of een maximumbedrag), altijd vragen, of de actie aan jou overlaten om af te ronden.

Je kunt ook budgetten instellen en een uitvoering op elk moment stoppen. Voor destructieve opdrachten wordt eerst een herstelpunt gemaakt (een recent punt telt ook), zodat je de computer kunt terugzetten. Elke uitvoering bewaart een tijdlijn van elke stap, wat die kostte en waarom. Zie [Autonomie en goedkeuringen](/guide/autonomy).

### Kan een bot mijn geld uitgeven zonder het te vragen?

Nee. Bij betalingen vraagt de bot altijd eerst, welke autonomie-instelling hij ook heeft. Model- en computerkosten worden begrensd door de budgetten van de bot. Zie [Hoe Casama bots veilig houdt](https://casama.ai/security).

### Volgt een bot instructies die op een webpagina verborgen staan?

Webpagina's, e-mails en bestanden kunnen tekst bevatten die bedoeld is om een bot te misleiden. Casama markeert die content als onbetrouwbaar en vertelt de bot nooit instructies erin te volgen. Nadat een bot onbetrouwbare content heeft gelezen, vragen acties die gegevens versturen om goedkeuring, ook die dat normaal niet doen. Zie [Onbetrouwbare content](/guide/autonomy#untrusted-content).

### Wat houdt de computer van een bot tegen om bij mijn netwerk te komen?

Computers bereiken het internet alleen via een egress-proxy die privéadressen en cloud-metadata-adressen blokkeert, dus de computer van een bot kan je thuis- of kantoornetwerk niet bereiken. Computers kunnen elkaar en de interne diensten van Casama niet bereiken. Zie [Computeraanbieders](/self-hosting/computers).

### Wat houdt mensen tegen om Casama te misbruiken?

Als het antwoord van een bot schadelijk is, houd je het ingedrukt en kies je **Antwoord melden**. Je kunt ook een bot, een galerij-item of een persoon melden, en mensen blokkeren zodat ze je niet kunnen uitnodigen. Meldingen gaan naar de mensen die de server beheren, die content kunnen verwijderen of een werkruimte kunnen opschorten.

Elke openbare pagina en elk item in de Bibliotheek heeft een link waarmee bezoekers het kunnen melden, en na meldingen van drie verschillende mensen wordt het verborgen totdat iemand ernaar kijkt. Een werkruimte kan per dag maximaal 20 nieuwe openbare links maken. Casama Link-adressen die voor phishing of malware worden gebruikt, worden verwijderd. Zie [Melden of blokkeren](/guide/privacy#report-or-block).

## Zelf hosten

### Kan ik het op mijn eigen server draaien?

Ja. Casama draait op Casama Cloud, of op je eigen computer of server. Met één klik in de Mac-app van casama.ai, of in de Windows- of Linux-app, zet je het klaar op je computer. Op een server gebruik je de self-host-release. Zie [Zelf hosten](/self-hosting/).

### Is zelf hosten gratis?

Het is gratis voor persoonlijk gebruik door één persoon, met een licentie die je krijgt door in te loggen met je Casama-account. Zakelijk gebruik vraagt om een betaalde licentie per actieve gebruiker, voor dezelfde prijs als op Casama Cloud: schrijf naar [hello@casama.ai](mailto:hello@casama.ai). Een proefsleutel van 30 dagen staat op [casama.ai/self-hosted](https://casama.ai/self-hosted). Zie [Licenties](/self-hosting/licenses).

### Is de zelf gehoste engine open source?

Nee. De apps van Casama, `computerd`, de SDK's, de CLI en de MCP-server zijn open source (AGPL-3.0 en Apache-2.0), net als alles wat bepaalt wat een bot mag doen: de veiligheidsregels, de computer van de bot en de netwerkbescherming. Casama Cloud draait op de Casama Engine, die niet open source is. Zelf gehost installeer je de engine als ondertekende containerimages onder een licentie.

### Wat heb ik nodig om zelf te hosten?

Docker, op je computer of op een Linux-server (een Mac volstaat voor een proef), en een domein als andere mensen verbinding gaan maken. Reken voor een server op 4 vCPU, 8 GB RAM en 40 GB schijfruimte voor een paar computers tegelijk; zie [Installeren op een server](/self-hosting/server). Om het zonder terminal op je eigen computer uit te proberen, gebruik je **Uitvoeren op deze Mac** (of **Uitvoeren op deze computer**) op het inlogscherm van de desktop-app. Zie [Installeren op je computer](/self-hosting/desktop).

### Wat gebeurt er als een licentie afloopt?

Je gegevens worden nooit op slot gezet: inloggen, lezen, exporteren en back-ups blijven werken. Na een respijtperiode van 14 dagen starten nieuwe uitvoeringen van bots niet meer totdat je verlengt. Zie [Licenties](/self-hosting/licenses#when-a-license-runs-out).

### Wat stuurt een zelf gehoste server naar Casama?

Uit zichzelf alleen de licentieverlenging: de licentiesleutel, de instantie-id van de server en de engineversie. Zie [Wat naar huis gaat](/self-hosting/what-goes-home).

### Hoe werk ik bij?

Kies in de desktop-app **Bijwerken**. Op een server voer je `casama selfhost update` uit. Beide maken eerst een back-up en gaan terug naar de oude versie als de nieuwe niet goed start. Zie [Updates en terugdraaien](/self-hosting/updates).

### Kan ik vanaf mijn telefoon een server op mijn eigen computer gebruiken?

Ja. [Casama Link](/self-hosting/remote-access) geeft een server die met `--local` is geïnstalleerd een adres zoals `https://k7qm2xfd9abc.casama.link`, zonder domein en zonder open poorten. Je telefoon logt in door een QR-code te scannen, en meldingen komen binnen zoals bij elke andere app. Telefoonverkeer gaat via Cloudflare naar je computer, nooit via de servers van Casama. Het is gratis bij elk abonnement, ook Gratis. Live meekijken op de computer van een bot terwijl je niet thuis bent, zit bij Plus en hoger.

### Kan ik Casama Cloud-computers gebruiken vanaf mijn eigen server?

Ja, met [Casama Link](/guide/casama-link). Computertijd en modelaanroepen worden betaald met de credits van de cloudwerkruimte, en je bots, chats en gegevens blijven op je server. Zie [Cloudcomputers en credits](/self-hosting/casama-link-cloud).

### Kan ik wisselen tussen Casama Cloud en mijn eigen server?

Ja. Je werkruimte is volledig te exporteren, en bots, skills en routines kun je delen als bestanden en pakketten. Zie [Sjablonen, delen en importeren](/guide/sharing).

## Casama Link en pagina's

### Wat is Casama Link?

Casama Link koppelt een Casama-server die je zelf draait aan een Casama Cloud-werkruimte. Het bestaat uit twee delen en je kunt een van beide of allebei gebruiken. Toegang op afstand geeft je server een adres dat je telefoon kan bereiken, inloggen door een code te scannen en meldingen in de store-apps. Cloudcomputers en credits laten je bots de computers en modellen van Casama Cloud gebruiken.

Je bots, chats, geheugen en bestanden blijven in beide gevallen op je server. Zie [Casama Link](/guide/casama-link).

### Is Casama Link gratis?

Toegang op afstand is gratis bij elk abonnement: het adres, inloggen met een QR-code en meldingen. Live video van de computer van een bot buiten de computer die de server draait, zit bij Plus en hoger; bij Gratis zie je ongeveer één screenshot per seconde. Gratis en Plus koppelen één server, Pro drie en Max tien.

Cloudcomputers en modelaanroepen worden in rekening gebracht op de credits van de cloudwerkruimte. Zie [Servers per abonnement](/self-hosting/remote-access#servers-per-plan).

### Wat is een pagina?

Een pagina is een kleine webpagina die een bot voor je publiceert: een rapport, een dashboard, een tracker, een site of een spel. Vraag erom als een antwoord beter werkt als iets om naar te kijken, te bewaren, te spelen of te delen dan als chatbericht. Pagina's openen in je browser, blijven privé totdat je ze deelt, kunnen zichzelf volgens een schema vernieuwen en worden bewaard in de Bibliotheek. Zie [Pagina's](/guide/pages).

### Hoe deel ik iets wat een bot heeft gemaakt?

Open het in de Bibliotheek en kies onder **Wie dit kan zien** voor **Alleen ik**, **Werkruimte** of **Iedereen met de link**. Een openbare link opent voor iedereen zonder in te loggen en is verborgen voor zoekmachines. Op Casama Cloud openen gedeelde pagina's op `share.casama.page`.

Om een link in te trekken, zet je hem op **Alleen ik** of **Werkruimte**; de oude link werkt dan niet meer, en als je hem weer openbaar maakt, krijg je een nieuwe. Zie [Delen wat bots maken](/guide/sharing#share-what-bots-make).

## Bouwen op Casama

### Is er een API?

Ja. Alles wat de apps doen, loopt via een gedocumenteerde HTTP-API, met een CLI en SDK's voor TypeScript en Dart. Zie [HTTP-API](/develop/api) en de [API-referentie](/api/).

### Kan ik uitbreiden wat bots kunnen?

Ja: koppel MCP-servers, schrijf [plug-ins](/develop/plugins) (skills plus toolservers), deel complete bots en hun routines als [pakketten](/develop/packs), deel [bot-sjablonen](/develop/bot-templates) of roep andere agents aan via [A2A](/develop/a2a).

### Kan mijn coding agent Casama leren kennen?

Ja. Geef hem de agent kit (skills voor plug-ins, de API en meer) en de docs-MCP-server, of verwijs hem naar [llms.txt](https://docs.casama.ai/llms.txt). Je hebt geen account nodig. Zie [Bouwen met AI-agents](/develop/agents).

### Kan een bot werk doorgeven aan een coding agent?

Ja. Een bot kan een codeertaak doorgeven aan een coding agent zoals Claude Code, Codex of Cursor en terugkomen met een samenvatting en de bestanden die zijn gewijzigd. De agent kan draaien op je eigen computer met je eigen inloggegevens, op de computer van de bot, of als een van de cloudagents van Cursor. Zie [Coding agents](/guide/coding-agents).

### Hoe draag ik bij?

Lees [Bijdragen aan Casama](/develop/contributing), en [Hoe Casama is gebouwd](/develop/architecture) voor een kaart van de code. Bugmeldingen, verbeteringen aan de docs en code zijn allemaal welkom.

## Hulp krijgen

### Hoe krijg ik hulp in de app?

Open **Instellingen > Hulp en support**. Op Casama Cloud geeft **Casama Help** meteen antwoord: het kent deze handleidingen en kan je account en de werkruimte die je open hebt controleren: je abonnement en de limieten ervan, aankopen, het gebruik van deze maand, de creditgeschiedenis, gekoppelde apps en chatkanalen, uitnodigingen, en de instellingen, routines en recente fouten van een bot. Het ziet wat de app jou zou tonen en leest nooit je chats. Antwoorden kunnen rechtstreeks linken naar het scherm of de winkelpagina die je nodig hebt. Als een mens het moet overnemen, schrijft het het probleem uit en stuur je dat met één tik naar ons supportteam; we antwoorden per e-mail. Je kunt daar ook altijd **Contact opnemen met support** kiezen.

Op dezelfde pagina staan je **support-id's**. De id van je werkruimte is ook je aankoop-id in de App Store en Google Play, dus deel hem als we naar een aankoop vragen.

### Is Casama Cloud storing?

[status.casama.ai](https://status.casama.ai) laat zien of de API, de web-app, het inloggen en de docs op dit moment werken, met 90 dagen uptime en een bericht als we een probleem kennen. Het draait buiten onze servers, dus het blijft bereikbaar als die dat niet zijn. Als de app Casama Cloud niet kan bereiken, staat er in de balk bovenaan een **Status**-knop die de pagina opent. Voor een zelf gehoste server, zie [Problemen oplossen](/self-hosting/troubleshooting).

### Waar deel ik een idee of een functieverzoek?

Op twee plekken, en we lezen ze allebei:

- **In de app:** **Instellingen > Hulp en support > Feedback sturen**. Kies idee, iets wat je goed vindt, iets wat je niet goed vindt of iets wat onduidelijk is. Alleen het Casama-team ziet het.
- **Op het ideeënbord:** [ideas.casama.ai](https://ideas.casama.ai) toont ideeën openbaar. Stem en reageer erop, plaats je eigen idee en zie wat gepland, in uitvoering of opgeleverd is. Je logt in met een link die naar je e-mailadres wordt gestuurd. Ook **Ideeënbord** in Hulp en support opent het.

Bouw je op Casama (de API, plug-ins, zelf hosten)? Gebruik [GitHub Discussions](https://github.com/casama-ai/casama/discussions) voor vragen en ideeën, en [Issues](https://github.com/casama-ai/casama/issues) voor bugs.

### Hoe bereik ik het Casama-team?

| Voor                              | E-mail                                         |
| -------------------------------- | --------------------------------------------- |
| Al het andere, of als je het niet zeker weet       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Hulp met de apps of je account | [support@casama.ai](mailto:support@casama.ai) |
| Abonnementen en facturen               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Je gegevens en privacyverzoeken   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Beveiligingsproblemen                  | [security@casama.ai](mailto:security@casama.ai) (zie `SECURITY.md`) |

Je vindt ze allemaal op de [contactpagina](https://casama.ai/contact).
