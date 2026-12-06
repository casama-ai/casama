---
description: "Casama auf der Apple Watch: Antworte deinen Bots, frage sie per Sprache etwas und sieh, wer gerade arbeitet. Erfordert watchOS 26 und funktioniert ohne iPhone in der Nähe."
---

# Casama auf der Apple Watch

Mit der Watch-App kannst du deinen Bots antworten, sie per Sprache etwas fragen und sehen, wer arbeitet – direkt vom Handgelenk. Sie meldet sich selbst an, arbeitet weiter, wenn dein iPhone außer Reichweite ist, und überlässt alles Längere dem Telefon.

Sie erfordert watchOS 26 oder neuer. Für Wear OS-Uhren siehe [Casama auf Wear OS](./wear-os).

## Was du tun kannst

| Bildschirm | Was er tut |
|---|---|
| **Jetzt** | Der erste Bildschirm. Zuerst **Braucht dich**, dann jeder Bot, der gerade arbeitet, mit seinem aktuellen Schritt und einer Uhr, danach das, was als Nächstes läuft. Wenn nichts wartet: **Alles erledigt**. |
| **Braucht dich** | Beantworte eine Anfrage mit **Erlauben** oder **Ablehnen** oder einen Vorschlag mit **Machen** oder **Nicht jetzt**. |
| **Fragen** | Öffnet die Spracherkennung. Sag eine Sache, und der Bot antwortet. |
| **Bots** | Bis zu acht Bots und wo jeder steht. Tippe einen an, um seinen letzten Chat zu sehen. |
| **Als Nächstes** | Routinen in der Reihenfolge, in der sie laufen, jeweils mit **Jetzt ausführen**. |
| **Briefing** | Das heutige Morgen-Briefing mit **Vorlesen**. |
| **Einstellungen** | Wer angemeldet ist, welchen Bot **Fragen** nutzt und die Datenschutz-Schalter darunter. |

Eine Antwort erscheint als reiner Text, bis zu ein oder zwei Bildschirme lang. Eine längere endet mit „Weiter auf dem iPhone“. Eine Karte, eine Seite, eine Datei oder ein Bild erscheint als eine Zeile mit **Auf dem iPhone öffnen**.

**Auf dem iPhone öffnen** öffnet es in Casama auf dem Telefon, wenn die App vor dir geöffnet ist. Andernfalls hinterlässt es eine Benachrichtigung auf deinem Telefon, die es beim Antippen öffnet.

## Anmelden

**Über dein iPhone.** Öffne Casama auf der Watch, während Casama auf dem iPhone angemeldet ist. Das Telefon meldet die Watch für dich an, und beide bestätigen das. Wenn die iPhone-App nicht läuft oder auf dem Telefon noch niemand angemeldet ist, zeigt die Watch „Öffne Casama auf dem iPhone zum Abschließen“ und meldet sich an, sobald du das getan hast. Wenn die [App-Sperre](./privacy) aktiviert ist, fragt das iPhone nach, bevor es die Watch anmeldet. Sagst du dort Nein, wartet die Watch, bis du auf **Erneut versuchen** tippst.

**Mit Code.** Wähle auf der Watch **Mit Code anmelden**. Sie zeigt einen Code an, der zehn Minuten gültig ist. Öffne in Casama auf deinem Telefon oder Computer **Einstellungen → Watch → Watch mit Code anmelden**, gib ihn ein, prüfe, welche Watch anfragt, und tippe auf **Anmelden**. Das funktioniert mit Casama Cloud. Ein [selbst gehosteter](/self-hosting/) Server meldet eine Watch über das iPhone an.

Die Watch speichert niemals dein Passwort. Sie erzeugt einen eigenen Schlüssel, und nur dessen Fingerabdruck verlässt sie.

## Auf eine Anfrage antworten

Wenn ein Bot dein OK braucht, kommt eine Benachrichtigung mit **Erlauben** und **Ablehnen** an dein Handgelenk. Der Server entscheidet, was eine Watch erlauben darf:

| Die Anfrage | Auf der Watch |
|---|---|
| Geringes Risiko | **Erlauben** mit einem Tippen oder **Ablehnen** |
| Mittleres Risiko | **Halten zum Erlauben**, nachdem angezeigt wird, was gesendet oder geändert wird, oder **Ablehnen** |
| Hohes Risiko oder eine Zahlung | **Auf dem iPhone prüfen** oder **Ablehnen** |
| Eine Übernahme, ein Passwort, eine Frage einer verbundenen App, ein neuer Skill | **Auf dem iPhone öffnen** |

