# Pagina’s

Een pagina is een kleine webpagina die een bot voor je publiceert: een rapport, een dashboard, een tracker, een site of een game. Vraag erom als een antwoord beter is als iets om naar te kijken, te bewaren, te spelen of te delen dan als chatbericht: een wekelijks verkoopoverzicht, een projecttracker, een reisschema, een aanmeldformulier, een klein browsergame. Pagina’s openen in je browser, blijven privé tot je ze deelt en worden bewaard in de [Bibliotheek](/guide/library).

## Een bot om een pagina vragen

<ReelStrip :ids="['e1', 'e2']" />

Vraag het in de chat, bijvoorbeeld: “Maak een pagina die onze openstaande bugs bijhoudt per ernst, en ververs hem elke ochtend.”

De bot schrijft de pagina en publiceert hem. Het antwoord toont een paginakaart (**Pagina · Tik om te openen**). Tik erop om de pagina te openen. Onder de publicatiestap van de bot opent **Tonen in Bibliotheek** de Bibliotheek bij de sites en games van die bot. Vraag je later in een chat om een bestaande pagina, dan geeft de bot hem opnieuw af als kaart waarop je kunt tikken om te openen.

Een nieuwe pagina is privé, tenzij de bot is gevraagd hem met de werkruimte te delen.

Een pagina kan zichzelf volgens een schema verversen. De bot koppelt een routine die de gegevens van de pagina bijwerkt terwijl de indeling gelijk blijft.

Om een pagina te wijzigen, vraag je het de bot, of open je hem in de Bibliotheek en tik je op **Aanpassen**. De bot kan de indeling vervangen, alleen de gegevens bijwerken of wijzigen wie hem kan zien. Bots kunnen alleen hun eigen pagina’s wijzigen.

## Sites en games

Voor een site of game met eigen afbeeldingen, geluiden, scripts en stijlen bouwt de bot een map op zijn computer met een `index.html` en publiceert hij de hele map. Vraag om “een klein spel dat ik in de browser kan spelen” of “een site van één pagina voor mijn bedrijf”.

- Een site of game kan in totaal maximaal 300 bestanden en 25 MB hebben.
- De bestanden worden alleen geladen vanaf het pagina-adres van Casama. Niets van andere sites kan worden geladen.
- In de Bibliotheek is de hoofdknop van een game **Spelen**; andere pagina’s tonen **Openen**.
- Als je de pagina opnieuw als één HTML-bestand publiceert, vervallen de bijbehorende bestanden.

Om een site op het web te zetten op een adres dat mensen kunnen intypen, zoals `crumb-bakery.<sites domain>`, of op je eigen domein, gebruik je **Publiceren op het web**. Zie [Sites en domeinen](/guide/sites-and-domains).

