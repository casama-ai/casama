# Agent à agent (A2A)

[A2A](https://a2a-protocol.org) est un protocole ouvert qui permet aux agents d'IA de se confier des tâches. Casama le parle dans les deux sens :

- **Publier un bot** pour que des agents extérieurs (l'assistant d'une autre entreprise, votre propre framework d'agents, un script) puissent lui confier des tâches.
- **Appeler des agents extérieurs** depuis un bot, comme un outil qu'il utilise comme n'importe quel autre.

Casama implémente A2A version 1.0 via sa liaison JSON-RPC : cartes d'agent à `/.well-known/agent-card.json`, les méthodes `SendMessage`, `GetTask`, `CancelTask` et `ListTasks`, et les messages texte. Le streaming et les notifications push ne sont pas encore proposés ; la carte d'agent le précise.

## Publier un bot

La publication reste désactivée tant que vous ne l'activez pas, en deux étapes :

1. **Activez A2A pour l'espace de travail.** Un propriétaire ou un admin active **Agent à agent (A2A)** dans les réglages de l'espace de travail, ou définit `a2a_enabled` avec `PATCH /v1/orgs/{id}/settings`. Le désactiver plus tard dépublie tous les bots.
2. **Publiez le bot.** Une personne qui gère le bot active **Publier en tant qu'agent A2A** dans ses réglages, ou appelle l'API :

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Publier alors que l'option de l'espace de travail est désactivée renvoie 409 `a2a_off`. `GET /v1/bots/{id}/a2a` lit le même état. Les publications et dépublications sont enregistrées dans le journal d'audit.

### Créer une clé API d'espace de travail

Les appelants s'authentifient avec une **clé API d'espace de travail**, les mêmes clés `ksk_...` que celles de l'[endpoint MCP hébergé](/guide/mcp). Un propriétaire ou un admin en crée une dans les réglages de l'espace de travail, sous **Connecter des apps d'IA**, ou avec l'API :

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

La `key` de la réponse n'est affichée qu'une seule fois. Révoquez une clé avec `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Une clé **agit au nom de la personne qui l'a créée**, dans cet espace de travail uniquement. Une tâche envoyée avec elle s'exécute donc comme un message de cette personne : avec les approbations, budgets et règles d'action habituels du bot, enregistrée dans le journal d'audit, et uniquement sur les bots que cette personne peut utiliser. Une clé cesse de fonctionner quand sa personne quitte l'espace de travail.

::: tip
Créez les clés depuis un compte dont les accès correspondent à ce que l'appelant doit atteindre, et donnez à chaque appelant sa propre clé pour pouvoir en révoquer une sans casser les autres.
:::

### La carte d'agent

La carte d'un bot publié est publique (elle ne contient rien de secret), donc n'importe quel client A2A peut la découvrir :

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

La description est le début des instructions du bot (jusqu'à 500 caractères) : rédigez donc les premières lignes de ses instructions en pensant aux lecteurs extérieurs. Un bot non publié répond 404.

## Confier une tâche à un bot

Chaque appel est un `POST` JSON-RPC 2.0 vers `/a2a/{bot id}`, avec la clé comme jeton bearer. L'en-tête `A2A-Version` est facultatif ; si vous l'envoyez, il doit valoir `1` ou `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- Le message doit avoir `role: "ROLE_USER"` et au moins une partie avec `text`. Les parties texte sont assemblées ; les autres types de parties sont ignorés.
- La tâche devient une exécution dans une conversation avec le bot, créée par la personne de la clé : elle apparaît donc dans l'app comme n'importe quelle autre discussion.
- **Bloquant par défaut.** L'appel attend jusqu'à 55 secondes que le bot termine ou ait besoin d'une approbation. S'il travaille encore, vous recevez la tâche dans son état actuel ; interrogez `GetTask`. Passez `"configuration": {"returnImmediately": true}` dans `params` pour récupérer la tâche tout de suite.
- **Suites.** Envoyez le `contextId` d'une tâche (ce doit être un UUID) dans votre message suivant pour poursuivre la même conversation, afin que le bot se souvienne de ce dont vous avez parlé. Ou envoyez un `taskId` pour poursuivre la conversation de cette tâche.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Le résultat est la tâche. La réponse arrive sous forme d'un artefact nommé `answer` et du message d'état final, une fois l'état passé à `TASK_STATE_COMPLETED`.

| État de l'exécution Casama | État de la tâche |
| --- | --- |
| En file d'attente | `TASK_STATE_SUBMITTED` |
| En cours, en attente d'approbation, en attente qu'une personne prenne le contrôle | `TASK_STATE_WORKING` |
| Terminée | `TASK_STATE_COMPLETED` |
| Échouée | `TASK_STATE_FAILED` |
| Annulée | `TASK_STATE_CANCELED` |

Tant que le bot attend que son propriétaire approuve une étape, l'état reste `TASK_STATE_WORKING` avec le message d'état « Waiting for the bot's owner to approve a step. » Les approbations se font dans Casama, pas via A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Annule l'exécution et renvoie la tâche en `TASK_STATE_CANCELED`. Une tâche déjà terminée renvoie l'erreur `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Renvoie `{"tasks": [...], "nextPageToken": ""}` : les tâches que la personne de votre clé a envoyées à ce bot, des plus récentes aux plus anciennes, éventuellement limitées à un seul `contextId`. `pageSize` va de 1 à 100 (50 par défaut). Il n'y a pas de pages suivantes.

### Erreurs

Les erreurs reviennent sous forme d'erreurs JSON-RPC :

| Code | Statut HTTP | Signification |
| --- | --- | --- |
| `-32600` | 404 | Aucun bot publié avec cet identifiant |
| `-32600` | 401 | Clé absente, révoquée ou erronée, ou clé d'un autre espace de travail |
| `-32600` | 403 | La personne de la clé ne peut pas utiliser ce bot |
| `-32600` | 200 | Requête JSON-RPC non valide |
| `-32700` | 200 | Le corps n'est pas du JSON |
| `-32601` | 200 | Méthode inconnue |
| `-32602` | 200 | Paramètres incorrects, comme un message sans `ROLE_USER` ou sans texte |
| `-32001` | 200 | Tâche introuvable (ou qui n'est pas la vôtre) |
| `-32002` | 200 | La tâche est déjà terminée et ne peut pas être annulée |
| `-32009` | 200 | `A2A-Version` non prise en charge |
| `-32603` | 200 | Un échec s'est produit sur le serveur |

## Appeler des agents extérieurs depuis un bot

Tout agent qui publie une carte d'agent A2A 1.0 avec une interface JSON-RPC peut devenir un outil pour vos bots, y compris des bots sur un autre serveur Casama.

**Dans l'app :** ajoutez une connexion de type **Agent IA (A2A)**, saisissez l'adresse de l'agent ou l'URL de sa carte d'agent, ainsi que son jeton d'accès s'il en faut un. Associez ensuite la connexion aux bots qui doivent l'utiliser.

**Avec l'API :** créez une intégration avec `kind: "a2a"`, puis associez-la à un bot :

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Champ | Signification |
| --- | --- |
| `name` | Lettres minuscules, chiffres et `_`, en commençant par une lettre, jusqu'à 40 caractères |
| `config.url` | L'adresse de l'agent (Casama ajoute `/.well-known/agent-card.json`) ou l'URL complète de sa carte d'agent (se terminant par `.json`) |
| `secret` | Facultatif. Envoyé sous la forme `Authorization: Bearer <secret>`. Stocké dans le coffre, jamais renvoyé. |

Seuls les propriétaires et les admins ajoutent des intégrations. Casama lit la carte d'agent immédiatement pour vérifier la connexion.

### Ce que le bot obtient

Un outil, `a2a.<name>.send`, décrit à partir de la description et des compétences de la carte d'agent, avec ces entrées :

| Entrée | Signification |
| --- | --- |
| `task` | Ce qu'il faut faire, avec tout ce dont l'agent a besoin (obligatoire) |
| `context_id` | Poursuivre une conversation précédente avec cet agent |
| `task_id` | Répondre à une tâche qui a demandé plus d'informations |

L'outil envoie la tâche, puis la vérifie toutes les 1,5 secondes jusqu'à ce qu'elle se termine, ait besoin d'informations ou que 10 minutes s'écoulent. Il renvoie la réponse de l'agent (ses artefacts, ou son dernier message d'état) et le `context_id` pour les suites, et indique quand l'agent a besoin de plus d'informations, a échoué ou a refusé.

L'outil est à **Risque moyen** : avec l'autonomie par défaut, le bot peut donc demander avant de l'utiliser, par exemple après avoir lu du contenu non fiable. Vous pouvez changer son risque comme pour l'outil de n'importe quelle connexion. Voir [Autonomie et approbations](/guide/autonomy).

### Connecter deux serveurs Casama

Pour qu'un bot sur un serveur utilise un bot sur un autre :

1. Sur l'autre serveur, publiez le bot et créez une clé API d'espace de travail.
2. Sur le vôtre, ajoutez une connexion A2A avec l'adresse du bot publié (`https://other.example.com/a2a/<bot id>`) et la clé comme jeton d'accès.

Pour deux personnes qui se font confiance, les [bots liés](/guide/bots-together#linked-bots) sont plus simples : chaque côté invite ou accepte dans l'app, sans publication ni clé. Un lien parle aussi A2A en coulisses, avec son propre jeton par lien au lieu d'une clé API d'espace de travail : un bot lié répond donc à la même adresse `/a2a/{bot id}`, qu'il soit publié ou non.

## Limites

| Élément | Limite |
| --- | --- |
| Attente de `SendMessage` | 55 secondes, puis interroger `GetTask` |
| Taille de page de `ListTasks` | 100 (50 par défaut) |
| Description de la carte | 500 caractères |
| Attente de l'outil d'agent extérieur | 10 minutes |
| Description d'outil tirée d'une carte | 1 024 caractères |
| Parties de message | Texte uniquement, en entrée et en sortie |

## Voir aussi

- [MCP hébergé](/guide/mcp) : l'autre façon d'utiliser des bots depuis l'extérieur, avec les mêmes clés
- [Connexions](/guide/connections) : ajouter et associer des connexions
- [Autonomie et approbations](/guide/autonomy)
- [Des bots qui travaillent ensemble](/guide/bots-together)
- [API HTTP](/develop/api)
