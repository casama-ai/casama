# Bijdragen aan Casama

Casama is open source, en bugmeldingen, verbeteringen aan de documentatie, tests en functies zijn allemaal welkom. Op deze pagina krijg je een ontwikkelmachine aan de praat, zie je hoe je de controles draait en lees je hoe een wijziging wordt opgenomen. Lees voor een overzicht van de code eerst [Zo is Casama gebouwd](/develop/architecture).

- Een bug gevonden? [Open een issue](https://github.com/casama-ai/casama/issues/new/choose) met stappen om het te reproduceren.
- Plan je een grote wijziging? Begin eerst een [discussie](https://github.com/casama-ai/casama/discussions), zodat je het eens wordt over de aanpak voordat je eraan begint.
- Een beveiligingsprobleem gevonden? Open geen issue. Volg [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Wil je met iets kleins beginnen? Zoek een [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) en laat weten dat je het oppakt.

## Wat er in de repository staat

[`casama-ai/casama`](https://github.com/casama-ai/casama) bevat de open onderdelen van Casama: de apps (`client/`, met de Apple Watch- en Wear OS-apps), de browserextensie (`apps/extension`), `computerd`, de CLI en SDK's (`dart/`, `packages/client`), de MCP-server en plug-incontrole, de API-schema's (`packages/contracts`), de veiligheidsregels (`packages/safety`), het computerimage en de netwerkbewaker van de bot (`infra/`), de kit om op Casama te bouwen en deze documentatie. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) somt elke map op.

De Casama Engine (de API, worker, agent en database achter Casama Cloud) is niet open source en staat niet in de repository, dus wijzigingen eraan kunnen niet als pull request worden ingediend. Vertel ons in een issue wat je nodig hebt. De apps en de CLI draaien tegen Casama Cloud.

## Wat je nodig hebt

| Tool    | Versie                                  | Gebruikt voor                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 of nieuwer (zie `.nvmrc`)               | De TypeScript-pakketten en de extensie  |
| pnpm    | 12 (`packageManager` in `package.json`)  | JavaScript-afhankelijkheden                    |
| Dart    | 3 (stable)                               | De CLI, SDK's en `computerd`              |
| Flutter | 3.50                                     | De apps                                   |

Op macOS: `brew install node pnpm`, en installeer daarna Flutter. Op Ubuntu en Debian: `npm install -g pnpm@12` (of `corepack enable`), en daarna Flutter. Installeer voor de Linux-desktopapp ook de buildpakketten:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` is optioneel: zonder dit heeft schermdelen vanuit de Linux-app geen systeemgeluid.

Kloon daarna de repository en installeer de JavaScript-afhankelijkheden:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## De app draaien

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Gebruik `-d linux`, `-d chrome`, een iOS-simulator of een Android-emulator in plaats van `macos` als je dat liever hebt. De app haalt al het andere wat hij nodig heeft op bij de API, dus het API-adres is de enige instelling. Log in met je Casama-account. Officiële store-builds worden gemaakt door Stackwares.

### Kaartweergaven

Kaarten die bots in een chat tekenen, laden hun tegels uit een van vier bronnen, in deze volgorde geprobeerd: Google Map Tiles, MapTiler, HERE, daarna OpenStreetMap. Een bron zonder sleutel wordt overgeslagen. Als er een uitvalt (geweigerd, begrensd, offline), gaat elke volgende kaart in die appsessie naar de volgende bron.

Geef de sleutels mee wanneer je de app bouwt, met `--dart-define` of een bestand dat je aan `--dart-define-from-file` geeft:

| Instelling | Bron |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Zonder sleutels gebruiken kaarten de openbare tegels van OpenStreetMap. Zet een dagelijks quotum op een Google-sleutel, zodat extra verkeer een weigering krijgt, die doorvalt naar de volgende bron, en geen rekening. HERE heeft waarschuwingen maar geen harde bestedingslimiet, dus laat de sleutel leeg tenzij je het gebruik in de gaten houdt.

## De CLI draaien

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Zie [CLI](/develop/cli) voor elke opdracht.

## De documentatie draaien

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## De controles draaien

Draai wat van toepassing is op je wijziging voordat je pusht. De CI van de repository draait alles bij elke pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Gebruik voor één pakket de naam ervan: `pnpm --filter @casama/safety test`. Voor één testbestand van de app: `(cd client && flutter test test/<file>_test.dart)`.

- **Geen enkele test roept een echt model of Casama Cloud aan.** De apptests draaien tegen een nepbackend, en de end-to-endtests van de CLI worden overgeslagen tenzij `CASAMA_E2E_API` naar een server wijst.
- **Op Windows duurt de eerste `flutter test` minuten.** De native build-hooks van Flutter (sqlite3, flutter_soloud, cnativeapi en andere) bouwen opnieuw wanneer `PATH` verandert, dus wisselen tussen PowerShell, Git Bash en een andere terminal kost eenmalig ongeveer 2,5 minuut. Daarbovenop blijft de eerste compilatie 2–3 minuten op “loading” staan terwijl Windows Defender de pakketcache scant. Daarna duurt een testbestand ongeveer 15 seconden. Om het sneller te maken, draai je tests vanuit één soort shell en voeg je Defender-uitsluitingen toe (beheerder) voor de checkout, `%LOCALAPPDATA%\Pub\Cache` en de Flutter SDK, of zet je ze op een Dev Drive.
- **Android-builds op Windows:** de JDK, SDK, emulators en releasetooling worden ingesteld zoals in [Android-builds op Windows](./android-windows.md).

## Regels voor elke wijziging

1. **Alleen open mappen.** Wijzig de mappen die in `LICENSING.md` staan. De `package.json` in de root, `pnpm-workspace.yaml`, `pnpm-lock.yaml` en de andere configbestanden in de root worden door de sync geschreven; als je wijziging een daarvan nodig heeft, zeg dat dan in de pull request.
2. **Eerst contracten.** Wijzig routes en schema's in `packages/contracts`, draai `pnpm gen` en commit wat het schrijft. Bewerk de gegenereerde Dart-client (`dart/casama_api`) nooit met de hand.
3. **Geen geheimen** in code, logs, fixtures of testuitvoer.
4. **Tests bij elke wijziging.** Als een test faalt, los dan de oorzaak op; sla de test niet over.
5. **Tekst in de app** komt in `client/lib/l10n/app_en.arb`.
6. **Nieuwe afhankelijkheden** in hun nieuwste compatibele versie en compatibel met de licentie van de map. Zet upgrades in een eigen commit.
7. **Documentatie verandert mee met het gedrag** dat ze beschrijft. Gebruikersdocumentatie staat in `docs-site/`.
8. **Formatteer alleen wat je aanraakt.** Draai `npx biome check --write <files>` op TypeScript dat je hebt gewijzigd en `dart format <files>` op Dart-bestanden die je hebt gemaakt. Bestaande app-code heeft niet de breedte van `dart format`, dus bewerk bestaande Dart-bestanden met de hand. Formatteer geen hele mappen.

## Een wijziging insturen

1. Fork de repository en maak een branch vanaf `main`.
2. Maak je wijziging in kleine, gerichte commits, met tests.
3. Onderteken elke commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Dit voegt een `Signed-off-by`-regel toe die het [Developer Certificate of Origin](https://developercertificate.org/) bevestigt: dat je de wijziging zelf hebt geschreven of het recht hebt om haar in te dienen.
4. Open een pull request op `casama-ai/casama` en vul het sjabloon in: wat er is veranderd, waarom en hoe je het hebt getest.
5. Onderteken de eenmalige [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) door op je eerste pull request te reageren met: “I have read the Casama CLA (CLA.md) and I agree to it.”

Een maintainer beoordeelt de pull request meestal binnen een paar dagen. Kleine pull requests worden het snelst beoordeeld.

**Wat er gebeurt als we je wijziging overnemen:** de openbare repository is een kopie van de privérepository van Casama en wordt per sync-commit bijgewerkt. Een maintainer kopieert je pull request naar de privérepository, met jou als co-auteur, en draait daar alle controles. Je wijziging komt dan in de volgende sync-commit terecht, en wij sluiten je pull request met een link naar die commit. De pull request staat dus als gesloten, niet als samengevoegd, maar de wijziging en jouw vermelding komen wel in de repository terecht.

## Licenties

De apps, `computerd` en de veiligheidsregels (de regels voor wanneer een bot eerst moet vragen, wat hij nooit mag doen op websites, wie wat mag in een werkruimte, rustige uren en hoe geheimen worden verborgen), het computerimage van de bot en de netwerkbewaker vallen onder AGPL-3.0. De SDK's, CLI, MCP-server, plug-inkit, voorbeelden en deze documentatie vallen onder Apache-2.0, zodat wat je op Casama bouwt elke licentie kan gebruiken. Casama Cloud draait op de Casama Engine, die niet open source is. Je bijdrage wordt gepubliceerd onder de licentie van de map die je wijzigt, en elke bijdrage vereist de eenmalige [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md). [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) bevat de details, en [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) behandelt het gebruik van de naam Casama voor forks.
