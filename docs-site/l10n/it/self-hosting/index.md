# Self-hosting

::: info Disponibile dalla prossima release
Il self-hosting torna con la prossima release. Finché non sarà pubblicata, i download, i comandi e i pulsanti dell'app in queste pagine non sono ancora disponibili.
:::

Casama funziona su Casama Cloud, oppure sul tuo computer o server. In self-hosting, un solo computer con Docker esegue l'intero stack: Supabase (Postgres, Auth, REST e Realtime), l'API e il worker di Casama, il supervisor della sandbox e il proxy di uscita per i computer dei bot, il relay TURN per la visualizzazione in diretta e Caddy per HTTPS. Porti le tue chiavi dei modelli oppure un modello che esegui tu.

## Personale e aziendale

| | Personale | Aziendale |
| --- | --- | --- |
| **Per** | Una persona, uso personale. Non per lavoro o per un'azienda | Lavoro e aziende |
| **Prezzo** | Gratuita | 29 $ per utente attivo al mese, o 24 $ al mese con fatturazione annuale. [Contattaci](mailto:partners@casama.ai) |
| **Come ottenerla** | Accedi con il tuo account Casama | Una chiave aziendale. Una chiave di prova di 30 giorni si ottiene da [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Persone** | Un membro | Utenti attivi fino ai posti della licenza |
| **Bot** | Quanti ne regge il tuo computer | Quanti ne regge il tuo computer |
| **Modelli** | Le chiavi dei tuoi provider ed endpoint compatibili con OpenAI, compresi quelli locali, gratis. Oppure i [modelli di Casama Cloud](/self-hosting/casama-link-cloud) con qualsiasi piano Cloud | Le chiavi dei tuoi provider ed endpoint compatibili con OpenAI, gratis. Oppure i [modelli di Casama Cloud](/self-hosting/casama-link-cloud) con qualsiasi piano Cloud |
| **Condivisione dello spazio di lavoro, SSO, esportazione dei log di audit** | No | Aziendale. SSO e inoltro dei log di audit sono inclusi con le licenze annuali |

Una licenza personale include un indirizzo [Casama Link](/self-hosting/remote-access) per il telefono. Una licenza si rinnova da sola online. Quando scade, i tuoi dati restano tuoi da leggere ed esportare. Vedi [Licenze](/self-hosting/licenses).

## Cosa è open source e cosa no

Le app di Casama, `computerd`, gli SDK, la CLI e il server MCP sono open source (AGPL-3.0 e Apache-2.0), così come tutto ciò che decide cosa può fare un bot: le regole di sicurezza, il computer del bot e la sua protezione di rete. Casama Cloud funziona con il Casama Engine, che non è open source.

Per eseguire tu l'engine, lo installi come immagini container firmate sotto licenza. Le immagini non richiedono l'accesso a un registry. Le parti open source, comprese le immagini dei computer e il proxy di uscita, sono create dal codice sorgente pubblico. Vedi [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Due modi per installare

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Sul tuo computer](/self-hosting/desktop):** un clic nell'app per Mac scaricata da casama.ai, oppure nell'app desktop per Windows o Linux.
- **[Su un server](/self-hosting/server):** la release self-host da GitHub, installata con `install.sh` o `casama selfhost install`.

Poi vedi [Aggiornamenti e rollback](/self-hosting/updates), [Cosa torna a casa](/self-hosting/what-goes-home), [Configurazione](/self-hosting/configuration) e [Operazioni](/self-hosting/operations).

## Cosa ottieni

L'installazione avvia questi servizi con Docker Compose (progetto `casama-selfhost`, così non entra mai in conflitto con un altro stack Casama sulla stessa macchina):

| Servizio         | Cosa fa                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | L'unico indirizzo pubblico. Ottiene automaticamente i certificati TLS e instrada le richieste all'API, a Supabase o alla web app. |
| `api`           | L'API di Casama (porta 8787 dentro lo stack), più Pages sulla porta 8790.                                         |
| `worker`        | Esegue i bot: chat, routine, memoria, connessioni e attività pianificate.                                          |
| `db`            | Supabase Postgres 17. Contiene tutti i dati, compresi i segreti crittografati in Supabase Vault.                         |
| `auth`          | Supabase Auth (account, accesso, accesso in due passaggi, SSO SAML).                                               |
| `rest`          | PostgREST, usato dalle app per le letture.                                                                       |
| `realtime`      | Supabase Realtime, che trasmette alle app gli aggiornamenti delle chat e delle esecuzioni.                                           |
| `kong`          | Il gateway di Supabase davanti ad Auth, REST e Realtime.                                                    |
| `migrate`       | Viene eseguito una volta a ogni avvio. Aspetta Auth e Realtime, poi applica le migrazioni del database di Casama.             |
| `supervisor`    | Crea, sospende e riattiva i computer dei bot. L'unico servizio con accesso al socket Docker.                   |
| `egress`        | L'unica strada dai computer verso Internet. Blocca gli indirizzi privati, di loopback e dei metadati cloud.        |
| `turn`          | Un relay coturn per la visualizzazione in diretta dei computer desktop.                                                           |

I profili Compose facoltativi aggiungono altri servizi:

| Profilo      | Servizi                                   | Si attiva con                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter e Grafana      | L'opzione `--monitoring` dell'installer                |
| `search`     | SearXNG, ricerca web gratuita per i bot          | L'opzione `--search` dell'installer                            |
| `backup`     | Backup esterni giornalieri                     | L'opzione `--backups` dell'installer                           |
| `link`       | `connector`: il tunnel di Casama Link, un indirizzo pubblico senza dominio | `casama selfhost remote on`, vedi [Usa il tuo server sul telefono](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, per **Esporta PDF** sulle pagine     | Vedi [PDF delle pagine](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, archiviazione oggetti compatibile con S3    | Vedi [Archiviazione oggetti](/self-hosting/configuration#object-storage) |

Il percorso di una richiesta:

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

I computer dei bot sono container Docker chiamati `casama-c-<id>`. Girano come utente non root con un filesystem root in sola lettura, nessuna capability Linux, limiti di CPU, memoria e processi, e una rete privata la cui unica via d'uscita è il proxy di uscita. Vedi [Provider di computer](/self-hosting/computers) per i dettagli e per eseguire i computer su E2B, Daytona, Kubernetes e altri.

## Vedi anche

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
- [Agente IA self-hosted con Docker, passo dopo passo](https://casama.ai/learn/how-to-self-host-an-ai-agent) (su casama.ai)
