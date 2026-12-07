# KI-Apps mit Casama verbinden (MCP)

Casama ist ein MCP-Server, sodass KI-Apps wie Claude, ChatGPT, Gemini CLI, Cursor und andere MCP-Clients deine Bots auflisten, ihnen Aufgaben geben und die Ergebnisse lesen können. Nutze das, wenn du in einer anderen KI-App arbeitest und ein Casama-Bot mit eigenem Computer, Gedächtnis und eigenen Tools einen Teil der Arbeit übernehmen soll.

Es gibt zwei Wege zu verbinden:

| | Gehostet, per URL | Lokal, über stdio |
| --- | --- | --- |
| Adresse | `https://<your Casama API>/mcp` (Streamable HTTP) | Der Befehl `casama-mcp` aus `@casama/mcp` |
| Am besten für | Apps, die nur eine URL annehmen: KI-Apps im Web und auf dem Handy, eigene Connectors | Programmier-Tools für den Desktop |
| Anmeldung | OAuth oder ein API-Schlüssel des Workspace | Deine `casama login`-Sitzung oder `CASAMA_TOKEN` |
| Umfang | Ein Workspace | Jeder Workspace, zu dem du gehörst |

Beide bieten dieselben Tools, und die Freigaben, Aktionsregeln und Budgets deiner Bots gelten in jedem Fall.

