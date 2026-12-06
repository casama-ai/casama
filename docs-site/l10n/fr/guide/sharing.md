# Modèles, partage et import

Vous pouvez transmettre un bot de deux façons : partager une copie sous forme de modèle que n'importe qui peut importer dans son propre espace de travail, ou donner aux personnes de votre espace de travail l'accès au bot lui-même. Vous pouvez aussi récupérer un bot depuis une autre app d'agents.

| Vous voulez | Utilisez |
| --- | --- |
| Donner à quelqu'un une copie d'un bot à configurer pour son propre usage | [Partager comme modèle](#share-a-bot-as-a-template) |
| Permettre à des collègues de discuter avec l'un de vos bots, de le modifier ou de le gérer | [Partage](#share-a-bot-with-people) |
| Transférer un agent depuis OpenClaw ou Hermes Agent | [Importer un agent](#import-an-agent) |
| Transférer un bot depuis Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark ou Instinct | [Coller la configuration d'un bot](#paste-a-bot-s-setup) |
| Récupérer ce que ChatGPT ou Claude sait de vous | [Importer des souvenirs](#import-memories-from-chatgpt-or-claude) |
| Partager une page, une image, un document ou un fichier créé par un bot | [Partager ce que créent les bots](#share-what-bots-make) |
| Partager une discussion | [Partager ou exporter une discussion](#share-or-export-a-chat) |

## Partager un bot comme modèle

Un modèle est une copie de la configuration d'un bot : ses instructions, ses compétences, ses routines et les services qu'il utilise. Il ne contient jamais de clés, de secrets ni de connexions.

1. Ouvrez **Profil du bot** → **Avancé** → **Partager comme modèle**.
2. Facultatif : cochez **Inclure les souvenirs**. Laissez cette option désactivée sauf si vous faites confiance aux destinataires, car elle transmet ce que le bot a appris sur vous et votre travail.
3. Choisissez comment le partager :
   - **Enregistrer en fichier** enregistre un fichier `.casama-bot.json`.
   - **Copier le lien** crée un lien et le copie. Les liens fonctionnent pendant 30 jours.

Toute personne qui peut voir le bot peut l'enregistrer en fichier. Créer un lien, et inclure les souvenirs, est réservé aux personnes qui gèrent le bot. Chaque partage est consigné dans le journal d'audit.

Ce que contient un modèle :

| Inclus | Jamais inclus |
| --- | --- |
| Nom, description et instructions | Les clés de modèle et le choix du modèle |
| Niveau d'autonomie | Les secrets et les mots de passe |
| Sa mascotte intégrée | Les connexions aux apps (jetons OAuth) |
| Les compétences propres du bot, avec leurs fichiers | Les compétences de l'espace de travail |
| Ses routines récurrentes | Routines ponctuelles |
| Les apps et les services qu'il utilise, par leur nom uniquement | |
| Les souvenirs, uniquement si vous avez coché **Inclure les souvenirs** | |

Les modèles utilisent le format ouvert `casama.bot`, qui est aussi celui qu'accepte le dépôt communautaire de modèles. Consultez [Modèles de bots](/develop/bot-templates) pour le format de fichier.

## Importer un bot

1. Ouvrez le modèle :
   - **Un fichier :** sélectionnez **Ajouter** (le bouton **+**) → **Importer un bot**, puis choisissez le fichier.
   - **Un lien :** ouvrez-le. Il fonctionne pour toute personne connectée à Casama, dans n'importe quel espace de travail.
2. Vérifiez **Ce qui est inclus** : les instructions, les compétences, les routines, les apps à **Connecter après l'import** et le nombre de souvenirs.
3. Choisissez de **Programmer ses routines** et de **Garder ses souvenirs** ou non.
4. Sur un serveur auto-hébergé, sous **Modèle**, choisissez une **Clé de modèle** de votre espace de travail et un **Modèle**. Le modèle par défaut de la clé est prérempli. Casama Cloud choisit le modèle pour vous et saute cette étape.
5. Sélectionnez **Importer un bot**.

Le nouveau bot vous appartient, et ses routines s'exécutent dans votre fuseau horaire. Casama ne peut pas se connecter aux apps à votre place : si le modèle en utilise, vous voyez lesquelles connecter dans Intégrations. L'import compte dans la limite de bots de votre espace de travail.

## Partager un bot avec des personnes

Par défaut, tout l'espace de travail peut discuter avec un bot. Rendez-le privé pour choisir précisément qui peut le voir, ou ajoutez les personnes qui doivent pouvoir le modifier.

1. Ouvrez **Profil du bot** → **Partage**.
2. Activez **Privé** pour masquer le bot à tout le monde sauf à vous et aux personnes que vous listez.
3. Sous **Personnes**, ajoutez des membres de l'espace de travail. Chacun commence avec **Peut discuter**.
4. Modifiez l'accès de chaque personne, ou retirez-la avec **×**.
5. Sélectionnez **Enregistrer**.

| Accès | Ce qu'elles peuvent faire |
| --- | --- |
| **Peut discuter** | Voir le bot et discuter avec lui. |
| **Peut modifier** | Aussi modifier ses réglages, sa mémoire, ses connaissances et les autres éléments que les gestionnaires d'un bot peuvent modifier. |
| **Peut gérer** | Aussi modifier qui a accès. |

Le créateur du bot et les admins de l'espace de travail peuvent toujours modifier le partage. Seuls les membres de l'espace de travail peuvent être listés, et chaque modification est consignée dans le journal d'audit. L'accès peut aussi être donné à tout un rôle (par exemple toutes les personnes admin ou plus) via l'API ; ces entrées s'affichent comme **Toutes les personnes …**.

Depuis la CLI, `casama bot create --private` crée un bot que vous êtes la seule personne à pouvoir voir.

### Un bot qui travaille pour quelqu'un n'utilise que ce qui appartient à cette personne

Quand plusieurs personnes utilisent un même bot, il agit pour la personne qui a lancé le travail, et n'utilise que ce que cette personne a le droit d'utiliser :

- Les outils locaux (serveurs MCP) sur l'ordinateur personnel de quelqu'un ne sont proposés que dans ses exécutions.
- Un bot dont l'ordinateur est l'ordinateur personnel de quelqu'un ne l'utilise pas dans les exécutions des autres.
- Les gestionnaires de mots de passe personnels et les forfaits ChatGPT fonctionnent de la même façon.

Les connaissances appartiennent au bot ou à l'espace de travail : toutes les personnes qui peuvent discuter avec le bot les partagent.

## Importer un agent

Récupérez un agent depuis OpenClaw ou Hermes Agent : son profil, ses compétences, ses programmations et ses souvenirs. Vous vérifiez tout avant la création du bot, et les clés et fichiers de réglages ne sont jamais lus.

1. Sélectionnez **Ajouter** (le bouton **+**) → **Importer un agent**.
2. Dans l'app pour ordinateur, choisissez **Choisir son dossier**. Sur tous les appareils, vous pouvez choisir **Importer un ZIP de son dossier** (un ZIP de tout le dossier personnel ou seulement de son dossier de travail : les deux fonctionnent).
3. Vérifiez ce qui a été trouvé. Modifiez le **Nom**, lisez la persona et décochez les compétences, routines ou souvenirs dont vous ne voulez pas. Les fichiers non importés sont listés avec la raison.
4. Sur un serveur auto-hébergé, choisissez une **Clé de modèle** et un **Modèle**. Sélectionnez ensuite **Importer un agent**.

Correspondances :

| Depuis | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Profil | `SOUL.md` et `AGENTS.md` ; `IDENTITY.md` donne le nom | `SOUL.md`, plus `AGENTS.md` ou `.hermes.md` |
| Faits | `MEMORY.md` | `memories/MEMORY.md` |
| Préférences | `USER.md` | `memories/USER.md` |
| Épisodes | Les 60 notes quotidiennes les plus récentes de `memory/` | |
| Compétences | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Routines | Les tâches programmées de `cron/jobs.json` | Les tâches programmées de `cron/jobs.json` |

En chemin :

- **Jamais lus :** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, les bases de données, les sessions, les journaux et l'historique des exécutions.
- **Non transformées en routines, avec une note :** les tâches en pause, ponctuelles, terminées et illisibles. Les tâches s'exécutent dans votre fuseau horaire.
- **Corrigés :** les noms de compétences invalides sont renommés, ainsi `Weekly Report` devient `weekly-report`.
- **Les autres fichiers** (comme `HEARTBEAT.md` ou des notes) peuvent être copiés dans `~/imported/openclaw/` ou `~/imported/hermes/` sur l'ordinateur du nouveau bot. Cochez **Copier … autres fichiers** pour cela.

L'import passe par la même vérification et les mêmes limites qu'un modèle : il n'y a donc qu'une seule façon de créer un bot depuis l'extérieur de Casama.

## Coller la configuration d'un bot

Récupérez un bot depuis Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet ou Cowork, Hark Pro, Instinct, ou toute autre app dont le bot sait se décrire. Votre ancien bot répond à une consigne avec sa configuration, et vous collez la réponse dans Casama. Rien n'est lu sur les serveurs de l'autre app.

1. Sélectionnez **Ajouter** (le bouton **+**) → **Importer un agent** → **Coller la configuration d'un bot**.
2. Choisissez où se trouve votre bot actuellement. **Copiez** la consigne et envoyez-la à votre ancien bot.
3. Collez toute sa réponse sous **2. Collez sa réponse**, puis sélectionnez **Suivant**.
4. Vérifiez ce qui a été trouvé, décochez ce que vous ne voulez pas, puis sélectionnez **Importer un agent**.

La consigne demande un format fixe :

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

Correspondances :

| Dans la réponse | Dans Casama |
| --- | --- |
| `NAME`, `ABOUT` | Le nom et la description du bot |
| `INSTRUCTIONS` | Ses instructions |
| `ASK_FIRST` | Une liste « Vérifier avec moi avant » dans ses instructions ; une règle comme « tout » le fait demander à chaque fois |
| `SCHEDULE` | Des routines. Les horaires peuvent être `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` ou `every 30 minutes`, et s'exécutent dans votre fuseau horaire |
| `EVENT` | Non transformés en routines. Une note indique le déclencheur le plus proche : Réunions, Messages, GitHub ou un webhook |
| `SKILL` | Des compétences, avec les étapes comme instructions de la compétence |
| `APP` | Affichées comme apps à connecter après l'import |
| `MEMORY`, `PREFERENCE` | Souvenirs |

En chemin :

- **Les clés sont retirées.** Les lignes qui ressemblent à des clés, des jetons, des mots de passe ou des numéros de carte sont supprimées avant toute lecture, avec une note indiquant combien.
- **Le Markdown est accepté.** Les libellés en gras, les titres comme `## Schedules`, les listes à puces et les blocs de code fonctionnent tous.
- **N'importe quel texte fonctionne.** Si le texte collé ne suit pas le format, par exemple un texte copié depuis une page de réglages, tout devient les instructions du bot, avec une note.
- **Ce qui n'est pas repris :** l'ordinateur, les fichiers et les connexions de l'autre app. Reconnectez-vous aux apps du bot dans Intégrations.
- **ChatGPT Dots** n'a pas de programmations, et ses souvenirs ne peuvent pas être listés un par un : un import depuis Dots se résume donc surtout à ses instructions.
- **Hark Pro** n'a pas de mémoire dans l'EEE, au Royaume-Uni ni en Suisse : un import depuis ces régions n'a donc pas de souvenirs.
- **Instinct** fonctionne par SMS : sa consigne est donc courte et demande des lignes simples sans mise en forme. Si sa réponse arrive en plusieurs SMS, collez-les tous ensemble dans la zone.

La même vérification et les mêmes limites qu'un modèle s'appliquent.

## Importer des souvenirs depuis ChatGPT ou Claude

1. Ouvrez l'écran **Mémoire** du bot et sélectionnez le bouton d'import.
2. **Copiez** la consigne dans ChatGPT ou Claude, puis collez sa réponse sous **Sa réponse** et sélectionnez **Suivant**.
3. Décochez ce qui est faux, puis sélectionnez **Enregistrer**.

Consultez [Mémoire et connaissances](/guide/memory).

## Partager ce que créent les bots

Les pages, images, vidéos, sons, documents et fichiers créés par un bot sont conservés dans la [Bibliothèque](/guide/library), et chacun peut être partagé séparément.

1. Ouvrez l'élément dans la Bibliothèque.
2. Sous **Qui peut voir**, choisissez **Moi uniquement**, **Espace de travail** ou **Toute personne ayant le lien**.

**Toute personne ayant le lien** donne un lien public que n'importe qui peut ouvrir sans connexion. Le rendre public à nouveau crée un nouveau lien, et l'ancien cesse de fonctionner. Un espace de travail peut créer au plus 20 nouveaux liens publics par jour, et chaque élément public propose un lien pour que les visiteurs le signalent. Consultez [Bibliothèque](/guide/library) pour plus de détails.

Pour mettre un site en ligne à sa propre adresse, ou sur votre propre domaine, consultez [Sites et domaines](/guide/sites-and-domains).

## Partager ou exporter une discussion

Via l'[API HTTP](/develop/api), vous pouvez :

- **Exporter une discussion** en Markdown ou en JSON (`GET /v1/conversations/{id}/export`). L'export ne contient que ce que vous pouvez y voir.
- **Partager un lien en lecture seule** vers une discussion (`POST /v1/conversations/{id}/share` avec `public: true`). Le lien montre la discussion telle que la personne qui l'a lancée la voyait, avec les pièces jointes listées par leur nom uniquement. Partager à nouveau crée un nouveau lien ; `public: false` le désactive. Seule la personne qui a lancé la discussion ou les gestionnaires du bot peuvent la partager, et une discussion qui contient des données personnelles d'un appareil ne peut pas être rendue publique.

L'app n'a pas encore de boutons pour cela.

## Limites

- Un modèle contient au plus 30 compétences, 20 routines, 200 souvenirs et 20 000 caractères d'instructions. Les imports d'agents qui dépassent ces limites sont réduits, avec une note.
- Les agents importés peuvent peser jusqu'à 50 Mo et compter 3 000 fichiers.
- Les liens de partage de modèle ne peuvent pas être révoqués depuis l'app ; ils expirent au bout de 30 jours.
- L'app ne partage un bot qu'avec des membres individuels. L'accès par rôle nécessite l'API (`PUT /v1/bots/{id}/access`).
- Les versions récentes d'OpenClaw gardent les tâches programmées dans une base de données, qui n'est pas lue : ces tâches ne sont donc pas reprises.
- Les autres fichiers sont conservés un jour après l'import d'un agent. Si le nouveau bot n'a pas encore d'ordinateur, ils ne peuvent pas être copiés ; donnez-lui un ordinateur et importez à nouveau.

## Voir aussi

- [Packs](/guide/packs) : partager plusieurs bots avec leurs compétences et leurs routines en un seul lien
- [Modèles de bots](/develop/bot-templates)
- [Bots et modèles](/guide/bots)
- [Mémoire et connaissances](/guide/memory)
- [Espaces de travail et équipes](/guide/workspaces)
