# Exploiter votre serveur

Cette page couvre le travail quotidien sur un serveur Casama en service : mises à jour, sauvegardes, supervision, journaux, transfert du journal d'audit et montée en charge. Les commandes utilisent la [CLI Casama](/develop/cli), qui encapsule `docker compose` pour votre installation.

## Commandes courantes

Lancez-les depuis votre dossier d'installation, ou passez `--dir ~/casama` (ou définissez `CASAMA_SELFHOST_DIR`).

| Tâche          | Commande                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| État        | `casama selfhost status`                                                      |
| Journaux          | `casama selfhost logs -f` (api et worker), ou nommez des services : `logs migrate supervisor` |
| Démarrer         | `casama selfhost up`                                                          |
| Arrêter          | `casama selfhost down` (les données sont conservées)                                         |
| Mettre à jour        | `casama selfhost update`                                                      |
| Licence       | `casama selfhost license` (voir [Licences](/self-hosting/licenses))            |
| Sauvegarder       | `casama selfhost backup --out /backups`                                       |
| Restaurer       | `casama selfhost restore /backups/<timestamp>`                                |
| Accès depuis le téléphone  | `casama selfhost remote status` (voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)) |

La plupart correspondent à du Compose classique, si vous préférez. Lancez-le depuis votre dossier d'installation :

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` arrête la pile mais ne touche pas aux ordinateurs des bots en marche, car le superviseur les crée en dehors de Compose. Après le `up` suivant, le worker archive et arrête ceux qui sont restés inactifs pendant 5 minutes.

::: danger Ne supprimez pas les volumes
`docker compose down -v` supprime la base de données, les archives des ordinateurs et les certificats. La CLI ne passe jamais `-v`.
:::

## Utilisation des fournisseurs

Les propriétaires de l'instance peuvent ouvrir **Admin → Costs** pour voir ce que le serveur a dépensé sur n'importe quelle période, par service, par clé propre au serveur (affichée par le nom du réglage, jamais par sa valeur), par app ou serveur MCP, par fonctionnalité, modèle et espace de travail, et l'exporter en CSV. Les chiffres sont marqués comme mesurés, comptés, fixes ou estimés ; les jours sont en UTC. Quand un fournisseur publie sa propre utilisation (OpenRouter le fait, par clé), l'onglet affiche ce chiffre à côté de celui du serveur.

Les propriétaires de l'instance peuvent ouvrir **Admin → Vendors** pour voir les quotas des fournisseurs, les soldes prépayés et les dates de renouvellement. Renseignez les crédits achetés et les dates de renouvellement pour qu'ils correspondent à vos propres comptes. L'utilisation comptée démarre à l'installation de la supervision ; elle ne peut pas récupérer les appels faits avant.

Une valeur **Unknown** signifie que la vérification a échoué. Cela ne veut pas dire que le fournisseur a encore du crédit. Un fournisseur sans identifiant de supervision doit être configuré avant de pouvoir indiquer un solde. L'achat de crédits et le changement de forfait chez un fournisseur se font toujours sur la page de facturation du fournisseur.

Les lecteurs d'utilisation emploient des identifiants de supervision distincts quand c'est possible :

| Fournisseur | Réglages |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | `DEEPSEEK_SEARCH_API_KEY` existant |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Identifiants existants du registrar |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Gardez les identifiants dans votre gestionnaire de secrets. Les jetons de service MapTiler donnent un accès complet au compte ; tenez compte de cette portée avant d'en fournir un. La supervision de Google Maps doit filtrer la méthode de tuiles facturée ; compter les requêtes de session ou de viewport surestimerait l'utilisation des tuiles. Le lecteur utilise par défaut la méthode de tuiles vérifiée `maps_api.tas.TileService.GetTileMedia`.

Définissez `VENDOR_ALERT_EMAILS` avec les destinataires des alertes, séparés par des virgules. Sans lui, les alertes utilisent `INSTANCE_ADMIN_EMAILS`, ou le premier compte de l'instance si cette liste est vide. L'envoi des e-mails passe par l'expéditeur transactionnel configuré et son secours. Les comptes couvrent les appels faits via ce serveur ; les envois ZeptoMail faits directement par Supabase Auth sont exclus.

## Mise à jour

```sh
casama selfhost update
```

Elle fait une sauvegarde, récupère les images de la nouvelle version, applique les migrations de base de données, démarre la nouvelle version et vérifie son état. Si la vérification échoue, elle revient aux images que vous utilisiez avant. Voir [Mises à jour et retour en arrière](/self-hosting/updates).

**Ce que les personnes remarquent pendant une mise à jour.** Très peu de chose. Pendant le redémarrage de l'API, Caddy retient les nouvelles requêtes (jusqu'à 30 secondes) et les transmet dès qu'elle répond : l'app attend donc un instant au lieu d'afficher une erreur ; seul un envoi de plus de 4 Mio fait pendant ces secondes échoue. L'API qui s'arrête laisse finir les requêtes en cours (`API_DRAIN_SECONDS`) et prévient les vues en direct, les terminaux, les apps de bureau et les appels vocaux qu'elle redémarre, pour qu'ils se reconnectent d'eux-mêmes. Le worker termine l'étape en cours de chaque bot (`WORKER_DRAIN_SECONDS`) et le nouveau worker reprend chaque exécution à partir de là. Une exécution qui attendait quelqu'un quand le code a changé est reprise par une nouvelle exécution dans la même conversation. Les appels téléphoniques via Twilio se terminent au redémarrage de l'API.

Remarques :

- Les migrations s'exécutent automatiquement dans le service ponctuel `migrate` à chaque démarrage, une fois chacune, dans l'ordre. Elles sont suivies dans `public.casama_migrations`.
- Les ordinateurs en marche gardent l'image avec laquelle ils ont démarré. La mise en veille archive le dossier personnel d'un ordinateur et supprime son conteneur, et le réveil crée un nouveau conteneur à partir de l'image actuelle : chaque ordinateur passe donc à la nouvelle image, avec ses fichiers, ses connexions et ses réglages, la prochaine fois qu'il se met en veille et se réveille, ou redémarre. C'est aussi comme cela que les outils qu'il contient (agent-browser, Playwright et les autres) restent à jour : ils sont épinglés dans les images et arrivent avec une nouvelle version, jamais par des mises à jour dans des ordinateurs en marche. Un ordinateur qui ne reste jamais inactif 5 minutes garde l'ancienne image jusqu'à son redémarrage. Les ordinateurs préchauffés sur une ancienne image sont remplacés en moins d'une minute.
- Les exécutions survivent aux redémarrages. Celles qui attendent une approbation, une clé ou une prise de contrôle reprennent après la mise à jour, et le temps d'attente ne compte pas dans la limite de 30 minutes d'une exécution. Une exécution dont les étapes enregistrées ne correspondent plus au nouveau code se termine avec « Casama a été mis à jour pendant l'attente ». Une action qui était en cours quand le worker s'est arrêté n'est pas relancée à l'aveugle : les recherches et les outils à faible risque sont relancés, et pour tout le reste le bot est informé que Casama a redémarré pendant l'action, pour qu'il vérifie d'abord. Une exécution encore marquée comme en cours deux minutes après la fin de son workflow est marquée comme échouée.
- Avec l'accès à distance activé, la mise à jour garde le `connector` en marche : elle lit `CASAMA_REMOTE_ACCESS` dans `.env`.

### Images

Chaque version épingle ses images par digest dans `images.env`. Elles sont publiques, signées avec cosign, construites pour `linux/amd64` et `linux/arm64`, et ne demandent aucune connexion à un registre :

| Image | Ce que c'est |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | L'API et le worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Le superviseur de sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Les migrations de base de données (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | La seule voie des ordinateurs vers Internet |
| `ghcr.io/casama-ai/turn` | Le relais de la vue en direct |
| `ghcr.io/casama-ai/connector` | Le connecteur de Casama Link (accès à distance) |
| `ghcr.io/casama-ai/backup` | Le conteneur de sauvegarde planifiée |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Les ordinateurs des bots |

Chacune porte le tag de la version (par exemple `2026.11.26-c20edba`) et `latest`.

## Sauvegarder votre serveur

```sh
casama selfhost backup --out /backups
```

Chaque exécution écrit un dossier horodaté, par exemple `/backups/2026-11-11T09-30-00`, avec :

| Fichier              | Contenu                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Toute la base de données (format personnalisé de `pg_dump`)                    |
| `objects.tar.gz`  | Les archives et points de contrôle des ordinateurs, issus du volume `objects`     |
| `library.tar.gz`  | Les fichiers conservés dans la Bibliothèque et les images, vidéos et sons des conversations, issus du volume `library` (omis s'il est vide) |
| `env`             | Une copie de `.env`, avec toutes les clés                               |
| `vault-key`       | La clé racine du Vault de la base de données. Sans elle, les secrets enregistrés dans le dump (clés de modèle, connexions aux apps) sont illisibles sur une autre machine |

`--out` vaut par défaut `casama-backups` dans le dossier courant. Avec un stockage d'objets S3, les archives ne couvrent que les volumes locaux : sauvegardez donc le bucket avec les outils de votre fournisseur.

`library.tar.gz` est le même fichier que celui qu'écrit la [sauvegarde hors site](#off-site-backups) planifiée : `casama selfhost restore` accepte donc l'un comme l'autre. Les sauvegardes faites avant son ajout se restaurent comme avant, sans les fichiers de la Bibliothèque.

### Chiffrer les sauvegardes et en garder un nombre fixe

Les sauvegardes contiennent toutes les clés de votre serveur : chiffrez-les donc avant qu'elles quittent la machine. Casama utilise [age](https://age-encryption.org).

1. Installez age (`apt install age` ou `brew install age`).
2. Sur une autre machine, créez une paire de clés :

   ```sh
   age-keygen -o backup.key
   ```

   La commande affiche la clé publique (`age1...`). Gardez `backup.key` hors du serveur.

3. Sauvegardez avec chiffrement et rétention :

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Option                 | Rôle                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Où vont les dossiers de sauvegarde (par défaut `casama-backups`).                                               |
| `--encrypt`            | Chiffre chaque fichier avec age (`postgres.dump.age`, etc.) et supprime la version en clair.             |
| `--recipient <key>`    | Une clé publique age (`age1...`) ou une clé publique SSH pour laquelle chiffrer. Répétez l'option pour en ajouter d'autres.                    |
| `--keep <n>`           | Ne garde que les n sauvegardes les plus récentes dans `--out`.                                                         |
| `--keep-days <n>`      | Supprime les sauvegardes de plus de n jours. Avec `--keep` en plus, une sauvegarde n'est supprimée que si elle sort des deux limites.    |

`CASAMA_BACKUP_RECIPIENTS` (séparés par des virgules) peut remplacer `--recipient`. La rétention ne supprime que les dossiers horodatés écrits par la CLI elle-même.

### Planifier les sauvegardes

Lancez la sauvegarde chaque jour avec cron et copiez le dossier hors de la machine. Par exemple, dans la crontab d'un utilisateur qui peut lancer Docker :

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Synchronisez ensuite `/backups` vers un autre stockage avec votre outil habituel.

### Sauvegardes hors site

L'option `--backups` de l'installateur démarre un conteneur `backup` qui s'en charge chaque jour, sans cron. Il exporte la base de données, les fichiers de la Bibliothèque et, si vous le souhaitez, les archives des ordinateurs, chiffre chaque fichier avec age, et envoie le dossier vers n'importe quel bucket compatible S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). Le `.env` et la clé du Vault (`vault-key`) ne sont inclus que si `BACKUP_AGE_RECIPIENTS` est défini : définissez-le donc, car sans la clé du Vault, une restauration sur une autre machine perd tous les secrets enregistrés. Si le chiffrement échoue, le dossier est supprimé et rien n'est envoyé.

| Réglage | Rôle |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nom du bucket. Vide : les sauvegardes restent uniquement dans le volume local `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` pour R2. Vide pour AWS. |
| `BACKUP_S3_REGION` | `auto` pour R2. La région du bucket pour AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | La clé du bucket. |
| `BACKUP_S3_PREFIX` | Dossier dans le bucket (par défaut `casama`). |
| `BACKUP_TIME` | `HH:MM` en UTC (par défaut `03:30`). |
| `BACKUP_KEEP_DAYS` | Supprime les sauvegardes plus anciennes que ce nombre de jours (par défaut `30`). |
| `BACKUP_AGE_RECIPIENTS` | Clés publiques age (`age1…`) ou clés publiques SSH, séparées par des virgules. |
| `BACKUP_OBJECTS` | `true` pour inclure les archives des ordinateurs (incrémentales dans un bucket, voir plus bas). |
| `BACKUP_PING_URL` | Appelé après chaque réussite. `/fail` est ajouté en cas d'échec. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Dans un bucket, les archives des ordinateurs sont incrémentales.** Une archive ne change jamais une fois écrite : chacune est donc envoyée une seule fois, chiffrée séparément, dans `<prefix>/objects/`. Le dossier de chaque nuit contient à la place `objects-manifest.txt`, les noms des archives qui existaient cette nuit-là. Une archive supprimée sur le serveur part dans `<prefix>/objects-deleted/<date>/` et disparaît après `BACKUP_KEEP_DAYS`, si bien que chaque nuit conservée peut toujours être reconstituée. Sans bucket, chaque sauvegarde locale garde un `objects.tar.gz` complet.

Pour en relire une, `fetch` télécharge une nuit dans un dossier que [Restaurer](#restore) accepte. Avec votre clé age, il déchiffre chaque fichier et regroupe les archives des ordinateurs dans `objects.tar.gz` :

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Pour vérifier un dump à la main : `age -d -i backup.key -o postgres.dump postgres.dump.age`, puis `pg_restore --list postgres.dump`.

### Restaurer

`restore` remplace les données actuelles par la sauvegarde.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

La commande arrête l'API et le worker, met en place la clé du Vault de la sauvegarde et redémarre la base de données pour la charger, restaure la base de données avec `pg_restore --clean` en tant qu'utilisateur administrateur de la base (pour que les comptes de connexion et les secrets enregistrés reviennent avec leurs propriétaires), décompresse les archives des ordinateurs dans le volume `objects` et les fichiers de la Bibliothèque (`library.tar.gz`, quel que soit le type de sauvegarde) dans le volume `library`, puis redémarre la pile.

Si les [clés de chiffrement](/self-hosting/configuration#encryption-keys) du serveur ont changé depuis la sauvegarde, remettez le `CONTENT_ENCRYPTION_KEY` de la sauvegarde (ou gardez-le dans `CONTENT_ENCRYPTION_KEY_PREVIOUS`), sinon le contenu scellé reste illisible.

Une sauvegarde faite avant l'ajout de `vault-key` n'a pas de clé. Elle se restaure sans problème sur la machine d'origine ; sur une nouvelle machine, les secrets enregistrés (clés de modèle, connexions aux apps) doivent être saisis de nouveau.

`restore` ne touche pas à `.env`. Pour restaurer sur une nouvelle machine :

1. Installez la même version sur la nouvelle machine (voir [Installer sur un serveur](/self-hosting/server)).
2. Copiez le fichier `env` de la sauvegarde vers `.env` (déchiffrez-le d'abord avec `age -d -i backup.key -o .env env.age` s'il est chiffré).
3. Lancez `./install.sh` dans le dossier d'installation. Il garde ce `.env` : la nouvelle pile utilise donc les mêmes clés. Votre licence suit la nouvelle machine : voir [Passer sur un nouvel ordinateur](/self-hosting/licenses#moving-to-a-new-computer).
4. Lancez `casama selfhost restore <backup-folder>`.

::: warning Tester vos restaurations
La sauvegarde contient la base de données, les archives des ordinateurs et `.env`. Elle n'inclut pas les autres volumes Docker (par exemple `db-config`, qui contient la configuration propre à la base de données, ou les certificats de Caddy). Restaurez de temps en temps sur une machine de rechange, et vérifiez que vous pouvez vous connecter, que les bots répondent avec leurs clés de modèle enregistrées et qu'un ordinateur se réveille avec ses fichiers.
:::

## Supervision

Le profil `monitoring` ajoute Prometheus, node-exporter et un tableau de bord Grafana.

1. Pour l'activer :

   ```sh
   ./install.sh --monitoring
   ```

   Ou ajoutez le profil à une pile en marche :

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana écoute sur `127.0.0.1:3001` sur le serveur. Depuis votre ordinateur, ouvrez un tunnel SSH :

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Ouvrez `http://localhost:3001` et connectez-vous en tant que `admin` avec le `GRAFANA_ADMIN_PASSWORD` de `.env`. Le tableau de bord **Casama overview** est déjà en place.

