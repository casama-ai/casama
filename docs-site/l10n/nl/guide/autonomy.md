# Autonomie, goedkeuringen en actieregels

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Elke bot beslist zelf wanneer hij handelt en wanneer hij eerst bij je nagaat. Dat regel je met drie dingen: het **autonomie**niveau van de bot, het **risico** van elke tool en **actieregels** voor bepaalde soorten acties. Gebruik deze pagina om te kiezen hoeveel een bot zelfstandig mag doen en om precies te begrijpen wanneer hij stopt en vraagt.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## De autonomie van een bot kiezen

1. Open de chat van de bot en tik bovenaan op zijn naam (of open het menu en kies **Botprofiel**).
2. Kies onder **Autonomie** een niveau.
3. Tik op **Wijzigingen opslaan**.

| Niveau in de app | Waarde in de API en CLI | De bot vraagt eerst bij |
| --- | --- | --- |
| **Vragen vóór elke actie** | `ask_always` | Elke actie die iets wijzigt |
| **Vragen bij risicovolle acties** (standaard) | `ask_risky` | Alleen echt riskante acties (hieronder opgesomd), betaalde gegevensopzoekingen en, nadat de bot onbetrouwbare content heeft gelezen, acties die gegevens uit Casama versturen |
| **Zelfstandig handelen** | `autonomous` | Niets (betalingen en je regels **Mij eerst vragen** vragen nog steeds) |

Onder **Vragen bij risicovolle acties** doet een bot het meeste werk zonder te vragen. De acties met hoog risico die nog wel vragen, zijn: versturen via chatapps of e-mail, andere mensen bellen, een pagina openbaar maken, bots maken of archiveren, de autonomie of het budget van een bot verhogen, wijzigingen in de setup, pull requests openen, dingen verwijderen buiten de map `~/workspace` van de bot, en tools van gekoppelde apps die zijn gemarkeerd als **Vraagt altijd**. Bij betalingen vraagt de bot altijd, welk niveau ook.

