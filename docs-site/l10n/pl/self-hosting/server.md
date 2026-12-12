# Instalacja na serwerze

Uruchom Casama na serwerze z systemem Linux, na domowym serwerze albo na Macu z Dockerem. Wydanie self-host na GitHubie zawiera wszystko, czego potrzebuje instalacja: plik compose, ustawienia Caddy, bramki i wyszukiwania, `install.sh` oraz `images.env`, który przypina każdy obraz. Nie potrzebujesz konta GitHub ani logowania do rejestru.

Serwer potrzebuje licencji, zanim zacznie jakąkolwiek pracę. Licencja osobista jest darmowa. Zobacz [Licencje](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Wymagania

| Co        | Minimum                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| System          | Linux z Docker Engine. macOS z Docker Desktop nadaje się do prób.                                      |
| Docker      | Docker Engine z Docker Compose v2 (`docker compose`). Twój użytkownik musi móc uruchamiać `docker`.           |
| Narzędzia       | `bash`, `openssl`, `curl` i `tar`                                                                        |
| Procesor i RAM | 4 vCPU i 8 GB RAM dla kilku komputerów naraz. Licz mniej więcej 2 GB RAM na każdy działający komputer.             |
| Dysk        | 40 GB lub więcej. Obrazy pobierają się jako około 2,5 GB i po rozpakowaniu zajmują około 10 GB; foldery domowe i migawki zajmują resztę.                      |
| Domena      | Dla serwera publicznego: nazwa DNS (na przykład `casama.example.com`) wskazująca na maszynę.               |
| Internet    | Wychodzące HTTPS do pobierania obrazów i do odnawiania licencji w `api.casama.ai`.                           |

Instalator ostrzega, gdy maszyna ma mniej niż około 8 GB pamięci, bo komputery mogą wtedy nie uruchamiać się niezawodnie.

### Porty

| Port            | Protokół  | Do czego służy                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP oraz sprawdzanie certyfikatów Let's Encrypt                            |
| 443             | TCP       | HTTPS: API i Supabase                                           |
| 3478            | UDP, TCP  | Przekaźnik TURN dla podglądu na żywo                                              |
| 8790            | TCP       | Strony, gdy udostępniasz je na porcie zamiast na własnej domenie      |
| 127.0.0.1:3001  | TCP       | Grafana (profil monitoringu), tylko na interfejsie pętli zwrotnej          |

Dla serwera publicznego otwórz w zaporze porty 80, 443 i 3478 (UDP i TCP). Z opcją `--local` nic nie musi być dostępne z innych maszyn. Z opcją `--lan` otwórz port HTTP (i 3478 dla podglądu na żywo) tylko dla swojej sieci lokalnej. Aby używać serwera `--local` z telefonu bez domeny i otwartych portów, zobacz [Używaj swojego serwera na telefonie](/self-hosting/remote-access).

### Domena i TLS

Z opcją `--domain` Caddy żąda certyfikatu dla tej nazwy przy pierwszym uruchomieniu. Przed instalacją upewnij się, że:

- rekord A (lub AAAA) domeny wskazuje na serwer oraz
- porty 80 i 443 są dostępne z internetu.

Jeśli TLS przed maszyną kończy już inne proxy, zobacz [Za innym proxy](/self-hosting/configuration#behind-another-proxy).

## Instalacja przez CLI

Zainstaluj [CLI `casama`](/develop/cli), a potem uruchom jedno z poleceń:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

Polecenie pobiera najnowsze wydanie, sprawdza je, zapisuje `.env` z nowymi sekretami i `images.env` z przypiętymi obrazami, pobiera obrazy, uruchamia stos i czeka, aż odpowie. Nie potrzebujesz kopii żadnego kodu źródłowego.

### Dostęp z sieci lokalnej (`--lan`)

Serwer `--local` odpowiada tylko na maszynie, na której działa. Aby używać go z innych urządzeń w tej samej sieci (telefonu, innego komputera), zainstaluj z opcją `--lan` albo uruchom ponownie z `--lan` na istniejącej instalacji `--local`:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Serwer nasłuchuje wtedy na każdym interfejsie sieciowym, a jego adres zmienia się na `http://<LAN address>[:port]`, który polecenie wypisze po zakończeniu. Wpisz ten adres w aplikacji na pozostałych urządzeniach. Twoje klucze i dane pozostają bez zmian.

::: warning Zwykły HTTP
`--lan` udostępnia zwykły HTTP w twojej sieci lokalnej: każdy w tej samej sieci może dotrzeć do strony logowania, a ruch nie jest szyfrowany. Używaj tego w sieci, której ufasz. W każdym innym przypadku użyj domeny (`--domain`) albo [dostępu zdalnego](/self-hosting/remote-access).
:::

`--lan` jest opcją CLI. Nie można łączyć jej z `--domain` i odmawia pracy z serwerem, który ma już adres https.

## Instalacja przez install.sh

Najnowsze wydanie jest zawsze wymienione w jednym pliku: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Podaje wersję, adres paczki (`bundle_url`) i jej SHA-256 (`bundle_sha256`).

1. Przeczytaj manifest:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Pobierz plik spod `bundle_url`, o nazwie `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Sprawdź, czy to polecenie wypisuje tę samą wartość co `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Rozpakuj paczkę, wejdź do nowego folderu i uruchom instalator:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Zachowaj ten folder. Jego `.env` zawiera klucze twojego serwera, a `images.env` zapisuje wersję, którą uruchamiasz.

::: warning Zrób kopię zapasową `.env`
`.env` zawiera klucz serwera do szyfrowania danych w spoczynku (`CONTENT_ENCRYPTION_KEY`, o ile nie ustawiono AWS KMS) oraz identyfikator instancji twojego serwera. Zaszyfrowanych danych nie da się odczytać bez klucza.
:::

| Opcja | Co robi |
| --- | --- |
| `--domain <name>` | Publiczny serwer pod adresem `https://<name>` z automatycznym HTTPS |
| `--local` | Tylko ta maszyna, przez zwykły HTTP |
| `--http-port <n>` | Port hosta dla HTTP (domyślnie `80`) |
| `--license-key <key>` | Klucz licencji na start. Bez niego serwer uruchamia się w trybie konfiguracji |
| `--with-desktop` | Pobiera też obraz komputera z pulpitem, potrzebny do podglądu na żywo. Jest większy |
| `--monitoring` | Dodaje Prometheusa i Grafanę |
| `--search` | Dodaje SearXNG, dzięki czemu boty mogą przeszukiwać internet bez klucza wyszukiwarki |
| `--backups` | Dodaje codzienną zaszyfrowaną kopię zapasową poza serwerem. Zobacz [Operacje](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | TLS kończy się na tunelu lub innym proxy. Wymaga `--domain` |
| `--turn-host <name>` | Nazwa lub adres IP używane do podglądu na żywo, gdy różni się od `--domain` |
| `--admin-email <list>` | Adresy e-mail administratorów instancji, oddzielone przecinkami |
| `--settings <file>` | Dołącza wiersze `KEY=VALUE` z pliku do `.env` |
| `--no-start` | Zapisuje `.env` i pobiera obrazy bez uruchamiania |

`./install.sh --help` też je wypisuje. Ponowne uruchomienie zachowuje `.env`, więc twoje dane, klucze i identyfikator instancji zostają.

### `--local` a `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Adres             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Brak                                    | Automatyczny (Let's Encrypt przez Caddy)       |
| Kto ma dostęp    | Ta maszyna                            | Każdy, kto ma dostęp do domeny               |
| Lista dozwolonych rejestracji   | Dostępne (hak działa w sieci Dockera) | Dostępne                             |
| Host TURN dla podglądu na żywo | `localhost`                             | Domena                                    |

## Weryfikacja obrazów

Każdy obraz jest podpisany przez [cosign](https://docs.sigstore.dev). Plik `images.env` przypina każdy z nich po skrócie (digest), więc stos uruchamia dokładnie to, co wymienia wydanie.

## Pierwsze logowanie i właściciel instancji

Pierwsze konto utworzone na nowym serwerze zostaje **właścicielem instancji**. Właściciele mają konsolę administratora w Ustawieniach: sprawdzą w niej stan każdej usługi, zarządzą przestrzeniami roboczymi i zobaczą, czy są aktualizacje.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

Konsola administratora blokuje się po pięciu minutach bez aktywności, gdy aplikacja przechodzi w tło i gdy ją opuścisz. **Zablokuj teraz** blokuje ją od razu. Odblokujesz ją hasłem do konta albo jednorazowym kodem z e-maila (kody e-mailem wymagają SMTP); przy koncie z dwuetapowym logowaniem podajesz też kod z aplikacji uwierzytelniającej. Reszta aplikacji pozostaje zalogowana. Zmiany administracyjne wymagają potwierdzenia świeżym logowaniem, najwyżej raz na 45 sekund.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Poza hasłem są trzy sposoby odblokowania konsoli i potwierdzenia zmiany:

- **Blokada ekranu** w aplikacjach na iPhone'a, iPada i Androida oraz w aplikacji na Maca pobranej z casama.ai lub z Mac App Store. Po odblokowaniu kluczem dostępu lub hasłem aplikacja zaproponuje jej skonfigurowanie (możesz też użyć **Administracja → Bezpieczeństwo**). Urządzenie tworzy klucz w swoim bezpiecznym układzie, który działa dopiero po Face ID, Touch ID, odcisku palca albo kodzie lub haśle urządzenia. Podpisuje nim jednorazowe wyzwanie od twojego serwera, który sprawdza je publiczną częścią klucza. Klucz prywatny nigdy nie opuszcza urządzenia. Urządzenia widać na liście w **Administracja → Bezpieczeństwo** i można je tam usunąć. Aplikacja na Maca zbudowana samodzielnie bez podpisu Apple nie może przechowywać takiego klucza, więc nie oferuje tej opcji.
- **Weryfikacja kluczem dostępu** tam, gdzie aplikacja może używać twoich kluczy dostępu (w sieci oraz w aplikacjach na iPhone'a i Androida, na serwerach, których klucze dostępu należą do `casama.ai`): jedno potwierdzenie Face ID, odciskiem palca lub kodem urządzenia.
- **Kod PIN administratora** składający się z 6 cyfr, ustawiany w **Administracja → Bezpieczeństwo**. Jest przechowywany na twoim serwerze jako hash z solą, nigdy na urządzeniu, i tylko potwierdza urządzenie, które jest już zalogowane. Oczywiste kody (000000, 123456, 121212 i podobne) są odrzucane. Pięć błędnych kodów z rzędu wyłącza PIN i wysyła ci e-mail; potem ustaw nowy. Ustawienie, zmiana lub usunięcie PIN-u oraz dodanie telefonu wymagają Face ID na już skonfigurowanym telefonie, klucza dostępu albo hasła – nigdy PIN-u.

Każdy z tych sposobów liczy się jako oba kroki, także na koncie z aplikacją uwierzytelniającą. Serwer zapisuje weryfikację w sesji, w której jesteś zalogowany (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` i `/v1/admin/checks/pin`), i liczy się ona jak świeże logowanie tylko dla tej sesji. Awaryjnie zostaje hasło, a po nim kod z aplikacji uwierzytelniającej, gdy konto ma logowanie dwuetapowe.

API niezależnie wymaga logowania z ostatnich pięciu minut dla odczytów administracyjnych i z ostatniej minuty dla zmian oraz kodu dwuetapowego, gdy konto ma aplikację uwierzytelniającą. Odświeżenie tokenu nie przedłuża tych okien, więc nawet aktywna konsola od czasu do czasu poprosi o ponowną weryfikację. Ta sama jednominutowa kontrola dotyczy zatwierdzania działań bota administratora, tworzenia kodu logowania przez skanowanie jako właściciel instancji i zmiany zgłoszenia do galerii. Wywołania API i CLI muszą uwierzytelnić się ponownie po otrzymaniu `admin_reauthentication_required` lub `admin_confirmation_required` (HTTP 403). Własne hooki uwierzytelniania muszą zachować podpisane metody uwierzytelniania `amr` wraz ze znacznikami czasu oraz claim `aal`; brak dowodu jest odrzucany, nawet jeśli token został dopiero co wydany. Przegląd tylko dla właściciela, służący do znalezienia konsoli w Ustawieniach, nadal działa w zwykłej sesji; zbiorcze liczby instancji pozostają widoczne bez odblokowania.

1. Otwórz aplikację Casama i wskaż jej swój serwer (zobacz następną sekcję).
2. Załóż konto z e-mailem i hasłem.
3. Zdobądź licencję: zobacz [Zdobądź licencję](#get-your-license).
4. Dodaj klucz modelu (lub adres lokalnego modelu) i utwórz pierwszego bota.

Nowy serwer nie wysyła e-maili, więc zacznij od hasła: linki do logowania z e-maila wymagają [SMTP](/self-hosting/configuration#email). Nowe konta są potwierdzane automatycznie, dopóki nie włączysz potwierdzania e-mailem.

Aby wskazać właścicieli wprost, ustaw `INSTANCE_ADMIN_EMAILS` na listę adresów e-mail oddzielonych przecinkami w pliku `.env` w folderze instalacji, a potem uruchom `casama selfhost up`.

## Zdobądź licencję

Dopóki nowy serwer nie ma licencji, działa w trybie konfiguracji: możesz się zalogować, sprawdzić jego stan i wpisać licencję. Nic więcej jeszcze nie działa.

- **Osobista:** otwórz aplikację Casama połączoną z twoim serwerem i zaloguj się kontem Casama, gdy zapyta o bezpłatną licencję osobistą, albo uruchom na serwerze `casama selfhost license personal`.
- **Biznesowa lub okres próbny:** wpisz klucz, który dostałeś.

Zobacz [Licencje](/self-hosting/licenses).

## Połącz aplikacje i CLI

**W aplikacji** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. Na ekranie logowania dotknij **Więcej opcji**.
2. Dotknij chipu **Serwer**, który pokazuje bieżący serwer.
3. Wpisz adres swojego serwera, na przykład `https://casama.example.com`, i dotknij **Połącz**.

Aplikacja zapamiętuje adres. Jeśli nie może połączyć się z serwerem, ekran błędu oferuje też **Użyj innego serwera**.

**W CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Możesz też podać adres dla pojedynczego polecenia globalną opcją `--api` (`casama --api https://casama.example.com login --email you@example.com`) albo ustawić `CASAMA_API_URL`.

## Wzmocnienie zabezpieczeń na produkcji

### Użyj gVisor dla komputerów

gVisor (`runsc`) daje każdemu komputerowi własną granicę jądra. Zainstaluj go na hoście z systemem Linux i zarejestruj w Dockerze (zobacz dokumentację gVisor), a potem sprawdź, czy Docker go wyświetla:

```sh
docker info | grep -i runsc
```

Pierwsza instalacja wykrywa go automatycznie. W istniejącej instalacji ustaw go samodzielnie:

1. W pliku `.env` w folderze instalacji ustaw `SANDBOX_RUNTIME=runsc`.
2. Uruchom `casama selfhost up`.

Nowe komputery startują pod gVisor. Działające komputery zachowują swoje środowisko, dopóki nie zasną i się nie obudzą.

Bez gVisor komputery używają domyślnego środowiska Dockera (runc) wraz z pozostałymi zabezpieczeniami: użytkownikiem bez uprawnień roota, systemem plików roota tylko do odczytu, brakiem uprawnień specjalnych (capabilities), `no-new-privileges`, osobnymi sieciami dla każdego komputera, proxy ruchu wychodzącego i limitami zasobów.

### Uruchom komputery na drugim hoście

W przypadku publicznych serwerów trzymaj niezaufany kod i gniazdo Dockera z dala od maszyny, na której są twoje dane. Uruchom supervisor, proxy ruchu wychodzącego i przekaźnik TURN na drugim hoście, a API i workera skieruj do niego przez sieć prywatną lub WireGuard. Zobacz [Uruchom komputery na osobnym hoście](/self-hosting/operations#run-computers-on-a-separate-host).

### Zapora sieciowa

- Zezwalaj tylko na ruch przychodzący 80/tcp, 443/tcp i 3478 (UDP i TCP). Zezwól na 8790/tcp tylko wtedy, gdy serwujesz strony na porcie.
- Trzymaj Grafanę na interfejsie loopback i łącz się z nią przez tunel SSH.
- Nigdy nie wystawiaj supervisora (8788), wewnętrznego portu API (8787) ani Postgresa do internetu.
- Porty opublikowane przez Dockera omijają niektóre zapory hosta (na przykład ufw). Sprawdź z innej maszyny, że odpowiadają tylko porty wymienione wyżej.

### Inne kontrole

- Serwuj strony z ich własnej domeny, aby strony botów nigdy nie dzieliły origin z Casama. Zobacz [Strony](/self-hosting/configuration#core-and-urls).
- Włącz potwierdzanie e-mailem i skonfiguruj [SMTP](/self-hosting/configuration#email).
- Ogranicz, kto może się zarejestrować, przez `DISABLE_SIGNUP` lub [listę dozwolonych rejestracji](/self-hosting/configuration#sign-ups-and-allowlists).
- Skonfiguruj [szyfrowane kopie zapasowe](/self-hosting/operations#back-up-your-server) i kopiuj je poza maszynę.
- Rozważ [szyfrowanie danych w spoczynku](/self-hosting/configuration#encryption-keys) dla treści przestrzeni roboczej.
- Ustaw `COMPUTER_HOST_MEMORY_GB` na wartość, którą maszyna jest w stanie obsłużyć. Zobacz [Pojemność serwera](/self-hosting/operations#server-capacity).

## Nie w tym wydaniu

Wykres Helm dla Kubernetesa jest planowany na późniejsze wydanie. Na razie instalacja serwera opiera się na Docker Compose.

## Powiązane

- [Własny serwer](/self-hosting/)
- [Licencje](/self-hosting/licenses)
- [Aktualizacje i cofanie](/self-hosting/updates)
- [Konfiguracja](/self-hosting/configuration)
- [Operacje](/self-hosting/operations)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
