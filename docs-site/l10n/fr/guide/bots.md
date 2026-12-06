# Bots et modèles

Un bot est un collègue IA avec ses propres instructions, son modèle, sa mémoire, ses compétences, ses routines et son ordinateur. Créez un bot pour chaque type de travail que vous confiez, comme un assistant de boîte de réception, un chercheur ou un développeur, et donnez à chacun le modèle et les limites adaptés à son travail.

<ReelStrip :ids="['g6', 'g6b']" />

## Ce qu'a un bot

| Élément | Ce que c'est |
| --- | --- |
| Nom et image | Une image à lui, une mascotte nuage ou des initiales, affichée dans la barre latérale, sur chaque réponse, pendant les appels, dans les widgets et sur la montre. |
| Instructions | Des instructions permanentes (son prompt système) : son rôle, sa façon de travailler, son style et ses limites. |
| Modèle | Une clé de modèle de votre espace de travail plus un identifiant de modèle. Un bot peut aussi avoir des modèles de secours et un modèle moins cher pour les étapes internes. Sur Casama Cloud, Casama choisit le modèle et vous n'avez pas besoin de clé. |
| Autonomie | La fréquence à laquelle il demande avant d'agir. Voir [Autonomie et approbations](/guide/autonomy). |
| Budget | Un plafond de coût par exécution et par jour. Voir [Budgets et limites d'exécution](#budgets-and-run-limits). |
| Ordinateur | L'endroit où il exécute des commandes, navigue et garde ses fichiers. Voir [Ordinateurs](/guide/computers). |
| Mémoire, compétences, routines | Ce dont il se souvient, les instructions qu'il peut charger et le travail qu'il fait seul plus tard. |

## Créer un bot

Sur Casama Cloud, les bots tournent sur les propres modèles de Casama : il n'y a donc rien à configurer au préalable. Sur un serveur auto-hébergé, il vous faut une clé de modèle ; si votre espace de travail n'en a aucune, la feuille **Nouveau bot** affiche directement le formulaire d'ajout de clé.

1. Dans la barre latérale, sélectionnez **Ajouter** (le bouton **+**), puis **Nouveau bot**.
2. Sous **Profil**, touchez l'un des choix rapides, ou **Tout parcourir** pour voir tous les profils (voir [Profils et bots de départ](#personas-and-starter-bots)). Laissez **Vierge** pour partir de zéro. La carte sous les choix montre le profil et contient ses **Instructions** ; modifiez-les à votre guise.
3. Sous **Nom et icône**, saisissez un **Nom du bot** et choisissez **Image** (l'une des vôtres), une mascotte nuage ou **Initiales**. Si vous laissez le nom vide, le bot s'appelle Chief.
4. Auto-hébergement uniquement : la clé de modèle et le modèle que Casama a choisis pour vous se trouvent sous **Avancé**. Changez-les à cet endroit si vous le souhaitez.
5. Sélectionnez **Créer**. La discussion du bot s'ouvre, prête pour votre premier message.

Les nouveaux bots démarrent avec l'autonomie **Demander pour les actions risquées** (sauf si un profil fixe un autre niveau), sont visibles par tout le monde dans l'espace de travail et reçoivent un budget de 1 $ par exécution et de 10 $ par jour.

Depuis la CLI, `casama bot create` propose les mêmes choix, plus quelques-uns que l'app n'affiche pas :

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Omettez `--model` pour utiliser le modèle par défaut du serveur pour le fournisseur de la clé. Voir [CLI](/develop/cli) pour toutes les options.

## Ajouter une clé de modèle

Sur un serveur auto-hébergé, les bots réfléchissent avec vos propres clés de fournisseur de modèles. Les clés appartiennent à un espace de travail, sont stockées chiffrées et ne sont plus jamais affichées une fois enregistrées.

Sur Casama Cloud, cet écran s'appelle **Modèles** (ou **Clés de service** quand les fournisseurs de modèles personnels sont désactivés). Sous **Qui exécute vos bots**, les administrateurs de l'espace de travail peuvent garder **Casama** (inclus dans votre forfait, avec les [crédits](/guide/usage#credits) de l'espace de travail) ou changer le réglage par défaut de l'espace de travail pour **Votre propre fournisseur**, pour que les bots tournent sur votre propre clé API sans coût en crédits. Chaque bot peut suivre le réglage par défaut de l'espace de travail, rester sur Casama ou utiliser une clé précise.

1. Allez dans **Réglages** → **Clés de modèle** (**Modèles** sur Casama Cloud).
2. Sous **Ajouter une clé**, choisissez un **Fournisseur**, donnez un **Libellé** à la clé et collez la **Clé API**. Pour votre propre serveur, saisissez aussi son **URL de base**, par exemple `http://localhost:11434/v1`.
3. Sélectionnez **Ajouter une clé**.
4. Pour la vérifier, ouvrez le menu **Plus** de la clé et choisissez **Tester la clé**. Casama fait un appel d'un seul jeton et affiche **La clé fonctionne** avec le modèle et le temps de réponse.

Chaque clé affiche **Fonctionnelle**, **En échec** ou **Non testée**. **Retirer** supprime une clé ; les bots qui l'utilisent cessent de fonctionner jusqu'à ce que vous leur donniez une autre clé.

Ces fournisseurs peuvent faire tourner un bot :

| Fournisseur | Remarques |
| --- | --- |
| OpenRouter | Recommandé. Une seule clé donne accès aux modèles de nombreux fournisseurs. |
| OpenAI | Sa première clé OpenAI donne aussi à l'espace de travail des embeddings pour la recherche dans la mémoire et les connaissances. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Serveur compatible OpenAI | Ollama, LM Studio, vLLM ou tout serveur avec une API de type OpenAI. Nécessite une **URL de base**. Ses appels sont enregistrés dans Utilisation à 0 $. Voir [Modèles locaux](#local-models). |
| ChatGPT | Votre abonnement ChatGPT, utilisé en vous connectant à votre compte plutôt qu'avec une clé. Voir ci-dessous. |

Le même écran accepte aussi des clés qui donnent d'autres capacités aux bots mais ne peuvent pas faire tourner un bot : Brave Search, Tavily, Parallel et Serper (recherche web ; votre propre clé est essayée d'abord, puis la recherche du serveur), Treg (données payantes), et Google Maps et Mapbox (temps de trajet). Les images fonctionnent avec une clé OpenRouter, tout comme la vidéo, la lecture à voix haute et la dictée. Une clé Google AI ne sert qu'aux appels en direct.

Depuis la CLI : `casama credential add --provider openrouter --label Default`.

## Modèles locaux

Un modèle sur votre propre ordinateur ou réseau (Ollama, LM Studio, vLLM) fait tourner vos bots gratuitement, sur un serveur auto-hébergé. Ajoutez-le comme **Serveur compatible OpenAI** avec son URL de base, par exemple `http://127.0.0.1:11434/v1` pour Ollama sur la même machine.

- **Images :** les modèles ouverts qui lisent les images sont reconnus par leur nom (Gemma 3 et 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral et d'autres) : les images que vous envoyez leur parviennent donc. Signalez-en un autre sur sa clé : `casama credential set <id> --vision-model my-model`.
- **Recherche dans la mémoire :** téléchargez un modèle d'embeddings et indiquez-le sur la clé, et la recherche dans la mémoire et les connaissances se fait par le sens, sur votre propre machine : `ollama pull embeddinggemma`, puis `casama credential set <id> --embedding-model embeddinggemma`. Sans cela, la recherche se fait par mots.
- **Ce qui nécessite encore internet ou une autre clé :** les pages web et la recherche, les apps cloud, les apps de messagerie, les notifications push sur votre téléphone, la création d'images et de vidéos, la lecture à voix haute et la dictée (une clé OpenRouter), et les appels en direct (une clé Google AI).
- **Vitesse :** chaque réponse envoie les instructions et les outils du bot, soit quelques milliers de jetons. Sur un ordinateur portable, un modèle 12B met une minute ou plus par réponse.

## Connecter un abonnement ChatGPT

Avec un abonnement ChatGPT éligible, vous pouvez faire tourner vos bots sur cet abonnement plutôt qu'avec une clé API. Leurs appels de modèle sont décomptés des limites de votre abonnement, et personne d'autre que vous ne peut l'utiliser.

1. Ouvrez l'app de bureau (macOS, Windows ou Linux).
2. Allez dans **Réglages** → **Clés de modèle** et sélectionnez **Continuer avec ChatGPT**.
3. Connectez-vous à ChatGPT dans votre navigateur et autorisez l'utilisation de l'abonnement. La clé apparaît sous le nom **Forfait ChatGPT**.

Depuis la CLI, exécutez plutôt `casama credential chatgpt`. Les téléphones et l'app web ne peuvent pas lancer la connexion, car OpenAI ne renvoie qu'à une adresse sur le même ordinateur ; ils vous redirigent vers l'app de bureau ou la CLI.

Comment fonctionne un abonnement ChatGPT dans Casama :

- **Personne d'autre que vous ne peut l'utiliser.** Une exécution n'utilise votre abonnement que lorsqu'elle agit pour vous : un message que vous avez envoyé, une routine que vous avez créée, ou un travail lancé à partir de l'un d'eux. Dans les exécutions de toute autre personne, le bot passe à son modèle suivant, ou l'exécution échoue avec un message indiquant que l'abonnement n'est pas le sien.
- **Limites de l'abonnement.** Quand vous atteignez la limite de votre abonnement, l'exécution s'arrête. Pour continuer plutôt sur le modèle suivant du bot (ce qui peut coûter de l'argent), activez **Utiliser le modèle suivant du bot à la limite de mon forfait** dans le menu de la clé. La discussion affiche « Passage au modèle suivant » quand cela se produit.
- **Coût.** L'utilisation de l'abonnement est enregistrée dans Utilisation à 0 $.
- **État.** La clé affiche **Connecté**, **Utilisation du forfait désactivée** (vous vous êtes connecté sans autoriser l'utilisation de l'abonnement) ou **Se reconnecter** (la connexion ne fonctionne plus ; utilisez **Reconnecter** depuis l'app de bureau).
- **Gérer l'utilisation** ouvre vos réglages ChatGPT. **Retirer** révoque aussi la connexion.
- L'abonnement ne fournit pas d'embeddings. Sans clé API OpenAI (ou une clé compatible OpenAI avec un modèle d'embeddings défini via l'API), la recherche dans la mémoire et les connaissances n'utilise que la correspondance en texte intégral, sauf si le serveur a une clé OpenRouter partagée.

Les serveurs auto-hébergés proposent la connexion ChatGPT par défaut ; les serveurs avec la facturation activée ne la proposent pas. L'administrateur du serveur contrôle cela avec `CHATGPT_SIGN_IN` (voir [Configuration](/self-hosting/configuration)).

## Choisir un modèle

Sur un serveur auto-hébergé, le champ **Modèle** ouvre **Choisir un modèle**, une liste consultable des modèles que la clé sélectionnée peut utiliser. Casama Cloud n'affiche aucun champ de modèle.

- Les modèles **Recommandés** viennent en premier, puis **Tous les modèles**.
- La liste vient en direct du fournisseur : le catalogue d'OpenRouter ; les listes de modèles d'OpenAI, xAI, Anthropic et Google ; ou `<base URL>/models` sur un serveur compatible OpenAI. Les modèles d'embeddings, d'image, d'audio et de traitement par lots sont exclus. Les listes sont mises en cache pendant 10 minutes.
- Si le fournisseur est injoignable, vous voyez « Modèles suggérés affichés » avec la raison.
- Vous pouvez toujours saisir n'importe quel identifiant de modèle et choisir **Utiliser « … »**.

Pour changer le modèle d'un bot plus tard, ouvrez son profil et modifiez **Clé de modèle** ou **Modèle**, puis sélectionnez **Enregistrer les modifications**.

### Le modèle par défaut

Partout où Casama suggère un modèle, il utilise :

| Clé | Modèle par défaut | Identifiant du modèle |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Les autres fournisseurs n'ont pas de modèle par défaut : vous en choisissez un. Casama ne remplace jamais un modèle que vous avez choisi. Un administrateur du serveur peut changer les suggestions avec `DEFAULT_MODEL_OPENROUTER` et `DEFAULT_MODEL_OPENAI`.

Ces modèles par défaut intégrés fonctionnent avec un effort de raisonnement **moyen**, sauf si le bot en fixe un autre. Via l'API, chaque choix de modèle accepte un `reasoning_effort` facultatif : `none`, `low`, `medium`, `high`, `xhigh` ou `max`.

### Modèles de secours et modèle économique

Chaque bot a un modèle principal, jusqu'à cinq modèles de secours dans l'ordre, et un modèle économique facultatif.

- **Les modèles de secours** prennent le relais quand un appel de modèle échoue avec une erreur qui vaut la peine de réessayer (limites de débit, erreurs du fournisseur, ou pas de réponse en 60 secondes) avant qu'une réponse ait commencé.
- **Le modèle économique** gère les étapes internes : l'extraction de souvenirs, les résumés de conversation et les titres. Sans lui, Casama utilise le petit modèle du même fournisseur, avec le modèle principal comme modèle de secours : DeepSeek V4.1 Flash 1017 sur OpenRouter, GPT-6 Luna sur OpenAI, Claude Haiku 5.5 sur Anthropic et Gemini 3.5 Flash-Lite sur Google. Les autres fournisseurs utilisent le modèle principal.

Définissez les modèles de secours et le modèle économique avec `casama bot create` ou l'API (`model_policy`).

## Profils et bots de départ

Un profil remplit le nom, la mascotte et les instructions d'un bot d'un seul toucher. Vous pouvez tout modifier avant et après la création du bot. Certains profils apportent aussi des compétences ou des routines.

1. Dans la feuille **Nouveau bot**, touchez un choix rapide sous **Profil**, ou **Tout parcourir**.
2. Dans **Choisir un profil**, recherchez ou parcourez par groupe, et sélectionnez **Aperçu** pour lire les **Instructions** d'un profil et des idées de questions sous **Essayez de demander**.
3. Sélectionnez **Utiliser …**.

Pour remplacer les instructions d'un bot existant, ouvrez son profil et sélectionnez **Charger un profil**. Seules les instructions changent ; les compétences et les routines restent telles quelles.

| Groupe | Profils |
| --- | --- |
| Travail | Assistant personnel (Casama), Assistant, Briefing (routine de résumé du matin), Support, Ventes, Produit, Ops (routine de vérification de l'état toutes les heures), Tri de la boîte de réception (routine de boîte de réception les matins de semaine), Prospection commerciale, Présélection de candidats, Coordinateur |
| Recherche | Chercheur (compétence research-report), Analyste, Tuteur |
| Développement | Développeur (compétence code-change), QA, Designer, Tri des bugs |
| Création | Rédacteur, Marketeur, Réseaux sociaux (routine de planning de contenu hebdomadaire), Traducteur |
| Vie perso | Voyage, Budget, Coach, Chef, Rapprochement des dépenses |

**Assistant personnel** vient en premier partout : c'est Casama lui-même, l'assistant tout-en-un pour les e-mails et l'agenda, les recherches, les courses, les projets et les choses à créer, et le bot qu'il crée s'appelle Casama. Chaque autre profil donne au bot un prénom qui lui est propre, comme Anna pour Assistant ou Rome pour Voyage, et deux profils de Casama ne partagent jamais le même.

Le Coordinateur planifie les tâches plus importantes, les découpe en tickets et les confie à d'autres bots. Voir [Les bots qui travaillent ensemble](/guide/bots-together).

D'autres profils viennent de la [galerie ouverte](https://gallery.casama.ai/#bot), comme Compagnon d'études et Organisateur de maison, et affichent **Par** suivi du nom de leur auteur. Les nouveaux apparaissent sans mise à jour de l'app. N'importe qui peut en proposer un par pull request sur [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) ; un profil de la galerie demande avant d'agir, au moins avant les actions risquées.

## Votre premier bot

Lorsque vous vous connectez pour la première fois et n'appartenez encore à aucun espace de travail, Casama vous demande d'abord **Comment les bots doivent-ils vous appeler ?** Puis il crée un espace de travail à votre nom (« Espace de &lt;votre nom&gt; ») et un bot privé nommé Casama, et ouvre sa discussion. Il démarre avec les instructions du profil **Assistant personnel**, que vous pouvez modifier comme celles de n'importe quel bot. Les personnes qui rejoignent un espace de travail sur invitation sautent cette étape. Pour créer ou rejoindre un espace de travail et ajouter une clé étape par étape, choisissez plutôt **Configurer manuellement** pendant la création de l'espace.

La discussion s'ouvre vide, comme celle d'un nouveau bot : « Dites bonjour à Casama. », des tuiles pour **Connecter vos apps**, et quelques demandes de départ à toucher. Cette discussion est la conversation [Général](/guide/chat) de votre bot, où arrivent aussi ses résumés et ses suggestions.

- Sur Casama Cloud, le bot a déjà un modèle. Sur un serveur auto-hébergé, il utilise la première clé qui a un modèle par défaut. S'il n'y a encore aucune clé, ajoutez-en une d'abord dans **Réglages** → **Clés de modèle** ; sinon, votre premier message échoue avec un bouton **Ajouter une clé de modèle**.
- Le premier bot démarre avec les [points réguliers](/guide/routines#check-ins) activés : il peut donc vous contacter quand quelque chose a besoin de vous.
- Lancez l'[entretien de configuration](#the-setup-interview) quand vous voulez pour que le bot propose ses propres instructions, routines et connexions.

## L'entretien de configuration

L'entretien de configuration consiste en quelques questions rapides, après lesquelles le bot propose ses propres instructions, routines et les comptes à connecter. Un nouveau bot s'ouvre directement sur une discussion vide : vous pouvez donc commencer à écrire tout de suite et lancer l'entretien quand vous voulez.

1. Ouvrez le profil du bot et sélectionnez **Relancer la configuration** (sous **Avancé**).
2. Répondez à trois à six questions sur des cartes interactives : le travail, la façon dont vous aimez que les choses soient écrites, les outils et les comptes qu'il doit utiliser, et un éventuel planning.
3. Examinez la proposition sur sa carte d'approbation : de nouvelles instructions, jusqu'à cinq souvenirs, jusqu'à cinq routines (planifiées dans votre fuseau horaire) et les connexions à ajouter.
4. Approuvez-la. Le bot ne peut pas se connecter à des comptes à votre place : il vous indique donc lesquels connecter.

Vous pouvez la relancer aussi souvent que vous le voulez. Les bots créés par d'autres bots démarrent eux aussi avec une configuration en attente.

::: tip
La proposition est à haut risque : elle vous attend donc avec **Demander avant d'agir** et **Demander pour les actions risquées**. Un bot réglé sur **Agir en autonomie** l'applique sans demander.
:::

## Profil du bot

Ouvrez la discussion d'un bot et touchez son nom, ou sélectionnez **Plus** (le bouton **…**), puis **Profil du bot**. Changez le nom, l'icône, les instructions, le modèle (auto-hébergement uniquement) ou l'autonomie, puis sélectionnez **Enregistrer les modifications**.

### Donner une image à votre bot

Un bot peut utiliser n'importe quelle image : une photo, le logo de votre équipe, un personnage que vous avez dessiné, ou une image que Casama dessine pour lui.

1. Sur le profil du bot, touchez sa grande image en haut (elle porte un badge d'appareil photo), ou touchez **Image**, le premier choix sous **Icône**.
2. Choisissez **Prendre une photo** (téléphones), **Choisir une photo**, **Coller l'image** (quand il y en a une dans le presse-papiers) ou **En créer une avec l'IA**.
3. Déplacez et redimensionnez l'image sous le cadre. Faites-la glisser pour la déplacer ; pincez, faites défiler ou utilisez le curseur pour zoomer ; touchez deux fois pour zoomer sur un point. **Pivoter** et **Miroir** sont dans la barre d'outils, et **Réinitialiser** remet tout en place. Les petits aperçus montrent son rendu dans la barre latérale, en clair et en sombre, pendant que vous la déplacez.
4. Sélectionnez **Terminé**. La nouvelle image s'affiche aussitôt ; **Annuler** dans le message remet l'ancienne.

D'autres façons de faire :

- **Faites glisser une image** depuis votre bureau sur l'image du bot (Mac, Windows, Linux, l'app web et iPad).
- **Coller** : touchez l'image du bot, puis appuyez sur Cmd+V (Ctrl+V sur Windows et Linux).
- **Depuis une discussion ou la Bibliothèque** : ouvrez une image et sélectionnez **Utiliser comme image d'Ada** (ou **Utiliser comme image d'un bot** pour choisir le bot).
- **Demandez au bot** : « utilise cette image comme ton image » avec une image dans la discussion, ou « dessine-toi une nouvelle image ». Il ne peut le faire que pour une personne qui le gère, et « annuler » revient en arrière.

La feuille liste aussi les images **Récentes** du bot (un toucher pour revenir à l'une d'elles), **Recadrer** (ouvre l'image telle qu'elle était avant le recadrage, là où vous aviez laissé le cadre) et **Supprimer l'image**, qui revient à la mascotte qu'il avait avant, ou à ses initiales.

Les images avec des parties transparentes, comme les logos, peuvent être placées plus petites dans le cadre. Sous **Arrière-plan**, choisissez **Aucun** (pas de tuile, comme une mascotte), la couleur propre du bot, **Blanc** ou **Noir**.

**En créer une avec l'IA** propose des styles comme **Casama Cloud** (une nouvelle mascotte nuage), **3D douce**, **Aquarelle**, **Icône plate**, **Pixel art**, **Dessin au trait** et **Photo**. Décrivez ce qu'elle doit montrer, ou laissez vide et Casama le déduit du nom et des instructions du bot. Chaque toucher en dessine deux ; chacune coûte les mêmes crédits d'image que toute image créée par Casama, après la même vérification de sécurité.

Les couleurs du bot (dans la discussion, pendant les appels, dans les widgets) viennent de son image. L'image d'un bot reste dans son espace de travail : un modèle, un pack ou une carte A2A du bot utilise à la place la mascotte qu'il avait avant. Jusqu'à 20 nouvelles images par jour et par bot.

Les tuiles en haut ouvrent l'**Ordinateur**, la **Mémoire**, les **Routines**, les **Apps** (les intégrations de l'espace de travail qu'il peut utiliser) et la **Bibliothèque** du bot (tout ce qu'il a créé ; voir [Bibliothèque](/guide/library)). En dessous :

| Ligne | Ce qu'elle fait |
| --- | --- |
| **Dossier** | Regroupe les bots dans la barre latérale. |
| **Partage** | Qui peut discuter avec lui, le modifier ou le gérer. Voir [Modèles, partage et import](/guide/sharing). |
| **Ordinateur** | L'ordinateur que le bot utilise. **Automatique** désigne son ordinateur privé s'il en a un, sinon l'ordinateur d'équipe. |
| **Voix** | Sa voix de lecture à voix haute et les outils dont il dispose pendant les appels. Voir [Voix et appels](/guide/voice). |
| **Connaissances** | Les documents qu'il peut rechercher et citer. Voir [Mémoire et connaissances](/guide/memory). |
| **Points réguliers**, **Notifications de ce bot** | Son résumé du matin et ses suggestions, et ses heures silencieuses. |

Sous **Avancé** :

| Ligne | Ce qu'elle fait |
| --- | --- |
| **Règles d'action**, **Suivis** | Ce qu'il peut faire sans demander, et ce qu'il surveille. |
| **Plugins** | Des compétences et des outils issus de paquets de plugins. Voir [Plugins](/develop/plugins). |
| **Apps de messagerie**, **Bots liés**, **Publier en tant qu'agent A2A** | Les apps de messagerie externes, les bots des contacts de confiance et les agents externes. |
| **Partager comme modèle** | Un fichier ou un lien avec ses instructions, compétences et routines. |
| **Activité** | Chaque exécution, étape par étape. |
| **Séquences** | Des étapes enregistrées qu'il exécute sans réfléchir. Voir [Enseigner en montrant](/guide/teach#replays). |
| **Historique des réglages** | Chaque changement de ses réglages et son auteur, avec **Restaurer ces réglages**. |
| **Relancer la configuration** | Lance un nouvel entretien de configuration. |

En bas :

| Ligne | Ce qu'elle fait |
| --- | --- |
| **Supprimer toutes les discussions** | Supprime toutes les discussions avec le bot que vous avez le droit de supprimer. Les discussions de groupe et celles où il est en train de travailler restent, tout comme ses souvenirs, ses relevés d'utilisation et ce qu'il a créé. Voir [Supprimer une discussion](/guide/chat#delete-a-chat). |
| **Archiver le bot** | Le retire de la barre latérale et l'empêche de s'exécuter. Ses discussions et son historique sont conservés ; restaurez-le depuis **Ajouter** → **Bots archivés**. |

## Budgets et limites d'exécution

Chaque exécution est comparée à ses limites au démarrage, puis avant chaque étape de modèle. Une exécution qui atteint une limite s'arrête, échoue avec un message clair et conserve tout ce qu'elle a fait jusque-là.

| Limite | Par défaut | Code d'erreur |
| --- | --- | --- |
| Coût d'une exécution | $1 | `budget_exceeded` |
| Coût d'un bot par jour (UTC) | $10 | `daily_budget_exceeded` |
| Quota de coût mensuel de l'espace de travail | Aucun | `quota_exceeded` |
| Étapes de modèle dans une exécution | Selon le forfait (Gratuit 40, Plus 60, Pro 100, Max 150 ; 100 en auto-hébergement) | `max_steps_exceeded` |
| Durée d'une exécution | 30 minutes | `wall_time_exceeded` |
| Aucun modèle défini | | `no_model_configured` |

Avec les forfaits hébergés, une exécution peut aussi s'arrêter avec `out_of_credits` ou `computer_hours_exceeded`. Voir [Utilisation, budgets et forfaits](/guide/usage) pour les quotas et les dépenses.

Quand une exécution de discussion n'a plus d'étapes ou de temps, le bot ne se tait pas : il répond une dernière fois, sans outils, avec ce qu'il a accompli, ce qui l'a bloqué et ce qu'il suggère.

Le temps passé à vous attendre (une approbation, un secret ou une prise de contrôle) ne compte pas dans les 30 minutes. Comme la vérification a lieu entre les étapes, une étape peut faire légèrement dépasser son plafond à une exécution. Le coût du jour d'un bot s'affiche sur sa carte dans la liste des bots.

## Comment les bots chargent les outils

Un bot avec de nombreuses intégrations peut avoir des centaines d'outils. Envoyer chaque définition à chaque appel coûte des jetons : quand un bot dispose de plus de 30 outils, il démarre donc avec ses outils de base (mémoire, compétences, tâches, notifications, cartes et configuration) plus un index d'une ligne des autres groupes d'outils. Il charge un groupe quand il en a besoin, et le garde pour le reste de l'exécution.

Vous pouvez voir cela apparaître comme une étape dans la discussion. Rien d'autre ne change : le bot peut toujours utiliser n'importe quel outil autorisé. Les administrateurs du serveur peuvent changer le seuil avec `LAZY_TOOLS_THRESHOLD` (`0` le désactive).

## Les bots qui modifient leur propre configuration

Demandez une nouvelle capacité à un bot, et il peut souvent la mettre en place lui-même. Tout ce qui élargit sa portée vous montre toujours d'abord une carte d'approbation, quels que soient son autonomie ou ses règles. Tout ce qui le rend seulement plus prudent ou plus discret se fait immédiatement.

| Un bot peut | Comment il demande |
| --- | --- |
| Ajouter un serveur MCP pour lui-même : un serveur distant via son adresse https, ou un serveur qu'il exécute sur son propre ordinateur avec une commande comme `npx -y some-mcp-server` | Demande toujours |
| Proposer une app qui n'est pas intégrée, via son serveur MCP (il peut en chercher un dans le registre MCP public) | Affiche une carte avec **Connecter**. Vous vous y connectez ou y collez une clé. Voir [Apps absentes du catalogue](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Commencer à utiliser l'une des connexions de l'espace de travail, éventuellement avec seulement certains de ses outils | Demande toujours |
| Suggérer un plugin | Affiche une carte qui ouvre l'écran d'installation du plugin, où vous l'examinez et saisissez les clés éventuelles |
| Suggérer une nouvelle apparence pour l'app (un thème, des couleurs, des polices, clair ou sombre) | Affiche une carte. **Appliquer** change l'apparence sur cet appareil uniquement, avec **Annuler** |
| Ajouter une règle d'action pour lui-même | **Me demander d'abord** et **Me laisser terminer** s'appliquent immédiatement. Les règles **Agir directement** demandent toujours, et il ne peut jamais autoriser les paiements ou les connexions |
| Ajouter un site web ou un dépôt GitHub à ses connaissances | Comme toute autre action à risque moyen |
| Arrêter de vous notifier, ou définir ses propres heures silencieuses | Devenir plus discret s'applique immédiatement. Revenir à vos heures habituelles demande |
| Retirer un serveur qu'il a ajouté, arrêter d'utiliser une connexion, retirer ses propres connaissances | Ne demande jamais |

La clé d'un serveur est fournie sous la forme `{{secret:NAME}}` depuis **Réglages** → **Avancé** → **Secrets**. Si le secret n'existe pas encore, le bot vous le demande d'abord dans la discussion, et il doit être autorisé pour l'hôte du serveur. Les nouveaux outils arrivent à partir du message suivant du bot.

Les bots ne peuvent pas modifier la facturation, les membres, les clés de chiffrement, les secrets, le partage, ni leur propre autonomie ou budget.

## Limites

- Un bot garde sa propre copie d'une clé qu'il donne à un serveur. Si vous changez le secret plus tard, retirez le serveur et laissez le bot l'ajouter de nouveau.
- Un serveur qu'un bot exécute sur son ordinateur n'accepte que des réglages en clair, pas de secrets. Pour un serveur qui a besoin d'une clé, utilisez un plugin.
- L'app n'a pas de champs pour les budgets, les modèles de secours, le modèle économique ou l'effort de raisonnement. Définissez-les avec `casama bot create` lors de la création du bot, ou via l'API. Un bot peut aussi changer le budget d'un autre bot avec son outil `bots.update`, mais jamais au-delà du sien.
- La connexion ChatGPT ne fonctionne que depuis l'app de bureau ou la CLI. La version hébergée de Casama a besoin de l'accord d'OpenAI avant de pouvoir la proposer.

## Voir aussi

- [Discuter avec un bot](/guide/chat)
- [Autonomie et approbations](/guide/autonomy)
- [Utilisation, budgets et forfaits](/guide/usage)
- [Modèles, partage et import](/guide/sharing)
- [CLI](/develop/cli)
