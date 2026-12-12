# Live-kaarten: weer, prijzen en meer

Vraag een bot naar het weer, een prijs, een wisselkoers of hoe laat het ergens is, en hij antwoordt met een **kaart met echte gegevens** en één zin, niet met een alinea die uit zoekresultaten is samengesteld. Elke kaart zegt waar de cijfers vandaan komen en van wanneer ze zijn, en blijft zichzelf bijwerken terwijl je ernaar kijkt.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Wat bots als kaart tonen

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Vraag naar | Je krijgt |
|---|---|
| Het weer nu, vandaag, morgen, een weekdag of de week | Een weerkaart met de lucht zoals die nu is, de komende uren, regenkans, wind, uv en zonsondergang; schakel tussen Nu, Vandaag, Morgen en 7 dagen |
| Luchtkwaliteit, zonsopkomst en zonsondergang, de maan | Luchtkwaliteit met zijn niveau en vervuilende stoffen; een zon-en-maankaart met het gouden uur en de maanfase |
| Weerwaarschuwingen (VS) | De geldende waarschuwingen, met wat je moet doen |
| Een aandeel, een index of een munt (AAPL, PSEi, Bitcoin) | Een priskaart met een grafiek waar je doorheen kunt vegen, periodes van 1 dag tot 5 jaar, de bandbreedte van de dag en van het jaar; meerdere tegelijk vormen een volglijst |
| Koersbewegers, de markt van vandaag | Grootste stijgers, dalers en meest verhandeld; belangrijke indices, goud, olie en bitcoin |
| Geld wisselen (USD naar PHP) | Een omrekenaar waarin je kunt typen en die je kunt omdraaien, met de trend van 30 dagen |
| De tijd op andere plekken, of een vergadertijd over tijdzones heen | Een wereldklok die blijft tikken |
| Feestdagen | De eerstvolgende, met lange weekenden gemarkeerd |
| Aardbevingen, tyfoons en stormen | Een kaart en lijst, dichtstbijzijnde eerst |
| Een woord, een persoon, een plek of een ding | Een woordenboekkaart (met uitspraak) of een samenvatting uit een encyclopedie |
| Een boek | De kaft, auteur, jaar en waardering |
| Vliegprijzen voor vaste data (“goedkoopste vlucht Manilla naar Tokio 12–19 maart”) | Een tarievenkaart met echte prijzen, maatschappijen, tijden en tussenstops; een strook met de dagen rond je datum; sorteren en filteren (goedkoopst, snelst, direct, tijdstip, maatschappij, bagage inbegrepen); tik op een tarief om elke vlucht en overstap te zien; **Boeken** opent de boekingspagina |
| De goedkoopste dag om te vliegen (“wanneer is het in maart het goedkoopst naar Tokio?”) | Een maandkalender met de laagste prijs per dag, gemarkeerd als laag, gebruikelijk of hoog; tik op een dag voor de tarieven |
| Waar je naartoe kunt (“waar kan ik in maart vanaf Manilla naartoe vliegen voor minder dan ₱8.000?”, “goedkoopste plekken in Japan”) | Een kaart en lijst van de goedkoopste plekken, één tarief per stad; tik op een plek voor de data |
| Eén optie helemaal uitgewerkt (“vertel me meer over de tweede”) | Elke vlucht, de overstappen ertussen, bagage en alles wat je twee keer moet bekijken |
| Nu boeken of wachten (“is dit een goede prijs voor Manilla naar Tokio in maart?”) | Een prijstrendkaart: het goedkoopste tarief nu, het gebruikelijke prijsbereik van Google Flights voor de reis met waar vandaag daarin zit, en hoe de prijs zich heeft ontwikkeld. Dit telt als één zoekopdracht in Google Flights |
| Je gevolgde prijzen (“hoe staan mijn gevolgde prijzen ervoor?”) | Elke gevolgde reis, elk hotel of product met de prijs nu, hoe die zich heeft ontwikkeld, het doel en wanneer het stopt |
| Plekken om te overnachten (“hotels in Shinjuku 12 tot 15 maart onder ₱8.000”) | Een verblijfskaart met echte prijzen van veel boekingssites: foto, sterren, gastenbeoordeling, afstand, de goedkoopste site en de voorwaarden; sorteren en filteren (goedkoopst, best beoordeeld, dichtstbij, gratis annuleren, ontbijt), een kaart met prijsspelden en tot vier verblijven naast elkaar vergelijken |
| Eén hotel (“hoeveel kost Hotel Gracery van 12 tot 15 maart?”, “vertel me meer over de tweede”) | De prijs van elke boekingssite ervoor met de voorwaarden (gratis annuleren, ontbijt, betalen bij het hotel), voorzieningen en een kaart. Vraag om foto’s, reviews of wat er in de buurt is en de pagina van Google ervoor wordt toegevoegd, wat telt als één zoekopdracht bij Google |
| Wanneer gaan (“wanneer is Tokio het goedkoopst?”) | Hotelprijzen per maand voor 3, 4 en 5 sterren, met de goedkoopste maand gemarkeerd. Een voorspelling, geen live prijzen |
| Dingen om te kopen (“draadloze oordopjes onder ₱2.000”) | Een productkaart met winkels uit je land: afbeelding, prijs, eventuele korting, beoordeling en winkel; sorteren en filteren op winkel; tot vier producten vergelijken |
| Waar het het goedkoopst is (“waar is de derde het goedkoopst?”) | Eén product met zijn prijs, verzendkosten en totaal bij elke winkel, laagste eerst, met wat het is en wat kopers erover zeggen |
| Een verblijf boeken of iets kopen (“boek de tweede”, of **Voor mij boeken** op de kaart van een hotel, **Voor mij kopen** op die van een product) | Voordat er iets wordt betaald, krijg je een kaart **Controleren voor ik betaal** met wat het is, de verkoper, de data of het aantal en het totaal. Er wordt niets betaald tot je op **Bevestigen** tikt; **Wijzigen** of **Annuleren** stopt het. De bot doet de boeking of aankoop daarna in zijn browser |
| Een boeking of bestelling die hij heeft gedaan, of een bevestigingsmail die hij las | Een kaart **Je boeking** (site, in- en uitchecken, het bevestigingsnummer om te kopiëren, wat er is betaald) of een bestelkaart met het nummer en waar de bestelling is: besteld, verzonden, onderweg voor bezorging, bezorgd |
| Het trackingnummer van een pakket | Waar het is, via DHL of een trackingdienst als de server die heeft; anders **Volgen op …**-knoppen naar de eigen pagina van de vervoerder, die de bot ook in de browser van zijn computer kan openen en voor je kan lezen |
| Uitslagen en standen (NBA, EPL, LaLiga, F1 en meer) | De wedstrijden van vandaag met live uitslagen, of de ranglijst |
| Een link naar een recept, product, film of evenement | Een kaart op basis van de eigen gegevens van de pagina: de echte ingrediënten van een recept schalen mee met het aantal porties dat je kiest |