Prometheus conserve 30 jours de données et n'est pas publié sur l'hôte. Il collecte le `/metrics` de l'API à l'intérieur de la pile avec `METRICS_TOKEN`, et node-exporter pour les métriques de l'hôte.

### Métriques

L'API sert les métriques Prometheus sur `/metrics` avec un jeton bearer (`METRICS_TOKEN`). Caddy ne route pas `/metrics` : elles ne sont donc accessibles qu'à l'intérieur de la pile. Les valeurs sont calculées depuis Postgres à chaque collecte.

| Métrique                                  | Ce qu'elle mesure                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Exécutions créées ces 15 dernières minutes, par statut          |
| `casama_run_failure_ratio_15m`          | Exécutions échouées sur les exécutions terminées, ces 15 dernières minutes       |
| `casama_time_to_first_token_seconds`    | Du début de l'exécution au premier jeton du modèle, p50 et p95, sur la dernière heure  |
| `casama_computer_start_seconds`         | Temps de démarrage ou de réveil des ordinateurs, p50 et p95, sur la dernière heure     |
| `casama_computers`                      | Ordinateurs par état                                      |
| `casama_cost_per_run_usd`               | Coût moyen des exécutions terminées, sur la dernière heure               |
| `casama_queue_depth`                    | Workflows en file d'attente et en cours, par file                  |
| `casama_http_requests_total`            | Réponses de l'API par statut                                 |
| `casama_http_request_seconds_sum`, `_count` | Temps de réponse total de l'API et nombre de réponses chronométrées         |

