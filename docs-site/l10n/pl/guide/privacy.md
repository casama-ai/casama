# Prywatność i bezpieczeństwo

Twoje czaty, zapisy w pamięci i pliki należą do ciebie. Ta strona opisuje, jak wyeksportować dane, usunąć konto, kontrolować, jak długo przechowywana jest historia uruchomień, szyfrować zawartość przestrzeni roboczej i chronić logowanie. Wyjaśnia też, czego Casama nigdy nie wysyła do modelu ani nigdzie indziej.

<ReelEmbed id="g7" />

## Karty na żywo

Karty pogody, cen, kursów i inne karty na żywo pytają publiczne usługi danych tylko o to, co jest wyszukiwane (miejsce zaokrąglone do około kilometra, symbol giełdowy, walutę, słowo; w przypadku cen lotów miejsca, daty i liczbę podróżnych; w przypadku przesyłki jej numer śledzenia), nigdy o twoje imię, konto ani czat. Obserwacja ceny trzyma podróż i ostatnią cenę na serwerze Casama do swojego końca, a sprawdzenia wysyłają tylko podróż. Gdy karta taryf mówi, że jej linki są afiliacyjne, **Zarezerwuj** otwiera najpierw link sieci afiliacyjnej, więc ta sieć widzi dotknięcie, zanim otworzy się serwis rezerwacyjny. **Porównaj na Aviasales** działa tak samo: otwiera link sieci afiliacyjnej z podróżą (miejsca, daty, podróżni i klasa), a potem Aviasales. Twoje miasto domowe dla kart (**Ustawienia > Karty**) to miasto, a nie adres. Zobacz [Karty na żywo](/guide/live-cards).

## Zgłoś lub zablokuj

Jeśli odpowiedź bota jest szkodliwa, przytrzymaj ją (albo kliknij prawym przyciskiem na komputerze) i wybierz **Zgłoś odpowiedź**. Możesz też zgłosić bota udostępnionego twojemu zespołowi z jego profilu, element galerii z jego strony i osobę w **Ustawienia > Osoby**. Zgłoszenia trafiają do osób prowadzących serwer, które przeglądają każde i mogą usunąć treść lub zawiesić przestrzeń roboczą.

Dotknij osoby w **Ustawienia > Osoby**, aby ją **zablokować**. Zablokowane osoby nie mogą zapraszać cię do przestrzeni roboczej, a zgłoszenie kogoś też go blokuje. Blokady zobaczysz i cofniesz w **Ustawienia > Prywatność > Zablokowane osoby**.

## Eksportuj swoje dane

1. Otwórz **Ustawienia**, a w sekcji **Logowanie i bezpieczeństwo** dotknij **Prywatność**.
2. W sekcji **Twoje dane** dotknij **Eksportuj moje dane**.
3. Zapisz lub udostępnij plik ZIP. Aplikacja pokazuje **Eksport gotowy** z jego rozmiarem.

Z CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

Eksport jest tworzony z twoimi własnymi uprawnieniami, więc zawiera dokładnie to, co możesz zobaczyć. Zawiera `account.json`, `workspaces.json` oraz folder na każdą przestrzeń roboczą z plikami JSON dla botów, rozmów, wiadomości, załączników, uruchomień i ich zdarzeń, zatwierdzeń, zapisów w pamięci, umiejętności, rutyn, zgłoszeń, komputerów, punktów przywracania, połączeń, użycia, rekordów rozliczeń, członków i dziennika audytu.

Nigdy nie zawiera wartości sekretów, kluczy modeli, skrótów tokenów, tokenów push urządzeń, wektorów pamięci ani nagrań głosu. Sekrety i klucze pojawiają się tylko z nazwy.

Eksport nie obejmuje tego, co boty zrobiły w [Bibliotece](/guide/library), takich jak strony, obrazy i zachowane pliki. Otwórz lub pobierz je z Biblioteki. Aby zachować jeden czat, wyeksportuj go osobno jako Markdown lub JSON (`GET /v1/conversations/{id}/export`).

## Usuń swoje konto

1. Otwórz **Ustawienia → Prywatność**.
2. W sekcji **Strefa zagrożenia** dotknij **Usuń moje konto**.
3. Wpisz swój e-mail, aby potwierdzić.

