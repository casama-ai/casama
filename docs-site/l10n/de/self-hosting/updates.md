# Updates und Rollback

Ein neues Self-Hosting-Release erscheint mit den Server-Updates von Casama Cloud, damit ein selbst gehosteter Server das ausführen kann, was Cloud ausführt. Ein Release legt jedes Image über seinen Digest fest.

## In der Desktop-App

Die App sucht jeden Tag nach einem neuen Release. Gibt es eines, wähle **Aktualisieren**. Die App:

1. Sichert den Server.
2. Zieht die neuen Images.
3. Spielt Datenbankmigrationen ein und startet die neue Version.
4. Wartet, bis der Server meldet, dass er in Ordnung ist.

Schlägt die Zustandsprüfung fehl, kehrt die App zu den Images zurück, die du vorher genutzt hast.

## Auf einem Server

```sh
casama selfhost update
```

Er macht dasselbe: Backup, Pull, Migration, Start, Zustandsprüfung und zurück zu den vorherigen Images, wenn die Prüfung fehlschlägt. Deine Einstellungen in `.env` und deine Daten bleiben erhalten.

Hast du von Hand installiert und nutzt die CLI nicht, mach zuerst ein Backup, entpacke dann das neuere Release über deinen Installationsordner und führe `./install.sh` erneut aus. Es behält `.env`. Auf diesem Weg geht es nicht von selbst zur alten Version zurück.

Läufe überstehen den Neustart. Läufe, die auf eine Freigabe, einen Schlüssel oder eine Übernahme warten, machen weiter, und die Wartezeit zählt nicht zum Zeitlimit eines Laufs.

## Nach einem Update

- Prüfe den Server mit `casama selfhost status` und in der Admin-Konsole.
- Computer übernehmen neue Computer-Images, samt ihren Dateien und Anmeldungen, beim nächsten Schlafen und Aufwachen oder Neustart.

## Wenn ein Update zurückgerollt wurde

Dein Server läuft wieder mit der vorherigen Version. Ein Rollback stellt die vorherigen Images wieder her, nicht die Datenbank: Änderungen, die das Update an der Datenbank schon gemacht hat, bleiben. Startet die vorherige Version damit nicht, stell das vor dem Update angelegte Backup wieder her (siehe unten). Lies die Logs, behebe, was dort gemeldet wird, und versuch es erneut:

```sh
casama selfhost logs migrate api worker
```

Das vor dem Update angelegte Backup bleibt auf der Festplatte. Um auch die Daten zurückzuholen, siehe [Wiederherstellen](/self-hosting/operations#restore).

## Versionen

Eine Version sieht so aus: `2026.11.26-c20edba`, das Datum und der Commit, aus dem sie gebaut wurde. `images.env` in deinem Installationsordner hält die Version fest, die du nutzt, als `CASAMA_ENGINE_VERSION`. Das neueste Release steht unter `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Siehe auch

- [Betrieb](/self-hosting/operations)
- [Lizenzen](/self-hosting/licenses)
- [Fehlerbehebung](/self-hosting/troubleshooting)
