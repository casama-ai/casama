# Wtyczki

Wtyczka daje botowi nowe umiejętności i nowe narzędzia jedną instalacją. Casama czyta otwarty format [Agent Plugins 1.0](https://agent-plugins.org), więc wtyczka to folder na GitHubie z `plugin.json` oraz opcjonalnie `mcp.json` (serwery narzędzi) i folderem `skills/`. Wtyczka napisana dla innej aplikacji czytającej ten format działa też w Casama.

Ludzie instalują wtyczkę, wklejając jej link do GitHuba w ustawieniach bota, w sekcji **Wtyczki**. Zanim cokolwiek się uruchomi, widzą, co dodaje, a Casama instaluje dokładnie ten commit, który sprawdzili.

Wtyczka może też przynieść do przestrzeni roboczej całe boty, rutyny, aplikacje i style: to [paczka](./packs.md), ten sam folder z dodanym folderem `com.casama/`.

Najszybszy start to przykład, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): umiejętność stand-up plus mały serwer notatek z jednym sekretem.

## Co jest we wtyczce

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` musi być adresem 1.0.0 powyżej. Inne wersje są odrzucane.
- `name`: małe litery, cyfry, kropki i myślniki, do 64 znaków, zaczyna i kończy się literą lub cyfrą, bez `--` ani `..`. Nie może się zmieniać między wersjami: aktualizacja z nową nazwą jest odrzucana.
- `version`, `description`, `homepage`, `repository` i `license` to ciągi znaków; `keywords` to lista ciągów znaków; `author` ma tylko `name`, `email` i `url`.
- Inne pola najwyższego poziomu są ignorowane, z ostrzeżeniem. Ustawienia specyficzne dla aplikacji umieść w `extensions`.

### Umiejętności

Każdy bezpośredni folder w `skills/`, który zawiera `SKILL.md`, jest umiejętnością, w otwartym układzie [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: małe litery, cyfry, `-` i `_`, do 63 znaków. Użyj nazwy folderu.
- `description` jest wymagany; Casama zachowuje pierwsze 300 znaków. Bot widzi go przy wyborze umiejętności, więc napisz, kiedy jej używać.
- Pozostałe pliki umiejętności trafiają razem z nią na komputer bota (`~/skills/<name>/`), z zachowaniem bitu wykonywalności. Do 60 plików, po 1 MB i 5 MB łącznie, z nazwami z liter, cyfr, `.`, `_`, `-` i `/`.
- Uszkodzona umiejętność jest pomijana z ostrzeżeniem; reszta wtyczki nadal się instaluje.

### Serwery MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Dwa rodzaje serwera:

| Rodzaj | Gdzie działa | Pola |
| --- | --- | --- |
| `stdio` | Wewnątrz komputera bota, uruchamiany przez Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` lub `sse` | Twój własny serwer, wywoływany przez Casama | `url`, `headers` |

Zasady dla serwerów `stdio`:

- `command` to jeden program (`node`, `python3`) albo ścieżka wewnątrz wtyczki zaczynająca się od `./` (`./bin/server`). Bez poleceń powłoki i bez spacji.
- `${PLUGIN_ROOT}` (miejsce plików wtyczki) i `${PLUGIN_DATA}` (folder, który przetrwa aktualizacje) są podstawiane tylko w `args`, wartościach `env` i `cwd`. Serwer dostaje je też jako zmienne środowiskowe `PLUGIN_ROOT` i `PLUGIN_DATA`; `env` nie może ustawić tych dwóch samodzielnie.
- `cwd` zostaje wewnątrz wtyczki lub jej folderu z danymi. Bez niego serwer startuje w `PLUGIN_ROOT`.

Zasady dla serwerów zdalnych:

- `url` używa https (zwykły http tylko dla `localhost`, `127.x` i `::1`), bez nazwy użytkownika, hasła ani `#fragment`.
- Nazwy nagłówków muszą być poprawne i nie mogą się powtarzać.

