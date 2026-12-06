# Computer-Anbieter

Jeder Bot kann seinen eigenen Linux-Computer haben: eine Shell, Dateien, einen Browser und mit dem Desktop-Image einen Bildschirm, den du live verfolgen kannst. Der Sandbox-Supervisor erstellt diese Computer über einen **Anbieter**. Der Standardanbieter betreibt sie als Docker-Container auf deinem Server. Du kannst sie auch auf E2B, Daytona, Novita, Kubernetes, Incus, Boat oder Railway betreiben, über Casama Link auf Casama Cloud oder über die Desktop-Begleit-App auf den eigenen Geräten der Personen.

Diese Seite behandelt Einrichtung und Einstellungen jedes Anbieters, die Computer-Images, den Egress-Proxy, das TURN-Relay für die Live-Ansicht und Ressourcenlimits. Was Computer für Bots tun, steht unter [Computer](/guide/computers).

## Wie die Anbieter zusammenspielen

API und Worker sprechen mit einem Supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Der Supervisor hält den Objektspeicher und das Geheimnis, aus dem die Tokens jedes Computers abgeleitet werden. Deshalb läuft jeder Anbieter in ihm:

- **Docker** läuft auf dem eigenen Docker-Host des Supervisors. Es wird eingerichtet, wenn es der Standardanbieter ist.
- **Gehostete Anbieter** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) werden über ihre Einstellungen am Supervisor eingeschaltet. Jeder startet das eigene Computer-Image von Casama mit `computerd` darin, sodass Dateien, Befehle, Checkpoints, Schlafen und Aufwecken sowie die Live-Ansicht überall gleich funktionieren.
- **Casama Cloud** (`casama-cloud`) wird an API und Worker eingerichtet, nicht am Supervisor. Siehe [Casama Link-Computer](#casama-link-computers).
- **Die eigenen Geräte der Personen** (`local`) verbinden sich über die Desktop-Begleit-App. Das ist standardmäßig an (`LOCAL_COMPUTERS`). Siehe [Begleit-App](/guide/companion).

Jeder Computer speichert beim Erstellen seinen Anbieter. `DEFAULT_PROVIDER` am Supervisor bestimmt, wohin Computer kommen, die den Standard anfordern (`docker`) – so machen es die Apps. Ein über die API erstellter Computer kann in seinem Feld `provider` einen anderen Anbieter nennen, solange dieser Anbieter am Supervisor eingerichtet ist.

::: warning Einstellungen gehören an den Supervisor
Die mitgelieferte Compose-Datei gibt nur die Docker-Einstellungen an den Dienst `supervisor` weiter. Um einen gehosteten Anbieter zu nutzen, füge seine Einstellungen zu `services.supervisor.environment` in der Compose-Datei in deinem Installationsordner hinzu (siehe [Erweiterte Einstellungen](/self-hosting/configuration#advanced-settings)) und führe dann `casama selfhost up` aus.
:::

Um jeden neuen Computer an einen gehosteten Anbieter zu schicken, setze dessen Einstellungen und `DEFAULT_PROVIDER`, zum Beispiel:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Mit einem gehosteten Standardanbieter richtet der Supervisor Docker gar nicht ein und braucht daher keinen Docker-Socket. Der Supervisor startet nicht, wenn `DEFAULT_PROVIDER` einen Anbieter nennt, der nicht eingerichtet ist.

## Docker

Der Standard. Jeder Computer ist ein Container namens `casama-c-<id>` mit eigenem Volume für `/home/casama` und eigenem internem Docker-Netzwerk. Der Supervisor tritt diesem Netzwerk bei, um `computerd` zu erreichen, der Egress-Proxy tritt ihm bei, um dem Computer Internetzugang zu geben, und das TURN-Relay tritt den Netzwerken von Desktop-Computern für die Live-Ansicht bei.

Jeder Container läuft mit:

- Benutzer `1000:1000`, einem schreibgeschützten Root-Dateisystem und `/tmp` als 1 GB großem Dateisystem im Arbeitsspeicher;
- allen entzogenen Linux-Capabilities und `no-new-privileges`;
- Limits für CPU, Arbeitsspeicher (Swap auf dieselbe Menge begrenzt) und 512 Prozesse;
- `HTTP_PROXY` und `HTTPS_PROXY`, die mit Zugangsdaten pro Computer auf den Egress-Proxy zeigen.

### gVisor unter Linux

Mit gVisor (`runsc`) bekommt jeder Computer einen Kernel im User-Space zwischen sich und dem Host. Der Installer setzt beim ersten Start `SANDBOX_RUNTIME=runsc`, wenn `docker info` `runsc` aufführt. Um es später hinzuzufügen, installiere gVisor, registriere es bei Docker, setze `SANDBOX_RUNTIME=runsc` in `.env` und führe `casama selfhost up` aus. Computer übernehmen es beim nächsten Start.

### Docker-Einstellungen

| Name                      | Standard in Compose                         | Funktion                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Vom Installer gesetzt                    | Docker-Runtime für Computer (`runsc` für gVisor). Leer: Standard von Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` aus `images.env` | Image für Headless-Computer.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` aus `images.env`  | Image für Desktop-Computer.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Arbeitsspeicher für jeden neuen Computer.                                                |
| `COMPUTER_CPUS`           | `1` (nicht von Compose übergeben)             | CPUs für jeden neuen Computer.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPUs, die ein Computer nutzen darf, solange die Maschine sie frei hat; ist sie ausgelastet, richtet sich der Anteil jedes Computers weiter nach seiner Größe. Unter gVisor startet der Browser mit 2 etwa dreimal schneller. |
| `WARM_POOL_SIZE`          | `0`                                     | Gestartete Headless-Computer, die auf Vorrat bereitstehen. Siehe [Skalierung](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Der Docker-Socket, den der Supervisor nutzt.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Containername des Egress-Proxys.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | Die Steuerungs-API des Egress-Proxys.                                              |
| `EGRESS_CONTROL_TOKEN`    | Generiert                               | Token für die Steuerungs-API.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Containername des TURN-Relays.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Der eigene Containername des Supervisors, damit er Computer-Netzwerken beitreten kann.       |
| `COMPUTER_TOKEN_SECRET`   | Generiert                               | Leitet die Tokens jedes Computers ab. Ändere es nicht auf einem laufenden Server.         |

Compose benennt die Container von Egress-Proxy, TURN-Relay und Supervisor mit einem Präfix, `CASAMA_CONTAINER_PREFIX` (Standard `casama-selfhost`), und auch Container, Netzwerke und Volumes der Bot-Computer nutzen es (`NAME_PREFIX` am Supervisor). Um zwei Casama-Stacks auf einem Docker-Host zu betreiben, gib dem zweiten in seiner `.env` ein eigenes Präfix und eigene Ports.

## E2B

Betreibt Computer als E2B-Sandboxes aus Templates, die aus den Images von Casama gebaut sind.

1. Baue E2B-Templates aus dem Headless-Image (und für die Live-Ansicht aus dem Desktop-Image), mit `computerd` als Startbefehl. Nenne sie `casama-computer-headless` und `casama-computer-desktop` oder setze die Namen unten.
2. Füge die Einstellungen zum Supervisor hinzu und führe `casama selfhost up` aus.

| Name                    | Standard                     | Funktion                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (leer)                     | Schaltet den Anbieter ein.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Adresse der E2B-API.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template für Headless-Computer. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template für Desktop-Computer.  |

## Daytona

Betreibt Computer aus Daytona-Snapshots, die aus den Images von Casama gebaut sind.

| Name                         | Standard                         | Funktion                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (leer)                         | Schaltet den Anbieter ein.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Adresse der Daytona-API.             |
| `DAYTONA_ORGANIZATION_ID`    | (leer)                         | Deine Daytona-Organisation.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot für Headless-Computer. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot für Desktop-Computer.  |

## Novita

Novita Agent Sandbox ist E2B-kompatibel: Baue die Templates aus den Images wie bei E2B.

| Name                       | Standard                            | Funktion                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (leer)                            | Schaltet den Anbieter ein.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Adresse der Novita-API.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template für Headless-Computer. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template für Desktop-Computer.  |

## Image-basierte Anbieter

Kubernetes, Incus, Boat und Railway starten die Computer-Images direkt aus einer Registry. Sie teilen sich zwei Einstellungen:

| Name                    | Standard                                          | Funktion                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Image für Headless-Computer.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Image für Desktop-Computer.    |

Wenn du eigene Images baust, lade sie in eine Registry hoch, aus der diese Anbieter ziehen können, und setze beide Werte.

### Kubernetes

Ein Pod pro Computer, über die Kubernetes-API in einem Namespace erstellt. Innerhalb des Clusters nutzt der Supervisor sein Dienstkonto und erreicht Pods per IP; außerhalb nutzt er den Pod-Proxy des API-Servers.

| Name                     | Standard                         | Funktion                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (leer)                         | Schaltet den Anbieter ein: der Namespace für die Computer-Pods.             |
| `K8S_API_URL`            | Der API-Server im Cluster       | Adresse des API-Servers, wenn der Supervisor außerhalb des Clusters läuft.   |
| `K8S_TOKEN`              | Das Token des Dienstkontos des Pods | Bearer-Token für den API-Server.                                    |
| `K8S_CA_FILE`            | Die CA des Dienstkontos des Pods    | CA-Zertifikatsdatei für den API-Server.                             |
| `K8S_IMAGE_PULL_SECRET`  | (leer)                         | Image-Pull-Secret für Computer-Pods.                                |
| `K8S_RUNTIME_CLASS`      | (leer)                         | Runtime-Klasse für Computer-Pods, zum Beispiel gVisor oder Kata.        |

Der Supervisor braucht in diesem Namespace `create`, `get`, `list` und `delete` für Pods sowie Zugriff auf `pods/proxy`.

### Incus

Ein Container pro Computer, aus einer OCI-Registry gezogen und über die IPv4-Adresse der Instanz erreicht.

| Name                      | Standard             | Funktion                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (leer)             | Schaltet den Anbieter ein: die Adresse der Incus-API, zum Beispiel `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (leer)             | Bearer-Token. Oder nutze ein Client-Zertifikat:                          |
| `INCUS_CLIENT_CERT_FILE`  | (leer)             | Datei des Client-Zertifikats.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (leer)             | Datei des Client-Schlüssels.                                                    |
| `INCUS_CA_FILE`           | (leer)             | CA-Zertifikat für den Incus-Server.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registry, aus der die Images kommen. Der Teil `ghcr.io/` der Image-Namen fällt weg. |
| `INCUS_PROJECT`           | (leer)             | Incus-Projekt.                                                       |

### Boat

Eine VM pro Computer. Boat führt keine OCI-Images aus, deshalb startet die VM das Computer-Image mit Docker.

| Name                        | Standard                         | Funktion                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (leer)                         | Schaltet den Anbieter für den Supervisor ein.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Adresse der Boat-API.                                                             |
| `BOAT_SANDBOX_TYPE`         | (leer)                         | Sandbox-Typ von Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (leer)                         | Client-ID der serverseitigen Boat-OAuth-App (ermöglicht „Mit Boat anmelden“ mit einem Klick). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (leer)                         | Client-Secret der serverseitigen Boat-OAuth-App (bleibt auf dem API-/Worker-Server).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Optionale abweichende Redirect-URI, die in deiner Boat-OAuth-App registriert ist.             |

Um **Mit Boat anmelden** unter Einstellungen → Computer → Sandbox-Anbieter zu aktivieren, erstelle in Boat eine OAuth-App (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` oder im Boat-Dashboard unter **OAuth apps**) und setze `BOAT_OAUTH_CLIENT_ID` und `BOAT_OAUTH_CLIENT_SECRET` auf den API- und Worker-Servern. Casama fordert nur die minimalen Scopes an, die es braucht (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`), und erneuert Zugriffstokens automatisch.

### Railway

Ein Railway-Dienst pro Computer, in einem Projekt und einer Umgebung, mit einer Railway-Domain pro Port.

| Name                             | Standard                         | Funktion                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (leer)                         | Railway-API-Token. Zusammen mit den nächsten beiden schaltet es den Anbieter für den Supervisor ein.  |
| `RAILWAY_PROJECT_ID`             | (leer)                         | Projekt für die Computer-Dienste.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (leer)                         | Umgebung für die Computer-Dienste.                                               |
| `RAILWAY_TOKEN_KIND`             | (Konto)                       | `project`, wenn `RAILWAY_TOKEN` ein Projekt-Token ist.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (leer)                         | Client-ID der serverseitigen Railway-OAuth-App (ermöglicht „Mit Railway anmelden“).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (leer)                         | Client-Secret der serverseitigen Railway-OAuth-App (bleibt auf dem API-/Worker-Server).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Optionale abweichende Redirect-URI, die in deiner Railway-OAuth-App registriert ist.             |

Für **Mit Railway anmelden** mit einem Klick erstelle in den Workspace-Einstellungen von Railway unter **Developer → New OAuth App** eine Web-OAuth-App mit der Redirect-URI `https://<your-api>/oauth/railway/callback` und setze `RAILWAY_OAUTH_CLIENT_ID` und `RAILWAY_OAUTH_CLIENT_SECRET`. Casama findet das ausgewählte Projekt und seine Umgebung `production` automatisch.

### DigitalOcean

| Name                                | Standard                             | Funktion                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (leer)                             | Client-ID der serverseitigen DigitalOcean-OAuth-App (ermöglicht „Mit DigitalOcean anmelden“). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (leer)                             | Client-Secret der serverseitigen DigitalOcean-OAuth-App (bleibt auf dem API-/Worker-Server). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Optionale abweichende Redirect-URI, die in deiner DigitalOcean-OAuth-App registriert ist.         |

### Was sich bei gehosteten Anbietern ändert

- **Internetzugang.** Gehostete Computer nutzen das eigene Netzwerk des Anbieters, daher greift die Sperre privater Adressbereiche durch den Egress-Proxy nicht.
- **Die Live-Ansicht** braucht ein TURN-Relay, das aus dem Internet erreichbar ist. Der Supervisor gibt gehosteten Computern `TURN_PUBLIC_HOST` und `TURN_PORT` mit.
- **Ressourcenlimits.** `COMPUTER_MEMORY_MB` und `COMPUTER_CPUS` gelten nur für Docker. Gehostete Anbieter setzen CPU und Arbeitsspeicher nur für einen Computer mit eigener Größe; sonst gelten die Standardwerte des Anbieters.
- **Den Warm-Pool** gibt es nur bei Docker.
- Archive beim Schlafen landen weiterhin im Objektspeicher des Supervisors.

## Casama Link-Computer

Sind `CASAMA_CLOUD_URL` und `CASAMA_CLOUD_KEY` an API und Worker gesetzt, laufen Computer, die mit dem Anbieter `casama-cloud` erstellt werden, auf Casama Cloud, und ihre Laufzeit wird dem Workspace von Casama Cloud berechnet, der den Schlüssel erstellt hat. Der Schlüssel braucht den Scope `computers`; ein beim Verknüpfen für den Fernzugriff erstellter Schlüssel hat ihn nicht. Live-Ansicht und Terminals sind für diese Computer nicht verfügbar. Siehe [Cloud-Computer und Credits](/self-hosting/casama-link-cloud) und [Konfiguration](/self-hosting/configuration#casama-link).

## Images

Casama hat zwei Computer-Images, beide aus `infra/images/computer/` gebaut:

| Image                       | Inhalt                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, Shell-Tools, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf und Tesseract |
| `computer-desktop`          | Das Headless-Image plus ein X-Server, ein Fenstermanager, Bedienungshilfen, ein Texteditor und der Neko-WebRTC-Streamer für die Live-Ansicht |

Das Release legt beide Images in `images.env` fest, und sie werden aus dem öffentlichen Quellcode gebaut. Das Desktop-Image bekommst du mit der Installer-Option `--with-desktop`.

So baust du sie selbst aus dem öffentlichen Repository:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Beide lassen sich für x86-64 und ARM64 bauen. `computerd` lauscht auf Port 7070; das Headless-Image startet es mit `CMD ["computerd"]`, das Desktop-Image mit `desktop-start`. Setze `COMPUTER_IMAGE_HEADLESS` und `COMPUTER_IMAGE_DESKTOP`, um sie zu nutzen.

Ein Update bringt neue Images. Ein Computer übernimmt ein neues Image, wenn er das nächste Mal schläft und aufwacht. Baue bei gehosteten Anbietern auch deine Templates, Snapshots oder Registry-Images neu.

## Der Egress-Proxy

Der Dienst `egress` ist der einzige Weg von Docker-Computern ins Internet. Er ist ein HTTP-Forward-Proxy (einfache Anfragen und `CONNECT`):

- Jeder Computer authentifiziert sich mit eigenen Zugangsdaten, sodass der Proxy weiß, welcher Computer welche Verbindung aufgebaut hat.
- Er löst Hostnamen selbst auf und lehnt ab, wenn eine Adresse privat, Loopback, Link-Local (Cloud-Metadaten), CGNAT, Multicast oder reserviert ist, auch bei IPv4-gemappten IPv6-Adressen. Danach verbindet er sich mit genau der geprüften Adresse, was DNS-Rebinding aushebelt.
- Verkehr außer HTTP, etwa SSH, hat keinen Weg nach draußen.
- `EGRESS_BLOCKED_CIDRS` am Dienst `egress` sperrt weitere Bereiche.
- `EGRESS_ABUSE=on` lehnt zusätzlich ausgehende Mail-Ports und Krypto-Mining-Verkehr ab und meldet sie. Auf selbst gehosteten Servern ist das standardmäßig aus.

Computer können dein LAN über den Proxy nicht erreichen. `OUTBOUND_ALLOW_CIDRS` lässt API und Worker LAN-Dienste erreichen, nicht die Computer.

## TURN für die Live-Ansicht

Die Live-Ansicht überträgt den Bildschirm eines Desktop-Computers per WebRTC über den Dienst `turn` (coturn). Zuschauende nutzen immer das Relay; Medien fließen Zuschauer ↔ Relay ↔ Computer, sodass der Computer von außen nie erreichbar ist. Das Relay lehnt jede Peer-Adresse außer seiner eigenen ab und kann deshalb nicht genutzt werden, um andere Hosts zu erreichen.

1. Hol dir das Desktop-Image (`./install.sh --with-desktop`).
2. Öffne auf dem Server Port 3478 für UDP und TCP. Compose veröffentlicht beide.
3. Stell sicher, dass `TURN_PUBLIC_HOST` ein Name ist, den Zuschauende zum Server auflösen können. Der Installer setzt ihn auf deine Domain oder bei `--local` auf `localhost`.

Der Streamer startet mit dem ersten Zuschauer und stoppt 60 Sekunden, nachdem der letzte gegangen ist (`STREAM_IDLE_STOP_MS` am Supervisor). Zugangsdaten sind kurzlebig und werden aus `TURN_SECRET` abgeleitet. Das mitgelieferte Relay bietet kein TLS (`turns:` auf 5349), daher können sich Zuschauende in Netzwerken, die UDP und Port 3478 blockieren, nicht verbinden.

Mit eingeschaltetem Fernzugriff über Casama Link können Zuschauende, die nicht am Computer des Servers selbst sitzen, dieses Relay nicht erreichen. Sie bekommen stattdessen Zugangsdaten für das Relay von Casama Cloud, und der Container `turn` leitet einen zusätzlichen Port (3479, nicht veröffentlicht) dorthin weiter, sodass die Computer der Bots es ohne weiteren Weg nach draußen erreichen. Siehe [Live-Ansicht abseits des Computers](/self-hosting/remote-access#live-view-away-from-the-computer).

## Ressourcenlimits

| Limit              | Standard bei Docker                    | Festgelegt über                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Arbeitsspeicher             | 2048 MB (Swap gleich begrenzt)     | `COMPUTER_MEMORY_MB`                         |
| CPUs               | 1                                 | `COMPUTER_CPUS` (zu Compose hinzufügen)          |
| CPUs, wenn frei    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Prozesse          | 512                               | Fest                                        |
| `/tmp`             | 1 GB im Arbeitsspeicher                    | Fest                                        |
| Gemeinsamer Speicher      | 512 MB                            | Fest                                        |
| Leerlauf bis zum Schlafen  | 5 Minuten                         | Fest                                        |

Home-Ordner liegen auf einem Docker-Volume pro Computer, ohne eigenes Größenlimit; behalte die Festplattennutzung auf dem Host im Blick. Team-Computer haben einen Bildschirm, daher legt ein Workspace-Admin im Menü des Team-Computers fest, wie viele Bots gleichzeitig Desktop-Tools nutzen können (**Gleichzeitige Desktop-Nutzer**).

## Siehe auch

- [Computer](/guide/computers)
- [Cloud-Computer und Credits](/self-hosting/casama-link-cloud)
- [Begleit-App](/guide/companion)
- [Konfiguration](/self-hosting/configuration)
- [Betrieb](/self-hosting/operations)
- [Fehlerbehebung](/self-hosting/troubleshooting)