### Alertes

Les règles d'alerte du profil :

| Alerte                          | Se déclenche quand                                                         | Gravité |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Plus de 5 % des exécutions ont échoué en 15 minutes (au moins 20 terminées), pendant 5 minutes | page     |
| `CasamaSandboxMemoryHigh`      | Un hôte dépasse 85 % de mémoire pendant 10 minutes                          | page     |
| `CasamaTimeToFirstTokenSlow`   | Le p95 du temps jusqu'au premier jeton dépasse 3 secondes pendant 15 minutes          | warn     |
| `CasamaQueueBacklog`           | Plus de 200 exécutions en attente, pendant 10 minutes                     | warn     |
| `CasamaApiDown`                | Prometheus ne peut pas collecter l'API pendant 2 minutes                      | page     |
| `CasamaDiskFilling`            | Un disque est plein à plus de 85 % pendant 15 minutes                             | page     |

Le profil inclut Alertmanager. Définissez `ALERT_EMAIL` dans `.env` et les alertes y sont envoyées par e-mail via le même serveur SMTP que les e-mails de connexion (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, envoyés depuis `SMTP_ADMIN_EMAIL`). Sans `ALERT_EMAIL`, les alertes n'apparaissent que dans Prometheus.

### Les limites qui maintiennent le serveur en marche

