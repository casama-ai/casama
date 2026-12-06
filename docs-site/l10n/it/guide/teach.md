# Insegna mostrando

Invece di scrivere istruzioni, puoi mostrare a un bot come svolgere un'attività. Svolgila tu una volta sul computer desktop del bot mentre Casama registra ogni passaggio, e il bot trasforma la registrazione in una [competenza](/guide/skills) riutilizzabile. Puoi anche salvare i passaggi come sequenza che gira senza il modello, più veloce ed economica per le attività che non cambiano.

## Prima di iniziare

- Il bot ha bisogno di un [computer](/guide/computers) desktop. Su un computer senza desktop, usa prima **Passa a Desktop**.
- L'insegnamento avviene nella vista dal vivo, e solo mentre hai il controllo.

## Insegna un'attività

1. Apri il computer del bot e tocca **Apri vista dal vivo**.
2. Tocca **Prendi il controllo**.
3. Apri **Altro** (**⋯**) e tocca **Insegna un'attività**. Su un computer del team, scegli in **Quale bot deve impararla?**
4. Compare un banner rosso **Registrazione**. Svolgi l'attività come faresti normalmente. Il banner mostra l'ultimo passaggio salvato.
5. Se digiti qualcosa di sensibile che non è in un campo password, tocca **Segna come segreto** subito dopo averlo digitato, dagli un **Nome** come `EMPLOYEE_ID` e tocca **Salva**.
6. Tocca **Ferma** quando hai finito.

Il bot scrive poi una bozza di competenza dalla tua registrazione in una nuova chat chiamata “Teach: draft a skill”, e l'app apre la schermata **Nuova competenza** mentre lavora (“Scrittura competenza dalla tua registrazione…”).

## Controlla e salva la competenza

La schermata **Nuova competenza** mostra la bozza del bot:

- **Nome (minuscole, trattini)** e **Descrizione in una riga**,
- **Istruzioni**, con una sezione degli input e una sezione delle verifiche di riuscita,
- **Cosa hai mostrato**: i passaggi registrati, con i segreti indicati solo per nome.

Controlla i passaggi, gli input e le verifiche di riuscita, poi scegli:

| Pulsante | Cosa fa |
| --- | --- |
| **Salva** | Aggiunge la competenza al bot. |
| **Salva e prova** | Aggiunge la competenza e apre una chat in cui chiede al bot di usarla subito. |
| **Salva anche come sequenza** | Salva la registrazione anche come sequenza (vedi sotto). |
| **Scarta** | Elimina la registrazione: ogni passaggio, snapshot e screenshot acquisito. |

Se il bot non è riuscito a scrivere una bozza, la schermata lo segnala. Puoi comunque scrivere tu la competenza partendo dai passaggi registrati, o scartarla.

## Cosa viene registrato

| Tu fai | Registrato come |
| --- | --- |
| Clic | Un passaggio, in quella posizione. |
| Digitazione | Un passaggio, finché non fai clic, premi un tasto speciale o ti fermi per 1,5 secondi. |
| Scorrimento | Raggruppato in un passaggio, come la digitazione. |
| Tasti speciali e scorciatoie | Un passaggio a sé, come `Tab` o `Ctrl+c`. |

Dopo ogni passaggio, Casama acquisisce l'aspetto dello schermo: lo snapshot di accessibilità del desktop (o del browser del bot), l'indirizzo del browser e uno screenshot. Ciò che non riesce ad acquisire viene saltato.

## Privacy e segreti

Normalmente la vista dal vivo tiene tutto ciò che fai lontano dal bot. L'insegnamento è l'unica eccezione, e Casama lo rende evidente:

- La registrazione funziona solo mentre hai il controllo, e ogni passaggio lo verifica di nuovo. Se perdi il controllo, la registrazione si ferma.
- Il banner rosso **Registrazione** con **Ferma** resta sullo schermo per tutto il tempo.
- Il testo digitato in un campo password non viene mai salvato. Il passaggio diventa un segnaposto con nome come `{{secret:PASSWORD}}`, e il bot chiede il valore quando usa la competenza.
- **Segna come segreto** elimina dalla registrazione l'ultimo testo digitato e lo trasforma in un input segreto con nome. Puoi segnare i segreti solo prima di **Ferma**, perché **Ferma** invia la registrazione al modello.
- Solo tu puoi vedere le tue registrazioni. L'avvio di una registrazione viene scritto nel registro di controllo dello spazio di lavoro.
- Una registrazione alla volta per computer.

Il bot riceve la registrazione come testo: i passaggi raggruppati per indirizzo della pagina, ciascuno con l'inizio dello snapshot dello schermo successivo. Gli screenshot vengono conservati per te ma non vengono inviati al modello.

## Sequenze

Una sequenza è un insieme registrato di passaggi nel browser o sul desktop che il bot esegue così com'è, senza chiamare il modello. È più veloce ed economica che far ragionare il bot sull'attività ogni volta. Se un passaggio non funziona più, il bot prende il controllo da quel passaggio e può aggiornare la sequenza.

Ogni passaggio può contenere:

- **Parametri** per i valori che cambiano tra un'esecuzione e l'altra, con valori predefiniti.
- **Segreti** come segnaposto `{{secret:NAME}}`, ciascuno limitato al sito a cui appartiene.
- **Obiettivi** trovati in base al ruolo e all'etichetta di un elemento invece che alla posizione, così il passaggio funziona anche quando la pagina si ricarica.
- **Verifiche**, come "l'indirizzo contiene..." o "lo schermo mostra...".

### Salva una sequenza

- **Da una registrazione di insegnamento:** tocca **Salva anche come sequenza** nella schermata **Nuova competenza**. I clic diventano clic nella posizione registrata, il testo digitato diventa un parametro con ciò che hai digitato come valore predefinito (i segreti restano segnaposto), e ogni indirizzo di pagina diventa una verifica.
- **Da una chat:** dopo che il bot ha svolto un'attività nel browser o sul desktop, chiedigli di salvare i passaggi fatti come sequenza. Salva i passaggi con obiettivi, verifiche e parametri, e si rifiuta di memorizzare testo in chiaro digitato nei campi password.

### Esegui una sequenza

1. Apri **Profilo del bot → Avanzate → Sequenze**.
2. Tocca **Esegui** sulla sequenza.
3. Controlla i valori che inserisce, poi eseguila. Si apre la chat dell'esecuzione.

Il bot può anche eseguire una sequenza da solo durante una chat. Ogni sequenza mostra quanti passaggi ha, quante volte è stata eseguita e quante esecuzioni hanno avuto bisogno di aiuto.

### Quando un passaggio fallisce

Un elemento mancante, una verifica fallita o un errore di uno strumento ferma la sequenza a quel passaggio. Il bot riceve dove e perché si è fermata, più ciò che era già stato fatto, e prosegue da lì con il modello. Può poi proporre di aggiornare la sequenza. L'esecuzione di una sequenza passa comunque per le tue regole di approvazione come al solito.

Per eliminare una sequenza, usa **Elimina** in **Profilo del bot → Avanzate → Sequenze**.

## Limiti

- L'insegnamento richiede un computer desktop e la vista dal vivo.
- I clic registrati in una registrazione di insegnamento sono posizioni sullo schermo, non elementi, quindi di solito sono la prima cosa che richiede l'aiuto del bot quando una schermata cambia. Le sequenze che il bot salva da una chat usano invece gli elementi.
- Gli screenshot di una registrazione non vengono ancora inviati al modello.
- Gli elementi dei gestori di password non sono ancora supportati nelle sequenze.

## Correlati

- [Competenze](/guide/skills)
- [Computer](/guide/computers)
- [Autonomia e approvazioni](/guide/autonomy)
- [Routine](/guide/routines)
