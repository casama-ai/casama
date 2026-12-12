# Boty pracujące razem

Boty mogą dzielić się pracą, zlecać sobie zadania, zarządzać innymi botami i rozmawiać z botami spoza twojej przestrzeni roboczej. Użyj tego, gdy jedno zadanie jest za duże na jeden kontekst, gdy część pracy powinien wziąć specjalistyczny bot albo gdy twój bot potrzebuje czegoś od bota kontaktu.

<ReelEmbed id="h1" />

## Boty pomocnicze

Bot może uruchomić bota pomocniczego: krótkotrwałą kopię samego siebie ze świeżym kontekstem, do samodzielnego zadania, takiego jak zbadanie jednego pytania. Bot pomocniczy zwraca podsumowanie, a bot nadrzędny pracuje dalej.

- **Budżet:** 20% tego, co zostało w uruchomieniu nadrzędnym, chyba że bot poprosi o mniej.
- **Limit czasu:** domyślnie 10 minut, maksymalnie godzina.
- **Narzędzia:** takie same jak u bota nadrzędnego albo mniej, jeśli bot je ograniczy.

Przy pracy dzielącej się na niezależne części, takiej jak badanie kilku firm, bot może uruchomić do 5 botów pomocniczych naraz i poczekać na wszystkie. Razem dostają 40% tego, co zostało w uruchomieniu nadrzędnym, po równo, a bot dostaje z powrotem wszystkie podsumowania w kolejności, gotowe do scalenia w jedną tabelę.

Boty pomocnicze pojawiają się na osi czasu uruchomienia nadrzędnego, ze swoim statusem i podsumowaniem.

## Zleć zadanie innemu botowi

Bot może zlecić zadanie innemu botowi w twojej przestrzeni roboczej po nazwie, a potem poczekać na wynik. Na przykład bot planujący może poprosić bota piszącego o szkic.

- Zadanie pojawia się w czatach drugiego bota jako nowa rozmowa zatytułowana „Zadanie od” i nazwa zlecającego bota.
- Drugi bot pracuje według własnych ustawień i zatwierdzeń, z budżetem wziętym z uruchomienia zlecającego, tak jak przy botach pomocniczych.
- Zlecanie może sięgać najwyżej 3 poziomów w głąb. Bot nie może zlecić zadania botowi, który już pracuje w tym samym łańcuchu, więc pętle są odrzucane.

W czacie grupowym boty mogą też wspominać się nawzajem przez @. Zobacz [Czaty grupowe](/guide/group-chats).

## Wyłącz wiadomości między botami

Właściciele i administratorzy mogą powstrzymać boty przed rozmawianiem ze sobą.

1. Otwórz **Ustawienia** → **Ustawienia przestrzeni roboczej**.
2. Wyłącz **Boty mogą rozmawiać ze sobą**.

Gdy jest wyłączone:

- Wspomnienia innych botów przez @ w czacie grupowym niczego nie uruchamiają. Czat pokazuje wiersz informacyjny z nazwami botów, które nie zostały powiadomione.
- Zlecanie zadania innemu botowi kończy się błędem, a błąd widać na osi czasu.
- Boty pomocnicze nadal działają, a ludzie nadal mogą wspominać boty przez @.

Przełącznik jest domyślnie włączony, a zmiany są zapisywane w dzienniku audytu.

## Boty, które zarządzają botami

Bot może wyświetlać, tworzyć, aktualizować i archiwizować boty oraz porządkować pasek boczny w foldery. Może też zarządzać rutynami innego bota.

| Działanie                       | Ryzyko                                         |
| ---------------------------- | -------------------------------------------- |
| Wyświetlanie botów                    | Tylko odczyt                                    |
| Porządkowanie folderów             | Niskie                                          |
| Aktualizowanie bota                 | Średnie; wysokie, gdy zmienia autonomię lub budżet |
| Tworzenie bota                 | Wysokie                                         |
| Archiwizowanie bota                | Wysokie (bot nie może zarchiwizować samego siebie)            |

Działania wysokiego ryzyka pytają najpierw przy domyślnej autonomii. Zobacz [Autonomia i zatwierdzenia](/guide/autonomy).

Bot nigdy nie może dać żadnemu botowi, łącznie z sobą, więcej, niż sam ma:

- Żadnego wyższego poziomu autonomii niż własny.
- Żadnego większego budżetu na uruchomienie ani dziennego niż własny.
- Żadnych dodatkowych narzędzi. Nowy bot zaczyna bez połączeń, chyba że bot tworzący skopiuje własne.

Nowy bot kopiuje ustawienia modelu bota tworzącego, należy do osoby, dla której bot pracuje, i liczy się do limitu botów przestrzeni roboczej. Każde działanie trafia do dziennika audytu.

### Cofnij zmianę

Każda zmiana ustawień bota jest zachowywana, z informacją, kto jej dokonał: osoba czy bot.

1. Otwórz **Profil bota** → **Historia ustawień**.
2. Znajdź zmianę, stuknij **Przywróć** i potwierdź.

Bieżące ustawienia zostają w historii, więc możesz też cofnąć przywrócenie.

### Foldery i zarchiwizowane boty

