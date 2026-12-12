# Boty i modele

Bot to współpracownik AI z własnymi instrukcjami, modelem, pamięcią, umiejętnościami, rutynami i komputerem. Utwórz osobnego bota do każdego rodzaju zadań, na przykład asystenta skrzynki, badacza lub programistę, i daj każdemu model i limity pasujące do pracy.

<ReelStrip :ids="['g6', 'g6b']" />

## Co ma bot

| Część | Czym jest |
| --- | --- |
| Nazwa i obrazek | Własny obrazek, chmurkowa maskotka lub inicjały, pokazywane na pasku bocznym, przy każdej odpowiedzi, w rozmowach, widżetach i na zegarku. |
| Instrukcje | Stałe instrukcje (jego prompt systemowy): rola, sposób pracy, styl i ograniczenia. |
| Model | Klucz modelu z twojej przestrzeni roboczej plus identyfikator modelu. Bot może też mieć modele zapasowe i tańszy model do wewnętrznych kroków. W Casama Cloud model wybiera Casama i nie potrzebujesz klucza. |
| Autonomia | Jak często pyta przed działaniem. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy). |
| Budżet | Limit kosztów na uruchomienie i na dzień. Zobacz [Budżety i limity uruchomień](#budgets-and-run-limits). |
| Komputer | Gdzie wykonuje polecenia, przegląda internet i trzyma pliki. Zobacz [Komputery](/guide/computers). |
| Pamięć, umiejętności, rutyny | Co pamięta, jakie instrukcje może wczytać i praca, którą później wykonuje sam. |

## Utwórz bota

W Casama Cloud boty działają na własnych modelach Casama, więc nie trzeba niczego wcześniej konfigurować. Na własnym serwerze potrzebujesz klucza modelu; jeśli twoja przestrzeń robocza go nie ma, arkusz **Nowy bot** pokazuje formularz dodawania klucza na miejscu.

1. Na pasku bocznym wybierz **Dodaj** (przycisk **+**), a potem **Nowy bot**.
2. W sekcji **Osobowość** stuknij jedną z szybkich propozycji albo **Przeglądaj wszystkie**, żeby zobaczyć każdą osobowość (zobacz [Osobowości i boty startowe](#personas-and-starter-bots)). Zostaw **Pusty**, żeby zacząć od zera. Karta pod propozycjami pokazuje osobowość i zawiera jej **Instrukcje**; edytuj je, jak chcesz.
3. W sekcji **Nazwa i ikona** wpisz **Nazwę bota** i wybierz **Obrazek** (jeden z własnych), chmurkową maskotkę albo **Inicjały**. Jeśli zostawisz nazwę pustą, bot dostanie nazwę Chief.
4. Tylko na własnym serwerze: klucz modelu i model, które wybrała dla ciebie Casama, są w **Zaawansowane**. Zmień je tam, jeśli chcesz.
5. Wybierz **Utwórz**. Otwiera się czat bota, gotowy na twoją pierwszą wiadomość.

Nowe boty zaczynają z autonomią **Pytaj przed ryzykownym działaniem** (chyba że osobowość ustawia inny poziom), są widoczne dla wszystkich w przestrzeni roboczej i dostają budżet $1 na uruchomienie i $10 na dzień.

W CLI `casama bot create` przyjmuje te same wybory plus kilka, których aplikacja nie pokazuje:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Pomiń `--model`, żeby użyć domyślnego modelu serwera dla dostawcy klucza. Zobacz [CLI](/develop/cli), żeby poznać każdą flagę.

## Dodaj klucz modelu

Na własnym serwerze boty myślą za pomocą kluczy twoich własnych dostawców modeli. Klucze należą do jednej przestrzeni roboczej, są przechowywane w formie zaszyfrowanej i po zapisaniu nigdy więcej nie są pokazywane.

W Casama Cloud ten ekran nazywa się **Modele** (albo **Klucze usług**, gdy własni dostawcy modeli są wyłączeni). W sekcji **Kto uruchamia twoje boty** administratorzy przestrzeni roboczej mogą zostawić **Casama** (wliczona w plan, korzysta z [kredytów](/guide/usage#credits) przestrzeni roboczej) albo przełączyć domyślną opcję przestrzeni na **Twój własny dostawca**, żeby boty działały na twoim własnym kluczu API bez kosztu kredytów. Poszczególne boty mogą podążać za domyślną opcją przestrzeni, zostać przy Casama lub używać konkretnego klucza.

1. Przejdź do **Ustawienia** → **Klucze modeli** (**Modele** w Casama Cloud).
2. W sekcji **Dodaj klucz** wybierz **Dostawcę**, nadaj kluczowi **Etykietę** i wklej **Klucz API**. Dla własnego serwera wpisz też jego **Bazowy adres URL**, na przykład `http://localhost:11434/v1`.
3. Wybierz **Dodaj klucz**.
4. Żeby go sprawdzić, otwórz menu **Więcej** klucza i wybierz **Przetestuj klucz**. Casama wykonuje wywołanie na jeden token i pokazuje **Klucz działa** z modelem i czasem odpowiedzi.

Każdy klucz pokazuje **Działa**, **Nie działa** lub **Nie przetestowano**. **Usuń** usuwa klucz; boty, które go używają, przestają działać, dopóki nie dasz im innego klucza.

Ci dostawcy mogą uruchamiać bota:

| Dostawca | Uwagi |
| --- | --- |
| OpenRouter | Polecane. Jeden klucz daje dostęp do modeli wielu dostawców. |
| OpenAI | Pierwszy klucz OpenAI daje też przestrzeni roboczej osadzenia do wyszukiwania w pamięci i wiedzy. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Serwer zgodny z OpenAI | Ollama, LM Studio, vLLM lub dowolny serwer z API w stylu OpenAI. Wymaga **Bazowego adresu URL**. Jego wywołania są zapisywane w Użyciu za $0. Zobacz [Modele lokalne](#local-models). |
| ChatGPT | Twój plan ChatGPT, połączony przez zalogowanie zamiast klucza. Zobacz niżej. |

Ten sam ekran przyjmuje też klucze, które dają botom inne możliwości, ale nie mogą uruchamiać bota: Brave Search, Tavily, Parallel i Serper (wyszukiwanie w internecie; najpierw próbowany jest twój własny klucz, potem wyszukiwanie serwera), Treg (płatne dane) oraz Google Maps i Mapbox (czasy dojazdu). Obrazy działają na kluczu OpenRouter, podobnie wideo, czytanie na głos i dyktowanie. Klucz Google AI służy tylko do rozmów na żywo.

Z CLI: `casama credential add --provider openrouter --label Default`.

## Modele lokalne

Model na twoim własnym komputerze lub w sieci (Ollama, LM Studio, vLLM) uruchamia twoje boty za darmo, na własnym serwerze. Dodaj go jako **Serwer zgodny z OpenAI** z jego bazowym adresem URL, na przykład `http://127.0.0.1:11434/v1` dla Ollamy na tej samej maszynie.

- **Obrazy:** otwarte modele, które czytają obrazy, są rozpoznawane po nazwie (Gemma 3 i 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral i inne), więc wysyłane obrazy do nich docierają. Oznacz każdy inny na jego kluczu: `casama credential set <id> --vision-model my-model`.
- **Wyszukiwanie w pamięci:** pobierz model osadzeń i podaj jego nazwę na kluczu, a wyszukiwanie w pamięci i wiedzy będzie dopasowywać według znaczenia na twojej własnej maszynie: `ollama pull embeddinggemma`, potem `casama credential set <id> --embedding-model embeddinggemma`. Bez niego wyszukiwanie dopasowuje słowa.
- **Co nadal wymaga internetu lub innego klucza:** strony internetowe i wyszukiwanie, aplikacje w chmurze, aplikacje do czatu, powiadomienia push na telefon, tworzenie obrazów i wideo, czytanie na głos i dyktowanie (klucz OpenRouter) oraz rozmowy na żywo (klucz Google AI).
- **Szybkość:** każda odpowiedź wysyła instrukcje i narzędzia bota, kilka tysięcy tokenów. Na laptopie model 12B potrzebuje minuty lub więcej na odpowiedź.

## Połącz plan ChatGPT

Z kwalifikującym się planem ChatGPT możesz uruchamiać boty w ramach planu zamiast klucza API. Ich wywołania modeli wliczają się do limitów planu i tylko ty możesz z niego korzystać.

1. Otwórz aplikację na komputer (macOS, Windows lub Linux).
2. Przejdź do **Ustawienia** → **Klucze modeli** i wybierz **Kontynuuj z ChatGPT**.
3. Zaloguj się do ChatGPT w przeglądarce i zezwól na użycie planu. Klucz pojawia się jako **Plan ChatGPT**.

W CLI zamiast tego uruchom `casama credential chatgpt`. Telefony i aplikacja internetowa nie mogą zacząć logowania, bo OpenAI wraca tylko do adresu na tym samym komputerze; kierują cię do aplikacji na komputer lub CLI.

Jak plan ChatGPT działa w Casama:

- **Tylko ty możesz z niego korzystać.** Uruchomienie używa twojego planu tylko wtedy, gdy działa dla ciebie: wiadomość wysłana przez ciebie, rutyna utworzona przez ciebie lub praca zaczęta z jednej z nich. W uruchomieniach kogokolwiek innego bot przechodzi do następnego modelu albo uruchomienie kończy się komunikatem, że plan nie należy do tej osoby.
- **Limity planu.** Gdy osiągniesz limit planu, uruchomienie się zatrzymuje. Żeby zamiast tego kontynuować na następnym modelu bota (co może kosztować), włącz **Użyj kolejnego modelu bota po osiągnięciu limitu mojego planu** w menu klucza. Czat pokazuje „Przełączono na następny model”, gdy to się stanie.
- **Koszt.** Użycie planu jest zapisywane w Użyciu za $0.
- **Stan.** Klucz pokazuje **Połączono**, **Użycie planu wyłączone** (zalogowano, ale nie zezwolono na użycie planu) albo **Zaloguj się ponownie** (logowanie przestało działać; użyj **Połącz ponownie** z aplikacji na komputer).
- **Zarządzaj użyciem** otwiera ustawienia twojego ChatGPT. **Usuń** cofa także logowanie.
- Plan nie zapewnia osadzeń. Bez klucza API OpenAI (albo klucza zgodnego z OpenAI z modelem osadzeń ustawionym przez API) wyszukiwanie w pamięci i wiedzy używa tylko dopasowania pełnotekstowego, chyba że serwer ma współdzielony klucz OpenRouter.

Własne serwery domyślnie oferują logowanie przez ChatGPT; serwery z włączonymi rozliczeniami nie. Administrator serwera steruje tym przez `CHATGPT_SIGN_IN` (zobacz [Konfiguracja](/self-hosting/configuration)).

## Wybierz model

Na własnym serwerze pole **Model** otwiera **Wybierz model**, przeszukiwalną listę modeli, których może użyć wybrany klucz. Casama Cloud nie pokazuje pól modelu.

- Najpierw idą modele **Polecane**, potem **Wszystkie modele**.
- Lista pochodzi na żywo od dostawcy: katalog OpenRouter; listy modeli OpenAI, xAI, Anthropic i Google; albo `<base URL>/models` na serwerze zgodnym z OpenAI. Modele osadzeń, obrazów, audio i wsadowe są pomijane. Listy są buforowane przez 10 minut.
- Jeśli nie można połączyć się z dostawcą, widzisz „Pokazano sugerowane modele” z podaniem powodu.
- Zawsze możesz wpisać dowolny identyfikator modelu i wybrać **Użyj „…”**.

Żeby później zmienić model bota, otwórz jego profil i zmień **Klucz modelu** lub **Model**, potem wybierz **Zapisz zmiany**.

### Model domyślny

Wszędzie, gdzie Casama sugeruje model, używa:

| Klucz | Model domyślny | Identyfikator modelu |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Inni dostawcy nie mają domyślnego modelu, więc wybierasz go sam. Casama nigdy nie zastępuje wybranego przez ciebie modelu. Administrator serwera może zmienić sugestie przez `DEFAULT_MODEL_OPENROUTER` i `DEFAULT_MODEL_OPENAI`.

Te wbudowane ustawienia domyślne działają ze **średnim** wysiłkiem rozumowania, chyba że bot ustawi inny. Przez API każdy wybór modelu przyjmuje opcjonalny `reasoning_effort`: `none`, `low`, `medium`, `high`, `xhigh` lub `max`.

### Modele zapasowe i tanie

Każdy bot ma model główny, do pięciu modeli zapasowych w kolejności i opcjonalny tani model.

- **Modele zapasowe** przejmują pracę, gdy wywołanie modelu kończy się błędem wartym ponowienia (limity zapytań, błędy dostawcy albo brak odpowiedzi w ciągu 60 sekund), zanim zacznie się jakakolwiek odpowiedź.
- **Tani model** obsługuje wewnętrzne kroki: wyciąganie pamięci, podsumowania rozmów i tytuły. Bez niego Casama używa małego modelu tego samego dostawcy, z modelem głównym jako zapasowym: DeepSeek V4.1 Flash 1017 w OpenRouter, GPT-6 Luna w OpenAI, Claude Haiku 5.5 w Anthropic i Gemini 3.5 Flash-Lite w Google. Inni dostawcy używają modelu głównego.

Ustaw modele zapasowe i tani model przez `casama bot create` lub API (`model_policy`).

## Osobowości i boty startowe

Osobowość jednym stuknięciem wypełnia nazwę, maskotkę i instrukcje bota. Możesz to wszystko edytować przed utworzeniem bota i po nim. Niektóre osobowości dodają też umiejętności lub rutyny.

1. W arkuszu **Nowy bot** stuknij szybką propozycję w sekcji **Osobowość** albo **Przeglądaj wszystkie**.
2. W **Wybierz osobowość** szukaj albo przeglądaj według grup i wybierz **Podgląd**, żeby przeczytać **Instrukcje** osobowości i zobaczyć, o co **Spróbuj zapytać**.
3. Wybierz **Użyj …**.

Żeby zamienić instrukcje istniejącego bota, otwórz jego profil i wybierz **Załaduj osobowość**. Zmieniają się tylko instrukcje; umiejętności i rutyny zostają bez zmian.

| Grupa | Osobowości |
| --- | --- |
| Praca | Osobisty asystent (Casama), Asystent, Podsumowania (poranna rutyna podsumowania), Wsparcie, Sprzedaż, Produkt, Ops (godzinna rutyna kontroli stanu), Porządkowanie skrzynki (poranna rutyna skrzynki w dni robocze), Pozyskiwanie klientów, Wstępna selekcja kandydatów, Koordynator |
| Badania | Badacz (umiejętność raportu z badań), Analityk, Korepetytor |
| Budowanie | Programista (umiejętność zmian w kodzie), QA, Projektant, Selekcja błędów |
| Twórczość | Pisarz, Marketer, Social media (tygodniowa rutyna planu treści), Tłumacz |
| Życie | Podróże, Budżet, Trener, Kucharz, Dopasowywanie wydatków |

**Osobisty asystent** jest pierwszy wszędzie: to sama Casama, uniwersalny asystent do poczty i kalendarza, badań, spraw do załatwienia, planów i rzeczy do zrobienia, a bot, którego tworzy, nazywa się Casama. Każda inna osobowość podstawia własne imię, na przykład Anna dla Asystenta albo Rome dla Podróży, i żadne dwie osobowości Casama nie mają tego samego.

Koordynator planuje większe zadania, dzieli je na zgłoszenia i przekazuje innym botom. Zobacz [Boty pracujące razem](/guide/bots-together).

Więcej osobowości pochodzi z [otwartej galerii](https://gallery.casama.ai/#bot), takich jak Study buddy i Home organizer, i pokazują z podpisem **Od** tego, kto je stworzył. Nowe pojawiają się bez aktualizacji aplikacji. Każdy może zaproponować własną przez pull request do [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); osobowość z galerii pyta przed działaniem, przynajmniej przed ryzykownymi działaniami.

## Twój pierwszy bot

Gdy logujesz się po raz pierwszy i nie należysz jeszcze do żadnej przestrzeni roboczej, Casama najpierw pyta **Jak boty mają się do ciebie zwracać?** Potem tworzy przestrzeń roboczą nazwaną twoim imieniem (przestrzeń &lt;twoje imię&gt;) i prywatnego bota o nazwie Casama, i otwiera jego czat. Zaczyna z instrukcjami osobowości **Osobisty asystent**, które możesz edytować jak w każdym bocie. Osoby, które dołączają przez zaproszenie, pomijają ten krok. Żeby zamiast tego krok po kroku utworzyć lub dołączyć do przestrzeni roboczej i dodać klucz, wybierz **Skonfiguruj ręcznie**, gdy przestrzeń jest tworzona.

Czat otwiera się pusty, tak samo jak czat nowego bota: „Przywitaj się z Casama.”, kafelki **Połącz swoje aplikacje** i kilka gotowych próśb, które możesz stuknąć. Ten czat to rozmowa [Ogólny](/guide/chat) twojego bota, do której trafiają też jego podsumowania i sugestie.

- W Casama Cloud bot ma już model. Na własnym serwerze używa pierwszego klucza, który ma model domyślny. Jeśli nie ma jeszcze klucza, najpierw dodaj go w **Ustawienia** → **Klucze modeli**; w przeciwnym razie twoja pierwsza wiadomość zakończy się błędem z przyciskiem **Dodaj klucz modelu**.
- Pierwszy bot zaczyna z włączonymi [wiadomościami od bota](/guide/routines#check-ins), więc może się odezwać, gdy czegoś od ciebie potrzebuje.
- Uruchom [wywiad konfiguracyjny](#the-setup-interview), kiedy tylko chcesz, żeby bot zaproponował własne instrukcje, rutyny i połączenia.

## Wywiad konfiguracyjny

Wywiad konfiguracyjny to kilka szybkich pytań, po których bot proponuje własne instrukcje, rutyny i konta do połączenia. Nowy bot otwiera się od razu w pustym czacie, więc możesz po prostu zacząć pisać; uruchom wywiad, kiedy chcesz.

1. Otwórz profil bota i wybierz **Uruchom konfigurację ponownie** (w sekcji **Zaawansowane**).
2. Odpowiedz na od trzech do sześciu pytań na interaktywnych kartach: o pracę, o to, jak lubisz, żeby pisano, o narzędzia i konta, których ma używać, i o harmonogram.
3. Przejrzyj propozycję na jej karcie zatwierdzenia: nowe instrukcje, do pięciu zapisów w pamięci, do pięciu rutyn (zaplanowanych w twojej strefie czasowej) i połączenia do dodania.
4. Zatwierdź ją. Bot nie może logować się na konta za ciebie, więc mówi, które połączyć.

Możesz uruchamiać go tak często, jak chcesz. Boty tworzone przez inne boty też zaczynają z oczekującą konfiguracją.

::: tip
Propozycja ma wysokie ryzyko, więc czeka na ciebie przy **Pytaj przed działaniem** i **Pytaj przed ryzykownym działaniem**. Bot ustawiony na **Działaj samodzielnie** stosuje ją bez pytania.
:::

## Profil bota

Otwórz czat bota i stuknij jego nazwę albo wybierz **Więcej** (przycisk **…**), a potem **Profil bota**. Zmień nazwę, ikonę, instrukcje, model (tylko własny serwer) lub autonomię, a potem wybierz **Zapisz zmiany**.

### Daj botowi obrazek

Bot może używać dowolnego obrazka: zdjęcia, logo twojego zespołu, narysowanej przez ciebie postaci albo takiego, który narysuje dla niego Casama.

1. W profilu bota stuknij jego duży obrazek u góry (ma plakietkę z aparatem) albo stuknij **Obrazek**, pierwszy wybór w sekcji **Ikona**.
2. Wybierz **Zrób zdjęcie** (telefony), **Wybierz zdjęcie**, **Wklej obrazek** (gdy jeden jest w schowku) albo **Wygeneruj z AI**.
3. Przesuwaj i skaluj obrazek pod ramką. Przeciągnij, żeby przesunąć; uszczypnij, przewiń albo użyj suwaka, żeby powiększyć; stuknij dwukrotnie, żeby przybliżyć miejsce. **Obróć** i **Odbij** są na pasku narzędzi, a **Resetuj** przywraca ustawienia. Małe podglądy pokazują, jak obrazek wygląda na pasku bocznym, w jasnym i ciemnym trybie, gdy go przesuwasz.
4. Wybierz **Gotowe**. Nowy obrazek pokazuje się od razu; **Cofnij** w komunikacie przywraca stary.

Inne sposoby:

- **Przeciągnij obrazek** z pulpitu na obrazek bota (Mac, Windows, Linux, aplikacja internetowa i iPad).
- **Wklej**: stuknij obrazek bota, a potem naciśnij Cmd+V (Ctrl+V w Windows i Linux).
- **Z czatu lub Biblioteki**: otwórz obrazek i wybierz **Użyj jako obrazka Ady** (albo **Użyj jako obrazka bota**, żeby wybrać bota).
- **Poproś bota**: „użyj tego obrazka jako swojego” z obrazkiem na czacie albo „narysuj sobie nowy obrazek”. Może to zrobić tylko dla osoby, która nim zarządza, a „cofnij” przywraca poprzedni.

Arkusz pokazuje też **Ostatnie** obrazki bota (jedno stuknięcie przełącza z powrotem), **Przytnij ponownie** (otwiera obrazek takim, jaki był przed przycięciem, z ramką w miejscu, w którym ją zostawiono) i **Usuń obrazek**, co wraca do maskotki, którą bot miał wcześniej, albo do jego inicjałów.

Obrazki z przezroczystymi fragmentami, jak logo, mogą mieścić się w ramce mniejsze. W sekcji **Tło** wybierz **Brak** (bez kafelka, jak maskotka), własny kolor bota, **Białe** lub **Czarne**.

**Wygeneruj z AI** oferuje style takie jak **Casama Cloud** (nowa chmurkowa maskotka), **Miękkie 3D**, **Akwarela**, **Płaska ikona**, **Pixel Art**, **Rysunek liniowy** i **Zdjęcie**. Opisz, co ma przedstawiać, albo zostaw puste, a Casama sama to wymyśli na podstawie nazwy i instrukcji bota. Każde stuknięcie rysuje dwa; każdy kosztuje tyle samo kredytów na obrazy co każdy obrazek tworzony przez Casama, po tej samej kontroli bezpieczeństwa.

Kolory bota (na czacie, w rozmowach, w widżetach) pochodzą z jego obrazka. Obrazek bota zostaje w jego przestrzeni roboczej: szablon, paczka lub wizytówka A2A bota używa maskotki, którą miał wcześniej. Do 20 nowych obrazków dziennie na bota.

Kafelki u góry to **Komputer**, **Pamięć**, **Rutyny**, **Aplikacje** (z których integracji przestrzeni roboczej bot może korzystać) i **Biblioteka** (wszystko, co stworzył; zobacz [Biblioteka](/guide/library)). Poniżej nich:

| Wiersz | Co robi |
| --- | --- |
| **Folder** | Grupuje boty na pasku bocznym. |
| **Udostępnianie** | Kto może z nim czatować, edytować go lub nim zarządzać. Zobacz [Szablony, udostępnianie i import](/guide/sharing). |
| **Komputer** | Którego komputera używa bot. **Automatycznie** oznacza jego prywatny komputer, jeśli go ma, a w przeciwnym razie komputer zespołu. |
| **Głos** | Jego głos czytania na głos i narzędzia, które ma w rozmowach. Zobacz [Głos i rozmowy](/guide/voice). |
| **Wiedza** | Dokumenty, które może przeszukiwać i cytować. Zobacz [Pamięć i wiedza](/guide/memory). |
| **Wiadomości od bota**, **Powiadomienia od tego bota** | Jego poranne podsumowanie i sugestie oraz jego cisza nocna. |

W sekcji **Zaawansowane**:

| Wiersz | Co robi |
| --- | --- |
| **Zasady działań**, **Obserwacje** | Co może robić bez pytania i na co zwraca uwagę. |
| **Wtyczki** | Umiejętności i narzędzia z pakietów wtyczek. Zobacz [Wtyczki](/develop/plugins). |
| **Aplikacje do czatu**, **Połączone boty**, **Opublikuj jako agenta A2A** | Zewnętrzne aplikacje do czatu, boty zaufanych kontaktów i zewnętrzni agenci. |
| **Udostępnij jako szablon** | Plik lub link z jego instrukcjami, umiejętnościami i rutynami. |
| **Aktywność** | Każde uruchomienie, krok po kroku. |
| **Sekwencje** | Nagrane kroki, które wykonuje bez zastanawiania się. Zobacz [Naucz, pokazując](/guide/teach#replays). |
| **Historia ustawień** | Każda zmiana jego ustawień i to, kto jej dokonał, z opcją **Przywróć te ustawienia**. |
| **Uruchom konfigurację ponownie** | Zaczyna nowy wywiad konfiguracyjny. |

Na dole:

| Wiersz | Co robi |
| --- | --- |
| **Usuń wszystkie czaty** | Usuwa każdy czat z botem, który możesz usunąć. Czaty grupowe i czaty, w których bot pracuje, zostają, podobnie jak jego zapisy w pamięci, rekordy użycia i to, co stworzył. Zobacz [Usuń czat](/guide/chat#delete-a-chat). |
| **Archiwizuj bota** | Usuwa go z paska bocznego i przestaje go uruchamiać. Jego czaty i historia zostają; przywrócisz go z **Dodaj** → **Zarchiwizowane boty**. |

## Budżety i limity uruchomień

Każde uruchomienie jest sprawdzane pod kątem limitów na starcie i jeszcze raz przed każdym krokiem modelu. Uruchomienie, które osiągnie limit, zatrzymuje się, kończy się jasnym komunikatem i zachowuje wszystko, co dotąd zrobiło.

| Limit | Domyślnie | Kod błędu |
| --- | --- | --- |
| Koszt jednego uruchomienia | $1 | `budget_exceeded` |
| Koszt bota na dzień (UTC) | $10 | `daily_budget_exceeded` |
| Miesięczny limit kosztów przestrzeni roboczej | Brak | `quota_exceeded` |
| Kroki modelu w jednym uruchomieniu | Zależnie od planu (Darmowy 40, Plus 60, Pro 100, Max 150; 100 na własnym serwerze) | `max_steps_exceeded` |
| Czas jednego uruchomienia | 30 minut | `wall_time_exceeded` |
| Nie ustawiono modelu | | `no_model_configured` |

W planach hostowanych uruchomienie może też zatrzymać się z kodem `out_of_credits` lub `computer_hours_exceeded`. Limity i wydatki opisuje [Użycie, budżety i plany](/guide/usage).

Gdy uruchomienie czatu wyczerpie kroki lub czas, bot nie milknie: odpowiada jeszcze raz, bez narzędzi, tym, co zrobił, co go zablokowało i co proponuje.

Czas spędzony na czekaniu na ciebie (zatwierdzenie, sekret lub przejęcie kontroli) nie liczy się do tych 30 minut. Ponieważ kontrola odbywa się między krokami, jeden krok może wyprowadzić uruchomienie nieco poza limit. Dzisiejszy koszt bota widać na jego karcie na liście botów.

## Jak boty wczytują narzędzia

Bot z wieloma integracjami może mieć setki narzędzi. Wysyłanie każdej definicji przy każdym wywołaniu kosztuje tokeny, więc gdy bot ma dostępnych ponad 30 narzędzi, zaczyna od narzędzi podstawowych (pamięć, umiejętności, zadania, powiadomienia, karty i konfiguracja) plus jednowierszowego spisu pozostałych grup narzędzi. Wczytuje grupę, gdy jej potrzebuje, i zachowuje ją do końca uruchomienia.

Możesz zobaczyć to jako krok w czacie. Nic innego się nie zmienia: bot nadal może używać każdego dozwolonego narzędzia. Administratorzy serwera mogą zmienić próg przez `LAZY_TOOLS_THRESHOLD` (`0` to wyłącza).

## Boty, które zmieniają własną konfigurację

Poproś bota o nową zdolność, a często skonfiguruje ją sam. Wszystko, co daje mu większy zasięg, zawsze najpierw pokazuje ci kartę zatwierdzenia, niezależnie od autonomii i zasad. Wszystko, co tylko czyni go ostrożniejszym lub cichszym, dzieje się od razu.

| Bot może | Jak pyta |
| --- | --- |
| Dodać dla siebie serwer MCP: zdalny pod adresem https albo taki, który uruchamia na własnym komputerze poleceniem takim jak `npx -y some-mcp-server` | Zawsze pyta |
| Zaproponować aplikację, która nie jest wbudowana, przez jej serwer MCP (może poszukać go w publicznym rejestrze MCP) | Pokazuje kartę z **Połącz**. Tam logujesz się lub wklejasz klucz. Zobacz [Aplikacje spoza katalogu](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Zacząć korzystać z jednego z połączeń przestrzeni roboczej, opcjonalnie tylko z niektórych jego narzędzi | Zawsze pyta |
| Zaproponować wtyczkę | Pokazuje kartę, która otwiera ekran instalacji wtyczki, gdzie ją sprawdzasz i wpisujesz ewentualne klucze |
| Zaproponować nowy styl aplikacji (motyw, kolory, czcionki, jasny lub ciemny) | Pokazuje kartę. **Zastosuj** zmienia styl tylko na tym urządzeniu, z opcją **Cofnij** |
| Dodać dla siebie zasadę działania | **Najpierw pytaj mnie** i **Przekaż mi do dokończenia** obowiązują od razu. Zasady **Zezwalaj** zawsze pytają, a bot nigdy nie może w ten sposób zezwolić na płatności ani logowania |
| Dodać do swojej wiedzy stronę internetową lub repozytorium GitHub | Jak każde inne działanie średniego ryzyka |
| Przestać cię powiadamiać albo ustawić własną ciszę nocną | Ciszej obowiązuje od razu. Powrót do twoich zwykłych godzin pyta |
| Usunąć dodany przez siebie serwer, przestać używać połączenia, usunąć własną wiedzę | Nigdy nie pyta |

Klucz do serwera trafia tam jako `{{secret:NAME}}` z **Ustawienia** → **Zaawansowane** → **Sekrety**. Jeśli sekret jeszcze nie istnieje, bot najpierw prosi cię o niego na czacie, a sekret musi być dozwolony dla hosta serwera. Nowe narzędzia pojawiają się od następnej wiadomości bota.

Boty nie mogą zmieniać rozliczeń, członków, kluczy szyfrowania, sekretów, udostępniania ani własnej autonomii czy budżetu.

## Ograniczenia

- Bot zachowuje własną kopię klucza, który daje serwerowi. Jeśli później zmienisz sekret, usuń serwer i pozwól botowi dodać go ponownie.
- Serwer, który bot uruchamia na swoim komputerze, przyjmuje tylko zwykłe ustawienia, bez sekretów. Dla takiego, który potrzebuje klucza, użyj wtyczki.
- Aplikacja nie ma pól dla budżetów, modeli zapasowych, taniego modelu ani wysiłku rozumowania. Ustaw je przez `casama bot create` przy tworzeniu bota albo przez API. Bot może też zmienić budżet innego bota narzędziem `bots.update`, ale nigdy powyżej własnego.
- Logowanie przez ChatGPT działa tylko z aplikacji na komputer albo z CLI. Hostowana Casama potrzebuje zgody OpenAI, zanim będzie mogła je zaoferować.

## Powiązane

- [Czat z botem](/guide/chat)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Użycie, budżety i plany](/guide/usage)
- [Szablony, udostępnianie i import](/guide/sharing)
- [CLI](/develop/cli)
