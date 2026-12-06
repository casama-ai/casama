# Passer à Casama Cloud

Déplacez un espace de travail entier de votre propre serveur vers Casama Cloud, ou dans l'autre sens. Vos bots, conversations, mémoire, routines, fichiers et ordinateurs suivent. Rien ne change tant que vous n'avez pas confirmé un écran qui indique ce qui va changer, et l'ancien côté reste intact jusqu'à la fin du déplacement.

Si vous voulez seulement les modèles de Casama et garder votre serveur, consultez plutôt [Modèles Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Seul le propriétaire de l'espace de travail peut le déplacer.

## Déplacer vers Casama Cloud

1. Ouvrez **Réglages** et choisissez **Déplacer vers Casama Cloud**.
2. Choisissez **Déplacer vers Casama Cloud**, connectez-vous avec votre compte Casama et choisissez la destination :
   - **Un nouvel espace de travail** démarre vide sur Casama Cloud, à votre nom.
   - **Un espace de travail que vous avez déjà** reçoit les éléments déplacés à côté de ce qui s'y trouve. Rien n'est écrasé, et les noms en double reçoivent « (déplacé) ». L'espace de travail qui paie déjà les modèles Cloud est un bon choix.
3. Lisez l'écran de vérification. Il est gratuit, ne change rien et prend moins de 30 secondes.
4. Choisissez **Lancer le déplacement**.
5. Suivez la progression, ou fermez l'app. Le déplacement continue sans elle, et vous recevez une notification quand il est terminé ou qu'il a besoin de vous.

Le déplacement va de votre serveur à Casama Cloud, sans jamais passer par votre téléphone.

### L'écran de vérification

- **Prêt pour le déplacement** indique la taille et la durée approximative, ainsi que la durée de la pause de vos bots vers la fin. Si la pause est longue, l'écran le signale, et vous pouvez choisir un moment calme.
- **Ce qui est transféré** compte les bots, conversations, souvenirs, routines, fichiers, ordinateurs et personnes.
- **Ce qui nécessitera votre intervention ensuite** liste ce que vous aurez à faire de l'autre côté (voir plus bas).
- **Cet espace de travail dépasse le forfait de destination** montre ce qui dépasse, et quel forfait convient : personnes, bots, ordinateurs ou stockage. Choisissez le forfait sur Casama Cloud, puis **Vérifier à nouveau**.
- **Mettez d'abord ce serveur à jour** apparaît quand votre serveur est plus ancien que celui vers lequel vous déplacez. Mettez-le à jour (`casama selfhost update`, ou l'app de bureau), puis vérifiez à nouveau.
- **Emporter mes clés** est activé par défaut. Voir plus bas.

### Ce qui se passe pendant un déplacement

1. **Copie.** Les fichiers et les dossiers personnels des ordinateurs sont copiés pendant que tout continue de fonctionner.
2. **Pause.** Les bots, routines et canaux se mettent en pause un court moment, et le chat passe en lecture seule. Les dernières modifications sont copiées, puis tout bascule. Comptez généralement environ 2 minutes pour un serveur personnel.
3. **Import.** Casama Cloud importe le tout et l'app bascule d'elle-même sur Cloud.

Un expéditeur qui appelle les webhooks de votre ancien serveur pendant la pause reçoit une demande de réessayer plus tard.

## Ce qui est déplacé et ce qui ne l'est pas

