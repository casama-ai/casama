# Votre propre ordinateur

L'app de bureau Casama pour macOS, Windows et Linux peut prêter votre machine aux bots que vous choisissez. Ils peuvent exécuter des commandes et modifier des fichiers dans les dossiers que vous partagez, utiliser un navigateur sur votre machine, utiliser des apps de bureau et accéder aux serveurs MCP qui tournent sur votre machine. Utilisez cela quand un bot a besoin de vos fichiers, de vos apps ou des comptes connectés sur votre machine. Le bot garde aussi son propre [ordinateur](/guide/computers) isolé, et le vôtre est un second endroit où il peut travailler.

Tout ce qu'un bot fait sur votre machine s'affiche à l'écran et peut être arrêté, et rien n'est autorisé tant que vous ne l'avez pas activé.

## L'activer

1. Dans l'app de bureau, ouvrez **Réglages → Avancé → Utiliser cet ordinateur pour les bots**.
2. Touchez **Utiliser cet ordinateur pour les bots** pour associer cette machine à votre compte. Elle est listée sous son propre nom (par exemple **Olivers iMac**), que vous pouvez modifier.
3. Sous **Ce que les bots peuvent faire**, n'activez que les capacités que vous voulez (voir ci-dessous).
4. Sous **Dossiers partagés**, touchez **Ajouter un dossier** et choisissez chaque dossier auquel les bots peuvent accéder.
5. Sous **Bots autorisés**, cochez chaque bot qui peut utiliser cet ordinateur.

L'interrupteur en haut active ou désactive toute la fonction sans dissocier l'ordinateur. Son état indique **Activé : les bots autorisés peuvent utiliser cet ordinateur**, **Connexion…**, **Impossible de joindre Casama ; nouvelle tentative** ou **Désactivé**.

Autoriser un bot lui prête cet ordinateur. Le bot garde son propre ordinateur, et celui-ci est un second endroit où il peut aussi travailler. Décocher le bot lui retire de nouveau votre ordinateur. L'ordinateur apparaît dans vos listes d'ordinateurs sous le nom **Cet appareil**, avec son système (par exemple `macOS 26.2 · This device`) et ce que les bots peuvent y utiliser.

## Où travaille un bot

Pour chaque bot que vous autorisez, vous choisissez où il travaille pour vous. Ce réglage s'appelle **Travaille sur** :

- **Automatique** (par défaut) : le bot choisit à chaque étape. Il utilise son propre ordinateur, sauf si la tâche a besoin du vôtre : vos fichiers et projets locaux, vos apps, ou ce à quoi vous êtes connecté sur votre ordinateur. La navigation, la recherche, les brouillons et tout ce qu'il installe restent sur son propre ordinateur.
- **Uniquement l'ordinateur du bot** : votre ordinateur n'est pas utilisé du tout.
- **Uniquement mon ordinateur** : tout se passe sur votre ordinateur, qui doit donc être allumé. Les fichiers que vous joignez dans la discussion vont quand même sur l'ordinateur propre du bot, et le bot les lit depuis celui-ci.

Pour le changer, ouvrez le panneau de l'ordinateur du bot depuis sa discussion. Quand le bot peut travailler sur votre ordinateur, une barre en haut du panneau montre l'ordinateur que vous regardez et **Travaille sur**. Touchez-la pour faire passer le panneau de l'ordinateur du bot au vôtre (chacun de vos ordinateurs indique s'il est en ligne). La même liste se termine par **Travaille sur**. Vous pouvez aussi le changer sur le profil du bot, dans la ligne **Votre ordinateur** sous **Ordinateur**. Changer l'ordinateur affiché par le panneau ne change que ce que vous regardez. C'est **Travaille sur** qui décide où travaille le bot.

### Voir où une étape a eu lieu

Dans la discussion, une étape effectuée sur votre ordinateur porte une petite étiquette avec le nom de cet ordinateur. Les étapes sur l'ordinateur propre du bot n'ont pas d'étiquette. Une approbation pour une action sur votre ordinateur nomme l'ordinateur dans son titre, par exemple « Exécuter une commande sur le MacBook Pro d'Oliver ».

### Chemins et copie de fichiers

