# HTTP-API

Alles, was die Casama-Apps tun, läuft über eine HTTP-API, und du kannst sie auch aufrufen: aus einem Shell-Skript, einem Backend-Dienst oder deiner eigenen App. Diese Seite beschreibt, was alle Anfragen gemeinsam haben (Authentifizierung, Fehler, Rate-Limits, Idempotenz) und wie du die Arbeit eines Bots live verfolgst. Alle Endpunkte und Schemas findest du in der [API-Referenz](/api/).

Die Routen sind einmal definiert, als Zod-Schemas in `packages/contracts`, und das OpenAPI-Dokument wird daraus erzeugt. So können Referenz, Dart-Client und Server nicht auseinanderlaufen.

## Basis-URL und Versionierung

Nutze die API-Adresse deines Servers, zum Beispiel `https://casama.example.com`. Alle Routen liegen unter `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Pfad | Was es ist |
| --- | --- |
| `/v1/...` | Die API |
| `/openapi.json` | Das OpenAPI-3.1-Dokument dieses Servers |
| `/docs` | Eine interaktive Referenz, aus diesem Dokument erzeugt |
| `/healthz` | `{"status":"ok"}`, solange der Prozess läuft |
| `/readyz` | 200, wenn die Datenbank und andere Abhängigkeiten antworten, sonst 503 |

Das Präfix `/v1` ändert sich nur bei inkompatiblen Änderungen. Innerhalb von `/v1` können jederzeit neue Felder, Endpunkte und Ereignistypen dazukommen; ignoriere also Felder, die du nicht kennst. Die Version des Servers steht in `api_version` von `GET /v1/config` und in `info.version` von `/openapi.json`.

## Öffentliche Konfiguration

`GET /v1/config` braucht keine Anmeldung. Es sagt einem Client alles, was er außer der API-Adresse braucht:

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

| Feld | Bedeutung |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Wo und wie man sich anmeldet (siehe unten) |
| `billing_enabled` | Ob auf diesem Server Abos und Paywalls gelten |
| `default_models` | Die Standard-Modell-ID für jeden Modellanbieter |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` oder `max` |
| `signup_proofs` | Nachweise, die ein neues Konto mitbringen muss, falls nötig: `app_check`, `pow` |
| `chatgpt_sign_in` | Ob man hier ein ChatGPT-Abo verbinden kann |
| `wallpapers_enabled` | Ob die Fotosuche für Hintergrundbilder verfügbar ist |
| `trace_url_template` | Wo sich der Trace eines Durchlaufs öffnet, mit `{trace_id}` darin, oder `null` |
| `server_voice` | Sprachfunktionen, die die eigenen Schlüssel des Servers abdecken: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Google-Client-IDs, die Auth akzeptiert, für Googles eigenes Anmeldefenster in den Apps |
| `sign_in_codes` | Ob dieser Server Codes zum Anmelden per Scan erzeugt (siehe unten) |
| `signups_open` | `false`, wenn hier keine neuen Konten angelegt werden können; ein Client sollte dann nur die Anmeldung anbieten |
| `signups_by_invitation` | Ob neue Konten nur für E-Mail-Adressen möglich sind, die jemand auf diesem Server eingeladen hat. Auch `true`, solange die Registrierungssperre von Casama Cloud aktiv ist |
| `signup_gate` | Nur solange die Sperre von Casama Cloud aktiv ist: `{ "mode": "invite_only", "waitlist_url": "…" }`. Sonst nicht vorhanden |

Die Felder nach `default_reasoning_effort` sind optional und können auf manchen Servern fehlen.

## Authentifizierung

Die API akzeptiert ein **Supabase-Zugriffstoken** (ein JWT) als Bearer-Token:

```http
Authorization: Bearer eyJhbGciOi...
```

Du bekommst eins, indem du dich bei dem Supabase-Auth-Server anmeldest, der in `/v1/config` genannt ist. Casama betreibt keinen eigenen Anmelde-Endpunkt; es prüft die Signatur des Tokens und verlangt `aud=authenticated` und `role=authenticated`.