- **Mémoire des ordinateurs des bots :** l'installateur définit `COMPUTER_HOST_MEMORY_GB` à la mémoire de la machine moins 4 Go (au moins 2 Go), s'il n'est pas encore défini. Au-delà, un ordinateur attend pour démarrer avec `capacity_full` au lieu de priver la base de données de mémoire. Modifiez ce nombre dans `.env` ; un ordinateur sans taille enregistrée compte pour `COMPUTER_MEMORY_MB` (2 048 par défaut). Voir [Capacité du serveur](#server-capacity).
- **Journaux :** chaque conteneur Casama garde au plus 5 fichiers de journaux de 20 Mo, et chaque ordinateur de bot 3 fichiers de 10 Mo.
- **État du worker :** le conteneur du worker est signalé comme en mauvais état quand son tic de chaque minute ne s'est pas exécuté depuis 3 minutes ; `casama selfhost status` l'affiche.
- **Disque par ordinateur :** non plafonné sur un stockage Docker ordinaire. Une limite stricte nécessite des quotas de projet XFS sur l'hôte des sandboxes ; `CasamaDiskFilling` prévient avant que le disque soit plein.

### Capacité du serveur

Le worker échantillonne l'hôte toutes les 5 minutes : mémoire libre, charge, utilisation du disque, et mémoire occupée par les ordinateurs des bots en marche. Les échantillons sont conservés 90 jours.

