# Les bots sur l'écran verrouillé

Quand vous lancez quelque chose avec un bot sur votre téléphone, sa progression vous suit sur l'écran verrouillé (une Activité en direct sur iPhone, une notification en direct sur Android) : vous pouvez poser le téléphone et voir quand même où il en est.

## iPhone : Activités en direct

Chaque exécution que vous lancez reçoit une Activité en direct :

- **Sur l'écran verrouillé** (et en mode En veille) : le bot, ce qu'il fait en mots simples (« Recherche sur le web »), depuis combien de temps il travaille et combien d'étapes il a faites. **Arrêter** et **Ouvrir** se trouvent en dessous.
- **Dans la Dynamic Island** : le logo du bot et un petit indicateur de progression, avec le temps écoulé. Touchez-la longuement pour voir le bot, son étape et les boutons.
- **Votre OK est requis** : l'activité devient orange et propose **Autoriser**, **Refuser** et **Vérifier**. Autoriser et Refuser répondent sur place, après Face ID ou votre code, sans ouvrir Casama. Vérifier ouvre la demande dans Casama pour la lire en entier. Une demande à risque élevé ne propose que Vérifier, pour que vous voyiez toujours ses détails d'abord. La notification de la demande vibre quand même une fois ; l'activité n'émet jamais de son.
- **Terminé** : elle reste sur l'écran verrouillé pendant 15 minutes, puis disparaît d'elle-même. Une exécution que vous avez arrêtée disparaît aussitôt.

Touchez l'activité pour ouvrir la discussion du bot. **Arrêter** arrête le bot sur place, sans ouvrir Casama (pas besoin de Face ID : arrêter est toujours sans risque). Si Casama ne peut pas le faire sur place, par exemple juste après un redémarrage du téléphone, l'app s'ouvre et le fait. Autoriser, Refuser et Arrêter nécessitent iOS 17 ou une version ultérieure.

Elle reste à jour même quand Casama est fermé : le serveur envoie chaque nouvelle étape (au plus une toutes les quelques secondes) et envoie aussitôt quand le bot a besoin de vous ou termine. Si aucune mise à jour n'est arrivée depuis deux minutes, l'activité s'estompe et affiche **Ouvrez Casama pour voir les dernières infos**. Les exécutions encore en cours quand vous ouvrez Casama retrouvent leur activité, y compris celles qu'iOS a arrêtées au bout de 8 heures.

Les exécutions lancées sur ce téléphone, ou encore en cours quand vous ouvrez l'app, sont affichées. Celles que vous lancez sur un autre appareil, comme votre Mac ou l'app web, le sont aussi : quelques secondes après le début, le serveur les affiche aussi sur votre téléphone (consultez [Les bots lancés ailleurs](#bots-you-start-elsewhere)). Les routines n'occupent pas votre écran verrouillé.

### Désactiver

Les Activités en direct sont un réglage de l'iPhone : **Réglages → Casama → Activités en direct**. Quand elles sont désactivées, l'app affiche quand même chaque exécution dans Casama.

## Android : une notification en direct

Chaque exécution que vous lancez reçoit une notification qui reste affichée pendant que le bot travaille :

- **Sur Android 16 et versions ultérieures**, elle devient une **Live Update** : une puce dans la barre d'état avec le temps écoulé (ou **Vous attend** pendant que le bot attend votre réponse), et une carte en haut du volet des notifications et sur l'écran de verrouillage.
- **Sur les versions plus anciennes d'Android**, ou si les Live Updates sont désactivées pour Casama, c'est une notification ordinaire qui reste en haut avec le bot, son étape et le temps écoulé. Développez-la pour voir les étapes déjà faites.
- **Boutons :** **Arrêter** et **Ouvrir** pendant qu'il travaille. Quand il a besoin de votre OK : **Autoriser**, **Refuser** et **Vérifier** (une demande à risque élevé ne propose que Vérifier). Arrêter, Autoriser et Refuser fonctionnent sans mettre Casama au premier plan, une fois le téléphone déverrouillé ; si Casama n'est pas lancé, ils l'ouvrent là où vous pouvez terminer.
- **Terminé :** elle n'est plus épinglée et s'efface d'elle-même au bout de 15 minutes. Une exécution que vous avez arrêtée disparaît aussitôt. Balayez-la et elle ne reviendra pas pour cette exécution.

Elle n'émet jamais de son : c'est la notification de la demande elle-même qui vous prévient. Elle reste à jour même quand Casama est fermé, grâce au serveur, comme sur iPhone.

Le widget **Bot** affiche le bot en cours, son étape et **Arrêter** pendant qu'une tâche tourne. Pour tous les widgets, consultez [Widgets et commandes](./widgets). Sur une montre, consultez [Casama sur Apple Watch](./apple-watch) et [Casama sur Wear OS](./wear-os).

### Désactiver

Appuyez longuement sur la notification, ou allez dans **Paramètres → Applications → Casama → Notifications** : désactivez **Bots au travail** pour masquer ces notifications, ou désactivez les Live Updates pour garder le type ordinaire.

## Les bots lancés ailleurs

Lancez un bot sur votre Mac, dans l'app web ou sur un autre téléphone, et quelques secondes plus tard il apparaît aussi sur l'écran verrouillé de ce téléphone, avec les mêmes mises à jour et le même Terminé. Un téléphone qui affiche déjà l'exécution n'en reçoit pas une deuxième. Sur iPhone, il faut iOS 17.2 ou une version ultérieure.

Pour ne pas afficher sur ce téléphone les exécutions d'autres appareils, désactivez **Réglages → App → Bots lancés ailleurs** dans Casama. Les exécutions lancées sur ce téléphone s'affichent toujours. Si vous partagez un téléphone, ce réglage suit la dernière personne connectée, et s'arrête quand vous vous déconnectez.

## Ce qui s'affiche sur l'écran verrouillé

Sur les deux téléphones : le nom du bot, son étape en termes généraux et les durées. Jamais ce qu'il recherche, les noms de fichiers, les sites, les messages ni l'objet d'une demande : tout cela reste dans l'app. Sur un serveur auto-hébergé avec **Notifications privées** activé, même le nom du bot et son étape ne quittent pas votre serveur (consultez [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access#notifications)).
