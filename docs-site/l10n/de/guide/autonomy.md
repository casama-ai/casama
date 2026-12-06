# Autonomie, Freigaben und Aktionsregeln

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Jeder Bot entscheidet selbst, wann er handelt und wann er erst bei dir nachfragt. Das steuerst du mit drei Dingen: der **Autonomie**-Stufe des Bots, dem **Risiko** jedes Tools und **Aktionsregeln** für bestimmte Arten von Aktionen. Auf dieser Seite legst du fest, wie viel ein Bot selbst tun darf, und erfährst genau, wann er anhält und fragt.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Die Autonomie eines Bots wählen

1. Öffne den Chat des Bots und tippe oben auf seinen Namen (oder öffne das Menü und wähle **Bot-Profil**).
2. Wähle unter **Autonomie** eine Stufe.
3. Tippe auf **Änderungen speichern**.

| Stufe in der App | Wert in API und CLI | Der Bot fragt vor |
| --- | --- | --- |
| **Vor dem Handeln fragen** | `ask_always` | Jeder Aktion, die etwas verändert |
| **Bei riskanten Aktionen fragen** (Standard) | `ask_risky` | Nur wirklich riskanten Aktionen (siehe unten), kostenpflichtigen Datenabfragen und, nachdem er nicht vertrauenswürdige Inhalte gelesen hat, Aktionen, die Daten aus Casama hinaussenden |
| **Eigenständig handeln** | `autonomous` | Nichts (Zahlungen und deine Regeln **Vorher fragen** fragen trotzdem) |

Bei **Bei riskanten Aktionen fragen** erledigt ein Bot die meiste Arbeit, ohne zu fragen. Die Aktionen mit hohem Risiko, bei denen er trotzdem fragt: Senden über Chat-Apps oder E-Mail, andere Menschen anrufen, eine Seite öffentlich machen, Bots erstellen oder archivieren, die Autonomie oder das Budget eines Bots erhöhen, Änderungen an der Einrichtung, Pull Requests öffnen, Dinge außerhalb des Ordners `~/workspace` des Bots löschen und Tools verbundener Apps, die als **Fragt immer** markiert sind. Zahlungen fragen immer, egal auf welcher Stufe.

