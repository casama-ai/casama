# Auf deinem Computer installieren

Die Desktop-App von Casama kann mit einem Klick einen Server auf deinem eigenen Computer betreiben. Ein Terminal brauchst du nicht. Eine private Lizenz ist für die private Nutzung durch eine Person kostenlos; für die Arbeit brauchst du eine [Business-Lizenz](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Welche Apps das können

| App | Auf diesem Computer ausführen |
| --- | --- |
| Mac, heruntergeladen von [casama.ai/download](https://casama.ai/download) | Ja |
| Windows-Desktop-App | Ja |
| Linux-Desktop-App | Ja |
| Mac App Store | Nein |
| iPhone, iPad, Android, Web | Nein. Sie verbinden sich mit deinem Server, siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access) |

## Was du brauchst

- **Docker.** Docker Desktop auf einem Mac oder unter Windows (Windows nutzt WSL 2) oder Docker mit Compose v2 unter Linux. Die App hilft dir bei der Installation.
- **Etwa 10 GB freien Speicherplatz.** Der erste Download ist etwa 2,5 GB groß; mit dem, was daraus entpackt wird, belegen die Images etwa 10 GB. Die Dateien deiner Bots brauchen mit der Zeit mehr.
- **8 GB Arbeitsspeicher oder mehr.** Rechne mit etwa 2 GB für jeden laufenden Computer.
- **Ein Casama-Konto** für deine kostenlose private Lizenz.
- **Ein Modell:** dein eigener Anbieterschlüssel oder ein Modell, das du selbst betreibst, etwa in Ollama.

## Einrichten

1. Öffne die App. Wähle auf dem Anmeldebildschirm **Auf diesem Mac ausführen** (unter Windows und Linux **Auf diesem Computer ausführen**).
2. **Docker.** Die App sucht nach Docker. Fehlt es, verweist sie dich auf den Installer. Die Einrichtung geht weiter, sobald Docker läuft.
3. **Server.** Die App lädt das neueste Self-Host-Release herunter, schreibt die Einstellungen und neue Geheimnisse, zieht die Images und startet den Server. Der erste Start dauert ein paar Minuten.
4. **Lizenz.** Melde dich mit deinem Casama-Konto an, um deine kostenlose private Lizenz zu bekommen. Hast du einen Business-Schlüssel, gib stattdessen diesen ein.
5. **Konto und Modell.** Erstelle das Konto, das du auf diesem Server nutzt, und füge dann einen Modellschlüssel oder die Adresse eines lokalen Modells hinzu.
6. **Telefon (optional).** Schalte [Casama Link](/self-hosting/remote-access) ein und scanne den Code mit deinem Telefon.

Der Server lauscht nur auf diesem Computer. Ist ein Port, den er braucht, belegt, wählt die App einen anderen.

Wenn Docker unter Linux läuft, dein Benutzer es aber nicht nutzen darf, führe `sudo usermod -aG docker $USER` aus, melde dich dann ab und wieder an.

## Stattdessen über das Terminal ausführen

Die CLI installiert dasselbe Release:

```sh
casama selfhost install --local
```

Unter [Auf einem Server installieren](/self-hosting/server) findest du jeden Schritt.

## Auf dem neuesten Stand bleiben

Die App sucht jeden Tag nach einem neuen Release. **Aktualisieren** erstellt ein Backup, installiert die neue Version und kehrt zur alten zurück, wenn die neue nicht richtig startet. Siehe [Updates und Rollback](/self-hosting/updates).

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Lizenzen](/self-hosting/licenses)
- [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)
- [Was nach Hause geht](/self-hosting/what-goes-home)
- [Fehlerbehebung](/self-hosting/troubleshooting)
