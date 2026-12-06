# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link collega un server Casama che gestisci tu a uno spazio di lavoro Casama Cloud. Prima si chiamava Casama Connect, e la sua parte a pagamento Cloud Connect.

Ha due parti. Puoi usarne una o entrambe.

| Parte | Cosa dà al tuo server | Costo | Da dove iniziare |
| --- | --- | --- | --- |
| **Accesso remoto** | Un indirizzo `https://….casama.link` che il tuo telefono può raggiungere senza dominio né porte aperte, l’accesso scansionando un codice e le notifiche nelle app dell’App Store e di Google Play | Gratis su ogni piano. Il video dal vivo lontano dal computer è incluso da Plus in su. | [Usa il tuo server sul telefono](/self-hosting/remote-access) |
| **Computer cloud e crediti** | Computer per i bot che girano su Casama Cloud, e chiamate ai modelli pagate con i crediti di Casama Cloud | Addebitati allo spazio di lavoro cloud | [Computer cloud e crediti](/self-hosting/casama-link-cloud) |

Casama Link richiede un account Casama Cloud. Vedi [Iscriversi](/guide/getting-an-invite).

In entrambi i casi, i tuoi bot, le chat, la memoria e i file restano sul tuo server. Casama Cloud tiene traccia del server collegato (il suo nome, il suo indirizzo e quando si è fatto vivo l’ultima volta) e inoltra ciò che serve alla parte che usi: le notifiche per l’accesso remoto, i comandi dei computer e le chiamate ai modelli per la parte a pagamento.

<ReelEmbed id="i2" />

## Quale mi serve?

- **Il mio server gira sul mio Mac o PC, e voglio usarlo dal telefono.** Accesso remoto. Esegui `casama selfhost remote on`, oppure scegli **Usa sul telefono** in **Impostazioni → Casama Link** nell’app desktop.
- **Il mio server ha un suo dominio, ma le notifiche non arrivano alle app degli store.** Solo la parte notifiche dell’accesso remoto: `casama selfhost remote link`. Vedi [Collegamento senza indirizzo](/self-hosting/remote-access#link-without-an-address).
- **Non voglio ospitare i computer dei bot né gestire le chiavi dei modelli.** Computer cloud e crediti.
- **Il computer del mio server non può far girare i computer dei bot.** I computer cloud danno ai suoi bot un posto in cui funzionare. Vedi [Computer cloud e crediti](/self-hosting/casama-link-cloud).

## Chiavi

Ogni server collegato ha una chiave (`kcc_…`) in `CASAMA_CLOUD_KEY`. Cosa può fare la chiave dipende da come è stata creata:

| Creata da | Può | Consuma crediti |
| --- | --- | --- |
| Collegamento (`casama selfhost remote on` o `remote link`, oppure l’app desktop) | Mantenere un indirizzo, inviare notifiche | No |
| **Nuova chiave Casama Link** nella schermata Fatturazione di Casama Cloud | Computer cloud, crediti per i modelli | Sì |
| L’API (`POST /v1/orgs/{id}/link/keys` con `scopes`) | Qualsiasi combinazione delle quattro | Se include computer o modelli |

I proprietari e gli amministratori dello spazio di lavoro vedono i loro server collegati e le chiavi in Casama Cloud in **Impostazioni → Fatturazione**, in **Addebiti per server, server Casama Link e chiavi**. Revocare una chiave impedisce subito a quel server di usarla, e ne rimuove l’indirizzo se ne aveva uno.

## Argomenti correlati

- [Usa il tuo server sul telefono](/self-hosting/remote-access)
- [Computer cloud e crediti](/self-hosting/casama-link-cloud)
- [Self-hosting](/self-hosting/)
- [Utilizzo, budget e piani](/guide/usage)
- [Privacy e sicurezza](/guide/privacy)
