# Pages

Une page est une petite page web qu'un bot publie pour vous : un rapport, un tableau de bord, un suivi, un site ou un jeu. Demandez-en une quand une réponse gagne à être regardée, conservée, jouée ou partagée plutôt que lue dans un message : un récapitulatif hebdomadaire des ventes, un suivi de projet, un itinéraire de voyage, un formulaire d'inscription, un petit jeu pour navigateur. Les pages s'ouvrent dans votre navigateur, restent privées jusqu'à ce que vous les partagiez, et sont conservées dans la [Bibliothèque](/guide/library).

## Demander une page à un bot

<ReelStrip :ids="['e1', 'e2']" />

Demandez-la dans la discussion, par exemple : « Fais une page qui suit nos bugs ouverts par gravité, et actualise-la chaque matin. »

Le bot écrit la page et la publie. La réponse affiche une carte de page (**Page · Toucher pour ouvrir**). Touchez-la pour ouvrir la page. Sous l'étape de publication du bot, **Afficher dans la bibliothèque** ouvre la Bibliothèque sur les sites et jeux de ce bot. Si vous redemandez plus tard une page existante dans une discussion, le bot la renvoie sous forme de carte à toucher pour l'ouvrir.

Une nouvelle page est privée, sauf si le bot a été invité à la partager avec l'espace de travail.

Une page peut s'actualiser d'elle-même selon une programmation. Le bot y associe une routine qui met à jour les données de la page sans toucher à la mise en page.

Pour modifier une page, demandez-le au bot, ou ouvrez-la dans la Bibliothèque et touchez **Modifier**. Le bot peut remplacer la mise en page, mettre à jour uniquement les données ou changer qui peut la voir. Les bots ne peuvent modifier que leurs propres pages.

## Sites et jeux

Pour un site ou un jeu avec ses propres images, sons, scripts et styles, le bot crée un dossier sur son ordinateur avec un `index.html` et publie le dossier entier. Demandez « un petit jeu auquel je peux jouer dans le navigateur » ou « un site d'une page pour mon entreprise ».

- Un site ou un jeu peut compter jusqu'à 300 fichiers et 25 Mo au total.
- Ses fichiers ne se chargent que depuis l'adresse de page de Casama. Rien ne peut être chargé depuis d'autres sites.
- Dans la Bibliothèque, le bouton principal d'un jeu est **Jouer** ; les autres pages affichent **Ouvrir**.
- Republier la page sous forme d'un seul fichier HTML supprime ses fichiers.

Pour mettre un site en ligne à une adresse que l'on peut taper, comme `crumb-bakery.<sites domain>`, ou sur votre propre domaine, utilisez **Publier sur le web**. Consultez [Sites et domaines](/guide/sites-and-domains).

