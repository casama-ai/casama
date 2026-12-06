# Fournisseurs d'ordinateurs

Chaque bot peut avoir son propre ordinateur Linux : un shell, des fichiers, un navigateur et, avec l'image bureau, un écran que vous pouvez regarder en direct. Le superviseur de sandbox crée ces ordinateurs via un **fournisseur**. Le fournisseur par défaut les fait tourner comme conteneurs Docker sur votre serveur. Vous pouvez aussi les faire tourner sur E2B, Daytona, Novita, Kubernetes, Incus, Boat ou Railway, sur Casama Cloud via Casama Link, ou sur les machines des personnes elles-mêmes via l'application compagnon de bureau.

Cette page couvre la mise en place et les réglages de chaque fournisseur, les images d'ordinateur, le proxy de sortie, le relais TURN pour la vue en direct et les limites de ressources. Pour ce que les ordinateurs apportent aux bots, voir [Ordinateurs](/guide/computers).

## Comment les fournisseurs s'articulent

L'API et le worker parlent à un seul superviseur (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). Le superviseur détient le stockage d'objets et le secret qui sert à dériver les jetons de chaque ordinateur ; chaque fournisseur tourne donc à l'intérieur :

- **Docker** tourne sur l'hôte Docker du superviseur lui-même. Il est mis en place quand c'est le fournisseur par défaut.
- **Les fournisseurs hébergés** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) s'activent par leurs réglages sur le superviseur. Chacun démarre l'image d'ordinateur de Casama avec `computerd` à l'intérieur : fichiers, commandes, points de contrôle, mise en veille et réveil, et vue en direct fonctionnent donc partout de la même façon.
- **Casama Cloud** (`casama-cloud`) se configure sur l'API et le worker, pas sur le superviseur. Voir [Ordinateurs Casama Link](#casama-link-computers).
- **Les machines des personnes elles-mêmes** (`local`) se connectent via l'application compagnon de bureau. C'est activé par défaut (`LOCAL_COMPUTERS`). Voir [Votre propre ordinateur](/guide/companion).

Chaque ordinateur enregistre son fournisseur à sa création. `DEFAULT_PROVIDER` sur le superviseur décide où vont les ordinateurs qui demandent le fournisseur par défaut (`docker`), ce que font les apps. Un ordinateur créé via l'API peut nommer un autre fournisseur dans son champ `provider`, tant que ce fournisseur est configuré sur le superviseur.

::: warning Les réglages se mettent sur le superviseur
Le fichier compose fourni ne passe que les réglages Docker au service `supervisor`. Pour utiliser un fournisseur hébergé, ajoutez ses réglages à `services.supervisor.environment` dans le fichier compose de votre dossier d'installation (voir [Réglages avancés](/self-hosting/configuration#advanced-settings)), puis lancez `casama selfhost up`.
:::

Pour envoyer chaque nouvel ordinateur vers un fournisseur hébergé, définissez ses réglages et `DEFAULT_PROVIDER`, par exemple :

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Avec un fournisseur hébergé par défaut, le superviseur ne met pas du tout Docker en place et n'a donc pas besoin du socket Docker. Le superviseur refuse de démarrer si `DEFAULT_PROVIDER` nomme un fournisseur qui n'est pas configuré.

## Docker

C'est le fournisseur par défaut. Chaque ordinateur est un conteneur nommé `casama-c-<id>` avec son propre volume pour `/home/casama` et son propre réseau Docker interne. Le superviseur rejoint ce réseau pour atteindre `computerd`, le proxy de sortie le rejoint pour donner à l'ordinateur un accès à Internet, et le relais TURN rejoint les réseaux des ordinateurs avec bureau pour la vue en direct.

Chaque conteneur tourne avec :

- l'utilisateur `1000:1000`, un système de fichiers racine en lecture seule et `/tmp` comme système de fichiers en mémoire de 1 Go ;
- toutes les capabilities Linux retirées et `no-new-privileges` ;
- des limites de CPU, de mémoire (swap plafonné à la même quantité) et de 512 processus ;
- `HTTP_PROXY` et `HTTPS_PROXY` qui pointent vers le proxy de sortie avec des identifiants propres à chaque ordinateur.

