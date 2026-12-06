# Développer avec des agents d'IA

Si vous développez sur Casama avec un agent de code comme Claude Code, Codex ou Cursor, donnez-lui ces ressources : il pourra répondre à partir de la vraie documentation et de la vraie API au lieu de deviner. Chaque option est gratuite et ne nécessite aucun compte Casama.

| Quoi | Ce que reçoit votre agent | Installation |
| --- | --- | --- |
| [Kit pour agents](#the-agent-kit) | Des compétences pour les plugins, l'API, A2A, les modèles de bots, la galerie et le dépôt Casama, plus le serveur de documentation | Une commande dans Claude Code |
| [Serveur de documentation (MCP)](#the-docs-server) | Chercher dans la documentation, lire n'importe quelle page, consulter n'importe quelle opération de l'API | Une URL |
| [Documentation en Markdown](#docs-as-markdown) | `llms.txt`, une copie Markdown de chaque page, le document OpenAPI | Rien |
| [La galerie](#check-the-gallery-first) | Des compétences, apps, routines, bots, plugins et styles prêts à l'emploi, à réutiliser avant de développer | `gallery_search`, ou du JSON brut |
| [Projets de départ](#starter-projects) | Un plugin, une compétence, un bot ou une routine pour démarrer, avec un `AGENTS.md` | `casama init` |
| [Vérificateur de plugins](#check-a-plugin) | Les mêmes vérifications que celles que Casama lance à l'installation | `npx @casama/plugin-check` |
| [Client TypeScript](/develop/typescript) | Des appels typés pour chaque route de l'API | `npm i @casama/client` |

## Le kit pour agents

Le kit pour agents est un ensemble de compétences, une par tâche, plus le serveur de documentation. Une compétence contient les formats, limites et étapes exacts de sa tâche, et l'agent ne la charge que lorsque la tâche l'exige.

| Compétence | Pour |
| --- | --- |
| `casama-overview` | Ce qu'est Casama, ses concepts, où se trouve la documentation, et quelle compétence charger ensuite |
| `casama-plugin` | Écrire, vérifier et publier un [plugin](/develop/plugins) |
| `casama-api` | Appeler l'[API HTTP](/develop/api) : connexion, discussion avec un bot, suivi des exécutions, approbations, [webhooks](/develop/webhooks), SDK et CLI |
| `casama-a2a` | Publier un bot via [A2A](/develop/a2a), ou appeler un agent extérieur |
| `casama-bot-template` | [Modèles de bots](/develop/bot-templates), et [routines et compétences sous forme de fichiers](/develop/workspace-files) |
| `casama-gallery` | Ajouter des apps, compétences, bots de départ, idées de routines, plugins et thèmes à la [galerie](https://gallery.casama.ai) |
| `casama-sites` | Publier des pages comme [sites](/guide/sites-and-domains) à leur propre adresse, connecter des noms de domaine, lire les enregistrements DNS et les états |
| `casama-contribute` | Modifier Casama lui-même. Voir aussi [Contribuer à Casama](/develop/contributing). |

**Claude Code :**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor et autres outils :** copiez les dossiers de [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) là où votre outil lit les compétences (pour Codex, `~/.codex/skills`), et ajoutez le serveur de documentation ci-dessous.

**Un bot Casama :** le kit est aussi un plugin Casama. Dans les réglages d'un bot, sous **Plugins**, collez `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## Le serveur de documentation

`https://api.casama.ai/mcp/docs` est un serveur MCP (Streamable HTTP) qui fournit les outils de documentation. Il ne nécessite aucune connexion et ne peut voir aucun compte.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) et les autres outils qui acceptent du JSON :

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Outil | Ce qu'il fait |
| --- | --- |
| `search_docs` | Cherche dans la documentation par mot-clé et renvoie les sections les plus pertinentes |
| `read_doc` | Une page en Markdown, ou l'une de ses sections |
| `list_doc_pages` | Toutes les pages, avec leur titre et leur adresse |
| `get_api_operation` | Trouve les opérations de l'API par operationId (`sendMessage`), par `METHOD /path` (`POST /v1/routines`) ou par mots-clés, et affiche leurs paramètres, corps de requête et réponses sous forme de types |

Le serveur local, `npx -y @casama/mcp`, a les mêmes outils plus `check_plugin` et `gallery_search`, ainsi que les outils qui agissent sur vos bots une fois connecté. Avec `--docs-only`, il fonctionne sans connexion. Voir [Connecter des apps d'IA](/guide/mcp#docs-tools-for-building-on-casama).

Un serveur auto-hébergé répond aussi à `/mcp/docs`, à partir de la documentation fournie avec lui.

## La documentation en Markdown

| Adresse | Contenu |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Un index de toutes les pages, avec un résumé d'une ligne et un lien vers leur version Markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | N'importe quelle page en Markdown : ajoutez `.md` à son adresse, par exemple [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Toutes les pages dans un seul fichier, environ 600 Ko |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | L'API HTTP au format OpenAPI 3.1. Votre propre serveur fournit sa version à `/openapi.json`. |

Les boutons en haut de chaque page font la même chose à la main : **Copier la page** copie son Markdown, et **Ouvrir dans Claude** et **Ouvrir dans ChatGPT** lancent une discussion qui la lit.

## Consultez d'abord la galerie

Avant que votre agent écrive une nouvelle compétence, un bot, une routine, un plugin ou un style, demandez-lui de chercher dans la [galerie](https://gallery.casama.ai) : quelqu'un l'a peut-être déjà fait, et un élément de la galerie arrive vérifié et prêt à ajouter.

- **MCP :** l'outil `gallery_search` de `npx -y @casama/mcp` accepte des mots simples et, en option, les types à chercher (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Il renvoie les meilleurs résultats avec, pour chacun, ce à quoi il peut accéder, ce dont il a besoin et sa page.
- **Terminal :** `casama gallery search "summarize unread email"`, ou partez d'un bot ou d'un plugin avec `casama init --from-gallery bot/<id>` (ou `plugin/<id>`). Voir la [CLI](/develop/cli#the-gallery-gallery).
- **JSON brut**, sans connexion :

| Fichier | Contenu |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Thèmes, jeux de couleurs, fonds d'écran et compétences |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Les apps auxquelles les bots peuvent se connecter |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bots de départ |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Idées de routines |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugins vérifiés, chacun épinglé à un commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Kits de démarrage d'éléments qui vont ensemble |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Les auteurs et leurs éléments |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | Le SHA-256 de chaque fichier ci-dessus, signé en Ed25519 dans `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Combien de personnes utilisent chaque élément, ce qui est tendance et à quelle fréquence ses exécutions aboutissent, indexé par `<type>/<id>`. Les petits nombres sont omis. |

Chaque élément a une page à `https://gallery.casama.ai/i/<type>/<id>/` avec un bouton **Ouvrir dans Casama**. Les formats des éléments sont décrits dans [Format du catalogue de la galerie](/develop/gallery-format).

Les bots dans Casama font de même : quand quelqu'un demande quelque chose pour lequel un bot n'a ni compétence ni app, le bot cherche dans la galerie et propose un résultat sous forme de carte avec un bouton **Ajouter**.

## Projets de départ

La [CLI](/develop/cli) génère un point de départ qui passe déjà les vérifications de Casama :

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Chacun inclut un `AGENTS.md` qui indique à votre agent de code les règles du format, comment vérifier le travail et où se trouve la documentation. `init` ne nécessite aucune connexion et n'écrase jamais un fichier sauf si vous passez `--force`.

Les exemples du dépôt en ont un aussi : [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) et [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Vérifier un plugin

```sh
npx @casama/plugin-check . --strict
```

Il exécute le code que Casama exécute quand quelqu'un installe un plugin, et se termine avec le code 1 quand Casama le refuserait (avec `--strict`, aussi quand Casama ignorerait quoi que ce soit). Les agents peuvent le lancer après chaque modification et corriger ce qu'il signale. En CI, utilisez la GitHub Action, comme décrit dans [Plugins](/develop/plugins#check-your-plugin).

## Conseils pour travailler avec un agent

- Demandez-lui de charger `casama-overview` d'abord, ou de lire `llms.txt`, avant de planifier quoi que ce soit.
- Faites-lui chercher dans la galerie avant de créer une compétence, un bot, une routine ou un plugin.
- Pour le travail sur l'API, faites-lui consulter chaque opération avec `get_api_operation` plutôt que d'écrire les corps de requête de mémoire. L'API change d'une version à l'autre ; le document OpenAPI, lui, ne ment pas.
- Pointez-le vers votre propre serveur : le serveur MCP local lit `CASAMA_API_URL`, et `/openapi.json` sur votre serveur décrit exactement ce qu'il exécute.
- Pour les plugins, intégrez la vérification du plugin à la boucle : écrire, vérifier, corriger, puis commiter.

## Voir aussi

- [API HTTP](/develop/api)
- [Plugins](/develop/plugins)
- [Connecter des apps d'IA (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Client TypeScript](/develop/typescript)
