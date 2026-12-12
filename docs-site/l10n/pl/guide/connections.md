# Aplikacje i połączenia

Połączenia dają twoim botom narzędzia wykraczające poza ich własny komputer: aplikacje twojego zespołu, dowolny serwer MCP lub źródło OpenAPI, logowania z menedżera haseł i klucze, których używają dla ciebie. Każde połączenie jest przechowywane w formie zaszyfrowanej, a każdy bot dostaje tylko te połączenia, które mu dasz.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Połącz aplikację

Casama ma katalog aplikacji, które prowadzą własne hostowane serwery MCP, więc łączysz je bezpośrednio, bez pośrednika. Aplikacje dla przestrzeni roboczej łączą właściciele i administratorzy.

1. Otwórz **Ustawienia** → **Integracje**. Ekran nazywa się **Aplikacje**. Na telefonie otwiera go też okrągły przycisk obok kart.
2. Wybierz kartę **Przeglądaj**, a potem szukaj lub filtruj według kategorii.
3. Stuknij aplikację. Arkusz połączenia pokazuje, co boty mogą z nią robić.
4. Połącz ją w jeden z tych sposobów, zależnie od aplikacji:
   - **Kontynuuj z** aplikacją: logowanie jednym kliknięciem. Otwiera się strona logowania dostawcy: na iPhone i Androidzie w systemowym arkuszu logowania, który zamyka się sam, gdy skończysz; na komputerach i w sieci w przeglądarce. Zatwierdź tam dostęp, a arkusz zaktualizuje się sam.
   - **Klucz API**: wykonaj kroki z arkusza, który linkuje do strony kluczy dostawcy. Casama testuje klucz przy zapisie.
   - Bez logowania: niektóre aplikacje działają od razu po dodaniu.
5. W sekcji **Które boty mogą z tego korzystać?** wybierz boty, a potem stuknij **Gotowe**.

Połączenie pokazuje się teraz na karcie **Połączone**. Możesz też dać połączenie botowi później, w jego ustawieniach: **Profil bota** → **Integracje tego bota**. Jego narzędzia pojawiają się przy następnym uruchomieniu bota.

### Połącz z czatu

Nie musisz iść do Ustawień. Poproś bota na dowolnym czacie („połącz moje Google”, „możesz przeczytać moją skrzynkę odbiorczą?”), a jeśli aplikacja nie jest jeszcze połączona, bot pokazuje kartę z przyciskiem **Połącz** dla każdej potrzebnej aplikacji, do czterech, i **Więcej aplikacji**, które otwiera pełny katalog. Stuknij przycisk, żeby zalogować się jak wyżej. Boty nigdy nie logują się za ciebie, a żaden administrator nie musi najpierw włączać aplikacji.

- Poproś o „Google”, a bot zwykle zaproponuje Kalendarz Google i Gmail.
- Aplikacje, które przestrzeń robocza już ma, nie dostają przycisku. Bot po prostu ich używa albo dodaje je sobie.
- Karta może też proponować aplikacje z galerii.

### Aplikacje spoza katalogu

Bot może też zaproponować aplikację, której Casama nie ma wbudowanej, jeśli ta aplikacja ma serwer MCP. Szuka serwera w publicznym rejestrze MCP albo używa adresu, który mu podasz, i pokazuje tę samą kartę z przyciskiem **Połącz**.

1. Stuknij **Połącz**. Arkusz pokazuje adres serwera i mówi, że Casama go nie sprawdziła.
2. Zaloguj się, wklej klucz albo po prostu połącz. Casama pyta serwer, czego potrzebuje, więc nie musisz tego wiedzieć. Serwer, który loguje przez przeglądarkę, przyjmuje też klucz: stuknij **Użyj klucza zamiast tego**.
3. Wyłącz narzędzia, których ten bot nie ma używać, a potem stuknij **Gotowe**.

