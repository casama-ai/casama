# Ordinateurs

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Chaque bot travaille sur son propre ordinateur Linux isolé : un shell, un dossier personnel conservé d'une discussion à l'autre, un navigateur qui reste connecté et, sur les ordinateurs avec bureau, un écran que vous pouvez regarder et contrôler. Cette page explique ce qu'il y a sur un ordinateur, comment il se met en veille et se réveille, et comment intervenir quand un bot a besoin d'un coup de main.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Si vous gérez votre propre serveur, la configuration des fournisseurs (Docker, gVisor, E2B, Daytona) se trouve dans [Ordinateurs en auto-hébergement](/self-hosting/computers).

<ReelEmbed id="g3" />

## Ordinateurs d'équipe, privés et personnels

| Type | Qui l'utilise | Affiché dans l'app comme |
| --- | --- | --- |
| Ordinateur d'équipe | Tous les bots de l'espace de travail qui n'ont pas d'ordinateur à eux. Un par espace de travail. | **Ordinateur d'équipe** |
| Ordinateur privé | Un seul bot. Ses fichiers restent séparés de ceux de l'ordinateur d'équipe. | **Ordinateur de {bot}** |
| Votre propre ordinateur | Les bots que vous autorisez, via l'app de bureau. C'est un second endroit où ils peuvent travailler, pas un remplacement de leur propre ordinateur. Voir [Votre propre ordinateur](/guide/companion). | **Cet appareil** |

