# Format des modèles de bots

Un modèle de bot est un fichier JSON unique qui décrit un bot que d'autres peuvent importer : ses instructions, compétences, routines et les services avec lesquels il travaille. Il ne contient jamais de clés, de secrets ni de discussions : on peut donc le partager publiquement sans risque. Les fichiers ont l'extension `.casama-bot.json`, et le format s'appelle `casama.bot`, version 1.

## D'où viennent les modèles

- **Export depuis l'app.** Dans les réglages d'un bot, **Partager comme modèle** enregistre le fichier ou copie un lien de partage. Vous choisissez d'inclure ou non les souvenirs du bot.
- **Export depuis l'API.** `GET /v1/bots/{id}/export` renvoie le modèle de n'importe quel bot que vous pouvez voir. Ajoutez `?memories=true` pour inclure les souvenirs ; cela ne prend effet que pour les personnes qui gèrent le bot.
- **Écriture à la main.** C'est du JSON simple ; l'exemple complet ci-dessous est un bon point de départ.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Un exemple complet

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Champs

| Champ | Type | Obligatoire | Règles |
| --- | --- | --- | --- |
| `format` | chaîne | oui | Toujours `"casama.bot"` |
| `version` | entier | oui | Toujours `1` |
| `name` | chaîne | oui | 1 à 80 caractères |
| `description` | chaîne | non | Jusqu'à 300 caractères. Un résumé d'une ligne pour les personnes qui parcourent les modèles. |
| `persona_md` | chaîne | oui | Les instructions du bot, en Markdown. Jusqu'à 20 000 caractères (peut être vide). |
| `autonomy` | chaîne | oui | `ask_always`, `ask_risky` ou `autonomous` |
| `avatar` | chaîne ou null | non | Une mascotte intégrée, `mascot:<name>`, ou `null` |
| `skills` | tableau | non | Jusqu'à 30. Voir [Compétences](#skills). |
| `routines` | tableau | non | Jusqu'à 20. Voir [Routines](#routines). |
| `connections` | tableau | non | Jusqu'à 30. Voir [Connexions](#connections). |
| `memories` | tableau | non | Jusqu'à 200. Voir [Souvenirs](#memories). |

Les listes facultatives peuvent être omises ; une liste absente signifie qu'il n'y en a aucun.

### `autonomy`

Ce que le bot peut faire sans demander. Voir [Autonomie et approbations](/guide/autonomy).

| Valeur | Signification |
| --- | --- |
| `ask_always` | Demande avant toute action ayant des effets |
| `ask_risky` | Le mode par défaut. Demande avant les actions à risque élevé, les recherches de données payantes et les paiements, ainsi qu'avant une action à risque moyen qui envoie des données vers l'extérieur après avoir lu du contenu extérieur |
| `autonomous` | Ne demande qu'avant les actions à risque élevé sur des ordinateurs personnels |

### `avatar`

L'une des mascottes intégrées : `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` ou `mascot:wow`. Tout ce qui ne commence pas par `mascot:` est ignoré à l'import, et les images téléversées ne sont jamais exportées.

### Compétences

