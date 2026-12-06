# Discuter avec un bot

Une discussion est l'endroit où vous confiez du travail à un bot et le voyez se faire : ses réponses, chacune de ses étapes, les fichiers qu'il crée et les questions qu'il a pour vous. Chaque bot garde ses propres conversations, et ce qu'il apprend dans une discussion, il peut s'en souvenir dans les autres.

## Commencer une conversation

1. Sélectionnez un bot dans la barre latérale (sur un téléphone, touchez-le dans **Discussions**).
2. Écrivez dans le champ de message et envoyez.

Sur un ordinateur, Casama ouvre la dernière discussion que vous aviez ouverte, prête pour la saisie.

Ouvrir un bot vous amène à votre discussion **Général** avec lui. C'est là que vous échangez au quotidien, et là que le bot vous contacte : les résumés du matin, les résultats de routines et les suggestions y arrivent.

Le travail qui a besoin de son propre espace se fait dans un **sujet** :

- **Faire** sur une suggestion ouvre un sujet où le bot fait le travail, puis publie un résultat d'une ligne dans Général avec un lien vers le sujet.
- Pour créer vous-même un sujet, sélectionnez **Nouveau sujet**.
- Les sujets en cours apparaissent sous forme de puces en haut de Général. **Vous attend** vient en premier, puis ceux sur lesquels le bot travaille.
- **Tous les sujets** les liste tous. Les sujets inactifs depuis une semaine passent sous **Plus anciens**.
- À l'intérieur d'un sujet, la puce **Général** vous ramène en arrière.

Les nouveaux sujets reçoivent un titre tiré de leurs premiers messages. Pour renommer ou épingler un sujet, ouvrez **Sujets** depuis le menu **Plus** (**…**) de la discussion et utilisez le menu de sa ligne : **Renommer**, **Épingler** ou **Désépingler**. Les sujets épinglés restent près du haut, après Général et tout ce qui vous attend, et ne passent jamais sous **Plus anciens**. Général ne peut être ni renommé ni épinglé.

Les longues discussions restent rapides et économiques : dès que l'historique d'une discussion dépasse environ 16 000 jetons, le bot garde mot pour mot la partie la plus récente et un résumé du reste.

Une discussion ouverte reste à jour en direct sur tous les appareils. Un message que vous envoyez depuis votre téléphone apparaît, avec la réponse du bot qui s'affiche au fur et à mesure, sur votre ordinateur portable où la même discussion est ouverte, et il en va de même pour un collègue dans une discussion partagée ou pour une routine qui y publie. La liste des bots se met aussi à jour en direct : un bot créé sur un appareil apparaît sur les autres.

Sur ordinateur et sur le web, **Entrée** envoie et **Maj+Entrée** passe à la ligne. Sur téléphone, utilisez le bouton d'envoi. Un message que vous n'avez pas encore envoyé est gardé en brouillon, sur le web aussi, jusqu'à ce que vous l'envoyiez ou vous déconnectiez.

## Pendant que le bot travaille

Un bot dit d'abord en une courte ligne ce qu'il va faire, puis travaille en silence pendant que chaque outil qu'il utilise (une commande, un fichier, le navigateur, une recherche web) apparaît comme une étape dans la discussion. Les courtes lignes de progression qui suivent la première sont retenues, sauf si une minute s'est écoulée sans rien (ou si la note est longue) : la discussion reste ainsi claire pendant que la liste des étapes montre la progression. Pour les exécutions plus longues, les étapes précédentes se replient derrière **Afficher … étapes précédentes**.

- **Arrêter** met fin à l'exécution en cours. Il s'affiche à la place de **Envoyer** tant que le champ de message est vide. Une demande arrêtée le reste : le bot ne la reprendra pas à votre prochain message, sauf si vous la redemandez.
- **Activité** (ouvrez le menu **Plus**, puis **Profil du bot** → **Avancé** → **Activité**) liste toutes les exécutions du bot. Chaque exécution ouvre une **Chronologie des exécutions** avec chaque événement, son coût et ses jetons.
- Si une exécution échoue, la discussion explique pourquoi en termes simples, avec **Détails** et **Ouvrir la chronologie des exécutions**.
- Si une exécution épuise toutes ses étapes ou tout son temps, le bot répond quand même avec ce qu'il a accompli, ce qui l'a bloqué et ce qu'il suggère, et **Continuer** apparaît sous la réponse pour que vous puissiez reprendre là où il s'est arrêté, d'un seul toucher.
- Demandez à un bot ce qu'il fait depuis une autre discussion, et il est au courant de son travail ailleurs.

