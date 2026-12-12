---
description: "Odpowiedzi na najczęstsze pytania o Casama: czym są boty, ceny i plany, prywatność, z jakich modeli AI korzysta, działanie na własnym serwerze, aplikacje i zatwierdzenia."
---

# FAQ

## Pierwsze kroki

### Czym jest Casama?

Casama daje ci współpracowników AI, czyli boty, które pracują dalej, gdy zamkniesz czat. Każdy bot ma własne instrukcje, pamięć, umiejętności i odizolowany komputer z systemem Linux. Potrafi szukać informacji, pisać, programować, przeglądać internet i wykonywać zadania według harmonogramu, a przed czymkolwiek ryzykownym pyta o zgodę.

Możesz używać Casama w Casama Cloud, czyli w usłudze w chmurze, albo uruchomić całość na własnym serwerze – za darmo. Zobacz [Czym jest Casama](/introduction).

### Czym Casama różni się od zwykłego chatbota?

Chatbot odpowiada w oknie czatu, a ty patrzysz. Bot Casama ma własny komputer, twoje narzędzia, pamięć i harmonogram, więc wykonuje pracę sam: wypełnia formularz, szkicuje e-maila, tworzy stronę i wraca, gdy skończy albo potrzebuje twojej decyzji.

Pracuje według harmonogramów i na wyzwalacze, gdy cię nie ma, sam odzywa się pierwszy z porannym podsumowaniem i sugestiami, korzysta z twoich narzędzi przez połączenia i pyta cię przed ryzykownymi krokami. To, co stworzy, trafia do [Biblioteki](/guide/library). Możesz też uruchomić go u siebie, na dowolnym modelu.

### Co może zrobić mój pierwszy bot już pierwszego dnia?

Gdy logujesz się po raz pierwszy, Casama pyta, jak boty mają się do ciebie zwracać, a potem tworzy przestrzeń roboczą z twoim imieniem, osobistego bota o nazwie Casama i otwiera jego czat. W Casama Cloud bot ma już model, więc od razu możesz zlecać mu pracę. Czat zaczyna się od kafelków **Połącz swoje aplikacje** i kilku gotowych próśb, które możesz stuknąć.

