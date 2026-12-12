# Szablony, udostępnianie i import

Bota możesz przekazać dalej na dwa sposoby: udostępnić kopię jako szablon, który każdy może zaimportować do swojej przestrzeni roboczej, albo dać osobom w swojej przestrzeni roboczej dostęp do samego bota. Możesz też przenieść bota z innej aplikacji z agentem.

| Chcesz | Użyj |
| --- | --- |
| Dać komuś kopię bota, którą skonfiguruje jako własnego | [Udostępnij jako szablon](#share-a-bot-as-a-template) |
| Pozwolić współpracownikom rozmawiać z jednym z twoich botów, edytować go lub nim zarządzać | [Udostępnianie](#share-a-bot-with-people) |
| Przenieść agenta z OpenClaw lub Hermes Agent | [Importuj agenta](#import-an-agent) |
| Przenieść bota z Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark lub Instinct | [Wklej konfigurację bota](#paste-a-bot-s-setup) |
| Przenieść to, co ChatGPT lub Claude wie o tobie | [Importuj zapisy w pamięci](#import-memories-from-chatgpt-or-claude) |
| Udostępnić stronę, obraz, dokument lub plik, które zrobił bot | [Udostępnij to, co robią boty](#share-what-bots-make) |
| Udostępnić czat | [Udostępnij lub wyeksportuj czat](#share-or-export-a-chat) |

## Udostępnij bota jako szablon

Szablon to kopia konfiguracji bota: jego instrukcji, umiejętności, rutyn i usług, których używa. Nigdy nie zawiera kluczy, sekretów ani danych logowania.

1. Otwórz **Profil bota** → **Zaawansowane** → **Udostępnij jako szablon** tego bota.
2. Opcjonalnie: zaznacz **Dołącz zapisy w pamięci**. Zostaw to wyłączone, chyba że ufasz osobom, którym udostępniasz, bo przenosi to, czego bot nauczył się o tobie i twojej pracy.
3. Wybierz sposób udostępnienia:
   - **Zapisz jako plik** zapisuje plik `.casama-bot.json`.
   - **Kopiuj link** tworzy link i go kopiuje. Linki działają przez 30 dni.

Każdy, kto widzi bota, może zapisać go jako plik. Tworzenie linku i dołączanie zapisów w pamięci jest dla osób, które zarządzają botem. Każde udostępnienie jest zapisywane w dzienniku audytu.

Co niesie szablon:

| Dołączone | Nigdy niedołączane |
| --- | --- |
| Nazwa, opis i instrukcje | Klucze modeli i wybór modelu |
| Poziom autonomii | Sekrety i hasła |
| Jego wbudowana maskotka | Logowania do aplikacji (tokeny OAuth) |
| Własne umiejętności bota, z ich plikami | Umiejętności przestrzeni roboczej |
| Jego rutyny powtarzalne | Rutyny jednorazowe |
| Aplikacje i usługi, których używa, tylko z nazwy | |
| Zapisy w pamięci, tylko jeśli zaznaczono **Dołącz zapisy w pamięci** | |

Szablony używają otwartego formatu `casama.bot`, który przyjmuje też społecznościowe repozytorium szablonów. Format pliku opisuje [Szablony botów](/develop/bot-templates).

## Importuj bota

1. Otwórz szablon:
   - **Plik:** wybierz **Dodaj** (przycisk **+**) → **Importuj bota**, a potem wskaż plik.
   - **Link:** otwórz go. Działa dla każdego zalogowanego w Casama, w dowolnej przestrzeni roboczej.
2. Przejrzyj **Co się z nim wiąże**: instrukcje, umiejętności, rutyny, aplikacje do **Połącz po imporcie** i liczbę zapisów w pamięci.
3. Wybierz, czy **Zaplanować jego rutyny** i **Zachować jego zapisy w pamięci**.
4. Na serwerze na własnym serwerze w sekcji **Model** wybierz **Klucz modelu** ze swojej przestrzeni roboczej i **Model**. Domyślny model klucza jest już wpisany. Casama Cloud wybiera model za ciebie i pomija ten krok.
5. Wybierz **Importuj bota**.

Nowy bot należy do ciebie, a jego rutyny działają w twojej strefie czasowej. Casama nie może logować się za ciebie do aplikacji, więc jeśli szablon jakichś używa, w Integracjach zobaczysz, które połączyć. Import liczy się do limitu botów twojej przestrzeni roboczej.

## Udostępnij bota osobom

Domyślnie każdy w przestrzeni roboczej może rozmawiać z botem. Ustaw go jako prywatnego, aby wybrać dokładnie, kto go widzi, albo dodaj osoby, które mają móc go zmieniać.

1. Otwórz **Profil bota** → **Udostępnianie** tego bota.
2. Włącz **Prywatny**, aby ukryć bota przed wszystkimi poza tobą i osobami, które wymienisz.
3. W sekcji **Osoby** dodaj członków przestrzeni roboczej. Każdy zaczyna z **Może rozmawiać**.
4. Zmień dostęp każdej osoby albo usuń ją przez **×**.
5. Wybierz **Zapisz**.

| Dostęp | Co mogą robić |
| --- | --- |
| **Może rozmawiać** | Widzieć bota i rozmawiać z nim. |
| **Może edytować** | Także zmieniać jego ustawienia, pamięć, wiedzę i inne rzeczy, które mogą zmieniać zarządcy bota. |
| **Może zarządzać** | Także zmieniać, kto ma dostęp. |

Twórca bota i administratorzy przestrzeni roboczej zawsze mogą zmieniać udostępnianie. Wymienić można tylko członków przestrzeni roboczej, a każda zmiana jest zapisywana w dzienniku audytu. Dostęp można też nadać całej roli (na przykład wszystkim, którzy są administratorami lub wyżej) przez API; takie wpisy pokazują się jako **Wszyscy, którzy są …**.

Z CLI `casama bot create --private` tworzy bota, którego widzisz tylko ty.

### Bot pracujący dla kogoś używa tylko jego rzeczy

Gdy z jednego bota korzysta kilka osób, działa on dla tej, która zaczęła pracę, i używa tylko tego, czego ta osoba może używać:

- Narzędzia lokalne (serwery MCP) na czyimś własnym komputerze są oferowane tylko w jego uruchomieniach.
- Bot, którego komputerem jest czyjś osobisty komputer, nie użyje go w uruchomieniach innych osób.
- Osobiste menedżery haseł i plany ChatGPT działają tak samo.

Wiedza należy do bota lub przestrzeni roboczej, więc dzielą ją wszyscy, którzy mogą rozmawiać z botem.

## Importuj agenta

Przenieś agenta z OpenClaw lub Hermes Agent: jego osobowość, umiejętności, harmonogramy i zapisy w pamięci. Przed utworzeniem bota przeglądasz wszystko, a klucze i pliki ustawień nigdy nie są czytane.

1. Wybierz **Dodaj** (przycisk **+**) → **Importuj agenta**.
2. W aplikacji na komputer wybierz **Wskaż jego folder**. Wszędzie możesz wybrać **Prześlij ZIP jego folderu** (działa ZIP całego folderu domowego albo tylko jego folderu roboczego).
3. Przejrzyj, co znaleziono. Edytuj **Nazwę**, przeczytaj osobowość i odznacz każdą umiejętność, rutynę lub zapis w pamięci, których nie chcesz. Pliki, które nie zostały zaimportowane, są wymienione z powodem.
4. Na serwerze na własnym serwerze wybierz **Klucz modelu** i **Model**. Potem wybierz **Importuj agenta**.

Co w co się zmienia:

| Z | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Osobowość | `SOUL.md` i `AGENTS.md`; `IDENTITY.md` podaje nazwę | `SOUL.md`, plus `AGENTS.md` lub `.hermes.md` |
| Fakty | `MEMORY.md` | `memories/MEMORY.md` |
| Preferencje | `USER.md` | `memories/USER.md` |
| Epizody | Najnowsze 60 notatek dziennych w `memory/` | |
| Umiejętności | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Rutyny | Zaplanowane zadania w `cron/jobs.json` | Zaplanowane zadania w `cron/jobs.json` |

Przy okazji:

- **Nigdy nie czytane:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, bazy danych, sesje, dzienniki i historia uruchomień.
- **Nie zamieniane w rutyny, z notatką:** wstrzymane, jednorazowe, zakończone i nieczytelne zadania. Zadania działają w twojej strefie czasowej.
- **Poprawiane:** nieprawidłowe nazwy umiejętności są zmieniane, więc `Weekly Report` staje się `weekly-report`.
- **Inne pliki** (takie jak `HEARTBEAT.md` lub notatki) można skopiować do `~/imported/openclaw/` lub `~/imported/hermes/` na komputerze nowego bota. Zaznacz **Kopiuj … innych plików**, aby to zrobić.

Import przechodzi przez ten sam przegląd i te same limity co szablon, więc jest jeden sposób tworzenia bota spoza Casama.

## Wklej konfigurację bota

Przenieś bota z Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet lub Cowork, Hark Pro, Instinct albo z dowolnej innej aplikacji, której bot potrafi opisać siebie. Twój stary bot odpowiada na prompt swoją konfiguracją, a ty wklejasz odpowiedź do Casama. Nic nie jest czytane z serwerów drugiej aplikacji.

1. Wybierz **Dodaj** (przycisk **+**) → **Importuj agenta** → **Wklej konfigurację bota**.
2. Wskaż, gdzie twój bot jest teraz. **Skopiuj** prompt i wyślij go staremu botowi.
3. Wklej całą jego odpowiedź w polu **2. Wklej odpowiedź**, a potem wybierz **Dalej**.
4. Przejrzyj, co znaleziono, odznacz, czego nie chcesz, i wybierz **Importuj agenta**.

Prompt prosi o stały format:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Co w co się zmienia:

| W odpowiedzi | W Casama |
| --- | --- |
| `NAME`, `ABOUT` | Nazwa i opis bota |
| `INSTRUCTIONS` | Jego instrukcje |
| `ASK_FIRST` | Lista „Zapytaj mnie przed” w jego instrukcjach; reguła typu „wszystko” ustawia pytanie za każdym razem |
| `SCHEDULE` | Rutyny. Godziny mogą mieć postać `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` lub `every 30 minutes` i działają w twojej strefie czasowej |
| `EVENT` | Nie zamieniane w rutyny. Notatka wskazuje najbliższy wyzwalacz: Spotkania, Wiadomości, GitHub lub webhook |
| `SKILL` | Umiejętności, z krokami jako instrukcjami umiejętności |
| `APP` | Pokazywane jako aplikacje do połączenia po imporcie |
| `MEMORY`, `PREFERENCE` | Zapisy w pamięci |

Przy okazji:

- **Klucze są usuwane.** Wiersze, które wyglądają jak klucze, tokeny, hasła lub numery kart, są odrzucane, zanim cokolwiek zostanie przeczytane, z notatką, ile ich było.
- **Markdown jest w porządku.** Pogrubione etykiety, nagłówki takie jak `## Schedules`, listy punktowane i bloki kodu działają.
- **Działa każdy tekst.** Jeśli wklejony tekst nie trzyma się formatu, na przykład skopiowany ze strony ustawień, całość staje się instrukcjami bota, z notatką.
- **Co się nie przenosi:** komputer, pliki i logowania drugiej aplikacji. Zaloguj się ponownie do aplikacji bota w Integracjach.
- **ChatGPT Dots** nie ma harmonogramów i nie da się wylistować jego zapisów w pamięci jeden po drugim, więc import z Dots to głównie jego instrukcje.
- **Hark Pro** nie ma pamięci w EOG, Wielkiej Brytanii ani Szwajcarii, więc import stamtąd nie ma zapisów w pamięci.
- **Instinct** działa przez SMS-y, więc jego prompt jest krótki i prosi o zwykłe wiersze bez formatowania. Jeśli odpowiedź przyjdzie jako kilka SMS-ów, wklej je wszystkie razem do pola.

Obowiązuje ten sam przegląd i te same limity co dla szablonu.

## Importuj zapisy w pamięci z ChatGPT lub Claude

1. Otwórz ekran **Pamięć** bota i wybierz przycisk importu.
2. **Skopiuj** prompt do ChatGPT lub Claude, potem wklej jego odpowiedź w polu **Jego odpowiedź** i wybierz **Dalej**.
3. Odznacz, co jest błędne, i wybierz **Zapisz**.

Zobacz [Pamięć i wiedza](/guide/memory).

## Udostępnij to, co robią boty

Strony, obrazy, filmy, dźwięki, dokumenty i pliki, które robi bot, są przechowywane w [Bibliotece](/guide/library), a każdy z nich można udostępnić osobno.

1. Otwórz element w Bibliotece.
2. W sekcji **Kto może to zobaczyć** wybierz **Tylko ja**, **Przestrzeń robocza** lub **Każdy z linkiem**.

**Każdy z linkiem** daje publiczny link, który każdy może otworzyć bez logowania. Ponowne upublicznienie daje nowy link, a stary przestaje działać. Przestrzeń robocza może utworzyć najwyżej 20 nowych publicznych linków dziennie, a każdy publiczny element ma link, przez który widzowie mogą go zgłosić. Szczegóły są w [Bibliotece](/guide/library).

Aby umieścić witrynę w sieci pod własnym adresem albo na własnej domenie, zobacz [Witryny i domeny](/guide/sites-and-domains).

## Udostępnij lub wyeksportuj czat

Przez [API HTTP](/develop/api) możesz:

- **Wyeksportować czat** jako Markdown lub JSON (`GET /v1/conversations/{id}/export`). Eksport zawiera tylko to, co w nim widzisz.
- **Udostępnić link tylko do odczytu** do czatu (`POST /v1/conversations/{id}/share` z `public: true`). Link pokazuje czat tak, jak widział go jego założyciel, z załącznikami wymienionymi tylko po nazwie. Ponowne udostępnienie daje nowy link; `public: false` go wyłącza. Udostępnić czat może tylko osoba, która go założyła, albo zarządcy bota, a czatu, który zawiera dane osobowe z urządzenia, nie można upublicznić.

Aplikacja nie ma jeszcze do tego przycisków.

## Ograniczenia

- Szablon mieści najwyżej 30 umiejętności, 20 rutyn, 200 zapisów w pamięci i 20 000 znaków instrukcji. Importy agentów przekraczające te limity są przycinane, z notatką.
- Przesłane pliki agenta mogą mieć do 50 MB i 3000 plików.
- Linków do szablonów nie można cofnąć z poziomu aplikacji; wygasają po 30 dniach.
- Aplikacja udostępnia bota tylko poszczególnym członkom. Dostęp dla całej roli wymaga API (`PUT /v1/bots/{id}/access`).
- Nowsze wersje OpenClaw trzymają zaplanowane zadania w bazie danych, która nie jest czytana, więc te zadania się nie przenoszą.
- Inne pliki są przechowywane przez jeden dzień po imporcie agenta. Jeśli nowy bot nie ma jeszcze komputera, nie można ich skopiować; daj mu komputer i zaimportuj ponownie.

## Powiązane

- [Paczki](/guide/packs): udostępnij kilka botów z ich umiejętnościami i rutynami jednym linkiem
- [Szablony botów](/develop/bot-templates)
- [Boty i modele](/guide/bots)
- [Pamięć i wiedza](/guide/memory)
- [Przestrzenie robocze i zespoły](/guide/workspaces)
