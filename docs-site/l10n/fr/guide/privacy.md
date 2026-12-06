# Confidentialité et sécurité

Vos discussions, vos souvenirs et vos fichiers vous appartiennent. Cette page explique comment exporter vos données, supprimer votre compte, choisir combien de temps l'historique des exécutions est conservé, chiffrer le contenu de l'espace de travail et protéger votre connexion. Elle explique aussi ce que Casama n'envoie jamais à un modèle ni ailleurs.

<ReelEmbed id="g7" />

## Cartes en direct

Les cartes météo, de prix, de taux et autres cartes en direct ne demandent aux services de données publics que ce qui est recherché (un lieu arrondi à environ un kilomètre, un symbole boursier, une devise, un mot ; pour les tarifs aériens, les lieux, les dates et le nombre de voyageurs ; pour un colis, son numéro de suivi), jamais votre nom, votre compte ni votre discussion. Un suivi de prix garde le trajet et le dernier prix sur le serveur de Casama jusqu'à sa fin, et les vérifications n'envoient que le trajet. Quand une carte de tarifs indique que ses liens sont des liens d'affiliation, **Réserver** ouvre d'abord le lien du réseau d'affiliation : ce réseau voit donc le toucher avant l'ouverture du site de réservation. **Comparer sur Aviasales** fonctionne de la même façon : il ouvre le lien du réseau d'affiliation avec le trajet (lieux, dates, voyageurs et classe), puis Aviasales. Votre ville de résidence pour les cartes (**Réglages > Cartes**) est une ville, pas une adresse. Consultez [Cartes en direct](/guide/live-cards).

## Signaler ou bloquer

Si la réponse d'un bot est nuisible, appuyez longuement dessus (ou faites un clic droit sur un ordinateur) et choisissez **Signaler la réponse**. Vous pouvez aussi signaler un bot partagé avec votre équipe depuis son profil, un élément de la galerie depuis sa page, et une personne depuis **Réglages > Personnes**. Les signalements vont aux personnes qui gèrent le serveur, qui examinent chacun d'eux et peuvent retirer du contenu ou suspendre un espace de travail.

Touchez une personne dans **Réglages > Personnes** pour la **bloquer**. Les personnes bloquées ne peuvent pas vous inviter dans un espace de travail, et signaler quelqu'un le bloque aussi. Consultez et annulez les blocages dans **Réglages > Confidentialité > Personnes bloquées**.

## Exporter vos données

1. Ouvrez **Réglages** et, sous **Connexion et sécurité**, touchez **Confidentialité**.
2. Sous **Vos données**, touchez **Exporter mes données**.
3. Enregistrez ou partagez le fichier ZIP. L'app affiche **Export prêt** avec sa taille.

Depuis la CLI :

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

L'export est créé avec vos propres autorisations : il contient exactement ce que vous pouvez voir. Il contient `account.json`, `workspaces.json` et un dossier par espace de travail avec des fichiers JSON pour les bots, les conversations, les messages, les pièces jointes, les exécutions et leurs événements, les approbations, les souvenirs, les compétences, les routines, les tickets, les ordinateurs, les points de restauration, les connexions, l'utilisation, les données de facturation, les membres et le journal d'audit.

Il ne contient jamais les valeurs des secrets, les clés de modèle, les empreintes de jetons, les jetons de notification des appareils, les vecteurs de mémoire ni l'audio vocal. Les secrets et les clés n'y figurent que par leur nom.

L'export n'inclut pas ce que les bots ont créé dans la [Bibliothèque](/guide/library), comme les pages, les images et les fichiers conservés. Ouvrez-les ou téléchargez-les depuis la Bibliothèque. Pour garder une discussion, exportez-la à part en Markdown ou en JSON (`GET /v1/conversations/{id}/export`).

## Supprimer votre compte

1. Ouvrez **Réglages → Confidentialité**.
2. Sous **Zone de danger**, touchez **Supprimer mon compte**.
3. Saisissez votre adresse e-mail pour confirmer.

Votre session est fermée partout en même temps, vos appareils cessent de recevoir des notifications, et l'app affiche la date à laquelle vos données seront effacées. Depuis la CLI :

