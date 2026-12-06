# Bots in der Notch und in der Menüleiste

Auf einem Mac hält dich Casama oben am Bildschirm auf dem Laufenden, egal welche App vorne ist: der Fortschritt eines Bots rund um die Kamera (die Notch) und in der Menüleiste. Du kannst eine Anfrage beantworten, einen Bot stoppen oder einen Bot etwas fragen, ohne das Casama-Fenster zu öffnen.

## Das Fenster schließen

Wenn du das Casama-Fenster schließt, läuft die App in der Menüleiste weiter, sodass deine Bots dich weiterhin erreichen. **Cmd+Q** beendet sie. Klicke auf das Dock-Symbol, das Menüleistensymbol oder die Notch, um das Fenster zurückzuholen.

## Die Notch

Während ein Bot an etwas arbeitet, das du gestartet hast, wächst die Notch und zeigt sein Zeichen und eine kleine Anzeige. Bewege den Zeiger darüber (oder klicke darauf), um die Liste zu öffnen:

- **Arbeitet:** der Bot, was er gerade tut, in Alltagssprache („Sucht im Web“), wie lange er schon dabei ist, und **Stoppen**.
- **Braucht dein OK:** Die Notch öffnet sich von selbst, auch wenn eine andere App vorne ist, und zeigt, was der Bot tun möchte. **Erlauben** und **Ablehnen** beantworten es direkt dort; eine Anfrage mit hohem Risiko bietet zusätzlich **Öffnen**, damit du sie zuerst vollständig lesen kannst. Nichts wird je ohne einen Klick beantwortet.
- **Möchte, dass du übernimmst:** **Öffnen** bringt dich zum Computer des Bots.
- **Fertig:** Das wird zwei Sekunden lang angezeigt, dann geht die Notch wieder in Ruhe.

Die Notch zeigt auch Anfragen an dich aus dem Durchlauf einer anderen Person, etwa aus der Routine eines Teammitglieds.

### Aus der Notch fragen

Öffne die Notch und tippe in **Einen Bot fragen…**. Die Frage geht an den Bot, den du zuletzt gefragt hast (wähle im Menü daneben einen anderen), die Notch schließt sich, und der Durchlauf erscheint in der Notch wie jeder andere. Ist der Bot nicht erreichbar, öffnet sich das Casama-Fenster mit deiner Nachricht.

Zieh Dateien auf die Notch, um einen Bot dazu zu fragen: **Ablegen, um einen Bot zu fragen** öffnet die Schnellanfrage mit den Dateien im Anhang.

### Ein Sprachanruf in der Notch

Während du mit einem Bot telefonierst, zeigt die Notch den Anruf: das Zeichen des Bots, eine Pegelanzeige, die sich mit der sprechenden Seite bewegt, und wie lange der Anruf schon läuft. Bewege den Zeiger darüber für **Mikro aus** (oder **Mikro an**) und **Auflegen**, die dasselbe tun wie die Schaltflächen auf dem Anrufbildschirm. Beim Auflegen wird das Transkript wie gewohnt im Chat gespeichert. Klicke auf den Namen des Bots, um das Anruffenster zurückzuholen.

### Macs ohne Notch

Auf einem Mac ohne Notch oder auf einem externen Display steht stattdessen eine kleine Pille oben am Bildschirm, während ein Bot arbeitet, und verschwindet, wenn nichts los ist.

## Die Menüleiste

Das Casama-Symbol in der Menüleiste hat einen Punkt, solange dich etwas braucht. Klicke darauf für dieselbe Liste plus **Schnellanfrage…**, **Casama öffnen**, **Einstellungen…** und **Beenden**.

## Windows und Linux: der Infobereich

Windows und Linux haben keine Notch, deshalb trägt das Casama-Symbol im Infobereich dieselbe Liste. Klicke darauf, um jeden arbeitenden Bot zu sehen und was er gerade tut, mit denselben Schaltflächen: **Stoppen**, solange er arbeitet, **Erlauben** und **Ablehnen**, wenn er um ein OK bittet, und **Öffnen**. Anfragen an dich aus dem Durchlauf einer anderen Person (der Routine eines Teammitglieds) erscheinen hier auch. Der Tooltip sagt, was am wichtigsten ist, und unter Linux steht der Name des Bots (oder **Braucht dich**) neben dem Symbol. **Casama öffnen** und **Schnellanfrage…** stehen ganz unten.

Unter GNOME braucht das Symbol einen Infobereich, in dem es sitzen kann. Ubuntu liefert einen als Erweiterung **Ubuntu AppIndicators** mit, die eventuell ausgeschaltet ist: Schalte sie in der App „Erweiterungen“ ein oder führe `gnome-extensions enable ubuntu-appindicators@ubuntu.com` aus. Standard-GNOME (Fedora und andere) braucht die Erweiterung „AppIndicator and KStatusNotifierItem Support“. Ohne Infobereich zeigt **Braucht dich** in der Seitenleiste der App dieselbe Liste.

## Einstellungen

Unter **Einstellungen → App**, neben **Bei Anmeldung öffnen**:

| Einstellung | Was sie macht |
|---|---|
| **Bots in der Notch anzeigen** | Schalte die Notch aus, um nur das Menüleistensymbol zu behalten. Standardmäßig an |
| **Notch beim Zeigen öffnen** | Aus: Klicke auf die Notch, um sie zu öffnen. Standardmäßig an |

## Datenschutz

- Die Notch erscheint nie in Screenshots, Bildschirmaufnahmen oder bei der Bildschirmfreigabe, sodass ein Bot, der auf deinen Bildschirm schaut, nie seine eigene Anfrage davon abliest.
- Sie braucht keine neuen Berechtigungen: keinen Zugriff auf Bedienungshilfen, keine Bildschirmaufnahme, keine Eingabeüberwachung.
- Sie reagiert nur auf Klicks. Andere Apps können ihre Schaltflächen nicht drücken.

## Barrierefreiheit

VoiceOver liest jede Zeile vor (Bot, was er tut, wie lange) und jede Schaltfläche. Mit **Bewegung reduzieren** pulsiert nichts, und die Notch öffnet und schließt sich mit einer kurzen Überblendung statt mit einem Federeffekt.