Si un bot indique un chemin qui se trouve à l'autre endroit, l'étape est refusée et le bot apprend où se trouve ce chemin. Il réessaie alors de la bonne façon. Vous n'avez rien à faire.

Un bot peut copier un fichier ou un dossier entre son ordinateur et le vôtre, jusqu'à 50 Mo (et 500 fichiers pour un dossier). Copier un fichier depuis votre ordinateur est le seul moyen pour vos fichiers de quitter votre machine via un outil : cela demande donc votre accord pour les bots réglés sur **Demander avant d'agir**, et pour les bots au réglage par défaut dès qu'ils ont lu du contenu externe (une page web, un e-mail) dans cette discussion.

### Quand votre ordinateur est éteint

Avec **Automatique**, le bot continue avec son propre ordinateur et vous dit ce qui a dû attendre. Rien n'apparaît comme cassé. Avec **Uniquement mon ordinateur**, vous recevez l'avis « votre ordinateur est hors ligne ». Votre propre ordinateur n'utilise jamais les heures d'ordinateur de votre forfait.

### Le garder éveillé, même capot fermé

Pour les bots, un ordinateur en veille est un ordinateur éteint. Dans **Réglages → Utiliser cet ordinateur pour les bots → Garder cet ordinateur éveillé**, choisissez :

- **Désactivé** (par défaut) : votre ordinateur se met en veille comme d'habitude.
- **Sur secteur** : il ne se met pas en veille tout seul tant qu'il est sur secteur. L'écran peut quand même s'éteindre. Fermer le capot le met toujours en veille.
- **Capot fermé** (ordinateurs portables) : il continue aussi de travailler capot fermé tant qu'il est sur secteur.

Cela ne vaut que lorsque **Utiliser cet ordinateur** (ou un serveur Casama sur cet ordinateur) est activé, et uniquement sur secteur : débranchez-le et il se met en veille comme d'habitude. Quittez Casama et tout redevient normal.

- **Mac :** la première fois que vous choisissez **Capot fermé**, macOS vous demande d'autoriser l'assistant de Casama dans **Réglages Système → Général → Éléments de connexion**. L'assistant ne désactive la mise en veille que lorsque Casama est en cours d'exécution, que le Mac est sur secteur et qu'il ne chauffe pas trop. La version Mac App Store ne peut pas utiliser votre Mac pour les bots, elle n'a donc pas ce réglage.
- **Windows :** Casama modifie les valeurs « sur secteur » de votre plan d'alimentation (mise en veille après, veille prolongée après, action de fermeture du capot) et rétablit vos propres valeurs quand il a terminé.
- **Linux :** Casama demande à systemd de ne pas mettre l'ordinateur en veille, y compris à la fermeture du capot, tant que Casama est en cours d'exécution.

Rangez un ordinateur portable fermé dans un endroit où il reste au frais, pas dans un sac.

### Les bots qui étaient sur votre ordinateur auparavant

Les bots qui avaient été déplacés sur votre ordinateur avant cette mise à jour sont de retour sur leur propre ordinateur, en mode **Automatique**, et restent autorisés sur le vôtre. Le bot vous le dit une fois dans sa discussion. Les fichiers qu'il a créés sur votre ordinateur y sont toujours, et les fichiers de son propre ordinateur sont de nouveau accessibles.

### Heures d'ordinateur

Un bot en mode **Automatique** démarre son propre ordinateur quand il en a besoin, ce qui utilise des heures d'ordinateur (le forfait Gratuit en a 5 par mois). **Uniquement mon ordinateur** évite cela. Sur un serveur auto-hébergé sans ordinateurs cloud, votre ordinateur est le seul endroit dont dispose le bot : il se comporte donc comme avec **Uniquement mon ordinateur**.

### Dans l'app

Depuis n'importe lequel de vos appareils, le panneau de l'ordinateur affiche **Connecté** ou **Hors ligne** au lieu d'éveillé ou en veille. Tant qu'il est connecté, vous voyez une capture d'écran qui s'actualise toutes les 5 secondes, et **Fichiers** pour vos dossiers partagés. Vous pouvez y ouvrir, lire et lister des fichiers vous-même, sans bot ; modifier des fichiers nécessite toujours un bot autorisé. Le panneau ne propose que ce qui fonctionne sur votre propre ordinateur : il n'y a donc ni vue en direct, ni terminal, ni points de restauration, ni mise en veille. Quand il est hors ligne, il vous invite à ouvrir Casama sur cet ordinateur et à activer le réglage.

