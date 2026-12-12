# Twój własny komputer

Aplikacja Casama na komputer dla macOS, Windows i Linux może pożyczyć twoją maszynę wybranym botom. Mogą uruchamiać polecenia i edytować pliki w udostępnionych folderach, używać przeglądarki na twojej maszynie, korzystać z aplikacji na komputerze i sięgać po serwery MCP działające na twojej maszynie. Użyj tego, gdy bot potrzebuje twoich lokalnych plików, aplikacji lub logowań. Bot zachowuje też własny [komputer](/guide/computers) w piaskownicy, a twój jest drugim miejscem, w którym może pracować.

Wszystko, co bot robi na twojej maszynie, widać na ekranie i można to zatrzymać, a nic nie jest dozwolone, dopóki tego nie włączysz.

## Włącz

1. W aplikacji na komputer otwórz **Ustawienia → Zaawansowane → Użyj tego komputera dla botów**.
2. Stuknij **Użyj tego komputera dla botów**, żeby sparować tę maszynę z kontem. Pojawi się na liście pod własną nazwą (na przykład **Olivers iMac**), którą możesz zmienić.
3. W sekcji **Co boty mogą robić** włącz tylko te możliwości, które chcesz (zobacz niżej).
4. W sekcji **Udostępnione foldery** stuknij **Dodaj folder** i wybierz każdy folder, do którego boty mogą sięgać.
5. W sekcji **Dopuszczone boty** zaznacz każdego bota, który może używać tego komputera.

Przełącznik na górze włącza lub wyłącza całą funkcję bez rozparowania. Jego stan to **Włączone: dopuszczone boty mogą używać tego komputera**, **Łączenie…**, **Brak połączenia z Casama; ponawianie** lub **Wyłączone**.

Dopuszczenie bota pożycza mu ten komputer. Bot zachowuje własny komputer, a ten jest drugim miejscem, w którym może też pracować. Odznaczenie bota znów mu go odbiera. Komputer pojawia się na twoich listach komputerów jako **To urządzenie**, z systemem (na przykład `macOS 26.2 · This device`) i tym, czego mogą na nim używać boty.

## Gdzie pracuje bot

Dla każdego dopuszczonego bota wybierasz, gdzie pracuje dla ciebie. To ustawienie nazywa się **Działa na**:

- **Automatycznie** (domyślnie): bot wybiera przy każdym kroku. Używa własnego komputera, chyba że zadanie potrzebuje twojego: twoich lokalnych plików i projektów, twoich aplikacji albo rzeczy, do których jesteś zalogowany na swoim komputerze. Przeglądanie, badania, praca na brudno i wszystko, co instaluje, zostaje na jego własnym komputerze.
- **Tylko komputer bota**: twój komputer w ogóle nie jest używany.
- **Tylko mój komputer**: wszystko dzieje się na twoim komputerze, więc musi być włączony. Pliki załączane na czacie nadal trafiają na własny komputer bota, a bot czyta je stamtąd.

Żeby to zmienić, otwórz panel komputera bota z jego czatu. Gdy bot może pracować na twoim komputerze, pasek na górze panelu pokazuje komputer, na który patrzysz, i **Działa na**. Stuknij go, żeby przełączyć panel między komputerem bota a twoim (każdy z twoich komputerów pokazuje, czy jest online). Ta sama lista kończy się pozycją **Działa na**. Możesz to też zmienić w profilu bota, w wierszu **Twój komputer** w sekcji **Komputer**. Przełączenie komputera pokazywanego w panelu zmienia tylko to, na co patrzysz. O tym, gdzie bot pracuje, decyduje **Działa na**.

### Zobacz, gdzie wykonano krok

Na czacie krok wykonany na twoim komputerze ma małą etykietę z nazwą tego komputera. Kroki na własnym komputerze bota nie mają etykiety. Zatwierdzenie czegoś na twoim komputerze podaje jego nazwę w tytule, na przykład „Uruchom polecenie na MacBook Pro Oliver”.

### Ścieżki i kopiowanie plików

Jeśli bot poda ścieżkę, która jest w drugim miejscu, krok jest odrzucany, a bot dostaje informację, w którym miejscu ścieżka jest. Wtedy ponawia we właściwy sposób. Nie musisz nic robić.

