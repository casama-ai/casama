# Je eigen computer

De Casama desktop-app voor macOS, Windows en Linux kan je machine uitlenen aan de bots die je kiest. Ze kunnen opdrachten uitvoeren en bestanden bewerken in mappen die je deelt, een browser op je machine gebruiken, desktop-apps gebruiken en MCP-servers bereiken die op je machine draaien. Gebruik het als een bot je lokale bestanden, apps of logins nodig heeft. De bot houdt ook zijn eigen [computer](/guide/computers) in een afgeschermde omgeving, en die van jou is een tweede plek waar de bot mag werken.

Alles wat een bot op je machine doet, staat op het scherm en kan worden gestopt, en niets is toegestaan tot je het aanzet.

## Aanzetten

1. Open in de desktop-app **Instellingen → Geavanceerd → Deze computer voor bots gebruiken**.
2. Tik op **Deze computer voor bots gebruiken** om deze machine te koppelen aan je account. De computer staat onder een eigen naam in de lijst (bijvoorbeeld **Olivers iMac**), die je kunt wijzigen.
3. Zet onder **Wat bots mogen doen** alleen de mogelijkheden aan die je wilt (zie hieronder).
4. Tik onder **Gedeelde mappen** op **Map toevoegen** en kies elke map die bots mogen bereiken.
5. Vink onder **Toegestane bots** elke bot aan die deze computer mag gebruiken.

De schakelaar bovenaan zet de hele functie aan of uit zonder te ontkoppelen. De status luidt **Aan: bots die je toestaat kunnen deze computer gebruiken**, **Verbinden…**, **Casama niet bereikbaar; opnieuw proberen** of **Uit**.

Een bot toestaan leent deze computer aan de bot uit. De bot houdt zijn eigen computer, en deze is een tweede plek waar de bot ook mag werken. Als je de bot uitvinkt, neem je je computer weer van de bot af. De computer verschijnt in je computerlijsten als **Dit apparaat**, met het systeem (bijvoorbeeld `macOS 26.2 · This device`) en wat bots erop mogen gebruiken.

## Waar een bot werkt

Voor elke bot die je toestaat, kies je waar de bot voor je werkt. Deze instelling heet **Werkt op**:

- **Automatisch** (de standaard): de bot kiest per stap. De bot gebruikt zijn eigen computer, tenzij de taak de jouwe nodig heeft: je lokale bestanden en projecten, je apps, of dingen waarin je op je computer bent ingelogd. Browsen, onderzoek, kladwerk en alles wat de bot installeert, blijven op zijn eigen computer.
- **Alleen de computer van de bot**: je computer wordt helemaal niet gebruikt.
- **Alleen mijn computer**: alles gebeurt op je computer, dus die moet aan staan. Bestanden die je in de chat bijvoegt, gaan nog steeds naar de eigen computer van de bot, en de bot leest ze vandaar.

Om het te wijzigen, open je het computerpaneel van de bot vanuit de chat. Als de bot op je computer mag werken, toont een balk bovenaan het paneel de computer waar je naar kijkt en **Werkt op**. Tik erop om het paneel te wisselen tussen de computer van de bot en die van jou (elk van je computers toont of hij online is). Dezelfde lijst eindigt met **Werkt op**. Je kunt het ook wijzigen in het profiel van de bot, in de rij **Je computer** onder **Computer**. Wisselen welke computer het paneel toont, verandert alleen waar je naar kijkt. **Werkt op** bepaalt waar de bot werkt.

### Zien waar een stap plaatsvond

In de chat heeft een stap op je computer een klein label met de naam van die computer. Stappen op de eigen computer van de bot hebben geen label. Een goedkeuring voor iets op je computer noemt de computer in de titel, bijvoorbeeld “Een opdracht uitvoeren op Oliver's MacBook Pro”.

### Paden en bestanden kopiëren

