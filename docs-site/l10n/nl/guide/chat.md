# Chatten met een bot

In een chat geef je een bot werk en zie je het gebeuren: de antwoorden, elke stap die de bot zet, de bestanden die hij maakt en de vragen die hij aan je heeft. Elke bot houdt zijn eigen gesprekken bij, en wat de bot in de ene chat leert, kan hij in de andere terughalen.

## Een gesprek beginnen

1. Kies een bot in de zijbalk (op een telefoon tik je erop in **Chats**).
2. Typ in het berichtveld en verstuur.

Op een computer opent Casama de chat die je als laatste open had, klaar om in te typen.

Als je een bot opent, kom je in je chat **Algemeen** met die bot. Daar praat je dagelijks en daar neemt de bot contact met je op: ochtendbriefings, resultaten van routines en suggesties komen daar binnen.

Werk dat een eigen ruimte nodig heeft, draait in een **onderwerp**:

- **Doen** bij een suggestie opent een onderwerp waarin de bot het werk doet en daarna een resultaat van één regel in Algemeen plaatst, met een link naar het onderwerp.
- Om zelf een onderwerp te starten, kies je **Nieuw onderwerp**.
- Onderwerpen waar iets speelt, staan als chips bovenaan in Algemeen. **Wacht op jou** komt eerst, daarna de onderwerpen waar de bot mee bezig is.
- **Alle onderwerpen** toont ze allemaal. Onderwerpen die een week stil liggen, gaan naar **Ouder**.
- Binnen een onderwerp brengt de chip **Algemeen** je terug.

Nieuwe onderwerpen krijgen een titel op basis van hun eerste berichten. Om een onderwerp te hernoemen of vast te zetten, open je **Onderwerpen** via het menu **Meer** (**…**) van de chat en gebruik je het menu op de rij: **Hernoemen**, **Vastzetten** of **Losmaken**. Vastgezette onderwerpen blijven bovenaan, na Algemeen en alles wat op je wacht, en gaan nooit naar **Ouder**. Algemeen kun je niet hernoemen of vastzetten.

Lange chats blijven snel en goedkoop: als de geschiedenis van een chat boven ongeveer 16.000 tokens uitkomt, houdt de bot het recentste deel woordelijk bij en van de rest een samenvatting.

Een open chat blijft live op elk apparaat. Een bericht dat je op je telefoon verstuurt, verschijnt op je laptop met dezelfde chat open, met het antwoord van de bot dat live binnenkomt. Hetzelfde geldt voor een collega in een gedeelde chat of een routine die erin post. De botlijst wordt ook live bijgewerkt, dus een bot die op het ene apparaat is gemaakt, verschijnt op de andere.

Op de desktop en het web verstuurt **Enter** je bericht en begint **Shift+Enter** een nieuwe regel. Op telefoons gebruik je de verzendknop. Een bericht dat je nog niet hebt verstuurd, wordt als concept bewaard, ook op het web, tot je het verstuurt of uitlogt.

## Terwijl de bot werkt

Een bot zegt eerst in één korte regel wat hij gaat doen en werkt dan rustig door, terwijl elke tool die hij gebruikt (een opdracht, een bestand, de browser, een zoekopdracht op het web) als stap in de chat verschijnt. Korte voortgangsregels na de eerste worden achtergehouden, tenzij er een rustige minuut voorbij is (of de notitie lang is), zodat de chat overzichtelijk blijft terwijl de stappenlijst de voortgang toont. Bij langere uitvoeringen klappen eerdere stappen in achter **… eerdere stappen tonen**.

- **Stoppen** beëindigt de huidige uitvoering. Het staat op de plek van **Versturen** zolang het berichtveld leeg is. Een gestopt verzoek blijft gestopt: de bot pakt het bij je volgende bericht niet weer op, tenzij je het opnieuw vraagt.
- **Activiteit** (open het menu **Meer**, dan **Botprofiel** → **Geavanceerd** → **Activiteit**) toont elke uitvoering van de bot. Elke uitvoering opent een **Tijdlijn van uitvoeringen** met alle gebeurtenissen, de kosten en tokens.
- Als een uitvoering mislukt, zegt de chat in gewone woorden waarom, met **Details** en **Tijdlijn van uitvoeringen openen**.
- Als een uitvoering al zijn stappen of tijd gebruikt, antwoordt de bot toch met wat er is gelukt, wat het blokkeerde en wat hij voorstelt. Onder het antwoord verschijnt **Ga door**, zodat je met één tik verdergaat waar het stopte.
- Vraag een bot vanuit een andere chat waar hij mee bezig is, en de bot weet van zijn werk elders.

