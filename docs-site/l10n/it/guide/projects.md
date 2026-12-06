# Progetti e bacheca dei ticket

**Attività** è una bacheca di ticket condivisa da persone e bot. Assegna un ticket a un bot e il bot inizia a lavorarci, aggiorna nei commenti e fa avanzare il ticket. Un **progetto** tiene insieme un lavoro più grande: la sua chat, il piano e le cose da fare, i file e tutto ciò che un bot ha creato per esso.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Usa i ticket per i lavori singoli. Usa un progetto per un lavoro che richiede più file o più sessioni, come un gioco, un sito o una serie di report.

## La bacheca dei ticket

Apri **Attività** nella navigazione principale. Su tablet e computer ha una colonna per stato; sui telefoni i ticket sono un elenco raggruppato per stato:

| Colonna | Significato |
| --- | --- |
| **Da fare** | Non iniziato. |
| **In corso** | Qualcuno, o un bot, ci sta lavorando. |
| **In revisione** | Un bot ha finito e una persona dovrebbe controllare il risultato. |
| **Bloccato** | Fermo. Un'esecuzione fallita di un bot finisce qui con un commento che spiega il motivo. |
| **Completato** | Finito. |

Filtra la bacheca con **Tutto**, **Le mie** o **Bot**, per **Priorità**, e per progetto con il selettore dei progetti (**Tutti i progetti** o un singolo progetto). Per cambiare lo stato di un ticket, tienilo premuto e trascinalo in un'altra colonna; su un telefono, tienilo premuto e scegli dove spostarlo.

## Crea un ticket

1. In **Attività**, tocca **Nuovo ticket**.
2. Inserisci un **Titolo** e i **Dettagli**.
3. Scegli una **Priorità**: **Urgente**, **Alta**, **Media**, **Bassa** o **Nessuna priorità**.
4. In **Assegnato a**, scegli un bot, oppure lascialo **Non assegnato**.
5. Attiva **Richiede revisione** se una persona deve controllare il lavoro del bot prima che sia considerato completato.
6. Tocca **Nuovo ticket**.

Anche i bot possono creare, aggiornare, commentare ed elencare i ticket, quindi puoi anche chiedere a un bot di "pianificare questo lavoro sulla bacheca".

## Quando un bot lavora a un ticket

Assegnare un bot, quando crei un ticket, lo riassegni o quando un altro bot lo assegna, avvia un'esecuzione con il bot nella conversazione del ticket stesso:

1. Il ticket passa a **In corso**.
2. Il bot ci lavora e aggiorna nei commenti del ticket.
3. Quando l'esecuzione termina, un ticket ancora aperto passa a **In revisione** se richiede revisione, altrimenti a **Completato**. La risposta del bot viene aggiunta come commento.
4. Se l'esecuzione fallisce, il ticket passa a **Bloccato**, il bot spiega il motivo in un commento e il proprietario del ticket riceve una notifica.

Commentare il ticket di un bot riattiva il bot, così puoi rispondere alle sue domande o chiedere modifiche direttamente lì. Spostare a mano i ticket tra le colonne non riattiva mai un bot.

## La scheda del ticket

Tocca un ticket per aprirlo. Dalla scheda puoi:

- cambiarne **Stato**, **Priorità** e bot in **Assegnato a**,
- assegnarlo a te con **Io**,
- attivare o disattivare **Richiede revisione**,
- leggere e aggiungere **Commenti**,
- **Aprire la conversazione del bot** per vedere tutta la conversazione,
- **Elimina ticket**.

## Progetti

A un progetto bastano un nome e un bot. Contiene:

| Parte | Dove la vedi |
| --- | --- |
| **Chat del progetto** | Un argomento con il bot. Ciò che il bot crea lì appartiene al progetto. |
| **Creato in questo progetto** | I siti, i giochi, le immagini, i video, i documenti e i file che il bot ha creato per il progetto. Si trovano anche nella [Libreria](/guide/library). |
| **Piano** | Le note del bot su cosa è fatto e cosa viene dopo. |
| **Da fare** | I ticket della bacheca che appartengono al progetto. |
| **File** | Una cartella sul computer del bot per i file di lavoro, come il codice. |

