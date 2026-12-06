# Ce qui est envoyé à Casama

Ce qu'un Casama auto-hébergé nous envoie. Vos conversations, fichiers et souvenirs restent sur votre serveur.

## Votre serveur

Chaque serveur auto-hébergé, y compris celui de l'app de bureau, envoie de lui-même une seule chose à Casama : une **vérification quotidienne de la licence**. Elle contient votre clé de licence (qui désigne votre compte Casama ou votre entreprise), l'identifiant d'instance de votre serveur, la version du moteur, et deux nombres : combien de membres et combien de bots compte le serveur. Jamais de noms, de conversations, de fichiers ni de souvenirs. Elle part vers `api.casama.ai` (`CASAMA_LICENSE_SERVER`) et renouvelle votre clé. Elle ne peut pas être désactivée tant que le serveur utilise une clé en ligne. Une clé professionnelle hors ligne ne fait pas cette vérification.

Si une vérification échoue parce que vous êtes hors ligne, rien ne change jusqu'à l'expiration de la clé. Si Casama révoque une licence, la vérification suivante met le serveur à l'état expiré : vos données restent lisibles et exportables, et les nouvelles exécutions des bots s'arrêtent.

Tout le reste, côté serveur, est désactivé sauf si vous l'activez :

- **Ping d'utilisation :** désactivé par défaut. Avec `TELEMETRY=on`, le serveur envoie une fois par semaine un identifiant d'instance aléatoire, la version de Casama, et le nombre de bots et d'utilisateurs actifs au cours des 7 derniers jours.
- **Analyse produit et rapports d'erreurs :** désactivés sauf si vous définissez vos propres clés. Ils vont là où vous les dirigez.
- **`DO_NOT_TRACK=1`** désactive tout ce qui est facultatif.

Un signal de santé pour les serveurs professionnels est prévu dans une version ultérieure : versions, digests des images, état des migrations et santé des services, jamais de conversations, de fichiers ni de souvenirs. Il sera activé par défaut, avec un seul réglage pour le désactiver.

## Ce que vous utilisez

Ces fonctions communiquent avec Casama ou avec d'autres uniquement en raison de ce qu'elles font :

| Fonction | Ce qui quitte votre serveur | Désactiver |
| --- | --- | --- |
| La galerie | Télécharge le catalogue public depuis `gallery.casama.ai` et le nombre d'utilisations depuis `api.casama.ai`. Vos installations ne sont pas envoyées | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Le nom du serveur, son adresse et ses points réguliers | Désactivé tant que vous ne l'activez pas |
| Notifications sur téléphone | Les apps des stores ne peuvent recevoir de notifications que via le relais push de Casama : une notification destinée à votre téléphone transite donc par Casama Cloud. Rien n'y est stocké : ni les jetons des appareils, ni le texte | Activez les notifications privées pour les envoyer sans le texte |
| [Modèles Casama Cloud](#casama-cloud-models) | Les prompts et les réponses des bots que vous basculez, en transit | Désactivé tant qu'un admin ne l'active pas |
| [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud) | Commandes des ordinateurs et appels aux modèles | Désactivé tant que vous n'ajoutez pas de clé |
| [Passer à Casama Cloud ou en revenir](#when-you-move-to-casama-cloud) | Tout l'espace de travail, une fois | Seulement quand vous lancez un déplacement |
| Modèles | Vos conversations vont au fournisseur de modèles que vous avez choisi. Un modèle local les garde sur votre machine | Votre choix de modèle |
| Apps et recherche web | Ce qu'un bot envoie aux services que vous connectez | Vos connexions |

Se connecter avec votre compte Casama pour obtenir une licence est une connexion normale à Casama Cloud, couverte par notre [politique de confidentialité](https://casama.ai/privacy).

## Modèles Casama Cloud

Désactivé tant qu'un admin du serveur ne l'active pas dans **Réglages → Modèles → Casama Cloud**. Ensuite, pour les bots et les tâches qui l'utilisent :

- **En transit :** les messages qu'un bot envoie au modèle, et sa réponse, passent par Casama Cloud jusqu'au fournisseur de modèles. Casama ne les stocke pas.
- **Enregistré :** le nom du serveur, le modèle, le nombre de jetons et le coût. Ils apparaissent sur la facture Cloud de l'espace de travail qui paie et dans l'écran Utilisation de votre serveur. Les appels faits pour une personne portent un identifiant opaque, pour qu'une limite quotidienne par personne puisse fonctionner.
- **Également envoyé :** une vérification quotidienne du forfait, de l'utilisation restante et des places, ainsi que le nombre de membres du serveur issu de la vérification de la licence.
- **Reste chez vous :** bots, conversations, souvenirs, fichiers et ordinateurs. Les tâches qui conservent vos propres clés, comme la voix en direct, les appels téléphoniques et la vidéo, ne passent jamais par Casama.

Les membres d'un serveur professionnel ou d'essai en sont informés une fois, la première fois qu'un de leurs bots répond via Casama Cloud. Le désactiver arrête tout cela d'un coup. Voir [Modèles Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Quand vous passez à Casama Cloud

Seulement quand vous lancez un déplacement, le serveur envoie l'espace de travail à Casama Cloud, de serveur à serveur, une seule fois : bots, conversations et exécutions, souvenirs, routines, fichiers, apps et leurs données, plugins, réglages et le dossier personnel de chaque ordinateur. Les clés des modèles et des apps de messagerie ne partent que si **Emporter mes clés** est coché, scellées pour que seul Casama Cloud puisse les lire. Casama Cloud stocke ensuite l'espace de travail comme n'importe quel autre et le facture comme tel. Revenir sur votre propre serveur l'envoie dans l'autre sens. Voir [Passer à Casama Cloud](/self-hosting/move-to-cloud).

## Les apps officielles

Les apps Casama connectées à votre serveur n'envoient que des rapports de plantage et un ping anonyme par jour indiquant que « l'app a été utilisée aujourd'hui ». Aucun écran, aucun événement, aucun identifiant de compte. Désactiver **Réglages → Confidentialité → Partager les données d'utilisation** les arrête. Voir [Confidentialité et sécurité](/guide/privacy).

## Voir aussi

- [Licences](/self-hosting/licenses)
- [Passer à Casama Cloud](/self-hosting/move-to-cloud)
- [Configuration](/self-hosting/configuration#telemetry-and-observability)
- [Confidentialité et sécurité](/guide/privacy)
