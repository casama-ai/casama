# Konfiguracja

Wszystkie ustawienia instalacji Compose mieszczą się w jednym pliku: `.env`. Instalator zapisuje go przy pierwszym uruchomieniu, z wygenerowanymi sekretami i kilkoma wartościami domyślnymi. Ta strona wymienia każde ustawienie, które możesz tam wpisać, pogrupowane tematami, z wartością domyślną i opisem działania.

`images.env`, obok niego, przypina obrazy uruchamianego wydania; zapisują go instalator i aktualizacje. Ustawienia, które Compose ustawia za ciebie, opisuje [Baza danych i uwierzytelnianie](#database-and-auth).

## Zmiana ustawienia

1. Edytuj `.env`. Używaj jednego `NAME=value` w wierszu. Pusta wartość liczy się jako nieustawiona.
2. Zastosuj:

   ```sh
   casama selfhost up
   ```

   Albo bez CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose odtwarza każdą usługę, której ustawienia się zmieniły. Wszystkie usługi Casama czytają ustawienia tylko przy starcie, więc każda zmiana wymaga tego kroku. `docker compose restart` nie wystarczy: uruchamia kontenery ponownie ze starymi ustawieniami.

::: tip Opcjonalne profile
`casama selfhost up` nie wskazuje żadnego profilu Compose poza `link`, który dodaje, gdy dostęp zdalny jest włączony. Jeśli zmieniono ustawienie dla monitoringu, wyszukiwania, plików PDF stron lub kopii zapasowych, dodaj profil: `docker compose ... --profile monitoring up -d`. Docker Compose czyta też `COMPOSE_PROFILES` z pliku env, więc `COMPOSE_PROFILES=monitoring,web` w `.env` utrzymuje je włączone dla każdego polecenia. Ponowne uruchomienie `./install.sh` samo dodaje profil `backup`, gdy zainstalowano z `--backups`.
:::

Niektóre ustawienia są czytane przez serwer, ale nie przekazywane przez dołączony plik compose. Są wymienione w [Ustawienia zaawansowane](#advanced-settings), razem ze sposobem ich dodania.

## Podstawy i adresy URL

| Nazwa                     | Domyślnie                         | Co robi                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Ustawia instalator            | To, co serwuje Caddy: domena (`casama.example.com`, automatyczny HTTPS) albo `:80` (zwykły HTTP, dla `--local` lub za innym proxy).      |
| `CASAMA_PUBLIC_URL`      | Ustawia instalator            | Adres publiczny, na przykład `https://casama.example.com`. Używany jako adres API, aplikacji i Supabase oraz do przekierowań uwierzytelniania.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | Adres aplikacji internetowej, gdy jest serwowana na własnym hoście (na przykład `https://app.example.com`). Linki w e-mailach i zaproszeniach prowadzą tam, chyba że ustawiono `CASAMA_OPEN_URL`. |
| `CASAMA_OPEN_URL`        | (puste)                         | Strona, która otwiera linki w zainstalowanej aplikacji, a w razie jej braku w aplikacji internetowej (Casama Cloud używa `https://casama.ai/open`). Puste: linki prowadzą do aplikacji internetowej. |
| `HTTP_PORT`              | `80`                            | Port hosta, na którym Caddy nasłuchuje HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Port hosta, na którym Caddy nasłuchuje HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Na czym Caddy serwuje Strony: własna domena (`pages.example.com`, automatyczny HTTPS) albo port.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | Publiczny adres Stron, używany w linkach do stron botów. Ustaw go zgodnie z `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Port hosta, który Caddy publikuje dla Stron.                                                                                                  |
| `CORS_ORIGINS`           | (puste)                         | Dodatkowe źródła internetowe (oddzielone przecinkami), którym wolno wywoływać API z przeglądarki. Adres publiczny jest zawsze dozwolony.                       |
| `CHROME_EXTENSION_IDS`   | Identyfikator Casama dla Chrome         | Identyfikatory rozszerzeń, którym wolno wywoływać API z Chrome lub Edge, oddzielone przecinkami. Domyślnie wpuszcza Casama dla Chrome. Dodaj identyfikator, żeby dopuścić własną kompilację. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Pozwala Casama dla Firefoksa wywoływać API. Firefox nadaje każdej instalacji własny adres, więc nie da się go wymienić po identyfikatorze; `false` go blokuje. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Żądania na minutę do API i webhooków, na zalogowanego użytkownika albo, w razie braku, na adres IP. Punkty końcowe Casama Link dostają dziesięć razy tyle. |
| `UPDATE_CHECK_URL`       | (puste: bez sprawdzania aktualizacji)       | Gdzie konsola administratora sprawdza nowe wydania, w formacie API najnowszego wydania GitHuba.                                         |
| `CASAMA_IMAGE_SERVER` i pozostałe `CASAMA_IMAGE_*` | Z wydania, w `images.env` | Dokładny obraz, z którego działa każda usługa, przypięty skrótem (digest). Aktualizacje je nadpisują. |
| `CASAMA_ENGINE_VERSION`  | Z wydania, w `images.env` | Wersja silnika, którą uruchamiasz.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Jak długo zatrzymujące się API pozwala dokończyć żądania, które obsługuje, zanim się wyłączy.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Gdy wdrożenie najpierw uruchamia nowe API i przekazuje mu pałeczkę (SIGUSR2): jak długo stare nadal obsługuje rozmowy głosowe i telefoniczne.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Jak długo zatrzymujący się worker pozwala dokończyć krok, na którym jest każdy bot; uruchomienia są kontynuowane na następnym workerze.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | Adres, na którym nasłuchują porty HTTP, HTTPS i Stron w Caddy. `--behind-proxy` i `--local` ustawiają `127.0.0.1`; `--lan` ustawia `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (puste: `X-Forwarded-For`)    | Nagłówek, który twój brzeg sieci ustawia z adresem wywołującego, do limitów żądań niezalogowanych. Za Cloudflare to `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (puste: ustawienie domyślne Auth)         | To samo dla limitów logowania Supabase Auth na wywołującego. Za Cloudflare to `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Prefiks stałych nazw kontenerów oraz kontenerów, sieci i wolumenów komputerów botów. Zmień go, żeby uruchomić dwa stosy na jednej maszynie. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | Strona, którą otwiera kod QR do logowania i która przekazuje kod aplikacji. Kod jest po `#`, więc strona nigdy go nie dostaje.           |

**Strony na własnej domenie.** Strony internetowe botów są serwowane z osobnego źródła (origin), żeby skrypty strony nigdy nie dzieliły źródła z Casama. Na publicznym serwerze nadaj im własną nazwę:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Skieruj DNS tej nazwy na serwer; Caddy sam zdobędzie certyfikat.

**Zmiana adresu po instalacji.** Ponowne uruchomienie instalatora nie zmienia adresu. Edytuj te ustawienia razem, a potem uruchom `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Za innym proxy

Jeśli TLS kończy load balancer lub inne odwrotne proxy:

1. Ustaw `CASAMA_SITE=:80`, żeby Caddy serwował zwykły HTTP. Robi to `./install.sh --behind-proxy --domain <name>`.
2. Zostaw `CASAMA_PUBLIC_URL` na publicznym adresie `https://`.
3. Kieruj swoje proxy na port HTTP Caddy (`HTTP_PORT`), razem z upgrade'ami WebSocket.
4. Ustaw `HTTP_BIND=127.0.0.1` (instalator robi to z `--behind-proxy`). Porty publikowane przez Dockera omijają zaporę hosta, więc `0.0.0.0` serwowałoby zwykły HTTP każdemu, kto dotrze do IP serwera.
5. Zostaw port 3478 (UDP i TCP) osiągalny bezpośrednio dla podglądu na żywo i ustaw `TURN_PUBLIC_HOST` (`--turn-host`) na nazwę wskazującą serwer samym DNS-em, nie przez proxy HTTP. Media zostają wewnątrz coturn, więc zakres przekaźnika 49160–49260 nie musi być otwarty.
6. Jeśli proxy to tunel na tej samej maszynie (na przykład Cloudflare Tunnel), każde żądanie dociera do Caddy z adresu samego tunelu. Ustaw `TRUSTED_CLIENT_IP_HEADER` na nagłówek z prawdziwym adresem (`cf-connecting-ip` dla Cloudflare), bo inaczej wszyscy niezalogowani wywołujący dzielą jeden limit żądań.

## Licencja

| Nazwa | Domyślnie | Co robi |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` w pliku compose do własnego serwera | Włącza sprawdzanie licencji. |
| `CASAMA_INSTANCE_ID` | Generowane | Losowy identyfikator tego serwera. Instalator zapisuje go raz; zachowaj go. Twoja licencja jest z nim powiązana. |
| `CASAMA_LICENSE_KEY` | (puste) | Klucz licencji. Aplikacja na komputer zapisuje tu twój klucz osobisty. Klucz ustawiony później w aplikacji lub przez `casama selfhost license` trafia do bazy danych i wygrywa, gdy jest nowszy. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Gdzie serwer odnawia swoją licencję. |

Zobacz [Licencje](/self-hosting/licenses).

## Wygenerowane sekrety

Instalator generuje je przy pierwszym uruchomieniu. Nie edytuj ich na działającym serwerze, chyba że tabela mówi, że to bezpieczne: kilka jest wbudowanych w bazę danych albo w siebie nawzajem.

| Nazwa                     | Czym jest                                                                     | Bezpieczna zmiana?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Hasło do Postgresa i ról usługowych Supabase                           | Nie. Postgres zachowuje hasło, z którym został pierwszy raz uruchomiony.              |
| `WORKER_DB_PASSWORD`     | Hasło do `casama_worker`, roli bazy danych workera z najmniejszymi uprawnieniami       | Tak. Usługa `migrate` ustawia je ponownie przy każdym starcie.                |
| `AUTH_HOOK_SECRET`       | Wspólny sekret hooka rejestracji (`v1,whsec_…`), w Auth i w API         | Tak, jeśli zmienisz go w obu miejscach i zrestartujesz Auth oraz API.      |
| `JWT_SECRET`             | Podpisuje tokeny Supabase                                                          | Nie. Podpisano nim `ANON_KEY` i `SERVICE_ROLE_KEY`.               |
| `ANON_KEY`               | Klucz anon Supabase (JWT)                                                      | Nie                                                                     |
| `SERVICE_ROLE_KEY`       | Klucz service role Supabase (JWT)                                              | Nie                                                                     |
| `SECRET_KEY_BASE`        | Sekret Supabase Realtime                                                     | Nie                                                                     |
| `REALTIME_ENC_KEY`       | Klucz szyfrowania Supabase Realtime                                             | Nie                                                                     |
| `SAML_PRIVATE_KEY`       | Klucz podpisywania SAML w Supabase Auth (RSA, PKCS#1, base64 DER)                     | Nie                                                                     |
| `SUPERVISOR_TOKEN`       | Token API i workera do nadzorcy (16+ znaków)                 | Tak, z pełnym `casama selfhost up`                                   |
| `COMPUTER_TOKEN_SECRET`  | Wyprowadza własne tokeny każdego komputera                                             | Nie. Istniejące komputery przestałyby odpowiadać.                            |
| `EGRESS_CONTROL_TOKEN`   | Token nadzorcy do API sterującego proxy wyjściowego                      | Tak, z pełnym `casama selfhost up`                                   |
| `INTERNAL_TOKEN`         | Wspólny sekret wewnętrznych punktów końcowych API (32+ znaki)                | Tak, z pełnym `casama selfhost up`                                   |
| `TURN_SECRET`            | Wspólny sekret coturn dla krótkotrwałych danych logowania do podglądu na żywo (16+ znaków)   | Tak, z pełnym `casama selfhost up`                                   |
| `SEARXNG_SECRET`         | Własny sekret SearXNG (profil wyszukiwania)                                          | Tak, z pełnym `casama selfhost up`                                   |
| `METRICS_TOKEN`          | Token typu bearer do `/metrics` (16+ znaków)                                   | Tak. Prometheus przejmuje go po restarcie.                           |
| `GRAFANA_ADMIN_PASSWORD` | Hasło `admin` do Grafany (profil monitoringu)                                | Tylko przed pierwszym startem Grafany; potem zmień je w Grafanie.     |

Instalator generuje też `CONTENT_ENCRYPTION_KEY`, chyba że używasz AWS KMS. Zobacz [Klucze szyfrowania](#encryption-keys): tego klucza nie da się zmienić jak pozostałych.

## Baza danych i uwierzytelnianie

Compose podpina je dla API i workera z wygenerowanych sekretów. Ustawiaj je samodzielnie tylko przy niestandardowej konfiguracji.

| Nazwa                        | Domyślnie                       | Co robi                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` albo `worker`. API i worker to ten sam obraz.                                                     |
| `PORT`                      | `8787`                        | Port HTTP API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Na produkcji ustaw `production` (Compose to robi).                                                                |
| `DATABASE_URL`              | Wymagane                      | Adres URL Postgresa z pełnym dostępem, dla API.                                                                    |
| `WORKER_DATABASE_URL`       | Wraca do `DATABASE_URL`  | Adres URL workera z najmniejszymi uprawnieniami (`casama_worker`). Compose buduje go z `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Wymagane                      | Publiczny adres Supabase. Compose używa `CASAMA_PUBLIC_URL`, bo Caddy kieruje `/auth/v1` i pokrewne ścieżki.        |
| `SUPABASE_ANON_KEY`         | Wymagane                      | Klucz anon Supabase. Aplikacje dostają go z serwera.                                                            |
| `SUPABASE_JWT_SECRET`       | (puste: weryfikacja przez JWKS)     | Sekret HS256 Supabase. Gdy nie jest ustawiony, tokeny są sprawdzane według JWKS projektu.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (puste)                       | Potrzebny do administrowania SAML SSO i do kodów logowania (zeskanuj, żeby się zalogować).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Jak sam serwer dociera do Supabase. Compose używa `http://kong:8000`, bo publiczny adres może nie odpowiadać z wnętrza stosu. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | Publiczny adres aplikacji. CORS zawsze go dopuszcza.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Skąd zaczynają się linki w e-mailach, zaproszeniach i udostępnieniach, gdy strona ma przekazać je zainstalowanej aplikacji (D-326). Compose używa `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | Źródło (origin) żądania          | Publiczny adres API, używany w przekierowaniach OAuth, webhookach połączeń telefonicznych i podglądzie na żywo.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Publiczny adres Stron. Compose ustawia go z `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (nieustawione: Strony nie są serwowane)     | Port, na którym proces API serwuje Strony. Compose używa `8790` wewnątrz stosu.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Jak worker dociera do wewnętrznych punktów końcowych API.                                                           |
| `INTERNAL_TOKEN`            | Wyprowadzane z `DATABASE_URL`   | Wspólny sekret wewnętrznych punktów końcowych. Zawsze ustaw losową wartość; na produkcji serwer ostrzega, gdy jej brakuje.  |
| `SERVER_ALARM_TOKEN`        | (nieustawione: trasa wyłączona)            | Token typu bearer dla `POST /hooks/server-alarm`: własny skrypt monitorujący hosta wywołuje nim alert dla właściciela.      |
| `SUPERVISOR_URL`            | (nieustawione: brak komputerów)         | Adres nadzorcy piaskownic. Compose używa `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (nieustawione)                       | Token do nadzorcy.                                                                                      |

## PDF-y Stron

**Eksportuj PDF** na stronie drukuje ją przez Chromium bez pulpitu. Chromium nie utrzyma własnej piaskownicy w zwykłym kontenerze, więc działa we własnym kontenerze (Gotenberg, około 500 MB), który nie ma żadnych sekretów i siedzi w sieci prywatnej tylko z API: bez internetu i bez bazy danych. Strony są drukowane z tego, co wyśle API; adresy zewnętrzne i inne pliki są blokowane.

1. Dodaj `pdf` do `COMPOSE_PROFILES` w `.env` (albo przekaż `--profile pdf`).
2. Ustaw `PDF_RENDERER_URL=http://pdf:3000` w tym samym pliku.
3. Uruchom `docker compose --env-file .env --env-file images.env up -d`.

| Nazwa               | Domyślnie                 | Co robi                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (puste: eksport PDF wyłączony) | Adres pomocniczego kontenera PDF. Compose: `http://pdf:3000`. |

### PDF-y i pliki Word tworzone przez boty

Boty tworzą pliki PDF i Word z tekstu w samym workerze, bez kontenera pomocniczego i bez komputera. Obraz serwera zawiera Noto Sans CJK dla chińskiego, japońskiego i koreańskiego, więc nie ma nic do konfigurowania. Jeśli uruchamiasz workera poza obrazem, zainstaluj Noto Sans CJK (`NotoSansCJK-Regular.ttc` i `NotoSansCJK-Bold.ttc`) i wskaż `CJK_FONT_DIR` na ich folder. Bez nich PDF-y w tych językach są odrzucane z jasnym komunikatem; wszystko inne nadal działa.

| Nazwa           | Domyślnie                          | Co robi                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Folder z kolekcjami Noto Sans CJK.      |

## Linki z zaproszeniem

Linki z zaproszeniem mają postać `<PUBLIC_APP_URL>/join/<token>`. Gdy działa aplikacja internetowa, pokazuje zaproszenie; bez niej Caddy kieruje `/join/*` na małą stronę z API z przyciskiem **Otwórz w Casama**. Żeby linki otwierały zainstalowane aplikacje bezpośrednio, opublikuj pliki linków do aplikacji:

| Nazwa                  | Domyślnie            | Co robi                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (puste: brak pliku)   | Identyfikatory aplikacji iOS (`TEAMID.ai.casama.app`, oddzielone przecinkami) dla `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Pakiet Androida dla `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (puste: brak pliku)   | Odciski SHA-256 certyfikatów podpisujących Androida, oddzielone przecinkami.                       |
| `APP_STORE_URL`       | (puste)            | Strona App Store, do której prowadzi link ze strony zaproszenia.                                                      |
| `PLAY_STORE_URL`      | (puste)            | Strona Google Play, do której prowadzi link ze strony zaproszenia.                                                    |

Aplikacje przejmują linki tylko dla domeny wbudowanej w nie, więc na twojej własnej domenie linki otwierają stronę zaproszenia, której przycisk **Otwórz w Casama** otwiera aplikację i kieruje ją na twój serwer.

## E-mail

Supabase Auth wysyła linki do logowania, potwierdzenia i resetowanie haseł przez SMTP. Casama wysyła zaproszenia przez ten sam serwer SMTP albo przez Resend, gdy ustawiono `RESEND_API_KEY`. E-mail jest opcjonalny: bez niego ludzie logują się hasłem, a zaproszenia zwracają kod do przekazania.

| Nazwa                | Domyślnie                        | Co robi                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (puste: Auth nie wysyła e-maili)   | Twój serwer SMTP.                                                                                     |
| `SMTP_PORT`         | `587`                          | Port SMTP. `465` używa TLS od początku; inne porty wymagają STARTTLS.                                  |
| `SMTP_USER`         | (puste)                        | Nazwa użytkownika SMTP.                                                                                       |
| `SMTP_PASS`         | (puste)                        | Hasło SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (puste)                        | Adres, z którego przychodzą e-maile Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Potwierdza nowe konta bez e-maila. Gdy SMTP działa, ustaw `false`.                                   |
| `RESEND_API_KEY`    | (puste)                        | Klucz Resend do e-maili z zaproszeniami, używany zamiast SMTP. Gdy nie ma żadnego z nich, zaproszenie zwraca kod do przekazania.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Nadawca własnych e-maili Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (puste)              | Klucz Resend, na który własne e-maile Casama przechodzą, gdy serwer SMTP lub `RESEND_API_KEY` zawodzi. E-maile Auth nie mają zapasowej drogi. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Nadawca dla kopii zapasowej. Jego domena musi być zweryfikowana w Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Dokąd prowadzą linki z e-maili Auth, gdy aplikacja nie podała miejsca. Ustaw adres swojej aplikacji internetowej.  |
| `EMAIL_TEMPLATE_*`  | Szablony Casama w jej oprawie graficznej     | Adresy URL szablonów e-maili Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Nadpisz któryś, żeby użyć własnego. |

Linki w e-mailach Auth prowadzą na `<CASAMA_PUBLIC_URL>/auth/v1/verify`, które Caddy kieruje do Auth.

Żeby włączyć potwierdzanie e-maila i linki do logowania:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Rejestracje i listy dozwolonych

| Nazwa                     | Domyślnie                          | Co robi                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (puste: pierwsze konto)       | Adresy e-mail właścicieli instancji, oddzielone przecinkami; dostają konsolę administratora.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` wyłącza nowe rejestracje w Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (puste: każdy)                  | Tylko te adresy e-mail lub domeny mogą się zarejestrować, oddzielone przecinkami: `ana@example.com,@example.org` (`example.org` też działa dla domeny).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (instalator ustawia `true`) | `true` sprawia, że Supabase Auth wywołuje hook rejestracji Casama. Potrzebny do listy dozwolonych i rezerwuje stanowiska licencji przy rejestracji. |
| `SIGNUP_WAITLIST`        | `auto`                           | Lista oczekujących i bramka zaproszeń Casama Cloud. `auto` oznacza tylko tam, gdzie włączone są płatności, czyli w Casama Cloud. Serwer hostowany samodzielnie jej nie rusza i nic się nie zmienia. Twoje własne przełączniki to `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` i `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Dokąd aplikacje i odmowy rejestracji kierują ludzi, żeby dołączyli do listy oczekujących albo wpisali kod. Używane tylko tam, gdzie istnieje lista oczekujących.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Dzienny limit wydatków ustawiony na kluczu OpenRouter Casama Cloud, odbity tutaj. Dzienna partia z listy oczekujących pomija dzień po takim, w którym przekroczono 60% limitu. Używane tylko tam, gdzie istnieje lista oczekujących. |
| `AUTH_HOOK_SECRET`       | (puste)                          | Sekret podpisujący hooka, `v1,whsec_<base64>`. Wspólny dla Auth i API.                                                              |
| `SIGNUP_HOOK_URI`        | Ustawiane przez instalator             | Gdzie Auth wywołuje hooka: `http://host.docker.internal:8787/hooks/auth/before-user-created`, czyli API w prywatnej sieci Dockera `signup-hook`, dla każdej instalacji (serwery sprzed tej sieci używały `https://<domain>/hooks/auth/before-user-created`; `selfhost update` je przenosi). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | Adresy przekierowań, które Supabase Auth akceptuje po zalogowaniu, oddzielone przecinkami. Zostaw domyślne dla aplikacji: iPhone, Mac i Android wracają przez `casama://`, Windows i Linux przez nasłuch na `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SAML SSO w Supabase Auth. Przestrzenie robocze rejestrują swojego dostawcę tożsamości przez API (wymaga licencji biznesowej, która to obejmuje).                    |
| `ABUSE_CONTROLS`         | `auto` (wyłączone na serwerze hostowanym samodzielnie)    | `auto`, `on` albo `off`. Dowody przy rejestracji, zweryfikowany e-mail przed startem komputerów i zawieszanie za nadużycia ruchu wychodzącego. Przeznaczone dla Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` sprawia, że proxy wyjściowe odmawia ruchu pocztowego i kopania kryptowalut z komputerów i to zgłasza.                                          |

Żeby ograniczyć rejestracje do swojego zespołu:

1. Wygeneruj sekret:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Dodaj do `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Uruchom `casama selfhost up`.

Lista dozwolonych dotyczy każdej metody logowania, także Google i Apple. Pozostali widzą „limited to approved email addresses”. Lista dozwolonych bez sekretu hooka odrzuca każdą rejestrację zamiast dopuszczać wszystkich.

::: warning
`SIGNUP_HOOK_URI` musi być pusty, być adresem `https://` albo adresem instalatora `http://host.docker.internal:8787/…`. Każdy inny zwykły adres `http://` uniemożliwia start Supabase Auth, nawet przy wyłączonym hooku.
:::

## Logowanie przez Apple i Google

Ekran logowania oferuje **Kontynuuj z Apple** i **Kontynuuj z Google**. Nowy serwer ma oba wyłączone, więc ludzie logują się e-mailem, dopóki ich nie ustawisz. To konta, którymi ludzie wchodzą do Casama. Klient Google dla Gmaila, Kalendarza i Dysku to osobna konfiguracja, w [Integracjach](#integrations) poniżej.

| Nazwa                     | Domyślnie | Co robi                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` włącza Kontynuuj z Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (puste) | Oddzielone przecinkami. Najpierw identyfikator usługi (Services ID), potem identyfikator aplikacji `ai.casama.app`. Pierwszy służy do przepływu w przeglądarce. Identyfikator aplikacji to systemowe okno na telefonie iPhone i Macu.           |
| `APPLE_AUTH_SECRET`      | (puste) | Sekret klienta Apple, czyli podpisany token. Wygasa w ciągu sześciu miesięcy. Wygeneruj nowy z tego samego klucza, zanim to nastąpi, bo inaczej logowanie w przeglądarce przestanie działać.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` włącza Kontynuuj z Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (puste) | Identyfikator klienta webowego z Google Cloud. Żeby własna kompilacja aplikacji mogła używać okna logowania Google na telefonie iPhone i Macu, dodaj po przecinku jej identyfikator klienta iOS.           |
| `GOOGLE_AUTH_SECRET`     | (puste) | Sekret tego klienta.                                                                                                                                                 |

Apple i Google odsyłają ludzi na `https://<your domain>/auth/v1/callback`. Zarejestruj dokładnie ten adres. W Apple to adres powrotu (return URL) identyfikatora usługi. W Google to autoryzowany URI przekierowania klienta webowego. Jeśli Apple i Google docierają do Auth pod inną nazwą niż `CASAMA_PUBLIC_URL`, ustaw ten pełny adres w `AUTH_CALLBACK_URL`.

1. W koncie Apple Developer włącz Sign in with Apple dla identyfikatora aplikacji `ai.casama.app`. Utwórz identyfikator usługi (Services ID) i klucz. Wpisz identyfikator usługi jako pierwszy w `APPLE_AUTH_CLIENT_IDS`, potem `ai.casama.app`.
2. W Google Cloud utwórz klienta OAuth typu web (nie klienta iOS ani Android) i skopiuj jego identyfikator i sekret.
3. Dodaj wartości do `.env` i uruchom `casama selfhost up`.

Apple wymaga od aplikacji z Sign in with Apple, żeby unieważniały tokeny Apple danej osoby, gdy usuwa ona konto. Daj serwerowi ten sam klucz Sign in with Apple, a tak zrobi: aplikacja przekazuje to, co Apple zwróciło przy logowaniu, a usunięcie konta unieważnia to w Apple.

| Nazwa                       | Domyślnie                | Co robi                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (puste)                | Klucz Sign in with Apple: zawartość pliku `.p8` albo ścieżka. |
| `APPLE_SIGNIN_KEY_ID`      | (puste)                | Identyfikator klucza.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (puste)                | Identyfikator twojego zespołu Apple (team id).                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | Identyfikator aplikacji, którym loguje się okno systemowe.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Identyfikator usługi (Services ID), którego używa logowanie w przeglądarce.                       |

## Klucze dostępu

Ludzie mogą logować się kluczem dostępu (Face ID, odciskiem palca lub blokadą ekranu), gdy dodadzą go w Ustawienia → Klucze dostępu. Na twoim własnym serwerze działa to w przeglądarce, pod twoją domeną. Aplikacje z App Store i Google Play są powiązane z `casama.ai`, więc ukrywają klucze dostępu, gdy są połączone z innym serwerem.

| Nazwa                 | Domyślnie               | Co robi                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` włącza klucze dostępu.                                                               |
| `PASSKEY_RP_ID`      | (puste)               | Twoja domena bez `https://`, na przykład `casama.example.com`. Wymagane, gdy włączone.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Adresy, z których serwowana jest aplikacja internetowa, oddzielone przecinkami, jeśli jest ich więcej niż adres publiczny. |

Klucz dostępu należy do swojej domeny. Zmiana `PASSKEY_RP_ID` później oznacza, że wszyscy muszą dodać swoje od nowa.

iPhone i Mac używają systemowego okna Apple, więc potrzebują `ai.casama.app` na liście identyfikatorów klienta. Android, Windows, Linux i web otwierają przeglądarkę i do tego służy sekret. Zostaw `casama://app/login-callback` (Android) i `http://127.0.0.1:*/auth/callback` (Windows i Linux) w `ADDITIONAL_REDIRECT_URLS`. Jeśli aplikacja internetowa jest serwowana z innego adresu, dodaj też ten adres.

## Modele i AI Gateway

Ludzie dodają własne klucze modeli w aplikacji (Ustawienia → Klucze modeli) albo przez `casama credential add`. Działa każdy punkt końcowy zgodny z OpenAI, także lokalna Ollama. Te ustawienia zmieniają wartości domyślne dla całego serwera.

| Nazwa                        | Domyślnie            | Co robi                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Model domyślny dla nowych botów w OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Model domyślny dla nowych botów w OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` albo `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Boty z większą liczbą narzędzi niż ta ładują resztę na żądanie. `0` to wyłącza.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (włączone)        | `auto`, `on` albo `off`. Pozwala używać planu ChatGPT zamiast klucza API. Każdy plan służy tylko swojemu właścicielowi. `auto` jest włączone, chyba że włączone są płatności. Zobacz [Połącz plan ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Ile uruchomień jeden worker przetwarza naraz. Zobacz [Skalowanie](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Ile z tych uruchomień może mieć naraz jedna przestrzeń robocza; jej pozostałe uruchomienia czekają na swoją kolej. `0` wyłącza limit. |
| `AI_GATEWAY_URL`            | (puste)            | Przesyłaj wywołania modeli przez Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (puste)            | Token uwierzytelnionej bramki, wysyłany jako `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (puste)            | Klucz Google AI dla całego serwera: korzystają z niego rozmowy na żywo w przestrzeniach roboczych bez własnego klucza Gemini lub OpenAI. Za te wywołania płacisz Google. |
| `LIVE_CALL_RELAY`           | `on`               | `on` albo `off`. Przy włączonych płatnościach rozmowy na żywo opłacane z kredytów idą przez API (`PUBLIC_API_URL`), które rozlicza to, co zgłasza Gemini, a nie to, co zgłasza aplikacja. Bez płatności albo przy `off` aplikacja łączy się z Gemini bezpośrednio. |

Gdy ustawiono `AI_GATEWAY_URL`, wywołania dla kluczy OpenAI, Anthropic, Google, xAI i OpenRouter idą przez bramkę, co daje pamięć podręczną, logi i limity żądań. Dane logowania z własnym adresem bazowym go zachowują.

**Modele lokalne.** Żeby użyć Ollamy działającej na serwerze, pozwól serwerowi się z nią łączyć przez [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), a potem dodaj ją jako dane logowania zgodne z OpenAI, z adresem osiągalnym z kontenera workera. W Docker Desktop to `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

W systemie Linux użyj zamiast tego adresu LAN hosta (na przykład `http://192.168.1.20:11434/v1`).

Dodaj `--embedding-model embeddinggemma` (po `ollama pull embeddinggemma`), żeby wyszukiwanie w pamięci też działało lokalnie, oraz `--vision-model <name>` dla modelu, który czyta obrazy, ale nie jest rozpoznawany po nazwie. Szczegóły są w [Modelach lokalnych](/guide/bots#local-models).

## Magazyn obiektów

Foldery domowe komputerów są archiwizowane w magazynie obiektów, gdy komputery zasypiają, i tam też trzymane są punkty przywracania. Domyślnie nadzorca zapisuje je na wolumenie Dockera `objects`, który na jednym hoście nie wymaga niczego więcej.

Dla magazynu zgodnego z S3 (SeaweedFS z profilu `s3`, Cloudflare R2, AWS S3 i inne) nadzorca czyta te ustawienia:

| Nazwa                    | Domyślnie                | Co robi                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (system plików)           | `s3`, żeby użyć magazynu zgodnego z S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Folder magazynu w systemie plików.                                     |
| `S3_BUCKET`             | Wymagane przy `s3`     | Nazwa kubełka (bucket).                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Punkt końcowy, na przykład `http://casama-s3:8333` albo `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (puste)                | Region, na przykład `auto` dla R2.                                   |
| `S3_ACCESS_KEY_ID`      | (puste)                | Klucz dostępu. Profil `s3` tworzy nim też użytkownika SeaweedFS.  |
| `S3_SECRET_ACCESS_KEY`  | (puste)                | Klucz tajny.                                                          |
| `S3_PREFIX`             | (puste)                | Prefiks kluczy wewnątrz kubełka.                                        |
| `S3_CREATE_BUCKET`      | (wyłączone)                  | `true` tworzy kubełek przy starcie.                                  |

::: warning Dołączony plik compose nie przekazuje ich nadzorcy
Do usługi `s3` docierają tylko `S3_ACCESS_KEY_ID` i `S3_SECRET_ACCESS_KEY`. Żeby przełączyć nadzorcę na S3, dodaj ustawienia do `environment:` usługi `supervisor` w pliku compose, jak pokazano w [Ustawieniach zaawansowanych](#advanced-settings). Zmiana magazynu nie przenosi istniejących archiwów, więc zrób to, zanim komputery zasną, albo sam skopiuj zawartość wolumenu `objects` do kubełka.
:::

Z SeaweedFS na tym samym hoście:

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

Potem uruchom to z profilem:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` archiwizuje tylko wolumen `objects`. Przy S3 zrób kopię kubełka narzędziami swojego dostawcy magazynu.

### Pliki Biblioteki

API i worker trzymają drugi magazyn: pliki, które boty przekazują w odpowiedziach, a Biblioteka zachowuje je z ich wersjami, oraz obrazy, filmy i dźwięki w czatach. Domyślnie to wolumen Dockera `library`, zamontowany w `/data/library`. Żeby trzymać go w magazynie zgodnym z S3, ustaw to w `.env`; Compose przekaże to API i workerowi:

| Nazwa                            | Domyślnie         | Co robi                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (system plików)    | `s3`, żeby użyć magazynu zgodnego z S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Folder magazynu w systemie plików.                   |
| `LIBRARY_S3_BUCKET`             | Wymagane przy `s3` | Nazwa kubełka (bucket).                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Punkt końcowy, na przykład adres R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Region.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (puste)         | Klucz dostępu.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (puste)         | Klucz tajny.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Prefiks kluczy wewnątrz kubełka.                      |

Zaplanowany kontener `backup` obejmuje wolumen `library` (`library.tar.gz`). `casama selfhost backup` nie; zobacz [Kopia zapasowa serwera](/self-hosting/operations#back-up-your-server).

## Komputery i piaskownica

Te ustawienia trafiają do nadzorcy. Dostawcy hostowani i ich ustawienia są na stronie [Dostawcy komputerów](/self-hosting/computers).

| Nazwa                 | Domyślnie                 | Co robi                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Pamięć dla każdego nowego komputera, w MB. Swap jest ograniczony do tej samej wartości. API liczy też tyle komputerowi bez zapisanego rozmiaru. |
| `COMPUTER_HOST_MEMORY_GB` | Ustawiane przez instalator | Pamięć, której mogą razem używać wszystkie komputery hostowane, w GB. Start ponad ten limit czeka ze statusem `capacity_full`. Instalator ustawia pamięć maszyny pomniejszoną o 4 GB (co najmniej 2). `0` oznacza brak limitu. Zobacz [Pojemność serwera](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (wyłączone)               | Ile uruchomionych komputerów bez pulpitu trzymać w gotowości, żeby nowy komputer startował od razu. Tylko dostawca Docker.         |
| `SANDBOX_RUNTIME`    | Ustawiane przez instalator    | Środowisko uruchomieniowe Dockera dla komputerów: `runsc` dla gVisor albo puste dla domyślnego Dockera.                                 |

## Sieć i ruch wychodzący

| Nazwa                    | Domyślnie           | Co robi                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (puste)           | Sieci prywatne, z którymi API i worker mogą się łączyć, jako zakresy CIDR oddzielone przecinkami, na przykład `192.168.1.0/24`. Poza tym wszystko prywatne jest blokowane.     |
| `TURN_PUBLIC_HOST`      | Ustawiane przez instalator | Nazwa hosta, której oglądający używają do połączenia z przekaźnikiem TURN. Domena, `localhost` dla `--local` albo adres LAN dla `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Port hosta, na którym publikowany jest przekaźnik TURN, i port podawany oglądającym. „Uruchom Casama na tym komputerze” zmienia go, gdy 3478 jest zajęty.              |
| `TURN_BIND`             | `0.0.0.0`         | Adres, na którym nasłuchuje port TURN. `--local` ustawia `127.0.0.1`; `--lan` ustawia `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` obejmuje wywołania, które serwer wykonuje dla botów i ludzi: punkty końcowe modeli takie jak Ollama, menedżery haseł takie jak Vaultwarden, połączenia, serwery MCP i backendy pamięci. Nie zmienia tego, do czego mogą dotrzeć komputery. Proxy wyjściowe zawsze blokuje dla komputerów adresy prywatne, pętli zwrotnej, link-local (metadane chmury), CGNAT, multicast i zarezerwowane.

## Rozmowy głosowe i telefoniczne

Dzwonienie botów na inne numery przez własne konto Twilio przestrzeni roboczej jest zbudowane, ale na razie wyłączone. Żeby tego spróbować, ustaw `PHONE_CALLS=true` na serwerze (boty dostają narzędzie `voice.call`) i zbuduj aplikację z `--dart-define=PHONE_CALLS=true` (administratorzy zobaczą **Ustawienia przestrzeni roboczej** → **Rozmowy telefoniczne**). Potrzebny jest publiczny adres `https://`, bo Twilio oddzwania na `PUBLIC_API_URL` (Compose ustawia go na `CASAMA_PUBLIC_URL`).

Żeby dzwonić na telefony iPhone przy rozmowach przez PushKit i odświeżać widżety na telefonie iPhone i Macu w chwili zmiany, serwer potrzebuje klucza tokenowego APNs dla pakietu aplikacji:

| Nazwa            | Domyślnie   | Co robi                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (puste)   | Klucz tokenowy APNs: zawartość pliku `.p8`.     |
| `APNS_KEY_ID`   | (puste)   | Identyfikator klucza.                                      |
| `APNS_TEAM_ID`  | (puste)   | Identyfikator twojego zespołu Apple (team id).                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Temat powiadomień VoIP aplikacji.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Identyfikator pakietu (bundle id) aplikacji. Powiadomienia dla widżetów trafiają na `<bundle id>.push-type.widgets`. |

Bez klucza serwer połączony z Casama Cloud wysyła powiadomienia odświeżające widżety przez przekaźnik Casama Cloud, tak jak swoje pozostałe powiadomienia. Powiadomienie mówi tylko, że coś się zmieniło: widżet pobiera potem to, co pokazuje, z twojego serwera. Bez połączenia i bez klucza widżety na telefonie iPhone i Macu nadal odświeżają się według własnego harmonogramu; widżety na Androidzie odświeżają się przez `FCM_SERVICE_ACCOUNT`.

Aplikacje na zegarki (Apple Watch i Wear OS) łączą się z twoim serwerem z własnym kluczem i są logowane przez aplikację na telefonie, bo zegarek nie może poznać adresu twojego serwera. Ich powiadomienia idą tym samym przekaźnikiem. Zobacz [Casama na Apple Watch](/guide/apple-watch).

## Powiadomienia push

| Nazwa                   | Domyślnie   | Co robi                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (puste)   | JSON konta usługi Firebase w jednym wierszu, dla projektu Firebase, z którym zbudowano aplikacje. Nieustawione: brak powiadomień push. |
| `FCM_SENDER_ID`        | (puste)   | Numer tego projektu Firebase (jego sender id). Casama dla Chrome rejestruje się z nim do powiadomień; nieustawione, rozszerzenie sprawdza co minutę, gdy Chrome jest otwarty. |

Powiadomienia push docierają tylko do aplikacji zbudowanych z tym samym projektem Firebase co konto usługi. Bez nich skrzynka w aplikacji nadal pokazuje każde powiadomienie.

Aplikacje z App Store i Google Play są zbudowane z projektem Firebase Casama, więc twój własny klucz nie może do nich dotrzeć. Zamiast tego połącz serwer z Casama Cloud, a dopóki `FCM_SERVICE_ACCOUNT` jest puste, jego powiadomienia i dzwonki rozmów idą tamtędy, za darmo: `casama selfhost remote on` dla serwera na twoim własnym komputerze albo `casama selfhost remote link` dla serwera z własną domeną. Przy włączonych **Prywatnych powiadomieniach** nie zawierają tekstu. Zobacz [Używaj serwera na telefonie](/self-hosting/remote-access#notifications).

## Integracje

| Nazwa                          | Domyślnie   | Co robi                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (puste)   | Twój klient Google OAuth, do połączeń z Gmailem, Kalendarzem i Dyskiem.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (puste)   | Jego sekret.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (puste)   | Twój klient Zoho OAuth, do aplikacji Zoho z jednym logowaniem (Mail, CRM, Desk, Books). Zobacz [Połączenia](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (puste)   | Jego sekret.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (puste)   | Klienci OAuth dla aplikacji, które nie obsługują automatycznej rejestracji, jako JSON według identyfikatora aplikacji: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (puste)   | Klucz Composio dla całego serwera. Aplikacje, których własne logowanie wymaga klienta, którego serwer nie ma (GitHub, Slack, Asana, aplikacje Google bez klienta Google i inne), oferują wtedy **Zaloguj się przez Composio**. Karta Usługi w konsoli administratora może wrócić do własnych kont ludzi. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Dokąd dostawcy odsyłają ludzi po zalogowaniu do aplikacji. Zmieniaj tylko wtedy, gdy dostawcy muszą użyć innego adresu.                                 |
| `SEARXNG_URL`                 | (puste)   | Instancja SearXNG do wyszukiwania w sieci w przestrzeniach roboczych bez własnego klucza wyszukiwania (Brave Search, Tavily, Parallel lub Serper). Darmowa: `./install.sh --search` uruchamia jedną (`http://searxng:8080`). Jej ustawienia muszą dopuszczać wyniki JSON. Zawsze jest próbowana na końcu. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | Własne wyszukiwanie w sieci serwera dla przestrzeni roboczych bez klucza, w kolejności prób; gdy jeden zawiedzie lub nic nie znajdzie, odpowiada następny. Nazwy: `parallel`, `serper`, `deepseek`, `searxng`. Dostawca bez klucza jest pomijany. Odpowiedzi są trzymane przez 6 godzin na przestrzeń roboczą. |
| `PARALLEL_API_KEY`            | (puste)   | Klucz wyszukiwania [Parallel](https://parallel.ai) serwera ($1 za 1000 wyszukiwań). Płaci serwer; użycie pokazuje koszt każdego wyszukiwania. |
| `SERPER_API_KEY`              | (puste)   | Klucz [Serper](https://serper.dev) serwera, wyniki Google ($1 za 1000 wyszukiwań). |
| `DEEPSEEK_SEARCH_API_KEY`     | (puste)   | Klucz API DeepSeek do Search API DeepSeek ($0.75 za 1000). Używany tylko wtedy, gdy `deepseek` jest w `SEARCH_PROVIDER_ORDER`: wyszukiwania trafiają wtedy na serwery DeepSeek w Chinach. |
| `UNSPLASH_ACCESS_KEY`         | (puste)   | Wyszukiwanie zdjęć tapet w Wyglądzie. Bez niego aplikacja oferuje własne wzory i zdjęcia.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | Otwarta galeria motywów, schematów kolorów, tapet, umiejętności, aplikacji, botów startowych, pomysłów na rutyny i sprawdzonych wtyczek. Ustaw `off`, żeby ją wyłączyć; fork może wskazać tu inny adres. Gdy galeria jest nieosiągalna, zostają wbudowane style, umiejętności, aplikacje i boty. |
| `GITHUB_API_TOKEN`            | (puste)                     | Token GitHub do pobierania wtyczek, paczek i umiejętności z GitHuba. Bez niego GitHub pozwala serwerowi na 60 wywołań API na godzinę (Casama czyta publiczne pliki z raw.githubusercontent.com, więc jedno pobranie to kilka wywołań); z nim na 5000. Wystarcza token o szczegółowych uprawnieniach z publicznymi repozytoriami (tylko do odczytu). Własny sekret `GITHUB_TOKEN` przestrzeni roboczej nadal otwiera jej prywatne repozytoria. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (puste)                     | Token bota od @BotFather dla współdzielonego bota Telegram na cały serwer (połączenie i rejestracja jednym dotknięciem z Telegrama). Zobacz [Aplikacje do czatu](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (puste)                  | Losowy sekret (16+ znaków) weryfikujący wywołania webhooka Telegram dla hostowanego bota. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (puste) | Współdzielona aplikacja Discord na cały serwer: ludzie raz logują się przez Discord, a potem piszą do bota w wiadomości prywatnej albo używają `/ask`. Ustaw w API i workerze; worker utrzymuje jedno połączenie Gateway. Zobacz [Aplikacje do czatu](/guide/chat-apps#casama-s-discord-bot) i `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (puste)                  | Zaproszenie na twój serwer Discord, oferowane, gdy bot nie może otworzyć wiadomości prywatnej z kimś, kto nie dzieli z nim żadnego serwera. |
| `EMAIL_SIGNUP_NAME`           | (puste)                     | Część lokalna adresu (na przykład `get`) w twojej hostowanej domenie pocztowej do zaczynania i rozmów przez e-mail. Zobacz [E-mail do Casama](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Maksymalna liczba e-maili konfiguracyjnych i łączących wysyłanych dziennie z adresu `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (puste)                     | Token dostępu strony na Facebooku dla bota Messenger na cały serwer pod `/hooks/messenger/hosted`. Zobacz [Casama w Messengerze](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (puste)                     | Sekret aplikacji Meta weryfikujący `X-Hub-Signature-256` w hostowanych webhookach Messengera. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (puste)                   | Losowy token weryfikacyjny (16+ znaków) do uzgadniania webhooka Meta na `/hooks/messenger/hosted`. |

Karty map w czacie używają kluczy wbudowanych w aplikację podczas kompilacji, nie ustawień serwera; zobacz [Karty map](/develop/contributing#map-cards).

Zarejestruj `https://casama.example.com/oauth/callback` jako URI przekierowania w każdej aplikacji OAuth. Zobacz [Połączenia](/guide/connections).

### Galeria

Ustawienia galerii poza `GALLERY_URL`. Wartości domyślne pasują niemal każdemu serwerowi.

| Nazwa                   | Domyślnie                                    | Co robi |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Czy galeria musi być podpisana. `required`: serwer ufa tylko katalogowi, którego `manifest.sig` zgadza się z kluczem publicznym, a w przeciwnym razie pokazuje galerię jako niedostępną. `optional`: sprawdza podpis, gdy katalog go ma (podpis, który się nie zgadza, nadal czyni galerię niedostępną). `off`: nigdy nie sprawdza. Bez klucza publicznego jest wyłączone. |
| `GALLERY_PUBLIC_KEY`   | (puste)                                    | Klucz publiczny Ed25519 katalogu, base64 z surowych 32 bajtów. Puste: własny klucz Casama dla domyślnego `GALLERY_URL`, żaden dla innego adresu. Ustaw go, gdy podpisujesz własny katalog (`GALLERY_SIGNING_KEY` w jego CI). |
| `GALLERY_SOURCES`      | (puste)                                    | Dodatkowe katalogi obok głównego, oddzielone przecinkami: `url`, `name=url` albo `name=url#<base64 public key>`. Ich pozycje pojawiają się z identyfikatorami takimi jak `team:weekly-review`. Każdy folder jest ułożony jak galeria i sprawdzany tym samym `node gallery/check.mjs`. Jeśli któryś jest nieosiągalny, brakuje tylko jego pozycji. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | Skąd pochodzą liczby „Używane przez 120 osób” przy pozycjach galerii. To publiczne, zbiorcze liczby Casama (nic poniżej 10 osób nie jest pokazywane). `off` je ukrywa. Instalacje na twoim serwerze nie są nigdzie wysyłane. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Gdzie **Prześlij do galerii** otwiera pull requesty (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (puste)                                    | Token GitHub, który może wypychać gałęzie i otwierać pull requesty w tym repozytorium. Puste: **Prześlij do galerii** jest wyłączone na tym serwerze. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Tylko Casama Cloud (płatności włączone): kredyty dla osób, których przesłana pozycja osiąga tyle aktywnych użytkowników, jako JSON (aktywni użytkownicy → kredyty). Każda pozycja przynosi każdy próg tylko raz. `off` wyłącza nagrody. Liczą się tylko osoby z potwierdzonym e-mailem, kontem starszym niż 7 dni i uruchomieniem, które zakończyło się powodzeniem z użyciem pozycji (autor pozycji nigdy się nie liczy), a jeden współtwórca dostaje co najwyżej $110 na miesiąc kalendarzowy (UTC); reszta jest zapisywana i wypłacana w następnym miesiącu. |

Serwer offline może czytać lokalną kopię: wskaż `GALLERY_URL` na folder, który serwujesz, utworzony przez `casama gallery mirror <dir>`, które sprawdza podpis podczas pobierania.

## Rozliczenia

Rozliczenia dotyczą Casama Cloud. Dołączony plik compose ustawia `BILLING_ENABLED=false` dla API i workera, więc nie ma planów Cloud, paywalla ani limitów kredytów, a żadne ustawienia płatności nie mają zastosowania. To, na co pozwala twój serwer, wynika z jego [licencji](/self-hosting/licenses). Ustawienia, których `auto` podąża za rozliczeniami, zachowują zachowanie hostowane samodzielnie: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` i `REFERRALS` zostają wyłączone, a `CHATGPT_SIGN_IN` zostaje włączone.

Darmowe plany i kody podarunkowe (`scripts/comps.sh`, trasy `/v1/admin/comps`) też są częścią rozliczeń: są wyłączone, dopóki właściciel instancji ich nie włączy, a serwer bez rozliczeń nie ma co rozdawać. `COMP_LINK_BASE` (domyślnie `https://casama.ai/g`) to miejsce, na które wskazuje link nowego kodu podarunkowego.

Czas komputera jest zapisywany po koszcie, jaki ponosi ten, kto go uruchamia: E2B i Daytona po opublikowanych cenach, Docker jako udział w serwerze. Zmień ceny przez `COMPUTER_RATES`, jako JSON według dostawcy (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), w USD za vCPU-godzinę i za GB-godzinę: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Stawki zapisane w tabelach kosztów konsoli administratora wygrywają z `COMPUTER_RATES` (zobacz niżej).

### Modele, ceny i listy w konsoli administratora

Właściciel instancji może je zmieniać w konsoli administratora bez wydania i bez restartu (D-373, D-374). Każde otwiera się jako JSON z wbudowanymi wartościami obok, z których można kopiować; zapis sprawdza każdy wiersz i odrzuca całą wartość z listą tego, co jest nie tak, a każdy proces przejmuje zapisaną wartość w ciągu minuty. Pusta wartość oznacza wbudowaną. Wiersz, którego nowszy lub starszy serwer nie potrafi odczytać, jest pomijany, a zamiast niego obowiązuje wartość wbudowana.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Gdzie | Co | Wygrywa z |
| --- | --- | --- |
| Usługi > Katalog modeli | Modele domyślne, małe, testowe i wyróżnione dla każdego dostawcy; wiersze cen i możliwości (dokładny identyfikator albo wyrażenie regularne `pattern`); ceny obrazów dla modeli OpenRouter. Ceny są w USD za milion tokenów (za obraz dla cen obrazów) i odrzucają wartości powyżej $1,000 ($5 za obraz). | Wiersze w kodzie. Ceny zgłaszane przez aktualny cennik dostawcy nadal wygrywają z wierszem; `DEFAULT_MODEL_OPENROUTER` i `DEFAULT_MODEL_OPENAI` nadal wygrywają z domyślnym modelem katalogu. |
| Ceny > Tabele kosztów | Głos (zamiana mowy na tekst za minutę, mowa Gemini za tysiąc znaków, Gemini Live za minutę), ceny tokenów Gemini Live, stawki komputerów według dostawcy, media (obraz, film za sekundę); oraz końcówki domen w sprzedaży i limity zakupów (3 w pierwszym miesiącu przestrzeni roboczej, potem 10 na miesiąc). | Wartości w kodzie; `COMPUTER_RATES` dla komputerów i `CASAMA_DOMAINS_TLDS` dla końcówek (obie są używane, gdy nic nie zapisano). Zapisz `"domain_tlds": null`, żeby do nich wrócić. |
| Usługi > Witryny ochrony przeglądarki | Hosty dodawane do rodzajów ochrony, które są domyślnie wyłączone: `banking`, `health`, `passwords`, `government`. | Nic: tylko dodają. Listy w kodzie są zawsze sprawdzane, a ludzie nadal mogą włączyć dany rodzaj z powrotem. Rozszerzenie Chrome czyta je z `GET /v1/browser-guard` raz na godzinę. |
| Usługi > Limity rozmów | Rozmowy na żywo i dzwonki botów (D-426): `silence_seconds` (60; 20–900) zanim cicha rozmowa zostanie zakończona, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) zanim serwer zakończy rozmowę, której aplikacja przestała wysyłać sygnały życia, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) przed limitem, gdy bot ostrzega osobę, `ring_daily_cap` (3; 0–20, 0 oznacza, że boty nigdy nie dzwonią) dzwonków, które osoba dostaje dziennie, `ring_cooldown_minutes` (30; 0–1440) zanim bot zadzwoni do tej samej osoby ponownie. Także `GET`/`PUT /v1/admin/call-limits` z `{"limits": {...}}`. | Wartości domyślne w kodzie. Wartości spoza zakresu są odrzucane przy zapisie; sygnał życia jest ograniczony do co najwyżej jednej trzeciej `abandoned_seconds`, a ostrzeżenie do co najwyżej połowy najdłuższej rozmowy. Aplikacje przejmują limit ciszy i sygnał życia od następnej rozmowy, którą rozpoczną. |

Zmiana ceny zmienia to, ile kosztuje użycie od tej chwili, a nie to, co już rozliczono. Dostawcy na ekranie kluczy modeli (którzy są oferowani do czatu, a którzy jako inne klucze, w jakiej kolejności i z jaką podpowiedzią) pochodzą z `/v1/config` serwera jako `key_providers`; starsze aplikacje zachowują własną listę.

Podpowiedzi dla wiadomości od bota i konfiguracji nie są w konsoli administratora: to treść galerii, zmieniana przez sprawdzony pull request, z wbudowanym tekstem jako rozwiązaniem zapasowym. Zobacz [Format katalogu galerii](/develop/gallery-format#prompts).

### Ustawienia używane tylko przez Casama Cloud

Serwer je czyta, a plik compose przekazuje większość z nich, ale działają tylko z `BILLING_ENABLED=true`. Na własnym serwerze zostaw je puste.

| Nazwy | Do czego służą |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Płatności w sieci oraz w App Store i Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Kredyty za zaproszenie znajomego |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: kody twórców i prowizje (włączone z płatnościami; Tolt do wypłat) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Zabezpieczenia przed nadużyciami przy rejestracji |
| `CASAMA_LINK_CLOUD` | Udostępnianie Casama Link innym serwerom (domyślnie włączone, gdy płatności są włączone) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Dokąd trafiają wywołania modeli i komputery połączonych serwerów oraz ile kosztują |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Którzy dostawcy OpenRouter obsługują wywołania na `CLOUD_MODEL_UPSTREAM_KEY`. Jeden model sprzedaje wielu dostawców po cenach różniących się kilkukrotnie, a każdy ma własną pamięć podręczną promptów. `price` (domyślnie) próbuje najpierw najtańszego, `throughput` i `latency` układają według szybkości, a `off` zostawia własny rozkład OpenRouter między dostawców. `CLOUD_MODEL_PROVIDERS` to lista tagów dostawców oddzielonych przecinkami, próbowanych przed resztą, w tej kolejności (na przykład `wafer,deepinfra/fp8`). Nie dotyczy to własnego klucza OpenRouter przestrzeni roboczej |
| `CLOUD_MODEL_CHAT_SORT` | Inne sortowanie (`price`, `throughput` lub `latency`) dla kroków modelu w czatach, na które ktoś czeka. `throughput` odpowiadał około 2,4 razy szybciej przy cenie około 3 razy wyższej w naszym teście. Rutyny, wiadomości od bota i praca w tle zostają przy `CLOUD_MODEL_PROVIDER_SORT`. Domyślnie nieustawione: czaty też używają tego sortowania |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Precyzje, w jakich OpenRouter może obsługiwać te kroki czatu. Nieustawione pomija hosty 4- i 6-bitowe (int4, fp4, mxfp4, nvfp4, fp6), których wywołań narzędzi nie testowaliśmy, i zachowuje hosty, które tego nie podają. Lista oddzielona przecinkami (na przykład `fp8,bf16`) ją zastępuje; `off` dopuszcza każdą. Nie dotyczy to rutyn ani pracy w tle |
| `CLOUD_MODEL_SMART` | Mocniejszy model dla pojedynczego wywołania modelu, gdy uruchomienie utknęło: ten sam krok zawiódł dwa razy z rzędu albo dwa kroki z rzędu trzeba było przekazać człowiekowi. Potem uruchomienie wraca do własnego modelu. Używają go tylko uruchomienia na współdzielonym kluczu OpenRouter serwera z modelem domyślnym, nigdy z własnym kluczem ani wybranym modelem przestrzeni roboczej. Model musi być dozwolony na tym kluczu OpenRouter (klucz z listą dozwolonych modeli go odrzuca, a wywołanie wraca do własnego modelu uruchomienia). Domyślnie nieustawione: wyłączone |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | Strefa i konto Cloudflare, które przechowują adresy i tunele połączonych serwerów |
| `CASAMA_LINK_SIGN_IN_URL` | Gdzie administrator przestrzeni roboczej zatwierdza kod połączenia (domyślnie `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Usuwanie tuneli serwerów, które przestały się zgłaszać (`off`, `dry-run` albo `on`; po 14 dniach) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Kiedy właściciele instancji dostają ostrzeżenie o liczbie tuneli i rekordów DNS (700 tuneli, 200 rekordów) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Przekaźnik podglądu na żywo poza komputerem (usługa TURN Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Płatna odsprzedaż danych przez Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Pomoc i wsparcie: dokąd trafiają wiadomości z aplikacji (domyślnie support@casama.ai, wysyłane przez twoje ustawienia e-mail) oraz darmowy asystent wsparcia, który działa na `CLOUD_MODEL_UPSTREAM_KEY` (model, dzienny limit wydatków $10, 60 wiadomości na osobę dziennie, dokumentacja, z której się odświeża) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Pomoc Casama na publicznych stronach internetowych, dla niezalogowanych odwiedzających: odpowiada na podstawie dokumentacji, nie widzi żadnego konta. Na produkcji działa tylko z kluczami Cloudflare Turnstile, więc jest wyłączona, dopóki ich nie ustawisz. Jej własny klucz modelu (inaczej `CLOUD_MODEL_UPSTREAM_KEY`), model, dzienny limit wydatków ($5), liczba wiadomości, które może wysłać dziennie adres odwiedzającego (20), oraz strony, którym wolno ją wywoływać |
| `ABUSE_INBOX` | Dokąd trafiają e-mailem zgłoszenia z aplikacji (domyślnie abuse@casama.ai); widać je też w konsoli administratora > Zgłoszenia |
| `WEB_RISK_API_KEY` | Klucz API Google Cloud z włączonym Web Risk API. Publiczne strony i witryny są wtedy sprawdzane także na listach Google z malware i phishingiem, gdy są nowe lub zmienione, oraz co tydzień; strona z listy jest wstrzymywana („Ta strona jest w trakcie sprawdzania”), dopóki jej nie zatwierdzisz albo nie zdejmiesz w konsoli administratora > Zgłoszenia. Darmowe przez pierwsze 100 000 sprawdzeń miesięcznie (potem $0.50 za 1000); worker zatrzymuje się na 95 000 miesięcznie. Nieustawione: działa tylko wbudowane sprawdzanie wzorców phishingu (pole hasła lub karty na stronie młodszej niż 7 dni albo nazwa dużej marki ze słowem o logowaniu w tytule strony) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | E-maile o planach i zakupach (koniec okresu próbnego, nieudana płatność, koniec planu, mało kredytów) oraz krótka seria powitalna. E-maile powitalne i z wskazówkami wychodzą tylko wtedy, gdy ustawiono `EMAIL_POSTAL_ADDRESS`, a każdy ma wypisanie jednym kliknięciem |

## Casama Link

Casama Link łączy twój serwer z przestrzenią roboczą Casama Cloud. Zobacz [Przegląd Casama Link](/guide/casama-link).

| Nazwa                | Domyślnie   | Co robi                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (puste)   | Adres Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (puste)   | Klucz Casama Link serwera (`kcc_...`). Puste: Casama Link jest wyłączone. Serwer zapisuje go raz w swoim Vault, a potem czyta stamtąd. |

Modele Casama Cloud nie potrzebują tych dwóch ustawień. **Ustawienia → Modele → Casama Cloud** (albo `casama selfhost cloud-models on`) zapisuje klucz w samym Vault i nigdy nie restartuje serwera. Bez `CASAMA_CLOUD_URL` serwer używa `CASAMA_LICENSE_SERVER` (domyślnie `https://api.casama.ai`) jako adresu Casama Cloud.

Gdy ustawione są oba:

- powiadomienia idą przez Casama Cloud, gdy klucz może je wysyłać, a `FCM_SERVICE_ACCOUNT` jest puste;
- dostępny jest dostawca komputerów `casama-cloud`, jeśli klucz ma zakres `computers`;
- przestrzeń robocza może dodać klucz modelu OpenRouter, którego adres bazowy to `<cloud>/link/v1/models`, a kluczem jest klucz Casama Link, jeśli klucz ma zakres `models`.

Zobacz [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud).

**Dostęp zdalny.** `casama selfhost remote on` (albo **Używaj na telefonie** w aplikacji na komputer) zapisuje poniższe ustawienia razem z dwoma powyższymi oraz zmienia ustawienia adresu i rejestracji. Nie ustawiaj ich ręcznie; zobacz [Co zostaje ustawione](/self-hosting/remote-access#what-gets-set).

| Nazwa                     | Domyślnie   | Co robi                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: serwer utrzymuje publiczny adres przez Casama Link, działa kontener `connector` (profil Compose `link`), a kontener `turn` przekazuje ruch do przekaźnika Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (puste)   | Identyfikator tego serwera w Casama Cloud. Ten sam identyfikator dostaje ten sam adres.    |
| `CASAMA_LOCAL_URL`       | (puste)   | Adres na komputerze samego serwera, którego jego własna aplikacja nadal używa. |
| `SIGNUP_INVITED_ONLY`    | (puste)   | `true`: konto może założyć tylko adres e-mail z oczekującym zaproszeniem do przestrzeni roboczej. Wymaga hooka rejestracji. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Dokąd kontener `turn` przekazuje komputery botów na potrzeby podglądu na żywo poza komputerem. Musi zgadzać się z przekaźnikiem Casama Cloud. |

Compose ustawia też dla API `CASAMA_LINK_TOKEN_FILE` (`/link/token`, gdzie API trzyma sekret konektora na wolumenie `link`) i `CONNECTOR_URL` (`http://connector:2000`, sprawdzanie gotowości konektora).

## Witryny i domeny

Witryna to strona wystawiona w sieci pod własnym adresem (zobacz [Witryny i domeny](/guide/sites-and-domains)). Witryny serwuje port Stron (`PAGES_PORT`, 8790 w Compose), ten sam proces, który serwuje `PAGES_URL`, wybierając po nazwie hosta żądania.

Adresy witryn są wyłączone, dopóki nie ustawisz domeny witryn:

1. Wybierz domenę używaną tylko dla witryn, nigdy domenę swojej aplikacji ani API: witryna tam mogłaby czytać ciasteczka aplikacji. Na przykład `sites.example.com` albo domena tylko dla witryn.
2. Skieruj rekord wildcard na port Stron: `*.sites.example.com` i `sites.example.com` na serwer (albo na twój tunel lub proxy, które przekazuje je na port 8790), z certyfikatem wildcard. Za Cloudflare Tunnel jedna reguła ingress typu catch-all do `http://api:8790` obejmuje każdy adres.
3. Ustaw `CASAMA_SITES_ZONE=sites.example.com` i zrestartuj API.

| Nazwa                | Domyślnie            | Co robi                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (puste: witryny wyłączone) | Domena witryn. Każda witryna dostaje `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (puste)     | Adres, na który ludzie kierują gołą domenę (`example.com`), gdy podłączają własną domenę. |
| `CASAMA_SITES_SERVER_IPV6` | (puste)     | To samo dla IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: rekord gołej domeny wskazuje na serwer, a domena jest przekierowywana na `www`. `aname`: host DNS ludzi spłaszcza CNAME na gołej domenie (ALIAS/ANAME), a goła domena jest serwowana bezpośrednio. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare i Google | Resolvery DNS-over-HTTPS używane do sprawdzania rekordów podłączonej domeny, oddzielone przecinkami. |

Nazwy `www`, `mail`, `api` i inne zarezerwowane dla serwera nie mogą być zajęte przez witrynę; nie mogą też nazwy zaczynające się od `d-` i 16 znaków, które są zarezerwowane dla podłączonych domen.

### Podłączone domeny

Ludzie mogą wystawić witrynę na własnej domenie, gdy twój serwer potrafi wystawiać certyfikaty dla dowolnej nazwy hosta. Wybierz jedno:

- **Własny brzeg sieci** (`CASAMA_SITES_OWN_EDGE=true`): Caddy ze stosu wystawia certyfikat przy pierwszym otwarciu nazwy, po zapytaniu API (`http://api:8787/internal/tls-ask`), które zgadza się tylko dla adresu działającej witryny albo hosta domeny, dla którego ma dowód. Ten sam przełącznik włącza witrynę catch-all Caddy (`sites-edge-true.caddy`), więc serwuje też adresy z twojej domeny witryn. Porty 80 i 443 muszą docierać do Caddy bezpośrednio, nie przez tunel. Ludzie dodają rekord `A`/`AAAA` na `CASAMA_SITES_SERVER_IPV4`/`IPV6` (albo CNAME na twój host Stron) oraz rekord `TXT`, który dowodzi, że domena jest ich.
- **Cloudflare for SaaS** (trzy ustawienia `CASAMA_SITES_CF_*`): Cloudflare wystawia certyfikaty dla własnych nazw hostów w strefie twojej domeny witryn, a ty nadal używasz tunelu.

| Nazwa                      | Domyślnie   | Co robi                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: twój własny Caddy wystawia certyfikaty (TLS na żądanie).        |
| `CASAMA_SITES_CF_ZONE_ID` | (puste)   | Strefa Cloudflare domeny witryn z włączonym Cloudflare for SaaS.      |
| `CASAMA_SITES_CF_API_TOKEN` | (puste) | Token z uprawnieniami SSL and Certificates: Edit tylko w tej strefie.            |
| `CASAMA_SITES_CF_API_URL` | API Cloudflare | Tylko do testów.                                                 |

Bez żadnego z nich **Użyj własnej domeny** nie jest oferowane. Kupowanie domen przez Casama dotyczy tylko Casama Cloud i na serwerach hostowanych samodzielnie zostaje wyłączone, dopóki nie skonfigurujesz konta u rejestratora (zobacz `docs/DOMAINS-RUNBOOK.md` w repozytorium).

## Telemetria i obserwowalność

| Nazwa                           | Domyślnie                                   | Co robi                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` wysyła raz w tygodniu anonimowe liczby (zobacz niżej).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Dokąd trafia telemetria.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry, jeśli ustawiono `SENTRY_DSN`, w przeciwnym razie PostHog, jeśli ustawiono `POSTHOG_API_KEY`, w przeciwnym razie nic), `sentry`, `posthog` albo `none`. |
| `SENTRY_DSN`                   | (puste)                                   | DSN w protokole Sentry: sentry.io, Sentry hostowany samodzielnie albo GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (puste)                                   | Klucz projektu PostHog dla raportów o błędach (i dla analityki produktu, gdy `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` wysyła zdarzenia produktu i dzienne podsumowania do twojej analityki: PostHog, Google Analytics 4 albo obu (Casama Cloud to włącza). Wymaga kluczy co najmniej jednej z nich. Osoby i przestrzenie robocze, które zrezygnowały, są pomijane. |
| `ANALYTICS_PROVIDERS`          | (każdy dostawca z kluczami)                | Którzy dostawcy dostają zdarzenia produktu: `posthog`, `ga4`, `posthog,ga4` albo `none`. Zostaw puste, żeby używać każdego dostawcy, którego klucze są ustawione. |
| `GA4_MEASUREMENT_ID`           | (puste)                                   | Google Analytics 4 (darmowe): identyfikator pomiaru (`G-…`) strumienia danych webowych dla zdarzeń serwera.                       |
| `GA4_API_SECRET`               | (puste)                                   | Sekret API Measurement Protocol dla tego strumienia (Admin → Strumienie danych → strumień → Sekrety API Measurement Protocol). |
| `GA4_PROPERTY_ID`              | (puste)                                   | Opcjonalne. Numeryczny identyfikator usługi GA4: z ustawieniem poniżej usunięte konto jest kasowane także z GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (puste)                                   | Klucz JSON konta usługi Google z rolą Edytor w tej usłudze, do tych usunięć.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Tag `environment` na zdarzeniach analityki i błędów: `production`, `staging` albo `development`.                       |
| `INTERNAL_EMAILS`              | (puste)                                   | Adresy e-mail twoich własnych i testowych kont, oddzielone przecinkami. Ich zdarzenia są oznaczane jako wewnętrzne (`is_internal` w PostHog, `traffic_type=internal` w Google Analytics), żeby dało się je odfiltrować. Adresy nigdy nie są wysyłane do żadnej z tych usług. |
| `INTERNAL_EMAIL_DOMAINS`       | (puste)                                   | To samo, dla całych domen (`example.com`). Dopasowanie nie rozróżnia wielkości liter.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (puste)                                   | Opcjonalne. Osobisty klucz API PostHog z zakresem zapisu osób: gdy konto jest trwale usuwane, jego osoba i zdarzenia w PostHog też są kasowane. |
| `POSTHOG_PROJECT_ID`           | (puste)                                   | Projekt PostHog, do którego należy powyższy klucz.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | Adres aplikacji PostHog do usuwania osób (twój region albo adres hostowany samodzielnie).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | Adres przyjmowania danych PostHog, dla innego regionu albo PostHog hostowanego samodzielnie.                                               |
| `LOG_LEVEL`                    | `info`                                    | Poziom szczegółowości logów API i workera: `debug`, `info`, `warn` albo `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (puste)                                   | Wysyłaj ślady do kolektora OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (puste)                                   | Adres Langfuse. Gdy ustawione są wszystkie trzy ustawienia Langfuse, uruchomienia wysyłają ślady LLM (przestrzenie robocze mogą zrezygnować).                   |
| `LANGFUSE_PUBLIC_KEY`          | (puste)                                   | Klucz publiczny Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (puste)                                   | Klucz tajny Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Generowane                                 | Token typu bearer do metryk Prometheus pod `/metrics`. Bez niego `/metrics` jest na produkcji wyłączone.                     |

**Telemetria** jest wyłączona, dopóki jej nie włączysz. Z `TELEMETRY=on` worker raz w tygodniu wysyła losowy identyfikator instancji, wersję Casama i dwie liczby: boty i użytkowników aktywnych w ostatnich 7 dniach. Nic więcej: żadnych nazw, e-maili, treści, kluczy ani adresów.

**Analityka produktu** trafia tylko tam, gdzie ją skierujesz. Każdy dostawca włącza się, gdy jego klucze są ustawione; `ANALYTICS_PROVIDERS` wybiera spośród nich w jednym wierszu (na przykład `ga4`, żeby używać tylko Google Analytics, albo `none`, żeby zatrzymać wszystkie, zachowując klucze). GA4 dostaje tylko zdarzenia powiązane z osobą: zdarzenia na poziomie przestrzeni roboczej i dzienne podsumowania zostają w PostHog. Aplikacje zbudowane samodzielnie wysyłają analitykę tylko wtedy, gdy ich `client/config/telemetry.json` wskazuje dostawcę (zobacz README klienta).

**Raporty o błędach** są oczyszczane, zanim wyjdą: treści żądań, nagłówki, ciasteczka i użytkownicy są usuwane, a wartości wyglądające na sekrety i e-maile są zasłaniane. Aplikacje zbudowane samodzielnie mogą też raportować do twojego własnego Firebase Crashlytics z `CRASHLYTICS_ENABLED=true` w `client/config/telemetry.json` (iOS, Android i macOS); podąża to za przełącznikiem aplikacji „Udostępniaj dane o użyciu i raporty o awariach”.

### Który raporter awarii działa

Aplikacja uruchamia jeden raporter awarii naraz (D-417): Sentry, Firebase Crashlytics albo śledzenie błędów PostHog, albo żaden. Dwa naraz walczyłyby o natywne sygnały awarii i rozdzielały tę samą awarię na dwa panele. O tym, co mogą uruchomić twoje aplikacje, decyduje ich kompilacja: Sentry wymaga `SENTRY_DSN`, PostHog wymaga `POSTHOG_API_KEY`, Crashlytics wymaga `CRASHLYTICS_ENABLED=true` i projektu Firebase i działa tylko na iOS, Android i macOS, a `ERROR_REPORTING=none` wyklucza wszystkie.

Możesz przełączać, który z nich działa, bez nowej kompilacji, ze zdalnych ustawień aplikacji w Admin → Ustawienia aplikacji ([Zdalne ustawienia aplikacji](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Klucze to `default` oraz platformy `ios`, `android`, `macos`, `windows`, `linux` i `web`; wartości to `sentry`, `crashlytics`, `posthog` albo `none`. Przy każdym uruchomieniu, zanim wystartuje jakikolwiek raporter, aplikacja wybiera:

1. wartość dla tej platformy, a w razie braku `default`, z ustawień zapisanych przy ostatnim sprawdzeniu;
2. jeśli nie jest ustawiona albo kompilacja nie może jej uruchomić na tej platformie, własne `ERROR_REPORTING` kompilacji (`auto` oznacza Sentry, gdy jest DSN, a w przeciwnym razie PostHog, gdy jest klucz);
3. jeśli kompilacja nie może uruchomić i tego, żaden.

`none` zawsze wyłącza raporty o awariach. Zmiana dociera do aplikacji w ciągu pół godziny i zaczyna działać przy jej następnym starcie; aplikacje, które nie znają tego ustawienia, ją ignorują. Przełącznik „Udostępniaj dane o użyciu i raporty o awariach” nadal wyłącza wybrany raporter. Analityka produktu PostHog nie zależy od tego ustawienia. Oficjalne kompilacje wysyłają symbole awarii do każdego raportera, dla którego są skonfigurowane (scripts/upload-symbols.sh), więc przełączenie nigdy nie zostawia awarii nieczytelnych. Szczegóły dla wsparcia (Ustawienia → Pomoc) pokazują używany raporter.

## Kopie zapasowe i alerty

Czytają je opcjonalne profile `backup` i `monitoring`, nie serwer. Są wyjaśnione w Obsłudze.

| Nazwa | Co robi |
| --- | --- |
| `CASAMA_BACKUPS` | `on`, gdy zainstalowano z `--backups`, więc ponowne uruchomienie instalatora zachowuje profil `backup`. |
| `BACKUP_*` | Gdzie i kiedy kontener `backup` wysyła kopie. Zobacz [Kopie zapasowe poza serwerem](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Dokąd Alertmanager wysyła alerty e-mailem, przez powyższe ustawienia SMTP. Zobacz [Alerty](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Czytane przez `casama selfhost backup` z twojej powłoki, nie z `.env`: odbiorcy age dla `--encrypt`. |

## Magazyn sekretów

Nazwane sekrety botów są domyślnie w Supabase Vault w twojej bazie danych. Administrator przestrzeni roboczej może trzymać je zamiast tego w Infisical, w ustawieniach przestrzeni roboczej → **Gdzie trzymane są sekrety**, z identyfikatorem klienta i sekretem tożsamości maszynowej. Nie ma na to ustawienia serwera. Pozostałe dane logowania Casama (klucze modeli, tokeny połączeń) w obu przypadkach zostają w Vault.

## Klucze szyfrowania

Szyfrowanie w spoczynku zabezpiecza treść wiadomości, zdarzenia uruchomień, wspomnienia, podsumowania, tekst zgłoszeń, strony i wiedzę w Postgresie. Jest domyślnie wyłączone i włączane dla przestrzeni roboczej przez jej właścicieli, gdy serwer ma klucz.

| Nazwa                               | Domyślnie         | Co robi                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (generowane)     | Klucz serwera, który opakowuje klucze przestrzeni roboczych: 32 bajty, base64. `install.sh` tworzy jeden, chyba że ustawiono KMS; zrób jego kopię zapasową. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (puste)         | Starsze klucze w trakcie rotacji, oddzielone przecinkami.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (puste)         | Użyj zamiast tego AWS KMS: identyfikator klucza albo jego ARN.                                                                       |
| `CONTENT_KMS_REGION`               | (puste)         | Region klucza KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (puste)         | Dane logowania AWS do KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (puste)         | Dane logowania AWS do KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (puste)         | Opcjonalny token sesji dla tymczasowych danych logowania.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (wyłączone)    | `on` zapisuje dane zdrowotne tylko dla przestrzeni roboczych z włączonym szyfrowaniem w spoczynku.                                         |

::: danger Zrób kopię zapasową klucza
Bez klucza zaszyfrowanej treści nie da się odczytać. Trzymaj kopię w innym miejscu niż serwer.
:::

**Rotacja klucza serwera:**

1. Wygeneruj nowy klucz przez `openssl rand -base64 32`.
2. Przenieś obecną wartość do `CONTENT_ENCRYPTION_KEY_PREVIOUS`, a nowy klucz wpisz w `CONTENT_ENCRYPTION_KEY`.
3. Uruchom `casama selfhost up`.
4. Poczekaj co najmniej godzinę. Cogodzinna konserwacja workera ponownie opakowuje każdy klucz przestrzeni roboczej, który nadal używa starego klucza serwera. Właściciele mogą też od razu obrócić klucz swojej przestrzeni roboczej w jej ustawieniach.
5. Usuń `CONTENT_ENCRYPTION_KEY_PREVIOUS` i ponownie uruchom `casama selfhost up`.

Rotacja ponownie opakowuje klucze przestrzeni roboczych i klucze „O tobie” osób; nie przepisuje wierszy. Wyszukiwanie nie zajrzy do zapieczętowanego tekstu: wyszukiwanie w pamięci i wiedzy używa wyłącznie osadzeń, które zostają niezaszyfrowane.

**Jeśli baza danych wyciekła:** sama rotacja klucza serwera nie wystarczy, bo kopia bazy plus stary klucz serwera nadal otwierają stare klucze danych. Wymień też klucze danych:

1. Obróć klucz serwera jak wyżej.
2. Jako właściciel instancji wywołaj `POST /v1/admin/encryption/replace-keys`. Wymienia ono klucz danych każdej przestrzeni roboczej i klucz „O tobie” każdej osoby. Właściciel przestrzeni roboczej może zrobić to samo dla jednej przestrzeni przez `POST /v1/orgs/{id}/encryption/replace-key`.
3. Worker w tle szyfruje każdy wiersz ponownie na nowe klucze, po 500 wierszy na kolumnę na minutę. Wiersze są odszyfrowywane i szyfrowane ponownie na serwerze, nigdy w Postgresie, i przez cały ten czas czytają się normalnie. Status szyfrowania przestrzeni roboczej pokazuje `rekeying: true`, dopóki to trwa.
4. Stary klucz jest usuwany 15 minut po przeniesieniu jego ostatniego wiersza, gdy nigdzie w bazie danych nie ma już wartości zaszyfrowanej nim.

Treść w wyciekłej kopii pozostaje czytelna dla każdego, kto ją ma; wymiana kluczy chroni wszystko od tej chwili.

## Przekazywanie dziennika audytu i funkcje dla przedsiębiorstw

Jednokrotne logowanie SAML, eksport dziennika audytu i przekazywanie dziennika audytu wymagają licencji firmowej, która je obejmuje (licencje roczne dodają jednokrotne logowanie i przekazywanie audytu). Klucz wpisz w `CASAMA_LICENSE_KEY` albo w aplikacji; zobacz [Licencje](/self-hosting/licenses). Zobacz [Przekazywanie dziennika audytu](/self-hosting/operations#audit-log-forwarding).

## Prywatność i przechowywanie

| Nazwa                           | Domyślnie   | Co robi                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Dni między prośbą o usunięcie konta a trwałym usunięciem (od 0 do 30).                                            |

Usunięte konta są trwale usuwane razem z przestrzeniami roboczymi, których są jedynymi właścicielami, i ze zrzutami ich komputerów. Zdarzenia uruchomień są trzymane zgodnie z ustawieniem przechowywania każdej przestrzeni roboczej (domyślnie 180 dni). Zobacz [Prywatność](/guide/privacy).

## Ustawienia zaawansowane

Serwer i nadzorca je czytają, ale dołączony plik compose ich nie przekazuje. Dodaj je do `environment:` usługi w pliku compose w folderze instalacji. Aktualizacja zastępuje ten plik, więc zapisz sobie swoje zmiany. API i worker dzielą blok `x-casama` na górze:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Potem ustaw wartość w `.env` i uruchom `casama selfhost up`. Aktualizacja zastępuje plik compose, więc potem zastosuj swoją zmianę ponownie.

**API i worker:**

| Nazwa                       | Domyślnie             | Co robi                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Własne maszyny ludzi jako komputery botów przez aplikację towarzyszącą na komputer.                         |
| `EMBEDDINGS`               | `auto`              | `auto` osadza wspomnienia kluczem OpenAI przestrzeni roboczej, jeśli ją ma; `none` używa tylko wyszukiwania pełnotekstowego. |
| `AI_GATEWAY_PROVIDERS`     | (wszyscy)               | Ogranicz AI Gateway do wybranych dostawców, oddzielonych przecinkami: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (puste)             | Link do przeglądarki śladów zawierający `{trace_id}`, pokazywany na osiach czasu uruchomień.                          |
| `TURN_TLS_PORT`            | (puste)             | Oferuj też adres `turns:` na tym porcie. Dołączony przekaźnik nie obsługuje TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (AWS)             | Własny punkt końcowy KMS, na przykład punkt końcowy VPC.                                            |
| `MODEL_PRICES_URL`         | Lista modeli OpenRouter | Skąd worker raz dziennie czyta ceny modeli, do kosztu pokazywanego przy uruchomieniach i budżetach. `off` używa tylko wbudowanej tabeli. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Model Gemini Live do rozmów na żywo (używany, gdy przestrzeń robocza ma klucz Google AI).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Kiedy rozmowa na żywo jest przycinana: gdy rozmowa przekroczy wyzwalacz, jej najstarsze wypowiedzi są odrzucane, aż zostanie wartość docelowa. Rozmowa w obie strony to około 1500 tokenów na minutę, więc wartości domyślne przycinają po około pięciu minutach rozmowy i zostawiają ostatnie dwie. Gemini Live rozlicza każdą wypowiedź za całą dotychczasową rozmowę, więc niższe liczby czynią długie rozmowy tańszymi, a wyższe pozwalają botowi zapamiętać więcej z rozmowy. Instrukcje i narzędzia bota nie są liczone; i tak idą z każdą wypowiedzią. Obie muszą wynosić co najmniej `1000`, a wartość docelowa być niższa niż wyzwalacz. |
| `PDF_CHROMIUM_PATH`        | (puste: eksport PDF wyłączony) | Plik binarny Chromium w obrazie samego API, używany, gdy `PDF_RENDERER_URL` jest puste. Chromium nie utrzyma swojej piaskownicy w zwykłym kontenerze, więc lepiej użyj [kontenera pomocniczego](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (puste)             | Sekret podpisujący subskrypcji webhooka Composio do `<PUBLIC_API_URL>/hooks/composio`. Z nim nowe wiadomości i zmiany w kalendarzu w aplikacjach połączonych przez Composio wcześniej uruchamiają skanowanie wiadomości od bota; bez niego skanowania trzymają się harmonogramu. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (puste: wklej token bota) | Własna aplikacja Slack do instalacji botów w przestrzeniach roboczych Slacka jednym kliknięciem (manifest w `infra/slack/`). Bez nich ludzie łączą Slacka tokenem bota. Zobacz [Aplikacje do czatu](/guide/chat-apps). |

**Nadzorca:**

| Nazwa                   | Domyślnie         | Co robi                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | Procesory (CPU) dla każdego nowego komputera.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | Procesory, których komputer może używać, gdy maszyna ma je wolne; jego udział w zajętej maszynie nadal zależy od jego rozmiaru. |
| `DEFAULT_PROVIDER`     | `docker`        | Dostawca dla komputerów, które proszą o domyślnego. Zobacz [Dostawcy komputerów](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Jak długo streamer podglądu na żywo działa po wyjściu ostatniego oglądającego.               |
| `OBJECT_STORE`, `S3_*` | System plików      | Zobacz [Magazyn obiektów](#object-storage).                                                    |
| Ustawienia dostawców      | (brak)          | Zobacz [Dostawcy komputerów](/self-hosting/computers).                                        |

**Proxy wyjściowe:**

| Nazwa                    | Domyślnie   | Co robi                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (puste)   | Dodatkowe zakresy adresów do zablokowania dla komputerów, oprócz wbudowanych zakresów prywatnych. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Z `EGRESS_ABUSE=on`: nowe połączenia na minutę, które jeden komputer może otworzyć do jednego hosta. Po przekroczeniu proxy odpowiada 429 (`X-Casama-Egress: flood`) i zgłasza zalew; trzy w ciągu godziny zawieszają przestrzeń roboczą. `0` to wyłącza. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Z `EGRESS_ABUSE=on`: limit wysyłania każdego komputera w Mbit/s, liczony jako średnia z około minuty (zryw odpowiadający 10 sekundom idzie z pełną prędkością). Po przekroczeniu proxy czyta z komputera wolniej zamiast go odcinać. Pobierania nie są ograniczane. `0` to wyłącza. |

**Tylko do testów i rozwoju.** Serwer czyta też nazwy, które kierują go na atrapy albo nagrywają wywołania modeli. Nigdy nie ustawiaj ich na prawdziwym serwerze: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` i `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` oraz `EGRESS_PROXY_PORT` i `NAME_PREFIX` nadzorcy są ustawiane wewnątrz obrazów albo przez Compose; zostaw je w spokoju.

## Powiązane

- [Własny serwer](/self-hosting/)
- [Obsługa](/self-hosting/operations)
- [Dostawcy komputerów](/self-hosting/computers)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
- [Prywatność](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Używaj serwera na telefonie](/self-hosting/remote-access)
