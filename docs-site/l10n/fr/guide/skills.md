# Compétences

Une compétence est un ensemble d'instructions qu'un bot charge quand une tâche le demande, comme votre charte de rédaction pour les rapports ou les étapes pour nettoyer un tableur. Les compétences gardent les instructions permanentes d'un bot courtes : le bot sait toujours quelles compétences il possède, et ne lit leur texte complet que quand il en a besoin.

## Comment fonctionnent les compétences

À chaque exécution, un bot voit le nom et la description en une ligne de chaque compétence activée qu'il peut utiliser. Quand une tâche correspond à une description, le bot charge les instructions complètes de cette compétence. La discussion l'affiche sous la forme **Compétence chargée …**. Les fichiers fournis avec la compétence sont copiés dans `~/skills/<name>/` sur l'ordinateur du bot, pour que ses scripts puissent s'y exécuter.

Une compétence appartient soit à tout l'espace de travail, et tous les bots peuvent l'utiliser, soit à un seul bot.

Vous pouvez aussi vous assurer qu'un bot utilise une compétence : tapez `/` dans le champ de message et choisissez-la. Consultez [Discuter avec un bot](/guide/chat).

## Le format des compétences

Casama utilise la structure ouverte Agent Skills : les compétences écrites pour d'autres apps qui la lisent fonctionnent donc aussi ici. Une compétence est un dossier avec un fichier `SKILL.md` et, éventuellement, d'autres fichiers :

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` commence par un en-tête (front matter), suivi des instructions en Markdown :

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Champ ou règle | Exigence |
| --- | --- |
| `name` | Lettres minuscules, chiffres, `-` et `_`, en commençant par une lettre ou un chiffre, jusqu'à 63 caractères. |
| `description` | Une ligne. Les bots la lisent pour décider quand la compétence s'applique : indiquez donc quand l'utiliser. |
| Fichiers supplémentaires | Jusqu'à 60 fichiers, 1 Mo chacun et 5 Mo au total. |
| Scripts | S'exécutent uniquement sur l'ordinateur d'un bot, jamais sur le serveur. |

## Créer une compétence

1. Allez dans **Réglages** → **Compétences** et sélectionnez **Nouvelle compétence**.
2. Renseignez **Nom (minuscules, tirets)**, **Description en une ligne** et **Instructions (Markdown)**.
3. Sélectionnez **Enregistrer**.

Les compétences créées ici appartiennent à tout l'espace de travail. Utilisez l'interrupteur à côté d'une compétence pour la désactiver pour tous les bots sans la supprimer. Pour modifier ou retirer une compétence, sélectionnez-la, puis **Enregistrer** ou **Supprimer la compétence**.

Vous pouvez aussi enseigner une compétence à un bot en faisant la tâche une fois sous ses yeux. Consultez [Enseigner en montrant](/guide/teach).

## Installer depuis le catalogue

Casama fournit un catalogue de compétences prêtes à l'emploi dans sept catégories : Travail (notes de réunion, préparation de réunion, rapport hebdomadaire, brouillons d'e-mails, tri de la boîte de réception, notes de décision, un récapitulatif quotidien, spécifications de fonctionnalités, PDF, Word et PowerPoint), Rédaction (relecture, réécriture de ton, publications pour les réseaux sociaux, plans d'articles), Recherche (notes de recherche, comparaisons, vérification des faits, résumés de documents, une seconde lecture des affirmations, notes sur la concurrence), Données (nettoyage de CSV avec un script de nettoyage, formules de tableur, graphiques, Excel, un tableau de bord HTML), Finances (revues de budget, vérification de factures), Développement (revue de code, rapports de bugs, SQL, vérification d'apps web, débogage méthodique) et Vie perso (voyages, repas, cadeaux, entraînements, apprentissage d'un sujet).

Le catalogue vient de la [galerie ouverte](https://gallery.casama.ai/#skill) : les compétences nouvelles et améliorées arrivent donc sans mise à jour de l'app, et tout le monde peut en proposer une par pull request. Quand la galerie est injoignable, c'est la copie fournie avec Casama qui s'affiche.

1. Allez dans **Réglages** → **Compétences** et sélectionnez **Catalogue de compétences**. Le catalogue s'ouvre sur sa propre page.
2. Cherchez, ou filtrez par catégorie. Sélectionnez une compétence pour lire ses instructions complètes.
3. Sélectionnez **Installer**, puis choisissez **Tout l'espace de travail** ou un bot. S'il n'y a encore aucun bot, elle s'installe directement pour tout l'espace de travail. Les compétences installées affichent une coche.

Les propriétaires et les admins de l'espace de travail peuvent installer pour tout l'espace de travail. Les personnes qui gèrent un bot peuvent installer pour ce bot.

## Importer depuis GitHub

1. Allez dans **Réglages** → **Compétences** et sélectionnez **Importer depuis GitHub**.
2. Collez un lien vers un dossier qui contient un `SKILL.md`, puis sélectionnez **Aperçu**.
3. Vérifiez `SKILL.md` et chaque fichier du dossier. Les fichiers binaires sont signalés comme tels.
4. Sous **Installer pour**, choisissez **Tout l'espace de travail** ou un bot, puis sélectionnez **Installer**.

Casama installe exactement le commit que vous avez prévisualisé : une modification publiée après votre vérification ne peut donc jamais se glisser dedans. La compétence porte le nom de son dépôt.

Les dépôts privés nécessitent un secret d'espace de travail nommé `GITHUB_TOKEN` autorisé pour `api.github.com`. Consultez [Apps et connexions](/guide/connections).

### Mettre à jour une compétence GitHub

1. Dans **Réglages** → **Compétences**, sélectionnez **Rechercher des mises à jour** sur la compétence.
2. S'il existe un commit plus récent, vérifiez les modifications ligne par ligne de `SKILL.md` et les fichiers **Ajouté**, **Modifiés** et **Supprimés**.
3. Sélectionnez **Mettre à jour**. Sinon, vous voyez **Déjà à jour.**

## Les compétences écrites par les bots

Un bot peut enregistrer une compétence pour lui-même, par exemple après que vous l'avez guidé dans une tâche, et améliorer les compétences qu'il a enregistrées. Les compétences enregistrées par un bot appartiennent à ce bot et affichent **Enregistrée par un bot**.

- Un bot ne peut modifier que ses propres compétences. Les compétences de l'espace de travail sont modifiées par les admins.
- Enregistrer ou modifier une compétence est une action à risque moyen. Quand elle demande votre approbation (consultez [Autonomie et approbations](/guide/autonomy)), la carte d'approbation affiche tout le `SKILL.md` pour une nouvelle compétence, ou un diff ligne par ligne pour une modification.

## Des idées de compétences issues du travail du bot

Les bots apprennent aussi du déroulement de leurs exécutions et vous suggèrent des compétences à approuver.

- **Une nouvelle compétence.** Quand un bot réussit une tâche en utilisant au moins deux outils et aucune compétence, et qu'il a déjà réussi des tâches similaires au moins deux fois, il rédige une compétence à partir de quatre de ces exécutions au plus : un nom, une description, les étapes et les outils utilisés. Il suggère chaque idée une seule fois.
- **Une meilleure compétence.** Quand une exécution qui a utilisé une compétence échoue, que vous corrigez le bot dans votre message suivant (« non… », « en fait… », « c'est faux »), ou que vous réagissez à sa réponse avec 👎, 😢 ou un autre emoji mécontent, le bot réécrit la compétence et indique ce qui a changé. Un 👍 ou un ❤️ sur une réponse signifie qu'elle a fonctionné : un « non » qui suit n'est donc pas pris comme une correction de cette réponse.

Pour examiner les idées :

1. Vous recevez une notification. Touchez **Vous attend** en haut de **Discussions**. Les idées s'affichent sous forme de cartes, par exemple « Anna suggère une compétence : weekly-report » ou « Anna suggère d'améliorer weekly-report ».
2. Lisez les étapes, les outils qu'elle **Utilise**, ou la modification ligne par ligne.
3. Sélectionnez **Enregistrer la compétence** ou **Appliquer la modification**, ou **Ignorer**.

Les idées attendent le propriétaire du bot. Pour les appliquer sans demander, ajoutez une règle d'action qui autorise `skills.create` ou `skills.update` pour le bot. Consultez [Autonomie et approbations](/guide/autonomy).

Les compétences des plugins ne sont jamais modifiées de cette façon.

## Voir les résultats d'une compétence

Dans **Réglages** → **Compétences**, sélectionnez **Résultats** sur une compétence pour voir combien de fois elle a été utilisée, à quelle fréquence elle a réussi, les échecs, les corrections, le dernier problème et les **Versions précédentes**. Chaque modification d'une compétence, par une personne ou un bot, conserve l'ancien texte.

## Les compétences sous forme de fichiers

Chaque compétence (et chaque routine) peut être exportée en fichiers Markdown, modifiée n'importe où et réimportée, ou synchronisée avec un dépôt GitHub. Consultez [Fichiers de l'espace de travail](/develop/workspace-files).

## Limites

- Les idées de compétences apparaissent sous **Vous attend** et sous forme de notification, pas comme une carte dans la discussion.
- L'apprentissage ne compte que les exécutions depuis l'arrivée de la fonctionnalité sur votre serveur ; l'historique plus ancien ne compte pas.
- Les exécutions dans les discussions de groupe ne donnent pas lieu à des idées de compétences.
- Sans embeddings (une clé API OpenAI, ou la clé OpenRouter partagée du serveur), les exécutions similaires ne sont rapprochées que par les mots en commun.
- Les compétences des plugins sont gérées avec le plugin. Consultez [Plugins](/develop/plugins).

## Voir aussi

- [Discuter avec un bot](/guide/chat)
- [Enseigner en montrant](/guide/teach)
- [Fichiers de l'espace de travail](/develop/workspace-files)
- [Plugins](/develop/plugins)
- [Autonomie et approbations](/guide/autonomy)