### Envoyer d'autres messages pendant qu'il travaille

Vous n'avez pas à attendre. Dans une discussion avec un seul bot, commencez à écrire pendant qu'il travaille, et **Arrêter** devient **Envoyer**. Votre message rejoint l'exécution en cours : avant sa prochaine étape, le bot le lit, marqué comme envoyé pendant qu'il travaillait, et décide de l'intégrer, de s'y consacrer ou de terminer d'abord. Si l'exécution se termine avant qu'il voie votre message, celui-ci reçoit sa propre exécution de suivi.

Les discussions de groupe fonctionnent différemment : chaque message y lance de nouvelles exécutions pour les bots qu'il réveille. Voir [Discussions de groupe](/guide/group-chats).

## Joindre des fichiers

1. Sélectionnez **Joindre**, puis **Fichiers**, **Photothèque** ou **Prendre une photo**. Sur ordinateur et sur le web, vous pouvez aussi déposer des fichiers sur la discussion, ou coller une image avec **Cmd+V** (macOS) ou **Ctrl+V**. Sur Android, vous pouvez partager une image, une vidéo ou un fichier vers Casama depuis une autre app.
2. Les fichiers sont envoyés immédiatement dans `~/workspace/uploads` sur l'ordinateur du bot. L'envoi attend qu'ils soient terminés.
3. Écrivez votre message et envoyez-le.

| Règle | Limite |
| --- | --- |
| Fichiers par message | 10 |
| Taille d'un fichier | 25 Mo |
| Images aussi montrées aux modèles de vision | Les 4 premières, jusqu'à 5 Mo chacune |

Chaque modèle voit la liste des fichiers joints (chemin, nom, type et taille) et peut les ouvrir sur son ordinateur. **Photothèque** est disponible sur mobile et macOS, et **Prendre une photo** sur mobile. Un bot sans ordinateur ne peut pas recevoir de pièces jointes. Les fichiers vont sur l'ordinateur par défaut du bot, sinon sur son propre ordinateur, sinon sur l'ordinateur d'équipe ; jamais sur un autre ordinateur de l'espace de travail.

## Les fichiers que partage le bot

Quand un bot crée un fichier, il met un lien vers ce fichier avec son chemin sur l'ordinateur du bot, comme `[report.md](workspace/report.md)`. Ces fichiers apparaissent sous la réponse : les images (PNG, JPEG, GIF, WebP) en miniatures, et les documents, données, code, archives, audio et vidéo sous forme de cartes de fichier, jusqu'à 8 par réponse.

Les images et les vidéos qu'un bot génère s'affichent d'elles-mêmes sous sa réponse, même quand le bot n'a pas d'ordinateur. Les vidéos sur l'ordinateur d'un bot affichent une première image et leur durée une fois l'ordinateur réveillé ; les regarder ne réveille jamais un ordinateur en veille.

