# Grenzen

Jede Standardgrenze, jedes Timeout, Budget und Limit in Casama, was passiert, wenn ein Durchlauf oder Anruf daran stößt, und ob du es ändern kannst. Was passiert, wenn ein Hintergrund- oder Chat-Durchlauf an einer Grenze endet, steht unter [Wenn ein Durchlauf an ein Limit stößt](/guide/usage#when-a-run-hits-a-limit); zu Live-Anrufen siehe [Wenn ein Live-Anruf wegen einer Grenze endet](#when-a-live-call-ends-for-a-limit).

## Durchläufe, Meldungen und Budgets

| Grenze | Standard | Wenn erreicht | Änderbar? | Details |
| --- | --- | --- | --- | --- |
| Schritte pro Durchlauf | Je nach Abo: Kostenlos 40, Plus 60, Pro 100, Max 150; 100 bei Selbst-Hosting | Der Bot sagt, wie weit er gekommen ist, und der Durchlauf endet mit `max_steps_exceeded`; tippe auf **Weiter**, um fortzufahren | Mit deinem Abo | [Nutzung](/guide/usage#other-limits-on-every-run) |
| Schritte pro Meldung (Briefings und Blicke) | 8 (plus 8,000 Zeichen pro gelesener App) | Meldung endet mit `max_steps_exceeded`; lange App-Ergebnisse werden gekürzt | Nein (fest) | [Routinen](/guide/routines#check-ins) |
| Zeit pro Durchlauf | 30 Minuten | Durchlauf endet mit `wall_time_exceeded` | Nein (fest) | [Nutzung](/guide/usage#other-limits-on-every-run) |
| Budget eines Bots pro Durchlauf | $1 | Durchlauf endet mit `budget_exceeded` | Ja (CLI, API oder ein Bot, der Bots verwaltet) | [Nutzung](/guide/usage#bot-budgets) |
| Tagesbudget eines Bots | $10 (UTC-Tag) | Aktive Durchläufe halten an und neue Durchläufe werden bis Mitternacht UTC abgelehnt (`daily_budget_exceeded`) | Ja (CLI, API oder ein Bot, der Bots verwaltet) | [Nutzung](/guide/usage#bot-budgets) |
| Kostenpflichtige App-Aufrufe pro Durchlauf (Composio-Konto des Servers) | 40 Aufrufe | Weitere Aufrufe halten an, und der Bot fragt, bevor er weitermacht; deine nächste Nachricht bekommt ein neues Kontingent. Massenarbeit nutzt Batch-Tools | Nein (fest) | [Verbindungen](/guide/connections#composio-and-pipedream) |
| Budget und Zeit von Subagents | 20% des verbleibenden Budgets des übergeordneten Bots (mind. $0.01); standardmäßig 10 Min. (bis zu 1 Std.) | Der Subagent hält an und meldet seinen Status an den übergeordneten Bot | Der übergeordnete Bot kann weniger Budget verlangen oder die Zeit auf bis zu 1 Std. setzen | [Bots, die zusammenarbeiten](/guide/bots-together#subagents) |
| Parallele Subagents | Bis zu 5 gleichzeitig (teilen sich 40% des verbleibenden Budgets) | Der Bot wartet auf den Stapel, bevor er weitere startet | Nein (fest) | [Bots, die zusammenarbeiten](/guide/bots-together#subagents) |
| Tiefe der Delegation zwischen Bots | 3 Ebenen tief | Tiefere Delegationen oder Schleifen zurück zu einem Bot, der schon in der Kette ist, werden abgelehnt | Nein (fest) | [Bots, die zusammenarbeiten](/guide/bots-together#hand-a-task-to-another-bot) |
| Schleifenschutz | Der 3. identische ändernde Schritt in Folge wird blockiert; 5 fehlgeschlagene Schritte in Folge beenden den Durchlauf | Der Durchlauf endet mit `stuck_looping`, sagt, was er geschafft hat, und bietet Weiter an | Nein (fest) | [Autonomie](/guide/autonomy#the-loop-guard) |
| Wartende Freigabe oder Bildschirmübernahme | 24 Stunden | Die Anfrage läuft ab und gilt als abgelehnt oder verworfen | Nein (fest) | [Autonomie](/guide/autonomy#approvals) |
| Wartezeit für verbundene KI-Apps (`ask_bot`) und externe A2A-Agents | 10 Minuten | Der Aufrufer bekommt `waiting_approval` oder einen Timeout-Status | Nein (fest) | [MCP](/guide/mcp), [Bots, die zusammenarbeiten](/guide/bots-together) |
| Gleichzeitige Durchläufe pro Workspace | 5 aktive Durchläufe (20 pro Worker) | Weitere Durchläufe warten in der Warteschlange, bis ein Platz frei wird | Selbst gehostet: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Konfiguration](/self-hosting/configuration#models-and-ai-gateway) |

## Tools, Coding-Agents und Computer

| Grenze | Standard | Wenn erreicht | Änderbar? | Details |
| --- | --- | --- | --- | --- |
| Timeout für Shell-Befehle | 10 Minuten (der Bot kann bis zu 1 Stunde anfordern) | Der Befehl wird gestoppt und gibt einen Timeout-Fehler an den Durchlauf zurück | Der Bot kann bis zu 3,600 s pro Befehl angeben | [Computer](/guide/computers#limits) |
| Timeout für Browseraktionen | 90 Sekunden | Der Schritt schlägt mit einem Browserfehler fehl | Nein (fest) | [Computer](/guide/computers#the-browser-and-sign-ins) |
| Wartezeit auf die Browsersperre über Chats hinweg | 90 Sekunden | Der zweite Chat oder Bot macht ohne den Browser weiter oder sagt dir, dass er wartet | Nein (fest) | [Computer](/guide/computers#the-browser-and-sign-ins) |
| Timeout für Desktop-Aktionen | 60 Sekunden | Der Schritt schlägt mit einem Desktop-Fehler fehl | Nein (fest) | [Computer](/guide/computers#limits) |
| Durchlauf eines Coding-Agents | 30 Min. auf einem Computer; 60 Min. in der Cloud | Der Agent-Prozess oder die Cloud-Aufgabe wird gestoppt | Der Bot oder ein eigener Agent kann 1–120 Min. festlegen | [Coding-Agents](/guide/coding-agents#options-the-bot-can-set) |
| Hilfsbefehle der Coding-Tools (Installation, git diff) | 2 Minuten | Der Hilfsschritt schlägt mit einem Timeout-Fehler fehl | Nein (fest) | [Coding-Agents](/guide/coding-agents#limits) |
| Ruhezustand eines ungenutzten Computers | 5 Minuten ohne Nutzung | Der Home-Ordner wird gespeichert und der Computer hält an | Ja, pro Computer: 5, 15, 30 oder 60 Min. | [Computer](/guide/computers#sleep-and-wake) |
| Automatische Pause der Live-Ansicht | 5 Minuten ohne Eingabe oder Arbeit des Bots | Fragt **Schaust du noch zu?** und pausiert dann den Stream, damit der Computer schlafen kann | Nein (fest) | [Computer](/guide/computers#live-view) |
| Rückgabe der Steuerung in der Live-Ansicht | 15 Minuten ohne Eingabe | Die Steuerung geht automatisch an den Bot zurück | Nein (fest) | [Computer](/guide/computers#take-control-and-hand-back) |
| Neuverbindung der Live-Ansicht | ~45 Sekunden | Weicht auf Screenshots mit **Erneut versuchen** aus | Nein (fest) | [Computer](/guide/computers#live-view) |
| Wiederherstellungspunkte | Automatische im Abstand von 10 Min.; behält die letzten 20 oder 7 Tage | Schnelle Löschungen überspringen zusätzliche automatische Punkte; die ältesten Punkte werden gelöscht | Bot oder Mensch kann jederzeit einen manuellen Wiederherstellungspunkt speichern | [Computer](/guide/computers#restore-points) |
| ZIP-Download aller Dateien | 1 GB (`~/workspace`) | Größere Ordner lassen sich nicht in einem Download zippen | Nein (fest) | [Computer](/guide/computers#manage-a-computer) |
| Timeout für Befehle und Fragen des lokalen Begleiters | 10 Minuten Warten auf deine Antwort | Die Frage läuft ab und gilt als abgelehnt | Nein (fest) | [Dein eigener Computer](/guide/companion) |

## Sprache, Live-Anrufe und Anrufe von Bots

Inhaber selbst gehosteter Server können die Grenzen für Anrufe und Klingeln unter **Admin-Konsole → Dienste → Anrufgrenzen** (oder `GET`/`PUT /v1/admin/call-limits`) ändern.

| Grenze | Standard | Wenn erreicht | Änderbar? | Details |
| --- | --- | --- | --- | --- |
| Auflegen bei stillem Anruf | 60 Sekunden ohne Sprache | Die App legt auf (pausiert, während eine Aufgabe läuft oder der Anruf gehalten wird) | Admin-Konsole: `silence_seconds` (20–900 s) | [Sprache](/guide/voice#the-call-screen) |
| Längster Live-Anruf | 60 Minuten | Der Bot warnt vor dem Ende, verabschiedet sich, und der Anruf wird beendet | Admin-Konsole: `max_call_minutes` (5–240 Min.) | [Sprache](/guide/voice#the-call-screen) |
| Warnung vor der Grenze | ~60 Sekunden vor der Längen- oder Ausgabengrenze | Der Bot warnt in einem kurzen Satz, bevor er zum Ende kommt | Admin-Konsole: `warning_seconds` (15–300 s, höchstens die halbe Anruflänge) | [Sprache](/guide/voice#the-call-screen) |
| Bereinigung verlassener Anrufe | 60 Sekunden ohne Heartbeat der App | Der Server beendet den Anruf und rechnet ab (`heartbeat_seconds` 15 s, 5–60 s) | Admin-Konsole: `abandoned_seconds` (60–900 s) | [Sprache](/guide/voice#the-call-screen) |
| Gleichzeitige kostenpflichtige Live-Anrufe pro Workspace | 3 offene Anrufe | Ein neuer Anruf wird mit `429 too_many_calls` abgelehnt | Nein (fest) | [Sprache](/guide/voice) |
| Reserve zum Start eines Live-Anrufs (Casama Cloud) | Credits für mindestens 2 Minuten | Der Anruf wird vor dem Verbinden abgelehnt (`out_of_credits`) | Credits hinzufügen oder Abo upgraden | [Sprache](/guide/voice) |
| Klingel-Timeout eines Bots | 45 Sekunden | Hört auf zu klingeln und schickt eine Benachrichtigung über den verpassten Anruf | Nein (fest) | [Sprache](/guide/voice#when-a-bot-calls-you) |
| Tägliche Klingelgrenze für Bots | 3 Anrufe pro Tag über alle Bots | Hört auf zu klingeln, schickt eine Benachrichtigung und sagt dem Bot, warum. Anrufe, die kein Gerät erreicht haben, zählen nicht | Admin-Konsole: `ring_daily_cap` (0–20; `0` schaltet Anrufe ab) | [Sprache](/guide/voice#when-a-bot-calls-you) |
| Pause zwischen Anrufen pro Bot | 30 Minuten zwischen Anrufen | Derselbe Bot wartet, bevor er erneut anruft, und schickt stattdessen eine Benachrichtigung. Anrufe, die kein Gerät erreicht haben, zählen nicht | Admin-Konsole: `ring_cooldown_minutes` (0–1440 Min.) | [Sprache](/guide/voice#when-a-bot-calls-you) |
| Übergabe von Tools im Sprachanruf | ~12 Sekunden | Längere Tools wandern in den Chat, und der Bot sagt dir Bescheid, wenn sie fertig sind | Nein (fest) | [Sprache](/guide/voice#the-call-screen) |
| Anrufkontext und Persona | Die ersten 1,500 Zeichen der Anweisungen; bis zu 20 vorherige Wortwechsel (~600 Tokens); ein gleitendes Live-Fenster von ~5 Min. | Die ältesten Live-Wortwechsel werden gekürzt (8,000 → 3,000 Tokens); alles bleibt im Chat gespeichert | Selbst gehostet: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Sprache](/guide/voice#the-call-screen), [Konfiguration](/self-hosting/configuration#advanced-settings) |
| Vorgelesener Abschnitt | 4,000 Zeichen | Längere Antworten werden bis zur Grenze vorgelesen | Nein (fest) | [Sprache](/guide/voice) |

## Wenn ein Live-Anruf wegen einer Grenze endet

Anders als Chat- und Routine-Durchläufe (die sofort mit einem Fehlercode enden, siehe [Wenn ein Durchlauf an ein Limit stößt](/guide/usage#when-a-run-hits-a-limit)) versucht ein Live-Anruf, sauber zum Ende zu kommen, damit du nicht mitten im Satz unterbrochen wirst.

### Bevor ein Anruf beginnt

Auf Casama Cloud (oder jedem Server, der Abrechnung oder Kontingente durchsetzt) prüft der Start eines Anrufs den Spielraum, bevor die Sitzung geöffnet wird. Ist eine Grenze bereits erreicht, startet der Anruf nicht:

- **Keine Credits mehr** (`out_of_credits`): Der Workspace hat weniger als 2 Minuten Anrufreserve übrig; die App öffnet das Blatt für Credits oder die Paywall.
- **Tageslimit des Abos** (`cloud_daily_cap`): Der Workspace auf Casama Cloud hat seine tägliche Ausgabengrenze für Modelle und Sprache erreicht (wird um Mitternacht UTC zurückgesetzt).
- **Monatskontingent des Workspace** (`quota_exceeded`): Der selbst gehostete Workspace hat seine monatliche Ausgabengrenze erreicht.
- **Tagesbudget des Bots** (`daily_budget_exceeded`): Der Bot hat sein Tagesbudget für den UTC-Tag erreicht.
- **Zu viele offene Anrufe** (`too_many_calls`): Im Workspace sind bereits 3 kostenpflichtige Anrufe aktiv.

### Während des Anrufs

Bei weitergeleiteten Anrufen (Casama Cloud oder selbst gehostet mit `LIVE_CALL_RELAY=on`) prüft der Server alle 20 Sekunden die verbleibende Zeit und den Spielraum:

1. **Warnung (~60 Sekunden übrig):** Der Bot bekommt einen Hinweis, dir in einem kurzen Satz zu sagen, dass der Anruf gleich seine Grenze erreicht.
2. **Abschied und sauberes Ende:** Ist die Grenze erreicht (oder bleiben weniger als 20 Sekunden Spielraum), verabschiedet sich der Bot in 1–2 kurzen Sätzen, erklärt den Grund und weist darauf hin, dass alles bereits Begonnene im Chat weiterläuft. Sobald die Wiedergabe endet (höchstens 30 Sekunden), beendet der Server den Anruf sauber (die App verbindet sich nicht automatisch neu), rechnet die Nutzung ab und postet die Zusammenfassungskarte des Anrufs im Chat.

| Endgrund (`end_reason`) | Warum der Anruf endete |
| --- | --- |
| `max_length` | Die Grenze für den längsten Anruf wurde erreicht (standardmäßig 60 Minuten) |
| `credits` | Dem Workspace sind die Credits ausgegangen |
| `daily_cap` | Das Abo auf Casama Cloud hat seine tägliche Ausgabengrenze erreicht (wird um Mitternacht UTC zurückgesetzt) |
| `quota` | Der Workspace hat sein monatliches Ausgabenkontingent erreicht |
| `bot_budget` | Der Bot hat sein Tagesbudget erreicht (wird um Mitternacht UTC zurückgesetzt) |
| `silent` | Auflegen bei stillem, untätigem Anruf (60 s ohne Sprache oder laufende Aufgaben) oder Bereinigung verlassener Anrufe (60 s ohne Heartbeats der App) |
| `hung_up` | Du (oder ein anderer Anruf, der ihn ersetzt) hast den Anruf beendet |

Bei Anrufen, die mit deinem eigenen Google-AI-Schlüssel direkt mit Gemini verbunden sind (`LIVE_CALL_RELAY=off`), liegt der Server nicht im Audiopfad. Deshalb setzt die App das Auflegen bei Stille und das Beenden des längsten Anrufs selbst durch, und die Bereinigung verlassener Anrufe auf dem Server kümmert sich um abgebrochene Apps.

## Benachrichtigungen, Workspaces und Abos von Casama Cloud

| Grenze | Standard | Wenn erreicht | Änderbar? | Details |
| --- | --- | --- | --- | --- |
| Proaktive, nicht dringende Pushes | 5 pro Bot und Tag (Zeitzone der Person; Briefing ausgenommen) | Weitere Pushes normaler Dringlichkeit warten in deinem Posteingang auf das nächste Morgen-Briefing | Nein (dringende Pushes und Antworten zählen nicht) | [Aufmerksamkeit](/guide/attention#attention-rules-when-youre-busy) |
| Ruhezeit | 22:00 bis 07:00 | Nicht dringende Pushes und geplante Meldungen warten, bis die Ruhezeit endet | Ja, in den Einstellungen oder pro Bot | [Aufmerksamkeit](/guide/attention#set-quiet-hours) |
| Anteil der Meldungen am Tageslimit (Casama Cloud) | 40 % über alle Meldungen | Meldungen hören für den Tag auf, damit deine eigenen Chats Spielraum behalten | Nein (fest) | [Routinen](/guide/routines#check-ins) |
| Einladungscodes und -links für Workspaces | Code: 48 Stunden; Einladung per E-Mail: 7 Tage; eigener Link: 1, 7, 30 Tage oder nie (1, 5, 25 oder unbegrenzt viele Nutzungen) | Abgelaufene Einladungen werden abgelehnt; falsche Einladungsversuche sperren nach 10 Versuchen in 10 Minuten | Admins wählen Ablauf und Nutzungen bei eigenen Links | [Workspaces](/guide/workspaces#invite-people) |
| Workspaces auf Casama Cloud pro Person | Bis zu 5 eigene Workspaces | Das Erstellen eines weiteren Workspace wird blockiert | Nein (fest) | [Nutzung](/guide/usage#plans) |
| Prämien für Freundschaftseinladungen | Bis zu 20 belohnte Freunde ($2 Credits pro Person); Code-Eingabe innerhalb von 7 Tagen nach der Registrierung | Weitere Einladungen bringen keine Credit-Prämien | Nein (fest) | [Nutzung](/guide/usage#invite-friends) |
| Kontingente selbst gehosteter Workspaces | Unbegrenzt, sofern nicht festgelegt | Blockiert neue Bots oder Durchläufe über die monatlichen Ausgaben hinaus (`quota_exceeded`) | Admin-Konsole → **Workspaces** → **Kontingente bearbeiten** | [Nutzung](/guide/usage#workspace-quotas) |
| E-Mail-Adressen von Bots | Kostenlos 1, Plus 2, Pro 5, Max 15 pro Workspace; Reservierungen pro Jahr: diese Zahl plus 3 | Das Reservieren einer weiteren wird blockiert | Upgraden oder eine freigeben | [Die E-Mail-Adresse eines Bots](/guide/bot-email) |
| Gesendete Bot-Mails | Kostenlos 20, Plus 50, Pro 150, Max 300 pro Tag; an neue Personen im Kostenlos-Abo keine, sonst 10, 30, 100 | Das Senden hört für den Tag auf. Das Löschen gesendeter Mails setzt es nicht zurück | Nein (fest) | [Die E-Mail-Adresse eines Bots](/guide/bot-email#writing-to-new-people) |
| Größe des Bot-Postfachs | Kostenlos 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB pro Adresse, gezählt werden das Original jeder Mail und ihre Dateien | Ein Hinweis bei 90%; ist es voll, wird neue Mail mit „mailbox full“ abgelehnt | Alte Mails löschen oder upgraden | [Die E-Mail-Adresse eines Bots](/guide/bot-email#limits) |
| Aufbewahrung von Mails Fremder | 30 Tage | Wird automatisch gelöscht | Nein (fest) | [Die E-Mail-Adresse eines Bots](/guide/bot-email) |
| Das Original einer Mail (`.eml`) | 30 Tage | Wird automatisch gelöscht; Text und Dateien bleiben | Nein (fest) | [Die E-Mail-Adresse eines Bots](/guide/bot-email#storage-and-deleting-mail) |

### Grenzen der Abos von Casama Cloud

| Abo | Bots | Computer (gleichzeitig laufend) | Computerstunden / Monat | Tageslimit für Modelle und Sprache | Personen | Speicherplatz in der Bibliothek | Server für Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Kostenlos** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Unbegrenzt | 5 (2) | 100 | $10 | 3 (+kostenpflichtige Extras) | 50 GB | 3 |
| **Max** | Unbegrenzt | 10 (2) | 300 | $25 | 10 (+kostenpflichtige Extras) | 200 GB | 10 |

Die vollständigen Abo-Regeln, Testkontingente und Grenzen für die Häufigkeit von Meldungen findest du unter [Abos und Credits von Casama Cloud](/guide/usage#casama-cloud-plans-and-credits).

## Verwandte Themen

- [Nutzung, Budgets und Abos](/guide/usage)
- [Sprache und Anrufe](/guide/voice)
- [Computer](/guide/computers)
- [Coding-Agents](/guide/coding-agents)
- [Routinen und Auslöser](/guide/routines)
- [Autonomie und Freigaben](/guide/autonomy)
- [Konfiguration für Selbst-Hosting](/self-hosting/configuration)
