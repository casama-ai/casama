# Un navigateur que vos bots peuvent utiliser sur votre téléphone, votre Mac ou votre ordinateur Linux

Vos bots naviguent déjà sur leur propre ordinateur. Sur iPhone, iPad, Android, Mac (macOS 14 et versions ultérieures) et Linux (avec WebKitGTK 4.1, version 2.40 ou plus récente), ils peuvent aussi utiliser un petit navigateur directement dans Casama, sous vos yeux.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Quand il est utilisé

Pour les recherches ordinaires et les routines en arrière-plan, les bots continuent d'utiliser leur propre ordinateur pour pouvoir travailler pendant que vous faites autre chose. Casama utilise ou propose le navigateur de votre appareil quand c'est utile :

- **Vous le demandez.** Dites « ouvre booking.com sur mon téléphone », « sur mon Mac », « sur mon ordinateur » ou « ici ».
- **Un site nécessite votre connexion ou bloque l'ordinateur du bot.** Casama affiche une carte **Choix du navigateur** directement dans la discussion : **Sur ce téléphone / Sur ce Mac / Sur cet ordinateur**, **Dans votre Chrome** (si Casama pour Chrome est en ligne) ou **Sur l'ordinateur de votre bot**, avec **Mémoriser pour ce site**. Même quand un site utilise une page de blocage que Casama n'a pas reconnue automatiquement, le bot propose cette carte pour que vous décidiez.
- **Un site que vous avez mémorisé pour cet appareil.** Une fois que vous avez choisi « Mémoriser pour ce site » (ou ajouté un site dans les Réglages), vos bots l'y ouvrent directement sans demander.
- **Vous avez choisi « Toujours cet appareil ».** Dans ce cas, chaque page qu'un bot ouvre dans une discussion que vous avez ouverte s'affiche dans ce navigateur : vous voyez donc tout ce qu'il fait. Son propre ordinateur n'est utilisé que lorsque vous le demandez, pour ce que ce navigateur ne sait pas faire, ou quand vous n'êtes pas dans la discussion (les routines continuent d'y tourner).

## Le bouton du navigateur

Un **bouton en forme de globe** se trouve dans la barre supérieure de la discussion d'un bot, à côté du bouton d'appel, partout où le navigateur de cet appareil est prêt. Touchez-le pour ouvrir le navigateur : la page qu'utilise un bot, ou sinon votre propre navigation avec un champ d'adresse. Appuyez longuement dessus (clic droit sur un ordinateur) pour **Les bots naviguent ici**, le même interrupteur que **Toujours cet appareil** dans les Réglages. Le bouton est coloré tant qu'il est activé.

Si la même discussion est ouverte sur plusieurs appareils (par exemple votre téléphone et votre Mac ou ordinateur Linux), Casama ouvre le navigateur intégré sur l'appareil depuis lequel vous avez envoyé votre dernier message.

## Configuration et réglages

Il n'y a pas d'étape d'association manuelle : dès que vous vous connectez sur un téléphone, un Mac ou un ordinateur Linux compatible, il est prêt pour tous vos bots. Vous pouvez l'ajuster à tout moment dans **Réglages → Connexions de l'appareil → Navigateur sur ce téléphone** (ou **Navigateur sur ce Mac** / **Navigateur sur cet ordinateur**) :

- **Quand un bot a besoin d'un navigateur :** **Toujours cet appareil**, **Demander si utile** (par défaut), **Toujours l'ordinateur du bot** ou **Préférer cet appareil** (connexions et sites bloqués uniquement).
- **Bots qui peuvent l'utiliser :** **Tous vos bots** (par défaut), ou désactivez cette option pour choisir des bots un par un.
- **Sites :** voir et supprimer les sites mémorisés (**Toujours**, **Ordinateur du bot (ne pas demander)** ou **Jamais**).
- **Se connecter à un site :** ouvrez vous-même un site, connectez-vous, puis touchez **Laisser mes bots utiliser ce site**. Rien de ce que vous parcourez vous-même n'est envoyé nulle part.
- **Effacer les données de navigation :** déconnecte ce navigateur de tous les sites.

## Pendant qu'un bot y travaille