Du baust etwas auf Casama? Mit den [Docs-Tools](#docs-tools-for-building-on-casama) kann ein Coding-Agent diese Dokumentation und die API-Referenz durchsuchen, ohne Anmeldung.

Auf dieser Seite geht es um KI-Apps, die Casama nutzen. Wie deine Bots andere MCP-Server als Tools nutzen, steht unter [Verbindungen](/guide/connections).

<ReelEmbed id="i1" />

## Deine Adresse finden

1. Öffne **Einstellungen → Workspace-Einstellungen** und dann **Erweitert**.
2. Kopiere unter **KI-Apps verbinden** die Adresse.

Es ist die Adresse deiner API, gefolgt von `/mcp`, zum Beispiel `https://api.example.com/mcp`. Wer selbst hostet, kann die angezeigte Adresse mit `PUBLIC_API_URL` festlegen; sonst nutzt Casama die Adresse, über die die Anfrage hereinkam.

## Casama zu deiner KI-App hinzufügen

Auf Casama Cloud lautet die Adresse `https://api.casama.ai/mcp`. Auf deinem eigenen Server nutzt du [deine Adresse](#find-your-address). Jede App unten meldet sich per OAuth an: Du wählst den Workspace und tippst in Casama auf **Erlauben**, wie unter [Gehostet mit OAuth](#hosted-with-oauth-recommended).

| App | Wo du es hinzufügst |
| --- | --- |
| Claude (claude.ai und die Desktop-App) | **Settings → Connectors → Add custom connector**. Gib einen Namen (Casama) und die Adresse ein, dann **Connect**. |
| ChatGPT | Schalte unter **Settings → Apps → Advanced settings** den Entwicklermodus ein und erstelle dann eine App mit der Adresse und OAuth-Anmeldung. |
| Gemini (die Gemini-App) | Schalte in den Einstellungen der Gemini-App den **Developer Mode** ein und füge dann einen Remote-MCP-Server mit der Adresse hinzu. Siehe [Casama in Gemini nutzen](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini` oder `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Danach `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp`, danach `/mcp` zum Anmelden. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Füge die Adresse unter `mcpServers` in `~/.cursor/mcp.json` als `"url"` hinzu. |

Menünamen ändern sich, wenn diese Apps aktualisiert werden; such nach „Connectors“, „Apps“ oder „MCP-Server“. Apps, die sich nicht per OAuth anmelden können, können einen [API-Schlüssel](#hosted-with-an-api-key) nutzen.

Probier es mit einer Anfrage wie:

- „Liste meine Casama-Bots auf.“
- „Bitte meinen Recherche-Bot, drei CRMs für eine Bäckerei mit fünf Leuten zu vergleichen und mir eine Tabelle zu geben.“
- „Warten bei einem meiner Casama-Bots Schritte auf meine Freigabe?“

## Gehostet mit OAuth (empfohlen)

1. Füge in deiner KI-App einen eigenen Connector oder Remote-MCP-Server hinzu und gib ihm die Adresse:

   ```text
   https://api.example.com/mcp
   ```

2. Die App findet die Anmeldung von Casama selbst, registriert sich und öffnet Casama in deinem Browser.
3. Wähle auf dem Bildschirm, der sagt, dass die App Casama nutzen möchte, den **Workspace** und tippe auf **Erlauben** (oder **Ablehnen**).
4. Wenn du **Fertig. Du kannst zur KI-App zurückkehren.** siehst, geh zurück zur App.

Die App handelt in deinem Namen, nur in diesem einen Workspace. Ihr Zugriffstoken gilt eine Stunde. Die App erneuert es mit einem Refresh-Token, das 60 Tage gilt und bei jeder Nutzung ersetzt wird. Verbindungen werden im Audit-Log des Workspace festgehalten.

## Gehostet mit einem API-Schlüssel

Nutze einen Schlüssel für Apps, die kein OAuth unterstützen, oder für Skripte. Inhaber und Admins erstellen Schlüssel.

1. Öffne **Einstellungen → Workspace-Einstellungen → Erweitert → KI-Apps verbinden**.
2. Tippe auf **Neuer API-Schlüssel**, gib einen **Namen** ein und tippe auf **Erstellen**.
3. Kopiere den Schlüssel (er beginnt mit `ksk_`). Er wird nicht noch einmal angezeigt.

Der Schlüssel handelt im Namen der Person, die ihn erstellt hat, nur in diesem Workspace. Widerrufe ihn dort jederzeit. Ein Schlüssel oder eine OAuth-Verbindung funktioniert auch nicht mehr, wenn diese Person den Workspace verlässt.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Jeder Client, der Streamable HTTP mit eigenen Headern unterstützt, funktioniert genauso.

## Lokal über stdio

Der lokale Server läuft auf deinem Rechner und nutzt dieselbe Anmeldung wie die Casama-CLI. `@casama/mcp` ist auch in der offiziellen MCP Registry als `ai.casama/casama` gelistet, sodass Tools, die die Registry durchsuchen, ihn von dort hinzufügen können.

1. Mit der CLI anmelden:

   ```sh
   casama login
   ```

2. Füge den Server zu deinem Tool hinzu. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Jedes Tool, das eine JSON-Konfiguration annimmt:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Umgebungsvariable | Was sie macht |
| --- | --- |
| `CASAMA_API_URL` | Deine Casama-API. Standard: die Adresse aus `casama config`, sonst `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Ein Zugriffstoken, das statt der gespeicherten CLI-Sitzung genutzt wird |
| `CASAMA_CONFIG_DIR` | Wo die gespeicherte Sitzung und Konfiguration der CLI liegen |
| `CASAMA_DOCS_URL` | Wo die Docs-Tools die Dokumentation lesen. Standard: `https://docs.casama.ai` |

Mit der CLI-Sitzung erneuert der Server deine Anmeldung bei Bedarf. Siehe [CLI](/develop/cli).

## Tools

**Liest** bedeutet, dass das Tool nur liest. **Ändert** bedeutet, dass es etwas in Casama ändern kann, und **Handelt** bedeutet, dass es zu Aktionen außerhalb von Casama führen kann. Jedes Tool teilt der KI-App mit, welche Art es ist, sodass Apps dich fragen können, bevor sie eines aufrufen, das etwas ändert oder handelt.

| Tool | Art | Was es macht |
| --- | --- | --- |
| `list_workspaces` | Liest | Workspaces, zu denen du gehörst, mit deiner Rolle |
| `list_bots` | Liest | Bots in einem Workspace mit ihrem Status. Nimmt optional den Slug, Namen oder die ID eines Workspace an. |
| `ask_bot` | Handelt | Schickt eine Nachricht an einen Bot (per Name oder ID) und wartet, bis der Durchlauf fertig ist, fehlschlägt oder eine Freigabe braucht. Gibt die Antwort, die genutzten Tools, die Kosten sowie die IDs von Unterhaltung und Durchlauf zurück. Übergib `conversation_id`, um einen Verlauf fortzusetzen, und `wait_seconds` (5–120), um kürzer zu warten: Ein Bot, der dann noch arbeitet, antwortet mit „noch in Arbeit“ und der Durchlauf-ID, und du bekommst eine Benachrichtigung, wenn er fertig ist. Der Bot kann seinen Computer und verbundene Apps nutzen; riskante Schritte warten auf eine Freigabe. |
| `get_run` | Liest | Status und Kosten eines Durchlaufs sowie seine letzten Ereignisse: Tool-Aufrufe, Ausgaben und Fehler |
| `react_to_message` | Ändert | Reagiert mit einem Emoji auf eine Nachricht oder nimmt deine Reaktion zurück (`remove`). Ohne `message_id` reagiert es auf die letzte Antwort des Bots in der Unterhaltung. Ein 👍 oder 👎 sagt dem Bot, ob die Antwort geholfen hat. |
| `what_needs_me` | Liest | Was auf dich wartet: Freigaben, Übernahmen und Vorschläge, jeweils mit einem Link, der sie in Casama öffnet |
| `list_approvals` | Liest | Aktionen in einem Workspace, die auf eine Freigabe warten |
| `decide_approval` | Handelt | Gibt eine ausstehende Aktion frei oder lehnt sie ab. Der Bot macht sofort weiter oder überspringt den Schritt. Gemini entscheidet nie: Es bekommt stattdessen den Link zur Freigabe ([warum](#use-casama-in-gemini)). |
| `list_routines` | Liest | Die Routinen deiner Bots mit Zeitplan und nächstem Durchlauf. Nimmt optional einen Bot an. |
| `run_routine` | Handelt | Startet eine Routine sofort, per Name oder ID. Übergib `request_id`, damit ein erneuter Versuch innerhalb einer Minute sie nicht doppelt startet. Das Ergebnis kommt in Casama an, wie bei einem geplanten Durchlauf. |
| `list_sites` | Liest | Seiten, die unter einer eigenen Adresse im Web veröffentlicht sind, mit ihren Hosts und ihrem Status |
| `list_domains`, `get_domain` | Liest | Verbundene und gekaufte Domains: die Website, die jede zeigt, ihr Status, die hinzuzufügenden DNS-Einträge und was DNS gerade zeigt |
| `check_domain` | Ändert | Prüft DNS und Zertifikat einer Domain sofort (Admins) |
| `connect_domain` | Ändert | Verbindet eine Domain, die dem Workspace gehört, optional mit einer veröffentlichten Website; antwortet mit den hinzuzufügenden Einträgen (Admins) |
| `search_domains` | Liest | Namen mit Verfügbarkeit und Preisen. Nur eine Person kann einen kaufen, in der App. |
| `list_packs` | Liest | Im Workspace installierte Pakete |
| `preview_pack` | Liest | Was ein Paket von GitHub oder aus dem Plugin-Verzeichnis hinzufügen würde und der Commit, der installiert wird |
| `install_pack` | Ändert | Installiert ein Paket beim angezeigten Commit. Secrets werden in der App hinzugefügt, nie über MCP. |

Beide Server haben auch die [Docs-Tools](#docs-tools-for-building-on-casama), und der lokale hat zusätzlich `check_plugin` und `gallery_search`.

`ask_bot` wartet bis zu 10 Minuten, wenn du kein `wait_seconds` übergibst. Braucht der Bot eine Freigabe, steht im Ergebnis `waiting_approval`; gib sie in der Casama-App frei oder mit `decide_approval`, wenn dein Workspace das erlaubt.

## Docs-Tools zum Bauen auf Casama

Für alle, die auf Casama bauen, und ihre Coding-Agents gibt es einen reinen Docs-Server unter `https://api.casama.ai/mcp/docs`. Er braucht keine Anmeldung und sieht kein Konto. Ein selbst gehosteter Server hat auch einen, unter `/mcp/docs`, der die mit diesem Server ausgelieferte Dokumentation liest.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Tool | Was es macht |
| --- | --- |
| `search_docs` | Durchsucht diese Dokumentation nach Stichwort und gibt die passendsten Abschnitte mit ihrer Adresse zurück |
| `read_doc` | Eine Seite als Markdown, per Pfad (`/develop/plugins`) oder Adresse. Übergib `section` für einen einzelnen Abschnitt. |
| `list_doc_pages` | Jede Seite mit Titel und Adresse |
| `get_api_operation` | Schlägt in der [HTTP-API](/develop/api) per operationId (`sendMessage`), `METHOD /path` oder Stichwörtern nach und zeigt Parameter, Request-Body und Antworten als Typen |
| `check_plugin` | Nur lokaler Server: prüft einen [Plugin](/develop/plugins)-Ordner so, wie Casama es bei der Installation tut |
| `gallery_search` | Nur lokaler Server: durchsucht die [Galerie](https://gallery.casama.ai) nach fertigen Skills, Apps, Routinen, Bots, Plugins, Starter-Sets und Looks, damit ein Agent etwas Vorhandenes wiederverwendet, statt es neu zu bauen |

Der lokale Server hat diese Tools ebenfalls. Um nur sie zu starten, ohne Anmeldung:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Unter [Mit KI-Agents bauen](/develop/agents) findest du die anderen Wege, wie Agents Casama kennenlernen können.

## Freigaben aus KI-Apps erlauben

Standardmäßig können verbundene Apps die Aktionen deiner Bots weder freigeben noch ablehnen. So kann ein Bot seinen eigenen riskanten Schritt nicht von der App freigeben lassen, die ihn angefragt hat.

Um das zu ändern, öffnet eine Person mit Inhaber- oder Admin-Rolle **Einstellungen → Workspace-Einstellungen → Erweitert → KI-Apps verbinden** und schaltet **Freigaben aus KI-Apps erlauben** ein.

| Verbindung | Kann `decide_approval` nutzen |
| --- | --- |
| OAuth oder API-Schlüssel | Nur wenn **Freigaben aus KI-Apps erlauben** an ist |
| Lokales stdio mit deiner eigenen Anmeldung | Ja, wie die App |
| Gemini (Anmeldung über Googles Connected Apps) | Nie. Es bekommt einen Link zur Freigabe in Casama |

In jedem Fall hält ein Schritt mit hohem Risiko weiterhin an und wartet auf eine Entscheidung. Siehe [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy).

## Casama in Gemini nutzen

Gemini meldet sich wie die Apps oben per OAuth bei Casama an. Die Anmeldung von Google kommt über ihre eigenen Connected-Apps-Adressen zurück (`oauth-redirect.googleusercontent.com`), und Casama zeigt Gemini auf dem Bildschirm **Erlauben** als bekannte App. Aktuell kannst du Casama selbst über den **Developer Mode** der Gemini-App hinzufügen:

1. Schalte in den Einstellungen der Gemini-App den Developer Mode ein.
2. Füge einen Remote-MCP-Server mit der Adresse `https://api.casama.ai/mcp` (oder [deiner eigenen](#find-your-address)) hinzu.
3. Melde dich bei Casama an, wenn Gemini fragt, wähle den Workspace und tippe auf **Erlauben**.

Dann frag zum Beispiel:

- „@Casama frag Research, was auf der Launch-Liste noch offen ist“
- „@Casama was braucht mich?“
- „Führe mein Morgen-Briefing in Casama aus“

Freigaben bleiben in Casama. Gemini kann auflisten, was auf dich wartet, aber `decide_approval` entscheidet für Gemini nie, auch nicht, wenn [Freigaben aus KI-Apps erlauben](#allow-approvals-from-ai-apps) an ist: Es antwortet mit einem Link, der die Freigabe in Casama öffnet, wo du sie prüfst. Gemini trennst du wie jede andere App, unter [verbundene Apps](#see-and-disconnect-connected-apps).

## Was eine verbundene App sehen kann

Eine verbundene App handelt in deinem Namen, in einem Workspace und nur über die [Tools](#tools) oben. Sie unterliegt denselben Regeln wie die Casama-App und erreicht also nur das, was du dort erreichst. Kein Tool liest die Geheimnisse deiner Verbindungen, kauft etwas oder ändert die Abrechnung, und `decide_approval` wird abgelehnt, solange eine Person mit Inhaber- oder Admin-Rolle es nicht [erlaubt](#allow-approvals-from-ai-apps). Was die App mit dem Gelesenen macht, regelt die Datenschutzerklärung dieser App. Siehe [Datenschutz und Sicherheit](/guide/privacy) und [casama.ai/privacy](https://casama.ai/privacy).

## Verbundene Apps ansehen und trennen

Öffne **Einstellungen → Workspace-Einstellungen**, dann **Erweitert**, und such **Verbundene KI-Apps**. Dort steht jede App, die du per Anmeldung verbunden hast, mit dem Zeitpunkt der letzten Nutzung. Inhaber und Admins sehen die verbundenen Apps aller Personen im Workspace, mit der Angabe, wer welche verbunden hat.

Tippe neben einer App auf **Trennen**. Sie verliert sofort den Zugriff auf den Workspace: Ihre nächste Anfrage wird abgelehnt, und sie kann ihre Anmeldung nicht erneuern. Um sie wieder zu nutzen, verbinde sie erneut aus der App. Wenn du Casama in der App entfernst, endet ihr Zugriff ebenfalls.

Ein API-Schlüssel funktioniert nicht mehr, sobald er unter **KI-Apps verbinden** widerrufen wird, und wenn du den Workspace verlässt, werden alle Verbindungen getrennt, die du dazu hergestellt hast. Fragen: [support@casama.ai](mailto:support@casama.ai).

## Grenzen

- Der lokale Server braucht Node.js 20 oder neuer.
- OAuth-Verbindungen und API-Schlüssel gelten nicht als Anmeldung in zwei Schritten. In einem Workspace, der für Admins die Anmeldung in zwei Schritten verlangt, bekommen sie nur Mitgliederzugriff.
- Der Bereich **KI-Apps verbinden** wird nur Inhabern und Admins angezeigt.
- Die OAuth-Anmeldung akzeptiert nur Apps, deren Weiterleitungsadresse `https` oder `localhost` ist.

## Verzeichnisse

Casama steht in der [offiziellen MCP Registry](https://registry.modelcontextprotocol.io/) als `ai.casama/casama` und in Verzeichnissen, die daraus lesen:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Verwandte Themen

- [Verbindungen](/guide/connections)
- [Autonomie, Freigaben und Aktionsregeln](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Mit KI-Agents bauen](/develop/agents)
- [Mit externen Agents sprechen (A2A)](/develop/a2a)
