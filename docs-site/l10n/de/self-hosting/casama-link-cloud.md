# Modelle, Computer und Credits von Casama Cloud

Betreibe deinen eigenen Casama-Server und lass Casama Cloud die Modellaufrufe bezahlen, die Computer deiner Bots hosten oder beides. Deine Bots, Chats, das Gedächtnis und deine Dateien bleiben auf deinem Server.

Es gibt zwei Wege:

- **[Mit einem Schalter](#use-casama-cloud-models):** Schalte **Casama Cloud** unter **Einstellungen → Modelle** ein. Keine Schlüssel zum Kopieren. Die erste Hälfte dieser Seite.
- **[Mit einem eigenen Schlüssel](#the-manual-way-a-casama-link-key):** Erstelle einen Casama Link-Schlüssel von Hand. Du brauchst ihn für Cloud-Computer, und er funktioniert weiterhin für Modelle. Die zweite Hälfte.

Das ist der kostenpflichtige Teil von Casama Link. Der kostenlose Teil – eine Adresse, die dein Telefon erreicht, plus Benachrichtigungen – steht unter [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access). In der [Übersicht zu Casama Link](/guide/casama-link) siehst du, wie beides zusammenpasst.

Du willst stattdessen keinen Server mehr betreiben? Siehe [Zu Casama Cloud umziehen](/self-hosting/move-to-cloud).

## Modelle von Casama Cloud nutzen

Ein Schalter lässt deine Bots die Modelle von Casama nutzen, bezahlt über ein Abo von Casama Cloud. Du kannst ihn jederzeit ein- oder ausschalten.

1. Öffne **Einstellungen → Modelle** und wähle **Casama Cloud**. Nur Admins des Servers sehen den Schalter. Alle anderen sehen, wer bezahlt.
2. Melde dich mit deinem Casama-Konto an. Wenn du dich schon für deine Lizenz angemeldet hast, entfällt dieser Schritt.
3. Wähle, wer bezahlt. Wähle einen Workspace von Casama Cloud, den du besitzt oder verwaltest. Hast du keinen, wähle **Einen erstellen**.
4. Wähle ein Abo, sofern der Workspace nicht schon eines hat, das dies abdeckt. Oder wähle **Zuerst testen**.
5. Prüfe die Übersicht und wähle dann **Casama Cloud einschalten**.

Über ein Terminal, für einen Server ohne geöffnete App:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` meldet sich mit deinem Konto bei Casama Cloud an und gibt dem Server einen Einmalcode, sodass deine Cloud-Anmeldung den Server nie erreicht. Die CLI muss außerdem als Admin am Server angemeldet sein. Siehe [CLI](/develop/cli).

### Wer bezahlt

Es bezahlt der Workspace von Casama Cloud, den du wählst, nie deine Lizenz. Eine persönliche, Test- oder Business-Lizenz spielt dabei keine Rolle. Abo, enthaltene Nutzung und Tageslimit des Workspace gelten gemeinsam für alles, was er sonst in der Cloud nutzt, und für jeden Server, den er bezahlt. Einen eigenen Preis für Self-Hosting gibt es nicht. Kostenlose Cloud-Abos zählen nicht: Nötig ist ein kostenpflichtiges Abo oder gekaufte Credits.

### Kostenlose Nutzung zum Ausprobieren

**Zuerst testen** gibt dir einmal pro Casama-Konto etwa 0,50 $ kostenlose Nutzung: mehrere hundert Nachrichten. Dafür ist kein Kauf nötig. Ist sie aufgebraucht, bittet dich der Bildschirm, ein Abo zu wählen.

### Was geprüft wird

Jeder Aufruf wird vor dem Ausführen bei Casama Cloud geprüft:

- **Abo.** Der Workspace hat ein kostenpflichtiges Abo, gekaufte Credits oder noch kostenlose Nutzung übrig.
- **Plätze.** Auf einem Server mit Business- oder Testlizenz werden die Personen, die den Server nutzen, wie Plätze in der Cloud gezählt. Über die Plätze des Abos hinaus wird jede weitere Person zum Preis der Cloud für zusätzliche Personen abgerechnet. Die Übersicht zeigt dir die Kosten, bevor du bestätigst.
- **Tageslimit.** Die Cloud und jeder Server, den der Workspace bezahlt, teilen sich ein Tageslimit. Wer es an zwei Orten nutzt, kann also nicht mehr als das Limit ausgeben.
- **Credits** reichen für den Aufruf.

### Abrechnung

Aufrufe werden zu dem Preis abgerechnet, den Casama Cloud verlangt: zuerst aus der enthaltenen Nutzung des Workspace, dann aus seinen Credits. Dieselben Aufrufe erscheinen auf dem Bildschirm **Abrechnung** des Workspace unter dem Namen deines Servers und auf dem Bildschirm **Nutzung** deines Servers, mit der verbleibenden enthaltenen Nutzung und den heutigen Ausgaben im Vergleich zum Limit.

### Was die Übersicht umstellt

- **Chat und Hintergrundarbeit** werden für die Bots umgestellt, die du auswählst. Standardmäßig sind das die Bots ohne funktionierenden Schlüssel. Jeder Bot zeigt, was er vorher genutzt hat und was er jetzt nutzt, und warnt dich, wenn das neue Modell womöglich kürzer oder weniger sorgfältig antwortet. Wenn du unsicher bist, probier es zuerst mit einem Bot.
- **Gedächtnissuche, Bilder, Vorlesen und Diktieren** werden nur dort umgestellt, wo keiner deiner eigenen Schlüssel die Aufgabe abdeckt. Das Gedächtnis ist eine eigene Option: Es wird im Hintergrund neu indexiert, und die Suche funktioniert per Stichwort weiter, bis es aufgeholt hat.
- **Live-Sprache, Telefonanrufe und Video** nutzen weiterhin deine eigenen Schlüssel.

Casama wählt für jede Aufgabe das Modell und kann es wechseln, wenn bessere erscheinen. Bei dir gibt es nichts zu aktualisieren.

### Mitglieder auf einem Server mit Business- oder Testlizenz

Admins legen fest, wer Casama Cloud nutzen darf (alle oder ausgewählte Personen), und können ein Tageslimit pro Person setzen. Beim Modell eines Bots sehen die Personen **Casama Cloud, bezahlt von** mit dem Namen des Workspace und erhalten einen Hinweis, wenn einer ihrer Bots zum ersten Mal darüber antwortet.

### Eigener Schlüssel als Ausweichlösung

Schalte **Wenn Casama Cloud aufgebraucht oder nicht erreichbar ist, meinen eigenen Schlüssel nutzen** ein, damit deine Bots mit deinem eigenen Schlüssel antworten, wenn die Cloud es nicht kann. Jede solche Antwort sagt, dass sie von deinem eigenen Schlüssel kam. Die Option ist standardmäßig aus und erscheint nur, wenn du einen funktionierenden Schlüssel hast. Eine Ausweichlösung in die andere Richtung (dein eigener Schlüssel versagt, die Cloud antwortet) stellst du unter **Wenn Casama Cloud nicht antworten kann** ein.

### Ausschalten

Wähle auf demselben Bildschirm **Ausschalten**. Dort steht jeder Bot mit dem Schlüssel, zu dem er zurückkehrt: sein vorheriger Schlüssel, wenn der noch funktioniert, sonst der Standardschlüssel des Workspace, sonst **Braucht einen Schlüssel**. Bestätige, und die Modelle von Casama Cloud stoppen sofort. Sonst ändert sich nichts, und du kannst es jederzeit wieder einschalten.

### Wenn es stoppt

Nichts scheitert stillschweigend. Bots antworten einmal in klaren Worten, und Routinen warten und machen von selbst weiter, sobald die Ursache behoben ist. Während er wartet, prüft der Server Casama Cloud alle 15 Minuten.

| Was passiert ist | Was die Personen sehen | Was zu tun ist |
| --- | --- | --- |
| Enthaltene Nutzung oder Credits aufgebraucht | „Die Nutzung von Casama Cloud für diesen Monat ist aufgebraucht.“ | **Aufladen** oder **Meinen eigenen Schlüssel nutzen** |
| Tageslimit erreicht | „Das heutige Limit von Casama Cloud ist aufgebraucht.“ Dazu steht, wann es zurückgesetzt wird | Warten oder **Meinen eigenen Schlüssel nutzen** |
| Kein kostenpflichtiges Abo | „Casama Cloud braucht ein Abo für“ den Workspace | **Abos ansehen** |
| Abo beendet | „Das Abo von Casama Cloud für“ den Workspace „ist beendet.“ Du bekommst 3 Tage und 1 Tag vorher Hinweise | **Verlängern** oder **Meinen eigenen Schlüssel nutzen** |
| Abo deckt nicht alle ab | „Das Abo für“ den Workspace „deckt nicht alle ab, die hier Casama Cloud nutzen.“ | Admin: Plätze hinzufügen oder Abo ändern |
| Eine Person hat ihr Limit erreicht | „Du hast das heutige Casama Cloud-Limit auf diesem Server erreicht.“ | **Einen Admin fragen** oder auf das Zurücksetzen warten |
| Eine Person ist nicht berechtigt | „Dein Admin hat Casama Cloud für dich noch nicht eingeschaltet.“ | **Einen Admin fragen** |
| Server getrennt oder Schlüssel widerrufen | „Casama Cloud wurde von diesem Server getrennt.“ | Admin: **Erneut verbinden** |
| Casama Cloud ist nicht erreichbar | Der Server versucht es dreimal still, dann: „Casama Cloud ist gerade nicht erreichbar. Neuer Versuch läuft.“ | **Meinen eigenen Schlüssel nutzen** oder warten |
| Serverlizenz abgelaufen | Der Lizenzbildschirm, wie gewohnt | Lizenz verlängern |

Mit eingeschalteter Ausweichlösung wird jeder dieser Fälle stattdessen mit deinem eigenen Schlüssel beantwortet, mit einem Hinweis darauf einmal am Tag. Bevor ein Limit erreicht ist, bei 80 % der enthaltenen Nutzung oder des Tageslimits, bekommst du ein Banner und eine Benachrichtigung mit **Aufladen** oder **Meinen eigenen Schlüssel nutzen**.

Was an Casama Cloud geht: siehe [Was nach Hause geht](/self-hosting/what-goes-home#casama-cloud-models).

## Der manuelle Weg: ein Casama Link-Schlüssel

Nutze einen selbst erstellten Schlüssel für Cloud-Computer oder für Modelle auf einem Server, der keine App hat, in der du den Schalter umlegen kannst. Die Abrechnung ist dieselbe wie oben.

### 1. Einen Schlüssel in Casama Cloud erstellen

Du musst Inhaber oder Admin des Cloud-Workspace sein.

1. Öffne in der App von Casama Cloud **Einstellungen → Abrechnung**.
2. Öffne **Kosten nach Server, Casama Link-Server und Schlüssel**.
3. Wähle unter **Casama Link** die Option **Neuer Casama Link-Schlüssel**.
4. Gib einen **Servernamen** ein, etwa `home-server`, und wähle **Erstellen**.
5. Kopiere den Schlüssel. Er beginnt mit `kcc_` und wird nur einmal angezeigt.

Ein Schlüssel aus der App kann sowohl Computer als auch Modelle nutzen. Über die API legst du mit `scopes` bei `POST /v1/orgs/{id}/link/keys` fest, was ein Schlüssel darf:

| Scope           | Erlaubt dem Server                                  | Verbraucht Credits |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Computer auf Casama Cloud erstellen und nutzen         | Ja            |
| `models`        | Modelle über Casama Cloud aufrufen                 | Ja            |
| `remote_access` | Eine `casama.link`-Adresse halten                     | Nein             |
| `push`          | Benachrichtigungen an die Store-Apps senden             | Nein             |

Ein Schlüssel, der beim Verknüpfen entsteht (`casama selfhost remote on` oder **Auf deinem Telefon nutzen** in der App), hat nur `remote_access` und `push`.

### 2. Deinen Server einrichten

Füge beide Werte zu `.env` hinzu:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Führe dann `casama selfhost up` aus. API und Worker bieten jetzt einen Computer-Anbieter namens `casama-cloud` an.

::: tip Ein Schlüssel pro Server
Ein Server hat genau einen `CASAMA_CLOUD_KEY`. Um Cloud-Computer oder Credits zusammen mit Fernzugriff zu nutzen, erstelle den Schlüssel über die API mit allen vier Scopes, trage ihn in `.env` ein und führe dann `casama selfhost remote on` aus. Das behält einen Schlüssel, der bereits eine Adresse halten kann. Erneutes Verknüpfen ersetzt den Schlüssel durch einen, der keine Credits ausgeben kann.
:::

### 3. Cloud-Computer nutzen

Erstelle über die API einen Computer mit dem Anbieter `casama-cloud`:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

Der Computer läuft auf Casama Cloud, und Bots nutzen ihn wie jeden anderen Computer: Shell, Dateien, Browser, Schlafen und Aufwecken. Hat der Server keinen `CASAMA_CLOUD_KEY`, schlägt die Anfrage mit `link_cloud_off` fehl. Fehlt dem Schlüssel der Scope `computers`, lehnt Casama Cloud mit `computers_unavailable` ab. Siehe [API](/develop/api) und [Computer](/guide/computers).

### 4. Den Schlüssel für Modelle nutzen

Steht der Schlüssel in `.env`, liest der Server ihn, sobald er ihn braucht. Wenn du den Weg mit dem Schalter genommen hast, überspring diesen Schritt: Der Server hat bereits einen Schlüssel. Um den Schlüssel stattdessen als gewöhnlichen Modellschlüssel zu nutzen, füge einen OpenRouter-Modellschlüssel hinzu, der auf Casama Cloud zeigt, mit dem Casama Link-Schlüssel als API-Schlüssel:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Wähle dann diesen Schlüssel und ein Modell in den Einstellungen eines Bots. Casama Cloud reicht die Aufrufe an den eigenen Modellanbieter weiter (standardmäßig OpenRouter) und rechnet die Kosten ab, die dieser Anbieter meldet. Ein Aufruf kann höchstens 32.768 Ausgabe-Tokens anfordern (mehr wird darauf gekürzt) und braucht genug Credits für seinen Prompt und diese Ausgabe. Ein gestreamter Aufruf, den du vorzeitig stoppst, wird für seinen Prompt und die bisherige Ausgabe abgerechnet, Reasoning eingeschlossen.

### Abrechnung für Computer und Schlüssel

| Was                | Wie abgerechnet wird                                              |
| ------------------- | ------------------------------------------------------------ |
| Laufzeit von Cloud-Computern | Pro Stunde, vom Erstellen oder Aufwecken bis zum Schlafen oder Löschen          |
| Modellaufrufe         | Die vom Anbieter gemeldeten Kosten plus Aufschlag von Casama Cloud     |

Die Nutzung erscheint auf dem Bildschirm **Abrechnung** des Cloud-Workspace mit dem Namen deines Servers und wird von seinen Credits abgezogen. Sind die Credits aufgebraucht, werden neue Computer, Aufweckvorgänge, Befehle und Modellaufrufe mit `out_of_credits` abgelehnt, bis Credits nachgeladen werden. Modellaufrufe stoppen außerdem für den Tag, wenn der Workspace sein Tageslimit für Modell-Credits erreicht. Siehe [Nutzung, Budgets und Abos](/guide/usage).

Cloud-Computer folgen dem Abo des Cloud-Workspace und werden mit dessen eigenen gehosteten Computern zusammengezählt: wie viele Computer er haben und gleichzeitig laufen lassen kann (`plan_limit`), seine Computerstunden für den Monat (`computer_hours_exceeded`) und seine Computergröße (eine größere angeforderte Größe wird auf die des Abos gekürzt). Gehen dem Workspace die Credits oder Computerstunden aus, schickt Casama Cloud seine laufenden Computer selbst schlafen, und beim nächsten Aufwecken werden sie aus diesem Schlaf wiederhergestellt.

### Einen Schlüssel widerrufen

1. Öffne in Casama Cloud **Einstellungen → Abrechnung** und dann **Kosten nach Server, Casama Link-Server und Schlüssel**.
2. Wähle unter **Casama Link** das Löschsymbol neben dem Server.
3. Bestätige mit **Widerrufen**.

Dieser Server hört sofort auf, Cloud-Computer und Credits zu nutzen. Hielt der Schlüssel auch eine Adresse, wird diese ebenfalls entfernt.

### Grenzen

- Live-Ansicht und Terminals für Cloud-Computer sind über Casama Link nicht verfügbar. Bots können den Computer trotzdem nutzen.
- Die App bietet beim Erstellen eines Computers keine Option, den Anbieter `casama-cloud` zu wählen. Nutze die API.
- Ein Cloud-Computer gehört zu dem Cloud-Workspace, der ihn zuerst erstellt hat. Andere Cloud-Workspaces können ihn nicht nutzen.

## Siehe auch

- [Zu Casama Cloud umziehen](/self-hosting/move-to-cloud)
- [Was nach Hause geht](/self-hosting/what-goes-home)
- [Übersicht zu Casama Link](/guide/casama-link)
- [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)
- [Computer-Anbieter](/self-hosting/computers#casama-link-computers)
- [Konfiguration](/self-hosting/configuration#casama-link)
- [Nutzung, Budgets und Abos](/guide/usage)
- [CLI](/develop/cli)