### Meer sturen terwijl de bot werkt

Je hoeft niet te wachten. Begin in een chat met één bot gewoon te typen terwijl de bot werkt, en **Stoppen** verandert in **Versturen**. Je bericht sluit aan bij de lopende uitvoering: voor de volgende stap leest de bot het, gemarkeerd als verstuurd tijdens het werk, en beslist de bot of het erbij past, of daarop overstapt, of eerst afmaakt wat bezig is. Als de uitvoering eindigt voordat de bot je bericht ziet, krijgt het bericht een eigen vervolguitvoering.

Groepschats werken anders: elk bericht daar start nieuwe uitvoeringen voor de bots die het wakker maakt. Zie [Groepschats](/guide/group-chats).

## Bestanden bijvoegen

1. Kies **Bijvoegen** en dan **Bestanden**, **Fotobibliotheek** of **Foto maken**. Op de desktop en het web kun je bestanden ook op de chat neerzetten, of een afbeelding plakken met **Cmd+V** (macOS) of **Ctrl+V**. Op Android kun je vanuit een andere app een afbeelding, video of bestand delen met Casama.
2. Bestanden worden meteen geüpload naar `~/workspace/uploads` op de computer van de bot. Versturen wacht tot ze klaar zijn.
3. Schrijf je bericht en verstuur het.

| Regel | Limiet |
| --- | --- |
| Bestanden per bericht | 10 |
| Grootte van één bestand | 25 MB |
| Afbeeldingen die ook aan visiemodellen worden getoond | De eerste 4, elk tot 5 MB |

Elk model ziet de lijst met bijgevoegde bestanden (pad, naam, type en grootte) en kan ze openen op zijn computer. **Fotobibliotheek** is beschikbaar op mobiel en macOS, en **Foto maken** op mobiel. Een bot zonder computer kan geen bijlagen aannemen. Bestanden gaan naar de standaardcomputer van de bot, anders naar de eigen computer van de bot, anders naar de teamcomputer; nooit naar een andere computer in de werkruimte.

## Bestanden die de bot deelt

Als een bot een bestand maakt, linkt hij ernaar met het pad op de computer van de bot, zoals `[report.md](workspace/report.md)`. Die bestanden verschijnen onder het antwoord: afbeeldingen (PNG, JPEG, GIF, WebP) als miniaturen, en documenten, gegevens, code, archieven, audio en video als bestandskaarten, tot 8 per antwoord.

Afbeeldingen en video's die een bot genereert, verschijnen vanzelf onder het antwoord, ook als de bot geen computer heeft. Video's op de computer van een bot tonen een eerste beeld en hun lengte zodra de computer wakker is; ernaar kijken maakt een slapende computer nooit wakker.

Casama controleert zelf elk verzoek om een afbeelding of video voordat die wordt gemaakt, welke sleutel of welk model de bot ook gebruikt: Casama maakt geen seksuele inhoud met minderjarigen, geen seksuele of naakte beelden van echte mensen (ook niet op basis van een foto die je stuurt) en geen grafisch geweld of bloederige beelden, en de bot vertelt je waarom.

Tik op een bestand om de voorvertoning te openen en kies dan **Openen**, **Bewaren** of **Delen**. Bestanden zonder voorvertoning kun je nog steeds openen of bewaren. Alles wat een bot op zijn computer maakt, blijft ook in zijn **Bestanden** staan; zie [Computers](/guide/computers). Bestanden waar een antwoord naar linkt, worden ook bewaard in de [Bibliotheek](/guide/library). Als het antwoord van een bot linkt naar een bestand dat er niet is, laat Casama de bot het antwoord herstellen voordat je het ziet.

## Afbeeldingen en documenten bewerken zonder computer

Een bot kan vanuit de chat aan een afbeelding of document werken, ook als de bot geen computer heeft, of als de bot je eigen computer gebruikt en je geen mappen hebt gedeeld. De nieuwe kopie verschijnt onder het antwoord en het origineel blijft zoals het was.