Bots maken ook kaarten van wat ze weten of vonden: recepten, vergelijkingen, voor- en nadelen, stappen, tijdlijnen, rekenmachines voor lening, sparen, fooi en eenheden, dobbelstenen en keuzewielen, vertalingen, contacten, quizzen, voedingswaardelabels en aftellers. Die zeggen **Geschreven door de bot; kan fout zijn** tenzij ze hun bron noemen.

Vraag om een **ochtendbriefing** of een **reis in één oogopslag** en meerdere kaarten komen samen in één raster. Je dagelijkse ochtendbriefing begint met er een.

Als je een specifieke site noemt of de bot vraagt je eigen browser te gebruiken (bijvoorbeeld “via Google Flights” of “open het in mijn browser”), gebruikt de bot wat je vroeg in plaats van een live-kaart.

## Wat je met een kaart kunt doen

- **Verversen:** kaarten op het scherm werken zichzelf bij (weer elk half uur, prijzen elke minuut zolang de markten open zijn). Tik op de verversknop voor de nieuwste gegevens. Dit gebruikt de bot of je credits niet.
- **Andere weergaven:** tik op een weerkaart op Vandaag, Morgen of 7 dagen, of op een prijs op 1D tot 5J.
- **⋯-menu:** zet de kaart vast bij je widgets (hij blijft zichzelf daar bijwerken), kopieer hem als tekst, deel hem als afbeelding of meld onjuiste gegevens.

**Vliegtarieven** komen eerst van Kiwi.com en van Google Flights als Kiwi niets heeft. Een zoekopdracht bij Kiwi is gratis. Op Casama Cloud kost een zoekopdracht bij Google Flights die tarieven vindt **$0,05 aan credits** en dat staat in het gebruik bij het antwoord; elk abonnement heeft er een paar per dag (Gratis 3, Plus 20, Pro 50, Max 100). Tarieven worden op de boekingssite opnieuw gecontroleerd voordat je betaalt, en Casama verkoopt geen tickets.

