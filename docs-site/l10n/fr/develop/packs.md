# Packs

Un pack est un [plugin](./plugins.md) qui apporte plus que des compétences et des outils pour un bot : des bots complets, des routines, des apps à connecter, des compétences d'espace de travail et des styles, configurés en une seule installation. C'est toujours un seul dossier Agent Plugins 1.0 sur GitHub. Les parties supplémentaires se trouvent dans un dossier `com.casama/` que les autres apps lisant ce format ignorent : un pack continue donc de fonctionner comme un simple plugin ailleurs.

On trouve les packs dans le rayon **Packs** de la galerie, ou en collant un lien GitHub sous **Galerie > Ajouter un pack depuis un lien**. Avant toute installation, la personne voit chaque bot, compétence, routine, app et style, peut décocher ce qu'elle ne veut pas, répond aux questions du pack et voit ce à quoi il peut accéder. Casama installe exactement le commit prévisualisé.

Partez de l'exemple, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), ou générez-en un :

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Le dossier

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Champ | Ce qu'il fait |
|---|---|
| `format`, `version` | Toujours `"casama.pack"` et `1`. Une version plus récente est refusée par les serveurs plus anciens, et non mal interprétée |
| `title` | Le nom affiché, jusqu'à 64 caractères. Sans lui, le `name` du plugin rendu lisible (`stand-up-kit` → « Stand up kit »). Le `name` du plugin reste l'identité du pack pour les mises à jour |
| `icon` | Un nom d'icône Lucide pour le rayon |
| `summary` | Une ligne, jusqu'à 160 caractères |
| `inputs` | Jusqu'à 6 questions posées à l'installation, au format de la galerie (`text`, `number`, `time`, `choice`...). `{{key}}` dans les personas, suggestions, instructions et programmations des routines est remplacé par la réponse ; une réponse `time` fournit aussi `{{key.hour}}` et `{{key.minute}}` |
| `needs.apps` | Les apps intégrées ou de la galerie avec lesquelles le pack fonctionne le mieux ; la personne est invitée à les connecter après l'installation |
| `includes` | Jusqu'à 12 éléments de la galerie installés en même temps (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), ou un autre plugin par `url` et `commit` |
| `workspace_skills` | Les compétences de `skills/` qui vont à tout l'espace de travail plutôt qu'à un bot. Une compétence qu'aucun bot ne cite va aussi à l'espace de travail |
| `examples` | Jusqu'à 3 demandes à essayer, affichées dans le rayon |

Une variable sans question correspondante fait refuser le pack ; une question que rien n'utilise donne un avertissement. Les fichiers de cartes (`com.casama/cards/`) ne sont pas remplis à l'installation : leurs liaisons `{{result…}}` sont remplies avec le résultat d'un outil à chacune de ses exécutions ([Des cartes pour vos outils](./plugins.md#cards-for-your-tools)).

### Bots

`com.casama/bots/<id>.json` reprend le format de bot de la galerie, plus ce que le bot reçoit du pack :

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` désigne des dossiers sous `skills/`, `routines` des fichiers sous `com.casama/routines/`, et `tools` des serveurs dans `mcp.json`. Les bots qui citent des outils reçoivent les serveurs du plugin ; quand aucun bot n'en cite, tous les bots du pack les reçoivent.
- `autonomy` vaut `ask_always` ou `ask_risky`. Un bot de pack ne démarre jamais en totale autonomie : `autonomous` est abaissé à `ask_risky` avec un avertissement.
- `rules` ne fait que restreindre ce que le bot peut faire : `ask` (demander d'abord) ou `hand_off` (une personne s'en charge), selon `tool`, `group` ou `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Les règles qui autorisent sont ignorées. Jusqu'à 20.
- `knowledge` désigne jusqu'à 5 sources que le bot lit : `website` (une adresse `https`, `max_pages` jusqu'à 200, 20 par défaut) ou `github` (un dépôt `github.com`). Elles se synchronisent chaque jour, ce qui coûte un peu : l'aperçu compte donc les pages.

### Routines

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Une routine s'exécute sur le bot qui la liste, sinon sur le bot choisi par la personne, sinon sur le premier bot du pack. Les routines d'un pack que Casama n'a pas vérifié démarrent désactivées.

### Apps et styles

`com.casama/apps/<id>/app.json` reprend le format d'app de la galerie, plus un `name`. L'app d'un pack rejoint la liste des apps de cet espace de travail sous le nom `<pack>.<id>`. Une app ne peut pas reprendre le nom d'une app intégrée ou de la galerie qui communique avec un autre hôte.

