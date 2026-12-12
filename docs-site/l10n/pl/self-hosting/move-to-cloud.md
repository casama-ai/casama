# Przejdź do Casama Cloud

Przenieś całą przestrzeń roboczą z własnego serwera do Casama Cloud albo z powrotem. Twoje boty, czaty, pamięć, rutyny, pliki i komputery idą razem z nią. Nic się nie zmienia, dopóki nie potwierdzisz ekranu, który mówi, co się zmieni, a stara strona zostaje nietknięta, dopóki przenoszenie się nie zakończy.

Jeśli chcesz tylko modeli Casama i zostawić swój serwer, zobacz zamiast tego [Modele Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Przenieść ją może tylko właściciel przestrzeni roboczej.

## Przenieś do Casama Cloud

1. Otwórz **Ustawienia** i wybierz **Przenieś do Casama Cloud**.
2. Wybierz **Przenieś do Casama Cloud**, zaloguj się kontem Casama i wybierz, dokąd ma trafić:
   - **Nowa przestrzeń robocza** zaczyna jako pusta w Casama Cloud, nazwana twoim imieniem.
   - **Przestrzeń robocza, którą już masz,** przyjmuje przenoszone elementy obok tego, co w niej jest. Nic nie jest nadpisywane, a nazwy, które się powtarzają, dostają „(przeniesione)”. Dobrym wyborem jest przestrzeń robocza, która już płaci za modele Cloud.
3. Przeczytaj ekran sprawdzenia. Jest bezpłatny, niczego nie zmienia i trwa mniej niż 30 sekund.
4. Wybierz **Rozpocznij przenoszenie**.
5. Obserwuj postęp albo zamknij aplikację. Przenoszenie trwa dalej bez niej, a gdy się skończy albo będzie cię potrzebować, dostaniesz powiadomienie.

Przenoszenie idzie z twojego serwera do Casama Cloud, nigdy przez twój telefon.

### Ekran sprawdzenia

- **Gotowe do przeniesienia** pokazuje rozmiar i mniej więcej ile to potrwa oraz jak długo twoje boty będą wstrzymane pod koniec. Jeśli przerwa jest długa, mówi o tym i możesz wybrać spokojną porę.
- **Co przechodzi** zlicza boty, czaty, wspomnienia, rutyny, pliki, komputery i osoby.
- **Co wymaga twojej uwagi potem** wymienia to, co robisz po drugiej stronie (zobacz niżej).
- **Ta przestrzeń robocza nie mieści się w tamtejszym planie** pokazuje, co jest ponad limit i który plan pasuje: osoby, boty, komputery albo miejsce. Wybierz plan w Casama Cloud, a potem wybierz **Sprawdź ponownie**.
- **Najpierw zaktualizuj ten serwer** pojawia się, gdy twój serwer jest starszy niż ten, na który przenosisz. Zaktualizuj go (`casama selfhost update` albo aplikacja na komputer), a potem sprawdź ponownie.
- **Przenieś moje klucze** jest domyślnie włączone. Zobacz niżej.

### Co dzieje się podczas przenoszenia

1. **Kopiowanie.** Pliki i foldery domowe komputerów są kopiowane, gdy wszystko nadal działa.
2. **Wstrzymanie.** Boty, rutyny i kanały są wstrzymane na krótko, a czat staje się tylko do odczytu. Ostatnie zmiany są kopiowane, a potem wszystko się przełącza. Zwykle około 2 minut dla serwera osobistego.
3. **Import.** Casama Cloud przyjmuje dane, a aplikacja sama przełącza się na Cloud.

Nadawca, który wywołuje webhooki twojego starego serwera podczas wstrzymania, dostaje odpowiedź, żeby spróbować ponownie później.

## Co się przenosi, a co nie

| Przechodzi | Czeka na ciebie potem |
| --- | --- |
| Boty, czaty, uruchomienia i zdarzenia | Połączenia aplikacji (Google, Slack i podobne): zaloguj się do nich ponownie. Należą do rejestracji aplikacji twojego serwera i nie mogą się przenieść |
| Pamięć (od razu przeszukiwalna po słowach; **Pamięć nadrabia zaległości**, dopóki nie skończy się ponowne indeksowanie, kilka minut) | Plany ChatGPT powiązane z osobą: zaloguj się do ChatGPT ponownie |
| Rutyny, pliki, aplikacje i ich dane, wtyczki, ustawienia | Osoby: członkowie są dopasowywani do kont Casama po adresie e-mail. Pozostali dostają zaproszenie e-mailem i są widoczni jako „(zaproszona)”, dopóki go nie przyjmą |
| Folder domowy każdego komputera | Komputery startują od nowa, z przywróconym folderem domowym. Pakietów, które zainstalowano w systemie, tam nie ma |
| Klucze modeli i aplikacji do czatu, z **Przenieś moje klucze** | Zatwierdzenia, pełny dostęp i dostęp do urządzenia zaczynają od ustawień domyślnych nowego serwera. Sprawdź je dla każdego bota |

Wtyczki i aplikacje przechodzą po przybyciu te same kontrole co instalacja z galerii.

### Przenieś moje klucze

Z włączonym **Przenieś moje klucze** twoje klucze modeli i aplikacji do czatu (Telegram, Slack i tak dalej) podróżują z serwera na serwer, zapieczętowane tak, że odczyta je tylko nowy serwer. Bot Telegram jest kierowany do nowego domu, gdy jego klucz idzie razem z nim. Gdy opcja jest wyłączona, dodajesz klucze ponownie po drugiej stronie. Ekran sprawdzenia mówi, ile kluczy przechodzi.

## Wstrzymanie

Dla typowego serwera osobistego wstrzymanie trwa mniej niż 5 minut, a ekran sprawdzenia podaje rzeczywistą liczbę z góry. Gdy trwa, boty, rutyny i kanały czekają, a czat jest tylko do odczytu. Nadawca, który w tym czasie wywołuje twoje webhooki, dostaje odpowiedź „spróbuj ponownie później” i ponawia próbę. Nic nie uruchamia się dwa razy: po przełączeniu twoje rutyny i kanały obsługuje tylko jeden serwer.

## Stary serwer potem

- Staje się **tylko do odczytu**, z komunikatem „Ta przestrzeń robocza została przeniesiona” i przyciskiem logowania do Casama Cloud albo **Zobacz starą kopię**.
- Jego rutyny, kanały i modele Casama Cloud są wyłączone.
- Przez 30 dni **przekazuje przychodzące webhooki** do Casama Cloud, o ile nadal działa. Gdy możesz, podaj każdemu nadawcy nowy adres webhooka; lista kontrolna je wymienia.
- Inne urządzenia zalogowane do niego widzą **Ta przestrzeń robocza została przeniesiona**, z jednym dotknięciem do przełączenia.
- Po 30 dniach usuń go. W aplikacji na komputer to jedno dotknięcie.
- Aplikacje zbyt stare, żeby wiedzieć o przenoszeniu, nadal pokazują zwykły komunikat: „Ta przestrzeń robocza została przeniesiona. Zaktualizuj aplikację albo zaloguj się na casama.ai”.

Przestrzeń robocza przenosi się raz. Ponowne rozpoczęcie tego samego przenoszenia mówi, kiedy już zostało przeniesione, zamiast robić kopię.

## Gdy coś pójdzie nie tak

Jeśli przenoszenie się zatrzyma, ekran mówi **Przenoszenie się zatrzymało** i „Nic się tu nie zmieniło: ta przestrzeń robocza nadal działa.” Twój stary serwer działa dalej sam, na wpół zrobiona kopia po drugiej stronie jest usuwana i nic nie jest naliczane. Wybierz **Spróbuj ponownie**: wznawia od miejsca zatrzymania, zachowując to, co już dotarło. Jeśli kod przenoszenia wygasł, poprosi o nowy.

## Przenieś na własny serwer

Dla osób, które chcą opuścić Casama Cloud albo przenieść się między dwoma własnymi serwerami.

1. Na serwerze, który przyjmie przestrzeń roboczą, otwórz **Ustawienia** i wybierz **Przynieś tu przestrzeń roboczą**. Pokaże adres serwera i kod przenoszenia. Kod działa raz, do pokazanej godziny. Nie masz jeszcze serwera? W aplikacjach na komputer, które mogą go zainstalować (aplikacja na Maca z casama.ai, Windows i Linux), najpierw wybierz **Zainstaluj Casama Server**. Aplikacje Mac App Store, iOS, Android i internetowa przyjmują tylko adres serwera, który już działa.
2. W przestrzeni roboczej, którą przenosisz, otwórz **Ustawienia** i wybierz **Przenieś na własny serwer**.
3. Wpisz adres i kod przenoszenia, a potem wybierz **Sprawdź**.
4. Przeczytaj ekran sprawdzenia jak wyżej, a potem wybierz **Rozpocznij przenoszenie**.

To samo sprawdzenie, wstrzymanie i przełączenie przebiegają w drugą stronę. Potem:

- Przestrzeń robocza w Casama Cloud staje się tylko do odczytu na 30 dni, a potem obowiązuje zwykły okres karencji przed usunięciem. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Subskrypcje

Plany zostają tam, gdzie są. Przenoszenie nigdy nie przenosi płatności.

- **Przenoszenie do Casama Cloud:** twoje boty działają na planie Cloud przestrzeni roboczej. Jeśli płaciłeś za licencję firmową dla starego serwera, anuluj ją, gdy przestanie być potrzebna. Zobacz [Licencje](/self-hosting/licenses).
- **Powrót na własny serwer:** twój plan Casama Cloud nadal się odnawia. Na ostatnim ekranie wybierz **Zarządzaj planem** i anuluj go, gdy się urządzisz. Jeśli chcesz mieć modele Casama na swoim serwerze, zostaw go i włącz modele Casama Cloud.
- **Planów kupionych w sklepie z aplikacjami** Casama nie może anulować. **Zarządzaj planem** otwiera stronę subskrypcji w sklepie.

## Powiązane

- [Modele, komputery i kredyty Casama Cloud](/self-hosting/casama-link-cloud)
- [Co wraca do domu](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licencje](/self-hosting/licenses)
- [Aktualizacje i wycofywanie](/self-hosting/updates)
- [Obsługa](/self-hosting/operations)
