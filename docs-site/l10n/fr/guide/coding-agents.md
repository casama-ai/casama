# Agents de code

Un bot peut confier une tâche de code à un agent de code dédié (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, ou [un agent que vous ajoutez vous-même](#add-your-own-agent)) puis faire son compte rendu avec un résumé, les fichiers modifiés et, pour les agents cloud, un lien vers la pull request. Utilisez cela quand une tâche relève d'un vrai travail de développement, comme corriger un bug dans tout un dépôt, et que vous préférez qu'un agent de code s'en charge plutôt que les outils généraux du bot.

## Où tourne l'agent

Vous choisissez l'endroit en le demandant au bot (« utilise Claude Code sur mon ordinateur pour… »). Il y a trois endroits. Cela ne dépend pas de **Travaille sur**, sauf qu'avec **Uniquement l'ordinateur du bot** sélectionné, les agents de code sur votre ordinateur ne sont pas utilisés (voir [Où travaille un bot](/guide/companion#where-a-bot-works)) :

| Où | Ce qu'il utilise | Clés et connexions | Agents |
| --- | --- | --- | --- |
| Votre ordinateur | Votre propre machine via l'[app de bureau](/guide/companion) | Vos propres connexions ; aucune clé n'est transmise | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, les vôtres |
| L'ordinateur du bot | L'[ordinateur](/guide/computers) isolé du bot | Une clé API issue d'un secret nommé | Claude Code, Codex et Cursor |
| Cloud | Les agents cloud de Cursor, travaillant sur un dépôt GitHub | Secret `CURSOR_API_KEY` | Cursor |

## Utiliser un agent de code sur votre ordinateur

L'agent travaille dans vos dossiers partagés avec vos propres connexions, et l'affichage à l'écran le montre au travail.

1. Installez l'outil en ligne de commande de l'agent sur votre ordinateur et connectez-vous-y : `claude`, `codex`, `cursor-agent`, `pi`, `t3` pour T3 Code ou `kimi`.
2. Dans l'app de bureau, ouvrez **Réglages → Avancé → Utiliser cet ordinateur pour les bots**, autorisez le bot sous **Bots autorisés** et partagez le dossier du projet sous **Dossiers partagés**.
3. Sous **Agents de code**, vérifiez que votre agent figure dans la liste. Si vous voyez « Les agents de code s'exécutent comme des commandes : ils nécessitent l'activation d'Exécuter des commandes. », touchez **Activer**.
4. Si l'agent affiche **Autoriser** à côté de son nom, touchez-le une fois. Voir [Les nouveaux agents nécessitent une autorisation](#new-agents-need-one-allow).
5. Demandez au bot, par exemple : « Utilise Claude Code sur mon ordinateur pour corriger les tests qui échouent dans `~/code/app`. »

L'app cherche les agents dans votre `PATH` et dans les dossiers d'installation habituels, comme `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` et `~/.npm-global/bin`.

### T3 Code

T3 Code exécute la tâche dans un nouveau fil de l'app T3 Code : vous pouvez donc la suivre et intervenir à cet endroit. Gardez T3 Code ouvert pendant que le bot travaille. La tâche utilise le modèle et les autorisations par défaut du projet dans T3 Code. Nommez le dossier dans votre demande : s'il ne fait pas encore partie d'un projet T3 Code, il est ajouté comme projet. Si T3 Code s'arrête pour poser une question, le bot vous prévient, et vous répondez dans ce fil.

### Kimi Code

Kimi Code s'exécute avec `kimi -p <task> --output-format stream-json` et votre propre connexion Kimi, sur votre ordinateur uniquement. Il modifie des fichiers et exécute des commandes sans demander, comme Cursor et Pi : ce sont donc vos dossiers partagés et **Exécuter des commandes** qui le limitent. Il nécessite une autorisation sur chaque ordinateur.

### Les nouveaux agents nécessitent une autorisation

La liste des agents de code de Casama vient de sa galerie signée ([format](/develop/gallery-format#coding-agents)) : de nouveaux agents peuvent donc apparaître sans mise à jour de l'app. Claude Code, Codex, Cursor, Pi et T3 Code s'exécutent dès qu'**Exécuter des commandes** est activé. Tout autre agent, comme Kimi Code, nécessite aussi un **Autoriser** sur chaque ordinateur avant qu'un bot puisse l'y utiliser : ouvrez **Agents de code** et touchez **Autoriser** à côté de son nom. D'ici là, un bot qui le demande est invité à vous faire toucher Autoriser.

## Ajouter votre propre agent

Si vous utilisez un agent de code que Casama ne liste pas, ajoutez-le sous **Agents de code → Ajouter le vôtre** :

| Champ | Ce qu'il faut indiquer |
| --- | --- |
| Nom | Le nom que vous et le bot lui donnez, par exemple « Aider ». |
| Nom de la commande | Le programme, comme `aider`. Juste le nom, jamais un chemin. |
| Commande | La commande complète, avec `{task}` à l'endroit de la tâche, par exemple `aider --message {task} --yes`. Casama met la tâche entre guillemets. Chaque commande qu'elle contient commence par le nom de la commande. Vous pouvez aussi utiliser `{folder}`, et `{result_file}` quand l'agent écrit sa réponse dans un fichier. |
| Lecture de la réponse | La fin de sa sortie ; une ligne JSON avec un champ `result` ; un flux de lignes JSON ; un champ JSON que vous nommez ; ou une écriture dans un fichier. |
| Durée maximale | De 1 à 120 minutes. 30 par défaut. |

Touchez **Tester** avant d'enregistrer. Cela demande à l'agent de répondre uniquement par le mot pong sur cet ordinateur et affiche ce qu'il a renvoyé, pour vérifier que la commande et le réglage de lecture de la réponse fonctionnent.

Vos propres agents sont affichés avec l'étiquette **Le vôtre**. Ils :

- ne s'exécutent que sur l'ordinateur où vous les avez ajoutés, et seulement pour vous ;
- ne peuvent être ni vus ni modifiés par qui que ce soit d'autre dans l'espace de travail, administrateurs compris ;
- n'ont pas besoin d'être autorisés (vous les avez ajoutés), mais nécessitent quand même que **Exécuter des commandes** soit activé.

## Utiliser un agent de code sur l'ordinateur du bot

La première fois, le bot installe l'outil en ligne de commande de l'agent sur son ordinateur. Il ne transmet la clé API qu'à cette seule commande, et la clé est masquée dans les sorties comme tout secret.

1. Ouvrez **Réglages → Avancé → Secrets** et ajoutez un secret que le bot peut utiliser, nommé d'après l'agent :

   | Agent | Nom du secret |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Demandez au bot, par exemple : « Clone `https://github.com/example/app` et demande à Codex d'ajouter une validation des saisies au formulaire d'inscription. »

Si le secret manque, le bot apprend lequel ajouter.

## Utiliser un agent cloud Cursor

Les agents cloud de Cursor travaillent sur un dépôt GitHub dans le cloud de Cursor et peuvent ouvrir une pull request quand ils ont terminé.

1. Ajoutez un secret nommé `CURSOR_API_KEY` dans **Réglages → Avancé → Secrets**.
2. Demandez au bot avec l'URL du dépôt, par exemple : « Demande à un agent cloud Cursor de corriger le ticket 42 dans `https://github.com/example/app` et d'ouvrir une pull request. »

## Ce que vous récupérez

La sortie de l'agent s'affiche au fur et à mesure dans la chronologie de l'exécution pendant qu'il travaille. Quand il a terminé, le bot reçoit :

- le résumé de l'agent (son résultat final quand il en fournit un, sinon la fin de sa sortie),
- les fichiers modifiés depuis son démarrage, d'après `git diff --stat`, y compris ce qu'il a commité,
- les nouveaux fichiers qu'il a créés sans les commiter,
- la branche sur laquelle il a travaillé, si une branche a été nommée,
- pour les agents cloud, le lien vers la pull request.

Annuler l'exécution arrête l'agent, y compris un agent cloud. Sur un ordinateur, le processus de l'agent est tué : il ne continue donc pas à travailler après l'arrêt de l'exécution.

## Les options que le bot peut définir

| Option | Signification |
| --- | --- |
| Dossier | Le dossier du projet. Sur votre ordinateur, il doit se trouver dans un dossier partagé. |
| Branche | Une branche sur laquelle travailler. Une branche existante est extraite telle quelle ; une branche absente est créée. Pour Codex sur votre ordinateur, ses modifications sont commitées pour lui sur cette branche. |
| Dépôt | Cloud uniquement : l'URL du dépôt GitHub. Obligatoire pour les agents cloud. |
| Ouvrir une pull request | Cloud uniquement : ouvrir une pull request une fois terminé. |
| Délai d'expiration | De 1 à 120 minutes. 30 minutes par défaut sur un ordinateur et 60 minutes dans le cloud. |

## Approbations et sécurité

Confier une tâche de code est une action à risque moyen, et à haut risque quand elle peut ouvrir une pull request : elle suit donc les réglages d'[autonomie](/guide/autonomy) et d'approbation de votre bot.

Ce que chaque agent peut faire seul dépend de l'endroit où il tourne :

- Sur votre ordinateur, Claude Code s'exécute avec `--permission-mode acceptEdits` et son propre bac à sable activé : il peut donc modifier des fichiers et exécuter des commandes (tests, git) sans demander, tandis que le bac à sable garde ses écritures dans le dossier du projet. Codex s'exécute avec `--sandbox workspace-write`, qui fait la même chose sauf qu'il garde `.git` en lecture seule : Codex ne peut donc pas commiter. Quand une branche est nommée, Casama commite les modifications de Codex sur celle-ci quand Codex a terminé, uniquement les fichiers que Codex a modifiés ; les fichiers que vous aviez déjà modifiés avant son démarrage restent tels quels. Cursor s'exécute avec `--force`, et Pi tel quel : aucun des deux ne cantonne les commandes au projet, ils peuvent donc exécuter n'importe quelle commande avec les droits de votre utilisateur. Vos dossiers partagés et l'autorisation **Exécuter des commandes** de l'app de bureau s'appliquent toujours, et les actions à haut risque sur votre ordinateur demandent toujours.
- Sur l'ordinateur du bot, Claude Code s'exécute avec `--dangerously-skip-permissions` et Codex avec `--dangerously-bypass-approvals-and-sandbox`, puisque l'ordinateur est un bac à sable.

## Limites

- Les commandes de configuration et d'assistance git autour d'un agent de code (comme installer sa CLI ou vérifier `git diff`) expirent au bout de 2 minutes. L'exécution de l'agent de code elle-même utilise le délai de 1 à 120 minutes ci-dessus (30 minutes par défaut sur un ordinateur, 60 dans le cloud).
- Pi, T3 Code, Kimi Code et vos propres agents ne tournent que sur votre ordinateur, avec vos propres comptes connectés. Ils ne peuvent pas encore être configurés sur l'ordinateur du bot.
- Gemini CLI, OpenCode et Cline ne sont pas encore listés : ils n'ont pas réussi une exécution réelle.
- Les agents cloud sont uniquement ceux de Cursor. D'autres agents pourront être ajoutés quand ils publieront une API pour lancer une tâche.
- Codex sur l'ordinateur du bot nécessite une `OPENAI_API_KEY` ; la connexion avec un abonnement ChatGPT n'y est pas encore prise en charge.
- Seuls les agents cloud ouvrent des pull requests. Sur un ordinateur, l'agent travaille sur une branche, et c'est vous ou le bot qui la poussez.
- La prise en charge des agents cloud de Cursor a été développée à partir de la documentation publique de Cursor et testée avec un service de simulation, pas encore avec Cursor lui-même.

## Voir aussi

- [Votre propre ordinateur](/guide/companion)
- [Ordinateurs](/guide/computers)
- [Autonomie et approbations](/guide/autonomy)
- [Projets et tableau de tickets](/guide/projects)
- [Limites](/guide/limits)
