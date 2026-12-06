# Geräteverbindungen und Gesundheit

Mit Geräteverbindungen können deine Bots persönliche Daten von deinem Telefon oder Computer nutzen, etwa deinen Kalender, deine Kontakte und tägliche Gesundheitszusammenfassungen. Nutze sie, wenn ein Bot rund um deinen Terminplan planen, einen Kontakt nachschlagen oder bemerken soll, dass du weniger als sonst geschlafen hast. Die Daten gehören nur dir: Selbst Workspace-Admins können sie nicht sehen.

## Daten von einem Gerät teilen

1. Öffne auf dem Gerät **Einstellungen** → **Erweitert** → **Geräteverbindungen**.
2. Schalte eine Datenart ein. Erst jetzt erscheint die Berechtigungsabfrage des Systems.
3. Lege optional **Aufbewahren für** und **Nur private Modelle** fest (siehe unten).

Jede Art ist aus, bis du sie einschaltest. Das Einschalten einer Art gibt noch keinem Bot Zugriff.

## Einen Bot lesen lassen

Wenn ein Bot zum ersten Mal eine Datenart braucht, fragt er im Chat: „Anna möchte deinen Kalender nutzen“. Tippe auf **Erlauben** oder **Nicht jetzt**. Der Bot macht so oder so weiter.

Du kannst einen Bot auch erlauben, bevor er fragt: Öffne in **Geräteverbindungen** **Erweitert** und tippe unter der Art auf **Einen Bot erlauben** und wähle einen aus. Erlaubte Bots erscheinen dort ebenfalls. Tippe auf **×** neben einem Bot, um ihm den Zugriff zu entziehen.

Die Regeln:

- Ein Bot liest deine Gerätedaten nur in Durchläufen, die für dich handeln: deinen eigenen Chats und deinen eigenen Routinen. Ein Teammitglied, das mit demselben Bot chattet, bekommt nichts.
- Du kannst nur Bots erlauben, auf die du Zugriff hast.
- War dein Gerät in den letzten 15 Minuten online, fragt der Bot es zuerst nach frischen Daten und wartet bis zu 10 Sekunden. Sonst bekommt er die neuesten gespeicherten Zusammenfassungen, mit ihrem Alter.
- Jedes Lesen erscheint in der Zeitleiste des Durchlaufs: welche Art, wie viele Einträge, welche Daten und welche Geräte.
- Gerätedaten erreichen den Bot als nicht vertrauenswürdig gekennzeichnet, da Kalendertitel und ähnlicher Text von anderen Menschen stammen.

## Wenn die Berechtigung des Telefons aus ist

Einen Bot zu erlauben ist ein Schalter; die eigene Berechtigung deines Telefons ist ein anderer. Kann Casama deinen Standort, deine Kalender, Kontakte oder Gesundheitsdaten nicht lesen, weil die Berechtigung des Telefons aus ist, zeigt der Bot eine Karte mit einer Taste, die die Abfrage des Systems oder die richtige Einstellungsseite öffnet. Tippst du auf einem anderen Gerät darauf, bekommt dein Telefon eine Benachrichtigung: Tippe dort darauf, um es abzuschließen. Einstellungen → Berechtigungen listet jede Berechtigung auf, die Casama auf dem Gerät nutzt, auf dem du bist.

Drei Berechtigungen funktionieren anders als die übrigen:

- **Health auf dem iPhone:** iOS zeigt sein Health-Blatt nur einmal und sagt einer App nie, welche Lesezugriffe abgelehnt wurden. Danach öffnet **Health öffnen** die App Health: Tippe auf dein Bild, dann auf **Apps**, dann auf **Casama** und schalte ein, was deine Bots lesen dürfen. Die Zeile erscheint als an, sobald Casama deine Schritte lesen kann.
- **Gesundheit unter Android:** Die App bei Google Play hat Health noch nicht (siehe [Gesundheitsdaten](#health-data)). In einem Build, der damit erstellt wurde, prüft die Zeile, was Health Connect tatsächlich gewährt hat, und bietet an, Health Connect zu installieren, wenn es fehlt.
- **Standort „Immer“ auf dem iPhone:** Die Zeile fragt zusätzlich zu **Beim Verwenden** nach **Immer**. iOS bietet dieses Upgrade einmal an; danach öffnet die Zeile die Einstellungen.

## Was jede Plattform teilt

| Art              | iOS | Android | macOS | Windows | Linux | Was geteilt wird                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Kalender          | Ja | Ja     |       |         |       | Eine Zusammenfassung pro Tag, von gestern bis 30 Tage im Voraus |
| Kontakte          | Ja | Ja     | Ja   |         |       | Namen, Telefonnummern und E-Mail-Adressen             |
| Gesundheitsdaten       | Ja | Ja     |       |         |       | Tages- und Trainingszusammenfassungen (siehe unten)              |
| Orte            | Ja | Ja     |       |         |       | Ankunft an und Verlassen von benannten Orten (iOS); an welchem benannten Ort du bist, während Casama offen ist (Android) |
| Benachrichtigungen     |     | Ja     |       |         |       | Benachrichtigungen von Apps, die du auswählst                     |
| Computeraktivität |     |         | Ja   | Ja     | Ja   | Minuten pro App und die wichtigsten Fenstertitel, pro Stunde      |

Die Web-App teilt keine Gerätedaten. Kalenderzusammenfassungen enthalten bis zu 100 Termine pro Tag. Die Daten werden aktualisiert, wenn die App sich öffnet oder wieder in den Vordergrund kommt.

Orte und Benachrichtigungen dienen vor allem als Geräte-Auslöser, etwa „wenn ich die Arbeit verlasse“. Siehe [Routinen](/guide/routines). Computeraktivität gehört zum Desktop-Kontext. Siehe [Dein eigener Computer](/guide/companion).

## Bots, die Termine hinzufügen

Ein Bot kann deinem Kalender einen Termin hinzufügen. Bei der Standard-Autonomie tut er das ohne Nachfrage; stell den Bot auf **Vor dem Handeln fragen**, wenn du jeden einzeln freigeben willst. Der Termin landet im standardmäßigen beschreibbaren Kalender des Geräts, das zuletzt gesehen wurde. Antwortet dieses Gerät nicht innerhalb von 20 Sekunden, erfährt der Bot, dass es passiert, sobald das Gerät das nächste Mal online ist.

## Gesundheitsdaten

Gesundheit verbindet Apple Health auf iPhone und iPad. Unter Android liest es Health Connect, aber die App bei Google Play lässt das vorerst weg, es kommt in einer späteren Version zurück; ein Build, den du selbst erstellst, schaltet es mit `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh` ein. Es teilt nur Zusammenfassungen, nie Rohwerte wie eine Herzfrequenzreihe oder Schlafabschnitte. Der Server lehnt alles andere ab.

| Zusammenfassung | Was sie enthält                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Tag     | Schlafbeginn, Schlafende, Minuten und Minuten pro Schlafphase; Schritte; aktive Energie; Anzahl der Trainings; Ruhepuls; Herzfrequenzvariabilität; Gewicht |
| Training | Aktivität, Beginn, Ende, Minuten, Energie, Strecke und durchschnittliche Herzfrequenz                                             |

Dein Gerät erstellt diese Zusammenfassungen selbst. Schlaf zählt für den Morgen, an dem er endet. Uploads umfassen jedes Mal, wenn die App sich öffnet oder zurückkommt, die letzten 7 Tage, sodass ein verpasster Morgen nachgeholt wird.

**Zyklusprotokoll**, **Blutzucker** und **Blutdruck** sind eigene Schalter unter Gesundheit, standardmäßig aus. Ihre Systemberechtigungen werden erst abgefragt, wenn du sie einschaltest, und der Server verwirft sie, außer du hast das getan.

Liest ein Bot Gesundheitsdaten, wird jeder Tag mit deinen eigenen vorherigen 30 Tagen verglichen (mit mindestens 5 früheren Tagen), in einfachen Worten: „niedriger als sonst bei dir“, „etwa wie sonst bei dir“ oder „höher als sonst bei dir“. Bots geben nie medizinischen Rat.

::: warning Gesundheitsdaten und Verschlüsselung
Auf Casama Cloud werden Gesundheitsdaten nur gespeichert, wenn die Verschlüsselung ruhender Daten für einen Workspace, der dir gehört, an ist. Sonst wird der Upload mit „Gesundheitsdaten brauchen Verschlüsselung ruhender Daten“ abgelehnt. Selbst gehostete Server entscheiden mit `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` oder `off`; `auto` verlangt sie, wenn die Abrechnung an ist). Siehe [Datenschutz und Daten](/guide/privacy).
:::

## Datenschutzeinstellungen pro Art

| Einstellung                  | Was sie bewirkt                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Aufbewahren für**             | Wie lange Daten aufbewahrt werden: **Nur live**, 7, 30 oder 90 Tage oder ein Jahr, wo das der Standard ist |
| **Nur private Modelle**  | Nur Bots, deren Modelle alle auf diesem Rechner oder in einem privaten Netzwerk laufen, können sie lesen            |

Standard ist ein Jahr für Kalender, Kontakte und Gesundheit und 90 Tage für Orte und Benachrichtigungen. Mit **Nur live** gehen frische Daten an den Bot, ohne gespeichert zu werden.

**Nur private Modelle** zählt jedes Modell in der Einrichtung des Bots, auch Ausweichmodelle. Jedes muss einen Schlüssel nutzen, dessen Adresse lokal oder privat ist, etwa `localhost`, ein privater IP-Bereich oder ein Name auf `.local` oder `.internal`.

## Ausschalten und vergessen

- Das Ausschalten einer Art löscht ihre gespeicherten Daten.
- **Dieses Gerät vergessen** unter **Deine anderen Geräte** löscht alles, was dieses Gerät geteilt hat.
- Abgelaufene Daten werden automatisch gelöscht.
- Ein Datenschutz-Export enthält deine Geräte, Daten und Bot-Berechtigungen, und das Löschen deines Kontos entfernt Gerätedaten sofort.

Alle Gerätedaten werden im Ruhezustand mit dem Schlüssel des ältesten Workspace verschlüsselt, der dir gehört und bei dem Verschlüsselung eingeschaltet ist, sofern es einen gibt.

## Grenzen

- Für Erinnerungen und Fotos gibt es in der App noch keinen Sammler, sie erscheinen also nicht in **Geräteverbindungen**. Ein Bot, der eine Erinnerung hinzufügen will, kann das nicht abschließen.
- Kalender unter macOS, Windows und Linux werden noch nicht erfasst.
- Für Kalender, Kontakte und Gesundheit gibt es keine Aktualisierung im Hintergrund. Die Daten werden aktualisiert, wenn du die App öffnest.
- Noch nicht alle Sammler wurden auf echten Telefonen geprüft.

## Verwandte Themen

- [Routinen](/guide/routines)
- [Dein eigener Computer](/guide/companion)
- [Datenschutz und Daten](/guide/privacy)
- [Autonomie und Freigaben](/guide/autonomy)