Les compétences propres au bot, au format ouvert [Agent Skills](https://agentskills.io). Voir [Compétences](/guide/skills).

| Champ | Type | Obligatoire | Règles |
| --- | --- | --- | --- |
| `name` | chaîne | oui | Lettres minuscules, chiffres, `-` et `_`, en commençant par une lettre ou un chiffre ; jusqu'à 63 caractères |
| `description` | chaîne | oui | 1 à 300 caractères. Le bot la lit pour choisir une compétence : indiquez donc quand l'utiliser. |
| `body_md` | chaîne | oui | Les instructions de la compétence, jusqu'à 50 000 caractères |
| `files` | tableau | non | Les fichiers qu'utilise la compétence, jusqu'à 60 |

Chaque fichier :

| Champ | Type | Obligatoire | Règles |
| --- | --- | --- | --- |
| `path` | chaîne | oui | Un chemin relatif composé de lettres, chiffres, `.`, `_`, `-` et `/`, sans `..` |
| `content_base64` | chaîne | oui | Les octets du fichier, encodés en base64. Jusqu'à 1 Mo par fichier une fois décodé. |
| `executable` | booléen | non | Conserver le bit exécutable (`false` par défaut) |

Les fichiers d'une compétence peuvent totaliser jusqu'à 5 Mo. Les scripts d'une compétence ne s'exécutent jamais ailleurs que sur l'ordinateur isolé du bot, jamais sur le serveur Casama.

### Routines

Des programmations récurrentes. Voir [Routines](/guide/routines).

| Champ | Type | Obligatoire | Règles |
| --- | --- | --- | --- |
| `name` | chaîne | oui | 1 à 120 caractères |
| `instructions_md` | chaîne | oui | Ce qu'il faut faire à chaque fois, de 1 à 20 000 caractères |
| `schedule_cron` | chaîne | oui | Une expression cron standard à 5 champs, comme `0 9 * * 1` (le lundi à 9:00) |

Le fichier ne contient pas de fuseau horaire : les routines s'exécutent dans le fuseau de la personne qui importe. Une fin (`ends_at` ou `max_runs`) n'est pas transférée non plus : les routines importées se répètent donc jusqu'à ce que quelqu'un en définisse une.

Un export inclut toutes les routines programmées en cron, y compris celles en pause, sauf les points réguliers, qui relèvent des réglages de points réguliers du bot. Les routines importées démarrent activées.

### Connexions

Les services avec lesquels le bot travaille, pour que la personne qui importe sache quoi connecter. Uniquement des noms : aucun identifiant, jeton ou adresse n'est jamais transféré.

| Champ | Type | Règles |
| --- | --- | --- |
| `kind` | chaîne | Le type de connexion, comme `mcp`, `openapi`, `composio` ou `a2a`. Jusqu'à 40 caractères. |
| `name` | chaîne | Le nom de la connexion dans l'espace de travail exportateur. Jusqu'à 120 caractères. |

### Souvenirs

Présents uniquement si la personne qui exporte a choisi de les inclure.

| Champ | Type | Règles |
| --- | --- | --- |
| `kind` | chaîne | `fact`, `episode`, `summary` ou `preference` |
| `content` | chaîne | 1 à 8 000 caractères |

Un export inclut jusqu'à 200 souvenirs, les épinglés et les plus importants en premier.

## Jamais dans un modèle

Casama n'écrit jamais ces éléments dans un modèle, et l'import ne les lit pas :

- les clés de modèles, secrets, jetons OAuth ou tout autre identifiant
- le choix du modèle (la personne qui importe choisit une clé et un modèle)
- les discussions et l'historique des conversations
- les fichiers de l'ordinateur du bot
- les photos d'avatar téléversées
- les compétences partagées par tout l'espace de travail, les compétences désactivées, et les routines qui ne suivent pas une programmation récurrente (webhook, ponctuelles et autres déclencheurs)

## Importer un modèle

Dans l'app, ouvrez **Bots → Importer un bot** et choisissez le fichier, ou ouvrez un lien de partage (`https://<your app>/import/<token>`). Casama affiche un aperçu des instructions, compétences, routines, connexions et du nombre de souvenirs, et vous choisissez une clé de modèle et un modèle, et si vous importez les routines et les souvenirs.

Depuis l'API, `POST /v1/bots/import` :

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Champ | Obligatoire | Signification |
| --- | --- | --- |
| `org_id` | oui | L'espace de travail dans lequel créer le bot |
| `template` | oui | Le contenu du fichier de modèle |
| `credential_id` | oui | Une clé de modèle de cet espace de travail |
| `model` | oui | L'identifiant du modèle que le bot utilise avec cette clé |

Sur Casama Cloud, et sur tout serveur où la facturation et le fournisseur de modèles de Casama sont activés, le nouveau bot utilise plutôt le modèle cloud et les crédits du serveur : `credential_id` et `model` restent obligatoires mais sont remplacés. | `include_routines` | non | Créer les routines (`true` par défaut) | | `include_memories` | non | Ajouter les souvenirs (`true` par défaut) |

Il répond `201 Created` :

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Ce que fait l'import :

- **Il vérifie d'abord.** Le fichier doit correspondre au schéma ci-dessus (`validation_failed` liste ce qui ne va pas), les fichiers de chaque compétence sont vérifiés par rapport aux limites, et la programmation cron de chaque routine est validée. Un problème arrête l'import sans rien créer (`skill_too_large`, `skill_bad_path` ou `invalid_cron`).
- **Il crée un nouveau bot** qui vous appartient, avec le nom, les instructions, l'autonomie et la mascotte du modèle, ainsi que la clé et le modèle choisis. Il compte dans la limite de bots de votre forfait quand la facturation est active.
- **Il ajoute les compétences** avec leurs fichiers et leurs bits exécutables.
- **Il ajoute les routines** (si `include_routines`) dans le fuseau horaire de votre profil, ou en UTC si vous n'en avez pas défini.
- **Il ajoute les souvenirs** (si `include_memories`).
- **Il ne connecte rien.** `connections_to_add` liste les services à connecter vous-même ; voir [Connexions](/guide/connections).

Un import crée toujours un nouveau bot ; il ne modifie jamais un bot existant. Erreurs courantes : `forbidden` (vous ne pouvez pas créer de bots dans cet espace de travail), `credential_not_found` (la clé n'est pas dans cet espace de travail) et la limite de bots du forfait.

## Convertir un agent depuis OpenClaw ou Hermes Agent

`POST /v1/agent-imports` lit un dossier OpenClaw ou Hermes Agent et renvoie un modèle `casama.bot` à relire. Rien n'est encore créé. Envoyez le dossier sous forme de ZIP ou de liste de fichiers, jusqu'à 50 Mo et 3 000 fichiers :

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Champ de la réponse | Signification |
| --- | --- |
| `id` | L'import, pour copier plus tard les fichiers restants |
| `kind` | `openclaw` ou `hermes` |
| `template` | Un modèle `casama.bot`, prêt pour `POST /v1/bots/import` |
| `sources` | La provenance de chaque compétence, routine et souvenir, dans le même ordre que le modèle |
| `leftovers` | Les fichiers sans correspondance, avec leur taille |
| `skipped` | Les fichiers qui n'ont jamais été lus (clés, réglages, sessions, logs), avec la raison |
| `notes` | Ce qui a été omis ou raccourci, comme les tâches en pause ou un persona de plus de 20 000 caractères |

Retirez de `template` ce que vous ne voulez pas, puis envoyez-le à `POST /v1/bots/import` comme ci-dessus. Pour copier les fichiers restants dans `~/imported/openclaw/` ou `~/imported/hermes/` sur l'ordinateur du nouveau bot, appelez `POST /v1/agent-imports/{id}/files` avec `{"bot_id": "..."}` (pour les personnes qui gèrent le bot). Il répond `409` tant que le bot n'a pas encore d'ordinateur. Les envois sont conservés une journée. Voir [Importer un agent](/guide/sharing#import-an-agent) pour savoir à quoi correspond chaque type.

## Convertir une configuration collée depuis Grok Bot, Muse, Dots, Duet, Hark ou Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` renvoie `{prompt, version}` : le prompt à envoyer à l'ancien bot pour qu'il décrive sa propre configuration. `source` vaut `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` ou `other`. Envoyez la réponse du bot à `POST /v1/bot-imports/paste` :

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Il répond avec les mêmes champs qu'un import d'agent, avec `kind` égal à la source, sans `leftovers` ni fichiers `skipped`. Rien n'est stocké, et `id` n'est qu'une valeur fictive. Un texte jusqu'à 100 000 caractères est lu sans appel de modèle. Les lignes qui ressemblent à des clés sont d'abord supprimées, et le texte qui ne suit pas le format devient le `persona_md` du modèle. Il répond `400 import_empty` quand il n'y a rien à importer. Voir [Coller la configuration d'un bot](/guide/sharing#paste-a-bot-s-setup) pour le format.

## Liens de partage

`POST /v1/bots/{id}/share` (pour les personnes qui gèrent le bot) enregistre un instantané du modèle et renvoie un lien :

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` va de 1 à 365 (30 par défaut), ou `null` pour un lien qui n'expire pas. Toute personne connectée au même serveur Casama, dans n'importe quel espace de travail, peut ouvrir le lien pour prévisualiser et importer l'instantané ; `GET /v1/bot-shares/{token}` le renvoie. L'instantané ne change pas si vous modifiez le bot ensuite : partagez de nouveau pour en obtenir un à jour.

## Limites

| Élément | Limite |
| --- | --- |
| Nom | 80 caractères |
| Description | 300 caractères |
| Instructions (`persona_md`) | 20 000 caractères |
| Compétences | 30 par modèle |
| Corps de la compétence | 50 000 caractères |
| Fichiers par compétence | 60 |
| Taille des fichiers | 1 Mo chacun, 5 Mo par compétence |
| Routines | 20 par modèle |
| Connexions | 30 par modèle |
| Souvenirs | 200 par modèle, 8 000 caractères chacun |
| Expiration des liens de partage | 1 à 365 jours, ou jamais |

## Voir aussi

- [Bots](/guide/bots)
- [Compétences](/guide/skills)
- [Routines](/guide/routines)
- [Partage](/guide/sharing)
- [Routines et compétences sous forme de fichiers](/develop/workspace-files) : les routines et compétences d'un espace de travail sous forme de fichiers Markdown
