# Les projets et le tableau des tickets

**Tâches** est un tableau de tickets partagé entre personnes et bots. Attribuez un ticket à un bot et il se met au travail, rend compte dans les commentaires et fait avancer le ticket. Un **projet** regroupe un travail plus important : sa discussion, son plan et ses tâches à faire, ses fichiers, et tout ce qu'un bot a créé pour lui.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Utilisez des tickets pour les travaux ponctuels. Utilisez un projet pour un travail qui demande plusieurs fichiers ou plusieurs séances, comme un jeu, un site ou une série de rapports.

## Le tableau des tickets

Ouvrez **Tâches** dans la navigation principale. Sur tablette et ordinateur, il a une colonne par statut ; sur téléphone, les tickets forment une liste groupée par statut :

| Colonne | Signification |
| --- | --- |
| **À faire** | Pas commencé. |
| **En cours** | Quelqu'un, ou un bot, s'en occupe. |
| **En révision** | Un bot a terminé et une personne doit vérifier le résultat. |
| **Bloqué** | Coincé. Une exécution de bot en échec arrive ici avec un commentaire qui explique pourquoi. |
| **Terminé** | Fini. |

Filtrez le tableau avec **Tous**, **Les miens** ou **Bots**, par **Priorité**, et par projet avec le sélecteur de projet (**Tous les projets** ou un projet). Pour changer le statut d'un ticket, appuyez longuement dessus et faites-le glisser dans une autre colonne ; sur téléphone, appuyez longuement dessus et choisissez où le déplacer.

## Créer un ticket

1. Dans **Tâches**, touchez **Nouveau ticket**.
2. Saisissez un **Titre** et des **Détails**.
3. Choisissez une **Priorité** : **Urgente**, **Haute**, **Moyenne**, **Basse** ou **Aucune priorité**.
4. Sous **Attribué à**, choisissez un bot, ou laissez **Non attribué**.
5. Activez **À vérifier** si une personne doit vérifier le travail du bot avant qu'il compte comme terminé.
6. Touchez **Nouveau ticket**.

Les bots peuvent aussi créer, mettre à jour, commenter et lister des tickets : vous pouvez donc demander à un bot de « planifier ce travail sur le tableau ».

## Quand un bot traite un ticket

Attribuer un bot, à la création d'un ticket, lors d'une réattribution ou quand un autre bot l'attribue, lance une exécution dans le fil propre au ticket avec le bot :

1. Le ticket passe en **En cours**.
2. Le bot y travaille et rend compte dans les commentaires du ticket.
3. À la fin de l'exécution, un ticket encore ouvert passe en **En révision** s'il doit être vérifié, sinon en **Terminé**. La réponse du bot est ajoutée en commentaire.
4. Si l'exécution échoue, le ticket passe en **Bloqué**, le bot explique pourquoi en commentaire, et le propriétaire du ticket reçoit une notification.

Commenter le ticket d'un bot réveille le bot : vous pouvez répondre à ses questions ou demander des modifications au même endroit. Déplacer des tickets d'une colonne à l'autre à la main ne réveille jamais un bot.

## La fiche du ticket

Touchez un ticket pour l'ouvrir. Depuis la fiche, vous pouvez :

- modifier son **Statut**, sa **Priorité** et le bot **Attribué à**,
- vous l'attribuer avec **Moi**,
- activer ou désactiver **À vérifier**,
- lire et ajouter des **Commentaires**,
- **Ouvrir le fil du bot** pour voir toute la conversation,
- **Supprimer le ticket**.

## Projets

Un projet n'a besoin que d'un nom et d'un bot. Il contient :

| Élément | Où le voir |
| --- | --- |
| **Discussion du projet** | Un sujet avec le bot. Ce que le bot y crée appartient au projet. |
| **Créé dans ce projet** | Les sites, jeux, images, vidéos, documents et fichiers que le bot a créés pour lui. Ils sont aussi dans la [Bibliothèque](/guide/library). |
| **Plan** | Les notes du bot sur ce qui est fait et ce qui vient ensuite. |
| **À faire** | Les tickets du tableau qui appartiennent au projet. |
| **Fichiers** | Un dossier sur l'ordinateur du bot pour les fichiers de travail, comme le code. |

