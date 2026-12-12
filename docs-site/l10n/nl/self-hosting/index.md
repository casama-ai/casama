# Zelf hosten

Casama draait op Casama Cloud, of op je eigen computer of server. Zelf gehost draait één machine met Docker de hele stack: Supabase (Postgres, Auth, REST en Realtime), de API en worker van Casama, de sandbox-supervisor en egress-proxy voor botcomputers, het TURN-relay voor liveweergave en Caddy voor HTTPS. Je brengt je eigen modelsleutels mee of een model dat je zelf draait.

## Persoonlijk en zakelijk

| | Persoonlijk | Zakelijk |
| --- | --- | --- |
| **Voor** | Eén persoon, persoonlijk gebruik. Niet voor werk of een bedrijf | Werk en bedrijven |
| **Prijs** | Gratis | $29 per actieve gebruiker per maand, of $24 per maand bij jaarlijkse facturering. [Neem contact met ons op](mailto:partners@casama.ai) |
| **Hoe je het krijgt** | Log in met je Casama-account | Een zakelijke sleutel. Een proefsleutel voor 30 dagen komt van [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Mensen** | Eén lid | Actieve gebruikers tot aan het aantal plekken op de licentie |
| **Bots** | Zoveel als je machine draait | Zoveel als je machine draait |
| **Modellen** | Je eigen providersleutels en OpenAI-compatibele endpoints, ook lokale, gratis. Of [Casama Cloud-modellen](/self-hosting/casama-link-cloud) met elk Cloud-abonnement | Je eigen providersleutels en OpenAI-compatibele endpoints, gratis. Of [Casama Cloud-modellen](/self-hosting/casama-link-cloud) met elk Cloud-abonnement |
| **Werkruimte delen, SSO, auditexport** | Nee | Zakelijk. SSO en auditdoorsturing zitten bij jaarlicenties |

Een persoonlijke licentie bevat een [Casama Link](/self-hosting/remote-access)-adres voor je telefoon. Een licentie verlengt zichzelf online. Als er een afloopt, blijven je gegevens van jou om te lezen en te exporteren. Zie [Licenties](/self-hosting/licenses).

## Wat open is en wat gesloten

De apps van Casama, `computerd`, SDK’s, CLI en MCP-server zijn open source (AGPL-3.0 en Apache-2.0), en dat geldt ook voor alles wat bepaalt wat een bot mag doen: de veiligheidsregels, de computer van de bot en de netwerkbescherming ervan. Casama Cloud draait op de Casama Engine, die niet open source is.

Om de engine zelf te draaien installeer je hem als ondertekende containerimages onder een licentie. De images hebben geen registry-login nodig. De open delen, waaronder de computerimages en de egress-proxy, worden uit de openbare broncode gebouwd. Zie [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Twee manieren om te installeren

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Op je computer](/self-hosting/desktop):** één klik in de Mac-app die van casama.ai is gedownload, of in de desktopapp voor Windows of Linux.
- **[Op een server](/self-hosting/server):** de zelfhost-release van GitHub, geïnstalleerd met `install.sh` of `casama selfhost install`.

Zie daarna [Updates en terugdraaien](/self-hosting/updates), [Wat naar huis gaat](/self-hosting/what-goes-home), [Configuratie](/self-hosting/configuration) en [Beheer](/self-hosting/operations).

## Wat je krijgt

De installatie start deze services met Docker Compose (project `casama-selfhost`, zodat het nooit botst met een andere Casama-stack op dezelfde machine):

| Service         | Wat het doet                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Het ene openbare adres. Haalt automatisch TLS-certificaten op en routeert verzoeken naar de API, Supabase of de webapp. |
| `api`           | De Casama API (poort 8787 binnen de stack), plus Pagina’s op poort 8790.                                         |
| `worker`        | Draait bots: chats, routines, geheugen, koppelingen en geplande taken.                                          |
| `db`            | Supabase Postgres 17. Bevat alle gegevens, inclusief versleutelde geheimen in Supabase Vault.                         |
| `auth`          | Supabase Auth (accounts, inloggen, inloggen in twee stappen, SAML-SSO).                                               |
| `rest`          | PostgREST, door de apps gebruikt om te lezen.                                                                       |
| `realtime`      | Supabase Realtime, dat chat- en uitvoeringsupdates naar de apps streamt.                                           |
| `kong`          | De Supabase-gateway vóór Auth, REST en Realtime.                                                    |
| `migrate`       | Draait bij elke start één keer. Wacht op Auth en Realtime en past daarna de databasemigraties van Casama toe.             |
| `supervisor`    | Maakt botcomputers aan, laat ze slapen en wekt ze. De enige service met toegang tot de Docker-socket.                   |
| `egress`        | De enige route van computers naar het internet. Blokkeert private adressen, loopback en cloudmetadata-adressen.        |
| `turn`          | Een coturn-relay voor liveweergave van desktopcomputers.                                                           |

Optionele Compose-profielen voegen meer toe:

| Profiel      | Services                                   | Aanzetten met                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter en Grafana      | De installatieoptie `--monitoring`                |
| `search`     | SearXNG, gratis webzoeken voor bots          | De installatieoptie `--search`                            |
| `backup`     | Dagelijkse externe back-ups                     | De installatieoptie `--backups`                           |
| `link`       | `connector`: de tunnel van Casama Link, een openbaar adres zonder domein | `casama selfhost remote on`, zie [Je server op je telefoon gebruiken](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, voor **Pdf exporteren** op pagina’s     | Zie [Pagina-pdf’s](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, S3-compatibele objectopslag    | Zie [Objectopslag](/self-hosting/configuration#object-storage) |

Hoe een verzoek verloopt:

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

Botcomputers zijn Docker-containers met de naam `casama-c-<id>`. Ze draaien als niet-rootgebruiker met een alleen-lezen rootbestandssysteem, geen Linux-capabilities, limieten voor CPU, geheugen en processen, en een privénetwerk waarvan de enige uitgang de egress-proxy is. Zie [Computerproviders](/self-hosting/computers) voor details en voor het draaien van computers op E2B, Daytona, Kubernetes en andere.

## Gerelateerd

- [Installeren op je computer](/self-hosting/desktop)
- [Installeren op een server](/self-hosting/server)
- [Licenties](/self-hosting/licenses)
- [Updates en terugdraaien](/self-hosting/updates)
- [Wat naar huis gaat](/self-hosting/what-goes-home)
- [Configuratie](/self-hosting/configuration)
- [Beheer](/self-hosting/operations)
- [Computerproviders](/self-hosting/computers)
- [Je server op je telefoon gebruiken](/self-hosting/remote-access)
- [Casama Cloud-modellen, computers en credits](/self-hosting/casama-link-cloud)
- [Verhuizen naar Casama Cloud](/self-hosting/move-to-cloud)
- [Probleemoplossing](/self-hosting/troubleshooting)
- [Snel aan de slag](/quick-start)
- [CLI](/develop/cli)
- [Zelf gehoste AI-agent met Docker, stap voor stap](https://casama.ai/learn/how-to-self-host-an-ai-agent) (op casama.ai)
