# Contribuisci a Casama

Casama è open source, e segnalazioni di bug, correzioni alla documentazione, test e nuove funzioni sono tutti benvenuti. Questa pagina ti aiuta a far funzionare una macchina di sviluppo, mostra come eseguire i controlli e spiega come viene accettata una modifica. Per una mappa del codice, leggi prima [Come è fatto Casama](/develop/architecture).

- Hai trovato un bug? [Apri una issue](https://github.com/casama-ai/casama/issues/new/choose) con i passaggi per riprodurlo.
- Stai pianificando una modifica importante? Apri prima una [discussione](https://github.com/casama-ai/casama/discussions), così vi accordate sull'approccio prima che tu la scriva.
- Hai trovato un problema di sicurezza? Non aprire una issue. Segui [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Vuoi iniziare con qualcosa di piccolo? Cerca una [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) e scrivi che te ne occupi tu.

## Cosa c'è nel repository

[`casama-ai/casama`](https://github.com/casama-ai/casama) contiene le parti aperte di Casama: le app (`client/`, con le app per Apple Watch e Wear OS), l'estensione del browser (`apps/extension`), `computerd`, la CLI e gli SDK (`dart/`, `packages/client`), il server MCP e la verifica dei plugin, gli schemi dell'API (`packages/contracts`), le regole di sicurezza (`packages/safety`), l'immagine del computer del bot e la protezione di rete (`infra/`), il kit per sviluppare su Casama e questa documentazione. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) elenca tutte le cartelle.

Casama Engine (l'API, il worker, l'agente e il database dietro Casama Cloud) non è open source e non è nel repository, quindi le modifiche non possono essere inviate come pull request. Dicci di cosa hai bisogno in una issue. Le app e la CLI funzionano con Casama Cloud.

## Cosa ti serve

| Strumento    | Versione                                  | A cosa serve                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 o successivo (vedi `.nvmrc`)               | I pacchetti TypeScript e l'estensione  |
| pnpm    | 12 (`packageManager` in `package.json`)  | Le dipendenze JavaScript                    |
| Dart    | 3 (stabile)                               | La CLI, gli SDK e `computerd`              |
| Flutter | 3.50                                     | Le app                                   |

Su macOS: `brew install node pnpm`, poi installa Flutter. Su Ubuntu e Debian: `npm install -g pnpm@12` (o `corepack enable`), poi Flutter. Per l'app desktop Linux, installa anche i pacchetti di build:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` è facoltativo: senza, la condivisione dello schermo dall'app Linux non ha l'audio di sistema.

Poi clona il repository e installa le dipendenze JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Esegui l'app

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Se preferisci, usa `-d linux`, `-d chrome`, un simulatore iOS o un emulatore Android al posto di `macos`. L'app riceve dall'API tutto il resto che le serve, quindi l'indirizzo dell'API è l'unica impostazione. Accedi con il tuo account Casama. Le build ufficiali per gli store sono realizzate da Stackwares.

### Schede mappa

Le mappe che i bot disegnano in una chat caricano i riquadri da una di quattro fonti, provate in quest'ordine: Google Map Tiles, MapTiler, HERE, poi OpenStreetMap. Una fonte senza chiave viene saltata. Quando una non funziona (rifiuto, limite di frequenza, offline), tutte le mappe successive in quella sessione dell'app passano alla fonte seguente.

Passa le chiavi quando compili l'app, con `--dart-define` o con un file indicato a `--dart-define-from-file`:

| Impostazione | Fonte |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Senza chiavi, le mappe usano i riquadri pubblici di OpenStreetMap. Imposta una quota giornaliera su una chiave Google, così il traffico in eccesso riceve un rifiuto, che passa alla fonte successiva, e non un addebito. HERE ha gli avvisi ma nessun tetto di spesa rigido, quindi lascia vuota la sua chiave, a meno che tu non tenga d'occhio l'utilizzo.

## Esegui la CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Vedi [CLI](/develop/cli) per tutti i comandi.

## Avviare la documentazione in locale

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Esegui i controlli

Prima di fare push, esegui ciò che riguarda la tua modifica. La CI del repository esegue tutto a ogni pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Per un singolo pacchetto, usa il suo nome: `pnpm --filter @casama/safety test`. Per un singolo file di test dell'app: `(cd client && flutter test test/<file>_test.dart)`.

- **Nessun test chiama un modello reale o Casama Cloud.** I test dell'app girano su un backend finto, e i test end-to-end della CLI vengono saltati, a meno che `CASAMA_E2E_API` non punti a un server.
- **Su Windows, il primo `flutter test` richiede qualche minuto.** Gli hook di build nativi di Flutter (sqlite3, flutter_soloud, cnativeapi e altri) vengono ricompilati ogni volta che cambia `PATH`, quindi passare tra PowerShell, Git Bash e un altro terminale costa circa 2,5 minuti una volta. In più, la prima compilazione resta su "loading" per 2-3 minuti mentre Windows Defender analizza la cache dei pacchetti. Dopo, un file di test richiede circa 15 secondi. Per velocizzare, esegui i test sempre dallo stesso tipo di shell e aggiungi esclusioni di Defender (da amministratore) per il checkout, `%LOCALAPPDATA%\Pub\Cache` e l'SDK di Flutter, oppure mettili su un Dev Drive.
- **Build Android su Windows:** il JDK, l'SDK, gli emulatori e gli strumenti di release si configurano come in [Build Android su Windows](./android-windows.md).

## Regole per ogni modifica

1. **Solo cartelle aperte.** Modifica le cartelle elencate in `LICENSING.md`. Il `package.json` della radice, `pnpm-workspace.yaml`, `pnpm-lock.yaml` e gli altri file di configurazione della radice sono scritti dalla sincronizzazione; se la tua modifica richiede di cambiarne uno, dillo nella pull request.
2. **Prima i contratti.** Modifica route e schemi in `packages/contracts`, esegui `pnpm gen` e fai il commit di ciò che scrive. Non modificare mai a mano il client Dart generato (`dart/casama_api`).
3. **Niente segreti** nel codice, nei log, nelle fixture o nell'output dei test.
4. **Test con ogni modifica.** Se un test fallisce, correggi la causa; non saltare il test.
5. **I testi dell'app** vanno in `client/lib/l10n/app_en.arb`.
6. **Le nuove dipendenze** vanno alla versione compatibile più recente, e devono essere compatibili con la licenza della cartella. Metti gli aggiornamenti in un commit a parte.
7. **La documentazione cambia insieme al comportamento** che descrive. La documentazione per gli utenti sta in `docs-site/`.
8. **Formatta solo ciò che tocchi.** Esegui `npx biome check --write <files>` sul TypeScript che hai modificato e `dart format <files>` sui file Dart che hai creato. Il codice esistente dell'app non è alla larghezza di `dart format`, quindi modifica a mano i file Dart esistenti. Non riformattare intere cartelle.

## Invia una modifica

1. Fai il fork del repository e crea un branch da `main`.
2. Fai la modifica in commit piccoli e mirati, con i test.
3. Firma ogni commit con il sign-off:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Questo aggiunge una riga `Signed-off-by` che certifica il [Developer Certificate of Origin](https://developercertificate.org/): che hai scritto tu la modifica o hai il diritto di inviarla.
4. Apri una pull request su `casama-ai/casama` e compila il modello: cosa è cambiato, perché e come l'hai testato.
5. Firma una volta sola il [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) commentando la tua prima pull request: "I have read the Casama CLA (CLA.md) and I agree to it."

Un maintainer la revisiona, di solito entro pochi giorni. Le pull request piccole vengono revisionate più in fretta.

**Cosa succede quando la accettiamo:** il repository pubblico è una copia di quello privato di Casama, aggiornata un commit di sincronizzazione alla volta. Un maintainer copia la tua pull request nel repository privato, con te come coautore, e lì esegue tutti i controlli. La tua modifica arriva poi nel commit di sincronizzazione successivo, e chiudiamo la tua pull request con un link a quel commit. Quindi la pull request risulta chiusa, non unita, ma la modifica e il riconoscimento del tuo lavoro finiscono nel repository.

## Licenze

Le app, `computerd` e le regole di sicurezza (le regole su quando un bot deve chiedere prima, cosa non può mai fare sui siti web, chi può fare cosa in uno spazio di lavoro, le ore di silenzio e come vengono nascosti i segreti), l'immagine del computer del bot e la protezione di rete sono sotto AGPL-3.0. Gli SDK, la CLI, il server MCP, il kit per i plugin, gli esempi e questa documentazione sono sotto Apache-2.0, quindi ciò che sviluppi su Casama può usare qualsiasi licenza. Casama Cloud gira su Casama Engine, che non è open source. Il tuo contributo viene pubblicato con la licenza della cartella che modifichi, e ogni contributo richiede il [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md), da firmare una sola volta. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) contiene i dettagli, e [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) riguarda l'uso del nome Casama nei fork.
