# Espaces de travail et équipes

Un espace de travail contient vos bots, leurs ordinateurs, leur mémoire, les connexions, les secrets, la facturation et les personnes avec qui vous travaillez. Utilisez des espaces de travail séparés pour cloisonner, par exemple le travail et la maison, ou un par équipe. Rien n'est partagé entre les espaces de travail.

## Créer des espaces de travail et passer de l'un à l'autre

Votre premier espace de travail est créé pour vous à votre première connexion, à votre nom (par exemple « Espace d'Ana »). Si vous changez ensuite votre nom sous **Réglages → À propos de vous**, un espace de travail qui porte encore le nom donné par Casama est renommé en conséquence. Un nom que vous avez choisi vous-même n'est jamais modifié.

Le sélecteur d'espace de travail se trouve en haut de la barre latérale sur les grands écrans, dans le rail sur les écrans moyens, et dans l'en-tête sur téléphone. Un point dessus signifie qu'un autre espace de travail a des approbations en attente ou des notifications non lues.

Pour en créer un :

1. Ouvrez le sélecteur d'espace de travail.
2. Touchez **Nouvel espace de travail**.
3. Saisissez un **Nom de l'espace de travail**, choisissez une **Icône** et une **Couleur**, puis confirmez.

Vous devenez propriétaire de l'espace de travail. Pour changer d'espace, ouvrez le sélecteur et choisissez un espace de travail. L'app mémorise votre choix sur chaque appareil.

Depuis la CLI :

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Pour renommer un espace de travail ou changer son apparence, un propriétaire ou un admin ouvre **Réglages → Réglages de l'espace de travail**.

## Rôles

Chaque membre a un rôle : **Propriétaire**, **Admin** ou **Membre**. Chaque rôle peut faire tout ce que peut faire le rôle inférieur.

| Rôle | Ce qu'il peut faire |
| --- | --- |
| **Membre** | Créer des bots et gérer ceux qu'il a créés ; utiliser les bots d'équipe ; répondre aux approbations des bots qu'il peut utiliser ; voir l'utilisation et le forfait ; gérer ses propres heures calmes, sa connexion en deux étapes et ses données |
| **Admin** | Inviter des personnes (par lien, code ou e-mail) comme membres ou admins ; approuver les demandes d'adhésion ; ouvrir l'espace de travail à tout un domaine e-mail ; renommer l'espace de travail et changer son apparence ; gérer tous les bots d'équipe ; ajouter des règles d'action à l'espace de travail ; régler la conservation de l'historique des exécutions ; exiger la connexion en deux étapes ; gérer les réglages de l'espace de travail comme les échanges entre bots, les appels téléphoniques, le lieu de stockage des secrets et de la mémoire, les connexions d'apps d'IA et les fichiers de l'espace de travail ; acheter des forfaits et des crédits et créer des clés Casama Link sur Casama Cloud |
| **Propriétaire** | Tout ce qui précède, plus activer le chiffrement et configurer les paiements |

Sur un serveur [auto-hébergé](/self-hosting/), une licence personnelle compte un seul membre. Inviter une deuxième personne et partager un espace de travail nécessitent une [licence entreprise](/self-hosting/licenses).

Un espace de travail a toujours au moins un propriétaire. Seul un propriétaire peut désigner quelqu'un d'autre comme propriétaire, et il n'existe pas encore d'écran pour cela (consultez [Limites](#limits)). Les bots privés ne sont visibles que par la personne qui les a créés et les personnes avec qui elle les partage. Consultez [Partage](/guide/sharing).

## Inviter des personnes

Les propriétaires et les admins invitent des personnes depuis **Réglages → Personnes**. Le sélecteur d'espace de travail propose un raccourci, **Inviter des personnes**. Les membres peuvent aussi ouvrir **Personnes** pour voir qui fait partie de l'espace de travail.

### Le lien d'invitation

Chaque espace de travail a un lien d'invitation permanent. Toute personne qui l'ouvre peut rejoindre l'espace comme membre.

1. Ouvrez **Réglages → Personnes**.
2. Sous **Lien d'invitation**, touchez **Copier le lien** ou **Partager**. Pour inviter quelqu'un dans la même pièce, ou passer de votre ordinateur à votre téléphone, touchez **QR code** et laissez la personne le scanner.

Le lien reste le même : vous pouvez donc le copier à nouveau chaque fois que nécessaire. Pour qu'il cesse de fonctionner, touchez **Réinitialiser le lien**. L'ancien lien cesse aussitôt de fonctionner et vous en obtenez un nouveau ; les personnes déjà présentes restent.

Activez **Me demander avant que des personnes rejoignent** pour pouvoir publier le lien sans risque dans un endroit semi-public. Les personnes qui l'utilisent demandent alors à rejoindre l'espace, et leur demande attend sous **En attente d'adhésion**, où un propriétaire ou un admin touche **Approuver** ou **Refuser**. Les admins reçoivent une notification pour chaque demande.

### Un code d'invitation

Pour le lire à voix haute pendant un appel ou le saisir sur un autre appareil, touchez **Obtenir un code**. Vous obtenez un code court comme `7F3Q-9XWD`. Il fonctionne pendant 48 heures et tolère les variations de saisie : minuscules, espaces ou la lettre O à la place d'un zéro fonctionnent tous. Les codes excluent les lettres qui se ressemblent.

### Par e-mail

1. Sous **Inviter par e-mail**, collez une ou plusieurs adresses, séparées par des virgules ou des retours à la ligne.
2. Activez **Inviter comme admins** si ces personnes doivent être admins.
3. Touchez **Envoyer l'invitation** (ou **Envoyer 3 invitations**).

La suite dépend de la capacité du serveur à envoyer des e-mails :

- **Avec l'e-mail configuré**, chaque personne reçoit un e-mail avec un lien. Il fonctionne pendant 7 jours, uniquement pour l'adresse à laquelle il a été envoyé.
- **Sans e-mail**, l'app liste chaque personne avec son lien. Copiez-le et envoyez-le-lui vous-même.

Les invitations non acceptées sont listées sous **Invitations pas encore acceptées**. Ouvrez le menu à côté de l'une d'elles pour **Renvoyer** (un nouveau lien, valable 7 jours de plus) ou **Annuler l'invitation**.

Depuis la CLI :

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Rejoindre par nom de domaine e-mail

Si votre connexion utilise une adresse e-mail professionnelle vérifiée, activez **Toute personne ayant une adresse e-mail @example.com vérifiée peut rejoindre** sous **Rejoindre par nom de domaine e-mail**. Les personnes qui ont une adresse vérifiée sur ce domaine voient alors l'espace de travail sans invitation : il est proposé aux nouvelles personnes avant la création de leur premier espace de travail, et tous les autres le trouvent sous **Espaces de travail que vous pouvez rejoindre** dans le sélecteur d'espace de travail. Les admins reçoivent une notification quand quelqu'un rejoint l'espace de cette façon.

Vous ne pouvez ouvrir un espace de travail qu'à votre propre domaine, et jamais à des domaines partagés comme gmail.com ou outlook.com.

### Liens personnalisés

Sous **Liens personnalisés**, créez un lien avec son propre **Rôle** (**Membre** ou **Admin**), sa date d'**Expiration** (1, 7 ou 30 jours, ou **Jamais**) et son nombre d'**Utilisations** (1, 5, 25 ou **Illimité**). Copiez-le ou partagez-le tout de suite : par sécurité, un lien personnalisé n'est plus affiché ensuite. La liste montre chaque lien et code avec son rôle, ses utilisations et s'il est **Révoqué** ; touchez **Révoquer** pour en arrêter un.

### Rejoindre

Ouvrez le lien. Casama montre d'abord l'espace de travail : son nom, la personne qui vous invite, son nombre de membres et le rôle que vous auriez. Touchez **Rejoindre** (ou **Demander à rejoindre** quand un admin approuve les nouvelles personnes). Après avoir rejoint l'espace, vous arrivez sur une page de bienvenue avec les bots de l'espace de travail.

- **Pas encore de connexion :** touchez **Se connecter pour rejoindre**. Casama mémorise l'invitation et l'affiche à nouveau après votre connexion, même si l'app a redémarré.
- **Vous avez reçu un code ou un lien dans un message :** ouvrez le sélecteur d'espace de travail, touchez **Rejoindre avec un lien ou un code** et collez-le ou saisissez-le. Sur téléphone, vous pouvez aussi scanner le QR code. Sur Android et ordinateur, un lien copié se remplit tout seul.
- **Le lien concerne un autre serveur :** l'app propose de basculer vers celui-ci.

La personne qui a créé l'invitation reçoit une notification quand vous rejoignez l'espace.

**Ouvrir les liens dans l'app.** Quand l'app est installée, un lien d'invitation l'ouvre directement une fois que le serveur publie les fichiers de liens de l'app (consultez [Configuration](/self-hosting/configuration)). Sinon, le lien ouvre une page dans le navigateur avec **Ouvrir dans Casama**. Sur un serveur auto-hébergé sans l'app web, cette page est fournie par l'API.

## Exiger la connexion en deux étapes pour les admins

Les propriétaires et les admins peuvent exiger la connexion en deux étapes pour toutes les personnes ayant des droits d'admin dans l'espace de travail.

1. Configurez d'abord la connexion en deux étapes pour vous-même. Consultez [Confidentialité et sécurité](/guide/privacy#two-step-sign-in).
2. Ouvrez **Réglages → Connexion en deux étapes**.
3. Sous **Espace de travail**, activez **Exiger la connexion en deux étapes pour les propriétaires et admins**.

Vous ne pouvez l'activer que depuis une session ouverte avec votre code, pour ne pas vous bloquer vous-même. Une fois activé :

- Les propriétaires et les admins qui ne se sont pas connectés avec un code n'ont qu'un accès de membre. Les réglages leur indiquent de configurer la connexion en deux étapes ou de se reconnecter avec leur code.
- Les membres ne sont pas concernés.

## Exiger le verrouillage de l'app

Les propriétaires et les admins peuvent exiger le [verrouillage de l'app](/guide/privacy#app-lock) sur chaque appareil qui ouvre Casama avec l'espace de travail.

1. Activez d'abord le verrouillage de l'app sur votre propre appareil.
2. Ouvrez **Réglages → Verrouillage de l'app**.
3. Sous **Espace de travail**, activez **Exiger le verrouillage de l'app**.

Une fois activé, un membre dont l'appareil n'a pas le verrouillage voit **Activer le verrouillage de l'app** avant toute chose, et ne peut pas désactiver le verrouillage tant qu'il fait partie de l'espace de travail. Sur le web, les membres ont besoin d'une clé d'accès : un serveur sans clés d'accès ne peut donc pas être utilisé depuis un navigateur tant que l'exigence est active.

L'exigence est vérifiée par l'app. Elle garde verrouillés les propres appareils d'un membre ; elle ne peut pas arrêter quelqu'un qui utilise l'API ou une ancienne version de l'app.

## Authentification unique d'entreprise (SAML)

L'authentification unique SAML est une fonctionnalité pour les entreprises. Elle nécessite une licence qui l'inclut (une licence entreprise annuelle ; en auto-hébergement, la clé va dans `CASAMA_LICENSE_KEY` ou dans l'app) et, en auto-hébergement, `SUPABASE_SERVICE_ROLE_KEY` avec SAML activé dans le service d'authentification. Sans clé valide, les points de terminaison entreprise répondent `402 license_required` ; le reste de Casama fonctionne normalement.

Les propriétaires et les admins la configurent via l'API :

1. Obtenez un enregistrement de vérification pour chaque domaine e-mail : `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Ajoutez l'enregistrement TXT renvoyé (`casama-verification=...`) au DNS de ce domaine.
3. Enregistrez votre fournisseur d'identité avec son URL de métadonnées (ou son XML) et vos domaines :

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Les personnes se connectent en touchant **Continuer avec SSO** sur l'écran de connexion et en saisissant leur adresse e-mail professionnelle. Casama les redirige vers votre fournisseur d'identité.

`GET /v1/orgs/{id}/sso` affiche la configuration et `DELETE` la supprime. Un domaine ne peut appartenir qu'au SSO d'un seul espace de travail.

Avec la même licence, les propriétaires et les admins peuvent aussi télécharger le journal d'audit de l'espace de travail en CSV ou en JSON (`GET /v1/orgs/{id}/audit-log/export`, avec `from`, `to` et `format=json` en option ; les 90 derniers jours par défaut).

## La console d'administration

Sur un serveur auto-hébergé, le propriétaire de l'instance dispose d'une console d'administration pour tout le serveur. Le propriétaire de l'instance est toute personne listée dans `INSTANCE_ADMIN_EMAILS`, ou la première personne inscrite si cette variable n'est pas définie.

Ouvrez **Réglages → Console d'administration**. La console se verrouille d'elle-même après une courte période d'inactivité (affichée dans la puce de compte à rebours) et se déverrouille avec une méthode à la fois : le verrouillage d'écran de votre appareil (y compris Face ID, l'empreinte digitale, ou Touch ID / le mot de passe du Mac sur les versions Mac signées), une clé d'accès, un PIN, un mot de passe ou un code par e-mail.

Les sections sont regroupées sous **Finances**, **Personnes** et **Système** (une liste latérale avec des badges d'alerte sur les grands écrans, ou un accueil de vue d'ensemble sur téléphone ; appuyez sur **Cmd+K** / **Ctrl+K** pour aller directement à une section) :

| Groupe | Sections et possibilités |
| --- | --- |
| **Vue d'ensemble** | Des totaux comme les bots, **Ordinateurs actifs** et **Ordinateurs personnels en ligne** ; les éléments qui demandent de l'attention ; les commandes des comptes inactifs ; la capacité du serveur ; la version de Casama et les avis de mise à jour |
| **Croissance** | Les inscriptions et les personnes actives par jour, les exécutions de bots par type avec les échecs, les premiers pas des nouvelles personnes (bot créé, message envoyé, résultat utile obtenu, retour), les cohortes de retour hebdomadaires, les abonnés payants et le revenu mensuel au prix catalogue, les causes d'échec des exécutions et la vitesse de réponse, sur 7, 30 ou 90 jours. Les comptes marqués **Compter comme équipe** dans **Utilisateurs** (et les propriétaires du serveur) sont exclus |
| **Finances** | **Tarifs** (noms des forfaits, prix, limites, produits des boutiques, packs de crédits et valeurs par défaut de l'écran de paiement), **Coûts** (dépenses par service, clé, app, modèle et espace de travail avec export CSV), **Fournisseurs** (soldes, quotas et dates de renouvellement des fournisseurs), **Recharges** ([recharges en réserve](/guide/saved-resets)), **Forfaits offerts** (gratuités et codes cadeaux) et **Noms de domaine** (commandes et renouvellements de domaines) |
| **Personnes** | **Utilisateurs** (comptes, espaces de travail, dernière connexion, état d'inactivité, **Conserver** et **Compter comme équipe**), **Espaces de travail** (membres, bots, **Modifier les quotas**, **Suspendre** / **Lever la suspension**), **Liste d'attente** (file et invitations), **Assistance** (tickets ouverts), **Signalements** (signalements de contenu) et **Abus** (activité suspecte) |
| **Système** | **Services** (statut des services optionnels, **Réglages de l'app** pour les versions minimales, la maintenance, les annonces, les feature flags et les liens, **Textes des e-mails** pour les textes de bienvenue et de récapitulatif, et les limites d'appel) |

Les avis de mise à jour n'apparaissent que si le serveur définit `UPDATE_CHECK_URL` ; sinon, le serveur ne vérifie jamais les mises à jour.

### Le bot d'administration

Le propriétaire de l'instance peut laisser l'un de ses propres bots l'aider à gérer le serveur depuis une discussion : rechercher des comptes et la liste d'attente, faire entrer des personnes, bannir et débannir des comptes, suspendre des espaces de travail ou lever leur suspension, gérer les [recharges en réserve](./saved-resets.md) et offrir des forfaits. Le bot ne fait jamais que proposer ; **chaque modification attend l'approbation du propriétaire dans l'app**, quels que soient l'autonomie du bot, l'Accès complet ou les règles d'action.

Il ne fonctionne que si toutes ces conditions sont réunies :

- `INSTANCE_ADMIN_EMAILS` est défini (la solution de repli « première personne inscrite » ne compte pas) et l'e-mail du propriétaire est confirmé ;
- le propriétaire l'a activé pour ce bot (`PUT /v1/admin/admin-bot` avec `{"enabled": true, "bot_id": "..."}`, ou `scripts/admin-bot.sh on BOT_ID`) ;
- tous les membres de l'espace de travail du bot sont propriétaires de l'instance ;
- c'est la discussion en tête-à-tête du propriétaire avec le bot dans l'app Casama : pas une routine, un point régulier, une discussion de groupe, un appel, ni une app de messagerie comme Telegram ou Slack.

Les approbations d'administration ne peuvent pas être données depuis une montre, un widget, une notification, une app de messagerie ou un client MCP, et ne peuvent pas être « toujours autorisées ». Chaque action revérifie son approbation au moment de s'exécuter, avec au plus 25 personnes par action et 60 actions par heure. Chaque action figure dans le journal d'audit sous `admin_bot.<action>`.

Un bannissement bloque la connexion, ferme les sessions de la personne et suspend les espaces de travail dont elle est l'unique propriétaire. Les espaces de travail qu'elle partage continuent de fonctionner pour les autres. Débannir lève le bannissement et ces suspensions.

Pour les recharges en réserve, le bot peut, sans demander, indiquer si elles sont activées et afficher chaque campagne avec ses compteurs, les recharges et l'historique d'un espace de travail, le journal, et un aperçu des destinataires d'une distribution et de son coût possible. Chaque modification affiche d'abord une carte d'approbation : activer ou désactiver les recharges en réserve et leurs limites, créer une campagne (toujours avec un budget total), en modifier, programmer, mettre en pause, reprendre, annuler ou supprimer une, offrir une recharge à un espace de travail, et reprendre ou annuler une recharge. Elles suivent les mêmes règles qu'Admin → Recharges, et le journal des recharges en réserve indique le propriétaire qui a approuvé.

Pour les forfaits offerts (Casama Cloud), le bot peut, sans demander, lister l'interrupteur, les forfaits offerts en cours et les codes cadeaux. Offrir un forfait, le prolonger, y mettre fin, créer un code cadeau et désactiver ou réactiver un code affichent chacun d'abord une carte d'approbation. Un nouveau code cadeau apparaît une seule fois, dans le résultat au sein de la discussion du propriétaire.

## Limiter les inscriptions

Sur un serveur auto-hébergé, vous pouvez fermer les inscriptions ou ne les autoriser qu'à certaines personnes :

- `DISABLE_SIGNUP=true` rend le serveur accessible sur invitation uniquement une fois les premiers comptes créés.
- `SIGNUP_ALLOWED_EMAILS` n'autorise que les adresses e-mail ou domaines listés (par exemple `ana@example.com,@example.com`). Il s'applique à toutes les méthodes de connexion, Google compris. Il nécessite que le hook d'inscription soit configuré ; sans lui, les inscriptions sont refusées plutôt qu'ouvertes à tous.

Consultez [Configuration](/self-hosting/configuration).

## Limites

- **Personnes** liste les membres, mais changer le rôle de quelqu'un, retirer un membre ou quitter un espace de travail n'est pas encore possible dans l'app ni dans la CLI.
- Rejoindre par domaine e-mail nécessite une adresse e-mail vérifiée, et ne donne que le rôle de membre.
- Les invitations erronées sont limitées à 10 tentatives en 10 minutes par personne (ou par adresse, hors connexion).
- Sur Casama Cloud, les places du forfait limitent le nombre de personnes d'un espace de travail. Gratuit et Plus ont une place, celle du propriétaire ; Pro et Max peuvent en acheter d'autres. Consultez [Utilisation, budgets et forfaits](/guide/usage#plans).
- Sur Casama Cloud, une personne peut posséder jusqu'à cinq espaces de travail.
- Se connecter avec SSO n'ajoute personne à un espace de travail. Invitez les personnes comme d'habitude.
- La configuration du SSO et l'export du journal d'audit n'ont pas d'écran dans l'app ; utilisez l'API.

## Voir aussi

- [Confidentialité et sécurité](/guide/privacy)
- [Partage](/guide/sharing)
- [Utilisation, budgets et forfaits](/guide/usage)
- [Configuration de l'auto-hébergement](/self-hosting/configuration)
- [API](/develop/api)
