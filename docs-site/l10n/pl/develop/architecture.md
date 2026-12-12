---
description: "Jak zbudowana jest Casama: mapa repozytorium, droga jednej wiadomości czatu od aplikacji do komputera bota i z powrotem oraz miejsca, w których przebiegają granice bezpieczeństwa."
---

# Jak zbudowana jest Casama

Ta strona jest dla osób, które chcą czytać lub zmieniać kod Casama. Opisuje repozytorium, prowadzi jedną wiadomość czatu od aplikacji do komputera i z powrotem oraz pokazuje, gdzie leżą granice bezpieczeństwa. Aby przygotować maszynę deweloperską, zobacz [Współtwórz Casama](/develop/contributing).

## Elementy

Serwer Casama to niewielki zestaw usług wokół jednej bazy Postgres:

| Usługa                   | Co robi                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | API HTTP pod `/v1`, strumień uruchomień na żywo, przychodzące webhooki, A2A i hostowany serwer MCP |
| **Worker**                | Uruchamia boty: każde uruchomienie to trwały przepływ pracy, który przetrwa awarię lub restart                      |
| **Supabase**              | Postgres, Auth, Realtime i Vault. Każda tabela ma zabezpieczenia na poziomie wierszy                          |
| **Supervisor**            | Uruchamia, zatrzymuje i obsługuje komputery. To jedyna usługa z dostępem do gniazda Dockera             |
| **Komputery**             | Jeden kontener na komputer, z `computerd` w środku                                             |
| **Proxy ruchu wychodzącego**          | Droga każdego komputera do internetu. Blokuje adresy prywatne                               |
| **Przekaźnik TURN**            | Przenosi podgląd na żywo komputera z pulpitem                                                     |
| **Serwer stron**          | Serwuje strony tworzone przez boty, z ich własnego origin                                                   |

API i worker to jedna baza kodu TypeScript. `MODE=api` obsługuje HTTP, a `MODE=worker` uruchamia przepływy pracy. Casama Cloud uruchamia źródła TypeScript bezpośrednio w Node.js. Obrazy dla własnego serwera zawierają ten sam kod, spakowany i zminimalizowany.

Plik compose wydania dla własnego serwera dodaje kilka opcjonalnych usług: `connector` dla [zdalnego dostępu](/self-hosting/remote-access), `backup`, SearXNG do wyszukiwania w internecie, renderer PDF, Caddy dla HTTPS oraz Prometheusa i Grafanę do monitoringu.

## Mapa repozytorium

