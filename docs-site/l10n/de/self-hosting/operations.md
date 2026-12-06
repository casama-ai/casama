# Deinen Server betreiben

Diese Seite behandelt die tägliche Arbeit an einem laufenden Casama-Server: Updates, Backups, Monitoring, Logs, Weiterleitung des Audit-Logs und Skalierung. Die Befehle nutzen die [Casama-CLI](/develop/cli), die `docker compose` für deine Installation kapselt.

## Alltägliche Befehle

Führe sie in deinem Installationsordner aus, oder gib `--dir ~/casama` mit (oder setze `CASAMA_SELFHOST_DIR`).

| Aufgabe          | Befehl                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Status        | `casama selfhost status`                                                      |
| Logs          | `casama selfhost logs -f` (API und Worker) oder Dienste benennen: `logs migrate supervisor` |
| Starten         | `casama selfhost up`                                                          |
| Stoppen          | `casama selfhost down` (Daten bleiben erhalten)                                         |
| Aktualisieren        | `casama selfhost update`                                                      |
| Lizenz       | `casama selfhost license` (siehe [Lizenzen](/self-hosting/licenses))            |
| Sichern       | `casama selfhost backup --out /backups`                                       |
| Wiederherstellen       | `casama selfhost restore /backups/<timestamp>`                                |
| Zugriff vom Telefon  | `casama selfhost remote status` (siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)) |

