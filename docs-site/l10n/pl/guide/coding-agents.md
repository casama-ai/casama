# Agenci kodujący

Bot może przekazać zadanie programistyczne wyspecjalizowanemu agentowi kodującemu (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code albo [własnemu, którego dodasz](#add-your-own-agent)) i zameldować wynik: podsumowanie, zmienione pliki oraz, dla agentów w chmurze, link do pull requesta. Używaj tego przy prawdziwej pracy nad oprogramowaniem, na przykład naprawie błędu w całym repozytorium, gdy wolisz, żeby zrobił to agent kodujący niż ogólne narzędzia bota.

## Gdzie działa agent

Miejsce wybierasz, mówiąc botowi („użyj Claude Code na moim komputerze, żeby…”). Są trzy miejsca. Nie zależy to od ustawienia **Działa na**, z tym wyjątkiem, że przy wybranym **Tylko komputer bota** agenci kodujący na twoim komputerze nie są używani (zobacz [Gdzie pracuje bot](/guide/companion#where-a-bot-works)):

| Gdzie | Czego używa | Klucze i logowania | Agenci |
| --- | --- | --- | --- |
| Twój komputer | Twoja własna maszyna przez [aplikację na komputer](/guide/companion) | Twoje własne logowania; żadne klucze nie są przekazywane | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, własny |
| Komputer bota | [Komputer](/guide/computers) bota w piaskownicy | Klucz API z nazwanego sekretu | Claude Code, Codex i Cursor |
| Chmura | Agenci chmurowi Cursor, pracujący na repozytorium GitHub | Sekret `CURSOR_API_KEY` | Cursor |

## Użyj agenta kodującego na swoim komputerze

Agent pracuje w twoich udostępnionych folderach z twoimi własnymi logowaniami, a nakładka na ekranie pokazuje, że pracuje.

1. Zainstaluj na komputerze narzędzie wiersza poleceń agenta i zaloguj się do niego: `claude`, `codex`, `cursor-agent`, `pi`, `t3` z T3 Code albo `kimi`.
2. W aplikacji na komputer otwórz **Ustawienia → Zaawansowane → Użyj tego komputera dla botów**, zezwól botowi w **Dopuszczone boty** i udostępnij folder projektu w **Udostępnione foldery**.
3. W sekcji **Agenci kodujący** sprawdź, czy twój agent jest na liście. Jeśli widzisz „Agenci kodujący działają jako polecenia, więc wymagają włączonego uruchamiania poleceń.”, stuknij **Włącz**.
4. Jeśli przy agencie jest **Zezwól**, stuknij to raz. Zobacz [Nowi agenci potrzebują jednego Zezwól](#new-agents-need-one-allow).
5. Poproś bota, na przykład: „Użyj Claude Code na moim komputerze, żeby naprawić niedziałające testy w `~/code/app`.”

Aplikacja szuka agentów w twoim `PATH` i w zwykłych folderach instalacji, takich jak `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` i `~/.npm-global/bin`.

### T3 Code

T3 Code uruchamia zadanie jako nowy wątek w aplikacji T3 Code, więc możesz je tam obserwować i wkroczyć. Trzymaj T3 Code otwarte, gdy bot pracuje. Zadanie używa domyślnego modelu i uprawnień projektu w T3 Code. Wskaż folder w prośbie: jeśli nie jest jeszcze częścią projektu T3 Code, zostanie dodany jako projekt. Jeśli T3 Code zatrzyma się, żeby zadać pytanie, bot ci o tym powie, a ty odpowiadasz w tamtym wątku.

### Kimi Code

Kimi Code działa z `kimi -p <task> --output-format stream-json` i twoim własnym logowaniem Kimi, tylko na twoim komputerze. Edytuje pliki i uruchamia polecenia bez pytania, jak Cursor i Pi, więc ogranicza go to, co udostępniono w folderach, i **Uruchamianie poleceń**. Potrzebuje jednego Zezwól na każdym komputerze.

### Nowi agenci potrzebują jednego Zezwól

Lista agentów kodujących Casama pochodzi z jej podpisanej galerii ([format](/develop/gallery-format#coding-agents)), więc nowi agenci mogą się pojawiać bez aktualizacji aplikacji. Claude Code, Codex, Cursor, Pi i T3 Code działają, gdy włączone jest **Uruchamianie poleceń**. Każdy inny agent, na przykład Kimi Code, potrzebuje też jednego **Zezwól** na każdym komputerze, zanim bot będzie mógł go tam użyć: otwórz **Agenci kodujący** i stuknij **Zezwól** obok niego. Dotąd bot, który o niego poprosi, dostaje informację, żeby poprosić cię o stuknięcie Zezwól.

## Dodaj własnego agenta

Jeśli używasz agenta kodującego, którego Casama nie ma na liście, dodaj go w **Agenci kodujący → Dodaj własnego**:

| Pole | Co wpisać |
| --- | --- |
| Nazwa | Jak ty i bot go nazywacie, na przykład „Aider”. |
| Nazwa polecenia | Program, na przykład `aider`. Tylko nazwa, nigdy ścieżka. |
| Polecenie | Pełne polecenie, z `{task}` w miejscu zadania, na przykład `aider --message {task} --yes`. Casama ujmuje zadanie w cudzysłów. Każde polecenie w nim zaczyna się od nazwy polecenia. Możesz też użyć `{folder}` oraz `{result_file}`, gdy agent zapisuje odpowiedź do pliku. |
| Odczytywanie odpowiedzi | Koniec jego wyjścia; wiersz JSON z polem `result`; strumień wierszy JSON; wskazane przez ciebie pole JSON; albo zapisane do pliku. |
| Limit czasu | Od 1 do 120 minut. Domyślnie 30. |

Stuknij **Testuj** przed zapisaniem. Prosi agenta, żeby odpowiedział samym słowem pong na tym komputerze, i pokazuje, co wypisał, żeby można było sprawdzić, czy polecenie i ustawienie odpowiedzi działają.

Twoi własni agenci są oznaczeni etykietą **Twój**. Oni:

- działają tylko na komputerze, na którym ich dodano, i tylko dla ciebie;
- nie są widoczni ani edytowalni dla nikogo innego w przestrzeni roboczej, także administratorów;
- nie potrzebują Zezwól (dodano je samodzielnie), ale nadal wymagają włączonego **Uruchamiania poleceń**.

## Użyj agenta kodującego na komputerze bota

Za pierwszym razem bot instaluje na swoim komputerze narzędzie wiersza poleceń agenta. Klucz API przekazuje tylko temu jednemu poleceniu, a klucz jest zredagowany w wyjściu jak każdy sekret.

1. Otwórz **Ustawienia → Zaawansowane → Sekrety** i dodaj sekret, którego bot może użyć, nazwany od agenta:

   | Agent | Nazwa sekretu |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Poproś bota, na przykład: „Sklonuj `https://github.com/example/app` i niech Codex doda walidację danych do formularza rejestracji.”

Jeśli sekretu brakuje, bot dostaje informację, który dodać.

## Użyj agenta chmurowego Cursor

Agenci chmurowi Cursor pracują na repozytorium GitHub w chmurze Cursor i po zakończeniu mogą otworzyć pull request.

1. Dodaj sekret o nazwie `CURSOR_API_KEY` w **Ustawienia → Zaawansowane → Sekrety**.
2. Poproś bota, podając adres URL repozytorium, na przykład: „Niech agent chmurowy Cursor naprawi zgłoszenie 42 w `https://github.com/example/app` i otworzy pull request.”

## Co dostajesz z powrotem

Wyjście agenta napływa na oś czasu uruchomienia, gdy pracuje. Po zakończeniu bot dostaje:

- podsumowanie agenta (jego końcowy wynik, gdy go zgłasza, w przeciwnym razie koniec jego wyjścia),
- zmienione od startu pliki, z `git diff --stat`, wraz z tym, co zatwierdził,
- nowe pliki, które utworzył i nie zatwierdził,
- gałąź, na której pracował, jeśli nazwano ją,
- dla agentów w chmurze link do pull requesta.

Anulowanie uruchomienia zatrzymuje agenta, także agenta w chmurze. Na komputerze proces agenta jest zabijany, więc nie pracuje dalej po zatrzymaniu uruchomienia.

## Opcje, które bot może ustawić

| Opcja | Znaczenie |
| --- | --- |
| Folder | Folder projektu. Na twoim komputerze musi leżeć w udostępnionym folderze. |
| Gałąź | Gałąź, na której pracować. Istniejąca gałąź jest przełączana tak, jak jest; brakująca jest tworzona. Dla Codex na twoim komputerze jego zmiany są zatwierdzane na tej gałęzi za niego. |
| Repozytorium | Tylko chmura: adres URL repozytorium GitHub. Wymagany dla agentów chmurowych. |
| Otwórz pull request | Tylko chmura: otwórz pull request po zakończeniu. |
| Limit czasu | Od 1 do 120 minut. Domyślnie 30 minut na komputerze i 60 minut w chmurze. |

## Zatwierdzenia i bezpieczeństwo

Przekazanie zadania programistycznego to działanie średniego ryzyka, a wysokiego, gdy może otworzyć pull request, więc podlega [autonomii](/guide/autonomy) i ustawieniom zatwierdzeń twojego bota.

To, ile każdy agent może zrobić sam, zależy od miejsca, w którym działa:

- Na twoim komputerze Claude Code działa z `--permission-mode acceptEdits` i własną włączoną piaskownicą, więc może edytować pliki i uruchamiać polecenia (testy, git) bez pytania, a piaskownica ogranicza jego zapisy do folderu projektu. Codex działa z `--sandbox workspace-write`, co robi to samo, z tym że trzyma `.git` tylko do odczytu, więc Codex nie może zatwierdzać. Gdy nazwano gałąź, Casama zatwierdza zmiany Codex na niej po jego zakończeniu, tylko pliki, które zmienił Codex; pliki zmienione wcześniej, przed jego startem, zostają bez zmian. Cursor działa z `--force`, a Pi tak, jak jest: żaden z nich nie ogranicza poleceń do projektu, więc mogą uruchamiać dowolne polecenie z dostępem twojego użytkownika. Twoje udostępnione foldery i uprawnienie **Uruchamianie poleceń** aplikacji na komputer nadal obowiązują, a działania wysokiego ryzyka na twoim komputerze zawsze pytają.
- Na komputerze bota Claude Code działa z `--dangerously-skip-permissions`, a Codex z `--dangerously-bypass-approvals-and-sandbox`, ponieważ komputer jest piaskownicą.

## Ograniczenia

- Polecenia konfiguracji i pomocnicze polecenia git wokół agenta kodującego (takie jak instalacja jego CLI albo sprawdzenie `git diff`) przekraczają limit czasu po 2 minutach. Samo uruchomienie agenta kodującego używa limitu 1–120 minut opisanego wyżej (domyślnie 30 minut na komputerze, 60 w chmurze).
- Pi, T3 Code, Kimi Code i twoi własni agenci działają tylko na twoim komputerze, z twoimi własnymi logowaniami. Nie można ich jeszcze skonfigurować na komputerze bota.
- Gemini CLI, OpenCode i Cline nie są jeszcze na liście: nie przeszły prawdziwego uruchomienia.
- Agenci chmurowi to tylko Cursor. Inni agenci mogą zostać dodani, gdy opublikują API do uruchamiania zadania.
- Codex na komputerze bota potrzebuje `OPENAI_API_KEY`; logowanie planem ChatGPT nie jest tam jeszcze obsługiwane.
- Pull requesty otwierają tylko agenci chmurowi. Na komputerze agent pracuje na gałęzi, a ty lub bot ją wypychacie.
- Obsługę agentów chmurowych Cursor zbudowano na publicznej dokumentacji Cursor i przetestowano na usłudze zastępczej, jeszcze nie na samym Cursor.

## Powiązane

- [Twój własny komputer](/guide/companion)
- [Komputery](/guide/computers)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Projekty i tablica zgłoszeń](/guide/projects)
- [Limity](/guide/limits)