Dans **Réglages → Admin console**, la carte **Server capacity** montre la mémoire des ordinateurs par rapport à `COMPUTER_HOST_MEMORY_GB`, la mémoire libre, le disque et la charge, le pic quotidien sur 30 jours, les démarrages d'ordinateurs refusés, et dans combien de semaines le serveur sera plein au rythme actuel. Sans budget, elle affiche « Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room. »

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Les propriétaires de l'instance (`INSTANCE_ADMIN_EMAILS`, sinon le premier compte) reçoivent des alertes dans la boîte de réception de l'app, par push et par e-mail (Resend ou SMTP), chaque type au plus une fois par jour :

| Alerte          | Quand                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Alerte précoce  | Le pic quotidien des ordinateurs a dépassé 60 % du budget 3 des 7 derniers jours |
| Plein           | Le démarrage d'un ordinateur a été refusé parce que le budget était plein                 |
| Mémoire faible     | Mémoire libre de l'hôte sous 1,5 Go pendant 10 minutes                             |
| Disque           | Le disque est plein à plus de 80 %                                                |

Ces alertes ne nécessitent aucun profil de supervision. Leurs push nécessitent le `FCM_SERVICE_ACCOUNT` propre au serveur ; sur un serveur associé via Casama Link mais sans ce réglage, elles n'arrivent que dans la boîte de réception et par e-mail.

### La console d'administration

