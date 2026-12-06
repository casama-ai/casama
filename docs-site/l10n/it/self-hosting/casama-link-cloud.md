# Modelli, computer e crediti di Casama Cloud

Gestisci il tuo server Casama e lascia che Casama Cloud paghi le chiamate ai modelli, ospiti i computer dei bot, o entrambe le cose. I tuoi bot, le chat, la memoria e i file restano sul tuo server.

Ci sono due modi per farlo:

- **[Il modo con un solo interruttore](#use-casama-cloud-models):** attiva **Casama Cloud** in **Impostazioni → Modelli**. Nessuna chiave da copiare. È la prima metà di questa pagina.
- **[Il modo manuale con una chiave](#the-manual-way-a-casama-link-key):** crea a mano una chiave Casama Link. Serve per i computer cloud e funziona anche per i modelli. È la seconda metà.

Questa è la parte a pagamento di Casama Link. La parte gratuita, cioè un indirizzo raggiungibile dal telefono più le notifiche, è in [Usa il tuo server sul telefono](/self-hosting/remote-access). Consulta la [panoramica di Casama Link](/guide/casama-link) per capire come si combinano le due parti.

Preferisci smettere di gestire un server? Leggi [Passa a Casama Cloud](/self-hosting/move-to-cloud).

## Usa i modelli di Casama Cloud

Con un solo interruttore i tuoi bot usano i modelli di Casama, pagati da un piano Casama Cloud. Puoi attivarlo o disattivarlo in qualsiasi momento.

1. Apri **Impostazioni → Modelli** e scegli **Casama Cloud**. Solo gli amministratori del server vedono l'interruttore. Le altre persone vedono chi paga.
2. Accedi con il tuo account Casama. Se hai già effettuato l'accesso per la licenza, questo passaggio viene saltato.
3. Scegli chi paga. Scegli uno spazio di lavoro Casama Cloud di cui sei proprietario o che gestisci. Se non ne hai, scegli **Creane uno**.
4. Scegli un piano, a meno che lo spazio di lavoro non ne abbia già uno che copre questo uso. Oppure scegli **Prova prima**.
5. Controlla la schermata di riepilogo, poi scegli **Attiva Casama Cloud**.

Da un terminale, per un server senza app aperte:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` accede a Casama Cloud con il tuo account e consegna al server un codice monouso, così il tuo accesso a Cloud non arriva mai al server. Anche la CLI deve aver effettuato l'accesso al server come amministratore. Vedi [CLI](/develop/cli).

### Chi paga

Paga lo spazio di lavoro Casama Cloud che scegli, mai la tua licenza. Una licenza personale, di prova o aziendale non c'entra. Il piano, l'utilizzo incluso e il limite giornaliero dello spazio di lavoro sono condivisi con tutto ciò che usa su Cloud e con ogni server per cui paga. Non c'è un prezzo separato per il self-hosting. I piani Cloud gratuiti non valgono: serve un piano a pagamento o crediti acquistati.

### Utilizzo gratuito per provare

**Prova prima** offre circa 0,50 $ di utilizzo gratuito, una sola volta per account Casama: diverse centinaia di messaggi. Non richiede alcun acquisto. Quando è esaurito, la schermata ti chiede di scegliere un piano.

### Cosa viene controllato

Ogni chiamata viene controllata su Casama Cloud prima di essere eseguita:

- **Piano.** Lo spazio di lavoro ha un piano a pagamento, crediti acquistati o utilizzo gratuito rimasto.
- **Posti.** Su un server aziendale o di prova, le persone che usano il server vengono contate come posti su Cloud. Oltre i posti del piano, ogni persona in più viene addebitata al prezzo per persona aggiuntiva di Cloud. La schermata di riepilogo indica quanto costa prima che tu confermi.
- **Limite giornaliero.** Un unico limite giornaliero è condiviso da Cloud e da ogni server pagato dallo spazio di lavoro, quindi usarlo in due posti non può far spendere più del limite.
- I **crediti** bastano per la chiamata.

### Fatturazione

Le chiamate vengono addebitate al prezzo applicato da Casama Cloud, prima dall'utilizzo incluso dello spazio di lavoro, poi dai suoi crediti. Le stesse chiamate compaiono nella schermata **Fatturazione** dello spazio di lavoro con il nome del tuo server, e nella schermata **Utilizzo** del tuo server con l'utilizzo incluso rimasto e la spesa di oggi rispetto al limite.

### Cosa cambia la schermata di riepilogo

- **Chat e lavoro in background** passano a Casama Cloud per i bot che scegli. Per impostazione predefinita sono i bot senza una chiave funzionante. Ogni bot mostra cosa usava prima e cosa usa ora, e ti avvisa quando il nuovo modello potrebbe rispondere in modo più breve o meno accurato. Se hai dubbi, prova prima con un solo bot.
- **Ricerca nella memoria, immagini, lettura ad alta voce e dettatura** passano a Casama Cloud solo dove nessuna delle tue chiavi copre il compito. La memoria è una scelta in più: viene reindicizzata in background e nel frattempo la ricerca continua a funzionare per parole.
- **Voce in diretta, telefonate e video** continuano a usare le tue chiavi.

Casama sceglie il modello per ogni compito, e può cambiarlo quando ne arrivano di migliori. Non devi aggiornare nulla.

### Membri su un server aziendale o di prova

Gli amministratori scelgono chi può usare Casama Cloud (tutti o persone scelte) e possono impostare un limite giornaliero per persona. Le persone vedono **Casama Cloud, pagato da** seguito dal nome dello spazio di lavoro sul modello di un bot, e ricevono un avviso la prima volta che uno dei loro bot risponde tramite Casama Cloud.

### La tua chiave come riserva

Attiva **Se Casama Cloud esaurisce l'utilizzo o non è raggiungibile, usa la mia chiave** per far rispondere i tuoi bot con la tua chiave quando Cloud non può. Ogni risposta di questo tipo indica che viene dalla tua chiave. È disattivata per impostazione predefinita e compare solo se hai una chiave funzionante. Una riserva nella direzione opposta (la tua chiave non funziona e risponde Cloud) si imposta in **Quando Casama Cloud non può rispondere**.

### Disattivarlo

Scegli **Disattiva** nella stessa schermata. Elenca ogni bot e la chiave a cui torna: la chiave precedente se funziona ancora, altrimenti la chiave predefinita dello spazio di lavoro, altrimenti **Richiede una chiave**. Conferma e i modelli di Casama Cloud si fermano subito. Nient'altro cambia e puoi riattivarlo in qualsiasi momento.

### Quando si ferma

Niente si blocca in silenzio. I bot rispondono una volta con parole semplici, e le routine aspettano e riprendono da sole quando la causa è risolta. Durante l'attesa il server controlla Casama Cloud ogni 15 minuti.

| Cosa è successo | Cosa vedono le persone | Cosa fare |
| --- | --- | --- |
| Utilizzo incluso o crediti esauriti | "Casama Cloud ha esaurito l’utilizzo per questo mese." | **Ricarica** oppure **Usa la mia chiave** |
| Limite giornaliero raggiunto | "Il limite di Casama Cloud di oggi è esaurito." Indica quando si azzera | Aspetta oppure **Usa la mia chiave** |
| Nessun piano a pagamento | "Casama Cloud richiede un piano su" seguito dallo spazio di lavoro | **Vedi i piani** |
| Piano terminato | "Il piano Casama Cloud su" seguito dallo spazio di lavoro "è terminato." Ricevi avvisi 3 giorni e 1 giorno prima | **Rinnova** oppure **Usa la mia chiave** |
| Il piano non copre tutti | "Il piano su" seguito dallo spazio di lavoro "non copre tutte le persone che usano Casama Cloud qui." | Amministratore: aggiungi posti o cambia piano |
| Una persona ha raggiunto il suo limite | "Hai raggiunto il limite giornaliero di Casama Cloud su questo server." | **Chiedi a un amministratore** oppure aspetta l'azzeramento |
| Una persona non è autorizzata | "Il tuo amministratore non ha attivato Casama Cloud per te." | **Chiedi a un amministratore** |
| Server scollegato o chiave revocata | "Casama Cloud è stato scollegato da questo server." | Amministratore: **Riconnetti** |
| Casama Cloud non è raggiungibile | Il server riprova tre volte senza avvisare, poi mostra "Al momento Casama Cloud non è raggiungibile. Nuovo tentativo in corso." | **Usa la mia chiave** oppure aspetta |
| Licenza del server scaduta | La schermata della licenza, come sempre | Rinnova la licenza |

Con la riserva attiva, in ognuno di questi casi si risponde invece con la tua chiave, e lo si segnala una volta al giorno. Prima di raggiungere un limite, all'80% dell'utilizzo incluso o del limite giornaliero, ricevi un banner e una notifica con **Ricarica** o **Usa la mia chiave**.

Cosa viene inviato a Casama Cloud: vedi [Cosa torna a casa](/self-hosting/what-goes-home#casama-cloud-models).

## Il modo manuale: una chiave Casama Link

Usa una chiave creata a mano per i computer cloud, o per i modelli su un server che non ha un'app in cui attivare l'interruttore. La fatturazione è la stessa descritta sopra.

### 1. Crea una chiave in Casama Cloud

Devi essere proprietario o amministratore dello spazio di lavoro cloud.

1. Nell'app Casama Cloud, apri **Impostazioni → Fatturazione**.
2. Apri **Addebiti per server, server Casama Link e chiavi**.
3. In **Casama Link**, scegli **Nuova chiave Casama Link**.
4. Inserisci un **Nome del server**, ad esempio `home-server`, e scegli **Crea**.
5. Copia la chiave. Inizia con `kcc_` e viene mostrata una sola volta.

Una chiave creata dall'app può usare sia i computer sia i modelli. Tramite l'API puoi scegliere cosa può fare una chiave con `scopes` su `POST /v1/orgs/{id}/link/keys`:

| Ambito           | Permette al server di                                  | Usa crediti |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Creare e usare computer su Casama Cloud         | Sì            |
| `models`        | Chiamare i modelli tramite Casama Cloud                 | Sì            |
| `remote_access` | Avere un indirizzo `casama.link`                     | No             |
| `push`          | Inviare notifiche alle app degli store             | No             |

Una chiave creata con il collegamento (`casama selfhost remote on`, oppure **Usa sul telefono** nell'app) ha solo `remote_access` e `push`.

### 2. Configura il tuo server

Aggiungi entrambi i valori a `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Poi esegui `casama selfhost up`. L'API e il worker ora offrono un provider di computer chiamato `casama-cloud`.

::: tip Una chiave per server
Un server ha un solo `CASAMA_CLOUD_KEY`. Per usare insieme computer cloud o crediti e accesso remoto, crea la chiave tramite l'API con tutti e quattro gli ambiti, impostala in `.env`, poi esegui `casama selfhost remote on`, che mantiene una chiave in grado di avere già un indirizzo. Un nuovo collegamento sostituisce la chiave con una che non può spendere crediti.
:::

### 3. Usa i computer cloud

Crea un computer con il provider `casama-cloud` tramite l'API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Il computer gira su Casama Cloud e i bot lo usano come qualsiasi altro computer: shell, file, browser, sospensione e riattivazione. Se il server non ha `CASAMA_CLOUD_KEY`, la richiesta non riesce con `link_cloud_off`. Se alla chiave manca l'ambito `computers`, Casama Cloud rifiuta con `computers_unavailable`. Vedi [API](/develop/api) e [Computer](/guide/computers).

### 4. Usa la chiave per i modelli

Con la chiave in `.env`, il server la legge quando ne ha bisogno. Se hai usato il modo con un solo interruttore, salta questo passaggio: il server ha già una chiave. Per usare invece la chiave come una normale chiave per i modelli, aggiungi una chiave modello OpenRouter che punta a Casama Cloud, con la chiave Casama Link come chiave API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Poi scegli quella chiave e un modello nelle impostazioni di un bot. Casama Cloud passa le chiamate al proprio provider di modelli (OpenRouter per impostazione predefinita) e addebita il costo indicato da quel provider. Una chiamata può chiedere al massimo 32.768 token di output (di più viene ridotto a quel valore) e richiede crediti sufficienti per il prompt e per quell'output. Una chiamata in streaming che interrompi prima viene addebitata per il prompt e per ciò che è stato generato, ragionamento incluso.

### Fatturazione per computer e chiavi

| Cosa                | Come viene addebitato                                              |
| ------------------- | ------------------------------------------------------------ |
| Tempo dei computer cloud | A ore, dalla creazione o dalla riattivazione fino alla sospensione o all'eliminazione          |
| Chiamate ai modelli         | Il costo indicato dal provider, con il ricarico di Casama Cloud     |

L'utilizzo compare nella schermata **Fatturazione** dello spazio di lavoro cloud con il nome del tuo server e viene scalato dai suoi crediti. Quando i crediti finiscono, nuovi computer, riattivazioni, comandi e chiamate ai modelli vengono rifiutati con `out_of_credits` finché non si aggiungono crediti. Le chiamate ai modelli si fermano anche per il resto della giornata quando lo spazio di lavoro raggiunge il limite giornaliero di crediti per i modelli. Vedi [Utilizzo, budget e piani](/guide/usage).

I computer cloud seguono il piano dello spazio di lavoro cloud, contati insieme ai computer ospitati dallo spazio stesso: quanti computer può avere e far girare contemporaneamente (`plan_limit`), le ore computer del mese (`computer_hours_exceeded`) e la dimensione dei computer (una dimensione più grande richiesta viene ridotta a quella del piano). Quando lo spazio di lavoro esaurisce crediti o ore computer, Casama Cloud mette in sospensione da solo i computer in esecuzione, e la riattivazione successiva li ripristina da quella sospensione.

### Revocare una chiave

1. In Casama Cloud, apri **Impostazioni → Fatturazione**, poi **Addebiti per server, server Casama Link e chiavi**.
2. In **Casama Link**, scegli l'icona di eliminazione accanto al server.
3. Conferma **Revoca**.

Quel server smette subito di usare computer cloud e crediti. Se la chiave aveva anche un indirizzo, viene rimosso anche l'indirizzo.

### Limiti

- La visualizzazione in diretta e i terminali dei computer cloud non sono disponibili tramite Casama Link. I bot possono comunque usare il computer.
- L'app non offre un'opzione per scegliere il provider `casama-cloud` quando crei un computer. Usa l'API.
- Un computer cloud appartiene allo spazio di lavoro cloud che lo ha creato per primo. Gli altri spazi di lavoro cloud non possono usarlo.

## Vedi anche

- [Passa a Casama Cloud](/self-hosting/move-to-cloud)
- [Cosa torna a casa](/self-hosting/what-goes-home)
- [Panoramica di Casama Link](/guide/casama-link)
- [Usa il tuo server sul telefono](/self-hosting/remote-access)
- [Provider di computer](/self-hosting/computers#casama-link-computers)
- [Configurazione](/self-hosting/configuration#casama-link)
- [Utilizzo, budget e piani](/guide/usage)
- [CLI](/develop/cli)