Als een bot een pad noemt dat op de andere plek staat, wordt de stap geweigerd en krijgt de bot te horen op welke plek het pad staat. De bot probeert het dan op de juiste manier opnieuw. Je hoeft niets te doen.

Een bot kan één bestand of map kopiëren tussen zijn computer en die van jou, tot 50 MB (en 500 bestanden voor een map). Een bestand van je computer kopiëren is de enige manier waarop je bestanden via een tool je machine verlaten, dus het vraagt eerst bij bots met **Vragen vóór elke actie**, en bij bots met de standaardinstelling zodra ze in die chat inhoud van buiten hebben gelezen (een webpagina, een e-mail).

### Als je computer uit staat

Bij **Automatisch** gaat de bot door met zijn eigen computer en vertelt je wat moest wachten. Er lijkt niets kapot. Bij **Alleen mijn computer** krijg je de melding “je computer is offline”. Je eigen computer gebruikt nooit de computeruren van je abonnement.

### Wakker houden, ook met het deksel dicht

Een computer die slaapt, is uit zover het bots betreft. Kies onder **Instellingen → Deze computer voor bots gebruiken → Deze computer wakker houden**:

- **Uit** (de standaard): je computer gaat slapen zoals altijd.
- **Aan de stroom**: hij valt niet vanzelf in slaap zolang hij aan de stroom hangt. Het scherm kan wel uitgaan. Het deksel sluiten zet hem nog steeds in slaap.
- **Deksel dicht** (laptops): hij blijft ook werken met het deksel dicht zolang hij aan de stroom hangt.

Het geldt alleen zolang **Deze computer gebruiken** (of een Casama-server op deze computer) aan staat, en alleen op netstroom: haal de stekker eruit en hij gaat slapen zoals gewoonlijk. Sluit Casama af en alles is weer normaal.

- **Mac:** de eerste keer dat je **Deksel dicht** kiest, vraagt macOS je om de hulpapp van Casama toe te staan in **Systeeminstellingen → Algemeen → Inloggen**. De hulpapp zet slaapstand alleen uit zolang Casama draait, de Mac aan de stroom hangt en niet te warm wordt. De Mac App Store-versie kan je Mac niet voor bots gebruiken, dus heeft deze instelling niet.
- **Windows:** Casama wijzigt de waarden voor netstroom van je energiebeheerschema (slaapstand na, sluimerstand na, actie bij deksel sluiten) en zet je eigen waarden terug als het loslaat.
- **Linux:** Casama vraagt systemd niet te slapen, ook niet bij het sluiten van het deksel, zolang het draait.

Zet een gesloten laptop ergens waar hij koel kan blijven, niet in een tas.

### Bots die eerder op je computer stonden

Bots die vóór deze update naar je computer waren verplaatst, staan weer op hun eigen computer, op **Automatisch**, en zijn nog steeds toegestaan op de jouwe. De bot vertelt het je één keer in de chat. Bestanden die de bot op je computer heeft gemaakt, staan er nog en bestanden op de eigen computer van de bot zijn weer bereikbaar.

### Computeruren

Een bot op **Automatisch** start zijn eigen computer als de bot er een nodig heeft, en dat gebruikt computeruren (het Gratis-abonnement heeft er 5 per maand). **Alleen mijn computer** voorkomt dat. Op een zelf gehoste server zonder cloudcomputers is jouw computer de enige plek die de bot heeft, dus werkt het als **Alleen mijn computer**.

### In de app

Vanaf elk van je apparaten toont het paneel van de computer **Verbonden** of **Offline** in plaats van wakker of slapend. Zolang hij verbonden is, zie je een schermafbeelding die elke 5 seconden wordt ververst, en **Bestanden** voor je gedeelde mappen. Je kunt daar zelf bestanden openen, afspelen en weergeven, zonder bot; bestanden wijzigen heeft nog steeds een bot nodig die je hebt toegestaan. Het paneel biedt alleen wat op je eigen computer werkt, dus er is geen liveweergave, terminal, herstelpunten of slaapstand. Als hij offline is, staat er dat je Casama op die computer moet openen en de instelling aanzetten.

