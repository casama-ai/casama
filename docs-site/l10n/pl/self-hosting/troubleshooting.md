# Rozwiązywanie problemów

Problemy, na jakie możesz natrafić, prowadząc własny serwer Casama, każdy opisany jako objaw, przyczyna i rozwiązanie. Większość zaczyna się od tych samych dwóch poleceń:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Właściciele instancji mogą też sprawdzić stan każdej usługi w Ustawieniach → konsola administratora.

## Licencja

### „license_required”

**Przyczyna:** Serwer nie ma jeszcze licencji, więc działa w trybie konfiguracji.

**Rozwiązanie:** Zaloguj się kontem Casama w aplikacji połączonej z serwerem, aby dostać licencję osobistą, albo wpisz klucz biznesowy. Na serwerze uruchom `casama selfhost license personal`, aby dostać osobistą. Zobacz [Licencje](/self-hosting/licenses).

### „license_expired”

**Przyczyna:** Licencja wygasła ponad 14 dni temu, więc nowe uruchomienia botów są zatrzymane. Twoje dane nadal można odczytać, wyeksportować i zapisać w kopii zapasowej.

**Rozwiązanie:** Upewnij się, że serwer ma dostęp do `api.casama.ai`, aby klucz osobisty lub próbny mógł się odnowić, albo wpisz nowy klucz.

### „license_seats”

**Przyczyna:** Dodanie kolejnego członka wymaga więcej stanowisk. Licencja osobista obejmuje jednego członka.

