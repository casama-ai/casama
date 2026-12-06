# Konfiguration

Jede Einstellung einer Compose-Installation steht in einer Datei: `.env`. Der Installer schreibt sie beim ersten Start mit generierten Geheimnissen und ein paar Standardwerten. Diese Seite listet jede Einstellung auf, die du dort setzen kannst, nach Thema gruppiert, mit Standardwert und Funktion.

`images.env` daneben legt die Images des Releases fest, das du betreibst; Installer und Updates schreiben sie. Unter [Datenbank und Authentifizierung](#database-and-auth) findest du die Einstellungen, die Compose für dich setzt.

## Eine Einstellung ändern

1. Bearbeite `.env`. Schreib pro Zeile ein `NAME=value`. Ein leerer Wert gilt als nicht gesetzt.
2. Übernimm die Änderung:

   ```sh
   casama selfhost up
   ```

   Oder ohne die CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose erstellt jeden Dienst neu, dessen Einstellungen sich geändert haben. Alle Casama-Dienste lesen ihre Einstellungen nur beim Start, daher braucht jede Änderung diesen Schritt. `docker compose restart` reicht nicht: Es startet Container mit ihren alten Einstellungen neu.

::: tip Optionale Profile
`casama selfhost up` nennt kein Compose-Profil außer `link`, das es hinzufügt, solange der Fernzugriff an ist. Wenn du eine Einstellung für Monitoring, Suche, Seiten-PDFs oder Backups geändert hast, gib das Profil mit an: `docker compose ... --profile monitoring up -d`. Docker Compose liest außerdem `COMPOSE_PROFILES` aus der env-Datei, sodass `COMPOSE_PROFILES=monitoring,web` in `.env` sie für jeden Befehl eingeschaltet lässt. Ein erneuter Aufruf von `./install.sh` fügt das Profil `backup` von selbst hinzu, wenn du mit `--backups` installiert hast.
:::

Manche Einstellungen liest der Server, aber die mitgelieferte Compose-Datei gibt sie nicht weiter. Sie stehen unter [Erweiterte Einstellungen](#advanced-settings), zusammen damit, wie du sie hinzufügst.

## Grundlagen und URLs

| Name                     | Standard                         | Funktion                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Vom Installer gesetzt            | Was Caddy ausliefert: eine Domain (`casama.example.com`, automatisches HTTPS) oder `:80` (einfaches HTTP, für `--local` oder hinter einem anderen Proxy).      |
| `CASAMA_PUBLIC_URL`      | Vom Installer gesetzt            | Die öffentliche Adresse, zum Beispiel `https://casama.example.com`. Wird als Adresse für API, App und Supabase sowie für Auth-Weiterleitungen genutzt.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Die Adresse der Web-App, wenn sie auf einem eigenen Host läuft (zum Beispiel `https://app.example.com`). Links in E-Mails und Einladungen führen dorthin, sofern `CASAMA_OPEN_URL` nicht gesetzt ist. |
| `CASAMA_OPEN_URL`        | (leer)                         | Eine Seite, die Links in der installierten App öffnet, sonst in der Web-App (Casama Cloud nutzt `https://casama.ai/open`). Leer: Links führen zur Web-App. |
| `HTTP_PORT`              | `80`                            | Host-Port, auf dem Caddy für HTTP lauscht.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Host-Port, auf dem Caddy für HTTPS lauscht.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Worauf Caddy die Seiten ausliefert: eine eigene Domain (`pages.example.com`, automatisches HTTPS) oder ein Port.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Die öffentliche Adresse der Seiten, genutzt in Links auf die Seiten der Bots. Setze sie passend zu `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Host-Port, den Caddy für die Seiten veröffentlicht.                                                                                                  |
| `CORS_ORIGINS`           | (leer)                         | Weitere Web-Origins, kommagetrennt, die die API aus einem Browser aufrufen dürfen. Die öffentliche Adresse ist immer erlaubt.                       |
| `CHROME_EXTENSION_IDS`   | Die ID von Casama for Chrome         | Erweiterungs-IDs, die die API aus Chrome oder Edge aufrufen dürfen, kommagetrennt. Der Standard lässt Casama for Chrome zu. Füge eine ID hinzu, um deinen eigenen Build zu erlauben. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Lässt Casama for Firefox die API aufrufen. Firefox gibt jeder Installation eine eigene Adresse, daher lässt sie sich nicht per ID auflisten; `false` sperrt sie aus. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Anfragen pro Minute an API und Webhooks, pro angemeldeter Person oder sonst pro IP-Adresse. Casama Link-Endpunkte bekommen das Zehnfache. |
| `UPDATE_CHECK_URL`       | (leer: keine Update-Prüfung)       | Wo die Admin-Konsole nach neuen Releases sucht, im Format der Latest-Release-API von GitHub.                                         |
| `CASAMA_IMAGE_SERVER` und die anderen `CASAMA_IMAGE_*` | Aus dem Release, in `images.env` | Das genaue Image jedes Dienstes, per Digest festgelegt. Updates schreiben sie neu. |
| `CASAMA_ENGINE_VERSION`  | Aus dem Release, in `images.env` | Die Engine-Version, die du betreibst.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Wie lange eine stoppende API laufende Anfragen fertig beantworten lässt, bevor sie sich beendet.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Wenn ein Deploy zuerst die neue API startet und übergibt (SIGUSR2): wie lange die alte noch Sprach- und Telefonanrufe trägt.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Wie lange ein stoppender Worker den aktuellen Schritt jedes Bots fertig werden lässt; Läufe gehen auf dem nächsten Worker weiter.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Die Adresse, auf der die HTTP-, HTTPS- und Seiten-Ports von Caddy lauschen. `--behind-proxy` und `--local` setzen `127.0.0.1`; `--lan` setzt `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (leer: `X-Forwarded-For`)    | Ein Header, den deine Edge mit der Adresse des Aufrufers setzt, für Rate-Limits bei nicht angemeldeten Anfragen. Hinter Cloudflare: `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (leer: Standard von Auth)         | Dasselbe für die Anmeldelimits pro Aufrufer von Supabase Auth. Hinter Cloudflare: `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Präfix der festen Containernamen sowie der Container, Netzwerke und Volumes der Bot-Computer. Ändere es, um zwei Stacks auf einer Maschine zu betreiben. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | Die Seite, die ein QR-Code zur Anmeldung öffnet und die den Code an die App weitergibt. Der Code steht hinter `#`, daher erhält die Seite ihn nie.           |

**Seiten auf eigener Domain.** Die Webseiten der Bots werden von einem separaten Origin ausgeliefert, damit die Skripte einer Seite nie einen Origin mit Casama teilen. Gib ihnen auf einem öffentlichen Server einen eigenen Namen:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Richte den DNS des Namens auf den Server; Caddy holt sich das Zertifikat automatisch.

**Die Adresse nach der Installation ändern.** Ein erneuter Aufruf des Installers ändert die Adresse nicht. Bearbeite diese zusammen und führe dann `casama selfhost up` aus:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Hinter einem anderen Proxy

Wenn ein Load Balancer oder ein anderer Reverse Proxy TLS terminiert:

1. Setze `CASAMA_SITE=:80`, damit Caddy einfaches HTTP ausliefert. `./install.sh --behind-proxy --domain <name>` erledigt das.
2. Lass `CASAMA_PUBLIC_URL` auf der öffentlichen `https://`-Adresse.
3. Leite deinen Proxy auf den HTTP-Port von Caddy (`HTTP_PORT`), einschließlich WebSocket-Upgrades.
4. Setze `HTTP_BIND=127.0.0.1` (der Installer macht das mit `--behind-proxy`). Von Docker veröffentlichte Ports umgehen die Host-Firewall, daher würde `0.0.0.0` einfaches HTTP an alle ausliefern, die die IP des Servers erreichen.
5. Halte Port 3478 (UDP und TCP) für die Live-Ansicht direkt erreichbar und setze `TURN_PUBLIC_HOST` (`--turn-host`) auf einen Namen, der nur per DNS auf den Server zeigt, nicht über den HTTP-Proxy. Die Medien bleiben in coturn, daher muss der Relay-Bereich 49160–49260 nicht offen sein.
6. Ist der Proxy ein Tunnel auf derselben Maschine (zum Beispiel Cloudflare Tunnel), erreicht jede Anfrage Caddy von der eigenen Adresse des Tunnels. Setze `TRUSTED_CLIENT_IP_HEADER` auf den Header, der die echte Adresse trägt (`cf-connecting-ip` bei Cloudflare), sonst teilen sich alle nicht angemeldeten Aufrufer ein Rate-Limit.

## Lizenz

| Name | Standard | Funktion |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` in der Compose-Datei für Self-Hosting | Schaltet die Lizenzprüfung ein. |
| `CASAMA_INSTANCE_ID` | Generiert | Eine zufällige ID für diesen Server. Der Installer schreibt sie einmal; behalte sie. Deine Lizenz ist an sie gebunden. |
| `CASAMA_LICENSE_KEY` | (leer) | Ein Lizenzschlüssel. Die Desktop-App schreibt hier deinen persönlichen Schlüssel hinein. Ein später in der App oder mit `casama selfhost license` gesetzter Schlüssel wird in der Datenbank gespeichert und gewinnt, wenn er neuer ist. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Wo der Server seine Lizenz erneuert. |

Siehe [Lizenzen](/self-hosting/licenses).

## Generierte Geheimnisse

Der Installer generiert sie beim ersten Start. Bearbeite sie auf einem laufenden Server nur, wenn die Tabelle sagt, dass es sicher ist: Mehrere davon stecken in der Datenbank oder hängen voneinander ab.

| Name                     | Was es ist                                                                     | Änderbar?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Passwort für Postgres und die Dienstrollen von Supabase                           | Nein. Postgres behält das Passwort, mit dem es zuerst gestartet wurde.              |
| `WORKER_DB_PASSWORD`     | Passwort für `casama_worker`, die Datenbankrolle des Workers mit minimalen Rechten       | Ja. Der Dienst `migrate` setzt es bei jedem Start neu.                |
| `AUTH_HOOK_SECRET`       | Gemeinsames Geheimnis für den Registrierungs-Hook (`v1,whsec_…`), bei Auth und der API         | Ja, wenn du es an beiden Stellen änderst und Auth sowie die API neu startest.      |
| `JWT_SECRET`             | Signiert die Tokens von Supabase                                                          | Nein. `ANON_KEY` und `SERVICE_ROLE_KEY` sind damit signiert.               |
| `ANON_KEY`               | Anon-Schlüssel von Supabase (ein JWT)                                                      | Nein                                                                     |
| `SERVICE_ROLE_KEY`       | Service-Role-Schlüssel von Supabase (ein JWT)                                              | Nein                                                                     |
| `SECRET_KEY_BASE`        | Das Geheimnis von Supabase Realtime                                                     | Nein                                                                     |
| `REALTIME_ENC_KEY`       | Der Verschlüsselungsschlüssel von Supabase Realtime                                             | Nein                                                                     |
| `SAML_PRIVATE_KEY`       | Der SAML-Signaturschlüssel von Supabase Auth (RSA, PKCS#1, base64-DER)                     | Nein                                                                     |
| `SUPERVISOR_TOKEN`       | Das Token von API und Worker für den Supervisor (mindestens 16 Zeichen)                 | Ja, mit einem vollständigen `casama selfhost up`                                   |
| `COMPUTER_TOKEN_SECRET`  | Leitet die eigenen Tokens jedes Computers ab                                             | Nein. Bestehende Computer würden nicht mehr antworten.                            |
| `EGRESS_CONTROL_TOKEN`   | Das Token des Supervisors für die Steuerungs-API des Egress-Proxys                      | Ja, mit einem vollständigen `casama selfhost up`                                   |
| `INTERNAL_TOKEN`         | Gemeinsames Geheimnis für die internen Endpunkte der API (mindestens 32 Zeichen)                | Ja, mit einem vollständigen `casama selfhost up`                                   |
| `TURN_SECRET`            | Gemeinsames Geheimnis von coturn für kurzlebige Zugangsdaten der Live-Ansicht (mindestens 16 Zeichen)   | Ja, mit einem vollständigen `casama selfhost up`                                   |
| `SEARXNG_SECRET`         | Das eigene Geheimnis von SearXNG (Profil search)                                          | Ja, mit einem vollständigen `casama selfhost up`                                   |
| `METRICS_TOKEN`          | Bearer-Token für `/metrics` (mindestens 16 Zeichen)                                   | Ja. Prometheus übernimmt es beim Neustart.                           |
| `GRAFANA_ADMIN_PASSWORD` | Das `admin`-Passwort von Grafana (Profil monitoring)                                | Nur vor dem ersten Start von Grafana; danach änderst du es in Grafana.     |

Der Installer generiert außerdem `CONTENT_ENCRYPTION_KEY`, sofern du nicht AWS KMS nutzt. Siehe [Verschlüsselungsschlüssel](#encryption-keys): Er lässt sich nicht wie die anderen ändern.

## Datenbank und Authentifizierung

Compose verdrahtet diese für API und Worker aus den generierten Geheimnissen. Setze sie nur bei einem eigenen Aufbau selbst.

| Name                        | Standard                       | Funktion                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` oder `worker`. API und Worker sind dasselbe Image.                                                     |
| `PORT`                      | `8787`                        | Der HTTP-Port der API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Setze in Produktion `production` (Compose macht das).                                                                |
| `DATABASE_URL`              | Erforderlich                      | Postgres-URL mit vollem Zugriff, für die API.                                                                    |
| `WORKER_DATABASE_URL`       | Fällt auf `DATABASE_URL` zurück  | Die URL des Workers mit minimalen Rechten (`casama_worker`). Compose baut sie aus `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Erforderlich                      | Die öffentliche Adresse von Supabase. Compose nutzt `CASAMA_PUBLIC_URL`, da Caddy `/auth/v1` und Co. weiterleitet.        |
| `SUPABASE_ANON_KEY`         | Erforderlich                      | Anon-Schlüssel von Supabase. Die Apps bekommen ihn vom Server.                                                            |
| `SUPABASE_JWT_SECRET`       | (leer: Prüfung per JWKS)     | Das HS256-Geheimnis von Supabase. Ist es nicht gesetzt, werden Tokens gegen das JWKS des Projekts geprüft.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (leer)                       | Nötig für die SAML-SSO-Verwaltung und für Anmeldecodes (Scannen zum Anmelden).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Wie der Server Supabase selbst erreicht. Compose nutzt `http://kong:8000`, da die öffentliche Adresse innerhalb des Stacks womöglich nicht antwortet. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Die öffentliche Adresse der App. Von CORS immer erlaubt.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Wo Links in E-Mails, Einladungen und geteilten Inhalten beginnen, wenn eine Seite sie an die installierte App weitergeben soll (D-326). Compose nutzt `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | Der Origin der Anfrage          | Die öffentliche Adresse der API, genutzt für OAuth-Weiterleitungen, Webhooks für Telefonanrufe und die Live-Ansicht.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Öffentliche Adresse der Seiten. Compose setzt sie aus `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (nicht gesetzt: keine Seiten)     | Port, auf dem der API-Prozess die Seiten ausliefert. Compose nutzt innerhalb des Stacks `8790`.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Wie der Worker die internen Endpunkte der API erreicht.                                                           |
| `INTERNAL_TOKEN`            | Aus `DATABASE_URL` abgeleitet   | Gemeinsames Geheimnis für interne Endpunkte. Setze immer einen zufälligen Wert; ohne ihn warnt der Server in Produktion.  |
| `SERVER_ALARM_TOKEN`        | (nicht gesetzt: Route aus)            | Bearer-Token für `POST /hooks/server-alarm`: Ein eigenes Monitoring-Skript des Hosts löst damit eine Warnung an den Inhaber aus.      |
| `SUPERVISOR_URL`            | (nicht gesetzt: keine Computer)         | Die Adresse des Sandbox-Supervisors. Compose nutzt `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (nicht gesetzt)                       | Token für den Supervisor.                                                                                      |

## Seiten als PDF

**PDF exportieren** auf einer Seite druckt sie mit Headless-Chromium. Chromium kann in einem normalen Container keine eigene Sandbox halten, daher läuft es in einem eigenen Container (Gotenberg, etwa 500 MB), der keine Geheimnisse enthält und in einem privaten Netzwerk steht, in dem nur die API ist: kein Internet, keine Datenbank. Seiten werden aus dem gedruckt, was die API schickt; externe URLs und andere Dateien sind gesperrt.

1. Füge `pdf` zu `COMPOSE_PROFILES` in `.env` hinzu (oder gib `--profile pdf` mit).
2. Setze `PDF_RENDERER_URL=http://pdf:3000` in derselben Datei.
3. Führe `docker compose --env-file .env --env-file images.env up -d` aus.

| Name               | Standard                 | Funktion                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (leer: PDF-Export aus) | Die Adresse des PDF-Sidecars. Compose: `http://pdf:3000`. |

### PDFs und Word-Dateien, die Bots erstellen

Bots erstellen PDF- und Word-Dateien aus Text direkt im Worker, ohne Sidecar und ohne Computer. Das Server-Image enthält Noto Sans CJK für Chinesisch, Japanisch und Koreanisch, du musst also nichts einrichten. Wenn du den Worker außerhalb des Images betreibst, installiere Noto Sans CJK (`NotoSansCJK-Regular.ttc` und `NotoSansCJK-Bold.ttc`) und richte `CJK_FONT_DIR` auf ihren Ordner. Ohne sie werden PDFs in diesen Sprachen mit einer klaren Meldung abgelehnt; alles andere funktioniert weiter.

| Name           | Standard                          | Funktion                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Ordner mit den Noto-Sans-CJK-Sammlungen.      |

## Einladungslinks

Einladungslinks haben die Form `<PUBLIC_APP_URL>/join/<token>`. Läuft die Web-App, zeigt sie die Einladung; ohne sie schickt Caddy `/join/*` an eine kleine Seite der API mit **In Casama öffnen**. Damit Links die installierten Apps direkt öffnen, veröffentliche die App-Link-Dateien:

| Name                  | Standard            | Funktion                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (leer: keine Datei)   | iOS-App-IDs (`TEAMID.ai.casama.app`, kommagetrennt) für `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Android-Paketname für `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (leer: keine Datei)   | SHA-256-Fingerabdrücke der Android-Signaturzertifikate, kommagetrennt.                       |
| `APP_STORE_URL`       | (leer)            | Seite im App Store, auf die die Einladungsseite verlinkt.                                                      |
| `PLAY_STORE_URL`      | (leer)            | Seite bei Google Play, auf die die Einladungsseite verlinkt.                                                    |

Die Apps beanspruchen Links nur für eine Domain, die in sie eingebaut ist. Auf deiner eigenen Domain öffnen Links daher die Einladungsseite, deren Schaltfläche **In Casama öffnen** die App öffnet und auf deinen Server richtet.

## E-Mail

Supabase Auth verschickt Anmeldelinks, Bestätigungen und Passwort-Resets über SMTP. Casama verschickt Einladungen über denselben SMTP-Server oder über Resend, wenn `RESEND_API_KEY` gesetzt ist. E-Mail ist optional: Ohne sie melden sich die Personen mit Passwort an, und Einladungen liefern einen Code zum Weitergeben.

| Name                | Standard                        | Funktion                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (leer: Auth verschickt keine E-Mails)   | Dein SMTP-Server.                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP-Port. `465` nutzt TLS von Anfang an; andere Ports brauchen STARTTLS.                                  |
| `SMTP_USER`         | (leer)                        | SMTP-Benutzername.                                                                                       |
| `SMTP_PASS`         | (leer)                        | SMTP-Passwort.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (leer)                        | Die Absenderadresse der E-Mails von Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Neue Konten ohne E-Mail bestätigen. Setze `false`, sobald SMTP funktioniert.                                   |
| `RESEND_API_KEY`    | (leer)                        | Resend-Schlüssel für Einladungs-E-Mails, statt SMTP genutzt. Ohne beides liefert eine Einladung einen Code zum Weitergeben.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Absender der eigenen E-Mails von Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (leer)              | Resend-Schlüssel, auf den die eigenen E-Mails von Casama ausweichen, wenn der SMTP-Server oder `RESEND_API_KEY` versagt. Die E-Mails von Auth weichen nicht aus. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Absender für die Ausweichlösung. Seine Domain muss in Resend verifiziert sein.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Wohin die E-Mail-Links von Auth führen, wenn die App kein Ziel angegeben hat. Setze sie auf die Adresse deiner Web-App.  |
| `EMAIL_TEMPLATE_*`  | Die Vorlagen im Casama-Design     | URLs der E-Mail-Vorlagen von Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Überschreibe eine, um deine eigene zu nutzen. |

Links in den E-Mails von Auth führen zu `<CASAMA_PUBLIC_URL>/auth/v1/verify`, was Caddy an Auth weiterleitet.

So schaltest du E-Mail-Bestätigung und Anmeldelinks ein:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Registrierung und Zulassungslisten

| Name                     | Standard                          | Funktion                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (leer: das erste Konto)       | Kommagetrennte E-Mail-Adressen der Instanz-Inhaber, die die Admin-Konsole bekommen.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` schaltet neue Registrierungen in Supabase Auth ab.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (leer: alle)                  | Nur diese E-Mail-Adressen oder Domains können sich registrieren, kommagetrennt: `ana@example.com,@example.org` (`example.org` funktioniert für eine Domain ebenfalls).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (der Installer setzt `true`) | `true` lässt Supabase Auth den Registrierungs-Hook von Casama aufrufen. Nötig für die Zulassungsliste; außerdem reserviert er bei der Registrierung die Plätze der Lizenz. |
| `SIGNUP_WAITLIST`        | `auto`                           | Warteliste und Einladungssperre von Casama Cloud. `auto` heißt: nur dort, wo die Abrechnung an ist, also bei Casama Cloud. Ein selbst gehosteter Server lässt sie in Ruhe, und nichts ändert sich. Deine eigenen Schalter sind `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` und `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Wohin die Apps und abgelehnte Registrierungen Personen schicken, damit sie sich auf die Warteliste setzen oder einen Code eingeben. Nur genutzt, wo es die Warteliste gibt.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Das tägliche Ausgabenlimit des OpenRouter-Schlüssels von Casama Cloud, hier gespiegelt. Der tägliche Schub der Warteliste setzt einen Tag aus, nachdem an einem Tag 60 % davon überschritten wurden. Nur genutzt, wo es die Warteliste gibt. |
| `AUTH_HOOK_SECRET`       | (leer)                          | Das Signaturgeheimnis des Hooks, `v1,whsec_<base64>`. Von Auth und der API gemeinsam genutzt.                                                              |
| `SIGNUP_HOOK_URI`        | Vom Installer gesetzt             | Wo Auth den Hook aufruft: `http://host.docker.internal:8787/hooks/auth/before-user-created`, die API im privaten Docker-Netzwerk `signup-hook`, bei jeder Installation (Server aus der Zeit vor diesem Netzwerk nutzten `https://<domain>/hooks/auth/before-user-created`; `selfhost update` stellt sie um). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Weiterleitungs-URLs, die Supabase Auth nach der Anmeldung akzeptiert, kommagetrennt. Behalte den Standard für die Apps: iPhone, Mac und Android kommen über `casama://` zurück, Windows und Linux über einen Listener auf `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SAML-SSO in Supabase Auth. Workspaces registrieren ihren Identitätsanbieter über die API (braucht eine Business-Lizenz, die das enthält).                    |
| `ABUSE_CONTROLS`         | `auto` (aus bei Self-Hosting)    | `auto`, `on` oder `off`. Nachweise bei der Registrierung, verifizierte E-Mail vor dem Start von Computern und Sperrung bei Egress-Missbrauch. Gedacht für Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` lässt den Egress-Proxy Mail- und Krypto-Mining-Verkehr von Computern ablehnen und melden.                                          |

So beschränkst du Registrierungen auf dein Team:

1. Erzeuge ein Geheimnis:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Füge zu `.env` hinzu:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Führe `casama selfhost up` aus.

Die Zulassungsliste gilt für jede Anmeldemethode, auch Google und Apple. Andere sehen „limited to approved email addresses“. Eine Zulassungsliste ohne Hook-Geheimnis lehnt jede Registrierung ab, statt alle zuzulassen.

::: warning
`SIGNUP_HOOK_URI` muss leer sein, eine `https://`-Adresse oder die Adresse `http://host.docker.internal:8787/…` des Installers. Jede andere einfache `http://`-Adresse verhindert den Start von Supabase Auth, selbst wenn der Hook abgeschaltet ist.
:::

## Anmeldung mit Apple und Google

Der Anmeldebildschirm bietet **Mit Apple fortfahren** und **Mit Google fortfahren**. Auf einem neuen Server sind beide aus, daher melden sich die Personen per E-Mail an, bis du sie einrichtest. Das sind die Konten, mit denen Personen in Casama hineinkommen. Ein Google-Client für Gmail, Kalender und Drive ist eine andere Einrichtung, unten unter [Integrationen](#integrations).

| Name                     | Standard | Funktion                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` schaltet „Mit Apple fortfahren“ ein.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (leer) | Kommagetrennt. Zuerst die Services ID, dann die App-ID `ai.casama.app`. Die erste ist für den Ablauf im Browser. Die App-ID ist für das Systemfenster auf iPhone und Mac.           |
| `APPLE_AUTH_SECRET`      | (leer) | Das Client-Secret von Apple, ein signiertes Token. Es läuft innerhalb von sechs Monaten ab. Erstelle vorher ein neues aus demselben Schlüssel, sonst schlägt die Anmeldung im Browser fehl.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` schaltet „Mit Google fortfahren“ ein.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (leer) | Die Web-Client-ID aus Google Cloud. Damit dein eigener Build der App das Anmeldefenster von Google auf iPhone und Mac nutzen kann, füge seine iOS-Client-ID nach einem Komma hinzu.           |
| `GOOGLE_AUTH_SECRET`     | (leer) | Das Secret dieses Clients.                                                                                                                                                 |

Apple und Google schicken Personen beide zurück zu `https://<your domain>/auth/v1/callback`. Registriere genau diese Adresse. Bei Apple ist es die Return-URL der Services ID. Bei Google ist es eine autorisierte Weiterleitungs-URI des Web-Clients. Erreichen Apple und Google Auth unter einem anderen Namen als `CASAMA_PUBLIC_URL`, setze diese vollständige Adresse in `AUTH_CALLBACK_URL`.

1. Schalte im Apple-Developer-Konto „Sign in with Apple“ für die App-ID `ai.casama.app` ein. Erstelle eine Services ID und einen Schlüssel. Setze die Services ID in `APPLE_AUTH_CLIENT_IDS` an die erste Stelle, dann `ai.casama.app`.
2. Erstelle in Google Cloud einen Web-OAuth-Client (keinen iOS- oder Android-Client) und kopiere seine ID und sein Secret.
3. Füge die Werte zu `.env` hinzu und führe `casama selfhost up` aus.

Apple verlangt von Apps mit „Sign in with Apple“, die Apple-Tokens einer Person zu widerrufen, wenn sie ihr Konto löscht. Gib dem Server denselben Schlüssel für „Sign in with Apple“, dann erledigt er das: Die App übergibt, was Apple bei der Anmeldung zurückgegeben hat, und beim Löschen des Kontos wird es bei Apple widerrufen.

| Name                       | Standard                | Funktion                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (leer)                | Der Schlüssel für „Sign in with Apple“: der Inhalt der `.p8`-Datei oder ein Pfad. |
| `APPLE_SIGNIN_KEY_ID`      | (leer)                | Die ID des Schlüssels.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (leer)                | Deine Apple-Team-ID.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | Die App-ID, mit der sich das Systemfenster anmeldet.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Die Services ID, die die Anmeldung im Browser nutzt.                       |

## Passkeys

Personen können sich mit einem Passkey anmelden (Face ID, Fingerabdruck oder Bildschirmsperre), sobald sie unter Einstellungen → Passkeys einen hinzugefügt haben. Auf deinem eigenen Server funktioniert das im Browser, unter deiner Domain. Die Apps aus dem App Store und von Google Play sind an `casama.ai` gebunden und blenden Passkeys aus, wenn sie mit einem anderen Server verbunden sind.

| Name                 | Standard               | Funktion                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` schaltet Passkeys ein.                                                               |
| `PASSKEY_RP_ID`      | (leer)               | Deine Domain ohne `https://`, zum Beispiel `casama.example.com`. Erforderlich, wenn eingeschaltet.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Kommagetrennte Adressen, von denen die Web-App ausgeliefert wird, falls es mehr als die öffentliche Adresse sind. |

Ein Passkey gehört zu seiner Domain. Änderst du `PASSKEY_RP_ID` später, müssen alle ihren Passkey neu hinzufügen.

iPhone und Mac nutzen das Systemfenster von Apple und brauchen daher `ai.casama.app` in der Liste der Client-IDs. Android, Windows, Linux und das Web öffnen den Browser, und dafür ist das Secret da. Behalte `casama://app/login-callback` (Android) und `http://127.0.0.1:*/auth/callback` (Windows und Linux) in `ADDITIONAL_REDIRECT_URLS`. Wird die Web-App von einer anderen Adresse ausgeliefert, füge auch diese hinzu.

## Modelle und AI Gateway

Personen fügen ihre eigenen Modellschlüssel in der App hinzu (Einstellungen → Modellschlüssel) oder mit `casama credential add`. Jeder OpenAI-kompatible Endpunkt funktioniert, auch ein lokales Ollama. Diese Einstellungen ändern serverweite Standardwerte.

| Name                        | Standard            | Funktion                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Standardmodell für neue Bots auf OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Standardmodell für neue Bots auf OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` oder `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bots mit mehr Tools als diesem Wert laden den Rest bei Bedarf. `0` schaltet das ab.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (an)        | `auto`, `on` oder `off`. Lässt Personen ihr ChatGPT-Abo statt eines API-Schlüssels nutzen. Jedes Abo dient nur seinem Inhaber. `auto` ist an, sofern die Abrechnung nicht an ist. Siehe [Ein ChatGPT-Abo verbinden](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Wie viele Läufe ein Worker gleichzeitig verarbeitet. Siehe [Skalierung](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Wie viele dieser Läufe ein Workspace gleichzeitig haben darf; seine übrigen Läufe warten, bis sie an der Reihe sind. `0` schaltet das Limit ab. |
| `AI_GATEWAY_URL`            | (leer)            | Leitet Modellaufrufe über Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (leer)            | Token für ein authentifiziertes Gateway, gesendet als `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (leer)            | Ein serverweiter Google-AI-Schlüssel: Live-Anrufe in Workspaces ohne eigenen Gemini- oder OpenAI-Schlüssel nutzen ihn. Diese Anrufe bezahlst du an Google. |
| `LIVE_CALL_RELAY`           | `on`               | `on` oder `off`. Mit eingeschalteter Abrechnung laufen Live-Anrufe, die aus Credits bezahlt werden, über die API (`PUBLIC_API_URL`), die abrechnet, was Gemini meldet, statt was die App meldet. Ohne Abrechnung oder mit `off` spricht die App direkt mit Gemini. |

Ist `AI_GATEWAY_URL` gesetzt, laufen Aufrufe für Schlüssel von OpenAI, Anthropic, Google, xAI und OpenRouter über das Gateway, für Caching, Logs und Rate-Limits. Zugangsdaten mit eigener Basis-URL behalten diese.

**Lokale Modelle.** Um ein Ollama zu nutzen, das auf dem Server läuft, erlaube dem Server mit [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), es zu erreichen, und füge es dann als OpenAI-kompatible Zugangsdaten mit der Adresse hinzu, die der Worker-Container erreichen kann. Unter Docker Desktop ist das `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Unter Linux nimm stattdessen die LAN-Adresse des Hosts (zum Beispiel `http://192.168.1.20:11434/v1`).

Füge `--embedding-model embeddinggemma` hinzu (nach `ollama pull embeddinggemma`), damit auch die Gedächtnissuche lokal läuft, und `--vision-model <name>` für ein Modell, das Bilder liest, aber nicht am Namen erkannt wird. Details stehen unter [Lokale Modelle](/guide/bots#local-models).

## Objektspeicher

Die Home-Ordner der Computer werden beim Schlafen im Objektspeicher archiviert, und auch Checkpoints liegen dort. Standardmäßig speichert der Supervisor sie auf dem Docker-Volume `objects`, das auf einem einzelnen Host nichts weiter braucht.

Für S3-kompatiblen Speicher (SeaweedFS aus dem Profil `s3`, Cloudflare R2, AWS S3 und andere) liest der Supervisor diese Einstellungen:

| Name                    | Standard                | Funktion                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (Dateisystem)           | `s3`, um S3-kompatiblen Speicher zu nutzen.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Ordner für den Dateisystemspeicher.                                     |
| `S3_BUCKET`             | Erforderlich mit `s3`     | Name des Buckets.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpunkt, zum Beispiel `http://casama-s3:8333` oder `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (leer)                | Region, zum Beispiel `auto` für R2.                                   |
| `S3_ACCESS_KEY_ID`      | (leer)                | Zugriffsschlüssel. Das Profil `s3` legt damit auch den Benutzer von SeaweedFS an.  |
| `S3_SECRET_ACCESS_KEY`  | (leer)                | Geheimer Schlüssel.                                                          |
| `S3_PREFIX`             | (leer)                | Schlüsselpräfix innerhalb des Buckets.                                        |
| `S3_CREATE_BUCKET`      | (aus)                  | `true` legt den Bucket beim Start an.                                  |

::: warning Die mitgelieferte Compose-Datei gibt diese nicht an den Supervisor weiter
Nur `S3_ACCESS_KEY_ID` und `S3_SECRET_ACCESS_KEY` erreichen den Dienst `s3`. Um den Supervisor auf S3 umzustellen, füge die Einstellungen zu `environment:` des Dienstes `supervisor` in der Compose-Datei hinzu, wie unter [Erweiterte Einstellungen](#advanced-settings) gezeigt. Ein Wechsel des Speichers verschiebt bestehende Archive nicht. Mach ihn also, bevor Computer geschlafen haben, oder kopiere den Inhalt des Volumes `objects` selbst in den Bucket.
:::

Mit SeaweedFS auf demselben Host:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Starte es dann mit dem Profil:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` archiviert nur das Volume `objects`. Mit S3 sicherst du den Bucket mit den Werkzeugen deines Speicheranbieters.

### Die Dateien der Bibliothek

API und Worker führen einen zweiten Speicher: Dateien, die Bots in Antworten übergeben und die die Bibliothek mit ihren Versionen aufbewahrt, sowie Bilder, Videos und Töne in Chats. Standardmäßig ist das das Docker-Volume `library`, eingehängt unter `/data/library`. Um ihn stattdessen in S3-kompatiblem Speicher zu halten, setze diese Werte in `.env`; Compose gibt sie an API und Worker weiter:

| Name                            | Standard         | Funktion                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (Dateisystem)    | `s3`, um S3-kompatiblen Speicher zu nutzen.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Ordner für den Dateisystemspeicher.                   |
| `LIBRARY_S3_BUCKET`             | Erforderlich mit `s3` | Name des Buckets.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpunkt, zum Beispiel eine R2-Adresse.               |
| `LIBRARY_S3_REGION`             | `auto`          | Region.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (leer)         | Zugriffsschlüssel.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (leer)         | Geheimer Schlüssel.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Schlüsselpräfix innerhalb des Buckets.                      |

Der geplante Container `backup` schließt das Volume `library` ein (`library.tar.gz`). `casama selfhost backup` tut das nicht; siehe [Deinen Server sichern](/self-hosting/operations#back-up-your-server).

## Computer und Sandbox

Diese gehen an den Supervisor. Gehostete Anbieter und ihre Einstellungen stehen unter [Computer-Anbieter](/self-hosting/computers).

| Name                 | Standard                 | Funktion                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Arbeitsspeicher für jeden neuen Computer, in MB. Swap ist auf dieselbe Menge begrenzt. Die API zählt auch einen Computer ohne gespeicherte Größe mit diesem Wert. |
| `COMPUTER_HOST_MEMORY_GB` | Vom Installer gesetzt | Arbeitsspeicher, den alle gehosteten Computer zusammen nutzen dürfen, in GB. Ein Start darüber hinaus wartet mit `capacity_full`. Der Installer setzt den Arbeitsspeicher der Maschine minus 4 GB (mindestens 2). `0` heißt kein Limit. Siehe [Serverkapazität](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (aus)               | Wie viele gestartete Headless-Computer auf Vorrat bereitstehen, damit ein neuer Computer sofort startet. Nur beim Docker-Anbieter.         |
| `SANDBOX_RUNTIME`    | Vom Installer gesetzt    | Die Docker-Runtime für Computer: `runsc` für gVisor oder leer für den Standard von Docker.                                 |

## Netzwerk und Egress

| Name                    | Standard           | Funktion                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (leer)           | Private Netzwerke, die API und Worker aufrufen dürfen, als kommagetrennte CIDRs, zum Beispiel `192.168.1.0/24`. Alles Private ist sonst gesperrt.     |
| `TURN_PUBLIC_HOST`      | Vom Installer gesetzt | Der Hostname, über den Zuschauende das TURN-Relay erreichen. Die Domain, `localhost` bei `--local` oder die LAN-Adresse bei `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Host-Port, auf dem das TURN-Relay veröffentlicht wird, und der Port, den Zuschauende bekommen. „Casama auf diesem Computer ausführen“ verlegt ihn, wenn 3478 belegt ist.              |
| `TURN_BIND`             | `0.0.0.0`         | Die Adresse, auf der der TURN-Port lauscht. `--local` setzt `127.0.0.1`; `--lan` setzt `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` gilt für Aufrufe, die der Server für Bots und Personen macht: Modell-Endpunkte wie Ollama, Passwortmanager wie Vaultwarden, Verbindungen, MCP-Server und Gedächtnis-Backends. Es ändert nicht, was Computer erreichen können. Der Egress-Proxy sperrt für Computer immer private, Loopback-, Link-Local- (Cloud-Metadaten), CGNAT-, Multicast- und reservierte Adressen.

## Sprach- und Telefonanrufe

Dass Bots über das eigene Twilio-Konto eines Workspace andere Nummern anrufen, ist fertig gebaut, aber vorerst abgeschaltet. Zum Ausprobieren setze `PHONE_CALLS=true` auf dem Server (Bots bekommen das Tool `voice.call`) und baue die App mit `--dart-define=PHONE_CALLS=true` (Admins sehen **Workspace-Einstellungen** → **Telefonanrufe**). Es braucht eine öffentliche `https://`-Adresse, weil Twilio `PUBLIC_API_URL` zurückruft (Compose setzt sie auf `CASAMA_PUBLIC_URL`).

Damit iPhones bei Anrufen über PushKit klingeln und Widgets auf iPhone und Mac sich sofort aktualisieren, wenn sich etwas ändert, braucht der Server einen APNs-Token-Schlüssel für das Bundle der App:

| Name            | Standard   | Funktion                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (leer)   | Der APNs-Token-Schlüssel: der Inhalt der `.p8`-Datei.     |
| `APNS_KEY_ID`   | (leer)   | Die ID des Schlüssels.                                      |
| `APNS_TEAM_ID`  | (leer)   | Deine Apple-Team-ID.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Das VoIP-Push-Topic der App.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Die Bundle-ID der App. Widget-Pushes gehen an `<bundle id>.push-type.widgets`. |

Ohne Schlüssel schickt ein mit Casama Cloud verknüpfter Server Pushes zum Aktualisieren der Widgets über das Relay von Casama Cloud, wie seine anderen Benachrichtigungen. Der Push sagt nur, dass sich etwas geändert hat: Das Widget holt sich dann von deinem Server, was es anzeigt. Ohne Verknüpfung und ohne Schlüssel aktualisieren sich Widgets auf iPhone und Mac weiterhin nach ihrem eigenen Zeitplan; Android-Widgets aktualisieren sich über `FCM_SERVICE_ACCOUNT`.

Watch-Apps (Apple Watch und Wear OS) erreichen deinen Server mit einem eigenen Schlüssel und werden über die Telefon-App angemeldet, da eine Uhr die Adresse deines Servers nicht erfahren kann. Ihre Pushes laufen über dasselbe Relay. Siehe [Casama auf der Apple Watch](/guide/apple-watch).

## Push-Benachrichtigungen

| Name                   | Standard   | Funktion                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (leer)   | Ein JSON für ein Firebase-Dienstkonto, in einer Zeile, für das Firebase-Projekt, mit dem die Apps gebaut sind. Nicht gesetzt: kein Push. |
| `FCM_SENDER_ID`        | (leer)   | Die Nummer dieses Firebase-Projekts (seine Sender-ID). Casama for Chrome registriert sich damit für Pushes; ist sie nicht gesetzt, prüft die Erweiterung jede Minute, solange Chrome offen ist. |

Push erreicht nur Apps, die mit demselben Firebase-Projekt gebaut sind wie das Dienstkonto. Ohne Push zeigt der Posteingang in der App trotzdem jede Benachrichtigung.

Die Apps aus dem App Store und von Google Play sind mit dem Firebase-Projekt von Casama gebaut, daher kann dein eigener Schlüssel sie nicht erreichen. Verknüpfe den Server stattdessen mit Casama Cloud: Solange `FCM_SERVICE_ACCOUNT` leer ist, laufen seine Benachrichtigungen und Anrufsignale kostenlos darüber – `casama selfhost remote on` für einen Server auf deinem eigenen Computer oder `casama selfhost remote link` für einen mit eigener Domain. Mit **Private Benachrichtigungen** enthalten sie keinen Text. Siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access#notifications).

## Integrationen

| Name                          | Standard   | Funktion                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (leer)   | Dein Google-OAuth-Client für Verbindungen zu Gmail, Kalender und Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (leer)   | Sein Secret.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (leer)   | Dein Zoho-OAuth-Client für die Zoho-App mit einer Anmeldung (Mail, CRM, Desk, Books). Siehe [Verbindungen](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (leer)   | Sein Secret.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (leer)   | OAuth-Clients für Apps, die keine automatische Registrierung unterstützen, als JSON nach App-ID: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (leer)   | Ein serverweiter Composio-Schlüssel. Apps, deren eigene Anmeldung einen Client braucht, den der Server nicht hat (GitHub, Slack, Asana, die Google-Apps ohne Google-Client und andere), bieten dann **Über Composio anmelden** an. Im Tab „Services“ der Admin-Konsole lässt sich wieder auf die eigenen Konten der Personen umstellen. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Wohin Anbieter Personen nach der Anmeldung bei einer App zurückschicken. Ändere es nur, wenn Anbieter eine andere Adresse nutzen müssen.                                 |
| `SEARXNG_URL`                 | (leer)   | Eine SearXNG-Instanz für die Websuche in Workspaces ohne eigenen Suchschlüssel (Brave Search, Tavily, Parallel oder Serper). Kostenlos: `./install.sh --search` startet eine (`http://searxng:8080`). Ihre Einstellungen müssen JSON-Ergebnisse erlauben. Sie wird immer zuletzt versucht. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Die eigene Websuche des Servers für Workspaces ohne Schlüssel, in der Reihenfolge der Versuche; die nächste antwortet, wenn eine versagt oder nichts findet. Namen: `parallel`, `serper`, `deepseek`, `searxng`. Ein Anbieter ohne Schlüssel wird übersprungen. Antworten werden pro Workspace 6 Stunden aufbewahrt. |
| `PARALLEL_API_KEY`            | (leer)   | Der Suchschlüssel des Servers für [Parallel](https://parallel.ai) (1 $ pro 1.000 Suchen). Der Server bezahlt; die Nutzung zeigt die Kosten jeder Suche. |
| `SERPER_API_KEY`              | (leer)   | Der Schlüssel des Servers für [Serper](https://serper.dev), Google-Ergebnisse (1 $ pro 1.000 Suchen). |
| `DEEPSEEK_SEARCH_API_KEY`     | (leer)   | Ein DeepSeek-API-Schlüssel für die Search API von DeepSeek (0,75 $ pro 1.000). Nur genutzt, wenn `deepseek` in `SEARCH_PROVIDER_ORDER` steht: Suchen gehen dann an die Server von DeepSeek in China. |
| `UNSPLASH_ACCESS_KEY`         | (leer)   | Fotosuche für Hintergrundbilder unter „Erscheinungsbild“. Ohne ihn bietet die App ihre eigenen Muster und Fotos an.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | Die offene Galerie mit Themes, Farbschemata, Hintergrundbildern, Skills, Apps, Starter-Bots, Ideen für Routinen und geprüften Plugins. Setze `off`, um sie abzuschalten; ein Fork kann stattdessen hierher zeigen. Ist sie nicht erreichbar, bleiben die eingebauten Designs, Skills, Apps und Bots. |
| `GITHUB_API_TOKEN`            | (leer)                     | Ein GitHub-Token zum Abrufen von Plugins, Paketen und Skills von GitHub. Ohne Token erlaubt GitHub dem Server 60 API-Aufrufe pro Stunde (Casama liest öffentliche Dateien von raw.githubusercontent.com, ein Abruf sind also ein paar Aufrufe); mit Token 5.000. Ein Fine-grained Token mit öffentlichen Repositories (nur Lesen) genügt. Das eigene Secret `GITHUB_TOKEN` eines Workspace öffnet weiterhin seine privaten Repositories. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (leer)                     | Bot-Token von @BotFather für einen serverweit geteilten Telegram-Bot (Verbinden und Registrieren aus Telegram mit einem Tippen). Siehe [Chat-Apps](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (leer)                  | Zufälliges Geheimnis (mindestens 16 Zeichen), das Telegram-Webhook-Aufrufe für den gehosteten Bot prüft. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (leer) | Eine serverweit geteilte Discord-App: Personen melden sich einmal mit Discord an und schreiben dem Bot dann eine DM oder nutzen `/ask`. Auf API und Worker setzen; der Worker hält eine Gateway-Verbindung. Siehe [Chat-Apps](/guide/chat-apps#casama-s-discord-bot) und `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (leer)                  | Eine Einladung auf deinen Discord-Server, angeboten, wenn der Bot keine DM mit jemandem öffnen kann, der keinen Server mit ihm teilt. |
| `EMAIL_SIGNUP_NAME`           | (leer)                     | Lokaler Teil (zum Beispiel `get`) auf deiner gehosteten Mail-Domain, um per E-Mail einzusteigen und zu chatten. Siehe [Casama eine E-Mail schreiben](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Höchstzahl an Einrichtungs- und Verbindungs-E-Mails, die pro Tag von der Adresse `EMAIL_SIGNUP_NAME` verschickt werden. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (leer)                     | Zugriffstoken einer Facebook-Seite für einen serverweiten Messenger-Bot unter `/hooks/messenger/hosted`. Siehe [Casama im Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (leer)                     | Meta-App-Secret, das `X-Hub-Signature-256` bei gehosteten Messenger-Webhooks prüft. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (leer)                   | Zufälliges Prüftoken (mindestens 16 Zeichen) für den Webhook-Handshake von Meta unter `/hooks/messenger/hosted`. |

Kartenansichten im Chat nutzen Schlüssel, die beim Bauen in die App kommen, keine Servereinstellungen; siehe [Kartenansichten](/develop/contributing#map-cards).

Registriere `https://casama.example.com/oauth/callback` in jeder OAuth-App als Redirect-URI. Siehe [Verbindungen](/guide/connections).

### Galerie

Die Einstellungen der Galerie über `GALLERY_URL` hinaus. Die Standardwerte passen für fast jeden Server.

| Name                   | Standard                                    | Funktion |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Ob die Galerie signiert sein muss. `required`: Der Server vertraut nur einem Katalog, dessen `manifest.sig` sich mit dem öffentlichen Schlüssel prüfen lässt, und zeigt die Galerie sonst als nicht verfügbar. `optional`: Er prüft die Signatur, wenn der Katalog eine hat (eine Signatur, die nicht stimmt, macht ihn trotzdem nicht verfügbar). `off`: nie geprüft. Ohne öffentlichen Schlüssel ist es aus. |
| `GALLERY_PUBLIC_KEY`   | (leer)                                    | Der öffentliche Ed25519-Schlüssel des Katalogs, base64 der rohen 32 Bytes. Leer: der eigene Schlüssel von Casama für die Standard-`GALLERY_URL`, keiner für jede andere Adresse. Setze ihn, wenn du deinen eigenen Katalog signierst (`GALLERY_SIGNING_KEY` in dessen CI). |
| `GALLERY_SOURCES`      | (leer)                                    | Weitere Kataloge neben dem Hauptkatalog, kommagetrennt: `url`, `name=url` oder `name=url#<base64 public key>`. Ihre Einträge erscheinen mit IDs wie `team:weekly-review`. Jeder Ordner ist wie der der Galerie aufgebaut und wird mit demselben `node gallery/check.mjs` geprüft. Ist einer nicht erreichbar, fehlen nur seine Einträge. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Woher die Zahlen „Genutzt von 120 Personen“ bei Galerie-Einträgen kommen. Es sind die öffentlichen, aggregierten Zählungen von Casama (unter 10 Personen wird nichts angezeigt). `off` blendet sie aus. Die eigenen Installationen deines Servers werden nirgendwohin gesendet. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Wo **Bei der Galerie einreichen** Pull Requests öffnet (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (leer)                                    | Ein GitHub-Token, das in diesem Repository Branches pushen und Pull Requests öffnen kann. Leer: **Bei der Galerie einreichen** ist auf diesem Server aus. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Nur Casama Cloud (Abrechnung an): Credits für Personen, deren eingereichter Eintrag so viele aktive Nutzer erreicht, als JSON (aktive Nutzer → Credits). Jeder Eintrag verdient jede Stufe einmal. `off` schaltet Belohnungen ab. Es zählen nur Personen mit bestätigter E-Mail, einem mindestens 7 Tage alten Konto und einem erfolgreichen Lauf mit dem Eintrag (der Autor des Eintrags zählt nie), und eine beitragende Person bekommt höchstens 110 $ pro Kalendermonat (UTC) ausgezahlt; der Rest wird vermerkt und im nächsten Monat ausgezahlt. |

Ein Offline-Server kann eine lokale Kopie lesen: Richte `GALLERY_URL` auf einen Ordner, den du auslieferst, erstellt mit `casama gallery mirror <dir>`, das beim Herunterladen die Signatur prüft.

## Abrechnung

Die Abrechnung ist für Casama Cloud. Die mitgelieferte Compose-Datei setzt `BILLING_ENABLED=false` für API und Worker, daher gibt es keine Cloud-Abos, keine Paywall und keine Credit-Limits, und keine der Zahlungseinstellungen greift. Was dein Server erlaubt, ergibt sich aus seiner [Lizenz](/self-hosting/licenses). Einstellungen, deren `auto` der Abrechnung folgt, behalten ihr Verhalten für Self-Hosting: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` und `REFERRALS` bleiben aus, und `CHATGPT_SIGN_IN` bleibt an.

Kostenlose Abos und Geschenkcodes (`scripts/comps.sh`, die Routen unter `/v1/admin/comps`) gehören ebenfalls zur Abrechnung: Sie sind aus, bis der Inhaber der Instanz sie einschaltet, und ein Server ohne Abrechnung hat nichts zu verschenken. `COMP_LINK_BASE` (Standard `https://casama.ai/g`) ist das Ziel des Links eines neuen Geschenkcodes.

Computerzeit wird zu dem erfasst, was sie den Betreiber kostet: E2B und Daytona zu ihren veröffentlichten Preisen, Docker zu einem Anteil des Servers. Ändere die Preise mit `COMPUTER_RATES`, als JSON nach Anbieter (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), in USD pro vCPU-Stunde und pro GB-Stunde: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. In den Kostentabellen der Admin-Konsole gespeicherte Preise haben Vorrang vor `COMPUTER_RATES` (siehe unten).

### Modelle, Preise und Listen in der Admin-Konsole

Der Inhaber der Instanz kann diese in der Admin-Konsole ändern, ohne Release und ohne Neustart (D-373, D-374). Jede öffnet sich als JSON mit den eingebauten Werten daneben zum Kopieren; beim Speichern wird jede Zeile geprüft und der ganze Wert mit einer Liste der Fehler abgelehnt, und jeder Prozess übernimmt einen gespeicherten Wert innerhalb einer Minute. Ein leerer Wert bedeutet den eingebauten. Eine Zeile, die ein neuerer oder älterer Server nicht lesen kann, wird übersprungen, und der eingebaute Wert gilt an ihrer Stelle.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Wo | Was | Hat Vorrang vor |
| --- | --- | --- |
| Services > Model catalog (Modellkatalog) | Standard-, kleine, Test- und hervorgehobene Modelle pro Anbieter; Zeilen für Preise und Fähigkeiten (eine genaue ID oder ein `pattern`-Regex); Bildpreise für OpenRouter-Modelle. Preise sind in USD pro Million Tokens (bei Bildpreisen pro Bild) und lehnen Werte über 1.000 $ (5 $ pro Bild) ab. | Die Zeilen im Code. Preise, die die Live-Preisliste eines Anbieters meldet, haben weiterhin Vorrang vor einer Zeile; `DEFAULT_MODEL_OPENROUTER` und `DEFAULT_MODEL_OPENAI` haben weiterhin Vorrang vor dem Standard des Katalogs. |
| Pricing > Cost tables (Kostentabellen) | Sprache (Spracherkennung pro Minute, Gemini-Sprache pro tausend Zeichen, Gemini Live pro Minute), Tokenpreise für Gemini Live, Computerpreise nach Anbieter, Medien (ein Bild, Video pro Sekunde); außerdem die angebotenen Domain-Endungen und die Kaufgrenzen (3 im ersten Monat eines Workspace, danach 10 pro Monat). | Die Werte im Code; `COMPUTER_RATES` für Computer und `CASAMA_DOMAINS_TLDS` für die Endungen (beide gelten, wenn nichts gespeichert ist). Speichere `"domain_tlds": null`, um zu ihnen zurückzukehren. |
| Services > Browser guard sites (Seiten für den Browserschutz) | Hosts, die zu den standardmäßig ausgeschalteten Kategorien des Schutzes hinzugefügt werden: `banking`, `health`, `passwords`, `government`. | Nichts: Sie fügen nur hinzu. Die Listen im Code werden immer geprüft, und Personen können eine Kategorie weiterhin wieder einschalten. Die Chrome-Erweiterung liest sie einmal pro Stunde von `GET /v1/browser-guard`. |
| Services > Call limits (Anruflimits) | Live-Anrufe und Anrufe von Bots (D-426): `silence_seconds` (60; 20–900), bevor ein stiller Anruf auflegt, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900), bevor der Server einen Anruf beendet, dessen App keine Heartbeats mehr sendet, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) vor einem Limit, wenn der Bot die Person warnt, `ring_daily_cap` (3; 0–20, 0 heißt, Bots rufen nie an), wie oft eine Person pro Tag angerufen wird, `ring_cooldown_minutes` (30; 0–1440), bevor ein Bot dieselbe Person erneut anruft. Außerdem `GET`/`PUT /v1/admin/call-limits` mit `{"limits": {...}}`. | Die Standardwerte im Code. Werte außerhalb des Bereichs werden beim Speichern abgelehnt; der Heartbeat bleibt bei höchstens einem Drittel von `abandoned_seconds` und die Warnung bei höchstens der Hälfte des längsten Anrufs. Apps übernehmen Stille-Limit und Heartbeat beim nächsten Anruf, den sie starten. |

Eine Preisänderung ändert, was die Nutzung ab dann kostet, nicht was schon abgerechnet wurde. Die Anbieter auf dem Bildschirm für Modellschlüssel (welche für Chat und welche als andere Schlüssel angeboten werden, in welcher Reihenfolge, mit welchem Hinweis) kommen als `key_providers` aus `/v1/config` des Servers; ältere Apps behalten ihre eigene Liste.

Die Prompts für Meldungen und Einrichtung sind nicht in der Admin-Konsole: Sie sind Galerie-Inhalte, die per geprüftem Pull Request geändert werden, mit dem eingebauten Text als Rückfall. Siehe [Format der Galerie-Einträge](/develop/gallery-format#prompts).

### Einstellungen, die nur Casama Cloud nutzt

Der Server liest diese, und die Compose-Datei gibt die meisten weiter, aber sie bewirken nur mit `BILLING_ENABLED=true` etwas. Lass sie auf deinem eigenen Server leer.

| Namen | Wofür sie sind |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Zahlungen im Web sowie im App Store und bei Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Credits für das Einladen von Freunden |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: Creator-Codes und Provisionen (an mit Abrechnung; Auszahlungen über Tolt) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Schutz vor Missbrauch bei der Registrierung |
| `CASAMA_LINK_CLOUD` | Casama Link für andere Server anbieten (standardmäßig an, wenn die Abrechnung an ist) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Wohin die Modellaufrufe und Computer verknüpfter Server gehen und was sie kosten |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Welche OpenRouter-Anbieter Aufrufe über `CLOUD_MODEL_UPSTREAM_KEY` bedienen. Ein Modell wird von vielen Anbietern zu Preisen verkauft, die um ein Mehrfaches auseinanderliegen, und jeder hält seinen eigenen Prompt-Cache. `price` (der Standard) versucht zuerst den günstigsten, `throughput` und `latency` sortieren nach Geschwindigkeit, und `off` belässt die eigene Verteilung von OpenRouter über die Anbieter. `CLOUD_MODEL_PROVIDERS` ist eine kommagetrennte Liste von Anbieter-Tags, die vor den übrigen versucht werden, in dieser Reihenfolge (zum Beispiel `wafer,deepinfra/fp8`). Der eigene OpenRouter-Schlüssel eines Workspace ist nicht betroffen |
| `CLOUD_MODEL_CHAT_SORT` | Eine andere Sortierung (`price`, `throughput` oder `latency`) für die Modellschritte von Chats, auf die eine Person wartet. `throughput` antwortete in unserem Test etwa 2,4-mal schneller zu etwa dem dreifachen Preis. Routinen, Meldungen und Hintergrundarbeit behalten `CLOUD_MODEL_PROVIDER_SORT`. Standardmäßig nicht gesetzt: Auch Chats nutzen diese Sortierung |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Die Genauigkeiten, mit denen OpenRouter diese Chat-Schritte bedienen darf. Nicht gesetzt, bleiben Hosts mit 4 und 6 Bit außen vor (int4, fp4, mxfp4, nvfp4, fp6), deren Tool-Aufrufe wir nicht getestet haben, und Hosts ohne Angabe bleiben drin. Eine kommagetrennte Liste (zum Beispiel `fp8,bf16`) ersetzt das; `off` erlaubt alle. Routinen und Hintergrundarbeit sind nicht betroffen |
| `CLOUD_MODEL_SMART` | Ein stärkeres Modell für einen einzelnen Modellaufruf, wenn ein Lauf feststeckt: Derselbe Schritt ist zweimal hintereinander gescheitert, oder zwei Schritte hintereinander mussten an die Person übergeben werden. Danach kehrt der Lauf zu seinem eigenen Modell zurück. Nur Läufe über den geteilten OpenRouter-Schlüssel des Servers mit dem Standardmodell nutzen es, nie der eigene Schlüssel oder das gewählte Modell eines Workspace. Das Modell muss auf diesem OpenRouter-Schlüssel erlaubt sein (ein Schlüssel mit Modell-Zulassungsliste lehnt es ab, und der Aufruf fällt auf das eigene Modell des Laufs zurück). Standardmäßig nicht gesetzt: aus |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | Die Zone und das Cloudflare-Konto, die Adressen und Tunnel verknüpfter Server halten |
| `CASAMA_LINK_SIGN_IN_URL` | Wo ein Workspace-Admin einen Verknüpfungscode freigibt (Standard `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Entfernen der Tunnel von Servern, die sich nicht mehr melden (`off`, `dry-run` oder `on`; nach 14 Tagen) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Ab wann die Inhaber der Instanz vor der Zahl der Tunnel und DNS-Einträge gewarnt werden (700 Tunnel, 200 Einträge) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Das Relay für die Live-Ansicht abseits des Computers (der TURN-Dienst von Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Kostenpflichtiger Datenweiterverkauf über Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Hilfe & Support: wohin Nachrichten aus der App gehen (Standard support@casama.ai, verschickt mit deinen E-Mail-Einstellungen) und der kostenlose Support-Assistent, der über `CLOUD_MODEL_UPSTREAM_KEY` läuft (Modell, tägliches Ausgabenlimit 10 $, 60 Nachrichten pro Person und Tag, Doku, aus der er sich aktualisiert) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Casama Help auf öffentlichen Webseiten, für Besucher, die nicht angemeldet sind: Antworten aus der Doku, kein Zugriff auf Konten. In Produktion läuft es nur mit Cloudflare-Turnstile-Schlüsseln, ist also aus, solange du sie nicht setzt. Eigener Modellschlüssel (sonst `CLOUD_MODEL_UPSTREAM_KEY`), Modell, tägliches Ausgabenlimit (5 $), Nachrichten, die eine Besucheradresse pro Tag senden darf (20), und die Seiten, die es aufrufen dürfen |
| `ABUSE_INBOX` | Wohin Meldungen aus der App per E-Mail gehen (Standard abuse@casama.ai); sie erscheinen auch unter Admin console > Reports |
| `WEB_RISK_API_KEY` | Ein Google-Cloud-API-Schlüssel mit eingeschalteter Web Risk API. Öffentliche Seiten und Websites werden dann zusätzlich gegen die Malware- und Phishing-Listen von Google geprüft, wenn sie neu sind oder sich ändern, und wöchentlich erneut; eine gelistete Seite wird zurückgehalten („This page is under review“), bis du sie unter Admin console > Reports freigibst oder entfernst. Kostenlos für die ersten 100.000 Abfragen pro Monat (danach 0,50 $ pro 1.000); der Worker stoppt bei 95.000 pro Monat. Nicht gesetzt: Es läuft nur die eingebaute Prüfung auf Phishing-Muster (ein Passwort- oder Kartenfeld auf einer weniger als 7 Tage alten Seite oder der Name einer großen Marke mit einem Anmeldewort im Titel einer Seite) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | E-Mails zu Abos und Käufen (Testphase endet, Zahlung fehlgeschlagen, Abo beendet, Credits knapp) und eine kurze Willkommensserie. Willkommens- und Tipp-E-Mails gehen nur raus, wenn `EMAIL_POSTAL_ADDRESS` gesetzt ist, und jede hat einen Abmeldelink mit einem Klick |

## Casama Link

Casama Link verbindet deinen Server mit einem Workspace von Casama Cloud. Siehe die [Übersicht zu Casama Link](/guide/casama-link).

| Name                | Standard   | Funktion                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (leer)   | Die Adresse von Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (leer)   | Der Casama Link-Schlüssel des Servers (`kcc_...`). Leer: Casama Link ist aus. Der Server speichert ihn einmal in seinem Vault und liest ihn danach von dort. |

Für die Modelle von Casama Cloud brauchst du diese beiden nicht. **Einstellungen → Modelle → Casama Cloud** (oder `casama selfhost cloud-models on`) speichert den Schlüssel selbst im Vault und startet den Server nie neu. Ohne `CASAMA_CLOUD_URL` nutzt der Server `CASAMA_LICENSE_SERVER` (standardmäßig `https://api.casama.ai`) als Adresse von Casama Cloud.

Sind beide gesetzt:

- laufen Benachrichtigungen über Casama Cloud, wenn der Schlüssel sie senden darf und `FCM_SERVICE_ACCOUNT` leer ist;
- ist der Computer-Anbieter `casama-cloud` verfügbar, wenn der Schlüssel den Scope `computers` hat;
- kann ein Workspace einen OpenRouter-Modellschlüssel mit der Basis-URL `<cloud>/link/v1/models` und dem Casama Link-Schlüssel als Schlüssel hinzufügen, wenn der Schlüssel den Scope `models` hat.

Siehe [Cloud-Computer und Credits](/self-hosting/casama-link-cloud).

**Fernzugriff.** `casama selfhost remote on` (oder **Auf deinem Telefon nutzen** in der Desktop-App) schreibt die Einstellungen unten zusammen mit den beiden oben und ändert die Adresse und die Einstellungen zur Registrierung. Setze diese nicht von Hand; siehe [Was gesetzt wird](/self-hosting/remote-access#what-gets-set).

| Name                     | Standard   | Funktion                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: Der Server behält über Casama Link eine öffentliche Adresse, der Container `connector` läuft (Compose-Profil `link`), und der Container `turn` leitet an das Relay von Casama Cloud weiter. |
| `CASAMA_INSTANCE_ID`     | (leer)   | Die ID dieses Servers bei Casama Cloud. Dieselbe ID bekommt dieselbe Adresse.    |
| `CASAMA_LOCAL_URL`       | (leer)   | Die Adresse auf dem Computer des Servers selbst, die seine eigene App weiter nutzt. |
| `SIGNUP_INVITED_ONLY`    | (leer)   | `true`: Nur eine E-Mail-Adresse mit offener Workspace-Einladung kann ein Konto anlegen. Braucht den Registrierungs-Hook. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Wohin der Container `turn` die Computer der Bots für die Live-Ansicht abseits des Computers weiterleitet. Es muss zum Relay von Casama Cloud passen. |

Compose setzt für die API außerdem `CASAMA_LINK_TOKEN_FILE` (`/link/token`, wo die API das Geheimnis des Connectors auf dem Volume `link` aufbewahrt) und `CONNECTOR_URL` (`http://connector:2000`, die Bereitschaftsprüfung des Connectors).

## Websites und Domains

Eine Website ist eine Seite, die unter einer eigenen Adresse im Web steht (siehe [Websites und Domains](/guide/sites-and-domains)). Websites werden über den Seiten-Port ausgeliefert (`PAGES_PORT`, 8790 in Compose), denselben Prozess, der `PAGES_URL` ausliefert, ausgewählt über den Hostnamen der Anfrage.

Website-Adressen sind aus, bis du eine Website-Domain setzt:

1. Wähle eine Domain, die nur für Websites genutzt wird, nie die Domain deiner App oder API: Eine Website dort könnte die Cookies der App lesen. Zum Beispiel `sites.example.com` oder eine eigene Domain.
2. Richte einen Wildcard-Eintrag auf den Seiten-Port: `*.sites.example.com` und `sites.example.com` auf den Server (oder auf deinen Tunnel oder Proxy, der sie an Port 8790 weiterleitet), mit einem Wildcard-Zertifikat. Hinter Cloudflare Tunnel deckt eine einzige Catch-all-Ingress-Regel auf `http://api:8790` jede Adresse ab.
3. Setze `CASAMA_SITES_ZONE=sites.example.com` und starte die API neu.

| Name                | Standard            | Funktion                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (leer: Websites aus) | Die Website-Domain. Jede Website bekommt `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (leer)     | Die Adresse, auf die Personen eine nackte Domain (`example.com`) richten, wenn sie ihre eigene Domain verbinden. |
| `CASAMA_SITES_SERVER_IPV6` | (leer)     | Dasselbe für IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: Der Eintrag einer nackten Domain zeigt auf den Server, und die Domain wird an `www` weitergeleitet. `aname`: Der DNS-Anbieter der Personen löst einen CNAME an der nackten Domain auf (ALIAS/ANAME), und die nackte Domain wird direkt ausgeliefert. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare und Google | DNS-over-HTTPS-Resolver, mit denen die Einträge einer verbundenen Domain geprüft werden, kommagetrennt. |

Die Namen `www`, `mail`, `api` und andere, die für den Server reserviert sind, kann keine Website belegen; ebenso wenig Namen, die mit `d-` gefolgt von 16 Zeichen beginnen, denn die sind für verbundene Domains reserviert.

### Verbundene Domains

Personen können eine Website auf ihre eigene Domain legen, sobald dein Server Zertifikate für beliebige Hostnamen erstellen kann. Wähle eine Variante:

- **Deine eigene Edge** (`CASAMA_SITES_OWN_EDGE=true`): Das Caddy des Stacks erstellt ein Zertifikat, wenn ein Name zum ersten Mal geöffnet wird, nachdem es die API gefragt hat (`http://api:8787/internal/tls-ask`). Diese sagt nur bei einer aktiven Website-Adresse oder einem Domain-Host, für den sie einen Nachweis hat, Ja. Derselbe Schalter schaltet die Catch-all-Website von Caddy ein (`sites-edge-true.caddy`), sodass damit auch die Adressen deiner Website-Domain ausgeliefert werden. Die Ports 80 und 443 müssen Caddy direkt erreichen, nicht über einen Tunnel. Personen fügen einen `A`/`AAAA`-Eintrag auf `CASAMA_SITES_SERVER_IPV4`/`IPV6` hinzu (oder einen CNAME auf deinen Seiten-Host) sowie einen `TXT`-Eintrag, der belegt, dass die Domain ihnen gehört.
- **Cloudflare for SaaS** (die drei Einstellungen `CASAMA_SITES_CF_*`): Cloudflare erstellt die Zertifikate für eigene Hostnamen in der Zone deiner Website-Domain, und du nutzt weiterhin einen Tunnel.

| Name                      | Standard   | Funktion                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: Dein eigenes Caddy erstellt die Zertifikate (On-Demand-TLS).        |
| `CASAMA_SITES_CF_ZONE_ID` | (leer)   | Die Cloudflare-Zone der Website-Domain, mit eingeschaltetem Cloudflare for SaaS.      |
| `CASAMA_SITES_CF_API_TOKEN` | (leer) | Ein Token mit „SSL and Certificates: Edit“ nur für diese Zone.            |
| `CASAMA_SITES_CF_API_URL` | Die API von Cloudflare | Nur für Tests.                                                 |

Ohne beides wird **Eigene Domain verwenden** nicht angeboten. Domains über Casama kaufen kann man nur bei Casama Cloud; auf selbst gehosteten Servern bleibt er aus, solange du kein Registrar-Konto einrichtest (siehe `docs/DOMAINS-RUNBOOK.md` im Repository).

## Telemetrie und Observability

| Name                           | Standard                                   | Funktion                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` sendet einmal pro Woche anonyme Zahlen (siehe unten).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Wohin die Telemetrie geht.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry, wenn `SENTRY_DSN` gesetzt ist, sonst PostHog, wenn `POSTHOG_API_KEY` gesetzt ist, sonst nichts), `sentry`, `posthog` oder `none`. |
| `SENTRY_DSN`                   | (leer)                                   | Ein DSN im Sentry-Protokoll: sentry.io, selbst gehostetes Sentry oder GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (leer)                                   | PostHog-Projektschlüssel für Fehlerberichte (und für Produktanalysen bei `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` sendet Produkt-Events und tägliche Zusammenfassungen an deine Analyse: PostHog, Google Analytics 4 oder beide (Casama Cloud schaltet es ein). Braucht die Schlüssel von mindestens einem. Personen und Workspaces, die widersprochen haben, werden übersprungen. |
| `ANALYTICS_PROVIDERS`          | (jeder Anbieter mit Schlüsseln)                | Welche Anbieter Produkt-Events bekommen: `posthog`, `ga4`, `posthog,ga4` oder `none`. Lass es leer, um jeden Anbieter zu nutzen, dessen Schlüssel gesetzt sind. |
| `GA4_MEASUREMENT_ID`           | (leer)                                   | Google Analytics 4 (kostenlos): die Mess-ID (`G-…`) eines Web-Datenstreams für Server-Events.                       |
| `GA4_API_SECRET`               | (leer)                                   | Ein API-Secret für das Measurement Protocol dieses Streams (Verwaltung → Datenstreams → der Stream → Measurement Protocol API-Secrets). |
| `GA4_PROPERTY_ID`              | (leer)                                   | Optional. Die numerische GA4-Property-ID: Zusammen mit der Einstellung unten wird ein gelöschtes Konto auch aus GA4 entfernt.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (leer)                                   | Der JSON-Schlüssel eines Google-Dienstkontos mit Bearbeiterrechten für diese Property, für diese Löschungen.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Das Tag `environment` an Analyse- und Fehler-Events: `production`, `staging` oder `development`.                       |
| `INTERNAL_EMAILS`              | (leer)                                   | Kommagetrennte E-Mail-Adressen deiner eigenen Konten und Testkonten. Ihre Events werden als intern markiert (`is_internal` in PostHog, `traffic_type=internal` in Google Analytics), damit du sie herausfiltern kannst. Die Adressen werden an keinen der beiden Dienste gesendet. |
| `INTERNAL_EMAIL_DOMAINS`       | (leer)                                   | Dasselbe für ganze Domains (`example.com`). Groß- und Kleinschreibung spielt keine Rolle.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (leer)                                   | Optional. Ein persönlicher PostHog-API-Schlüssel mit Schreibrecht für Personen: Wird ein Konto gelöscht, werden auch seine Person und seine Events in PostHog gelöscht. |
| `POSTHOG_PROJECT_ID`           | (leer)                                   | Das PostHog-Projekt, zu dem der Schlüssel oben gehört.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Die App-Adresse von PostHog für das Löschen von Personen (deine Region oder deine selbst gehostete Adresse).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Die Ingest-Adresse von PostHog, für eine andere Region oder ein selbst gehostetes PostHog.                                               |
| `LOG_LEVEL`                    | `info`                                    | Der Detailgrad der Logs von API und Worker: `debug`, `info`, `warn` oder `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (leer)                                   | Sendet Traces an einen OpenTelemetry-Collector.                                                                           |
| `LANGFUSE_BASE_URL`            | (leer)                                   | Die Adresse von Langfuse. Mit allen drei Langfuse-Einstellungen senden Läufe LLM-Traces (Workspaces können widersprechen).                   |
| `LANGFUSE_PUBLIC_KEY`          | (leer)                                   | Öffentlicher Schlüssel von Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (leer)                                   | Geheimer Schlüssel von Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Generiert                                 | Bearer-Token für Prometheus-Metriken unter `/metrics`. Ohne es ist `/metrics` in Produktion aus.                     |

**Telemetrie** ist aus, solange du sie nicht einschaltest. Mit `TELEMETRY=on` sendet der Worker einmal pro Woche eine zufällige Instanz-ID, die Casama-Version und zwei Zahlen: Bots und Nutzer, die in den letzten 7 Tagen aktiv waren. Sonst nichts: keine Namen, E-Mails, Inhalte, Schlüssel oder Adressen.

**Produktanalysen** gehen nur dorthin, wohin du sie schickst. Jeder Anbieter wird eingeschaltet, wenn seine Schlüssel gesetzt sind; `ANALYTICS_PROVIDERS` wählt in einer Zeile zwischen ihnen aus (zum Beispiel `ga4`, um nur Google Analytics zu nutzen, oder `none`, um alle zu stoppen und die Schlüssel zu behalten). GA4 bekommt nur Events, die an eine Person gebunden sind: Events auf Workspace-Ebene und die täglichen Zusammenfassungen bleiben bei PostHog. Selbst gebaute Apps senden Analysedaten nur, wenn ihre `client/config/telemetry.json` einen Anbieter nennt (siehe das README des Clients).

**Fehlerberichte** werden bereinigt, bevor sie rausgehen: Request-Bodys, Header, Cookies und Nutzer werden entfernt, und Werte, die wie Geheimnisse aussehen, sowie E-Mail-Adressen werden geschwärzt. Selbst gebaute Apps können mit `CRASHLYTICS_ENABLED=true` in `client/config/telemetry.json` auch an dein eigenes Firebase Crashlytics berichten (iOS, Android und macOS); das folgt dem Schalter „Nutzungsdaten und Absturzberichte teilen“ der App.

### Welcher Absturzmelder läuft

Eine App betreibt immer nur einen Absturzmelder (D-417): Sentry, Firebase Crashlytics oder die Fehlerverfolgung von PostHog, oder keinen. Zwei gleichzeitig würden sich um native Absturzsignale streiten und denselben Absturz auf zwei Dashboards aufteilen. Der Build deiner Apps entscheidet, was sie betreiben können: Sentry braucht `SENTRY_DSN`, PostHog braucht `POSTHOG_API_KEY`, Crashlytics braucht `CRASHLYTICS_ENABLED=true` und ein Firebase-Projekt und läuft nur auf iOS, Android und macOS, und `ERROR_REPORTING=none` schließt alle aus.

Welcher läuft, kannst du ohne neuen Build umstellen, über die Remote-App-Einstellungen unter Admin → App settings ([Remote-App-Einstellungen](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Schlüssel sind `default` und die Plattformen `ios`, `android`, `macos`, `windows`, `linux` und `web`; Werte sind `sentry`, `crashlytics`, `posthog` oder `none`. Bei jedem Start, bevor ein Melder startet, wählt die App:

1. den Wert dieser Plattform, sonst `default`, aus den Einstellungen, die sie bei ihrer letzten Prüfung gespeichert hat;
2. ist der nicht gesetzt oder kann der Build ihn auf dieser Plattform nicht betreiben, das eigene `ERROR_REPORTING` des Builds (`auto` heißt Sentry, wenn es einen DSN gibt, sonst PostHog, wenn es einen Schlüssel gibt);
3. kann der Build auch das nicht betreiben, keinen.

`none` schaltet Absturzberichte immer ab. Eine Änderung erreicht eine App innerhalb einer halben Stunde und wirkt beim nächsten Start; Apps, die die Einstellung nicht kennen, ignorieren sie. Der Schalter „Nutzungsdaten und Absturzberichte teilen“ schaltet den gewählten Melder weiterhin ab. Die Produktanalysen von PostHog hängen nicht von dieser Einstellung ab. Offizielle Builds laden Absturzsymbole zu jedem Melder hoch, für den sie eingerichtet sind (scripts/upload-symbols.sh), sodass ein Wechsel Abstürze nie unlesbar macht. Die Support-Details (Einstellungen → Hilfe) zeigen den genutzten Melder.

## Backups und Warnungen

Diese lesen die optionalen Profile `backup` und `monitoring`, nicht der Server. Erklärt werden sie unter „Betrieb“.

| Name | Funktion |
| --- | --- |
| `CASAMA_BACKUPS` | `on`, sobald du mit `--backups` installiert hast, damit ein erneuter Aufruf des Installers das Profil `backup` behält. |
| `BACKUP_*` | Wohin und wann der Container `backup` hochlädt. Siehe [Externe Backups](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Wohin Alertmanager Warnungen per E-Mail schickt, über die SMTP-Einstellungen oben. Siehe [Warnungen](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Wird von `casama selfhost backup` aus deiner Shell gelesen, nicht aus `.env`: age-Empfänger für `--encrypt`. |

## Geheimnisspeicher

Die benannten Geheimnisse der Bots liegen standardmäßig in Supabase Vault in deiner Datenbank. Ein Workspace-Admin kann sie stattdessen in Infisical aufbewahren, unter Workspace-Einstellungen → **Wo Geheimnisse aufbewahrt werden**, mit Client-ID und Secret einer Machine Identity. Dafür gibt es keine Servereinstellung. Die übrigen Zugangsdaten von Casama (Modellschlüssel, Verbindungstokens) bleiben in jedem Fall im Vault.

## Verschlüsselungsschlüssel

Die Verschlüsselung ruhender Daten versiegelt in Postgres Nachrichteninhalte, Lauf-Events, Erinnerungen, Zusammenfassungen, Ticket-Texte, Seiten und Wissen. Sie ist standardmäßig aus und wird pro Workspace von dessen Inhabern eingeschaltet, sobald der Server einen Schlüssel hat.

| Name                               | Standard         | Funktion                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (generiert)     | Der Serverschlüssel, der die Workspace-Schlüssel umhüllt: 32 Bytes, base64. `install.sh` erzeugt einen, sofern KMS nicht gesetzt ist; sichere ihn. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (leer)         | Ältere Schlüssel während einer Rotation, kommagetrennt.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (leer)         | Stattdessen AWS KMS nutzen: die ID oder ARN des Schlüssels.                                                                       |
| `CONTENT_KMS_REGION`               | (leer)         | Die Region des KMS-Schlüssels.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (leer)         | AWS-Zugangsdaten für KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (leer)         | AWS-Zugangsdaten für KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (leer)         | Optionales Session-Token für temporäre Zugangsdaten.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (aus)    | `on` speichert Gesundheitsdaten nur für Workspaces mit eingeschalteter Verschlüsselung ruhender Daten.                                         |

::: danger Den Schlüssel sichern
Ohne den Schlüssel lassen sich verschlüsselte Inhalte nicht lesen. Bewahre eine Kopie an einem anderen Ort als dem Server auf.
:::

**Den Serverschlüssel rotieren:**

1. Erzeuge mit `openssl rand -base64 32` einen neuen Schlüssel.
2. Verschiebe den aktuellen Wert nach `CONTENT_ENCRYPTION_KEY_PREVIOUS` und setze den neuen Schlüssel in `CONTENT_ENCRYPTION_KEY`.
3. Führe `casama selfhost up` aus.
4. Warte mindestens eine Stunde. Die stündliche Wartung des Workers umhüllt jeden Workspace-Schlüssel neu, der noch den alten Serverschlüssel nutzt. Inhaber können ihren Workspace auch sofort in den Workspace-Einstellungen rotieren.
5. Entferne `CONTENT_ENCRYPTION_KEY_PREVIOUS` und führe `casama selfhost up` erneut aus.

Die Rotation umhüllt Workspace-Schlüssel und die Schlüssel für „Über dich“ der Personen neu; Zeilen schreibt sie nicht um. Die Suche kann nicht in versiegelten Text hineinsehen: Gedächtnis- und Wissenssuche nutzen nur Embeddings, die unverschlüsselt bleiben.

**Wenn die Datenbank abgeflossen ist:** Den Serverschlüssel zu rotieren reicht nicht, denn eine Kopie der Datenbank plus der alte Serverschlüssel öffnet weiterhin die alten Datenschlüssel. Ersetze auch die Datenschlüssel:

1. Rotiere den Serverschlüssel wie oben.
2. Rufe als Inhaber der Instanz `POST /v1/admin/encryption/replace-keys` auf. Das ersetzt den Datenschlüssel jedes Workspace und den Schlüssel für „Über dich“ jeder Person. Ein Workspace-Inhaber kann dasselbe für einen Workspace mit `POST /v1/orgs/{id}/encryption/replace-key` tun.
3. Der Worker verschlüsselt im Hintergrund jede Zeile mit den neuen Schlüsseln neu, 500 Zeilen pro Spalte und Minute. Zeilen werden im Server entschlüsselt und erneut verschlüsselt, nie in Postgres, und lassen sich die ganze Zeit normal lesen. Der Verschlüsselungsstatus des Workspace zeigt `rekeying: true`, bis es fertig ist.
4. Ein alter Schlüssel wird 15 Minuten nach dem Umzug seiner letzten Zeile gelöscht, sobald nirgends in der Datenbank mehr ein damit verschlüsselter Wert steht.

Inhalte in der abgeflossenen Kopie bleiben für alle lesbar, die sie haben; das Ersetzen der Schlüssel schützt alles ab diesem Zeitpunkt.

## Weiterleitung des Audit-Logs und Enterprise-Funktionen

SAML-Single-Sign-on, Export des Audit-Logs und Weiterleitung des Audit-Logs brauchen eine Business-Lizenz, die sie enthält (Jahreslizenzen bringen Single Sign-on und Audit-Weiterleitung mit). Der Schlüssel kommt in `CASAMA_LICENSE_KEY` oder wird in der App eingegeben; siehe [Lizenzen](/self-hosting/licenses). Siehe [Weiterleitung des Audit-Logs](/self-hosting/operations#audit-log-forwarding).

## Datenschutz und Aufbewahrung

| Name                           | Standard   | Funktion                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Tage zwischen dem Antrag auf Kontolöschung und dem endgültigen Löschen (0 bis 30).                                            |

Gelöschte Konten werden zusammen mit den Workspaces, die ihnen allein gehören, und ihren Computer-Snapshots endgültig gelöscht. Lauf-Events werden gemäß der Aufbewahrungseinstellung jedes Workspace aufbewahrt (standardmäßig 180 Tage). Siehe [Datenschutz](/guide/privacy).

## Erweiterte Einstellungen

Server und Supervisor lesen diese, aber die mitgelieferte Compose-Datei gibt sie nicht weiter. Füge sie zu `environment:` des Dienstes in der Compose-Datei in deinem Installationsordner hinzu. Ein Update ersetzt diese Datei, also notiere dir deine Änderungen. API und Worker teilen sich den Block `x-casama` ganz oben:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Setze dann den Wert in `.env` und führe `casama selfhost up` aus. Ein Update ersetzt die Compose-Datei, also trage deine Änderung danach erneut ein.

**API und Worker:**

| Name                       | Standard             | Funktion                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Die eigenen Geräte der Personen als Bot-Computer über die Desktop-Begleit-App.                         |
| `EMBEDDINGS`               | `auto`              | `auto` bettet Erinnerungen mit dem OpenAI-Schlüssel des Workspace ein, wenn er einen hat; `none` nutzt nur die Volltextsuche. |
| `AI_GATEWAY_PROVIDERS`     | (alle)               | Beschränkt AI Gateway auf einige Anbieter, kommagetrennt: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (leer)             | Ein Link zu einem Trace-Viewer mit `{trace_id}`, angezeigt in den Zeitleisten der Läufe.                          |
| `TURN_TLS_PORT`            | (leer)             | Bietet zusätzlich eine `turns:`-Adresse auf diesem Port an. Das mitgelieferte Relay bietet kein TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (der von AWS)             | Ein eigener KMS-Endpunkt, zum Beispiel ein VPC-Endpunkt.                                            |
| `MODEL_PRICES_URL`         | Die Modellliste von OpenRouter | Wo der Worker einmal am Tag Modellpreise liest, für die Kosten bei Läufen und Budgets. `off` nutzt nur die eingebaute Tabelle. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Das Gemini-Live-Modell für Live-Anrufe (genutzt, wenn ein Workspace einen Google-AI-Schlüssel hat).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Wann ein Live-Anruf gekürzt wird: Sobald das Gespräch den Auslöser überschreitet, werden seine ältesten Beiträge entfernt, bis das Ziel übrig ist. Ein Gespräch in beide Richtungen sind etwa 1.500 Tokens pro Minute, daher kürzen die Standardwerte nach etwa fünf Minuten Gespräch und behalten die letzten zwei. Gemini Live berechnet jeden Beitrag für den ganzen bisherigen Anruf, also machen niedrigere Werte lange Anrufe günstiger, und höhere lassen den Bot mehr vom Anruf behalten. Die Anweisungen und Tools des Bots zählen nicht mit; sie gehen so oder so mit jedem Beitrag mit. Beide Werte müssen mindestens `1000` sein, und das Ziel muss unter dem Auslöser liegen. |
| `PDF_CHROMIUM_PATH`        | (leer: PDF-Export aus) | Ein Chromium-Binary im eigenen Image der API, genutzt, wenn `PDF_RENDERER_URL` leer ist. Chromium kann seine Sandbox in einem normalen Container nicht halten, nimm also lieber [den Sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (leer)             | Das Signaturgeheimnis eines Composio-Webhook-Abonnements auf `<PUBLIC_API_URL>/hooks/composio`. Damit starten neue Mails und Kalenderänderungen in über Composio verbundenen Apps den Meldungs-Scan eines Bots früher; ohne bleiben die Scans bei ihrem Zeitplan. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (leer: Bot-Token einfügen) | Eine eigene Slack-App, um Bots mit einem Klick in Slack-Workspaces zu installieren (Manifest in `infra/slack/`). Ohne sie verbinden Personen Slack mit einem Bot-Token. Siehe [Chat-Apps](/guide/chat-apps). |

**Supervisor:**

| Name                   | Standard         | Funktion                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPUs für jeden neuen Computer.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPUs, die ein Computer nutzen darf, solange die Maschine sie frei hat; sein Anteil an einer ausgelasteten Maschine richtet sich weiter nach seiner Größe. |
| `DEFAULT_PROVIDER`     | `docker`        | Der Anbieter für Computer, die den Standard anfordern. Siehe [Computer-Anbieter](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Wie lange der Streamer der Live-Ansicht weiterläuft, nachdem der letzte Zuschauer gegangen ist.               |
| `OBJECT_STORE`, `S3_*` | Dateisystem      | Siehe [Objektspeicher](#object-storage).                                                    |
| Einstellungen der Anbieter      | (keine)          | Siehe [Computer-Anbieter](/self-hosting/computers).                                        |

**Egress-Proxy:**

| Name                    | Standard   | Funktion                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (leer)   | Weitere Adressbereiche, die für Computer gesperrt werden, zusätzlich zu den eingebauten privaten Bereichen. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Mit `EGRESS_ABUSE=on`: neue Verbindungen pro Minute, die ein Computer zu einem Host öffnen darf. Darüber antwortet der Proxy mit 429 (`X-Casama-Egress: flood`) und meldet eine Flut; drei in einer Stunde sperren den Workspace. `0` schaltet das ab. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Mit `EGRESS_ABUSE=on`: die Upload-Obergrenze jedes Computers in Mbit/s, gemittelt über etwa eine Minute (ein Schub im Umfang von 10 Sekunden läuft mit voller Geschwindigkeit). Darüber liest der Proxy langsamer vom Computer, statt ihn abzuschneiden. Downloads sind nicht begrenzt. `0` schaltet das ab. |

**Nur für Tests und Entwicklung.** Der Server liest außerdem Namen, die ihn auf Attrappen umleiten oder Modellaufrufe aufzeichnen. Setze sie nie auf einem echten Server: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` und `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` sowie `EGRESS_PROXY_PORT` und `NAME_PREFIX` des Supervisors werden in den Images oder von Compose gesetzt; lass sie in Ruhe.

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Betrieb](/self-hosting/operations)
- [Computer-Anbieter](/self-hosting/computers)
- [Fehlerbehebung](/self-hosting/troubleshooting)
- [Datenschutz](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)