- **Afbeeldingen:** bijsnijden op een vak of vorm (vierkant, 16:9, 4:5 enzovoort), formaat wijzigen, draaien, spiegelen, converteren tussen PNG, JPEG en WebP, of een kleiner bestand maken. Locatie- en cameragegevens worden uit de kopie verwijderd.
- **Documenten:** de tekst lezen van een pdf, Word-bestand (.docx), CSV, Markdown, HTML of tekstbestand. Gescande pdf's hebben geen tekst om te lezen.
- **Pdf's:** pdf's en foto's samenvoegen tot één pdf (bonnetjes, scans), pagina's bewaren, herordenen of weglaten, pagina's draaien, of een pdf opsplitsen.
- **Nieuwe pdf- en Word-bestanden:** vraag om iets “als pdf” of “als Word-document” en de bot schrijft het: koppen, lijsten, tabellen, citaten, code en afbeeldingen uit de chat, met paginanummers. Chinees, Japans en Koreaans werken ook.
- **QR-codes:** maak er een voor een link, tekst of wifinetwerk, of lees de code in een foto.

Elk bestand mag maximaal 50 MB zijn, en afbeeldingen tot ongeveer 50 megapixels. HEIC-foto's van een iPhone hebben de computer van de bot nodig. Videobewerkingen ook.

