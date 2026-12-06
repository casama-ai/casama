# Mémoire et connaissances

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Les bots retiennent ce qui compte pour vous et votre travail, pour que vous n'ayez pas à vous répéter : ce que vous dites à un bot dans une discussion, il peut s'en souvenir dans la suivante. Les connaissances, c'est autre chose : ce sont des documents que vous confiez à un bot, comme des fichiers, un site web ou un dépôt GitHub, qu'il consulte et cite quand ils sont pertinents.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Mémoire | Connaissances |
| --- | --- | --- |
| Ce qu'elle contient | De courtes notes : faits, préférences, résumés du travail passé | Vos documents, découpés en passages |
| D'où elle vient | Le bot l'écrit au fil de la discussion | Vous ajoutez des sources ; Casama les lit |
| Comment le bot s'en sert | Les notes les plus pertinentes sont incluses dans chaque exécution | Le bot y cherche quand une question le demande, et cite la source |
| Où la gérer | **Mémoire** | **Profil du bot** → **Connaissances** |

## Ce dont les bots se souviennent

Chaque bot a sa propre mémoire ; les bots ne lisent jamais celle des autres. Un souvenir est de l'un de ces types :

| Type | Ce que c'est |
| --- | --- |
| **Fait** | Une chose vraie sur vous, votre travail ou les personnes avec qui vous travaillez. |
| **Préférence** | Votre façon d'aimer que les choses soient faites, comme un style d'écriture ou un format. |
| **Épisode** | Le résumé d'une partie antérieure d'une longue conversation. |
| **Résumé** | Le résumé d'un travail passé. |

Les souvenirs sont écrits de trois façons :

- **Après chaque exécution**, le modèle économique du bot lit le dernier échange et enregistre jusqu'à 10 faits et préférences durables. Les banalités et les demandes ponctuelles sont ignorées.
- **Quand vous le demandez**, le bot enregistre lui-même un souvenir (« retiens que je suis sur America/Chicago »). Enregistrer un souvenir ne demande jamais votre approbation, quelle que soit l'autonomie du bot.
- **Quand une discussion devient longue**, les anciens messages sont résumés dès que l'historique dépasse environ 16 000 jetons (ou 70 % de la fenêtre de contexte du modèle, si c'est moins), et le résumé est enregistré comme épisode.

Un nouveau souvenir qui dit presque la même chose qu'un souvenir existant met celui-ci à jour au lieu d'ajouter une copie. Sans embeddings, seuls les doublons exacts sont détectés.

### Comment les bots se souviennent

Au début de chaque exécution, le bot reçoit les 8 souvenirs les plus pertinents pour votre message, plus tous les souvenirs épinglés. Casama les trouve à la fois par le sens et par la correspondance des mots.

La recherche par le sens nécessite des embeddings. Ils utilisent la clé API OpenAI de l'espace de travail, ou sinon la clé OpenRouter partagée du serveur (comme sur Casama Cloud). Sans l'une ni l'autre, la recherche ne porte que sur les mots. La connexion avec un forfait ChatGPT ne fournit pas d'embeddings.

## Voir et modifier la mémoire

1. Ouvrez la discussion d'un bot, sélectionnez **Plus** (le bouton **…**) → **Profil du bot**, puis **Mémoire**.
2. Chaque souvenir affiche son type. Tapez dans le champ de recherche pour filtrer la liste : chaque mot saisi doit correspondre, dans n'importe quel ordre.
3. Ouvrez le menu d'un souvenir pour :
   - **Épingler** ou **Désépingler** : les souvenirs épinglés sont toujours dans le contexte du bot.
   - **Modifier** : changer le texte. Le bot utilise la nouvelle version la prochaine fois qu'elle est pertinente.
   - **Supprimer** : le souvenir disparaît définitivement.

### Ajouter un souvenir vous-même

1. Sur l'écran **Mémoire**, sélectionnez **Ajouter un souvenir** (le bouton **+**).
2. Choisissez **Fait** ou **Préférence** et rédigez-le, par exemple « Notre exercice fiscal commence en avril ».
3. Sélectionnez **Enregistrer**.

Il est stocké comme n'importe quel souvenir enregistré par le bot. Seules les personnes qui gèrent le bot peuvent ajouter des souvenirs ici. Vous pouvez aussi le dire au bot dans la discussion, ou importer des souvenirs (voir ci-dessous).

Depuis la CLI :

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## À propos de vous

La mémoire d'un bot appartient à ce bot. **À propos de vous** vous appartient, et tous les bots que vous utilisez le lisent, dans tous les espaces de travail. Ouvrez-le depuis la carte en haut de **Réglages**.

Votre photo de profil se règle aussi ici : touchez-la pour **Prendre une photo**, **Choisir une photo** ou **Retirer la photo**. Si vous utilisez la connexion Google, votre photo Google est copiée la première fois, et **Utiliser ma photo Google** la rétablit. Votre photo apparaît sur votre avatar et dans la liste des membres de l'espace de travail.

