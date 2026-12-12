# Sites en domeinen

Een site die een bot voor je bouwt, kan op het web staan op een adres dat je aan iemand kunt noemen: een naam op het sitesdomein van Casama met één tik, of je eigen domein. Bezoekers openen hem zoals elke website, via HTTPS en zonder in te loggen.

Een site is een van je [pagina’s](/guide/pages): dezelfde pagina in je [Bibliotheek](/guide/library), met dezelfde versies en wijzigingen. Door hem op het web te zetten, wordt de pagina openbaar.

## Een site op het web zetten

<ReelEmbed id="e1" />

1. Vraag een bot om een site, bijvoorbeeld “Maak een site van drie pagina’s voor mijn bakkerij met een contactformulier.”
2. Open de site in de **Bibliotheek** en tik op **Publiceren op het web**.
3. Kies de adresnaam. Het volledige adres verschijnt terwijl je typt en Casama controleert of het vrij is.
4. Tik op **Publiceren**.

Het adres is `https://<name>.<sites domain>`, bijvoorbeeld `https://crumb-bakery.<sites domain>`. Het werkt meteen. Zodra de site op het web staat, toont het scherm van de site het adres met **Kopiëren** en **Openen**, en:

- **Laat zoekmachines het vinden**: eerst uit. Zolang het uit staat, wordt zoekmachines gevraagd de site niet te vermelden. In het Gratis-abonnement blijft het uit.
- **Je eigen domein gebruiken**: zet de site op een domein dat je werkruimte heeft, waar de server dat aanbiedt.
- **Publicatie ongedaan maken**: haalt de site van het web. De pagina wordt privé en het adres blijft van jou, dus als je opnieuw publiceert, staat hij weer op hetzelfde adres.

Een bot kan ook een van zijn eigen pagina’s op het web zetten met `sites.publish`. Hij vraagt het je altijd eerst, omdat de pagina openbaar wordt.

### Adresnamen

- 3 tot 40 tekens: letters a tot z, cijfers en streepjes, niet beginnend of eindigend met een streepje.
- Sommige namen zijn gereserveerd voor Casama (zoals `www`, `mail`, `api`, `admin`, `login`, `support`), en namen die lijken op de inlogpagina van een ander bedrijf (een bank, een betaalbedrijf, een grote e-mail- of socialemediasite) kunnen niet worden gebruikt.
- Je kunt het adres van een site één keer per dag wijzigen. De oude naam blijft 90 dagen bewaard, zodat oude links nooit de site van iemand anders tonen. Je werkruimte kan hem eerder terugnemen.

### Wat een site serveert

