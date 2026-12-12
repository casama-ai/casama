# Problemen oplossen

Problemen die je kunt tegenkomen als je je eigen Casama-server draait, elk met symptoom, oorzaak en oplossing. De meeste beginnen met dezelfde twee opdrachten:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Instantie-eigenaren kunnen de status van elke service ook bekijken onder Instellingen → beheerconsole.

## Licentie

### “license_required”

**Oorzaak:** De server heeft nog geen licentie en staat dus in installatiemodus.

**Oplossing:** Log in met je Casama-account in de app die met de server is verbonden om een persoonlijke licentie te krijgen, of voer een zakelijke sleutel in. Voer op de server `casama selfhost license personal` uit voor een persoonlijke licentie. Zie [Licenties](/self-hosting/licenses).

### “license_expired”

**Oorzaak:** De licentie is meer dan 14 dagen geleden verlopen, dus nieuwe uitvoeringen van bots stoppen. Je data blijft beschikbaar om te lezen, te exporteren en te back-uppen.

**Oplossing:** Zorg dat de server `api.casama.ai` kan bereiken, zodat een persoonlijke sleutel of proefsleutel kan worden verlengd, of voer een nieuwe sleutel in.

### “license_seats”

**Oorzaak:** Voor nog een lid zijn meer plekken nodig. Een persoonlijke licentie heeft één lid.