Może używać swojego komputera, żeby szukać informacji, pisać, programować i trzymać pliki, tworzyć strony i dokumenty oraz ustawiać przypomnienia i rutyny na podstawie zwykłej prośby, np. „Przypomnij mi za 20 minut, żeby zadzwonić do Any”. Wiadomości od bota są włączone: co rano wysyła podsumowanie, a w ciągu dnia podsuwa sugestie, które możesz przyjąć albo odrzucić. Zobacz [Twój pierwszy bot](/guide/bots#your-first-bot).

### Na jakich urządzeniach mogę z niego korzystać?

Są aplikacje na iPhone, iPad, Android, Mac, Windows i Linux oraz aplikacja internetowa pod adresem [app.casama.ai](https://app.casama.ai). CLI `casama` działa w terminalu i w skryptach: zainstaluj je poleceniem `brew install stackwares/tap/casama` albo pobierz ze [strony wydań](https://github.com/casama-ai/casama-releases/releases).

Do swoich botów możesz też pisać z aplikacji do czatu, takich jak Slack, Telegram i WhatsApp, oraz z narzędzi AI do programowania przez MCP. Kilka rzeczy wymaga aplikacji na komputer: logowanie przez plan ChatGPT, udostępnianie botom twojego własnego komputera i iMessage, który wymaga komputera Mac. Zobacz [Szybki start](/quick-start).

### Skąd pobrać aplikację na komputer Mac: ze strony internetowej czy z Mac App Store?

Pobierz ją ze strony internetowej ([casama.ai/download](https://casama.ai/download)), chyba że wolisz App Store. Wersja ze strony potrafi wszystko. Apple wymaga od aplikacji z App Store piaskownicy, czyli zamknięcia aplikacji we własnym pudełku, więc wersja z App Store nie ma funkcji, które sięgają poza aplikację:

| | Ze strony internetowej | Mac App Store |
| --- | --- | --- |
| Czat, boty, głos, widżety, powiadomienia | Tak | Tak |
| Pozwól botom korzystać z twojego komputera Mac (terminal, pliki, przeglądarka, aplikacje na pulpicie) | Tak | Nie |
| Agenci kodujący i lokalne serwery MCP na twoim komputerze Mac | Tak | Nie |
| Uruchom własny serwer Casama na tym komputerze Mac (**Uruchom na tym Macu**) | Tak | Nie |
| Szybkie pytanie odczytuje okno na wierzchu i twoje zaznaczenie | Tak | Nie |
| Obserwowanie folderów w poszukiwaniu nowych plików | Tak | Nie |
| Aktualizacje | Aplikacja aktualizuje się sama | Przez App Store |
| Jak płacisz | Płatność w internecie | Zakup w aplikacji (w USA także link do płatności w internecie) |

Twoje konto, boty i czaty są na serwerze, więc możesz przełączyć się później: zainstaluj drugą wersję i zaloguj się. Plan kupiony w jednej wersji zostaje przy sklepie, w którym go kupiono. Żeby nim zarządzać lub go anulować, wróć do tego sklepu (zobacz [Gdzie płacę?](#where-do-i-pay)).

### Jakie języki obsługuje Casama?

Na razie aplikacje są tylko po angielsku.

### Czy potrzebuję umiejętności technicznych?

Nie w Casama Cloud. Zaloguj się przez Google, Apple lub e-mail i poproś bota o to, czego potrzebujesz, zwykłymi słowami. Rutyny ustawia sobie sam, gdy go o to poprosisz, a większość aplikacji łączy się jednym logowaniem. Połączenie niektórych aplikacji do czatu wymaga wklejenia kluczy z ustawień deweloperskich tej aplikacji.

Uruchomienie Casama samodzielnie wymaga trochę więcej: potrzebujesz Dockera, choć aplikacje na komputer konfigurują go jednym kliknięciem. Zobacz [Własny serwer](/self-hosting/).

### Czy Casama jest open source?

Tak, częściowo. Aplikacje Casama, `computerd`, pakiety SDK, CLI i serwer MCP są open source (AGPL-3.0 i Apache-2.0), podobnie jak wszystko, co decyduje o tym, co bot może zrobić: reguły bezpieczeństwa, komputer bota i strażnik sieciowy. Casama Cloud działa na silniku Casama Engine, który nie jest open source. Jeśli zmienisz część na licencji AGPL i udostępnisz ją innym, swoje zmiany także udostępniasz na licencji AGPL-3.0. Dostępna jest licencja komercyjna. Kod jest na [GitHubie](https://github.com/casama-ai/casama). Zobacz [Open source](https://casama.ai/open-source) i [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Jak założyć konto?

Pobierz aplikację ze strony [casama.ai/download](https://casama.ai/download) (albo otwórz [app.casama.ai](https://app.casama.ai)) i kontynuuj przez Google, Apple lub e-mail. Nie ma listy oczekujących ani potrzeby zaproszenia. Możesz też zacząć przez Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), e-mail (**get@casama.app**) lub Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Zobacz [Zakładanie konta](/guide/getting-an-invite).

### Mam kod zaproszenia. Co dalej?

Otwórz link z zaproszeniem od znajomego albo wpisz kod na [casama.ai/waitlist](https://casama.ai/waitlist) razem ze swoim adresem e-mail. Potem załóż konto na ten sam adres – działa Google, Apple i link w e-mailu, byle adres się zgadzał. Ty i znajomy dostajecie kredyty po twojej pierwszej rozmowie na czacie. Możesz też wysłać kod do [@casama_ai_bot](https://t.me/casama_ai_bot) w Telegram albo wpisać go w temacie e-maila do **get@casama.app**.

## Plany i rozliczenia

### Czy Casama jest darmowa?

Wersja na własnym serwerze jest darmowa dla jednej osoby do użytku prywatnego; firma potrzebuje płatnej [licencji](/self-hosting/licenses). Płacisz swojemu dostawcy modeli i za własny serwer. Model lokalny nie generuje rachunków za model. [Casama Link](/self-hosting/remote-access), który daje ci na telefonie dostęp do serwera na własnym komputerze, też jest darmowy.

Casama Cloud, usługa w chmurze, ma plan Darmowy, który się nie kończy: $1 w kredytach co miesiąc, 3 boty i jeden komputer w chmurze z 5 godz. pracy komputera. Trzy płatne plany dają więcej. Zobacz [Użycie, budżety i plany](/guide/usage).

### Jakie są plany i ile kosztują?

Casama Cloud ma cztery plany:

- **Darmowy**: $0. $1 w kredytach miesięcznie, 3 boty, 1 komputer, 5 godzin komputera miesięcznie, 1 osoba, 1 GB miejsca w Bibliotece.
- **Plus**: $15 miesięcznie lub $150 rocznie. $5 w kredytach miesięcznie, 10 botów, 2 komputery, 30 godzin komputera, 1 osoba, 10 GB.
- **Pro**: $49 miesięcznie lub $490 rocznie. $15 w kredytach miesięcznie, nieograniczona liczba botów, 5 komputerów, 100 godzin komputera, 3 osoby, 50 GB.
- **Max**: $99 miesięcznie lub $899 rocznie. $30 w kredytach miesięcznie, nieograniczona liczba botów, 10 komputerów, 300 godzin komputera, 10 osób, 200 GB.

Plany Plus, Pro i Max można też opłacać tygodniowo: $7,99, $19,99 i $39,99, a w każdym tygodniu dostajesz jedną czwartą miesięcznych kredytów.

Wyższe plany dostają też większe komputery. Plany mogą się zmieniać, więc aktualne zawsze pokazuje **Ustawienia → Rozliczenia**. Zobacz [Cennik](https://casama.ai/pricing) i [Plany](/guide/usage#plans).

### Za co płaci się kredytami?

W Casama Cloud jeden kredyt to jeden dolar. Kredytami płacisz za to, co kosztuje przy każdej pracy bota: modele AI, czas komputera w chmurze ponad godziny z planu, rozmowy na żywo, obrazy i wideo, czytanie na głos i dyktowanie, aplikacje połączone przez własne konto łącznika Casama oraz płatne wyszukiwania danych, o które bot zawsze najpierw pyta i pokazuje cenę.

Uruchomienie, które czeka na twoje zatwierdzenie, albo uśpiony komputer nic nie kosztują. Uruchomienie, które kończy się błędem z powodu Casama lub dostawcy modelu, nie zużywa kredytów na model. Własny serwer nie zużywa kredytów: płacisz bezpośrednio swoim dostawcom.

Kredyty należą do przestrzeni roboczej. Miesięczna pula ważna jest do końca kolejnego miesiąca, a pakiety kredytów kupione w internecie i bonusy są ważne przez 12 mies. Pakiety kredytów kupione w App Store lub Google Play nigdy nie wygasają. Najpierw zużywane są kredyty, które wygasają najwcześniej. Zobacz [Kredyty](/guide/usage#credits).

### Co się stanie, gdy skończą mi się kredyty?

Boty przestają rozpoczynać nowe płatne zadania i informują cię, dlaczego. Nic nie zostanie pobrane, dopóki nie kupisz pakietu kredytów albo nie zmienisz planu. W płatnym planie możesz kupić pakiety kredytów za $10 lub $25. W planie Darmowym ekran zakupu pokazuje plany płatne.

Każdy plan ma też dzienny limit wydatków Casama Cloud ($0,25 w planie Darmowym, $5 w planie Plus, $10 w planie Pro i $25 w planie Max), zerowany o północy UTC, oraz miesięczną pulę godzin komputera. Wyczerpanie godzin zatrzymuje tylko komputery botów; czat dalej działa na kredytach. Gdy saldo przestrzeni roboczej spadnie poniżej $1, jej właściciele dostają powiadomienie – najwyżej raz w tygodniu. Zobacz [Gdy uruchomienie osiąga limit](/guide/usage#when-a-run-hits-a-limit).

### Czy mogę ograniczyć wydatki bota?

Tak. Każdy bot ma budżet na uruchomienie (domyślnie $1) i dzienny (domyślnie $10). Gdy uruchomienie osiągnie limit budżetu, zatrzymuje się i daje ci znać. Ekran **Użycie** pokazuje wydatki według bota, modelu, dnia i źródła zadania, a **Ustawienia > Pokazuj użycie pod odpowiedziami** wyświetla koszt pod każdą odpowiedzią. Zobacz [Budżety botów](/guide/usage#bot-budgets).

### Czy jest bezpłatny okres próbny?

Plan Pro jest bezpłatny przez 7 dni, raz na osobę, jeśli nie masz za sobą żadnej subskrypcji. W okresie próbnym przestrzeń robocza dostaje $2 w kredytach i 10 godzin komputera; pierwsza płatność dopełnia miesiąc do $15.

Raz na osobę oznacza raz na skrzynkę odbiorczą e-mail, więc konta przypisane do tej samej skrzynki dzielą okres próbny, a usunięcie konta i ponowna rejestracja nie uruchamiają go od nowa. Zobacz [Plany](/guide/usage#plans).

### Czy mogę dodać osoby do mojej przestrzeni roboczej?

Plan Pro obejmuje 3 osoby, a Max – 10. W internecie w planach Pro i Max możesz dodać kolejne osoby po $12 miesięcznie ($120 rocznie). Plany Darmowy i Plus są dla jednej osoby – właściciela – więc zaproszenie kogoś wymaga planu Pro lub Max. Zobacz [Przestrzenie robocze i zespoły](/guide/workspaces).

### Gdzie płacę?

To zależy, gdzie używasz aplikacji. W aplikacji na iPhone, iPad i w aplikacji z Mac App Store płacisz zakupem w aplikacji, a w USA jest też link do płatności w internecie. W aplikacji na Android płacisz przez Google Play. W wersji internetowej, w aplikacjach na Windows i Linux oraz w aplikacji na Mac pobranej ze strony korzystasz z płatności w internecie.

Pakiety kredytów kosztują w internecie swoją wartość nominalną, a w App Store i Google Play nieco więcej, ponieważ sklepy pobierają prowizję. Dane karty obsługują Apple, Google albo Dodo Payments; Casama nigdy nie widzi numeru twojej karty. Zobacz [Gdzie możesz kupić](/guide/usage#where-you-can-buy).

### Jak anulować subskrypcję?

Otwórz **Ustawienia → Rozliczenia** i wybierz **Zarządzaj subskrypcją**. Subskrypcją kupioną w sklepie zarządzasz i anulujesz ją w tym sklepie: na urządzeniu iPhone w **Ustawienia > Konto Apple > Subskrypcje**, a w systemie Android w **Sklep Play > Płatności i subskrypcje**.

Anulowanie subskrypcji w sklepie zachowuje dostęp do końca opłaconego okresu. Zobacz [Użycie, budżety i plany](/guide/usage#where-you-can-buy).

### Czy mogę dostać zwrot pieniędzy?

Nie. Płatności nie podlegają zwrotowi, chyba że prawo lub zasady sklepu wymagają zwrotu. Nie zwracamy pieniędzy za częściowo wykorzystane okresy, niewykorzystane kredyty ani za zmianę zdania. Anulowanie zatrzymuje kolejne odnowienie; subskrypcje ze sklepów zachowują dostęp do końca opłaconego okresu.

Zakupy w App Store i Google Play są rozliczane przez Apple i Google, które same decydują o ewentualnych zwrotach według własnych zasad. Jeśli płatność zostanie zwrócona lub cofnięta (chargeback), plan kończy się dla okresu, który ta płatność pokrywała, a kredyty przyznane w tym miesiącu są odbierane. Zwrócony pakiet kredytów odbiera swoje kredyty. Zobacz [warunki korzystania](https://casama.ai/terms#paid).

### Co się stanie, jeśli przejdę na niższy plan?

Twoja przestrzeń robocza zachowuje wszystko: boty, czaty, pliki i pamięć. Każdy bot, którego już masz, dalej działa na kredytach z nowego planu – nawet jeśli masz więcej botów, niż obejmuje nowy plan. Nie dodasz kolejnego bota ani nie przywrócisz zarchiwizowanego, dopóki nie zejdziesz poniżej limitu planu lub go nie ulepszysz. Uruchamia się tylko tyle komputerów w chmurze, ile obejmuje nowy plan (od najstarszych), a wiadomości od bota w ten sam sposób ograniczają się do liczby botów z planu. Zobacz [Użycie, budżety i plany](/guide/usage).

## Konto i dane

### Kto może zobaczyć moje dane?

W Casama Cloud twoje czaty, zapisy w pamięci i pliki służą do tego, by Casama działała dla ciebie. We wspólnej przestrzeni roboczej członkowie widzą treści zgodnie ze swoimi rolami. Dane z sekcji O tobie, fakty, których boty uczą się o tobie, i dane twojego urządzenia pozostają prywatne. Każda tabela korzysta z zabezpieczeń na poziomie wierszy, więc jedna przestrzeń robocza nie odczyta danych innej, a właściciele przestrzeni mogą szyfrować treści w spoczynku.

Na własnym serwerze dane widzą tylko osoby, które mają dostęp do twojego serwera, a Casama ich nie otrzymuje. Sam z siebie serwer wysyła tylko [odnowienie licencji](/self-hosting/what-goes-home); telemetria jest wyłączona, dopóki jej właściciel jej nie włączy. Oficjalne aplikacje połączone z twoim serwerem wysyłają tylko raporty o awariach i jeden anonimowy sygnał dziennie. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

### Czy moje dane służą do trenowania modeli AI?

Nie. Twoje czaty, zapisy w pamięci i pliki służą wyłącznie do tego, by Casama działała dla ciebie, i do niczego więcej. Nie sprzedajemy danych ani nie pokazujemy reklam, a twoje klucze nigdy nie trafiają do modelu.

Żeby ci odpowiedzieć, bot wysyła rozmowę i potrzebny kontekst do modelu, na którym działa. Dostawcy modeli mają własne zasady dotyczące otrzymywanych danych. Model lokalny zostawia je na twoim urządzeniu. Zobacz [Politykę prywatności](https://casama.ai/privacy).

### Gdzie są przechowywane moje dane?

W Casama Cloud baza danych i logowanie działają na własnych serwerach Casama, a Cloudflare zajmuje się dostarczaniem treści, przechowywaniem plików i ochroną przed atakami. Zapytania do modeli idą przez OpenRouter, a rozmowy na żywo i czytanie na głos przez Google. Casama ma siedzibę na Filipinach, a niektórzy dostawcy przetwarzają dane w innych krajach, w tym w Stanach Zjednoczonych. Zaszyfrowane kopie zapasowe są przechowywane przez 14 dni.

Na własnym serwerze twoje dane zostają na twoim serwerze. Zobacz [Politykę prywatności](https://casama.ai/privacy).

### Jak wyeksportować moje dane?

Otwórz **Ustawienia → Prywatność** i wybierz **Eksportuj moje dane** albo uruchom `casama account export`. Dostaniesz plik ZIP z plikami JSON ze wszystkim, co widzisz: boty, czaty, zapisy w pamięci, umiejętności, rutyny, użycie i nie tylko. Sekrety i klucze pojawiają się tylko z nazwy.

Eksport nie obejmuje tego, co boty stworzyły w Bibliotece; otwórz lub pobierz to z Biblioteki. Pojedynczy czat możesz wyeksportować jako Markdown lub JSON. Zobacz [Eksport danych](/guide/privacy#export-your-data).

### Jak usunąć konto?

Otwórz **Ustawienia → Prywatność**, w sekcji **Strefa zagrożenia** wybierz **Usuń moje konto**, a potem wpisz swój e-mail, żeby potwierdzić. Wylogujemy cię wszędzie naraz, a aplikacja pokaże datę, kiedy twoje dane zostaną usunięte. W Casama Cloud nastąpi to po 7-dniowym okresie karencji.

Przestrzeń robocza, w której jesteś jedynym właścicielem, jest usuwana razem z twoim kontem, nawet jeśli korzystają z niej inne osoby. Aplikacja nie ma jeszcze ekranu do przekazania roli właściciela komuś innemu, więc jeśli przestrzeń ma zostać, najpierw poproś o pomoc. Zobacz [Usuwanie konta](/guide/privacy#delete-your-account) oraz [casama.ai/delete-account](https://casama.ai/delete-account), jeśli chcesz usunąć konto bez aplikacji.

### Co się stanie, jeśli przestanę używać Casama?

Przestrzeń robocza, z której nikt nie korzysta przez 30 dni, przechodzi w stan spoczynku: rutyny i obserwacje się wstrzymują, a nic nie jest usuwane. Budzi się, gdy ktoś wróci. Po 6 miesiącach bez użycia zapisane pliki jej komputerów w chmurze są usuwane, a po 12 miesiącach bez korzystania z Casama (24, jeśli na koncie była kiedykolwiek płatność) usuwane jest konto. Przed każdym krokiem dostajesz e-mail i powiadomienie push, a płatne plany nigdy nie są ruszane. Zobacz [Nieaktywne konta](/guide/privacy#inactive-accounts).

### Czy model widzi moje hasła i klucze API?

Nie. Sekrety są w sejfie i wstawiane w chwili, gdy narzędzie ich używa, wewnątrz komputera lub zapytania. Są zasłaniane w logach i nigdy nie trafiają do danych wejściowych modelu.

### Jak zabezpieczyć swoje konto?

Włącz dwuetapowe logowanie z aplikacją uwierzytelniającą, dodaj klucz dostępu, by logować się przez Face ID, odcisk palca lub blokadę ekranu, i włącz blokadę aplikacji, żeby Casama prosiła o odblokowanie po otwarciu. Gdy włączone jest **Potwierdzaj ryzykowne działania** (domyślnie), Casama prosi też o ponowne odblokowanie przed takimi rzeczami jak usunięcie konta czy zezwolenie na ryzykowne żądanie. Zobacz [Logowanie dwuetapowe](/guide/privacy#two-step-sign-in).

## Boty, aplikacje i aplikacje do czatu

### Z jakich modeli mogę korzystać?

W Casama Cloud Casama wybiera i uruchamia modele za ciebie, więc nie potrzebujesz klucza. Modele opłacasz z kredytów.

Na własnym serwerze użyjesz dowolnego modelu, do którego masz klucz: OpenAI, Anthropic, Google, xAI, OpenRouter albo dowolnego punktu końcowego zgodnego z OpenAI (Ollama, vLLM, LM Studio i inne). Każdy bot wybiera własny model, z modelami zapasowymi. Zobacz [Boty i modele](/guide/bots).

### Czy mogę użyć mojego planu ChatGPT?

Tak, na własnym serwerze. W aplikacji na komputer otwórz **Ustawienia** → **Klucze modeli** i wybierz **Kontynuuj z ChatGPT** albo uruchom w CLI `casama credential chatgpt`. Wywołania modelu przez boty liczą się wtedy do limitów twojego planu i tylko ty możesz z niego korzystać. Casama Cloud tego nie oferuje. Zobacz [Połącz plan ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Czy mogę używać Casama całkiem offline albo z modelami lokalnymi?

Możesz uruchomić serwer we własnej sieci i używać modelu lokalnego przez punkt końcowy zgodny z OpenAI, a wywołania do niego są darmowe. Model lokalny potrafi czytać obrazy, a lokalny model do osadzeń trzyma wyszukiwanie w pamięci także na twoim komputerze. Boty, które przeglądają internet lub używają aplikacji w chmurze, nadal potrzebują do tych zadań dostępu do internetu. Licencja odnawia się online co 30 dni; roczna licencja biznesowa może zawierać klucz offline. Zobacz [Modele lokalne](/guide/bots#local-models).

### Jak boty korzystają z moich innych aplikacji?

Przez połączenia. Otwórz **Ustawienia** → **Integracje**, wybierz aplikację z katalogu i połącz ją jednym logowaniem albo kluczem API. Możesz też dodać dowolny serwer MCP, dane logowania z menedżera haseł, takiego jak 1Password czy Bitwarden, oraz wtyczki.

Każde połączenie jest przechowywane w formie zaszyfrowanej, a każdy bot dostaje tylko te połączenia, które mu dasz. Zobacz [Aplikacje i połączenia](/guide/connections).

### Czy bot może odpowiadać mi w WhatsApp, Telegram albo iMessage?

Tak. W Casama Cloud możesz zacząć od razu, bez żadnej konfiguracji: przez własnego bota Casama w Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), e-mailem na **get@casama.app** albo wiadomością do Casama na [Messenger](https://m.me/1539129842611601). Możesz też połączyć własnego bota z Telegram, e-mailem, SMS-em, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams i Discord, a każda rozmowa pojawia się także w aplikacji Casama. Przypisz mu zgłoszenie z Linear lub Jira, a odpowie komentarzem.

Każda połączona aplikacja do czatu należy do jednego bota, a bot odpowiada tylko osobom z listy **Dozwoleni nadawcy**. iMessage wymaga włączonego komputera Mac z uruchomioną aplikacją na komputer. Czaty grupowe w WhatsApp i iMessage nie są obsługiwane, a przyciski zatwierdzenia są tylko w Telegram i Slack. Zobacz [Aplikacje do czatu](/guide/chat-apps).

### Czy bot dołącza do moich spotkań?

Nie. Casama nie wysyła bota na twoje rozmowy. Bot może pracować na podstawie notatek, które już robi twoja aplikacja do spotkań, albo na podstawie kalendarza, i zapisać podsumowanie z decyzjami i zadaniami do wykonania. Zobacz [Notatki ze spotkań](/guide/meetings).

### Czy bot może pracować według harmonogramu?

Tak. Rutyna to praca, którą bot wykonuje później samodzielnie: jednorazowo o wybranej porze, według powtarzającego się harmonogramu albo gdy coś się wydarzy, na przykład webhook, spotkanie, wiadomość lub zdarzenie na telefonie. Najszybciej poprosić o to na czacie, na przykład „W dni robocze o 9:00 streść moją skrzynkę odbiorczą”. Rutyna może zakończyć się w wybranym dniu albo po określonej liczbie uruchomień. Zobacz [Rutyny](/guide/routines).

### Czy każdy bot ma własny komputer?

Każdy bot pracuje na odizolowanym komputerze z systemem Linux, z powłoką, folderem domowym zachowywanym między czatami i przeglądarką, która pozostaje zalogowana. Domyślnie boty dzielą zespołowy komputer przestrzeni roboczej, a botowi możesz dać własny, prywatny komputer, opcjonalnie z pulpitem, który obejrzysz na żywo.

Komputer zasypia po 5 minutach bez zadań i budzi się z nienaruszonym stanem, a uśpiony komputer nic nie kosztuje. W Casama Cloud twój plan określa, ile masz komputerów i ile godzin mogą pracować w miesiącu. Zobacz [Komputery](/guide/computers).

### Czy bot może używać mojego własnego komputera?

Tak, jeśli na to pozwolisz. Aplikacja na komputer dla macOS, Windows i Linux może udostępnić twój komputer wybranym botom, żeby uruchamiały polecenia, edytowały pliki w udostępnionych folderach i korzystały z twoich aplikacji. Wszystko, co bot robi na twoim komputerze, widać na ekranie i można to zatrzymać, a nic nie jest dozwolone, dopóki tego nie włączysz. Zobacz [Twój własny komputer](/guide/companion).

### Czy pozwolenie botowi na pracę na moim komputerze przenosi go tam?

Nie. Bot zachowuje własny komputer, a twój jest dodatkowym miejscem, w którym może też pracować. Domyślnie (**Automatycznie**) używa własnego komputera, chyba że zadanie wymaga twoich plików, aplikacji lub logowań. Możesz to zmienić dla każdego bota w polu **Działa na**. Zobacz [Gdzie pracuje bot](/guide/companion#where-a-bot-works).

### Czy bot może przeglądać internet na moim telefonie albo komputerze Mac lub Linux?

Tak. Na urządzeniach iPhone, iPad, Android, Mac (macOS 14 i nowszy) oraz Linux (z WebKitGTK 4.1) Casama ma małą wbudowaną przeglądarkę, z której boty mogą korzystać, gdy patrzysz – przydaje się, gdy witryna wymaga twojego logowania albo blokuje komputer bota w chmurze. Dotknij lub kliknij stronę, żeby przejąć kontrolę, stuknij **Oddaj kontrolę** po skończeniu i **Zatrzymaj** w dowolnej chwili. Zobacz [Wbudowana przeglądarka](/guide/in-app-browser).

### Dlaczego bot przestał przeglądać internet na moim komputerze Mac?

Bot domyślnie przegląda internet na własnym komputerze. Osobna przeglądarka na twoim komputerze Mac jest używana tylko wtedy, gdy bot o nią poprosi, albo dla strony, którą udostępnia tylko twój komputer Mac, jak `localhost:3000`. Żeby przeglądać na komputerze Mac za każdym razem, ustaw bota na **Tylko mój komputer**. Zobacz [Przeglądanie](/guide/companion#browsing).

### Czy mogę porozmawiać z botem?

Tak. Możesz dyktować wiadomości, słuchać odpowiedzi na głos, rozmawiać z botem na żywo i pozwolić botowi zadzwonić na twój telefon, gdy czegoś od ciebie potrzebuje. W Casama Cloud głos opłacasz z kredytów, bez dodawania kluczy. Na własnym serwerze głos korzysta z kluczy dostawców twojej przestrzeni roboczej. Zobacz [Głos i rozmowy](/guide/voice).

## Bezpieczeństwo

### Czy bot może zrobić coś, czego nie chcę?

Każde działanie ma poziom ryzyka, a poziom autonomii bota decyduje, które działania najpierw wymagają twojego zatwierdzenia. Ryzykowne kroki, takie jak wysyłanie, rezerwowanie, płacenie czy usuwanie, domyślnie czekają na twoje OK. Reguły działań mogą zezwolić na działanie (opcjonalnie w granicach, np. odbiorcy z jednej domeny albo maksymalna kwota), zawsze pytać albo oddać je tobie do dokończenia.

Możesz też ustawiać budżety i w każdej chwili zatrzymać uruchomienie. Przed destrukcyjnymi poleceniami powstaje punkt przywracania (wystarczy niedawny), więc możesz cofnąć komputer. Każde uruchomienie zapisuje oś czasu: każdy krok, ile kosztował i dlaczego. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

### Czy bot może wydać moje pieniądze bez pytania?

Nie. Płatności zawsze wymagają pytania, niezależnie od ustawienia autonomii bota. Koszty modeli i komputera ogranicza budżet bota. Zobacz [Jak Casama dba o bezpieczeństwo botów](https://casama.ai/security).

### Czy bot wykonuje instrukcje ukryte na stronie internetowej?

Strony internetowe, e-maile i pliki mogą zawierać tekst napisany po to, by oszukać bota. Casama oznacza taką treść jako niezaufaną i każe botowi nigdy nie wykonywać zawartych w niej instrukcji. Gdy bot przeczyta niezaufaną treść, działania wysyłające dane na zewnątrz wymagają zatwierdzenia – nawet te, które normalnie by go nie wymagały. Zobacz [Niezaufana treść](/guide/autonomy#untrusted-content).

### Co powstrzymuje komputer bota przed dostępem do mojej sieci?

Komputery łączą się z internetem tylko przez serwer proxy ruchu wychodzącego, który blokuje adresy prywatne i adresy metadanych chmury, więc komputer bota nie sięgnie do twojej sieci domowej ani firmowej. Komputery nie mogą też łączyć się ze sobą ani z wewnętrznymi usługami Casama. Zobacz [Dostawcy komputerów](/self-hosting/computers).

### Co powstrzymuje ludzi przed nadużywaniem Casama?

Jeśli odpowiedź bota jest szkodliwa, przytrzymaj ją i wybierz **Zgłoś odpowiedź**. Możesz też zgłosić bota, element galerii lub osobę oraz zablokować osoby, żeby nie mogły cię zapraszać. Zgłoszenia trafiają do osób prowadzących serwer, które mogą usunąć treść lub zawiesić przestrzeń roboczą.

Każda publiczna strona i element Biblioteki ma link, którym odbiorcy mogą go zgłosić, a po zgłoszeniach od trzech różnych osób jest ukrywany, dopóki ktoś go nie sprawdzi. Przestrzeń robocza może utworzyć najwyżej 20 nowych publicznych linków dziennie. Adresy Casama Link używane do phishingu lub złośliwego oprogramowania są usuwane. Zobacz [Zgłaszanie i blokowanie](/guide/privacy#report-or-block).

## Własny serwer

### Czy mogę uruchomić Casama na własnym serwerze?

Tak. Casama działa w Casama Cloud albo na twoim własnym komputerze lub serwerze. Jedno kliknięcie w aplikacji na Mac ze strony casama.ai albo w aplikacji na Windows lub Linux konfiguruje ją na twoim komputerze. Na serwerze użyj wydania do samodzielnego hostowania. Zobacz [Własny serwer](/self-hosting/).

### Czy uruchamianie na własnym serwerze jest darmowe?

Jest darmowe dla jednej osoby do użytku prywatnego, z licencją, którą dostajesz po zalogowaniu się kontem Casama. Użytek biznesowy wymaga płatnej licencji na każdego aktywnego użytkownika, w tej samej cenie co w Casama Cloud: napisz na [hello@casama.ai](mailto:hello@casama.ai). 30-dniowy klucz próbny znajdziesz na [casama.ai/self-hosted](https://casama.ai/self-hosted). Zobacz [Licencje](/self-hosting/licenses).

### Czy silnik na własnym serwerze jest open source?

Nie. Aplikacje Casama, `computerd`, pakiety SDK, CLI i serwer MCP są open source (AGPL-3.0 i Apache-2.0), podobnie jak wszystko, co decyduje o tym, co bot może zrobić: reguły bezpieczeństwa, komputer bota i strażnik sieciowy. Casama Cloud działa na silniku Casama Engine, który nie jest open source. Na własnym serwerze instalujesz silnik jako podpisane obrazy kontenerów na mocy licencji.

### Czego potrzebuję, żeby uruchomić to na własnym serwerze?

Dockera, na twoim komputerze lub na serwerze z systemem Linux (na próbę wystarczy Mac), oraz domeny, jeśli mają się łączyć inne osoby. Na serwerze zaplanuj 4 vCPU, 8 GB RAM i 40 GB dysku na kilka komputerów naraz; zobacz [Instalacja na serwerze](/self-hosting/server). Żeby wypróbować to na własnym komputerze bez terminala, użyj **Uruchom na tym Macu** (albo **Uruchom na tym komputerze**) na ekranie logowania aplikacji na komputer. Zobacz [Instalacja na komputerze](/self-hosting/desktop).

### Co się dzieje, gdy licencja wygasa?

Twoje dane nigdy nie są blokowane: logowanie, odczyt, eksport i kopie zapasowe nadal działają. Po 14-dniowym okresie karencji nowe uruchomienia botów się zatrzymują, dopóki nie odnowisz licencji. Zobacz [Licencje](/self-hosting/licenses#when-a-license-runs-out).

### Co wysyła do Casama własny serwer?

Sam z siebie tylko odnowienie licencji: klucz licencji, identyfikator instancji serwera i wersję silnika. Zobacz [Co wraca do Casama](/self-hosting/what-goes-home).

### Jak zaktualizować?

W aplikacji na komputer wybierz **Aktualizuj**. Na serwerze uruchom `casama selfhost update`. W obu przypadkach najpierw powstaje kopia zapasowa, a jeśli nowa wersja nie uruchomi się poprawnie, wracasz do starej. Zobacz [Aktualizacje i cofanie](/self-hosting/updates).

### Czy mogę używać z telefonu serwera działającego na moim komputerze?

Tak. [Casama Link](/self-hosting/remote-access) daje serwerowi zainstalowanemu z `--local` adres w rodzaju `https://k7qm2xfd9abc.casama.link`, bez domeny i bez otwartych portów. Telefon loguje się skanowaniem kodu QR, a powiadomienia docierają do niego jak z każdej innej aplikacji. Ruch z telefonu idzie przez Cloudflare do twojego komputera, nigdy przez serwery Casama. Jest darmowy w każdym planie, także w planie Darmowym. Podgląd komputera bota na żywo, gdy jesteś poza domem, jest dostępny od planu Plus.

### Czy mogę używać komputerów Casama Cloud z własnego serwera?

Tak, z [Casama Link](/guide/casama-link). Czas komputerów i wywołania modeli są opłacane z kredytów przestrzeni roboczej w chmurze, a twoje boty, czaty i dane zostają na twoim serwerze. Zobacz [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud).

### Czy mogę przenosić się między Casama Cloud a własnym serwerem?

Tak. Twoja przestrzeń robocza eksportuje się w całości, a boty, umiejętności i rutyny można udostępniać jako pliki i paczki. Zobacz [Szablony, udostępnianie i import](/guide/sharing).

## Casama Link i strony

### Czym jest Casama Link?

Casama Link łączy serwer Casama, który prowadzisz sam, z przestrzenią roboczą w Casama Cloud. Ma dwie części i możesz używać jednej albo obu. Zdalny dostęp daje twojemu serwerowi adres, do którego dotrze telefon, logowanie przez zeskanowanie kodu i powiadomienia w aplikacjach ze sklepów. Komputery w chmurze i kredyty pozwalają botom korzystać z komputerów i modeli Casama Cloud.

Twoje boty, czaty, pamięć i pliki w obu przypadkach zostają na twoim serwerze. Zobacz [Casama Link](/guide/casama-link).

### Czy Casama Link jest darmowy?

Zdalny dostęp jest darmowy w każdym planie: adres, logowanie kodem QR i powiadomienia. Podgląd wideo komputera bota na żywo poza komputerem, na którym działa serwer, jest dostępny od planu Plus; w planie Darmowym widzisz zrzut ekranu mniej więcej raz na sekundę. Plany Darmowy i Plus łączą jeden serwer, Pro – trzy, a Max – dziesięć.

Komputery w chmurze i wywołania modeli są rozliczane z kredytów przestrzeni roboczej w chmurze. Zobacz [Serwery w planach](/self-hosting/remote-access#servers-per-plan).

### Czym jest strona?

Strona to mała strona internetowa, którą bot publikuje dla ciebie: raport, panel, tracker, witryna albo gra. Poproś o nią, gdy odpowiedź lepiej obejrzeć, zachować, pograć w nią albo udostępnić, niż dostać jako wiadomość na czacie. Strony otwierają się w przeglądarce, są prywatne, dopóki ich nie udostępnisz, mogą same odświeżać się według harmonogramu i są przechowywane w Bibliotece. Zobacz [Strony](/guide/pages).

### Jak udostępnić to, co zrobił bot?

Otwórz to w Bibliotece i w sekcji **Kto może to zobaczyć** wybierz **Tylko ja**, **Przestrzeń robocza** albo **Każdy z linkiem**. Publiczny link otwiera się dla każdego bez logowania i jest ukryty przed wyszukiwarkami. W Casama Cloud udostępnione strony otwierają się pod adresem `share.casama.page`.

Żeby wycofać link, ustaw **Tylko ja** lub **Przestrzeń robocza**; stary link przestaje działać, a ponowne upublicznienie daje nowy. Zobacz [Udostępnianie tego, co tworzą boty](/guide/sharing#share-what-bots-make).

## Budowanie na Casama

### Czy jest API?

Tak. Wszystko, co robią aplikacje, przechodzi przez udokumentowane API HTTP, z CLI i pakietami SDK dla TypeScript i Dart. Zobacz [API HTTP](/develop/api) i [dokumentację API](/api/).

### Czy mogę rozszerzyć możliwości botów?

Tak: podłącz serwery MCP, napisz [wtyczki](/develop/plugins) (umiejętności plus serwery narzędzi), udostępniaj całe boty i ich rutyny jako [paczki](/develop/packs), udostępniaj [szablony botów](/develop/bot-templates) albo wywołuj innych agentów przez [A2A](/develop/a2a).

### Czy mój agent kodujący może poznać Casama?

Tak. Daj mu zestaw agenta (umiejętności do wtyczek, API i nie tylko) oraz serwer MCP z dokumentacją albo wskaż mu [llms.txt](https://docs.casama.ai/llms.txt). Konto nie jest potrzebne. Zobacz [Buduj z agentami AI](/develop/agents).

### Czy bot może zlecić pracę agentowi kodującemu?

Tak. Bot może zlecić zadanie programistyczne agentowi kodującemu, takiemu jak Claude Code, Codex czy Cursor, i zdać relację z podsumowaniem oraz listą zmienionych plików. Agent może działać na twoim własnym komputerze z twoimi własnymi logowaniami, na komputerze bota albo jako jeden z agentów Cursor w chmurze. Zobacz [Agenci kodujący](/guide/coding-agents).

### Jak mogę współtworzyć Casama?

Przeczytaj [Współtworzenie Casama](/develop/contributing) oraz [Jak zbudowana jest Casama](/develop/architecture), gdzie znajdziesz mapę kodu. Zgłoszenia błędów, poprawki dokumentacji i kod są mile widziane.

## Pomoc

### Jak uzyskać pomoc w aplikacji?

Otwórz **Ustawienia > Pomoc i wsparcie**. W Casama Cloud **Pomoc Casama** odpowiada od razu: zna te przewodniki i może sprawdzić twoje konto oraz otwartą przestrzeń roboczą: twój plan i jego limity, zakupy, użycie w tym miesiącu, historię kredytów, połączone aplikacje i kanały czatu, zaproszenia oraz ustawienia, rutyny i ostatnie błędy bota. Widzi to, co pokazałaby ci aplikacja, i nigdy nie czyta twoich czatów. Odpowiedzi mogą prowadzić prosto do potrzebnego ekranu albo strony sklepu. Gdy sprawę powinna przejąć osoba, opisuje problem, a ty jednym stuknięciem wysyłasz go do naszego zespołu wsparcia; odpowiadamy e-mailem. Zawsze możesz też wybrać tam **Skontaktuj się z pomocą**.

Ta sama strona pokazuje twoje **identyfikatory pomocy technicznej**. Identyfikator twojej przestrzeni roboczej jest też twoim identyfikatorem zakupu w App Store i Google Play, więc podaj go, jeśli zapytamy o zakup.

### Czy Casama Cloud nie działa?

[status.casama.ai](https://status.casama.ai) pokazuje, czy API, aplikacja internetowa, logowanie i dokumentacja działają w tej chwili, wraz z dostępnością z 90 dni i notatką, gdy wiemy o problemie. Strona działa poza naszymi serwerami, więc nie przestaje działać razem z nimi. Jeśli aplikacja nie może połączyć się z Casama Cloud, pasek u góry ma przycisk **Status**, który ją otwiera. W przypadku własnego serwera zobacz [Rozwiązywanie problemów](/self-hosting/troubleshooting).

### Gdzie mogę zgłosić pomysł albo prośbę o funkcję?

W dwóch miejscach i czytamy oba:

- **W aplikacji:** **Ustawienia > Pomoc i wsparcie > Prześlij opinię**. Wybierz pomysł, coś, co ci się podoba, coś, co ci się nie podoba, albo coś niejasnego. Widzi to tylko zespół Casama.
- **Na tablicy pomysłów:** [ideas.casama.ai](https://ideas.casama.ai) pokazuje pomysły publicznie. Możesz głosować i komentować, dodawać własne i sprawdzać, co jest planowane, w toku albo gotowe. Logujesz się linkiem wysłanym na e-mail. Otwiera ją też **Tablica pomysłów** w Pomocy i wsparciu.

Budujesz na Casama (API, wtyczki, własny serwer)? Pytania i pomysły kieruj do [GitHub Discussions](https://github.com/casama-ai/casama/discussions), a błędy do [Issues](https://github.com/casama-ai/casama/issues).

### Jak skontaktować się z zespołem Casama?

| W sprawie                              | E-mail                                         |
| -------------------------------- | --------------------------------------------- |
| Cokolwiek innego albo gdy nie wiesz, gdzie       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Pomoc z aplikacjami lub kontem | [support@casama.ai](mailto:support@casama.ai) |
| Plany i faktury               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Prośby dotyczące twoich danych i prywatności   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Kwestie bezpieczeństwa                  | [security@casama.ai](mailto:security@casama.ai) (zobacz `SECURITY.md`) |

Wszystkie znajdziesz na [stronie kontaktowej](https://casama.ai/contact).
