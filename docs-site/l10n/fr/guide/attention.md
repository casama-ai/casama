# Notifications et attention

Les bots vous préviennent quand ils ont besoin d'une décision, quand un travail est terminé et quand ils remarquent quelque chose. Casama décide avec quelle insistance vous prévenir : une notification push tout de suite, une notification push plus tard, ou une note discrète dans votre boîte de réception qui attend votre prochain résumé. Cette page vous permet de régler les heures silencieuses, de choisir quels bots peuvent vous interrompre, et de comprendre pourquoi un message a fait vibrer votre téléphone ou non.

## Où vont les notifications

Chaque notification arrive à l'un de ces trois endroits, en haut de **Discussions** :

| Où | Ce qu'on y trouve |
| --- | --- |
| La discussion d'un bot | Ce qu'un bot vous dit : les résumés, les résultats de routines, les suggestions et ses réponses arrivent dans votre discussion **Général** avec lui (ou dans le sujet concerné). Ouvrir la discussion les marque comme lus. |
| **Vous attend** | Les approbations, les demandes de prise de contrôle et de secrets, les suggestions et les idées de compétences, pour tous vos bots. Cette section n'apparaît que lorsque quelque chose est en attente. Voir [Autonomie et approbations](/guide/autonomy). |
| **Mises à jour** | Les avis de l'espace de travail qui n'appartiennent à aucune discussion (quelqu'un a rejoint l'espace, appels manqués, parrainages, alertes du serveur) et les pages publiées par vos bots. Tout ce que créent les bots se trouve aussi dans la [Bibliothèque](/guide/library). |

Dans **Mises à jour**, touchez **Tout marquer comme lu** pour remettre à zéro son nombre de non-lus. Les approbations, les demandes de prise de contrôle et les demandes de secrets sont automatiquement marquées comme lues dès que quelqu'un y répond, et ouvrir la discussion d'un bot marque ses résultats comme lus.

Si vous appartenez à plusieurs espaces de travail, le sélecteur d'espace de travail affiche un point quand un autre espace de travail a des approbations en attente ou des notifications non lues.

## Activer les notifications push

La première fois que l'app a quelque chose d'utile à vous dire, elle affiche **Activer les notifications**.

1. Touchez **Activer**.
2. Autorisez les notifications dans la fenêtre de votre système.

Touchez **Pas maintenant** pour passer ; l'app vous le reproposera plus tard.

Les notifications push fonctionnent dans les apps iOS, Android et macOS, et dans l'app web quand la version du serveur inclut le push web. Les apps Windows et Linux affichent des notifications système tant que Casama est en cours d'exécution, dans sa fenêtre ou dans la zone de notification. Elles n'ont pas de service push : rien n'arrive quand l'app est fermée.

Les notifications vont au compte connecté sur le téléphone. Quand vous vous déconnectez, ce téléphone cesse de recevoir les notifications de l'ancien compte ; quand quelqu'un se connecte, il commence aussitôt à recevoir les siennes, sans redémarrer l'app.

Tant que l'app est ouverte devant vous, rien ne vibre. Une bannière en haut de l'app montre à la place ce qui est arrivé, avec **Examiner** pour ce qui a besoin de vous et **Ouvrir** pour une réponse.

## Quand un bot répond

Posez une question à un bot, quittez la discussion ou verrouillez votre téléphone, et vous recevez une notification quand la réponse est prête. Elle montre le début de la réponse, et la toucher ouvre la discussion. Si le bot n'a pas pu terminer, la notification indique **Impossible de terminer** et pourquoi.

- Seulement pour ce que vous avez demandé dans une discussion (ou en mentionnant un bot), et seulement si le bot a mis au moins 10 secondes. Une réponse rapide arrive pendant que vous regardez encore.
- Jamais pour la discussion que vous avez ouverte, sur aucun de vos appareils. Si la discussion est ouverte sur votre Mac, votre téléphone reste silencieux aussi.
- Une notification par discussion : une réponse plus récente remplace l'ancienne, et ouvrir la discussion l'efface.
- Les réponses ne comptent pas dans la limite quotidienne d'un bot, puisque vous les avez demandées. Les heures silencieuses les retiennent quand même, et une réponse que vous avez déjà lue entre-temps n'envoie aucune notification push.
- Dans une discussion partagée, seule la personne qui a posé la question reçoit la notification.
- Les réponses dans des apps de messagerie comme Telegram ou Slack viennent de ces apps, pas de Casama.

Pour que le texte des réponses n'apparaisse pas sur votre écran verrouillé, activez **Masquer le texte des réponses** (voir ci-dessous). La notification indique alors seulement quel bot a répondu.

## Choisir ce qui déclenche une notification push