**Oplossing:** Haal een [zakelijke licentie](/self-hosting/licenses#business) met genoeg plekken, of verwijder een lid.

### De licentie wordt niet meer verlengd

**Oorzaak:** De server kan `api.casama.ai` niet bereiken, of de licentie is verhuisd: je hebt op een andere computer een persoonlijke licentie opgehaald.

**Oplossing:** Controleer uitgaand HTTPS. Haal op deze server opnieuw een persoonlijke licentie op om hem weer te gebruiken; de licentie komt dan terug.

## Installatie

### “Docker is not running (or this user cannot use it)”

**Oorzaak:** De Docker-daemon draait niet, of je gebruiker mag hem niet gebruiken.

**Oplossing:** Start Docker (`sudo systemctl start docker`, of open Docker Desktop). Voeg op Linux je gebruiker toe aan de groep `docker` (`sudo usermod -aG docker $USER`), log uit en weer in, en controleer met `docker info`.

**In de begeleide installatie van de Mac-app** (Casama op deze Mac instellen) wacht de Docker-stap totdat `docker info` antwoordt. Duurt dat langer dan een minuut:

- Zoek de walvis van Docker in de menubalk. Docker is klaar zodra de walvis stopt met bewegen.
- Als Docker een venster toont waarin je de voorwaarden moet accepteren, rond dat dan eerst af. Inloggen bij Docker is optioneel.
- Voer `docker info` uit in Terminal. Als er een serverversie verschijnt, klik je in de app op **Opnieuw controleren**. Als er een fout verschijnt, sluit je Docker af via het menu, open je het opnieuw en wacht je op de walvis.
- OrbStack en Colima werken ook: start ze en zorg dat `docker info` antwoordt.

### “Docker Compose v2 is needed”

**Oorzaak:** Er is alleen de oude `docker-compose` (v1) geïnstalleerd, of helemaal geen Compose.

**Oplossing:** Installeer de Docker Compose-plug-in zodat `docker compose version` werkt en voer het installatieprogramma daarna opnieuw uit.

### “Couldn't pull the images”

**Oorzaak:** Geen internettoegang, of de registry beperkt anonieme pulls. De images van Supabase komen van `public.ecr.aws`, dat maar een paar anonieme pulls tegelijk toestaat. Het installatieprogramma haalt er al twee tegelijk op en probeert het vijf keer opnieuw.

**Oplossing:** Wacht een paar minuten en voer de installatie opnieuw uit. Images die al klaar zijn met downloaden, blijven bewaard.

### “Warning: less than 8 GB of memory”

**Oorzaak:** De machine heeft minder geheugen dan Casama nodig heeft voor een paar computers.

**Oplossing:** De installatie gaat door, maar computers starten mogelijk niet. Gebruik een grotere machine, verlaag `COMPUTER_MEMORY_MB`, of laat computers elders draaien (zie [Computerproviders](/self-hosting/computers)).

### “The API did not become ready”

**Oorzaak:** Iets in de stack is niet binnen drie minuten gestart. De gebruikelijke verdachten: de service `migrate`, Supabase Auth, of de API die crasht door een foute instelling.

**Oplossing:**

1. Kijk welke services uitgevallen zijn: `casama selfhost status`.
2. Lees hun logs: `casama selfhost logs migrate api auth`.
3. Als `api` `Invalid environment: <NAME>: ...` logt, herstel dan die instelling in `.env` en voer `casama selfhost up` uit.
4. Als `migrate` `Auth/Realtime schemas did not appear` logt, zie het volgende item.

### Migraties wachten en mislukken dan met “Auth/Realtime schemas did not appear”

**Oorzaak:** `migrate` wacht maximaal vier minuten totdat Supabase Auth en Realtime hun databaseschema's hebben aangemaakt voordat het de migraties van Casama toepast. Als Auth of Realtime blijft crashen, verschijnen ze nooit.

**Oplossing:** Lees `casama selfhost logs auth realtime` en los op wat daar staat (het volgende item behandelt de meest voorkomende oorzaak). Voer daarna `casama selfhost up` uit; `migrate` draait opnieuw en past alleen migraties toe die nog niet zijn toegepast (bijgehouden in `public.casama_migrations`).

### Supabase Auth start niet

**Symptoom:** `auth` herstart steeds opnieuw; inloggen mislukt met een gatewayfout.

**Oorzaak:** Meestal een van deze:

- `SIGNUP_HOOK_URI` is een gewoon `http://`-adres. Supabase Auth accepteert alleen hook-URL's met `https://` (gewoon http alleen op localhost en `host.docker.internal`) en weigert anders te starten, zelfs als de hook uit staat.
- `SAML_PRIVATE_KEY` staat in PKCS#8-indeling. Auth heeft PKCS#1 nodig. Installatieprogramma's van vóór november 2026 schreven PKCS#8.

**Oplossing:** Voer `./install.sh` opnieuw uit: het converteert de SAML-sleutel en laat de rest van `.env` met rust. Zet `SIGNUP_HOOK_URI` op leeg (het installatieprogramma vult hem in) of op `https://<your domain>/hooks/auth/before-user-created`. Voer daarna `casama selfhost up` uit.

### Ik heb het installatieprogramma opnieuw uitgevoerd met `--domain`, maar het adres veranderde niet

**Oorzaak:** Als `.env` bestaat, laat het installatieprogramma het ongemoeid. `--domain`, `--local` en `--http-port` gelden alleen bij de eerste keer.

**Oplossing:** Pas de adresinstellingen in `.env` zelf aan. Zie [Kern en URL's](/self-hosting/configuration#core-and-urls).

### Caddy kan geen certificaat krijgen

**Symptoom:** De browser toont een TLS-fout; `casama selfhost logs caddy` toont ACME-fouten.

**Oorzaak:** Het domein wijst nog niet naar de server, of poort 80 en 443 zijn niet bereikbaar vanaf internet.

**Oplossing:** Controleer de DNS-record (`dig +short casama.example.com`) en je firewall en voer dan `docker compose --env-file .env --env-file images.env restart caddy` uit. Stel achter een andere proxy die TLS afhandelt `CASAMA_SITE=:80` in (zie [Achter een andere proxy](/self-hosting/configuration#behind-another-proxy)).

## Statuscontroles

### De hoofdpagina zegt “Casama is running”, maar de app kan niet inloggen

**Oorzaak:** Die melding betekent dat Caddy draait maar de webapp niet is geïnstalleerd; Caddy beantwoordt alleen de hoofdpagina. Andere paden tonen de echte status.

**Oplossing:** Controleer de API rechtstreeks:

```sh
curl -i https://casama.example.com/readyz
```

`200` met `"status":"ok"` betekent dat de API en de database in orde zijn. Een `503` met `"degraded"` betekent dat de API de database niet kan bereiken: bekijk `casama selfhost logs db api`. Een `502` met “Casama isn't ready yet” betekent dat Caddy die service niet kan bereiken.

## Inloggen en e-mail

### Bevestigings- en inlogmails komen nooit aan

**Oorzaak:** Supabase Auth verstuurt e-mail alleen via SMTP en een nieuwe server heeft dat niet. Nieuwe accounts worden automatisch bevestigd (`EMAIL_AUTOCONFIRM=true`), dus wachtwoorden werken, maar inloglinks, codes en wachtwoordherstel per e-mail niet.

**Oplossing:** Stel `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` en `SMTP_ADMIN_EMAIL` in (zie [E-mail](/self-hosting/configuration#email)) en voer daarna `casama selfhost up` uit. Bekijk bezorgproblemen in `casama selfhost logs auth`.

### Links in e-mails openen een pagina die niet bestaat

**Oorzaak:** Oudere compose-bestanden bouwden de links van Auth als `<address>/verify`, maar Auth wordt aangeboden onder `/auth/v1`. Of de links komen uit op het adres van de API terwijl je je webapp verwachtte.

**Oplossing:** Werk bij: het meegeleverde compose-bestand stuurt links nu naar `<address>/auth/v1/verify`. Wil je mensen op je webapp laten landen nadat ze een link openen, zet dan `AUTH_SITE_URL` op het adres ervan (zie [E-mail](/self-hosting/configuration#email)) en voer `casama selfhost up` uit.

### Uitnodigingen tonen een code in plaats van een e-mail te sturen

**Oorzaak:** Er is geen SMTP (`SMTP_HOST`) en ook geen Resend (`RESEND_API_KEY`) ingesteld, dus Casama kan geen e-mail versturen.

**Oplossing:** Deel de code met de persoon, of stel de SMTP-instellingen (of `RESEND_API_KEY`) en `EMAIL_FROM` in en herstart daarna.

### Elke aanmelding wordt geweigerd met “limited to approved email addresses”

**Oorzaak:** `SIGNUP_ALLOWED_EMAILS` bevat dat e-mailadres of het domein ervan niet. Als helemaal niemand zich kan aanmelden, ontbreekt `AUTH_HOOK_SECRET` of verschilt het tussen Auth en de API; zonder geldig geheim weigert een toegestane lijst iedereen.

**Oplossing:** Controleer de lijst en of `SIGNUP_HOOK_ENABLED=true` en `AUTH_HOOK_SECRET=v1,whsec_...` zijn ingesteld, en voer dan `casama selfhost up` uit.

### Niemand heeft de beheerconsole

**Oorzaak:** De instantie-eigenaar is het eerste account, tenzij `INSTANCE_ADMIN_EMAILS` is ingesteld. Als die is ingesteld, zijn alleen die e-mailadressen eigenaar.

**Oplossing:** Stel `INSTANCE_ADMIN_EMAILS=you@example.com` in en voer `casama selfhost up` uit.

## De app kan de server niet bereiken

### “Kan geen verbinding maken” in de app of CLI

**Oorzaak:** De app of CLI wijst naar het verkeerde adres, of de server is vanaf dat apparaat niet bereikbaar. `--local`-servers antwoorden alleen op de machine waarop ze draaien; installeer met `--lan` om er vanaf andere apparaten in je netwerk bij te komen (zie [Bereik de server vanuit je lokale netwerk](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Oplossing:**

1. Tik in de app op **Meer opties** → de **Server**-chip (of **Andere server gebruiken**) en controleer het adres, inclusief `https://`.
2. Controleer in de CLI `casama config` en stel het in met `casama config --api-url <address>`.
3. Open vanaf het apparaat `<address>/healthz` in een browser. Je zou `{"status":"ok"}` moeten krijgen.

### De webapp op een ander domein krijgt CORS-fouten

**Oorzaak:** In productie staat de API browseraanroepen alleen toe vanaf zijn openbare adres en de origins in `CORS_ORIGINS`.

**Oplossing:** Voeg de origin van de webapp toe, bijvoorbeeld `CORS_ORIGINS=https://app.example.com`, en voer `casama selfhost up` uit. De native apps en de CLI hebben dit niet nodig.

### Links naar de pagina's van bots wijzen naar `localhost:8790`

**Oorzaak:** Pagina's worden vanaf hun eigen origin aangeboden en `CASAMA_PAGES_URL` staat standaard op `http://localhost:8790`.

**Oplossing:** Geef Pagina's een eigen domein met `CASAMA_PAGES_SITE` en `CASAMA_PAGES_URL` (zie [Kern en URL's](/self-hosting/configuration#core-and-urls)).

### OAuth-koppelingen, gehoste MCP of agent-naar-agent-aanroepen geven 502 of de webapp terug

**Oorzaak:** Caddy stuurt alleen de paden in de `@api`-matcher van de `Caddyfile` in je installatiemap door naar de API; al het andere gaat naar de webapp. Oudere Caddyfiles lieten een deel van `/oauth/*` (het redirectdoel voor app-koppelingen), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` en `/telephony/*` weg.

**Oplossing:** Werk bij (`casama selfhost update`), of voeg de ontbrekende paden zelf toe aan de `@api`-matcher, bijvoorbeeld `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Herstart daarna Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Aanvragen zonder login krijgen “rate_limited” achter een tunnel

**Oorzaak:** Achter een tunnel op dezelfde machine (bijvoorbeeld Cloudflare Tunnel) bereikt elke aanvraag Caddy vanaf het adres van de tunnel, dus alle niet-ingelogde aanroepers delen één snelheidslimiet.

**Oplossing:** Zet `TRUSTED_CLIENT_IP_HEADER` op de header met het echte adres van de aanroeper (`cf-connecting-ip` voor Cloudflare) en voer `casama selfhost up` uit.

## Computers

### Bots zeggen dat ze geen computer hebben

**Oorzaak:** De API of worker kan de supervisor niet bereiken, of die is niet geconfigureerd. De beheerconsole toont “Sandbox-supervisor: Niet geconfigureerd” of een ongezonde status.

**Oplossing:** Bekijk `casama selfhost logs supervisor`. De supervisor weigert te starten zonder `SUPERVISOR_TOKEN` (16+ tekens), `COMPUTER_TOKEN_SECRET` en `EGRESS_CONTROL_TOKEN`; voer `./install.sh` opnieuw uit om ontbrekende gegenereerde instellingen toe te voegen. Als er `DEFAULT_PROVIDER=<name> isn't configured on this supervisor` in het log staat, voeg dan de instellingen van die provider toe of verwijder `DEFAULT_PROVIDER`.

### Een computer start niet

**Oorzaak:** Veelvoorkomende:

- De computerimage ontbreekt. De installatie haalt de image zonder bureaublad op; de desktopimage alleen met `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` is ingesteld, maar gVisor is niet geïnstalleerd of niet bij Docker geregistreerd.
- De host heeft geen geheugen of schijfruimte meer.

**Oplossing:**

1. Controleer de images: `docker images | grep computer-`. Haal de desktopimage op met `./install.sh --with-desktop`.
2. Controleer `docker info | grep -i runsc`. Staat het er niet bij, zet dan `SANDBOX_RUNTIME=` (leeg) en voer `casama selfhost up` uit, of installeer gVisor.
3. Controleer `free -h` en `df -h`, en de logs van de supervisor.

### “De computer kon niet worden bereikt”

**Oorzaak:** De API antwoordt met `503` en `computer_unavailable` als hij een computer niet kan bereiken, bijvoorbeeld terwijl die stopt, herstart of wakker wordt, of als de supervisor uitgevallen is. Een persoonlijke computer waarvan de desktopapp niet verbonden is, antwoordt in plaats daarvan met `409` en `device_offline`.

**Oplossing:** Wacht even en probeer het opnieuw. Blijft het gebeuren, kijk dan naar `casama selfhost logs supervisor` en `docker ps --filter name=casama-c-`.

### Een computer kan een website niet bereiken

**Oorzaak:** De egress-proxy blokkeert privé-, loopback-, link-local-, CGNAT- en gereserveerde adressen, plus alles in `EGRESS_BLOCKED_CIDRS`. Verkeer dat geen HTTP is (SSH bijvoorbeeld) heeft geen route naar buiten.

**Oplossing:** Bekijk `casama selfhost logs egress`, dat elke geweigerde verbinding vastlegt. Services in je LAN zijn bewust niet bereikbaar vanaf computers; `OUTBOUND_ALLOW_CIDRS` geldt alleen voor de API en de worker.

### Bots kunnen Ollama of een andere service in mijn netwerk niet bereiken

**Oorzaak:** De uitgaande aanroepen van de server blokkeren privéadressen, tenzij je ze toestaat. Op Linux wordt `host.docker.internal` standaard niet omgezet binnen de containers.

**Oplossing:** Zet `OUTBOUND_ALLOW_CIDRS` op het netwerk (bijvoorbeeld `192.168.1.0/24`), voer `casama selfhost up` uit en gebruik het LAN-adres van de host in de basis-URL van de inloggegevens.

### De servers van plug-ins starten niet op de computer

**Symptoom:** Een plug-in met lokale (stdio-)servers installeren mislukt, of de tools ervan verschijnen nooit.

**Oorzaak:** Plug-inservers draaien in de computer van de bot en worden gestart door `computerd`. Een computer die nog op een image van vóór je update draait, heeft een oudere `computerd` die ze niet kan uitvoeren. Gehoste sjablonen en snapshots die van oudere images zijn gebouwd, hebben hetzelfde probleem.

**Oplossing:** Voer `casama selfhost update` uit zodat de computerimages bij je server passen, laat de computer daarna in slaap gaan en weer wakker worden, of herstart hem vanuit de app. Bouw bij gehoste providers je sjablonen of snapshots opnieuw op basis van de nieuwe images.

### Veel oude computercontainers draaien nog

**Oorzaak:** De supervisor maakt computers buiten Compose aan, dus `casama selfhost down` laat ze staan. De worker stopt inactieve computers na 5 minuten, maar alleen zolang hij draait.

**Oplossing:** Start de stack opnieuw met `casama selfhost up`. Bekijk ze met: `docker ps --filter name=casama-c-`.

## Liveweergave

### De liveweergave blijft op “verbinden” staan

**Oorzaak:** Kijkers zien het scherm van de computer alleen via het TURN-relay op poort 3478. Meestal blokkeert een firewall die poort, of wijst `TURN_PUBLIC_HOST` naar een host die kijkers niet kunnen bereiken (bijvoorbeeld `localhost` op een server).

**Oplossing:**

1. Open 3478, UDP en TCP, in de firewall van de server en in elke cloudbeveiligingsgroep.
2. Controleer of `TURN_PUBLIC_HOST` in `.env` vanaf het apparaat van de kijker naar de server wijst.
3. Bekijk de regel “Liveweergave-relay” in de beheerconsole en `casama selfhost logs turn`.
4. Zorg dat de computer de desktopimage gebruikt.

Netwerken die zowel UDP als poort 3478 blokkeren, kunnen de liveweergave niet gebruiken: het meegeleverde relay biedt geen TLS op 5349. Bij gehoste providers moet het relay vanaf internet bereikbaar zijn.

### Buitenshuis toont de liveweergave schermafbeeldingen

**Oorzaak:** De server staat op je eigen computer en je bent er via het Casama Link-adres bij gekomen. Het relay van de server zit achter je router, dus live video buitenshuis loopt via een relay bij Casama Cloud, dat bij het Plus-abonnement en hoger zit. Zonder dat zie je het scherm ongeveer één keer per seconde.

**Oplossing:**

1. Voer `casama selfhost remote status` uit, of open **Instellingen → Casama Link**. Daar staat of liveweergave buiten de computer is inbegrepen.
2. Is het inbegrepen en zie je toch schermafbeeldingen, herstart dan één keer de stack (`casama selfhost up`) zodat de container `turn` naar het relay gaat doorsturen, en zoek in `casama selfhost logs turn` naar “forwarding port 3479”.
3. De computer van een bot die al aan het streamen was, wordt met het relay herstart zodra iemand voor het eerst van buitenaf kijkt. Sluit de liveweergave en open hem opnieuw.

## Externe toegang (Casama Link)

Begin met:

```sh
casama selfhost remote status
```

Dit controleert het pad dat het verzoek van een telefoon aflegt, van het uiteinde terug: het overzicht van je server bij Casama Cloud, de `connector` op je computer en het adres zoals de buitenwereld het ziet. Het Casama Link-scherm in de app toont hetzelfde, met **Opnieuw controleren**.

### “Maak eerst je account aan op deze server”

**Oorzaak:** Externe toegang sluit aanmeldingen, en zolang er geen account bestaat, wordt de eerste persoon die zich aanmeldt eigenaar van de server.

**Oplossing:** Open de app op de computer, meld je aan op je server en zet daarna externe toegang aan.

### “De server draait niet”

**Oorzaak:** `remote on` controleert eerst de accounts van de server in de database, en de stack ligt eruit.

**Oplossing:** Voer `casama selfhost up` uit en probeer het daarna opnieuw.

### “Deze server heeft al een openbaar adres”

**Oorzaak:** De `CASAMA_PUBLIC_URL` van de server is een `https://`-adres dat niet deze machine is: een domein, of een eigen tunnel. Adressen van Casama Link zijn bedoeld voor servers zonder zo'n adres.

**Oplossing:** Voor bereikbaarheid hoef je niets te doen. Voor meldingen in de apps uit de stores voer je `casama selfhost remote link` uit.

### “Deze Casama Cloud geeft geen adressen uit”

**Oorzaak:** De Casama Cloud waaraan de server is gekoppeld (`CASAMA_CLOUD_URL`, `--cloud` of `https://api.casama.ai`) draait de adressen van Casama Link niet.

**Oplossing:** Controleer het adres dat je hebt opgegeven. Een Casama Cloud die je zelf draait, heeft de `CASAMA_LINK_*`-instellingen nodig die staan onder [Instellingen die alleen Casama Cloud gebruikt](/self-hosting/configuration#settings-only-casama-cloud-uses).

### “De Casama Cloud-sleutel van deze server kan geen adres bevatten”

**Oorzaak:** `CASAMA_CLOUD_KEY` is een sleutel voor cloudcomputers en credits, gemaakt in het Facturering-scherm van Casama Cloud. Hij heeft geen scope `remote_access`.

**Oplossing:** Voer `casama selfhost remote on --relink` uit om een gekoppelde sleutel te krijgen. Die vervangt de oude sleutel; wil je ook cloudcomputers en credits houden, gebruik dan één sleutel met alle vier de scopes. Zie [Eén sleutel per server](/self-hosting/casama-link-cloud#_2-configure-your-server).

### “Die code is verlopen voordat hij werd goedgekeurd”

**Oorzaak:** Een linkcode werkt 15 minuten.

**Oplossing:** Voer de opdracht opnieuw uit (of kies opnieuw **Op je telefoon gebruiken**) en keur de nieuwe code goed. Alleen een eigenaar of beheerder van de Casama Cloud-werkruimte kan dat doen.

### “Je abonnement koppelt 1 server”

**Oorzaak:** In de Casama Cloud-werkruimte zijn al zoveel servers gekoppeld als het abonnement toestaat.

**Oplossing:** Verwijder een server die je niet meer gebruikt uit die werkruimte (**Instellingen → Facturering**, dan **Kosten per server, Casama Link-servers en sleutels**, dan **Gekoppelde servers**), of koppel deze server aan een andere werkruimte met `casama selfhost remote on --relink`.

### De connector is niet verbonden

**Symptoom:** “Het adres is ingesteld, maar de connector van deze server heeft het nog niet bereikt”, of de app zegt “Dit netwerk blokkeert de verbinding.”

**Oorzaak:** De container `connector` bereikt Cloudflare via uitgaande poort 7844, TCP en UDP. Een VPN, een bedrijfsnetwerk of een strenge firewall blokkeert die vaak.

**Oplossing:**

1. `casama selfhost logs connector` laat zien wat er geprobeerd is.
2. Zet de VPN uit, of sta uitgaand 7844 toe, en wacht een minuut.
3. Staat er in de logs dat hij wacht op het tunnelgeheim, kijk dan in `casama selfhost logs api` naar regels met `casama link:`. De API haalt het geheim bij het starten op bij Casama Cloud en meldt zich elk uur.

### “De connector draait niet”

**Oorzaak:** De container `connector` bestaat niet, meestal omdat de stack zonder het profiel `link` is gestart.

**Oplossing:** Start hem met `casama selfhost up` (dat voegt het profiel toe zolang externe toegang aan staat), of voer `./install.sh` opnieuw uit. Voeg bij gewone Compose `--profile link` toe.

### De connector is verbonden, maar het adres antwoordt niet

**Oorzaak:** Een nieuw adres kan een minuut duren. Daarna ligt het meestal aan Caddy of de API, die niet draaien.

**Oplossing:** `casama selfhost status`, daarna `casama selfhost logs caddy api`.

### “Het adres van deze server is gewijzigd”

**Oorzaak:** Casama Cloud heeft de server een ander adres gegeven dan het adres in zijn `.env`. De server draait de tunnel niet voor een adres dat zijn inloglinks en webhooks niet gebruiken.

**Oplossing:** Voer `casama selfhost remote on` opnieuw uit, zodat de stack met het nieuwe adres wordt ingesteld.

### De telefoon zegt “Je server is offline” of “Kan je Casama-server niet bereiken”

**Oorzaak:** “Je server is offline” betekent dat Cloudflare antwoordde maar de computer achter het adres niet: die slaapt, staat uit of heeft geen internet, of de stack ligt eruit. “Kan je Casama-server niet bereiken” betekent dat er helemaal niets antwoordde, vaak omdat de telefoon zelf offline is.

**Oplossing:** Maak de computer wakker en controleer `casama selfhost status`. De app controleert om de 10 seconden opnieuw en verbindt zichzelf weer. Zet op een Mac in het Casama Link-scherm **Deze Mac wakker houden aan de stroom** aan.

### De app op de computer heeft me uitgelogd nadat ik hem aanzette

**Oorzaak:** De app op de eigen computer van de server hoort het lokale adres te blijven gebruiken. Daarvoor is `CASAMA_LOCAL_URL` in `.env` nodig, die `casama selfhost remote on` instelt.

**Oplossing:** Controleer of `CASAMA_LOCAL_URL` is ingesteld (bijvoorbeeld `http://localhost:8080`) en of de server in de app dat adres is, niet het openbare adres.

### Meldingen komen niet aan op de telefoon

**Oorzaak:** Alleen gekoppelde servers kunnen de apps uit de stores bereiken, en alleen als de server geen eigen Firebase-sleutel heeft: een `FCM_SERVICE_ACCOUNT` uit een ander Firebase-project bereikt ze niet. Een server waarvan de sleutel door Casama Cloud is geweigerd, stopt met versturen via die sleutel tot de server herstart.

**Oplossing:** Bekijk het Casama Link-scherm: meldingen gaan via Casama Cloud als daar **Privémeldingen** wordt aangeboden. Maak `FCM_SERVICE_ACCOUNT` leeg als die een sleutel voor een ander project bevat, voer `casama selfhost up` uit en zoek in `casama selfhost logs worker` naar regels met `push relay`.

### Externe toegang is door Casama Cloud uitgezet

**Oorzaak:** De server is uit zijn werkruimte verwijderd, zijn sleutel is ingetrokken of het adres is na een melding opgeschort.

**Oplossing:** `casama selfhost remote status` geeft aan welke van de drie het is. Verwijderd of ingetrokken: voer `casama selfhost remote on --relink` uit. Opgeschort: schrijf naar `security@casama.ai`.

## Back-ups en herstel

### “age is not installed”

**Oplossing:** Installeer age (`apt install age` of `brew install age`) op de machine waarop de back-up of het herstel draait.

### “This backup is encrypted; pass --identity with your age key file”

**Oplossing:** Voer `casama selfhost restore <folder> --identity backup.key` uit met de privésleutel die hoort bij een ontvanger waarvoor de back-up is versleuteld. “age could not decrypt ... (wrong identity?)” betekent dat de sleutel niet past.

### `pg_restore` geeft tijdens een herstel veel waarschuwingen

**Oorzaak:** Supabase is eigenaar van enkele databaseobjecten die `pg_restore --clean` niet kan verwijderen of opnieuw kan aanmaken.

**Oplossing:** Niets nodig: de data is hersteld. Controleer het door in te loggen zodra de stack weer draait.

### Na herstel op een nieuwe machine mislukt inloggen of versleutelde inhoud

**Oorzaak:** `restore` herstelt `.env` niet. Een nieuwe installatie heeft nieuwe sleutels gegenereerd, dus tokens, het JWT-geheim of `CONTENT_ENCRYPTION_KEY` komen niet meer overeen met de data.

**Oplossing:** Zet het bestand `env` uit de back-up op `.env`, voer `./install.sh` uit (dat laat dat bestand staan) en herstel daarna opnieuw. Zie [Herstellen](/self-hosting/operations#restore).

### De bestanden in de Bibliotheek ontbreken na een herstel

**Oorzaak:** `casama selfhost backup` archiveert het volume `library` niet, en `restore` pakt `library.tar.gz` uit de geplande back-upcontainer niet uit.

**Oplossing:** Pak `library.tar.gz` zelf uit in het volume `library`, bijvoorbeeld met een eenmalige container waarin je het mount. Zie [Een back-up van je server maken](/self-hosting/operations#back-up-your-server).

### “No install.sh in ...”

**Oorzaak:** `casama selfhost`-opdrachten hebben je installatiemap nodig. Ze kijken eerst naar `--dir`, dan naar `CASAMA_SELFHOST_DIR` en dan naar de huidige map.

**Oplossing:** Geef `--dir /path/to/casama` mee of stel `CASAMA_SELFHOST_DIR` in.

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Configuratie](/self-hosting/configuration)
- [Onderhoud](/self-hosting/operations)
- [Computerproviders](/self-hosting/computers)
- [Veelgestelde vragen](/faq)
