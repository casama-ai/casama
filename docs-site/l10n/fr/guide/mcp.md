# Connecter des apps d'IA à Casama (MCP)

Casama est un serveur MCP : des apps d'IA comme Claude, ChatGPT, Gemini CLI, Cursor et d'autres clients MCP peuvent lister vos bots, leur confier des tâches et lire les résultats. Utilisez-le quand vous travaillez dans une autre app d'IA et voulez qu'un bot Casama, avec son propre ordinateur, sa mémoire et ses outils, fasse une partie du travail.

Il existe deux façons de se connecter :

| | Hébergé, par URL | En local, via stdio |
| --- | --- | --- |
| Adresse | `https://<your Casama API>/mcp` (Streamable HTTP) | La commande `casama-mcp` de `@casama/mcp` |
| Idéal pour | Les apps qui n'acceptent qu'une URL : apps d'IA web et mobiles, connecteurs personnalisés | Les outils de code pour ordinateur |
| Connexion | OAuth, ou une clé API d'espace de travail | Votre session `casama login`, ou `CASAMA_TOKEN` |
| Portée | Un espace de travail | Tous les espaces de travail dont vous êtes membre |

Les deux donnent les mêmes outils, et les approbations, règles d'action et budgets de vos bots s'appliquent dans les deux cas.