Bot może skopiować jeden plik lub folder między swoim komputerem a twoim, do 50 MB (i 500 plików w folderze). Skopiowanie pliku z twojego komputera to jedyny sposób, w jaki twoje pliki opuszczają maszynę przez narzędzie, więc najpierw pyta w przypadku botów ustawionych na **Pytaj przed działaniem**, a w przypadku botów z ustawieniem domyślnym, gdy w tym czacie przeczytały treści z zewnątrz (stronę, e-mail).

### Gdy twój komputer jest wyłączony

Przy **Automatycznie** bot kontynuuje na własnym komputerze i mówi ci, co musiało poczekać. Nic nie wygląda na zepsute. Przy **Tylko mój komputer** dostajesz komunikat „twój komputer jest offline”. Twój własny komputer nigdy nie zużywa godzin komputera z twojego planu.

### Utrzymaj go w gotowości, także przy zamkniętej klapie

Uśpiony komputer jest dla botów wyłączony. W **Ustawienia → Użyj tego komputera dla botów → Nie usypiaj tego komputera** wybierz:

- **Wyłączone** (domyślnie): twój komputer usypia jak zawsze.
- **Na zasilaniu**: nie zasypia sam, gdy jest podłączony do zasilania. Ekran nadal może zgasnąć. Zamknięcie klapy nadal go usypia.
- **Klapa zamknięta** (laptopy): pracuje też przy zamkniętej klapie, gdy jest podłączony do zasilania.

Działa tylko wtedy, gdy włączone jest **Użyj tego komputera** (albo serwer Casama na tym komputerze), i tylko na zasilaniu sieciowym: odłącz go, a uśnie jak zwykle. Zamknij Casama, a wszystko wraca do normy.

- **Mac:** gdy pierwszy raz wybierzesz **Klapa zamknięta**, macOS prosi o zezwolenie na pomocnika Casama w **Ustawienia systemowe → Ogólne → Elementy logowania**. Pomocnik wyłącza usypianie tylko wtedy, gdy Casama działa, Mac jest podłączony do zasilania i nie jest gorący. Wersja z Mac App Store nie może używać twojego Maca dla botów, więc nie ma tego ustawienia.
- **Windows:** Casama zmienia wartości planu zasilania dla pracy na zasilaniu (uśpienie po, hibernacja po, akcja zamknięcia klapy) i przywraca twoje własne wartości, gdy przestaje.
- **Linux:** Casama prosi systemd, żeby nie usypiał, także po zamknięciu klapy, dopóki działa.

Zamknięty laptop trzymaj tam, gdzie może pozostać chłodny, nie w torbie.

### Boty, które wcześniej były na twoim komputerze

Boty, które przed tą aktualizacją przeniesiono na twój komputer, wróciły na własny komputer, na **Automatycznie**, i nadal są dopuszczone na twoim. Bot informuje o tym raz na swoim czacie. Pliki, które stworzył na twoim komputerze, nadal tam są, a pliki na jego własnym komputerze są znów dostępne.

### Godziny komputera

Bot na **Automatycznie** uruchamia własny komputer, gdy go potrzebuje, a to zużywa godziny komputera (plan Darmowy ma 5 miesięcznie). **Tylko mój komputer** tego unika. Na własnym serwerze bez komputerów w chmurze twój komputer jest jedynym miejscem, jakie ma bot, więc zachowuje się jak **Tylko mój komputer**.

### W aplikacji

Z dowolnego z twoich urządzeń panel komputera pokazuje **Połączony** lub **Offline** zamiast wybudzony lub uśpiony. Gdy jest połączony, widzisz zrzut ekranu odświeżany co 5 sekund oraz **Pliki** z udostępnionych folderów. Możesz tam samodzielnie otwierać, odtwarzać i wyświetlać pliki, bez bota; zmiana plików nadal wymaga dopuszczonego bota. Panel oferuje tylko to, co działa na twoim własnym komputerze, więc nie ma podglądu na żywo, terminala, punktów przywracania ani uśpienia. Gdy jest offline, mówi, żeby otworzyć Casama na tym komputerze i włączyć to ustawienie.

