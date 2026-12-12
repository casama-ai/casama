# Een browser die je bots kunnen gebruiken op je telefoon, Mac of Linux-computer

Je bots surfen al op hun eigen computer. Op iPhone, iPad, Android, Mac (macOS 14 of nieuwer) en Linux (met WebKitGTK 4.1, versie 2.40 of nieuwer) kunnen ze ook een kleine browser gebruiken, rechtstreeks in Casama, terwijl jij meekijkt.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Wanneer hij wordt gebruikt

Voor gewoon onderzoek en routines op de achtergrond blijven bots hun eigen computer gebruiken, zodat ze kunnen doorwerken terwijl jij iets anders doet. Casama gebruikt of biedt de browser van je apparaat aan als dat helpt:

- **Je vraagt erom.** Zeg “open booking.com op mijn telefoon”, “op mijn Mac”, “op mijn computer” of “hier”.
- **Een site vraagt om je login of blokkeert de computer van de bot.** Casama toont direct in de chat een **Browserkeuze**-kaart: **Op deze telefoon / Op deze Mac / Op deze computer**, **In je Chrome** (als Casama voor Chrome online is) of **Op de computer van je bot**, met **Onthouden voor deze site**. Ook als een site een blokkadepagina gebruikt die Casama niet automatisch herkende, toont de bot deze kaart, zodat jij beslist.
- **Een site die je voor dit apparaat hebt onthouden.** Zodra je “Onthouden voor deze site” kiest (of een site toevoegt in Instellingen), openen je bots hem daar direct zonder te vragen.
- **Je hebt “Altijd dit apparaat” gekozen.** Dan gaat elke pagina die een bot opent in een chat die je open hebt naar deze browser, zodat je alles meekijkt wat hij doet. De eigen computer van de bot wordt alleen gebruikt als je erom vraagt, voor dingen die deze browser niet kan, of als je niet in de chat bent (routines blijven daar draaien).

## De browserknop

Een **wereldbolknop** staat in de bovenbalk van de chat van een bot, naast de belknop, overal waar de browser van dit apparaat klaarstaat. Tik erop om de browser te openen: de pagina die een bot gebruikt, of anders je eigen surfsessie met een adresveld. Houd de knop ingedrukt (op een computer: klik met de rechtermuisknop) voor **Bots surfen hier**, dezelfde schakelaar als **Altijd dit apparaat** in Instellingen. Als die aan staat, is de knop gekleurd.

Heb je dezelfde chat op meer dan één apparaat open (bijvoorbeeld je telefoon en je Mac of Linux-computer), dan opent Casama de ingebouwde browser op het apparaat waarvan je je laatste bericht hebt gestuurd.

## Instellen en instellingen

Er is geen losse koppelstap: zodra je inlogt op een ondersteunde telefoon, Mac of Linux-computer, staat hij klaar voor al je bots. Je kunt het altijd aanpassen onder **Instellingen → Apparaatkoppelingen → Browser op deze telefoon** (of **Browser op deze Mac** / **Browser op deze computer**):

- **Wanneer een bot een browser nodig heeft:** **Altijd dit apparaat**, **Vragen als het helpt** (standaard), **Altijd de computer van de bot** of **Dit apparaat voorkeur geven** (alleen voor logins en geblokkeerde sites).
- **Bots die hem mogen gebruiken:** **Al je bots** (standaard), of zet dat uit om bots afzonderlijk te kiezen.
- **Sites:** bekijk en verwijder onthouden sites (**Altijd**, **Computer van de bot (niet vragen)** of **Nooit**).
- **Inloggen op een site:** open zelf een site, log in en tik op **Mijn bots deze site laten gebruiken**. Niets van wat je zelf doorbladert, wordt ergens naartoe gestuurd.
- **Browsegegevens wissen:** logt deze browser uit bij elke site.

## Terwijl een bot daar werkt