| Folder                  | Co zawiera                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | API (`src/api`, z trasami zegarka w `src/api/routes/watch.ts`) i worker (`src/worker`), rozliczenia, Casama Link (`src/link`) oraz serwer stron (`src/pages`) |
| `apps/supervisor`       | API HTTP supervisora i proxy terminala                                                                       |
| `packages/contracts`    | Każda trasa i schemat (Zod), także te dla zegarka (`src/watch.ts`, `src/routes/watch.ts`). Z nich generowane są dokument OpenAPI i klient Dart |
| `packages/agent`        | Środowisko wykonawcze agenta: pętla uruchomienia, budowanie kontekstu, pamięć, narzędzia, brama modeli i integracje; proste słowa i migawki zegarka (`src/watch.ts`) |
| `packages/db`           | Schemat Drizzle pobrany z migracji, klient bazy danych, `withUserSession` i pomocnicy testowi           |
| `packages/domain`       | Czysta logika bez wejścia/wyjścia: role, zatwierdzenia, budżety, limity i to, jakie ryzyka może dopuścić zegarek (`src/watch.ts`)     |
| `packages/formats`      | Formaty dla twórców i ich kontrole: umiejętności, Agent Plugins, paczki, karty wtyczek i karty na żywo, dokumenty galerii, obrazy botów (Apache-2.0) |
| `packages/safety`       | Reguły bezpieczeństwa: zatwierdzenia, reguły działań, czego bot nigdy nie może robić na stronach internetowych, role, godziny ciszy, ukrywanie sekretów |
| `packages/sandbox`      | Interfejs dostawcy komputerów, dostawca Docker, klient `computerd` i magazyny obiektów                    |
| `packages/mcp`          | `@casama/mcp`, serwer MCP, który pozwala narzędziom programistycznym sterować twoimi botami                                               |
| `packages/plugin-check` | `casama-plugin-check`, sprawdzanie wtyczek, uruchamiane też jako GitHub Action                                              |
| `packages/evals`        | Oceny agentów i ich zadania                                                                                  |
| `packages/observability`| Logowanie, OpenTelemetry i raportowanie błędów                                                                         |
| `client`                | Aplikacja Flutter na iOS, Androida, macOS, Windows, system Linux i do sieci                                                |
| `client/ios/CasamaWatch` | Aplikacja na Apple Watch (SwiftUI, watchOS 26). Obok niej `CasamaWatchWidgets` zawiera komplikacje, widżety Inteligentnego stosu i kontrolki; `Shared` zawiera to, czego używają obie (klient API, modele, magazyn kluczy, słowa) |
| `client/wear`           | Aplikacja na Wear OS: własny projekt Gradle, więc buildy telefonu nigdy jej nie budują. Ekrany Compose, kafelki, komplikacje, powiadomienia |
| `client/lib/features/watch` | Strona telefonu w obsłudze zegarków: most, który loguje zegarek, oraz Ustawienia → Zegarek                           |
| `dart/casama_api`       | Wygenerowany klient REST w Dart. Nie edytuj go ręcznie                                                              |
| `dart/casama_sdk`       | [SDK Dart](/develop/sdk): logowanie, typowane zdarzenia uruchomień, śledzenie uruchomień na żywo                                         |
| `dart/cli`              | [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | Agent wewnątrz każdego komputera oraz na twojej własnej maszynie w trybie towarzyszącym aplikacji na pulpicie                                 |
| `supabase`              | Migracje (źródło prawdy o schemacie) i testy pgTAP w `supabase/tests`. Klucze zegarka są w `20270207100001_watch_keys.sql` |
| `infra`                 | Pliki compose, obrazy komputerów, proxy ruchu wychodzącego, TURN, konektor zdalnego dostępu, kopie zapasowe, Helm, monitoring    |
| `ee`                    | Funkcje dla przedsiębiorstw na osobnej licencji: eksport dziennika audytu i jednokrotne logowanie SAML                            |
| `skills`                | Umiejętności dołączone do każdego serwera                                                                               |
| `gallery`               | Witryna galerii: motywy, tapety, umiejętności, aplikacje, boty startowe, pomysły na rutyny i wtyczki                       |
| `site`                  | Strona internetowa casama.ai                                                                                              |
| `link-site`             | Własna strona casama.link: czym jest adres Casama Link i jak go zgłosić (D-317)                              |
| `docs-site`             | Ta dokumentacja (VitePress)                                                                                             |
| `deploy`                | Szablony wdrożenia jednym kliknięciem dla platform hostingowych                                                                   |
| `examples`              | Przykładowa wtyczka i przykładowa aplikacja SDK                                                                               |
| `scripts`               | Skrypty do tworzenia, testów i pakowania. Dla aplikacji na zegarki: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Zapiski projektu: notatki o architekturze i dziennik decyzji                                                          |

## Jedna wiadomość czatu, od początku do końca

1. **Aplikacja ją wysyła.** Aplikacja wywołuje `POST /v1/conversations/{id}/messages`. Proste odczyty i edycje idą prosto do Supabase pod zabezpieczeniami na poziomie wierszy; wszystko, co wykonuje pracę, idzie przez API.
2. **API ją zapisuje.** W sesji bazy danych danej osoby API zapisuje wiadomość, tworzy uruchomienie w kolejce i dodaje do kolejki przepływ pracy `agentRun`, używając identyfikatora uruchomienia jako identyfikatora przepływu. Od razu odpowiada identyfikatorem uruchomienia.
3. **Worker ją wykonuje.** Worker odbiera przepływ pracy. Sprawdza, czy uruchomienie jest dozwolone (budżet, limit, skonfigurowany model), przywołuje zapisy w pamięci i buduje kontekst.
4. **Model odpowiada.** Wywołania modeli idą przez bramę modeli, która przechodzi na następny model przy limitach zapytań, błędach serwera i przekroczeniach czasu. Każde wywołanie modelu i narzędzia to osobny trwały krok, więc worker po awarii wznawia od ostatniego ukończonego kroku zamiast zaczynać od nowa.
5. **Narzędzia dotykają komputera.** Gdy narzędzie potrzebuje komputera (`shell.exec`, pliki, przeglądarka), worker prosi supervisora o uruchomienie lub obudzenie komputera bota, a potem wysyła polecenie do `computerd` w środku. Wszystko, co komputer pobiera z internetu, idzie przez proxy ruchu wychodzącego. Uruchomienie może mieć drugie miejsce pracy: własny komputer osoby, dla której działa, gdy ta wpuści tam bota (aplikacja na pulpicie uruchamia tam `computerd`, a API tuneluje do niego ruch). `packages/agent/src/places.ts` ustala miejsca uruchomienia, każde wywołanie narzędzia komputera wskazuje jedno przez `where` albo bierze domyślne dla uruchomienia, a własny komputer bota jest zawsze tym domyślnym, chyba że osoba wybrała inaczej.
6. **Zatwierdzenia je wstrzymują.** Jeśli wywołanie narzędzia wymaga zatwierdzenia przez osobę, uruchomienie emituje `approval.requested` i czeka, trwale, tak długo, jak trzeba.
7. **Zdarzenia wracają strumieniem.** Każdy krok dopisuje ponumerowane zdarzenie uruchomienia w jednej transakcji. Wyzwalacz bazy danych rozgłasza je przez Supabase Realtime, którego słucha aplikacja, oraz przez Postgres `NOTIFY`, które API przekazuje do strumienia server-sent events pod `/v1/runs/{id}/events`, używanego przez CLI i SDK. Klienci, którzy ominą zdarzenia, nadrabiają po numerze kolejnym.
8. **Uruchomienie się kończy.** Worker zapisuje odpowiedź, wyciąga nowe zapisy w pamięci, rejestruje użycie i emituje `run.completed`. Żądanie anulowania jest zauważane w ciągu pół sekundy podczas strumieniowania albo przy następnym kroku.

Rutyny, webhooki, aplikacje do czatu, wywołania A2A i wyzwalacze z urządzeń zaczynają uruchomienia tak samo: tworzą uruchomienie i dodają do kolejki ten sam przepływ pracy.

## Najważniejsze o modelu danych

Schemat jest w `supabase/migrations`. Tabele, które poznasz najpierw:

- **`organizations`** (przestrzenie robocze), **`memberships`** z rolą (właściciel, administrator, członek) i **`profiles`**. Prawie każdy inny wiersz niesie `org_id`.
- **`bots`**, z ich instrukcjami, modelem, poziomem autonomii i domyślnym komputerem.
- **`conversations`** i **`messages`**: czaty. Rozmowa może obejmować więcej niż jednego bota.
- **`runs`** i **`run_events`**: jedno uruchomienie na porcję pracy bota i jego dziennik zdarzeń bez luk.
- **`computers`** i **`checkpoints`**: komputer bota i jego zapisane stany.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** i **`model_credentials`**.
- **`creations`**: Biblioteka, jeden wiersz na rzecz stworzoną przez bota (strony, obrazy, pliki).
- **`usage_ledger`**: każde wywołanie modelu i każda sekunda czasu komputera, z kosztem.
- **`watch_keys`**: jeden wiersz na każdy zalogowany zegarek (tylko odcisk klucza), z **`watch_key_requests`** dla kodów logowania i **`watch_prefs`** dla tego, co mogą robić zegarki danej osoby.

Klucze modeli i nazwane sekrety są w Supabase Vault. Tabele przechowują tylko odwołanie do nich.

## Granice bezpieczeństwa

- **Izolację przestrzeni roboczych wymusza Postgres.** API uruchamia każde żądanie w `withUserSession`, które przełącza transakcję na rolę `authenticated` z claimami JWT wywołującego. Polityki zabezpieczeń na poziomie wierszy, zbudowane na pomocnikach takich jak `is_member`, `has_role` i `can_access_bot`, decydują, co ta osoba widzi. Błąd w trasie nie odczyta wierszy innej przestrzeni roboczej.
- **Worker nie jest superużytkownikiem.** Łączy się jako własna rola bazy danych z jawnymi politykami dla każdej tabeli i bez możliwości obejścia zabezpieczeń na poziomie wierszy. Nowe tabele dają mu dostęp przez `public.allow_worker`.
- **Sekrety nigdy nie docierają do modelu.** Klucze są zapisywane w Vault przez API i nigdy nie są zwracane. Narzędzia piszą `{{secret:NAME}}`, a worker podstawia wartość tylko wtedy, gdy docelowy host jest na liście dozwolonych tego sekretu. Każde zdarzenie, wiadomość i wynik narzędzia przechodzi przez filtr, który zna sekrety uruchomienia.
- **Niezaufana treść jest oznaczona.** Strony internetowe, pliki i wyniki narzędzi są w kontekście modelu opakowane jako niezaufane, a wychodzące HTTP z narzędzi odrzuca adresy prywatne, loopback i metadanych chmury po rozwiązaniu DNS.
- **Komputery są zamknięte na klucz.** Każdy komputer działa jako użytkownik 1000 z systemem plików roota tylko do odczytu, odebranymi wszystkimi uprawnieniami systemu Linux, `no-new-privileges` i limitem procesów, we własnej sieci wewnętrznej. Jedyna droga na zewnątrz to proxy ruchu wychodzącego, z danymi logowania dla każdego komputera. Tylko supervisor ma gniazdo Dockera.
- **Bramka rejestracji Casama Cloud jest w jednym miejscu.** Hook „before user created” w Supabase Auth zawiera regułę, która wpuszcza nowe konto tylko dla adresu z `waitlist_entries` (wpuszczonego przez partię, kod zaproszenia lub ręcznie) albo z aktualnym zaproszeniem do przestrzeni roboczej i wolnym stanowiskiem. Kody kampanii są w `invite_campaigns`, przełącznik włącz/wyłącz to ustawienie `signup_gate`, a pętla workera wysyła e-maile „You're in” i wiąże rejestracje z ich wpisami. Istnieje tylko tam, gdzie rozliczenia są włączone, więc serwer hostowany samodzielnie nigdy się z nią nie spotka.
- **Ryzykowne działania wymagają osoby.** Reguły zatwierdzeń w `packages/safety` łączą poziom autonomii bota, ryzyko każdego narzędzia i stałe zgody „zawsze zezwalaj”.
- **Własny komputer osoby jest pożyczany, nigdy przypisywany.** Komputer bota to zawsze jeden z komputerów w chmurze przestrzeni roboczej (wyzwalacz bazy danych trzyma `bots.default_computer_id` z dala od osobistych). Komputer osoby jest miejscem pracy tylko w uruchomieniach działających dla tej osoby, tylko dla botów z jej listy dozwolonych i nigdy w uruchomieniach w tle (aplikacje do czatu, obserwacje, webhooki); rutyna sięga do niego tylko wtedy, gdy jej twórca tak ustawił. Tunel sprawdza listę dozwolonych przy każdym wywołaniu.
- **Strony botów mają własny origin.** Strony publikowane przez boty są serwowane z osobnego adresu z rygorystyczną polityką bezpieczeństwa treści, więc strona nie może sięgnąć do sesji aplikacji.
- **Treść może być szyfrowana w spoczynku** dla każdej przestrzeni roboczej, z kluczami opakowanymi lokalnie lub przez AWS KMS.

## Wygenerowany kod

`packages/contracts` to jedyne źródło dla API. `pnpm gen` zapisuje `packages/contracts/openapi.json` (serwowany jako [dokumentacja API](/api/)) i generuje na nowo `dart/casama_api` oraz wygenerowane pliki SDK. `pnpm --filter @casama/db pull` generuje na nowo schemat Drizzle z bazy danych. CI kończy się błędem, jeśli jakikolwiek wygenerowany plik jest nieaktualny.

## Dlaczego jest tak, jak jest

`docs/DECISIONS.md` w repozytorium zapisuje każdą decyzję projektową wraz z uzasadnieniem, numerowaną od `D-001`. `docs/ARCHITECTURE.md` to szczegółowa mapa stanu faktycznego, z plikami stojącymi za każdą funkcją. Przeszukaj oba, zanim zmienisz coś, co wygląda na zamierzone.