| Champ | Où les bots l'utilisent |
| --- | --- |
| **Comment les bots doivent-ils vous appeler ?** | Partout. Prérempli avec votre nom de connexion, et demandé une fois dans la discussion de bienvenue. |
| **Pronoms** (facultatif) | Partout. |
| **Comment j'aime les réponses** | Partout, par exemple « réponses courtes, pas d'emoji ». |
| **À propos de moi** | Uniquement là où c'est partagé (voir ci-dessous). |
| **Ce que les bots ont appris** | Uniquement là où c'est partagé (voir ci-dessous). |

Quand un bot apprend quelque chose sur vous dans une discussion (votre métier, votre famille, vos lieux, vos goûts), il l'enregistre dans À propos de vous plutôt que dans sa propre mémoire, que les autres personnes qui utilisent ce bot peuvent voir. La discussion affiche **Enregistré dans votre profil** avec **Annuler**. Les faits liés au travail, comme les projets, les clients et les outils, restent dans la mémoire du bot. Les bots n'enregistrent pas votre santé, votre religion, vos opinions politiques, votre sexualité ni vos difficultés financières, sauf si vous leur demandez de s'en souvenir. Pour que les bots cessent d'enregistrer des faits sur vous, désactivez **Apprendre sur moi depuis les discussions**. Vous pouvez ajouter, modifier, épingler et supprimer des faits vous-même, et **Importer depuis ChatGPT ou Claude** les remplit à partir de la mémoire d'un autre assistant.

**Où c'est partagé :** À propos de moi et les faits appris ne sont utilisés que dans les espaces de travail où il n'y a que vous. Dans un espace de travail d'équipe, ils sont désactivés jusqu'à ce que vous activiez **Utiliser ce que j'ai partagé dans …** pour cet espace, et ils se désactivent d'eux-mêmes quand quelqu'un d'autre rejoint l'un de vos espaces de travail. Personne d'autre que vous ne peut voir À propos de vous. Il figure dans votre export de données et est supprimé avec votre compte. Tant que vous êtes membre d'un espace de travail où le chiffrement au repos est activé, À propos de vous est chiffré avec une clé qui vous est propre.

**Sites pour adultes :** désactivé par défaut. Activez-le dans À propos de vous, ou sélectionnez **Autoriser** quand un bot le demande, et confirmez que vous avez 18 ans ou plus. Les bots ouvrent alors des sites pour adultes quand vous le demandez, et décrivent leur contenu sous forme de texte, sans images. Cela ne fonctionne que si vous le demandez depuis Casama sur le web, l'app pour ordinateur ou le téléchargement Android direct (pas les apps de l'App Store, de Google Play ou du Mac App Store), et uniquement dans une discussion que personne d'autre ne lit. Rien qui implique des mineurs, du contenu non consenti ou de vraies personnes privées, quel que soit le réglage.

## Importer des souvenirs depuis ChatGPT ou Claude

Si ChatGPT ou Claude vous connaît déjà, récupérez ce qu'il sait.

1. Ouvrez l'écran **Mémoire** du bot et sélectionnez le bouton d'import (**Importer des souvenirs depuis ChatGPT ou Claude**).
2. **Copiez** la consigne dans ChatGPT ou Claude, puis collez sa réponse sous **Sa réponse** et sélectionnez **Suivant**.
3. Casama transforme la réponse en faits et en préférences. Décochez ce qui est faux, puis sélectionnez **Enregistrer**.

Seules les personnes qui gèrent le bot peuvent importer des souvenirs. Consultez [Modèles, partage et import](/guide/sharing) pour importer des agents entiers.

## Où la mémoire est stockée

Par défaut, la mémoire se trouve dans votre base de données Casama. Les propriétaires et les admins d'un espace de travail peuvent la stocker plutôt dans Honcho ou Supermemory, avec le compte de l'espace de travail. L'écran de mémoire, l'export de données et la suppression du compte fonctionnent de la même façon dans les deux cas.

1. Allez dans **Réglages** → **Réglages de l'espace de travail** → **Où la mémoire est stockée**.
2. Choisissez **Supermemory** ou **Honcho** et collez la **Clé API**.
3. Facultatif : pour Honcho, un **Espace de travail Honcho** (laissez vide pour en utiliser un créé pour cet espace de travail Casama). Pour un Honcho ou un Supermemory auto-hébergé, son **Adresse du serveur**.
4. Activez **Copier les souvenirs actuels** pour emporter les souvenirs de tous les bots, y compris ceux épinglés.
5. Sélectionnez **Enregistrer**. Casama vérifie la connexion avant d'enregistrer.

Pour revenir en arrière, ouvrez la même feuille et choisissez **Utiliser à nouveau la mémoire intégrée**. Les souvenirs enregistrés chez le fournisseur y restent, et les souvenirs intégrés n'ont jamais été supprimés.