Ouvrez **Réglages** et, sous **App**, touchez **Notifications**. Chaque type a son interrupteur. Un type désactivé arrive quand même dans l'app ; il ne fait simplement pas vibrer.

| Type | Ce qu'il couvre |
| --- | --- |
| **Réponses** | Réponse prête et impossible de terminer |
| **Vous attend** | Les approbations, mots de passe et prises de contrôle qu'attendent vos bots, et les appels manqués. Si cette option est désactivée, les bots attendent que vous ouvriez l'app. |
| **Routines et résumés** | Les résultats des routines, votre résumé du matin et les messages qu'un bot vous envoie |
| **Suggestions et points réguliers** | Ce que vos bots proposent de faire |
| **Compte** | Crédits presque épuisés, projets, Casama Link et votre serveur |

Sur Android, chaque type est aussi un canal de notification distinct : vous pouvez donc changer son son ou son importance dans les paramètres du système.

## Approuver depuis la notification

Les notifications d'approbation ont des boutons **Approuver** et **Refuser** sur iPhone, Mac et Android. Vous devez d'abord déverrouiller l'appareil. L'app s'ouvre sur l'approbation et affiche la réponse. Les approbations à haut risque n'ont que **Examiner**, qui les ouvre pour que vous puissiez tout lire d'abord.

Sur une montre, les boutons sont **Autoriser** et **Refuser** et fonctionnent sans le téléphone : voir [Casama sur Apple Watch](./apple-watch) et [Casama sur Wear OS](./wear-os).

::: tip Auto-hébergement
Le push nécessite un projet Firebase : le serveur a besoin de son compte de service, et les apps doivent être compilées avec le même projet. Sans cela, la boîte de réception dans l'app fonctionne quand même. Voir [Configuration](/self-hosting/configuration).
:::

## Régler les heures silencieuses

Les heures silencieuses retiennent les notifications push pendant la nuit (ou quand vous le choisissez). L'app continue de se remplir ; les notifications push arrivent à la fin de la plage. Elles sont **activées par défaut, de 22:00 à 07:00** dans votre fuseau horaire, qui suit celui de votre téléphone. Les bots n'effectuent pas non plus leurs points réguliers planifiés pendant ces heures ; votre résumé du matin couvre la nuit.

Pour les modifier :

1. Ouvrez **Réglages** et, sous **App**, touchez **Heures silencieuses**.
2. Activez ou désactivez les heures silencieuses.
3. Réglez **De** et **À**. La plage peut passer minuit, par exemple de 22:00 à 07:00.
4. Touchez **Enregistrer**.

À la fin des heures silencieuses, Casama envoie les notifications push en attente, sauf celles que vous avez déjà lues dans l'app.

### Choisir pour chaque bot

1. Ouvrez la discussion du bot, touchez son nom, puis touchez **Notifications de ce bot**. Vous pouvez aussi demander au bot de se faire discret ; se rendre plus discret prend effet immédiatement, mais revenir à vos heures habituelles vous est d'abord demandé.
2. Choisissez une option :

| Option | Ce qu'elle fait |
| --- | --- |
| **Suivre mes heures silencieuses** (par défaut) | Utilise vos heures silencieuses définies dans Réglages |
| **Toujours me prévenir** | Ce bot envoie des notifications push même pendant vos heures silencieuses |
| **Ses propres heures silencieuses** | Ce bot utilise sa propre plage au lieu de la vôtre |

Ces réglages ne concernent que vous. Les autres personnes de l'espace de travail règlent les leurs.

## Ce qui vous interrompt, et quand

Les notifications se répartissent en trois groupes.

**Les urgentes sont envoyées tout de suite**, même pendant les heures silencieuses :

- Les approbations venant d'une discussion ou d'un appel vocal, parce que quelqu'un attend dans la conversation.
- Les appels manqués d'un bot.
- Les messages proactifs qu'un bot a marqués comme urgents, comme une suggestion urgente.

**Les mises à jour directes suivent les heures silencieuses** : les approbations venant de routines et d'autres travaux en arrière-plan, les messages qu'un bot vous envoie, les demandes de prise de contrôle et de secrets, etc. Elles sont envoyées tout de suite, ou à la fin de vos heures silencieuses.

**Les messages proactifs suivent les règles d'attention.** Ce sont des messages que vous n'avez pas demandés sur le moment : résultats de routines, suggestions issues des points réguliers, etc. La notification push d'une suggestion vient du bot, avec ses propres mots (« Je vous réserve une course pour le spectacle de 19 h ? »), et certaines attendent le moment où elles comptent, par exemple une heure avant un événement. Chacune a un niveau d'urgence :

