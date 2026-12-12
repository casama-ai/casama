# Modellen, computers en credits van Casama Cloud

Draai je eigen Casama-server en laat Casama Cloud de modelaanroepen betalen, de computers van de bots hosten, of allebei. Je bots, chats, geheugen en bestanden blijven op je server.

Er zijn twee manieren om te beginnen:

- **[De manier met één schakelaar](#use-casama-cloud-models):** zet **Casama Cloud** aan onder **Instellingen → Modellen**. Geen sleutels om te kopiëren. De eerste helft van deze pagina.
- **[De manier met een handmatige sleutel](#the-manual-way-a-casama-link-key):** maak zelf een Casama Link-sleutel. Die heb je nodig voor cloudcomputers, en hij werkt ook voor modellen. De tweede helft.

Dit is de betaalde helft van Casama Link. De gratis helft, een adres dat je telefoon kan bereiken plus meldingen, staat op [Je server op je telefoon gebruiken](/self-hosting/remote-access). Zie het [overzicht van Casama Link](/guide/casama-link) voor hoe de twee samenwerken.

Wil je juist stoppen met het draaien van een server? Zie [Verhuizen naar Casama Cloud](/self-hosting/move-to-cloud).

## Modellen van Casama Cloud gebruiken

Met één schakelaar gebruiken je bots de modellen van Casama, betaald met een Casama Cloud-abonnement. Je kunt het op elk moment aan- of uitzetten.

1. Open **Instellingen → Modellen** en kies **Casama Cloud**. Alleen beheerders van de server zien de schakelaar. Anderen zien wie er betaalt.
2. Log in met je Casama-account. Als je al bent ingelogd voor je licentie, wordt dit overgeslagen.
3. Kies wie er betaalt. Kies een Casama Cloud-werkruimte die je bezit of beheert. Heb je er geen, kies dan **Aanmaken**.
4. Kies een abonnement, tenzij de werkruimte er al een heeft dat dit dekt. Of kies **Eerst proberen**.
5. Controleer het overzichtsscherm en kies dan **Casama Cloud aanzetten**.

Vanuit een terminal, voor een server zonder geopende app:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` logt met je account in bij Casama Cloud en geeft de server een eenmalige code, zodat je Cloud-login de server nooit bereikt. De CLI moet ook als beheerder bij de server zijn ingelogd. Zie [CLI](/develop/cli).

### Wie betaalt

De Casama Cloud-werkruimte die je kiest, betaalt, nooit je licentie. Een persoonlijke, proef- of zakelijke licentie heeft daar geen invloed op. Het abonnement, het inbegrepen gebruik en de daglimiet van de werkruimte worden gedeeld met alles wat die verder op Cloud gebruikt, en met elke server die de werkruimte betaalt. Er is geen aparte prijs voor zelf hosten. Gratis Cloud-abonnementen tellen niet mee: je hebt een betaald abonnement of gekochte credits nodig.

### Gratis gebruik om te proberen

**Eerst proberen** geeft ongeveer $0,50 aan gratis gebruik, één keer per Casama-account: enkele honderden berichten. Er is geen aankoop voor nodig. Als het op is, vraagt het scherm je een abonnement te kiezen.

### Wat er wordt gecontroleerd

Elke aanroep wordt op Casama Cloud gecontroleerd voordat die wordt uitgevoerd:

- **Abonnement.** De werkruimte heeft een betaald abonnement, gekochte credits of nog gratis gebruik over.
- **Plekken.** Op een zakelijke of proefserver worden de mensen die de server gebruiken geteld als plekken op Cloud. Boven de plekken van het abonnement wordt elke extra persoon gefactureerd tegen de prijs voor extra personen van Cloud. Het overzichtsscherm laat zien wat dat kost voordat je bevestigt.
- **Daglimiet.** Eén daglimiet wordt gedeeld door Cloud en elke server die de werkruimte betaalt, dus door het op twee plekken te gebruiken kun je niet meer uitgeven dan de limiet.
- **Credits** zijn genoeg voor de aanroep.

### Facturering

Aanroepen worden gefactureerd tegen de prijs die Casama Cloud rekent, eerst van het inbegrepen gebruik van de werkruimte, daarna van de credits. Dezelfde aanroepen staan op het scherm **Facturering** van de werkruimte onder de naam van je server, en op het scherm **Gebruik** van je server met het resterende inbegrepen gebruik en de uitgaven van vandaag tegenover de limiet.

### Wat het overzichtsscherm omzet

- **Chat en achtergrondwerk** schakelen over voor de bots die je kiest. Standaard zijn dat de bots zonder werkende sleutel. Elke bot toont wat die eerder gebruikte en wat die nu gebruikt, en waarschuwt je als het nieuwe model korter of minder zorgvuldig kan antwoorden. Probeer eerst één bot als je het niet zeker weet.
- **Zoeken in geheugen, afbeeldingen, voorlezen en dicteren** schakelen alleen over waar geen van je eigen sleutels de klus dekt. Geheugen is een extra keuze: het wordt op de achtergrond opnieuw geïndexeerd en zoeken blijft op woorden werken terwijl het bijwerkt.
- **Live spraak, telefoongesprekken en video** blijven je eigen sleutels gebruiken.

Casama kiest het model voor elke klus en dat kan veranderen zodra er betere komen. Aan jouw kant hoef je niets bij te werken.

### Leden op een zakelijke of proefserver

Beheerders kiezen wie Casama Cloud mag gebruiken (iedereen of gekozen mensen) en kunnen een daglimiet per persoon instellen. Mensen zien **Casama Cloud, betaald door** de naam van de werkruimte bij het model van een bot, en krijgen een bericht de eerste keer dat een van hun bots erdoor antwoordt.

### Eigen sleutel als terugval

Zet **Als Casama Cloud op is of niet bereikbaar is, mijn eigen sleutel gebruiken** aan om je bots met je eigen sleutel te laten antwoorden als Cloud dat niet kan. Elk zo'n antwoord zegt dat het van je eigen sleutel kwam. Het staat standaard uit en verschijnt alleen als je een werkende sleutel hebt. Een terugval in de andere richting (je eigen sleutel faalt, Cloud antwoordt) kun je instellen onder **Wanneer Casama Cloud niet kan antwoorden**.

### Uitzetten

Kies **Uitzetten** op hetzelfde scherm. Het toont elke bot en de sleutel waarnaar die teruggaat: de vorige sleutel als die nog werkt, anders de standaardsleutel van de werkruimte, anders **Sleutel nodig**. Bevestig, en de modellen van Casama Cloud stoppen meteen. Verder verandert er niets en je kunt het altijd weer aanzetten.

### Wanneer het stopt

Niets faalt stilzwijgend. Bots antwoorden één keer in gewone woorden en routines wachten en gaan vanzelf verder als de oorzaak is opgelost. De server controleert Casama Cloud elke 15 minuten terwijl die wacht.

| Wat er gebeurde | Wat mensen zien | Wat je moet doen |
| --- | --- | --- |
| Inbegrepen gebruik of credits op | “Het gebruik van Casama Cloud voor deze maand is op.” | **Opwaarderen**, of **Mijn eigen sleutel gebruiken** |
| Daglimiet bereikt | “De Casama Cloud-limiet van vandaag is op.” Er staat bij wanneer die wordt gereset | Wachten, of **Mijn eigen sleutel gebruiken** |
| Geen betaald abonnement | “Casama Cloud heeft een abonnement nodig op” de werkruimte | **Abonnementen bekijken** |
| Abonnement beëindigd | “Het Casama Cloud-abonnement op” de werkruimte “is afgelopen.” Je krijgt meldingen 3 dagen en 1 dag van tevoren | **Verlengen**, of **Mijn eigen sleutel gebruiken** |
| Abonnement dekt niet iedereen | “Het abonnement op” de werkruimte “dekt niet iedereen die hier Casama Cloud gebruikt.” | Beheerder: plekken toevoegen of het abonnement wijzigen |
| Iemand heeft de limiet bereikt | “Je hebt de Casama Cloud-limiet van vandaag op deze server bereikt.” | **Een beheerder vragen**, of wachten op de reset |
| Iemand mag het niet gebruiken | “Je beheerder heeft Casama Cloud niet voor je aangezet.” | **Een beheerder vragen** |
| Server losgekoppeld, of sleutel ingetrokken | “Casama Cloud is losgekoppeld van deze server.” | Beheerder: **Opnieuw koppelen** |
| Casama Cloud is niet bereikbaar | De server probeert het drie keer stilletjes en toont dan “Casama Cloud is nu niet bereikbaar. Bezig met opnieuw proberen.” | **Mijn eigen sleutel gebruiken**, of wachten |
| Serverlicentie verlopen | Het gebruikelijke licentiescherm | De licentie verlengen |

Met de terugval aan wordt elk van deze gevallen in plaats daarvan met je eigen sleutel beantwoord, en dat wordt één keer per dag gemeld. Voordat een limiet wordt bereikt, bij 80% van het inbegrepen gebruik of de daglimiet, krijg je één banner en een melding met **Opwaarderen** of **Mijn eigen sleutel gebruiken**.

Wat er naar Casama Cloud gaat: zie [Wat er naar huis gaat](/self-hosting/what-goes-home#casama-cloud-models).

## De handmatige manier: een Casama Link-sleutel

Gebruik een sleutel die je zelf maakt voor cloudcomputers, of voor modellen op een server zonder app om de schakelaar in om te zetten. De facturering is dezelfde als hierboven.

### 1. Maak een sleutel in Casama Cloud

Je moet eigenaar of beheerder van de cloudwerkruimte zijn.

1. Open in de Casama Cloud-app **Instellingen → Facturering**.
2. Open **Kosten per server, Casama Link-servers en sleutels**.
3. Kies onder **Casama Link** **Nieuwe Casama Link-sleutel**.
4. Voer een **Servernaam** in, zoals `home-server`, en kies **Aanmaken**.
5. Kopieer de sleutel. Die begint met `kcc_` en wordt maar één keer getoond.

Een sleutel uit de app kan zowel computers als modellen gebruiken. Via de API kun je kiezen wat een sleutel mag met `scopes` op `POST /v1/orgs/{id}/link/keys`:

| Scope           | Laat de server                                  | Verbruikt credits |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Computers maken en gebruiken op Casama Cloud         | Ja            |
| `models`        | Modellen aanroepen via Casama Cloud                 | Ja            |
| `remote_access` | Een `casama.link`-adres houden                     | Nee             |
| `push`          | Meldingen sturen naar de store-apps             | Nee             |

Een sleutel die door koppelen is gemaakt (`casama selfhost remote on`, of **Gebruiken op je telefoon** in de app) heeft alleen `remote_access` en `push`.

### 2. Stel je server in

Voeg beide waarden toe aan `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Voer dan `casama selfhost up` uit. De API en worker bieden nu een computerprovider genaamd `casama-cloud`.

::: tip Eén sleutel per server
Een server heeft één `CASAMA_CLOUD_KEY`. Om cloudcomputers of credits en toegang op afstand samen te gebruiken, maak je de sleutel via de API met alle vier de scopes, zet je die in `.env` en voer je `casama selfhost remote on` uit, dat een sleutel behoudt die al een adres kan bevatten. Opnieuw koppelen vervangt de sleutel door een sleutel die geen credits kan uitgeven.
:::

### 3. Gebruik cloudcomputers

Maak via de API een computer met de provider `casama-cloud`:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

De computer draait op Casama Cloud en bots gebruiken die zoals elke andere computer: shell, bestanden, browser, slapen en wakker worden. Heeft de server geen `CASAMA_CLOUD_KEY`, dan mislukt het verzoek met `link_cloud_off`. Mist de sleutel de scope `computers`, dan weigert Casama Cloud met `computers_unavailable`. Zie [API](/develop/api) en [Computers](/guide/computers).

### 4. Gebruik de sleutel voor modellen

Met de sleutel in `.env` leest de server die als dat nodig is. Heb je de manier met één schakelaar gebruikt, sla dan deze stap over: de server heeft al een sleutel. Wil je de sleutel als gewone modelsleutel gebruiken, voeg dan een OpenRouter-modelsleutel toe die naar Casama Cloud wijst, met de Casama Link-sleutel als API-sleutel:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Kies dan die sleutel en een model in de instellingen van een bot. Casama Cloud geeft de aanroepen door aan de eigen modelprovider (standaard OpenRouter) en factureert de kosten die die provider meldt. Eén aanroep kan om maximaal 32.768 uitvoertokens vragen (meer wordt daartoe afgekapt) en heeft genoeg credits nodig voor de prompt en die uitvoer. Een gestreamde aanroep die je vroeg stopt, wordt gefactureerd voor de prompt en wat eruit kwam, redenering inbegrepen.

### Facturering voor computers en sleutels

| Wat                | Hoe het wordt gefactureerd                                              |
| ------------------- | ------------------------------------------------------------ |
| Cloudcomputertijd | Per uur, vanaf aanmaken of wakker worden tot slapen of verwijderen          |
| Modelaanroepen         | De door de provider gemelde kosten, met de opslag van Casama Cloud     |

Het gebruik verschijnt op het scherm **Facturering** van de cloudwerkruimte met de naam van je server en wordt afgetrokken van de credits. Als de credits op zijn, worden nieuwe computers, wake-ups, opdrachten en modelaanroepen geweigerd met `out_of_credits` totdat er credits worden toegevoegd. Modelaanroepen stoppen ook voor de dag als de werkruimte de daglimiet voor modelcredits bereikt. Zie [Gebruik, budgetten en abonnementen](/guide/usage).

Cloudcomputers volgen het abonnement van de cloudwerkruimte, samen geteld met de eigen gehoste computers: hoeveel computers de werkruimte kan hebben en tegelijk kan draaien (`plan_limit`), de computeruren voor de maand (`computer_hours_exceeded`) en de computergrootte (een grotere gevraagde grootte wordt afgekapt tot die van het abonnement). Als de werkruimte geen credits of computeruren meer heeft, zet Casama Cloud de draaiende computers zelf in slaapstand en herstelt de volgende wake-up ze uit die slaap.

### Een sleutel intrekken

1. Open in Casama Cloud **Instellingen → Facturering** en dan **Kosten per server, Casama Link-servers en sleutels**.
2. Kies onder **Casama Link** het verwijdericoon naast de server.
3. Bevestig **Intrekken**.

Die server stopt meteen met het gebruiken van cloudcomputers en credits. Hield de sleutel ook een adres vast, dan wordt dat adres ook verwijderd.

### Limieten

- Liveweergave en terminals voor cloudcomputers zijn niet beschikbaar via Casama Link. Bots kunnen de computer wel gebruiken.
- De app heeft geen optie om de provider `casama-cloud` te kiezen bij het maken van een computer. Gebruik de API.
- Een cloudcomputer hoort bij de cloudwerkruimte die hem als eerste heeft gemaakt. Andere cloudwerkruimtes kunnen hem niet gebruiken.

## Gerelateerd

- [Verhuizen naar Casama Cloud](/self-hosting/move-to-cloud)
- [Wat er naar huis gaat](/self-hosting/what-goes-home)
- [Overzicht van Casama Link](/guide/casama-link)
- [Je server op je telefoon gebruiken](/self-hosting/remote-access)
- [Computerproviders](/self-hosting/computers#casama-link-computers)
- [Configuratie](/self-hosting/configuration#casama-link)
- [Gebruik, budgetten en abonnementen](/guide/usage)
- [CLI](/develop/cli)