Les styles sont les fichiers de thème, de jeu de couleurs et de fond d'écran de la galerie, plus un `name`. Ils sont proposés sur l'appareil après l'installation ; ils ne changent jamais d'eux-mêmes le style de qui que ce soit.

## Ce à quoi il peut accéder

L'aperçu et `plugin-check` déterminent, à partir des fichiers plutôt que de la parole de l'auteur :

- s'il exécute du code, et sur les ordinateurs de combien de bots ;
- chaque hôte avec lequel communiquent ses serveurs, apps et sources de connaissances ;
- les secrets et réglages qu'il demande ;
- combien d'exécutions programmées par semaine ses routines génèrent, avec les réponses par défaut ;
- combien de sources de connaissances et de pages ses bots lisent.

Une mise à jour qui va plus loin (nouveaux hôtes, secrets ou serveurs) redemande l'accord avant de s'installer.

## Installer, mettre à jour, supprimer

- **L'installation** crée des bots, compétences, routines et connexions ordinaires. Les bots passent par les mêmes limites et la même politique de modèles qu'un bot que vous créez vous-même. Les compétences d'espace de travail nécessitent un admin ; pour les autres personnes, elles sont ignorées avec une note. Les règles de galerie de l'espace de travail (**Réglages > Galerie**) s'appliquent : un pack de l'annuaire selon son entrée de plugin (`plugin/<id>`), un lien selon son dépôt (`repo/<owner>:<repo>`), un fichier ou un lien de partage selon son nom (`pack/<name>`). Quand l'approbation d'un admin est nécessaire, toute la demande l'attend.
- **La mise à jour** affiche un diff de chaque bot, compétence, routine, app, style et serveur. Ce que vous avez modifié reste à vous, sauf si vous choisissez la version du pack ; ce que la nouvelle version a supprimé vous reste.
- **La suppression** retire les outils du pack et les éléments que vous n'avez pas modifiés. Les bots restent, sauf si vous demandez leur suppression, tout comme ce que vous avez modifié.

## Partager en pack

Tout le monde peut transformer des bots en pack : **Partager en pack** dans l'app, `casama packs export`, ou `POST /v1/orgs/{id}/packs/export`. Le pack contient les personas des bots, leurs compétences (avec leurs fichiers), leurs routines programmées, les apps qu'ils utilisent (par nom, jamais leurs connexions), leurs plugins (par lien et commit) et, en option, le style de cet appareil. Les souvenirs, discussions, fichiers et secrets n'y figurent jamais. Avant le partage, chaque fichier est analysé à la recherche de ce qui ressemble à des clés et des valeurs secrètes propres à l'espace de travail.

Un lien de partage (`POST /v1/orgs/{id}/packs/share`) fonctionne 30 jours pour toute personne connectée, et peut être désactivé plus tôt ou signalé.

## Le vérifier

```sh
npx @casama/plugin-check my-kit --strict
```

Il affiche les bots, compétences, routines, apps, styles, règles, questions et accès du pack, et échoue sur tout ce que Casama refuserait. Le workflow GitHub généré par `casama init` lance la même vérification à chaque push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Ce qu'apporte un pack : indiquez `url` (et `commit`), `gallery_id`, `share_token` ou `files` |
| `POST /v1/packs` | Installation : la même source plus `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 installé, 202 en attente d'un admin |
| `GET /v1/packs?org_id=` | Les packs installés, avec chaque élément et si vous l'avez modifié |
| `GET`/`POST /v1/packs/{id}/update` | La nouvelle version sous forme de diff ; appliquez-la avec `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Supprimer |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Partager en pack |
| `GET`/`DELETE /v1/pack-shares/{token}` | L'aperçu d'un lien de partage ; le désactiver |
| `GET /v1/gallery/packs` | Le rayon Packs |

Également : `casama packs preview|install|list|update|remove|export` dans la [CLI](./cli.md), `client.packs` dans le [client TypeScript](./typescript.md), `client.packs` dans le [SDK Dart](./sdk.md), et `list_packs`, `preview_pack` et `install_pack` via MCP.

## Limites

5 bots, 30 compétences, 20 routines, 12 apps, 12 styles, 12 inclusions, 6 questions, 20 règles et 5 sources de connaissances par bot ; les limites des plugins (400 fichiers, 10 Mo) s'appliquent à l'ensemble du dossier.
