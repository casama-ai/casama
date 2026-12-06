# Was nach Hause geht

Was ein selbst gehostetes Casama an uns sendet. Deine Chats, Dateien und dein Gedächtnis bleiben auf deinem Server.

## Dein Server

Jeder selbst gehostete Server, auch der der Desktop-App, sendet von sich aus genau eine Sache an Casama: eine **tägliche Lizenzmeldung**. Sie enthält deinen Lizenzschlüssel (der dein Casama-Konto oder deine Firma nennt), die Instanz-ID deines Servers, die Engine-Version und zwei Zahlen: wie viele Mitglieder und wie viele Bots der Server hat. Nie Namen, Chats, Dateien oder Gedächtnis. Sie geht an `api.casama.ai` (`CASAMA_LICENSE_SERVER`) und erneuert deinen Schlüssel. Sie lässt sich nicht abschalten, solange der Server einen Online-Schlüssel nutzt. Ein Offline-Business-Schlüssel meldet sich nicht.

Schlägt eine Meldung fehl, weil du offline bist, ändert sich nichts, bis der Schlüssel abläuft. Widerruft Casama eine Lizenz, versetzt die nächste Meldung den Server in den abgelaufenen Zustand: Deine Daten bleiben lesbar und exportierbar, und neue Bot-Läufe stoppen.

Alles andere vom Server ist aus, solange du es nicht einschaltest:

- **Nutzungs-Ping:** standardmäßig aus. Mit `TELEMETRY=on` sendet der Server einmal pro Woche eine zufällige Instanz-ID, die Casama-Version und die Zahl der Bots und Nutzer, die in den letzten 7 Tagen aktiv waren.
- **Produktanalyse und Fehlerberichte:** aus, solange du keine eigenen Schlüssel setzt. Sie gehen dorthin, wohin du sie schickst.
- **`DO_NOT_TRACK=1`** schaltet alles Optionale ab.

Ein Zustands-Heartbeat für Business-Server ist für ein späteres Release geplant: Versionen, Image-Digests, Migrationsstand und Zustand der Dienste, nie Chats, Dateien oder Gedächtnis. Er wird standardmäßig an sein und sich mit einer Einstellung abschalten lassen.

## Was du nutzt

Diese Funktionen sprechen nur wegen ihrer Aufgabe mit Casama oder mit anderen:

| Funktion | Was deinen Server verlässt | Abschalten |
| --- | --- | --- |
| Die Galerie | Lädt den öffentlichen Katalog von `gallery.casama.ai` und Nutzungszahlen von `api.casama.ai`. Deine Installationen werden nicht gesendet | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | Name, Adresse und Meldungen des Servers | Aus, bis du es einschaltest |
| Benachrichtigungen aufs Telefon | Die Apps aus den Stores bekommen Benachrichtigungen nur über das Push-Relay von Casama, daher läuft eine Benachrichtigung für dein Telefon unterwegs über Casama Cloud. Dort wird nichts gespeichert: weder die Geräte-Tokens noch der Text | Schalte private Benachrichtigungen ein, um sie ohne den Text zu senden |
| [Modelle von Casama Cloud](#casama-cloud-models) | Prompts und Antworten der Bots, die du umstellst, auf der Durchreise | Aus, bis ein Admin es einschaltet |
| [Cloud-Computer und Credits](/self-hosting/casama-link-cloud) | Befehle an Computer und Modellaufrufe | Aus, bis du einen Schlüssel hinzufügst |
| [Umzug zu oder von Casama Cloud](#when-you-move-to-casama-cloud) | Der gesamte Workspace, einmal | Nur, wenn du einen Umzug startest |
| Modelle | Deine Unterhaltungen gehen an den Modellanbieter, den du gewählt hast. Ein lokales Modell behält sie auf deiner Maschine | Deine Wahl des Modells |
| Apps und Websuche | Was ein Bot an die Dienste sendet, die du verbindest | Deine Verbindungen |

Die Anmeldung mit deinem Casama-Konto, um eine Lizenz zu bekommen, ist eine normale Anmeldung bei Casama Cloud, für die unsere [Datenschutzerklärung](https://casama.ai/privacy) gilt.

## Modelle von Casama Cloud

Aus, bis ein Server-Admin es unter **Einstellungen → Modelle → Casama Cloud** einschaltet. Dann gilt für die Bots und Aufgaben, die es nutzen:

- **Läuft durch:** Die Nachrichten, die ein Bot an das Modell sendet, und seine Antwort gehen über Casama Cloud an den Modellanbieter. Casama speichert sie nicht.
- **Erfasst:** der Name des Servers, das Modell, die Token-Zahlen und die Kosten. Sie erscheinen auf der Cloud-Rechnung des zahlenden Workspace und auf dem Nutzungsbildschirm deines Servers. Aufrufe für eine Person tragen eine undurchsichtige ID, damit ein Tageslimit pro Person funktioniert.
- **Außerdem gesendet:** eine tägliche Prüfung von Abo, verbleibender Nutzung und Plätzen sowie die Mitgliederzahl des Servers aus der Lizenzmeldung.
- **Bleibt zu Hause:** Bots, Chats, Gedächtnis, Dateien und Computer. Aufgaben, die deine eigenen Schlüssel nutzen, etwa Live-Sprache, Telefonanrufe und Video, gehen nie an Casama.

Mitglieder eines Servers mit Business- oder Testlizenz werden einmal informiert, wenn zum ersten Mal einer ihrer Bots über Casama Cloud antwortet. Abschalten stoppt all das auf einmal. Siehe [Modelle von Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Wenn du zu Casama Cloud umziehst

Nur wenn du einen Umzug startest, sendet der Server den Workspace an Casama Cloud, von Server zu Server, einmal: Bots, Chats und Läufe, Gedächtnis, Routinen, Dateien, Apps und ihre Daten, Plugins, Einstellungen und den Home-Ordner jedes Computers. Schlüssel für Modelle und Chat-Apps gehen nur mit, wenn **Meine Schlüssel mitbringen** angehakt ist, versiegelt, sodass nur Casama Cloud sie lesen kann. Casama Cloud speichert den Workspace dann wie jeden anderen Workspace und rechnet ihn auch so ab. Der Umzug zurück auf deinen eigenen Server sendet ihn in die andere Richtung. Siehe [Zu Casama Cloud umziehen](/self-hosting/move-to-cloud).

## Die offiziellen Apps

Die mit deinem Server verbundenen Casama-Apps senden nur Absturzberichte und einmal täglich einen anonymen Ping „die App wurde heute genutzt“. Keine Bildschirme, keine Ereignisse, keine Konto-ID. Wenn du **Einstellungen → Datenschutz → Nutzungsdaten teilen** ausschaltest, hört das auf. Siehe [Datenschutz und Sicherheit](/guide/privacy).

## Siehe auch

- [Lizenzen](/self-hosting/licenses)
- [Zu Casama Cloud umziehen](/self-hosting/move-to-cloud)
- [Konfiguration](/self-hosting/configuration#telemetry-and-observability)
- [Datenschutz und Sicherheit](/guide/privacy)
