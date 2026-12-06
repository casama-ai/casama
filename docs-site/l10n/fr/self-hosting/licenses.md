# Licences

Un serveur Casama auto-hébergé fonctionne avec une clé de licence. Il en existe trois types.

| | Personnelle | Essai | Professionnelle |
| --- | --- | --- | --- |
| **Pour qui** | Une personne, usage personnel, sur votre propre ordinateur ou serveur | Évaluer Casama pour une entreprise | Travail et entreprises |
| **Prix** | Gratuite | Gratuite | 29 $ par utilisateur actif et par mois, ou 24 $ par mois facturés annuellement. [Contactez-nous](mailto:partners@casama.ai) |
| **Comment l'obtenir** | Connectez-vous avec votre compte Casama | Demandez-la sur [casama.ai/self-hosted](https://casama.ai/self-hosted) ; la clé arrive par e-mail | Écrivez à [partners@casama.ai](mailto:partners@casama.ai) ; la clé arrive par e-mail |
| **Durée** | 30 jours, renouvelée d'elle-même en ligne | 30 jours | Selon l'accord |
| **Personnes** | Un seul membre | Fixé par la clé | Des utilisateurs actifs, jusqu'au nombre de places |

## Licence personnelle

La licence personnelle est gratuite. Elle est destinée à une seule personne et à un usage personnel, pas au travail ni à une entreprise. Elle couvre votre propre ordinateur ou votre propre serveur.

Elle inclut ce dont dispose un utilisateur Casama Cloud Pro, sans les modèles de Casama Cloud : un seul membre, autant de bots que votre machine peut en faire tourner, vos propres clés de fournisseur et points de terminaison compatibles OpenAI (locaux compris), et une adresse [Casama Link](/self-hosting/remote-access).

Le partage d'espace de travail, l'authentification unique et l'export d'audit nécessitent une licence professionnelle. Inviter une deuxième personne en demande une.

**Pour l'obtenir**, connectez-vous avec votre compte Casama quand votre serveur vous le demande. Dans l'app de bureau, c'est une étape de la mise en place. Sur un serveur, utilisez l'app Casama qui y est connectée, ou lancez `casama selfhost license personal`. Si vous n'avez pas encore de compte Casama, vous pouvez en créer un à la même étape : demander une licence personnelle fait passer votre adresse e-mail au-delà de la liste d'invitations.

## Licence professionnelle

Une entreprise a besoin d'une licence payante pour chaque utilisateur actif : 29 $ par utilisateur actif et par mois, ou 24 $ par mois facturés annuellement. Un utilisateur actif est un membre qui a utilisé le serveur ce mois-là. Écrivez à [partners@casama.ai](mailto:partners@casama.ai). Une licence annuelle peut ajouter l'authentification unique, le transfert du journal d'audit et une clé hors ligne.

### Essayer d'abord

Saisissez votre adresse e-mail sur [casama.ai/self-hosted](https://casama.ai/self-hosted) et nous vous envoyons par e-mail une clé d'essai de 30 jours. La clé se lie à votre serveur lors de son premier renouvellement.

### Places

Une licence professionnelle compte les utilisateurs actifs. Quand toutes les places sont prises, l'ajout d'un membre échoue avec `license_seats` jusqu'à ce que vous ayez plus de places ou retiriez quelqu'un.

### Clés hors ligne

Une clé hors ligne, incluse dans une licence annuelle, ne se renouvelle pas en ligne. Saisissez-la comme n'importe quelle autre clé. Demandez-en une nouvelle avant son expiration.

## Saisir une clé

Au choix :

- Ouvrez l'app Casama connectée à votre serveur et choisissez de saisir une clé professionnelle.
- Lancez `casama selfhost license` sur le serveur.
- Mettez-la dans `.env` sous `CASAMA_LICENSE_KEY`, puis lancez `casama selfhost up`.

Tant qu'un serveur n'a pas de licence, toute personne qui peut l'atteindre peut saisir la première. Ensuite, seul un propriétaire de l'instance peut la changer. Une clé définie dans l'app ou avec la CLI est stockée dans la base de données et l'emporte sur celle de `.env` si elle est plus récente.

## Renouvellement

Les clés personnelles et d'essai durent 30 jours. À partir du 20e jour, le serveur les renouvelle en arrière-plan auprès de `api.casama.ai`. Il a besoin d'un accès HTTPS sortant de temps en temps. Le renouvellement n'envoie que ce que liste [Ce qui est envoyé chez nous](/self-hosting/what-goes-home).

## Quand une licence expire

Vos données ne sont jamais bloquées. La connexion, la lecture, l'export et les sauvegardes continuent de fonctionner.

| Quand | Ce qui se passe |
| --- | --- |
| Avant l'expiration | Tout fonctionne |
| 14 jours après l'expiration (délai de grâce) | Tout fonctionne, et une bannière indique comment renouveler |
| Après le délai de grâce | Les nouvelles exécutions des bots s'arrêtent avec `license_expired`. La lecture, l'export et les sauvegardes continuent de fonctionner |

Renouvelez ou saisissez une nouvelle clé, et les bots fonctionnent de nouveau.

## Passer sur un nouvel ordinateur

Vous avez droit à une licence personnelle par compte. Pour changer de machine, installez Casama sur le nouvel ordinateur ou serveur et connectez-vous avec le même compte Casama. La licence y est transférée, et l'ancien serveur cesse de la renouveler. La clé de l'ancien serveur reste valable jusqu'à son expiration, puis le délai de grâce s'applique.

Pour emporter vos données, [sauvegardez](/self-hosting/operations#back-up-your-server) l'ancien serveur et restaurez la sauvegarde sur le nouveau.

## Vérifier votre licence

L'app affiche l'état de la licence. `casama selfhost license` l'affiche dans un terminal. Le serveur répond aussi sans connexion :

```sh
curl https://casama.example.com/v1/selfhost/status
```

Il renvoie l'état (`setup`, `active`, `grace` ou `expired`), l'édition, la date d'expiration de la clé, la fin du délai de grâce, les membres et les places, et la version du moteur.

## Conditions

La licence n'autorise pas à retirer ou contourner la vérification de licence, à partager une clé, ni à proposer le moteur à d'autres sous forme de service hébergé. Les conditions complètes accompagnent la licence, et [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) liste ce qui est open source.

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Mises à jour et retour en arrière](/self-hosting/updates)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home)