Puoi lavorare a un progetto in due modi:

- **Insieme, nella sua chat.** Ogni nuovo progetto inizia così. Non succede nulla se non lo chiedi.
- **Da solo.** Il bot prepara un piano da farti approvare, poi lavora per sessioni finché l'obiettivo non è raggiunto. Vedi [Lascia che il bot ci lavori da solo](#let-the-bot-work-on-it-by-itself).

### Avvia un progetto

Ci sono tre modi:

- **Da un argomento.** In un argomento, apri il menu **…** della chat e tocca **Trasforma in progetto**. L'argomento diventa la chat del progetto, e ciò che il bot ha già creato lì viene archiviato nel progetto. Generale non può diventare un progetto.
- **Dall'elenco.** In **Attività**, apri il selettore dei progetti e tocca **Gestisci progetti**, poi **Nuovo progetto**. Inserisci un **Nome**, scegli il **Bot principale** e tocca **Crea progetto**. Il progetto riceve un nuovo argomento come chat.
- **Chiedendolo al bot.** Chiedine uno ("avvia un progetto per questo"), oppure lascia che il bot ne avvii uno quando il lavoro richiede chiaramente più file. In un argomento, l'argomento diventa la chat del progetto. In Generale, viene archiviato nel progetto solo ciò che il bot crea in quella risposta.

Per dare a un progetto una **Copertina** dipinta, sceglila in **Nuovo progetto** o in **Copertina** nella schermata del progetto (**Nessuno** la rimuove). Compare nell'elenco dei progetti, sulla sua scheda nella Libreria e in cima alla schermata del progetto.

### Trova un progetto

- La **Libreria** ha una riga **Progetti** in alto, con una scheda per progetto. Tocca una scheda per aprire il progetto, o **Vedi tutto** per l'elenco.
- Un argomento che è la chat di un progetto mostra in alto un chip **Progetto**, e **Apri progetto** nel suo menu **…**.
- Un elemento della Libreria mostra il progetto a cui appartiene. Toccalo per aprire il progetto.

Un progetto non è una cartella: ciò che gli appartiene compare comunque nella griglia principale della Libreria. Per vedere solo gli elementi di un progetto, apri il progetto e tocca **Vedi tutto** accanto a **Creato in questo progetto**.

### Sposta qualcosa dentro o fuori da un progetto

Gli elementi si archiviano da soli: tutto ciò che un bot crea nella chat di un progetto, o mentre lavora a un progetto, gli appartiene. Per cambiarlo a mano, apri l'elemento nella **Libreria**, apri il suo menu **…** e tocca **Sposta nel progetto**. Scegli un progetto, o **Nessun progetto** per toglierlo.

### File e codice

Il bot tiene i file di lavoro di un progetto in una cartella sul suo computer. **File** nella schermata del progetto apre quella cartella. È vuota finché il bot non ci salva qualcosa.

