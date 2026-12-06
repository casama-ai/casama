# Fehlerbehebung

Probleme, auf die du beim Betrieb deines eigenen Casama-Servers stoßen kannst, jeweils mit Symptom, Ursache und Lösung. Die meisten beginnen mit denselben zwei Befehlen:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Inhaber der Instanz können den Zustand jedes Dienstes auch unter Einstellungen → Admin console prüfen.

## Lizenz

### „license_required“

**Ursache:** Der Server hat noch keine Lizenz und ist daher im Einrichtungsmodus.

**Lösung:** Melde dich in der mit dem Server verbundenen App mit deinem Casama-Konto an, um eine private Lizenz zu bekommen, oder gib einen Business-Schlüssel ein. Auf dem Server führst du für eine private Lizenz `casama selfhost license personal` aus. Siehe [Lizenzen](/self-hosting/licenses).

### „license_expired“

**Ursache:** Die Lizenz ist vor mehr als 14 Tagen abgelaufen, daher stoppen neue Bot-Läufe. Deine Daten sind weiterhin da, zum Lesen, Exportieren und Sichern.

**Lösung:** Stell sicher, dass der Server `api.casama.ai` erreicht, damit sich ein persönlicher oder Testschlüssel erneuern kann, oder gib einen neuen Schlüssel ein.

### „license_seats“

**Ursache:** Für ein weiteres Mitglied braucht es mehr Plätze. Eine private Lizenz hat ein Mitglied.