Pour arrêter définitivement, touchez **Ne plus utiliser cet ordinateur et le dissocier** en bas de l'écran.

::: tip
L'app doit être ouverte et en ligne pour que les bots puissent joindre votre ordinateur. Votre ordinateur ne se met jamais en veille comme un ordinateur isolé. Quand il est hors ligne, un bot en mode **Automatique** continue avec son propre ordinateur, et un bot en mode **Uniquement mon ordinateur** reçoit une erreur claire.
:::

## Capacités

Chaque capacité est désactivée jusqu'à ce que vous l'approuviez.

| Capacité | Ce que les bots peuvent faire |
| --- | --- |
| **Exécuter des commandes (dans les dossiers partagés)** | Exécuter des commandes shell. Le dossier de travail doit se trouver dans un dossier partagé. |
| **Lire et modifier des fichiers dans les dossiers partagés** | Lire, écrire et rechercher des fichiers, uniquement dans les dossiers partagés. |
| **Utiliser un navigateur (le sien, séparé du vôtre)** | Piloter sa propre session de navigateur sur votre ordinateur. Il ne touche jamais à vos autres sessions de navigateur. Voir [Navigation](#browsing). |
| **Utiliser des apps de bureau** | Ouvrir et utiliser des apps sur votre bureau. |
| **Outils locaux (MCP)** | Appeler les serveurs MCP que vous ajoutez sur cet ordinateur. |
| **Messages (iMessage)** | Mac uniquement. Lire et envoyer des iMessages pour une app de messagerie iMessage connectée. |

Les actions à haut risque sur votre propre ordinateur, comme supprimer des fichiers hors de l'espace de travail du bot, demandent votre approbation avec **Demander avant d'agir** et **Demander pour les actions risquées**. Elles s'exécutent sans demander quand le bot est réglé sur **Agir en autonomie**, quand vous avez touché **Toujours autoriser** pour cet outil, ou quand l'espace de travail a l'[accès complet](/guide/autonomy#full-access) activé.

## Navigation

Par défaut, un bot navigue sur son propre ordinateur. Votre propre Chrome (Casama pour Chrome) n'est pas modifié. Le navigateur séparé sur votre ordinateur, celui de **Utiliser un navigateur**, n'est utilisé que lorsque :

- le bot le demande explicitement, par exemple pour un site qui bloque son propre ordinateur, ou
- une page n'est servie que par votre ordinateur (une adresse comme `localhost:3000`, ou une adresse sur votre réseau domestique) et que le bot a déjà travaillé sur votre ordinateur dans cette discussion, par exemple après y avoir lancé un serveur de développement.

Avec **Uniquement mon ordinateur**, toute la navigation se fait dans ce navigateur séparé sur votre ordinateur.

## Dossiers partagés

Les bots ne peuvent accéder qu'aux dossiers que vous partagez. Les chemins de fichiers et les dossiers de travail sont vérifiés par rapport à eux, liens symboliques résolus, pour qu'un lien ne puisse pas mener un bot hors d'un dossier partagé. Retirez un dossier avec le **x** à côté de lui.

## L'affichage à l'écran et Arrêter

Pendant qu'un bot agit sur votre ordinateur, une barre reste au-dessus de vos fenêtres : « {bot} travaille sur cet ordinateur : {action} ». Touchez **Arrêter** pour annuler immédiatement l'exécution de ce bot. Seules vos propres discussions atteignent votre ordinateur : la discussion d'un collègue avec le même bot ne le fait jamais. L'icône de la zone de notification (Windows et Linux) liste tous les bots au travail, avec **Arrêter**, **Autoriser** et **Refuser** (voir [Windows et Linux : la zone de notification](/guide/notch#windows-and-linux-the-tray)). Sur un Mac, l'encoche et la barre des menus l'affichent à la place : voir [Les bots dans l'encoche et la barre des menus](/guide/notch).

## Serveurs MCP locaux

Les bots peuvent utiliser des serveurs MCP qui tournent sur votre machine, comme des outils pour une app de design ou un agent de code, sans les exposer à internet. Les jetons et les valeurs d'environnement restent sur votre ordinateur.

1. Activez **Outils locaux (MCP)** sous **Ce que les bots peuvent faire**.
2. Sous **Outils locaux (MCP)**, touchez **Ajouter un serveur MCP local**.
3. Saisissez un **Nom**, puis choisissez comment joindre le serveur :
   - **Une commande** : la **Commande** qui le lance, par exemple `npx -y @example/mcp-server`. Vous pouvez choisir un **Dossier de travail (facultatif)** dans un dossier partagé et ajouter des valeurs d'**Environnement**, une `KEY=value` par ligne.
   - **Une adresse** : une **Adresse** comme `http://127.0.0.1:3845/mcp`, puis son mode de connexion (voir ci-dessous).
4. Touchez **Ajouter un serveur MCP local**.

### Se connecter à une adresse

Sous **Connexion**, choisissez ce que le serveur demande :

- **Aucun** : il n'a besoin de rien.
- **Jeton** : collez le jeton. Il est envoyé sous la forme `Authorization: Bearer <token>`.
- **En-tête** : un nom et une valeur d'en-tête, comme `X-API-Key`.
- **Navigateur** : Casama ouvre votre navigateur pour que vous vous connectiez et donniez votre accord, comme le font T3 Code et de nombreux serveurs hébergés. Casama actualise la connexion de lui-même. Si elle expire, la ligne indique **Connexion requise**, et un bot qui essaie le serveur affiche une carte dans la discussion. Touchez **Se connecter** sur la ligne, ou sur la carte sur cet ordinateur.

Les jetons, les valeurs d'en-tête et les connexions restent dans le stockage sécurisé de l'app sur cet ordinateur. Votre espace de travail sait seulement quel type de connexion un serveur utilise.

### Adresses sur votre réseau

Une adresse sur cet ordinateur (`127.0.0.1`, `localhost`, `::1`) fonctionne telle quelle. Vous pouvez aussi ajouter un serveur ailleurs sur votre réseau, comme `http://192.168.1.20:8080/mcp`, ou une adresse `https` n'importe où. Le formulaire vous avertit d'abord : les bots qui peuvent utiliser cet ordinateur peuvent alors joindre ce serveur par son intermédiaire. Le `http` simple n'est accepté que pour les adresses du réseau local.

Les serveurs qui ne parlent que l'ancien transport HTTP+SSE (souvent avec une adresse se terminant par `/sse`) fonctionnent aussi.

### Ajouter depuis d'autres apps

Touchez l'icône de téléchargement (**Ajouter depuis d'autres apps**) à côté de **Ajouter** pour retrouver les serveurs que vous avez déjà configurés dans T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex ou Windsurf. Choisissez ceux à ajouter. Si ces réglages ne font que référencer une valeur, comme `${GITHUB_TOKEN}`, et qu'elle n'est pas définie, saisissez-la. Les serveurs sur internet ne sont pas sélectionnés par défaut : ils fonctionnent généralement mieux comme connexion de l'espace de travail. T3 Code est ajouté avec une connexion par navigateur, et si son adresse change, Casama la suit.

### Questions d'un serveur

Certains serveurs vous posent une question au milieu d'une tâche, par exemple sur quel environnement déployer. La question s'affiche sous forme de carte dans la discussion, avec le formulaire du serveur. **Envoyez** votre réponse ou **Refusez**. L'appel du bot attend jusqu'à 10 minutes ; passé ce délai, ou si l'exécution s'arrête, la question se ferme. Seule la personne qui a lancé la discussion ou un administrateur de l'espace de travail peut répondre. Votre réponse est transmise au serveur et n'est pas conservée. Cela fonctionne aussi pour les connexions MCP hébergées.

Comment ça marche :

- Un serveur basé sur une commande démarre la première fois qu'un bot l'utilise et s'arrête après 10 minutes d'inactivité.
- Les nouveaux serveurs sont rattachés aux bots autorisés sur cet ordinateur. Vous seul pouvez les rattacher à d'autres bots.
- Ils fonctionnent de la même façon, quel que soit l'ordinateur sur lequel un bot est réglé pour travailler.
- La commande est visible par votre espace de travail. Les valeurs d'environnement sont conservées dans le stockage sécurisé de l'app et ne quittent jamais votre machine.
- Un appel peut durer jusqu'à 30 minutes par défaut et reste actif tant que le serveur signale sa progression. La progression s'affiche dans la chronologie du bot, et annuler l'exécution annule l'appel.
- Si votre ordinateur est hors ligne, le bot reçoit une erreur claire et le serveur reste connecté pour la prochaine fois.
- Les bots peuvent utiliser les serveurs MCP locaux depuis n'importe quel appareil, téléphones et web compris, tant que cet ordinateur est en ligne. L'ajout d'un serveur ne fonctionne que dans l'app de bureau.

Pour les serveurs MCP hébergés et la connexion d'apps d'IA à Casama, voir [MCP](/guide/mcp).

## Agents de code

La section **Agents de code** liste les agents de code que l'app trouve sur cet ordinateur : Claude Code (`claude`), Codex (`codex`), l'agent en ligne de commande de Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) et tous les autres de la liste de Casama, qui vient du serveur : de nouveaux agents apparaissent donc sans mise à jour de l'app. Les bots peuvent leur confier des tâches de code, et ils s'exécutent avec vos propres comptes connectés dans vos dossiers partagés.

Les agents de code s'exécutent comme des commandes : ils nécessitent donc l'activation d'**Exécuter des commandes**. Si ce n'est pas le cas, touchez **Activer** dans cette section. Un agent avec **Autoriser** à côté de son nom n'a encore jamais tourné sur cet ordinateur : touchez-le une fois et les bots pourront lui confier des tâches.

**Ajouter le vôtre** ajoute un agent que Casama ne liste pas : un nom, la commande avec `{task}`, la façon de lire sa réponse et une durée maximale, avec un bouton **Tester** qui lui demande de répondre « pong ». Vos propres agents portent l'étiquette **Le vôtre**, ne tournent que sur cet ordinateur et uniquement pour vous, et personne d'autre dans l'espace de travail ne peut les voir ni les modifier. Voir [Agents de code](/guide/coding-agents).

## Contexte du bureau dans Demande rapide

Appuyez sur Cmd+Maj+K sous macOS ou sur Ctrl+Maj+K sous Windows et Linux pour ouvrir **Demande rapide** depuis n'importe où. Juste avant que la fenêtre de Casama passe au premier plan, l'app lit ce que vous regardiez :

- l'app et le titre de la fenêtre au premier plan,
- le texte que vous aviez sélectionné (**Texte sélectionné**),
- le titre et l'adresse de l'onglet de navigateur actif.

Chaque élément apparaît sous forme de puce que vous pouvez désactiver avant l'envoi. Les éléments conservés sont ajoutés après votre message. Touchez **Ajouter une capture d'écran** pour inclure une image de votre écran ; la fenêtre de Casama s'écarte pendant la capture, et l'image est envoyée sur l'ordinateur du bot comme une pièce jointe de discussion.

Le contexte n'est lu qu'au moment où vous appuyez sur le raccourci et n'est utilisé qu'une fois. Des outils ou des autorisations manquants donnent moins de contexte, pas une erreur.

| Plateforme | Source de lecture |
| --- | --- |
| macOS | System Events pour l'app et la fenêtre, la sélection via Accessibilité, et Chrome, Arc, Brave, Edge, Vivaldi, Opera ou Safari pour l'onglet |
| Windows | La fenêtre au premier plan, et UI Automation pour la sélection |
| Linux | `xdotool` et la sélection primaire |

Sous macOS, la sélection et le titre de la fenêtre nécessitent l'autorisation Accessibilité, l'onglet du navigateur nécessite l'autorisation de contrôler le navigateur (Automatisation), et les captures d'écran nécessitent l'autorisation Enregistrement de l'écran.

## Activer les autorisations

Quand un bot a besoin d'une autorisation que vous n'avez pas activée, comme Accessibilité ou Enregistrement de l'écran sur un Mac, il affiche dans la discussion une carte avec un bouton pour chacune. Touchez un bouton et Casama affiche la demande du système, ou ouvre la page exacte des Réglages Système où se trouve l'interrupteur. C'est toujours vous qui actionnez l'interrupteur ; rien ne peut activer une autorisation à votre place. Chaque ligne passe à Activé dès que l'ordinateur voit le changement. Enregistrement de l'écran prend effet après le redémarrage de Casama : sa ligne propose donc un bouton Redémarrer. Quand tout est activé, Continuer dit au bot de poursuivre.

La carte fonctionne depuis n'importe lequel de vos appareils : touchez-la sur votre téléphone et la page s'ouvre sur votre Mac. Pas maintenant empêche ce bot de redemander la même autorisation sur cet ordinateur pendant une journée. Vous pouvez voir et modifier toutes les autorisations de l'appareil que vous utilisez dans Réglages → Autorisations.

## Rechercher des fichiers sur votre ordinateur

Quand un bot travaille sur votre ordinateur, il peut rechercher des fichiers, uniquement dans vos dossiers partagés. Il utilise Spotlight sous macOS, l'index Windows Search sous Windows et `locate` (ou `find`) sous Linux. Les résultats sont de nouveau filtrés sur vos dossiers partagés, côté serveur, avant que le bot les voie.

## Dossiers surveillés et activité

Deux fonctions apparentées se trouvent sous **Réglages → Avancé → Connexions de l'appareil** :

- **Dossiers surveillés** : un nouveau fichier dans un dossier que vous choisissez peut lancer une routine, comme « classer les nouveaux PDF dans Téléchargements ». L'app attend que le fichier cesse de grossir et ignore les téléchargements partiels et les fichiers cachés. Seuls les noms du dossier et des fichiers sont partagés. Voir [Routines](/guide/routines#device-triggers).
- **Activité de l'ordinateur** (désactivée par défaut) : un résumé horaire des apps que vous avez utilisées et pendant combien de temps, pour les bilans de fin de journée et le suivi du temps. Il n'inclut jamais de sélections, de captures d'écran ni de frappes au clavier. Voir [Appareils](/guide/devices).

## iMessage

iMessage n'a pas d'API pour les bots : c'est donc votre propre Mac qui fait le travail.

1. Sur votre Mac, dans **Réglages → Avancé → Utiliser cet ordinateur pour les bots**, activez **Messages (iMessage)**.
2. Donnez à Casama l'accès complet au disque dans les Réglages Système de macOS, pour qu'il puisse lire votre historique Messages.
3. Connectez une app de messagerie iMessage sur le bot. Voir [Apps de messagerie](/guide/chat-apps).

Casama vérifie les nouveaux messages chaque minute via votre Mac et envoie les réponses avec AppleScript. La première vérification enregistre seulement le point de départ : les anciens messages ne reçoivent donc jamais de réponse. Seul le propriétaire du Mac peut le connecter, et uniquement pour un bot autorisé sur ce Mac.

## Limites

- Votre propre ordinateur n'a ni vue en direct, ni terminal, ni points de restauration, ni mise en veille. Ces fonctions nécessitent un ordinateur isolé.
- iMessage ne prend en charge que le texte (ni pièces jointes ni images), et les discussions de groupe ne sont pas prises en charge.
- Les agents de code et les serveurs MCP locaux nécessitent que l'app de bureau soit ouverte et en ligne. Avec **Uniquement l'ordinateur du bot**, les agents de code sur votre ordinateur ne sont pas utilisés non plus.
- Sur un Mac, cela nécessite l'app téléchargée depuis [casama.ai/download](https://casama.ai/download). La version du Mac App Store tourne dans le bac à sable d'Apple, qui ne permet pas d'exécuter des commandes ni de lancer un navigateur hors de l'app : elle ne peut donc pas prêter votre Mac aux bots. Voir [quelle app Mac choisir](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Pas encore disponible : l'onglet du navigateur sous Windows dans le contexte de Demande rapide, ainsi que Calendrier et Rappels sous macOS.

## Voir aussi

- [Ordinateurs](/guide/computers)
- [Agents de code](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Apps de messagerie](/guide/chat-apps)
- [Appareils](/guide/devices)
