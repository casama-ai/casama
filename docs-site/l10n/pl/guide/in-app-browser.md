# Przeglądarka, z której twoje boty mogą korzystać na telefonie, Macu lub komputerze z systemem Linux

Twoje boty już przeglądają internet na własnym komputerze. Na telefonie iPhone, iPadzie, Androidzie, Macu (macOS 14 i nowszy) oraz w systemie Linux (z WebKitGTK 4.1, wersja 2.40 lub nowsza) mogą też używać małej przeglądarki wewnątrz Casama, gdy na to patrzysz.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Kiedy jest używana

Przy zwykłym wyszukiwaniu informacji i rutynach w tle boty nadal korzystają z własnego komputera, żeby pracować, gdy ty zajmujesz się czymś innym. Casama używa przeglądarki twojego urządzenia albo ją proponuje, gdy to pomaga:

- **Prosisz o to.** Powiedz „otwórz booking.com na moim telefonie”, „na moim Macu”, „na moim komputerze” albo „tutaj”.
- **Witryna wymaga twojego logowania albo blokuje komputer bota.** Casama pokazuje w czacie kartę **Wybór przeglądarki**: **Na tym telefonie / Na tym Macu / Na tym komputerze**, **W twoim Chrome** (jeśli Casama dla Chrome jest online) albo **Na komputerze bota**, z opcją **Zapamiętaj dla tej witryny**. Nawet gdy witryna używa strony blokady, której Casama nie rozpoznała automatycznie, bot pokazuje tę kartę, żebyś mógł zdecydować.
- **Witryna zapamiętana dla tego urządzenia.** Gdy wybierzesz „Zapamiętaj dla tej witryny” (albo dodasz witrynę w Ustawieniach), twoje boty otwierają ją tam od razu, bez pytania.
- **Wybrano „Zawsze to urządzenie”.** Wtedy każda strona, którą bot otwiera w otwartym przez ciebie czacie, trafia do tej przeglądarki, więc widzisz wszystko, co robi. Jego własny komputer jest używany tylko na twoją prośbę, do rzeczy, których ta przeglądarka nie potrafi, albo gdy nie ma cię w czacie (rutyny działają tam dalej).

## Przycisk przeglądarki

**Przycisk z globusem** jest na górnym pasku czatu bota, obok przycisku rozmowy, wszędzie tam, gdzie przeglądarka tego urządzenia jest gotowa. Dotknij go, aby otworzyć przeglądarkę: stronę, której używa bot, albo twoje własne przeglądanie z polem adresu. Przytrzymaj go (na komputerze kliknij prawym przyciskiem), aby wybrać **Boty przeglądają tutaj**, czyli ten sam przełącznik co **Zawsze to urządzenie** w Ustawieniach. Gdy jest włączony, przycisk jest podświetlony.

Jeśli masz ten sam czat otwarty na kilku urządzeniach (na przykład na telefonie i na Macu lub komputerze z systemem Linux), Casama otwiera wbudowaną przeglądarkę na urządzeniu, z którego wysłano ostatnią wiadomość.

## Konfiguracja i ustawienia

Nie ma ręcznego parowania: po zalogowaniu na obsługiwanym telefonie, Macu lub komputerze z systemem Linux przeglądarka jest gotowa dla wszystkich twoich botów. Możesz ją dostosować w dowolnej chwili w **Ustawienia → Połączenia urządzenia → Przeglądarka na tym telefonie** (albo **Przeglądarka na tym Macu** / **Przeglądarka na tym komputerze**):

- **Gdy bot potrzebuje przeglądarki:** **Zawsze to urządzenie**, **Pytaj, gdy to pomaga** (domyślnie), **Zawsze komputer bota** albo **Preferuj to urządzenie** (tylko logowania i zablokowane witryny).
- **Boty, które mogą z niej korzystać:** **Wszystkie twoje boty** (domyślnie) albo wyłącz tę opcję, aby wybrać pojedyncze boty.
- **Witryny:** podgląd i usuwanie zapamiętanych witryn (**Zawsze**, **Komputer bota (nie pytaj)** lub **Nigdy**).
- **Zaloguj się w witrynie:** otwórz witrynę samodzielnie, zaloguj się i dotknij **Pozwól moim botom korzystać z tej witryny**. Nic, co przeglądasz samodzielnie, nie jest nigdzie wysyłane.
- **Wyczyść dane przeglądania:** wylogowuje tę przeglądarkę ze wszystkich witryn.

## Gdy bot tam pracuje