Le code et les autres fichiers de travail restent sur l'ordinateur du bot. Pour garder une copie qui survive à l'ordinateur, demandez au bot de conserver le dossier dans votre Bibliothèque. Consultez [Projets](/guide/projects#files-and-code).

## Les pages qui recueillent des réponses

Une page peut recueillir des réponses : une feuille d'inscription, une confirmation de présence, un formulaire d'avis ou un quiz. Demandez-la, et dites ce qu'il faut faire de chaque réponse : « Fais une page de confirmation pour le dîner de samedi, et préviens-moi chaque fois que quelqu'un répond. »

- Les réponses ne vont qu'à l'adresse de la page elle-même, jamais à un autre site.
- Chaque réponse peut faire jusqu'à 64 Ko. Sur une page publique, chaque visiteur peut envoyer jusqu'à 20 réponses par heure.
- Le bot lit les réponses quand vous le demandez (« qui s'est inscrit jusqu'ici ? »). Si vous lui avez dit quoi faire de chaque réponse, une routine lance une exécution pour chaque nouvelle réponse. Consultez [Routines](/guide/routines).
- Les réponses peuvent être lues par la personne pour qui la page a été créée et par les personnes qui gèrent le bot, via le bot. Dans un espace de travail qui chiffre son contenu, elles sont chiffrées comme le reste du contenu. Consultez [Confidentialité](/guide/privacy#encrypt-workspace-content).

Les bots ont pour consigne de ne jamais demander de mots de passe, de numéros de carte ou d'autres secrets sur une page. Considérez les réponses d'une page publique comme venant d'inconnus.

Une page ne recueille des réponses que si le bot la publie ainsi. Les autres pages ne peuvent rien envoyer.

## Trouver et ouvrir des pages

- **Toutes les pages :** ouvrez la **Bibliothèque** et choisissez **Sites et jeux**.
- **Les pages d'un bot :** ouvrez son **Profil du bot** → **Bibliothèque**.
- **Depuis une discussion :** touchez la carte de page, ou appuyez longuement dessus (ou faites un clic droit) et choisissez **Afficher dans la bibliothèque**.

Les pages s'ouvrent dans le navigateur, jamais dans les écrans de l'app :

| Plateforme | Où une page s'ouvre |
| --- | --- |
| iOS | Safari View Controller, dans l'app |
| Android | Chrome Custom Tabs, dans l'app |
| macOS, Windows, Linux | Votre navigateur par défaut |
| Web | Un nouvel onglet |

Pour les pages privées et celles de l'espace de travail, l'app obtient un lien à usage unique valable 60 secondes et pour vous seulement. Votre navigateur garde ensuite l'accès à cette page pendant 30 minutes. L'accès est revérifié à chaque chargement : retirer l'accès de quelqu'un prend donc effet immédiatement.

## Partager une page

Chaque page a l'un de ces trois niveaux de visibilité :

| Visibilité | Qui peut l'ouvrir |
| --- | --- |
| **Moi uniquement** | La personne pour qui la page a été créée, plus les personnes qui gèrent le bot. |
| **Espace de travail** | Toutes les personnes qui peuvent voir le bot. |
| **Toute personne ayant le lien** | Toute personne ayant le lien public, connectée ou non. |

Pour rendre une page publique :

1. Ouvrez la page dans la **Bibliothèque**, puis ouvrez le menu **…** → **Qui peut voir** → **Toute personne ayant le lien**.
2. Confirmez **Rendre publique**. Le **Lien public** apparaît et est copié pour vous.

Les liens publics sont masqués aux moteurs de recherche, et chaque page publique permet à ses visiteurs de la signaler. Pour retirer un lien, passez la page en **Moi uniquement** ou **Espace de travail** ; l'ancien lien cesse de fonctionner. La rendre publique à nouveau crée un nouveau lien.

Un bot peut aussi partager une page. Rendre une page publique est une action à risque élevé, et la partager avec l'espace de travail une action à risque moyen. Les deux suivent l'autonomie du bot et toute règle d'action **Partage et invitations**. Consultez [Autonomie et approbations](/guide/autonomy).

Toute personne qui peut ouvrir une page peut l'exporter. Modifier sa visibilité ou la supprimer revient à la personne pour qui elle a été créée, aux personnes qui gèrent le bot et aux admins de l'espace de travail. Rendre une page publique, ou la retirer, est consigné dans le journal d'audit.

Consultez [Partager quelque chose](/guide/library#share-something) pour les liens publics et les signalements.

## Exporter en PDF

Ouvrez la page dans la **Bibliothèque**, puis ouvrez le menu **…** → **Exporter en PDF**. Le PDF est la même page, imprimée par le serveur, et s'ouvre là où s'ouvrent les pages.

## Supprimer une page

Ouvrez la page dans la **Bibliothèque**, puis ouvrez le menu **…** → **Supprimer**. Elle quitte aussitôt la Bibliothèque, et **Annuler** la fait revenir. Au bout de 30 jours, elle est supprimée définitivement.

D'ici là, un lien public vers elle continue de fonctionner et sa routine d'actualisation continue de s'exécuter. Pour les arrêter tout de suite, passez la page en **Moi uniquement** et désactivez la routine dans **Routines** avant de la supprimer.

## Ce qu'une page peut et ne peut pas faire

Une page est un document HTML avec un bloc de données JSON, plus ses propres fichiers pour un site ou un jeu. La même page sert à l'app, aux liens publics et à l'export PDF.

- **Aucune requête externe.** Les pages ne peuvent pas charger de scripts, de styles, d'images ou de données depuis d'autres sites. Une page d'un seul fichier doit intégrer ses images et ses polices ; un site ou un jeu les charge depuis ses propres fichiers. Seules les [pages qui recueillent des réponses](#pages-that-take-input) peuvent envoyer quelque chose, et uniquement à leur propre adresse.
- **Aucune action Casama.** Les boutons d'une page ne peuvent pas appeler Casama ni le bot. Pour agir sur ce que vous voyez, revenez à la discussion.
- **Thème.** Les pages ne reprennent pas le thème de votre app. Les bots sont invités à utiliser les couleurs claires et sombres fournies par Casama : les pages suivent donc le mode clair ou sombre de votre système.
- **Taille.** Le HTML peut faire jusqu'à 2 Mo et les données jusqu'à 1 Mo. Les fichiers d'un site ou d'un jeu peuvent ajouter jusqu'à 25 Mo.
- **Versions.** Casama conserve les 20 dernières versions de chaque page.
- **Stockage.** Les pages comptent dans le stockage de la Bibliothèque de l'espace de travail sur Casama Cloud. Consultez [Stockage](/guide/library#storage).

## Pour l'auto-hébergement

Les pages sont servies depuis leur propre adresse, séparée de l'app : une page ne peut donc jamais toucher votre session Casama. Définissez `PAGES_URL` sur son adresse publique et `PAGES_PORT` pour la servir depuis le processus de l'API. Les fichiers d'un site ou d'un jeu sont conservés dans le stockage d'objets de la Bibliothèque ; consultez [La Bibliothèque en auto-hébergement](/guide/library#for-self-hosters). L'export PDF s'exécute dans un conteneur séparé : activez le profil Compose `pdf` et définissez `PDF_RENDERER_URL=http://pdf:3000`. Consultez [PDF des pages](/self-hosting/configuration#page-pdfs).

## Limites

- Sur un serveur auto-hébergé, **Exporter en PDF** échoue tant que l'admin du serveur n'a pas activé le profil `pdf`.
- L'app ne permet pas de fixer une expiration aux liens publics, de restaurer d'anciennes versions ni de lister les réponses d'une page. L'expiration et les anciennes versions sont disponibles via l'API (`PATCH /v1/pages/{id}` avec `expires_in_days`, et `POST /v1/pages/{id}/revert`) ; demandez les réponses au bot.
- Les sites ne peuvent pas exécuter de code sur un serveur. Pour les domaines personnalisés, consultez [Sites et domaines](/guide/sites-and-domains).
- Quand un site est republié, les fichiers de ses anciennes versions restent stockés jusqu'à la suppression de la page.

## Voir aussi

- [La Bibliothèque](/guide/library)
- [Discuter avec un bot](/guide/chat)
- [Routines](/guide/routines)
- [Autonomie et approbations](/guide/autonomy)
- [API](/develop/api)
