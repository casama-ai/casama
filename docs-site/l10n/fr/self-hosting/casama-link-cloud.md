# Modèles, ordinateurs et crédits Casama Cloud

Faites tourner votre propre serveur Casama et laissez Casama Cloud payer les appels aux modèles, héberger les ordinateurs des bots, ou les deux. Vos bots, conversations, mémoire et fichiers restent sur votre serveur.

Il y a deux façons de s'y prendre :

- **[La méthode en un seul bouton](#use-casama-cloud-models) :** activez **Casama Cloud** dans **Réglages → Modèles**. Aucune clé à copier. C'est la première moitié de cette page.
- **[La méthode avec une clé manuelle](#the-manual-way-a-casama-link-key) :** créez une clé Casama Link à la main. Elle est nécessaire pour les ordinateurs cloud et fonctionne toujours pour les modèles. C'est la seconde moitié.

Voici la partie payante de Casama Link. La partie gratuite, une adresse joignable depuis votre téléphone et les notifications, se trouve sur [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access). Consultez la [présentation de Casama Link](/guide/casama-link) pour voir comment les deux s'articulent.

Vous préférez ne plus gérer de serveur ? Consultez [Passer à Casama Cloud](/self-hosting/move-to-cloud).

## Utiliser les modèles Casama Cloud

Un seul bouton suffit pour que vos bots utilisent les modèles de Casama, payés par un forfait Casama Cloud. Vous pouvez l'activer ou le désactiver à tout moment.

1. Ouvrez **Réglages → Modèles** et choisissez **Casama Cloud**. Seuls les admins du serveur voient ce bouton. Les autres personnes voient qui paie.
2. Connectez-vous avec votre compte Casama. Si vous vous êtes déjà connecté pour votre licence, cette étape est sautée.
3. Choisissez qui paie. Prenez un espace de travail Casama Cloud que vous possédez ou gérez. Si vous n'en avez aucun, choisissez **En créer un**.
4. Choisissez un forfait, sauf si l'espace de travail en a déjà un qui couvre cet usage. Ou choisissez **Essayer d'abord**.
5. Vérifiez l'écran récapitulatif, puis choisissez **Activer Casama Cloud**.

Depuis un terminal, pour un serveur sans app ouverte :

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` se connecte à Casama Cloud avec votre compte et transmet au serveur un code à usage unique : votre connexion Cloud n'atteint donc jamais le serveur. La CLI doit aussi être connectée au serveur en tant qu'admin. Voir [CLI](/develop/cli).

### Qui paie

C'est l'espace de travail Casama Cloud que vous choisissez qui paie, jamais votre licence. Une licence personnelle, d'essai ou professionnelle n'entre pas en jeu. Le forfait, l'utilisation incluse et la limite quotidienne de l'espace de travail sont partagés avec tout ce qu'il utilise d'autre sur Cloud, et avec chaque serveur qu'il paie. Il n'y a pas de prix à part pour l'auto-hébergement. Les forfaits Cloud gratuits ne comptent pas : il faut un forfait payant ou des crédits achetés.

### Utilisation gratuite pour essayer

**Essayer d'abord** offre environ 0,50 $ d'utilisation gratuite, une fois par compte Casama : plusieurs centaines de messages. Aucun achat n'est nécessaire. Une fois cette utilisation épuisée, l'écran vous demande de choisir un forfait.

### Ce qui est vérifié

Chaque appel est vérifié sur Casama Cloud avant de s'exécuter :

- **Forfait.** L'espace de travail a un forfait payant, des crédits achetés ou de l'utilisation gratuite restante.
- **Places.** Sur un serveur professionnel ou d'essai, les personnes qui utilisent le serveur sont comptées comme des places sur Cloud. Au-delà des places du forfait, chaque personne en plus est facturée au prix Cloud par personne supplémentaire. L'écran récapitulatif indique ce que cela coûte avant que vous confirmiez.
- **Limite quotidienne.** Une seule limite quotidienne est partagée par Cloud et chaque serveur que l'espace de travail paie : l'utiliser à deux endroits ne permet pas de dépasser la limite.
- **Crédits.** Il y en a assez pour l'appel.

### Facturation

Les appels sont facturés au prix pratiqué par Casama Cloud, d'abord sur l'utilisation incluse de l'espace de travail, puis sur ses crédits. Les mêmes appels apparaissent dans l'écran **Facturation** de l'espace de travail sous le nom de votre serveur, et dans l'écran **Utilisation** de votre serveur avec l'utilisation incluse restante et les dépenses du jour par rapport à la limite.

### Ce que l'écran récapitulatif change

- **Le chat et le travail en arrière-plan** basculent pour les bots que vous choisissez. Par défaut, ce sont les bots sans clé qui fonctionne. Chaque bot indique ce qu'il utilisait avant et ce qu'il utilise maintenant, et vous prévient quand le nouveau modèle risque de répondre plus brièvement ou avec moins de soin. Essayez d'abord avec un seul bot si vous hésitez.
- **La recherche dans la mémoire, les images, la lecture à voix haute et la dictée** basculent uniquement là où aucune de vos propres clés ne couvre la tâche. La mémoire est un choix à part : elle se réindexe en arrière-plan, et la recherche continue de fonctionner par mots pendant ce temps.
- **La voix en direct, les appels téléphoniques et la vidéo** continuent d'utiliser vos propres clés.

Casama choisit le modèle pour chaque tâche, et il peut changer à mesure que de meilleurs modèles arrivent. Rien à mettre à jour de votre côté.

### Membres sur un serveur professionnel ou d'essai

Les admins choisissent qui peut utiliser Casama Cloud (tout le monde ou certaines personnes) et peuvent fixer une limite quotidienne par personne. Les personnes voient **Casama Cloud, payé par** suivi du nom de l'espace de travail sur le modèle d'un bot, et reçoivent un avis la première fois qu'un de leurs bots répond par ce biais.

### Votre propre clé en secours

Activez **Si Casama Cloud est épuisé ou inaccessible, utiliser ma propre clé** pour que vos bots répondent avec votre propre clé quand Cloud ne peut pas. Chacune de ces réponses indique qu'elle vient de votre propre clé. C'est désactivé par défaut et n'apparaît que si vous avez une clé qui fonctionne. Un secours dans l'autre sens (votre propre clé échoue, Cloud répond) se règle dans **Quand Casama Cloud ne peut pas répondre**.

### Le désactiver

Choisissez **Désactiver** sur le même écran. Il liste chaque bot et la clé à laquelle il revient : sa clé précédente si elle fonctionne encore, sinon la clé par défaut de l'espace de travail, sinon **Nécessite une clé**. Confirmez, et les modèles Casama Cloud s'arrêtent aussitôt. Rien d'autre ne change, et vous pouvez le réactiver à tout moment.

### Quand il s'arrête

Rien n'échoue en silence. Les bots répondent une fois en termes simples, et les routines attendent puis reprennent d'elles-mêmes une fois la cause réglée. Pendant l'attente, le serveur vérifie Casama Cloud toutes les 15 minutes.

| Ce qui s'est passé | Ce que les personnes voient | Que faire |
| --- | --- | --- |
| Utilisation incluse ou crédits épuisés | « Casama Cloud n'a plus d'utilisation disponible pour ce mois-ci. » | **Recharger** ou **Utiliser ma propre clé** |
| Limite quotidienne atteinte | « La limite Casama Cloud d'aujourd'hui est épuisée. » Le message indique quand elle se réinitialise | Attendre, ou **Utiliser ma propre clé** |
| Aucun forfait payant | « Casama Cloud nécessite un forfait sur » l'espace de travail | **Voir les forfaits** |
| Forfait terminé | « Le forfait Casama Cloud sur » l'espace de travail « a pris fin. » Vous êtes prévenu 3 jours et 1 jour avant | **Renouveler** ou **Utiliser ma propre clé** |
| Le forfait ne couvre pas tout le monde | « Le forfait sur » l'espace de travail « ne couvre pas toutes les personnes qui utilisent Casama Cloud ici. » | Admin : ajouter des places ou changer de forfait |
| Une personne a atteint sa limite | « Vous avez atteint la limite quotidienne Casama Cloud sur ce serveur. » | **Demander à un admin**, ou attendre la réinitialisation |
| Une personne n'est pas autorisée | « Votre administrateur n'a pas activé Casama Cloud pour vous. » | **Demander à un admin** |
| Serveur déconnecté ou clé révoquée | « Casama Cloud a été déconnecté de ce serveur. » | Admin : **Reconnecter** |
| Casama Cloud est inaccessible | Le serveur réessaie trois fois sans rien dire, puis affiche « Casama Cloud est inaccessible pour le moment. Nouvelle tentative en cours. » | **Utiliser ma propre clé**, ou attendre |
| Licence du serveur expirée | L'écran de licence, comme d'habitude | Renouveler la licence |

Avec le secours activé, chacun de ces cas reçoit une réponse avec votre propre clé à la place, et le signale une fois par jour. Avant d'atteindre une limite, à 80 % de l'utilisation incluse ou de la limite quotidienne, vous recevez une bannière et une notification avec **Recharger** ou **Utiliser ma propre clé**.

Ce qui est envoyé à Casama Cloud : voir [Ce qui est envoyé chez nous](/self-hosting/what-goes-home#casama-cloud-models).

## La méthode manuelle : une clé Casama Link

Utilisez une clé créée à la main pour les ordinateurs cloud, ou pour les modèles sur un serveur qui n'a pas d'app où activer le bouton. La facturation est la même que ci-dessus.

### 1. Créer une clé dans Casama Cloud

Vous devez être propriétaire ou admin de l'espace de travail cloud.

1. Dans l'app Casama Cloud, ouvrez **Réglages → Facturation**.
2. Ouvrez **Frais par serveur, serveurs Casama Link et clés**.
3. Sous **Casama Link**, choisissez **Nouvelle clé Casama Link**.
4. Saisissez un **Nom du serveur**, par exemple `home-server`, et choisissez **Créer**.
5. Copiez la clé. Elle commence par `kcc_` et ne s'affiche qu'une seule fois.

Une clé créée dans l'app peut servir à la fois pour les ordinateurs et pour les modèles. Avec l'API, vous pouvez choisir ce qu'une clé a le droit de faire avec `scopes` sur `POST /v1/orgs/{id}/link/keys` :

| Portée           | Permet au serveur de                                  | Consomme des crédits |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Créer et utiliser des ordinateurs sur Casama Cloud         | Oui            |
| `models`        | Appeler des modèles via Casama Cloud                 | Oui            |
| `remote_access` | Détenir une adresse `casama.link`                     | Non             |
| `push`          | Envoyer des notifications aux apps des stores             | Non             |

Une clé créée en associant le serveur (`casama selfhost remote on`, ou **Utiliser sur votre téléphone** dans l'app) n'a que `remote_access` et `push`.

### 2. Configurer votre serveur

Ajoutez les deux valeurs à `.env` :

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Lancez ensuite `casama selfhost up`. L'API et le worker proposent maintenant un fournisseur d'ordinateurs nommé `casama-cloud`.

::: tip Une clé par serveur
Un serveur détient une seule `CASAMA_CLOUD_KEY`. Pour utiliser à la fois les ordinateurs cloud ou les crédits et l'accès à distance, créez la clé avec l'API en lui donnant les quatre portées, mettez-la dans `.env`, puis lancez `casama selfhost remote on`, qui garde une clé capable de détenir déjà une adresse. Associer à nouveau le serveur remplace la clé par une clé qui ne peut pas consommer de crédits.
:::

### 3. Utiliser les ordinateurs cloud

Créez un ordinateur avec le fournisseur `casama-cloud` via l'API :

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

L'ordinateur tourne sur Casama Cloud, et les bots l'utilisent comme n'importe quel autre ordinateur : shell, fichiers, navigateur, mise en veille et réveil. Si le serveur n'a pas de `CASAMA_CLOUD_KEY`, la requête échoue avec `link_cloud_off`. Si la clé n'a pas la portée `computers`, Casama Cloud refuse avec `computers_unavailable`. Voir [API](/develop/api) et [Ordinateurs](/guide/computers).

### 4. Utiliser la clé pour les modèles

Avec la clé dans `.env`, le serveur la lit quand il en a besoin. Si vous avez utilisé la méthode en un seul bouton, sautez cette étape : le serveur a déjà une clé. Pour utiliser plutôt la clé comme une clé de modèle ordinaire, ajoutez une clé de modèle OpenRouter qui pointe vers Casama Cloud, avec la clé Casama Link comme clé API :

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Choisissez ensuite cette clé et un modèle dans les réglages d'un bot. Casama Cloud transmet les appels à son propre fournisseur de modèles (OpenRouter par défaut) et facture le coût que ce fournisseur indique. Un appel peut demander au plus 32 768 jetons de sortie (au-delà, c'est ramené à ce chiffre), et il lui faut assez de crédits pour son prompt et cette sortie. Un appel en streaming que vous arrêtez avant la fin est facturé pour son prompt et ce qui a déjà été produit, raisonnement compris.

### Facturation des ordinateurs et des clés

| Quoi                | Mode de facturation                                              |
| ------------------- | ------------------------------------------------------------ |
| Temps d'ordinateur cloud | À l'heure, de la création ou du réveil jusqu'à la mise en veille ou la suppression          |
| Appels aux modèles         | Le coût indiqué par le fournisseur, avec la marge de Casama Cloud     |

L'utilisation apparaît dans l'écran **Facturation** de l'espace de travail cloud avec le nom de votre serveur, et elle est déduite de ses crédits. Quand les crédits sont épuisés, les nouveaux ordinateurs, réveils, commandes et appels aux modèles sont refusés avec `out_of_credits` jusqu'à ce que des crédits soient ajoutés. Les appels aux modèles s'arrêtent aussi pour la journée quand l'espace de travail atteint sa limite quotidienne de crédits pour les modèles. Voir [Utilisation, budgets et forfaits](/guide/usage).

Les ordinateurs cloud suivent le forfait de l'espace de travail cloud, comptés avec ses propres ordinateurs hébergés : combien d'ordinateurs il peut avoir et faire tourner en même temps (`plan_limit`), ses heures d'ordinateur du mois (`computer_hours_exceeded`) et la taille de ses ordinateurs (une taille plus grande demandée est ramenée à celle du forfait). Quand l'espace de travail n'a plus de crédits ou d'heures d'ordinateur, Casama Cloud met lui-même ses ordinateurs en marche en veille, et le réveil suivant les restaure depuis cette veille.

### Révoquer une clé

1. Dans Casama Cloud, ouvrez **Réglages → Facturation**, puis **Frais par serveur, serveurs Casama Link et clés**.
2. Sous **Casama Link**, choisissez l'icône de suppression à côté du serveur.
3. Confirmez avec **Révoquer**.

Ce serveur cesse immédiatement d'utiliser les ordinateurs et crédits cloud. Si la clé détenait aussi une adresse, l'adresse est supprimée elle aussi.

### Limites

- La vue en direct et les terminaux des ordinateurs cloud ne sont pas disponibles via Casama Link. Les bots peuvent quand même utiliser l'ordinateur.
- L'app ne permet pas de choisir le fournisseur `casama-cloud` lors de la création d'un ordinateur. Utilisez l'API.
- Un ordinateur cloud appartient à l'espace de travail cloud qui l'a créé en premier. Les autres espaces de travail cloud ne peuvent pas l'utiliser.

## Voir aussi

- [Passer à Casama Cloud](/self-hosting/move-to-cloud)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home)
- [Présentation de Casama Link](/guide/casama-link)
- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
- [Fournisseurs d'ordinateurs](/self-hosting/computers#casama-link-computers)
- [Configuration](/self-hosting/configuration#casama-link)
- [Utilisation, budgets et forfaits](/guide/usage)
- [CLI](/develop/cli)
