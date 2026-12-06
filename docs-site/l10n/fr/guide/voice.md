# Voix et appels

Parlez à vos bots au lieu de taper. Dictez des messages, faites lire les réponses à voix haute, appelez un bot en direct, et laissez un bot faire sonner votre téléphone quand quelque chose vous attend. Les bots peuvent aussi produire de l'audio parlé pour vous, comme une voix off.

Sur Casama Cloud, la voix fonctionne avec les propres clés de Casama et est payée avec vos [crédits](/guide/usage#credits) : pas de clés à ajouter ni de fournisseurs de voix à choisir. Si vous n'avez plus de crédits, la dictée utilise la reconnaissance vocale de votre appareil à la place. La suite de cette section concerne les serveurs auto-hébergés, où la voix fonctionne avec les clés de fournisseur de votre espace de travail (ou des clés que l'admin du serveur a configurées pour tout le monde).

## Les clés nécessaires

Ajoutez des clés dans **Réglages** → **Clés de modèle** → **Ajouter une clé**.

| Fonctionnalité                      | Nécessite                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dictée                    | Une clé OpenRouter, ou celle partagée par le serveur                                      |
| Lecture à voix haute                   | Une clé OpenRouter, ou celle partagée par le serveur                                      |
| Audio parlé créé par un bot     | Une clé OpenRouter, ou celle partagée par le serveur                                      |
| Appels en direct                   | Une clé Google AI (Gemini), utilisée uniquement pour les appels. Incluse sur Casama Cloud, et sur les serveurs dont l'admin a défini une clé pour tout le serveur |
| Un bot fait sonner votre téléphone         | Une clé Google AI pour l'appel, plus les notifications configurées sur le serveur pour iOS et Android |
| Mot de réveil                    | Aucune clé : il fonctionne sur votre appareil                                                     |

Chaque minute, seconde ou caractère de voix est comptabilisé dans [Utilisation](/guide/usage). Avec vos propres clés, le fournisseur facture votre propre compte.

## Dicter un message

1. Dans une discussion, touchez **Dicter** dans la zone de message. Autorisez l'accès au micro la première fois.
2. Parlez, puis touchez **Arrêter et transcrire**.
3. Le texte arrive dans la zone de message. Modifiez-le si vous le souhaitez, puis envoyez-le.

La dictée utilise Whisper Large V3 Turbo sur OpenRouter : la clé OpenRouter de l'espace de travail, ou celle partagée par le serveur quand l'espace de travail n'en a pas.

Si le service de dictée échoue ou n'est pas disponible, l'app se rabat sur la reconnaissance vocale de votre appareil, s'il en a une.

## Faire lire une réponse à voix haute

Ouvrez les actions d'un message du bot et choisissez **Lire à voix haute**. Cela utilise Gemini 3.8 Flash-Lite TTS sur OpenRouter, avec la clé OpenRouter de l'espace de travail ou celle partagée par le serveur. L'audio est enregistré par message et par voix : le réécouter ne rappelle donc pas le fournisseur.

## Choisir la voix d'un bot

La lecture à voix haute et les appels utilisent toujours des voix Gemini, et la dictée utilise toujours Whisper : il n'y a donc pas de service à choisir.

1. Ouvrez **Profil du bot** → **Voix**.
2. Saisissez éventuellement un **Identifiant de voix** : l'une des voix intégrées de Gemini, comme Kore ou Puck. Laissez vide pour Kore.
3. Touchez **Enregistrer**.

## Les bots qui créent de l'audio parlé

Demandez à un bot une narration, une voix off, une intro de podcast ou un message lu d'une certaine voix, et il peut créer l'audio lui-même.

- Il transforme jusqu'à 4 000 caractères en parole par extrait, avec une voix Gemini comme Kore, Puck ou Charon. Pour les textes plus longs, il crée plusieurs extraits et les assemble sur son ordinateur.
- L'audio se lit sous la réponse du bot. Il est enregistré sur l'ordinateur du bot quand il en a un, et conservé dans la [Bibliothèque](/guide/library).
- Avec l'autonomie par défaut, le bot vous demande avant de créer de l'audio.
- Il utilise le même service vocal que la lecture à voix haute (Gemini 3.8 Flash-Lite TTS sur OpenRouter) et est comptabilisé de la même façon dans [Utilisation](/guide/usage). Sur Casama Cloud, il est payé avec les crédits.

La musique et les effets sonores ne sont pas pris en charge.

## Appeler un bot en direct

Les appels en direct et téléphoniques utilisent **Gemini Live**, avec la clé Google AI de l'espace de travail, ou la propre clé Google du serveur quand l'espace de travail n'en a pas. La voix du bot est l'une des voix intégrées de Gemini (Kore par défaut).

1. Dans une discussion, touchez **Démarrer un appel vocal** (l'icône de téléphone dans l'en-tête).
2. Le bot décroche et parle en premier, comme quelqu'un qui répond au téléphone : il dit bonjour, avec votre nom s'il le connaît, et demande ce qu'il peut faire. Ensuite, parlez. Utilisez **Couper le son** et **Raccrocher** comme lors d'un appel téléphonique.

Sur Casama Cloud, les appels sont inclus et payés avec les crédits ; un espace de travail qui n'a plus de crédits voit l'écran de paiement à la place. Sur un serveur auto-hébergé sans clé d'appel en direct, l'écran d'appel l'indique, avec **Obtenir une clé gratuite de Google** (Google AI Studio) et **Ajouter une clé Google IA** (ouvre **Clés de modèle** avec Google présélectionné). Seuls les propriétaires et les admins peuvent ajouter des clés.

### Poursuivre un appel pendant que vous utilisez l'app

Un appel continue quand vous quittez l'écran d'appel. Revenez en arrière, changez d'onglet, ouvrez une autre discussion ou touchez un lien : l'appel continue.

- **Sur téléphone**, l'appel se réduit en une bulle avec le visage du bot qui flotte au-dessus de chaque écran. Un anneau autour d'elle pulse au rythme de la voix du bot, et la durée de l'appel s'affiche en dessous.
  - Faites-la glisser n'importe où. Elle se colle au bord le plus proche et s'en souvient.
  - Touchez-la pour revenir à l'appel.
  - Appuyez longuement dessus pour **Couper le micro** et **Raccrocher**.
  - Un badge micro barré signifie que votre son est coupé. Un point orange signifie que le bot a besoin de votre OK pour quelque chose.
- **Sur les grandes fenêtres** (Mac, web et tablettes en mode paysage avec la barre latérale), l'appel s'ancre plutôt en bas de la barre latérale : le bot, la durée, **Couper le son** et **Raccrocher**. Cliquez dessus pour ouvrir l'appel.
- L'écran d'appel a un bouton **Minimiser** dans son en-tête, qui fait la même chose que revenir en arrière.
- La discussion à laquelle appartient l'appel affiche une barre en haut : « En appel avec Ava, touchez pour revenir ».
- Tant que l'écran d'appel est ouvert sur un téléphone, l'écran reste allumé.

Vous ne pouvez être que sur un appel à la fois. Appeler un deuxième bot demande **Terminer l'appel avec Ava et appeler Max ?** : **Terminer et appeler** enregistre le premier appel et lance le second. Rappeler le même bot ouvre simplement son appel. Si un bot vous appelle pendant un appel, répondre met d'abord fin à l'appel en cours ; sur ordinateur, le bouton de réponse de la bannière indique **Terminer et répondre**.

### Quand le bot travaille sur quelque chose pendant un appel

Demandez quelque chose de plus conséquent pendant un appel (« prends rendez-vous chez le dentiste », « trouve un vol vendredi ») et le bot le lance comme tâche dans la discussion tout en continuant à vous parler.

- Une carte **S'en occupe** et une bande sous le nom du bot (« En cours : trouver un vol · 0:42 ») restent affichées pendant l'exécution. Touchez la bande pour suivre la tâche.
- L'appel ne raccroche pas pour cause de silence pendant qu'une tâche tourne ou vous attend.
- Quand la tâche se termine, échoue ou a besoin de vous, le bot vous le dit, en attendant que personne ne parle. S'il a besoin de votre OK, **Autoriser** et **Pas maintenant** se trouvent directement sur sa carte.
- **Regarder le travail :** quand la tâche utilise l'ordinateur du bot, une petite image en direct de son écran apparaît pendant l'appel (à côté de l'appel sur les grandes fenêtres). Touchez-la pour voir l'écran en grand et prendre le contrôle ; l'appel continue dans la bulle, et toucher la bulle vous ramène. La petite image se met à jour une fois par seconde ; la vidéo ne démarre que quand vous l'ouvrez en grand.
- Dites **« arrête ça »** pour arrêter ce que le bot a lancé pendant cet appel, ou **« montre-moi »** pour voir son écran.
- Après avoir raccroché, la carte de l'appel liste ce qui a été lancé pendant l'appel, chaque élément avec un lien vers ce qu'il a fait.

### Après un appel

Un appel s'affiche dans sa discussion sous forme d'une seule carte au lieu d'une bulle par phrase :

- **De quoi il était question :** un résumé d'une à trois phrases, rédigé par le bot quelques secondes après que vous avez raccroché. Les appels de moins de 30 secondes n'en ont pas.
- **Prochaines étapes :** ce qui a été annoncé pour la suite. **Allez-y** en confie une au bot sous forme de demande de discussion normale ; le ✕ la range. Rien ne démarre tant que vous n'avez pas touché.
- **Fait pendant l'appel :** les tâches lancées par le bot et les petites choses qu'il a faites pendant que vous parliez, comme retenir un fait, programmer un rappel ou chercher une information. Touchez-en une pour l'ouvrir.
- **Transcription :** touchez **Transcription** pour lire l'appel mot pour mot dans la carte. Les longs appels s'ouvrent dans une feuille où vous pouvez chercher et copier.
- **Rappeler** rappelle le bot dans la même discussion : il se souvient donc de ce dont vous venez de parler. C'est le bouton principal quand l'appel a coupé ou que vous avez manqué l'appel du bot.
- **⋯** copie ou partage l'appel entier, ou le supprime (la carte et sa transcription).

Pendant un appel, sa carte affiche **En appel** avec la dernière phrase prononcée et **Revenir à l'appel**. Un appel manqué du bot laisse une carte expliquant pourquoi il a appelé.

Le résumé utilise un peu du petit modèle du bot, comme les suggestions de demandes dans une discussion vide. Pour le désactiver pour un bot : réglages du bot > **Voix** > **Résumer les appels**.

### Les appels écran éteint

Un appel continue comme un appel téléphonique quand vous verrouillez le téléphone ou changez d'app.

- **iPhone :** l'appel s'affiche dans la pastille verte et sur l'écran verrouillé, comme n'importe quel appel. Coupez le son ou raccrochez depuis cet endroit, ou avec les boutons de vos AirPods ou de votre casque. (En Chine continentale, où Apple ne l'autorise pas, l'appel continue quand même en arrière-plan, sans les commandes sur l'écran verrouillé.)
- **Android :** une notification d'appel affiche le bot, la durée de l'appel, **Couper le son** et **Raccrocher**. Touchez-la pour revenir à l'appel.
- **Écran verrouillé de l'iPhone et Dynamic Island :** l'appel s'y affiche aussi avec le bot, la durée et ce sur quoi travaille le bot. Sur iOS 17 et versions ultérieures, il propose **Couper le son** et **Raccrocher** ; touchez-le pour revenir à l'appel.
- **Barre des menus du Mac :** la barre des menus affiche le nom du bot et la durée de l'appel. Son menu présente l'appel en haut, avec **Couper le son**, **Raccrocher** et **Afficher l'appel**.
- **Un autre appel arrive** (un appel téléphonique, FaceTime, Siri ou une alarme) : votre appel est mis en attente. Le bot attend en silence et reprend à votre retour. Le minuteur affiche « En attente » entre-temps.
- **Débrancher le casque** fait passer l'appel sur le haut-parleur ; il ne s'arrête pas.
- **Changer de réseau** (quitter le Wi-Fi) affiche « Reconnexion » un instant, puis l'appel continue.
- **Sur le web**, l'appel continue dans un onglet en arrière-plan, et le titre de l'onglet affiche « En appel » avec la durée.
- Balayer l'app pour la fermer met fin à l'appel. Ce qui a été dit est déjà enregistré.

Un appel dans une discussion existante sait comment cette discussion s'est déroulée : le bot entend ses derniers messages (tapés ou dictés ; jusqu'à 20, environ 600 jetons, les longs étant raccourcis) avant de décrocher, pour que vous puissiez reprendre là où vous en étiez.

### L'écran d'appel

Le bot apparaît sous la forme de sa mascotte nuage Casama, animée pour l'appel. Les bots sans icône de mascotte apparaissent sous la forme du nuage Casama lavande.

- Pendant que vous parlez, il écoute : un léger sourire, des clignements, des regards et un hochement de tête.
- Pendant qu'il parle, sa bouche bouge, il rebondit un peu et son orbe pulse. Il grossit légèrement avec sa voix.
- Il s'estompe quand vous coupez le son, et devient gris si l'appel coupe.
- Sur téléphone, les appels passent par le haut-parleur. Touchez le bouton audio (**Haut-parleur**) pour passer à l'écouteur (**Téléphone**). Avec un casque Bluetooth ou filaire connecté, il les liste pour que vous choisissiez.
- **Sous-titres** affiche les dernières lignes de la conversation sous l'orbe. Désactivez-les pour ne garder que l'orbe ; le choix est mémorisé sur l'appareil.
- Avec la réduction des animations activée dans les réglages de votre système, la mascotte reste immobile.

À savoir :

- Avant d'utiliser un outil, le bot l'annonce (« Je vérifie ça »), pour que l'appel ne tombe pas dans le silence. Un outil qui prend plus de 12 secondes environ envoie son résultat dans la discussion, et le bot vous le dit.
- Chaque outil s'affiche sous forme de carte au-dessus des sous-titres, en mots simples avec son objet (« Recherche sur le web », « meilleur moment pour rempoter une fougère »). Elle tourne pendant l'exécution, affiche une coche une fois terminée, puis se replie. Les cartes qui prennent du temps comptent les secondes.
- Quand une action a besoin de votre OK, sa carte le demande sur place : touchez **Autoriser** ou **Pas maintenant** sans quitter l'appel. Le bot entend votre réponse et continue.
- Le bot garde le début de sa persona (les 1 500 premiers caractères) et un petit ensemble d'outils adaptés à la conversation : mémoire, connaissances, recherche web, notes pour vous, rappels et routines, tickets, utilisation et données de votre appareil. Chaque appel d'outil s'exécute avec les approbations habituelles du bot. Si une action a besoin de votre approbation, le bot vous le dit, et vous l'approuvez dans l'app.
- Pour les tâches plus importantes, tout ce qui demande son ordinateur, ses fichiers, le navigateur ou les apps connectées, le bot lance la tâche dans la discussion et vous le dit. Elle s'exécute en arrière-plan avec tous les outils du bot, et le résultat apparaît dans la conversation. Modifier ou supprimer une routine et surveiller les changements de quelque chose passent par le même chemin.
- Pendant un long appel, le bot garde en tête les dernières minutes : après environ cinq minutes de conversation, la partie la plus ancienne est oubliée. Tout ce qui a été dit reste enregistré dans la discussion.
- Pour permettre au bot d'utiliser en direct des outils précis d'apps connectées, comme créer une issue GitHub pendant que vous parlez, ouvrez les réglages du bot → **Voix** → **Outils pendant les appels** et cochez-les. Chaque outil ajouté accompagne chaque appel et augmente donc un peu son coût ; ne choisissez que ceux que vous utiliserez à la voix.
- Un appel sans parole d'un côté ni de l'autre pendant une minute se termine de lui-même, pour qu'un appel oublié ne continue pas de tourner. Il attend tant qu'une tâche qu'il a lancée est encore en cours.
- Un appel dure au plus une heure. Environ une minute avant, le bot vous prévient qu'il devra bientôt raccrocher ; au bout de l'heure, il dit au revoir, l'appel se ferme sans reconnexion, et le récapitulatif habituel arrive dans la discussion.
- Pour un appel payé avec les crédits de votre espace de travail (ou soumis à des quotas ou des budgets), le serveur vérifie avant le démarrage (et limite un espace de travail à 3 appels facturables ouverts en même temps), puis surveille la marge toutes les 20 secondes pendant l'appel. Environ une minute avant l'épuisement des crédits, de la limite de dépenses quotidienne ou mensuelle de l'espace de travail ou du budget quotidien du bot, le bot vous prévient ; une fois la limite atteinte, il dit brièvement au revoir en expliquant pourquoi, ferme proprement sans reconnexion et publie le récapitulatif dans la discussion. Consultez [Quand un appel en direct se termine à cause d'une limite](/guide/limits#when-a-live-call-ends-for-a-limit).
- Le bot peut aussi raccrocher : dites au revoir ou « c'est tout » et il dit au revoir et met fin à l'appel une fois qu'il a fini de parler. Une ancienne version de l'app ne le permet pas : le bot vous demande alors de toucher **Raccrocher**.
- Sur Gemini Live, **Utilisation** enregistre le coût réel de l'appel, d'après le nombre de jetons indiqué par Gemini ; les autres appels sont estimés à la minute.
- Vous pouvez l'interrompre. Quand vous commencez à parler, le bot s'arrête et écoute.
- La transcription de l'appel est enregistrée dans la conversation au fil de l'échange, tour par tour : rien n'est perdu si l'app se ferme ou plante. Si l'app disparaît en cours d'appel (fermée d'un balayage, batterie vide, plus de réseau du tout), le serveur met fin à l'appel au bout d'une minute et enregistre sa durée réelle.
- Les outils d'écran, comme cliquer sur le bureau du bot, ne sont pas proposés pendant un appel.

## Lancer un appel avec un mot de réveil

Sur ordinateur et Android, prononcez une phrase pour lancer un appel en direct avec un bot choisi.

1. Ouvrez **Réglages** → **Mot de réveil**.
2. Activez **Écouter le mot de réveil**.
3. Définissez la **Phrase** : deux ou trois mots, comme « hey casama ».
4. Choisissez **Appeler ce bot**.

La première fois, l'app télécharge un modèle open source qui tourne sur l'appareil, d'environ 18 Mo. L'écoute se fait uniquement sur votre appareil, pendant que Casama est ouvert. Rien n'est envoyé nulle part avant le début de l'appel. Le mot de réveil cesse d'écouter pendant un appel et reprend à la fin de l'appel.

## Quand un bot vous appelle

<ReelEmbed id="c3" />

Un bot peut vous appeler quand quelque chose mérite de vous interrompre et qu'en parler vaut mieux qu'un message. Votre appareil sonne comme pour un appel normal, avec le nom du bot et la raison.

| Appareil            | Comment il sonne                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | L'écran d'appel du système (CallKit), même quand l'app est fermée     |
| Android           | Un écran d'appel en plein écran, même quand l'app est fermée         |
| Ordinateur et web   | Une bannière de sonnerie par-dessus chaque écran, avec **Répondre** et **Refuser** |

Quand vous répondez, l'appel en direct s'ouvre dans la même conversation et le bot parle en premier. Les règles :

- Il sonne pendant 45 secondes. Si vous ne répondez pas, vous recevez une notification avec la raison.
- Vos heures calmes s'appliquent. Pendant les heures calmes, rien ne sonne, et vous recevez une notification avec la raison à leur fin. Consultez [Attention et notifications](/guide/attention).
- Un seul appel sonne pour vous à la fois.
- Il sonne sur tous vos appareils. Dès que vous répondez ou refusez sur l'un, les autres cessent de sonner. Un iPhone ne s'arrête que si Casama tourne en arrière-plan ; sinon, sa sonnerie s'arrête d'elle-même.
- Sur Android, **Appels sur l'écran verrouillé** apparaît dans Réglages → App quand Android a désactivé les sonneries en plein écran. Sans ce réglage, un appel s'affiche sous forme de notification ; **Répondre** dessus ouvre quand même l'appel.
- Le bot ne peut appeler que la personne pour qui il travaille.
- Les bots peuvent vous appeler au plus 3 fois par jour au total, et le même bot attend 30 minutes avant de vous rappeler. Au-delà de l'une ou l'autre limite, rien ne sonne : vous recevez une notification avec la raison, et le bot apprend pourquoi il n'a pas pu appeler.
- Une sonnerie qui n'a atteint aucun de vos appareils (aucun téléphone configuré pour les appels, et aucun ordinateur ni navigateur ouvert pour la bannière) ne compte dans aucune des deux limites. Le bot apprend que vous n'avez rien de configuré pour sonner, pour qu'il puisse le dire, et vous recevez quand même la notification d'appel manqué.
- Les sonneries et les notifications vont au compte connecté sur le téléphone. Déconnectez-vous et ce téléphone ne reçoit plus les appels de l'ancien compte ; connectez-vous avec un autre compte et il commence aussitôt à recevoir ceux du nouveau compte, sans redémarrer l'app.
- Pour empêcher complètement un bot de vous appeler, ouvrez les réglages du bot et désactivez **Peut m'appeler**. Il envoie alors une notification à la place.

Le propriétaire du serveur peut modifier les limites d'appel et de sonnerie dans la console d'administration (**Services** → **Limites d'appel**) ; consultez [Configuration](/self-hosting/configuration).

### Configuration du serveur pour faire sonner les téléphones

En auto-hébergement, les téléphones ont besoin d'identifiants de notification sur le serveur :

| Plateforme | Réglages                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (la clé `.p8`, en ligne ou chemin de fichier), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (un compte de service Firebase, en texte JSON ou chemin de fichier)                     |

`APNS_VOIP_TOPIC` vaut `ai.casama.app.voip` par défaut. Sans ces identifiants, l'ordinateur et le web sonnent quand même via la bannière tant que l'app est ouverte. Consultez [Configuration](/self-hosting/configuration).

## Limites

- Les appels en direct fonctionnent uniquement avec Gemini Live ; les autres fournisseurs de voix en temps réel ne sont pas pris en charge.
- Avec Gemini Live, utilisez un casque sur ordinateur si le bot semble s'entendre lui-même : l'annulation d'écho dépend de l'appareil.
- Le mot de réveil n'est pas disponible sur iOS ni sur le web, et sur Android il n'écoute que pendant que l'app est ouverte.
- Les bots ne peuvent pas encore appeler d'autres numéros, comme celui d'une entreprise.
- Les connexions aux fournisseurs suivent la documentation publique de chacun et ont été testées avec des substituts, pas encore avec chaque fournisseur réel.

## Voir aussi

- [Discussion](/guide/chat)
- [Attention et notifications](/guide/attention)
- [Autonomie et approbations](/guide/autonomy)
- [Utilisation et budgets](/guide/usage)
- [Limites](/guide/limits)
- [Apps de messagerie](/guide/chat-apps)