Les propriétaires de l'instance voient un résumé de l'état du serveur dans **Réglages → Admin console** : la base de données, le worker, le superviseur de sandbox, le relais de la vue en direct, les ordinateurs personnels, l'e-mail, les rapports d'erreurs, la licence et la télémétrie, chacun avec son état de configuration et de santé, plus la carte [Server capacity](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

La carte **Usage margin** concerne un serveur qui facture des crédits pour ses propres clés (`BILLING_ENABLED`). Sur 7, 30 ou 90 jours, elle montre ce qui a été facturé, ce que les fournisseurs ont facturé au serveur (frais de 5,5 % d'OpenRouter compris) et la marge. Elle les détaille par type et pour les 20 premiers espaces de travail. Le temps d'ordinateur est compté au tarif du fournisseur défini dans `COMPUTER_RATES` (sur votre propre hôte Docker, mettez-y ce que la machine vous coûte ; Admin → Pricing ne change que ce qui est facturé aux espaces de travail). La recherche web via les fournisseurs propres au serveur et l'utilisation rendue pour les exécutions échouées comptent comme des coûts, même si rien n'est facturé pour elles. Tout ce qui est facturé sans coût enregistré (lignes plus anciennes) est listé à part et exclu de la marge. Les mêmes chiffres sont fournis par `GET /v1/admin/margin?days=30`.

Avec **Réglages > Afficher l'utilisation sous les réponses** activé, le détail d'une réponse affiché à un propriétaire de l'instance montre aussi le coût pour le serveur et la marge de cette réponse, ligne par ligne également. Personne d'autre ne voit ces chiffres : l'API les omet, et les membres ne peuvent pas lire la colonne de coût du tableau d'utilisation.

### Modèles de décision

Un modèle de décision n'écrit pas : il répond à de courtes questions par oui ou par non en bien moins d'une seconde, et Casama peut l'interroger en plus de ses propres règles (D-454). Chaque usage est **désactivé** tant que vous ne le réglez pas, et rien ne change pour personne tant qu'il est désactivé ou en mode shadow. Il nécessite la clé OpenRouter partagée du serveur (`CLOUD_MODEL_UPSTREAM_KEY`) ; sans elle, il reste désactivé.

| Usage | Ce qu'il fait quand il est activé |
|---|---|
| `scan_gate` | Termine l'analyse d'un point régulier sans le modèle quand les nouveaux e-mails, événements d'agenda et éléments de tableau ne contiennent clairement rien qui vaille la peine d'être signalé (au plus 3 fois de suite par bot) |
| `reply_check` | Envoie la réponse d'une courte exécution à la vérification existante « affirme-t-elle plus qu'elle n'a fait » quand cela semble être le cas ; saute le passage mémoire quand il n'y a clairement rien à retenir ; compte un « c'est faux » clair comme une correction pour l'apprentissage des compétences |
| `push_score` | Garde pour le prochain résumé une suggestion normale que la personne a peu de chances de vouloir maintenant. Les suggestions urgentes ne sont jamais retenues |
| `tool_gate` | Transforme en demande d'approbation une action sortante qui ne correspond pas à ce que la personne a demandé. Il ne fait jamais qu'ajouter une demande, et ne touche pas à l'accès complet |
| `long_run` | Demande à une exécution qui se répète de livrer ce qu'elle a, plus tôt |
| `effort` | Permet à un simple message de chat de réfléchir avec un effort faible |
| `watcher_gate` | Ne lance aucune exécution pour un changement surveillé qui ne remplit clairement pas sa condition |

Chaque usage vaut `off`, `shadow` (les modèles shadow sont interrogés et leurs réponses enregistrées à côté de ce qui s'est réellement passé, sans que rien n'agisse dessus) ou `on` (les réponses sûres du modèle choisi agissent). Réglez-les avec `GET` et `PUT /v1/admin/decisions` (propriétaire uniquement) ; `GET /v1/admin/decisions/results?days=14` montre, par modèle et par seuil de 0,05 à 0,95, sur combien de cas il aurait agi et combien d'entre eux étaient erronés. Le journal conserve les réponses sous forme de nombres, jamais le contenu, pendant 90 jours.

Ajoutez d'abord chaque modèle que vous utilisez à toute liste d'autorisation de votre clé OpenRouter. Les appels shadow sont enregistrés sans coût pour les espaces de travail ; les appels d'un usage activé sont facturés comme les autres appels en arrière-plan quand `BILLING_ENABLED` est défini.

### Témoignages

Dans **Réglages → Admin console → Testimonials**, le propriétaire de l'instance conserve de courtes citations de vraies personnes sur le service du serveur, chacune avec ce que la personne a accepté, mot pour mot. Une citation n'apparaît qu'une fois **Live**, et seulement là où vous le choisissez : l'écran de connexion et l'écran des forfaits dans l'app (au moins deux citations en ligne, sinon rien ne s'affiche), et tout site web que vous construisez à partir du `GET /v1/testimonials` public (sans connexion, mis en cache une heure ; il renvoie la citation, le nom et le rôle affichés, les étoiles, la provenance et une mention, jamais les e-mails, les comptes ni l'enregistrement du consentement).

- Une citation ne peut pas être mise en ligne sans le texte de consentement, ni tant que son texte commence par `[PLACEHOLDER`.
- **Withdrawn** la retire et garde l'enregistrement du consentement (la copie de l'app s'actualise dans la journée) ; Delete la supprime définitivement. Une citation retirée ne revient qu'avec un nouveau consentement, et jamais pendant la suppression de son compte. Supprimer un compte retire aussitôt les citations qui y sont liées.
- Toute personne qui a reçu quelque chose en échange d'une citation (des mois gratuits, une réduction liée à l'avis) reçoit une mention, par exemple « A reçu une réduction ».
- L'app peut aussi demander aux personnes « Vous aimez Casama ? Dites-le-nous en une phrase. » après un bon moment. C'est désactivé tant que vous n'activez pas le flag distant `testimonial_ask` dans [Réglages d'app à distance](#remote-app-settings). Ce que les personnes envoient arrive en brouillon (un par personne tous les 90 jours) et ne s'affiche jamais de lui-même.

### Réglages d'app à distance

Dans Réglages → admin console → **App settings**, le propriétaire de l'instance peut modifier toutes les apps installées sans nouvelle version. Les réglages sont en JSON :

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions` : les apps plus anciennes que cette version sur une plateforme affichent **Il est temps de mettre à jour Casama** à la place de l'app, avec un bouton **Mettre à jour** vers `update_urls` pour cette plateforme. Plateformes : `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance` : `{ "message": "Back at 3 pm UTC." }` recouvre toutes les apps avec ce message jusqu'à ce qu'il redevienne `null`.
- `announcements` : jusqu'à 10 bannières. Chacune a un `id`, un `title`, et en option un `body`, une `url`, un `level` (`info` ou `warning`), une plage horaire, des `platforms` et `min_version` / `max_version`. Une bannière fermée reste fermée sur cet appareil.
- `flags` : des interrupteurs on/off que l'app lit par leur nom.
- `links` (D-372) : remplace un lien que l'app ouvre, par son nom. Les valeurs doivent être en `https://` ; un nom que vous omettez garde le lien propre à l'app. Noms : `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, et le film d'introduction (D-459) : `intro_video` (le film en 16:9), `intro_video_vertical` (la version 9:16 pour les téléphones tenus à la verticale ; sans elle, les téléphones lisent `intro_video`), et `intro_video_youtube` / `intro_video_youtube_vertical` (**Regarder sur YouTube** dans le lecteur). Un lien de film qui se termine par `.mp4`, `.m4v`, `.mov`, `.webm` ou `.m3u8` est lu dans le lecteur propre à l'app ; tout autre lien, comme une page YouTube, s'ouvre dans le navigateur. Le flag `intro_video` mis à `false` masque la ligne du film dans les nouvelles conversations.
- `prompts` (D-372) : les prompts prêts à l'emploi de l'extension Chrome, par nom : `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (le menu du clic droit) et `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (l'écriture dans une zone de texte). Jusqu'à 40, de 1 à 1 000 caractères chacun.
- `quick_reactions` (D-372) : les 1 à 8 emoji proposés en premier pour réagir à un message.
- `crash_reporter` (D-417) : l'unique outil de rapports de plantage que les apps font tourner, `sentry`, `crashlytics`, `posthog` ou `none`, en `default` et par plateforme, par exemple `{ "default": "sentry", "android": "crashlytics" }`. Les apps le prennent en compte à leur prochain lancement. Voir [Quel outil de rapports de plantage tourne](/self-hosting/configuration#which-crash-reporter-runs).

Le serveur ajoute `names` (les noms affichés des apps d'appels d'outils et des fournisseurs DNS) à ce qu'il envoie ; ce n'est pas un réglage que vous définissez. Les apps plus anciennes ignorent tous les champs qu'elles ne connaissent pas.

**Email words** (D-372), à côté d'App settings, change le texte des e-mails de bienvenue (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) et du récapitulatif de la galerie (`gallery_digest`) : pour chaque type, un `subject`, un `preheader` (`{count}` est le nombre de nouveaux éléments d'un récapitulatif), un `title`, une `intro` (1 à 8 paragraphes, après la formule « Hi … ») et un `button`, tous facultatifs. La fiche s'ouvre sur le texte intégré ; un champ que vous retirez y revient. Les liens, la formule de salutation, la liste d'éléments d'un récapitulatif et les e-mails de facturation et de nom de domaine restent tels que Casama les écrit.

Les apps lisent les réglages sans connexion (`GET /v1/app-config`), toutes les demi-heures et chaque fois qu'elles reviennent au premier plan, et gardent la dernière copie pour quand elles sont hors ligne.

### Points de terminaison de santé

| Point de terminaison    | Ce qu'il vérifie                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Le processus de l'API répond. Toujours `200` tant qu'il tourne.               |
| `/readyz`   | L'API peut atteindre la base de données. Sinon, `503` avec `"degraded"`. |

Le superviseur a son propre `/healthz` sur le port 8788, à l'intérieur de la pile.

## Journaux

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` affiche les 200 dernières lignes de chaque service ; `-f` les suit. L'API, le worker, le superviseur et le proxy de sortie écrivent des lignes JSON, un événement chacune. Le proxy de sortie journalise chaque connexion sortante qu'ouvre un ordinateur.

Pour voir les ordinateurs des bots, qui tournent hors de Compose :

```sh
docker ps --filter name=casama-c-
```

Réglez le niveau de détail de l'API et du worker avec `LOG_LEVEL` (voir [Télémétrie et observabilité](/self-hosting/configuration#telemetry-and-observability)). Pour des traces au niveau des exécutions, utilisez Langfuse ou un collecteur OpenTelemetry (voir [Télémétrie et observabilité](/self-hosting/configuration#telemetry-and-observability)).

## Transfert du journal d'audit

Le transfert du journal d'audit envoie en continu le journal d'audit de chaque espace de travail vers vos propres systèmes. C'est une fonctionnalité professionnelle : elle nécessite une clé de licence qui inclut `audit_forwarding`. Sans elle, les points de terminaison répondent `402`.

Les propriétaires et admins d'un espace de travail gèrent les transferts via l'API sur `/v1/orgs/{id}/audit-forwarders` (`GET` pour lister, `POST` pour ajouter, `DELETE /{forwarder_id}` pour supprimer). Chaque transfert envoie vers une destination :

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Obligatoire : le secret de signature                                     |
| `otlp`    | `url` (Casama envoie vers `<url>/v1/logs`)                          | Facultatif : un JSON d'en-têtes supplémentaires, par exemple un jeton d'authentification       |
| `s3`      | `bucket` ; en option `endpoint`, `region` (par défaut `us-east-1`), `prefix` (par défaut `casama-audit`) | Obligatoire : `{"access_key_id":"...","secret_access_key":"..."}` |

Par exemple, un webhook signé :

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` est le jeton d'accès d'un admin connecté (voir [API](/develop/api)). Ajoutez `"from":"start"` pour envoyer tout l'historique au lieu de partir de maintenant.

Fonctionnement de l'envoi :

- Le worker fait un passage chaque minute et envoie les nouvelles lignes dans l'ordre, par lots de 500 au plus.
- **Webhook :** un JSON `{forwarder_id, events}` avec un en-tête `X-Casama-Signature: t=<unix>,v1=<hex>`, le HMAC-SHA256 de `<t>.<body>` avec votre secret.
- **OTLP :** chaque ligne devient un enregistrement de journal sous `service.name=casama`, portée `casama.audit`.
- **S3 :** un objet JSON Lines par lot sur `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, en style chemin, pour que AWS S3, R2 et MinIO fonctionnent.
- L'envoi a lieu au moins une fois. Un lot en échec reste en place (le `last_error` du transfert indique pourquoi) et repart au passage suivant.

Les secrets sont stockés dans Supabase Vault.

## Montée en charge

**Concurrence du worker.** `RUN_CONCURRENCY` (par défaut `20`) est le nombre d'exécutions qu'un worker traite en même temps. Augmentez-le sur une machine plus puissante, puis lancez `casama selfhost up`. Le worker ouvre jusqu'à `RUN_CONCURRENCY + 5` connexions à la base de données. Surveillez `casama_queue_depth` et l'alerte `CasamaQueueBacklog` pour savoir quand il vous en faut davantage.

**Taille des ordinateurs.** `COMPUTER_MEMORY_MB` (par défaut `2048`) fixe la mémoire de chaque nouvel ordinateur. Chaque ordinateur reçoit aussi 1 CPU, 512 processus, un `/tmp` de 1 Go et 512 Mo de mémoire partagée. Prévoyez environ 2 Go de mémoire sur l'hôte par ordinateur en marche, plus la pile elle-même.

**Pool préchauffé.** `WARM_POOL_SIZE` garde ce nombre d'ordinateurs sans écran démarrés et non attribués, pour qu'un nouvel ordinateur démarre en quelques secondes au lieu de booter. Un nouvel ordinateur de taille par défaut en prend un, et le pool se remplit après chaque prise et toutes les minutes. Les ordinateurs avec bureau ou de taille personnalisée démarrent toujours à froid. Chaque membre du pool consomme de la mémoire pendant son attente. Cela ne fonctionne qu'avec le fournisseur Docker.

**Ordinateurs inactifs.** Le worker met les ordinateurs en veille après 5 minutes sans activité : seuls les ordinateurs utilisés consomment de la mémoire et du CPU. Les terminaux ouverts, les commandes en cours et les spectateurs en direct gardent un ordinateur éveillé. Avec le fournisseur Docker, un ordinateur en veille garde son dossier personnel sur le disque pendant 24 heures (`COMPUTER_WARM_HOURS`), pour se réveiller en quelques secondes ; ensuite, ou plus tôt quand il reste moins de 25 % d'espace libre sur le disque, son dossier personnel est archivé dans le stockage d'objets et supprimé. En dessous de 10 % d'espace libre, les mises en veille archivent immédiatement. `COMPUTER_WARM_SLEEP=off` archive à chaque mise en veille, comme avant.

### Faire tourner les ordinateurs sur un hôte séparé

Sur un serveur public, gardez le code non fiable et le socket Docker hors de la machine qui contient vos données. Le superviseur, le proxy de sortie et le relais TURN doivent tourner ensemble sur l'hôte des ordinateurs : le superviseur rattache le proxy et le relais au réseau de chaque ordinateur par nom de conteneur.

1. Sur l'hôte des ordinateurs, décompressez la même version et copiez `.env` et `images.env` depuis l'hôte de l'app.
2. Dans le fichier compose de l'hôte des ordinateurs, publiez le port du superviseur sur l'interface privée uniquement, par exemple sous `services.supervisor` :

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Récupérez et démarrez uniquement ces services :

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Sur les deux hôtes, faites pointer `TURN_PUBLIC_HOST` vers un nom qui mène à l'hôte des ordinateurs, et ouvrez-y le port 3478 (UDP et TCP).
5. Sur l'hôte de l'app, le fichier compose définit `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` dans le bloc partagé `x-casama`. Remplacez-le par l'adresse privée de l'hôte des ordinateurs (`http://10.0.0.2:8788`), puis arrêtez et supprimez les services locaux `supervisor`, `egress` et `turn`.
6. Reliez les deux hôtes par un réseau privé ou WireGuard. Le superviseur vérifie `SUPERVISOR_TOKEN` à chaque appel, mais il ne doit jamais être joignable depuis Internet.

Avec les ordinateurs sur un autre hôte, leurs archives se trouvent dans le volume `objects` de cet hôte. Sauvegardez-le là-bas, ou passez au [stockage d'objets S3](/self-hosting/configuration#object-storage) pour que les deux hôtes voient le même stockage. Ajoutez le node-exporter de l'hôte des ordinateurs à vos réglages Prometheus pour recevoir ses alertes de mémoire.

## Kubernetes

Un chart Helm est prévu pour une version ultérieure. Aujourd'hui, un serveur auto-hébergé tourne sur Docker Compose.

## Comptes inactifs

**Admin → Overview → Inactive accounts** règle chaque étape de la règle des comptes inutilisés sur **Off**, **Report** ou **On**. Tout est sur **Off** par défaut. **Report** se contente de compter ce qui se passerait. **On** agit 14 jours après que vous avez appuyé sur **Email everyone about the rule**. La tâche s'exécute chaque jour à 04:05 UTC. Un nettoyage quotidien des archives d'ordinateurs supprime aussi les envois à moitié écrits et les archives non référencées ; il refuse de s'exécuter s'il devait supprimer plus de la moitié du stockage. Voir [Comptes inactifs](/guide/privacy#inactive-accounts) pour la règle.

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Configuration](/self-hosting/configuration)
- [Fournisseurs d'ordinateurs](/self-hosting/computers)
- [Dépannage](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
