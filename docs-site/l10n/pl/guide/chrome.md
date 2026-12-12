# Casama dla Chrome

Casama dla Chrome łączy twoją przeglądarkę z botami Casama. Zapytaj bota o stronę, na której jesteś, wyślij mu rzeczy do zachowania lub opracowania i odpowiadaj na to, czego potrzebują twoje boty, bez otwierania aplikacji. Działa w Chrome oraz w przeglądarkach instalujących z Chrome Web Store (Brave, Arc, Vivaldi, Opera). Jest też dla [Edge i Firefox](#edge-and-firefox).

Czyta stronę tylko wtedy, gdy o to poprosisz: gdy zaczynasz o niej wiadomość, włączysz chip, użyjesz jego menu lub skrótu albo ją zapiszesz. Przełączanie kart tylko aktualizuje chipy o adres i tytuł nowej karty. Nic nie jest czytane w tle i nic nie opuszcza przeglądarki, dopóki nie wyślesz lub nie zapiszesz.

## Instalacja i logowanie

1. Zainstaluj **Casama** z [Chrome Web Store](https://casama.ai/get/chrome) (albo z [Edge Add-ons](https://casama.ai/get/edge) w Microsoft Edge), a potem przypnij go do paska narzędzi z menu z elementem układanki.
2. Otwierają się Ustawienia rozszerzenia. Przeczytaj, co wysyła, i stuknij **Zgadzam się i kontynuuję**.
3. Wybierz, gdzie może czytać strony (zobacz [Dostęp do witryn](#site-access)). Zalecane jest **Na wszystkich witrynach**.
4. Zaloguj się na jeden z trzech sposobów:
   - **Przez aplikację internetową**: w [app.casama.ai](https://app.casama.ai) otwórz **Zaloguj się na innym urządzeniu** i stuknij **Połącz Chrome**. Aplikacja internetowa przekazuje logowanie rozszerzeniu.
   - **Linkiem logowania**: w aplikacji stuknij **Zaloguj się na innym urządzeniu**, skopiuj link i wklej go w rozszerzeniu.
   - **Kodem z e-maila**: wpisz swój adres e-mail, a potem sześciocyfrowy kod.

Żeby użyć serwera hostowanego samodzielnie, stuknij **Zmień** obok serwera przed zalogowaniem i wpisz jego adres. Kolejne konta i serwery możesz dodać później z menu **Konto**, i tam też przełączać przestrzenie robocze.

## Panel boczny

Kliknij przycisk Casama na pasku narzędzi albo naciśnij <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, żeby otworzyć panel boczny. Ma cztery karty.

### Czat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Wybierz na górze bota lub czat grupowy i rozmowę, wpisz tekst i naciśnij <kbd>Enter</kbd>. Przestrzenie robocze możesz też przełączać prosto z nagłówka panelu. Odpowiedź napływa ze zwijaną osią czasu narzędzi (z informacją, z jakiego miejsca na komputerze korzystał bot), bogatymi kartami z danymi na żywo (pogoda, loty z obserwacją cen, noclegi, produkty, paczki, wykresy, tabele, listy kontrolne, zamówienia i więcej) oraz kartami przejęcia kontroli / udostępnienia logowania, sekretów i MCP wprost w czacie. **Zatrzymaj** kończy odpowiedź. Pod odpowiedzią **Kopiuj** ją kopiuje, **Czytaj na głos** ją odtwarza (z przyciskiem Zatrzymaj), a wiadomości możesz **Edytować**, **Wygenerować ponownie**, **Rozgałęzić**, **Usunąć** lub **Zgłosić**. Najedź na wiadomość i kliknij buźkę, żeby zareagować jednym z sześciu emoji; kliknij chip reakcji, żeby ją dodać, albo swój, żeby ją cofnąć (zobacz [Reakcje](/guide/chat#reactions)). Gdy bot korzysta z ekranu komputera w chmurze, nad czatem pojawia się zwijana **Karta ekranu** z animowanym kursorem bota.

Nad polem chipy pokazują, co idzie z twoją wiadomością:

| Chip | Co wysyła | Domyślnie włączony |
|---|---|---|
| **Strona** | Adres i tytuł karty | Tak |
| **Zaznaczenie** | Zaznaczony przez ciebie tekst, do 8000 znaków | Tak |
| **Tekst strony** | Czytelny tekst strony, do 60 000 znaków. W PDF to **Tekst PDF**; w filmie YouTube to **Transkrypcja**, z miejscem, w którym jesteś w filmie | Nie |
| **Zrzut ekranu** | To, co widać na karcie | Nie |

Stuknij chip, żeby włączyć lub wyłączyć go dla tej wiadomości; domyślne zmienisz w Ustawieniach. Gdy zaczniesz pisać, każdy chip pokazuje swój rozmiar, bo długa strona to dużo do czytania dla bota i zużywa więcej kredytów. Chip zaznaczenia pojawia się wtedy też, jeśli coś zaznaczono.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Pliki dodajesz przez **Załącz**, wklejając obraz albo upuszczając pliki lub obrazy ze strony na panel. **Obszar** pozwala przeciągnąć ramkę nad stroną, żeby wysłać tylko tę część. **Mikrofon** zapisuje to, co mówisz (Ustawienia pytają o mikrofon raz).

Pod każdą wysłaną wiadomością **Co wysłano** wymienia dokładnie, co z nią poszło, i linkuje do osi czasu uruchomienia w aplikacji.

Więcej w polu:

- Wpisz **/**, żeby zobaczyć swoje [polecenia strony](#page-commands) i umiejętności bota; wybierz jedno, żeby wypełnić pole.
- Wpisz **@**, żeby wspomnieć połączoną aplikację (`@App`), bota (`@Bot` w czatach grupowych) albo dodać do wiadomości inną otwartą kartę lub grupę kart. Chrome pyta raz o zgodę, żeby Casama widziała tytuły twoich kart; karta jest czytana dopiero, gdy ją wybierzesz.
- **Wskaż** pozwala kliknąć tabelę, przycisk lub część strony, żeby oznaczyć „to”.
- Gdy zaznaczysz tekst, a wbudowany model AI Chrome jest na twoim komputerze, **Na tym komputerze** oferuje Podsumuj, Wyjaśnij i Przetłumacz. Odpowiedź powstaje na twoim komputerze i nic nie jest wysyłane. Bez modelu tych opcji nie ma.
- **Wysyłaj mniej z długich stron** (domyślnie włączone w Ustawieniach) przycina długą stronę, na twoim komputerze, do fragmentów pasujących do pytania, zanim zostanie wysłana. „Co wysłano” mówi, kiedy to zrobiono.

**Rozmowa** na górze zaczyna rozmowę na żywo z botem, gdy patrzysz na stronę. Bot zna adres i tytuł strony (gdy chip Strona jest włączony), a to, co zostało powiedziane, jest zapisywane w rozmowie po rozłączeniu.

Gdy wracasz na stronę, o której rozmawiano lub którą zaznaczano, **Ta strona wcześniej** o tym informuje. Stuknij **Pokaż**, żeby wyświetlić te czaty i zaznaczenia; dopiero wtedy panel pyta twój serwer.

### Skrzynka

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtruj przez **Wszystkie**, **Czeka na ciebie**, **Podsumowania** lub **Aktualności**. Na górze jest dzisiejsze podsumowanie, a pod nim wszystko, co na ciebie czeka: prośby o przejęcie kontroli (z **Udostępnij logowanie**), kroki czekające na zatwierdzenie (z zredagowanymi podglądami argumentów i plakietkami miejsca na komputerze — **Zatwierdź**, **Odrzuć** lub **Zawsze zezwalaj**), sekrety, o które poprosiły boty, propozycje umiejętności, sugestie (z terminem ważności i **Nie sugeruj ponownie**), aktualności ze stanem przeczytania oraz trwające uruchomienia z **Zatrzymaj**. Plakietka na przycisku paska narzędzi liczy to, co czeka.

### Biblioteka

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Zapisz stronę w [Bibliotece](/guide/library) jako **Markdown**, **PDF** lub **Zrzut ekranu**, do projektu, jeśli jakiś wybierzesz. PDF to czysta, czytelna kopia tekstu strony; obrazy zostają linkami. Przeglądaj swoje dzieła przez wyszukiwanie, filtry rodzaju (**Obrazy**, **Dokumenty**, **Notatki**, **Pliki**), miniatury okładek, usuwanie i otwieranie zadań, które można odhaczać na miejscu. Niżej wyślij stronę do bota: **Dodaj stronę do wiedzy**, **Dodaj całą witrynę** lub **Utwórz zadanie**. Zapisy zrobione offline czekają i idą po powrocie online.

### Więcej

**Ta strona:** **Przetłumacz stronę** (na miejscu, na twoim komputerze, gdy Chrome potrafi; w przeciwnym razie tłumaczy ją bot na czacie), **Przeczytaj stronę na głos** głosem twojego komputera, **Obserwuj część tej strony** (kliknij fragment, na przykład cenę, a bot powie, gdy się zmieni; twój serwer sprawdza publiczne strony, bez twoich plików cookie, więc strony za logowaniem nie da się tak obserwować; obserwacja kończy się sama po 90 dniach, możesz mieć do 25 naraz, a te utworzone przez ciebie możesz wstrzymać lub zakończyć z obserwacji bota), **Przeczytaj to dla mnie później** (bot streści to w następnym podsumowaniu) i **Wyślij te karty** (grupa kart, w której jesteś, albo karty tego okna idą z następną wiadomością).

Niżej: przeszukuj swoje rozmowy, uruchamiaj lub wstrzymuj rutyny, oglądaj komputer bota w chmurze (**Podgląd na żywo**: **Obserwuj** tutaj, **Wysuń** do małego okna z opcjonalnym wideo WebRTC na żywo na komputerach albo **Przejmij kontrolę w Casama**), sprawdzaj kredyty, odliczanie dziennego limitu, jednoklikowe **Użyj resetu**, godziny komputera i połączone własne klucze dostawców oraz otwieraj Ustawienia.

**Nagrywaj** w polu czatu nagrywa kartę, na której jesteś, wraz z dźwiękiem, do dwóch minut (naciśnij ponownie, żeby zatrzymać). Chrome pokazuje, że karta jest udostępniana, gdy nagrywa; wideo idzie z następną wiadomością. Zamknięcie panelu zatrzymuje nagrywanie.

## Na stronach

Przy dostępie do wszystkich witryn lub wybranych Casama może dodać do stron kilka rzeczy. Każda ma własny przełącznik w Ustawieniach, w sekcji **Na stronach**, i żadna niczego nie czyta, dopóki jej nie stukniesz.

- **Pasek zaznaczenia** (wyłączony, dopóki go nie włączysz): zaznacz tekst, a mały pasek oferuje Zapytaj, Wyjaśnij, Podsumuj, Przetłumacz, Zaznacz i twoje pierwsze polecenia strony.
- **Przycisk pisania** (wyłączony, dopóki go nie włączysz): w polu tekstowym okrągły przycisk **C** oferuje Napisz, Przepisz, Skróć i Odpowiedz moim głosem. Tekst bota trafia do pola, żebyś go sprawdził i sam wysłał. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> w polu tekstowym robi to samo.
- **Pomocniki witryn**: na filmach YouTube (streszczenie, rozdziały), w wątkach Gmail (streszczenie, szkic odpowiedzi), w pull requestach i zgłoszeniach GitHub (streszczenie, uwagi do przeglądu), w wynikach wyszukiwania (odpowiedź), w długich wątkach na X, LinkedIn i Reddit oraz na stronach zakupowych (porównanie, obserwowanie ceny). Jeśli witryna zmieni stronę tak, że pomocnik nie znajdzie swojego miejsca, ukrywa się.
- **Zaznaczenia**: **Zaznacz** na pasku zaznaczenia zachowuje tekst. Pokazuje się ponownie przy następnej wizycie, a twoje boty mogą go znaleźć, gdy zapytasz o coś przeczytanego.

## Polecenia strony

Zapisane prompty uruchamiane przez **/** w panelu, takie jak „tldr: Podsumuj tę stronę w trzech punktach dla mojego zespołu”. Dodajesz i usuwasz je w Ustawieniach, w sekcji **Polecenia strony**. Są przechowywane na twoim koncie, więc mają je wszystkie przeglądarki, w których się zalogujesz.

Menu prawego przycisku ma też **Wyślij plik z tego linku na komputer bota** (tylko pliki publiczne, na własny komputer bota), **Przeczytaj to dla mnie (w moim następnym podsumowaniu)** i **Obserwuj część tej strony pod kątem zmian**.

## Prawy przycisk, skróty i pasek adresu

Kliknij prawym przyciskiem zaznaczenie, link, obraz lub stronę, żeby zobaczyć działania **Casama**: zapytaj, wyjaśnij, podsumuj, przetłumacz lub przepisz zaznaczenie; zapamiętaj je; zapisz notatkę, link, obraz lub stronę w Bibliotece; dodaj stronę do wiedzy bota; utwórz zadanie.

| Skrót | Co robi |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Otwiera panel boczny |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Pyta o zaznaczenie |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Zrzut ekranu fragmentu strony |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Zapisuje stronę w Bibliotece |

Zmienisz je w `chrome://extensions/shortcuts`.

W pasku adresu wpisz `ca`, spację, a potem pytanie, żeby zapytać ostatnio używanego bota.

## Powiadomienia

Gdy bot cię potrzebuje albo skończy, Chrome pokazuje powiadomienie. Zatwierdzenie ma przyciski **Zatwierdź** i **Odrzuć** wprost na nim; kliknij gdziekolwiek indziej, żeby otworzyć panel. Powiadomienia wyłączysz w Ustawieniach rozszerzenia. Twoja przeglądarka pojawia się na liście urządzeń w Ustawieniach, gdzie **Wyloguj wszędzie** wylogowuje wszystkie przeglądarki i urządzenia naraz.

## Dostęp do witryn

Chrome pozwala rozszerzeniu czytać kartę tylko za twoją zgodą. Wybierz w Ustawieniach:

- **Na wszystkich witrynach** (zalecane): panel podąża za tobą z karty na kartę i może czytać kartę, na której jesteś, gdy o to poprosisz.
- **Na wybranych witrynach**: to samo, ale tylko na witrynach z twojej listy.
- **Po kliknięciu**: rozszerzenie może czytać kartę dopiero po kliknięciu jego przycisku albo użyciu jego menu lub skrótu. Gdy nie może, panel pokazuje **Zezwól na tej witrynie**.

Cokolwiek wybierzesz, czyta tylko wtedy, gdy o to poprosisz.

## Strony, których nigdy nie czyta

- Własne strony Casama, w tym adres twojego własnego serwera, jeśli hostujesz samodzielnie.
- Każda strona z polem hasła lub karty. Zrzuty ekranu i zapisy też je pomijają.
- Domyślnie witryny bankowe i płatnicze, zdrowotne, menedżerów haseł i dokumentów tożsamości.
- Witryny z twojej **listy zakazanych** w Ustawieniach, po jednej w wierszu.

Na nich chipy mówią, dlaczego nic nie jest wysyłane.

## Prywatność

To, co wyślesz, staje się częścią rozmowy na twoim serwerze Casama, jak każda wiadomość. Rozszerzenie trzyma twoje logowanie i ustawienia tylko w tej przeglądarce i nigdy nie synchronizuje ich z innymi komputerami. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy) i [politykę prywatności](https://casama.ai/privacy#chrome).

## Boty w twojej przeglądarce

Wybrane boty mogą otwierać strony i działać w tej przeglądarce, w której jesteś już zalogowany do swoich witryn, więc nigdy nie potrzebują twoich haseł.

**Sparuj ją.** W panelu otwórz **Więcej**, wybierz boty w sekcji **Twoja przeglądarka** i naciśnij **Pozwól botom używać tej przeglądarki**. Przeglądarka pojawia się wtedy w aplikacji w Ustawieniach, Połączenia urządzeń, gdzie możesz też ją rozparować. Właściciel przestrzeni roboczej może to wyłączyć dla wszystkich w jej ustawieniach.

**Której przeglądarki używa bot.** Czat zaczęty z rozszerzenia używa twojej przeglądarki, gdy jest online; inne czaty używają komputera bota. Powiedz „w mojej przeglądarce”, żeby poprosić o twoją. Rutynę lub obserwację strony można ustawić tak, żeby używała twojej przeglądarki i czekała na nią (albo używała komputera bota), gdy jest offline. Tylko osoba, która utworzyła rutynę, może skierować ją na własną przeglądarkę: jeśli edytuje ją ktoś inny, wraca na komputer bota. Obserwacja strony działa sama, więc czyta tylko witryny ustawione na **Zawsze zezwalaj** i nigdy nie pyta.

**Co widzisz.**

- Każdy bot pracuje we własnej grupie kart, nazwanej jego imieniem, zwykle zwiniętej, gdy przeglądasz. Widzi wyłącznie karty z tej grupy: przeciągnij kartę do niej, żeby ją udostępnić, i z niej, żeby ją odebrać.
- Karta, w której pracuje bot, ma kolorową ramkę i baner z **Zatrzymaj**.
- Chrome pokazuje pasek z informacją, że Casama zaczęła debugować tę przeglądarkę. Tak boty klikają i piszą. Jego **Anuluj** też zatrzymuje bota.
- Karta **Więcej** panelu wymienia kroki każdego bota na bieżąco, z **Zatrzymaj**.

**Przejęcie kontroli.** Kliknij lub pisz w karcie, a bot wstrzymuje się („Przejęto kontrolę”). Naciśnij **Oddaj kontrolę** w banerze lub panelu, gdy skończysz.

**O co pyta najpierw.** Małe okno Casama (i powiadomienie) pyta, zanim:

- bot użyje witryny po raz pierwszy: **Zezwól jednorazowo**, **Zawsze zezwalaj** lub **Nigdy**;
- kliknie coś, co wysyła, usuwa, publikuje, udostępnia lub loguje, albo klawisz Enter w formularzu, który to robi;
- naciśnie Enter (albo Ctrl lub Cmd z Enter) w polu tekstowym poza polem wyszukiwania, ponieważ pola czatu i komentarzy w ten sposób wysyłają;
- wpisze tekst przeczytany na jednej witrynie na innej witrynie;
- umieści plik w polu przesyłania na stronie.

Brak odpowiedzi w ciągu 5 minut liczy się jak odmowa.

**Czego boty nigdy nie robią.** Zakupy, zmiany haseł, pola haseł, numery kart i jednorazowe kody są przekazywane tobie: bot się zatrzymuje i mówi, co zostało. Własne strony Casama są zawsze wyłączone, więc bot nie może zatwierdzać własnych kroków. Witryny bankowe i płatnicze, zdrowotne, menedżerów haseł i dokumentów tożsamości też są wyłączone; możesz pozwolić botom prosić o użycie danego rodzaju w **Ustawieniach**, w sekcji **Twoja przeglądarka**, gdzie wskażesz też witryny, z których mogą korzystać bez pytania, i takie, z których nigdy. Twoja lista zakazanych obejmuje też boty. Tekst, który strona ukrywa przed ludźmi (niewidoczny, poza stroną, malutki), jest pomijany w tym, co czyta bot.

**Co jeszcze potrafi.** Czytać stronę, wypełniać formularze (z O tobie, pamięci lub pliku), kopiować tabele do CSV, pobierać pliki z twoim logowaniem do Biblioteki, wkładać pliki z Biblioteki do pól przesyłania, odpowiadać na okna dialogowe strony oraz, dla programistów, czytać konsolę karty i żądania sieciowe.

**Zatrzymanie.** Każda z tych rzeczy natychmiast zatrzymuje pracę bota w twojej przeglądarce i anuluje jego zadanie: **Zatrzymaj** w banerze, **Zatrzymaj** w panelu, **Anuluj** w Chrome, zamknięcie grupy kart bota albo rozparowanie. Jeśli przeglądarka straci połączenie, trwający krok się kończy, a bot działa dalej po powrocie.

**Naucz, pokazując.** W sekcji **Twoja przeglądarka** wybierz bota, naciśnij **Naucz na tej karcie** i wykonaj zadanie raz. Casama zapisuje strony, które otwierasz (po adresie), to, co klikasz i co wpisujesz (nigdy haseł), i tworzy umiejętność; **Zapisz umiejętność** ją zachowuje. Kroki odtwarzają się w twojej przeglądarce bez modelu.

**Dla administratorów.** Zasady przedsiębiorstwa Chrome mogą ustawiać `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` i `ExtensionDisabled` dla Casama dla Chrome.

Wstrzyknięcie promptu: strona może próbować namówić bota do czegoś. Powyższe pytania, filtr ukrytego tekstu i zablokowane miejsca bardzo to utrudniają, ale nie uniemożliwiają, więc miej oko na to, co bot robi na ważnych witrynach.

## Ta przeglądarka jako urządzenie

Dozwolone boty mogą zapytać tę przeglądarkę o kilka rzeczy z dowolnego miejsca: z Telegram, z telefonu, z rutyny. Każda jest wyłączona, dopóki jej nie włączysz w **Ustawieniach**, w sekcji **Ta przeglądarka jako urządzenie**, a Chrome prosi wtedy o zgodę.

- **Karta na wierzchu:** dla „na co patrzę?”. Jej adres, tytuł, twoje zaznaczenie i, przy dostępie do witryn, jej tekst. Czytane tylko wtedy, gdy zapyta bot, nigdy nie przechowywane. Szybkie pytanie aplikacji na komputer w Windows i Linux też z tego korzysta, żeby wiedzieć, na której karcie jesteś.
- **Historia i zakładki:** dla „artykułu z zeszłego tygodnia”. Idą tylko strony pasujące do wyszukiwania, najwyżej 50; nigdy nie przechowywane.
- **Uruchamianie rutyn:** rutyna może startować, gdy otworzysz witrynę wskazaną w rutynie, zakończy się pobieranie albo dodasz zakładkę. Wysyłane są tylko te zdarzenia i tylko wtedy, gdy uruchamia się na nich twoja rutyna. Witryny bankowe, zdrowotne, menedżery haseł i witryny urzędowe, a także własne strony Casama, nigdy nie uruchamiają rutyn.
- **Podsumowanie aktywności:** minuty na witrynę na godzinę (tylko nazwy witryn, nigdy strony ani tytuły) do podsumowań na koniec dnia. Przechowywane przez 30 dni.

Które boty mogą pytać, wskazuje aplikacja w Ustawieniach, Połączenia urządzeń, gdzie możesz zatrzymać pytanie bota. **Tylko prywatne modele** wysyła to, co ta przeglądarka udostępnia, i treść stron wysłaną z panelu, wyłącznie do botów, których wszystkie modele działają prywatnie; w przeciwnym razie odpowiada wbudowany model Chrome na tym komputerze, gdzie może („Nic nie wysłano”), albo nic nie jest wysyłane.

**Wprowadź zakładki** jednorazowo wkłada twoje zakładki (i listę czytelniczą) do wiedzy bota jako jedną listę tytułów i adresów. Potem nic się nie synchronizuje.

**Notatki ze spotkania z napisów**, tam gdzie twoja przestrzeń robocza je ma: podczas rozmowy w Google Meet otwórz kartę **Więcej** w panelu i naciśnij **Rób notatki z napisów**, po uprzedzeniu pozostałych (jest notatka do wklejenia na czacie Meet). Na ekranie widać baner, dopóki trwa. Najpierw włącz napisy w Meet: notatki powstają z nich, a dźwięk nie jest nagrywany. **Zatrzymaj i napisz notatki** wysyła transkrypcję do bota; **Zatrzymaj bez wysyłania** nie wysyła nic. Nagrywanie tego, co mówią inni, może wymagać ich zgody, zależnie od miejsca, w którym jesteś.

## Agenci kodujący w twojej przeglądarce

Gdy bot uruchamia Claude Code lub Codex na twoim komputerze, a ta przeglądarka jest sparowana i wpuszcza tego bota, agent kodujący może otwierać strony w twojej przeglądarce, żeby sprawdzić swoją pracę, także adresy lokalne, takie jak `http://localhost:3000`. Pracuje w grupie kart bota, według tych samych zasad co bot: te same pytania, zablokowane witryny i Zatrzymaj. Jego dostęp kończy się razem z zadaniem bota.

## Edge i Firefox

**Edge**: zainstaluj **Casama** z [Edge Add-ons](https://casama.ai/get/edge). To to samo rozszerzenie, z panelem bocznym i wszystkim, co opisuje ta strona. Dwie różnice: Edge nie ma usługi push dla rozszerzeń, więc powiadomienia o zatwierdzeniach przychodzą w ciągu minuty, a nie od razu, a inne wiadomości (wynik rutyny, wiadomość od bota) pokazują się w panelu i na plakietce paska narzędzi bez powiadomienia; a szybkie odpowiedzi na twoim komputerze używają wbudowanego modelu Edge, jeśli twój Edge go ma.

**Firefox** (140 lub nowszy): zainstaluj **Casama** z Firefox Add-ons. Obejmuje pytanie o strony, zapisywanie, polecenia strony, menu prawego przycisku, skróty i Skrzynkę. Nie ma [botów w twojej przeglądarce](#bots-in-your-browser) (Firefox nie ma do tego interfejsu), [tej przeglądarki jako urządzenia](#this-browser-as-a-device), nagrywania karty, notatek ze spotkań ani pomocników [na stronach](#on-pages) (pasek zaznaczenia, przycisk pisania, pomocniki witryn i zaznaczenia): Firefox nie potrafi utrzymać logowania rozszerzenia poza zasięgiem skryptów działających na stronach. Ponadto:

- Panel to pasek boczny Firefox. Otwiera go przycisk na pasku narzędzi i <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>.
- Zaloguj się linkiem logowania albo kodem z e-maila. Nie ma kroku **Połącz Chrome**: Firefox nie pozwala stronie internetowej przekazać rozszerzeniu logowania.
- Powiadomienia o zatwierdzeniach nie mają przycisków **Zatwierdź** i **Odrzuć**. Kliknięcie otwiera zatwierdzenie w aplikacji internetowej, a same powiadomienia przychodzą w ciągu minuty. Inne wiadomości pokazują się na pasku bocznym i na plakietce.
- **Czytaj na głos** odtwarza się na pasku bocznym, więc przestaje, gdy go zamkniesz.
- Przy instalacji Firefox pokazuje, co rozszerzenie wysyła do twojego serwera Casama: twoje logowanie, twoje wiadomości i treść stron, które wysyłasz. Wprowadzenie zakładek pyta osobno.