### gVisor sous Linux

Avec gVisor (`runsc`), chaque ordinateur a un noyau en espace utilisateur entre lui et l'hôte. L'installateur définit `SANDBOX_RUNTIME=runsc` au premier lancement quand `docker info` liste `runsc`. Pour l'ajouter plus tard, installez gVisor, enregistrez-le auprès de Docker, définissez `SANDBOX_RUNTIME=runsc` dans `.env` et lancez `casama selfhost up`. Les ordinateurs le prennent en compte à leur prochain démarrage.

### Réglages Docker

| Nom                      | Valeur par défaut dans Compose                         | Rôle                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Défini par l'installateur                    | Runtime Docker pour les ordinateurs (`runsc` pour gVisor). Vide : celui de Docker par défaut.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` depuis `images.env` | Image des ordinateurs sans écran.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` depuis `images.env`  | Image des ordinateurs avec bureau.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Mémoire de chaque nouvel ordinateur.                                                |
| `COMPUTER_CPUS`           | `1` (non transmis par Compose)             | CPU de chaque nouvel ordinateur.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPU qu'un ordinateur peut utiliser tant que la machine en a de libres ; quand elle est occupée, la part de chaque ordinateur suit toujours sa taille. Sous gVisor, le navigateur démarre environ trois fois plus vite avec 2. |
| `WARM_POOL_SIZE`          | `0`                                     | Ordinateurs sans écran déjà démarrés et tenus en attente. Voir [Montée en charge](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | Le socket Docker utilisé par le superviseur.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nom du conteneur du proxy de sortie.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | L'API de contrôle du proxy de sortie.                                              |
| `EGRESS_CONTROL_TOKEN`    | Généré                               | Jeton pour l'API de contrôle.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nom du conteneur du relais TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | Le nom du conteneur du superviseur lui-même, pour qu'il puisse rejoindre les réseaux des ordinateurs.       |
| `COMPUTER_TOKEN_SECRET`   | Généré                               | Sert à dériver les jetons de chaque ordinateur. Ne le changez pas sur un serveur en service.         |

Compose nomme les conteneurs du proxy de sortie, du relais TURN et du superviseur avec un préfixe, `CASAMA_CONTAINER_PREFIX` (par défaut `casama-selfhost`), et les conteneurs, réseaux et volumes des ordinateurs des bots l'utilisent aussi (`NAME_PREFIX` sur le superviseur). Pour faire tourner deux piles Casama sur un même hôte Docker, donnez à la seconde son propre préfixe et ses propres ports dans son `.env`.

## E2B

Fait tourner les ordinateurs comme sandboxes E2B, à partir de templates construits depuis les images de Casama.

1. Construisez les templates E2B à partir de l'image sans écran (et de l'image bureau pour la vue en direct), avec `computerd` comme commande de démarrage. Nommez-les `casama-computer-headless` et `casama-computer-desktop`, ou définissez les noms ci-dessous.
2. Ajoutez les réglages au superviseur et lancez `casama selfhost up`.

| Nom                    | Par défaut                     | Rôle                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (vide)                     | Active le fournisseur.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Adresse de l'API E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Template des ordinateurs sans écran. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Template des ordinateurs avec bureau.  |

## Daytona

Fait tourner les ordinateurs à partir de snapshots Daytona construits depuis les images de Casama.

| Nom                         | Par défaut                         | Rôle                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (vide)                         | Active le fournisseur.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Adresse de l'API Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (vide)                         | Votre organisation Daytona.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot des ordinateurs sans écran. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot des ordinateurs avec bureau.  |

## Novita

Novita Agent Sandbox est compatible avec E2B : construisez les templates à partir des images comme pour E2B.

| Nom                       | Par défaut                            | Rôle                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (vide)                            | Active le fournisseur.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Adresse de l'API Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Template des ordinateurs sans écran. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Template des ordinateurs avec bureau.  |

## Fournisseurs basés sur des images

