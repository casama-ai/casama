---
description: "Wie Casama aufgebaut ist: eine Karte des Repositorys, der Weg einer Chatnachricht von der App zum Computer eines Bots und zurück, und wo die Sicherheitsgrenzen liegen."
---

# Wie Casama aufgebaut ist

Diese Seite ist für alle, die den Code von Casama lesen oder ändern wollen. Sie kartiert das Repository, verfolgt eine Chatnachricht von der App zu einem Computer und zurück und zeigt, wo die Sicherheitsgrenzen liegen. Wie du einen Entwicklungsrechner einrichtest, steht unter [Zu Casama beitragen](/develop/contributing).

## Die Bausteine

Ein Casama-Server besteht aus wenigen Diensten rund um eine Postgres-Datenbank:

| Dienst                   | Was er tut                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | Die HTTP-API unter `/v1`, der Live-Stream der Durchläufe, eingehende Webhooks, A2A und der gehostete MCP-Server |
| **Worker**                | Führt Bots aus: Jeder Durchlauf ist ein dauerhafter Workflow, der einen Absturz oder Neustart übersteht                      |
| **Supabase**              | Postgres, Auth, Realtime und Vault. Jede Tabelle hat Row-Level Security                          |
| **Supervisor**            | Startet und stoppt Computer und spricht mit ihnen. Er ist der einzige Dienst mit dem Docker-Socket             |
| **Computer**             | Ein Container pro Computer, mit `computerd` darin                                             |
| **Egress-Proxy**          | Der Weg jedes Computers ins Internet. Er blockiert private Adressen                               |
| **TURN-Relay**            | Überträgt die Live-Ansicht eines Desktop-Computers                                                     |
| **Seiten-Server**          | Liefert die Seiten, die Bots erstellen, von einem eigenen Origin aus                                                   |

API und Worker sind eine gemeinsame TypeScript-Codebasis. `MODE=api` liefert HTTP aus, und `MODE=worker` führt Workflows aus. Casama Cloud führt die TypeScript-Quellen direkt mit Node.js aus. Die Self-Host-Images enthalten denselben Code gebündelt und minifiziert.

Die Compose-Datei des Self-Host-Releases fügt ein paar optionale Dienste hinzu: `connector` für den [Fernzugriff](/self-hosting/remote-access), `backup`, SearXNG für die Websuche, einen PDF-Renderer, Caddy für HTTPS sowie Prometheus und Grafana fürs Monitoring.

## Karte des Repositorys