### Mit E-Mail und Passwort anmelden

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

Die Antwort enthält `access_token`, `refresh_token` und `expires_in` (Sekunden). Sende das Zugriffstoken an Casama. Bevor es abläuft, tauschst du das Refresh-Token gegen ein neues Paar:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Das sind normale Supabase-Auth-Endpunkte, also funktioniert auch jede Supabase-Client-Bibliothek. Das [Dart SDK](/develop/sdk) und die [CLI](/develop/cli) übernehmen Anmeldung und Erneuerung für dich, einschließlich Magic-Link-Codes und zweistufiger Anmeldung.

::: tip Zweistufige Anmeldung
Ein Workspace kann für seine Inhaber und Admins die zweistufige Anmeldung verlangen. Ein Token aus einer Anmeldung nur mit Passwort funktioniert weiter für alles andere, aber Admin-Aktionen in diesem Workspace antworten mit 403 und dem Code `mfa_required`, bis du einen zweiten Faktor bestätigst (eine `aal2`-Sitzung).
:::

### Und Workspace-API-Schlüssel?

Workspace-API-Schlüssel (`ksk_...`, von Admins in den Workspace-Einstellungen erstellt) funktionieren nicht bei `/v1`. Sie sind für den [gehosteten MCP-Endpunkt](/guide/mcp) und für [Agent-zu-Agent](/develop/a2a)-Aufrufe gedacht. Für Skripte, die die REST-API aufrufen, meldest du dich als Person an (ein eigenes Konto dafür bietet sich an) und erneuerst das Token wie oben gezeigt.

### Endpunkte ohne Token

Einige Endpunkte brauchen kein Bearer-Token:

- `GET /v1/config`, `GET /v1/app-config` (die [Remote-App-Einstellungen](/self-hosting/operations#remote-app-settings) des Inhabers) und `GET /v1/signup/challenge`
- `GET /v1/join/preview` und `GET /v1/referral/preview`, die zeigen, was eine Einladung öffnet, bevor du beitrittst
- die [Wartelisten-Routen](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, das einen gescannten Anmeldecode gegen ein einmaliges Anmelde-Token tauscht
- `/healthz` und `/readyz`
- die eingehenden [Webhooks](/develop/webhooks) unter `/hooks/`, die stattdessen eine Signatur prüfen

Zwei WebSocket-Endpunkte bringen statt eines Bearer-Tokens eigene Tokens mit: die Live-Ansicht eines Computers (`GET /v1/computers/{id}/stream`, mit dem Token aus `POST /v1/computers/{id}/stream-session`) und die Computerverbindung der Desktop-App (`GET /v1/local-computer/connect`).

### Ein anderes Gerät per Code anmelden

Wenn `sign_in_codes` in `/v1/config` `true` ist, kann ein angemeldeter Client mit `POST /v1/auth/pairing-codes` einen Einmalcode erzeugen und als QR-Code anzeigen. Das andere Gerät sendet den gescannten Code an `POST /v1/auth/pairing-codes/redeem` und bekommt ein einmaliges Anmelde-Token zurück. Die Apps melden so ein Smartphone bei einem Server an, der über [Casama Link](/guide/casama-link) erreichbar ist.

## Die Warteliste (Casama Cloud)

Casama Cloud kann neue Konten nur auf Einladung annehmen. Die Routen unten gibt es nur dort. Ein Server ohne Warteliste, etwa ein selbst gehosteter, beantwortet jede davon mit 404 `waitlist_off`. Solange die Sperre aktiv ist, enthält `GET /v1/config` `signup_gate` und `signups_by_invitation: true`.

Abgemeldet. Die ersten beiden brauchen ein gelöstes Registrierungsrätsel (siehe `GET /v1/signup/challenge`):

| Route | Was sie tut | Fehler |
| --- | --- | --- |
| `POST /v1/waitlist` | Setzt eine E-Mail-Adresse auf die Warteliste. Sendet keine E-Mail. Antwortet für jede Adresse gleich | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Löst einen Einladungscode für eine E-Mail-Adresse ein, die sich dann mit jeder Anmeldemethode registrieren kann. Nimmt `email` oder stattdessen ein Apple- oder Google-ID-Token (siehe unten) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503, wenn die Schlüssel von Apple oder Google nicht abgerufen werden können |
| `GET /v1/invites/preview?code=` | Sagt, was ein Einladungscode ist und ob er noch eine Einladung übrig hat | 404, 429 |
| `POST /v1/waitlist/leave` | Nimmt eine Adresse von der Warteliste, mit dem Token aus ihrer „You're in“-E-Mail | 400, 404, 429 |

Ein Code ist der 6-stellige Code eines Mitglieds, ein Kampagnencode, der Einmalcode aus einer „You're in“-E-Mail (`XXXX-XXXX`, gültig für eine weitere Adresse) oder ein Einladungslink. `kind` in der Antwort ist `personal`, `campaign` oder `one_time`.

**Mit einem ID-Token.** Bei „Mit Apple anmelden“ und Googles eigenem Anmeldefenster sendest du statt `email` das ID-Token, und die Adresse darin wird zugelassen. So bekommt auch eine Apple-Adresse von „E-Mail-Adresse verbergen“ eine Einladung. Melde dich dann mit demselben Token an.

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

Der Server prüft die Signatur des Tokens gegen die veröffentlichten Schlüssel von Apple oder Google, außerdem Aussteller, Ablauf und Zielgruppe (eine der Client-IDs, die Auth akzeptiert: `APPLE_SIGNIN_APP_ID` und `APPLE_SIGNIN_SERVICES_ID` für Apple, `GOOGLE_AUTH_CLIENT_ID` für Google). Enthält das Token einen `nonce`-Claim, sende die rohe Nonce als `token_nonce`: Der Claim muss ihr SHA-256 in Hex sein, so wie Auth ihn prüft. Eine Google-Adresse muss bestätigt sein.

**Bei der Registrierung.** Eine Registrierung kann den Code in ihren Benutzer-Metadaten mitbringen, und der Registrierungs-Hook löst ihn auf die gleiche Weise sofort für die Adresse der Registrierung ein. Mit supabase-js oder supabase_flutter ist das `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Ein aufgebrauchter Code setzt die Adresse auf die Warteliste, und die Registrierung wird mit dem üblichen Satz abgelehnt. Eine Registrierung per E-Mail braucht trotzdem ihren `signup_proof`, und der Nachweis wird geprüft, bevor der Code eingelöst wird.

Nur für Instanz-Inhaber:

| Route | Was sie tut | Fehler |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Zahlen, die Sperre, der letzte Tag des täglichen Schubs (`stats.last_batch`) und eine Seite mit Einträgen | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Lässt ausgewählte Einträge zu oder die nächsten N. Sie werden zugelassen, sobald ihre „You're in“-E-Mails rausgehen, nie mehr als die Tageszahl | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Lässt Adressen von Hand zu | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Entfernt einen Eintrag. Eine entfernte Adresse kann sich nicht mehr registrieren | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Liest die Registrierungssperre | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Schaltet die Sperre ein oder aus und legt Öffnungszeit und Zahlen fest. Weggelassene Felder behalten ihren Wert. Wirkt innerhalb von 15 Sekunden | 400, 401, 403, 404 |

**Der tägliche Schub.** Ist `daily_admit` größer als 0, wählt der Worker einmal am Tag ab `batch_hour_utc` (UTC, Standard 15) bis zu `daily_admit` Personen von der Warteliste aus, nie mehr, als die „You're in“-E-Mails des Tages (`daily_emails_max`) zulassen. Er lässt den Tag aus und benachrichtigt die Instanz-Inhaber, wenn der Vortag ausgelastet war: Die Computer haben zur Spitzenzeit 7/9 des für sie reservierten Arbeitsspeichers (`COMPUTER_HOST_MEMORY_GB`) genutzt, oder die Modellkosten über den Schlüssel von Casama lagen über 60 % von `OPENROUTER_DAILY_CAP_USD` (Standard 50). Inhaber können Personen weiterhin von Hand zulassen. | `GET /v1/admin/invite-campaigns` | Listet Kampagnen-Einladungscodes auf | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Erstellt einen Kampagnencode mit einem Gesamtkontingent | 400 `bad_code`, 401, 403, 404, 409, wenn der Code schon existiert | | `PATCH /v1/admin/invite-campaigns/{code}` | Ändert Gesamtkontingent, Daten oder Namen eines Codes oder schaltet ihn ab | 400, 401, 403, 404 |

## Fehler

Fehler nutzen Problem Details nach [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), mit dem Content-Type `application/problem+json` und einem stabilen `code`, auf den du prüfen kannst:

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

| Feld | Bedeutung |
| --- | --- |
| `code` | Stabil und maschinenlesbar. Prüfe hierauf, nicht auf `title` oder `detail`. |
| `status` | Der HTTP-Status, wiederholt |
| `title` | Der Standardname des Status |
| `detail` | Ein Satz für Menschen. Er kann sich ändern. |
| `instance` | Der Pfad der Anfrage |
| `errors` | Bei `validation_failed`: ein Eintrag pro fehlerhaftem Feld, mit seinem `path` in Punktschreibweise |

Häufige Codes:

| Status | Code | Wann |
| --- | --- | --- |
| 400 | `validation_failed` | Body, Query oder Pfad passten nicht zum Schema |
| 401 | `unauthorized` | Kein Bearer-Token bei einer Route, die eins braucht |
| 401 | `invalid_token` | Das Token ist fehlerhaft, abgelaufen oder kein Benutzer-Token |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Ein Abo-Limit wurde erreicht (nur wenn Abrechnung aktiv ist) |
| 402 | `out_of_credits` | Der Workspace hat keine Credits mehr, daher startet kein Computer (nur wenn Abrechnung aktiv ist) |
| 403 | `forbidden` | Du bist angemeldet, darfst das aber nicht |
| 403 | `mfa_required` | Der Workspace verlangt dafür die zweistufige Anmeldung |
| 403 | `email_unverified` | Bestätige deine E-Mail-Adresse, bevor du einen Computer startest |
| 403 | `workspace_suspended` | Der Instanz-Inhaber hat diesen Workspace gesperrt |
| 403 | `computer_forbidden` | Die Dateien eines persönlichen Computers sind nur für seinen Inhaber und die Bots, die er zugelassen hat |
| 404 | `not_found` | Keine solche Route |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Das Objekt existiert nicht, oder du kannst es nicht sehen |
| 409 | `run_finished` | Du wolltest einen Durchlauf abbrechen, der schon beendet war |
| 409 | `device_offline` | Die Desktop-App eines persönlichen Computers ist nicht verbunden |
| 409 | `chat_private` | Ein Chat mit persönlichen Gerätedaten kann nicht öffentlich geteilt werden |
| 422 | `idempotency_key_reused` | Der `Idempotency-Key` wurde für eine andere Anfrage verwendet |
| 429 | `rate_limited` | Zu viele Anfragen; siehe `Retry-After` |
| 429 | `too_many_links` | Der Workspace hat seine Tageszahl öffentlicher Bibliothekslinks erreicht |
| 500 | `internal_error` | Ein Serverfehler. Versuch es später erneut; der Server hat ihn protokolliert. |
| 503 | `computer_unavailable` | Der Computer des Bots war nicht erreichbar (wird gestoppt, aufgeweckt oder neu gestartet). Versuch es gleich noch einmal. |
| 503 | `capacity_full` | Der Server hat gerade keinen Platz, um einen weiteren Computer zu starten. Versuch es in ein paar Minuten erneut. |

Jede Antwort trägt einen `x-request-id`-Header. Sende deine eigene `x-request-id`, um eine Anfrage mit deinen Logs zu verknüpfen, und gib sie an, wenn du ein Problem meldest.

## Rate-Limits

Anfragen an `/v1/*` und `/hooks/*` sind pro Minute und angemeldetem Benutzer begrenzt (ohne Token pro Client-IP-Adresse). Standard sind 120 Anfragen pro Minute; wer selbst hostet, ändert das mit `RATE_LIMIT_PER_MINUTE`.

Über dem Limit antwortet die API mit 429, dem Code `rate_limited` und einem `Retry-After`-Header in Sekunden. Warte so lange und versuch es dann erneut.

Das Fenster ist eine feste Minute im Arbeitsspeicher des API-Prozesses. Ein Server mit mehreren API-Prozessen zählt also jeden einzeln. Die [Casama Link](/guide/casama-link)-Pfade unter `/link/`, die selbst gehostete Server aufrufen, haben das zehnfache Limit.

## Idempotenzschlüssel

Netzwerkfehler passieren. Um ein `POST`, `PUT`, `PATCH` oder `DELETE` zu wiederholen, ohne es doppelt auszuführen, sende einen `Idempotency-Key`-Header mit einem Wert, den du einmal pro Aktion erzeugst (eine UUID eignet sich gut):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Die erste Antwort, die kein Serverfehler ist (Status unter 500), wird gespeichert, und eine Wiederholung mit demselben Schlüssel bekommt denselben Status und Body zurück, mit dem Header `idempotent-replayed: true`.
- Schlüssel gehören dem angemeldeten Benutzer und werden 24 Stunden aufbewahrt.
- Wird ein Schlüssel für eine andere Methode oder einen anderen Pfad wiederverwendet, antwortet die API mit 422 `idempotency_key_reused`.
- Schlüssel haben bis zu 255 Zeichen; ein längerer führt zu 400 `validation_failed`. Anfragen ohne Token und `GET`-Anfragen ignorieren den Header.

## Listen und Paginierung

Die meisten Listen-Endpunkte geben alles, was du sehen kannst, in einer Antwort zurück, verpackt in einem Objekt:

```json
{ "items": [ { "id": "..." } ] }
```

Einige Listen sind seitenweise, jede auf die Art, die zu ihr passt:

| Liste | Wie man blättert |
| --- | --- |
| Durchlauf-Ereignisse (`GET /v1/runs/{id}/events`) | Nach Sequenznummer: `after_seq` und `limit` (siehe [unten](#read-events-after-the-fact)) |
| Die Bibliothek (`GET /v1/creations`) | Per Cursor: Gib den `next_cursor` der Antwort als `cursor` zurück, bis er `null` ist |
| Die Nachrichten eines Chats (`GET /v1/conversations/{id}/thread`) | Ohne `limit` der ganze Zweig. Mit `limit` (bis 500) die neuesten Nachrichten; füge `before=<message id>` für die Seite davor hinzu |

Die [API-Referenz](/api/) listet die Parameter jedes Endpunkts.

## Durchläufe und Live-Ereignisse

Wenn du eine Nachricht sendest, startet der Bot einen **Durchlauf**: ein Stück Arbeit, vom Lesen deiner Nachricht bis zu seiner endgültigen Antwort. Jeder Schritt eines Durchlaufs ist ein **Ereignis**, der Reihe nach gespeichert. Du kannst sie nachträglich lesen oder streamen, während der Durchlauf arbeitet.

### Der Ereignis-Umschlag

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

| Feld | Bedeutung |
| --- | --- |
| `v` | Protokollversion, derzeit `1` |
| `run_id`, `bot_id` | Welcher Durchlauf, welcher Bot |
| `seq` | 1, 2, 3, … pro Durchlauf, ohne Lücken |
| `ts` | Wann es passiert ist |
| `type` | Der Ereignistyp |
| `payload` | Hängt von `type` ab |

Ignoriere Ereignistypen, die du nicht kennst: Neue kommen ohne Versionswechsel hinzu.

### Ereignistypen

Die, die für die meisten Clients wichtig sind:

| Typ | Payload | Bedeutung |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Der Durchlauf hat begonnen |
| `message.delta` | `message_id`, `text` | Ein Stück der Antwort des Bots; `text` anhängen |
| `message.completed` | `message_id`, `content` | Die Antwort ist vollständig; `content` ist die vollständige Liste der Teile |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Der Bot hat begonnen, ein Tool zu nutzen |
| `tool.output` | `call_id`, `chunk` | Ausgabe eines laufenden Tools, etwa eines Shell-Befehls |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Das Tool ist fertig |
| `tool.failed` | `call_id`, `error_code`, `message` | Das Tool ist fehlgeschlagen; der Durchlauf geht meist weiter |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Der Bot wartet darauf, dass jemand einen Schritt freigibt |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` oder `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Laufende Summen für den Durchlauf |
| `notice` | `code`, `message` | Etwas, das die Person über den Durchlauf wissen sollte |
| `run.completed` | `final_message_id` | Fertig. Das letzte Ereignis. |
| `run.failed` | `error_code`, `message` | Fehlgeschlagen. Das letzte Ereignis. |
| `run.cancelled` | `cancelled_by` | Abgebrochen. Das letzte Ereignis. |

Weitere, die dir begegnen können: `secret.requested` und `secret.resolved` (der Bot hat nach einem Geheimnis gefragt), `takeover.requested` und `takeover.resolved` (der Bot hat eine Person gebeten, seinen Computer zu übernehmen), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` und `subrun.completed` (an einen Helfer übergebene Arbeit), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (ein Server auf dem Computer der Person braucht ihre Anmeldung), `mcp.question` und `mcp.question_resolved` (ein verbundener MCP-Server hat die Person etwas gefragt; antworte mit `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (eine interaktive Karte im Chat) und `screen.pointer` (wo auf dem Bildschirm seines eigenen Computers der Bot gleich klicken oder tippen wird: `x` und `y` in einem Bild von `width` mal `height`, kurz vor dem Schritt gesendet, um einen Cursor über den Bildschirm zu zeichnen). Die [API-Referenz](/api/) enthält jede Payload als Schema (`RunEvent`).

### Ereignisse nachträglich lesen

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (Standard 0) gibt Ereignisse mit höherer `seq` zurück. `limit` liegt zwischen 1 und 1000 (Standard 500). Zum Blättern rufst du erneut auf, mit `after_seq` auf der letzten `seq`, die du bekommen hast. `run_status` ist der aktuelle Status des Durchlaufs: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` oder `cancelled`.

### Ereignisse live streamen (SSE)

Sende `Accept: text/event-stream` an denselben Endpunkt, um einen [Server-Sent-Events](https://html.spec.whatwg.org/multipage/server-sent-events.html)-Stream zu bekommen:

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

- Der Stream sendet zuerst jedes gespeicherte Ereignis nach `after_seq`, danach Live-Ereignisse, sobald sie passieren.
- Jedes `run_event` hat die `seq` des Ereignisses als SSE-`id`.
- Solange nichts passiert, kommt alle 15 Sekunden ein `ping`-Ereignis. Ignoriere es.
- Der Server schließt den Stream nach `run.completed`, `run.failed` oder `run.cancelled`. War der Durchlauf schon beendet, bekommst du die gespeicherten Ereignisse, und dann schließt sich der Stream.

**Neu verbinden.** Bricht die Verbindung ab, verbinde dich neu mit dem Header `Last-Event-ID` auf der letzten `seq`, die du verarbeitet hast (oder `?after_seq=`). Du bekommst genau die Ereignisse, die dir fehlen. Ereignisse werden gespeichert, bevor sie gesendet werden; wenn du `seq` mitverfolgst, geht also nichts verloren und nichts kommt doppelt. `watchRun` im Dart SDK erledigt das für dich, mit Backoff.

::: details Apps: Supabase Realtime
Die Casama-App bekommt Live-Ereignisse stattdessen über Supabase Realtime (privates Topic `run:<run id>`) und füllt Lücken aus `GET /v1/runs/{id}/events?after_seq=`. Für Skripte und Server ist SSE die einfachere Wahl.
:::

### Freigaben

Wartet ein Durchlauf auf ein `approval.requested`-Ereignis, gibt eine Person mit Zugriff ihn frei oder lehnt ihn ab:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` ist `approved` oder `denied`; füge `"always_allow": true` hinzu, damit für dieses Tool bei diesem Bot nicht mehr gefragt wird. Eine Ablehnung lässt nur diesen Schritt scheitern, und der Bot macht weiter. Freigaben für den Admin-Bot (Tools namens `admin.*`) brauchen eine normale angemeldete Sitzung eines Instanz-Inhabers und können nicht dauerhaft erlaubt werden ([der Admin-Bot](/guide/workspaces#the-admin-bot)); `GET` und `PUT /v1/admin/admin-bot` lesen und setzen, welcher Bot das ist. `GET /v1/approvals?org_id=...&status=pending` listet, was wartet. Wie das Risiko entscheidet, was nachfragt, steht unter [Autonomie und Freigaben](/guide/autonomy).

### Einen Durchlauf abbrechen

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

Die API antwortet mit 202 und dem Durchlauf, und der Worker stoppt ihn (und alle Helfer-Durchläufe, die er gestartet hat) innerhalb von etwa zwei Sekunden. Der Durchlauf endet dann mit einem `run.cancelled`-Ereignis. Einen bereits beendeten Durchlauf abzubrechen führt zu 409 `run_finished`.

## Die Bibliothek

Alles, was Bots erstellen und du wieder öffnen kannst (Seiten, Bilder, Videos, Audio, Dokumente und aufbewahrte Dateien), ist ein **Werk** und steht in der Bibliothek. Liste die Werke eines Workspace auf, die neuesten zuerst:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtere mit `kind` (`page`, `image`, `video`, `audio`, `document` oder `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` oder einem Suchbegriff in `q`. `sort=opened` listet, was du zuletzt geöffnet hast. `limit` liegt zwischen 1 und 100 (Standard 40).

Ein einzelnes liest du mit `GET /v1/creations/{id}`. Seine Bytes kommen von `GET /v1/creations/{id}/content` (Bilder, Videos und Audio; ein Byte-Bereich wird unterstützt), sein Kartenbild von `/cover`, wenn `has_cover` true ist, und das PDF eines Dokuments von `/preview`, wenn `has_preview` true ist.

Mit `PATCH` änderst du, wer es sehen kann:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` ist `private`, `workspace` (alle Mitglieder) oder `public` (alle mit dem Link). Der öffentliche Link steht nur in dieser einen Antwort in `public_url`; wird das Werk erneut öffentlich gemacht, gibt es einen neuen Link, und der alte funktioniert nicht mehr. Dasselbe `PATCH` benennt es um (`title`), heftet es an (`pinned`) oder ordnet es einem Projekt zu (`project_id`). `DELETE` blendet es sofort aus, und `POST /v1/creations/{id}/restore` holt es innerhalb von 30 Tagen zurück.

Ein öffentlicher Link öffnet eine schreibgeschützte Ansicht unter der Seiten-Adresse des Servers, ohne Skripte. Bilder, Videos, Audio und PDFs werden auf der Seite angezeigt; jede andere Datei wird stattdessen heruntergeladen.

## Einen Chat exportieren oder teilen

Lade einen Chat als Markdown (Standard) oder JSON herunter. Er enthält nur, was du sehen kannst:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Erstelle einen öffentlichen, schreibgeschützten Link dazu:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Nur die Person, die den Chat begonnen hat, oder jemand, der seinen Bot verwaltet, kann ihn teilen. Erneutes Teilen ergibt einen neuen Link; `{"public": false}` schaltet den Link ab und gibt `{"url": null}` zurück. Ein Chat mit persönlichen Daten von einem Gerät antwortet mit 409 `chat_private`.

## Reaktionen

Reagiere wie in der App mit einem Emoji auf eine Nachricht. Eine Reaktion pro Person und Nachricht: Ein anderes Emoji ersetzt deins.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` auf denselben Pfad nimmt deine zurück. `GET …/messages/$MESSAGE/reactions` listet jede Reaktion mit Namen und Bild der Person oder des Bots. Jede Nachricht in `GET /v1/conversations/{id}/thread` trägt ihre `reactions`, nach Emoji gruppiert, die häufigsten zuerst; `users` enthält die ersten 20 Personen.

Eine Reaktion startet nie einen Durchlauf; der Bot sieht sie, wenn er das nächste Mal im Chat arbeitet. Fehler: 400 `invalid_emoji`, wenn der Text nicht genau ein Emoji ist, 400 `not_reactable` bei Tool-Schritten und anderen Nachrichten, die Menschen nicht lesen, 404 `message_not_found` und 429 `rate_limited` bei mehr als 60 Änderungen pro Minute. Apps, die einen Chat beobachten, bekommen einen `message_reaction`-Broadcast auf seinem Realtime-Topic.

## Orientierung

Die [API-Referenz](/api/) gruppiert Endpunkte nach Tags. Die wichtigsten Gruppen:

| Bereich | Pfade |
| --- | --- |
| Workspaces, Mitglieder, Einladungen, Einstellungen | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Bots und ihr Gedächtnis | `/v1/bots`, `/v1/bots/{id}/...` |
| Chats und Durchläufe | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Routinen, Tickets, Beobachtungen | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Computer | `/v1/computers`, `/v1/local-devices` |
| Die Bibliothek und Seiten | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Verbindungen und Modellschlüssel | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Skills und Plugins | `/v1/skills`, `/v1/plugins` |
| Nutzung und Abrechnung | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Instanz-Inhaber | `/v1/admin/...` |

## Schritt für Schritt: Aus der Shell mit einem Bot chatten

Hier kommt alles zusammen, mit `curl` und `jq`. Du brauchst ein Konto auf dem Server und einen Bot, den du nutzen kannst.

**1. Anmelden.**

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

**2. Workspace und Bot finden.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Eine Unterhaltung beginnen.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Eine Nachricht senden.** Die API antwortet mit 202 und dem gestarteten Durchlauf.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Die Antwort enthält auch `message_id` und `conversation_id`. Hat der Bot in dieser Unterhaltung schon gearbeitet, ist `joined` `true` und `run_id` ist dieser Durchlauf: Er liest deine Nachricht vor seinem nächsten Schritt.

**5. Den Durchlauf streamen** und die Antwort ausgeben, während sie ankommt:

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

**6. Das Ergebnis prüfen.** `GET /v1/runs/{id}` gibt Status, Tokens, Kosten und etwaige Fehler des Durchlaufs zurück; `GET /v1/conversations/{id}/thread` gibt die Nachrichten der Unterhaltung zurück, die ältesten zuerst.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limits

| Was | Limit |
| --- | --- |
| Anfragen | Standardmäßig 120 pro Minute und Benutzer oder IP-Adresse (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 Zeichen; 24 Stunden aufbewahrt |
| `text` einer Nachricht | 100.000 Zeichen |
| Anhänge pro Nachricht | 10 |
| Durchlauf-Ereignisse pro Seite | 1.000 (Standard 500) |
| Bibliothekseinträge pro Seite | 100 (Standard 40) |
| Chatnachrichten pro Seite | 500 |
| Neue öffentliche Bibliothekslinks | 20 pro Workspace und Tag |
| Bots in einem Gruppenchat | 10 |

## Siehe auch

- [API-Referenz](/api/): alle Endpunkte und Schemas
- [Dart SDK](/develop/sdk): ein typisierter Client mit Anmeldung und `watchRun`
- [CLI](/develop/cli): dieselbe API aus deinem Terminal
- [Webhooks](/develop/webhooks): Routinen aus anderen Diensten starten
- [Agent-zu-Agent (A2A)](/develop/a2a): Bots mit Workspace-API-Schlüsseln aufrufen
- [Gehostetes MCP](/guide/mcp): Bots aus KI-Apps nutzen
