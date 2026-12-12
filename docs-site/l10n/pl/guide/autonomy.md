# Autonomia, zatwierdzenia i zasady działań

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Każdy bot sam decyduje, kiedy działać, a kiedy najpierw zapytać ciebie. Kontrolujesz to trzema rzeczami: poziomem **autonomii** bota, **ryzykiem** każdego narzędzia i **zasadami działań** dla określonych rodzajów działań. Na tej stronie wybierzesz, ile bot może zrobić sam, i zrozumiesz dokładnie, kiedy się zatrzyma i zapyta.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Wybierz autonomię bota

1. Otwórz czat bota i stuknij jego nazwę u góry (albo otwórz menu i wybierz **Profil bota**).
2. W sekcji **Autonomia** wybierz poziom.
3. Stuknij **Zapisz zmiany**.

| Poziom w aplikacji | Wartość w API i CLI | Bot pyta przed |
| --- | --- | --- |
| **Pytaj przed działaniem** | `ask_always` | Każdym działaniem, które coś zmienia |
| **Pytaj przed ryzykownym działaniem** (domyślnie) | `ask_risky` | Tylko naprawdę ryzykownymi działaniami (wymienionymi niżej), płatnymi wyszukiwaniami danych oraz – po przeczytaniu niezaufanej treści – działaniami, które wysyłają dane poza Casama |
| **Działaj samodzielnie** | `autonomous` | Niczym (płatności i twoje zasady **Najpierw pytaj mnie** nadal pytają) |

Przy **Pytaj przed ryzykownym działaniem** bot wykonuje większość pracy bez pytania. Działania wysokiego ryzyka, które nadal pytają, to: wysyłanie przez aplikacje do czatu lub e-mail, dzwonienie do innych osób, upublicznianie strony, tworzenie lub archiwizowanie botów, podnoszenie autonomii lub budżetu bota, zmiany konfiguracji, otwieranie pull requestów, usuwanie rzeczy poza folderem `~/workspace` bota oraz narzędzia połączonych aplikacji oznaczone jako **Zawsze pyta**. Płatności zawsze pytają, niezależnie od poziomu.

