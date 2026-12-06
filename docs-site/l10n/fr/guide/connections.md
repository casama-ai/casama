# Apps et connexions

Les connexions donnent à vos bots des outils au-delà de leur propre ordinateur : les apps de votre équipe, n'importe quel serveur MCP ou source OpenAPI, des identifiants issus d'un gestionnaire de mots de passe, et des clés qu'ils utilisent pour vous. Chaque connexion est stockée chiffrée, et chaque bot ne reçoit que les connexions que vous lui donnez.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Connecter une app

Casama est fourni avec un catalogue d'apps qui gèrent leurs propres serveurs MCP hébergés : vous les connectez donc directement, sans intermédiaire. Les propriétaires et les administrateurs connectent les apps pour l'espace de travail.

1. Ouvrez **Réglages** → **Intégrations**. L'écran s'appelle **Apps**. Sur un téléphone, le bouton rond à côté des onglets l'ouvre aussi.
2. Choisissez l'onglet **Parcourir**, puis cherchez ou filtrez par catégorie.
3. Touchez une app. La fiche de connexion indique ce que les bots peuvent faire avec.
4. Connectez-la de l'une de ces façons, selon l'app :
   - **Continuer avec** l'app : connexion en un clic. La page de connexion de l'éditeur s'ouvre : sur iPhone et Android dans la feuille de connexion du système, qui se ferme toute seule une fois terminé ; sur ordinateur et sur le web dans votre navigateur. Approuvez l'accès à cet endroit et la fiche se met à jour toute seule.
   - **Clé API** : suivez les étapes de la fiche, qui renvoient vers la page des clés de l'éditeur. Casama teste la clé quand vous l'enregistrez.
   - Sans connexion : certaines apps fonctionnent dès que vous les ajoutez.
5. Sous **Quels bots peuvent l'utiliser ?**, choisissez les bots, puis touchez **Terminé**.

La connexion apparaît désormais dans l'onglet **Connectées**. Vous pouvez aussi donner une connexion à un bot plus tard depuis ses réglages : **Profil du bot** → **Intégrations de ce bot**. Ses outils apparaissent à la prochaine exécution du bot.

### Se connecter depuis une discussion

Pas besoin d'aller dans les Réglages. Demandez à un bot dans n'importe quelle discussion (« connecte mon Google », « peux-tu lire ma boîte de réception ? ») et, si l'app n'est pas encore connectée, le bot affiche une carte avec un bouton **Connecter** pour chaque app dont il a besoin, jusqu'à quatre, et **Plus d'apps**, qui ouvre le catalogue complet. Touchez un bouton pour vous connecter comme ci-dessus. Les bots ne se connectent jamais à votre place, et aucun administrateur n'a besoin d'activer une app au préalable.

- Demandez « Google » et le bot propose généralement Google Calendar et Gmail.
- Les apps que l'espace de travail possède déjà n'ont pas de bouton. Le bot les utilise, ou se les ajoute, à la place.
- La carte peut aussi proposer des apps de la galerie.

### Les apps absentes du catalogue

Un bot peut aussi proposer une app que Casama n'intègre pas, quand cette app a un serveur MCP. Il cherche le serveur dans le registre MCP public, ou utilise une adresse que vous lui donnez, et affiche la même carte avec un bouton **Connecter**.

1. Touchez **Connecter**. La fiche affiche l'adresse du serveur et indique que Casama ne l'a pas vérifié.
2. Connectez-vous, collez une clé ou connectez simplement. Casama demande au serveur ce dont il a besoin : vous n'avez donc pas à le savoir. Un serveur qui se connecte via le navigateur accepte aussi une clé : touchez **Utiliser plutôt une clé**.
3. Désactivez les outils que vous ne voulez pas que ce bot utilise, puis touchez **Terminé**.

La connexion appartient à l'espace de travail et apparaît dans **Réglages** → **Intégrations** avec la mention **Ajouté dans la discussion par** ce bot. Seul ce bot la reçoit au début.