::: warning Suppressions dans Honcho
Honcho ne peut pas supprimer un seul message : supprimer un souvenir y revient donc à le masquer plutôt qu'à l'effacer. Supprimer votre compte supprime toute la session Honcho de chaque bot.
:::

## Ajouter des connaissances

Confiez des documents à un bot pour qu'il y cherche : il répond à partir d'eux et cite la source.

1. Ouvrez **Profil du bot** → **Connaissances**, puis **Ajouter des connaissances**.
2. Choisissez quoi ajouter :
   - **Fichiers** : sélectionnez **Choisir des fichiers** et choisissez des fichiers PDF, Word (`.docx`), Markdown, HTML, CSV ou texte, jusqu'à 50 à la fois.
   - **Site web** : saisissez l'**Adresse du site web**. Casama lit jusqu'à 50 pages du même site.
   - **GitHub** : collez un **Lien GitHub** vers un dépôt. Casama lit jusqu'à 300 de ses fichiers Markdown, texte, HTML et CSV.
3. Les propriétaires et les admins de l'espace de travail peuvent activer **Partager avec chaque bot de l'espace de travail**.
4. Sélectionnez **Ajouter**.

Les sources sont lues en une minute environ. Chacune affiche **En attente de lecture**, **Lecture…**, le nombre de documents et de passages, ou la raison pour laquelle elle n'a pas pu être lue. Utilisez **Synchroniser** pour relire une source, ou **Supprimer** pour la retirer.

Les PDF sont lus page par page, et le titre propre du PDF est utilisé quand il en a un. Un PDF numérisé n'a pas de texte à lire : il échoue avec « Ce PDF n'a pas de texte à lire, sans doute parce que c'est une numérisation » au lieu d'être ajouté vide. Importez une version avec du texte sélectionnable.

L'exploration des sites web respecte le `robots.txt` du site et s'identifie comme `CasamaBot`. Les dépôts privés utilisent le secret `GITHUB_TOKEN` de l'espace de travail (autorisé pour `api.github.com`). Consultez [Apps et connexions](/guide/connections).

### Comment les connaissances restent à jour

- Les fichiers importés sont lus une seule fois.
- Les sites web, les dépôts et les sources de connexion sont actualisés toutes les 24 heures. Via l'API, vous pouvez choisir n'importe quel intervalle de 1 à 168 heures en ajoutant une source (`sync_every_hours`).
- Une actualisation ne recalcule les embeddings que des passages modifiés, et une source sans changement n'est pas réécrite du tout : actualiser souvent un site qui change rarement ne coûte presque rien.
- Une source en échec est retentée 6 heures plus tard. Un fichier illisible est signalé sans arrêter les autres.

### Comment les bots utilisent les connaissances

Quand une question le demande, le bot cherche dans ses propres sources et dans celles partagées par l'espace de travail, avec la même recherche par le sens et par les mots que la mémoire. Les résultats reviennent sous forme de passages numérotés avec le document, l'endroit où ils se trouvent (un titre, une page ou des lignes d'un CSV) et un lien, et le bot est invité à les citer. Dans la discussion, l'étape de recherche liste les sources utilisées.

Toutes les personnes qui peuvent discuter avec un bot partagent ses connaissances, car les sources appartiennent au bot ou à l'espace de travail, pas à une personne. Seuls les gestionnaires du bot peuvent modifier ses sources, et seuls les admins peuvent modifier les sources partagées.

## Chiffrement

Quand le chiffrement au repos est activé, les souvenirs et les passages de connaissances sont chiffrés avant d'être stockés. La recherche se fait alors par le sens, pas par les mots exacts dans le texte chiffré. Consultez [Confidentialité et sécurité](/guide/privacy).

## Limites

- **Les PDF numérisés** ne peuvent pas être lus : la reconnaissance de texte (OCR) n'est pas prise en charge.
- **Les sources de connexion** (l'indexation de ce que renvoie une app connectée comme Notion ou Google Drive) ne fonctionnent que via l'API (`POST /v1/knowledge-sources` avec `kind: connection`). Les changements dans l'app sont pris en compte à l'actualisation suivante, pas immédiatement.
- L'app ne permet pas de changer la fréquence d'actualisation d'une source, et l'intervalle ne peut pas être modifié une fois la source ajoutée.
- L'app ne permet pas de changer la limite de pages d'un site web. Via l'API, `max_pages` va jusqu'à 200.
- Honcho et Supermemory ne détectent que les souvenirs en double exacts, pas les quasi-doublons. Les souvenirs ne peuvent pas être ramenés d'un fournisseur vers la mémoire intégrée.
- La recherche dans la discussion affiche les sources sur l'étape de recherche, pas dans une liste séparée sous la réponse.

## Voir aussi

- [Discuter avec un bot](/guide/chat)
- [Modèles, partage et import](/guide/sharing)
- [Confidentialité et sécurité](/guide/privacy)
- [Bots et modèles](/guide/bots)