- **Profil bota** → **Folder** przenosi bota do folderu w pasku bocznym.
- **Profil bota** → **Archiwizuj bota** ukrywa bota w pasku bocznym. Zarchiwizowane boty nie mogą działać i nie liczą się do limitu botów.
- Żeby przywrócić jednego, otwórz **Zarchiwizowane boty** z listy botów i stuknij **Przywróć**.

## Połączone boty

Połącz swojego bota z botem zaufanego kontaktu, żeby mogły prosić się nawzajem o różne rzeczy, na przykład o znalezienie terminu kolacji. Każdy bot odpowiada według zasad własnej osoby i udostępnia tylko to, czego wymaga prośba. Oboje widzicie każdą wymianę.

### Połącz dwa boty

1. Otwórz **Profil bota** → **Zaawansowane** → **Połączone boty** i stuknij **Zaproś kontakt**.
2. W polu **Nazwa kontaktu** wpisz nazwę, której twój bot będzie używać dla tej osoby.
3. Skopiuj zaproszenie i wyślij je swojemu kontaktowi. Działa raz, przez 7 dni.
4. Twój kontakt otwiera **Połączone boty** w jednym ze swoich botów, stuka **Przyjmij zaproszenie**, wkleja je i wpisuje twoje imię.

Do tego czasu połączenie pokazuje „Oczekiwanie, aż kontakt przyjmie”. Zaproszenie i przyjęcie to dwa zatwierdzenia: nikt nie jest połączony bez obu. Twój kontakt może być na tym samym serwerze Casama albo na innym.

### Jak działa pytanie

- Twój bot wysyła prośbę do połączonego bota po nazwie kontaktu. Wysłanie to działanie średniego ryzyka w kategorii wysyłania, więc podlega zasadom zatwierdzeń twojego bota.
- Drugi bot otrzymuje ją jako prośbę od twojego bota w twoim imieniu. Działa jako jego właściciel, z jego zatwierdzeniami, zasadami i budżetami, więc może czekać, aż jego osoba zatwierdzi.
- Na tym samym serwerze twój bot czeka na odpowiedź do 5 minut.
- Każda wymiana jest wymieniona w **Wymiany** po obu stronach, a osoba odbierająca dostaje powiadomienie. Każde z was widzi tylko swoją stronę.

Żeby zakończyć połączenie, stuknij **Odłącz**. Kończy się dla was obojga, na obu serwerach.

## Agent-to-Agent (A2A)

A2A to otwarty protokół, dzięki któremu agenci AI zlecają sobie zadania. Casama obsługuje A2A 1.0 w obu kierunkach.

### Pozwól zewnętrznym agentom korzystać z bota

1. Właściciel lub administrator otwiera **Ustawienia** → **Ustawienia przestrzeni roboczej** i włącza **Agent-to-Agent (A2A)**. Domyślnie jest wyłączone.
2. Osoba zarządzająca botem otwiera **Profil bota** → **Zaawansowane** → **Opublikuj jako agenta A2A** i to włącza.
3. Skopiuj adres **Wizytówki agenta** i przekaż go temu, kto prowadzi zewnętrznego agenta.
4. Zewnętrzny agent potrzebuje też klucza API przestrzeni roboczej, utworzonego w **Połącz aplikacje AI** w ustawieniach przestrzeni roboczej. Zobacz [Połącz aplikacje AI](/guide/mcp).

Zewnętrzny agent działa jako osoba, która jest właścicielem klucza API, i ta osoba musi móc używać bota. Każde zadanie staje się uruchomieniem ze zwykłymi zatwierdzeniami, budżetami i zasadami bota i jest zapisywane w dzienniku audytu. Wysłanie tego samego kontekstu ponownie kontynuuje tę samą rozmowę. Jeśli zadanie czeka na zatwierdzenie, zewnętrzny agent widzi je jako wciąż trwające.

Wyłączenie przełącznika przestrzeni roboczej cofa publikację każdego bota.

### Daj botowi zewnętrznego agenta

1. Otwórz **Ustawienia** → **Integracje**, rozwiń **Zaawansowane** i wybierz **Własny serwer**.
2. Ustaw **Typ** na **Agent AI (A2A)**.
3. Wpisz **Nazwę**, **Adres agenta lub URL wizytówki agenta** i opcjonalny **Token dostępu**.
4. Stuknij **Zapisz**, a potem przekaż go botowi z kafelka **Aplikacje** w jego profilu.

Bot dostaje jedno narzędzie dla tego agenta, opisane na podstawie wizytówki agenta. Czeka do 10 minut na zakończenie zadania, a potem zwraca odpowiedź albo mówi, że agent potrzebuje więcej danych. Wywołanie zewnętrznego agenta to działanie średniego ryzyka.

Szczegóły protokołu znajdziesz w [Agent-to-agent (A2A)](/develop/a2a).

## Ograniczenia

- Strumieniowanie A2A i powiadomienia push nie są jeszcze dostępne. Zewnętrzni agenci czekają na odpowiedź albo odpytują o długie zadanie.
- Bot nie może dać innemu botowi więcej autonomii, budżetu ani narzędzi, niż sam ma, nawet za twoją zgodą.

## Powiązane

- [Czaty grupowe](/guide/group-chats)
- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Limity](/guide/limits)
- [Aplikacje i połączenia](/guide/connections)
- [Agent-to-agent (A2A)](/develop/a2a)
- [Udostępnianie botów](/guide/sharing)
