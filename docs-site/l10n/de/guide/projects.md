# Projekte und das Ticket-Board

**Aufgaben** ist ein gemeinsames Ticket-Board für Menschen und Bots. Weise einem Bot ein Ticket zu, und er beginnt mit der Arbeit, berichtet in Kommentaren und bringt das Ticket voran. Ein **Projekt** hält eine größere Arbeit zusammen: seinen Chat, seinen Plan und seine Aufgaben, seine Dateien und alles, was ein Bot dafür erstellt hat.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Nutze Tickets für einzelne Arbeitsschritte. Nutze ein Projekt für Arbeit, die mehrere Dateien oder mehrere Sitzungen braucht, etwa ein Spiel, eine Website oder eine Reihe von Berichten.

## Das Ticket-Board

Öffne **Aufgaben** in der Hauptnavigation. Auf Tablets und Computern hat es eine Spalte pro Status; auf Handys sind Tickets eine nach Status gruppierte Liste:

| Spalte | Bedeutung |
| --- | --- |
| **Offen** | Noch nicht begonnen. |
| **In Arbeit** | Jemand oder ein Bot arbeitet daran. |
| **In Prüfung** | Ein Bot ist fertig, und eine Person sollte das Ergebnis prüfen. |
| **Blockiert** | Festgefahren. Ein fehlgeschlagener Bot-Durchlauf landet hier, mit einem Kommentar, der den Grund nennt. |
| **Fertig** | Abgeschlossen. |

Filtere das Board mit **Alle**, **Meine** oder **Bots**, nach **Priorität** und mit der Projektauswahl nach Projekt (**Alle Projekte** oder ein einzelnes Projekt). Um den Status eines Tickets zu ändern, drücke lange darauf und zieh es in eine andere Spalte; auf einem Handy drückst du lange darauf und wählst, wohin es soll.

## Ein Ticket erstellen

1. Tippe in **Aufgaben** auf **Neues Ticket**.
2. Gib einen **Titel** und **Details** ein.
3. Wähle eine **Priorität**: **Dringend**, **Hoch**, **Mittel**, **Niedrig** oder **Keine Priorität**.
4. Wähle unter **Zugewiesen an** einen Bot oder lass es bei **Nicht zugewiesen**.
5. Schalte **Prüfung nötig** ein, wenn eine Person die Arbeit des Bots prüfen soll, bevor sie als erledigt gilt.
6. Tippe auf **Neues Ticket**.

Bots können Tickets ebenfalls erstellen, aktualisieren, kommentieren und auflisten, du kannst einen Bot also auch bitten, „diese Arbeit auf dem Board zu planen“.

## Wenn ein Bot ein Ticket bearbeitet

Wenn du beim Erstellen eines Tickets einen Bot zuweist, es neu zuweist oder ein anderer Bot es zuweist, startet ein Durchlauf im eigenen Thread des Tickets mit dem Bot:

1. Das Ticket wechselt zu **In Arbeit**.
2. Der Bot arbeitet daran und berichtet in den Kommentaren des Tickets.
3. Wenn der Durchlauf endet, wechselt ein noch offenes Ticket zu **In Prüfung**, falls es geprüft werden muss, sonst zu **Fertig**. Die Antwort des Bots wird als Kommentar hinzugefügt.
4. Schlägt der Durchlauf fehl, wechselt das Ticket zu **Blockiert**, der Bot kommentiert den Grund, und die Person, der das Ticket gehört, bekommt eine Benachrichtigung.

Ein Kommentar zum Ticket eines Bots weckt den Bot, sodass du direkt dort seine Fragen beantworten oder um Änderungen bitten kannst. Tickets von Hand zwischen Spalten zu verschieben, weckt nie einen Bot.

## Das Ticket-Panel

Tippe auf ein Ticket, um es zu öffnen. Im Panel kannst du:

- seinen **Status**, seine **Priorität** und den Bot unter **Zugewiesen an** ändern,
- es mit **Mir** dir selbst zuweisen,
- **Prüfung nötig** ein- oder ausschalten,
- **Kommentare** lesen und hinzufügen,
- mit **Thread des Bots öffnen** die vollständige Unterhaltung ansehen,
- **Ticket löschen**.

## Projekte

Ein Projekt braucht nur einen Namen und einen Bot. Es enthält:

| Teil | Wo du es siehst |
| --- | --- |
| **Projekt-Chat** | Ein Thema mit dem Bot. Was der Bot dort erstellt, gehört zum Projekt. |
| **In diesem Projekt erstellt** | Die Websites, Spiele, Bilder, Videos, Dokumente und Dateien, die der Bot dafür erstellt hat. Sie sind auch in der [Bibliothek](/guide/library). |
| **Plan** | Die Notizen des Bots dazu, was erledigt ist und was als Nächstes kommt. |
| **Aufgaben** | Tickets auf dem Board, die zum Projekt gehören. |
| **Dateien** | Ein Ordner auf dem Computer des Bots für Arbeitsdateien wie Code. |