Serwer z jakimkolwiek innym polem albo łamiący zasadę jest pomijany z ostrzeżeniem. Uszkodzony `mcp.json` (nie JSON, inny `$schema`, brak `mcpServers` albo inne pole najwyższego poziomu) wyłącza tylko serwery wtyczki; jej umiejętności nadal się instalują.

## Sekrety

Format nie pozwala zadeklarować sekretów i zabrania umieszczania ich w `env` ani `headers`. Casama dodaje taką możliwość we własnym rozszerzeniu:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: wielkie litery, cyfry i `_`, zaczyna się od litery, do 64 znaków.
- `server`: klucz serwera w `mcp.json`.
- Dla serwera `stdio` pole `env` podaje zmienną środowiskową, do której trafia wartość. Dla serwera zdalnego `header` podaje nagłówek, a `format` (opcjonalny, musi zawierać `{{value}}`) nadaje mu kształt.
- `description` jest pokazywany osobie instalującej (pierwsze 300 znaków). Napisz, gdzie zdobyć wartość.
- Sekret bez poprawnego `name`, bez znanego `server` albo bez `env` lub `header`, których wymaga jego serwer, jest ignorowany z ostrzeżeniem.

Osoba instalująca jest pytana o każdy sekret przed instalacją. Wartości trafiają do skarbca Casama, nigdy do ustawień wtyczki i nigdy nie są pokazywane modelowi; przechodzą też na kolejne aktualizacje.

## Ustawienia

Wartości, które nie są sekretami, jak nazwa folderu czy region, to ustawienia. Deklaruje się je obok sekretów, wypełnia wartością domyślną i można je później edytować na stronie wtyczki (albo przez `PATCH /v1/plugins/{id}/settings`). Są przechowywane w ustawieniach połączenia, nie w skarbcu:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Zasady są takie same jak dla sekretów: `env` dla serwera `stdio`, `header` (i opcjonalny `format`) dla zdalnego. Do 20 ustawień; ustawienie nie może mieć nazwy sekretu, a wartości mają jedną linię do 500 znaków. Ustawienia przechodzą na kolejne aktualizacje.

## Komputer bota

Serwery `stdio` działają wewnątrz izolowanego komputera z systemem Linux należącego do bota, nigdy na serwerach Casama. Pisz je z myślą o tym środowisku:

- **Ubuntu 24.04** z **Node.js 24**, **Python 3** (z `pip` i `venv`), bash, git, curl, jq i ripgrep, a także Chromium i Playwright. Wszystko inne dołącz do wtyczki.
- Działa jako nieuprzywilejowany użytkownik (`casama`). Jedynym trwałym miejscem z prawem zapisu jest katalog domowy, oprócz `/tmp`. Twoje pliki są w `~/.casama/plugins/<name>/`, a dane w `~/.casama/plugin-data/<name>/`.
- **Nic nie jest instalowane za Ciebie.** Casama kopiuje pliki wtyczki, ale nie uruchamia `npm install` ani `pip install`. Spakuj serwer do jednego pliku (dla Node: `esbuild --bundle --platform=node`) albo dołącz do repozytorium to, czego potrzebuje. `npx` działa, ale pobiera pakiet przy pierwszym starcie, a serwer ma **30 sekund** na odpowiedź na `initialize`.
- **Sieć** przechodzi przez serwer proxy wyjścia, który blokuje adresy prywatne i adresy metadanych chmury. Lokalne serwery wtyczki nie mają dostępu do sieci prywatnych, i tak ma być.
- Komputer domyślnie usypia po 5 minutach bezczynności (można wybrać 15, 30 lub 60), a bezczynny serwer jest zatrzymywany po 10 minutach; Casama uruchamia go ponownie przy następnym wywołaniu. Trzymaj stan w `PLUGIN_DATA`, a nie w pamięci.
- Zapisuj logi na stderr. stdout to kanał MCP (jedna wiadomość JSON-RPC na linię).
- Oznacz pliki wykonywalne jako wykonywalne w git (`git update-index --chmod=+x bin/server`) albo uruchamiaj je przez `node` lub `python3`.

