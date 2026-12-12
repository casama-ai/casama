# Projekty i tablica zgłoszeń

**Zadania** to wspólna tablica zgłoszeń dla ludzi i botów. Przypisz zgłoszenie botowi, a zacznie pracę, zda relację w komentarzach i przesunie zgłoszenie dalej. **Projekt** trzyma razem jedną większą pracę: jej czat, plan i listę do zrobienia, pliki i wszystko, co bot dla niej zrobił.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Zgłoszeń używaj do pojedynczych prac. Projektu używaj do pracy wymagającej kilku plików lub kilku sesji, takiej jak gra, witryna lub zestaw raportów.

## Tablica zgłoszeń

Otwórz **Zadania** w głównej nawigacji. Na tabletach i komputerach ma jedną kolumnę na status; na telefonach zgłoszenia są listą pogrupowaną według statusu:

| Kolumna | Znaczenie |
| --- | --- |
| **Do zrobienia** | Nierozpoczęte. |
| **W toku** | Ktoś albo bot nad tym pracuje. |
| **Do sprawdzenia** | Bot skończył, a człowiek powinien sprawdzić wynik. |
| **Zablokowane** | Utknęło. Nieudane uruchomienie bota trafia tutaj z komentarzem, dlaczego. |
| **Gotowe** | Zakończone. |

Filtruj tablicę przez **Wszystkie**, **Moje** lub **Boty**, według **Priorytetu** oraz według projektu za pomocą wyboru projektu (**Wszystkie projekty** lub jeden projekt). Aby zmienić status zgłoszenia, przytrzymaj je i przeciągnij do innej kolumny; na telefonie przytrzymaj je i wybierz, dokąd przenieść.

## Utwórz zgłoszenie

1. W **Zadaniach** dotknij **Nowe zgłoszenie**.
2. Wpisz **Tytuł** i **Szczegóły**.
3. Wybierz **Priorytet**: **Pilny**, **Wysoki**, **Średni**, **Niski** lub **Bez priorytetu**.
4. W sekcji **Przypisane do** wybierz bota albo zostaw **Nieprzypisane**.
5. Włącz **Wymaga sprawdzenia**, jeśli człowiek powinien sprawdzić pracę bota, zanim zostanie uznana za gotową.
6. Dotknij **Nowe zgłoszenie**.

Boty mogą też tworzyć, aktualizować, komentować i wyświetlać zgłoszenia, więc możesz poprosić bota: „zaplanuj tę pracę na tablicy”.

## Gdy bot pracuje nad zgłoszeniem

Przypisanie bota przy tworzeniu zgłoszenia, zmianie przypisania albo gdy przypisze je inny bot, rozpoczyna uruchomienie we własnym wątku zgłoszenia z tym botem:

1. Zgłoszenie przechodzi do **W toku**.
2. Bot nad nim pracuje i zdaje relację w komentarzach zgłoszenia.
3. Gdy uruchomienie się kończy, zgłoszenie, które nadal jest otwarte, przechodzi do **Do sprawdzenia**, jeśli wymaga sprawdzenia, a w przeciwnym razie do **Gotowe**. Odpowiedź bota jest dodawana jako komentarz.
4. Jeśli uruchomienie się nie powiedzie, zgłoszenie przechodzi do **Zablokowane**, bot komentuje dlaczego, a właściciel zgłoszenia dostaje powiadomienie.

Skomentowanie zgłoszenia bota budzi bota, więc możesz odpowiadać na jego pytania lub prosić o zmiany od razu na miejscu. Ręczne przenoszenie zgłoszeń między kolumnami nigdy nie budzi bota.

## Arkusz zgłoszenia

Dotknij zgłoszenia, aby je otworzyć. Z arkusza możesz:

- zmienić jego **Status**, **Priorytet** i bota w **Przypisane do**,
- przypisać je do siebie przez **Ja**,
- włączyć lub wyłączyć **Wymaga sprawdzenia**,
- czytać i dodawać **Komentarze**,
- **Otworzyć wątek bota**, aby zobaczyć całą rozmowę,
- **Usunąć zgłoszenie**.

## Projekty

Projekt potrzebuje tylko nazwy i bota. Zawiera:

| Część | Gdzie to widzisz |
| --- | --- |
| **Czat projektu** | Temat z botem. To, co bot tam robi, należy do projektu. |
| **Utworzone w tym projekcie** | Witryny, gry, obrazy, filmy, dokumenty i pliki, które bot dla niego zrobił. Są też w [Bibliotece](/guide/library). |
| **Plan** | Notatki bota o tym, co zrobione, a co dalej. |
| **Do zrobienia** | Zgłoszenia na tablicy należące do projektu. |
| **Pliki** | Jeden folder na komputerze bota na pliki robocze, takie jak kod. |

