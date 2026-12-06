# Auf einem Server installieren

Betreibe Casama auf einem Linux-Server, einem Heimserver oder einem Mac mit Docker. Das Self-Host-Release auf GitHub enthält alles, was die Installation braucht: eine Compose-Datei, die Einstellungen für Caddy, Gateway und Suche, `install.sh` und `images.env`, das jedes Image festlegt. Du brauchst weder ein GitHub-Konto noch eine Anmeldung bei einer Registry.

Ein Server braucht eine Lizenz, bevor er irgendetwas tut. Eine private Lizenz ist kostenlos. Siehe [Lizenzen](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Voraussetzungen

| Was        | Mindestens                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Betriebssystem          | Linux mit Docker Engine. macOS mit Docker Desktop funktioniert zum Ausprobieren.                                      |
| Docker      | Docker Engine mit Docker Compose v2 (`docker compose`). Dein Benutzer muss `docker` ausführen dürfen.           |
| Werkzeuge       | `bash`, `openssl`, `curl` und `tar`                                                                        |
| CPU und RAM | 4 vCPU und 8 GB RAM für ein paar Computer gleichzeitig. Rechne mit etwa 2 GB RAM pro laufendem Computer.             |
| Festplatte        | 40 GB oder mehr. Die Images werden mit etwa 2,5 GB heruntergeladen und belegen entpackt etwa 10 GB; Home-Ordner und Snapshots brauchen den Rest.                      |
| Domain      | Für einen öffentlichen Server ein DNS-Name (zum Beispiel `casama.example.com`), der auf die Maschine zeigt.               |
| Internet    | Ausgehendes HTTPS, um Images herunterzuladen und die Lizenz bei `api.casama.ai` zu erneuern.                           |

Der Installer warnt, wenn die Maschine weniger als etwa 8 GB Arbeitsspeicher hat, weil Computer dann womöglich nicht zuverlässig starten.

### Ports

| Port            | Protokoll  | Genutzt für                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP und die Zertifikatsprüfungen von Let's Encrypt                            |
| 443             | TCP       | HTTPS: die API und Supabase                                           |
| 3478            | UDP, TCP  | TURN-Relay für die Live-Ansicht                                              |
| 8790            | TCP       | Seiten, wenn du sie auf einem Port statt auf einer eigenen Domain auslieferst      |
| 127.0.0.1:3001  | TCP       | Grafana (Profil monitoring), nur auf der Loopback-Schnittstelle          |

Öffne für einen öffentlichen Server 80, 443 und 3478 (UDP und TCP) in deiner Firewall. Mit `--local` muss nichts von anderen Maschinen erreichbar sein. Mit `--lan` öffnest du den HTTP-Port (und 3478 für die Live-Ansicht) nur für dein lokales Netzwerk. Um einen `--local`-Server ohne Domain und ohne offene Ports von deinem Telefon aus zu nutzen, siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access).

### Domain und TLS

Mit `--domain` fordert Caddy beim ersten Start ein Zertifikat für diesen Namen an. Stell vor der Installation sicher, dass

- der A- (oder AAAA-)Eintrag der Domain auf den Server zeigt und
- die Ports 80 und 443 aus dem Internet erreichbar sind.

