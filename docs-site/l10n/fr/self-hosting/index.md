# Auto-hébergement

::: info Disponible à partir de la prochaine version
L'auto-hébergement revient avec la prochaine version. D'ici là, les téléchargements, commandes et boutons de l'app décrits dans ces pages ne sont pas encore disponibles.
:::

Casama tourne sur Casama Cloud, ou sur votre propre ordinateur ou serveur. En auto-hébergement, une seule machine avec Docker fait tourner toute la pile : Supabase (Postgres, Auth, REST et Realtime), l'API et le worker Casama, le superviseur de sandbox et le proxy de sortie pour les ordinateurs des bots, le relais TURN pour la vue en direct, et Caddy pour le HTTPS. Vous apportez vos propres clés de modèle ou un modèle que vous faites tourner vous-même.

## Personnelle et professionnelle

| | Personnelle | Professionnelle |
| --- | --- | --- |
| **Pour qui** | Une personne, usage personnel. Pas pour le travail ni pour une entreprise | Travail et entreprises |
| **Prix** | Gratuit | 29 $ par utilisateur actif et par mois, ou 24 $ par mois facturés annuellement. [Contactez-nous](mailto:partners@casama.ai) |
| **Comment l'obtenir** | Connectez-vous avec votre compte Casama | Une clé professionnelle. Une clé d'essai de 30 jours s'obtient sur [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Personnes** | Un seul membre | Des utilisateurs actifs, jusqu'au nombre de places de la licence |
| **Bots** | Autant que votre machine peut en faire tourner | Autant que votre machine peut en faire tourner |
| **Modèles** | Vos propres clés de fournisseur et points de terminaison compatibles OpenAI, locaux compris, gratuitement. Ou les [modèles Casama Cloud](/self-hosting/casama-link-cloud) avec n'importe quel forfait Cloud | Vos propres clés de fournisseur et points de terminaison compatibles OpenAI, gratuitement. Ou les [modèles Casama Cloud](/self-hosting/casama-link-cloud) avec n'importe quel forfait Cloud |
| **Partage d'espace de travail, SSO, export d'audit** | Non | Professionnelle. Le SSO et le transfert d'audit sont inclus avec les licences annuelles |

Une licence personnelle inclut une adresse [Casama Link](/self-hosting/remote-access) pour votre téléphone. Une licence se renouvelle d'elle-même en ligne. Quand elle expire, vos données restent à vous : vous pouvez toujours les lire et les exporter. Voir [Licences](/self-hosting/licenses).

## Ce qui est open source et ce qui ne l'est pas

Les apps de Casama, `computerd`, les SDK, la CLI et le serveur MCP sont open source (AGPL-3.0 et Apache-2.0), tout comme tout ce qui décide de ce qu'un bot a le droit de faire : les règles de sécurité, l'ordinateur du bot et sa protection réseau. Casama Cloud tourne sur le Casama Engine, qui n'est pas open source.

Pour faire tourner le moteur vous-même, vous l'installez sous forme d'images de conteneur signées, sous licence. Les images ne demandent aucune connexion à un registre. Les parties open source, dont les images d'ordinateur et le proxy de sortie, sont construites à partir du code source public. Voir [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Deux façons d'installer

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Sur votre ordinateur](/self-hosting/desktop) :** un clic dans l'app Mac téléchargée depuis casama.ai, ou dans l'app de bureau Windows ou Linux.
- **[Sur un serveur](/self-hosting/server) :** la version d'auto-hébergement publiée sur GitHub, installée avec `install.sh` ou `casama selfhost install`.

Consultez ensuite [Mises à jour et retour en arrière](/self-hosting/updates), [Ce qui est envoyé chez nous](/self-hosting/what-goes-home), [Configuration](/self-hosting/configuration) et [Exploitation](/self-hosting/operations).

## Ce que vous obtenez

L'installation démarre ces services avec Docker Compose (projet `casama-selfhost`, pour ne jamais entrer en conflit avec une autre pile Casama sur la même machine) :

| Service         | Rôle                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | L'unique adresse publique. Obtient automatiquement les certificats TLS et route les requêtes vers l'API, Supabase ou l'app web. |
| `api`           | L'API Casama (port 8787 à l'intérieur de la pile), plus les pages sur le port 8790.                                         |
| `worker`        | Fait tourner les bots : conversations, routines, mémoire, connexions et tâches planifiées.                                          |
| `db`            | Supabase Postgres 17. Contient toutes les données, y compris les secrets chiffrés dans Supabase Vault.                         |
| `auth`          | Supabase Auth (comptes, connexion, connexion en deux étapes, SSO SAML).                                               |
| `rest`          | PostgREST, utilisé par les apps pour les lectures.                                                                       |
| `realtime`      | Supabase Realtime, qui diffuse aux apps les mises à jour des conversations et des exécutions.                                           |
| `kong`          | La passerelle Supabase devant Auth, REST et Realtime.                                                    |
| `migrate`       | S'exécute une fois à chaque démarrage. Attend Auth et Realtime, puis applique les migrations de base de données de Casama.             |
| `supervisor`    | Crée, met en veille et réveille les ordinateurs des bots. Le seul service qui a accès au socket Docker.                   |
| `egress`        | La seule route des ordinateurs vers Internet. Bloque les adresses privées, de bouclage et de métadonnées cloud.        |
| `turn`          | Un relais coturn pour la vue en direct des ordinateurs avec bureau.                                                           |

Des profils Compose facultatifs en ajoutent d'autres :

| Profil      | Services                                   | S'active avec                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter et Grafana      | L'option `--monitoring` de l'installateur                |
| `search`     | SearXNG, une recherche web gratuite pour les bots          | L'option `--search` de l'installateur                            |
| `backup`     | Sauvegardes quotidiennes hors site                     | L'option `--backups` de l'installateur                           |
| `link`       | `connector` : le tunnel de Casama Link, une adresse publique sans nom de domaine | `casama selfhost remote on`, voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, pour **Exporter en PDF** sur les pages     | Voir [PDF des pages](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, un stockage d'objets compatible S3    | Voir [Stockage d'objets](/self-hosting/configuration#object-storage) |

Le parcours d'une requête :

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Les ordinateurs des bots sont des conteneurs Docker nommés `casama-c-<id>`. Ils tournent avec un utilisateur non root, un système de fichiers racine en lecture seule, aucune capability Linux, des limites de CPU, de mémoire et de processus, et un réseau privé dont la seule sortie est le proxy de sortie. Voir [Fournisseurs d'ordinateurs](/self-hosting/computers) pour les détails et pour faire tourner les ordinateurs sur E2B, Daytona, Kubernetes et d'autres.

## Voir aussi

- [Installer sur votre ordinateur](/self-hosting/desktop)
- [Installer sur un serveur](/self-hosting/server)
- [Licences](/self-hosting/licenses)
- [Mises à jour et retour en arrière](/self-hosting/updates)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home)
- [Configuration](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
- [Fournisseurs d'ordinateurs](/self-hosting/computers)
- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
- [Modèles, ordinateurs et crédits Casama Cloud](/self-hosting/casama-link-cloud)
- [Passer à Casama Cloud](/self-hosting/move-to-cloud)
- [Dépannage](/self-hosting/troubleshooting)
- [Démarrage rapide](/quick-start)
- [CLI](/develop/cli)
- [Auto-héberger un agent IA avec Docker, étape par étape](https://casama.ai/learn/how-to-self-host-an-ai-agent) (sur casama.ai)
