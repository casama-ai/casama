# Installer sur un serveur

Faites tourner Casama sur un serveur Linux, un serveur domestique ou un Mac avec Docker. La version d'auto-hébergement publiée sur GitHub contient tout ce dont l'installation a besoin : un fichier compose, les réglages de Caddy, de la passerelle et de la recherche, `install.sh`, et `images.env`, qui épingle chaque image. Vous n'avez besoin ni d'un compte GitHub ni d'une connexion à un registre.

Un serveur a besoin d'une licence avant de faire quoi que ce soit. Une licence personnelle est gratuite. Voir [Licences](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Configuration requise

| Quoi        | Minimum                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Système          | Linux avec Docker Engine. macOS avec Docker Desktop convient pour des essais.                                      |
| Docker      | Docker Engine avec Docker Compose v2 (`docker compose`). Votre utilisateur doit pouvoir lancer `docker`.           |
| Outils       | `bash`, `openssl`, `curl` et `tar`                                                                        |
| CPU et RAM | 4 vCPU et 8 Go de RAM pour quelques ordinateurs en même temps. Comptez environ 2 Go de RAM par ordinateur en marche.             |
| Disque        | 40 Go ou plus. Les images pèsent environ 2,5 Go au téléchargement et environ 10 Go une fois décompressées ; les dossiers personnels et les snapshots prennent le reste.                      |
| Domaine      | Pour un serveur public, un nom DNS (par exemple `casama.example.com`) qui pointe vers la machine.               |
| Internet    | HTTPS sortant pour télécharger les images et renouveler la licence auprès de `api.casama.ai`.                           |

L'installateur vous prévient quand la machine a moins d'environ 8 Go de mémoire, car les ordinateurs risquent de ne pas démarrer de façon fiable.

### Ports

| Port            | Protocole  | Utilisé pour                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP, et les vérifications de certificat Let's Encrypt                            |
| 443             | TCP       | HTTPS : l'API et Supabase                                           |
| 3478            | UDP, TCP  | Relais TURN pour la vue en direct                                              |
| 8790            | TCP       | Les pages, quand vous les servez sur un port plutôt que sur leur propre domaine      |
| 127.0.0.1:3001  | TCP       | Grafana (profil monitoring), sur l'interface de bouclage uniquement          |

Pour un serveur public, ouvrez 80, 443 et 3478 (UDP et TCP) dans votre pare-feu. Avec `--local`, rien n'a besoin d'être joignable depuis d'autres machines. Avec `--lan`, ouvrez le port HTTP (et 3478 pour la vue en direct) à votre réseau local uniquement. Pour utiliser un serveur `--local` depuis votre téléphone sans nom de domaine ni port ouvert, voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access).

### Domaine et TLS

Avec `--domain`, Caddy demande un certificat pour ce nom au premier démarrage. Avant d'installer, vérifiez que :

- l'enregistrement A (ou AAAA) du domaine pointe vers le serveur, et que
- les ports 80 et 443 sont joignables depuis Internet.

