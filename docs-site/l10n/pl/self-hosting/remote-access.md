# Używaj swojego serwera na telefonie (Casama Link)

Serwer Casama na twoim Macu lub PC zwykle odpowiada tylko na tym komputerze. Casama Link nadaje mu adres `https://`, z którego telefon połączy się z dowolnego miejsca: bez domeny, bez ustawień routera i bez otwartych portów. Logujesz się na telefonie, skanując kod, a powiadomienia docierają do aplikacji Casama z App Store i Google Play.

Ta strona prowadzi od serwera na twoim komputerze do telefonu zalogowanego na tym serwerze, a potem wyjaśnia, co dokąd trafia, ile to kosztuje i jak to wyłączyć. Casama Link może też dać serwerowi hostowanemu samodzielnie komputery i kredyty na modele z Casama Cloud; ta część jest płatna i ma własną stronę: [Komputery i kredyty w chmurze](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Zanim zaczniesz

Potrzebujesz:

- **Serwera na tym komputerze**, uruchomionego przez konfigurację **Uruchom na tym Macu** w aplikacji na komputer albo zainstalowanego z opcją `--local`. Zobacz [Instalacja na komputerze](/self-hosting/desktop) i [Instalacja na serwerze](/self-hosting/server).
- **Swojego konta na tym serwerze.** Dostęp zdalny nie włączy się, dopóki nikt się nie zarejestruje, bo zamyka rejestrację, a pierwsze konto należałoby wtedy do tego, kto pierwszy znajdzie adres.
- **Darmowego konta Casama Cloud**, na którym jesteś właścicielem lub administratorem przestrzeni roboczej. Możesz je założyć podczas zatwierdzania połączenia: zobacz [Rejestracja](/guide/getting-an-invite).
- **Wychodzącego portu 7844, TCP i UDP.** Kontener `connector` łączy się nim z Cloudflare. Większość sieci domowych na to pozwala. Niektóre sieci firmowe i VPN-y nie.
- **Casama Cloud, który przydziela adresy.** CLI i aplikacja używają `https://api.casama.ai`. Jeśli ta chmura nie przydziela adresów, łączenie kończy się komunikatem „Ten Casama Cloud nie przydziela adresów.”

Serwer, który ma już własną domenę `https://`, nie potrzebuje adresu. Nadal może [połączyć się tylko dla powiadomień](#link-without-an-address).

## Konfiguracja

### 1. Włącz dostęp zdalny

**W aplikacji na komputer**, na komputerze, na którym działa serwer:

1. Otwórz **Ustawienia**, a potem **Casama Link** (w sekcji Połączenia). Ten wiersz widzi tylko właściciel instancji serwera.
2. Wybierz **Używaj na telefonie**.
3. Przeglądarka otworzy stronę **Połącz serwer** w Casama Cloud. Zaloguj się, jeśli zostaniesz o to poproszony, sprawdź, czy widać ten sam kod co w aplikacji, wybierz przestrzeń roboczą i kliknij **Połącz**.
4. Aplikacja przejdzie przez kroki **Połącz ten serwer**, **Uzyskaj adres**, **Uruchom serwer ponownie** i **Podłącz**. Ponowne uruchomienie trwa około minuty.
5. Gdy to się skończy, aplikacja pokaże kod QR dla twojego telefonu.

Przycisk **Używaj na telefonie** pojawia się tylko wtedy, gdy aplikacja jest połączona z serwerem, który sama zainstalowała. Przy serwerze zainstalowanym w inny sposób ekran pokazuje polecenie poniżej.

**W terminalu**, w folderze instalacyjnym serwera:

```sh
casama selfhost remote on
```

Polecenie wypisze kod i link oraz otworzy link w przeglądarce. Zatwierdź tam kod (działa przez 15 minut). Następnie polecenie pobierze adres, uruchomi ponownie stos z tym adresem, poczeka do trzech minut na konektor i wypisze adres.

| Opcja            | Co robi                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Jak nazwać ten serwer w Casama Cloud. Domyślnie: nazwa maszyny.              |
| `--invites`       | Pozwala osobom zaproszonym e-mailem założyć konto. Zobacz [Kto może się zarejestrować](#who-can-sign-up). |
| `--no-invites`    | Znowu zamyka rejestrację.                                                               |
| `--relink`        | Łączy ponownie, nawet jeśli serwer ma klucz, na przykład po jego unieważnieniu.         |
| `--no-browser`    | Tylko wypisuje link. Przydatne przez SSH.                                               |
| `--cloud <url>`   | Używa innego Casama Cloud (domyślnie `CASAMA_CLOUD_URL`, a potem `https://api.casama.ai`). |
| `-v`, `--verbose` | Pokazuje dane wyjściowe instalatora podczas ponownego uruchamiania serwera.                              |

Sprawdzisz to w dowolnej chwili:

```sh
casama selfhost remote status
```

Polecenie mówi, czy adres odpowiada z zewnątrz, a jeśli nie, w którym miejscu ścieżka się urywa: w rekordzie Casama Cloud, w konektorze czy w samym adresie.

### 2. Włącz logowanie dwuetapowe

Adres jest dostępny z całego internetu. Włącz logowanie dwuetapowe dla swojego konta w **Ustawienia → Logowanie dwuetapowe**, żeby samo odgadnięte hasło nie wystarczyło. Ekran Casama Link będzie ci o tym przypominać, dopóki tego nie zrobisz.

### 3. Zaloguj się na telefonie

1. Zainstaluj Casama z App Store lub Google Play.
2. Zeskanuj kod:
   - aparatem telefonu, a potem otwórz link, albo
   - na ekranie logowania w aplikacji wybierz **Zeskanuj kod z komputera**.
3. Aplikacja zapyta: **Zaloguj się do** adresu twojego serwera. Wybierz **Zaloguj się**.

Kod zawiera adres serwera i jednorazowy kod logowania. Działa raz, przez pięć minut, a pokazanie nowego kodu unieważnia poprzedni. Każdy, kto go zeskanuje, zostanie zalogowany jako ty, więc nie udostępniaj jego zdjęcia. Przy każdym użyciu kodu twoje konto dostaje powiadomienie „Nowe logowanie”. Jeśli twoje konto ma logowanie dwuetapowe, telefon nadal poprosi o drugi krok.

Aby pokazać kod ponownie:

- w aplikacji: **Ustawienia → Zaloguj na innym urządzeniu** albo **Pokaż kod logowania** na ekranie Casama Link, albo
- w terminalu, w którym CLI jest zalogowane: `casama pair`.

Oba sposoby działają na każdym serwerze Casama, także w Casama Cloud. Adres możesz też wpisać ręcznie: na ekranie logowania w telefonie wybierz **Więcej opcji**, a potem **Serwer**.

### 4. Nie usypiaj komputera

Telefony łączą się z serwerem tylko wtedy, gdy komputer jest włączony, wybudzony i online. Na Macu włącz **Nie usypiaj tego Maca podczas ładowania** na ekranie Casama Link. Mac pozostanie wybudzony, gdy Casama jest otwarta, a ładowarka podłączona. W innych systemach zmień ustawienia zasilania komputera.

## Jak to działa

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Łączenie.** Twój serwer prosi Casama Cloud o kod. Właściciel lub administrator przestrzeni roboczej go zatwierdza, a serwer jednorazowo odbiera klucz (`kcc_…`). Ten klucz może przechowywać adres i wysyłać powiadomienia. Nie może wydawać kredytów przestrzeni roboczej.
2. **Adres.** Casama Cloud tworzy tunel Cloudflare dla twojego serwera i dwie nazwy w `casama.link`: `https://<12 random characters>.casama.link` dla aplikacji oraz taką samą nazwę z dopisanym `-p` dla [stron](/guide/pages) botów, które pozostają na własnym origin.
3. **Konektor.** Kontener `connector` (`cloudflared` od Cloudflare, przypięty do wersji) utrzymuje tunel otwarty. Tylko nawiązuje połączenia wychodzące, a nic na twoim komputerze nie jest publikowane w sieci. API pobiera sekret tunelu z Casama Cloud i przekazuje go konektorowi przez prywatny wolumen Dockera.
4. **Ruch z twojego telefonu** trafia do brzegu sieci Cloudflare i dalej tunelem do twojego komputera. Nigdy nie przechodzi przez serwery Casama.
5. **Wiadomości kontrolne.** Co godzinę serwer daje znać Casama Cloud, że działa. Jeśli tunel Cloudflare został utworzony od nowa, serwer pobiera nowy sekret. Jeśli konektor pozostaje rozłączony przez pięć minut, serwer ponownie prosi o tunel. Utrata kontaktu z Casama Cloud nigdy nie wyłącza działającego adresu: zapisany sekret utrzymuje konektor przy życiu.
6. **Aplikacja na komputerze z serwerem** nadal używa adresu lokalnego (`CASAMA_LOCAL_URL`, na przykład `http://localhost:8080`). Pozostaje zalogowana i działa bez internetu. Adresu publicznego używają tylko inne urządzenia.

### Kto co widzi

| Element                     | Kto to widzi                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Twoje czaty, pliki i wywołania API | Twój serwer oraz Cloudflare w tranzycie: TLS kończy się na brzegu sieci Cloudflare, jak w każdej witrynie za proxy Cloudflare, a tunel do twojego komputera jest szyfrowany ponownie. Serwery Casama nigdy tego nie przenoszą ani nie przechowują. |
| Kody logowania            | Tylko twój serwer. Kod znajduje się w części linku po `#`, której przeglądarki nie wysyłają do `casama.ai`, a telefon wymienia go na twoim serwerze. Casama Cloud nie może zalogować się na twój serwer. |
| Powiadomienia            | Casama Cloud przekazuje je do Firebase i Apple razem z tekstem, chyba że włączone są **Prywatne powiadomienia**. Nie przechowuje tekstu ani tokenów urządzeń. |
| Wideo na żywo spoza domu     | Przekaźnik przesyła wideo, którego nie może odczytać: WebRTC szyfruje je między komputerem bota a twoim telefonem. |
| Rekord twojego serwera     | Casama Cloud przechowuje przestrzeń roboczą, z którą jest połączony, jej nazwę i identyfikator, adres, platformę i wersję, które serwer zgłasza, oraz czas ostatniego kontaktu. |

Co może Casama Cloud: prowadzi tunele i nazwy `casama.link` na własnym koncie Cloudflare, więc może wyłączyć adres lub skierować go gdzie indziej. Nie może odczytać tego, co przechodzi przez tunel. Jeśli nie chcesz żadnej strony trzeciej na ścieżce, nadaj serwerowi własną domenę albo użyj sieci prywatnej, na przykład VPN.

## Kto może się zarejestrować

Włączenie dostępu zdalnego ustawia `DISABLE_SIGNUP=true`, bo każdy, kto pozna adres, może dotrzeć do ekranu logowania. Osoby, które już mają konto, logują się jak dotąd; wszystkim pozostałym aplikacja pokaże komunikat „Ten serwer nie przyjmuje nowych kont.”

Aby wpuścić więcej osób, włącz **Zezwól zaproszonym osobom na rejestrację** na ekranie Casama Link (albo uruchom `casama selfhost remote on --invites`). Konto będzie mógł wtedy założyć tylko adres e-mail z oczekującym zaproszeniem do przestrzeni roboczej na twoim serwerze. Hak rejestracji serwera sprawdza to przed utworzeniem konta i odrzuca rejestrację, jeśli sprawdzenie nie może się odbyć. Zmiana tego ustawienia uruchamia serwer ponownie.

## Powiadomienia

Aplikacje z App Store i Google Play przyjmują tylko powiadomienia wysłane przy użyciu własnego klucza Firebase Casama, a dzwonki połączeń na telefonie iPhone wymagają własnego klucza Apple Casama. Dlatego połączony serwer bez własnego klucza Firebase (`FCM_SERVICE_ACCOUNT`) przekazuje swoje powiadomienia i dzwonki połączeń do Casama Cloud, który wysyła je dalej.

**Prywatne powiadomienia** (na ekranie Casama Link, tylko dla właściciela instancji) zachowują tekst na twoim serwerze. Telefon pokazuje wtedy „Nowa aktywność”, dzwonki połączeń pokazują „Casama” zamiast nazwy bota, a aplikacja pobiera resztę z twojego serwera po otwarciu. Przełącznik działa w ciągu kilku sekund, bez ponownego uruchamiania.

Postęp bota na ekranie blokady (Aktywność na żywo na telefonie iPhone lub powiadomienie na żywo w Androidzie) idzie tą samą drogą, więc nadąża także przy zamkniętej aplikacji. Przy włączonych Prywatnych powiadomieniach Casama Cloud dostaje tylko informację, czy bot pracuje, czeka na ciebie, czy skończył: telefon pokazuje to własnymi słowami, bez nazwy bota i kroku. Serwer, który w ogóle nie może wysyłać powiadomień, nadal aktualizuje ekran blokady, gdy aplikacja jest otwarta.

Bez połączenia serwer hostowany samodzielnie nadal zapełnia Skrzynkę w aplikacji; po prostu nie może wysyłać powiadomień do aplikacji ze sklepów.

## Podgląd na żywo poza komputerem

Podgląd pulpitu bota na żywo to wideo przez przekaźnik. Przekaźnik twojego serwera nasłuchuje tylko na twoim komputerze, więc:

| Gdzie oglądasz                           | Co dostajesz                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Na komputerze, na którym działa serwer       | Wideo na żywo, jak zawsze. Internet nie jest potrzebny.                         |
| Gdziekolwiek indziej, plan Casama Cloud Plus i wyższe | Wideo na żywo przez przekaźnik Casama Cloud, i możesz przejąć kontrolę. |
| Gdziekolwiek indziej, plan Darmowy                   | Ekran jako zrzut ekranu mniej więcej raz na sekundę.                    |

„Gdziekolwiek indziej” obejmuje telefon w tej samej sieci Wi-Fi: on też łączy się z serwerem przez adres publiczny. Obowiązuje plan przestrzeni roboczej Casama Cloud, z którą serwer jest połączony. Który przypadek dotyczy ciebie, mówią ekran Casama Link (**Podgląd na żywo poza domem**) i `casama selfhost remote status`.

Jak dociera się do przekaźnika: twój telefon łączy się z nim bezpośrednio. Komputer bota nie ma trasy do internetu poza proxy wyjściowym, więc przy włączonym dostępie zdalnym kontener `turn` przekazuje jeszcze jeden port (3479, nigdy nieopublikowany) do tego przekaźnika i nigdzie indziej. Przekaźnik przyjmuje tylko krótkotrwałe dane logowania, które twój serwer dostaje z Casama Cloud. Ważne są do 12 godzin, a serwer może o nie prosić najwyżej 24 razy na dobę.

## Gdy telefon nie może połączyć się z serwerem

Jeśli serwer przestaje odpowiadać, gdy aplikacja jest otwarta, pasek nad aplikacją pokazuje **Brak połączenia z twoim serwerem Casama**, albo **Twój serwer jest offline**, gdy Cloudflare odpowiedział, a twój komputer nie (komputer śpi, jest wyłączony lub bez internetu). Aplikacja sprawdza ponownie co 10 sekund oraz po przywróceniu jej na pierwszy plan i odświeża się sama, gdy serwer odpowie. **Spróbuj ponownie** sprawdza od razu.

## Serwery w planach

Przestrzeń robocza Casama Cloud może jednocześnie połączyć tyle serwerów:

| Plan | Serwery | Wideo na żywo poza komputerem |
| ---- | ------- | --------------------------------- |
| Darmowy | 1       | Nie (zrzuty ekranu)                  |
| Plus | 1       | Tak                               |
| Pro  | 3       | Tak                               |
| Max  | 10      | Tak                               |

Adres, logowanie kodem QR i powiadomienia są darmowe w każdym planie. Zobacz [Użycie, budżety i plany](/guide/usage).

## Limity

- Pliki przesyłane przez adres mogą mieć do 100 MB każdy, a odpowiedź musi zacząć się w ciągu 100 sekund. To limity Cloudflare.
- Adres jest losowy, ale nie jest tajny. Traktuj serwer jak publiczny: dobre hasło i logowanie dwuetapowe.
- Powiadomienia przez Casama Cloud są ograniczone do 2000 urządzeń na godzinę na serwer.
- Serwerowi, który nie dał znać o sobie od 14 dni, tunel może zostać odłożony. Adres zostaje, a tunel wraca w ciągu minuty od ponownego uruchomienia serwera.
- Adres, który wyłączysz, lub serwer, który usunięto, zachowuje swoją nazwę zarezerwowaną przez 90 dni.
- Adresy używane do phishingu lub złośliwego oprogramowania są usuwane. Zgłoś taki adres na [casama.link](https://casama.link/#report) lub na `security@casama.ai`.

## Wyłącz

W aplikacji: **Ustawienia → Casama Link → Wyłącz**. W terminalu:

```sh
casama selfhost remote off
```

Adres przestaje odpowiadać, konektor się zatrzymuje, a serwer znowu odpowiada tylko na tym komputerze. Każde ustawienie, które zmienił dostęp zdalny, wraca do poprzedniej wartości, rejestracja również. Serwer pozostaje połączony: po ponownym włączeniu dostanie ten sam adres.

Aby odłączyć całkowicie, usuń serwer w swojej przestrzeni roboczej Casama Cloud: **Ustawienia → Rozliczenia**, otwórz **Opłaty według serwera, serwery Casama Link i klucze**, znajdź go w **Połączone serwery** i wybierz **Usuń**. To zwalnia jego miejsce w planie, także gdy serwer jest offline lub już nie istnieje.

## Połączenie bez adresu

Serwer na własnej domenie ma już adres, ale bez własnego klucza Firebase nie może wysyłać powiadomień do aplikacji ze sklepów. Połącz go z Casama Cloud wyłącznie dla powiadomień i dzwonków połączeń:

```sh
casama selfhost remote link
```

Polecenie pokaże kod do zatwierdzenia, zapisze klucz i uruchomi serwer ponownie. Nic nie zmienia się w tym, kto może dotrzeć do serwera: bez adresu, bez tunelu, a rejestracja pozostaje bez zmian. **Prywatne powiadomienia** działają tak samo. `remote link` przyjmuje `--name`, `--cloud`, `--relink`, `--no-browser` i `--verbose`.

## Co jest ustawiane

`casama selfhost remote on` i aplikacja na komputer zapisują te wartości w `.env`, a potem ponownie uruchamiają instalator, który startuje kontener `connector` (profil Compose `link`). Nie powinieneś musieć edytować ich ręcznie.

| Nazwa                     | Co zawiera                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` lub `off`. `on` uruchamia konektor i przekazywanie do przekaźnika.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Połączenie z Casama Cloud. Połączony klucz przechowuje adres i wysyła powiadomienia. Nie może wydawać pieniędzy. |
| `CASAMA_INSTANCE_ID`     | Identyfikator tego serwera w Casama Cloud. Ten sam identyfikator dostaje z powrotem ten sam adres.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | Adres publiczny oraz adres stron botów.               |
| `CASAMA_LOCAL_URL`       | Adres na tym komputerze, którego nadal używa jego własna aplikacja.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Kto może założyć konto. Zobacz [Kto może się zarejestrować](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, żeby limity szybkości liczyły prawdziwego wywołującego. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Wartości sprzed zmiany, dzięki czemu wyłączenie przywraca je dokładnie.            |

`casama selfhost up`, `down` i `logs` same dodają profil `link`, gdy dostęp zdalny jest włączony.

## Rozwiązywanie problemów

Zacznij od `casama selfhost remote status`, a potem zajrzyj do [Dostęp zdalny](/self-hosting/troubleshooting#remote-access-casama-link) w Rozwiązywaniu problemów. Opisuje drogę żądania: telefon, Cloudflare, konektor i Casama Cloud.

## Powiązane

- [Przegląd Casama Link](/guide/casama-link)
- [Komputery i kredyty w chmurze](/self-hosting/casama-link-cloud)
- [Własny serwer](/self-hosting/)
- [Konfiguracja](/self-hosting/configuration#casama-link)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