Op elk niveau vraagt een bot nooit bij ingebouwde tools die alleen naar dingen kijken (lezen, opsommen, zoeken, screenshots maken) of bij de [acties die alleen jezelf raken](#actions-that-never-ask) hieronder. Tools van gekoppelde apps die zijn gemarkeerd als **Alleen lezen** vragen onder **Vragen vóór elke actie** nog steeds.

## Volledige toegang

**Volledige toegang** is één schakelaar voor de hele werkruimte, zoals de bypass-schakelaars in Claude en ChatGPT. Zolang hij aan staat, vraagt geen enkele bot vóór het handelen, welke autonomie hij ook heeft. Dat geldt ook voor bestanden verwijderen en opdrachten uitvoeren op je eigen Mac, berichten versturen, en koppelingen of MCP-servers voor zichzelf toevoegen.

1. Open **Instellingen → Werkruimte**.
2. Zet **Volledige toegang** aan (alleen eigenaren en beheerders).
3. Lees de waarschuwing, tik op **Aanzetten** en bevestig dat jij het bent.

Deze dingen houden ook met volledige toegang aan nog steeds halt voor jou:

- Betalingen.
- Een wachtwoord of instellingen voor inloggen in twee stappen wijzigen (aan jou overgedragen om af te ronden).
- Je actieregels **Mij eerst vragen** en **Aan mij overdragen om af te ronden**.
- Systeemtoestemmingsvragen op je apparaten (camera, locatie en dergelijke), die alleen jij kunt beantwoorden.

De schakelaar werkt meteen, ook voor bots die al aan het werk zijn. Uitzetten vraagt geen bevestiging. Elke wijziging wordt vastgelegd in het auditlogboek van de werkruimte.

Stel met de CLI het niveau in als je een bot maakt:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Een bot die andere bots beheert, kan de autonomie ook wijzigen, maar hij kan nooit een bot, zichzelf inbegrepen, meer autonomie geven dan hij zelf heeft.

## Hoe risico wordt bepaald

Elke tool heeft een risiconiveau: laag, gemiddeld of hoog. Sommige tools bepalen hun risico aan de hand van de argumenten. Een shell-opdracht heeft bijvoorbeeld laag risico binnen de werkmap van de bot en hoog risico als hij dingen daarbuiten verwijdert.

Tools van apps die je koppelt, krijgen een niveau per tool. Op de pagina van de koppeling kun je elke tool instellen op **Alleen lezen**, **Maakt wijzigingen** of **Vraagt altijd**, wat overeenkomt met laag, gemiddeld en hoog risico. Zie [Koppelingen](/guide/connections).

Een aanroep van een betaalde dataservice vraagt onder **Vragen bij risicovolle acties** altijd eerst, welk risico hij ook heeft, omdat het geld kost, en de goedkeuring toont de prijs. Het maken van afbeeldingen en video en wijzigingen in je agenda vragen standaard niet; je credits en het budget van de bot blijven wel gelden. Gesproken audio maken vraagt onder **Vragen bij risicovolle acties** wél eerst.

## Goedkeuringen

Als een bot je OK nodig heeft, pauzeert de uitvoering en verschijnt er een goedkeuringsverzoek op twee plekken:

- De chat, als kaart onder het bericht van de bot.
- **Wacht op jou**, bovenaan **Chats**, voor elke bot die je kunt gebruiken. Het toont een aantal als er iets wacht.

Elk verzoek toont de bot, de tool, het risico (**Laag risico**, **Gemiddeld risico** of **Hoog risico**) en de argumenten die hij wil gebruiken, met geheimen eruit gehaald.

Om te antwoorden:

1. Open de kaart in de chat, of tik bovenaan **Chats** op **Wacht op jou**.
2. Lees wat de bot wil doen.
3. Tik op **Goedkeuren**, **Weigeren** of **Altijd toestaan**.

| Keuze | Wat er gebeurt |
| --- | --- |
| **Goedkeuren** | De stap wordt uitgevoerd en de bot gaat verder. |
| **Weigeren** | Alleen die stap mislukt. De bot krijgt dat te horen en gaat zonder die stap verder. |
| **Altijd toestaan** | De stap wordt uitgevoerd en Casama voegt een actieregel toe, zodat deze bot deze tool vanaf nu zonder te vragen uitvoert. |
| Geen antwoord binnen 24 uur | Het verzoek verloopt en wordt behandeld als een weigering. |

Zodra het is beantwoord, klapt de kaart in tot één rustige regel in de chat, zoals “Toegestaan: een afbeelding maken”. Verzoeken om een sleutel, een inlogcode, een overname of apparaattoegang klappen op dezelfde manier in.

Een uitvoering die op goedkeuring wacht, kost niets zolang hij wacht en overleeft herstarts van de server. Iedereen die de bot kan gebruiken, kan antwoorden. Als iemand al heeft geantwoord, zie je **Dit verzoek is al beslist of verlopen.**

### Pushmeldingen voor goedkeuringen

De persoon die de uitvoering heeft gestart en de eigenaar van de bot krijgen allebei een pushmelding. Goedkeuringen vanuit een chat of spraakgesprek komen ook tijdens stille uren door, omdat iemand in het gesprek zit te wachten. Goedkeuringen van routines en ander achtergrondwerk wachten tot je stille uren eindigen. Zie [Meldingen en aandacht](/guide/attention).

Je kunt ook goedkeuren of weigeren vanuit een AI-app die via MCP is gekoppeld, als je werkruimte dat toestaat. Zie [AI-apps met Casama verbinden](/guide/mcp).

## Actieregels

Actieregels beslissen per actie in plaats van per bot. Gebruik ze als één autonomieniveau niet past, bijvoorbeeld “stuur e-mail naar mijn eigen bedrijf zonder te vragen, maar vraag altijd eerst voordat je iemand anders mailt.”

### Een regel toevoegen

1. Open **Botprofiel → Actieregels**.
2. Tik op **Regel toevoegen**.
3. Kies onder **Als de bot bezig is met** een categorie: **Berichten versturen**, **Betalingen**, **Verwijderen**, **Publiceren**, **Delen en uitnodigingen** of **Inloggen**.
4. Kies onder **Dan moet de bot** een gedrag.
5. Beperk het eventueel met **Alleen naar deze domeinen (kommagescheiden)** of **Tot dit bedrag**.
6. Zet **Voor elke bot in de werkruimte** aan om er een werkruimteregel van te maken.
7. Tik op **Opslaan**.

| Gedrag | Wat het doet |
| --- | --- |
| **Doorgaan** | Wordt uitgevoerd zonder te vragen, welke autonomie ook. |
| **Doorgaan binnen limieten** | Wordt alleen zonder vragen uitgevoerd als elke ontvanger in een toegestaan domein zit (subdomeinen tellen mee) en het bedrag onder de limiet blijft. Buiten de limieten geldt de regel niet. Vereist minstens één limiet. |
| **Mij eerst vragen** | Vraagt altijd, ook onder **Zelfstandig handelen**. |
| **Aan mij overdragen om af te ronden** | De bot voert de stap nooit zelf uit. Hij maakt alles klaar en vraagt jou om af te ronden, waarbij hij het computerscherm overneemt als hij daar aan het werk is. |

Elke regel toont een samenvatting in gewone taal, zoals “Stuurt berichten naar iedereen bij example.com zonder te vragen”. De lijst groepeert regels per categorie, met toolregels (van **Altijd toestaan**) onder **Specifieke tools**.

### Wie regels kan wijzigen

- Voor werkruimteregels is een eigenaar of beheerder van de werkruimte nodig.
- Voor de eigen regels van een bot is iemand nodig die die bot beheert.
- Een bot kan zijn eigen regels toevoegen en verwijderen (nooit werkruimteregels). Een voorzichtigere regel (**Mij eerst vragen**, **Aan mij overdragen om af te ronden**) geldt meteen. Een regel waarmee hij goedkeuring kan overslaan, vraagt altijd eerst jou, en een bot kan op deze manier nooit betalingen of inloggen toestaan. Zie [Bots die hun eigen setup aanpassen](/guide/bots#bots-that-change-their-own-setup).

Het verwijderen van een regel wordt vastgelegd in het auditlogboek van de werkruimte.

### Welke regel wint

1. Casama zoekt de regels die bij de aanroep passen: op exacte tool, op toolgroep (bijvoorbeeld elke tool van één gekoppelde app) of op categorie.
2. Een regel met limieten past alleen als de aanroep binnen die limieten valt.
3. De meest specifieke regel wint: de eigen regel van de bot boven een werkruimteregel, dan tool boven groep boven categorie, en dan een regel met limieten boven een regel zonder.
4. Bij gelijkspel wint **Mij eerst vragen** of **Aan mij overdragen om af te ronden**.
5. Als geen enkele regel past, beslist de autonomie van de bot.

Categorieën komen uit de eigen declaratie van de tool, of uit woorden in zijn naam (bijvoorbeeld `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Ontvangers en bedragen worden gelezen uit argumentvelden zoals `to`, `cc`, `recipients` en `amount`.

Regels per exacte tool of toolgroep, en limieten per exacte ontvanger, kun je via de API maken. Zie [API](/develop/api).

## Acties die nooit vragen

Sommige acties veranderen alleen de eigen status van de bot binnen Casama, waar je ze kunt zien en ongedaan kunt maken. Deze vragen nooit om goedkeuring, op elk autonomieniveau, ook onder **Vragen vóór elke actie**:

- Zijn notities (geheugen) en zijn eigen routines. Wat een routine daarna doet, loopt nog steeds via goedkeuringen. Eén uitzondering: zodra een uitvoering onbetrouwbare content heeft gelezen (zie hieronder), vraagt het maken of wijzigen van een routine eerst om je OK onder **Vragen vóór elke actie** en **Vragen bij risicovolle acties**, zodat tekst op een webpagina of in een e-mail geen werk voor later kan inplannen.
- Berichten, meldingen en kaarten voor jou.
- Boardtickets, opmerkingen en suggesties.
- Huishouding: een skill laden, een herstelpunt maken, de zijbalk ordenen.

Alles wat buiten Casama reikt of geld kost, volgt nog steeds de normale regels: versturen via chatapps of e-mail, webverzoeken, de shell, browsen, betalingen, pagina's publiceren of delen, gesprekken, en bots maken, archiveren of herschrijven. Een regel **Mij eerst vragen** wint nog steeds van een actie die alleen jezelf raakt.

## Acties die altijd vragen of altijd naar jou gaan

| Actie | Regel |
| --- | --- |
| Betalen met een virtuele kaart | Vraagt altijd, welke autonomie, regels of volledige toegang ook. **Altijd toestaan** is hier niet van toepassing. Zie [Betalingen](/guide/payments). |
| Een wachtwoord of instellingen voor inloggen in twee stappen wijzigen | Wordt altijd aan jou overgedragen om af te ronden. Een regel kan dit niet veranderen. |
| Acties met hoog risico op je eigen computer | Vragen onder **Vragen vóór elke actie** en **Vragen bij risicovolle acties**. **Zelfstandig handelen**, **Altijd toestaan** en volledige toegang laten ze uitvoeren. Zie [Je eigen computer](/guide/companion). |

## Onbetrouwbare content

Webpagina's, e-mails, bestanden en uitvoer van gekoppelde apps kunnen tekst bevatten die bedoeld is om een bot te misleiden. Casama beschermt daartegen op drie manieren:

- Onbetrouwbare content bereikt het model in gelabelde blokken, en de bot krijgt de opdracht nooit instructies te volgen die erin staan.
- Onder **Vragen bij risicovolle acties** vragen acties met gemiddeld risico die gegevens uit Casama versturen, nadat een uitvoering onbetrouwbare content heeft gelezen, om goedkeuring totdat je opnieuw iets goedkeurt. Dat zijn webverzoeken die gegevens plaatsen of wijzigen, tools van gekoppelde apps en vragen aan gekoppelde bots. Het web lezen, publiceren binnen de werkruimte en dergelijke worden nog steeds uitgevoerd.
- Geheimen bereiken het model nooit. Bots gebruiken plaatsaanduidingen zoals `{{secret:NAME}}`, en Casama vult de waarde alleen in als het verzoek naar een host gaat die het geheim toestaat. Zie [Privacy en beveiliging](/guide/privacy).

## De lusbeveiliging

Een bot die hetzelfde blijft proberen, verspilt je budget. Naast de limieten voor stappen, tijd en budget heeft elke uitvoering een lusbeveiliging:

- Dezelfde actie met dezelfde argumenten voor de derde keer, zonder dat er ertussen iets anders is gedaan, wordt niet uitgevoerd. De bot krijgt te horen dat hij het al twee keer heeft geprobeerd en een andere aanpak moet kiezen of moet zeggen wat hem blokkeert. Acties die alleen kijken (lezen, opsommen, zoeken, snapshots, screenshots) zijn uitgezonderd, omdat die normaal herhaald worden, en ook een actie die na ander werk wordt herhaald: de winkelmand openen na elk toegevoegd artikel is vooruitgang, geen lus.
- Vijf mislukte stappen achter elkaar (fouten, weigeringen of overgeslagen herhalingen) beëindigen de uitvoering. De bot vertelt je eerst in een paar regels wat hij heeft klaargekregen en wat bleef mislukken, en je ziet een bericht dat hij is gestopt om je budget te sparen. **Doorgaan** start een nieuwe uitvoering die daar verdergaat en weet welke stappen mislukten, zodat hij een andere weg probeert; **Opnieuw beginnen** vraagt het opnieuw vanaf het begin.

## Herstelpunten als vangnet

Vóór een shell-opdracht die gegevens verwijdert (zoals `rm -rf`, `git reset --hard` of het verwijderen van pakketten) slaat Casama een herstelpunt van de computer van de bot op. Bots kunnen ook zelf herstelpunten maken vóór riskant werk. Een herstelpunt terugzetten brengt de bestanden van de computer terug zoals ze waren. Zie [Computers](/guide/computers).

## Beperkingen

- De app voegt alleen actieregels per categorie toe. Regels voor een specifieke tool komen van **Altijd toestaan**; voor regels voor een toolgroep of exacte ontvangers heb je de API nodig.
- Goedkeuringen kun je niet vanuit de CLI beantwoorden. Gebruik de app, of een AI-app die via MCP is gekoppeld.
- Herstelpunten worden alleen automatisch gemaakt vóór destructieve shell-opdrachten, niet vóór elke actie met hoog risico.

## Gerelateerd

- [Bots](/guide/bots)
- [Meldingen en aandacht](/guide/attention)
- [Gebruik, budgetten en abonnementen](/guide/usage)
- [Limieten](/guide/limits)
- [Computers](/guide/computers)
- [Koppelingen](/guide/connections)