| Est transféré | Nécessite votre intervention ensuite |
| --- | --- |
| Bots, conversations, exécutions et événements | Connexions aux apps (Google, Slack, etc.) : reconnectez-vous-y. Elles dépendent des enregistrements d'app propres à votre serveur et ne peuvent pas être déplacées |
| Mémoire (recherche par mots possible immédiatement ; **La mémoire se met à jour** jusqu'à la fin de la réindexation, quelques minutes) | Abonnements ChatGPT liés à une personne : reconnectez-vous à ChatGPT |
| Routines, fichiers, apps et leurs données, plugins, réglages | Personnes : les membres sont associés aux comptes Casama par e-mail. Les autres reçoivent une invitation par e-mail et apparaissent comme « (invité) » jusqu'à ce qu'ils acceptent |
| Le dossier personnel de chaque ordinateur | Les ordinateurs repartent de zéro, avec le dossier personnel restauré. Les paquets que vous avez installés sur le système n'y sont pas |
| Les clés de modèle et d'apps de chat, avec **Emporter mes clés** | Les approbations, l'accès complet et l'accès à l'appareil repartent des réglages par défaut du nouveau serveur. Vérifiez-les pour chaque bot |

À leur arrivée, les plugins et les apps passent les mêmes vérifications qu'une installation depuis la galerie.

### Emporter mes clés

Avec **Emporter mes clés** activé, vos clés de modèle et vos clés d'apps de chat (Telegram, Slack, etc.) passent d'un serveur à l'autre, scellées pour que seul le nouveau serveur puisse les lire. Un bot Telegram est redirigé vers son nouveau serveur quand sa clé est transférée. Si c'est désactivé, vous ajoutez de nouveau les clés de l'autre côté. L'écran de vérification indique combien de clés sont transférées.

## La pause

Pour un serveur personnel typique, la pause dure moins de 5 minutes, et l'écran de vérification vous donne d'abord la durée réelle. Pendant ce temps, les bots, routines et canaux attendent, et le chat est en lecture seule. Un expéditeur qui appelle vos webhooks pendant la pause reçoit une réponse « réessayez plus tard » et réessaie. Rien ne s'exécute deux fois : après la bascule, un seul serveur fait tourner vos routines et canaux.

## L'ancien serveur ensuite

- Il passe en **lecture seule**, avec « Cet espace de travail a été déplacé » et un bouton pour se connecter à Casama Cloud, ou **Voir l'ancienne copie**.
- Ses routines, canaux et modèles Casama Cloud sont désactivés.
- Pendant 30 jours, il **transfère les webhooks entrants** vers Casama Cloud, tant qu'il reste en marche. Donnez la nouvelle adresse de webhook à chaque expéditeur dès que possible ; la checklist les liste.
- Les autres appareils qui y sont connectés voient **Cet espace de travail a été déplacé**, avec un seul geste pour basculer.
- Au bout de 30 jours, supprimez-le. Dans l'app de bureau, il suffit d'un geste.
- Les apps trop anciennes pour connaître les déplacements affichent quand même un message simple : « Cet espace de travail a été déplacé. Mettez l'app à jour ou connectez-vous sur casama.ai ».

Un espace de travail ne se déplace qu'une fois. Relancer le même déplacement indique quand il a déjà été déplacé, au lieu de créer une copie.

## En cas de problème

Si un déplacement s'arrête, l'écran affiche **Le déplacement s'est arrêté** et « Rien n'a changé ici : cet espace de travail continue de fonctionner. » Votre ancien serveur continue de lui-même, la copie à moitié faite de l'autre côté est supprimée, et rien n'est facturé. Choisissez **Réessayer** : le déplacement reprend là où il s'est arrêté, en gardant ce qui est déjà arrivé. Si le code de déplacement a expiré, il vous en demande un nouveau.

## Déplacer vers mon propre serveur

Pour les personnes qui veulent quitter Casama Cloud, ou passer d'un de leurs serveurs à un autre.

1. Sur le serveur qui va recevoir l'espace de travail, ouvrez **Réglages** et choisissez **Importer un espace de travail ici**. L'écran affiche l'adresse du serveur et un code de déplacement. Le code ne sert qu'une fois, jusqu'à l'heure indiquée. Pas encore de serveur ? Dans les apps de bureau qui peuvent en installer un (l'app Mac de casama.ai, Windows et Linux), choisissez d'abord **Installer le serveur Casama**. Les apps Mac App Store, iOS, Android et web n'acceptent que l'adresse d'un serveur qui tourne déjà.
2. Dans l'espace de travail que vous déplacez, ouvrez **Réglages** et choisissez **Déplacer vers mon propre serveur**.
3. Saisissez l'adresse et le code de déplacement, puis choisissez **Vérifier**.
4. Lisez l'écran de vérification comme ci-dessus, puis choisissez **Lancer le déplacement**.

La même vérification, la même pause et la même bascule ont lieu, dans l'autre sens. Ensuite :

- L'espace de travail Casama Cloud passe en lecture seule pendant 30 jours, puis suit le délai de grâce habituel avant suppression. Voir [Confidentialité et sécurité](/guide/privacy).

## Abonnements

Les forfaits restent là où ils sont. Un déplacement ne déplace jamais un paiement.

- **Vers Casama Cloud :** vos bots tournent avec le forfait Cloud de l'espace de travail. Si vous avez payé une licence professionnelle pour l'ancien serveur, résiliez-la quand vous n'en avez plus besoin. Voir [Licences](/self-hosting/licenses).
- **Retour vers votre propre serveur :** votre forfait Casama Cloud continue de se renouveler. Choisissez **Gérer le forfait** sur l'écran final et résiliez-le une fois installé. Si vous voulez les modèles de Casama sur votre serveur, gardez-le et activez les modèles Casama Cloud.
- **Les forfaits achetés dans un store d'apps** ne peuvent pas être résiliés par Casama. **Gérer le forfait** ouvre la page d'abonnement du store.

## Voir aussi

- [Modèles, ordinateurs et crédits Casama Cloud](/self-hosting/casama-link-cloud)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licences](/self-hosting/licenses)
- [Mises à jour et retour en arrière](/self-hosting/updates)
- [Exploitation](/self-hosting/operations)
