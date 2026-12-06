# L'adresse e-mail d'un bot

Chaque bot peut avoir sa propre adresse e-mail, comme `ada@example.com`. Donnez-lui-en une, et les gens peuvent lui écrire par e-mail ; il lit le courrier et répond dans le même fil, avec des fichiers. Transférez-lui n'importe quoi : factures, réservations, newsletters. Chaque fil apparaît aussi sous forme de discussion dans l'app Casama.

C'est un service de Casama Cloud. Rien à configurer : pas de compte, pas de DNS, pas de webhook. (Les serveurs auto-hébergés gardent l'[app de messagerie e-mail avec votre propre adresse](/guide/chat-apps), où l'adresse se trouve sur votre propre nom de domaine.)

<ReelEmbed id="b8" />

## Obtenir une adresse

Ouvrez le bot, puis **Profil du bot** → **Adresse e-mail**, et choisissez un nom. Ou demandez simplement au bot de se trouver une adresse : il propose un nom, et vous approuvez l'adresse complète avant que quoi que ce soit ne soit réservé.

Quelques règles :

- Une adresse par bot. Un espace de travail en a autant que son forfait le permet.
- Les noms sont attribués au premier arrivé, sur l'ensemble de Casama Cloud.
- **Un nom ne peut pas être changé par la suite**, et un nom libéré n'est jamais réattribué. Choisissez avec soin.
- L'adresse est pour le bot : elle n'a pas d'identifiant de connexion, et vous ne pouvez pas l'utiliser comme votre propre boîte e-mail.

Juste après la réservation, le bot vous envoie un e-mail de bienvenue depuis sa nouvelle adresse. Répondez-y, ou transférez-lui quelque chose, et regardez le fil apparaître sous forme de discussion. Les fils d'e-mails reçoivent une réponse complète par exécution (avec les fichiers joints éventuels) plutôt que des mises à jour étape par étape ; si une tâche prend plus d'une minute, le bot envoie un court e-mail « je m'en occupe » pendant qu'il travaille.

## Qui obtient des réponses

Un bot ne répond qu'aux e-mails venant de vous et des personnes de sa liste **Expéditeurs autorisés**. Le courrier de toute autre personne est conservé et affiché, mais ne déclenche rien : ni exécution, ni réponse. Ajoutez des personnes sous **Profil du bot** → **Adresse e-mail** → **Expéditeurs autorisés**, ou touchez **Autoriser** sur leur e-mail dans l'Activité de l'app de messagerie.

Les expéditeurs sont vérifiés, pas crus sur parole. Un e-mail n'est attribué à son expéditeur que lorsque le domaine de l'expéditeur le confirme ; un e-mail qui prétend venir d'une adresse autorisée sans confirmation est traité comme venant d'un inconnu. Si vous transférez depuis une deuxième adresse (une adresse professionnelle, par exemple), ajoutez aussi cette adresse, sinon le bot reste muet.

Le courrier automatique – retours d'erreur, réponses d'absence, listes de diffusion – ne reçoit jamais de réponse.

## Quand l'espace de travail se repose

