# Apps de messagerie

Les apps de messagerie permettent de joindre un bot depuis les outils de messagerie qu'on utilise déjà : Telegram, l'e-mail, les SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams et Discord. Le bot répond dans le même fil, et chaque conversation apparaît aussi dans l'app Casama. Linear et Jira fonctionnent de la même façon : assignez un ticket au bot et il répond par un commentaire (voir [Confier un ticket Linear ou Jira à un bot](#give-a-bot-a-linear-or-jira-issue)).

## Le bot Telegram de Casama

Sur Casama Cloud, vous n'avez pas besoin de votre propre bot Telegram. Casama en fait tourner un pour tout le monde, et vous le connectez d'un seul toucher :

1. Ouvrez **Réglages** → **Apps de messagerie** → **Connecter Telegram**, ou ouvrez un bot, puis **Profil du bot** → **Avancé** → **Apps de messagerie** → **Utiliser le bot Telegram de Casama**.
2. Telegram s'ouvre. Appuyez sur **Démarrer**. Faites-le sur votre propre compte Telegram : le lien vous associe le compte Telegram qui l'ouvre, quel qu'il soit.
3. L'app affiche **Telegram est connecté**.

Ou commencez dans Telegram : envoyez à [@casama_ai_bot](https://t.me/casama_ai_bot) l'e-mail de votre compte Casama. Casama envoie un lien à cette adresse ; ouvrez-le et touchez **Connecter** dans les 15 minutes. Le bot donne la même réponse, que l'adresse ait un compte ou non.

### Nouveau sur Casama ?

Vous pouvez vous inscrire depuis Telegram. Pas besoin de l'app au préalable.

1. Écrivez à [@casama_ai_bot](https://t.me/casama_ai_bot) et envoyez votre adresse e-mail.
2. Le bot indique qu'il vient d'envoyer un lien à votre adresse. Le lien relie ce compte Telegram à votre compte Casama, ou en crée un si vous êtes nouveau, et fonctionne pendant 15 minutes. Le bot répond la même chose, que l'adresse ait un compte ou non.
3. Ouvrez le lien dans l'e-mail. Si vous êtes nouveau, la page montre ce qui va se passer. Touchez **Configurer mon compte**.
4. Casama crée votre compte, un premier espace de travail (« Espace d'Ana ») et un premier bot appelé Casama, puis vous associe ce compte Telegram. Commencez à discuter dans Telegram tout de suite.

Ouvrir le lien seul ne change rien : un scanner de courrier ne peut donc rien configurer. Pour utiliser les apps plus tard, connectez-vous avec la même adresse e-mail ([casama.ai/download](https://casama.ai/download)).

Tant que la liste d'attente de Casama Cloud est active, toucher le lien sans invitation inscrit plutôt votre adresse sur la [liste d'attente](/guide/getting-an-invite). Le bot vous le dit : « Vous êtes sur la liste d'attente de Casama. » Quand vous êtes admis, il vous écrit dans Telegram. Renvoyez votre e-mail, et il configure votre compte.

Vous avez un code d'invitation ? Envoyez-le au bot dans un message (le code à 6 caractères d'une personne qui vous invite, un code comme SHOWHN-DEC8, ou un code à usage unique `XXXX-XXXX`), ou ouvrez un lien `t.me/casama_ai_bot?start=CODE`. Le bot répond « Code d'invitation accepté ». Envoyez ensuite votre e-mail. Le code est conservé un jour. Un code expiré vous place quand même vers le début de la liste d'attente.

Vous pouvez demander 3 e-mails par heure depuis un même compte Telegram et 3 par jour pour une même adresse. Les adresses e-mail jetables ne reçoivent rien.

Ensuite :

- Vos messages vont dans votre discussion **Général** avec le bot, la même que dans l'app : vous pouvez donc continuer à l'un ou l'autre endroit. Les réponses ne repartent vers Telegram que pour les messages envoyés depuis Telegram.
- Des boutons **Approuver** et **Refuser** apparaissent dans Telegram quand le bot a besoin de votre accord. Les exécutions lancées depuis Telegram demandent toujours comme d'habitude, même quand l'espace de travail a l'accès complet activé.
- Les photos, les fichiers et les messages vocaux fonctionnent dans les deux sens.
- Avec plusieurs bots, commencez un message par **@Nom** pour l'envoyer une fois à un autre bot, ou envoyez **/bots** pour changer de bot. Chaque réponse commence alors par le nom du bot.
- **/stop** arrête ce que fait le bot. **/help** liste les commandes. **/disconnect** (ou **Réglages** → **Apps de messagerie** → **Déconnecter Telegram**) le déconnecte ; votre historique de discussion reste.
- Un compte Telegram appartient à un seul compte Casama. Le reconnecter depuis un autre compte ou espace de travail le déplace.
- Les personnes qui ne se sont pas connectées reçoivent une courte note expliquant comment se connecter ou s'inscrire, et rien d'autre.

Les serveurs auto-hébergés peuvent faire tourner leur propre bot partagé, avec le même parcours d'inscription selon les règles du serveur (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` ; `DISABLE_SIGNUP` le désactive). Créez un bot avec @BotFather et définissez `TELEGRAM_HOSTED_BOT_TOKEN` et `TELEGRAM_HOSTED_WEBHOOK_SECRET` (n'importe quelle chaîne aléatoire de 16 caractères ou plus). Sans eux, connectez votre propre bot, bot par bot, comme ci-dessous.

## Écrire à Casama : get@casama.app

Sur Casama Cloud, vous pouvez aussi commencer par e-mail. Écrivez à **get@casama.app** à propos de n'importe quoi, depuis n'importe quelle app de messagerie. Il n'y a rien à installer.

1. Casama répond une fois, dans le même fil, avec un bouton **Configurer mon compte**.
2. Touchez-le, puis touchez **Configurer mon compte** sur la page qui s'ouvre. Casama crée votre compte, un premier espace de travail et un bot appelé Casama, puis répond à l'e-mail que vous avez envoyé.
3. Ensuite, écrivez simplement à get@casama.app quand vous voulez. Les e-mails envoyés depuis votre adresse vont dans votre discussion Général avec Casama, la même que dans l'app, et la réponse revient par e-mail. Les fichiers que vous joignez suivent, et les fichiers que crée le bot sont joints à sa réponse.

Vous avez déjà un compte Casama ? Écrivez depuis son adresse e-mail. Casama répond alors avec un bouton **Connecter** ; touchez-le une fois, et cette adresse est connectée.

- **Un autre bot :** commencez l'objet ou la première ligne par son nom, comme `@Max what's on today?`.
- **Approbations :** quand un bot a besoin de votre accord, la demande attend dans l'app. Répondre « oui » par e-mail n'approuve rien.
- **Qui reçoit une réponse :** Casama ne répond qu'aux e-mails dont le domaine d'envoi le confirme (SPF, DKIM ou DMARC), jamais aux réponses automatiques ni aux listes de diffusion, et envoie au plus un e-mail de configuration par jour (trois par semaine) à une adresse. Personne ne peut faire écrire Casama à une adresse qu'il s'est contenté de saisir.
- **Liste d'attente :** tant que la liste d'attente de Casama Cloud est active, le toucher inscrit une nouvelle adresse sur la liste d'attente. Casama lui envoie un nouveau lien quand vous êtes admis. Mettez un code d'invitation dans l'objet de votre premier e-mail pour passer devant.
- **Arrêter :** répondez `stop` à n'importe quel e-mail de Casama, ou écrivez au support pour déconnecter l'adresse.

Les serveurs auto-hébergés avec un service de courrier hébergé peuvent proposer la même chose : définissez `EMAIL_SIGNUP_NAME` (par exemple `get`) et éventuellement `EMAIL_SIGNUP_DAILY_MAX` (e-mails de configuration par jour, 300 par défaut).

## WhatsApp (agent personnel)

Connectez votre propre compte WhatsApp à un bot grâce à la fonction native **Agents tiers** de WhatsApp ([Aide WhatsApp](https://faq.whatsapp.com/1022679690578731/)). Aucun compte Meta Business, identifiant de numéro de téléphone ni URL de webhook publique n'est nécessaire :

1. Dans WhatsApp, allez dans **Paramètres** → **Agents** → **Ajouter un agent**, donnez-lui un nom (et une photo, si vous le souhaitez), puis touchez **Ajouter**. *(Disponible dans les pays pris en charge ; jusqu'à 5 agents par compte WhatsApp.)*
2. Ouvrez la discussion du nouvel agent, touchez **Infos sur la discussion** → **Clé API**, puis copiez la clé.
3. Dans Casama, ouvrez le bot → **Profil du bot** → **Avancé** → **Apps de messagerie** → **Connecter WhatsApp**, collez la clé API, puis touchez **Connecter WhatsApp**.
4. Envoyez un message à votre nouvel agent dans WhatsApp.

Ensuite :

- Vous seul pouvez écrire à votre agent (discussion en tête-à-tête, pas de groupes). Vos messages arrivent dans la discussion **Général** du bot, et les réponses ne repartent vers WhatsApp que pour les messages envoyés depuis WhatsApp.
- Les photos, l'audio, les vidéos et les documents fonctionnent dans les deux sens (jusqu'à 5 Mo pour les images, 16 Mo pour les autres fichiers).
- Quand une étape a besoin de votre approbation, Casama vous envoie une notification push et un court message dans WhatsApp pour que vous puissiez l'examiner dans l'app.
- Si vous régénérez la clé dans WhatsApp ou réinstallez WhatsApp, ouvrez le canal WhatsApp dans **Apps de messagerie** et touchez **Mettre à jour la clé API**.
- **Note de confidentialité :** les discussions avec des agents tiers sont gérées par Meta au nom de l'agent et ne sont pas chiffrées de bout en bout.

Besoin plutôt d'un numéro professionnel pour plusieurs clients ? Touchez **+** dans **Apps de messagerie**, choisissez **WhatsApp**, puis passez à **Business Cloud API (webhook)**.

## Casama dans Messenger

Sur Casama Cloud, vous pouvez aussi écrire à la page Facebook de Casama dans Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama indique qu'il est un assistant IA et vous demande votre adresse e-mail.

1. Envoyez votre adresse e-mail dans la discussion. Casama vous envoie un lien valable 15 minutes : **Configurer mon compte** pour une nouvelle adresse, **Connecter** pour une adresse qui a déjà un compte. La réponse dans la discussion est la même dans les deux cas.
2. Touchez le bouton sur la page qu'ouvre le lien. Casama crée le compte si nécessaire et connecte votre compte Messenger.
3. Vos messages vont ensuite dans votre discussion Général avec votre bot, et ses réponses reviennent dans Messenger. Les photos et les fichiers fonctionnent dans les deux sens.

- Commencez un message par **@Nom** pour l'envoyer une fois à un autre bot.
- Les approbations attendent dans l'app. Envoyez **stop** ou **disconnect** pour vous déconnecter.
- Messenger ne permet à une page de répondre que dans les 24 heures suivant votre dernier message : les points réguliers et les alertes ne sont donc pas envoyés sur Messenger.
- Un compte Messenger appartient à un seul compte Casama. Le connecter depuis un autre compte le déplace.

Les serveurs auto-hébergés peuvent faire tourner leur propre bot de page : créez une app Meta avec le produit Messenger, connectez une page, et définissez `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` et `MESSENGER_HOSTED_VERIFY_TOKEN` (n'importe quelle chaîne aléatoire de 16 caractères ou plus). Faites pointer le webhook de l'app vers `https://<your server>/hooks/messenger/hosted` avec ce jeton de vérification, abonné à `messages` et `messaging_postbacks`.

## Comment ça marche

- Chaque app de messagerie est connectée à un seul bot.
- Un bot ne répond qu'aux personnes de la liste **Expéditeurs autorisés** de l'app de messagerie. Les messages de toute autre personne ne reçoivent pas de réponse et sont consignés dans l'**Activité** de l'app de messagerie avec la mention « Ignoré : absent de la liste autorisée ».
- Chaque fil externe devient une conversation Casama, intitulée avec l'app et l'expéditeur ou l'objet, comme « Telegram : Ana ». Les messages suivants de ce fil poursuivent la même conversation.
- Chaque message parvient au bot précédé de sa provenance, comme `(Telegram, from Ana)`, et lance une exécution. Quand le bot dit quelque chose avant de commencer à travailler (« Je m'en occupe, je recadre. »), cette ligne part aussitôt dans le fil ; à la fin de l'exécution, sa réponse finale suit. Les fils d'e-mails font exception : l'e-mail ne reçoit que la réponse finale complète (avec les fichiers joints), plus un court e-mail « je m'en occupe » si une tâche dure plus de 60 secondes.
- Si une app livre deux fois le même message (Slack réessaie au bout de quelques secondes, par exemple), le bot n'y répond qu'une fois.
- La conversation appartient à la personne qui a connecté l'app de messagerie, et les exécutions agissent pour elle. Cette personne voit ces discussions dans l'app.

## Connecter une app de messagerie

Vous devez gérer le bot pour connecter une app de messagerie.

1. Ouvrez le bot, puis **Profil du bot** → **Avancé** → **Apps de messagerie**.
2. Touchez **Connecter une app de messagerie**.
3. Choisissez l'**App** et donnez un **Nom** à la connexion.
4. Collez les identifiants depuis les réglages développeur de l'app (voir le tableau ci-dessous). Ils sont stockés chiffrés et ne sont plus jamais affichés.
5. Sous **Expéditeurs autorisés**, ajoutez-en un par ligne : des adresses e-mail (ou `*@example.com` pour tout un domaine), des numéros de téléphone ou des identifiants d'utilisateur. Vous pouvez laisser la liste vide et ajouter des personnes plus tard ; d'ici là, le bot ne répond à personne.
6. Touchez **Ajouter**.
7. Casama affiche l'**Adresse du webhook**. Collez-la dans les réglages de webhook de l'app. Telegram fait exception : Casama configure son webhook pour vous.

| App       | Ce que vous collez                                                                  | Où va le webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Jeton du bot** fourni par @BotFather                                                   | Défini automatiquement                                          |
| E-mail     | **Adresse e-mail**, **Clé API** Resend, et le **Secret de signature** du webhook     | Un webhook entrant Resend pour les e-mails reçus                |
| SMS       | **Numéro de téléphone**, **SID du compte** et **Jeton d'authentification** Twilio                     | Le webhook des messages entrants du numéro dans Twilio            |
| Slack     | **Jeton du bot** et **Secret de signature**                                            | L'URL de requête des Event Subscriptions, abonnée à `message.im`, `app_mention`, `reaction_added` et `reaction_removed` |
| WhatsApp  | **ID du numéro de téléphone**, **Jeton d'accès** et **Secret de l'app** issus de la Cloud API      | L'URL de rappel du webhook Meta, avec le **Jeton de vérification**       |
| Messenger | **Jeton d'accès de la page** et **Secret de l'app**                                        | L'URL de rappel du webhook Meta, avec le **Jeton de vérification**       |
| Feishu    | **ID de l'app**, **Secret de l'app**, **Clé de chiffrement** et **Jeton de vérification**          | L'URL de requête de l'abonnement aux événements de l'app                   |
| iMessage  | Rien ; choisissez votre **Mac**                                                      | Aucun                                                       |
| Microsoft Teams | L'**ID de l'app** du bot Azure et son secret client (**Secret de l'app**)             | Le point de terminaison de messagerie du bot Azure                         |
| Discord   | **ID de l'app** (identifiant de l'application), **Clé publique** et **Jeton du bot**                   | L'Interactions Endpoint URL de l'application                |
| Linear    | **L'identifiant utilisateur du bot dans le suivi**, une **Clé API** et le **Secret de signature** du webhook | Un webhook Linear pour les tickets et les commentaires           |
| Jira      | **Adresse du site (https://…)**, **E-mail du compte**, **L'identifiant utilisateur du bot dans le suivi**, une **Clé API** (jeton d'API) et le **Secret de signature** du webhook | Un webhook Jira pour la création de ticket, la mise à jour de ticket et la création de commentaire |

Pour WhatsApp et Messenger, Casama génère un **Jeton de vérification** pour la configuration de Meta et ne l'affiche qu'une fois, juste après la connexion. Copiez-le à ce moment-là.

Les requêtes de chaque app sont vérifiées avant toute action : le jeton secret de Telegram, la signature de type Svix sur l'e-mail, la signature de Twilio sur les SMS, les requêtes signées de Slack, le `X-Hub-Signature-256` de Meta, la signature des requêtes de Feishu, le jeton signé de Microsoft sur Teams, la signature Ed25519 de Discord, `Linear-Signature` et le `X-Hub-Signature` de Jira. Une requête qui échoue à la vérification est refusée. Feishu doit avoir une clé de chiffrement définie ; Casama déchiffre ses messages.

::: tip
Vous ne savez pas à quoi ressemble l'identifiant d'un expéditeur ? Connectez l'app avec **Expéditeurs autorisés** vide, puis demandez à la personne d'écrire au bot. Le message apparaît dans **Activité** comme ignoré, avec son identifiant. Touchez **Autoriser** dessus pour l'ajouter aux **Expéditeurs autorisés**.
:::

## Expéditeurs autorisés

La correspondance est exacte et ignore la casse. `*@example.com` correspond à n'importe quelle adresse e-mail de ce domaine.

| App       | Utiliser                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | L'identifiant utilisateur Telegram numérique de la personne                                  |
| E-mail     | Son adresse e-mail, ou `*@example.com`                                |
| SMS       | Son numéro de téléphone au format international, comme `+13125550123`     |
| Slack     | Son identifiant utilisateur Slack                                                    |
| WhatsApp  | Son numéro WhatsApp tel que Meta l'envoie : chiffres uniquement, sans `+`            |
| Messenger | Son identifiant d'expéditeur propre à la page                                            |
| Feishu    | Son open id                                                          |
| iMessage  | Le numéro de téléphone ou l'adresse e-mail depuis lequel la personne écrit                    |
| Microsoft Teams | Son identifiant d'objet Microsoft Entra                                  |
| Discord   | Son identifiant utilisateur Discord                                                  |
| Linear    | Son identifiant utilisateur Linear                                                   |
| Jira      | Son identifiant de compte Atlassian                                             |

Pour modifier la liste plus tard, touchez l'app de messagerie sur l'écran **Apps de messagerie**, modifiez **Expéditeurs autorisés** et touchez **Enregistrer**.

Avec une app de messagerie e-mail utilisant votre propre adresse, les expéditeurs autorisés sont comparés à la ligne De. Le webhook de Resend ne transmet aucun résultat de vérification de l'expéditeur : Casama lit donc les résultats que son API d'e-mails reçus indique lorsqu'il récupère le corps du message, et le bot signale dans Activité quand le domaine de l'expéditeur n'a pas pu être confirmé. L'[adresse hébergée](/guide/bot-email) d'un bot refuse les e-mails non confirmés au lieu de simplement les signaler.

## Fils et réponses

| App       | Une conversation par                                         | Comment la réponse est renvoyée                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Discussion, ou chaque sujet dans un groupe avec sujets                   | Un message dans la même discussion, dans le même sujet |
| E-mail     | Expéditeur plus objet (`Re:` et `Fwd:` sont ignorés)           | Un e-mail de réponse avec `Re:` et des en-têtes de fil |
| SMS       | Numéro de téléphone                                                 | Un SMS                                |
| Slack     | Fil Slack                                                 | Une réponse dans ce fil                        |
| WhatsApp  | Numéro de téléphone                                                 | Un message WhatsApp                            |
| Messenger | Expéditeur                                                       | Un message Messenger                           |
| Feishu    | Discussion                                                         | Un message dans la même discussion                    |
| iMessage  | Identifiant                                                       | Un iMessage depuis votre Mac                     |
| Microsoft Teams | Discussion Teams ou conversation de canal                     | Une réponse dans la même conversation              |
| Discord   | Canal                                                      | Une réponse à la commande `/ask`, ou un message dans le canal après 15 minutes |
| Linear    | Ticket                                                        | Un commentaire sur le ticket                        |
| Jira      | Ticket                                                        | Un commentaire sur le ticket                        |

Les réponses sont envoyées dans le format propre à chaque app, pour que le gras, les liens, les listes et le code s'affichent correctement au lieu de `**` et `#` bruts : Telegram et l'e-mail reçoivent du texte enrichi, Slack et WhatsApp leurs propres marques, Jira son format de document, et les SMS, iMessage, Messenger et Feishu du texte brut propre avec les liens écrits sous la forme « texte (url) ». Discord, Teams et Linear affichent le Markdown tel quel. Les tableaux deviennent du texte aligné quand l'app n'en gère pas.

Pendant que le bot travaille, Telegram et Messenger indiquent qu'il est en train d'écrire. Dans Telegram, une réaction 👀 sur votre message montre qu'il est bien arrivé (Slack a la même chose avec une réaction yeux).

Les réponses longues sont envoyées en plusieurs parties, coupées à un paragraphe, une ligne, une phrase ou un mot, pour que rien ne soit tronqué. Chaque partie respecte la limite de l'app : 1 600 caractères pour les SMS, 2 000 pour Messenger et Discord, 4 096 pour Telegram et WhatsApp, 10 000 pour Feishu, 25 000 pour Teams, 39 000 pour Slack, 30 000 pour Jira et 50 000 pour Linear.

## Fichiers, photos et messages vocaux

Les fichiers circulent dans les deux sens, comme dans l'app Casama.

- **Depuis le bot :** les images, vidéos, fichiers audio et fichiers qu'une réponse contient arrivent dans la discussion après le texte, sous forme de photos, de vidéos et de documents quand l'app les prend en charge. Cela couvre les médias que crée le bot et les fichiers de son ordinateur vers lesquels pointe la réponse. Avec un seul fichier et une réponse courte, le texte sert de légende au fichier. Une réponse envoie jusqu'à 10 fichiers.
- **Quand une app ne peut pas accepter un fichier** (trop gros, d'un type refusé, ou plus de 10), le bot envoie à la place un lien vers celui-ci, avec son nom et sa taille. Les SMS envoient les images jusqu'à 5 Mo par MMS et tout le reste sous forme de lien. Teams affiche les images jusqu'à 1 Mo dans la discussion et envoie les autres fichiers sous forme de liens.
- **Vers le bot :** les photos, fichiers et messages vocaux que les gens envoient sont enregistrés comme des pièces jointes dans l'app, pour que le bot puisse regarder une image ou lire un PDF. Chaque fichier peut faire jusqu'à 25 Mo (la limite propre de Telegram pour les bots est de 20 Mo), jusqu'à 10 par message, et ils comptent dans le quota quotidien de pièces jointes (300 fichiers et 1 Go) de la personne qui a connecté l'app de messagerie. Un fichier qui ne peut pas passer parvient quand même au bot sous forme de note indiquant de quel fichier il s'agit et pourquoi. Les stickers, les positions et les contacts ne sont pas encore transmis.
- **Les messages vocaux** sont aussi convertis en texte quand l'espace de travail peut transcrire, pour que le bot réponde à ce qui a été dit.
- **Sur Discord**, ajoutez à la commande slash une option de pièce jointe facultative pour envoyer un fichier au bot.

Le bot sait dans quelle app de messagerie il se trouve, et que ses fichiers y sont livrés.

**À propos des liens :** un lien de fichier fonctionne pour toute personne qui l'a, sans connexion, pendant 7 jours. Il ne va jamais que dans la discussion pour laquelle il a été créé. Supprimer le fichier dans Casama désactive ses liens.

Si une réponse ne peut pas être envoyée, l'erreur s'affiche sur l'app de messagerie dans la liste et dans son **Activité**.

## Réactions

Les réactions fonctionnent dans les deux sens dans Telegram, Slack et WhatsApp :

- **Entrantes :** quand une personne de la liste autorisée réagit à un message dans l'app de messagerie, la réaction s'affiche sur ce message dans la discussion Casama, sous son nom dans l'app de messagerie. Le bot la voit la prochaine fois qu'il travaille dans la discussion. La retirer là-bas la retire dans Casama. Les réactions aux messages envoyés avant l'arrivée de cette fonction ne sont pas associées.
- **Sortantes :** quand le bot réagit à un message, la réaction est ajoutée au même message dans l'app de messagerie. Telegram n'autorise que son propre jeu d'emoji de réaction : 😂 est envoyé comme 🤣 et 😮 comme 😱, et un emoji sans équivalent proche n'y est pas envoyé (il s'affiche quand même dans Casama).

Remarques pour chaque app :

- **Telegram :** dans les groupes, les réactions ne parviennent au bot que s'il est administrateur. Les apps de messagerie connectées avant l'arrivée des réactions sont mises à jour à l'arrivée du message suivant.
- **Slack :** votre propre app Slack a besoin du scope `reactions:read` et des événements de bot `reaction_added` et `reaction_removed`. L'app Slack de Casama les demande ; les espaces de travail qui l'ont installée avant doivent la réinstaller.
- **WhatsApp :** les réactions arrivent sous forme de messages de réaction WhatsApp ; rien à configurer.

Discord, Messenger, Teams, Feishu, iMessage, l'e-mail, les SMS, Linear et Jira ne transmettent pas les réactions.

## Les bots qui écrivent en premier

Un bot peut envoyer un nouveau message via l'une de ses apps de messagerie, par exemple pour vous dire qu'une longue tâche est terminée. Il ne peut écrire qu'aux personnes de la liste autorisée de cette app de messagerie, et l'envoi est une action à haut risque : avec l'autonomie par défaut, il vous demande donc d'abord. Voir [Autonomie et approbations](/guide/autonomy).

## Les routines sur les messages

Une routine peut démarrer quand un message correspondant arrive. Filtrez par app de messagerie, expéditeur (`*@example.com` fonctionne), objet ou texte du message. Sans filtre d'expéditeur, une routine n'entend que les personnes de la liste autorisée de l'app de messagerie. Avec un filtre, elle entend aussi cet expéditeur même s'il n'est pas sur la liste : par exemple, une routine peut classer chaque facture qu'un fournisseur envoie par e-mail, sans que ce fournisseur puisse discuter avec le bot. Un message qui lance une routine ne reçoit pas de réponse en plus. Dans la feuille de routine, choisissez **Messages**. Voir [Routines](/guide/routines).

## Les approbations dans la discussion

Quand une exécution lancée depuis Telegram, Slack ou Discord a besoin de votre approbation, la demande est aussi publiée dans la discussion avec des boutons **Approuver** et **Refuser**. Seules les personnes de la liste autorisée de l'app de messagerie peuvent les utiliser ; la décision est attribuée à la personne qui a connecté l'app de messagerie, et les boutons sont remplacés par le nom de la personne qui a approuvé ou refusé. La notification habituelle et la carte dans l'app fonctionnent toujours. Dans Telegram, il n'y a rien à configurer : Casama demande lui-même à Telegram les appuis sur les boutons. Dans Discord, les appuis arrivent à la même Interactions Endpoint URL que les commandes.

## Slack

Dans Slack, on peut écrire directement au bot ou le @mentionner dans un canal. La mention est retirée avant que le bot lise le message. Une réaction yeux sur le message montre qu'il est bien arrivé.

Quand une exécution lancée depuis un fil Slack a besoin de votre approbation, la demande est aussi publiée dans ce fil avec des boutons **Approuver** et **Refuser**. Seules les personnes de la liste autorisée de l'app de messagerie peuvent les utiliser ; la décision est attribuée à la personne qui a connecté l'app de messagerie, et le message indique ensuite qui a approuvé ou refusé. La notification habituelle et la carte dans l'app fonctionnent toujours. Si vous décidez plutôt dans l'app Casama (ou si la demande expire), le fil reçoit une ligne qui l'indique, comme « Approuvé dans Casama par Oliver. » Les étapes à haut risque n'ont jamais de boutons dans une app de messagerie : elles se décident dans Casama.

Les apps de messagerie ne peuvent pas afficher les cartes qu'un bot dessine dans l'app Casama. Quand la réponse d'un bot en contient une, l'app de messagerie reçoit son texte à la place : la question, des options numérotées par lettre, et ce qu'il faut répondre.

Pour utiliser les boutons avec votre propre app Slack, activez **Interactivity** dans les réglages de l'app Slack et définissez son URL de requête sur l'**Adresse du webhook** suivie de `/interact`. Donnez au jeton du bot les scopes `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` et `reactions:write`, et abonnez-vous aux événements de bot `app_mention`, `message.im`, `reaction_added` et `reaction_removed`.

### Installer l'app Slack de Casama

Un serveur peut faire tourner sa propre app Slack, pour que les gens connectent Slack en un clic au lieu de coller un jeton de bot. La personne qui gère le serveur enregistre l'app Slack et définit `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` et `SLACK_SIGNING_SECRET`. Les adresses de l'app Slack sont, sur l'adresse publique de l'API du serveur :

| Réglage Slack              | Adresse                |
| -------------------------- | ---------------------- |
| URL de redirection OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| URL de requête Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` renvoie l'adresse de connexion de Slack. Après votre approbation dans Slack, l'app de messagerie est créée pour ce bot, avec vous sur sa liste autorisée. Chaque espace de travail Slack communique avec un seul bot Casama via l'app du serveur ; l'installer de nouveau pour un autre de vos bots l'y déplace. Si l'espace de travail communique déjà avec le bot de quelqu'un d'autre (un autre compte, ou un collègue), l'installation est refusée et rien ne change : cette personne doit d'abord retirer Slack des apps de messagerie de son bot. Sans ces réglages, la requête répond que le serveur n'a pas d'app Slack, et vous connectez votre propre app Slack avec un jeton de bot comme ci-dessus. Dans l'app, c'est **Ajouter à Slack** en haut des **Apps de messagerie** d'un bot. Un manifeste d'app Slack prêt à l'emploi se trouve dans `infra/slack/` dans le dépôt.

Au début, vous seul pouvez parler au bot. Ajoutez les identifiants utilisateur Slack de vos collègues à la liste autorisée, ou ouvrez l'app de messagerie et activez **Toute personne de cet espace de travail Slack** : tout le monde dans cet espace de travail Slack peut alors lui parler, mais pas les invités d'autres espaces de travail dans un canal partagé (Slack Connect). Les boutons d'approbation ne fonctionnent toujours que pour les personnes de la liste autorisée.

## Microsoft Teams

Les gens écrivent au bot dans les discussions et les canaux Teams. Dans un canal, @mentionnez-le ; la mention est retirée avant que le bot lise le message.

1. Dans Azure, créez un bot Azure et un secret client pour celui-ci.
2. Dans Casama, connectez **Microsoft Teams** avec l'**ID de l'app** du bot et le secret client comme **Secret de l'app**.
3. Collez l'**Adresse du webhook** comme point de terminaison de messagerie du bot Azure, et ajoutez le canal Teams au bot Azure.

## Discord

### Le bot Discord de Casama

Sur Casama Cloud, vous n'avez pas besoin de votre propre application Discord. Casama en fait tourner une pour tout le monde.

1. Ouvrez **Réglages** → **Apps de messagerie** → **Connecter Discord**, ou les **Apps de messagerie** d'un bot → **Utiliser le bot Discord de Casama**.
2. La connexion Discord s'ouvre dans votre navigateur. Autorisez Casama. Cela ajoute les commandes de Casama à votre compte Discord ; cela n'ajoute le bot à aucun serveur.
3. Le bot Casama vous envoie un message privé. Répondez-y comme vous le feriez à une personne.

Ou commencez dans Discord : ajoutez Casama à votre compte Discord avec son [lien d'installation](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (ou **Add App** sur le profil du bot Casama), puis envoyez au bot l'e-mail de votre compte Casama, en message privé ou comme question de `/ask`. Casama envoie un lien à cette adresse ; ouvrez-le et touchez **Connecter** dans les 15 minutes. Le bot donne la même réponse, que l'adresse ait un compte ou non.

#### Nouveau sur Casama ?

Vous pouvez vous inscrire depuis Discord sans l'app. Envoyez votre adresse e-mail au bot Casama de la même façon. Le lien que Casama vous envoie par e-mail configure votre compte : touchez **Configurer mon compte**, et Casama crée votre compte, un premier espace de travail et un premier bot appelé Casama, puis vous associe ce compte Discord. Tant que la liste d'attente de Casama Cloud est active, le lien sans invitation ajoute votre adresse à la [liste d'attente](https://casama.ai/waitlist) ; Casama vous écrit quand vous êtes admis, et vous renvoyez alors votre e-mail au bot. Le bot envoie au plus 3 e-mails par heure à un même compte Discord et 3 par jour à une même adresse, et aucun aux adresses jetables.

Vos messages vont dans votre discussion **Général**, la même que dans l'app. Vous pouvez aussi utiliser **/ask** n'importe où dans Discord (un serveur, un autre message privé) : vous seul voyez la réponse, sauf si vous activez son option **share**. Commencez un message par **@Nom** pour l'envoyer une fois à un autre bot. **/bots** choisit le bot auquel vous parlez, **/stop** arrête ce qu'il fait, **/help** liste les commandes et **/disconnect** déconnecte Discord. Quand un bot a besoin de votre accord, des boutons **Approuver** et **Refuser** apparaissent dans le message privé. Les exécutions lancées depuis Discord demandent toujours, même quand l'espace de travail a l'accès complet activé.

Un compte Discord appartient à un seul compte Casama ; le reconnecter depuis un autre compte le déplace. Si Discord n'autorise pas le bot à vous écrire en premier (il faut parfois un serveur commun), `/ask` fonctionne quand même, et ajouter Casama à votre compte avec le lien d'installation permet au bot de vous joindre.

Pour proposer la même chose sur votre propre serveur, enregistrez une application Discord (étapes dans `infra/discord/` dans le dépôt) et définissez `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` et `DISCORD_BOT_TOKEN` sur l'API et le worker. Le worker garde une connexion Gateway ouverte pour les messages privés ; avec plusieurs workers, un seul la détient.

### Votre propre application Discord

Discord ne livre les messages ordinaires qu'aux bots qui gardent une connexion active ouverte, ce que ne fait pas un serveur de webhooks. Les gens parlent donc à votre propre bot via une commande slash, comme `/ask`, avec une option texte pour la question.

1. Dans le Discord Developer Portal, copiez l'**Application ID** et la **Public key** de l'application, ainsi que le jeton du bot.
2. Dans Casama, connectez **Discord** avec ces valeurs comme **ID de l'app**, **Clé publique** et **Jeton du bot**.
3. Collez l'**Adresse du webhook** comme **Interactions Endpoint URL** de l'application.
4. Enregistrez une commande slash pour l'application avec une option de type chaîne.

Discord affiche « réfléchit… » pendant que le bot travaille. La réponse répond à la commande si elle est prête en moins de 15 minutes, et sinon arrive sous forme de message dans le canal.

## Confier un ticket Linear ou Jira à un bot

Connectez Linear ou Jira comme app de messagerie, et vous pouvez confier un ticket à un bot comme vous le feriez à un collègue.

- **Assignez un ticket** à l'utilisateur du gestionnaire de tickets qui représente le bot, ou créez-le directement assigné. Le bot commence le travail avec le titre et la description du ticket.
- **Commentez** un ticket que détient le bot pour poursuivre la conversation. Chaque ticket est une conversation Casama : le bot garde donc le contexte.
- **La réponse du bot** est publiée en commentaire sur le ticket. Les modifications que fait le bot lui-même sont ignorées : il ne répond donc pas à ses propres commentaires.

Les personnes qui assignent des tickets ou commentent doivent être sur la liste **Expéditeurs autorisés**, via leur identifiant utilisateur Linear ou leur identifiant de compte Atlassian.

### Linear

1. Créez un utilisateur Linear pour le bot et copiez son identifiant. Créez une **Clé API** personnelle pour cet utilisateur ; le bot commente avec elle.
2. Dans les réglages de Linear, ajoutez un webhook pour **Issues** et **Comments** pointant vers l'**Adresse du webhook**, et copiez son secret de signature.
3. Dans Casama, connectez **Linear** avec **L'identifiant utilisateur du bot dans le suivi**, la **Clé API** et le **Secret de signature**.

### Jira Cloud

1. Créez un compte Atlassian pour le bot et un jeton d'API pour ce compte.
2. Dans Casama, connectez **Jira** avec votre **Adresse du site (https://…)**, l'**E-mail du compte** du bot, son identifiant de compte comme **L'identifiant utilisateur du bot dans le suivi**, le jeton d'API comme **Clé API**, et un **Secret de signature** de votre choix.
3. Dans les réglages système de Jira, ajoutez un webhook vers l'**Adresse du webhook** avec ce secret, pour la création de ticket, la mise à jour de ticket et la création de commentaire.

Le bot ne change pas le statut du ticket pendant qu'il travaille ; il indique où en sont les choses dans son commentaire.

Pour qu'un bot utilise plutôt Linear ou Jira comme outil (rechercher des tickets, en créer), connectez l'app depuis [Apps et connexions](/guide/connections).

## iMessage

iMessage n'a pas d'API pour les bots : c'est donc votre propre Mac qui fait le travail, via l'app de bureau.

1. Sur votre Mac, ouvrez l'app de bureau et activez **Utiliser cet ordinateur pour les bots**.
2. Sous **Ce que les bots peuvent faire**, autorisez **Messages (iMessage)**.
3. Donnez à l'app de bureau l'accès complet au disque dans les Réglages Système de macOS, pour qu'elle puisse lire Messages.
4. Dans les **Apps de messagerie** du bot, connectez **iMessage** et choisissez votre **Mac**.

Votre Mac lit les nouveaux messages et envoie les réponses via Messages. Casama vérifie les nouveaux messages toutes les minutes. La première vérification ne fait que fixer un point de départ : les anciens messages ne reçoivent donc jamais de réponse. Seuls les messages en tête-à-tête sont lus ; les discussions de groupe sont ignorées. Seul le propriétaire du Mac peut le connecter, et seuls les bots autorisés sur ce Mac peuvent l'utiliser. Les photos et les fichiers circulent dans les deux sens une fois que le Mac a la dernière version de l'app de bureau ; d'ici là, les fichiers du bot arrivent sous forme de liens. Voir [Votre propre ordinateur](/guide/companion).

## Gérer une app de messagerie

Sur l'écran **Apps de messagerie** :

- Utilisez l'interrupteur à côté d'une app de messagerie pour la désactiver et la réactiver.
- Touchez une app de messagerie pour voir son **Adresse du webhook**, modifier **Expéditeurs autorisés** et consulter son **Activité** : répondu, envoyé, routine lancée, ignoré ou échoué. Touchez **Autoriser** sur un message ignoré pour accepter cet expéditeur.
- Touchez **Déconnecter** pour la retirer. Ses identifiants enregistrés sont supprimés.

## Limites

- Feishu n'a pas d'installation en un clic. Slack n'en a une que sur les serveurs qui font tourner leur propre app Slack, et seulement via l'API pour l'instant.
- Les boutons d'approbation n'existent que dans Telegram et Slack. Ailleurs, les approbations arrivent dans l'app comme d'habitude.
- Sur Discord, le bot n'entend que sa commande slash, pas les messages ordinaires.
- Les discussions de groupe sur WhatsApp et iMessage ne sont pas prises en charge.
- iMessage nécessite que votre Mac soit allumé, avec l'app de bureau ouverte.
- Les adaptateurs suivent la documentation publique de chaque fournisseur et ont été testés avec des simulations, pas encore avec chaque fournisseur réel. Teams et Discord n'ont été testés qu'avec des requêtes de test signées.
- Si votre serveur se trouve derrière un proxy, définissez `PUBLIC_API_URL` pour que les signatures et les adresses de webhook utilisent votre adresse publique. Voir [Configuration](/self-hosting/configuration).

## Voir aussi

- [L'adresse e-mail d'un bot](/guide/bot-email)
- [Discussion](/guide/chat)
- [Routines](/guide/routines)
- [Votre propre ordinateur](/guide/companion)
- [Autonomie et approbations](/guide/autonomy)
- [Voix et appels](/guide/voice)
