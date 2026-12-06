# Plugins

Un plugin donne à un bot de nouvelles compétences et de nouveaux outils en une seule installation. Casama lit le format ouvert [Agent Plugins 1.0](https://agent-plugins.org) : un plugin est donc un dossier sur GitHub avec un `plugin.json`, et en option un `mcp.json` (serveurs d'outils) et un dossier `skills/`. Un plugin écrit pour une autre app qui lit ce format fonctionne aussi dans Casama.

On installe un plugin en collant son lien GitHub dans les réglages d'un bot, sous **Plugins**. La personne voit ce qu'il ajoute avant que quoi que ce soit ne s'exécute, et Casama installe exactement le commit qu'elle a vérifié.

Un plugin peut aussi apporter des bots complets, des routines, des apps et des styles à un espace de travail : c'est un [pack](./packs.md), le même dossier auquel on ajoute un dossier `com.casama/`.

Le plus rapide est de partir de l'exemple, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) : une compétence de réunion quotidienne plus un petit serveur de notes avec un secret.

## Le contenu d'un plugin

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` doit être l'adresse 1.0.0 ci-dessus. Les autres versions sont refusées.
- `name` : lettres minuscules, chiffres, points et tirets, jusqu'à 64 caractères, commençant et finissant par une lettre ou un chiffre, sans `--` ni `..`. Il ne peut pas changer d'une version à l'autre : une mise à jour avec un nouveau nom est refusée.
- `version`, `description`, `homepage`, `repository` et `license` sont des chaînes ; `keywords` est une liste de chaînes ; `author` n'a que `name`, `email` et `url`.
- Les autres champs de premier niveau sont ignorés, avec un avertissement. Placez les réglages propres à une app sous `extensions`.

### Compétences

Chaque dossier direct de `skills/` qui contient un `SKILL.md` est une compétence, selon l'organisation ouverte [Agent Skills](https://agentskills.io) :

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name` : lettres minuscules, chiffres, `-` et `_`, jusqu'à 63 caractères. Utilisez le nom du dossier.
- `description` est obligatoire ; Casama en garde les 300 premiers caractères. Le bot la voit quand il choisit une compétence : indiquez donc quand l'utiliser.
- Les autres fichiers de la compétence l'accompagnent sur l'ordinateur du bot (`~/skills/<name>/`), en conservant le bit exécutable. Jusqu'à 60 fichiers, 1 Mo chacun et 5 Mo au total, avec des noms composés de lettres, chiffres, `.`, `_`, `-` et `/`.
- Une compétence défectueuse est ignorée avec un avertissement ; le reste du plugin s'installe quand même.

### Serveurs MCP (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Deux types de serveurs :

| Type | Où il tourne | Champs |
| --- | --- | --- |
| `stdio` | Dans l'ordinateur du bot, démarré par Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` ou `sse` | Votre propre serveur, appelé par Casama | `url`, `headers` |

Règles pour les serveurs `stdio` :

- `command` est un seul programme (`node`, `python3`) ou un chemin dans le plugin commençant par `./` (`./bin/server`). Pas de lignes shell, pas d'espaces.
- `${PLUGIN_ROOT}` (l'emplacement des fichiers du plugin) et `${PLUGIN_DATA}` (un dossier qui survit aux mises à jour) sont remplacés, uniquement dans `args`, les valeurs de `env` et `cwd`. Le serveur les reçoit aussi sous forme de variables d'environnement `PLUGIN_ROOT` et `PLUGIN_DATA` ; `env` ne peut pas définir ces deux-là lui-même.
- `cwd` reste dans le plugin ou dans son dossier de données. Sans `cwd`, le serveur démarre dans `PLUGIN_ROOT`.

Règles pour les serveurs distants :

- `url` utilise https (http simple uniquement pour `localhost`, `127.x` et `::1`), sans nom d'utilisateur, mot de passe ni `#fragment`.
- Les noms d'en-têtes doivent être valides et ne pas se répéter.

Un serveur avec tout autre champ, ou qui enfreint une règle, est ignoré avec un avertissement. Un `mcp.json` défectueux (pas du JSON, un autre `$schema`, pas de `mcpServers`, ou un autre champ de premier niveau) désactive uniquement les serveurs du plugin ; ses compétences s'installent quand même.

## Secrets

Le format n'offre aucun moyen de déclarer des secrets, et interdit de les placer dans `env` ou `headers`. Casama en ajoute un, sous sa propre extension :

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name` : lettres majuscules, chiffres et `_`, commençant par une lettre, jusqu'à 64 caractères.
- `server` : la clé d'un serveur dans `mcp.json`.
- Pour un serveur `stdio`, `env` désigne la variable d'environnement qui reçoit la valeur. Pour un serveur distant, `header` désigne l'en-tête, et `format` (facultatif, doit contenir `{{value}}`) lui donne sa forme.
- `description` est affichée à la personne qui installe (300 premiers caractères). Indiquez où obtenir la valeur.
- Un secret sans `name` valide, sans `server` connu, ou sans l'`env` ou le `header` dont son serveur a besoin, est ignoré avec un avertissement.

La personne qui installe doit saisir chaque secret avant l'installation. Les valeurs sont stockées dans le coffre de Casama, jamais dans les réglages du plugin et jamais montrées au modèle, et elles sont conservées lors des mises à jour.

## Réglages

Les valeurs non secrètes, comme un nom de dossier ou une région, sont des réglages. On les déclare à côté des secrets, avec une valeur par défaut ; elles se modifient ensuite sur la page du plugin (ou avec `PATCH /v1/plugins/{id}/settings`) et sont stockées dans les réglages de la connexion, pas dans le coffre :

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Les règles sont les mêmes que pour les secrets : `env` pour un serveur `stdio`, `header` (et un `format` facultatif) pour un serveur distant. Jusqu'à 20 réglages ; un réglage ne peut pas porter le nom d'un secret, et les valeurs tiennent sur une ligne de 500 caractères au maximum. Les réglages sont conservés lors des mises à jour.

## L'ordinateur du bot

Les serveurs `stdio` tournent dans l'ordinateur Linux isolé du bot, jamais sur les serveurs de Casama. Écrivez-les pour cet environnement :

- **Ubuntu 24.04** avec **Node.js 24**, **Python 3** (avec `pip` et `venv`), bash, git, curl, jq et ripgrep, plus Chromium et Playwright. Pour tout le reste, livrez-le dans le plugin.
- Tourne sous un utilisateur non privilégié (`casama`). Le dossier personnel est le seul emplacement durable et accessible en écriture, avec `/tmp`. Vos fichiers sont dans `~/.casama/plugins/<name>/` et vos données dans `~/.casama/plugin-data/<name>/`.
- **Rien n'est installé pour vous.** Casama copie les fichiers du plugin ; il ne lance ni `npm install` ni `pip install`. Empaquetez votre serveur en un seul fichier (pour Node, `esbuild --bundle --platform=node`) ou commitez ce dont il a besoin. `npx` fonctionne, mais télécharge le package au premier démarrage, et le serveur a **30 secondes** pour répondre à `initialize`.
- **Le réseau** passe par un proxy de sortie qui bloque les adresses privées et de métadonnées cloud. Les serveurs locaux d'un plugin ne peuvent pas atteindre les réseaux privés, par conception.
- Par défaut, l'ordinateur se met en veille après 5 minutes d'inactivité (on peut choisir 15, 30 ou 60), et un serveur inactif est arrêté au bout de 10 minutes ; Casama le redémarre au prochain appel. Conservez l'état dans `PLUGIN_DATA`, pas en mémoire.
- Écrivez les logs sur stderr. stdout est le canal MCP (un message JSON-RPC par ligne).
- Marquez les fichiers exécutables comme tels dans git (`git update-index --chmod=+x bin/server`), ou lancez-les avec `node` ou `python3`.

## Sur l'ordinateur personnel d'une personne

Quand la personne qui installe un plugin a associé l'app de bureau Casama avec **Outils locaux (MCP)** activé, et que cet ordinateur est en ligne, elle peut choisir d'y faire tourner les serveurs `stdio` du plugin au lieu de l'ordinateur du bot (`device_id` sur `POST /v1/plugins` ou `POST /v1/packs`). Les serveurs distants ne sont pas concernés. Alors :

- Casama copie le package dans `~/.casama/plugins/<name>/` sur cet ordinateur, avec les données dans `~/.casama/plugin-data/<name>/` ; les chemins `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` et `./` y sont résolus. Ces dossiers se trouvent hors des dossiers que la personne a partagés avec les bots : les bots ne peuvent donc pas modifier le code.
- Les secrets et les réglages remplissent l'environnement comme sur l'ordinateur du bot. Les commandes s'exécutent sur le macOS, Windows ou Linux de la personne avec ce qui y est installé : indiquez donc ce dont votre serveur a besoin.
- Seules les exécutions qui agissent pour cette personne peuvent utiliser les outils ; dans les discussions des autres, ils ne sont pas proposés, et le bot explique pourquoi. Quand l'ordinateur est hors ligne, les appels le signalent.
- Seule cette personne peut mettre à jour le plugin ou modifier ses réglages ; toute personne qui gère le bot peut le supprimer, ce qui le supprime aussi de l'ordinateur.
- La page du plugin affiche « Runs on » avec le nom de l'ordinateur.

## Outils et approbations

Casama liste les outils de chaque serveur à l'installation (il démarre l'ordinateur du bot pour lister les outils `stdio`) et à chaque mise à jour. Le risque de chaque outil découle de ses annotations MCP :

| Annotation | Risque |
| --- | --- |
| `readOnlyHint: true` | faible |
| `destructiveHint: true` | élevé |
| aucune des deux | moyen |

Le réglage d'autonomie du bot détermine quels risques nécessitent d'abord l'approbation de quelqu'un (voir [Autonomie et approbations](/guide/autonomy)), et l'on peut changer le risque de n'importe quel outil, comme pour toute connexion. Annotez honnêtement : un outil en lecture seule qui s'exécute sans demander rend un plugin agréable à utiliser.

## Des cartes pour vos outils

Le résultat d'un outil parvient normalement à la personne par l'intermédiaire du bot, sous forme de texte. Un plugin peut plutôt l'afficher sous forme de carte : un fichier par outil, `com.casama/cards/<tool>.json`, qui désigne une carte du catalogue que les apps savent déjà afficher. Pas de nouveaux widgets, pas de HTML ni de vues web : la carte est dessinée nativement, dans le style propre de l'app.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** est obligatoire et vaut `1`. Un format plus récent est ignoré : une version plus ancienne de Casama affiche alors du texte.
- **`card`** est un composant du catalogue, et le reste du fichier contient ses champs : `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, les cartes en direct (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` et les autres ; une carte remplie par votre plugin indique votre plugin comme source et n'est pas actualisée par Casama), les cartes composées (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` et les autres), ou les composants de base (`Text`, `Image`, `Video`, …). Les champs sont ceux qu'accepte l'outil `ui.show` d'un bot (listés dans [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), la référence qu'un bot lit avec son outil `ui.catalog`). Pour une mise en page de plusieurs composants de base, indiquez plutôt `"components": [ … ]` (une liste à plat, dont un élément a `"id": "root"`).
- **Liaisons.** `{{result.path}}` lit le résultat de l'outil : son `structuredContent` MCP, ou à défaut son texte analysé comme du JSON. Les chemins sont de la forme `result.a.b` ou `result.items[0].name`. Une chaîne constituée d'une seule liaison conserve le type de la valeur (un nombre, une liste, `true`) : `"labels": "{{result.days}}"` donne ainsi ses libellés à un graphique. Une liaison sans valeur omet un champ facultatif ; au sein d'un autre texte, elle devient vide.
- **Listes.** Dans la liste d'une carte (`rows`, `items`, `events`, `messages`, `markers`, …), une ligne avec `"each": "result.items"` se répète une fois par élément, avec `{{item.x}}` et `{{index}}` (à partir de 0). `"max"` en limite le nombre (20 par défaut, 60 au maximum).
- **`when`** (facultatif) est un chemin. La carte ne s'affiche que s'il a une valeur (ni absente, ni vide, ni `false`, ni une liste vide) ; sinon, le résultat reste du texte.
- **Les boutons** sont ceux que la carte possède déjà, et comme tout bouton d'une carte de bot, ils envoient la réponse de la personne sous forme de message. Une carte n'appelle jamais d'outil : les approbations et les règles s'appliquent donc toujours.

Après l'exécution de l'outil, Casama remplit la carte, vérifie la carte remplie comme il vérifie un `ui.show` de bot, et l'affiche sous la réponse. Le bot reçoit le résultat brut comme avant, plus une ligne indiquant qu'il a été affiché sous forme de carte, pour qu'il ne le répète pas. Si la carte ne se remplit pas ou ne passe pas la vérification (champ obligatoire manquant, heure qui n'est pas au format ISO 8601, trop de lignes), le résultat reste du texte et la raison va dans le log du serveur. Les apps antérieures au composant d'une carte l'ignorent : faites donc aussi dire une ligne de texte au bot.