## Na własnym komputerze użytkownika

Gdy osoba instalująca wtyczkę ma sparowaną aplikację desktopową Casama z włączoną opcją **Lokalne narzędzia (MCP)**, a jej komputer jest online, może wybrać uruchamianie serwerów `stdio` wtyczki właśnie tam, zamiast na komputerze bota (`device_id` w `POST /v1/plugins` lub `POST /v1/packs`). Serwery zdalne to nie dotyczy. Wtedy:

- Casama kopiuje paczkę do `~/.casama/plugins/<name>/` na tym komputerze, a dane trafiają do `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` i ścieżki `./` rozwiązują się tam. Te foldery leżą poza folderami udostępnionymi botom, więc boty nie mogą edytować kodu.
- Sekrety i ustawienia wypełniają środowisko tak samo jak na komputerze bota. Polecenia działają na macOS, Windows lub systemie Linux tej osoby, z tym, co tam jest zainstalowane, więc napisz, czego potrzebuje Twój serwer.
- Z narzędzi mogą korzystać tylko uruchomienia działające w imieniu tej osoby; w cudzych czatach nie są oferowane, a bot mówi dlaczego. Gdy komputer jest offline, wywołania o tym informują.
- Tylko ta osoba może zaktualizować wtyczkę lub zmienić jej ustawienia; każdy, kto zarządza botem, może ją usunąć, co usuwa ją również z komputera.
- Na stronie wtyczki widać „Działa na” z nazwą komputera.

## Narzędzia i zatwierdzenia

Casama wyświetla listę narzędzi każdego serwera przy instalacji (uruchamia komputer bota, żeby wypisać narzędzia `stdio`) i ponownie przy każdej aktualizacji. Ryzyko każdego narzędzia wynika z jego adnotacji MCP:

| Adnotacja | Ryzyko |
| --- | --- |
| `readOnlyHint: true` | niskie |
| `destructiveHint: true` | wysokie |
| żadna z nich | średnie |

Ustawienie autonomii bota decyduje, które rodzaje ryzyka wymagają najpierw czyjegoś zatwierdzenia (zobacz [Autonomia i zatwierdzenia](/guide/autonomy)), a ludzie mogą zmienić ryzyko dowolnego narzędzia, tak jak w każdym połączeniu. Adnotuj rzetelnie: narzędzie tylko do odczytu, które działa bez pytania, sprawia, że wtyczka jest przyjemna w użyciu.

## Karty dla Twoich narzędzi

Wynik narzędzia zwykle trafia do osoby przez bota, jako tekst. Wtyczka może go pokazać zamiast tego jako kartę: jeden plik na narzędzie, `com.casama/cards/<tool>.json`, wskazujący kartę z katalogu, który aplikacje już potrafią rysować. Nie ma nowych widżetów, HTML-a ani widoków webowych: karta jest rysowana natywnie, w wyglądzie samej aplikacji.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** jest wymagany i wynosi `1`. Nowszy format jest pomijany, więc starsza Casama pokaże tekst.
- **`card`** to jeden komponent katalogu, a reszta pliku to jego pola: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, karty na żywo (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` i pozostałe; kartę wypełnianą przez Twoją wtyczkę jako źródło wskazuje Twoja wtyczka i Casama jej nie odświeża), karty złożone (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` i pozostałe) albo podstawowe (`Text`, `Image`, `Video`, …). Pola są te same, które przyjmuje narzędzie `ui.show` bota (wymienione w [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), czyli w opisie, który bot czyta narzędziem `ui.catalog`). Dla układu z kilku podstawowych komponentów podaj zamiast tego `"components": [ … ]` (płaska lista, w której jeden element ma `"id": "root"`).
- **Powiązania.** `{{result.path}}` odczytuje wynik narzędzia: jego `structuredContent` z MCP albo, jeśli go nie ma, tekst sparsowany jako JSON. Ścieżki mają postać `result.a.b` lub `result.items[0].name`. Ciąg będący tylko jednym powiązaniem zachowuje typ wartości (liczba, lista, `true`), więc `"labels": "{{result.days}}"` daje wykresowi jego etykiety. Powiązanie bez wartości pomija pole opcjonalne; wewnątrz innego tekstu staje się puste.
- **Listy.** W liście karty (`rows`, `items`, `events`, `messages`, `markers`, …) wiersz z `"each": "result.items"` powtarza się raz na element, z `{{item.x}}` i `{{index}}` (od 0). `"max"` ogranicza liczbę (domyślnie 20, najwyżej 60).
- **`when`** (opcjonalne) to ścieżka. Karta pojawia się tylko wtedy, gdy ma ona wartość (nie jest brakująca, pusta, `false` ani pustą listą); w przeciwnym razie wynik zostaje tekstem.
- **Przyciski** to te, które karta już ma, i jak każdy przycisk w karcie bota wysyłają odpowiedź osoby jako wiadomość. Karta nigdy nie wywołuje narzędzia, więc zatwierdzenia i reguły nadal obowiązują.

