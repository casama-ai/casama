# Durch Vormachen beibringen

Statt Anweisungen zu schreiben, kannst du einem Bot zeigen, wie eine Aufgabe geht. Erledige sie einmal selbst auf dem Desktop-Computer des Bots, während Casama jeden Schritt aufzeichnet, und der Bot macht aus der Aufzeichnung einen [Skill](/guide/skills), den er wiederverwenden kann. Du kannst die Schritte auch als Replay speichern, das ohne das Modell läuft – schneller und günstiger bei Aufgaben, die sich nicht ändern.

## Bevor du anfängst

- Der Bot braucht einen Desktop-[Computer](/guide/computers). Bei einem Computer ohne Bildschirmoberfläche nutze zuerst **Zu Desktop wechseln**.
- Das Beibringen findet in der Live-Ansicht statt, und nur, solange du die Steuerung hast.

## Eine Aufgabe beibringen

1. Öffne den Computer des Bots und tippe auf **Live-Ansicht öffnen**.
2. Tippe auf **Steuerung übernehmen**.
3. Öffne **Mehr** (**⋯**) und tippe auf **Aufgabe beibringen**. Auf einem Team-Computer wählst du **Welcher Bot soll das lernen?**
4. Ein rotes Banner **Aufnahme** erscheint. Erledige die Aufgabe wie gewohnt. Das Banner zeigt den letzten gespeicherten Schritt.
5. Wenn du etwas Sensibles außerhalb eines Passwortfelds eingibst, tippe direkt danach auf **Als Geheimnis markieren**, gib ihm einen **Namen** wie `EMPLOYEE_ID` und tippe auf **Speichern**.
6. Tippe auf **Stoppen**, wenn du fertig bist.

Der Bot schreibt dann aus deiner Aufzeichnung einen Skill-Entwurf in einem neuen Chat namens „Teach: draft a skill“, und die App öffnet den Bildschirm **Neuer Skill**, während er arbeitet („Schreibe einen Skill aus deiner Aufnahme…“).

## Den Skill prüfen und speichern

Der Bildschirm **Neuer Skill** zeigt den Entwurf des Bots:

- **Name (Kleinbuchstaben, Bindestriche)** und **Einzeilige Beschreibung**,
- **Anweisungen**, einschließlich eines Abschnitts zu Eingaben und eines Abschnitts zu Erfolgsprüfungen,
- **Was du gezeigt hast**: die aufgezeichneten Schritte, mit Secrets nur als Namen.

Prüfe die Schritte, Eingaben und Erfolgsprüfungen und wähle dann:

| Schaltfläche | Was sie macht |
| --- | --- |
| **Speichern** | Fügt den Skill zum Bot hinzu. |
| **Speichern und testen** | Fügt den Skill hinzu und öffnet einen Chat, der den Bot bittet, ihn jetzt zu nutzen. |
| **Auch als Replay speichern** | Speichert die Aufzeichnung zusätzlich als Replay (siehe unten). |
| **Verwerfen** | Löscht die Aufzeichnung: jeden Schritt, jeden Snapshot und jeden Screenshot, den sie erfasst hat. |

Konnte der Bot keinen Entwurf schreiben, sagt der Bildschirm das. Du kannst den Skill trotzdem selbst aus den aufgezeichneten Schritten schreiben oder ihn verwerfen.

## Was aufgezeichnet wird

| Du machst | Aufgezeichnet als |
| --- | --- |
| Klicken | Ein Schritt, an dieser Position. |
| Tippen | Ein Schritt, bis du klickst, eine Sondertaste drückst oder 1,5 Sekunden pausierst. |
| Scrollen | Zu einem Schritt zusammengefasst, genauso wie beim Tippen. |
| Sondertasten und Tastenkombinationen | Ein eigener Schritt, etwa `Tab` oder `Ctrl+c`. |

Nach jedem Schritt erfasst Casama, wie der Bildschirm aussieht: den Bedienungshilfen-Snapshot des Desktops (oder des Browsers des Bots), die Adresse im Browser und einen Screenshot. Was sich nicht erfassen lässt, wird übersprungen.

## Datenschutz und Secrets

Die Live-Ansicht hält normalerweise alles, was du tust, vom Bot fern. Das Beibringen ist die einzige Ausnahme, und Casama macht das deutlich:

