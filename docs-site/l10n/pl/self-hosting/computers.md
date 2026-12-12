# Dostawcy komputerów

Każdy bot może mieć własny komputer z systemem Linux: powłokę, pliki, przeglądarkę i, z obrazem pulpitu, ekran do oglądania na żywo. Nadzorca piaskownicy tworzy te komputery przez **dostawcę**. Domyślny dostawca uruchamia je jako kontenery Docker na twoim serwerze. Możesz też uruchamiać je na E2B, Daytona, Novita, Kubernetes, Incus, Boat lub Railway, w Casama Cloud przez Casama Link albo na własnych maszynach ludzi przez aplikację towarzyszącą na komputer.

Ta strona opisuje konfigurację i ustawienia każdego dostawcy, obrazy komputerów, proxy wyjściowe, przekaźnik TURN do podglądu na żywo i limity zasobów. O tym, co komputery robią dla botów, przeczytasz w [Komputery](/guide/computers).

## Jak dostawcy współpracują

API i worker rozmawiają z jednym nadzorcą (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Nadzorca trzyma magazyn obiektów i sekret, z którego wyprowadzane są tokeny każdego komputera, więc każdy dostawca działa wewnątrz niego:

- **Docker** działa na własnym hoście Dockera nadzorcy. Jest skonfigurowany, gdy jest domyślnym dostawcą.
- **Dostawcy hostowani** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) włącza się ustawieniami nadzorcy. Każdy uruchamia własny obraz komputera Casama z `computerd` w środku, więc pliki, polecenia, punkty przywracania, usypianie i budzenie oraz podgląd na żywo działają wszędzie tak samo.
- **Casama Cloud** (`casama-cloud`) konfiguruje się w API i workerze, nie w nadzorcy. Zobacz [Komputery Casama Link](#casama-link-computers).
- **Własne maszyny ludzi** (`local`) łączą się przez aplikację towarzyszącą na komputer. Jest domyślnie włączona (`LOCAL_COMPUTERS`). Zobacz [Aplikacja towarzysząca](/guide/companion).

Każdy komputer zapisuje swojego dostawcę w chwili utworzenia. `DEFAULT_PROVIDER` w nadzorcy decyduje, gdzie trafiają komputery proszące o domyślnego dostawcę (`docker`), a tak robią aplikacje. Komputer utworzony przez API może wskazać innego dostawcę w polu `provider`, o ile jest on skonfigurowany w nadzorcy.

::: warning Ustawienia trafiają do nadzorcy
Dołączony plik compose przekazuje usłudze `supervisor` tylko ustawienia Dockera. Żeby użyć dostawcy hostowanego, dodaj jego ustawienia do `services.supervisor.environment` w pliku compose w folderze instalacji (zobacz [Ustawienia zaawansowane](/self-hosting/configuration#advanced-settings)), a potem uruchom `casama selfhost up`.
:::

Żeby wysyłać każdy nowy komputer do dostawcy hostowanego, ustaw jego ustawienia i `DEFAULT_PROVIDER`, na przykład:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Przy hostowanym ustawieniu domyślnym nadzorca w ogóle nie konfiguruje Dockera, więc nie potrzebuje gniazda Dockera. Nadzorca odmawia startu, jeśli `DEFAULT_PROVIDER` wskazuje dostawcę, który nie jest skonfigurowany.

## Docker

Domyślny. Każdy komputer to kontener o nazwie `casama-c-<id>` z własnym wolumenem na `/home/casama` i własną wewnętrzną siecią Dockera. Nadzorca dołącza do tej sieci, żeby dotrzeć do `computerd`, proxy wyjściowe dołącza do niej, żeby dać komputerowi dostęp do internetu, a przekaźnik TURN dołącza do sieci komputerów z pulpitem na potrzeby podglądu na żywo.

Każdy kontener działa z:

- użytkownik `1000:1000`, system plików root tylko do odczytu i `/tmp` jako system plików w pamięci o rozmiarze 1 GB;
- wszystkie uprawnienia systemu Linux (capabilities) odebrane i `no-new-privileges`;
- CPU, pamięć (swap ograniczony do tej samej wartości) i limit 512 procesów;
- `HTTP_PROXY` i `HTTPS_PROXY` wskazujące na proxy wyjściowe, z danymi logowania każdego komputera.

### gVisor w systemie Linux

Z gVisor (`runsc`) każdy komputer dostaje jądro w przestrzeni użytkownika między sobą a hostem. Instalator ustawia `SANDBOX_RUNTIME=runsc` przy pierwszym uruchomieniu, gdy `docker info` wymienia `runsc`. Żeby dodać go później, zainstaluj gVisor, zarejestruj go w Dockerze, ustaw `SANDBOX_RUNTIME=runsc` w `.env` i uruchom `casama selfhost up`. Komputery przejmują go przy następnym starcie.

### Ustawienia Dockera

| Nazwa                      | Domyślnie w Compose                         | Co robi                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Ustawia instalator                    | Środowisko uruchomieniowe Dockera dla komputerów (`runsc` dla gVisor). Puste: domyślne Dockera.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` z `images.env` | Obraz komputerów bez pulpitu.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` z `images.env`  | Obraz komputerów z pulpitem.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Pamięć dla każdego nowego komputera.                                                |
| `COMPUTER_CPUS`           | `1` (niepRzekazywane przez Compose)             | Procesory (CPU) dla każdego nowego komputera.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | Procesory, których komputer może używać, gdy maszyna ma je wolne; gdy jest zajęta, udział każdego komputera nadal zależy od jego rozmiaru. Przeglądarka startuje około trzy razy szybciej pod gVisor z wartością 2. |
| `WARM_POOL_SIZE`          | `0`                                     | Uruchomione komputery bez pulpitu trzymane w gotowości. Zobacz [Skalowanie](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Gniazdo Dockera używane przez nadzorcę.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nazwa kontenera proxy wyjściowego.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | API sterujące proxy wyjściowego.                                              |
| `EGRESS_CONTROL_TOKEN`    | Wygenerowany                               | Token do API sterującego.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nazwa kontenera przekaźnika TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Nazwa własnego kontenera nadzorcy, żeby mógł dołączać do sieci komputerów.       |
| `COMPUTER_TOKEN_SECRET`   | Wygenerowany                               | Wyprowadza tokeny każdego komputera. Nie zmieniaj go na działającym serwerze.         |

Compose nazywa kontenery proxy wyjściowego, przekaźnika TURN i nadzorcy z prefiksem `CASAMA_CONTAINER_PREFIX` (domyślnie `casama-selfhost`), a kontenery, sieci i wolumeny komputerów botów też go używają (`NAME_PREFIX` w nadzorcy). Żeby uruchomić dwa stosy Casama na jednym hoście Dockera, nadaj drugiemu własny prefiks i własne porty w jego `.env`.

## E2B

Uruchamia komputery jako piaskownice E2B z szablonów zbudowanych z obrazów Casama.

1. Zbuduj szablony E2B z obrazu bez pulpitu (i z obrazu z pulpitem na potrzeby podglądu na żywo), z `computerd` jako poleceniem startowym. Nazwij je `casama-computer-headless` i `casama-computer-desktop` albo ustaw nazwy poniżej.
2. Dodaj ustawienia do nadzorcy i uruchom `casama selfhost up`.

| Nazwa                    | Domyślnie                     | Co robi                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (puste)                     | Włącza dostawcę.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Adres API E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Szablon dla komputerów bez pulpitu. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Szablon dla komputerów z pulpitem.  |

## Daytona

Uruchamia komputery z migawek Daytona zbudowanych z obrazów Casama.

| Nazwa                         | Domyślnie                         | Co robi                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (puste)                         | Włącza dostawcę.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Adres API Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (puste)                         | Twoja organizacja Daytona.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Migawka dla komputerów bez pulpitu. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Migawka dla komputerów z pulpitem.  |

## Novita

Novita Agent Sandbox jest zgodny z E2B: zbuduj szablony z obrazów tak jak dla E2B.

| Nazwa                       | Domyślnie                            | Co robi                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (puste)                            | Włącza dostawcę.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Adres API Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Szablon dla komputerów bez pulpitu. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Szablon dla komputerów z pulpitem.  |

## Dostawcy oparci na obrazach

Kubernetes, Incus, Boat i Railway uruchamiają obrazy komputerów bezpośrednio z rejestru. Mają wspólne dwa ustawienia:

| Nazwa                    | Domyślnie                                          | Co robi                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Obraz komputerów bez pulpitu.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Obraz komputerów z pulpitem.    |

Jeśli budujesz własne obrazy, wypchnij je do rejestru, z którego ci dostawcy mogą pobierać, i ustaw oba.

### Kubernetes

Jeden pod na komputer, tworzony w przestrzeni nazw przez API Kubernetes. Wewnątrz klastra nadzorca używa swojego konta usługi i łączy się z podami po IP; na zewnątrz używa proxy podów serwera API.

| Nazwa                     | Domyślnie                         | Co robi                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (puste)                         | Włącza dostawcę: przestrzeń nazw dla podów komputerów.             |
| `K8S_API_URL`            | Serwer API wewnątrz klastra       | Adres serwera API, gdy nadzorca działa poza klastrem.   |
| `K8S_TOKEN`              | Token konta usługi poda | Token typu bearer dla serwera API.                                    |
| `K8S_CA_FILE`            | CA konta usługi poda    | Plik certyfikatu CA dla serwera API.                             |
| `K8S_IMAGE_PULL_SECRET`  | (puste)                         | Sekret pobierania obrazów dla podów komputerów.                                |
| `K8S_RUNTIME_CLASS`      | (puste)                         | Klasa uruchomieniowa dla podów komputerów, na przykład gVisor lub Kata.        |

Nadzorca potrzebuje w tej przestrzeni nazw uprawnień `create`, `get`, `list` i `delete` do podów oraz dostępu do `pods/proxy`.

### Incus

Kontener na komputer, pobierany z rejestru OCI i osiągany pod adresem IPv4 instancji.

| Nazwa                      | Domyślnie             | Co robi                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (puste)             | Włącza dostawcę: adres API Incus, na przykład `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (puste)             | Token typu bearer. Albo użyj certyfikatu klienta:                          |
| `INCUS_CLIENT_CERT_FILE`  | (puste)             | Plik certyfikatu klienta.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (puste)             | Plik klucza klienta.                                                    |
| `INCUS_CA_FILE`           | (puste)             | Certyfikat CA dla serwera Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Rejestr, z którego pochodzą obrazy. Część `ghcr.io/` z nazw obrazów jest pomijana. |
| `INCUS_PROJECT`           | (puste)             | Projekt Incus.                                                       |

### Boat

Maszyna wirtualna na komputer. Boat nie uruchamia obrazów OCI, więc maszyna wirtualna uruchamia obraz komputera w Dockerze.

| Nazwa                        | Domyślnie                         | Co robi                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (puste)                         | Włącza dostawcę dla nadzorcy.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Adres API Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (puste)                         | Typ piaskownicy Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (puste)                         | Identyfikator klienta aplikacji OAuth Boat po stronie serwera (włącza logowanie jednym kliknięciem „Zaloguj się przez Boat”). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (puste)                         | Sekret klienta aplikacji OAuth Boat po stronie serwera (trzymany na serwerze API/workera).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Opcjonalne nadpisanie URI przekierowania zarejestrowanego w twojej aplikacji OAuth Boat.             |

Żeby włączyć **Zaloguj się przez Boat** w Ustawienia → Komputery → Dostawca piaskownicy, utwórz aplikację OAuth w Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` albo w panelu Boat w **OAuth apps**) i ustaw `BOAT_OAUTH_CLIENT_ID` i `BOAT_OAUTH_CLIENT_SECRET` na serwerach API i workera. Casama żąda tylko minimalnych zakresów, których potrzebuje (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) i sama odświeża tokeny dostępu.

### Railway

Usługa Railway na komputer, w jednym projekcie i środowisku, z domeną Railway na port.

| Nazwa                             | Domyślnie                         | Co robi                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (puste)                         | Token API Railway. Razem z dwoma następnymi włącza dostawcę dla nadzorcy.  |
| `RAILWAY_PROJECT_ID`             | (puste)                         | Projekt dla usług komputerów.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (puste)                         | Środowisko dla usług komputerów.                                               |
| `RAILWAY_TOKEN_KIND`             | (konto)                       | `project`, gdy `RAILWAY_TOKEN` jest tokenem projektu.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (puste)                         | Identyfikator klienta aplikacji OAuth Railway po stronie serwera (włącza „Zaloguj się przez Railway”).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (puste)                         | Sekret klienta aplikacji OAuth Railway po stronie serwera (trzymany na serwerze API/workera).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Opcjonalne nadpisanie URI przekierowania zarejestrowanego w twojej aplikacji OAuth Railway.             |

Żeby włączyć logowanie jednym kliknięciem **Zaloguj się przez Railway**, utwórz aplikację Web OAuth w ustawieniach przestrzeni roboczej Railway → **Developer → New OAuth App** z URI przekierowania `https://<your-api>/oauth/railway/callback` i ustaw `RAILWAY_OAUTH_CLIENT_ID` i `RAILWAY_OAUTH_CLIENT_SECRET`. Casama sama wykrywa wybrany projekt i jego środowisko `production`.

### DigitalOcean

| Nazwa                                | Domyślnie                             | Co robi                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (puste)                             | Identyfikator klienta aplikacji OAuth DigitalOcean po stronie serwera (włącza „Zaloguj się przez DigitalOcean”). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (puste)                             | Sekret klienta aplikacji OAuth DigitalOcean po stronie serwera (trzymany na serwerze API/workera). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Opcjonalne nadpisanie URI przekierowania zarejestrowanego w twojej aplikacji OAuth DigitalOcean.         |

### Co się zmienia u dostawców hostowanych

- **Dostęp do internetu.** Komputery hostowane używają własnej sieci dostawcy, więc blokowanie zakresów prywatnych przez proxy wyjściowe nie ma zastosowania.
- **Podgląd na żywo** wymaga, żeby przekaźnik TURN był osiągalny z internetu. Nadzorca przekazuje komputerom hostowanym `TURN_PUBLIC_HOST` i `TURN_PORT`.
- **Limity zasobów.** `COMPUTER_MEMORY_MB` i `COMPUTER_CPUS` dotyczą tylko Dockera. Dostawcy hostowani ustawiają CPU i pamięć tylko dla komputera z własnym rozmiarem; w przeciwnym razie obowiązują ustawienia domyślne dostawcy.
- **Pula gotowych komputerów** jest tylko dla Dockera.
- Archiwa przy usypianiu nadal trafiają do magazynu obiektów nadzorcy.

## Komputery Casama Link

Gdy w API i workerze ustawiono `CASAMA_CLOUD_URL` i `CASAMA_CLOUD_KEY`, komputery utworzone z dostawcą `casama-cloud` działają w Casama Cloud, a ich czas jest rozliczany na przestrzeń roboczą Casama Cloud, która utworzyła klucz. Klucz potrzebuje zakresu `computers`; klucz utworzony przez połączenie na potrzeby dostępu zdalnego go nie ma. Podgląd na żywo i terminale nie są dostępne dla tych komputerów. Zobacz [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud) i [Konfiguracja](/self-hosting/configuration#casama-link).

## Obrazy

Casama ma dwa obrazy komputerów, oba budowane z `infra/images/computer/`:

| Obraz                       | Zawartość                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, narzędzia powłoki, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf i Tesseract |
| `computer-desktop`          | Obraz bez pulpitu plus serwer X, menedżer okien, narzędzia ułatwień dostępu, edytor tekstu i streamer WebRTC Neko do podglądu na żywo |

Wydanie przypina oba obrazy w `images.env`, a budowane są z publicznego kodu źródłowego. Obraz z pulpitem pobierzesz opcją instalatora `--with-desktop`.

Żeby zbudować własne z publicznego repozytorium:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Oba budują się na x86-64 i ARM64. `computerd` nasłuchuje na porcie 7070; obraz bez pulpitu uruchamia go przez `CMD ["computerd"]`, a obraz z pulpitem przez `desktop-start`. Ustaw `COMPUTER_IMAGE_HEADLESS` i `COMPUTER_IMAGE_DESKTOP`, żeby ich użyć.

Aktualizacja przynosi nowe obrazy. Komputer przechodzi na nowy obraz przy następnym uśpieniu i obudzeniu. Dla dostawców hostowanych przebuduj też swoje szablony, migawki lub obrazy w rejestrze.

## Proxy wyjściowe

Usługa `egress` to jedyna droga komputerów Dockera do internetu. To proxy przekazujące HTTP (zwykłe żądania i `CONNECT`):

- Każdy komputer uwierzytelnia się własnymi danymi logowania, więc proxy wie, który komputer nawiązał które połączenie.
- Samo rozwiązuje nazwy hostów i odmawia, jeśli którykolwiek adres jest prywatny, pętli zwrotnej, link-local (metadane chmury), CGNAT, multicast lub zarezerwowany, w tym IPv6 mapowany z IPv4. Dopiero potem łączy się z adresem, który sprawdziło, co udaremnia DNS rebinding.
- Ruch inny niż HTTP, taki jak SSH, nie ma drogi na zewnątrz.
- `EGRESS_BLOCKED_CIDRS` w usłudze `egress` dodaje kolejne zakresy do zablokowania.
- `EGRESS_ABUSE=on` odmawia też połączeń z portami poczty wychodzącej i ruchu kopania kryptowalut oraz to zgłasza. Na serwerach hostowanych samodzielnie jest domyślnie wyłączone.

Komputery nie mają dostępu do twojej sieci LAN przez proxy. `OUTBOUND_ALLOW_CIDRS` pozwala API i workerowi sięgać do usług w LAN, nie komputerom.

## TURN do podglądu na żywo

Podgląd na żywo przesyła obraz ekranu komputera z pulpitem przez WebRTC za pośrednictwem usługi `turn` (coturn). Oglądający zawsze używają przekaźnika; media płyną oglądający ↔ przekaźnik ↔ komputer, więc komputer nigdy nie jest osiągalny z zewnątrz. Przekaźnik odrzuca każdy adres peera poza swoim własnym, więc nie da się go użyć do dotarcia do innych hostów.

1. Pobierz obraz z pulpitem (`./install.sh --with-desktop`).
2. Otwórz na serwerze port 3478, UDP i TCP. Compose publikuje oba.
3. Upewnij się, że `TURN_PUBLIC_HOST` to nazwa, którą oglądający potrafią rozwiązać na serwer. Instalator ustawia go na twoją domenę albo `localhost` dla `--local`.

Streamer startuje z pierwszym oglądającym i zatrzymuje się 60 sekund po wyjściu ostatniego (`STREAM_IDLE_STOP_MS` w nadzorcy). Dane logowania są krótkotrwałe i wyprowadzane z `TURN_SECRET`. Dołączony przekaźnik nie obsługuje TLS (`turns:` na 5349), więc oglądający w sieciach blokujących UDP i port 3478 nie mogą się połączyć.

Gdy dostęp zdalny Casama Link jest włączony, oglądający spoza komputera serwera nie dotrą do tego przekaźnika. Dostają dane logowania do przekaźnika Casama Cloud, a kontener `turn` przekazuje do niego jeden dodatkowy port (3479, niepublikowany), żeby komputery botów mogły go osiągnąć bez żadnej innej drogi na zewnątrz. Zobacz [Podgląd na żywo poza komputerem](/self-hosting/remote-access#live-view-away-from-the-computer).

## Limity zasobów

| Limit              | Domyślnie w Dockerze                    | Ustawiane przez                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Pamięć             | 2048 MB (swap ograniczony tak samo)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (dodaj do Compose)          |
| CPU, gdy wolne    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Procesy          | 512                               | Stałe                                        |
| `/tmp`             | 1 GB w pamięci                    | Stałe                                        |
| Pamięć współdzielona      | 512 MB                            | Stałe                                        |
| Bezczynność przed uśpieniem  | 5 minut                         | Stałe                                        |

Foldery domowe są na wolumenie Dockera dla każdego komputera, bez własnego limitu rozmiaru; pilnuj zajętości dysku na hoście. Komputery zespołu mają jeden ekran, więc administrator przestrzeni roboczej ustawia, ile botów może jednocześnie używać narzędzi pulpitu, z menu komputera zespołu (**Użytkownicy pulpitu naraz**).

## Powiązane

- [Komputery](/guide/computers)
- [Komputery w chmurze i kredyty](/self-hosting/casama-link-cloud)
- [Aplikacja towarzysząca](/guide/companion)
- [Konfiguracja](/self-hosting/configuration)
- [Obsługa](/self-hosting/operations)
- [Rozwiązywanie problemów](/self-hosting/troubleshooting)
