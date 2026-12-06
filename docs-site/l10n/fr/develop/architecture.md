---
description: "Comment Casama est construit : une carte du dépôt, le trajet d'un message de discussion de l'app jusqu'à l'ordinateur d'un bot et retour, et où se trouvent les frontières de sécurité."
---

# Comment Casama est construit

Cette page s'adresse à celles et ceux qui veulent lire ou modifier le code de Casama. Elle cartographie le dépôt, suit un message de discussion de l'app jusqu'à un ordinateur et retour, et montre où se trouvent les frontières de sécurité. Pour configurer une machine de développement, voir [Contribuer à Casama](/develop/contributing).

## Les composants

Un serveur Casama est un petit ensemble de services autour d'une seule base de données Postgres :

| Service                   | Ce qu'il fait                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | L'API HTTP sous `/v1`, le flux d'exécution en direct, les webhooks entrants, A2A et le serveur MCP hébergé |
| **Worker**                | Fait tourner les bots : chaque exécution est un workflow durable qui survit à un plantage ou à un redémarrage                      |
| **Supabase**              | Postgres, Auth, Realtime et Vault. Chaque table a une sécurité au niveau des lignes                          |
| **Superviseur**            | Démarre et arrête les ordinateurs, et communique avec eux. C'est le seul service qui a accès au socket Docker             |
| **Ordinateurs**             | Un conteneur par ordinateur, avec `computerd` à l'intérieur                                             |
| **Proxy de sortie**          | Le seul accès à Internet de chaque ordinateur. Il bloque les adresses privées                               |
| **Relais TURN**            | Transporte la vue en direct d'un ordinateur de bureau                                                     |
| **Serveur de pages**          | Sert les pages créées par les bots, depuis leur propre origine                                                   |

L'API et le worker partagent une même base de code TypeScript. `MODE=api` sert le HTTP et `MODE=worker` exécute les workflows. Casama Cloud exécute directement les sources TypeScript avec Node.js. Les images d'auto-hébergement contiennent le même code, empaqueté et minifié.

Le fichier compose de la version auto-hébergée ajoute quelques services facultatifs : `connector` pour l'[accès à distance](/self-hosting/remote-access), `backup`, SearXNG pour la recherche web, un moteur de rendu PDF, Caddy pour le HTTPS, et Prometheus et Grafana pour la supervision.

## Carte du dépôt