| Ordner                  | Was drin ist                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | Die API (`src/api`, mit den Watch-Routen in `src/api/routes/watch.ts`) und der Worker (`src/worker`), Abrechnung, Casama Link (`src/link`) und der Seiten-Server (`src/pages`) |
| `apps/supervisor`       | Die HTTP-API des Supervisors und der Terminal-Proxy                                                                       |
| `packages/contracts`    | Alle Routen und Schemas (Zod), auch die der Watch (`src/watch.ts`, `src/routes/watch.ts`). Das OpenAPI-Dokument und der Dart-Client werden daraus erzeugt |
| `packages/agent`        | Die Agent-Laufzeit: die Durchlauf-Schleife, der Kontextaufbau, das Gedächtnis, Tools, das Modell-Gateway und Integrationen; die Klartexte und Snapshots der Watch (`src/watch.ts`) |
| `packages/db`           | Das aus den Migrationen gezogene Drizzle-Schema, der Datenbank-Client, `withUserSession` und Test-Helfer           |
| `packages/domain`       | Reine Logik ohne I/O: Rollen, Freigaben, Budgets, Limits und welche Risiken eine Watch erlauben darf (`src/watch.ts`)     |
| `packages/formats`      | Die Builder-Formate und ihre Prüfungen: Skills, Agent Plugins, Pakete, Plugin- und Live-Karten, die Dokumente der Galerie, Bot-Bilder (Apache-2.0) |
| `packages/safety`       | Die Sicherheitsregeln: Freigaben, Aktionsregeln, was ein Bot auf Websites niemals tun darf, Rollen, Ruhezeiten, Schwärzung von Geheimnissen |
| `packages/sandbox`      | Die Schnittstelle für Computer-Anbieter, der Docker-Anbieter, der `computerd`-Client und Objektspeicher                    |
| `packages/mcp`          | `@casama/mcp`, der MCP-Server, mit dem Coding-Tools deine Bots steuern                                               |
| `packages/plugin-check` | `casama-plugin-check`, die Plugin-Prüfung, die auch als GitHub Action läuft                                              |
| `packages/evals`        | Agent-Evaluierungen und ihre Aufgaben                                                                                  |
| `packages/observability`| Logging, OpenTelemetry und Fehlerberichte                                                                         |
| `client`                | Die Flutter-App für iOS, Android, macOS, Windows, Linux und das Web                                                |
| `client/ios/CasamaWatch` | Die App für die Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets` daneben enthält ihre Komplikationen, Smart-Stack-Widgets und Steuerelemente; `Shared` enthält, was beide nutzen (API-Client, Modelle, Schlüsselspeicher, Texte) |
| `client/wear`           | Die App für Wear OS: ein eigenes Gradle-Projekt, damit Smartphone-Builds sie nie mitbauen. Compose-Bildschirme, Kacheln, Komplikationen, Benachrichtigungen |
| `client/lib/features/watch` | Die Smartphone-Seite der Watches: die Brücke, die eine Watch anmeldet, und Einstellungen → Watch                           |
| `dart/casama_api`       | Der erzeugte Dart-REST-Client. Nicht von Hand bearbeiten                                                              |
| `dart/casama_sdk`       | Das [Dart SDK](/develop/sdk): Anmeldung, typisierte Durchlauf-Ereignisse, Live-Verfolgung von Durchläufen                                         |
| `dart/cli`              | Die [`casama`-CLI](/develop/cli)                                                                                   |
| `dart/computerd`        | Der Agent in jedem Computer und im Desktop-Begleitmodus auf deinem eigenen Computer                                 |
| `supabase`              | Migrationen (die maßgebliche Quelle für das Schema) und pgTAP-Tests in `supabase/tests`. Watch-Schlüssel stehen in `20270207100001_watch_keys.sql` |
| `infra`                 | Compose-Dateien, Computer-Images, der Egress-Proxy, TURN, der Connector für den Fernzugriff, Backups, Helm, Monitoring    |
| `ee`                    | Enterprise-Funktionen unter einer separaten Lizenz: Export des Audit-Logs und SAML-Single-Sign-on                            |
| `skills`                | Die Skills, die mit jedem Server ausgeliefert werden                                                                               |
| `gallery`               | Die Galerie-Website: Themes, Hintergrundbilder, Skills, Apps, Starter-Bots, Routine-Ideen und Plugins                       |
| `site`                  | Die Website casama.ai                                                                                              |
| `link-site`             | Die eigene Seite von casama.link: was eine Adresse von Casama Link ist und wie man eine meldet (D-317)                              |
| `docs-site`             | Diese Doku (VitePress)                                                                                             |
| `deploy`                | Ein-Klick-Deploy-Vorlagen für Hosting-Plattformen                                                                   |
| `examples`              | Ein Beispiel-Plugin und eine Beispiel-App für das SDK                                                                               |
| `scripts`               | Skripte für Entwicklung, Tests und Paketierung. Für die Watch-Apps: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Projektunterlagen: Architekturnotizen und das Entscheidungsprotokoll                                                          |

## Eine Chatnachricht, von Anfang bis Ende

1. **Die App sendet sie.** Die App ruft `POST /v1/conversations/{id}/messages` auf. Einfache Lese- und Bearbeitungsvorgänge gehen unter Row-Level Security direkt an Supabase; alles, was Arbeit auslöst, geht über die API.
2. **Die API hält sie fest.** Innerhalb der Datenbanksitzung der Person speichert die API die Nachricht, legt einen Durchlauf in der Warteschlange an und reiht einen `agentRun`-Workflow ein, mit der Durchlauf-ID als Workflow-ID. Sie antwortet sofort mit der Durchlauf-ID.
3. **Der Worker führt sie aus.** Ein Worker übernimmt den Workflow. Er prüft, ob der Durchlauf erlaubt ist (Budget, Kontingent, ein eingerichtetes Modell), ruft Erinnerungen ab und baut den Kontext auf.
4. **Das Modell antwortet.** Modellaufrufe laufen über das Modell-Gateway, das bei Rate-Limits, Serverfehlern und Timeouts auf das nächste Modell ausweicht. Jeder Modell- und Tool-Aufruf ist ein eigener dauerhafter Schritt; ein abgestürzter Worker macht also beim letzten abgeschlossenen Schritt weiter, statt von vorn anzufangen.
5. **Tools greifen auf einen Computer zu.** Braucht ein Tool einen Computer (`shell.exec`, Dateien, der Browser), bittet der Worker den Supervisor, den Computer des Bots zu starten oder aufzuwecken, und sendet den Befehl dann an `computerd` darin. Alles, was der Computer aus dem Internet holt, läuft über den Egress-Proxy. Ein Durchlauf kann einen zweiten Arbeitsort haben: den eigenen Computer der Person, für die er handelt, wenn sie diesen Bot hereinlässt (die Desktop-App führt dort `computerd` aus, und die API tunnelt dorthin). `packages/agent/src/places.ts` ermittelt die Orte eines Durchlaufs; jeder Computer-Tool-Aufruf nennt einen mit `where` oder nimmt den Standard des Durchlaufs, und der eigene Computer des Bots ist immer dieser Standard, außer die Person hat anders entschieden.
6. **Freigaben halten sie an.** Braucht ein Tool-Aufruf die Freigabe einer Person, sendet der Durchlauf `approval.requested` und wartet dauerhaft, so lange es eben dauert.
7. **Ereignisse fließen zurück.** Jeder Schritt hängt in einer Transaktion ein nummeriertes Durchlauf-Ereignis an. Ein Datenbank-Trigger sendet es über Supabase Realtime, worauf die App hört, und über Postgres `NOTIFY`, das die API an den Server-Sent-Events-Stream unter `/v1/runs/{id}/events` weiterleitet, den CLI und SDK nutzen. Clients, die Ereignisse verpassen, holen sie per Sequenznummer nach.
8. **Der Durchlauf endet.** Der Worker speichert die Antwort, extrahiert neue Erinnerungen, erfasst die Nutzung und sendet `run.completed`. Eine Abbruchanfrage wird beim Streamen innerhalb einer halben Sekunde bemerkt, sonst beim nächsten Schritt.

Routinen, Webhooks, Chat-Apps, A2A-Aufrufe und Geräte-Auslöser starten Durchläufe alle auf dieselbe Weise: Sie legen einen Durchlauf an und reihen denselben Workflow ein.

## Das Wichtigste zum Datenmodell

Das Schema liegt in `supabase/migrations`. Die Tabellen, die dir zuerst begegnen:

- **`organizations`** (Workspaces), **`memberships`** mit einer Rolle (owner, admin, member) und **`profiles`**. Fast jede andere Zeile trägt eine `org_id`.
- **`bots`**, mit ihren Anweisungen, ihrem Modell, ihrer Autonomiestufe und ihrem Standard-Computer.
- **`conversations`** und **`messages`**: Chats. Eine Unterhaltung kann mehr als einen Bot enthalten.
- **`runs`** und **`run_events`**: ein Durchlauf pro Stück Bot-Arbeit und sein lückenloses Ereignisprotokoll.
- **`computers`** und **`checkpoints`**: der Computer eines Bots und seine gespeicherten Zustände.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** und **`model_credentials`**.
- **`creations`**: die Bibliothek, eine Zeile pro Werk eines Bots (Seiten, Bilder, Dateien).
- **`usage_ledger`**: jeder Modellaufruf und jede Sekunde Computerzeit, mit ihren Kosten.
- **`watch_keys`**: eine Zeile pro angemeldeter Watch (nur der Fingerabdruck des Schlüssels), dazu **`watch_key_requests`** für Anmeldecodes und **`watch_prefs`** dafür, was die Watches einer Person tun dürfen.

Modellschlüssel und benannte Geheimnisse liegen in Supabase Vault. Tabellen enthalten nur einen Verweis darauf.

## Sicherheitsgrenzen

- **Postgres erzwingt die Trennung der Workspaces.** Die API führt jede Anfrage in `withUserSession` aus, das die Transaktion mit den JWT-Claims des Aufrufers auf die Rolle `authenticated` umschaltet. Row-Level-Security-Richtlinien, gebaut auf Helfern wie `is_member`, `has_role` und `can_access_bot`, entscheiden, was diese Person sehen kann. Ein Fehler in einer Route kann keine Zeilen eines anderen Workspace lesen.
- **Der Worker ist kein Superuser.** Er verbindet sich mit einer eigenen Datenbankrolle, mit expliziten Richtlinien pro Tabelle und ohne Möglichkeit, Row-Level Security zu umgehen. Neue Tabellen geben ihm mit `public.allow_worker` Zugriff.
- **Geheimnisse erreichen nie das Modell.** Schlüssel werden über die API in Vault geschrieben und nie zurückgegeben. Tools schreiben `{{secret:NAME}}`, und der Worker setzt den Wert nur ein, wenn der Zielhost auf der Allowlist dieses Geheimnisses steht. Jedes Ereignis, jede Nachricht und jedes Tool-Ergebnis läuft durch eine Schwärzung, die die Geheimnisse des Durchlaufs kennt.
- **Nicht vertrauenswürdige Inhalte werden markiert.** Webseiten, Dateien und Tool-Ausgaben werden im Kontext des Modells als nicht vertrauenswürdig gekennzeichnet, und ausgehendes HTTP von Tools lehnt nach der DNS-Auflösung private, Loopback- und Cloud-Metadaten-Adressen ab.
- **Computer sind abgeriegelt.** Jeder Computer läuft als Benutzer 1000 mit schreibgeschütztem Root-Dateisystem, ohne jede Linux-Capability, mit `no-new-privileges` und einem Prozesslimit, in einem eigenen internen Netzwerk. Sein einziger Weg nach draußen ist der Egress-Proxy, mit Zugangsdaten pro Computer. Nur der Supervisor hat den Docker-Socket.
- **Die Registrierungssperre von Casama Cloud sitzt an einer Stelle.** Der Hook „before user created“ von Supabase Auth enthält eine Regel, die ein neues Konto nur für eine Adresse in `waitlist_entries` zulässt (zugelassen per Schub, Einladungscode oder von Hand) oder mit einer offenen Workspace-Einladung und einem freien Platz. Kampagnencodes stehen in `invite_campaigns`, der Ein/Aus-Schalter ist die Einstellung `signup_gate`, und eine Worker-Schleife verschickt die „You're in“-E-Mails und ordnet Registrierungen ihren Einträgen zu. Es gibt sie nur dort, wo Abrechnung aktiv ist; ein selbst gehosteter Server begegnet ihr also nie.
- **Riskante Aktionen brauchen eine Person.** Die Freigaberegeln in `packages/safety` kombinieren die Autonomiestufe des Bots, das Risiko jedes Tools und bestehende „Immer erlauben“-Rechte.
- **Der eigene Computer einer Person wird geliehen, nie zugewiesen.** Der Computer eines Bots ist immer einer der Cloud-Computer des Workspace (ein Datenbank-Trigger hält `bots.default_computer_id` von persönlichen fern). Der Computer einer Person ist nur in Durchläufen ein Arbeitsort, die für diese Person handeln, nur für Bots auf ihrer Erlaubnisliste und nie in Hintergrund-Durchläufen (Chat-Apps, Beobachtungen, Webhooks); eine Routine erreicht ihn nur, wenn die Person, die sie erstellt hat, das so eingestellt hat. Der Tunnel prüft die Erlaubnisliste bei jedem Aufruf erneut.
- **Bot-Seiten bekommen einen eigenen Origin.** Seiten, die Bots veröffentlichen, werden von einer separaten Adresse mit strenger Content Security Policy ausgeliefert, damit eine Seite nicht an die Sitzung der App kommt.
- **Inhalte können pro Workspace verschlüsselt gespeichert werden**, mit lokal oder über AWS KMS verpackten Schlüsseln.

## Erzeugter Code

`packages/contracts` ist die einzige Quelle für die API. `pnpm gen` schreibt `packages/contracts/openapi.json` (ausgeliefert als [API-Referenz](/api/)) und erzeugt `dart/casama_api` und die generierten Dateien des SDK neu. `pnpm --filter @casama/db pull` erzeugt das Drizzle-Schema neu aus der Datenbank. Die CI schlägt fehl, wenn eine erzeugte Datei veraltet ist.

## Warum die Dinge so sind, wie sie sind

`docs/DECISIONS.md` im Repository hält jede Designentscheidung mit ihrer Begründung fest, nummeriert ab `D-001`. `docs/ARCHITECTURE.md` ist die ausführliche Karte des Ist-Stands, mit den Dateien hinter jeder Funktion. Durchsuche beide, bevor du etwas änderst, das bewusst so aussieht.
