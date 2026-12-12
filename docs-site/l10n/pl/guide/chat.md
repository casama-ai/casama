# Czat z botem

Czat to miejsce, w którym zlecasz botowi pracę i widzisz, jak się dzieje: jego odpowiedzi, każdy krok, pliki, które tworzy, i pytania do ciebie. Każdy bot ma własne rozmowy, a to, czego dowie się na jednym czacie, może przywołać na innych.

## Zacznij rozmowę

1. Wybierz bota na pasku bocznym (na telefonie stuknij go w **Czatach**).
2. Wpisz wiadomość w polu i wyślij.

Na komputerze Casama otwiera czat, który był ostatnio otwarty, gotowy do pisania.

Otwarcie bota prowadzi do twojego czatu **Ogólny** z nim. Tam rozmawiasz na co dzień i tam bot się odzywa: podsumowania poranne, wyniki rutyn i sugestie lądują właśnie tam.

Praca, która potrzebuje własnego miejsca, odbywa się w **temacie**:

- **Zrób to** przy sugestii otwiera temat, w którym bot wykonuje pracę, a potem wysyła jednolinijkowy wynik do czatu Ogólny, z linkiem do tematu.
- Żeby samodzielnie zacząć temat, wybierz **Nowy temat**.
- Tematy, w których coś się dzieje, pojawiają się jako chipy na górze czatu Ogólny. Najpierw **Czeka na ciebie**, potem te, nad którymi bot pracuje.
- **Wszystkie tematy** pokazuje każdy z nich. Tematy bezczynne od tygodnia przechodzą pod **Starsze**.
- W środku tematu chip **Ogólny** zabiera cię z powrotem.

Nowe tematy dostają tytuł z pierwszych wiadomości. Żeby zmienić nazwę tematu lub go przypiąć, otwórz **Tematy** z menu **Więcej** (**…**) czatu i użyj menu w jego wierszu: **Zmień nazwę**, **Przypnij** lub **Odepnij**. Przypięte tematy zostają blisko góry, po czacie Ogólny i wszystkim, co czeka na ciebie, i nigdy nie przechodzą pod **Starsze**. Czatu Ogólny nie można przemianować ani przypiąć.

Długie czaty pozostają szybkie i tanie: gdy historia czatu przekroczy około 16 000 tokenów, bot zachowuje najnowszą część słowo w słowo, a resztę w streszczeniu.

Otwarty czat pozostaje aktualny na każdym urządzeniu. Wiadomość wysłana z telefonu pojawia się, wraz z odpowiedzią bota napływającą na żywo, na laptopie z otwartym tym samym czatem; tak samo u współpracownika we wspólnym czacie albo gdy pisze do niego rutyna. Lista botów też aktualizuje się na żywo, więc bot utworzony na jednym urządzeniu pojawia się na pozostałych.

Na komputerze i w sieci **Enter** wysyła, a **Shift+Enter** zaczyna nowy wiersz. Na telefonach użyj przycisku wysyłania. Wiadomość, której jeszcze nie wysłano, jest zachowywana jako szkic, także w sieci, aż ją wyślesz albo się wylogujesz.

## Gdy bot pracuje

Bot najpierw mówi jednym krótkim zdaniem, co zamierza zrobić, a potem pracuje po cichu, a każde użyte narzędzie (polecenie, plik, przeglądarka, wyszukiwanie w sieci) pojawia się jako krok na czacie. Krótkie linijki postępu po pierwszej są wstrzymywane, chyba że minęła spokojna minuta (albo notatka jest długa), więc czat pozostaje czysty, a lista kroków pokazuje postęp. Dłuższe uruchomienia zwijają wcześniejsze kroki pod **Pokaż … wcześniejszych kroków**.

