# Casama voor Chrome

Casama voor Chrome koppelt je browser aan je Casama-bots. Stel een bot een vraag over de pagina waarop je zit, stuur de bot dingen om te bewaren of aan te werken, en beantwoord wat je bots nodig hebben zonder de app te openen. Het werkt in Chrome en in browsers die installeren vanuit de Chrome Web Store (Brave, Arc, Vivaldi, Opera). Het is er ook voor [Edge en Firefox](#edge-and-firefox).

Het leest een pagina alleen als je erom vraagt: als je een bericht erover begint, een chip aanzet, het menu of een sneltoets gebruikt, of de pagina bewaart. Wisselen van tabblad past alleen de chips aan met het adres en de titel van het nieuwe tabblad. Er wordt niets op de achtergrond gelezen, en er verlaat niets je browser tot je verstuurt of bewaart.

## Installeren en inloggen

1. Installeer **Casama** uit de [Chrome Web Store](https://casama.ai/get/chrome) (of [Edge Add-ons](https://casama.ai/get/edge) in Microsoft Edge) en zet het vast in de werkbalk via het puzzelstukje-menu.
2. De instellingen van de extensie openen. Lees wat het verstuurt en tik op **Akkoord en doorgaan**.
3. Kies waar het pagina's mag lezen (zie [Toegang tot sites](#site-access)). **Op alle sites** wordt aanbevolen.
4. Log op een van drie manieren in:
   - **Met de web-app**: open in [app.casama.ai](https://app.casama.ai) **Inloggen op een ander apparaat** en tik op **Chrome koppelen**. De web-app geeft het inloggen door aan de extensie.
   - **Met een inloglink**: tik in de app op **Inloggen op een ander apparaat**, kopieer de link en plak hem in de extensie.
   - **Met een code per e-mail**: typ je e-mailadres en daarna de code van zes cijfers.

Om een zelf gehoste server te gebruiken, tik je voor het inloggen op **Wijzigen** naast de server en voer je het adres in. Je kunt later meer accounts en servers toevoegen via het menu **Account**, en daar ook van werkruimte wisselen.

## Het zijpaneel

Klik op de Casama-knop in de werkbalk, of druk op <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, om het zijpaneel te openen. Het heeft vier tabbladen.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Kies bovenaan een bot of groepschat en een gesprek, typ en druk op <kbd>Enter</kbd>. Je kunt ook direct vanuit de kop van het paneel van werkruimte wisselen. Het antwoord komt live binnen met een inklapbare tooltijdlijn (inclusief welke computerplek een bot heeft gebruikt), uitgebreide en live gegevenskaarten (weer, vluchten met prijsmeldingen, verblijven, producten, pakketten, grafieken, tabellen, checklists, bestellingen en meer), en kaarten voor Overnemen / Login delen, geheimen en MCP in de chat. **Stoppen** beëindigt een antwoord. Onder een antwoord kopieert **Kopiëren** het, speelt **Voorlezen** het af (met een Stop-knop), en kun je berichten **Bewerken**, **Opnieuw genereren**, **Aftakken**, **Verwijderen** of **Melden**. Houd de aanwijzer boven een bericht en klik op de smiley om met een van zes emoji te reageren; klik op een reactiechip om die toe te voegen, of op die van jou om hem in te trekken (zie [Reacties](/guide/chat#reactions)). Terwijl een bot een cloudcomputerscherm gebruikt, verschijnt boven de chat een inklapbare **Schermkaart** met een geanimeerde botcursor.

Boven het vak tonen chips wat er met je bericht meegaat:

| Chip | Wat het verstuurt | Standaard aan |
|---|---|---|
| **Pagina** | Het adres en de titel van het tabblad | Ja |
| **Selectie** | De tekst die je hebt geselecteerd, tot 8.000 tekens | Ja |
| **Paginatekst** | De leesbare tekst van de pagina, tot 60.000 tekens. Bij een pdf is het **Pdf-tekst**; bij een YouTube-video is het **Transcript**, met waar je in de video bent | Nee |
| **Schermafbeelding** | Wat zichtbaar is in het tabblad | Nee |

Tik op een chip om hem voor dit bericht aan of uit te zetten; wijzig de standaardinstellingen in Instellingen. Zodra je begint te schrijven, toont elke chip zijn grootte, want een lange pagina is veel om te lezen voor een bot en kost meer credits. De selectiechip verschijnt dan ook, als je iets hebt geselecteerd.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Voeg bestanden toe met **Bijvoegen**, door een afbeelding te plakken, of door bestanden of afbeeldingen van de pagina op het paneel te slepen. Met **Gebied** sleep je een kader over de pagina om alleen dat deel te versturen. **Microfoon** schrijft op wat je zegt (Instellingen vraagt één keer om de microfoon).

Onder elk bericht dat je hebt verstuurd toont **Wat is verstuurd** precies wat er mee ging, en linkt naar de tijdlijn van de uitvoering in de app.

Meer in het vak:

- Typ **/** voor je [paginaopdrachten](#page-commands) en de skills van de bot; kies er een om het vak te vullen.
- Typ **@** om een gekoppelde app te noemen (`@App`), een bot (`@Bot` in groepschats), of om een ander open tabblad of een tabbladgroep aan het bericht toe te voegen. Chrome vraagt één keer of Casama de titels van je tabbladen mag zien; een tabblad wordt alleen gelezen als je het kiest.
- Met **Aanwijzen** klik je op een tabel, een knop of een deel van de pagina om “dit” aan te geven.
- Als je tekst hebt geselecteerd en het ingebouwde AI-model van Chrome op je computer staat, biedt **Op deze computer** Samenvatten, Uitleggen en Vertalen aan. Het antwoord wordt op je computer gemaakt en er wordt niets verstuurd. Zonder het model verschijnen deze niet.
- **Minder van lange pagina's versturen** (standaard aan in Instellingen) kort een lange pagina op je computer in tot de delen die bij je vraag passen, voordat hij wordt verstuurd. “Wat is verstuurd” zegt wanneer dat is gebeurd.

**Bellen** bovenaan start een live gesprek met de bot terwijl je naar de pagina kijkt. De bot kent het adres en de titel van de pagina (als de chip Pagina aan staat), en wat er is gezegd wordt in het gesprek bewaard als je ophangt.

Als je terugkomt op een pagina waarover je hebt gechat of die je hebt gemarkeerd, zegt **Deze pagina eerder** dat. Tik op **Tonen** om die chats en markeringen te zien; pas dan vraagt het paneel het aan je server.

### Inbox

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filter op **Alles**, **Wacht op jou**, **Briefings** of **Updates**. De briefing van vandaag staat bovenaan, gevolgd door alles wat op je wacht: verzoeken om over te nemen (met **Login delen**), stappen die op goedkeuring wachten (met afgeschermde voorvertoningen van argumenten en badges voor de computerplek – **Goedkeuren**, **Weigeren** of **Altijd toestaan**), geheimen waar bots om vroegen, skillvoorstellen, suggesties (met vervaltijd en **Niet meer voorstellen**), updates met gelezen-status, en uitvoeringen die bezig zijn met **Stoppen**. De badge op de werkbalkknop telt wat er wacht.

### Bibliotheek

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Bewaar de pagina in de [Bibliotheek](/guide/library) als **Markdown**, een **PDF** of een **Schermafbeelding**, in een project als je er een kiest. Een pdf is een schone, leesbare kopie van de tekst van de pagina; afbeeldingen blijven links. Blader door je creaties met zoeken, soortfilters (**Afbeeldingen**, **Documenten**, **Notities**, **Bestanden**), omslagminiaturen, verwijderen, en open taken die je ter plekke kunt afvinken. Daaronder stuur je de pagina naar een bot: **Pagina aan kennis toevoegen**, **Hele site toevoegen** of **Taak maken**. Bewaren terwijl je offline bent, wacht tot je weer online bent en gaat dan door.

### Meer

**Deze pagina:** **De pagina vertalen** (ter plekke, op je computer, als Chrome dat kan; anders vertaalt de bot hem in de chat), **De pagina voorlezen** met de stem van je computer, **Een deel van deze pagina volgen** (klik op het deel, zoals een prijs, en de bot meldt het als het verandert; je server controleert openbare pagina's, zonder je cookies, dus een pagina achter een login kan op deze manier niet worden gevolgd; een melder stopt vanzelf na 90 dagen, je kunt er tegelijk maximaal 25 hebben, en je kunt de melders die je hebt gemaakt pauzeren of stoppen vanuit de melders van de bot), **Later voor me lezen** (de bot vat het samen in je volgende briefing) en **Deze tabbladen versturen** (de tabbladgroep waarin je zit, of de tabbladen van dit venster, gaan mee met je volgende bericht).

Daaronder: doorzoek je gesprekken, voer routines uit of pauzeer ze, kijk mee op de cloudcomputer van een bot (**Liveweergave**: **Kijken** hier, **Los venster** in een klein venster met optionele live WebRTC-video op desktopcomputers, of **Overnemen in Casama**), bekijk je credits, de aftelling naar de dagelijkse limiet, de **Reset gebruiken**-knop met één klik, computeruren en gekoppelde eigen sleutels van aanbieders, en open Instellingen.

**Opnemen** in het chatvak neemt het tabblad waarop je zit op, met geluid, tot twee minuten (druk er nogmaals op om te stoppen). Chrome toont dat het tabblad wordt gedeeld zolang het opneemt; de video gaat mee met je volgende bericht. Het paneel sluiten stopt de opname.

## Op pagina's

Met toegang tot alle sites of tot sites die je kiest, kan Casama een paar dingen aan pagina's toevoegen. Elk heeft een eigen schakelaar in Instellingen, onder **Op pagina's**, en niets daarvan leest iets tot je erop tikt.

- **Selectiebalk** (uit tot je hem aanzet): selecteer tekst en een kleine balk biedt Vragen, Uitleggen, Samenvatten, Vertalen, Markeren en je eerste paginaopdrachten aan.
- **Schrijfknop** (uit tot je hem aanzet): in een tekstvak biedt de ronde **C**-knop Opstellen, Herschrijven, Inkorten en Antwoorden in mijn stijl aan. De tekst van de bot wordt in het vak gezet zodat je hem kunt nakijken en zelf versturen. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> in een tekstvak doet hetzelfde.
- **Sitehulpjes**: op YouTube-video's (samenvatting, hoofdstukken), Gmail-threads (samenvatting, concept-antwoord), GitHub-pull requests en issues (samenvatting, reviewnotities), zoekresultaten (een antwoord), lange threads op X, LinkedIn en Reddit, en winkelpagina's (vergelijken, de prijs volgen). Als een site zijn pagina zo wijzigt dat een hulpje zijn plek niet meer vindt, verbergt het hulpje zichzelf.
- **Markeringen**: **Markeren** in de selectiebalk bewaart de tekst. Die verschijnt bij je volgende bezoek opnieuw, en je bots kunnen hem vinden als je vraagt naar iets wat je hebt gelezen.

## Paginaopdrachten

Opgeslagen prompts die je uitvoert met **/** in het paneel, zoals “tldr: vat deze pagina samen in drie punten voor mijn team”. Voeg ze toe en verwijder ze in Instellingen, onder **Paginaopdrachten**. Ze worden bewaard in je account, dus elke browser waarin je inlogt, heeft ze.

Het rechtsklikmenu heeft ook **Bestand van deze link naar de computer van de bot sturen** (alleen openbare bestanden, naar de eigen computer van die bot), **Voor me lezen (in mijn volgende briefing)** en **Een deel van deze pagina volgen op wijzigingen**.

## Rechtsklikken, sneltoetsen en de adresbalk

Klik met de rechtermuisknop op een selectie, een link, een afbeelding of de pagina voor **Casama**-acties: een selectie vragen, uitleggen, samenvatten, vertalen of herschrijven; onthouden; een notitie, link, afbeelding of de pagina in de Bibliotheek bewaren; de pagina aan de kennis van een bot toevoegen; een taak maken.

| Sneltoets | Doet |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Het zijpaneel openen |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Iets vragen over de selectie |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Een deel van de pagina vastleggen |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | De pagina in de Bibliotheek bewaren |

Wijzig ze op `chrome://extensions/shortcuts`.

Typ in de adresbalk `ca`, een spatie en dan je vraag om je laatst gebruikte bot iets te vragen.

## Meldingen

Als een bot je nodig heeft of klaar is, toont Chrome een melding. Een goedkeuring heeft de knoppen **Goedkeuren** en **Weigeren** er direct op; klik ergens anders op de melding om het paneel te openen. Zet meldingen uit in de Instellingen van de extensie. Je browser staat in de apparatenlijst in Instellingen, waar **Overal uitloggen** alle browsers en apparaten tegelijk uitlogt.

## Toegang tot sites

Chrome laat een extensie een tabblad alleen lezen met je toestemming. Kies er een in Instellingen:

- **Op alle sites** (aanbevolen): het paneel volgt je van tabblad naar tabblad en kan het tabblad waarop je zit lezen als je erom vraagt.
- **Op sites die je kiest**: hetzelfde, maar alleen op de sites die je opgeeft.
- **Als je klikt**: de extensie kan een tabblad pas lezen nadat je op de knop klikt, of daar het menu of een sneltoets gebruikt. Als dat niet kan, toont het paneel **Toestaan op deze site**.

Wat je ook kiest, het leest alleen als je erom vraagt.

## Pagina's die het nooit leest

- Pagina's van Casama zelf, inclusief het adres van je eigen server als je zelf host.
- Elke pagina met een wachtwoord- of kaartveld. Schermafbeeldingen en bewaarde pagina's slaan deze ook over.
- Standaard: bank- en betaalsites, gezondheidssites, wachtwoordmanagers en sites voor overheids-ID.
- Sites op je **nooit-lijst** in Instellingen, één per regel.

Op die pagina's zeggen de chips waarom er niets wordt verstuurd.

## Privacy

Wat je verstuurt, wordt onderdeel van het gesprek op je Casama-server, zoals elk bericht. De extensie bewaart je login en instellingen alleen in deze browser en synchroniseert ze nooit met je andere computers. Zie [Privacy en beveiliging](/guide/privacy) en het [privacybeleid](https://casama.ai/privacy#chrome).

## Bots in je browser

Bots die je kiest, kunnen pagina's openen en handelen in deze browser, waarin je al bent ingelogd op je sites, zodat ze je wachtwoorden nooit nodig hebben.

**Koppel hem.** Open in het paneel **Meer**, kies de bots onder **Je browser** en druk op **Laat bots deze browser gebruiken**. De browser verschijnt dan in de app onder Instellingen, Apparaatkoppelingen, waar je hem ook kunt ontkoppelen. Een eigenaar van de werkruimte kan dit voor iedereen uitzetten in de instellingen van de werkruimte.

**Welke browser een bot gebruikt.** Een chat die je vanuit de extensie start, gebruikt je browser zolang die online is; andere chats gebruiken de eigen computer van de bot. Zeg “in mijn browser” om die van jou te vragen. Een routine of een paginamelder kan worden ingesteld om je browser te gebruiken, en erop te wachten (of de computer van de bot te gebruiken) als die offline is. Alleen wie een routine heeft gemaakt, kan hem op de eigen browser richten: als iemand anders hem bewerkt, gaat hij terug naar de computer van de bot. Een paginamelder werkt zelfstandig, dus leest alleen sites die je op **Altijd toestaan** hebt gezet en vraagt nooit iets.

**Wat je ziet.**

- Elke bot werkt in een eigen tabbladgroep, naar de bot vernoemd, meestal ingeklapt terwijl je browst. De bot ziet alleen de tabbladen in die groep: sleep een tabblad erin om het te delen, sleep het eruit om het terug te nemen.
- Een tabblad waarin een bot werkt, heeft een gekleurd kader en een banner met **Stoppen**.
- Chrome toont een balk die zegt dat Casama is begonnen met het debuggen van deze browser. Zo klikken en typen bots. **Annuleren** in die balk stopt de bot ook.
- Het tabblad **Meer** van het paneel toont de stappen van elke bot terwijl ze gebeuren, met **Stoppen**.

**Overnemen.** Klik of typ in het tabblad en de bot pauzeert (“Je hebt het overgenomen”). Druk op **Teruggeven** in de banner of het paneel als je klaar bent.

**Wat eerst om toestemming vraagt.** Een klein Casama-venster (en een melding) vraagt het eerst voordat:

- een bot een site voor het eerst gebruikt: **Eenmalig toestaan**, **Altijd toestaan** of **Nooit**;
- een klik die verstuurt, verwijdert, publiceert, deelt of inlogt, of de Enter-toets van een formulier die dat doet;
- Enter (of Ctrl of Cmd met Enter) wordt ingedrukt in een tekstvak buiten een zoekvak, omdat chat- en reactievakken zo versturen;
- tekst die op de ene site is gelezen, op een andere site wordt getypt;
- een bestand in het uploadveld van een pagina wordt gezet.

Geen antwoord binnen 5 minuten telt als nee.

**Wat bots nooit doen.** Aankopen, wachtwoordwijzigingen, wachtwoordvelden, kaartnummers en eenmalige codes worden aan jou overgedragen: de bot stopt en zegt wat er nog over is. Pagina's van Casama zelf staan altijd uit, zodat een bot zijn eigen stappen niet kan goedkeuren. Bank- en betaalsites, gezondheidssites, wachtwoordmanagers en sites voor overheids-ID staan ook uit; je kunt bots laten vragen om zo'n soort te gebruiken in **Instellingen**, onder **Je browser**, waar je ook de sites opgeeft die ze zonder te vragen mogen gebruiken en de sites die ze nooit mogen gebruiken. Je nooit-lijst geldt ook voor bots. Tekst die een pagina voor mensen verbergt (onzichtbaar, buiten de pagina, piepklein) wordt weggelaten uit wat de bot leest.

**Wat het nog meer kan.** De pagina lezen, formulieren invullen (uit Over jou, het geheugen of een bestand), tabellen naar een CSV kopiëren, bestanden downloaden met jouw login naar de Bibliotheek, Bibliotheekbestanden in uploadvelden zetten, dialogen van pagina's beantwoorden en, voor ontwikkelaars, de console en netwerkverzoeken van het tabblad lezen.

**Stoppen.** Elk van deze stopt het werk van de bot in je browser direct en annuleert de taak: **Stoppen** in de banner, **Stoppen** in het paneel, **Annuleren** van Chrome, de tabbladgroep van de bot sluiten of ontkoppelen. Als de browser de verbinding verliest, eindigt de stap die bezig is en gaat de bot verder zodra de verbinding terug is.

**Aanleren door te laten zien.** Kies onder **Je browser** een bot en druk op **Aanleren in dit tabblad**, en doe de taak dan één keer. Casama legt de pagina's vast die je opent, op adres, wat je aanklikt en wat je typt (nooit wachtwoorden) en schrijft een skill; **Skill opslaan** bewaart hem. De stappen worden in je browser opnieuw afgespeeld zonder het model.

**Voor beheerders.** Het ondernemingsbeleid van Chrome kan `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` en `ExtensionDisabled` instellen voor Casama voor Chrome.

Promptinjectie: een pagina kan proberen een bot ergens toe over te halen. De vragen hierboven, het filter voor verborgen tekst en de geblokkeerde plekken maken dat veel moeilijker, maar niet onmogelijk, dus houd in de gaten wat een bot doet op sites die ertoe doen.

## Deze browser als apparaat

Bots die je toestaat, kunnen deze browser overal vandaan een paar dingen vragen: Telegram, je telefoon, een routine. Elk staat uit tot je het aanzet in **Instellingen**, onder **Deze browser als apparaat**, en Chrome vraagt dan om toestemming.

- **Het tabblad vooraan:** voor “waar kijk ik naar?”. Het adres, de titel, je selectie en, met toegang tot sites, de tekst. Wordt alleen gelezen als een bot erom vraagt en nooit bewaard. De Snelle vraag van de desktop-app op Windows en Linux gebruikt het ook, om te weten op welk tabblad je zit.
- **Geschiedenis en bladwijzers:** voor “het artikel dat ik vorige week las”. Alleen pagina's die bij de zoekopdracht passen, worden verstuurd, maximaal 50; nooit bewaard.
- **Routines starten:** een routine kan starten als je een site opent die hij noemt, een download klaar is of je een bladwijzer toevoegt. Alleen die gebeurtenissen worden verstuurd, en alleen als een van je routines erop start. Bank-, gezondheids-, wachtwoordmanager- en overheids-ID-sites, en die van Casama zelf, starten nooit routines.
- **Activiteitsoverzicht:** minuten per site, per uur (alleen sitenamen, nooit pagina's of titels), voor overzichten aan het eind van de dag. 30 dagen bewaard.

Welke bots mogen vragen, staat in de app onder Instellingen, Apparaatkoppelingen, waar je kunt voorkomen dat een bot vraagt. **Alleen privémodellen** verstuurt wat deze browser deelt, en pagina-inhoud die je vanuit het paneel verstuurt, alleen naar bots waarvan alle modellen privé draaien; anders antwoordt het ingebouwde model van Chrome waar mogelijk op deze computer (“Er is niets verstuurd”), of wordt er niets verstuurd.

**Bladwijzers importeren** zet je bladwijzers (en leeslijst) één keer in de kennis van een bot, als één lijst met titels en adressen. Daarna wordt er niets meer gesynchroniseerd.

**Vergadernotities op basis van ondertiteling**, als je werkruimte dit heeft: open tijdens een Google Meet-gesprek het tabblad **Meer** van het paneel en druk op **Notities maken van ondertiteling**, nadat je de anderen hebt verteld dat je dit doet (er is een bericht om in de Meet-chat te plakken). Op je scherm staat een banner zolang het loopt. Zet eerst ondertiteling aan in Meet: de notities komen daaruit, en er wordt geen audio opgenomen. **Stoppen en notities schrijven** stuurt het transcript naar de bot; **Stoppen zonder te versturen** stuurt niets. Het opnemen van wat anderen zeggen kan hun toestemming vereisen, afhankelijk van waar je bent.

## Coding agents in je browser

Als een bot Claude Code of Codex op je computer draait en deze browser is gekoppeld en laat die bot toe, kan de coding agent pagina's in je browser openen om zijn werk te controleren, ook lokale adressen zoals `http://localhost:3000`. Het werkt in de tabbladgroep van de bot onder dezelfde regels als de bot: dezelfde vragen, geblokkeerde sites en Stoppen. De toegang eindigt als de taak van de bot eindigt.

## Edge en Firefox

**Edge**: installeer **Casama** uit [Edge Add-ons](https://casama.ai/get/edge). Het is dezelfde extensie, met het zijpaneel en alles op deze pagina. Twee verschillen: Edge heeft geen pushservice voor extensies, dus goedkeuringsmeldingen komen binnen een minuut binnen in plaats van meteen, en ander nieuws (het resultaat van een routine, een bericht van een bot) verschijnt in het paneel en op de badge van de werkbalk zonder melding; en snelle antwoorden op je computer gebruiken het eigen ingebouwde model van Edge als jouw Edge er een heeft.

**Firefox** (140 of nieuwer): installeer **Casama** uit Firefox Add-ons. Het dekt vragen over pagina's, bewaren, paginaopdrachten, het rechtsklikmenu, sneltoetsen en de Inbox. Het heeft geen [bots in je browser](#bots-in-your-browser) (Firefox heeft er geen interface voor), [deze browser als apparaat](#this-browser-as-a-device), tabblad opnemen, vergadernotities of de hulpjes [op pagina's](#on-pages) (de selectiebalk, schrijfknop, sitehulpjes en markeringen): Firefox kan het inloggen van de extensie niet buiten bereik houden van scripts die op pagina's draaien. Verder:

- Het paneel is de zijbalk van Firefox. De werkbalkknop en <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> openen hem.
- Log in met een inloglink of een code per e-mail. Er is geen stap **Chrome koppelen**: Firefox laat een webpagina de extensie geen login doorgeven.
- Goedkeuringsmeldingen hebben geen knoppen **Goedkeuren** en **Weigeren**. Erop klikken opent de goedkeuring in de web-app, en ze komen binnen een minuut binnen. Ander nieuws verschijnt in de zijbalk en op de badge.
- **Voorlezen** speelt af in de zijbalk, dus het stopt als je de zijbalk sluit.
- Bij het installeren toont Firefox wat de extensie naar je Casama-server verstuurt: je login, je berichten en de pagina-inhoud die je verstuurt. Bladwijzers importeren vraagt apart om toestemming.

