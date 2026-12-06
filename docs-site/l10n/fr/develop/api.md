# API HTTP

Tout ce que font les apps Casama passe par une seule API HTTP, et vous pouvez l'appeler vous aussi : depuis un script shell, un service backend ou votre propre app. Cette page couvre ce que toutes les requêtes ont en commun (authentification, erreurs, limites de débit, idempotence) et comment suivre le travail d'un bot en direct. Pour chaque endpoint et chaque schéma, consultez la [référence de l'API](/api/).

Les routes sont définies une seule fois, sous forme de schémas Zod dans `packages/contracts`, et le document OpenAPI en est généré. La référence, le client Dart et le serveur ne peuvent donc pas diverger.

## URL de base et versions

Utilisez l'adresse API de votre serveur, par exemple `https://casama.example.com`. Toutes les routes se trouvent sous `/v1` :

```sh
curl https://casama.example.com/v1/config
```

| Chemin | Ce que c'est |
| --- | --- |
| `/v1/...` | L'API |
| `/openapi.json` | Le document OpenAPI 3.1 de ce serveur |
| `/docs` | Une référence interactive générée à partir de ce document |
| `/healthz` | `{"status":"ok"}` tant que le processus tourne |
| `/readyz` | 200 quand la base de données et les autres dépendances répondent, 503 sinon |

Le préfixe `/v1` ne change qu'en cas de changement incompatible. Au sein de `/v1`, de nouveaux champs, endpoints et types d'événements peuvent apparaître à tout moment : ignorez donc les champs que vous ne connaissez pas. La version du serveur figure dans `api_version` de `GET /v1/config` et dans `info.version` de `/openapi.json`.

## Configuration publique

`GET /v1/config` ne nécessite aucune connexion. Il donne à un client tout ce dont il a besoin en plus de l'adresse de l'API :

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Champ | Signification |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Où et comment se connecter (voir ci-dessous) |
| `billing_enabled` | Si les forfaits et les paywalls s'appliquent sur ce serveur |
| `default_models` | L'identifiant du modèle par défaut pour chaque fournisseur de modèles |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` ou `max` |
| `signup_proofs` | Les preuves qu'un nouveau compte doit fournir, le cas échéant : `app_check`, `pow` |
| `chatgpt_sign_in` | Si l'on peut connecter un forfait ChatGPT ici |
| `wallpapers_enabled` | Si la recherche de photos de fond d'écran est disponible |
| `trace_url_template` | Où s'ouvre la trace d'une exécution, avec `{trace_id}` dedans, ou `null` |
| `server_voice` | Les fonctions vocales couvertes par les clés du serveur lui-même : `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Les identifiants client Google acceptés par Auth, pour la fenêtre de connexion de Google dans les apps |
| `sign_in_codes` | Si ce serveur génère des codes de connexion à scanner (voir ci-dessous) |
| `signups_open` | `false` quand on ne peut pas créer de compte ici : le client ne doit alors proposer que la connexion |
| `signups_by_invitation` | Si les nouveaux comptes sont réservés aux adresses e-mail invitées par quelqu'un sur ce serveur. Vaut aussi `true` tant que la restriction des inscriptions de Casama Cloud est active |
| `signup_gate` | Uniquement tant que la restriction de Casama Cloud est active : `{ "mode": "invite_only", "waitlist_url": "…" }`. Absent sinon |

Les champs après `default_reasoning_effort` sont facultatifs et peuvent manquer sur certains serveurs.

## Authentification

L'API accepte un **jeton d'accès Supabase** (un JWT) comme jeton bearer :

```http
Authorization: Bearer eyJhbGciOi...
```

Vous en obtenez un en vous connectant au serveur Supabase Auth indiqué dans `/v1/config`. Casama n'a pas son propre endpoint de connexion ; il vérifie la signature du jeton et exige `aud=authenticated` et `role=authenticated`.

### Se connecter avec une adresse e-mail et un mot de passe

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

La réponse contient `access_token`, `refresh_token` et `expires_in` (en secondes). Envoyez le jeton d'accès à Casama. Avant son expiration, échangez le jeton d'actualisation contre une nouvelle paire :

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Ce sont des endpoints Supabase Auth standard : n'importe quelle bibliothèque cliente Supabase fonctionne aussi. Le [SDK Dart](/develop/sdk) et la [CLI](/develop/cli) gèrent la connexion et l'actualisation pour vous, y compris les codes de lien magique et la connexion en deux étapes.

::: tip Connexion en deux étapes
Un espace de travail peut exiger la connexion en deux étapes pour ses propriétaires et ses admins. Un jeton issu d'une connexion par mot de passe seul fonctionne toujours pour le reste, mais les actions d'administration dans cet espace de travail répondent 403 avec le code `mfa_required` tant que vous n'avez pas vérifié un second facteur (une session `aal2`).
:::

### Et les clés API d'espace de travail ?

Les clés API d'espace de travail (`ksk_...`, créées par les admins dans les réglages de l'espace de travail) ne fonctionnent pas sur `/v1`. Elles servent à l'[endpoint MCP hébergé](/guide/mcp) et aux appels [agent à agent](/develop/a2a). Pour les scripts qui appellent l'API REST, connectez-vous en tant que personne (un compte dédié fait très bien l'affaire) et actualisez le jeton comme indiqué ci-dessus.

### Endpoints sans jeton

Quelques endpoints ne nécessitent aucun jeton bearer :

- `GET /v1/config`, `GET /v1/app-config` (les [réglages distants de l'app](/self-hosting/operations#remote-app-settings) du propriétaire) et `GET /v1/signup/challenge`
- `GET /v1/join/preview` et `GET /v1/referral/preview`, qui montrent ce qu'ouvre une invitation avant de rejoindre
- les [routes de la liste d'attente](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, qui échange un code de connexion scanné contre un jeton de connexion à usage unique
- `/healthz` et `/readyz`
- les [webhooks](/develop/webhooks) entrants sous `/hooks/`, qui vérifient une signature à la place

Deux endpoints WebSocket utilisent leurs propres jetons au lieu d'un jeton bearer : la vue en direct d'un ordinateur (`GET /v1/computers/{id}/stream`, avec le jeton de `POST /v1/computers/{id}/stream-session`) et la connexion de l'app de bureau à l'ordinateur (`GET /v1/local-computer/connect`).

### Connecter un autre appareil avec un code

Quand `sign_in_codes` vaut `true` dans `/v1/config`, un client connecté peut générer un code à usage unique avec `POST /v1/auth/pairing-codes` et l'afficher sous forme de QR code. L'autre appareil envoie le code scanné à `POST /v1/auth/pairing-codes/redeem` et reçoit en retour un jeton de connexion à usage unique. Les apps s'en servent pour connecter un téléphone à un serveur joint via [Casama Link](/guide/casama-link).

## La liste d'attente (Casama Cloud)

Casama Cloud peut n'accepter de nouveaux comptes que sur invitation. Les routes ci-dessous n'existent que là. Un serveur sans liste d'attente, comme un serveur auto-hébergé, répond à chacune d'elles par 404 `waitlist_off`. Tant que la restriction est active, `GET /v1/config` contient `signup_gate` et `signups_by_invitation: true`.

Sans connexion. Les deux premières nécessitent un puzzle d'inscription résolu (voir `GET /v1/signup/challenge`) :

| Route | Ce qu'elle fait | Erreurs |
| --- | --- | --- |
| `POST /v1/waitlist` | Ajoute une adresse e-mail à la liste d'attente. N'envoie aucun e-mail. Répond de la même façon pour toutes les adresses | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Utilise un code d'invitation pour une adresse e-mail, qui peut ensuite s'inscrire avec n'importe quelle méthode de connexion. Accepte `email`, ou à la place un jeton d'identité Apple ou Google (voir ci-dessous) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 quand les clés d'Apple ou de Google ne peuvent pas être récupérées |
| `GET /v1/invites/preview?code=` | Indique ce qu'est un code d'invitation et s'il lui reste une invitation | 404, 429 |
| `POST /v1/waitlist/leave` | Retire une adresse de la liste d'attente, avec le jeton de son e-mail « Vous y êtes » | 400, 404, 429 |

Un code est le code à 6 caractères d'un membre, un code de campagne, le code à usage unique d'un e-mail « Vous y êtes » (`XXXX-XXXX`, valable pour une adresse de plus) ou un lien d'invitation. `kind` dans la réponse vaut `personal`, `campaign` ou `one_time`.

**Avec un jeton d'identité.** Pour Se connecter avec Apple et la fenêtre de connexion de Google, envoyez le jeton d'identité au lieu de `email` : l'adresse qu'il contient est alors admise. C'est ainsi qu'une adresse « Masquer mon adresse e-mail » d'Apple obtient une invitation. Connectez-vous ensuite avec le même jeton.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

Le serveur vérifie la signature du jeton par rapport aux clés publiées par Apple ou Google, ainsi que son émetteur, son expiration et son audience (l'un des identifiants client acceptés par Auth : `APPLE_SIGNIN_APP_ID` et `APPLE_SIGNIN_SERVICES_ID` pour Apple, `GOOGLE_AUTH_CLIENT_ID` pour Google). Quand le jeton porte une claim `nonce`, envoyez le nonce brut dans `token_nonce` : la claim doit en être le SHA-256 en hexadécimal, comme le vérifie Auth. Une adresse Google doit être vérifiée.

**À l'inscription.** Une inscription peut transmettre le code dans ses métadonnées utilisateur, et le hook d'inscription l'utilise aussitôt pour l'adresse inscrite, de la même façon. Avec supabase-js ou supabase_flutter, c'est `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Un code épuisé place l'adresse sur la liste d'attente et l'inscription est refusée avec la phrase habituelle. Une inscription par e-mail a toujours besoin de sa `signup_proof`, et la preuve est vérifiée avant que le code soit utilisé.

Propriétaires de l'instance uniquement :

| Route | Ce qu'elle fait | Erreurs |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Les chiffres, la restriction, le dernier jour du lot quotidien (`stats.last_batch`) et une page d'entrées | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Admet les entrées choisies, ou les N suivantes. Elles sont admises à mesure que partent leurs e-mails « Vous y êtes », jamais plus que le nombre du jour | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Admet des adresses à la main | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Supprime une entrée. Une adresse supprimée ne peut plus s'inscrire | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Lit la restriction des inscriptions | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Active ou désactive la restriction et définit son heure d'ouverture et ses chiffres. Les champs omis gardent leur valeur. Prend effet sous 15 secondes | 400, 401, 403, 404 |

**Le lot quotidien.** Avec `daily_admit` supérieur à 0, une fois par jour à partir de `batch_hour_utc` (UTC, 15 par défaut), le worker choisit jusqu'à `daily_admit` personnes dans la liste d'attente, jamais plus que ce que permettent les e-mails « Vous y êtes » du jour (`daily_emails_max`). Il saute la journée et envoie une notification aux propriétaires de l'instance quand la veille a été chargée : les ordinateurs ont utilisé à leur pic 7/9 de la mémoire qui leur est réservée (`COMPUTER_HOST_MEMORY_GB`), ou les dépenses en modèles sur la clé de Casama ont dépassé 60 % de `OPENROUTER_DAILY_CAP_USD` (50 par défaut). Les propriétaires peuvent toujours admettre des personnes à la main. | `GET /v1/admin/invite-campaigns` | Liste les codes d'invitation de campagne | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Crée un code de campagne avec un total | 400 `bad_code`, 401, 403, 404, 409 quand le code existe | | `PATCH /v1/admin/invite-campaigns/{code}` | Modifie le total, les dates ou le nom d'un code, ou le désactive | 400, 401, 403, 404 |

## Erreurs

Les erreurs utilisent les problem details de la [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), avec le type de contenu `application/problem+json` et un `code` stable sur lequel vous pouvez vous baser :

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Champ | Signification |
| --- | --- |
| `code` | Stable et lisible par une machine. Basez-vous sur lui, pas sur `title` ni `detail`. |
| `status` | Le statut HTTP, répété |
| `title` | Le nom standard du statut |
| `detail` | Une phrase destinée aux personnes. Elle peut changer. |
| `instance` | Le chemin de la requête |
| `errors` | Pour `validation_failed` : une entrée par champ incorrect, avec son `path` en notation pointée |

Codes courants :

| Statut | Code | Quand |
| --- | --- | --- |
| 400 | `validation_failed` | Le corps, la query ou le chemin ne correspondait pas au schéma |
| 401 | `unauthorized` | Aucun jeton bearer sur une route qui en exige un |
| 401 | `invalid_token` | Le jeton est mal formé, expiré ou n'est pas un jeton utilisateur |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Une limite du forfait a été atteinte (uniquement quand la facturation est active) |
| 402 | `out_of_credits` | L'espace de travail n'a plus de crédits, donc un ordinateur ne démarrera pas (uniquement quand la facturation est active) |
| 403 | `forbidden` | Votre session est ouverte, mais vous n'avez pas le droit de faire ceci |
| 403 | `mfa_required` | L'espace de travail exige la connexion en deux étapes pour cette action |
| 403 | `email_unverified` | Confirmez votre adresse e-mail avant de démarrer un ordinateur |
| 403 | `workspace_suspended` | Le propriétaire de l'instance a suspendu cet espace de travail |
| 403 | `computer_forbidden` | Les fichiers d'un ordinateur personnel sont réservés à son propriétaire et aux bots qu'il a autorisés |
| 404 | `not_found` | Cette route n'existe pas |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | L'élément n'existe pas ou vous ne pouvez pas le voir |
| 409 | `run_finished` | Vous avez essayé d'annuler une exécution déjà terminée |
| 409 | `device_offline` | L'app de bureau d'un ordinateur personnel n'est pas connectée |
| 409 | `chat_private` | Une discussion qui contient des données personnelles d'un appareil ne peut pas être partagée publiquement |
| 422 | `idempotency_key_reused` | La `Idempotency-Key` a été utilisée pour une autre requête |
| 429 | `rate_limited` | Trop de requêtes ; voir `Retry-After` |
| 429 | `too_many_links` | L'espace de travail a atteint son nombre quotidien de liens publics de la Bibliothèque |
| 500 | `internal_error` | Un bug du serveur. Réessayez plus tard ; le serveur l'a enregistré. |
| 503 | `computer_unavailable` | L'ordinateur du bot était injoignable (arrêt, réveil ou redémarrage en cours). Réessayez sous peu. |
| 503 | `capacity_full` | Le serveur n'a pas la place de démarrer un autre ordinateur pour le moment. Réessayez dans quelques minutes. |

Chaque réponse contient un en-tête `x-request-id`. Envoyez votre propre `x-request-id` pour relier une requête à vos logs, et indiquez-le quand vous signalez un problème.

## Limites de débit

Les requêtes vers `/v1/*` et `/hooks/*` sont limitées par minute, par utilisateur connecté (ou par adresse IP du client sans jeton). La valeur par défaut est de 120 requêtes par minute ; en auto-hébergement, on la modifie avec `RATE_LIMIT_PER_MINUTE`.

Au-delà de la limite, l'API répond 429 avec le code `rate_limited` et un en-tête `Retry-After` en secondes. Attendez ce délai, puis réessayez.

La fenêtre est une minute fixe gardée en mémoire par le processus de l'API : un serveur qui exécute plusieurs processus d'API compte donc chacun séparément. Les chemins [Casama Link](/guide/casama-link) sous `/link/`, qu'appellent les serveurs auto-hébergés, ont une limite dix fois plus élevée.

## Clés d'idempotence

Les erreurs réseau arrivent. Pour réessayer un `POST`, `PUT`, `PATCH` ou `DELETE` sans l'exécuter deux fois, envoyez un en-tête `Idempotency-Key` avec une valeur que vous générez une fois par action (un UUID convient très bien) :

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- La première réponse qui n'est pas une erreur serveur (statut inférieur à 500) est enregistrée, et une nouvelle tentative avec la même clé reçoit le même statut et le même corps, avec l'en-tête `idempotent-replayed: true`.
- Les clés appartiennent à l'utilisateur connecté et sont conservées 24 heures.
- Réutiliser une clé pour une autre méthode ou un autre chemin renvoie 422 `idempotency_key_reused`.
- Les clés font jusqu'à 255 caractères ; une clé plus longue renvoie 400 `validation_failed`. Les requêtes sans jeton, ainsi que les requêtes `GET`, ignorent l'en-tête.

## Listes et pagination

La plupart des endpoints de liste renvoient tout ce que vous pouvez voir en une seule réponse, dans un objet :

```json
{ "items": [ { "id": "..." } ] }
```

Quelques listes sont paginées, chacune de la façon qui lui convient :

| Liste | Comment paginer |
| --- | --- |
| Événements d'exécution (`GET /v1/runs/{id}/events`) | Par numéro de séquence : `after_seq` et `limit` (voir [ci-dessous](#read-events-after-the-fact)) |
| La Bibliothèque (`GET /v1/creations`) | Par curseur : renvoyez le `next_cursor` de la réponse dans `cursor` jusqu'à ce qu'il vaille `null` |
| Les messages d'une discussion (`GET /v1/conversations/{id}/thread`) | Sans `limit`, toute la branche. Avec `limit` (jusqu'à 500), les messages les plus récents ; ajoutez `before=<message id>` pour la page précédente |

