# Głos i rozmowy

Rozmawiaj z botami zamiast pisać. Dyktuj wiadomości, słuchaj odpowiedzi na głos, dzwoń do bota na żywo i pozwól, by bot zadzwonił na twój telefon, gdy coś wymaga ciebie. Boty mogą też tworzyć dla ciebie nagrania mowy, na przykład lektora.

W Casama Cloud głos działa na własnych kluczach Casama i jest opłacany z twoich [kredytów](/guide/usage#credits), więc nie musisz dodawać kluczy ani wybierać dostawców głosu. Gdy skończą ci się kredyty, dyktowanie korzysta z rozpoznawania mowy wbudowanego w urządzenie. Reszta tej sekcji dotyczy serwerów hostowanych samodzielnie, gdzie głos działa na kluczach dostawców twojej przestrzeni roboczej (albo na kluczach, które administrator serwera ustawił dla wszystkich).

## Jakich kluczy potrzebujesz

Dodaj klucze w **Ustawienia** → **Klucze modeli** → **Dodaj klucz**.

| Funkcja                      | Wymaga                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dyktowanie                    | Klucz OpenRouter albo wspólny klucz serwera                                      |
| Czytanie na głos                   | Klucz OpenRouter albo wspólny klucz serwera                                      |
| Nagrania mowy tworzone przez bota     | Klucz OpenRouter albo wspólny klucz serwera                                      |
| Rozmowy na żywo                   | Klucz Google AI (Gemini), używany tylko do rozmów. Wliczony w Casama Cloud oraz na serwerach, których administrator ustawił klucz ogólnoserwerowy |
| Bot dzwoni na twój telefon         | Klucz Google AI do rozmowy oraz skonfigurowane na serwerze powiadomienia push dla iOS i Androida |
| Słowo wybudzające                    | Bez klucza: działa na twoim urządzeniu                                                     |

Każda minuta, sekunda i znak głosu jest zapisywana w sekcji [Użycie](/guide/usage). Przy własnych kluczach dostawca rozlicza twoje własne konto.

## Podyktuj wiadomość

1. W czacie dotknij **Dyktuj** w polu wiadomości. Za pierwszym razem zezwól na dostęp do mikrofonu.
2. Mów, a potem dotknij **Zatrzymaj i zapisz jako tekst**.
3. Tekst trafia do pola wiadomości. Popraw go, jeśli chcesz, i wyślij.

Dyktowanie korzysta z Whisper Large V3 Turbo w OpenRouter: z klucza OpenRouter przestrzeni roboczej albo ze wspólnego klucza serwera, gdy przestrzeń nie ma własnego.

Jeśli usługa dyktowania zawiedzie albo jest niedostępna, aplikacja przełącza się na rozpoznawanie mowy wbudowane w urządzenie, o ile je ma.

## Czytanie odpowiedzi na głos

Otwórz akcje wiadomości bota i wybierz **Czytaj na głos**. Używa Gemini 3.8 Flash-Lite TTS w OpenRouter, z klucza OpenRouter przestrzeni roboczej albo wspólnego klucza serwera. Dźwięk zapisuje się dla każdej wiadomości i głosu, więc ponowne odtworzenie nie wywołuje dostawcy po raz drugi.

## Wybierz głos bota

Czytanie na głos i rozmowy zawsze używają głosów Gemini, a dyktowanie zawsze Whispera, więc nie trzeba wybierać usługi.

1. Otwórz **Profil bota** → **Głos**.
2. Opcjonalnie wpisz **Identyfikator głosu**: jeden z wbudowanych głosów Gemini, na przykład Kore lub Puck. Zostaw puste, żeby użyć Kore.
3. Dotknij **Zapisz**.

## Boty, które tworzą nagrania mowy

Poproś bota o narrację, lektora, intro do podcastu albo wiadomość odczytaną głosem, a sam przygotuje nagranie.

- Zamienia na mowę do 4000 znaków w jednym klipie, głosem Gemini, takim jak Kore, Puck czy Charon. Dłuższe fragmenty dzieli na kilka klipów i łączy na swoim komputerze.
- Nagranie odtwarza się pod odpowiedzią bota. Jeśli bot ma komputer, zapisuje je tam, a także trzyma w [Bibliotece](/guide/library).
- Przy domyślnej autonomii bot pyta cię, zanim stworzy nagranie.
- Korzysta z tej samej usługi mowy co czytanie na głos (Gemini 3.8 Flash-Lite TTS w OpenRouter) i jest liczone tak samo w [Użyciu](/guide/usage). W Casama Cloud jest opłacane z kredytów.

Muzyka i efekty dźwiękowe nie są obsługiwane.

## Zadzwoń do bota na żywo

Rozmowy na żywo i rozmowy przez telefon używają **Gemini Live**, z klucza Google AI przestrzeni roboczej albo z własnego klucza Google serwera, gdy przestrzeń nie ma swojego. Głos bota to jeden z wbudowanych głosów Gemini (domyślnie Kore).

1. W czacie dotknij **Rozpocznij rozmowę głosową** (ikona telefonu w nagłówku).
2. Bot odbiera i odzywa się pierwszy, jak ktoś odbierający telefon: wita się, po imieniu, jeśli je zna, i pyta, w czym może pomóc. Potem rozmawiasz. **Wycisz** i **Rozłącz** działają jak w zwykłej rozmowie telefonicznej.

W Casama Cloud rozmowy są wliczone i opłacane z kredytów; przestrzeń robocza bez kredytów zobaczy zamiast tego ekran z planami. Na serwerze hostowanym samodzielnie, który nie ma klucza do rozmów na żywo, ekran rozmowy mówi o tym i pokazuje **Zdobądź bezpłatny klucz od Google** (Google AI Studio) oraz **Dodaj klucz Google AI** (otwiera **Klucze modeli** z wybranym Google). Klucze mogą dodawać tylko właściciele i administratorzy.

### Rozmowa w tle podczas korzystania z aplikacji

Rozmowa trwa dalej, gdy opuścisz jej ekran. Wróć, przełącz karty, otwórz inny czat albo dotknij linku, a rozmowa toczy się dalej.

- **Na telefonach** rozmowa zmniejsza się do bąbelka z twarzą bota, który unosi się nad każdym ekranem. Obwódka wokół niego pulsuje w rytm głosu bota, a pod spodem jest licznik czasu rozmowy.
  - Przeciągnij go, gdzie chcesz. Przyciąga się do najbliższego brzegu i zapamiętuje, do którego.
  - Dotknij go, żeby wrócić do rozmowy.
  - Przytrzymaj go, żeby zobaczyć **Wycisz** i **Zakończ rozmowę**.
  - Znaczek przekreślonego mikrofonu oznacza, że masz wyciszony mikrofon. Bursztynowa kropka oznacza, że bot potrzebuje twojego OK w jakiejś sprawie.
- **W szerokich oknach** (Mac, internet i tablety poziomo z paskiem bocznym) rozmowa dokuje się na dole paska bocznego: widać bota, licznik, **Wycisz** i **Zakończ rozmowę**. Kliknij ją, żeby otworzyć rozmowę.
- Ekran rozmowy ma w nagłówku przycisk **Zwiń**, który robi to samo co cofnięcie.
- Czat, do którego należy rozmowa, pokazuje u góry pasek: „Trwa rozmowa z Ava – dotknij, aby wrócić”.
- Gdy ekran rozmowy jest otwarty na telefonie, ekran się nie wyłącza.

Możesz prowadzić jedną rozmowę naraz. Zadzwonienie do drugiego bota pyta **Zakończyć rozmowę z Ava i zadzwonić do Max?**: **Zakończ i zadzwoń** zapisuje pierwszą rozmowę i zaczyna drugą. Ponowne zadzwonienie do tego samego bota po prostu otwiera jego rozmowę. Jeśli bot dzwoni do ciebie w trakcie rozmowy, odebranie najpierw kończy obecną; na komputerze przycisk odbierania na banerze ma napis **Zakończ i odbierz**.

### Gdy bot pracuje nad czymś w trakcie rozmowy

Poproś w rozmowie o coś większego („umów wizytę u dentysty”, „znajdź lot na piątek”), a bot uruchomi to jako zadanie w czacie i dalej będzie z tobą rozmawiał.

- Dopóki zadanie trwa, widać kartę **Pracuję nad tym** i pasek pod nazwą bota („Pracuję nad: znalezieniem lotu · 0:42”). Dotknij paska, żeby to obejrzeć.
- Rozmowa nie rozłącza się z powodu ciszy, gdy zadanie trwa albo czeka na ciebie.
- Gdy zadanie się skończy, nie powiedzie się albo będzie cię potrzebować, bot daje ci znać, czekając, aż nikt nie mówi. Jeśli potrzebuje twojego OK, **Zezwól** i **Nie teraz** są od razu na jego karcie.
- **Podgląd pracy:** gdy zadanie korzysta z komputera bota, na rozmowie pojawia się mały podgląd jego ekranu na żywo (w szerokich oknach obok rozmowy). Dotknij go, żeby zobaczyć ekran w pełnym rozmiarze i przejąć kontrolę; rozmowa toczy się dalej w bąbelku, a dotknięcie bąbelka cię przywraca. Mały podgląd odświeża się raz na sekundę; wideo startuje dopiero po otwarciu w pełnym rozmiarze.
- Powiedz **„zatrzymaj to”**, żeby zatrzymać to, co bot zaczął w tej rozmowie, albo **„pokaż mi”**, żeby zobaczyć jego ekran.
- Po rozłączeniu karta rozmowy wymienia, co w niej zaczęto, każde z linkiem do tego, co zrobiło.

### Po rozmowie

Rozmowa pojawia się w swoim czacie jako jedna karta zamiast bąbelka na każde zdanie:

- **O czym była:** podsumowanie na jedno do trzech zdań, które bot pisze kilka sekund po rozłączeniu. Rozmowy krótsze niż 30 sekund go nie dostają.
- **Następne kroki:** rzeczy, o których powiedziano, że wydarzą się dalej. **Zrób to** przekazuje jedną botowi jako zwykłą prośbę w czacie; ✕ ją odkłada. Nic nie rusza, dopóki nie dotkniesz.
- **Zrobione w rozmowie:** zadania, które bot zaczął, i drobne rzeczy, które zrobił, gdy rozmawialiście, jak zapamiętanie faktu, ustawienie przypomnienia czy sprawdzenie czegoś. Dotknij jednej, żeby ją otworzyć.
- **Transkrypcja:** dotknij **Transkrypcja**, żeby przeczytać rozmowę słowo w słowo na karcie. Długie rozmowy otwierają się w arkuszu, w którym możesz szukać i kopiować.
- **Oddzwoń** dzwoni do bota ponownie w tym samym czacie, więc pamięta, o czym przed chwilą rozmawialiście. To główny przycisk, gdy rozmowa się urwała albo ominęło cię połączenie od bota.
- **⋯** kopiuje lub udostępnia całą rozmowę albo ją usuwa (kartę i jej transkrypcję).

Gdy rozmowa trwa, jej karta pokazuje **Trwa rozmowa** z ostatnią wypowiedzią i **Wróć do rozmowy**. Nieodebrane połączenie od bota zostawia kartę z powodem, dla którego dzwonił.

Podsumowanie zużywa trochę małego modelu bota, tak jak propozycje startowe w pustym czacie. Żeby je wyłączyć dla bota: ustawienia bota > **Głos** > **Podsumowuj rozmowy**.

### Rozmowy przy wyłączonym ekranie

Rozmowa trwa jak połączenie telefoniczne, gdy blokujesz telefon albo przełączasz aplikacje.

- **iPhone:** rozmowa widnieje w zielonej pigułce i na ekranie blokady, jak każde połączenie. Możesz ją tam wyciszyć i zakończyć albo użyć przycisków AirPods lub słuchawek. (W Chinach kontynentalnych, gdzie Apple na to nie pozwala, rozmowa nadal toczy się w tle, ale bez sterowania z ekranu blokady.)
- **Android:** powiadomienie o rozmowie pokazuje bota, długość rozmowy, **Wycisz** i **Zakończ rozmowę**. Dotknij go, żeby wrócić do rozmowy.
- **Ekran blokady iPhone’a i Dynamic Island:** rozmowa jest widoczna także tam, z botem, licznikiem i tym, nad czym bot pracuje. W iOS 17 i nowszych ma **Wycisz** i **Zakończ rozmowę**; dotknij jej, żeby wrócić do rozmowy.
- **Pasek menu na Macu:** pasek menu pokazuje nazwę bota i długość rozmowy. Jego menu ma rozmowę na górze, z **Wycisz**, **Zakończ rozmowę** i **Pokaż rozmowę**.
- **Przychodzi inne połączenie** (telefon, FaceTime, Siri lub budzik): twoja rozmowa zostaje zawieszona. Bot cicho czeka, a gdy wrócisz, kontynuuje. W międzyczasie licznik pokazuje „Zawieszona”.
- **Odłączenie słuchawek** przenosi rozmowę na głośnik; nie przerywa jej.
- **Zmiana sieci** (opuszczenie Wi-Fi) na chwilę pokazuje „Ponowne łączenie”, po czym rozmowa toczy się dalej.
- **W przeglądarce** rozmowa trwa dalej w karcie w tle, a tytuł karty pokazuje „Trwa rozmowa” z czasem.
- Zamknięcie aplikacji przesunięciem kończy rozmowę. To, co zostało powiedziane, jest już zapisane.

Rozmowa w istniejącym czacie wie, jak ten czat przebiegał: bot słyszy kilka ostatnich wiadomości (pisanych lub mówionych; do 20, około 600 tokenów, długie są skracane), zanim odbierze, więc możesz podjąć wątek od miejsca, w którym stanęło.

### Ekran rozmowy

Bot wygląda jak maskotka Casama w kształcie chmurki, animowana na czas rozmowy. Boty bez ikony maskotki wyglądają jak lawendowa chmurka Casama.

- Gdy mówisz, słucha: łagodnie się uśmiecha, mruga, zerka i kiwa głową.
- Gdy mówi, porusza ustami, lekko podskakuje, a jego kula pulsuje. Wraz z głosem trochę się powiększa.
- Blaknie, gdy się wyciszysz, i szarzeje, jeśli rozmowa się urwie.
- Na telefonach rozmowy grają przez głośnik. Dotknij przycisku dźwięku (**Głośnik**), żeby przełączyć na słuchawkę (**Telefon**). Gdy podłączysz słuchawki Bluetooth lub przewodowe, pojawią się na liście do wyboru.
- **Napisy** pokazują kilka ostatnich linijek rozmowy pod kulą. Wyłącz je, żeby została sama kula; wybór jest zapamiętywany na urządzeniu.
- Gdy w ustawieniach systemu włączone jest ograniczenie ruchu, maskotka stoi nieruchomo.

Warto wiedzieć:

- Zanim bot użyje narzędzia, mówi o tym („Sprawdzę to”), żeby rozmowa nie ucichła. Narzędzie, które działa dłużej niż około 12 sekund, przekazuje wynik do czatu, a bot ci o tym mówi.
- Każde narzędzie pojawia się jako karta nad napisami, zwykłymi słowami i z tym, czego dotyczy („Szukam w sieci”, „najlepszy czas na przesadzenie paproci”). Kręci się podczas pracy, po zakończeniu pokazuje ptaszek i się zwija. Karty, które trwają dłużej, odliczają sekundy.
- Gdy działanie wymaga twojego OK, jego karta pyta o to od razu: dotknij **Zezwól** lub **Nie teraz**, nie wychodząc z rozmowy. Bot słyszy twoją odpowiedź i działa dalej.
- Bot zachowuje początek swojej osobowości (pierwsze 1500 znaków) i mały zestaw narzędzi dobrany do rozmowy: pamięć, wiedzę, wyszukiwanie w sieci, notatki dla ciebie, przypomnienia i rutyny, zgłoszenia, użycie i dane z twojego urządzenia. Każde użycie narzędzia podlega zwykłym zatwierdzeniom bota. Jeśli działanie wymaga twojego zatwierdzenia, bot ci o tym mówi, a ty zatwierdzasz je w aplikacji.
- Przy większych zadaniach, czyli wszystkim, co wymaga jego komputera, plików, przeglądarki lub połączonych aplikacji, bot zaczyna zadanie w czacie i daje ci znać. Działa w tle ze wszystkimi narzędziami bota, a wynik pojawia się w rozmowie. Tak samo przebiega zmiana lub usunięcie rutyny i obserwowanie zmian czegoś.
- Przy długiej rozmowie bot trzyma w głowie ostatnie kilka minut: po około pięciu minutach mówienia najstarsza część jest odrzucana. Wszystko, co powiedziano, nadal zapisuje się w czacie.
- Żeby bot mógł na żywo używać wybranych narzędzi połączonych aplikacji, na przykład założyć zgłoszenie w GitHubie w trakcie rozmowy, otwórz ustawienia bota → **Głos** → **Narzędzia w rozmowach** i zaznacz je. Każde dodane narzędzie jest dołączane do każdej rozmowy, więc trochę podnosi koszt każdej; wybierz tylko te, których użyjesz głosem.
- Rozmowa, w której przez minutę nikt nic nie mówi, kończy się sama, żeby zapomniana rozmowa nie trwała w nieskończoność. Czeka jednak, dopóki trwa zadanie, które zaczęła.
- Rozmowa trwa najwyżej godzinę. Mniej więcej minutę wcześniej bot mówi, że niedługo będzie musiał się rozłączyć; po godzinie żegna się, rozmowa zamyka się bez ponownego łączenia, a zwykłe podsumowanie ląduje w czacie.
- Przy rozmowie opłacanej z kredytów twojej przestrzeni roboczej (lub objętej limitami czy budżetami) serwer sprawdza to przed startem (i ogranicza przestrzeń do 3 otwartych płatnych rozmów naraz), a potem co 20 sekund pilnuje zapasu w trakcie rozmowy. Mniej więcej minutę, zanim skończą się kredyty, dzienny lub miesięczny limit wydatków przestrzeni albo dzienny budżet bota, bot cię ostrzega; gdy limit zostanie osiągnięty, krótko się żegna, tłumacząc dlaczego, zamyka rozmowę bez ponownego łączenia i wysyła podsumowanie do czatu. Zobacz [Gdy rozmowa na żywo kończy się z powodu limitu](/guide/limits#when-a-live-call-ends-for-a-limit).
- Bot też może się rozłączyć: powiedz „do widzenia” albo „to wszystko”, a on się pożegna i zakończy rozmowę, gdy skończy mówić. Starsza wersja aplikacji tego nie potrafi, więc bot prosi o dotknięcie **Zakończ rozmowę**.
- W Gemini Live **Użycie** zapisuje, ile rozmowa faktycznie kosztowała, na podstawie liczby tokenów zgłaszanej przez Gemini; inne rozmowy są szacowane na minuty.
- Możesz przerywać. Gdy zaczniesz mówić, bot przestaje i słucha.
- Transkrypcja rozmowy zapisuje się w konwersacji w trakcie, kolejno turami, więc nic nie ginie, gdy aplikacja się zamknie lub wywali. Jeśli aplikacja zniknie w trakcie rozmowy (zamknięta przesunięciem, rozładowana bateria, trwały brak sieci), serwer kończy rozmowę po minucie i zapisuje jej prawdziwą długość.
- Narzędzia ekranu, na przykład klikanie po pulpicie bota, nie są dostępne w trakcie rozmowy.

## Zacznij rozmowę słowem wybudzającym

Na komputerze i Androidzie wypowiedz frazę, żeby zacząć rozmowę na żywo z wybranym botem.

1. Otwórz **Ustawienia** → **Słowo wybudzające**.
2. Włącz **Nasłuchuj słowa wybudzającego**.
3. Ustaw **Frazę**: dwa lub trzy słowa, na przykład „hej casama”.
4. Wybierz **Zadzwoń do tego bota**.

Za pierwszym razem aplikacja pobiera otwartoźródłowy model działający na urządzeniu, około 18 MB. Nasłuchiwanie odbywa się tylko na twoim urządzeniu, gdy Casama jest otwarta. Nic nie jest nigdzie wysyłane, dopóki rozmowa się nie zacznie. Słowo wybudzające przestaje nasłuchiwać, gdy trwa rozmowa, i zaczyna ponownie, gdy się skończy.

## Gdy bot do ciebie dzwoni

<ReelEmbed id="c3" />

Bot może do ciebie zadzwonić, gdy coś jest warte przerwania i rozmowa sprawdzi się lepiej niż wiadomość. Twoje urządzenie dzwoni jak przy zwykłym połączeniu, z nazwą bota i powodem.

| Urządzenie            | Jak dzwoni                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | Systemowy ekran połączenia (CallKit), nawet gdy aplikacja jest zamknięta     |
| Android           | Pełnoekranowy ekran połączenia, nawet gdy aplikacja jest zamknięta         |
| Komputer i przeglądarka   | Dzwoniący baner nad każdym ekranem, z przyciskami **Odbierz** i **Odrzuć** |

Gdy odbierzesz, rozmowa na żywo otwiera się w tej samej konwersacji, a bot odzywa się pierwszy. Zasady:

- Dzwoni przez 45 sekund. Jeśli nie odbierzesz, dostaniesz powiadomienie z powodem.
- Obowiązują twoje godziny ciszy. W godzinach ciszy nic nie dzwoni, a gdy się skończą, dostajesz powiadomienie z powodem. Zobacz [Uwaga i powiadomienia](/guide/attention).
- Naraz dzwoni do ciebie tylko jedna rozmowa.
- Dzwoni na wszystkich twoich urządzeniach. Gdy odbierzesz lub odrzucisz na jednym, pozostałe przestają dzwonić. iPhone przestaje tylko wtedy, gdy Casama działa w tle; w przeciwnym razie dzwonek sam wygasa.
- Na Androidzie **Rozmowy na ekranie blokady** pojawia się w Ustawienia → Aplikacja, gdy Android ma wyłączone pełnoekranowe dzwonienie. Bez tego rozmowa pokazuje się jako powiadomienie; **Odbierz** w nim nadal otwiera rozmowę.
- Bot może dzwonić tylko do osoby, dla której pracuje.
- Boty mogą do ciebie dzwonić łącznie najwyżej 3 razy dziennie, a ten sam bot czeka 30 minut, zanim zadzwoni ponownie. Po przekroczeniu któregokolwiek limitu nic nie dzwoni: dostajesz jedno powiadomienie z powodem, a bot dowiaduje się, dlaczego nie mógł zadzwonić.
- Dzwonek, który nie dotarł na żadne z twoich urządzeń (brak telefonu ustawionego do rozmów i brak otwartego komputera lub przeglądarki dla banera), nie liczy się do żadnego z limitów. Bot dowiaduje się, że nie masz nic skonfigurowanego do dzwonienia, więc może to powiedzieć, a ty nadal dostajesz powiadomienie o nieodebranym połączeniu.
- Dzwonki i powiadomienia trafiają na konto zalogowane na telefonie. Wyloguj się, a telefon przestanie dostawać rozmowy ze starego konta; zaloguj się na inne, a od razu zacznie je dostawać z nowego konta, bez restartu aplikacji.
- Żeby bot w ogóle do ciebie nie dzwonił, otwórz ustawienia bota i wyłącz **Może do mnie dzwonić**. Wtedy wysyła powiadomienie.

Właściciel serwera może zmienić limity rozmów i dzwonków w konsoli administratora (**Usługi** → **Limity rozmów**); zobacz [Konfiguracja](/self-hosting/configuration).

### Konfiguracja serwera do dzwonienia na telefony

Jeśli hostujesz samodzielnie, telefony potrzebują na serwerze danych logowania do push:

| Platforma | Ustawienia                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (klucz `.p8`, wstawiony wprost lub ścieżka do pliku), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (konto usługi Firebase, tekst JSON lub ścieżka do pliku)                     |

`APNS_VOIP_TOPIC` domyślnie ma wartość `ai.casama.app.voip`. Bez tych ustawień komputer i przeglądarka nadal dzwonią przez baner, gdy aplikacja jest otwarta. Zobacz [Konfiguracja](/self-hosting/configuration).

## Limity

- Rozmowy na żywo działają tylko na Gemini Live; inni dostawcy głosu w czasie rzeczywistym nie są obsługiwani.
- W Gemini Live używaj słuchawek na komputerach stacjonarnych, jeśli bot zdaje się słyszeć sam siebie: tłumienie echa zależy od urządzenia.
- Słowo wybudzające nie jest dostępne na iOS ani w przeglądarce, a na Androidzie nasłuchuje tylko przy otwartej aplikacji.
- Boty nie mogą jeszcze dzwonić na inne numery, na przykład do firmy.
- Połączenia z dostawcami opierają się na publicznej dokumentacji każdego dostawcy i były testowane na atrapach, jeszcze nie na każdym działającym dostawcy.

## Powiązane

- [Czat](/guide/chat)
- [Uwaga i powiadomienia](/guide/attention)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Użycie i budżety](/guide/usage)
- [Limity](/guide/limits)
- [Aplikacje do czatu](/guide/chat-apps)