| Urgence | Ce qui se passe |
| --- | --- |
| Urgente | Envoyée tout de suite, même pendant les heures silencieuses |
| Normale | Envoyée, sauf si vous êtes occupé (voir ci-dessous). Pendant les heures silencieuses, la notification push attend la fin de la plage. |
| Faible | Jamais envoyée en push. Elle attend dans votre boîte de réception votre prochain résumé. |

## Règles d'attention : quand vous êtes occupé

Un message proactif d'urgence normale n'est pas envoyé en push tant que l'une de ces conditions est remplie. Il va dans votre boîte de réception et attend votre prochain résumé.

| Vous êtes occupé quand | Comment Casama le sait |
| --- | --- |
| Un mode Concentration est activé | Le dernier événement Concentration de vos appareils au cours des 12 dernières heures est « activé » |
| Vous conduisez | Le dernier événement de conduite au cours des 3 dernières heures est « activé » |
| Vous êtes en réunion | Un événement horodaté de l'agenda que vous partagez depuis vos appareils a lieu en ce moment |
| Le bot en a assez dit aujourd'hui | Ce bot a déjà envoyé 5 notifications push non urgentes aujourd'hui, dans votre fuseau horaire (le résumé du matin ne compte pas) |

Les données de Concentration, de conduite et d'agenda viennent de ce que vous partagez sous **Réglages → Avancé → Connexions de l'appareil**. Voir [Vos appareils](/guide/devices). La limite quotidienne compte par bot : un bot bavard n'épuise donc pas celle d'un autre.

### Votre résumé contient ce qui a attendu

Votre résumé du matin vient des **Points réguliers** d'un bot (dans son **Profil du bot**). Quand un résumé s'exécute, il inclut les messages en attente des 36 dernières heures, chacun avec la raison de son attente : rien n'est perdu. Voir [Routines](/guide/routines).

## Pourquoi est-ce affiché ?

Les messages proactifs de la boîte de réception ont un bouton d'information. Touchez-le pour ouvrir **Pourquoi est-ce affiché ?**, qui montre :

- La règle qui l'a envoyé : une routine et son déclencheur en toutes lettres (par exemple « quand vous arrivez à Maison »), votre résumé du matin, ou une suggestion issue d'un point régulier.
- **Utilisé :** les types de données d'appareil que le bot a consultés, le cas échéant.
- **Urgence :** faible, normale ou urgente.
- Pourquoi il a attendu, le cas échéant. Par exemple : « Il a attendu pendant votre réunion et est arrivé avec votre résumé. »

Pour moins entendre parler d'un bot, touchez **Moins de ce genre**. Le bot enregistre une préférence épinglée pour n'envoyer ces messages que lorsqu'ils comptent vraiment, ou pour les intégrer à votre résumé. Vous seul pouvez le faire pour vos propres notifications.

## L'e-mail mensuel de Casama

Sur Casama Cloud, vous pouvez recevoir au plus un e-mail par mois sur les nouveautés et la suite de Casama. Il est désactivé, sauf si vous l'activez.

1. Ouvrez **Réglages** et, sous **App**, trouvez **E-mail mensuel de Casama**.
2. Activez-le ou désactivez-le.

Vous pouvez aussi cocher la case en créant un compte, ou répondre à la petite carte au-dessus de vos discussions. Chaque e-mail contient un lien de désinscription, et vous désinscrire ainsi désactive aussi l'option dans l'app. Supprimer votre compte vous retire de la liste. Les serveurs auto-hébergés n'affichent pas cette option.

## Limites

- Les heures silencieuses suivent le fuseau horaire que signalent vos appareils. L'app l'enregistre après votre connexion et chaque fois que vous y revenez : après un voyage, ouvrez donc l'app une fois pour transférer vos heures silencieuses, votre résumé et les routines de votre ancien fuseau vers le nouveau.
- Les messages qui attendent un résumé ne sont livrés que par un résumé. Si aucun bot n'a les **Points réguliers** activés, ils restent dans votre boîte de réception sans notification push.
- La Concentration et la conduite nécessitent un appareil qui les signale. Voir [Vos appareils](/guide/devices) pour savoir quelles plateformes le font.
- Sur Windows et Linux, les notifications ne s'affichent que lorsque Casama est en cours d'exécution (dans sa fenêtre ou dans la zone de notification). Elles n'ont pas de boutons Approuver ou Refuser.
- La pastille de l'icône de l'app (iPhone et Mac) compte ce qui vous attend : approbations, prises de contrôle et notifications non lues.

## Voir aussi

- [Autonomie, approbations et règles d'action](/guide/autonomy)
- [Routines](/guide/routines)
- [Vos appareils](/guide/devices)
- [Voix](/guide/voice)