Le vérificateur refuse une carte dont le composant n'est pas dans le catalogue, une liaison qu'il ne peut pas remplir (`{{env.HOME}}`, un `{{` non fermé, `{{item.x}}` hors d'une ligne `each`) ou un champ du mauvais type. Une carte refusée est ignorée avec un avertissement (le plugin s'installe quand même) : `plugin-check --strict` échoue donc dessus ; plugin-check liste aussi les outils qui ont des cartes. Renvoyez `structuredContent` depuis vos outils pour que les cartes ne dépendent pas de la formulation du texte. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) affiche une pull request sous forme de carte Details et une liste de pull requests sous forme de Results.

## Vérifier votre plugin

`casama-plugin-check` lance les mêmes vérifications que Casama à l'installation, et ajoute des conseils pour ce qui s'installe bien mais échouerait sur l'ordinateur du bot (un fichier manquant, un programme absent de l'image, un script non exécutable, des fichiers non commités).

Sur GitHub, ajoutez-le au workflow de votre plugin :

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Il échoue quand Casama refuserait le plugin et (avec `strict: true`, la valeur par défaut) quand Casama ignorerait ou laisserait de côté quoi que ce soit. En local (Node 20+) :

```sh
npx @casama/plugin-check ../my-plugin
```

Les agents de code peuvent lancer la même vérification via l'outil `check_plugin` du [serveur MCP de Casama](/guide/mcp#docs-tools-for-building-on-casama).

