# Użycie, budżety i plany

Casama śledzi, ile każdy bot wydaje na modele, komputery w chmurze i inne usługi rozliczane według zużycia. Ta strona pokazuje, dokąd idą pieniądze, jak ograniczyć wydatki bota oraz jak działają plany i kredyty Casama Cloud. Jeśli hostujesz na własnym serwerze, nie ma planów Cloud ani paywalli: płacisz swoim dostawcom bezpośrednio i ustawiasz własne limity.

## Zobacz użycie i koszt

1. Otwórz **Ustawienia**. Wiersz **Użycie** pokazuje wydatki na modele w tym miesiącu.
2. Dotknij **Użycie**.
3. Wybierz okres: **Dziś**, **Ten tydzień**, **Ten miesiąc** lub **Ten rok**.

Liczby są pobierane za każdym razem, gdy otwierasz **Użycie**. Aby pobrać je ponownie przy otwartym ekranie, dotknij przycisku odświeżania u góry albo pociągnij w dół.

W Casama Cloud u góry jest miernik kredytów (zobacz [Kredyty](#credits)). Ekran pokazuje:

| Sekcja | Co pokazuje |
| --- | --- |
| **Wydatki**, **Uruchomienia** | Sumy za okres, w dolarach |
| **Wydatki dziennie** | Wydatki na dzień (na miesiąc po wybraniu **Ten rok**) |
| **Według bota** | Wydatki na bota. **Bez przypisania do bota** obejmuje użycie bez bota. |
| **Według modelu** | Wydatki na model. **Komputery i inne** obejmuje użycie niezwiązane z modelami. |
| **Według źródła** | Wydatki i uruchomienia według tego, skąd pochodziła praca: **Czaty**, **Aplikacje do czatu**, **Rutyny**, **API i inni agenci** lub **Inne** (użycie niezwiązane z uruchomieniem) |
| **Według osoby** | Tylko dla administratorów przestrzeni roboczej: wydatki i uruchomienia według tego, kto zaczął pracę. **Automatyczne** to praca, której nikt nie zaczął bezpośrednio. |
| **Wszystko rozliczane według zużycia** | Każdy rodzaj rozliczany według zużycia, taki jak **Modele AI** (wejście i wyjście razem), **Czas komputera w chmurze**, **Podgląd na żywo** i **Czytanie na głos** |

### Filtruj użycie

Pod okresem chipy zawężają każdą liczbę na ekranie:

- **Wszystkie boty**: jeden bot (pokazywane, gdy przestrzeń robocza ma więcej niż jednego).
- **Wszystkie modele**: jeden model (pokazywane, gdy użyto więcej niż jednego).
- **Wszystkie źródła**: czaty, aplikacje do czatu, rutyny lub API.
- **Wszyscy**: **Tylko ja** albo, dla administratorów, dowolny członek, który zaczął pracę.

Możesz też dotknąć wiersza w **Według bota**, **Według modelu**, **Według źródła** lub **Według osoby**, aby przefiltrować do niego. Filtry się sumują, na przykład rutyny jednego bota na jednym modelu. Dotknij **Wyczyść**, aby znów zobaczyć wszystko. Eksporty i **Zapytaj bota o to** używają przefiltrowanych liczb i mówią, co przefiltrowano.

Aby zachować kopię, dotknij **Eksportuj CSV**. Liczby tokenów i **Eksportuj JSON** są w sekcji **Zaawansowane**.

::: tip
Koszty to szacunki z liczby tokenów i opublikowanych cen. Rachunek twojego dostawcy modelu jest ostateczny.
:::

Z CLI:

```sh
casama usage --period day    # or month (the default)
```

Wypisuje sumę oraz koszt i tokeny każdego bota. Aby uzyskać wynik w postaci czytelnej dla maszyn, wpisz `--json` przed poleceniem: `casama --json usage`.

## Zobacz, ile kosztowała każda odpowiedź

Aby widzieć, ile kosztuje każda odpowiedź w trakcie czatu, włącz **Ustawienia > Pokazuj użycie przy odpowiedziach**. Domyślnie jest wyłączone i zapisywane na każdym urządzeniu.

Po włączeniu mały wiersz pod ostatnią wiadomością każdej odpowiedzi pokazuje na przykład `$0.0420 · 18.2K tokens · 32s`. Gdy bot pracuje, wiersz odlicza w górę. Uwzględnia wszystkie uruchomienia pomocnicze, które bot zaczął dla tej odpowiedzi. Dotknij wiersza, aby zobaczyć:

- co zeszło z twoich kredytów, a co wydały twoje własne klucze lub plan ChatGPT;
- tokeny, jak długo trwała odpowiedź i ile kroków wykonał bot;
- każdą pozycję rozliczaną według zużycia, taką jak wejście i wyjście modelu dla każdego modelu, czas komputera w chmurze i wyszukiwania w sieci.

**Otwórz uruchomienie** z tego arkusza pokazuje pełną oś czasu odpowiedzi. Każdy, kto widzi czat, widzi jego koszty. Te same liczby zwraca `GET /v1/runs/{id}/usage`.

## Zapytaj bota o swoje użycie

1. Na ekranie **Użycie** dotknij **Zapytaj bota o to**.
2. W sekcji **Który bot ma na to spojrzeć?** wybierz bota.

Casama zaczyna nowy czat z tym botem i wysyła podsumowanie okresu. Bot może też sam sprawdzać bieżące liczby: każdy bot ma narzędzie użycia tylko do odczytu, które podaje wydatki przestrzeni roboczej za dzień, tydzień, miesiąc lub rok, według bota, modelu, dnia i rodzaju rozliczanego według zużycia. W każdej chwili możesz zapytać dowolnego bota „ile wydano w tym tygodniu?”.

## Budżety botów

Każdy bot ma dwa limity wydatków:

| Limit | Domyślnie | Co się dzieje po jego osiągnięciu |
| --- | --- | --- |
| Na uruchomienie | $1 | Uruchomienie zatrzymuje się z komunikatem „To uruchomienie osiągnęło swój budżet” |
| Na dzień | $10 | Uruchomienia bota zatrzymują się, a nowe są odrzucane do następnego dnia (północ UTC) |

Ustaw je przy tworzeniu bota przez CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Albo przekaż `budget` (`per_run_usd`, `daily_usd`) przy tworzeniu bota przez [API](/develop/api).

Bot, który zarządza innymi botami, może ustawiać budżety botom, które tworzy lub edytuje, ale nigdy wyższe niż własne. Gdy bot przekazuje pracę podagentowi, podagent dostaje 20% tego, co zostało nadrzędnemu uruchomieniu (co najmniej jednego centa).

### Inne limity każdego uruchomienia

| Limit | Wartość |
| --- | --- |
| Kroki na uruchomienie | Zależnie od planu: Darmowy 40, Plus 60, Pro 100, Max 150; 100 na własnym serwerze (8 dla [wiadomości od bota](/guide/routines#check-ins)) |
| Czas na uruchomienie | 30 minut |
| Powtarzane działania | Zobacz [zabezpieczenie przed pętlą](/guide/autonomy#the-loop-guard) |

Gdy uruchomienie czatu wyczerpie kroki lub czas, bot mówi, co zdążył zrobić i co zostało, a pod jego odpowiedzią pojawia się **Rób dalej**. Dotknij go, aby zacząć nowe uruchomienie, które podejmuje zadanie od tego miejsca.

Projekty mają własny budżet i termin. Zobacz [Projekty](/guide/projects). Wszystkie limity czasu, zabezpieczenia i limity przestrzeni roboczej w jednym miejscu znajdziesz w [Limitach](/guide/limits).

## Limity przestrzeni roboczych

Na serwerze na własnym serwerze właściciel instancji może ograniczyć każdą przestrzeń roboczą w konsoli administratora:

1. Otwórz **Ustawienia → Konsola administratora → Przestrzenie robocze**.
2. Znajdź przestrzeń roboczą i dotknij **Edytuj limity**.
3. Ustaw **Max bots** i **Miesięczny limit wydatków (USD)**. Zostaw pole puste, aby nie było limitu.
4. Dotknij **Zapisz**.

Limit miesięczny liczy wydatki przestrzeni roboczej od początku miesiąca kalendarzowego (UTC). Zobacz [Przestrzenie robocze i zespoły](/guide/workspaces#the-admin-console).

## Gdy uruchomienie osiąga limit

Limity są sprawdzane przy starcie uruchomienia i przed każdym krokiem modelu. Uruchomienie, które osiągnie któryś z nich, kończy się jako nieudane z jasnym komunikatem i stałym kodem (dla rozmów na żywo zobacz [Gdy rozmowa na żywo kończy się z powodu limitu](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Kod | Znaczenie |
| --- | --- |
| `budget_exceeded` | Uruchomienie osiągnęło swój budżet na uruchomienie |
| `daily_budget_exceeded` | Bot osiągnął swój budżet dzienny |
| `quota_exceeded` | Przestrzeń robocza osiągnęła miesięczny limit wydatków |
| `out_of_credits` | Przestrzeń robocza Casama Cloud nie ma już kredytów |
| `cloud_daily_cap` | Przestrzeń robocza Casama Cloud osiągnęła [dzienny limit](#daily-limit) swojego planu. Odnawia się o północy UTC. |
| `computer_hours_exceeded` | Przestrzeń robocza Casama Cloud zużyła godziny komputera na ten miesiąc, więc jej komputer nie może się uruchomić. Czat nadal działa na kredytach. |
| `plan_limit` | Przestrzeń robocza Casama Cloud przekracza limit planu, taki jak liczba komputerów, które mogą działać |
| `max_steps_exceeded` | Uruchomienie zużyło wszystkie swoje kroki |
| `wall_time_exceeded` | Uruchomieniu skończył się czas |
| `stuck_looping` | Bot wciąż zawodził w ten sam sposób i się zatrzymał. **Kontynuuj** podejmuje od miejsca, w którym stanął |
| `no_model_configured` | Bot nie ma modelu. Dodaj klucz modelu i wybierz model w **Profil bota**. |
| `own_provider_required` | Modele Casama nie są teraz dostępne w twoim planie. Dodaj własny klucz modelu w **Ustawienia → Modele** albo ulepsz plan. |
| `own_provider_limit` | Twój własny klucz modelu osiągnął limit szybkości lub limit wydatków u swojego dostawcy. Sprawdź konto u tego dostawcy albo włącz **Jeśli mój dostawca zawiedzie, użyj modeli Casama** przy kluczu. |

## Plany i kredyty Casama Cloud

W Casama Cloud każda przestrzeń robocza ma plan. Otwórz **Ustawienia → Rozliczenia**, aby go zobaczyć.

- **Twój plan** pokazuje plan, jak jest rozliczany (**Rozliczany w sieci**, **Rozliczany przez App Store** lub **Rozliczany przez Google Play**), kiedy się odnawia lub kończy, saldo **Kredytów** i miernik kredytów.
- **Plany** wymieniają, co zawiera każdy plan: liczbę botów, godziny komputera na miesiąc, kredyty na miesiąc i adresy e-mail botów.
- **Kredyty** (tylko plany płatne) wymieniają pakiety kredytów, które możesz kupić.
- **Dodatkowe osoby** (Pro i Max, subskrypcje w sieci) ustawiają, za ile osób płacisz ponad te, które wlicza plan.
- Wiersz użycia pokazuje, ile boty zużyły w tym miesiącu i ile to kosztowało. Każda opłata, wraz z serwerem, z którego pochodzi, jest w sekcji **Zaawansowane**.

Właściciele i administratorzy mogą zmieniać plany i kupować kredyty. Członkowie widzą plan i użycie.

### Plany

| Plan | Cena | Kredyty na miesiąc | Boty | Komputery (działające naraz) | Godziny komputera na miesiąc | Osoby | Miejsce w Bibliotece |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Darmowy** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | $15 miesięcznie lub $150 rocznie | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | $49 miesięcznie lub $490 rocznie | $15 | Bez limitu | 5 (2) | 100 | 3 | 50 GB |
| **Max** | $99 miesięcznie lub $899 rocznie | $30 | Bez limitu | 10 (2) | 300 | 10 | 200 GB |

Każdy plan daje też botom [własne adresy e-mail](/guide/bot-email):

| Plan | Adresy | Poczta dziennie | Poczta do nowych osób dziennie | Skrzynka na adres |
| --- | --- | --- | --- | --- |
| **Darmowy** | 1 | 20 | brak (odpowiedzi do ciebie i osób, które dopuszczasz) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro i Max można też opłacać tygodniowo ($7.99, $19.99 i $39.99). Plan tygodniowy ma te same limity co miesięczny i dostaje ćwierć jego kredytów za każdy opłacony tydzień; nie ma bezpłatnego okresu próbnego, a dodatkowe osoby się w nim nie sprzedają.

Każdy plan ogranicza też, ile jego boty mogą wydać w ciągu dnia na własnym kluczu modeli Casama ($0.25 w Darmowym, $5 w Plus, $10 w Pro i $25 w Max). Większe plany dają też większe komputery: 1 vCPU i 1 GB pamięci w Darmowym i Plus, 2 w Pro i 4 w Max. Plany mogą się zmieniać, więc **Rozliczenia** zawsze pokazują aktualne.

Miejsce w Bibliotece liczy to, co boty w niej trzymają ([Biblioteka](/guide/library)). W [Casama Link](/guide/casama-link) Darmowy i Plus łączą jeden serwer na własnym serwerze, Pro trzy, a Max dziesięć, a podgląd na żywo poza domem jest od Plus wzwyż.

**Działające naraz:** uruchomienie kolejnego komputera usypia komputer, z którego nikt nie korzystał przez 2 minuty. Jeśli wszystkie są w użyciu, start jest odrzucany, dopóki któryś się nie zwolni.

**Okres próbny Pro:** Pro jest darmowe przez 7 dni, raz na osobę, jeśli konto nigdy nie miało subskrypcji. W okresie próbnym przestrzeń robocza dostaje $2 kredytów i 10 godzin komputera; pierwsza płatność uzupełnia miesiąc do $15.

**Raz na osobę** znaczy raz na skrzynkę e-mail: konta na tej samej skrzynce (takie jak `you+work@gmail.com` albo Gmail z kropkami) dzielą $1 miesięcznie z planu Darmowy, okres próbny i nagrody za zaproszenia, a usunięcie konta i ponowna rejestracja nie zaczynają ich od nowa. Kredyty planu Darmowy trafiają do pierwszej darmowej przestrzeni roboczej pierwszego konta tej skrzynki.

Osoba to członek przestrzeni roboczej. Darmowy i Plus mają jedną, właściciela, więc zaproszenie kogokolwiek wymaga Pro lub Max. W sieci Pro i Max mogą dodawać więcej osób po $12 miesięcznie za osobę ($120 rocznie). Jedna osoba może posiadać do pięciu przestrzeni roboczych w Casama Cloud.

### Kredyty

Kredyty to dolary: 1 kredyt = $1. Miernik kredytów u góry **Użycie** i na karcie planu w **Rozliczenia** pokazuje twoje saldo (na przykład **Kredyty: $7.80**), pasek tego, ile kredytów z tego miesiąca zużyto, i mniej więcej ile jeszcze uruchomień to daje przy twoim zwykłym koszcie. Pasek robi się bursztynowy przy 80% i czerwony, gdy nic nie zostaje.

**Historia kredytów** w **Ustawienia → Rozliczenia** pokazuje, skąd wzięło się saldo: ostatnie kredyty dodane lub odjęte inaczej niż przez użycie, takie jak miesięczne kredyty, pakiet kredytów, nagroda za zaproszenie lub bonus powitalny, zwrot albo kredyty, które wygasły. Koszt każdego czatu jest w **Użycie**, nie tutaj.

Kredyty płacą za wszystko, co Casama Cloud uruchamia dla ciebie: modele AI na kluczu Casama, czas komputera w chmurze, podgląd na żywo, rozmowy na żywo, obrazy i wideo, czytanie na głos i dyktowanie oraz aplikacje połączone przez własne konto łącznika Casama. Użycie jest odliczane od salda co minutę. Każde uruchomienie w Casama Cloud wymaga kredytów, bo nawet krótkie może zużyć część z tego.

Kredyty należą do przestrzeni roboczej, a nie do osoby. Większość z nich nie trwa wiecznie:

| Kredyty | Ważne do |
| --- | --- |
| Wliczone kredyty miesiąca | Końca następnego miesiąca |
| Pakiety kredytów kupione w sieci lub w aplikacji na komputer oraz nagrody | 12 miesięcy |
| Pakiety kredytów kupione w App Store lub Google Play | Nigdy nie wygasają |

Kredyty, które wygasają najszybciej, są wydawane jako pierwsze. Tylko twoja najstarsza darmowa przestrzeń robocza dostaje miesięczne kredyty planu Darmowy.

Uruchomienie, które kończy się niepowodzeniem z powodu Casama lub dostawcy modelu, nie kosztuje kredytów na model: jego użycie modelu jest anulowane albo zwracane, jeśli zostało już pobrane. Czas komputera nadal jest naliczany, bo komputer działał. Uruchomienia zatrzymane przez limit, pętlę albo przez ciebie są rozliczane jak zwykle.

Gdy saldo przestrzeni roboczej spada poniżej $1 po niedawnym użyciu, jej właściciele dostają powiadomienie, najwyżej raz w tygodniu.

### Dzienny limit

Każdy plan ma też dzienny limit tego, co Casama Cloud wydaje dla ciebie w ciągu dnia: modele na kluczu Casama, rozmowy na żywo, obrazy, czytanie na głos i aplikacje. Czas komputera się tu nie liczy; ma własne godziny miesięczne.

| Plan | Dzienny limit |
| --- | --- |
| Darmowy | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Limit zatrzymuje uruchomienia samodzielnie, nawet gdy zostają kredyty. Pod miernikiem kredytów **Dzisiejszy limit** pokazuje, ile dziś wydano w stosunku do niego (na przykład **$0.10 z $0.25**) i kiedy się odnawia. Robi się czerwony, gdy limit zostanie osiągnięty. Dzień odnawia się o północy UTC. Aby go przekroczyć, ulepsz plan.

### Paywalle

Gdy przestrzeń robocza wyczerpie coś, co obejmuje jej plan, paywall otwiera się na wierzchu tego, co robisz, z powodem (na przykład „Twój plan pozwala na 3 boty. Ulepsz, aby dodać więcej.”) i płatnymi planami obok siebie. Zamknij go, aby wrócić do poprzedniego miejsca, na przykład do wypełnionego w połowie arkusza **Nowy bot**. Członkowie są proszeni o zwrócenie się do właściciela lub administratora o ulepszenie. Dzieje się tak, gdy:

- Saldo kredytów wynosi zero lub mniej. Nowe uruchomienia są odrzucane, dopóki nie dodasz kredytów lub nie zmienisz planu.
- Przestrzeń robocza zużyła godziny komputera na ten miesiąc, a bot potrzebuje swojego komputera. Zatrzymuje się tylko komputer; czat nadal działa na kredytach. **Użycie** pokazuje godziny pod kredytami.
- Utworzenie kolejnego bota lub komputera albo dodanie kolejnego członka przekroczyłoby limit planu.
- Praca bota osiąga inny limit planu, taki jak dzienny limit modeli Casama.

Płacąca przestrzeń robocza, której kończą się kredyty, dostaje zamiast tego arkusz pakietów kredytów, a pod nim **Zobacz plany**.

W planie Darmowy **Rozliczenia** pokazują też baner **Ulepsz do Pro**, który otwiera paywall.

### Gdzie możesz kupować

| Gdzie używasz aplikacji | Subskrypcje | Pakiety kredytów |
| --- | --- | --- |
| iPhone, iPad i aplikacja z Mac App Store | Zakup w aplikacji. W USA także link do płatności w sieci. | Zakup w aplikacji |
| Android | Google Play | Google Play |
| Sieć, Windows, Linux i aplikacja na Maca z sieci | Płatność w sieci | Płatność w sieci |

Pakiety kredytów mają $10 i $25 kredytów, dla przestrzeni roboczych w planie płatnym. W sieci kosztują tyle, ile wynosi ich wartość. W App Store i Google Play kosztują nieco więcej, bo sklepy zatrzymują część.

Aby zarządzać subskrypcją lub ją anulować, dotknij **Zarządzaj subskrypcją**. Casama automatycznie sprawdza ponownie odnowienia z App Store i Google Play, zanim okres się skończy, więc zwykle nie trzeba przywracać po odnowieniu ani zmianie planu; **Przywróć zakupy** pozostaje dostępne jako ręczne rozwiązanie zapasowe, jeśli aplikację zainstalowano ponownie na telefonie. Anulowanie subskrypcji ze sklepu zachowuje dostęp do końca opłaconego okresu; zwrot go kończy.

**Zakupy testowe** (takie jak TestFlight lub testerzy licencji Play) włączają funkcje planu z limitami testerów ($3 kredytów miesięcznie, $1 dziennie, 1 komputer, 5 godzin komputera) i nie zużywają twojego prawdziwego bezpłatnego okresu próbnego.

### Zmiana planów i kody rabatowe

Jeśli już płacisz w sieci i zmieniasz plan w Casama, przed obciążeniem karty otwiera się arkusz potwierdzenia. Pokazuje, co jest teraz pobierane (z podatkiem), ewentualny kredyt za niewykorzystaną część bieżącego okresu, cenę odnowienia i następną datę rozliczenia, a gdy jest ustawiona blokada aplikacji, prosi o jej odblokowanie. Nic nie jest pobierane, dopóki nie dotkniesz **Potwierdź i zapłać**.

- **Nowi subskrybenci** mogą wpisać kod rabatowy bezpośrednio na stronie płatności w sieci.
- **Obecni subskrybenci, którzy płacą przez internet,** mogą w arkuszu potwierdzenia zmiany planu dotknąć **Masz kod?**, żeby przed potwierdzeniem zobaczyć cenę po rabacie i warunki odnowienia.
- **Gdzie pojawia się pole na kod:** tylko w aplikacji internetowej, w wersjach na komputery pobieranych bezpośrednio i w wersjach na Androida spoza Google Play. Aplikacje z App Store i Google Play nigdy nie pokazują pola na kod rabatowy ani podarunkowy; subskrybenci ze sklepów zmieniają plan i realizują kody ofert w swoim sklepie.

### Zaproś znajomych

W Casama Cloud każdy ma własny kod zaproszenia i link w **Ustawienia → Zaproś znajomych**. Gdy znajomy założy konto z twoim kodem i zakończy pierwszy czat, każde z was dostaje po $2 darmowego użycia w kredytach. Nagrody możesz zdobywać za maksymalnie 20 znajomych. Nagroda pojawia się w sekcji **Zdobyte darmowe użycie** na tym samym ekranie oraz jako wiersz w **Historia kredytów** w **Ustawienia → Rozliczenia**. Dotknij przycisku odświeżania u góry (albo pociągnij w dół), żeby zobaczyć nową nagrodę.

Znajomy, który założył konto bez twojego linku, nadal może w ciągu tygodnia od rejestracji wpisać twój kod w **Masz kod od znajomego?**. Serwery hostowane samodzielnie nie pokazują zaproszeń.

### Bezpłatne plany od Casama

Casama czasem daje przestrzeni roboczej płatny plan za darmo, na określoną liczbę miesięcy: e-mailem albo kodem podarunkowym (`G-XXXXX-XXXXX` lub linkiem casama.ai/g/). W **Ustawienia → Rozliczenia** zobaczysz wtedy **Bezpłatnie od Casama** i datę zakończenia. Plan działa jak płatny, z jego limitami i miesięcznymi kredytami; niczym nie musisz zarządzać ani niczego anulować. Bezpłatny plan trafia do przestrzeni roboczej, którą posiadasz: przy e-mailu do najstarszej, przy kodzie do tej, którą wybierzesz.

- **Zrealizuj kod** w aplikacji internetowej albo w aplikacji na komputer pobranej z casama.ai: **Ustawienia → Rozliczenia → Masz kod podarunkowy?**, albo otwórz link. Aplikacje z App Store i Google Play nie przyjmują kodów, ale po zrealizowaniu plan jest w nich widoczny. Każda osoba może zrealizować tylko jeden kod podarunkowy.
- **W ostatnim tygodniu** dostajesz jedno przypomnienie, w powiadomieniu push i e-mailem, a na ekranie rozliczeń pojawia się przycisk **Zostań przy Pro** (albo z nazwą twojego planu), żeby zacząć płacić przed końcem. Przed tym tygodniem tego samego planu nie da się kupić; inny plan – tak.
- **Gdy się skończy**, przestrzeń robocza wraca na plan Darmowy. Przyznane już kredyty zostają. Kupno dowolnego planu w trakcie bezpłatnego zastępuje go.

## Własny serwer: bez planów Cloud

<ReelStrip :ids="['g6', 'g6b']" />

Na serwerze hostowanym samodzielnie rozliczenia są domyślnie wyłączone, dopóki ich nie włączysz. **Ustawienia → Rozliczenia** jest ukryte, a limity planów Cloud nie obowiązują. To, na co pozwala twój serwer, wynika z jego [licencji](/self-hosting/licenses): licencja osobista obejmuje jednego członka. Budżety botów i ewentualne limity ustawione przez właściciela instancji nadal obowiązują.

## Limity

- Aplikacja nie pozwala jeszcze edytować budżetów botów. Ustaw je przy tworzeniu przez CLI lub API albo poproś bota, który zarządza botami, o ich obniżenie. Zmiana budżetu istniejącego bota nie jest dostępna ani w aplikacji, ani w CLI.
- `casama usage` obsługuje tylko `day` i `month`. Tygodnie i lata sprawdzisz w aplikacji.
- Koszty użycia to szacunki, nie faktury.
- Ceny podajemy wyłącznie w dolarach amerykańskich.

## Powiązane

- [Limity](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomia, zatwierdzenia i reguły działań](/guide/autonomy)
- [Projekty](/guide/projects)
- [Przestrzenie robocze i zespoły](/guide/workspaces)
- [Konfiguracja własnego serwera](/self-hosting/configuration)

## Zapisane odnowienia

Administrator może przyznać twojej przestrzeni roboczej jednorazowe uzupełnienie. Zobacz [Zapisane odnowienia](/guide/saved-resets): jak z niego skorzystać, kiedy wygasa i co może ustawić właściciel instancji.
