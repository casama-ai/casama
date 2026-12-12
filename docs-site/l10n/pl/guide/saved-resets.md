# Zapisane odnowienia

Zapisane odnowienie uzupełnia kredyty wliczone w twoją przestrzeń roboczą. Administrator twojego serwera może ci je dać po awarii albo w ramach dobrej woli. Nie można go kupić ani zdobyć.

Zajrzyj pod miernik kredytów w **Użycie** lub **Rozliczenia**. Komunikat pokazuje dokładny termin wygaśnięcia w twoim czasie lokalnym. Właściciele przestrzeni roboczej mogą wybrać **Użyj odnowienia** i przed potwierdzeniem sprawdzić kwotę uzupełnienia. Pozostali członkowie przestrzeni roboczej widzą odnowienie, ale nie mogą go użyć.

Odnowienie uzupełnia wliczony limit; użycie go przy prawie pełnym stanie daje niewiele kredytów. Nigdy nie uzupełnia ponad to, co okres faktycznie przyznał, na przykład mniejszą kwotę okresu próbnego, a druga darmowa przestrzeń robocza, która nie dostaje darmowych kredytów, nie dostaje ich też z odnowienia. Nie rusza kupionych kredytów. Przy ujemnym saldzie część uzupełnienia najpierw spłaca zaległość. Uzupełnione kredyty wygasają na końcu bieżącego okresu rozliczeniowego. Odnowienie może też wyczyścić dzienny limit modelu albo uzupełnić miesięczne godziny komputera, gdy administrator uwzględnił te opcje. Wyczyszczony dzienny limit obowiązuje wszędzie: na czacie, w rozmowach głosowych, w Casama Link i w wiadomościach od botów. Potwierdzenia nie może cofnąć właściciel przestrzeni roboczej.

Wstrzymana kampania, wyczerpany budżet kampanii, limit okresu przestrzeni roboczej albo brak czegokolwiek do uzupełnienia mogą chwilowo uniemożliwić odnowienie; mówi o tym wiersz pod miernikiem. Odliczanie do wygaśnięcia trwa dalej. Jeśli zapisano kilka odnowień, najpierw używane jest to dostępne, które wygasa najwcześniej.

## Dla właścicieli instancji

Otwórz **Admin → Odnowienia**. Włącz zapisane odnowienia, ustaw limit okresu i limit przechowywanych odnowień, a potem utwórz kampanię. Wybierz odbiorców, start i wygaśnięcie, procent uzupełnienia, opcjonalny limit na użycie, opcjonalny budżet łączny oraz powiadomienia o otrzymaniu i przypomnienia. Przed zapisaniem obejrzyj liczbę odbiorców i maksymalną ekspozycję na kredyty. Nowe kampanie są szkicami; wybierz **Zaplanuj**, aby je uruchomić.

Filtry odbiorców się przecinają. Puste listy planów lub przestrzeni roboczych zostawiają te filtry bez ograniczeń. Lista przestrzeni roboczych jest ustalana przy starcie kampanii. Przestrzenie robocze, które już mają maksymalną liczbę, są pomijane. Przestrzeń robocza, która subskrybuje po starcie, nie dostaje odnowienia.

Szkice i zaplanowane kampanie można edytować w pełni. Po starcie ustawienia odbiorców i uzupełnienia są stałe. Wstrzymanie zatrzymuje realizację, a wygasanie trwa dalej. Anulowanie zatrzymuje każde niewykorzystane odnowienie. Usunąć można tylko szkice. Aby zmienić odbiorców uruchomionej kampanii, anuluj ją i utwórz inną.

Gdy zapisane odnowienia są wyłączone, nic nie jest rozdawane: zaplanowana kampania czeka i startuje po ich włączeniu (jeśli nie wygasła), a jednorazowe odnowienie jest odrzucane.

Użyj pola identyfikatora przestrzeni roboczej, aby dać jednorazowe odnowienie, załadować historię, cofnąć niewykorzystane odnowienie albo cofnąć niewydane uzupełnienie użytego odnowienia. **Kopiuj CSV** kopiuje pełną przefiltrowaną historię audytu. Historia pozostaje po usunięciu szkicu lub przestrzeni roboczej.

Programiści używają `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` z `CASAMA_API_URL` i `CASAMA_ACCESS_TOKEN_FILE` wskazującymi plik z tokenem właściciela instancji. Używa to tej samej autoryzacji i śladu audytu co aplikacja. Nie umieszczaj tokenu w argumencie polecenia. Endpoint `/v1/admin/limit-resets/events.csv` strumieniuje pełny przefiltrowany dziennik. Endpoint zdarzeń JSON przyjmuje filtry `campaign_id`, `org_id` i `limit`, aby eksportować bardziej wąską historię.

[Bot administratora](./workspaces.md#the-admin-bot) właściciela instancji może zrobić to wszystko także z czatu. Czyta bez pytania; każda zmiana czeka na zatwierdzenie właściciela, a kampania, którą proponuje, zawsze ma budżet łączny.

Zapisane odnowienia są ukryte na serwerach z wyłączonymi rozliczeniami.