Nad projektem możesz pracować na dwa sposoby:

- **Razem, w jego czacie.** Tak zaczyna się każdy nowy projekt. Nic się nie dzieje, dopóki o to nie poprosisz.
- **Samodzielnie.** Bot przygotowuje szkic planu do zatwierdzenia, a potem pracuje w sesjach, aż cel zostanie osiągnięty. Zobacz [Pozwól botowi pracować nad tym samodzielnie](#let-the-bot-work-on-it-by-itself).

### Zacznij projekt

Są trzy sposoby:

- **Z tematu.** W temacie otwórz menu **…** czatu i dotknij **Zrób z tego projekt**. Temat staje się czatem projektu, a to, co bot już tam zrobił, jest przypisywane do projektu. Ogólny nie może zostać projektem.
- **Z listy.** W **Zadaniach** otwórz wybór projektu i dotknij **Zarządzaj projektami**, potem **Nowy projekt**. Wpisz **Nazwę**, wybierz **Bota prowadzącego** i dotknij **Utwórz projekt**. Projekt dostaje nowy temat jako swój czat.
- **Prosząc bota.** Poproś o niego („zacznij projekt dla tego”) albo pozwól botowi go zacząć, gdy praca wyraźnie wymaga kilku plików. W temacie temat staje się czatem projektu. W Ogólnym tylko to, co bot robi w tej odpowiedzi, jest przypisywane do projektu.

Aby nadać projektowi malowaną **Okładkę**, wybierz ją w **Nowy projekt** albo w sekcji **Okładka** na ekranie projektu (**Brak** ją usuwa). Pokazuje się na liście projektów, na jego karcie w Bibliotece i na górze ekranu projektu.

### Znajdź projekt

- **Biblioteka** ma u góry wiersz **Projekty**, po jednej karcie na projekt. Dotknij karty, aby otworzyć projekt, albo **Zobacz wszystko**, aby zobaczyć listę.
- Temat, który jest czatem projektu, pokazuje u góry chip **Projekt**, a w menu **…** opcję **Otwórz projekt**.
- Element w Bibliotece pokazuje projekt, do którego należy. Dotknij go, aby otworzyć projekt.

Projekt nie jest folderem: to, co do niego należy, nadal pokazuje się w głównej siatce Biblioteki. Aby zobaczyć rzeczy tylko jednego projektu, otwórz projekt i dotknij **Zobacz wszystko** obok **Utworzono w tym projekcie**.

### Przenieś coś do projektu lub z niego

Rzeczy przypisują się same: wszystko, co bot zrobi w czacie projektu albo pracując nad projektem, należy do niego. Aby zmienić to ręcznie, otwórz rzecz w **Bibliotece**, otwórz jej menu **…** i dotknij **Przenieś do projektu**. Wybierz projekt albo **Bez projektu**, aby ją wyjąć.

### Pliki i kod

Bot trzyma pliki robocze projektu w jednym folderze na swoim komputerze. **Pliki** na ekranie projektu otwierają ten folder. Jest pusty, dopóki bot nic w nim nie zapisze.

Kod i inne pliki robocze zostają na komputerze. Trafiają do Biblioteki, gdy bot podlinkuje któryś w odpowiedzi albo zachowa folder jako jeden zip z etykietą **Źródło** (poproś go o to, jeśli jeszcze tego nie zrobił). Ponowne zachowanie tworzy nową wersję tego samego elementu. Biblioteka jest przechowywana przez serwer, więc ta kopia przetrwa reset komputera. Zobacz [Pliki z komputera bota](/guide/library#files-from-the-bot-s-computer).

### Zakończ projekt

W projekcie, nad którym pracujecie razem, dotknij **Oznacz jako gotowy**. Dotknij **Otwórz ponownie**, aby wrócić do pracy.

### Pozwól botowi pracować nad tym samodzielnie

Włącz przełącznik **Pozwól, aby Anna pracowała nad tym samodzielnie** (z nazwą twojego bota) na ekranie projektu albo w arkuszu **Nowy projekt**. Prosi o:

1. **Cel**,
2. **Gotowe, gdy**: po czym poznasz, że projekt jest skończony (opcjonalnie),
3. **Budżet** w dolarach (opcjonalnie).

Dotknij **Zacznij planowanie**. Bot przygotowuje w czacie projektu szkic planu: kamienie milowe ze zgłoszeniami, kto ma wykonać które, które kamienie milowe wymagają twojej akceptacji oraz plan w formie pisemnej. Gdy będzie gotowy, dostaniesz powiadomienie. Dopóki go nie zatwierdzisz, ponowna prośba do bota o plan zastępuje zaproponowane zgłoszenia. Nic nie rusza przed zatwierdzeniem.

Wyłącz przełącznik, aby wrócić do pracy razem. Nic więcej nie zaczyna się samo; sesja, która już trwa, dobiega końca. Ponowne włączenie później wznawia plan, który zatwierdzono.

### Zatwierdź i śledź postępy

Ekran projektu pokazuje:

- status (**Planowanie**, **Aktywny**, **Wstrzymany**, **Zablokowany**, **Gotowy** lub **Anulowany**) i, jeśli jest, powód,
- **Zatwierdź plan**, gdy plan czeka na ciebie,
- **Wstrzymaj** lub **Wznów**,
- **Utworzone w tym projekcie**,
- **Cel** i wydatki w stosunku do **Budżetu**,
- **Kamienie milowe**, z liczbą ukończonych zgłoszeń z ogółu oraz przyciskiem **Zatwierdź**, gdzie coś czeka na ciebie,
- **Plan**, **Zgłoszenia** i **Oś czasu** wszystkich uruchomień,
- **Pliki**,
- **Czat projektu**, który otwiera rozmowę z botem prowadzącym.

Dotknij **Zatwierdź plan**, aby projekt stał się aktywny.

### Jak projekt działa samodzielnie

Po zatwierdzeniu planu Casama co minutę sprawdza każdy aktywny projekt, który pracuje samodzielnie. Gdy nic dla niego jeszcze nie działa, robi następną rzecz:

1. **Wstrzymuje**, jeśli projekt osiągnął budżet lub minął termin. Dostajesz notatkę w czacie projektu i powiadomienie.
2. **Zamyka ukończone kamienie milowe.** Kamień milowy wymagający akceptacji czeka, aż dotkniesz **Zatwierdź**.
3. **Zaczyna sesję** dla maksymalnie 10 gotowych zgłoszeń w bieżącym kamieniu milowym, od najwyższego priorytetu. W sesji bot prowadzący pracuje nad zgłoszeniami albo przekazuje je innym botom, na bieżąco aktualizuje statusy i plan.
4. **Podsumowuje.** Gdy wszystkie zgłoszenia są gotowe, ostatnia sesja sprawdza kryteria ukończenia i oznacza projekt jako **Gotowy**. Jeśli kryteria nie są spełnione, projekt przechodzi w **Zablokowany**, czekając na twoją decyzję.

Bot prowadzący może też wstrzymać projekt i zadać ci pytanie; dostajesz powiadomienie, a projekt pokazuje **Zablokowany**, dopóki nie odpowiesz w czacie projektu i nie dotkniesz **Wznów**.

Sesje to zwykłe uruchomienia, więc obowiązują zwykłe limity kroków i czasu. Każde uruchomienie dla projektu liczy się do jego wydatków: sesje, uruchomienia zgłoszeń, praca, którą bot deleguje, i twoje własne wiadomości w czacie projektu. Postęp jest zapisywany w bazie danych, więc projekt wznawia się tam, gdzie stanął, po restarcie serwera.

## Kto co może

- Projekt utworzony z listy widzą wszyscy w przestrzeni roboczej.
- Projekt, który wyrósł z twojego własnego czatu (utworzony z tematu albo założony tam przez bota), widzisz ty i osoby, które mogą otworzyć ten czat.
- Zgłoszenia są na wspólnej tablicy, więc każdy w przestrzeni roboczej widzi zadania projektu.
- Właściciel projektu, administratorzy przestrzeni roboczej i osoby zarządzające botem prowadzącym mogą zatwierdzać plan, zatwierdzać kamienie milowe, wstrzymywać, wznawiać, kończyć projekt oraz włączać i wyłączać samodzielną pracę.

## Ograniczenia

- Aplikacja nie pozwala jeszcze ustawić terminu projektu, zmienić jego nazwy ani go anulować. Wszystkie trzy są dostępne przez [API](/develop/api) (`PATCH /v1/projects/{id}`), które zmienia też budżet i plan.
- Projekt ma jednego bota prowadzącego, a jego czat jest z tym botem.
- Etykiety i terminy zgłoszeń istnieją w API, ale nie są pokazywane na tablicy.

## Powiązane

- [Biblioteka](/guide/library)
- [Rutyny](/guide/routines)
- [Boty pracujące razem](/guide/bots-together)
- [Użycie i budżety](/guide/usage)
- [Czaty grupowe](/guide/group-chats)
- [API](/develop/api)
