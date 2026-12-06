# Self-Hosting

::: info Ab dem nächsten Release verfügbar
Self-Hosting kommt mit dem nächsten Release zurück. Bis es erscheint, sind die Downloads, Befehle und App-Schaltflächen auf diesen Seiten noch nicht verfügbar.
:::

Casama läuft auf Casama Cloud oder auf deinem eigenen Computer oder Server. Selbst gehostet betreibt eine Maschine mit Docker den ganzen Stack: Supabase (Postgres, Auth, REST und Realtime), die Casama-API und den Worker, den Sandbox-Supervisor und den Egress-Proxy für die Computer der Bots, das TURN-Relay für die Live-Ansicht und Caddy für HTTPS. Du bringst deine eigenen Modellschlüssel mit oder ein Modell, das du selbst betreibst.

## Privat und Business

| | Privat | Business |
| --- | --- | --- |
| **Für** | Eine Person, private Nutzung. Nicht für die Arbeit oder ein Unternehmen | Arbeit und Unternehmen |
| **Preis** | Kostenlos | 29 $ pro aktivem Nutzer und Monat oder 24 $ pro Monat bei jährlicher Abrechnung. [Kontakt](mailto:partners@casama.ai) |
| **So bekommst du sie** | Mit deinem Casama-Konto anmelden | Ein Business-Schlüssel. Einen Testschlüssel für 30 Tage gibt es auf [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Personen** | Ein Mitglied | Aktive Nutzer bis zur Zahl der Plätze der Lizenz |
| **Bots** | So viele, wie deine Maschine schafft | So viele, wie deine Maschine schafft |
| **Modelle** | Deine eigenen Anbieterschlüssel und OpenAI-kompatiblen Endpunkte, auch lokale, kostenlos. Oder [Modelle von Casama Cloud](/self-hosting/casama-link-cloud) mit jedem Cloud-Abo | Deine eigenen Anbieterschlüssel und OpenAI-kompatiblen Endpunkte, kostenlos. Oder [Modelle von Casama Cloud](/self-hosting/casama-link-cloud) mit jedem Cloud-Abo |
| **Workspace-Freigabe, SSO, Audit-Export** | Nein | Business. SSO und Audit-Weiterleitung gibt es mit Jahreslizenzen |

Eine private Lizenz enthält eine [Casama Link](/self-hosting/remote-access)-Adresse für dein Telefon. Eine Lizenz erneuert sich online selbst. Läuft eine ab, kannst du deine Daten weiterhin lesen und exportieren. Siehe [Lizenzen](/self-hosting/licenses).

## Was offen ist und was nicht

Die Apps von Casama, `computerd`, SDKs, CLI und MCP-Server sind Open Source (AGPL-3.0 und Apache-2.0) – ebenso alles, was bestimmt, was ein Bot darf: die Sicherheitsregeln, der Computer des Bots und sein Netzwerkschutz. Casama Cloud läuft auf der Casama Engine, die nicht Open Source ist.

Um die Engine selbst zu betreiben, installierst du sie als signierte Container-Images unter einer Lizenz. Die Images brauchen keine Anmeldung bei einer Registry. Die offenen Teile, darunter die Computer-Images und der Egress-Proxy, werden aus dem öffentlichen Quellcode gebaut. Siehe [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Zwei Wege zur Installation

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[Auf deinem Computer](/self-hosting/desktop):** ein Klick in der Mac-App, die du von casama.ai herunterlädst, oder in der Desktop-App für Windows oder Linux.
- **[Auf einem Server](/self-hosting/server):** das Self-Host-Release von GitHub, installiert mit `install.sh` oder `casama selfhost install`.

Lies danach [Updates und Rollback](/self-hosting/updates), [Was nach Hause geht](/self-hosting/what-goes-home), [Konfiguration](/self-hosting/configuration) und [Betrieb](/self-hosting/operations).

## Was du bekommst

Die Installation startet diese Dienste mit Docker Compose (Projekt `casama-selfhost`, damit es nie mit einem anderen Casama-Stack auf derselben Maschine kollidiert):

| Dienst         | Funktion                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | Die eine öffentliche Adresse. Holt TLS-Zertifikate automatisch und leitet Anfragen an die API, Supabase oder die Web-App weiter. |
| `api`           | Die Casama-API (Port 8787 innerhalb des Stacks) plus die Seiten auf Port 8790.                                         |
| `worker`        | Führt die Bots aus: Chats, Routinen, Gedächtnis, Verbindungen und geplante Aufgaben.                                          |
| `db`            | Supabase Postgres 17. Enthält alle Daten, auch verschlüsselte Geheimnisse in Supabase Vault.                         |
| `auth`          | Supabase Auth (Konten, Anmeldung, zweistufige Anmeldung, SAML-SSO).                                               |
| `rest`          | PostgREST, von den Apps zum Lesen genutzt.                                                                       |
| `realtime`      | Supabase Realtime, das Chat- und Lauf-Updates an die Apps streamt.                                           |
| `kong`          | Das Supabase-Gateway vor Auth, REST und Realtime.                                                    |
| `migrate`       | Läuft bei jedem Start einmal. Wartet auf Auth und Realtime und spielt dann die Datenbankmigrationen von Casama ein.             |
| `supervisor`    | Erstellt die Computer der Bots, schickt sie schlafen und weckt sie auf. Der einzige Dienst mit Zugriff auf den Docker-Socket.                   |
| `egress`        | Der einzige Weg von Computern ins Internet. Sperrt private, Loopback- und Cloud-Metadaten-Adressen.        |
| `turn`          | Ein coturn-Relay für die Live-Ansicht von Desktop-Computern.                                                           |

Optionale Compose-Profile fügen mehr hinzu:

| Profil      | Dienste                                   | Einschalten mit                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter und Grafana      | Installer-Option `--monitoring`                |
| `search`     | SearXNG, kostenlose Websuche für Bots          | Installer-Option `--search`                            |
| `backup`     | Tägliche externe Backups                     | Installer-Option `--backups`                           |
| `link`       | `connector`: der Tunnel von Casama Link, eine öffentliche Adresse ohne Domain | `casama selfhost remote on`, siehe [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, für **PDF exportieren** bei Seiten     | Siehe [Seiten als PDF](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, S3-kompatibler Objektspeicher    | Siehe [Objektspeicher](/self-hosting/configuration#object-storage) |

So fließt eine Anfrage:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Die Computer der Bots sind Docker-Container namens `casama-c-<id>`. Sie laufen als Benutzer ohne Root-Rechte mit schreibgeschütztem Root-Dateisystem, ohne Linux-Capabilities, mit Limits für CPU, Arbeitsspeicher und Prozesse und in einem privaten Netzwerk, dessen einziger Weg nach draußen der Egress-Proxy ist. Unter [Computer-Anbieter](/self-hosting/computers) findest du Details und wie du Computer auf E2B, Daytona, Kubernetes und anderen betreibst.

## Siehe auch

- [Auf deinem Computer installieren](/self-hosting/desktop)
- [Auf einem Server installieren](/self-hosting/server)
- [Lizenzen](/self-hosting/licenses)
- [Updates und Rollback](/self-hosting/updates)
- [Was nach Hause geht](/self-hosting/what-goes-home)
- [Konfiguration](/self-hosting/configuration)
- [Betrieb](/self-hosting/operations)
- [Computer-Anbieter](/self-hosting/computers)
- [Deinen Server auf dem Telefon nutzen](/self-hosting/remote-access)
- [Modelle, Computer und Credits von Casama Cloud](/self-hosting/casama-link-cloud)
- [Zu Casama Cloud umziehen](/self-hosting/move-to-cloud)
- [Fehlerbehebung](/self-hosting/troubleshooting)
- [Schnellstart](/quick-start)
- [CLI](/develop/cli)
- [Selbst gehosteter KI-Agent mit Docker, Schritt für Schritt](https://casama.ai/learn/how-to-self-host-an-ai-agent) (auf casama.ai)
