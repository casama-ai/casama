# Dépannage

Les problèmes que vous pouvez rencontrer avec votre propre serveur Casama, chacun avec son symptôme, sa cause et sa solution. La plupart commencent par les deux mêmes commandes :

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Les propriétaires de l'instance peuvent aussi vérifier l'état de chaque service dans Réglages → admin console.

## Licence

### « license_required »

**Cause :** le serveur n'a pas encore de licence ; il est donc en mode configuration.

**Solution :** connectez-vous avec votre compte Casama dans l'app connectée au serveur pour obtenir une licence personnelle, ou saisissez une clé professionnelle. Sur le serveur, lancez `casama selfhost license personal` pour une licence personnelle. Voir [Licences](/self-hosting/licenses).

### « license_expired »

**Cause :** la licence a expiré il y a plus de 14 jours : les nouvelles exécutions des bots s'arrêtent donc. Vos données sont toujours là pour être lues, exportées et sauvegardées.

**Solution :** vérifiez que le serveur peut joindre `api.casama.ai` pour qu'une clé personnelle ou d'essai puisse se renouveler, ou saisissez une nouvelle clé.

### « license_seats »

**Cause :** ajouter un membre nécessite plus de places. Une licence personnelle n'a qu'un seul membre.

**Solution :** obtenez une [licence professionnelle](/self-hosting/licenses#business) avec assez de places, ou retirez un membre.

### La licence ne se renouvelle plus

**Cause :** le serveur ne peut pas joindre `api.casama.ai`, ou la licence a été transférée : vous vous êtes connecté pour une licence personnelle sur un autre ordinateur.

**Solution :** vérifiez le HTTPS sortant. Pour réutiliser ce serveur, obtenez-y une licence personnelle ; elle y revient.

## Installation

### « Docker is not running (or this user cannot use it) »

**Cause :** le démon Docker ne tourne pas, ou votre utilisateur n'a pas le droit de l'utiliser.

**Solution :** démarrez Docker (`sudo systemctl start docker`, ou ouvrez Docker Desktop). Sous Linux, ajoutez votre utilisateur au groupe `docker` (`sudo usermod -aG docker $USER`), déconnectez-vous puis reconnectez-vous, et lancez `docker info` pour vérifier.

**Dans la configuration guidée de l'app Mac** (Configurer Casama sur ce Mac), l'étape Docker attend que `docker info` réponde. Si elle attend plus d'une minute :

- Cherchez la baleine de Docker dans la barre de menus. Docker est prêt quand la baleine cesse de bouger.
- Si Docker affiche une fenêtre qui vous demande d'accepter ses conditions, terminez d'abord cette étape. La connexion à Docker est facultative.
- Lancez `docker info` dans le Terminal. S'il affiche une version de serveur, appuyez sur **Vérifier à nouveau** dans l'app. S'il affiche une erreur, quittez Docker depuis son menu, rouvrez-le et attendez la baleine.
- OrbStack et Colima fonctionnent aussi : démarrez-les et vérifiez que `docker info` répond.

### « Docker Compose v2 is needed »

**Cause :** seul l'ancien `docker-compose` (v1) est installé, ou aucun Compose.

**Solution :** installez le plugin Docker Compose pour que `docker compose version` fonctionne, puis relancez l'installateur.

### « Couldn't pull the images »

**Cause :** pas d'accès à Internet, ou le registre a limité le débit des récupérations anonymes. Les images de Supabase viennent de `public.ecr.aws`, qui n'autorise que quelques récupérations anonymes à la fois. L'installateur en récupère déjà deux à la fois et réessaie cinq fois.

**Solution :** attendez quelques minutes et relancez l'installation. Les images déjà téléchargées sont conservées.

### « Warning: less than 8 GB of memory »

**Cause :** la machine a moins de mémoire que ce dont Casama a besoin pour quelques ordinateurs.

**Solution :** l'installation continue, mais les ordinateurs risquent de ne pas démarrer. Utilisez une machine plus puissante, baissez `COMPUTER_MEMORY_MB`, ou faites tourner les ordinateurs ailleurs (voir [Fournisseurs d'ordinateurs](/self-hosting/computers)).

### « The API did not become ready »

**Cause :** un élément de la pile n'a pas démarré en trois minutes. Les suspects habituels : le service `migrate`, Supabase Auth, ou l'API qui plante à cause d'un mauvais réglage.