Ajoutez `--json` pour obtenir le résultat en JSON, et `--strict` pour échouer aussi quand Casama ignorerait ou laisserait de côté quelque chose, comme le fait la GitHub Action par défaut.

## Publier et installer

1. Poussez le plugin vers un dépôt GitHub **public**. Il peut s'agir du dépôt entier ou d'un dossier de celui-ci.
2. Partagez le lien : `https://github.com/you/my-plugin`, ou un dossier ou une branche avec `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Dans Casama, ouvrez les réglages du bot → **Plugins** → **Ajouter un plugin**, et collez le lien. Casama affiche les compétences, la commande ou l'adresse de chaque serveur, les hôtes avec lesquels il communique, les secrets dont il a besoin et les éventuels avertissements, puis installe ce commit précis.

**L'annuaire des plugins :** la fenêtre **Ajouter un plugin** d'un bot liste aussi les **Plugins vérifiés** de la [galerie ouverte](https://gallery.casama.ai/#plugin). Pour y faire figurer le vôtre, ouvrez une pull request sur [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) avec un `plugins/<id>/plugin.json` qui indique le dossier du dépôt et le commit exact à vérifier. Les personnes qui l'ajoutent depuis l'annuaire obtiennent ce commit ; une version plus récente passe par une autre pull request qui modifie `commit`.

Un bot peut aussi suggérer un plugin dans la discussion. La carte ouvre la même fenêtre d'installation : la personne voit donc toujours ce qu'il ajoute et saisit ses secrets.

**Mises à jour :** poussez un nouveau commit. Les personnes appuient sur **Rechercher une mise à jour** sur la page du plugin et voient ce qui a changé (compétences et serveurs ajoutés, modifiés ou supprimés, nouveaux hôtes, nouveaux secrets) avant de mettre à jour. Taguez les releases et tenez `version` à jour pour que le changement soit facile à lire.

**Désinstaller** supprime les compétences, fichiers, serveurs et secrets du plugin.

### Installer avec l'API

Les étapes de l'app correspondent à l'[API HTTP](/develop/api), ce qui est pratique pour tester un plugin depuis un script. Prévisualisez d'abord ; l'aperçu indique le commit à installer :

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

La réponse liste `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` et `warnings`. Installez ce commit pour un bot, avec une valeur pour chaque secret :

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Ce qu'il fait |
| --- | --- |
| `GET /v1/plugin-directory` | Les plugins vérifiés de la galerie, chacun avec son commit épinglé |
| `POST /v1/plugins/preview` | Ce qu'ajouterait un plugin situé à une URL GitHub, au dernier commit ou au `commit` que vous passez |
| `POST /v1/plugins` | L'installer pour un bot, épinglé à un commit |
| `GET /v1/plugins?bot_id=...` | Les plugins d'un bot, avec l'état et les outils de chaque serveur |
| `GET /v1/plugins/{id}/update` | Le dernier commit et ce qui changerait |
| `POST /v1/plugins/{id}/update` | Mettre à jour vers un commit (`commit`, plus `secrets` pour les nouveaux) |
| `DELETE /v1/plugins/{id}` | Désinstaller |

## Limites

- Jusqu'à 400 fichiers et 10 Mo par plugin. Les liens symboliques sont exclus.
- Jusqu'à 100 cartes, de 64 Ko chacune, et 60 composants par carte.
- Les dépôts GitHub publics, ou privés quand l'espace de travail a un secret `GITHUB_TOKEN` autorisé pour `api.github.com`.
- Les plugins s'installent par bot, pas pour tout un espace de travail (un [pack](./packs.md) peut configurer plusieurs bots à la fois).
- Les serveurs `stdio` tournent sur l'ordinateur du bot, ou sur l'ordinateur personnel de la personne qui installe via l'app de bureau (voir [Sur l'ordinateur personnel d'une personne](#on-a-person-s-own-computer)). Deux bots qui ont le même plugin sur un même ordinateur partagent son dossier : c'est donc la dernière version installée ou mise à jour qui s'y trouve.

## Voir aussi

- [Packs](./packs.md) : des plugins qui apportent des bots, routines, apps et styles
- [Compétences](/guide/skills)
- [MCP hébergé](/guide/mcp)
- [Ordinateurs](/guide/computers) : l'environnement dans lequel tournent les serveurs `stdio`
- [Autonomie et approbations](/guide/autonomy)
- [Connexions](/guide/connections)
