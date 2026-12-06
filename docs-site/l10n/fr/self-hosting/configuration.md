# Configuration

Tous les réglages d'une installation Compose sont dans un seul fichier : `.env`. L'installateur l'écrit au premier lancement, avec des secrets générés et quelques valeurs par défaut. Cette page liste tous les réglages que vous pouvez y mettre, regroupés par thème, avec leur valeur par défaut et leur rôle.

`images.env`, juste à côté, épingle les images de la version que vous utilisez ; l'installateur et les mises à jour l'écrivent. Voir [Base de données et authentification](#database-and-auth) pour les réglages que Compose définit pour vous.

## Modifier un réglage

1. Modifiez `.env`. Mettez un `NAME=value` par ligne. Une valeur vide compte comme non définie.
2. Appliquez-le :

   ```sh
   casama selfhost up
   ```

   Ou, sans la CLI :

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose recrée chaque service dont les réglages ont changé. Tous les services Casama ne lisent leurs réglages qu'au démarrage : chaque modification nécessite donc cette étape. `docker compose restart` ne suffit pas : il redémarre les conteneurs avec leurs anciens réglages.

::: tip Profils facultatifs
`casama selfhost up` ne nomme aucun profil Compose sauf `link`, qu'il ajoute tant que l'accès à distance est activé. Si vous avez modifié un réglage de supervision, de recherche, de PDF de pages ou de sauvegardes, ajoutez le profil : `docker compose ... --profile monitoring up -d`. Docker Compose lit aussi `COMPOSE_PROFILES` dans le fichier env : `COMPOSE_PROFILES=monitoring,web` dans `.env` les garde donc actifs pour chaque commande. Relancer `./install.sh` ajoute de lui-même le profil `backup` si vous avez installé avec `--backups`.
:::

Certains réglages sont lus par le serveur mais pas transmis par le fichier compose fourni. Ils sont listés dans [Réglages avancés](#advanced-settings), avec la façon de les ajouter.

## Base et URL

| Nom                     | Par défaut                         | Rôle                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Défini par l'installateur            | Ce que Caddy sert : un domaine (`casama.example.com`, HTTPS automatique) ou `:80` (HTTP simple, pour `--local` ou derrière un autre proxy).      |
| `CASAMA_PUBLIC_URL`      | Défini par l'installateur            | L'adresse publique, par exemple `https://casama.example.com`. Sert d'adresse à l'API, à l'app et à Supabase, et pour les redirections d'Auth.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | L'adresse de l'app web, quand elle est servie sur son propre hôte (par exemple `https://app.example.com`). Les liens des e-mails et des invitations y mènent, sauf si `CASAMA_OPEN_URL` est défini. |
| `CASAMA_OPEN_URL`        | (vide)                         | Une page qui ouvre les liens dans l'app installée, sinon dans l'app web (Casama Cloud utilise `https://casama.ai/open`). Vide : les liens mènent à l'app web. |
| `HTTP_PORT`              | `80`                            | Port de l'hôte sur lequel Caddy écoute en HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Port de l'hôte sur lequel Caddy écoute en HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Où Caddy sert les pages : un domaine à part (`pages.example.com`, HTTPS automatique) ou un port.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | L'adresse publique des pages, utilisée dans les liens vers les pages des bots. Faites-la correspondre à `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Port de l'hôte que Caddy publie pour les pages.                                                                                                  |
| `CORS_ORIGINS`           | (vide)                         | Origines web supplémentaires, séparées par des virgules, autorisées à appeler l'API depuis un navigateur. L'adresse publique est toujours autorisée.                       |
| `CHROME_EXTENSION_IDS`   | L'id de Casama pour Chrome         | Ids d'extension autorisés à appeler l'API depuis Chrome ou Edge, séparés par des virgules. La valeur par défaut autorise Casama pour Chrome. Ajoutez un id pour autoriser votre propre build. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Permet à Casama pour Firefox d'appeler l'API. Firefox donne à chaque installation sa propre adresse : elle ne peut donc pas être listée par id ; `false` la bloque. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Requêtes par minute sur l'API et les webhooks, par utilisateur connecté, sinon par adresse IP. Les points de terminaison Casama Link en reçoivent dix fois plus. |
| `UPDATE_CHECK_URL`       | (vide : pas de recherche de mises à jour)       | Où la console d'administration cherche les nouvelles versions, au format de l'API « latest release » de GitHub.                                         |
| `CASAMA_IMAGE_SERVER` et les autres `CASAMA_IMAGE_*` | Issus de la version, dans `images.env` | L'image exacte que fait tourner chaque service, épinglée par digest. Les mises à jour les réécrivent. |
| `CASAMA_ENGINE_VERSION`  | Issu de la version, dans `images.env` | La version du moteur que vous utilisez.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Combien de temps une API qui s'arrête laisse finir les requêtes en cours avant de quitter.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Quand un déploiement démarre d'abord la nouvelle API et passe le relais (SIGUSR2), combien de temps l'ancienne continue de porter les appels vocaux et téléphoniques.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Combien de temps un worker qui s'arrête laisse chaque bot finir son étape en cours ; les exécutions se poursuivent sur le worker suivant.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | L'adresse sur laquelle écoutent les ports HTTP, HTTPS et Pages de Caddy. `--behind-proxy` et `--local` définissent `127.0.0.1` ; `--lan` définit `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (vide : `X-Forwarded-For`)    | Un en-tête que votre proxy frontal remplit avec l'adresse de l'appelant, pour les limites de débit des requêtes non connectées. Derrière Cloudflare, `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (vide : valeur par défaut d'Auth)         | Idem pour les limites de connexion par appelant de Supabase Auth. Derrière Cloudflare, `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Préfixe des noms de conteneurs fixes et des conteneurs, réseaux et volumes des ordinateurs des bots. Changez-le pour faire tourner deux piles sur une même machine. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | La page qu'ouvre un QR code de connexion, et qui transmet le code à l'app. Le code est placé après `#` : la page ne le reçoit donc jamais.           |

**Les pages sur leur propre domaine.** Les pages web des bots sont servies depuis une origine séparée : les scripts d'une page ne partagent donc jamais d'origine avec Casama. Sur un serveur public, donnez-leur leur propre nom :

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Faites pointer le DNS de ce nom vers le serveur ; Caddy obtient son certificat automatiquement.

**Changer l'adresse après l'installation.** Relancer l'installateur ne change pas l'adresse. Modifiez ces réglages ensemble, puis lancez `casama selfhost up` :

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Derrière un autre proxy

Si un répartiteur de charge ou un autre reverse proxy termine le TLS :

1. Définissez `CASAMA_SITE=:80` pour que Caddy serve du HTTP simple. `./install.sh --behind-proxy --domain <name>` le fait.
2. Gardez `CASAMA_PUBLIC_URL` sur l'adresse publique en `https://`.
3. Faites pointer votre proxy vers le port HTTP de Caddy (`HTTP_PORT`), mises à niveau WebSocket comprises.
4. Définissez `HTTP_BIND=127.0.0.1` (l'installateur le fait avec `--behind-proxy`). Les ports publiés par Docker contournent le pare-feu de l'hôte : `0.0.0.0` servirait donc du HTTP simple à quiconque peut atteindre l'IP du serveur.
5. Gardez le port 3478 (UDP et TCP) joignable directement pour la vue en direct, et faites pointer `TURN_PUBLIC_HOST` (`--turn-host`) vers un nom qui mène au serveur en DNS seul, sans passer par le proxy HTTP. Le flux reste dans coturn : la plage de relais 49160–49260 n'a donc pas besoin d'être ouverte.
6. Si le proxy est un tunnel sur la même machine (Cloudflare Tunnel, par exemple), chaque requête arrive à Caddy depuis l'adresse du tunnel lui-même. Définissez `TRUSTED_CLIENT_IP_HEADER` sur l'en-tête qui porte l'adresse réelle (`cf-connecting-ip` pour Cloudflare), sinon tous les appelants non connectés partagent une seule limite de débit.

## Licence

| Nom | Par défaut | Rôle |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` dans le fichier compose d'auto-hébergement | Active les vérifications de licence. |
| `CASAMA_INSTANCE_ID` | Généré | Un id aléatoire pour ce serveur. L'installateur l'écrit une fois ; conservez-le. Votre licence y est liée. |
| `CASAMA_LICENSE_KEY` | (vide) | Une clé de licence. L'app de bureau y écrit votre clé personnelle. Une clé définie plus tard dans l'app ou avec `casama selfhost license` est stockée dans la base de données et l'emporte si elle est plus récente. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Où le serveur renouvelle sa licence. |

Voir [Licences](/self-hosting/licenses).

## Secrets générés

L'installateur les génère au premier lancement. Ne les modifiez pas sur un serveur en service, sauf si le tableau indique que c'est sans risque : plusieurs sont inscrits dans la base de données ou liés les uns aux autres.

| Nom                     | Ce que c'est                                                                     | Modifiable sans risque ?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Mot de passe de Postgres et des rôles de service Supabase                           | Non. Postgres garde le mot de passe avec lequel il a démarré la première fois.              |
| `WORKER_DB_PASSWORD`     | Mot de passe de `casama_worker`, le rôle de base de données du worker aux privilèges minimaux       | Oui. Le service `migrate` le redéfinit à chaque démarrage.                |
| `AUTH_HOOK_SECRET`       | Secret partagé du hook d'inscription (`v1,whsec_…`), sur Auth et l'API         | Oui, si vous le changez aux deux endroits et redémarrez Auth et l'API.      |
| `JWT_SECRET`             | Signe les jetons Supabase                                                          | Non. `ANON_KEY` et `SERVICE_ROLE_KEY` sont signés avec.               |
| `ANON_KEY`               | Clé anon de Supabase (un JWT)                                                      | Non                                                                     |
| `SERVICE_ROLE_KEY`       | Clé du rôle de service de Supabase (un JWT)                                              | Non                                                                     |
| `SECRET_KEY_BASE`        | Le secret de Supabase Realtime                                                     | Non                                                                     |
| `REALTIME_ENC_KEY`       | La clé de chiffrement de Supabase Realtime                                             | Non                                                                     |
| `SAML_PRIVATE_KEY`       | La clé de signature SAML de Supabase Auth (RSA, PKCS#1, DER en base64)                     | Non                                                                     |
| `SUPERVISOR_TOKEN`       | Le jeton de l'API et du worker pour le superviseur (16 caractères ou plus)                 | Oui, avec un `casama selfhost up` complet                                   |
| `COMPUTER_TOKEN_SECRET`  | Sert à dériver les jetons propres à chaque ordinateur                                             | Non. Les ordinateurs existants cesseraient de répondre.                            |
| `EGRESS_CONTROL_TOKEN`   | Le jeton du superviseur pour l'API de contrôle du proxy de sortie                      | Oui, avec un `casama selfhost up` complet                                   |
| `INTERNAL_TOKEN`         | Secret partagé pour les points de terminaison internes de l'API (32 caractères ou plus)                | Oui, avec un `casama selfhost up` complet                                   |
| `TURN_SECRET`            | Secret partagé de coturn pour les identifiants de vue en direct de courte durée (16 caractères ou plus)   | Oui, avec un `casama selfhost up` complet                                   |
| `SEARXNG_SECRET`         | Le secret propre à SearXNG (profil search)                                          | Oui, avec un `casama selfhost up` complet                                   |
| `METRICS_TOKEN`          | Jeton bearer pour `/metrics` (16 caractères ou plus)                                   | Oui. Prometheus le prend en compte à son redémarrage.                           |
| `GRAFANA_ADMIN_PASSWORD` | Le mot de passe `admin` de Grafana (profil monitoring)                                | Seulement avant le premier démarrage de Grafana ; ensuite, changez-le dans Grafana.     |

L'installateur génère aussi `CONTENT_ENCRYPTION_KEY`, sauf si vous utilisez AWS KMS. Voir [Clés de chiffrement](#encryption-keys) : elle ne se change pas comme les autres.

## Base de données et authentification

Compose les branche pour l'API et le worker à partir des secrets générés. Ne les définissez vous-même que sur une installation personnalisée.

| Nom                        | Par défaut                       | Rôle                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` ou `worker`. L'API et le worker utilisent la même image.                                                     |
| `PORT`                      | `8787`                        | Le port HTTP de l'API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Mettez `production` en production (Compose le fait).                                                                |
| `DATABASE_URL`              | Obligatoire                      | URL Postgres avec accès complet, pour l'API.                                                                    |
| `WORKER_DATABASE_URL`       | Reprend `DATABASE_URL` à défaut  | L'URL du worker aux privilèges minimaux (`casama_worker`). Compose la construit à partir de `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Obligatoire                      | L'adresse publique de Supabase. Compose utilise `CASAMA_PUBLIC_URL`, car Caddy route `/auth/v1` et compagnie.        |
| `SUPABASE_ANON_KEY`         | Obligatoire                      | Clé anon de Supabase. Les apps la reçoivent du serveur.                                                            |
| `SUPABASE_JWT_SECRET`       | (vide : vérification avec JWKS)     | Le secret HS256 de Supabase. S'il n'est pas défini, les jetons sont vérifiés avec le JWKS du projet.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (vide)                       | Nécessaire pour l'administration du SSO SAML et pour les codes de connexion (scanner pour se connecter).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Comment le serveur joint Supabase lui-même. Compose utilise `http://kong:8000`, car l'adresse publique peut ne pas répondre depuis l'intérieur de la pile. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | L'adresse publique de l'app. Toujours autorisée par CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Le point de départ des liens dans les e-mails, invitations et partages, quand une page doit les transmettre à l'app installée (D-326). Compose utilise `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | L'origine de la requête          | L'adresse publique de l'API, utilisée dans les redirections OAuth, les webhooks d'appels téléphoniques et la vue en direct.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Adresse publique des pages. Compose la définit à partir de `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (non défini : pages non servies)     | Port sur lequel le processus de l'API sert les pages. Compose utilise `8790` à l'intérieur de la pile.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Comment le worker joint les points de terminaison internes de l'API.                                                           |
| `INTERNAL_TOKEN`            | Dérivé de `DATABASE_URL`   | Secret partagé pour les points de terminaison internes. Définissez toujours une valeur aléatoire ; en production, le serveur affiche un avertissement s'il n'y en a pas.  |
| `SERVER_ALARM_TOKEN`        | (non défini : route désactivée)            | Jeton bearer pour `POST /hooks/server-alarm` : le script de supervision d'un hôte s'en sert pour lever une alerte destinée au propriétaire.      |
| `SUPERVISOR_URL`            | (non défini : pas d'ordinateurs)         | L'adresse du superviseur de sandbox. Compose utilise `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (non défini)                       | Jeton pour le superviseur.                                                                                      |

## PDF des pages

**Exporter en PDF** sur une page l'imprime avec Chromium sans écran. Chromium ne peut pas garder sa propre sandbox dans un conteneur normal : il tourne donc dans un conteneur à part (Gotenberg, environ 500 Mo) qui ne détient aucun secret et se trouve sur un réseau privé où il n'y a que l'API : pas d'Internet, pas de base de données. Les pages sont imprimées à partir de ce que l'API envoie ; les URL externes et les autres fichiers sont bloqués.

1. Ajoutez `pdf` à `COMPOSE_PROFILES` dans `.env` (ou passez `--profile pdf`).
2. Définissez `PDF_RENDERER_URL=http://pdf:3000` dans le même fichier.
3. Lancez `docker compose --env-file .env --env-file images.env up -d`.

| Nom               | Par défaut                 | Rôle                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (vide : export PDF désactivé) | L'adresse du conteneur annexe PDF. Compose : `http://pdf:3000`. |

### Les fichiers PDF et Word créés par les bots

Les bots créent des fichiers PDF et Word à partir de texte directement dans le worker, sans conteneur annexe ni ordinateur. L'image du serveur inclut Noto Sans CJK pour le chinois, le japonais et le coréen : il n'y a donc rien à configurer. Si vous faites tourner le worker hors de l'image, installez Noto Sans CJK (`NotoSansCJK-Regular.ttc` et `NotoSansCJK-Bold.ttc`) et faites pointer `CJK_FONT_DIR` vers leur dossier. Sans elles, les PDF dans ces langues sont refusés avec un message clair ; tout le reste fonctionne.

| Nom           | Par défaut                          | Rôle                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Dossier contenant les collections Noto Sans CJK.      |

## Liens d'invitation

Les liens d'invitation sont de la forme `<PUBLIC_APP_URL>/join/<token>`. Si l'app web tourne, elle affiche l'invitation ; sinon, Caddy envoie `/join/*` vers une petite page de l'API avec **Ouvrir dans Casama**. Pour que les liens ouvrent directement les apps installées, publiez les fichiers de liens d'app :

| Nom                  | Par défaut            | Rôle                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (vide : pas de fichier)   | Ids de l'app iOS (`TEAMID.ai.casama.app`, séparés par des virgules) pour `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Package Android pour `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (vide : pas de fichier)   | Empreintes SHA-256 des certificats de signature Android, séparées par des virgules.                       |
| `APP_STORE_URL`       | (vide)            | Page App Store vers laquelle pointe la page d'invitation.                                                      |
| `PLAY_STORE_URL`      | (vide)            | Page Google Play vers laquelle pointe la page d'invitation.                                                    |

Les apps ne prennent en charge que les liens d'un domaine intégré à l'app : sur votre propre domaine, les liens ouvrent donc la page d'invitation, dont le bouton **Ouvrir dans Casama** ouvre l'app et la dirige vers votre serveur.

## E-mail

Supabase Auth envoie les liens de connexion, les confirmations et les réinitialisations de mot de passe par SMTP. Casama envoie les invitations par le même serveur SMTP, ou par Resend quand `RESEND_API_KEY` est défini. L'e-mail est facultatif : sans lui, les personnes se connectent avec un mot de passe et les invitations renvoient un code à partager.

| Nom                | Par défaut                        | Rôle                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (vide : Auth n'envoie aucun e-mail)   | Votre serveur SMTP.                                                                                     |
| `SMTP_PORT`         | `587`                          | Port SMTP. `465` utilise TLS dès le départ ; les autres ports nécessitent STARTTLS.                                  |
| `SMTP_USER`         | (vide)                        | Nom d'utilisateur SMTP.                                                                                       |
| `SMTP_PASS`         | (vide)                        | Mot de passe SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (vide)                        | L'adresse d'expédition des e-mails d'Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Confirme les nouveaux comptes sans e-mail. Mettez `false` une fois que SMTP fonctionne.                                   |
| `RESEND_API_KEY`    | (vide)                        | Clé Resend pour les e-mails d'invitation, utilisée à la place de SMTP. Sans l'un ni l'autre, une invitation renvoie un code à partager.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Expéditeur des e-mails propres à Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (vide)              | Clé Resend utilisée en secours pour les e-mails propres à Casama quand le serveur SMTP ou `RESEND_API_KEY` échoue. Les e-mails d'Auth n'ont pas de secours. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Expéditeur pour le secours. Son domaine doit être vérifié dans Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Où mènent les liens des e-mails d'Auth quand l'app n'a pas demandé de destination. Mettez-y l'adresse de votre app web.  |
| `EMAIL_TEMPLATE_*`  | Les modèles aux couleurs de Casama     | URL des modèles d'e-mail d'Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Remplacez-en un pour utiliser le vôtre. |

Les liens des e-mails d'Auth mènent à `<CASAMA_PUBLIC_URL>/auth/v1/verify`, que Caddy transmet à Auth.

Pour activer la confirmation par e-mail et les liens de connexion :

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Inscriptions et listes d'autorisation

| Nom                     | Par défaut                          | Rôle                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (vide : le premier compte)       | Adresses e-mail des propriétaires de l'instance, séparées par des virgules ; ils ont accès à la console d'administration.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` désactive les nouvelles inscriptions dans Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (vide : tout le monde)                  | Seuls ces e-mails ou domaines peuvent s'inscrire, séparés par des virgules : `ana@example.com,@example.org` (`example.org` fonctionne aussi pour un domaine).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (l'installateur met `true`) | `true` fait appeler le hook d'inscription de Casama par Supabase Auth. Nécessaire pour la liste d'autorisation ; il réserve aussi les places de la licence à l'inscription. |
| `SIGNUP_WAITLIST`        | `auto`                           | La liste d'attente et le filtre sur invitation de Casama Cloud. `auto` signifie uniquement là où la facturation est activée, c'est-à-dire sur Casama Cloud. Un serveur auto-hébergé n'y touche pas et rien ne change. Vos propres réglages sont `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` et `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Où les apps et les refus d'inscription envoient les personnes pour rejoindre la liste d'attente ou saisir un code. Utilisé uniquement là où la liste d'attente existe.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | Le plafond de dépenses quotidien fixé sur la clé OpenRouter de Casama Cloud, reproduit ici. Le lot quotidien de la liste d'attente saute un jour après une journée qui a dépassé 60 % de ce plafond. Utilisé uniquement là où la liste d'attente existe. |
| `AUTH_HOOK_SECRET`       | (vide)                          | Le secret de signature du hook, `v1,whsec_<base64>`. Partagé par Auth et l'API.                                                              |
| `SIGNUP_HOOK_URI`        | Défini par l'installateur             | Où Auth appelle le hook : `http://host.docker.internal:8787/hooks/auth/before-user-created`, l'API sur le réseau Docker privé `signup-hook`, pour toute installation (les serveurs antérieurs à ce réseau utilisaient `https://<domain>/hooks/auth/before-user-created` ; `selfhost update` les migre). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | URL de redirection acceptées par Supabase Auth après la connexion, séparées par des virgules. Gardez la valeur par défaut pour les apps : iPhone, Mac et Android reviennent sur `casama://`, Windows et Linux sur un écouteur sur `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SSO SAML dans Supabase Auth. Les espaces de travail enregistrent leur fournisseur d'identité via l'API (nécessite une licence professionnelle qui l'inclut).                    |
| `ABUSE_CONTROLS`         | `auto` (désactivé en auto-hébergement)    | `auto`, `on` ou `off`. Preuves à l'inscription, e-mail vérifié avant le démarrage des ordinateurs et suspension en cas d'abus du trafic sortant. Conçu pour Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` fait refuser par le proxy de sortie le trafic e-mail et de minage de cryptomonnaie venant des ordinateurs, et le fait signaler.                                          |

Pour limiter les inscriptions à votre équipe :

1. Générez un secret :

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Ajoutez à `.env` :

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Lancez `casama selfhost up`.

La liste d'autorisation s'applique à toutes les méthodes de connexion, Google et Apple comprises. Les autres personnes voient « limited to approved email addresses ». Une liste d'autorisation sans secret de hook refuse toutes les inscriptions au lieu d'autoriser tout le monde.

::: warning
`SIGNUP_HOOK_URI` doit être vide, une adresse `https://` ou l'adresse `http://host.docker.internal:8787/…` de l'installateur. Toute autre adresse en `http://` simple empêche Supabase Auth de démarrer, même avec le hook désactivé.
:::

## Connexion avec Apple et Google

L'écran de connexion propose **Continuer avec Apple** et **Continuer avec Google**. Sur un nouveau serveur, les deux sont désactivés : les personnes se connectent par e-mail tant que vous ne les avez pas configurés. Ce sont les comptes que les personnes utilisent pour entrer dans Casama. Un client Google pour Gmail, Agenda et Drive se configure à part, sous [Intégrations](#integrations) plus bas.

| Nom                     | Par défaut | Rôle                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` active Continuer avec Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (vide) | Séparés par des virgules. D'abord le Services ID, puis l'id de l'app `ai.casama.app`. Le premier sert au parcours dans le navigateur. L'id de l'app sert à la fenêtre système sur iPhone et Mac.           |
| `APPLE_AUTH_SECRET`      | (vide) | Le secret client d'Apple, un jeton signé. Il expire au bout de six mois au plus. Créez-en un nouveau à partir de la même clé avant cette date, sinon la connexion dans le navigateur commence à échouer.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` active Continuer avec Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (vide) | L'id du client web dans Google Cloud. Pour que votre propre build de l'app utilise la fenêtre de connexion Google sur iPhone et Mac, ajoutez son id de client iOS après une virgule.           |
| `GOOGLE_AUTH_SECRET`     | (vide) | Le secret de ce client.                                                                                                                                                 |

Apple et Google renvoient tous deux les personnes vers `https://<your domain>/auth/v1/callback`. Enregistrez exactement cette adresse. Chez Apple, c'est l'URL de retour du Services ID. Chez Google, c'est une URI de redirection autorisée du client web. Si Apple et Google atteignent Auth sous un autre nom que `CASAMA_PUBLIC_URL`, mettez cette adresse complète dans `AUTH_CALLBACK_URL`.

1. Dans le compte Apple Developer, activez Sign in with Apple pour l'id d'app `ai.casama.app`. Créez un Services ID et une clé. Mettez le Services ID en premier dans `APPLE_AUTH_CLIENT_IDS`, puis `ai.casama.app`.
2. Dans Google Cloud, créez un client OAuth web (pas un client iOS ou Android) et copiez son id et son secret.
3. Ajoutez les valeurs à `.env` et lancez `casama selfhost up`.

Apple demande aux apps qui proposent Sign in with Apple de révoquer les jetons Apple d'une personne quand elle supprime son compte. Donnez au serveur la même clé Sign in with Apple et il s'en charge : l'app transmet ce qu'Apple a renvoyé à la connexion, et la suppression du compte le révoque auprès d'Apple.

| Nom                       | Par défaut                | Rôle                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (vide)                | La clé Sign in with Apple : le contenu du fichier `.p8`, ou un chemin. |
| `APPLE_SIGNIN_KEY_ID`      | (vide)                | L'id de la clé.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (vide)                | L'id de votre équipe Apple.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | L'id d'app avec lequel la fenêtre système se connecte.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | Le Services ID qu'utilise la connexion dans le navigateur.                       |

## Clés d'accès

Les personnes peuvent se connecter avec une clé d'accès (Face ID, une empreinte digitale ou le verrouillage de l'écran) une fois qu'elles en ont ajouté une dans Réglages → Clés d'accès. Sur votre propre serveur, cela fonctionne dans le navigateur, sous votre domaine. Les apps de l'App Store et de Google Play sont liées à `casama.ai` : elles masquent donc les clés d'accès quand elles sont connectées à un autre serveur.

| Nom                 | Par défaut               | Rôle                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` active les clés d'accès.                                                               |
| `PASSKEY_RP_ID`      | (vide)               | Votre domaine sans `https://`, par exemple `casama.example.com`. Obligatoire quand elles sont activées.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Adresses depuis lesquelles l'app web est servie, séparées par des virgules, s'il y en a d'autres que l'adresse publique. |

Une clé d'accès appartient à son domaine. Si vous changez `PASSKEY_RP_ID` plus tard, chacun devra ajouter la sienne à nouveau.

iPhone et Mac utilisent la fenêtre système d'Apple : il leur faut donc `ai.casama.app` dans la liste des ids de client. Android, Windows, Linux et le web ouvrent le navigateur, et c'est à cela que sert le secret. Gardez `casama://app/login-callback` (Android) et `http://127.0.0.1:*/auth/callback` (Windows et Linux) dans `ADDITIONAL_REDIRECT_URLS`. Si l'app web est servie depuis une autre adresse, ajoutez aussi cette adresse.

## Modèles et AI Gateway

Les personnes ajoutent leurs propres clés de modèle dans l'app (Réglages → Clés de modèle) ou avec `casama credential add`. N'importe quel point de terminaison compatible OpenAI fonctionne, y compris un Ollama local. Ces réglages changent les valeurs par défaut de tout le serveur.

| Nom                        | Par défaut            | Rôle                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Modèle par défaut des nouveaux bots sur OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Modèle par défaut des nouveaux bots sur OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` ou `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Les bots qui ont plus d'outils que ce nombre chargent les autres à la demande. `0` le désactive.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (activé)        | `auto`, `on` ou `off`. Permet aux personnes d'utiliser leur abonnement ChatGPT au lieu d'une clé API. Chaque abonnement ne sert que son propriétaire. `auto` est activé sauf si la facturation est activée. Voir [Connecter un abonnement ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Combien d'exécutions un worker traite en même temps. Voir [Montée en charge](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Combien de ces exécutions un espace de travail peut avoir en cours en même temps ; ses autres exécutions attendent leur tour. `0` désactive la limite. |
| `AI_GATEWAY_URL`            | (vide)            | Fait passer les appels aux modèles par Cloudflare AI Gateway : `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (vide)            | Jeton pour une passerelle authentifiée, envoyé en tant que `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (vide)            | Une clé Google AI pour tout le serveur : les appels en direct dans les espaces de travail qui n'ont pas leur propre clé Gemini ou OpenAI l'utilisent. C'est vous qui payez Google pour ces appels. |
| `LIVE_CALL_RELAY`           | `on`               | `on` ou `off`. Avec la facturation activée, les appels en direct payés avec des crédits passent par l'API (`PUBLIC_API_URL`), qui facture ce que Gemini indique plutôt que ce que l'app indique. Sans facturation, ou avec `off`, l'app parle directement à Gemini. |

Avec `AI_GATEWAY_URL` défini, les appels pour les clés OpenAI, Anthropic, Google, xAI et OpenRouter passent par la passerelle, pour le cache, les journaux et les limites de débit. Un identifiant qui a sa propre URL de base la garde.

**Modèles locaux.** Pour utiliser Ollama sur le serveur, autorisez le serveur à le joindre avec [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress), puis ajoutez-le comme identifiant compatible OpenAI, avec l'adresse que le conteneur du worker peut atteindre. Sur Docker Desktop, c'est `host.docker.internal` :

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

Sous Linux, utilisez plutôt l'adresse de l'hôte sur le réseau local (par exemple `http://192.168.1.20:11434/v1`).

Ajoutez `--embedding-model embeddinggemma` (après `ollama pull embeddinggemma`) pour que la recherche dans la mémoire tourne aussi en local, et `--vision-model <name>` pour un modèle qui lit les images mais n'est pas reconnu par son nom. [Modèles locaux](/guide/bots#local-models) donne les détails.

## Stockage d'objets

Les dossiers personnels des ordinateurs sont archivés dans le stockage d'objets quand ils se mettent en veille, et les points de contrôle y sont aussi conservés. Par défaut, le superviseur les stocke sur le volume Docker `objects`, qui ne demande rien de plus sur un seul hôte.

Pour un stockage compatible S3 (SeaweedFS du profil `s3`, Cloudflare R2, AWS S3 et d'autres), le superviseur lit ces réglages :

| Nom                    | Par défaut                | Rôle                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (système de fichiers)           | `s3` pour utiliser un stockage compatible S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Dossier du stockage sur système de fichiers.                                     |
| `S3_BUCKET`             | Obligatoire avec `s3`     | Nom du bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Point de terminaison, par exemple `http://casama-s3:8333` ou `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (vide)                | Région, par exemple `auto` pour R2.                                   |
| `S3_ACCESS_KEY_ID`      | (vide)                | Clé d'accès. Le profil `s3` crée aussi l'utilisateur SeaweedFS avec elle.  |
| `S3_SECRET_ACCESS_KEY`  | (vide)                | Clé secrète.                                                          |
| `S3_PREFIX`             | (vide)                | Préfixe des clés dans le bucket.                                        |
| `S3_CREATE_BUCKET`      | (désactivé)                  | `true` crée le bucket au démarrage.                                  |

::: warning Le fichier compose fourni ne les transmet pas au superviseur
Seuls `S3_ACCESS_KEY_ID` et `S3_SECRET_ACCESS_KEY` arrivent au service `s3`. Pour passer le superviseur sur S3, ajoutez les réglages à `environment:` du service `supervisor` dans le fichier compose, comme indiqué dans [Réglages avancés](#advanced-settings). Changer de stockage ne déplace pas les archives existantes : faites-le donc avant que des ordinateurs se soient mis en veille, ou copiez vous-même le contenu du volume `objects` dans le bucket.
:::

Avec SeaweedFS sur le même hôte :

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Puis démarrez-le avec le profil :

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` n'archive que le volume `objects`. Avec S3, sauvegardez le bucket avec les outils de votre fournisseur de stockage.

### Les fichiers de la Bibliothèque

L'API et le worker gèrent un second stockage : les fichiers que les bots remettent dans leurs réponses, que la Bibliothèque conserve avec leurs versions, ainsi que les images, vidéos et sons des conversations. Par défaut, c'est le volume Docker `library`, monté sur `/data/library`. Pour le mettre plutôt dans un stockage compatible S3, définissez ces réglages dans `.env` ; Compose les transmet à l'API et au worker :

| Nom                            | Par défaut         | Rôle                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (système de fichiers)    | `s3` pour utiliser un stockage compatible S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Dossier du stockage sur système de fichiers.                   |
| `LIBRARY_S3_BUCKET`             | Obligatoire avec `s3` | Nom du bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Point de terminaison, par exemple une adresse R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Région.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (vide)         | Clé d'accès.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (vide)         | Clé secrète.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Préfixe des clés dans le bucket.                      |

Le conteneur `backup` planifié inclut le volume `library` (`library.tar.gz`). `casama selfhost backup` ne l'inclut pas ; voir [Sauvegarder votre serveur](/self-hosting/operations#back-up-your-server).

## Ordinateurs et sandbox

Ces réglages vont au superviseur. Les fournisseurs hébergés et leurs réglages sont sur [Fournisseurs d'ordinateurs](/self-hosting/computers).

| Nom                 | Par défaut                 | Rôle                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Mémoire de chaque nouvel ordinateur, en Mo. Le swap est plafonné à la même quantité. L'API compte aussi cette quantité pour un ordinateur dont la taille n'est pas enregistrée. |
| `COMPUTER_HOST_MEMORY_GB` | Défini par l'installateur | Mémoire que tous les ordinateurs hébergés peuvent utiliser ensemble, en Go. Un démarrage au-delà attend avec `capacity_full`. L'installateur met la mémoire de la machine moins 4 Go (au moins 2). `0` signifie aucune limite. Voir [Capacité du serveur](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (désactivé)               | Combien d'ordinateurs sans écran déjà démarrés garder en attente, pour qu'un nouvel ordinateur démarre aussitôt. Fournisseur Docker uniquement.         |
| `SANDBOX_RUNTIME`    | Défini par l'installateur    | Le runtime Docker des ordinateurs : `runsc` pour gVisor, ou vide pour celui de Docker par défaut.                                 |

## Réseau et trafic sortant

| Nom                    | Par défaut           | Rôle                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (vide)           | Réseaux privés que l'API et le worker peuvent appeler, en CIDR séparés par des virgules, par exemple `192.168.1.0/24`. Sinon, tout ce qui est privé est bloqué.     |
| `TURN_PUBLIC_HOST`      | Défini par l'installateur | Le nom d'hôte que les spectateurs utilisent pour joindre le relais TURN. Le domaine, `localhost` avec `--local`, ou l'adresse sur le réseau local avec `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Port de l'hôte sur lequel le relais TURN est publié, et port communiqué aux spectateurs. « Exécuter Casama sur cet ordinateur » le déplace quand le 3478 est pris.              |
| `TURN_BIND`             | `0.0.0.0`         | L'adresse sur laquelle écoute le port TURN. `--local` définit `127.0.0.1` ; `--lan` définit `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` couvre les appels que le serveur fait pour les bots et les personnes : points de terminaison de modèles comme Ollama, gestionnaires de mots de passe comme Vaultwarden, connexions, serveurs MCP et backends de mémoire. Cela ne change pas ce que les ordinateurs peuvent atteindre. Le proxy de sortie bloque toujours, pour les ordinateurs, les adresses privées, de bouclage, link-local (métadonnées cloud), CGNAT, multicast et réservées.

## Appels vocaux et téléphoniques

Les appels des bots vers d'autres numéros via le compte Twilio d'un espace de travail sont développés mais désactivés pour l'instant. Pour les essayer, définissez `PHONE_CALLS=true` sur le serveur (les bots reçoivent l'outil `voice.call`) et construisez l'app avec `--dart-define=PHONE_CALLS=true` (les admins voient **Réglages de l'espace de travail** → **Appels téléphoniques**). Il faut une adresse publique en `https://`, car Twilio rappelle `PUBLIC_API_URL` (Compose la définit sur `CASAMA_PUBLIC_URL`).

Pour faire sonner les iPhone lors des appels via PushKit, et pour actualiser les widgets iPhone et Mac dès que quelque chose change, le serveur a besoin d'une clé de jeton APNs pour le bundle de l'app :

| Nom            | Par défaut   | Rôle                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (vide)   | La clé de jeton APNs : le contenu du fichier `.p8`.     |
| `APNS_KEY_ID`   | (vide)   | L'id de la clé.                                      |
| `APNS_TEAM_ID`  | (vide)   | L'id de votre équipe Apple.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | Le topic de push VoIP de l'app.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | Le bundle id de l'app. Les push des widgets vont vers `<bundle id>.push-type.widgets`. |

Sans clé, un serveur associé à Casama Cloud envoie les push d'actualisation des widgets via le relais de Casama Cloud, comme ses autres notifications. Le push indique seulement que quelque chose a changé : le widget récupère ensuite ce qu'il affiche depuis votre serveur. Sans association ni clé, les widgets iPhone et Mac s'actualisent quand même à leur propre rythme ; les widgets Android s'actualisent via `FCM_SERVICE_ACCOUNT`.

Les apps pour montre (Apple Watch et Wear OS) joignent votre serveur avec une clé à elles et sont connectées via l'app du téléphone, car une montre ne peut pas connaître l'adresse de votre serveur. Leurs push passent par le même relais. Voir [Casama sur Apple Watch](/guide/apple-watch).

## Notifications push

| Nom                   | Par défaut   | Rôle                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (vide)   | Un JSON de compte de service Firebase, sur une seule ligne, pour le projet Firebase avec lequel les apps sont construites. Non défini : pas de push. |
| `FCM_SENDER_ID`        | (vide)   | Le numéro de ce projet Firebase (son sender id). Casama pour Chrome s'inscrit aux push avec ce numéro ; s'il n'est pas défini, l'extension vérifie toutes les minutes tant que Chrome est ouvert. |

Les push n'atteignent que les apps construites avec le même projet Firebase que le compte de service. Sans push, la boîte de réception de l'app affiche quand même toutes les notifications.

Les apps de l'App Store et de Google Play sont construites avec le projet Firebase de Casama : votre propre clé ne peut donc pas les atteindre. Associez plutôt le serveur à Casama Cloud : tant que `FCM_SERVICE_ACCOUNT` est vide, ses notifications et sonneries d'appel passent par là, gratuitement. Utilisez `casama selfhost remote on` pour un serveur sur votre propre ordinateur, ou `casama selfhost remote link` pour un serveur avec son propre domaine. Avec **Notifications privées** activé, elles ne contiennent aucun texte. Voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access#notifications).

## Intégrations

| Nom                          | Par défaut   | Rôle                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (vide)   | Votre client OAuth Google, pour les connexions Gmail, Agenda et Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (vide)   | Son secret.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (vide)   | Votre client OAuth Zoho, pour l'app Zoho à connexion unique (Mail, CRM, Desk, Books). Voir [Connexions](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (vide)   | Son secret.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (vide)   | Clients OAuth pour les apps qui ne prennent pas en charge l'enregistrement automatique, en JSON par id d'app : `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (vide)   | Une clé Composio pour tout le serveur. Les apps dont la connexion nécessite un client que le serveur n'a pas (GitHub, Slack, Asana, les apps Google sans client Google, et d'autres) proposent alors **Se connecter via Composio**. L'onglet Services de la console d'administration permet de revenir aux comptes des personnes elles-mêmes. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Où les éditeurs renvoient les personnes après la connexion à une app. Ne le changez que si les éditeurs doivent utiliser une autre adresse.                                 |
| `SEARXNG_URL`                 | (vide)   | Une instance SearXNG pour la recherche web dans les espaces de travail sans leur propre clé de recherche (Brave Search, Tavily, Parallel ou Serper). Gratuit : `./install.sh --search` en lance une (`http://searxng:8080`). Ses réglages doivent autoriser les résultats en JSON. Elle est toujours essayée en dernier. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | La recherche web propre au serveur pour les espaces de travail sans clé, dans l'ordre d'essai ; le suivant répond quand l'un échoue ou ne trouve rien. Noms : `parallel`, `serper`, `deepseek`, `searxng`. Un fournisseur sans sa clé est ignoré. Les réponses sont conservées 6 heures par espace de travail. |
| `PARALLEL_API_KEY`            | (vide)   | La clé [Parallel](https://parallel.ai) Search du serveur (1 $ pour 1 000 recherches). C'est le serveur qui paie ; l'utilisation affiche le coût de chaque recherche. |
| `SERPER_API_KEY`              | (vide)   | La clé [Serper](https://serper.dev) du serveur, pour les résultats Google (1 $ pour 1 000 recherches). |
| `DEEPSEEK_SEARCH_API_KEY`     | (vide)   | Une clé API DeepSeek pour l'API Search de DeepSeek (0,75 $ pour 1 000). Utilisée seulement quand `deepseek` figure dans `SEARCH_PROVIDER_ORDER` : les recherches vont alors vers les serveurs de DeepSeek en Chine. |
| `UNSPLASH_ACCESS_KEY`         | (vide)   | Recherche de photos de fond d'écran dans Apparence. Sans elle, l'app propose ses propres motifs et photos.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | La galerie ouverte de thèmes, palettes de couleurs, fonds d'écran, compétences, apps, bots de départ, idées de routines et plugins vérifiés. Mettez `off` pour la désactiver ; un fork peut pointer ici vers la sienne. Quand elle est inaccessible, les apparences, compétences, apps et bots intégrés restent disponibles. |
| `GITHUB_API_TOKEN`            | (vide)                     | Un jeton GitHub pour récupérer des plugins, packs et compétences sur GitHub. Sans jeton, GitHub autorise 60 appels d'API par heure au serveur (Casama lit les fichiers publics depuis raw.githubusercontent.com : une récupération coûte donc quelques appels) ; avec un jeton, 5 000. Un jeton fine-grained avec les dépôts publics (en lecture seule) suffit. Le secret `GITHUB_TOKEN` propre à un espace de travail continue d'ouvrir ses dépôts privés. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (vide)                     | Jeton de bot obtenu auprès de @BotFather pour un bot Telegram partagé par tout le serveur (connexion et inscription en un geste depuis Telegram). Voir [Apps de messagerie](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (vide)                  | Secret aléatoire (16 caractères ou plus) qui vérifie les appels du webhook Telegram pour le bot hébergé. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (vide) | Une app Discord partagée par tout le serveur : les personnes se connectent une fois avec Discord, puis écrivent au bot en message privé ou utilisent `/ask`. À définir sur l'API et le worker ; le worker garde une connexion Gateway. Voir [Apps de messagerie](/guide/chat-apps#casama-s-discord-bot) et `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (vide)                  | Une invitation vers votre serveur Discord, proposée quand le bot ne peut pas ouvrir de message privé avec une personne qui ne partage aucun serveur avec lui. |
| `EMAIL_SIGNUP_NAME`           | (vide)                     | Partie locale (par exemple `get`) sur votre domaine de messagerie hébergé, pour démarrer et discuter par e-mail. Voir [Écrire à Casama par e-mail](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Nombre maximal d'e-mails de configuration ou de connexion envoyés par jour depuis l'adresse `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (vide)                     | Jeton d'accès de Page Facebook pour un bot Messenger partagé par tout le serveur, sur `/hooks/messenger/hosted`. Voir [Casama dans Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (vide)                     | Secret de l'app Meta qui vérifie `X-Hub-Signature-256` sur les webhooks Messenger hébergés. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (vide)                   | Jeton de vérification aléatoire (16 caractères ou plus) pour la poignée de main du webhook de Meta sur `/hooks/messenger/hosted`. |

Les cartes géographiques dans le chat utilisent des clés intégrées à l'app au moment du build, pas des réglages du serveur ; voir [Cartes géographiques](/develop/contributing#map-cards).

Enregistrez `https://casama.example.com/oauth/callback` comme URI de redirection dans chaque app OAuth. Voir [Connexions](/guide/connections).

### Galerie

Les réglages de la galerie au-delà de `GALLERY_URL`. Les valeurs par défaut conviennent à presque tous les serveurs.

| Nom                   | Par défaut                                    | Rôle |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Indique si la galerie doit être signée. `required` : le serveur ne fait confiance qu'à un catalogue dont le `manifest.sig` est valide avec la clé publique, et affiche sinon la galerie comme indisponible. `optional` : il vérifie la signature quand le catalogue en a une (une signature invalide la rend quand même indisponible). `off` : jamais vérifiée. Sans clé publique, c'est désactivé. |
| `GALLERY_PUBLIC_KEY`   | (vide)                                    | La clé publique Ed25519 du catalogue, en base64 des 32 octets bruts. Vide : la clé de Casama pour le `GALLERY_URL` par défaut, aucune pour toute autre adresse. Définissez-la quand vous signez votre propre catalogue (`GALLERY_SIGNING_KEY` dans sa CI). |
| `GALLERY_SOURCES`      | (vide)                                    | D'autres catalogues à côté du principal, séparés par des virgules : `url`, `name=url` ou `name=url#<base64 public key>`. Leurs éléments apparaissent avec des ids comme `team:weekly-review`. Chaque dossier est organisé comme celui de la galerie et vérifié avec le même `node gallery/check.mjs`. Si l'un est inaccessible, seuls ses éléments manquent. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | D'où viennent les chiffres « Utilisé par 120 personnes » sur les éléments de la galerie. Ce sont des comptes publics et agrégés de Casama (rien n'est affiché en dessous de 10 personnes). `off` les masque. Les installations de votre serveur ne sont envoyées nulle part. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Où **Proposer à la galerie** ouvre les pull requests (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (vide)                                    | Un jeton GitHub capable de pousser des branches et d'ouvrir des pull requests sur ce dépôt. Vide : **Proposer à la galerie** est désactivé sur ce serveur. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Casama Cloud uniquement (facturation activée) : des crédits pour les personnes dont l'élément proposé atteint un certain nombre d'utilisateurs actifs, en JSON (utilisateurs actifs → crédits). Chaque élément rapporte chaque palier une seule fois. `off` désactive les récompenses. Seules comptent les personnes ayant un e-mail confirmé, un compte d'au moins 7 jours et une exécution réussie avec l'élément (l'auteur de l'élément ne compte jamais), et un même contributeur reçoit au plus 110 $ par mois civil (UTC) ; le reste est enregistré et versé le mois suivant. |

Un serveur hors ligne peut lire une copie locale : faites pointer `GALLERY_URL` vers un dossier que vous servez, créé avec `casama gallery mirror <dir>`, qui vérifie la signature pendant le téléchargement.

## Facturation

La facturation concerne Casama Cloud. Le fichier compose fourni définit `BILLING_ENABLED=false` pour l'API et le worker : il n'y a donc ni forfaits Cloud, ni paywall, ni limites de crédits, et aucun des réglages de paiement ne s'applique. Ce que votre serveur permet vient de sa [licence](/self-hosting/licenses). Les réglages dont la valeur `auto` suit la facturation gardent leur comportement auto-hébergé : `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` et `REFERRALS` restent désactivés, et `CHATGPT_SIGN_IN` reste activé.

Les forfaits gratuits et les codes cadeaux (`scripts/comps.sh`, les routes `/v1/admin/comps`) font aussi partie de la facturation : ils sont désactivés tant que le propriétaire de l'instance ne les active pas, et un serveur sans facturation n'a rien à offrir. `COMP_LINK_BASE` (par défaut `https://casama.ai/g`) est la destination du lien d'un nouveau code cadeau.

Le temps d'ordinateur est enregistré à ce qu'il coûte à celui qui le fait tourner : E2B et Daytona à leurs prix publiés, Docker à une part du serveur. Changez les prix avec `COMPUTER_RATES`, en JSON par fournisseur (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), en USD par heure de vCPU et par Go-heure : `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Les tarifs enregistrés dans les tables de coûts de la console d'administration l'emportent sur `COMPUTER_RATES` (voir plus bas).

### Modèles, prix et listes dans la console d'administration

Le propriétaire de l'instance peut les modifier dans la console d'administration sans nouvelle version ni redémarrage (D-373, D-374). Chacun s'ouvre en JSON, avec les valeurs intégrées à côté pour les copier ; l'enregistrement vérifie chaque ligne et refuse toute la valeur avec la liste de ce qui ne va pas, et chaque processus prend en compte une valeur enregistrée en moins d'une minute. Une valeur vide signifie la valeur intégrée. Une ligne qu'un serveur plus récent ou plus ancien ne sait pas lire est ignorée, et la valeur intégrée la remplace.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Où | Quoi | L'emporte sur |
| --- | --- | --- |
| Services > Model catalog (catalogue de modèles) | Modèles par défaut, petits, de test et mis en avant par fournisseur ; lignes de prix et de capacités (un id exact, ou une regex `pattern`) ; prix des images pour les modèles OpenRouter. Les prix sont en USD par million de jetons (par image pour les prix d'images) et refusent les valeurs au-delà de 1 000 $ (5 $ par image). | Les lignes dans le code. Les prix indiqués par la liste de prix en direct d'un fournisseur l'emportent toujours sur une ligne ; `DEFAULT_MODEL_OPENROUTER` et `DEFAULT_MODEL_OPENAI` l'emportent toujours sur le modèle par défaut du catalogue. |
| Pricing > Cost tables (tables de coûts) | Voix (transcription à la minute, synthèse vocale Gemini aux mille caractères, Gemini Live à la minute), prix des jetons Gemini Live, tarifs des ordinateurs par fournisseur, médias (une image, la vidéo à la seconde) ; et les extensions de domaine en vente et les plafonds d'achat (3 le premier mois d'un espace de travail, 10 par mois ensuite). | Les valeurs dans le code ; `COMPUTER_RATES` pour les ordinateurs et `CASAMA_DOMAINS_TLDS` pour les extensions (les deux servent quand rien n'est enregistré). Enregistrez `"domain_tlds": null` pour y revenir. |
| Services > Browser guard sites (sites du garde de navigation) | Hôtes ajoutés aux catégories du garde, désactivées par défaut : `banking`, `health`, `passwords`, `government`. | Rien : ils ne font qu'ajouter. Les listes dans le code sont toujours vérifiées, et les personnes peuvent toujours réactiver une catégorie. L'extension Chrome les lit depuis `GET /v1/browser-guard` une fois par heure. |
| Services > Call limits (limites des appels) | Appels en direct et sonneries des bots (D-426) : `silence_seconds` (60 ; 20–900) avant qu'un appel silencieux raccroche, `heartbeat_seconds` (15 ; 5–60), `abandoned_seconds` (60 ; 60–900) avant que le serveur mette fin à un appel dont l'app n'envoie plus de signaux de vie, `max_call_minutes` (60 ; 5–240), `warning_seconds` (60 ; 15–300) avant une limite, quand le bot prévient la personne, `ring_daily_cap` (3 ; 0–20, 0 signifie que les bots ne sonnent jamais), le nombre de sonneries qu'une personne reçoit par jour, `ring_cooldown_minutes` (30 ; 0–1440) avant qu'un bot fasse de nouveau sonner la même personne. Aussi `GET`/`PUT /v1/admin/call-limits` avec `{"limits": {...}}`. | Les valeurs par défaut dans le code. Les valeurs hors plage sont refusées à l'enregistrement ; le signal de vie est limité à un tiers au plus de `abandoned_seconds`, et l'avertissement à la moitié au plus de l'appel le plus long. Les apps prennent la limite de silence et le signal de vie au prochain appel qu'elles lancent. |

Changer un prix change ce que coûte l'utilisation à partir de ce moment, pas ce qui a déjà été facturé. Les fournisseurs de l'écran des clés de modèle (lesquels sont proposés pour le chat et lesquels comme autres clés, dans quel ordre, avec quelle indication) viennent du `/v1/config` du serveur sous la forme `key_providers` ; les apps plus anciennes gardent leur propre liste.

Les prompts des points réguliers et de la configuration ne sont pas dans la console d'administration : c'est du contenu de la galerie, modifié par pull request vérifiée, avec le texte intégré comme solution de repli. Voir [Format des fiches de la galerie](/develop/gallery-format#prompts).

### Réglages utilisés uniquement par Casama Cloud

Le serveur les lit, et le fichier compose transmet la plupart d'entre eux, mais ils n'ont d'effet qu'avec `BILLING_ENABLED=true`. Laissez-les vides sur votre propre serveur.

| Noms | À quoi ils servent |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Les paiements sur le web, et dans l'App Store et Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Les crédits du parrainage |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners : codes créateur et commissions (actif avec la facturation ; Tolt pour les versements) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Contrôles anti-abus à l'inscription |
| `CASAMA_LINK_CLOUD` | Fournir Casama Link à d'autres serveurs (activé par défaut quand la facturation est activée) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | Vers où vont les appels aux modèles et les ordinateurs des serveurs associés, et ce qu'ils coûtent |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Quels fournisseurs OpenRouter servent les appels sur `CLOUD_MODEL_UPSTREAM_KEY`. Un même modèle est vendu par de nombreux fournisseurs à des prix parfois plusieurs fois plus élevés les uns que les autres, et chacun garde son propre cache de prompts. `price` (par défaut) essaie d'abord le moins cher, `throughput` et `latency` classent par vitesse, et `off` laisse OpenRouter répartir lui-même entre les fournisseurs. `CLOUD_MODEL_PROVIDERS` est une liste de tags de fournisseurs, séparés par des virgules, à essayer avant les autres, dans l'ordre (par exemple `wafer,deepinfra/fp8`). La clé OpenRouter propre à un espace de travail n'est pas concernée |
| `CLOUD_MODEL_CHAT_SORT` | Un autre tri (`price`, `throughput` ou `latency`) pour les étapes de modèle des conversations qu'une personne attend. Dans notre test, `throughput` a répondu environ 2,4 fois plus vite pour environ 3 fois le prix. Les routines, les points réguliers et le travail en arrière-plan gardent `CLOUD_MODEL_PROVIDER_SORT`. Non défini par défaut : les conversations utilisent aussi ce tri |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Les précisions auxquelles OpenRouter peut servir ces étapes de conversation. Non défini, cela exclut les hébergeurs en 4 et 6 bits (int4, fp4, mxfp4, nvfp4, fp6), dont nous n'avons pas testé les appels d'outils, et garde les hébergeurs qui ne le précisent pas. Une liste séparée par des virgules (par exemple `fp8,bf16`) remplace ce choix ; `off` autorise tout. Les routines et le travail en arrière-plan ne sont pas concernés |
| `CLOUD_MODEL_SMART` | Un modèle plus puissant pour un seul appel quand une exécution est bloquée : la même étape a échoué deux fois de suite, ou deux étapes de suite ont dû être confiées à la personne. L'exécution revient ensuite à son propre modèle. Seules les exécutions sur la clé OpenRouter partagée du serveur avec le modèle par défaut l'utilisent, jamais la clé propre d'un espace de travail ni un modèle choisi. Le modèle doit être autorisé sur cette clé OpenRouter (une clé avec une liste de modèles autorisés le refuse, et l'appel revient au modèle propre de l'exécution). Non défini par défaut : désactivé |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | La zone et le compte Cloudflare qui détiennent les adresses et tunnels des serveurs associés |
| `CASAMA_LINK_SIGN_IN_URL` | Où un admin d'espace de travail approuve un code d'association (par défaut `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Suppression des tunnels des serveurs qui ont cessé de se manifester (`off`, `dry-run` ou `on` ; au bout de 14 jours) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Quand les propriétaires de l'instance sont prévenus du nombre de tunnels et d'enregistrements DNS (700 tunnels, 200 enregistrements) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | Le relais pour la vue en direct loin de l'ordinateur (le service TURN de Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Revente de données payante via Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Aide et support : où vont les messages envoyés depuis l'app (par défaut support@casama.ai, envoyés avec vos réglages d'e-mail) et l'assistant de support gratuit, qui tourne sur `CLOUD_MODEL_UPSTREAM_KEY` (modèle, plafond de dépenses quotidien de 10 $, 60 messages par personne et par jour, documentation qu'il actualise) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | L'aide Casama sur les pages web publiques, pour les visiteurs non connectés : elle répond à partir de la documentation et ne voit aucun compte. En production, elle ne tourne qu'avec des clés Cloudflare Turnstile : elle est donc désactivée tant que vous ne les définissez pas. Sa propre clé de modèle (sinon `CLOUD_MODEL_UPSTREAM_KEY`), son modèle, son plafond de dépenses quotidien (5 $), le nombre de messages qu'une adresse de visiteur peut envoyer par jour (20) et les pages autorisées à l'appeler |
| `ABUSE_INBOX` | Où sont envoyés par e-mail les signalements faits dans l'app (par défaut abuse@casama.ai) ; ils apparaissent aussi dans Admin console > Reports |
| `WEB_RISK_API_KEY` | Une clé API Google Cloud avec l'API Web Risk activée. Les pages et sites publics sont alors aussi vérifiés avec les listes de logiciels malveillants et d'hameçonnage de Google quand ils sont nouveaux ou modifiés, puis chaque semaine ; une page listée est suspendue (« This page is under review ») jusqu'à ce que vous l'approuviez ou la retiriez dans Admin console > Reports. Gratuit pour les 100 000 premières vérifications par mois (puis 0,50 $ pour 1 000) ; le worker s'arrête à 95 000 par mois. Non défini : seule la vérification d'hameçonnage intégrée tourne (un champ de mot de passe ou de carte sur une page de moins de 7 jours, ou le nom d'une grande marque avec un mot de connexion dans le titre d'une page) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Les e-mails sur les forfaits et les achats (fin d'essai, échec de paiement, fin de forfait, crédits bas) et une courte série de bienvenue. Les e-mails de bienvenue et de conseils ne partent que si `EMAIL_POSTAL_ADDRESS` est défini, et chacun a un lien de désinscription en un clic |

## Casama Link

Casama Link relie votre serveur à un espace de travail Casama Cloud. Voir la [présentation de Casama Link](/guide/casama-link).

| Nom                | Par défaut   | Rôle                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (vide)   | L'adresse de Casama Cloud : `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (vide)   | La clé Casama Link du serveur (`kcc_...`). Vide : Casama Link est désactivé. Le serveur l'enregistre une fois dans son Vault, puis la lit depuis là. |

Les modèles Casama Cloud n'ont pas besoin de ces deux réglages. **Réglages → Modèles → Casama Cloud** (ou `casama selfhost cloud-models on`) enregistre lui-même la clé dans le Vault et ne redémarre jamais le serveur. Sans `CASAMA_CLOUD_URL`, le serveur utilise `CASAMA_LICENSE_SERVER` (`https://api.casama.ai` par défaut) comme adresse de Casama Cloud.

Avec les deux définis :

- les notifications passent par Casama Cloud quand la clé peut les envoyer et que `FCM_SERVICE_ACCOUNT` est vide ;
- le fournisseur d'ordinateurs `casama-cloud` est disponible, si la clé a la portée `computers` ;
- un espace de travail peut ajouter une clé de modèle OpenRouter dont l'URL de base est `<cloud>/link/v1/models` et dont la clé est la clé Casama Link, si la clé a la portée `models`.

Voir [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud).

**Accès à distance.** `casama selfhost remote on` (ou **Utiliser sur votre téléphone** dans l'app de bureau) écrit les réglages ci-dessous en plus des deux précédents, et change l'adresse et les réglages d'inscription. Ne les définissez pas à la main ; voir [Ce qui est défini](/self-hosting/remote-access#what-gets-set).

| Nom                     | Par défaut   | Rôle                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on` : le serveur garde une adresse publique via Casama Link, le conteneur `connector` tourne (profil Compose `link`) et le conteneur `turn` redirige vers le relais de Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (vide)   | L'id de ce serveur chez Casama Cloud. Le même id reçoit la même adresse.    |
| `CASAMA_LOCAL_URL`       | (vide)   | L'adresse sur l'ordinateur du serveur lui-même, que sa propre app continue d'utiliser. |
| `SIGNUP_INVITED_ONLY`    | (vide)   | `true` : seule une adresse e-mail avec une invitation en attente à un espace de travail peut créer un compte. Nécessite le hook d'inscription. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Vers où le conteneur `turn` redirige les ordinateurs des bots pour la vue en direct loin de l'ordinateur. Cela doit correspondre au relais de Casama Cloud. |

Compose définit aussi, pour l'API, `CASAMA_LINK_TOKEN_FILE` (`/link/token`, où l'API garde le secret du connecteur sur le volume `link`) et `CONNECTOR_URL` (`http://connector:2000`, la vérification de disponibilité du connecteur).

## Sites et noms de domaine

Un site est une page mise en ligne à sa propre adresse (voir [Sites et noms de domaine](/guide/sites-and-domains)). Les sites sont servis par le port des pages (`PAGES_PORT`, 8790 dans Compose), le même processus qui sert `PAGES_URL`, choisi selon le nom d'hôte de la requête.

Les adresses de sites sont désactivées tant que vous n'avez pas défini de domaine pour les sites :

1. Choisissez un domaine réservé aux sites, jamais le domaine de votre app ou de votre API : un site qui s'y trouverait pourrait lire les cookies de l'app. Par exemple `sites.example.com`, ou un domaine à part entière.
2. Faites pointer un enregistrement générique vers le port des pages : `*.sites.example.com` et `sites.example.com` vers le serveur (ou vers votre tunnel ou proxy qui les transmet au port 8790), avec un certificat wildcard. Derrière Cloudflare Tunnel, une seule règle d'entrée générique vers `http://api:8790` couvre toutes les adresses.
3. Définissez `CASAMA_SITES_ZONE=sites.example.com` et redémarrez l'API.

| Nom                | Par défaut            | Rôle                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (vide : sites désactivés) | Le domaine des sites. Chaque site reçoit `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (vide)     | L'adresse vers laquelle les personnes font pointer un domaine nu (`example.com`) quand elles connectent leur propre nom de domaine. |
| `CASAMA_SITES_SERVER_IPV6` | (vide)     | Idem pour l'IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward` : l'enregistrement d'un domaine nu pointe vers le serveur, et le domaine est redirigé vers `www`. `aname` : l'hébergeur DNS de la personne aplatit un CNAME sur le domaine nu (ALIAS/ANAME), et le domaine nu est servi directement. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare et Google | Résolveurs DNS-over-HTTPS utilisés pour vérifier les enregistrements d'un domaine connecté, séparés par des virgules. |

Les noms `www`, `mail`, `api` et les autres noms réservés au serveur ne peuvent pas être pris par un site ; pas plus que les noms qui commencent par `d-` suivi de 16 caractères, réservés aux domaines connectés.

### Noms de domaine connectés

Les personnes peuvent mettre un site sur leur propre nom de domaine dès que votre serveur peut créer des certificats pour n'importe quel nom d'hôte. Choisissez une option :

- **Votre propre frontal** (`CASAMA_SITES_OWN_EDGE=true`) : le Caddy de la pile crée un certificat la première fois qu'un nom est ouvert, après avoir interrogé l'API (`http://api:8787/internal/tls-ask`), qui ne dit oui que pour une adresse de site active ou un hôte de domaine dont elle a la preuve. Le même réglage active le site générique de Caddy (`sites-edge-true.caddy`) : il sert donc aussi les adresses de votre domaine de sites. Les ports 80 et 443 doivent arriver directement à Caddy, pas via un tunnel. Les personnes ajoutent un enregistrement `A`/`AAAA` vers `CASAMA_SITES_SERVER_IPV4`/`IPV6` (ou un CNAME vers votre hôte de pages) et un enregistrement `TXT` qui prouve que le domaine leur appartient.
- **Cloudflare for SaaS** (les trois réglages `CASAMA_SITES_CF_*`) : Cloudflare crée les certificats pour les noms d'hôte personnalisés sur la zone de votre domaine de sites, et vous continuez d'utiliser un tunnel.

| Nom                      | Par défaut   | Rôle                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true` : votre propre Caddy crée les certificats (TLS à la demande).        |
| `CASAMA_SITES_CF_ZONE_ID` | (vide)   | La zone Cloudflare du domaine des sites, avec Cloudflare for SaaS activé.      |
| `CASAMA_SITES_CF_API_TOKEN` | (vide) | Un jeton avec la permission SSL and Certificates: Edit sur cette zone uniquement.            |
| `CASAMA_SITES_CF_API_URL` | L'API de Cloudflare | Uniquement pour les tests.                                                 |

Sans l'un ni l'autre, **Utiliser votre propre nom de domaine** n'est pas proposé. L'achat de noms de domaine via Casama est réservé à Casama Cloud et reste désactivé sur les serveurs auto-hébergés, sauf si vous configurez un compte chez un registrar (voir `docs/DOMAINS-RUNBOOK.md` dans le dépôt).

## Télémétrie et observabilité

| Nom                           | Par défaut                                   | Rôle                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` envoie des comptes anonymes une fois par semaine (voir plus bas).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Où va la télémétrie.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry si `SENTRY_DSN` est défini, sinon PostHog si `POSTHOG_API_KEY` est défini, sinon rien), `sentry`, `posthog` ou `none`. |
| `SENTRY_DSN`                   | (vide)                                   | Un DSN au protocole Sentry : sentry.io, Sentry auto-hébergé ou GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (vide)                                   | Clé de projet PostHog pour les rapports d'erreurs (et pour l'analyse produit quand `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` envoie les événements produit et les résumés quotidiens à vos outils d'analyse : PostHog, Google Analytics 4 ou les deux (Casama Cloud l'active). Nécessite les clés d'au moins l'un des deux. Les personnes et espaces de travail qui ont refusé sont exclus. |
| `ANALYTICS_PROVIDERS`          | (chaque fournisseur qui a ses clés)                | Quels fournisseurs reçoivent les événements produit : `posthog`, `ga4`, `posthog,ga4` ou `none`. Laissez vide pour utiliser chaque fournisseur dont les clés sont définies. |
| `GA4_MEASUREMENT_ID`           | (vide)                                   | Google Analytics 4 (gratuit) : l'id de mesure (`G-…`) d'un flux de données web pour les événements du serveur.                       |
| `GA4_API_SECRET`               | (vide)                                   | Un secret d'API Measurement Protocol pour ce flux (Admin → Flux de données → le flux → Codes secrets des API Measurement Protocol). |
| `GA4_PROPERTY_ID`              | (vide)                                   | Facultatif. L'id numérique de la propriété GA4 : avec le réglage ci-dessous, un compte purgé est aussi supprimé de GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (vide)                                   | La clé JSON d'un compte de service Google avec le rôle Éditeur sur cette propriété, pour ces suppressions.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | Le tag `environment` sur les événements d'analyse et d'erreur : `production`, `staging` ou `development`.                       |
| `INTERNAL_EMAILS`              | (vide)                                   | Adresses e-mail de vos propres comptes et de vos comptes de test, séparées par des virgules. Leurs événements sont marqués comme internes (`is_internal` dans PostHog, `traffic_type=internal` dans Google Analytics) pour que vous puissiez les exclure. Les adresses ne sont jamais envoyées à ces services. |
| `INTERNAL_EMAIL_DOMAINS`       | (vide)                                   | Idem, pour des domaines entiers (`example.com`). La correspondance ne tient pas compte de la casse.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (vide)                                   | Facultatif. Une clé API personnelle PostHog avec la portée d'écriture sur les personnes : quand un compte est purgé, sa personne et ses événements PostHog sont aussi supprimés. |
| `POSTHOG_PROJECT_ID`           | (vide)                                   | Le projet PostHog auquel appartient la clé ci-dessus.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | L'adresse de l'app PostHog pour la suppression des personnes (l'adresse de votre région ou de votre instance auto-hébergée).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | L'adresse d'ingestion de PostHog, pour une autre région ou un PostHog auto-hébergé.                                               |
| `LOG_LEVEL`                    | `info`                                    | Le niveau de détail des journaux de l'API et du worker : `debug`, `info`, `warn` ou `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (vide)                                   | Envoie les traces à un collecteur OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (vide)                                   | Adresse de Langfuse. Avec les trois réglages Langfuse, les exécutions envoient des traces LLM (les espaces de travail peuvent refuser).                   |
| `LANGFUSE_PUBLIC_KEY`          | (vide)                                   | Clé publique Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (vide)                                   | Clé secrète Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Généré                                 | Jeton bearer pour les métriques Prometheus sur `/metrics`. Sans lui, `/metrics` est désactivé en production.                     |

**La télémétrie** est désactivée tant que vous ne l'activez pas. Avec `TELEMETRY=on`, le worker envoie une fois par semaine un id d'instance aléatoire, la version de Casama et deux nombres : les bots et les utilisateurs actifs ces 7 derniers jours. Rien d'autre : ni noms, ni e-mails, ni contenu, ni clés, ni adresses.

**L'analyse produit** ne va que là où vous la dirigez. Chaque fournisseur s'active quand ses clés sont définies ; `ANALYTICS_PROVIDERS` choisit parmi eux en une ligne (par exemple `ga4` pour n'utiliser que Google Analytics, ou `none` pour tous les arrêter en gardant les clés). GA4 ne reçoit que les événements liés à une personne : les événements au niveau de l'espace de travail et les résumés quotidiens restent chez PostHog. Les apps que vous construisez vous-même n'envoient de données d'analyse que si leur `client/config/telemetry.json` nomme un fournisseur (voir le README du client).

**Les rapports d'erreurs** sont nettoyés avant de partir : corps de requêtes, en-têtes, cookies et utilisateurs sont retirés, et les valeurs qui ressemblent à des secrets ainsi que les e-mails sont masqués. Les apps que vous construisez vous-même peuvent aussi envoyer leurs rapports à votre propre Firebase Crashlytics avec `CRASHLYTICS_ENABLED=true` dans `client/config/telemetry.json` (iOS, Android et macOS) ; cela suit le bouton « Partager les données d'utilisation » de l'app.

### Quel outil de rapports de plantage tourne

Une app ne fait tourner qu'un outil de rapports de plantage à la fois (D-417) : Sentry, Firebase Crashlytics ou le suivi d'erreurs de PostHog, ou aucun. Deux en même temps se disputeraient les signaux de plantage natifs et répartiraient un même plantage sur deux tableaux de bord. Le build de vos apps décide de ce qu'elles peuvent faire tourner : Sentry nécessite `SENTRY_DSN`, PostHog nécessite `POSTHOG_API_KEY`, Crashlytics nécessite `CRASHLYTICS_ENABLED=true` et un projet Firebase et ne tourne que sur iOS, Android et macOS, et `ERROR_REPORTING=none` les exclut tous.

Vous pouvez changer celui qui tourne sans nouveau build, depuis les réglages d'app à distance dans Admin → App settings ([Réglages d'app à distance](/self-hosting/operations#remote-app-settings)) :

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Les clés sont `default` et les plateformes `ios`, `android`, `macos`, `windows`, `linux` et `web` ; les valeurs sont `sentry`, `crashlytics`, `posthog` ou `none`. À chaque lancement, avant le démarrage de tout outil de rapports, l'app choisit :

1. la valeur de cette plateforme, sinon `default`, d'après les réglages enregistrés lors de sa dernière vérification ;
2. si elle n'est pas définie, ou si le build ne peut pas la faire tourner sur cette plateforme, le `ERROR_REPORTING` propre au build (`auto` signifie Sentry s'il y a un DSN, sinon PostHog s'il y a une clé) ;
3. si le build ne peut pas non plus le faire tourner, aucun.

`none` désactive toujours les rapports de plantage. Un changement atteint une app en moins d'une demi-heure et prend effet à son prochain démarrage ; les apps qui ne connaissent pas ce réglage l'ignorent. Le bouton « Partager les données d'utilisation » désactive toujours l'outil choisi. L'analyse produit de PostHog ne dépend pas de ce réglage. Les builds officiels envoient les symboles de plantage à chaque outil de rapports pour lequel ils sont configurés (scripts/upload-symbols.sh) : un changement ne rend donc jamais les plantages illisibles. Les informations de support (Réglages → Aide) indiquent l'outil utilisé.

## Sauvegardes et alertes

Ils sont lus par les profils facultatifs `backup` et `monitoring`, pas par le serveur. Ils sont expliqués dans Exploitation.

| Nom | Rôle |
| --- | --- |
| `CASAMA_BACKUPS` | `on` si vous avez installé avec `--backups`, pour que relancer l'installateur garde le profil `backup`. |
| `BACKUP_*` | Où et quand le conteneur `backup` envoie les sauvegardes. Voir [Sauvegardes hors site](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Où Alertmanager envoie les alertes par e-mail, avec les réglages SMTP ci-dessus. Voir [Alertes](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Lu par `casama selfhost backup` depuis votre shell, pas depuis `.env` : les destinataires age pour `--encrypt`. |

## Stockage des secrets

Les secrets nommés des bots sont par défaut dans Supabase Vault, dans votre base de données. Un admin de l'espace de travail peut plutôt les garder dans Infisical, dans les réglages de l'espace de travail → **Où les secrets sont conservés**, avec l'id client et le secret d'une identité machine. Il n'y a pas de réglage serveur pour cela. Les autres identifiants de Casama (clés de modèle, jetons de connexion) restent dans Vault dans tous les cas.

## Clés de chiffrement

Le chiffrement au repos scelle dans Postgres le contenu des messages, les événements d'exécution, les souvenirs, les résumés, le texte des tickets, les pages et les connaissances. Il est désactivé par défaut et ce sont les propriétaires de chaque espace de travail qui l'activent, une fois que le serveur a une clé.

| Nom                               | Par défaut         | Rôle                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (générée)     | La clé du serveur qui enveloppe les clés des espaces de travail : 32 octets, en base64. `install.sh` en crée une sauf si KMS est configuré ; sauvegardez-la. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (vide)         | Les anciennes clés pendant une rotation, séparées par des virgules.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (vide)         | Utiliser plutôt AWS KMS : l'id ou l'ARN de la clé.                                                                       |
| `CONTENT_KMS_REGION`               | (vide)         | La région de la clé KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (vide)         | Identifiants AWS pour KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (vide)         | Identifiants AWS pour KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (vide)         | Jeton de session facultatif pour des identifiants temporaires.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (désactivé)    | `on` ne stocke les données de santé que pour les espaces de travail où le chiffrement au repos est activé.                                         |

::: danger Sauvegarder la clé
Sans la clé, le contenu chiffré est illisible. Gardez-en une copie ailleurs que sur le serveur.
:::

**Renouveler la clé du serveur :**

1. Générez une nouvelle clé avec `openssl rand -base64 32`.
2. Déplacez la valeur actuelle dans `CONTENT_ENCRYPTION_KEY_PREVIOUS` et mettez la nouvelle clé dans `CONTENT_ENCRYPTION_KEY`.
3. Lancez `casama selfhost up`.
4. Attendez au moins une heure. La maintenance horaire du worker ré-enveloppe chaque clé d'espace de travail qui utilise encore l'ancienne clé du serveur. Les propriétaires peuvent aussi renouveler la clé de leur espace de travail tout de suite dans les réglages de l'espace de travail.
5. Retirez `CONTENT_ENCRYPTION_KEY_PREVIOUS` et relancez `casama selfhost up`.

La rotation ré-enveloppe les clés des espaces de travail et les clés « À propos de vous » des personnes ; elle ne réécrit pas les lignes. La recherche ne peut pas regarder à l'intérieur du texte scellé : la recherche dans la mémoire et les connaissances n'utilise que les embeddings, qui restent non chiffrés.

**Si la base de données a fuité :** renouveler la clé du serveur ne suffit pas, car une copie de la base de données associée à l'ancienne clé du serveur ouvre toujours les anciennes clés de données. Remplacez aussi les clés de données :

1. Renouvelez la clé du serveur comme ci-dessus.
2. En tant que propriétaire de l'instance, appelez `POST /v1/admin/encryption/replace-keys`. Cela remplace la clé de données de chaque espace de travail et la clé « À propos de vous » de chaque personne. Le propriétaire d'un espace de travail peut faire de même pour un seul espace de travail avec `POST /v1/orgs/{id}/encryption/replace-key`.
3. Le worker rechiffre chaque ligne avec les nouvelles clés en arrière-plan, à raison de 500 lignes par colonne et par minute. Les lignes sont déchiffrées et rechiffrées dans le serveur, jamais dans Postgres, et restent lisibles normalement pendant tout ce temps. L'état du chiffrement de l'espace de travail affiche `rekeying: true` jusqu'à la fin.
4. Une ancienne clé est supprimée 15 minutes après le déplacement de sa dernière ligne, dès que plus rien dans la base de données ne contient de valeur chiffrée avec elle.

Le contenu de la copie qui a fuité reste lisible pour qui la détient ; remplacer les clés protège tout à partir de ce moment.

## Transfert d'audit et fonctions entreprise

L'authentification unique SAML, l'export du journal d'audit et le transfert du journal d'audit nécessitent une licence professionnelle qui les inclut (les licences annuelles ajoutent l'authentification unique et le transfert d'audit). La clé va dans `CASAMA_LICENSE_KEY` ou se saisit dans l'app ; voir [Licences](/self-hosting/licenses). Voir [Transfert du journal d'audit](/self-hosting/operations#audit-log-forwarding).

## Confidentialité et conservation

| Nom                           | Par défaut   | Rôle                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Nombre de jours entre une demande de suppression de compte et la purge (de 0 à 30).                                            |

Les comptes supprimés sont purgés avec les espaces de travail dont ils sont seuls propriétaires et les snapshots de leurs ordinateurs. Les événements d'exécution sont conservés selon le réglage de conservation de chaque espace de travail (180 jours par défaut). Voir [Confidentialité](/guide/privacy).

## Réglages avancés

Le serveur et le superviseur les lisent, mais le fichier compose fourni ne les transmet pas. Ajoutez-les à `environment:` du service dans le fichier compose de votre dossier d'installation. Une mise à jour remplace ce fichier : notez donc vos modifications. L'API et le worker partagent le bloc `x-casama` en haut du fichier :

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Définissez ensuite la valeur dans `.env` et lancez `casama selfhost up`. Une mise à jour remplace le fichier compose : réappliquez donc votre modification ensuite.

**API et worker :**

| Nom                       | Par défaut             | Rôle                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Les machines des personnes elles-mêmes comme ordinateurs des bots, via l'application compagnon de bureau.                         |
| `EMBEDDINGS`               | `auto`              | `auto` calcule les embeddings des souvenirs avec la clé OpenAI de l'espace de travail s'il en a une ; `none` n'utilise que la recherche plein texte. |
| `AI_GATEWAY_PROVIDERS`     | (tous)               | Limiter AI Gateway à certains fournisseurs, séparés par des virgules : `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (vide)             | Un lien vers un visualiseur de traces contenant `{trace_id}`, affiché dans la chronologie des exécutions.                          |
| `TURN_TLS_PORT`            | (vide)             | Propose aussi une adresse `turns:` sur ce port. Le relais fourni ne sert pas de TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (celui d'AWS)             | Un point de terminaison KMS personnalisé, par exemple un point de terminaison VPC.                                            |
| `MODEL_PRICES_URL`         | La liste des modèles d'OpenRouter | Où le worker lit les prix des modèles une fois par jour, pour le coût affiché sur les exécutions et les budgets. `off` n'utilise que la table intégrée. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | Le modèle Gemini Live pour les appels en direct (utilisé quand un espace de travail a une clé Google AI).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Quand un appel en direct est élagué : dès que la conversation dépasse le seuil de déclenchement, ses tours les plus anciens sont retirés jusqu'à ce qu'il ne reste que la cible. Une conversation à deux représente environ 1 500 jetons par minute : les valeurs par défaut élaguent donc après environ cinq minutes de conversation et gardent les deux dernières. Gemini Live facture chaque tour pour tout l'appel jusque-là : des valeurs plus basses rendent donc les longs appels moins chers, et des valeurs plus hautes permettent au bot de se souvenir d'une plus grande partie de l'appel. Les instructions et les outils du bot ne sont pas comptés ; ils accompagnent chaque tour dans tous les cas. Les deux doivent valoir au moins `1000`, et la cible doit être inférieure au seuil de déclenchement. |
| `PDF_CHROMIUM_PATH`        | (vide : export PDF désactivé) | Un binaire Chromium dans l'image de l'API elle-même, utilisé quand `PDF_RENDERER_URL` est vide. Chromium ne peut pas garder sa sandbox dans un conteneur normal : préférez donc [le conteneur annexe](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (vide)             | Le secret de signature d'un abonnement webhook Composio vers `<PUBLIC_API_URL>/hooks/composio`. Avec lui, les nouveaux e-mails et les changements d'agenda dans les apps connectées via Composio lancent plus tôt l'analyse du point régulier d'un bot ; sans lui, les analyses gardent leur planning. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (vide : coller un jeton de bot) | Votre propre app Slack pour installer les bots en un clic dans des espaces de travail Slack (manifeste dans `infra/slack/`). Sans eux, les personnes connectent Slack avec un jeton de bot. Voir [Apps de messagerie](/guide/chat-apps). |

**Superviseur :**

| Nom                   | Par défaut         | Rôle                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPU de chaque nouvel ordinateur.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPU qu'un ordinateur peut utiliser tant que la machine en a de libres ; sur une machine occupée, sa part suit toujours sa taille. |
| `DEFAULT_PROVIDER`     | `docker`        | Le fournisseur des ordinateurs qui demandent celui par défaut. Voir [Fournisseurs d'ordinateurs](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Combien de temps le streamer de la vue en direct continue de tourner après le départ du dernier spectateur.               |
| `OBJECT_STORE`, `S3_*` | Système de fichiers      | Voir [Stockage d'objets](#object-storage).                                                    |
| Réglages des fournisseurs      | (aucun)          | Voir [Fournisseurs d'ordinateurs](/self-hosting/computers).                                        |

**Proxy de sortie :**

| Nom                    | Par défaut   | Rôle                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (vide)   | D'autres plages d'adresses à bloquer pour les ordinateurs, en plus des plages privées intégrées. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Avec `EGRESS_ABUSE=on` : nombre de nouvelles connexions par minute qu'un ordinateur peut ouvrir vers un même hôte. Au-delà, le proxy répond 429 (`X-Casama-Egress: flood`) et signale une inondation ; trois en une heure suspendent l'espace de travail. `0` le désactive. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Avec `EGRESS_ABUSE=on` : le plafond d'envoi de chaque ordinateur en Mbit/s, en moyenne sur environ une minute (une rafale équivalant à 10 secondes passe à pleine vitesse). Au-delà, le proxy lit plus lentement depuis l'ordinateur au lieu de le couper. Les téléchargements ne sont pas limités. `0` le désactive. |

**Pour les tests et le développement uniquement.** Le serveur lit aussi des noms qui le font pointer vers des simulations ou enregistrent les appels aux modèles. Ne les définissez jamais sur un vrai serveur : `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` et `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` ainsi que `EGRESS_PROXY_PORT` et `NAME_PREFIX` du superviseur sont définis dans les images ou par Compose ; n'y touchez pas.

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Exploitation](/self-hosting/operations)
- [Fournisseurs d'ordinateurs](/self-hosting/computers)
- [Dépannage](/self-hosting/troubleshooting)
- [Confidentialité](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