Po uruchomieniu narzędzia Casama wypełnia kartę, sprawdza ją tak, jak sprawdza `ui.show` bota, i pokazuje ją pod odpowiedzią. Bot dostaje zwykły wynik jak dotąd, plus linię mówiącą, że pokazano go jako kartę, żeby go nie powtarzał. Jeśli karta się nie wypełni albo nie przejdzie sprawdzenia (brak wymaganego pola, czas niezgodny z ISO 8601, zbyt wiele wierszy), wynik zostaje tekstem, a powód trafia do logu serwera. Aplikacje starsze niż komponent karty ją pomijają, więc niech bot powie to też jedną linią tekstu.

Walidator odrzuca kartę, której komponentu nie ma w katalogu, powiązanie, którego nie potrafi wypełnić (`{{env.HOME}}`, niedomknięte `{{`, `{{item.x}}` poza wierszem `each`) oraz pole niewłaściwego rodzaju. Odrzucona karta jest pomijana z ostrzeżeniem (wtyczka nadal się instaluje), więc `plugin-check --strict` na niej zawodzi; plugin-check wypisuje też, które narzędzia mają karty. Zwracaj `structuredContent` ze swoich narzędzi, żeby karty nie zależały od brzmienia tekstu. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) pokazuje pull request jako kartę Details, a listę pull requestów jako Results.

## Sprawdź swoją wtyczkę

`casama-plugin-check` uruchamia te same kontrole, które Casama wykonuje przy instalacji, i dodaje wskazówki o rzeczach, które się zainstalują, ale zawiodą na komputerze bota (brakujący plik, program, którego nie ma w obrazie, skrypt bez prawa wykonywania, niezacommitowane pliki).

