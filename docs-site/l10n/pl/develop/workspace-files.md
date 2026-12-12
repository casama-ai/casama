# Rutyny i umiejętności jako pliki

Każda rutyna i umiejętność w przestrzeni roboczej może istnieć jako plik Markdown. Wyeksportuj je do folderu, edytuj w dowolnym edytorze, przeglądaj zmiany w pull requestach i zaimportuj z powrotem. Albo podłącz repozytorium GitHub i pozwól Casama utrzymywać obie strony zsynchronizowane.

Eksport, import i synchronizacja z Git są dla właścicieli i administratorów przestrzeni roboczej, bo pliki obejmują każdego bota w przestrzeni roboczej.

## Układ folderów

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Foldery botów są nazwane od bota (małymi literami, z łącznikami). `workspace/` jest zarezerwowany dla umiejętności wspólnych dla całej przestrzeni roboczej.

### casama.json

Indeks, który wiąże foldery z botami:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Przy imporcie folder jest dopasowywany do bota po `id` z `casama.json`. Bez dopasowania tam (albo bez `casama.json` w ogóle) Casama dopasowuje nazwę folderu do nazw botów. Zmiana nazwy bota w aplikacji nie zrywa powiązania, dopóki `casama.json` zachowuje jego id.

### Pliki rutyn