- Ne connectez qu'un serveur en qui vous avez confiance. N'importe qui peut en faire tourner un et l'inscrire dans le registre public.
- Ses outils comptent toujours au moins comme à risque moyen, quoi qu'en dise le serveur : vos réglages d'approbation s'appliquent donc.
- Quand l'adresse contient sa propre clé, le bot n'affiche pas l'adresse sur la carte et vous la saisissez dans la fiche. Elle est stockée chiffrée et n'apparaît jamais dans la discussion.
- Un serveur qui tourne sur votre propre ordinateur ouvre le formulaire d'ajout sur cet ordinateur, prérempli. Voir [Votre propre ordinateur](/guide/companion).
- Seuls les propriétaires et les administrateurs peuvent connecter un serveur, comme pour les apps.

### Mentionner une app avec `@`

Tapez `@` dans n'importe quelle discussion pour diriger un bot directement vers une app connectée, par exemple *« Cherche dans `@Gmail` les factures de `@Stripe`. »* Casama charge les outils de cette app dès le premier tour, pour que le bot ne perde pas une étape à les chercher.

- **Discussions directes :** un `@` seul ouvre toujours une liste. Elle affiche les apps rattachées à ce bot (y compris les apps individuelles connectées via Composio ou Pipedream), puis des apps populaires que vous pouvez connecter : même un bot sans app a donc de quoi choisir. Les propriétaires et administrateurs de l'espace de travail voient aussi **Ajouter à ce bot** pour les apps déjà connectées ailleurs dans l'espace de travail, et après deux lettres tapées, **Connecter** propose les apps du catalogue que vous n'avez pas encore connectées.
- **Lancer une discussion de groupe depuis une discussion directe :** la même liste affiche vos autres bots sous **Démarrer une discussion de groupe**. Choisissez-en un et Casama ouvre la discussion de groupe des deux bots (celle qui existe si vous l'avez déjà), avec votre brouillon repris et le nom du bot dedans. Voir [Discussions de groupe](/guide/group-chats).
- **Discussions de groupe :** le même menu `@` liste d'abord les **Bots**, puis les **Apps** de tous les bots du groupe. Si un bot et une app portent le même nom, les deux lignes portent un badge **Bot** ou **App** pour que vous choisissiez celui que vous voulez.
- **Dans le champ de saisie :** une mention qui comptera (un bot du groupe, ou une app dont dispose le bot) s'affiche en gras et en surbrillance pendant que vous la tapez. Un `@word` qui ne correspond à rien reste du texte simple.
- **Apps de messagerie :** taper `@Gmail` ou `@Linear` depuis Telegram, Slack, Teams ou iMessage fonctionne aussi quand le nom correspond à l'une des apps connectées du bot.
- Vous pouvez mentionner jusqu'à trois apps par message. Touchez une pastille `@App` dans un message envoyé pour ouvrir sa page de connexion.

### Deux comptes d'une même app

Pour connecter un second compte de la même app, par exemple un Gmail professionnel et un Gmail personnel, touchez de nouveau l'app dans l'onglet **Parcourir** et connectez l'autre compte. La seconde connexion porte le nom de la première suivi d'un numéro, comme `gmail_2`, et a ses propres outils (`mcp.gmail_2.…`) : vous pouvez donc donner chaque compte à des bots différents.

Cela fonctionne pour les apps connectées avec leur propre connexion ou une clé API. Les apps connectées avec **Se connecter via Composio** partagent une seule connexion Composio par espace de travail : elles n'ont donc qu'un compte chacune.

### Le catalogue

Chaque vignette d'app indique comment elle se connecte : **En un clic**, **Clé API**, **Sans connexion** ou **À configurer**.

La ligne **Populaires** commence par les apps du quotidien : Gmail, Google Calendar, Google Drive, Google Docs, Google Sheets, Notion, Slack et Zapier (les apps Google uniquement là où ce serveur peut connecter Google). Viennent ensuite les catégories, dans cet ordre :

| Catégorie        | Apps                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Calendar, Drive, Docs, Sheets, Slides et Contacts                          |
| Productivité    | Notion, Slack, Asana, monday.com, Box, Jira et Confluence, Zoho, Zoho Mail et Zoho MCP    |
| Données et recherche   | Exa, Airtable et TrustMRR                                                                |
| Automatisation      | Zapier, Composio et Pipedream                                                            |
| Design          | Figma et Webflow                                                                         |
| Ventes et support | HubSpot, Intercom, Zoho CRM et Zoho Desk                                                 |
| Paiements        | Stripe, RevenueCat, Superwall, Adapty et Zoho Books                                      |
| Développement       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog et Hugging Face |

Cloudflare Docs fonctionne sans connexion. Hugging Face, Context7, Exa et TrustMRR fonctionnent sans connexion et acceptent aussi une clé API facultative.

### Zoho

**Zoho** connecte Zoho Mail, CRM, Desk et Books avec une seule connexion : vous vous connectez à Zoho, vous approuvez, et Casama détermine lesquelles des quatre votre compte possède. Les bots ne reçoivent des outils que pour celles-ci : rechercher, lire, envoyer et classer des e-mails ; trouver, créer et mettre à jour des fiches et des notes CRM ; lister, mettre à jour et répondre aux tickets Desk ; lister les factures, les factures fournisseurs et les clients dans Books, créer des clients et des brouillons de factures, et envoyer des factures. Envoyer un e-mail, répondre à un client et envoyer une facture demandent toujours votre accord d'abord. Si votre compte n'a pas certaines de ces apps, Zoho vous demande de cocher « I understand I cannot grant all permissions » avant d'approuver ; c'est normal. Tous les centres de données Zoho fonctionnent (États-Unis, UE, Inde, Australie, Japon, Royaume-Uni, Canada, Arabie saoudite, Émirats arabes unis, Singapour) ; la Chine pas encore. Les limites d'API quotidiennes de Zoho s'appliquent (Zoho Books : 1 000 appels par jour avec son forfait gratuit). Pour couper l'accès, supprimez la connexion dans Casama, ou révoquez Casama sous **Connected Apps** dans votre compte Zoho.

Sur un serveur sans son propre client Zoho, les quatre mêmes apps apparaissent sous la forme **Zoho Mail, Zoho CRM, Zoho Desk et Zoho Books**, une par une, via la connexion de Composio (sur les serveurs dont l'administrateur a ajouté une clé Composio).

Pour donner à un serveur auto-hébergé l'app Zoho à connexion unique, créez un client **Server-based Applications** sur [api-console.zoho.com](https://api-console.zoho.com) avec `<your API address>/oauth/callback` comme URI de redirection. Sous **Settings**, activez *Use the same OAuth credentials for all data centers* et tous les centres de données. Définissez ensuite `ZOHO_OAUTH_CLIENT_ID` et `ZOHO_OAUTH_CLIENT_SECRET`.

Pour toute autre app Zoho, ou sur un serveur sans Composio, **Zoho MCP** se connecte via votre propre serveur Zoho MCP, gratuit avec un compte Zoho. Ouvrez [mcp.zoho.com](https://mcp.zoho.com), créez un serveur et ajoutez les outils que le bot peut utiliser parmi Zoho Mail, CRM, Desk, Projects, Books et d'autres apps Zoho. Copiez ensuite l'URL MCP depuis la page **Connect** du serveur et collez-la dans Casama. L'URL contient votre clé : Casama la garde donc comme secret et ne l'affiche plus jamais. La première fois qu'un bot utilise un outil Zoho, Zoho peut répondre avec un lien pour se connecter à cette app. Pour changer les outils dont dispose le bot, modifiez le serveur sur mcp.zoho.com ; pour couper l'accès, régénérez-y la clé.

D'autres apps viennent de la [galerie ouverte](https://gallery.casama.ai/#app), comme Canva et DeepWiki. Elles figurent dans la même liste, avec les mêmes vignettes, et de nouvelles apparaissent sans mise à jour de l'app.

### Ajouter une app au catalogue

Tout le monde peut proposer le serveur MCP hébergé d'un éditeur pour le catalogue commun :

1. Forkez [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Ajoutez un dossier sous `apps/` avec `item.json`, `app.json` et, si vous le souhaitez, le `logo.svg` monochrome de l'éditeur. Le README de la galerie liste tous les champs.
3. Lancez `node check.mjs`, puis ouvrez une pull request.

Casama vérifie le serveur par rapport à la documentation de l'éditeur avant la fusion. Une fois fusionnée, l'app apparaît dans Connexions pour tout le monde en 15 minutes environ. Seuls les serveurs gérés par l'éditeur lui-même sont acceptés ; pour tout autre serveur, utilisez [un serveur personnalisé](#add-a-custom-server).

### Quand une app indique « À configurer »

Certains éditeurs ne permettent pas aux apps de s'enregistrer elles-mêmes pour la connexion en un clic. Pour ceux-là, la personne qui gère votre serveur Casama enregistre une fois un client OAuth auprès de l'éditeur. La fiche de connexion l'indique et affiche l'adresse de redirection à enregistrer, à savoir `<your API address>/oauth/callback`.

| App                                          | Ce dont le serveur a besoin                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Calendar, Drive, Docs, Sheets, Slides et Contacts | `GOOGLE_OAUTH_CLIENT_ID` et `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box et Figma    | Une entrée dans `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk et Books en un)         | `ZOHO_OAUTH_CLIENT_ID` et `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

En attendant, il existe deux autres moyens :

- **Le serveur a une clé Composio** (`COMPOSIO_API_KEY`, comme sur Casama Cloud) : ces apps affichent **Se connecter via Composio**. Un clic, et vous vous connectez à l'app elle-même ; Composio gère la connexion sur le compte du serveur, et le bot reçoit les outils de l'app.
- **Pas de clé Composio :** la fiche de connexion propose **Composio**, **Pipedream** ou **Zapier** en un clic (connectez-vous avec votre propre compte sur ces services), puis demandez à votre bot d'utiliser l'app par leur intermédiaire.

Les éditeurs ne renvoient les personnes que vers des adresses `https` ou `localhost`. Un serveur sur une adresse de réseau privé en `http` (développement local) utilise `http://localhost:<port>/oauth/callback` : terminez donc la connexion dans un navigateur sur cette machine. Définissez `OAUTH_REDIRECT_URL` pour utiliser une autre adresse.

`MCP_OAUTH_CLIENTS` est un JSON indexé par identifiant d'app :

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub accepte aussi un jeton d'accès personnel à portée fine : il fonctionne donc sans cette configuration. Voir [Configuration](/self-hosting/configuration) pour savoir où placer les réglages du serveur.

## Gérer une connexion

Touchez une connexion dans l'onglet **Connectées** pour ouvrir sa page. Depuis celle-ci, vous pouvez :

- voir son état (**Prêt** ou **Attention requise**) et utiliser **Tester la connexion**, qui actualise aussi sa liste d'outils ;
- **Reconnecter** quand une connexion a expiré ou a été révoquée ;
- modifier **Bots avec accès** ;
- régler le niveau d'approbation de chaque outil sous **Outils** :

| Niveau             | Ce qui se passe                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Lecture seule**     | S'exécute tout seul.                                                                    |
| **Apporte des modifications** | Avec l'autonomie par défaut, s'exécute tout seul, mais demande d'abord une fois que le bot a lu quelque chose de non fiable, puisqu'il pourrait faire sortir des données. Demande à chaque fois avec **Demander avant d'agir**. |
| **Demande toujours**   | Vous attend à chaque fois.                                                           |

- **Déconnecter**. Les bots perdent aussitôt accès à ses outils et la connexion enregistrée est supprimée.

Les connexions avec identifiants actualisent automatiquement leurs jetons peu avant leur expiration.

Dans la chronologie d'une exécution, les outils d'une connexion portent son nom, comme `mcp.github.create_issue`.

## Autorisations Google

Casama utilise les propres serveurs MCP de Google et demande le moins possible :

| Connexion          | Portées Google                                               | Ce qu'un bot peut faire                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Rechercher et lire des e-mails, rédiger des brouillons de réponse, ajouter des libellés aux fils |
| **Google Calendar** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Voir votre emploi du temps, créer et déplacer des événements, trouver des créneaux libres |
| **Google Drive**    | `drive.file`                                                | Uniquement les fichiers que vous choisissez ou que le bot crée        |
| **Google Docs**     | `documents`                                                 | Lire et modifier des documents                            |
| **Google Sheets**   | `spreadsheets`                                              | Lire et mettre à jour des feuilles de calcul                       |
| **Google Slides**   | `presentations`                                             | Lire et modifier des présentations                        |
| **Google Contacts** | `contacts.readonly`, `directory.readonly`                   | Rechercher des personnes                                     |

Le serveur Gmail de Google ne peut pas envoyer d'e-mails : le bot rédige des brouillons et vous les envoyez depuis Gmail. Chaque app Google est une connexion distincte, avec son propre consentement.

::: warning Google Developer Preview
Les serveurs MCP de Google sont en Developer Preview. Les appels d'outils ne fonctionnent qu'une fois le projet Google Cloud de votre serveur inscrit au [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), qui nécessite un compte Google Workspace. Quand vous configurez le client Google, activez **Use this client for an AI-powered agent**, activez l'API et l'API MCP de chaque produit (par exemple `gmail.googleapis.com` et `gmailmcp.googleapis.com`), et ajoutez votre adresse de redirection.
:::

Sur Casama Cloud, Gmail se connecte via la connexion Google de Composio jusqu'à ce que les serveurs de Google soient disponibles pour tous.

## Composio et Pipedream

Composio et Pipedream se connectent chacun pour vous à des centaines ou des milliers d'apps : vous n'avez donc jamais à manipuler les clés de ces apps. Le plus rapide est la vignette **Composio** ou **Pipedream** du catalogue : un clic, vous vous connectez avec votre compte sur ce service, et chaque app est connectée la première fois qu'un bot en a besoin.

Si vous préférez utiliser votre propre clé API ou votre projet Pipedream Connect :

1. Ouvrez **Réglages** → **Intégrations** → **Parcourir**, et faites défiler jusqu'à **Autres façons de se connecter**.
2. Touchez **Composio** ou **Pipedream**.
3. Touchez **Obtenir une clé gratuite** pour ouvrir le site du fournisseur, puis collez votre clé. Pipedream nécessite un **ID de projet**, un **ID client** et un **Secret client**.
4. Touchez **Connecter**.
5. Touchez **Ajouter une app**, cherchez dans l'annuaire du fournisseur et touchez **Connecter** à côté d'une app. La page de connexion du fournisseur s'ouvre.

Les comptes connectés s'affichent avec leur état : connecté, en attente ou erreur.

Pour les traitements en masse sur des apps connectées via le compte Composio du serveur (comme faire le tri dans de nombreux e-mails), les bots utilisent des outils par lots quand ils existent et s'arrêtent pour demander après 40 appels d'app payants dans une même exécution, pour qu'une boucle ne puisse pas faire grimper les frais sans que vous le remarquiez. Votre message suivant ouvre un nouveau quota.

## Ajouter un serveur personnalisé

Connectez n'importe quel serveur MCP, une spécification OpenAPI ou un autre agent IA.

1. Ouvrez **Réglages** → **Intégrations**, puis touchez **Serveur personnalisé**.
2. Choisissez un **Type** :

| Type               | Ce que vous renseignez                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Serveur MCP**     | **URL du serveur**, et un **En-tête d'autorisation** facultatif                       |
| **OpenAPI**        | **URL de la spécification OpenAPI**, une **URL de base** facultative, et le nom d'un secret facultatif  |
| **Agent IA (A2A)** | **Adresse de l'agent ou URL de la carte d'agent**, et un **Jeton d'accès** facultatif          |
| Composio           | Des toolkits, comme `github, gmail`, et une clé API                              |
| Pipedream Connect  | ID de projet, ID client, secret client et apps                                  |

3. Donnez-lui un **Nom** : lettres minuscules, chiffres et tirets bas. Ses outils portent ce nom.
4. Touchez **Enregistrer**, puis donnez-le à des bots depuis sa page ou depuis **Intégrations de ce bot**.

Les serveurs MCP peuvent utiliser Streamable HTTP ou l'ancien SSE. Pour OpenAPI, le nom du secret désigne un secret de **Réglages** → **Avancé** → **Secrets** et est envoyé comme jeton bearer.

Un bot peut aussi ajouter un serveur MCP pour lui-même, voir [Les bots qui modifient leur propre configuration](/guide/bots#bots-that-change-their-own-setup).

Les serveurs MCP qui tournent sur votre propre ordinateur s'ajoutent depuis l'app de bureau. Voir [Votre propre ordinateur](/guide/companion). Pour les agents, voir [Des bots qui travaillent ensemble](/guide/bots-together).

## Secrets

Un secret est un jeton ou un mot de passe qu'un bot peut insérer dans une requête sans jamais le voir. Chaque secret n'est envoyé qu'aux hôtes que vous autorisez.

1. Ouvrez **Réglages** → **Avancé** → **Secrets** et touchez **Ajouter un secret**.
2. Choisissez **Clé ou mot de passe**.
3. Saisissez un **Nom** en majuscules, comme `GITHUB_TOKEN`, et la **Valeur**.
4. Sous **Hôtes autorisés**, listez où il peut aller, séparés par des virgules, comme `api.github.com`.
5. Touchez **Enregistrer**.

Les bots écrivent `{{secret:GITHUB_TOKEN}}` dans une requête. Casama n'insère la vraie valeur que lorsque la requête va vers un hôte autorisé ou l'un de ses sous-domaines, et refuse sinon. Les secrets peuvent être utilisés dans `http.request` (en-têtes ou corps) et saisis dans des pages web avec `browser.fill`. Les valeurs insérées sont effacées des sorties des outils : elles n'atteignent donc jamais le modèle ni la chronologie.

Les propriétaires et les administrateurs ajoutent les secrets. Les administrateurs peuvent aussi conserver les secrets dans le propre projet Infisical de l'espace de travail : **Réglages** → **Réglages de l'espace de travail** → **Où les secrets sont conservés**.

### Quand un bot demande un secret

Si un bot a besoin d'une clé que vous n'avez pas enregistrée, il peut la demander dans la discussion. Une carte protégée apparaît : « Anna a besoin d'une clé Stripe », avec les hôtes concernés et la raison donnée par le bot.

1. Collez la valeur dans le champ masqué. Le champ ne fait jamais de suggestion, ni de correction automatique, et n'apprend rien.
2. Touchez **Enregistrer**, ou **Refuser**.

La valeur va directement dans le coffre, limitée à ce bot et à ces hôtes. Le bot apprend seulement que le secret a été enregistré et comment l'utiliser. L'exécution attend une réponse jusqu'à 24 heures.

La personne qui a lancé l'exécution ou un administrateur peut répondre. Un bot ne peut demander que des hôtes d'un même domaine, comme `api.stripe.com` et `files.stripe.com`. Si un secret de ce nom existe déjà, seul un administrateur peut le remplacer.

## Codes de connexion

Les bots peuvent se connecter à des sites qui utilisent des codes de validation en deux étapes, sans détenir la clé de validation.

1. Ouvrez **Réglages** → **Avancé** → **Secrets** → **Ajouter un secret** et choisissez **Code de connexion**.
2. Collez la clé de validation en deux étapes du site ou le lien otpauth:// dans **Clé de configuration, lien otpauth:// ou code affiché maintenant**. Sur un téléphone, touchez plutôt **Scanner un code QR**. Le nom est suggéré à partir du site.
3. Ajoutez les **Hôtes autorisés** et touchez **Enregistrer**.

Les bots écrivent `{{totp:NAME}}` et obtiennent le code en cours au moment où l'outil s'exécute, uniquement sur les hôtes autorisés. La clé elle-même ne quitte jamais le coffre : `{{secret:NAME}}` sur un code de connexion est refusé. Un bot peut aussi demander un code de connexion dans la discussion, avec la même carte.

Face à une demande de validation en deux étapes, le bot affiche une carte de code, jamais une prise de contrôle. Collez la clé de configuration (pour que le bot puisse générer tous les codes suivants) ou le code affiché maintenant. Un message qui ne contient qu'un code de 6 à 8 chiffres, envoyé pendant qu'une carte de code est ouverte ou pendant que le bot se connecte, y répond aussi, et la discussion affiche des points à la place des chiffres. Les codes à usage unique sont supprimés à la fin de l'exécution.

Les codes qu'un site envoie par e-mail lors d'une inscription fonctionnent de la même façon : le bot regarde dans sa propre boîte mail, dans votre Gmail ou Outlook connecté (une seule recherche pour cet expéditeur, depuis le début de l'exécution) et dans la discussion, et ne récupère qu'un espace réservé. Casama ne saisit le code que sur le site qui l'a envoyé (le même domaine, comme `sitegpt.ai` pour `app.sitegpt.ai`), une seule fois, pendant cette exécution.

Casama prend en charge les codes basés sur le temps : SHA-1, SHA-256 ou SHA-512, de 6 à 8 chiffres, avec des périodes de 10 à 300 secondes.

## Gestionnaires de mots de passe

Les bots peuvent se connecter avec des identifiants issus de 1Password ou de Bitwarden. Ils ne voient jamais de mot de passe.

1. Ouvrez **Réglages** → **Réglages de l'espace de travail** → **Gestionnaires de mots de passe**.
2. Touchez **Connecter un gestionnaire de mots de passe** et choisissez-en un :
   - **1Password** : votre **Adresse du serveur Connect** et le **Jeton Connect** d'un compte de service.
   - **Bitwarden** : votre **Adresse bw serve** et un **Jeton d'accès** facultatif. Cela utilise la Vault Management API de Bitwarden pour les collections de votre organisation.
3. Choisissez **Moi uniquement** ou, en tant qu'administrateur, **Pour tout l'espace de travail**.
4. Sous **Coffres accessibles aux bots**, cochez les coffres ou les collections. Rien n'est disponible tant que vous ne l'avez pas fait.

Casama vérifie le jeton avant de l'enregistrer, et ne l'affiche plus jamais.

Comment les bots utilisent les identifiants :

- Un bot liste les identifiants par nom, avec les sites de chacun et l'indication qu'il possède ou non des codes à usage unique.
- Il écrit `{{login:Name:username}}`, `{{login:Name:password}}` ou `{{login:Name:otp}}` dans `browser.fill`.
- Casama n'insère la valeur que lorsque la page se trouve sur l'un des sites propres à cet identifiant ou sur leurs sous-domaines. Partout ailleurs, il refuse et nomme les sites de l'identifiant.
- Les valeurs insérées sont effacées des sorties.

Un gestionnaire de mots de passe **Moi uniquement** ne fonctionne que dans les exécutions qui agissent pour vous, comme vos propres discussions et vos propres routines.

## Services de données payants

Les bots peuvent acheter des appels à l'unité à des API de données payantes (lieux, e-mails, SEO et plus) via le catalogue de Treg.

1. Ouvrez **Réglages** → **Clés de modèle** (**Clés de service** sur Casama Cloud) → **Ajouter une clé**.
2. Choisissez **Treg** comme **Fournisseur** et collez votre clé Treg.

Un bot cherche dans le catalogue, et chaque résultat affiche son prix. Acheter un appel demande d'abord votre accord avec l'autonomie par défaut, avec le service et le prix sur la carte d'approbation, comme « for $0.0040 per call ». Treg facture directement votre propre compte, sans majoration de Casama, et chaque appel apparaît dans [Utilisation](/guide/usage). Un appel ne peut pas coûter beaucoup plus que le prix approuvé, et les appels échoués ne sont pas facturés.

## Plugins

Un plugin regroupe des compétences et des outils MCP en une seule installation depuis GitHub. Ouvrez **Profil du bot** → **Plugins** pour en ajouter un. Les serveurs des plugins tournent sur l'ordinateur du bot, jamais sur les serveurs de Casama. Pour en créer un, voir [Créer des plugins](/develop/plugins).

## Limites

- Les connexions Composio et Pipedream suivent la documentation publique de l'API de ces fournisseurs et n'ont pas encore été vérifiées avec de vrais comptes.
- La connexion Treg suit les guides publics de Treg et n'a pas encore été vérifiée avec un vrai compte. L'achat d'appels de données avec les crédits Casama Cloud n'est pas proposé.
- Les apps de la galerie ne peuvent utiliser ni la connexion Google, ni un client de connexion enregistré par le propriétaire du serveur, ni Composio. Ces apps-là sont intégrées.
- Un espace de travail peut contenir jusqu'à 25 serveurs ajoutés depuis des discussions. Supprimez-en un pour en ajouter un autre.
- Un serveur proposé dans une discussion qui se connecte via le navigateur doit permettre aux nouvelles apps de s'enregistrer elles-mêmes (c'est le cas de la plupart). Sinon, il se connecte avec une clé.
- Bitwarden Secrets Manager n'est pas pris en charge. Utilisez des secrets nommés pour les secrets clé-valeur.
- Dans l'app, un secret est disponible pour tous les bots de l'espace de travail. Limiter un secret à certains bots n'est possible que via l'API.

## Voir aussi

- [Autonomie et approbations](/guide/autonomy)
- [Votre propre ordinateur](/guide/companion)
- [Des bots qui travaillent ensemble](/guide/bots-together)
- [Créer des plugins](/develop/plugins)
- [Confidentialité et données](/guide/privacy)
