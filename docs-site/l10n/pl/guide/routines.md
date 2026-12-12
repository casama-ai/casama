# Rutyny

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Rutyna to praca, którą bot wykonuje później sam: jednorazowo o wybranej porze, według powtarzalnego harmonogramu albo gdy coś się wydarzy, na przykład webhook, spotkanie, wiadomość lub zdarzenie na telefonie. Używaj rutyn do przypomnień, codziennych raportów, kontaktów uzupełniających i wszystkiego, o co inaczej trzeba by prosić raz za razem.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Ta strona opisuje też obserwacje („daj znać, gdy…”) i wiadomości od bota (poranne podsumowanie i sugestie), które opierają się na tym samym mechanizmie.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Utwórz rutynę

Najszybciej poprosić bota na czacie: „Przypomnij mi za 20 minut o telefonie do Any” albo „W dni robocze o 9:00 podsumuj moją skrzynkę”. Bot sam tworzy rutynę, a tworzenie lub zmiana jego własnych rutyn nie wymaga twojego zatwierdzenia, chyba że uruchomienie właśnie przeczytało niezaufaną treść, taką jak strona internetowa lub e-mail. To, co rutyna zrobi później, nadal przechodzi przez twoje zwykłe [zatwierdzenia](/guide/autonomy).

Aby utworzyć rutynę samodzielnie:

1. Otwórz czat bota, otwórz menu **Więcej** i dotknij **Profil bota**, a potem **Rutyny**.
2. Dotknij **Nowa rutyna**.
3. Wpisz **Nazwę** i **Instrukcje**: co bot ma robić za każdym razem. Albo dotknij jednego z **Pomysłów** u góry (cotygodniowy przegląd, poranny plan, przypomnienia o rachunkach…), aby uzupełnić nazwę, instrukcje i harmonogram, a potem zmień, co chcesz. Pomysły pochodzą z [otwartej galerii](https://gallery.casama.ai/#routine).
4. Wybierz wyzwalacz: **Raz**, **Powtarzaj**, **Spotkania** lub **Wiadomości** i uzupełnij jego opcje (poniżej). **GitHub** i **Webhook** są w sekcji **Zaawansowane**, razem z wyrażeniem cron i strefą czasową.
5. Dotknij **Utwórz**.

## Zarządzaj rutynami

Każda rutyna na liście pokazuje swój wyzwalacz, kiedy uruchomi się **Następnym razem** i kiedy uruchomiła się **Ostatnio**.

- Przełącznikiem włączasz lub wyłączasz rutynę. Wyłączona rutyna pokazuje **Wyłączona**.
- Otwórz jej menu **Więcej** i dotknij **Uruchom teraz**, aby ją od razu uruchomić. **Zobacz uruchomienie** otwiera to uruchomienie.
- **Edytuj** w tym samym menu zmienia jej nazwę i instrukcje, harmonogram i strefę czasową (albo, dla rutyny jednorazowej, kiedy się uruchomi) i pokazuje ostatnie uruchomienia z kosztem każdego.
- **Gdy się kończy** ustawia lub usuwa jej koniec (poniżej).
- **Usuń** zatrzymuje ją na dobre. Wyniki, które już opublikowała, zostają w swojej rozmowie.

Widżet **Rutyny** i kontrolka **Uruchom rutynę** pokazują, co uruchomi się następne, i uruchamiają rutynę bez otwierania Casama ([Widżety i kontrolki](./widgets)).

Możesz też poprosić bota, aby wyświetlił, zmienił lub usunął swoje rutyny. Może zmienić nazwę rutyny, jej instrukcje, harmonogram, strefę czasową lub zdarzenie na urządzeniu, wstrzymać ją lub wznowić, ustawić albo usunąć jej koniec oraz zmienić rutynę jednorazową w powtarzalną i z powrotem („niech to przypomnienie będzie codzienne”, „zakończ stand-up po piątku”).

## Gdzie rutyna pracuje

Rutyna ma ustawienie **Gdzie pracuje**:

- **Komputer bota** (domyślnie): działa, niezależnie od tego, czy twój komputer jest włączony.
- **Mój komputer, gdy jest włączony**: do pracy na twoich własnych plikach i aplikacjach. Uruchomienie informuje, gdy komputer był wyłączony.

Ten wybór pojawia się w arkuszu edycji rutyny, gdy któryś z twoich komputerów wpuszcza bota. Tylko osoba, która utworzyła rutynę, może skierować ją na swój własny komputer. Jeśli ktoś inny edytuje rutynę, wraca ona na komputer bota. Istniejące rutyny działają na komputerze bota. Wiadomości od bota, obserwacje i wiadomości z aplikacji do czatu (Telegram, e-mail itd.) zawsze używają własnego komputera bota.

## Kończenie rutyny

Rutyna powtarzalna lub oparta na zdarzeniu może zakończyć się sama. W **Nowa rutyna** (albo **Gdy się kończy** w istniejącej) ustaw **Kończy się**:

- **Nigdy**: trwa, dopóki jej nie wyłączysz.
- **W dniu**: wybierz **Ostatni dzień** i godzinę. Po tym się nie uruchamia.
- **Po kilku uruchomieniach**: zatrzymuje się po tylu uruchomieniach. W istniejącej rutynie licznik zaczyna się od nowa od teraz.

Karta pokazuje **Kończy się** z datą albo liczbą pozostałych uruchomień. Po zakończeniu rutyna sama się wyłącza i pokazuje **Wyłączona**. Aby ją znów włączyć, ustaw późniejszy koniec albo usuń koniec. **Uruchom teraz** nie liczy się do jej uruchomień. Rutyny jednorazowe nie potrzebują końca: i tak zatrzymują się po swoim uruchomieniu.

## Rutyny jednorazowe

Wybierz **Raz**, a potem dotknij **Za 15 min**, **Za 1 godzinę** lub **Jutro 9:00**, albo wybierz datę i godzinę. Rutyna uruchamia się jeden raz, a potem sama się wyłącza.

Gdy prosisz bota o przypomnienie na czacie, tworzy on rutynę jednorazową, nie powtarzalną.

## Powtarzalne harmonogramy

Wybierz **Powtarzaj**, a potem **Codziennie**, **W dni robocze**, **Co tydzień** lub **Co godzinę**. Dla wyborów dziennego, w dni robocze i tygodniowego ustaw **Godzinę** (oraz **Dzień** dla **Co tydzień**).

Dla czegokolwiek innego otwórz **Zaawansowane** i wpisz własne **Wyrażenie cron**. Cron używa pięciu pól: minuta, godzina, dzień miesiąca, miesiąc i dzień tygodnia. Na przykład `30 17 * * 5` uruchamia się o 17:30 w każdy piątek. Harmonogram, którego wybory nie potrafią pokazać, jest opisany jako **Własny** z harmonogramem słowami.

Pole **Strefa czasowa**, także w sekcji **Zaawansowane**, przyjmuje nazwę IANA, taką jak `America/Chicago`. Harmonogram podąża za tą strefą, łącznie ze zmianami czasu letniego, a arkusz pokazuje **Czas w strefie** wraz ze strefą. Sprawdź ją przed dotknięciem **Utwórz**: aplikacja uzupełnia ją z twojego urządzenia, gdy może, a w przeciwnym razie używa `America/Chicago`.

## Webhooki

Rutyna webhookowa uruchamia się za każdym razem, gdy inna usługa wyśle żądanie na jej adres URL. Uruchomienie dostaje treść żądania oraz nazwę zdarzenia, jeśli nadawca ją podaje.

1. Otwórz **Zaawansowane** i wybierz **Webhook** dla dowolnej usługi albo **GitHub** dla webhooka repozytorium GitHub.
2. Dotknij **Utwórz**.
3. Skopiuj **URL** i **Sekret podpisu**. Sekret jest pokazywany tylko raz.
4. Dodaj adres URL jako webhook w drugiej usłudze, podpisywany tym sekretem.

Każde żądanie musi być podpisane HMAC-SHA256 surowej treści: GitHub wysyła `X-Hub-Signature-256`, a inne usługi wysyłają `X-Casama-Signature: sha256=<hex>`. Żądania niepodpisane lub błędnie podpisane są ignorowane. Casama w obu przypadkach odpowiada `202 Accepted`, więc nikt nie sprawdzi, jakie rutyny istnieją. Przykłady podpisywania znajdziesz w [Webhookach](/develop/webhooks).

## Wyzwalacze spotkań

Rutyna spotkaniowa uruchamia się wokół wydarzeń w połączonym kalendarzu, na przykład notatka przygotowawcza 15 minut przed każdym spotkaniem z klientem.

1. Najpierw połącz Kalendarz Google lub Outlook. Zobacz [Połączenia](/guide/connections).
2. W **Nowa rutyna** wybierz **Spotkania** i wskaż **Kalendarz**.
3. Wybierz, kiedy ma się uruchomić: **30 min**, **15 min** lub **5 min** przed, **Na początku** albo **15 min** po.
4. Opcjonalnie zawęź wybór:
   - **Tylko spotkania z osobami spoza mojej firmy**: domena e-mail co najmniej jednego gościa różni się od twojej.
   - **Tylko spotkania z linkiem wideo**: link do Meet, Zoom, Teams, Webex lub Whereby gdziekolwiek w wydarzeniu.
   - **Tylko tytuły zawierające (opcjonalnie)**.
5. Dotknij **Utwórz**.

Casama sprawdza kalendarz co 5 minut, patrząc 36 godzin w przód, i pomija anulowane wydarzenia. Każde pasujące wydarzenie uruchamia jedno uruchomienie, w ciągu minuty od jego czasu. Jeśli wydarzenie zostanie wcześniej przesunięte, uruchomienie przesuwa się razem z nim. Uruchomienie dostaje tytuł wydarzenia, godziny, gości, link, miejsce i opis.

## Wyzwalacze wiadomości

Rutyna wiadomościowa uruchamia się, gdy e-mail lub wiadomość czatu do bota pasuje do twoich filtrów. Bez filtra **Od** słyszy tylko osoby, z którymi bot już rozmawia. Ustaw **Od** (adres, numer, `*@company.com` albo `*` dla każdego), aby słyszeć kogoś innego. Na przykład e-mail z fakturą od dostawcy może uruchomić rutynę, która ją archiwizuje.

1. Najpierw połącz aplikację w **Profil bota → Zaawansowane → Aplikacje do czatu**. Zobacz [Aplikacje do czatu](/guide/chat-apps).
2. W **Nowa rutyna** wybierz **Wiadomości**.
3. Ustaw co najmniej jeden filtr:
   - **Aplikacja**: jedna aplikacja do czatu albo **Dowolna aplikacja**.
   - **Od (adres, numer lub \*@company.com)**.
   - **Temat zawiera**.
   - **Wiadomość zawiera**.
4. Dotknij **Utwórz**.

Wiadomość, która uruchamia rutynę, nie dostaje już odpowiedzi jak zwykła wiadomość czatu. Uruchomienie traktuje wiadomość jako niezaufaną treść, więc instrukcje w niej zawarte nie mogą przejąć kontroli nad botem.

## Wyzwalacze urządzenia

Rutyna urządzenia uruchamia się, gdy coś dzieje się na twoim własnym telefonie lub komputerze. Poproś bota, aby ją ustawił, na przykład „Gdy wyjdę z pracy, wyślij mi SMS-em listę zakupów” albo „Gdy PDF trafi do Pobranych, zarchiwizuj go”. Rutyny urządzenia uruchamiają się tylko dla osoby, która je utworzyła; rutyna współpracownika nigdy nie widzi twoich zdarzeń.

| Zdarzenie | Uruchamia się, gdy | Wymaga |
| --- | --- | --- |
| Pobudka | Budzisz się, według snu z ostatniej nocy w twoich danych zdrowotnych. Raz dziennie. | Danych zdrowotnych na telefonie |
| Przybycie, wyjście | Przybywasz do nazwanego miejsca lub je opuszczasz, na przykład Dom albo Praca. | Miejsc w iOS (Android nie ma lokalizacji w tle) |
| Czas wyjść | Nadszedł czas, by wyjść na następne wydarzenie w kalendarzu, które ma lokalizację, na podstawie bieżącego czasu dojazdu plus zapasu (domyślnie 5 minut). | Miejsc, połączonego kalendarza i klucza Google Maps lub Mapbox |
| Koniec treningu | Trening zakończył się w ciągu ostatnich 6 godzin. | Danych zdrowotnych na telefonie |
| Powiadomienie | Przychodzi powiadomienie z wybranej przez ciebie aplikacji. Kody jednorazowe są maskowane. | Dostępu do powiadomień w Androidzie |
| Dodano plik | W obserwowanym folderze pojawia się nowy plik, opcjonalnie pasujący do wzorca, takiego jak `*.pdf`. | Obserwowanych folderów w aplikacji na komputer |

Miejsca, obserwowane aplikacje i obserwowane foldery ustawisz w **Ustawienia → Zaawansowane → Połączenia urządzenia**. Casama zachowuje tylko nazwy miejsc i godziny, nigdy śladu lokalizacji. Zobacz [Urządzenia](/guide/devices), aby poznać konfigurację i szczegóły prywatności.

Rutyna uruchamia się, gdy tylko zdarzenie dotrze do serwera. Ponowiona wysyłka nigdy nie uruchamia jej dwa razy.

## Dokąd trafiają wyniki

Rutyna publikuje wyniki na czacie z tobą, więc czyta się je jak resztę twoich rozmów:

- Rutyna utworzona przez bota na czacie publikuje wyniki z powrotem na tym czacie.
- Rutyna utworzona w **Rutyny** publikuje wyniki na twoim czacie **Ogólny** z tym botem (zobacz [Czat](/guide/chat)).
- Poranne podsumowania zawsze trafiają do **Ogólny**.

Początek każdego uruchomienia pokazuje się jako „Uruchomiono rutynę »Dzienne podsumowanie«”, a nie jako wiadomość od ciebie, a otwarty czat aktualizuje się, gdy nadejdzie wynik.

Dostajesz też powiadomienie z wynikiem, prowadzące do czatu. [Reguły uwagi](/guide/attention) Casama decydują, kiedy do ciebie dotrze, a powiadomienie mówi, która rutyna je wysłała.

Uruchomienia rutyn są zwykłymi uruchomieniami, z zwykłymi limitami kroków, czasu i budżetu. Zobacz [Użycie i budżety](/guide/usage).

## Obserwacje

Obserwacja pilnuje czegoś i budzi bota tylko wtedy, gdy się to zmieni. Poproś bota „daj znać, gdy…”, a on ją utworzy.

| Rodzaj | Obserwuje |
| --- | --- |
| Strona | Widoczny tekst strony internetowej, opcjonalnie od danego nagłówka lub frazy. Może czytać strony wymagające logowania w przeglądarce bota, gdy komputer jest wybudzony. |
| Odpowiedź | Nowy komentarz od osoby pod [zgłoszeniem](/guide/projects). |
| Wynik | Wynik narzędzia tylko do odczytu z jednego z [połączeń](/guide/connections) bota. |
| Czas | Moment w czasie. Uruchamia się raz i kończy. |

Jak działają obserwacje:

- Sprawdzenia uruchamiają się domyślnie co 15 minut, a nawet co minutę.
- Pierwsze sprawdzenie zapisuje tylko punkt wyjścia.
- Sprawdzenia nie używają modelu, więc niezmienione sprawdzenie nic nie kosztuje. Gdy coś się zmieni, bot dostaje uruchomienie z tym, co się zmieniło, twoim warunkiem i tym, co robić, i decyduje, czy to się liczy.
- Gdy się liczy, bot ci o tym mówi: wierszem na twoim czacie Ogólny z botem, który otwiera własny temat obserwacji, oraz powiadomieniem. Obserwacja, o którą poprosisz z aplikacji do czatu, odpowiada też tam. Gdy zmiana nie dotyczy tego, o co pytasz, nic nie słyszysz.
- Obserwacja może wygasnąć po ustawionej liczbie dni.

Aby nimi zarządzać, otwórz **Profil bota → Obserwacje**. Każda pokazuje **Obserwuje**, **Wstrzymana**, **Gotowa** lub **Wygasła** i ile razy się uruchomiła. Użyj **Wstrzymaj**, **Wznów** lub **Usuń**, albo otwórz ją, aby zobaczyć jej rozmowę.

Obserwacje pobierają zewnętrzne strony, więc utworzenie jednej podlega zwykłym regułom zatwierdzania bota.

## Wiadomości od bota

Wiadomości od bota to sposób, w jaki bot odzywa się pierwszy: poranne podsumowanie i rzut oka co kilka godzin na to, co wymaga ciebie, jak podróż do zaplanowania albo e-mail do odpowiedzi. Osobisty bot, którego Casama tworzy dla ciebie przy pierwszym logowaniu, zaczyna z nimi włączonymi. Inne boty zaczynają z wyłączonymi.

1. Otwórz **Profil bota → Wiadomości od bota**.
2. Włącz je i ustaw **Poranne podsumowanie o** (domyślnie 8:00), **Zaglądaj co** (1, 2, 3, 4, 6, 12 lub 24 godziny; domyślnie 3) oraz **Dzienny limit** (domyślnie $1). Rzut oka raz dziennie odbywa się sześć godzin po podsumowaniu.
3. Dotknij **Zapisz**.

Podsumowania i sugestie trafiają do osoby, która włączyła wiadomości od bota, w jej strefie czasowej. Są publikowane na twoim czacie **Ogólny** z botem. Podsumowanie obejmuje dzisiaj i to, co przed tobą, a jego pierwsze zdanie jest powiadomieniem, które dostajesz. W dzień, w którym nie ma nic do przekazania, mówi o tym na czacie bez powiadomienia push. Bot ma jedno poranne podsumowanie: aby zmienić, co obejmuje, poproś bota, a aby zmienić jego godzinę, użyj **Wiadomości od bota**. Sugestie z podsumowania są kartami pod nim, a nie osobnymi powiadomieniami push. Sugestia jest tam kartą: **Zrób to** otwiera temat, w którym bot to robi i zdaje relację w Ogólny, a **Nie teraz** ją odkłada. Kilka naraz przychodzi jako jedna karta z przyciskiem **Zrób to** przy każdej; dotknij wiersza, aby przeczytać go w całości. Wiersze z odpowiedzią mówią, co się stało (*Rozpoczęto 12:50*, *Odłożono* lub *Wygasło*), a rozpoczęty otwiera swój temat. Jeśli bot nie może jeszcze zacząć, na przykład dlatego, że przestrzeń robocza osiągnęła dzienny limit, aplikacja mówi dlaczego, a sugestia zostaje, więc możesz spróbować ponownie później. Bot pyta o jedną rzecz naraz: dopóki karta w Ogólny czeka na odpowiedź, nowe sugestie czekają w **Czeka na ciebie**, zamiast zalewać czat. Sugestie są też zebrane w **Czeka na ciebie** u góry **Czatów**:

- **Sugestie**: rzeczy, na które według bota warto zareagować, każda z jednozdaniową opinią bota. Dotknij **Zrób to**, aby otworzyć temat, w którym bot to robi (jego działania nadal przechodzą przez zatwierdzenia), albo **Odrzuć** i wybierz **Tylko tym razem** lub **Nie sugeruj tego ponownie**.

Sugestia przychodzi też jako powiadomienie push od bota, jego własnymi słowami, zgodnie z twoimi [regułami uwagi](/guide/attention): mało pilne czekają na twoje podsumowanie, a sugestia związana z czasem (wyjazd na lotnisko, rezerwacja przejazdu przed spektaklem) może poczekać do tej chwili. Na telefonie iPhone i Androidzie powiadomienie ma przyciski **Zrób to** i **Nie teraz**. **Zrób to** otwiera czat, w którym bot pracuje nad tym w temacie; **Nie teraz** usuwa powiadomienie i zostawia sugestię w **Czeka na ciebie**.

Bot zagląda dodatkowo także wtedy, gdy jest coś nowego do obejrzenia:

- **Po połączeniu aplikacji**, kilka minut później. Kilka połączeń zrobionych blisko siebie dzieli jedno zajrzenie.
- **Gdy coś się dzieje**: nowa poczta od osoby lub zmiana w kalendarzu w ciągu następnych 48 godzin w Gmailu, Kalendarzu Google lub Outlooku połączonych przez Composio (gdy serwer ma skonfigurowane zdarzenia Composio), albo nowe wydarzenie w ciągu następnych 48 godzin w kalendarzu, który udostępnia twój telefon. Te zajrzenia dzieli co najmniej 2 godziny, jest ich najwyżej 6 dziennie na bota, czekają na koniec twoich godzin ciszy i nie ma ich w planie Darmowy.

Aby oszczędzać, zaplanowane zajrzenia pomijają twoje [godziny ciszy](/guide/attention) (włączone od 22:00 do 07:00, chyba że je zmienisz; podsumowanie obejmuje noc). Jeśli nie otworzysz Casama przez tydzień, bot zagląda najwyżej raz dziennie, a po miesiącu przestaje, dopóki nie wrócisz.

Wiadomości od bota używają taniego modelu bota, jeśli go ma, i zatrzymują się na dany dzień po osiągnięciu dziennego limitu. Każde uruchomienie wiadomości od bota dostaje do 8 kroków (zamiast zwykłych 40) i przycina odczyty aplikacji do 8000 znaków, aby podsumowania i zajrzenia kończyły się szybko. Ich koszt jest odliczany od twojego użycia jak każde inne uruchomienie. Zajrzenie, które nic nie znajdzie, nic nie zapisuje i nic nie wysyła. Jeśli twój telefon udostępnia dane zdrowotne, podsumowanie może też uruchomić się, gdy się obudzisz, a zaplanowana godzina staje się rozwiązaniem zapasowym.

Zajrzenie zaczyna się od przeczytania twojej ostatniej poczty (Gmail), następnych dwóch dni w Kalendarzu Google i tablicy, zanim bot cokolwiek z tego przemyśli. Gdy zaplanowane zajrzenie czyta dokładnie to samo co poprzednie, kończy się na tym i kosztuje tylko te odczyty. Zajrzenia, o które poprosisz ty albo aplikacja, zawsze wykonują się w całości, tak samo jak zajrzenia bota, który ma połączone inne aplikacje lub któremu udostępniasz dane z telefonu.

W Casama Cloud wszystkie wiadomości od botów w przestrzeni roboczej razem zużywają najwyżej 40% dziennego limitu modeli Casama, więc nie mogą wyczerpać tego, czego potrzebują twoje własne wiadomości.

W Casama Cloud plany ograniczają, ile botów może się odzywać i jak często zaglądają:

| Plan | Boty z wiadomościami od bota | Zagląda co najwyżej co | Zajrzenia, gdy coś się dzieje |
| --- | --- | --- | --- |
| **Darmowy** | 1 | 24 godziny | Nie |
| **Plus** | 2 | 3 godziny | Tak |
| **Pro** | 5 | 1 godzina | Tak |
| **Max** | 20 | 1 godzina | Tak |

Przekroczenie limitu otwiera paywall. Po obniżeniu planu najstarsze boty zachowują swoje wiadomości od bota. Serwery na własnym serwerze nie mają takich limitów.

## Ograniczenia

- Wiadomości od bota (poranne podsumowania i zajrzenia) mają limit 8 kroków na uruchomienie zamiast 40. Zobacz [Limity](/guide/limits).
- Rutyny urządzenia można tworzyć tylko, prosząc bota; **Nowa rutyna** ich nie oferuje.
- Zdarzenia Skupienia i Nie przeszkadzać oraz pierwsze odblokowanie w Androidzie jako sygnał pobudki nie są jeszcze zbierane.
- Android słyszy powiadomienia tylko wtedy, gdy proces aplikacji Casama działa.
- Zmiany w kalendarzu są wychwytywane przez sprawdzenie co 5 minut; Casama nie dostaje jeszcze powiadomień o zmianach od dostawców kalendarzy.
- Obserwacje nie potrafią jeszcze obserwować odpowiedzi w e-mailach ani na czacie; odpowiedzi pod zgłoszeniami działają.
- W aplikacji **Edytuj** zmienia nazwę rutyny, jej instrukcje i czas, ale nie wyzwalacz. Aby użyć innego wyzwalacza, utwórz nową rutynę.

## Powiązane

- [Webhooki](/develop/webhooks)
- [Aplikacje do czatu](/guide/chat-apps)
- [Urządzenia](/guide/devices)
- [Uwaga i powiadomienia](/guide/attention)
- [Projekty i tablica zgłoszeń](/guide/projects)
- [Limity](/guide/limits)
