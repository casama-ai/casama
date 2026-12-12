# Pamięć i wiedza

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Boty pamiętają to, co ważne o tobie i twojej pracy, więc nie musisz się powtarzać: to, co powiesz botowi w jednym czacie, może przypomnieć w następnym. Wiedza to co innego: to dokumenty, które dajesz botowi, takie jak pliki, strona internetowa lub repozytorium GitHub, i które bot przeszukuje i cytuje, gdy są potrzebne.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Pamięć | Wiedza |
| --- | --- | --- |
| Co zawiera | Krótkie notatki: fakty, preferencje, podsumowania dawnej pracy | Twoje dokumenty, podzielone na fragmenty |
| Skąd pochodzi | Bot zapisuje ją w trakcie rozmowy | Ty dodajesz źródła; Casama je czyta |
| Jak bot z niej korzysta | Najistotniejsze notatki są w każdym uruchomieniu | Bot przeszukuje ją, gdy wymaga tego pytanie, i podaje źródło |
| Gdzie nią zarządzać | **Pamięć** | **Profil bota** → **Wiedza** |

## Co pamiętają boty

Każdy bot ma własną pamięć; boty nigdy nie czytają pamięci nawzajem. Zapis w pamięci jest jednego z tych rodzajów:

| Rodzaj | Co to jest |
| --- | --- |
| **Fakt** | Coś prawdziwego o tobie, twojej pracy lub osobach, z którymi pracujesz. |
| **Preferencja** | Jak lubisz, żeby rzeczy były robione, na przykład styl pisania lub format. |
| **Epizod** | Podsumowanie wcześniejszej części długiej rozmowy. |
| **Podsumowanie** | Podsumowanie dawnej pracy. |

Zapisy w pamięci powstają na trzy sposoby:

- **Po każdym uruchomieniu** tani model bota czyta ostatnią wymianę i zapisuje do 10 trwałych faktów i preferencji. Pogawędki i jednorazowe prośby są pomijane.
- **Gdy o to poprosisz**, bot sam zapisuje zapis w pamięci („zapamiętaj, że jestem w America/Chicago”). Zapisanie w pamięci nigdy nie wymaga twojego zatwierdzenia, niezależnie od autonomii bota.
- **Gdy czat robi się długi**, starsze wiadomości są streszczane, gdy historia czatu przekroczy około 16 000 tokenów (albo 70% okna kontekstu modelu, jeśli to mniej), a streszczenie jest zapisywane jako epizod.

Nowy zapis, który mówi niemal to samo co istniejący, aktualizuje go zamiast dodawać kopię. Bez embeddingów wychwytywane są tylko dokładne duplikaty.

### Jak boty przypominają sobie zapisy

Na początku każdego uruchomienia bot dostaje 8 zapisów najbardziej pasujących do twojej wiadomości oraz wszystkie przypięte zapisy. Casama znajduje je po znaczeniu i jednocześnie po pasujących słowach.

Dopasowanie po znaczeniu wymaga embeddingów. Używają one klucza API OpenAI przestrzeni roboczej albo, jeśli go nie ma, wspólnego klucza OpenRouter serwera (jak w Casama Cloud). Bez żadnego z nich przypominanie dopasowuje tylko słowa. Logowanie planem ChatGPT nie zapewnia embeddingów.

## Przeglądaj i edytuj pamięć

1. Otwórz czat bota, wybierz **Więcej** (przycisk **…**) → **Profil bota**, a potem **Pamięć**.
2. Każdy zapis pokazuje swój rodzaj. Wpisz coś w polu wyszukiwania, aby przefiltrować listę: każde wpisane słowo musi pasować, w dowolnej kolejności.
3. Otwórz menu zapisu, aby:
   - **Przypnij** lub **Odepnij**: przypięte zapisy są zawsze w kontekście bota.
   - **Edytuj**: zmień tekst. Bot użyje nowej wersji następnym razem, gdy będzie istotna.
   - **Usuń**: zapis znika na dobre.

### Dodaj zapis samodzielnie

1. Na ekranie **Pamięć** wybierz **Dodaj zapis** (przycisk **+**).
2. Wybierz **Fakt** lub **Preferencja** i go zapisz, na przykład „Nasz rok finansowy zaczyna się w kwietniu”.
3. Wybierz **Zapisz**.

Jest przechowywany jak każdy zapis zapisany przez bota. Zapisy dodawać tutaj mogą tylko osoby zarządzające botem. Możesz też powiedzieć to botowi w czacie albo zaimportować zapisy (niżej).

Z CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## O tobie

Pamięć bota należy do jednego bota. **O tobie** należy do ciebie, a każdy bot, którego używasz, to czyta, w każdej przestrzeni roboczej. Otwórz to z karty na górze **Ustawień**.

Tutaj ustawiasz też swoje zdjęcie profilowe: dotknij go, aby wybrać **Zrób zdjęcie**, **Wybierz zdjęcie** lub **Usuń zdjęcie**. Jeśli logujesz się przez Google, twoje zdjęcie z Google jest kopiowane za pierwszym razem, a **Użyj mojego zdjęcia z Google** je przywraca. Twoje zdjęcie pojawia się na twoim awatarze i na liście członków przestrzeni roboczej.

