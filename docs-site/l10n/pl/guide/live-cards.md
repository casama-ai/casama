# Karty na żywo: pogoda, ceny i więcej

Zapytaj bota o pogodę, cenę, kurs wymiany albo godzinę gdzieś na świecie, a odpowie **kartą z prawdziwymi danymi** i jednym zdaniem, a nie akapitem poskładanym z wyników wyszukiwania. Każda karta mówi, skąd pochodzą jej liczby i z kiedy, a gdy na nią patrzysz, sama się aktualizuje.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Co boty pokazują jako karty

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Pytasz o | Dostajesz |
|---|---|
| Pogodę teraz, dziś, jutro, w wybrany dzień tygodnia lub na cały tydzień | Kartę pogody z aktualnym niebem, kolejnymi godzinami, szansą na deszcz, wiatrem, UV i zachodem słońca; przełączasz między Teraz, Dziś, Jutro i 7 dni |
| Jakość powietrza, wschód i zachód słońca, księżyc | Jakość powietrza z przedziałem i zanieczyszczeniami; kartę słońca i księżyca ze złotą godziną i fazą księżyca |
| Ostrzeżenia pogodowe (USA) | Obowiązujące alerty wraz ze wskazówkami, co robić |
| Akcje, indeks lub moneta (AAPL, PSEi, Bitcoin) | Kartę ceny z wykresem, po którym możesz przesuwać palec, z zakresami od 1 dnia do 5 lat oraz zakresem dnia i roku; kilka naraz tworzy listę obserwowanych |
| Liderzy rynku, rynek dzisiaj | Największe wzrosty, spadki i najaktywniejsze; główne indeksy, złoto, ropę i bitcoina |
| Wymianę walut (USD na PHP) | Przelicznik, do którego możesz wpisywać wartości i zamieniać waluty miejscami, z 30-dniowym trendem |
| Godzinę w innych miejscach albo godzinę spotkania w różnych strefach | Zegar światowy, który cały czas tyka |
| Święta państwowe | Najbliższe, z oznaczonymi długimi weekendami |
| Trzęsienia ziemi, tajfuny i burze | Mapę i listę, od najbliższych |
| Słowo, osobę, miejsce lub rzecz | Kartę słownikową (z wymową) lub streszczenie z encyklopedii |
| Książkę | Okładkę, autora, rok i ocenę |
| Ceny lotów w wybranych terminach („najtańszy lot z Manili do Tokio 12–19 marca”) | Kartę taryf z prawdziwymi cenami, liniami lotniczymi, godzinami i przesiadkami; pasek dni wokół twojej daty; sortowanie i filtry (najtańsze, najszybsze, bezpośrednie, pora dnia, linia lotnicza, bagaż w cenie); dotknij taryfy, aby zobaczyć każdy lot i przesiadkę; **Zarezerwuj** otwiera stronę rezerwacji |
| Najtańszy dzień na lot („kiedy najtaniej do Tokio w marcu?”) | Kalendarz miesiąca z najniższą ceną na każdy dzień, oznaczoną jako niska, zwykła lub wysoka; dotknij dnia, aby zobaczyć taryfy |
| Dokąd lecieć („dokąd mogę polecieć z Manili za mniej niż ₱8000 w marcu?”, „najtańsze miejsca w Japonii”) | Mapę i listę najtańszych miejsc, jedna taryfa na miasto; dotknij miejsca, aby zobaczyć jego terminy |
| Jedną opcję w całości („opowiedz mi o drugiej”) | Każdy lot, przesiadki między nimi, bagaże i wszystko, na co warto zwrócić uwagę |
| Kupić teraz czy poczekać („czy to dobra cena na Manilę–Tokio w marcu?”) | Kartę trendu cen: najtańsza taryfa teraz, zwykły zakres Google Flights dla tej podróży z miejscem, w którym leży dzisiejsza cena, oraz jak cena się zmieniała. Liczy się jako jedno wyszukiwanie w Google Flights |
| Twoje obserwowane ceny („jak tam moje obserwowane ceny?”) | Każdą obserwowaną podróż, hotel lub produkt z ceną teraz, zmianami, ceną docelową i datą końca |
| Noclegi („hotele na Shinjuku od 12 do 15 marca poniżej ₱8000”) | Kartę noclegów z prawdziwymi cenami z wielu serwisów rezerwacyjnych: zdjęcie, gwiazdki, ocena gości, odległość, najtańszy serwis i jego warunki; sortowanie i filtry (najtańsze, najlepiej oceniane, najbliższe, bezpłatne odwołanie, śniadanie), mapę z pinezkami cen oraz porównanie do czterech ofert obok siebie |
| Jeden hotel („ile kosztuje Hotel Gracery od 12 do 15 marca?”, „opowiedz mi o drugim”) | Cenę tego hotelu w każdym serwisie rezerwacyjnym z jej warunkami (bezpłatne odwołanie, śniadanie, płatność w hotelu), udogodnienia i mapę. Poproś o zdjęcia, opinie albo o to, co jest w pobliżu, a zostanie dodana strona Google na ten temat, co liczy się jako jedno wyszukiwanie Google |
| Kiedy jechać („kiedy w Tokio jest najtaniej?”) | Ceny hoteli według miesięcy dla 3, 4 i 5 gwiazdek, z zaznaczonym najtańszym miesiącem. To prognoza, a nie ceny na żywo |
| Rzeczy do kupienia („bezprzewodowe słuchawki do ₱2000”) | Kartę produktów ze sklepów w twoim kraju: obraz, cena, ewentualna zniżka, ocena i sklep; sortowanie i filtrowanie według sklepu; porównanie do czterech |
| Gdzie jest najtaniej („gdzie najtaniej kupię trzeci?”) | Jeden produkt z ceną, kosztem dostawy i sumą w każdym sklepie, od najniższej, z opisem tego, co to jest, i opiniami kupujących |
| Rezerwację noclegu lub zakup czegoś („zarezerwuj drugi” albo **Zarezerwuj dla mnie** na karcie hotelu, **Kup dla mnie** na karcie produktu) | Zanim cokolwiek zostanie zapłacone, pojawia się karta **Sprawdź przed zapłatą** z opisem, sprzedawcą, datami lub ilością i sumą. Nic nie jest płacone, dopóki nie dotkniesz **Potwierdź**; **Zmień** lub **Anuluj** to zatrzymuje. Potem bot robi rezerwację lub zakup w swojej przeglądarce |
| Rezerwację lub zamówienie, które bot zrobił, albo e-mail z potwierdzeniem, który przeczytał | Kartę **Twoja rezerwacja** (serwis, zameldowanie i wymeldowanie, numer potwierdzenia do skopiowania, ile zapłacono) albo kartę zamówienia z numerem i statusem: zamówione, wysłane, w doręczeniu, doręczone |
| Numer przesyłki | Gdzie jest przesyłka, z DHL lub serwisu śledzenia, jeśli serwer je ma; w przeciwnym razie przyciski **Śledź w …** do strony samego przewoźnika, którą bot może też otworzyć w przeglądarce swojego komputera i przeczytać dla ciebie |
| Wyniki i tabele (NBA, EPL, LaLiga, F1 i inne) | Dzisiejsze mecze z wynikami na żywo albo tabelę |
| Link do przepisu, produktu, filmu lub wydarzenia | Kartę zbudowaną z danych samej strony: prawdziwe składniki przepisu skalują się do wybranej liczby porcji |