Un bot sans réglage utilise son ordinateur privé s'il en a un, sinon l'ordinateur d'équipe. Pour en choisir un autre, ouvrez **Profil du bot → Ordinateur** et choisissez **Automatique** ou un ordinateur précis. Cette liste ne montre que les ordinateurs qui peuvent être celui du bot. Votre propre ordinateur n'y figure pas : il a sa propre ligne, **Votre ordinateur**, où vous choisissez où le bot travaille pour vous. Voir [Où travaille un bot](/guide/companion#where-a-bot-works).

Les administrateurs de l'espace de travail gèrent l'ordinateur d'équipe. La personne qui gère un bot gère son ordinateur privé. Les bots ne partagent jamais un ordinateur entre espaces de travail.

## Créer un ordinateur privé

1. Ouvrez **Réglages → Avancé → Ordinateurs**.
2. Touchez **Nouvel ordinateur**.
3. Choisissez le bot sous **Pour le bot** et donnez un **Nom** à l'ordinateur.
4. Activez **Avec un bureau** si vous voulez un écran à regarder en direct. Cela utilise plus de mémoire.
5. Touchez **Créer**.

La carte de chaque ordinateur indique ce qu'est la machine : à qui elle appartient, son système et sa taille (par exemple `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), une pastille **Enregistré** quand ses fichiers sont conservés pendant qu'elle est arrêtée, et sa dernière utilisation. Dans la même liste, le menu **Plus** de chaque ordinateur propose **Gérer**, **Redémarrer**, **Réinitialiser…**, **Vue en direct** (ordinateurs avec bureau), **Passer en mode Bureau** ou **Passer en mode sans écran**, **Renommer** et **Supprimer**. Supprimer un ordinateur supprime aussi ses fichiers, ses instantanés et ses points de restauration. L'ordinateur d'équipe n'a pas d'option **Supprimer**.

## Ce qu'il y a sur un ordinateur

Chaque ordinateur part de l'image de Casama, basée sur Ubuntu 24.04 :

| Domaine | Inclus |
| --- | --- |
| Shell et outils | bash, git, curl, wget, jq, ripgrep, zip et unzip, nano, vim, client OpenSSH, ffmpeg, outils de compilation |
| Langages | Node.js 24, Python 3 avec pip et venv |
| Documents | LibreOffice, pandoc, Poppler, qpdf et Tesseract, pour les compétences PDF, Word, Excel et PowerPoint |
| Navigateur | Chromium, piloté par le bot via agent-browser |
| Ordinateurs avec bureau uniquement | Un bureau avec une barre des tâches (**Browser**, **Terminal**, **Text editor**), des outils d'accessibilité pour que le bot puisse utiliser des apps, et le service de diffusion de la vue en direct |

Le bot travaille en tant qu'utilisateur sans privilèges nommé `casama`, et son dossier personnel est le seul endroit conservé. Avec le fournisseur Docker par défaut, le reste du système de fichiers est en lecture seule : installez donc les outils supplémentaires dans le dossier personnel. `pip install` installe pour l'utilisateur, et `npm install -g` installe sous `~/.npm-global`. `/tmp` est un espace temporaire de 1 Go vidé quand l'ordinateur se met en veille.

Par défaut, un ordinateur avec le fournisseur Docker dispose de 1 CPU et de 1 Go de mémoire. L'opérateur de votre serveur peut modifier ces valeurs par défaut.

Sur Casama Cloud, votre forfait définit la taille de chaque ordinateur et le nombre d'ordinateurs pouvant tourner en même temps :

| Forfait | Taille de chaque ordinateur | En même temps |
| --- | --- | --- |
| **Gratuit** | 1 CPU, 1 Go | 1 |
| **Plus** | 1 CPU, 1 Go | 1 |
| **Pro** | 2 CPU, 2 Go | 2 |
| **Max** | 4 CPU, 4 Go | 2 |

Quand vous êtes à la limite et qu'il faut un autre ordinateur, Casama met en veille un ordinateur que personne n'a utilisé depuis 2 minutes. Si tous les ordinateurs en marche sont utilisés, le nouveau ne démarre pas et l'app propose un forfait supérieur. Voir [Utilisation et forfaits](/guide/usage). Les serveurs auto-hébergés n'ont pas ces limites.

## Ordinateurs sans écran et avec bureau

Les nouveaux ordinateurs sont **Sans écran**, sauf si vous activez un bureau. Un ordinateur sans écran a un shell, des fichiers et un navigateur, mais pas d'écran. Son onglet **Écran** montre la page ouverte dans le navigateur du bot, actualisée toutes les 5 secondes, et reste vide tant que le bot n'a pas ouvert de page.

Pendant qu'un bot travaille sur son ordinateur dans une discussion que vous avez ouverte, un **curseur** à la couleur du bot montre où il s'apprête à cliquer ou à écrire : il glisse jusqu'à l'endroit, fait une onde lors d'un clic et affiche trois points pendant la saisie du texte. Vous le voyez dans l'onglet Écran, dans la vue en direct et sur la petite carte d'écran dans la discussion. L'app le dessine par-dessus l'image : ce n'est pas le vrai pointeur de la souris de l'ordinateur, et il ne montre jamais ce qui est saisi. Il disparaît quand le bot a terminé ou quand vous prenez le contrôle. Avec Réduire les animations activé, il ne glisse pas.

Un ordinateur **Bureau** ajoute un vrai écran que vous pouvez regarder et contrôler en direct, et le bot peut utiliser des apps de bureau. Sur un ordinateur avec bureau, le navigateur du bot s'exécute dans une fenêtre visible : quand vous prenez le contrôle, vous voyez donc exactement ce que voit le bot.

Pour changer, touchez **Passer en mode Bureau** dans l'onglet Écran, ou utilisez **Passer en mode Bureau** ou **Passer en mode sans écran** dans le menu **Plus** de l'ordinateur. Un ordinateur en marche redémarre avec le nouveau profil, et ses fichiers sont conservés.

Si un bot sur un ordinateur sans écran vous demande de prendre le contrôle, par exemple pour vous connecter, Casama passe cet ordinateur au profil avec bureau pour vous et rouvre la page actuelle du bot dans une fenêtre visible. À sa prochaine mise en veille après la prise de contrôle, il redevient sans écran, puisqu'un bureau utilise plus de mémoire. Un bureau que vous avez choisi vous-même reste un bureau.

## Le panneau de l'ordinateur

Ouvrez l'ordinateur d'un bot de l'une de ces façons :

- Dans une discussion sur un grand écran, touchez **Afficher l'ordinateur** tout à droite de l'en-tête. Le panneau s'ouvre à côté de la discussion.
- Dans une discussion sur un téléphone ou une fenêtre étroite, ouvrez le menu **Plus** et touchez **Ordinateur**. Pendant que le bot travaille sur son ordinateur, un bouton d'ordinateur avec un point animé s'affiche aussi dans l'en-tête de la discussion.
- Depuis **Réglages → Avancé → Ordinateurs**, choisissez **Gérer** dans le menu d'un ordinateur.

Le panneau affiche le nom et l'état de l'ordinateur, avec **Mettre en veille** ou **Réveiller**, et quatre onglets : **Écran**, **Terminal**, **Fichiers** et **Gérer**. Quand l'ordinateur est allumé, l'en-tête affiche de petites jauges de CPU, de mémoire et de disque ; le disque passe à l'orange à 80 % et au rouge à 90 %, et toucher une jauge ouvre **Gérer**.

Sur les grands écrans, vous pouvez redimensionner le panneau latéral en faisant glisser son bord gauche. Il reste entre 360 px et 60 % de la fenêtre, et la discussion garde toujours au moins 420 px. Double-cliquez sur le bord pour le réinitialiser. La largeur est mémorisée sur cet appareil.

### Les états que vous verrez

L'état affiché est vérifié auprès du bac à sable chaque fois que l'app liste les ordinateurs : un ordinateur indiqué **En cours d'exécution** tourne donc vraiment. Le panneau s'actualise tout seul tant qu'il est visible : toutes les 3 secondes pendant le réveil de l'ordinateur, sinon toutes les 10 secondes, et de nouveau quand vous revenez dans l'app.

| État | Signification |
| --- | --- |
| **Configuration** | L'ordinateur est créé pour la première fois. |
| **Démarrage** | Il se réveille et restaure ses fichiers. |
| **En cours d'exécution** / **Inactif** | Il est éveillé et prêt. |
| **Mise en veille** | Ses fichiers sont enregistrés avant qu'il s'arrête. |
| **En veille** | Ses fichiers sont enregistrés et il ne tourne pas. Il se réveille quand c'est nécessaire. |
| **Arrêté** | Il a été arrêté. |
| **Erreur** | Un problème est survenu. Le panneau affiche l'erreur, et **Réessayer** relance l'opération. |

## Veille et réveil

Un ordinateur se met en veille après 5 minutes sans bot au travail dessus, sans commande en cours et sans personne qui l'utilise. L'utiliser signifie taper ou cliquer dans le terminal ou la vue en direct pendant que vous êtes dans l'app ; une vue en direct ou un terminal laissés ouverts en arrière-plan ne comptent pas. Pour choisir un délai plus long (15, 30 ou 60 minutes) pour un ordinateur, réglez **Mise en veille après** sous **Gérer**. Un délai plus long coûte plus cher. La mise en veille enregistre le dossier personnel (vos fichiers, l'espace de travail du bot et son profil de navigateur) dans le stockage et arrête l'ordinateur : un ordinateur en veille ne coûte donc rien à conserver.

