# La Bibliothèque

La **Bibliothèque** contient tout ce que vos bots créent pour vous : sites et jeux, rapports, images, vidéos, sons, documents et autres fichiers. Tout y arrive tout seul : vous n'avez pas à fouiller une discussion pour retrouver ce qu'un bot a créé la semaine dernière.

Ouvrez **Bibliothèque** dans la navigation principale. Sur les téléphones, c'est l'onglet entre **Discussions** et **Tâches**.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-library-v2-light.webp" alt="The Library showing sites, games, documents and images your bots made"><img class="shot-dark" src="/screens/casama-library-v2-dark.webp" alt=""><figcaption>The Library: everything your bots made, with covers.</figcaption></figure>

## Ce qui arrive dans la Bibliothèque

| Type | Ce que c'est | Comment il y arrive |
| --- | --- | --- |
| **Page** | Un rapport, un tableau de bord, un site ou un jeu. Voir [Pages](/guide/pages). | Chaque page qu'un bot publie. |
| **Image**, **Vidéo**, **Audio** | Les images, vidéos et enregistrements vocaux générés par un bot. | Chacun de ceux qu'un bot crée dans une discussion. |
| **Document** | Un PDF, ou un fichier Word, PowerPoint ou Excel. | Un fichier dont le bot donne le lien dans une réponse, ou qu'il garde volontairement. |
| **Fichier** | Tout le reste, comme un zip, un CSV ou une chanson. | Comme pour les documents. |

Les bots donnent à chaque élément une courte étiquette, comme **Site**, **Jeu**, **Rapport** ou **Source**, qui s'affiche sur sa vignette.

### Les fichiers de l'ordinateur du bot

La Bibliothèque ne contient que ce qu'un bot vous remet, pas tout ce qui se trouve sur son ordinateur. Un fichier arrive dans la Bibliothèque quand :

- **Le bot en donne le lien dans une réponse.** Avant que la réponse soit enregistrée, Casama copie jusqu'à 8 fichiers liés, de 50 Mo maximum chacun, depuis l'ordinateur du bot.
- **Le bot le garde volontairement.** Demandez « garde ça dans ma Bibliothèque » et le bot enregistre le fichier sans en donner le lien.

La copie appartient au serveur : elle reste donc même quand l'ordinateur se met en veille ou est réinitialisé. Quand le bot remet à nouveau le même fichier avec un nouveau contenu, celui-ci devient une nouvelle version du même élément. Casama conserve les 5 dernières versions.

Les fichiers de [votre propre ordinateur](/guide/companion) y restent. Ils ne sont jamais copiés dans la Bibliothèque.

### Documents

Quand un fichier conservé est un PDF ou un document Office, l'ordinateur du bot en fait aussi un PDF et une image de la première page. La Bibliothèque affiche cette première page comme couverture de la vignette. **Ouvrir** ouvre le fichier d'origine dans vos propres apps. L'app ne modifie pas les documents.

Pour obtenir un fichier Office modifiable, demandez-le explicitement : « fais-en un .docx », « mets ça dans une feuille de calcul » ou « transforme ça en diapositives ».

## Trouver des éléments

La Bibliothèque affiche les plus récents en premier :

- **Projets** en haut, une carte par projet. Voir [Projets](/guide/projects).
- **Épinglé**, les éléments que vous avez épinglés.
- Puis tout le reste sous **Aujourd'hui**, **Hier**, **Cette semaine** et **Plus tôt**.

Pour affiner :

- **Rechercher dans la bibliothèque** cherche dans les titres et les étiquettes.
- **Les puces de type** filtrent sur **Sites et jeux**, **Images**, **Vidéos**, **Audio**, **Documents** ou **Fichiers**. Seuls les types présents dans votre espace de travail apparaissent. **Tout** retire le filtre.
- **Les éléments d'un bot :** ouvrez son **Profil du bot** et touchez **Bibliothèque**.
- **Les éléments d'un projet :** ouvrez le projet et touchez **Tout voir** à côté de **Créé dans ce projet**.