Vous développez sur Casama ? Les [outils de documentation](#docs-tools-for-building-on-casama) permettent à un agent de code de chercher dans cette documentation et la référence de l'API, sans connexion.

Cette page concerne les apps d'IA qui utilisent Casama. Pour permettre à vos bots d'utiliser d'autres serveurs MCP comme outils, consultez [Connexions](/guide/connections).

<ReelEmbed id="i1" />

## Trouver votre adresse

1. Ouvrez **Réglages → Réglages de l'espace de travail** puis **Avancé**.
2. Sous **Connecter des apps d'IA**, copiez l'adresse.

C'est l'adresse de votre API suivie de `/mcp`, par exemple `https://api.example.com/mcp`. En auto-hébergement, vous pouvez définir l'adresse annoncée avec `PUBLIC_API_URL` ; sinon, Casama utilise l'adresse par laquelle la requête est arrivée.

## Ajouter Casama à votre app d'IA

Sur Casama Cloud, l'adresse est `https://api.casama.ai/mcp`. Sur votre propre serveur, utilisez [votre adresse](#find-your-address). Chaque app ci-dessous se connecte avec OAuth : vous choisissez l'espace de travail et touchez **Autoriser** dans Casama, comme dans [Hébergé avec OAuth](#hosted-with-oauth-recommended).

| App | Où l'ajouter |
| --- | --- |
| Claude (claude.ai et l'app pour ordinateur) | **Settings → Connectors → Add custom connector**. Donnez-lui un nom (Casama) et l'adresse, puis **Connect**. |
| ChatGPT | Activez le mode développeur sous **Settings → Apps → Advanced settings**, puis créez une app avec l'adresse et la connexion OAuth. |
| Gemini (l'app Gemini) | Activez **Developer Mode** dans les réglages de l'app Gemini, puis ajoutez un serveur MCP distant avec l'adresse. Consultez [Utiliser Casama dans Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, ou `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Puis `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, puis `/mcp` pour vous connecter. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Ajoutez l'adresse sous `mcpServers` dans `~/.cursor/mcp.json` comme `"url"`. |

Les noms des menus changent au fil des mises à jour de ces apps ; cherchez « connecteurs », « apps » ou « serveurs MCP ». Les apps qui ne peuvent pas se connecter avec OAuth peuvent utiliser une [clé API](#hosted-with-an-api-key).

Essayez avec une demande comme :

- « Liste mes bots Casama. »
- « Demande à mon bot de recherche de comparer trois CRM pour une boulangerie de cinq personnes et de me donner un tableau. »
- « Est-ce que l'un de mes bots Casama a des étapes en attente de mon approbation ? »

## Hébergé avec OAuth (recommandé)

1. Dans votre app d'IA, ajoutez un connecteur personnalisé ou un serveur MCP distant et donnez-lui l'adresse :

   ```text
   https://api.example.com/mcp
   ```

2. L'app trouve d'elle-même la connexion de Casama, s'enregistre et ouvre Casama dans votre navigateur.
3. Sur l'écran indiquant que l'app veut utiliser Casama, choisissez l'**Espace de travail** et touchez **Autoriser** (ou **Refuser**).
4. Quand vous voyez **C'est fait. Vous pouvez revenir à l'app d'IA.**, retournez dans l'app.

L'app agit en votre nom, dans cet espace de travail uniquement. Son jeton d'accès dure une heure. L'app le renouvelle avec un jeton d'actualisation qui dure 60 jours et est remplacé à chaque utilisation. Les connexions sont consignées dans le journal d'audit de l'espace de travail.

## Hébergé avec une clé API

Utilisez une clé pour les apps qui ne prennent pas en charge OAuth, ou pour des scripts. Les propriétaires et les admins créent les clés.

1. Ouvrez **Réglages → Réglages de l'espace de travail → Avancé → Connecter des apps d'IA**.
2. Touchez **Nouvelle clé API**, saisissez un **Nom** et touchez **Créer**.
3. Copiez la clé (elle commence par `ksk_`). Elle ne sera plus affichée.

La clé agit au nom de la personne qui l'a créée, dans cet espace de travail uniquement. Révoquez-la à tout moment au même endroit. Une clé ou une connexion OAuth cesse aussi de fonctionner si cette personne quitte l'espace de travail.

Cursor (`~/.cursor/mcp.json`) :

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code :

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Tout client qui prend en charge Streamable HTTP avec des en-têtes personnalisés fonctionne de la même façon.

## En local via stdio

Le serveur local tourne sur votre machine et utilise la même connexion que la CLI Casama. `@casama/mcp` est aussi référencé dans le registre MCP officiel sous `ai.casama/casama`, pour que les outils qui parcourent le registre puissent l'ajouter depuis celui-ci.

1. Connectez-vous avec la CLI :

   ```sh
   casama login
   ```

2. Ajoutez le serveur à votre outil. Claude Code :

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Tout outil qui accepte une configuration JSON :

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Variable d'environnement | Rôle |
| --- | --- |
| `CASAMA_API_URL` | Votre API Casama. Par défaut : l'adresse de `casama config`, sinon `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Un jeton d'accès à utiliser à la place de la session enregistrée de la CLI |
| `CASAMA_CONFIG_DIR` | Où trouver la session enregistrée et la configuration de la CLI |
| `CASAMA_DOCS_URL` | Où les outils de documentation lisent la documentation. Par défaut : `https://docs.casama.ai` |

Avec la session de la CLI, le serveur renouvelle votre connexion si nécessaire. Consultez [CLI](/develop/cli).

## Outils

**Lecture** signifie que l'outil se contente de lire. **Modification** signifie qu'il peut modifier quelque chose dans Casama, et **Action** qu'il peut entraîner des actions en dehors de Casama. Chaque outil indique à l'app d'IA de quel type il est, pour que les apps puissent vous demander avant d'en appeler un qui modifie ou agit.

| Outil | Type | Rôle |
| --- | --- | --- |
| `list_workspaces` | Lecture | Les espaces de travail dont vous êtes membre, avec votre rôle |
| `list_bots` | Lecture | Les bots d'un espace de travail, avec leur statut. Accepte en option le slug, le nom ou l'id d'un espace de travail. |
| `ask_bot` | Action | Envoie un message à un bot (par nom ou id) et attend que l'exécution se termine, échoue ou demande une approbation. Renvoie la réponse, les outils utilisés, le coût, et les ids de la conversation et de l'exécution. Passez `conversation_id` pour continuer un fil, et `wait_seconds` (5 à 120) pour attendre moins longtemps : un bot qui travaille encore répond alors « still working » avec l'id de l'exécution, et vous recevez une notification quand c'est fait. Le bot peut utiliser son ordinateur et les apps connectées ; les étapes risquées attendent une approbation. |
| `get_run` | Lecture | Le statut et le coût d'une exécution, et ses événements récents : appels d'outils, sorties et erreurs |
| `react_to_message` | Modification | Réagit à un message avec un emoji, ou retire votre réaction (`remove`). Sans `message_id`, il réagit à la dernière réponse du bot dans la conversation. Un 👍 ou un 👎 indique au bot si la réponse a fonctionné. |
| `what_needs_me` | Lecture | Ce qui vous attend : approbations, prises de contrôle et suggestions, chacune avec un lien qui l'ouvre dans Casama |
| `list_approvals` | Lecture | Les actions en attente d'approbation dans un espace de travail |
| `decide_approval` | Action | Approuve ou refuse une action en attente. Le bot continue, ou saute l'étape, aussitôt. Gemini ne décide jamais : il reçoit le lien de l'approbation à la place ([pourquoi](#use-casama-in-gemini)). |
| `list_routines` | Lecture | Les routines de vos bots, avec leur programmation et leur prochaine exécution. Accepte un bot en option. |
| `run_routine` | Action | Lance une routine maintenant, par nom ou id. Passez `request_id` pour qu'une nouvelle tentative dans la minute ne la lance pas deux fois. Le résultat arrive dans Casama, comme celui d'une exécution programmée. |
| `list_sites` | Lecture | Les pages publiées sur le web à leur propre adresse, avec leurs hôtes et leurs états |
| `list_domains`, `get_domain` | Lecture | Les domaines connectés et achetés : le site que chacun affiche, son état, les enregistrements DNS à ajouter et ce que le DNS indique actuellement |
| `check_domain` | Modification | Vérifie maintenant le DNS et le certificat d'un domaine (admins) |
| `connect_domain` | Modification | Connecte un domaine que possède l'espace de travail, éventuellement à un site publié ; renvoie les enregistrements à ajouter (admins) |
| `search_domains` | Lecture | Des noms avec leur disponibilité et leur prix. Seule une personne peut en acheter un, dans l'app. |
| `list_packs` | Lecture | Les packs installés dans l'espace de travail |
| `preview_pack` | Lecture | Ce qu'ajouterait un pack de GitHub ou de l'annuaire des plugins, et le commit à installer |
| `install_pack` | Modification | Installe un pack au commit prévisualisé. Les secrets s'ajoutent dans l'app, jamais via MCP. |

Les deux serveurs ont aussi les [outils de documentation](#docs-tools-for-building-on-casama), et le serveur local a `check_plugin` et `gallery_search`.

`ask_bot` attend jusqu'à 10 minutes sauf si vous passez `wait_seconds`. Si le bot a besoin d'une approbation, le résultat indique `waiting_approval` ; approuvez dans l'app Casama, ou avec `decide_approval` si votre espace de travail le permet.

## Outils de documentation pour développer sur Casama

Pour les personnes qui développent sur Casama, et leurs agents de code, il existe un serveur dédié à la documentation à l'adresse `https://api.casama.ai/mcp/docs`. Il ne demande aucune connexion et ne voit aucun compte. Un serveur auto-hébergé en a un aussi, à `/mcp/docs`, qui lit la documentation livrée avec ce serveur.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Outil | Rôle |
| --- | --- |
| `search_docs` | Cherche dans cette documentation par mot-clé et renvoie les sections les plus pertinentes, avec leur adresse |
| `read_doc` | Une page en markdown, par chemin (`/develop/plugins`) ou adresse. Passez `section` pour une seule section. |
| `list_doc_pages` | Toutes les pages, avec leur titre et leur adresse |
| `get_api_operation` | Recherche dans l'[API HTTP](/develop/api) par operationId (`sendMessage`), `METHOD /path` ou mots-clés, et affiche les paramètres, le corps de requête et les réponses sous forme de types |
| `check_plugin` | Serveur local uniquement : vérifie un dossier de [plugin](/develop/plugins) comme le fait Casama à l'installation |
| `gallery_search` | Serveur local uniquement : cherche dans la [galerie](https://gallery.casama.ai) des compétences, apps, routines, bots, plugins, kits de départ et thèmes prêts à l'emploi, pour qu'un agent en réutilise un avant de le créer |

Le serveur local a aussi ces outils. Pour n'exécuter qu'eux, sans connexion :

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Consultez [Développer avec des agents IA](/develop/agents) pour les autres façons dont les agents peuvent apprendre Casama.

## Autoriser les approbations depuis les apps d'IA

Par défaut, les apps connectées ne peuvent pas approuver ni refuser les actions de vos bots : un bot ne peut donc pas faire approuver sa propre étape risquée par l'app qui l'a demandée.

Pour changer cela, un propriétaire ou un admin ouvre **Réglages → Réglages de l'espace de travail → Avancé → Connecter des apps d'IA** et active **Autoriser les approbations depuis les apps d'IA**.

| Connexion | Peut utiliser `decide_approval` |
| --- | --- |
| OAuth ou clé API | Seulement si **Autoriser les approbations depuis les apps d'IA** est activé |
| stdio local avec votre propre connexion | Oui, comme l'app |
| Gemini (connexion Applications connectées de Google) | Jamais. Il reçoit un lien vers l'approbation dans Casama |

Dans tous les cas, une étape à risque élevé s'arrête quand même et attend une décision. Consultez [Autonomie, approbations et règles d'action](/guide/autonomy).

## Utiliser Casama dans Gemini

Gemini se connecte à Casama avec OAuth, comme les apps ci-dessus. La connexion de Google revient par ses propres adresses Applications connectées (`oauth-redirect.googleusercontent.com`), et Casama affiche Gemini comme une app connue sur l'écran **Autoriser**. Pour l'instant, vous pouvez ajouter Casama vous-même avec le **Developer Mode** de l'app Gemini :

1. Activez le Developer Mode dans les réglages de l'app Gemini.
2. Ajoutez un serveur MCP distant avec l'adresse `https://api.casama.ai/mcp` (ou [la vôtre](#find-your-address)).
3. Connectez-vous à Casama quand Gemini le demande, choisissez l'espace de travail et touchez **Autoriser**.

Ensuite, demandez par exemple :

- « @Casama demande à Research ce qu'il reste sur la liste de lancement »
- « @Casama qu'est-ce qui m'attend ? »
- « Lance mon résumé du matin dans Casama »

Les approbations restent dans Casama. Gemini peut lister ce qui vous attend, mais `decide_approval` ne décide jamais pour Gemini, même quand [Autoriser les approbations depuis les apps d'IA](#allow-approvals-from-ai-apps) est activé : il répond avec un lien qui ouvre l'approbation dans Casama, où vous l'examinez. Gemini se déconnecte comme n'importe quelle autre app, sous [apps connectées](#see-and-disconnect-connected-apps).

## Ce qu'une app connectée peut voir

Une app connectée agit en votre nom, dans un seul espace de travail, et uniquement via les [outils](#tools) ci-dessus. Elle suit les mêmes règles que l'app Casama : elle n'atteint donc que ce que vous pouvez atteindre dans celle-ci. Aucun outil ne lit les secrets de vos connexions, n'achète quoi que ce soit ni ne modifie la facturation, et `decide_approval` est refusé sauf si un propriétaire ou un admin [l'autorise](#allow-approvals-from-ai-apps). Ce que l'app fait de ce qu'elle lit relève de sa propre politique de confidentialité. Consultez [Confidentialité et sécurité](/guide/privacy) et [casama.ai/privacy](https://casama.ai/privacy).

## Voir et déconnecter les apps connectées

Ouvrez **Réglages → Réglages de l'espace de travail**, ouvrez **Avancé** et trouvez **Apps d'IA connectées**. La liste montre chaque app que vous avez connectée en vous identifiant, avec sa dernière utilisation. Les propriétaires et les admins voient les apps connectées de toutes les personnes de l'espace de travail, avec qui a connecté chacune.

Touchez **Déconnecter** à côté d'une app. Elle perd aussitôt l'accès à l'espace de travail : sa requête suivante est refusée et elle ne peut pas renouveler sa connexion. Pour l'utiliser à nouveau, reconnectez-la depuis l'app. Retirer Casama dans l'app met aussi fin à son accès.

Une clé API cesse de fonctionner dès qu'elle est révoquée dans **Connecter des apps d'IA**, et quitter l'espace de travail coupe toutes les connexions que vous y avez établies. Des questions : [support@casama.ai](mailto:support@casama.ai).

## Limites

- Le serveur local nécessite Node.js 20 ou une version ultérieure.
- Les connexions OAuth et les clés API ne comptent pas comme une connexion en deux étapes. Dans un espace de travail qui exige la connexion en deux étapes pour les admins, elles n'obtiennent qu'un accès de membre.
- La section **Connecter des apps d'IA** n'est visible que par les propriétaires et les admins.
- La connexion OAuth n'accepte que les apps dont l'adresse de redirection est en `https` ou `localhost`.

## Annuaires

Casama figure dans le [registre MCP officiel](https://registry.modelcontextprotocol.io/) sous `ai.casama/casama`, et dans les annuaires qui s'en alimentent :

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Voir aussi

- [Connexions](/guide/connections)
- [Autonomie, approbations et règles d'action](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Développer avec des agents IA](/develop/agents)
- [Parler à des agents externes (A2A)](/develop/a2a)
