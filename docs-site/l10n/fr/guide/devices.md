# Connexions de l'appareil et santé

Les connexions de l'appareil permettent à vos bots d'utiliser des données personnelles de votre téléphone ou de votre ordinateur, comme votre calendrier, vos contacts et des résumés de santé quotidiens. Utilisez-les quand vous voulez qu'un bot s'organise en fonction de votre emploi du temps, retrouve un contact ou remarque que vous avez moins dormi que d'habitude. Ces données n'appartiennent qu'à vous : même les administrateurs de l'espace de travail ne peuvent pas les voir.

## Partager des données depuis un appareil

1. Sur l'appareil, ouvrez **Réglages** → **Avancé** → **Connexions de l'appareil**.
2. Activez un type de données. La demande d'autorisation du système n'apparaît qu'à ce moment-là.
3. Réglez éventuellement **Conserver pendant** et **Modèles privés uniquement** (voir ci-dessous).

Chaque type est désactivé tant que vous ne l'activez pas. Activer un type ne donne encore accès à aucun bot.

## Laisser un bot le lire

La première fois qu'un bot a besoin d'un type de données, il le demande dans la discussion : « Anna aimerait utiliser votre calendrier ». Touchez **Autoriser** ou **Pas maintenant**. Le bot continue dans les deux cas.

Vous pouvez aussi autoriser un bot avant qu'il ne demande : dans **Connexions de l'appareil**, ouvrez **Avancé**, puis sous le type, touchez **Autoriser un bot** et choisissez-en un. Les bots autorisés s'y affichent aussi. Touchez **×** à côté d'un bot pour lui retirer l'accès.

Les règles :

- Un bot ne lit les données de votre appareil que dans les exécutions qui agissent pour vous : vos propres discussions et vos propres routines. Un collègue qui discute avec le même bot n'obtient rien.
- Vous ne pouvez autoriser que les bots auxquels vous avez accès.
- Si votre appareil a été en ligne dans les 15 dernières minutes, le bot lui demande d'abord une lecture à jour et attend jusqu'à 10 secondes. Sinon, il obtient les résumés stockés les plus récents, avec leur ancienneté.
- Chaque lecture apparaît dans la chronologie de l'exécution : quel type, combien d'éléments, quelles dates et quels appareils.
- Les données de l'appareil arrivent chez le bot marquées comme non fiables, puisque les titres d'agenda et les textes similaires viennent d'autres personnes.

## Quand l'autorisation du téléphone est désactivée

Autoriser un bot est un interrupteur ; l'autorisation propre à votre téléphone en est un autre. Si Casama ne peut pas lire votre position, vos calendriers, vos contacts ou vos données de santé parce que l'autorisation du téléphone est désactivée, le bot affiche une carte avec un bouton qui fait apparaître la demande du système ou la bonne page de réglages. Si vous le touchez sur un autre appareil, votre téléphone reçoit une notification : touchez-la sur le téléphone pour terminer. Réglages → Autorisations liste toutes les autorisations que Casama utilise sur l'appareil que vous utilisez.

Trois autorisations fonctionnent différemment des autres :