Navigeren op een vluchtkaart wacht niet op de bot. Tik op een andere dag in de strook van een tarievenkaart, op een dag of de pijlen in een kalender, of op een plek op de kaart, en de app vraagt het rechtstreeks aan de server. Het is gratis en duurt ongeveer een seconde. Hierbij wordt altijd Kiwi.com gebruikt, nooit Google Flights. **Openen in chat** in het venster vraagt de bot om die zoekopdracht, zodat je een tarievenkaart krijgt die je kunt volgen.

Een kalender is voor enkele reizen, of voor een retour van vaste duur (“voor 5 nachten”): de prijs per dag geldt voor vertrek op die dag. De prijzen in een kalender worden tot 6 uur bewaard; de tarieven van de dag zelf zijn vers.

Ontdekken werkt voor “overal” (je kunt zeggen alleen buitenland of alleen je thuisland, en een budget geven) of voor één land. Regio’s zoals “Europa” worden niet ondersteund.

Een tarief kan waarschuwingen hebben: **Aparte tickets** (verschillende maatschappijen op één richting van een Kiwi.com-tarief, dus een gemiste aansluiting is mogelijk niet gedekt; vraag om “geen aparte tickets” om die weg te laten), een overnachting tijdens de overstap, een wisseling van luchthaven en een overstap korter dan een uur of langer dan 8 uur.

Als je om vluchten vraagt zonder te zeggen waarheen of wanneer, toont de bot een kort formulier: plekken met luchthavenzoeker (of **Overal**), data of een **Hele maand**, reizigers en klasse. **Zoekopdracht bewerken** op een vluchtkaart opent hetzelfde formulier ingevuld. Je kunt ook vragen om een budget, alleen of juist zonder bepaalde maatschappijen, een tijdstip van vertrek, een ingecheckte koffer meegerekend of een maximale reisduur.

Als Google Flights antwoordde, toont de tarievenkaart ook de prijsgeschiedenis van Google voor de route als een kleine grafiek.

**Pakketten** worden opgezocht met de eigen dienst van DHL voor DHL-nummers, en dat is gratis. Voor andere vervoerders vraagt Casama Cloud het aan een trackingdienst: een opzoeking die het pakket vindt kost **$0,02 aan credits**, een die niets vindt is gratis, en binnen het uur opnieuw vragen of de kaart verversen kost niets. Elk abonnement heeft een paar betaalde opzoekingen per dag (Gratis 3, Plus 15, Pro 40, Max 80). Als dat niet beschikbaar is, linkt de kaart naar de eigen trackingpagina van de vervoerder.

**Een prijs volgen:** tik op **Prijs volgen** op een tarievenkaart, op de kaart van één hotel of op de kaart van één product, of vraag de bot het te volgen. Je kunt een prijs instellen waarop je wacht, of het leeg laten voor elke grote daling (10% of meer). Casama controleert de reis om de paar uur, gratis, en stuurt je een melding als de prijs daalt, hooguit één keer per dag. Een gevolgde prijs stopt na de vertrekdatum of na 60 dagen; stop hem eerder op de kaart of in **Instellingen > Kaarten**. Hotels en producten worden twee keer per dag gecontroleerd. Een product wordt gevolgd op Shopify of op de eigen pagina van de winkel; als die pagina niet te lezen is, zegt de kaart dat het niet gevolgd kan worden. Een werkruimte kan 10 prijzen tegelijk volgen. De volgrij van de kaart en de kaart met gevolgde prijzen laten zien hoe het tarief is veranderd sinds je begon te volgen. Iedereen ziet alleen zijn eigen gevolgde prijzen, ook in een gedeelde chat.

Sommige boekingslinks kunnen affiliatelinks zijn. In dat geval zegt de kaart dat Casama een commissie kan verdienen; de prijs die jij betaalt, is hetzelfde.

Prijzen van beurzen lopen ongeveer 15 minuten achter, en kaarten zeggen dat. Niets op een kaart is financieel advies en geen enkele kaart koopt of verkoopt iets.

## Thuisstad en eenheden

Open **Instellingen > Kaarten**:

- **Thuisstad** wordt gebruikt als je iets vraagt zonder een plek te noemen (“gaat het straks regenen?”). Alleen een stad wordt bewaard, nooit je adres. Zonder thuisstad gebruiken bots de hoofdstad van je tijdzone.
- **Eenheden** voor temperatuur, wind, regen en afstand. Tot je kiest, volgen ze je tijdzone.
- **Rood is omhoog** toont stijgende prijzen in het rood, zoals beurzen in China, Japan en Korea doen.
- **Gegevensbronnen** toont de diensten achter de kaarten, met hun bronvermelding.