| Dossier                  | Contenu                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | L'API (`src/api`, avec les routes de la montre dans `src/api/routes/watch.ts`) et le worker (`src/worker`), la facturation, Casama Link (`src/link`) et le serveur de pages (`src/pages`) |
| `apps/supervisor`       | L'API HTTP du superviseur et son proxy de terminal                                                                       |
| `packages/contracts`    | Toutes les routes et tous les schémas (Zod), y compris ceux de la montre (`src/watch.ts`, `src/routes/watch.ts`). Le document OpenAPI et le client Dart en sont générés |
| `packages/agent`        | Le runtime des agents : la boucle d'exécution, la construction du contexte, la mémoire, les outils, la passerelle de modèles et les intégrations ; les formulations et instantanés de la montre (`src/watch.ts`) |
| `packages/db`           | Le schéma Drizzle tiré des migrations, le client de base de données, `withUserSession`, et des utilitaires de test           |
| `packages/domain`       | De la logique pure sans E/S : rôles, approbations, budgets, limites, et les risques qu'une montre peut autoriser (`src/watch.ts`)     |
| `packages/formats`      | Les formats pour les créateurs et leurs vérifications : compétences, Agent Plugins, packs, cartes de plugin et cartes en direct, documents de la galerie, images des bots (Apache-2.0) |
| `packages/safety`       | Les règles de sécurité : approbations, règles d'action, ce qu'un bot ne doit jamais faire sur les sites web, rôles, heures calmes, masquage des secrets |
| `packages/sandbox`      | L'interface des fournisseurs d'ordinateurs, le fournisseur Docker, le client `computerd` et les stockages d'objets                    |
| `packages/mcp`          | `@casama/mcp`, le serveur MCP qui permet aux outils de code de piloter vos bots                                               |
| `packages/plugin-check` | `casama-plugin-check`, le vérificateur de plugins, aussi disponible en GitHub Action                                              |
| `packages/evals`        | Les évaluations des agents et leurs tâches                                                                                  |
| `packages/observability`| Logs, OpenTelemetry et remontée d'erreurs                                                                         |
| `client`                | L'app Flutter pour iOS, Android, macOS, Windows, Linux et le web                                                |
| `client/ios/CasamaWatch` | L'app Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets`, à côté, contient ses complications, ses widgets Smart Stack et ses commandes ; `Shared` contient ce que les deux utilisent (client API, modèles, stockage des clés, textes) |
| `client/wear`           | L'app Wear OS : son propre projet Gradle, pour que les builds du téléphone ne la compilent jamais. Écrans Compose, tuiles, complications, notifications |
| `client/lib/features/watch` | Le côté téléphone des montres : le pont qui connecte une montre, et Réglages → Montre                           |
| `dart/casama_api`       | Le client REST Dart généré. Ne le modifiez pas à la main                                                              |
| `dart/casama_sdk`       | Le [SDK Dart](/develop/sdk) : connexion, événements d'exécution typés, suivi des exécutions en direct                                         |
| `dart/cli`              | La [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | L'agent à l'intérieur de chaque ordinateur, et sur votre propre machine en mode compagnon de bureau                                 |
| `supabase`              | Les migrations (la source de vérité du schéma) et les tests pgTAP dans `supabase/tests`. Les clés de montre sont dans `20270207100001_watch_keys.sql` |
| `infra`                 | Fichiers compose, images des ordinateurs, proxy de sortie, TURN, connecteur d'accès à distance, sauvegardes, Helm, supervision    |
| `ee`                    | Fonctionnalités entreprise sous une licence distincte : export du journal d'audit et authentification unique SAML                            |
| `skills`                | Les compétences fournies avec chaque serveur                                                                               |
| `gallery`               | Le site de la galerie : thèmes, fonds d'écran, compétences, apps, bots de départ, idées de routines et plugins                       |
| `site`                  | Le site web casama.ai                                                                                              |
| `link-site`             | La page de casama.link : ce qu'est une adresse Casama Link, et comment en signaler une (D-317)                              |
| `docs-site`             | Cette documentation (VitePress)                                                                                             |
| `deploy`                | Modèles de déploiement en un clic pour les plateformes d'hébergement                                                                   |
| `examples`              | Un exemple de plugin et un exemple d'app avec le SDK                                                                               |
| `scripts`               | Scripts de développement, de test et de packaging. Pour les apps de montre : `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Les archives du projet : notes d'architecture et journal des décisions                                                          |

## Un message de discussion, de bout en bout

1. **L'app l'envoie.** L'app appelle `POST /v1/conversations/{id}/messages`. Les lectures et modifications simples vont directement à Supabase sous la sécurité au niveau des lignes ; tout ce qui effectue un travail passe par l'API.
2. **L'API l'enregistre.** Dans la session de base de données de la personne, l'API enregistre le message, crée une exécution en file d'attente et met en file un workflow `agentRun`, avec l'identifiant de l'exécution comme identifiant du workflow. Elle répond aussitôt avec l'identifiant de l'exécution.
3. **Le worker l'exécute.** Un worker prend en charge le workflow. Il vérifie que l'exécution est autorisée (budget, quota, modèle configuré), rappelle les souvenirs et construit le contexte.
4. **Le modèle répond.** Les appels au modèle passent par la passerelle de modèles, qui bascule sur le modèle suivant en cas de limite de débit, d'erreur serveur ou de délai dépassé. Chaque appel au modèle et chaque appel d'outil est une étape durable à part entière : un worker qui plante reprend donc à la dernière étape terminée au lieu de tout recommencer.
5. **Les outils agissent sur un ordinateur.** Quand un outil a besoin d'un ordinateur (`shell.exec`, fichiers, navigateur), le worker demande au superviseur de démarrer ou de réveiller l'ordinateur du bot, puis envoie la commande à `computerd` à l'intérieur. Tout ce que l'ordinateur récupère sur Internet passe par le proxy de sortie. Une exécution peut disposer d'un second lieu de travail : l'ordinateur personnel de la personne pour qui elle agit, si celle-ci y a donné accès à ce bot (l'app de bureau y fait tourner `computerd` et l'API y ouvre un tunnel). `packages/agent/src/places.ts` détermine les lieux d'une exécution, chaque appel d'outil d'ordinateur en désigne un avec `where` ou prend celui par défaut de l'exécution, et l'ordinateur du bot est toujours ce lieu par défaut, sauf si la personne en a choisi un autre.
6. **Les approbations la mettent en pause.** Si un appel d'outil nécessite l'approbation d'une personne, l'exécution émet `approval.requested` et attend, de façon durable, aussi longtemps qu'il le faut.
7. **Les événements reviennent en flux.** Chaque étape ajoute un événement d'exécution numéroté dans une seule transaction. Un trigger de base de données le diffuse sur Supabase Realtime, que l'app écoute, et sur Postgres `NOTIFY`, que l'API transmet au flux d'événements envoyés par le serveur à `/v1/runs/{id}/events` qu'utilisent la CLI et le SDK. Les clients qui manquent des événements les rattrapent grâce au numéro de séquence.
8. **L'exécution se termine.** Le worker enregistre la réponse, extrait les nouveaux souvenirs, enregistre l'utilisation et émet `run.completed`. Une demande d'annulation est prise en compte en moins d'une demi-seconde pendant le streaming, ou à l'étape suivante.

Les routines, webhooks, apps de messagerie, appels A2A et déclencheurs d'appareils lancent tous des exécutions de la même façon : ils créent une exécution et mettent en file le même workflow.

## L'essentiel du modèle de données

Le schéma se trouve dans `supabase/migrations`. Les tables que vous rencontrerez en premier :

- **`organizations`** (espaces de travail), **`memberships`** avec un rôle (owner, admin, member), et **`profiles`**. Presque toutes les autres lignes portent un `org_id`.
- **`bots`**, avec leurs instructions, leur modèle, leur niveau d'autonomie et leur ordinateur par défaut.
- **`conversations`** et **`messages`** : les discussions. Une conversation peut inclure plusieurs bots.
- **`runs`** et **`run_events`** : une exécution par tâche d'un bot, et son journal d'événements sans trou.
- **`computers`** et **`checkpoints`** : l'ordinateur d'un bot et ses états enregistrés.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** et **`model_credentials`**.
- **`creations`** : la Bibliothèque, une ligne par élément créé par un bot (pages, images, fichiers).
- **`usage_ledger`** : chaque appel de modèle et chaque seconde de temps d'ordinateur, avec son coût.
- **`watch_keys`** : une ligne par montre connectée (uniquement l'empreinte de la clé), avec **`watch_key_requests`** pour les codes de connexion et **`watch_prefs`** pour ce que les montres d'une personne peuvent faire.

Les clés de modèles et les secrets nommés sont stockés dans Supabase Vault. Les tables n'en contiennent qu'une référence.

## Frontières de sécurité

- **L'isolation des espaces de travail est assurée par Postgres.** L'API exécute chaque requête dans `withUserSession`, qui fait passer la transaction au rôle `authenticated` avec les claims JWT de l'appelant. Les politiques de sécurité au niveau des lignes, construites sur des fonctions comme `is_member`, `has_role` et `can_access_bot`, décident de ce que cette personne peut voir. Un bug dans une route ne peut pas lire les lignes d'un autre espace de travail.
- **Le worker n'est pas un superutilisateur.** Il se connecte avec son propre rôle de base de données, avec des politiques explicites par table et aucun moyen de contourner la sécurité au niveau des lignes. Les nouvelles tables lui donnent accès avec `public.allow_worker`.
- **Les secrets n'atteignent jamais le modèle.** Les clés sont écrites dans Vault via l'API et ne sont jamais renvoyées. Les outils écrivent `{{secret:NAME}}`, et le worker n'y substitue la valeur que lorsque l'hôte de destination figure sur la liste autorisée de ce secret. Chaque événement, message et résultat d'outil passe par un outil de masquage qui connaît les secrets de l'exécution.
- **Le contenu non fiable est signalé.** Les pages web, fichiers et sorties d'outils sont marqués comme non fiables dans le contexte du modèle, et le HTTP sortant des outils refuse les adresses privées, de loopback et de métadonnées cloud après la résolution DNS.
- **Les ordinateurs sont verrouillés.** Chaque ordinateur tourne en tant qu'utilisateur 1000 avec un système de fichiers racine en lecture seule, toutes les capabilities Linux retirées, `no-new-privileges` et une limite de processus, sur son propre réseau interne. Sa seule sortie est le proxy de sortie, avec des identifiants propres à chaque ordinateur. Seul le superviseur détient le socket Docker.
- **La restriction des inscriptions de Casama Cloud se trouve à un seul endroit.** Le hook « before user created » de Supabase Auth contient une règle qui n'accepte un nouveau compte que pour une adresse présente dans `waitlist_entries` (admise par un lot, un code d'invitation ou à la main), ou avec une invitation en cours à un espace de travail et une place libre. Les codes de campagne sont dans `invite_campaigns`, l'interrupteur est le réglage `signup_gate`, et une boucle du worker envoie les e-mails « Vous y êtes » et relie les inscriptions à leurs entrées. Elle n'existe que là où la facturation est active : un serveur auto-hébergé ne la rencontre donc jamais.
- **Les actions risquées exigent une personne.** Les règles d'approbation de `packages/safety` combinent le niveau d'autonomie du bot, le risque de chaque outil et les autorisations permanentes « toujours autoriser ».
- **L'ordinateur personnel d'une personne est prêté, jamais attribué.** L'ordinateur d'un bot est toujours l'un des ordinateurs cloud de l'espace de travail (un trigger de base de données empêche `bots.default_computer_id` de pointer vers un ordinateur personnel). L'ordinateur d'une personne n'est un lieu que dans les exécutions qui agissent pour cette personne, uniquement pour les bots de sa liste autorisée, et jamais dans les exécutions en arrière-plan (apps de messagerie, suivis, webhooks) ; une routine n'y accède que si son créateur l'a configurée ainsi. Le tunnel revérifie la liste autorisée à chaque appel.
- **Les pages des bots ont leur propre origine.** Les pages publiées par les bots sont servies depuis une adresse séparée avec une politique de sécurité du contenu stricte, pour qu'une page ne puisse pas atteindre la session de l'app.
- **Le contenu peut être chiffré au repos** par espace de travail, avec des clés encapsulées localement ou par AWS KMS.

## Code généré

`packages/contracts` est la source unique de l'API. `pnpm gen` écrit `packages/contracts/openapi.json` (servi comme [référence de l'API](/api/)) et régénère `dart/casama_api` ainsi que les fichiers générés du SDK. `pnpm --filter @casama/db pull` régénère le schéma Drizzle à partir de la base de données. La CI échoue si un fichier généré n'est pas à jour.

## Pourquoi les choses sont ainsi

`docs/DECISIONS.md`, dans le dépôt, consigne chaque décision de conception avec son raisonnement, numérotées à partir de `D-001`. `docs/ARCHITECTURE.md` est la carte détaillée de l'existant, avec les fichiers derrière chaque fonctionnalité. Consultez les deux avant de modifier quelque chose qui semble délibéré.