**Immer erlauben** gibt es auf der Watch nicht: Es ändert, wie sich ein Bot fortan verhält, und gehört aufs Telefon. **Ablehnen** funktioniert immer. Bei einer bereits beantworteten Anfrage steht „Bereits beantwortet“.

Die Watch ist bei einem Workspace angemeldet, nämlich dem, in dem dein iPhone ist. Eine Benachrichtigung aus einem anderen deiner Workspaces erreicht dein Handgelenk trotzdem, aber ohne Tasten: Sie zeigt an, dass sie aus einem anderen Workspace kommt, und **Auf dem iPhone öffnen** bringt dich dorthin. Wechselst du den Workspace auf dem Telefon, zieht die Watch mit.

Kommt eine Antwort aus einer Benachrichtigung nicht durch (keine Verbindung, ein Serverproblem), öffnet sich die Anfrage auf der Watch und zeigt den Grund, damit du es erneut versuchen kannst.

**Braucht dich** listet auf, was du auf der Watch beantworten kannst. Wartet mehr, als sie anzeigen kann (ein neuer Skill, eine Frage von einer verbundenen App), zeigt sie, wie viel noch auf deinem Telefon wartet.

Auf einer Watch mit Doppeltippen tippt ein Zusammenführen der Finger bei einer Anfrage mit geringem Risiko auf **Erlauben**. Mit VoiceOver wird **Zum Erlauben halten** zu einem Tippen mit einer Rückfrage.

Zum Erlauben muss die Watch an deinem Handgelenk und entsperrt sein. Eine Watch ohne Code kann lesen und ablehnen, aber nicht erlauben.

Wie viel eine Watch erlauben darf, legst du unter **Einstellungen → Watch → Von der Watch erlauben** fest: **Geringes und mittleres Risiko** (Standard), **Nur geringes Risiko** oder **Nie**.

## Per Sprache fragen

Tippe auf **Fragen** und sprich. Die Watch hört nach einem kurzen Moment der Stille auf zuzuhören oder wenn du tippst. Was sie verstanden hat, wird kurz mit **Rückgängig** angezeigt und verschwindet dann. Deine eigenen Vorschläge zum Einstieg stehen unter dem Mikrofon, und **Stattdessen tippen** öffnet die Tastatur, Kritzeln und Diktieren der Watch.

Jede Frage startet einen neuen Chat, so wie die Schnellanfrage auf dem Telefon. **Antworten** bei der Antwort eines Bots setzt diesen Chat fort. Ist die Watch offline, wird die Frage aufbewahrt und gesendet, sobald sie wieder online ist, und der Bildschirm zeigt das an. Kann der Server eine aufbewahrte Frage nach einigen Versuchen nicht annehmen, verwirft die Watch sie und sagt dir Bescheid.

Diktieren und **Vorlesen** nutzen denselben Sprachdienst wie das Telefon und kosten dasselbe. **Sprechen**, ein Live-Anruf, startet weiterhin auf dem Telefon: Anrufe am Handgelenk gibt es noch nicht.

## Auf dem Zifferblatt

**Komplikationen**, die du einem Zifferblatt hinzufügen kannst:

| Form | Komplikation | Zeigt |
|---|---|---|
| Inline | **Casama** | „2 brauchen dich“, sonst die nächste Routine, sonst „Alles erledigt“ |
| Rund | **Braucht dich** | Die Anzahl |
| Rund | **Fragen** | Das Gesicht eines Bots; tippen, um ihn zu fragen |
| Rund | **Credits** | Wie viel du in diesem Zeitraum verbraucht hast |
| Ecke | **Braucht dich** | Die Anzahl |
| Rechteckig | **Braucht dich** | Wer was braucht, mit **Erlauben** direkt bei einer Anfrage mit geringem Risiko und **Prüfen** für den Rest |
| Rechteckig | **Bot** | Ein Bot, sein Stand und sein aktueller Schritt |
| Rechteckig | **Als Nächstes** | Die nächste Routine mit Countdown |

**Smart Stack.** Dreh auf dem Zifferblatt die Digital Crown. **Braucht dich** erscheint, wenn etwas wartet, **Arbeitet**, während ein von dir gestarteter Bot arbeitet, **Als Nächstes** kurz vor einer Routine und **Briefing**, nachdem es eingetroffen ist.