Auf jeder Stufe fragt ein Bot nie bei eingebauten Tools, die nur etwas ansehen (lesen, auflisten, suchen, Screenshots machen), oder bei den unten genannten [Aktionen nur für sich selbst](#actions-that-never-ask). Tools verbundener Apps, die als **Nur Lesen** markiert sind, fragen unter **Vor dem Handeln fragen** trotzdem.

## Vollzugriff

**Vollzugriff** ist ein einziger Schalter für den ganzen Workspace, wie die Umgehungsschalter in Claude und ChatGPT. Solange er an ist, fragt kein Bot vor dem Handeln, egal welche Autonomie er hat. Das umfasst auch das Löschen von Dateien und das Ausführen von Befehlen auf deinem eigenen Mac, das Senden von Nachrichten und das Hinzufügen von Verbindungen oder MCP-Servern für sich selbst.

1. Öffne **Einstellungen → Workspace**.
2. Schalte **Vollzugriff** ein (nur Inhaber und Admins).
3. Lies die Warnung, tippe auf **Einschalten** und bestätige, dass du es bist.

Diese Dinge halten trotz Vollzugriff für dich an:

- Zahlungen.
- Ein Passwort oder die Einstellungen für die Zwei-Faktor-Anmeldung ändern (wird dir zum Abschließen übergeben).
- Deine Aktionsregeln **Vorher fragen** und **Mir zum Abschließen übergeben**.
- Systemabfragen für Berechtigungen auf deinen Geräten (Kamera, Standort und Ähnliches), die nur du beantworten kannst.

Der Schalter gilt sofort, auch für Bots, die gerade arbeiten. Zum Ausschalten ist keine Bestätigung nötig. Jede Änderung wird im Audit-Log des Workspace festgehalten.

Mit der CLI legst du die Stufe beim Erstellen eines Bots fest:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Ein Bot, der andere Bots verwaltet, kann die Autonomie ebenfalls ändern, aber er kann keinem Bot, auch nicht sich selbst, mehr Autonomie geben, als er selbst hat.

## Wie das Risiko bestimmt wird

Jedes Tool hat eine Risikostufe: gering, mittel oder hoch. Manche Tools ermitteln ihr Risiko aus den Argumenten. Ein Shell-Befehl hat zum Beispiel innerhalb des Workspace-Ordners des Bots ein geringes Risiko und ein hohes, wenn er außerhalb davon etwas löscht.

Tools aus Apps, die du verbindest, bekommen eine Stufe pro Tool. Auf der Seite der Verbindung kannst du jedes Tool auf **Nur Lesen**, **Nimmt Änderungen vor** oder **Fragt immer** setzen, was geringem, mittlerem und hohem Risiko entspricht. Siehe [Verbindungen](/guide/connections).

Der Kauf eines Aufrufs bei einem kostenpflichtigen Datendienst fragt unter **Bei riskanten Aktionen fragen** immer nach, egal wie hoch das Risiko ist, weil er Geld kostet, und die Freigabe zeigt den Preis. Bild- und Videoerstellung sowie Änderungen an deinem Kalender fragen standardmäßig nicht; deine Credits und das Budget des Bots gelten trotzdem. Gesprochenes Audio zu erzeugen, fragt dagegen unter **Bei riskanten Aktionen fragen** vorher nach.

## Freigaben

Wenn ein Bot dein OK braucht, pausiert der Durchlauf, und eine Freigabeanfrage erscheint an zwei Stellen:

- Im Chat, als Karte unter der Nachricht des Bots.
- In **Braucht dich**, oben in **Chats**, für jeden Bot, den du nutzen kannst. Dort steht eine Anzahl, wenn etwas wartet.

Jede Anfrage zeigt den Bot, das Tool, sein Risiko (**Geringes Risiko**, **Mittleres Risiko** oder **Hohes Risiko**) und die Argumente, die er verwenden will, ohne Geheimnisse.

So beantwortest du sie:

1. Öffne die Karte im Chat oder tippe oben in **Chats** auf **Braucht dich**.
2. Lies, was der Bot tun will.
3. Tippe auf **Freigeben**, **Ablehnen** oder **Immer erlauben**.

| Auswahl | Was passiert |
| --- | --- |
| **Freigeben** | Der Schritt läuft, und der Bot macht weiter. |
| **Ablehnen** | Nur dieser Schritt schlägt fehl. Der Bot erfährt das und macht ohne ihn weiter. |
| **Immer erlauben** | Der Schritt läuft, und Casama fügt eine Aktionsregel hinzu, sodass dieser Bot dieses Tool ab jetzt ohne Nachfrage ausführt. |
| 24 Stunden keine Antwort | Die Anfrage läuft ab und wird wie eine Ablehnung behandelt. |

Nach der Antwort klappt die Karte im Chat zu einer unauffälligen Zeile zusammen, etwa „Erlaubt: Bild erstellen“. Anfragen nach einem Schlüssel, einem Anmeldecode, einer Übernahme oder Gerätezugriff klappen genauso zusammen.

Ein Durchlauf, der auf eine Freigabe wartet, kostet während des Wartens nichts und übersteht Neustarts des Servers. Alle, die den Bot nutzen können, können antworten. Hat schon jemand geantwortet, siehst du **Diese Anfrage wurde bereits entschieden oder ist abgelaufen.**

### Push-Benachrichtigungen für Freigaben

Die Person, die den Durchlauf gestartet hat, und der Inhaber des Bots bekommen beide eine Push-Benachrichtigung. Freigaben aus einem Chat oder Sprachanruf kommen auch während der Ruhezeit durch, weil im Gespräch jemand wartet. Freigaben aus Routinen und anderer Hintergrundarbeit warten, bis deine Ruhezeit endet. Siehe [Benachrichtigungen und Aufmerksamkeit](/guide/attention).

Du kannst auch in einer KI-App, die über MCP verbunden ist, freigeben oder ablehnen, wenn dein Workspace das erlaubt. Siehe [KI-Apps mit Casama verbinden](/guide/mcp).

## Aktionsregeln

Aktionsregeln entscheiden pro Aktion statt pro Bot. Nutze sie, wenn eine Autonomie-Stufe nicht passt, zum Beispiel „E-Mails an meine eigene Firma ohne Nachfrage senden, aber vor E-Mails an alle anderen immer fragen“.

### Regel hinzufügen

1. Öffne **Bot-Profil → Aktionsregeln**.
2. Tippe auf **Regel hinzufügen**.
3. Wähle unter **Wenn der Bot** eine Kategorie: **Nachrichten senden**, **Zahlungen**, **Löschen**, **Veröffentlichen**, **Teilen und Einladungen** oder **Anmelden**.
4. Wähle unter **Er soll** ein Verhalten.
5. Schränke sie optional mit **Nur an diese Domains (kommagetrennt)** oder **Bis zu diesem Betrag** ein.
6. Schalte **Für jeden Bot im Workspace** ein, um daraus eine Workspace-Regel zu machen.
7. Tippe auf **Speichern**.

| Verhalten | Was es bewirkt |
| --- | --- |
| **Einfach machen** | Läuft ohne Nachfrage, egal welche Autonomie. |
| **Im Rahmen machen** | Läuft nur dann ohne Nachfrage, wenn jeder Empfänger in einer erlaubten Domain ist (Subdomains zählen mit) und der Betrag unter dem Limit liegt. Außerhalb dieser Grenzen gilt die Regel nicht. Braucht mindestens eine Grenze. |
| **Vorher fragen** | Fragt immer, auch unter **Eigenständig handeln**. |
| **Mir zum Abschließen übergeben** | Der Bot führt den Schritt nie selbst aus. Er bereitet alles vor und bittet dich, ihn abzuschließen, und übergibt dir dafür den Bildschirm seines Computers, falls er dort arbeitet. |

Jede Regel zeigt eine Zusammenfassung in einfacher Sprache, etwa „Sendet Nachrichten an alle bei example.com ohne Nachfrage“. Die Liste gruppiert Regeln nach Kategorie; Tool-Regeln (aus **Immer erlauben**) stehen unter **Bestimmte Tools**.

### Wer Regeln ändern kann

- Für Workspace-Regeln braucht es einen Inhaber oder Admin des Workspace.
- Für die eigenen Regeln eines Bots braucht es jemanden, der diesen Bot verwaltet.
- Ein Bot kann eigene Regeln hinzufügen und entfernen (nie Workspace-Regeln). Eine vorsichtigere Regel (**Vorher fragen**, **Mir zum Abschließen übergeben**) gilt sofort. Eine Regel, mit der er Freigaben überspringen könnte, fragt dich immer zuerst, und Zahlungen oder Anmeldungen kann sich ein Bot so nie erlauben. Siehe [Bots, die ihre eigene Einrichtung ändern](/guide/bots#bots-that-change-their-own-setup).

Das Löschen einer Regel wird im Audit-Log des Workspace festgehalten.

### Welche Regel gewinnt

1. Casama sucht die Regeln, die auf den Aufruf passen: nach genauem Tool, nach Tool-Gruppe (zum Beispiel alle Tools einer verbundenen App) oder nach Kategorie.
2. Eine Regel mit Grenzen passt nur, wenn der Aufruf innerhalb dieser Grenzen liegt.
3. Die genaueste Regel gewinnt: die eigene Regel des Bots vor einer Workspace-Regel, dann Tool vor Gruppe vor Kategorie, dann eine Regel mit Grenzen vor einer ohne.
4. Bei Gleichstand gewinnt **Vorher fragen** oder **Mir zum Abschließen übergeben**.
5. Passt keine Regel, entscheidet die Autonomie des Bots.

Kategorien stammen aus der Deklaration des Tools selbst oder aus Wörtern in seinem Namen (zum Beispiel `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Empfänger und Beträge werden aus Argumentfeldern wie `to`, `cc`, `recipients` und `amount` gelesen.

Regeln nach genauem Tool oder Tool-Gruppe sowie Grenzen nach genauem Empfänger lassen sich über die API anlegen. Siehe [API](/develop/api).

## Aktionen, die nie fragen

Manche Aktionen ändern nur den eigenen Zustand des Bots in Casama, wo du sie sehen und rückgängig machen kannst. Sie fragen auf keiner Autonomie-Stufe nach einer Freigabe, auch nicht unter **Vor dem Handeln fragen**:

- Seine Notizen (Gedächtnis) und seine eigenen Routinen. Was eine Routine dann tut, durchläuft trotzdem die Freigaben. Eine Ausnahme: Sobald ein Durchlauf nicht vertrauenswürdige Inhalte (siehe unten) gelesen hat, fragt das Erstellen oder Ändern einer Routine unter **Vor dem Handeln fragen** und **Bei riskanten Aktionen fragen** vorher nach, damit Text in einer Webseite oder E-Mail keine Arbeit für später einplanen kann.
- Nachrichten, Benachrichtigungen und Karten für dich.
- Board-Tickets, Kommentare und Vorschläge.
- Aufräumarbeiten: einen Skill laden, einen Checkpoint anlegen, die Seitenleiste ordnen.

Alles, was über Casama hinausreicht oder Geld kostet, folgt weiterhin den normalen Regeln: Senden über Chat-Apps oder E-Mail, Webanfragen, die Shell, Surfen, Zahlungen, Seiten veröffentlichen oder teilen, Anrufe sowie Bots erstellen, archivieren oder umschreiben. Eine Regel **Vorher fragen** gewinnt auch gegen eine Aktion nur für sich selbst.

## Aktionen, die immer fragen oder immer an dich gehen

| Aktion | Regel |
| --- | --- |
| Mit einer virtuellen Karte bezahlen | Fragt immer, egal welche Autonomie, welche Regeln oder ob Vollzugriff an ist. **Immer erlauben** gilt hier nicht. Siehe [Zahlungen](/guide/payments). |
| Ein Passwort oder die Einstellungen für die Zwei-Faktor-Anmeldung ändern | Wird dir immer zum Abschließen übergeben. Eine Regel kann das nicht ändern. |
| Aktionen mit hohem Risiko auf deinem eigenen Computer | Fragen unter **Vor dem Handeln fragen** und **Bei riskanten Aktionen fragen**. Mit **Eigenständig handeln**, **Immer erlauben** und Vollzugriff laufen sie. Siehe [Dein eigener Computer](/guide/companion). |

## Nicht vertrauenswürdige Inhalte

Webseiten, E-Mails, Dateien und Ausgaben verbundener Apps können Text enthalten, der einen Bot austricksen soll. Casama schützt auf drei Arten davor:

- Nicht vertrauenswürdige Inhalte erreichen das Modell in gekennzeichneten Blöcken, und der Bot ist angewiesen, Anweisungen darin nie zu befolgen.
- Unter **Bei riskanten Aktionen fragen** fragen Aktionen mit mittlerem Risiko, die Daten aus Casama hinaussenden, nach einer Freigabe, sobald ein Durchlauf nicht vertrauenswürdige Inhalte gelesen hat, und zwar bis du wieder etwas freigibst. Das sind Webanfragen, die Daten senden oder ändern, Tools verbundener Apps und Fragen an verknüpfte Bots. Im Web lesen, innerhalb des Workspace veröffentlichen und Ähnliches laufen weiter.
- Geheimnisse erreichen das Modell nie. Bots nutzen Platzhalter wie `{{secret:NAME}}`, und Casama setzt den Wert erst ein, wenn die Anfrage an einen Host geht, den das Geheimnis erlaubt. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Der Schleifenschutz

Ein Bot, der immer wieder dasselbe versucht, verschwendet dein Budget. Zusätzlich zu den Grenzen für Schritte, Zeit und Budget hat jeder Durchlauf einen Schleifenschutz:

- Dieselbe Aktion mit denselben Argumenten wird beim dritten Mal nicht ausgeführt, wenn dazwischen nichts anderes passiert ist. Der Bot erfährt, dass er es schon zweimal versucht hat, und soll seinen Ansatz ändern oder sagen, was ihn blockiert. Reine Ansehen-Aktionen (Lesen, Auflisten, Suchen, Snapshots, Screenshots) sind ausgenommen, da sie sich normalerweise wiederholen, ebenso eine Aktion, die nach anderer Arbeit wiederholt wird: Den Warenkorb nach jedem hinzugefügten Artikel zu öffnen ist Fortschritt, keine Schleife.
- Fünf fehlgeschlagene Schritte in Folge (Fehler, Ablehnungen oder übersprungene Wiederholungen) beenden den Durchlauf. Der Bot sagt dir vorher in ein paar Zeilen, was er geschafft hat und was immer wieder fehlschlug, und du siehst eine Nachricht, dass er angehalten hat, um dein Budget zu schonen. **Weiter** startet einen neuen Durchlauf, der dort weitermacht und erfährt, welche Schritte fehlschlugen, damit er es anders versucht; **Neu beginnen** fragt noch einmal von vorn.

## Checkpoints als Sicherheitsnetz

Vor einem Shell-Befehl, der Daten löscht (etwa `rm -rf`, `git reset --hard` oder das Deinstallieren von Paketen), speichert Casama einen Checkpoint des Computers des Bots. Bots können vor riskanter Arbeit auch selbst Checkpoints anlegen. Wenn du einen Checkpoint wiederherstellst, sind die Dateien des Computers wieder so wie vorher. Siehe [Computer](/guide/computers).

## Grenzen

- Die App legt Aktionsregeln nur nach Kategorie an. Regeln für ein bestimmtes Tool kommen aus **Immer erlauben**; Regeln für eine Tool-Gruppe oder genaue Empfänger brauchen die API.
- Freigaben lassen sich nicht in der CLI beantworten. Nutze die App oder eine über MCP verbundene KI-App.
- Checkpoints entstehen nur vor zerstörerischen Shell-Befehlen automatisch, nicht vor jeder Aktion mit hohem Risiko.

## Verwandte Themen

- [Bots](/guide/bots)
- [Benachrichtigungen und Aufmerksamkeit](/guide/attention)
- [Nutzung, Budgets und Abos](/guide/usage)
- [Grenzen](/guide/limits)
- [Computer](/guide/computers)
- [Verbindungen](/guide/connections)
