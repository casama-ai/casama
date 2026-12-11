# Auto-hébergement

Casama fonctionne sur Casama Cloud, ou sur votre propre ordinateur ou serveur. En auto-hébergement, un seul ordinateur avec Docker fait tourner toute la pile : Supabase (Postgres, Auth, REST et Realtime), l'API et le worker de Casama, le superviseur de bac à sable et le proxy de sortie pour les ordinateurs des bots, le relais TURN pour la vue en direct et Caddy pour le HTTPS. Vous apportez vos propres clés de modèles ou un modèle que vous exécutez vous-même.

## Personal et Business

| | Personal | Business |
| --- | --- | --- |
| **Pour** | Une personne, usage personnel. Pas pour le travail ni pour une entreprise | Travail et entreprises |
| **Prix** | Gratuit | $29 par personne active et par mois, ou $24 par mois facturés annuellement. [Contactez-nous](mailto:partners@casama.ai) |
| **Comment l'obtenir** | Connectez-vous avec votre compte Casama | Une clé Business. Une clé d'essai de 30 jours s'obtient sur [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Personnes** | Un membre | Des personnes actives, jusqu'au nombre de places de la licence |
| **Bots** | Autant que votre ordinateur peut en faire tourner | Autant que votre ordinateur peut en faire tourner |
| **Modèles** | Vos propres clés de fournisseur et points de terminaison compatibles OpenAI, locaux compris, gratuitement. Ou les [modèles Casama Cloud](/self-hosting/casama-link-cloud) avec n'importe quel forfait Cloud | Vos propres clés de fournisseur et points de terminaison compatibles OpenAI, gratuitement. Ou les [modèles Casama Cloud](/self-hosting/casama-link-cloud) avec n'importe quel forfait Cloud |
| **Partage d'espace de travail, SSO, export d'audit** | Non | Business. Le SSO et le transfert d'audit sont fournis avec les licences annuelles |

Une licence Personal inclut une adresse [Casama Link](/self-hosting/remote-access) pour votre téléphone. Une licence se renouvelle toute seule en ligne. Quand l'une arrive à expiration, vos données restent à vous : vous pouvez les lire et les exporter. Voir [Licences](/self-hosting/licenses).

## Ce qui est ouvert et ce qui est fermé

Les apps de Casama, `computerd`, les SDK, la CLI et le serveur MCP sont open source (AGPL-3.0 et Apache-2.0), tout comme tout ce qui décide de ce qu'un bot peut faire : les règles de sécurité, l'ordinateur du bot et sa protection réseau. Casama Cloud tourne sur Casama Engine, qui n'est pas open source.

Pour exécuter vous-même le moteur, vous l'installez sous forme d'images de conteneur signées, sous licence. Les images ne demandent aucune connexion à un registre. Les parties ouvertes, dont les images d'ordinateur et le proxy de sortie, sont compilées à partir du code source public. Voir [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Deux façons d'installer

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Sur votre ordinateur](/self-hosting/desktop) :** un clic dans l'app Mac téléchargée depuis casama.ai, ou dans l'app de bureau Windows ou Linux.
- **[Sur un serveur](/self-hosting/server) :** la version d'auto-hébergement depuis GitHub, installée avec `install.sh` ou `casama selfhost install`.

Voir ensuite [Mises à jour et retour arrière](/self-hosting/updates), [Ce qui est envoyé chez nous](/self-hosting/what-goes-home), [Configuration](/self-hosting/configuration) et [Exploitation](/self-hosting/operations).

## Ce que vous obtenez

L'installation lance ces services avec Docker Compose (projet `casama-selfhost`, pour ne jamais entrer en conflit avec une autre pile Casama sur le même ordinateur) :

| Service         | Ce qu'il fait                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | La seule adresse publique. Obtient automatiquement les certificats TLS et dirige les requêtes vers l'API, Supabase ou l'app web. |
| `api`           | L'API de Casama (port 8787 dans la pile), plus les pages sur le port 8790.                                         |
| `worker`        | Exécute les bots : chats, routines, mémoire, connexions et tâches planifiées.                                          |
| `db`            | Supabase Postgres 17. Contient toutes les données, y compris les secrets chiffrés dans Supabase Vault.                         |
| `auth`          | Supabase Auth (comptes, connexion, connexion en deux étapes, SSO SAML).                                               |
| `rest`          | PostgREST, utilisé par les apps pour la lecture.                                                                       |
| `realtime`      | Supabase Realtime, qui diffuse aux apps les mises à jour des chats et des exécutions.                                           |
| `kong`          | La passerelle Supabase devant Auth, REST et Realtime.                                                    |
| `migrate`       | S'exécute une fois à chaque démarrage. Attend Auth et Realtime, puis applique les migrations de la base de données de Casama.             |
| `supervisor`    | Crée, met en veille et réveille les ordinateurs des bots. C'est le seul service qui a accès au socket Docker.                   |
| `egress`        | La seule route des ordinateurs vers internet. Bloque les adresses privées, de bouclage (loopback) et de métadonnées cloud.        |
| `turn`          | Un relais coturn pour la vue en direct des ordinateurs de bureau.                                                           |

Des profils Compose facultatifs en ajoutent d'autres :

| Profil      | Services                                   | À activer avec                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter et Grafana      | L'option `--monitoring` de l'installateur                |
| `search`     | SearXNG, recherche web gratuite pour les bots          | L'option `--search` de l'installateur                            |
| `backup`     | Sauvegardes quotidiennes hors site                     | L'option `--backups` de l'installateur                           |
| `link`       | `connector` : le tunnel de Casama Link, une adresse publique sans nom de domaine | `casama selfhost remote on`, voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, pour **Exporter en PDF** sur les pages     | Voir [PDF de pages](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, stockage d'objets compatible S3    | Voir [Stockage d'objets](/self-hosting/configuration#object-storage) |

Parcours d'une requête :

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

Les ordinateurs des bots sont des conteneurs Docker nommés `casama-c-<id>`. Ils s'exécutent avec un utilisateur non root, un système de fichiers racine en lecture seule, sans capacités Linux, avec des limites de CPU, de mémoire et de processus, et dans un réseau privé dont l'unique sortie est le proxy de sortie. Voir [Fournisseurs d'ordinateurs](/self-hosting/computers) pour les détails et pour exécuter des ordinateurs sur E2B, Daytona, Kubernetes et d'autres.

## Voir aussi

- [Installer sur votre ordinateur](/self-hosting/desktop)
- [Installer sur un serveur](/self-hosting/server)
- [Licences](/self-hosting/licenses)
- [Mises à jour et retour arrière](/self-hosting/updates)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home)
- [Configuration](/self-hosting/configuration)
- [Exploitation](/self-hosting/operations)
- [Fournisseurs d'ordinateurs](/self-hosting/computers)
- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
- [Modèles, ordinateurs et crédits de Casama Cloud](/self-hosting/casama-link-cloud)
- [Passer à Casama Cloud](/self-hosting/move-to-cloud)
- [Dépannage](/self-hosting/troubleshooting)
- [Démarrage rapide](/quick-start)
- [CLI](/develop/cli)
- [Un bot IA auto-hébergé avec Docker, pas à pas](https://casama.ai/learn/how-to-self-host-an-ai-agent) (sur casama.ai)
