# Połączenia urządzenia i zdrowie

Połączenia urządzenia pozwalają botom korzystać z danych osobistych z twojego telefonu lub komputera, takich jak kalendarz, kontakty i dzienne podsumowania zdrowia. Używaj ich, gdy chcesz, żeby bot planował wokół twojego harmonogramu, wyszukał kontakt albo zauważył, że sen był krótszy niż zwykle. Dane są tylko twoje: nawet administratorzy przestrzeni roboczej ich nie widzą.

## Udostępnij dane z urządzenia

1. Na urządzeniu otwórz **Ustawienia** → **Zaawansowane** → **Połączenia urządzenia**.
2. Włącz rodzaj danych. Systemowe okno z prośbą o uprawnienie pojawia się dopiero w tym momencie.
3. Opcjonalnie ustaw **Przechowuj przez** i **Tylko prywatne modele** (zobacz niżej).

Każdy rodzaj jest wyłączony, dopóki go nie włączysz. Włączenie rodzaju nie daje jeszcze dostępu żadnemu botowi.

## Pozwól botowi je czytać

Przy pierwszej potrzebie danego rodzaju danych bot pyta na czacie: „Anna chce użyć twojego kalendarza”. Stuknij **Zezwól** albo **Nie teraz**. Bot tak czy inaczej idzie dalej.

Możesz też dopuścić bota, zanim zapyta: w **Połączenia urządzenia** otwórz **Zaawansowane**, a pod rodzajem stuknij **Dopuść bota** i wybierz jednego. Dopuszczone boty też tam widać. Stuknij **×** obok bota, żeby go zatrzymać.

Zasady:

- Bot czyta dane z twojego urządzenia tylko w uruchomieniach działających dla ciebie: twoich własnych czatach i twoich własnych rutynach. Współpracownik rozmawiający z tym samym botem nie dostaje nic.
- Dopuścić można tylko boty, do których masz dostęp.
- Jeśli urządzenie było online w ciągu ostatnich 15 minut, bot najpierw prosi je o świeży odczyt i czeka do 10 sekund. W przeciwnym razie dostaje najnowsze zapisane podsumowania, z ich wiekiem.
- Każdy odczyt widać na osi czasu uruchomienia: który rodzaj, ile elementów, jakie daty i które urządzenia.
- Dane urządzenia docierają do bota oznaczone jako niezaufane, ponieważ tytuły w kalendarzu i podobny tekst pochodzą od innych osób.

## Gdy uprawnienie telefonu jest wyłączone

Dopuszczenie bota to jeden przełącznik; własne uprawnienie telefonu to drugi. Jeśli Casama nie może odczytać twojej lokalizacji, kalendarzy, kontaktów lub zdrowia, bo uprawnienie telefonu jest wyłączone, bot pokazuje kartę z przyciskiem, który wywołuje systemowe okno albo właściwą stronę ustawień. Jeśli stukniesz go na innym urządzeniu, telefon dostaje powiadomienie: stuknij je tam, żeby dokończyć. Ustawienia → Uprawnienia wymieniają każde uprawnienie, którego Casama używa na urządzeniu, na którym jesteś.

Trzy uprawnienia działają inaczej niż reszta:

- **Zdrowie na iPhone:** iOS pokazuje swój arkusz Zdrowia tylko raz i nigdy nie mówi aplikacji, które odczyty odrzucono. Potem **Otwórz Zdrowie** otwiera aplikację Zdrowie: stuknij swoje zdjęcie, potem **Aplikacje**, potem **Casama** i włącz to, co twoje boty mogą czytać. Wiersz pokazuje się jako włączony, gdy Casama może czytać twoje kroki.
- **Zdrowie na Androidzie:** aplikacja w Google Play nie ma jeszcze Zdrowia (zobacz [Dane zdrowotne](#health-data)). W wersji zbudowanej z nim wiersz sprawdza, co Health Connect naprawdę przyznał, i proponuje instalację Health Connect, gdy go brakuje.
- **Stała lokalizacja na iPhone:** wiersz prosi o **Zawsze** ponad **Podczas używania**. iOS oferuje to ulepszenie raz; potem wiersz otwiera Ustawienia.

## Co udostępnia każda platforma

| Rodzaj              | iOS | Android | macOS | Windows | Linux | Co jest udostępniane                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Kalendarz          | Tak | Tak     |       |         |       | Jedno podsumowanie na dzień, od wczoraj do 30 dni naprzód |
| Kontakty          | Tak | Tak     | Tak   |         |       | Imiona i nazwiska, numery telefonów i adresy e-mail             |
| Dane zdrowotne       | Tak | Tak     |       |         |       | Podsumowania dzienne i treningów (zobacz niżej)              |
| Miejsca            | Tak | Tak     |       |         |       | Przybycie do nazwanych miejsc i wyjście z nich (iOS); w którym nazwanym miejscu jesteś, gdy Casama jest otwarta (Android) |
| Powiadomienia     |     | Tak     |       |         |       | Powiadomienia z wybranych aplikacji                     |
| Aktywność na komputerze |     |         | Tak   | Tak     | Tak   | Minuty na aplikację i najczęstsze tytuły okien, na godzinę      |

Aplikacja internetowa nie udostępnia danych urządzenia. Podsumowania kalendarza zawierają do 100 wydarzeń dziennie. Dane są odświeżane, gdy aplikacja się otwiera lub wraca na pierwszy plan.

Miejsca i powiadomienia napędzają głównie wyzwalacze urządzenia, takie jak „gdy wychodzę z pracy”. Zobacz [Rutyny](/guide/routines). Aktywność na komputerze jest częścią kontekstu pulpitu. Zobacz [Twój własny komputer](/guide/companion).

## Boty dodające wydarzenia

Bot może dodać wydarzenie do twojego kalendarza. Przy domyślnej autonomii robi to bez pytania; ustaw bota na **Pytaj przed działaniem**, jeśli chcesz zatwierdzać każde wydarzenie. Wydarzenie trafia do domyślnego kalendarza z możliwością zapisu na urządzeniu używanym ostatnio. Jeśli to urządzenie nie odpowie w ciągu 20 sekund, bot dostaje informację, że wydarzenie pojawi się, gdy urządzenie znów będzie online.

## Dane zdrowotne

Zdrowie łączy się z Apple Health na telefonie iPhone i iPadzie. Na Androidzie odczytuje Health Connect, ale aplikacja w Google Play na razie tego nie zawiera i funkcja wróci w jednym z kolejnych wydań; własny build włączysz poleceniem `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Udostępnia tylko podsumowania, nigdy surowych odczytów, takich jak seria pomiarów tętna czy segmenty snu. Serwer odrzuca wszystko inne.

| Podsumowanie | Co zawiera                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Dzień     | Początek i koniec snu, minuty oraz minuty w fazach snu; kroki; energia aktywna; liczba treningów; tętno spoczynkowe; zmienność rytmu serca; waga |
| Trening | Aktywność, początek, koniec, minuty, energia, dystans i średnie tętno                                             |

Twoje urządzenie samo tworzy te podsumowania. Sen liczy się do poranka, w którym się kończy. Przy każdym otwarciu aplikacji lub powrocie do niej przesyłane są dane z ostatnich 7 dni, więc ominięty poranek zostanie uzupełniony.

**Śledzenie cyklu**, **Poziom glukozy we krwi** i **Ciśnienie krwi** to osobne przełączniki w sekcji Zdrowie, domyślnie wyłączone. Uprawnienia systemowe są potrzebne dopiero po ich włączeniu, a serwer odrzuca te dane, jeśli ich nie włączysz.

Gdy bot czyta dane zdrowotne, porównuje każdy dzień z twoimi poprzednimi 30 dniami (przy co najmniej 5 wcześniejszych dniach) i opisuje to prostymi słowami: „niżej niż zwykle”, „mniej więcej jak zwykle” albo „wyżej niż zwykle”. Boty nigdy nie udzielają porad medycznych.

::: warning Dane zdrowotne i szyfrowanie
W Casama Cloud dane zdrowotne są przechowywane tylko wtedy, gdy szyfrowanie w spoczynku jest włączone w przestrzeni roboczej, której jesteś właścicielem. W przeciwnym razie przesyłanie jest odrzucane z komunikatem „Health data needs encryption at rest”. Serwery działające na własnym serwerze ustalają to przez `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` lub `off`; `auto` wymaga szyfrowania, gdy włączone są płatności). Zobacz [Prywatność i dane](/guide/privacy).
:::

## Ustawienia prywatności dla każdego rodzaju danych

| Ustawienie                  | Co robi                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Przechowuj przez**             | Jak długo odczyty są przechowywane: **Tylko na żywo**, 7, 30 lub 90 dni albo rok tam, gdzie to ustawienie domyślne |
| **Tylko prywatne modele**  | Odczytać je mogą tylko boty, których wszystkie modele działają na tym urządzeniu lub w sieci prywatnej            |

Domyślnie dane z kalendarza, kontaktów i zdrowia są przechowywane przez rok, a z miejsc i powiadomień przez 90 dni. Przy opcji **Tylko na żywo** świeży odczyt trafia do bota bez zapisywania.

Opcja **Tylko prywatne modele** uwzględnia każdy model w konfiguracji bota, także zapasowe. Każdy musi używać klucza z adresem lokalnym lub prywatnym, takim jak `localhost`, prywatny zakres IP albo nazwa `.local` lub `.internal`.

## Wyłącz i zapomnij

- Wyłączenie danego rodzaju usuwa jego zapisane odczyty.
- **Zapomnij to urządzenie** w sekcji **Twoje inne urządzenia** usuwa wszystko, co to urządzenie udostępniło.
- Odczyty, którym minął czas przechowywania, są usuwane automatycznie.
- Eksport danych prywatności zawiera twoje urządzenia, odczyty i uprawnienia botów, a usunięcie konta od razu kasuje dane urządzeń.

Każdy odczyt z urządzenia jest szyfrowany w spoczynku kluczem najstarszej przestrzeni roboczej, której jesteś właścicielem i która ma włączone szyfrowanie, o ile taka istnieje.

## Ograniczenia

- Przypomnienia i zdjęcia nie mają jeszcze w aplikacji modułu zbierania danych, więc nie pojawiają się w **Połączeniach urządzenia**. Bot, który poprosi o dodanie przypomnienia, nie zrobi tego.
- Kalendarz w macOS, Windows i systemie Linux nie jest jeszcze zbierany.
- Kalendarz, kontakty i zdrowie nie odświeżają się w tle. Dane aktualizują się po otwarciu aplikacji.
- Nie wszystkie moduły zbierania danych zostały jeszcze sprawdzone na prawdziwych telefonach.

## Powiązane

- [Rutyny](/guide/routines)
- [Twój własny komputer](/guide/companion)
- [Prywatność i dane](/guide/privacy)
- [Autonomia i zatwierdzenia](/guide/autonomy)