- **Zatrzymaj** kończy bieżące uruchomienie. Pojawia się w miejscu **Wyślij**, gdy pole wiadomości jest puste. Zatrzymane żądanie pozostaje zatrzymane: bot nie wróci do niego przy następnej wiadomości, chyba że poprosisz ponownie.
- **Aktywność** (otwórz menu **Więcej**, potem **Profil bota** → **Zaawansowane** → **Aktywność**) wyświetla każde uruchomienie bota. Każde uruchomienie otwiera **Oś czasu uruchomień** ze wszystkimi zdarzeniami, ich kosztem i tokenami.
- Jeśli uruchomienie się nie powiedzie, czat wyjaśnia dlaczego prostymi słowami, z **Szczegółami** i **Otwórz oś czasu uruchomień**.
- Jeśli uruchomienie zużyje wszystkie kroki lub czas, bot i tak odpowiada tym, co zdążył zrobić, co go zablokowało i co proponuje, a pod odpowiedzią pojawia się **Kontynuuj**, żeby jednym stuknięciem podjąć pracę od miejsca, w którym stanęła.
- Zapytaj bota z innego czatu, co robi, a wie o swojej pracy gdzie indziej.

### Wyślij więcej, gdy bot pracuje

Nie musisz czekać. W czacie z jednym botem zacznij pisać, gdy pracuje, a **Zatrzymaj** zamieni się w **Wyślij**. Twoja wiadomość dołącza do trwającego uruchomienia: przed następnym krokiem bot ją czyta, oznaczoną jako wysłaną podczas pracy, i decyduje, czy ją uwzględnić, przełączyć się na nią, czy najpierw skończyć. Jeśli uruchomienie skończy się, zanim ją zobaczy, wiadomość dostaje własne uruchomienie.

Czaty grupowe działają inaczej: każda wiadomość uruchamia tam nowe uruchomienia botów, które budzi. Zobacz [Czaty grupowe](/guide/group-chats).

## Załączanie plików

1. Wybierz **Załącz**, potem **Pliki**, **Biblioteka zdjęć** lub **Zrób zdjęcie**. Na komputerze i w sieci możesz też upuścić pliki na czat albo wkleić obraz przez **Cmd+V** (macOS) lub **Ctrl+V**. Na Androidzie możesz udostępnić obraz, wideo lub plik Casama z innej aplikacji.
2. Pliki są od razu przesyłane do `~/workspace/uploads` na komputerze bota. Wysyłanie czeka, aż skończą.
3. Napisz wiadomość i wyślij.

| Zasada | Limit |
| --- | --- |
| Plików na wiadomość | 10 |
| Rozmiar jednego pliku | 25 MB |
| Obrazy pokazywane też modelom wizyjnym | Pierwsze 4, do 5 MB każdy |

Każdy model widzi listę załączonych plików (ścieżka, nazwa, typ i rozmiar) i może je otworzyć na swoim komputerze. **Biblioteka zdjęć** jest dostępna na urządzeniach mobilnych i w macOS, a **Zrób zdjęcie** na urządzeniach mobilnych. Bot bez komputera nie może przyjmować załączników. Pliki trafiają na domyślny komputer bota, a jeśli go nie ma, na jego własny komputer, a w ostatniej kolejności na komputer zespołu; nigdy na inny komputer w przestrzeni roboczej.

## Pliki udostępniane przez bota

Gdy bot tworzy plik, linkuje go ścieżką na swoim komputerze, na przykład `[report.md](workspace/report.md)`. Takie pliki pojawiają się pod odpowiedzią: obrazy (PNG, JPEG, GIF, WebP) jako miniatury, a dokumenty, dane, kod, archiwa, audio i wideo jako karty plików, do 8 na odpowiedź.

Obrazy i filmy generowane przez bota pokazują się pod jego odpowiedzią same, nawet gdy bot nie ma komputera. Filmy na komputerze bota pokazują pierwszą klatkę i długość, gdy komputer jest wybudzony; oglądanie ich nigdy nie budzi uśpionego komputera.

Casama sama sprawdza każde żądanie obrazu i filmu, zanim zostanie wykonane, niezależnie od klucza i modelu, których używa bot: nie stworzy treści seksualnych z udziałem nieletnich, seksualnych ani nagich obrazów prawdziwych osób (także na podstawie przesłanego zdjęcia), ani drastycznej przemocy i brutalnych scen, a bot powie ci dlaczego.

