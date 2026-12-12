# Naucz, pokazując

Zamiast pisać instrukcje, możesz pokazać botowi, jak wykonać zadanie. Wykonaj je raz samodzielnie na pulpicie komputera bota, gdy Casama nagrywa każdy krok, a bot zamieni nagranie w [umiejętność](/guide/skills), której może używać ponownie. Kroki możesz też zapisać jako sekwencję, która działa bez modelu, co jest szybsze i tańsze przy zadaniach, które się nie zmieniają.

## Zanim zaczniesz

- Bot potrzebuje [komputera](/guide/computers) z pulpitem. Na komputerze Bez pulpitu najpierw użyj **Przełącz na pulpit**.
- Nauka odbywa się w podglądzie na żywo i tylko wtedy, gdy masz kontrolę.

## Naucz zadania

1. Otwórz komputer bota i dotknij **Otwórz podgląd na żywo**.
2. Dotknij **Przejmij kontrolę**.
3. Otwórz **Więcej** (**⋯**) i dotknij **Naucz zadania**. Na komputerze zespołu wybierz **Który bot ma się tego nauczyć?**
4. Pojawia się czerwony baner **Nagrywanie**. Wykonaj zadanie tak, jak zwykle. Baner pokazuje ostatni zapisany krok.
5. Jeśli wpisujesz coś wrażliwego, czego nie ma w polu hasła, dotknij **Oznacz jako sekret** zaraz po wpisaniu, nadaj mu **Nazwę**, na przykład `EMPLOYEE_ID`, i dotknij **Zapisz**.
6. Dotknij **Zatrzymaj**, gdy skończysz.

Bot pisze wtedy szkic umiejętności z twojego nagrania w nowym czacie o nazwie „Naucz: szkic umiejętności”, a aplikacja otwiera ekran **Nowa umiejętność**, gdy on pracuje („Tworzenie umiejętności z twojego nagrania…”).

## Przejrzyj i zapisz umiejętność

Ekran **Nowa umiejętność** pokazuje szkic bota:

- **Nazwa (małe litery, myślniki)** i **Opis w jednym wierszu**,
- **Instrukcje**, w tym sekcję Dane wejściowe i sekcję Sprawdzenia powodzenia,
- **Co pokazano**: nagrane kroki, z sekretami pokazanymi tylko z nazwy.

Sprawdź kroki, dane wejściowe i sprawdzenia powodzenia, a potem wybierz:

| Przycisk | Co robi |
| --- | --- |
| **Zapisz** | Dodaje umiejętność do bota. |
| **Zapisz i wypróbuj** | Dodaje umiejętność i otwiera czat z prośbą do bota, aby użył jej teraz. |
| **Zapisz też jako sekwencję** | Zapisuje nagranie także jako sekwencję (zobacz niżej). |
| **Odrzuć** | Usuwa nagranie: każdy krok, migawkę i zrzut ekranu, które przechwyciło. |

Jeśli bot nie mógł napisać szkicu, ekran to mówi. Nadal możesz samodzielnie napisać umiejętność z nagranych kroków albo ją odrzucić.

## Co jest nagrywane

| Robisz | Nagrywane jako |
| --- | --- |
| Kliknięcie | Jeden krok, w tym miejscu. |
| Pisanie | Jeden krok, dopóki nie klikniesz, nie naciśniesz klawisza specjalnego albo nie zrobisz 1,5-sekundowej pauzy. |
| Przewijanie | Grupowane w jeden krok, tak samo jak pisanie. |
| Klawisze specjalne i skróty | Własny krok, taki jak `Tab` lub `Ctrl+c`. |

Po każdym kroku Casama przechwytuje, jak wygląda ekran: migawkę dostępności pulpitu (lub przeglądarki bota), adres przeglądarki i zrzut ekranu. To, czego nie może przechwycić, jest pomijane.

## Prywatność i sekrety

Podgląd na żywo zwykle trzyma wszystko, co robisz, z dala od bota. Nauka jest jedynym wyjątkiem, a Casama dba o to, by było to oczywiste:

- Nagrywanie trwa tylko wtedy, gdy masz kontrolę, a każdy krok sprawdza to ponownie. Jeśli stracisz kontrolę, nagrywanie się zatrzymuje.
- Czerwony baner **Nagrywanie** z przyciskiem **Zatrzymaj** jest na ekranie przez cały czas.
- Tekst wpisany w polu hasła nigdy nie jest zapisywany. Krok staje się nazwanym symbolem zastępczym, takim jak `{{secret:PASSWORD}}`, a bot prosi o wartość, gdy używa umiejętności.
- **Oznacz jako sekret** usuwa z nagrania tekst wpisany jako ostatni i zamienia go w nazwane dane wejściowe będące sekretem. Sekrety można oznaczać tylko przed **Zatrzymaj**, bo **Zatrzymaj** wysyła nagranie do modelu.
- Tylko ty widzisz swoje nagrania. Rozpoczęcie nagrywania jest zapisywane w dzienniku audytu przestrzeni roboczej.
- Jedno nagranie naraz na komputer.

Bot dostaje nagranie jako tekst: kroki pogrupowane według adresu strony, każdy z początkiem migawki ekranu po nim. Zrzuty ekranu są zachowywane dla ciebie, ale nie są wysyłane do modelu.

## Sekwencje

Sekwencja to nagrany zestaw kroków w przeglądarce lub na pulpicie, który bot wykonuje bez zmian, bez wywoływania modelu. Jest szybsza i tańsza niż to, że bot wymyśla zadanie od nowa za każdym razem. Jeśli krok przestaje działać, bot przejmuje od tego kroku i może zaktualizować sekwencję.

Każdy krok może zawierać:

- **Parametry** dla wartości, które zmieniają się między uruchomieniami, z wartościami domyślnymi.
- **Sekrety** jako symbole zastępcze `{{secret:NAME}}`, każdy ograniczony do witryny, do której należy.
- **Cele** znajdowane po roli i etykiecie elementu, a nie po położeniu, więc krok nadal działa po przeładowaniu strony.
- **Sprawdzenia**, takie jak „adres zawiera…” lub „ekran pokazuje…”.

### Zapisz sekwencję

- **Z nagrania nauki:** dotknij **Zapisz też jako sekwencję** na ekranie **Nowa umiejętność**. Kliknięcia stają się kliknięciami w nagranym miejscu, wpisany tekst staje się parametrem z tym, co wpisano, jako wartością domyślną (sekrety zostają symbolami zastępczymi), a każdy adres strony staje się sprawdzeniem.
- **Z czatu:** gdy bot wykona zadanie w przeglądarce lub na pulpicie, poproś go o zapisanie wykonanych kroków jako sekwencji. Zapisuje kroki z celami, sprawdzeniami i parametrami i odmawia przechowywania zwykłego tekstu wpisanego w polach haseł.

### Uruchom sekwencję

1. Otwórz **Profil bota → Zaawansowane → Sekwencje** tego bota.
2. Dotknij **Uruchom** przy sekwencji.
3. Sprawdź wartości, które wypełnia, a potem ją uruchom. Otwiera się czat tego uruchomienia.

Bot może też sam uruchomić sekwencję w trakcie czatu. Każda sekwencja pokazuje, ile ma kroków, ile razy była uruchamiana i ile uruchomień wymagało pomocy.

### Gdy krok się nie udaje

Brakujący element, nieudane sprawdzenie albo błąd narzędzia zatrzymują sekwencję na tym kroku. Bot dostaje informację, gdzie i dlaczego się zatrzymała, oraz co już zrobiono, i kontynuuje stamtąd z modelem. Potem może zaproponować aktualizację sekwencji. Uruchomienie sekwencji nadal przechodzi przez twoje reguły zatwierdzania jak zwykle.

Aby usunąć sekwencję, użyj **Usuń** w **Profil bota → Zaawansowane → Sekwencje**.

## Ograniczenia

- Nauka wymaga komputera z pulpitem i podglądu na żywo.
- Kliknięcia nagrane z nagrania nauki to położenia na ekranie, a nie elementy, więc zwykle to one pierwsze wymagają pomocy bota, gdy ekran się zmienia. Sekwencje, które bot zapisuje z czatu, używają zamiast tego elementów.
- Zrzuty ekranu z nagrania nie są jeszcze wysyłane do modelu.
- Elementy menedżera haseł w sekwencjach nie są jeszcze obsługiwane.

## Powiązane

- [Umiejętności](/guide/skills)
- [Komputery](/guide/computers)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Rutyny](/guide/routines)