**Solution :**

1. Voyez quels services sont arrêtés : `casama selfhost status`.
2. Lisez leurs journaux : `casama selfhost logs migrate api auth`.
3. Si `api` journalise `Invalid environment: <NAME>: ...`, corrigez ce réglage dans `.env` et lancez `casama selfhost up`.
4. Si `migrate` journalise `Auth/Realtime schemas did not appear`, voyez l'entrée suivante.

### Les migrations attendent, puis échouent avec « Auth/Realtime schemas did not appear »

**Cause :** `migrate` attend jusqu'à quatre minutes que Supabase Auth et Realtime créent leurs schémas de base de données avant d'appliquer les migrations de Casama. Si Auth ou Realtime plante sans cesse, ils n'apparaissent jamais.

**Solution :** lisez `casama selfhost logs auth realtime` et corrigez ce qu'ils signalent (l'entrée suivante couvre le cas le plus courant). Lancez ensuite `casama selfhost up` ; `migrate` s'exécute de nouveau et n'applique que les migrations qu'il n'a pas encore appliquées (suivies dans `public.casama_migrations`).

### Supabase Auth ne démarre pas

**Symptôme :** `auth` redémarre en boucle ; la connexion échoue avec une erreur de passerelle.

**Cause :** généralement l'une de celles-ci :

- `SIGNUP_HOOK_URI` est une adresse en `http://` simple. Supabase Auth n'accepte que des URL de hook en `https://` (le http simple seulement sur localhost et `host.docker.internal`), et refuse sinon de démarrer, même avec le hook désactivé.
- `SAML_PRIVATE_KEY` est au format PKCS#8. Auth a besoin du PKCS#1. Les installateurs d'avant novembre 2026 écrivaient du PKCS#8.