## Privacy

Als een kaart wordt gemaakt of ververst, krijgt de gegevensdienst alleen wat wordt opgezocht: een plek afgerond op ongeveer een kilometer, een ticker, een valuta, een woord, een reis (plekken, data, aantal reizigers), een verblijf (de plek, data, gasten) of waar je naar winkelt en je land. Nooit je naam, account of chat. Zie [Privacy en beveiliging](/guide/privacy).

## Zelf hosten

Live-kaarten werken zonder sleutels: weer, koersen, crypto, aardbevingen, stormen, feestdagen en naslagwerk komen van gratis openbare diensten. Servers die mensen factureren hebben voor een paar ervan eigen sleutels nodig, omdat sommige gratis diensten alleen voor niet-commercieel gebruik zijn. Zie `LIVE_*` in `.env.example`.

Vliegtarieven werken zonder sleutel via de MCP-server van Kiwi.com. Om Google Flights toe te voegen, zet je `LIVE_SERPAPI_KEY` (een SerpApi-sleutel) en houd je `LIVE_SERPAPI_MONTHLY_CAP` onder je SerpApi-abonnement; `LIVE_FARES=off` zet tarieven uit. Voor het volgen van prijzen is niets extra nodig; die gebruiken alleen Kiwi.com. Om aan boekingen te verdienen, zet je `LIVE_FARES_AFFILIATE_URL` op de link van je affiliatenetwerk met `{url}` op de plek van de boekingspagina (`LIVE_FARES_AFFILIATE_HOSTS` noemt de boekingssites waarvoor dit geldt, standaard `kiwi.com`). Voor een knop **Vergelijken op Aviasales** onder elke tarievenkaart zet je `LIVE_FARES_COMPARE_URL` op je affiliatelink met `{url}` op de plek van de zoekpagina van Aviasales, bijvoorbeeld een Travelpayouts-link `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Hotelprijzen werken zonder sleutel via de MCP-server van trivago, en productprijzen via de catalogus van Shopify. Met `LIVE_SERPAPI_KEY` ingesteld antwoordt Google Hotels als trivago dat niet kan, en antwoordt Google Shopping eerst op productzoekopdrachten (het is de enige bron met elke winkel van een land); elke zoekopdracht bij Google telt mee voor `LIVE_SERPAPI_MONTHLY_CAP` en kost op servers die factureren de werkruimte credits, net als een zoekopdracht bij Google Flights. `LIVE_STAYS=off` en `LIVE_PRODUCTS=off` zetten ze uit; `LIVE_STAYS_ORDER` en `LIVE_PRODUCTS_ORDER` bepalen de volgorde (`trivago`, `google`, `shopify`). Shopify vraagt wie er aanroept: `LIVE_SHOPIFY_PROFILE_URL` noemt een openbaar bestand dat dat vertelt (standaard dat van Casama). Het volgen van prijzen van hotels en producten gebruikt alleen de gratis bronnen. Om aan links te verdienen, zet je `LIVE_STAYS_COMPARE_URL` (een link **Vergelijken op Booking.com**, een affiliatelink met `{url}`) of `LIVE_PRODUCTS_AFFILIATE` (winkellinks per host, als JSON); kaarten met zo’n link zeggen dat.

De kalender, de plekkenkaart, de strook met dagen en tikken daarop hebben Kiwi.com nodig (de standaard). Een server met `LIVE_FARES_ORDER=serpapi` houdt alleen de tarievenkaart en de details ervan. Er is niets nieuws in te stellen.

Pakketten volgen werkt zonder sleutel: de kaart linkt naar de trackingpagina van de vervoerder. Voor live status zet je `LIVE_DHL_KEY` (de gratis Shipment Tracking API van DHL van developer.dhl.com, 250 aanroepen per dag, voor DHL-nummers), `LIVE_SHIP24_KEY` (Ship24, elke vervoerder; het gratis abonnement is 100 aanroepen per maand, dus houd `LIVE_SHIP24_MONTHLY_CAP` onder je abonnement) of `LIVE_17TRACK_KEY` (17TRACK, betaald, elke vervoerder). Bots kunnen ook de gratis tracking-MCP-server van AfterShip aanbieden voor persoonlijk gebruik.
