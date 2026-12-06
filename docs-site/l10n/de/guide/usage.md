# Nutzung, Budgets und Abos

Casama erfasst, was jeder Bot für Modelle, Cloud-Computer und andere nutzungsbasierte Dienste ausgibt. Auf dieser Seite siehst du, wohin das Geld geht, begrenzt, was ein Bot ausgeben kann, und erfährst, wie Abos und Credits auf Casama Cloud funktionieren. Wenn du selbst hostest, gibt es keine Cloud-Abos oder Bezahlschranken: Du bezahlst deine Anbieter direkt und legst deine eigenen Limits fest.

## Nutzung und Kosten ansehen

1. Öffne **Einstellungen**. Die Zeile **Nutzung** zeigt die Modellausgaben dieses Monats.
2. Tippe auf **Nutzung**.
3. Wähle einen Zeitraum: **Heute**, **Diese Woche**, **Diesen Monat** oder **Dieses Jahr**.

Die Zahlen werden jedes Mal abgerufen, wenn du **Nutzung** öffnest. Um sie bei geöffnetem Bildschirm erneut abzurufen, tippe oben auf die Schaltfläche zum Aktualisieren oder zieh nach unten.

Auf Casama Cloud steht oben eine Credit-Anzeige (siehe [Credits](#credits)). Der Bildschirm zeigt:

| Bereich | Was er zeigt |
| --- | --- |
| **Ausgaben**, **Durchläufe** | Summen für den Zeitraum, in Dollar |
| **Ausgaben nach Tag** | Ausgaben pro Tag (pro Monat, wenn du **Dieses Jahr** wählst) |
| **Nach Bot** | Ausgaben pro Bot. **Keinem Bot zugeordnet** umfasst Nutzung ohne Bot. |
| **Nach Modell** | Ausgaben pro Modell. **Computer und Sonstiges** umfasst Nutzung, die nicht von Modellen stammt. |
| **Nach Quelle** | Ausgaben und Durchläufe danach, woher die Arbeit kam: **Chats**, **Chat-Apps**, **Routinen**, **API und andere Agents** oder **Sonstiges** (Nutzung, die keinem Durchlauf zugeordnet ist) |
| **Nach Person** | Nur für Admins des Workspace: Ausgaben und Durchläufe danach, wer die Arbeit gestartet hat. **Automatisch** ist Arbeit, die niemand direkt gestartet hat. |
| **Alles nach Nutzung abgerechnet** | Jede nutzungsbasierte Art, etwa **KI-Modelle** (Ein- und Ausgabe zusammen), **Cloud-Computerzeit**, **Live-Ansicht** und **Vorlesen** |

### Nutzung filtern

Unter dem Zeitraum grenzen Chips jede Zahl auf dem Bildschirm ein:

- **Alle Bots**: ein Bot (angezeigt, wenn der Workspace mehr als einen hat).
- **Alle Modelle**: ein Modell (angezeigt, wenn mehr als eines genutzt wurde).
- **Alle Quellen**: Chats, Chat-Apps, Routinen oder die API.
- **Alle**: **Nur ich** oder, für Admins, jedes Mitglied, das Arbeit gestartet hat.

Du kannst auch auf eine Zeile unter **Nach Bot**, **Nach Modell**, **Nach Quelle** oder **Nach Person** tippen, um danach zu filtern. Filter lassen sich kombinieren, zum Beispiel die Routinen eines Bots auf einem Modell. Tippe auf **Leeren**, um wieder alles zu sehen. Exporte und **Einen Bot dazu fragen** nutzen die gefilterten Zahlen und sagen, was gefiltert wurde.

Um eine Kopie zu behalten, tippe auf **CSV exportieren**. Token-Anzahlen und **JSON exportieren** findest du unter **Erweitert**.

::: tip
Die Kosten sind Schätzungen aus Token-Anzahlen und veröffentlichten Preisen. Maßgeblich ist die Rechnung deines Modellanbieters.
:::

Über die CLI:

```sh
casama usage --period day    # or month (the default)
```

Sie gibt die Summe sowie Kosten und Tokens jedes Bots aus. Für maschinenlesbare Ausgabe setze `--json` vor den Befehl: `casama --json usage`.

## Sehen, was jede Antwort gekostet hat

Um beim Chatten zu sehen, was jede Antwort kostet, schalte **Einstellungen > Nutzung bei Antworten zeigen** ein. Es ist standardmäßig aus und wird pro Gerät gespeichert.

Wenn es an ist, steht unter der letzten Nachricht jeder Antwort eine kleine Zeile, zum Beispiel `$0.0420 · 18.2K tokens · 32s`. Solange der Bot arbeitet, zählt die Zeile hoch. Sie enthält auch alle Hilfsdurchläufe, die der Bot für diese Antwort gestartet hat. Tippe auf die Zeile, um zu sehen:

- was von deinen Credits abgegangen ist und was deine eigenen Schlüssel oder dein ChatGPT-Abo ausgegeben haben;
- Tokens, wie lange die Antwort gedauert hat und wie viele Schritte der Bot gemacht hat;
- jeden nutzungsbasierten Posten, etwa Modell-Ein- und -Ausgabe für jedes Modell, Cloud-Computerzeit und Websuchen.

**Durchlauf öffnen** in diesem Panel zeigt das vollständige Durchlaufprotokoll der Antwort. Alle, die den Chat sehen können, sehen auch seine Kosten. Dieselben Zahlen liefert `GET /v1/runs/{id}/usage`.

## Einen Bot zu deiner Nutzung fragen

1. Tippe auf dem Bildschirm **Nutzung** auf **Einen Bot dazu fragen**.
2. Wähle unter **Welcher Bot soll sich das ansehen?** einen Bot.

Casama startet einen neuen Chat mit diesem Bot und schickt eine Zusammenfassung des Zeitraums. Der Bot kann auch selbst aktuelle Zahlen abrufen: Jeder Bot hat ein reines Lese-Tool für die Nutzung, das die Ausgaben des Workspace für einen Tag, eine Woche, einen Monat oder ein Jahr meldet, nach Bot, Modell, Tag und nutzungsbasierter Art. Du kannst jeden Bot jederzeit fragen: „Was haben wir diese Woche ausgegeben?“

## Bot-Budgets

Jeder Bot hat zwei Ausgabelimits:

| Limit | Standard | Was passiert, wenn es erreicht ist |
| --- | --- | --- |
| Pro Durchlauf | $1 | Der Durchlauf stoppt mit „Dieser Durchlauf hat sein Budget erreicht“ |
| Pro Tag | $10 | Die Durchläufe des Bots stoppen, und neue werden bis zum nächsten Tag abgelehnt (Mitternacht UTC) |

Lege sie fest, wenn du einen Bot mit der CLI erstellst:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Oder übergib `budget` (`per_run_usd`, `daily_usd`), wenn du einen Bot über die [API](/develop/api) erstellst.

Ein Bot, der andere Bots verwaltet, kann Budgets für die Bots festlegen, die er erstellt oder bearbeitet, aber nie höher als sein eigenes. Gibt ein Bot Arbeit an einen Subagent ab, bekommt der Subagent 20 % dessen, was dem übergeordneten Durchlauf noch bleibt (mindestens einen Cent).

### Weitere Grenzen für jeden Durchlauf

| Limit | Wert |
| --- | --- |
| Schritte pro Durchlauf | Je nach Abo: Kostenlos 40, Plus 60, Pro 100, Max 150; 100 beim Selbsthosten (8 für [Meldungen](/guide/routines#check-ins)) |
| Zeit pro Durchlauf | 30 Minuten |
| Wiederholte Aktionen | Siehe [den Schleifenschutz](/guide/autonomy#the-loop-guard) |

Gehen einem Chat-Durchlauf die Schritte oder die Zeit aus, sagt dir der Bot, was er geschafft hat und was noch fehlt, und unter seiner Antwort erscheint **Weiter**. Tippe darauf, um einen neuen Durchlauf zu starten, der die Aufgabe dort aufnimmt.

Projekte haben ihr eigenes Budget und ihre eigene Frist. Siehe [Projekte](/guide/projects). Alle Timeouts, Aufruf-Schutzregeln und Workspace-Grenzen an einem Ort findest du unter [Grenzen](/guide/limits).

## Workspace-Kontingente

Auf einem selbst gehosteten Server kann die Person, der die Instanz gehört, jeden Workspace in der Admin-Konsole begrenzen:

1. Öffne **Einstellungen → Admin console → Workspaces**.
2. Such den Workspace und tippe auf **Kontingente bearbeiten**.
3. Lege **Max bots** und **Monatliches Ausgabenlimit (USD)** fest. Lass ein Feld für kein Limit leer.
4. Tippe auf **Speichern**.

Das Monatslimit zählt die Ausgaben des Workspace seit Beginn des Kalendermonats (UTC). Siehe [Workspaces und Teams](/guide/workspaces#the-admin-console).

## Wenn ein Durchlauf an ein Limit stößt

Limits werden beim Start eines Durchlaufs und vor jedem Modellschritt geprüft. Ein Durchlauf, der an eines stößt, endet als fehlgeschlagen, mit einer klaren Meldung und einem festen Code (für Live-Anrufe siehe [Wenn ein Live-Anruf wegen eines Limits endet](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Code | Bedeutung |
| --- | --- |
| `budget_exceeded` | Der Durchlauf hat sein Budget pro Durchlauf erreicht |
| `daily_budget_exceeded` | Der Bot hat sein Tagesbudget erreicht |
| `quota_exceeded` | Der Workspace hat sein monatliches Ausgabenlimit erreicht |
| `out_of_credits` | Ein Workspace auf Casama Cloud hat keine Credits mehr |
| `cloud_daily_cap` | Ein Workspace auf Casama Cloud hat das [Tageslimit](#daily-limit) seines Abos erreicht. Es wird um Mitternacht UTC zurückgesetzt. |
| `computer_hours_exceeded` | Ein Workspace auf Casama Cloud hat seine Computerstunden für den Monat verbraucht, daher kann sein Computer nicht starten. Der Chat funktioniert weiter mit Credits. |
| `plan_limit` | Ein Workspace auf Casama Cloud liegt über einem Abo-Limit, etwa wie viele Computer laufen können |
| `max_steps_exceeded` | Der Durchlauf hat alle seine Schritte verbraucht |
| `wall_time_exceeded` | Dem Durchlauf ist die Zeit ausgegangen |
| `stuck_looping` | Der Bot ist immer wieder auf dieselbe Weise gescheitert und hat aufgehört. **Weiter** macht dort weiter, wo er aufgehört hat |
| `no_model_configured` | Der Bot hat kein Modell. Füge einen Modellschlüssel hinzu und wähle im **Bot-Profil** ein Modell. |
| `own_provider_required` | Modelle von Casama sind in deinem Abo gerade nicht verfügbar. Füge unter **Einstellungen → Modelle** deinen eigenen Modellschlüssel hinzu oder mache ein Upgrade deines Abos. |
| `own_provider_limit` | Dein eigener Modellschlüssel hat beim Anbieter sein Ratenlimit oder seine Ausgabengrenze erreicht. Prüfe dein Konto bei diesem Anbieter oder schalte beim Schlüssel **Wenn mein Anbieter ausfällt, Modelle von Casama nutzen** ein. |

## Abos und Credits auf Casama Cloud

Auf Casama Cloud hat jeder Workspace ein Abo. Öffne **Einstellungen → Abrechnung**, um es zu sehen.

- **Dein Abo** zeigt das Abo, wie es abgerechnet wird (**Über das Web abgerechnet**, **Über den App Store abgerechnet** oder **Über Google Play abgerechnet**), wann es sich verlängert oder endet, dein **Credits**-Guthaben und die Credit-Anzeige.
- **Abos** listet auf, was jedes Abo enthält: eine Anzahl Bots, Computerstunden pro Monat, Credits pro Monat und E-Mail-Adressen für Bots.
- **Credits** (nur bei bezahlten Abos) listet die Credit-Pakete auf, die du kaufen kannst.
- **Zusätzliche Personen** (Pro und Max, Web-Abos) legt fest, für wie viele Personen du zusätzlich zu den im Abo enthaltenen bezahlst.
- Die Nutzungszeile zeigt, was Bots in diesem Monat genutzt haben und was es gekostet hat. Jede Belastung, mit dem Server, von dem sie kam, findest du unter **Erweitert**.

Inhaber und Admins können Abos ändern und Credits kaufen. Mitglieder sehen das Abo und die Nutzung.

### Abos

| Abo | Preis | Credits pro Monat | Bots | Computer (gleichzeitig laufend) | Computerstunden pro Monat | Personen | Bibliotheksspeicher |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Kostenlos** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | 15 $ im Monat oder 150 $ im Jahr | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | 49 $ im Monat oder 490 $ im Jahr | $15 | Unbegrenzt | 5 (2) | 100 | 3 | 50 GB |
| **Max** | 99 $ im Monat oder 899 $ im Jahr | $30 | Unbegrenzt | 10 (2) | 300 | 10 | 200 GB |

Jedes Abo gibt Bots außerdem [eigene E-Mail-Adressen](/guide/bot-email):

| Abo | Adressen | Mails pro Tag | Mails an neue Personen pro Tag | Postfach pro Adresse |
| --- | --- | --- | --- | --- |
| **Kostenlos** | 1 | 20 | keine (Antworten an dich und die Personen, die du erlaubst) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro und Max lassen sich auch wöchentlich bezahlen (7,99 $, 19,99 $ und 39,99 $). Ein Wochenabo hat dieselben Limits wie das Monatsabo und bekommt in jeder bezahlten Woche ein Viertel seiner Credits; es hat keine kostenlose Testphase, und zusätzliche Plätze lassen sich dafür nicht kaufen.

Jedes Abo begrenzt außerdem, was seine Bots an einem Tag über den Modellschlüssel von Casama ausgeben können (0,25 $ bei Kostenlos, 5 $ bei Plus, 10 $ bei Pro und 25 $ bei Max). Größere Abos bekommen auch größere Computer: 1 vCPU und 1 GB Arbeitsspeicher bei Kostenlos und Plus, 2 bei Pro und 4 bei Max. Abos können sich ändern, daher zeigt **Abrechnung** immer die aktuellen.

Der Bibliotheksspeicher zählt, was Bots in der [Bibliothek](/guide/library) aufbewahren. Mit [Casama Link](/guide/casama-link) verbinden Kostenlos und Plus einen selbst gehosteten Server, Pro drei und Max zehn, und die Live-Ansicht von unterwegs gibt es ab Plus.

**Gleichzeitig laufend:** Wird ein weiterer Computer gestartet, wird einer, den 2 Minuten lang niemand genutzt hat, in den Ruhezustand versetzt. Sind alle in Gebrauch, wird der Start abgelehnt, bis einer frei ist.

**Pro-Testphase:** Pro ist 7 Tage lang kostenlos, einmal pro Person, wenn du noch nie ein Abonnement hattest. Während der Testphase erhält der Workspace 2 $ Credits und 10 Computerstunden; die erste Zahlung stockt den Monat auf 15 $ auf.

**Einmal pro Person** heißt einmal pro E-Mail-Postfach: Konten mit demselben Postfach (etwa `you+work@gmail.com` oder Gmail mit Punkten) teilen sich die 1 $ pro Monat von Kostenlos, die Testphase und die Einladungsprämien, und wer ein Konto löscht und sich neu registriert, bekommt sie nicht noch einmal. Die Credits von Kostenlos gehen an den ersten kostenlosen Workspace des ersten Kontos dieses Postfachs.

Eine Person ist ein Mitglied des Workspace. Kostenlos und Plus haben eine, die Inhaberin oder den Inhaber, daher braucht das Einladen anderer Pro oder Max. Im Web können Pro und Max weitere Personen für je 12 $ im Monat (120 $ im Jahr) hinzufügen. Eine Person kann auf Casama Cloud bis zu fünf Workspaces besitzen.

### Credits

Credits sind Dollar: 1 Credit = 1 $. Die Credit-Anzeige oben in **Nutzung** und auf der Abo-Karte unter **Abrechnung** zeigt dein Guthaben (zum Beispiel **Credits: 7,80 $**), einen Balken, wie viel von den Credits dieses Monats du verbraucht hast, und ungefähr, wie viele weitere Durchläufe das bei deinen üblichen Kosten ergibt. Der Balken wird bei 80 % gelb und rot, wenn nichts mehr übrig ist.

**Credit-Verlauf** unter **Einstellungen → Abrechnung** zeigt, woher das Guthaben kommt: die letzten Credits, die außer durch Nutzung hinzugefügt oder abgezogen wurden, etwa die monatlichen Credits, ein Credit-Paket, eine Einladungsprämie oder ein Willkommensbonus, eine Erstattung oder abgelaufene Credits. Die Kosten jedes Chats stehen unter **Nutzung**, nicht hier.

Credits bezahlen alles, was Casama Cloud für dich ausführt: KI-Modelle über den Schlüssel von Casama, Cloud-Computerzeit, Live-Ansicht, Live-Anrufe, Bilder und Videos, Vorlesen und Diktieren sowie Apps, die über das eigene Connector-Konto von Casama verbunden sind. Die Nutzung wird jede Minute vom Guthaben abgezogen. Jeder Durchlauf auf Casama Cloud braucht Credits, weil selbst ein kurzer Durchlauf etwas davon nutzen kann.

Credits gehören dem Workspace, nicht einer Person. Die meisten halten nicht ewig:

| Credits | Gültig bis |
| --- | --- |
| Die enthaltenen Credits eines Monats | Ende des Folgemonats |
| Im Web oder in der Desktop-App gekaufte Credit-Pakete sowie Prämien | 12 Monate |
| Im App Store oder bei Google Play gekaufte Credit-Pakete | Sie verfallen nie |

Credits, die am frühesten ablaufen, werden zuerst verbraucht. Nur dein ältester Workspace mit Kostenlos bekommt die monatlichen Credits von Kostenlos.

Ein Durchlauf, der wegen Casama oder eines Modellanbieters fehlschlägt, kostet keine Modell-Credits: Seine Modellnutzung wird erlassen oder erstattet, falls sie schon abgezogen war. Computerzeit wird trotzdem berechnet, da der Computer gelaufen ist. Durchläufe, die an einem Limit stoppen, in einer Schleife hängen oder die du selbst stoppst, werden wie üblich berechnet.

Fällt das Guthaben eines Workspace nach der letzten Nutzung unter 1 $, bekommen seine Inhaber eine Benachrichtigung, höchstens einmal pro Woche.

### Tageslimit

Jedes Abo hat außerdem ein Tageslimit dafür, was Casama Cloud an einem Tag für dich ausgibt: Modelle über den Schlüssel von Casama, Live-Anrufe, Bilder, Vorlesen und Apps. Computerzeit zählt hier nicht; sie hat ihre eigenen monatlichen Stunden.

| Abo | Tageslimit |
| --- | --- |
| Kostenlos | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

Das Limit stoppt Durchläufe von selbst, auch wenn noch Credits übrig sind. Unter der Credit-Anzeige zeigt **Heutiges Limit**, was heute davon ausgegeben wurde (zum Beispiel **0,10 $ von 0,25 $**) und wann es zurückgesetzt wird. Es wird rot, wenn das Limit erreicht ist. Der Tag wird um Mitternacht UTC zurückgesetzt. Um darüber hinauszugehen, mach ein Upgrade.

### Bezahlschranken

Wenn einem Workspace etwas ausgeht, das sein Abo enthält, öffnet sich die Bezahlschranke über dem, was du gerade tust, mit dem Grund (zum Beispiel „Dein Abo erlaubt 3 Bots. Mach ein Upgrade, um mehr hinzuzufügen.“) und den bezahlten Abos im Vergleich. Schließ sie, um dorthin zurückzukehren, wo du warst, etwa zu einem halb ausgefüllten Panel **Neuer Bot**. Mitglieder werden gebeten, eine Person mit Inhaber- oder Admin-Rolle um ein Upgrade zu bitten. Das passiert, wenn:

- Das Credit-Guthaben bei null oder darunter liegt. Neue Durchläufe werden abgelehnt, bis du Credits hinzufügst oder das Abo wechselst.
- Der Workspace seine Computerstunden für den Monat verbraucht hat und ein Bot seinen Computer braucht. Nur der Computer stoppt; der Chat funktioniert weiter mit Credits. **Nutzung** zeigt die Stunden unter den Credits.
- Ein weiterer Bot oder Computer oder ein weiteres Mitglied das Limit des Abos überschreiten würde.
- Die Arbeit eines Bots an ein anderes Abo-Limit stößt, etwa das Tageslimit für die Modelle von Casama.

Ein zahlender Workspace, dem die Credits ausgehen, bekommt stattdessen ein Panel mit Credit-Paketen und darunter **Abos ansehen**.

Im Abo Kostenlos zeigt **Abrechnung** außerdem ein Banner **Upgrade auf Pro**, das die Bezahlschranke öffnet.

### Wo du kaufen kannst

| Wo du die App nutzt | Abonnements | Credit-Pakete |
| --- | --- | --- |
| iPhone, iPad und die App aus dem Mac App Store | In-App-Kauf. In den USA auch ein Web-Checkout-Link. | In-App-Kauf |
| Android | Google Play | Google Play |
| Web, Windows, Linux und die Mac-App aus dem Web | Web-Checkout | Web-Checkout |

Credit-Pakete gibt es mit 10 $ und 25 $ an Credits, für Workspaces mit bezahltem Abo. Im Web kosten sie ihren Nennwert. Im App Store und bei Google Play kosten sie etwas mehr, weil die Stores einen Anteil einbehalten.

Um ein Abonnement zu verwalten oder zu kündigen, tippe auf **Abo verwalten**. Casama prüft Verlängerungen im App Store und bei Google Play automatisch vor Ablauf eines Zeitraums, daher musst du nach einer Verlängerung oder einem Abowechsel normalerweise nichts wiederherstellen; **Käufe wiederherstellen** bleibt als manuelle Option, falls du die App auf einem Handy neu installiert hast. Wenn du ein Store-Abonnement kündigst, behältst du den Zugang bis zum Ende des bezahlten Zeitraums; eine Erstattung beendet ihn.

**Testkäufe** (etwa über TestFlight oder Play-Lizenztester) schalten die Funktionen des Abos mit Tester-Limits frei (3 $ Credits pro Monat, 1 $ pro Tag, 1 Computer, 5 Computerstunden) und verbrauchen nicht deine echte kostenlose Testphase.

### Abos wechseln und Rabattcodes

Wenn du bereits im Web zahlst und in Casama das Abo wechselst, öffnet sich ein Bestätigungspanel, bevor deine Karte belastet wird. Es zeigt, was jetzt berechnet wird (mit Steuern), eine eventuelle Gutschrift für den ungenutzten Teil deines aktuellen Zeitraums, den Verlängerungspreis und das nächste Abrechnungsdatum und fragt nach deiner App-Sperre, falls eine eingerichtet ist. Nichts wird berechnet, bevor du auf **Bestätigen und zahlen** tippst.

- **Neue Abonnenten** können einen Rabattcode direkt auf der Checkout-Seite im Web eingeben.
- **Bestehende Web-Abonnenten** können im Bestätigungspanel des Abowechsels auf **Hast du einen Code?** tippen, um den rabattierten Gesamtbetrag und die Verlängerungsbedingungen vor dem Bestätigen zu sehen.
- **Wo das Code-Feld erscheint:** nur in der Web-App, in Desktop-Builds zum direkten Download und in Android-Builds außerhalb von Play. Apps aus dem App Store und von Google Play zeigen nie ein Feld für Rabatt- oder Geschenkcodes; Store-Abonnenten wechseln Abos und lösen Angebotscodes in ihrem Store ein.

### Freunde einladen

Auf Casama Cloud hat jede Person einen persönlichen Einladungscode und Link unter **Einstellungen → Freunde einladen**. Wenn sich jemand mit deinem Code registriert und den ersten Chat abschließt, bekommt ihr beide 2 $ kostenlose Nutzung als Credits. Du kannst Prämien für bis zu 20 Freunde verdienen. Die Prämie erscheint auf demselben Bildschirm unter **Verdiente kostenlose Nutzung** und als Zeile im **Credit-Verlauf** unter **Einstellungen → Abrechnung**. Tippe oben auf die Schaltfläche zum Aktualisieren (oder zieh nach unten), um eine neue Prämie zu sehen.

Wer sich ohne deinen Link registriert hat, kann deinen Code innerhalb einer Woche nach der Registrierung noch unter **Code von einem Freund erhalten?** eingeben. Selbst gehostete Server zeigen keine Einladungen.

### Kostenlose Abos von Casama

Casama schenkt einem Workspace manchmal für eine bestimmte Anzahl von Monaten ein bezahltes Abo: per E-Mail oder mit einem Geschenkcode (`G-XXXXX-XXXXX` oder einem Link casama.ai/g/). **Einstellungen → Abrechnung** zeigt dann **Kostenlos von Casama** und das Enddatum. Das Abo funktioniert wie ein bezahltes, mit seinen Limits und monatlichen Credits; es gibt nichts zu verwalten oder zu kündigen. Ein kostenloses Abo kommt auf einen Workspace, der dir gehört: per E-Mail auf den ältesten, mit einem Code auf den, den du wählst.

- **Einen Code einlösen** kannst du in der Web-App oder in der Desktop-App von casama.ai: **Einstellungen → Abrechnung → Du hast einen Geschenkcode?**, oder öffne den Link. Die Apps aus dem App Store und von Google Play nehmen keine Codes an, aber das Abo erscheint dort, sobald es eingelöst ist. Eine Person kann insgesamt nur einen Geschenkcode einlösen.
- **In der letzten Woche** bekommst du eine Erinnerung per Push und E-Mail und auf dem Abrechnungsbildschirm **Pro behalten** (oder den Namen des Abos), um vor dem Ende mit dem Bezahlen zu beginnen. Vor dieser Woche lässt sich dasselbe Abo nicht kaufen; ein anderes schon.
- **Wenn es endet**, wechselt der Workspace zurück zu Kostenlos. Bereits vergebene Credits bleiben. Wer während eines kostenlosen Abos ein beliebiges Abo kauft, ersetzt es damit.

## Selbst hosten: keine Cloud-Abos

<ReelStrip :ids="['g6', 'g6b']" />

Auf einem selbst gehosteten Server ist die Abrechnung aus, sofern du sie nicht einschaltest. **Einstellungen → Abrechnung** ist ausgeblendet, und die Limits der Cloud-Abos gelten nicht. Was dein Server erlaubt, ergibt sich aus seiner [Lizenz](/self-hosting/licenses): Eine persönliche Lizenz deckt ein Mitglied ab. Bot-Budgets und alle Kontingente, die die Person mit Instanzinhaber-Rolle festlegt, gelten weiterhin.

## Grenzen

- Die App kann Bot-Budgets noch nicht bearbeiten. Lege sie beim Erstellen mit der CLI oder API fest oder bitte einen Bot, der Bots verwaltet, sie zu senken. Das Budget eines bestehenden Bots zu ändern, ist weder in der App noch in der CLI möglich.
- `casama usage` unterstützt nur `day` und `month`. Für Wochen und Jahre nutze die App.
- Nutzungskosten sind Schätzungen, keine Rechnungen.
- Preise gibt es nur in US-Dollar.

## Verwandte Themen

- [Grenzen](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy)
- [Projekte](/guide/projects)
- [Workspaces und Teams](/guide/workspaces)
- [Konfiguration beim Selbsthosten](/self-hosting/configuration)

## Gespeicherte Resets

Die Administration kann deinem Workspace eine einmalige Auffüllung geben. Wie du einen Reset nutzt, wann er abläuft und welche Einstellungen die Instanzinhaber haben, steht unter [Gespeicherte Resets](/guide/saved-resets).