Boty robią też karty z tego, co wiedzą lub znalazły: przepisy, porównania, plusy i minusy, kroki, osie czasu, kalkulatory kredytu, oszczędności, napiwków i jednostek, kostki i losowania, tłumaczenia, kontakty, quizy, etykiety wartości odżywczych i odliczania. Takie karty mają napis **Napisane przez bota; może być błędne**, chyba że podają swoje źródło.

Poproś o **poranne podsumowanie** lub **podróż w skrócie**, a kilka kart zbierze się w jednej siatce. Twoje codzienne poranne podsumowanie zaczyna się od takiej siatki.

Jeśli wskażesz konkretną witrynę albo poprosisz bota o użycie twojej własnej przeglądarki (na przykład „przez Google Flights” albo „otwórz to w mojej przeglądarce”), bot zrobi to, o co prosisz, zamiast podstawiać kartę na żywo.

## Co możesz zrobić z kartą

- **Odśwież:** karty na ekranie aktualizują się same (pogoda co pół godziny, ceny co minutę, gdy giełdy są otwarte). Dotknij przycisku odświeżania, aby od razu dostać najnowsze dane. To nie angażuje bota ani twoich kredytów.
- **Inne widoki:** dotknij Dziś, Jutro lub 7 dni na karcie pogody albo 1D do 5Y na cenie.
- **Menu ⋯:** przypnij kartę do widżetów (będzie tam sama się aktualizować), skopiuj ją jako tekst, udostępnij jako obraz albo zgłoś błędne dane.

**Ceny lotów** pochodzą najpierw z Kiwi.com, a z Google Flights, gdy Kiwi nic nie ma. Wyszukiwanie w Kiwi jest bezpłatne. W Casama Cloud wyszukiwanie w Google Flights, które znajdzie taryfy, kosztuje **$0.05 kredytów** i pojawia się w zużyciu przy odpowiedzi; każdy plan ma kilka takich dziennie (Darmowy 3, Plus 20, Pro 50, Max 100). Taryfy są sprawdzane ponownie w serwisie rezerwacyjnym przed płatnością, a Casama nie sprzedaje biletów.