Casama vérifie lui-même chaque demande d'image et de vidéo avant de la créer, quels que soient la clé ou le modèle utilisés par le bot : il ne crée pas de contenu sexuel impliquant des mineurs, d'images sexuelles ou dénudées de personnes réelles (y compris à partir d'une photo que vous envoyez), ni de violence explicite ou de contenu gore, et le bot vous explique pourquoi.

Touchez un fichier pour ouvrir l'aperçu, puis choisissez **Ouvrir**, **Enregistrer** ou **Partager**. Les fichiers sans aperçu peuvent quand même être ouverts ou enregistrés. Tout ce qu'un bot crée sur son ordinateur reste aussi dans ses **Fichiers** ; voir [Ordinateurs](/guide/computers). Les fichiers auxquels une réponse renvoie sont aussi conservés dans la [Bibliothèque](/guide/library). Si la réponse d'un bot renvoie vers un fichier qui n'existe pas, Casama fait corriger la réponse par le bot avant que vous la voyiez.

## Modifier des images et des documents sans ordinateur

Un bot peut travailler sur une image ou un document depuis la discussion même s'il n'a pas d'ordinateur, ou s'il utilise votre propre ordinateur sans que vous ayez partagé de dossiers. La nouvelle copie s'affiche sous sa réponse, et l'original reste tel quel.

- **Images :** recadrer selon un cadre ou une forme (carré, 16:9, 4:5, etc.), redimensionner, faire pivoter, retourner, convertir entre PNG, JPEG et WebP, ou réduire la taille du fichier. Les informations de localisation et d'appareil photo sont retirées de la copie.
- **Documents :** lire le texte d'un fichier PDF, Word (.docx), CSV, Markdown, HTML ou texte. Les PDF numérisés n'ont pas de texte à lire.
- **PDF :** combiner des PDF et des photos en un seul PDF (reçus, numérisations), garder, réordonner ou supprimer des pages, faire pivoter des pages, ou découper un PDF en plusieurs parties.
- **Nouveaux fichiers PDF et Word :** demandez quelque chose « en PDF » ou « en document Word » et le bot le rédige : titres, listes, tableaux, citations, code et images de la discussion, avec des numéros de page. Le chinois, le japonais et le coréen fonctionnent aussi.
- **QR codes :** en créer un pour un lien, un texte ou un réseau Wi-Fi, ou lire celui d'une photo.

Chaque fichier peut faire jusqu'à 50 Mo, et les images jusqu'à environ 50 mégapixels. Les photos HEIC d'iPhone nécessitent l'ordinateur du bot. Les modifications de vidéos nécessitent aussi son ordinateur.

Un bot peut aussi créer de l'audio parlé, comme une voix off, qui se lit sous sa réponse. Voir [Voix et appels](/guide/voice#bots-that-make-spoken-audio).

## Cartes interactives

Pour les choix et les formulaires courts, un bot peut afficher une carte interactive dans la discussion au lieu de vous demander d'écrire : des boutons, des puces d'options, quelques champs. L'entretien de configuration et la discussion de bienvenue les utilisent.

- Touchez un bouton ou remplissez les champs et validez. Votre réponse est envoyée comme un message normal qui résume vos choix.
- Une liste de réponses est numérotée par lettres (A, B, C…). Une carte avec deux questions ou plus les pose une par une : répondez et touchez **Suivant**, ou **Passer** ; la dernière étape a le bouton propre à la carte.
- Une carte à laquelle vous avez répondu reste dans le fil, estompée et marquée **Envoyé**.
- Un bot affiche une carte à la fois et attend votre réponse avant de continuer.
- Le bouton d'envoi d'un formulaire peut rester désactivé tant que les champs requis ne sont pas correctement remplis, comme un nom ou un e-mail valide. Survolez-le ou appuyez longuement dessus pour voir ce qui manque.
- Une carte peut afficher une carte géographique, ou lire une vidéo ou un extrait audio avec un bouton de lecture.
- Les bots ne demandent pas de mots de passe ni de clés sur une carte, puisque ce que vous envoyez reste dans la discussion. Ils les demandent avec une carte protégée qui enregistre plutôt la valeur dans vos secrets.
- Les liens d'une carte s'ouvrent dans votre navigateur, et uniquement pour les adresses web.
- Si une carte ne peut pas être affichée, vous voyez « Cette partie de la réponse n'a pas pu être affichée. »

Les cartes utilisent le protocole ouvert A2UI et sont dessinées nativement par l'app, avec son propre thème. Afficher une carte ne nécessite jamais votre approbation.

## Utiliser une compétence avec /

Pour vous assurer qu'un bot suit une compétence précise, joignez-la à votre message.

1. Tapez `/` dans un champ de message vide. Les compétences activées du bot apparaissent sous **Joindre une compétence**.
2. Continuez à taper pour filtrer, puis choisissez une compétence. Elle s'affiche sous forme de puce au-dessus du champ.
3. Écrivez votre message et envoyez-le.

Le bot charge les instructions de la compétence avant de commencer. Vous pouvez joindre jusqu'à cinq compétences à un message. Voir [Compétences](/guide/skills).

## Modifier et renvoyer

Vous pouvez modifier un message envoyé et relancer la conversation à partir de ce point.

1. Appuyez longuement sur votre message (ou faites un clic droit avec une souris) et choisissez **Modifier**.
2. Modifiez le texte et envoyez. Le bot répond à la nouvelle version.

La version d'origine et ses réponses sont conservées. Les messages qui ont plusieurs versions affichent des flèches (**Version précédente**, **Version suivante**) pour passer de l'une à l'autre. Les pièces jointes et les compétences de l'original sont reprises. Seule la version affichée parvient au modèle.

La modification fonctionne sur vos propres messages dans les discussions avec un seul bot, et pas pendant une exécution.

## Actions sur les messages

Avec une souris, survolez un message pour voir ses actions dans une petite barre en dessous. Le clic droit les ajoute au menu du texte. Sur un écran tactile, appuyez longuement sur un message : la bulle rétrécit un peu pendant que vous maintenez, puis le menu s'ouvre.

| Action | Ce qu'elle fait |
| --- | --- |
| **Copier** | Copie le texte. |
| **Modifier** | Vos propres messages uniquement ; voir ci-dessus. |
| **Lire à voix haute** | Lit une réponse avec la voix du bot. Voir [Voix et appels](/guide/voice). |
| **Sélectionner le texte** | Ouvre le texte pour que vous puissiez en sélectionner une partie (menu uniquement). |
| **Partager** | Ouvre la feuille de partage de votre système. |
| **Régénérer** | Sur la réponse d'un bot : repose la même question. L'ancienne réponse reste accessible d'une flèche, comme après une modification. Discussions avec un seul bot uniquement. |
| **Supprimer le message** | Supprime un message pour tout le monde dans la discussion. Les messages autour restent. |

Régénérer et Supprimer le message sont masqués pendant que le bot travaille. Vous pouvez supprimer vos propres messages ; la personne qui a lancé la discussion et les gestionnaires du bot peuvent supprimer n'importe quel message.

## Quand les messages ont été envoyés

La discussion affiche une petite étiquette au changement de jour (« Aujourd'hui · 15:42 », « Hier · 09:05 », « lun. 16 nov. · 08:15 ») et, au sein d'une journée, l'heure après une pause d'une heure ou plus. L'heure d'un message figure dans son menu : en haut quand vous appuyez longuement dessus, ou au bout de la barre de survol avec une souris (survolez l'heure pour voir la date complète). Les lecteurs d'écran lisent l'heure après chaque message.

## Réactions

Réagissez à n'importe quel message, le vôtre ou celui du bot, avec un emoji :

- **Écran tactile :** appuyez longuement sur un message et touchez l'un des emoji 👍 ❤️ 😂 😮 😢 👎 en haut du menu, ou **+** pour n'importe quel emoji. Touchez deux fois un message pour envoyer ❤️.
- **Souris :** survolez un message et cliquez sur le smiley dans sa barre, ou faites un clic droit et choisissez **Réagir**.

Chaque emoji s'affiche sous forme de puce sous le message avec le nombre de réactions ; la vôtre est entourée. Touchez une puce pour ajouter cette réaction, ou touchez la vôtre pour la retirer. Maintenez une puce (clic droit avec une souris) pour voir qui a réagi, avec un onglet par emoji ; touchez votre propre ligne pour retirer votre réaction.

Vous avez une réaction par message : choisir un autre emoji la remplace. Tout le monde dans la discussion voit les réactions en direct, sur tous les appareils. Les réactions n'envoient pas de notifications.

**Le bot les voit.** Une réaction ne lance jamais d'exécution ; la prochaine fois que le bot travaille dans cette discussion, son historique note les réactions sur les messages précédents. Un 👍 ou un ❤️ lui indique qu'une réponse a fonctionné ; un 👎 ou un 😢 compte comme une correction et, sur une réponse qui a utilisé une compétence, peut amener le bot à proposer une meilleure version de la compétence (voir [Compétences](/guide/skills)).

**Le bot réagit aussi, de temps en temps.** Quand votre message porte une émotion (une bonne nouvelle, une blague, un mot gentil, quelque chose de difficile), le bot peut y mettre un emoji tout en écrivant sa réponse. Il choisit l'emoji qui convient, pas seulement les six rapides. Un message qui n'appelle pas de réponse, comme « merci », peut ne recevoir qu'un 👍. La plupart des messages ne reçoivent aucune réaction : après avoir réagi à l'un de vos messages, le bot laisse tranquilles les trois suivants. Dites au bot d'arrêter de réagir et il arrête, et s'en souvient pour les discussions suivantes. Dans les discussions venant d'une app de messagerie, la réaction du bot s'affiche aussi là-bas (voir [Apps de messagerie](/guide/chat-apps#reactions)).

## Rechercher dans une discussion

Ouvrez le menu **Plus** (**…**) et choisissez **Rechercher dans la discussion**, ou appuyez sur **Cmd+F** (macOS) ou **Ctrl+F**. Tapez pour voir les correspondances et passez de l'une à l'autre. La recherche porte sur les messages déjà chargés ; faites défiler vers le haut pour charger les plus anciens.

## Supprimer une discussion

1. Dans la discussion, ouvrez le menu **Plus** (**…**) et choisissez **Supprimer la discussion**. Vous pouvez aussi supprimer une discussion depuis **Sujets** : utilisez le menu de sa ligne. Si vous supprimez Général, votre sujet le plus récent devient Général.
2. Si le bot a créé des éléments dans cette discussion, la confirmation les compte et propose **Supprimer aussi les N éléments créés ici**. Cette option est désactivée sauf si vous la cochez.
3. Confirmez.

Les messages, photos et fichiers de la discussion sont supprimés pour toutes les personnes qui peuvent la voir. Les relevés d'utilisation restent, et ce dont le bot s'est souvenu dans la discussion reste dans sa mémoire. Une discussion supprimée avec un seul bot repart de zéro ; une discussion de groupe supprimée vous ramène à vos discussions. Vous ne pouvez pas supprimer une discussion pendant que le bot y travaille.

Vous pouvez supprimer les discussions que vous avez lancées. Les personnes qui gèrent un bot peuvent supprimer n'importe quelle discussion avec lui. Pour tout effacer d'un coup, ouvrez le profil du bot et choisissez **Supprimer toutes les discussions** ; les discussions de groupe et celles où le bot est occupé sont laissées de côté. Pour supprimer plutôt un seul message, utilisez **Supprimer le message** (voir [Actions sur les messages](#message-actions)).

## Exporter ou partager une discussion

Pour l'instant, cela passe par l'[API](/develop/api) ; l'app n'a pas encore de bouton pour cela.

- **Export :** `GET /v1/conversations/{id}/export` télécharge la discussion en Markdown, ou en JSON avec `?format=json`. Chaque message comporte son auteur, son heure, son texte et le nom des fichiers joints. L'export ne contient que la version affichée de la discussion, et uniquement ce que vous pouvez voir.
- **Lien en lecture seule :** `POST /v1/conversations/{id}/share` avec `{"public": true}` renvoie un lien qui montre la discussion en lecture seule à toute personne qui l'a. Les pièces jointes sont listées par nom, pas partagées. Partager de nouveau donne un nouveau lien et désactive l'ancien ; `{"public": false}` arrête le partage.

Seuls la personne qui a lancé la discussion et les gestionnaires du bot peuvent la partager. Une discussion privée qui contient des données personnelles de vos appareils ne peut pas être partagée.

## Les routines dans votre discussion

Quand vous demandez dans une discussion à un bot de faire quelque chose plus tard (« rappelle-moi dans une heure », « chaque jour de la semaine à 9 h »), il crée une routine sans vous demander d'abord. Les résultats de la routine reviennent dans cette même discussion, avec une notification. Dans le fil, une exécution lancée par une routine s'affiche sous la forme **Routine « … » exécutée** au lieu d'un message de votre part.

Les routines créées dans Réglages, et les résumés du matin, publient dans votre discussion **Général** avec ce bot. Voir [Routines](/guide/routines).

## Recherche

La recherche trouve les messages, discussions, souvenirs, compétences, routines, tickets et fichiers dans tout l'espace de travail.

- **Ordinateur et web :** appuyez sur **Cmd+K** (macOS) ou **Ctrl+K**, ou utilisez le bouton de recherche dans la barre latérale.
- **Téléphones :** le bouton de recherche dans l'en-tête de **Discussions**, à côté de **+**.

Avant que vous tapiez, la recherche suggère où aller : les recherches **Récentes** (conservées sur cet appareil), **Reprendre** avec les derniers bots avec lesquels vous avez parlé, **Vous attend** quand quelque chose vous attend, et **Aller à** pour Demande rapide, Tâches, Compétences et Réglages.

Dès la première lettre, les bots et les endroits correspondants s'affichent sous **Meilleurs résultats**. À partir de deux lettres, les résultats du serveur s'y ajoutent, regroupés par type. Touchez une puce sous le champ (**Tout**, **Discussions**, **Souvenirs**, **Compétences**, **Routines**, **Tickets** ou **Fichiers**) pour ne chercher que ce type ; chaque puce indique combien de résultats elle a trouvés. Si rien ne correspond, **Demander à … à propos de « … »** lance une demande rapide avec le dernier bot avec lequel vous avez parlé.

Les résultats ouvrent l'élément lui-même : un message ouvre sa discussion à l'endroit du message, un souvenir ouvre son éditeur, une routine est mise en évidence dans sa liste, un ticket ouvre sa feuille, et les fichiers s'ouvrent dans l'aperçu. Sur une tablette ou un ordinateur, utilisez les touches fléchées et **Entrée** pour ouvrir un résultat, et **Échap** pour effacer ou fermer. La recherche ne couvre que les bots et les discussions que vous pouvez voir.

La recherche de fichiers porte sur les noms et le contenu sous `~/workspace` sur jusqu'à trois ordinateurs éveillés. Les ordinateurs en veille ne sont pas réveillés pour une recherche ; démarrez-en un pour inclure ses fichiers. Avec le chiffrement au repos activé, la recherche fait correspondre les titres et le sens, pas les mots exacts du texte chiffré. Voir [Confidentialité et sécurité](/guide/privacy).

## Raccourcis

| Raccourci | Où | Ce qu'il fait |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | App de bureau et app web | Ouvre la recherche. |
| **Cmd+F** / **Ctrl+F** | Dans une discussion, app de bureau et app web | Rechercher dans la discussion. |
| **Cmd+V** / **Ctrl+V** | Dans une discussion, app de bureau et app web | Joint une image depuis le presse-papiers. |
| **Cmd+Maj+K** / **Ctrl+Maj+K** | App de bureau, n'importe où sur l'ordinateur | Ouvre la **Demande rapide** : une demande rapide qui lance une nouvelle discussion avec le bot de votre choix. |
| **Demander à un bot**, **Exécuter une routine**, **Ce qui m'attend** | Siri, Spotlight et Raccourcis sur iOS 16 et macOS 13 ou versions ultérieures. Envoyer, Brouillon, Rechercher et Ouvrir une discussion nécessitent iOS 27 ou macOS 27. | Voir [Siri](#siri). |
| **Demande rapide**, **Demander à …**, **Exécuter …** | Appui long sur l'icône de l'app sur Android | Demande rapide, poser une question à l'un de vos deux premiers bots, ou exécuter votre première routine. |

## Siri

**Disponible dans la prochaine mise à jour de l'app.** Les apps des boutiques n'ont pas encore ces actions Siri.

Sur un iPhone ou un Mac, dites « Demander à Casama », « Exécuter une routine dans Casama » ou « Qu'est-ce qui m'attend dans Casama », ou utilisez les mêmes actions dans Raccourcis et Spotlight. Siri vous demande d'abord de déverrouiller.

Sur un iPhone, Siri a besoin de l'app **Raccourcis** d'Apple. Si vous l'avez supprimée, Siri ne connaît pas les actions de Casama : réinstallez-la depuis l'App Store. La première fois, iOS demande « Activer les raccourcis de Casama avec Siri ? » : touchez **Activer**.

- **Demander à un bot** lance une nouvelle discussion avec le bot que vous nommez, ou avec le dernier avec lequel vous avez parlé (Siri dit lequel a répondu), et lit la réponse sans ouvrir l'app. Une réponse plus longue continue : Siri indique que le bot travaille encore et vous recevez une notification quand c'est terminé.
- Avec le nouveau Siri, demander se fait en deux temps : dites « Demander à Casama », attendez que Siri vous demande ce que vous voulez demander, puis posez votre question. Si vous dites tout d'une traite, Siri répond souvent lui-même ou utilise une autre app (pour « envoie-moi un e-mail … », Mail).
- **Exécuter une routine** la lance aussitôt ; le résultat arrive comme lorsqu'elle s'exécute toute seule.
- **Ce qui m'attend** indique combien de demandes, de prises de contrôle et de suggestions vous attendent.
- Si le bot a d'abord besoin de votre accord, Siri vous le dit : répondez dans l'app.
- Avec le verrouillage de l'app ou **Masquer le texte des réponses** activé, Siri ne lit pas les réponses à voix haute. Voir [Confidentialité](/guide/privacy#siri-and-spotlight).

Sur iOS 27 et macOS 27, Siri utilise aussi les actions de message et de recherche d'Apple avec Casama :

- **Envoyer un message** : dites « Dis à Milo dans Casama de vérifier la météo » (utilisez le nom de n'importe quel bot). Siri affiche un aperçu avec vos mots, **Annuler** et **Envoyer**. Après **Envoyer**, Siri confirme l'envoi. Cela lance une nouvelle discussion avec ce bot. La réponse arrive dans l'app et en notification ; Siri ne l'attend pas. La voix n'envoie que du texte : ajoutez les photos, fichiers, lieux et envois programmés dans l'app.
- **Rédiger un message** : dites « Rédige un message à Milo dans Casama qui dit … ». Siri affiche le même aperçu. Sur iOS 27, Siri l'envoie quand vous touchez **Envoyer**.
- **Rechercher** : dites « Cherche factures dans Casama » pour ouvrir la recherche de Casama avec ces mots.
- **Ouvrir une discussion** : Siri peut ouvrir l'une de vos discussions par son titre.
- Pour trouver un bot par son nom, Siri utilise les noms que Casama place dans Spotlight. Envoyer par la voix nécessite donc **Afficher dans Spotlight et Siri** activé et le verrouillage de l'app désactivé. Avec le verrouillage de l'app activé, rien n'est partagé avec Spotlight ni Siri, et Siri ne peut pas trouver vos bots par leur nom : il peut choisir un contact au nom proche et dire qu'un problème est survenu.

Sur iOS 18 et macOS 15 ou versions ultérieures, vos bots, vos routines et les titres de vos discussions apparaissent dans Spotlight. Sur iOS 27 et macOS 27, chaque bot et chaque discussion n'apparaît qu'une fois. Toucher un bot ouvre sa discussion, toucher une routine ouvre l'écran **Routines** de son bot, et toucher un titre de discussion ouvre cette discussion. **Réglages → Confidentialité → Afficher dans Spotlight et Siri** désactive cela.

## Hors ligne

Les apps mobiles et de bureau gardent une copie de ce qu'elles vous ont montré : vos espaces de travail, vos bots et les 100 derniers messages de chaque discussion ouverte. Les discussions s'ouvrent instantanément depuis cette copie puis s'actualisent depuis le serveur.

Hors ligne, l'app s'ouvre quand même et reste connectée. Les bots et les messages enregistrés restent visibles, et la discussion affiche **Hors ligne. Affichage des messages enregistrés.** avec **Réessayer**. Les cartes interactives ne sont pas enregistrées. La copie est supprimée quand vous vous déconnectez.

## Limites

- L'app web ne garde aucune copie hors ligne, seulement vos brouillons non envoyés.
- Modifier et renvoyer, ainsi que Régénérer, ne fonctionnent que dans les discussions avec un seul bot. Dans les discussions de groupe, les messages restent sur une seule ligne.
- Partager des fichiers vers Casama depuis une autre app transmet les fichiers sur Android. Sur iOS, seul le texte est transmis.
- L'export et les liens en lecture seule ne sont pas encore dans l'app ; utilisez l'API.
- Les compétences choisies avec `/` ne sont pas reprises dans un message envoyé pendant que le bot travaille.
- Les réactions n'apparaissent pas dans la recherche, les exports ni les liens en lecture seule.
- Un résumé de conversation créé avant une modification (les longues discussions sont résumées au fil de leur croissance) peut encore mentionner l'autre version.
- Les phrases Siri nécessitent iOS 16 ou macOS 13 ; les systèmes plus anciens ne les proposent pas. Spotlight nécessite iOS 18 ou macOS 15.
- **Demander à un bot** et **Envoyer un message** de Siri lancent à chaque fois une nouvelle discussion ; ils ne peuvent pas encore poursuivre une discussion existante.
- Siri attend environ 20 secondes une réponse à **Demander à un bot** ; les réponses plus longues arrivent en notification.

## Voir aussi

- [Bots et modèles](/guide/bots)
- [Discussions de groupe](/guide/group-chats)
- [Compétences](/guide/skills)
- [Routines](/guide/routines)
- [Autonomie et approbations](/guide/autonomy)
