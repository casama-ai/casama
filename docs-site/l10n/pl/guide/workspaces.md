# Przestrzenie robocze i zespoły

Przestrzeń robocza zawiera twoje boty, ich komputery, pamięć, połączenia, sekrety, rozliczenia i osoby, z którymi pracujesz. Używaj osobnych przestrzeni roboczych, żeby rozdzielać sprawy, na przykład pracę i dom, albo jedna na zespół. Nic nie jest współdzielone między przestrzeniami roboczymi.

## Tworzenie przestrzeni roboczych i przełączanie się między nimi

Twoja pierwsza przestrzeń robocza powstaje za ciebie przy pierwszym logowaniu i nosi twoje imię (na przykład „Przestrzeń Ani”). Jeśli później zmienisz imię w **Ustawienia → O tobie**, przestrzeń robocza, która nadal ma nazwę nadaną przez Casama, zmieni nazwę, żeby pasowała. Nazwa wybrana przez ciebie nigdy się nie zmienia.

Przełącznik przestrzeni roboczych jest u góry paska bocznego na dużych ekranach, na pasku nawigacji na średnich i w nagłówku na telefonach. Kropka na nim oznacza, że inna przestrzeń robocza ma oczekujące zatwierdzenia lub nieprzeczytane powiadomienia.

Żeby ją utworzyć:

1. Otwórz przełącznik przestrzeni roboczych.
2. Dotknij **Nowa przestrzeń robocza**.
3. Wpisz **Nazwę przestrzeni roboczej**, wybierz **Ikonę** i **Kolor** i potwierdź.

Zostajesz właścicielem przestrzeni roboczej. Żeby się przełączyć, otwórz przełącznik i wybierz przestrzeń roboczą. Aplikacja zapamiętuje twój wybór na każdym urządzeniu.

W CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Żeby zmienić nazwę przestrzeni roboczej albo jej styl, właściciel lub administrator otwiera **Ustawienia → Ustawienia przestrzeni roboczej**.

## Role

Każdy członek ma jedną rolę: **Właściciel**, **Administrator** lub **Członek**. Każda rola może robić wszystko, co rola poniżej niej.

| Rola | Co może robić |
| --- | --- |
| **Członek** | Tworzyć boty i zarządzać tymi, które utworzyli; korzystać z botów zespołu; odpowiadać na zatwierdzenia botów, z których mogą korzystać; widzieć użycie i plan; zarządzać własnymi godzinami ciszy, dwuetapowym logowaniem i danymi |
| **Administrator** | Zapraszać osoby (linkiem, kodem lub e-mailem) jako członków albo administratorów; zatwierdzać prośby o dołączenie; otwierać przestrzeń roboczą dla osób z domeny ich e-maila; zmieniać nazwę przestrzeni roboczej i jej styl; zarządzać każdym botem zespołu; dodawać reguły działań przestrzeni roboczej; ustawiać czas przechowywania historii uruchomień; wymagać dwuetapowego logowania; zarządzać ustawieniami przestrzeni roboczej, takimi jak rozmowy botów między sobą, rozmowy telefoniczne, miejsce przechowywania sekretów i pamięci, połączenia aplikacji AI i pliki przestrzeni roboczej; kupować plany i kredyty oraz tworzyć klucze Casama Link w Casama Cloud |
| **Właściciel** | Wszystko powyższe oraz włączanie szyfrowania i konfigurowanie płatności |

Na serwerze [hostowanym samodzielnie](/self-hosting/) licencja osobista ma jednego członka. Zaproszenie drugiej osoby i współdzielenie przestrzeni roboczej wymagają [licencji biznesowej](/self-hosting/licenses).