- Die Aufzeichnung läuft nur, solange du die Steuerung hast, und jeder Schritt prüft das erneut. Verlierst du die Steuerung, stoppt die Aufzeichnung.
- Das rote Banner **Aufnahme** mit **Stoppen** bleibt die ganze Zeit auf dem Bildschirm.
- Text, der in ein Passwortfeld getippt wird, wird nie gespeichert. Der Schritt wird zu einem benannten Platzhalter wie `{{secret:PASSWORD}}`, und der Bot fragt nach dem Wert, wenn er den Skill nutzt.
- **Als Geheimnis markieren** löscht den zuletzt getippten Text aus der Aufzeichnung und macht daraus eine benannte geheime Eingabe. Secrets kannst du nur vor **Stoppen** markieren, weil **Stoppen** die Aufzeichnung an das Modell schickt.
- Nur du kannst deine Aufzeichnungen sehen. Der Start einer Aufzeichnung wird im Audit-Log des Workspace festgehalten.
- Eine Aufzeichnung gleichzeitig pro Computer.

Der Bot bekommt die Aufzeichnung als Text: Schritte nach Seitenadresse gruppiert, jeweils mit dem Anfang des Bildschirm-Snapshots danach. Screenshots werden für dich aufbewahrt, aber nicht an das Modell geschickt.

## Replays

Ein Replay ist eine aufgezeichnete Folge von Browser- oder Desktop-Schritten, die der Bot unverändert ausführt, ohne das Modell aufzurufen. Das ist schneller und günstiger, als den Bot die Aufgabe jedes Mal neu erarbeiten zu lassen. Funktioniert ein Schritt nicht mehr, übernimmt der Bot ab diesem Schritt und kann das Replay aktualisieren.

Jeder Schritt kann enthalten:

- **Parameter** für Werte, die sich zwischen Durchläufen ändern, mit Standardwerten.
- **Secrets** als Platzhalter `{{secret:NAME}}`, jeweils auf die Website beschränkt, zu der sie gehören.
- **Ziele**, die über Rolle und Beschriftung eines Elements gefunden werden statt über die Position, sodass der Schritt auch nach dem Neuladen der Seite funktioniert.
- **Prüfungen**, etwa „die Adresse enthält …“ oder „der Bildschirm zeigt …“.

### Ein Replay speichern

- **Aus einer Beibringen-Aufzeichnung:** Tippe auf dem Bildschirm **Neuer Skill** auf **Auch als Replay speichern**. Klicks werden zu Klicks an der aufgezeichneten Position, getippter Text wird zu einem Parameter mit deiner Eingabe als Standardwert (Secrets bleiben Platzhalter), und jede Seitenadresse wird zu einer Prüfung.
- **Aus einem Chat:** Nachdem der Bot eine Browser- oder Desktop-Aufgabe erledigt hat, bitte ihn, die Schritte als Replay zu speichern. Er speichert die Schritte mit Zielen, Prüfungen und Parametern und weigert sich, Klartext aus Passwortfeldern zu speichern.

### Ein Replay ausführen

1. Öffne das **Bot-Profil → Erweitert → Replays** des Bots.
2. Tippe beim Replay auf **Ausführen**.
3. Prüfe die Werte, die es einsetzt, und führe es dann aus. Der Chat des Durchlaufs öffnet sich.

Der Bot kann ein Replay auch selbst während eines Chats ausführen. Jedes Replay zeigt, wie viele Schritte es hat, wie oft es gelaufen ist und wie viele Durchläufe Hilfe brauchten.

### Wenn ein Schritt fehlschlägt

Ein fehlendes Element, eine fehlgeschlagene Prüfung oder ein Tool-Fehler stoppt das Replay an diesem Schritt. Der Bot erfährt, wo und warum es gestoppt hat und was schon erledigt war, und macht von dort mit dem Modell weiter. Danach kann er anbieten, das Replay zu aktualisieren. Auch ein Replay-Durchlauf durchläuft wie gewohnt deine Freigaberegeln.

Um ein Replay zu löschen, nutze **Löschen** unter **Bot-Profil → Erweitert → Replays**.

## Grenzen

- Das Beibringen braucht einen Desktop-Computer und die Live-Ansicht.
- Klicks aus einer Beibringen-Aufzeichnung sind Bildschirmpositionen, keine Elemente, daher brauchen sie meist als Erstes die Hilfe des Bots, wenn sich ein Bildschirm ändert. Replays, die der Bot aus einem Chat speichert, nutzen stattdessen Elemente.
- Screenshots aus einer Aufzeichnung werden noch nicht an das Modell geschickt.
- Einträge aus Passwortmanagern werden in Replays noch nicht unterstützt.

## Verwandte Themen

- [Skills](/guide/skills)
- [Computer](/guide/computers)
- [Autonomie und Freigaben](/guide/autonomy)
- [Routinen](/guide/routines)