Code en andere werkbestanden blijven op de computer van de bot. Wil je een kopie bewaren die de computer overleeft, vraag de bot dan de map in je Bibliotheek te bewaren. Zie [Projecten](/guide/projects#files-and-code).

## Pagina’s die invoer accepteren

Een pagina kan antwoorden verzamelen, zoals een aanmeldlijst, een RSVP, een feedbackformulier of een quiz. Vraag erom en zeg wat er met elk antwoord moet gebeuren: “Maak een RSVP-pagina voor het diner van zaterdag en laat het me weten elke keer dat iemand antwoordt.”

- Antwoorden gaan alleen naar het eigen adres van de pagina, nooit naar een andere site.
- Elk antwoord mag maximaal 64 KB zijn. Op een openbare pagina kan elke bezoeker maximaal 20 antwoorden per uur sturen.
- De bot leest de antwoorden als je erom vraagt (“wie heeft zich tot nu toe aangemeld?”). Als je hem hebt verteld wat hij met elk antwoord moet doen, start een routine voor elk nieuw antwoord een uitvoering. Zie [Routines](/guide/routines).
- Antwoorden kunnen via de bot worden gelezen door de persoon voor wie de pagina is gemaakt en de mensen die de bot beheren. In een werkruimte die haar inhoud versleutelt, worden ze versleuteld zoals andere inhoud. Zie [Privacy](/guide/privacy#encrypt-workspace-content).

Bots hebben de opdracht nooit om wachtwoorden, kaartnummers of andere geheimen te vragen op een pagina. Behandel antwoorden van een openbare pagina als afkomstig van onbekenden.

Een pagina accepteert alleen invoer als de bot hem zo publiceert. Andere pagina’s kunnen niets versturen.

## Pagina’s vinden en openen

- **Alle pagina’s:** open **Bibliotheek** en kies **Sites en games**.
- **De pagina’s van één bot:** open zijn **Botprofiel** → **Bibliotheek**.
- **Vanuit een chat:** tik op de paginakaart, of houd hem ingedrukt (of klik met de rechtermuisknop) en kies **Tonen in Bibliotheek**.

Pagina’s openen in de browser, nooit in de eigen schermen van de app:

| Platform | Waar een pagina opent |
| --- | --- |
| iOS | Safari View Controller, in de app |
| Android | Chrome Custom Tabs, in de app |
| macOS, Windows, Linux | Je standaardbrowser |
| Web | Een nieuw tabblad |

Voor privépagina’s en pagina’s van de werkruimte krijgt de app een link voor eenmalig gebruik die 60 seconden werkt en alleen voor jou. Je browser houdt daarna 30 minuten toegang tot die ene pagina. De toegang wordt bij elke keer laden opnieuw gecontroleerd, dus het intrekken van iemands toegang werkt meteen.

## Een pagina delen

Elke pagina heeft een van drie zichtbaarheidsniveaus:

| Zichtbaarheid | Wie het kan openen |
| --- | --- |
| **Alleen ik** | De persoon voor wie de pagina is gemaakt, plus de mensen die de bot beheren. |
| **Werkruimte** | Iedereen die de bot kan zien. |
| **Iedereen met de link** | Iedereen met de openbare link, ingelogd of niet. |

Zo maak je een pagina openbaar:

1. Open de pagina in de **Bibliotheek** en open dan het **…**-menu → **Wie dit kan zien** → **Iedereen met de link**.
2. Bevestig **Openbaar maken**. De **Openbare link** verschijnt en wordt voor je gekopieerd.

Openbare links zijn verborgen voor zoekmachines, en elke openbare pagina heeft een manier waarop bezoekers hem kunnen melden. Om een link in te trekken, zet je de pagina op **Alleen ik** of **Werkruimte**; de oude link werkt dan niet meer. Maak je hem opnieuw openbaar, dan ontstaat er een nieuwe link.

Een bot kan een pagina ook delen. Een pagina openbaar maken is een actie met een hoog risico en delen met de werkruimte een met een gemiddeld risico. Beide volgen de autonomie van de bot en elke actieregel voor **Delen en uitnodigingen**. Zie [Autonomie en goedkeuringen](/guide/autonomy).

Iedereen die een pagina kan openen, kan hem exporteren. De zichtbaarheid wijzigen of de pagina verwijderen kan de persoon voor wie hij is gemaakt, de mensen die de bot beheren en beheerders van de werkruimte. Een pagina openbaar maken, of weer intrekken, wordt vastgelegd in het auditlogboek.

Zie [Iets delen](/guide/library#share-something) voor openbare links en meldingen.

## Een pdf exporteren

Open de pagina in de **Bibliotheek** en open dan het **…**-menu → **Pdf exporteren**. De pdf is dezelfde pagina, afgedrukt door de server, en opent waar pagina’s openen.

## Een pagina verwijderen

Open de pagina in de **Bibliotheek** en open dan het **…**-menu → **Verwijderen**. Hij verdwijnt meteen uit de Bibliotheek en met **Ongedaan maken** haal je hem terug. Na 30 dagen wordt hij definitief verwijderd.

Tot dan blijft een openbare link ernaar werken en blijft de verversingsroutine draaien. Om ze meteen te stoppen, zet je de pagina op **Alleen ik** en zet je de routine uit bij **Routines** voordat je hem verwijdert.

## Wat een pagina wel en niet kan

Een pagina is een HTML-document met een blok JSON-gegevens, plus bij een site of game eigen bestanden. Dezelfde pagina dient voor de app, openbare links en pdf-export.

- **Geen verzoeken naar buiten.** Pagina’s kunnen geen scripts, stijlen, afbeeldingen of gegevens van andere sites laden. Een pagina uit één bestand moet zijn afbeeldingen en lettertypen insluiten; een site of game laadt ze uit zijn eigen bestanden. Alleen [pagina’s die invoer accepteren](#pages-that-take-input) kunnen iets versturen, en alleen naar hun eigen adres.
- **Geen Casama-acties.** Knoppen op een pagina kunnen Casama of de bot niet aanroepen. Ga terug naar de chat om te handelen op basis van wat je ziet.
- **Thema.** Pagina’s nemen je app-thema niet over. Bots krijgen de opdracht de lichte en donkere kleuren te gebruiken die Casama levert, zodat pagina’s de lichte of donkere modus van je systeem volgen.
- **Grootte.** De HTML mag maximaal 2 MB zijn en de gegevens maximaal 1 MB. De bestanden van een site of game mogen nog eens maximaal 25 MB zijn.
- **Versies.** Casama bewaart de laatste 20 versies van elke pagina.
- **Opslag.** Pagina’s tellen mee voor de opslag in de Bibliotheek van de werkruimte op Casama Cloud. Zie [Opslag](/guide/library#storage).

## Voor wie zelf host

Pagina’s worden geserveerd vanaf hun eigen adres, los van de app, zodat een pagina nooit je Casama-sessie kan raken. Zet `PAGES_URL` op het openbare adres en `PAGES_PORT` om ze vanuit het API-proces te serveren. De bestanden van een site of game staan in de objectopslag van de Bibliotheek; zie [De Bibliotheek voor wie zelf host](/guide/library#for-self-hosters). Pdf-export draait in een aparte container: zet het Compose-profiel `pdf` aan en stel `PDF_RENDERER_URL=http://pdf:3000` in. Zie [Pdf’s van pagina’s](/self-hosting/configuration#page-pdfs).

## Beperkingen

- Op een zelf gehoste server mislukt **Pdf exporteren** totdat de serverbeheerder het profiel `pdf` aanzet.
- De app stelt geen vervaldatum in op openbare links, herstelt geen oude versies en toont de antwoorden van een pagina niet. Vervaldatum en oude versies zijn beschikbaar via de API (`PATCH /v1/pages/{id}` met `expires_in_days`, en `POST /v1/pages/{id}/revert`); vraag de bot om de antwoorden.
- Sites kunnen geen code op een server draaien. Voor eigen domeinen, zie [Sites en domeinen](/guide/sites-and-domains).
- Als een site opnieuw wordt gepubliceerd, blijven de bestanden van oudere versies opgeslagen totdat de pagina wordt verwijderd.

## Gerelateerd

- [De Bibliotheek](/guide/library)
- [Chatten met een bot](/guide/chat)
- [Routines](/guide/routines)
- [Autonomie en goedkeuringen](/guide/autonomy)
- [API](/develop/api)
