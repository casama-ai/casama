# Passer de Grok Bot à Casama

Ce guide fait correspondre les notions de Grok Bot à celles de Casama, et explique comment transférer vos Bots. Le plus rapide est de coller la configuration de chaque Bot dans Casama : son nom, ses instructions, ses programmations, ses compétences et ses apps sont repris, et vous vous reconnectez à ses apps. Vous pouvez aussi recréer un Bot à la main.

Casama n'est pas affilié à xAI ni à Grok Bot. Grok Bot est une marque de son propriétaire.

## Correspondances

| Dans Grok Bot | Dans Casama | À lire |
| --- | --- | --- |
| Un Bot | Un bot, avec ses propres instructions, modèle, mémoire, compétences, routines et ordinateur | [Bots et modèles](/guide/bots) |
| Un seul ordinateur cloud partagé par tous vos Bots | Un ordinateur Linux isolé pour chaque bot | [Ordinateurs](/guide/computers) |
| Programmations et événements | Routines : une fois, récurrentes, réunions, messages, GitHub ou un webhook | [Routines et déclencheurs](/guide/routines) |
| Les modèles et la place de marché des modèles | La galerie ouverte, plus Partager comme modèle et Importer un bot | [Modèles, partage et import](/guide/sharing) |
| Les Team Bots dans Slack ou Teams | Des apps de messagerie connectées à un bot, et des espaces de travail pour les personnes | [Apps de messagerie](/guide/chat-apps), [Espaces de travail et équipes](/guide/workspaces) |
| Un workflow enregistré une fois | Enseigner en montrant : enregistrez-le sur l'ordinateur du bot et il devient une compétence | [Enseigner en montrant](/guide/teach) |
| Les règles « Demander d'abord » | Le niveau d'autonomie et les règles d'action d'un bot | [Autonomie et approbations](/guide/autonomy) |
| Une réserve d'utilisation hebdomadaire, puis une facturation au coût des jetons | Des crédits sur Casama Cloud avec un budget par exécution et par jour, ou vos propres clés de modèle en auto-hébergement | [Utilisation, budgets et forfaits](/guide/usage) |