Na GitHubie dodaj go do workflow swojej wtyczki:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Kończy się niepowodzeniem, gdy Casama odrzuciłaby wtyczkę, oraz (przy domyślnym `strict: true`) gdy cokolwiek by pominęła lub zignorowała. Lokalnie (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Agenci kodujący mogą uruchomić tę samą kontrolę narzędziem `check_plugin` [serwera MCP Casama](/guide/mcp#docs-tools-for-building-on-casama).

Dodaj `--json`, żeby dostać wynik w JSON-ie, oraz `--strict`, żeby kontrola kończyła się też błędem, gdy Casama by coś pominęła lub zignorowała, tak jak domyślnie robi to GitHub Action.

## Publikacja i instalacja

1. Wypchnij wtyczkę do **publicznego** repozytorium GitHub. Może to być całe repozytorium albo jeden folder w nim.
2. Udostępnij link: `https://github.com/you/my-plugin`, albo folder lub gałąź przez `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. W Casama otwórz ustawienia bota → **Wtyczki** → **Dodaj wtyczkę** i wklej link. Casama pokaże umiejętności, polecenie lub adres każdego serwera, hosty, z którymi się łączy, potrzebne sekrety i ewentualne ostrzeżenia, a potem zainstaluje dokładnie ten commit.

**Katalog wtyczek:** arkusz **Dodaj wtyczkę** bota wyświetla też **Sprawdzone wtyczki** z [otwartej galerii](https://gallery.casama.ai/#plugin). Żeby dodać swoją, otwórz pull request do [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) z plikiem `plugins/<id>/plugin.json`, który wskazuje folder repozytorium i dokładny commit do sprawdzenia. Osoby dodające wtyczkę z katalogu dostają ten commit; nowsza wersja to kolejny pull request zmieniający `commit`.

Bot może też zaproponować wtyczkę na czacie. Karta otwiera ten sam arkusz instalacji, więc osoba nadal widzi, co wtyczka dodaje, i wpisuje jej sekrety.

**Aktualizacje:** wypchnij nowy commit. Osoby klikają **Sprawdź aktualizację** na stronie wtyczki i przed aktualizacją widzą, co się zmieniło (dodane, zmienione lub usunięte umiejętności i serwery, nowe hosty, nowe sekrety). Oznaczaj wydania tagami i aktualizuj `version`, żeby zmianę łatwo było odczytać.

**Odinstalowanie** usuwa umiejętności, pliki, serwery i sekrety wtyczki.

### Instalacja przez API

Kroki z aplikacji odpowiadają [API HTTP](/develop/api), co przydaje się do testowania wtyczki ze skryptu. Najpierw podgląd; podgląd wskazuje commit do zainstalowania:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Odpowiedź zawiera `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` i `warnings`. Zainstaluj ten commit dla bota, podając wartość każdego sekretu:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Co robi |
| --- | --- |
| `GET /v1/plugin-directory` | Sprawdzone wtyczki z galerii, każda z przypiętym commitem |
| `POST /v1/plugins/preview` | Co dodałaby wtyczka spod adresu GitHub, w najnowszym commicie lub w tym, który podasz jako `commit` |
| `POST /v1/plugins` | Instaluje ją dla bota, przypiętą do commita |
| `GET /v1/plugins?bot_id=...` | Wtyczki bota, ze stanem i narzędziami każdego serwera |
| `GET /v1/plugins/{id}/update` | Najnowszy commit i to, co by się zmieniło |
| `POST /v1/plugins/{id}/update` | Aktualizuje do wskazanego commita (`commit`, plus `secrets` dla nowych sekretów) |
| `DELETE /v1/plugins/{id}` | Odinstalowanie |

## Limity

- Do 400 plików i 10 MB na wtyczkę. Dowiązania symboliczne są pomijane.
- Do 100 kart, po 64 KB każda, 60 komponentów w jednej karcie.
- Publiczne repozytoria GitHub albo prywatne, gdy przestrzeń robocza ma sekret `GITHUB_TOKEN` dopuszczony dla `api.github.com`.
- Wtyczki instaluje się dla pojedynczego bota, a nie dla całej przestrzeni roboczej ([paczka](./packs.md) może skonfigurować kilka botów naraz).
- Serwery `stdio` działają na komputerze bota albo na własnym komputerze instalującego, przez aplikację desktopową (zobacz [Na własnym komputerze użytkownika](#on-a-person-s-own-computer)). Dwa boty z tą samą wtyczką na jednym komputerze współdzielą jej folder, więc obowiązuje tam ostatnio zainstalowana lub zaktualizowana wersja.

## Powiązane

- [Paczki](./packs.md): wtyczki, które przynoszą boty, rutyny, aplikacje i wygląd
- [Umiejętności](/guide/skills)
- [Hostowany MCP](/guide/mcp)
- [Komputery](/guide/computers): środowisko, w którym działają serwery `stdio`
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Połączenia](/guide/connections)