Stuknij plik, żeby otworzyć podgląd, a potem wybierz **Otwórz**, **Zapisz** lub **Udostępnij**. Pliki bez podglądu też można otworzyć lub zapisać. Wszystko, co bot tworzy na swoim komputerze, zostaje też w jego **Plikach**; zobacz [Komputery](/guide/computers). Pliki, do których prowadzi odpowiedź, są też przechowywane w [Bibliotece](/guide/library). Jeśli odpowiedź bota prowadzi do pliku, którego nie ma, Casama każe botowi poprawić odpowiedź, zanim ją zobaczysz.

## Edycja obrazów i dokumentów bez komputera

Bot może pracować nad obrazem lub dokumentem z czatu, nawet gdy nie ma komputera albo używa twojego własnego komputera, a żadne foldery nie zostały udostępnione. Nowa kopia pojawia się pod jego odpowiedzią, a oryginał pozostaje bez zmian.

- **Obrazy:** przycinanie do ramki lub kształtu (kwadrat, 16:9, 4:5 i tak dalej), zmiana rozmiaru, obracanie, odbijanie, konwersja między PNG, JPEG i WebP albo zmniejszenie pliku. Z kopii usuwane są dane o lokalizacji i aparacie.
- **Dokumenty:** odczyt tekstu z PDF, pliku Word (.docx), CSV, Markdown, HTML lub pliku tekstowego. Zeskanowane PDF-y nie mają tekstu do odczytu.
- **PDF-y:** łączenie PDF-ów i zdjęć w jeden PDF (paragony, skany), zachowywanie, zmiana kolejności lub usuwanie stron, obracanie stron albo dzielenie PDF-a na części.
- **Nowe pliki PDF i Word:** poproś o coś „jako PDF” albo „jako dokument Word”, a bot to napisze: nagłówki, listy, tabele, cytaty, kod i obrazy z czatu, z numerami stron. Chiński, japoński i koreański też działają.
- **Kody QR:** utwórz kod dla linku, tekstu lub sieci Wi-Fi albo odczytaj ten ze zdjęcia.

Każdy plik może mieć do 50 MB, a obrazy do około 50 megapikseli. Zdjęcia HEIC z iPhone wymagają komputera bota. Zmiany wideo też wymagają jego komputera.

