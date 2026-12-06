# Les bots dans l'encoche et la barre des menus

Sur un Mac, Casama vous tient au courant depuis le haut de l'écran, quelle que soit l'app au premier plan : la progression d'un bot autour de la caméra (l'encoche) et dans la barre des menus. Vous pouvez répondre à une demande, arrêter un bot ou lui demander quelque chose sans ouvrir la fenêtre de Casama.

## Fermer la fenêtre

Fermer la fenêtre de Casama laisse l'app tourner dans la barre des menus, pour que vos bots puissent toujours vous joindre. **Cmd+Q** quitte l'app. Cliquez sur l'icône du Dock, l'icône de la barre des menus ou l'encoche pour faire revenir la fenêtre.

## L'encoche

Pendant qu'un bot travaille sur quelque chose que vous avez lancé, l'encoche s'agrandit pour afficher son logo et un petit indicateur. Survolez-la (ou cliquez dessus) pour ouvrir la liste :

- **Au travail :** le bot, ce qu'il fait en mots simples (« Recherche sur le web »), depuis combien de temps il travaille, et **Arrêter**.
- **Votre OK est requis :** l'encoche s'ouvre d'elle-même, même si une autre app est au premier plan, et affiche ce que le bot demande à faire. **Autoriser** et **Refuser** y répondent sur place ; une demande à risque élevé propose aussi **Ouvrir** pour la lire en entier d'abord. Rien n'est jamais répondu sans un clic.
- **Vous demande de prendre le contrôle :** **Ouvrir** vous emmène sur l'ordinateur du bot.
- **Terminé :** l'état s'affiche deux secondes, puis l'encoche revient au repos.

L'encoche affiche aussi les demandes qui vous sont adressées depuis l'exécution de quelqu'un d'autre, comme la routine d'un collègue.

### Demander depuis l'encoche

Ouvrez l'encoche et tapez dans **Demander à un bot…**. Le message va au dernier bot sollicité (choisissez-en un autre dans le menu à côté), l'encoche se ferme, et l'exécution s'affiche dans l'encoche comme les autres. Si le bot est injoignable, la fenêtre de Casama s'ouvre avec votre message.

Faites glisser des fichiers sur l'encoche pour interroger un bot à leur sujet : **Déposer pour demander à un bot** ouvre la Demande rapide avec les fichiers joints.

### Un appel vocal dans l'encoche

Pendant un appel vocal avec un bot, l'encoche l'affiche : le logo du bot, un indicateur de niveau qui bouge avec la personne qui parle, et la durée de l'appel. Survolez-la pour **Couper le son** (ou **Réactiver le son**) et **Raccrocher**, qui font la même chose que les boutons de l'écran d'appel. Raccrocher enregistre la transcription dans la discussion, comme d'habitude. Cliquez sur le nom du bot pour faire revenir la fenêtre d'appel.

### Les Mac sans encoche

Sur un Mac sans encoche, ou sur un écran externe, une petite pastille la remplace en haut de l'écran pendant qu'un bot travaille, et disparaît quand il ne se passe rien.

## La barre des menus

L'icône Casama dans la barre des menus porte un point quand quelque chose vous attend. Cliquez dessus pour la même liste, plus **Demande rapide…**, **Ouvrir Casama**, **Réglages…** et **Quitter**.

## Windows et Linux : la zone de notification

Windows et Linux n'ont pas d'encoche : c'est l'icône Casama de la zone de notification qui porte la même liste. Cliquez dessus pour voir chaque bot au travail et ce qu'il fait, avec les mêmes boutons : **Arrêter** pendant qu'il travaille, **Autoriser** et **Refuser** quand il demande un OK, et **Ouvrir**. Les demandes qui vous sont adressées depuis l'exécution de quelqu'un d'autre (la routine d'un collègue) s'affichent aussi ici. L'info-bulle indique l'essentiel, et sous Linux le nom du bot (ou **Vous attend**) s'affiche à côté de l'icône. **Ouvrir Casama** et **Demande rapide…** se trouvent en bas.

Sous GNOME, l'icône a besoin d'une zone de notification. Ubuntu en fournit une avec l'extension **Ubuntu AppIndicators**, qui peut être désactivée : activez-la dans l'app Extensions, ou lancez `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. GNOME standard (Fedora et autres) nécessite l'extension AppIndicator and KStatusNotifierItem Support. Sans zone de notification, **Vous attend** dans la barre latérale de l'app affiche la même liste.

## Réglages

Sous **Réglages → App**, à côté de **Ouvrir à la connexion** :

| Réglage | Rôle |
|---|---|
| **Afficher les bots dans l'encoche** | Désactivez l'encoche pour ne garder que l'icône de la barre des menus. Activé par défaut |
| **Ouvrir l'encoche au survol** | Désactivé : cliquez sur l'encoche pour l'ouvrir. Activé par défaut |

## Confidentialité

- L'encoche n'apparaît jamais dans les captures d'écran, les enregistrements d'écran ni le partage d'écran : un bot qui regarde votre écran n'y lit jamais sa propre demande.
- Elle ne demande aucune nouvelle autorisation : ni accès à l'accessibilité, ni enregistrement de l'écran, ni surveillance de la saisie.
- Elle n'agit que sur des clics. Les autres apps ne peuvent pas appuyer sur ses boutons.

## Accessibilité

VoiceOver lit chaque ligne (le bot, ce qu'il fait, depuis combien de temps) et chaque bouton. Avec **Réduire les animations** activé, rien ne clignote, et l'encoche s'ouvre et se ferme avec un court fondu au lieu d'un rebond.