Wenn vor der Maschine schon ein anderer Proxy TLS terminiert, siehe [Hinter einem anderen Proxy](/self-hosting/configuration#behind-another-proxy).

## Mit der CLI installieren

Installiere die [`casama`-CLI](/develop/cli) und führe dann einen dieser Befehle aus:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Der Befehl lädt das neueste Release herunter, prüft es, schreibt `.env` mit neuen Geheimnissen und `images.env` mit den festgelegten Images, zieht die Images, startet den Stack und wartet, bis er antwortet. Eine Kopie des Quellcodes brauchst du nicht.

### Aus deinem lokalen Netzwerk erreichen (`--lan`)

Ein `--local`-Server antwortet nur auf der Maschine, auf der er läuft. Um ihn von anderen Geräten im selben Netzwerk zu nutzen (einem Telefon, einem anderen Computer), installiere mit `--lan` oder führe es bei einer bestehenden `--local`-Installation erneut mit `--lan` aus:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Der Server lauscht dann auf jeder Netzwerkschnittstelle, und seine Adresse wird `http://<LAN address>[:port]`, die der Befehl am Ende ausgibt. Gib diese Adresse in der App auf den anderen Geräten ein. Deine Schlüssel und Daten bleiben, wie sie waren.

::: warning Einfaches HTTP
`--lan` liefert in deinem lokalen Netzwerk einfaches HTTP aus: Jeder im selben Netzwerk erreicht die Anmeldeseite, und der Datenverkehr ist nicht verschlüsselt. Nutze es in einem Netzwerk, dem du vertraust. Für alles andere nimm eine Domain (`--domain`) oder den [Fernzugriff](/self-hosting/remote-access).
:::

`--lan` ist eine Option der CLI. Es lässt sich nicht mit `--domain` kombinieren und lehnt einen Server ab, der schon eine https-Adresse hat.

## Mit install.sh installieren

Das neueste Release steht immer in einer Datei: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Sie nennt die Version, die Adresse des Pakets (`bundle_url`) und seinen SHA-256 (`bundle_sha256`).

1. Lies das Manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Lade die Datei unter `bundle_url` herunter, sie heißt `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Prüfe, dass dies denselben Wert wie `bundle_sha256` ausgibt:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Entpacke sie, wechsle in den neuen Ordner und führe den Installer aus:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Behalte diesen Ordner. Seine `.env` enthält die Schlüssel deines Servers, und `images.env` hält die Version fest, die du betreibst.

::: warning Sichere `.env`
`.env` enthält den Serverschlüssel für die Verschlüsselung ruhender Daten (`CONTENT_ENCRYPTION_KEY`, sofern AWS KMS nicht gesetzt ist) und die Instanz-ID deines Servers. Verschlüsselte Daten lassen sich ohne den Schlüssel nicht lesen.
:::

| Option | Funktion |
| --- | --- |
| `--domain <name>` | Ein öffentlicher Server unter `https://<name>` mit automatischem HTTPS |
| `--local` | Nur diese Maschine, über einfaches HTTP |
| `--http-port <n>` | Der Host-Port für HTTP (Standard `80`) |
| `--license-key <key>` | Ein Lizenzschlüssel für den Start. Ohne startet der Server im Einrichtungsmodus |
| `--with-desktop` | Zieht zusätzlich das Desktop-Computer-Image, das für die Live-Ansicht nötig ist. Größer |
| `--monitoring` | Fügt Prometheus und Grafana hinzu |
| `--search` | Fügt SearXNG hinzu, damit Bots ohne Suchschlüssel im Web suchen können |
| `--backups` | Fügt ein tägliches verschlüsseltes externes Backup hinzu. Siehe [Betrieb](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS endet an einem Tunnel oder einem anderen Proxy. Braucht `--domain` |
| `--turn-host <name>` | Der Name oder die IP für die Live-Ansicht, wenn sie von `--domain` abweicht |
| `--admin-email <list>` | Kommagetrennte E-Mail-Adressen der Instanz-Admins |
| `--settings <file>` | Übernimmt `KEY=VALUE`-Zeilen aus einer Datei in `.env` |
| `--no-start` | Schreibt `.env` und zieht die Images, ohne zu starten |

`./install.sh --help` listet sie ebenfalls auf. Ein erneuter Aufruf behält `.env`, sodass deine Daten, Schlüssel und die Instanz-ID bleiben.

### `--local` im Vergleich zu `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Adresse             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Keins                                    | Automatisch (Let's Encrypt über Caddy)       |
| Wer ihn erreicht    | Diese Maschine                            | Alle, die die Domain erreichen               |
| Zulassungsliste für Registrierungen   | Verfügbar (der Hook läuft über das Docker-Netzwerk) | Verfügbar                             |
| TURN-Host für die Live-Ansicht | `localhost`                             | Die Domain                                    |

## Die Images prüfen

Jedes Image ist mit [cosign](https://docs.sigstore.dev) signiert. `images.env` legt jedes per Digest fest, sodass der Stack genau das ausführt, was das Release aufführt.

## Erste Anmeldung und der Inhaber der Instanz

Das erste Konto, das auf einem neuen Server angelegt wird, wird zum **Inhaber der Instanz**. Inhaber bekommen unter „Einstellungen“ die Admin-Konsole, in der sie den Zustand jedes Dienstes sehen, Workspaces verwalten und nach Updates suchen können.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

Die Admin-Konsole sperrt sich nach fünf Minuten ohne Aktivität, wenn die App in den Hintergrund geht und wenn du sie verlässt. **Lock now** sperrt sie sofort. Entsperre sie mit dem Passwort deines Kontos oder einem per E-Mail geschickten Einmalcode (Codes per E-Mail brauchen SMTP); ein Konto mit Anmeldung in zwei Schritten gibt zusätzlich den Code seiner Authenticator-App ein. Der Rest der App bleibt angemeldet. Admin-Änderungen verlangen eine Bestätigung durch eine frische Anmeldung, höchstens einmal alle 45 Sekunden.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Neben deinem Passwort gibt es drei Wege, die Konsole zu entsperren und eine Änderung zu bestätigen:

- **Screen lock** (Bildschirmsperre) in den Apps für iPhone, iPad und Android sowie in der Mac-App, die du von casama.ai oder aus dem Mac App Store lädst. Nachdem du mit einem Passkey oder deinem Passwort entsperrt hast, bietet die App an, sie einzurichten (oder nutze **Admin → Security**). Das Gerät erzeugt in seinem Sicherheitschip einen Schlüssel, der nur nach Face ID, Touch ID, einem Fingerabdruck oder dem Gerätecode bzw. -passwort funktioniert; er signiert eine einmalige Challenge deines Servers, der sie mit der öffentlichen Hälfte des Schlüssels prüft. Der private Schlüssel verlässt das Gerät nie. Geräte werden unter **Admin → Security** aufgeführt und lassen sich dort entfernen. Eine Mac-App, die du selbst ohne Apple-Signatur baust, kann einen solchen Schlüssel nicht halten und bietet das daher nicht an.
- **Verify with a passkey** (mit einem Passkey bestätigen), wo die App deine Passkeys nutzen kann (im Web und in den Apps für iPhone und Android auf Servern, deren Passkeys für `casama.ai` gelten): eine Abfrage per Face ID, Fingerabdruck oder Gerätecode.
- **Eine Admin-PIN** aus 6 Ziffern, festgelegt unter **Admin → Security**. Sie wird auf deinem Server als gesalzener Hash gespeichert, nie auf dem Gerät, und bestätigt nur ein Gerät, das schon angemeldet ist. Offensichtliche PINs (000000, 123456, 121212 und Ähnliche) werden abgelehnt. Fünf falsche PINs hintereinander schalten sie ab und schicken dir eine E-Mail; leg danach eine neue fest. Das Festlegen, Ändern oder Entfernen der PIN oder das Hinzufügen eines Telefons erfordert Face ID auf einem schon eingerichteten Telefon, einen Passkey oder dein Passwort, nie die PIN.

Jeder dieser Wege zählt als beide Schritte, auch bei einem Konto mit Authenticator-App. Der Server vermerkt die Prüfung in der Sitzung, mit der du angemeldet bist (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` und `/v1/admin/checks/pin`), und sie zählt nur für diese Sitzung wie eine frische Anmeldung. Dein Passwort ist der Rückfall, gefolgt vom Code der Authenticator-App, wenn das Konto die Anmeldung in zwei Schritten nutzt.

Die API verlangt unabhängig davon für Admin-Lesezugriffe eine Anmeldung aus den letzten fünf Minuten und für Änderungen aus der letzten Minute, dazu den Code des zweiten Schritts, wenn das Konto eine Authenticator-App hat. Das Erneuern von Tokens verlängert diese Fenster nicht, daher bittet selbst eine aktive Konsole gelegentlich um eine erneute Bestätigung. Dieselbe Ein-Minuten-Prüfung gilt für das Freigeben von Aktionen des Admin-Bots, für das Erstellen eines Codes zum Scannen und Anmelden als Inhaber der Instanz und für das Ändern einer Galerie-Anfrage. Aufrufer über API und CLI müssen sich erneut authentifizieren, wenn sie `admin_reauthentication_required` oder `admin_confirmation_required` (HTTP 403) erhalten. Eigene Authentifizierungs-Hooks müssen die signierten Authentifizierungsmethoden `amr` samt Zeitstempeln und den Claim `aal` erhalten; fehlt der Nachweis, wird abgelehnt, auch wenn das Token selbst gerade erst ausgestellt wurde. Die Übersicht nur für Inhaber, über die man die Konsole in den Einstellungen findet, bleibt mit der normalen Sitzung verfügbar; ihre aggregierten Zahlen zur Instanz bleiben ohne Entsperren sichtbar.

1. Öffne die Casama-App und richte sie auf deinen Server (siehe nächster Abschnitt).
2. Lege ein Konto mit E-Mail und Passwort an.
3. Hol dir deine Lizenz: siehe [Deine Lizenz holen](#get-your-license).
4. Füge einen Modellschlüssel (oder einen lokalen Modell-Endpunkt) hinzu und erstelle deinen ersten Bot.

Ein neuer Server verschickt keine E-Mails, fang also mit einem Passwort an: Anmeldelinks per E-Mail brauchen [SMTP](/self-hosting/configuration#email). Neue Konten werden automatisch bestätigt, bis du die E-Mail-Bestätigung einschaltest.

Um die Inhaber stattdessen ausdrücklich festzulegen, setze `INSTANCE_ADMIN_EMAILS` in `.env` in deinem Installationsordner auf eine kommagetrennte Liste von E-Mail-Adressen und führe dann `casama selfhost up` aus.

## Deine Lizenz holen

Solange er keine Lizenz hat, ist ein neuer Server im Einrichtungsmodus: Du kannst dich anmelden, seinen Status prüfen und eine Lizenz eingeben. Sonst funktioniert noch nichts.

- **Privat:** Öffne die mit deinem Server verbundene Casama-App und melde dich mit deinem Casama-Konto an, wenn sie nach deiner kostenlosen privaten Lizenz fragt, oder führe `casama selfhost license personal` auf dem Server aus.
- **Business- oder Testlizenz:** Gib den Schlüssel ein, den du bekommen hast.

Siehe [Lizenzen](/self-hosting/licenses).

## Apps und CLI verbinden

**In der App** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Tippe auf dem Anmeldebildschirm auf **Weitere Optionen**.
2. Tippe auf den Chip **Server**, der den aktuellen Server zeigt.
3. Gib die Adresse deines Servers ein, zum Beispiel `https://casama.example.com`, und tippe auf **Verbinden**.

Die App merkt sich die Adresse. Erreicht sie keinen Server, bietet der Fehlerbildschirm auch **Anderen Server verwenden** an.

**Mit der CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Du kannst die Adresse auch für einen einzelnen Befehl mit der globalen Option `--api` angeben (`casama --api https://casama.example.com login --email you@example.com`) oder `CASAMA_API_URL` setzen.

## Absicherung für die Produktion

### gVisor für Computer nutzen

gVisor (`runsc`) gibt jedem Computer eine eigene Kernel-Grenze. Installiere es auf dem Linux-Host und registriere es bei Docker (siehe die Dokumentation von gVisor), dann prüfe, ob Docker es aufführt:

```sh
docker info | grep -i runsc
```

Eine Erstinstallation übernimmt es automatisch. Bei einer bestehenden Installation setzt du es selbst:

1. Setze in `.env` in deinem Installationsordner `SANDBOX_RUNTIME=runsc`.
2. Führe `casama selfhost up` aus.

Neue Computer starten unter gVisor. Laufende Computer behalten ihre Runtime, bis sie schlafen und aufwachen.

Ohne gVisor nutzen Computer die Standard-Runtime von Docker (runc) zusammen mit den anderen Schutzmaßnahmen: ein Benutzer ohne Root-Rechte, ein schreibgeschütztes Root-Dateisystem, keine Capabilities, `no-new-privileges`, Netzwerke pro Computer, der Egress-Proxy und Ressourcenlimits.

### Computer auf einem zweiten Host betreiben

Halte bei öffentlichen Servern nicht vertrauenswürdigen Code und den Docker-Socket von der Maschine fern, auf der deine Daten liegen. Betreibe Supervisor, Egress-Proxy und TURN-Relay auf einem zweiten Host und richte API und Worker über ein privates Netzwerk oder WireGuard darauf. Siehe [Computer auf einem separaten Host betreiben](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Erlaube eingehend nur 80/tcp, 443/tcp und 3478 (UDP und TCP). Erlaube 8790/tcp nur, wenn du die Seiten auf einem Port auslieferst.
- Lass Grafana auf der Loopback-Schnittstelle und erreiche es über einen SSH-Tunnel.
- Stell den Supervisor (8788), den internen Port der API (8787) oder Postgres nie ins Internet.
- Von Docker veröffentlichte Ports umgehen manche Host-Firewalls (zum Beispiel ufw). Prüfe von einer anderen Maschine aus, dass nur die Ports oben antworten.

### Weitere Prüfungen

- Liefere die Seiten von einer eigenen Domain aus, damit die Seiten der Bots nie einen Origin mit Casama teilen. Siehe [Seiten](/self-hosting/configuration#core-and-urls).
- Schalte die E-Mail-Bestätigung ein und richte [SMTP](/self-hosting/configuration#email) ein.
- Beschränke mit `DISABLE_SIGNUP` oder der [Zulassungsliste für Registrierungen](/self-hosting/configuration#sign-ups-and-allowlists), wer sich registrieren kann.
- Richte [verschlüsselte Backups](/self-hosting/operations#back-up-your-server) ein und kopiere sie von der Maschine weg.
- Erwäge die [Verschlüsselung ruhender Daten](/self-hosting/configuration#encryption-keys) für Workspace-Inhalte.
- Halte `COMPUTER_HOST_MEMORY_GB` auf einem Wert, den die Maschine verkraftet. Siehe [Serverkapazität](/self-hosting/operations#server-capacity).

## Nicht in diesem Release

Ein Helm-Chart für Kubernetes ist für ein späteres Release geplant. Derzeit wird der Server mit Docker Compose installiert.

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Lizenzen](/self-hosting/licenses)
- [Updates und Rollback](/self-hosting/updates)
- [Konfiguration](/self-hosting/configuration)
- [Betrieb](/self-hosting/operations)
- [Fehlerbehebung](/self-hosting/troubleshooting)
