# I bot nel notch e nella barra dei menu

Su un Mac, Casama ti tiene aggiornato dalla parte alta dello schermo, qualunque app sia in primo piano: i progressi di un bot attorno alla fotocamera (il notch) e nella barra dei menu. Puoi rispondere a una richiesta, fermare un bot o chiedergli qualcosa senza aprire la finestra di Casama.

## Chiudere la finestra

Chiudere la finestra di Casama lascia l'app in esecuzione nella barra dei menu, così i tuoi bot possono ancora raggiungerti. **Cmd+Q** chiude l'app. Fai clic sull'icona nel Dock, sull'icona nella barra dei menu o sul notch per riaprire la finestra.

## Il notch

Mentre un bot lavora a qualcosa che hai avviato, il notch si allarga per mostrarne il simbolo e un piccolo indicatore. Passaci sopra con il cursore (o fai clic) per aprire l'elenco:

- **Al lavoro:** il bot, cosa sta facendo in parole semplici ("Cerca sul web"), da quanto tempo ci lavora e **Ferma**.
- **Serve il tuo OK:** il notch si apre da solo, anche con un'altra app in primo piano, e mostra cosa chiede di fare il bot. **Consenti** e **Rifiuta** rispondono lì stesso; una richiesta ad alto rischio offre anche **Apri** per leggerla prima per intero. Non si risponde mai a nulla senza un clic.
- **Vuole che tu prenda il controllo:** **Apri** ti porta al computer del bot.
- **Completato:** resta visibile per due secondi, poi il notch torna a riposo.

Il notch mostra anche le richieste rivolte a te dall'esecuzione di qualcun altro, come la routine di un collega.

### Chiedi dal notch

Apri il notch e scrivi in **Chiedi a un bot…**. Va al bot a cui hai chiesto l'ultima volta (scegline un altro dal menu accanto), il notch si chiude e l'esecuzione compare nel notch come tutte le altre. Se il bot non è raggiungibile, si apre la finestra di Casama con il tuo messaggio.

Trascina dei file sul notch per chiedere a un bot qualcosa su di essi: **Trascina qui per chiedere a un bot** apre Domanda rapida con i file allegati.

### Una chiamata vocale nel notch

Mentre sei in una chiamata vocale con un bot, il notch la mostra: il simbolo del bot, un indicatore di livello che si muove con chi sta parlando e la durata della chiamata. Passaci sopra con il cursore per **Disattiva audio** (o **Riattiva audio**) e **Riaggancia**, che fanno lo stesso dei pulsanti della schermata della chiamata. Riagganciando, la trascrizione viene salvata nella chat, come sempre. Fai clic sul nome del bot per riaprire la finestra della chiamata.

### Mac senza notch

Su un Mac senza notch, o su un monitor esterno, una piccola pillola ne prende il posto in alto sullo schermo mentre un bot lavora, e sparisce quando non succede nulla.

## La barra dei menu

L'icona di Casama nella barra dei menu mostra un pallino quando qualcosa ha bisogno di te. Fai clic per lo stesso elenco, più **Domanda rapida…**, **Apri Casama**, **Impostazioni…** ed **Esci**.

## Windows e Linux: l'area di notifica

Windows e Linux non hanno il notch, quindi l'icona di Casama nell'area di notifica offre lo stesso elenco. Fai clic per vedere ogni bot al lavoro e cosa sta facendo, con gli stessi pulsanti: **Ferma** mentre lavora, **Consenti** e **Rifiuta** quando chiede un OK, e **Apri**. Qui compaiono anche le richieste rivolte a te dall'esecuzione di qualcun altro (la routine di un collega). Il suggerimento dice ciò che conta di più, e su Linux il nome del bot (o **In attesa**) compare accanto all'icona. **Apri Casama** e **Domanda rapida…** sono in fondo.

Su GNOME l'icona ha bisogno di un'area di notifica in cui stare. Ubuntu ne include una come estensione **Ubuntu AppIndicators**, che potrebbe essere disattivata: attivala nell'app Estensioni, oppure esegui `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. GNOME standard (Fedora e altri) richiede l'estensione AppIndicator and KStatusNotifierItem Support. Senza area di notifica, **In attesa** nella barra laterale dell'app ha lo stesso elenco.

## Impostazioni

In **Impostazioni → App**, accanto ad **Apri all'accesso**:

| Impostazione | Cosa fa |
|---|---|
| **Mostra i bot nel notch** | Disattiva il notch per tenere solo l'icona nella barra dei menu. Attiva di default |
| **Apri il notch al passaggio del cursore** | Se disattivata: fai clic sul notch per aprirlo. Attiva di default |

## Privacy

- Il notch non compare mai negli screenshot, nelle registrazioni dello schermo o nella condivisione dello schermo, così un bot che guarda il tuo schermo non legge mai la propria richiesta da lì.
- Non richiede nuovi permessi: niente accesso all'accessibilità, niente registrazione dello schermo, niente monitoraggio dell'input.
- Agisce solo con i clic. Le altre app non possono premere i suoi pulsanti.

## Accessibilità

VoiceOver legge ogni riga (bot, cosa sta facendo, da quanto tempo) e ogni pulsante. Con **Riduci movimento** attivo, niente pulsa, e il notch si apre e si chiude con una breve dissolvenza invece che con un effetto molla.