| Pole | Gdzie używają go boty |
| --- | --- |
| **Jak boty mają się do ciebie zwracać?** | Wszędzie. Wypełniane na podstawie nazwy z logowania i pytane raz w czacie powitalnym. |
| **Zaimki** (opcjonalnie) | Wszędzie. |
| **Jak lubię odpowiedzi** | Wszędzie, na przykład „krótkie odpowiedzi, bez emoji”. |
| **O mnie** | Tylko tam, gdzie jest udostępnione (zobacz niżej). |
| **Czego nauczyły się boty** | Tylko tam, gdzie jest udostępnione (zobacz niżej). |

Gdy bot dowie się czegoś o tobie w czacie (twoja praca, rodzina, miejsca, gusta), zapisuje to w sekcji O tobie zamiast we własnej pamięci, którą widzą inne osoby korzystające z tego bota. Czat pokazuje **Zapisano w twoim profilu** z opcją **Cofnij**. Fakty o pracy, takie jak projekty, klienci i narzędzia, zostają w pamięci bota. Boty nie zapisują zdrowia, religii, poglądów politycznych, seksualności ani kłopotów finansowych, chyba że poprosisz je o zapamiętanie. Aby boty przestały zapisywać fakty o tobie, wyłącz **Ucz się o mnie z czatów**. Możesz sam dodawać, edytować, przypinać i usuwać fakty, a **Importuj z ChatGPT lub Claude** wypełnia je z pamięci innego asystenta.

**Gdzie jest udostępniane:** O mnie i poznane fakty są używane tylko w przestrzeniach roboczych, w których jesteś jedynym członkiem. W przestrzeni roboczej zespołu są wyłączone, dopóki nie włączysz **Używaj tego, co udostępniłem w …** dla tej przestrzeni, i wyłączają się same, gdy ktoś inny dołączy do jednej z twoich przestrzeni roboczych. O tobie widzisz tylko ty. To jest w eksporcie twoich danych i jest usuwane razem z kontem. Dopóki należysz do przestrzeni roboczej z włączonym szyfrowaniem w spoczynku, O tobie jest szyfrowane twoim własnym kluczem.

**Strony dla dorosłych:** domyślnie wyłączone. Włącz to w sekcji O tobie albo wybierz **Zezwól**, gdy bot zapyta, i potwierdź, że masz 18 lat lub więcej. Wtedy boty otwierają strony dla dorosłych na twoją prośbę i wypisują, co tam jest, jako tekst, bez obrazów. Działa tylko wtedy, gdy prosisz z Casama w sieci, w aplikacji na komputer albo w bezpośrednio pobranej wersji na Androida (nie w aplikacjach z App Store, Google Play ani Mac App Store) i tylko w czacie, którego nikt inny nie czyta. Nigdy nic z udziałem nieletnich, materiałów bez zgody ani prawdziwych osób prywatnych, niezależnie od ustawienia.

## Importuj zapisy z ChatGPT lub Claude

Jeśli ChatGPT lub Claude już cię zna, przenieś to tutaj.

1. Otwórz ekran **Pamięć** bota i wybierz przycisk importu (**Importuj zapisy z ChatGPT lub Claude**).
2. **Skopiuj** prompt do ChatGPT lub Claude, potem wklej jego odpowiedź w polu **Jego odpowiedź** i wybierz **Dalej**.
3. Casama zamienia odpowiedź w fakty i preferencje. Odznacz wszystko, co jest błędne, a potem wybierz **Zapisz**.

Zapisy mogą importować tylko osoby zarządzające botem. O importowaniu całych agentów przeczytasz w [Szablony, udostępnianie i import](/guide/sharing).

## Gdzie jest przechowywana pamięć

Domyślnie pamięć jest w twojej bazie danych Casama. Właściciele i administratorzy przestrzeni roboczej mogą zamiast tego trzymać ją w Honcho lub Supermemory, z własnym kontem przestrzeni roboczej. Ekran pamięci, eksport danych i usunięcie konta działają tak samo w obu przypadkach.

1. Przejdź do **Ustawienia** → **Ustawienia przestrzeni roboczej** → **Gdzie jest przechowywana pamięć**.
2. Wybierz **Supermemory** lub **Honcho** i wklej **Klucz API**.
3. Opcjonalnie: dla Honcho **przestrzeń roboczą Honcho** (zostaw puste, aby użyć utworzonej dla tej przestrzeni roboczej Casama). Dla Honcho lub Supermemory na własnym serwerze jego **Adres serwera**.
4. Włącz **Skopiuj obecne zapisy**, aby przenieść zapisy każdego bota, także przypięte.
5. Wybierz **Zapisz**. Casama sprawdza połączenie przed zapisaniem.

Aby wrócić, otwórz ten sam arkusz i wybierz **Użyj ponownie wbudowanej pamięci**. Zapisy zapisane u dostawcy tam zostają, a zapisy wbudowane nigdy nie zostały usunięte.

