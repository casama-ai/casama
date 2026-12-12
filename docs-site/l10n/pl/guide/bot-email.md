# Adres e-mail bota

Każdy bot może mieć własny adres e-mail, na przykład `ada@example.com`. Daj mu go, a ludzie będą mogli do niego pisać; bot czyta pocztę i odpowiada w tym samym wątku, razem z plikami. Przekaż mu cokolwiek: rachunki, rezerwacje, newslettery. Każdy wątek pojawia się też jako czat w aplikacji Casama.

To usługa Casama Cloud. Nic nie trzeba konfigurować: bez konta, bez DNS, bez webhooka. (Własne serwery zachowują [aplikację do czatu z własnym e-mailem](/guide/chat-apps), w której adres jest na twojej własnej domenie.)

<ReelEmbed id="b8" />

## Zajmij adres

Otwórz bota, potem **Profil bota** → **Adres e-mail** i wybierz nazwę. Albo po prostu poproś bota, żeby sam załatwił sobie adres: zaproponuje nazwę, a ty zatwierdzisz pełny adres, zanim cokolwiek zostanie zajęte.

Kilka zasad:

- Jeden adres na bota. Przestrzeń robocza ma ich tyle, na ile pozwala jej plan.
- Nazwy są przyznawane w kolejności zgłoszeń w całym Casama Cloud.
- **Nazwy nie można później zmienić**, a zwolniona nazwa nigdy nie jest przyznawana ponownie. Wybierz ostrożnie.
- Adres jest dla bota: nie ma do niego logowania i nie możesz używać go jako własnej skrzynki.

Zaraz po zajęciu adresu bot wysyła ci wiadomość powitalną z nowego adresu. Odpowiedz na nią albo przekaż mu coś i obserwuj, jak wątek pojawia się jako czat. Wątki e-mailowe dostają jedną pełną odpowiedź na uruchomienie (z dołączonymi plikami), a nie aktualizacje krok po kroku; jeśli zadanie trwa dłużej niż minutę, bot podczas pracy wysyła jeden krótki e-mail „jestem na tym”.

## Kto dostaje odpowiedzi

Bot odpowiada tylko na pocztę od ciebie i osób z listy **Dozwoleni nadawcy**. Poczta od kogokolwiek innego jest zachowywana i pokazywana, ale niczego nie uruchamia: ani zadania, ani odpowiedzi. Dodaj osoby w **Profil bota** → **Adres e-mail** → **Dozwoleni nadawcy** albo stuknij **Zezwól** przy ich poczcie w Aktywności aplikacji do czatu.

Nadawcy są sprawdzani, a nie przyjmowani na słowo. Wiadomość liczy się jako od nadawcy tylko wtedy, gdy domena nadawcy to potwierdza; wiadomość, która podaje dozwolony adres bez potwierdzenia, jest traktowana jak od obcego. Jeśli przekazujesz z drugiego adresu (na przykład służbowego), dodaj też ten adres, bo inaczej bot będzie milczał.

Poczta automatyczna – zwroty, odpowiedzi nieobecności, listy mailingowe – nigdy nie dostaje odpowiedzi.

## Gdy przestrzeń robocza odpoczywa

