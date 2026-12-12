# Komputery

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Każdy bot pracuje na własnym komputerze z systemem Linux w piaskownicy: powłoka, folder domowy, który zostaje między czatami, przeglądarka, w której pozostaje zalogowany, a na komputerach z pulpitem ekran, który możesz oglądać i sterować nim. Ta strona pomaga zrozumieć, co jest na komputerze, jak usypia i się budzi oraz jak wkroczyć, gdy bot potrzebuje pomocy.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Jeśli prowadzisz własny serwer, konfiguracja dostawców (Docker, gVisor, E2B, Daytona) jest na stronie [Komputery na własnym serwerze](/self-hosting/computers).

<ReelEmbed id="g3" />

## Komputery zespołu, prywatne i osobiste

| Rodzaj | Kto go używa | Pokazywany w aplikacji jako |
| --- | --- | --- |
| Komputer zespołu | Każdy bot w przestrzeni roboczej, który nie ma własnego komputera. Jeden na przestrzeń roboczą. | **Komputer zespołu** |
| Prywatny komputer | Jeden bot. Jego pliki są oddzielone od komputera zespołu. | **Komputer: {bot}** |
| Twój własny komputer | Boty, które dopuścisz, przez aplikację na komputer. To drugie miejsce, w którym mogą pracować, a nie zamiennik ich własnego. Zobacz [Twój własny komputer](/guide/companion). | **To urządzenie** |