::: warning Usuwanie w Honcho
Honcho nie potrafi usunąć pojedynczej wiadomości, więc usunięcie tam zapisu go ukrywa, zamiast wymazać. Usunięcie konta usuwa całą sesję Honcho każdego bota.
:::

## Dodaj wiedzę

Daj botowi dokumenty do przeszukiwania, a będzie odpowiadać na ich podstawie i podawać źródło.

1. Otwórz **Profil bota** → **Wiedza**, a potem **Dodaj wiedzę**.
2. Wybierz, co dodać:
   - **Pliki**: wybierz **Wybierz pliki** i wskaż pliki PDF, Word (`.docx`), Markdown, HTML, CSV lub tekstowe, do 50 naraz.
   - **Witryna**: wpisz **Adres witryny**. Casama czyta do 50 stron w tej samej witrynie.
   - **GitHub**: wklej **link GitHub** do repozytorium. Casama czyta do 300 jego plików Markdown, tekstowych, HTML i CSV.
3. Właściciele i administratorzy przestrzeni roboczej mogą włączyć **Udostępnij każdemu botowi w przestrzeni roboczej**.
4. Wybierz **Dodaj**.

Źródła są czytane w ciągu około minuty. Każde pokazuje **Czeka na przeczytanie**, **Czytanie…**, liczbę dokumentów i fragmentów albo powód, dla którego nie dało się go przeczytać. Użyj **Synchronizuj teraz**, aby przeczytać źródło ponownie, albo **Usuń**, aby je usunąć.

Pliki PDF są czytane strona po stronie, a jeśli PDF ma własny tytuł, jest on używany. Zeskanowany PDF nie ma tekstu do przeczytania, więc kończy się komunikatem „This PDF has no text to read, probably because it's a scan”, zamiast zostać dodany jako pusty. Prześlij wersję z zaznaczalnym tekstem.

Przeszukiwanie witryn stosuje się do `robots.txt` witryny i przedstawia się jako `CasamaBot`. Prywatne repozytoria używają sekretu `GITHUB_TOKEN` przestrzeni roboczej (dozwolonego dla `api.github.com`). Zobacz [Aplikacje i połączenia](/guide/connections).

### Jak wiedza pozostaje aktualna

- Przesłane pliki są czytane raz.
- Witryny, repozytoria i źródła z połączeń odświeżają się co 24 godziny. Przez API możesz wybrać dowolny odstęp od 1 do 168 godzin przy dodawaniu źródła (`sync_every_hours`).
- Odświeżenie ponownie osadza tylko fragmenty, które się zmieniły, a źródło bez zmian nie jest w ogóle przepisywane, więc częste odświeżanie witryny, która rzadko się zmienia, kosztuje prawie nic.
- Źródło, które się nie powiedzie, jest ponawiane po 6 godzinach. Jeden nieczytelny plik jest zgłaszany bez zatrzymywania reszty.

### Jak boty używają wiedzy

Gdy pytanie tego wymaga, bot przeszukuje własne źródła i współdzielone źródła przestrzeni roboczej, tym samym wyszukiwaniem po znaczeniu i słowach, co w pamięci. Wyniki wracają jako ponumerowane fragmenty z dokumentem, miejscem w nim (nagłówek, strona lub wiersze CSV) i linkiem, a bot dostaje polecenie, by je cytować. W czacie krok wyszukiwania wymienia użyte źródła.

Wiedzę bota współdzielą wszyscy, którzy mogą z nim rozmawiać, bo źródła należą do bota lub przestrzeni roboczej, a nie do osoby. Źródła bota mogą zmieniać tylko jego opiekunowie, a współdzielone tylko administratorzy.

## Szyfrowanie

Przy włączonym szyfrowaniu w spoczynku zapisy w pamięci i fragmenty wiedzy są szyfrowane przed zapisaniem. Wyszukiwanie dopasowuje wtedy po znaczeniu, a nie po dokładnych słowach w zaszyfrowanym tekście. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Ograniczenia

- **Zeskanowanych PDF-ów** nie da się przeczytać: rozpoznawanie tekstu (OCR) nie jest obsługiwane.
- **Źródła z połączeń** (indeksowanie tego, co zwraca połączona aplikacja, taka jak Notion lub Google Drive) działają tylko przez API (`POST /v1/knowledge-sources` z `kind: connection`). Zmiany w aplikacji są podchwytywane przy następnym odświeżeniu, a nie od razu.
- Aplikacja nie potrafi zmienić częstotliwości odświeżania źródła, a odstępu nie można zmienić po dodaniu źródła.
- Aplikacja nie potrafi zmienić limitu stron witryny. Przez API `max_pages` sięga do 200.
- Honcho i Supermemory wychwytują tylko dokładne duplikaty zapisów, a nie prawie identyczne. Zapisów nie da się przenieść z powrotem od dostawcy do wbudowanej pamięci.
- Wyszukiwanie w czacie pokazuje źródła w kroku wyszukiwania, a nie jako osobną listę pod odpowiedzią.

## Powiązane

- [Rozmowa z botem](/guide/chat)
- [Szablony, udostępnianie i import](/guide/sharing)
- [Prywatność i bezpieczeństwo](/guide/privacy)
- [Boty i modele](/guide/bots)
