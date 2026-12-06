---
description: "Casama auf Wear OS: Antworte deinen Bots, frag sie per Sprache und sieh, wer arbeitet – von einer Pixel Watch oder Galaxy Watch aus. Braucht Wear OS 3 oder neuer."
---

# Casama auf Wear OS

Mit der Watch-App kannst du deinen Bots antworten, sie per Sprache etwas fragen und sehen, wer arbeitet – direkt vom Handgelenk. Sie meldet sich selbst an, arbeitet weiter, wenn dein Handy außer Reichweite ist, und überlässt alles Längere dem Handy.

Sie braucht Wear OS 3 oder neuer (eine Uhr ab 2021, etwa eine Pixel Watch oder eine Galaxy Watch). Für die Apple Watch siehe [Casama auf der Apple Watch](./apple-watch).

## Was du tun kannst

| Bildschirm | Was er macht |
|---|---|
| **Jetzt** | Der erste Bildschirm. Zuerst **Braucht dich**, dann jeder arbeitende Bot mit seinem Schritt und einer Uhr, dann was als Nächstes läuft. Wartet nichts: **Alles erledigt**. |
| **Braucht dich** | Beantworte eine Anfrage mit **Erlauben** oder **Ablehnen** oder einen Vorschlag mit **Ausführen** oder **Nicht jetzt**. |
| **Fragen** | Startet das Zuhören. Sag eine Sache, und der Bot antwortet. |
| **Bots** | Bis zu acht Bots und wo jeder steht. Tippe auf einen, um seinen letzten Chat zu sehen. |
| **Als Nächstes** | Routinen in der Reihenfolge ihrer Ausführung, jeweils mit **Jetzt ausführen**. |
| **Briefing** | Das Briefing von heute Morgen, mit **Vorlesen**. |
| **Einstellungen** | Wer angemeldet ist, der Bot, den **Fragen** nutzt, und die Datenschutzschalter unten. |

Eine Antwort erscheint als reiner Text, bis zu ein oder zwei Bildschirme lang. Eine längere endet mit „Weiter auf dem Telefon“. Eine Karte, eine Seite, eine Datei oder ein Bild erscheint als eine Zeile mit **Am Telefon öffnen**. Wische nach rechts, um einen Bildschirm zu schließen.

**Am Telefon öffnen** öffnet diesen Bildschirm in Casama auf deinem Handy. Ist Casama dort nicht geöffnet, hinterlässt es stattdessen eine Benachrichtigung auf dem Handy; tippe darauf, um an dieselbe Stelle zu gelangen.

## Anmelden

**Über dein Handy.** Öffne Casama auf der Watch, während Casama auf dem Handy angemeldet ist. Das Handy meldet die Watch für dich an, und beide zeigen das an. Läuft die Handy-App nicht, sagt die Watch „Öffne Casama auf deinem Handy, um abzuschließen“; öffne sie innerhalb von fünfzehn Minuten oder tippe auf der Watch auf **Erneut versuchen**. Mit eingeschalteter [App-Sperre](./privacy) fragt das Handy, bevor es die Watch anmeldet.

Eine neue Watch fragt das Handy von selbst. Eine Watch, die abgemeldet wurde, tut das nicht: Tippe auf ihr auf **Anmelden**, wenn du sie zurückhaben willst.

**Mit Code.** Wähle auf der Watch **Mit Code anmelden**. Sie zeigt einen Code an, der zehn Minuten gültig ist. Öffne in Casama auf deinem Telefon oder Computer **Einstellungen → Watch → Watch mit Code anmelden**, gib ihn ein, prüfe, welche Watch anfragt, und tippe auf **Anmelden**. Das funktioniert mit Casama Cloud. Ein [selbst gehosteter](/self-hosting/) Server meldet eine Watch über das Telefon an.

Die Watch speichert niemals dein Passwort. Sie erzeugt einen eigenen Schlüssel, bewahrt ihn verschlüsselt auf der Watch auf, und nur dessen Fingerabdruck verlässt sie.

## Eine Anfrage beantworten

Wenn ein Bot dein OK braucht, zeigt die Watch eine eigene Benachrichtigung mit **Erlauben** und **Ablehnen**. Der Server entscheidet, was eine Watch erlauben darf:

| Die Anfrage | Auf der Watch |
|---|---|
| Geringes Risiko | **Erlauben** mit einem Tippen, oder **Ablehnen** |
| Mittleres Risiko | **Halten zum Erlauben**, nachdem sie gezeigt hat, was gesendet oder geändert wird, oder **Ablehnen** |
| Hohes Risiko oder eine Zahlung | **Auf dem Telefon prüfen** oder **Ablehnen** |
| Eine Übernahme, ein Passwort, eine Frage einer verbundenen App, ein neuer Skill | **Am Telefon öffnen** |

**Immer erlauben** gibt es auf der Watch nicht: Es ändert, wie sich ein Bot von da an verhält, und das gehört aufs Telefon. **Ablehnen** funktioniert immer. Eine Anfrage, die schon jemand beantwortet hat, zeigt „Bereits beantwortet“. Mit TalkBack wird **Halten zum Erlauben** zu einem Tippen mit einer Rückfrage zur Bestätigung.

**Ausführen** bei einem Vorschlag startet ihn. Kann er nicht starten, bleibt der Vorschlag stehen: Ohne Credits sagt die Watch „Keine Credits mehr“, und aus jedem anderen Grund bietet sie **Am Telefon öffnen** an, wo Casama den Grund nennt.

Wie viel eine Watch erlauben darf, wählst du unter **Einstellungen → Watch → Von der Watch aus erlauben**: **Geringes und mittleres Risiko** (Standard), **Nur geringes Risiko** oder **Nie**.

Sobald die Watch-App eigene Benachrichtigungen hat, sagt Casama dem System, die Kopie des Telefons nicht auf der Watch zu zeigen, sodass eine Anfrage nur einmal erscheint. Schaltest du die Benachrichtigungen für Casama auf der Watch aus, erscheinen die Kopien des Telefons wieder auf der Watch.

Die Watch ist bei einem Workspace angemeldet, dem, den dein Telefon ausgewählt hatte. Eine Anfrage, ein Vorschlag oder eine Antwort aus einem anderen deiner Workspaces erscheint trotzdem auf der Watch, mit **Am Telefon öffnen** und ohne weitere Schaltflächen: Beantworte sie auf dem Telefon.

Warten mehr Dinge, als die Watch zeigen kann (ein neuer Skill, eine Frage einer verbundenen App), sagt die Liste **Braucht dich**, wie viele weitere auf deinem Telefon warten.

## Per Sprache fragen

Tippe auf **Fragen** und sprich. Sie hört nach einem Moment Stille auf zuzuhören oder wenn du tippst. Was sie verstanden hat, erscheint kurz mit **Rückgängig** und verschwindet dann. Deine eigenen Startvorschläge stehen unter dem Mikrofon, und **Stattdessen tippen** öffnet die Sprach- und Tastatureingabe der Watch.

Jede Frage startet einen neuen Chat, wie die Schnellanfrage auf dem Telefon. **Antworten**, in einer Benachrichtigung oder bei der Antwort eines Bots, setzt diesen Chat fort. Ist die Watch offline, wird die Frage oder Antwort aufbewahrt und gesendet, sobald sie wieder online ist, und der Bildschirm sagt das. Wurde nichts verstanden, sagt sie „Nicht verstanden“ und sendet nichts. Eine aufbewahrte Frage, die der Server nicht annimmt, wird entfernt, und die Watch sagt, welche.

Diktieren und **Vorlesen** nutzen denselben Sprachdienst wie das Telefon und kosten dasselbe. **Sprechen**, ein Live-Anruf, startet weiterhin auf dem Telefon: Ein Anruf am Handgelenk ist noch nicht gebaut.

## Kacheln und Komplikationen

**Kacheln.** Wische vom Zifferblatt nach links und tippe auf **+**, um eine hinzuzufügen:

| Kachel | Zeigt | Schaltfläche |
|---|---|---|
| **Braucht dich** | Die Anzahl und die erste Anfrage | **Erlauben** bei geringem Risiko, **Am Telefon öffnen** für das, was nur das Telefon beantworten kann, sonst **Prüfen** |
| **Fragen** | Das Gesicht eines Bots und zwei Startvorschläge | **Sprechen** |
| **Als Nächstes** | Die nächste Routine und die danach | **Jetzt ausführen** |
| **Bot** | Ein Bot, wo er steht, seine letzte Zeile | **Fragen** |

