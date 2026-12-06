# Zu Casama beitragen

Casama ist Open Source, und Fehlerberichte, Doku-Korrekturen, Tests und Funktionen sind alle willkommen. Diese Seite bringt einen Entwicklungsrechner zum Laufen, zeigt, wie du die Prüfungen ausführst, und erklärt, wie eine Änderung hineinkommt. Eine Karte des Codes findest du zuerst unter [Wie Casama aufgebaut ist](/develop/architecture).

- Einen Fehler gefunden? [Erstelle ein Issue](https://github.com/casama-ai/casama/issues/new/choose) mit Schritten, um ihn nachzustellen.
- Du planst eine große Änderung? Beginne zuerst eine [Diskussion](https://github.com/casama-ai/casama/discussions), damit ihr euch auf den Ansatz einigt, bevor du ihn schreibst.
- Eine Sicherheitslücke gefunden? Erstelle kein Issue. Folge [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Du willst mit etwas Kleinem anfangen? Such nach einem [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) und sag, dass du es übernimmst.

## Was im Repository liegt

[`casama-ai/casama`](https://github.com/casama-ai/casama) enthält die offenen Teile von Casama: die Apps (`client/`, mit den Apps für Apple Watch und Wear OS), die Browsererweiterung (`apps/extension`), `computerd`, die CLI und SDKs (`dart/`, `packages/client`), den MCP-Server und die Plugin-Prüfung, die API-Schemas (`packages/contracts`), die Sicherheitsregeln (`packages/safety`), das Computer-Image des Bots und den Netzwerkschutz (`infra/`), das Kit zum Bauen auf Casama und diese Doku. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) listet jeden Ordner auf.

Die Casama Engine (API, Worker, Agent und Datenbank hinter Casama Cloud) ist nicht Open Source und nicht im Repository, daher lassen sich Änderungen daran nicht als Pull Requests einreichen. Sag uns in einem Issue, was du brauchst. Die Apps und die CLI laufen gegen Casama Cloud.

## Was du brauchst

| Tool    | Version                                  | Verwendet für                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 oder neuer (siehe `.nvmrc`)               | Die TypeScript-Pakete und die Erweiterung  |
| pnpm    | 12 (`packageManager` in `package.json`)  | JavaScript-Abhängigkeiten                    |
| Dart    | 3 (stabil)                               | Die CLI, die SDKs und `computerd`              |
| Flutter | 3.50                                     | Die Apps                                   |

Unter macOS: `brew install node pnpm`, dann Flutter installieren. Unter Ubuntu und Debian: `npm install -g pnpm@12` (oder `corepack enable`), dann Flutter. Für die Linux-Desktop-App installierst du außerdem ihre Build-Pakete:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` ist optional: Ohne es hat die Bildschirmfreigabe aus der Linux-App keinen Systemton.

Klone dann das Repository und installiere die JavaScript-Abhängigkeiten:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Die App ausführen

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Nutze statt `macos` auch gern `-d linux`, `-d chrome`, einen iOS-Simulator oder einen Android-Emulator. Alles andere holt sich die App von der API, die API-Adresse ist also die einzige Einstellung. Melde dich mit deinem Casama-Konto an. Offizielle Store-Builds erstellt Stackwares.

### Kartenansichten

Karten, die Bots in einem Chat zeichnen, laden ihre Kacheln aus einer von vier Quellen, in dieser Reihenfolge: Google Map Tiles, MapTiler, HERE, dann OpenStreetMap. Eine Quelle ohne Schlüssel wird übersprungen. Fällt eine aus (abgelehnt, Rate-Limit, offline), wechselt jede weitere Karte in dieser App-Sitzung zur nächsten.

Übergib die Schlüssel beim Bauen der App, mit `--dart-define` oder einer Datei für `--dart-define-from-file`:

| Einstellung | Quelle |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Ohne Schlüssel nutzen Karten die öffentlichen Kacheln von OpenStreetMap. Setze ein Tageskontingent auf einen Google-Schlüssel, damit zusätzlicher Traffic abgelehnt wird, was zur nächsten Quelle weiterleitet, statt Kosten zu verursachen. HERE hat Warnungen, aber keine feste Ausgabengrenze; lass seinen Schlüssel also leer, außer du behältst die Nutzung im Blick.

## Die CLI ausführen

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Alle Befehle stehen unter [CLI](/develop/cli).

## Die Doku ausführen

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Die Prüfungen ausführen

Führe vor dem Pushen aus, was für deine Änderung gilt. Die CI des Repositorys führt bei jedem Pull Request alles aus.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Für ein einzelnes Paket nutzt du seinen Namen: `pnpm --filter @casama/safety test`. Für eine einzelne App-Testdatei: `(cd client && flutter test test/<file>_test.dart)`.

- **Kein Test ruft ein echtes Modell oder Casama Cloud auf.** Die App-Tests laufen gegen ein Fake-Backend, und die End-to-End-Tests der CLI werden übersprungen, außer `CASAMA_E2E_API` zeigt auf einen Server.
- **Unter Windows dauert das erste `flutter test` Minuten.** Die nativen Build-Hooks von Flutter (sqlite3, flutter_soloud, cnativeapi und andere) bauen neu, sobald sich `PATH` ändert; der Wechsel zwischen PowerShell, Git Bash und einem anderen Terminal kostet also einmalig etwa 2,5 Minuten. Dazu hängt die erste Kompilierung 2–3 Minuten bei „loading“, während Windows Defender den Paket-Cache scannt. Danach braucht eine Testdatei etwa 15 Sekunden. Schneller wird es, wenn du Tests immer aus derselben Art von Shell ausführst und Defender-Ausnahmen (Admin) für den Checkout, `%LOCALAPPDATA%\Pub\Cache` und das Flutter SDK hinzufügst oder sie auf ein Dev Drive legst.
- **Android-Builds unter Windows:** JDK, SDK, Emulatoren und Release-Tools werden wie unter [Android-Builds unter Windows](./android-windows.md) eingerichtet.

## Regeln für jede Änderung

1. **Nur offene Ordner.** Ändere die in `LICENSING.md` aufgeführten Ordner. Die `package.json` im Stammverzeichnis, `pnpm-workspace.yaml`, `pnpm-lock.yaml` und die anderen Konfigurationsdateien im Stammverzeichnis schreibt die Synchronisierung; muss deine Änderung eine davon ändern, sag das im Pull Request.
2. **Zuerst die Contracts.** Ändere Routen und Schemas in `packages/contracts`, führe `pnpm gen` aus und committe, was es schreibt. Bearbeite den erzeugten Dart-Client (`dart/casama_api`) nie von Hand.
3. **Keine Geheimnisse** in Code, Logs, Fixtures oder Testausgaben.
4. **Tests zu jeder Änderung.** Schlägt ein Test fehl, behebe die Ursache; überspring den Test nicht.
5. **Texte in der App** gehören in `client/lib/l10n/app_en.arb`.
6. **Neue Abhängigkeiten** in ihrer neuesten kompatiblen Version und kompatibel mit der Lizenz des Ordners. Upgrades kommen in einen eigenen Commit.
7. **Die Doku ändert sich mit dem Verhalten**, das sie beschreibt. Die Nutzerdoku liegt in `docs-site/`.
8. **Formatiere nur, was du anfasst.** Führe `npx biome check --write <files>` auf TypeScript aus, das du geändert hast, und `dart format <files>` auf Dart-Dateien, die du neu angelegt hast. Bestehender App-Code hat nicht die Zeilenbreite von `dart format`; bearbeite bestehende Dart-Dateien also von Hand. Formatiere keine ganzen Ordner neu.

## Eine Änderung einreichen

1. Forke das Repository und erstelle einen Branch von `main`.
2. Nimm deine Änderung in kleinen, fokussierten Commits vor, mit Tests.
3. Zeichne jeden Commit ab:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Das fügt eine `Signed-off-by`-Zeile hinzu, die das [Developer Certificate of Origin](https://developercertificate.org/) bestätigt: dass du die Änderung geschrieben hast oder das Recht hast, sie einzureichen.
4. Öffne einen Pull Request auf `casama-ai/casama` und füll die Vorlage aus: was sich geändert hat, warum und wie du es getestet hast.
5. Unterzeichne das einmalige [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md), indem du deinen ersten Pull Request mit diesem Satz kommentierst: „I have read the Casama CLA (CLA.md) and I agree to it.“

Jemand aus dem Maintainer-Team prüft ihn, meist innerhalb weniger Tage. Kleine Pull Requests werden am schnellsten geprüft.

**Was passiert, wenn wir sie übernehmen:** Das öffentliche Repository ist eine Kopie des privaten Repositorys von Casama, aktualisiert mit jeweils einem Sync-Commit. Jemand aus dem Maintainer-Team kopiert deinen Pull Request ins private Repository, mit dir als Co-Autor, und führt dort die vollständigen Prüfungen aus. Deine Änderung kommt dann mit dem nächsten Sync-Commit, und wir schließen deinen Pull Request mit einem Link auf diesen Commit. Der Pull Request erscheint also als geschlossen, nicht als gemergt, aber die Änderung und deine Nennung landen im Repository.

## Lizenzen

Die Apps, `computerd` und die Sicherheitsregeln (die Regeln, wann ein Bot vorher fragen muss, was er auf Websites niemals tun darf, wer in einem Workspace was tun darf, Ruhezeiten und wie Geheimnisse verborgen werden), das Computer-Image des Bots und der Netzwerkschutz stehen unter AGPL-3.0. Die SDKs, die CLI, der MCP-Server, das Plugin-Kit, die Beispiele und diese Doku stehen unter Apache-2.0; was du auf Casama baust, kann also jede Lizenz nutzen. Casama Cloud läuft auf der Casama Engine, die nicht Open Source ist. Dein Beitrag wird unter der Lizenz des Ordners veröffentlicht, den du änderst, und jeder Beitrag braucht das einmalige [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md). [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) enthält die Details, und [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) regelt den Namen Casama für Forks.