- Na telefonach i w wąskich oknach strona pojawia się w małej karcie w czacie; dotknij jej, aby zobaczyć pełny widok. Na szerokich ekranach (tablety, Mac i Linux) przeglądarka otwiera się w panelu bocznym obok czatu z przyciskami ikon **Przejmij kontrolę**, **Oddaj kontrolę** i **Zatrzymaj**.
- Gdy bot steruje stroną, świecąca ramka w kolorze marki otacza stronę, a kursor bota pokazuje, gdzie klika i pisze. Gdy bot zatrzymuje się, aby o coś zapytać lub oddać kontrolę, ramka zmienia kolor na stały bursztynowy. (Przy włączonym ograniczeniu ruchu ramka się nie animuje.)
- **Dotknij strony lub kliknij ją, a bot się zatrzyma.** Gdy skończysz, dotknij **Oddaj kontrolę**.
- Przed krokiem, który coś wysyła, publikuje, usuwa, udostępnia lub loguje, bot pyta o zgodę. Gdy w wiadomości poprosisz go o założenie konta lub zalogowanie („zarejestruj mnie na sitegpt.ai”), liczy się to jako twoje „tak” dla przycisku rejestracji lub logowania na otwartej dla ciebie witrynie, tylko w tym jednym uruchomieniu; wszystko inne nadal wymaga pytania.
- **Logowanie:** gdy witryna prosi o login, bot pokazuje kartę logowania z opcjami **Zaloguj się na stronie** (przejmujesz kontrolę i wpisujesz dane samodzielnie) lub **Udostępnij login** (zapisany w sejfie dla tego bota i tej witryny, żeby Casama wpisywała go tylko na hoście tej witryny; bot nigdy nie widzi hasła). Google, Apple, Microsoft i PayPal zawsze każą ci zalogować się samodzielnie na stronie.
- Zakupy i zmiany haseł kończysz samodzielnie: bot zatrzymuje się i mówi, co zostało do zrobienia.
- Numery kart wpisujesz samodzielnie. **Kody z e-maila:** gdy witryna wysyła jednorazowy kod e-mailem, kiedy bot zakłada dla ciebie konto, bot może go znaleźć we własnej skrzynce, w twoim połączonym Gmailu lub Outlooku albo w kodzie wpisanym przez ciebie w czacie. Casama wpisuje go w witrynie, która go wysłała, jeden raz, podczas tego uruchomienia; nigdy nie trafia on do innej witryny, a bot go nie widzi. Każde inne pole z kodem wypełniasz samodzielnie.
- **Twoja kolej:** gdy jakiś krok wymaga ciebie, bot najpierw pisze w czacie, co zrobić (na przykład „Wpisz kod z e-maila w pole, a potem dotknij Oddaj kontrolę”), strona pokazuje tę samą linijkę, a bot czeka na **Oddaj kontrolę**. Każde pole prosi o wypełnienie tylko raz.
- Bot nigdy nie widzi haseł, numerów kart ani kodów. W jego odpowiedziach e-mail i telefon twojego konta pojawiają się jako „twój e-mail” i „twój telefon”.
- **Zatrzymaj** kończy to natychmiast.

## Warto wiedzieć

- **Telefony:** działa, gdy ten czat jest otwarty na ekranie, i nie pozwala ekranowi telefonu zgasnąć, dopóki bot pracuje. Jeśli połączenie na chwilę zniknie albo na moment przełączysz się gdzie indziej, Casama czeka do 30 sekund, aż urządzenie wróci, zanim przerwie pracę.
- **Mac i Linux:** działa, dopóki okno Casama jest otwarte, nawet gdy jest za inną aplikacją. Zamknięcie lub zminimalizowanie okna albo zakończenie aplikacji to zatrzymuje. Mac wymaga **macOS 14 lub nowszego**; Linux używa zainstalowanego w systemie **WebKitGTK 4.1 (2.40 lub nowszego)**, a bez niego aplikacja i tak uruchamia się normalnie (w Ustawienia → Połączenia urządzenia jest polecenie instalacji dla twojej dystrybucji, jeśli pakietu brakuje). W Linuksie z X11 aktywna strona pokazuje się w oknie z natywnym kursorem; w Waylandzie widok pokazuje zrzuty ekranu na żywo i otwiera osobne okno, gdy przejmujesz kontrolę lub się logujesz.
- **Windows:** użyj [Casama dla Chrome](/guide/chrome), aby korzystać z własnej, zalogowanej przeglądarki.
- Logowania zostają w osobnym magazynie ciasteczek Casama na twoim urządzeniu; logowania z Safari i Chrome nie są udostępniane.
- Witryny bankowe, zdrowotne, menedżerów haseł i dokumentów tożsamości są wyłączone, dopóki nie włączysz danego rodzaju, a wtedy każda wizyta wymaga pytania.
- Wylogowanie automatycznie usuwa powiązanie z twoim urządzeniem. Administratorzy przestrzeni roboczej mogą wyłączyć tę funkcję w **Ustawienia przestrzeni roboczej → Prywatność**.

## Powiązane

- [Komputery](/guide/computers)
- [Twój własny komputer](/guide/companion)
- [Casama dla Chrome](/guide/chrome)
- [Prywatność i bezpieczeństwo](/guide/privacy)
