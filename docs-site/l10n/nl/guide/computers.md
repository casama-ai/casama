# Computers

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Elke bot werkt op zijn eigen Linux-computer in een afgeschermde omgeving: een shell, een thuismap die tussen chats bewaard blijft, een browser die ingelogd blijft, en op desktopcomputers een scherm dat je kunt bekijken en besturen. Op deze pagina lees je wat er op een computer staat, hoe hij slaapt en wakker wordt, en hoe je ingrijpt als een bot hulp nodig heeft.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Als je je eigen server draait, staat de setup van aanbieders (Docker, gVisor, E2B, Daytona) bij [Computers zelf hosten](/self-hosting/computers).

<ReelEmbed id="g3" />

## Team-, privé- en persoonlijke computers

| Soort | Wie het gebruikt | In de app getoond als |
| --- | --- | --- |
| Teamcomputer | Elke bot in de werkruimte die geen eigen computer heeft. Eén per werkruimte. | **Teamcomputer** |
| Privécomputer | Eén bot. De bestanden blijven gescheiden van de teamcomputer. | **Computer van {bot}** |
| Je eigen computer | Bots die je toestaat, via de desktop-app. Het is een tweede plek waar ze mogen werken, geen vervanging van hun eigen computer. Zie [Je eigen computer](/guide/companion). | **Dit apparaat** |

