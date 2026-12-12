# Limity

Wszystkie domyślne limity, czasy oczekiwania, budżety i pułapy w Casama, co się dzieje, gdy uruchomienie lub rozmowa je osiągnie, i czy możesz je zmienić. O tym, co się dzieje, gdy uruchomienie w tle lub w czacie kończy się na limicie, przeczytasz w [Gdy uruchomienie osiągnie limit](/guide/usage#when-a-run-hits-a-limit); o rozmowach na żywo w [Gdy rozmowa na żywo kończy się z powodu limitu](#when-a-live-call-ends-for-a-limit).

## Uruchomienia, wiadomości od botów i budżety

| Limit | Domyślnie | Po osiągnięciu | Czy możesz to zmienić? | Szczegóły |
| --- | --- | --- | --- | --- |
| Kroki na uruchomienie | Zależnie od planu: Darmowy 40, Plus 60, Pro 100, Max 150; 100 na własnym serwerze | Bot mówi, dokąd dotarł, a uruchomienie kończy się kodem `max_steps_exceeded`; dotknij **Kontynuuj**, aby pracować dalej | Z twoim planem | [Użycie](/guide/usage#other-limits-on-every-run) |
| Kroki na wiadomość od bota (podsumowania i podglądy) | 8 (plus 8 000 znaków na odczyt z aplikacji) | Wiadomość od bota kończy się kodem `max_steps_exceeded`; długie wyniki z aplikacji są przycinane | Nie (stałe) | [Rutyny](/guide/routines#check-ins) |
| Czas na uruchomienie | 30 minut | Uruchomienie kończy się kodem `wall_time_exceeded` | Nie (stałe) | [Użycie](/guide/usage#other-limits-on-every-run) |
| Budżet bota na uruchomienie | $1 | Uruchomienie kończy się kodem `budget_exceeded` | Tak (CLI, API lub bot zarządzający botami) | [Użycie](/guide/usage#bot-budgets) |
| Dzienny budżet bota | $10 (doba UTC) | Aktywne uruchomienia są zatrzymywane, a nowe odrzucane (`daily_budget_exceeded`) do północy UTC | Tak (CLI, API lub bot zarządzający botami) | [Użycie](/guide/usage#bot-budgets) |
| Płatne wywołania aplikacji na uruchomienie (konto Composio serwera) | 40 wywołań | Dalsze wywołania są wstrzymywane, a bot pyta przed kontynuacją; po twojej następnej wiadomości limit jest odnawiany. Duże zadania korzystają z narzędzi wsadowych | Nie (stałe) | [Połączenia](/guide/connections#composio-and-pipedream) |
| Budżet i czas podagenta | 20% pozostałego budżetu rodzica (min. $0.01); domyślnie 10 min (do 1 godz.) | Podagent zatrzymuje się i zwraca swój status rodzicowi | Bot nadrzędny może poprosić o mniejszy budżet lub ustawić czas do 1 godz. | [Boty razem](/guide/bots-together#subagents) |
| Równoległe podagenty | Do 5 naraz (dzielą 40% pozostałego budżetu) | Bot czeka na zakończenie partii, zanim zacznie kolejne | Nie (stałe) | [Boty razem](/guide/bots-together#subagents) |
| Głębokość delegowania między botami | 3 poziomy | Głębsze delegowania lub pętle wracające do bota, który już jest w łańcuchu, są odrzucane | Nie (stałe) | [Boty razem](/guide/bots-together#hand-a-task-to-another-bot) |
| Ochrona przed pętlami | Trzeci identyczny krok zmieniający dane z rzędu jest blokowany; 5 nieudanych kroków z rzędu kończy uruchomienie | Uruchomienie zatrzymuje się z kodem `stuck_looping`, mówi, co udało się zrobić, i proponuje Kontynuuj | Nie (stałe) | [Autonomia](/guide/autonomy#the-loop-guard) |
| Oczekiwanie na zatwierdzenie lub przejęcie ekranu | 24 godziny | Prośba wygasa i jest traktowana jako odrzucona lub zamknięta | Nie (stałe) | [Autonomia](/guide/autonomy#approvals) |
| Połączona aplikacja AI (`ask_bot`) i oczekiwanie na zewnętrznego agenta A2A | 10 minut | Wywołujący dostaje `waiting_approval` lub status przekroczenia czasu | Nie (stałe) | [MCP](/guide/mcp), [Boty razem](/guide/bots-together) |
| Jednoczesne uruchomienia na przestrzeń roboczą | 5 aktywnych uruchomień (20 na worker) | Dodatkowe uruchomienia czekają w kolejce, aż zwolni się miejsce | Na własnym serwerze: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Konfiguracja](/self-hosting/configuration#models-and-ai-gateway) |

## Narzędzia, agenci kodujący i komputery

| Limit | Domyślnie | Po osiągnięciu | Czy możesz to zmienić? | Szczegóły |
| --- | --- | --- | --- | --- |
| Limit czasu polecenia powłoki | 10 minut (bot może poprosić o do 1 godziny) | Polecenie jest zatrzymywane, a uruchomienie dostaje błąd przekroczenia czasu | Bot może ustawić do 3600 s na polecenie | [Komputery](/guide/computers#limits) |
| Limit czasu akcji w przeglądarce | 90 sekund | Krok kończy się błędem przeglądarki | Nie (stałe) | [Komputery](/guide/computers#the-browser-and-sign-ins) |
| Oczekiwanie na blokadę przeglądarki między czatami | 90 sekund | Drugi czat lub bot działa dalej bez przeglądarki albo mówi ci, że czeka | Nie (stałe) | [Komputery](/guide/computers#the-browser-and-sign-ins) |
| Limit czasu akcji na pulpicie | 60 sekund | Krok kończy się błędem pulpitu | Nie (stałe) | [Komputery](/guide/computers#limits) |
| Uruchomienie agenta kodującego | 30 min na komputerze; 60 min w chmurze | Proces agenta lub zadanie w chmurze jest zatrzymywane | Bot lub własny agent może ustawić 1–120 min | [Agenci kodujący](/guide/coding-agents#options-the-bot-can-set) |
| Pomocnicze polecenia narzędzia do kodowania (instalacja, git diff) | 2 minuty | Krok pomocniczy kończy się błędem przekroczenia czasu | Nie (stałe) | [Agenci kodujący](/guide/coding-agents#limits) |
| Uśpienie bezczynnego komputera | 5 minut bez użycia | Folder domowy jest zapisywany, a komputer się zatrzymuje | Tak, dla każdego komputera: 5, 15, 30 lub 60 min | [Komputery](/guide/computers#sleep-and-wake) |
| Automatyczna pauza podglądu na żywo | 5 minut bez działań i bez pracy bota | Pyta **Nadal oglądasz?**, a potem wstrzymuje strumień, żeby komputer mógł zasnąć | Nie (stałe) | [Komputery](/guide/computers#live-view) |
| Oddanie kontroli w podglądzie na żywo | 15 minut bez działań | Kontrola wraca do bota automatycznie | Nie (stałe) | [Komputery](/guide/computers#take-control-and-hand-back) |
| Ponowne połączenie podglądu na żywo | ~45 sekund | Przełącza się na zrzuty ekranu z opcją **Spróbuj ponownie** | Nie (stałe) | [Komputery](/guide/computers#live-view) |
| Punkty przywracania | Automatyczne co 10 min; zachowywane ostatnie 20 lub z 7 dni | Szybkie usuwanie pomija dodatkowe punkty automatyczne; najstarsze punkty są usuwane | Bot lub człowiek może w każdej chwili zapisać ręczny punkt przywracania | [Komputery](/guide/computers#restore-points) |
| Pobierz wszystkie pliki jako zip | 1 GB (`~/workspace`) | Większych folderów nie da się spakować do zip w jednym pobraniu | Nie (stałe) | [Komputery](/guide/computers#manage-a-computer) |
| Limit czasu polecenia lub pytania lokalnego towarzysza | 10 minut oczekiwania na twoją odpowiedź | Pytanie wygasa i jest traktowane jako odrzucone | Nie (stałe) | [Twój własny komputer](/guide/companion) |

## Głos, rozmowy na żywo i dzwonienia botów

Właściciele serwerów na własnym serwerze mogą zmienić limity rozmów i dzwonienia w **Konsola administratora → Usługi → Limity rozmów** (lub `GET`/`PUT /v1/admin/call-limits`).

| Limit | Domyślnie | Po osiągnięciu | Czy możesz to zmienić? | Szczegóły |
| --- | --- | --- | --- | --- |
| Rozłączenie po ciszy w rozmowie | 60 sekund bez mowy | Aplikacja się rozłącza (wstrzymane, gdy trwa zadanie lub rozmowa jest zawieszona) | Konsola administratora: `silence_seconds` (20–900 s) | [Głos](/guide/voice#the-call-screen) |
| Najdłuższa rozmowa na żywo | 60 minut | Bot ostrzega przed końcem, żegna się, a rozmowa się kończy | Konsola administratora: `max_call_minutes` (5–240 min) | [Głos](/guide/voice#the-call-screen) |
| Ostrzeżenie przed limitem | ~60 sekund przed limitem długości lub wydatków | Bot ostrzega jednym krótkim zdaniem, zanim zakończy | Konsola administratora: `warning_seconds` (15–300 s, maks. połowa długości rozmowy) | [Głos](/guide/voice#the-call-screen) |
| Czyszczenie porzuconych rozmów | 60 sekund bez sygnału życia z aplikacji | Serwer kończy rozmowę i rozlicza płatności (`heartbeat_seconds` 15 s, 5–60 s) | Konsola administratora: `abandoned_seconds` (60–900 s) | [Głos](/guide/voice#the-call-screen) |
| Jednoczesne płatne rozmowy na żywo na przestrzeń roboczą | 3 otwarte rozmowy | Nowa rozmowa jest odrzucana z kodem `429 too_many_calls` | Nie (stałe) | [Głos](/guide/voice) |
| Rezerwa na start rozmowy na żywo (Casama Cloud) | Co najmniej 2 minuty kredytów | Rozmowa jest odrzucana (`out_of_credits`) przed połączeniem | Dodaj kredyty lub ulepsz plan | [Głos](/guide/voice) |
| Limit czasu dzwonienia bota | 45 sekund | Dzwonienie się kończy i wysyłane jest powiadomienie o nieodebranej rozmowie | Nie (stałe) | [Głos](/guide/voice#when-a-bot-calls-you) |
| Dzienny limit dzwonień botów | 3 dzwonienia dziennie łącznie ze wszystkich botów | Dzwonienie się kończy, wysyłane jest powiadomienie, a bot dostaje informację dlaczego. Dzwonienia, które nie dotarły na żadne urządzenie, nie są liczone | Konsola administratora: `ring_daily_cap` (0–20; `0` wyłącza dzwonienie) | [Głos](/guide/voice#when-a-bot-calls-you) |
| Przerwa między dzwonieniami jednego bota | 30 minut między dzwonieniami | Ten sam bot czeka przed ponownym dzwonieniem; zamiast tego wysyła powiadomienie. Dzwonienia, które nie dotarły na żadne urządzenie, nie są liczone | Konsola administratora: `ring_cooldown_minutes` (0–1440 min) | [Głos](/guide/voice#when-a-bot-calls-you) |
| Przekazanie narzędzia w rozmowie głosowej | ~12 sekund | Dłuższe narzędzia przechodzą do czatu, a bot mówi ci, gdy są gotowe | Nie (stałe) | [Głos](/guide/voice#the-call-screen) |
| Kontekst rozmowy i osobowość | Pierwsze 1500 znaków instrukcji; do 20 poprzednich tur (~600 tokenów); ~5 min ruchomego okna na żywo | Najstarsze tury na żywo są przycinane (8000 → 3000 tokenów); wszystko zostaje zapisane w czacie | Na własnym serwerze: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Głos](/guide/voice#the-call-screen), [Konfiguracja](/self-hosting/configuration#advanced-settings) |
| Fragment czytany na głos | 4000 znaków | Dłuższe odpowiedzi są czytane do tego limitu | Nie (stałe) | [Głos](/guide/voice) |

## Gdy rozmowa na żywo kończy się z powodu limitu

W odróżnieniu od uruchomień czatu i rutyn (które kończą się od razu kodem nieudanego uruchomienia, opisanym w [Gdy uruchomienie osiągnie limit](/guide/usage#when-a-run-hits-a-limit)), rozmowa na żywo stara się zakończyć łagodnie, żeby nikt nie został uciszony w pół zdania.

### Zanim rozmowa się zacznie

W Casama Cloud (i na każdym serwerze egzekwującym płatności i limity) przed otwarciem sesji rozpoczęcie rozmowy sprawdza, czy jest jeszcze zapas. Jeśli któryś limit jest już osiągnięty, rozmowa się nie zaczyna:

- **Brak kredytów** (`out_of_credits`): w przestrzeni roboczej zostało mniej niż 2 minuty rezerwy na rozmowy; aplikacja otwiera arkusz kredytów lub płatności.
- **Dzienny limit planu** (`cloud_daily_cap`): przestrzeń robocza w Casama Cloud osiągnęła dzienny limit wydatków na modele i głos (zeruje się o północy UTC).
- **Miesięczny limit przestrzeni roboczej** (`quota_exceeded`): przestrzeń robocza na własnym serwerze osiągnęła miesięczny limit wydatków.
- **Dzienny budżet bota** (`daily_budget_exceeded`): bot osiągnął dzienny budżet na dobę UTC.
- **Za dużo otwartych rozmów** (`too_many_calls`): w przestrzeni roboczej trwają już 3 płatne rozmowy.

### W trakcie rozmowy

W rozmowach przekazywanych przez serwer (Casama Cloud albo własny serwer z `LIVE_CALL_RELAY=on`) serwer co 20 sekund sprawdza pozostały czas i zapas:

1. **Ostrzeżenie (zostaje ~60 sekund):** bot dostaje polecenie, by jednym krótkim zdaniem dać ci znać, że rozmowa zaraz osiągnie limit.
2. **Pożegnanie i czyste zakończenie:** gdy limit zostanie osiągnięty (lub zostaje mniej niż 20 sekund zapasu), bot mówi krótkie, 1–2-zdaniowe pożegnanie, wyjaśnia powód i zaznacza, że wszystko, co już ruszyło, trwa dalej w czacie. Gdy odtwarzanie się skończy (najdłużej po 30 sekundach), serwer czysto zamyka rozmowę (aplikacja nie łączy się automatycznie ponownie), rozlicza użycie i dodaje do czatu kartę z podsumowaniem rozmowy.

| Powód zakończenia (`end_reason`) | Dlaczego rozmowa się zakończyła |
| --- | --- |
| `max_length` | Osiągnięto limit najdłuższej rozmowy (domyślnie 60 minut) |
| `credits` | W przestrzeni roboczej skończyły się kredyty |
| `daily_cap` | Plan Casama Cloud osiągnął dzienny limit wydatków (zeruje się o północy UTC) |
| `quota` | Przestrzeń robocza osiągnęła miesięczny limit wydatków |
| `bot_budget` | Bot osiągnął dzienny budżet (zeruje się o północy UTC) |
| `silent` | Rozłączenie po ciszy w rozmowie (60 s bez mowy i bez działających zadań) lub czyszczenie porzuconej rozmowy (60 s bez sygnału życia z aplikacji) |
| `hung_up` | Rozmowę zakończono z twojej strony (albo zastąpiła ją inna rozmowa) |

W rozmowach połączonych bezpośrednio z Gemini przez twój własny klucz Google AI (`LIVE_CALL_RELAY=off`) serwer nie leży na ścieżce dźwięku, więc to aplikacja sama pilnuje rozłączenia po ciszy i zakończenia najdłuższej rozmowy, a serwer nadal czyści rozmowy porzucone przez aplikacje, które się rozłączyły.

## Powiadomienia, przestrzenie robocze i plany Casama Cloud

| Limit | Domyślnie | Po osiągnięciu | Czy możesz to zmienić? | Szczegóły |
| --- | --- | --- | --- | --- |
| Proaktywne, niepilne powiadomienia push | 5 na bota dziennie (według strefy czasowej użytkownika; bez podsumowania) | Dodatkowe powiadomienia o normalnej pilności czekają w twojej skrzynce na poranne podsumowanie | Nie (pilne powiadomienia i odpowiedzi nie są liczone) | [Uwaga](/guide/attention#attention-rules-when-youre-busy) |
| Godziny ciszy | od 22:00 do 07:00 | Niepilne powiadomienia i zaplanowane wiadomości od botów czekają do końca godzin ciszy | Tak, w Ustawieniach lub dla każdego bota | [Uwaga](/guide/attention#set-quiet-hours) |
| Udział wiadomości od botów w dziennym limicie (Casama Cloud) | 40% łącznie dla wszystkich wiadomości od botów | Wiadomości od botów kończą się na ten dzień, żeby twoje własne czaty miały zapas | Nie (stałe) | [Rutyny](/guide/routines#check-ins) |
| Kody i linki zaproszeń do przestrzeni roboczej | Kod: 48 godzin; zaproszenie e-mailem: 7 dni; własny link: 1, 7, 30 dni lub bez końca (1, 5, 25 lub bez limitu użyć) | Wygasłe zaproszenia są odrzucane; błędne próby użycia zaproszenia blokują się po 10 próbach w 10 minut | Administratorzy ustawiają wygaśnięcie i liczbę użyć dla własnych linków | [Przestrzenie robocze](/guide/workspaces#invite-people) |
| Przestrzenie robocze Casama Cloud na osobę | Do 5 własnych przestrzeni roboczych | Tworzenie kolejnej przestrzeni roboczej jest zablokowane | Nie (stałe) | [Użycie](/guide/usage#plans) |
| Nagrody za zaproszenie znajomego | Do 20 nagradzanych znajomych (po kredytach za $2 dla każdego); kod trzeba wpisać w ciągu 7 dni od rejestracji | Dodatkowe zaproszenia nie dają nagród w kredytach | Nie (stałe) | [Użycie](/guide/usage#invite-friends) |
| Limity przestrzeni roboczych na własnym serwerze | Bez limitu, dopóki go nie ustawisz | Blokuje nowe boty lub uruchomienia po przekroczeniu miesięcznych wydatków (`quota_exceeded`) | Konsola administratora → **Przestrzenie robocze** → **Edytuj limity** | [Użycie](/guide/usage#workspace-quotas) |
| Adresy e-mail botów | Darmowy 1, Plus 2, Pro 5, Max 15 na przestrzeń roboczą; rezerwacji rocznie: ta liczba plus 3 | Zarezerwowanie kolejnego jest zablokowane | Ulepsz plan lub zwolnij jeden adres | [Adres e-mail bota](/guide/bot-email) |
| Wysłane wiadomości bota | Darmowy 20, Plus 50, Pro 150, Max 300 dziennie; do nowych osób w planie Darmowy brak, potem 10, 30, 100 | Wysyłanie kończy się na ten dzień. Usunięcie wysłanych wiadomości nie zeruje limitu | Nie (stałe) | [Adres e-mail bota](/guide/bot-email#writing-to-new-people) |
| Rozmiar skrzynki bota | Darmowy 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB na adres, wliczając oryginał każdej wiadomości i jej pliki | Powiadomienie przy 90%; gdy skrzynka jest pełna, nowe wiadomości są odrzucane z komunikatem „mailbox full” | Usuń stare wiadomości albo ulepsz plan | [Adres e-mail bota](/guide/bot-email#limits) |
| Przechowywanie wiadomości od nieznajomych | 30 dni | Usuwane automatycznie | Nie (stałe) | [Adres e-mail bota](/guide/bot-email) |
| Oryginał wiadomości (`.eml`) | 30 dni | Usuwane automatycznie; tekst i pliki zostają | Nie (stałe) | [Adres e-mail bota](/guide/bot-email#storage-and-deleting-mail) |

### Limity planów Casama Cloud

| Plan | Boty | Komputery (działające jednocześnie) | Godziny komputera / miesiąc | Dzienny limit modeli i głosu | Osoby | Miejsce w Bibliotece | Serwery Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Darmowy** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Bez limitu | 5 (2) | 100 | $10 | 3 (+ płatne dodatki) | 50 GB | 3 |
| **Max** | Bez limitu | 10 (2) | 300 | $25 | 10 (+ płatne dodatki) | 200 GB | 10 |

Pełne zasady planów, limity okresu próbnego i pułapy częstotliwości wiadomości od botów znajdziesz w [Plany Casama Cloud i kredyty](/guide/usage#casama-cloud-plans-and-credits).

## Powiązane

- [Użycie, budżety i plany](/guide/usage)
- [Głos i rozmowy](/guide/voice)
- [Komputery](/guide/computers)
- [Agenci kodujący](/guide/coding-agents)
- [Rutyny i wyzwalacze](/guide/routines)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Konfiguracja hostowania na własnym serwerze](/self-hosting/configuration)
