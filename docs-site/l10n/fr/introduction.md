---
description: "Ce qu'est Casama : des collègues IA open source (les bots) avec leurs propres ordinateurs Linux isolés, leur mémoire et leurs programmations, qui demandent avant toute action risquée."
---

# Qu'est-ce que Casama

Casama vous donne des collègues IA, appelés bots, qui continuent de travailler après la fermeture de la discussion. Chaque bot a ses propres instructions, sa mémoire, ses compétences et un ordinateur Linux isolé. Il peut faire des recherches, écrire, coder, naviguer et exécuter des tâches selon une programmation, et il demande avant de faire quoi que ce soit de risqué. Utilisez-le sur Casama Cloud, ou faites-le tourner sur votre propre ordinateur ou serveur avec vos propres clés de modèle, et joignez vos bots depuis les apps de toutes les plateformes, le terminal, les apps de messagerie ou vos outils de code IA.

Cette page explique les principales notions. Pour l'essayer, allez au [Démarrage rapide](/quick-start), ou parcourez l'[annuaire complet des fonctionnalités, avec recherche](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Les principales notions

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Espaces de travail

Un **espace de travail** contient vos bots, vos discussions, vos connexions et vos clés de modèle. Vous pouvez faire partie de plusieurs, comme un espace personnel et un autre pour votre équipe. Chaque membre d'un espace de travail a un rôle (propriétaire, admin ou membre) qui détermine ce qu'il peut modifier. Consultez [Espaces de travail et équipes](/guide/workspaces).

### Bots

Un **bot** est un collègue doté de :

- **Instructions** : qui il est et comment il travaille, écrites par vous, à partir d'une persona, ou proposées par le bot lui-même lors d'un court entretien de configuration.
- **Un modèle** : n'importe quel modèle pour lequel vous avez une clé (y compris un modèle local ou un forfait ChatGPT), avec des solutions de repli si l'un n'est pas disponible. Sur Casama Cloud, Casama choisit le modèle.
- **Mémoire** : les faits et préférences qu'il enregistre en travaillant et dont il se souvient dans les discussions suivantes.
- **Compétences** : des instructions réutilisables pour les tâches qu'il fait souvent, chargées quand elles sont pertinentes.
- **Un ordinateur** : sa propre machine isolée pour les fichiers, le code et le web.
- **Limites** : un niveau d'autonomie, des budgets et les outils qu'il peut utiliser.

Consultez [Bots et modèles](/guide/bots).

### Discussions et exécutions

Vous parlez à un bot dans une **discussion**. Chaque bot a une conversation principale avec vous, appelée **Général**, où arrivent les questions rapides, les résumés du matin, les résultats des routines et ses suggestions. Les travaux plus importants ont leurs propres **sujets**, qui publient un résultat d'une ligne dans Général quand ils se terminent. Consultez [Discuter avec un bot](/guide/chat).

Chaque fois qu'un bot travaille sur quelque chose, à partir d'un message, d'une programmation ou d'un webhook, il lance une **exécution**. Une exécution est une suite d'étapes : le modèle réfléchit, appelle des outils, lit les résultats et répond. Chaque étape est consignée dans la chronologie de l'exécution : vous pouvez voir ce que le bot a fait, ce que cela a coûté et pourquoi. Les exécutions survivent aux redémarrages : si le serveur s'arrête en cours d'exécution, l'exécution reprend à sa dernière étape terminée.

### Outils et risque

Les bots agissent au moyen d'**outils** : commandes shell, fichiers, navigateur, mémoire, connexions d'apps, serveurs MCP et plus encore. Chaque outil a un niveau de risque (faible, moyen ou élevé). Le réglage d'**autonomie** du bot décide des actions qu'il fait seul et de celles qui attendent votre **approbation**. Les approbations vous parviennent dans l'app, avec une notification, et dans Telegram et Slack sous forme de boutons dans la discussion. Consultez [Autonomie et approbations](/guide/autonomy).

### Ordinateurs

Chaque bot travaille sur un **ordinateur** : une machine Linux isolée avec un shell, des fichiers et un navigateur, et éventuellement un bureau complet. Les ordinateurs se mettent en veille quand ils sont inactifs et se réveillent avec tout intact. Vous pouvez en regarder un en direct, prendre le contrôle et restaurer un point de restauration créé avant une commande destructrice. Les bots peuvent aussi naviguer directement dans l'app Casama sur votre téléphone, votre Mac ou votre ordinateur Linux sous vos yeux, ou travailler sur votre propre machine via l'app pour ordinateur. Consultez [Ordinateurs](/guide/computers), [Navigateur intégré](/guide/in-app-browser) et [Votre propre ordinateur](/guide/companion).

### Routines et points réguliers

Une **routine** lance une exécution sans vous : selon une programmation, à l'arrivée d'un webhook, avant ou après une réunion, à la réception d'un message, ou quand votre téléphone signale votre arrivée quelque part. Une routine peut s'arrêter à une date donnée ou après un certain nombre d'exécutions.

Les **points réguliers** permettent à un bot de prendre contact le premier. Il envoie un résumé du matin, parcourt vos e-mails et votre agenda connectés pendant la journée, et propose ce qu'il pourrait faire sous forme de suggestions avec les boutons **Faire** et **Pas maintenant**. Votre premier bot les a activés, et les notifications non urgentes attendent la fin des heures calmes (de 22:00 à 07:00 par défaut). Consultez [Routines et déclencheurs](/guide/routines) et [Notifications et attention](/guide/attention).

### La Bibliothèque et les projets

Tout ce qu'un bot vous remet, comme des sites et des jeux, des rapports, des documents, des images, des vidéos et des sons, est conservé dans la **Bibliothèque**, avec des versions, une recherche et des liens de partage. Un **projet** regroupe un travail : sa discussion, son plan, ses tâches à faire et ce qui a été créé pour lui. Un site de la Bibliothèque peut être mis en ligne à sa propre adresse, sur le domaine de sites de Casama ou sur le vôtre. Consultez [La Bibliothèque](/guide/library), [Projets et tickets](/guide/projects) et [Sites et domaines](/guide/sites-and-domains).

### Loin de l'app

Pas besoin d'avoir la fenêtre de Casama sous les yeux pour savoir ce que fait un bot. Une notification vous prévient quand une réponse est prête. Un bot au travail s'affiche dans l'encoche et la barre des menus de votre Mac, et sur l'écran verrouillé de votre téléphone sous forme d'Activité en direct ou de notification en direct Android, où vous pouvez l'arrêter ou répondre à une demande. Casama pour Chrome amène vos bots sur la page où vous êtes. Consultez [Notifications et attention](/guide/attention), [Les bots dans l'encoche et la barre des menus](/guide/notch), [Les bots sur l'écran verrouillé](/guide/lock-screen) et [Casama pour Chrome](/guide/chrome).

### Connexions

Les **connexions** permettent à un bot d'utiliser vos autres outils : des apps intégrées comme GitHub, Notion, Slack et Google, des apps de notes de réunion, n'importe quel serveur MCP, des plugins, des apps de messagerie, des gestionnaires de mots de passe et vos appareils. Les secrets sont stockés dans un coffre et ne sont jamais montrés au modèle. Consultez [Apps et connexions](/guide/connections).

## Les façons de faire tourner Casama

| Option | Ce que c'est |
| --- | --- |
| **Auto-hébergé** | Toute la pile sur votre propre ordinateur ou serveur. Gratuit pour l'usage personnel d'une personne ; licence payante pour un usage professionnel. Le moteur est fermé et s'installe sous forme d'images de conteneur signées. Consultez [Auto-hébergement](/self-hosting/). |
| **Casama Cloud** | Le service hébergé sur [casama.ai](https://casama.ai). Un forfait Gratuit, puis Plus (15 $ par mois), Pro (49 $) et Max (99 $), payés avec les crédits. Facultatif. Consultez [Utilisation, budgets et forfaits](/guide/usage). |
| **Casama Link** | Relie un serveur auto-hébergé à un compte Casama Cloud. Gratuit : une adresse comme `https://k7qm2xfd9abc.casama.link` que votre téléphone peut joindre sans domaine ni ports ouverts, une connexion en scannant un QR code, et les notifications dans les apps des boutiques. Payant : les ordinateurs et les crédits de modèle de Casama Cloud pour votre serveur. Consultez [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) et [Casama Link](/guide/casama-link). |

## Où l'utiliser

- Des **apps** pour iOS, iPadOS, Android, macOS, Windows, Linux et le web.
- La **CLI `casama`** pour le terminal et les scripts. Consultez [CLI](/develop/cli).
- **Apps de messagerie** : Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, e-mail et SMS. Attribuez un ticket Linear ou Jira à un bot et il s'en occupe. Consultez [Apps de messagerie](/guide/chat-apps).
- **Voix** : appels en direct dans l'app, et appels téléphoniques. Consultez [Voix et appels](/guide/voice).
- **Apps d'IA et outils de code** via MCP. Consultez [Connecter des apps d'IA](/guide/mcp).
- L'**API HTTP** et le **SDK Dart** pour vos propres logiciels. Consultez [API HTTP](/develop/api).

## Comment tout s'articule

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- L'**API** traite les requêtes, vérifie votre identité et met le travail en file d'attente.
- Le **worker** fait tourner les bots : il appelle les modèles, exécute les outils et consigne chaque étape. Les exécutions sont durables : après un plantage, elles reprennent à la dernière étape terminée.
- **Postgres** stocke tout, avec une sécurité au niveau des lignes sur chaque table : un espace de travail ne peut jamais lire les données d'un autre. Les mises à jour en direct parviennent aux apps via Realtime.
- Le **superviseur de sandbox** démarre et arrête les ordinateurs. C'est la seule partie qui a accès à Docker (ou à un autre fournisseur d'ordinateurs). Les ordinateurs n'accèdent à internet que via un proxy de sortie qui bloque les adresses privées et les adresses de métadonnées cloud.

Pour une vue complète, consultez [Comment Casama est construit](/develop/architecture).

## Open source

Casama est open source. Les apps de Casama, `computerd`, les SDK, la CLI et le serveur MCP sont open source (AGPL-3.0 et Apache-2.0), tout comme tout ce qui décide de ce qu'un bot peut faire : les règles de sécurité, l'ordinateur du bot et sa protection réseau. Casama Cloud tourne sur Casama Engine, qui n'est pas open source. Le code est sur [GitHub](https://github.com/casama-ai/casama), et les contributions sont les bienvenues.

## Voir aussi

- [Démarrage rapide](/quick-start)
- [Auto-hébergement](/self-hosting/)
- [Contribuer à Casama](/develop/contributing)
- [FAQ](/faq)
