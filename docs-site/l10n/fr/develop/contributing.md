# Contribuer à Casama

Casama est open source, et les signalements de bugs, corrections de documentation, tests et fonctionnalités sont tous les bienvenus. Cette page explique comment mettre en route une machine de développement, comment lancer les vérifications et comment une modification est intégrée. Pour une carte du code, lisez d'abord [Comment Casama est construit](/develop/architecture).

- Vous avez trouvé un bug ? [Ouvrez une issue](https://github.com/casama-ai/casama/issues/new/choose) avec les étapes pour le reproduire.
- Vous prévoyez une modification importante ? Lancez d'abord une [discussion](https://github.com/casama-ai/casama/discussions), pour vous mettre d'accord sur l'approche avant de l'écrire.
- Vous avez trouvé un problème de sécurité ? N'ouvrez pas d'issue. Suivez [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Vous cherchez quelque chose de simple pour commencer ? Repérez une [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) et indiquez que vous vous en chargez.

## Ce que contient le dépôt

[`casama-ai/casama`](https://github.com/casama-ai/casama) contient les parties ouvertes de Casama : les apps (`client/`, avec les apps Apple Watch et Wear OS), l'extension de navigateur (`apps/extension`), `computerd`, la CLI et les SDK (`dart/`, `packages/client`), le serveur MCP et le vérificateur de plugins, les schémas de l'API (`packages/contracts`), les règles de sécurité (`packages/safety`), l'image de l'ordinateur du bot et la protection réseau (`infra/`), le kit pour développer sur Casama et cette documentation. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) liste tous les dossiers.

Le Casama Engine (l'API, le worker, l'agent et la base de données derrière Casama Cloud) n'est pas open source et ne figure pas dans le dépôt : les modifications qui le concernent ne peuvent donc pas être envoyées sous forme de pull requests. Dites-nous ce dont vous avez besoin dans une issue. Les apps et la CLI fonctionnent avec Casama Cloud.

## Ce qu'il vous faut

| Outil    | Version                                  | Utilisé pour                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 ou plus récent (voir `.nvmrc`)               | Les packages TypeScript et l'extension  |
| pnpm    | 12 (`packageManager` dans `package.json`)  | Les dépendances JavaScript                    |
| Dart    | 3 (stable)                               | La CLI, les SDK et `computerd`              |
| Flutter | 3.50                                     | Les apps                                   |

Sous macOS : `brew install node pnpm`, puis installez Flutter. Sous Ubuntu et Debian : `npm install -g pnpm@12` (ou `corepack enable`), puis Flutter. Pour l'app de bureau Linux, installez aussi ses paquets de compilation :

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` est facultatif : sans lui, le partage d'écran depuis l'app Linux n'a pas le son du système.

Clonez ensuite le dépôt et installez les dépendances JavaScript :

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Lancer l'app

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Si vous préférez, utilisez `-d linux`, `-d chrome`, un simulateur iOS ou un émulateur Android au lieu de `macos`. L'app obtient tout le reste de l'API : l'adresse de l'API est donc le seul réglage. Connectez-vous avec votre compte Casama. Les builds officiels des stores sont réalisés par Stackwares.

### Cartes géographiques

Les cartes que les bots affichent dans une discussion chargent leurs tuiles depuis l'une de quatre sources, essayées dans cet ordre : Google Map Tiles, MapTiler, HERE, puis OpenStreetMap. Une source sans clé est ignorée. Quand l'une échoue (refus, limite de débit, hors ligne), toutes les cartes suivantes de cette session de l'app passent à la suivante.

Transmettez les clés lors de la compilation de l'app, avec `--dart-define` ou un fichier passé à `--dart-define-from-file` :

| Réglage | Source |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | API Google Map Tiles |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Sans clé, les cartes utilisent les tuiles publiques d'OpenStreetMap. Définissez un quota quotidien sur une clé Google pour que le trafic excédentaire soit refusé, et donc basculé vers la source suivante, au lieu d'être facturé. HERE propose des alertes mais pas de plafond de dépenses strict : laissez donc sa clé vide, sauf si vous surveillez l'utilisation.

## Lancer la CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Voir [CLI](/develop/cli) pour toutes les commandes.

## Lancer la documentation

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Lancer les vérifications

Lancez ce qui concerne votre modification avant de pousser. La CI du dépôt lance tout sur chaque pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Pour un seul package, utilisez son nom : `pnpm --filter @casama/safety test`. Pour un seul fichier de test de l'app : `(cd client && flutter test test/<file>_test.dart)`.

- **Aucun test n'appelle un vrai modèle ni Casama Cloud.** Les tests de l'app tournent sur un faux backend, et les tests de bout en bout de la CLI sont ignorés tant que `CASAMA_E2E_API` ne pointe pas vers un serveur.
- **Sous Windows, le premier `flutter test` prend plusieurs minutes.** Les hooks de compilation natifs de Flutter (sqlite3, flutter_soloud, cnativeapi et d'autres) se recompilent à chaque changement de `PATH` : passer de PowerShell à Git Bash ou à un autre terminal coûte donc environ 2,5 minutes une fois. En plus, la première compilation reste sur « loading » pendant 2 à 3 minutes, le temps que Windows Defender analyse le cache des paquets. Ensuite, un fichier de test prend environ 15 secondes. Pour aller plus vite, lancez les tests depuis un seul type de shell et ajoutez des exclusions Defender (admin) pour le checkout, `%LOCALAPPDATA%\Pub\Cache` et le SDK Flutter, ou placez-les sur un Dev Drive.
- **Builds Android sous Windows :** le JDK, le SDK, les émulateurs et les outils de release se configurent comme indiqué dans [Builds Android sous Windows](./android-windows.md).

## Règles pour chaque modification

1. **Uniquement les dossiers ouverts.** Modifiez les dossiers listés dans `LICENSING.md`. Le `package.json` racine, `pnpm-workspace.yaml`, `pnpm-lock.yaml` et les autres fichiers de configuration racine sont écrits par la synchronisation ; si votre modification nécessite d'en changer un, indiquez-le dans la pull request.
2. **Les contrats d'abord.** Modifiez les routes et les schémas dans `packages/contracts`, lancez `pnpm gen`, et commitez ce qu'il écrit. Ne modifiez jamais à la main le client Dart généré (`dart/casama_api`).
3. **Aucun secret** dans le code, les logs, les fixtures ou la sortie des tests.
4. **Des tests avec chaque modification.** Si un test échoue, corrigez la cause ; n'ignorez pas le test.
5. **Le texte de l'app** va dans `client/lib/l10n/app_en.arb`.
6. **Les nouvelles dépendances** dans leur dernière version compatible, et compatibles avec la licence du dossier. Placez les mises à niveau dans un commit à part.
7. **La documentation évolue avec le comportement** qu'elle décrit. La documentation utilisateur se trouve dans `docs-site/`.
8. **Ne formatez que ce que vous touchez.** Lancez `npx biome check --write <files>` sur le TypeScript que vous avez modifié et `dart format <files>` sur les fichiers Dart que vous avez créés. Le code existant de l'app n'est pas à la largeur de `dart format` : modifiez donc les fichiers Dart existants à la main. Ne reformatez pas des dossiers entiers.

## Envoyer une modification

1. Forkez le dépôt et créez une branche à partir de `main`.
2. Faites votre modification en petits commits ciblés, avec des tests.
3. Signez chaque commit avec un sign-off :

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Cela ajoute une ligne `Signed-off-by` qui atteste du [Developer Certificate of Origin](https://developercertificate.org/) : vous avez écrit la modification ou avez le droit de la soumettre.
4. Ouvrez une pull request sur `casama-ai/casama` et remplissez le modèle : ce qui a changé, pourquoi, et comment vous l'avez testé.
5. Signez une fois pour toutes le [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) en commentant votre première pull request avec : « I have read the Casama CLA (CLA.md) and I agree to it. »

Un mainteneur l'examine, généralement en quelques jours. Les petites pull requests sont examinées plus vite.

**Ce qui se passe quand nous l'acceptons :** le dépôt public est une copie du dépôt privé de Casama, mis à jour par un commit de synchronisation à la fois. Un mainteneur copie votre pull request dans le dépôt privé, avec vous comme co-auteur, et y lance toutes les vérifications. Votre modification arrive ensuite dans le commit de synchronisation suivant, et nous fermons votre pull request avec un lien vers ce commit. La pull request apparaît donc comme fermée et non fusionnée, mais la modification et votre crédit arrivent bien dans le dépôt.

## Licences

Les apps, `computerd` et les règles de sécurité (les règles qui déterminent quand un bot doit demander d'abord, ce qu'il ne doit jamais faire sur les sites web, qui peut faire quoi dans un espace de travail, les heures calmes et la façon dont les secrets sont masqués), l'image de l'ordinateur du bot et la protection réseau sont sous AGPL-3.0. Les SDK, la CLI, le serveur MCP, le kit de plugins, les exemples et cette documentation sont sous Apache-2.0 : ce que vous développez sur Casama peut donc utiliser n'importe quelle licence. Casama Cloud tourne sur le Casama Engine, qui n'est pas open source. Votre contribution est publiée sous la licence du dossier que vous modifiez, et chaque contribution nécessite la signature unique du [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md). [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) donne les détails, et [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) traite de l'utilisation du nom Casama dans les forks.