**Komplikationen.** Halte das Zifferblatt gedrückt, um eine hinzuzufügen:

- **Braucht dich**: die Anzahl (kurzer Text) oder die erste Anfrage (langer Text).
- **Credits**: wie viel du in diesem Zeitraum verbraucht hast.
- **Fragen**: das Gesicht eines Bots; tippe darauf, um ihn zu fragen.

**Einstellungen → Watch** in Casama auf deinem Telefon zeigt, wie du jede hinzufügst.

Ein Bot, den du von der Watch aus gestartet hast, erscheint auch auf dem Zifferblatt, solange er arbeitet, und verschwindet, wenn er fertig ist. Unter Wear OS 7 ist das ein Live Update.

Kacheln und Komplikationen aktualisieren sich nach einem Timer und immer, wenn die Watch-App läuft. Eine, die sich nicht aktualisieren konnte, zeigt, wie alt sie ist. Wear Widgets sind noch nicht gebaut; Kacheln funktionieren auf jeder unterstützten Watch. Der Server schickt Aktualisierungen noch nicht aktiv an eine Kachel oder Komplikation.

## Datenschutz

- Bei gesenktem Handgelenk bleiben Zähler, Bot-Namen und Uhrzeiten sichtbar, und deine Worte werden verborgen. Das ist **Details verbergen, wenn mein Handgelenk gesenkt ist** in den **Einstellungen** der Watch, standardmäßig eingeschaltet.
- **Details auf der Watch anzeigen** in Casama auf deinem Telefon (**Einstellungen → Watch**) blendet auf jeder Watch aus, was Bots geschrieben haben: Die Watch zeigt dann nur Zähler und Bot-Namen. Solange die App-Sperre aktiv ist, ist es aus, bis du es einschaltest.
- **Antworttext verbergen** (Einstellungen → Benachrichtigungen) verbirgt Antworttext auf der Watch genauso wie auf dem Telefon.
- Nichts aus einer Aufnahme wird auf der Watch gespeichert. Sie behält die letzte Zusammenfassung und den letzten Chat, den sie gezeigt hat, und löscht beides, wenn du sie abmeldest.

## Eine Watch entfernen

Öffne in Casama auf deinem Telefon **Einstellungen → Watch**, suche die Watch unter **Angemeldete Uhren** und tippe auf **Entfernen**. Sie wird sofort abgemeldet. Du kannst auch auf der Watch auf **Von dieser Watch abmelden** tippen oder dich auf dem Telefon von Casama abmelden. Die Kacheln und Komplikationen einer entfernten Watch zeigen „Casama öffnen zum Anmelden“. Sie bleibt abgemeldet, bis du auf der Watch auf **Anmelden** tippst.

## Selbst hosten

Eine Watch spricht mit deinem eigenen Server, daher muss der Server von der Watch aus erreichbar sein. Unterwegs nutzt du eine Adresse von [Casama Link](./casama-link). Melde dich über das Telefon an, da eine Watch die Adresse eines Servers nicht selbst herausfinden kann. Die Adresse muss mit `https` beginnen oder in deinem Heimnetz einfach `http` sein (`localhost`, ein `.local`-Name oder eine Adresse wie `192.168.1.10`); bei jeder anderen Adresse sagt die Watch, dass sie deinen Server nicht erreicht, statt dich anzumelden. Push-Nachrichten laufen wie beim Telefon über das Relay von Casama Cloud; mit privaten Benachrichtigungen enthalten sie keine Worte, und die Watch holt den Rest selbst.

## Grenzen

- Die Watch ist nicht die ganze App. Es gibt keine Einstellungen für Bots, keine Bibliothek und keine Abrechnung.
- Freigaben von der Watch lassen sich noch nicht für einen ganzen Workspace ausschalten. Jede Person stellt das selbst ein.
- Das ist neu: Es wurde noch nicht auf jeder Watch ausprobiert.

## Verwandte Themen

- [Casama auf der Apple Watch](./apple-watch)
- [Widgets und Steuerelemente](./widgets)
- [Bots auf dem Sperrbildschirm](./lock-screen)
- [Benachrichtigungen und Aufmerksamkeit](./attention)
