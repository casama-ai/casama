# API HTTP

Wszystko, co robią aplikacje Casama, przechodzi przez jedno API HTTP i ty też możesz je wywoływać: ze skryptu powłoki, z usługi backendowej lub z własnej aplikacji. Ta strona opisuje to, co mają wspólnego wszystkie żądania (uwierzytelnianie, błędy, limity zapytań, idempotencję), oraz jak śledzić pracę bota na żywo. Wszystkie punkty końcowe i schematy znajdziesz w [dokumentacji API](/api/).

Trasy są zdefiniowane raz, jako schematy Zod w `packages/contracts`, a dokument OpenAPI jest z nich generowany. Dzięki temu dokumentacja, klient Dart i serwer nie rozjadą się.

## Bazowy adres URL i wersjonowanie

Użyj adresu API swojego serwera, na przykład `https://casama.example.com`. Każda trasa leży pod `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Ścieżka | Czym jest |
| --- | --- |
| `/v1/...` | API |
| `/openapi.json` | Dokument OpenAPI 3.1 dla tego serwera |
| `/docs` | Interaktywna dokumentacja wygenerowana z tego dokumentu |
| `/healthz` | `{"status":"ok"}`, gdy proces działa |
| `/readyz` | 200, gdy baza danych i inne zależności odpowiadają, 503, gdy nie |

Prefiks `/v1` zmienia się tylko przy zmianach łamiących zgodność. W obrębie `/v1` nowe pola, punkty końcowe i typy zdarzeń mogą pojawiać się w dowolnej chwili, więc ignoruj pola, których nie znasz. Wersja serwera jest w `api_version` z `GET /v1/config` i w `info.version` dokumentu `/openapi.json`.

## Konfiguracja publiczna

`GET /v1/config` nie wymaga logowania. Mówi klientowi wszystko, czego potrzebuje poza adresem API:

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

| Pole | Znaczenie |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Gdzie i jak się zalogować (zobacz niżej) |
| `billing_enabled` | Czy na tym serwerze obowiązują plany i paywalle |
| `default_models` | Domyślny identyfikator modelu dla każdego dostawcy modeli |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` lub `max` |
| `signup_proofs` | Dowody, które musi mieć nowe konto, jeśli jakieś są: `app_check`, `pow` |
| `chatgpt_sign_in` | Czy można tu połączyć plan ChatGPT |
| `wallpapers_enabled` | Czy dostępne jest wyszukiwanie zdjęć tapet |
| `trace_url_template` | Gdzie otwiera się ślad uruchomienia, z `{trace_id}` w środku, albo `null` |
| `server_voice` | Funkcje głosowe, które pokrywają klucze serwera: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Identyfikatory klienta Google, które akceptuje Auth, dla okna logowania Google w aplikacjach |
| `sign_in_codes` | Czy ten serwer tworzy kody logowania przez skanowanie (zobacz niżej) |
| `signups_open` | `false`, gdy nie można tu tworzyć nowych kont, więc klient powinien oferować tylko logowanie |
| `signups_by_invitation` | Czy nowe konta są tylko dla adresów e-mail, które zaprosił ktoś z tego serwera. Ma też wartość `true`, gdy włączona jest bramka rejestracji w Casama Cloud |
| `signup_gate` | Tylko gdy bramka Casama Cloud jest włączona: `{ "mode": "invite_only", "waitlist_url": "…" }`. W przeciwnym razie nie występuje |

Pola po `default_reasoning_effort` są opcjonalne i na niektórych serwerach mogą nie występować.

## Uwierzytelnianie

API przyjmuje **token dostępu Supabase** (JWT) jako token bearer:

```http
Authorization: Bearer eyJhbGciOi...
```

Dostajesz go, logując się na serwerze Supabase Auth podanym w `/v1/config`. Casama nie ma własnego punktu logowania; weryfikuje podpis tokenu i wymaga `aud=authenticated` oraz `role=authenticated`.

### Logowanie e-mailem i hasłem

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

Odpowiedź zawiera `access_token`, `refresh_token` i `expires_in` (sekundy). Wysyłaj token dostępu do Casama. Zanim wygaśnie, wymień token odświeżania na nową parę:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

To standardowe punkty końcowe Supabase Auth, więc działa też każda biblioteka kliencka Supabase. [SDK Dart](/develop/sdk) i [CLI](/develop/cli) obsługują za ciebie logowanie i odświeżanie, w tym kody magic link i logowanie dwuetapowe.

