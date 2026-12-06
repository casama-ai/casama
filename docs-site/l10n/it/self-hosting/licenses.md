# Licenze

Un server Casama self-hosted funziona con una chiave di licenza. Ce ne sono di tre tipi.

| | Personale | Prova | Aziendale |
| --- | --- | --- | --- |
| **Per chi è** | Una persona, uso personale, sul tuo computer o server | Chi valuta Casama per un'azienda | Lavoro e aziende |
| **Prezzo** | Gratuita | Gratuita | 29 $ per utente attivo al mese, o 24 $ al mese con fatturazione annuale. [Contattaci](mailto:partners@casama.ai) |
| **Come ottenerla** | Accedi con il tuo account Casama | Richiedila su [casama.ai/self-hosted](https://casama.ai/self-hosted); la chiave arriva via email | Scrivi a [partners@casama.ai](mailto:partners@casama.ai); la chiave arriva via email |
| **Durata** | 30 giorni, si rinnova da sola online | 30 giorni | Come concordato |
| **Persone** | Un membro | Stabilito dalla chiave | Utenti attivi fino ai posti disponibili |

## Personale

La licenza personale è gratuita. È per una sola persona e per uso personale, non per lavoro o per un'azienda. Copre il tuo computer o il tuo server.

Include ciò che ha un utente Pro di Casama Cloud, senza i modelli di Casama Cloud: un membro, tutti i bot che il tuo computer riesce a gestire, le chiavi dei tuoi provider ed endpoint compatibili con OpenAI (compresi quelli locali) e un indirizzo [Casama Link](/self-hosting/remote-access).

Condivisione dello spazio di lavoro, single sign-on ed esportazione dei log di audit richiedono una licenza aziendale. Per invitare una seconda persona ne serve una.

**Per ottenerla**, accedi con il tuo account Casama quando il server te lo chiede. Nell'app desktop è uno dei passaggi della configurazione. Su un server, usa l'app Casama collegata a esso, oppure esegui `casama selfhost license personal`. Se non hai ancora un account Casama, puoi crearlo nello stesso passaggio: chiedere una licenza personale fa passare il tuo indirizzo email oltre la lista degli inviti.

## Aziendale

Un'azienda ha bisogno di una licenza a pagamento per ogni utente attivo: 29 $ per utente attivo al mese, o 24 $ al mese con fatturazione annuale. Un utente attivo è un membro che ha usato il server in quel mese. Scrivi a [partners@casama.ai](mailto:partners@casama.ai). Una licenza annuale può aggiungere single sign-on, inoltro dei log di audit e una chiave offline.

### Provalo prima

Inserisci il tuo indirizzo email su [casama.ai/self-hosted](https://casama.ai/self-hosted) e ti inviamo via email una chiave di prova di 30 giorni. La chiave si lega al tuo server la prima volta che si rinnova.

### Posti

Una licenza aziendale conta gli utenti attivi. Quando tutti i posti sono occupati, l'aggiunta di un membro non riesce con `license_seats` finché non hai più posti o non rimuovi qualcuno.

### Chiavi offline

Una chiave offline, inclusa in una licenza annuale, non si rinnova online. Inseriscila come qualsiasi altra chiave. Chiedine una nuova prima che scada.

## Inserire una chiave

Fai una di queste cose:

- Apri l'app Casama collegata al tuo server e scegli di inserire una chiave aziendale.
- Esegui `casama selfhost license` sul server.
- Inseriscila in `.env` come `CASAMA_LICENSE_KEY`, poi esegui `casama selfhost up`.

Finché un server non ha una licenza, chiunque possa raggiungerlo può inserire la prima. Dopo, solo un proprietario dell'istanza può cambiarla. Una chiave impostata nell'app o con la CLI viene salvata nel database e prevale su quella in `.env` quando è più recente.

## Rinnovo

Le chiavi personali e di prova durano 30 giorni. Dal ventesimo giorno il server le rinnova in background su `api.casama.ai`. Ogni tanto ha bisogno di HTTPS in uscita. Il rinnovo invia solo ciò che è elencato in [Cosa torna a casa](/self-hosting/what-goes-home).

## Quando una licenza scade

I tuoi dati non vengono mai bloccati. Accesso, lettura, esportazione e backup continuano a funzionare.

| Quando | Cosa succede |
| --- | --- |
| Prima della scadenza | Tutto funziona |
| Nei 14 giorni dopo la scadenza (periodo di tolleranza) | Tutto funziona, e un banner spiega come rinnovare |
| Dopo il periodo di tolleranza | Le nuove esecuzioni dei bot si fermano con `license_expired`. Lettura, esportazione e backup continuano a funzionare |

Rinnova o inserisci una nuova chiave e i bot tornano a funzionare.

## Passare a un nuovo computer

Hai una licenza personale per account. Per spostarti, installa Casama sul nuovo computer o server e accedi con lo stesso account Casama. La licenza si sposta lì, e il vecchio server smette di rinnovarla. La chiave del vecchio server dura fino alla scadenza, poi si applica il periodo di tolleranza.

Per portare con te i tuoi dati, [fai il backup](/self-hosting/operations#back-up-your-server) del vecchio server e ripristinalo su quello nuovo.

## Controllare la licenza

L'app mostra lo stato della licenza. `casama selfhost license` lo mostra in un terminale. Il server risponde anche senza accesso:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Restituisce lo stato (`setup`, `active`, `grace` o `expired`), l'edizione, quando scade la chiave, quando finisce il periodo di tolleranza, i membri e i posti, e la versione dell'engine.

## Condizioni

La licenza non consente di rimuovere o aggirare il controllo della licenza, di condividere una chiave o di offrire l'engine ad altri come servizio ospitato. Le condizioni complete accompagnano la licenza, e [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) elenca cosa è open source.

## Vedi anche

- [Self-hosting](/self-hosting/)
- [Aggiornamenti e rollback](/self-hosting/updates)
- [Cosa torna a casa](/self-hosting/what-goes-home)