Wylogowujemy cię wszędzie naraz, twoje urządzenia przestają dostawać powiadomienia push, a aplikacja pokazuje datę, kiedy twoje dane zostaną wymazane. Z CLI:

```sh
casama account delete --confirm ana@example.com
```

### Co zostaje usunięte

| Co | Kiedy |
| --- | --- |
| Twoje sesje, urządzenia push i udostępnione dane urządzeń | Od razu |
| Odnowienia planów opłacanych w internecie | Od razu (zobacz [Płatne plany](#paid-plans)) |
| Przestrzenie robocze, w których jesteś jedynym właścicielem, wraz z botami, czatami i komputerami (w tym migawkami komputerów) | Po okresie karencji |
| Twoje konto | Po okresie karencji |
| Twoje członkostwo w przestrzeniach roboczych, które mają innego właściciela | Po okresie karencji; przestrzeń robocza i jej dane zostają |

Okres karencji ustawia serwer przez `ACCOUNT_DELETION_GRACE_DAYS` (od 0 do 30 dni, domyślnie 7). Ekran potwierdzenia pokazuje dokładną datę.

::: warning
Przestrzeń robocza, w której jesteś jedynym właścicielem, jest usuwana razem z twoim kontem, nawet jeśli korzystają z niej inne osoby. Nie ma jeszcze ekranu do ustanowienia kogoś innego właścicielem, więc jeśli przestrzeń ma zostać, najpierw poproś o pomoc.
:::

### Płatne plany

- **Plany kupione w internecie są anulowane za ciebie.** Dotyczy to przestrzeni roboczych, które należą tylko do ciebie, i każdego innego planu rozliczanego na twój adres e-mail. Plan się nie odnowi, a bezpłatny okres próbny nie zamieni się w obciążenie. Dokonane już płatności nie są zwracane. Płatność, która nadal się nie udaje lub jest wstrzymana, jest anulowana od razu.
- **Plany kupione w App Store lub Google Play są nadal pobierane, dopóki ich tam nie anulujesz.** Może to zrobić tylko ty. Usunięcie konta mówi ci, które nadal się odnawiają, wraz z linkiem, a e-mail z potwierdzeniem to powtarza: [Subskrypcje App Store](https://apps.apple.com/account/subscriptions) lub [Subskrypcje Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Ta lista obejmuje przestrzenie robocze, które należą tylko do ciebie, więc jeśli plan dla wspólnej przestrzeni roboczej został kupiony z twojego konta, sprawdź też swój sklep.

Dostajesz e-mail z potwierdzeniem usunięcia, z datą, kiedy twoje dane zostaną wymazane.

## Obrazy

Zdjęcia profilowe i obrazy botów są kadrowane na twoim urządzeniu. Serwer usuwa z nich metadane (aparat, miejsce zrobienia zdjęcia) przed zapisaniem i udostępnia je tylko pod adresem, który zmienia się z każdym nowym obrazem i jest podawany wyłącznie osobom, które widzą profil lub bota. Bot zachowuje swoje ostatnie pięć obrazów oraz nieprzycięte kopie dwóch najnowszych (dla **Przytnij ponownie**); są usuwane razem z botem. Zobacz [Daj botowi obraz](/guide/bots#give-your-bot-a-picture).

## Nieaktywne konta

Przestrzeń robocza, z której nikt nie korzystał przez 30 dni, odpoczywa: jej rutyny, obserwacje, zaplanowane synchronizacje i uruchomienia wywołane e-mailem są wstrzymywane, a nic nie jest usuwane. Budzi się, gdy członek otworzy Casama, ktoś napisze do bota w połączonej aplikacji do czatu albo użyty zostanie klucz API przestrzeni roboczej. Rutyny wznawiają się od następnego terminu, bez uruchomień nadrabiających zaległości. Wiadomość na adres bota liczy się jako użycie, gdy pochodzi od dozwolonych nadawców bota, a domena nadawcy to potwierdza, tym samym sprawdzeniem, które decyduje, czy bot odpowie. Wiadomość z adresu twojego własnego konta liczy się jako korzystanie z Casama przez ciebie. Wiadomości od nieznajomych lub niepotwierdzone nigdy się nie liczą; gdy przestrzeń robocza odpoczywa, są przechowywane, ale niczego nie uruchamiają.

Dwa późniejsze kroki usuwają dane. Po 6 miesiącach nieużywania zapisane pliki komputerów przestrzeni roboczej są usuwane (sam komputer zostaje i startuje od nowa). Po 12 miesiącach, w których osoba nie korzystała z Casama (24 miesiące, jeśli kiedykolwiek płaciła), konto jest usuwane zwykłym usunięciem konta, po którym następuje 7-dniowy okres karencji, w którym zalogowanie go anuluje.

Na własnym serwerze wszystko jest domyślnie **Wyłączone**. Właściciel instancji ustawia każdy krok na **Wyłączone**, **Raport** lub **Włączone** w **Admin → Przegląd → Nieaktywne konta**. **Raport** tylko liczy, co by się stało, a karta pokazuje liczby. **Admin → Użytkownicy** pokazuje stan każdego konta i ma przełącznik **Zachowaj**. Krok ustawiony na **Włączone** działa dopiero 14 dni po tym, jak właściciel naciśnie **Wyślij wszystkim e-mail o regule**. Zadanie działa codziennie o 04:05 UTC.

Płatne przestrzenie robocze, aktywne darmowe przyznania planu, niewygasłe kupione kredyty, konta, które mają domenę kupioną przez Casama, administratorzy instancji, konta oznaczone **Zachowaj**, autorzy elementów galerii i przestrzenie robocze z otwartym zgłoszeniem treści nigdy nie są ruszane.

## Przechowywanie historii uruchomień

Każde uruchomienie zachowuje oś czasu zdarzeń: wywołania narzędzi, wyniki i błędy. Właściciele i administratorzy przestrzeni roboczej wybierają, jak długo ją przechowywać.

1. Otwórz **Ustawienia → Prywatność**.
2. W sekcji **Przestrzeń robocza** ustaw **Przechowuj historię uruchomień przez**: 30, 90, 180, 365 lub 730 dni.

Domyślnie jest to 180 dni. Starsze zdarzenia uruchomień są usuwane automatycznie każdego dnia. Przez API możesz ustawić dowolną wartość od 7 do 3650 dni (`run_event_retention_days`).

Wiadomości na [adres e-mail](/guide/bot-email) bota są przechowywane jak treść czatu: zabezpieczane tak samo, usuwane razem z przestrzenią roboczą i nigdy nie używane do analityki. Wiadomości od nieznajomych wygasają po 30 dniach. Zwolnienie adresu usuwa jego wiadomości po 30 dniach, a usunięcie bota, przestrzeni roboczej lub konta usuwa je razem z resztą danych.

## Szyfruj zawartość przestrzeni roboczej

Właściciele przestrzeni roboczej mogą szyfrować zawartość, zanim zostanie zapisana w bazie danych, kluczem należącym do przestrzeni roboczej.

1. Otwórz **Ustawienia → Ustawienia przestrzeni roboczej**.
2. W sekcji **Szyfruj zawartość** dotknij **Włącz** i potwierdź.

Stan pokazuje **Włączanie: szyfrowanie tego, co już zapisano**, gdy istniejąca zawartość jest szyfrowana w tle, a potem **Włączone, kluczem serwera** lub **Włączone, przez AWS KMS**. Wyłączenie odszyfrowuje wszystko w ten sam sposób, a potem usuwa klucz, gdy nic już go nie używa.

Co jest szyfrowane: wiadomości, szczegóły zdarzeń uruchomień, zapisy w pamięci, streszczenia rozmów, zgłoszenia i ich komentarze, strony (z ich wersjami) i tekst wiedzy.

Co się zmienia, gdy jest włączone:

- Wyszukiwanie dokładnych słów nie dopasowuje już tekstu wewnątrz zaszyfrowanej zawartości. Tytuły i nazwy nadal pasują, a wyszukiwanie w pamięci i wiedzy nadal działa po znaczeniu.
- Jeśli przestrzeń robocza zostanie usunięta, jej klucz jest niszczony, a zawartości nie da się odzyskać.
- Nie przechowujesz ani nie kopiujesz żadnego klucza. Casama tworzy klucz przestrzeni roboczej i opakowuje go kluczem serwera.

Aby go rotować, dotknij **Rotuj klucz**. To ponownie opakowuje klucz przestrzeni roboczej obecnym kluczem serwera; zawartość pozostaje czytelna i nic nie jest szyfrowane od nowa.

Jeśli uważasz, że kopia bazy danych wyciekła, rotacja nie wystarczy: ktokolwiek ma kopię i stary klucz serwera, nadal mógłby ją otworzyć. Właściciel może zamiast tego wymienić klucz przestrzeni roboczej przez API (`POST /v1/orgs/{id}/encryption/replace-key`). Nowa zawartość od razu używa nowego klucza, a istniejąca jest do niego przenoszona w tle; przez cały ten czas wszystko pozostaje czytelne. To wymienia też klucze sekcji O tobie członków przestrzeni roboczej. Na własnym serwerze właściciel instancji może wymienić wszystkie klucze na serwerze naraz. W aplikacji nie ma jeszcze do tego przycisku.

::: tip Hostowanie na własnym serwerze
Szyfrowanie wymaga na serwerze `CONTENT_ENCRYPTION_KEY` (32 bajty, base64) albo klucza AWS KMS. `install.sh` generuje klucz dla nowych instalacji i uzupełnia go w starszych przy następnym uruchomieniu. Bez klucza ustawienie pokazuje **Niedostępne: ten serwer nie ma skonfigurowanego klucza szyfrowania**. Zobacz [Konfiguracja](/self-hosting/configuration).
:::

## Logowanie dwuetapowe

Logowanie dwuetapowe prosi o 6-cyfrowy kod z aplikacji uwierzytelniającej przy każdym logowaniu.

1. Otwórz **Ustawienia → Logowanie dwuetapowe**.
2. Dotknij **Skonfiguruj aplikację uwierzytelniającą**.
3. Zeskanuj kod QR aplikacją uwierzytelniającą (taką jak 1Password, Google Authenticator lub Authy) albo wpisz **Klucz konfiguracji**.
4. Wpisz **6-cyfrowy kod** i dotknij **Zweryfikuj**.

Możesz dodać więcej niż jedną aplikację uwierzytelniającą przez **Dodaj kolejną aplikację uwierzytelniającą** oraz zmieniać nazwę i usuwać każdą z nich. Usunięcie jedynej aplikacji uwierzytelniającej wyłącza logowanie dwuetapowe.

Po wpisaniu hasła aplikacja najpierw prosi: **Wpisz swój kod**. CLI też prosi o kod albo bierze go z `casama login --code` lub ze zmiennej środowiskowej `CASAMA_2FA_CODE`.

Przestrzenie robocze mogą wymagać logowania dwuetapowego od właścicieli i administratorów. Zobacz [Przestrzenie robocze i zespoły](/guide/workspaces#require-two-step-sign-in-for-admins).

## Klucze dostępu

Klucz dostępu loguje cię przez Face ID, odcisk palca lub blokadę ekranu, bez hasła i e-maila.

1. Otwórz **Ustawienia**, a w sekcji **Logowanie i bezpieczeństwo** dotknij **Klucze dostępu**.
2. Dotknij **Dodaj klucz dostępu** i postępuj zgodnie z komunikatem urządzenia.

Każdy telefon, komputer lub menedżer haseł przechowuje własny klucz dostępu. Dodaj kolejne przez **Dodaj kolejny klucz dostępu** oraz zmieniaj nazwę i usuwaj każdy z nich.

## Blokada aplikacji

Blokada aplikacji prosi o odblokowanie Casama przy otwarciu i po przerwie, więc osoba trzymająca twój odblokowany telefon lub siedząca przy twoim komputerze nie przeczyta twoich czatów.

1. Otwórz **Ustawienia**, a w sekcji **Logowanie i bezpieczeństwo** dotknij **Blokada aplikacji**.
2. Włącz **Blokuj Casama** i raz przejdź sprawdzenie.

To, co ją odblokowuje, zależy od urządzenia:

| Urządzenie | Odblokowuje |
| --- | --- |
| iPhone i iPad | Face ID, Touch ID lub kod urządzenia |
| Android (9 i nowszy) | Odcisk palca, twarz lub blokada ekranu |
| Mac | Touch ID lub hasło do Maca |
| Windows | Windows Hello |
| Linux, Android 8 i urządzenia bez blokady ekranu | 6-cyfrowy PIN, który wybierasz |
| Web | Jeden z twoich [kluczy dostępu](#passkeys) (Casama proponuje dodanie jednego) |

**Blokuj po** ustawia, jak długo Casama może być nieaktywna, zanim znów zapyta: **Od razu**, 1, 5 lub 15 minut albo 1 godzina. Nieaktywna znaczy w tle lub zminimalizowana, a na komputerze także za innymi aplikacjami albo gdy komputer śpi lub ma zablokowany ekran.

Gdy blokada jest włączona:

- Przełącznik aplikacji pokazuje zwykłą okładkę zamiast twoich czatów. W Androidzie 13 i nowszym robią to także Ostatnie. W Androidzie możesz też włączyć **Blokuj zrzuty ekranu**, co wyklucza Casama ze zrzutów ekranu, nagrań ekranu i udostępniania ekranu.
- Twoje logowanie jest przechowywane w breloku urządzenia zamiast w pliku ustawień aplikacji.
- Linki, udostępnienia i dotknięcia powiadomień nadal otwierają swoją stronę, która pokazuje się po odblokowaniu. Rozmowy nadal dzwonią, a ekran blokady mówi, gdy jedna czeka.
- Notch Maca, pasek menu oraz zasobnik w Windows i systemie Linux niczego nie wysyłają ani nie odpowiadają na prośby. **Zezwól**, **Odmów** i pytanie bota otwierają zamiast tego Casama. **Zatrzymaj** nadal działa.
- Zezwól i Odmów na ekranie blokady telefonu i w powiadomieniach nadal wymagają Face ID, kodu lub blokady ekranu, jak wcześniej.
- [Widżety](./widgets) pokazują tylko liczby, nazwy botów i godziny, a ich przyciski otwierają Casama, chyba że włączysz **Pokazuj szczegóły w widżetach** w Ustawienia → Widżety. Widżet **Tablica** pokazuje tylko nazwę każdej tablicy i jej bota.
- Twój [zegarek](./apple-watch) pokazuje tylko liczby i nazwy botów, a nie to, co boty napisały, dopóki nie włączysz **Pokazuj szczegóły na zegarku** w Ustawienia → Zegarek. Zegarek ma własny klucz, który może odpowiadać na prośby o niskim i średnim ryzyku, a na nic wyższego; usuniesz go w Ustawienia → Zegarek.

Jeśli odblokowanie nie może zadziałać (usunięto kod urządzenia albo pięć razy wpisano zły PIN), dotknij **Wyloguj** na ekranie blokady i zaloguj się ponownie. Wylogowanie z ekranu blokady wyłącza blokadę na tym urządzeniu. Blokada należy do jednego konta na jednym urządzeniu: ktoś inny, kto zaloguje się na tym samym urządzeniu, zaczyna z wyłączoną.

Blokada obejmuje Casama na tym urządzeniu. Nie szyfruje offline'owej kopii twoich czatów w aplikacji i nie zastępuje własnej blokady ekranu urządzenia.

### Potwierdzaj ryzykowne działania

Przy włączonym **Potwierdzaj ryzykowne działania** (domyślnie, z blokadą aplikacji lub bez niej) Casama prosi o ponowne odblokowanie, zanim:

- usuniesz konto lub wyeksportujesz dane,
- utworzysz klucz aplikacji AI, klucz Casama Link lub link do bota,
- otworzysz portal rozliczeń lub zmienisz dodatkowe stanowiska,
- zrotujesz klucz szyfrowania przestrzeni roboczej,
- zezwolisz na prośbę o wysokim ryzyku (odmowa nigdy nie pyta),
- przejmiesz kontrolę nad komputerem.

Tam, gdzie urządzenie nie ma niczego, czym mogłoby zapytać (brak blokady ekranu, PIN-u, klucza dostępu w sieci), te działania przechodzą bez sprawdzenia. Prośba o wysokim ryzyku, na którą zezwolisz z notcha Maca lub zasobnika, otwiera się w Casama, więc sprawdzenie odbywa się tam.

### Ukryj tekst odpowiedzi

**Ukryj tekst odpowiedzi** na tej samej stronie sprawia, że powiadomienia o odpowiedziach mówią, który bot odpowiedział, bez jego słów. To ten sam przełącznik co w **Ustawienia → Powiadomienia** i obowiązuje na wszystkich twoich urządzeniach.

Przestrzenie robocze mogą wymagać blokady aplikacji. Zobacz [Przestrzenie robocze i zespoły](/guide/workspaces#require-the-app-lock).

## Siri i Spotlight

**Dostępne w następnej aktualizacji aplikacji.** Aplikacje w sklepach nie mają jeszcze Siri i Spotlight.

Na telefonie iPhone lub Macu Siri może zapytać bota, uruchomić rutynę i powiedzieć, co na ciebie czeka (zobacz [Czat](/guide/chat#siri)). W iOS 27 i macOS 27 może też wysłać lub zredagować wiadomość do bota, przeszukać Casama i otworzyć czat. To, co Siri odczytuje na głos, opuszcza Casama: Siri i Apple Intelligence obchodzą się z odpowiedzią bota tak jak ze wszystkim, co mówi Siri. Siri najpierw prosi o odblokowanie urządzenia.

- Wiadomość wysłana głosem trafia do bota tak jak każda wpisana przez ciebie.
- Przy włączonej blokadzie aplikacji lub **Ukryj tekst odpowiedzi** Siri mówi, który bot odpowiedział, ale nigdy co powiedział. Przy włączonej blokadzie aplikacji Siri niczego nie wysyła: zamiast tego otwiera Casama za jej ekranem blokady.
- **Ustawienia → Prywatność → Pokazuj w Spotlight i Siri** (domyślnie włączone) pozwala Spotlight i Siri znajdować twoje boty, rutyny i czaty po nazwie na tym urządzeniu. Trafiają tam tylko nazwy botów, rutyn i tytuły czatów, nigdy to, co jest w czacie powiedziane. Gdy blokada aplikacji jest włączona, nic tam nie trafia, więc Siri nie może znaleźć twoich botów, żeby wysłać im wiadomość głosem. Lista jest opróżniana, gdy się wylogujesz, przełączysz przestrzeń roboczą lub wyłączysz ten przełącznik.

## Linki publiczne

Wszystko, co udostępniasz publicznym linkiem, może otworzyć każdy, kto ma ten link, bez logowania. Dotyczy to elementów Biblioteki, stron i linków do czatów tylko do odczytu. Publiczny link do czatu pokazuje czat tak, jak widział go jego założyciel, i wymienia załączniki po nazwie, nie udostępniając ich. Czatu, który zawiera twoje osobiste dane z urządzenia, nie można upublicznić.

W przypadku elementów Biblioteki i czatów ponowne upublicznienie daje nowy link, a stary przestaje działać. Strony publiczne i elementy Biblioteki pozwalają każdemu je zgłosić. Po zgłoszeniach od trzech różnych osób element jest ukrywany, dopóki nie przejrzy go właściciel instancji serwera. Zobacz [Udostępnianie](/guide/sharing) i [Biblioteka](/guide/library).

## Czego modele nigdy nie widzą

- **Sekrety.** Boty odwołują się do sekretów przez symbole zastępcze, takie jak `{{secret:NAME}}`. Casama wstawia prawdziwą wartość tylko wtedy, gdy żądanie trafia do hosta, który sekret dopuszcza, po tym, jak model napisał wywołanie. Ziarna dwuetapowe tworzą wyłącznie kody. Znane wartości sekretów są zastępowane przez `[secret:NAME]`, zanim cokolwiek trafi do modelu, osi czasu uruchomienia lub logów.
- **Klucze modeli i tokeny połączeń.** Zostają w sejfie serwera i są używane przez serwer, a nie przez bota.

O tym, jak Casama traktuje niezaufane treści, przeczytasz w [Autonomia, zatwierdzenia i reguły działania](/guide/autonomy#untrusted-content).

## Śledzenie uruchomień

Każde uruchomienie dostaje identyfikator śladu, pokazywany na osi czasu uruchomienia z opcją **Kopiuj**. Jeśli serwer uruchamia kolektor OpenTelemetry, każde uruchomienie, krok modelu i wywołanie narzędzia staje się spanem z modelem, liczbą tokenów, kosztem, nazwą narzędzia, ryzykiem i wynikiem. Spany nigdy nie niosą promptów, wiadomości, argumentów ani wyników.

Serwer na własnym serwerze może też wysyłać wywołania modeli do Langfuse w celu debugowania. Zawierają one dane wejściowe i wyjściowe modelu, z usuniętymi sekretami i kluczami modeli. Przestrzenie robocze mogą zrezygnować przez ustawienie przestrzeni roboczej `llm_tracing` przez [API](/develop/api).

## Telemetria i analityka użycia

- **Ping użycia:** domyślnie wyłączony. Serwer na własnym serwerze wysyła tylko [odnowienie licencji](/self-hosting/what-goes-home), chyba że jego właściciel ustawi `TELEMETRY=on`. Wtedy raz w tygodniu wysyła też losowy identyfikator instancji, wersję Casama oraz liczbę botów i użytkowników aktywnych w ostatnich 7 dniach. Nic więcej. Konsola administratora pokazuje, czy jest włączony.
- **Analityka produktu:** w Casama Cloud oficjalna aplikacja i serwer zbierają metryki użycia (wyświetlenia ekranów, ukończone kamienie milowe, dzienne zestawienia aktywności) do PostHog, a te same zdarzenia (bez zestawień przestrzeni roboczych) do Google Analytics 4, aby ulepszać aplikację. Google Analytics działa bez identyfikatorów reklamowych, Google Signals i personalizacji reklam. Jeden przełącznik obejmuje oba: możesz zrezygnować w dowolnej chwili w **Ustawienia → Prywatność → Udostępniaj dane o użyciu**. Na serwerach na własnym serwerze analityka produktu jest całkowicie wyłączona, dopóki właściciel serwera wyraźnie nie ustawi `PRODUCT_ANALYTICS=on` i nie poda kluczy PostHog lub Google Analytics (`ANALYTICS_PROVIDERS` wybiera, którego).
- **Kto jest liczony:** osoba jest identyfikowana tylko po identyfikatorze konta, tylko w Casama Cloud i tylko dopóki jej przełącznik jest włączony. Administratorzy przestrzeni roboczej mogą też wyłączyć dane o użyciu dla całej przestrzeni w **Ustawienia → Prywatność → Dane o użyciu dla tej przestrzeni roboczej**. Praca zautomatyzowana (rutyny, obserwacje, aplikacje do czatu) jest liczona dla przestrzeni roboczej, nigdy jako aktywność osoby. Usunięcie konta usuwa też twoją analitykę.
- **Na cudzym serwerze:** oficjalna aplikacja połączona z serwerem na własnym serwerze wysyła raporty o awariach i jeden anonimowy ping dziennie „aplikacja była dziś używana”. Bez ekranów, bez zdarzeń, bez identyfikatora konta.
- **Raporty o błędach:** aplikacja wysyła raporty o awariach do jednej usługi naraz: Sentry, PostHog lub, w oficjalnych aplikacjach na iOS, Androida, Wear OS i macOS, Firebase Crashlytics (Apple Watch i rozszerzenie przeglądarki używają Sentry, a w rozszerzeniu dostępny jest też PostHog). To, która z nich, może się zmienić bez aktualizacji aplikacji; same raporty pozostają takie same, bez identyfikatora twojego konta. Raporty nigdy nie zawierają tekstu wiadomości, promptów, sekretów, osobistych danych z urządzenia, adresów URL stron w przeglądarce ani adresów e-mail. Wyłączenie **Udostępniaj dane o użyciu** (albo **Udostępniaj raporty o awariach** na zegarku lub w rozszerzeniu przeglądarki) zatrzymuje też raporty o awariach i usuwa jeszcze niewysłane raporty Crashlytics. Buildy, które robisz sam, nic nie wysyłają, dopóki nie skonfigurujesz własnych kluczy.
- **Strony Casama:** casama.ai, ta dokumentacja, galeria i strona aplikacji internetowej wysyłają błędy skryptów do Sentry: błąd, adres strony bez zapytania i twoją przeglądarkę. Nic nie ładuje się, dopóki strona się nie zepsuje, nic nie jest zapisywane na twoim urządzeniu i nic nie jest wysyłane, gdy przeglądarka wysyła Do Not Track lub Global Privacy Control.

## Pomiar naszych reklam

Casama reklamuje się na Facebooku i Instagramie Mety. Casama nigdy nie pokazuje reklam wewnątrz Casama. Aby dowiedzieć się, które reklamy działają, serwer Casama Cloud informuje Metę, gdy osoba, która przyszła z takiej reklamy, dołącza do listy oczekujących, zakłada konto, zaczyna korzystać z Casama, zaczyna okres próbny lub płaci. Pełne zasady są w [polityce prywatności](https://casama.ai/privacy#ads).

- **Co dostaje Meta:** nazwę i czas kroku, a przy płatności jej kwotę i walutę. Przy wizycie na stronie także identyfikator kliknięcia reklamy (`fbclid`), adres IP i przeglądarkę. W aplikacjach na iPhone'a, iPada i Androida: anonimowy identyfikator Mety dla aplikacji oraz dane aplikacji i urządzenia; na Androidzie także referrer instalacji z Google Play i, gdy przełącznik jest włączony, identyfikator reklamowy przez SDK Mety; na iPhonie i iPadzie identyfikator reklamowy przez SDK Mety dopiero po zezwoleniu na śledzenie.
- **SDK Mety** w aplikacjach na iPhone'a, iPada i Androida zgłasza tylko instalacje i otwarcia aplikacji.
- **iPhone i iPad pytają najpierw.** Raz, po pierwszych ekranach konfiguracji, aplikacja pokazuje komunikat Apple o śledzeniu. Dopiero po **Zezwól** SDK Mety się uruchamia, a serwer informuje Metę o twoich krokach. Po **Poproś aplikację, aby nie śledziła** (albo bez odpowiedzi) żadnym sposobem nic o tobie nie trafia do Mety. Aplikacja nadal zgłasza swoją instalację do SKAdNetwork Apple, które podaje tylko anonimowe sumy. Odpowiedź zmienisz w aplikacji Ustawienia (Casama → Zezwalaj na śledzenie); w Casama pokazuje ją **Ustawienia → Prywatność → Zezwalaj na śledzenie**.
- **Czego Meta nigdy nie dostaje:** imion, adresów e-mail (z haszem lub bez), czatów, plików, treści botów ani przestrzeni roboczych, danych z urządzeń, danych zdrowotnych ani danych użytkownika Google.
- **Gdy nic nie trafia do Mety:** w EOG, Wielkiej Brytanii i Szwajcarii; z aplikacji na telefon iPhone i iPada bez Zezwól; z aplikacji na Maca, Windows, system Linux i zegarki oraz z rozszerzenia przeglądarki; z serwerów na własnym serwerze i buildów społeczności; gdy przeglądarka wysyła Global Privacy Control lub Do Not Track.
- **Przełącznik:** **Ustawienia → Prywatność → Pomóż mierzyć nasze reklamy**, domyślnie włączony tam, gdzie pozwala na to prawo. Wyłączenie **Udostępniaj dane o użyciu** wyłącza go też, tak samo jak wyłączenie danych o użyciu dla przestrzeni roboczej przez jej administratora.
- **casama.ai** nadal nie ustawia ciasteczek i nie uruchamia skryptów reklamowych ani śledzących: nie ma Meta Pixel. Strona zachowuje w pamięci sesji karty etykiety, z którymi przyszła wizyta (`utm_*`, `fbclid`), i nazwę hosta strony odsyłającej, i przekazuje je, gdy dołączasz do listy oczekujących lub otwierasz aplikację.

## Ograniczenia

- Aplikacja nie ma ekranu do zmiany ról członków, więc ustanowienie kogoś innego właścicielem przed usunięciem konta nie jest jeszcze możliwe w aplikacji.
- Raz zgłoszonego usunięcia nie da się cofnąć z poziomu aplikacji.
- Rezygnacja z `llm_tracing` nie ma przełącznika w aplikacji.

## Zapobieganie nadużyciom planu darmowego

Casama Cloud przechowuje klucze haszujące znormalizowanych adresów e-mail, własnych domen e-mail, identyfikatorów instalacji aplikacji i identyfikatorów kont OAuth, aby zapobiegać powtarzanym darmowym odbiorom i samopolecaniom. Haszowane adresy IP i prefiksy sieci przechowuje do 30 dni. Hasze odbiorów mogą przetrwać usunięcie konta, aby zapobiegać duplikatom. Serwery na własnym serwerze nie wykonują tych sprawdzeń Cloud.

## Pytania o twoje dane

W sprawie prywatności lub próśb dotyczących danych przechowywanych przez Casama Cloud napisz na [privacy@casama.ai](mailto:privacy@casama.ai). Na własnym serwerze pytaj osobę, która go prowadzi.

## Powiązane

- [Przestrzenie robocze i zespoły](/guide/workspaces)
- [Autonomia, zatwierdzenia i reguły działania](/guide/autonomy)
- [Pamięć](/guide/memory)
- [Konfiguracja hostowania na własnym serwerze](/self-hosting/configuration)
- [Eksploatacja](/self-hosting/operations)