Kubernetes, Incus, Boat et Railway font tourner les images d'ordinateur directement depuis un registre. Ils partagent deux réglages :

| Nom                    | Par défaut                                          | Rôle                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Image des ordinateurs sans écran.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Image des ordinateurs avec bureau.    |

Si vous construisez vos propres images, poussez-les vers un registre accessible à ces fournisseurs et définissez les deux.

### Kubernetes

Un pod par ordinateur, créé dans un namespace via l'API Kubernetes. Dans le cluster, le superviseur utilise son compte de service et atteint les pods par leur IP ; hors du cluster, il passe par le proxy de pods du serveur d'API.

| Nom                     | Par défaut                         | Rôle                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (vide)                         | Active le fournisseur : le namespace des pods d'ordinateur.             |
| `K8S_API_URL`            | Le serveur d'API du cluster       | Adresse du serveur d'API, quand le superviseur tourne hors du cluster.   |
| `K8S_TOKEN`              | Le jeton du compte de service du pod | Jeton bearer pour le serveur d'API.                                    |
| `K8S_CA_FILE`            | La CA du compte de service du pod    | Fichier du certificat de CA pour le serveur d'API.                             |
| `K8S_IMAGE_PULL_SECRET`  | (vide)                         | Secret de récupération d'images pour les pods d'ordinateur.                                |
| `K8S_RUNTIME_CLASS`      | (vide)                         | Classe de runtime pour les pods d'ordinateur, par exemple gVisor ou Kata.        |

Le superviseur a besoin de `create`, `get`, `list` et `delete` sur les pods, et d'un accès à `pods/proxy`, dans ce namespace.

### Incus

Un conteneur par ordinateur, récupéré depuis un registre OCI et joint sur l'adresse IPv4 de l'instance.

| Nom                      | Par défaut             | Rôle                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (vide)             | Active le fournisseur : l'adresse de l'API Incus, par exemple `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (vide)             | Jeton bearer. Ou utilisez un certificat client :                          |
| `INCUS_CLIENT_CERT_FILE`  | (vide)             | Fichier du certificat client.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (vide)             | Fichier de la clé client.                                                    |
| `INCUS_CA_FILE`           | (vide)             | Certificat de CA du serveur Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registre d'où viennent les images. La partie `ghcr.io/` des noms d'image est retirée. |
| `INCUS_PROJECT`           | (vide)             | Projet Incus.                                                       |

### Boat

Une VM par ordinateur. Boat ne fait pas tourner d'images OCI : la VM exécute donc l'image d'ordinateur avec Docker.

| Nom                        | Par défaut                         | Rôle                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (vide)                         | Active le fournisseur pour le superviseur.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Adresse de l'API Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (vide)                         | Type de sandbox Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (vide)                         | ID client de l'app OAuth Boat côté serveur (active « Se connecter avec Boat » en un clic). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (vide)                         | Secret client de l'app OAuth Boat côté serveur (conservé sur le serveur API/worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | Remplacement facultatif de l'URI de redirection enregistrée dans votre app OAuth Boat.             |

Pour activer **Se connecter avec Boat** dans Réglages → Ordinateurs → Fournisseur de sandbox, créez une app OAuth dans Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` ou dans le tableau de bord Boat sous **OAuth apps**) et définissez `BOAT_OAUTH_CLIENT_ID` et `BOAT_OAUTH_CLIENT_SECRET` sur les serveurs de l'API et du worker. Casama ne demande que les portées minimales dont il a besoin (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) et renouvelle automatiquement les jetons d'accès.

### Railway

Un service Railway par ordinateur, dans un seul projet et un seul environnement, avec un domaine Railway par port.

