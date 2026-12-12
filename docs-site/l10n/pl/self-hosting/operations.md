# Obsługa twojego serwera

Ta strona dotyczy codziennej pracy z działającym serwerem Casama: aktualizacji, kopii zapasowych, monitoringu, logów, przekazywania dziennika audytu i skalowania. Polecenia używają [Casama CLI](/develop/cli), które opakowuje `docker compose` dla twojej instalacji.

## Codzienne polecenia

Uruchamiaj je z folderu instalacji albo przekaż `--dir ~/casama` (lub ustaw `CASAMA_SELFHOST_DIR`).

| Zadanie          | Polecenie                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Status        | `casama selfhost status`                                                      |
| Logi          | `casama selfhost logs -f` (api i worker) albo nazwij usługi: `logs migrate supervisor` |
| Uruchom         | `casama selfhost up`                                                          |
| Zatrzymaj          | `casama selfhost down` (dane zostają)                                         |
| Aktualizuj        | `casama selfhost update`                                                      |
| Licencja       | `casama selfhost license` (zobacz [Licencje](/self-hosting/licenses))            |
| Kopia zapasowa       | `casama selfhost backup --out /backups`                                       |
| Przywróć       | `casama selfhost restore /backups/<timestamp>`                                |
| Dostęp z telefonu  | `casama selfhost remote status` (zobacz [Używaj serwera na telefonie](/self-hosting/remote-access)) |

Większość przekłada się na zwykłe Compose, jeśli wolisz. Uruchom to z folderu instalacji:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` zatrzymuje stos, ale zostawia w spokoju działające komputery botów, bo nadzorca tworzy je poza Compose. Po następnym `up` worker archiwizuje i zatrzymuje te, które przez 5 minut były bezczynne.

::: danger Nie usuwaj wolumenów
`docker compose down -v` usuwa bazę danych, archiwa komputerów i certyfikaty. CLI nigdy nie przekazuje `-v`.
:::

## Użycie u dostawców

Właściciele instancji mogą otworzyć **Admin → Koszty**, żeby zobaczyć, ile serwer wydał w dowolnym okresie: według usługi, według każdego z własnych kluczy serwera (pokazywanych przez nazwę ustawienia, nigdy wartość), według aplikacji lub serwera MCP, według funkcji, modelu i przestrzeni roboczej, i wyeksportować to jako CSV. Liczby są oznaczone jako zmierzone, policzone, stałe albo szacowane; dni są w UTC. Gdy dostawca podaje własne użycie (OpenRouter robi to dla każdego klucza), karta pokazuje tę liczbę obok liczby serwera.

Właściciele instancji mogą otworzyć **Admin → Dostawcy**, żeby zobaczyć limity dostawców, przedpłacone salda i daty odnowień. Ustaw kupione kredyty i daty odnowień zgodnie z własnymi kontami. Liczone użycie zaczyna się, gdy zainstalowano monitoring; nie odzyska wywołań wykonanych wcześniej.

Odczyt **Nieznane** oznacza, że sprawdzenie się nie powiodło. Nie oznacza, że dostawca nadal ma środki. Dostawca bez swoich danych logowania do monitoringu wymaga konfiguracji, zanim poda saldo. Kupowanie kredytów i zmiana planów dostawców pozostają czynnościami na stronie rozliczeń dostawcy.

Czytniki użycia tam, gdzie to możliwe, używają osobnych danych logowania do monitoringu:

| Dostawca | Ustawienia |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | Istniejący `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Istniejące dane logowania rejestratora |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Trzymaj dane logowania w swoim magazynie sekretów. Tokeny usługowe MapTiler dają pełny dostęp do konta; rozważ ten zakres, zanim jeden podasz. Monitoring Google Maps musi filtrować rozliczaną metodę kafelków; liczenie żądań sesji lub okna widoku zawyżyłoby użycie kafelków. Czytnik domyślnie używa zweryfikowanej metody kafelków `maps_api.tas.TileService.GetTileMedia`.

Ustaw `VENDOR_ALERT_EMAILS` na odbiorców alertów oddzielonych przecinkami. Bez tego alerty trafiają do `INSTANCE_ADMIN_EMAILS`, a gdy ta lista jest pusta, na pierwsze konto instancji. Wysyłka e-maili używa skonfigurowanego nadawcy transakcyjnego i zapasowego. Liczby obejmują wywołania wykonane przez ten serwer; wysyłki ZeptoMail wykonywane bezpośrednio przez Supabase Auth są wyłączone.

## Aktualizuj

```sh
casama selfhost update
```

Robi kopię zapasową, pobiera obrazy nowego wydania, stosuje migracje bazy danych, uruchamia nową wersję i sprawdza jej stan. Jeśli sprawdzenie zawiedzie, wraca do obrazów, które działały wcześniej. Zobacz [Aktualizacje i wycofywanie](/self-hosting/updates).