- Sur les téléphones et les fenêtres étroites, une petite carte dans la discussion montre la page ; touchez-la pour l'afficher en entier. Sur les grands écrans (tablettes, Mac et Linux), le navigateur s'ouvre dans le panneau latéral à côté de la discussion, avec des boutons-icônes pour **Prendre le contrôle**, **Rendre le contrôle** et **Arrêter**.
- Pendant qu'un bot pilote la page, un cadre lumineux aux couleurs de votre marque entoure la page et le curseur du bot montre où il clique et écrit. Quand le bot s'arrête pour poser une question ou vous passer la main, le cadre devient orange fixe. (Avec Réduire les animations activé, le cadre reste fixe.)
- **Touchez ou cliquez sur la page et le bot se met en pause.** Touchez **Rendre le contrôle** quand vous avez terminé.
- Avant une étape qui envoie, publie, supprime, partage ou connecte, le bot demande. Quand votre message lui demandait de vous inscrire ou de vous connecter (« inscris-moi sur sitegpt.ai »), cela vaut accord pour le bouton d'inscription ou de connexion du site qu'il a ouvert à cette fin, dans cette exécution uniquement ; tout le reste demande quand même.
- **Connexion :** quand un site demande un identifiant, le bot affiche une carte de connexion avec **Se connecter sur la page** (vous prenez le contrôle et le saisissez vous-même) ou **Partager l'identifiant** (enregistré dans le coffre pour ce bot et ce site, pour que Casama ne le remplisse que sur l'hôte de ce site ; le bot ne voit jamais le mot de passe). Google, Apple, Microsoft et PayPal vous demandent toujours de vous connecter vous-même sur la page.
- Les achats et les changements de mot de passe, c'est à vous de les terminer : le bot s'arrête et vous dit ce qu'il reste à faire.
- C'est vous qui saisissez les numéros de carte. **Codes reçus par e-mail :** quand un site envoie un code à usage unique par e-mail pendant que le bot vous inscrit, le bot peut le trouver dans sa propre boîte mail, dans votre Gmail ou Outlook connecté, ou dans un code que vous avez tapé dans la discussion. Casama le saisit sur le site qui l'a envoyé, une seule fois, pendant cette exécution ; il n'est jamais saisi sur un autre site, et le bot ne le voit jamais. Tout autre champ de code, c'est à vous de le remplir.
- **À vous de jouer :** quand une étape a besoin de vous, le bot indique d'abord dans la discussion ce qu'il faut faire (par exemple « Saisissez le code reçu par e-mail dans le champ, puis touchez Rendre le contrôle »), la page affiche la même ligne, et le bot attend **Rendre le contrôle**. Il ne vous demande chaque champ qu'une seule fois.
- Un bot ne voit jamais les mots de passe, les numéros de carte ni les codes. Dans ses réponses, l'adresse e-mail et le téléphone de votre propre compte apparaissent sous la forme « votre e-mail » et « votre téléphone ».
- **Arrêter** y met fin immédiatement.

## Bon à savoir

- **Téléphones :** fonctionne tant que la discussion est ouverte à l'écran, et garde l'écran de votre téléphone allumé pendant que le bot travaille. Si votre connexion est brièvement coupée ou si vous passez un instant à autre chose, Casama attend jusqu'à 30 secondes que l'appareil revienne avant de s'arrêter.
- **Mac et Linux :** fonctionne tant que la fenêtre de Casama est ouverte, même derrière une autre app. Fermer ou réduire la fenêtre, ou quitter l'app, l'arrête. Le Mac nécessite **macOS 14 ou version ultérieure** ; Linux utilise **WebKitGTK 4.1 (2.40 ou plus récent)** de l'ordinateur et démarre normalement sans lui (Réglages → Connexions de l'appareil affiche la commande d'installation pour votre distribution s'il n'est pas installé). Sous Linux X11, la page en direct s'affiche dans l'app avec un curseur natif ; sous Wayland, la vue affiche des captures d'écran en direct et ouvre une fenêtre séparée quand vous prenez le contrôle ou vous connectez.
- **Windows :** utilisez [Casama pour Chrome](/guide/chrome) pour votre propre navigateur connecté.
- Les connexions restent dans le magasin de cookies propre à Casama sur votre appareil ; les connexions de Safari et de Chrome ne sont pas partagées.
- Les sites bancaires, de santé, de gestionnaires de mots de passe et de pièces d'identité officielles restent désactivés tant que vous n'activez pas un type, et chaque visite demande alors votre accord.
- Se déconnecter dissocie automatiquement votre appareil. Les administrateurs de l'espace de travail peuvent désactiver la fonction dans **Réglages de l'espace de travail → Confidentialité**.

## Voir aussi

- [Ordinateurs](/guide/computers)
- [Votre propre ordinateur](/guide/companion)
- [Casama pour Chrome](/guide/chrome)
- [Confidentialité et sécurité](/guide/privacy)