Vous pouvez travailler sur un projet de deux façons :

- **Ensemble, dans sa discussion.** C'est ainsi que commence chaque nouveau projet. Rien ne se passe sans votre demande.
- **En autonomie.** Le bot rédige un plan à faire approuver, puis travaille par séances jusqu'à atteindre l'objectif. Consultez [Laisser le bot y travailler en autonomie](#let-the-bot-work-on-it-by-itself).

### Lancer un projet

Il y a trois façons :

- **Depuis un sujet.** Dans un sujet, ouvrez le menu **…** de la discussion et touchez **En faire un projet**. Le sujet devient la discussion du projet, et ce que le bot y a déjà créé est classé dans le projet. Général ne peut pas devenir un projet.
- **Depuis la liste.** Dans **Tâches**, ouvrez le sélecteur de projet et touchez **Gérer les projets**, puis **Nouveau projet**. Saisissez un **Nom**, choisissez le **Bot principal** et touchez **Créer le projet**. Le projet reçoit un nouveau sujet comme discussion.
- **En le demandant au bot.** Demandez-en un (« lance un projet pour ça »), ou laissez le bot en lancer un quand le travail demande clairement plusieurs fichiers. Dans un sujet, le sujet devient la discussion du projet. Dans Général, seul ce que le bot crée dans cette réponse est classé dans le projet.

Pour donner une **Couverture** illustrée à un projet, choisissez-en une dans **Nouveau projet** ou sous **Couverture** sur l'écran du projet (**Aucune** la retire). Elle s'affiche dans la liste des projets, sur sa carte dans la Bibliothèque et en haut de l'écran du projet.

### Trouver un projet

- La **Bibliothèque** a une ligne **Projets** en haut, avec une carte par projet. Touchez une carte pour ouvrir le projet, ou **Tout voir** pour la liste.
- Un sujet qui sert de discussion à un projet affiche une puce **Projet** en haut, et **Ouvrir le projet** dans son menu **…**.
- Un élément de la Bibliothèque indique le projet auquel il appartient. Touchez-le pour ouvrir le projet.

Un projet n'est pas un dossier : ce qui lui appartient apparaît toujours dans la grille principale de la Bibliothèque. Pour ne voir que les éléments d'un projet, ouvrez le projet et touchez **Tout voir** à côté de **Créé dans ce projet**.

### Ajouter ou retirer un élément d'un projet

Les éléments se classent tout seuls : tout ce qu'un bot crée dans la discussion d'un projet, ou en travaillant sur un projet, lui appartient. Pour changer cela à la main, ouvrez l'élément dans la **Bibliothèque**, ouvrez son menu **…** et touchez **Déplacer vers un projet**. Choisissez un projet, ou **Aucun projet** pour l'en retirer.

### Fichiers et code

Le bot garde les fichiers de travail d'un projet dans un dossier de son ordinateur. **Fichiers**, sur l'écran du projet, ouvre ce dossier. Il reste vide tant que le bot n'y a rien enregistré.

Le code et les autres fichiers de travail restent sur l'ordinateur. Ils arrivent dans la Bibliothèque quand le bot en met un en lien dans une réponse, ou conserve le dossier sous forme d'un zip intitulé **Source** (demandez-le-lui s'il ne l'a pas fait). Le conserver à nouveau crée une nouvelle version du même élément. La Bibliothèque est gardée par le serveur : cette copie survit donc à une réinitialisation de l'ordinateur. Consultez [Fichiers de l'ordinateur du bot](/guide/library#files-from-the-bot-s-computer).

### Terminer un projet

Sur un projet que vous menez ensemble, touchez **Marquer comme terminé**. Touchez **Rouvrir** pour le reprendre.

### Laisser le bot y travailler en autonomie

Activez l'interrupteur **Laisser Anna y travailler en autonomie** (il porte le nom de votre bot) sur l'écran du projet, ou dans la feuille **Nouveau projet**. Il demande :

1. l'**Objectif**,
2. **Terminé quand** : comment vous saurez que le projet est fini (facultatif),
3. un **Budget** en dollars (facultatif).

Touchez **Commencer la planification**. Le bot rédige un plan dans la discussion du projet : des jalons avec des tickets, qui doit s'occuper de chacun, quels jalons demandent votre validation, et un plan écrit. Vous recevez une notification quand il est prêt. Tant que vous ne l'avez pas approuvé, demander au bot de replanifier remplace les tickets proposés. Rien ne commence avant votre approbation.

Désactivez l'interrupteur pour revenir au travail en commun. Plus rien ne démarre tout seul ; une séance déjà en cours se termine. Le réactiver plus tard reprend le plan que vous avez approuvé.

### Approuver et suivre

L'écran du projet affiche :

- le statut (**Planification**, **Actif**, **En pause**, **Bloqué**, **Terminé** ou **Annulé**) et, le cas échéant, la raison,
- **Approuver le plan**, quand un plan vous attend,
- **Mettre en pause** ou **Reprendre**,
- **Créé dans ce projet**,
- l'**Objectif**, et les dépenses par rapport au **Budget**,
- les **Jalons**, avec le nombre de tickets terminés sur le total et **Valider** là où l'un vous attend,
- le **Plan**, les **Tickets** et une **Chronologie** de chaque exécution,
- **Fichiers**,
- **Discussion du projet**, qui ouvre la conversation avec le bot principal.

Touchez **Approuver le plan** pour rendre le projet actif.

### Comment un projet avance en autonomie

Une fois le plan approuvé, Casama vérifie chaque minute tous les projets actifs en autonomie. Quand rien n'est déjà en cours pour l'un d'eux, il fait l'étape suivante :

1. **Mettre en pause** si le projet a atteint son budget ou dépassé son échéance. Vous recevez une note dans la discussion du projet et une notification.
2. **Clore les jalons terminés.** Un jalon qui demande une validation attend que vous touchiez **Valider**.
3. **Lancer une séance** pour jusqu'à 10 tickets prêts dans le jalon en cours, par ordre de priorité. Pendant une séance, le bot principal travaille sur les tickets ou les confie à d'autres bots, tient les statuts à jour et met à jour le plan.
4. **Conclure.** Quand tous les tickets sont terminés, une dernière séance vérifie les critères de fin et marque le projet **Terminé**. Si les critères ne sont pas remplis, le projet passe en **Bloqué** pour que vous décidiez.

Le bot principal peut aussi mettre le projet en pause et vous poser une question ; vous recevez une notification, et le projet affiche **Bloqué** jusqu'à ce que vous répondiez dans la discussion du projet et touchiez **Reprendre**.

Les séances sont des exécutions normales : les limites habituelles d'étapes et de durée s'appliquent. Chaque exécution du projet compte dans ses dépenses : les séances, les exécutions de tickets, le travail qu'un bot délègue, et vos propres messages dans la discussion du projet. La progression est conservée dans la base de données : un projet reprend là où il s'était arrêté après un redémarrage du serveur.

## Qui peut faire quoi

- Un projet créé depuis la liste est visible par tout l'espace de travail.
- Un projet né de votre propre discussion (créé à partir d'un sujet, ou lancé par un bot dans celle-ci) est visible par vous et par les personnes qui peuvent ouvrir cette discussion.
- Les tickets sont sur le tableau partagé : tout l'espace de travail voit donc les tâches à faire d'un projet.
- Le propriétaire du projet, les admins de l'espace de travail et les personnes qui gèrent le bot principal peuvent approuver le plan, valider les jalons, mettre en pause, reprendre, terminer le projet et activer ou désactiver le travail en autonomie.

## Limites

- L'app ne permet pas encore de fixer l'échéance d'un projet, de le renommer ni de l'annuler. Les trois sont disponibles via l'[API](/develop/api) (`PATCH /v1/projects/{id}`), qui permet aussi de modifier le budget et le plan.
- Un projet a un seul bot principal, et sa discussion se fait avec ce bot.
- Les étiquettes et les dates d'échéance des tickets existent dans l'API mais ne sont pas affichées sur le tableau.

## Voir aussi

- [La Bibliothèque](/guide/library)
- [Routines](/guide/routines)
- [Les bots travaillent ensemble](/guide/bots-together)
- [Utilisation et budgets](/guide/usage)
- [Discussions de groupe](/guide/group-chats)
- [API](/develop/api)
