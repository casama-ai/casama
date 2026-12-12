# CLI

`casama` to klient wiersza poleceń dla Casama. Łączy się z dowolnym serwerem Casama: logowanie, zarządzanie przestrzeniami roboczymi i ich osobami, kluczami modeli i botami, czat z botem i obserwowanie jego pracy, czytanie rozmów i zarządzanie nimi, zatwierdzenia, rutyny, zadania, obserwacje, pamięć, umiejętności, wtyczki, aplikacje, sekrety, wiedza, kanały, projekty, Biblioteka i rozliczenia, sięganie do komputera bota, przenoszenie rutyn i umiejętności jako plików oraz uruchamianie własnego serwera. Każde polecenie może wypisać JSON dla skryptów.

## Instalacja

### Homebrew (macOS i Linux)

```sh
brew install stackwares/tap/casama
```

### Binaria wydań

Każde wydanie CLI na [GitHubie](https://github.com/casama-ai/casama-releases/releases) (z tagiem `cli-v<version>`) ma natywny plik binarny dla każdej platformy, a obok niego plik z sumą kontrolną SHA-256:

| Platforma | Plik |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Plik binarny jest samodzielny: nie potrzeba środowiska Dart.

### Ze źródeł

Z [SDK Dart](https://dart.dev/get-dart) w wersji 3.13 lub nowszej i klonem repozytorium:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Połącz się i zaloguj

CLI łączy się z Casama Cloud (`https://api.casama.ai`), dopóki nie wskażesz mu czegoś innego. Dla własnego serwera zapisz jego adres raz, a potem zaloguj się:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` pyta o hasło (albo czyta `CASAMA_PASSWORD`). Jeśli twoje konto ma logowanie dwuetapowe, pyta o kod z aplikacji uwierzytelniającej (albo przyjmuje `--code` lub `CASAMA_2FA_CODE`). Z `--magic-link` wysyła ci e-mailem jednorazowy kod i prosi o jego wpisanie zamiast hasła. W skrypcie zaloguj się kodem w dwóch przebiegach: `casama login -e <email> --magic-link </dev/null` wysyła e-mail i kończy (na wejściu nie ma kodu), a potem `casama login -e <email> --magic-code <code>` loguje bez wysyłania kolejnego.

Większość poleceń działa w jednej przestrzeni roboczej. Ustaw domyślną, żeby nie podawać `--org` za każdym razem:

```sh
casama org list
casama org use acme
```

### Gdzie są ustawienia

| Plik | Co zawiera |
| --- | --- |
| `~/.config/casama/config.json` | Zapisany `api_url` i domyślny `org` |
| `~/.config/casama/session.json` | Twoja sesja (tokeny dostępu i odświeżania), czytelna tylko dla ciebie |

W Windows folder to `%APPDATA%\casama`. Ustaw `CASAMA_CONFIG_DIR`, aby użyć innego folderu, na przykład osobnego dla każdego serwera. CLI odświeża sesję samo; `casama logout` ją usuwa.

Adres API pochodzi, w kolejności, z: `--api`, `CASAMA_API_URL`, zapisanego `api_url` i wreszcie `https://api.casama.ai` (Casama Cloud). `casama config` pokazuje używany.

## Opcje globalne

| Opcja | Znaczenie |
| --- | --- |
| `--api <url>` | Bazowy adres URL API dla tego polecenia |
| `--json` | Wypisz JSON zamiast tekstu (zobacz [Skrypty](#scripting-with-json)) |
| `--version` | Wypisz wersję CLI |
| `-h`, `--help` | Pomoc dla dowolnego polecenia, także `casama help <command>` |

Opcje globalne podawaj przed poleceniem: `casama --json bot list`.

Wiele poleceń przyjmuje `--org` (`-o`): slug lub identyfikator przestrzeni roboczej. Bez niego używają domyślnej z `casama org use`. Boty można wskazywać identyfikatorem lub nazwą (wielkość liter nie ma znaczenia).

Polecenia, które usuwają, unieważniają, resetują lub wydają pieniądze, tylko mówią, co by zrobiły, chyba że podasz `--yes` (`-y`). Z `--json` wypisują `{"would": ..., "confirm": "--yes"}`. Opcje z długim tekstem (`--persona`, `--instructions`, `--notes` i podobne) przyjmują `@file`, aby wczytać tekst z pliku.

## Polecenia

### Konto i logowanie

| Polecenie | Co robi |
| --- | --- |
| `casama config [--api-url <url>]` | Pokaż adres API i folder konfiguracji; z `--api-url` zapisz adres |
| `casama signup --email <email> [--password <pw>]` | Utwórz konto. Jeśli serwer wyśle e-mail z potwierdzeniem, potwierdź go, a potem zaloguj się. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Zaloguj się. `-e` to skrót od `--email`. `--code` to kod logowania dwuetapowego; `--magic-code` to jednorazowy kod z e-maila. |
| `casama logout` | Zapomnij zapisaną sesję |
| `casama whoami` | Twój e-mail i twoje przestrzenie robocze z twoją rolą w każdej |
| `casama pair` | Pokaż kod QR, który loguje telefon jako ty, na serwerze, na który wskazuje to CLI. Działa raz, przez pięć minut. Nie udostępniaj go: ktokolwiek go zeskanuje, zostanie zalogowany jako ty. |
| `casama account export [-o <file.zip>]` | Pobierz wszystko, co możesz zobaczyć, jako ZIP z plikami JSON (domyślnie `casama-export-<date>.zip`) |
| `casama account delete [--confirm <email>]` | Usuń swoje konto i przestrzenie robocze, których jesteś jedynym właścicielem, po okresie karencji. Prosi o wpisanie twojego e-maila, chyba że podasz `--confirm`. |

`--email` może też pochodzić z `CASAMA_EMAIL`, a `--password` z `CASAMA_PASSWORD`.

`pair` działa z każdym serwerem, także z Casama Cloud. Jeśli serwer odpowiada tylko na twoim własnym komputerze lub w twojej sieci, `pair` to mówi: telefon w innym miejscu najpierw potrzebuje [zdalnego dostępu](#self-hosting-selfhost) (`casama selfhost remote on`).

### Przestrzenie robocze: `org` i `invite`

| Polecenie | Co robi |
| --- | --- |
| `casama org list` | Twoje przestrzenie robocze: slug, nazwa i rola |
| `casama org create <name> [--slug <slug>]` | Utwórz przestrzeń roboczą; zostajesz jej właścicielem |
| `casama org use <slug or id>` | Ustaw domyślną przestrzeń roboczą dla innych poleceń |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Zaproś kogoś do domyślnej przestrzeni roboczej albo do `--org` (rola domyślnie `member`) |
| `casama invite accept <token>` | Dołącz do przestrzeni roboczej z tokenem zaproszenia |
| `casama org members` | Osoby w przestrzeni roboczej i ich role |
| `casama org invites` | Oczekujące zaproszenia e-mailem |
| `casama org invite-resend <invite id>` | Wyślij ponownie oczekujący e-mail z zaproszeniem |
| `casama org invite-revoke <invite id> [--yes]` | Anuluj oczekujące zaproszenie |
| `casama org invite-batch <file> [--role member\|admin]` | Zaproś wiele osób z pliku z adresami e-mail |
| `casama org invite-links` | Linki z zaproszeniem, przez które ludzie mogą dołączyć |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Utwórz link z zaproszeniem |
| `casama org invite-link-delete <link id> [--yes]` | Wyłącz link z zaproszeniem |
| `casama org requests` | Osoby czekające na dołączenie przez link, który wymaga zatwierdzenia |
| `casama org request <request id> approve\|deny` | Zatwierdź lub odrzuć prośbę o dołączenie |
| `casama org rename <new name>` | Zmień nazwę przestrzeni roboczej |
| `casama org settings [key=value ...]` | Pokaż ustawienia przestrzeni roboczej albo zmień niektóre |
| `casama org mcp-keys` | Klucze, których inne narzędzia używają do dostępu do przestrzeni roboczej przez MCP |
| `casama org mcp-key-create <name>` | Utwórz klucz MCP. Klucz jest pokazywany raz. |
| `casama org mcp-key-delete <key id> [--yes]` | Unieważnij klucz MCP; narzędzia, które go używają, przestają działać |
| `casama org git-sync` | Pokaż synchronizację Git plików przestrzeni roboczej |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Ustaw lub zmień repozytorium Git, z którym synchronizują się pliki przestrzeni roboczej |
| `casama org git-sync-run` | Synchronizuj z Git teraz |
| `casama org git-sync-off [--yes]` | Usuń konfigurację synchronizacji Git |
| `casama org encryption` | Pokaż stan szyfrowania przestrzeni roboczej. Zmiany kluczy są dostępne tylko przez API. |

Wszystkie polecenia `org` oprócz `list`, `create` i `use` przyjmują `--org`. Gdy serwer nie ma dostawcy e-maili, `org invite` wypisuje wiersz `casama invite accept <token>`, który wyślij tej osobie samodzielnie.

### Klucze modeli: `credential`

Klucze modeli są przechowywane w sejfie serwera i nigdy więcej nie są pokazywane. `key` to alias `credential`.

| Polecenie | Co robi |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Dodaj klucz. Pyta o niego (albo czyta `CASAMA_MODEL_KEY`), gdy brakuje `--key`. `--label` domyślnie to `Default`. |
| `casama credential list` | Klucze w przestrzeni roboczej: identyfikator, dostawca, etykieta, ostatnie 4 znaki i stan testu. Plan ChatGPT pokazuje zamiast tego swoje konto i stan. |
| `casama credential test <id> [--model <model>]` | Sprawdź klucz jednotokenowym wywołaniem. Kończy z kodem 1, jeśli się nie uda. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Połącz swój plan ChatGPT w przeglądarce, aby twoje boty mogły działać na nim zamiast na kluczu API. Z planu możesz korzystać tylko ty. `--no-browser` tylko wypisuje link. |
| `casama credential remove <id>` | Usuń klucz (logowanie ChatGPT jest najpierw unieważniane) |

`add`, `list` i `chatgpt` przyjmują `--org`. `--provider` to jedno z: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Dla `openai_compatible` podaj `--base-url` (na przykład `http://localhost:11434/v1`); klucz jest opcjonalny. `chatgpt` połącz przez `credential chatgpt`, a nie `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Boty: `bot`

| Polecenie | Co robi |
| --- | --- |
| `casama bot list` | Boty, z których możesz korzystać: identyfikator, nazwa, status, model główny i widoczność |
| `casama bot create <name> --credential <id> [options]` | Utwórz bota |
| `casama bot show <bot>` | Model, autonomia, budżet, widoczność i osobowość bota |
| `casama bot export <bot> [--out <file>] [--memories]` | Bot jako plik do udostępnienia. Nie ma kluczy, a zapisy w pamięci tylko z `--memories`. Wypisuje go, chyba że podano `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Utwórz bota z pliku zrobionego przez `bot export`. Zapisy w pamięci i rutyny przychodzą razem z nim, chyba że je wyłączysz. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Utwórz link, dzięki któremu ktoś inny doda kopię bota. Domyślnie działa 30 dni (od 1 do 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Pokaż proaktywne wiadomości od bota albo je zmień: godzinę codziennego podsumowania, jak często skanować (od 1 do 24 godzin) i najwyższe dzienne wydatki (do 100) |
| `casama bot starters <bot>` | Sugerowane pierwsze wiadomości w pustym czacie bota |

Opcje dla `bot create`:

| Opcja | Znaczenie |
| --- | --- |
| `-k`, `--credential <id>` | Klucz modelu dla modeli bota (wymagany) |
| `-m`, `--model <model>` | Model główny. Domyślnie wartość domyślna serwera dla dostawcy klucza albo, gdy jej nie ma (plan ChatGPT, własny punkt końcowy), pierwszy model z listy klucza. |
| `--fallback <model>` | Model zapasowy na tym samym kluczu; powtórz dla kolejnych, w kolejności |
| `--cheap-model <model>` | Tańszy model do podsumowań, pamięci i wiadomości od bota. Bez niego podsumowania i pamięć używają małego modelu dostawcy (a w razie braku głównego), a wiadomości od bota używają głównego. |
| `--persona <text>` | Instrukcje albo `@file.md`, aby wczytać je z pliku |
| `--autonomy <level>` | `ask_always`, `ask_risky` (domyślnie) lub `autonomous` |
| `--private` | Tylko ty możesz widzieć i używać bota |
| `--run-budget <usd>` | Najwięcej, ile może wydać jedno uruchomienie |
| `--daily-budget <usd>` | Najwięcej, ile bot może wydać w ciągu dnia |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Czat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Z wiadomością `chat` ją wysyła, strumieniuje uruchomienie i kończy. Bez niej zaczyna interaktywny czat; pusty wiersz, `/exit` lub `/quit` go kończy. Każde wywołanie zaczyna nową rozmowę i wypisuje jej identyfikator; podaj `-c <id>` (`--conversation`), aby kontynuować jedną z nich.

Odpowiedź trafia na stdout. Kroki narzędzi (`→ tool`, `✓ result`, `✗ error`), zapisy w pamięci, umiejętności i podsumowanie kosztów trafiają na stderr, więc możesz przekierować samą odpowiedź:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

W terminalu naciśnij Ctrl+C raz, aby anulować uruchomienie, dwa razy, aby wyjść. (W Windows Ctrl+C kończy CLI bez anulowania uruchomienia; użyj `casama runs cancel`.)

### Rozmowy: `chats`

| Polecenie | Co robi |
| --- | --- |
| `casama chats list <bot>` | Rozmowy bota, od najnowszych |
| `casama chats show <conversation id> [--limit <n>]` | Wypisz rozmowę: kto, kiedy i co powiedział. `-n` to skrót od `--limit`: tylko ostatnie `n` wiadomości. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Pobierz rozmowę (domyślnie Markdown). Wypisuje ją, chyba że podano `--out`. |
| `casama chats rename <conversation id> <title>` | Nadaj rozmowie nowy tytuł |
| `casama chats share <conversation id> [--stop]` | Utwórz publiczny link tylko do odczytu; `--stop` sprawia, że link przestaje działać |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Edytuj wysłaną wiadomość. Rozmowa rozwidla się w tym miejscu, a bot odpowiada ponownie. |
| `casama chats branch <conversation id> --from <message id>` | Przełącz na gałąź zawierającą wiadomość (powstałą przez edycję wiadomości) |
| `casama chats message-delete <conversation id> <message id> --yes` | Usuń jedną wiadomość |
| `casama chats delete <conversation id> --yes` | Usuń rozmowę |
| `casama chats clear <bot> --yes` | Usuń wszystkie rozmowy bota |

`list` i `clear` przyjmują `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Uruchomienia: `runs`

| Polecenie | Co robi |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Strumieniuj zdarzenia uruchomienia do jego końca, zaczynając po `seq` (domyślnie 0) |
| `casama runs cancel <run id>` | Anuluj uruchomienie i uruchomienia pomocników, które zaczęło |
| `casama runs show <run id>` | Jedno uruchomienie: status, bot, czasy i koszt |
| `casama runs usage <run id>` | Czego użyło uruchomienie i ile to kosztowało |

`runs watch` nadrabia zdarzenia, które ominąłeś, a potem śledzi na żywo i łączy się ponownie samo, gdy połączenie spadnie.

### Zatwierdzenia: `approvals`

| Polecenie | Co robi |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Zatwierdzenia, o które proszą boty (domyślnie `pending`) |
| `casama approvals approve <approval id> [--always]` | Zezwól na to, o co prosi bot; `--always` zezwala też na to narzędzie od teraz |
| `casama approvals deny <approval id>` | Odrzuć |

### Rutyny: `routines`

| Polecenie | Co robi |
| --- | --- |
| `casama routines list [--bot <bot>]` | Rutyny w przestrzeni roboczej albo jednego bota |
| `casama routines show <routine id>` | Jedna rutyna: harmonogram, stan i instrukcje |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Utwórz rutynę dla bota |
| `casama routines edit <routine id> [options]` | Zmień rutynę. Zmieniają się tylko podane opcje. |
| `casama routines run <routine id> [--watch]` | Uruchom rutynę teraz; `-w` strumieniuje uruchomienie do końca |
| `casama routines delete <routine id> --yes` | Usuń rutynę |

Opcje dla `routines create` i `routines edit`:

| Opcja | Znaczenie |
| --- | --- |
| `--name <name>` | Nazwa rutyny |
| `--schedule <cron>` | Harmonogram cron, na przykład `"0 9 * * 1-5"` (dni robocze o 9) |
| `--at <time>` | Uruchom raz o tej godzinie zamiast tego, na przykład `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Co bot ma robić, albo `@file` |
| `--timezone <zone>` | Strefa IANA, na przykład `Europe/Berlin` |
| `--ends-at <date>` | Zatrzymaj po tej dacie |
| `--max-runs <n>` | Zatrzymaj po tylu uruchomieniach |
| `--notify`, `--no-notify` | Powiadom cię, gdy się skończy |
| `--enable`, `--disable` | Tylko `edit`: włącz lub wyłącz rutynę |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Zadania: `tasks`

| Polecenie | Co robi |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Zadania w przestrzeni roboczej. Ukończone zadania są ukryte, chyba że podasz `--all`. `-s` to skrót od `--status`. |
| `casama tasks add <title> [options]` | Dodaj zadanie |
| `casama tasks edit <id> [options]` | Zmień zadanie. Zmieniają się tylko podane opcje. |
| `casama tasks done <id>` | Oznacz zadanie jako ukończone |
| `casama tasks comment <id> <text>` | Dodaj komentarz |
| `casama tasks comments <id>` | Pokaż komentarze do zadania |
| `casama tasks delete <id> --yes` | Usuń zadanie i jego komentarze |

Opcje dla `tasks add` i `tasks edit`:

| Opcja | Znaczenie |
| --- | --- |
| `--title <title>` | Tylko `edit`: nowy tytuł |
| `--bot <bot>` | Przydziel zadanie temu botowi (nazwa lub identyfikator) |
| `--due <date>` | Termin, na przykład `2026-12-01` |
| `--notes <text>` | Szczegóły albo `@file` |
| `--status <status>` | `todo` (domyślnie dla `add`), `in_progress`, `in_review`, `blocked` lub `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` lub `none` |
| `--label <label>` | Tylko `add`: etykieta; powtórz dla kolejnych |
| `--done` | Tylko `edit`: oznacz jako ukończone |

### Obserwacje: `watchers`

Obserwacja sprawdza stronę i budzi bota, gdy ta się zmieni.

| Polecenie | Co robi |
| --- | --- |
| `casama watchers list <bot>` | Obserwacje bota |
| `casama watchers add <bot> <url> [options]` | Obserwuj stronę |
| `casama watchers edit <id> --pause\|--resume` | Przestań na razie sprawdzać albo zacznij znowu |
| `casama watchers delete <id> --yes` | Zatrzymaj i usuń obserwację |

Opcje dla `watchers add`:

| Opcja | Znaczenie |
| --- | --- |
| `--name <name>` | Nazwa obserwacji (domyślnie: adres) |
| `--anchor <text>` | Porównuj od tego tekstu (etykieta tuż przed istotną częścią) |
| `--chars <n>` | Ile znaków po kotwicy porównywać |
| `--condition <words>` | Co liczy się jako zmiana warta obudzenia bota, opisane słowami |
| `--every <minutes>` | Sprawdzaj co tyle minut |
| `--where server\|mine` | `server` czyta strony publiczne; `mine` czyta strony wymagające logowania w twojej własnej przeglądarce |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Pamięć: `memory`

| Polecenie | Co robi |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Zapisy w pamięci bota, najpierw przypięte (oznaczone `*`). `-s` to skrót od `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Zmień tekst zapisu w pamięci albo go przypnij, aby był zawsze pamiętany |
| `casama memory delete <bot> <memory id> --yes` | Sprawia, że bot zapomina jeden zapis w pamięci |
| `casama memory import <bot> <file or -> [--dry-run]` | Zapisz w pamięci to, co odpowiedział inny asystent na `import-prompt`; `-` czyta standardowe wejście. `--dry-run` pokazuje, co zostałoby zapisane, i niczego nie zapisuje. |
| `casama memory import-prompt` | Wypisz prompt do wklejenia innemu asystentowi (ChatGPT, Claude), aby wypisał, co o tobie wie |

### Użycie: `usage`

| Polecenie | Co robi |
| --- | --- |
| `casama usage [--period day\|month]` | Koszt i tokeny według botów od początku dnia lub miesiąca (domyślnie `month`). Czas komputera, którego żaden bot nie używał, pokazuje się jako osobny wiersz. |

### Komputery: `computer`

Każde polecenie `computer` oprócz `status` działa na jednym komputerze: `--computer <id>` (`-c`) albo na komputerze zespołu przestrzeni roboczej, gdy to pominiesz. Wszystkie przyjmują `--org`.

| Polecenie | Co robi |
| --- | --- |
| `casama computer status` | Komputery w przestrzeni roboczej: identyfikator, nazwa, stan, profil i ostatnia aktywność |
| `casama computer start` | Uruchom komputer albo obudź go ze snu |
| `casama computer stop` | Zapisz jego pliki w magazynie i uśpij go |
| `casama computer shell` | Otwórz w nim interaktywny terminal; wpisz `exit`, aby wyjść |
| `casama computer files ls [path]` | Wypisz folder |
| `casama computer files get <path> [-O <local file>]` | Pobierz plik na stdout albo do pliku przez `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Prześlij plik |
| `casama computer files rm <path>` | Usuń plik |
| `casama computer checkpoints` | Punkty przywracania, od najnowszych |
| `casama computer restore <checkpoint id>` | Wróć do punktu przywracania. To zastępuje pliki komputera. |
| `casama computer checkpoint [--label <name>]` | Utwórz punkt przywracania teraz (domyślna etykieta `Saved from the CLI`) |
| `casama computer restart` | Uśpij i uruchom ponownie. Pliki zostają. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Zresetuj do świeżego systemu, zachowując twoje pliki. `--erase` opróżnia też folder domowy, jak nowy komputer. Punkt przywracania jest najpierw zapisywany, chyba że podasz `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Uruchom ponownie na nowszym systemie teraz. Pliki zostają; otwarte okna i programy się zamykają. `--force` restartuje nawet podczas działania polecenia. |
| `casama computer processes` | Programy działające na komputerze |
| `casama computer kill <pid>` | Zatrzymaj program po jego PID (zobacz `processes`) |
| `casama computer screenshot [-O <file>]` | Zapisz obraz ekranu (domyślnie `screenshot.png`) |
| `casama computer vitals` | Obecne użycie procesora, pamięci i dysku |
| `casama computer storage` | Zajęte miejsce na dysku, według kategorii |
| `casama computer storage-clean [--yes]` | Zwolnij miejsce, usuwając pamięć podręczną i pliki tymczasowe (nigdy `~/workspace`) |
| `casama computer history` | Co się działo z komputerem, od najnowszych |
| `casama computer usage` | Czas komputera i koszt w tym miesiącu |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Zobacz [Komputery](/guide/computers), czym jest komputer bota.

### Umiejętności: `skills`

| Polecenie | Co robi |
| --- | --- |
| `casama skills catalog [query]` | Umiejętności, które możesz zainstalować; dodaj słowa, aby wyszukać |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Zainstaluj umiejętność z katalogu albo z adresu GitHub. `--bot` instaluje tylko dla jednego bota; `--gallery` oznacza, że identyfikator pochodzi z galerii. Umiejętność z GitHuba najpierw pokazuje podgląd; `--yes` ją instaluje. |
| `casama skills stats <skill id>` | Jak często umiejętność jest używana i jak często działa |
| `casama skills update <skill id> [--yes]` | Pokaż oczekującą aktualizację umiejętności; `--yes` ją stosuje |

### Wtyczki: `plugins`

Wtyczki dodają botowi umiejętności i narzędzia z repozytorium Git. Zobacz [Wtyczki](/develop/plugins).

| Polecenie | Co robi |
| --- | --- |
| `casama plugins list --bot <bot>` | Wtyczki zainstalowane u bota |
| `casama plugins preview <git url> [--commit <sha>]` | Co wtyczka by zainstalowała i do czego ma dostęp |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Zainstaluj wtyczkę. Najpierw pokazuje podgląd; `--yes` instaluje. Samo `--secret NAME` pyta o wartość. `--device` uruchamia ją na twoim własnym komputerze. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Pokaż, co zmienia aktualizacja; `--yes` ją stosuje |
| `casama plugins settings <plugin id> key=value...` | Zmień ustawienia wtyczki |
| `casama plugins remove <plugin id> --yes` | Usuń wtyczkę z jej bota |

### Aplikacje: `apps`

| Polecenie | Co robi |
| --- | --- |
| `casama apps list [--connected]` | Aplikacje, które możesz połączyć (Slack, GitHub, ...) i które są połączone; `--connected` pokazuje tylko twoje połączenia, z ich identyfikatorami |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Połącz aplikację. Logowanie otwiera się w przeglądarce, a polecenie czeka na nie do 3 minut. Metoda domyślnie to najlepsza, jaką oferuje aplikacja; bez `--api-key` pyta o klucz. |
| `casama apps test <connection id \| app id \| name>` | Sprawdź, czy połączenie działa, i wypisz jego narzędzia |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Zmień ryzyko narzędzia, aby boty najpierw pytały; powtórz `--risk` dla kolejnych |
| `casama apps remove <connection> --yes` | Odłącz aplikację |

### Sekrety: `secrets`

Sekrety to klucze API i hasła, których mogą używać boty. CLI nigdy nie pokazuje ich wartości.

| Polecenie | Co robi |
| --- | --- |
| `casama secrets list` | Nazwy sekretów i miejsca, w których można ich używać |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Zapisz sekret. `--host` to host, do którego może być wysyłany; powtórz dla kolejnych. `--bot` ogranicza go do bota (domyślnie: wszystkie); powtórz dla kolejnych. `--kind totp` zapisuje ziarno dwuetapowe. Bez `--value` pyta o wartość i nic nie jest wyświetlane. |
| `casama secrets remove <id \| name> --yes` | Usuń sekret |
| `casama secrets requests [--all]` | Sekrety, o które proszą cię boty; `--all` obejmuje też zrealizowane i wygasłe prośby |
| `casama secrets fulfill <request id> [--value <secret>]` | Daj botowi sekret, o który prosił. Bez `--value` pyta o wartość. |
| `casama secrets decline <request id>` | Odmów botowi |

### Wiedza: `knowledge`

Źródła wiedzy to strony internetowe, repozytoria i pliki, które boty mogą przeszukiwać.

| Polecenie | Co robi |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Źródła wiedzy przestrzeni roboczej albo jednego bota |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Dodaj źródło |
| `casama knowledge sync <id>` | Wczytaj źródło ponownie teraz |
| `casama knowledge remove <id> --yes` | Usuń źródło i to, co z niego wczytano |

Opcje dla `knowledge add`:

| Opcja | Znaczenie |
| --- | --- |
| `-b`, `--bot <bot>` | Przydziel źródło tylko jednemu botowi (domyślnie: cała przestrzeń robocza) |
| `--url <url>` | Strona internetowa do wczytania |
| `--max-pages <n>` | Liczba stron do wczytania ze strony internetowej |
| `--repo <url>` | Adres URL repozytorium GitHub |
| `--sync-every-hours <n>` | Wczytuj repozytorium ponownie tak często |
| `-f`, `--file <file>` | Plik do przesłania; powtórz dla kolejnych |
| `--integration <id>` | Identyfikator połączenia, z którego czytać, używany z `--documents` |
| `--documents <json>` | Lista JSON z `{tool, args, title}` albo `@file` |

### Kanały: `channels`

Kanały to miejsca, w których można skontaktować się z botem.

| Polecenie | Co robi |
| --- | --- |
| `casama channels list --bot <bot>` | Kanały bota |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Dodaj kanał. `<kind>` to `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` lub `jira`. Każdą opcję można powtarzać; samo `--secret key` pyta o wartość. Dla Slacka użyj `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Połącz bota ze Slackiem. Otwiera stronę instalacji Slacka. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Zmień nazwę kanału, zastąp dozwolonych nadawców albo włącz lub wyłącz kanał |
| `casama channels events <id>` | Ostatnie wiadomości przychodzące i wychodzące z kanału |
| `casama channels remove <id> --yes` | Usuń kanał |

### Projekty: `projects`

Projekt ma cel, plan i kamienie milowe, które realizuje bot prowadzący.

| Polecenie | Co robi |
| --- | --- |
| `casama projects list` | Projekty przestrzeni roboczej |
| `casama projects show <project id>` | Jeden projekt z jego planem i kamieniami milowymi |
| `casama projects create <name> --bot <bot> [options]` | Zacznij projekt prowadzony przez bota |
| `casama projects edit <project id> [options]` | Zmień projekt. Zmieniają się tylko podane opcje. |
| `casama projects approve-plan <project id>` | Zatwierdź zaproponowany plan, aby bot zaczął pracę |
| `casama projects signoff <project id> <milestone id>` | Odbierz ukończony kamień milowy |

Opcje dla `projects create` i `projects edit`:

| Opcja | Znaczenie |
| --- | --- |
| `--title <title>` | Tylko `edit`: nowa nazwa |
| `--status <status>` | Tylko `edit`: `active`, `paused`, `cancelled` lub `done` |
| `--goal <text>` | Do czego służy projekt, albo `@file` |
| `--done <text>` | Kiedy uznaje się go za ukończony, albo `@file` |
| `--plan <markdown>` | Tylko `edit`: plan, albo `@file` |
| `--budget <usd>` | Limit wydatków w USD |
| `--deadline <date>` | Termin, na przykład `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Pozwól botowi pracować dalej bez pytania |

### Biblioteka: `library`

Biblioteka zawiera pliki i strony, które stworzyły twoje boty.

| Polecenie | Co robi |
| --- | --- |
| `casama library list [options]` | Pliki i strony stworzone przez boty |
| `casama library show <id>` | Szczegóły jednego pliku lub strony |
| `casama library download <id> [--out <path>]` | Zapisz plik lub stronę na tym komputerze. `-O` to skrót od `--out`: plik lub folder (domyślnie: nazwa elementu, w bieżącym folderze). |
| `casama library duplicate <id>` | Utwórz kopię |
| `casama library rename <id> <new title>` | Nadaj nowy tytuł |
| `casama library delete <id> --yes` | Usuń. Można go przywrócić przez 30 dni, potem znika. |
| `casama library restore <id>` | Przywróć coś usuniętego w ciągu ostatnich 30 dni (zobacz `list --deleted`) |

Opcje dla `library list`:

| Opcja | Znaczenie |
| --- | --- |
| `--project <id>` | Tylko ten projekt |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` lub `file` |
| `-s`, `--search <words>` | Przeszukaj tytuły |
| `--bot <bot>` | Tylko to, co stworzył ten bot |
| `--deleted` | Pokaż to, co usunięto w ciągu ostatnich 30 dni |
| `--limit <n>` | Ile, od 1 do 100 |

### Rozliczenia: `billing`

| Polecenie | Co robi |
| --- | --- |
| `casama billing show` | Plan, okres, stanowiska i kredyty |
| `casama billing usage` | Rozliczalne użycie w tym miesiącu i ostatnie wpisy kredytów |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Rozpocznij płatność za plan (okres domyślnie `monthly`). Zmiana planu może cię obciążyć, więc bez `--yes` tylko mówi, co by się stało. Otwiera stronę płatności, chyba że podasz `--no-browser`. |
| `casama billing portal [--no-browser]` | Otwórz stronę zarządzania metodami płatności i fakturami. Z `--no-browser` tylko wypisuje link. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Rutyny i umiejętności jako pliki: `files`

| Polecenie | Co robi |
| --- | --- |
| `casama files export <folder>` | Zapisz rutyny i umiejętności przestrzeni roboczej do folderu |
| `casama files import <folder> [--dry-run]` | Utwórz i zaktualizuj rutyny i umiejętności z folderu. Kończy z kodem 1, jeśli jakiś plik miał błąd. |

Oba są dla administratorów przestrzeni roboczej. `import` pomija pliki i foldery, których nazwy zaczynają się od `.` (więc `.git` jest bezpieczny), niczego nie usuwa i wypisuje `+` dla utworzonych, `~` dla zaktualizowanych i `!` dla błędów. Format opisuje [Rutyny i umiejętności jako pliki](/develop/workspace-files).

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Witryny i domeny: `sites` i `domains`

| Polecenie | Co robi |
| --- | --- |
| `casama sites list` | Opublikowane witryny przestrzeni roboczej |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Umieść stronę w internecie pod `<name>.<sites zone>`; strona staje się publiczna |
| `casama sites unpublish <page id>` | Zdejmij z internetu; strona znów staje się prywatna |
| `casama domains list` | Domeny i ich stany |
| `casama domains show <domain>` | Hosty, stany i rekordy DNS do dodania, z tym, co DNS pokazuje teraz |
| `casama domains connect <name> [--page <page id>]` | Połącz domenę, którą posiadasz (administratorzy), i wypisz rekordy do dodania |
| `casama domains check <domain>` | Sprawdź teraz DNS i certyfikat |
| `casama domains disconnect <domain>` | Odłącz ją; kupiona domena pozostaje zarejestrowana |

`<domain>` to nazwa lub identyfikator. Kupowanie, odnawianie i przenoszenie domeny odbywa się w aplikacji. Zobacz [Witryny i domeny](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Własny serwer: `selfhost`

`selfhost` instaluje i uruchamia [własny](/self-hosting/) serwer z Docker Compose. Nie potrzebuje kodu źródłowego: `install` pobiera wydanie. Pozostałe polecenia uruchamiaj z folderu instalacji albo wskaż go przez `--dir <path>` (lub `CASAMA_SELFHOST_DIR`). `--dir` idzie zaraz po `selfhost`: `casama selfhost --dir /srv/casama status`. Gdy zdalny dostęp jest włączony, `up`, `down`, `status` i `logs` obejmują konektor Casama Link (jego usługa to `connector`).

| Polecenie | Co robi |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Pobierz najnowsze wydanie, zapisz jego ustawienia i sekrety, pobierz obrazy i uruchom serwer |
| `casama selfhost update` | Zrób kopię zapasową, zainstaluj najnowsze wydanie i sprawdź jego stan; wraca do poprzednich obrazów, jeśli kontrola się nie powiedzie |
| `casama selfhost license` | Zobacz licencję serwera albo nadaj mu ją. Zobacz [Licencje](/self-hosting/licenses) |
| `casama selfhost license personal` | Zdobądź bezpłatną licencję osobistą swoim kontem Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Uruchamiaj boty serwera na modelach Casama Cloud, opłacanych z jednej z twoich przestrzeni roboczych Casama. Wymaga CLI zalogowanego na serwerze jako jego administrator |
| `casama selfhost cloud-models status` / `off` | Czy serwer używa modeli Casama Cloud i kto płaci; `off` przywraca każdego bota do klucza, którego używał wcześniej |
| `casama selfhost up` | Uruchom stos |
| `casama selfhost down` | Zatrzymaj stos; dane zostają |
| `casama selfhost status` | Usługi i ich stan |
| `casama selfhost logs [service...] [-f]` | Ostatnie 200 wierszy logów (domyślne usługi: `api` i `worker`); `-f` śledzi na bieżąco |
| `casama selfhost backup [options]` | Zrób kopię bazy danych, jej klucza Vault, archiwów komputerów, plików Biblioteki i `.env` do folderu z datownikiem |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Przywróć kopię zapasową. To zastępuje bieżące dane. |
| `casama selfhost remote on [options]` | Daj serwerowi na twoim własnym komputerze adres, do którego dotrze twój telefon, przez Casama Link: bez domeny i bez otwartych portów. Zatwierdź kod w przeglądarce; stos uruchamia się ponownie z adresem. |
| `casama selfhost remote off [-v]` | Wróć do dostępu tylko z tego komputera. Link i adres zostają na następny raz. |
| `casama selfhost remote status` | Adres, czy odpowiada z zewnątrz, a jeśli nie, gdzie się zatrzymuje |
| `casama selfhost remote link [options]` | Połącz serwer z własną domeną z Casama Cloud, aby jego powiadomienia docierały do aplikacji z App Store i Google Play. Nie tworzy adresu. |

Opcje dla `remote on` i `remote link`:

| Opcja | Znaczenie |
| --- | --- |
| `--name <name>` | Jak nazwać ten serwer w Casama Cloud (domyślnie: nazwa tej maszyny) |
| `--relink` | Połącz ponownie, nawet gdy ten serwer ma już klucz |
| `--no-browser` | Tylko wypisz link; nie próbuj otwierać przeglądarki |
| `-v`, `--verbose` | Pokaż wyniki instalatora podczas restartu serwera |
| `--cloud <url>` | Adres Casama Cloud, dla chmury, którą prowadzisz samodzielnie (albo `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Tylko `remote on`. Pozwól osobom, które zaprosiłeś, założyć konto, gdy zdalny dostęp jest włączony, albo zamknij rejestrację. Pominięte: zamknięte dla nowego adresu, bez zmian dla adresu, który już jest włączony. |

`remote on` wymaga działającego stosu i twojego własnego konta już założonego na serwerze: zdalny dostęp zamyka rejestrację, a do tego czasu pierwsze konto, które się zarejestruje, zostaje właścicielem serwera. Utwórz je najpierw w aplikacji albo przez `casama signup`. Więcej w [Używaj swojego serwera na telefonie](/self-hosting/remote-access).

Opcje `install`: `--domain` (domena publiczna z automatycznym HTTPS) albo `--local` (tylko ta maszyna, zwykły HTTP). Zobacz [Instalacja na serwerze](/self-hosting/server).

Opcje `backup`:

| Opcja | Znaczenie |
| --- | --- |
| `--out <folder>` | Dokąd trafiają kopie zapasowe (domyślnie `casama-backups`) |
| `--encrypt` | Zaszyfruj każdy plik przy użyciu [age](https://age-encryption.org) |
| `--recipient <key>` | Klucz publiczny age (`age1...`) lub klucz publiczny SSH, dla którego szyfrować; powtórz dla kolejnych. Czytane też z `CASAMA_BACKUP_RECIPIENTS` (oddzielone przecinkami). |
| `--keep <n>` | Zachowaj tylko `n` najnowszych kopii w `--out` |
| `--keep-days <n>` | Usuń kopie starsze niż `n` dni. Z `--keep` kopia odpada tylko wtedy, gdy wykracza poza oba limity. |

Szyfrowanie wymaga zainstalowanego programu `age`. Zaszyfrowana kopia wymaga do przywrócenia `--identity` (twojego pliku tożsamości age). Kopię bez klucza Vault da się przywrócić, ale zapisane sekrety (klucze modeli, logowania do aplikacji) trzeba będzie wprowadzić ponownie, chyba że nowa maszyna ma już oryginalny klucz. Harmonogramy kopii i ulepszenia opisuje [Operacje](/self-hosting/operations).

### Rozpocznij projekt: `init`

`init` tworzy szkielet projektu do budowania na Casama, z plikiem `AGENTS.md`, który mówi twojemu agentowi programistycznemu, jakie są reguły i limity formatu, jak sprawdzić pracę i gdzie jest dokumentacja. Działa offline i nie wymaga logowania.

| Polecenie | Co tworzy |
| --- | --- |
| `casama init plugin [folder]` | Wtyczkę [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` z serwerem Node MCP bez zależności w `server/`, umiejętność w `skills/<name>/`, plik `README.md` i workflow GitHub, który uruchamia sprawdzanie wtyczki |
| `casama init pack [folder]` | [Paczkę](/develop/packs): wtyczkę z góry plus `com.casama/` z botem, cotygodniową rutyną i jednym pytaniem |
| `casama init skill [folder]` | Jedną [umiejętność](/guide/skills): folder z plikiem `SKILL.md` nazwanym od niej |
| `casama init bot [folder]` | [Szablon bota](/develop/bot-templates), `<name>.casama-bot.json`, z przykładową umiejętnością i rutyną |
| `casama init routine [folder]` | [Plik rutyny](/develop/workspace-files#routine-files), `<name>.md`, dla `casama files import` |

Folder domyślnie to bieżący, a nazwa to nazwa folderu, małymi literami i z myślnikami (`My Plugin` staje się `my-plugin`). `--name <name>` (`-n`) ustawia ją zamiast tego: dla wtyczki lub umiejętności musi to być już poprawna nazwa; dla bota lub rutyny to nazwa wyświetlana, a plik jest od niej nazwany. `init` nigdy nie nadpisuje pliku, chyba że podasz `--force`; w przeciwnym razie nic nie zapisuje i kończy z kodem 1. Wypisuje zapisane pliki i co zrobić dalej.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Każdy `AGENTS.md` wskazuje [llms.txt](https://docs.casama.ai/llms.txt), wersję `.md` odpowiedniej strony, zestaw Casama dla agentów dla Claude Code (`/plugin marketplace add casama-ai/casama`, a potem `/plugin install casama-dev@casama`) i serwer MCP dokumentacji pod `https://api.casama.ai/mcp/docs`.

### Zacznij od galerii: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` zapisuje bota startowego z galerii jako [szablon bota](/develop/bot-templates) (`<id>.casama-bot.json` i `AGENTS.md`), z każdym pytaniem konfiguracji wypełnionym odpowiedzią domyślną. `casama init --from-gallery plugin/<id> [folder]` kopiuje z GitHuba folder sprawdzonej wtyczki z galerii w dokładnie tym commicie, który sprawdziła galeria. Folder domyślnie ma nazwę identyfikatora elementu. Jak inne polecenia `init`, nigdy nie nadpisuje pliku, chyba że podasz `--force`. Identyfikatory znajdziesz przez `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Paczki: `packs`

[Paczki](/develop/packs) przynoszą do przestrzeni roboczej boty, umiejętności, rutyny, aplikacje i style jedną instalacją.

| Polecenie | Co robi |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Pokazuje, co niesie paczka: boty, umiejętności, rutyny, aplikacje, style, narzędzia, pytania, sekrety i do czego ma dostęp |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Instaluje ją. Link instaluje commit pokazany w podglądzie; folder na tym komputerze jest wysyłany jako pliki. Odpowiada 202, gdy administrator zatwierdza paczki w tej przestrzeni roboczej |
| `casama packs list` | Zainstalowane paczki |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Pokazuje nowszą wersję jako różnice; `--yes` ją stosuje. To, co edytowałeś, zostaje twoje, chyba że `--take` to wskaże |
| `casama packs remove <pack id> [--delete-bots]` | Usuwa ją; jej boty i to, co edytowałeś, zostają, chyba że powiesz inaczej |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Zamienia boty w folder paczki albo link do udostępniania ważny 30 dni. Wiersze wyglądające jak klucze są wypisywane; `--share` je odrzuca, chyba że podasz `--ignore-findings` |

Wszystkie przyjmują `--org` jak inne polecenia przestrzeni roboczej.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### Galeria: `gallery`

| Polecenie | Co robi |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Przeszukuje [galerię](https://gallery.casama.ai) pod kątem umiejętności, aplikacji, rutyn, botów, wtyczek, zestawów i stylów. `--type` (`-t`) można podać więcej niż raz: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Wypisuje rodzaj i identyfikator każdego dopasowania, jego opis i stronę. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Pobiera kopię galerii dla serwera bez internetu: każdy plik katalogu, `manifest.json`, `manifest.sig` i pliki każdego elementu. |

`mirror` sprawdza każdy plik katalogu względem SHA-256 w `manifest.json`, a pliki każdego elementu względem skrótu w jego rekordzie katalogu, zanim cokolwiek zapisze. Z kluczem publicznym (`--public-key` lub `CASAMA_GALLERY_PUBLIC_KEY`) sprawdza też `manifest.sig`, podpis Ed25519 katalogu, i odrzuca brakujący lub błędny. Bez klucza mówi, że kopia nie ma sprawdzonego podpisu. `--json-only` pomija pliki elementów. Udostępnij folder przez HTTP i ustaw `GALLERY_URL` serwera na jego adres (zobacz [Konfiguracja](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Oba polecenia nie wymagają logowania. `--gallery <url>` (lub `CASAMA_GALLERY_URL`) kieruje je, tak samo jak `init --from-gallery`, na inny katalog ułożony w ten sam sposób.

## Skrypty z JSON

Z `--json` polecenie wypisuje wynik jako JSON na stdout, zwykle własną treść odpowiedzi API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` i `runs watch` wypisują jedną kopertę zdarzenia uruchomienia na wiersz (JSON Lines), w tym samym kształcie co [zdarzenia API HTTP](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Błędy trafiają na stderr jako `{"error": "<code>", "message": "..."}`. Kod to kod problemu z API, gdy jest (`forbidden`, `run_finished`, ...), albo jeden z własnych kodów CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` oraz `http_<status>` (na przykład `http_502`: serwer odpowiedział błędem, który nie był treścią problemu, często przez proxy lub zły adres). Nowsze polecenia dodają `file_not_found` (argument `@file` lub pliku, którego nie ma), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` nie znalazło adresów), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` i `connect_expired` (`apps connect`). `selfhost` dodaje `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` i `no_account`, a `selfhost remote` przekazuje kody Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` dodaje `file_exists`. `gallery` i `init --from-gallery` dodają `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` i `plugin_too_big`.
- Prompty (hasło, kod dwuetapowy) najpierw czytają zmienne środowiskowe, więc skrypty nigdy nie czekają na wpisanie: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Zmienne środowiskowe

| Zmienna | Do czego służy |
| --- | --- |
| `CASAMA_API_URL` | Adres API, gdy nie podano `--api` |
| `CASAMA_CONFIG_DIR` | Folder konfiguracji zamiast `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` dla `login` i `signup` |
| `CASAMA_PASSWORD` | Hasło dla `login` i `signup` |
| `CASAMA_2FA_CODE` | Kod logowania dwuetapowego dla `login` |
| `CASAMA_MODEL_KEY` | Klucz dla `credential add` |
| `CASAMA_APP_KEY` | Klucz API dla `apps connect --method api_key`, gdy nie podano `--api-key` |
| `CASAMA_SECRET_VALUE` | Wartość dla `secrets add` i `secrets fulfill`, gdy nie podano `--value` |
| `CASAMA_SELFHOST_DIR` | Katalog instalacji dla `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Odbiorcy age dla `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | Adres Casama Cloud dla `selfhost remote`, gdy nie podano `--cloud` |
| `CASAMA_GALLERY_URL` | Adres galerii dla `gallery` i `init --from-gallery`, gdy nie podano `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | Klucz publiczny, którym `gallery mirror` sprawdza `manifest.sig`, gdy nie podano `--public-key` |

## Kody wyjścia

| Kod | Znaczenie |
| --- | --- |
| 0 | Sukces |
| 1 | Błąd (wypisany na stderr), uruchomienie, które się nie powiodło (`chat`, `runs watch`), błędny klucz (`credential test`) albo pliki z błędami (`files import`) |
| 64 | Błędne użycie: brakujący argument lub nieznana opcja |
| 130 | Dwukrotnie naciśnięto Ctrl+C podczas uruchomienia |

Większość poleceń `selfhost` kończy się kodem programu, który uruchomiły (`docker`).

## Powiązane

- [API HTTP](/develop/api): to, co wywołuje CLI
- [SDK Dart](/develop/sdk): biblioteka, na której zbudowano CLI
- [Rutyny i umiejętności jako pliki](/develop/workspace-files)
- [Własny serwer](/self-hosting/)
- [Komputery](/guide/computers)
