---
description: "Réponses aux questions courantes sur Casama : ce que sont les bots, les tarifs et les forfaits, la confidentialité, les modèles d'IA utilisés, l'auto-hébergement, les apps et les approbations."
---

# FAQ

## Premiers pas

### Qu'est-ce que Casama ?

Casama vous donne des collègues IA, appelés bots, qui continuent de travailler une fois la discussion fermée. Chaque bot a ses propres instructions, sa mémoire, ses compétences et un ordinateur Linux isolé. Il peut faire des recherches, rédiger, coder, naviguer sur le web et exécuter des tâches planifiées, et il vous demande avant de faire quoi que ce soit de risqué.

Vous pouvez l'utiliser sur Casama Cloud, le service hébergé, ou faire tourner l'ensemble sur votre propre serveur, gratuitement. Voir [Qu'est-ce que Casama](/introduction).

### En quoi Casama diffère-t-il d'un assistant de discussion ?

Un assistant de discussion répond dans une zone de texte pendant que vous regardez. Un bot Casama a son propre ordinateur, vos outils, une mémoire et un planning : il fait donc le travail lui-même, remplit le formulaire, prépare l'e-mail, construit la page, et revient quand c'est fini ou quand il a besoin de vous.

Il travaille selon des plannings et des déclencheurs quand vous n'êtes pas là, prend les devants avec un résumé du matin et des suggestions, utilise vos outils grâce aux connexions, et vous demande avant les étapes risquées. Ce qu'il crée est rangé dans la [Bibliothèque](/guide/library). Vous pouvez l'héberger vous-même, avec n'importe quel modèle.

### Que peut faire mon premier bot dès le premier jour ?

À votre première connexion, Casama vous demande comment les bots doivent vous appeler, crée un espace de travail à votre nom et un bot personnel appelé Casama, puis ouvre sa discussion. Sur Casama Cloud, le bot a déjà un modèle : vous pouvez donc lui confier du travail tout de suite. La discussion commence par des tuiles pour **Connecter vos apps** et quelques demandes de départ à toucher.

Il peut utiliser son ordinateur pour faire des recherches, rédiger, coder et garder des fichiers, créer des pages et des documents, et mettre en place des rappels et des routines à partir d'une simple demande comme « Rappelle-moi dans 20 minutes d'appeler Ana ». Ses points réguliers sont activés : chaque matin, il envoie un résumé, et dans la journée il propose des suggestions que vous acceptez ou ignorez. Voir [Votre premier bot](/guide/bots#your-first-bot).

### Sur quels appareils puis-je l'utiliser ?

Il existe des apps pour iPhone, iPad, Android, Mac, Windows et Linux, et une app web sur [app.casama.ai](https://app.casama.ai). La CLI `casama` fonctionne dans le terminal et dans les scripts : installez-la avec `brew install stackwares/tap/casama` ou téléchargez-la depuis la [page des versions](https://github.com/casama-ai/casama-releases/releases).

Vous pouvez aussi joindre vos bots depuis des apps de messagerie comme Slack, Telegram et WhatsApp, et depuis des outils de code IA via MCP. Quelques fonctions nécessitent l'app de bureau : la connexion avec un abonnement ChatGPT, le prêt de votre propre ordinateur aux bots, et iMessage, qui nécessite un Mac. Voir [Démarrage rapide](/quick-start).

### Faut-il prendre l'app Mac sur le site web ou sur le Mac App Store ?

Prenez-la sur le site web ([casama.ai/download](https://casama.ai/download)), sauf si vous préférez l'App Store. La version du site web sait tout faire. L'App Store d'Apple impose un bac à sable, qui garde une app enfermée dans sa propre boîte : la version App Store laisse donc de côté les fonctions qui vont au-delà de l'app :

| | Depuis le site web | Mac App Store |
| --- | --- | --- |
| Discussion, bots, voix, widgets, notifications | Oui | Oui |
| Laisser les bots utiliser votre Mac (terminal, fichiers, navigateur, apps de bureau) | Oui | Non |
| Agents de code et serveurs MCP locaux sur votre Mac | Oui | Non |
| Faire tourner votre propre serveur Casama sur ce Mac (**Exécuter sur ce Mac**) | Oui | Non |
| La demande rapide lit la fenêtre au premier plan et votre sélection | Oui | Non |
| Surveiller des dossiers pour repérer les nouveaux fichiers | Oui | Non |
| Mises à jour | L'app se met à jour toute seule | Via l'App Store |
| Mode de paiement | Paiement sur le web | Achat intégré (aux États-Unis, un lien de paiement web aussi) |

Votre compte, vos bots et vos discussions sont stockés sur le serveur : vous pouvez donc changer plus tard en installant l'autre version et en vous connectant. Un forfait acheté dans une version reste lié à la boutique où vous l'avez acheté. Pour le gérer ou le résilier, retournez dans cette boutique (voir [Où est-ce que je paie ?](#where-do-i-pay)).

### Quelles langues Casama prend-il en charge ?

Pour l'instant, les apps sont uniquement en anglais.

### Faut-il des compétences techniques ?

Pas pour Casama Cloud. Connectez-vous avec Google, Apple ou votre e-mail, et demandez à un bot ce dont vous avez besoin, avec vos mots. Il crée ses propres routines quand vous le demandez, et la plupart des apps se connectent en une seule connexion. Pour certaines apps de messagerie, il faut coller des clés tirées des réglages développeur de l'app.

Héberger Casama vous-même demande un peu plus : il vous faut Docker, mais les apps de bureau l'installent en un clic. Voir [Auto-hébergement](/self-hosting/).

### Casama est-il open source ?

Oui, en partie. Les apps de Casama, `computerd`, les SDK, la CLI et le serveur MCP sont open source (AGPL-3.0 et Apache-2.0), tout comme tout ce qui décide de ce qu'un bot a le droit de faire : les règles de sécurité, l'ordinateur du bot et sa protection réseau. Casama Cloud tourne sur le Casama Engine, qui n'est pas open source. Si vous modifiez une partie sous AGPL et la mettez à disposition d'autres personnes, vous partagez aussi vos modifications sous AGPL-3.0. Une licence commerciale est disponible. Le code est sur [GitHub](https://github.com/casama-ai/casama). Voir [Open source](https://casama.ai/open-source) et [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### Comment m'inscrire ?

Téléchargez l'app sur [casama.ai/download](https://casama.ai/download) (ou ouvrez [app.casama.ai](https://app.casama.ai)) et continuez avec Google, Apple ou votre e-mail. Pas de liste d'attente, pas besoin d'invitation. Vous pouvez aussi commencer depuis Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), par e-mail (**get@casama.app**) ou sur Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Voir [S'inscrire](/guide/getting-an-invite).

### J'ai un code d'invitation. Et maintenant ?

Ouvrez le lien d'invitation de la personne qui vous a invité, ou saisissez le code sur [casama.ai/waitlist](https://casama.ai/waitlist) avec votre e-mail. Inscrivez-vous ensuite avec cette adresse : Google, Apple et le lien par e-mail fonctionnent tous, tant que c'est la même adresse. Vous recevez tous les deux des crédits après votre première discussion. Vous pouvez aussi envoyer votre code à [@casama_ai_bot](https://t.me/casama_ai_bot) sur Telegram ou le mettre dans l'objet d'un e-mail à **get@casama.app**.

## Forfaits et facturation

### Est-ce gratuit ?

L'auto-hébergement est gratuit pour l'usage personnel d'une personne ; une entreprise doit prendre une [licence](/self-hosting/licenses) payante. Vous payez votre fournisseur de modèles et votre serveur. Un modèle local n'entraîne aucun coût de modèle. [Casama Link](/self-hosting/remote-access), qui rend un serveur installé sur votre propre ordinateur accessible depuis votre téléphone, est gratuit lui aussi.

Casama Cloud, le service hébergé, propose un forfait Gratuit sans limite de durée : 1 $ de crédits chaque mois, 3 bots et un ordinateur cloud avec 5 heures d'ordinateur. Trois forfaits payants en offrent davantage. Voir [Utilisation, budgets et forfaits](/guide/usage).

### Quels sont les forfaits et combien coûtent-ils ?

Casama Cloud propose quatre forfaits :

- **Gratuit** : 0 $. 1 $ de crédits par mois, 3 bots, 1 ordinateur, 5 heures d'ordinateur par mois, 1 personne, 1 Go de stockage dans la Bibliothèque.
- **Plus** : 15 $ par mois ou 150 $ par an. 5 $ de crédits par mois, 10 bots, 2 ordinateurs, 30 heures d'ordinateur, 1 personne, 10 Go.
- **Pro** : 49 $ par mois ou 490 $ par an. 15 $ de crédits par mois, bots illimités, 5 ordinateurs, 100 heures d'ordinateur, 3 personnes, 50 Go.
- **Max** : 99 $ par mois ou 899 $ par an. 30 $ de crédits par mois, bots illimités, 10 ordinateurs, 300 heures d'ordinateur, 10 personnes, 200 Go.

Plus, Pro et Max peuvent aussi se payer à la semaine : 7,99 $, 19,99 $ et 39,99 $, avec chaque semaine un quart des crédits mensuels.

Les forfaits plus importants ont aussi des ordinateurs plus puissants. Les forfaits peuvent changer : **Réglages → Facturation** affiche toujours ceux en vigueur. Voir [Tarifs](https://casama.ai/pricing) et [Forfaits](/guide/usage#plans).

### À quoi servent les crédits ?

Sur Casama Cloud, un crédit vaut un dollar. Les crédits paient ce qui coûte de l'argent à chaque fois qu'un bot travaille : les modèles d'IA, le temps d'ordinateur cloud au-delà des heures de votre forfait, les appels en direct, les images et la vidéo, la lecture à voix haute et la dictée, les apps connectées via le compte connecteur de Casama, et les recherches de données payantes, qui demandent toujours votre accord et affichent le prix.

Une exécution en attente de votre approbation, ou un ordinateur en veille, ne coûte rien. Une exécution qui échoue à cause de Casama ou d'un fournisseur de modèles ne coûte pas de crédits de modèle. Un serveur auto-hébergé n'utilise pas de crédits : vous payez directement vos fournisseurs.

Les crédits appartiennent à l'espace de travail. Les crédits inclus d'un mois sont valables jusqu'à la fin du mois suivant, et les packs de crédits achetés sur le web ainsi que les récompenses durent 12 mois. Les packs de crédits achetés dans l'App Store ou Google Play n'expirent jamais. Les crédits qui expirent le plus tôt sont dépensés en premier. Voir [Crédits](/guide/usage#credits).

### Que se passe-t-il quand je n'ai plus de crédits ?

Les bots arrêtent de lancer du nouveau travail payant et vous expliquent pourquoi. Rien n'est facturé sans que vous achetiez un pack de crédits ou changiez de forfait. Avec un forfait payant, vous pouvez acheter des packs de 10 $ ou 25 $ de crédits. Avec le forfait Gratuit, l'écran d'abonnement affiche les forfaits payants.

Chaque forfait comporte aussi une limite quotidienne de ce que Casama Cloud dépense pour vous par jour (0,25 $ sur Gratuit, 5 $ sur Plus, 10 $ sur Pro et 25 $ sur Max), réinitialisée à minuit UTC, et un nombre d'heures d'ordinateur par mois. Épuiser ces heures arrête seulement les ordinateurs des bots ; la discussion continue de fonctionner avec les crédits. Quand le solde d'un espace de travail passe sous 1 $, ses propriétaires reçoivent une notification, au plus une fois par semaine. Voir [Quand une exécution atteint une limite](/guide/usage#when-a-run-hits-a-limit).

### Puis-je limiter les dépenses d'un bot ?

Oui. Chaque bot a un budget par exécution (1 $ par défaut) et par jour (10 $ par défaut). Quand une exécution atteint son budget, elle s'arrête et vous prévient. L'écran **Utilisation** montre les dépenses par bot, par modèle, par jour et par origine du travail, et **Réglages > Afficher l'utilisation sous les réponses** affiche le coût de chaque réponse sous celle-ci. Voir [Budgets des bots](/guide/usage#bot-budgets).

### Y a-t-il un essai gratuit ?

Pro est gratuit pendant 7 jours, une fois par personne, si vous n'avez jamais eu d'abonnement. Pendant l'essai, l'espace de travail reçoit 2 $ de crédits et 10 heures d'ordinateur ; le premier paiement complète le mois jusqu'à 15 $.

Une fois par personne signifie une fois par boîte e-mail : les comptes utilisant la même boîte e-mail partagent l'essai, et supprimer un compte pour se réinscrire ne le relance pas. Voir [Forfaits](/guide/usage#plans).

### Puis-je ajouter des personnes à mon espace de travail ?

Pro inclut 3 personnes et Max en inclut 10. Sur le web, Pro et Max peuvent ajouter d'autres personnes à 12 $ par mois chacune (120 $ par an). Gratuit et Plus sont pour une seule personne, le propriétaire : inviter quelqu'un nécessite donc Pro ou Max. Voir [Espaces de travail et équipes](/guide/workspaces).

### Où est-ce que je paie ?

Cela dépend de l'endroit où vous utilisez l'app. Sur iPhone, iPad et l'app du Mac App Store, vous payez par achat intégré, et aux États-Unis il existe aussi un lien de paiement web. Sur Android, vous payez via Google Play. Sur le web, Windows, Linux et l'app Mac téléchargée sur le site, vous passez par le paiement web.

Les packs de crédits coûtent leur valeur faciale sur le web et un peu plus dans l'App Store et Google Play, car les boutiques prélèvent une commission. Les coordonnées de carte sont gérées par Apple, Google ou Dodo Payments ; Casama ne voit jamais votre numéro de carte. Voir [Où acheter](/guide/usage#where-you-can-buy).

### Comment résilier ?

Ouvrez **Réglages → Facturation** et touchez **Gérer l'abonnement**. Un abonnement souscrit dans une boutique se gère et se résilie dans cette boutique : sur iPhone dans **Réglages > Compte Apple > Abonnements**, et sur Android dans **Play Store > Paiements et abonnements**.

La résiliation d'un abonnement en boutique conserve l'accès jusqu'à la fin de la période payée. Voir [Utilisation, budgets et forfaits](/guide/usage#where-you-can-buy).

### Puis-je être remboursé ?

Non. Les paiements ne sont pas remboursables, sauf lorsque la loi ou les règles de la boutique imposent un remboursement. Nous ne remboursons pas les périodes partiellement utilisées, les crédits non utilisés ni les changements d'avis. La résiliation arrête le prochain renouvellement ; les abonnements en boutique conservent l'accès jusqu'à la fin de la période payée.

Les achats sur l'App Store et Google Play sont facturés par Apple et Google, qui décident de tout remboursement selon leurs propres règles. Si un paiement est remboursé ou contesté, le forfait prend fin pour la période payée et les crédits ajoutés ce mois-là sont repris. Un pack de crédits remboursé reprend ses crédits. Voir les [conditions](https://casama.ai/terms#paid).

### Que se passe-t-il si je passe à un forfait inférieur ?

Votre espace de travail conserve tout : bots, discussions, fichiers et souvenirs. Chaque bot déjà créé continue de fonctionner sur les crédits du nouveau forfait, même si vous avez plus de bots que le forfait n'en inclut. Vous ne pouvez pas ajouter un autre bot ni réactiver un bot archivé tant que vous ne repassez pas sous le nombre du forfait ou ne passez pas à un forfait supérieur. Seul le nombre d'ordinateurs cloud du nouveau forfait démarre, les plus anciens d'abord, et les points réguliers sont limités de la même façon au nombre de bots du forfait. Voir [Utilisation, budgets et forfaits](/guide/usage).

## Compte et données

### Qui peut voir mes données ?

Sur Casama Cloud, vos discussions, souvenirs et fichiers servent à faire fonctionner Casama pour vous. Dans un espace de travail partagé, les membres voient le contenu selon leur rôle. Vos informations À propos de vous, ce que les bots apprennent sur vous et les données de vos appareils restent privés. Chaque table utilise la sécurité au niveau des lignes : un espace de travail ne peut donc pas lire les données d'un autre, et les propriétaires d'espace de travail peuvent chiffrer le contenu au repos.

Sur un serveur auto-hébergé, seules les personnes ayant accès à votre serveur peuvent voir vos données, et Casama ne les reçoit pas. De lui-même, le serveur n'envoie que son [renouvellement de licence](/self-hosting/what-goes-home) ; la télémétrie reste désactivée sauf si son propriétaire l'active. Les apps officielles connectées à votre serveur n'envoient que des rapports de plantage et un signal anonyme par jour. Voir [Confidentialité et sécurité](/guide/privacy).

### Mes données servent-elles à entraîner des modèles d'IA ?

Non. Vos discussions, souvenirs et fichiers servent uniquement à faire fonctionner Casama pour vous. Nous ne vendons aucune donnée, n'affichons aucune publicité, et vos clés n'atteignent jamais le modèle.

Pour vous répondre, un bot envoie la conversation et le contexte nécessaire au modèle qui le fait tourner. Les fournisseurs de modèles ont leurs propres règles concernant les données qu'ils reçoivent. Un modèle local les garde sur votre machine. Voir la [Politique de confidentialité](https://casama.ai/privacy).

### Où mes données sont-elles stockées ?

Sur Casama Cloud, la base de données et la connexion tournent sur les propres serveurs de Casama, avec Cloudflare pour la diffusion, le stockage des fichiers et la protection contre les attaques. Les requêtes aux modèles passent par OpenRouter, et les appels en direct et la lecture à voix haute par Google. Casama est basé aux Philippines, et certains fournisseurs traitent des données dans d'autres pays, dont les États-Unis. Les sauvegardes chiffrées sont conservées 14 jours.

Sur un serveur auto-hébergé, vos données restent sur votre serveur. Voir la [Politique de confidentialité](https://casama.ai/privacy).

### Comment exporter mes données ?

Ouvrez **Réglages → Confidentialité** et touchez **Exporter mes données**, ou exécutez `casama account export`. Vous obtenez un ZIP de fichiers JSON avec tout ce que vous pouvez voir : bots, discussions, souvenirs, compétences, routines, utilisation et plus encore. Les secrets et les clés n'apparaissent que par leur nom.

L'export n'inclut pas ce que les bots ont créé dans la Bibliothèque ; ouvrez ou téléchargez ces éléments depuis la Bibliothèque. Une discussion peut être exportée seule en Markdown ou en JSON. Voir [Exporter vos données](/guide/privacy#export-your-data).

### Comment supprimer mon compte ?

Ouvrez **Réglages → Confidentialité**, puis sous **Zone de danger** touchez **Supprimer mon compte**, et saisissez votre e-mail pour confirmer. Vous êtes déconnecté partout en même temps, et l'app affiche la date à laquelle vos données seront effacées. Sur Casama Cloud, c'est au bout d'un délai de grâce de 7 jours.

Un espace de travail dont vous êtes le seul propriétaire est supprimé avec votre compte, même si d'autres personnes l'utilisent. L'app n'a pas encore d'écran pour faire de quelqu'un d'autre un propriétaire : demandez donc de l'aide d'abord si l'espace de travail doit être conservé. Voir [Supprimer votre compte](/guide/privacy#delete-your-account), et [casama.ai/delete-account](https://casama.ai/delete-account) pour supprimer sans l'app.

### Que se passe-t-il si j'arrête d'utiliser Casama ?

Un espace de travail inutilisé pendant 30 jours se met au repos : les routines et les suivis sont mis en pause, et rien n'est supprimé. Il se réveille quand quelqu'un revient. Après 6 mois sans utilisation, les fichiers enregistrés de ses ordinateurs cloud sont supprimés, et après 12 mois sans que vous utilisiez Casama (24 si vous avez déjà payé), le compte est supprimé. Vous recevez un e-mail et une notification push avant chaque étape, et les forfaits payants ne sont jamais concernés. Voir [Comptes inactifs](/guide/privacy#inactive-accounts).

### Le modèle voit-il mes mots de passe et mes clés API ?

Non. Les secrets sont rangés dans un coffre et insérés au moment où un outil les utilise, à l'intérieur de l'ordinateur ou de la requête. Ils sont masqués dans les journaux et jamais placés dans l'entrée du modèle.

### Comment sécuriser mon compte ?

Activez la connexion en deux étapes avec une app d'authentification, ajoutez une clé d'accès pour vous connecter avec Face ID, une empreinte digitale ou le verrouillage de votre écran, et activez le verrouillage de l'app pour que Casama vous demande de le déverrouiller à l'ouverture. Avec **Confirmer les actions risquées** activé (par défaut), Casama vous demande aussi de déverrouiller à nouveau avant des actions comme la suppression de votre compte ou l'autorisation d'une demande à haut risque. Voir [Connexion en deux étapes](/guide/privacy#two-step-sign-in).

## Bots, apps et apps de messagerie

### Quels modèles puis-je utiliser ?

Sur Casama Cloud, Casama choisit et fait tourner les modèles pour vous : vous n'avez pas besoin de clé. Les modèles sont payés avec vos crédits.

Sur votre propre serveur, utilisez n'importe quel modèle pour lequel vous avez une clé : OpenAI, Anthropic, Google, xAI, OpenRouter, ou n'importe quel point de terminaison compatible OpenAI (Ollama, vLLM, LM Studio et d'autres). Chaque bot choisit son propre modèle, avec des modèles de secours. Voir [Bots et modèles](/guide/bots).

### Puis-je utiliser mon abonnement ChatGPT ?

Oui, sur un serveur auto-hébergé. Dans l'app de bureau, ouvrez **Réglages** → **Clés de modèle** et choisissez **Continuer avec ChatGPT**, ou exécutez `casama credential chatgpt` dans la CLI. Les appels de modèle des bots sont alors décomptés des limites de votre abonnement, et personne d'autre que vous ne peut l'utiliser. Casama Cloud ne le propose pas. Voir [Connecter un abonnement ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### Puis-je l'utiliser entièrement hors ligne ou avec des modèles locaux ?

Vous pouvez faire tourner le serveur sur votre propre réseau et utiliser un modèle local via un point de terminaison compatible OpenAI, et ses appels sont gratuits. Un modèle local peut lire des images, et un modèle d'embeddings local garde aussi la recherche dans la mémoire sur votre machine. Les bots qui naviguent sur le web ou utilisent des apps cloud ont tout de même besoin d'internet pour ces tâches. La licence se renouvelle en ligne tous les 30 jours ; une licence professionnelle annuelle peut inclure une clé hors ligne. Voir [Modèles locaux](/guide/bots#local-models).

### Comment les bots utilisent-ils mes autres apps ?

Grâce aux connexions. Ouvrez **Réglages** → **Intégrations**, choisissez une app dans le catalogue et connectez-la en vous connectant une seule fois ou avec une clé API. Vous pouvez aussi ajouter n'importe quel serveur MCP, des identifiants provenant d'un gestionnaire de mots de passe comme 1Password ou Bitwarden, et des plugins.

Chaque connexion est stockée chiffrée, et chaque bot n'obtient que les connexions que vous lui donnez. Voir [Apps et connexions](/guide/connections).

### Un bot peut-il me répondre sur WhatsApp, Telegram ou iMessage ?

Oui. Sur Casama Cloud, vous pouvez commencer tout de suite, sans rien configurer, avec le bot Telegram de Casama ([@casama_ai_bot](https://t.me/casama_ai_bot)), en écrivant à **get@casama.app**, ou en envoyant un message à Casama sur [Messenger](https://m.me/1539129842611601). Vous pouvez aussi connecter un de vos bots à Telegram, l'e-mail, les SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams et Discord, et chaque conversation apparaît aussi dans l'app Casama. Assignez-lui un ticket Linear ou Jira et il répond par un commentaire.

Chaque app de messagerie connectée appartient à un seul bot, et le bot ne répond qu'aux personnes de sa liste **Expéditeurs autorisés**. iMessage nécessite que votre Mac soit allumé avec l'app de bureau ouverte. Les discussions de groupe sur WhatsApp et iMessage ne sont pas prises en charge, et les boutons d'approbation n'existent que dans Telegram et Slack. Voir [Apps de messagerie](/guide/chat-apps).

### Un bot participe-t-il à mes réunions ?

Non. Casama n'envoie pas de bot dans vos appels. Un bot peut travailler à partir des notes que votre app de réunion prend déjà, ou de votre agenda, et rédiger un résumé avec les décisions et les actions à mener. Voir [Notes de réunion](/guide/meetings).

### Un bot peut-il travailler selon un planning ?

Oui. Une routine est un travail qu'un bot fait plus tard, tout seul : une fois à l'heure que vous choisissez, selon un planning répété, ou quand quelque chose se produit, comme un webhook, une réunion, un message ou un événement sur votre téléphone. Le plus simple est de demander dans la discussion, par exemple « Chaque jour de la semaine à 9:00, résume ma boîte de réception ». Une routine peut s'arrêter à une date donnée ou après un certain nombre d'exécutions. Voir [Routines](/guide/routines).

### Chaque bot a-t-il son propre ordinateur ?

Chaque bot travaille sur un ordinateur Linux isolé avec un shell, un dossier personnel conservé d'une discussion à l'autre et un navigateur qui reste connecté. Par défaut, les bots partagent l'ordinateur d'équipe de l'espace de travail, et vous pouvez donner à un bot son propre ordinateur privé, avec en option un bureau que vous pouvez regarder en direct.

Un ordinateur se met en veille après 5 minutes sans rien à faire et se réveille avec tout intact, et un ordinateur en veille ne coûte rien. Sur Casama Cloud, votre forfait fixe le nombre d'ordinateurs dont vous disposez et le nombre d'heures qu'ils peuvent tourner chaque mois. Voir [Ordinateurs](/guide/computers).

### Un bot peut-il utiliser mon propre ordinateur ?

Oui, si vous l'autorisez. L'app de bureau pour macOS, Windows et Linux peut prêter votre machine aux bots que vous choisissez, pour exécuter des commandes, modifier des fichiers dans les dossiers que vous partagez et utiliser vos apps de bureau. Tout ce qu'un bot fait sur votre machine s'affiche à l'écran et peut être arrêté, et rien n'est autorisé tant que vous ne l'avez pas activé. Voir [Votre propre ordinateur](/guide/companion).

### Autoriser un bot sur mon ordinateur l'y déplace-t-il ?

Non. Le bot garde son propre ordinateur, et le vôtre devient un second endroit où il peut aussi travailler. Par défaut (**Automatique**), il utilise son propre ordinateur, sauf si une tâche a besoin de vos fichiers, de vos apps ou de vos comptes connectés. Vous pouvez changer cela pour chaque bot sous **Travaille sur**. Voir [Où travaille un bot](/guide/companion#where-a-bot-works).

### Un bot peut-il naviguer sur mon téléphone, mon Mac ou mon ordinateur Linux ?

Oui. Sur iPhone, iPad, Android, Mac (macOS 14 et versions ultérieures) et Linux (avec WebKitGTK 4.1), Casama inclut un petit navigateur intégré que vos bots peuvent utiliser sous vos yeux – pratique quand un site demande votre connexion ou bloque l'ordinateur cloud du bot. Touchez ou cliquez sur la page pour prendre le contrôle, touchez **Rendre le contrôle** quand vous avez terminé, et **Arrêter** à tout moment. Voir [Navigateur intégré](/guide/in-app-browser).

### Pourquoi mon bot ne navigue-t-il plus sur mon Mac ?

Désormais, un bot navigue par défaut sur son propre ordinateur. Le navigateur séparé de votre Mac n'est utilisé que lorsque le bot le demande, ou pour une page que seul votre Mac sert, comme `localhost:3000`. Pour naviguer sur votre Mac à chaque fois, réglez le bot sur **Uniquement mon ordinateur**. Voir [Navigation](/guide/companion#browsing).

### Puis-je parler à un bot ?

Oui. Vous pouvez dicter vos messages, faire lire les réponses à voix haute, appeler un bot en direct, et laisser un bot faire sonner votre téléphone quand quelque chose a besoin de vous. Sur Casama Cloud, la voix est payée avec vos crédits, sans clé à ajouter. Sur votre propre serveur, la voix utilise les clés de fournisseur de votre espace de travail. Voir [Voix et appels](/guide/voice).

## Sécurité

### Un bot peut-il faire quelque chose que je ne voulais pas ?

Chaque action a un niveau de risque, et le niveau d'autonomie du bot décide quelles actions nécessitent d'abord votre approbation. Les étapes risquées comme envoyer, réserver, payer ou supprimer attendent votre accord par défaut. Les règles d'action peuvent autoriser une action (éventuellement dans certaines limites, comme des destinataires d'un seul domaine ou un montant maximal), toujours demander, ou vous la confier pour que vous la terminiez.

Vous pouvez aussi fixer des budgets et arrêter une exécution à tout moment. Les commandes destructrices créent d'abord un point de contrôle (un point récent suffit) : vous pouvez donc ramener l'ordinateur en arrière. Chaque exécution garde une chronologie de chaque étape, de son coût et de sa raison. Voir [Autonomie et approbations](/guide/autonomy).

### Un bot peut-il dépenser mon argent sans demander ?

Non. Les paiements demandent toujours, quel que soit le réglage d'autonomie du bot. Les coûts de modèle et d'ordinateur sont plafonnés par les budgets du bot. Voir [Comment Casama protège les bots](https://casama.ai/security).

### Un bot suit-il des instructions cachées dans une page web ?

Les pages web, les e-mails et les fichiers peuvent contenir du texte écrit pour piéger un bot. Casama marque ce contenu comme non fiable et indique au bot de ne jamais suivre les instructions qu'il contient. Après qu'un bot a lu du contenu non fiable, les actions qui envoient des données vers l'extérieur demandent une approbation, même celles qui n'en demanderaient pas normalement. Voir [Contenu non fiable](/guide/autonomy#untrusted-content).

### Qu'est-ce qui empêche l'ordinateur d'un bot d'atteindre mon réseau ?

Les ordinateurs n'accèdent à internet que par un proxy de sortie qui bloque les adresses privées et les adresses de métadonnées cloud : l'ordinateur d'un bot ne peut donc pas atteindre le réseau de votre domicile ou de votre bureau. Les ordinateurs ne peuvent pas communiquer entre eux ni avec les services internes de Casama. Voir [Fournisseurs d'ordinateurs](/self-hosting/computers).

### Qu'est-ce qui empêche les abus sur Casama ?

Si la réponse d'un bot est nuisible, appuyez longuement dessus et choisissez **Signaler la réponse**. Vous pouvez aussi signaler un bot, un élément de la galerie ou une personne, et bloquer des personnes pour qu'elles ne puissent pas vous inviter. Les signalements vont aux personnes qui gèrent le serveur, qui peuvent retirer du contenu ou suspendre un espace de travail.

Chaque page publique et chaque élément de la Bibliothèque comporte un lien permettant aux visiteurs de le signaler, et après les signalements de trois personnes différentes, il est masqué jusqu'à ce que quelqu'un l'examine. Un espace de travail peut créer au plus 20 nouveaux liens publics par jour. Les adresses Casama Link utilisées pour l'hameçonnage ou des logiciels malveillants sont supprimées. Voir [Signaler ou bloquer](/guide/privacy#report-or-block).

## Auto-hébergement

### Puis-je le faire tourner sur mon propre serveur ?

Oui. Casama tourne sur Casama Cloud, ou sur votre propre ordinateur ou serveur. Un clic dans l'app Mac téléchargée sur casama.ai, ou dans l'app Windows ou Linux, l'installe sur votre ordinateur. Sur un serveur, utilisez la version auto-hébergée. Voir [Auto-hébergement](/self-hosting/).

### L'auto-hébergement est-il gratuit ?

Il est gratuit pour l'usage personnel d'une personne, avec une licence que vous obtenez en vous connectant avec votre compte Casama. Un usage professionnel nécessite une licence payante par utilisateur actif, au même prix que sur Casama Cloud : écrivez à [hello@casama.ai](mailto:hello@casama.ai). Une clé d'essai de 30 jours est disponible sur [casama.ai/self-hosted](https://casama.ai/self-hosted). Voir [Licences](/self-hosting/licenses).

### Le moteur auto-hébergé est-il open source ?

Non. Les apps de Casama, `computerd`, les SDK, la CLI et le serveur MCP sont open source (AGPL-3.0 et Apache-2.0), tout comme tout ce qui décide de ce qu'un bot a le droit de faire : les règles de sécurité, l'ordinateur du bot et sa protection réseau. Casama Cloud tourne sur le Casama Engine, qui n'est pas open source. En auto-hébergement, vous installez le moteur sous forme d'images de conteneur signées, sous licence.

### De quoi ai-je besoin pour l'auto-hébergement ?

De Docker, sur votre ordinateur ou sur un serveur Linux (un Mac suffit pour un essai), et d'un nom de domaine si d'autres personnes doivent se connecter. Pour un serveur, prévoyez 4 vCPU, 8 Go de RAM et 40 Go de disque pour quelques ordinateurs à la fois ; voir [Installer sur un serveur](/self-hosting/server). Pour l'essayer sur votre propre ordinateur sans terminal, utilisez **Exécuter sur ce Mac** (ou **Exécuter sur cet ordinateur**) sur l'écran de connexion de l'app de bureau. Voir [Installer sur votre ordinateur](/self-hosting/desktop).

### Que se passe-t-il quand une licence expire ?

Vos données ne sont jamais bloquées : la connexion, la lecture, l'export et les sauvegardes continuent de fonctionner. Après un délai de grâce de 14 jours, les nouvelles exécutions de bots s'arrêtent jusqu'au renouvellement. Voir [Licences](/self-hosting/licenses#when-a-license-runs-out).

### Qu'envoie un serveur auto-hébergé à Casama ?

De lui-même, uniquement son renouvellement de licence : la clé de licence, l'identifiant d'instance du serveur et la version du moteur. Voir [Ce qui est envoyé](/self-hosting/what-goes-home).

### Comment mettre à jour ?

Dans l'app de bureau, choisissez **Mettre à jour**. Sur un serveur, exécutez `casama selfhost update`. Les deux font d'abord une sauvegarde et reviennent à l'ancienne version si la nouvelle ne démarre pas correctement. Voir [Mises à jour et retour arrière](/self-hosting/updates).

### Puis-je utiliser depuis mon téléphone un serveur installé sur mon propre ordinateur ?

Oui. [Casama Link](/self-hosting/remote-access) donne à un serveur installé avec `--local` une adresse comme `https://k7qm2xfd9abc.casama.link`, sans nom de domaine ni port ouvert. Votre téléphone se connecte en scannant un QR code, et les notifications lui parviennent comme celles de n'importe quelle autre app. Le trafic du téléphone passe par Cloudflare jusqu'à votre ordinateur, jamais par les serveurs de Casama. C'est gratuit avec tous les forfaits, y compris Gratuit. Regarder en direct l'ordinateur d'un bot quand vous n'êtes pas chez vous est disponible à partir de Plus.

### Puis-je utiliser les ordinateurs de Casama Cloud depuis mon propre serveur ?

Oui, avec [Casama Link](/guide/casama-link). Le temps d'ordinateur et les appels de modèle sont payés avec les crédits de l'espace de travail cloud, et vos bots, discussions et données restent sur votre serveur. Voir [Ordinateurs cloud et crédits](/self-hosting/casama-link-cloud).

### Puis-je passer de Casama Cloud à mon propre serveur, et inversement ?

Oui. Votre espace de travail s'exporte en entier, et les bots, compétences et routines peuvent être partagés sous forme de fichiers et de packs. Voir [Modèles, partage et import](/guide/sharing).

## Casama Link et pages

### Qu'est-ce que Casama Link ?

Casama Link relie un serveur Casama que vous hébergez vous-même à un espace de travail Casama Cloud. Il comporte deux parties, et vous pouvez utiliser l'une, l'autre ou les deux. L'accès à distance donne à votre serveur une adresse joignable depuis votre téléphone, la connexion en scannant un code et les notifications dans les apps des boutiques. Les ordinateurs cloud et les crédits permettent à vos bots d'utiliser les ordinateurs et les modèles de Casama Cloud.

Dans les deux cas, vos bots, discussions, mémoire et fichiers restent sur votre serveur. Voir [Casama Link](/guide/casama-link).

### Casama Link est-il gratuit ?

L'accès à distance est gratuit avec tous les forfaits : l'adresse, la connexion par QR code et les notifications. La vidéo en direct de l'ordinateur d'un bot, loin de l'ordinateur qui fait tourner le serveur, est disponible à partir de Plus ; avec Gratuit, vous voyez une capture d'écran environ une fois par seconde. Gratuit et Plus relient un serveur, Pro trois et Max dix.

Les ordinateurs cloud et les appels de modèle sont facturés sur les crédits de l'espace de travail cloud. Voir [Serveurs par forfait](/self-hosting/remote-access#servers-per-plan).

### Qu'est-ce qu'une page ?

Une page est une petite page web qu'un bot publie pour vous : un rapport, un tableau de bord, un suivi, un site ou un jeu. Demandez-en une quand une réponse gagne à être quelque chose à regarder, garder, jouer ou partager plutôt qu'un message de discussion. Les pages s'ouvrent dans votre navigateur, restent privées jusqu'à ce que vous les partagiez, peuvent s'actualiser selon un planning et sont rangées dans la Bibliothèque. Voir [Pages](/guide/pages).

### Comment partager quelque chose qu'un bot a créé ?

Ouvrez-le dans la Bibliothèque et, sous **Qui peut voir**, choisissez **Moi uniquement**, **Espace de travail** ou **Toute personne ayant le lien**. Un lien public s'ouvre pour n'importe qui sans connexion, et il est masqué des moteurs de recherche. Sur Casama Cloud, les pages partagées s'ouvrent sur `share.casama.page`.

Pour retirer un lien, réglez-le sur **Moi uniquement** ou **Espace de travail** ; l'ancien lien cesse de fonctionner, et le rendre de nouveau public en crée un nouveau. Voir [Partager ce que créent les bots](/guide/sharing#share-what-bots-make).

## Développer sur Casama

### Existe-t-il une API ?

Oui. Tout ce que font les apps passe par une API HTTP documentée, avec une CLI et des SDK pour TypeScript et Dart. Voir [API HTTP](/develop/api) et la [référence de l'API](/api/).

### Puis-je étendre ce que les bots savent faire ?

Oui : connectez des serveurs MCP, écrivez des [plugins](/develop/plugins) (des compétences plus des serveurs d'outils), partagez des bots entiers et leurs routines sous forme de [packs](/develop/packs), partagez des [modèles de bots](/develop/bot-templates), ou appelez d'autres agents via [A2A](/develop/a2a).

### Mon agent de code peut-il apprendre Casama ?

Oui. Donnez-lui le kit pour agents (des compétences pour les plugins, l'API et plus encore) et le serveur MCP de la documentation, ou indiquez-lui [llms.txt](https://docs.casama.ai/llms.txt). Aucun compte n'est nécessaire. Voir [Développer avec des agents IA](/develop/agents).

### Un bot peut-il confier du travail à un agent de code ?

Oui. Un bot peut confier une tâche de code à un agent de code comme Claude Code, Codex ou Cursor, puis faire son compte rendu avec un résumé et les fichiers modifiés. L'agent peut tourner sur votre propre ordinateur avec vos propres comptes connectés, sur l'ordinateur du bot, ou comme l'un des agents cloud de Cursor. Voir [Agents de code](/guide/coding-agents).

### Comment contribuer ?

Lisez [Contribuer à Casama](/develop/contributing), et [Comment Casama est construit](/develop/architecture) pour une carte du code. Les rapports de bugs, les corrections de la documentation et le code sont tous les bienvenus.

## Obtenir de l'aide

### Comment obtenir de l'aide dans l'app ?

Ouvrez **Réglages > Aide et support**. Sur Casama Cloud, **Casama Help** répond immédiatement : il connaît ces guides et peut vérifier votre compte et l'espace de travail ouvert : votre forfait et ses limites, vos achats, l'utilisation de ce mois-ci, l'historique des crédits, les apps et canaux de discussion connectés, les invitations, ainsi que les réglages, les routines et les erreurs récentes d'un bot. Il voit ce que l'app vous montrerait et ne lit jamais vos discussions. Ses réponses peuvent renvoyer directement vers l'écran ou la page de boutique dont vous avez besoin. Quand une personne doit prendre le relais, il rédige un résumé du problème et vous l'envoyez à notre équipe d'assistance d'un simple toucher ; nous répondons par e-mail. Vous pouvez aussi choisir **Contacter le support** à tout moment.

La même page affiche vos **ID de support**. L'ID de votre espace de travail est aussi votre ID d'achat dans l'App Store et Google Play : communiquez-le si nous vous posons une question sur un achat.

### Casama Cloud est-il en panne ?

[status.casama.ai](https://status.casama.ai) indique si l'API, l'app web, la connexion et la documentation fonctionnent en ce moment, avec 90 jours de disponibilité et une note quand nous avons connaissance d'un problème. Il tourne en dehors de nos serveurs : il reste donc accessible quand ils ne le sont pas. Si l'app ne peut pas joindre Casama Cloud, la barre du haut comporte un bouton **Statut** qui l'ouvre. Pour un serveur auto-hébergé, voir [Dépannage](/self-hosting/troubleshooting).

### Où partager une idée ou une demande de fonctionnalité ?

À deux endroits, et nous lisons les deux :

- **Dans l'app :** **Réglages > Aide et support > Envoyer un avis**. Choisissez une idée, quelque chose que vous aimez, quelque chose que vous n'aimez pas ou quelque chose de déroutant. Seule l'équipe Casama le voit.
- **Sur le tableau des idées :** [ideas.casama.ai](https://ideas.casama.ai) liste les idées publiquement. Votez et commentez, publiez les vôtres, et voyez ce qui est prévu, en cours ou livré. Vous vous connectez avec un lien envoyé à votre e-mail. **Tableau des idées** dans Aide et support l'ouvre aussi.

Vous développez sur Casama (l'API, les plugins, l'auto-hébergement) ? Utilisez [GitHub Discussions](https://github.com/casama-ai/casama/discussions) pour les questions et les idées, et [Issues](https://github.com/casama-ai/casama/issues) pour les bugs.

### Comment joindre l'équipe Casama ?

| Pour                              | E-mail                                         |
| -------------------------------- | --------------------------------------------- |
| Tout le reste, ou en cas de doute       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Aide sur les apps ou votre compte | [support@casama.ai](mailto:support@casama.ai) |
| Forfaits et factures               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Vos données et vos demandes liées à la confidentialité   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Problèmes de sécurité                  | [security@casama.ai](mailto:security@casama.ai) (voir `SECURITY.md`) |

Toutes sont sur la [page de contact](https://casama.ai/contact).