::: tip Logowanie dwuetapowe
Przestrzeń robocza może wymagać logowania dwuetapowego od swoich właścicieli i administratorów. Token z logowania samym hasłem nadal działa do wszystkiego innego, ale działania administracyjne w tej przestrzeni odpowiadają 403 z kodem `mfa_required`, dopóki nie zweryfikujesz drugiego składnika (sesja `aal2`).
:::

### A klucze API przestrzeni roboczej?

Klucze API przestrzeni roboczej (`ksk_...`, tworzone przez administratorów w ustawieniach przestrzeni) nie działają na `/v1`. Służą do [hostowanego punktu końcowego MCP](/guide/mcp) i do wywołań [agent-to-agent](/develop/a2a). W skryptach wywołujących REST API zaloguj się jako osoba (dobrze sprawdza się osobne konto) i odświeżaj token, jak pokazano wyżej.

### Punkty końcowe bez tokenu

Kilka punktów końcowych nie wymaga tokenu bearer:

- `GET /v1/config`, `GET /v1/app-config` ([zdalne ustawienia aplikacji](/self-hosting/operations#remote-app-settings) właściciela) i `GET /v1/signup/challenge`
- `GET /v1/join/preview` i `GET /v1/referral/preview`, które pokazują, co otwiera zaproszenie, zanim dołączysz
- [trasy listy oczekujących](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, który wymienia zeskanowany kod logowania na jednorazowy token logowania
- `/healthz` i `/readyz`
- przychodzące [webhooki](/develop/webhooks) pod `/hooks/`, które zamiast tokenu sprawdzają podpis

Dwa punkty końcowe WebSocket mają własne tokeny zamiast tokenu bearer: podgląd na żywo komputera (`GET /v1/computers/{id}/stream`, z tokenem z `POST /v1/computers/{id}/stream-session`) i połączenie komputera z aplikacją na pulpicie (`GET /v1/local-computer/connect`).

### Zaloguj inne urządzenie kodem

Gdy `sign_in_codes` ma w `/v1/config` wartość `true`, zalogowany klient może utworzyć jednorazowy kod przez `POST /v1/auth/pairing-codes` i pokazać go jako kod QR. Drugie urządzenie wysyła zeskanowany kod na `POST /v1/auth/pairing-codes/redeem` i dostaje jednorazowy token logowania. Aplikacje używają tego do zalogowania telefonu na serwerze, z którym łączą się przez [Casama Link](/guide/casama-link).

## Lista oczekujących (Casama Cloud)

Casama Cloud może przyjmować nowe konta tylko na zaproszenie. Poniższe trasy istnieją tylko tam. Serwer bez listy oczekujących, na przykład hostowany samodzielnie, odpowiada na każdą z nich 404 `waitlist_off`. Gdy bramka jest włączona, `GET /v1/config` zawiera `signup_gate` i `signups_by_invitation: true`.

Bez logowania. Pierwsze dwie wymagają rozwiązanej zagadki rejestracyjnej (zobacz `GET /v1/signup/challenge`):

| Trasa | Co robi | Błędy |
| --- | --- | --- |
| `POST /v1/waitlist` | Dodaje adres e-mail do listy oczekujących. Nie wysyła e-maila. Odpowiada tak samo dla każdego adresu | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Przypisuje kod zaproszenia do adresu e-mail, który może wtedy zarejestrować się dowolną metodą logowania. Przyjmuje `email` albo zamiast niego token ID Apple lub Google (niżej) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503, gdy nie da się pobrać kluczy Apple lub Google |
| `GET /v1/invites/preview?code=` | Mówi, czym jest kod zaproszenia i czy zostało jeszcze jakieś zaproszenie | 404, 429 |
| `POST /v1/waitlist/leave` | Zdejmuje adres z listy oczekujących, z tokenem z e-maila „You're in” | 400, 404, 429 |

Kodem jest 6-znakowy kod członka, kod kampanii, jednorazowy kod z e-maila „You're in” (`XXXX-XXXX`, wystarcza na jeszcze jeden adres) lub link z zaproszeniem. `kind` w odpowiedzi to `personal`, `campaign` lub `one_time`.

**Z tokenem ID.** Dla logowania przez Apple i własnego okna logowania Google wyślij token ID zamiast `email`, a adres w środku zostanie wpuszczony. Tak adres Apple „Hide My Email” dostaje zaproszenie. Potem zaloguj się tym samym tokenem.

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

Serwer sprawdza podpis tokenu względem opublikowanych kluczy Apple lub Google, wystawcę, ważność i odbiorcę (jeden z identyfikatorów klienta, które akceptuje Auth: `APPLE_SIGNIN_APP_ID` i `APPLE_SIGNIN_SERVICES_ID` dla Apple, `GOOGLE_AUTH_CLIENT_ID` dla Google). Gdy token zawiera claim `nonce`, wyślij surowy nonce jako `token_nonce`: claim musi być jego SHA-256 w zapisie szesnastkowym, tak jak sprawdza to Auth. Adres Google musi być zweryfikowany.

**Przy rejestracji.** Rejestracja może nieść kod w metadanych użytkownika, a hook rejestracji przypisuje go od razu do adresu rejestracji, tak samo. W supabase-js lub supabase_flutter jest to `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Wykorzystany kod wpisuje adres na listę oczekujących, a rejestracja jest odrzucana ze zwykłym komunikatem. Rejestracja e-mailem nadal wymaga `signup_proof`, a dowód jest sprawdzany, zanim kod zostanie użyty.

Tylko dla właścicieli instancji:

| Trasa | Co robi | Błędy |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Liczby, bramka, ostatni dzień dziennej partii (`stats.last_batch`) i strona wpisów | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Wpuszcza wybrane wpisy albo następnych N. Są wpuszczane w miarę wysyłania ich e-maili „You're in”, nigdy więcej niż dzienny limit | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Wpuszcza adresy ręcznie | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Usuwa wpis. Usunięty adres nie może się już zarejestrować | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Odczytuje bramkę rejestracji | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Włącza lub wyłącza bramkę i ustawia godzinę otwarcia oraz liczby. Pominięte pola zachowują wartość. Zmiana działa w ciągu 15 sekund | 400, 401, 403, 404 |

**Dzienna partia.** Gdy `daily_admit` jest większe od 0, raz dziennie od `batch_hour_utc` (UTC, domyślnie 15) worker wybiera z listy oczekujących do `daily_admit` osób, nigdy więcej, niż pozwala dzienny limit e-maili „You're in” (`daily_emails_max`). Pomija dzień i wysyła właścicielom instancji powiadomienie, gdy poprzedni dzień był intensywny: komputery zajęły w szczycie 7/9 pamięci przeznaczonej dla nich (`COMPUTER_HOST_MEMORY_GB`) albo wydatki na modele z klucza Casama przekroczyły 60% `OPENROUTER_DAILY_CAP_USD` (domyślnie 50). Właściciele nadal mogą wpuszczać osoby ręcznie. | `GET /v1/admin/invite-campaigns` | Wypisuje kody zaproszeń kampanii | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Tworzy kod kampanii z łączną liczbą | 400 `bad_code`, 401, 403, 404, 409, gdy kod już istnieje | | `PATCH /v1/admin/invite-campaigns/{code}` | Zmienia łączną liczbę, daty lub nazwę kodu albo go wyłącza | 400, 401, 403, 404 |

## Błędy

Błędy używają szczegółów problemu [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), z typem zawartości `application/problem+json` i stabilnym `code`, po którym możesz dopasowywać:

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

| Pole | Znaczenie |
| --- | --- |
| `code` | Stabilny, czytelny dla maszyn. Dopasowuj po nim, a nie po `title` czy `detail`. |
| `status` | Status HTTP, powtórzony |
| `title` | Standardowa nazwa statusu |
| `detail` | Zdanie dla ludzi. Może się zmienić. |
| `instance` | Ścieżka żądania |
| `errors` | Dla `validation_failed`: jeden wpis na każde błędne pole, z jego `path` zapisaną po kropkach |

Typowe kody:

| Status | Kod | Kiedy |
| --- | --- | --- |
| 400 | `validation_failed` | Treść, zapytanie lub ścieżka nie pasowały do schematu |
| 401 | `unauthorized` | Brak tokenu bearer na trasie, która go wymaga |
| 401 | `invalid_token` | Token jest zniekształcony, wygasł albo nie jest tokenem użytkownika |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Osiągnięto limit planu (tylko gdy rozliczenia są włączone) |
| 402 | `out_of_credits` | W przestrzeni roboczej skończyły się kredyty, więc komputer się nie uruchomi (tylko gdy rozliczenia są włączone) |
| 403 | `forbidden` | Jesteś zalogowany, ale nie masz zgody na to działanie |
| 403 | `mfa_required` | Przestrzeń robocza wymaga do tego logowania dwuetapowego |
| 403 | `email_unverified` | Potwierdź adres e-mail przed uruchomieniem komputera |
| 403 | `workspace_suspended` | Właściciel instancji zawiesił tę przestrzeń roboczą |
| 403 | `computer_forbidden` | Pliki komputera osobistego są tylko dla jego właściciela i botów, którym na to zezwolił |
| 404 | `not_found` | Nie ma takiej trasy |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | Ta rzecz nie istnieje albo jej nie widzisz |
| 409 | `run_finished` | Próbowano anulować uruchomienie, które już się skończyło |
| 409 | `device_offline` | Aplikacja na pulpicie komputera osobistego nie jest połączona |
| 409 | `chat_private` | Czatu z danymi osobistymi z urządzenia nie można udostępnić publicznie |
| 422 | `idempotency_key_reused` | `Idempotency-Key` użyto dla innego żądania |
| 429 | `rate_limited` | Zbyt wiele żądań; zobacz `Retry-After` |
| 429 | `too_many_links` | Przestrzeń robocza wykorzystała dzienną liczbę publicznych linków do Biblioteki |
| 500 | `internal_error` | Błąd serwera. Spróbuj później; serwer go zapisał w logach. |
| 503 | `computer_unavailable` | Nie udało się połączyć z komputerem bota (zatrzymuje się, budzi lub restartuje). Spróbuj za chwilę. |
| 503 | `capacity_full` | Serwer nie ma teraz miejsca na uruchomienie kolejnego komputera. Spróbuj za kilka minut. |

Każda odpowiedź niesie nagłówek `x-request-id`. Wyślij własny `x-request-id`, aby powiązać żądanie ze swoimi logami, i podaj go, zgłaszając problem.

## Limity zapytań

Żądania do `/v1/*` i `/hooks/*` są limitowane na minutę, na zalogowanego użytkownika (albo na adres IP klienta bez tokenu). Domyślnie to 120 żądań na minutę; osoby hostujące samodzielnie zmieniają to przez `RATE_LIMIT_PER_MINUTE`.

Po przekroczeniu limitu API odpowiada 429 z kodem `rate_limited` i nagłówkiem `Retry-After` w sekundach. Poczekaj tyle i spróbuj ponownie.

Okno to stała minuta trzymana w pamięci procesu API, więc serwer z kilkoma procesami API liczy każdy osobno. Ścieżki [Casama Link](/guide/casama-link) pod `/link/`, które wywołują serwery hostowane samodzielnie, mają dziesięciokrotnie wyższy limit.

## Klucze idempotencji

Błędy sieci się zdarzają. Aby ponowić `POST`, `PUT`, `PATCH` lub `DELETE` bez wykonania go dwa razy, wyślij nagłówek `Idempotency-Key` z wartością generowaną raz na działanie (dobrze działa UUID):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Pierwsza odpowiedź, która nie jest błędem serwera (status poniżej 500), jest zapisywana, a ponowienie z tym samym kluczem dostaje z powrotem ten sam status i treść, z nagłówkiem `idempotent-replayed: true`.
- Klucze należą do zalogowanego użytkownika i są przechowywane przez 24 godziny.
- Użycie klucza dla innej metody lub ścieżki zwraca 422 `idempotency_key_reused`.
- Klucze mają do 255 znaków; dłuższy zwraca 400 `validation_failed`. Żądania bez tokenu i żądania `GET` ignorują ten nagłówek.

## Listy i paginacja

Większość punktów końcowych z listami zwraca wszystko, co możesz zobaczyć, w jednej odpowiedzi, opakowane w obiekt:

```json
{ "items": [ { "id": "..." } ] }
```

Kilka list jest stronicowanych, każda w sposób, który jej pasuje:

| Lista | Jak stronicować |
| --- | --- |
| Zdarzenia uruchomienia (`GET /v1/runs/{id}/events`) | Według numeru kolejnego: `after_seq` i `limit` (zobacz [niżej](#read-events-after-the-fact)) |
| Biblioteka (`GET /v1/creations`) | Według kursora: przekazuj `next_cursor` z odpowiedzi jako `cursor`, aż będzie `null` |
| Wiadomości czatu (`GET /v1/conversations/{id}/thread`) | Bez `limit` cała gałąź. Z `limit` (do 500) najnowsze wiadomości; dodaj `before=<message id>`, aby dostać stronę wcześniejszą |

[Dokumentacja API](/api/) wymienia parametry każdego punktu końcowego.

## Uruchomienia i zdarzenia na żywo

Gdy wysyłasz wiadomość, bot zaczyna **uruchomienie**: jedną porcję pracy, od przeczytania twojej wiadomości do odpowiedzi końcowej. Każdy krok uruchomienia to **zdarzenie**, zapisane po kolei. Możesz je odczytać po fakcie albo śledzić strumieniem, gdy uruchomienie trwa.

### Koperta zdarzenia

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

| Pole | Znaczenie |
| --- | --- |
| `v` | Wersja protokołu, obecnie `1` |
| `run_id`, `bot_id` | Które uruchomienie, który bot |
| `seq` | 1, 2, 3, ... dla każdego uruchomienia, bez luk |
| `ts` | Kiedy się zdarzyło |
| `type` | Typ zdarzenia |
| `payload` | Zależy od `type` |

Ignoruj typy zdarzeń, których nie znasz: nowe są dodawane bez zmiany wersji.

### Typy zdarzeń

Te, które interesują większość klientów:

| Typ | Ładunek | Znaczenie |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Uruchomienie się zaczęło |
| `message.delta` | `message_id`, `text` | Fragment odpowiedzi bota; dołącz `text` |
| `message.completed` | `message_id`, `content` | Odpowiedź jest kompletna; `content` to pełna lista części |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Bot zaczął używać narzędzia |
| `tool.output` | `call_id`, `chunk` | Wynik działającego narzędzia, na przykład polecenia powłoki |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | Narzędzie skończyło |
| `tool.failed` | `call_id`, `error_code`, `message` | Narzędzie zawiodło; uruchomienie zwykle trwa dalej |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Bot czeka, aż ktoś zatwierdzi krok |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` lub `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Bieżące sumy uruchomienia |
| `notice` | `code`, `message` | Coś, o czym osoba powinna wiedzieć w związku z uruchomieniem |
| `run.completed` | `final_message_id` | Zakończone. Ostatnie zdarzenie. |
| `run.failed` | `error_code`, `message` | Nie powiodło się. Ostatnie zdarzenie. |
| `run.cancelled` | `cancelled_by` | Anulowane. Ostatnie zdarzenie. |

Inne, które możesz zobaczyć: `secret.requested` i `secret.resolved` (bot poprosił o sekret), `takeover.requested` i `takeover.resolved` (bot poprosił osobę o przejęcie kontroli nad swoim komputerem), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` i `subrun.completed` (praca przekazana pomocnikowi), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (serwer na komputerze osoby wymaga jej zalogowania), `mcp.question` i `mcp.question_resolved` (podłączony serwer MCP o coś zapytał osobę; odpowiedz przez `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (interaktywna karta w czacie) oraz `screen.pointer` (miejsce na ekranie własnego komputera bota, w które zaraz kliknie lub wpisze tekst: `x` i `y` na obrazie o szerokości `width` i wysokości `height`, wysyłane tuż przed krokiem, do rysowania kursora nad ekranem). [Dokumentacja API](/api/) zawiera każdy ładunek jako schemat (`RunEvent`).

### Odczyt zdarzeń po fakcie

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (domyślnie 0) zwraca zdarzenia z wyższym `seq`. `limit` wynosi od 1 do 1000 (domyślnie 500). Aby stronicować, wywołaj ponownie z `after_seq` ustawionym na ostatni `seq`, który dostałeś. `run_status` to bieżący status uruchomienia: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` lub `cancelled`.

### Strumień zdarzeń na żywo (SSE)

Wyślij `Accept: text/event-stream` na ten sam punkt końcowy, aby dostać strumień [server-sent events](https://html.spec.whatwg.org/multipage/server-sent-events.html):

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

- Strumień najpierw wysyła wszystkie zapisane zdarzenia po `after_seq`, a potem zdarzenia na żywo w miarę ich występowania.
- Każde `run_event` ma `seq` zdarzenia jako SSE `id`.
- Gdy nic się nie dzieje, co 15 sekund przychodzi zdarzenie `ping`. Zignoruj je.
- Serwer zamyka strumień po `run.completed`, `run.failed` lub `run.cancelled`. Jeśli uruchomienie już się skończyło, dostajesz zapisane zdarzenia, a potem strumień się zamyka.

**Ponowne łączenie.** Jeśli połączenie spadnie, połącz się ponownie z nagłówkiem `Last-Event-ID` ustawionym na ostatni przetworzony `seq` (albo z `?after_seq=`). Dostaniesz dokładnie te zdarzenia, które ominąłeś. Zdarzenia są zapisywane, zanim zostaną wysłane, więc nic nie ginie i nic nie jest wysyłane dwa razy, jeśli śledzisz `seq`. `watchRun` z SDK Dart robi to za ciebie, z wydłużanymi przerwami.

::: details Aplikacje: Supabase Realtime
Aplikacja Casama dostaje zdarzenia na żywo przez Supabase Realtime (prywatny temat `run:<run id>`) i uzupełnia luki z `GET /v1/runs/{id}/events?after_seq=`. SSE jest prostszym wyborem dla skryptów i serwerów.
:::

### Zatwierdzenia

Gdy uruchomienie czeka na zdarzenie `approval.requested`, osoba z dostępem zatwierdza je lub odrzuca:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` to `approved` lub `denied`; dodaj `"always_allow": true`, aby przestać pytać o to narzędzie dla tego bota. Odrzucenie przerywa tylko ten krok, a bot działa dalej. Zatwierdzenia bota administratora (narzędzia o nazwach `admin.*`) wymagają zwykłej sesji zalogowanego właściciela instancji i nie można ich zawsze zezwalać ([bot administratora](/guide/workspaces#the-admin-bot)); `GET` i `PUT /v1/admin/admin-bot` odczytują i ustawiają, który to bot. `GET /v1/approvals?org_id=...&status=pending` wypisuje to, co czeka. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy), jak ryzyko decyduje o tym, co pyta.

### Anuluj uruchomienie

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

API odpowiada 202 z uruchomieniem, a worker zatrzymuje je (i wszystkie uruchomienia pomocników, które zaczęło) w około dwie sekundy. Uruchomienie kończy się wtedy zdarzeniem `run.cancelled`. Anulowanie uruchomienia, które już się skończyło, zwraca 409 `run_finished`.

## Biblioteka

Wszystko, co tworzą boty i co możesz otworzyć ponownie (strony, obrazy, wideo, dźwięki, dokumenty i zachowane pliki), to **wytwór**, wypisany w Bibliotece. Wypisz wytwory przestrzeni roboczej, od najnowszych:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtruj przez `kind` (`page`, `image`, `video`, `audio`, `document` lub `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` albo wyszukiwane słowo w `q`. `sort=opened` wypisuje to, co otwierano najpóźniej. `limit` wynosi od 1 do 100 (domyślnie 40).

Odczytaj jeden przez `GET /v1/creations/{id}`. Jego bajty pochodzą z `GET /v1/creations/{id}/content` (obrazy, wideo i dźwięk; obsługuje jeden zakres bajtów), jego obraz karty z `/cover`, gdy `has_cover` ma wartość true, a PDF dokumentu z `/preview`, gdy `has_preview` ma wartość true.

Zmień, kto może go zobaczyć, przez `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` to `private`, `workspace` (każdy członek) lub `public` (każdy z linkiem). Publiczny link jest w `public_url` tylko w tej jednej odpowiedzi; ponowne upublicznienie daje nowy link, a stary przestaje działać. Ten sam `PATCH` zmienia nazwę (`title`), przypina (`pinned`) lub przypisuje do projektu (`project_id`). `DELETE` ukrywa go od razu, a `POST /v1/creations/{id}/restore` przywraca go w ciągu 30 dni.

Publiczny link otwiera podgląd tylko do odczytu pod adresem stron serwera, bez skryptów. Obrazy, wideo, dźwięk i PDF-y wyświetlają się na stronie; każdy inny plik jest pobierany.

## Eksport lub udostępnienie czatu

Pobierz czat jako Markdown (domyślnie) lub JSON. Zawiera tylko to, co możesz zobaczyć:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Utwórz do niego publiczny link tylko do odczytu:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Czat może udostępnić tylko osoba, która go zaczęła, albo ktoś, kto zarządza jego botem. Ponowne udostępnienie daje nowy link; `{"public": false}` wyłącza link i zwraca `{"url": null}`. Czat z danymi osobistymi z urządzenia odpowiada 409 `chat_private`.

## Reakcje

Zareaguj na wiadomość jednym emoji, tak jak robi to aplikacja. Jedna reakcja na osobę na wiadomość: inne emoji zastępuje twoje.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` na tej samej ścieżce cofa twoją. `GET …/messages/$MESSAGE/reactions` wypisuje każdą reakcję z imieniem i zdjęciem osoby lub bota. Każda wiadomość w `GET /v1/conversations/{id}/thread` niesie swoje `reactions`, pogrupowane według emoji, od najczęstszych; `users` zawiera pierwszych 20 osób.

Reakcja nigdy nie zaczyna uruchomienia; bot zobaczy ją przy następnej pracy w czacie. Błędy: 400 `invalid_emoji`, gdy tekst nie jest dokładnie jednym emoji, 400 `not_reactable` dla kroków narzędzi i innych wiadomości, których ludzie nie czytają, 404 `message_not_found` oraz 429 `rate_limited` powyżej 60 zmian na minutę. Aplikacje obserwujące czat dostają broadcast `message_reaction` w jego temacie Realtime.

## Orientacja w API

[Dokumentacja API](/api/) grupuje punkty końcowe według tagów. Główne grupy:

| Obszar | Ścieżki |
| --- | --- |
| Przestrzenie robocze, członkowie, zaproszenia, ustawienia | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Boty i ich pamięć | `/v1/bots`, `/v1/bots/{id}/...` |
| Czaty i uruchomienia | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Rutyny, zgłoszenia, obserwacje | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Komputery | `/v1/computers`, `/v1/local-devices` |
| Biblioteka i strony | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Połączenia i klucze modeli | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Umiejętności i wtyczki | `/v1/skills`, `/v1/plugins` |
| Użycie i rozliczenia | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Właściciel instancji | `/v1/admin/...` |

## Przykład krok po kroku: czat z botem z powłoki

Tu wszystko składa się w całość z użyciem `curl` i `jq`. Potrzebujesz konta na serwerze i bota, z którego możesz korzystać.

**1. Zaloguj się.**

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

**2. Znajdź swoją przestrzeń roboczą i bota.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Zacznij rozmowę.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Wyślij wiadomość.** API odpowiada 202 z uruchomieniem, które rozpoczęło.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

Odpowiedź zawiera też `message_id` i `conversation_id`. Jeśli bot już pracował w tej rozmowie, `joined` ma wartość `true`, a `run_id` to to uruchomienie: bot przeczyta twoją wiadomość przed następnym krokiem.

**5. Śledź uruchomienie strumieniem** i wypisuj odpowiedź w miarę jej napływania:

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

**6. Sprawdź wynik.** `GET /v1/runs/{id}` zwraca status uruchomienia, tokeny, koszt i ewentualny błąd; `GET /v1/conversations/{id}/thread` zwraca wiadomości rozmowy, od najstarszych.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limity

| Co | Limit |
| --- | --- |
| Żądania | Domyślnie 120 na minutę na użytkownika lub adres IP (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 znaków; przechowywany 24 godziny |
| `text` wiadomości | 100 000 znaków |
| Załączniki na wiadomość | 10 |
| Zdarzenia uruchomienia na stronę | 1000 (domyślnie 500) |
| Elementy Biblioteki na stronę | 100 (domyślnie 40) |
| Wiadomości czatu na stronę | 500 |
| Nowe publiczne linki do Biblioteki | 20 dziennie na przestrzeń roboczą |
| Boty w czacie grupowym | 10 |

## Powiązane

- [Dokumentacja API](/api/): każdy punkt końcowy i schemat
- [SDK Dart](/develop/sdk): typowany klient z logowaniem i `watchRun`
- [CLI](/develop/cli): to samo API z twojego terminala
- [Webhooki](/develop/webhooks): uruchamiaj rutyny z innych usług
- [Agent-to-agent (A2A)](/develop/a2a): wywołuj boty kluczami API przestrzeni roboczej
- [Hostowany MCP](/guide/mcp): używaj botów z aplikacji AI