Si un autre proxy termine déjà le TLS devant la machine, voir [Derrière un autre proxy](/self-hosting/configuration#behind-another-proxy).

## Installer avec la CLI

Installez la [CLI `casama`](/develop/cli), puis lancez l'une de ces commandes :

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

La commande télécharge la dernière version, la vérifie, écrit `.env` avec de nouveaux secrets et `images.env` avec les images épinglées, récupère les images, démarre la pile et attend qu'elle réponde. Vous n'avez besoin d'aucune copie du code source.

### Y accéder depuis votre réseau local (`--lan`)

Un serveur `--local` ne répond que sur la machine où il tourne. Pour l'utiliser depuis d'autres appareils du même réseau (un téléphone, un autre ordinateur), installez-le avec `--lan`, ou relancez la commande avec `--lan` sur une installation `--local` existante :

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Le serveur écoute alors sur toutes les interfaces réseau, et son adresse devient `http://<LAN address>[:port]`, que la commande affiche à la fin. Saisissez cette adresse dans l'app sur les autres appareils. Vos clés et vos données restent telles quelles.

::: warning HTTP simple
`--lan` sert du HTTP simple sur votre réseau local : toute personne sur le même réseau peut atteindre la page de connexion, et le trafic n'est pas chiffré. Utilisez-le sur un réseau de confiance. Pour tout le reste, utilisez un domaine (`--domain`) ou l'[accès à distance](/self-hosting/remote-access).
:::

`--lan` est une option de la CLI. Elle ne peut pas être combinée avec `--domain`, et elle refuse un serveur qui a déjà une adresse https.

## Installer avec install.sh

La dernière version est toujours listée dans un seul fichier : `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Il indique la version, l'adresse du bundle (`bundle_url`) et son SHA-256 (`bundle_sha256`).

1. Lisez le manifeste :

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Téléchargez le fichier situé à `bundle_url`, nommé `casama-selfhost-<version>.tar.gz` :

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Vérifiez que cette commande affiche la même valeur que `bundle_sha256` :

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Décompressez-le, allez dans le nouveau dossier et lancez l'installateur :

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Gardez ce dossier. Son `.env` contient les clés de votre serveur, et `images.env` enregistre la version que vous utilisez.

::: warning Sauvegardez `.env`
`.env` contient la clé du serveur pour le chiffrement au repos (`CONTENT_ENCRYPTION_KEY`, sauf si AWS KMS est configuré) et l'id d'instance de votre serveur. Les données chiffrées sont illisibles sans la clé.
:::

| Option | Rôle |
| --- | --- |
| `--domain <name>` | Un serveur public sur `https://<name>` avec HTTPS automatique |
| `--local` | Cette machine uniquement, en HTTP simple |
| `--http-port <n>` | Le port de l'hôte pour HTTP (par défaut `80`) |
| `--license-key <key>` | Une clé de licence pour démarrer. Sans clé, le serveur démarre en mode configuration |
| `--with-desktop` | Récupère aussi l'image d'ordinateur avec bureau, nécessaire pour la vue en direct. Plus volumineuse |
| `--monitoring` | Ajoute Prometheus et Grafana |
| `--search` | Ajoute SearXNG, pour que les bots puissent chercher sur le web sans clé de recherche |
| `--backups` | Ajoute une sauvegarde quotidienne chiffrée hors site. Voir [Exploitation](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | Le TLS se termine sur un tunnel ou un autre proxy. Nécessite `--domain` |
| `--turn-host <name>` | Le nom ou l'IP utilisé pour la vue en direct, s'il diffère de `--domain` |
| `--admin-email <list>` | Adresses e-mail des admins de l'instance, séparées par des virgules |
| `--settings <file>` | Fusionne dans `.env` les lignes `KEY=VALUE` d'un fichier |
| `--no-start` | Écrit `.env` et récupère les images sans démarrer |

`./install.sh --help` les liste aussi. Le relancer garde `.env` : vos données, vos clés et votre id d'instance restent.

### `--local` ou `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Adresse             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Aucun                                    | Automatique (Let's Encrypt via Caddy)       |
| Qui peut le joindre    | Cette machine                            | Toute personne qui peut joindre le domaine               |
| Liste d'autorisation des inscriptions   | Disponible (le hook passe par le réseau de Docker) | Disponible                             |
| Hôte TURN de la vue en direct | `localhost`                             | Le domaine                                    |

## Vérifier les images

Chaque image est signée avec [cosign](https://docs.sigstore.dev). `images.env` les épingle chacune par digest, pour que la pile fasse tourner exactement ce que liste la version.

## Première connexion et propriétaire de l'instance

Le premier compte créé sur un nouveau serveur devient le **propriétaire de l'instance**. Les propriétaires ont accès à la console d'administration dans Réglages, où ils peuvent voir l'état de chaque service, gérer les espaces de travail et rechercher des mises à jour.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

La console d'administration se verrouille après cinq minutes d'inactivité, quand l'app passe en arrière-plan et quand vous la quittez. **Lock now** la verrouille immédiatement. Déverrouillez-la avec le mot de passe de votre compte ou un code à usage unique reçu par e-mail (les codes par e-mail nécessitent SMTP) ; un compte avec la connexion en deux étapes saisit aussi le code de son application d'authentification. Le reste de l'app reste connecté. Les modifications d'administration vous demandent de confirmer par une nouvelle connexion, au plus une fois toutes les 45 secondes.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

En plus de votre mot de passe, il existe trois façons de déverrouiller la console et de confirmer une modification :

- **Screen lock** dans les apps iPhone, iPad et Android, et dans l'app Mac téléchargée depuis casama.ai ou le Mac App Store. Après un déverrouillage avec une clé d'accès ou votre mot de passe, l'app propose de le configurer (ou passez par **Admin → Security**). L'appareil crée une clé dans sa puce sécurisée qui ne fonctionne qu'après Face ID, Touch ID, une empreinte digitale ou le code ou mot de passe de l'appareil ; elle signe un défi à usage unique venant de votre serveur, qui le vérifie avec la moitié publique de la clé. La clé privée ne quitte jamais l'appareil. Les appareils sont listés, et peuvent être retirés, dans **Admin → Security**. Une app Mac que vous construisez vous-même sans signature Apple ne peut pas garder une telle clé : elle ne propose donc pas cette option.
- **Verify with a passkey** là où l'app peut utiliser vos clés d'accès (le web, et les apps iPhone et Android sur les serveurs dont les clés d'accès sont pour `casama.ai`) : une seule demande Face ID, empreinte digitale ou code de l'appareil.
- **Un code PIN d'administration** de 6 chiffres, défini dans **Admin → Security**. Il est conservé sur votre serveur sous forme de hash salé, jamais sur l'appareil, et ne fait que confirmer un appareil déjà connecté. Les PIN évidents (000000, 123456, 121212 et autres) sont refusés. Cinq PIN erronés de suite le désactivent et vous envoient un e-mail ; définissez-en un nouveau ensuite. Définir, changer ou supprimer le PIN, ou ajouter un téléphone, demande Face ID sur un téléphone déjà configuré, une clé d'accès ou votre mot de passe, jamais le PIN.

Chacune de ces méthodes compte pour les deux étapes, y compris sur un compte avec une application d'authentification. Le serveur enregistre la vérification sur la session avec laquelle vous êtes connecté (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` et `/v1/admin/checks/pin`), et elle compte comme une nouvelle connexion pour cette session uniquement. Votre mot de passe sert de solution de repli, suivi du code d'authentification quand le compte a la connexion en deux étapes.

L'API exige de son côté une connexion datant de moins de cinq minutes pour les lectures d'administration et de moins d'une minute pour les modifications, ainsi que le code en deux étapes quand le compte a une application d'authentification. Le rafraîchissement du jeton ne prolonge pas ces délais : même une console active vous demande donc parfois de vous vérifier à nouveau. La même vérification d'une minute s'applique à l'approbation des actions du bot d'administration, à la création d'un code de connexion par scan en tant que propriétaire de l'instance et à la modification d'une demande de la galerie. Les appelants de l'API et de la CLI doivent s'authentifier à nouveau quand ils reçoivent `admin_reauthentication_required` ou `admin_confirmation_required` (HTTP 403). Les hooks d'authentification personnalisés doivent conserver les méthodes d'authentification `amr` signées et leurs horodatages, ainsi que la claim `aal` ; une preuve manquante est refusée, même si le jeton vient d'être émis. La vue d'ensemble réservée au propriétaire, qui sert à découvrir la console dans Réglages, reste accessible avec la session ordinaire ; ses comptes agrégés de l'instance restent visibles sans déverrouillage.

1. Ouvrez l'app Casama et dirigez-la vers votre serveur (voir la section suivante).
2. Créez un compte avec une adresse e-mail et un mot de passe.
3. Obtenez votre licence : voir [Obtenir votre licence](#get-your-license).
4. Ajoutez une clé de modèle (ou un point de terminaison de modèle local) et créez votre premier bot.

Un nouveau serveur n'envoie pas d'e-mails : commencez donc avec un mot de passe, car les liens de connexion par e-mail nécessitent [SMTP](/self-hosting/configuration#email). Les nouveaux comptes sont confirmés automatiquement tant que vous n'activez pas la confirmation par e-mail.

Pour désigner plutôt les propriétaires explicitement, mettez dans `INSTANCE_ADMIN_EMAILS` une liste d'adresses e-mail séparées par des virgules, dans le `.env` de votre dossier d'installation, puis lancez `casama selfhost up`.

## Obtenir votre licence

Tant qu'il n'a pas de licence, un nouveau serveur est en mode configuration : vous pouvez vous connecter, vérifier son état et saisir une licence. Rien d'autre ne fonctionne encore.

- **Licence personnelle :** ouvrez l'app Casama connectée à votre serveur et connectez-vous avec votre compte Casama quand elle vous propose votre licence personnelle gratuite, ou lancez `casama selfhost license personal` sur le serveur.
- **Licence professionnelle ou d'essai :** saisissez la clé que vous avez reçue.

Voir [Licences](/self-hosting/licenses).

## Connecter les apps et la CLI

**Dans l'app** (iOS, iPadOS, Android, macOS, Windows, Linux) :

1. Sur l'écran de connexion, appuyez sur **Plus d'options**.
2. Appuyez sur la puce **Serveur**, qui affiche le serveur actuel.
3. Saisissez l'adresse de votre serveur, par exemple `https://casama.example.com`, et appuyez sur **Connecter**.

L'app retient l'adresse. Si elle ne peut pas joindre un serveur, l'écran d'erreur propose aussi **Utiliser un autre serveur**.

**Avec la CLI :**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

Vous pouvez aussi passer l'adresse pour une seule commande avec l'option globale `--api` (`casama --api https://casama.example.com login --email you@example.com`) ou définir `CASAMA_API_URL`.

## Renforcement pour la production

### Utiliser gVisor pour les ordinateurs

gVisor (`runsc`) donne à chaque ordinateur sa propre frontière de noyau. Installez-le sur l'hôte Linux et enregistrez-le auprès de Docker (voir la documentation de gVisor), puis vérifiez que Docker le liste :

```sh
docker info | grep -i runsc
```

Une première installation le prend en compte automatiquement. Sur une installation existante, définissez-le vous-même :

1. Dans le `.env` de votre dossier d'installation, définissez `SANDBOX_RUNTIME=runsc`.
2. Lancez `casama selfhost up`.

Les nouveaux ordinateurs démarrent sous gVisor. Les ordinateurs en marche gardent leur runtime jusqu'à leur prochaine mise en veille et leur réveil.

Sans gVisor, les ordinateurs utilisent le runtime par défaut de Docker (runc) avec les autres protections : un utilisateur non root, un système de fichiers racine en lecture seule, aucune capability, `no-new-privileges`, un réseau par ordinateur, le proxy de sortie et des limites de ressources.

### Faire tourner les ordinateurs sur un second hôte

Pour les serveurs publics, gardez le code non fiable et le socket Docker hors de la machine qui contient vos données. Faites tourner le superviseur, le proxy de sortie et le relais TURN sur un second hôte, et dirigez l'API et le worker vers lui via un réseau privé ou WireGuard. Voir [Faire tourner les ordinateurs sur un hôte séparé](/self-hosting/operations#run-computers-on-a-separate-host).

### Pare-feu

- N'autorisez en entrée que 80/tcp, 443/tcp et 3478 (UDP et TCP). N'autorisez 8790/tcp que si vous servez les pages sur un port.
- Gardez Grafana sur l'interface de bouclage et accédez-y via un tunnel SSH.
- N'exposez jamais sur Internet le superviseur (8788), le port interne de l'API (8787) ni Postgres.
- Les ports publiés par Docker contournent certains pare-feu de l'hôte (ufw, par exemple). Vérifiez depuis une autre machine que seuls les ports ci-dessus répondent.

### Autres vérifications

- Servez les pages depuis leur propre domaine, pour que les pages des bots ne partagent jamais d'origine avec Casama. Voir [Pages](/self-hosting/configuration#core-and-urls).
- Activez la confirmation par e-mail et configurez [SMTP](/self-hosting/configuration#email).
- Limitez qui peut s'inscrire avec `DISABLE_SIGNUP` ou la [liste d'autorisation des inscriptions](/self-hosting/configuration#sign-ups-and-allowlists).
- Mettez en place des [sauvegardes chiffrées](/self-hosting/operations#back-up-your-server) et copiez-les hors de la machine.
- Envisagez le [chiffrement au repos](/self-hosting/configuration#encryption-keys) pour le contenu des espaces de travail.
- Gardez `COMPUTER_HOST_MEMORY_GB` à une valeur que la machine peut supporter. Voir [Capacité du serveur](/self-hosting/operations#server-capacity).

## Pas dans cette version

Un chart Helm pour Kubernetes est prévu pour une version ultérieure. Aujourd'hui, l'installation serveur se fait avec Docker Compose.

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Licences](/self-hosting/licenses)
- [Mises à jour et retour en arrière](/self-hosting/updates)
- [Configuration](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
- [Dépannage](/self-hosting/troubleshooting)