Il codice e gli altri file di lavoro restano sul computer. Arrivano nella Libreria quando il bot ne collega uno in una risposta, o conserva la cartella come un unico zip etichettato **Source** (chiediglielo se non l'ha fatto). Conservarla di nuovo crea una nuova versione dello stesso elemento. La Libreria è conservata dal server, quindi quella copia sopravvive a un ripristino del computer. Vedi [File dal computer del bot](/guide/library#files-from-the-bot-s-computer).

### Concludi un progetto

In un progetto a cui lavorate insieme, tocca **Segna come completato**. Tocca **Riapri** per riprenderlo.

### Lascia che il bot ci lavori da solo

Attiva l'interruttore **Lascia che Anna ci lavori da solo** (indica il nome del tuo bot) nella schermata del progetto o nel pannello **Nuovo progetto**. Chiede:

1. l'**Obiettivo**,
2. **Completato quando**: come capirai che il progetto è finito (facoltativo),
3. un **Budget** in dollari (facoltativo).

Tocca **Inizia pianificazione**. Il bot prepara un piano nella chat del progetto: traguardi con ticket, chi deve occuparsi di ciascuno, quali traguardi richiedono la tua approvazione e un piano scritto. Ricevi una notifica quando è pronto. Finché non lo approvi, chiedere al bot di pianificare di nuovo sostituisce i ticket proposti. Non parte nulla prima della tua approvazione.

Disattiva l'interruttore per tornare a lavorarci insieme. Non parte più nulla da solo; una sessione già in corso termina. Riattivandolo in seguito si riprende il piano che hai approvato.

### Approva e segui i progressi

La schermata del progetto mostra:

- lo stato (**Pianificazione**, **Attivo**, **In pausa**, **Bloccato**, **Completato** o **Annullato**) e, se c'è, il motivo,
- **Approva il piano**, mentre un piano aspetta la tua decisione,
- **Metti in pausa** o **Riprendi**,
- **Creato in questo progetto**,
- l'**Obiettivo** e la spesa rispetto al **Budget**,
- i **Traguardi**, con i ticket completati sul totale e **Approva** dove uno aspetta la tua approvazione,
- il **Piano**, i **Ticket** e una **Cronologia** di ogni esecuzione,
- **File**,
- **Chat del progetto**, che apre la conversazione con il bot principale.

Tocca **Approva il piano** per rendere attivo il progetto.

### Come procede un progetto da solo

Una volta approvato il piano, Casama controlla ogni minuto tutti i progetti attivi che lavorano da soli. Quando per un progetto non è già in corso nulla, fa la cosa successiva:

1. **Mette in pausa** se il progetto ha raggiunto il budget o superato la scadenza. Ricevi una nota nella chat del progetto e una notifica.
2. **Chiude i traguardi finiti.** Un traguardo che richiede approvazione aspetta che tu tocchi **Approva**.
3. **Avvia una sessione** per un massimo di 10 ticket pronti nel traguardo corrente, prima quelli a priorità più alta. In una sessione, il bot principale lavora ai ticket o li distribuisce ad altri bot, tiene aggiornati gli stati e aggiorna il piano.
4. **Conclude.** Quando tutti i ticket sono completati, un'ultima sessione verifica i criteri di completamento e segna il progetto come **Completato**. Se i criteri non sono soddisfatti, il progetto passa a **Bloccato** perché sia tu a decidere.

Il bot principale può anche mettere in pausa il progetto e farti una domanda; ricevi una notifica e il progetto mostra **Bloccato** finché non rispondi nella chat del progetto e tocchi **Riprendi**.

Le sessioni sono normali esecuzioni, quindi valgono i soliti limiti di passaggi e di tempo. Ogni esecuzione del progetto conta per la sua spesa: sessioni, esecuzioni dei ticket, lavoro delegato da un bot e i tuoi messaggi nella chat del progetto. I progressi sono salvati nel database, quindi dopo un riavvio del server il progetto riprende da dove si era fermato.

## Chi può fare cosa

- Un progetto creato dall'elenco è visibile a tutti nello spazio di lavoro.
- Un progetto nato dalla tua chat (creato da un argomento, o avviato lì da un bot) è visibile a te e a chi può aprire quella chat.
- I ticket sono sulla bacheca condivisa, quindi tutti nello spazio di lavoro vedono le cose da fare di un progetto.
- Il proprietario del progetto, gli amministratori dello spazio di lavoro e chi gestisce il bot principale possono approvare il piano, approvare i traguardi, mettere in pausa, riprendere, concludere il progetto e attivare o disattivare il lavoro in autonomia.

## Limiti

- L'app non permette ancora di impostare la scadenza di un progetto, rinominarlo o annullarlo. Tutte e tre le cose sono disponibili tramite l'[API](/develop/api) (`PATCH /v1/projects/{id}`), che modifica anche il budget e il piano.
- Un progetto ha un solo bot principale, e la sua chat è con quel bot.
- Etichette e date di scadenza dei ticket esistono nell'API ma non vengono mostrate sulla bacheca.

## Correlati

- [La Libreria](/guide/library)
- [Routine](/guide/routines)
- [Bot che lavorano insieme](/guide/bots-together)
- [Utilizzo e budget](/guide/usage)
- [Chat di gruppo](/guide/group-chats)
- [API](/develop/api)
