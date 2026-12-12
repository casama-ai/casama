# Je server beheren

Deze pagina behandelt het dagelijkse werk aan een draaiende Casama-server: updates, back-ups, monitoring, logs, het doorsturen van het auditlogboek en schalen. De opdrachten gebruiken de [Casama CLI](/develop/cli), die `docker compose` voor je installatie omhult.

## Dagelijkse opdrachten

Voer deze uit vanuit je installatiemap, of geef `--dir ~/casama` mee (of zet `CASAMA_SELFHOST_DIR`).

| Taak          | Opdracht                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Status        | `casama selfhost status`                                                      |
| Logs          | `casama selfhost logs -f` (api en worker), of noem services: `logs migrate supervisor` |
| Starten         | `casama selfhost up`                                                          |
| Stoppen          | `casama selfhost down` (gegevens blijven bewaard)                                         |
| Bijwerken        | `casama selfhost update`                                                      |
| Licentie       | `casama selfhost license` (zie [Licenties](/self-hosting/licenses))            |
| Back-up maken       | `casama selfhost backup --out /backups`                                       |
| Herstellen       | `casama selfhost restore /backups/<timestamp>`                                |
| Toegang via telefoon  | `casama selfhost remote status` (zie [Je server op je telefoon gebruiken](/self-hosting/remote-access)) |

De meeste komen overeen met gewone Compose, als je dat liever hebt. Voer het uit vanuit je installatiemap:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` stopt de stack maar laat draaiende botcomputers met rust, omdat de supervisor ze buiten Compose om aanmaakt. Na de volgende `up` archiveert en stopt de worker elke computer die 5 minuten stil heeft gestaan.

::: danger Verwijder de volumes niet
`docker compose down -v` verwijdert de database, computerarchieven en certificaten. De CLI geeft nooit `-v` mee.
:::

## Gebruik bij leveranciers

Eigenaren van de instantie kunnen **Beheer → Kosten** openen om te zien wat de server in een willekeurige periode heeft uitgegeven, per service, per eigen sleutel van de server (getoond met de naam van de instelling, nooit de waarde), per app of MCP-server, per functie, model en werkruimte, en het als CSV exporteren. Getallen zijn gemarkeerd als gemeten, geteld, vast of geschat; dagen zijn in UTC. Waar een provider zijn eigen gebruik meldt (OpenRouter doet dat, per sleutel), toont het tabblad dat cijfer naast dat van de server.

Eigenaren van de instantie kunnen **Beheer → Leveranciers** openen om providerquota, vooruitbetaalde saldo’s en verlengingsdata te zien. Stel gekochte credits en verlengingsdata in zodat ze overeenkomen met je eigen accounts. Geteld gebruik begint zodra monitoring is geïnstalleerd; het kan aanroepen van daarvoor niet terughalen.

Een stand **Onbekend** betekent dat de controle is mislukt. Het betekent niet dat de provider nog tegoed heeft. Een provider zonder zijn monitoringinloggegevens moet eerst worden ingesteld voordat hij een saldo kan melden. Credits kopen en providerabonnementen wijzigen blijven acties op de factureringspagina van de provider.

Gebruikslezers gebruiken waar mogelijk aparte monitoringinloggegevens:

| Provider | Instellingen |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | Bestaande `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Bestaande registrar-inloggegevens |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Bewaar inloggegevens in je geheimenopslag. Servicetokens van MapTiler geven volledige toegang tot het account; overweeg die reikwijdte voordat je er een opgeeft. Monitoring van Google Maps moet filteren op de gefactureerde tegelmethode; sessie- of viewportverzoeken tellen zou het tegelgebruik overschatten. De lezer gebruikt standaard de geverifieerde tegelmethode `maps_api.tas.TileService.GetTileMedia`.

Zet `VENDOR_ALERT_EMAILS` op kommagescheiden ontvangers van waarschuwingen. Zonder dit gebruiken waarschuwingen `INSTANCE_ADMIN_EMAILS`, of het eerste account van de instantie als die lijst leeg is. E-mailbezorging gebruikt de ingestelde afzender voor transactiemails en de back-up daarvan. Tellingen omvatten aanroepen via deze server; ZeptoMail-verzendingen die rechtstreeks door Supabase Auth worden gedaan, zijn uitgesloten.

## Bijwerken

```sh
casama selfhost update
```

Het maakt een back-up, haalt de images van de nieuwe release op, past databasemigraties toe, start de nieuwe versie en controleert de gezondheid ervan. Als de controle mislukt, gaat het terug naar de images die je eerder draaide. Zie [Updates en terugdraaien](/self-hosting/updates).