Połączenie należy do przestrzeni roboczej i pokazuje się w **Ustawienia** → **Integracje** jako **Dodane na czacie przez** tego bota. Na początku dostaje je tylko ten bot.

- Łącz tylko serwer, któremu ufasz. Każdy może go uruchomić i wpisać do publicznego rejestru.
- Jego narzędzia zawsze liczą się jako co najmniej średnie ryzyko, bez względu na to, co serwer o nich mówi, więc obowiązują twoje ustawienia zatwierdzeń.
- Gdy adres zawiera własny klucz, bot pomija adres na karcie, a ty wpisujesz go w arkuszu. Jest przechowywany w formie zaszyfrowanej i nigdy nie pojawia się na czacie.
- Serwer działający na twoim własnym komputerze otwiera formularz dodawania na tym komputerze, już wypełniony. Zobacz [Twój własny komputer](/guide/companion).
- Serwer mogą połączyć tylko właściciele i administratorzy, tak jak aplikacje.

### Wspomnij aplikację przez `@`

Wpisz `@` na dowolnym czacie, żeby skierować bota prosto do połączonej aplikacji — na przykład *„Sprawdź w `@Gmail` faktury od `@Stripe`.”* Casama wczytuje narzędzia tej aplikacji w pierwszej turze, żeby bot nie tracił kroku na ich szukanie.

- **Czaty bezpośrednie:** samo `@` zawsze otwiera listę. Pokazuje aplikacje dołączone do tego bota (w tym pojedyncze aplikacje połączone przez Composio lub Pipedream), a potem popularne aplikacje, które możesz połączyć, więc bot bez aplikacji też ma co wybrać. Właściciele i administratorzy przestrzeni roboczej widzą też **Dodaj do tego bota** dla aplikacji już połączonych gdzie indziej w przestrzeni roboczej, a po dwóch wpisanych literach **Połącz** oferuje aplikacje z katalogu, których jeszcze nie połączono.
- **Zacznij czat grupowy z czatu bezpośredniego:** ta sama lista pokazuje twoje inne boty w sekcji **Rozpocznij czat grupowy**. Wybierz jednego, a Casama otworzy czat grupowy obu botów (istniejący, jeśli już go masz), z przeniesionym szkicem i nazwą bota w nim. Zobacz [Czaty grupowe](/guide/group-chats).
- **Czaty grupowe:** to samo menu `@` wymienia najpierw **Boty**, potem **Aplikacje** botów w grupie. Jeśli bot i aplikacja mają tę samą nazwę, oba wiersze są oznaczone plakietką **Bot** lub **Aplikacja**, żeby można było wybrać właściwy.
- **W polu pisania:** wzmianka, która się liczy (bot w grupie albo aplikacja, którą ma bot), pojawia się pogrubiona i podświetlona w trakcie pisania. `@word`, które niczemu nie odpowiada, pozostaje zwykłym tekstem.
- **Aplikacje do czatu:** wpisanie `@Gmail` lub `@Linear` w Telegram, Slack, Teams albo iMessage też działa, gdy nazwa pasuje do jednej z połączonych aplikacji bota.
- W jednej wiadomości można wspomnieć do trzech aplikacji. Stuknij dowolną pigułkę `@App` w wysłanej wiadomości, żeby otworzyć stronę jej połączenia.

### Dwa konta jednej aplikacji

Żeby połączyć drugie konto tej samej aplikacji, na przykład służbowe i prywatne Gmail, stuknij aplikację ponownie na karcie **Przeglądaj** i połącz drugie konto. Drugie połączenie nosi nazwę pierwszego z numerem, na przykład `gmail_2`, i ma własne narzędzia (`mcp.gmail_2.…`), więc możesz dać każde konto innym botom.

Działa to dla aplikacji połączonych własnym logowaniem lub kluczem API. Aplikacje połączone przez **Zaloguj się przez Composio** dzielą jedno połączenie Composio na przestrzeń roboczą, więc mają po jednym koncie.

