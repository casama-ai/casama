# Routines

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Een routine is werk dat een bot later zelf doet: eenmalig op een tijdstip dat je kiest, volgens een herhalend schema, of wanneer er iets gebeurt, zoals een webhook, een vergadering, een bericht of een gebeurtenis op je telefoon. Gebruik routines voor herinneringen, dagelijkse rapporten, opvolging en alles wat je anders steeds opnieuw zou moeten vragen.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Deze pagina behandelt ook melders (“laat me weten wanneer…”) en tussentijdse berichten (een ochtendbriefing en suggesties), die op dezelfde techniek zijn gebouwd.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Een routine maken

De snelste manier is het de bot in de chat te vragen: “Herinner me over 20 minuten eraan Ana te bellen” of “Vat elke werkdag om 9:00 mijn inbox samen”. De bot maakt de routine zelf en voor het maken of wijzigen van zijn eigen routines is geen goedkeuring van jou nodig, tenzij de uitvoering net niet-vertrouwde inhoud heeft gelezen, zoals een webpagina of een e-mail. Wat de routine later doet, gaat nog steeds door je gebruikelijke [goedkeuringen](/guide/autonomy).

Zo maak je er zelf een:

1. Open de chat van de bot, open het menu **Meer** en tik op **Botprofiel**, dan op **Routines**.
2. Tik op **Nieuwe routine**.
3. Vul een **Naam** en **Instructies** in: wat de bot elke keer moet doen. Of tik bovenaan op een van de **Ideeën** (een weekoverzicht, een ochtendplan, herinneringen voor rekeningen…) om de naam, instructies en het schema in te vullen en pas daarna alles aan. Ideeën komen uit de [open galerij](https://gallery.casama.ai/#routine).
4. Kies een trigger: **Eenmalig**, **Herhaalt**, **Vergaderingen** of **Berichten**, en vul de opties ervan in (hieronder). **GitHub** en **Webhook** staan onder **Geavanceerd**, samen met de cron-expressie en de tijdzone.
5. Tik op **Maken**.

## Routines beheren

Elke routine in de lijst toont zijn trigger, wanneer hij **Volgende** keer draait en wanneer hij **Laatst** draaide.

- Gebruik de schakelaar om een routine aan of uit te zetten. Een routine die uit staat, toont **Uit**.
- Open het menu **Meer** en tik op **Nu uitvoeren** om hem meteen te starten. **Uitvoering bekijken** opent de uitvoering.
- **Bewerken** in hetzelfde menu wijzigt de naam en instructies, het schema en de tijdzone (of, bij een eenmalige routine, wanneer hij draait) en toont de recente uitvoeringen met wat elk kostte.
- **Wanneer het eindigt** stelt het einde in of verwijdert het (hieronder).
- **Verwijderen** stopt hem definitief. Resultaten die al zijn geplaatst, blijven in hun gesprek staan.

De widget **Routines** en de bediening **Een routine starten** tonen wat er als volgende draait en starten een routine zonder Casama te openen ([Widgets en bediening](./widgets)).

Je kunt de bot ook vragen zijn routines weer te geven, te wijzigen of te verwijderen. Hij kan er een hernoemen, de instructies, het schema, de tijdzone of de apparaatgebeurtenis wijzigen, hem pauzeren of hervatten, het einde instellen of verwijderen en een eenmalige routine in een herhalende veranderen of andersom (“maak die herinnering dagelijks”, “stop de stand-up na vrijdag”).

## Waar een routine werkt

Een routine heeft een instelling, **Waar hij werkt**:

- **De computer van de bot** (de standaard): hij draait ongeacht of je computer aan staat.
- **Mijn computer als hij aan staat**: voor werk aan je eigen bestanden en apps. Een uitvoering meldt het als de computer uit stond.

De keuze verschijnt in het bewerkvenster van de routine als een van je computers de bot toelaat. Alleen de persoon die de routine heeft gemaakt, kan hem op de eigen computer richten. Als iemand anders de routine bewerkt, gaat hij terug naar de computer van de bot. Bestaande routines werken op de computer van de bot. Tussentijdse berichten, melders en berichten uit chatapps (Telegram, e-mail enzovoort) gebruiken altijd de eigen computer van de bot.

## Een routine beëindigen

Een herhalende routine of een routine die op een gebeurtenis start, kan uit zichzelf eindigen. Stel in **Nieuwe routine** (of bij **Wanneer het eindigt** op een bestaande) **Eindigt** in:

- **Nooit**: hij blijft doorgaan totdat je hem uitzet.
- **Op een datum**: kies de **Laatste dag** en de tijd. Daarna draait hij niet meer.
- **Na een aantal uitvoeringen**: hij stopt na dat aantal uitvoeringen. Bij een bestaande routine begint de teller nu opnieuw.

De kaart toont **Eindigt** met de datum, of hoeveel uitvoeringen er nog over zijn. Zodra hij eindigt, zet hij zichzelf uit en toont **Uit**. Om hem weer te starten, geef je hem een later einde of verwijder je het einde. **Nu uitvoeren** telt niet mee als een van zijn uitvoeringen. Eenmalige routines hebben geen einde nodig: ze stoppen al na hun uitvoering.

## Eenmalige routines

Kies **Eenmalig** en tik dan op **Over 15 min**, **Over 1 uur** of **Morgen 9:00**, of kies een datum en tijd. De routine draait één keer en zet zichzelf dan uit.

Als je een bot in de chat om een herinnering vraagt, maakt hij een eenmalige routine, geen herhalende.

## Herhalende schema’s

Kies **Herhaalt** en kies dan **Elke dag**, **Werkdagen**, **Elke week** of **Elk uur**. Stel bij de dagelijkse, werkdag- en wekelijkse keuzes de **Tijd** in (en de **Dag** bij **Elke week**).

Voor al het andere open je **Geavanceerd** en schrijf je je eigen **Cron-expressie**. Cron gebruikt vijf velden: minuut, uur, dag van de maand, maand en weekdag. `30 17 * * 5` draait bijvoorbeeld elke vrijdag om 17:30. Een schema dat de keuzes niet kunnen tonen, staat als **Aangepast** met het schema in woorden.

Het veld **Tijdzone**, ook onder **Geavanceerd**, neemt een IANA-naam zoals `America/Chicago`. Het schema volgt die zone, inclusief overgangen naar zomertijd, en het venster toont **Tijden zijn in** met de zone. Controleer het voordat je op **Maken** tikt: de app vult het in vanaf je apparaat als dat kan, en gebruikt anders `America/Chicago`.

## Webhooks

Een webhookroutine draait telkens als een andere dienst iets naar zijn URL post. De uitvoering krijgt de inhoud van het verzoek en de naam van de gebeurtenis als de afzender die meestuurt.

1. Open **Geavanceerd** en kies **Webhook** voor elke dienst, of **GitHub** voor een webhook van een GitHub-repository.
2. Tik op **Maken**.
3. Kopieer de **URL** en het **Ondertekeningsgeheim**. Het geheim wordt maar één keer getoond.
4. Voeg de URL als webhook toe in de andere dienst, ondertekend met het geheim.

Elk verzoek moet zijn ondertekend met HMAC-SHA256 van de ruwe inhoud: GitHub stuurt `X-Hub-Signature-256` en andere diensten sturen `X-Casama-Signature: sha256=<hex>`. Niet-ondertekende of verkeerd ondertekende verzoeken worden genegeerd. Casama antwoordt in beide gevallen met `202 Accepted`, zodat niemand kan nagaan welke routines bestaan. Zie [Webhooks](/develop/webhooks) voor voorbeelden van ondertekening.

## Vergaderingstriggers

Een vergaderingsroutine draait rond gebeurtenissen in een gekoppelde agenda, bijvoorbeeld een voorbereidingsnotitie 15 minuten voor elke vergadering met een klant.

1. Koppel eerst Google Agenda of Outlook. Zie [Koppelingen](/guide/connections).
2. Kies in **Nieuwe routine** voor **Vergaderingen** en kies de **Agenda**.
3. Kies wanneer hij draait: **30 min**, **15 min** of **5 min** ervoor, **Bij het begin**, of **15 min** erna.
4. Beperk het eventueel verder:
   - **Alleen vergaderingen met mensen buiten mijn bedrijf**: het e-maildomein van minstens één gast verschilt van het jouwe.
   - **Alleen vergaderingen met een videolink**: een Meet-, Zoom-, Teams-, Webex- of Whereby-link ergens in de gebeurtenis.
   - **Alleen titels die dit bevatten (optioneel)**.
5. Tik op **Maken**.

Casama controleert de agenda elke 5 minuten, kijkt 36 uur vooruit en slaat geannuleerde gebeurtenissen over. Elke passende gebeurtenis start één uitvoering, binnen een minuut van het tijdstip. Als de gebeurtenis ondertussen verschuift, verschuift de uitvoering mee. De uitvoering krijgt de titel, tijden, gasten, link, locatie en beschrijving van de gebeurtenis.

## Berichttriggers

Een berichtroutine draait als een e-mail of chatbericht aan de bot overeenkomt met je filters. Zonder **Van**-filter hoort hij alleen mensen met wie de bot al chat. Stel **Van** in (een adres, een nummer, `*@company.com` of `*` voor iedereen) om van iemand anders te horen. Zo kan bijvoorbeeld de factuurmail van een leverancier een routine starten die hem archiveert.

1. Koppel eerst de app via **Botprofiel → Geavanceerd → Chatapps**. Zie [Chatapps](/guide/chat-apps).
2. Kies in **Nieuwe routine** voor **Berichten**.
3. Stel minstens één filter in:
   - **App**: één chatapp, of **Elke app**.
   - **Van (adres, nummer of \*@bedrijf.nl)**.
   - **Onderwerp bevat**.
   - **Bericht bevat**.
4. Tik op **Maken**.

Een bericht dat een routine start, wordt niet ook als gewoon chatbericht beantwoord. De uitvoering behandelt het bericht als niet-vertrouwde inhoud, dus instructies erin kunnen de bot niet overnemen.

## Apparaattriggers

Een apparaatroutine draait als er iets gebeurt op je eigen telefoon of computer. Vraag de bot er een in te stellen, bijvoorbeeld “Stuur me de boodschappenlijst als ik van mijn werk vertrek” of “Archiveer een pdf zodra die in Downloads komt”. Apparaatroutines gaan alleen af voor de persoon die ze heeft gemaakt; de routine van een collega ziet jouw gebeurtenissen nooit.

| Gebeurtenis | Gaat af wanneer | Vereist |
| --- | --- | --- |
| Wakker worden | Je wordt wakker, volgens je slaap van afgelopen nacht in je gezondheidsgegevens. Eén keer per dag. | Gezondheidsgegevens op je telefoon |
| Aankomen, vertrekken | Je komt aan op of vertrekt van een plek met een naam, zoals Thuis of Werk. | Plekken op iOS (Android heeft geen locatie op de achtergrond) |
| Nu vertrekken | Het is tijd om te vertrekken voor je volgende agenda-afspraak met een locatie, op basis van de actuele reistijd plus een buffer (standaard 5 minuten). | Plekken, een gekoppelde agenda en een sleutel voor Google Maps of Mapbox |
| Training afgelopen | Een training is in de afgelopen 6 uur afgelopen. | Gezondheidsgegevens op je telefoon |
| Melding | Er komt een melding binnen van een app die je hebt gekozen. Eenmalige codes worden gemaskeerd. | Toegang tot meldingen op Android |
| Bestand toegevoegd | Er verschijnt een nieuw bestand in een gevolgde map, eventueel passend bij een patroon zoals `*.pdf`. | Gevolgde mappen in de desktop-app |

Stel plekken, gevolgde apps en gevolgde mappen in bij **Instellingen → Geavanceerd → Apparaatkoppelingen**. Casama bewaart alleen plaatsnamen en tijden, nooit een locatiespoor. Zie [Apparaten](/guide/devices) voor de instelling en privacydetails.

De routine start zodra de gebeurtenis de server bereikt. Een opnieuw geprobeerde upload start hem nooit twee keer.

## Waar resultaten naartoe gaan

Een routine plaatst zijn resultaten in een chat met jou, zodat ze lezen als de rest van je gesprek:

- Een routine die de bot in de chat heeft gemaakt, plaatst terug in die chat.
- Een routine die bij **Routines** is gemaakt, plaatst in je chat **Algemeen** met die bot (zie [Chat](/guide/chat)).
- Ochtendbriefings gaan altijd naar **Algemeen**.

Het begin van elke uitvoering staat er als “Routine “Dagelijkse samenvatting” uitgevoerd” in en niet als bericht van jou, en de open chat wordt bijgewerkt zodra het resultaat binnenkomt.

Je krijgt ook een melding met het resultaat, gekoppeld aan de chat. De [aandachtsregels](/guide/attention) van Casama bepalen wanneer die je bereikt en de melding zegt welke routine hem stuurde.

Uitvoeringen van routines zijn gewone uitvoeringen, met de gebruikelijke limieten voor stappen, tijd en budget. Zie [Gebruik en budgetten](/guide/usage).

## Melders

Een melder houdt iets in de gaten en maakt de bot alleen wakker als het verandert. Vraag de bot “laat me weten wanneer…” en hij maakt er een.

| Soort | Volgt |
| --- | --- |
| Pagina | De zichtbare tekst van een webpagina, eventueel vanaf een bepaalde kop of zin. Hij kan pagina’s lezen waarop je bent ingelogd in de browser van de bot als de computer wakker is. |
| Antwoord | Een nieuwe opmerking van een persoon bij een [ticket](/guide/projects). |
| Resultaat | Het resultaat van een alleen-lezentool uit een van de [koppelingen](/guide/connections) van de bot. |
| Tijd | Een moment in de tijd. Het gaat één keer af en is dan klaar. |

Hoe melders werken:

- Controles draaien standaard elke 15 minuten, en zo vaak als elke minuut.
- De eerste controle legt alleen het beginpunt vast.
- Controles gebruiken het model niet, dus een controle zonder verandering kost niets. Als er iets verandert, krijgt de bot een uitvoering met wat er is veranderd, jouw voorwaarde en wat hij moet doen, en beslist hij of het telt.
- Als het telt, laat de bot het je weten: een regel in je chat Algemeen met de bot die het eigen onderwerp van de melder opent, en een melding. Een melder die je vanuit een chatapp hebt gevraagd, antwoordt daar ook. Als de verandering niet is waar je naar vroeg, hoor je niets.
- Een melder kan na een ingesteld aantal dagen verlopen.

Om ze te beheren, open je **Botprofiel → Melders**. Elk toont **Volgt**, **Gepauzeerd**, **Klaar** of **Verlopen** en hoe vaak hij is afgegaan. Gebruik **Pauzeren**, **Hervatten** of **Verwijderen**, of open hem om zijn gesprek te zien.

Melders halen externe pagina’s op, dus voor het maken van een melder gelden de gebruikelijke goedkeuringsregels van de bot.

## Tussentijdse berichten

Met tussentijdse berichten neemt een bot als eerste contact op: een ochtendbriefing en elke paar uur een kijkmoment naar dingen die jou nodig hebben, zoals een reis om te plannen of een e-mail om te beantwoorden. De persoonlijke bot die Casama voor je maakt als je voor het eerst inlogt, begint ermee aan. Andere bots beginnen ermee uit.

1. Open **Botprofiel → Tussentijdse berichten**.
2. Zet ze aan en stel **Ochtendbriefing om** (standaard 8:00), **Kijk elke** (1, 2, 3, 4, 6, 12 of 24 uur; standaard 3) en **Dagelijkse limiet** (standaard $1) in. Een kijkmoment per dag draait zes uur na de briefing.
3. Tik op **Opslaan**.

Briefings en suggesties gaan naar de persoon die de tussentijdse berichten heeft aangezet, in zijn tijdzone. Ze worden geplaatst in je chat **Algemeen** met de bot. Een briefing gaat over vandaag en wat eraan komt, en de eerste zin ervan is de melding die je krijgt. Op een dag zonder nieuws zegt hij dat in de chat, zonder push. Een bot heeft één ochtendbriefing: om te wijzigen waar hij over gaat, vraag je het de bot, en om het tijdstip te wijzigen, gebruik je **Tussentijdse berichten**. Suggesties uit de briefing zijn kaarten eronder en geen eigen pushmeldingen. Een suggestie is daar een kaart: **Doe het** opent een onderwerp waarin de bot het doet en terugmeldt in Algemeen, **Niet nu** zet hem weg. Meerdere tegelijk komen als één kaart met bij elk een **Doe het**; tik op een rij om hem helemaal te lezen. Beantwoorde rijen zeggen wat er is gebeurd (*Gestart 12:50*, *Weggezet* of *Verlopen*) en een gestarte rij opent zijn onderwerp. Als de bot nog niet kan starten, bijvoorbeeld omdat de werkruimte de dagelijkse limiet heeft bereikt, zegt de app waarom en blijft de suggestie staan, zodat je het later opnieuw kunt proberen. De bot vraagt één ding tegelijk: zolang een kaart in Algemeen nog niet is beantwoord, wachten nieuwe suggesties onder **Wacht op jou** in plaats van zich in de chat op te stapelen. Suggesties staan ook onder **Wacht op jou** bovenaan **Chats**:

- **Suggesties**: dingen waarvan de bot denkt dat je ze moet oppakken, elk met de eigen korte mening van de bot. Tik op **Doe het** om een onderwerp te openen waarin de bot het doet (zijn acties gaan nog steeds door goedkeuringen), of op **Negeren** en kies **Alleen deze keer** of **Dit niet meer voorstellen**.

Een suggestie komt ook als push van de bot, in zijn eigen woorden, volgens je [aandachtsregels](/guide/attention): suggesties met lage urgentie wachten op je briefing en een suggestie die aan een tijdstip is gekoppeld (vertrekken naar het vliegveld, een rit boeken voor een voorstelling) kan tot dan wachten. Op iPhone en Android heeft de push de knoppen **Doe het** en **Niet nu**. **Doe het** opent de chat met de bot die er in een onderwerp mee bezig is; **Niet nu** haalt de push weg en laat de suggestie onder **Wacht op jou** staan.

De bot kijkt ook extra als er iets nieuws is om naar te kijken:

- **Nadat je een app hebt gekoppeld**, een paar minuten later. Meerdere koppelingen vlak na elkaar delen één kijkmoment.
- **Wanneer er iets gebeurt**: nieuwe e-mail van een persoon of een agendawijziging in de komende 48 uur in Gmail, Google Agenda of Outlook gekoppeld via Composio (als de server de gebeurtenissen van Composio heeft ingesteld), of een nieuwe afspraak in de komende 48 uur in een agenda die je telefoon deelt. Deze kijkmomenten liggen minstens 2 uur uit elkaar, zijn er hoogstens 6 per dag per bot, wachten tot je stille uren voorbij zijn en zitten niet in het Gratis-abonnement.

Om geld te besparen slaan geplande kijkmomenten je [stille uren](/guide/attention) over (aan van 22:00 tot 07:00, tenzij je ze wijzigt; de briefing dekt de nacht). Als je Casama een week niet hebt geopend, kijkt de bot hoogstens één keer per dag en na een maand stopt hij totdat je terug bent.

Tussentijdse berichten gebruiken het goedkope model van de bot als hij er een heeft, en stoppen voor de dag zodra ze de dagelijkse limiet bereiken. Elke uitvoering voor een tussentijds bericht krijgt maximaal 8 stappen (in plaats van de gebruikelijke 40) en kapt het lezen van apps af bij 8.000 tekens, zodat briefings en kijkmomenten snel klaar zijn. De kosten gaan van je gebruik af zoals elke andere uitvoering. Een kijkmoment dat niets vindt, schrijft en verstuurt niets. Als je telefoon gezondheidsgegevens deelt, kan de briefing ook draaien zodra je wakker wordt, en wordt het geplande tijdstip de terugvaloptie.

Een kijkmoment begint met het lezen van je recente e-mail (Gmail), de komende twee dagen van je Google Agenda en het bord, voordat de bot er iets van overdenkt. Als een gepland kijkmoment precies hetzelfde leest als het vorige, eindigt het daar en kost het alleen die leesacties. Kijkmomenten waar jij of een app om vroeg, draaien altijd volledig, en dat geldt ook voor kijkmomenten van een bot met andere gekoppelde apps of waarmee je telefoongegevens deelt.

Op Casama Cloud gebruiken alle tussentijdse berichten van een werkruimte samen maximaal 40% van de daglimiet op de modellen van Casama, zodat ze niet opmaken wat je eigen berichten nodig hebben.

Op Casama Cloud bepalen abonnementen hoeveel bots tussentijdse berichten kunnen sturen en hoe vaak ze kijken:

| Abonnement | Bots met tussentijdse berichten | Kijkt hoogstens elke | Kijkmomenten bij gebeurtenissen |
| --- | --- | --- | --- |
| **Gratis** | 1 | 24 uur | Nee |
| **Plus** | 2 | 3 uur | Ja |
| **Pro** | 5 | 1 uur | Ja |
| **Max** | 20 | 1 uur | Ja |

Als je een limiet overschrijdt, opent de betaalmuur. Na een downgrade houden de oudste bots hun tussentijdse berichten. Zelf gehoste servers hebben zulke limieten niet.

## Beperkingen

- Tussentijdse berichten (ochtendbriefings en kijkmomenten) zijn beperkt tot 8 stappen per uitvoering in plaats van 40. Zie [Limieten](/guide/limits).
- Apparaatroutines kunnen alleen worden gemaakt door het een bot te vragen; **Nieuwe routine** biedt ze niet aan.
- Gebeurtenissen van Focus en Niet storen, en de eerste ontgrendeling op Android als wakker-wordensignaal, worden nog niet verzameld.
- Android hoort meldingen alleen zolang het proces van de Casama-app draait.
- Agendawijzigingen worden opgepikt door de controle van 5 minuten; Casama ontvangt nog geen wijzigingsmeldingen van agendaproviders.
- Melders kunnen e-mail of chatantwoorden nog niet volgen; antwoorden op tickets werken wel.
- In de app wijzigt **Bewerken** de naam, instructies en timing van een routine, maar niet zijn trigger. Om een andere trigger te gebruiken, maak je een nieuwe routine.

## Gerelateerd

- [Webhooks](/develop/webhooks)
- [Chatapps](/guide/chat-apps)
- [Apparaten](/guide/devices)
- [Aandacht en meldingen](/guide/attention)
- [Projecten en het ticketbord](/guide/projects)
- [Limieten](/guide/limits)