Bot bez ustawienia używa swojego prywatnego komputera, jeśli go ma, a w przeciwnym razie komputera zespołu. Żeby wybrać inny, otwórz **Profil bota → Komputer** i wybierz **Automatycznie** albo konkretny komputer. Ta lista pokazuje tylko komputery, które mogą być własnymi komputerami bota. Twojego własnego komputera na niej nie ma: ma własny wiersz, **Twój komputer**, w którym wybierasz, gdzie bot pracuje dla ciebie. Zobacz [Gdzie pracuje bot](/guide/companion#where-a-bot-works).

Komputerem zespołu zarządzają administratorzy przestrzeni roboczej. Kto zarządza botem, zarządza jego prywatnym komputerem. Boty nigdy nie dzielą komputera między przestrzeniami roboczymi.

## Utwórz prywatny komputer

1. Otwórz **Ustawienia → Zaawansowane → Komputery**.
2. Stuknij **Nowy komputer**.
3. Wybierz bota w **Dla bota** i nadaj komputerowi **Nazwę**.
4. Włącz **Z pulpitem**, jeśli chcesz ekran, który można oglądać na żywo. Zużywa więcej pamięci.
5. Stuknij **Utwórz**.

Karta każdego komputera mówi, czym jest ta maszyna: czyja jest, jaki ma system i rozmiar (na przykład `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), plakietkę **Zapisano**, gdy jego pliki są zachowywane po zatrzymaniu, i kiedy był ostatnio używany. Z tej samej listy menu **Więcej** każdego komputera oferuje **Zarządzaj**, **Uruchom ponownie**, **Resetuj…**, **Podgląd na żywo** (komputery z pulpitem), **Przełącz na pulpit** lub **Przełącz na tryb bez pulpitu**, **Zmień nazwę** i **Usuń**. Usunięcie komputera usuwa też jego pliki, migawki i punkty przywracania. Komputer zespołu nie ma opcji **Usuń**.

## Co jest na komputerze

Każdy komputer startuje z obrazu Casama, opartego na Ubuntu 24.04:

| Obszar | W zestawie |
| --- | --- |
| Powłoka i narzędzia | bash, git, curl, wget, jq, ripgrep, zip i unzip, nano, vim, klient OpenSSH, ffmpeg, narzędzia do budowania |
| Języki | Node.js 24, Python 3 z pip i venv |
| Dokumenty | LibreOffice, pandoc, Poppler, qpdf i Tesseract, dla umiejętności PDF, Word, Excel i PowerPoint |
| Przeglądarka | Chromium, sterowany przez bota przez agent-browser |
| Tylko komputery z pulpitem | Pulpit z paskiem zadań (**Przeglądarka**, **Terminal**, **Edytor tekstu**), narzędzia dostępności, żeby bot mógł używać aplikacji, i streamer podglądu na żywo |

Bot pracuje jako nieuprzywilejowany użytkownik o nazwie `casama`, a jego folder domowy to jedyne miejsce, które się zachowuje. W domyślnym dostawcy Docker reszta systemu plików jest tylko do odczytu, więc dodatkowe narzędzia instaluj w folderze domowym: `pip install` instaluje dla użytkownika, a `npm install -g` pod `~/.npm-global`. `/tmp` to 1 GB miejsca roboczego, czyszczonego, gdy komputer usypia.

Domyślnie komputer u dostawcy Docker dostaje 1 CPU i 1 GB pamięci. Operator twojego serwera może zmienić te domyślne wartości.

W Casama Cloud twój plan ustala rozmiar każdego komputera i ile może działać naraz:

| Plan | Rozmiar każdego komputera | Działających naraz |
| --- | --- | --- |
| **Darmowy** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPU, 2 GB | 2 |
| **Max** | 4 CPU, 4 GB | 2 |

Gdy jesteś przy limicie, a coś potrzebuje kolejnego komputera, Casama usypia ten, którego nikt nie używał przez 2 minuty. Jeśli każdy działający komputer jest w użyciu, nowy nie startuje, a aplikacja proponuje większy plan. Zobacz [Użycie i plany](/guide/usage). Serwery hostowane samodzielnie nie mają takich limitów.

## Komputery bez pulpitu i z pulpitem

Nowe komputery są **Bez pulpitu**, chyba że włączysz pulpit. Komputer bez pulpitu ma powłokę, pliki i przeglądarkę, ale nie ma ekranu. Jego karta **Ekran** pokazuje otwartą stronę przeglądarki bota, odświeżaną co 5 sekund, i pozostaje pusta, dopóki bot nie otworzy strony.

Gdy bot pracuje na swoim komputerze na czacie, który masz otwarty, **kursor** w kolorze bota pokazuje, gdzie zaraz kliknie lub wpisze: płynie do miejsca, robi kółko przy kliknięciu i pokazuje trzy kropki, gdy wpisywany jest tekst. Widzisz go na karcie Ekran, w podglądzie na żywo i na małej karcie ekranu na czacie. Aplikacja rysuje go nad obrazem; to nie jest prawdziwy wskaźnik myszy komputera i nigdy nie pokazuje, co jest wpisywane. Znika, gdy bot skończy albo przejmiesz kontrolę. Przy włączonym ograniczeniu ruchu nie płynie.

Komputer z **Pulpitem** dodaje prawdziwy ekran, który możesz oglądać i sterować nim na żywo, a bot może używać aplikacji pulpitu. Na komputerze z pulpitem przeglądarka bota działa jako widoczne okno, więc po przejęciu kontroli widzisz dokładnie to, co bot.

Żeby przełączyć, stuknij **Przełącz na pulpit** na karcie Ekran albo użyj **Przełącz na pulpit** lub **Przełącz na tryb bez pulpitu** w menu **Więcej** komputera. Działający komputer uruchamia się ponownie w nowym profilu, a jego pliki są zachowane.

Jeśli bot na komputerze bez pulpitu poprosi o przejęcie kontroli, na przykład żeby się zalogować, Casama przełącza ten komputer na profil z pulpitem i otwiera bieżącą stronę bota w widocznym oknie. Przy następnym uśpieniu po przejęciu wraca do trybu bez pulpitu, ponieważ pulpit zużywa więcej pamięci. Pulpit wybrany samodzielnie zostaje pulpitem.

## Panel komputera

Komputer bota otworzysz na jeden z tych sposobów:

- Na czacie na szerokim ekranie stuknij **Pokaż komputer** po prawej stronie nagłówka. Panel otwiera się obok czatu.
- Na czacie na telefonie lub w wąskim oknie otwórz menu **Więcej** i stuknij **Komputer**. Gdy bot pracuje na swoim komputerze, w nagłówku czatu pojawia się też przycisk komputera z żywą kropką.
- Z **Ustawienia → Zaawansowane → Komputery** wybierz **Zarządzaj** w menu komputera.

Panel pokazuje nazwę i stan komputera, z **Uśpij** lub **Wybudź**, oraz cztery karty: **Ekran**, **Terminal**, **Pliki** i **Zarządzaj**. Gdy komputer jest włączony, nagłówek pokazuje małe wskaźniki CPU, pamięci i dysku; dysk robi się bursztynowy przy 80% i czerwony przy 90%, a stuknięcie wskaźnika otwiera **Zarządzaj**.

Na szerokich ekranach możesz zmieniać rozmiar panelu bocznego: przeciągnij jego lewą krawędź. Zostaje między 360 px a 60% okna, a czat zawsze zachowuje co najmniej 420 px. Kliknij krawędź dwukrotnie, żeby zresetować. Szerokość jest zapamiętywana na tym urządzeniu.

### Stany, które zobaczysz

Pokazywany stan jest sprawdzany z piaskownicą przy każdym wyświetleniu listy komputerów, więc komputer, który mówi **Działa**, naprawdę działa. Panel odświeża się sam, gdy jest widoczny: co 3 sekundy, gdy komputer się budzi, w przeciwnym razie co 10 sekund, i znów po powrocie do aplikacji.

| Stan | Znaczenie |
| --- | --- |
| **Konfigurowanie** | Komputer jest tworzony po raz pierwszy. |
| **Uruchamianie** | Budzi się i przywraca swoje pliki. |
| **Działa** / **Bezczynny** | Jest wybudzony i gotowy. |
| **Przechodzi w stan uśpienia** | Jego pliki są zapisywane, zanim się zatrzyma. |
| **Uśpiony** | Jego pliki są zapisane, a on nie działa. Budzi się, gdy jest potrzebny. |
| **Zatrzymany** | Został zatrzymany. |
| **Błąd** | Coś poszło nie tak. Panel pokazuje błąd, a **Spróbuj ponownie** ponawia próbę. |

## Uśpienie i wybudzenie

Komputer idzie spać po 5 minutach bez pracującego na nim bota, bez uruchomionych poleceń i bez nikogo, kto go używa. Używanie oznacza pisanie lub klikanie w terminalu albo podglądzie na żywo, gdy jesteś w aplikacji; podgląd na żywo lub terminal zostawiony w tle się nie liczy. Żeby wybrać dłuższy czas (15, 30 lub 60 minut) dla jednego komputera, ustaw **Usypia po** w sekcji **Zarządzaj**. Dłuższy czas kosztuje więcej. Uśpienie zapisuje folder domowy (twoje pliki, przestrzeń roboczą bota i profil jego przeglądarki) w magazynie i zatrzymuje komputer, więc uśpiony komputer nic nie kosztuje.

Budzi się sam, gdy bot znów go potrzebuje albo otworzysz podgląd na żywo. Możesz też stuknąć **Wybudź** w panelu albo **Uśpij**, żeby uśpić go teraz. Wszystko w folderze domowym wraca, także logowania w przeglądarce.

### Aktualizacje

Gdy jest gotowy nowszy system (nowe narzędzia i poprawki), działający komputer pokazuje **Dostępna aktualizacja** pod nagłówkiem, a menu **⋯** podglądu na żywo ma **Aktualizuj komputer**. Aktualizacja uruchamia komputer ponownie: pliki zostają, otwarte okna i działające programy się zamykają. Moment wybierasz sam: **Aktualizuj teraz** albo **Później**, żeby ukryć kartę na dobę. Jeśli bot pracuje na komputerze albo polecenie wciąż działa, aplikacja o tym mówi i pyta, zanim ruszy dalej. Komputer aktualizuje się też sam przy każdym uśpieniu i wybudzeniu, więc większość nigdy nie pokazuje karty na długo. Nic nie aktualizuje komputera, gdy ty lub bot go używacie.

## Pliki

Karta **Pliki** przegląda folder domowy komputera. Możesz otwierać foldery, iść **W górę**, **Pobrać** plik, **Przesłać** pliki ze swojego urządzenia i **Usuwać** pliki. Pliki tworzone przez boty i pliki, które przesyłasz, pokazują się tu oba.

Pliki załączone na czacie są przesyłane do `~/workspace/uploads` na komputerze bota. Gdy bot linkuje stworzony przez siebie plik, na przykład `[report.md](workspace/report.md)`, stuknij link, żeby zobaczyć podgląd i otworzyć, zapisać lub udostępnić plik. Zobacz [Czat](/guide/chat).

Karta **Terminal** otwiera powłokę na tym samym komputerze, którego używają boty, żeby można było zobaczyć i naprawić to, co zrobiły. Stuknij **Połącz**, żeby zacząć sesję.

### Zapisane pliki nieużywanej przestrzeni roboczej

Jeśli nikt nie używał przestrzeni roboczej przez 6 miesięcy, zapisane pliki jej komputerów w chmurze (zapisany folder domowy i punkty przywracania) są usuwane. Dostajesz e-mail i powiadomienie push 14 dni i 3 dni wcześniej. Komputer zostaje i startuje od nowa, z notatką o tym, co się stało. Żeby zachować pliki, najpierw je pobierz: na uśpionym komputerze otwórz **Zarządzaj → Twoje dane** i stuknij **Pobierz zapisane pliki**, żeby dostać `.tar.gz` folderu domowego. Nie budzi to komputera. Zobacz [Nieaktywne konta](/guide/privacy#inactive-accounts).

## Przeglądarka i logowania

Przeglądarka bota trzyma swój profil w folderze domowym, więc pliki cookie i logowania przetrwają uśpienie, wybudzenie i przywracanie. Zaloguj się raz, a bot pozostaje zalogowany.

Komputer ma jedną przeglądarkę i jeden ekran, więc jedna praca korzysta z nich naraz. Gdy bot pracuje na dwóch czatach jednocześnie i oba potrzebują przeglądarki, drugi czeka na pierwszy do półtorej minuty; jeśli przeglądarka nadal jest zajęta, bot robi to, co jej nie wymaga, albo mówi ci, że czeka. Na komputerze zespołu to samo dotyczy botów między sobą.

Gdy witryna potrzebuje ciebie, na przykład CAPTCHA, klucza dostępu albo zatwierdzenia na telefonie, bot może poprosić o przejęcie kontroli. Robisz to sam w podglądzie na żywo, a nic, co wpiszesz, nie trafia do bota. Na iPhone, iPad, Androidzie, komputerze Mac i Linux bot może też zaproponować otwarcie witryny w [przeglądarce w aplikacji](/guide/in-app-browser) Casama wprost na twoim urządzeniu. Kod dwuetapowy to co innego: bot pokazuje wtedy kartę z kodem, nigdy przejęcie kontroli (zobacz [Kody logowania](./connections.md#sign-in-codes)). Więcej w [Przejmij kontrolę](#take-control-and-hand-back).

## Zarządzanie komputerem

Karta **Zarządzaj** to miejsce, gdzie naprawiasz komputer, widzisz, ile kosztuje i co zawiera, i ustawiasz, kiedy usypia. Jej oglądanie nigdy nie budzi komputera ani nie utrzymuje go w gotowości; niektóre części wypełniają się tylko wtedy, gdy jest włączony.

| Sekcja | Co robi |
| --- | --- |
| **Coś nie działa jak powinno?** | Poprawki do wypróbowania po kolei: **Uruchom ponownie** (około 20 sekund, nic nie ginie), **Zresetuj system** (świeży system; `~/workspace` zostaje) i **Wymaż wszystko** (jak nowy). |
| **Punkty przywracania** | Zapisane kopie folderu domowego. Stuknij **Przywróć** przy jednej z nich albo **Zapisz punkt przywracania teraz**. |
| **Miejsce na dysku** | Co zapełnia dysk: twoje pliki, aplikacje i narzędzia, pamięci podręczne, przeglądarka i inne. **Zwolnij miejsce** usuwa tylko pamięci podręczne, nigdy twoich plików, narzędzi, ustawień ani logowań. |
| **Uruchomione teraz** | Programy na komputerze, od najbardziej obciążających. **Zatrzymaj** kończy jeden; własnych części komputera nie można zatrzymać. |
| **Usypia po** | 5, 15, 30 lub 60 minut bez użycia. |
| **Ten miesiąc** | Jak długo komputer był włączony, ile kosztował i słupek na każdy dzień. |
| **Używany przez** | Boty, które używają tego komputera. Na stronie komputera osobistego ta sama lista nazywa się **Dopuszczone boty**. |
| **Historia** | Co się wydarzyło, zdaniami: wybudzenie, uśpienie, ponowne uruchomienie, reset, zapisany punkt przywracania i kto to zrobił. |
| **Pobierz wszystkie pliki** | Archiwum zip z `~/workspace`, do 1 GB. |

Bot zachowuje własny komputer w chmurze, nawet gdy wpuścisz go na swój. Włącz bota w **Dopuszczone boty**, a będzie mógł pracować także na twoim komputerze, ale tylko przy zadaniach, które sam uruchomisz. Otwórz bota i wybierz **Działa na**: **Automatycznie** (własny komputer, chyba że zadanie potrzebuje twojego), **Tylko komputer bota** lub **Tylko mój komputer**. Przy ostatnim twój komputer musi być włączony.

Reset najpierw zapisuje punkt przywracania „Przed resetem” (domyślnie włączone) i pokazuje, co zostaje, a co jest usuwane. Wymazanie prosi też o wpisanie nazwy komputera. Reset działa w tle i pokazuje swoje kroki; gdy się skończy, **Cofnij** przywraca wszystko z tego punktu przywracania. Zresetować komputer mogą tylko osoby zarządzające botem (albo administratorzy, w przypadku komputera zespołu).

Gdy komputer się zepsuje, czat pokazuje **Uruchom ponownie** i więcej poprawek. Bot może też sam ponownie uruchomić swój komputer, jeśli utknie.

## Punkty przywracania

Punkt przywracania (zwany też punktem kontrolnym) zapisuje folder domowy komputera, żeby można było cofnąć zmianę. Bot zapisuje go automatycznie przed poleceniami, które niszczą dane, takimi jak `rm -r` czy `rm -f`, `git reset --hard`, `git clean -f`, wymuszone wypchnięcia, odinstalowanie pakietów, `dd`, `mkfs` i `truncate -s 0`. Boty mogą też zapisać go celowo przed ryzykowną pracą.

Zapisanie go kopiuje cały folder domowy, więc automatyczne punkty przywracania dzieli co najmniej dziesięć minut, a na komputerze z dużym folderem domowym więcej. Polecenie, które coś usuwa wkrótce po zapisaniu punktu, działa bez zapisywania kolejnego. Punkty przywracania, o które prosisz ty lub bot, są zawsze zapisywane.

Żeby przywrócić jeden:

1. Otwórz panel komputera i przejdź do **Zarządzaj**.
2. W sekcji **Punkty przywracania** stuknij **Przywróć** obok wybranego.
3. Potwierdź. Pliki zmienione od tego czasu są zastępowane.

Punkty kontrolne pojawiają się też na czacie i osi czasu uruchomienia z przyciskiem **Przywróć**.

Każdy komputer zachowuje swoich ostatnich 20 punktów przywracania albo 7 dni, zależnie od tego, co daje mniej. Starsze są usuwane.

## Podgląd na żywo

Podgląd na żywo przesyła ekran komputera z pulpitem do aplikacji przez WebRTC. Otwórz go z karty **Ekran** (**Otwórz podgląd na żywo** albo **Wybudź i oglądaj na żywo**, jeśli śpi), z **Podgląd na żywo** w menu komputera albo z prośby bota o pomoc. Otwarcie budzi uśpiony komputer.

Ekran komputera jest najważniejszy. Chip stanu w nagłówku pokazuje **Na żywo**, **Zrzuty ekranu**, **Łączenie…**, **Ponowne łączenie…** lub **Wstrzymano**, z opóźnieniem, gdy jest na żywo; stuknij go, żeby zobaczyć szczegóły. Na szerokich ekranach podgląd na żywo odtwarza się prosto w panelu bocznym. Stuknij **Pełny ekran**, żeby go rozwinąć, i **Wróć do panelu bocznego**, żeby wrócić. Obróć telefon na bok, żeby mieć większy ekran: sterowanie przechodzi na czarne pasy obok.

Jeśli twoja sieć blokuje wideo na żywo, podgląd przechodzi na **Zrzuty ekranu**, odświeżane mniej więcej raz na sekundę.

Jeśli wideo na żywo zostanie przerwane po tym, jak już grało (serwer restartuje się na aktualizację albo wystąpiło chwilowe zakłócenie sieci), chip pokazuje **Ponowne łączenie…**, a podgląd próbuje ponownie przez około 45 sekund, w międzyczasie ze zrzutami ekranu. Jeśli nie uda się wrócić, zostaje przy zrzutach ekranu z **Spróbuj ponownie**. Jeśli kontrola była po twojej stronie, wraca do ciebie.

Po 5 minutach bez wejścia i bez pracującego na komputerze bota podgląd na żywo pyta **Nadal oglądasz?**. Bez odpowiedzi pokazuje **Wstrzymano dla oszczędności energii**, żeby komputer mógł zasnąć; **Wznów** budzi go ponownie. Strumień jest też wstrzymywany, gdy aplikacja jest w tle.

### Dok

Sterowanie jest w doku na dole, w zasięgu kciuka. Gdy oglądasz, pokazuje, kto ma ekran, i **Przejmij kontrolę**. Gdy masz kontrolę:

| Działanie | Co robi |
| --- | --- |
| **Klawiatura** | Otwiera klawiaturę telefonu. Enter wpisuje Return na komputerze. Tylko ekrany dotykowe. |
| **Prawy przycisk przy następnym stuknięciu** | Zamienia twoje następne stuknięcie w kliknięcie prawym przyciskiem. Tylko ekrany dotykowe. |
| **Wklej** | Wysyła schowek twojego urządzenia na komputer i naciska Ctrl+V. |
| **Kopiuj** | Naciska Ctrl+C na komputerze i umieszcza skopiowany tekst w schowku twojego urządzenia. |
| **Terminal i pliki** | Pozwala botowi dalej używać swojego terminala i plików, gdy ty masz ekran. Wyłączone, dopóki tego nie włączysz. |
| **Oddaj kontrolę** | Oddaje kontrolę botowi. |

**Więcej** (**⋯**) zawiera **Zapisz zrzut ekranu**, a gdy masz kontrolę, także **Naucz zadania**.

## Przejmij kontrolę i oddaj ją

W każdej chwili możesz odebrać botowi mysz i klawiaturę.

1. W podglądzie na żywo stuknij **Przejmij kontrolę**. Stan zmienia się na **Masz kontrolę**.
2. Zrób, co trzeba, na przykład zaloguj się.
3. Stuknij **Oddaj kontrolę**. Opcjonalnie dodaj **Notatkę dla bota**, na przykład „zalogowano, kontynuuj”.
4. Potwierdź przez **Oddaj kontrolę**.

Gdy masz kontrolę, bot jest wstrzymany. Jego działania w przeglądarce i na pulpicie czekają, podobnie jak polecenia powłoki i plików. Nic, co wpisujesz lub widzisz, nie jest wysyłane do bota. Gdy oddasz kontrolę, bot czyta twoją notatkę i patrzy na ekran od nowa, zanim będzie kontynuować. Gdy czeka, czat mówi **Czekam, aż oddasz ekran**.

Jeśli bot ma w międzyczasie pracę w terminalu lub na plikach, stuknij **Terminal i pliki** w doku. Kontynuuje ją, a czat to mówi, podczas gdy jego działania w przeglądarce i na pulpicie nadal czekają na ciebie. Zostaw to wyłączone, gdy wpisujesz coś prywatnego: z terminala bot mógłby zobaczyć ekran.

Kontrola wraca do bota sama po 15 minutach bez wejścia od ciebie. Naraz kontrolę może mieć tylko jedna osoba. Pozostałe widzą **Kontrolę ma ktoś inny** i mogą tylko oglądać.

### Gdy bot prosi o pomoc

Bot może poprosić o przejęcie kontroli, na przykład na stronie logowania albo przy CAPTCHA. Dostajesz powiadomienie, a czat pokazuje prośbę z **Przejmij kontrolę**. Podgląd na żywo pokazuje „Bot prosi: ...” z powodem. Przejmij i oddaj kontrolę jak wyżej albo stuknij **Zamknij**, żeby odmówić. Prośba, na którą nikt nie odpowie, wygasa po 24 godzinach.

Na zwykłej stronie logowania (e-mail lub nazwa użytkownika i hasło) karta pokazuje też **Udostępnij logowanie**. Stuknij to, wpisz dane logowania na karcie i stuknij **Zapisz i zaloguj się**. Bot loguje się potem sam:

- Dane logowania trafiają do sejfu. Bot nigdy ich nie widzi; zapisuje tylko symbol zastępczy, który jest wypełniany na tej witrynie i jej subdomenach, nigdy nigdzie indziej.
- **Zapamiętaj na przyszłość** jest na początku włączone, więc bot może później znów użyć tych danych logowania. Wyłącz to, a dane logowania są usuwane po zakończeniu tego zadania. Zapisane dane logowania są wymienione wśród twoich innych sekretów w ustawieniach przestrzeni roboczej, gdzie możesz je usunąć.
- Może z nich korzystać tylko bot, który o nie poprosił.
- Dane logowania, które zdecydujesz się zapamiętać, można znaleźć przy późniejszym zadaniu, i tylko na tej witrynie.
- Jeśli witryna pokaże potem CAPTCHA, stronę z wyzwaniem albo poprosi o kod, bot jednak prosi cię o przejęcie kontroli.

Google, Apple, Microsoft, banki i zwykłe CAPTCHA oferują zawsze tylko **Przejmij kontrolę**: blokują zautomatyzowane logowania albo proszą o sprawdzenia, które możesz wykonać tylko ty.

## Foldery komputera zespołu

Na komputerze zespołu każdy bot pracuje we własnym folderze, `~/workspace/bots/<name>`, a `~/workspace/shared` zawiera to, co boty współdzielą. Oba są tworzone przy pierwszej potrzebie bota.

- Nazwa folderu pochodzi od nazwy bota, na przykład `research-bot`, z `-2`, `-3` i tak dalej, gdyby dwa boty kolidowały. Zostaje, gdy zmienisz nazwę bota, więc jego pliki się nie przenoszą.
- Polecenia bota zaczynają się w jego własnym folderze. Ścieżki zaczynające się od `shared/` lub `bots/` wskazują w głąb przestrzeni roboczej, więc każdy bot dociera do folderu współdzielonego w ten sam sposób.
- To konwencja, a nie mur. Boty na komputerze zespołu dzielą jednego użytkownika Linux i technicznie mogą docierać do swoich folderów. Daj botowi prywatny komputer, gdy potrzebuje prawdziwego rozdzielenia.

### Użytkownicy pulpitu jednocześnie

Komputer zespołu ma jeden ekran. **Użytkownicy pulpitu jednocześnie** (od 1 do 10, domyślnie 1) ogranicza, ile botów używa narzędzi pulpitu w tym samym czasie. Gdy ekran jest w użyciu, pozostałe boty pracują dalej z powłoką, plikami i przeglądarką. Administratorzy zmieniają to z menu **Więcej** komputera zespołu w **Ustawienia → Zaawansowane → Komputery**.

## Sieć i ruch wychodzący

U domyślnego dostawcy Docker komputer nie ma bezpośredniej drogi do internetu. Cały jego ruch przechodzi przez proxy ruchu wychodzącego Casama, które:

- Zezwala na ruch wychodzący HTTP i HTTPS do adresów publicznych.
- Odrzuca adresy prywatne, pętli zwrotnej, link-local (w tym metadane chmury), CGNAT, multicast i zarezerwowane. Sprawdza adres, z którym faktycznie się łączy, więc sztuczki z DNS tego nie obejdą.
- Nie ma trasy dla innego ruchu. SSH i inne protokoły inne niż HTTP nie dotrą do internetu, więc klonuj repozytoria przez HTTPS.
- Stosuje limity połączeń i przepustowości na komputer.

Komputery nie mogą dotrzeć do siebie nawzajem ani do wewnętrznych usług Casama.

## Używaj komputerów z CLI

[CLI](/develop/cli) domyślnie pracuje z komputerem zespołu albo z innym, gdy dodasz `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Ograniczenia

- Polecenia powłoki domyślnie przekraczają limit czasu po 10 minutach; bot może poprosić o do 1 godziny na polecenie.
- Działania w przeglądarce przekraczają limit czasu po 90 sekundach, a działania na pulpicie po 60 sekundach.
- Rozmiar dysku 10 GB nie jest jeszcze egzekwowany u dostawcy Docker.
- Punkty przywracania zapisują za każdym razem cały folder domowy, a nie tylko to, co się zmieniło.
- Komputery osobiste (twój własny, przez aplikację na komputer) nie mają karty **Zarządzaj**. Zobacz [Twój własny komputer](/guide/companion).
- Boty pracują głównie z drzewa dostępności ekranu i migawek stron. Zrzuty ekranu, które robią, są zapisywane jako pliki, a modele czytające obrazy widzą też dwa najnowsze w jednym uruchomieniu.
- W E2B i Daytona komputery mają własny dostęp do internetu, więc blokowanie zakresów prywatnych przez proxy ruchu wychodzącego tam nie obowiązuje.
- W aplikacji nie ma ustawienia list dozwolonych ani zablokowanych domen dla przestrzeni roboczej.

Wszystkie limity czasu i limity w Casama opisuje [Limity](/guide/limits).

## Powiązane

- [Twój własny komputer](/guide/companion)
- [Przeglądarka w aplikacji](/guide/in-app-browser)
- [Naucz, pokazując](/guide/teach)
- [Agenci kodujący](/guide/coding-agents)
- [Komputery na własnym serwerze](/self-hosting/computers)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Limity](/guide/limits)
- [Agenci obsługujący komputer, których możesz oglądać i przejmować](https://casama.ai/learn/what-is-a-computer-use-agent) (na casama.ai)
