# Spraak en gesprekken

Praat met je bots in plaats van te typen. Dicteer berichten, laat antwoorden voorlezen, bel een bot live en laat een bot je telefoon laten overgaan als er iets is waar je voor nodig bent. Bots kunnen ook gesproken audio voor je maken, zoals een voice-over.

Op Casama Cloud draait spraak op de eigen sleutels van Casama en wordt het betaald met je [credits](/guide/usage#credits). Je hoeft dus geen sleutels toe te voegen en geen spraakproviders te kiezen. Heb je geen credits meer, dan gebruikt dicteren de spraakherkenning van je eigen apparaat. De rest van dit deel is voor zelf gehoste servers, waar spraak draait op de eigen providersleutels van je werkruimte (of sleutels die de beheerder van de server voor iedereen heeft ingesteld).

## Welke sleutels je nodig hebt

Voeg sleutels toe via **Instellingen** → **Modelsleutels** → **Sleutel toevoegen**.

| Functie                      | Nodig                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dicteren                    | Een OpenRouter-sleutel, of de gedeelde sleutel van de server                                      |
| Voorlezen                   | Een OpenRouter-sleutel, of de gedeelde sleutel van de server                                      |
| Gesproken audio die een bot maakt     | Een OpenRouter-sleutel, of de gedeelde sleutel van de server                                      |
| Live spraakgesprekken                   | Een Google AI-sleutel (Gemini), alleen voor gesprekken. Inbegrepen op Casama Cloud en op servers waarvan de beheerder een sleutel voor de hele server heeft ingesteld |
| Bot belt je         | Een Google AI-sleutel voor het gesprek, plus pushmeldingen die op de server zijn ingesteld voor iOS en Android |
| Activeerwoord                    | Geen sleutel nodig: het draait op je apparaat                                                     |

Elke minuut, seconde of elk teken aan spraak wordt vastgelegd in [Gebruik](/guide/usage). Met je eigen sleutels factureert de provider je eigen account.

## Een bericht dicteren

1. Tik in een chat op **Dicteren** in het berichtenvak. Geef de eerste keer toegang tot de microfoon.
2. Spreek en tik dan op **Stoppen en uitschrijven**.
3. De tekst verschijnt in het berichtenvak. Pas hem aan als je wilt en verstuur hem.

Dicteren gebruikt Whisper Large V3 Turbo op OpenRouter: de OpenRouter-sleutel van de werkruimte, of de gedeelde sleutel van de server als de werkruimte er geen heeft.

Als de dicteerdienst faalt of niet beschikbaar is, valt de app terug op de eigen spraakherkenning van je apparaat, als het apparaat die heeft.

## Een antwoord laten voorlezen

Open de acties van een botbericht en kies **Voorlezen**. Dit gebruikt Gemini 3.8 Flash-Lite TTS op OpenRouter, met de OpenRouter-sleutel van de werkruimte of de gedeelde sleutel van de server. De audio wordt per bericht en stem bewaard, dus opnieuw afspelen roept de provider niet opnieuw aan.

## De stem van een bot kiezen

Voorlezen en gesprekken gebruiken altijd Gemini-stemmen en dicteren gebruikt altijd Whisper, dus er valt geen dienst te kiezen.

1. Open **Botprofiel** → **Stem**.
2. Vul eventueel een **Stem-id** in: een van de ingebouwde stemmen van Gemini, zoals Kore of Puck. Laat je het leeg, dan wordt het Kore.
3. Tik op **Opslaan**.

## Bots die gesproken audio maken

Vraag een bot om een vertelling, een voice-over, een podcastintro of een bericht dat in een stem wordt voorgelezen, en de bot kan de audio zelf maken.

- Per clip zet de bot tot 4.000 tekens om in spraak, met een Gemini-stem zoals Kore, Puck of Charon. Voor langere stukken maakt de bot meerdere clips en voegt ze samen op de computer van de bot.
- De audio speelt af onder het antwoord van de bot. Als de bot een computer heeft, wordt de audio daarop bewaard, en ook in de [Bibliotheek](/guide/library).
- Bij de standaardautonomie vraagt de bot eerst om je goedkeuring voordat die audio maakt.
- Dit gebruikt dezelfde spraakdienst als voorlezen (Gemini 3.8 Flash-Lite TTS op OpenRouter) en wordt op dezelfde manier meegeteld in [Gebruik](/guide/usage). Op Casama Cloud wordt het betaald met credits.

Muziek en geluidseffecten worden niet ondersteund.

## Een bot live bellen

Live gesprekken en telefoongesprekken gebruiken **Gemini Live**, met de Google AI-sleutel van de werkruimte, of de eigen Google-sleutel van de server als de werkruimte er geen heeft. De stem van de bot is een van de ingebouwde stemmen van Gemini (standaard Kore).

1. Tik in een chat op **Spraakgesprek starten** (het telefoonicoon in de kop).
2. De bot neemt op en praat als eerste, zoals iemand die de telefoon opneemt: de bot zegt hallo, met je naam als die bekend is, en vraagt waarmee die kan helpen. Praat daarna gewoon. Gebruik **Dempen** en **Ophangen** zoals bij een telefoongesprek.

Op Casama Cloud zijn gesprekken inbegrepen en worden ze betaald met credits; een werkruimte zonder credits ziet in plaats daarvan de betaalmuur. Op een zelf gehoste server zonder sleutel voor live gesprekken zegt het gespreksscherm dat, met **Gratis sleutel van Google halen** (Google AI Studio) en **Google AI-sleutel toevoegen** (opent **Modelsleutels** met Google gekozen). Alleen eigenaren en beheerders kunnen sleutels toevoegen.

### Een gesprek gaande houden terwijl je de app gebruikt

Een gesprek gaat door als je het gespreksscherm verlaat. Ga terug, wissel van tabblad, open een andere chat of tik op een link: het gesprek loopt gewoon door.

- **Op telefoons** krimpt het gesprek tot een bubbel met het gezicht van de bot die boven elk scherm zweeft. Een ring eromheen pulseert mee met de stem van de bot en de timer van het gesprek staat eronder.
  - Sleep de bubbel waarheen je wilt. Hij springt naar de dichtstbijzijnde zijkant en onthoudt welke.
  - Tik erop om terug te gaan naar het gesprek.
  - Houd de bubbel ingedrukt voor **Dempen** en **Gesprek beëindigen**.
  - Een doorgestreepte microfoon betekent dat je bent gedempt. Een oranje stip betekent dat de bot je akkoord nodig heeft voor iets.
- **Op brede vensters** (Mac, web en tablets in landscape met de zijbalk) staat het gesprek in plaats daarvan onderaan in de zijbalk: de bot, de timer, **Dempen** en **Gesprek beëindigen**. Klik erop om het gesprek te openen.
- Het gespreksscherm heeft een knop **Minimaliseren** in de kop, die hetzelfde doet als teruggaan.
- De chat waar het gesprek bij hoort, toont bovenaan een balk: “In gesprek met Ava, tik om terug te gaan”.
- Zolang het gespreksscherm op een telefoon openstaat, blijft het scherm aan.

Je kunt maar één gesprek tegelijk voeren. Bel je een tweede bot, dan vraagt de app **Gesprek met Ava beëindigen en Max bellen?**: met **Beëindigen en bellen** wordt het eerste gesprek opgeslagen en start het tweede. Bel je dezelfde bot opnieuw, dan opent gewoon het lopende gesprek. Belt een bot jou tijdens een gesprek, dan beëindigt opnemen eerst het huidige gesprek; op desktop staat op de knop in de banner **Beëindigen en opnemen**.

### Als de bot tijdens een gesprek ergens aan werkt

Vraag tijdens een gesprek om iets groters (“boek de tandarts”, “zoek een vlucht voor vrijdag”) en de bot start het als taak in de chat en blijft met je praten.

- Zolang de taak loopt, blijven een kaart **Bezig ermee** en een balk onder de naam van de bot staan (“Bezig met: vlucht zoeken · 0:42”). Tik op de balk om mee te kijken.
- Het gesprek wordt niet opgehangen wegens stilte zolang een taak loopt of op je wacht.
- Als de taak klaar is, mislukt of jou nodig heeft, vertelt de bot het je en wacht daarbij tot niemand praat. Heeft de bot je akkoord nodig, dan staan **Toestaan** en **Niet nu** direct op de kaart.
- **Kijk mee:** als de taak de computer van de bot gebruikt, verschijnt er een klein live beeld van het scherm bij het gesprek (naast het gesprek op brede vensters). Tik erop om het scherm op volledige grootte te zien en over te nemen; het gesprek gaat door in de bubbel en als je op de bubbel tikt, kom je terug. Het kleine beeld wordt één keer per seconde ververst; video start pas als je het op volledige grootte opent.
- Zeg **“stop maar”** om te stoppen waar de bot in dit gesprek mee is begonnen, of **“laat zien”** om het scherm te zien.
- Nadat je hebt opgehangen, laat de kaart van het gesprek zien wat erin is gestart, elk met een link naar wat het heeft gedaan.

### Na een gesprek

Een gesprek verschijnt in de chat als één kaart in plaats van een bubbel per zin:

- **Waar het over ging:** een samenvatting van een tot drie zinnen, die de bot een paar seconden nadat je ophangt schrijft. Gesprekken korter dan 30 seconden krijgen er geen.
- **Volgende stappen:** dingen waarvan is gezegd dat ze hierna zouden gebeuren. Met **Doen** geef je er een aan de bot als gewoon chatverzoek; met ✕ ruim je het op. Er start niets totdat je tikt.
- **Gedaan tijdens het gesprek:** taken die de bot heeft gestart en kleine dingen die de bot deed terwijl je praatte, zoals iets onthouden, een herinnering instellen of iets opzoeken. Tik op een item om het te openen.
- **Transcript:** tik op **Transcript** om het gesprek woord voor woord in de kaart te lezen. Lange gesprekken openen in een venster waarin je kunt zoeken en kopiëren.
- **Terugbellen** belt de bot opnieuw in dezelfde chat, zodat die onthoudt waar je het net over had. Het is de hoofdknop als het gesprek wegviel of je het telefoontje van de bot hebt gemist.
- **⋯** kopieert of deelt het hele gesprek, of verwijdert het (de kaart en het transcript).

Zolang een gesprek bezig is, toont de kaart **In gesprek** met het laatst gezegde en **Terug naar gesprek**. Een gemist gesprek van de bot laat een kaart achter met de reden waarom de bot belde.

De samenvatting gebruikt een klein deel van het kleine model van de bot, net als de startverzoeken in een lege chat. Uitzetten voor een bot: instellingen van de bot > **Stem** > **Gesprekken samenvatten**.

### Gesprekken met het scherm uit

Een gesprek gaat door als een telefoongesprek wanneer je de telefoon vergrendelt of van app wisselt.

- **iPhone:** het gesprek staat in de groene pil en op het toegangsscherm, zoals elk gesprek. Demp of beëindig het daar, of met de knoppen van je AirPods of headset. (In het vasteland van China, waar Apple dit niet toestaat, loopt het gesprek op de achtergrond door zonder bediening op het toegangsscherm.)
- **Android:** een gespreksmelding toont de bot, de duur van het gesprek, **Dempen** en **Gesprek beëindigen**. Tik erop om terug te gaan naar het gesprek.
- **Toegangsscherm en Dynamic Island op de iPhone:** het gesprek verschijnt daar ook, met de bot, de timer en waar de bot mee bezig is. Vanaf iOS 17 heeft het **Dempen** en **Gesprek beëindigen**; tik erop om terug te gaan naar het gesprek.
- **Menubalk op de Mac:** de menubalk toont de naam van de bot en de duur van het gesprek. Het menu toont bovenaan het gesprek, met **Dempen**, **Gesprek beëindigen** en **Gesprek tonen**.
- **Er komt een ander gesprek binnen** (een telefoontje, FaceTime, Siri of een wekker): je gesprek wordt in de wacht gezet. De bot wacht rustig en gaat verder zodra je terug bent. De timer toont ondertussen “In de wacht”.
- **Koptelefoon loskoppelen** verplaatst het gesprek naar de luidspreker; het stopt niet.
- **Van netwerk wisselen** (wifi verlaten) toont even “Opnieuw verbinden”, daarna gaat het gesprek door.
- **In de webapp** gaat het gesprek door in een tabblad op de achtergrond en toont de titel van het tabblad “In gesprek” met de tijd.
- Als je de app wegveegt, eindigt het gesprek. Wat er is gezegd, is al opgeslagen.

Een gesprek in een bestaande chat weet hoe die chat verliep: de bot hoort de laatste paar berichten (getypt of gesproken; maximaal 20, ongeveer 600 tokens, lange berichten ingekort) voordat die opneemt, zodat je verder kunt waar je was gebleven.

### Het gespreksscherm

De bot verschijnt als de Casama-wolkmascotte, geanimeerd voor het gesprek. Bots zonder mascotte-icoon verschijnen als de lavendelkleurige Casama-wolk.

- Terwijl jij praat, luistert de mascotte: met een zachte glimlach, knipperen, blikken opzij en een knikje.
- Terwijl de mascotte praat, beweegt de mond, stuitert de wolk een beetje en pulseert de bol. De mascotte wordt iets groter met de stem.
- De mascotte vervaagt als je dempt en wordt grijs als het gesprek wegvalt.
- Op telefoons spelen gesprekken af via de luidspreker. Tik op de audioknop (**Luidspreker**) om over te schakelen naar de gespreksluidspreker (**Telefoon**). Zijn er bluetooth- of bedrade koptelefoons aangesloten, dan staan die in een lijst om uit te kiezen.
- **Ondertitels** toont de laatste regels van het gesprek onder de bol. Zet ze uit om alleen de bol te zien; je keuze wordt op het apparaat onthouden.
- Als verminderde beweging aanstaat in de systeeminstellingen, blijft de mascotte stilstaan.

Goed om te weten:

- Voordat de bot een tool gebruikt, zegt die dat (“Even kijken”), zodat het gesprek niet stil valt. Duurt een tool langer dan ongeveer 12 seconden, dan wordt het resultaat aan de chat doorgegeven en laat de bot het je weten.
- Elke tool verschijnt als kaart boven de ondertitels, in gewone woorden met waar het over gaat (“Op internet zoeken”, “beste moment om een varen te verpotten”). De kaart draait terwijl de tool bezig is, toont een vinkje als de tool klaar is en klapt dan in. Kaarten die even duren, tellen de seconden.
- Heeft een actie je akkoord nodig, dan vraagt de kaart daar meteen om: tik op **Toestaan** of **Niet nu** zonder het gesprek te verlaten. De bot hoort je antwoord en gaat verder.
- De bot behoudt het begin van de eigen persoonlijkheid (de eerste 1.500 tekens) en een kleine set tools die bij praten passen: geheugen, kennis, zoeken op internet, notities voor jou, herinneringen en routines, tickets, gebruik en de gegevens van je apparaat. Elke toolaanroep verloopt met de gewone goedkeuringen van de bot. Heeft een actie je goedkeuring nodig, dan laat de bot het je weten en keur je het goed in de app.
- Voor grotere klussen, alles wat de computer van de bot, bestanden, de browser of gekoppelde apps nodig heeft, start de bot de taak in de chat en laat het je weten. De taak draait op de achtergrond met alle tools van de bot en het resultaat verschijnt in het gesprek. Een routine wijzigen of verwijderen en iets in de gaten houden op wijzigingen werken op dezelfde manier.
- In een lang gesprek houdt de bot de laatste paar minuten in gedachten: na ongeveer vijf minuten praten wordt het oudste deel losgelaten. Alles wat is gezegd, blijft wel in de chat opgeslagen.
- Wil je dat de bot bepaalde tools van gekoppelde apps live kan gebruiken, zoals een GitHub-issue aanmaken terwijl je praat, open dan de instellingen van de bot → **Stem** → **Tools in gesprekken** en vink ze aan. Elke tool die je toevoegt, gaat mee in elk gesprek en verhoogt dus de kosten van elk gesprek een klein beetje; kies alleen de tools die je met je stem gaat gebruiken.
- Een gesprek waarin een minuut lang niemand iets zegt, eindigt vanzelf, zodat een vergeten gesprek niet blijft doorlopen. Het wacht wel zolang een taak die het gesprek startte nog loopt.
- Een gesprek duurt maximaal een uur. Ongeveer een minuut ervoor zegt de bot dat het gesprek zo moet eindigen; na het uur neemt de bot afscheid, sluit het gesprek zonder opnieuw te verbinden en komt de gebruikelijke samenvatting in de chat.
- Bij een gesprek dat wordt betaald met de credits van je werkruimte (of waarvoor quota of budgetten gelden), controleert de server vóór de start (en houdt een werkruimte op maximaal 3 openstaande betaalde gesprekken tegelijk) en bewaakt daarna elke 20 seconden de resterende ruimte. Ongeveer een minuut voordat de credits, de dagelijkse of maandelijkse bestedingslimiet van de werkruimte of het dagbudget van de bot op zijn, waarschuwt de bot je; zodra de grens is bereikt, neemt de bot kort afscheid en legt uit waarom, sluit het gesprek netjes zonder opnieuw te verbinden en plaatst de samenvatting in de chat. Zie [Wanneer een live gesprek stopt door een limiet](/guide/limits#when-a-live-call-ends-for-a-limit).
- De bot kan ook ophangen: zeg gedag of “dat was het” en de bot neemt afscheid en beëindigt het gesprek zodra die is uitgesproken. Een oudere appversie kan dat niet, dan vraagt de bot je op **Gesprek beëindigen** te tikken.
- Bij Gemini Live legt **Gebruik** vast wat het gesprek echt heeft gekost, op basis van de tokenaantallen die Gemini meldt; andere gesprekken worden per minuut geschat.
- Je mag onderbreken. Zodra je begint te praten, stopt de bot met praten en luistert.
- Het transcript van het gesprek wordt tijdens het praten beurt voor beurt in de conversatie opgeslagen, zodat er niets verloren gaat als de app sluit of crasht. Verdwijnt de app midden in een gesprek (weggeveegd, lege batterij, definitief geen netwerk), dan beëindigt de server het gesprek na een minuut en legt de echte duur vast.
- Schermtools, zoals klikken op het bureaublad van de bot, worden tijdens een gesprek niet aangeboden.

## Een gesprek starten met een activeerwoord

Op desktop en Android zeg je een zinnetje om een live gesprek met een gekozen bot te starten.

1. Open **Instellingen** → **Activeerwoord**.
2. Zet **Luisteren naar het activeerwoord** aan.
3. Stel de **Zin** in: twee of drie woorden, zoals “hey casama”.
4. Kies **Deze bot bellen**.

De eerste keer downloadt de app een open-source model dat op het apparaat draait, ongeveer 18 MB. Het luisteren gebeurt alleen op je apparaat en alleen terwijl Casama openstaat. Er wordt niets verstuurd totdat het gesprek start. Het activeerwoord stopt met luisteren zolang je in gesprek bent en begint weer als het gesprek eindigt.

## Als een bot je belt

<ReelEmbed id="c3" />

Een bot kan je bellen als iets het waard is om je voor te storen en praten beter is dan een bericht. Je apparaat gaat over als bij een gewoon telefoongesprek, met de naam van de bot en de reden.

| Apparaat            | Hoe het overgaat                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Het systeemscherm voor gesprekken (CallKit), ook als de app is gesloten     |
| Android           | Een volledig gespreksscherm, ook als de app is gesloten         |
| Desktop en web   | Een belbanner over elk scherm, met **Opnemen** en **Weigeren** |

Als je opneemt, opent het live gesprek in dezelfde conversatie en praat de bot als eerste. De regels:

- Het gaat 45 seconden over. Neem je niet op, dan krijg je een melding met de reden.
- Je stille uren gelden. Tijdens stille uren gaat er niets over en krijg je een melding met de reden zodra ze voorbij zijn. Zie [Aandacht en meldingen](/guide/attention).
- Er gaat maar één gesprek tegelijk bij je over.
- Het gaat over op al je apparaten. Zodra je op één apparaat opneemt of weigert, stoppen de andere. Een iPhone stopt alleen als Casama op de achtergrond draait; anders loopt het overgaan vanzelf af.
- Op Android verschijnt **Gesprekken op het toegangsscherm** in Instellingen → App als Android schermvullende gesprekken heeft uitgezet. Zonder dat verschijnt een gesprek als melding; **Opnemen** erop opent het gesprek nog steeds.
- De bot kan alleen de persoon bellen voor wie die werkt.
- Bots kunnen je in totaal maximaal 3 keer per dag bellen en dezelfde bot wacht 30 minuten voordat die je opnieuw belt. Bij een van beide limieten gaat er niets over: je krijgt één melding met de reden en de bot hoort waarom het bellen niet kon.
- Een gesprek dat geen van je apparaten bereikte (geen telefoon ingesteld voor gesprekken en geen computer of browser open voor de banner) telt niet mee voor beide limieten. De bot hoort dat je niets hebt ingesteld om over te gaan, zodat die dat kan zeggen, en je krijgt nog steeds de melding van het gemiste gesprek.
- Gesprekken en meldingen gaan naar het account waarmee je op de telefoon bent ingelogd. Log je uit, dan krijgt die telefoon de gesprekken van het oude account niet meer; log je in als iemand anders, dan komen ze meteen bij het nieuwe account binnen, zonder dat je de app opnieuw hoeft te starten.
- Wil je niet dat een bot je ooit belt, open dan de instellingen van de bot en zet **Mag mij bellen** uit. De bot stuurt je dan een melding.

De eigenaar van de server kan de limieten voor gesprekken en bellen aanpassen in de beheerconsole (**Services** → **Gesprekslimieten**); zie [Configuratie](/self-hosting/configuration).

### Serverinstellingen voor het laten overgaan van telefoons

Als je zelf host, hebben telefoons pushinloggegevens nodig op de server:

| Platform | Instellingen                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (de `.p8`-sleutel, inline of een bestandspad), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (een Firebase-serviceaccount, JSON-tekst of een bestandspad)                     |

`APNS_VOIP_TOPIC` is standaard `ai.casama.app.voip`. Zonder deze instellingen gaan desktop en web nog steeds over via de banner zolang de app openstaat. Zie [Configuratie](/self-hosting/configuration).

## Limieten

- Live gesprekken draaien alleen op Gemini Live; andere realtime spraakproviders worden niet ondersteund.
- Gebruik bij Gemini Live op desktopcomputers een koptelefoon als de bot zichzelf lijkt te horen: echo-onderdrukking hangt af van het apparaat.
- Het activeerwoord is niet beschikbaar op iOS of op het web, en op Android luistert het alleen zolang de app openstaat.
- Bots kunnen nog geen andere nummers bellen, zoals dat van een bedrijf.
- Koppelingen met providers volgen de openbare documentatie van elke provider en zijn getest met stand-ins, nog niet met elke live provider.

## Gerelateerd

- [Chat](/guide/chat)
- [Aandacht en meldingen](/guide/attention)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [Gebruik en budgetten](/guide/usage)
- [Limieten](/guide/limits)
- [Chatapps](/guide/chat-apps)