Die meisten entsprechen einfachem Compose, wenn dir das lieber ist. Führe es in deinem Installationsordner aus:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` stoppt den Stack, lässt aber laufende Bot-Computer in Ruhe, weil der Supervisor sie außerhalb von Compose erstellt. Nach dem nächsten `up` archiviert und stoppt der Worker alle, die 5 Minuten im Leerlauf waren.

::: danger Lösch die Volumes nicht
`docker compose down -v` löscht die Datenbank, die Computer-Archive und die Zertifikate. Die CLI gibt nie `-v` mit.
:::

## Nutzung bei Anbietern

Inhaber der Instanz können **Admin → Costs** öffnen und sehen, was der Server in einem beliebigen Zeitraum ausgegeben hat – nach Dienst, nach jedem eigenen Schlüssel des Servers (angezeigt mit dem Namen der Einstellung, nie mit dem Wert), nach App oder MCP-Server, nach Funktion, Modell und Workspace – und das als CSV exportieren. Die Zahlen sind als gemessen, gezählt, fest oder geschätzt gekennzeichnet; Tage sind in UTC. Wo ein Anbieter seine eigene Nutzung meldet (OpenRouter tut das, pro Schlüssel), zeigt der Tab diese Zahl neben der des Servers.

Inhaber der Instanz können **Admin → Vendors** öffnen und dort Kontingente, Prepaid-Guthaben und Verlängerungsdaten der Anbieter sehen. Trage gekaufte Credits und Verlängerungsdaten passend zu deinen eigenen Konten ein. Die gezählte Nutzung beginnt, wenn das Monitoring installiert ist; Aufrufe von davor kann sie nicht nachholen.

Ein Wert **Unknown** heißt, dass die Prüfung fehlgeschlagen ist. Er heißt nicht, dass der Anbieter noch Guthaben hat. Ein Anbieter ohne seine Monitoring-Zugangsdaten muss eingerichtet werden, bevor er ein Guthaben melden kann. Credits kaufen und Anbieter-Tarife ändern bleiben Aktionen auf der Abrechnungsseite des Anbieters.

Die Nutzungsabfragen verwenden, wo möglich, eigene Monitoring-Zugangsdaten:

| Anbieter | Einstellungen |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | Vorhandenes `DEEPSEEK_SEARCH_API_KEY` |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Vorhandene Zugangsdaten des Registrars |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Bewahre Zugangsdaten in deinem Geheimnisspeicher auf. Service-Tokens von MapTiler gewähren vollen Zugriff auf das Konto; bedenke diesen Umfang, bevor du eines angibst. Das Monitoring für Google Maps muss nach der abgerechneten Tile-Methode filtern; würden Sitzungs- oder Viewport-Anfragen gezählt, wäre die Tile-Nutzung zu hoch angegeben. Die Abfrage nutzt standardmäßig die geprüfte Tile-Methode `maps_api.tas.TileService.GetTileMedia`.

Setze `VENDOR_ALERT_EMAILS` auf kommagetrennte Empfänger für Warnungen. Ohne die Einstellung gehen Warnungen an `INSTANCE_ADMIN_EMAILS` oder, wenn diese Liste leer ist, an das erste Konto der Instanz. Der E-Mail-Versand nutzt den eingerichteten Absender für Transaktions-E-Mails und dessen Ausweichlösung. Die Zählungen umfassen Aufrufe über diesen Server; Sendungen über ZeptoMail, die Supabase Auth direkt macht, sind ausgenommen.

## Aktualisieren

```sh
casama selfhost update
```

Es erstellt ein Backup, zieht die Images des neuen Releases, spielt Datenbankmigrationen ein, startet die neue Version und prüft ihren Zustand. Schlägt die Prüfung fehl, kehrt es zu den Images zurück, die du vorher betrieben hast. Siehe [Updates und Rollback](/self-hosting/updates).

**Was die Personen während eines Updates merken.** Sehr wenig. Während die API neu startet, hält Caddy neue Anfragen fest (bis zu 30 Sekunden) und gibt sie weiter, sobald sie antwortet, sodass die App kurz wartet, statt einen Fehler zu zeigen; nur ein Upload über 4 MiB, der in diesen Sekunden gesendet wird, schlägt fehl. Die stoppende API lässt laufende Anfragen fertig beantworten (`API_DRAIN_SECONDS`) und sagt Live-Ansichten, Terminals, Desktop-Apps und Sprachanrufen, dass sie neu startet, sodass diese sich von selbst wieder verbinden. Der Worker beendet den aktuellen Schritt jedes Bots (`WORKER_DRAIN_SECONDS`), und der neue Worker führt jeden Lauf von dort aus weiter. Ein Lauf, der auf jemanden wartete, als sich der Code darunter änderte, wird von einem neuen Lauf im selben Chat übernommen. Telefonanrufe über Twilio enden, wenn die API neu startet.

Hinweise:

- Migrationen laufen automatisch im einmaligen Dienst `migrate` bei jedem Start, jede einmal, der Reihe nach. Sie werden in `public.casama_migrations` erfasst.
- Laufende Computer behalten das Image, mit dem sie gestartet sind. Beim Schlafen wird der Home-Ordner eines Computers archiviert und sein Container entfernt, und beim Aufwecken entsteht ein frischer Container aus dem aktuellen Image. So übernimmt jeder Computer das neue Image, mit seinen Dateien, Anmeldungen und Einstellungen, wenn er das nächste Mal schläft und aufwacht oder neu startet. Auf diese Weise bleiben auch die Tools darin (agent-browser, Playwright und die anderen) aktuell: Sie sind in den Images festgelegt und kommen mit einem neuen Release, nie durch Updates in laufenden Computern. Ein Computer, der nie 5 Minuten im Leerlauf ist, behält das alte Image bis zu einem Neustart. Computer im Warm-Pool mit einem alten Image werden innerhalb einer Minute ersetzt.
- Läufe überstehen Neustarts. Läufe, die auf eine Freigabe, einen Schlüssel oder eine Übernahme warten, machen nach dem Update weiter, und die Wartezeit zählt nicht zum 30-Minuten-Limit eines Laufs. Ein Lauf, dessen aufgezeichnete Schritte nicht mehr zum neuen Code passen, endet mit „Casama was updated while this was waiting“. Eine Aktion, die gerade lief, als der Worker stoppte, wird nicht blind wiederholt: Abfragen und Tools mit geringem Risiko laufen erneut, bei allem anderen erfährt der Bot, dass Casama während der Ausführung neu gestartet ist, und prüft zuerst. Ein Lauf, der zwei Minuten nach dem Ende seines Workflows noch als arbeitend markiert ist, wird als fehlgeschlagen markiert.
- Mit eingeschaltetem Fernzugriff lässt das Update den `connector` laufen: Es liest `CASAMA_REMOTE_ACCESS` aus `.env`.

### Images

Jedes Release legt seine Images per Digest in `images.env` fest. Sie sind öffentlich, mit cosign signiert, für `linux/amd64` und `linux/arm64` gebaut und brauchen keine Anmeldung bei einer Registry:

| Image | Was es ist |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | Die API und der Worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | Der Sandbox-Supervisor (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Datenbankmigrationen (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | Der einzige Weg der Computer ins Internet |
| `ghcr.io/casama-ai/turn` | Das Relay für die Live-Ansicht |
| `ghcr.io/casama-ai/connector` | Der Connector von Casama Link (Fernzugriff) |
| `ghcr.io/casama-ai/backup` | Der Container für geplante Backups |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Bot-Computer |

Jedes trägt das Tag mit der Version des Releases (etwa `2026.11.26-c20edba`) und `latest`.

## Deinen Server sichern

```sh
casama selfhost backup --out /backups
```

Jeder Lauf schreibt einen Ordner mit Zeitstempel, zum Beispiel `/backups/2026-11-11T09-30-00`, mit:

| Datei              | Inhalt                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Die ganze Datenbank (eigenes Format von `pg_dump`)                    |
| `objects.tar.gz`  | Computer-Archive und Checkpoints aus dem Volume `objects`     |
| `library.tar.gz`  | Die aufbewahrten Dateien der Bibliothek sowie Bilder, Videos und Töne in Chats, aus dem Volume `library` (entfällt, wenn es leer ist) |
| `env`             | Eine Kopie von `.env` mit jedem Schlüssel                               |
| `vault-key`       | Der Root-Schlüssel des Vaults der Datenbank. Ohne ihn lassen sich die gespeicherten Geheimnisse im Dump (Modellschlüssel, App-Anmeldungen) auf einer anderen Maschine nicht lesen |

`--out` ist standardmäßig `casama-backups` im aktuellen Verzeichnis. Mit S3-Objektspeicher decken die Archive nur die lokalen Volumes ab, sichere den Bucket also mit den Werkzeugen deines Anbieters.

`library.tar.gz` ist dieselbe Datei, die das geplante [externe Backup](#off-site-backups) schreibt, daher nimmt `casama selfhost restore` beide. Backups, die vor der Aufnahme dieser Datei gemacht wurden, lassen sich wie bisher wiederherstellen, ohne die Dateien der Bibliothek.

### Backups verschlüsseln und eine feste Anzahl behalten

Backups enthalten jeden Schlüssel deines Servers, verschlüssele sie also, bevor sie die Maschine verlassen. Casama nutzt [age](https://age-encryption.org).

1. Installiere age (`apt install age` oder `brew install age`).
2. Erstelle auf einer anderen Maschine ein Schlüsselpaar:

   ```sh
   age-keygen -o backup.key
   ```

   Es gibt den öffentlichen Schlüssel aus (`age1...`). Halte `backup.key` vom Server fern.

3. Sichere mit Verschlüsselung und Aufbewahrungsregel:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Option                 | Funktion                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Wohin die Backup-Ordner kommen (Standard `casama-backups`).                                               |
| `--encrypt`            | Verschlüsselt jede Datei mit age (`postgres.dump.age` und so weiter) und entfernt den Klartext.             |
| `--recipient <key>`    | Ein öffentlicher age-Schlüssel (`age1...`) oder öffentlicher SSH-Schlüssel, für den verschlüsselt wird. Für mehrere wiederholen.                    |
| `--keep <n>`           | Nur die neuesten n Backups in `--out` behalten.                                                         |
| `--keep-days <n>`      | Backups löschen, die älter als n Tage sind. Zusammen mit `--keep` wird ein Backup nur gelöscht, wenn es außerhalb von beidem liegt.    |

`CASAMA_BACKUP_RECIPIENTS` (kommagetrennt) kann `--recipient` ersetzen. Die Aufbewahrungsregel entfernt nur die Ordner mit Zeitstempel, die die CLI selbst geschrieben hat.

### Backups planen

Lass das Backup täglich per cron laufen und kopiere den Ordner von der Maschine weg. Zum Beispiel in der crontab eines Benutzers, der Docker ausführen darf:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Synchronisiere `/backups` dann mit deinem üblichen Werkzeug auf einen anderen Speicher.

### Externe Backups

Die Installer-Option `--backups` startet einen Container `backup`, der das jeden Tag erledigt, ohne cron. Er erstellt einen Dump der Datenbank und der Dateien der Bibliothek, optional der Computer-Archive, verschlüsselt jede Datei mit age und lädt den Ordner in einen beliebigen S3-kompatiblen Bucket hoch (Cloudflare R2, AWS S3, Backblaze B2, MinIO). Die `.env` und der Vault-Schlüssel (`vault-key`) sind nur enthalten, wenn `BACKUP_AGE_RECIPIENTS` gesetzt ist – setze es also: Ohne den Vault-Schlüssel gehen bei einer Wiederherstellung auf einer anderen Maschine alle gespeicherten Geheimnisse verloren. Schlägt die Verschlüsselung fehl, wird der Ordner gelöscht und nichts hochgeladen.

| Einstellung | Funktion |
| --- | --- |
| `BACKUP_S3_BUCKET` | Name des Buckets. Leer: Backups bleiben nur im lokalen Volume `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` für R2. Leer für AWS. |
| `BACKUP_S3_REGION` | `auto` für R2. Die Region des Buckets bei AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | Der Schlüssel des Buckets. |
| `BACKUP_S3_PREFIX` | Ordner im Bucket (Standard `casama`). |
| `BACKUP_TIME` | `HH:MM` in UTC (Standard `03:30`). |
| `BACKUP_KEEP_DAYS` | Backups löschen, die älter als so viele Tage sind (Standard `30`). |
| `BACKUP_AGE_RECIPIENTS` | Kommagetrennte öffentliche age-Schlüssel (`age1…`) oder öffentliche SSH-Schlüssel. |
| `BACKUP_OBJECTS` | `true`, um Computer-Archive einzuschließen (in einem Bucket inkrementell, siehe unten). |
| `BACKUP_PING_URL` | Wird nach jedem Erfolg aufgerufen. Nach einem Fehler wird `/fail` angehängt. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Computer-Archive sind in einem Bucket inkrementell.** Ein Archiv ändert sich nach dem Schreiben nie mehr, daher wird jedes einmal hochgeladen, für sich verschlüsselt, nach `<prefix>/objects/`. Der Ordner jeder Nacht enthält stattdessen `objects-manifest.txt`, die Namen der Archive, die in dieser Nacht existierten. Ein auf dem Server gelöschtes Archiv wandert nach `<prefix>/objects-deleted/<date>/` und verschwindet nach `BACKUP_KEEP_DAYS`, sodass sich jede aufbewahrte Nacht weiterhin zusammensetzen lässt. Ohne Bucket behält jedes lokale Backup ein vollständiges `objects.tar.gz`.

Zum Zurücklesen lädt `fetch` das Backup einer Nacht in einen Ordner herunter, den [Wiederherstellen](#restore) annimmt. Mit deinem age-Schlüssel entschlüsselt es jede Datei und packt die Computer-Archive in `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Um einen Dump von Hand zu prüfen: `age -d -i backup.key -o postgres.dump postgres.dump.age`, dann `pg_restore --list postgres.dump`.

