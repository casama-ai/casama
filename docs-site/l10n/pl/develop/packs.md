# Paczki

Paczka to [wtyczka](./plugins.md), która niesie więcej niż umiejętności i narzędzia bota: całe boty, rutyny, aplikacje do połączenia, umiejętności przestrzeni roboczej i style, skonfigurowane jedną instalacją. Nadal jest jednym folderem Agent Plugins 1.0 na GitHubie. Dodatkowe części leżą w folderze `com.casama/`, który inne aplikacje czytające format ignorują, więc paczka działa gdzie indziej jako zwykła wtyczka.

Ludzie znajdują paczki na półce **Paczki** w galerii albo wklejają link do GitHuba w **Galeria > Dodaj paczkę z linku**. Zanim cokolwiek się zainstaluje, widzą każdego bota, umiejętność, rutynę, aplikację i styl, mogą odznaczyć to, czego nie chcą, odpowiadają na pytania paczki i widzą, do czego ma dostęp. Casama instaluje dokładnie ten commit, który obejrzeli.

Zacznij od przykładu, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), albo utwórz szkielet:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Folder

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Pole | Co robi |
|---|---|
| `format`, `version` | Zawsze `"casama.pack"` i `1`. Nowszą wersję starsze serwery odrzucają, a nie błędnie odczytują |
| `title` | Nazwa widoczna dla ludzi, do 64 znaków. Bez niej `name` wtyczki zapisane czytelnie (`stand-up-kit` → „Stand up kit”). `name` wtyczki pozostaje tożsamością paczki przy aktualizacjach |
| `icon` | Nazwa ikony Lucide dla półki |
| `summary` | Jeden wiersz, do 160 znaków |
| `inputs` | Do 6 pytań zadawanych przy instalacji, w formacie galerii (`text`, `number`, `time`, `choice`...). `{{key}}` w osobowościach, podpowiedziach startowych, instrukcjach rutyn i harmonogramach jest wypełniane odpowiedzią; odpowiedź typu `time` daje też `{{key.hour}}` i `{{key.minute}}` |
| `needs.apps` | Wbudowane aplikacje lub aplikacje z galerii, z którymi paczka działa najlepiej; po instalacji ludzie są proszeni o ich połączenie |
| `includes` | Do 12 elementów galerii instalowanych razem z nią (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`) albo inna wtyczka przez `url` i `commit` |
| `workspace_skills` | Umiejętności z `skills/`, które trafiają do całej przestrzeni roboczej zamiast do bota. Umiejętność, której nie wymienia żaden bot, też trafia do przestrzeni roboczej |
| `examples` | Do 3 rzeczy do zapytania, pokazywanych na półce |

Symbol zastępczy bez pasującego pytania powoduje odrzucenie paczki; pytanie, którego nic nie używa, to ostrzeżenie. Pliki kart (`com.casama/cards/`) nie są wypełniane przy instalacji: ich powiązania `{{result…}}` są wypełniane z wyniku narzędzia przy każdym jego uruchomieniu ([Karty dla twoich narzędzi](./plugins.md#cards-for-your-tools)).

### Boty

`com.casama/bots/<id>.json` to format bota z galerii plus to, co bot dostaje z paczki:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` wskazują foldery w `skills/`, `routines` wskazują pliki w `com.casama/routines/`, a `tools` wskazują serwery w `mcp.json`. Boty, które wskazują narzędzia, dostają serwery wtyczki; gdy żaden bot żadnych nie wskazuje, dostają je wszystkie boty paczki.
- `autonomy` to `ask_always` lub `ask_risky`. Bot z paczki nigdy nie startuje w pełni autonomicznie: `autonomous` jest obniżane do `ask_risky` z ostrzeżeniem.
- `rules` tylko zawężają to, co bot może robić: `ask` (najpierw pytaj) albo `hand_off` (robi to osoba), dopasowywane przez `tool`, `group` lub `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Reguły, które zezwalają, są pomijane. Do 20.
- `knowledge` to do 5 źródeł, które bot czyta: `website` (adres `https`, `max_pages` do 200, domyślnie 20) albo `github` (repozytorium `github.com`). Synchronizują się codziennie, co trochę kosztuje, więc podgląd liczy strony.

### Rutyny

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Rutyna działa na bocie, który ją wymienia, w przeciwnym razie na bocie wybranym przez osobę, w przeciwnym razie na pierwszym bocie paczki. Rutyny z paczki, której Casama nie sprawdziła, startują wyłączone.

### Aplikacje i style

`com.casama/apps/<id>/app.json` to format aplikacji z galerii plus `name`. Aplikacja z paczki dołącza do listy aplikacji tej przestrzeni roboczej jako `<pack>.<id>`. Aplikacja nie może używać nazwy wbudowanej aplikacji ani aplikacji z galerii, która łączy się z innym hostem.

Style to pliki motywów, schematów i tapet z galerii plus `name`. Są oferowane na urządzeniu po instalacji; nigdy same nie zmieniają niczyjego stylu.

## Do czego ma dostęp

Podgląd i `plugin-check` ustalają, z plików, a nie ze słowa autora:

- czy uruchamia kod i na komputerach ilu botów;
- z jakimi hostami łączą się jej serwery, aplikacje i wiedza;
- o jakie sekrety i ustawienia prosi;
- ile zaplanowanych uruchomień tygodniowo robią jej rutyny, z odpowiedziami domyślnymi;
- ile źródeł wiedzy i stron czytają jej boty.

Aktualizacja, która sięga dalej (nowe hosty, sekrety lub serwery), pyta ponownie przed instalacją.

## Instalowanie, aktualizowanie, usuwanie

- **Instalacja** tworzy zwykłe boty, umiejętności, rutyny i połączenia. Boty podlegają tym samym limitom i polityce modeli co bot, którego tworzysz sam. Umiejętności przestrzeni roboczej wymagają administratora; dla kogokolwiek innego są pomijane z adnotacją. Obowiązują zasady galerii przestrzeni roboczej (**Ustawienia > Galeria**): paczka z katalogu według wpisu wtyczki (`plugin/<id>`), link według repozytorium (`repo/<owner>:<repo>`), plik lub link do udostępniania według nazwy (`pack/<name>`). Gdy potrzebne jest zatwierdzenie administratora, całe żądanie czeka na niego.
- **Aktualizacja** pokazuje różnice dla każdego bota, umiejętności, rutyny, aplikacji, stylu i serwera. To, co edytowałeś, zostaje twoje, chyba że wybierzesz wersję paczki; to, co nowsza wersja pominęła, zostaje u ciebie.
- **Usunięcie** zabiera narzędzia paczki i elementy, których nie zmieniałeś. Boty zostają, chyba że poprosisz o ich usunięcie, tak samo wszystko, co edytowałeś.

## Udostępnij jako paczkę

Każdy może zamienić boty w paczkę: **Udostępnij jako paczkę** w aplikacji, `casama packs export` albo `POST /v1/orgs/{id}/packs/export`. Zapisuje osobowości botów, umiejętności (z ich plikami), zaplanowane rutyny, aplikacje, których używają (po nazwie, nigdy z ich logowaniami), ich wtyczki (przez link i commit) oraz, opcjonalnie, styl tego urządzenia. Zapisy w pamięci, czaty, pliki i sekrety nigdy tam nie trafiają. Przed udostępnieniem każdy plik jest skanowany pod kątem rzeczy wyglądających jak klucze i własnych wartości sekretów przestrzeni roboczej.

Link do udostępniania (`POST /v1/orgs/{id}/packs/share`) działa przez 30 dni dla każdego zalogowanego i można go zakończyć wcześniej albo zgłosić.

## Sprawdź ją

```sh
npx @casama/plugin-check my-kit --strict
```

Wypisuje boty, umiejętności, rutyny, aplikacje, style, reguły, pytania i zasięg paczki oraz kończy się błędem przy wszystkim, co Casama by odrzuciła. Workflow GitHub z `casama init` uruchamia tę samą kontrolę przy każdym pushu.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Co niesie paczka: podaj `url` (i `commit`), `gallery_id`, `share_token` albo `files` |
| `POST /v1/packs` | Instalacja: to samo źródło plus `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 zainstalowano, 202 czeka na administratora |
| `GET /v1/packs?org_id=` | Zainstalowane paczki, z każdym elementem i informacją, czy go edytowałeś |
| `GET`/`POST /v1/packs/{id}/update` | Nowsza wersja jako różnice; zastosuj ją przez `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Usuń |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Udostępnij jako paczkę |
| `GET`/`DELETE /v1/pack-shares/{token}` | Podgląd linku do udostępniania; zakończ go |
| `GET /v1/gallery/packs` | Półka Paczki |

Także: `casama packs preview|install|list|update|remove|export` w [CLI](./cli.md), `client.packs` w [kliencie TypeScript](./typescript.md), `client.packs` w [SDK Dart](./sdk.md) oraz `list_packs`, `preview_pack` i `install_pack` przez MCP.

## Limity

5 botów, 30 umiejętności, 20 rutyn, 12 aplikacji, 12 stylów, 12 includes, 6 pytań, 20 reguł i 5 źródeł wiedzy na bota; limity wtyczki (400 plików, 10 MB) dotyczą całego folderu.
