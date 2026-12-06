# Format du catalogue de la galerie

La [galerie](https://gallery.casama.ai) est un dossier d'éléments auquel chacun peut contribuer par pull request sur [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Un vérificateur transforme les dossiers en quelques fichiers JSON que lisent les serveurs Casama, l'app et la galerie web. Cette page décrit les dossiers, chaque champ de `item.json`, les tests de compétences, les kits de démarrage et les fichiers écrits par le vérificateur. Tout dossier organisé de la même façon est un catalogue valide : vous pouvez donc gérer le vôtre.

## Dossiers

Chaque élément est un dossier nommé d'après son identifiant (lettres minuscules, chiffres et tirets) :

| Type | Dossier | Fichiers à côté de `item.json` | Licences |
| --- | --- | --- | --- |
| Thème | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Jeu de couleurs | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Fond d'écran | `wallpapers/<id>/` | `wallpaper.json`, son image | CC0-1.0, CC-BY-4.0 |
| Compétence | `skills/<id>/` | `SKILL.md`, les fichiers qu'elle utilise, un `tests.json` facultatif | MIT, Apache-2.0 |
| App | `apps/<id>/` | `app.json`, un `logo.svg` facultatif | CC0-1.0 |
| Bot de départ | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 ou CC-BY-4.0 |
| Idée de routine | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 ou CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Kit de démarrage | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Les documents de chaque type (`theme.json`, `app.json`, `bot.json` et les autres) sont décrits dans le [README](https://github.com/stackwares/casama-gallery#readme) du catalogue.

### Images de couverture

Les compétences, bots de départ, idées de routines, plugins et kits de démarrage peuvent avoir une couverture illustrée facultative, `cover.webp`, à côté de `item.json`. Ce doit être une vraie image WebP, carrée, de 256 à 1024 px de côté et de 80 Ko au maximum. La couverture sert uniquement à la présentation : elle reste en dehors des `files`, `sha256` et `size` de l'élément, donc en ajouter ou en changer une ne modifie jamais le hash de l'élément et n'apparaît pas comme une mise à jour. Quand elle est présente, l'entrée de l'index reçoit `cover` (par exemple `"sets/founder-kit/cover.webp"`, relatif à la racine du catalogue), et le serveur transmet à l'app une URL absolue sur l'adresse du catalogue lui-même. L'app l'affiche sur les cartes de la galerie et dans ses sélecteurs.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Champ | Forme | Règle |
| --- | --- | --- |
| `name` | chaîne | 1 à 60 caractères. |
| `author` | `{ name, url?, handle? }` | `name` jusqu'à 80 caractères, `url` en https. `handle` (`[a-z0-9-]`, jusqu'à 39) regroupe les éléments de l'auteur sur une page d'auteur ; sans lui, les éléments sont regroupés selon un slug du nom. |
| `license` | chaîne | L'une des licences du type, indiquées ci-dessus. |
| `tags` | string[] | Jusqu'à 8, chacun en `[a-z0-9-]` jusqu'à 24 caractères. |
| `category`, `icon` | chaîne | La catégorie de la compétence dans le catalogue (obligatoire pour les compétences) et un nom d'icône Lucide. |
| `featured` | booléen | Mis en avant comme coup de cœur. |
| `pick` | chaîne | Jusqu'à 140 caractères : pourquoi c'est un coup de cœur. Uniquement avec `featured: true`. |
| `retired` | booléen | Masqué des listes ; les personnes qui l'ont ajouté le conservent. |
| `replaced_by` | `{ type, id }` | Pour un élément retiré, ce qu'il faut utiliser à la place. Doit exister. |
| `version` | entier | Commence à 1. Augmentez-la quand l'élément change d'une façon qui justifie une mise à jour. |
| `added` | `YYYY-MM-DD` | **Obligatoire.** Le jour où il a rejoint la galerie. |
| `updated` | `YYYY-MM-DD` | Facultatif. Par défaut, la date la plus récente du changelog, sinon `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Du plus récent au plus ancien, versions décroissantes, la première étant égale à `version`. Obligatoire dès que `version` dépasse 1. `note` jusqu'à 160 caractères. `breaking: true` fait demander l'app avant la mise à jour. |
| `examples` | string[] | 1 à 3 prompts de 160 caractères au maximum que l'on peut essayer. Compétences, apps et bots. |
| `access` | objet | Ce à quoi l'élément peut toucher. Compétences, apps, routines, bots et plugins. Voir ci-dessous. |
| `needs` | `{ apps?, skills? }` | Ce dont une routine ou un bot a besoin au préalable. Voir ci-dessous. |
| `inputs` | question[] | Jusqu'à 6 questions posées quand une routine ou un bot est ajouté. Voir ci-dessous. |
| `remix_of` | `{ type, id }` | L'élément de la galerie dont il s'inspire. Doit exister. |
| `min_app`, `min_server` | `x.y.z` | La version minimale de l'app ou du serveur capable de l'utiliser. Les apps plus anciennes le masquent ; les serveurs plus anciens l'omettent. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Affiché dans la rangée saisonnière entre ces dates. Peut chevaucher la fin d'année (`12-01` à `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` et `writes` : jusqu'à 8 expressions simples de 40 caractères au maximum chacune, rédigées pour la personne qui l'ajoute (« fichiers que vous partagez », « crée et modifie des fichiers Word »).
- `runs_code` et `computer` : s'il exécute du code et s'il a besoin de l'ordinateur du bot. Une compétence qui apporte des scripts (fichiers `.py`, `.sh`, `.js` et similaires) reçoit toujours les deux, et indiquer `false` est une erreur.
- `credits` : `none`, `low`, `medium` ou `high`, une estimation approximative du coût d'une exécution.

Quand une mise à jour étend `access` (une nouvelle lecture ou écriture, ou du code là où il n'y en avait pas), l'app montre la différence et demande avant la mise à jour.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

Les `apps` sont des identifiants d'apps de la galerie ou d'apps intégrées (`gmail`, `google_calendar`, `slack`, `github` et les autres). Les `skills` sont des identifiants de compétences de la galerie. Installer l'élément installe aussi les compétences, et guide la personne dans la connexion de chaque app.

### inputs

Les questions posées quand une routine ou un bot est ajouté. Chaque réponse remplit `{{key}}` dans les `instructions_md` d'une routine, ou dans le `persona` et les `starters` d'un bot.

| Champ | Règle |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, unique. |
| `label` | 1 à 60 caractères. |
| `type` | `text`, `choice`, `time` (`HH:MM`, sur 24 heures) ou `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | `choice` uniquement : 2 à 8 options de 60 caractères au maximum. |
| `default` | Obligatoire, 1 à 120 caractères, adapté au type. Le formulaire démarre avec cette valeur, et les serveurs antérieurs aux inputs l'utilisent. |
| `help` | Facultatif, jusqu'à 120 caractères. |

Une entrée `time` nommée `time` peut aussi définir la programmation d'une routine :

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Chaque variable doit avoir une entrée, et chaque entrée doit être utilisée. Les réponses ne peuvent pas contenir `{` ni `}`.

## Tests de compétences

Un dossier de compétence peut contenir un `tests.json` avec 1 à 5 cas :

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` fait jusqu'à 500 caractères et `expect`, une grille d'évaluation en langage courant, jusqu'à 300. Le fichier fait partie de la compétence comme n'importe quel autre. Dans le dépôt Casama, `node scripts/gallery-skill-tests.mts` lance chaque prompt avec la compétence chargée et fait vérifier la réponse par un modèle au regard de `expect` (il faut `OPENROUTER_API_KEY` ; `GALLERY_TEST_MODEL` et `GALLERY_JUDGE_MODEL` choisissent les modèles). Il écrit `tested.json` :

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Une compétence qui a réussi sur sa version actuelle reçoit `tested: { version, date }` dans son entrée, que l'app affiche comme **Vérifié**.

## Kits de démarrage

`sets/<id>/set.json` regroupe des éléments que l'on ajoute souvent ensemble :

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` jusqu'à 200 caractères, `icon` un nom Lucide, et 2 à 12 éléments de type `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` ou `plugin`. Chacun doit figurer dans la galerie et ne pas être retiré. Les `tags` d'un kit (dans `item.json`) sont aussi ses mots-clés lors de la prise en main : un kit dont les tags partagent des mots avec ce que la personne dit vouloir faire lui est suggéré. Donnez au moins trois tags à un kit.

## Listes

`lists/<id>.json` contient du contenu que Casama lit à la place de sa copie intégrée (D-372). Ce n'est pas un élément : pas de dossier ni de `item.json`, juste un `name`, une `version`, une date `updated` et les champs de la liste. Une liste illisible, ou un champ omis, revient à la copie intégrée, et le texte de la galerie ne s'affiche dans l'app qu'en anglais.

| Fichier | Contenu |
| --- | --- |
| `search-words.json` | `words` : des mots supplémentaires qu'une recherche dans la galerie prend aussi en compte, `{ "email": ["mail", "inbox"] }`, jusqu'à 12 par clé. Lu par l'app, le `gallery.search` des bots et le serveur MCP. |
| `welcome.json` | `focus` : les choix de la discussion de bienvenue par identifiant fixe (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), chacun avec `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), jusqu'à 4 `starters` (identifiants de bots) et 4 `apps`. |
| `starters.json` | Les suggestions des écrans vides : `library` (jusqu'à 9 entrées avec `id`, `label`, `prompt`, `icon` Lucide, `hue`), `tasks` et `support` (jusqu'à 6 entrées avec `id`, `text`). |
| `app-curation.json` | Les champs d'affichage des apps intégrées uniquement : `apps` (`id`, et en option `name`, `description`, `color`, `featured`), `order`, et `starter_apps` (jusqu'à 8 identifiants pour une discussion vide). La connexion, les scopes et les adresses des serveurs restent dans le code. |

Le vérificateur les écrit dans `lists.json` sous forme d'entrées `{ type: "list", id, name, version, updated, document }`. Les serveurs ne lisent `lists.json` que depuis la galerie principale, jamais depuis un catalogue ajouté.

Les 26 bots de départ intégrés à Casama se trouvent aussi dans `bots/` sous leurs propres identifiants, et la copie de la galerie l'emporte sur la version intégrée.

## Packs

Un pack est listé comme n'importe quel plugin : une entrée `plugins/<id>/plugin.json` épinglée à un commit vérifié. Quand le dossier à ce commit contient un `com.casama/pack.json`, le serveur l'affiche dans le rayon **Packs** avec son contenu (déterminé à partir du dossier, mis en cache par commit), et les kits de démarrage apparaissent dans le même rayon. Installer un pack de l'annuaire compte dans l'utilisation et les récompenses de l'entrée du plugin. Voir [Packs](/develop/packs) pour le format.

## Les fichiers écrits par le vérificateur

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Fichier | Contenu |
| --- | --- |
| `index.json` | Thèmes, jeux de couleurs, fonds d'écran et compétences. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Les autres types, un fichier chacun. |
| `lists.json` | Les [listes](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Les prompts des points réguliers et de la configuration : `{ schema: 1, items: [{ id, version, text }] }` (voir [Prompts](#prompts)). |
| `prompts/versions.json` | La version de chaque prompt et le sha256 de son texte ; un texte modifié reçoit la version suivante. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` couvrant tous les fichiers ci-dessus. `created` est la date `updated` la plus récente du catalogue. |
| `manifest.sig` | Écrit en CI par `node sign.mjs`, jamais commité. |

`index.json` ne contient que les quatre types d'origine, car les apps et serveurs antérieurs aux autres types ne savent pas les lire ; chaque nouveau type a son propre fichier. Chaque fichier de liste est de la forme `{ "schema": 1, "items": [...] }`, et chaque entrée ressemble à ceci :

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Les champs n'apparaissent que si l'élément les possède : `category`, `icon`, `description`, `requires` (ce qu'un style exige de l'app), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` et `tested`. `document` contient ce dont une carte ou une installation a besoin sans autre requête ; pour une routine ou un bot avec des inputs, les valeurs par défaut y sont remplies, et `template` conserve les champs avec leurs variables. `sha256` couvre tous les fichiers du dossier (chemin trié, longueur et octets), et les installations le vérifient.

## Agents de code

`coding-agents.json` est la liste des [agents de code](/guide/coding-agents) que les bots peuvent utiliser. Casama l'écrit ; les pull requests externes sont refusées, et le vérificateur la valide mais ne la réécrit jamais. Un serveur ne la lit que depuis la galerie principale, uniquement si le manifeste signé la couvre, et sinon utilise sa liste intégrée. Une entrée que le serveur ne sait pas lire, ou dont le `min_server` est plus récent que lui, est ignorée et l'entrée intégrée portant cet identifiant est conservée.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` a un modèle par lieu dans `where` (`my_computer`, `bot_computer`). Les seules variables sont `{task}`, `{folder}` et `{result_file}`, en tant que mots entiers ; le serveur met leurs valeurs entre guillemets. Chaque commande d'un modèle commence par `bin` ; les guillemets, `;`, `&&`, `||`, `|` et les redirections comme `2>&1` sont autorisés, contrairement à `$`, aux backticks et aux autres variables.
- `result` : `json_result`, `marker` (avec `{result_file}`), `json_field:<name>`, `stream_json` ou `tail`.
- Facultatifs : `browser` (`claude` ou `codex`, les options des outils de navigateur), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Les agents autres que Claude Code, Codex, Cursor, Pi et T3 Code nécessitent un Autoriser sur chaque ordinateur.

## Prompts

`prompts/<id>.md` contient le texte que suivent les bots pour les points réguliers et l'entretien de configuration (D-374). Un serveur lit `prompts.json` depuis son catalogue principal toutes les 15 minutes, jamais depuis une source supplémentaire, et utilise la copie intégrée pour tout prompt manquant ou qui échoue à sa vérification : une pull request vérifiée change ainsi ce que fait chaque bot sans déploiement.

| Identifiant | Utilisé pour |
| --- | --- |
| `checkin.brief` | Le résumé du matin. |
| `checkin.scan` | Les analyses des points réguliers. |
| `checkin.setup_scan` | Ajouté à la première analyse après la configuration. |
| `checkin.reason.connection`, `checkin.reason.event` | Ajouté à une analyse déclenchée par une connexion d'app ou un changement dans une app. |
| `setup.guide` | L'entretien de configuration. |

Les parties que le code vérifie ne figurent pas dans ces fichiers et ne peuvent pas y figurer : la première ligne du résumé (« Write my morning brief for today. »), celle de l'analyse (« Check-in scan. »), les réponses « Quiet day » et `NOTHING_NEW`, et le « You're all set. » du récapitulatif de configuration. Le serveur les ajoute autour du texte, et le vérificateur refuse un fichier qui les contient. Les textes font de 20 à 8000 caractères.

`node check.mjs` attribue à un prompt modifié sa version suivante ; `--check` échoue quand `prompts.json` ou `versions.json` n'est pas à jour. Une pull request qui modifie un prompt lance les évaluations des prompts contre un modèle réel (`packages/evals/src/prompts.ts`, le job `prompts` dans `.github/workflows/evals.yml`) : un résumé calme commence toujours par « Quiet day », une analyse vide répond toujours `NOTHING_NEW`, et l'entretien de configuration s'ouvre toujours sur une carte. Elles tournent aussi chaque nuit. À la main :

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Signature

Un serveur Casama vérifie `manifest.sig`, une signature Ed25519 en base64 des octets exacts de `manifest.json`, avec la clé publique du catalogue, puis vérifie chaque fichier JSON qu'il lit par rapport aux hashes du manifeste. Pour signer votre propre catalogue :

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` est un PEM PKCS8 ou une graine brute de 32 octets en base64 ; la clé publique correspond aux 32 octets bruts en base64. Gardez la clé privée dans les secrets de votre CI, jamais dans le dépôt.

## Voir aussi

- [Format des modèles de bots](/develop/bot-templates)
- [Plugins](/develop/plugins)
- [Développer avec des agents d'IA](/develop/agents) : la compétence `casama-gallery` ajoute des éléments pour vous
