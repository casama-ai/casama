# CLI

`casama` est le client en ligne de commande de Casama. Il fonctionne avec n'importe quel serveur Casama : se connecter, gérer les espaces de travail et leurs membres, les clés de modèles et les bots, discuter avec un bot et le regarder travailler, lire et gérer les conversations, approbations, routines, tâches, suivis, la mémoire, les compétences, plugins, apps, secrets, connaissances, canaux, projets, la Bibliothèque et la facturation, accéder à l'ordinateur d'un bot, déplacer routines et compétences sous forme de fichiers, et faire tourner votre propre serveur. Chaque commande peut afficher du JSON pour les scripts.

## Installation

### Homebrew (macOS et Linux)

```sh
brew install stackwares/tap/casama
```

### Binaires de release

Chaque release de la CLI sur [GitHub](https://github.com/casama-ai/casama-releases/releases) (taguée `cli-v<version>`) contient un binaire natif pour chaque plateforme, avec un fichier de somme de contrôle SHA-256 à côté :

| Plateforme | Fichier |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

Le binaire est autonome : aucun runtime Dart nécessaire.

### Depuis les sources

Avec le [SDK Dart](https://dart.dev/get-dart) 3.13 ou ultérieur et un clone du dépôt :

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Se connecter

La CLI communique avec Casama Cloud (`https://api.casama.ai`) tant que vous ne la dirigez pas ailleurs. Pour votre propre serveur, enregistrez son adresse une fois, puis connectez-vous :

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` demande votre mot de passe (ou lit `CASAMA_PASSWORD`). Si votre compte utilise la connexion en deux étapes, il demande le code de votre app d'authentification (ou accepte `--code`, ou `CASAMA_2FA_CODE`). Avec `--magic-link`, il vous envoie par e-mail un code à usage unique et vous demande de le saisir, au lieu d'utiliser un mot de passe. Dans un script, connectez-vous avec un code en deux lancements : `casama login -e <email> --magic-link </dev/null` envoie l'e-mail et s'arrête (aucun code sur son entrée), puis `casama login -e <email> --magic-code <code>` vous connecte sans en envoyer un autre.

La plupart des commandes agissent dans un espace de travail. Définissez-en un par défaut pour ne pas avoir à passer `--org` à chaque fois :

```sh
casama org list
casama org use acme
```

### Où sont stockés les réglages

| Fichier | Contenu |
| --- | --- |
| `~/.config/casama/config.json` | L'`api_url` enregistrée et l'`org` par défaut |
| `~/.config/casama/session.json` | Votre session (jetons d'accès et d'actualisation), lisible uniquement par vous |

Sous Windows, le dossier est `%APPDATA%\casama`. Définissez `CASAMA_CONFIG_DIR` pour utiliser un autre dossier, par exemple un par serveur. La CLI actualise elle-même la session ; `casama logout` la supprime.

L'adresse de l'API provient, dans l'ordre, de : `--api`, `CASAMA_API_URL`, l'`api_url` enregistrée, et enfin `https://api.casama.ai` (Casama Cloud). `casama config` affiche celle qui est utilisée.

## Options globales

| Option | Signification |
| --- | --- |
| `--api <url>` | URL de base de l'API pour cette commande |
| `--json` | Afficher du JSON au lieu de texte (voir [Scripts](#scripting-with-json)) |
| `--version` | Afficher la version de la CLI |
| `-h`, `--help` | L'aide de n'importe quelle commande, aussi `casama help <command>` |

Placez les options globales avant la commande : `casama --json bot list`.

De nombreuses commandes acceptent `--org` (`-o`) : un slug ou un identifiant d'espace de travail. Sans cette option, elles utilisent celui par défaut défini avec `casama org use`. Les bots peuvent être désignés par identifiant ou par nom (sans tenir compte de la casse).

Les commandes qui suppriment, révoquent, réinitialisent ou dépensent de l'argent se contentent d'indiquer ce qu'elles feraient, sauf si vous passez `--yes` (`-y`). Avec `--json`, elles affichent `{"would": ..., "confirm": "--yes"}`. Les options de texte long (`--persona`, `--instructions`, `--notes` et autres) acceptent `@file` pour lire le texte depuis un fichier.

## Commandes

### Compte et connexion

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama config [--api-url <url>]` | Afficher l'adresse de l'API et le dossier de configuration ; avec `--api-url`, enregistrer l'adresse |
| `casama signup --email <email> [--password <pw>]` | Créer un compte. Si le serveur envoie un e-mail de confirmation, confirmez-le, puis connectez-vous. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Se connecter. `-e` est la forme courte de `--email`. `--code` est le code de connexion en deux étapes ; `--magic-code` est le code à usage unique reçu par e-mail. |
| `casama logout` | Oublier la session enregistrée |
| `casama whoami` | Votre adresse e-mail et vos espaces de travail, avec votre rôle dans chacun |
| `casama pair` | Afficher un QR code qui connecte un téléphone en votre nom, sur le serveur visé par cette CLI. Il fonctionne une seule fois, pendant cinq minutes. Ne le partagez pas : quiconque le scanne est connecté en votre nom. |
| `casama account export [-o <file.zip>]` | Télécharger tout ce que vous pouvez voir sous forme d'un ZIP de fichiers JSON (`casama-export-<date>.zip` par défaut) |
| `casama account delete [--confirm <email>]` | Supprimer votre compte et les espaces de travail dont vous êtes l'unique propriétaire, après un délai de grâce. Vous demande de saisir votre adresse e-mail, sauf si vous passez `--confirm`. |

`--email` peut aussi venir de `CASAMA_EMAIL`, et `--password` de `CASAMA_PASSWORD`.

`pair` fonctionne avec n'importe quel serveur, Casama Cloud compris. Si le serveur ne répond que sur votre propre ordinateur ou réseau, `pair` le signale : un téléphone situé ailleurs a d'abord besoin de l'[accès à distance](#self-hosting-selfhost) (`casama selfhost remote on`).

### Espaces de travail : `org` et `invite`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama org list` | Vos espaces de travail : slug, nom et rôle |
| `casama org create <name> [--slug <slug>]` | Créer un espace de travail ; vous en devenez le propriétaire |
| `casama org use <slug or id>` | Définir l'espace de travail par défaut des autres commandes |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Inviter quelqu'un dans l'espace de travail par défaut, ou dans `--org` (le rôle par défaut est `member`) |
| `casama invite accept <token>` | Rejoindre un espace de travail avec un jeton d'invitation |
| `casama org members` | Les membres de l'espace de travail et leurs rôles |
| `casama org invites` | Les invitations par e-mail en attente |
| `casama org invite-resend <invite id>` | Renvoyer un e-mail d'invitation en attente |
| `casama org invite-revoke <invite id> [--yes]` | Annuler une invitation en attente |
| `casama org invite-batch <file> [--role member\|admin]` | Inviter de nombreuses personnes à partir d'un fichier d'adresses e-mail |
| `casama org invite-links` | Les liens d'invitation qui permettent de rejoindre l'espace de travail |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Créer un lien d'invitation |
| `casama org invite-link-delete <link id> [--yes]` | Désactiver un lien d'invitation |
| `casama org requests` | Les personnes qui attendent de rejoindre l'espace de travail via un lien soumis à approbation |
| `casama org request <request id> approve\|deny` | Approuver ou refuser une demande d'adhésion |
| `casama org rename <new name>` | Changer le nom de l'espace de travail |
| `casama org settings [key=value ...]` | Afficher les réglages de l'espace de travail, ou en modifier certains |
| `casama org mcp-keys` | Les clés qu'utilisent d'autres outils pour accéder à l'espace de travail via MCP |
| `casama org mcp-key-create <name>` | Créer une clé MCP. La clé n'est affichée qu'une fois. |
| `casama org mcp-key-delete <key id> [--yes]` | Révoquer une clé MCP ; les outils qui l'utilisent cessent de fonctionner |
| `casama org git-sync` | Afficher la synchronisation Git des fichiers de l'espace de travail |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Définir ou changer le dépôt Git avec lequel les fichiers de l'espace de travail se synchronisent |
| `casama org git-sync-run` | Synchroniser avec Git maintenant |
| `casama org git-sync-off [--yes]` | Supprimer la configuration de synchronisation Git |
| `casama org encryption` | Afficher l'état du chiffrement de l'espace de travail. Les changements de clés se font uniquement via l'API. |

Toutes les commandes `org` sauf `list`, `create` et `use` acceptent `--org`. Quand le serveur n'a pas de fournisseur d'e-mail, `org invite` affiche la ligne `casama invite accept <token>` à envoyer vous-même à la personne.

### Clés de modèles : `credential`

Les clés de modèles sont stockées dans le coffre du serveur et ne sont plus jamais affichées. `key` est un alias de `credential`.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Ajouter une clé. La demande (ou lit `CASAMA_MODEL_KEY`) si `--key` est absent. `--label` vaut `Default` par défaut. |
| `casama credential list` | Les clés de l'espace de travail : identifiant, fournisseur, libellé, 4 derniers caractères et résultat du test. Un forfait ChatGPT affiche plutôt son compte et son état. |
| `casama credential test <id> [--model <model>]` | Vérifier une clé avec un appel d'un seul jeton. Se termine avec le code 1 en cas d'échec. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Connecter votre forfait ChatGPT dans le navigateur pour que vos bots tournent dessus au lieu d'une clé API. Personne d'autre que vous ne peut utiliser ce forfait. `--no-browser` se contente d'afficher le lien. |
| `casama credential remove <id>` | Supprimer une clé (une connexion ChatGPT est d'abord révoquée) |

`add`, `list` et `chatgpt` acceptent `--org`. `--provider` est l'un de : `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Pour `openai_compatible`, passez `--base-url` (par exemple `http://localhost:11434/v1`) ; la clé est facultative. Connectez `chatgpt` avec `credential chatgpt`, pas avec `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bots : `bot`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama bot list` | Les bots que vous pouvez utiliser : identifiant, nom, état, modèle principal et visibilité |
| `casama bot create <name> --credential <id> [options]` | Créer un bot |
| `casama bot show <bot>` | Le modèle, l'autonomie, le budget, la visibilité et le persona d'un bot |
| `casama bot export <bot> [--out <file>] [--memories]` | Le bot sous forme de fichier partageable. Il ne contient aucune clé, et les souvenirs uniquement avec `--memories`. L'affiche, sauf si `--out` est indiqué. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Créer un bot à partir d'un fichier produit par `bot export`. Les souvenirs et les routines sont inclus, sauf si vous les désactivez. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Créer un lien qui permet à quelqu'un d'autre d'ajouter une copie du bot. Il fonctionne 30 jours par défaut (de 1 à 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Afficher les points réguliers proactifs du bot, ou les modifier : l'heure du résumé quotidien, la fréquence d'analyse (de 1 à 24 heures) et le montant maximal à dépenser par jour (jusqu'à 100) |
| `casama bot starters <bot>` | Les premiers messages suggérés pour la discussion vide du bot |

Options de `bot create` :

| Option | Signification |
| --- | --- |
| `-k`, `--credential <id>` | Clé de modèle pour les modèles du bot (obligatoire) |
| `-m`, `--model <model>` | Modèle principal. Par défaut, celui du serveur pour le fournisseur de la clé, ou, s'il n'y en a pas (forfait ChatGPT, endpoint personnalisé), le premier modèle listé par la clé. |
| `--fallback <model>` | Un modèle de secours sur la même clé ; répétez l'option pour en ajouter d'autres, dans l'ordre |
| `--cheap-model <model>` | Un modèle moins cher pour les résumés, la mémoire et les points réguliers. Sans lui, les résumés et la mémoire utilisent le petit modèle du fournisseur (avec repli sur le modèle principal) et les points réguliers utilisent le modèle principal. |
| `--persona <text>` | Les instructions, ou `@file.md` pour les lire depuis un fichier |
| `--autonomy <level>` | `ask_always`, `ask_risky` (par défaut) ou `autonomous` |
| `--private` | Personne d'autre que vous ne peut voir ni utiliser le bot |
| `--run-budget <usd>` | Le montant maximal qu'une seule exécution peut dépenser |
| `--daily-budget <usd>` | Le montant maximal que le bot peut dépenser par jour |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Discussion : `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Avec un message, `chat` l'envoie, diffuse l'exécution en flux et se termine. Sans message, il lance une discussion interactive ; une ligne vide, `/exit` ou `/quit` y met fin. Chaque appel démarre une nouvelle conversation et affiche son identifiant ; passez `-c <id>` (`--conversation`) pour en poursuivre une.

La réponse va sur stdout. Les étapes d'outils (`→ tool`, `✓ result`, `✗ error`), les souvenirs, les compétences et le récapitulatif des coûts vont sur stderr : vous pouvez donc rediriger la réponse seule :

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

Dans un terminal, appuyez une fois sur Ctrl+C pour annuler l'exécution, deux fois pour quitter. (Sous Windows, Ctrl+C quitte la CLI sans annuler l'exécution ; utilisez `casama runs cancel`.)

### Conversations : `chats`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama chats list <bot>` | Les conversations d'un bot, des plus récentes aux plus anciennes |
| `casama chats show <conversation id> [--limit <n>]` | Afficher une conversation : qui, quand et ce qui a été dit. `-n` est la forme courte de `--limit` : uniquement les `n` derniers messages. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Télécharger une conversation (en Markdown par défaut). L'affiche, sauf si `--out` est indiqué. |
| `casama chats rename <conversation id> <title>` | Donner un nouveau titre à une conversation |
| `casama chats share <conversation id> [--stop]` | Créer un lien public en lecture seule ; `--stop` désactive le lien |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Modifier un message envoyé. La conversation bifurque à cet endroit et le bot répond de nouveau. |
| `casama chats branch <conversation id> --from <message id>` | Passer à la branche qui contient un message (créée en modifiant un message) |
| `casama chats message-delete <conversation id> <message id> --yes` | Supprimer un message |
| `casama chats delete <conversation id> --yes` | Supprimer une conversation |
| `casama chats clear <bot> --yes` | Supprimer toutes les conversations d'un bot |

`list` et `clear` acceptent `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Exécutions : `runs`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Suivre en flux les événements d'une exécution jusqu'à sa fin, à partir de `seq` (0 par défaut) |
| `casama runs cancel <run id>` | Annuler une exécution et les exécutions d'assistants qu'elle a lancées |
| `casama runs show <run id>` | Une exécution : état, bot, durées et coût |
| `casama runs usage <run id>` | Ce qu'une exécution a utilisé et ce qu'elle a coûté |

`runs watch` rattrape les événements manqués, puis suit en direct, et se reconnecte tout seul si la connexion tombe.

### Approbations : `approvals`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Les approbations demandées par les bots (`pending` par défaut) |
| `casama approvals approve <approval id> [--always]` | Autoriser ce qu'un bot demande à faire ; `--always` autorise aussi cet outil à l'avenir |
| `casama approvals deny <approval id>` | Refuser |

### Routines : `routines`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama routines list [--bot <bot>]` | Les routines de l'espace de travail, ou celles d'un bot |
| `casama routines show <routine id>` | Une routine : programmation, état et instructions |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Créer une routine pour un bot |
| `casama routines edit <routine id> [options]` | Modifier une routine. Seules les options passées changent. |
| `casama routines run <routine id> [--watch]` | Lancer une routine maintenant ; `-w` suit l'exécution en flux jusqu'à sa fin |
| `casama routines delete <routine id> --yes` | Supprimer une routine |

Options de `routines create` et `routines edit` :

| Option | Signification |
| --- | --- |
| `--name <name>` | Nom de la routine |
| `--schedule <cron>` | Programmation cron, comme `"0 9 * * 1-5"` (en semaine à 9 h) |
| `--at <time>` | S'exécuter plutôt une seule fois à ce moment, comme `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Ce que le bot doit faire, ou `@file` |
| `--timezone <zone>` | Fuseau IANA, comme `Europe/Berlin` |
| `--ends-at <date>` | S'arrêter après cette date |
| `--max-runs <n>` | S'arrêter après ce nombre d'exécutions |
| `--notify`, `--no-notify` | Vous prévenir quand elle se termine |
| `--enable`, `--disable` | `edit` uniquement : activer ou désactiver la routine |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Tâches : `tasks`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Les tâches de l'espace de travail. Les tâches terminées sont masquées, sauf si vous passez `--all`. `-s` est la forme courte de `--status`. |
| `casama tasks add <title> [options]` | Ajouter une tâche |
| `casama tasks edit <id> [options]` | Modifier une tâche. Seules les options passées changent. |
| `casama tasks done <id>` | Marquer une tâche comme terminée |
| `casama tasks comment <id> <text>` | Ajouter un commentaire |
| `casama tasks comments <id>` | Afficher les commentaires d'une tâche |
| `casama tasks delete <id> --yes` | Supprimer une tâche et ses commentaires |

Options de `tasks add` et `tasks edit` :

| Option | Signification |
| --- | --- |
| `--title <title>` | `edit` uniquement : nouveau titre |
| `--bot <bot>` | Confier la tâche à ce bot (nom ou identifiant) |
| `--due <date>` | Date d'échéance, comme `2026-12-01` |
| `--notes <text>` | Détails, ou `@file` |
| `--status <status>` | `todo` (par défaut pour `add`), `in_progress`, `in_review`, `blocked` ou `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` ou `none` |
| `--label <label>` | `add` uniquement : une étiquette ; répétez l'option pour en ajouter d'autres |
| `--done` | `edit` uniquement : marquer comme terminée |

### Suivis : `watchers`

Un suivi surveille une page et réveille un bot quand elle change.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama watchers list <bot>` | Les suivis d'un bot |
| `casama watchers add <bot> <url> [options]` | Surveiller une page |
| `casama watchers edit <id> --pause\|--resume` | Arrêter les vérifications pour l'instant, ou les reprendre |
| `casama watchers delete <id> --yes` | Arrêter et supprimer un suivi |

Options de `watchers add` :

| Option | Signification |
| --- | --- |
| `--name <name>` | Un nom pour le suivi (par défaut : l'adresse) |
| `--anchor <text>` | Comparer à partir de ce texte (un libellé juste avant la partie qui compte) |
| `--chars <n>` | Combien de caractères comparer après l'ancre |
| `--condition <words>` | Ce qui compte comme un changement justifiant de réveiller le bot, en toutes lettres |
| `--every <minutes>` | Vérifier toutes les N minutes |
| `--where server\|mine` | `server` lit les pages publiques ; `mine` lit les pages nécessitant une connexion dans votre propre navigateur |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Mémoire : `memory`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Les souvenirs d'un bot, les épinglés en premier (marqués `*`). `-s` est la forme courte de `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Modifier le texte d'un souvenir ou l'épingler pour qu'il soit toujours retenu |
| `casama memory delete <bot> <memory id> --yes` | Faire oublier un souvenir à un bot |
| `casama memory import <bot> <file or -> [--dry-run]` | Enregistrer des souvenirs à partir de la réponse qu'un autre assistant a donnée à `import-prompt` ; `-` lit l'entrée standard. `--dry-run` montre ce qui serait enregistré sans rien enregistrer. |
| `casama memory import-prompt` | Afficher un prompt à coller dans un autre assistant (ChatGPT, Claude) pour qu'il liste ce qu'il sait de vous |

### Utilisation : `usage`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama usage [--period day\|month]` | Coût et jetons par bot depuis le début de la journée ou du mois (`month` par défaut). Le temps d'ordinateur utilisé hors de tout bot apparaît sur sa propre ligne. |

### Ordinateurs : `computer`

Chaque commande `computer` sauf `status` agit sur un seul ordinateur : `--computer <id>` (`-c`), ou l'ordinateur d'équipe de l'espace de travail si vous l'omettez. Toutes acceptent `--org`.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama computer status` | Les ordinateurs de l'espace de travail : identifiant, nom, état, profil et dernière activité |
| `casama computer start` | Démarrer l'ordinateur, ou le sortir de veille |
| `casama computer stop` | Enregistrer ses fichiers dans le stockage et le mettre en veille |
| `casama computer shell` | Y ouvrir un terminal interactif ; tapez `exit` pour en sortir |
| `casama computer files ls [path]` | Lister un dossier |
| `casama computer files get <path> [-O <local file>]` | Télécharger un fichier vers stdout, ou vers un fichier avec `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Téléverser un fichier |
| `casama computer files rm <path>` | Supprimer un fichier |
| `casama computer checkpoints` | Les points de restauration, des plus récents aux plus anciens |
| `casama computer restore <checkpoint id>` | Revenir à un point de restauration. Cela remplace les fichiers de l'ordinateur. |
| `casama computer checkpoint [--label <name>]` | Créer un point de restauration maintenant (libellé par défaut : `Saved from the CLI`) |
| `casama computer restart` | Mettre en veille et redémarrer. Les fichiers sont conservés. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Réinitialiser avec un système neuf, en conservant vos fichiers. `--erase` vide aussi le dossier personnel, comme sur un nouvel ordinateur. Un point de restauration est d'abord enregistré, sauf avec `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Redémarrer tout de suite sur le système plus récent. Les fichiers sont conservés ; les fenêtres et programmes ouverts se ferment. `--force` redémarre même pendant l'exécution d'une commande. |
| `casama computer processes` | Les programmes qui tournent sur l'ordinateur |
| `casama computer kill <pid>` | Arrêter un programme par son PID (voir `processes`) |
| `casama computer screenshot [-O <file>]` | Enregistrer une capture de l'écran (`screenshot.png` par défaut) |
| `casama computer vitals` | Utilisation actuelle du processeur, de la mémoire et du disque |
| `casama computer storage` | Espace disque utilisé, par catégorie |
| `casama computer storage-clean [--yes]` | Libérer de l'espace en supprimant les caches et les fichiers temporaires (jamais `~/workspace`) |
| `casama computer history` | Ce qui est arrivé à l'ordinateur, du plus récent au plus ancien |
| `casama computer usage` | Temps d'ordinateur et coût de ce mois-ci |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Voir [Ordinateurs](/guide/computers) pour savoir ce qu'est l'ordinateur d'un bot.

### Compétences : `skills`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama skills catalog [query]` | Les compétences que vous pouvez installer ; ajoutez des mots pour chercher |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Installer une compétence du catalogue, ou une compétence depuis une URL GitHub. `--bot` l'installe pour un seul bot ; `--gallery` indique que l'identifiant est un identifiant de la galerie. Une compétence GitHub affiche d'abord un aperçu ; `--yes` l'installe. |
| `casama skills stats <skill id>` | À quelle fréquence une compétence est utilisée et à quelle fréquence elle fonctionne |
| `casama skills update <skill id> [--yes]` | Afficher la mise à jour en attente d'une compétence ; `--yes` l'applique |

### Plugins : `plugins`

Les plugins ajoutent à un bot des compétences et des outils provenant d'un dépôt Git. Voir [Plugins](/develop/plugins).

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama plugins list --bot <bot>` | Les plugins installés sur un bot |
| `casama plugins preview <git url> [--commit <sha>]` | Ce qu'un plugin installerait et ce à quoi il peut accéder |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Installer un plugin. Affiche d'abord l'aperçu ; `--yes` l'installe. Un `--secret NAME` seul demande la valeur. `--device` l'exécute sur votre propre ordinateur. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Afficher ce que change une mise à jour ; `--yes` l'applique |
| `casama plugins settings <plugin id> key=value...` | Modifier les réglages d'un plugin |
| `casama plugins remove <plugin id> --yes` | Retirer un plugin de son bot |

### Apps : `apps`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama apps list [--connected]` | Les apps que vous pouvez connecter (Slack, GitHub, ...) et celles qui sont connectées ; `--connected` n'affiche que vos connexions, avec leurs identifiants |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Connecter une app. La connexion s'ouvre dans votre navigateur et la commande l'attend jusqu'à 3 minutes. Par défaut, la méthode est la meilleure que propose l'app ; sans `--api-key`, la clé est demandée. |
| `casama apps test <connection id \| app id \| name>` | Vérifier qu'une connexion fonctionne et lister ses outils |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Changer le niveau de risque d'un outil, pour que les bots demandent d'abord ; répétez `--risk` pour en modifier d'autres |
| `casama apps remove <connection> --yes` | Déconnecter une app |

### Secrets : `secrets`

Les secrets sont des clés API et des mots de passe que les bots peuvent utiliser. La CLI n'affiche jamais leurs valeurs.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama secrets list` | Les noms des secrets et où ils peuvent être utilisés |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Enregistrer un secret. `--host` est un hôte auquel il peut être envoyé ; répétez l'option pour en ajouter d'autres. `--bot` le limite à un bot (par défaut : tous) ; répétez l'option pour en ajouter d'autres. `--kind totp` enregistre une graine de connexion en deux étapes. Sans `--value`, la valeur est demandée et rien ne s'affiche. |
| `casama secrets remove <id \| name> --yes` | Supprimer un secret |
| `casama secrets requests [--all]` | Les secrets que les bots vous demandent ; `--all` inclut les demandes traitées et expirées |
| `casama secrets fulfill <request id> [--value <secret>]` | Donner à un bot le secret qu'il a demandé. Sans `--value`, la valeur est demandée. |
| `casama secrets decline <request id>` | Répondre non à un bot |

### Connaissances : `knowledge`

Les sources de connaissances sont des sites web, des dépôts et des fichiers dans lesquels les bots peuvent chercher.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Les sources de connaissances de l'espace de travail, ou celles d'un bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Ajouter une source |
| `casama knowledge sync <id>` | Relire une source maintenant |
| `casama knowledge remove <id> --yes` | Supprimer une source et ce qui en a été lu |

Options de `knowledge add` :

| Option | Signification |
| --- | --- |
| `-b`, `--bot <bot>` | Réserver la source à un seul bot (par défaut : tout l'espace de travail) |
| `--url <url>` | Un site web à lire |
| `--max-pages <n>` | Le nombre de pages à lire sur le site web |
| `--repo <url>` | L'URL d'un dépôt GitHub |
| `--sync-every-hours <n>` | Relire le dépôt à cette fréquence |
| `-f`, `--file <file>` | Un fichier à téléverser ; répétez l'option pour en ajouter d'autres |
| `--integration <id>` | L'identifiant d'une connexion à lire, utilisé avec `--documents` |
| `--documents <json>` | Une liste JSON de `{tool, args, title}`, ou `@file` |

### Canaux : `channels`

Les canaux sont les endroits où l'on peut joindre un bot.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama channels list --bot <bot>` | Les canaux d'un bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Ajouter un canal. `<kind>` vaut `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` ou `jira`. Chaque option peut être répétée ; un `--secret key` seul demande la valeur. Pour Slack, utilisez `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Connecter un bot à Slack. Ouvre la page d'installation de Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Renommer un canal, remplacer les expéditeurs autorisés, ou l'activer ou le désactiver |
| `casama channels events <id>` | Les messages récents entrants et sortants d'un canal |
| `casama channels remove <id> --yes` | Supprimer un canal |

### Projets : `projects`

Un projet a un objectif, un plan et des jalons qu'un bot principal mène à bien.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama projects list` | Les projets de l'espace de travail |
| `casama projects show <project id>` | Un projet avec son plan et ses jalons |
| `casama projects create <name> --bot <bot> [options]` | Lancer un projet mené par un bot |
| `casama projects edit <project id> [options]` | Modifier un projet. Seules les options passées changent. |
| `casama projects approve-plan <project id>` | Approuver le plan proposé pour que le bot se mette au travail |
| `casama projects signoff <project id> <milestone id>` | Valider un jalon terminé |

Options de `projects create` et `projects edit` :

| Option | Signification |
| --- | --- |
| `--title <title>` | `edit` uniquement : nouveau nom |
| `--status <status>` | `edit` uniquement : `active`, `paused`, `cancelled` ou `done` |
| `--goal <text>` | À quoi sert le projet, ou `@file` |
| `--done <text>` | Quand il est considéré comme terminé, ou `@file` |
| `--plan <markdown>` | `edit` uniquement : le plan, ou `@file` |
| `--budget <usd>` | Plafond de dépenses en USD |
| `--deadline <date>` | Date d'échéance, comme `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Laisser le bot continuer à travailler sans demander |

### Bibliothèque : `library`

La Bibliothèque contient les fichiers et les pages créés par vos bots.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama library list [options]` | Les fichiers et pages créés par les bots |
| `casama library show <id>` | Les détails d'un fichier ou d'une page |
| `casama library download <id> [--out <path>]` | Enregistrer un fichier ou une page sur cet ordinateur. `-O` est la forme courte de `--out` : un fichier ou un dossier (par défaut : le nom de l'élément, dans le dossier courant). |
| `casama library duplicate <id>` | Créer une copie |
| `casama library rename <id> <new title>` | Lui donner un nouveau titre |
| `casama library delete <id> --yes` | Le supprimer. Il peut être restauré pendant 30 jours, puis il disparaît. |
| `casama library restore <id>` | Récupérer un élément supprimé au cours des 30 derniers jours (voir `list --deleted`) |

Options de `library list` :

| Option | Signification |
| --- | --- |
| `--project <id>` | Uniquement ce projet |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` ou `file` |
| `-s`, `--search <words>` | Chercher dans les titres |
| `--bot <bot>` | Uniquement ce que ce bot a créé |
| `--deleted` | Afficher ce qui a été supprimé au cours des 30 derniers jours |
| `--limit <n>` | Combien, de 1 à 100 |

### Facturation : `billing`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama billing show` | Forfait, période, places et crédits |
| `casama billing usage` | L'utilisation facturable de ce mois-ci et les dernières écritures de crédits |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Lancer le paiement d'un forfait (la période par défaut est `monthly`). Un changement de forfait peut vous être facturé : sans `--yes`, la commande se contente donc d'indiquer ce qui se passerait. Elle ouvre la page de paiement, sauf avec `--no-browser`. |
| `casama billing portal [--no-browser]` | Ouvrir la page de gestion des moyens de paiement et des factures. Avec `--no-browser`, affiche uniquement le lien. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Routines et compétences sous forme de fichiers : `files`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama files export <folder>` | Écrire les routines et compétences de l'espace de travail dans un dossier |
| `casama files import <folder> [--dry-run]` | Créer et mettre à jour des routines et compétences à partir d'un dossier. Se termine avec le code 1 si un fichier contenait une erreur. |

Les deux sont réservées aux admins de l'espace de travail. `import` ignore les fichiers et dossiers dont le nom commence par `.` (`.git` ne risque donc rien), ne supprime jamais rien, et affiche `+` pour les créations, `~` pour les mises à jour et `!` pour les erreurs. Voir [Routines et compétences sous forme de fichiers](/develop/workspace-files) pour le format.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Sites et noms de domaine : `sites` et `domains`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama sites list` | Les sites publiés de l'espace de travail |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Mettre une page en ligne à `<name>.<sites zone>` ; la page devient publique |
| `casama sites unpublish <page id>` | La retirer du web ; la page redevient privée |
| `casama domains list` | Les noms de domaine et leurs états |
| `casama domains show <domain>` | Les hôtes, les états et les enregistrements DNS à ajouter, avec ce que le DNS affiche actuellement |
| `casama domains connect <name> [--page <page id>]` | Connecter un nom de domaine qui vous appartient (admins) et afficher les enregistrements à ajouter |
| `casama domains check <domain>` | Vérifier le DNS et le certificat maintenant |
| `casama domains disconnect <domain>` | Le déconnecter ; un nom de domaine acheté reste enregistré |

`<domain>` est un nom ou un identifiant. L'achat, le renouvellement et le transfert sortant d'un nom de domaine se font dans l'app. Voir [Sites et noms de domaine](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Auto-hébergement : `selfhost`

`selfhost` installe et fait tourner un serveur [auto-hébergé](/self-hosting/) avec Docker Compose. Il ne nécessite aucun code source : `install` télécharge la release. Lancez les autres commandes depuis votre dossier d'installation, ou désignez-le avec `--dir <path>` (ou `CASAMA_SELFHOST_DIR`). `--dir` se place juste après `selfhost` : `casama selfhost --dir /srv/casama status`. Quand l'accès à distance est activé, `up`, `down`, `status` et `logs` incluent le connecteur Casama Link (son service s'appelle `connector`).

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Télécharger la dernière release, écrire ses réglages et secrets, récupérer les images et démarrer le serveur |
| `casama selfhost update` | Sauvegarder, installer la dernière release et vérifier son état ; revient aux images précédentes si la vérification échoue |
| `casama selfhost license` | Voir la licence du serveur, ou lui en attribuer une. Voir [Licences](/self-hosting/licenses) |
| `casama selfhost license personal` | Obtenir la licence personnelle gratuite avec votre compte Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Faire tourner les bots du serveur sur les modèles de Casama Cloud, payés par l'un de vos espaces de travail Casama. La CLI doit être connectée au serveur en tant qu'admin |
| `casama selfhost cloud-models status` / `off` | Indique si le serveur utilise les modèles de Casama Cloud et qui paie ; `off` remet chaque bot sur la clé qu'il utilisait auparavant |
| `casama selfhost up` | Démarrer la stack |
| `casama selfhost down` | Arrêter la stack ; les données sont conservées |
| `casama selfhost status` | Les services et leur état |
| `casama selfhost logs [service...] [-f]` | Les 200 dernières lignes de log (services par défaut : `api` et `worker`) ; `-f` les suit en continu |
| `casama selfhost backup [options]` | Sauvegarder la base de données, sa clé Vault, les archives des ordinateurs, les fichiers de la Bibliothèque et `.env` dans un dossier horodaté |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Restaurer une sauvegarde. Cela remplace les données actuelles. |
| `casama selfhost remote on [options]` | Donner à un serveur installé sur votre propre ordinateur une adresse joignable depuis votre téléphone, via Casama Link : sans nom de domaine ni port ouvert. Approuvez un code dans un navigateur ; la stack redémarre avec l'adresse. |
| `casama selfhost remote off [-v]` | Revenir à cet ordinateur uniquement. Le lien et l'adresse sont conservés pour la prochaine fois. |
| `casama selfhost remote status` | L'adresse, si elle répond depuis l'extérieur et, sinon, où elle bloque |
| `casama selfhost remote link [options]` | Relier à Casama Cloud un serveur qui a son propre nom de domaine, pour que ses notifications arrivent dans les apps de l'App Store et de Google Play. Aucune adresse n'est créée. |

Options de `remote on` et `remote link` :

| Option | Signification |
| --- | --- |
| `--name <name>` | Le nom de ce serveur dans Casama Cloud (par défaut : le nom de cette machine) |
| `--relink` | Relier de nouveau, même si ce serveur a déjà une clé |
| `--no-browser` | Afficher uniquement le lien ; ne pas essayer d'ouvrir un navigateur |
| `-v`, `--verbose` | Afficher la sortie de l'installateur pendant le redémarrage du serveur |
| `--cloud <url>` | L'adresse de Casama Cloud, pour un cloud que vous gérez vous-même (ou `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | `remote on` uniquement. Permettre aux personnes que vous avez invitées de créer un compte pendant que l'accès à distance est activé, ou fermer les inscriptions. Si l'option est omise : fermées pour une nouvelle adresse, inchangées pour une adresse déjà active. |

`remote on` nécessite que la stack tourne et que votre propre compte existe déjà sur le serveur : l'accès à distance ferme les inscriptions, et d'ici là, le premier compte inscrit devient propriétaire du serveur. Créez-le d'abord dans l'app ou avec `casama signup`. Voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) pour en savoir plus.

Options de `install` : `--domain` (nom de domaine public avec HTTPS automatique) ou `--local` (cette machine uniquement, en HTTP simple). Voir [Installer sur un serveur](/self-hosting/server).

Options de `backup` :

| Option | Signification |
| --- | --- |
| `--out <folder>` | Où vont les sauvegardes (`casama-backups` par défaut) |
| `--encrypt` | Chiffrer chaque fichier avec [age](https://age-encryption.org) |
| `--recipient <key>` | Une clé publique age (`age1...`) ou une clé publique SSH pour laquelle chiffrer ; répétez l'option pour en ajouter d'autres. Également lue depuis `CASAMA_BACKUP_RECIPIENTS` (séparées par des virgules). |
| `--keep <n>` | Ne garder que les `n` sauvegardes les plus récentes dans `--out` |
| `--keep-days <n>` | Supprimer les sauvegardes de plus de `n` jours. Avec `--keep` en plus, une sauvegarde n'est supprimée que si elle sort des deux limites. |

Le chiffrement nécessite que le programme `age` soit installé. Une sauvegarde chiffrée nécessite `--identity` (votre fichier d'identité age) pour être restaurée. Une sauvegarde sans sa clé Vault se restaure, mais les secrets enregistrés (clés de modèles, connexions aux apps) doivent être saisis de nouveau, sauf si la nouvelle machine possède déjà la clé d'origine. Voir [Exploitation](/self-hosting/operations) pour la planification des sauvegardes et les mises à niveau.

### Démarrer un projet : `init`

`init` génère la structure d'un projet pour développer sur Casama, avec un `AGENTS.md` qui indique à votre agent de code les règles et limites du format, comment vérifier son travail et où se trouve la documentation. Il fonctionne hors ligne et ne nécessite aucune connexion.

| Commande | Ce qu'elle crée |
| --- | --- |
| `casama init plugin [folder]` | Un plugin [Agent Plugins 1.0](/develop/plugins) : `plugin.json`, `mcp.json` avec un serveur MCP Node sans dépendance dans `server/`, une compétence dans `skills/<name>/`, un `README.md` et un workflow GitHub qui lance la vérification du plugin |
| `casama init pack [folder]` | Un [pack](/develop/packs) : le plugin ci-dessus plus `com.casama/` avec un bot, une routine hebdomadaire et une question |
| `casama init skill [folder]` | Une [compétence](/guide/skills) : le dossier avec un `SKILL.md` portant son nom |
| `casama init bot [folder]` | Un [modèle de bot](/develop/bot-templates), `<name>.casama-bot.json`, avec un exemple de compétence et de routine |
| `casama init routine [folder]` | Un [fichier de routine](/develop/workspace-files#routine-files), `<name>.md`, pour `casama files import` |

Le dossier par défaut est le dossier courant, et le nom par défaut celui du dossier, en minuscules avec des tirets (`My Plugin` devient `my-plugin`). `--name <name>` (`-n`) le définit à la place : pour un plugin ou une compétence, ce doit déjà être un nom valide ; pour un bot ou une routine, c'est le nom affiché, et le fichier porte ce nom. `init` n'écrase jamais un fichier sauf si vous passez `--force` ; sinon, il n'écrit rien et se termine avec le code 1. Il affiche les fichiers écrits et la marche à suivre.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Chaque `AGENTS.md` renvoie vers [llms.txt](https://docs.casama.ai/llms.txt), la version `.md` de la page concernée, le kit pour agents de Casama pour Claude Code (`/plugin marketplace add casama-ai/casama`, puis `/plugin install casama-dev@casama`) et le serveur MCP de documentation à `https://api.casama.ai/mcp/docs`.

### Partir de la galerie : `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` écrit un bot de départ de la galerie sous forme de [modèle de bot](/develop/bot-templates) (`<id>.casama-bot.json` et un `AGENTS.md`), avec chaque question de configuration remplie avec sa réponse par défaut. `casama init --from-gallery plugin/<id> [folder]` copie depuis GitHub le dossier d'un plugin vérifié de la galerie, au commit exact que la galerie a vérifié. Le dossier par défaut porte l'identifiant de l'élément. Comme les autres commandes `init`, elle n'écrase jamais un fichier sauf si vous passez `--force`. Trouvez les identifiants avec `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Packs : `packs`

Les [packs](/develop/packs) apportent des bots, compétences, routines, apps et styles à un espace de travail en une seule installation.

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Montre ce qu'apporte un pack : bots, compétences, routines, apps, styles, outils, questions, secrets et ce à quoi il peut accéder |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | L'installe. Un lien installe le commit affiché par son aperçu ; un dossier de cet ordinateur est envoyé sous forme de fichiers. Répond 202 quand un admin approuve les packs dans cet espace de travail |
| `casama packs list` | Les packs installés |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Montre la nouvelle version sous forme de diff ; `--yes` l'applique. Ce que vous avez modifié reste à vous, sauf si `--take` le désigne |
| `casama packs remove <pack id> [--delete-bots]` | Le supprime ; ses bots et ce que vous avez modifié restent, sauf indication contraire |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Transforme des bots en dossier de pack, ou en lien de partage valable 30 jours. Les lignes qui ressemblent à des clés sont listées ; `--share` les refuse, sauf avec `--ignore-findings` |

Toutes acceptent `--org`, comme les autres commandes d'espace de travail.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### La galerie : `gallery`

| Commande | Ce qu'elle fait |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Cherche dans la [galerie](https://gallery.casama.ai) des compétences, apps, routines, bots, plugins, kits et styles. `--type` (`-t`) peut être indiqué plusieurs fois : `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Affiche le type et l'identifiant, la description et la page de chaque résultat. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Télécharge une copie de la galerie pour un serveur sans accès à Internet : tous les fichiers du catalogue, `manifest.json`, `manifest.sig` et les fichiers de chaque élément. |

`mirror` vérifie chaque fichier du catalogue par rapport au SHA-256 de `manifest.json`, et les fichiers de chaque élément par rapport au hash de son entrée dans le catalogue, avant d'écrire quoi que ce soit. Avec une clé publique (`--public-key`, ou `CASAMA_GALLERY_PUBLIC_KEY`), il vérifie aussi `manifest.sig`, la signature Ed25519 du catalogue, et refuse une signature absente ou incorrecte. Sans clé, il indique que la signature de la copie n'est pas vérifiée. `--json-only` ignore les fichiers des éléments. Servez le dossier en HTTP et définissez `GALLERY_URL` du serveur sur son adresse (voir [Configuration](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Les deux commandes ne nécessitent aucune connexion. `--gallery <url>` (ou `CASAMA_GALLERY_URL`) les dirige, ainsi que `init --from-gallery`, vers un autre catalogue organisé de la même façon.

## Scripts avec JSON

Avec `--json`, une commande affiche son résultat en JSON sur stdout, généralement le corps de réponse de l'API lui-même :

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` et `runs watch` affichent une enveloppe d'événement d'exécution par ligne (JSON Lines), de même forme que les [événements de l'API HTTP](/develop/api#the-event-envelope) :

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Les erreurs vont sur stderr sous la forme `{"error": "<code>", "message": "..."}`. Le code est le code de problème de l'API quand il y en a un (`forbidden`, `run_finished`, ...), ou l'un de ceux de la CLI : `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error`, et `http_<status>` (par exemple `http_502` : le serveur a répondu par une erreur qui n'était pas un corps de problème, souvent à cause d'un proxy ou d'une adresse erronée). Les commandes plus récentes ajoutent `file_not_found` (un `@file` ou un fichier en argument qui n'existe pas), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` n'a trouvé aucune adresse), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` et `connect_expired` (`apps connect`). `selfhost` ajoute `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` et `no_account`, et `selfhost remote` transmet les codes de Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` ajoute `file_exists`. `gallery` et `init --from-gallery` ajoutent `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` et `plugin_too_big`.
- Les invites (mot de passe, code en deux étapes) lisent d'abord les variables d'environnement, pour que les scripts n'attendent jamais de saisie : `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Variables d'environnement

| Variable | Utilisée pour |
| --- | --- |
| `CASAMA_API_URL` | L'adresse de l'API, quand `--api` n'est pas indiqué |
| `CASAMA_CONFIG_DIR` | Le dossier de configuration à utiliser à la place de `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` pour `login` et `signup` |
| `CASAMA_PASSWORD` | Le mot de passe pour `login` et `signup` |
| `CASAMA_2FA_CODE` | Le code de connexion en deux étapes pour `login` |
| `CASAMA_MODEL_KEY` | La clé pour `credential add` |
| `CASAMA_APP_KEY` | La clé API pour `apps connect --method api_key`, quand `--api-key` n'est pas indiqué |
| `CASAMA_SECRET_VALUE` | La valeur pour `secrets add` et `secrets fulfill`, quand `--value` n'est pas indiqué |
| `CASAMA_SELFHOST_DIR` | Le dossier d'installation pour `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Les destinataires age pour `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | L'adresse de Casama Cloud pour `selfhost remote`, quand `--cloud` n'est pas indiqué |
| `CASAMA_GALLERY_URL` | L'adresse de la galerie pour `gallery` et `init --from-gallery`, quand `--gallery` n'est pas indiqué |
| `CASAMA_GALLERY_PUBLIC_KEY` | La clé publique avec laquelle `gallery mirror` vérifie `manifest.sig`, quand `--public-key` n'est pas indiqué |

## Codes de sortie

| Code | Signification |
| --- | --- |
| 0 | Succès |
| 1 | Une erreur (affichée sur stderr), une exécution qui a échoué (`chat`, `runs watch`), une clé qui ne fonctionne pas (`credential test`), ou des fichiers contenant des erreurs (`files import`) |
| 64 | Mauvaise utilisation : argument manquant ou option inconnue |
| 130 | Vous avez appuyé deux fois sur Ctrl+C pendant une exécution |

La plupart des commandes `selfhost` se terminent avec le code du programme qu'elles ont lancé (`docker`).

## Voir aussi

- [API HTTP](/develop/api) : ce qu'appelle la CLI
- [SDK Dart](/develop/sdk) : la bibliothèque sur laquelle repose la CLI
- [Routines et compétences sous forme de fichiers](/develop/workspace-files)
- [Auto-hébergement](/self-hosting/)
- [Ordinateurs](/guide/computers)
