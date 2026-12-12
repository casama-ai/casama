# Strony

Strona to mała strona internetowa, którą bot publikuje dla ciebie: raport, pulpit, tracker, witryna lub gra. Poproś o nią, gdy odpowiedź lepiej sprawdzi się jako coś do obejrzenia, zachowania, zagrania lub udostępnienia niż jako wiadomość w czacie: tygodniowe podsumowanie sprzedaży, tracker projektu, plan podróży, formularz zapisu, mała gra w przeglądarce. Strony otwierają się w przeglądarce, są prywatne, dopóki ich nie udostępnisz, i są przechowywane w [Bibliotece](/guide/library).

## Poproś bota o stronę

<ReelStrip :ids="['e1', 'e2']" />

Poproś w czacie, na przykład: „Zrób stronę, która śledzi nasze otwarte błędy według wagi i odświeża się co rano.”

Bot pisze stronę i ją publikuje. Odpowiedź pokazuje kartę strony (**Strona · Dotknij, aby otworzyć**). Dotknij jej, aby otworzyć stronę. Pod krokiem publikowania bota **Pokaż w Bibliotece** otwiera Bibliotekę na witrynach i grach tego bota. Jeśli później w czacie poprosisz o istniejącą stronę, bot poda ją ponownie jako kartę do dotknięcia.

Nowa strona jest prywatna, chyba że bot dostał prośbę o udostępnienie jej przestrzeni roboczej.

Strona może odświeżać się sama według harmonogramu. Bot łączy rutynę, która aktualizuje dane strony, a układ zostaje taki sam.

Aby zmienić stronę, poproś bota albo otwórz ją w Bibliotece i dotknij **Zmień to**. Bot może zastąpić układ, zaktualizować tylko dane albo zmienić, kto może ją widzieć. Boty mogą zmieniać tylko własne strony.

## Witryny i gry

Dla witryny lub gry z własnymi obrazami, dźwiękami, skryptami i stylami bot buduje na swoim komputerze folder z `index.html` i publikuje cały folder. Poproś o „małą grę, w którą mogę zagrać w przeglądarce” albo „jednostronicową witrynę dla mojej firmy”.

- Witryna lub gra może mieć do 300 plików i łącznie 25 MB.
- Jej pliki ładują się tylko z adresu stron Casama. Nic z innych witryn nie może się załadować.
- W Bibliotece głównym przyciskiem gry jest **Graj**; inne strony pokazują **Otwórz**.
- Ponowne opublikowanie strony jako jednego pliku HTML usuwa jej pliki.

Aby umieścić witrynę w internecie pod adresem, który ludzie mogą wpisać, takim jak `crumb-bakery.<sites domain>`, albo pod własną domeną, użyj **Opublikuj w internecie**. Zobacz [Witryny i domeny](/guide/sites-and-domains).

