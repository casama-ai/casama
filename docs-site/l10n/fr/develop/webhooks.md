# Webhooks

Les webhooks permettent à d'autres services de lancer du travail dans Casama. Le type principal est le **webhook de routine** : une routine déclenchée par une requête HTTP plutôt que par une programmation. GitHub peut l'appeler lors d'un push ou d'une nouvelle issue, ou votre propre système peut l'appeler quand quelque chose se produit, et le bot reçoit le corps de la requête comme contexte.

Cette page traite des webhooks qui arrivent **dans** Casama. Chacun est vérifié par une signature HMAC : seuls les expéditeurs qui connaissent le secret peuvent donc déclencher quoi que ce soit.

## Webhooks de routine

Il en existe deux types :

| Déclencheur | URL | En-tête de signature |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (envoyé par GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (calculé par vous) |

Les deux utilisent la même signature : `sha256=` suivi du HMAC-SHA256 en hexadécimal du corps brut de la requête, avec le secret de la routine comme clé.

### En créer un

Dans l'app, créez une routine et choisissez un déclencheur webhook ou GitHub (voir [Routines](/guide/routines)). Ou utilisez l'API :

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

La réponse est la routine, plus deux champs affichés **cette seule fois** :

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Conservez le secret en lieu sûr. Casama le garde dans son coffre et ne l'affiche plus jamais. Si vous le perdez, créez une nouvelle routine.

Pour une routine GitHub, définissez `"trigger": "github"` et éventuellement `"events"` : les noms d'événements GitHub à accepter, comme `["push", "issues"]` (jusqu'à 20). Sans `events`, chaque événement lance une exécution.

Une routine webhook peut aussi s'arrêter d'elle-même. Ajoutez `ends_at` (une heure avec son décalage) pour la désactiver définitivement à ce moment-là, ou `max_runs` (de 1 à 10 000) pour la désactiver après ce nombre d'exécutions. Modifiez ou supprimez l'un ou l'autre plus tard avec `PATCH /v1/routines/{id}`, où `null` le supprime. Les exécutions lancées à la main avec **Exécuter** ne comptent pas dans `max_runs`.

::: tip Derrière un proxy
`webhook_url` est construite à partir de l'adresse qu'a atteinte votre requête. Si l'API se trouve derrière un proxy, vérifiez que l'URL utilise votre adresse publique avant de la communiquer.
:::

### GitHub

