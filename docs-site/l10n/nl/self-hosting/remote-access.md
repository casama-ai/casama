# Je server op je telefoon gebruiken (Casama Link)

Een Casama-server op je eigen Mac of pc antwoordt normaal gesproken alleen op die computer. Casama Link geeft hem een `https://`-adres dat je telefoon overal kan bereiken, zonder domein, zonder routerinstellingen en zonder open poorten. Je logt op de telefoon in door een code te scannen, en meldingen bereiken de Casama-apps uit de App Store en Google Play.

Deze pagina brengt je van een server op je computer naar je telefoon die erop is ingelogd, en legt dan uit wat waar naartoe gaat, wat het kost en hoe je het uitzet. Casama Link kan een zelf gehoste server ook de computers en modelcredits van Casama Cloud geven; dat deel wordt gefactureerd en heeft een eigen pagina: [Cloudcomputers en credits](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Voordat je begint

Je hebt nodig:

- **Een server op deze computer**, gestart door de installatie **Uitvoeren op deze Mac** van de desktop-app of geïnstalleerd met `--local`. Zie [Installeren op je computer](/self-hosting/desktop) en [Installeren op een server](/self-hosting/server).
- **Je account op die server.** Toegang op afstand weigert aan te gaan zolang niemand zich heeft aangemeld, omdat het aanmelden sluit en het eerste account anders zou toebehoren aan wie het adres als eerste vindt.
- **Een gratis Casama Cloud-account** waarin je eigenaar of beheerder van een werkruimte bent. Je kunt er een maken terwijl je de koppeling goedkeurt: zie [Aanmelden](/guide/getting-an-invite).
- **Uitgaande poort 7844, TCP en UDP.** De container `connector` belt daarop naar Cloudflare. De meeste thuisnetwerken staan dat toe. Sommige bedrijfsnetwerken en VPN's niet.
- **Een Casama Cloud die adressen uitgeeft.** De CLI en de app gebruiken `https://api.casama.ai`. Als die cloud geen adressen uitgeeft, stopt het koppelen met “Deze Casama Cloud geeft geen adressen uit.”

Een server die al een eigen `https://`-domein heeft, heeft geen adres nodig. Hij kan nog steeds [alleen voor meldingen koppelen](#link-without-an-address).

## Instellen

### 1. Zet toegang op afstand aan

**In de desktop-app**, op de computer waarop de server draait:

1. Open **Instellingen** en daarna **Casama Link** (onder Koppelingen). De rij is alleen zichtbaar voor de eigenaar van de instantie van de server.
2. Kies **Gebruiken op je telefoon**.
3. Je browser opent de pagina **Een server koppelen** van Casama Cloud. Log in als daarom wordt gevraagd, controleer of dezelfde code wordt getoond als in de app, kies de werkruimte en kies **Koppelen**.
4. De app doorloopt **Deze server koppelen**, **Een adres ophalen**, **De server herstarten** en **Verbinden**. De herstart duurt ongeveer een minuut.
5. Als het klaar is, toont de app een QR-code voor je telefoon.

De knop **Gebruiken op je telefoon** verschijnt alleen als de app is verbonden met de server die hij zelf heeft geïnstalleerd. Voor een server die je op een andere manier hebt geïnstalleerd, toont het scherm het onderstaande commando.

**In een terminal**, vanuit de installatiemap van de server:

```sh
casama selfhost remote on
```

Het toont een code en een link, en opent de link in een browser. Keur de code daar goed (hij werkt 15 minuten). Het commando haalt dan het adres op, herstart de stack ermee, wacht tot drie minuten op de connector en toont het adres.

| Optie            | Wat het doet                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Hoe je deze server in Casama Cloud noemt. Standaard: de naam van de machine.              |
| `--invites`       | Laat mensen die je per e-mail uitnodigt een account maken. Zie [Wie zich kan aanmelden](#who-can-sign-up). |
| `--no-invites`    | Sluit het aanmelden weer.                                                               |
| `--relink`        | Opnieuw koppelen, ook als de server een sleutel heeft, bijvoorbeeld nadat die is ingetrokken.         |
| `--no-browser`    | Toon alleen de link. Handig via SSH.                                               |
| `--cloud <url>`   | Gebruik een andere Casama Cloud (standaard `CASAMA_CLOUD_URL`, daarna `https://api.casama.ai`). |
| `-v`, `--verbose` | Toon de uitvoer van het installatieprogramma terwijl de server herstart.                              |

Controleer het op elk moment:

```sh
casama selfhost remote status
```

Het zegt of het adres van buitenaf antwoordt en, als dat niet zo is, waar het vastloopt: bij het record van Casama Cloud, de connector of het adres zelf.

### 2. Zet inloggen in twee stappen aan

Het adres is vanaf het hele internet bereikbaar. Zet inloggen in twee stappen aan voor je account onder **Instellingen → Inloggen in twee stappen**, zodat een geraden wachtwoord niet genoeg is. Het scherm van Casama Link herinnert je eraan totdat je het doet.

### 3. Log in op je telefoon

1. Installeer Casama uit de App Store of Google Play.
2. Scan de code:
   - met de camera van de telefoon en open dan de link, of
   - kies op het inlogscherm van de app **Scan een code vanaf je computer**.
3. De app vraagt **Inloggen bij** het adres van je server. Kies **Inloggen**.

De code bevat het adres van de server en een eenmalige inlogcode. Hij werkt één keer, vijf minuten lang, en een nieuwe code tonen maakt de oude ongeldig. Iedereen die hem scant is als jou ingelogd, dus deel er geen foto van. Elke keer dat een code wordt gebruikt, krijgt je account een melding “Nieuwe aanmelding”. Als je account inloggen in twee stappen heeft, vraagt de telefoon nog steeds om de tweede stap.

Om een code opnieuw te tonen:

- in de app: **Instellingen → Inloggen op een ander apparaat**, of **Inlogcode tonen** op het scherm van Casama Link, of
- in een terminal waarin de CLI is ingelogd: `casama pair`.

Beide werken op elke Casama-server, Casama Cloud inbegrepen. Je kunt het adres ook met de hand intypen: kies op het inlogscherm van de telefoon **Meer opties** en dan **Server**.

### 4. Houd de computer wakker

Telefoons bereiken de server alleen als de computer aan staat, wakker is en online is. Zet op een Mac **Houd deze Mac wakker terwijl hij is aangesloten** aan op het scherm van Casama Link. Het houdt de Mac wakker zolang Casama open is en de oplader is aangesloten. Wijzig op andere systemen de eigen energie-instellingen van de computer.

## Hoe het werkt

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Koppelen.** Je server vraagt Casama Cloud om een code. De eigenaar of een beheerder van een werkruimte keurt hem goed en de server haalt eenmalig een sleutel (`kcc_…`) op. Die sleutel kan een adres vasthouden en meldingen versturen. Hij kan de credits van de werkruimte niet uitgeven.
2. **Het adres.** Casama Cloud maakt een Cloudflare-tunnel voor je server en twee namen op `casama.link`: `https://<12 random characters>.casama.link` voor de app, en dezelfde naam met `-p` erbij voor de [Pagina’s](/guide/pages) van bots, die op hun eigen oorsprong blijven.
3. **De connector.** De container `connector` (`cloudflared` van Cloudflare, vastgezet) houdt de tunnel open. Hij belt alleen naar buiten, en er wordt niets op je computer op het netwerk gepubliceerd. De API haalt het geheim van de tunnel op bij Casama Cloud en geeft het via een privé Docker-volume aan de connector.
4. **Het verkeer van je telefoon** gaat naar de edge van Cloudflare en door de tunnel naar je computer. Het loopt nooit via de servers van Casama.
5. **Tussentijdse berichten.** Elk uur laat de server Casama Cloud weten dat hij er is. Als de tunnel van Cloudflare opnieuw is gemaakt, haalt de server het nieuwe geheim op. Als de connector vijf minuten losgekoppeld blijft, vraagt de server de tunnel opnieuw aan. Het contact met Casama Cloud verliezen haalt nooit een werkend adres neer: het opgeslagen geheim houdt de connector draaiende.
6. **De app op de eigen computer van de server** blijft het lokale adres gebruiken (`CASAMA_LOCAL_URL`, bijvoorbeeld `http://localhost:8080`). Hij blijft ingelogd en werkt zonder internet. Alleen andere apparaten gebruiken het openbare adres.

### Wie wat kan zien

| Onderdeel                     | Wie het kan zien                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Je chats, bestanden en API-aanroepen | Je server, en Cloudflare onderweg: TLS eindigt bij de edge van Cloudflare, zoals bij elke site achter de proxy van Cloudflare, en de tunnel naar je computer is opnieuw versleuteld. De servers van Casama dragen of bewaren het nooit. |
| Inlogcodes            | Alleen je server. De code staat in het deel van de link na `#`, dat browsers niet naar `casama.ai` sturen, en de telefoon wisselt hem in bij je server. Casama Cloud kan niet bij je server inloggen. |
| Meldingen            | Casama Cloud geeft ze met hun tekst door aan Firebase en Apple, tenzij **Privémeldingen** aan staat. Het slaat de tekst en de apparaattokens niet op. |
| Livevideo van onderweg     | Het relay geeft video door die het niet kan lezen: WebRTC versleutelt die tussen de computer van de bot en je telefoon. |
| Het record van je server     | Casama Cloud bewaart de werkruimte waaraan de server is gekoppeld, de naam en id ervan, het adres, het platform en de versie die hij meldt, en wanneer hij voor het laatst contact maakte. |

Wat Casama Cloud kan: het beheert de tunnels en de `casama.link`-namen in zijn eigen Cloudflare-account, dus het kan een adres offline halen of ergens anders naartoe laten wijzen. Het kan niet lezen wat er door de tunnel gaat. Als je helemaal geen derde partij in het pad wilt, geef de server dan je eigen domein of gebruik in plaats daarvan een privénetwerk zoals een VPN.

## Wie zich kan aanmelden

Toegang op afstand aanzetten zet `DISABLE_SIGNUP=true`, omdat iedereen die het adres te weten komt het inlogscherm kan bereiken. Mensen die al een account hebben loggen in zoals voorheen; de app zegt tegen iedereen anders “Deze server neemt geen nieuwe accounts aan.”

Om meer mensen toe te laten zet je **Uitgenodigde mensen laten aanmelden** aan op het scherm van Casama Link (of voer je `casama selfhost remote on --invites` uit). Alleen een e-mailadres met een openstaande uitnodiging voor een werkruimte op je server kan dan een account maken. De aanmeldhook van de server controleert dit voordat het account wordt gemaakt en weigert de aanmelding als de controle niet kan draaien. De server herstart om deze instelling te wijzigen.

## Meldingen

De apps uit de App Store en Google Play accepteren alleen meldingen die zijn verstuurd met de eigen Firebase-sleutel van Casama, en belsignalen op iPhone alleen met de eigen Apple-sleutel van Casama. Een gekoppelde server zonder eigen Firebase-sleutel (`FCM_SERVICE_ACCOUNT`) geeft zijn meldingen en belsignalen dus door aan Casama Cloud, dat ze verder verstuurt.

**Privémeldingen** (op het scherm van Casama Link, alleen voor de eigenaar van de instantie) houdt de tekst op je server. De telefoon toont dan “Nieuwe activiteit”, belsignalen tonen “Casama” in plaats van de naam van de bot, en de app laadt de rest van je server wanneer je hem opent. De schakelaar werkt binnen enkele seconden, zonder herstart.

De voortgang van een bot op het toegangsscherm (een Live-activiteit op iPhone, of de live melding van Android) loopt op dezelfde manier, zodat hij bijblijft terwijl de app gesloten is. Met Privémeldingen aan krijgt Casama Cloud alleen te horen of de bot bezig is, jou nodig heeft of klaar is: de telefoon toont dat in zijn eigen woorden, zonder de naam of stap van de bot. Een server die helemaal niet kan pushen, werkt het toegangsscherm nog steeds bij terwijl de app open is.

Zonder koppeling vult een zelf gehoste server nog steeds de Inbox in de app; hij kan alleen niet pushen naar de store-apps.

## Liveweergave buiten de computer

De liveweergave van het bureaublad van een bot is video via een relay. Het eigen relay van je server luistert alleen op je computer, dus:

| Waar je kijkt                           | Wat je krijgt                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Op de computer waarop de server draait       | Livevideo, zoals altijd. Geen internet nodig.                         |
| Overal elders, Casama Cloud-abonnement Plus en hoger | Livevideo via het relay van Casama Cloud, en je kunt het overnemen. |
| Overal elders, Gratis-abonnement                   | Het scherm als screenshot ongeveer één keer per seconde.                    |

“Overal elders” omvat een telefoon op hetzelfde wifi-netwerk: die bereikt de server ook via het openbare adres. Het abonnement is dat van de Casama Cloud-werkruimte waaraan de server is gekoppeld. Het scherm van Casama Link (**Liveweergave buitenshuis**) en `casama selfhost remote status` zeggen welke geldt.

Hoe het relay wordt bereikt: je telefoon maakt er rechtstreeks verbinding mee. De computer van een bot heeft geen route naar het internet behalve de egress-proxy, dus met toegang op afstand aan stuurt de container `turn` één extra poort (3479, nooit gepubliceerd) door naar dat relay en nergens anders heen. Het relay accepteert alleen kortlevende inloggegevens die je server van Casama Cloud krijgt. Ze gelden maximaal 12 uur, en een server kan er hooguit 24 keer per dag om vragen.

## Wanneer de telefoon de server niet kan bereiken

Als de server niet meer antwoordt terwijl de app open is, zegt een balk boven de app **Kan je Casama-server niet bereiken**, of **Je server is offline** als Cloudflare antwoordde maar je computer niet (de computer slaapt, staat uit of heeft geen internet). De app controleert het elke 10 seconden opnieuw en wanneer je hem weer naar voren haalt, en laadt zichzelf opnieuw zodra de server antwoordt. **Opnieuw proberen** controleert direct.

## Servers per abonnement

Een Casama Cloud-werkruimte kan zoveel servers tegelijk koppelen:

| Abonnement | Servers | Livevideo buiten de computer |
| ---- | ------- | --------------------------------- |
| Gratis | 1       | Nee (screenshots)                  |
| Plus | 1       | Ja                               |
| Pro  | 3       | Ja                               |
| Max  | 10      | Ja                               |

Het adres, inloggen met een QR-code en meldingen zijn gratis bij elk abonnement. Zie [Gebruik, budgetten en abonnementen](/guide/usage).

## Limieten

- Uploads via het adres zijn beperkt tot 100 MB per stuk, en een antwoord moet binnen 100 seconden beginnen. Dit zijn de limieten van Cloudflare.
- Het adres is willekeurig, maar het is geen geheim. Behandel de server als openbaar: een goed wachtwoord en inloggen in twee stappen.
- Meldingen via Casama Cloud zijn beperkt tot 2.000 apparaten per uur per server.
- Van een server die 14 dagen geen contact heeft gemaakt kan de tunnel worden weggezet. Het adres blijft, en de tunnel komt binnen een minuut nadat de server weer start terug.
- Een adres dat je hebt uitgezet, of een server die is verwijderd, houdt zijn naam 90 dagen gereserveerd.
- Adressen die voor phishing of malware worden gebruikt, worden offline gehaald. Meld er een op [casama.link](https://casama.link/#report) of bij `security@casama.ai`.

## Zet het uit

In de app: **Instellingen → Casama Link → Uitzetten**. In een terminal:

```sh
casama selfhost remote off
```

Het adres antwoordt niet meer, de connector stopt en de server antwoordt weer alleen op deze computer. Elke instelling die toegang op afstand heeft gewijzigd, gaat terug naar wat hij was, aanmelden inbegrepen. De server blijft gekoppeld: weer aanzetten geeft hem hetzelfde adres.

Om helemaal los te koppelen verwijder je de server in je Casama Cloud-werkruimte: **Instellingen → Facturatie**, open **Kosten per server, Casama Link-servers en sleutels**, zoek hem onder **Gekoppelde servers** en kies **Verwijderen**. Dat maakt zijn plek in het abonnement vrij, ook als de server offline of weg is.

## Koppelen zonder adres

Een server op een eigen domein heeft al een adres, maar zonder eigen Firebase-sleutel kan hij de store-apps geen meldingen sturen. Koppel hem alleen voor meldingen en belsignalen aan Casama Cloud:

```sh
casama selfhost remote link
```

Het toont een code om goed te keuren, slaat de sleutel op en herstart de server. Er verandert niets aan wie de server kan bereiken: geen adres, geen tunnel, en aanmelden blijft zoals het is. **Privémeldingen** werkt op dezelfde manier. `remote link` accepteert `--name`, `--cloud`, `--relink`, `--no-browser` en `--verbose`.

## Wat er wordt ingesteld

`casama selfhost remote on` en de desktop-app schrijven deze naar `.env` en voeren daarna het installatieprogramma opnieuw uit, dat de container `connector` start (Compose-profiel `link`). Je hoeft ze niet met de hand te bewerken.

| Naam                     | Wat het bevat                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` of `off`. `on` start de connector en de relay-doorstuurder.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | De koppeling met Casama Cloud. Een gekoppelde sleutel houdt een adres vast en verstuurt meldingen. Hij kan geen geld uitgeven. |
| `CASAMA_INSTANCE_ID`     | De id van deze server bij Casama Cloud. Dezelfde id krijgt hetzelfde adres terug.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Het openbare adres, en dat voor de pagina’s van bots.               |
| `CASAMA_LOCAL_URL`       | Het adres op deze computer, dat de eigen app blijft gebruiken.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Wie een account kan maken. Zie [Wie zich kan aanmelden](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, zodat snelheidslimieten de echte aanroeper tellen. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | De waarden van daarvoor, zodat uitzetten ze exact herstelt.            |

`casama selfhost up`, `down` en `logs` voegen het profiel `link` zelf toe zolang toegang op afstand aan staat.

## Probleemoplossing

Begin met `casama selfhost remote status` en zie dan [Toegang op afstand](/self-hosting/troubleshooting#remote-access-casama-link) in Probleemoplossing. Het volgt het pad van het verzoek: de telefoon, Cloudflare, de connector en Casama Cloud.

## Gerelateerd

- [Overzicht van Casama Link](/guide/casama-link)
- [Cloudcomputers en credits](/self-hosting/casama-link-cloud)
- [Zelf hosten](/self-hosting/)
- [Configuratie](/self-hosting/configuration#casama-link)
- [Probleemoplossing](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
