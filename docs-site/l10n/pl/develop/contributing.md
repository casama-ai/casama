# Współtwórz Casama

Casama jest open source, a zgłoszenia błędów, poprawki dokumentacji, testy i nowe funkcje są mile widziane. Ta strona pomaga uruchomić maszynę deweloperską, pokazuje, jak odpalać kontrole, i wyjaśnia, jak zmiana trafia do projektu. Mapę kodu znajdziesz w [Jak zbudowana jest Casama](/develop/architecture) – przeczytaj ją najpierw.

- Znalazłeś błąd? [Otwórz zgłoszenie](https://github.com/casama-ai/casama/issues/new/choose) z krokami do jego odtworzenia.
- Planujesz dużą zmianę? Zacznij od [dyskusji](https://github.com/casama-ai/casama/discussions), żeby uzgodnić podejście, zanim zaczniesz pisać.
- Znalazłeś problem z bezpieczeństwem? Nie otwieraj zgłoszenia. Postępuj według [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Chcesz zacząć od czegoś małego? Poszukaj [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) i napisz, że to bierzesz.

## Co jest w repozytorium

[`casama-ai/casama`](https://github.com/casama-ai/casama) zawiera otwarte części Casama: aplikacje (`client/`, z aplikacjami na Apple Watch i Wear OS), rozszerzenie przeglądarki (`apps/extension`), `computerd`, CLI i SDK (`dart/`, `packages/client`), serwer MCP i sprawdzanie wtyczek, schematy API (`packages/contracts`), reguły bezpieczeństwa (`packages/safety`), obraz komputera bota i zaporę sieciową (`infra/`), zestaw do budowania na Casama oraz tę dokumentację. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) wymienia każdy folder.

Casama Engine (API, worker, agent i baza danych stojące za Casama Cloud) nie jest open source i nie ma go w repozytorium, więc zmian w nim nie można wysyłać jako pull requestów. Napisz nam w zgłoszeniu, czego potrzebujesz. Aplikacje i CLI działają z Casama Cloud.

## Czego potrzebujesz

| Narzędzie    | Wersja                                  | Do czego służy                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 lub nowszy (zobacz `.nvmrc`)               | Pakiety TypeScript i rozszerzenie  |
| pnpm    | 12 (`packageManager` w `package.json`)  | Zależności JavaScript                    |
| Dart    | 3 (stable)                               | CLI, SDK i `computerd`              |
| Flutter | 3.50                                     | Aplikacje                                   |

W macOS: `brew install node pnpm`, a potem zainstaluj Flutter. W Ubuntu i Debianie: `npm install -g pnpm@12` (albo `corepack enable`), a potem Flutter. Dla aplikacji na pulpit systemu Linux zainstaluj też jej pakiety do budowania:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` jest opcjonalny: bez niego udostępnianie ekranu z aplikacji na system Linux nie ma dźwięku systemowego.

Potem sklonuj repozytorium i zainstaluj zależności JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Uruchom aplikację

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Użyj `-d linux`, `-d chrome`, symulatora iOS albo emulatora Androida zamiast `macos`, jeśli wolisz. Aplikacja bierze z API wszystko inne, czego potrzebuje, więc adres API to jedyne ustawienie. Zaloguj się swoim kontem Casama. Oficjalne wersje sklepowe buduje Stackwares.

### Karty map

Mapy rysowane przez boty w czacie ładują kafelki z jednego z czterech źródeł, sprawdzanych w tej kolejności: Google Map Tiles, MapTiler, HERE, potem OpenStreetMap. Źródło bez klucza jest pomijane. Gdy jedno zawiedzie (odmowa, limit zapytań, brak sieci), każda następna mapa w tej sesji aplikacji przechodzi do kolejnego.

Przekaż klucze przy budowaniu aplikacji, przez `--dart-define` albo plik podany do `--dart-define-from-file`:

| Ustawienie | Źródło |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Bez kluczy mapy używają publicznych kafelków OpenStreetMap. Ustaw dzienny limit dla klucza Google, aby nadmiarowy ruch dostawał odmowę, która przechodzi do następnego źródła, a nie obciążenie. HERE ma alerty, ale nie ma twardego limitu wydatków, więc zostaw jego klucz pusty, chyba że pilnujesz zużycia.

## Uruchom CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Wszystkie polecenia znajdziesz w [CLI](/develop/cli).

## Uruchom dokumentację

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Uruchom kontrole

Przed wysłaniem uruchom to, co dotyczy twojej zmiany. CI repozytorium uruchamia wszystko przy każdym pull requeście.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Dla jednego pakietu użyj jego nazwy: `pnpm --filter @casama/safety test`. Dla jednego pliku testowego aplikacji: `(cd client && flutter test test/<file>_test.dart)`.

- **Żaden test nie wywołuje prawdziwego modelu ani Casama Cloud.** Testy aplikacji działają na sztucznym backendzie, a testy end-to-end CLI są pomijane, chyba że `CASAMA_E2E_API` wskazuje serwer.
- **W Windows pierwszy `flutter test` trwa kilka minut.** Natywne hooki budowania Fluttera (sqlite3, flutter_soloud, cnativeapi i inne) przebudowują się przy każdej zmianie `PATH`, więc przełączenie między PowerShell, Git Bash i innym terminalem kosztuje jednorazowo około 2,5 minuty. Do tego pierwsza kompilacja stoi na „loading” przez 2–3 minuty, gdy Windows Defender skanuje pamięć podręczną pakietów. Potem plik testowy trwa około 15 sekund. Aby przyspieszyć, uruchamiaj testy z jednego rodzaju powłoki i dodaj wyjątki Defendera (administrator) dla katalogu projektu, `%LOCALAPPDATA%\Pub\Cache` i Flutter SDK albo umieść je na Dev Drive.
- **Budowanie Androida w Windows:** JDK, SDK, emulatory i narzędzia wydawnicze konfiguruje się jak w [Budowanie Androida na Windows](./android-windows.md).

## Zasady dla każdej zmiany

1. **Tylko otwarte foldery.** Zmieniaj foldery wymienione w `LICENSING.md`. Główny `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml` i inne główne pliki konfiguracji są zapisywane przez synchronizację; jeśli twoja zmiana wymaga zmiany któregoś z nich, napisz o tym w pull requeście.
2. **Najpierw kontrakty.** Zmieniaj trasy i schematy w `packages/contracts`, uruchom `pnpm gen` i zacommituj to, co zapisze. Nigdy nie edytuj wygenerowanego klienta Dart (`dart/casama_api`) ręcznie.
3. **Żadnych sekretów** w kodzie, logach, danych testowych ani wyniku testów.
4. **Testy przy każdej zmianie.** Jeśli test nie przechodzi, napraw przyczynę; nie pomijaj testu.
5. **Teksty w aplikacji** trafiają do `client/lib/l10n/app_en.arb`.
6. **Nowe zależności** w najnowszej zgodnej wersji i zgodne z licencją folderu. Ulepszenia umieść we własnym commicie.
7. **Dokumentacja zmienia się razem z zachowaniem**, które opisuje. Dokumentacja użytkownika leży w `docs-site/`.
8. **Formatuj tylko to, czego dotykasz.** Uruchom `npx biome check --write <files>` na zmienionym TypeScripcie i `dart format <files>` na utworzonych plikach Dart. Istniejący kod aplikacji nie ma szerokości z `dart format`, więc istniejące pliki Dart edytuj ręcznie. Nie formatuj całych folderów.

## Wyślij zmianę

1. Zrób fork repozytorium i utwórz gałąź z `main`.
2. Wprowadź zmianę w małych, skupionych commitach, z testami.
3. Podpisz każdy commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   To dodaje wiersz `Signed-off-by`, który poświadcza [Developer Certificate of Origin](https://developercertificate.org/): że napisałeś zmianę albo masz prawo ją przesłać.
4. Otwórz pull request w `casama-ai/casama` i wypełnij szablon: co się zmieniło, dlaczego i jak to przetestowałeś.
5. Podpisz jednorazową [Umowę licencyjną współtwórcy (CLA)](https://github.com/casama-ai/casama/blob/main/CLA.md), komentując swój pierwszy pull request: „I have read the Casama CLA (CLA.md) and I agree to it.”

Opiekun przegląda zmianę, zwykle w ciągu kilku dni. Małe pull requesty są przeglądane najszybciej.

**Co się dzieje, gdy przyjmiemy zmianę:** publiczne repozytorium jest kopią prywatnego repozytorium Casama, aktualizowaną jednym commitem synchronizacji naraz. Opiekun kopiuje twój pull request do prywatnego repozytorium, wpisując cię jako współautora, i uruchamia tam pełne kontrole. Twoja zmiana trafia potem w następnym commicie synchronizacji, a my zamykamy twój pull request z linkiem do tego commita. Pull request wygląda więc na zamknięty, a nie scalony, ale zmiana i uznanie dla ciebie trafiają do repozytorium.

## Licencje

Aplikacje, `computerd` i reguły bezpieczeństwa (zasady, kiedy bot musi najpierw zapytać, czego nigdy nie może robić na stronach internetowych, kto co może w przestrzeni roboczej, godziny ciszy i jak ukrywane są sekrety), obraz komputera bota i zapora sieciowa są na licencji AGPL-3.0. SDK, CLI, serwer MCP, zestaw do wtyczek, przykłady i ta dokumentacja są na licencji Apache-2.0, więc to, co zbudujesz na Casama, może używać dowolnej licencji. Casama Cloud działa na Casama Engine, który nie jest open source. Twój wkład jest publikowany na licencji folderu, który zmieniasz, a każdy wkład wymaga jednorazowej [Umowy licencyjnej współtwórcy](https://github.com/casama-ai/casama/blob/main/CLA.md). Szczegóły są w [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md), a [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) opisuje użycie nazwy Casama w forkach.