- **Santé sur iPhone :** iOS n'affiche sa fiche Santé qu'une seule fois et n'indique jamais à une app quelles lectures ont été refusées. Ensuite, **Ouvrir Santé** ouvre l'app Santé : touchez votre photo, puis **Apps**, puis **Casama**, et activez ce que vos bots peuvent lire. La ligne s'affiche comme activée dès que Casama peut lire vos pas.
- **Santé sur Android :** l'app sur Google Play n'a pas encore Santé (voir [Données de santé](#health-data)). Dans une version compilée avec, la ligne vérifie ce que Health Connect a réellement accordé, et propose d'installer Health Connect s'il est absent.
- **Position « Toujours » sur iPhone :** la ligne demande **Toujours** en plus de **Lorsque l'app est active**. iOS ne propose cette extension qu'une fois ; ensuite, la ligne ouvre Réglages.

## Ce que chaque plateforme partage

| Type              | iOS | Android | macOS | Windows | Linux | Ce qui est partagé                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Calendrier          | Oui | Oui     |       |         |       | Un résumé par jour, d'hier jusqu'à 30 jours à l'avance |
| Contacts          | Oui | Oui     | Oui   |         |       | Noms, numéros de téléphone et adresses e-mail             |
| Données de santé       | Oui | Oui     |       |         |       | Résumés quotidiens et des séances d'entraînement (voir ci-dessous)              |
| Lieux            | Oui | Oui     |       |         |       | Arrivées et départs de lieux nommés (iOS) ; le lieu nommé où vous vous trouvez pendant que Casama est ouvert (Android) |
| Notifications     |     | Oui     |       |         |       | Notifications des apps que vous choisissez                     |
| Activité de l'ordinateur |     |         | Oui   | Oui     | Oui   | Minutes par app et principaux titres de fenêtres, par heure      |

L'app web ne partage pas de données d'appareil. Les résumés de calendrier contiennent jusqu'à 100 événements par jour. Les données sont actualisées quand l'app s'ouvre ou revient au premier plan.

Les lieux et les notifications servent surtout aux déclencheurs liés à l'appareil, comme « quand je quitte le travail ». Voir [Routines](/guide/routines). L'activité de l'ordinateur fait partie du contexte du bureau. Voir [Votre propre ordinateur](/guide/companion).

## Les bots qui ajoutent des événements

Un bot peut ajouter un événement à votre calendrier. Avec l'autonomie par défaut, il le fait sans demander ; réglez le bot sur **Demander avant d'agir** si vous voulez approuver chaque événement. L'événement va dans le calendrier modifiable par défaut de l'appareil vu le plus récemment. Si cet appareil ne répond pas dans les 20 secondes, le bot est informé que l'ajout se fera quand l'appareil sera de nouveau en ligne.

## Données de santé

Santé connecte Apple Health sur iPhone et iPad. Sur Android, elle lit Health Connect, mais l'app sur Google Play laisse cela de côté pour l'instant, et cela reviendra dans une version ultérieure ; une version que vous compilez vous-même l'active avec `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Elle ne partage que des résumés, jamais de mesures brutes comme une série de fréquences cardiaques ou des phases de sommeil. Le serveur refuse tout le reste.

| Résumé | Ce qu'il contient                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Jour     | Début, fin, minutes et minutes par phase du sommeil ; pas ; énergie active ; nombre de séances ; fréquence cardiaque au repos ; variabilité de la fréquence cardiaque ; poids |
| Séance d'entraînement | Activité, début, fin, minutes, énergie, distance et fréquence cardiaque moyenne                                             |

Votre appareil calcule lui-même ces résumés. Le sommeil compte pour la matinée où il se termine. Les envois couvrent les 7 derniers jours à chaque ouverture ou retour de l'app : une matinée manquée est donc rattrapée.

**Suivi du cycle**, **Glycémie** et **Tension artérielle** sont des interrupteurs distincts sous Santé, désactivés par défaut. Leurs autorisations système ne sont demandées que lorsque vous les activez, et le serveur les ignore si vous ne l'avez pas fait.

Quand un bot lit des données de santé, chaque jour est comparé à vos 30 jours précédents (avec au moins 5 jours antérieurs), en termes simples : « inférieur à votre habitude », « proche de votre habitude » ou « supérieur à votre habitude ». Les bots ne donnent jamais de conseils médicaux.

::: warning Données de santé et chiffrement
Sur Casama Cloud, les données de santé ne sont stockées que lorsque le chiffrement au repos est activé pour un espace de travail dont vous êtes propriétaire. Sinon, l'envoi est refusé avec « Health data needs encryption at rest ». Les serveurs auto-hébergés en décident avec `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` ou `off` ; `auto` l'exige quand la facturation est activée). Voir [Confidentialité et données](/guide/privacy).
:::

## Réglages de confidentialité par type

| Réglage                  | Ce qu'il fait                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Conserver pendant**             | Durée de conservation des mesures : **En direct uniquement**, 7, 30 ou 90 jours, ou un an quand c'est la valeur par défaut |
| **Modèles privés uniquement**  | Seuls les bots dont tous les modèles tournent sur cette machine ou sur un réseau privé peuvent les lire            |

Par défaut, la conservation est d'un an pour le calendrier, les contacts et la santé, et de 90 jours pour les lieux et les notifications. Avec **En direct uniquement**, une lecture à jour est transmise au bot sans être stockée.

**Modèles privés uniquement** prend en compte tous les modèles de la configuration du bot, modèles de secours compris. Chacun doit utiliser une clé dont l'adresse est locale ou privée, comme `localhost`, une plage d'IP privée, ou un nom en `.local` ou `.internal`.

## Désactiver et oublier

- Désactiver un type supprime ses mesures stockées.
- **Oublier cet appareil**, sous **Vos autres appareils**, supprime tout ce que cet appareil a partagé.
- Les mesures expirées sont supprimées automatiquement.
- Un export de confidentialité inclut vos appareils, vos mesures et les autorisations des bots, et la suppression de votre compte efface immédiatement les données des appareils.

Chaque mesure d'appareil est chiffrée au repos avec la clé du plus ancien espace de travail dont vous êtes propriétaire et où le chiffrement est activé, s'il en existe un.

## Limites

- Les rappels et les photos n'ont pas encore de collecteur dans l'app : ils n'apparaissent donc pas dans **Connexions de l'appareil**. Un bot qui demande à ajouter un rappel ne peut pas aller au bout.
- Le calendrier sous macOS, Windows et Linux n'est pas encore collecté.
- Il n'y a pas d'actualisation en arrière-plan pour le calendrier, les contacts et la santé. Les données se mettent à jour quand vous ouvrez l'app.
- Les collecteurs n'ont pas encore tous été vérifiés sur de vrais téléphones.

## Voir aussi

- [Routines](/guide/routines)
- [Votre propre ordinateur](/guide/companion)
- [Confidentialité et données](/guide/privacy)
- [Autonomie et approbations](/guide/autonomy)