Kod i inne pliki robocze zostają na komputerze bota. Aby zachować kopię, która przetrwa komputer, poproś bota o zachowanie folderu w twojej Bibliotece. Zobacz [Projekty](/guide/projects#files-and-code).

## Strony, które przyjmują dane

Strona może zbierać odpowiedzi, na przykład lista zapisów, RSVP, formularz opinii lub quiz. Poproś o nią i powiedz, co ma się dziać z każdą odpowiedzią: „Zrób stronę RSVP na sobotnią kolację i powiadamiaj mnie za każdym razem, gdy ktoś odpowie.”

- Odpowiedzi trafiają tylko pod własny adres strony, nigdy do innej witryny.
- Każda odpowiedź może mieć do 64 KB. Na stronie publicznej każdy odwiedzający może wysłać do 20 odpowiedzi na godzinę.
- Bot czyta odpowiedzi, gdy o to poprosisz („kto się już zapisał?”). Jeśli powiesz mu, co zrobić z każdą odpowiedzią, rutyna uruchamia dla każdej nowej osobne uruchomienie. Zobacz [Rutyny](/guide/routines).
- Odpowiedzi mogą czytać, przez bota, osoba, dla której strona powstała, i osoby zarządzające botem. W przestrzeni roboczej, która szyfruje swoją zawartość, są one szyfrowane jak inna zawartość. Zobacz [Prywatność](/guide/privacy#encrypt-workspace-content).

Boty mają polecenie, by nigdy nie prosić o hasła, numery kart ani inne sekrety na stronie. Odpowiedzi ze strony publicznej traktuj jak pochodzące od nieznajomych.

Strona przyjmuje dane tylko wtedy, gdy bot opublikuje ją w ten sposób. Inne strony nie mogą niczego wysyłać.

## Znajdź i otwórz strony

- **Wszystkie strony:** otwórz **Bibliotekę** i wybierz **Witryny i gry**.
- **Strony jednego bota:** otwórz jego **Profil bota** → **Biblioteka**.
- **Z czatu:** dotknij karty strony albo przytrzymaj ją (lub kliknij prawym przyciskiem) i wybierz **Pokaż w Bibliotece**.

Strony otwierają się w przeglądarce, nigdy na własnych ekranach aplikacji:

| Platforma | Gdzie otwiera się strona |
| --- | --- |
| iOS | Safari View Controller, wewnątrz aplikacji |
| Android | Chrome Custom Tabs, wewnątrz aplikacji |
| macOS, Windows, Linux | Twoja domyślna przeglądarka |
| Web | Nowa karta |

Dla stron prywatnych i przestrzeni roboczej aplikacja dostaje link jednorazowego użytku, który działa 60 sekund i tylko dla ciebie. Twoja przeglądarka zachowuje potem dostęp do tej jednej strony na 30 minut. Dostęp jest sprawdzany przy każdym ładowaniu, więc odebranie komuś dostępu działa od razu.

## Udostępnij stronę

Każda strona ma jeden z trzech poziomów widoczności:

| Widoczność | Kto może ją otworzyć |
| --- | --- |
| **Tylko ja** | Osoba, dla której strona powstała, oraz osoby zarządzające botem. |
| **Przestrzeń robocza** | Wszyscy, którzy widzą bota. |
| **Każdy z linkiem** | Każdy z publicznym linkiem, zalogowany lub nie. |

Aby upublicznić stronę:

1. Otwórz stronę w **Bibliotece**, potem menu **…** → **Kto może to zobaczyć** → **Każdy z linkiem**.
2. Potwierdź **Upublicznij**. Pojawi się **Link publiczny**, który zostanie też skopiowany.

Linki publiczne są ukryte przed wyszukiwarkami, a każda strona publiczna ma opcję, dzięki której odbiorcy mogą ją zgłosić. Aby wycofać link, ustaw stronę na **Tylko ja** lub **Przestrzeń robocza**; stary link przestaje działać. Ponowne upublicznienie tworzy nowy link.

Stronę może też udostępnić bot. Upublicznienie strony to działanie wysokiego ryzyka, a udostępnienie jej przestrzeni roboczej to ryzyko średnie. Oba podlegają autonomii bota i regule działania **Udostępnianie i zaproszenia**. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

Każdy, kto może otworzyć stronę, może ją wyeksportować. Zmiana jej widoczności lub usunięcie jest dostępne dla osoby, dla której strona powstała, osób zarządzających botem i administratorów przestrzeni roboczej. Upublicznienie strony lub jej wycofanie jest zapisywane w dzienniku audytu.

Linki publiczne i zgłoszenia opisuje [Udostępnij coś](/guide/library#share-something).

## Eksportuj PDF

Otwórz stronę w **Bibliotece**, potem menu **…** → **Eksportuj PDF**. PDF to ta sama strona, wydrukowana przez serwer, i otwiera się tam, gdzie otwierają się strony.

## Usuń stronę

Otwórz stronę w **Bibliotece**, potem menu **…** → **Usuń**. Strona od razu znika z Biblioteki, a **Cofnij** ją przywraca. Po 30 dniach zostaje usunięta na stałe.

Do tego czasu publiczny link do niej nadal działa, a jej rutyna odświeżania nadal pracuje. Aby je zatrzymać od razu, ustaw stronę na **Tylko ja** i wyłącz rutynę w **Rutynach** przed usunięciem.

## Co strona może, a czego nie może

Strona to dokument HTML z blokiem danych JSON, a w przypadku witryny lub gry także jej własne pliki. Ta sama strona obsługuje aplikację, linki publiczne i eksport do PDF.

- **Bez zewnętrznych żądań.** Strony nie mogą ładować skryptów, stylów, obrazów ani danych z innych witryn. Strona z jednego pliku musi mieć wbudowane obrazy i czcionki; witryna lub gra ładuje je z własnych plików. Wysyłać cokolwiek mogą tylko [strony, które przyjmują dane](#pages-that-take-input), i tylko pod własny adres.
- **Bez działań w Casama.** Przyciski na stronie nie mogą wywoływać Casama ani bota. Aby zadziałać na tym, co widzisz, wróć do czatu.
- **Motyw.** Strony nie przejmują motywu twojej aplikacji. Boty mają polecenie używać jasnych i ciemnych kolorów, które dostarcza Casama, więc strony podążają za jasnym lub ciemnym trybem twojego systemu.
- **Rozmiar.** HTML może mieć do 2 MB, a dane do 1 MB. Pliki witryny lub gry mogą dodatkowo zająć do 25 MB.
- **Wersje.** Casama zachowuje ostatnie 20 wersji każdej strony.
- **Miejsce na dane.** W Casama Cloud strony wliczają się do miejsca w Bibliotece przestrzeni roboczej. Zobacz [Miejsce na dane](/guide/library#storage).

## Dla osób hostujących samodzielnie

Strony są serwowane z własnego adresu, oddzielnego od aplikacji, więc strona nigdy nie może dotknąć twojej sesji Casama. Ustaw `PAGES_URL` na jego publiczny adres, a `PAGES_PORT`, aby serwować go z procesu API. Pliki witryny lub gry są przechowywane w magazynie obiektów Biblioteki; zobacz [Biblioteka dla osób hostujących samodzielnie](/guide/library#for-self-hosters). Eksport PDF działa w osobnym kontenerze: włącz profil Compose `pdf` i ustaw `PDF_RENDERER_URL=http://pdf:3000`. Zobacz [PDF-y stron](/self-hosting/configuration#page-pdfs).

## Ograniczenia

- Na własnym serwerze **Eksportuj PDF** nie działa, dopóki administrator serwera nie włączy profilu `pdf`.
- Aplikacja nie ustawia daty wygaśnięcia linków publicznych, nie przywraca starych wersji ani nie wyświetla odpowiedzi strony. Wygasanie i stare wersje są dostępne przez API (`PATCH /v1/pages/{id}` z `expires_in_days` oraz `POST /v1/pages/{id}/revert`); o odpowiedzi poproś bota.
- Witryny nie mogą uruchamiać kodu na serwerze. O własnych domenach przeczytasz w [Witryny i domeny](/guide/sites-and-domains).
- Gdy witryna zostanie opublikowana ponownie, pliki jej starszych wersji zostają zapisane, dopóki strona nie zostanie usunięta.

## Powiązane

- [Biblioteka](/guide/library)
- [Rozmowa z botem](/guide/chat)
- [Rutyny](/guide/routines)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [API](/develop/api)
