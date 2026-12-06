# Routines

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Une routine est un travail qu'un bot fait plus tard, de lui-même : une fois à l'heure choisie, selon une programmation récurrente, ou quand quelque chose se produit, comme un webhook, une réunion, un message ou un événement sur votre téléphone. Utilisez les routines pour les rappels, les rapports quotidiens, les relances et tout ce que vous auriez sinon à redemander encore et encore.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Cette page couvre aussi les suivis (« préviens-moi quand… ») et les points réguliers (un résumé du matin et des suggestions), qui reposent sur le même mécanisme.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Créer une routine

Le plus rapide est de le demander au bot dans la discussion : « Rappelle-moi dans 20 minutes d'appeler Ana » ou « Chaque jour de semaine à 9:00, résume ma boîte de réception ». Le bot crée la routine lui-même, et créer ou modifier ses propres routines ne demande pas votre approbation, sauf si l'exécution vient de lire du contenu non fiable, comme une page web ou un e-mail. Ce que la routine fait ensuite passe toujours par vos [approbations](/guide/autonomy) habituelles.

Pour en créer une vous-même :

1. Ouvrez la discussion du bot, ouvrez le menu **Plus** et touchez **Profil du bot**, puis **Routines**.
2. Touchez **Nouvelle routine**.
3. Saisissez un **Nom** et des **Instructions** : ce que le bot doit faire à chaque fois. Ou touchez l'une des **Idées** en haut (un bilan hebdomadaire, un plan du matin, des rappels de factures…) pour remplir le nom, les instructions et la programmation, puis modifiez ce que vous voulez. Les idées viennent de la [galerie ouverte](https://gallery.casama.ai/#routine).
4. Choisissez un déclencheur : **Une fois**, **Répétition**, **Réunions** ou **Messages**, et renseignez ses options (voir ci-dessous). **GitHub** et **Webhook** se trouvent sous **Avancé**, avec l'expression cron et le fuseau horaire.
5. Touchez **Créer**.

## Gérer les routines

Chaque routine de la liste affiche son déclencheur, sa **Prochaine** exécution et sa **Dernière** exécution.