La [référence de l'API](/api/) liste les paramètres de chaque endpoint.

## Exécutions et événements en direct

Quand vous envoyez un message, le bot lance une **exécution** : une tâche complète, de la lecture de votre message jusqu'à sa réponse finale. Chaque étape d'une exécution est un **événement**, enregistré dans l'ordre. Vous pouvez les lire après coup, ou les recevoir en flux pendant que l'exécution travaille.

### L'enveloppe d'événement

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Champ | Signification |
| --- | --- |
| `v` | Version du protocole, actuellement `1` |
| `run_id`, `bot_id` | Quelle exécution, quel bot |
| `seq` | 1, 2, 3, ... par exécution, sans trou |
| `ts` | Quand c'est arrivé |
| `type` | Le type d'événement |
| `payload` | Dépend de `type` |

Ignorez les types d'événements que vous ne connaissez pas : de nouveaux types sont ajoutés sans changement de version.

### Types d'événements

Ceux qui intéressent la plupart des clients :

| Type | Payload | Signification |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | L'exécution a commencé |
| `message.delta` | `message_id`, `text` | Un morceau de la réponse du bot ; ajoutez `text` à la suite |
| `message.completed` | `message_id`, `content` | La réponse est complète ; `content` est la liste complète des parties |
| `tool.started` | `call_id`, `tool`, `args_redacted` | Le bot a commencé à utiliser un outil |
| `tool.output` | `call_id`, `chunk` | La sortie d'un outil en cours d'exécution, comme une commande shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | L'outil a terminé |
| `tool.failed` | `call_id`, `error_code`, `message` | L'outil a échoué ; l'exécution continue généralement |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | Le bot attend que quelqu'un approuve une étape |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` ou `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Totaux cumulés de l'exécution |
| `notice` | `code`, `message` | Une information sur l'exécution que la personne doit connaître |
| `run.completed` | `final_message_id` | Terminée. Le dernier événement. |
| `run.failed` | `error_code`, `message` | Échouée. Le dernier événement. |
| `run.cancelled` | `cancelled_by` | Annulée. Le dernier événement. |

Autres événements possibles : `secret.requested` et `secret.resolved` (le bot a demandé un secret), `takeover.requested` et `takeover.resolved` (le bot a demandé à une personne de prendre le contrôle de son ordinateur), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` et `subrun.completed` (travail confié à un assistant), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (un serveur sur l'ordinateur de la personne a besoin qu'elle se connecte), `mcp.question` et `mcp.question_resolved` (un serveur MCP connecté a posé une question à la personne ; répondez avec `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (une carte interactive dans la discussion) et `screen.pointer` (l'endroit de l'écran de son ordinateur où le bot s'apprête à cliquer ou à taper : `x` et `y` dans une image de `width` par `height`, envoyé juste avant l'étape, pour dessiner un curseur sur l'écran). La [référence de l'API](/api/) donne chaque payload sous forme de schéma (`RunEvent`).

### Lire les événements après coup

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (0 par défaut) renvoie les événements dont le `seq` est supérieur. `limit` va de 1 à 1000 (500 par défaut). Pour paginer, rappelez avec `after_seq` égal au dernier `seq` reçu. `run_status` est l'état actuel de l'exécution : `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` ou `cancelled`.

### Recevoir les événements en direct (SSE)

Envoyez `Accept: text/event-stream` au même endpoint pour obtenir un flux d'[événements envoyés par le serveur](https://html.spec.whatwg.org/multipage/server-sent-events.html) :

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- Le flux envoie d'abord chaque événement enregistré après `after_seq`, puis les événements en direct à mesure qu'ils se produisent.
- Chaque `run_event` a le `seq` de l'événement comme `id` SSE.
- Quand rien ne se passe, un événement `ping` arrive toutes les 15 secondes. Ignorez-le.
- Le serveur ferme le flux après `run.completed`, `run.failed` ou `run.cancelled`. Si l'exécution était déjà terminée, vous recevez les événements enregistrés, puis le flux se ferme.

**Reconnexion.** Si la connexion tombe, reconnectez-vous avec l'en-tête `Last-Event-ID` égal au dernier `seq` traité (ou `?after_seq=`). Vous recevez exactement les événements manqués. Les événements sont enregistrés avant d'être envoyés : si vous suivez `seq`, rien n'est perdu et rien n'est envoyé deux fois. `watchRun` du SDK Dart s'en charge pour vous, avec un backoff.

::: details Apps : Supabase Realtime
L'app Casama reçoit plutôt les événements en direct via Supabase Realtime (sujet privé `run:<run id>`) et comble les trous éventuels avec `GET /v1/runs/{id}/events?after_seq=`. Pour les scripts et les serveurs, SSE est le choix le plus simple.
:::

### Approbations

Quand une exécution attend sur un événement `approval.requested`, une personne qui y a accès l'approuve ou la refuse :

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` vaut `approved` ou `denied` ; ajoutez `"always_allow": true` pour ne plus demander pour cet outil sur ce bot. Un refus ne fait échouer que cette étape, et le bot continue. Les approbations du bot d'administration (outils nommés `admin.*`) exigent une session connectée normale d'un propriétaire de l'instance et ne peuvent pas être toujours autorisées ([le bot d'administration](/guide/workspaces#the-admin-bot)) ; `GET` et `PUT /v1/admin/admin-bot` lisent et définissent de quel bot il s'agit. `GET /v1/approvals?org_id=...&status=pending` liste ce qui attend. Voir [Autonomie et approbations](/guide/autonomy) pour savoir comment le risque décide de ce qui demande une approbation.

### Annuler une exécution

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

L'API répond 202 avec l'exécution, et le worker l'arrête (ainsi que les exécutions d'assistants qu'elle a lancées) en deux secondes environ. L'exécution se termine alors par un événement `run.cancelled`. Annuler une exécution déjà terminée renvoie 409 `run_finished`.

## La Bibliothèque

Tout ce que font les bots et que vous pouvez rouvrir (pages, images, vidéos, sons, documents et fichiers conservés) est une **création**, listée dans la Bibliothèque. Listez les créations d'un espace de travail, des plus récentes aux plus anciennes :

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtrez avec `kind` (`page`, `image`, `video`, `audio`, `document` ou `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` ou un terme de recherche dans `q`. `sort=opened` liste ce que vous avez ouvert le plus récemment. `limit` va de 1 à 100 (40 par défaut).

Lisez-en une avec `GET /v1/creations/{id}`. Ses octets viennent de `GET /v1/creations/{id}/content` (images, vidéos et sons ; une plage d'octets est prise en charge), son image de carte de `/cover` quand `has_cover` vaut true, et le PDF d'un document de `/preview` quand `has_preview` vaut true.

Changez qui peut la voir avec `PATCH` :

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` vaut `private`, `workspace` (tous les membres) ou `public` (toute personne disposant du lien). Le lien public ne figure dans `public_url` que dans cette réponse-là ; rendre l'élément de nouveau public donne un nouveau lien et l'ancien cesse de fonctionner. Le même `PATCH` le renomme (`title`), l'épingle (`pinned`) ou le classe dans un projet (`project_id`). `DELETE` le masque aussitôt, et `POST /v1/creations/{id}/restore` le fait revenir dans les 30 jours.

Un lien public ouvre une visionneuse en lecture seule sur l'adresse des pages du serveur, sans scripts. Les images, vidéos, sons et PDF s'affichent dans la page ; tout autre fichier est téléchargé à la place.

## Exporter ou partager une discussion

Téléchargez une discussion en Markdown (par défaut) ou en JSON. Elle ne contient que ce que vous pouvez voir :

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Créez un lien public en lecture seule vers elle :

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Seule la personne qui a lancé la discussion, ou quelqu'un qui gère son bot, peut la partager. La partager de nouveau donne un nouveau lien ; `{"public": false}` désactive le lien et renvoie `{"url": null}`. Une discussion qui contient des données personnelles d'un appareil répond 409 `chat_private`.

## Réactions

Réagissez à un message avec un emoji, comme le fait l'app. Une réaction par personne et par message : un autre emoji remplace le vôtre.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` sur le même chemin retire la vôtre. `GET …/messages/$MESSAGE/reactions` liste toutes les réactions avec le nom et la photo de la personne ou du bot. Chaque message de `GET /v1/conversations/{id}/thread` porte ses `reactions`, regroupées par emoji, les plus nombreuses en premier ; `users` contient les 20 premières personnes.

Une réaction ne lance jamais d'exécution ; le bot la voit la prochaine fois qu'il travaille dans la discussion. Erreurs : 400 `invalid_emoji` quand le texte n'est pas exactement un emoji, 400 `not_reactable` pour les étapes d'outils et les autres messages que les personnes ne lisent pas, 404 `message_not_found`, et 429 `rate_limited` au-delà de 60 changements par minute. Les apps qui suivent une discussion reçoivent une diffusion `message_reaction` sur son sujet Realtime.

## S'y retrouver

La [référence de l'API](/api/) regroupe les endpoints par tag. Les principaux groupes :

| Domaine | Chemins |
| --- | --- |
| Espaces de travail, membres, invitations, réglages | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Les bots et leur mémoire | `/v1/bots`, `/v1/bots/{id}/...` |
| Discussions et exécutions | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Routines, tickets, suivis | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Ordinateurs | `/v1/computers`, `/v1/local-devices` |
| La Bibliothèque et les pages | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Connexions et clés de modèles | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Compétences et plugins | `/v1/skills`, `/v1/plugins` |
| Utilisation et facturation | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Propriétaire de l'instance | `/v1/admin/...` |

## Pas à pas : discuter avec un bot depuis le terminal

Voici comment tout assembler avec `curl` et `jq`. Il vous faut un compte sur le serveur et un bot que vous pouvez utiliser.

**1. Connectez-vous.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Trouvez votre espace de travail et votre bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Démarrez une conversation.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Envoyez un message.** L'API répond 202 avec l'exécution qu'elle a lancée.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

La réponse contient aussi `message_id` et `conversation_id`. Si le bot travaillait déjà dans cette conversation, `joined` vaut `true` et `run_id` est cette exécution : il lit votre message avant son étape suivante.

**5. Suivez l'exécution en flux** et affichez la réponse à mesure qu'elle arrive :

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Vérifiez le résultat.** `GET /v1/runs/{id}` renvoie l'état de l'exécution, les jetons, le coût et l'éventuelle erreur ; `GET /v1/conversations/{id}/thread` renvoie les messages de la conversation, des plus anciens aux plus récents.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Limites

| Élément | Limite |
| --- | --- |
| Requêtes | 120 par minute par utilisateur ou adresse IP par défaut (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 caractères ; conservée 24 heures |
| `text` du message | 100 000 caractères |
| Pièces jointes par message | 10 |
| Événements d'exécution par page | 1 000 (500 par défaut) |
| Éléments de la Bibliothèque par page | 100 (40 par défaut) |
| Messages de discussion par page | 500 |
| Nouveaux liens publics de la Bibliothèque | 20 par espace de travail et par jour |
| Bots dans une discussion de groupe | 10 |

## Voir aussi

- [Référence de l'API](/api/) : tous les endpoints et schémas
- [SDK Dart](/develop/sdk) : un client typé avec connexion et `watchRun`
- [CLI](/develop/cli) : la même API depuis votre terminal
- [Webhooks](/develop/webhooks) : lancer des routines depuis d'autres services
- [Agent à agent (A2A)](/develop/a2a) : appeler des bots avec des clés API d'espace de travail
- [MCP hébergé](/guide/mcp) : utiliser des bots depuis des apps d'IA
