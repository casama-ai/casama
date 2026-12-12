# HTTP-API

Alles wat de Casama-apps doen loopt via één HTTP-API, en jij kunt hem ook aanroepen: vanuit een shellscript, een backendservice of je eigen app. Deze pagina behandelt wat elk verzoek gemeen heeft (authenticatie, fouten, snelheidslimieten, idempotentie) en hoe je het werk van een bot live volgt. Voor elk endpoint en schema zie je de [API-referentie](/api/).

De routes worden één keer gedefinieerd, als Zod-schema's in `packages/contracts`, en het OpenAPI-document wordt eruit gegenereerd. Zo kunnen de referentie, de Dart-client en de server niet uit elkaar lopen.

## Basis-URL en versiebeheer

Gebruik het API-adres van je server, bijvoorbeeld `https://casama.example.com`. Elke route staat onder `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Pad | Wat het is |
| --- | --- |
| `/v1/...` | De API |
| `/openapi.json` | Het OpenAPI 3.1-document van deze server |
| `/docs` | Een interactieve referentie, gegenereerd uit dat document |
| `/healthz` | `{"status":"ok"}` zolang het proces draait |
| `/readyz` | 200 als de database en andere afhankelijkheden antwoorden, 503 als ze dat niet doen |

Het voorvoegsel `/v1` verandert alleen bij brekende wijzigingen. Binnen `/v1` kunnen op elk moment nieuwe velden, endpoints en eventtypen verschijnen, dus negeer velden die je niet kent. De versie van de server staat in `api_version` van `GET /v1/config` en in `info.version` van `/openapi.json`.

## Openbare configuratie

`GET /v1/config` heeft geen login nodig. Het vertelt een client alles wat hij naast het API-adres nodig heeft:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Veld | Betekenis |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Waar en hoe je inlogt (zie hieronder) |
| `billing_enabled` | Of abonnementen en betaalmuren gelden op deze server |
| `default_models` | De standaardmodel-ID voor elke modelprovider |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` of `max` |
| `signup_proofs` | Bewijzen die een nieuw account moet meebrengen, indien van toepassing: `app_check`, `pow` |
| `chatgpt_sign_in` | Of mensen hier een ChatGPT-abonnement kunnen koppelen |
| `wallpapers_enabled` | Of het zoeken naar achtergrondfoto's beschikbaar is |
| `trace_url_template` | Waar de trace van een uitvoering opent, met `{trace_id}` erin, of `null` |
| `server_voice` | Spraakfuncties die de eigen sleutels van de server dekken: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Google-client-ID's die Auth accepteert, voor Googles eigen inlogvenster in de apps |
| `sign_in_codes` | Of deze server scan-om-in-te-loggen-codes maakt (zie hieronder) |
| `signups_open` | `false` als hier geen nieuwe accounts kunnen worden gemaakt, zodat een client alleen inloggen moet aanbieden |
| `signups_by_invitation` | Of nieuwe accounts alleen zijn voor e-mailadressen die iemand op deze server heeft uitgenodigd. Ook `true` zolang de aanmeldpoort van Casama Cloud aan staat |
| `signup_gate` | Alleen zolang de poort van Casama Cloud aan staat: `{ "mode": "invite_only", "waitlist_url": "…" }`. Anders ontbreekt hij |

De velden na `default_reasoning_effort` zijn optioneel en kunnen op sommige servers ontbreken.

## Authenticatie

De API accepteert een **Supabase-toegangstoken** (een JWT) als bearer-token:

```http
Authorization: Bearer eyJhbGciOi...
```

Je krijgt er een door in te loggen bij de Supabase Auth-server die in `/v1/config` staat. Casama draait geen eigen inlog-endpoint; het controleert de handtekening van het token en vereist `aud=authenticated` en `role=authenticated`.

### Inloggen met e-mailadres en wachtwoord

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

Het antwoord bevat `access_token`, `refresh_token` en `expires_in` (seconden). Stuur het toegangstoken naar Casama. Ruil vóór het verloopt het vernieuwingstoken in voor een nieuw paar:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Dit zijn standaard Supabase Auth-endpoints, dus elke Supabase-clientbibliotheek werkt ook. De [Dart-SDK](/develop/sdk) en de [CLI](/develop/cli) regelen inloggen en vernieuwen voor je, inclusief magic-linkcodes en inloggen in twee stappen.