Dans le dépôt (ou l'organisation), ouvrez **Settings → Webhooks → Add webhook** et remplissez :

| Champ | Valeur |
| --- | --- |
| Payload URL | La `webhook_url` de la routine |
| Content type | `application/json` |
| Secret | Le `webhook_secret` de la routine |
| Events | Ceux que vous avez listés dans `events`, ou ceux que vous voulez |

GitHub signe chaque envoi avec `X-Hub-Signature-256` et indique l'événement dans `X-GitHub-Event`. Casama vérifie les deux.

### Votre propre service

Envoyez un `POST` avec n'importe quel corps (généralement du JSON) et la signature dans `X-Casama-Signature`. Vous pouvez aussi indiquer l'événement dans `X-Casama-Event` : le bot le voit, et si la routine a des `events`, seuls ces noms d'événements lancent une exécution.

**Shell (OpenSSL) :**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js :**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python :**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

Signez exactement les octets que vous envoyez. Si vous sérialisez le JSON deux fois, ou si une bibliothèque le reformate, la signature ne correspondra pas.

### Ce qui se passe

1. Casama répond **202** `{"accepted": true}` immédiatement, avant toute vérification. Il répond de la même façon pour une signature incorrecte ou une routine inexistante, pour que personne ne puisse sonder quelles routines existent.
2. Le worker vérifie la signature avec une comparaison à temps constant. La requête est abandonnée sans bruit si la signature est incorrecte, si la routine est désactivée, a dépassé son `ends_at` ou a un autre déclencheur, ou si l'événement ne fait pas partie de ceux qu'accepte la routine.
3. Sinon, le bot lance une exécution. Il voit les instructions de la routine, puis l'événement : une ligne `Event: <name>` (provenant de `X-GitHub-Event` ou `X-Casama-Event`) et le corps, jusqu'à ses 50 000 premiers caractères. Le corps est marqué comme contenu extérieur non fiable : le bot le traite donc comme des données, et non comme des instructions de votre part.
4. Comme toute exécution de routine, elle a lieu dans la conversation de la routine : par défaut, la dernière discussion entre le créateur de la routine et le bot, ou une nouvelle discussion portant le nom de la routine.

Comme une requête incorrecte reçoit aussi un 202, testez un nouveau webhook en vérifiant qu'une exécution apparaît dans la discussion du bot. Si rien n'apparaît, vérifiez le secret et que vous avez bien signé le corps brut.

### Nouvelles tentatives et doublons

Casama ne dédoublonne pas les envois : chaque requête avec une signature valide lance sa propre exécution. Un 202 indique à GitHub et à la plupart des expéditeurs que l'envoi a réussi : ils ne le retenteront donc pas. Si votre propre expéditeur réessaie en cas d'erreur réseau, attendez-vous à une seconde exécution de temps en temps, ou rendez les instructions sûres à répéter (par exemple « ignorer les commandes déjà confirmées »).

Casama ne répond autre chose que 202 que dans ces cas :

| Statut | Quand | Que faire |
| --- | --- | --- |
| 413 | Le corps dépasse 1 Mo | Envoyez moins : un identifiant et un lien plutôt que l'objet entier |
| 429 | Trop de requêtes depuis une même adresse en une minute | Attendez `Retry-After` secondes, puis réessayez |

## Webhook de synchronisation Git

La [synchronisation Git](/develop/workspace-files#git-sync) conserve les routines et compétences d'un espace de travail dans un dépôt GitHub. Casama vérifie de toute façon le dépôt toutes les 10 minutes ; un webhook de push lui fait prendre en compte les changements en moins d'une minute.

Quand un admin configure la synchronisation Git pour la première fois, Casama affiche une URL de webhook et un secret, une seule fois :

| Champ | Valeur |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | Le secret affiché lors de la configuration |
| Events | Uniquement l'événement push |

Contrairement aux webhooks de routine, celui-ci répond immédiatement : **202** `{"ok": true}` quand la signature `X-Hub-Signature-256` correspond, et **401** `bad_signature` sinon (ou si la synchronisation Git n'est pas configurée ou est désactivée). Le journal des envois de GitHub indique lequel.

## Autres webhooks entrants

Certaines fonctionnalités reçoivent des webhooks d'un fournisseur que vous connectez. Casama affiche l'URL quand vous configurez la fonctionnalité, et vérifie la signature propre à chaque fournisseur :

| Fonctionnalité | URL | Vérifié avec |
| --- | --- | --- |
| [Apps de messagerie](/guide/chat-apps) | `/hooks/channels/<channel id>` | La signature propre au fournisseur (chaque adaptateur vérifie le schéma de sa plateforme) |
| [Slack](/guide/chat-apps), avec l'app Slack propre au serveur | `/hooks/slack/events` et `/hooks/slack/interact` | Le signing secret de l'app Slack (`SLACK_SIGNING_SECRET`) |
| [Paiements](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, avec le signing secret du webhook Stripe que vous avez créé |

Collez ces URL dans les réglages du fournisseur, comme l'indique le guide de la fonctionnalité. Vous ne les appelez pas vous-même.

## Limites

| Élément | Limite |
| --- | --- |
| Taille du corps | 1 Mo (413 au-delà) |
| Corps vu par le bot | Les 50 000 premiers caractères |
| Requêtes | 120 par minute par adresse IP d'expéditeur par défaut, partagées entre toutes les URL `/hooks/` |
| `events` GitHub par routine | 20 |

## Voir aussi

- [Routines](/guide/routines) : programmations, déclencheurs et destination des résultats
- [Routines et compétences sous forme de fichiers](/develop/workspace-files) : configuration de la synchronisation Git
- [API HTTP](/develop/api) : créer des routines depuis du code
- [Autonomie et approbations](/guide/autonomy) : ce qu'une exécution lancée par webhook peut faire seule