- De pagina is de startpagina, op `/`. De andere bestanden van de site staan op hun eigen paden: `/about.html`, `/img/logo.png`. Een link naar `/about` opent `about.html` (of `about/index.html`).
- Een `404.html` in de bestanden van de site wordt getoond voor adressen die niet bestaan.
- `robots.txt` en `sitemap.xml` worden voor je gemaakt, tenzij de site er zelf een heeft. Zolang zoekmachines niet zijn toegestaan, vraagt `robots.txt` ze weg te blijven.
- Formulieren werken op elke pagina van een site die invoer accepteert. Antwoorden gaan naar Casama, nooit naar een andere server. Zie [Pagina’s die invoer accepteren](/guide/pages#pages-that-take-input).
- Een site laadt alleen zijn eigen bestanden. Scripts, stijlen, lettertypen en afbeeldingen van andere sites worden niet geladen; gewone links naar andere sites werken wel.
- Pagina’s worden binnen een minuut na een wijziging bijgewerkt voor bezoekers.

### Een bot om een goede site vragen

Bots krijgen te horen hoe ze een site voor het web bouwen: één `index.html`, relatieve links, een titel en beschrijving op elke pagina, een `favicon.ico` en een eigen `404.html` als je er een wilt. Om eigendom te bewijzen bij Google Search Console, vraag je de bot de metatag of het bestand toe te voegen dat Google je geeft.

### De badge en meldingen

Elke site op een Casama-adres toont in een hoek een kleine link **Gemaakt met Casama · Melden**. Bezoekers gebruiken **Melden** om Casama te vertellen over phishing, malware of iets illegaals. Als drie verschillende mensen een site melden, gaat hij op elk adres tegelijk offline totdat iemand het nakijkt. De eigen pagina van het sitesdomein neemt meldingen ook per adres aan.

## Je eigen domein gebruiken

Een site kan ook openen op een domein van je werkruimte, zoals `www.crumbbakery.com`. Beheerders van de werkruimte koppelen domeinen bij **Instellingen** → **Domeinen**, of vanaf het scherm van een site met **Je eigen domein gebruiken**.

1. Tik op **Een domein koppelen dat je bezit** en typ het domein: `crumbbakery.com`, `www.crumbbakery.com` of een subdomein zoals `shop.crumbbakery.com`. Kies de site die hij moet tonen.
2. Casama toont de DNS-records die je moet toevoegen, elk met **Kopiëren**. Voeg ze toe waar de DNS van je domein wordt beheerd (vaak het bedrijf waar je het hebt gekocht). Als Casama dat bedrijf kent, zijn de stappen daarvoor geschreven.
3. Casama controleert zelf: het eerste uur elke minuut, daarna elk uur. **Opnieuw controleren** kijkt nu. Naast elk record zie je of Casama het al kan vinden.
4. Zodra de records zijn gevonden, krijgt het domein zijn certificaat (meestal een paar minuten) en toont dan **Live**. Bezoekers van het Casama-adres van de site worden vanaf dan naar je domein gestuurd.

### `www` en het kale domein

Als je `crumbbakery.com` of `www.crumbbakery.com` typt, worden beide gekoppeld. `www` werkt altijd: het is één CNAME-record. Of `crumbbakery.com` zelf de site kan openen, hangt af van je DNS-bedrijf:

| Je DNS | Wat je toevoegt voor `crumbbakery.com` |
|---|---|
| Cloudflare | Een CNAME op de root (Cloudflare maakt hem plat), ingesteld op **Alleen DNS**, plus het TXT-record |
| Al het andere | Zet bij je registrar **doorsturen** aan van `crumbbakery.com` naar `https://www.crumbbakery.com` |

Het scherm van het domein zegt welke van toepassing is. Eén host is de **primaire**; elke andere host van de site stuurt bezoekers daarheen. **Primair maken** wijzigt dat.

### Gekoppeld houden

- De records blijven op hun plek zolang het domein je site toont. Casama controleert één keer per dag of ze er nog zijn. Als ze 7 dagen achter elkaar ontbreken, wordt het domein **ontkoppeld** en krijg je een e-mail. Zet ze terug en tik op **Opnieuw controleren**.
- Na 7 dagen wordt het opgegeven op records die nooit worden gevonden, en na 72 uur op een certificaat dat nooit komt; het domein toont **Vraagt aandacht** en waarom. **Opnieuw controleren** begint opnieuw.
- Een domein hoort bij één werkruimte tegelijk. Als een andere werkruimte het is gaan koppelen maar de records nooit heeft toegevoegd, kun je het na een uur overnemen. Als een andere werkruimte het heeft bewezen, toont Casama een TXT-record dat je moet toevoegen om te bewijzen dat het van jou is, en verplaatst het dan.
- **Ontkoppelen** verwijdert een gekoppeld domein uit Casama. Verwijder de records ook bij je DNS-bedrijf.

Een bot kan een van zijn eigen sites laten wijzen naar een domein dat de werkruimte al heeft, met `domains.connect`. Hij vraagt het altijd eerst. Bots kunnen geen domeinen koppelen, kopen of verplaatsen.

## Een domein kopen

Op Casama Cloud kunnen beheerders van de werkruimte met een betaald abonnement een domein voor een site kopen zonder aan DNS te komen.

1. Tik bij **Instellingen** → **Domeinen** op **Een domein zoeken** en typ een naam of een paar woorden. Casama toont namen op elke extensie die het verkoopt (.com .net .org .co .io .app .dev .xyz .me .info), met de prijs voor het eerste jaar en de prijs waartegen het wordt verlengd. Namen die bezet of premium zijn, staan grijs.
2. Tik op **Kopen**. De eerste keer vul je de gegevens van de houder in: de persoon of het bedrijf op wiens naam het domein wordt geregistreerd. Het e-mailadres begint als dat van je account. Vink aan dat je de [domeinvoorwaarden](/guide/domain-terms) accepteert.
3. Betaal in de browser. Met **Automatisch verlengen** aan bewaart de betaling ook je betaalmethode voor verlengingen, en latere aankopen worden daarmee afgeschreven zonder stap in de browser.
4. Casama registreert het domein, stelt de DNS ervan in en laat het wijzen naar de site die je hebt gekozen. Het staat binnen een paar minuten live, zonder dat je iets hoeft toe te voegen.

Goed om te weten:

- **Prijzen zijn exclusief belasting**; de betaalprovider voegt belasting toe waar die van toepassing is. De verlengingsprijs wordt berekend op basis van de kosten van de registrar op die dag en staat op het scherm van het domein en in de melding een maand van tevoren.
- **Verkoop is definitief zodra een domein is geregistreerd.** Als een betaald domein niet kan worden geregistreerd (iemand anders was eerder, de prijs is gestegen of de registrar weigerde het), betaalt Casama je zelf het volledige bedrag terug en laat het je weten.
- **Bevestig het e-mailadres van de houder.** Binnen 15 dagen stuurt de registrar een e-mail naar het adres van de houder; open die en bevestig. Domeinregels vereisen dit en het domein werkt niet meer totdat het is gedaan. Het scherm van het domein toont de stap totdat dat zo is.
- Een domein wordt telkens voor één jaar geregistreerd en wordt elk jaar verlengd. Registratiegegevens zijn privé: de registrar verbergt ze gratis in openbare opzoekingen.
- Een werkruimte kan in de eerste 30 dagen 3 domeinen kopen en daarna 10 per maand. De eerste aankoop van een gloednieuwe werkruimte wordt door Casama gecontroleerd voordat hij wordt geregistreerd, wat een paar uur kan duren.
- Kopen en verlengen zijn te zien op het web, in de desktop-app en in de apps voor iPhone, iPad en Mac in de Amerikaanse App Store. In de Android-app en in de App Store-apps elders kun je je domeinen bekijken, koppelen en beheren en automatisch verlengen uitzetten; koop of verleng ze via Casama op het web of in de desktop-app.

Bots kunnen namen en prijzen opzoeken met `domains.search` en hun antwoord linkt naar **Een domein zoeken**. Alleen een persoon kan een domein kopen.

## Een gekocht domein behouden

Alles over een gekocht domein staat op zijn scherm bij **Instellingen** → **Domeinen**.

### Verlengen

- **Automatisch verlengen** (standaard aan) schrijft ongeveer twee weken voordat het domein verloopt af van de betaalmethode die bij de aankoop is bewaard, tegen de verlengingsprijs van die dag. Als de afschrijving mislukt, laat Casama het je weten en probeert het opnieuw 10, 7 en 3 dagen ervoor.
- Je krijgt een melding en een e-mail een maand van tevoren (met de prijs en of er wordt afgeschreven), een week van tevoren en de dag ervoor. Dit zijn verplichte berichten over iets wat je bezit, dus ze komen aan, ook als andere e-mails uit staan.
- **Nu verlengen** verlengt op elk moment voor een jaar, in de browser. Vroeg verlengen kost nooit dagen: het jaar wordt bij de huidige vervaldatum opgeteld.
- Met **Automatisch verlengen** uit krijg je nog steeds elke melding en wordt er niets afgeschreven.

### Als het verloopt

- Op de vervaldatum werkt het domein niet meer, en de site erop ook niet.
- Gedurende 25 dagen daarna kan het nog tegen de normale prijs worden verlengd met **Nu verlengen**. Je krijgt een herinnering 3 dagen en 20 dagen erna.
- Daarna neemt de registrar het terug. Mogelijk is het nog een tijdje te herstellen, tegen herstelkosten, door de support te mailen; dat is niet gegarandeerd.

### DNS-records

**DNS-records** toont de records van het domein, live gelezen bij de registrar. Voeg A-, AAAA-, CNAME-, MX-, TXT- en SRV-records toe, wijzig of verwijder ze: voor e-mail bij een andere provider (MX, SPF, DKIM, DMARC), een subdomein dat ergens anders heen wijst, of een record om de site te verifiëren. De records die je Casama-site gebruikt, zijn gemarkeerd en vergrendeld; ze verdwijnen pas als je de site ontkoppelt.

Een andere site tonen op een subdomein (`shop.bakery.com`) vraagt geen records: koppel hem en Casama voegt zelf zijn record toe.

### Contactgegevens en het e-mailadres van de houder

**Contactgegevens** wijzigt de gegevens van de houder voor elk domein dat de werkruimte heeft gekocht. Een gewijzigd e-mailadres moet opnieuw worden bevestigd: de registrar stuurt een e-mail naar het nieuwe adres. Totdat het e-mailadres van de houder is bevestigd, toont het scherm van het domein de stap, met **Opnieuw versturen**, en herinnert Casama je er 3, 7 en 12 dagen na de aankoop aan.

### Een domein verhuizen naar een andere registrar

1. Tik op het scherm van het domein op **Verhuizen naar een andere registrar**. Een nieuw domein kan de eerste 60 dagen na aankoop niet verhuizen (een domeinregel); het scherm geeft de datum.
2. De eigenaar van de werkruimte typt de naam van het domein ter bevestiging. Mogelijk word je gevraagd opnieuw in te loggen.
3. Casama ontgrendelt het domein en toont één keer de overdrachtscode. Geef die aan de nieuwe registrar. De eigenaar krijgt een e-mail dat er een code is uitgegeven en beheerders een melding.
4. **Opnieuw vergrendelen** vergrendelt het weer als je van gedachten verandert; Casama vergrendelt het na 14 dagen opnieuw als er geen overdracht is gestart.

Als de verhuizing klaar is, toont het domein als gekoppeld: de site blijft online zolang de DNS van het domein bij de nieuwe registrar nog hiernaartoe wijst.

### Een werkruimte met gekochte domeinen verwijderen

De domeinen blijven op naam van hun houder geregistreerd totdat ze verlopen, maar ze worden niet meer verlengd en hun sites gaan offline. De houder krijgt hierover één e-mail en kan de support om de overdrachtscode vragen om ze te verhuizen.

## Beperkingen

| | Gratis | Plus | Pro | Max |
|---|---|---|---|---|
| Live sites | 1 | 3 | 10 | 50 |
| Domeinen (gekoppeld of gekocht) | 0 | 1 | 5 | 20 |
| Zoekmachines mogen een site vermelden | Nee | Ja | Ja | Ja |

Als je aan de limiet zit, haal je een site van het web voordat je een andere publiceert, of upgrade je. Zelf gehoste servers hebben geen limieten.

Als je abonnement verandert en je werkruimte meer domeinen heeft dan het omvat, verandert er 14 dagen niets; je hoort het op de eerste en de tiende dag. Daarna worden de nieuwste domeinen boven de limiet **gepauzeerd**: bezoekers worden naar het eigen Casama-adres van de site gestuurd, dat blijft werken. Er wordt niets verwijderd en upgraden brengt ze binnen het uur terug.

Een site stopt meteen met serveren als zijn pagina privé wordt gemaakt, uit de Bibliotheek wordt verwijderd, na meldingen wordt offline gehaald of als zijn werkruimte wordt opgeschort. Een verwijdering ongedaan maken brengt hem terug.

## Wie kan publiceren

Iedereen die de pagina kan wijzigen: de persoon voor wie hij is gemaakt en de mensen die de bot beheren. Op Casama Cloud moet je je e-mailadres hebben bevestigd.

## Zelf gehoste servers

Siteadressen staan uit totdat de server een sitesdomein heeft, en gekoppelde domeinen hebben een server nodig die er certificaten voor maakt. Zie [Configuratie](/self-hosting/configuration#sites-and-domains). Op een zelf gehoste server is het TXT-record altijd vereist.
