# Computerproviders

Elke bot kan een eigen Linux-computer hebben: een shell, bestanden, een browser en, met de desktopimage, een scherm waarop je live kunt meekijken. De sandbox-supervisor maakt deze computers via een **provider**. De standaardprovider draait ze als Docker-containers op je server. Je kunt ze ook draaien op E2B, Daytona, Novita, Kubernetes, Incus, Boat of Railway, op Casama Cloud via Casama Link, of op de eigen machines van mensen via de desktopcompanion.

Deze pagina behandelt de installatie en instellingen van elke provider, de computerimages, de egress-proxy, de TURN-relay voor liveweergave en resourcelimieten. Voor wat computers voor bots doen, zie [Computers](/guide/computers).

## Hoe providers samenwerken

De API en worker praten met één supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). De supervisor beheert de objectopslag en het geheim waaruit de tokens van elke computer worden afgeleid, dus elke provider draait erbinnen:

- **Docker** draait op de eigen Docker-host van de supervisor. Het wordt ingesteld als het de standaardprovider is.
- **Gehoste providers** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) schakel je in met hun instellingen op de supervisor. Elk start de eigen computerimage van Casama met `computerd` erin, zodat bestanden, opdrachten, herstelpunten, slapen en wakker worden, en liveweergave overal hetzelfde werken.
- **Casama Cloud** (`casama-cloud`) wordt ingesteld op de API en worker, niet op de supervisor. Zie [Casama Link-computers](#casama-link-computers).
- **De eigen machines van mensen** (`local`) verbinden via de desktopcompanion. Dit staat standaard aan (`LOCAL_COMPUTERS`). Zie [Companion](/guide/companion).

Elke computer legt zijn provider vast bij het aanmaken. `DEFAULT_PROVIDER` op de supervisor bepaalt waar computers terechtkomen die om de standaard vragen (`docker`), en dat doen de apps. Een computer die via de API wordt gemaakt, kan in het veld `provider` een andere provider noemen, zolang die provider op de supervisor is geconfigureerd.

::: warning Instellingen gaan op de supervisor
Het meegeleverde compose-bestand geeft alleen de Docker-instellingen door aan de service `supervisor`. Om een gehoste provider te gebruiken, voeg je de instellingen toe aan `services.supervisor.environment` in het compose-bestand in je installatiemap (zie [Geavanceerde instellingen](/self-hosting/configuration#advanced-settings)) en voer je `casama selfhost up` uit.
:::

Om elke nieuwe computer naar een gehoste provider te sturen, stel je de instellingen en `DEFAULT_PROVIDER` in, bijvoorbeeld:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Met een gehoste standaard zet de supervisor Docker helemaal niet op, dus er is geen Docker-socket nodig. De supervisor weigert te starten als `DEFAULT_PROVIDER` een provider noemt die niet is geconfigureerd.

## Docker

De standaard. Elke computer is een container met de naam `casama-c-<id>`, met een eigen volume voor `/home/casama` en een eigen intern Docker-netwerk. De supervisor sluit zich aan bij dat netwerk om `computerd` te bereiken, de egress-proxy sluit zich erbij aan om de computer internettoegang te geven en de TURN-relay sluit zich aan bij de netwerken van desktopcomputers voor liveweergave.

Elke container draait met:

- gebruiker `1000:1000`, een alleen-lezen root-bestandssysteem en `/tmp` als bestandssysteem van 1 GB in het geheugen;
- alle Linux-capabilities weggenomen en `no-new-privileges`;
- CPU, geheugen (swap begrensd op hetzelfde bedrag) en een limiet van 512 processen;
- `HTTP_PROXY` en `HTTPS_PROXY` die naar de egress-proxy wijzen, met inloggegevens per computer.

### gVisor op Linux

Met gVisor (`runsc`) krijgt elke computer een kernel in de gebruikersruimte tussen zichzelf en de host. Het installatieprogramma zet bij de eerste run `SANDBOX_RUNTIME=runsc` als `docker info` `runsc` toont. Om het later toe te voegen, installeer je gVisor, registreer je het bij Docker, zet je `SANDBOX_RUNTIME=runsc` in `.env` en voer je `casama selfhost up` uit. Computers nemen het over de volgende keer dat ze starten.

### Docker-instellingen

| Naam                      | Compose-standaard                         | Wat het doet                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Ingesteld door het installatieprogramma                    | Docker-runtime voor computers (`runsc` voor gVisor). Leeg: de standaard van Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` uit `images.env` | Image voor computers zonder bureaublad.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` uit `images.env`  | Image voor desktopcomputers.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Geheugen voor elke nieuwe computer.                                                |
| `COMPUTER_CPUS`           | `1` (niet doorgegeven door Compose)             | CPU's voor elke nieuwe computer.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPU's die een computer mag gebruiken zolang de machine ze vrij heeft; als het druk is, volgt het aandeel van elke computer nog steeds de grootte ervan. De browser start ongeveer drie keer sneller onder gVisor met 2. |
| `WARM_POOL_SIZE`          | `0`                                     | Gestarte computers zonder bureaublad die klaarstaan. Zie [Schalen](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | De Docker-socket die de supervisor gebruikt.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Containernaam van de egress-proxy.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | De besturings-API van de egress-proxy.                                              |
| `EGRESS_CONTROL_TOKEN`    | Gegenereerd                               | Token voor de besturings-API.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Containernaam van de TURN-relay.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | De eigen containernaam van de supervisor, zodat die zich kan aansluiten bij computernetwerken.       |
| `COMPUTER_TOKEN_SECRET`   | Gegenereerd                               | Leidt de tokens van elke computer af. Verander dit niet op een draaiende server.         |

Compose geeft de containers van de egress-proxy, TURN-relay en supervisor een naam met een voorvoegsel, `CASAMA_CONTAINER_PREFIX` (standaard `casama-selfhost`), en de containers, netwerken en volumes van de computers van bots gebruiken het ook (`NAME_PREFIX` op de supervisor). Om twee Casama-stacks op één Docker-host te draaien, geef je de tweede een eigen voorvoegsel en eigen poorten in de `.env`.

## E2B

Draait computers als E2B-sandboxes vanuit templates die zijn gebouwd uit de images van Casama.

1. Bouw E2B-templates uit de image zonder bureaublad (en de desktopimage voor liveweergave), met `computerd` als startopdracht. Noem ze `casama-computer-headless` en `casama-computer-desktop`, of stel hieronder de namen in.
2. Voeg de instellingen toe aan de supervisor en voer `casama selfhost up` uit.

| Naam                    | Standaard                     | Wat het doet                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (leeg)                     | Zet de provider aan.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | E2B-API-adres.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template voor computers zonder bureaublad. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template voor desktopcomputers.  |

## Daytona

Draait computers vanuit Daytona-snapshots die zijn gebouwd uit de images van Casama.

| Naam                         | Standaard                         | Wat het doet                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (leeg)                         | Zet de provider aan.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Daytona-API-adres.             |
| `DAYTONA_ORGANIZATION_ID`    | (leeg)                         | Je Daytona-organisatie.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot voor computers zonder bureaublad. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot voor desktopcomputers.  |

## Novita

Novita Agent Sandbox is E2B-compatibel: bouw templates uit de images zoals voor E2B.

| Naam                       | Standaard                            | Wat het doet                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (leeg)                            | Zet de provider aan.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Novita-API-adres.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template voor computers zonder bureaublad. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template voor desktopcomputers.  |

## Providers op basis van images

Kubernetes, Incus, Boat en Railway draaien de computerimages rechtstreeks vanuit een registry. Ze delen twee instellingen:

| Naam                    | Standaard                                          | Wat het doet                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Image voor computers zonder bureaublad.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Image voor desktopcomputers.    |

Als je zelf images bouwt, push ze dan naar een registry waaruit deze providers kunnen pullen en stel beide in.

### Kubernetes

Eén pod per computer, gemaakt in een namespace via de Kubernetes-API. Binnen het cluster gebruikt de supervisor zijn serviceaccount en bereikt pods via het IP-adres; erbuiten gebruikt die de pod-proxy van de API-server.

| Naam                     | Standaard                         | Wat het doet                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (leeg)                         | Zet de provider aan: de namespace voor computerpods.             |
| `K8S_API_URL`            | De API-server binnen het cluster       | Adres van de API-server, als de supervisor buiten het cluster draait.   |
| `K8S_TOKEN`              | Het serviceaccounttoken van de pod | Bearer-token voor de API-server.                                    |
| `K8S_CA_FILE`            | De CA van het serviceaccount van de pod    | CA-certificaatbestand voor de API-server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (leeg)                         | Image-pull-secret voor computerpods.                                |
| `K8S_RUNTIME_CLASS`      | (leeg)                         | Runtimeklasse voor computerpods, bijvoorbeeld gVisor of Kata.        |

De supervisor heeft `create`, `get`, `list` en `delete` op pods nodig, en toegang tot `pods/proxy`, in die namespace.

### Incus

Een container per computer, gepulld uit een OCI-registry en bereikt via het IPv4-adres van de instantie.

| Naam                      | Standaard             | Wat het doet                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (leeg)             | Zet de provider aan: het adres van de Incus-API, bijvoorbeeld `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (leeg)             | Bearer-token. Of gebruik een clientcertificaat:                          |
| `INCUS_CLIENT_CERT_FILE`  | (leeg)             | Clientcertificaatbestand.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (leeg)             | Clientsleutelbestand.                                                    |
| `INCUS_CA_FILE`           | (leeg)             | CA-certificaat voor de Incus-server.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry waaruit de images komen. Het deel `ghcr.io/` van de imagenamen wordt weggelaten. |
| `INCUS_PROJECT`           | (leeg)             | Incus-project.                                                       |

### Boat

Een VM per computer. Boat draait geen OCI-images, dus de VM draait de computerimage met Docker.

| Naam                        | Standaard                         | Wat het doet                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (leeg)                         | Zet de provider aan voor de supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Boat-API-adres.                                                             |
| `BOAT_SANDBOX_TYPE`         | (leeg)                         | Boat-sandboxtype.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (leeg)                         | Client-ID van de Boat-OAuth-app aan de serverkant (maakt “Inloggen met Boat” met één klik mogelijk). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (leeg)                         | Client secret van de Boat-OAuth-app aan de serverkant (blijft op de API-/workerserver).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Optionele override van de redirect-URI die is geregistreerd bij je Boat-OAuth-app.             |

Om **Inloggen met Boat** in Instellingen → Computers → Sandboxprovider in te schakelen, maak je een OAuth-app in Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` of in het Boat-dashboard onder **OAuth-apps**) en stel je `BOAT_OAUTH_CLIENT_ID` en `BOAT_OAUTH_CLIENT_SECRET` in op de API- en workerservers. Casama vraagt alleen de minimale scopes die nodig zijn (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) en ververst toegangstokens automatisch.

### Railway

Een Railway-service per computer, in één project en omgeving, met een Railway-domein per poort.

| Naam                             | Standaard                         | Wat het doet                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (leeg)                         | Railway-API-token. Samen met de volgende twee zet dit de provider aan voor de supervisor.  |
| `RAILWAY_PROJECT_ID`             | (leeg)                         | Project voor computerservices.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (leeg)                         | Omgeving voor computerservices.                                               |
| `RAILWAY_TOKEN_KIND`             | (account)                       | `project` als `RAILWAY_TOKEN` een projecttoken is.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (leeg)                         | Client-ID van de Railway-OAuth-app aan de serverkant (maakt “Inloggen met Railway” mogelijk).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (leeg)                         | Client secret van de Railway-OAuth-app aan de serverkant (blijft op de API-/workerserver).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Optionele override van de redirect-URI die is geregistreerd bij je Railway-OAuth-app.             |

Voor **Inloggen met Railway** met één klik maak je een Web-OAuth-app onder de werkruimte-instellingen van Railway → **Developer → New OAuth App** met redirect-URI `https://<your-api>/oauth/railway/callback` en stel je `RAILWAY_OAUTH_CLIENT_ID` en `RAILWAY_OAUTH_CLIENT_SECRET` in. Casama ontdekt automatisch het geselecteerde project en de bijbehorende omgeving `production`.

### DigitalOcean

| Naam                                | Standaard                             | Wat het doet                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (leeg)                             | Client-ID van de DigitalOcean-OAuth-app aan de serverkant (maakt “Inloggen met DigitalOcean” mogelijk). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (leeg)                             | Client secret van de DigitalOcean-OAuth-app aan de serverkant (blijft op de API-/workerserver). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Optionele override van de redirect-URI die is geregistreerd bij je DigitalOcean-OAuth-app.         |

### Wat er verandert bij gehoste providers

- **Internettoegang.** Gehoste computers gebruiken het eigen netwerk van de provider, dus het blokkeren van privébereiken door de egress-proxy geldt niet.
- **Liveweergave** vereist dat de TURN-relay bereikbaar is vanaf het internet. De supervisor geeft gehoste computers `TURN_PUBLIC_HOST` en `TURN_PORT`.
- **Resourcelimieten.** `COMPUTER_MEMORY_MB` en `COMPUTER_CPUS` gelden alleen voor Docker. Gehoste providers stellen CPU en geheugen alleen in voor een computer met een eigen grootte; anders gelden de standaarden van de provider.
- **De warme pool** is alleen voor Docker.
- Archieven bij het slapen gaan nog steeds naar de objectopslag van de supervisor.

## Casama Link-computers

Met `CASAMA_CLOUD_URL` en `CASAMA_CLOUD_KEY` ingesteld op de API en worker draaien computers die met de provider `casama-cloud` zijn gemaakt op Casama Cloud, en wordt hun tijd gefactureerd aan de Casama Cloud-werkruimte die de sleutel heeft gemaakt. De sleutel heeft de scope `computers` nodig; een sleutel die is gemaakt door te koppelen voor toegang op afstand heeft die niet. Liveweergave en terminals zijn niet beschikbaar voor deze computers. Zie [Cloudcomputers en credits](/self-hosting/casama-link-cloud) en [Configuratie](/self-hosting/configuration#casama-link).

## Images

Casama heeft twee computerimages, beide gebouwd uit `infra/images/computer/`:

| Image                       | Inhoud                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, shelltools, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf en Tesseract |
| `computer-desktop`          | De image zonder bureaublad plus een X-server, een vensterbeheerder, toegankelijkheidstools, een teksteditor en de Neko WebRTC-streamer voor liveweergave |

De release zet beide images vast in `images.env` en ze worden gebouwd uit de openbare broncode. Haal de desktopimage op met de installatie-optie `--with-desktop`.

Om je eigen images te bouwen uit de openbare repository:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Beide bouwen op x86-64 en ARM64. `computerd` luistert op poort 7070; de image zonder bureaublad start het met `CMD ["computerd"]` en de desktopimage met `desktop-start`. Stel `COMPUTER_IMAGE_HEADLESS` en `COMPUTER_IMAGE_DESKTOP` in om ze te gebruiken.

Een update brengt nieuwe images. Een computer neemt een nieuwe image over de volgende keer dat die slaapt en wakker wordt. Bouw voor gehoste providers ook je templates, snapshots of registry-images opnieuw.

## De egress-proxy

De service `egress` is de enige route van Docker-computers naar het internet. Het is een HTTP-forwardproxy (gewone verzoeken en `CONNECT`):

- Elke computer authenticeert zich met eigen inloggegevens, zodat de proxy weet welke computer elke verbinding maakte.
- De proxy lost hostnamen zelf op en weigert als een adres privé, loopback, link-local (cloudmetadata), CGNAT, multicast of gereserveerd is, inclusief IPv4-mapped IPv6. Daarna verbindt de proxy met het adres dat is gecontroleerd, wat DNS-rebinding onmogelijk maakt.
- Verkeer dat geen HTTP is, zoals SSH, heeft geen route naar buiten.
- `EGRESS_BLOCKED_CIDRS` op de service `egress` voegt meer bereiken toe om te blokkeren.
- `EGRESS_ABUSE=on` weigert ook uitgaande mailpoorten en cryptominingverkeer en meldt dat. Op zelf gehoste servers staat het standaard uit.

Computers kunnen je LAN niet bereiken via de proxy. Met `OUTBOUND_ALLOW_CIDRS` kunnen de API en worker LAN-services bereiken, niet de computers.

## TURN voor liveweergave

Liveweergave streamt het scherm van een desktopcomputer via WebRTC door de service `turn` (coturn). Kijkers gebruiken altijd de relay; media loopt kijker ↔ relay ↔ computer, dus de computer is nooit van buitenaf bereikbaar. De relay weigert elk peer-adres behalve het eigen, dus die kan niet worden gebruikt om andere hosts te bereiken.

1. Haal de desktopimage op (`./install.sh --with-desktop`).
2. Open poort 3478, UDP en TCP, op de server. Compose publiceert beide.
3. Zorg dat `TURN_PUBLIC_HOST` een naam is die kijkers naar de server kunnen omzetten. Het installatieprogramma stelt dit in op je domein, of op `localhost` bij `--local`.

De streamer start met de eerste kijker en stopt 60 seconden nadat de laatste is vertrokken (`STREAM_IDLE_STOP_MS` op de supervisor). Inloggegevens zijn kortlevend en afgeleid van `TURN_SECRET`. De meegeleverde relay serveert geen TLS (`turns:` op 5349), dus kijkers op netwerken die UDP en poort 3478 blokkeren, kunnen geen verbinding maken.

Met toegang op afstand via Casama Link aan kunnen kijkers die niet op de eigen computer van de server zitten, deze relay niet bereiken. Ze krijgen in plaats daarvan inloggegevens voor de relay van Casama Cloud, en de container `turn` stuurt één extra poort (3479, niet gepubliceerd) daarnaartoe door, zodat de computers van bots die kunnen bereiken zonder een andere uitweg. Zie [Liveweergave op afstand van de computer](/self-hosting/remote-access#live-view-away-from-the-computer).

## Resourcelimieten

| Limiet              | Docker-standaard                    | Instellen met                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Geheugen             | 2048 MB (swap even groot begrensd)     | `COMPUTER_MEMORY_MB`                         |
| CPU's               | 1                                 | `COMPUTER_CPUS` (voeg het toe aan Compose)          |
| CPU's zolang ze vrij zijn    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Processen          | 512                               | Vast                                        |
| `/tmp`             | 1 GB in het geheugen                    | Vast                                        |
| Gedeeld geheugen      | 512 MB                            | Vast                                        |
| Inactief vóór slapen  | 5 minuten                         | Vast                                        |

Thuismappen staan op een Docker-volume per computer, zonder eigen groottelimiet; houd het schijfgebruik op de host in de gaten. Teamcomputers hebben één scherm, dus een beheerder van de werkruimte stelt via het menu van de teamcomputer in hoeveel bots tegelijk desktoptools kunnen gebruiken (**Desktopgebruikers tegelijk**).

## Gerelateerd

- [Computers](/guide/computers)
- [Cloudcomputers en credits](/self-hosting/casama-link-cloud)
- [Companion](/guide/companion)
- [Configuratie](/self-hosting/configuration)
- [Beheer](/self-hosting/operations)
- [Probleemoplossing](/self-hosting/troubleshooting)
