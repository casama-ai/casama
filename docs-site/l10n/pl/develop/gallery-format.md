# Format katalogu galerii

[Galeria](https://gallery.casama.ai) to folder elementów, do którego każdy może coś dodać przez pull request do [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Sprawdzarka zamienia foldery w kilka plików JSON, które czytają serwery Casama, aplikacja i galeria w sieci. Ta strona opisuje foldery, każde pole `item.json`, testy umiejętności, zestawy startowe i pliki, które zapisuje sprawdzarka. Każdy folder ułożony w ten sam sposób jest poprawnym katalogiem, więc możesz prowadzić własny.

## Foldery

Każdy element to folder nazwany jego identyfikatorem (małe litery, cyfry i myślniki):

| Rodzaj | Folder | Pliki obok `item.json` | Licencje |
| --- | --- | --- | --- |
| Motyw | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Schemat kolorów | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Tapeta | `wallpapers/<id>/` | `wallpaper.json`, jej obraz | CC0-1.0, CC-BY-4.0 |
| Umiejętność | `skills/<id>/` | `SKILL.md`, wszystkie pliki, których używa, opcjonalnie `tests.json` | MIT, Apache-2.0 |
| Aplikacja | `apps/<id>/` | `app.json`, opcjonalnie `logo.svg` | CC0-1.0 |
| Bot startowy | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 lub CC-BY-4.0 |
| Pomysł na rutynę | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 lub CC-BY-4.0 |
| Wtyczka | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Zestaw startowy | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Dokumenty dla każdego rodzaju (`theme.json`, `app.json`, `bot.json` i pozostałe) opisuje [README](https://github.com/stackwares/casama-gallery#readme) katalogu.

### Obrazy okładek

Umiejętności, boty startowe, pomysły na rutyny, wtyczki i zestawy startowe mogą mieć opcjonalną namalowaną okładkę, `cover.webp`, obok `item.json`. Musi to być prawdziwy obraz WebP, kwadratowy, o boku od 256 do 1024 px i do 80 KB. Okładka służy tylko do prezentacji: nie wchodzi do `files`, `sha256` ani `size` elementu, więc dodanie lub zmiana okładki nigdy nie zmienia skrótu elementu ani nie wygląda na aktualizację. Gdy jest, rekord indeksu dostaje `cover` (na przykład `"sets/founder-kit/cover.webp"`, względem katalogu głównego), a serwer przekazuje aplikacji bezwzględny adres URL pod adresem samego katalogu. Aplikacja pokazuje ją na kartach galerii i w selektorach.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Pole | Kształt | Reguła |
| --- | --- | --- |
| `name` | ciąg znaków | Od 1 do 60 znaków. |
| `author` | `{ name, url?, handle? }` | `name` do 80 znaków, `url` https. `handle` (`[a-z0-9-]`, do 39) grupuje elementy autora na jednej stronie autora; bez niego elementy grupują się według sluga nazwy. |
| `license` | ciąg znaków | Jedna z licencji danego rodzaju wymienionych wyżej. |
| `tags` | string[] | Do 8, każdy `[a-z0-9-]` do 24 znaków. |
| `category`, `icon` | ciąg znaków | Kategoria umiejętności w katalogu (wymagana dla umiejętności) i nazwa ikony Lucide. |
| `featured` | wartość logiczna | Pokazywany jako wybór. |
| `pick` | ciąg znaków | Do 140 znaków: dlaczego to wybór. Tylko z `featured: true`. |
| `retired` | wartość logiczna | Ukryty na listach; osoby, które go dodały, zachowują go. |
| `replaced_by` | `{ type, id }` | Dla wycofanego elementu: czego użyć zamiast niego. Musi istnieć. |
| `version` | liczba całkowita | Zaczyna się od 1. Zwiększ ją, gdy element zmienia się w sposób, do którego ludzie powinni się zaktualizować. |
| `added` | `YYYY-MM-DD` | **Wymagane.** Dzień, w którym trafił do galerii. |
| `updated` | `YYYY-MM-DD` | Opcjonalne. Domyślnie data najnowszego wpisu w changelogu, a w razie braku `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Od najnowszego, wersje malejąco, górna równa `version`. Wymagane, gdy `version` jest większa niż 1. `note` do 160 znaków. `breaking: true` sprawia, że aplikacja pyta przed aktualizacją. |
| `examples` | string[] | Od 1 do 3 promptów do 160 znaków, które ludzie mogą wypróbować. Umiejętności, aplikacje i boty. |
| `access` | obiekt | Czego element może dotykać. Umiejętności, aplikacje, rutyny, boty i wtyczki. Zobacz niżej. |
| `needs` | `{ apps?, skills? }` | Czego rutyna lub bot potrzebuje najpierw. Zobacz niżej. |
| `inputs` | question[] | Do 6 pytań zadawanych przy dodawaniu rutyny lub bota. Zobacz niżej. |
| `remix_of` | `{ type, id }` | Element galerii, na którym się opiera. Musi istnieć. |
| `min_app`, `min_server` | `x.y.z` | Najniższa wersja aplikacji lub serwera, która może z niego korzystać. Starsze aplikacje go ukrywają; starsze serwery go pomijają. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Pokazywany w rzędzie sezonowym między tymi dniami. Może obejmować koniec roku (`12-01` do `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` i `writes`: do 8 prostych fraz po najwyżej 40 znaków, napisanych dla osoby, która element dodaje („pliki, które udostępniasz”, „tworzy i edytuje pliki Worda”).
- `runs_code` i `computer`: czy uruchamia kod i potrzebuje komputera bota. Umiejętność ze skryptami (`.py`, `.sh`, `.js` i podobnymi plikami) zawsze dostaje oba, a podanie `false` jest błędem.
- `credits`: `none`, `low`, `medium` lub `high`, orientacyjna wskazówka, ile kosztuje uruchomienie.

Gdy aktualizacja rozszerza `access` (nowy odczyt lub zapis albo kod tam, gdzie go nie było), aplikacja pokazuje różnicę i pyta przed aktualizacją.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` to identyfikatory aplikacji z galerii lub wbudowanych (`gmail`, `google_calendar`, `slack`, `github` i pozostałe). `skills` to identyfikatory umiejętności z galerii. Zainstalowanie elementu instaluje też umiejętności i prowadzi osobę przez połączenie każdej aplikacji.

### inputs

Pytania zadawane przy dodawaniu rutyny lub bota. Każda odpowiedź wypełnia `{{key}}` w `instructions_md` rutyny albo w `persona` i `starters` bota.

| Pole | Reguła |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, unikalny. |
| `label` | Od 1 do 60 znaków. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24-godzinny) lub `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Tylko `choice`: od 2 do 8 opcji po najwyżej 60 znaków. |
| `default` | Wymagane, od 1 do 120 znaków, pasujące do typu. Formularz zaczyna od niej, a używają jej serwery sprzed wprowadzenia inputs. |
| `help` | Opcjonalne, do 120 znaków. |

Pole `time` o nazwie `time` może też ustawiać harmonogram rutyny:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Każdy symbol zastępczy wymaga pola, a każde pole musi być użyte. Odpowiedzi nie mogą zawierać `{` ani `}`.

## Testy umiejętności

Folder umiejętności może zawierać `tests.json` z 1 do 5 przypadkami:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` ma do 500 znaków, a `expect`, rubryka prostymi słowami, do 300. Plik jest częścią umiejętności jak każdy inny. W repozytorium Casama `node scripts/gallery-skill-tests.mts` uruchamia każdy prompt z załadowaną umiejętnością i każe modelowi sprawdzić odpowiedź względem `expect` (potrzebuje `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` i `GALLERY_JUDGE_MODEL` wybierają modele). Zapisuje `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Umiejętność, która przeszła testy w swojej bieżącej wersji, dostaje w rekordzie `tested: { version, date }`, co aplikacja pokazuje jako **Sprawdzone**.

## Zestawy startowe

`sets/<id>/set.json` łączy elementy, które ludzie często dodają razem:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` do 200 znaków, `icon` to nazwa Lucide, i od 2 do 12 elementów typu `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` lub `plugin`. Każdy musi być w galerii i nie być wycofany. `tags` zestawu (w `item.json`) to też jego słowa dopasowania w onboardingu: zestaw, którego tagi mają wspólne słowa z tym, co ktoś chce robić, jest proponowany. Daj zestawowi co najmniej trzy tagi.

## Listy

`lists/<id>.json` zawiera treść, którą Casama czyta zamiast wbudowanej kopii (D-372). To nie jest element: bez folderu i `item.json`, tylko `name`, `version`, data `updated` i pola listy. Lista, której nie da się odczytać, albo pominięte pole wraca do wbudowanej kopii, a tekst galerii w aplikacji pokazuje się tylko po angielsku.

| Plik | Zawiera |
| --- | --- |
| `search-words.json` | `words`: dodatkowe słowa, które wyszukiwanie w galerii też dopasowuje, `{ "email": ["mail", "inbox"] }`, do 12 na klucz. Czytane przez aplikację, `gallery.search` botów i serwer MCP. |
| `welcome.json` | `focus`: wybory czatu powitalnego według stałego identyfikatora (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), każdy z `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), do 4 `starters` (identyfikatory botów) i 4 `apps`. |
| `starters.json` | Podpowiedzi na pustym ekranie: `library` (do 9 z `id`, `label`, `prompt`, ikoną Lucide `icon`, `hue`), `tasks` i `support` (do 6 z `id`, `text`). |
| `app-curation.json` | Pola wyświetlania tylko dla wbudowanych aplikacji: `apps` (`id`, opcjonalnie `name`, `description`, `color`, `featured`), `order` i `starter_apps` (do 8 identyfikatorów dla pustego czatu). Logowanie, zakresy i adresy serwerów zostają w kodzie. |

Sprawdzarka zapisuje je w `lists.json` jako rekordy `{ type: "list", id, name, version, updated, document }`. Serwery czytają `lists.json` tylko z głównej galerii, nigdy z dodanego katalogu.

26 botów startowych wbudowanych w Casama też leży w `bots/` pod własnymi identyfikatorami, a kopia z galerii wygrywa z wbudowaną.

## Paczki

Paczka jest wymieniona jak każda wtyczka: wpis `plugins/<id>/plugin.json` przypięty do sprawdzonego commita. Gdy folder w tym commicie ma `com.casama/pack.json`, serwer pokazuje go na półce **Paczki** z tym, co w środku (ustalone z folderu, w pamięci podręcznej według commita), a zestawy startowe pojawiają się na tej samej półce. Instalacja paczki z katalogu wlicza się do użycia i nagród wpisu wtyczki. Format opisuje [Paczki](/develop/packs).

## Pliki zapisywane przez sprawdzarkę

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Plik | Zawiera |
| --- | --- |
| `index.json` | Motywy, schematy kolorów, tapety i umiejętności. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Pozostałe rodzaje, po jednym pliku. |
| `lists.json` | [Listy](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Prompty wiadomości od bota i konfiguracji: `{ schema: 1, items: [{ id, version, text }] }` (zobacz [Prompty](#prompts)). |
| `prompts/versions.json` | Wersja każdego promptu i sha256 jego tekstu; zmieniony tekst dostaje następną wersję. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` dla każdego pliku powyżej. `created` to najnowsza data `updated` w katalogu. |
| `manifest.sig` | Zapisywany w CI przez `node sign.mjs`, nigdy nie commitowany. |

`index.json` zawiera zawsze tylko cztery pierwotne typy, bo aplikacje i serwery sprzed innych rodzajów nie potrafią ich czytać; każdy nowy rodzaj dostaje własny plik. Każdy plik listy to `{ "schema": 1, "items": [...] }`, a każdy rekord wygląda tak:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Pola pojawiają się tylko wtedy, gdy element je ma: `category`, `icon`, `description`, `requires` (czego styl potrzebuje od aplikacji), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` i `tested`. `document` to to, czego karta lub instalacja potrzebuje bez dodatkowego żądania; dla rutyny lub bota z inputs ma wypełnione wartości domyślne, a `template` zachowuje pola z ich symbolami zastępczymi. `sha256` obejmuje każdy plik w folderze (posortowana ścieżka, długość i bajty), a instalacje to sprawdzają.

## Agenci kodujący

`coding-agents.json` to lista [agentów kodujących](/guide/coding-agents), z których mogą korzystać boty. Zapisuje ją Casama; pull requesty z zewnątrz są odrzucane, a sprawdzarka ją waliduje, ale nigdy nie przepisuje. Serwer czyta ją tylko z głównej galerii, tylko gdy podpisany manifest ją obejmuje, a w przeciwnym razie używa wbudowanej listy. Wpis, którego serwer nie potrafi odczytać, albo z `min_server` nowszym niż on sam, jest pomijany, a zachowywany jest wbudowany wpis z tym identyfikatorem.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` ma jeden szablon na każde miejsce w `where` (`my_computer`, `bot_computer`). Jedyne symbole zastępcze to `{task}`, `{folder}` i `{result_file}`, jako całe słowa; serwer ujmuje ich wartości w cudzysłowy. Każde polecenie w szablonie zaczyna się od `bin`; dozwolone są cudzysłowy, `;`, `&&`, `||`, `|` i przekierowania jak `2>&1`, a niedozwolone `$`, odwrotne apostrofy i inne symbole zastępcze.
- `result`: `json_result`, `marker` (z `{result_file}`), `json_field:<name>`, `stream_json` lub `tail`.
- Opcjonalne: `browser` (`claude` lub `codex`, flagi narzędzi przeglądarki), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Agenci inni niż Claude Code, Codex, Cursor, Pi i T3 Code potrzebują jednego zezwolenia (Allow) na każdym komputerze.

## Prompty

`prompts/<id>.md` zawiera tekst, którego boty przestrzegają przy wiadomościach od bota i wywiadzie konfiguracyjnym (D-374). Serwer czyta `prompts.json` ze swojego głównego katalogu co 15 minut, nigdy z dodatkowego źródła, i używa wbudowanej kopii dla każdego promptu, którego brakuje lub który nie przejdzie kontroli, więc sprawdzony pull request zmienia działanie każdego bota bez wdrożenia.

| Id | Do czego służy |
| --- | --- |
| `checkin.brief` | Poranne podsumowanie. |
| `checkin.scan` | Skanowania wiadomości od bota. |
| `checkin.setup_scan` | Dodawane do pierwszego skanowania po konfiguracji. |
| `checkin.reason.connection`, `checkin.reason.event` | Dodawane do skanowania, które rozpoczęło połączenie aplikacji albo zmiana w aplikacji. |
| `setup.guide` | Wywiad konfiguracyjny. |

Części, których szuka kod, nie są w tych plikach i nie mogą być: pierwszy wiersz podsumowania („Write my morning brief for today.”), pierwszy wiersz skanowania („Check-in scan.”), odpowiedzi „Quiet day” i `NOTHING_NEW` oraz „You're all set.” z podsumowania konfiguracji. Serwer dodaje je wokół tekstu, a sprawdzarka odrzuca plik, który je zawiera. Teksty mają od 20 do 8000 znaków.

`node check.mjs` nadaje zmienionemu promptowi następną wersję; `--check` kończy się błędem, gdy `prompts.json` lub `versions.json` jest nieaktualny. Pull request zmieniający prompt uruchamia oceny promptów na żywym modelu (`packages/evals/src/prompts.ts`, zadanie `prompts` w `.github/workflows/evals.yml`): spokojne podsumowanie nadal zaczyna się od „Quiet day”, puste skanowanie nadal odpowiada `NOTHING_NEW`, a wywiad konfiguracyjny nadal zaczyna się od karty. Uruchamiają się też co noc. Ręcznie:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Podpisywanie

Serwer Casama sprawdza `manifest.sig`, podpis Ed25519 w base64 dla dokładnych bajtów `manifest.json`, kluczem publicznym katalogu, a potem sprawdza każdy odczytany plik JSON względem skrótów w manifeście. Aby podpisać własny katalog:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` to PEM PKCS8 albo 32-bajtowe surowe ziarno w base64; klucz publiczny to surowe 32 bajty w base64. Trzymaj klucz prywatny w sekretach swojego CI, nigdy w repozytorium.

## Powiązane

- [Format szablonu bota](/develop/bot-templates)
- [Wtyczki](/develop/plugins)
- [Twórz z agentami AI](/develop/agents): umiejętność `casama-gallery` dodaje elementy za ciebie