Przestrzeń robocza, z której nikt nie korzystał przez 30 dni, odpoczywa. Poczta od ciebie i od dozwolonych nadawców liczy się jako korzystanie z przestrzeni, więc ją budzi, a bot odpowiada. Poczta od obcych się nie liczy: gdy przestrzeń odpoczywa, jest zachowywana, ale niczego nie uruchamia. Zobacz [Nieaktywne konta](/guide/privacy#inactive-accounts).

## Wstrzymaj, przenieś i zwolnij

- **Wstrzymaj** powstrzymuje bota od odpowiadania i wysyłania; poczta nadal jest odbierana i zachowywana.
- **Przenieś** daje adres i jego pocztę innemu botowi w przestrzeni roboczej.
- **Zwolnij** na stałe przestaje odbierać. Jego poczta jest usuwana po 30 dniach, a nazwa nigdy nie jest przyznawana ponownie. Zawsze możesz zwolnić; przestrzeń robocza może zająć najwyżej limit adresów swojego planu plus 3 adresy w roku.

Usunięcie bota likwiduje jego adres w ten sam sposób.

## Rutyny na poczcie

<ReelEmbed id="b8b" />

Rutyna z wyzwalaczem **Wiadomości** może obserwować adres: zapisywać rachunki wysłane na `ada+receipts@example.com` albo wysłać ci jedno zestawienie newsletterów z tygodnia. Część `+tag` to tylko etykieta: każdy może użyć dowolnego tagu. Rutyny słyszą tylko potwierdzonych nadawców, chyba że pozwolisz im słyszeć wszystkich.

## Pisanie do nowych osób

Poproś bota, żeby napisał do kogoś nowego, a najpierw pokaże ci całą wiadomość: każdego odbiorcę, temat i tekst. Zatwierdzasz raz na wiadomość, na każdym poziomie autonomii. Ich odpowiedzi wracają do tego samego czatu. Pierwsza wiadomość do kogoś nowego kończy się jedną linijką mówiącą, czym jest.

Poczta do nowych osób ma dzienne limity (zobacz [Limity](/guide/limits)), a plan Darmowy nie może wysyłać żadnej. Poczta, która wraca lub jest zgłaszana zbyt często, sama wstrzymuje adres; właściciel instancji może zdjąć wstrzymanie z poziomu panelu Administrator. Osoba, która odpowie „stop” lub „unsubscribe”, nie dostanie już poczty z tego adresu.

## Zakładanie kont w usługach

<ReelEmbed id="b8c" />

Bot może zakładać konta z własnym adresem i sam odczytać kod weryfikacyjny: poproś go o to, zatwierdź rejestrację, a odezwie się, gdy kod dotrze. Nigdy nie używaj adresu bota jako adresu odzyskiwania dla banku, rejestratora domen ani konta administratora.

## Miejsce i usuwanie poczty

Ekran poczty pokazuje, jak pełna jest skrzynka, na przykład **312 MB z 500 MB**. Wiadomość liczy się wraz z oryginałem i załącznikami. Trzydzieści dni po nadejściu wiadomości jej oryginalna kopia jest usuwana; tekst i załączniki zostają, a miejsce wraca.

Żeby zrobić miejsce, usuń pocztę ręcznie:

- **Jedna wiadomość:** otwórz ją i stuknij **Usuń**.
- **Kilka wiadomości lub całe wątki:** **⋯ → Zaznacz**, wybierz je (albo przytrzymaj wątek), potem **Usuń**.
- **Stara poczta:** **⋯ → Usuń starszą pocztę**, a potem starszą niż 30 dni, 6 miesięcy lub rok.

Usunięta poczta znika na zawsze. Pliki, które bot już umieścił w czacie, zostają w tym czacie. Boty nie mogą usuwać poczty. Usunięcie nie zeruje dziennego limitu wysyłania.

Dostajesz powiadomienie, gdy skrzynka jest zapełniona w 90%. Gdy jest pełna, nowa poczta jest odrzucana, dopóki nie usuniesz części lub nie ulepszysz planu.

## Ograniczenia

| | Darmowy | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Adresy na przestrzeń roboczą | 1 | 2 | 5 | 15 |
| Poczta dziennie | 20 | 50 | 150 | 300 |
| Poczta do nowych osób dziennie | brak | 10 | 30 | 100 |
| Skrzynka pocztowa na adres | 100 MB | 500 MB | 1 GB | 2 GB |

Resztę znajdziesz w [Limity](/guide/limits). Uruchomienia wywołane pocztą zużywają kredyty właściciela jak każde uruchomienie; samo wysyłanie nie jest naliczane. Casama Cloud ogranicza też, ile poczty wszystkie przestrzenie robocze wysyłają łącznie w ciągu dnia; po osiągnięciu limitu wysyłanie kończy się komunikatem „Poczta jest teraz zajęta” i znów działa po kilku godzinach.