Żeby przestać na dobre, stuknij **Przestań używać tego komputera i rozłącz go** na dole ekranu.

::: tip
Aplikacja musi działać i być online, żeby boty dotarły do twojego komputera. Twój komputer nigdy nie usypia tak, jak komputer w piaskownicy. Gdy jest offline, bot na **Automatycznie** kontynuuje na własnym komputerze, a bot na **Tylko mój komputer** dostaje jasny błąd.
:::

## Możliwości

Każda możliwość jest wyłączona, dopóki jej nie zatwierdzisz.

| Możliwość | Co mogą boty |
| --- | --- |
| **Uruchamiać polecenia (w udostępnionych folderach)** | Uruchamiać polecenia powłoki. Folder roboczy musi leżeć w udostępnionym folderze. |
| **Odczytywać i edytować pliki w udostępnionych folderach** | Czytać, zapisywać i przeszukiwać pliki, tylko w udostępnionych folderach. |
| **Korzystać z przeglądarki (własnej, oddzielnej od twojej)** | Obsługiwać własną sesję przeglądarki na twoim komputerze. Nigdy nie dotyka twoich innych sesji przeglądarki. Zobacz [Przeglądanie](#browsing). |
| **Korzystać z aplikacji na komputerze** | Otwierać i obsługiwać aplikacje na twoim pulpicie. |
| **Narzędzia lokalne (MCP)** | Wywoływać serwery MCP, które dodasz na tym komputerze. |
| **Wiadomości (iMessage)** | Tylko Mac. Czytać i wysyłać iMessage dla połączonej aplikacji do czatu iMessage. |

Działania wysokiego ryzyka na twoim własnym komputerze, takie jak usuwanie plików poza przestrzenią roboczą bota, pytają o zatwierdzenie przy **Pytaj przed działaniem** i **Pytaj przed ryzykownym działaniem**. Uruchamiają się bez pytania, gdy bot ma ustawione **Działaj samodzielnie**, gdy dla tego narzędzia stuknięto **Zawsze zezwalaj** albo gdy w przestrzeni roboczej włączony jest [pełny dostęp](/guide/autonomy#full-access).

## Przeglądanie

Domyślnie bot przegląda sieć na własnym komputerze. Twój własny Chrome (Casama dla Chrome) pozostaje bez zmian. Oddzielna przeglądarka na twoim komputerze, ta stojąca za **Korzystać z przeglądarki**, jest używana tylko wtedy, gdy:

- bot poprosi o nią po nazwie, na przykład dla witryny, która nie wpuszcza jego komputera, albo
- strona jest serwowana tylko przez twój komputer (adres taki jak `localhost:3000` albo z twojej sieci domowej), a bot już pracował na twoim komputerze w tym czacie, na przykład po uruchomieniu tam serwera deweloperskiego.

Przy **Tylko mój komputer** całe przeglądanie odbywa się w tej oddzielnej przeglądarce na twoim komputerze.

## Udostępnione foldery

Boty mają dostęp tylko do folderów, które udostępnisz. Ścieżki plików i foldery robocze są sprawdzane pod tym kątem, z rozwiązanymi dowiązaniami symbolicznymi, więc dowiązanie nie może wyprowadzić bota poza udostępniony folder. Folder usuniesz przez **x** obok niego.

## Nakładka i Zatrzymaj

Gdy bot działa na twoim komputerze, nad twoimi oknami stale widać pasek: „{bot} pracuje na tym komputerze: {action}”. Stuknij **Zatrzymaj**, żeby od razu anulować uruchomienie tego bota. Do twojego komputera docierają tylko twoje własne czaty: czat współpracownika z tym samym botem nigdy. Ikona w zasobniku (Windows i Linux) wymienia każdego pracującego bota, z **Zatrzymaj**, **Zezwól** i **Odrzuć** (zobacz [Windows i Linux: zasobnik](/guide/notch#windows-and-linux-the-tray)). Na Macu pokazują to zamiast tego notch i pasek menu: zobacz [Boty w notchu i pasku menu](/guide/notch).

## Lokalne serwery MCP

Boty mogą używać serwerów MCP działających na twojej maszynie, takich jak narzędzia do aplikacji graficznej lub agenta kodującego, bez wystawiania ich do internetu. Tokeny i wartości środowiskowe zostają na twoim komputerze.

1. Włącz **Narzędzia lokalne (MCP)** w sekcji **Co boty mogą robić**.
2. W sekcji **Narzędzia lokalne (MCP)** stuknij **Dodaj lokalny serwer MCP**.
3. Wpisz **Nazwę**, a potem wybierz, jak dotrzeć do serwera:
   - **Polecenie**: **Polecenie**, które go uruchamia, na przykład `npx -y @example/mcp-server`. Możesz wybrać **Folder roboczy (opcjonalnie)** wewnątrz udostępnionego folderu i dodać wartości **Środowiska**, po jednej `KEY=value` w wierszu.
   - **Adres**: **Adres** taki jak `http://127.0.0.1:3845/mcp`, a potem sposób logowania (zobacz niżej).
4. Stuknij **Dodaj lokalny serwer MCP**.

### Logowanie do adresu

W sekcji **Logowanie** wybierz, czego wymaga serwer:

- **Brak**: nie potrzebuje niczego.
- **Token**: wklej token. Jest wysyłany jako `Authorization: Bearer <token>`.
- **Nagłówek**: nazwa i wartość nagłówka, na przykład `X-API-Key`.
- **Przeglądarka**: Casama otwiera twoją przeglądarkę, żeby można było się zalogować i to zatwierdzić, tak jak działa T3 Code i wiele serwerów hostowanych. Casama sama odświeża logowanie. Jeśli wygaśnie, wiersz pokazuje **Wymaga logowania**, a bot, który próbuje użyć serwera, pokazuje na czacie kartę. Stuknij **Zaloguj się** w wierszu albo na karcie na tym komputerze.

Tokeny, wartości nagłówków i logowania zostają w bezpiecznym magazynie aplikacji na tym komputerze. Twoja przestrzeń robocza wie tylko, jakiego rodzaju logowania używa serwer.

### Adresy w twojej sieci

Adres na tym komputerze (`127.0.0.1`, `localhost`, `::1`) działa bez zmian. Możesz też dodać serwer w innym miejscu swojej sieci, na przykład `http://192.168.1.20:8080/mcp`, albo adres `https` z dowolnego miejsca. Formularz najpierw ostrzega: boty, które mogą używać tego komputera, mogą wtedy przez niego dotrzeć do tego serwera. Zwykły `http` jest przyjmowany tylko dla adresów sieci lokalnej.

Działają też serwery, które obsługują tylko starszy transport HTTP+SSE (często z adresem kończącym się na `/sse`).

### Dodaj z innych aplikacji

Stuknij ikonę pobierania (**Dodaj z innych aplikacji**) obok **Dodaj**, żeby znaleźć serwery już skonfigurowane w T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex lub Windsurf. Wybierz te do dodania. Jeśli te ustawienia odwołują się tylko do wartości, takiej jak `${GITHUB_TOKEN}`, a ona nie jest ustawiona, wpisz ją. Serwery w internecie nie są domyślnie wybrane: zwykle lepiej działają jako połączenie przestrzeni roboczej. T3 Code jest dodawany z logowaniem w przeglądarce, a jeśli jego adres się zmieni, Casama za nim podąża.

### Pytania od serwera

Niektóre serwery pytają o coś w środku zadania, na przykład na jakie środowisko wdrożyć. Pytanie pojawia się na czacie jako karta z formularzem serwera. **Wyślij** odpowiedź albo **Odrzuć**. Wywołanie bota czeka do 10 minut; potem, albo gdy uruchomienie się zatrzyma, pytanie się zamyka. Odpowiedzieć może tylko osoba, która zaczęła czat, albo administrator przestrzeni roboczej. Twoja odpowiedź trafia do serwera i nie jest przechowywana. Działa to także dla hostowanych połączeń MCP.

Jak to działa:

- Serwer oparty na poleceniu startuje przy pierwszym użyciu przez bota i zatrzymuje się po 10 minutach bezczynności.
- Nowe serwery są dołączane do botów, które ten komputer dopuszcza. Tylko ty możesz je dołączać do innych botów.
- Działają tak samo, niezależnie od tego, na którym komputerze bot ma pracować.
- Polecenie jest widoczne dla twojej przestrzeni roboczej. Wartości środowiskowe są trzymane w bezpiecznym magazynie aplikacji i nigdy nie opuszczają twojej maszyny.
- Wywołanie może trwać domyślnie do 30 minut i pozostaje aktywne, dopóki serwer zgłasza postęp. Postęp widać na osi czasu bota, a anulowanie uruchomienia anuluje wywołanie.
- Jeśli twój komputer jest offline, bot dostaje jasny błąd, a serwer pozostaje połączony na następny raz.
- Boty mogą używać lokalnych serwerów MCP z dowolnego urządzenia, także telefonów i sieci, dopóki ten komputer jest online. Dodać serwer można tylko w aplikacji na komputer.

Hostowane serwery MCP i łączenie aplikacji AI z Casama opisuje [MCP](/guide/mcp).

## Agenci kodujący

Sekcja **Agenci kodujący** wymienia agentów kodujących, które aplikacja znajduje na tym komputerze: Claude Code (`claude`), Codex (`codex`), agenta wiersza poleceń Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) i innych z listy Casama, która pochodzi z serwera, więc nowi agenci pojawiają się bez aktualizacji aplikacji. Boty mogą im przekazywać zadania programistyczne, a oni działają z twoimi własnymi logowaniami w twoich udostępnionych folderach.

Agenci kodujący działają jako polecenia, więc wymagają włączonego **Uruchamiania poleceń**. Jeśli jest wyłączone, stuknij **Włącz** w tej sekcji. Agent z **Zezwól** obok jeszcze nie działał na tym komputerze: stuknij to raz, a boty będą mogły mu przekazywać zadania.

**Dodaj własnego** dodaje agenta, którego Casama nie ma na liście: nazwa, polecenie z `{task}`, sposób odczytu odpowiedzi i limit czasu, z przyciskiem **Testuj**, który prosi go o odpowiedź „pong”. Twoi własni agenci mają etykietę **Twój**, działają tylko na tym komputerze i tylko dla ciebie, a nikt inny w przestrzeni roboczej nie może ich zobaczyć ani zmienić. Zobacz [Agenci kodujący](/guide/coding-agents).

## Kontekst pulpitu w Szybkim pytaniu

Naciśnij Cmd+Shift+K na macOS albo Ctrl+Shift+K w Windows i Linux, żeby otworzyć **Szybkie pytanie** z dowolnego miejsca. Tuż przed wysunięciem okna Casama aplikacja odczytuje to, na co patrzysz:

- aplikację i tytuł okna na wierzchu,
- zaznaczony tekst (**Zaznaczony tekst**),
- tytuł i adres bieżącej karty przeglądarki.

Każda część pojawia się jako chip, który można wyłączyć przed wysłaniem. Zachowane części są dodawane po twojej wiadomości. Stuknij **Dodaj zrzut ekranu**, żeby dołączyć obraz ekranu; okno Casama usuwa się na bok na czas jego robienia, a obraz jest przesyłany na komputer bota jak załącznik czatu.

Kontekst jest czytany tylko po naciśnięciu skrótu i używany raz. Brak narzędzi lub uprawnień oznacza mniej kontekstu, a nie błąd.

| Platforma | Skąd czyta |
| --- | --- |
| macOS | System Events dla aplikacji i okna, zaznaczenie przez Dostępność oraz Chrome, Arc, Brave, Edge, Vivaldi, Opera lub Safari dla karty |
| Windows | Okno na pierwszym planie i UI Automation dla zaznaczenia |
| Linux | `xdotool` i zaznaczenie główne |

W macOS zaznaczenie i tytuł okna wymagają uprawnienia Dostępność, karta przeglądarki wymaga uprawnienia do sterowania przeglądarką (Automatyzacja), a zrzuty ekranu wymagają uprawnienia Nagrywanie ekranu.

## Włączanie uprawnień

Gdy bot potrzebuje uprawnienia, którego nie włączono, na przykład Dostępność lub Nagrywanie ekranu na Macu, pokazuje na czacie kartę z przyciskiem dla każdego. Stuknij przycisk, a Casama pokaże systemowe okno albo otworzy dokładną stronę w Ustawieniach systemowych z przełącznikiem. Przełącznik zawsze przestawiasz sam; nic nie może włączyć uprawnienia za ciebie. Każdy wiersz zmienia się na Włączone, gdy tylko komputer zobaczy zmianę. Nagrywanie ekranu działa po ponownym uruchomieniu Casama, więc jego wiersz oferuje przycisk Uruchom ponownie. Gdy wszystko jest włączone, Kontynuuj mówi botowi, żeby szedł dalej.

Karta działa z dowolnego z twoich urządzeń: stuknij ją na telefonie, a strona otworzy się na Macu. Nie teraz powstrzymuje tego bota przed pytaniem o to samo uprawnienie na tym komputerze przez dobę. Wszystkie uprawnienia urządzenia, na którym jesteś, widzisz i zmieniasz w Ustawienia → Uprawnienia.

## Szukanie plików na twoim komputerze

Gdy bot pracuje na twoim komputerze, może szukać plików, tylko w twoich udostępnionych folderach. Używa Spotlight w macOS, indeksu Windows Search w Windows i `locate` (albo `find`) w Linux. Wyniki są jeszcze raz filtrowane do twoich udostępnionych folderów na serwerze, zanim zobaczy je bot.

## Obserwowane foldery i aktywność

Dwie powiązane funkcje są w **Ustawienia → Zaawansowane → Połączenia urządzenia**:

- **Obserwowane foldery**: nowy plik w wybranym folderze może uruchomić rutynę, na przykład „archiwizuj nowe PDF-y z Pobranych”. Aplikacja czeka, aż plik przestanie rosnąć, i pomija niedokończone pobrania i pliki ukryte. Udostępniane są tylko nazwy folderu i plików. Zobacz [Rutyny](/guide/routines#device-triggers).
- **Aktywność na komputerze** (domyślnie wyłączona): godzinowe podsumowanie, z jakich aplikacji korzystano i jak długo, do podsumowań na koniec dnia i śledzenia czasu. Nigdy nie zawiera zaznaczeń, zrzutów ekranu ani naciśnięć klawiszy. Zobacz [Urządzenia](/guide/devices).

## iMessage

iMessage nie ma API dla botów, więc pracę wykonuje twój własny Mac.

1. Na Macu w **Ustawienia → Zaawansowane → Użyj tego komputera dla botów** włącz **Wiadomości (iMessage)**.
2. Nadaj Casama Pełny dostęp do dysku w Ustawieniach systemowych macOS, żeby mogła czytać historię Wiadomości.
3. Połącz aplikację do czatu iMessage z botem. Zobacz [Aplikacje do czatu](/guide/chat-apps).

Casama co minutę sprawdza nowe wiadomości przez twój Mac i wysyła odpowiedzi przez AppleScript. Pierwsze sprawdzenie tylko zapisuje, od którego miejsca zacząć, więc na stare wiadomości nigdy nie ma odpowiedzi. Połączyć go może tylko właściciel Maca i tylko dla bota dopuszczonego na tym Macu.

## Ograniczenia

- Twój własny komputer nie ma podglądu na żywo, terminala, punktów przywracania ani uśpienia. Tego wymaga komputer w piaskownicy.
- iMessage to tylko tekst (bez załączników i obrazów), a czaty grupowe nie są obsługiwane.
- Agenci kodujący i lokalne serwery MCP wymagają działającej i połączonej aplikacji na komputer. Przy **Tylko komputer bota** agenci kodujący na twoim komputerze też nie są używani.
- Na Macu wymaga to aplikacji z [casama.ai/download](https://casama.ai/download). Wersja z Mac App Store działa w piaskownicy Apple, która nie pozwala uruchamiać poleceń ani startować przeglądarki poza aplikacją, więc nie może pożyczyć twojego Maca botom. Zobacz [którą aplikację na Maca wybrać](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Jeszcze nie: karta przeglądarki w Windows w kontekście Szybkiego pytania oraz Kalendarz i Przypomnienia w macOS.

## Powiązane

- [Komputery](/guide/computers)
- [Agenci kodujący](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Aplikacje do czatu](/guide/chat-apps)
- [Urządzenia](/guide/devices)