### Wiederherstellen

`restore` ersetzt die aktuellen Daten durch das Backup.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Es stoppt API und Worker, legt den Vault-Schlüssel des Backups an seinen Platz und startet die Datenbank neu, um ihn zu laden, stellt die Datenbank mit `pg_restore --clean` als Admin-Benutzer der Datenbank wieder her (damit Anmeldekonten und gespeicherte Geheimnisse mit ihren Eigentümern zurückkommen), entpackt die Computer-Archive in das Volume `objects` und die Dateien der Bibliothek (`library.tar.gz`, aus beiden Arten von Backups) in das Volume `library` und startet den Stack wieder.

Haben sich die [Verschlüsselungsschlüssel](/self-hosting/configuration#encryption-keys) des Servers seit dem Backup geändert, setze den `CONTENT_ENCRYPTION_KEY` des Backups wieder ein (oder behalte ihn in `CONTENT_ENCRYPTION_KEY_PREVIOUS`), sonst bleiben versiegelte Inhalte unlesbar.

Ein Backup, das vor der Einführung von `vault-key` gemacht wurde, hat keinen Schlüssel. Auf der Maschine, von der es stammt, lässt es sich problemlos wiederherstellen; auf einer neuen Maschine müssen gespeicherte Geheimnisse (Modellschlüssel, App-Anmeldungen) neu eingegeben werden.

`restore` rührt `.env` nicht an. So stellst du auf einer neuen Maschine wieder her:

1. Installiere dasselbe Release auf der neuen Maschine (siehe [Auf einem Server installieren](/self-hosting/server)).
2. Kopiere die Datei `env` des Backups nach `.env` (entschlüssele sie vorher mit `age -d -i backup.key -o .env env.age`, wenn sie verschlüsselt ist).
3. Führe `./install.sh` im Installationsordner aus. Es behält diese `.env`, sodass der neue Stack dieselben Schlüssel nutzt. Deine Lizenz zieht mit auf die neue Maschine um: siehe [Umzug auf einen neuen Computer](/self-hosting/licenses#moving-to-a-new-computer).
4. Führe `casama selfhost restore <backup-folder>` aus.

::: warning Teste deine Wiederherstellungen
Das Backup enthält die Datenbank, die Computer-Archive und `.env`. Die anderen Docker-Volumes sind nicht dabei (zum Beispiel `db-config` mit der eigenen Konfiguration der Datenbank oder die Zertifikate von Caddy). Stelle ab und zu auf einer Ersatzmaschine wieder her und prüfe, ob du dich anmelden kannst, ob Bots mit ihren gespeicherten Modellschlüsseln antworten und ob ein Computer mit seinen Dateien aufwacht.
:::

## Monitoring

Das Profil `monitoring` fügt Prometheus, node-exporter und ein Grafana-Dashboard hinzu.

1. Schalte es ein:

   ```sh
   ./install.sh --monitoring
   ```

   Oder füge das Profil einem laufenden Stack hinzu:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana lauscht auf dem Server auf `127.0.0.1:3001`. Öffne von deinem Computer aus einen SSH-Tunnel:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Öffne `http://localhost:3001` und melde dich als `admin` mit `GRAFANA_ADMIN_PASSWORD` aus `.env` an. Das Dashboard **Casama overview** ist bereits eingerichtet.

Prometheus hält 30 Tage Daten vor und ist auf dem Host nicht veröffentlicht. Es fragt `/metrics` der API innerhalb des Stacks mit `METRICS_TOKEN` ab und node-exporter für Host-Metriken.

### Metriken

Die API liefert Prometheus-Metriken unter `/metrics` mit einem Bearer-Token (`METRICS_TOKEN`) aus. Caddy leitet `/metrics` nicht weiter, daher ist es nur innerhalb des Stacks erreichbar. Die Werte werden bei jeder Abfrage aus Postgres berechnet.

| Metrik                                  | Was sie misst                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | In den letzten 15 Minuten erstellte Läufe, nach Status          |
| `casama_run_failure_ratio_15m`          | Fehlgeschlagene Läufe unter den beendeten Läufen, letzte 15 Minuten       |
| `casama_time_to_first_token_seconds`    | Zeit vom Start eines Laufs bis zum ersten Modell-Token, p50 und p95, letzte Stunde  |
| `casama_computer_start_seconds`         | Start- oder Aufweckzeit von Computern, p50 und p95, letzte Stunde     |
| `casama_computers`                      | Computer nach Zustand                                      |
| `casama_cost_per_run_usd`               | Durchschnittliche Kosten abgeschlossener Läufe, letzte Stunde               |
| `casama_queue_depth`                    | Wartende und laufende Workflows, nach Warteschlange                  |
| `casama_http_requests_total`            | API-Antworten nach Status                                 |
| `casama_http_request_seconds_sum`, `_count` | Gesamte Antwortzeit der API und Zahl der gemessenen Antworten         |

### Warnungen

Die Warnregeln des Profils:

| Warnung                          | Löst aus, wenn                                                         | Schweregrad |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Mehr als 5 % der Läufe sind in 15 Minuten fehlgeschlagen (mindestens 20 beendet), 5 Minuten lang | page     |
| `CasamaSandboxMemoryHigh`      | Ein Host liegt 10 Minuten lang über 85 % Arbeitsspeicher                          | page     |
| `CasamaTimeToFirstTokenSlow`   | Die p95-Zeit bis zum ersten Token liegt 15 Minuten lang über 3 Sekunden          | warn     |
| `CasamaQueueBacklog`           | Mehr als 200 Läufe warten, 10 Minuten lang                     | warn     |
| `CasamaApiDown`                | Prometheus kann die API 2 Minuten lang nicht abfragen                      | page     |
| `CasamaDiskFilling`            | Eine Festplatte ist 15 Minuten lang über 85 % voll                             | page     |

Das Profil enthält Alertmanager. Setze `ALERT_EMAIL` in `.env`, dann werden Warnungen dorthin gemailt, über denselben SMTP-Server wie die Anmelde-E-Mails (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, gesendet von `SMTP_ADMIN_EMAIL`). Ohne `ALERT_EMAIL` erscheinen Warnungen nur in Prometheus.

### Limits, die den Server am Laufen halten

- **Arbeitsspeicher der Bot-Computer:** Der Installer setzt `COMPUTER_HOST_MEMORY_GB` auf den Arbeitsspeicher der Maschine minus 4 GB (mindestens 2 GB), sofern es noch nicht gesetzt ist. Darüber hinaus wartet ein Computer mit `capacity_full` auf seinen Start, statt die Datenbank auszuhungern. Ändere die Zahl in `.env`; ein Computer ohne gespeicherte Größe zählt als `COMPUTER_MEMORY_MB` (standardmäßig 2.048). Siehe [Serverkapazität](#server-capacity).
- **Logs:** Jeder Casama-Container behält höchstens 5 Logdateien zu je 20 MB, jeder Bot-Computer 3 zu je 10 MB.
- **Zustand des Workers:** Der Worker-Container ist unhealthy, wenn sein Minutentakt 3 Minuten lang nicht gelaufen ist; `casama selfhost status` zeigt das.
- **Festplatte pro Computer:** Auf normalem Docker-Speicher nicht begrenzt. Ein hartes Limit braucht XFS-Projektquotas auf dem Sandbox-Host; `CasamaDiskFilling` warnt, bevor die Festplatte voll ist.

### Serverkapazität

Der Worker misst den Host alle 5 Minuten: freier Arbeitsspeicher, Last, Festplattennutzung und der Arbeitsspeicher, den die laufenden Bot-Computer belegen. Die Messwerte werden 90 Tage aufbewahrt.

Unter **Einstellungen → Admin console** zeigt die Karte **Server capacity** den Arbeitsspeicher der Computer im Vergleich zu `COMPUTER_HOST_MEMORY_GB`, freien Arbeitsspeicher, Festplatte und Last, die Tagesspitze über 30 Tage, abgelehnte Computerstarts und in wie vielen Wochen er beim aktuellen Trend voll ist. Ohne Budget steht dort „Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.“

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Die Inhaber der Instanz (`INSTANCE_ADMIN_EMAILS`, sonst das erste Konto) bekommen Warnungen im Posteingang der App, per Push und per E-Mail (Resend oder SMTP), jede Art höchstens einmal am Tag:

| Warnung          | Wann                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Frühwarnung  | Die Tagesspitze der Computer lag an 3 der letzten 7 Tage über 60 % des Budgets |
| Voll           | Ein Computerstart wurde abgelehnt, weil das Budget voll war                 |
| Wenig Arbeitsspeicher     | Freier Arbeitsspeicher des Hosts 10 Minuten lang unter 1,5 GB                             |
| Festplatte           | Die Festplatte ist über 80 % voll                                                |

Diese Warnungen brauchen kein Monitoring-Profil. Push dafür braucht das eigene `FCM_SERVICE_ACCOUNT` des Servers; auf einem mit Casama Link verknüpften Server ohne eines erreichen sie nur den Posteingang und die E-Mail.

### Die Admin-Konsole

Inhaber der Instanz sehen unter **Einstellungen → Admin console** eine Zustandsübersicht: die Datenbank, den Worker, den Sandbox-Supervisor, das Relay für die Live-Ansicht, persönliche Computer, E-Mail, Fehlerberichte, die Lizenz und die Telemetrie, jeweils damit, ob es eingerichtet und gesund ist, dazu die Karte [Serverkapazität](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

Die Karte **Usage margin** ist für einen Server, der für seine eigenen Schlüssel Credits berechnet (`BILLING_ENABLED`). Über 7, 30 oder 90 Tage zeigt sie, was berechnet wurde, was die Anbieter dem Server berechnet haben (einschließlich der Gebühr von 5,5 % bei OpenRouter), und die Marge. Sie schlüsselt das nach Art und für die 20 größten Workspaces auf. Computerzeit zählt zum Preis des Anbieters aus `COMPUTER_RATES` (auf deinem eigenen Docker-Host setzt du ihn auf das, was dich die Maschine kostet; Admin → Pricing ändert nur, was Workspaces berechnet wird). Websuche über die eigenen Anbieter des Servers und Nutzung, die für fehlgeschlagene Läufe zurückgegeben wurde, zählen als Kosten, obwohl dafür nichts berechnet wird. Alles, was ohne erfasste Kosten berechnet wurde (ältere Zeilen), wird gesondert aufgeführt und aus der Marge herausgehalten. Dieselben Zahlen liefert `GET /v1/admin/margin?days=30`.

Mit eingeschaltetem **Einstellungen > Nutzung bei Antworten zeigen** zeigt die Aufschlüsselung einer Antwort für einen Inhaber der Instanz auch die Kosten des Servers und die Marge dieser Antwort, auch in jeder Zeile. Niemand sonst bekommt diese Zahlen: Die API lässt sie weg, und Mitglieder können die Kostenspalte der Nutzungstabelle nicht lesen.

### Entscheidungsmodelle

Ein Entscheidungsmodell schreibt nicht; es beantwortet kurze Ja-oder-Nein-Prüfungen in deutlich unter einer Sekunde, und Casama kann eines zusätzlich zu den eigenen Regeln fragen (D-454). Jede Verwendung ist **aus**, bis du sie setzt, und solange sie aus oder im Schattenbetrieb ist, ändert sich für niemanden etwas. Es braucht den geteilten OpenRouter-Schlüssel des Servers (`CLOUD_MODEL_UPSTREAM_KEY`); ohne ihn bleibt es aus.

| Verwendung | Was sie tut, wenn sie an ist |
|---|---|
| `scan_gate` | Beendet einen Meldungs-Scan ohne das Modell, wenn die neuen Mails, Kalender- und Board-Einträge klar nichts Erwähnenswertes enthalten (höchstens 3-mal hintereinander pro Bot) |
| `reply_check` | Schickt die Antwort eines kurzen Laufs an die bestehende Prüfung „behauptet sie mehr, als getan wurde“, wenn es danach aussieht; überspringt den Gedächtnisdurchgang, wenn es klar nichts zu merken gibt; zählt ein klares „das ist falsch“ als Korrektur für das Lernen von Skills |
| `push_score` | Hält einen normalen Vorschlag, den die Person gerade wahrscheinlich nicht will, bis zum nächsten Briefing zurück. Dringende werden nie zurückgehalten |
| `tool_gate` | Macht aus einer ausgehenden Aktion, die nicht zu dem passt, worum die Person gebeten hat, eine Freigabeanfrage. Es fügt immer nur eine Anfrage hinzu und lässt den Vollzugriff unberührt |
| `long_run` | Sagt einem Lauf, der sich ständig wiederholt, dass er vorzeitig liefern soll, was er hat |
| `effort` | Lässt eine einfache Chat-Nachricht mit geringem Aufwand nachdenken |
| `watcher_gate` | Startet keinen Lauf für eine Änderung bei einer Beobachtung, die ihre Bedingung klar nicht erfüllt |

Jede Verwendung ist `off`, `shadow` (die Schattenmodelle werden gefragt und ihre Antworten neben dem protokolliert, was wirklich passiert ist, und nichts handelt danach) oder `on` (die sicheren Antworten des gewählten Modells werden umgesetzt). Setze sie mit `GET` und `PUT /v1/admin/decisions` (nur für Inhaber); `GET /v1/admin/decisions/results?days=14` zeigt pro Modell und pro Schwelle von 0,05 bis 0,95, bei wie vielen es gehandelt hätte und wie viele davon falsch waren. Das Protokoll speichert Antworten 90 Tage lang als Zahlen, nie den Inhalt.

Füge jedes Modell, das du nutzt, zuerst zu einer etwaigen Zulassungsliste deines OpenRouter-Schlüssels hinzu. Schattenaufrufe werden ohne Kosten für Workspaces erfasst; Aufrufe einer eingeschalteten Verwendung werden wie andere Hintergrundaufrufe berechnet, wenn `BILLING_ENABLED` gesetzt ist.

### Erfahrungsberichte

Unter **Einstellungen → Admin console → Testimonials** verwaltet der Inhaber der Instanz kurze Zitate echter Personen über den Dienst des Servers, jeweils mit dem Wortlaut dessen, dem die Person zugestimmt hat. Ein Zitat erscheint erst, wenn es **Live** ist, und nur dort, wo du es auswählst: auf dem Anmeldebildschirm und dem Abo-Bildschirm der App (mindestens zwei Live-Zitate, sonst erscheint nichts) und auf jeder Website, die du aus dem öffentlichen `GET /v1/testimonials` baust (ohne Anmeldung, eine Stunde zwischengespeichert; es liefert das Zitat, den angezeigten Namen und die Rolle, Sterne, die Herkunft und ein Label, nie E-Mail-Adressen, Konten oder den Einwilligungsnachweis).

- Ein Zitat kann nicht live gehen ohne den Einwilligungstext oder solange sein Text mit `[PLACEHOLDER` beginnt.
- **Withdrawn** nimmt es herunter und behält den Einwilligungsnachweis (die Kopie der App aktualisiert sich innerhalb eines Tages); Delete entfernt es endgültig. Ein zurückgezogenes Zitat kommt nur mit neuer Einwilligung zurück und nie, solange sein Konto gelöscht wird. Das Löschen eines Kontos zieht die damit verbundenen Zitate sofort zurück.
- Wer für ein Zitat etwas bekommen hat (Gratismonate, einen an die Bewertung geknüpften Rabatt), erhält ein Label wie „Hat einen Rabatt erhalten“.
- Die App kann Personen nach einem guten Moment auch fragen: „Gefällt dir Casama? Sag es uns in einem Satz.“ Das ist aus, bis du das Remote-Flag `testimonial_ask` unter [Remote-App-Einstellungen](#remote-app-settings) einschaltest. Was Personen senden, landet als Entwurf (einer pro Person alle 90 Tage) und erscheint nie von selbst.

### Remote-App-Einstellungen

Unter Einstellungen → Admin console → **App settings** kann der Inhaber der Instanz jede installierte App ohne Release ändern. Die Einstellungen sind JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: Apps, die auf einer Plattform älter sind, zeigen statt der App **Zeit für ein Casama-Update**, mit einer Schaltfläche **Aktualisieren** zu `update_urls` für diese Plattform. Plattformen: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` überdeckt jede App mit dieser Meldung, bis es wieder `null` ist.
- `announcements`: bis zu 10 Banner. Jedes hat eine `id`, einen `title`, optional `body`, `url`, `level` (`info` oder `warning`), ein Zeitfenster, `platforms` und `min_version` / `max_version`. Ein geschlossenes Banner bleibt auf diesem Gerät geschlossen.
- `flags`: Ein-/Aus-Schalter, die die App nach Namen liest.
- `links` (D-372): ersetzt einen Link, den die App öffnet, nach Namen. Werte müssen `https://` sein; ein Name, den du weglässt, behält den eigenen Link der App. Namen: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64` und der Intro-Film (D-459): `intro_video` (der Film in 16:9), `intro_video_vertical` (die 9:16-Fassung für aufrecht gehaltene Telefone; ohne sie spielen Telefone `intro_video` ab) und `intro_video_youtube` / `intro_video_youtube_vertical` (**Auf YouTube ansehen** im Player). Ein Film-Link, der auf `.mp4`, `.m4v`, `.mov`, `.webm` oder `.m3u8` endet, läuft im eigenen Player der App; jeder andere Link, etwa eine YouTube-Seite, öffnet sich im Browser. Das Flag `intro_video` auf `false` blendet die Film-Zeile in neuen Chats aus.
- `prompts` (D-372): die fertigen Prompts der Chrome-Erweiterung, nach Namen: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (das Rechtsklickmenü) und `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (Schreiben in einem Textfeld). Bis zu 40, je 1 bis 1.000 Zeichen.
- `quick_reactions` (D-372): die 1 bis 8 Emojis, die beim Reagieren auf eine Nachricht zuerst angeboten werden.
- `crash_reporter` (D-417): welchen einen Absturzmelder die Apps betreiben, `sentry`, `crashlytics`, `posthog` oder `none`, als `default` und pro Plattform, zum Beispiel `{ "default": "sentry", "android": "crashlytics" }`. Apps übernehmen es beim nächsten Start. Siehe [Welcher Absturzmelder läuft](/self-hosting/configuration#which-crash-reporter-runs).

Der Server fügt dem Gesendeten `names` hinzu (Anzeigenamen für Apps in Tool-Aufrufen und DNS-Anbieter); das setzt du nicht selbst. Ältere Apps ignorieren jedes Feld, das sie nicht kennen.

**Email words** (D-372) neben App settings ändert den Wortlaut der Willkommens-E-Mails (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) und des Galerie-Digests (`gallery_digest`): pro Art optional `subject`, `preheader` (`{count}` ist die Zahl neuer Einträge in einem Digest), `title`, `intro` (1 bis 8 Absätze, nach der Anrede „Hi …,“) und `button`. Das Formular öffnet sich mit dem eingebauten Wortlaut; ein Feld, das du entfernst, kehrt zu ihm zurück. Links, die Anrede, die Eintragsliste eines Digests sowie Abrechnungs- und Domain-E-Mails bleiben so, wie Casama sie schreibt.

Apps lesen die Einstellungen ohne Anmeldung (`GET /v1/app-config`), jede halbe Stunde und immer dann, wenn sie wieder in den Vordergrund kommen, und behalten die letzte Kopie für den Offline-Fall.

### Health-Endpunkte

| Endpunkt    | Was er prüft                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | Der API-Prozess antwortet. Immer `200`, solange er läuft.               |
| `/readyz`   | Die API erreicht die Datenbank. Sonst `503` mit `"degraded"`. |

Der Supervisor hat sein eigenes `/healthz` auf Port 8788, innerhalb des Stacks.

## Logs

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` zeigt die letzten 200 Zeilen jedes Dienstes; `-f` folgt fortlaufend. API, Worker, Supervisor und Egress-Proxy schreiben JSON-Zeilen, je ein Event pro Zeile. Der Egress-Proxy protokolliert jede ausgehende Verbindung, die ein Computer aufbaut.

So siehst du die Bot-Computer, die außerhalb von Compose laufen:

```sh
docker ps --filter name=casama-c-
```

Den Detailgrad von API und Worker setzt du mit `LOG_LEVEL` (siehe [Telemetrie und Observability](/self-hosting/configuration#telemetry-and-observability)). Für Traces auf Lauf-Ebene nutze Langfuse oder einen OpenTelemetry-Collector (siehe [Telemetrie und Observability](/self-hosting/configuration#telemetry-and-observability)).

## Weiterleitung des Audit-Logs

Die Weiterleitung des Audit-Logs streamt das Audit-Log jedes Workspace an deine eigenen Systeme. Sie ist eine Business-Funktion: Sie braucht einen Lizenzschlüssel, der `audit_forwarding` enthält. Ohne einen antworten die Endpunkte mit `402`.

Inhaber und Admins eines Workspace verwalten Weiterleitungen über die API unter `/v1/orgs/{id}/audit-forwarders` (`GET` zum Auflisten, `POST` zum Hinzufügen, `DELETE /{forwarder_id}` zum Entfernen). Jede Weiterleitung sendet an ein Ziel:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Erforderlich: das Signaturgeheimnis                                     |
| `otlp`    | `url` (Casama sendet an `<url>/v1/logs`)                          | Optional: JSON mit zusätzlichen Headern, zum Beispiel einem Auth-Token       |
| `s3`      | `bucket`; optional `endpoint`, `region` (Standard `us-east-1`), `prefix` (Standard `casama-audit`) | Erforderlich: `{"access_key_id":"...","secret_access_key":"..."}` |

Zum Beispiel ein signierter Webhook:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` ist das Zugriffstoken eines angemeldeten Admins (siehe [API](/develop/api)). Füge `"from":"start"` hinzu, um den ganzen Verlauf zu senden, statt ab jetzt zu beginnen.

So funktioniert die Zustellung:

- Der Worker macht jede Minute einen Durchgang und sendet neue Zeilen der Reihe nach, in Stapeln von bis zu 500.
- **Webhook:** JSON `{forwarder_id, events}` mit einem Header `X-Casama-Signature: t=<unix>,v1=<hex>`, dem HMAC-SHA256 von `<t>.<body>` mit deinem Geheimnis.
- **OTLP:** Jede Zeile wird zu einem Log-Eintrag unter `service.name=casama`, Scope `casama.audit`.
- **S3:** ein JSON-Lines-Objekt pro Stapel unter `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, im Path-Style, damit AWS S3, R2 und MinIO funktionieren.
- Die Zustellung erfolgt mindestens einmal. Ein fehlgeschlagener Stapel bleibt liegen (`last_error` der Weiterleitung nennt den Grund) und wird beim nächsten Durchgang erneut gesendet.

Geheimnisse werden in Supabase Vault gespeichert.

## Skalierung

**Parallelität des Workers.** `RUN_CONCURRENCY` (Standard `20`) gibt an, wie viele Läufe ein Worker gleichzeitig verarbeitet. Erhöhe den Wert auf einer größeren Maschine und führe dann `casama selfhost up` aus. Der Worker öffnet bis zu `RUN_CONCURRENCY + 5` Datenbankverbindungen. Beobachte `casama_queue_depth` und die Warnung `CasamaQueueBacklog`, um zu sehen, wann du mehr brauchst.

**Computergröße.** `COMPUTER_MEMORY_MB` (Standard `2048`) legt den Arbeitsspeicher jedes neuen Computers fest. Jeder Computer bekommt außerdem 1 CPU, 512 Prozesse, ein 1 GB großes `/tmp` und 512 MB gemeinsamen Speicher. Plane den Arbeitsspeicher des Hosts mit etwa 2 GB pro laufendem Computer, plus den Stack selbst.

**Warm-Pool.** `WARM_POOL_SIZE` hält so viele Headless-Computer gestartet und unzugewiesen bereit, sodass ein neuer Computer in Sekunden startet, statt zu booten. Ein neuer Computer mit der Standardgröße übernimmt einen, und der Pool füllt sich nach jeder Übernahme und jede Minute wieder auf. Desktop-Computer und Computer mit eigener Größe starten immer kalt. Jedes Pool-Mitglied belegt Arbeitsspeicher, während es wartet. Das funktioniert nur mit dem Docker-Anbieter.

**Untätige Computer.** Der Worker schickt Computer nach 5 Minuten ohne Aktivität schlafen, sodass nur genutzte Computer Arbeitsspeicher und CPU belegen. Offene Terminals, laufende Befehle und Live-Zuschauende halten einen Computer wach. Beim Docker-Anbieter behält ein schlafender Computer seinen Home-Ordner 24 Stunden lang auf der Festplatte (`COMPUTER_WARM_HOURS`), sodass er in wenigen Sekunden aufwacht; danach, oder früher, wenn weniger als 25 % der Festplatte frei sind, wird sein Home-Ordner im Objektspeicher archiviert und entfernt. Unter 10 % freiem Platz wird beim Schlafen sofort archiviert. `COMPUTER_WARM_SLEEP=off` archiviert bei jedem Schlafen, wie früher.

### Computer auf einem separaten Host betreiben

Halte auf einem öffentlichen Server nicht vertrauenswürdigen Code und den Docker-Socket von der Maschine mit deinen Daten fern. Supervisor, Egress-Proxy und TURN-Relay müssen gemeinsam auf dem Computer-Host laufen: Der Supervisor hängt Proxy und Relay per Containername an das Netzwerk jedes Computers.

1. Entpacke auf dem Computer-Host dasselbe Release und kopiere `.env` und `images.env` vom App-Host.
2. Veröffentliche in der Compose-Datei auf dem Computer-Host den Port des Supervisors nur auf der privaten Schnittstelle, zum Beispiel unter `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Zieh und starte nur diese Dienste:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. Setze auf beiden Hosts `TURN_PUBLIC_HOST` auf einen Namen, der auf den Computer-Host zeigt, und öffne dort 3478 (UDP und TCP).
5. Auf dem App-Host setzt die Compose-Datei `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` im gemeinsamen Block `x-casama`. Ändere das auf die private Adresse des Computer-Hosts (`http://10.0.0.2:8788`) und stoppe und entferne dann die lokalen Dienste `supervisor`, `egress` und `turn`.
6. Verbinde die beiden Hosts über ein privates Netzwerk oder WireGuard. Der Supervisor prüft bei jedem Aufruf `SUPERVISOR_TOKEN`, sollte aber nie aus dem Internet erreichbar sein.

Mit Computern auf einem anderen Host liegen ihre Archive im Volume `objects` dieses Hosts. Sichere es dort oder stelle auf [S3-Objektspeicher](/self-hosting/configuration#object-storage) um, damit beide Hosts denselben Speicher sehen. Füge den node-exporter des Computer-Hosts zu deinen Prometheus-Einstellungen hinzu, um seine Arbeitsspeicher-Warnungen zu bekommen.

## Kubernetes

Ein Helm-Chart ist für ein späteres Release geplant. Derzeit läuft ein selbst gehosteter Server mit Docker Compose.

## Inaktive Konten

**Admin → Overview → Inactive accounts** setzt jeden Schritt der Regel für ungenutzte Konten auf **Off**, **Report** oder **On**. Standardmäßig ist alles **Off**. **Report** zählt nur, was passieren würde. **On** handelt 14 Tage, nachdem du **Email everyone about the rule** gedrückt hast. Der Job läuft täglich um 04:05 UTC. Eine tägliche Bereinigung der Computer-Archive entfernt außerdem halb geschriebene Uploads und nicht referenzierte Archive; sie läuft nicht, wenn sie mehr als die Hälfte des Speichers löschen würde. Die Regel steht unter [Inaktive Konten](/guide/privacy#inactive-accounts).

## Siehe auch

- [Self-Hosting](/self-hosting/)
- [Konfiguration](/self-hosting/configuration)
- [Computer-Anbieter](/self-hosting/computers)
- [Fehlerbehebung](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