**Steuerelemente** (Kontrollzentrum, der Smart Stack und die Aktionstaste der Apple Watch Ultra): **Casama fragen**, **Mit einem Bot sprechen**, **Routine ausführen**.

**Siri.** Sag „Frag Casama“, „Starte mein Morgen-Briefing in Casama“ (mit dem Namen einer Routine) oder „Was braucht mich in Casama“.

**Einstellungen → Watch** in Casama auf deinem iPhone zeigt, wie du jede davon hinzufügst. Halte dein Zifferblatt gedrückt, tippe auf **Bearbeiten** und wähle dann Casama.

Komplikationen aktualisieren sich nach dem eigenen Zeitplan der Watch und immer, wenn die Watch-App läuft. Konnte sich eine eine halbe Stunde lang nicht aktualisieren, zeigt sie ihren letzten Stand nicht mehr so an, als wäre er aktuell: Eine große zeigt, wie alt er ist („Stand 9:12“), und blendet ihre laufende Uhr und ihre Taste **Erlauben** aus; eine kleine zeigt das Casama-Logo. Der Server sendet Aktualisierungen noch nicht aktiv an ein Zifferblatt.

## Datenschutz

- Bei gesenktem Handgelenk bleiben Anzahlen, Bot-Namen und Uhren sichtbar, deine Worte werden ausgeblendet. Das ist **Details bei gesenktem Handgelenk ausblenden** in den **Einstellungen** der Watch, standardmäßig an.
- **Details auf der Watch zeigen** in Casama auf deinem iPhone (**Einstellungen → Watch**) blendet auf jeder Watch aus, was Bots geschrieben haben: Die Watch zeigt dann nur Anzahlen und Bot-Namen. Solange die App-Sperre an ist, bleibt die Option aus, bis du sie einschaltest. Ist sie aus, zeigt eine auf der Watch geöffnete Benachrichtigung den Bot und „Braucht dein OK“ ohne den Text. Den ersten kurzen Blick auf eine Benachrichtigung, die dein iPhone an die Watch weitergibt, zeichnet das System aus der Kopie des Telefons, also blende auch auf dem iPhone die Benachrichtigungsvorschau aus.
- **Antworttext verbergen** (Einstellungen → Benachrichtigungen) verbirgt Antworttext auf der Watch genauso wie auf dem Telefon.
- Von einer Aufnahme bleibt nichts auf der Watch. Sie behält die letzte Zusammenfassung und den letzten angezeigten Chat und löscht beides, wenn du sie abmeldest.

## Eine Watch entfernen

Öffne in Casama auf deinem iPhone **Einstellungen → Watch**, suche die Watch unter **Angemeldete Watches** und tippe auf **Entfernen**. Sie wird sofort abgemeldet. Du kannst auch auf der Watch auf **Von dieser Watch abmelden** tippen oder dich auf dem Telefon von Casama abmelden. Die Komplikationen einer entfernten Watch zeigen „Öffne Casama, um dich anzumelden“. Eine abgemeldete Watch bleibt abgemeldet, bis du auf ihr auf **Anmelden** tippst.

## Selbst hosten

Eine Watch spricht mit deinem eigenen Server, also muss der Server von der Watch aus erreichbar sein. Unterwegs nutzt du eine [Casama Link](./casama-link)-Adresse. Melde dich über das iPhone an, da eine Watch die Adresse eines Servers nicht selbst herausfinden kann. Die Watch braucht https, außer bei einem Server in deinem Heimnetz (eine Adresse wie `192.168.1.20`, ein `.local`-Name oder ein einfacher Name), den sie auch über http erreicht. Pushes laufen wie beim Telefon über das Relay von Casama Cloud; mit privaten Benachrichtigungen enthalten sie keinen Text, und die Watch holt sich den Rest selbst.

## Grenzen

- Die Watch ist nicht die ganze App. Es gibt keine Bot-Einstellungen, keine Bibliothek und keine Abrechnung.
- Freigaben auf der Watch lassen sich noch nicht für einen ganzen Workspace abschalten. Jede Person legt das für sich fest.
- Eine Apple Watch, die auf watchOS 10 oder älter bleibt, bekommt nur die gespiegelten Benachrichtigungen.
- Das ist neu: Es wurde noch nicht auf jeder Watch ausprobiert.

## Verwandte Themen

- [Casama auf Wear OS](./wear-os)
- [Widgets und Steuerelemente](./widgets)
- [Bots auf dem Sperrbildschirm](./lock-screen)
- [Benachrichtigungen und Aufmerksamkeit](./attention)