Il se réveille tout seul la prochaine fois qu'un bot en a besoin ou que vous ouvrez la vue en direct. Vous pouvez aussi toucher **Réveiller** dans le panneau, ou **Mettre en veille** pour le mettre en veille tout de suite. Tout le contenu du dossier personnel revient, connexions du navigateur comprises.

### Mises à jour

Quand un système plus récent (nouveaux outils et correctifs) est prêt, un ordinateur en marche affiche **Mise à jour disponible** sous son en-tête, et le menu **⋯** de la vue en direct propose **Mettre à jour l'ordinateur**. La mise à jour redémarre l'ordinateur : vos fichiers restent, les fenêtres ouvertes et les programmes en cours se ferment. C'est vous qui choisissez le moment : **Mettre à jour**, ou **Plus tard** pour masquer la carte pendant une journée. Si un bot travaille sur l'ordinateur, ou qu'une commande est encore en cours, l'app le signale et demande avant de continuer. Un ordinateur se met aussi à jour tout seul à chaque mise en veille et réveil : la plupart n'affichent donc jamais la carte longtemps. Rien ne met à jour un ordinateur pendant que vous ou un bot l'utilisez.

## Fichiers

L'onglet **Fichiers** parcourt le dossier personnel de l'ordinateur. Vous pouvez ouvrir des dossiers, remonter au **Dossier parent**, **Télécharger** un fichier, **Importer** des fichiers depuis votre appareil et **Supprimer** des fichiers. Les fichiers créés par vos bots et ceux que vous importez s'y affichent tous.

Les fichiers que vous joignez dans une discussion sont envoyés dans `~/workspace/uploads` sur l'ordinateur du bot. Quand un bot donne le lien d'un fichier qu'il a créé, comme `[report.md](workspace/report.md)`, touchez le lien pour l'afficher en aperçu, puis l'ouvrir, l'enregistrer ou le partager. Voir [Discussion](/guide/chat).

L'onglet **Terminal** ouvre un shell sur le même ordinateur que celui qu'utilisent les bots : vous pouvez donc voir et corriger ce qu'ils ont fait. Touchez **Connecter** pour démarrer une session.