Przestrzeń robocza ma zawsze co najmniej jednego właściciela. Tylko właściciel może uczynić kogoś innego właścicielem, a na razie nie ma na to ekranu (zobacz [Limity](#limits)). Prywatne boty są widoczne tylko dla osoby, która je utworzyła, i osób, którym je udostępniła. Zobacz [Udostępnianie](/guide/sharing).

## Zapraszanie osób

Właściciele i administratorzy zapraszają osoby w **Ustawienia → Osoby**. Przełącznik przestrzeni roboczych ma skrót, **Zaproś osoby**. Członkowie też mogą otworzyć **Osoby**, żeby zobaczyć, kto jest w przestrzeni roboczej.

### Link z zaproszeniem

Każda przestrzeń robocza ma jeden stały link z zaproszeniem. Każdy, kto go otworzy, może dołączyć jako członek.

1. Otwórz **Ustawienia → Osoby**.
2. W sekcji **Link z zaproszeniem** dotknij **Kopiuj link** lub **Udostępnij**. Żeby zaprosić kogoś, kto jest w pokoju, albo przejść z komputera na telefon, dotknij **Kod QR** i niech ta osoba go zeskanuje.

Link się nie zmienia, więc możesz skopiować go ponownie, kiedy potrzebujesz. Żeby przestał działać, dotknij **Zresetuj link**. Stary link przestaje działać od razu, a ty dostajesz nowy; osoby, które już są w środku, zostają.

Włącz **Pytaj mnie, zanim ktoś dołączy**, żeby można było bezpiecznie wstawić link w półpublicznym miejscu. Osoby, które go użyją, proszą wtedy o dołączenie, a ich prośba czeka w **Oczekujący na dołączenie**, gdzie właściciel lub administrator dotyka **Zatwierdź** albo **Odrzuć**. Administratorzy dostają powiadomienie o każdej prośbie.

### Kod zaproszenia

Do podania w rozmowie albo wpisania na innym urządzeniu dotknij **Uzyskaj kod**. Dostaniesz krótki kod, na przykład `7F3Q-9XWD`. Działa przez 48 godzin i nie jest wybredny co do sposobu wpisania: małe litery, spacje, a nawet litera O zamiast zera są w porządku. W kodach nie ma liter, które wyglądają podobnie.

### E-mailem

1. W sekcji **Zaproś przez e-mail** wklej jeden lub więcej adresów, oddzielonych przecinkami lub nowymi wierszami.
2. Włącz **Zaproś jako administratorów**, jeśli mają być administratorami.
3. Dotknij **Wyślij zaproszenie** (albo **Wyślij 3 zaproszenia**).

Co dalej, zależy od tego, czy serwer może wysyłać e-maile:

- **Przy skonfigurowanym e-mailu** każda osoba dostaje wiadomość z linkiem. Działa przez 7 dni i tylko dla adresu, na który został wysłany.
- **Bez e-maila** aplikacja wymienia każdą osobę z jej linkiem. Skopiuj go i wyślij jej samodzielnie.

Zaproszenia, które nie zostały jeszcze przyjęte, są na liście **Jeszcze nieprzyjęte zaproszenia**. Otwórz menu obok jednego, żeby wybrać **Wyślij ponownie** (nowy link, ważny kolejne 7 dni) albo **Anuluj zaproszenie**.

W CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Dołącz według domeny e-mail

Jeśli logujesz się zweryfikowanym służbowym e-mailem, włącz **Każdy z zweryfikowanym adresem @example.com może dołączyć** w sekcji **Dołącz według domeny e-mail**. Osoby ze zweryfikowanym adresem w tej domenie widzą wtedy przestrzeń roboczą bez zaproszenia: nowym osobom jest ona oferowana, zanim powstanie ich pierwsza przestrzeń robocza, a wszyscy inni znajdą ją w **Przestrzenie robocze, do których możesz dołączyć** w przełączniku przestrzeni roboczych. Administratorzy dostają powiadomienie, gdy ktoś dołączy w ten sposób.

Przestrzeń roboczą można otworzyć tylko dla własnej domeny, nigdy dla domen publicznych, takich jak gmail.com czy outlook.com.

### Własne linki

W sekcji **Własne linki** utwórz link z własną **Rolą** (**Członek** lub **Administrator**), **Wygasa** (1, 7 lub 30 dni albo **Nigdy**) i **Użycia** (1, 5, 25 lub **Bez limitu**). Skopiuj go lub udostępnij od razu: ze względów bezpieczeństwa własny link nie jest pokazywany ponownie. Lista pokazuje każdy link i kod z rolą, liczbą użyć i informacją, czy jest **Unieważniony**; dotknij **Unieważnij**, żeby zatrzymać jeden.

### Dołączanie

Otwórz link. Casama najpierw pokazuje przestrzeń roboczą: jej nazwę, kto cię zaprosił, ilu ma członków i jaką rolę dostaniesz. Dotknij **Dołącz** (albo **Poproś o dołączenie**, gdy administrator zatwierdza nowe osoby). Po dołączeniu trafiasz na stronę powitalną z botami przestrzeni roboczej.

- **Brak logowania:** dotknij **Zaloguj się, aby dołączyć**. Casama zapamiętuje zaproszenie i pokazuje je ponownie po zalogowaniu, nawet jeśli aplikacja została zrestartowana.
- **Masz kod albo link w wiadomości:** otwórz przełącznik przestrzeni roboczych, dotknij **Dołącz za pomocą linku lub kodu** i wklej lub wpisz go. Na telefonach możesz też zeskanować kod QR. Na Androidzie i komputerze skopiowany link wstawia się sam.
- **Link jest do innego serwera:** aplikacja proponuje przełączenie się na niego.

Osoba, która utworzyła zaproszenie, dostaje powiadomienie, gdy dołączysz.

**Otwieranie linków w aplikacji.** Gdy aplikacja jest zainstalowana, link z zaproszeniem otwiera ją bezpośrednio, gdy serwer opublikuje pliki linków aplikacji (zobacz [Konfiguracja](/self-hosting/configuration)). W przeciwnym razie link otwiera w przeglądarce stronę z przyciskiem **Otwórz w Casama**. Na serwerze hostowanym samodzielnie bez aplikacji internetowej ta strona pochodzi z API.

## Wymagaj logowania dwuetapowego dla administratorów

Właściciele i administratorzy mogą wymagać logowania dwuetapowego od wszystkich z uprawnieniami administratora w przestrzeni roboczej.

1. Najpierw skonfiguruj logowanie dwuetapowe dla siebie. Zobacz [Prywatność i bezpieczeństwo](/guide/privacy#two-step-sign-in).
2. Otwórz **Ustawienia → Logowanie dwuetapowe**.
3. W sekcji **Przestrzeń robocza** włącz **Wymagaj logowania dwuetapowego dla właścicieli i administratorów**.

Włączysz je tylko z sesji zalogowanej za pomocą twojego kodu, więc nie ma ryzyka, że się zablokujesz. Po włączeniu:

- Właściciele i administratorzy, którzy nie zalogowali się kodem, zachowują tylko dostęp członka. Ustawienia mówią im, żeby skonfigurowali logowanie dwuetapowe albo zalogowali się ponownie kodem.
- Członków to nie dotyczy.

## Wymagaj blokady aplikacji

Właściciele i administratorzy mogą wymagać [blokady aplikacji](/guide/privacy#app-lock) na każdym urządzeniu, które otwiera Casama z tą przestrzenią roboczą.

1. Najpierw włącz blokadę aplikacji na własnym urządzeniu.
2. Otwórz **Ustawienia → Blokada aplikacji**.
3. W sekcji **Przestrzeń robocza** włącz **Wymagaj blokady aplikacji**.

Po włączeniu członek, którego urządzenie nie ma blokady, widzi **Włącz blokadę aplikacji** przed wszystkim innym i nie może jej wyłączyć, dopóki jest w przestrzeni roboczej. Członkowie w przeglądarce potrzebują klucza dostępu, więc serwera bez kluczy dostępu nie da się używać z przeglądarki, gdy wymóg jest włączony.

Wymóg sprawdza aplikacja. Chroni własne urządzenia członka; nie powstrzyma kogoś, kto używa API albo starszej aplikacji.

## Firmowe logowanie jednokrotne (SAML)

Logowanie jednokrotne SAML to funkcja biznesowa. Wymaga licencji, która je obejmuje (rocznej licencji biznesowej; na własnym serwerze klucz trafia do `CASAMA_LICENSE_KEY` lub do aplikacji) oraz, przy hostowaniu samodzielnym, `SUPABASE_SERVICE_ROLE_KEY` z włączonym SAML w usłudze uwierzytelniania. Bez ważnego klucza punkty końcowe dla firm odpowiadają `402 license_required`; reszta Casama działa jak zwykle.

Właściciele i administratorzy konfigurują je przez API:

1. Pobierz rekord weryfikacyjny dla każdej domeny e-mail: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Dodaj zwrócony rekord TXT (`casama-verification=...`) do DNS tej domeny.
3. Zarejestruj swojego dostawcę tożsamości z adresem URL jego metadanych (lub XML) i twoimi domenami:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Osoby logują się, dotykając **Kontynuuj z SSO** na ekranie logowania i wpisując służbowy e-mail. Casama przekierowuje je do twojego dostawcy tożsamości.

`GET /v1/orgs/{id}/sso` pokazuje konfigurację, a `DELETE` ją usuwa. Domena może należeć do SSO tylko jednej przestrzeni roboczej.

Z tą samą licencją właściciele i administratorzy mogą też pobrać dziennik audytu przestrzeni roboczej jako CSV lub JSON (`GET /v1/orgs/{id}/audit-log/export`, z opcjonalnymi `from`, `to` i `format=json`; domyślnie ostatnie 90 dni).

## Konsola administratora

Na serwerze hostowanym samodzielnie właściciel instancji ma konsolę administratora dla całego serwera. Właścicielem instancji jest każdy wymieniony w `INSTANCE_ADMIN_EMAILS` albo pierwsza osoba, która się zarejestruje, gdy zmienna nie jest ustawiona.

Otwórz **Ustawienia → Konsola administratora**. Konsola blokuje się sama po krótkim czasie bezczynności (widać go na liczniku) i odblokowuje się jedną metodą naraz — blokadą ekranu urządzenia (w tym Face ID, odciskiem palca albo Touch ID / hasłem do Maca w podpisanych wersjach na Maca), kluczem dostępu, PIN-em, hasłem lub kodem z e-maila.

Sekcje są pogrupowane w **Pieniądze**, **Osoby** i **System** (lista boczna z plakietkami uwagi na szerokich ekranach albo ekran przeglądu na telefonach; naciśnij **Cmd+K** / **Ctrl+K**, żeby przejść prosto do sekcji):

| Grupa | Sekcje i co możesz zrobić |
| --- | --- |
| **Przegląd** | Sumy, takie jak boty, **Działające komputery** i **Własne komputery online**; rzeczy wymagające uwagi; kontrolki nieaktywnych kont; pojemność serwera; wersja Casama i informacje o aktualizacjach |
| **Wzrost** | Rejestracje i aktywne osoby według dni, uruchomienia botów według rodzaju z błędami, pierwsze kroki nowych osób (utworzenie bota, wysłanie wiadomości, uzyskanie użytecznego wyniku, powrót), tygodniowe grupy powracających, płacący subskrybenci i miesięczny przychód w cenach katalogowych, dlaczego uruchomienia się nie udały oraz szybkość odpowiedzi, z ostatnich 7, 30 lub 90 dni. Konta oznaczone **Licz jako zespół** w **Użytkownicy** (oraz właściciele serwera) są pomijane |
| **Pieniądze** | **Cennik** (nazwy planów, ceny, limity, produkty w sklepach, pakiety kredytów i domyślne ustawienia ekranu zakupu), **Koszty** (wydatki według usługi, klucza, aplikacji, modelu i przestrzeni roboczej z eksportem CSV), **Dostawcy** (salda dostawców, limity i daty odnowień), **Odnowienia** ([zapisane odnowienia](/guide/saved-resets)), **Bezpłatne plany** (gratisy i kody podarunkowe) oraz **Domeny** (zamówienia i odnowienia domen) |
| **Osoby** | **Użytkownicy** (konta, przestrzenie robocze, ostatnie logowanie, stan nieaktywności, **Zachowaj** i **Licz jako zespół**), **Przestrzenie robocze** (członkowie, boty, **Edytuj limity**, **Zawieś** / **Odwieś**), **Lista oczekujących** (kolejka i zaproszenia), **Wsparcie** (otwarte zgłoszenia), **Raporty** (skargi na treści) i **Nadużycia** (podejrzana aktywność) |
| **System** | **Usługi** (stan usług opcjonalnych, **Ustawienia aplikacji** dla minimalnych wersji, konserwacji, ogłoszeń, flag funkcji i linków, **Teksty e-maili** dla treści powitań i podsumowań oraz limity rozmów) |

Informacje o aktualizacjach pojawiają się tylko wtedy, gdy serwer ma ustawione `UPDATE_CHECK_URL`; w przeciwnym razie serwer nigdy nie sprawdza aktualizacji.

### Bot administratora

Właściciel instancji może pozwolić jednemu ze swoich botów pomagać w prowadzeniu serwera z czatu: sprawdzać konta i listę oczekujących, wpuszczać osoby, banować i odbanowywać konta, zawieszać i odwieszać przestrzenie robocze, zarządzać [zapisanymi odnowieniami](./saved-resets.md) i przyznawać bezpłatne plany. Bot tylko proponuje; **każda zmiana czeka na zatwierdzenie właściciela w aplikacji**, niezależnie od autonomii bota, Pełnego dostępu czy reguł działań.

Działa tylko wtedy, gdy spełnione są wszystkie te warunki:

- ustawiono `INSTANCE_ADMIN_EMAILS` (zapasowa reguła „pierwsza osoba, która się zarejestruje” się nie liczy), a e-mail właściciela jest potwierdzony;
- właściciel włączył to dla tego bota (`PUT /v1/admin/admin-bot` z `{"enabled": true, "bot_id": "..."}` albo `scripts/admin-bot.sh on BOT_ID`);
- wszyscy w przestrzeni roboczej bota są właścicielami instancji;
- to prywatny czat właściciela z botem w aplikacji Casama: nie rutyna, wiadomość od bota, czat grupowy, rozmowa ani aplikacja do czatu, taka jak Telegram czy Slack.

Na zatwierdzenia administratora nie można odpowiadać z zegarka, widżetu, powiadomienia, aplikacji do czatu ani klienta MCP i nie można ich ustawić na „zawsze zezwalaj”. Każda akcja sprawdza zatwierdzenie ponownie przy uruchomieniu, dla najwyżej 25 osób na akcję i 60 akcji na godzinę. Każda akcja trafia do dziennika audytu jako `admin_bot.<action>`.

Ban blokuje logowanie, kończy sesje tej osoby i zawiesza przestrzenie robocze, których jest jedynym właścicielem. Przestrzenie robocze, które współdzieli, działają dalej dla pozostałych. Odbanowanie zdejmuje bana i te zawieszenia.

W sprawie zapisanych odnowień bot może, bez pytania, pokazać, czy są włączone, i każdą kampanię z jej licznikami, odnowienia i historię jednej przestrzeni roboczej, dziennik oraz podgląd tego, do kogo trafiłaby wypłata i ile mogłaby kosztować. Każda zmiana najpierw pokazuje kartę zatwierdzenia: włączenie lub wyłączenie zapisanych odnowień i ich limitów, utworzenie kampanii (zawsze z łącznym budżetem), edycja, zaplanowanie, wstrzymanie, wznowienie, anulowanie lub usunięcie jednej, przyznanie jednej przestrzeni roboczej odnowienia oraz odebranie odnowienia lub cofnięcie go. Obowiązują te same zasady co w Admin → Odnowienia, a dziennik zapisanych odnowień wymienia właściciela, który zatwierdził.

W sprawie bezpłatnych planów (Casama Cloud) bot może, bez pytania, wyświetlić przełącznik, działające bezpłatne plany i kody podarunkowe. Przyznanie planu, jego wydłużenie, zakończenie, utworzenie kodu podarunkowego oraz wyłączenie lub ponowne włączenie go pokazują najpierw kartę zatwierdzenia. Nowy kod podarunkowy pojawia się raz, w wyniku w prywatnym czacie właściciela.

## Ograniczanie rejestracji

Na serwerze hostowanym samodzielnie możesz zamknąć rejestrację albo dopuścić tylko wybrane osoby:

- `DISABLE_SIGNUP=true` sprawia, że serwer działa tylko na zaproszenia, gdy powstaną pierwsze konta.
- `SIGNUP_ALLOWED_EMAILS` dopuszcza tylko wymienione e-maile lub domeny (na przykład `ana@example.com,@example.com`). Dotyczy każdej metody logowania, także Google. Wymaga skonfigurowanego hooka rejestracji; bez niego rejestracje są odrzucane, a nie otwarte dla wszystkich.

Zobacz [Konfiguracja](/self-hosting/configuration).

## Limity

- **Osoby** wymienia członków, ale zmiana czyjejś roli, usunięcie członka czy opuszczenie przestrzeni roboczej nie są jeszcze dostępne w aplikacji ani w CLI.
- Dołączanie według domeny e-mail wymaga zweryfikowanego adresu e-mail i przyjmuje tylko członków.
- Błędne zaproszenia są ograniczone do 10 prób w 10 minut na osobę (albo na adres, gdy nikt nie jest zalogowany).
- W Casama Cloud stanowiska w planie ograniczają, ile osób może mieć przestrzeń robocza. Plan Darmowy i Plus mają jedno stanowisko, właściciela; Pro i Max mogą kupić więcej. Zobacz [Użycie, budżety i plany](/guide/usage#plans).
- W Casama Cloud jedna osoba może być właścicielem do pięciu przestrzeni roboczych.
- Logowanie przez SSO nie dodaje nikogo do przestrzeni roboczej. Zapraszaj osoby jak zwykle.
- Konfiguracja SSO i eksport dziennika audytu nie mają ekranów w aplikacji; użyj API.

## Powiązane

- [Prywatność i bezpieczeństwo](/guide/privacy)
- [Udostępnianie](/guide/sharing)
- [Użycie, budżety i plany](/guide/usage)
- [Konfiguracja własnego serwera](/self-hosting/configuration)
- [API](/develop/api)