- Op telefoons en in smalle vensters toont een kleine kaart in de chat de pagina; tik erop voor de volledige weergave. Op brede schermen (tablets, Mac en Linux) opent de browser in het zijpaneel naast de chat, met pictogramknoppen voor **Overnemen**, **Teruggeven** en **Stoppen**.
- Zolang een bot de pagina bestuurt, ligt er een gloeiend kader in je merkkleur om de pagina en laat de cursor van de bot zien waar die klikt en typt. Als de bot pauzeert om iets te vragen of het over te dragen, wordt het kader egaal amberkleurig. (Staat Beweging verminderen aan, dan blijft het kader egaal.)
- **Raak de pagina aan of klik erop en de bot pauzeert.** Tik op **Teruggeven** als je klaar bent.
- Voor een stap waarmee iets wordt verstuurd, geplaatst, verwijderd, gedeeld of ingelogd, vraagt de bot het eerst. Als je in je bericht hebt gevraagd om je aan te melden of in te loggen (“meld me aan op sitegpt.ai”), geldt dat als je ja voor de aanmeld- of inlogknop op de site die de bot ervoor opende, alleen in die uitvoering; al het andere vraagt nog steeds.
- **Inloggen:** als een site om een login vraagt, toont de bot een inlogkaart met **Inloggen op de pagina** (jij neemt over en typt het zelf) of **Login delen** (opgeslagen in de kluis voor die bot en die site, zodat Casama het alleen op de host van die site invult; de bot ziet het wachtwoord nooit). Google, Apple, Microsoft en PayPal laten je altijd zelf op de pagina inloggen.
- Aankopen en wachtwoordwijzigingen rond jij zelf af: de bot stopt en vertelt je wat er nog moet gebeuren.
- Kaartnummers typ je zelf in. **E-mailcodes:** als een site een eenmalige code mailt terwijl de bot je aanmeldt, kan de bot die vinden in zijn eigen mailbox, je gekoppelde Gmail of Outlook, of in een code die je in de chat hebt getypt. Casama vult hem eenmalig in op de site die hem stuurde, tijdens die uitvoering; hij komt nooit op een andere site terecht en de bot ziet hem nooit. Elk ander codeveld typ je zelf in.
- **Jouw beurt:** als een stap jou nodig heeft, zegt de bot eerst in de chat wat je moet doen (bijvoorbeeld “Typ de code uit je e-mail in het vak en tik op Teruggeven”), toont de pagina dezelfde regel en wacht de bot op **Teruggeven**. Hij vraagt je per veld maar één keer.
- Een bot ziet nooit wachtwoorden, kaartnummers of codes. In zijn antwoorden verschijnen het e-mailadres en telefoonnummer van je eigen account als “je e-mail” en “je telefoon”.
- **Stoppen** beëindigt het meteen.

## Goed om te weten

- **Telefoons:** werkt zolang die chat open op het scherm staat, en houdt het scherm van je telefoon aan zolang de bot werkt. Valt je verbinding even weg of ga je kort naar iets anders, dan wacht Casama tot 30 seconden tot het apparaat terug is voordat het stopt.
- **Mac en Linux:** werkt zolang het Casama-venster open is, ook als het achter een andere app staat. Het venster sluiten of minimaliseren, of de app afsluiten, stopt het. Mac vereist **macOS 14 of nieuwer**; Linux gebruikt **WebKitGTK 4.1 (2.40 of nieuwer)** van de computer en start gewoon zonder (Instellingen → Apparaatkoppelingen toont het installatiecommando voor je distributie als het niet is geïnstalleerd). Op Linux X11 verschijnt de live pagina inline met een native cursor; op Wayland toont het beeld live schermafbeeldingen en opent er een apart venster als je overneemt of inlogt.
- **Windows:** gebruik [Casama voor Chrome](/guide/chrome) voor je eigen browser waarin je bent ingelogd.
- Logins blijven in de eigen cookieopslag van Casama op je apparaat; logins uit Safari en Chrome worden niet gedeeld.
- Sites voor bankieren, gezondheid, wachtwoordmanagers en overheids-ID blijven uit, tenzij je een soort aanzet, en dan vraagt elk bezoek om toestemming.
- Uitloggen ontkoppelt je apparaat automatisch. Beheerders van de werkruimte kunnen de functie uitzetten onder **Werkruimte-instellingen → Privacy**.

## Gerelateerd

- [Computers](/guide/computers)
- [Je eigen computer](/guide/companion)
- [Casama voor Chrome](/guide/chrome)
- [Privacy en beveiliging](/guide/privacy)