**Solution :** relancez `./install.sh` : il convertit la clé SAML et ne touche pas au reste de `.env`. Mettez `SIGNUP_HOOK_URI` à vide (l'installateur le remplit) ou à `https://<your domain>/hooks/auth/before-user-created`. Lancez ensuite `casama selfhost up`.

### J'ai relancé l'installateur avec `--domain`, mais l'adresse n'a pas changé

**Cause :** quand `.env` existe, l'installateur le garde. `--domain`, `--local` et `--http-port` ne s'appliquent qu'au premier lancement.

**Solution :** modifiez vous-même les réglages d'adresse dans `.env`. Voir [Base et URL](/self-hosting/configuration#core-and-urls).

### Caddy n'arrive pas à obtenir de certificat

**Symptôme :** le navigateur affiche une erreur TLS ; `casama selfhost logs caddy` affiche des erreurs ACME.

**Cause :** le domaine ne pointe pas encore vers le serveur, ou les ports 80 et 443 ne sont pas joignables depuis Internet.

**Solution :** vérifiez l'enregistrement DNS (`dig +short casama.example.com`) et votre pare-feu, puis lancez `docker compose --env-file .env --env-file images.env restart caddy`. Derrière un autre proxy qui termine le TLS, définissez `CASAMA_SITE=:80` (voir [Derrière un autre proxy](/self-hosting/configuration#behind-another-proxy)).

## Vérifications de santé

### La page racine affiche « Casama is running », mais l'app ne parvient pas à se connecter

**Cause :** ce message signifie que Caddy tourne mais que l'app web n'est pas installée ; il ne répond qu'à la page racine. Les autres chemins montrent le véritable état.

**Solution :** vérifiez l'API directement :

```sh
curl -i https://casama.example.com/readyz
```

`200` avec `"status":"ok"` signifie que l'API et la base de données vont bien. Un `503` avec `"degraded"` signifie que l'API ne peut pas joindre la base de données : consultez `casama selfhost logs db api`. Un `502` avec « Casama isn't ready yet » signifie que Caddy ne peut pas joindre ce service.

## Connexion et e-mail

### Les e-mails de confirmation et de connexion n'arrivent jamais

**Cause :** Supabase Auth n'envoie d'e-mails que par SMTP, et un nouveau serveur n'en a pas. Les nouveaux comptes sont confirmés automatiquement (`EMAIL_AUTOCONFIRM=true`) : les mots de passe fonctionnent donc, mais pas les liens de connexion, les codes ni les réinitialisations de mot de passe envoyés par e-mail.

**Solution :** définissez `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` et `SMTP_ADMIN_EMAIL` (voir [E-mail](/self-hosting/configuration#email)), puis lancez `casama selfhost up`. Cherchez les problèmes d'envoi dans `casama selfhost logs auth`.

### Les liens des e-mails ouvrent une page qui n'existe pas

**Cause :** les anciens fichiers compose construisaient les liens d'Auth sous la forme `<address>/verify`, alors qu'Auth est servi sous `/auth/v1`. Ou bien les liens arrivent sur l'adresse de l'API alors que vous attendiez votre app web.

**Solution :** mettez à jour : le fichier compose fourni envoie maintenant les liens vers `<address>/auth/v1/verify`. Pour que les personnes arrivent sur votre app web après avoir ouvert un lien, définissez `AUTH_SITE_URL` avec son adresse (voir [E-mail](/self-hosting/configuration#email)), puis lancez `casama selfhost up`.

### Les invitations affichent un code au lieu d'envoyer un e-mail

**Cause :** ni SMTP (`SMTP_HOST`) ni Resend (`RESEND_API_KEY`) n'est configuré : Casama ne peut donc pas envoyer d'e-mail.

**Solution :** partagez le code avec la personne, ou définissez les réglages SMTP (ou `RESEND_API_KEY`) et `EMAIL_FROM`, puis redémarrez.

### Toutes les inscriptions sont refusées avec « limité aux adresses e-mail approuvées »

**Cause :** `SIGNUP_ALLOWED_EMAILS` n'inclut pas cette adresse e-mail ni son domaine. Si personne ne peut s'inscrire, `AUTH_HOOK_SECRET` manque ou diffère entre Auth et l'API ; sans secret valide, une liste d'autorisation refuse tout le monde.

**Solution :** vérifiez la liste, ainsi que la présence de `SIGNUP_HOOK_ENABLED=true` et `AUTH_HOOK_SECRET=v1,whsec_...`, puis lancez `casama selfhost up`.

### Personne n'a accès à la console d'administration

**Cause :** le propriétaire de l'instance est le premier compte, sauf si `INSTANCE_ADMIN_EMAILS` est défini. S'il l'est, seules ces adresses e-mail sont propriétaires.

**Solution :** définissez `INSTANCE_ADMIN_EMAILS=you@example.com` et lancez `casama selfhost up`.

## L'app ne peut pas joindre le serveur

### « Connexion impossible » dans l'app ou la CLI

**Cause :** l'app ou la CLI pointe vers la mauvaise adresse, ou le serveur n'est pas joignable depuis cet appareil. Les serveurs `--local` ne répondent que sur la machine où ils tournent ; installez avec `--lan` pour en joindre un depuis d'autres appareils de votre réseau (voir [Y accéder depuis votre réseau local](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Solution :**

1. Dans l'app, appuyez sur **Plus d'options** → la puce **Serveur** (ou **Utiliser un autre serveur**) et vérifiez l'adresse, `https://` compris.
2. Dans la CLI, vérifiez `casama config`, et définissez l'adresse avec `casama config --api-url <address>`.
3. Depuis l'appareil, ouvrez `<address>/healthz` dans un navigateur. La page doit renvoyer `{"status":"ok"}`.

### L'app web sur un autre domaine reçoit des erreurs CORS

**Cause :** en production, l'API n'autorise les appels depuis un navigateur que depuis son adresse publique et les origines de `CORS_ORIGINS`.

**Solution :** ajoutez l'origine de l'app web, par exemple `CORS_ORIGINS=https://app.example.com`, puis lancez `casama selfhost up`. Les apps natives et la CLI n'en ont pas besoin.

### Les liens vers les pages des bots pointent vers `localhost:8790`

**Cause :** les pages sont servies depuis leur propre origine, et `CASAMA_PAGES_URL` vaut par défaut `http://localhost:8790`.

**Solution :** donnez aux pages leur propre domaine avec `CASAMA_PAGES_SITE` et `CASAMA_PAGES_URL` (voir [Base et URL](/self-hosting/configuration#core-and-urls)).

### Les connexions OAuth, le MCP hébergé ou les appels d'agent à agent renvoient une erreur 502 ou l'app web

**Cause :** Caddy ne transmet à l'API que les chemins du matcher `@api` du `Caddyfile` de votre dossier d'installation ; tout le reste va à l'app web. Les anciens Caddyfiles omettaient certains de ces chemins : `/oauth/*` (la cible de redirection des connexions aux apps), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` et `/telephony/*`.

**Solution :** mettez à jour (`casama selfhost update`), ou ajoutez vous-même les chemins manquants au matcher `@api`, par exemple `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Redémarrez ensuite Caddy : `docker compose --env-file .env --env-file images.env restart caddy`.

### Les requêtes non connectées reçoivent « rate_limited » derrière un tunnel

**Cause :** derrière un tunnel sur la même machine (Cloudflare Tunnel, par exemple), chaque requête arrive à Caddy depuis l'adresse du tunnel : tous les appelants non connectés partagent donc une seule limite de débit.

**Solution :** définissez `TRUSTED_CLIENT_IP_HEADER` sur l'en-tête qui porte l'adresse réelle de l'appelant (`cf-connecting-ip` pour Cloudflare), puis lancez `casama selfhost up`.

## Ordinateurs

### Les bots disent qu'ils n'ont pas d'ordinateur

**Cause :** l'API ou le worker ne peut pas joindre le superviseur, ou celui-ci n'est pas configuré. La console d'administration affiche « Sandbox supervisor: Not configured » ou un état défaillant.

**Solution :** consultez `casama selfhost logs supervisor`. Le superviseur refuse de démarrer sans `SUPERVISOR_TOKEN` (16 caractères ou plus), `COMPUTER_TOKEN_SECRET` et `EGRESS_CONTROL_TOKEN` ; relancez `./install.sh` pour ajouter les réglages générés manquants. S'il journalise `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, ajoutez les réglages de ce fournisseur ou retirez `DEFAULT_PROVIDER`.

### Un ordinateur ne démarre pas

**Cause :** les plus courantes :

- L'image d'ordinateur manque. L'installation récupère l'image sans écran ; l'image bureau, seulement avec `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` est défini mais gVisor n'est pas installé ou pas enregistré auprès de Docker.
- L'hôte n'a plus de mémoire ou d'espace disque.

**Solution :**

1. Vérifiez les images : `docker images | grep computer-`. Obtenez l'image bureau avec `./install.sh --with-desktop`.
2. Vérifiez `docker info | grep -i runsc`. S'il manque, définissez `SANDBOX_RUNTIME=` (vide) et lancez `casama selfhost up`, ou installez gVisor.
3. Vérifiez `free -h` et `df -h`, ainsi que les journaux du superviseur.

### « Impossible de joindre l'ordinateur »

**Cause :** l'API répond `503` avec `computer_unavailable` quand elle ne peut pas joindre un ordinateur, par exemple pendant qu'il s'arrête, redémarre ou se réveille, ou quand le superviseur est arrêté. Un ordinateur personnel dont l'app de bureau n'est pas connectée répond plutôt `409` avec `device_offline`.

**Solution :** attendez un instant et réessayez. Si cela se reproduit, consultez `casama selfhost logs supervisor` et `docker ps --filter name=casama-c-`.

### Un ordinateur ne peut pas joindre un site web

**Cause :** le proxy de sortie bloque les adresses privées, de bouclage, link-local, CGNAT et réservées, ainsi que tout ce qui figure dans `EGRESS_BLOCKED_CIDRS`. Le trafic non HTTP (SSH, par exemple) n'a aucune route vers l'extérieur.

**Solution :** consultez `casama selfhost logs egress`, qui journalise chaque connexion refusée. Les services de votre réseau local ne sont volontairement pas joignables depuis les ordinateurs ; `OUTBOUND_ALLOW_CIDRS` ne s'applique qu'à l'API et au worker.

### Les bots ne peuvent pas joindre Ollama ou un autre service de mon réseau

**Cause :** les appels sortants du serveur bloquent les adresses privées, sauf si vous les autorisez. Sous Linux, `host.docker.internal` ne se résout pas par défaut dans les conteneurs.

**Solution :** mettez le réseau dans `OUTBOUND_ALLOW_CIDRS` (par exemple `192.168.1.0/24`), lancez `casama selfhost up`, et utilisez l'adresse de l'hôte sur le réseau local dans l'URL de base de l'identifiant.

### Les serveurs des plugins ne démarrent pas sur l'ordinateur

**Symptôme :** l'installation d'un plugin avec des serveurs locaux (stdio) échoue, ou ses outils n'apparaissent jamais.

**Cause :** les serveurs des plugins tournent dans l'ordinateur du bot, démarrés par `computerd`. Un ordinateur encore sur une image antérieure à votre mise à jour a un `computerd` plus ancien qui ne peut pas les faire tourner. Les templates et snapshots hébergés construits à partir d'images plus anciennes ont le même problème.

**Solution :** lancez `casama selfhost update` pour que les images d'ordinateur correspondent à votre serveur, puis laissez l'ordinateur se mettre en veille et se réveiller, ou redémarrez-le depuis l'app. Pour les fournisseurs hébergés, reconstruisez vos templates ou snapshots à partir des nouvelles images.

### De nombreux anciens conteneurs d'ordinateur tournent encore

**Cause :** le superviseur crée les ordinateurs en dehors de Compose : `casama selfhost down` les laisse donc tourner. Le worker arrête les ordinateurs inactifs au bout de 5 minutes, mais seulement tant qu'il tourne lui-même.

**Solution :** redémarrez la pile avec `casama selfhost up`. Pour les voir : `docker ps --filter name=casama-c-`.

## Vue en direct

### La vue en direct reste sur « connexion en cours »

**Cause :** les spectateurs n'atteignent l'écran de l'ordinateur que via le relais TURN sur le port 3478. Il est généralement bloqué par un pare-feu, ou `TURN_PUBLIC_HOST` nomme un hôte que les spectateurs ne peuvent pas joindre (par exemple `localhost` sur un serveur).

**Solution :**

1. Ouvrez le port 3478, en UDP et TCP, sur le pare-feu du serveur et dans tout groupe de sécurité cloud.
2. Vérifiez que `TURN_PUBLIC_HOST` dans `.env` se résout vers le serveur depuis l'appareil du spectateur.
3. Vérifiez la ligne « Live view relay » de la console d'administration, et `casama selfhost logs turn`.
4. Vérifiez que l'ordinateur utilise l'image bureau.

Les réseaux qui bloquent à la fois l'UDP et le port 3478 ne peuvent pas utiliser la vue en direct : le relais fourni ne sert pas de TLS sur 5349. Pour les fournisseurs hébergés, le relais doit être joignable depuis Internet.

### Loin de chez vous, la vue en direct affiche des captures d'écran

**Cause :** le serveur est sur votre propre ordinateur et vous l'avez joint par son adresse Casama Link. Le relais du serveur se trouve derrière votre routeur : la vidéo en direct loin de chez vous passe donc par un relais chez Casama Cloud, inclus à partir du forfait Plus. Sans lui, vous voyez l'écran environ une fois par seconde.

**Solution :**

1. Lancez `casama selfhost remote status`, ou ouvrez **Réglages → Casama Link**. L'un comme l'autre indique si la vue en direct loin de l'ordinateur est incluse.
2. Si elle est incluse et que vous voyez toujours des captures, redémarrez la pile une fois (`casama selfhost up`), pour que le conteneur `turn` commence à rediriger vers le relais, et cherchez « forwarding port 3479 » dans `casama selfhost logs turn`.
3. L'ordinateur d'un bot qui diffusait déjà est redémarré avec le relais la première fois que quelqu'un regarde à distance. Fermez la vue en direct et rouvrez-la.

## Accès à distance (Casama Link)

Commencez par :

```sh
casama selfhost remote status
```

La commande vérifie le chemin que prend la requête d'un téléphone, en partant du bout : l'enregistrement de votre serveur chez Casama Cloud, le `connector` sur votre ordinateur, et l'adresse telle que le monde extérieur la voit. L'écran Casama Link de l'app affiche la même chose, avec **Vérifier à nouveau**.

### « Create your account on this server first »

**Cause :** l'accès à distance ferme les inscriptions, et tant qu'aucun compte n'existe, la première personne qui s'inscrit possède le serveur.

**Solution :** ouvrez l'app sur l'ordinateur, inscrivez-vous sur votre serveur, puis activez l'accès à distance.

### « The server isn't running »

**Cause :** `remote on` vérifie d'abord les comptes du serveur dans sa base de données, et la pile est arrêtée.

**Solution :** lancez `casama selfhost up`, puis réessayez.

### « This server already has a public address »

**Cause :** le `CASAMA_PUBLIC_URL` du serveur est une adresse en `https://` qui ne désigne pas cette machine : un domaine, ou un tunnel à vous. Les adresses Casama Link sont destinées aux serveurs qui n'en ont pas.

**Solution :** rien à faire pour le joindre. Pour les notifications dans les apps des stores, lancez `casama selfhost remote link`.

### « This Casama Cloud does not give out addresses »

**Cause :** le Casama Cloud auquel le serveur s'associe (`CASAMA_CLOUD_URL`, `--cloud` ou `https://api.casama.ai`) ne gère pas les adresses Casama Link.

**Solution :** vérifiez l'adresse que vous avez passée. Un Casama Cloud que vous faites tourner vous-même a besoin des réglages `CASAMA_LINK_*` listés dans [Réglages utilisés uniquement par Casama Cloud](/self-hosting/configuration#settings-only-casama-cloud-uses).

### « This server's Casama Cloud key can't hold an address »

**Cause :** `CASAMA_CLOUD_KEY` est une clé pour les ordinateurs et crédits cloud, créée dans l'écran Facturation de Casama Cloud. Elle n'a pas la portée `remote_access`.

**Solution :** lancez `casama selfhost remote on --relink` pour obtenir une clé d'association. Elle remplace l'ancienne clé : pour garder aussi les ordinateurs et crédits cloud, utilisez une seule clé avec les quatre portées. Voir [Une clé par serveur](/self-hosting/casama-link-cloud#_2-configure-your-server).

### « That code ran out before it was approved »

**Cause :** un code d'association est valable 15 minutes.

**Solution :** relancez la commande (ou choisissez de nouveau **Utiliser sur votre téléphone**) et approuvez le nouveau code. Seul un propriétaire ou un admin de l'espace de travail Casama Cloud peut l'approuver.

### « Votre forfait connecte 1 serveur »

**Cause :** l'espace de travail Casama Cloud a déjà autant de serveurs associés que son forfait le permet.

**Solution :** retirez de cet espace de travail un serveur que vous n'utilisez plus (**Réglages → Facturation**, puis **Frais par serveur, serveurs Casama Link et clés**, puis **Serveurs liés**), ou associez celui-ci à un autre espace de travail avec `casama selfhost remote on --relink`.

### Le connecteur n'est pas connecté

**Symptôme :** « The address is set up, but this server's connector hasn't reached it yet », ou l'app indique « Ce réseau bloque la connexion. »

**Cause :** le conteneur `connector` joint Cloudflare par le port sortant 7844, en TCP et UDP. Un VPN, un réseau d'entreprise ou un pare-feu strict le bloque souvent.

**Solution :**

1. `casama selfhost logs connector` montre ce qu'il a tenté.
2. Désactivez le VPN, ou autorisez le port sortant 7844, et attendez une minute.
3. Si les journaux indiquent qu'il attend le secret du tunnel, cherchez les lignes `casama link:` dans `casama selfhost logs api`. L'API récupère le secret auprès de Casama Cloud au démarrage et se manifeste toutes les heures.

### « Le connecteur ne tourne pas »

**Cause :** le conteneur `connector` n'existe pas, généralement parce que la pile a été démarrée sans le profil `link`.

**Solution :** démarrez-le avec `casama selfhost up` (qui ajoute le profil tant que l'accès à distance est activé), ou relancez `./install.sh`. Avec Compose seul, ajoutez `--profile link`.

### Le connecteur est connecté, mais l'adresse ne répond pas

**Cause :** une nouvelle adresse peut prendre une minute. Au-delà, c'est généralement Caddy ou l'API qui ne tourne pas.

**Solution :** `casama selfhost status`, puis `casama selfhost logs caddy api`.

### « L'adresse de ce serveur a changé »

**Cause :** Casama Cloud a donné au serveur une autre adresse que celle de son `.env`. Le serveur ne fait pas tourner le tunnel pour une adresse que ses liens de connexion et ses webhooks n'utilisent pas.

**Solution :** relancez `casama selfhost remote on`, pour que la pile soit configurée avec la nouvelle adresse.

### Le téléphone affiche « Votre serveur est hors ligne » ou « Impossible de joindre votre serveur Casama »

**Cause :** « Votre serveur est hors ligne » signifie que Cloudflare a répondu mais pas l'ordinateur derrière l'adresse : il est en veille, éteint ou sans Internet, ou la pile est arrêtée. « Impossible de joindre votre serveur Casama » signifie que rien n'a répondu du tout, souvent parce que le téléphone lui-même est hors ligne.

**Solution :** réveillez l'ordinateur et vérifiez `casama selfhost status`. L'app vérifie de nouveau toutes les 10 secondes et se reconnecte d'elle-même. Sur un Mac, activez **Garder ce Mac éveillé sur secteur** dans l'écran Casama Link.

### L'app sur l'ordinateur m'a déconnecté après l'activation

**Cause :** l'app sur l'ordinateur du serveur doit continuer à utiliser l'adresse locale. Il faut pour cela `CASAMA_LOCAL_URL` dans `.env`, que `casama selfhost remote on` définit.

**Solution :** vérifiez que `CASAMA_LOCAL_URL` est défini (par exemple `http://localhost:8080`) et que le serveur de l'app est cette adresse, et non l'adresse publique.

### Les notifications n'arrivent pas sur le téléphone

**Cause :** seuls les serveurs associés peuvent joindre les apps des stores, et seulement quand le serveur n'a pas sa propre clé Firebase : un `FCM_SERVICE_ACCOUNT` d'un autre projet Firebase ne peut pas les joindre. Un serveur dont Casama Cloud a refusé la clé cesse d'envoyer par ce biais jusqu'au redémarrage du serveur.

**Solution :** consultez l'écran Casama Link : les notifications passent par Casama Cloud quand **Notifications privées** y est proposé. Videz `FCM_SERVICE_ACCOUNT` s'il contient une clé d'un autre projet, lancez `casama selfhost up`, et cherchez les lignes `push relay` dans `casama selfhost logs worker`.

### L'accès à distance a été désactivé par Casama Cloud

**Cause :** le serveur a été retiré de son espace de travail, sa clé a été révoquée, ou l'adresse a été suspendue après un signalement.

**Solution :** `casama selfhost remote status` indique lequel. Retiré ou révoqué : lancez `casama selfhost remote on --relink`. Suspendu : écrivez à `security@casama.ai`.

## Sauvegardes et restaurations

### « age is not installed »

**Solution :** installez age (`apt install age` ou `brew install age`) sur la machine qui lance la sauvegarde ou la restauration.

### « This backup is encrypted; pass --identity with your age key file »

**Solution :** lancez `casama selfhost restore <folder> --identity backup.key` avec la clé privée correspondant à un destinataire pour lequel la sauvegarde a été chiffrée. « age could not decrypt ... (wrong identity?) » signifie que la clé ne correspond pas.

### `pg_restore` affiche de nombreux avertissements pendant une restauration

**Cause :** Supabase possède certains objets de la base de données que `pg_restore --clean` ne peut ni supprimer ni recréer.

**Solution :** aucune : les données sont restaurées. Vérifiez-le en vous connectant une fois la pile redémarrée.

### Après une restauration sur une nouvelle machine, la connexion ou le contenu chiffré échoue

**Cause :** `restore` ne restaure pas `.env`. Une nouvelle installation a généré de nouvelles clés : les jetons, le secret JWT ou `CONTENT_ENCRYPTION_KEY` ne correspondent donc plus aux données.

**Solution :** placez le fichier `env` de la sauvegarde en `.env`, lancez `./install.sh` (il conserve ce fichier), puis restaurez de nouveau. Voir [Restaurer](/self-hosting/operations#restore).

### Les fichiers de la bibliothèque manquent après une restauration

**Cause :** `casama selfhost backup` n'archive pas le volume `library`, et `restore` ne décompresse pas `library.tar.gz` issu du conteneur de sauvegarde planifiée.

**Solution :** extrayez vous-même `library.tar.gz` dans le volume `library`, par exemple avec un conteneur ponctuel qui le monte. Voir [Sauvegarder votre serveur](/self-hosting/operations#back-up-your-server).

### « No install.sh in ... »

**Cause :** les commandes `casama selfhost` ont besoin de votre dossier d'installation. Elles regardent `--dir`, puis `CASAMA_SELFHOST_DIR`, puis le dossier courant.

**Solution :** passez `--dir /path/to/casama` ou définissez `CASAMA_SELFHOST_DIR`.

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Configuration](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
- [Fournisseurs d'ordinateurs](/self-hosting/computers)
- [FAQ](/faq)