| Nom                             | Par défaut                         | Rôle                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (vide)                         | Jeton d'API Railway. Avec les deux suivants, active le fournisseur pour le superviseur.  |
| `RAILWAY_PROJECT_ID`             | (vide)                         | Projet des services d'ordinateur.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (vide)                         | Environnement des services d'ordinateur.                                               |
| `RAILWAY_TOKEN_KIND`             | (compte)                       | `project` quand `RAILWAY_TOKEN` est un jeton de projet.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (vide)                         | ID client de l'app OAuth Railway côté serveur (active « Se connecter avec Railway »).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (vide)                         | Secret client de l'app OAuth Railway côté serveur (conservé sur le serveur API/worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | Remplacement facultatif de l'URI de redirection enregistrée dans votre app OAuth Railway.             |

Pour **Se connecter avec Railway** en un clic, créez une app OAuth Web dans les réglages de l'espace de travail Railway → **Developer → New OAuth App** avec l'URI de redirection `https://<your-api>/oauth/railway/callback`, et définissez `RAILWAY_OAUTH_CLIENT_ID` et `RAILWAY_OAUTH_CLIENT_SECRET`. Casama trouve automatiquement le projet choisi et son environnement `production`.

### DigitalOcean

| Nom                                | Par défaut                             | Rôle                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (vide)                             | ID client de l'app OAuth DigitalOcean côté serveur (active « Se connecter avec DigitalOcean »). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (vide)                             | Secret client de l'app OAuth DigitalOcean côté serveur (conservé sur le serveur API/worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | Remplacement facultatif de l'URI de redirection enregistrée dans votre app OAuth DigitalOcean.         |

### Ce qui change avec les fournisseurs hébergés

- **Accès à Internet.** Les ordinateurs hébergés utilisent le réseau du fournisseur : le blocage des plages privées par le proxy de sortie ne s'applique donc pas.
- **La vue en direct** nécessite que le relais TURN soit joignable depuis Internet. Le superviseur transmet `TURN_PUBLIC_HOST` et `TURN_PORT` aux ordinateurs hébergés.
- **Limites de ressources.** `COMPUTER_MEMORY_MB` et `COMPUTER_CPUS` ne s'appliquent qu'à Docker. Les fournisseurs hébergés ne fixent le CPU et la mémoire que pour un ordinateur qui a sa propre taille ; sinon, les valeurs par défaut du fournisseur s'appliquent.
- **Le pool d'ordinateurs préchauffés** n'existe qu'avec Docker.
- Les archives créées à la mise en veille vont toujours dans le stockage d'objets du superviseur.

## Ordinateurs Casama Link

Avec `CASAMA_CLOUD_URL` et `CASAMA_CLOUD_KEY` définis sur l'API et le worker, les ordinateurs créés avec le fournisseur `casama-cloud` tournent sur Casama Cloud, et leur temps est facturé à l'espace de travail Casama Cloud qui a créé la clé. La clé doit avoir la portée `computers` ; une clé créée en associant le serveur pour l'accès à distance ne l'a pas. La vue en direct et les terminaux ne sont pas disponibles pour ces ordinateurs. Voir [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud) et [Configuration](/self-hosting/configuration#casama-link).

## Images

Casama a deux images d'ordinateur, toutes deux construites à partir de `infra/images/computer/` :

| Image                       | Contenu                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, outils shell, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf et Tesseract |
| `computer-desktop`          | L'image sans écran, plus un serveur X, un gestionnaire de fenêtres, des outils d'accessibilité, un éditeur de texte et le streamer WebRTC Neko pour la vue en direct |

La version épingle les deux images dans `images.env`, et elles sont construites à partir du code source public. Obtenez l'image bureau avec l'option `--with-desktop` de l'installateur.

Pour construire les vôtres à partir du dépôt public :

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Les deux se construisent sur x86-64 et ARM64. `computerd` écoute sur le port 7070 ; l'image sans écran le lance avec `CMD ["computerd"]`, et l'image bureau avec `desktop-start`. Définissez `COMPUTER_IMAGE_HEADLESS` et `COMPUTER_IMAGE_DESKTOP` pour les utiliser.

Une mise à jour apporte de nouvelles images. Un ordinateur passe à la nouvelle image la prochaine fois qu'il se met en veille puis se réveille. Pour les fournisseurs hébergés, reconstruisez aussi vos templates, snapshots ou images de registre.

## Le proxy de sortie

Le service `egress` est la seule route des ordinateurs Docker vers Internet. C'est un proxy HTTP de transfert (requêtes simples et `CONNECT`) :

- Chaque ordinateur s'authentifie avec ses propres identifiants : le proxy sait donc quel ordinateur a ouvert chaque connexion.
- Il résout lui-même les noms d'hôte et refuse si une adresse est privée, de bouclage, link-local (métadonnées cloud), CGNAT, multicast ou réservée, IPv6 mappée en IPv4 comprise. Il se connecte ensuite à l'adresse qu'il a vérifiée, ce qui déjoue le DNS rebinding.
- Le trafic non HTTP, comme SSH, n'a aucune route vers l'extérieur.
- `EGRESS_BLOCKED_CIDRS` sur le service `egress` ajoute d'autres plages à bloquer.
- `EGRESS_ABUSE=on` refuse aussi les ports d'envoi d'e-mails et le trafic de minage de cryptomonnaie, et le signale. C'est désactivé par défaut sur les serveurs auto-hébergés.

Les ordinateurs ne peuvent pas atteindre votre réseau local via le proxy. `OUTBOUND_ALLOW_CIDRS` permet à l'API et au worker d'atteindre des services du réseau local, pas aux ordinateurs.

## TURN pour la vue en direct

La vue en direct diffuse l'écran d'un ordinateur avec bureau en WebRTC via le service `turn` (coturn). Les spectateurs passent toujours par le relais ; le flux circule spectateur ↔ relais ↔ ordinateur, si bien que l'ordinateur n'est jamais joignable de l'extérieur. Le relais refuse toute adresse de pair sauf la sienne : il ne peut donc pas servir à atteindre d'autres hôtes.

1. Obtenez l'image bureau (`./install.sh --with-desktop`).
2. Ouvrez le port 3478, en UDP et TCP, sur le serveur. Compose publie les deux.
3. Vérifiez que `TURN_PUBLIC_HOST` est un nom que les spectateurs peuvent résoudre vers le serveur. L'installateur y met votre domaine, ou `localhost` avec `--local`.

Le streamer démarre avec le premier spectateur et s'arrête 60 secondes après le départ du dernier (`STREAM_IDLE_STOP_MS` sur le superviseur). Les identifiants sont de courte durée et dérivés de `TURN_SECRET`. Le relais fourni ne sert pas de TLS (`turns:` sur 5349) : les spectateurs sur des réseaux qui bloquent l'UDP et le port 3478 ne peuvent donc pas se connecter.

Avec l'accès à distance Casama Link activé, les spectateurs qui ne sont pas sur l'ordinateur du serveur lui-même ne peuvent pas atteindre ce relais. Ils reçoivent à la place des identifiants pour le relais de Casama Cloud, et le conteneur `turn` y redirige un port supplémentaire (3479, non publié), pour que les ordinateurs des bots puissent l'atteindre sans autre sortie. Voir [Vue en direct loin de l'ordinateur](/self-hosting/remote-access#live-view-away-from-the-computer).

## Limites de ressources

| Limite              | Par défaut avec Docker                    | Se règle avec                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Mémoire             | 2048 Mo (swap plafonné à la même valeur)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (à ajouter à Compose)          |
| CPU quand ils sont libres    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Processus          | 512                               | Fixe                                        |
| `/tmp`             | 1 Go en mémoire                    | Fixe                                        |
| Mémoire partagée      | 512 Mo                            | Fixe                                        |
| Inactivité avant la veille  | 5 minutes                         | Fixe                                        |

Les dossiers personnels sont sur un volume Docker par ordinateur, sans limite de taille propre ; surveillez l'espace disque de l'hôte. Les ordinateurs d'équipe n'ont qu'un écran : un admin de l'espace de travail règle donc combien de bots peuvent utiliser les outils du bureau en même temps, depuis le menu de l'ordinateur d'équipe (**Utilisateurs du bureau simultanés**).

## Voir aussi

- [Ordinateurs](/guide/computers)
- [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud)
- [Compagnon](/guide/companion)
- [Configuration](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
- [Dépannage](/self-hosting/troubleshooting)
