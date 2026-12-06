# Mit KI-Agenten entwickeln

Wenn du mit einem Coding-Agenten wie Claude Code, Codex oder Cursor auf Casama aufbaust, gib ihm diese Hilfsmittel. Dann antwortet er aus der echten Doku und API, statt zu raten. Alles ist kostenlos und braucht kein Casama-Konto.

| Was | Gibt deinem Agenten | Einrichtung |
| --- | --- | --- |
| [Agent-Kit](#the-agent-kit) | Skills für Plugins, die API, A2A, Bot-Vorlagen, die Galerie und das Casama-Repo, dazu der Doku-Server | Ein Befehl in Claude Code |
| [Doku-Server (MCP)](#the-docs-server) | Die Doku durchsuchen, jede Seite lesen, jede API-Operation nachschlagen | Eine URL |
| [Doku als Markdown](#docs-as-markdown) | `llms.txt`, eine Markdown-Kopie jeder Seite, das OpenAPI-Dokument | Nichts |
| [Die Galerie](#check-the-gallery-first) | Fertige Skills, Apps, Routinen, Bots, Plugins und Looks, die du wiederverwenden kannst, bevor du selbst baust | `gallery_search` oder reines JSON |
| [Startprojekte](#starter-projects) | Ein Plugin, Skill, Bot oder eine Routine als Ausgangspunkt, mit einer `AGENTS.md` | `casama init` |
| [Plugin-Prüfung](#check-a-plugin) | Dieselben Prüfungen, die Casama bei der Installation ausführt | `npx @casama/plugin-check` |
| [TypeScript-Client](/develop/typescript) | Typisierte Aufrufe für jede API-Route | `npm i @casama/client` |

## Das Agent-Kit

Das Agent-Kit ist eine Sammlung von Skills, einer pro Aufgabe, dazu der Doku-Server. Ein Skill enthält die genauen Formate, Limits und Schritte für seine Aufgabe, und der Agent lädt ihn nur, wenn die Aufgabe ihn braucht.

| Skill | Wofür |
| --- | --- |
| `casama-overview` | Was Casama ist, seine Konzepte, wo die Doku liegt und welcher Skill als Nächstes geladen werden sollte |
| `casama-plugin` | Ein [Plugin](/develop/plugins) schreiben, prüfen und veröffentlichen |
| `casama-api` | Die [HTTP-API](/develop/api) aufrufen: anmelden, mit einem Bot chatten, Durchläufe verfolgen, Freigaben, [Webhooks](/develop/webhooks), SDKs und die CLI |
| `casama-a2a` | Einen Bot über [A2A](/develop/a2a) veröffentlichen oder einen externen Agenten aufrufen |
| `casama-bot-template` | [Bot-Vorlagen](/develop/bot-templates) sowie [Routinen und Skills als Dateien](/develop/workspace-files) |
| `casama-gallery` | Apps, Skills, Starter-Bots, Routine-Ideen, Plugins und Themes zur [Galerie](https://gallery.casama.ai) hinzufügen |
| `casama-sites` | Seiten als [Websites](/guide/sites-and-domains) unter eigener Adresse veröffentlichen, Domains verbinden, DNS-Einträge und Zustände lesen |
| `casama-contribute` | Casama selbst ändern. Siehe auch [Zu Casama beitragen](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor und andere Tools:** Kopiere die Ordner in [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) dorthin, wo dein Tool Skills liest (bei Codex `~/.codex/skills`), und füge den Doku-Server unten hinzu.

**Ein Casama-Bot:** Das Kit ist auch ein Casama-Plugin. Füge in den Einstellungen eines Bots unter **Plugins** `https://github.com/casama-ai/casama/tree/main/agent-kit` ein.

## Der Doku-Server

`https://api.casama.ai/mcp/docs` ist ein MCP-Server (Streamable HTTP) mit den Doku-Tools. Er braucht keine Anmeldung und sieht kein Konto.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) und andere Tools, die JSON nehmen:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Tool | Was es tut |
| --- | --- |
| `search_docs` | Durchsucht die Doku nach Stichwörtern und gibt die passendsten Abschnitte zurück |
| `read_doc` | Eine Seite als Markdown oder einen Abschnitt daraus |
| `list_doc_pages` | Jede Seite mit Titel und Adresse |
| `get_api_operation` | Findet API-Operationen per operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) oder Stichwörtern und zeigt ihre Parameter, den Request-Body und die Antworten als Typen |

Der lokale Server, `npx -y @casama/mcp`, hat dieselben Tools plus `check_plugin` und `gallery_search` sowie die Tools, die nach der Anmeldung mit deinen Bots arbeiten. Mit `--docs-only` läuft er ohne Anmeldung. Siehe [KI-Apps verbinden](/guide/mcp#docs-tools-for-building-on-casama).

Auch ein selbst gehosteter Server antwortet unter `/mcp/docs`, mit der Doku, die mit ihm ausgeliefert wurde.

## Doku als Markdown

| Adresse | Was dort liegt |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Ein Verzeichnis aller Seiten, mit einer einzeiligen Zusammenfassung und einem Link zu ihrem Markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Jede Seite als Markdown: Hänge `.md` an ihre Adresse an, zum Beispiel [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Alle Seiten in einer Datei, etwa 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | Die HTTP-API als OpenAPI 3.1. Dein eigener Server liefert seine Version unter `/openapi.json`. |

Die Schaltflächen oben auf jeder Seite tun dasselbe von Hand: **Seite kopieren** kopiert ihr Markdown, **In Claude öffnen** und **In ChatGPT öffnen** starten einen Chat, der sie liest.

## Zuerst in der Galerie nachsehen

Bevor dein Agent einen neuen Skill, Bot, eine Routine, ein Plugin oder einen Look schreibt, sollte er in der [Galerie](https://gallery.casama.ai) nachsehen: Vielleicht hat das schon jemand gebaut, und ein Galerie-Eintrag ist geprüft und sofort einsatzbereit.

- **MCP:** Das Tool `gallery_search` von `npx -y @casama/mcp` nimmt normale Wörter und optional die Arten, nach denen gesucht werden soll (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Es gibt die besten Treffer zurück, jeweils mit dem, worauf sie zugreifen können, was sie brauchen und ihrer Seite.
- **Terminal:** `casama gallery search "summarize unread email"`, oder starte mit `casama init --from-gallery bot/<id>` (oder `plugin/<id>`) von einem Bot oder Plugin aus. Siehe die [CLI](/develop/cli#the-gallery-gallery).
- **Reines JSON**, ohne Anmeldung:

| Datei | Was drin ist |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Themes, Farbschemata, Hintergrundbilder und Skills |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Apps, mit denen sich Bots verbinden können |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Starter-Bots |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Routine-Ideen |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Geprüfte Plugins, jeweils auf einen Commit festgelegt |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Starter-Sets aus Einträgen, die zusammenpassen |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Autoren und ihre Einträge |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | Der SHA-256 jeder Datei oben, signiert mit Ed25519 in `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Wie viele Personen jeden Eintrag nutzen, was gerade beliebt ist und wie oft seine Durchläufe fertig werden, mit dem Schlüssel `<type>/<id>`. Kleine Zahlen werden weggelassen. |

Jeder Eintrag hat eine Seite unter `https://gallery.casama.ai/i/<type>/<id>/` mit einer Schaltfläche **In Casama öffnen**. Die Formate der Einträge stehen unter [Format des Galerie-Katalogs](/develop/gallery-format).

Bots in Casama machen es genauso: Wenn jemand nach etwas fragt, wofür ein Bot keinen Skill und keine App hat, durchsucht der Bot die Galerie und bietet einen Treffer als Karte mit einer Schaltfläche **Hinzufügen** an.

## Startprojekte

Die [CLI](/develop/cli) schreibt einen Ausgangspunkt, der die Prüfungen von Casama bereits besteht:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Jeder enthält eine `AGENTS.md`, die deinem Coding-Agenten die Regeln des Formats erklärt, wie er die Arbeit prüft und wo die Doku liegt. `init` braucht keine Anmeldung und überschreibt nie eine Datei, außer du übergibst `--force`.

Die Beispiele im Repository haben auch eine: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) und [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Ein Plugin prüfen

```sh
npx @casama/plugin-check . --strict
```

Die Prüfung führt den Code aus, den Casama ausführt, wenn jemand ein Plugin installiert, und endet mit Exit-Code 1, wenn Casama es ablehnen würde (mit `--strict` auch, wenn es etwas überspringen würde). Agenten können sie nach jeder Änderung ausführen und beheben, was sie meldet. In der CI nutzt du die GitHub Action, wie unter [Plugins](/develop/plugins#check-your-plugin) beschrieben.

## Tipps für die Arbeit mit einem Agenten

- Bitte ihn, zuerst `casama-overview` zu laden oder `llms.txt` zu lesen, bevor er irgendetwas plant.
- Lass ihn die Galerie durchsuchen, bevor er einen Skill, Bot, eine Routine oder ein Plugin baut.
- Lass ihn bei API-Arbeit jede Operation mit `get_api_operation` nachschlagen, statt Request-Bodys aus dem Gedächtnis zu schreiben. Die API ändert sich zwischen Versionen; das OpenAPI-Dokument lügt nicht.
- Richte ihn auf deinen eigenen Server aus: Der lokale MCP-Server liest `CASAMA_API_URL`, und `/openapi.json` auf deinem Server beschreibt genau, was dort läuft.
- Bei Plugins gehört die Plugin-Prüfung in die Schleife: schreiben, prüfen, beheben, dann committen.

## Siehe auch

- [HTTP-API](/develop/api)
- [Plugins](/develop/plugins)
- [KI-Apps verbinden (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [TypeScript-Client](/develop/typescript)