**Rozwiązanie:** Zdobądź [licencję biznesową](/self-hosting/licenses#business) z odpowiednią liczbą stanowisk albo usuń członka.

### Licencja przestała się odnawiać

**Przyczyna:** Serwer nie ma dostępu do `api.casama.ai` albo licencja została przeniesiona: licencję osobistą pobrano po zalogowaniu na innym komputerze.

**Rozwiązanie:** Sprawdź ruch wychodzący HTTPS. Aby znów używać tego serwera, pobierz na nim licencję osobistą; wróci na to miejsce.

## Instalacja

### „Docker is not running (or this user cannot use it)”

**Przyczyna:** Demon Dockera nie działa albo twój użytkownik nie ma do niego dostępu.

**Rozwiązanie:** Uruchom Dockera (`sudo systemctl start docker` albo otwórz Docker Desktop). W systemie Linux dodaj swojego użytkownika do grupy `docker` (`sudo usermod -aG docker $USER`), wyloguj się i zaloguj ponownie, a potem uruchom `docker info`, aby sprawdzić.

**W kreatorze w aplikacji na Maca** (Skonfiguruj Casama na tym Macu) krok z Dockerem czeka, aż `docker info` odpowie. Jeśli czeka dłużej niż minutę:

- Poszukaj wieloryba Dockera na pasku menu. Docker będzie gotowy, gdy wieloryb przestanie się ruszać.
- Jeśli Docker pokaże okno z prośbą o akceptację warunków, najpierw to dokończ. Logowanie do Dockera jest opcjonalne.
- Uruchom `docker info` w Terminalu. Jeśli wypisze wersję serwera, naciśnij w aplikacji **Sprawdź ponownie**. Jeśli wypisze błąd, zamknij Dockera z jego menu, otwórz go ponownie i poczekaj na wieloryba.
- OrbStack i Colima też działają: uruchom je i upewnij się, że `docker info` odpowiada.

### „Docker Compose v2 is needed”

**Przyczyna:** Zainstalowano tylko stare `docker-compose` (v1) albo żadnego Compose.

**Rozwiązanie:** Zainstaluj wtyczkę Docker Compose, aby działało `docker compose version`, a potem uruchom instalator ponownie.

### „Couldn't pull the images”

**Przyczyna:** Brak dostępu do internetu albo rejestr ograniczył anonimowe pobieranie. Obrazy Supabase pochodzą z `public.ecr.aws`, które pozwala tylko na kilka anonimowych pobrań naraz. Instalator pobiera już po dwa naraz i ponawia pięć razy.

**Rozwiązanie:** Poczekaj kilka minut i uruchom instalację ponownie. Obrazy, które zdążyły się pobrać, zostają.

### „Warning: less than 8 GB of memory”

**Przyczyna:** Maszyna ma mniej pamięci, niż Casama potrzebuje do kilku komputerów.

**Rozwiązanie:** Instalacja trwa dalej, ale komputery mogą się nie uruchamiać. Użyj większej maszyny, zmniejsz `COMPUTER_MEMORY_MB` albo uruchom komputery gdzie indziej (zobacz [Dostawcy komputerów](/self-hosting/computers)).

### „The API did not become ready”

**Przyczyna:** Coś w stosie nie uruchomiło się w ciągu trzech minut. Zwykle winne są: usługa `migrate`, Supabase Auth albo API, które się zawiesza przez złe ustawienie.

**Rozwiązanie:**

1. Sprawdź, które usługi nie działają: `casama selfhost status`.
2. Przeczytaj ich logi: `casama selfhost logs migrate api auth`.
3. Jeśli `api` loguje `Invalid environment: <NAME>: ...`, popraw to ustawienie w `.env` i uruchom `casama selfhost up`.
4. Jeśli `migrate` loguje `Auth/Realtime schemas did not appear`, zobacz następny wpis.

### Migracje czekają, a potem kończą się błędem „Auth/Realtime schemas did not appear”

**Przyczyna:** `migrate` czeka do czterech minut, aż Supabase Auth i Realtime utworzą swoje schematy bazy danych, zanim zastosuje migracje Casama. Jeśli Auth lub Realtime ciągle się zawiesza, schematy nigdy się nie pojawią.

**Rozwiązanie:** Przeczytaj `casama selfhost logs auth realtime` i napraw to, co zgłaszają (następny wpis opisuje najczęstszy przypadek). Potem uruchom `casama selfhost up`; `migrate` zadziała ponownie i zastosuje tylko migracje, których jeszcze nie zastosował (są śledzone w `public.casama_migrations`).

### Supabase Auth nie startuje

**Objaw:** `auth` restartuje się w kółko; logowanie kończy się błędem bramy.

**Przyczyna:** Zwykle jedna z tych:

- `SIGNUP_HOOK_URI` to zwykły adres `http://`. Supabase Auth przyjmuje tylko adresy hooków `https://` (zwykły http tylko dla localhost i `host.docker.internal`) i w przeciwnym razie odmawia startu, nawet gdy hook jest wyłączony.
- `SAML_PRIVATE_KEY` jest w formacie PKCS#8. Auth wymaga PKCS#1. Instalatory sprzed listopada 2026 zapisywały PKCS#8.

**Rozwiązanie:** Uruchom `./install.sh` ponownie: przekonwertuje klucz SAML i zostawi resztę `.env` w spokoju. Ustaw `SIGNUP_HOOK_URI` na pusty (instalator go wypełnia) albo na `https://<your domain>/hooks/auth/before-user-created`. Potem uruchom `casama selfhost up`.

### Uruchomiłem instalator ponownie z `--domain`, ale adres się nie zmienił

**Przyczyna:** Gdy `.env` istnieje, instalator go zachowuje. `--domain`, `--local` i `--http-port` działają tylko przy pierwszym uruchomieniu.

**Rozwiązanie:** Zmień ustawienia adresu w `.env` samodzielnie. Zobacz [Rdzeń i adresy URL](/self-hosting/configuration#core-and-urls).

### Caddy nie może uzyskać certyfikatu

**Objaw:** Przeglądarka pokazuje błąd TLS; `casama selfhost logs caddy` pokazuje błędy ACME.

**Przyczyna:** Domena nie wskazuje jeszcze na serwer albo porty 80 i 443 nie są dostępne z internetu.

**Rozwiązanie:** Sprawdź rekord DNS (`dig +short casama.example.com`) i zaporę, a potem uruchom `docker compose --env-file .env --env-file images.env restart caddy`. Za innym proxy, które kończy TLS, ustaw `CASAMA_SITE=:80` (zobacz [Za innym proxy](/self-hosting/configuration#behind-another-proxy)).

## Kontrole stanu

### Strona główna pokazuje „Casama is running”, ale aplikacja nie może się zalogować

**Przyczyna:** Ta informacja oznacza, że Caddy działa, ale aplikacja webowa nie jest zainstalowana; odpowiada tylko na stronę główną. Inne ścieżki pokazują prawdziwy stan.

**Rozwiązanie:** Sprawdź API bezpośrednio:

```sh
curl -i https://casama.example.com/readyz
```

`200` z `"status":"ok"` oznacza, że API i baza danych działają. `503` z `"degraded"` oznacza, że API nie może połączyć się z bazą: sprawdź `casama selfhost logs db api`. `502` z „Casama isn't ready yet” oznacza, że Caddy nie może połączyć się z tą usługą.

## Logowanie i e-mail

### E-maile z potwierdzeniem i logowaniem nie przychodzą

**Przyczyna:** Supabase Auth wysyła e-maile tylko przez SMTP, a nowy serwer go nie ma. Nowe konta są potwierdzane automatycznie (`EMAIL_AUTOCONFIRM=true`), więc hasła działają, ale linki do logowania, kody i resetowanie haseł przez e-mail – nie.

**Rozwiązanie:** Ustaw `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` i `SMTP_ADMIN_EMAIL` (zobacz [E-mail](/self-hosting/configuration#email)), a potem `casama selfhost up`. Problemy z dostarczaniem sprawdzisz w `casama selfhost logs auth`.

### Linki z e-maili otwierają stronę, która nie istnieje

**Przyczyna:** Starsze pliki compose budowały linki Auth jako `<address>/verify`, ale Auth jest serwowany pod `/auth/v1`. Albo linki prowadzą na adres API, a oczekujesz aplikacji webowej.

**Rozwiązanie:** Zaktualizuj: dołączony plik compose wysyła teraz linki na `<address>/auth/v1/verify`. Aby po otwarciu linku osoby trafiały do twojej aplikacji webowej, ustaw `AUTH_SITE_URL` na jej adres (zobacz [E-mail](/self-hosting/configuration#email)), a potem `casama selfhost up`.

### Zaproszenia pokazują kod zamiast wysyłać e-mail

**Przyczyna:** Nie ustawiono ani SMTP (`SMTP_HOST`), ani Resend (`RESEND_API_KEY`), więc Casama nie może wysyłać e-maili.

**Rozwiązanie:** Przekaż kod tej osobie albo ustaw SMTP (lub `RESEND_API_KEY`) i `EMAIL_FROM`, a potem uruchom ponownie.

### Każda rejestracja jest odrzucana z komunikatem „limited to approved email addresses”

**Przyczyna:** `SIGNUP_ALLOWED_EMAILS` nie zawiera tego adresu ani jego domeny. Jeśli nikt w ogóle nie może się zarejestrować, brakuje `AUTH_HOOK_SECRET` albo różni się między Auth a API; bez poprawnego sekretu lista dozwolonych odrzuca wszystkich.

**Rozwiązanie:** Sprawdź listę oraz czy ustawiono `SIGNUP_HOOK_ENABLED=true` i `AUTH_HOOK_SECRET=v1,whsec_...`, a potem `casama selfhost up`.

### Nikt nie ma konsoli administratora

**Przyczyna:** Właścicielem instancji jest pierwsze konto, chyba że ustawiono `INSTANCE_ADMIN_EMAILS`. Jeśli jest ustawione, właścicielami są tylko te adresy.

**Rozwiązanie:** Ustaw `INSTANCE_ADMIN_EMAILS=you@example.com` i uruchom `casama selfhost up`.

## Aplikacja nie łączy się z serwerem

### „Can't connect” w aplikacji lub CLI

**Przyczyna:** Aplikacja lub CLI wskazuje zły adres albo serwer jest niedostępny z tego urządzenia. Serwery z `--local` odpowiadają tylko na maszynie, na której działają; zainstaluj z `--lan`, aby łączyć się z nimi z innych urządzeń w twojej sieci (zobacz [Dostęp z sieci lokalnej](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Rozwiązanie:**

1. W aplikacji dotknij **Więcej opcji** → chip **Serwer** (albo **Użyj innego serwera**) i sprawdź adres, razem z `https://`.
2. W CLI sprawdź `casama config` i ustaw adres przez `casama config --api-url <address>`.
3. Na urządzeniu otwórz w przeglądarce `<address>/healthz`. Powinno zwrócić `{"status":"ok"}`.

### Aplikacja webowa w innej domenie dostaje błędy CORS

**Przyczyna:** Na produkcji API zezwala na wywołania z przeglądarki tylko z własnego publicznego adresu i z origin podanych w `CORS_ORIGINS`.

**Rozwiązanie:** Dodaj origin aplikacji webowej, na przykład `CORS_ORIGINS=https://app.example.com`, a potem `casama selfhost up`. Aplikacje natywne i CLI tego nie potrzebują.

### Linki do stron botów wskazują na `localhost:8790`

**Przyczyna:** Strony są serwowane z własnego origin, a `CASAMA_PAGES_URL` domyślnie ma wartość `http://localhost:8790`.

**Rozwiązanie:** Daj stronom własną domenę przez `CASAMA_PAGES_SITE` i `CASAMA_PAGES_URL` (zobacz [Rdzeń i adresy URL](/self-hosting/configuration#core-and-urls)).

### Połączenia OAuth, hostowany MCP lub wywołania agent-do-agenta zwracają 502 albo aplikację webową

**Przyczyna:** Caddy przekazuje do API tylko ścieżki z dopasowania `@api` w pliku `Caddyfile` w folderze instalacji; wszystko inne trafia do aplikacji webowej. Starsze pliki Caddyfile pomijały część z `/oauth/*` (adres przekierowania dla połączeń aplikacji), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` i `/telephony/*`.

**Rozwiązanie:** Zaktualizuj (`casama selfhost update`) albo samodzielnie dodaj brakujące ścieżki do dopasowania `@api`, na przykład `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Potem zrestartuj Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Żądania bez logowania dostają „rate_limited” za tunelem

**Przyczyna:** Za tunelem na tej samej maszynie (na przykład Cloudflare Tunnel) każde żądanie dociera do Caddy z adresu tunelu, więc wszyscy niezalogowani wywołujący dzielą jeden limit.

**Rozwiązanie:** Ustaw `TRUSTED_CLIENT_IP_HEADER` na nagłówek z prawdziwym adresem wywołującego (`cf-connecting-ip` dla Cloudflare), a potem `casama selfhost up`.

## Komputery

### Boty mówią, że nie mają komputera

**Przyczyna:** API lub worker nie może połączyć się z supervisorem albo ten nie jest skonfigurowany. Konsola administratora pokazuje „Sandbox supervisor: Not configured” lub zły stan.

**Rozwiązanie:** Sprawdź `casama selfhost logs supervisor`. Supervisor odmawia startu bez `SUPERVISOR_TOKEN` (min. 16 znaków), `COMPUTER_TOKEN_SECRET` i `EGRESS_CONTROL_TOKEN`; uruchom ponownie `./install.sh`, aby dodać brakujące wygenerowane ustawienia. Jeśli loguje `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, dodaj ustawienia tego dostawcy albo usuń `DEFAULT_PROVIDER`.

### Komputer się nie uruchamia

**Przyczyna:** Najczęstsze:

- Brakuje obrazu komputera. Instalacja pobiera obraz w trybie bez pulpitu; obraz z pulpitem tylko z `--with-desktop`.
- Ustawiono `SANDBOX_RUNTIME=runsc`, ale gVisor nie jest zainstalowany ani zarejestrowany w Dockerze.
- Hostowi zabrakło pamięci lub miejsca na dysku.

**Rozwiązanie:**

1. Sprawdź obrazy: `docker images | grep computer-`. Obraz z pulpitem pobierzesz przez `./install.sh --with-desktop`.
2. Sprawdź `docker info | grep -i runsc`. Jeśli go brakuje, ustaw `SANDBOX_RUNTIME=` (puste) i uruchom `casama selfhost up` albo zainstaluj gVisor.
3. Sprawdź `free -h` i `df -h` oraz logi supervisora.

### „The computer could not be reached”

**Przyczyna:** API odpowiada `503` z `computer_unavailable`, gdy nie może połączyć się z komputerem, na przykład gdy ten się zatrzymuje, restartuje lub budzi albo gdy supervisor nie działa. Komputer osobisty, którego aplikacja na pulpicie nie jest połączona, odpowiada zamiast tego `409` z `device_offline`.

**Rozwiązanie:** Poczekaj chwilę i spróbuj ponownie. Jeśli problem wraca, sprawdź `casama selfhost logs supervisor` i `docker ps --filter name=casama-c-`.

### Komputer nie może połączyć się ze stroną internetową

**Przyczyna:** Proxy ruchu wychodzącego blokuje adresy prywatne, loopback, link-local, CGNAT i zarezerwowane oraz wszystko z `EGRESS_BLOCKED_CIDRS`. Ruch inny niż HTTP (na przykład SSH) nie ma drogi na zewnątrz.

**Rozwiązanie:** Sprawdź `casama selfhost logs egress`, który zapisuje każde odrzucone połączenie. Usługi w twojej sieci lokalnej celowo nie są dostępne z komputerów; `OUTBOUND_ALLOW_CIDRS` dotyczy tylko API i workera.

### Boty nie mogą połączyć się z Ollamą ani inną usługą w mojej sieci

**Przyczyna:** Wywołania wychodzące serwera blokują adresy prywatne, dopóki ich nie dopuścisz. W systemie Linux `host.docker.internal` domyślnie nie rozwiązuje się wewnątrz kontenerów.

**Rozwiązanie:** Ustaw `OUTBOUND_ALLOW_CIDRS` na swoją sieć (na przykład `192.168.1.0/24`), uruchom `casama selfhost up` i użyj adresu hosta w sieci lokalnej jako bazowego adresu URL w danych logowania.

### Serwery wtyczek nie uruchamiają się na komputerze

**Objaw:** Instalacja wtyczki z lokalnymi serwerami (stdio) kończy się błędem albo jej narzędzia nigdy się nie pojawiają.

**Przyczyna:** Serwery wtyczek działają wewnątrz komputera bota i uruchamia je `computerd`. Komputer, który nadal ma obraz sprzed aktualizacji, ma starszy `computerd`, który ich nie obsłuży. Ten sam problem mają hostowane szablony i migawki zbudowane ze starszych obrazów.

**Rozwiązanie:** Uruchom `casama selfhost update`, aby obrazy komputerów pasowały do serwera, a potem pozwól komputerowi zasnąć i się obudzić albo zrestartuj go z aplikacji. Dla hostowanych dostawców zbuduj szablony lub migawki od nowa z nowych obrazów.

### Wiele starych kontenerów komputerów nadal działa

**Przyczyna:** Supervisor tworzy komputery poza Compose, więc `casama selfhost down` ich nie zatrzymuje. Worker zatrzymuje bezczynne komputery po 5 minutach, ale tylko gdy sam działa.

**Rozwiązanie:** Uruchom stos ponownie przez `casama selfhost up`. Aby je zobaczyć: `docker ps --filter name=casama-c-`.

## Podgląd na żywo

### Podgląd na żywo wisi na „łączeniu”

**Przyczyna:** Widzowie docierają do ekranu komputera tylko przez przekaźnik TURN na porcie 3478. Zwykle blokuje go zapora albo `TURN_PUBLIC_HOST` wskazuje host, do którego widzowie nie mają dostępu (na przykład `localhost` na serwerze).

**Rozwiązanie:**

1. Otwórz 3478, UDP i TCP, w zaporze serwera i we wszystkich grupach zabezpieczeń w chmurze.
2. Sprawdź, czy `TURN_PUBLIC_HOST` w `.env` wskazuje na serwer z urządzenia osoby oglądającej.
3. Sprawdź wiersz „Live view relay” w konsoli administratora oraz `casama selfhost logs turn`.
4. Upewnij się, że komputer używa obrazu z pulpitem.

W sieciach blokujących zarówno UDP, jak i port 3478 podgląd na żywo nie zadziała: dołączony przekaźnik nie obsługuje TLS na 5349. W przypadku hostowanych dostawców przekaźnik musi być dostępny z internetu.

### Poza domem podgląd na żywo pokazuje zrzuty ekranu

**Przyczyna:** Serwer działa na twoim własnym komputerze, a łączysz się z nim przez jego adres Casama Link. Przekaźnik serwera jest za twoim routerem, więc obraz na żywo poza domem idzie przez przekaźnik w Casama Cloud, który jest w planie Plus i wyższych. Bez niego widzisz ekran mniej więcej raz na sekundę.

**Rozwiązanie:**

1. Uruchom `casama selfhost remote status` albo otwórz **Ustawienia → Casama Link**. Zobaczysz tam, czy podgląd na żywo poza komputerem jest w cenie.
2. Jeśli jest w cenie, a nadal widzisz zrzuty ekranu, zrestartuj stos raz (`casama selfhost up`), aby kontener `turn` zaczął przekazywać ruch do przekaźnika, i sprawdź `casama selfhost logs turn` pod kątem „forwarding port 3479”.
3. Komputer bota, który już transmitował obraz, jest restartowany z przekaźnikiem przy pierwszym oglądaniu spoza domu. Zamknij podgląd na żywo i otwórz go ponownie.

## Zdalny dostęp (Casama Link)

Zacznij od:

```sh
casama selfhost remote status
```

Sprawdza drogę żądania z telefonu od końca: zapis twojego serwera w Casama Cloud, `connector` na twoim komputerze i adres widziany z zewnątrz. Ekran Casama Link w aplikacji pokazuje to samo, z przyciskiem **Sprawdź ponownie**.

### „Create your account on this server first”

**Przyczyna:** Zdalny dostęp zamyka rejestrację, a dopóki nie ma konta, pierwsza osoba, która się zarejestruje, zostaje właścicielem serwera.

**Rozwiązanie:** Otwórz aplikację na komputerze, zarejestruj się na swoim serwerze, a potem włącz zdalny dostęp.

### „The server isn't running”

**Przyczyna:** `remote on` najpierw sprawdza konta serwera w jego bazie danych, a stos nie działa.

**Rozwiązanie:** `casama selfhost up`, a potem spróbuj ponownie.

### „This server already has a public address”

**Przyczyna:** `CASAMA_PUBLIC_URL` serwera to adres `https://`, który nie należy do tej maszyny: domena albo twój własny tunel. Adresy z Casama Link są dla serwerów, które go nie mają.

**Rozwiązanie:** Aby się połączyć, nie musisz nic robić. Aby dostawać powiadomienia w aplikacjach ze sklepów, uruchom `casama selfhost remote link`.

### „This Casama Cloud does not give out addresses”

**Przyczyna:** Casama Cloud, z którym łączy się serwer (`CASAMA_CLOUD_URL`, `--cloud` albo `https://api.casama.ai`), nie obsługuje adresów Casama Link.

**Rozwiązanie:** Sprawdź podany adres. Własny Casama Cloud wymaga ustawień `CASAMA_LINK_*` wymienionych w [Ustawienia używane tylko przez Casama Cloud](/self-hosting/configuration#settings-only-casama-cloud-uses).

### „This server's Casama Cloud key can't hold an address”

**Przyczyna:** `CASAMA_CLOUD_KEY` to klucz do komputerów w chmurze i kredytów, utworzony na ekranie Rozliczenia w Casama Cloud. Nie ma zakresu `remote_access`.

**Rozwiązanie:** Uruchom `casama selfhost remote on --relink`, aby dostać połączony klucz. Zastępuje on stary klucz, więc jeśli chcesz zachować także komputery w chmurze i kredyty, użyj jednego klucza ze wszystkimi czterema zakresami. Zobacz [Jeden klucz na serwer](/self-hosting/casama-link-cloud#_2-configure-your-server).

### „That code ran out before it was approved”

**Przyczyna:** Kod połączenia działa przez 15 minut.

**Rozwiązanie:** Uruchom polecenie ponownie (albo ponownie wybierz **Użyj na telefonie**) i zatwierdź nowy kod. Może to zrobić tylko właściciel lub administrator przestrzeni roboczej w Casama Cloud.

### „Your plan connects 1 server”

**Przyczyna:** W przestrzeni roboczej w Casama Cloud jest już tyle połączonych serwerów, ile pozwala jej plan.

**Rozwiązanie:** Usuń serwer, którego już nie używasz, z tej przestrzeni roboczej (**Ustawienia → Rozliczenia**, potem **Opłaty według serwerów, serwery i klucze Casama Link**, potem **Połączone serwery**) albo połącz ten serwer z inną przestrzenią roboczą przez `casama selfhost remote on --relink`.

### Konektor nie jest połączony

**Objaw:** „The address is set up, but this server's connector hasn't reached it yet” albo aplikacja pokazuje „This network blocks the connection.”

**Przyczyna:** Kontener `connector` łączy się z Cloudflare przez wychodzący port 7844, TCP i UDP. VPN, sieć firmowa lub restrykcyjna zapora często go blokują.

**Rozwiązanie:**

1. `casama selfhost logs connector` pokazuje, co próbował zrobić.
2. Wyłącz VPN albo zezwól na ruch wychodzący na 7844 i poczekaj minutę.
3. Jeśli logi mówią, że czeka na sekret tunelu, poszukaj w `casama selfhost logs api` wierszy `casama link:`. API pobiera sekret z Casama Cloud przy starcie i sprawdza go co godzinę.

### „The connector isn't running”

**Przyczyna:** Brakuje kontenera `connector`, zwykle dlatego że stos uruchomiono bez profilu `link`.

**Rozwiązanie:** Uruchom go przez `casama selfhost up` (który dodaje profil, gdy zdalny dostęp jest włączony) albo ponownie uruchom `./install.sh`. Przy zwykłym Compose dodaj `--profile link`.

### Konektor jest połączony, ale adres nie odpowiada

**Przyczyna:** Nowy adres może potrzebować minuty. Potem zwykle to Caddy albo API nie działa.

**Rozwiązanie:** `casama selfhost status`, a potem `casama selfhost logs caddy api`.

### „This server's address changed”

**Przyczyna:** Casama Cloud nadało serwerowi inny adres niż ten w jego `.env`. Serwer nie uruchomi tunelu dla adresu, którego nie używają jego linki logowania i webhooki.

**Rozwiązanie:** Uruchom `casama selfhost remote on` ponownie, aby stos został skonfigurowany z nowym adresem.

### Telefon pokazuje „Your server is offline” albo „Can't reach your Casama server”

**Przyczyna:** „Your server is offline” oznacza, że Cloudflare odpowiedziało, ale komputer za tym adresem nie: jest uśpiony, wyłączony lub bez internetu albo stos nie działa. „Can't reach your Casama server” oznacza, że nic nie odpowiedziało, często dlatego że sam telefon jest offline.

**Rozwiązanie:** Obudź komputer i sprawdź `casama selfhost status`. Aplikacja sprawdza ponownie co 10 sekund i łączy się sama. Na Macu włącz **Nie usypiaj tego Maca przy zasilaniu** na ekranie Casama Link.

### Aplikacja na komputerze wylogowała mnie po włączeniu

**Przyczyna:** Aplikacja na komputerze, na którym działa serwer, powinna dalej używać adresu lokalnego. Wymaga to `CASAMA_LOCAL_URL` w `.env`, które ustawia `casama selfhost remote on`.

**Rozwiązanie:** Sprawdź, czy `CASAMA_LOCAL_URL` jest ustawione (na przykład `http://localhost:8080`) i czy serwerem w aplikacji jest ten adres, a nie publiczny.

### Powiadomienia nie docierają na telefon

**Przyczyna:** Do aplikacji ze sklepów docierają tylko połączone serwery i tylko wtedy, gdy serwer nie ma własnego klucza Firebase: `FCM_SERVICE_ACCOUNT` z innego projektu Firebase ich nie osiągnie. Serwer, którego klucz odrzuciło Casama Cloud, przestaje wysyłać tą drogą aż do restartu.

**Rozwiązanie:** Sprawdź ekran Casama Link: powiadomienia idą przez Casama Cloud, gdy jest tam oferowana opcja **Prywatne powiadomienia**. Wyczyść `FCM_SERVICE_ACCOUNT`, jeśli zawiera klucz z innego projektu, uruchom `casama selfhost up` i sprawdź w `casama selfhost logs worker` wiersze `push relay`.

### Casama Cloud wyłączyło zdalny dostęp

**Przyczyna:** Serwer został usunięty ze swojej przestrzeni roboczej, jego klucz został unieważniony albo adres zawieszono po zgłoszeniu.

**Rozwiązanie:** `casama selfhost remote status` podaje, o który przypadek chodzi. Usunięty lub unieważniony: uruchom `casama selfhost remote on --relink`. Zawieszony: napisz na `security@casama.ai`.

## Kopie zapasowe i przywracanie

### „age is not installed”

**Rozwiązanie:** Zainstaluj age (`apt install age` albo `brew install age`) na maszynie, na której działa kopia lub przywracanie.

### „This backup is encrypted; pass --identity with your age key file”

**Rozwiązanie:** Uruchom `casama selfhost restore <folder> --identity backup.key` z kluczem prywatnym pasującym do odbiorcy, któremu zaszyfrowano kopię. „age could not decrypt ... (wrong identity?)” oznacza, że klucz nie pasuje.

### `pg_restore` wypisuje wiele ostrzeżeń podczas przywracania

**Przyczyna:** Supabase jest właścicielem części obiektów bazy danych, których `pg_restore --clean` nie może usunąć ani utworzyć na nowo.

**Rozwiązanie:** Nie trzeba nic robić: dane zostały przywrócone. Sprawdź, logując się po ponownym uruchomieniu stosu.

### Po przywróceniu na nowej maszynie logowanie lub zaszyfrowana treść nie działają

**Przyczyna:** `restore` nie przywraca `.env`. Nowa instalacja wygenerowała nowe klucze, więc tokeny, sekret JWT lub `CONTENT_ENCRYPTION_KEY` nie pasują już do danych.

**Rozwiązanie:** Umieść plik `env` z kopii zapasowej jako `.env`, uruchom `./install.sh` (zachowuje ten plik), a potem przywróć ponownie. Zobacz [Przywracanie](/self-hosting/operations#restore).

### Po przywróceniu brakuje plików z Biblioteki

**Przyczyna:** `casama selfhost backup` nie archiwizuje woluminu `library`, a `restore` nie rozpakowuje `library.tar.gz` z zaplanowanego kontenera kopii zapasowych.

**Rozwiązanie:** Rozpakuj `library.tar.gz` do woluminu `library` samodzielnie, na przykład jednorazowym kontenerem, który go montuje. Zobacz [Kopia zapasowa serwera](/self-hosting/operations#back-up-your-server).

### „No install.sh in ...”

**Przyczyna:** Polecenia `casama selfhost` potrzebują folderu instalacji. Szukają w `--dir`, potem w `CASAMA_SELFHOST_DIR`, a potem w bieżącym katalogu.

**Rozwiązanie:** Podaj `--dir /path/to/casama` albo ustaw `CASAMA_SELFHOST_DIR`.

## Powiązane

- [Własny serwer](/self-hosting/)
- [Konfiguracja](/self-hosting/configuration)
- [Operacje](/self-hosting/operations)
- [Dostawcy komputerów](/self-hosting/computers)
- [FAQ](/faq)