Du kannst auf zwei Arten an einem Projekt arbeiten:

- **Gemeinsam, im Chat.** So beginnt jedes neue Projekt. Nichts passiert, wenn du nicht darum bittest.
- **Von allein.** Der Bot entwirft einen Plan, den du freigibst, und arbeitet dann in Sitzungen, bis das Ziel erreicht ist. Siehe [Den Bot allein daran arbeiten lassen](#let-the-bot-work-on-it-by-itself).

### Ein Projekt starten

Es gibt drei Wege:

- **Aus einem Thema.** Öffne in einem Thema das Menü **…** des Chats und tippe auf **Zum Projekt machen**. Das Thema wird zum Chat des Projekts, und was der Bot dort schon erstellt hat, wird dem Projekt zugeordnet. „Allgemein“ kann kein Projekt werden.
- **Aus der Liste.** Öffne in **Aufgaben** die Projektauswahl und tippe auf **Projekte verwalten**, dann auf **Neues Projekt**. Gib einen **Namen** ein, wähle den **Leitenden Bot** und tippe auf **Projekt erstellen**. Das Projekt bekommt ein neues Thema als Chat.
- **Indem du den Bot fragst.** Bitte um eines („starte dafür ein Projekt“) oder lass den Bot eines starten, wenn die Arbeit eindeutig mehrere Dateien braucht. In einem Thema wird das Thema zum Chat des Projekts. In „Allgemein“ wird nur das dem Projekt zugeordnet, was der Bot in dieser Antwort erstellt.

Um einem Projekt ein gemaltes **Titelbild** zu geben, wähle eines unter **Neues Projekt** oder unter **Titelbild** auf dem Projektbildschirm (**Keines** entfernt es). Es erscheint in der Projektliste, auf seiner Bibliothekskarte und oben auf dem Projektbildschirm.

### Ein Projekt finden

- Die **Bibliothek** hat oben eine Zeile **Projekte**, mit einer Karte pro Projekt. Tippe auf eine Karte, um das Projekt zu öffnen, oder auf **Alle ansehen** für die Liste.
- Ein Thema, das der Chat eines Projekts ist, zeigt oben einen Chip **Projekt** und im Menü **…** die Option **Projekt öffnen**.
- Ein Eintrag in der Bibliothek zeigt das Projekt, zu dem er gehört. Tippe darauf, um das Projekt zu öffnen.

Ein Projekt ist kein Ordner: Was dazugehört, erscheint weiterhin im Hauptraster der Bibliothek. Um nur die Inhalte eines Projekts zu sehen, öffne das Projekt und tippe neben **In diesem Projekt erstellt** auf **Alle ansehen**.

### Etwas in ein Projekt oder aus einem Projekt verschieben

Inhalte ordnen sich selbst zu: Was ein Bot im Chat eines Projekts oder bei der Arbeit an einem Projekt erstellt, gehört dazu. Um das von Hand zu ändern, öffne den Eintrag in der **Bibliothek**, öffne sein Menü **…** und tippe auf **In Projekt verschieben**. Wähle ein Projekt oder **Kein Projekt**, um ihn herauszunehmen.

### Dateien und Code

Der Bot bewahrt die Arbeitsdateien eines Projekts in einem Ordner auf seinem Computer auf. **Dateien** auf dem Projektbildschirm öffnet diesen Ordner. Er ist leer, bis der Bot dort etwas speichert.

Code und andere Arbeitsdateien bleiben auf dem Computer. In die Bibliothek gelangen sie, wenn der Bot eine davon in einer Antwort verlinkt oder den Ordner als eine ZIP-Datei mit der Bezeichnung **Quelle** aufbewahrt (bitte ihn darum, falls er es nicht getan hat). Erneutes Aufbewahren erzeugt eine neue Version desselben Eintrags. Die Bibliothek wird vom Server verwaltet, daher übersteht diese Kopie ein Zurücksetzen des Computers. Siehe [Dateien vom Computer des Bots](/guide/library#files-from-the-bot-s-computer).

### Ein Projekt abschließen

Tippe bei einem Projekt, an dem ihr gemeinsam arbeitet, auf **Als erledigt markieren**. Tippe auf **Wieder öffnen**, um es wieder aufzunehmen.

### Den Bot allein daran arbeiten lassen

Schalte auf dem Projektbildschirm oder im Panel **Neues Projekt** den Schalter **Anna allein daran arbeiten lassen** ein (er nennt deinen Bot). Er fragt nach:

1. dem **Ziel**,
2. **Erledigt, wenn**: woran du erkennst, dass das Projekt fertig ist (optional),
3. einem **Budget** in Dollar (optional).

Tippe auf **Planung starten**. Der Bot entwirft im Projekt-Chat einen Plan: Meilensteine mit Tickets, wer jedes davon erledigen soll, welche Meilensteine deine Abnahme brauchen, und einen schriftlichen Plan. Du bekommst eine Benachrichtigung, wenn er fertig ist. Bis du ihn freigibst, ersetzt eine erneute Planung durch den Bot die vorgeschlagenen Tickets. Nichts beginnt, bevor du freigibst.

Schalte den Schalter aus, um wieder gemeinsam daran zu arbeiten. Danach startet nichts mehr von selbst; eine bereits laufende Sitzung läuft noch zu Ende. Schaltest du ihn später wieder ein, geht es mit dem freigegebenen Plan weiter.

### Freigeben und mitverfolgen

Der Projektbildschirm zeigt:

- den Status (**In Planung**, **Aktiv**, **Pausiert**, **Blockiert**, **Fertig** oder **Abgebrochen**) und, falls vorhanden, den Grund,
- **Plan freigeben**, solange ein Plan auf dich wartet,
- **Pausieren** oder **Fortsetzen**,
- **In diesem Projekt erstellt**,
- das **Ziel** und die Ausgaben im Verhältnis zum **Budget**,
- **Meilensteine**, mit erledigten Tickets von der Gesamtzahl und **Abnehmen**, wo einer auf dich wartet,
- den **Plan**, die **Tickets** und eine **Zeitachse** aller Durchläufe,
- **Dateien**,
- **Projekt-Chat**, der die Unterhaltung mit dem leitenden Bot öffnet.

Tippe auf **Plan freigeben**, um das Projekt zu aktivieren.

### Wie ein Projekt von allein läuft

Sobald der Plan freigegeben ist, prüft Casama jede Minute jedes aktive Projekt, das von allein läuft. Wenn dafür gerade nichts läuft, tut es den nächsten Schritt:

1. **Pausieren**, wenn das Projekt sein Budget erreicht oder seine Frist überschritten hat. Du bekommst einen Hinweis im Projekt-Chat und eine Benachrichtigung.
2. **Fertige Meilensteine abschließen.** Ein Meilenstein, der eine Abnahme braucht, wartet, bis du auf **Abnehmen** tippst.
3. **Eine Sitzung starten** für bis zu 10 bereite Tickets im aktuellen Meilenstein, höchste Priorität zuerst. In einer Sitzung arbeitet der leitende Bot an Tickets oder verteilt sie an andere Bots, hält die Status aktuell und aktualisiert den Plan.
4. **Abschließen.** Wenn jedes Ticket erledigt ist, prüft eine letzte Sitzung die Kriterien für „Erledigt“ und markiert das Projekt als **Fertig**. Sind die Kriterien nicht erfüllt, wechselt das Projekt zu **Blockiert**, damit du entscheidest.

Der leitende Bot kann das Projekt auch pausieren und dir eine Frage stellen; du bekommst eine Benachrichtigung, und das Projekt zeigt **Blockiert**, bis du im Projekt-Chat antwortest und auf **Fortsetzen** tippst.

Sitzungen sind normale Durchläufe, es gelten also die üblichen Schritt- und Zeitlimits. Jeder Durchlauf für das Projekt zählt zu seinen Ausgaben: Sitzungen, Ticket-Durchläufe, Arbeit, die ein Bot delegiert, und deine eigenen Nachrichten im Projekt-Chat. Der Fortschritt wird in der Datenbank gespeichert, sodass ein Projekt nach einem Serverneustart dort weitermacht, wo es aufgehört hat.

## Wer was darf

- Ein Projekt, das aus der Liste erstellt wurde, sehen alle im Workspace.
- Ein Projekt, das aus deinem eigenen Chat entstanden ist (aus einem Thema erstellt oder dort von einem Bot gestartet), sehen du und die Personen, die diesen Chat öffnen können.
- Tickets liegen auf dem gemeinsamen Board, daher sehen alle im Workspace die Aufgaben eines Projekts.
- Die Person, der das Projekt gehört, die Admins des Workspace und die Personen, die den leitenden Bot verwalten, können den Plan freigeben, Meilensteine abnehmen, das Projekt pausieren, fortsetzen, abschließen und das selbstständige Arbeiten ein- oder ausschalten.

## Grenzen

- Die App kann für ein Projekt noch keine Frist festlegen, es nicht umbenennen und nicht abbrechen. Alle drei Funktionen gibt es über die [API](/develop/api) (`PATCH /v1/projects/{id}`), die auch das Budget und den Plan ändert.
- Ein Projekt hat einen leitenden Bot, und sein Chat läuft mit diesem Bot.
- Ticket-Labels und Fälligkeitsdaten gibt es in der API, sie werden aber nicht auf dem Board angezeigt.

## Verwandte Themen

- [Die Bibliothek](/guide/library)
- [Routinen](/guide/routines)
- [Bots, die zusammenarbeiten](/guide/bots-together)
- [Nutzung und Budgets](/guide/usage)
- [Gruppenchats](/guide/group-chats)
- [API](/develop/api)