Bot może też tworzyć mówione audio, na przykład narrację, która odtwarza się pod jego odpowiedzią. Zobacz [Głos i rozmowy](/guide/voice#bots-that-make-spoken-audio).

## Interaktywne karty

Przy wyborach i krótkich formularzach bot może pokazać na czacie interaktywną kartę zamiast prosić o wpisanie odpowiedzi: przyciski, chipy z opcjami, kilka pól. Korzystają z nich wywiad konfiguracyjny i czat powitalny.

- Stuknij przycisk albo wypełnij pola i wyślij. Twoja odpowiedź idzie jako zwykła wiadomość podsumowująca twój wybór.
- Lista odpowiedzi jest oznaczona literami (A, B, C…). Karta z dwoma lub więcej pytaniami zadaje je po kolei: odpowiedz i stuknij **Dalej** albo **Pomiń**; ostatni krok ma własny przycisk karty.
- Karta, na którą odpowiedziano, zostaje w wątku, przyciemniona i oznaczona jako **Wysłano**.
- Bot pokazuje jedną kartę naraz i czeka na twoją odpowiedź, zanim pójdzie dalej.
- Przycisk wysyłania formularza może pozostać wyłączony, dopóki wymagane pola nie zostaną poprawnie wypełnione, na przykład imię lub prawidłowy e-mail. Najedź na niego albo przytrzymaj, żeby zobaczyć, czego brakuje.
- Karta może pokazać mapę albo odtworzyć wideo lub klip audio przyciskiem odtwarzania.
- Boty nie proszą o hasła ani klucze na karcie, bo to, co wyślesz, zostaje na czacie. Proszą o nie chronioną kartą, która zapisuje wartość w twoich sekretach.
- Linki na karcie otwierają się w przeglądarce, i tylko dla adresów internetowych.
- Jeśli karty nie da się narysować, zobaczysz „Nie udało się pokazać tej części odpowiedzi.”

Karty używają otwartego protokołu A2UI i są rysowane natywnie przez aplikację, w jej własnym motywie. Pokazanie karty nigdy nie wymaga twojego zatwierdzenia.

## Użyj umiejętności przez /

Żeby mieć pewność, że bot zastosuje konkretną umiejętność, dołącz ją do wiadomości.

1. Wpisz `/` w pustym polu wiadomości. Włączone umiejętności bota pojawią się pod **Dołącz umiejętność**.
2. Pisz dalej, żeby filtrować, a potem wybierz umiejętność. Pojawia się jako chip nad polem.
3. Napisz wiadomość i wyślij.

Bot wczytuje instrukcje umiejętności, zanim zacznie. Do jednej wiadomości możesz dołączyć do pięciu umiejętności. Zobacz [Umiejętności](/guide/skills).

## Edytuj i wyślij ponownie

Możesz zmienić wysłaną wiadomość i ponownie uruchomić rozmowę od tego miejsca.

1. Przytrzymaj swoją wiadomość (albo kliknij ją prawym przyciskiem myszy) i wybierz **Edytuj**.
2. Zmień tekst i wyślij. Bot odpowie na nową wersję.

Oryginalna wersja i jej odpowiedzi są zachowywane. Wiadomości z więcej niż jedną wersją pokazują strzałki (**Poprzednia wersja**, **Następna wersja**) do przełączania. Załączniki i umiejętności z oryginału idą razem. Do modelu trafia tylko pokazywana wersja.

Edycja działa na twoich własnych wiadomościach w czatach z jednym botem i nie podczas trwającego uruchomienia.

## Działania na wiadomościach

Myszą najedź na wiadomość, żeby zobaczyć jej działania na małym pasku pod nią. Prawy przycisk dodaje je do menu tekstu. Na ekranie dotykowym przytrzymaj wiadomość: dymek lekko się zmniejsza, gdy trzymasz, a potem otwiera się menu.

| Działanie | Co robi |
| --- | --- |
| **Kopiuj** | Kopiuje tekst. |
| **Edytuj** | Tylko twoje własne wiadomości; zobacz wyżej. |
| **Czytaj na głos** | Czyta odpowiedź głosem bota. Zobacz [Głos i rozmowy](/guide/voice). |
| **Zaznacz tekst** | Otwiera tekst, żeby można było zaznaczyć jego fragment (tylko menu). |
| **Udostępnij** | Otwiera systemowe okno udostępniania. |
| **Wygeneruj ponownie** | Przy odpowiedzi bota: zadaje to samo pytanie jeszcze raz. Stara odpowiedź jest o jedną strzałkę dalej, jak przy edycji. Tylko w czatach z jednym botem. |
| **Usuń wiadomość** | Usuwa jedną wiadomość dla wszystkich na czacie. Otaczające ją wiadomości zostają. |

Wygeneruj ponownie i Usuń wiadomość są ukryte, gdy bot pracuje. Możesz usuwać własne wiadomości; osoba, która zaczęła czat, i osoby zarządzające botem mogą usunąć dowolną wiadomość.

## Kiedy wysłano wiadomości

Czat umieszcza małą etykietę przy zmianie dnia („Dziś · 15:42”, „Wczoraj · 9:05”, „pon., 16 lis · 8:15”), a w obrębie dnia godzinę po przerwie trwającej godzinę lub dłużej. Czas samej wiadomości jest w jej menu: na górze po przytrzymaniu albo na końcu paska po najechaniu myszą (najedź na godzinę, żeby zobaczyć pełną datę). Czytniki ekranu odczytują godzinę po każdej wiadomości.

## Reakcje

Zareaguj emoji na dowolną wiadomość, swoją lub bota:

- **Dotyk:** przytrzymaj wiadomość i stuknij jedno z 👍 ❤️ 😂 😮 😢 👎 na górze menu albo **+**, żeby wybrać dowolne emoji. Stuknij wiadomość dwa razy, żeby wysłać ❤️.
- **Mysz:** najedź na wiadomość i kliknij buźkę na jej pasku albo kliknij prawym przyciskiem i wybierz **Zareaguj**.

Każde emoji pokazuje się jako chip pod wiadomością z liczbą osób, które zareagowały; twoje jest obwiedzione. Stuknij chip, żeby dodać tę reakcję, albo stuknij swój, żeby ją cofnąć. Przytrzymaj chip (prawy przycisk myszy), żeby zobaczyć, kto zareagował, z zakładką dla każdego emoji; stuknij tam własny wiersz, żeby usunąć swoją reakcję.

Masz jedną reakcję na wiadomość: wybranie innego emoji ją zastępuje. Wszyscy na czacie widzą reakcje na bieżąco, na każdym urządzeniu. Reakcje nie wysyłają powiadomień.

**Bot je widzi.** Reakcja nigdy nie rozpoczyna uruchomienia; następnym razem, gdy bot pracuje na tym czacie, jego historia zawiera reakcje na wcześniejsze wiadomości. 👍 lub ❤️ mówi mu, że odpowiedź się sprawdziła; 👎 lub 😢 liczy się jak poprawka, a przy odpowiedzi, która użyła umiejętności, może skłonić bota do zaproponowania lepszej wersji umiejętności (zobacz [Umiejętności](/guide/skills)).

**Bot też od czasu do czasu reaguje.** Gdy w twojej wiadomości jest uczucie (dobra wiadomość, żart, coś miłego, coś trudnego), bot może dać na nią emoji i nadal napisać odpowiedź. Wybiera dowolne pasujące emoji, nie tylko szybką szóstkę. Wiadomość, która nie wymaga odpowiedzi, na przykład „dzięki”, może dostać tylko 👍. Większość wiadomości nie dostaje reakcji: po zareagowaniu na jedną twoją wiadomość bot pomija trzy następne. Powiedz botowi, żeby przestał reagować, a przestanie i zapamięta to na później. Na czatach, które przyszły z aplikacji do czatu, reakcja bota widoczna jest też tam (zobacz [Aplikacje do czatu](/guide/chat-apps#reactions)).

## Znajdź na czacie

Otwórz menu **Więcej** (**…**) i wybierz **Znajdź na czacie** albo naciśnij **Cmd+F** (macOS) lub **Ctrl+F**. Pisz, żeby zobaczyć dopasowania i przechodzić między nimi. Wyszukiwanie przeszukuje dotąd wczytane wiadomości; przewiń w górę, żeby wczytać starsze.

## Usuń czat

1. Na czacie otwórz menu **Więcej** (**…**) i wybierz **Usuń czat**. Czat możesz też usunąć z **Tematów**: użyj menu w jego wierszu. Jeśli usuniesz czat Ogólny, twój najnowszy temat staje się czatem Ogólnym.
2. Jeśli bot stworzył coś na tym czacie, potwierdzenie to zlicza i oferuje **Usuń też N elementów stworzonych tutaj**. Opcja jest wyłączona, dopóki jej nie zaznaczysz.
3. Potwierdź.

Wiadomości, zdjęcia i pliki czatu są usuwane dla wszystkich, którzy go widzą. Rekordy użycia zostają, a to, co bot zapamiętał z czatu, zostaje w jego pamięci. Usunięty czat z jednym botem zaczyna się od nowa; usunięty czat grupowy cofa cię do twoich czatów. Nie możesz usunąć czatu, gdy bot w nim pracuje.

Możesz usuwać czaty rozpoczęte przez ciebie. Osoby zarządzające botem mogą usunąć dowolny czat z nim. Żeby wyczyścić wszystko naraz, otwórz profil bota i wybierz **Usuń wszystkie czaty**; czaty grupowe i czaty, w których bot jest zajęty, zostają. Żeby usunąć jedną wiadomość, użyj **Usuń wiadomość** (zobacz [Działania na wiadomościach](#message-actions)).

## Eksport lub udostępnienie czatu

Na razie działają przez [API](/develop/api); aplikacja nie ma jeszcze na nie przycisku.

- **Eksport:** `GET /v1/conversations/{id}/export` pobiera czat jako Markdown albo jako JSON z `?format=json`. Każda wiadomość ma autora, czas, tekst i nazwy załączonych plików. Zawiera tylko wersję czatu, która jest pokazywana, i tylko to, co możesz zobaczyć.
- **Link tylko do odczytu:** `POST /v1/conversations/{id}/share` z `{"public": true}` zwraca link, który pokazuje czat tylko do odczytu każdemu, kto go ma. Załączniki są wymienione z nazwy, nie udostępniane. Ponowne udostępnienie daje nowy link i unieważnia stary; `{"public": false}` kończy udostępnianie.

Udostępnić go mogą tylko osoba, która zaczęła czat, i osoby zarządzające botem. Prywatnego czatu z danymi osobistymi z twoich urządzeń nie można udostępnić.

## Rutyny na twoim czacie

Gdy poprosisz bota na czacie, żeby coś zrobił później („przypomnij mi za godzinę”, „w każdy dzień roboczy o 9”), tworzy rutynę bez pytania cię o zgodę. Wyniki rutyny wracają na ten sam czat, z powiadomieniem. W wątku uruchomienie zaczęte przez rutynę pokazuje się jako **Uruchomiono rutynę „…”**, a nie jako wiadomość od ciebie.

Rutyny utworzone w Ustawieniach i poranne podsumowania trafiają na twój czat **Ogólny** z tym botem. Zobacz [Rutyny](/guide/routines).

## Szukaj

Wyszukiwanie znajduje wiadomości, czaty, wpisy w pamięci, umiejętności, rutyny, zgłoszenia i pliki w całej przestrzeni roboczej.

- **Komputer i sieć:** naciśnij **Cmd+K** (macOS) lub **Ctrl+K** albo użyj przycisku wyszukiwania na pasku bocznym.
- **Telefony:** przycisk wyszukiwania w nagłówku **Czatów**, obok **+**.

Zanim zaczniesz pisać, wyszukiwanie podpowiada, dokąd iść: **Ostatnie** wyszukiwania (zapamiętane na tym urządzeniu), **Wróć do** z botami z ostatnich rozmów, **Czeka na ciebie**, gdy coś na ciebie czeka, i **Przejdź do** dla Szybkiego pytania, Zadań, Umiejętności i Ustawień.

Od pierwszej litery pasujące boty i miejsca pokazują się pod **Najlepszymi trafieniami**. Od dwóch liter dołączają do nich wyniki z serwera, pogrupowane według typu. Stuknij chip pod polem (**Wszystkie**, **Czaty**, **Pamięć**, **Umiejętności**, **Rutyny**, **Zgłoszenia** lub **Pliki**), żeby szukać tylko tego rodzaju; każdy chip pokazuje, ile znalazł. Jeśli nic nie pasuje, **Zapytaj … o „…”** zaczyna Szybkie pytanie do bota z ostatniej rozmowy.

Wyniki otwierają sam element: wiadomość otwiera swój czat przewinięty do niej, wpis w pamięci otwiera swój edytor, rutyna jest podświetlana na swojej liście, zgłoszenie otwiera swój arkusz, a pliki otwierają się w podglądzie. Na tablecie lub komputerze użyj klawiszy strzałek i **Enter**, żeby otworzyć wynik, i **Esc**, żeby wyczyścić lub zamknąć. Wyszukiwanie obejmuje tylko boty i czaty, które możesz zobaczyć.

Wyszukiwanie plików sprawdza nazwy i zawartość w `~/workspace` na maksymalnie trzech komputerach, które są wybudzone. Uśpione komputery nie są budzone na potrzeby wyszukiwania; uruchom jeden, żeby uwzględnić jego pliki. Przy włączonym szyfrowaniu w spoczynku wyszukiwanie dopasowuje tytuły i sens, a nie dokładne słowa w zaszyfrowanym tekście. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Skróty

| Skrót | Gdzie | Co robi |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | Aplikacja na komputer i w sieci | Otwiera wyszukiwanie. |
| **Cmd+F** / **Ctrl+F** | Na czacie, aplikacja na komputer i w sieci | Znajdź na czacie. |
| **Cmd+V** / **Ctrl+V** | Na czacie, aplikacja na komputer i w sieci | Załącza obraz ze schowka. |
| **Cmd+Shift+K** lub **Ctrl+Shift+K** | Aplikacja na komputer, w dowolnym miejscu na komputerze | Otwiera **Szybkie pytanie**: krótką prośbę, która rozpoczyna nowy czat z wybranym botem. |
| **Zapytaj bota**, **Uruchom rutynę**, **Co na mnie czeka** | Siri, Spotlight i Skróty na iOS 16 i macOS 13 lub nowszym. Wyślij, Szkic, Szukaj i Otwórz czat wymagają iOS 27 lub macOS 27. | Zobacz [Siri](#siri). |
| **Szybkie pytanie**, **Zapytaj …**, **Uruchom …** | Przytrzymaj ikonę aplikacji na Androidzie | Szybkie pytanie, zapytaj jednego z pierwszych dwóch botów albo uruchom pierwszą rutynę. |

## Siri

**Dostępne w następnej aktualizacji aplikacji.** Aplikacje w sklepach nie mają jeszcze tych działań Siri.

Na iPhone lub komputerze Mac powiedz „Zapytaj Casama”, „Uruchom rutynę w Casama” albo „Co na mnie czeka w Casama”, albo użyj tych samych działań w Skrótach i Spotlight. Siri najpierw prosi o odblokowanie.

Na iPhone Siri potrzebuje zainstalowanej aplikacji Apple **Skróty**. Jeśli ją usunięto, Siri nie zna działań Casama: zainstaluj ją ponownie z App Store. Za pierwszym razem iOS pyta „Włączyć skróty Casama z Siri?”: stuknij **Włącz**.

- **Zapytaj bota** zaczyna nowy czat z botem, którego nazwiesz, albo z tym z ostatniej rozmowy (Siri mówi, który odpowiedział), i odczytuje odpowiedź bez otwierania aplikacji. Odpowiedź, która trwa dłużej, jest kontynuowana: Siri mówi, że bot nadal pracuje, a gdy skończy, dostajesz powiadomienie.
- Pytanie w nowej Siri to dwa kroki: powiedz „Zapytaj Casama”, poczekaj, aż Siri zapyta, o co chcesz zapytać, i powiedz pytanie. Jeśli powiesz wszystko jednym tchem, Siri często odpowiada sama albo używa innej aplikacji (przy „wyślij mi e-mail …” aplikacji Mail).
- **Uruchom rutynę** startuje ją od razu; wynik przychodzi tak, jak gdy działa sama.
- **Co na mnie czeka** mówi, ile próśb, przejęć kontroli i sugestii na ciebie czeka.
- Jeśli bot najpierw potrzebuje twojego OK, Siri to mówi: odpowiedz w aplikacji.
- Przy włączonej blokadzie aplikacji lub opcji **Ukryj treść odpowiedzi** Siri nie czyta odpowiedzi na głos. Zobacz [Prywatność](/guide/privacy#siri-and-spotlight).

Na iOS 27 i macOS 27 Siri używa też z Casama działań Apple dla wiadomości i wyszukiwania:

- **Wyślij wiadomość**: powiedz „Powiedz Milo w Casama, żeby sprawdził pogodę” (użyj nazwy dowolnego bota). Siri pokazuje podgląd z twoimi słowami, **Anuluj** i **Wyślij**. Po **Wyślij** Siri mówi, że wysłano. To zaczyna nowy czat z tym botem. Odpowiedź przychodzi do aplikacji i jako powiadomienie; Siri na nią nie czeka. Głosem wysyłasz tylko tekst: zdjęcia, pliki, miejsca i zaplanowane wysyłki dodajesz w aplikacji.
- **Szkic wiadomości**: powiedz „Napisz szkic wiadomości do Milo w Casama o treści …”. Siri pokazuje ten sam podgląd. Na iOS 27 Siri wysyła ją, gdy stukniesz **Wyślij**.
- **Szukaj**: powiedz „Szukaj w Casama faktur”, żeby otworzyć wyszukiwanie Casama z tymi słowami.
- **Otwórz czat**: Siri potrafi otworzyć jeden z twoich czatów po tytule.
- Żeby znaleźć bota po nazwie, Siri używa nazw, które Casama umieszcza w Spotlight. Wysyłanie głosem wymaga więc włączonej opcji **Pokazuj w Spotlight i Siri** i wyłączonej blokady aplikacji. Przy włączonej blokadzie aplikacji nic nie jest udostępniane Spotlight ani Siri, a Siri nie znajdzie twoich botów po nazwie: może wybrać kontakt o podobnej nazwie i powiedzieć, że coś poszło nie tak.

Na iOS 18 i macOS 15 lub nowszym twoje boty, rutyny i tytuły czatów pokazują się w Spotlight. Na iOS 27 i macOS 27 każdy bot i czat pokazuje się raz. Stuknięcie bota otwiera jego czat, stuknięcie rutyny otwiera ekran **Rutyny** jej bota, a stuknięcie tytułu czatu otwiera ten czat. **Ustawienia → Prywatność → Pokazuj w Spotlight i Siri** to wyłącza.

## Offline

Aplikacje mobilne i na komputer przechowują kopię tego, co ci pokazały: twoje przestrzenie robocze, boty i ostatnie 100 wiadomości każdego otwartego czatu. Czaty otwierają się natychmiast z tej kopii i odświeżają z serwera.

Gdy jesteś offline, aplikacja nadal się otwiera i pozostaje zalogowana. Zapisane boty i wiadomości pozostają widoczne, a czat pokazuje **Offline. Wyświetlanie zapisanych wiadomości.** z przyciskiem **Spróbuj ponownie**. Interaktywne karty nie są zapisywane. Kopia jest usuwana po wylogowaniu.

## Ograniczenia

- Aplikacja internetowa nie przechowuje kopii offline, tylko niewysłane szkice.
- Edycja i ponowne wysłanie oraz Wygeneruj ponownie działają tylko w czatach z jednym botem. W czatach grupowych wiadomości są trzymane w jednej linii.
- Udostępnianie plików do Casama z innej aplikacji przekazuje pliki na Androidzie. Na iOS przekazuje tylko tekst.
- Eksportu i linków tylko do odczytu nie ma jeszcze w aplikacji; użyj API.
- Umiejętności wybrane przez `/` nie idą z wiadomością wysłaną, gdy bot pracuje.
- Reakcje nie pojawiają się w wyszukiwaniu, eksportach ani linkach tylko do odczytu.
- Streszczenie rozmowy zrobione przed edycją (długie czaty są streszczane w miarę rośnięcia) może nadal wspominać drugą wersję.
- Frazy Siri wymagają iOS 16 lub macOS 13; starsze systemy ich nie oferują. Spotlight wymaga iOS 18 lub macOS 15.
- **Zapytaj bota** i **Wyślij wiadomość** w Siri za każdym razem zaczynają nowy czat; nie mogą jeszcze kontynuować istniejącego.
- Siri czeka około 20 sekund na odpowiedź na **Zapytaj bota**; dłuższe przychodzą jako powiadomienie.

## Powiązane

- [Boty i modele](/guide/bots)
- [Czaty grupowe](/guide/group-chats)
- [Umiejętności](/guide/skills)
- [Rutyny](/guide/routines)
- [Autonomia i zatwierdzenia](/guide/autonomy)