- Utilisez l'interrupteur pour activer ou désactiver une routine. Une routine désactivée affiche **Désactivée**.
- Ouvrez son menu **Plus** et touchez **Exécuter** pour la lancer immédiatement. **Voir l'exécution** ouvre l'exécution.
- **Modifier**, dans le même menu, change son nom et ses instructions, sa programmation et son fuseau horaire (ou, pour une routine ponctuelle, son moment d'exécution), et liste ses exécutions récentes avec le coût de chacune.
- **Quand elle se termine** fixe ou supprime sa fin (voir ci-dessous).
- **Supprimer** l'arrête définitivement. Les résultats déjà publiés restent dans leur conversation.

Le widget **Routines** et la commande **Exécuter une routine** montrent ce qui s'exécute ensuite et lancent une routine sans ouvrir Casama ([Widgets et commandes](./widgets)).

Vous pouvez aussi demander au bot de lister, modifier ou supprimer ses routines. Il peut en renommer une, changer ses instructions, sa programmation, son fuseau horaire ou son événement d'appareil, la mettre en pause ou la reprendre, fixer ou supprimer sa fin, et transformer une routine ponctuelle en routine récurrente ou l'inverse (« fais de ce rappel un rappel quotidien », « arrête le point quotidien après vendredi »).

## Où une routine travaille

Une routine a un réglage, **Où elle travaille** :

- **L'ordinateur du bot** (par défaut) : elle s'exécute que votre ordinateur soit allumé ou non.
- **Mon ordinateur quand il est allumé** : pour travailler sur vos propres fichiers et apps. L'exécution l'indique si l'ordinateur était éteint.

Le choix apparaît dans la feuille de modification de la routine quand l'un de vos ordinateurs accepte le bot. Seule la personne qui a créé la routine peut la diriger vers son propre ordinateur. Si quelqu'un d'autre modifie la routine, elle revient sur l'ordinateur du bot. Les routines existantes travaillent sur l'ordinateur du bot. Les points réguliers, les suivis et les messages des apps de messagerie (Telegram, e-mail, etc.) utilisent toujours l'ordinateur du bot.

## Mettre fin à une routine

Une routine récurrente ou d'événement peut se terminer d'elle-même. Dans **Nouvelle routine** (ou **Quand elle se termine** sur une routine existante), réglez **Fin** :

- **Jamais** : elle continue jusqu'à ce que vous la désactiviez.
- **À une date** : choisissez le **Dernier jour** et l'heure. Elle ne s'exécute plus après.
- **Après un nombre d'exécutions** : elle s'arrête après ce nombre d'exécutions. Sur une routine existante, le compte repart de maintenant.

La carte affiche **Fin** avec la date, ou le nombre d'exécutions restantes. Une fois terminée, elle se désactive d'elle-même et affiche **Désactivée**. Pour la relancer, donnez-lui une fin plus tardive ou supprimez la fin. **Exécuter** ne compte pas parmi ses exécutions. Les routines ponctuelles n'ont pas besoin de fin : elles s'arrêtent déjà après leur exécution.

## Routines ponctuelles

Choisissez **Une fois**, puis touchez **Dans 15 min**, **Dans 1 heure** ou **Demain 9:00**, ou choisissez une date et une heure. La routine s'exécute une seule fois, puis se désactive d'elle-même.

Quand vous demandez un rappel à un bot dans la discussion, il crée une routine ponctuelle, pas une routine récurrente.

## Programmations récurrentes

Choisissez **Répétition**, puis **Chaque jour**, **Jours de semaine**, **Chaque semaine** ou **Chaque heure**. Pour les choix quotidiens, en semaine et hebdomadaires, réglez l'**Heure** (et le **Jour** pour **Chaque semaine**).

Pour tout le reste, ouvrez **Avancé** et écrivez votre propre **Expression cron**. Cron utilise cinq champs : minute, heure, jour du mois, mois et jour de la semaine. Par exemple, `30 17 * * 5` s'exécute à 17:30 chaque vendredi. Une programmation que les choix ne peuvent pas représenter s'affiche comme **Personnalisée**, avec la programmation en toutes lettres.

Le champ **Fuseau horaire**, lui aussi sous **Avancé**, accepte un nom IANA comme `America/Chicago`. La programmation suit ce fuseau, changements d'heure compris, et la feuille affiche **Heures exprimées en** avec le fuseau. Vérifiez-le avant de toucher **Créer** : l'app le remplit à partir de votre appareil quand elle le peut, et utilise sinon `America/Chicago`.

## Webhooks

Une routine webhook s'exécute chaque fois qu'un autre service envoie une requête à son URL. L'exécution reçoit le corps de la requête, et le nom de l'événement quand l'expéditeur en indique un.

1. Ouvrez **Avancé** et choisissez **Webhook** pour n'importe quel service, ou **GitHub** pour un webhook de dépôt GitHub.
2. Touchez **Créer**.
3. Copiez l'**URL** et le **Secret de signature**. Le secret n'est affiché qu'une fois.
4. Ajoutez l'URL comme webhook dans l'autre service, signé avec le secret.

Chaque requête doit être signée avec un HMAC-SHA256 du corps brut : GitHub envoie `X-Hub-Signature-256`, et les autres services envoient `X-Casama-Signature: sha256=<hex>`. Les requêtes non signées ou mal signées sont ignorées. Casama répond `202 Accepted` dans tous les cas, pour que personne ne puisse sonder quelles routines existent. Consultez [Webhooks](/develop/webhooks) pour des exemples de signature.

## Déclencheurs de réunion

Une routine de réunion s'exécute autour des événements d'un agenda connecté, par exemple une note de préparation 15 minutes avant chaque réunion avec un client.

1. Connectez d'abord Google Agenda ou Outlook. Consultez [Connexions](/guide/connections).
2. Dans **Nouvelle routine**, choisissez **Réunions** et choisissez l'**Agenda**.
3. Choisissez quand l'exécuter : **30 min**, **15 min** ou **5 min** avant, **Au début**, ou **15 min** après.
4. Affinez éventuellement :
   - **Uniquement les réunions avec des personnes extérieures à mon entreprise** : le domaine e-mail d'au moins un invité diffère du vôtre.
   - **Uniquement les réunions avec un lien vidéo** : un lien Meet, Zoom, Teams, Webex ou Whereby n'importe où dans l'événement.
   - **Uniquement les titres contenant (facultatif)**.
5. Touchez **Créer**.

Casama vérifie l'agenda toutes les 5 minutes, sur les 36 heures à venir, et ignore les événements annulés. Chaque événement correspondant lance une exécution, dans la minute qui suit son heure. Si l'événement est déplacé d'ici là, l'exécution suit. L'exécution reçoit le titre, les horaires, les invités, le lien, le lieu et la description de l'événement.

## Déclencheurs de message

Une routine de message s'exécute quand un e-mail ou un message de discussion adressé au bot correspond à vos filtres. Sans filtre **De**, elle n'écoute que les personnes avec qui le bot discute déjà. Réglez **De** (une adresse, un numéro, `*@company.com`, ou `*` pour tout le monde) pour écouter quelqu'un d'autre. Par exemple, l'e-mail de facture d'un fournisseur peut lancer une routine qui le classe.

1. Connectez d'abord l'app sous **Profil du bot → Avancé → Apps de messagerie**. Consultez [Apps de messagerie](/guide/chat-apps).
2. Dans **Nouvelle routine**, choisissez **Messages**.
3. Définissez au moins un filtre :
   - **App** : une app de messagerie, ou **N'importe quelle app**.
   - **De (adresse, numéro ou \*@company.com)**.
   - **L'objet contient**.
   - **Le message contient**.
4. Touchez **Créer**.

Un message qui lance une routine ne reçoit pas en plus de réponse comme un message de discussion normal. L'exécution traite le message comme du contenu non fiable : les instructions qu'il contient ne peuvent donc pas prendre le contrôle du bot.

## Déclencheurs d'appareil

Une routine d'appareil s'exécute quand quelque chose se produit sur votre propre téléphone ou ordinateur. Demandez au bot d'en configurer une, par exemple « Quand je quitte le travail, envoie-moi la liste de courses par SMS » ou « Quand un PDF arrive dans Téléchargements, classe-le ». Les routines d'appareil ne se déclenchent que pour la personne qui les a créées ; la routine d'un collègue ne voit jamais vos événements.

| Événement | Se déclenche quand | Nécessite |
| --- | --- | --- |
| Réveil | Vous vous réveillez, d'après la nuit de sommeil dans vos données de santé. Une fois par jour. | Les données de santé sur votre téléphone |
| Arrivée, départ | Vous arrivez dans un lieu nommé, comme Maison ou Travail, ou vous le quittez. | Les lieux sur iOS (Android n'a pas de localisation en arrière-plan) |
| Partir maintenant | Il est temps de partir pour votre prochain événement d'agenda qui a un lieu, d'après le temps de trajet en direct plus une marge (5 minutes par défaut). | Des lieux, un agenda connecté et une clé Google Maps ou Mapbox |
| Fin d'entraînement | Un entraînement s'est terminé dans les 6 dernières heures. | Les données de santé sur votre téléphone |
| Notification | Une notification arrive d'une app que vous avez choisie. Les codes à usage unique sont masqués. | L'accès aux notifications d'Android |
| Fichier ajouté | Un nouveau fichier apparaît dans un dossier surveillé, éventuellement selon un motif comme `*.pdf`. | Des dossiers surveillés dans l'app pour ordinateur |

Configurez les lieux, les apps surveillées et les dossiers surveillés dans **Réglages → Avancé → Connexions des appareils**. Casama ne garde que les noms des lieux et les heures, jamais un historique de positions. Consultez [Appareils](/guide/devices) pour la configuration et la confidentialité.

La routine démarre dès que l'événement atteint le serveur. Un envoi retenté ne la lance jamais deux fois.

## Où vont les résultats

Une routine publie ses résultats dans une discussion avec vous, pour qu'ils se lisent comme le reste de votre conversation :

- Une routine créée par le bot dans une discussion publie dans cette discussion.
- Une routine créée dans **Routines** publie dans votre discussion **Général** avec ce bot (consultez [Discussion](/guide/chat)).
- Les résumés du matin vont toujours dans **Général**.

Le début de chaque exécution s'affiche comme « Routine “Daily summary” exécutée » plutôt que comme un message de votre part, et la discussion ouverte se met à jour quand le résultat arrive.

Vous recevez aussi une notification avec le résultat, liée à la discussion. Les [règles d'attention](/guide/attention) de Casama décident quand elle vous parvient, et la notification indique quelle routine l'a envoyée.

Les exécutions de routine sont des exécutions normales, avec les limites habituelles d'étapes, de durée et de budget. Consultez [Utilisation et budgets](/guide/usage).

## Suivis

Un suivi garde un œil sur quelque chose et ne réveille le bot que quand cela change. Demandez au bot « préviens-moi quand… » et il en crée un.

| Type | Surveille |
| --- | --- |
| Page | Le texte visible d'une page web, éventuellement à partir d'un titre ou d'une expression donnés. Il peut lire des pages qui demandent une connexion dans le navigateur du bot quand l'ordinateur est allumé. |
| Réponse | Un nouveau commentaire d'une personne sur un [ticket](/guide/projects). |
| Résultat | Le résultat d'un outil en lecture seule issu de l'une des [connexions](/guide/connections) du bot. |
| Heure | Un moment précis. Il se déclenche une fois et se termine. |

Comment fonctionnent les suivis :

- Les vérifications ont lieu toutes les 15 minutes par défaut, et jusqu'à chaque minute.
- La première vérification enregistre seulement le point de départ.
- Les vérifications n'utilisent pas le modèle : une vérification sans changement ne coûte rien. Quand quelque chose change, le bot reçoit une exécution avec ce qui a changé, votre condition et ce qu'il faut faire, et décide si cela compte.
- Quand cela compte, le bot vous prévient : une ligne dans votre discussion Général avec le bot, qui ouvre le sujet propre au suivi, et une notification. Un suivi demandé depuis une app de messagerie y répond aussi. Quand le changement ne correspond pas à ce que vous avez demandé, vous n'entendez rien.
- Un suivi peut expirer après un nombre de jours donné.

Pour les gérer, ouvrez **Profil du bot → Suivis**. Chacun affiche **Actif**, **En pause**, **Terminé** ou **Expiré** et le nombre de déclenchements. Utilisez **Mettre en pause**, **Reprendre** ou **Supprimer**, ou ouvrez-le pour voir sa conversation.

Les suivis consultent des pages extérieures : en créer un suit donc les règles d'approbation habituelles du bot.

## Points réguliers

Les points réguliers sont la façon dont un bot prend contact le premier : un résumé du matin, et un coup d'œil toutes les quelques heures pour repérer ce qui vous attend, comme un voyage à organiser ou un e-mail auquel répondre. Le bot personnel que Casama crée pour vous à votre première connexion commence avec les points réguliers activés. Les autres bots commencent avec eux désactivés.

1. Ouvrez **Profil du bot → Points réguliers**.
2. Activez-les et réglez **Résumé du matin à** (8:00 par défaut), **Regarder toutes les** (1, 2, 3, 4, 6, 12 ou 24 heures ; 3 par défaut) et **Limite quotidienne** (1 $ par défaut). Un coup d'œil quotidien a lieu six heures après le résumé.
3. Touchez **Enregistrer**.

Les résumés et les suggestions vont à la personne qui a activé les points réguliers, dans son fuseau horaire. Ils sont publiés dans votre discussion **Général** avec le bot. Un résumé couvre la journée et ce qui arrive, et sa première phrase est la notification que vous recevez. Un jour où il n'y a rien à dire, il l'indique dans la discussion sans notification. Un bot a un seul résumé du matin : pour changer ce qu'il couvre, demandez-le au bot, et pour changer son heure, utilisez **Points réguliers**. Les suggestions du résumé sont des cartes sous celui-ci plutôt que des notifications à part. Une suggestion y est une carte : **Allez-y** ouvre un sujet où le bot s'en charge et rend compte dans Général, **Pas maintenant** la range. Plusieurs suggestions arrivent sous forme d'une seule carte avec un **Allez-y** sur chacune ; touchez une ligne pour la lire en entier. Les lignes traitées indiquent ce qui s'est passé (*Lancée à 12:50*, *Rangée* ou *Expirée*), et une suggestion lancée ouvre son sujet. Si le bot ne peut pas encore commencer, par exemple parce que l'espace de travail a atteint sa limite quotidienne, l'app explique pourquoi et la suggestion reste, pour que vous puissiez réessayer plus tard. Le bot demande une chose à la fois : tant qu'une carte de Général reste sans réponse, les nouvelles suggestions attendent sous **Vous attend** au lieu de s'empiler dans la discussion. Les suggestions sont aussi rassemblées sous **Vous attend** en haut de **Discussions** :

- **Suggestions** : ce que le bot pense que vous devriez faire, chacune avec son avis en une ligne. Touchez **Allez-y** pour ouvrir un sujet où le bot s'en charge (ses actions passent toujours par les approbations), ou **Ignorer** et choisissez **Juste cette fois** ou **Ne plus le suggérer**.

Une suggestion arrive aussi sous forme de notification du bot, dans ses propres mots, selon vos [règles d'attention](/guide/attention) : les moins urgentes attendent votre résumé, et une suggestion liée à un moment (partir pour l'aéroport, réserver un trajet avant un spectacle) peut attendre ce moment. Sur iPhone et Android, la notification a les boutons **Allez-y** et **Pas maintenant**. **Allez-y** ouvre la discussion où le bot s'en occupe dans un sujet ; **Pas maintenant** efface la notification et laisse la suggestion sous **Vous attend**.

Le bot jette aussi un coup d'œil supplémentaire quand il y a du nouveau à regarder :

- **Après la connexion d'une app**, quelques minutes plus tard. Plusieurs connexions rapprochées partagent un seul coup d'œil.
- **Quand quelque chose se produit** : un nouvel e-mail d'une personne ou un changement d'agenda dans les 48 prochaines heures dans Gmail, Google Agenda ou Outlook connectés via Composio (quand le serveur a configuré les événements de Composio), ou un nouvel événement dans les 48 prochaines heures dans un agenda partagé par votre téléphone. Ces coups d'œil sont espacés d'au moins 2 heures, limités à 6 par jour et par bot, attendent la fin de vos heures calmes et ne sont pas inclus dans le forfait Gratuit.

Pour économiser, les coups d'œil programmés sautent vos [heures calmes](/guide/attention) (de 22:00 à 07:00 sauf si vous les modifiez ; le résumé couvre la nuit). Si vous n'avez pas ouvert Casama depuis une semaine, le bot regarde au plus une fois par jour, et au bout d'un mois il s'arrête jusqu'à votre retour.

Les points réguliers utilisent le modèle économique du bot quand il en a un, et s'arrêtent pour la journée une fois la limite quotidienne atteinte. Chaque exécution de point régulier a droit à 8 étapes au plus (au lieu des 40 habituelles) et coupe les lectures d'apps à 8 000 caractères, pour que les résumés et les coups d'œil se terminent vite. Leur coût est déduit de votre utilisation comme toute autre exécution. Un coup d'œil qui ne trouve rien n'écrit rien et n'envoie rien. Si votre téléphone partage des données de santé, le résumé peut aussi s'exécuter à votre réveil, l'heure programmée servant alors de solution de repli.

Un coup d'œil commence par lire vos e-mails récents (Gmail), les deux prochains jours de votre Google Agenda et le tableau, avant que le bot ne réfléchisse à quoi que ce soit. Quand un coup d'œil programmé lit exactement la même chose que le précédent, il s'arrête là et ne coûte que ces lectures. Les coups d'œil demandés par vous ou par une app s'exécutent toujours en entier, tout comme ceux d'un bot qui a d'autres apps connectées ou avec qui vous partagez les données de votre téléphone.

Sur Casama Cloud, l'ensemble des points réguliers d'un espace de travail utilise au plus 40 % de la limite quotidienne sur les modèles de Casama, pour ne pas épuiser ce dont vos propres messages ont besoin.

Sur Casama Cloud, les forfaits limitent le nombre de bots qui peuvent faire des points réguliers et la fréquence de leurs coups d'œil :

| Forfait | Bots avec points réguliers | Coup d'œil au plus toutes les | Coups d'œil quand quelque chose se produit |
| --- | --- | --- | --- |
| **Gratuit** | 1 | 24 heures | Non |
| **Plus** | 2 | 3 heures | Oui |
| **Pro** | 5 | 1 heure | Oui |
| **Max** | 20 | 1 heure | Oui |

Dépasser une limite ouvre l'écran des forfaits. Après un passage à un forfait inférieur, les bots les plus anciens gardent leurs points réguliers. Les serveurs auto-hébergés n'ont pas ces limites.

## Limites

- Les points réguliers (résumés du matin et coups d'œil) sont plafonnés à 8 étapes par exécution au lieu de 40. Consultez [Limites](/guide/limits).
- Les routines d'appareil ne peuvent être créées qu'en le demandant à un bot ; **Nouvelle routine** ne les propose pas.
- Les événements Concentration et Ne pas déranger, ainsi que le premier déverrouillage sur Android comme signal de réveil, ne sont pas encore collectés.
- Android ne capte les notifications que pendant que le processus de l'app Casama tourne.
- Les changements d'agenda sont détectés par la vérification toutes les 5 minutes ; Casama ne reçoit pas encore de notifications de changement des fournisseurs d'agenda.
- Les suivis ne peuvent pas encore surveiller les réponses par e-mail ou en discussion ; les réponses sur les tickets fonctionnent.
- Dans l'app, **Modifier** change le nom, les instructions et le calendrier d'une routine, mais pas son déclencheur. Pour utiliser un autre déclencheur, créez une nouvelle routine.

## Voir aussi

- [Webhooks](/develop/webhooks)
- [Apps de messagerie](/guide/chat-apps)
- [Appareils](/guide/devices)
- [Attention et notifications](/guide/attention)
- [Les projets et le tableau des tickets](/guide/projects)
- [Limites](/guide/limits)