Een bot kan ook gesproken audio maken, zoals een voice-over, die onder het antwoord wordt afgespeeld. Zie [Spraak en gesprekken](/guide/voice#bots-that-make-spoken-audio).

## Interactieve kaarten

Voor keuzes en korte formulieren kan een bot in de chat een interactieve kaart tonen in plaats van je te laten typen: knoppen, optiechips, een paar velden. De setupinterview en de welkomstchat gebruiken ze.

- Tik op een knop of vul de velden in en verstuur. Je antwoord wordt verstuurd als een gewoon bericht dat samenvat wat je hebt gekozen.
- Een lijst met antwoorden heeft letters (A, B, C…). Een kaart met twee of meer vragen stelt ze één voor één: beantwoord en tik op **Volgende**, of op **Overslaan**; de laatste stap heeft de eigen knop van de kaart.
- Een beantwoorde kaart blijft in de thread staan, gedimd en gemarkeerd met **Verzonden**.
- Een bot toont één kaart tegelijk en wacht op je antwoord voordat de bot verdergaat.
- De verzendknop van een formulier kan uit blijven tot de nodige velden goed zijn ingevuld, zoals een naam of een geldig e-mailadres. Houd de aanwijzer erboven of druk lang om te zien wat er ontbreekt.
- Een kaart kan een kaartweergave tonen, of een video of audiofragment afspelen met een afspeelknop.
- Bots vragen op een kaart niet om wachtwoorden of sleutels, omdat wat je verstuurt in de chat blijft staan. Ze vragen erom met een beschermde kaart die de waarde in plaats daarvan bij je geheimen opslaat.
- Links op een kaart openen in je browser, en alleen bij webadressen.
- Als een kaart niet kan worden getekend, zie je “Dit deel van het antwoord kon niet worden getoond.”

Kaarten gebruiken het open A2UI-protocol en worden door de app zelf getekend, in het eigen thema. Een kaart tonen heeft nooit je goedkeuring nodig.

## Een skill gebruiken met /

Om zeker te zijn dat een bot een bepaalde skill volgt, voeg je die bij je bericht.

1. Typ `/` in een leeg berichtveld. De ingeschakelde skills van de bot verschijnen onder **Skill bijvoegen**.
2. Blijf typen om te filteren en kies dan een skill. Die verschijnt als chip boven het veld.
3. Schrijf je bericht en verstuur het.

De bot laadt de instructies van de skill voordat de bot begint. Je kunt tot vijf skills bij één bericht voegen. Zie [Skills](/guide/skills).

## Bewerken en opnieuw versturen

Je kunt een bericht dat je hebt verstuurd aanpassen en het gesprek vanaf dat punt opnieuw laten lopen.

1. Druk lang op je bericht (of klik er met de rechtermuisknop op) en kies **Bewerken**.
2. Pas de tekst aan en verstuur. De bot antwoordt op de nieuwe versie.

De oorspronkelijke versie en de antwoorden erop blijven bewaard. Berichten met meer dan één versie tonen pijlen (**Vorige versie**, **Volgende versie**) om ertussen te wisselen. Bijlagen en skills van het origineel gaan mee. Alleen de getoonde versie bereikt het model.

Bewerken werkt op je eigen berichten in chats met één bot, en niet terwijl er een uitvoering loopt.

## Berichtacties

Met een muis houd je de aanwijzer boven een bericht om de acties te zien in een kleine balk eronder. Rechtsklikken voegt ze toe aan het tekstmenu. Op een touchscreen druk je lang op een bericht: de bubbel krimpt een beetje terwijl je vasthoudt, daarna opent het menu.

| Actie | Wat het doet |
| --- | --- |
| **Kopiëren** | Kopieert de tekst. |
| **Bewerken** | Alleen je eigen berichten; zie hierboven. |
| **Voorlezen** | Leest een antwoord voor met de stem van de bot. Zie [Spraak en gesprekken](/guide/voice). |
| **Tekst selecteren** | Opent de tekst zodat je een deel ervan kunt selecteren (alleen via het menu). |
| **Delen** | Opent het deelvenster van je systeem. |
| **Opnieuw genereren** | Bij het antwoord van een bot: stelt dezelfde vraag opnieuw. Het oude antwoord blijft één pijl verderop staan, net als bij een bewerking. Alleen in chats met één bot. |
| **Bericht verwijderen** | Verwijdert één bericht voor iedereen in de chat. De berichten eromheen blijven staan. |

Opnieuw genereren en Bericht verwijderen zijn verborgen terwijl de bot werkt. Je kunt je eigen berichten verwijderen; wie de chat is gestart en de beheerders van de bot kunnen elk bericht erin verwijderen.

## Wanneer berichten zijn verstuurd

De chat zet een klein label waar de dag wisselt (“Vandaag · 15:42”, “Gisteren · 9:05”, “ma 16 nov · 8:15”) en, binnen een dag, de tijd na een pauze van een uur of langer. De eigen tijd van een bericht staat in het menu: bovenaan als je lang drukt, of aan het einde van de balk bij hoveren met een muis (houd de aanwijzer boven de tijd voor de volledige datum). Schermlezers lezen de tijd na elk bericht voor.

## Reacties

Reageer met een emoji op elk bericht, van jou of van de bot:

- **Aanraken:** druk lang op een bericht en tik bovenaan het menu op 👍 ❤️ 😂 😮 😢 of 👎, of op **+** voor een andere emoji. Dubbeltik op een bericht om ❤️ te sturen.
- **Muis:** houd de aanwijzer boven een bericht en klik op de smiley in de balk, of klik met de rechtermuisknop en kies **Reageren**.

Elke emoji verschijnt als chip onder het bericht met het aantal reacties; die van jou heeft een omlijning. Tik op een chip om die reactie toe te voegen, of tik op je eigen chip om hem in te trekken. Houd een chip ingedrukt (rechtsklik met een muis) om te zien wie heeft gereageerd, met een tabblad per emoji; tik daar op je eigen rij om de jouwe te verwijderen.

Je hebt één reactie per bericht: als je een andere emoji kiest, vervangt die de eerste. Iedereen in de chat ziet reacties direct, op elk apparaat. Reacties sturen geen meldingen.

**De bot ziet ze.** Een reactie start nooit een uitvoering; de volgende keer dat de bot in die chat werkt, staan de reacties op eerdere berichten in de geschiedenis. Een 👍 of ❤️ laat de bot weten dat een antwoord werkte; een 👎 of 😢 telt als een correctie, en bij een antwoord waarin een skill is gebruikt kan het ertoe leiden dat de bot een betere versie van de skill voorstelt (zie [Skills](/guide/skills)).

**De bot reageert ook, af en toe.** Als je bericht een gevoel bevat (goed nieuws, een grap, iets liefs, iets moeilijks), kan de bot er een emoji op zetten en toch een antwoord schrijven. De bot kiest de emoji die past, niet alleen uit de snelle zes. Een bericht dat geen antwoord nodig heeft, zoals “bedankt”, krijgt misschien alleen een 👍. De meeste berichten krijgen geen reactie: nadat de bot op een bericht van jou heeft gereageerd, laat de bot je volgende drie met rust. Zeg dat de bot moet stoppen met reageren en de bot stopt, en onthoudt dat voor latere chats. In chats die uit een chatapp komen, is de reactie van de bot daar ook te zien (zie [Chatapps](/guide/chat-apps#reactions)).

## Zoeken in een chat

Open het menu **Meer** (**…**) en kies **Zoeken in chat**, of druk op **Cmd+F** (macOS) of **Ctrl+F**. Typ om de treffers te zien en er doorheen te stappen. Zoeken kijkt door de berichten die tot nu toe zijn geladen; scrol omhoog om oudere te laden.

## Een chat verwijderen

1. Open in de chat het menu **Meer** (**…**) en kies **Chat verwijderen**. Je kunt een chat ook verwijderen via **Onderwerpen**: gebruik het menu op de rij. Als je Algemeen verwijdert, wordt je meest recente onderwerp Algemeen.
2. Als de bot dingen heeft gemaakt in deze chat, telt de bevestiging ze mee en biedt **Ook de N dingen verwijderen die hier zijn gemaakt**. Dat staat uit, tenzij je het aanvinkt.
3. Bevestig.

De berichten, foto's en bestanden van de chat worden verwijderd voor iedereen die de chat kan zien. Gebruiksgegevens blijven bewaard, en alles wat de bot uit de chat heeft onthouden, blijft in het geheugen van de bot. Een verwijderde chat met één bot begint opnieuw; na het verwijderen van een groepschat kom je terug bij je chats. Je kunt een chat niet verwijderen terwijl de bot erin werkt.

Je kunt chats verwijderen die je zelf bent gestart. Mensen die een bot beheren, kunnen elke chat ermee verwijderen. Om alles in één keer op te ruimen, open je het profiel van de bot en kies je **Alle chats verwijderen**; groepschats en chats waarin de bot bezig is, blijven staan. Om in plaats daarvan één bericht te verwijderen, gebruik je **Bericht verwijderen** (zie [Berichtacties](#message-actions)).

## Een chat exporteren of delen

Dit werkt voorlopig via de [API](/develop/api); de app heeft er nog geen knop voor.

- **Exporteren:** `GET /v1/conversations/{id}/export` downloadt de chat als Markdown, of als JSON met `?format=json`. Elk bericht heeft zijn auteur, tijd, tekst en de namen van bijgevoegde bestanden. Het bevat alleen de getoonde versie van de chat, en alleen wat jij kunt zien.
- **Link om alleen te lezen:** `POST /v1/conversations/{id}/share` met `{"public": true}` geeft een link terug die de chat alleen-lezen toont aan iedereen die hem heeft. Bijlagen worden bij naam vermeld, niet gedeeld. Opnieuw delen geeft een nieuwe link en stopt de oude; `{"public": false}` stopt het delen.

Alleen wie de chat is gestart en de beheerders van de bot kunnen hem delen. Een privéchat met persoonlijke gegevens van je apparaten kan niet worden gedeeld.

## Routines in je chat

Als je een bot in de chat vraagt om later iets te doen (“herinner me over een uur”, “elke werkdag om 9 uur”), maakt de bot een routine aan zonder het eerst te vragen. De resultaten van de routine komen terug in diezelfde chat, met een melding. In de thread verschijnt een uitvoering die door een routine is gestart als **Routine “…” is uitgevoerd** in plaats van als bericht van jou.

Routines die in Instellingen zijn gemaakt, en ochtendbriefings, komen in je chat **Algemeen** met die bot. Zie [Routines](/guide/routines).

## Zoeken

Zoeken vindt berichten, chats, herinneringen, skills, routines, tickets en bestanden in de hele werkruimte.

- **Desktop en web:** druk op **Cmd+K** (macOS) of **Ctrl+K**, of gebruik de zoekknop in de zijbalk.
- **Telefoons:** de zoekknop in de kop van **Chats**, naast **+**.

Voordat je typt, stelt zoeken voor waar je heen kunt: **Recent** gezocht (bewaard op dit apparaat), **Ga verder waar je was** met de bots met wie je het laatst hebt gepraat, **Wacht op jou** als er iets op je wacht, en **Ga naar** voor Snelle vraag, Taken, Skills en Instellingen.

Vanaf de eerste letter staan passende bots en plekken onder **Beste resultaten**. Vanaf twee letters komen de resultaten van de server erbij, gegroepeerd per soort. Tik op een chip onder het veld (**Alles**, **Chats**, **Herinneringen**, **Skills**, **Routines**, **Tickets** of **Bestanden**) om alleen die soort te doorzoeken; elke chip toont hoeveel er zijn gevonden. Als niets overeenkomt, start **Vraag … over “…”** een Snelle vraag aan de bot met wie je het laatst hebt gepraat.

Resultaten openen het onderdeel zelf: een bericht opent zijn chat met een scroll naar het bericht, een herinnering opent zijn editor, een routine wordt gemarkeerd in zijn lijst, een ticket opent zijn blad en bestanden openen in de voorvertoning. Op een tablet of computer gebruik je de pijltjestoetsen en **Enter** om een resultaat te openen, en **Esc** om te wissen of te sluiten. Zoeken omvat alleen bots en chats die je kunt zien.

Bestanden zoeken kijkt naar namen en inhoud onder `~/workspace` op maximaal drie computers die wakker zijn. Slapende computers worden niet gewekt voor een zoekopdracht; start er een om de bestanden ervan mee te nemen. Als versleuteling in rust aan staat, vindt zoeken titels en betekenis, niet de exacte woorden in versleutelde tekst. Zie [Privacy en beveiliging](/guide/privacy).

## Sneltoetsen

| Sneltoets | Waar | Wat het doet |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Desktop- en web-app | Opent zoeken. |
| **Cmd+F** / **Ctrl+F** | In een chat, desktop- en web-app | Zoeken in chat. |
| **Cmd+V** / **Ctrl+V** | In een chat, desktop- en web-app | Voegt een afbeelding van het klembord bij. |
| **Cmd+Shift+K** of **Ctrl+Shift+K** | Desktop-app, overal op de computer | Opent **Snelle vraag**: een snel verzoek dat een nieuwe chat start met de bot die je kiest. |
| **Een bot vragen**, **Een routine uitvoeren**, **Wat wacht op me** | Siri, Spotlight en Opdrachten op iOS 16 en macOS 13 of nieuwer. Versturen, Concept maken, Zoeken en Chat openen hebben iOS 27 of macOS 27 nodig. | Zie [Siri](#siri). |
| **Snelle vraag**, **Vraag …**, **Voer … uit** | Druk lang op het app-icoon op Android | Snelle vraag, vraag een van je eerste twee bots, of voer je eerste routine uit. |

## Siri

**Komt met de volgende app-update.** De apps in de stores hebben deze Siri-acties nog niet.

Zeg op een iPhone of Mac “Vraag het aan Casama”, “Voer een routine uit in Casama” of “Wat wacht op me in Casama”, of gebruik dezelfde acties in Opdrachten en Spotlight. Siri vraagt je eerst te ontgrendelen.

Op een iPhone heeft Siri de **Opdrachten**-app van Apple nodig. Als je die hebt verwijderd, kent Siri de acties van Casama niet: installeer hem opnieuw vanuit de App Store. De eerste keer vraagt iOS “Casama-opdrachten met Siri aanzetten?”: tik op **Zet aan**.

- **Een bot vragen** start een nieuwe chat met de bot die je noemt, of met de bot met wie je het laatst hebt gepraat (Siri zegt welke bot antwoordde), en leest het antwoord voor zonder de app te openen. Een antwoord dat langer duurt, loopt door: Siri zegt dat de bot nog bezig is en je krijgt een melding zodra het klaar is.
- Vragen gaat in twee stappen met de nieuwe Siri: zeg “Vraag het aan Casama”, wacht tot Siri vraagt wat je wilt vragen en zeg dan je vraag. Als je alles in één adem zegt, antwoordt Siri vaak zelf of gebruikt een andere app (bij “mail me …” Mail).
- **Een routine uitvoeren** start de routine meteen; het resultaat komt binnen zoals wanneer de routine zelf start.
- **Wat wacht op me** zegt hoeveel verzoeken, overnames en suggesties er op je wachten.
- Als de bot eerst je OK nodig heeft, zegt Siri dat: beantwoord het in de app.
- Met de app-vergrendeling of **Antwoordtekst verbergen** aan leest Siri geen antwoorden voor. Zie [Privacy](/guide/privacy#siri-and-spotlight).

Op iOS 27 en macOS 27 gebruikt Siri met Casama ook de bericht- en zoekacties van Apple:

- **Een bericht versturen**: zeg “Laat Milo in Casama het weer checken” (gebruik de naam van een willekeurige bot). Siri toont een voorvertoning met je woorden, **Annuleren** en **Versturen**. Na **Versturen** zegt Siri dat het is verstuurd. Er start een nieuwe chat met die bot. Het antwoord komt binnen in de app en als melding; Siri wacht er niet op. Met spraak verstuur je alleen tekst: foto's, bestanden, plekken en geplande berichten voeg je toe in de app.
- **Een bericht opstellen**: zeg “Zet een bericht voor Milo in Casama klaar met …”. Siri toont dezelfde voorvertoning. Op iOS 27 verstuurt Siri het als je op **Versturen** tikt.
- **Zoeken**: zeg “Zoek in Casama naar facturen” om de zoekfunctie van Casama met die woorden te openen.
- **Een chat openen**: Siri kan een van je chats openen op basis van de titel.
- Om een bot op naam te vinden, gebruikt Siri de namen die Casama in Spotlight zet. Versturen met spraak werkt dus alleen met **Tonen in Spotlight en Siri** aan en de app-vergrendeling uit. Met de app-vergrendeling aan wordt er niets gedeeld met Spotlight of Siri en kan Siri je bots niet op naam vinden: Siri kiest dan misschien een contact met een vergelijkbare naam en meldt dat er iets misging.

Op iOS 18 en macOS 15 of nieuwer verschijnen je bots, routines en chattitels in Spotlight. Op iOS 27 en macOS 27 verschijnt elke bot en chat één keer. Een tik op een bot opent de chat ermee, een tik op een routine opent het scherm **Routines** van de bot, en een tik op een chattitel opent die chat. Met **Instellingen → Privacy → Tonen in Spotlight en Siri** zet je dit uit.

## Offline

De mobiele en desktop-apps bewaren een kopie van wat ze je hebben getoond: je werkruimtes, je bots en de laatste 100 berichten van elke chat die je hebt geopend. Chats openen direct vanuit deze kopie en worden daarna vernieuwd vanaf de server.

Als je offline bent, opent de app nog steeds en blijf je ingelogd. Opgeslagen bots en berichten blijven zichtbaar, en de chat toont **Offline. Opgeslagen berichten worden getoond.** met **Opnieuw proberen**. Interactieve kaarten worden niet bewaard. De kopie wordt verwijderd als je uitlogt.

## Beperkingen

- De web-app bewaart geen offlinekopie, alleen je niet-verstuurde concepten.
- Bewerken en opnieuw versturen, en Opnieuw genereren, werken alleen in chats met één bot. In groepschats staan berichten op één lijn.
- Bestanden delen met Casama vanuit een andere app geeft op Android bestanden door. Op iOS alleen tekst.
- Exporteren en links om alleen te lezen zitten nog niet in de app; gebruik de API.
- Skills die je kiest met `/` gaan niet mee met een bericht dat je verstuurt terwijl de bot werkt.
- Reacties verschijnen niet in zoekresultaten, exports of links om alleen te lezen.
- Een samenvatting van het gesprek die vóór een bewerking is gemaakt (lange chats worden samengevat naarmate ze groeien) kan nog naar de andere versie verwijzen.
- Siri-zinnen vereisen iOS 16 of macOS 13; oudere systemen bieden ze niet aan. Spotlight vereist iOS 18 of macOS 15.
- **Een bot vragen** en **Een bericht versturen** van Siri starten elke keer een nieuwe chat; ze kunnen nog geen bestaande chat voortzetten.
- Siri wacht ongeveer 20 seconden op een antwoord op **Een bot vragen**; langere antwoorden komen als melding.

## Gerelateerd

- [Bots en modellen](/guide/bots)
- [Groepschats](/guide/group-chats)
- [Skills](/guide/skills)
- [Routines](/guide/routines)
- [Autonomie en goedkeuringen](/guide/autonomy)