`<bot>/routines/<name>.md`: front matter między liniami `---`, potem instrukcje.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Pole | Wymagane | Znaczenie |
| --- | --- | --- |
| `id` | nie | Id rutyny. Casama zapisuje je przy eksporcie; w nowej rutynie pomiń. |
| `name` | tak | Do 120 znaków |
| `schedule` | dla wyzwalaczy `schedule` | 5-polowe wyrażenie cron; `null` dla innych wyzwalaczy |
| `run_at` | dla wyzwalaczy `once` | Kiedy uruchamia się rutyna jednorazowa, na przykład `2027-01-15T09:00:00.000Z`. Zobacz [Rutyny jednorazowe](#one-time-routines). |
| `timezone` | nie | Strefa czasowa IANA, taka jak `America/Chicago`. Domyślnie `UTC`. |
| `trigger` | nie | `schedule` (domyślnie), `once`, `webhook`, `github`, `calendar_event`, `message` lub `device` |
| `calendar`, `message`, `device` | dla tych wyzwalaczy | Ustawienia wyzwalacza. Zobacz [Wyzwalacze zdarzeń](#event-triggers). |
| `enabled` | nie | `true` (domyślnie) lub `false` |
| `notify` | nie | Czy powiadamiać Cię, gdy się uruchomi: `true` (domyślnie) lub `false` |
| `ends_at` | nie | Kiedy rutyna sama się wyłącza, albo `null`, jeśli nigdy. Nie dla `once`. |
| `max_runs` | nie | Ile jeszcze uruchomień, zanim sama się wyłączy (od 1 do 10 000), albo `null` dla braku limitu. Nie dla `once`. |

Treść po front matter to instrukcje: wymagane, do 20 000 znaków.

#### Rutyny jednorazowe

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

Eksport zapisuje oczekujące uruchomienie jako `run_at`, a gdy rutyna już się uruchomiła, jako `null`. Przy imporcie `run_at` przesuwa uruchomienie; brak `run_at` (lub `null`) zachowuje oczekujące uruchomienie rutyny, więc edycja instrukcji go nie anuluje. Włączenie rutyny jednorazowej wymaga `run_at` w przyszłości. Zmiana `trigger` między `schedule` a `once` przełącza rutynę między powtarzaniem a jednorazowym uruchomieniem, tak jak w aplikacji.

#### Wyzwalacze zdarzeń

Rutyny kalendarza, wiadomości i urządzenia trzymają swoje ustawienia pod kluczem nazwanym od wyzwalacza: `calendar` dla `calendar_event`, `message` i `device`. Eksport zapisuje je jako jedną linię JSON (który jest też YAML-em); pola są takie same jak [pola `calendar`, `message` i `device` w API](/develop/api):

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

Ręcznie zadziała też mapa z wcięciami:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

Import sprawdza je tak jak API: rutyna wiadomości potrzebuje co najmniej jednego filtra, arrive i leave potrzebują `place`, rutyny powiadomień potrzebują `app`, rutyny plików potrzebują `folder`, a `integration_id` rutyny kalendarza musi być kalendarzem podłączonym w tej przestrzeni roboczej (więc rutyna kalendarza z innej przestrzeni roboczej wymaga najpierw zmiany id). Synchronizacja z Git nie może tworzyć rutyn urządzenia, bo te podążają za telefonem lub komputerem jednej osoby: importuj je z aplikacji lub CLI.

#### Kiedy rutyna się kończy

`ends_at` i `max_runs` działają tak jak w opcji **Kiedy się kończy** w aplikacji i w `PATCH /v1/routines/{id}`:

- Eksport zapisuje oba pola dla każdej rutyny poza `once`, jako `null`, gdy nie ma końca.
- Przy imporcie `null` usuwa koniec, a brakujący klucz zostawia go bez zmian (pliki sprzed pojawienia się końców ich nie zawierają).
- Zmienione `max_runs` liczy się od importu, więc `max_runs: 3` oznacza trzy kolejne uruchomienia. Niezmienione liczy dalej.
- Rutyny nie można włączyć (`enabled: true`) po jej `ends_at` ani po tym, jak uruchomiła się `max_runs` razy. Plik jest wtedy zgłaszany w `errors`, a rutyna zostaje wyłączona, dopóki plik nie przesunie końca, nie zwiększy liczby uruchomień albo ich nie usunie. Wstrzymana rutyna może zachować minione `ends_at`, więc eksporty zakończonych rutyn importują się z powrotem w niezmienionej postaci.

::: warning Wyzwalacze webhook i GitHub
Plik nie może utworzyć rutyny webhook ani GitHub, ani przełączyć rutyny na taką, bo wymagają sekretu, który pokazuje tylko aplikacja. Utwórz je w aplikacji lub w API (zobacz [Webhooki](/develop/webhooks)); potem ich pliki mogą aktualizować nazwę, instrukcje i inne pola jak w każdej rutynie.
:::

::: tip Zmiana wyzwalacza
Plik może przełączyć rutynę między `schedule` a `once`. Rutyny kalendarza, wiadomości, urządzenia, webhook i GitHub zachowują swój rodzaj wyzwalacza (ich ustawienia można zmieniać); żeby zmienić rodzaj, utwórz nową rutynę.
:::

### Pliki umiejętności

`<bot>/skills/<name>/SKILL.md` dla umiejętności jednego bota albo `workspace/skills/<name>/SKILL.md` dla umiejętności, którą ma każdy bot w przestrzeni roboczej. To zwykły `SKILL.md` według [Agent Skills](https://agentskills.io), plus `id` i `enabled` z Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Pole | Wymagane | Znaczenie |
| --- | --- | --- |
| `name` | tak | Małe litery, cyfry, `-` i `_`, do 63 znaków. Musi zgadzać się z nazwą folderu. |
| `description` | tak | Kiedy używać umiejętności. Casama zachowuje pierwsze 300 znaków. |
| `id` | nie | Zapisywane przy eksporcie |
| `enabled` | nie | `true` (domyślnie) lub `false` |

Treść to instrukcje umiejętności (do 50 000 znaków). Każdy inny plik w folderze umiejętności idzie razem z nią, więc bot znajdzie go na swoim komputerze. Pliki zaimportowane w ten sposób nie są oznaczone jako wykonywalne, więc uruchamiaj skrypty przez ich interpreter (`bash scripts/check.sh`, `python3 tool.py`). Zobacz [Umiejętności](/guide/skills).

### Co jest pomijane

Eksport pomija umiejętności zainstalowane przez [wtyczki](/develop/plugins) (zmień zamiast tego wtyczkę) oraz rutyny wiadomości od bota, którymi Casama zarządza za Ciebie. Zarchiwizowane boty nie są eksportowane.

Pliki rutyn nie niosą licznika uruchomień rutyny (ile razy się uruchomiła w ramach `max_runs`), sekretu webhooka ani listy zdarzeń rutyny GitHub; te zostają bez zmian.

## Eksport

**W aplikacji:** Ustawienia przestrzeni roboczej → **Rutyny i umiejętności jako pliki** → **Eksportuj jako pliki** zapisuje ZIP.

**Przez CLI:**

```sh
casama files export ./casama-files --org acme
```

**Przez API:** `POST /v1/orgs/{id}/files/export` zwraca te same pliki zarówno jako jeden ZIP, jak i pojedynczo, zakodowane w base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Import

**W aplikacji:** Ustawienia przestrzeni roboczej → **Rutyny i umiejętności jako pliki** → **Importuj pliki**, wybierz ZIP, sprawdź podgląd (nowe, zmienione i niezmienione), a potem **Zastosuj**.

**Przez CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

CLI pomija pliki i foldery, których nazwy zaczynają się od `.`, takie jak `.git`.

**Przez API:** `POST /v1/orgs/{id}/files/import` przyjmuje albo ZIP, albo listę plików:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Pole | Znaczenie |
| --- | --- |
| `zip_base64` | ZIP folderu, zakodowany w base64. Działa też ZIP, w którym wszystkie pliki leżą w jednym folderze najwyższego poziomu z `casama.json` w środku. |
| `files` | Zamiast ZIP-a: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true`, żeby zobaczyć, co by się zmieniło, bez zmieniania czegokolwiek |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Jak import podejmuje decyzje

- **Dopasowanie.** Rutyna jest dopasowywana po `id`, a w razie braku po bocie i nazwie. Umiejętność jest dopasowywana po bocie i nazwie.
- **Zmiany.** Zmieniony plik aktualizuje swoją rutynę lub umiejętność; nowy plik tworzy nową. Zmiana harmonogramu lub strefy czasowej przesuwa następne uruchomienie.
- **Nic nie jest usuwane.** Usunięcie pliku i import zostawiają rutynę lub umiejętność na miejscu. Usuń ją w aplikacji. (Synchronizacja z Git działa inaczej; zobacz niżej.)
- **Błędne pliki są pomijane.** Każdy plik jest sprawdzany: front matter, cron, strefa czasowa, nazwy, ustawienia wyzwalacza, końce (jak wyżej) oraz to, czy folder umiejętności zgadza się z jej nazwą. Problemy trafiają do `errors`, a pozostałe pliki nadal są stosowane. CLI kończy się kodem 1, gdy są błędy.
- **Umiejętności z wtyczek zostają bez zmian.** Plik umiejętności pochodzącej z wtyczki jest zgłaszany jako błąd.

## Synchronizacja z Git

Synchronizacja z Git utrzymuje rutyny i umiejętności przestrzeni roboczej w repozytorium GitHub, w obie strony. Edytujesz rutynę w aplikacji, a Casama zatwierdza zmianę w commicie; wypychasz zmianę do repozytorium, a Casama ją stosuje.

### Konfiguracja

1. **Dodaj token GitHub.** W sekretach przestrzeni roboczej dodaj sekret o nazwie `GITHUB_TOKEN`, dopuszczony dla hosta `api.github.com`, z tokenem, który może pushować do repozytorium i otwierać pull requesty.
2. **Połącz repozytorium.** W Ustawieniach przestrzeni roboczej → **Rutyny i umiejętności jako pliki** → **Synchronizacja z Git** wpisz repozytorium (`owner/name`), gałąź (domyślnie `main`) i, opcjonalnie, folder wewnątrz repozytorium. Albo użyj API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Dodaj webhook.** Pierwsza konfiguracja zwraca `webhook_url` i `webhook_secret`, pokazane tylko ten jeden raz. W **Settings → Webhooks** repozytorium dodaj webhook dla zdarzeń push z tym adresem payload URL i sekretem oraz typem treści `application/json`. Zobacz [Webhook synchronizacji z Git](/develop/webhooks#git-sync-webhook).

Webhook jest opcjonalny, ale sprawia, że zmiany z repozytorium docierają w ciągu minuty zamiast w ciągu 10 minut.

### Jak działa synchronizacja

Każda synchronizacja porównuje trzy wersje każdego pliku: tę z ostatniej synchronizacji, tę, którą Casama ma teraz, i tę, którą ma teraz gałąź.

| Zmieniono w | Wynik |
| --- | --- |
| Tylko w Casama | Casama zatwierdza zmianę w commicie na gałęzi |
| Tylko w repozytorium | Casama sprawdza plik i go stosuje. Błędny plik jest zgłaszany i ponawiany po poprawieniu. |
| W obu | Casama zachowuje swoją wersję i otwiera z nią pull request na gałęzi `casama/sync-...`. Scalenie go sprawia, że obie strony się zgadzają. |

- **Kiedy.** Zmiany w Casama synchronizują się w ciągu około minuty. Casama sprawdza też repozytorium co 10 minut, a webhook push sprawia, że sprawdza je w następnej minucie. **Synchronizuj teraz** w aplikacji (albo `POST /v1/orgs/{id}/git-sync/run`) robi to samo.
- **Te same zasady co przy imporcie.** Synchronizacja z Git stosuje pliki repozytorium z powyższymi kontrolami, więc push nie może też włączyć rutyny po jej końcu ani po wyczerpaniu uruchomień.
- **Usuwanie.** W odróżnieniu od importu synchronizacja z Git usuwa rutynę lub umiejętność, gdy usuniesz jej plik z repozytorium (tylko pliki, które mają `id`).
- **Przenoszenie.** Zmiana repozytorium, gałęzi lub folderu zaczyna od nowa, jak przy pierwszej synchronizacji.

`GET /v1/orgs/{id}/git-sync` pokazuje stan: `last_synced_at`, `last_commit`, `last_error` (błędne pliki i inne problemy) oraz `open_pr_url`, gdy czeka na Ciebie pull request. `has_token` mówi, czy sekret `GITHUB_TOKEN` jest na miejscu. `DELETE /v1/orgs/{id}/git-sync` zatrzymuje synchronizację i zostawia repozytorium bez zmian.

## Limity

| Co | Limit |
| --- | --- |
| Nazwa rutyny | 120 znaków |
| Instrukcje rutyny | 20 000 znaków |
| Nazwa umiejętności | 63 znaki |
| Opis umiejętności | Zachowywane 300 znaków |
| Treść umiejętności | Zachowywane 50 000 znaków |
| Pliki na liście `files` przy imporcie przez API | 5,000 |
| Kto | Właściciele i administratorzy przestrzeni roboczej |

## Powiązane

- [Rutyny](/guide/routines)
- [Umiejętności](/guide/skills)
- [Webhooki](/develop/webhooks)
- [Format szablonu bota](/develop/bot-templates): jeden bot jako plik do udostępniania
- [CLI](/develop/cli#routines-and-skills-as-files-files)