Un espace de travail que personne n'a utilisé depuis 30 jours se met au repos. Les e-mails venant de vous et de vos expéditeurs autorisés comptent comme une utilisation de l'espace de travail : il se réveille donc et le bot répond. Les e-mails d'inconnus ne comptent pas : tant que l'espace de travail se repose, ils sont conservés mais ne déclenchent rien. Voir [Comptes inactifs](/guide/privacy#inactive-accounts).

## Mettre en pause, déplacer et libérer

- **Mettre en pause** empêche le bot de répondre et d'envoyer ; le courrier est toujours reçu et conservé.
- **Déplacer** donne l'adresse et son courrier à un autre bot de l'espace de travail.
- **Libérer** arrête définitivement la réception. Son courrier est supprimé au bout de 30 jours, et le nom n'est jamais réattribué. Vous pouvez toujours libérer une adresse ; un espace de travail peut réserver au plus la limite d'adresses de son forfait plus 3 adresses par an.

Supprimer le bot retire son adresse de la même façon.

## Les routines sur le courrier

<ReelEmbed id="b8b" />

Une routine avec un déclencheur **Messages** peut surveiller l'adresse : classer les reçus envoyés à `ada+receipts@example.com`, ou vous envoyer un récapitulatif unique des newsletters de la semaine. La partie `+tag` n'est qu'une étiquette : n'importe qui peut utiliser n'importe quel tag. Les routines ne reçoivent que les expéditeurs confirmés, sauf si vous les laissez recevoir tout le monde.

## Écrire à de nouvelles personnes

Demandez au bot d'écrire à quelqu'un de nouveau, et il vous montre d'abord l'e-mail entier : chaque destinataire, l'objet et le texte. Vous approuvez une fois par e-mail, à tous les niveaux d'autonomie. Les réponses reviennent dans la même discussion. Un premier e-mail à quelqu'un de nouveau se termine par une ligne expliquant de quoi il s'agit.

Les e-mails à de nouvelles personnes ont des limites quotidiennes (voir [Limites](/guide/limits)), et le forfait Gratuit ne peut pas en envoyer. Une adresse dont les e-mails reviennent en erreur ou sont signalés trop souvent se met en pause d'elle-même ; le propriétaire de l'instance peut lever la pause depuis l'administration. Une personne qui répond « stop » ou « désabonner » ne reçoit plus d'e-mails de cette adresse.

## S'inscrire à des services

<ReelEmbed id="b8c" />

Un bot peut s'inscrire à des services avec sa propre adresse et lire lui-même le code de vérification : demandez-le-lui, approuvez l'inscription, et il vous prévient quand le code arrive. N'utilisez jamais l'adresse d'un bot comme adresse de récupération pour une banque, un registraire de noms de domaine ou un compte administrateur.

## Stockage et suppression du courrier

L'écran Courrier indique le taux de remplissage de la boîte, par exemple **312 Mo sur 500 Mo**. Un e-mail compte avec son original et ses pièces jointes. Trente jours après l'arrivée d'un e-mail, sa copie originale est supprimée ; le texte et les pièces jointes restent, et l'espace est libéré.

Pour faire de la place, supprimez vous-même des e-mails :

- **Un e-mail :** ouvrez-le et touchez **Supprimer**.
- **Plusieurs, ou des fils entiers :** **⋯ → Sélectionner**, choisissez-les (ou appuyez longuement sur un fil), puis **Supprimer**.
- **Anciens e-mails :** **⋯ → Supprimer les e-mails plus anciens**, puis plus de 30 jours, 6 mois ou un an.

Les e-mails supprimés disparaissent définitivement. Les fichiers que le bot a déjà mis dans une discussion y restent. Les bots ne peuvent pas supprimer d'e-mails. La suppression ne remet pas à zéro la limite d'envoi quotidienne.

Vous recevez un avis quand la boîte est pleine à 90 %. Quand elle est pleine, les nouveaux e-mails sont refusés jusqu'à ce que vous en supprimiez ou passiez à un forfait supérieur.

## Limites

| | Gratuit | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Adresses par espace de travail | 1 | 2 | 5 | 15 |
| E-mails par jour | 20 | 50 | 150 | 300 |
| E-mails à de nouvelles personnes par jour | aucun | 10 | 30 | 100 |
| Boîte e-mail par adresse | 100 Mo | 500 Mo | 1 Go | 2 Go |

Voir [Limites](/guide/limits) pour le reste. Les exécutions déclenchées par e-mail dépensent les crédits du propriétaire comme toute exécution ; l'envoi lui-même n'est pas facturé. Casama Cloud plafonne aussi le volume total d'e-mails envoyés par l'ensemble des espaces de travail en une journée ; quand il est atteint, un envoi échoue avec « Le courrier est saturé pour le moment » et fonctionne de nouveau quelques heures plus tard.