La recherche de l'app a aussi une portée **Bibliothèque** qui trouve les mêmes éléments.

Depuis une discussion, appuyez longuement (ou faites un clic droit) sur une carte de page, une image ou une vidéo et choisissez **Afficher dans la bibliothèque**. Quand un bot publie une page, le bouton **Afficher dans la bibliothèque** en dessous ouvre la Bibliothèque sur les sites et jeux de ce bot.

Si la Bibliothèque est vide, elle propose quelques idées de demandes, comme **Un petit jeu** ou **Un site d'une page**. Touchez-en une pour ouvrir **Demande rapide** avec la demande déjà saisie, prête à être complétée et envoyée.

## Ouvrir un élément

Touchez une vignette. Sur un téléphone, elle s'ouvre dans son propre écran ; dans une fenêtre large, elle s'ouvre à côté de la grille. Vous voyez un aperçu, le titre, le bot qui l'a créée, la date, sa version et qui peut la voir.

| Type | Bouton principal | Ce qui se passe |
| --- | --- | --- |
| Page | **Ouvrir**, ou **Lire** pour un jeu | S'ouvre dans votre navigateur, comme dans [Pages](/guide/pages#find-and-open-pages). |
| Image, vidéo, son | **Voir** | S'ouvre dans la visionneuse ou le lecteur de l'app. |
| Document, fichier | **Ouvrir** | S'ouvre avec les apps de votre appareil. |

En dessous :

- **Projet** ouvre le projet auquel l'élément appartient, s'il en a un.
- **Depuis votre discussion avec** le bot revient à la conversation d'où il vient.
- **Détails** affiche le type, la taille et les dimensions.
- **Créé en parallèle** liste les autres éléments créés pendant la même exécution du bot.

## Modifier un élément

