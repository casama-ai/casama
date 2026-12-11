# Self-hosting

Casama gira su Casama Cloud, oppure sul tuo computer o server. In self-hosting, un solo computer con Docker esegue l'intero stack: Supabase (Postgres, Auth, REST e Realtime), l'API e il worker di Casama, il supervisor della sandbox e il proxy di uscita per i computer dei bot, il relay TURN per la visualizzazione live e Caddy per HTTPS. Porti le tue chiavi per i modelli o un modello che esegui tu.

## Personal e Business

| | Personal | Business |
| --- | --- | --- |
| **Per** | Una persona, uso personale. Non per il lavoro o per un'attività | Lavoro e aziende |
| **Prezzo** | Gratuito | $29 per persona attiva al mese, oppure $24 al mese con fatturazione annuale. [Contattaci](mailto:partners@casama.ai) |
| **Come ottenerlo** | Accedi con il tuo account Casama | Una chiave Business. Una chiave di prova di 30 giorni si ottiene su [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Persone** | Un membro | Persone attive fino al numero di posti della licenza |
| **Bot** | Quanti ne regge il tuo computer | Quanti ne regge il tuo computer |
| **Modelli** | Le chiavi dei tuoi provider ed endpoint compatibili con OpenAI, compresi quelli locali, gratis. Oppure i [modelli di Casama Cloud](/self-hosting/casama-link-cloud) con qualsiasi piano Cloud | Le chiavi dei tuoi provider ed endpoint compatibili con OpenAI, gratis. Oppure i [modelli di Casama Cloud](/self-hosting/casama-link-cloud) con qualsiasi piano Cloud |
| **Condivisione dello spazio di lavoro, SSO, esportazione audit** | No | Business. SSO e inoltro dell'audit sono inclusi nelle licenze annuali |

Una licenza Personal include un indirizzo [Casama Link](/self-hosting/remote-access) per il tuo telefono. Una licenza si rinnova da sola online. Quando una scade, i tuoi dati restano tuoi: puoi leggerli ed esportarli. Vedi [Licenze](/self-hosting/licenses).

## Cosa è aperto e cosa è chiuso

Le app di Casama, `computerd`, gli SDK, la CLI e il server MCP sono open source (AGPL-3.0 e Apache-2.0), così come tutto ciò che decide cosa può fare un bot: le regole di sicurezza, il computer del bot e la sua protezione di rete. Casama Cloud gira su Casama Engine, che non è open source.

Per eseguire il motore da solo, lo installi come immagini container firmate, con una licenza. Le immagini non richiedono il login a un registry. Le parti aperte, comprese le immagini dei computer e il proxy di uscita, vengono compilate dal sorgente pubblico. Vedi [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Due modi per installare

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Sul tuo computer](/self-hosting/desktop):** un clic nell'app per Mac scaricata da casama.ai, oppure nell'app desktop per Windows o Linux.
- **[Su un server](/self-hosting/server):** la release self-hosted da GitHub, installata con `install.sh` o `casama selfhost install`.

Poi vedi [Aggiornamenti e rollback](/self-hosting/updates), [Cosa torna a casa](/self-hosting/what-goes-home), [Configurazione](/self-hosting/configuration) e [Operazioni](/self-hosting/operations).

## Cosa ricevi

L'installazione avvia questi servizi con Docker Compose (progetto `casama-selfhost`, così non entra mai in conflitto con un altro stack Casama sullo stesso computer):

| Servizio         | Cosa fa                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | L'unico indirizzo pubblico. Ottiene i certificati TLS in automatico e instrada le richieste verso l'API, Supabase o l'app web. |
| `api`           | L'API di Casama (porta 8787 dentro lo stack), più le pagine sulla porta 8790.                                         |
| `worker`        | Esegue i bot: chat, routine, memoria, connessioni e attività pianificate.                                          |
| `db`            | Supabase Postgres 17. Contiene tutti i dati, compresi i segreti cifrati in Supabase Vault.                         |
| `auth`          | Supabase Auth (account, accesso, accesso in due passaggi, SAML SSO).                                               |
| `rest`          | PostgREST, usato dalle app per le letture.                                                                       |
| `realtime`      | Supabase Realtime, che invia alle app gli aggiornamenti di chat ed esecuzioni.                                           |
| `kong`          | Il gateway di Supabase davanti ad Auth, REST e Realtime.                                                    |
| `migrate`       | Si esegue una volta a ogni avvio. Aspetta Auth e Realtime, poi applica le migrazioni del database di Casama.             |
| `supervisor`    | Crea, mette in sospensione e risveglia i computer dei bot. L'unico servizio con accesso al socket Docker.                   |
| `egress`        | L'unica via dai computer a internet. Blocca gli indirizzi privati, di loopback e dei metadati cloud.        |
| `turn`          | Un relay coturn per la visualizzazione live dei computer desktop.                                                           |

I profili Compose facoltativi ne aggiungono altri:

| Profilo      | Servizi                                   | Attivalo con                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter e Grafana      | L'opzione `--monitoring` dell'installer                |
| `search`     | SearXNG, ricerca web gratuita per i bot          | L'opzione `--search` dell'installer                            |
| `backup`     | Backup giornalieri esterni                     | L'opzione `--backups` dell'installer                           |
| `link`       | `connector`: il tunnel di Casama Link, un indirizzo pubblico senza dominio | `casama selfhost remote on`, vedi [Usa il tuo server sul telefono](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, per **Esporta PDF** sulle pagine     | Vedi [PDF delle pagine](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, archiviazione di oggetti compatibile con S3    | Vedi [Archiviazione oggetti](/self-hosting/configuration#object-storage) |

Come viaggia una richiesta:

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

I computer dei bot sono container Docker chiamati `casama-c-<id>`. Girano come utente non root, con un filesystem root in sola lettura, senza capability Linux, con limiti di CPU, memoria e processi, e in una rete privata il cui unico sbocco è il proxy di uscita. Vedi [Provider di computer](/self-hosting/computers) per i dettagli e per eseguire i computer su E2B, Daytona, Kubernetes e altri.

## Correlati

- [Installa sul tuo computer](/self-hosting/desktop)
- [Installa su un server](/self-hosting/server)
- [Licenze](/self-hosting/licenses)
- [Aggiornamenti e rollback](/self-hosting/updates)
- [Cosa torna a casa](/self-hosting/what-goes-home)
- [Configurazione](/self-hosting/configuration)
- [Operazioni](/self-hosting/operations)
- [Provider di computer](/self-hosting/computers)
- [Usa il tuo server sul telefono](/self-hosting/remote-access)
- [Modelli, computer e crediti di Casama Cloud](/self-hosting/casama-link-cloud)
- [Passa a Casama Cloud](/self-hosting/move-to-cloud)
- [Risoluzione dei problemi](/self-hosting/troubleshooting)
- [Avvio rapido](/quick-start)
- [CLI](/develop/cli)
- [Bot IA self-hosted con Docker, passo dopo passo](https://casama.ai/learn/how-to-self-host-an-ai-agent) (su casama.ai)