**Lösung:** Hol dir eine [Business-Lizenz](/self-hosting/licenses#business) mit genug Plätzen oder entferne ein Mitglied.

### Die Lizenz erneuert sich nicht mehr

**Ursache:** Der Server erreicht `api.casama.ai` nicht, oder die Lizenz ist umgezogen: Du hast dich auf einem anderen Computer für eine private Lizenz angemeldet.

**Lösung:** Prüfe ausgehendes HTTPS. Um diesen Server wieder zu nutzen, hol dir auf ihm eine private Lizenz; sie zieht zurück.

## Installation

### „Docker is not running (or this user cannot use it)“

**Ursache:** Der Docker-Daemon läuft nicht, oder dein Benutzer darf ihn nicht nutzen.

**Lösung:** Starte Docker (`sudo systemctl start docker` oder öffne Docker Desktop). Füge unter Linux deinen Benutzer zur Gruppe `docker` hinzu (`sudo usermod -aG docker $USER`), melde dich ab und wieder an und prüfe mit `docker info`.

**In der geführten Einrichtung der Mac-App** (Casama auf diesem Mac einrichten) wartet der Docker-Schritt, bis `docker info` antwortet. Wenn es länger als eine Minute dauert:

- Halte in der Menüleiste Ausschau nach dem Wal von Docker. Docker ist bereit, sobald sich der Wal nicht mehr bewegt.
- Zeigt Docker ein Fenster, in dem du die Bedingungen akzeptieren sollst, erledige das zuerst. Die Anmeldung bei Docker ist optional.
- Führe `docker info` im Terminal aus. Gibt es eine Server-Version aus, drück in der App **Erneut prüfen**. Gibt es einen Fehler aus, beende Docker über sein Menü, öffne es erneut und warte auf den Wal.
- OrbStack und Colima funktionieren auch: Starte sie und stell sicher, dass `docker info` antwortet.

### „Docker Compose v2 is needed“

**Ursache:** Nur das alte `docker-compose` (v1) ist installiert oder gar kein Compose.

**Lösung:** Installiere das Docker-Compose-Plugin, damit `docker compose version` funktioniert, und führe den Installer erneut aus.

### „Couldn't pull the images“

**Ursache:** Kein Internetzugang, oder die Registry hat anonyme Pulls gedrosselt. Die Images von Supabase kommen von `public.ecr.aws`, das nur wenige anonyme Pulls gleichzeitig erlaubt. Der Installer zieht bereits nur zwei gleichzeitig und versucht es fünfmal.

**Lösung:** Warte ein paar Minuten und führe die Installation erneut aus. Fertig heruntergeladene Images bleiben erhalten.

### „Warning: less than 8 GB of memory“

**Ursache:** Die Maschine hat weniger Arbeitsspeicher, als Casama für ein paar Computer braucht.

**Lösung:** Die Installation läuft weiter, aber Computer starten womöglich nicht. Nimm eine größere Maschine, senke `COMPUTER_MEMORY_MB` oder betreibe die Computer woanders (siehe [Computer-Anbieter](/self-hosting/computers)).

### „The API did not become ready“

**Ursache:** Etwas im Stack ist nicht innerhalb von drei Minuten gestartet. Die üblichen Verdächtigen: der Dienst `migrate`, Supabase Auth oder die API, die an einer falschen Einstellung abstürzt.

**Lösung:**

1. Prüfe, welche Dienste nicht laufen: `casama selfhost status`.
2. Lies ihre Logs: `casama selfhost logs migrate api auth`.
3. Schreibt `api` `Invalid environment: <NAME>: ...` ins Log, korrigiere diese Einstellung in `.env` und führe `casama selfhost up` aus.
4. Schreibt `migrate` `Auth/Realtime schemas did not appear` ins Log, sieh dir den nächsten Eintrag an.

### Migrationen warten und schlagen dann mit „Auth/Realtime schemas did not appear“ fehl

**Ursache:** `migrate` wartet bis zu vier Minuten darauf, dass Supabase Auth und Realtime ihre Datenbankschemas anlegen, bevor es die Migrationen von Casama einspielt. Stürzen Auth oder Realtime immer wieder ab, erscheinen sie nie.

**Lösung:** Lies `casama selfhost logs auth realtime` und behebe, was dort gemeldet wird (der nächste Eintrag behandelt den häufigsten Fall). Führe dann `casama selfhost up` aus; `migrate` läuft erneut und spielt nur Migrationen ein, die es noch nicht eingespielt hat (erfasst in `public.casama_migrations`).

### Supabase Auth startet nicht

**Symptom:** `auth` startet immer wieder neu; die Anmeldung schlägt mit einem Gateway-Fehler fehl.

**Ursache:** Meist eines von beiden:

- `SIGNUP_HOOK_URI` ist eine einfache `http://`-Adresse. Supabase Auth akzeptiert nur `https://`-Hook-URLs (einfaches http nur auf localhost und `host.docker.internal`) und startet sonst nicht, selbst wenn der Hook aus ist.
- `SAML_PRIVATE_KEY` liegt im Format PKCS#8 vor. Auth braucht PKCS#1. Installer vor November 2026 haben PKCS#8 geschrieben.

**Lösung:** Führe `./install.sh` erneut aus: Es wandelt den SAML-Schlüssel um und lässt den Rest von `.env` in Ruhe. Setze `SIGNUP_HOOK_URI` auf leer (der Installer füllt es aus) oder auf `https://<your domain>/hooks/auth/before-user-created`. Führe dann `casama selfhost up` aus.

### Ich habe den Installer erneut mit `--domain` ausgeführt, aber die Adresse hat sich nicht geändert

**Ursache:** Wenn `.env` existiert, behält der Installer sie. `--domain`, `--local` und `--http-port` gelten nur beim ersten Lauf.

**Lösung:** Bearbeite die Adresseinstellungen in `.env` selbst. Siehe [Grundlagen und URLs](/self-hosting/configuration#core-and-urls).

### Caddy bekommt kein Zertifikat

**Symptom:** Der Browser zeigt einen TLS-Fehler; `casama selfhost logs caddy` zeigt ACME-Fehler.

**Ursache:** Die Domain zeigt noch nicht auf den Server, oder die Ports 80 und 443 sind aus dem Internet nicht erreichbar.

**Lösung:** Prüfe den DNS-Eintrag (`dig +short casama.example.com`) und deine Firewall und führe dann `docker compose --env-file .env --env-file images.env restart caddy` aus. Hinter einem anderen Proxy, der TLS terminiert, setze `CASAMA_SITE=:80` (siehe [Hinter einem anderen Proxy](/self-hosting/configuration#behind-another-proxy)).

## Zustandsprüfungen

### Die Startseite sagt „Casama is running“, aber die App kann sich nicht anmelden

**Ursache:** Dieser Hinweis bedeutet, dass Caddy läuft, die Web-App aber nicht installiert ist; sie beantwortet nur die Startseite. Andere Pfade zeigen den echten Status.

**Lösung:** Prüfe die API direkt:

```sh
curl -i https://casama.example.com/readyz
```

`200` mit `"status":"ok"` heißt, API und Datenbank sind in Ordnung. Ein `503` mit `"degraded"` heißt, die API erreicht die Datenbank nicht: Prüfe `casama selfhost logs db api`. Ein `502` mit „Casama isn't ready yet“ heißt, Caddy erreicht diesen Dienst nicht.

## Anmeldung und E-Mail

### Bestätigungs- und Anmelde-E-Mails kommen nie an

**Ursache:** Supabase Auth verschickt E-Mails nur über SMTP, und ein neuer Server hat keines. Neue Konten werden automatisch bestätigt (`EMAIL_AUTOCONFIRM=true`), daher funktionieren Passwörter, aber Anmeldelinks, Codes und Passwort-Resets per E-Mail nicht.

**Lösung:** Setze `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` und `SMTP_ADMIN_EMAIL` (siehe [E-Mail](/self-hosting/configuration#email)) und führe dann `casama selfhost up` aus. Zustellprobleme siehst du in `casama selfhost logs auth`.

### E-Mail-Links öffnen eine Seite, die es nicht gibt

**Ursache:** Ältere Compose-Dateien bauten die Links von Auth als `<address>/verify`, aber Auth wird unter `/auth/v1` ausgeliefert. Oder die Links landen auf der Adresse der API, obwohl du deine Web-App erwartet hast.

**Lösung:** Aktualisiere: Die mitgelieferte Compose-Datei schickt Links jetzt an `<address>/auth/v1/verify`. Damit Personen nach dem Öffnen eines Links in deiner Web-App landen, setze `AUTH_SITE_URL` auf deren Adresse (siehe [E-Mail](/self-hosting/configuration#email)) und führe dann `casama selfhost up` aus.

### Einladungen zeigen einen Code, statt eine E-Mail zu senden

**Ursache:** Weder SMTP (`SMTP_HOST`) noch Resend (`RESEND_API_KEY`) ist eingerichtet, daher kann Casama keine E-Mails senden.

**Lösung:** Gib den Code an die Person weiter oder setze die SMTP-Einstellungen (oder `RESEND_API_KEY`) und `EMAIL_FROM` und starte dann neu.

### Jede Registrierung wird mit „limited to approved email addresses“ abgelehnt

**Ursache:** `SIGNUP_ALLOWED_EMAILS` enthält diese E-Mail-Adresse oder ihre Domain nicht. Kann sich überhaupt niemand registrieren, fehlt `AUTH_HOOK_SECRET` oder unterscheidet sich zwischen Auth und der API; ohne gültiges Geheimnis lehnt eine Zulassungsliste alle ab.

**Lösung:** Prüfe die Liste und dass `SIGNUP_HOOK_ENABLED=true` und `AUTH_HOOK_SECRET=v1,whsec_...` gesetzt sind, und führe dann `casama selfhost up` aus.

### Niemand hat die Admin-Konsole

**Ursache:** Inhaber der Instanz ist das erste Konto, sofern `INSTANCE_ADMIN_EMAILS` nicht gesetzt ist. Ist es gesetzt, sind nur diese E-Mail-Adressen Inhaber.

**Lösung:** Setze `INSTANCE_ADMIN_EMAILS=you@example.com` und führe `casama selfhost up` aus.

## Die App erreicht den Server nicht

### „Verbindung nicht möglich“ in der App oder CLI

**Ursache:** Die App oder CLI zeigt auf die falsche Adresse, oder der Server ist von diesem Gerät aus nicht erreichbar. `--local`-Server antworten nur auf der Maschine, auf der sie laufen; installiere mit `--lan`, um einen von anderen Geräten in deinem Netzwerk zu erreichen (siehe [Aus deinem lokalen Netzwerk erreichen](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Lösung:**

1. Tippe in der App auf **Weitere Optionen** → den Chip **Server** (oder **Anderen Server verwenden**) und prüfe die Adresse, einschließlich `https://`.
2. Prüfe in der CLI `casama config` und setze die Adresse mit `casama config --api-url <address>`.
3. Öffne auf dem Gerät `<address>/healthz` in einem Browser. Es sollte `{"status":"ok"}` zurückgeben.

### Die Web-App auf einer anderen Domain bekommt CORS-Fehler

**Ursache:** In Produktion erlaubt die API Browser-Aufrufe nur von ihrer öffentlichen Adresse und den Origins in `CORS_ORIGINS`.

**Lösung:** Füge den Origin der Web-App hinzu, zum Beispiel `CORS_ORIGINS=https://app.example.com`, und führe dann `casama selfhost up` aus. Die nativen Apps und die CLI brauchen das nicht.

### Links auf die Seiten der Bots zeigen auf `localhost:8790`

**Ursache:** Seiten werden von einem eigenen Origin ausgeliefert, und `CASAMA_PAGES_URL` ist standardmäßig `http://localhost:8790`.

**Lösung:** Gib den Seiten mit `CASAMA_PAGES_SITE` und `CASAMA_PAGES_URL` eine eigene Domain (siehe [Grundlagen und URLs](/self-hosting/configuration#core-and-urls)).

### OAuth-Verbindungen, gehostetes MCP oder Agent-zu-Agent-Aufrufe liefern 502 oder die Web-App

**Ursache:** Caddy leitet nur die Pfade im Matcher `@api` der `Caddyfile` in deinem Installationsordner an die API weiter; alles andere geht an die Web-App. Älteren Caddyfiles fehlten einige von `/oauth/*` (das Weiterleitungsziel für App-Verbindungen), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` und `/telephony/*`.

**Lösung:** Aktualisiere (`casama selfhost update`) oder füge die fehlenden Pfade selbst zum Matcher `@api` hinzu, zum Beispiel `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Starte dann Caddy neu: `docker compose --env-file .env --env-file images.env restart caddy`.

### Nicht angemeldete Anfragen bekommen hinter einem Tunnel „rate_limited“

**Ursache:** Hinter einem Tunnel auf derselben Maschine (zum Beispiel Cloudflare Tunnel) erreicht jede Anfrage Caddy von der Adresse des Tunnels, daher teilen sich alle nicht angemeldeten Aufrufer ein Rate-Limit.

**Lösung:** Setze `TRUSTED_CLIENT_IP_HEADER` auf den Header, der die echte Adresse des Aufrufers trägt (`cf-connecting-ip` bei Cloudflare), und führe dann `casama selfhost up` aus.

## Computer

### Bots sagen, sie hätten keinen Computer

**Ursache:** API oder Worker erreichen den Supervisor nicht, oder er ist nicht eingerichtet. Die Admin-Konsole zeigt „Sandbox supervisor: Not configured“ oder einen fehlerhaften Zustand.

**Lösung:** Prüfe `casama selfhost logs supervisor`. Der Supervisor startet nicht ohne `SUPERVISOR_TOKEN` (mindestens 16 Zeichen), `COMPUTER_TOKEN_SECRET` und `EGRESS_CONTROL_TOKEN`; führe `./install.sh` erneut aus, um fehlende generierte Einstellungen zu ergänzen. Schreibt er `DEFAULT_PROVIDER=<name> isn't configured on this supervisor` ins Log, füge die Einstellungen dieses Anbieters hinzu oder entferne `DEFAULT_PROVIDER`.

### Ein Computer startet nicht

**Ursache:** Häufige Gründe:

- Das Computer-Image fehlt. Die Installation zieht das Headless-Image; das Desktop-Image nur mit `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` ist gesetzt, aber gVisor ist nicht installiert oder nicht bei Docker registriert.
- Dem Host fehlt Arbeitsspeicher oder Festplattenplatz.

**Lösung:**

1. Prüfe die Images: `docker images | grep computer-`. Das Desktop-Image holst du mit `./install.sh --with-desktop`.
2. Prüfe `docker info | grep -i runsc`. Fehlt es, setze `SANDBOX_RUNTIME=` (leer) und führe `casama selfhost up` aus, oder installiere gVisor.
3. Prüfe `free -h` und `df -h` sowie die Logs des Supervisors.

### „Der Computer war nicht erreichbar“

**Ursache:** Die API antwortet mit `503` und `computer_unavailable`, wenn sie einen Computer nicht erreicht, zum Beispiel während er stoppt, neu startet oder aufwacht, oder wenn der Supervisor nicht läuft. Ein persönlicher Computer, dessen Desktop-App nicht verbunden ist, antwortet stattdessen mit `409` und `device_offline`.

**Lösung:** Warte einen Moment und versuch es erneut. Passiert es immer wieder, prüfe `casama selfhost logs supervisor` und `docker ps --filter name=casama-c-`.

### Ein Computer erreicht eine Website nicht

**Ursache:** Der Egress-Proxy sperrt private, Loopback-, Link-Local-, CGNAT- und reservierte Adressen sowie alles in `EGRESS_BLOCKED_CIDRS`. Verkehr außer HTTP (zum Beispiel SSH) hat keinen Weg nach draußen.

**Lösung:** Prüfe `casama selfhost logs egress`, wo jede abgelehnte Verbindung protokolliert wird. Dienste in deinem LAN sind für Computer absichtlich nicht erreichbar; `OUTBOUND_ALLOW_CIDRS` gilt nur für API und Worker.

### Bots erreichen Ollama oder einen anderen Dienst in meinem Netzwerk nicht

**Ursache:** Die ausgehenden Aufrufe des Servers sperren private Adressen, sofern du sie nicht erlaubst. Unter Linux wird `host.docker.internal` in den Containern standardmäßig nicht aufgelöst.

**Lösung:** Setze `OUTBOUND_ALLOW_CIDRS` auf das Netzwerk (zum Beispiel `192.168.1.0/24`), führe `casama selfhost up` aus und nutze die LAN-Adresse des Hosts in der Basis-URL der Zugangsdaten.

### Die Server von Plugins starten nicht auf dem Computer

**Symptom:** Die Installation eines Plugins mit lokalen (stdio-)Servern schlägt fehl, oder seine Tools erscheinen nie.

**Ursache:** Plugin-Server laufen im Computer des Bots und werden von `computerd` gestartet. Ein Computer, der noch ein Image von vor deinem Update hat, hat ein älteres `computerd`, das sie nicht ausführen kann. Gehostete Templates und Snapshots aus älteren Images haben dasselbe Problem.

**Lösung:** Führe `casama selfhost update` aus, damit die Computer-Images zu deinem Server passen, und lass den Computer dann schlafen und aufwachen oder starte ihn aus der App neu. Baue bei gehosteten Anbietern deine Templates oder Snapshots aus den neuen Images neu.

### Viele alte Computer-Container laufen noch

**Ursache:** Der Supervisor erstellt Computer außerhalb von Compose, daher lässt `casama selfhost down` sie stehen. Der Worker stoppt untätige Computer nach 5 Minuten, aber nur, solange er läuft.

**Lösung:** Starte den Stack mit `casama selfhost up` wieder. So siehst du sie: `docker ps --filter name=casama-c-`.

## Live-Ansicht

### Die Live-Ansicht bleibt bei „Verbinde…“ hängen

**Ursache:** Zuschauende erreichen den Bildschirm des Computers nur über das TURN-Relay auf Port 3478. Meist blockiert eine Firewall den Port, oder `TURN_PUBLIC_HOST` nennt einen Host, den Zuschauende nicht erreichen (zum Beispiel `localhost` auf einem Server).

**Lösung:**

1. Öffne 3478 für UDP und TCP in der Firewall des Servers und in jeder Cloud-Sicherheitsgruppe.
2. Prüfe, ob `TURN_PUBLIC_HOST` in `.env` vom Gerät des Zuschauers aus zum Server aufgelöst wird.
3. Prüfe die Zeile „Live view relay“ in der Admin-Konsole und `casama selfhost logs turn`.
4. Stell sicher, dass der Computer das Desktop-Image nutzt.

Netzwerke, die sowohl UDP als auch Port 3478 blockieren, können die Live-Ansicht nicht nutzen: Das mitgelieferte Relay bietet kein TLS auf 5349. Bei gehosteten Anbietern muss das Relay aus dem Internet erreichbar sein.

### Unterwegs zeigt die Live-Ansicht Screenshots

**Ursache:** Der Server läuft auf deinem eigenen Computer, und du hast ihn über seine Casama Link-Adresse erreicht. Das Relay des Servers sitzt hinter deinem Router, daher läuft Live-Video unterwegs über ein Relay bei Casama Cloud, das ab dem Abo Plus dabei ist. Ohne das siehst du den Bildschirm etwa einmal pro Sekunde.

**Lösung:**

1. Führe `casama selfhost remote status` aus oder öffne **Einstellungen → Casama Link**. Dort steht, ob die Live-Ansicht abseits des Computers enthalten ist.
2. Ist sie enthalten und du siehst trotzdem Screenshots, starte den Stack einmal neu (`casama selfhost up`), damit der Container `turn` mit der Weiterleitung an das Relay beginnt, und suche in `casama selfhost logs turn` nach „forwarding port 3479“.
3. Der Computer eines Bots, der bereits gestreamt hat, wird mit dem Relay neu gestartet, wenn zum ersten Mal jemand von unterwegs zusieht. Schließ die Live-Ansicht und öffne sie erneut.

## Fernzugriff (Casama Link)

Fang hiermit an:

```sh
casama selfhost remote status
```

Es prüft den Weg, den die Anfrage eines Telefons nimmt, vom fernen Ende zurück: den Eintrag deines Servers bei Casama Cloud, den `connector` auf deinem Computer und die Adresse, wie die Außenwelt sie sieht. Der Casama Link-Bildschirm in der App zeigt dasselbe, mit **Erneut prüfen**.

### „Lege zuerst dein Konto auf diesem Server an“

**Ursache:** Der Fernzugriff schließt die Registrierung, und solange kein Konto existiert, gehört der Server der ersten Person, die sich registriert.

**Lösung:** Öffne die App auf dem Computer, registriere dich auf deinem Server und schalte dann den Fernzugriff ein.

### „Der Server läuft nicht“

**Ursache:** `remote on` prüft zuerst die Konten des Servers in seiner Datenbank, und der Stack läuft nicht.

**Lösung:** `casama selfhost up`, dann erneut versuchen.

### „Dieser Server hat schon eine öffentliche Adresse“

**Ursache:** `CASAMA_PUBLIC_URL` des Servers ist eine `https://`-Adresse, die nicht diese Maschine ist: eine Domain oder ein eigener Tunnel. Adressen von Casama Link sind für Server ohne eine solche.

**Lösung:** Um ihn zu erreichen, musst du nichts tun. Für Benachrichtigungen in den Apps aus den Stores führe `casama selfhost remote link` aus.

### „Diese Casama Cloud vergibt keine Adressen“

**Ursache:** Die Casama Cloud, mit der sich der Server verknüpft (`CASAMA_CLOUD_URL`, `--cloud` oder `https://api.casama.ai`), betreibt keine Adressen von Casama Link.

**Lösung:** Prüfe die angegebene Adresse. Eine Casama Cloud, die du selbst betreibst, braucht die Einstellungen `CASAMA_LINK_*`, die unter [Einstellungen, die nur Casama Cloud nutzt](/self-hosting/configuration#settings-only-casama-cloud-uses) aufgeführt sind.

### „Der Casama Cloud-Schlüssel dieses Servers kann keine Adresse halten“

**Ursache:** `CASAMA_CLOUD_KEY` ist ein Schlüssel für Cloud-Computer und Credits, erstellt auf dem Abrechnungsbildschirm von Casama Cloud. Er hat keinen Scope `remote_access`.

**Lösung:** Führe `casama selfhost remote on --relink` aus, um einen verknüpften Schlüssel zu bekommen. Der ersetzt den alten Schlüssel; um Cloud-Computer und Credits zu behalten, nutze einen Schlüssel mit allen vier Scopes. Siehe [Ein Schlüssel pro Server](/self-hosting/casama-link-cloud#_2-configure-your-server).

### „That code ran out before it was approved“

**Ursache:** Ein Verknüpfungscode gilt 15 Minuten.

**Lösung:** Führe den Befehl erneut aus (oder wähle erneut **Auf deinem Telefon nutzen**) und gib den neuen Code frei. Nur ein Inhaber oder Admin des Workspace von Casama Cloud kann ihn freigeben.

### „Dein Abo verbindet 1 Server“

**Ursache:** Der Workspace von Casama Cloud hat schon so viele Server verknüpft, wie sein Abo erlaubt.

**Lösung:** Entferne in diesem Workspace einen Server, den du nicht mehr nutzt (**Einstellungen → Abrechnung**, dann **Kosten nach Server, Casama Link-Server und Schlüssel**, dann **Verknüpfte Server**), oder verknüpfe diesen mit `casama selfhost remote on --relink` mit einem anderen Workspace.

### Der Connector ist nicht verbunden

**Symptom:** „Die Adresse ist eingerichtet, aber der Connector dieses Servers hat sie noch nicht erreicht“, oder die App sagt „Dieses Netzwerk blockiert die Verbindung.“

**Ursache:** Der Container `connector` erreicht Cloudflare über den ausgehenden Port 7844, TCP und UDP. Ein VPN, ein Firmennetzwerk oder eine strenge Firewall blockiert ihn oft.

**Lösung:**

1. `casama selfhost logs connector` zeigt, was er versucht hat.
2. Schalte das VPN aus oder erlaube ausgehend 7844 und warte eine Minute.
3. Steht in den Logs, dass er auf das Tunnel-Geheimnis wartet, prüfe `casama selfhost logs api` auf Zeilen mit `casama link:`. Die API holt das Geheimnis beim Start von Casama Cloud und meldet sich jede Stunde.

### „Der Connector läuft nicht“

**Ursache:** Der Container `connector` ist nicht da, meist weil der Stack ohne das Profil `link` gestartet wurde.

**Lösung:** Starte ihn mit `casama selfhost up` (das das Profil hinzufügt, solange der Fernzugriff an ist) oder führe `./install.sh` erneut aus. Mit einfachem Compose fügst du `--profile link` hinzu.

### Der Connector ist verbunden, aber die Adresse antwortet nicht

**Ursache:** Eine neue Adresse kann eine Minute brauchen. Danach liegt es meist daran, dass Caddy oder die API nicht laufen.

**Lösung:** `casama selfhost status`, dann `casama selfhost logs caddy api`.

### „Die Adresse dieses Servers hat sich geändert“

**Ursache:** Casama Cloud hat dem Server eine andere Adresse gegeben als die in seiner `.env`. Der Server betreibt den Tunnel nicht für eine Adresse, die seine Anmeldelinks und Webhooks nicht nutzen.

**Lösung:** Führe `casama selfhost remote on` erneut aus, damit der Stack mit der neuen Adresse eingerichtet wird.

### Das Telefon sagt „Dein Server ist offline“ oder „Dein Casama-Server ist nicht erreichbar“

**Ursache:** „Dein Server ist offline“ heißt, Cloudflare hat geantwortet, der Computer hinter der Adresse aber nicht: Er schläft, ist aus oder ohne Internet, oder der Stack läuft nicht. „Dein Casama-Server ist nicht erreichbar“ heißt, es hat überhaupt nichts geantwortet, oft weil das Telefon selbst offline ist.

**Lösung:** Weck den Computer auf und prüfe `casama selfhost status`. Die App prüft alle 10 Sekunden erneut und verbindet sich von selbst wieder. Schalte auf einem Mac auf dem Casama Link-Bildschirm **Diesen Mac wach halten, solange er am Strom hängt** ein.

### Die App auf dem Computer hat mich nach dem Einschalten abgemeldet

**Ursache:** Die App auf dem Computer des Servers selbst sollte weiter die lokale Adresse nutzen. Dafür braucht es `CASAMA_LOCAL_URL` in `.env`, das `casama selfhost remote on` setzt.

**Lösung:** Prüfe, dass `CASAMA_LOCAL_URL` gesetzt ist (zum Beispiel `http://localhost:8080`) und dass der Server der App diese Adresse ist, nicht die öffentliche.

### Benachrichtigungen kommen auf dem Telefon nicht an

**Ursache:** Nur verknüpfte Server erreichen die Apps aus den Stores, und nur, wenn der Server keinen eigenen Firebase-Schlüssel hat: Ein `FCM_SERVICE_ACCOUNT` aus einem anderen Firebase-Projekt erreicht sie nicht. Ein Server, dessen Schlüssel Casama Cloud abgelehnt hat, sendet nicht mehr darüber, bis der Server neu startet.

**Lösung:** Sieh auf dem Casama Link-Bildschirm nach: Benachrichtigungen laufen über Casama Cloud, wenn dort **Private Benachrichtigungen** angeboten wird. Leere `FCM_SERVICE_ACCOUNT`, wenn es einen Schlüssel für ein anderes Projekt enthält, führe `casama selfhost up` aus und suche in `casama selfhost logs worker` nach Zeilen mit `push relay`.

### Casama Cloud hat den Fernzugriff ausgeschaltet

**Ursache:** Der Server wurde aus seinem Workspace entfernt, sein Schlüssel wurde widerrufen oder die Adresse wurde nach einer Meldung gesperrt.

**Lösung:** `casama selfhost remote status` sagt, was davon zutrifft. Entfernt oder widerrufen: Führe `casama selfhost remote on --relink` aus. Gesperrt: Schreib an `security@casama.ai`.

## Backups und Wiederherstellung

### „age is not installed“ (age ist nicht installiert)

**Lösung:** Installiere age (`apt install age` oder `brew install age`) auf der Maschine, die das Backup oder die Wiederherstellung ausführt.

### „This backup is encrypted; pass --identity with your age key file“ (Dieses Backup ist verschlüsselt)

**Lösung:** Führe `casama selfhost restore <folder> --identity backup.key` mit dem privaten Schlüssel aus, der zu einem Empfänger passt, für den das Backup verschlüsselt wurde. „age could not decrypt ... (wrong identity?)“ heißt, der Schlüssel passt nicht.

### `pg_restore` gibt bei einer Wiederherstellung viele Warnungen aus

**Ursache:** Supabase gehören einige Datenbankobjekte, die `pg_restore --clean` nicht löschen oder neu anlegen kann.

**Lösung:** Nicht nötig: Die Daten sind wiederhergestellt. Prüf es, indem du dich anmeldest, sobald der Stack wieder läuft.

### Nach der Wiederherstellung auf einer neuen Maschine schlagen Anmeldung oder verschlüsselte Inhalte fehl

**Ursache:** `restore` stellt `.env` nicht wieder her. Eine neue Installation hat neue Schlüssel erzeugt, daher passen Tokens, das JWT-Geheimnis oder `CONTENT_ENCRYPTION_KEY` nicht mehr zu den Daten.

**Lösung:** Leg die Datei `env` aus dem Backup als `.env` ab, führe `./install.sh` aus (es behält diese Datei) und stell dann erneut wieder her. Siehe [Wiederherstellen](/self-hosting/operations#restore).

### Nach einer Wiederherstellung fehlen die Dateien der Bibliothek

**Ursache:** `casama selfhost backup` archiviert das Volume `library` nicht, und `restore` entpackt `library.tar.gz` aus dem Container für geplante Backups nicht.

**Lösung:** Entpacke `library.tar.gz` selbst in das Volume `library`, zum Beispiel mit einem einmaligen Container, der es einbindet. Siehe [Deinen Server sichern](/self-hosting/operations#back-up-your-server).

### „No install.sh in ...“ (Kein install.sh in …)

**Ursache:** Befehle von `casama selfhost` brauchen deinen Installationsordner. Sie sehen in `--dir` nach, dann in `CASAMA_SELFHOST_DIR`, dann im aktuellen Verzeichnis.

**Lösung:** Gib `--dir /path/to/casama` an oder setze `CASAMA_SELFHOST_DIR`.

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Konfiguration](/self-hosting/configuration)
- [Betrieb](/self-hosting/operations)
- [Computer-Anbieter](/self-hosting/computers)
- [FAQ](/faq)