Touchez **Modifier**. La discussion d'origine s'ouvre (ou la discussion Général du bot, si cette discussion n'existe plus) avec `About “Title”: ` déjà saisi. Terminez la phrase et envoyez-la. Le bot retrouve l'élément et le modifie, et une page ou un fichier conservé reçoit une nouvelle version.

Le menu **…** contient le reste :

| Élément | Ce qu'il fait |
| --- | --- |
| **Renommer** | Modifie le titre. Vous pouvez aussi toucher le titre. |
| **Épingler** / **Désépingler** | Le garde sur votre étagère **Épinglé**. Les épingles ne concernent que vous. |
| **Qui peut voir** | Voir [Partager un élément](#share-something). |
| **Déplacer vers un projet** | Le range dans un projet, ou **Aucun projet** pour l'en retirer. Voir [Projets](/guide/projects#move-something-into-or-out-of-a-project). |
| **Exporter en PDF** | Pages uniquement. Voir [Exporter un PDF](/guide/pages#export-a-pdf). |
| **Supprimer** | Voir [Supprimer un élément](#delete-something). |

**Renommer**, **Qui peut voir**, **Déplacer vers un projet** et **Supprimer** n'apparaissent que pour la personne pour qui l'élément a été créé, les personnes qui gèrent le bot et les administrateurs de l'espace de travail.

## Partager un élément

Chaque élément de la Bibliothèque a l'un de ces trois niveaux :

| Niveau | Qui peut l'ouvrir |
| --- | --- |
| **Moi uniquement** | Pour une page, la personne pour qui elle a été créée et les personnes qui gèrent le bot. Pour tout le reste, les personnes qui peuvent ouvrir la discussion où il a été créé (une discussion privée reste privée). Sans discussion, la personne pour qui il a été créé et les gestionnaires du bot. |
| **Espace de travail** | Tous les membres de l'espace de travail. Une page est visible par tous ceux qui peuvent voir le bot. |
| **Toute personne ayant le lien** | Toute personne disposant du lien public, connectée ou non. |

Pour rendre un élément public :

1. Ouvrez-le, puis ouvrez le menu **…** → **Qui peut voir** → **Toute personne ayant le lien**.
2. Confirmez avec **Rendre publique**. Le **Lien public** apparaît et est copié pour vous.

Le lien n'est affiché qu'une seule fois. Les liens publics sont masqués des moteurs de recherche.

Un site ou un jeu peut aussi être mis en ligne à sa propre adresse avec **Publier sur le web**. Voir [Sites et noms de domaine](/guide/sites-and-domains).

Ce qu'affiche un lien public :

- **Les images, vidéos et sons** se lisent sur une page simple.
- **Les documents** ont un lien pour les ouvrir, au format PDF quand Casama en a créé un.
- **Les autres fichiers** se téléchargent au lieu de s'ouvrir dans le navigateur.
- **Les pages** s'ouvrent telles quelles. Voir [Partager une page](/guide/pages#share-a-page).

**Pour désactiver un lien**, repassez l'élément sur **Moi uniquement** ou **Espace de travail**. L'ancien lien cesse aussitôt de fonctionner. Le rendre de nouveau public crée un nouveau lien.

Un espace de travail peut créer jusqu'à 20 liens publics par jour depuis la Bibliothèque.

### Signalements

Chaque lien public permet aux visiteurs de le signaler. Quand trois personnes différentes signalent le même lien, il est masqué jusqu'à ce que le propriétaire du serveur l'examine. Sur un serveur auto-hébergé, le propriétaire examine les signalements via l'API (`GET /v1/admin/reports`, et `POST /v1/admin/creations/{id}/takedown` pour en retirer un).

## Supprimer un élément

Ouvrez le menu **…** et touchez **Supprimer**. L'élément disparaît aussitôt de la Bibliothèque, et **Annuler** le fait revenir. Au bout de 30 jours, il est supprimé définitivement, avec ses fichiers stockés.

::: warning Le lien public d'une page supprimée
Supprimer une page de la Bibliothèque la masque, mais son lien public continue de fonctionner jusqu'à sa suppression définitive. Pour désactiver le lien immédiatement, passez d'abord la page sur **Moi uniquement**, puis supprimez-la.
:::

**Supprimer une discussion** conserve ce qui y a été créé. Ces éléments restent dans la Bibliothèque, visibles par la personne pour qui ils ont été créés. Pour les supprimer avec la discussion, cochez **Supprimer aussi les N éléments créés ici** au moment de supprimer la discussion.

## Copies

L'API peut copier n'importe quel élément de la Bibliothèque (`POST /v1/creations/{id}/duplicate`). La copie vous est privée et s'intitule « Copy of … ». Une page est copiée avec sa mise en page, ses données et ses fichiers. L'app n'a pas encore de bouton de copie.

Une copie partage les octets stockés avec l'original au lieu de les stocker deux fois, mais sa taille compte quand même dans le stockage. Les octets stockés ne sont supprimés que lorsque plus aucun élément de la Bibliothèque ne les utilise.

## Stockage

Sur Casama Cloud, chaque forfait inclut un espace de stockage de Bibliothèque pour l'espace de travail :

| Forfait | Stockage |
| --- | --- |
| Gratuit | 1 Go |
| Plus | 10 Go |
| Pro | 50 Go |
| Max | 200 Go |

Les pages, les fichiers d'un site, les images, vidéos et sons générés et les fichiers conservés comptent tous. Quand la Bibliothèque est pleine, les nouvelles pages et les nouveaux fichiers conservés sont refusés et le bot vous le signale. Les nouvelles images, vidéos et sons restent sur l'ordinateur du bot, mais ne sont ajoutés ni à la discussion ni à la Bibliothèque. Rien n'est jamais supprimé pour faire de la place. Supprimez ce dont vous n'avez pas besoin, ou passez à un forfait supérieur. Voir [Utilisation et budgets](/guide/usage).

Les serveurs auto-hébergés n'ont pas de plafond de stockage.

## Pour l'auto-hébergement

L'API et le worker stockent les fichiers de la Bibliothèque, ainsi que les nouvelles images, vidéos et sons générés, dans un stockage d'objets. Les médias plus anciens sont sortis de la base de données petit à petit, pour que les sauvegardes de la base cessent de grossir avec les médias.

Par défaut, le stockage est le volume Docker `library` sur `/data/library`, et les [sauvegardes](/self-hosting/operations#back-up-your-server) l'incluent sous la forme `library.tar.gz`.

Pour utiliser plutôt un stockage compatible S3, définissez ces variables dans votre `.env` :

| Nom | Par défaut | Ce qu'elle fait |
| --- | --- | --- |
| `LIBRARY_OBJECT_STORE` | (système de fichiers) | `s3` pour utiliser un stockage compatible S3. |
| `LIBRARY_OBJECT_DIR` | `/data/library` | Dossier du stockage sur le système de fichiers. |
| `LIBRARY_S3_BUCKET` | (vide) | Nom du bucket. |
| `LIBRARY_S3_ENDPOINT` | (AWS) | Point de terminaison, par exemple `https://<account>.r2.cloudflarestorage.com`. |
| `LIBRARY_S3_REGION` | `auto` | Région. |
| `LIBRARY_S3_ACCESS_KEY_ID` | (vide) | Clé d'accès. |
| `LIBRARY_S3_SECRET_ACCESS_KEY` | (vide) | Clé secrète. |
| `LIBRARY_S3_PREFIX` | `library/` | Préfixe des clés dans le bucket. |

Avec S3, `library.tar.gz` n'est pas créé ; sauvegardez le bucket avec les outils de votre fournisseur de stockage.

Les liens publics et les pages sont servis depuis l'adresse des pages (`PAGES_URL`), jamais depuis l'adresse de l'app elle-même. Voir [Pages pour l'auto-hébergement](/guide/pages#for-self-hosters).

## Pour les développeurs

La Bibliothèque se trouve dans l'[API](/develop/api) sous `/v1/creations` :

| Route | Ce qu'elle fait |
| --- | --- |
| `GET /v1/creations` | Liste les éléments. Filtres : `kind`, `bot_id`, `conversation_id`, `project_id`, `pinned`, `q`, `sort` (`new` ou `opened`) et `deleted=true` pour les suppressions des 30 derniers jours. |
| `GET /v1/creations/{id}` | Un élément, avec ce qui a été créé en même temps. |
| `PATCH /v1/creations/{id}` | Modifie `title`, `label`, `pinned`, `visibility` (avec `expires_in_days` facultatif pour un lien public) ou `project_id`. |
| `DELETE /v1/creations/{id}` | Le supprime. `POST /v1/creations/{id}/restore` annule la suppression. |
| `GET /v1/creations/{id}/content` | Les octets. |
| `GET /v1/creations/{id}/cover` | L'image de couverture. |
| `GET /v1/creations/{id}/preview` | Le PDF d'un document. |
| `POST /v1/creations/{id}/duplicate` | Une copie privée. |

La CLI n'a pas encore de commandes pour la Bibliothèque.

## Limites

- L'app ne peut pas copier d'éléments, définir une expiration sur un lien public ni afficher les anciennes versions. Les copies et l'expiration sont disponibles via l'API.
- L'app n'affiche pas d'aperçu du PDF d'un document ; **Ouvrir** ouvre le fichier d'origine.
- Les pages n'ont pas encore d'image de couverture. L'app en dessine une à partir du titre et du type.
- La Bibliothèque ne se met pas à jour en direct. Elle s'actualise quand vous l'ouvrez ou que vous tirez vers le bas.
- Les espaces de travail ne peuvent pas encore voir dans l'app combien de stockage ils ont utilisé.

## Voir aussi

- [Pages](/guide/pages)
- [Projets et tableau de tickets](/guide/projects)
- [Discuter avec un bot](/guide/chat)
- [Ordinateurs](/guide/computers)
- [Utilisation et budgets](/guide/usage)
- [API](/develop/api)
