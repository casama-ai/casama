# Configuratie

Elke instelling voor een Compose-installatie staat in één bestand: `.env`. Het installatieprogramma schrijft het bij de eerste run met gegenereerde geheimen en een paar standaarden. Deze pagina somt elke instelling op die je daar kunt zetten, gegroepeerd per onderwerp, met de standaardwaarde en wat de instelling doet.

`images.env`, ernaast, zet de images van de release die je draait vast; het installatieprogramma en updates schrijven het. Zie [Database en authenticatie](#database-and-auth) voor de instellingen die Compose voor je zet.

## Een instelling wijzigen

1. Bewerk `.env`. Gebruik één `NAME=value` per regel. Een lege waarde telt als niet ingesteld.
2. Pas het toe:

   ```sh
   casama selfhost up
   ```

   Of zonder de CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose maakt elke service opnieuw aan waarvan de instellingen zijn gewijzigd. Alle Casama-services lezen hun instellingen alleen bij het starten, dus elke wijziging vraagt om deze stap. `docker compose restart` is niet genoeg: dat herstart containers met hun oude instellingen.

::: tip Optionele profielen
`casama selfhost up` noemt geen Compose-profiel behalve `link`, dat het toevoegt zolang toegang op afstand aanstaat. Heb je een instelling gewijzigd voor monitoring, zoeken, pagina-pdf's of back-ups, voeg dan het profiel toe: `docker compose ... --profile monitoring up -d`. Docker Compose leest `COMPOSE_PROFILES` ook uit het env-bestand, dus met `COMPOSE_PROFILES=monitoring,web` in `.env` blijven ze voor elke opdracht aan. Als je `./install.sh` opnieuw uitvoert, wordt het profiel `backup` vanzelf toegevoegd zodra je met `--backups` hebt geïnstalleerd.
:::

Sommige instellingen worden door de server gelezen maar niet doorgegeven door het meegeleverde compose-bestand. Ze staan onder [Geavanceerde instellingen](#advanced-settings), met hoe je ze toevoegt.

## Kern en URL's

| Naam                     | Standaard                         | Wat het doet                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Ingesteld door het installatieprogramma            | Wat Caddy serveert: een domein (`casama.example.com`, automatische HTTPS) of `:80` (gewone HTTP, voor `--local` of achter een andere proxy).      |
| `CASAMA_PUBLIC_URL`      | Ingesteld door het installatieprogramma            | Het openbare adres, bijvoorbeeld `https://casama.example.com`. Gebruikt als adres van de API, de app en Supabase en voor Auth-redirects.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Het adres van de webapp, als die op een eigen host wordt geserveerd (bijvoorbeeld `https://app.example.com`). Links in e-mails en uitnodigingen gaan daarheen, tenzij `CASAMA_OPEN_URL` is ingesteld. |
| `CASAMA_OPEN_URL`        | (leeg)                         | Een pagina die links opent in de geïnstalleerde app, anders in de webapp (Casama Cloud gebruikt `https://casama.ai/open`). Leeg: links gaan naar de webapp. |
| `HTTP_PORT`              | `80`                            | Hostpoort waarop Caddy luistert voor HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Hostpoort waarop Caddy luistert voor HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Waarop Caddy Pagina’s serveert: een eigen domein (`pages.example.com`, automatische HTTPS) of een poort.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Het openbare adres van Pagina’s, gebruikt in links naar de pagina’s van bots. Stel het in passend bij `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Hostpoort die Caddy publiceert voor Pagina’s.                                                                                                  |
| `CORS_ORIGINS`           | (leeg)                         | Extra webherkomsten, gescheiden door komma's, die de API vanuit een browser mogen aanroepen. Het openbare adres is altijd toegestaan.                       |
| `CHROME_EXTENSION_IDS`   | De id van Casama voor Chrome         | Extensie-id's die de API vanuit Chrome of Edge mogen aanroepen, gescheiden door komma's. De standaard laat Casama voor Chrome toe. Voeg een id toe om je eigen build toe te staan. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Laat Casama voor Firefox de API aanroepen. Firefox geeft elke installatie een eigen adres, dus die kan niet op id worden vermeld; `false` houdt de extensie buiten. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Verzoeken per minuut op de API en webhooks, per ingelogde gebruiker of anders per IP-adres. Casama Link-endpoints krijgen er tien keer zoveel. |
| `UPDATE_CHECK_URL`       | (leeg: geen updatecontroles)       | Waar de beheerconsole op nieuwe releases controleert, in de vorm van de latest-release-API van GitHub.                                         |
| `CASAMA_IMAGE_SERVER` en de andere `CASAMA_IMAGE_*` | Uit de release, in `images.env` | De exacte image die elke service draait, vastgezet met een digest. Updates schrijven ze opnieuw. |
| `CASAMA_ENGINE_VERSION`  | Uit de release, in `images.env` | De engineversie die je draait.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Hoe lang een API die stopt de verzoeken die die beantwoordt laat afmaken voordat die afsluit.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Als een deploy eerst de nieuwe API start en overdraagt (SIGUSR2), hoe lang de oude nog spraak- en telefoongesprekken blijft dragen.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Hoe lang een worker die stopt de stap waar elke bot mee bezig is laat afmaken; uitvoeringen gaan door op de volgende worker.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Het adres waarop de HTTP-, HTTPS- en Pagina’s-poorten van Caddy luisteren. `--behind-proxy` en `--local` zetten `127.0.0.1`; `--lan` zet `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (leeg: `X-Forwarded-For`)    | Een header die je edge zet met het adres van de aanroeper, voor ratelimieten op verzoeken van uitgelogde mensen. Achter Cloudflare: `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (leeg: de standaard van Auth)         | Hetzelfde voor de inloglimieten per aanroeper van Supabase Auth. Achter Cloudflare: `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Voorvoegsel van de vaste containernamen en van de containers, netwerken en volumes van de computers van bots. Verander het om twee stacks op één machine te draaien. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | De pagina die een inlog-QR-code opent, die de code aan de app doorgeeft. De code staat na `#`, dus de pagina ontvangt hem nooit.           |

**Pagina’s op een eigen domein.** De webpagina’s van bots worden vanaf een aparte origin geserveerd, zodat de scripts van een pagina nooit een origin delen met Casama. Geef ze op een openbare server een eigen naam:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Laat de DNS van de naam naar de server wijzen; Caddy haalt zijn certificaat automatisch op.

**Het adres wijzigen na de installatie.** Het installatieprogramma opnieuw uitvoeren verandert het adres niet. Bewerk deze samen en voer dan `casama selfhost up` uit:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Achter een andere proxy

Als een load balancer of een andere reverse proxy TLS afhandelt:

1. Zet `CASAMA_SITE=:80` zodat Caddy gewone HTTP serveert. `./install.sh --behind-proxy --domain <name>` doet dit.
2. Houd `CASAMA_PUBLIC_URL` op het openbare `https://`-adres.
3. Route je proxy naar de HTTP-poort van Caddy (`HTTP_PORT`), inclusief WebSocket-upgrades.
4. Zet `HTTP_BIND=127.0.0.1` (het installatieprogramma doet dit met `--behind-proxy`). Door Docker gepubliceerde poorten omzeilen de firewall van de host, dus `0.0.0.0` zou gewone HTTP serveren aan iedereen die het IP-adres van de server kan bereiken.
5. Houd poort 3478 (UDP en TCP) rechtstreeks bereikbaar voor liveweergave en zet `TURN_PUBLIC_HOST` (`--turn-host`) op een naam die alleen via DNS naar de server wijst, niet via de HTTP-proxy. Media blijven binnen coturn, dus het relaybereik 49160–49260 hoeft niet open te staan.
6. Als de proxy een tunnel op dezelfde machine is (bijvoorbeeld Cloudflare Tunnel), bereikt elk verzoek Caddy vanaf het eigen adres van de tunnel. Zet `TRUSTED_CLIENT_IP_HEADER` op de header die het echte adres draagt (`cf-connecting-ip` voor Cloudflare), anders delen alle uitgelogde aanroepers één ratelimiet.

## Licentie

| Naam | Standaard | Wat het doet |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` in het selfhost-composebestand | Zet licentiecontroles aan. |
| `CASAMA_INSTANCE_ID` | Gegenereerd | Een willekeurige id voor deze server. Het installatieprogramma schrijft die één keer; bewaar hem. Je licentie is eraan gekoppeld. |
| `CASAMA_LICENSE_KEY` | (leeg) | Een licentiesleutel. De desktopapp schrijft hier je persoonlijke sleutel. Een sleutel die later in de app of met `casama selfhost license` is ingesteld, wordt in de database opgeslagen en wint als die nieuwer is. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Waar de server zijn licentie verlengt. |

Zie [Licenties](/self-hosting/licenses).

## Gegenereerde geheimen

Het installatieprogramma genereert deze bij de eerste run. Bewerk ze niet op een draaiende server, tenzij de tabel zegt dat het veilig is: verschillende zijn in de database of in elkaar verwerkt.

| Naam                     | Wat het is                                                                     | Veilig om te wijzigen?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Wachtwoord voor Postgres en de Supabase-servicerollen                           | Nee. Postgres houdt het wachtwoord waarmee het voor het eerst is gestart.              |
| `WORKER_DB_PASSWORD`     | Wachtwoord voor `casama_worker`, de databaserol met minimale rechten van de worker       | Ja. De service `migrate` zet het bij elke start opnieuw.                |
| `AUTH_HOOK_SECRET`       | Gedeeld geheim voor de aanmeldhook (`v1,whsec_…`), bij Auth en de API         | Ja, als je het op beide plekken wijzigt en Auth en de API herstart.      |
| `JWT_SECRET`             | Ondertekent Supabase-tokens                                                          | Nee. `ANON_KEY` en `SERVICE_ROLE_KEY` zijn ermee ondertekend.               |
| `ANON_KEY`               | Supabase anon-sleutel (een JWT)                                                      | Nee                                                                     |
| `SERVICE_ROLE_KEY`       | Supabase service-role-sleutel (een JWT)                                              | Nee                                                                     |
| `SECRET_KEY_BASE`        | Het geheim van Supabase Realtime                                                     | Nee                                                                     |
| `REALTIME_ENC_KEY`       | De versleutelingssleutel van Supabase Realtime                                             | Nee                                                                     |
| `SAML_PRIVATE_KEY`       | De SAML-ondertekeningssleutel van Supabase Auth (RSA, PKCS#1, base64 DER)                     | Nee                                                                     |
| `SUPERVISOR_TOKEN`       | Het token van de API en worker voor de supervisor (16+ tekens)                 | Ja, met een volledige `casama selfhost up`                                   |
| `COMPUTER_TOKEN_SECRET`  | Leidt de eigen tokens van elke computer af                                             | Nee. Bestaande computers zouden niet meer antwoorden.                            |
| `EGRESS_CONTROL_TOKEN`   | Het token van de supervisor voor de besturings-API van de egress-proxy                      | Ja, met een volledige `casama selfhost up`                                   |
| `INTERNAL_TOKEN`         | Gedeeld geheim voor de interne endpoints van de API (32+ tekens)                | Ja, met een volledige `casama selfhost up`                                   |
| `TURN_SECRET`            | Gedeeld geheim van coturn voor kortlevende inloggegevens voor liveweergave (16+ tekens)   | Ja, met een volledige `casama selfhost up`                                   |
| `SEARXNG_SECRET`         | Eigen geheim van SearXNG (zoekprofiel)                                          | Ja, met een volledige `casama selfhost up`                                   |
| `METRICS_TOKEN`          | Bearer-token voor `/metrics` (16+ tekens)                                   | Ja. Prometheus pakt het op als het herstart.                           |
| `GRAFANA_ADMIN_PASSWORD` | Het `admin`-wachtwoord van Grafana (monitoringprofiel)                                | Alleen vóór de eerste start van Grafana; wijzig het daarna in Grafana.     |

Het installatieprogramma genereert ook `CONTENT_ENCRYPTION_KEY`, tenzij je AWS KMS gebruikt. Zie [Versleutelingssleutels](#encryption-keys): die kan niet net als de andere worden gewijzigd.

## Database en authenticatie

Compose verbindt deze voor de API en worker vanuit de gegenereerde geheimen. Stel ze alleen zelf in bij een aangepaste opzet.

| Naam                        | Standaard                       | Wat het doet                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` of `worker`. De API en worker zijn dezelfde image.                                                     |
| `PORT`                      | `8787`                        | De HTTP-poort van de API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Zet `production` in productie (Compose doet dat).                                                                |
| `DATABASE_URL`              | Vereist                      | Postgres-URL met volledige toegang, voor de API.                                                                    |
| `WORKER_DATABASE_URL`       | Valt terug op `DATABASE_URL`  | De URL met minimale rechten van de worker (`casama_worker`). Compose bouwt hem op uit `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Vereist                      | Het openbare adres van Supabase. Compose gebruikt `CASAMA_PUBLIC_URL`, omdat Caddy `/auth/v1` en aanverwante paden routeert.        |
| `SUPABASE_ANON_KEY`         | Vereist                      | Supabase anon-sleutel. De apps krijgen hem van de server.                                                            |
| `SUPABASE_JWT_SECRET`       | (leeg: verifiëren met JWKS)     | Het HS256-geheim van Supabase. Als het niet is ingesteld, worden tokens gecontroleerd met de JWKS van het project.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (leeg)                       | Nodig voor SAML-SSO-beheer en voor inlogcodes (scannen om in te loggen).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Hoe de server Supabase zelf bereikt. Compose gebruikt `http://kong:8000`, omdat het openbare adres van binnen de stack mogelijk niet antwoordt. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Het openbare adres van de app. Altijd toegestaan door CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Waar links in e-mails, uitnodigingen en gedeelde items beginnen, wanneer een pagina ze aan de geïnstalleerde app moet doorgeven (D-326). Compose gebruikt `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | De origin van het verzoek          | Het openbare adres van de API, gebruikt in OAuth-redirects, webhooks voor telefoongesprekken en liveweergave.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Openbaar adres van Pagina’s. Compose zet het vanuit `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (niet ingesteld: Pagina’s worden niet geserveerd)     | Poort waarop het API-proces Pagina’s serveert. Compose gebruikt `8790` binnen de stack.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Hoe de worker de interne endpoints van de API bereikt.                                                           |
| `INTERNAL_TOKEN`            | Afgeleid van `DATABASE_URL`   | Gedeeld geheim voor interne endpoints. Stel altijd een willekeurige waarde in; de server waarschuwt in productie als die ontbreekt.  |
| `SERVER_ALARM_TOKEN`        | (niet ingesteld: route uit)            | Bearer-token voor `POST /hooks/server-alarm`: het eigen monitoringscript van een host stuurt er een melding naar de eigenaar mee.      |
| `SUPERVISOR_URL`            | (niet ingesteld: geen computers)         | Het adres van de sandbox-supervisor. Compose gebruikt `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (niet ingesteld)                       | Token voor de supervisor.                                                                                      |

## Pagina-pdf’s

**Pdf exporteren** op een pagina print die met Chromium zonder bureaublad. Chromium kan zijn eigen sandbox niet behouden in een gewone container, dus draait het in een eigen container (Gotenberg, ongeveer 500 MB) die geen geheimen bevat en op een privénetwerk staat met alleen de API erop: geen internet, geen database. Pagina’s worden geprint op basis van wat de API stuurt; externe URL’s en andere bestanden worden geblokkeerd.

1. Voeg `pdf` toe aan `COMPOSE_PROFILES` in `.env` (of geef `--profile pdf` mee).
2. Zet `PDF_RENDERER_URL=http://pdf:3000` in hetzelfde bestand.
3. Voer `docker compose --env-file .env --env-file images.env up -d` uit.

| Naam               | Standaard                 | Wat het doet                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (leeg: pdf-export uit) | Het adres van de pdf-sidecar. Compose: `http://pdf:3000`. |

### Pdf’s en Word-bestanden die bots maken

Bots maken pdf- en Word-bestanden van tekst in de worker zelf, zonder sidecar en zonder computer. De serverimage bevat Noto Sans CJK voor Chinees, Japans en Koreaans, dus er valt niets in te stellen. Als je de worker buiten de image draait, installeer dan Noto Sans CJK (`NotoSansCJK-Regular.ttc` en `NotoSansCJK-Bold.ttc`) en laat `CJK_FONT_DIR` naar hun map wijzen. Zonder deze lettertypen worden pdf’s in die talen met een duidelijke melding geweigerd; al het andere werkt gewoon.

| Naam           | Standaard                          | Wat het doet                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Map met de Noto Sans CJK-collecties.      |

## Uitnodigingslinks

Uitnodigingslinks zijn `<PUBLIC_APP_URL>/join/<token>`. Als de webapp draait, toont die de uitnodiging; zonder webapp stuurt Caddy `/join/*` naar een kleine pagina van de API met **Openen in Casama**. Om links rechtstreeks de geïnstalleerde apps te laten openen, publiceer je de app-linkbestanden:

| Naam                  | Standaard            | Wat het doet                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (leeg: geen bestand)   | iOS-app-id’s (`TEAMID.ai.casama.app`, kommagescheiden) voor `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Android-pakket voor `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (leeg: geen bestand)   | SHA-256-vingerafdrukken van de Android-ondertekeningscertificaten, kommagescheiden.                       |
| `APP_STORE_URL`       | (leeg)            | App Store-pagina waarnaar de uitnodigingspagina linkt.                                                      |
| `PLAY_STORE_URL`      | (leeg)            | Google Play-pagina waarnaar de uitnodigingspagina linkt.                                                    |

De apps claimen alleen links voor een domein dat erin is ingebouwd, dus op je eigen domein openen links de uitnodigingspagina, waarvan de knop **Openen in Casama** de app opent en die naar je server wijst.

## E-mail

Supabase Auth verstuurt inloglinks, bevestigingen en wachtwoordresets via SMTP. Casama verstuurt uitnodigingen via dezelfde SMTP-server, of via Resend als `RESEND_API_KEY` is ingesteld. E-mail is optioneel: zonder e-mail loggen mensen in met een wachtwoord en geven uitnodigingen een code terug om te delen.

| Naam                | Standaard                        | Wat het doet                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (leeg: Auth verstuurt geen e-mail)   | Je SMTP-server.                                                                                     |
| `SMTP_PORT`         | `587`                          | SMTP-poort. `465` gebruikt TLS vanaf het begin; andere poorten hebben STARTTLS nodig.                                  |
| `SMTP_USER`         | (leeg)                        | SMTP-gebruikersnaam.                                                                                       |
| `SMTP_PASS`         | (leeg)                        | SMTP-wachtwoord.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (leeg)                        | Het adres waarvan Auth-e-mails afkomstig zijn.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Bevestig nieuwe accounts zonder e-mail. Zet op `false` zodra SMTP werkt.                                   |
| `RESEND_API_KEY`    | (leeg)                        | Resend-sleutel voor uitnodigingsmails, gebruikt in plaats van SMTP. Zonder beide geeft een uitnodiging een code terug om te delen.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Afzender van Casama’s eigen e-mails.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (leeg)              | Resend-sleutel waarop de eigen e-mails van Casama terugvallen als de SMTP-server of `RESEND_API_KEY` uitvalt. De e-mails van Auth vallen niet terug. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Afzender voor de back-up. Het domein ervan moet in Resend zijn geverifieerd.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Waar links in de e-mails van Auth uitkomen als de app geen bestemming opgaf. Zet hem op het adres van je webapp.  |
| `EMAIL_TEMPLATE_*`  | De huisstijlsjablonen van Casama     | URL’s van de e-mailsjablonen van Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Overschrijf er een om je eigen sjabloon te gebruiken. |

Links in de e-mails van Auth gaan naar `<CASAMA_PUBLIC_URL>/auth/v1/verify`, die Caddy naar Auth stuurt.

Om e-mailbevestiging en inloglinks aan te zetten:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Aanmeldingen en toegestane lijsten

| Naam                     | Standaard                          | Wat het doet                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (leeg: het eerste account)       | Kommagescheiden e-mailadressen van de eigenaren van de instantie, die de beheerconsole krijgen.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` zet nieuwe aanmeldingen uit in Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (leeg: iedereen)                  | Alleen deze e-mailadressen of domeinen kunnen zich aanmelden, kommagescheiden: `ana@example.com,@example.org` (`example.org` werkt ook voor een domein).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (het installatieprogramma zet `true`) | `true` laat Supabase Auth de aanmeldhook van Casama aanroepen. Nodig voor de toegestane lijst, en reserveert bij het aanmelden de plekken van de licentie. |
| `SIGNUP_WAITLIST`        | `auto`                           | De wachtlijst en uitnodigingspoort van Casama Cloud. `auto` betekent alleen waar facturering aan staat, dus op Casama Cloud. Een zelf gehoste server laat het met rust en er verandert niets. Je eigen schakelaars zijn `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` en `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Waarheen de apps en geweigerde aanmeldingen mensen sturen om zich op de wachtlijst te zetten of een code in te voeren. Alleen gebruikt waar de wachtlijst bestaat.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | De dagelijkse bestedingslimiet die op de OpenRouter-sleutel van Casama Cloud staat, hier gespiegeld. De dagelijkse batch van de wachtlijst slaat een dag over na een dag waarop 60% ervan is overschreden. Alleen gebruikt waar de wachtlijst bestaat. |
| `AUTH_HOOK_SECRET`       | (leeg)                          | Het ondertekeningsgeheim van de hook, `v1,whsec_<base64>`. Gedeeld door Auth en de API.                                                              |
| `SIGNUP_HOOK_URI`        | Ingesteld door het installatieprogramma             | Waar Auth de hook aanroept: `http://host.docker.internal:8787/hooks/auth/before-user-created`, de API op het privénetwerk `signup-hook` van Docker, voor elke installatie (servers van vóór dat netwerk gebruikten `https://<domain>/hooks/auth/before-user-created`; `selfhost update` zet ze over). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Redirect-URL’s die Supabase Auth na het inloggen accepteert, kommagescheiden. Houd de standaard voor de apps: iPhone, Mac en Android komen terug via `casama://`, Windows en Linux via een listener op `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SAML-SSO in Supabase Auth. Werkruimtes registreren hun identiteitsprovider via de API (vereist een zakelijke licentie waarin dit zit).                    |
| `ABUSE_CONTROLS`         | `auto` (uit bij zelf hosten)    | `auto`, `on` of `off`. Bewijzen bij het aanmelden, een geverifieerd e-mailadres voordat computers starten en schorsing bij misbruik van uitgaand verkeer. Bedoeld voor Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` laat de egress-proxy mail- en cryptominingverkeer van computers weigeren en melden.                                          |

Om aanmeldingen tot je team te beperken:

1. Genereer een geheim:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Voeg toe aan `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Voer `casama selfhost up` uit.

De toegestane lijst geldt voor elke inlogmethode, ook Google en Apple. Anderen zien “beperkt tot goedgekeurde e-mailadressen”. Een toegestane lijst zonder hookgeheim weigert elke aanmelding in plaats van iedereen toe te laten.

::: warning
`SIGNUP_HOOK_URI` moet leeg zijn, een `https://`-adres of het adres `http://host.docker.internal:8787/…` van het installatieprogramma. Elk ander gewoon `http://`-adres laat Supabase Auth niet starten, ook als de hook uit staat.
:::

## Inloggen met Apple en Google

Het inlogscherm biedt **Doorgaan met Apple** en **Doorgaan met Google**. Op een nieuwe server staan beide uit, dus mensen loggen in met e-mail tot je deze instelt. Het zijn de accounts waarmee mensen Casama binnenkomen. Een Google-client voor Gmail, Agenda en Drive is een andere configuratie, onder [Integraties](#integrations) hieronder.

| Naam                     | Standaard | Wat het doet                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` zet Doorgaan met Apple aan.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (leeg) | Kommagescheiden. Eerst de Services-id, dan de app-id `ai.casama.app`. De eerste is de browserflow. De app-id is het systeemvenster op iPhone en Mac.           |
| `APPLE_AUTH_SECRET`      | (leeg) | Het clientgeheim van Apple, een ondertekend token. Het verloopt binnen zes maanden. Maak vóór die tijd een nieuw aan met dezelfde sleutel, anders mislukt inloggen via de browser.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` zet Doorgaan met Google aan.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (leeg) | De web-client-id van Google Cloud. Wil je dat je eigen build van de app het inlogvenster van Google op iPhone en Mac gebruikt, voeg dan na een komma de iOS-client-id toe.           |
| `GOOGLE_AUTH_SECRET`     | (leeg) | Het geheim van die client.                                                                                                                                                 |

Apple en Google sturen mensen allebei terug naar `https://<your domain>/auth/v1/callback`. Registreer exact dat adres. Bij Apple is het de return-URL van de Services-id. Bij Google is het een geautoriseerde redirect-URI van de webclient. Als Apple en Google Auth onder een andere naam dan `CASAMA_PUBLIC_URL` bereiken, zet je dat volledige adres in `AUTH_CALLBACK_URL`.

1. Zet in het Apple Developer-account Sign in with Apple aan voor de app-id `ai.casama.app`. Maak een Services-id en een sleutel aan. Zet de Services-id eerst in `APPLE_AUTH_CLIENT_IDS`, dan `ai.casama.app`.
2. Maak in Google Cloud een OAuth-webclient aan (geen iOS- of Android-client) en kopieer de id en het geheim ervan.
3. Voeg de waarden toe aan `.env` en voer `casama selfhost up` uit.

Apple vraagt apps met Sign in with Apple om de Apple-tokens van iemand in te trekken als die zijn account verwijdert. Geef de server dezelfde Sign in with Apple-sleutel en dat gebeurt: de app geeft door wat Apple bij het inloggen teruggaf, en het verwijderen van het account trekt dat bij Apple in.

| Naam                       | Standaard                | Wat het doet                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (leeg)                | De Sign in with Apple-sleutel: de inhoud van het `.p8`-bestand, of een pad. |
| `APPLE_SIGNIN_KEY_ID`      | (leeg)                | De id van de sleutel.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (leeg)                | Je Apple-team-id.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | De app-id waarmee het systeemvenster inlogt.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | De Services-id die het inloggen via de browser gebruikt.                       |

## Passkeys

Mensen kunnen inloggen met een passkey (Face ID, een vingerafdruk of een schermvergrendeling) zodra ze er een toevoegen via Instellingen → Passkeys. Op je eigen server werkt dit in de browser, onder je domein. De apps uit de App Store en Google Play zijn gekoppeld aan `casama.ai`, dus ze verbergen passkeys als ze met een andere server verbonden zijn.

| Naam                 | Standaard               | Wat het doet                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` zet passkeys aan.                                                               |
| `PASSKEY_RP_ID`      | (leeg)               | Je domein zonder `https://`, bijvoorbeeld `casama.example.com`. Vereist als het aan staat.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Kommagescheiden adressen waarvan de webapp wordt geserveerd, als dat er meer zijn dan het openbare adres. |

Een passkey hoort bij zijn domein. Als je `PASSKEY_RP_ID` later wijzigt, moet iedereen zijn passkey opnieuw toevoegen.

iPhone en Mac gebruiken het systeemvenster van Apple, dus ze hebben `ai.casama.app` nodig in de lijst met client-id’s. Android, Windows, Linux en het web openen de browser, en daar is het geheim voor. Houd `casama://app/login-callback` (Android) en `http://127.0.0.1:*/auth/callback` (Windows en Linux) in `ADDITIONAL_REDIRECT_URLS`. Als de webapp vanaf een ander adres wordt geserveerd, voeg dat adres dan ook toe.

## Modellen en AI Gateway

Mensen voegen hun eigen modelsleutels toe in de app (Instellingen → Modelsleutels) of met `casama credential add`. Elk OpenAI-compatibel endpoint werkt, ook een lokale Ollama. Deze instellingen wijzigen de standaardwaarden voor de hele server.

| Naam                        | Standaard            | Wat het doet                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Standaardmodel voor nieuwe bots op OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Standaardmodel voor nieuwe bots op OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` of `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Bots met meer tools dan dit laden de rest op aanvraag. `0` zet het uit.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (aan)        | `auto`, `on` of `off`. Laat mensen hun ChatGPT-abonnement gebruiken in plaats van een API-sleutel. Elk abonnement dient alleen zijn eigenaar. `auto` staat aan, tenzij facturering aan staat. Zie [Een ChatGPT-abonnement koppelen](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Hoeveel uitvoeringen één worker tegelijk verwerkt. Zie [Schalen](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Hoeveel van die uitvoeringen één werkruimte tegelijk mag hebben lopen; de andere uitvoeringen wachten op hun beurt. `0` zet de limiet uit. |
| `AI_GATEWAY_URL`            | (leeg)            | Stuur modelaanroepen via Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (leeg)            | Token voor een geauthenticeerde gateway, verstuurd als `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (leeg)            | Een Google AI-sleutel voor de hele server: spraakgesprekken in werkruimtes zonder eigen Gemini- of OpenAI-sleutel gebruiken die. Je betaalt Google voor die gesprekken. |
| `LIVE_CALL_RELAY`           | `on`               | `on` of `off`. Met facturering aan lopen spraakgesprekken die uit credits worden betaald via de API (`PUBLIC_API_URL`), die factureert wat Gemini meldt in plaats van wat de app meldt. Zonder facturering, of bij `off`, praat de app rechtstreeks met Gemini. |

Als `AI_GATEWAY_URL` is ingesteld, lopen aanroepen voor sleutels van OpenAI, Anthropic, Google, xAI en OpenRouter via de gateway, voor caching, logs en ratelimieten. Inloggegevens met een eigen basis-URL behouden die.

**Lokale modellen.** Om Ollama te gebruiken dat op de server draait, geef je de server er toegang toe met [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) en voeg je het daarna toe als OpenAI-compatibele inloggegevens, met het adres dat de workercontainer kan bereiken. Op Docker Desktop is dat `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Gebruik op Linux in plaats daarvan het LAN-adres van de host (bijvoorbeeld `http://192.168.1.20:11434/v1`).

Voeg `--embedding-model embeddinggemma` toe (na `ollama pull embeddinggemma`) zodat het zoeken in het geheugen ook lokaal draait, en `--vision-model <name>` voor een model dat afbeeldingen leest maar niet op naam wordt herkend. [Lokale modellen](/guide/bots#local-models) heeft de details.

## Objectopslag

De thuismappen van computers worden gearchiveerd in objectopslag wanneer ze slapen, en herstelpunten worden daar ook bewaard. Standaard slaat de supervisor ze op in het Docker-volume `objects`, wat op één host niets extra’s nodig heeft.

Voor S3-compatibele opslag (SeaweedFS uit het profiel `s3`, Cloudflare R2, AWS S3 en andere) leest de supervisor deze instellingen:

| Naam                    | Standaard                | Wat het doet                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (bestandssysteem)           | `s3` om S3-compatibele opslag te gebruiken.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Map voor de bestandssysteemopslag.                                     |
| `S3_BUCKET`             | Vereist met `s3`     | Naam van de bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, bijvoorbeeld `http://casama-s3:8333` of `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (leeg)                | Regio, bijvoorbeeld `auto` voor R2.                                   |
| `S3_ACCESS_KEY_ID`      | (leeg)                | Toegangssleutel. Het profiel `s3` maakt er ook de SeaweedFS-gebruiker mee aan.  |
| `S3_SECRET_ACCESS_KEY`  | (leeg)                | Geheime sleutel.                                                          |
| `S3_PREFIX`             | (leeg)                | Sleutelvoorvoegsel binnen de bucket.                                        |
| `S3_CREATE_BUCKET`      | (uit)                  | `true` maakt de bucket aan bij het starten.                                  |

::: warning Het meegeleverde composebestand geeft deze niet door aan de supervisor
Alleen `S3_ACCESS_KEY_ID` en `S3_SECRET_ACCESS_KEY` bereiken de service `s3`. Om de supervisor op S3 over te zetten, voeg je de instellingen toe aan de `environment:` van de service `supervisor` in het composebestand, zoals getoond onder [Geavanceerde instellingen](#advanced-settings). Van opslag wisselen verplaatst bestaande archieven niet, dus doe het voordat computers hebben geslapen, of kopieer de inhoud van het volume `objects` zelf naar de bucket.
:::

Met SeaweedFS op dezelfde host:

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

Start het dan met het profiel:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` archiveert alleen het volume `objects`. Maak bij S3 een back-up van de bucket met de tools van je opslagprovider.

### De bestanden van de bibliotheek

De API en worker houden een tweede opslag bij: bestanden die bots in antwoorden doorgeven, die de bibliotheek met hun versies bewaart, en de afbeeldingen, video’s en geluiden in chats. Standaard is dat het Docker-volume `library`, gekoppeld op `/data/library`. Om ze in plaats daarvan in S3-compatibele opslag te bewaren, stel je dit in `.env` in; Compose geeft ze door aan de API en worker:

| Naam                            | Standaard         | Wat het doet                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (bestandssysteem)    | `s3` om S3-compatibele opslag te gebruiken.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Map voor de bestandssysteemopslag.                   |
| `LIBRARY_S3_BUCKET`             | Vereist met `s3` | Naam van de bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, bijvoorbeeld een R2-adres.               |
| `LIBRARY_S3_REGION`             | `auto`          | Regio.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (leeg)         | Toegangssleutel.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (leeg)         | Geheime sleutel.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Sleutelvoorvoegsel binnen de bucket.                      |

De geplande container `backup` bevat het volume `library` (`library.tar.gz`). `casama selfhost backup` niet; zie [Een back-up van je server maken](/self-hosting/operations#back-up-your-server).

## Computers en sandbox

Deze gaan naar de supervisor. Gehoste providers en hun instellingen staan op [Computerproviders](/self-hosting/computers).

| Naam                 | Standaard                 | Wat het doet                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Geheugen voor elke nieuwe computer, in MB. Swap is begrensd op hetzelfde bedrag. De API telt ook een computer zonder geregistreerde grootte als zoveel mee. |
| `COMPUTER_HOST_MEMORY_GB` | Ingesteld door het installatieprogramma | Geheugen dat alle gehoste computers samen mogen gebruiken, in GB. Een start die daarboven uitkomt wacht met `capacity_full`. Het installatieprogramma zet het geheugen van de machine min 4 GB (minimaal 2). `0` betekent geen limiet. Zie [Servercapaciteit](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (uit)               | Hoeveel gestarte computers zonder bureaublad blijven wachten, zodat een nieuwe computer meteen start. Alleen voor de Docker-provider.         |
| `SANDBOX_RUNTIME`    | Ingesteld door het installatieprogramma    | De Docker-runtime voor computers: `runsc` voor gVisor, of leeg voor de standaard van Docker.                                 |

## Netwerk en uitgaand verkeer

| Naam                    | Standaard           | Wat het doet                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (leeg)           | Privénetwerken die de API en worker mogen aanroepen, kommagescheiden CIDR’s, bijvoorbeeld `192.168.1.0/24`. Anders is alles wat privé is geblokkeerd.     |
| `TURN_PUBLIC_HOST`      | Ingesteld door het installatieprogramma | De hostnaam die kijkers gebruiken om het TURN-relay te bereiken. Het domein, `localhost` voor `--local`, of het LAN-adres voor `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Hostpoort waarop het TURN-relay wordt gepubliceerd, en de poort die kijkers krijgen. “Casama op deze computer draaien” verschuift hem als 3478 bezet is.              |
| `TURN_BIND`             | `0.0.0.0`         | Het adres waarop de TURN-poort luistert. `--local` zet `127.0.0.1`; `--lan` zet `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` geldt voor aanroepen die de server doet voor bots en mensen: modelendpoints zoals Ollama, wachtwoordmanagers zoals Vaultwarden, koppelingen, MCP-servers en geheugenbackends. Het verandert niet wat computers kunnen bereiken. De egress-proxy blokkeert voor computers altijd private, loopback-, link-local- (cloudmetadata), CGNAT-, multicast- en gereserveerde adressen.

## Spraak- en telefoongesprekken

Bots die andere nummers bellen via het eigen Twilio-account van een werkruimte, is gebouwd maar voorlopig uitgeschakeld. Om het te proberen, zet je `PHONE_CALLS=true` op de server (bots krijgen de tool `voice.call`) en bouw je de app met `--dart-define=PHONE_CALLS=true` (beheerders zien **Werkruimte-instellingen** → **Telefoongesprekken**). Het heeft een openbaar `https://`-adres nodig, omdat Twilio terugbelt naar `PUBLIC_API_URL` (Compose zet die op `CASAMA_PUBLIC_URL`).

Om iPhones te laten overgaan bij gesprekken via PushKit, en om widgets op iPhone en Mac te vernieuwen op het moment dat er iets verandert, heeft de server een APNs-tokensleutel nodig voor de bundle van de app:

| Naam            | Standaard   | Wat het doet                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (leeg)   | De APNs-tokensleutel: de inhoud van het `.p8`-bestand.     |
| `APNS_KEY_ID`   | (leeg)   | De id van de sleutel.                                      |
| `APNS_TEAM_ID`  | (leeg)   | Je Apple-team-id.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Het VoIP-pushonderwerp van de app.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | De bundle-id van de app. Widgetpushes gaan naar `<bundle id>.push-type.widgets`. |

Zonder sleutel verstuurt een server die aan Casama Cloud is gekoppeld widgetvernieuwingspushes via het relay van Casama Cloud, net als zijn andere meldingen. De push zegt alleen dat er iets is veranderd: de widget haalt dan zelf op wat die toont bij jouw server. Zonder koppeling en zonder sleutel vernieuwen widgets op iPhone en Mac nog steeds volgens hun eigen schema; Android-widgets vernieuwen via `FCM_SERVICE_ACCOUNT`.

Watch-apps (Apple Watch en Wear OS) bereiken je server met een eigen sleutel en worden ingelogd via de telefoonapp, omdat een horloge het adres van je server niet kan leren. Hun pushes lopen via hetzelfde relay. Zie [Casama op Apple Watch](/guide/apple-watch).

## Pushmeldingen

| Naam                   | Standaard   | Wat het doet                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (leeg)   | Een Firebase-serviceaccount-JSON, op één regel, voor het Firebase-project waarmee de apps zijn gebouwd. Niet ingesteld: geen push. |
| `FCM_SENDER_ID`        | (leeg)   | Het nummer van dat Firebase-project (de sender-id). Casama voor Chrome registreert zich ermee voor pushes; als het niet is ingesteld, controleert de extensie elke minuut zolang Chrome open is. |

Push bereikt alleen apps die met hetzelfde Firebase-project zijn gebouwd als het serviceaccount. Zonder push toont de Inbox in de app nog steeds elke melding.

De apps uit de App Store en Google Play zijn gebouwd met het Firebase-project van Casama, dus je eigen sleutel bereikt ze niet. Koppel de server in plaats daarvan aan Casama Cloud en zolang `FCM_SERVICE_ACCOUNT` leeg is, lopen zijn meldingen en belsignalen daarlangs, gratis: `casama selfhost remote on` voor een server op je eigen computer, of `casama selfhost remote link` voor een server met een eigen domein. Met **Privémeldingen** aan bevatten ze geen tekst. Zie [Je server op je telefoon gebruiken](/self-hosting/remote-access#notifications).

## Integraties

| Naam                          | Standaard   | Wat het doet                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (leeg)   | Je Google OAuth-client, voor koppelingen met Gmail, Agenda en Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (leeg)   | Het geheim ervan.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (leeg)   | Je Zoho OAuth-client, voor de Zoho-app met één keer inloggen (Mail, CRM, Desk, Books). Zie [Koppelingen](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (leeg)   | Het geheim ervan.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (leeg)   | OAuth-clients voor apps die automatische registratie niet ondersteunen, als JSON per app-id: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (leeg)   | Een Composio-sleutel voor de hele server. Apps waarvan het eigen inloggen een client nodig heeft die de server niet heeft (GitHub, Slack, Asana, de apps van Google zonder Google-client, en andere) bieden dan **Inloggen via Composio**. Het tabblad Services van de beheerconsole kan terugschakelen naar de eigen accounts van mensen. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Waar aanbieders mensen naartoe terugsturen na het inloggen bij een app. Wijzig het alleen als aanbieders een ander adres moeten gebruiken.                                 |
| `SEARXNG_URL`                 | (leeg)   | Een SearXNG-instantie voor webzoeken in werkruimtes zonder eigen zoeksleutel (Brave Search, Tavily, Parallel of Serper). Gratis: `./install.sh --search` draait er een (`http://searxng:8080`). De instellingen ervan moeten JSON-resultaten toestaan. Het wordt altijd als laatste geprobeerd. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Het eigen webzoeken van de server voor werkruimtes zonder sleutel, in de volgorde waarin ze worden geprobeerd; de volgende antwoordt als er een faalt of niets vindt. Namen: `parallel`, `serper`, `deepseek`, `searxng`. Een provider zonder zijn sleutel wordt overgeslagen. Antwoorden worden 6 uur per werkruimte bewaard. |
| `PARALLEL_API_KEY`            | (leeg)   | De Parallel Search-sleutel van de server ([Parallel](https://parallel.ai), $1 per 1.000 zoekopdrachten). De server betaalt; het gebruik toont de kosten van elke zoekopdracht. |
| `SERPER_API_KEY`              | (leeg)   | De [Serper](https://serper.dev)-sleutel van de server, Google-resultaten ($1 per 1.000 zoekopdrachten). |
| `DEEPSEEK_SEARCH_API_KEY`     | (leeg)   | Een DeepSeek API-sleutel voor de Search API van DeepSeek ($0,75 per 1.000). Alleen gebruikt als `deepseek` in `SEARCH_PROVIDER_ORDER` staat: zoekopdrachten gaan dan naar de servers van DeepSeek in China. |
| `UNSPLASH_ACCESS_KEY`         | (leeg)   | Zoeken naar achtergrondfoto’s in Weergave. Zonder deze sleutel biedt de app zijn eigen patronen en foto’s.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | De open galerij met thema’s, kleurenschema’s, achtergronden, skills, apps, starterbots, routine-ideeën en gecontroleerde plug-ins. Zet op `off` om uit te schakelen; een fork kan hier naartoe wijzen. Als de galerij niet bereikbaar is, blijven de ingebouwde stijlen, skills, apps en bots beschikbaar. |
| `GITHUB_API_TOKEN`            | (leeg)                     | Een GitHub-token om plug-ins, pakketten en skills van GitHub op te halen. Zonder token staat GitHub de server 60 API-aanroepen per uur toe (Casama leest openbare bestanden van raw.githubusercontent.com, dus één ophaalactie is een paar aanroepen); met token 5.000. Een fijnmazig token met openbare repositories (alleen lezen) volstaat. Het eigen `GITHUB_TOKEN`-geheim van een werkruimte opent nog steeds de privérepositories ervan. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (leeg)                     | Bot-token van @BotFather voor een gedeelde Telegram-bot voor de hele server (koppelen met één tik en aanmelden vanuit Telegram). Zie [Chatapps](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (leeg)                  | Willekeurig geheim (16+ tekens) dat Telegram-webhookaanroepen voor de gehoste bot verifieert. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (leeg) | Een gedeelde Discord-app voor de hele server: mensen loggen eenmalig in met Discord en sturen daarna de bot een DM of gebruiken `/ask`. Instellen op de API en de worker; de worker houdt één Gateway-verbinding aan. Zie [Chatapps](/guide/chat-apps#casama-s-discord-bot) en `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (leeg)                  | Een uitnodiging voor je Discord-server, aangeboden als de bot geen DM kan openen met iemand die geen server met de bot deelt. |
| `EMAIL_SIGNUP_NAME`           | (leeg)                     | Lokaal deel (bijvoorbeeld `get`) op je gehoste maildomein om te beginnen en te chatten via e-mail. Zie [E-mail naar Casama](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Maximaal aantal installatie-/koppel-e-mails dat per dag wordt verstuurd vanaf het adres `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (leeg)                     | Toegangstoken van een Facebook-pagina voor een Messenger-bot voor de hele server op `/hooks/messenger/hosted`. Zie [Casama in Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (leeg)                     | App-geheim van Meta dat `X-Hub-Signature-256` verifieert op gehoste Messenger-webhooks. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (leeg)                   | Willekeurig verificatietoken (16+ tekens) voor de webhook-handshake van Meta op `/hooks/messenger/hosted`. |

Kaartweergaven in chat gebruiken sleutels die bij het bouwen in de app zitten, geen serverinstellingen; zie [Kaartweergaven](/develop/contributing#map-cards).

Registreer `https://casama.example.com/oauth/callback` als de redirect-URI in elke OAuth-app. Zie [Koppelingen](/guide/connections).

### Galerij

De instellingen van de galerij naast `GALLERY_URL`. De standaardwaarden passen bij bijna elke server.

| Naam                   | Standaard                                    | Wat het doet |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Of de galerij ondertekend moet zijn. `required`: de server vertrouwt alleen een catalogus waarvan `manifest.sig` klopt met de openbare sleutel, en toont de galerij anders als niet beschikbaar. `optional`: de handtekening wordt gecontroleerd als de catalogus er een heeft (een handtekening die niet klopt maakt de galerij nog steeds niet beschikbaar). `off`: nooit gecontroleerd. Zonder openbare sleutel staat het uit. |
| `GALLERY_PUBLIC_KEY`   | (leeg)                                    | De openbare Ed25519-sleutel van de catalogus, base64 van de ruwe 32 bytes. Leeg: de eigen sleutel van Casama voor de standaard-`GALLERY_URL`, geen voor elk ander adres. Stel hem in als je je eigen catalogus ondertekent (`GALLERY_SIGNING_KEY` in de CI ervan). |
| `GALLERY_SOURCES`      | (leeg)                                    | Meer catalogi naast de hoofdcatalogus, kommagescheiden: `url`, `name=url` of `name=url#<base64 public key>`. Hun items verschijnen met id’s als `team:weekly-review`. Elke map is ingericht zoals die van de galerij en wordt gecontroleerd met dezelfde `node gallery/check.mjs`. Als er een niet bereikbaar is, ontbreken alleen de items ervan. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Waar de aantallen “Gebruikt door 120 mensen” bij galerij-items vandaan komen. Het zijn de openbare, geaggregeerde tellingen van Casama (niets onder de 10 mensen wordt getoond). `off` verbergt ze. De eigen installaties van je server worden nergens heen gestuurd. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Waar **Indienen bij de galerij** pull requests opent (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (leeg)                                    | Een GitHub-token dat branches kan pushen en pull requests kan openen op die repository. Leeg: **Indienen bij de galerij** staat uit op deze server. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Alleen Casama Cloud (facturering aan): credits voor mensen van wie het ingediende item dat aantal actieve gebruikers bereikt, als JSON (actieve gebruikers → credits). Elk item verdient elke drempel één keer. `off` zet beloningen uit. Alleen mensen met een bevestigd e-mailadres, een account van minstens 7 dagen oud en een uitvoering die met het item is geslaagd tellen mee (de maker van het item nooit), en één bijdrager krijgt hooguit $110 per kalendermaand (UTC) uitbetaald; de rest wordt vastgelegd en de maand erna uitbetaald. |

Een offline server kan een lokale kopie lezen: laat `GALLERY_URL` wijzen naar een map die je zelf serveert, gemaakt met `casama gallery mirror <dir>`, die de handtekening controleert tijdens het downloaden.

## Facturering

Facturering is voor Casama Cloud. Het meegeleverde composebestand zet `BILLING_ENABLED=false` voor de API en worker, dus er zijn geen Cloud-abonnementen, paywall of creditlimieten, en geen van de betalingsinstellingen is van toepassing. Wat je server toestaat, komt uit de [licentie](/self-hosting/licenses). Instellingen waarvan `auto` facturering volgt, behouden hun gedrag voor zelf hosten: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` en `REFERRALS` blijven uit, en `CHATGPT_SIGN_IN` blijft aan.

Gratis abonnementen en cadeaucodes (`scripts/comps.sh`, de routes `/v1/admin/comps`) horen ook bij facturering: ze staan uit tot de eigenaar van de instantie ze aanzet, en een server zonder facturering heeft niets weg te geven. `COMP_LINK_BASE` (standaard `https://casama.ai/g`) is waar de link van een nieuwe cadeaucode naartoe wijst.

Computertijd wordt vastgelegd tegen wat het kost, wie het ook draait: E2B en Daytona tegen hun gepubliceerde prijzen, Docker tegen een deel van de server. Wijzig de prijzen met `COMPUTER_RATES`, als JSON per provider (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), in USD per vCPU-uur en per GB-uur: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Tarieven die in de kostentabellen van de beheerconsole zijn opgeslagen, gaan voor op `COMPUTER_RATES` (zie hieronder).

### Modellen, prijzen en lijsten in de beheerconsole

De eigenaar van de instantie kan deze in de beheerconsole wijzigen zonder release of herstart (D-373, D-374). Elk opent als JSON met de ingebouwde waarden ernaast om uit te kopiëren; opslaan controleert elke rij en weigert de hele waarde met een lijst van wat er mis is, en elk proces pakt een opgeslagen waarde binnen een minuut op. Een lege waarde betekent de ingebouwde. Een rij die een nieuwere of oudere server niet kan lezen, wordt overgeslagen en de ingebouwde waarde springt in.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Waar | Wat | Gaat voor op |
| --- | --- | --- |
| Services > Modelcatalogus | Standaard-, kleine, test- en uitgelichte modellen per provider; prijs- en mogelijkheidsrijen (een exacte id, of een `pattern`-regex); afbeeldingsprijzen voor OpenRouter-modellen. Prijzen zijn in USD per miljoen tokens (per afbeelding voor afbeeldingsprijzen) en waarden boven $1.000 ($5 per afbeelding) worden geweigerd. | De rijen in de code. Prijzen die de live prijslijst van een provider meldt, gaan nog steeds voor op een rij; `DEFAULT_MODEL_OPENROUTER` en `DEFAULT_MODEL_OPENAI` gaan nog steeds voor op het standaardmodel van de catalogus. |
| Prijzen > Kostentabellen | Spraak (spraak-naar-tekst per minuut, Gemini-spraak per duizend tekens, Gemini Live per minuut), tokenprijzen van Gemini Live, computertarieven per provider, media (een afbeelding, video per seconde); en de domeinextensies die te koop zijn en de aankooplimieten (3 in de eerste maand van een werkruimte, daarna 10 per maand). | De waarden in de code; `COMPUTER_RATES` voor computers en `CASAMA_DOMAINS_TLDS` voor de extensies (beide worden gebruikt als er niets is opgeslagen). Sla `"domain_tlds": null` op om ernaar terug te gaan. |
| Services > Sites voor browserbeveiliging | Hosts die worden toegevoegd aan de standaard uitgeschakelde categorieën van de beveiliging: `banking`, `health`, `passwords`, `government`. | Niets: ze voegen alleen toe. De lijsten in de code worden altijd gecontroleerd, en mensen kunnen een categorie nog steeds weer aanzetten. De Chrome-extensie leest ze elk uur uit `GET /v1/browser-guard`. |
| Services > Gesprekslimieten | Spraakgesprekken en belsignalen van bots (D-426): `silence_seconds` (60; 20–900) voordat een stil gesprek ophangt, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) voordat de server een gesprek beëindigt waarvan de app geen heartbeats meer stuurt, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) vóór een limiet waarop de bot de persoon waarschuwt, `ring_daily_cap` (3; 0–20, 0 betekent dat bots nooit bellen) belsignalen die een persoon per dag krijgt, `ring_cooldown_minutes` (30; 0–1440) voordat een bot dezelfde persoon opnieuw belt. Ook `GET`/`PUT /v1/admin/call-limits` met `{"limits": {...}}`. | De standaardwaarden in de code. Waarden buiten het bereik worden bij het opslaan geweigerd; de heartbeat blijft hooguit een derde van `abandoned_seconds`, en de waarschuwing hooguit de helft van het langste gesprek. Apps nemen de stiltelimiet en heartbeat over bij het eerstvolgende gesprek dat ze starten. |

Een prijs wijzigen verandert wat gebruik vanaf dat moment kost, niet wat al is gefactureerd. De providers van het modelsleutelscherm (welke worden aangeboden voor chat en welke als andere sleutels, in welke volgorde, met welke hint) komen van `/v1/config` van de server als `key_providers`; oudere apps houden hun eigen lijst.

De prompts voor tussentijdse berichten en voor het instellen staan niet in de beheerconsole: het is galerij-inhoud, die via een gecontroleerde pull request wordt gewijzigd, met de ingebouwde tekst als terugval. Zie [Formaat van de galerijcatalogus](/develop/gallery-format#prompts).

### Instellingen die alleen Casama Cloud gebruikt

De server leest deze, en het composebestand geeft de meeste door, maar ze doen alleen iets met `BILLING_ENABLED=true`. Laat ze leeg op je eigen server.

| Namen | Waar ze voor dienen |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Betalingen op het web, en in de App Store en Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Credits voor vrienden uitnodigen |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: makercodes en commissies (aan met facturering; Tolt voor uitbetalingen) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Beveiliging tegen misbruik bij het aanmelden |
| `CASAMA_LINK_CLOUD` | Casama Link aanbieden aan andere servers (standaard aan als facturering aan staat) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Waar de modelaanroepen en computers van gekoppelde servers heen gaan en wat ze kosten |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Welke OpenRouter-providers aanroepen op `CLOUD_MODEL_UPSTREAM_KEY` afhandelen. Eén model wordt door veel providers verkocht tegen prijzen die meerdere malen uiteenlopen, en elk houdt zijn eigen promptcache. `price` (de standaard) probeert de goedkoopste eerst, `throughput` en `latency` rangschikken op snelheid, en `off` laat de eigen spreiding van OpenRouter over providers. `CLOUD_MODEL_PROVIDERS` is een kommagescheiden lijst van providertags die in volgorde vóór de rest worden geprobeerd (bijvoorbeeld `wafer,deepinfra/fp8`). De eigen OpenRouter-sleutel van een werkruimte blijft onaangetast |
| `CLOUD_MODEL_CHAT_SORT` | Een andere sortering (`price`, `throughput` of `latency`) voor de modelstappen van chats waarop iemand wacht. `throughput` antwoordde in onze test ongeveer 2,4 keer sneller tegen ongeveer 3 keer de prijs. Routines, tussentijdse berichten en achtergrondwerk houden `CLOUD_MODEL_PROVIDER_SORT`. Standaard niet ingesteld: chats gebruiken die sortering ook |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | De precisies waarmee OpenRouter die chatstappen mag afhandelen. Niet ingesteld laat 4- en 6-bits hosts weg (int4, fp4, mxfp4, nvfp4, fp6), waarvan we de toolaanroepen niet hebben getest, en behoudt hosts die het niet zeggen. Een kommagescheiden lijst (bijvoorbeeld `fp8,bf16`) vervangt dit; `off` staat alles toe. Routines en achtergrondwerk blijven onaangetast |
| `CLOUD_MODEL_SMART` | Een sterker model voor één modelaanroep als een uitvoering vastzit: dezelfde stap mislukte twee keer achter elkaar, of twee stappen achter elkaar moesten aan de persoon worden overgedragen. De uitvoering gaat daarna terug naar zijn eigen model. Alleen uitvoeringen op de gedeelde OpenRouter-sleutel van de server met het standaardmodel gebruiken dit, nooit de eigen sleutel of het gekozen model van een werkruimte. Het model moet zijn toegestaan op die OpenRouter-sleutel (een sleutel met een lijst van toegestane modellen weigert het, en de aanroep valt terug op het eigen model van de uitvoering). Standaard niet ingesteld: uit |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | De zone en het Cloudflare-account die de adressen en tunnels van gekoppelde servers bevatten |
| `CASAMA_LINK_SIGN_IN_URL` | Waar een werkruimtebeheerder een koppelcode goedkeurt (standaard `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Tunnels verwijderen van servers die niet meer inchecken (`off`, `dry-run` of `on`; na 14 dagen) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Wanneer de eigenaren van de instantie worden gewaarschuwd over het aantal tunnels en DNS-records (700 tunnels, 200 records) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Het relay voor liveweergave buiten de computer (de TURN-service van Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Betaald doorverkopen van gegevens via Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Hulp en support: waar berichten uit de app heen gaan (standaard support@casama.ai, verstuurd met je e-mailinstellingen) en de gratis supportassistent, die draait op `CLOUD_MODEL_UPSTREAM_KEY` (model, dagelijkse bestedingslimiet $10, 60 berichten per persoon per dag, docs waaruit hij ververst) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Casama Help op openbare webpagina’s, voor bezoekers die niet zijn ingelogd: antwoordt uit de docs, ziet geen account. In productie draait het alleen met Cloudflare Turnstile-sleutels, dus het staat uit tenzij je die instelt. Een eigen modelsleutel (anders `CLOUD_MODEL_UPSTREAM_KEY`), model, dagelijkse bestedingslimiet ($5), berichten die het adres van een bezoeker per dag mag sturen (20) en de pagina’s die het mogen aanroepen |
| `ABUSE_INBOX` | Waar meldingen vanuit de app per e-mail heen gaan (standaard abuse@casama.ai); ze staan ook in Beheerconsole > Rapporten |
| `WEB_RISK_API_KEY` | Een Google Cloud API-sleutel met de Web Risk API aan. Openbare pagina’s en sites worden dan ook gecontroleerd op de malware- en phishinglijsten van Google wanneer ze nieuw of gewijzigd zijn, en wekelijks opnieuw; een pagina die op de lijst staat wordt vastgehouden (“Deze pagina wordt beoordeeld”) totdat je haar goedkeurt of verwijdert in Beheerconsole > Rapporten. Gratis voor de eerste 100.000 opzoekingen per maand (daarna $0,50 per 1.000); de worker stopt bij 95.000 per maand. Niet ingesteld: alleen de ingebouwde phishingpatrooncontrole draait (een wachtwoord- of kaartveld op een pagina die minder dan 7 dagen oud is, of de naam van een groot merk met een inlogwoord in de titel van een pagina) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | E-mails over abonnementen en aankopen (proefperiode eindigt, betaling mislukt, abonnement beëindigd, credits bijna op) en een korte welkomstreeks. Welkomst- en tipmails gaan alleen uit als `EMAIL_POSTAL_ADDRESS` is ingesteld, en elk heeft een afmelding met één klik |

## Casama Link

Casama Link verbindt je server met een Casama Cloud-werkruimte. Zie het [overzicht van Casama Link](/guide/casama-link).

| Naam                | Standaard   | Wat het doet                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (leeg)   | Het adres van Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (leeg)   | De Casama Link-sleutel van de server (`kcc_...`). Leeg: Casama Link staat uit. De server slaat hem één keer op in zijn Vault en leest hem daarna daaruit. |

Casama Cloud-modellen hebben deze twee niet nodig. **Instellingen → Modellen → Casama Cloud** (of `casama selfhost cloud-models on`) slaat de sleutel zelf op in Vault en herstart de server nooit. Zonder `CASAMA_CLOUD_URL` gebruikt de server `CASAMA_LICENSE_SERVER` (standaard `https://api.casama.ai`) als adres van Casama Cloud.

Met beide ingesteld:

- meldingen lopen via Casama Cloud als de sleutel ze kan versturen en `FCM_SERVICE_ACCOUNT` leeg is;
- de computerprovider `casama-cloud` is beschikbaar, als de sleutel de scope `computers` heeft;
- een werkruimte kan een OpenRouter-modelsleutel toevoegen waarvan de basis-URL `<cloud>/link/v1/models` is en waarvan de sleutel de Casama Link-sleutel is, als de sleutel de scope `models` heeft.

Zie [Cloudcomputers en credits](/self-hosting/casama-link-cloud).

**Toegang op afstand.** `casama selfhost remote on` (of **Op je telefoon gebruiken** in de desktopapp) schrijft de onderstaande instellingen weg samen met de twee hierboven, en wijzigt het adres en de aanmeldinstellingen. Stel deze niet met de hand in; zie [Wat er wordt ingesteld](/self-hosting/remote-access#what-gets-set).

| Naam                     | Standaard   | Wat het doet                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: de server houdt via Casama Link een openbaar adres aan, de container `connector` draait (Compose-profiel `link`) en de container `turn` stuurt door naar het relay van Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (leeg)   | De id van deze server bij Casama Cloud. Dezelfde id krijgt hetzelfde adres.    |
| `CASAMA_LOCAL_URL`       | (leeg)   | Het adres op de eigen computer van de server, dat zijn eigen app blijft gebruiken. |
| `SIGNUP_INVITED_ONLY`    | (leeg)   | `true`: alleen een e-mailadres met een openstaande werkruimteuitnodiging kan een account maken. Heeft de aanmeldhook nodig. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Waarheen de container `turn` de computers van bots doorstuurt voor liveweergave buiten de computer. Het moet overeenkomen met het relay van Casama Cloud. |

Compose zet voor de API ook `CASAMA_LINK_TOKEN_FILE` (`/link/token`, waar de API het geheim van de connector bewaart op het volume `link`) en `CONNECTOR_URL` (`http://connector:2000`, de gereedheidscontrole van de connector).

## Sites en domeinen

Een site is een pagina die op een eigen adres op het web staat (zie [Sites en domeinen](/guide/sites-and-domains)). Sites worden geserveerd door de Pagina’s-poort (`PAGES_PORT`, 8790 in Compose), hetzelfde proces dat `PAGES_URL` serveert, gekozen op de hostnaam van het verzoek.

Siteadressen staan uit tot je een sitedomein instelt:

1. Kies een domein dat alleen voor sites wordt gebruikt, nooit het domein van je app of API: een site daar kan de cookies van de app lezen. Bijvoorbeeld `sites.example.com`, of een eigen domein.
2. Laat een wildcardrecord naar de Pagina’s-poort wijzen: `*.sites.example.com` en `sites.example.com` naar de server (of naar je tunnel of proxy die ze doorstuurt naar poort 8790), met een wildcardcertificaat. Achter Cloudflare Tunnel dekt één catch-all-ingressregel naar `http://api:8790` elk adres.
3. Zet `CASAMA_SITES_ZONE=sites.example.com` en herstart de API.

| Naam                | Standaard            | Wat het doet                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (leeg: sites uit) | Het sitedomein. Elke site krijgt `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (leeg)     | Het adres waar mensen een kaal domein (`example.com`) naar laten wijzen als ze hun eigen domein koppelen. |
| `CASAMA_SITES_SERVER_IPV6` | (leeg)     | Hetzelfde voor IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: het record van een kaal domein wijst naar de server en het domein wordt doorgestuurd naar `www`. `aname`: de DNS-host van mensen vlakt een CNAME op het kale domein af (ALIAS/ANAME), en het kale domein wordt direct geserveerd. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare en Google | DNS-over-HTTPS-resolvers die worden gebruikt om de records van een gekoppeld domein te controleren, kommagescheiden. |

De namen `www`, `mail`, `api` en andere namen die voor de server zijn gereserveerd kunnen niet door een site worden gekozen; namen die beginnen met `d-` gevolgd door 16 tekens ook niet, want die zijn gereserveerd voor gekoppelde domeinen.

### Gekoppelde domeinen

Mensen kunnen een site op hun eigen domein zetten zodra je server certificaten kan maken voor elke hostnaam. Kies er een:

- **Je eigen edge** (`CASAMA_SITES_OWN_EDGE=true`): de Caddy van de stack maakt een certificaat de eerste keer dat een naam wordt geopend, nadat hij de API heeft gevraagd (`http://api:8787/internal/tls-ask`), die alleen ja zegt voor een live siteadres of een domeinhost waarvoor hij bewijs heeft. Dezelfde schakelaar zet de catch-all-site van Caddy aan (`sites-edge-true.caddy`), dus dit serveert ook de adressen van je sitedomein. Poort 80 en 443 moeten Caddy rechtstreeks bereiken, niet via een tunnel. Mensen voegen een `A`/`AAAA`-record toe naar `CASAMA_SITES_SERVER_IPV4`/`IPV6` (of een CNAME naar je pagina’shost) en een `TXT`-record dat bewijst dat het domein van hen is.
- **Cloudflare for SaaS** (de drie `CASAMA_SITES_CF_*`-instellingen): Cloudflare maakt de certificaten voor aangepaste hostnamen op de zone van je sitedomein, en je blijft een tunnel gebruiken.

| Naam                      | Standaard   | Wat het doet                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: je eigen Caddy maakt de certificaten (on-demand TLS).        |
| `CASAMA_SITES_CF_ZONE_ID` | (leeg)   | De Cloudflare-zone van het sitedomein, met Cloudflare for SaaS aan.      |
| `CASAMA_SITES_CF_API_TOKEN` | (leeg) | Een token met SSL and Certificates: Edit, alleen op die zone.            |
| `CASAMA_SITES_CF_API_URL` | De API van Cloudflare | Alleen voor tests.                                                 |

Zonder beide wordt **Je eigen domein gebruiken** niet aangeboden. Domeinen kopen via Casama is alleen voor Casama Cloud en blijft uit op zelf gehoste servers, tenzij je een registrar-account instelt (zie `docs/DOMAINS-RUNBOOK.md` in de repository).

## Telemetrie en observability

| Naam                           | Standaard                                   | Wat het doet                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` verstuurt eenmaal per week anonieme tellingen (zie hieronder).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Waar telemetrie heen gaat.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry als `SENTRY_DSN` is ingesteld, anders PostHog als `POSTHOG_API_KEY` is ingesteld, anders niets), `sentry`, `posthog` of `none`. |
| `SENTRY_DSN`                   | (leeg)                                   | Een DSN met Sentry-protocol: sentry.io, zelf gehoste Sentry of GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (leeg)                                   | PostHog-projectsleutel voor foutrapporten (en voor productanalyse als `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` verstuurt productevents en dagelijkse samenvattingen naar je analytics: PostHog, Google Analytics 4, of beide (Casama Cloud zet het aan). Heeft de sleutels van minstens één nodig. Mensen en werkruimtes die zich hebben afgemeld, worden overgeslagen. |
| `ANALYTICS_PROVIDERS`          | (elke provider met sleutels)                | Welke providers productevents krijgen: `posthog`, `ga4`, `posthog,ga4` of `none`. Laat het leeg om elke provider te gebruiken waarvan de sleutels zijn ingesteld. |
| `GA4_MEASUREMENT_ID`           | (leeg)                                   | Google Analytics 4 (gratis): de measurement-id (`G-…`) van een webdatastroom voor serverevents.                       |
| `GA4_API_SECRET`               | (leeg)                                   | Een Measurement Protocol API-geheim voor die stroom (Beheer → Gegevensstreams → de stream → Geheimen voor de Measurement Protocol API). |
| `GA4_PROPERTY_ID`              | (leeg)                                   | Optioneel. De numerieke GA4-property-id: met de onderstaande instelling wordt een gewist account ook uit GA4 verwijderd.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (leeg)                                   | De JSON-sleutel van een Google-serviceaccount met Editor op die property, voor die verwijderingen.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | De tag `environment` op analytics- en foutevents: `production`, `staging` of `development`.                       |
| `INTERNAL_EMAILS`              | (leeg)                                   | Kommagescheiden e-mailadressen van je eigen accounts en testaccounts. Hun events worden als intern gemarkeerd (`is_internal` in PostHog, `traffic_type=internal` in Google Analytics) zodat je ze eruit kunt filteren. De adressen worden nooit naar een van beide diensten gestuurd. |
| `INTERNAL_EMAIL_DOMAINS`       | (leeg)                                   | Hetzelfde, voor hele domeinen (`example.com`). Het vergelijken is niet hoofdlettergevoelig.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (leeg)                                   | Optioneel. Een persoonlijke PostHog API-sleutel met schrijfrechten voor personen: als een account wordt gewist, worden ook zijn PostHog-persoon en events verwijderd. |
| `POSTHOG_PROJECT_ID`           | (leeg)                                   | Het PostHog-project waar de sleutel hierboven bij hoort.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Het app-adres van PostHog voor het verwijderen van personen (jouw regio of zelf gehoste adres).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Het ingest-adres van PostHog, voor een andere regio of een zelf gehoste PostHog.                                               |
| `LOG_LEVEL`                    | `info`                                    | Het logdetail van de API en worker: `debug`, `info`, `warn` of `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (leeg)                                   | Stuur traces naar een OpenTelemetry-collector.                                                                           |
| `LANGFUSE_BASE_URL`            | (leeg)                                   | Langfuse-adres. Met alle drie de Langfuse-instellingen sturen uitvoeringen LLM-traces (werkruimtes kunnen zich afmelden).                   |
| `LANGFUSE_PUBLIC_KEY`          | (leeg)                                   | Openbare Langfuse-sleutel.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (leeg)                                   | Geheime Langfuse-sleutel.                                                                                                 |
| `METRICS_TOKEN`                | Gegenereerd                                 | Bearer-token voor Prometheus-metrics op `/metrics`. Zonder dit staat `/metrics` in productie uit.                     |

**Telemetrie** staat uit tenzij je het aanzet. Met `TELEMETRY=on` stuurt de worker eenmaal per week een willekeurige instantie-id, de Casama-versie en twee getallen: bots en gebruikers die de afgelopen 7 dagen actief waren. Verder niets: geen namen, e-mailadressen, inhoud, sleutels of adressen.

**Productanalyse** gaat alleen waar je het heen wijst. Elke provider gaat aan als zijn sleutels zijn ingesteld; `ANALYTICS_PROVIDERS` kiest er in één regel uit (bijvoorbeeld `ga4` om alleen Google Analytics te gebruiken, of `none` om ze allemaal te stoppen terwijl de sleutels blijven staan). GA4 krijgt alleen events die aan een persoon zijn gekoppeld: events op werkruimteniveau en de dagelijkse samenvattingen blijven bij PostHog. Apps die je zelf bouwt, sturen alleen analytics als hun `client/config/telemetry.json` een provider noemt (zie de README van de client).

**Foutrapporten** worden opgeschoond voordat ze vertrekken: verzoekbodies, headers, cookies en gebruikers worden weggelaten, en waarden die op geheimen lijken en e-mailadressen worden afgeschermd. Apps die je zelf bouwt kunnen ook rapporteren aan je eigen Firebase Crashlytics met `CRASHLYTICS_ENABLED=true` in `client/config/telemetry.json` (iOS, Android en macOS); het volgt de schakelaar “Gebruiksgegevens en crashrapporten delen” van de app.

### Welke crashreporter draait

Een app draait één crashreporter tegelijk (D-417): Sentry, Firebase Crashlytics of foutopsporing van PostHog, of geen. Twee tegelijk zouden strijden om native crashsignalen en dezelfde crash over twee dashboards verdelen. De build van je apps bepaalt wat ze kunnen draaien: Sentry heeft `SENTRY_DSN` nodig, PostHog heeft `POSTHOG_API_KEY` nodig, Crashlytics heeft `CRASHLYTICS_ENABLED=true` en een Firebase-project nodig en draait alleen op iOS, Android en macOS, en `ERROR_REPORTING=none` sluit ze allemaal uit.

Je kunt zonder nieuwe build wisselen welke draait, vanuit de instellingen op afstand van de app in Beheer → App-instellingen ([Instellingen op afstand van de app](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Sleutels zijn `default` en de platforms `ios`, `android`, `macos`, `windows`, `linux` en `web`; waarden zijn `sentry`, `crashlytics`, `posthog` of `none`. Bij elke start, voordat een reporter begint, kiest de app:

1. de waarde van dit platform, anders `default`, uit de instellingen die hij bij zijn laatste controle heeft opgeslagen;
2. als die niet is ingesteld, of de build hem op dit platform niet kan draaien, de eigen `ERROR_REPORTING` van de build (`auto` betekent Sentry als er een DSN is, anders PostHog als er een sleutel is);
3. als de build ook die niet kan draaien, geen.

`none` zet crashrapporten altijd uit. Een wijziging bereikt een app binnen een half uur en gaat in bij de volgende start; apps die de instelling niet kennen, negeren hem. De schakelaar “Gebruiksgegevens en crashrapporten delen” zet de gekozen reporter nog steeds uit. De productanalyse van PostHog hangt niet van deze instelling af. Officiële builds uploaden crashsymbolen naar elke reporter waarvoor ze zijn ingericht (scripts/upload-symbols.sh), zodat een wissel crashes nooit onleesbaar achterlaat. De supportgegevens (Instellingen → Help) tonen de reporter die in gebruik is.

## Back-ups en waarschuwingen

Deze worden gelezen door de optionele profielen `backup` en `monitoring`, niet door de server. Ze worden uitgelegd onder Beheer.

| Naam | Wat het doet |
| --- | --- |
| `CASAMA_BACKUPS` | `on` zodra je met `--backups` hebt geïnstalleerd, zodat het opnieuw uitvoeren van het installatieprogramma het profiel `backup` behoudt. |
| `BACKUP_*` | Waar en wanneer de container `backup` uploadt. Zie [Externe back-ups](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Waar Alertmanager waarschuwingen naartoe e-mailt, via de SMTP-instellingen hierboven. Zie [Waarschuwingen](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Wordt door `casama selfhost backup` gelezen uit je shell, niet uit `.env`: age-ontvangers voor `--encrypt`. |

## Geheimenopslag

De benoemde geheimen van bots staan standaard in Supabase Vault in je database. Een werkruimtebeheerder kan ze in plaats daarvan in Infisical bewaren, onder werkruimte-instellingen → **Waar geheimen worden bewaard**, met de client-id en het geheim van een machine-identiteit. Daar is geen serverinstelling voor. De andere inloggegevens van Casama (modelsleutels, koppelingstokens) blijven in beide gevallen in Vault.

## Versleutelingssleutels

Versleuteling in rust verzegelt berichtinhoud, uitvoeringsevents, herinneringen, samenvattingen, tickettekst, pagina’s en kennis in Postgres. Het staat standaard uit en wordt per werkruimte door de eigenaren aangezet, zodra de server een sleutel heeft.

| Naam                               | Standaard         | Wat het doet                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (gegenereerd)     | De serversleutel die werkruimtesleutels omhult: 32 bytes, base64. `install.sh` maakt er een tenzij KMS is ingesteld; maak er een back-up van. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (leeg)         | Oudere sleutels tijdens een rotatie, kommagescheiden.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (leeg)         | Gebruik in plaats daarvan AWS KMS: de id of ARN van de sleutel.                                                                       |
| `CONTENT_KMS_REGION`               | (leeg)         | De regio van de KMS-sleutel.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (leeg)         | AWS-inloggegevens voor KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (leeg)         | AWS-inloggegevens voor KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (leeg)         | Optioneel sessietoken voor tijdelijke inloggegevens.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (uit)    | `on` slaat gezondheidsgegevens alleen op voor werkruimtes waarvoor versleuteling in rust aan staat.                                         |

::: danger Maak een back-up van de sleutel
Zonder de sleutel kan versleutelde inhoud niet worden gelezen. Bewaar een kopie op een andere plek dan de server.
:::

**De serversleutel rouleren:**

1. Genereer een nieuwe sleutel met `openssl rand -base64 32`.
2. Verplaats de huidige waarde naar `CONTENT_ENCRYPTION_KEY_PREVIOUS` en zet de nieuwe sleutel in `CONTENT_ENCRYPTION_KEY`.
3. Voer `casama selfhost up` uit.
4. Wacht minstens een uur. Het uurlijkse onderhoud van de worker verpakt elke werkruimtesleutel opnieuw die nog de oude serversleutel gebruikt. Eigenaren kunnen hun werkruimte ook meteen rouleren onder de werkruimte-instellingen.
5. Verwijder `CONTENT_ENCRYPTION_KEY_PREVIOUS` en voer `casama selfhost up` opnieuw uit.

Rouleren verpakt werkruimtesleutels en de Over jou-sleutels van mensen opnieuw; het herschrijft geen rijen. Zoeken kan niet in verzegelde tekst kijken: zoeken in geheugen en kennis gebruikt alleen embeddings, die onversleuteld blijven.

**Als de database is uitgelekt:** de serversleutel rouleren is niet genoeg, want een kopie van de database plus de oude serversleutel opent nog steeds de oude gegevenssleutels. Vervang ook de gegevenssleutels:

1. Rouleer de serversleutel zoals hierboven.
2. Roep als eigenaar van de instantie `POST /v1/admin/encryption/replace-keys` aan. Dat vervangt de gegevenssleutel van elke werkruimte en de Over jou-sleutel van elke persoon. Een werkruimte-eigenaar kan hetzelfde voor één werkruimte doen met `POST /v1/orgs/{id}/encryption/replace-key`.
3. De worker versleutelt elke rij op de achtergrond opnieuw met de nieuwe sleutels, 500 rijen per kolom per minuut. Rijen worden in de server ontsleuteld en weer versleuteld, nooit in Postgres, en blijven al die tijd gewoon leesbaar. De versleutelingsstatus van de werkruimte toont `rekeying: true` totdat het klaar is.
4. Een oude sleutel wordt 15 minuten nadat zijn laatste rij is verplaatst verwijderd, zodra nergens in de database nog een waarde staat die ermee is versleuteld.

Inhoud in de uitgelekte kopie blijft leesbaar voor wie die heeft; het vervangen van sleutels beschermt alles vanaf dat moment.

## Auditdoorsturing en enterprisefuncties

SAML-single sign-on, export van het auditlogboek en doorsturen van het auditlogboek hebben een zakelijke licentie nodig waarin ze zijn opgenomen (jaarlicenties voegen single sign-on en doorsturen van audits toe). De sleutel komt in `CASAMA_LICENSE_KEY` of wordt in de app ingevoerd; zie [Licenties](/self-hosting/licenses). Zie [Het auditlogboek doorsturen](/self-hosting/operations#audit-log-forwarding).

## Privacy en bewaartermijn

| Naam                           | Standaard   | Wat het doet                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Dagen tussen een verzoek om een account te verwijderen en het definitief wissen (0 tot 30).                                            |

Verwijderde accounts worden gewist samen met de werkruimtes waarvan ze de enige eigenaar zijn en hun computersnapshots. Uitvoeringsevents worden bewaard volgens de bewaarinstelling van elke werkruimte (standaard 180 dagen). Zie [Privacy](/guide/privacy).

## Geavanceerde instellingen

De server en supervisor lezen deze, maar het meegeleverde composebestand geeft ze niet door. Voeg ze toe aan de `environment:` van de service in het composebestand in je installatiemap. Een update vervangt dat bestand, dus houd je wijzigingen bij. De API en worker delen het blok `x-casama` bovenaan:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Zet de waarde dan in `.env` en voer `casama selfhost up` uit. Een update vervangt het composebestand, dus pas je wijziging daarna opnieuw toe.

**API en worker:**

| Naam                       | Standaard             | Wat het doet                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | De eigen machines van mensen als botcomputers via de desktopcompanion.                         |
| `EMBEDDINGS`               | `auto`              | `auto` maakt embeddings van herinneringen met de OpenAI-sleutel van de werkruimte als die er een heeft; `none` gebruikt alleen zoeken in de volledige tekst. |
| `AI_GATEWAY_PROVIDERS`     | (alle)               | Beperk AI Gateway tot enkele providers, kommagescheiden: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (leeg)             | Een link naar een traceviewer met `{trace_id}`, getoond op de tijdlijnen van uitvoeringen.                          |
| `TURN_TLS_PORT`            | (leeg)             | Bied ook een `turns:`-adres aan op deze poort. Het meegeleverde relay serveert geen TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (dat van AWS)             | Een eigen KMS-endpoint, bijvoorbeeld een VPC-endpoint.                                            |
| `MODEL_PRICES_URL`         | De modellijst van OpenRouter | Waar de worker eenmaal per dag modelprijzen leest, voor de kosten die bij uitvoeringen en budgetten worden getoond. `off` gebruikt alleen de ingebouwde tabel. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Het Gemini Live-model voor spraakgesprekken (gebruikt als een werkruimte een Google AI-sleutel heeft).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Wanneer een spraakgesprek wordt ingekort: zodra het gesprek de trigger voorbij is, worden de oudste beurten weggelaten totdat de doelwaarde over is. Praten in twee richtingen is ongeveer 1.500 tokens per minuut, dus de standaardwaarden korten in na ongeveer vijf minuten praten en houden de laatste twee over. Gemini Live rekent elke beurt af voor het hele gesprek tot dan toe, dus lagere getallen maken lange gesprekken goedkoper en hogere laten de bot meer van het gesprek onthouden. De instructies en tools van de bot tellen niet mee; die gaan hoe dan ook met elke beurt mee. Beide moeten minstens `1000` zijn, en de doelwaarde onder de trigger. |
| `PDF_CHROMIUM_PATH`        | (leeg: pdf-export uit) | Een Chromium-binary in de eigen image van de API, gebruikt als `PDF_RENDERER_URL` leeg is. Chromium kan zijn sandbox niet behouden in een gewone container, dus geef de voorkeur aan [de sidecar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (leeg)             | Het ondertekeningsgeheim van een Composio-webhookabonnement op `<PUBLIC_API_URL>/hooks/composio`. Daarmee starten nieuwe e-mails en agendawijzigingen in apps die via Composio zijn gekoppeld de scan voor tussentijdse berichten van een bot eerder; zonder blijven scans hun schema volgen. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (leeg: plak een bottoken) | Een eigen Slack-app voor installatie van bots in Slack-werkruimtes met één klik (manifest in `infra/slack/`). Zonder deze koppelen mensen Slack met een bottoken. Zie [Chatapps](/guide/chat-apps). |

**Supervisor:**

| Naam                   | Standaard         | Wat het doet                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPU’s voor elke nieuwe computer.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPU’s die een computer mag gebruiken zolang de machine ze vrij heeft; zijn aandeel van een drukke machine volgt nog steeds zijn grootte. |
| `DEFAULT_PROVIDER`     | `docker`        | De provider voor computers die om de standaard vragen. Zie [Computerproviders](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Hoe lang de streamer van de liveweergave blijft draaien nadat de laatste kijker weg is.               |
| `OBJECT_STORE`, `S3_*` | Bestandssysteem      | Zie [Objectopslag](#object-storage).                                                    |
| Providerinstellingen      | (geen)          | Zie [Computerproviders](/self-hosting/computers).                                        |

**Egress-proxy:**

| Naam                    | Standaard   | Wat het doet                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (leeg)   | Meer adresbereiken om voor computers te blokkeren, bovenop de ingebouwde privébereiken. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Met `EGRESS_ABUSE=on`: nieuwe verbindingen per minuut die één computer naar één host mag openen. Daarboven antwoordt de proxy met 429 (`X-Casama-Egress: flood`) en meldt een overspoeling; drie in een uur schorten de werkruimte op. `0` zet het uit. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Met `EGRESS_ABUSE=on`: de uploadlimiet van elke computer in Mbit/s, ongeveer het gemiddelde over een minuut (een uitbarsting van 10 seconden gaat op volle snelheid). Daarboven leest de proxy langzamer van de computer in plaats van hem af te kappen. Downloads worden niet beperkt. `0` zet het uit. |

**Alleen voor tests en ontwikkeling.** De server leest ook namen die hem naar nepdiensten wijzen of modelaanroepen opnemen. Zet ze nooit op een echte server: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` en `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` en `EGRESS_PROXY_PORT` en `NAME_PREFIX` van de supervisor worden in de images of door Compose ingesteld; laat ze met rust.

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Beheer](/self-hosting/operations)
- [Computerproviders](/self-hosting/computers)
- [Probleemoplossing](/self-hosting/troubleshooting)
- [Privacy](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Je server op je telefoon gebruiken](/self-hosting/remote-access)