Om definitief te stoppen, tik je onderaan het scherm op **Deze computer niet meer gebruiken en ontkoppelen**.

::: tip
De app moet draaien en online zijn om je computer voor bots bereikbaar te maken. Je computer gaat nooit slapen zoals een computer in een afgeschermde omgeving. Als hij offline is, gaat een bot op **Automatisch** door met zijn eigen computer, en krijgt een bot op **Alleen mijn computer** een duidelijke foutmelding.
:::

## Mogelijkheden

Elke mogelijkheid staat uit tot je haar goedkeurt.

| Mogelijkheid | Wat bots kunnen doen |
| --- | --- |
| **Opdrachten uitvoeren (in gedeelde mappen)** | Shell-opdrachten uitvoeren. De werkmap moet in een gedeelde map staan. |
| **Bestanden lezen en bewerken in gedeelde mappen** | Bestanden lezen, schrijven en doorzoeken, alleen in gedeelde mappen. |
| **Een browser gebruiken (een eigen browser, los van die van jou)** | Een eigen browsersessie op je computer aansturen. Die raakt je andere browsersessies nooit aan. Zie [Browsen](#browsing). |
| **Desktop-apps gebruiken** | Apps op je bureaublad openen en bedienen. |
| **Lokale tools (MCP)** | MCP-servers aanroepen die je op deze computer toevoegt. |
| **Berichten (iMessage)** | Alleen Mac. iMessages lezen en versturen voor een gekoppelde iMessage-chatapp. |

Acties met hoog risico op je eigen computer, zoals bestanden verwijderen buiten de werkruimte van de bot, vragen om je goedkeuring onder **Vragen vóór elke actie** en **Vragen bij risicovolle acties**. Ze draaien zonder te vragen als de bot op **Zelfstandig handelen** staat, als je voor die tool op **Altijd toestaan** hebt getikt, of als de werkruimte [volledige toegang](/guide/autonomy#full-access) aan heeft.

## Browsen

Standaard browst een bot op zijn eigen computer. Je eigen Chrome (Casama voor Chrome) blijft ongewijzigd. De aparte browser op je computer, die achter **Een browser gebruiken**, wordt alleen gebruikt als:

- de bot er met naam om vraagt, bijvoorbeeld voor een site die zijn eigen computer buitensluit, of
- een pagina alleen door je computer wordt aangeboden (een adres zoals `localhost:3000`, of een adres op je thuisnetwerk) en de bot in die chat al op je computer heeft gewerkt, bijvoorbeeld nadat de bot daar een ontwikkelserver heeft gestart.

Met **Alleen mijn computer** gebeurt al het browsen in die aparte browser op je computer.

## Gedeelde mappen

Bots kunnen alleen de mappen bereiken die je deelt. Bestandspaden en werkmappen worden daartegen gecontroleerd, met symbolische links opgelost, zodat een link een bot niet buiten een gedeelde map kan brengen. Verwijder een map met de **x** ernaast.

## De overlay en Stoppen

Terwijl een bot op je computer handelt, blijft er een balk boven je vensters staan: “{bot} werkt op deze computer: {action}”. Tik op **Stoppen** om de uitvoering van die bot direct te annuleren. Alleen je eigen chats bereiken je computer: de chat van een collega met dezelfde bot nooit. Het systeemvakicoon (Windows en Linux) toont elke bot die aan het werk is, met **Stoppen**, **Toestaan** en **Weigeren** (zie [Windows en Linux: het systeemvak](/guide/notch#windows-and-linux-the-tray)). Op een Mac tonen de notch en de menubalk het in plaats daarvan: zie [Bots in de notch en de menubalk](/guide/notch).

## Lokale MCP-servers

Bots kunnen MCP-servers gebruiken die op je machine draaien, zoals tools voor een designapp of een coding agent, zonder ze aan het internet bloot te stellen. Tokens en omgevingswaarden blijven op je computer.

1. Zet **Lokale tools (MCP)** aan onder **Wat bots mogen doen**.
2. Tik onder **Lokale tools (MCP)** op **Lokale MCP-server toevoegen**.
3. Vul een **Naam** in en kies dan hoe je de server bereikt:
   - **Een opdracht**: de **Opdracht** die hem start, bijvoorbeeld `npx -y @example/mcp-server`. Je kunt een **Werkmap (optioneel)** in een gedeelde map kiezen en **Omgeving**-waarden toevoegen, één `KEY=value` per regel.
   - **Een adres**: een **Adres** zoals `http://127.0.0.1:3845/mcp`, en dan hoe het inlogt (zie hieronder).
4. Tik op **Lokale MCP-server toevoegen**.

### Inloggen bij een adres

Kies onder **Inloggen** wat de server vraagt:

- **Geen**: er is niets nodig.
- **Token**: plak het token. Het wordt verstuurd als `Authorization: Bearer <token>`.
- **Header**: een headernaam en waarde, zoals `X-API-Key`.
- **Browser**: Casama opent je browser zodat je kunt inloggen en goedkeuren, zoals T3 Code en veel gehoste servers werken. Casama vernieuwt het inloggen zelf. Als het verloopt, staat in de rij **Inloggen nodig** en toont een bot die de server probeert een kaart in de chat. Tik op **Inloggen** in de rij, of op de kaart op deze computer.

Tokens, headerwaarden en logins blijven in de beveiligde opslag van de app op deze computer. Je werkruimte weet alleen welk soort login een server gebruikt.

### Adressen op je netwerk

Een adres op deze computer (`127.0.0.1`, `localhost`, `::1`) werkt zoals het is. Je kunt ook een server elders op je netwerk toevoegen, zoals `http://192.168.1.20:8080/mcp`, of een `https`-adres waar dan ook. Het formulier waarschuwt je eerst: bots die deze computer kunnen gebruiken, kunnen die server er dan mee bereiken. Gewoon `http` wordt alleen geaccepteerd voor adressen op het lokale netwerk.

Servers die alleen het oudere HTTP+SSE-transport spreken (vaak met een adres dat eindigt op `/sse`) werken ook.

### Toevoegen uit andere apps

Tik op het downloadicoon (**Toevoegen uit andere apps**) naast **Toevoegen** om servers te vinden die je al hebt ingesteld in T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex of Windsurf. Kies welke je wilt toevoegen. Als die instellingen alleen naar een waarde verwijzen, zoals `${GITHUB_TOKEN}`, en die is niet ingesteld, typ je hem in. Servers op internet zijn niet standaard geselecteerd: ze werken meestal beter als koppeling van de werkruimte. T3 Code wordt toegevoegd met inloggen via de browser, en als het adres verandert, volgt Casama dat.

### Vragen van een server

Sommige servers vragen je iets midden in een taak, zoals naar welke omgeving er moet worden uitgerold. De vraag verschijnt als kaart in de chat met het formulier van de server. **Verstuur** je antwoord of **Weiger**. De aanroep van de bot wacht maximaal 10 minuten; daarna, of als de uitvoering stopt, sluit de vraag. Alleen wie de chat is gestart of een beheerder van de werkruimte kan antwoorden. Je antwoord gaat naar de server en wordt niet bewaard. Dit werkt ook voor gehoste MCP-koppelingen.

Hoe het werkt:

- Een server op basis van een opdracht start de eerste keer dat een bot hem gebruikt en stopt na 10 minuten stilte.
- Nieuwe servers worden gekoppeld aan de bots die deze computer toestaat. Alleen jij kunt ze aan andere bots koppelen.
- Ze werken hetzelfde, op welke computer een bot ook is ingesteld te werken.
- De opdracht is zichtbaar voor je werkruimte. Omgevingswaarden blijven in de beveiligde opslag van de app en verlaten je machine nooit.
- Een aanroep kan standaard tot 30 minuten duren en blijft actief zolang de server voortgang meldt. De voortgang staat in de tijdlijn van de bot, en het annuleren van de uitvoering annuleert de aanroep.
- Als je computer offline is, krijgt de bot een duidelijke foutmelding en blijft de server verbonden voor de volgende keer.
- Bots kunnen lokale MCP-servers gebruiken vanaf elk apparaat, ook telefoons en het web, zolang deze computer online is. Er een toevoegen kan alleen in de desktop-app.

Voor gehoste MCP-servers en het koppelen van AI-apps aan Casama, zie [MCP](/guide/mcp).

## Coding agents

Het onderdeel **Coding agents** toont de coding agents die de app op deze computer vindt: Claude Code (`claude`), Codex (`codex`), de opdrachtregelagent van Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) en alle andere op de lijst van Casama, die van de server komt, zodat nieuwe agents verschijnen zonder app-update. Bots kunnen codeertaken aan ze doorgeven, en ze draaien met je eigen logins in je gedeelde mappen.

Coding agents draaien als opdrachten, dus **Opdrachten uitvoeren** moet aan staan. Als het uit staat, tik je in dit onderdeel op **Aanzetten**. Een agent waar **Toestaan** bij staat, is nog niet op deze computer uitgevoerd: tik er één keer op en bots kunnen er taken aan doorgeven.

Met **Zelf toevoegen** voeg je een agent toe die Casama niet in de lijst heeft: een naam, de opdracht met `{task}`, hoe het antwoord wordt gelezen en een tijdlimiet, met een **Test** die vraagt om “pong” te antwoorden. Je eigen agents hebben het label **Van jou**, draaien alleen op deze computer en alleen voor jou, en niemand anders in de werkruimte kan ze zien of wijzigen. Zie [Coding agents](/guide/coding-agents).

## Desktopcontext in Snelle vraag

Druk op Cmd+Shift+K op macOS of Ctrl+Shift+K op Windows en Linux om **Snelle vraag** overal te openen. Vlak voordat het venster van Casama naar voren komt, leest de app wat je aan het bekijken was:

- de app en venstertitel vooraan,
- de tekst die je had geselecteerd (**Geselecteerde tekst**),
- de titel en het adres van het huidige browsertabblad.

Elk onderdeel verschijnt als chip die je kunt uitzetten voordat je verstuurt. De onderdelen die je houdt, worden achter je bericht gezet. Tik op **Schermafbeelding toevoegen** om een afbeelding van je scherm mee te sturen; het venster van Casama gaat opzij terwijl die wordt gemaakt, en de afbeelding wordt geüpload naar de computer van de bot, zoals een chatbijlage.

Context wordt alleen gelezen als je de sneltoets indrukt en één keer gebruikt. Ontbrekende tools of rechten betekenen minder context, geen fout.

| Platform | Waar het uit leest |
| --- | --- |
| macOS | Systeemevenementen voor de app en het venster, de selectie via Toegankelijkheid, en Chrome, Arc, Brave, Edge, Vivaldi, Opera of Safari voor het tabblad |
| Windows | Het voorgrondvenster, en UI Automation voor de selectie |
| Linux | `xdotool` en de primaire selectie |

Op macOS hebben de selectie en venstertitel toestemming voor Toegankelijkheid nodig, het browsertabblad heeft toestemming nodig om de browser te besturen (Automatisering), en schermafbeeldingen hebben toestemming voor Schermopname nodig.

## Toestemmingen aanzetten

Als een bot een toestemming nodig heeft die je nog niet hebt aangezet, zoals Toegankelijkheid of Schermopname op een Mac, toont de bot een kaart in de chat met een knop voor elke toestemming. Tik op een knop en Casama toont de melding van het systeem, of opent precies de juiste pagina in Systeeminstellingen met de schakelaar. Je zet de schakelaar altijd zelf om; niets kan een toestemming voor je aanzetten. Elke rij springt op Aan zodra de computer de wijziging ziet. Schermopname gaat pas in nadat Casama opnieuw is gestart, dus de rij biedt een knop Opnieuw starten. Als alles aan staat, laat Doorgaan de bot verdergaan.

De kaart werkt vanaf elk van je apparaten: tik erop op je telefoon en de pagina opent op je Mac. Met Niet nu vraagt die bot een dag lang niet meer om dezelfde toestemming op die computer. Je kunt elke toestemming voor het apparaat waarop je zit bekijken en wijzigen in Instellingen → Toestemmingen.

## Bestanden op je computer zoeken

Als een bot op je computer werkt, kan de bot naar bestanden zoeken, alleen in je gedeelde mappen. Het gebruikt Spotlight op macOS, de zoekindex van Windows op Windows, en `locate` (of `find`) op Linux. De resultaten worden op de server opnieuw gefilterd op je gedeelde mappen voordat de bot ze ziet.

## Bewaakte mappen en activiteit

Twee verwante functies vind je onder **Instellingen → Geavanceerd → Apparaatkoppelingen**:

- **Bewaakte mappen**: een nieuw bestand in een map die je kiest, kan een routine starten, zoals “nieuwe pdf's in Downloads archiveren”. De app wacht tot het bestand niet meer groeit en slaat gedeeltelijke downloads en verborgen bestanden over. Alleen de map- en bestandsnamen worden gedeeld. Zie [Routines](/guide/routines#device-triggers).
- **Computeractiviteit** (standaard uit): een samenvatting per uur van welke apps je hebt gebruikt en hoe lang, voor overzichten aan het eind van de dag en tijdregistratie. Het bevat nooit selecties, schermafbeeldingen of toetsaanslagen. Zie [Apparaten](/guide/devices).

## iMessage

iMessage heeft geen bot-API, dus je eigen Mac doet het werk.

1. Zet op je Mac in **Instellingen → Geavanceerd → Deze computer voor bots gebruiken** **Berichten (iMessage)** aan.
2. Geef Casama Volledige schijftoegang in de Systeeminstellingen van macOS, zodat het je Berichten-geschiedenis kan lezen.
3. Koppel een iMessage-chatapp aan de bot. Zie [Chatapps](/guide/chat-apps).

Casama controleert elke minuut via je Mac op nieuwe berichten en verstuurt antwoorden met AppleScript. De eerste controle legt alleen vast waar het moet beginnen, dus oude berichten worden nooit beantwoord. Alleen de eigenaar van de Mac kan hem koppelen, en alleen voor een bot die op die Mac is toegestaan.

## Beperkingen

- Je eigen computer heeft geen liveweergave, terminal, herstelpunten of slaapstand. Daarvoor is een computer in een afgeschermde omgeving nodig.
- iMessage is alleen tekst (geen bijlagen of afbeeldingen), en groepschats worden niet ondersteund.
- Coding agents en lokale MCP-servers hebben de desktop-app nodig, actief en online. Met **Alleen de computer van de bot** worden coding agents op je computer ook niet gebruikt.
- Op een Mac heb je hiervoor de app van [casama.ai/download](https://casama.ai/download) nodig. De Mac App Store-versie draait in de sandbox van Apple, die het uitvoeren van opdrachten of het starten van een browser buiten de app niet toestaat, dus die kan je Mac niet aan bots uitlenen. Zie [welke Mac-app je kiest](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Nog niet: het Windows-browsertabblad in de context van Snelle vraag, en Agenda en Herinneringen op macOS.

## Gerelateerd

- [Computers](/guide/computers)
- [Coding agents](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Chatapps](/guide/chat-apps)
- [Apparaten](/guide/devices)