Een bot zonder instelling gebruikt zijn privécomputer als de bot er een heeft, anders de teamcomputer. Om een andere te kiezen, open je **Botprofiel → Computer** van de bot en kies je **Automatisch** of een specifieke computer. Die lijst toont alleen computers die de eigen computer van de bot kunnen zijn. Jouw eigen computer staat er niet in: die heeft een eigen rij, **Je computer**, waar je kiest waar de bot voor je werkt. Zie [Waar een bot werkt](/guide/companion#where-a-bot-works).

Beheerders van de werkruimte beheren de teamcomputer. Wie een bot beheert, beheert zijn privécomputer. Bots delen nooit een computer tussen werkruimtes.

## Een privécomputer maken

1. Open **Instellingen → Geavanceerd → Computers**.
2. Tik op **Nieuwe computer**.
3. Kies de bot onder **Voor bot** en geef de computer een **Naam**.
4. Zet **Met bureaublad** aan als je een scherm wilt dat je live kunt bekijken. Het gebruikt meer geheugen.
5. Tik op **Maken**.

De kaart van elke computer zegt wat de machine is: van wie hij is, zijn systeem en grootte (bijvoorbeeld `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), een label **Opgeslagen** als de bestanden worden bewaard terwijl hij gestopt is, en wanneer hij voor het laatst is gebruikt. In dezelfde lijst biedt het menu **Meer** van elke computer **Beheren**, **Opnieuw starten**, **Resetten…**, **Liveweergave** (desktopcomputers), **Overschakelen naar bureaublad** of **Overschakelen naar zonder bureaublad**, **Hernoemen** en **Verwijderen**. Een computer verwijderen verwijdert ook zijn bestanden, snapshots en herstelpunten. De teamcomputer heeft geen optie **Verwijderen**.

## Wat er op een computer staat

Elke computer start vanaf de image van Casama, gebaseerd op Ubuntu 24.04:

| Onderdeel | Inbegrepen |
| --- | --- |
| Shell en tools | bash, git, curl, wget, jq, ripgrep, zip en unzip, nano, vim, OpenSSH-client, ffmpeg, buildtools |
| Talen | Node.js 24, Python 3 met pip en venv |
| Documenten | LibreOffice, pandoc, Poppler, qpdf en Tesseract, voor de skills voor PDF, Word, Excel en PowerPoint |
| Browser | Chromium, aangestuurd door de bot via agent-browser |
| Alleen desktopcomputers | Een bureaublad met een taakbalk (**Browser**, **Terminal**, **Teksteditor**), toegankelijkheidstools zodat de bot apps kan gebruiken, en de streamer voor de liveweergave |

De bot werkt als gebruiker zonder bijzondere rechten met de naam `casama`, en zijn thuismap is de enige plek die bewaard blijft. Bij de standaardaanbieder Docker is de rest van het bestandssysteem alleen-lezen, dus installeer extra tools in de thuismap: `pip install` installeert voor de gebruiker, en `npm install -g` installeert onder `~/.npm-global`. `/tmp` is een kladruimte van 1 GB die wordt gewist als de computer slaapt.

Standaard krijgt een computer bij de aanbieder Docker 1 CPU en 1 GB geheugen. De beheerder van je server kan deze standaardwaarden wijzigen.

Op Casama Cloud bepaalt je abonnement de grootte van elke computer en hoeveel er tegelijk kunnen draaien:

| Abonnement | Grootte van elke computer | Tegelijk actief |
| --- | --- | --- |
| **Gratis** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPU's, 2 GB | 2 |
| **Max** | 4 CPU's, 4 GB | 2 |

Als je aan de limiet zit en iets een andere computer nodig heeft, zet Casama een computer die 2 minuten door niemand is gebruikt in de slaapstand. Als elke actieve computer in gebruik is, start de nieuwe niet en biedt de app een groter abonnement aan. Zie [Gebruik en abonnementen](/guide/usage). Zelf gehoste servers hebben zulke limieten niet.

## Computers zonder bureaublad en met bureaublad

Nieuwe computers zijn **Zonder bureaublad**, tenzij je een bureaublad aanzet. Een computer zonder bureaublad heeft een shell, bestanden en een browser, maar geen scherm. Het tabblad **Scherm** toont de open browserpagina van de bot, elke 5 seconden ververst, en blijft leeg tot de bot een pagina opent.

Terwijl een bot op zijn computer werkt in een chat die je open hebt, toont een **cursor** in de kleur van de bot waar de bot gaat klikken of typen: hij glijdt naar de plek, toont een ring bij een klik en drie puntjes terwijl er tekst wordt ingevoerd. Je ziet hem op het tabblad Scherm, in de liveweergave en op de kleine schermkaart in de chat. De app tekent hem over het beeld; het is niet de echte muisaanwijzer van de computer, en hij toont nooit wat er wordt getypt. Hij verdwijnt als de bot klaar is of je de besturing overneemt. Met Beweging beperken aan glijdt hij niet.

Een computer met **Bureaublad** voegt een echt scherm toe dat je live kunt bekijken en besturen, en de bot kan desktop-apps gebruiken. Op een computer met bureaublad draait de browser van de bot als zichtbaar venster, dus als je overneemt, zie je precies wat de bot ziet.

Om over te schakelen, tik je op het tabblad Scherm op **Overschakelen naar bureaublad**, of gebruik je **Overschakelen naar bureaublad** of **Overschakelen naar zonder bureaublad** in het menu **Meer** van de computer. Een actieve computer start opnieuw met het nieuwe profiel, en zijn bestanden blijven bewaard.

Als een bot op een computer zonder bureaublad je vraagt over te nemen, bijvoorbeeld om in te loggen, schakelt Casama die computer voor je over naar het bureaubladprofiel en heropent de huidige pagina van de bot in een zichtbaar venster. De volgende keer dat de computer na de overname gaat slapen, gaat hij terug naar zonder bureaublad, omdat een bureaublad meer geheugen gebruikt. Een bureaublad dat je zelf hebt gekozen, blijft een bureaublad.

## Het computerpaneel

Open de computer van een bot op een van deze manieren:

- Tik in een chat op een breed scherm uiterst rechts in de kop op **Computer tonen**. Het paneel opent naast de chat.
- Open in een chat op een telefoon of smal venster het menu **Meer** en tik op **Computer**. Terwijl de bot op zijn computer werkt, staat er ook een computerknop met een live stip in de kop van de chat.
- Kies via **Instellingen → Geavanceerd → Computers** **Beheren** in het menu van een computer.

Het paneel toont de naam en status van de computer, met **Slapen** of **Wakker maken**, en vier tabbladen: **Scherm**, **Terminal**, **Bestanden** en **Beheren**. Terwijl de computer aan staat, toont de kop kleine meters voor CPU, geheugen en schijf; de schijf wordt oranje bij 80% en rood bij 90%, en tikken op een meter opent **Beheren**.

Op brede schermen kun je het zijpaneel vergroten of verkleinen: sleep de linkerrand. Het blijft tussen 360 px en 60% van het venster, en de chat houdt altijd minstens 420 px. Dubbelklik op de rand om opnieuw in te stellen. De breedte wordt onthouden op dit apparaat.

### Statussen die je ziet

De getoonde status wordt gecontroleerd tegen de sandbox telkens als de app computers opsomt, dus een computer die **Actief** zegt, draait echt. Het paneel ververst zichzelf terwijl het zichtbaar is: elke 3 seconden terwijl de computer wakker wordt, anders elke 10 seconden, en opnieuw als je terugkeert naar de app.

| Status | Betekenis |
| --- | --- |
| **Instellen** | De computer wordt voor het eerst gemaakt. |
| **Starten** | De computer wordt wakker en zet zijn bestanden terug. |
| **Actief** / **Inactief** | De computer is wakker en klaar. |
| **Gaat in sluimerstand** | De bestanden worden opgeslagen voordat de computer stopt. |
| **Slapend** | De bestanden zijn opgeslagen en de computer draait niet. Hij wordt wakker zodra dat nodig is. |
| **Gestopt** | De computer is gestopt. |
| **Fout** | Er ging iets mis. Het paneel toont de fout, en **Opnieuw proberen** probeert het opnieuw. |

## Slapen en wakker worden

Een computer gaat slapen na 5 minuten zonder dat een bot erop werkt, er opdrachten draaien of iemand hem gebruikt. Gebruiken betekent typen of klikken in de terminal of liveweergave terwijl je in de app bent; een liveweergave of terminal die op de achtergrond openstaat, telt niet mee. Om voor één computer een langere wachttijd te kiezen (15, 30 of 60 minuten), stel je **Gaat slapen na** in onder **Beheren**. Een langere wachttijd kost meer. Slapen bewaart de thuismap (je bestanden, de werkruimte van de bot en zijn browserprofiel) in opslag en stopt de computer, dus een slapende computer kost niets om te bewaren.

De computer wordt vanzelf wakker de volgende keer dat een bot hem nodig heeft of je de liveweergave opent. Je kunt ook in het paneel op **Wakker maken** tikken, of op **Slapen** om hem nu in slaap te zetten. Alles in de thuismap komt terug, inclusief logins in de browser.

### Updates

Als een nieuwer systeem (nieuwe tools en fixes) klaarstaat, toont een actieve computer **Update beschikbaar** onder zijn kop, en het menu **⋯** van de liveweergave heeft **Computer updaten**. Updaten start de computer opnieuw: je bestanden blijven, open vensters en lopende programma's sluiten. Jij kiest het moment: **Nu updaten**, of **Later** om de kaart een dag te verbergen. Als een bot op de computer werkt, of een opdracht nog loopt, zegt de app dat en vraagt hij om bevestiging voordat hij doorgaat. Een computer wordt ook vanzelf bijgewerkt telkens als hij slaapt en wakker wordt, dus de meeste tonen de kaart nooit lang. Niets werkt een computer bij terwijl jij of een bot hem gebruikt.

## Bestanden

Het tabblad **Bestanden** toont de thuismap van de computer. Je kunt mappen openen, **Omhoog** gaan, een bestand **Downloaden**, bestanden van je apparaat **Uploaden** en bestanden **Verwijderen**. Bestanden die je bots maken en bestanden die je uploadt, staan hier allebei.

Bestanden die je in een chat bijvoegt, worden geüpload naar `~/workspace/uploads` op de computer van de bot. Als een bot een bestand linkt dat de bot heeft gemaakt, zoals `[report.md](workspace/report.md)`, tik je op de link om het te bekijken en te openen, op te slaan of te delen. Zie [Chat](/guide/chat).

Het tabblad **Terminal** opent een shell op dezelfde computer die de bots gebruiken, zodat je kunt zien en herstellen wat ze deden. Tik op **Verbinden** om een sessie te starten.

### Opgeslagen bestanden van een ongebruikte werkruimte

Als niemand de werkruimte 6 maanden heeft gebruikt, worden de opgeslagen bestanden van de cloudcomputers (de opgeslagen thuismap en herstelpunten) verwijderd. Je krijgt 14 dagen en 3 dagen van tevoren een e-mail en een pushmelding. De computer blijft bestaan en begint opnieuw, met een notitie over wat er is gebeurd. Om je bestanden te bewaren, download je ze eerst: open op een slapende computer **Beheren → Je gegevens** en tik op **Opgeslagen bestanden downloaden** voor een `.tar.gz` van de thuismap. Dat maakt de computer niet wakker. Zie [Inactieve accounts](/guide/privacy#inactive-accounts).

## De browser en logins

De browser van de bot bewaart zijn profiel in de thuismap, dus cookies en logins blijven bestaan na slapen, wakker worden en terugzetten. Log één keer in en de bot blijft ingelogd.

Een computer heeft één browser en één scherm, dus één klus tegelijk kan ze gebruiken. Als de bot in twee chats tegelijk werkt en beide de browser nodig hebben, wacht de tweede maximaal anderhalve minuut op de eerste; als de browser dan nog in gebruik is, gaat de bot verder met wat de browser niet nodig heeft, of laat de bot je weten dat hij wacht. Op een teamcomputer geldt hetzelfde tussen bots.

Als een site je nodig heeft, bijvoorbeeld voor een CAPTCHA, een passkey of een goedkeuring op je telefoon, kan de bot je vragen over te nemen. Dat doe je zelf in de liveweergave, en niets wat je typt, bereikt de bot. Op iPhone, iPad, Android, Mac en Linux kan een bot ook aanbieden de site te openen in de [ingebouwde browser](/guide/in-app-browser) van Casama, direct op je apparaat. Een tweestapscode is anders: de bot toont dan een codekaart, nooit een overname (zie [Inlogcodes](./connections.md#sign-in-codes)). Meer bij [Overnemen](#take-control-and-hand-back).

## Een computer beheren

Op het tabblad **Beheren** herstel je een computer, zie je wat hij kost en bevat, en stel je in wanneer hij slaapt. Ernaar kijken maakt de computer nooit wakker en houdt hem niet wakker; sommige onderdelen vullen zich alleen terwijl hij aan staat.

| Onderdeel | Wat het doet |
| --- | --- |
| **Werkt het niet goed?** | Oplossingen om in volgorde te proberen: **Opnieuw starten** (ongeveer 20 seconden, er gaat niets verloren), **Systeem resetten** (een vers systeem; `~/workspace` blijft) en **Alles wissen** (als nieuw). |
| **Herstelpunten** | Opgeslagen kopieën van de thuismap. Tik op **Terugzetten** bij een herstelpunt, of op **Nu een herstelpunt opslaan**. |
| **Opslag** | Wat de schijf vult: je bestanden, apps en tools, caches, de browser en overig. **Ruimte vrijmaken** verwijdert alleen caches, nooit je bestanden, tools, instellingen of logins. |
| **Nu actief** | Programma's op de computer, de drukste eerst. **Stoppen** beëindigt er een; de eigen onderdelen van de computer kunnen niet worden gestopt. |
| **Gaat slapen na** | 5, 15, 30 of 60 minuten zonder gebruik. |
| **Deze maand** | Hoe lang de computer aan stond, wat het kostte en een balk per dag. |
| **Gebruikt door** | De bots die deze computer gebruiken. Op de pagina van een persoonlijke computer heet dezelfde lijst **Toegestane bots**. |
| **Geschiedenis** | Wat er gebeurde, in zinnen: wakker geworden, gaan slapen, opnieuw gestart, gereset, herstelpunt opgeslagen, en wie het deed. |
| **Alle bestanden downloaden** | Een zip van `~/workspace`, tot 1 GB. |

Een bot houdt zijn eigen cloudcomputer, ook als je de bot op de jouwe toelaat. Zet een bot aan onder **Toegestane bots** en de bot kan ook op je computer werken, maar alleen bij taken die je zelf start. Open de bot en kies **Werkt op**: **Automatisch** (de eigen computer van de bot, tenzij een taak de jouwe nodig heeft), **Alleen de computer van de bot** of **Alleen mijn computer**. Voor de laatste moet je computer aan staan.

Een reset slaat eerst een herstelpunt “Vóór reset” op (standaard aan) en toont wat er blijft en wat er wordt verwijderd. Bij wissen moet je ook de naam van de computer typen. De reset draait op de achtergrond en toont zijn stappen; als hij klaar is, zet **Ongedaan maken** alles terug vanaf dat herstelpunt. Alleen mensen die de bot beheren (of beheerders, voor de teamcomputer) kunnen hem resetten.

Als een computer kapotgaat, toont de chat **Opnieuw starten** en meer oplossingen. Een bot kan ook zijn eigen computer opnieuw starten als de bot vastloopt.

## Herstelpunten

Een herstelpunt bewaart de thuismap van de computer, zodat je een wijziging ongedaan kunt maken. De bot slaat er automatisch een op vóór opdrachten die gegevens vernietigen, zoals `rm -r` of `rm -f`, `git reset --hard`, `git clean -f`, force pushes, het verwijderen van pakketten, `dd`, `mkfs` en `truncate -s 0`. Bots kunnen er ook met opzet een opslaan vóór riskant werk.

Een herstelpunt opslaan kopieert de hele thuismap, dus automatische herstelpunten liggen minstens tien minuten uit elkaar, en verder uit elkaar op een computer met een grote thuismap. Een opdracht die iets verwijdert kort nadat er een is opgeslagen, draait zonder er nog een op te slaan. Herstelpunten waar jij of de bot om vraagt, worden altijd opgeslagen.

Om er een terug te zetten:

1. Open het computerpaneel en ga naar **Beheren**.
2. Tik onder **Herstelpunten** op **Terugzetten** naast het herstelpunt dat je wilt.
3. Bevestig. Bestanden die sindsdien zijn gewijzigd, worden vervangen.

Herstelpunten verschijnen ook in de chat en de tijdlijn van de uitvoering, met een knop **Terugzetten**.

Elke computer bewaart zijn laatste 20 herstelpunten of de herstelpunten van 7 dagen, wat minder is. Oudere worden verwijderd.

## Liveweergave

De liveweergave streamt het scherm van een desktopcomputer via WebRTC naar de app. Open hem via het tabblad **Scherm** (**Liveweergave openen**, of **Wakker maken en live kijken** als de computer slaapt), via **Liveweergave** in het menu van een computer, of via een verzoek om hulp van een bot. Openen maakt een slapende computer wakker.

Het scherm van de computer komt eerst. Een statuschip in de kop toont **Live**, **Schermafbeeldingen**, **Verbinden…**, **Opnieuw verbinden…** of **Gepauzeerd**, met de vertraging terwijl hij live is; tik erop voor details. Op brede schermen speelt de liveweergave direct in het zijpaneel. Tik op **Volledig scherm** om hem te vergroten en op **Terug naar het zijpaneel** om terug te gaan. Draai een telefoon op zijn kant voor een groter scherm: de bediening verhuist naar de zwarte balken ernaast.

Als je netwerk live video blokkeert, valt de weergave terug op **Schermafbeeldingen**, die ongeveer eens per seconde worden vernieuwd.

Als live video wordt onderbroken nadat hij speelde (de server die opnieuw start voor een update, of een haperend netwerk), toont de chip **Opnieuw verbinden…** en probeert de weergave het ongeveer 45 seconden opnieuw, ondertussen met schermafbeeldingen. Als dat niet lukt, blijft hij op schermafbeeldingen met **Opnieuw proberen**. Als je de besturing had, krijg je die terug.

Na 5 minuten zonder invoer, en zonder dat een bot op de computer werkt, vraagt de liveweergave **Kijk je nog mee?**. Zonder antwoord toont hij **Gepauzeerd om energie te besparen**, zodat de computer kan slapen; **Hervatten** maakt hem weer wakker. De stream pauzeert ook terwijl de app op de achtergrond staat.

### De dock

De bediening staat in een dock onderaan, binnen bereik van je duim. Terwijl je meekijkt, toont het wie het scherm heeft en **Overnemen**. Terwijl jij de besturing hebt:

| Actie | Wat het doet |
| --- | --- |
| **Toetsenbord** | Opent het toetsenbord van je telefoon. Enter typt Return op de computer. Alleen touchscreens. |
| **Rechtsklik bij volgende tik** | Maakt van je volgende tik een rechtsklik. Alleen touchscreens. |
| **Plakken** | Stuurt het klembord van je apparaat naar de computer en drukt op Ctrl+V. |
| **Kopiëren** | Drukt op Ctrl+C op de computer en zet de gekopieerde tekst op het klembord van je apparaat. |
| **Terminal en bestanden** | Laat de bot zijn terminal en bestanden blijven gebruiken terwijl jij het scherm hebt. Uit tot je het aanzet. |
| **Teruggeven** | Geeft de besturing terug aan de bot. |

**Meer** (**⋯**) bevat **Schermafbeelding opslaan**, en **Een taak aanleren** terwijl jij de besturing hebt.

## Overnemen en teruggeven

Je kunt op elk moment de muis en het toetsenbord van de bot overnemen.

1. Tik in de liveweergave op **Overnemen**. De status verandert in **Jij bedient het scherm**.
2. Doe wat je moet doen, zoals inloggen.
3. Tik op **Teruggeven**. Voeg eventueel een **Notitie voor de bot** toe, bijvoorbeeld “Ik ben ingelogd, ga door”.
4. Bevestig met **Teruggeven**.

Terwijl jij de besturing hebt, is de bot gepauzeerd. Zijn browser- en bureaubladacties wachten, en zijn shell- en bestandsopdrachten ook. Niets wat je typt of ziet, wordt naar de bot gestuurd. Als je teruggeeft, leest de bot je notitie en kijkt de bot opnieuw naar het scherm voordat de bot verdergaat. Terwijl de bot wacht, zegt de chat **Wacht tot je het scherm teruggeeft**.

Als de bot terminal- of bestandswerk heeft dat de bot ondertussen kan doen, tik je in de dock op **Terminal en bestanden**. De bot gaat daarmee door, en de chat zegt dat, terwijl zijn browser- en bureaubladacties nog op jou wachten. Laat het uit als je iets privés typt: vanuit een terminal kan een bot naar het scherm kijken.

De besturing gaat vanzelf terug naar de bot na 15 minuten zonder invoer van jou. Slechts één persoon kan tegelijk de besturing hebben. Anderen zien **Iemand anders bedient het scherm** en kunnen alleen kijken.

### Als een bot om hulp vraagt

Een bot kan je vragen over te nemen, bijvoorbeeld bij een inlogpagina of een CAPTCHA. Je krijgt een melding, en de chat toont het verzoek met **Overnemen**. De liveweergave toont “De bot vraagt: …” met de reden. Neem over en geef terug zoals hierboven, of tik op **Negeren** om te weigeren. Een verzoek waar niemand op antwoordt, verloopt na 24 uur.

Bij een gewone inlogpagina (een e-mailadres of gebruikersnaam en een wachtwoord) toont de kaart ook **Login delen**. Tik erop, typ de login in de kaart en tik op **Opslaan en inloggen**. De bot logt dan zelf in:

- De login gaat naar de kluis. De bot ziet hem nooit; de bot schrijft alleen een plaatshouder, die wordt ingevuld op die site en zijn subdomeinen, nooit ergens anders.
- **Onthouden voor de volgende keer** staat eerst aan, zodat de bot de login later opnieuw kan gebruiken. Zet het uit en de login wordt verwijderd als deze taak eindigt. Een opgeslagen login staat bij je andere geheimen in de instellingen van de werkruimte, waar je hem kunt verwijderen.
- Alleen de bot die erom vroeg, kan hem gebruiken.
- Een login die je hebt laten onthouden, kan bij een latere taak weer worden gevonden, en alleen op die site.
- Als de site dan toch een CAPTCHA of een controlepagina toont of om een code vraagt, vraagt de bot je alsnog over te nemen.

Google, Apple, Microsoft, banken en gewone CAPTCHA's bieden altijd alleen **Overnemen** aan: ze blokkeren geautomatiseerd inloggen of vragen om controles die alleen jij kunt doen.

## Mappen op de teamcomputer

Op een teamcomputer werkt elke bot in zijn eigen map, `~/workspace/bots/<name>`, en `~/workspace/shared` bevat wat de bots delen. Beide worden aangemaakt de eerste keer dat de bot ze nodig heeft.

- De mapnaam komt van de naam van de bot, zoals `research-bot`, met `-2`, `-3` enzovoort als twee bots zouden botsen. Hij blijft behouden als je de bot hernoemt, zodat de bestanden niet verplaatsen.
- De opdrachten van de bot beginnen in zijn eigen map. Paden die beginnen met `shared/` of `bots/` wijzen naar de werkruimte, zodat elke bot de gedeelde map op dezelfde manier bereikt.
- Dit is een afspraak, geen muur. Bots op een teamcomputer delen één Linux-gebruiker en kunnen technisch elkaars mappen bereiken. Geef een bot een privécomputer als echte scheiding nodig is.

### Desktopgebruikers tegelijk

Een teamcomputer heeft één scherm. **Desktopgebruikers tegelijk** (1 tot 10, standaard 1) beperkt hoeveel bots tegelijk desktoptools gebruiken. Als het scherm in gebruik is, blijven andere bots werken met de shell, bestanden en browser. Beheerders wijzigen dit via het menu **Meer** van de teamcomputer in **Instellingen → Geavanceerd → Computers**.

## Netwerk en uitgaand verkeer

Bij de standaardaanbieder Docker heeft een computer geen directe route naar internet. Al het verkeer loopt via de egress-proxy van Casama, die:

- uitgaand HTTP en HTTPS naar openbare adressen toestaat.
- privé-, loopback-, link-local- (inclusief cloudmetadata), CGNAT-, multicast- en gereserveerde adressen weigert. De proxy controleert het adres waarmee hij echt verbindt, dus DNS-trucs kunnen er niet omheen.
- geen route heeft voor ander verkeer. SSH en andere niet-HTTP-protocollen bereiken het internet niet, dus clone repositories via HTTPS.
- per computer limieten voor verbindingen en bandbreedte toepast.

Computers kunnen elkaar of de interne diensten van Casama niet bereiken.

## Computers gebruiken vanuit de CLI

De [CLI](/develop/cli) werkt standaard met de teamcomputer, of met een andere via `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Beperkingen

- Shell-opdrachten verlopen standaard na 10 minuten; een bot kan voor een opdracht om maximaal 1 uur vragen.
- Browseracties verlopen na 90 seconden, en bureaubladacties verlopen na 60 seconden.
- De schijfgrootte van 10 GB wordt bij de aanbieder Docker nog niet afgedwongen.
- Herstelpunten bewaren elke keer de hele thuismap, niet alleen wat er veranderde.
- Persoonlijke computers (je eigen, via de desktop-app) hebben geen tabblad **Beheren**. Zie [Je eigen computer](/guide/companion).
- Bots werken vooral vanuit de toegankelijkheidsboom van het scherm en momentopnamen van pagina's. Schermafbeeldingen die ze maken, worden als bestanden bewaard, en modellen die afbeeldingen lezen, zien ook de nieuwste twee in een uitvoering.
- Bij E2B en Daytona hebben computers hun eigen internettoegang, dus het blokkeren van privébereiken door de egress-proxy geldt daar niet.
- Er is in de app geen instelling voor toestaan- of weigerlijsten van domeinen per werkruimte.

Voor elke timeout en limiet in Casama, zie [Beperkingen](/guide/limits).

## Gerelateerd

- [Je eigen computer](/guide/companion)
- [Ingebouwde browser](/guide/in-app-browser)
- [Aanleren door te laten zien](/guide/teach)
- [Coding agents](/guide/coding-agents)
- [Computers zelf hosten](/self-hosting/computers)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Beperkingen](/guide/limits)
- [Computergebruik-agents die je kunt bekijken en overnemen](https://casama.ai/learn/what-is-a-computer-use-agent) (op casama.ai)