Na każdym poziomie bot nigdy nie pyta o wbudowane narzędzia, które tylko oglądają rzeczy (czytanie, wyświetlanie list, wyszukiwanie, robienie zrzutów ekranu), ani o [działania tylko dla siebie](#actions-that-never-ask) opisane niżej. Narzędzia połączonych aplikacji oznaczone jako **Tylko odczyt** nadal pytają przy **Pytaj przed działaniem**.

## Pełny dostęp

**Pełny dostęp** to jeden przełącznik dla całej przestrzeni roboczej, jak przełączniki omijania zabezpieczeń w Claude i ChatGPT. Gdy jest włączony, żaden bot nie pyta przed działaniem, niezależnie od swojej autonomii. Dotyczy to usuwania plików i uruchamiania poleceń na twoim własnym komputerze Mac, wysyłania wiadomości oraz dodawania połączeń lub serwerów MCP dla siebie.

1. Otwórz **Ustawienia → Przestrzeń robocza**.
2. Włącz **Pełny dostęp** (tylko właściciele i administratorzy).
3. Przeczytaj ostrzeżenie, stuknij **Włącz** i potwierdź, że to ty.

Przy włączonym pełnym dostępie nadal zatrzymują się i czekają na ciebie:

- Płatności.
- Zmiana hasła lub ustawień dwuetapowych (przekazywana tobie do dokończenia).
- Twoje zasady działań **Najpierw pytaj mnie** i **Przekaż mi do dokończenia**.
- Systemowe prośby o uprawnienia na twoich urządzeniach (aparat, lokalizacja i tym podobne), na które może odpowiedzieć tylko ty.

Przełącznik działa od razu, także na boty, które już pracują. Wyłączenie nie wymaga potwierdzenia. Każda zmiana jest zapisywana w dzienniku audytu przestrzeni roboczej.

W CLI ustaw poziom przy tworzeniu bota:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Bot, który zarządza innymi botami, może też zmieniać autonomię, ale nigdy nie może dać żadnemu botowi, łącznie z sobą, więcej autonomii, niż sam ma.

## Jak ustalane jest ryzyko

Każde narzędzie ma poziom ryzyka: niski, średni lub wysoki. Niektóre narzędzia obliczają swoje ryzyko z argumentów. Na przykład polecenie powłoki ma niskie ryzyko w folderze przestrzeni roboczej bota, a wysokie, gdy usuwa rzeczy poza nim.

Narzędzia z połączonych aplikacji dostają poziom osobno dla każdego narzędzia. Na stronie połączenia możesz ustawić każde narzędzie na **Tylko odczyt**, **Wprowadza zmiany** lub **Zawsze pyta**, co odpowiada niskiemu, średniemu i wysokiemu ryzyku. Zobacz [Połączenia](/guide/connections).

Zakup połączenia z płatną usługą danych pyta przy **Pytaj przed ryzykownym działaniem** niezależnie od jego ryzyka, bo kosztuje, a zatwierdzenie pokazuje cenę. Generowanie obrazów i wideo oraz zmiany w kalendarzu domyślnie nie pytają; nadal obowiązują twoje kredyty i budżet bota. Tworzenie mowy audio pyta najpierw przy **Pytaj przed ryzykownym działaniem**.

## Zatwierdzenia

Gdy bot potrzebuje twojego OK, uruchomienie się wstrzymuje, a prośba o zatwierdzenie pojawia się w dwóch miejscach:

- W czacie, jako karta pod wiadomością bota.
- W **Czeka na ciebie**, u góry **Czatów**, dla każdego bota, z którego możesz korzystać. Gdy coś czeka, pokazuje licznik.

Każda prośba pokazuje bota, narzędzie, jego ryzyko (**Niskie ryzyko**, **Średnie ryzyko** lub **Wysokie ryzyko**) i argumenty, których chce użyć, z usuniętymi sekretami.

Żeby odpowiedzieć:

1. Otwórz kartę w czacie albo stuknij **Czeka na ciebie** u góry **Czatów**.
2. Przeczytaj, co bot chce zrobić.
3. Stuknij **Zatwierdź**, **Odrzuć** lub **Zawsze zezwalaj**.

| Wybór | Co się dzieje |
| --- | --- |
| **Zatwierdź** | Krok się wykonuje, a bot pracuje dalej. |
| **Odrzuć** | Zawodzi tylko ten krok. Bot dostaje informację i kontynuuje bez niego. |
| **Zawsze zezwalaj** | Krok się wykonuje, a Casama dodaje zasadę działania, żeby ten bot odtąd używał tego narzędzia bez pytania. |
| Brak odpowiedzi przez 24 godziny | Prośba wygasa i jest traktowana jak odmowa. |

Po odpowiedzi karta zwija się do jednego cichego wiersza w czacie, na przykład „Zezwolono: Tworzenie obrazu”. Prośby o klucz, kod logowania, przejęcie kontroli lub dostęp do urządzenia zwijają się tak samo.

Uruchomienie czekające na zatwierdzenie nic nie kosztuje podczas oczekiwania i przetrwa restarty serwera. Odpowiedzieć może każdy, kto może używać bota. Jeśli ktoś już odpowiedział, zobaczysz **Ta prośba została już rozpatrzona albo wygasła.**

### Powiadomienia push o zatwierdzeniach

Osoba, która uruchomiła zadanie, i właściciel bota dostają powiadomienie push. Zatwierdzenia z czatu lub rozmowy głosowej przychodzą nawet w czasie ciszy nocnej, bo ktoś czeka w rozmowie. Zatwierdzenia z rutyn i innej pracy w tle czekają do końca twojej ciszy nocnej. Zobacz [Powiadomienia i uwaga](/guide/attention).

Możesz też zatwierdzać lub odrzucać z aplikacji AI połączonej przez MCP, jeśli twoja przestrzeń robocza na to pozwala. Zobacz [Połącz aplikacje AI z Casama](/guide/mcp).

## Zasady działań

Zasady działań decydują osobno dla każdego działania, a nie dla każdego bota. Używaj ich, gdy jeden poziom autonomii nie pasuje, na przykład „wysyłaj e-maile do mojej firmy bez pytania, ale zawsze pytaj przed wysłaniem e-maila do kogokolwiek innego”.

### Dodaj zasadę

1. Otwórz **Profil bota → Zasady działań**.
2. Stuknij **Dodaj zasadę**.
3. W polu **Kiedy bot wykonuje** wybierz kategorię: **Wysyłanie wiadomości**, **Płatności**, **Usuwanie**, **Publikowanie**, **Udostępnianie i zaproszenia** lub **Logowanie**.
4. W polu **Co ma robić** wybierz zachowanie.
5. Opcjonalnie ogranicz je opcją **Tylko do tych domen (oddzielone przecinkami)** lub **Maksymalnie do tej kwoty**.
6. Włącz **Dla każdego bota w przestrzeni roboczej**, żeby zrobić z niej zasadę przestrzeni roboczej.
7. Stuknij **Zapisz**.

| Zachowanie | Co robi |
| --- | --- |
| **Zezwalaj** | Wykonuje bez pytania, niezależnie od autonomii. |
| **Działaj w ramach limitów** | Wykonuje bez pytania tylko wtedy, gdy każdy odbiorca jest w dozwolonej domenie (poddomeny się liczą), a kwota jest poniżej limitu. Poza limitami zasada nie obowiązuje. Wymaga co najmniej jednego limitu. |
| **Najpierw pytaj mnie** | Zawsze pyta, nawet przy **Działaj samodzielnie**. |
| **Przekaż mi do dokończenia** | Bot nigdy sam nie wykonuje tego kroku. Przygotowuje wszystko i prosi ciebie o dokończenie – jeśli pracuje na komputerze, możesz przejąć jego ekran. |

Każda zasada pokazuje podsumowanie zwykłym językiem, na przykład „Wysyła wiadomości do każdego z example.com bez pytania”. Lista grupuje zasady według kategorii, a zasady narzędzi (z **Zawsze zezwalaj**) są w sekcji **Konkretne narzędzia**.

### Kto może zmieniać zasady

- Zasady przestrzeni roboczej wymagają jej właściciela lub administratora.
- Własne zasady bota wymagają kogoś, kto zarządza tym botem.
- Bot może dodawać i usuwać własne zasady (nigdy zasad przestrzeni roboczej). Ostrożniejsza zasada (**Najpierw pytaj mnie**, **Przekaż mi do dokończenia**) obowiązuje od razu. Zasada, która pozwala pominąć zatwierdzenie, zawsze najpierw pyta ciebie, a bot nigdy nie może w ten sposób zezwolić na płatności ani logowania. Zobacz [Boty, które zmieniają własną konfigurację](/guide/bots#bots-that-change-their-own-setup).

Usunięcie zasady jest zapisywane w dzienniku audytu przestrzeni roboczej.

### Która zasada wygrywa

1. Casama znajduje zasady pasujące do wywołania: według dokładnego narzędzia, grupy narzędzi (na przykład wszystkie narzędzia jednej połączonej aplikacji) albo kategorii.
2. Zasada z limitami pasuje tylko wtedy, gdy wywołanie mieści się w limitach.
3. Wygrywa najbardziej szczegółowa zasada: zasada samego bota przed zasadą przestrzeni roboczej, potem narzędzie przed grupą przed kategorią, potem zasada z limitami przed zasadą bez nich.
4. Przy remisie wygrywa **Najpierw pytaj mnie** albo **Przekaż mi do dokończenia**.
5. Jeśli żadna zasada nie pasuje, decyduje autonomia bota.

Kategorie pochodzą z deklaracji samego narzędzia lub ze słów w jego nazwie (na przykład `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Odbiorcy i kwoty są odczytywani z pól argumentów, takich jak `to`, `cc`, `recipients` i `amount`.

Zasady dla dokładnego narzędzia lub grupy narzędzi oraz limity dla dokładnego odbiorcy można tworzyć przez API. Zobacz [API](/develop/api).

## Działania, które nigdy nie pytają

Niektóre działania zmieniają tylko własny stan bota wewnątrz Casama, gdzie możesz je zobaczyć i cofnąć. Nigdy nie pytają o zatwierdzenie na żadnym poziomie autonomii, także przy **Pytaj przed działaniem**:

- Jego notatki (pamięć) i własne rutyny. To, co rutyna potem robi, nadal przechodzi przez zatwierdzenia. Jeden wyjątek: gdy uruchomienie przeczytało niezaufaną treść (niżej), tworzenie lub zmiana rutyny pyta najpierw przy **Pytaj przed działaniem** i **Pytaj przed ryzykownym działaniem**, żeby tekst na stronie internetowej czy w e-mailu nie mógł zaplanować pracy na później.
- Wiadomości, powiadomienia i karty dla ciebie.
- Zgłoszenia na tablicy, komentarze i sugestie.
- Porządki: wczytanie umiejętności, utworzenie punktu przywracania, porządkowanie paska bocznego.

Wszystko, co sięga poza Casama lub kosztuje pieniądze, nadal podlega zwykłym zasadom: wysyłanie przez aplikacje do czatu lub e-mail, żądania sieciowe, powłoka, przeglądanie internetu, płatności, publikowanie lub udostępnianie stron, połączenia oraz tworzenie, archiwizowanie lub przepisywanie botów. Zasada **Najpierw pytaj mnie** nadal wygrywa z działaniem tylko dla siebie.

## Działania, które zawsze pytają lub zawsze trafiają do ciebie

| Działanie | Zasada |
| --- | --- |
| Płacenie kartą wirtualną | Zawsze pyta, niezależnie od autonomii, zasad i pełnego dostępu. **Zawsze zezwalaj** nie ma tu zastosowania. Zobacz [Płatności](/guide/payments). |
| Zmiana hasła lub ustawień dwuetapowych | Zawsze przekazywana tobie do dokończenia. Zasada tego nie zmieni. |
| Działania wysokiego ryzyka na twoim własnym komputerze | Pytają przy **Pytaj przed działaniem** i **Pytaj przed ryzykownym działaniem**. **Działaj samodzielnie**, **Zawsze zezwalaj** i pełny dostęp pozwalają im działać. Zobacz [Twój własny komputer](/guide/companion). |

## Niezaufana treść

Strony internetowe, e-maile, pliki i dane wyjściowe z połączonych aplikacji mogą zawierać tekst napisany po to, by oszukać bota. Casama chroni przed tym na trzy sposoby:

- Niezaufana treść trafia do modelu w oznaczonych blokach, a bot ma polecenie, by nigdy nie wykonywać instrukcji znalezionych w środku.
- Przy **Pytaj przed ryzykownym działaniem**, gdy uruchomienie przeczytało niezaufaną treść, działania średniego ryzyka wysyłające dane poza Casama pytają o zatwierdzenie, dopóki znów czegoś nie zatwierdzisz. To żądania sieciowe, które wysyłają lub zmieniają dane, narzędzia połączonych aplikacji i pytania do połączonych botów. Czytanie internetu, publikowanie w przestrzeni roboczej i tym podobne nadal działają.
- Sekrety nigdy nie trafiają do modelu. Boty używają symboli zastępczych, takich jak `{{secret:NAME}}`, a Casama wstawia wartość dopiero wtedy, gdy żądanie trafia do hosta, na którego sekret zezwala. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Zabezpieczenie przed pętlą

Bot, który ciągle ponawia to samo, marnuje twój budżet. Oprócz limitów kroków, czasu i budżetu każde uruchomienie ma zabezpieczenie przed pętlą:

- To samo działanie z tymi samymi argumentami po raz trzeci, bez niczego innego pomiędzy, nie jest wykonywane. Bot dostaje informację, że próbował już dwa razy, i ma zmienić podejście albo powiedzieć, co go blokuje. Działania tylko oglądające (odczyty, listy, wyszukiwania, migawki, zrzuty ekranu) są wyłączone, bo normalnie się powtarzają, tak samo jak działanie powtórzone po innej pracy: otwarcie koszyka po każdym dodanym produkcie to postęp, nie pętla.
- Pięć nieudanych kroków z rzędu (błędy, odmowy lub pominięte powtórzenia) kończy uruchomienie. Bot najpierw w kilku linijkach mówi ci, co udało mu się zrobić i co ciągle zawodziło, a ty widzisz komunikat, że zatrzymał się, by oszczędzić twój budżet. **Kontynuuj** zaczyna nowe uruchomienie, które podejmuje od tego miejsca i wie, które kroki zawodziły, więc próbuje inaczej; **Zacznij od nowa** pyta od początku.

## Punkty przywracania jako siatka bezpieczeństwa

Przed poleceniem powłoki, które usuwa dane (takim jak `rm -rf`, `git reset --hard` lub odinstalowanie pakietów), Casama zapisuje punkt przywracania komputera bota. Boty mogą też same tworzyć punkty przywracania przed ryzykowną pracą. Przywrócenie punktu przywracania oddaje pliki komputera w dawnym stanie. Zobacz [Komputery](/guide/computers).

## Ograniczenia

- Aplikacja dodaje zasady działań tylko według kategorii. Zasady dla konkretnego narzędzia pochodzą z **Zawsze zezwalaj**; zasady dla grupy narzędzi lub dokładnych odbiorców wymagają API.
- Na zatwierdzenia nie można odpowiadać z CLI. Użyj aplikacji albo aplikacji AI połączonej przez MCP.
- Punkty przywracania powstają automatycznie tylko przed destrukcyjnymi poleceniami powłoki, nie przed każdym działaniem wysokiego ryzyka.

## Powiązane

- [Boty](/guide/bots)
- [Powiadomienia i uwaga](/guide/attention)
- [Użycie, budżety i plany](/guide/usage)
- [Limity](/guide/limits)
- [Komputery](/guide/computers)
- [Połączenia](/guide/connections)
