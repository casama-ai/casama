# Démarrage rapide

Connectez-vous et confiez une tâche à votre premier bot. Environ 15 minutes.

Casama tourne sur Casama Cloud, ou sur votre propre ordinateur ou serveur. La plupart des gens commencent avec Casama Cloud.

Obtenez [Casama Cloud](https://casama.ai/download) dans l'app ou sur [app.casama.ai](https://app.casama.ai), et passez à l'[étape 5](#_5-meet-your-first-bot). Vous pouvez aussi commencer sans rien installer en écrivant à [@casama_ai_bot](https://t.me/casama_ai_bot) sur Telegram, en envoyant un e-mail à **get@casama.app**, ou en écrivant à Casama sur [Messenger](https://m.me/1539129842611601). Consultez [Apps de messagerie](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Ou faites tourner votre propre serveur

Gratuit pour l'usage personnel d'une personne ; un usage professionnel nécessite une [licence](/self-hosting/licenses). Choisissez une option :

- **Sur votre ordinateur :** dans l'app Mac téléchargée sur casama.ai, ou dans l'app Windows ou Linux, choisissez **Exécuter sur ce Mac** (**Exécuter sur cet ordinateur**) sur l'écran de connexion. Consultez [Installer sur votre ordinateur](/self-hosting/desktop). La configuration couvre les étapes 2 à 4.
- **Sur un serveur :** lancez `casama selfhost install --domain casama.example.com` (ou `--local`). Consultez [Installer sur un serveur](/self-hosting/server).

## 2. Installer un client

- **Apps** : iOS, iPadOS, Android, macOS, Windows, Linux et le web. Sur un Mac, téléchargez l'app depuis [casama.ai/download](https://casama.ai/download) plutôt que depuis le Mac App Store si vous voulez que les bots utilisent votre Mac ou y faire tourner un serveur ; consultez [quelle app Mac choisir](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI** : `brew install stackwares/tap/casama`, ou téléchargez un binaire depuis la [page des versions](https://github.com/casama-ai/casama-releases/releases). Consultez [CLI](/develop/cli).

## 3. Se connecter à votre serveur

**Dans l'app :**

1. Touchez **C'est parti**.
2. Touchez **Plus d'options**, puis le bouton qui affiche le serveur actuel (**Serveur :** suivi d'une adresse). Saisissez l'adresse de votre serveur (par exemple `https://casama.example.com`, ou l'adresse affichée par `--local`) et touchez **Connecter**.
3. Touchez **Continuer par e-mail** → **Utiliser plutôt un mot de passe** → **Première visite ? Créer un compte**, et saisissez une adresse e-mail et un mot de passe.

Le premier compte créé sur un serveur en devient le propriétaire.

::: info Liens par e-mail, Google et Apple
La connexion par lien envoyé par e-mail nécessite que le serveur puisse envoyer des e-mails, et la connexion avec Google et Apple doit être configurée sur le serveur. Un nouveau serveur n'a ni l'un ni l'autre : commencez donc avec un mot de passe. Consultez [Configuration](/self-hosting/configuration).
:::

**Avec la CLI :**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Ajouter un modèle

Les bots ont besoin d'un modèle. Sur Casama Cloud, ils en ont déjà un. Sur votre propre serveur, ouvrez **Réglages** → **Clés de modèle** et choisissez l'une de ces options :

- **Continuer avec ChatGPT** pour utiliser un forfait ChatGPT que vous payez déjà. Cela nécessite l'app pour ordinateur, ou `casama credential chatgpt` dans la CLI.
- **Ajouter une clé** pour OpenRouter, OpenAI, Anthropic, Google ou xAI.
- **Ajouter une clé** → **Serveur compatible OpenAI** pour un modèle local servi par Ollama, LM Studio ou vLLM. Utilisez une adresse que le serveur peut joindre : sur un serveur auto-hébergé, c'est l'adresse réseau de la machine du modèle plutôt que `localhost`, autorisée avec `OUTBOUND_ALLOW_CIDRS` (consultez [Configuration](/self-hosting/configuration)). Les appels à un modèle local ne coûtent rien.

Avec la CLI :

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Rencontrez votre premier bot

À votre première connexion, l'app vous demande **Comment les bots doivent-ils vous appeler ?**, puis crée un espace de travail à votre nom et un bot personnel appelé Casama, et ouvre sa discussion. C'est la conversation **Général** du bot, où arrivent les questions rapides, les résumés et ses suggestions. La discussion commence vide, avec des vignettes pour **Connectez vos apps** et quelques demandes de départ à toucher. Vous préférez tout configurer vous-même ? Choisissez **Configurer manuellement** pendant la création de l'espace de travail.

Votre premier bot a les points réguliers activés : chaque matin, il envoie un résumé, et pendant la journée, il cherche des choses pour lesquelles il pourrait vous aider et vous les propose sous forme de suggestions à accepter ou à ignorer. Consultez [Routines et déclencheurs](/guide/routines#check-ins).

Avec la CLI :

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Confiez-lui un vrai travail

Essayez une tâche qui nécessite son ordinateur :

> Trouve les cinq frameworks web Rust qui ont le plus d'étoiles sur GitHub, compare leurs dernières versions et enregistre un tableau dans `frameworks.md`.

Ouvrez l'ordinateur du bot pour le regarder travailler. Quand il veut faire quelque chose de risqué, une approbation apparaît dans la discussion et sous forme de notification. Ce qu'il crée, comme le tableau ci-dessus, des rapports, des images et des sites, est conservé dans la [Bibliothèque](/guide/library).

::: tip Ça fonctionne ?
Casama est open source. S'il vous est utile, une [étoile sur GitHub](https://github.com/casama-ai/casama) aide d'autres personnes à le découvrir.
:::

## Étapes suivantes

- Connectez vos outils : [Apps et connexions](/guide/connections)
- Programmez-le : [Routines et déclencheurs](/guide/routines)
- Décidez de ce qu'il peut faire seul : [Autonomie et approbations](/guide/autonomy)
- Invitez votre équipe : [Espaces de travail et équipes](/guide/workspaces)
- Joignez-le depuis Slack, Teams, Telegram et plus encore : [Apps de messagerie](/guide/chat-apps)
- Utilisez-le depuis votre outil de code : [Connecter des apps d'IA](/guide/mcp)
