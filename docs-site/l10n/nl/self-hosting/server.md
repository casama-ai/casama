# Installeren op een server

Draai Casama op een Linux-server, een thuisserver of een Mac met Docker. De self-hostrelease op GitHub bevat alles wat de installatie nodig heeft: een compose-bestand, de instellingen voor Caddy, gateway en zoeken, `install.sh` en `images.env`, dat elke image vastzet. Je hebt geen GitHub-account of registry-login nodig.

Een server heeft een licentie nodig voordat hij werk doet. Een persoonlijke licentie is gratis. Zie [Licenties](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Vereisten

| Wat        | Minimum                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Besturingssysteem          | Linux met Docker Engine. macOS met Docker Desktop werkt voor proefopstellingen.                                      |
| Docker      | Docker Engine met Docker Compose v2 (`docker compose`). Je gebruiker moet `docker` kunnen uitvoeren.           |
| Tools       | `bash`, `openssl`, `curl` en `tar`                                                                        |
| CPU en RAM | 4 vCPU en 8 GB RAM voor een paar computers tegelijk. Reken op ongeveer 2 GB RAM per draaiende computer.             |
| Schijf        | 40 GB of meer. De images worden als ongeveer 2,5 GB gedownload en nemen uitgepakt ongeveer 10 GB in; thuismappen en herstelpunten nemen de rest.                      |
| Domein      | Voor een openbare server een DNS-naam (bijvoorbeeld `casama.example.com`) die naar de machine wijst.               |
| Internet    | Uitgaand HTTPS om images te downloaden en om de licentie te verlengen bij `api.casama.ai`.                           |

Het installatieprogramma waarschuwt als de machine minder dan ongeveer 8 GB geheugen heeft, omdat computers dan mogelijk niet betrouwbaar starten.

### Poorten

| Poort            | Protocol  | Gebruikt voor                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP en controles van het Let's Encrypt-certificaat                            |
| 443             | TCP       | HTTPS: de API en Supabase                                           |
| 3478            | UDP, TCP  | TURN-relay voor liveweergave                                              |
| 8790            | TCP       | Pagina’s, als je ze op een poort serveert in plaats van op hun eigen domein      |
| 127.0.0.1:3001  | TCP       | Grafana (monitoringprofiel), alleen op de loopback-interface          |

Open voor een openbare server 80, 443 en 3478 (UDP en TCP) in je firewall. Met `--local` hoeft niets bereikbaar te zijn vanaf andere machines. Open met `--lan` de HTTP-poort (en 3478 voor liveweergave) alleen voor je lokale netwerk. Om een `--local`-server vanaf je telefoon te gebruiken zonder domein of open poorten, zie [Je server op je telefoon gebruiken](/self-hosting/remote-access).

### Domein en TLS

Met `--domain` vraagt Caddy de eerste keer dat hij start een certificaat aan voor die naam. Zorg er vóór het installeren voor dat:

- het A-record (of AAAA-record) van het domein naar de server wijst, en
- poort 80 en 443 vanaf internet bereikbaar zijn.

Als een andere proxy al TLS afhandelt voor de machine, zie [Achter een andere proxy](/self-hosting/configuration#behind-another-proxy).

## Installeren met de CLI

Installeer de [`casama`-CLI](/develop/cli) en voer dan een van deze commando's uit:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Het commando downloadt de nieuwste release, controleert hem, schrijft `.env` met nieuwe geheimen en `images.env` met de vastgezette images, haalt de images op, start de stack en wacht tot hij antwoordt. Je hebt geen kopie van broncode nodig.

### Bereik hem vanaf je lokale netwerk (`--lan`)

Een `--local`-server antwoordt alleen op de machine waarop hij draait. Om hem te gebruiken vanaf andere apparaten op hetzelfde netwerk (een telefoon, een andere computer), installeer je met `--lan`, of voer je het opnieuw uit met `--lan` op een bestaande `--local`-installatie:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

De server luistert dan op elke netwerkinterface en zijn adres wordt `http://<LAN address>[:port]`, dat het commando toont als het klaar is. Voer dat adres in de app op de andere apparaten in. Je sleutels en gegevens blijven zoals ze waren.

::: warning Gewoon HTTP
`--lan` serveert gewoon HTTP op je lokale netwerk: iedereen op hetzelfde netwerk kan de inlogpagina bereiken en het verkeer is niet versleuteld. Gebruik het op een netwerk dat je vertrouwt. Gebruik voor al het andere een domein (`--domain`) of [toegang op afstand](/self-hosting/remote-access).
:::

`--lan` is een CLI-optie. Hij kan niet worden gecombineerd met `--domain` en weigert een server die al een https-adres heeft.

## Installeren met install.sh

De nieuwste release staat altijd in één bestand: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Het noemt de versie, het adres van de bundel (`bundle_url`) en zijn SHA-256 (`bundle_sha256`).

1. Lees het manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Download het bestand op `bundle_url`, met de naam `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Controleer of dit dezelfde waarde toont als `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Pak het uit, ga de nieuwe map in en voer het installatieprogramma uit:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Bewaar die map. Zijn `.env` bevat de sleutels van je server en `images.env` legt de versie vast die je draait.

::: warning Maak een back-up van `.env`
`.env` bevat de serversleutel voor versleuteling in rust (`CONTENT_ENCRYPTION_KEY`, tenzij AWS KMS is ingesteld) en de instantie-id van je server. Versleutelde gegevens kunnen niet zonder de sleutel worden gelezen.
:::

| Optie | Wat het doet |
| --- | --- |
| `--domain <name>` | Een openbare server op `https://<name>` met automatische HTTPS |
| `--local` | Alleen deze machine, via gewone HTTP |
| `--http-port <n>` | De hostpoort voor HTTP (standaard `80`) |
| `--license-key <key>` | Een licentiesleutel om mee te starten. Zonder sleutel start de server in de installatiemodus |
| `--with-desktop` | Haalt ook de image van de desktopcomputer op, nodig voor de liveweergave. Groter |
| `--monitoring` | Voegt Prometheus en Grafana toe |
| `--search` | Voegt SearXNG toe, zodat bots op het web kunnen zoeken zonder zoeksleutel |
| `--backups` | Voegt een dagelijkse versleutelde back-up op een andere locatie toe. Zie [Onderhoud](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS eindigt bij een tunnel of een andere proxy. Vereist `--domain` |
| `--turn-host <name>` | De naam of het IP-adres voor de liveweergave, als die afwijkt van `--domain` |
| `--admin-email <list>` | E-mailadressen van instantiebeheerders, gescheiden door komma's |
| `--settings <file>` | Voegt `KEY=VALUE`-regels uit een bestand samen met `.env` |
| `--no-start` | Schrijft `.env` en haalt de images op zonder te starten |

`./install.sh --help` toont ze ook. Als je het script opnieuw uitvoert, blijft `.env` behouden, dus je data, sleutels en instantie-ID blijven staan.

### `--local` versus `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Adres             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Geen                                    | Automatisch (Let's Encrypt via Caddy)       |
| Wie erbij kan    | Deze machine                            | Iedereen die het domein kan bereiken               |
| Lijst met toegestane aanmeldingen   | Beschikbaar (de hook draait via het netwerk van Docker) | Beschikbaar                             |
| TURN-host voor liveweergave | `localhost`                             | Het domein                                    |

## De images controleren

Elke image is ondertekend met [cosign](https://docs.sigstore.dev). `images.env` zet elke image vast op digest, dus de stack draait precies wat de release vermeldt.

## Eerste keer inloggen en de instantie-eigenaar

Het eerste account dat op een nieuwe server wordt aangemaakt, wordt de **instantie-eigenaar**. Eigenaren krijgen de beheerconsole onder Instellingen, waar ze de status van elke service zien, werkruimtes beheren en op updates controleren.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

De beheerconsole vergrendelt na vijf minuten zonder activiteit, als de app naar de achtergrond gaat en als je de console verlaat. Met **Nu vergrendelen** vergrendel je hem meteen. Ontgrendel met het wachtwoord van je account of een eenmalige code per e-mail (codes per e-mail vereisen SMTP); bij een account met tweestapsverificatie voer je ook de code van je authenticator in. De rest van de app blijft ingelogd. Voor beheerwijzigingen moet je ter bevestiging opnieuw inloggen, hooguit eens per 45 seconden.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Naast je wachtwoord zijn er drie manieren om de console te ontgrendelen en een wijziging te bevestigen:

- **Schermvergrendeling** in de iPhone-, iPad- en Android-apps, en in de Mac-app die je downloadt van casama.ai of uit de Mac App Store. Nadat je met een passkey of je wachtwoord hebt ontgrendeld, biedt de app aan om het in te stellen (of gebruik **Beheer → Beveiliging**). Het apparaat maakt in zijn beveiligde chip een sleutel die pas werkt na Face ID, Touch ID, een vingerafdruk of de toegangscode of het wachtwoord van het apparaat; die sleutel ondertekent een eenmalige uitdaging van je server, die dit controleert met de publieke helft van de sleutel. De privésleutel verlaat het apparaat nooit. Apparaten staan onder **Beheer → Beveiliging**, waar je ze ook kunt verwijderen. Een Mac-app die je zelf zonder Apple-ondertekening bouwt, kan zo'n sleutel niet bewaren en biedt dit daarom niet aan.
- **Verifiëren met een passkey** waar de app je passkeys kan gebruiken (het web, en de iPhone- en Android-apps op servers waarvan de passkeys voor `casama.ai` zijn): één melding voor Face ID, vingerafdruk of toegangscode van het apparaat.
- **Een beheerderspincode** van 6 cijfers, in te stellen onder **Beheer → Beveiliging**. Die staat als gezouten hash op je server, nooit op het apparaat, en bevestigt alleen een apparaat dat al is ingelogd. Voor de hand liggende pincodes (000000, 123456, 121212 en dergelijke) worden geweigerd. Na vijf foute pincodes achter elkaar wordt de pincode uitgezet en krijg je een e-mail; stel daarna een nieuwe in. Voor het instellen, wijzigen of verwijderen van de pincode, of het toevoegen van een telefoon, heb je Face ID op een telefoon die al is ingesteld, een passkey of je wachtwoord nodig, nooit de pincode.

Elk van deze telt als beide stappen, ook bij een account met een authenticator. De server legt de controle vast op de sessie waarmee je bent ingelogd (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` en `/v1/admin/checks/pin`), en die telt alleen voor die sessie als een nieuwe login. Je wachtwoord is de terugvaloptie, gevolgd door de authenticatorcode als het account tweestapsverificatie heeft.

De API vereist los daarvan een login van de afgelopen vijf minuten voor beheerleesacties en van de afgelopen minuut voor wijzigingen, plus de tweestapscode als het account een authenticator heeft. Het vernieuwen van de token verlengt deze termijnen niet, dus ook een actieve console vraagt je af en toe om opnieuw te verifiëren. Dezelfde controle van één minuut geldt voor het goedkeuren van acties van de beheerbot, voor het maken van een scan-om-in-te-loggen-code als instantie-eigenaar en voor het wijzigen van een galerijverzoek. Aanroepers van de API en de CLI moeten opnieuw inloggen als ze `admin_reauthentication_required` of `admin_confirmation_required` ontvangen (HTTP 403). Eigen authenticatiehooks moeten de ondertekende `amr`-authenticatiemethoden en tijdstempels en de `aal`-claim behouden; ontbrekend bewijs wordt geweigerd, ook als de token net is uitgegeven. Het overzicht voor alleen eigenaren, waarmee je de console in Instellingen vindt, blijft beschikbaar met de gewone sessie; de totalen van de instantie blijven zichtbaar zonder te ontgrendelen.

1. Open de Casama-app en richt hem op je server (zie het volgende gedeelte).
2. Maak een account aan met e-mailadres en wachtwoord.
3. Haal je licentie op: zie [Haal je licentie op](#get-your-license).
4. Voeg een modelsleutel toe (of een lokaal modelendpoint) en maak je eerste bot aan.

Een nieuwe server verstuurt geen e-mail, dus begin met een wachtwoord: inloglinks per e-mail vereisen [SMTP](/self-hosting/configuration#email). Nieuwe accounts worden automatisch bevestigd totdat je e-mailbevestiging aanzet.

Wil je de eigenaren liever zelf aanwijzen, zet dan `INSTANCE_ADMIN_EMAILS` op een door komma's gescheiden lijst met e-mailadressen in `.env` in je installatiemap en voer daarna `casama selfhost up` uit.

## Haal je licentie op

Zolang er geen licentie is, staat een nieuwe server in installatiemodus: je kunt inloggen, de status bekijken en een licentie invoeren. Verder werkt er nog niets.

- **Persoonlijk:** open de Casama-app die met je server is verbonden en log in met je Casama-account wanneer die om je gratis Persoonlijke licentie vraagt, of voer `casama selfhost license personal` uit op de server.
- **Zakelijk of proefperiode:** voer de sleutel in die je hebt gekregen.

Zie [Licenties](/self-hosting/licenses).

## De apps en de CLI verbinden

**In de app** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Tik op het inlogscherm op **Meer opties**.
2. Tik op de **Server**-chip, die de huidige server toont.
3. Voer het adres van je server in, bijvoorbeeld `https://casama.example.com`, en tik op **Verbinden**.

De app onthoudt het adres. Als hij geen server kan bereiken, biedt het foutscherm ook **Andere server gebruiken**.

**Met de CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Je kunt het adres ook voor één opdracht meegeven met de globale optie `--api` (`casama --api https://casama.example.com login --email you@example.com`) of `CASAMA_API_URL` instellen.

## Beveiliging voor productie

### gVisor gebruiken voor computers

gVisor (`runsc`) geeft elke computer een eigen kernelgrens. Installeer het op de Linux-host en registreer het bij Docker (zie de gVisor-documentatie), en controleer dan of Docker het vermeldt:

```sh
docker info | grep -i runsc
```

Een eerste installatie pakt het automatisch op. Stel het bij een bestaande installatie zelf in:

1. Zet in `.env` in je installatiemap `SANDBOX_RUNTIME=runsc`.
2. Voer `casama selfhost up` uit.

Nieuwe computers starten onder gVisor. Computers die al draaien, houden hun runtime totdat ze in slaap gaan en weer wakker worden.

Zonder gVisor gebruiken computers de standaardruntime van Docker (runc), samen met de andere maatregelen: een gebruiker zonder rootrechten, een alleen-lezen root-bestandssysteem, geen capabilities, `no-new-privileges`, netwerken per computer, de egress-proxy en resourcelimieten.

### Computers op een tweede host draaien

Houd bij openbare servers onbetrouwbare code en de Docker-socket weg van de machine met je data. Draai de supervisor, de egress-proxy en het TURN-relay op een tweede host en laat de API en de worker er via een privénetwerk of WireGuard naar wijzen. Zie [Computers op een aparte host draaien](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Sta alleen inkomend 80/tcp, 443/tcp en 3478 (UDP en TCP) toe. Sta 8790/tcp alleen toe als je Pagina's op een poort aanbiedt.
- Laat Grafana op de loopback-interface draaien en benader het via een SSH-tunnel.
- Stel de supervisor (8788), de interne poort van de API (8787) of Postgres nooit bloot aan internet.
- De gepubliceerde poorten van Docker omzeilen sommige host-firewalls (bijvoorbeeld ufw). Controleer vanaf een andere machine dat alleen de bovenstaande poorten antwoorden.

### Overige controles

- Bied Pagina's aan vanaf een eigen domein, zodat de pagina's van bots nooit dezelfde origin delen met Casama. Zie [Pagina's](/self-hosting/configuration#core-and-urls).
- Zet e-mailbevestiging aan en stel [SMTP](/self-hosting/configuration#email) in.
- Beperk wie zich kan aanmelden met `DISABLE_SIGNUP` of de [lijst met toegestane aanmeldingen](/self-hosting/configuration#sign-ups-and-allowlists).
- Stel [versleutelde back-ups](/self-hosting/operations#back-up-your-server) in en kopieer ze van de machine af.
- Overweeg [versleuteling in rust](/self-hosting/configuration#encryption-keys) voor de inhoud van werkruimtes.
- Houd `COMPUTER_HOST_MEMORY_GB` op een getal dat de machine aankan. Zie [Servercapaciteit](/self-hosting/operations#server-capacity).

## Niet in deze release

Een Helm-chart voor Kubernetes staat gepland voor een latere release. Nu is de serverinstallatie Docker Compose.

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Licenties](/self-hosting/licenses)
- [Updates en terugdraaien](/self-hosting/updates)
- [Configuratie](/self-hosting/configuration)
- [Onderhoud](/self-hosting/operations)
- [Problemen oplossen](/self-hosting/troubleshooting)
