# Co wychodzi na zewnątrz

Co własny serwer Casama wysyła do nas. Twoje czaty, pliki i pamięć zostają na twoim serwerze.

## Twój serwer

Każdy własny serwer, także ten z aplikacji na komputerze, sam z siebie wysyła do Casama jedno: **codzienne sprawdzenie licencji**. Zawiera twój klucz licencji (który wskazuje twoje konto Casama lub twoją firmę), identyfikator instancji serwera, wersję silnika i dwie liczby: ilu członków i ile botów ma serwer. Nigdy imion i nazwisk, czatów, plików ani pamięci. Trafia do `api.casama.ai` (`CASAMA_LICENSE_SERVER`) i odnawia twój klucz. Nie można go wyłączyć, dopóki serwer używa klucza online. Klucz biznesowy offline nie wysyła sprawdzenia.

Jeśli sprawdzenie nie powiedzie się, bo jesteś offline, nic się nie zmienia, dopóki klucz nie wygaśnie. Jeśli Casama unieważni licencję, przy następnym sprawdzeniu serwer przechodzi w stan wygasłej licencji: twoje dane można nadal odczytać i wyeksportować, a nowe uruchomienia botów są zatrzymane.

Wszystko inne z serwera jest wyłączone, dopóki tego nie włączysz:

- **Statystyki użycia:** domyślnie wyłączone. Z `TELEMETRY=on` serwer raz w tygodniu wysyła losowy identyfikator instancji, wersję Casama oraz liczbę botów i użytkowników aktywnych w ciągu ostatnich 7 dni.
- **Analityka produktu i raporty o błędach:** wyłączone, dopóki nie ustawisz własnych kluczy. Trafiają tam, gdzie je skierujesz.
- **`DO_NOT_TRACK=1`** wyłącza wszystko, co opcjonalne.

Sygnał stanu dla serwerów biznesowych jest planowany na późniejsze wydanie: wersje, skróty obrazów, stan migracji i stan usług, nigdy czaty, pliki ani pamięć. Będzie domyślnie włączony, z jednym ustawieniem do wyłączenia.

## Rzeczy, z których korzystasz

Te funkcje kontaktują się z Casama lub innymi tylko ze względu na to, co robią:

| Funkcja | Co opuszcza twój serwer | Jak wyłączyć |
| --- | --- | --- |
| Galeria | Pobiera publiczny katalog z `gallery.casama.ai` i liczniki użycia z `api.casama.ai`. Twoje instalacje nie są wysyłane | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Nazwa i adres serwera oraz jego sprawdzenia | Wyłączone, dopóki tego nie włączysz |
| Powiadomienia na telefonie | Aplikacje ze sklepów mogą dostawać powiadomienia tylko przez przekaźnik push Casama, więc powiadomienie na twój telefon po drodze przechodzi przez Casama Cloud. Nic tam nie jest przechowywane: ani tokeny urządzeń, ani tekst | Włącz prywatne powiadomienia, aby wysyłać je bez treści |
| [Modele Casama Cloud](#casama-cloud-models) | Prompty i odpowiedzi botów, które przełączysz, przechodzą przez Casama Cloud | Wyłączone, dopóki administrator tego nie włączy |
| [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud) | Polecenia komputera i wywołania modeli | Wyłączone, dopóki nie dodasz klucza |
| [Przejście do Casama Cloud lub z niego](#when-you-move-to-casama-cloud) | Cała przestrzeń robocza, jednorazowo | Tylko gdy rozpoczniesz przenoszenie |
| Modele | Twoje rozmowy trafiają do dostawcy modelu, którego wybierzesz. Model lokalny zostawia je na twojej maszynie | Twój wybór modelu |
| Aplikacje i wyszukiwanie w internecie | Co bot wysyła do usług, które połączysz | Twoje połączenia |

Zalogowanie się kontem Casama w celu uzyskania licencji to zwykłe logowanie do Casama Cloud, objęte naszą [polityką prywatności](https://casama.ai/privacy).

## Modele Casama Cloud

Wyłączone, dopóki administrator serwera nie włączy ich w **Ustawienia → Modele → Casama Cloud**. Wtedy, dla botów i zadań, które z nich korzystają:

- **Przechodzi przez:** wiadomości, które bot wysyła do modelu, i jego odpowiedź przechodzą przez Casama Cloud do dostawcy modelu. Casama ich nie przechowuje.
- **Zapisywane:** nazwa serwera, model, liczba tokenów i koszt. Widać je w rachunku Cloud płacącej przestrzeni roboczej i na ekranie Użycie twojego serwera. Wywołania wykonane dla osoby niosą nieprzejrzysty identyfikator, dzięki czemu może działać dzienny limit na osobę.
- **Wysyłane też:** dzienne sprawdzenie planu, pozostałego użycia i stanowisk oraz liczby członków serwera z codziennego sprawdzenia licencji.
- **Zostaje u ciebie:** boty, czaty, pamięć, pliki i komputery. Zadania, które używają twoich własnych kluczy, takie jak głos na żywo, rozmowy telefoniczne i wideo, nigdy nie trafiają do Casama.

Członkowie serwera biznesowego lub próbnego dostają informację raz, gdy ich bot po raz pierwszy odpowie przez Casama Cloud. Wyłączenie zatrzymuje to wszystko naraz. Zobacz [Modele Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Gdy przenosisz się do Casama Cloud

Tylko gdy rozpoczniesz przenoszenie, serwer wysyła przestrzeń roboczą do Casama Cloud, z serwera na serwer, jednorazowo: boty, czaty i uruchomienia, pamięć, rutyny, pliki, aplikacje i ich dane, wtyczki, ustawienia oraz folder domowy każdego komputera. Klucze modeli i aplikacji czatu trafiają tylko po zaznaczeniu **Zabierz moje klucze**, zapieczętowane tak, że odczyta je tylko Casama Cloud. Casama Cloud przechowuje potem przestrzeń roboczą jak każdą inną i rozlicza ją jak każdą. Przeniesienie z powrotem na własny serwer wysyła ją w drugą stronę. Zobacz [Przenieś do Casama Cloud](/self-hosting/move-to-cloud).

## Oficjalne aplikacje

Aplikacje Casama połączone z twoim serwerem wysyłają tylko raporty o awariach i jeden anonimowy sygnał dziennie, że „aplikacja była dziś używana”. Bez ekranów, bez zdarzeń, bez identyfikatora konta. Wyłączenie **Ustawienia → Prywatność → Udostępniaj dane o użyciu** je zatrzymuje. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy).

## Powiązane

- [Licencje](/self-hosting/licenses)
- [Przenieś do Casama Cloud](/self-hosting/move-to-cloud)
- [Konfiguracja](/self-hosting/configuration#telemetry-and-observability)
- [Prywatność i bezpieczeństwo](/guide/privacy)