### Katalog

Kafelek każdej aplikacji pokazuje, jak się łączy: **Jedno kliknięcie**, **Klucz API**, **Bez logowania** lub **Wymaga konfiguracji**.

Rząd **Popularne** otwierają codzienne aplikacje: Gmail, Kalendarz Google, Dysk Google, Dokumenty Google, Arkusze Google, Notion, Slack i Zapier (aplikacje Google tylko tam, gdzie ten serwer może połączyć Google). Potem kategorie, w tej kolejności:

| Kategoria        | Aplikacje                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Kalendarz Google, Dysk, Dokumenty, Arkusze, Prezentacje, Kontakty                          |
| Produktywność    | Notion, Slack, Asana, monday.com, Box, Jira i Confluence, Zoho, Zoho Mail, Zoho MCP    |
| Dane i wyszukiwanie   | Exa, Airtable, TrustMRR                                                                |
| Automatyzacja      | Zapier, Composio, Pipedream                                                            |
| Projektowanie          | Figma, Webflow                                                                         |
| Sprzedaż i wsparcie | HubSpot, Intercom, Zoho CRM i Zoho Desk                                                 |
| Płatności        | Stripe, RevenueCat, Superwall, Adapty i Zoho Books                                      |
| Dla programistów       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog i Hugging Face |

Cloudflare Docs działa bez logowania. Hugging Face, Context7, Exa i TrustMRR działają bez logowania i przyjmują też opcjonalny klucz API.

### Zoho

**Zoho** łączy Zoho Mail, CRM, Desk i Books jednym logowaniem: logujesz się do Zoho, zatwierdzasz, a Casama sprawdza, które z tych czterech ma twoje konto. Boty dostają narzędzia tylko do nich: szukanie, czytanie, wysyłanie i archiwizowanie poczty; wyszukiwanie, tworzenie i aktualizowanie rekordów CRM oraz notatek; wyświetlanie, aktualizowanie i odpowiadanie na zgłoszenia Desk; wyświetlanie faktur, rachunków i klientów w Books, tworzenie klientów i szkiców faktur oraz wysyłanie faktur. Wysyłanie e-maili, odpowiadanie klientowi i wysyłanie faktury zawsze najpierw pytają ciebie. Jeśli twoje konto nie ma niektórych aplikacji, Zoho prosi o zaznaczenie „I understand I cannot grant all permissions”, zanim zatwierdzisz; to normalne. Działa każde centrum danych Zoho (USA, UE, Indie, Australia, Japonia, Wielka Brytania, Kanada, Arabia Saudyjska, ZEA, Singapur); Chin jeszcze nie. Obowiązują własne dzienne limity API Zoho (Zoho Books: 1000 wywołań dziennie w planie darmowym). Żeby odciąć dostęp, usuń połączenie w Casama albo cofnij Casama w **Connected Apps** na swoim koncie Zoho.

Na serwerze bez własnego klienta Zoho te same cztery aplikacje pokazują się jako **Zoho Mail, Zoho CRM, Zoho Desk i Zoho Books**, po jednej, przez logowanie Composio (na serwerach, których administrator dodał klucz Composio).