**Co ludzie zauważają podczas aktualizacji.** Bardzo niewiele. Gdy API się restartuje, Caddy wstrzymuje nowe żądania (do 30 sekund) i przekazuje je, gdy tylko odpowie, więc aplikacja chwilę czeka zamiast pokazać błąd; zawodzi tylko wysyłanie ponad 4 MiB w tych sekundach. Zatrzymujące się API pozwala dokończyć żądania, które obsługuje (`API_DRAIN_SECONDS`), i mówi podglądom na żywo, terminalom, aplikacjom na komputer i rozmowom głosowym, że się restartuje, więc łączą się ponownie same. Worker kończy krok, na którym jest każdy bot (`WORKER_DRAIN_SECONDS`), a nowy worker prowadzi każde uruchomienie dalej od tego miejsca. Uruchomienie, które czekało na kogoś, gdy kod zmienił się pod nim, jest przejmowane przez nowe uruchomienie w tym samym czacie. Rozmowy telefoniczne przez Twilio kończą się, gdy API się restartuje.

Uwagi:

- Migracje uruchamiają się automatycznie w jednorazowej usłudze `migrate` przy każdym starcie, po jednej, po kolei. Są śledzone w `public.casama_migrations`.
- Działające komputery zachowują obraz, z którym wystartowały. Uśpienie archiwizuje folder domowy komputera i usuwa jego kontener, a obudzenie tworzy świeży kontener z bieżącego obrazu, więc każdy komputer przejmuje nowy obraz, razem z plikami, logowaniami i ustawieniami, przy następnym uśpieniu i obudzeniu albo restarcie. Tak też aktualne zostają narzędzia w środku (agent-browser, Playwright i inne): są przypięte w obrazach i przychodzą z nowym wydaniem, nigdy przez aktualizacje wewnątrz działających komputerów. Komputer, który nigdy nie jest bezczynny przez 5 minut, zachowuje stary obraz do restartu. Komputery w puli gotowych na starym obrazie są wymieniane w ciągu minuty.
- Uruchomienia przetrwają restarty. Uruchomienia czekające na zatwierdzenie, klucz albo przejęcie kontroli podejmują pracę po aktualizacji, a czas oczekiwania nie liczy się do 30-minutowego limitu uruchomienia. Uruchomienie, którego zapisane kroki nie pasują już do nowego kodu, kończy się komunikatem „Casama została zaktualizowana w trakcie oczekiwania”. Czynność, która była w trakcie, gdy worker się zatrzymał, nie jest powtarzana na ślepo: wyszukiwania i narzędzia niskiego ryzyka uruchamiają się ponownie, a w każdym innym przypadku bot dostaje informację, że Casama zrestartowała się w trakcie, więc najpierw sprawdza. Uruchomienie nadal oznaczone jako pracujące dwie minuty po zakończeniu jego workflow jest oznaczane jako nieudane.
- Przy włączonym dostępie zdalnym aktualizacja utrzymuje działanie `connector`: czyta `CASAMA_REMOTE_ACCESS` z `.env`.

### Obrazy

Każde wydanie przypina swoje obrazy skrótem (digest) w `images.env`. Są publiczne, podpisane cosign, zbudowane dla `linux/amd64` i `linux/arm64` i nie wymagają logowania do rejestru:

| Obraz | Czym jest |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | API i worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Nadzorca piaskownic (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migracje bazy danych (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | Jedyna droga komputerów do internetu |
| `ghcr.io/casama-ai/turn` | Przekaźnik podglądu na żywo |
| `ghcr.io/casama-ai/connector` | Konektor Casama Link (dostęp zdalny) |
| `ghcr.io/casama-ai/backup` | Zaplanowany kontener kopii zapasowych |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Komputery botów |

Każdy ma tag z wersją wydania (na przykład `2026.11.26-c20edba`) i `latest`.

## Kopia zapasowa serwera

```sh
casama selfhost backup --out /backups
```

Każde uruchomienie zapisuje folder ze znacznikiem czasu, na przykład `/backups/2026-11-11T09-30-00`, z:

| Plik              | Zawartość                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Cała baza danych (format niestandardowy `pg_dump`)                    |
| `objects.tar.gz`  | Archiwa komputerów i punkty przywracania z wolumenu `objects`     |
| `library.tar.gz`  | Zachowane pliki Biblioteki oraz obrazy, filmy i dźwięki w czatach, z wolumenu `library` (pomijane, gdy jest pusty) |
| `env`             | Kopia `.env`, z każdym kluczem                               |
| `vault-key`       | Główny klucz Vault bazy danych. Zapisanych sekretów w zrzucie (klucze modeli, logowania do aplikacji) nie da się odczytać na innej maszynie bez niego |

`--out` domyślnie to `casama-backups` w bieżącym katalogu. Przy magazynie obiektów S3 archiwa obejmują tylko lokalne wolumeny, więc kopię kubełka zrób narzędziami swojego dostawcy.

`library.tar.gz` to ten sam plik, który zapisuje zaplanowana [kopia zapasowa poza serwerem](#off-site-backups), więc `casama selfhost restore` przyjmuje oba. Kopie zrobione, zanim go dodano, przywracają się jak wcześniej, bez plików Biblioteki.

### Szyfruj kopie zapasowe i zachowuj ustaloną liczbę

Kopie zapasowe zawierają każdy klucz twojego serwera, więc zaszyfruj je, zanim opuszczą maszynę. Casama używa [age](https://age-encryption.org).

1. Zainstaluj age (`apt install age` albo `brew install age`).
2. Na innej maszynie utwórz parę kluczy:

   ```sh
   age-keygen -o backup.key
   ```

   Wypisze klucz publiczny (`age1...`). Trzymaj `backup.key` poza serwerem.

3. Zrób kopię z szyfrowaniem i retencją:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Opcja                 | Co robi                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Dokąd trafiają foldery kopii zapasowych (domyślnie `casama-backups`).                                               |
| `--encrypt`            | Szyfruje każdy plik przez age (`postgres.dump.age` i tak dalej) i usuwa jawny tekst.             |
| `--recipient <key>`    | Klucz publiczny age (`age1...`) albo klucz publiczny SSH, dla którego szyfrować. Powtórz dla kolejnych.                    |
| `--keep <n>`           | Zachowaj tylko n najnowszych kopii w `--out`.                                                         |
| `--keep-days <n>`      | Usuń kopie starsze niż n dni. Z `--keep` kopia jest usuwana tylko wtedy, gdy wypada poza oboma.    |

`CASAMA_BACKUP_RECIPIENTS` (oddzielone przecinkami) może zastąpić `--recipient`. Retencja usuwa tylko foldery ze znacznikiem czasu, które zapisało samo CLI.

### Zaplanuj kopie zapasowe

Uruchamiaj kopię codziennie przez cron i kopiuj folder poza maszynę. Na przykład w crontab użytkownika, który może uruchamiać Dockera:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Potem zsynchronizuj `/backups` z innym magazynem swoim zwykłym narzędziem.

### Kopie zapasowe poza serwerem

Opcja instalatora `--backups` uruchamia kontener `backup`, który robi to codziennie, bez crona. Zrzuca bazę danych, pliki Biblioteki, opcjonalnie archiwa komputerów, szyfruje każdy plik przez age i wysyła folder do dowolnego kubełka zgodnego z S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). `.env` i klucz Vault (`vault-key`) są dołączane tylko wtedy, gdy ustawiono `BACKUP_AGE_RECIPIENTS`, więc ustaw go: bez klucza Vault przywrócenie na innej maszynie gubi każdy zapisany sekret. Jeśli szyfrowanie zawiedzie, folder jest usuwany i nic nie jest wysyłane.

| Ustawienie | Co robi |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nazwa kubełka. Puste zachowuje kopie tylko w lokalnym wolumenie `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` dla R2. Puste dla AWS. |
| `BACKUP_S3_REGION` | `auto` dla R2. Region kubełka dla AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | Klucz kubełka. |
| `BACKUP_S3_PREFIX` | Folder w kubełku (domyślnie `casama`). |
| `BACKUP_TIME` | `HH:MM` w UTC (domyślnie `03:30`). |
| `BACKUP_KEEP_DAYS` | Usuwaj kopie starsze niż tyle dni (domyślnie `30`). |
| `BACKUP_AGE_RECIPIENTS` | Klucze publiczne age (`age1…`) albo klucze publiczne SSH, oddzielone przecinkami. |
| `BACKUP_OBJECTS` | `true`, żeby dołączyć archiwa komputerów (przyrostowe w kubełku, zobacz niżej). |
| `BACKUP_PING_URL` | Wywoływane po każdym sukcesie. Po porażce dodawane jest `/fail`. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Archiwa komputerów są przyrostowe w kubełku.** Archiwum nigdy się nie zmienia po zapisaniu, więc każde jest wysyłane raz, zaszyfrowane osobno, do `<prefix>/objects/`. Folder z każdej nocy zawiera zamiast nich `objects-manifest.txt`, czyli nazwy archiwów, które istniały tej nocy. Archiwum usunięte na serwerze trafia do `<prefix>/objects-deleted/<date>/` i znika po `BACKUP_KEEP_DAYS`, więc każdą zachowaną noc da się nadal złożyć z powrotem. Bez kubełka każda lokalna kopia zachowuje pełny `objects.tar.gz`.

Żeby odczytać jedną z nich, `fetch` pobiera noc do folderu, który przyjmuje [Przywróć](#restore). Z twoim kluczem age odszyfrowuje każdy plik i pakuje archiwa komputerów do `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Żeby sprawdzić zrzut ręcznie: `age -d -i backup.key -o postgres.dump postgres.dump.age`, a potem `pg_restore --list postgres.dump`.

### Przywróć

`restore` zastępuje bieżące dane kopią zapasową.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Zatrzymuje API i workera, umieszcza klucz Vault z kopii i restartuje bazę danych, żeby go załadować, przywraca bazę przez `pg_restore --clean` jako użytkownik administracyjny bazy (dzięki czemu konta do logowania i zapisane sekrety wracają ze swoimi właścicielami), rozpakowuje archiwa komputerów do wolumenu `objects` i pliki Biblioteki (`library.tar.gz`, z obu rodzajów kopii) do wolumenu `library` i uruchamia stos ponownie.

Jeśli [klucze szyfrowania](/self-hosting/configuration#encryption-keys) serwera zmieniły się od czasu kopii, przywróć `CONTENT_ENCRYPTION_KEY` z kopii (albo trzymaj go w `CONTENT_ENCRYPTION_KEY_PREVIOUS`), bo inaczej zapieczętowana treść pozostanie nieczytelna.

Kopia zrobiona, zanim dodano `vault-key`, nie ma klucza. Przywraca się poprawnie na maszynie, z której pochodzi; na nowej maszynie zapisane sekrety (klucze modeli, logowania do aplikacji) trzeba wpisać ponownie.

`restore` nie rusza `.env`. Żeby przywrócić na nową maszynę:

1. Zainstaluj to samo wydanie na nowej maszynie (zobacz [Instalacja na serwerze](/self-hosting/server)).
2. Skopiuj plik `env` z kopii do `.env` (najpierw odszyfruj go przez `age -d -i backup.key -o .env env.age`, jeśli jest zaszyfrowany).
3. Uruchom `./install.sh` w folderze instalacji. Zachowuje ten `.env`, więc nowy stos używa tych samych kluczy. Twoja licencja przechodzi z nową maszyną: zobacz [Przenoszenie na nowy komputer](/self-hosting/licenses#moving-to-a-new-computer).
4. Uruchom `casama selfhost restore <backup-folder>`.

::: warning Testuj swoje przywracania
Kopia zawiera bazę danych, archiwa komputerów i `.env`. Nie obejmuje pozostałych wolumenów Dockera (na przykład `db-config`, który trzyma własną konfigurację bazy danych, ani certyfikatów Caddy). Od czasu do czasu przywróć kopię na zapasową maszynę i sprawdź, czy możesz się zalogować, czy boty odpowiadają z zapisanymi kluczami modeli i czy komputer budzi się ze swoimi plikami.
:::

## Monitoring

Profil `monitoring` dodaje Prometheus, node-exporter i panel Grafana.

1. Włącz go:

   ```sh
   ./install.sh --monitoring
   ```

   Albo dodaj profil do działającego stosu:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana nasłuchuje na `127.0.0.1:3001` na serwerze. Ze swojego komputera otwórz tunel SSH:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Otwórz `http://localhost:3001` i zaloguj się jako `admin` z `GRAFANA_ADMIN_PASSWORD` z `.env`. Panel **Casama overview** jest już gotowy.

Prometheus trzyma dane z 30 dni i nie jest publikowany na hoście. Zbiera `/metrics` API wewnątrz stosu z `METRICS_TOKEN`, a node-exporter zbiera metryki hosta.

### Metryki

API udostępnia metryki Prometheus pod `/metrics` z tokenem typu bearer (`METRICS_TOKEN`). Caddy nie kieruje `/metrics`, więc jest osiągalne tylko wewnątrz stosu. Wartości są liczone z Postgresa przy każdym zbieraniu.

| Metryka                                  | Co mierzy                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Uruchomienia utworzone w ostatnich 15 minutach, według statusu          |
| `casama_run_failure_ratio_15m`          | Nieudane uruchomienia wśród zakończonych, ostatnie 15 minut       |
| `casama_time_to_first_token_seconds`    | Od startu uruchomienia do pierwszego tokenu modelu, p50 i p95, ostatnia godzina  |
| `casama_computer_start_seconds`         | Czas startu lub wybudzenia komputera, p50 i p95, ostatnia godzina     |
| `casama_computers`                      | Komputery według stanu                                      |
| `casama_cost_per_run_usd`               | Średni koszt zakończonych uruchomień, ostatnia godzina               |
| `casama_queue_depth`                    | Workflow w kolejce i uruchomione, według kolejki                  |
| `casama_http_requests_total`            | Odpowiedzi API według statusu                                 |
| `casama_http_request_seconds_sum`, `_count` | Łączny czas odpowiedzi API i liczba zmierzonych odpowiedzi         |

### Alerty

Reguły alertów profilu:

| Alert                          | Uruchamia się, gdy                                                         | Waga |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Ponad 5% uruchomień zakończyło się niepowodzeniem w 15 minut (co najmniej 20 zakończonych), przez 5 minut | pilne     |
| `CasamaSandboxMemoryHigh`      | Host przekracza 85% pamięci przez 10 minut                          | pilne     |
| `CasamaTimeToFirstTokenSlow`   | Czas p95 do pierwszego tokenu przekracza 3 sekundy przez 15 minut          | ostrzeżenie     |
| `CasamaQueueBacklog`           | Ponad 200 uruchomień czeka, przez 10 minut                     | ostrzeżenie     |
| `CasamaApiDown`                | Prometheus nie może zebrać danych z API przez 2 minuty                      | pilne     |
| `CasamaDiskFilling`            | Dysk jest zapełniony w ponad 85% przez 15 minut                             | pilne     |

Profil zawiera Alertmanager. Ustaw `ALERT_EMAIL` w `.env`, a alerty będą wysyłane tam e-mailem przez ten sam serwer SMTP co e-maile logowania (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, wysyłane z `SMTP_ADMIN_EMAIL`). Bez `ALERT_EMAIL` alerty są widoczne tylko w Prometheus.

### Limity, które utrzymują serwer przy życiu

- **Pamięć komputerów botów:** instalator ustawia `COMPUTER_HOST_MEMORY_GB` na pamięć maszyny pomniejszoną o 4 GB (co najmniej 2 GB), jeśli jeszcze nie ustawiono. Po jej przekroczeniu komputer czeka na start ze statusem `capacity_full`, zamiast zagłodzić bazę danych. Zmień liczbę w `.env`; komputer bez zapisanego rozmiaru liczy się jako `COMPUTER_MEMORY_MB` (domyślnie 2048). Zobacz [Pojemność serwera](#server-capacity).
- **Logi:** każdy kontener Casama trzyma najwyżej 5 plików logów po 20 MB, a każdy komputer bota 3 po 10 MB.
- **Stan workera:** kontener workera jest niezdrowy, gdy jego cykl minutowy nie działał przez 3 minuty; pokazuje to `casama selfhost status`.
- **Dysk na komputer:** nie jest ograniczony na zwykłym magazynie Dockera. Twardy limit wymaga kwot projektów XFS na hoście piaskownicy; `CasamaDiskFilling` ostrzega, zanim dysk się zapełni.

### Pojemność serwera

Worker próbkuje host co 5 minut: wolną pamięć, obciążenie, użycie dysku i pamięć, którą zajmują działające komputery botów. Próbki są trzymane przez 90 dni.

W **Ustawienia → Konsola administratora** karta **Pojemność serwera** pokazuje pamięć komputerów względem `COMPUTER_HOST_MEMORY_GB`, wolną pamięć, dysk i obciążenie, dzienny szczyt z 30 dni, odrzucone starty komputerów i za ile tygodni będzie pełno przy obecnym trendzie. Bez budżetu mówi „Ustaw COMPUTER_HOST_MEMORY_GB na serwerze, żeby mierzyć komputery względem jego pojemności.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Właściciele instancji (`INSTANCE_ADMIN_EMAILS`, a w razie braku pierwsze konto) dostają alerty w skrzynce aplikacji, jako powiadomienie push i e-mailem (Resend lub SMTP), każdy rodzaj najwyżej raz dziennie:

| Alert          | Kiedy                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Wczesne ostrzeżenie  | Dzienny szczyt komputerów przekroczył 60% budżetu w 3 z ostatnich 7 dni |
| Pełne           | Start komputera został odrzucony, bo budżet był pełny                 |
| Mało pamięci     | Wolna pamięć hosta poniżej 1,5 GB przez 10 minut                             |
| Dysk           | Dysk jest zapełniony w ponad 80%                                                |

Te alerty nie wymagają profilu monitoringu. Powiadomienia push dla nich wymagają własnego `FCM_SERVICE_ACCOUNT` serwera; na serwerze połączonym przez Casama Link, ale bez niego, docierają tylko do skrzynki i e-maila.

### Konsola administratora

Właściciele instancji widzą podsumowanie stanu w **Ustawienia → Konsola administratora**: baza danych, worker, nadzorca piaskownic, przekaźnik podglądu na żywo, komputery osobiste, e-mail, raportowanie błędów, licencja i telemetria, każde z informacją, czy jest skonfigurowane i zdrowe, oraz karta [Pojemność serwera](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

Karta **Marża użycia** jest dla serwera, który nalicza kredyty za własne klucze (`BILLING_ENABLED`). Z 7, 30 lub 90 dni pokazuje, ile naliczono, ile dostawcy naliczyli serwerowi (wraz z 5,5% opłatą OpenRouter) i marżę. Rozbija to według rodzaju i dla 20 największych przestrzeni roboczych. Czas komputerów liczy się po stawce dostawcy z `COMPUTER_RATES` (na własnym hoście Docker ustaw to na koszt maszyny dla ciebie; Admin → Ceny zmienia tylko to, ile płacą przestrzenie robocze). Wyszukiwanie w sieci u własnych dostawców serwera i użycie zwrócone za nieudane uruchomienia liczą się jako koszt, choć nic za nie nie jest naliczane. Wszystko naliczone bez zapisanego kosztu (starsze wiersze) jest wymienione osobno i wyłączone z marży. Te same liczby daje `GET /v1/admin/margin?days=30`.

Z włączonym **Ustawienia > Pokazuj użycie przy odpowiedziach** zestawienie odpowiedzi właściciela instancji pokazuje też koszt serwera i marżę dla tej odpowiedzi, także w każdym wierszu. Nikt inny nie dostaje tych liczb: API je pomija, a członkowie nie mogą czytać kolumny kosztów w tabeli użycia.

### Modele decyzyjne

Model decyzyjny nie pisze; odpowiada na krótkie kontrole tak/nie w dużo mniej niż sekundę, a Casama może go zapytać obok własnych reguł (D-454). Każde użycie jest **wyłączone**, dopóki go nie ustawisz, i nic się nie zmienia dla nikogo, dopóki jest wyłączone albo w trybie cienia. Wymaga współdzielonego klucza OpenRouter serwera (`CLOUD_MODEL_UPSTREAM_KEY`); bez niego zostaje wyłączone.

| Zastosowanie | Co robi, gdy włączone |
|---|---|
| `scan_gate` | Kończy skanowanie wiadomości od bota bez modelu, gdy nowe maile, kalendarz i pozycje tablicy wyraźnie nie zawierają niczego wartego powiedzenia (najwyżej 3 z rzędu na bota) |
| `reply_check` | Wysyła odpowiedź krótkiego uruchomienia do istniejącej kontroli „czy twierdzi więcej, niż faktycznie zrobiono”, gdy tak wygląda; pomija przebieg pamięci, gdy wyraźnie nie ma czego zapamiętywać; liczy wyraźne „to nieprawda” jako korektę do uczenia umiejętności |
| `push_score` | Wstrzymuje zwykłą sugestię, której osoba raczej nie chce teraz, do następnego podsumowania. Pilnych nigdy nie wstrzymuje |
| `tool_gate` | Zamienia wychodzące działanie, które nie pasuje do tego, o co poprosiła osoba, w prośbę o zatwierdzenie. Zawsze tylko dodaje prośbę i nie rusza Pełnego dostępu |
| `long_run` | Mówi uruchomieniu, które ciągle się powtarza, żeby wcześnie dostarczyło to, co ma |
| `effort` | Pozwala prostej wiadomości na czacie myśleć z niskim wysiłkiem |
| `watcher_gate` | Nie uruchamia żadnego uruchomienia dla zmiany obserwacji, która wyraźnie nie spełnia jej warunku |

Każde zastosowanie to `off`, `shadow` (modele cienia są pytane, a ich odpowiedzi zapisywane obok tego, co naprawdę się stało, i nic na ich podstawie nie działa) albo `on` (pewne odpowiedzi wybranego modelu działają). Ustaw je przez `GET` i `PUT /v1/admin/decisions` (tylko właściciel); `GET /v1/admin/decisions/results?days=14` pokazuje, dla każdego modelu i progu od 0,05 do 0,95, na ilu by zadziałał i ile z tych decyzji było błędnych. Log trzyma odpowiedzi jako liczby, nigdy treść, przez 90 dni.

Najpierw dodaj każdy używany model do dowolnej listy dozwolonych na swoim kluczu OpenRouter. Wywołania cienia są zapisywane bez kosztu dla przestrzeni roboczych; wywołania włączonego zastosowania są naliczane jak inne wywołania w tle, gdy ustawiono `BILLING_ENABLED`.

### Opinie

W **Ustawienia → Konsola administratora → Opinie** właściciel instancji trzyma krótkie cytaty prawdziwych osób o usłudze serwera, każdy z tym, na co osoba się zgodziła, słowo w słowo. Cytat pokazuje się dopiero, gdy jest **Opublikowany**, i tylko tam, gdzie wskażesz: ekran logowania i ekran planów w aplikacji (co najmniej dwa opublikowane cytaty, inaczej nic się nie pokazuje) oraz każda witryna, którą zbudujesz z publicznego `GET /v1/testimonials` (bez logowania, buforowane przez godzinę; zwraca cytat, pokazywane imię i rolę, gwiazdki, skąd pochodzi i etykietę, nigdy e-maili, kont ani zapisu zgody).

- Cytat nie może zostać opublikowany bez tekstu zgody ani gdy jego słowa zaczynają się od `[PLACEHOLDER`.
- **Wycofany** zdejmuje go i zachowuje zapis zgody (kopia w aplikacji odświeża się w ciągu dnia); Usuń kasuje go na dobre. Wycofany cytat wraca tylko z nową zgodą i nigdy, gdy jego konto jest usuwane. Usunięcie konta od razu wycofuje powiązane z nim cytaty.
- Każdy, kto dostał coś za cytat (darmowe miesiące, zniżkę związaną z opinią), dostaje etykietę, na przykład „Otrzymano zniżkę”.
- Aplikacja może też zapytać ludzi „Podoba ci się Casama? Napisz nam w jednym zdaniu.” po udanej chwili. Jest wyłączone, dopóki nie włączysz zdalnej flagi `testimonial_ask` w [Zdalnych ustawieniach aplikacji](#remote-app-settings). To, co ludzie wyślą, ląduje jako wersja robocza (jedna na osobę co 90 dni) i nigdy nie pokazuje się samo.

### Zdalne ustawienia aplikacji

W Ustawienia → konsola administratora → **Ustawienia aplikacji** właściciel instancji może zmienić każdą zainstalowaną aplikację bez wydania. Ustawienia to JSON:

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

- `min_versions`: aplikacje starsze niż ta na danej platformie pokazują **Czas zaktualizować Casama** zamiast aplikacji, z przyciskiem **Aktualizuj** prowadzącym do `update_urls` dla tej platformy. Platformy: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` obejmuje każdą aplikację tym komunikatem, dopóki znów nie jest `null`.
- `announcements`: do 10 banerów. Każdy ma `id`, `title`, opcjonalne `body`, `url`, `level` (`info` albo `warning`), okno czasowe, `platforms` oraz `min_version` / `max_version`. Odrzucony baner zostaje odrzucony na tym urządzeniu.
- `flags`: przełączniki włącz/wyłącz, które aplikacja czyta po nazwie.
- `links` (D-372): zastępuje link, który aplikacja otwiera, po nazwie. Wartości muszą zaczynać się od `https://`; pominięta nazwa zachowuje własny link aplikacji. Nazwy: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64` oraz film wprowadzający (D-459): `intro_video` (film 16:9), `intro_video_vertical` (wersja 9:16 dla telefonów trzymanych pionowo; bez niej telefony odtwarzają `intro_video`) i `intro_video_youtube` / `intro_video_youtube_vertical` (**Obejrzyj na YouTube** w odtwarzaczu). Link do filmu kończący się na `.mp4`, `.m4v`, `.mov`, `.webm` lub `.m3u8` odtwarza się we własnym odtwarzaczu aplikacji; każdy inny link, na przykład strona YouTube, otwiera się w przeglądarce. Flaga `intro_video` ustawiona na `false` ukrywa wiersz filmu w nowych czatach.
- `prompts` (D-372): gotowe prompty rozszerzenia Chrome, po nazwie: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (menu prawego przycisku) oraz `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (pisanie w polu tekstowym). Do 40, od 1 do 1000 znaków każdy.
- `quick_reactions` (D-372): od 1 do 8 emoji oferowanych na początku przy reagowaniu na wiadomość.
- `crash_reporter` (D-417): który jeden raporter awarii uruchamiają aplikacje: `sentry`, `crashlytics`, `posthog` albo `none`, jako `default` i dla każdej platformy, na przykład `{ "default": "sentry", "android": "crashlytics" }`. Aplikacje przejmują to przy następnym uruchomieniu. Zobacz [Który raporter awarii działa](/self-hosting/configuration#which-crash-reporter-runs).

Serwer dodaje `names` (nazwy wyświetlane aplikacji do wywołań narzędzi i dostawców DNS) do tego, co wysyła; nie jest to coś, co ustawiasz. Starsze aplikacje ignorują każde pole, którego nie znają.

**Słowa e-maili** (D-372), obok Ustawień aplikacji, zmieniają słowa e-maili powitalnych (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) i zestawienia z galerii (`gallery_digest`): dla każdego rodzaju opcjonalne `subject`, `preheader` (`{count}` to liczba nowych pozycji w zestawieniu), `title`, `intro` (od 1 do 8 akapitów, po powitaniu „Cześć …,”) i `button`. Arkusz otwiera się na wbudowanych słowach; usunięte pole wraca do nich. Linki, powitanie, lista pozycji zestawienia oraz e-maile o rozliczeniach i domenach zostają takie, jak pisze je Casama.

Aplikacje czytają ustawienia bez logowania (`GET /v1/app-config`), co pół godziny i za każdym razem, gdy wracają na pierwszy plan, i trzymają ostatnią kopię na czas bez sieci.

### Punkty końcowe stanu

| Punkt końcowy    | Co sprawdza                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Proces API odpowiada. Zawsze `200`, dopóki działa.               |
| `/readyz`   | API może połączyć się z bazą danych. W przeciwnym razie `503` z `"degraded"`. |

Nadzorca ma własne `/healthz` na porcie 8788, wewnątrz stosu.

## Logi

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` pokazuje ostatnie 200 wierszy każdej usługi; `-f` śledzi na bieżąco. API, worker, nadzorca i proxy wyjściowe zapisują wiersze JSON, po jednym zdarzeniu każdy. Proxy wyjściowe loguje każde połączenie wychodzące, które nawiązuje komputer.

Żeby zobaczyć komputery botów, które działają poza Compose:

```sh
docker ps --filter name=casama-c-
```

Poziom szczegółowości API i workera ustaw przez `LOG_LEVEL` (zobacz [Telemetria i obserwowalność](/self-hosting/configuration#telemetry-and-observability)). Do śladów na poziomie uruchomień użyj Langfuse albo kolektora OpenTelemetry (zobacz [Telemetria i obserwowalność](/self-hosting/configuration#telemetry-and-observability)).

## Przekazywanie dziennika audytu

Przekazywanie dziennika audytu strumieniuje dziennik audytu każdej przestrzeni roboczej do twoich własnych systemów. To funkcja firmowa: wymaga klucza licencji, który zawiera `audit_forwarding`. Bez niego punkty końcowe odpowiadają `402`.

Właściciele i administratorzy przestrzeni roboczej zarządzają przekazywaniem przez API pod `/v1/orgs/{id}/audit-forwarders` (`GET` do listy, `POST` do dodania, `DELETE /{forwarder_id}` do usunięcia). Każde przekazywanie wysyła do jednego miejsca docelowego:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Wymagane: sekret podpisu                                     |
| `otlp`    | `url` (Casama wysyła na `<url>/v1/logs`)                          | Opcjonalne: JSON z dodatkowymi nagłówkami, na przykład tokenem uwierzytelniającym       |
| `s3`      | `bucket`; opcjonalnie `endpoint`, `region` (domyślnie `us-east-1`), `prefix` (domyślnie `casama-audit`) | Wymagane: `{"access_key_id":"...","secret_access_key":"..."}` |

Na przykład podpisany webhook:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` to token dostępu zalogowanego administratora (zobacz [API](/develop/api)). Dodaj `"from":"start"`, żeby wysłać całą historię zamiast zaczynać od teraz.

Jak działa dostarczanie:

- Worker co minutę wykonuje przebieg i wysyła nowe wiersze po kolei, w partiach do 500.
- **Webhook:** JSON `{forwarder_id, events}` z nagłówkiem `X-Casama-Signature: t=<unix>,v1=<hex>`, czyli HMAC-SHA256 z `<t>.<body>` z twoim sekretem.
- **OTLP:** każdy wiersz staje się rekordem logu pod `service.name=casama`, zakres `casama.audit`.
- **S3:** jeden obiekt JSON Lines na partię pod `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, w stylu ścieżkowym, więc działają AWS S3, R2 i MinIO.
- Dostarczanie jest co najmniej raz. Nieudana partia zostaje na miejscu (`last_error` przekazywania mówi dlaczego) i idzie ponownie w następnym przebiegu.

Sekrety są przechowywane w Supabase Vault.

## Skalowanie

**Współbieżność workera.** `RUN_CONCURRENCY` (domyślnie `20`) to liczba uruchomień, które jeden worker przetwarza naraz. Zwiększ ją na większej maszynie, a potem uruchom `casama selfhost up`. Worker otwiera do `RUN_CONCURRENCY + 5` połączeń z bazą danych. Obserwuj `casama_queue_depth` i alert `CasamaQueueBacklog`, żeby zobaczyć, kiedy potrzebujesz więcej.

**Rozmiar komputera.** `COMPUTER_MEMORY_MB` (domyślnie `2048`) ustawia pamięć każdego nowego komputera. Każdy komputer dostaje też 1 CPU, 512 procesów, 1 GB `/tmp` i 512 MB pamięci współdzielonej. Planuj pamięć hosta jako około 2 GB na działający komputer, plus sam stos.

**Pula gotowych komputerów.** `WARM_POOL_SIZE` trzyma tyle komputerów bez pulpitu uruchomionych i nieprzydzielonych, więc nowy komputer startuje w sekundy zamiast się uruchamiać. Nowy komputer o domyślnym rozmiarze przejmuje jeden, a pula uzupełnia się po każdym przejęciu i co minutę. Komputery z pulpitem i o własnym rozmiarze zawsze startują od zera. Każdy członek puli zajmuje pamięć, gdy czeka. Działa tylko z dostawcą Docker.

**Bezczynne komputery.** Worker usypia komputery po 5 minutach bez aktywności, więc pamięć i CPU zajmują tylko używane komputery. Otwarte terminale, działające polecenia i oglądający na żywo utrzymują komputer w stanie czuwania. Z dostawcą Docker uśpiony komputer trzyma folder domowy na dysku przez 24 godziny (`COMPUTER_WARM_HOURS`), więc budzi się w kilka sekund; potem, albo wcześniej, gdy na dysku jest mniej niż 25% wolnego miejsca, jego dom jest archiwizowany w magazynie obiektów i usuwany. Przy mniej niż 10% wolnego uśpienia archiwizują od razu. `COMPUTER_WARM_SLEEP=off` archiwizuje przy każdym uśpieniu, jak dawniej.

### Uruchamiaj komputery na osobnym hoście

Na publicznym serwerze trzymaj niezaufany kod i gniazdo Dockera z dala od maszyny z twoimi danymi. Nadzorca, proxy wyjściowe i przekaźnik TURN muszą działać razem na hoście komputerów: nadzorca podłącza proxy i przekaźnik do sieci każdego komputera po nazwie kontenera.

1. Na hoście komputerów rozpakuj to samo wydanie i skopiuj `.env` i `images.env` z hosta aplikacji.
2. W pliku compose na hoście komputerów opublikuj port nadzorcy tylko na prywatnym interfejsie, na przykład w `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Pobierz i uruchom tylko te usługi:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Na obu hostach ustaw `TURN_PUBLIC_HOST` na nazwę wskazującą host komputerów i otwórz tam 3478 (UDP i TCP).
5. Na hoście aplikacji plik compose ustawia `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` we wspólnym bloku `x-casama`. Zmień to na prywatny adres hosta komputerów (`http://10.0.0.2:8788`), a potem zatrzymaj i usuń lokalne usługi `supervisor`, `egress` i `turn`.
6. Połącz oba hosty przez sieć prywatną albo WireGuard. Nadzorca sprawdza `SUPERVISOR_TOKEN` przy każdym wywołaniu, ale nigdy nie powinien być osiągalny z internetu.

Gdy komputery są na innym hoście, ich archiwa są w wolumenie `objects` tego hosta. Zrób kopię zapasową tam albo przejdź na [magazyn obiektów S3](/self-hosting/configuration#object-storage), żeby oba hosty widziały ten sam magazyn. Dodaj node-exporter hosta komputerów do ustawień Prometheus, żeby dostawać jego alerty o pamięci.

## Kubernetes

Wykres Helm jest planowany w późniejszym wydaniu. Dziś serwer hostowany samodzielnie działa na Docker Compose.

## Nieaktywne konta

**Admin → Przegląd → Nieaktywne konta** ustawia każdy krok reguły nieużywanych kont na **Wył.**, **Raport** albo **Wł.** Domyślnie wszystko jest **Wył.** **Raport** tylko zlicza, co by się stało. **Wł.** działa 14 dni po naciśnięciu **Wyślij e-mail do wszystkich o regule**. Zadanie działa codziennie o 04:05 UTC. Codzienne czyszczenie archiwów komputerów usuwa też na wpół zapisane wysyłki i archiwa bez odwołań; odmawia działania, jeśli usunęłoby więcej niż połowę magazynu. Regułę opisuje [Nieaktywne konta](/guide/privacy#inactive-accounts).

## Powiązane

- [Własny serwer](/self-hosting/)
- [Konfiguracja](/self-hosting/configuration)
- [Dostawcy komputerów](/self-hosting/computers)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