Poruszanie się po karcie lotów nie czeka na bota. Dotknij innego dnia na pasku karty taryf, dnia lub strzałek w kalendarzu albo miejsca na mapie, a aplikacja zapyta serwer bezpośrednio. To bezpłatne i zajmuje około sekundy. Zawsze korzystają one z Kiwi.com, nigdy z Google Flights. **Otwórz w czacie** w arkuszu prosi bota o to wyszukiwanie, więc dostajesz kartę taryf, którą możesz obserwować.

Kalendarz dotyczy lotu w jedną stronę albo podróży w obie strony o ustalonej długości („na 5 nocy”): cena każdego dnia jest za wylot tego dnia. Ceny w kalendarzu są przechowywane do 6 godzin; taryfy z danego dnia są świeże.

Eksplorowanie działa dla „gdziekolwiek” (możesz powiedzieć tylko za granicę albo tylko kraj ojczysty i podać budżet) albo dla jednego kraju. Regiony takie jak „Europa” nie są obsługiwane.

Taryfa może mieć ostrzeżenia: **Osobne bilety** (różne linie lotnicze w jednej stronie taryfy Kiwi.com, więc spóźnienie na przesiadkę może nie być pokryte; poproś o „bez osobnych biletów”, żeby je pominąć), przesiadkę z noclegiem, zmianę lotniska oraz przesiadkę krótszą niż godzina lub dłuższą niż 8 godzin.

Gdy prosisz o loty, nie mówiąc, dokąd ani kiedy, bot pokazuje krótki formularz: miejsca z wyszukiwarką lotnisk (lub **Gdziekolwiek**), daty lub **Cały miesiąc**, podróżnych i klasę. **Edytuj wyszukiwanie** na każdej karcie lotu otwiera ten sam formularz z wypełnionymi danymi. Możesz też poprosić o budżet, o wybrane linie lotnicze lub bez nich, porę dnia wylotu, wliczony bagaż rejestrowany albo najdłuższy czas podróży.

Gdy odpowiedziało Google Flights, karta taryf pokazuje też historię cen Google dla tej trasy w postaci małego wykresu.

**Przesyłki** są sprawdzane przez własną usługę DHL dla numerów DHL, co jest bezpłatne. W przypadku innych przewoźników Casama Cloud pyta serwis śledzenia: wyszukiwanie, które znajdzie przesyłkę, kosztuje **$0.02 kredytów**, takie, które nic nie znajdzie, jest bezpłatne, a ponowne pytanie w ciągu godziny albo odświeżenie karty nic nie kosztuje. Każdy plan ma kilka płatnych wyszukiwań dziennie (Darmowy 3, Plus 15, Pro 40, Max 80). Gdy to niedostępne, karta linkuje do strony śledzenia samego przewoźnika.

**Obserwuj cenę:** dotknij **Obserwuj cenę** na karcie taryf, na karcie jednego hotelu lub jednego produktu albo poproś o to bota. Możesz ustawić cenę, na którą czekasz, albo zostawić pole puste dla każdego dużego spadku (10% lub więcej). Casama sprawdza podróż co kilka godzin, bezpłatnie, i wysyła ci powiadomienie, gdy cena spada, najwyżej raz dziennie. Obserwacja kończy się po dacie wylotu lub po 60 dniach; możesz ją zakończyć wcześniej na karcie albo w **Ustawienia > Karty**. Hotele i produkty są sprawdzane dwa razy dziennie. Produkt jest obserwowany w Shopify albo na stronie jego sklepu; jeśli tej strony nie da się odczytać, karta mówi, że nie można go obserwować. Przestrzeń robocza może obserwować 10 cen naraz. Wiersz obserwacji na karcie i karta obserwacji pokazują, jak taryfa zmieniała się od początku obserwowania. Każda osoba widzi tylko własne obserwacje, także we wspólnym czacie.

Niektóre linki rezerwacyjne mogą być linkami afiliacyjnymi. Wtedy karta mówi, że Casama może dostać prowizję; cena, którą płacisz, jest taka sama.

Ceny z giełd są opóźnione o około 15 minut i karty o tym informują. Nic na karcie nie jest poradą finansową, a żadna karta niczego nie kupuje ani nie sprzedaje.

## Miasto domowe i jednostki

Otwórz **Ustawienia > Karty**:

- **Miasto domowe** jest używane, gdy pytasz, nie podając miejsca („czy później będzie padać?”). Zapisywane jest tylko miasto, nigdy twój adres. Bez niego boty używają głównego miasta twojej strefy czasowej.
- **Jednostki** temperatury, wiatru, deszczu i odległości. Dopóki nie wybierzesz, zależą od twojej strefy czasowej.
- **Czerwony oznacza wzrost** pokazuje rosnące ceny na czerwono, tak jak giełdy w Chinach, Japonii i Korei.
- **Źródła danych** wymieniają usługi stojące za kartami wraz z podziękowaniami.