::: tip Inloggen in twee stappen
Een werkruimte kan inloggen in twee stappen verplicht stellen voor zijn eigenaren en beheerders. Een token van een login met alleen een wachtwoord werkt nog voor al het andere, maar beheeracties in die werkruimte geven 403 met de code `mfa_required` totdat je een tweede factor verifieert (een `aal2`-sessie).
:::

### En API-sleutels voor de werkruimte?

API-sleutels voor de werkruimte (`ksk_...`, gemaakt door beheerders in de werkruimte-instellingen) werken niet op `/v1`. Ze zijn bedoeld voor het [gehoste MCP-endpoint](/guide/mcp) en voor [agent-to-agent](/develop/a2a)-aanroepen. Log voor scripts die de REST-API aanroepen in als persoon (een speciaal account werkt goed) en vernieuw het token zoals hierboven.

### Endpoints zonder token

Een paar endpoints hebben geen bearer-token nodig:

- `GET /v1/config`, `GET /v1/app-config` (de [app-instellingen op afstand](/self-hosting/operations#remote-app-settings) van de eigenaar) en `GET /v1/signup/challenge`
- `GET /v1/join/preview` en `GET /v1/referral/preview`, die laten zien wat een uitnodiging opent voordat je je aanmeldt
- de [routes van de wachtlijst](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, dat een gescande inlogcode inruilt voor een eenmalig inlogtoken
- `/healthz` en `/readyz`
- de inkomende [webhooks](/develop/webhooks) onder `/hooks/`, die in plaats daarvan een handtekening controleren

Twee WebSocket-endpoints hebben hun eigen tokens in plaats van een bearer-token: de liveweergave van een computer (`GET /v1/computers/{id}/stream`, met het token van `POST /v1/computers/{id}/stream-session`) en de computerverbinding van de desktopapp (`GET /v1/local-computer/connect`).

### Een ander apparaat inloggen met een code

Als `sign_in_codes` in `/v1/config` `true` is, kan een ingelogde client met `POST /v1/auth/pairing-codes` een eenmalige code maken en die als QR-code tonen. Het andere apparaat stuurt de gescande code naar `POST /v1/auth/pairing-codes/redeem` en krijgt een eenmalig inlogtoken terug. De apps gebruiken dit om een telefoon in te loggen op een server die via [Casama Link](/guide/casama-link) wordt bereikt.

## De wachtlijst (Casama Cloud)

Casama Cloud kan nieuwe accounts alleen op uitnodiging aannemen. De routes hieronder bestaan alleen daar. Een server zonder wachtlijst, zoals een zelf gehoste, beantwoordt ze allemaal met 404 `waitlist_off`. Zolang de poort aan staat, bevat `GET /v1/config` `signup_gate` en `signups_by_invitation: true`.

Niet ingelogd. De eerste twee vragen om een opgelost aanmeldpuzzeltje (zie `GET /v1/signup/challenge`):

| Route | Wat het doet | Fouten |
| --- | --- | --- |
| `POST /v1/waitlist` | Zet een e-mailadres op de wachtlijst. Stuurt geen e-mail. Antwoordt voor elk adres hetzelfde | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Claimt een uitnodigingscode voor een e-mailadres, dat zich daarna met elke inlogmethode kan aanmelden. Neemt `email`, of in plaats daarvan een Apple- of Google-ID-token (hieronder) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 als de sleutels van Apple of Google niet kunnen worden opgehaald |
| `GET /v1/invites/preview?code=` | Zegt wat een uitnodigingscode is en of er nog een uitnodiging over is | 404, 429 |
| `POST /v1/waitlist/leave` | Haalt een adres van de wachtlijst, met het token uit de e-mail “Je mag erin” | 400, 404, 429 |

Een code is de code van 6 tekens van een lid, een campagnecode, de eenmalige code uit een e-mail “Je mag erin” (`XXXX-XXXX`, goed voor nog één adres) of een uitnodigingslink. `kind` in het antwoord is `personal`, `campaign` of `one_time`.

**Met een ID-token.** Stuur voor Inloggen met Apple en Googles eigen inlogvenster het ID-token in plaats van `email`, dan wordt het adres erin toegelaten. Zo krijgt een Apple-adres van “Verberg mijn e-mail” een uitnodiging. Log daarna in met hetzelfde token.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

De server controleert de handtekening van het token aan de hand van de gepubliceerde sleutels van Apple of Google, de uitgever, de vervaldatum en de doelgroep (een van de client-ID's die Auth accepteert: `APPLE_SIGNIN_APP_ID` en `APPLE_SIGNIN_SERVICES_ID` voor Apple, `GOOGLE_AUTH_CLIENT_ID` voor Google). Bevat het token een `nonce`-claim, stuur dan de ruwe nonce mee als `token_nonce`: de claim moet de SHA-256 ervan in hex zijn, zoals Auth het controleert. Een Google-adres moet geverifieerd zijn.

**Bij het aanmelden.** Een aanmelding kan de code in de gebruikersmetadata meenemen, en de aanmeldhook claimt hem meteen op dezelfde manier voor het adres van de aanmelding. Met supabase-js of supabase_flutter is dat `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Een opgebruikte code zet het adres op de wachtlijst en de aanmelding wordt geweigerd met de gebruikelijke zin. Een aanmelding met e-mail heeft nog steeds zijn `signup_proof` nodig, en het bewijs wordt gecontroleerd voordat de code wordt gebruikt.

Alleen voor instantie-eigenaren:

| Route | Wat het doet | Fouten |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Aantallen, de poort, de laatste dag van de dagelijkse batch (`stats.last_batch`) en een pagina met inzendingen | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Laat gekozen inzendingen toe, of de volgende N. Ze worden toegelaten op het moment dat hun e-mails “Je mag erin” de deur uit gaan, nooit meer dan het aantal van die dag | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Laat adressen met de hand toe | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Verwijdert een inzending. Een verwijderd adres kan zich niet meer aanmelden | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Leest de aanmeldpoort | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Zet de poort aan of uit en stelt de openingstijd en de aantallen in. Weggelaten velden behouden hun waarde. Gaat binnen 15 seconden in | 400, 401, 403, 404 |

**De dagelijkse batch.** Met `daily_admit` boven 0 kiest de worker eens per dag vanaf `batch_hour_utc` (UTC, standaard 15) maximaal `daily_admit` mensen van de wachtlijst, nooit meer dan er plek is voor in de e-mails “Je mag erin” van die dag (`daily_emails_max`). Hij slaat de dag over en stuurt de instantie-eigenaren een melding als de dag ervoor druk was: computers gebruikten op hun hoogtepunt 7/9 van het geheugen dat voor hen is gereserveerd (`COMPUTER_HOST_MEMORY_GB`), of de modeluitgaven op de sleutel van Casama kwamen boven 60% van `OPENROUTER_DAILY_CAP_USD` (standaard 50). Eigenaren kunnen mensen nog steeds met de hand toelaten. | `GET /v1/admin/invite-campaigns` | Toont campagne-uitnodigingscodes | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Maakt een campagnecode met een totaal | 400 `bad_code`, 401, 403, 404, 409 als de code bestaat | | `PATCH /v1/admin/invite-campaigns/{code}` | Wijzigt het totaal, de datums of de naam van een code, of zet hem uit | 400, 401, 403, 404 |

## Fouten

Fouten gebruiken de probleemdetails van [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), met het contenttype `application/problem+json` en een stabiele `code` waarop je kunt matchen:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Veld | Betekenis |
| --- | --- |
| `code` | Stabiel en machineleesbaar. Match hierop, niet op `title` of `detail`. |
| `status` | De HTTP-status, herhaald |
| `title` | De standaardnaam van de status |
| `detail` | Een zin voor mensen. Die kan veranderen. |
| `instance` | Het verzoekpad |
| `errors` | Bij `validation_failed`: één item per fout veld, met zijn `path` met punten |

Veelvoorkomende codes:

| Status | Code | Wanneer |
| --- | --- | --- |
| 400 | `validation_failed` | De body, query of het pad kwam niet overeen met het schema |
| 401 | `unauthorized` | Geen bearer-token op een route die er een nodig heeft |
| 401 | `invalid_token` | Het token is misvormd, verlopen of geen gebruikerstoken |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Een limiet van het abonnement is bereikt (alleen als facturering aan staat) |
| 402 | `out_of_credits` | De werkruimte heeft geen credits meer, dus een computer start niet (alleen als facturering aan staat) |
| 403 | `forbidden` | Je bent ingelogd maar mag dit niet doen |
| 403 | `mfa_required` | De werkruimte vereist hiervoor inloggen in twee stappen |
| 403 | `email_unverified` | Bevestig je e-mailadres voordat je een computer start |
| 403 | `workspace_suspended` | De instantie-eigenaar heeft deze werkruimte geschorst |
| 403 | `computer_forbidden` | De bestanden van een persoonlijke computer zijn alleen voor de eigenaar en de bots die die toestemming heeft gegeven |
| 404 | `not_found` | Die route bestaat niet |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Het ding bestaat niet of je kunt het niet zien |
| 409 | `run_finished` | Je probeerde een uitvoering te annuleren die al was afgelopen |
| 409 | `device_offline` | De desktopapp van een persoonlijke computer is niet verbonden |
| 409 | `chat_private` | Een chat met persoonlijke apparaatgegevens kan niet openbaar worden gedeeld |
| 422 | `idempotency_key_reused` | De `Idempotency-Key` is voor een ander verzoek gebruikt |
| 429 | `rate_limited` | Te veel verzoeken; zie `Retry-After` |
| 429 | `too_many_links` | De werkruimte heeft haar dagelijkse aantal openbare Bibliotheek-links gemaakt |
| 500 | `internal_error` | Een bug op de server. Probeer het later opnieuw; de server heeft het vastgelegd. |
| 503 | `computer_unavailable` | De computer van de bot kon niet worden bereikt (hij stopt, wordt wakker of herstart). Probeer het zo opnieuw. |
| 503 | `capacity_full` | De server heeft nu geen ruimte om nog een computer te starten. Probeer het over een paar minuten opnieuw. |

Elk antwoord bevat een `x-request-id`-header. Stuur je eigen `x-request-id` mee om een verzoek aan je logs te koppelen en vermeld hem als je een probleem meldt.

## Snelheidslimieten

Verzoeken naar `/v1/*` en `/hooks/*` zijn per minuut beperkt, per ingelogde gebruiker (of per IP-adres van de client zonder token). Standaard zijn dat 120 verzoeken per minuut; wie zelf host, past het aan met `RATE_LIMIT_PER_MINUTE`.

Boven de limiet antwoordt de API met 429, de code `rate_limited` en een `Retry-After`-header in seconden. Wacht zo lang en probeer het dan opnieuw.

Het venster is een vaste minuut die in het geheugen van het API-proces wordt bijgehouden, dus een server met meerdere API-processen telt elk apart. De paden van [Casama Link](/guide/casama-link) onder `/link/`, die zelf gehoste servers aanroepen, krijgen tien keer de limiet.

## Idempotentiesleutels

Netwerkfouten komen voor. Om een `POST`, `PUT`, `PATCH` of `DELETE` opnieuw te proberen zonder het twee keer te doen, stuur je een `Idempotency-Key`-header mee met een waarde die je één keer per actie genereert (een UUID werkt goed):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Het eerste antwoord dat geen serverfout is (status onder 500) wordt bewaard, en een nieuwe poging met dezelfde sleutel krijgt dezelfde status en body terug, met de header `idempotent-replayed: true`.
- Sleutels horen bij de ingelogde gebruiker en worden 24 uur bewaard.
- Een sleutel hergebruiken voor een andere methode of een ander pad geeft 422 `idempotency_key_reused`.
- Sleutels zijn maximaal 255 tekens; een langere geeft 400 `validation_failed`. Verzoeken zonder token en `GET`-verzoeken negeren de header.

## Lijsten en paginering

De meeste lijst-endpoints geven alles wat je kunt zien in één antwoord terug, verpakt in een object:

```json
{ "items": [ { "id": "..." } ] }
```

Een paar lijsten zijn gepagineerd, elk op een manier die erbij past:

| Lijst | Hoe je pagineert |
| --- | --- |
| Gebeurtenissen van een uitvoering (`GET /v1/runs/{id}/events`) | Op volgnummer: `after_seq` en `limit` (zie [hieronder](#read-events-after-the-fact)) |
| De Bibliotheek (`GET /v1/creations`) | Met een cursor: geef de `next_cursor` van het antwoord terug als `cursor` totdat die `null` is |
| De berichten van een chat (`GET /v1/conversations/{id}/thread`) | Zonder `limit` de hele tak. Met `limit` (tot 500) de nieuwste berichten; voeg `before=<message id>` toe voor de pagina daarvoor |

De [API-referentie](/api/) toont de parameters van elk endpoint.

## Uitvoeringen en live gebeurtenissen

Als je een bericht stuurt, start de bot een **uitvoering**: één stuk werk, van het lezen van je bericht tot het uiteindelijke antwoord. Elke stap van een uitvoering is een **gebeurtenis**, in volgorde opgeslagen. Je kunt ze achteraf lezen, of streamen terwijl de uitvoering bezig is.

### De gebeurtenisenvelop

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Veld | Betekenis |
| --- | --- |
| `v` | Protocolversie, nu `1` |
| `run_id`, `bot_id` | Welke uitvoering, welke bot |
| `seq` | 1, 2, 3, ... per uitvoering, zonder gaten |
| `ts` | Wanneer het gebeurde |
| `type` | Het gebeurtenistype |
| `payload` | Hangt af van `type` |

Negeer gebeurtenistypen die je niet kent: er komen er nieuwe bij zonder versiewijziging.

### Gebeurtenistypen

De typen waar de meeste clients om geven:

| Type | Payload | Betekenis |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | De uitvoering is begonnen |
| `message.delta` | `message_id`, `text` | Een stukje van het antwoord van de bot; voeg `text` toe |
| `message.completed` | `message_id`, `content` | Het antwoord is compleet; `content` is de volledige lijst met onderdelen |
| `tool.started` | `call_id`, `tool`, `args_redacted` | De bot begon een tool te gebruiken |
| `tool.output` | `call_id`, `chunk` | Uitvoer van een draaiende tool, zoals een shellopdracht |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | De tool is klaar |
| `tool.failed` | `call_id`, `error_code`, `message` | De tool is mislukt; de uitvoering gaat meestal door |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | De bot wacht tot iemand een stap goedkeurt |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` of `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Lopende totalen voor de uitvoering |
| `notice` | `code`, `message` | Iets wat de persoon over de uitvoering moet weten |
| `run.completed` | `final_message_id` | Klaar. De laatste gebeurtenis. |
| `run.failed` | `error_code`, `message` | Mislukt. De laatste gebeurtenis. |
| `run.cancelled` | `cancelled_by` | Geannuleerd. De laatste gebeurtenis. |

Andere die je kunt tegenkomen: `secret.requested` en `secret.resolved` (de bot vroeg om een geheim), `takeover.requested` en `takeover.resolved` (de bot vroeg een persoon zijn computer over te nemen), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` en `subrun.completed` (werk overgedragen aan een helper), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (een server op de computer van de persoon waarbij die moet inloggen), `mcp.question` en `mcp.question_resolved` (een gekoppelde MCP-server vroeg de persoon iets; antwoord met `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (een interactieve kaart in de chat) en `screen.pointer` (waar op het scherm van zijn eigen computer de bot gaat klikken of typen: `x` en `y` in een beeld van `width` bij `height`, vlak vóór de stap verstuurd, om een cursor over het scherm te tekenen). De [API-referentie](/api/) heeft elke payload als schema (`RunEvent`).

### Gebeurtenissen achteraf lezen

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (standaard 0) geeft gebeurtenissen met een hogere `seq` terug. `limit` is 1 tot 1000 (standaard 500). Om te pagineren roep je opnieuw aan met `after_seq` op de laatste `seq` die je kreeg. `run_status` is de status van de uitvoering op dit moment: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` of `cancelled`.

### Gebeurtenissen live streamen (SSE)

Stuur `Accept: text/event-stream` naar hetzelfde endpoint om een [server-sent event](https://html.spec.whatwg.org/multipage/server-sent-events.html)-stream te krijgen:

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- De stream stuurt eerst elke opgeslagen gebeurtenis na `after_seq`, daarna live gebeurtenissen zodra ze plaatsvinden.
- Elke `run_event` heeft de `seq` van de gebeurtenis als SSE-`id`.
- Zolang er niets gebeurt, komt er elke 15 seconden een `ping`-gebeurtenis. Negeer die.
- De server sluit de stream na `run.completed`, `run.failed` of `run.cancelled`. Was de uitvoering al afgelopen, dan krijg je de opgeslagen gebeurtenissen en sluit de stream daarna.

**Opnieuw verbinden.** Als de verbinding wegvalt, verbind je opnieuw met de header `Last-Event-ID` op de laatste `seq` die je hebt verwerkt (of `?after_seq=`). Je krijgt precies de gebeurtenissen die je hebt gemist. Gebeurtenissen worden opgeslagen voordat ze worden verstuurd, dus er gaat niets verloren en er wordt niets twee keer verstuurd als je `seq` bijhoudt. `watchRun` van de Dart-SDK doet dit voor je, met backoff.

::: details Apps: Supabase Realtime
De Casama-app krijgt live gebeurtenissen in plaats daarvan via Supabase Realtime (privéonderwerp `run:<run id>`) en vult eventuele gaten aan met `GET /v1/runs/{id}/events?after_seq=`. SSE is de eenvoudigere keuze voor scripts en servers.
:::

### Goedkeuringen

Als een uitvoering wacht op een `approval.requested`-gebeurtenis, keurt een persoon met toegang die goed of af:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` is `approved` of `denied`; voeg `"always_allow": true` toe om niet meer te vragen over deze tool voor deze bot. Afwijzen laat alleen die stap mislukken, en de bot gaat verder. Goedkeuringen van de beheerbot (tools met de naam `admin.*`) vragen een gewone ingelogde sessie van een instantie-eigenaar en kunnen niet altijd worden toegestaan ([de beheerbot](/guide/workspaces#the-admin-bot)); `GET` en `PUT /v1/admin/admin-bot` lezen en stellen in welke bot dat is. `GET /v1/approvals?org_id=...&status=pending` toont wat er wacht. Zie [Autonomie en goedkeuringen](/guide/autonomy) voor hoe risico bepaalt wat om goedkeuring vraagt.

### Een uitvoering annuleren

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

De API antwoordt met 202 en de uitvoering, en de worker stopt hem (en alle hulpuitvoeringen die hij startte) binnen ongeveer twee seconden. De uitvoering eindigt dan met een `run.cancelled`-gebeurtenis. Een uitvoering annuleren die al was afgelopen, geeft 409 `run_finished`.

## De Bibliotheek

Alles wat bots maken en wat je opnieuw kunt openen (pagina's, afbeeldingen, video's, geluiden, documenten en bewaarde bestanden) is een **creatie**, getoond in de Bibliotheek. Toon de creaties van een werkruimte, de nieuwste eerst:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filter met `kind` (`page`, `image`, `video`, `audio`, `document` of `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` of een zoekterm in `q`. `sort=opened` toont wat je het laatst hebt geopend. `limit` is 1 tot 100 (standaard 40).

Lees er een met `GET /v1/creations/{id}`. De bytes komen van `GET /v1/creations/{id}/content` (afbeeldingen, video's en geluid; er wordt één byte-range ondersteund), de kaartafbeelding van `/cover` als `has_cover` waar is, en de pdf van een document van `/preview` als `has_preview` waar is.

Wijzig wie het kan zien met `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` is `private`, `workspace` (elk lid) of `public` (iedereen met de link). De openbare link staat alleen in dit ene antwoord in `public_url`; opnieuw openbaar maken geeft een nieuwe link en de oude werkt dan niet meer. Dezelfde `PATCH` hernoemt het (`title`), zet het vast (`pinned`) of rangschikt het onder een project (`project_id`). `DELETE` verbergt het meteen, en `POST /v1/creations/{id}/restore` haalt het binnen 30 dagen terug.

Een openbare link opent een alleen-lezenviewer op het paginaadres van de server, zonder scripts. Afbeeldingen, video's, geluid en pdf's worden op de pagina getoond; elk ander bestand wordt gedownload.

## Een chat exporteren of delen

Download een chat als Markdown (de standaard) of JSON. Hij bevat alleen wat je kunt zien:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Maak er een openbare alleen-leeslink van:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Alleen de persoon die de chat startte, of iemand die de bot ervan beheert, kan hem delen. Opnieuw delen geeft een nieuwe link; `{"public": false}` zet de link uit en geeft `{"url": null}` terug. Een chat met persoonlijke gegevens van een apparaat antwoordt met 409 `chat_private`.

## Reacties

Reageer op een bericht met één emoji, zoals de app dat doet. Eén reactie per persoon per bericht: een andere emoji vervangt de jouwe.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` op hetzelfde pad neemt de jouwe terug. `GET …/messages/$MESSAGE/reactions` toont elke reactie met de naam en afbeelding van de persoon of bot. Elk bericht in `GET /v1/conversations/{id}/thread` bevat zijn `reactions`, gegroepeerd per emoji, de meeste eerst; `users` bevat de eerste 20 mensen.

Een reactie start nooit een uitvoering; de bot ziet haar de volgende keer dat hij in de chat werkt. Fouten: 400 `invalid_emoji` als de tekst niet precies één emoji is, 400 `not_reactable` voor toolstappen en andere berichten die mensen niet lezen, 404 `message_not_found` en 429 `rate_limited` boven 60 wijzigingen per minuut. Apps die een chat bekijken, krijgen een `message_reaction`-broadcast op het Realtime-onderwerp ervan.

## Je weg vinden

De [API-referentie](/api/) groepeert endpoints per tag. De belangrijkste groepen:

| Gebied | Paden |
| --- | --- |
| Werkruimtes, leden, uitnodigingen, instellingen | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Bots en hun geheugen | `/v1/bots`, `/v1/bots/{id}/...` |
| Chats en uitvoeringen | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Routines, tickets, melders | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Computers | `/v1/computers`, `/v1/local-devices` |
| De Bibliotheek en pagina's | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Koppelingen en modelsleutels | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Skills en plug-ins | `/v1/skills`, `/v1/plugins` |
| Gebruik en facturering | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Instantie-eigenaar | `/v1/admin/...` |

## Stap voor stap: chatten met een bot vanuit de shell

Dit zet alles samen met `curl` en `jq`. Je hebt een account op de server nodig en een bot die je kunt gebruiken.

**1. Log in.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Zoek je werkruimte en bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Start een gesprek.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Stuur een bericht.** De API antwoordt met 202 en de uitvoering die hij heeft gestart.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Het antwoord bevat ook `message_id` en `conversation_id`. Was de bot al bezig in dit gesprek, dan is `joined` `true` en is `run_id` die uitvoering: hij leest je bericht vóór zijn volgende stap.

**5. Stream de uitvoering** en print het antwoord zodra het binnenkomt:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Controleer het resultaat.** `GET /v1/runs/{id}` geeft de status, tokens, kosten en eventuele fout van de uitvoering; `GET /v1/conversations/{id}/thread` geeft de berichten van het gesprek, oudste eerst.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limieten

| Wat | Limiet |
| --- | --- |
| Verzoeken | Standaard 120 per minuut per gebruiker of IP-adres (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 tekens; 24 uur bewaard |
| Bericht-`text` | 100.000 tekens |
| Bijlagen per bericht | 10 |
| Gebeurtenissen van een uitvoering per pagina | 1.000 (standaard 500) |
| Bibliotheek-items per pagina | 100 (standaard 40) |
| Chatberichten per pagina | 500 |
| Nieuwe openbare Bibliotheek-links | 20 per werkruimte per dag |
| Bots in een groepschat | 10 |

## Gerelateerd

- [API-referentie](/api/): elk endpoint en schema
- [Dart-SDK](/develop/sdk): een getypeerde client met inloggen en `watchRun`
- [CLI](/develop/cli): dezelfde API vanuit je terminal
- [Webhooks](/develop/webhooks): routines starten vanuit andere services
- [Agent-to-agent (A2A)](/develop/a2a): bots aanroepen met API-sleutels voor de werkruimte
- [Gehoste MCP](/guide/mcp): bots gebruiken vanuit AI-apps
