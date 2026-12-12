# Format szablonu bota

Szablon bota to jeden plik JSON opisujący bota, którego ludzie mogą zaimportować: jego instrukcje, umiejętności, rutyny i usługi, z którymi pracuje. Nigdy nie zawiera kluczy, sekretów ani czatów, więc można go bezpiecznie udostępniać publicznie. Pliki mają rozszerzenie `.casama-bot.json`, a format nazywa się `casama.bot`, wersja 1.

## Skąd biorą się szablony

- **Eksport z aplikacji.** W ustawieniach bota **Udostępnij jako szablon** zapisuje plik albo kopiuje link do udostępnienia. Ty wybierasz, czy dołączyć zapisy w pamięci bota.
- **Eksport z API.** `GET /v1/bots/{id}/export` zwraca szablon dowolnego bota, którego widzisz. Dodaj `?memories=true`, aby dołączyć zapisy w pamięci; działa to tylko dla osób zarządzających botem.
- **Napisz go ręcznie.** To zwykły JSON; pełny przykład poniżej to dobry początek.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Pełny przykład

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Pola

| Pole | Typ | Wymagane | Reguły |
| --- | --- | --- | --- |
| `format` | ciąg znaków | tak | Zawsze `"casama.bot"` |
| `version` | liczba całkowita | tak | Zawsze `1` |
| `name` | ciąg znaków | tak | Od 1 do 80 znaków |
| `description` | ciąg znaków | nie | Do 300 znaków. Jednowierszowe podsumowanie dla osób przeglądających szablony. |
| `persona_md` | ciąg znaków | tak | Instrukcje bota, w Markdown. Do 20 000 znaków (może być puste). |
| `autonomy` | ciąg znaków | tak | `ask_always`, `ask_risky` lub `autonomous` |
| `avatar` | ciąg znaków lub null | nie | Wbudowana maskotka, `mascot:<name>`, albo `null` |
| `skills` | tablica | nie | Do 30. Zobacz [Umiejętności](#skills). |
| `routines` | tablica | nie | Do 20. Zobacz [Rutyny](#routines). |
| `connections` | tablica | nie | Do 30. Zobacz [Połączenia](#connections). |
| `memories` | tablica | nie | Do 200. Zobacz [Zapisy w pamięci](#memories). |

Opcjonalne listy można pominąć; brakująca lista oznacza brak elementów.

### `autonomy`

Ile bot może zrobić bez pytania. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

| Wartość | Znaczenie |
| --- | --- |
| `ask_always` | Pyta przed każdym działaniem z skutkami ubocznymi |
| `ask_risky` | Domyślne. Pyta przed działaniami wysokiego ryzyka, płatnymi wyszukiwaniami danych i płatnościami oraz przed działaniem średniego ryzyka, które wysyła dane na zewnątrz po przeczytaniu treści z zewnątrz |
| `autonomous` | Pyta tylko przed działaniami wysokiego ryzyka na komputerach osobistych |

### `avatar`

Jedna z wbudowanych maskotek: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` lub `mascot:wow`. Wszystko, co nie zaczyna się od `mascot:`, jest odrzucane przy imporcie, a przesłane obrazy nigdy nie są eksportowane.

### Umiejętności

Własne umiejętności bota, w otwartym kształcie [Agent Skills](https://agentskills.io). Zobacz [Umiejętności](/guide/skills).

| Pole | Typ | Wymagane | Reguły |
| --- | --- | --- | --- |
| `name` | ciąg znaków | tak | Małe litery, cyfry, `-` i `_`, zaczynając od litery lub cyfry; do 63 znaków |
| `description` | ciąg znaków | tak | Od 1 do 300 znaków. Bot czyta go przy wyborze umiejętności, więc napisz, kiedy jej używać. |
| `body_md` | ciąg znaków | tak | Instrukcje umiejętności, do 50 000 znaków |
| `files` | tablica | nie | Pliki, których używa umiejętność, do 60 |

Każdy plik:

| Pole | Typ | Wymagane | Reguły |
| --- | --- | --- | --- |
| `path` | ciąg znaków | tak | Ścieżka względna z liter, cyfr, `.`, `_`, `-` i `/`, bez `..` |
| `content_base64` | ciąg znaków | tak | Bajty pliku zakodowane w base64. Do 1 MB na plik po zdekodowaniu. |
| `executable` | wartość logiczna | nie | Zachowaj bit wykonywalności (domyślnie `false`) |

Pliki umiejętności mogą razem mieć do 5 MB. Skrypty w umiejętności działają wyłącznie na własnym komputerze bota w piaskownicy, nigdy na serwerze Casama.

### Rutyny

Powtarzalne harmonogramy. Zobacz [Rutyny](/guide/routines).

| Pole | Typ | Wymagane | Reguły |
| --- | --- | --- | --- |
| `name` | ciąg znaków | tak | Od 1 do 120 znaków |
| `instructions_md` | ciąg znaków | tak | Co robić za każdym razem, od 1 do 20 000 znaków |
| `schedule_cron` | ciąg znaków | tak | Standardowe pięciopolowe wyrażenie cron, na przykład `0 9 * * 1` (poniedziałki o 9:00) |

W pliku nie ma strefy czasowej: rutyny działają w strefie czasowej osoby importującej. Koniec (`ends_at` lub `max_runs`) też nie jest przenoszony, więc zaimportowane rutyny powtarzają się, dopóki ktoś go nie ustawi.

Eksport obejmuje każdą rutynę z harmonogramem cron, także wstrzymane, z wyjątkiem wiadomości od bota, które należą do ustawień wiadomości od bota. Zaimportowane rutyny startują włączone.

### Połączenia

Usługi, z którymi pracuje bot, aby osoba importująca wiedziała, co podłączyć. Tylko nazwy: nigdy nie przenoszą się dane logowania, tokeny ani adresy.

| Pole | Typ | Reguły |
| --- | --- | --- |
| `kind` | ciąg znaków | Typ połączenia, na przykład `mcp`, `openapi`, `composio` lub `a2a`. Do 40 znaków. |
| `name` | ciąg znaków | Nazwa połączenia w przestrzeni roboczej, z której eksportowano. Do 120 znaków. |

### Zapisy w pamięci

Obecne tylko wtedy, gdy osoba eksportująca zdecydowała się je dołączyć.

| Pole | Typ | Reguły |
| --- | --- | --- |
| `kind` | ciąg znaków | `fact`, `episode`, `summary` lub `preference` |
| `content` | ciąg znaków | Od 1 do 8000 znaków |

Eksport obejmuje do 200 zapisów w pamięci, najpierw przypięte i najważniejsze.

## Nigdy w szablonie

Casama nigdy nie zapisuje tych rzeczy w szablonie, a import ich nie czyta:

- klucze modeli, sekrety, tokeny OAuth ani żadne inne dane uwierzytelniające
- wybór modelu (osoba importująca wybiera klucz i model)
- czaty i historia rozmów
- pliki z komputera bota
- przesłane obrazy awatarów
- umiejętności współdzielone przez całą przestrzeń roboczą, wyłączone umiejętności oraz rutyny, które nie mają powtarzalnego harmonogramu (webhook, jednorazowe i inne wyzwalacze)

## Zaimportuj szablon

W aplikacji otwórz **Boty → Zaimportuj bota** i wybierz plik albo otwórz link do udostępnienia (`https://<your app>/import/<token>`). Casama pokazuje podgląd instrukcji, umiejętności, rutyn, połączeń i liczby zapisów w pamięci, a ty wybierasz klucz modelu i model oraz to, czy zabrać rutyny i zapisy w pamięci.

Z API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Pole | Wymagane | Znaczenie |
| --- | --- | --- |
| `org_id` | tak | Przestrzeń robocza, w której utworzyć bota |
| `template` | tak | Zawartość pliku szablonu |
| `credential_id` | tak | Klucz modelu z tej przestrzeni roboczej |
| `model` | tak | Identyfikator modelu, którego bot używa z tym kluczem |

W Casama Cloud i na każdym serwerze, na którym włączone są rozliczenia i własny dostęp Casama do modeli, nowy bot zamiast tego używa modelu w chmurze serwera i jego kredytów: `credential_id` i `model` są nadal wymagane, ale zastępowane. | `include_routines` | nie | Utwórz rutyny (domyślnie `true`) | | `include_memories` | nie | Dodaj zapisy w pamięci (domyślnie `true`) |

Odpowiada `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Co robi import:

- **Najpierw kontroluje.** Plik musi pasować do schematu powyżej (`validation_failed` wymienia, co jest nie tak), pliki każdej umiejętności są sprawdzane względem limitów, a harmonogram cron każdej rutyny jest walidowany. Problem zatrzymuje import i nic nie zostaje utworzone (`skill_too_large`, `skill_bad_path` lub `invalid_cron`).
- **Tworzy nowego bota** należącego do ciebie, z nazwą, instrukcjami, autonomią i maskotką z szablonu oraz kluczem i modelem, które wybrałeś. Wlicza się do limitu botów w twoim planie, gdy rozliczenia są włączone.
- **Dodaje umiejętności** wraz z ich plikami i bitami wykonywalności.
- **Dodaje rutyny** (jeśli `include_routines`) w strefie czasowej twojego profilu, albo UTC, jeśli jej nie ustawiłeś.
- **Dodaje zapisy w pamięci** (jeśli `include_memories`).
- **Niczego nie łączy.** `connections_to_add` wymienia usługi, które musisz połączyć samodzielnie; zobacz [Połączenia](/guide/connections).

Import zawsze tworzy nowego bota; nigdy nie zmienia istniejącego. Typowe błędy: `forbidden` (nie możesz tworzyć botów w tej przestrzeni roboczej), `credential_not_found` (klucza nie ma w tej przestrzeni) i limit botów w planie.

## Konwersja agenta z OpenClaw lub Hermes Agent

`POST /v1/agent-imports` czyta folder OpenClaw lub Hermes Agent i zwraca szablon `casama.bot` do przejrzenia. Nic jeszcze nie zostaje utworzone. Wyślij folder jako ZIP albo listę plików, do 50 MB i 3000 plików:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Pole odpowiedzi | Znaczenie |
| --- | --- |
| `id` | Import, do późniejszego skopiowania pozostałych plików |
| `kind` | `openclaw` lub `hermes` |
| `template` | Szablon `casama.bot`, gotowy dla `POST /v1/bots/import` |
| `sources` | Skąd pochodzi każda umiejętność, rutyna i zapis w pamięci, w tej samej kolejności co w szablonie |
| `leftovers` | Pliki, do których nic nie zostało przypisane, z ich rozmiarem |
| `skipped` | Pliki, których nigdy nie czytano (klucze, ustawienia, sesje, logi), z powodem |
| `notes` | Co pominięto lub przycięto, na przykład wstrzymane zadania albo osobowość dłuższą niż 20 000 znaków |

Usuń z `template` to, czego nie chcesz, a potem wyślij go na `POST /v1/bots/import` jak wyżej. Aby skopiować pozostałe pliki do `~/imported/openclaw/` lub `~/imported/hermes/` na komputerze nowego bota, wywołaj `POST /v1/agent-imports/{id}/files` z `{"bot_id": "..."}` (dla osób zarządzających botem). Odpowiada `409`, dopóki bot nie ma komputera. Przesłane pliki są przechowywane przez dobę. Zobacz [Import agenta](/guide/sharing#import-an-agent), co każdy rodzaj mapuje.

## Konwersja wklejonej konfiguracji z Grok Bot, Muse, Dots, Duet, Hark lub Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` zwraca `{prompt, version}`: prompt do wysłania staremu botowi, aby opisał własną konfigurację. `source` to `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` lub `other`. Wyślij odpowiedź bota na `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Odpowiada tymi samymi polami co import agenta, z `kind` ustawionym na źródło, bez `leftovers` i bez plików `skipped`. Nic nie jest przechowywane, a `id` to tylko symbol zastępczy. Tekst do 100 000 znaków jest czytany bez wywołania modelu. Wiersze wyglądające jak klucze są najpierw usuwane, a tekst, który nie ma tego formatu, staje się `persona_md` szablonu. Przy braku czegokolwiek do zaimportowania odpowiada `400 import_empty`. Format opisuje [Wklej konfigurację bota](/guide/sharing#paste-a-bot-s-setup).

## Linki do udostępniania

`POST /v1/bots/{id}/share` (dla osób zarządzających botem) zapisuje migawkę szablonu i zwraca link:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` wynosi od 1 do 365 (domyślnie 30) albo `null` dla linku, który nie wygasa. Każdy zalogowany na tym samym serwerze Casama, w dowolnej przestrzeni roboczej, może otworzyć link, aby zobaczyć podgląd i zaimportować migawkę; `GET /v1/bot-shares/{token}` ją zwraca. Migawka nie zmienia się, gdy później edytujesz bota: udostępnij ponownie, aby dostać świeżą.

## Limity

| Co | Limit |
| --- | --- |
| Nazwa | 80 znaków |
| Opis | 300 znaków |
| Instrukcje (`persona_md`) | 20 000 znaków |
| Umiejętności | 30 na szablon |
| Treść umiejętności | 50 000 znaków |
| Pliki na umiejętność | 60 |
| Rozmiar pliku | 1 MB każdy, 5 MB na umiejętność |
| Rutyny | 20 na szablon |
| Połączenia | 30 na szablon |
| Zapisy w pamięci | 200 na szablon, po 8000 znaków każdy |
| Ważność linku do udostępniania | Od 1 do 365 dni albo bez końca |

## Powiązane

- [Boty](/guide/bots)
- [Umiejętności](/guide/skills)
- [Rutyny](/guide/routines)
- [Udostępnianie](/guide/sharing)
- [Rutyny i umiejętności jako pliki](/develop/workspace-files): rutyny i umiejętności przestrzeni roboczej jako pliki Markdown