### Fichiers enregistrés d'un espace de travail inutilisé

Si personne n'a utilisé l'espace de travail depuis 6 mois, les fichiers enregistrés de ses ordinateurs cloud (le dossier personnel enregistré et les points de restauration) sont supprimés. Vous recevez un e-mail et une notification push 14 jours et 3 jours avant. L'ordinateur reste et repart de zéro, avec une note expliquant ce qui s'est passé. Pour garder vos fichiers, téléchargez-les d'abord : sur un ordinateur en veille, ouvrez **Gérer → Vos données** et touchez **Télécharger les fichiers enregistrés** pour obtenir un `.tar.gz` du dossier personnel. Cela ne réveille pas l'ordinateur. Voir [Comptes inactifs](/guide/privacy#inactive-accounts).

## Le navigateur et les connexions

Le navigateur du bot garde son profil dans le dossier personnel : les cookies et les connexions survivent donc à la veille, au réveil et aux restaurations. Connectez-vous une fois, et le bot reste connecté.

Un ordinateur a un seul navigateur et un seul écran : une seule tâche les utilise donc à la fois. Quand le bot travaille dans deux discussions en même temps et que les deux ont besoin du navigateur, la seconde attend jusqu'à une minute et demie que la première ait fini ; si le navigateur est toujours occupé, le bot continue avec ce qui n'en a pas besoin, ou vous dit qu'il attend. Sur un ordinateur d'équipe, il en va de même entre bots.

Quand un site a besoin de vous, par exemple pour un CAPTCHA, une clé d'accès ou une approbation sur votre téléphone, le bot peut vous demander de prendre le contrôle. Vous le faites vous-même dans la vue en direct, et rien de ce que vous tapez n'atteint le bot. Sur iPhone, iPad, Android, Mac et Linux, un bot peut aussi proposer d'ouvrir le site dans le [navigateur intégré](/guide/in-app-browser) de Casama, directement sur votre appareil. Un code de validation en deux étapes, c'est différent : le bot affiche une carte de code à la place, jamais de prise de contrôle (voir [Codes de connexion](./connections.md#sign-in-codes)). Plus de détails dans [Prendre le contrôle](#take-control-and-hand-back).

## Gérer un ordinateur

L'onglet **Gérer** est l'endroit où vous réparez un ordinateur, voyez ce qu'il coûte et ce qu'il contient, et réglez quand il se met en veille. Le consulter ne réveille jamais l'ordinateur et ne le maintient pas éveillé ; certaines parties ne se remplissent que lorsqu'il est allumé.

| Section | Ce qu'elle fait |
| --- | --- |
| **Cela ne fonctionne pas bien ?** | Solutions à essayer dans l'ordre : **Redémarrer** (environ 20 secondes, rien n'est perdu), **Réinitialiser le système** (un système neuf ; `~/workspace` est conservé) et **Tout effacer** (comme neuf). |
| **Points de restauration** | Des copies enregistrées du dossier personnel. Touchez **Restaurer** sur l'une d'elles, ou **Enregistrer un point de restauration maintenant**. |
| **Stockage** | Ce qui remplit le disque : vos fichiers, les apps et outils, les caches, le navigateur et le reste. **Libérer** supprime uniquement les caches, jamais vos fichiers, outils, réglages ou connexions. |
| **En cours d'exécution** | Les programmes de l'ordinateur, les plus actifs en premier. **Arrêter** en termine un ; les composants propres de l'ordinateur ne peuvent pas être arrêtés. |
| **Mise en veille après** | 5, 15, 30 ou 60 minutes sans utilisation. |
| **Ce mois-ci** | Combien de temps l'ordinateur a été allumé, ce qu'il a coûté, et une barre par jour. |
| **Utilisé par** | Les bots qui utilisent cet ordinateur. Sur la page d'un ordinateur personnel, la même liste s'intitule **Bots autorisés**. |
| **Historique** | Ce qui s'est passé, en phrases : réveil, mise en veille, redémarrage, réinitialisation, point de restauration enregistré, et qui l'a fait. |
| **Télécharger tous les fichiers** | Un zip de `~/workspace`, jusqu'à 1 Go. |

Un bot garde son propre ordinateur cloud, même quand vous lui ouvrez le vôtre. Activez un bot sous **Bots autorisés** et il peut aussi travailler sur votre ordinateur, mais uniquement dans les tâches que vous lancez. Ouvrez le bot et choisissez **Travaille sur** : **Automatique** (son propre ordinateur, sauf si une tâche a besoin du vôtre), **Uniquement l'ordinateur du bot** ou **Uniquement mon ordinateur**. Pour cette dernière option, votre ordinateur doit être allumé.

Une réinitialisation enregistre d'abord un point de restauration « Avant réinitialisation » (activé par défaut) et indique ce qui est conservé et ce qui est supprimé. Tout effacer vous demande aussi de taper le nom de l'ordinateur. La réinitialisation s'exécute en arrière-plan et affiche ses étapes ; une fois terminée, **Annuler** rétablit tout à partir de ce point de restauration. Seules les personnes qui gèrent le bot (ou les administrateurs, pour l'ordinateur d'équipe) peuvent le réinitialiser.

Quand un ordinateur tombe en panne, la discussion affiche **Redémarrer** et d'autres solutions. Un bot peut aussi redémarrer son propre ordinateur s'il est bloqué.

## Points de restauration

Un point de restauration (aussi appelé checkpoint) enregistre le dossier personnel de l'ordinateur pour que vous puissiez annuler une modification. Le bot en enregistre un automatiquement avant les commandes qui détruisent des données, comme `rm -r` ou `rm -f`, `git reset --hard`, `git clean -f`, les force push, les désinstallations de paquets, `dd`, `mkfs` et `truncate -s 0`. Les bots peuvent aussi en enregistrer un volontairement avant un travail risqué.

En enregistrer un copie tout le dossier personnel : les points de restauration automatiques sont donc espacés d'au moins dix minutes, et davantage sur un ordinateur dont le dossier personnel est volumineux. Une commande qui supprime quelque chose peu après l'enregistrement d'un point s'exécute sans en enregistrer un autre. Les points de restauration que vous ou le bot demandez sont toujours enregistrés.

Pour en restaurer un :

1. Ouvrez le panneau de l'ordinateur et allez dans **Gérer**.
2. Sous **Points de restauration**, touchez **Restaurer** à côté de celui que vous voulez.
3. Confirmez. Les fichiers modifiés depuis sont remplacés.

Les points de restauration apparaissent aussi dans la discussion et dans la chronologie de l'exécution, avec un bouton **Restaurer**.

Chaque ordinateur conserve ses 20 derniers points de restauration ou ceux des 7 derniers jours, selon ce qui est le moins. Les plus anciens sont supprimés.

## Vue en direct

La vue en direct diffuse l'écran d'un ordinateur avec bureau vers l'app via WebRTC. Ouvrez-la depuis l'onglet **Écran** (**Ouvrir la vue en direct**, ou **Réveiller et regarder en direct** s'il est en veille), depuis **Vue en direct** dans le menu d'un ordinateur, ou depuis la demande d'aide d'un bot. L'ouvrir réveille un ordinateur en veille.

L'écran de l'ordinateur passe en premier. Une puce d'état dans l'en-tête indique **En direct**, **Captures d'écran**, **Connexion…**, **Reconnexion…** ou **En pause**, avec la latence pendant le direct ; touchez-la pour plus de détails. Sur les grands écrans, la vue en direct s'affiche directement dans le panneau latéral. Touchez **Plein écran** pour l'agrandir et **Revenir au panneau latéral** pour revenir. Tournez votre téléphone à l'horizontale pour un écran plus grand : les commandes passent dans les bandes noires sur le côté.

Si votre réseau bloque la vidéo en direct, la vue se rabat sur **Captures d'écran**, qui se mettent à jour environ une fois par seconde.

Si la vidéo en direct est coupée alors qu'elle était en cours (redémarrage du serveur pour une mise à jour, ou micro-coupure réseau), la puce indique **Reconnexion…** et la vue réessaie pendant environ 45 secondes, avec des captures d'écran entre-temps. Si elle n'y parvient pas, elle reste sur les captures d'écran avec **Réessayer**. Si vous aviez le contrôle, vous le récupérez.

Après 5 minutes sans action, et sans bot au travail sur l'ordinateur, la vue en direct demande **Vous regardez toujours ?**. Sans réponse, elle affiche **En pause par économie d'énergie**, pour que l'ordinateur puisse se mettre en veille ; **Reprendre** le réveille. Le flux se met aussi en pause quand l'app est en arrière-plan.

### Le dock

Les commandes se trouvent dans un dock en bas, à portée de pouce. Pendant que vous regardez, il indique qui a l'écran et affiche **Prendre le contrôle**. Quand vous avez le contrôle :

| Action | Ce qu'elle fait |
| --- | --- |
| **Clavier** | Ouvre le clavier de votre téléphone. Entrée envoie Retour sur l'ordinateur. Écrans tactiles uniquement. |
| **Clic droit au prochain toucher** | Transforme votre prochain toucher en clic droit. Écrans tactiles uniquement. |
| **Coller** | Envoie le presse-papiers de votre appareil à l'ordinateur et appuie sur Ctrl+V. |
| **Copier** | Appuie sur Ctrl+C sur l'ordinateur et place le texte copié dans le presse-papiers de votre appareil. |
| **Terminal et fichiers** | Permet au bot de continuer à utiliser son terminal et ses fichiers pendant que vous avez l'écran. Désactivé tant que vous ne l'activez pas. |
| **Rendre le contrôle** | Rend le contrôle au bot. |

**Plus** (**⋯**) contient **Enregistrer la capture**, ainsi que **Enseigner une tâche** quand vous avez le contrôle.

## Prendre le contrôle et le rendre

À tout moment, vous pouvez prendre la souris et le clavier au bot.

1. Dans la vue en direct, touchez **Prendre le contrôle**. L'état devient **Vous avez le contrôle**.
2. Faites ce dont vous avez besoin, par exemple vous connecter.
3. Touchez **Rendre le contrôle**. Vous pouvez ajouter une **Note pour le bot**, par exemple « Je me suis connecté, continue ».
4. Confirmez avec **Rendre le contrôle**.

Pendant que vous avez le contrôle, le bot est en pause. Ses actions dans le navigateur et sur le bureau attendent, tout comme ses commandes shell et ses opérations sur les fichiers. Rien de ce que vous tapez ou voyez n'est envoyé au bot. Quand vous rendez le contrôle, le bot lit votre note et regarde de nouveau l'écran avant de continuer. Pendant qu'il attend, la discussion indique **En attendant que vous rendiez le contrôle de l'écran**.

Si le bot a du travail de terminal ou de fichiers à faire entre-temps, touchez **Terminal et fichiers** dans le dock. Il poursuit ce travail, et la discussion l'indique, tandis que ses actions dans le navigateur et sur le bureau vous attendent toujours. Laissez cette option désactivée quand vous tapez quelque chose de privé : depuis un terminal, un bot pourrait regarder l'écran.

Le contrôle revient automatiquement au bot après 15 minutes sans action de votre part. Une seule personne peut avoir le contrôle à la fois. Les autres voient **Quelqu'un d'autre a le contrôle** et ne peuvent que regarder.

### Quand un bot demande de l'aide

Un bot peut vous demander de prendre la main, par exemple sur une page de connexion ou un CAPTCHA. Vous recevez une notification, et la discussion affiche la demande avec **Prendre le contrôle**. La vue en direct affiche « Le bot demande : ... » avec la raison. Prenez le contrôle et rendez-le comme ci-dessus, ou touchez **Ignorer** pour refuser. Une demande à laquelle personne ne répond expire au bout de 24 heures.

Sur une page de connexion ordinaire (une adresse e-mail ou un nom d'utilisateur et un mot de passe), la carte affiche aussi **Partager l'identifiant**. Touchez-le, saisissez l'identifiant dans la carte, puis touchez **Enregistrer et se connecter**. Le bot se connecte alors tout seul :

- L'identifiant va dans le coffre. Le bot ne le voit jamais ; il écrit seulement un espace réservé, qui est rempli sur ce site et ses sous-domaines, et nulle part ailleurs.
- **Mémoriser pour la prochaine fois** est activé au départ, pour que le bot puisse réutiliser l'identifiant plus tard. Désactivez-le, et l'identifiant est supprimé à la fin de cette tâche. Un identifiant enregistré figure avec vos autres secrets dans les réglages de l'espace de travail, où vous pouvez le supprimer.
- Seul le bot qui l'a demandé peut l'utiliser.
- Un identifiant que vous avez choisi de mémoriser peut être retrouvé lors d'une tâche ultérieure, et uniquement sur ce site.
- Si le site affiche ensuite un CAPTCHA, une page de vérification ou demande un code, le bot vous demande finalement de prendre le contrôle.

Google, Apple, Microsoft, les banques et les simples CAPTCHA ne proposent jamais que **Prendre le contrôle** : ils bloquent les connexions automatisées ou demandent des vérifications que vous seul pouvez faire.

## Dossiers de l'ordinateur d'équipe

Sur un ordinateur d'équipe, chaque bot travaille dans son propre dossier, `~/workspace/bots/<name>`, et `~/workspace/shared` contient ce que les bots partagent. Les deux sont créés la première fois que le bot en a besoin.

- Le nom du dossier vient du nom du bot, comme `research-bot`, avec `-2`, `-3` et ainsi de suite si deux bots entrent en conflit. Il est conservé quand vous renommez le bot, pour que ses fichiers ne bougent pas.
- Les commandes du bot démarrent dans son propre dossier. Les chemins commençant par `shared/` ou `bots/` pointent dans l'espace de travail : chaque bot atteint donc le dossier partagé de la même façon.
- C'est une convention, pas une cloison. Les bots d'un ordinateur d'équipe partagent un même utilisateur Linux et peuvent techniquement accéder aux dossiers des autres. Donnez un ordinateur privé à un bot quand il a besoin d'une vraie séparation.

### Utilisateurs du bureau simultanés

Un ordinateur d'équipe a un seul écran. **Utilisateurs du bureau simultanés** (de 1 à 10, 1 par défaut) limite le nombre de bots qui utilisent les outils du bureau en même temps. Quand l'écran est occupé, les autres bots continuent à travailler avec le shell, les fichiers et le navigateur. Les administrateurs le modifient depuis le menu **Plus** de l'ordinateur d'équipe dans **Réglages → Avancé → Ordinateurs**.

## Réseau et trafic sortant

Avec le fournisseur Docker par défaut, un ordinateur n'a pas d'accès direct à internet. Tout son trafic passe par le proxy de sortie de Casama, qui :

- autorise le HTTP et le HTTPS sortants vers les adresses publiques ;
- refuse les adresses privées, de bouclage, link-local (métadonnées cloud comprises), CGNAT, multicast et réservées. Il vérifie l'adresse à laquelle il se connecte réellement, pour que des astuces DNS ne puissent pas le contourner ;
- n'a aucune route pour les autres trafics. SSH et les autres protocoles non HTTP ne peuvent pas atteindre internet : clonez donc les dépôts en HTTPS ;
- applique des limites de connexions et de bande passante par ordinateur.

Les ordinateurs ne peuvent pas se joindre entre eux ni atteindre les services internes de Casama.

## Utiliser les ordinateurs depuis la CLI

La [CLI](/develop/cli) travaille par défaut avec l'ordinateur d'équipe, ou avec un autre via `--computer` :

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Limites

- Les commandes shell expirent après 10 minutes par défaut ; un bot peut demander jusqu'à 1 heure pour une commande.
- Les actions du navigateur expirent après 90 secondes, et les actions sur le bureau après 60 secondes.
- La taille de disque de 10 Go n'est pas encore appliquée avec le fournisseur Docker.
- Les points de restauration enregistrent à chaque fois tout le dossier personnel, et pas seulement ce qui a changé.
- Les ordinateurs personnels (le vôtre, via l'app de bureau) n'ont pas d'onglet **Gérer**. Voir [Votre propre ordinateur](/guide/companion).
- Les bots travaillent surtout à partir de l'arbre d'accessibilité de l'écran et d'instantanés des pages. Les captures d'écran qu'ils prennent sont enregistrées comme fichiers, et les modèles qui lisent les images voient aussi les deux plus récentes d'une exécution.
- Sur E2B et Daytona, les ordinateurs ont leur propre accès à internet : le blocage des plages privées par le proxy de sortie ne s'y applique donc pas.
- L'app n'a pas de réglage pour des listes de domaines autorisés ou refusés par espace de travail.

Pour tous les délais et plafonds de Casama, voir [Limites](/guide/limits).

## Voir aussi

- [Votre propre ordinateur](/guide/companion)
- [Navigateur intégré](/guide/in-app-browser)
- [Enseigner par l'exemple](/guide/teach)
- [Agents de code](/guide/coding-agents)
- [Ordinateurs en auto-hébergement](/self-hosting/computers)
- [Autonomie et approbations](/guide/autonomy)
- [Limites](/guide/limits)
- [Des agents d'utilisation d'ordinateur que vous pouvez regarder et dont vous pouvez prendre le contrôle](https://casama.ai/learn/what-is-a-computer-use-agent) (sur casama.ai)