**Wat mensen tijdens een update merken.** Heel weinig. Terwijl de API herstart, houdt Caddy nieuwe verzoeken vast (tot 30 seconden) en geeft ze door zodra hij antwoordt, dus de app wacht even in plaats van een fout te tonen; alleen een upload van meer dan 4 MiB die in die seconden wordt verstuurd, mislukt. De stoppende API laat de verzoeken die hij beantwoordt afmaken (`API_DRAIN_SECONDS`) en vertelt liveweergaven, terminals, desktopapps en spraakgesprekken dat hij herstart, zodat ze zelf opnieuw verbinden. De worker maakt de stap af waar elke bot mee bezig is (`WORKER_DRAIN_SECONDS`) en de nieuwe worker zet elke uitvoering vanaf daar voort. Een uitvoering die op iemand wachtte toen de code eronder veranderde, wordt opgepikt door een nieuwe uitvoering in dezelfde chat. Telefoongesprekken via Twilio eindigen als de API herstart.

Opmerkingen:

- Migraties draaien automatisch in de eenmalige service `migrate` bij elke start, elk één keer, in volgorde. Ze worden bijgehouden in `public.casama_migrations`.
- Draaiende computers houden de image waarmee ze zijn gestart. Slapen archiveert de thuismap van een computer en verwijdert zijn container, en wakker worden maakt een nieuwe container van de huidige image, dus elke computer krijgt de nieuwe image, met zijn bestanden, logins en instellingen, de volgende keer dat hij slaapt en wakker wordt of herstart. Zo blijven ook de tools erin (agent-browser, Playwright en de andere) actueel: ze zijn vastgezet in de images en komen met een nieuwe release, nooit via updates binnen draaiende computers. Een computer die nooit 5 minuten stil staat, houdt de oude image tot hij herstart. Computers in de warme pool met een oude image worden binnen een minuut vervangen.
- Uitvoeringen overleven herstarts. Uitvoeringen die op een goedkeuring, een sleutel of een overname wachten, worden na de update weer opgepakt, en de tijd die ze wachten telt niet mee voor de limiet van 30 minuten van een uitvoering. Een uitvoering waarvan de vastgelegde stappen niet meer overeenkomen met de nieuwe code, eindigt met “Casama is bijgewerkt terwijl dit wachtte”. Een actie die midden in de uitvoering was toen de worker stopte, wordt niet blind herhaald: opzoekingen en tools met laag risico draaien opnieuw, en al het andere vertelt de bot dat Casama herstartte terwijl hij bezig was, zodat hij eerst controleert. Een uitvoering die twee minuten nadat zijn workflow eindigde nog als werkend is gemarkeerd, wordt als mislukt gemarkeerd.
- Met toegang op afstand aan houdt de update de `connector` draaiend: die leest `CASAMA_REMOTE_ACCESS` uit `.env`.

### Images

Elke release zet zijn images vast met een digest in `images.env`. Ze zijn openbaar, ondertekend met cosign, gebouwd voor `linux/amd64` en `linux/arm64`, en hebben geen registry-login nodig:

| Image | Wat het is |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | De API en de worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | De sandbox-supervisor (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Databasemigraties (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | De enige weg van de computers naar het internet |
| `ghcr.io/casama-ai/turn` | Het relay voor liveweergave |
| `ghcr.io/casama-ai/connector` | De connector van Casama Link (toegang op afstand) |
| `ghcr.io/casama-ai/backup` | De geplande back-upcontainer |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Botcomputers |

Elk is getagd met de versie van de release (zoals `2026.11.26-c20edba`) en `latest`.

## Een back-up van je server maken

```sh
casama selfhost backup --out /backups
```

Elke uitvoering schrijft een map met tijdstempel, bijvoorbeeld `/backups/2026-11-11T09-30-00`, met:

| Bestand              | Inhoud                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | De hele database (`pg_dump` custom-formaat)                    |
| `objects.tar.gz`  | Computerarchieven en herstelpunten uit het volume `objects`     |
| `library.tar.gz`  | De bewaarde bestanden van de bibliotheek en de afbeeldingen, video’s en geluiden in chats, uit het volume `library` (weggelaten als het leeg is) |
| `env`             | Een kopie van `.env`, met elke sleutel                               |
| `vault-key`       | De Vault-hoofdsleutel van de database. De opgeslagen geheimen in de dump (modelsleutels, app-logins) kunnen zonder hem niet op een andere machine worden gelezen |

`--out` staat standaard op `casama-backups` in de huidige map. Bij S3-objectopslag omvatten de archieven alleen de lokale volumes, dus maak met de tools van je provider een back-up van de bucket.

`library.tar.gz` is hetzelfde bestand dat de geplande [externe back-up](#off-site-backups) schrijft, dus `casama selfhost restore` accepteert beide. Back-ups van vóórdat het werd meegenomen, worden net als eerder hersteld, zonder de bestanden van de bibliotheek.

### Back-ups versleutelen en een vast aantal bewaren

Back-ups bevatten elke sleutel van je server, dus versleutel ze voordat ze de machine verlaten. Casama gebruikt [age](https://age-encryption.org).

1. Installeer age (`apt install age` of `brew install age`).
2. Maak op een andere machine een sleutelpaar:

   ```sh
   age-keygen -o backup.key
   ```

   Het toont de openbare sleutel (`age1...`). Houd `backup.key` van de server af.

3. Maak een back-up met versleuteling en bewaartermijn:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Optie                 | Wat het doet                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Waar back-upmappen heen gaan (standaard `casama-backups`).                                               |
| `--encrypt`            | Versleutelt elk bestand met age (`postgres.dump.age` enzovoort) en verwijdert de leesbare tekst.             |
| `--recipient <key>`    | Een openbare age-sleutel (`age1...`) of openbare SSH-sleutel om naar te versleutelen. Herhaal voor meer.                    |
| `--keep <n>`           | Bewaar alleen de nieuwste n back-ups in `--out`.                                                         |
| `--keep-days <n>`      | Verwijder back-ups ouder dan n dagen. Met ook `--keep` gaat een back-up alleen weg als hij buiten beide valt.    |

`CASAMA_BACKUP_RECIPIENTS` (kommagescheiden) kan `--recipient` vervangen. De bewaartermijn verwijdert alleen de mappen met tijdstempel die de CLI zelf heeft geschreven.

### Back-ups inplannen

Voer de back-up dagelijks uit met cron en kopieer de map van de machine af. Bijvoorbeeld in de crontab van een gebruiker die Docker mag draaien:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Synchroniseer `/backups` daarna met je gebruikelijke tool naar andere opslag.

### Externe back-ups

De installatieoptie `--backups` start een container `backup` die dit elke dag doet, zonder cron. Hij dumpt de database, de bestanden van de bibliotheek en eventueel de computerarchieven, versleutelt elk bestand met age en uploadt de map naar een S3-compatibele bucket (Cloudflare R2, AWS S3, Backblaze B2, MinIO). De `.env` en de Vault-sleutel (`vault-key`) worden alleen meegenomen als `BACKUP_AGE_RECIPIENTS` is ingesteld, dus stel die in: zonder de Vault-sleutel verliest een herstel op een andere machine elk opgeslagen geheim. Als versleutelen mislukt, wordt de map verwijderd en wordt er niets geüpload.

| Instelling | Wat het doet |
| --- | --- |
| `BACKUP_S3_BUCKET` | Naam van de bucket. Leeg houdt back-ups alleen in het lokale volume `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` voor R2. Leeg voor AWS. |
| `BACKUP_S3_REGION` | `auto` voor R2. De regio van de bucket voor AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | De sleutel van de bucket. |
| `BACKUP_S3_PREFIX` | Map in de bucket (standaard `casama`). |
| `BACKUP_TIME` | `HH:MM` in UTC (standaard `03:30`). |
| `BACKUP_KEEP_DAYS` | Verwijder back-ups ouder dan zoveel dagen (standaard `30`). |
| `BACKUP_AGE_RECIPIENTS` | Kommagescheiden openbare age-sleutels (`age1…`) of openbare SSH-sleutels. |
| `BACKUP_OBJECTS` | `true` om computerarchieven mee te nemen (incrementeel in een bucket, zie hieronder). |
| `BACKUP_PING_URL` | Aangeroepen na elk succes. Na een mislukking wordt `/fail` toegevoegd. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Computerarchieven zijn incrementeel in een bucket.** Een archief verandert nooit meer zodra het is geschreven, dus elk wordt één keer geüpload, apart versleuteld, naar `<prefix>/objects/`. De map van elke nacht bevat in plaats daarvan `objects-manifest.txt`, de namen van de archieven die die nacht bestonden. Een archief dat op de server is verwijderd, verhuist naar `<prefix>/objects-deleted/<date>/` en verdwijnt na `BACKUP_KEEP_DAYS`, zodat elke bewaarde nacht nog steeds weer in elkaar gezet kan worden. Zonder bucket bewaart elke lokale back-up een volledige `objects.tar.gz`.

Om er een terug te lezen downloadt `fetch` een nacht naar een map die [Herstellen](#restore) accepteert. Met je age-sleutel ontsleutelt het elk bestand en bundelt het de computerarchieven in `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Een dump met de hand controleren: `age -d -i backup.key -o postgres.dump postgres.dump.age`, daarna `pg_restore --list postgres.dump`.

### Herstellen

`restore` vervangt de huidige gegevens door de back-up.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Het stopt de API en worker, zet de Vault-sleutel van de back-up op zijn plek en herstart de database om hem te laden, herstelt de database met `pg_restore --clean` als de beheergebruiker van de database (zodat inlogaccounts en opgeslagen geheimen bij hun eigenaren terugkomen), pakt de computerarchieven uit in het volume `objects` en de bestanden van de bibliotheek (`library.tar.gz`, uit beide soorten back-up) in het volume `library`, en start de stack weer.

Als de [versleutelingssleutels](/self-hosting/configuration#encryption-keys) van de server sinds de back-up zijn gewijzigd, zet dan de `CONTENT_ENCRYPTION_KEY` van de back-up terug (of bewaar hem in `CONTENT_ENCRYPTION_KEY_PREVIOUS`), anders blijft verzegelde inhoud onleesbaar.

Een back-up die is gemaakt voordat `vault-key` werd toegevoegd, heeft geen sleutel. Hij herstelt prima op de machine waar hij vandaan komt; op een nieuwe machine moeten opgeslagen geheimen (modelsleutels, app-logins) opnieuw worden ingevoerd.

`restore` raakt `.env` niet aan. Om op een nieuwe machine te herstellen:

1. Installeer dezelfde release op de nieuwe machine (zie [Installeren op een server](/self-hosting/server)).
2. Kopieer het `env`-bestand van de back-up naar `.env` (ontsleutel het eerst met `age -d -i backup.key -o .env env.age` als het versleuteld is).
3. Voer `./install.sh` uit in de installatiemap. Het houdt die `.env` aan, zodat de nieuwe stack dezelfde sleutels gebruikt. Je licentie verhuist mee met de nieuwe machine: zie [Verhuizen naar een nieuwe computer](/self-hosting/licenses#moving-to-a-new-computer).
4. Voer `casama selfhost restore <backup-folder>` uit.

::: warning Test je herstelacties
De back-up bevat de database, computerarchieven en `.env`. Hij bevat niet de andere Docker-volumes (bijvoorbeeld `db-config`, dat de eigen configuratie van de database bevat, of de certificaten van Caddy). Herstel af en toe op een reservemachine en controleer of je kunt inloggen, of bots antwoorden met hun opgeslagen modelsleutels en of een computer wakker wordt met zijn bestanden.
:::

## Monitoring

Het profiel `monitoring` voegt Prometheus, node-exporter en een Grafana-dashboard toe.

1. Zet het aan:

   ```sh
   ./install.sh --monitoring
   ```

   Of voeg het profiel toe aan een draaiende stack:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana luistert op `127.0.0.1:3001` op de server. Open vanaf je computer een SSH-tunnel:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Open `http://localhost:3001` en log in als `admin` met `GRAFANA_ADMIN_PASSWORD` uit `.env`. Het dashboard **Casama-overzicht** is al ingericht.

Prometheus bewaart 30 dagen aan gegevens en wordt niet op de host gepubliceerd. Het haalt `/metrics` van de API binnen de stack op met `METRICS_TOKEN`, en node-exporter voor hostmetrics.

### Metrics

De API serveert Prometheus-metrics op `/metrics` met een bearer-token (`METRICS_TOKEN`). Caddy routeert `/metrics` niet, dus het is alleen binnen de stack bereikbaar. De waarden worden bij elke scrape uit Postgres berekend.

| Metric                                  | Wat het meet                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Uitvoeringen die in de afgelopen 15 minuten zijn gemaakt, per status          |
| `casama_run_failure_ratio_15m`          | Mislukte uitvoeringen ten opzichte van afgeronde uitvoeringen, laatste 15 minuten       |
| `casama_time_to_first_token_seconds`    | Start van een uitvoering tot het eerste modeltoken, p50 en p95, laatste uur  |
| `casama_computer_start_seconds`         | Starttijd of wektijd van een computer, p50 en p95, laatste uur     |
| `casama_computers`                      | Computers per status                                      |
| `casama_cost_per_run_usd`               | Gemiddelde kosten van voltooide uitvoeringen, laatste uur               |
| `casama_queue_depth`                    | Wachtende en lopende workflows, per wachtrij                  |
| `casama_http_requests_total`            | API-antwoorden per status                                 |
| `casama_http_request_seconds_sum`, `_count` | Totale API-antwoordtijd en aantal getimede antwoorden         |

### Waarschuwingen

De waarschuwingsregels van het profiel:

| Waarschuwing                          | Gaat af wanneer                                                         | Ernst |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Meer dan 5% van de uitvoeringen mislukte in 15 minuten (minstens 20 afgerond), gedurende 5 minuten | page     |
| `CasamaSandboxMemoryHigh`      | Een host zit 10 minuten boven 85% geheugen                          | page     |
| `CasamaTimeToFirstTokenSlow`   | De p95-tijd tot het eerste token is 15 minuten lang boven 3 seconden          | warn     |
| `CasamaQueueBacklog`           | Meer dan 200 uitvoeringen wachten, gedurende 10 minuten                     | warn     |
| `CasamaApiDown`                | Prometheus kan de API 2 minuten niet scrapen                      | page     |
| `CasamaDiskFilling`            | Een schijf is 15 minuten lang meer dan 85% vol                             | page     |

Het profiel bevat Alertmanager. Zet `ALERT_EMAIL` in `.env` en waarschuwingen worden daarheen gemaild via dezelfde SMTP-server als de inlogmails (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, verstuurd vanaf `SMTP_ADMIN_EMAIL`). Zonder `ALERT_EMAIL` verschijnen waarschuwingen alleen in Prometheus.

### Limieten die de server draaiende houden

- **Geheugen van botcomputers:** het installatieprogramma zet `COMPUTER_HOST_MEMORY_GB` op het geheugen van de machine min 4 GB (minstens 2 GB), als het nog niet is ingesteld. Daarboven wacht een computer met starten met `capacity_full` in plaats van de database uit te hongeren. Wijzig het getal in `.env`; een computer zonder geregistreerde grootte telt als `COMPUTER_MEMORY_MB` (standaard 2.048). Zie [Servercapaciteit](#server-capacity).
- **Logs:** elke Casama-container bewaart hooguit 5 logbestanden van 20 MB, en elke botcomputer 3 van 10 MB.
- **De gezondheid van de worker:** de workercontainer is ongezond als zijn minuuttik 3 minuten niet is uitgevoerd; `casama selfhost status` toont het.
- **Schijf per computer:** niet begrensd op gewone Docker-opslag. Een harde limiet vereist XFS-projectquota op de sandboxhost; `CasamaDiskFilling` waarschuwt voordat de schijf vol is.

### Servercapaciteit

De worker meet de host elke 5 minuten: vrij geheugen, belasting, schijfgebruik en het geheugen dat de draaiende botcomputers innemen. Metingen worden 90 dagen bewaard.

Onder **Instellingen → Beheerconsole** toont de kaart **Servercapaciteit** het geheugen van computers ten opzichte van `COMPUTER_HOST_MEMORY_GB`, vrij geheugen, schijf en belasting, de dagelijkse piek over 30 dagen, geweigerde computerstarts, en na hoeveel weken het vol is bij de huidige trend. Zonder budget staat er “Stel COMPUTER_HOST_MEMORY_GB in op de server om computers af te meten aan de beschikbare ruimte.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

De eigenaren van de instantie (`INSTANCE_ADMIN_EMAILS`, anders het eerste account) krijgen waarschuwingen in de Inbox van de app, per push en per e-mail (Resend of SMTP), elke soort hooguit eenmaal per dag:

| Waarschuwing          | Wanneer                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Vroege waarschuwing  | De dagelijkse piek van computers lag op 3 van de laatste 7 dagen boven 60% van het budget |
| Vol           | Een computerstart werd geweigerd omdat het budget vol was                 |
| Weinig geheugen     | Vrij hostgeheugen onder 1,5 GB gedurende 10 minuten                             |
| Schijf           | De schijf is meer dan 80% vol                                                |

Deze waarschuwingen hebben geen monitoringprofiel nodig. Push ervoor vereist de eigen `FCM_SERVICE_ACCOUNT` van de server; op een server die met Casama Link is gekoppeld maar er geen heeft, bereiken ze alleen de Inbox en e-mail.

### De beheerconsole

Eigenaren van de instantie zien een gezondheidsoverzicht onder **Instellingen → Beheerconsole**: de database, de worker, de sandbox-supervisor, het liveweergave-relay, persoonlijke computers, e-mail, foutrapportage, de licentie en telemetrie, elk met of het is ingesteld en gezond is, plus de kaart [Servercapaciteit](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

De kaart **Gebruiksmarge** is voor een server die credits in rekening brengt voor zijn eigen sleutels (`BILLING_ENABLED`). Over 7, 30 of 90 dagen toont hij wat er is gefactureerd, wat de providers de server hebben gerekend (de vergoeding van 5,5% van OpenRouter inbegrepen) en de marge. Hij splitst dit uit per soort en voor de top 20 werkruimtes. Computertijd telt tegen het tarief van de provider uit `COMPUTER_RATES` (stel het op je eigen Docker-host in op wat de machine je kost; Beheer → Prijzen wijzigt alleen wat werkruimtes worden gerekend). Webzoeken via de eigen providers van de server en gebruik dat voor mislukte uitvoeringen is teruggegeven, tellen als kosten ook al wordt er niets voor gerekend. Alles wat is gerekend zonder vastgelegde kosten (oudere rijen) wordt apart vermeld en buiten de marge gehouden. Dezelfde getallen komen uit `GET /v1/admin/margin?days=30`.

Met **Instellingen > Gebruik bij antwoorden tonen** aan toont de uitsplitsing van een antwoord van een eigenaar van de instantie ook de kosten van de server en de marge voor dat antwoord, ook op elke regel. Niemand anders krijgt deze getallen: de API laat ze weg en leden kunnen de kostenkolom van de gebruikstabel niet lezen.

### Beslismodellen

Een beslismodel schrijft niet; het beantwoordt korte ja-of-nee-controles in ruim minder dan een seconde, en Casama kan er een naast zijn eigen regels raadplegen (D-454). Elk gebruik staat **uit** totdat je het instelt, en er verandert niets voor wie dan ook zolang het uit staat of in schaduwmodus. Het heeft de gedeelde OpenRouter-sleutel van de server nodig (`CLOUD_MODEL_UPSTREAM_KEY`); zonder blijft het uit.

| Gebruik | Wat het doet als het aan staat |
|---|---|
| `scan_gate` | Beëindigt een scan voor een tussentijds bericht zonder het model wanneer de nieuwe mail, agenda- en bordonderdelen duidelijk niets bevatten dat het vertellen waard is (hooguit 3 achter elkaar per bot) |
| `reply_check` | Stuurt het antwoord van een korte uitvoering naar de bestaande controle “beweert het meer dan het deed” als dat zo lijkt; slaat de geheugenronde over als er duidelijk niets te onthouden is; telt een duidelijk “dat klopt niet” als correctie voor het leren van skills |
| `push_score` | Houdt een gewone suggestie die de persoon nu waarschijnlijk niet wil hebben vast voor de volgende briefing. Dringende suggesties worden nooit vastgehouden |
| `tool_gate` | Verandert een uitgaande actie die niet overeenkomt met wat de persoon heeft gevraagd in een verzoek om goedkeuring. Het voegt altijd alleen een verzoek toe en laat Volledige toegang met rust |
| `long_run` | Zegt tegen een uitvoering die zichzelf blijft herhalen dat die vroegtijdig moet opleveren wat hij heeft |
| `effort` | Laat een eenvoudig chatbericht met weinig inspanning nadenken |
| `watcher_gate` | Start geen uitvoering voor een wijziging bij een melder die duidelijk niet aan zijn voorwaarde voldoet |

Elk gebruik is `off`, `shadow` (de schaduwmodellen worden bevraagd en hun antwoorden worden vastgelegd naast wat er echt gebeurde, en niets handelt ernaar) of `on` (de zekere antwoorden van het gekozen model worden uitgevoerd). Stel ze in met `GET` en `PUT /v1/admin/decisions` (alleen eigenaar); `GET /v1/admin/decisions/results?days=14` toont per model en per drempel van 0,05 tot 0,95 hoeveel het zou hebben uitgevoerd en hoeveel daarvan fout waren. Het logboek bewaart antwoorden als getallen, nooit de inhoud, gedurende 90 dagen.

Voeg elk model dat je gebruikt eerst toe aan een eventuele toegestane lijst op je OpenRouter-sleutel. Schaduwaanroepen worden zonder kosten voor werkruimtes vastgelegd; aanroepen van een gebruik dat aan staat worden gerekend zoals andere achtergrondaanroepen wanneer `BILLING_ENABLED` is ingesteld.

### Getuigenissen

Onder **Instellingen → Beheerconsole → Getuigenissen** bewaart de eigenaar van de instantie korte citaten van echte mensen over de dienst van de server, elk met waar die persoon mee instemde, letterlijk. Een citaat verschijnt pas als het **Live** staat, en alleen waar jij het kiest: het inlogscherm en het abonnementenscherm in de app (minstens twee live citaten, anders verschijnt er niets) en elke site die je bouwt met de openbare `GET /v1/testimonials` (zonder inloggen, een uur gecachet; het geeft het citaat, de getoonde naam en rol, sterren, waar het vandaan komt en een label terug, nooit e-mailadressen, accounts of het toestemmingsrecord).

- Een citaat kan niet live gaan zonder de toestemmingstekst, of zolang de tekst begint met `[PLACEHOLDER`.
- **Ingetrokken** haalt het offline en bewaart het toestemmingsrecord (de kopie in de app wordt binnen een dag ververst); Verwijderen haalt het definitief weg. Een ingetrokken citaat komt alleen terug met nieuwe toestemming, en nooit terwijl het account wordt verwijderd. Als een account wordt verwijderd, worden de citaten die eraan gekoppeld zijn meteen ingetrokken.
- Wie iets kreeg voor een citaat (gratis maanden, een korting die aan de beoordeling is gekoppeld), krijgt een label, zoals “Kreeg een korting”.
- De app kan mensen na een goed moment ook vragen: “Bevalt Casama? Vertel het ons in één zin.” Dit staat uit totdat je de remote flag `testimonial_ask` aanzet in [Instellingen op afstand voor de app](#remote-app-settings). Wat mensen insturen komt binnen als concept (één per persoon per 90 dagen) en verschijnt nooit vanzelf.

### Instellingen op afstand voor de app

Onder Instellingen → beheerconsole → **App-instellingen** kan de eigenaar van de instantie elke geïnstalleerde app aanpassen zonder een release. De instellingen zijn JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: apps die op een platform ouder zijn dan dit tonen **Tijd om Casama bij te werken** in plaats van de app, met een knop **Bijwerken** naar `update_urls` voor dat platform. Platforms: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` legt over elke app die melding totdat het weer `null` is.
- `announcements`: tot 10 banners. Elk heeft een `id`, een `title`, een optionele `body`, `url`, `level` (`info` of `warning`), een tijdvenster, `platforms` en `min_version` / `max_version`. Een weggeklikte banner blijft op dat apparaat weg.
- `flags`: aan/uit-schakelaars die de app op naam leest.
- `links` (D-372): vervangt een link die de app opent, op naam. Waarden moeten `https://` zijn; een naam die je weglaat behoudt de eigen link van de app. Namen: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, en de introfilm (D-459): `intro_video` (de 16:9-film), `intro_video_vertical` (de 9:16-versie voor telefoons die rechtop worden gehouden; zonder die speelt de telefoon `intro_video` af), en `intro_video_youtube` / `intro_video_youtube_vertical` (**Kijken op YouTube** in de speler). Een filmlink die eindigt op `.mp4`, `.m4v`, `.mov`, `.webm` of `.m3u8` wordt in de eigen speler van de app afgespeeld; elke andere link, zoals een YouTube-pagina, opent in de browser. De flag `intro_video` op `false` verbergt de filmrij in nieuwe chats.
- `prompts` (D-372): de kant-en-klare prompts van de Chrome-extensie, op naam: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (het rechtermuisknopmenu) en `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (schrijven in een tekstvak). Maximaal 40, elk van 1 tot 1.000 tekens.
- `quick_reactions` (D-372): de 1 tot 8 emoji die als eerste worden aangeboden bij het reageren op een bericht.
- `crash_reporter` (D-417): welke ene crashmelder de apps draaien, `sentry`, `crashlytics`, `posthog` of `none`, als `default` en per platform, bijvoorbeeld `{ "default": "sentry", "android": "crashlytics" }`. Apps nemen het bij hun volgende start over. Zie [Welke crashmelder draait](/self-hosting/configuration#which-crash-reporter-runs).

De server voegt `names` (weergavenamen voor apps met tool-aanroepen en DNS-providers) toe aan wat hij verstuurt; je stelt het niet zelf in. Oudere apps negeren elk veld dat ze niet kennen.

**Mailteksten** (D-372), naast App-instellingen, wijzigt de teksten van de welkomstmails (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) en de galerijsamenvatting (`gallery_digest`): per soort een optionele `subject`, `preheader` (`{count}` is het aantal nieuwe items in een samenvatting), `title`, `intro` (1 tot 8 alinea's, na de aanhef “Hoi …,”) en `button`. Het blad opent met de ingebouwde teksten; een veld dat je verwijdert gaat terug naar die teksten. Links, de aanhef, de itemlijst van een samenvatting en facturatie- en domeinmails blijven zoals Casama ze schrijft.

Apps lezen de instellingen zonder in te loggen (`GET /v1/app-config`), elk half uur en telkens als ze weer op de voorgrond komen, en bewaren de laatste kopie voor als ze offline zijn.

### Gezondheidsendpoints

| Endpoint    | Wat het controleert                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Het API-proces antwoordt. Altijd `200` zolang het draait.               |
| `/readyz`   | De API kan de database bereiken. Anders `503` met `"degraded"`. |

De supervisor heeft zijn eigen `/healthz` op poort 8788, binnen de stack.

## Logs

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` toont de laatste 200 regels van elke service; `-f` volgt ze. De API, worker, supervisor en egress-proxy schrijven JSON-regels, één gebeurtenis per regel. De egress-proxy logt elke uitgaande verbinding die een computer maakt.

Om botcomputers te zien, die buiten Compose draaien:

```sh
docker ps --filter name=casama-c-
```

Stel het detailniveau van de API en worker in met `LOG_LEVEL` (zie [Telemetrie en observability](/self-hosting/configuration#telemetry-and-observability)). Voor traces op uitvoeringsniveau gebruik je Langfuse of een OpenTelemetry-collector (zie [Telemetrie en observability](/self-hosting/configuration#telemetry-and-observability)).

## Auditlog doorsturen

Het doorsturen van het auditlog streamt het auditlog van elke werkruimte naar je eigen systemen. Het is een zakelijke functie: je hebt een licentiesleutel nodig die `audit_forwarding` bevat. Zonder antwoorden de endpoints met `402`.

Eigenaren en beheerders van een werkruimte beheren doorstuurders via de API op `/v1/orgs/{id}/audit-forwarders` (`GET` om te tonen, `POST` om toe te voegen, `DELETE /{forwarder_id}` om te verwijderen). Elke doorstuurder verstuurt naar één bestemming:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Vereist: het ondertekeningsgeheim                                     |
| `otlp`    | `url` (Casama post naar `<url>/v1/logs`)                          | Optioneel: JSON met extra headers, bijvoorbeeld een auth-token       |
| `s3`      | `bucket`; optioneel `endpoint`, `region` (standaard `us-east-1`), `prefix` (standaard `casama-audit`) | Vereist: `{"access_key_id":"...","secret_access_key":"..."}` |

Bijvoorbeeld een ondertekende webhook:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` is het toegangstoken van een ingelogde beheerder (zie [API](/develop/api)). Voeg `"from":"start"` toe om de hele geschiedenis te versturen in plaats van vanaf nu te beginnen.

Hoe de aflevering werkt:

- De worker draait elke minuut een ronde en verstuurt nieuwe rijen op volgorde, in batches van maximaal 500.
- **Webhook:** JSON `{forwarder_id, events}` met een `X-Casama-Signature: t=<unix>,v1=<hex>`-header, de HMAC-SHA256 van `<t>.<body>` met jouw geheim.
- **OTLP:** elke rij wordt een logrecord onder `service.name=casama`, scope `casama.audit`.
- **S3:** één JSON Lines-object per batch op `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, in path-style, zodat AWS S3, R2 en MinIO werken.
- Aflevering gebeurt minstens één keer. Een mislukte batch blijft staan (de `last_error` van de doorstuurder zegt waarom) en wordt bij de volgende ronde opnieuw verstuurd.

Geheimen worden opgeslagen in Supabase Vault.

## Schalen

**Gelijktijdigheid van de worker.** `RUN_CONCURRENCY` (standaard `20`) is hoeveel uitvoeringen één worker tegelijk verwerkt. Verhoog het op een grotere machine en voer daarna `casama selfhost up` uit. De worker opent tot `RUN_CONCURRENCY + 5` databaseverbindingen. Houd `casama_queue_depth` en de waarschuwing `CasamaQueueBacklog` in de gaten om te zien wanneer je meer nodig hebt.

**Grootte van een computer.** `COMPUTER_MEMORY_MB` (standaard `2048`) bepaalt het geheugen van elke nieuwe computer. Elke computer krijgt ook 1 CPU, 512 processen, een `/tmp` van 1 GB en 512 MB gedeeld geheugen. Reken op ongeveer 2 GB hostgeheugen per draaiende computer, plus de stack zelf.

**Warme pool.** `WARM_POOL_SIZE` houdt zoveel computers zonder bureaublad gestart en niet toegewezen, zodat een nieuwe computer in seconden start in plaats van op te starten. Een nieuwe computer met de standaardgrootte claimt er een, en de pool wordt na elke claim en elke minuut weer aangevuld. Computers met een bureaublad en computers met een eigen grootte starten altijd koud. Elk lid van de pool gebruikt geheugen terwijl het wacht. Het werkt alleen met de Docker-provider.

**Inactieve computers.** De worker zet computers na 5 minuten zonder activiteit in slaap, zodat alleen computers in gebruik geheugen en CPU innemen. Open terminals, lopende commando's en liveweergaven houden een computer wakker. Met de Docker-provider bewaart een slapende computer zijn thuismap 24 uur op schijf (`COMPUTER_WARM_HOURS`), zodat hij in een paar seconden wakker wordt; daarna, of eerder als er minder dan 25% schijfruimte vrij is, wordt zijn thuismap gearchiveerd in objectopslag en verwijderd. Bij minder dan 10% vrij archiveert elke slaapstand meteen. `COMPUTER_WARM_SLEEP=off` archiveert bij elke slaapstand, zoals eerder.

### Computers op een aparte host draaien

Houd op een openbare server onbetrouwbare code en de Docker-socket weg van de machine met je gegevens. De supervisor, egress-proxy en TURN-relay moeten samen op de computerhost draaien: de supervisor koppelt de proxy en het relay op containernaam aan het netwerk van elke computer.

1. Pak op de computerhost dezelfde release uit en kopieer `.env` en `images.env` van de apphost.
2. Publiceer in het compose-bestand op de computerhost de poort van de supervisor alleen op de privé-interface, bijvoorbeeld onder `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Haal alleen die services op en start ze:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Zet op beide hosts `TURN_PUBLIC_HOST` op een naam die naar de computerhost wijst, en open daar 3478 (UDP en TCP).
5. Op de apphost zet het compose-bestand `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` in het gedeelde blok `x-casama`. Verander dat in het privéadres van de computerhost (`http://10.0.0.2:8788`), en stop en verwijder daarna de lokale services `supervisor`, `egress` en `turn`.
6. Verbind de twee hosts via een privénetwerk of WireGuard. De supervisor controleert `SUPERVISOR_TOKEN` bij elke aanroep, maar hij mag nooit vanaf internet bereikbaar zijn.

Met computers op een andere host staan hun archieven in het volume `objects` van die host. Maak daar een back-up van, of schakel over op [S3-objectopslag](/self-hosting/configuration#object-storage) zodat beide hosts dezelfde opslag zien. Voeg de node-exporter van de computerhost toe aan je Prometheus-instellingen om zijn geheugenwaarschuwingen te krijgen.

## Kubernetes

Een Helm-chart staat gepland voor een latere release. Nu draait een zelf gehoste server op Docker Compose.

## Inactieve accounts

**Beheer → Overzicht → Inactieve accounts** zet elke stap van de regel voor ongebruikte accounts op **Uit**, **Rapporteren** of **Aan**. Alles staat standaard op **Uit**. **Rapporteren** telt alleen wat er zou gebeuren. **Aan** handelt 14 dagen nadat je op **Mail iedereen over de regel** drukt. De taak draait dagelijks om 04:05 UTC. Een dagelijkse opruiming van computerarchieven verwijdert ook half geschreven uploads en archieven waar niets naar verwijst; ze weigert te draaien als ze meer dan de helft van de opslag zou verwijderen. Zie [Inactieve accounts](/guide/privacy#inactive-accounts) voor de regel.

## Gerelateerd

- [Zelf hosten](/self-hosting/)
- [Configuratie](/self-hosting/configuration)
- [Computerproviders](/self-hosting/computers)
- [Probleemoplossing](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