Żeby dać serwerowi hostowanemu samodzielnie aplikację Zoho z jednym logowaniem, utwórz klienta **Server-based Applications** w [api-console.zoho.com](https://api-console.zoho.com) z `<your API address>/oauth/callback` jako adresem przekierowania. W **Settings** włącz *Use the same OAuth credentials for all data centers* i każde centrum danych. Potem ustaw `ZOHO_OAUTH_CLIENT_ID` i `ZOHO_OAUTH_CLIENT_SECRET`.

Dla każdej innej aplikacji Zoho albo na serwerze bez Composio **Zoho MCP** łączy się przez twój własny serwer Zoho MCP, który jest darmowy z kontem Zoho. Otwórz [mcp.zoho.com](https://mcp.zoho.com), utwórz serwer i dodaj narzędzia, których bot może używać z Zoho Mail, CRM, Desk, Projects, Books i innych aplikacji Zoho. Potem skopiuj adres URL MCP ze strony **Connect** serwera i wklej go w Casama. Adres zawiera twój klucz, więc Casama trzyma go jako sekret i nigdy więcej go nie pokazuje. Przy pierwszym użyciu narzędzia Zoho przez bota Zoho może odpowiedzieć linkiem do zalogowania się do tej aplikacji. Żeby zmienić, jakie narzędzia ma bot, edytuj serwer na mcp.zoho.com; żeby odciąć dostęp, wygeneruj tam nowy klucz.

Więcej aplikacji pochodzi z [otwartej galerii](https://gallery.casama.ai/#app), takich jak Canva i DeepWiki. Są na tej samej liście, z tymi samymi kafelkami, a nowe pojawiają się bez aktualizacji aplikacji.

### Dodaj aplikację do katalogu

Każdy może zaproponować hostowany serwer MCP dostawcy do katalogu dla wszystkich:

1. Zrób fork [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Dodaj folder w `apps/` z `item.json`, `app.json` i, jeśli chcesz, jednokolorowym `logo.svg` dostawcy. README galerii wymienia każde pole.
3. Uruchom `node check.mjs`, a potem otwórz pull request.

Casama sprawdza serwer z własną dokumentacją dostawcy, zanim go scali. Po scaleniu aplikacja pojawia się w Połączeniach dla wszystkich w ciągu około 15 minut. Akceptowane są tylko serwery prowadzone przez samego dostawcę; dla każdego innego użyj [własnego serwera](#add-a-custom-server).

### Gdy aplikacja mówi „Wymaga konfiguracji”

Niektórzy dostawcy nie pozwalają aplikacjom same się rejestrować do logowania jednym kliknięciem. W takim przypadku osoba prowadząca twój serwer Casama raz rejestruje klienta OAuth u dostawcy. Arkusz połączenia o tym mówi i pokazuje adres przekierowania do zarejestrowania, czyli `<your API address>/oauth/callback`.

| Aplikacja                                          | Czego potrzebuje serwer                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Kalendarz, Dysk, Dokumenty, Arkusze, Prezentacje, Kontakty | `GOOGLE_OAUTH_CLIENT_ID` i `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box i Figma    | Wpis w `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk, Books w jednym)         | `ZOHO_OAUTH_CLIENT_ID` i `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Dopóki to nie zostanie zrobione, są dwie inne drogi:

- **Serwer ma klucz Composio** (`COMPOSIO_API_KEY`, jak w Casama Cloud): te aplikacje pokazują **Zaloguj się przez Composio**. Jedno kliknięcie i logujesz się do samej aplikacji; Composio obsługuje połączenie na koncie serwera, a bot dostaje narzędzia aplikacji.
- **Brak klucza Composio:** arkusz połączenia oferuje **Composio**, **Pipedream** lub **Zapier** jednym kliknięciem (zaloguj się tam własnym kontem), a potem poproś bota, żeby użył aplikacji przez nie.

Dostawcy odsyłają ludzi tylko na adresy `https` lub `localhost`. Serwer pod prywatnym adresem sieciowym przez `http` (lokalne programowanie) używa `http://localhost:<port>/oauth/callback`, więc dokończ logowanie w przeglądarce na tej maszynie. Ustaw `OAUTH_REDIRECT_URL`, żeby użyć innego adresu.

`MCP_OAUTH_CLIENTS` to JSON z kluczem według identyfikatora aplikacji:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub przyjmuje też szczegółowy osobisty token dostępu, więc działa bez tej konfiguracji. Zobacz [Konfiguracja](/self-hosting/configuration), gdzie trafiają ustawienia serwera.

## Zarządzanie połączeniem

Stuknij połączenie na karcie **Połączone**, żeby otworzyć jego stronę. Stamtąd możesz:

- Zobaczyć jego stan (**Gotowe** lub **Wymaga uwagi**) i **Testuj połączenie**, co odświeża też listę jego narzędzi.
- **Połącz ponownie**, gdy logowanie wygasło lub zostało cofnięte.
- Zmienić **Boty z dostępem**.
- Ustawić poziom zatwierdzania każdego narzędzia w sekcji **Narzędzia**:

| Poziom             | Co się dzieje                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Tylko odczyt**     | Działa samo.                                                                    |
| **Wprowadza zmiany** | Przy domyślnej autonomii działa samo, ale pyta najpierw, gdy bot przeczytał coś niezaufanego, bo mogłoby to wysłać dane na zewnątrz. Przy **Pytaj przed działaniem** pyta za każdym razem. |
| **Zawsze pyta**   | Za każdym razem czeka na ciebie.                                                           |

- **Odłącz**. Boty od razu tracą jego narzędzia, a zapisane logowanie jest usuwane.

Połączenia z logowaniem odświeżają swoje tokeny automatycznie krótko przed wygaśnięciem.

Na osi czasu uruchomienia narzędzia z połączenia noszą jego nazwę, na przykład `mcp.github.create_issue`.

## Uprawnienia Google

Casama używa własnych serwerów MCP Google i prosi o jak najmniej:

| Połączenie          | Zakresy Google                                               | Co może bot                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Szukać i czytać e-maile, pisać szkice odpowiedzi, oznaczać wątki etykietami |
| **Kalendarz Google** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Widzieć twój plan, tworzyć i przenosić wydarzenia, szukać wolnego czasu |
| **Dysk Google**    | `drive.file`                                                | Tylko pliki, które wybierzesz lub które bot stworzy        |
| **Dokumenty Google**     | `documents`                                                 | Czytać i edytować dokumenty                            |
| **Arkusze Google**   | `spreadsheets`                                              | Czytać i aktualizować arkusze                       |
| **Prezentacje Google**   | `presentations`                                             | Czytać i edytować prezentacje                        |
| **Kontakty Google** | `contacts.readonly`, `directory.readonly`                   | Wyszukiwać osoby                                     |

Serwer Gmail Google nie może wysyłać e-maili: bot pisze szkice, a ty wysyłasz je z Gmail. Każda aplikacja Google to osobne połączenie z własną zgodą.

::: warning Google Developer Preview
Serwery MCP Google są w Developer Preview. Wywołania narzędzi działają dopiero wtedy, gdy projekt Google Cloud twojego serwera jest zapisany do [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), który wymaga konta Google Workspace. Przy konfiguracji klienta Google włącz **Use this client for an AI-powered agent**, włącz API i MCP API każdego produktu (na przykład `gmail.googleapis.com` i `gmailmcp.googleapis.com`) i dodaj swój adres przekierowania.
:::

W Casama Cloud Gmail łączy się przez logowanie Google w Composio, dopóki serwery Google nie będą ogólnie dostępne.

## Composio i Pipedream

Composio i Pipedream logują cię do setek lub tysięcy aplikacji, więc nigdy nie obsługujesz ich kluczy. Najszybciej przez kafelek **Composio** lub **Pipedream** w katalogu: jedno kliknięcie, zaloguj się tam własnym kontem, a każda aplikacja jest łączona przy pierwszej potrzebie bota.

Jeśli wolisz użyć własnego klucza API albo projektu Pipedream Connect:

1. Otwórz **Ustawienia** → **Integracje** → **Przeglądaj** i przewiń do **More ways to connect**.
2. Stuknij **Composio** lub **Pipedream**.
3. Stuknij **Pobierz darmowy klucz**, żeby otworzyć stronę dostawcy, a potem wklej swój klucz. Pipedream potrzebuje **ID projektu**, **Client ID** i **Client secret**.
4. Stuknij **Połącz**.
5. Stuknij **Dodaj aplikację**, przeszukaj katalog dostawcy i stuknij **Połącz** obok aplikacji. Otwiera się strona logowania dostawcy.

Połączone konta pokazują się ze swoim stanem: połączone, oczekujące lub błąd.

Przy pracy hurtowej na aplikacjach połączonych przez konto Composio serwera (na przykład sprzątanie wielu e-maili) boty używają narzędzi wsadowych, gdy są dostępne, i zatrzymują się, żeby zapytać, po 40 płatnych wywołaniach aplikacji w jednym uruchomieniu, żeby pętla nie naliczyła po cichu opłat. Twoja następna wiadomość zaczyna nowy limit.

## Dodaj własny serwer

Połącz dowolny serwer MCP, specyfikację OpenAPI albo innego agenta AI.

1. Otwórz **Ustawienia** → **Integracje**, a potem stuknij **Własny serwer**.
2. Wybierz **Typ**:

| Typ               | Co wypełniasz                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Serwer MCP**     | **Adres URL serwera** i opcjonalny **nagłówek Authorization**                       |
| **OpenAPI**        | **Adres URL specyfikacji OpenAPI**, opcjonalny **Bazowy adres URL** i opcjonalna nazwa sekretu  |
| **Agent AI (A2A)** | **Adres agenta lub URL wizytówki agenta** i opcjonalny **Token dostępu**          |
| Composio           | Toolkity, na przykład `github, gmail`, i klucz API                              |
| Pipedream Connect  | ID projektu, client ID, client secret i aplikacje                                  |

3. Nadaj mu **Nazwę**: małe litery, cyfry i podkreślenia. Jego narzędzia noszą jej nazwę.
4. Stuknij **Zapisz**, a potem daj go botom z jego strony albo z **Integracje tego bota**.

Serwery MCP mogą używać Streamable HTTP lub starszego SSE. W OpenAPI nazwa sekretu odnosi się do sekretu z **Ustawienia** → **Zaawansowane** → **Sekrety** i jest wysyłana jako token bearer.

Bot może też dodać serwer MCP dla siebie, zobacz [Boty, które zmieniają własną konfigurację](/guide/bots#bots-that-change-their-own-setup).

Serwery MCP działające na twoim własnym komputerze dodaje się z aplikacji na komputer. Zobacz [Twój własny komputer](/guide/companion). O agentach zobacz [Boty pracujące razem](/guide/bots-together).

## Sekrety

Sekret to token lub hasło, które bot może wstawić do żądania, nigdy go nie widząc. Każdy sekret jest wysyłany tylko do hostów, na które pozwolisz.

1. Otwórz **Ustawienia** → **Zaawansowane** → **Sekrety** i stuknij **Dodaj sekret**.
2. Wybierz **Klucz lub hasło**.
3. Wpisz **Nazwę** wielkimi literami, na przykład `GITHUB_TOKEN`, i **Wartość**.
4. W sekcji **Dozwolone hosty** wypisz, dokąd może trafić, oddzielając przecinkami, na przykład `api.github.com`.
5. Stuknij **Zapisz**.

Boty wpisują `{{secret:GITHUB_TOKEN}}` w żądaniu. Casama podstawia prawdziwą wartość tylko wtedy, gdy żądanie idzie do dozwolonego hosta lub jego subdomeny, a w przeciwnym razie odmawia. Sekretów można używać w `http.request` (nagłówki lub treść) i wpisywać je na stronach internetowych przez `browser.fill`. Wpisane wartości są usuwane z wyjścia narzędzia, więc nigdy nie docierają do modelu ani na oś czasu.

Sekrety dodają właściciele i administratorzy. Administratorzy mogą też trzymać sekrety we własnym projekcie Infisical przestrzeni roboczej: **Ustawienia** → **Ustawienia przestrzeni roboczej** → **Gdzie przechowywane są sekrety**.

### Gdy bot prosi o sekret

Jeśli bot potrzebuje klucza, którego nie zapisano, może poprosić o niego na czacie. Pojawia się chroniona karta: „Anna potrzebuje klucza Stripe”, z hostami, dla których jest, i powodem bota.

1. Wklej wartość w zamaskowane pole. Pole nigdy nie podpowiada, nie poprawia automatycznie ani nie uczy się.
2. Stuknij **Zapisz** albo **Odrzuć**.

Wartość trafia prosto do sejfu, ograniczona do tego bota i tych hostów. Bot dowiaduje się tylko, że sekret zapisano i jak go używać. Uruchomienie czeka na odpowiedź do 24 godzin.

Odpowiedzieć może osoba, która zaczęła uruchomienie, albo administrator. Bot może prosić tylko o hosty z jednej domeny, takie jak `api.stripe.com` i `files.stripe.com`. Jeśli sekret o tej nazwie już istnieje, zastąpić go może tylko administrator.

## Kody logowania

Boty mogą logować się do witryn z kodami dwuetapowymi, nie mając klucza dwuetapowego.

1. Otwórz **Ustawienia** → **Zaawansowane** → **Sekrety** → **Dodaj sekret** i wybierz **Kod logowania**.
2. Wklej klucz dwuetapowy witryny albo link otpauth:// w **Klucz konfiguracji, link otpauth:// lub kod widoczny teraz**. Na telefonie stuknij zamiast tego **Zeskanuj kod QR**. Nazwa jest podpowiadana z witryny.
3. Dodaj **Dozwolone hosty** i stuknij **Zapisz**.

Boty wpisują `{{totp:NAME}}` i dostają bieżący kod w chwili uruchomienia narzędzia, tylko na dozwolonych hostach. Sam klucz nigdy nie opuszcza sejfu: `{{secret:NAME}}` dla kodu logowania jest odrzucane. Bot może też poprosić o kod logowania na czacie, z tą samą kartą.

Przy prośbie o kod dwuetapowy bot pokazuje kartę z kodem, nigdy przejęcie kontroli. Wklej klucz konfiguracji (żeby bot mógł tworzyć każdy kolejny kod) albo kod widoczny teraz. Wiadomość będąca tylko 6–8-cyfrowym kodem, wysłana, gdy karta z kodem jest otwarta albo bot się loguje, też na nią odpowiada, a czat pokazuje kropki zamiast cyfr. Kody jednorazowe są usuwane po zakończeniu uruchomienia.

Kody, które witryna wysyła e-mailem podczas rejestracji, działają tak samo: bot zagląda do własnej skrzynki, do twojego połączonego Gmail lub Outlook (jedno wyszukiwanie tego nadawcy od początku uruchomienia) i na czat, a dostaje z powrotem tylko symbol zastępczy. Casama wpisuje kod tylko w witrynie, która go wysłała (ta sama domena, na przykład `sitegpt.ai` dla `app.sitegpt.ai`), raz, podczas tego uruchomienia.

Casama obsługuje kody czasowe: SHA-1, SHA-256 lub SHA-512, 6 do 8 cyfr, z okresami od 10 do 300 sekund.

## Menedżery haseł

Boty mogą logować się danymi z 1Password lub Bitwarden. Nigdy nie widzą hasła.

1. Otwórz **Ustawienia** → **Ustawienia przestrzeni roboczej** → **Menedżery haseł**.
2. Stuknij **Połącz menedżer haseł** i wybierz jeden:
   - **1Password**: twój **Adres serwera Connect** i **Token Connect** konta usługi.
   - **Bitwarden**: twój **Adres bw serve** i opcjonalny **Token dostępu**. Używa to Vault Management API Bitwarden dla kolekcji twojej organizacji.
3. Wybierz **Tylko ja** albo, jako administrator, **Dla całej przestrzeni roboczej**.
4. W sekcji **Sejfy dostępne dla botów** zaznacz sejfy lub kolekcje. Nic nie jest dostępne, dopóki tego nie zrobisz.

Casama sprawdza token przed zapisaniem i nigdy więcej go nie pokazuje.

Jak boty używają danych logowania:

- Bot wyświetla dane logowania po nazwie, z witrynami każdego z nich i informacją, czy ma kody jednorazowe.
- Wpisuje `{{login:Name:username}}`, `{{login:Name:password}}` lub `{{login:Name:otp}}` do `browser.fill`.
- Casama wpisuje wartość tylko wtedy, gdy strona jest na jednej z własnych witryn tego logowania albo ich subdomen. Gdziekolwiek indziej odmawia i podaje witryny tego logowania.
- Wpisane wartości są usuwane z wyjścia.

Menedżer haseł **Tylko ja** działa tylko w uruchomieniach działających dla ciebie, takich jak twoje własne czaty i twoje własne rutyny.

## Płatne usługi danych

Boty mogą kupować pojedyncze wywołania płatnych API danych (miejsca, e-maile, SEO i więcej) przez katalog Treg.

1. Otwórz **Ustawienia** → **Klucze modeli** (**Klucze usług** w Casama Cloud) → **Dodaj klucz**.
2. Wybierz **Treg** jako **Dostawcę** i wklej swój klucz Treg.

Bot przeszukuje katalog, a każdy wynik pokazuje swoją cenę. Zakup wywołania przy domyślnej autonomii najpierw pyta, z usługą i ceną na karcie zatwierdzenia, na przykład „za $0.0040 za wywołanie”. Treg obciąża bezpośrednio twoje własne konto, bez marży Casama, a każde wywołanie widać w [Użyciu](/guide/usage). Wywołanie nie może kosztować wiele więcej niż zatwierdzona cena, a nieudane wywołania nie są obciążane.

## Wtyczki

Wtyczka łączy umiejętności i narzędzia MCP w jednej instalacji z GitHub. Otwórz **Profil bota** → **Wtyczki**, żeby dodać jedną. Serwery wtyczek działają na komputerze bota, nigdy na serwerach Casama. O tworzeniu wtyczek zobacz [Tworzenie wtyczek](/develop/plugins).

## Ograniczenia

- Połączenia Composio i Pipedream opierają się na publicznej dokumentacji API dostawców i nie zostały jeszcze sprawdzone na prawdziwych kontach.
- Połączenie Treg opiera się na publicznych przewodnikach Treg i nie zostało jeszcze sprawdzone na prawdziwym koncie. Kupowanie wywołań danych za kredyty Casama Cloud nie jest oferowane.
- Aplikacje z galerii nie mogą używać logowania Google, klienta logowania zarejestrowanego przez właściciela serwera ani Composio. Te aplikacje są wbudowane.
- Przestrzeń robocza może mieć do 25 serwerów dodanych z czatów. Usuń jeden, żeby dodać kolejny.
- Serwer zaproponowany na czacie, który loguje przez przeglądarkę, musi pozwalać nowym aplikacjom na samodzielną rejestrację (większość pozwala). Ten, który nie pozwala, łączy się kluczem.
- Bitwarden Secrets Manager nie jest obsługiwany. Użyj nazwanych sekretów dla sekretów klucz-wartość.
- W aplikacji sekret jest dostępny dla każdego bota w przestrzeni roboczej. Ograniczenie sekretu do wybranych botów jest możliwe tylko przez API.

## Powiązane

- [Autonomia i zatwierdzenia](/guide/autonomy)
- [Twój własny komputer](/guide/companion)
- [Boty pracujące razem](/guide/bots-together)
- [Tworzenie wtyczek](/develop/plugins)
- [Prywatność i dane](/guide/privacy)