## Avant de commencer

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Choisissez où Casama tourne.** Casama Cloud propose un forfait gratuit, et les bots utilisent des modèles choisis par Casama. Sur votre propre serveur, vous fournissez une clé de modèle et pouvez utiliser n'importe quel fournisseur, un forfait ChatGPT ou des modèles locaux. Consultez [l'auto-hébergement](/self-hosting/) et [les tarifs](https://casama.ai/pricing).
2. **Rassemblez ce que possède chaque Bot.** Dans Grok Bot, notez les instructions de chaque Bot, ses programmations, les apps qu'il utilise et les canaux où il répond. Si vous avez partagé un Bot comme modèle, sa configuration se trouve dans le lien du modèle.
3. **Retirez les secrets de ce que vous copiez.** Ne collez ni clés ni mots de passe dans les instructions. Casama stocke les identifiants à part, et ils ne voyagent jamais dans un modèle.

## Coller la configuration d'un Bot

1. Dans Casama, sélectionnez **Ajouter**, puis **Importer un agent**, puis **Coller la configuration d'un bot**, et choisissez **Grok Bot**.
2. **Copiez** la consigne et envoyez-la à votre Grok Bot. Il répond avec sa configuration dans un format fixe.
3. Collez toute la réponse dans Casama et sélectionnez **Suivant**.
4. Vérifiez le nom, les instructions, les routines, les compétences et les souvenirs, décochez ce que vous ne voulez pas, puis importez.

Les programmations deviennent des routines. Les événements ne sont pas repris, et une note indique pour chacun le déclencheur Casama le plus proche. Les lignes qui ressemblent à des clés ou des mots de passe sont retirées. Consultez [Coller la configuration d'un bot](/guide/sharing#paste-a-bot-s-setup) pour le format et les correspondances.

Si votre Bot ne répond pas dans le bon format, collez plutôt ses instructions depuis Grok Bot : elles deviennent les instructions du nouveau bot.

## Recréer des bots à la main

1. Dans la barre latérale, sélectionnez **Ajouter**, puis **Nouveau bot**.
2. Sous **Persona**, choisissez un point de départ ou laissez **Vierge**, puis collez les instructions de Grok Bot dans **Instructions**. La galerie propose des [bots de départ](https://gallery.casama.ai/#bot) pour les tâches courantes.
3. Donnez-lui un nom et, sur un serveur auto-hébergé, choisissez une clé de modèle et un modèle sous **Avancé**.
4. Réglez la fréquence à laquelle il demande avant d'agir. Les nouveaux bots commencent sur **Demander pour les actions risquées**.

La principale différence : chaque bot a son propre ordinateur. Dans Grok Bot, un seul ordinateur, un seul ensemble de fichiers et de connexions sont partagés par tous les Bots d'une personne. Dans Casama, l'ordinateur, les fichiers et les connexions d'un bot appartiennent à ce bot, et vous pouvez le regarder en direct et prendre le contrôle. Les bots d'un espace de travail qui n'ont pas leur propre ordinateur utilisent l'ordinateur d'équipe de l'espace, un par espace de travail. Consultez [Ordinateurs](/guide/computers).

Vous pouvez fixer un plafond de coût pour chaque bot, par exécution et par jour, dans son profil. Consultez [Bots et modèles](/guide/bots#budgets-and-run-limits).

## Les programmations et les événements deviennent des routines

Demandez-le au bot dans la discussion (« Chaque jour de semaine à 9:00, résume ma boîte de réception ») et il crée la routine lui-même, ou ouvrez le profil du bot, puis **Routines**, puis **Nouvelle routine**.

- Une programmation devient **Répétition**, ou **Une fois** pour une seule occurrence.
- Un événement devient **Réunions** ou **Messages**, ou un déclencheur webhook ou GitHub sous **Avancé**.
- Vous pouvez faire s'arrêter une routine à une date donnée ou après un certain nombre d'exécutions.

Casama ne garantit pas une correspondance exacte pour chaque type d'événement de Grok Bot. Vérifiez chacun dans la liste des déclencheurs de [Routines et déclencheurs](/guide/routines). La galerie propose des [idées](https://gallery.casama.ai/#routine) de routines, comme un plan du matin ou un bilan hebdomadaire.

## Les modèles deviennent la galerie

Grok Bot partage un Bot sous forme de lien que quelqu'un d'autre ajoute comme copie. Casama fait de même avec **Profil du bot**, puis **Avancé**, puis **Partager comme modèle** : enregistrez un fichier ou copiez un lien, valable 30 jours. Les destinataires voient ce qui est inclus, puis l'importent. Les clés et les connexions ne sont jamais incluses dans un modèle.

Pour partir plutôt d'un bot, d'une routine, d'une compétence ou d'une app prêts à l'emploi, parcourez la [galerie](https://gallery.casama.ai). Les éléments qui correspondent aux modèles de Grok Bot sont listés sur [Modèles Grok Bot et leurs équivalents Casama](https://casama.ai/compare/grok-bot-templates).

## Les Team Bots dans Slack ou Teams deviennent des apps de messagerie

Dans Casama, une app de messagerie relie un bot à un outil de messagerie : Telegram, e-mail, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams ou Discord.

1. Ouvrez le bot, puis **Profil du bot**, **Avancé**, **Apps de messagerie**, **Connecter une app de messagerie**.
2. Choisissez Slack ou Microsoft Teams, et collez les identifiants de votre app Slack ou de votre bot Azure. L'app de messagerie affiche une adresse de webhook à recoller dans l'outil.
3. Sous **Expéditeurs autorisés**, ajoutez les personnes qui peuvent parler au bot. Tant que vous ne l'avez pas fait, il ne répond à personne.

Vous créez vous-même l'app Slack ou Teams, car Casama n'en installe pas pour vous. Chaque fil devient une conversation que les personnes de l'espace de travail voient aussi dans l'app Casama. Pour que plusieurs personnes partagent un bot dans Casama, invitez-les dans un [espace de travail](/guide/workspaces) : par défaut, tout le monde peut y discuter avec un bot, et vous pouvez réserver un bot à certaines personnes. Les rôles sont Propriétaire, Admin et Membre. Vous pouvez aussi réunir plusieurs bots dans une [discussion de groupe](/guide/group-chats).

## Les workflows enregistrés deviennent « Enseigner en montrant »

Grok Bot peut apprendre un workflow à partir d'un seul enregistrement. Casama aussi, sur un bot doté d'un ordinateur avec bureau :

1. Ouvrez l'ordinateur du bot, puis **Ouvrir la vue en direct**, puis **Prendre le contrôle**.
2. Ouvrez **Plus**, puis **Enseigner une tâche**, et faites la tâche une fois. Marquez tout élément sensible comme secret.
3. Touchez **Arrêter**. Le bot rédige une compétence à partir de vos étapes, et vous la vérifiez, l'enregistrez et l'essayez.

Vous pouvez aussi enregistrer les étapes sous forme de séquence qui s'exécute sans le modèle. Consultez [Enseigner en montrant](/guide/teach).

## L'adresse e-mail d'un Bot devient l'adresse e-mail d'un bot

Grok Bot attribue à chaque compte une seule adresse, partagée par tous ses Bots. Casama donne à chaque bot la sienne : ouvrez le bot, puis **Profil du bot** → **Adresse e-mail**, et choisissez un nom. Vos e-mails arrivent comme un message de discussion auquel le bot répond ; ceux d'inconnus sont conservés, mais ne déclenchent rien. Les adresses avec un signe plus (`ada+shop@`) donnent à chaque tâche son propre canal, et les routines peuvent les surveiller. Voir [L'adresse e-mail d'un bot](/guide/bot-email).

## Ce qui change

- **Modèles.** Sur Casama Cloud, Casama choisit le modèle. Sur un serveur auto-hébergé, c'est vous qui le choisissez, bot par bot.
- **Hébergement.** Grok Bot ne tourne que dans le cloud de xAI. Casama tourne sur Casama Cloud, ou sur votre propre ordinateur ou serveur (gratuit pour un usage personnel ; licence payante pour les entreprises).
- **Dépenses.** Casama affiche le coût de chaque réponse, et une exécution s'arrête quand elle atteint son budget.
- **Maturité.** Casama est récent et sa communauté est plus petite que celle de Grok Bot.

## Pour aller plus loin

- Les prix côte à côte : [Tarifs de Grok Bot](https://casama.ai/compare/grok-bot-pricing) et [Grok Bot est-il gratuit ?](https://casama.ai/compare/is-grok-bot-free)
- La comparaison complète : [Casama ou Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