## Prywatność

Gdy karta jest tworzona lub odświeżana, usługa danych dostaje tylko to, co jest wyszukiwane: miejsce zaokrąglone do około kilometra, symbol giełdowy, walutę, słowo, podróż (miejsca, daty, liczbę podróżnych), pobyt (miejsce, daty, goście) albo to, co chcesz kupić, i twój kraj. Nigdy nie dostaje twojego imienia, konta ani czatu. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Hostowanie na własnym serwerze

Karty na żywo działają bez kluczy: pogoda, kursy, kryptowaluty, trzęsienia ziemi, burze, święta i dane źródłowe pochodzą z bezpłatnych usług publicznych. Serwery, które rozliczają użytkowników, potrzebują własnych kluczy do kilku z nich, bo niektóre bezpłatne usługi są tylko do użytku niekomercyjnego. Zobacz `LIVE_*` w `.env.example`.

Ceny lotów działają bez klucza dzięki serwerowi MCP Kiwi.com. Aby dodać Google Flights, ustaw `LIVE_SERPAPI_KEY` (klucz SerpApi) i trzymaj `LIVE_SERPAPI_MONTHLY_CAP` poniżej limitu swojego planu SerpApi; `LIVE_FARES=off` wyłącza ceny lotów. Obserwacje cen nie wymagają niczego dodatkowego; korzystają tylko z Kiwi.com. Aby zarabiać na rezerwacjach, ustaw `LIVE_FARES_AFFILIATE_URL` na link swojej sieci afiliacyjnej z `{url}` tam, gdzie ma trafić strona rezerwacji (`LIVE_FARES_AFFILIATE_HOSTS` wymienia serwisy rezerwacyjne, których to dotyczy, domyślnie `kiwi.com`). Aby pod każdą kartą taryf pojawił się przycisk **Porównaj na Aviasales**, ustaw `LIVE_FARES_COMPARE_URL` na swój link afiliacyjny z `{url}` tam, gdzie ma trafić strona wyszukiwania Aviasales, na przykład link Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Ceny hoteli działają bez klucza dzięki serwerowi MCP trivago, a ceny produktów dzięki katalogowi Shopify. Z ustawionym `LIVE_SERPAPI_KEY` Google Hotels odpowiada, gdy trivago nie może, a Google Shopping odpowiada na wyszukiwania produktów w pierwszej kolejności (to jedyne źródło ze wszystkimi sklepami danego kraju); każde wyszukiwanie w Google wlicza się do `LIVE_SERPAPI_MONTHLY_CAP`, a na serwerach rozliczających kosztuje przestrzeń roboczą kredyty tak jak wyszukiwanie w Google Flights. `LIVE_STAYS=off` i `LIVE_PRODUCTS=off` je wyłączają; `LIVE_STAYS_ORDER` i `LIVE_PRODUCTS_ORDER` ustawiają kolejność (`trivago`, `google`, `shopify`). Shopify pyta, kto wywołuje: `LIVE_SHOPIFY_PROFILE_URL` wskazuje publiczny plik, który to mówi (domyślnie plik Casama). Obserwacje cen hoteli i produktów korzystają tylko z bezpłatnych źródeł. Aby zarabiać na linkach, ustaw `LIVE_STAYS_COMPARE_URL` (link **Porównaj na Booking.com**, link afiliacyjny z `{url}`) lub `LIVE_PRODUCTS_AFFILIATE` (linki sklepów według hosta, jako JSON); karty z takim linkiem o tym informują.

Kalendarz, karta miejsc, pasek dni i dotknięcia na nich wymagają Kiwi.com (domyślnie). Serwer ustawiony na `LIVE_FARES_ORDER=serpapi` zachowuje tylko kartę taryf i jej szczegóły. Nie trzeba niczego nowego konfigurować.

Śledzenie przesyłek działa bez klucza: karta linkuje do strony śledzenia przewoźnika. Aby uzyskać status na żywo, ustaw `LIVE_DHL_KEY` (bezpłatne API Shipment Tracking DHL z developer.dhl.com, 250 wywołań dziennie, dla numerów DHL), `LIVE_SHIP24_KEY` (Ship24, dowolny przewoźnik; jego bezpłatny plan to 100 wywołań miesięcznie, więc trzymaj `LIVE_SHIP24_MONTHLY_CAP` poniżej limitu swojego planu) lub `LIVE_17TRACK_KEY` (17TRACK, płatny, dowolny przewoźnik). Boty mogą też korzystać z bezpłatnego serwera MCP AfterShip do użytku osobistego.