```sh
casama account delete --confirm ana@example.com
```

### Ce qui est supprimé

| Quoi | Quand |
| --- | --- |
| Vos sessions, appareils de notification et données d'appareil partagées | Immédiatement |
| Les renouvellements des forfaits que vous payez sur le web | Immédiatement (consultez [Forfaits payants](#paid-plans)) |
| Les espaces de travail dont vous êtes l'unique propriétaire, avec leurs bots, discussions et ordinateurs (y compris les instantanés des ordinateurs) | À la fin du délai de grâce |
| Votre compte | À la fin du délai de grâce |
| Votre appartenance aux espaces de travail qui ont un autre propriétaire | À la fin du délai de grâce ; l'espace de travail et ses données restent |

Le délai de grâce est fixé par le serveur avec `ACCOUNT_DELETION_GRACE_DAYS` (de 0 à 30 jours, 7 par défaut). L'écran de confirmation affiche la date exacte.

::: warning
Un espace de travail dont vous êtes l'unique propriétaire est supprimé avec votre compte, même si d'autres personnes l'utilisent. Il n'existe pas encore d'écran pour désigner quelqu'un d'autre comme propriétaire : demandez de l'aide d'abord si l'espace de travail doit être conservé.
:::

### Forfaits payants

- **Les forfaits achetés sur le web sont résiliés pour vous.** Cela concerne les espaces de travail dont vous êtes l'unique propriétaire et tout autre forfait facturé à votre adresse e-mail. Le forfait ne sera pas renouvelé, et un essai gratuit ne se transformera pas en débit. Les paiements déjà effectués ne sont pas remboursés. Un paiement encore en échec ou en attente est annulé immédiatement.
- **Les forfaits achetés sur l'App Store ou Google Play continuent d'être facturés jusqu'à ce que vous les résiliiez sur la boutique concernée.** Personne d'autre que vous ne peut les résilier. La suppression de votre compte vous indique ceux qui se renouvellent encore, avec un lien, et l'e-mail de confirmation le rappelle : [Abonnements App Store](https://apps.apple.com/account/subscriptions) ou [Abonnements Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Cette liste ne couvre que les espaces de travail dont vous êtes l'unique propriétaire : si vous avez acheté un forfait pour un espace de travail partagé, vérifiez aussi votre boutique.

Vous recevez un e-mail confirmant la suppression, avec la date à laquelle vos données seront effacées.

## Images

Les photos de profil et les images des bots sont recadrées sur votre appareil. Le serveur retire leurs métadonnées (l'appareil photo, le lieu de la prise de vue) avant de les stocker, et ne les sert qu'à une adresse qui change à chaque nouvelle image et n'est donnée qu'aux personnes qui peuvent voir le profil ou le bot. Un bot garde ses cinq dernières images et les copies non recadrées des deux plus récentes (pour **Recadrer à nouveau**) ; elles sont supprimées avec le bot. Consultez [Donner une image à votre bot](/guide/bots#give-your-bot-a-picture).

## Comptes inactifs

Un espace de travail que personne n'a utilisé depuis 30 jours se met en repos : ses routines, ses suivis, ses synchronisations programmées et ses exécutions déclenchées par e-mail se mettent en pause, et rien n'est supprimé. Il se réveille quand un membre ouvre Casama, que quelqu'un écrit au bot dans une app de messagerie connectée ou que la clé API de l'espace de travail est utilisée. Les routines reprennent à leur prochaine échéance, sans rattrapage. Un e-mail envoyé à l'adresse d'un bot compte comme une utilisation quand il vient des expéditeurs autorisés du bot et que le domaine de l'expéditeur le confirme, la même vérification qui décide si le bot répond. Un e-mail depuis l'adresse de votre propre compte compte comme une utilisation de Casama par vous. Les e-mails d'inconnus ou non confirmés ne comptent jamais ; pendant qu'un espace de travail est en repos, ils sont conservés mais ne déclenchent rien.

Deux étapes ultérieures suppriment des données. Après 6 mois sans utilisation, les fichiers enregistrés des ordinateurs de l'espace de travail sont supprimés (l'ordinateur lui-même reste et repart de zéro). Après 12 mois sans que la personne utilise Casama (24 mois si elle a déjà payé), le compte est supprimé selon la procédure normale de suppression de compte, suivie d'un délai de grâce de 7 jours pendant lequel se connecter l'annule.

Sur un serveur auto-hébergé, tout est **Désactivé** par défaut. Le propriétaire de l'instance règle chaque étape sur **Désactivé**, **Rapport** ou **Activé** dans **Admin → Vue d'ensemble → Comptes inactifs**. **Rapport** se contente de compter ce qui se passerait, et la carte affiche les chiffres. **Admin → Utilisateurs** affiche l'état de chaque compte et propose un interrupteur **Conserver**. Une étape réglée sur **Activé** n'agit que 14 jours après que le propriétaire a appuyé sur **Informer tout le monde de la règle par e-mail**. La tâche s'exécute chaque jour à 04:05 UTC.

Les espaces de travail payants, les forfaits offerts encore actifs, les crédits achetés non expirés, les comptes qui détiennent un domaine acheté via Casama, les admins de l'instance, les comptes marqués **Conserver**, les auteurs d'éléments de la galerie et les espaces de travail visés par un signalement de contenu en cours ne sont jamais touchés.

## Conservation de l'historique des exécutions

Chaque exécution conserve une chronologie d'événements : appels d'outils, sorties et erreurs. Les propriétaires et les admins de l'espace de travail choisissent combien de temps la conserver.

1. Ouvrez **Réglages → Confidentialité**.
2. Sous **Espace de travail**, réglez **Conserver l'historique des exécutions pendant** : 30, 90, 180, 365 ou 730 jours.

La valeur par défaut est de 180 jours. Les événements d'exécution plus anciens sont supprimés automatiquement chaque jour. Via l'API, vous pouvez définir n'importe quelle valeur de 7 à 3650 jours (`run_event_retention_days`).

Les e-mails envoyés à l'[adresse e-mail](/guide/bot-email) d'un bot sont stockés comme le contenu des discussions : scellés de la même façon, supprimés avec l'espace de travail et jamais utilisés pour des statistiques. Les e-mails d'inconnus expirent au bout de 30 jours. Libérer une adresse supprime ses e-mails au bout de 30 jours, et supprimer le bot, l'espace de travail ou le compte les supprime avec le reste des données.

## Chiffrer le contenu de l'espace de travail

Les propriétaires d'un espace de travail peuvent chiffrer le contenu avant qu'il soit stocké dans la base de données, avec une clé qui appartient à l'espace de travail.

1. Ouvrez **Réglages → Réglages de l'espace de travail**.
2. Sous **Chiffrer le contenu**, touchez **Activer** et confirmez.

Le statut affiche **Activation : chiffrement du contenu déjà stocké** pendant que le contenu existant est chiffré en arrière-plan, puis **Activé, avec la clé du serveur** ou **Activé, avec AWS KMS**. Le désactiver déchiffre tout de la même façon, puis supprime la clé une fois qu'elle n'est plus utilisée.

Ce qui est chiffré : les messages, les détails des événements d'exécution, les souvenirs, les résumés de conversation, les tickets et leurs commentaires, les pages (avec leurs versions) et le texte des connaissances.

Ce qui change quand il est activé :

- La recherche par mot exact ne trouve plus le texte à l'intérieur du contenu chiffré. Les titres et les noms restent trouvables, et la recherche dans la mémoire et les connaissances fonctionne toujours par le sens.
- Si l'espace de travail est supprimé, sa clé est détruite et le contenu ne peut pas être récupéré.
- Vous ne conservez ni ne copiez aucune clé. Casama crée la clé de l'espace de travail et l'enveloppe avec la clé du serveur.

Pour effectuer une rotation, touchez **Faire tourner la clé**. Cela ré-enveloppe la clé de l'espace de travail avec la clé actuelle du serveur ; le contenu reste lisible et rien n'est rechiffré.

Si vous pensez qu'une copie de la base de données a fuité, une rotation ne suffit pas : quiconque détient la copie et l'ancienne clé du serveur pourrait encore l'ouvrir. Un propriétaire peut plutôt remplacer la clé de l'espace de travail via l'API (`POST /v1/orgs/{id}/encryption/replace-key`). Le nouveau contenu utilise immédiatement la nouvelle clé, et le contenu existant y passe en arrière-plan ; tout reste lisible entre-temps. Cela remplace aussi les clés À propos de vous des membres de l'espace de travail. Sur un serveur auto-hébergé, le propriétaire de l'instance peut remplacer toutes les clés du serveur d'un coup. Il n'existe pas encore de bouton pour cela dans l'app.

::: tip Auto-hébergement
Le chiffrement nécessite `CONTENT_ENCRYPTION_KEY` (32 octets, base64) ou une clé AWS KMS sur le serveur. `install.sh` génère la clé pour les nouvelles installations et la renseigne sur les plus anciennes à sa prochaine exécution. Sans clé, le réglage indique **Non disponible : ce serveur n'a pas de clé de chiffrement configurée**. Consultez [Configuration](/self-hosting/configuration).
:::

## Connexion en deux étapes

La connexion en deux étapes demande un code à 6 chiffres issu d'une app d'authentification à chaque connexion.

1. Ouvrez **Réglages → Connexion en deux étapes**.
2. Touchez **Configurer une app d'authentification**.
3. Scannez le QR code avec une app d'authentification (comme 1Password, Google Authenticator ou Authy), ou saisissez la **Clé de configuration**.
4. Saisissez le **Code à 6 chiffres** et touchez **Vérifier**.

Vous pouvez ajouter plusieurs apps d'authentification avec **Ajouter une autre app d'authentification**, et renommer ou retirer chacune d'elles. Retirer votre seule app d'authentification désactive la connexion en deux étapes.

Après la saisie de votre mot de passe, l'app demande **Saisissez votre code** avant toute chose. La CLI demande aussi le code, ou le prend dans `casama login --code` ou la variable d'environnement `CASAMA_2FA_CODE`.

Les espaces de travail peuvent exiger la connexion en deux étapes pour les propriétaires et les admins. Consultez [Espaces de travail et équipes](/guide/workspaces#require-two-step-sign-in-for-admins).

## Clés d'accès

Une clé d'accès vous connecte avec Face ID, une empreinte digitale ou le verrouillage de votre écran, sans mot de passe ni e-mail.

1. Ouvrez **Réglages** et, sous **Connexion et sécurité**, touchez **Clés d'accès**.
2. Touchez **Ajouter une clé d'accès** et suivez les instructions de votre appareil.

Chaque téléphone, ordinateur ou gestionnaire de mots de passe garde sa propre clé d'accès. Ajoutez-en d'autres avec **Ajouter une autre clé d'accès**, et renommez ou retirez chacune d'elles.

## Verrouillage de l'app

Le verrouillage de l'app vous demande de déverrouiller Casama à l'ouverture et après une absence : quelqu'un qui tient votre téléphone déverrouillé ou s'assoit devant votre ordinateur ne peut donc pas lire vos discussions.

1. Ouvrez **Réglages** et, sous **Connexion et sécurité**, touchez **Verrouillage de l'app**.
2. Activez **Verrouiller Casama** et passez la vérification une fois.

Ce qui le déverrouille dépend de l'appareil :

| Appareil | Se déverrouille avec |
| --- | --- |
| iPhone et iPad | Face ID, Touch ID ou votre code |
| Android (9 et versions ultérieures) | Votre empreinte, votre visage ou votre verrouillage d'écran |
| Mac | Touch ID ou le mot de passe de votre Mac |
| Windows | Windows Hello |
| Linux, Android 8 et les appareils sans verrouillage d'écran | Un code PIN à 6 chiffres de votre choix |
| Web | L'une de vos [clés d'accès](#passkeys) (Casama propose d'en ajouter une) |

**Verrouiller après** fixe la durée d'absence de Casama avant qu'il redemande : **Immédiatement**, 1, 5 ou 15 minutes, ou 1 heure. Absent signifie en arrière-plan ou réduit et, sur un ordinateur, aussi derrière d'autres apps ou pendant que l'ordinateur est en veille ou que son écran est verrouillé.

Quand le verrouillage est activé :

- Le sélecteur d'apps affiche un écran neutre au lieu de vos discussions. Sur Android 13 et versions ultérieures, l'écran Récents aussi. Sur Android, vous pouvez aussi activer **Bloquer les captures d'écran**, qui exclut Casama des captures d'écran, des enregistrements d'écran et du partage d'écran.
- Votre connexion est conservée dans le trousseau de l'appareil plutôt que dans le fichier de réglages de l'app.
- Les liens, les partages et les touchers sur les notifications ouvrent toujours leur page, qui s'affiche une fois l'app déverrouillée. Les appels sonnent toujours, et l'écran de verrouillage indique quand l'un d'eux est en attente.
- L'encoche du Mac, la barre des menus et la zone de notification de Windows et Linux n'envoient rien et ne répondent à aucune demande. **Autoriser**, **Refuser** et les demandes à un bot ouvrent Casama à la place. **Arrêter** fonctionne toujours.
- Autoriser et Refuser sur l'écran verrouillé d'un téléphone et dans les notifications demandent toujours Face ID, votre code ou le verrouillage de l'écran, comme avant.
- Les [widgets](./widgets) n'affichent que des nombres, des noms de bots et des heures, et leurs boutons ouvrent Casama, sauf si vous activez **Afficher les détails dans les widgets** dans Réglages → Widgets. Un widget **Canevas** n'affiche que le nom de chaque canevas et son bot.
- Votre [montre](./apple-watch) n'affiche que des nombres et des noms de bots, pas ce que les bots ont écrit, sauf si vous activez **Afficher les détails sur la montre** dans Réglages → Montre. Une montre a sa propre clé, qui peut répondre aux demandes à risque faible ou moyen et rien au-delà ; retirez-la dans Réglages → Montre.

Si le déverrouillage est impossible (vous avez supprimé le code de l'appareil, ou saisi un mauvais PIN cinq fois), touchez **Se déconnecter** sur l'écran de verrouillage et reconnectez-vous. Se déconnecter depuis l'écran de verrouillage désactive le verrouillage sur cet appareil. Le verrouillage est propre à un compte sur un appareil : une autre personne qui se connecte sur le même appareil commence avec le verrouillage désactivé.

Le verrouillage protège Casama sur cet appareil. Il ne chiffre pas la copie hors ligne de vos discussions dans l'app, et ne remplace pas le verrouillage d'écran de votre appareil.

### Confirmer les actions risquées

Avec **Confirmer les actions risquées** activé (par défaut, avec ou sans verrouillage de l'app), Casama vous demande de déverrouiller à nouveau avant de :

- supprimer votre compte ou exporter vos données,
- créer une clé d'app d'IA, une clé Casama Link ou un lien de bot,
- ouvrir le portail de facturation ou modifier les places supplémentaires,
- faire tourner la clé de chiffrement de l'espace de travail,
- autoriser une demande à risque élevé (refuser ne demande jamais rien),
- prendre le contrôle d'un ordinateur.

Quand l'appareil n'a aucun moyen de vérification (pas de verrouillage d'écran, pas de PIN, pas de clé d'accès sur le web), ces actions se font sans vérification. Une demande à risque élevé autorisée depuis l'encoche du Mac ou la zone de notification s'ouvre dans Casama, où la vérification a lieu.

### Masquer le texte des réponses

**Masquer le texte des réponses**, sur la même page, fait que les notifications de réponse indiquent quel bot a répondu, sans ses mots. C'est le même interrupteur que dans **Réglages → Notifications**, et il s'applique à tous vos appareils.

Les espaces de travail peuvent exiger le verrouillage de l'app. Consultez [Espaces de travail et équipes](/guide/workspaces#require-the-app-lock).

## Siri et Spotlight

**Disponible dans la prochaine mise à jour de l'app.** Les apps des boutiques n'ont pas encore Siri et Spotlight.

Sur un iPhone ou un Mac, Siri peut interroger un bot, lancer une routine et dire ce qui vous attend (consultez [Discussion](/guide/chat#siri)). Sur iOS 27 et macOS 27, il peut aussi envoyer un message à un bot ou en préparer un, chercher dans Casama et ouvrir une discussion. Ce que Siri lit à voix haute quitte Casama : Siri et Apple Intelligence traitent la réponse du bot comme tout ce que dit Siri. Siri vous demande d'abord de déverrouiller l'appareil.

- Un message envoyé à la voix parvient au bot comme n'importe quel message tapé.
- Avec le verrouillage de l'app ou **Masquer le texte des réponses** activé, Siri dit quel bot a répondu, jamais ce qu'il a dit. Avec le verrouillage de l'app activé, Siri n'envoie rien : Casama s'ouvre derrière son écran de verrouillage à la place.
- **Réglages → Confidentialité → Afficher dans Spotlight et Siri** (activé par défaut) permet à Spotlight et à Siri de trouver vos bots, vos routines et vos discussions par leur nom sur cet appareil. Seuls les noms des bots, les noms des routines et les titres des discussions y figurent, jamais ce qui se dit dans une discussion. Rien n'y est ajouté tant que le verrouillage de l'app est activé : Siri ne peut alors pas trouver vos bots pour leur envoyer un message à la voix. La liste est vidée quand vous vous déconnectez, changez d'espace de travail ou désactivez l'interrupteur.

## Liens publics

Tout ce que vous partagez avec un lien public peut être ouvert par toute personne qui a le lien, sans connexion. Cela concerne les éléments de la Bibliothèque, les pages et les liens de discussion en lecture seule. Un lien de discussion public montre la discussion telle que la personne qui l'a lancée la voyait, et liste les pièces jointes par leur nom sans les servir. Une discussion qui contient les données personnelles de votre appareil ne peut pas être rendue publique.

Pour les éléments de la Bibliothèque et les discussions, rendre quelque chose public à nouveau crée un nouveau lien, et l'ancien cesse de fonctionner. Les pages publiques et les éléments de la Bibliothèque peuvent être signalés par n'importe qui. Après des signalements de trois personnes différentes, l'élément est masqué jusqu'à ce que le propriétaire de l'instance du serveur l'examine. Consultez [Partage](/guide/sharing) et la [Bibliothèque](/guide/library).

## Ce que les modèles ne voient jamais

- **Les secrets.** Les bots désignent les secrets par des valeurs de substitution comme `{{secret:NAME}}`. Casama n'insère la vraie valeur que lorsqu'une requête part vers un hôte autorisé pour ce secret, après que le modèle a écrit l'appel. Les graines de double authentification ne servent qu'à produire des codes. Les valeurs de secrets connues sont remplacées par `[secret:NAME]` avant que quoi que ce soit n'atteigne le modèle, la chronologie de l'exécution ou les journaux.
- **Les clés de modèle et les jetons de connexion.** Ils restent dans le coffre du serveur et sont utilisés par le serveur, pas par le bot.

Consultez [Autonomie, approbations et règles d'action](/guide/autonomy#untrusted-content) pour savoir comment Casama traite le contenu non fiable.

## Traçage des exécutions

Chaque exécution reçoit un identifiant de trace, affiché dans la chronologie de l'exécution avec **Copier**. Si le serveur fait tourner un collecteur OpenTelemetry, chaque exécution, étape de modèle et appel d'outil devient un span avec le modèle, le nombre de jetons, le coût, le nom de l'outil, le risque et le résultat. Les spans ne contiennent jamais les consignes, les messages, les arguments ni les résultats.

Un serveur auto-hébergé peut aussi envoyer les appels de modèle à Langfuse pour le débogage. Ils incluent l'entrée et la sortie du modèle, sans les secrets ni les clés de modèle. Les espaces de travail peuvent le refuser avec le réglage d'espace de travail `llm_tracing` via l'[API](/develop/api).

## Télémétrie et statistiques d'utilisation

- **Ping d'utilisation :** désactivé par défaut. Un serveur auto-hébergé n'envoie que son [renouvellement de licence](/self-hosting/what-goes-home), sauf si son propriétaire définit `TELEMETRY=on`. Dans ce cas, une fois par semaine, il envoie aussi un identifiant d'instance aléatoire, la version de Casama et le nombre de bots et d'utilisateurs actifs sur les 7 derniers jours. Rien d'autre. La console d'administration indique s'il est activé.
- **Statistiques produit :** sur Casama Cloud, l'app officielle et le serveur envoient des mesures d'utilisation (écrans vus, étapes franchies, cumuls d'activité quotidiens) à PostHog, et les mêmes événements (sans les cumuls par espace de travail) à Google Analytics 4, pour améliorer l'app. Google Analytics fonctionne sans identifiants publicitaires, sans Google Signals et sans personnalisation des annonces. Un seul interrupteur couvre les deux : vous pouvez le désactiver à tout moment dans **Réglages → Confidentialité → Partager les données d'utilisation**. Sur les serveurs auto-hébergés, les statistiques produit sont entièrement désactivées, sauf si le propriétaire du serveur définit explicitement `PRODUCT_ANALYTICS=on` et fournit des clés PostHog ou Google Analytics (`ANALYTICS_PROVIDERS` choisit lesquelles).
- **Qui est compté :** une personne n'est identifiée que par l'identifiant de son compte, uniquement sur Casama Cloud, et uniquement tant que son interrupteur est activé. Les admins d'un espace de travail peuvent aussi désactiver les données d'utilisation pour tout l'espace dans **Réglages → Confidentialité → Données d'utilisation de cet espace de travail**. Le travail automatisé (routines, suivis, apps de messagerie) est compté par espace de travail, jamais comme l'activité d'une personne. Supprimer votre compte supprime aussi vos statistiques.
- **Sur le serveur de quelqu'un d'autre :** l'app officielle connectée à un serveur auto-hébergé envoie des rapports de plantage et un ping anonyme par jour indiquant « l'app a été utilisée aujourd'hui ». Ni écrans, ni événements, ni identifiant de compte.
- **Rapports d'erreur :** une app envoie les rapports de plantage à un seul service à la fois : Sentry, PostHog ou, dans les apps officielles iOS, Android, Wear OS et macOS, Firebase Crashlytics (l'Apple Watch et l'extension de navigateur utilisent Sentry, PostHog étant aussi disponible dans l'extension). Le service utilisé peut changer sans mise à jour de l'app ; les rapports eux-mêmes restent identiques, sans identifiant de compte. Les rapports ne contiennent jamais le texte des messages, les consignes, les secrets, les données personnelles de l'appareil, les URL des pages du navigateur ni les adresses e-mail. Désactiver **Partager les données d'utilisation** (ou **Partager les rapports de plantage** sur votre montre ou dans l'extension de navigateur) arrête aussi les rapports de plantage et supprime les rapports Crashlytics pas encore envoyés. Les versions que vous compilez vous-même n'envoient rien, sauf si vous configurez vos propres clés.
- **Les sites web de Casama :** casama.ai, cette documentation, la galerie et la page de l'app web envoient les erreurs de script à Sentry : l'erreur, l'adresse de la page sans sa requête, et votre navigateur. Rien ne se charge tant qu'une page ne plante pas, rien n'est stocké sur votre appareil, et rien n'est envoyé quand votre navigateur envoie Do Not Track ou Global Privacy Control.

## Mesurer nos publicités

Casama fait sa publicité sur Facebook et Instagram, de Meta. Casama n'affiche jamais de publicités dans Casama. Pour savoir quelles publicités fonctionnent, le serveur de Casama Cloud informe Meta quand une personne arrivée par l'une de ces publicités rejoint la liste d'attente, crée un compte, commence à utiliser Casama, démarre un essai ou paie. Les règles complètes figurent dans la [politique de confidentialité](https://casama.ai/privacy#ads).

- **Ce que reçoit Meta :** le nom et l'heure de l'étape et, pour un paiement, son montant et sa devise. Pour une visite du site web, aussi l'identifiant de clic de la publicité (`fbclid`), l'adresse IP et le navigateur. Pour les apps iPhone, iPad et Android, l'identifiant anonyme de Meta pour l'app et des détails sur l'app et l'appareil ; sur Android, aussi le référent d'installation de Google Play et, tant que l'interrupteur est activé, l'identifiant publicitaire via le SDK de Meta ; sur iPhone et iPad, l'identifiant publicitaire via le SDK de Meta uniquement après que vous avez autorisé le suivi.
- **Le SDK de Meta** dans les apps iPhone, iPad et Android ne signale que les installations et les ouvertures de l'app.
- **L'iPhone et l'iPad demandent d'abord.** Une fois, après les premiers écrans de configuration, l'app affiche la demande de suivi d'Apple. Ce n'est qu'après **Autoriser** que le SDK de Meta s'exécute et que le serveur informe Meta de vos étapes. Après **Demander à l'app de ne pas suivre** (ou sans réponse), rien vous concernant ne part chez Meta, par aucun moyen. L'app signale quand même son installation à SKAdNetwork d'Apple, qui ne fournit que des totaux anonymes. Modifiez la réponse dans l'app Réglages (Casama → Autoriser le suivi) ; **Réglages → Confidentialité → Autoriser le suivi** dans Casama l'affiche.
- **Ce que Meta ne reçoit jamais :** les noms, les adresses e-mail (hachées ou non), les discussions, les fichiers, le contenu des bots ou des espaces de travail, les données de l'appareil, les données de santé ni les données utilisateur Google.
- **Quand rien ne part chez Meta :** dans l'EEE, au Royaume-Uni et en Suisse ; depuis l'app iPhone et iPad sans Autoriser ; depuis les apps Mac, Windows, Linux et montre et l'extension de navigateur ; depuis les serveurs auto-hébergés et les versions communautaires ; quand un navigateur envoie Global Privacy Control ou Do Not Track.
- **L'interrupteur :** **Réglages → Confidentialité → Aider à mesurer nos publicités**, activé par défaut là où la loi le permet. Désactiver **Partager les données d'utilisation** le désactive aussi, tout comme un admin qui désactive les données d'utilisation pour l'espace de travail.
- **casama.ai** ne dépose toujours aucun cookie et n'exécute aucun script publicitaire ou de suivi : il n'y a pas de Meta Pixel. Le site garde les libellés avec lesquels une visite est arrivée (`utm_*`, `fbclid`) et le nom d'hôte du site référent dans le stockage de session de l'onglet, et les transmet quand vous rejoignez la liste d'attente ou ouvrez l'app.

## Limites

- L'app n'a pas d'écran pour modifier les rôles des membres : désigner quelqu'un d'autre comme propriétaire avant de supprimer votre compte n'est donc pas encore possible dans l'app.
- Une suppression ne peut pas être annulée depuis l'app une fois demandée.
- Le refus de `llm_tracing` n'a pas d'interrupteur dans l'app.

## Prévention des abus de l'offre gratuite

Casama Cloud conserve des empreintes à clé des adresses e-mail normalisées, des domaines e-mail personnalisés, des identifiants d'installation de l'app et des identifiants de compte OAuth, pour empêcher les demandes répétées d'avantages gratuits et l'auto-parrainage. Il conserve les adresses IP et les préfixes réseau hachés jusqu'à 30 jours. Les empreintes de demande peuvent survivre à la suppression du compte pour empêcher les demandes en double. Les serveurs auto-hébergés n'effectuent pas ces vérifications propres au Cloud.

## Questions sur vos données

Écrivez à [privacy@casama.ai](mailto:privacy@casama.ai) pour toute question ou demande de confidentialité concernant les données détenues par Casama Cloud. Sur un serveur auto-hébergé, adressez-vous à la personne qui le gère.

## Voir aussi

- [Espaces de travail et équipes](/guide/workspaces)
- [Autonomie, approbations et règles d'action](/guide/autonomy)
- [Mémoire](/guide/memory)
- [Configuration de l'auto-hébergement](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
