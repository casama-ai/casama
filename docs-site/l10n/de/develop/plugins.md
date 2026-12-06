# Plugins

Ein Plugin gibt einem Bot mit einer Installation neue Skills und neue Tools. Casama liest das offene Format [Agent Plugins 1.0](https://agent-plugins.org); ein Plugin ist also ein Ordner auf GitHub mit einer `plugin.json` und optional einer `mcp.json` (Tool-Server) und einem Ordner `skills/`. Ein Plugin, das für eine andere App geschrieben wurde, die das Format liest, funktioniert auch in Casama.

Man installiert ein Plugin, indem man seinen GitHub-Link in den Einstellungen eines Bots unter **Plugins** einfügt. Man sieht, was es hinzufügt, bevor irgendetwas läuft, und Casama installiert genau den geprüften Commit.

Ein Plugin kann auch ganze Bots, Routinen, Apps und Looks in einen Workspace bringen: Das ist ein [Paket](./packs.md), derselbe Ordner mit einem zusätzlichen Ordner `com.casama/`.

Am schnellsten startest du mit dem Beispiel [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): ein Stand-up-Skill plus ein kleiner Notiz-Server mit einem Geheimnis.

## Was in einem Plugin steckt

```text
my-plugin/
├── plugin.json            required: name, version, description, secrets
├── mcp.json               optional: MCP tool servers
├── skills/
│   └── weekly-report/
│       ├── SKILL.md       one folder per skill
│       └── template.md    files the skill uses
├── server/
│   └── notes.mjs          code for a server that runs on the bot's computer
└── com.casama/
    └── cards/
        └── list_notes.json  optional: show a tool's result as a card
```

### plugin.json

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "hello-casama",
  "version": "1.0.0",
  "description": "A stand-up skill and a notes server.",
  "author": { "name": "Ana Cruz", "url": "https://example.com" },
  "repository": "https://github.com/you/hello-casama",
  "license": "MIT",
  "keywords": ["notes"]
}
```

- `$schema` muss die Adresse für 1.0.0 oben sein. Andere Versionen werden abgelehnt.
- `name`: Kleinbuchstaben, Ziffern, Punkte und Bindestriche, bis zu 64 Zeichen, beginnend und endend mit einem Buchstaben oder einer Ziffer, ohne `--` oder `..`. Er darf sich zwischen Versionen nicht ändern: Ein Update mit neuem Namen wird abgelehnt.
- `version`, `description`, `homepage`, `repository` und `license` sind Strings; `keywords` ist eine Liste von Strings; `author` hat nur `name`, `email` und `url`.
- Andere Felder auf oberster Ebene werden mit einer Warnung ignoriert. App-spezifische Einstellungen gehören unter `extensions`.

### Skills

Jeder direkte Unterordner von `skills/`, der eine `SKILL.md` enthält, ist ein Skill, im offenen Aufbau von [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: Kleinbuchstaben, Ziffern, `-` und `_`, bis zu 63 Zeichen. Nutze den Namen des Ordners.
- `description` ist Pflicht; Casama behält die ersten 300 Zeichen. Der Bot sieht sie, wenn er einen Skill auswählt; sag also, wann er ihn nutzen soll.
- Die anderen Dateien des Skills kommen mit auf den Computer des Bots (`~/skills/<name>/`), mit erhaltenem Ausführungsbit. Bis zu 60 Dateien, je 1 MB und insgesamt 5 MB, mit Namen aus Buchstaben, Ziffern, `.`, `_`, `-` und `/`.
- Ein fehlerhafter Skill wird mit einer Warnung übersprungen; der Rest des Plugins wird trotzdem installiert.

### MCP-Server (mcp.json)

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  "mcpServers": {
    "notes": {
      "type": "stdio",
      "command": "node",
      "args": ["${PLUGIN_ROOT}/server/notes.mjs"],
      "env": { "NOTES_DIR": "${PLUGIN_DATA}/notes" }
    },
    "search": {
      "type": "streamable-http",
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

Zwei Arten von Servern:

| Art | Wo er läuft | Felder |
| --- | --- | --- |
| `stdio` | Im Computer des Bots, von Casama gestartet | `command`, `args`, `env`, `cwd` |
| `streamable-http` oder `sse` | Dein eigener Server, von Casama aufgerufen | `url`, `headers` |

Regeln für `stdio`-Server:

- `command` ist ein einzelnes Programm (`node`, `python3`) oder ein Pfad im Plugin, der mit `./` beginnt (`./bin/server`). Keine Shell-Zeilen, keine Leerzeichen.
- `${PLUGIN_ROOT}` (wo die Dateien des Plugins liegen) und `${PLUGIN_DATA}` (ein Ordner, der Updates übersteht) werden nur in `args`, `env`-Werten und `cwd` eingesetzt. Der Server bekommt sie außerdem als Umgebungsvariablen `PLUGIN_ROOT` und `PLUGIN_DATA`; `env` kann diese beiden nicht selbst setzen.
- `cwd` bleibt innerhalb des Plugins oder seines Datenordners. Ohne `cwd` startet der Server in `PLUGIN_ROOT`.

Regeln für Remote-Server:

- `url` nutzt https (reines http nur für `localhost`, `127.x` und `::1`), ohne Benutzernamen, Passwort oder `#fragment`.
- Header-Namen müssen gültig sein und dürfen sich nicht wiederholen.

Ein Server mit einem anderen Feld oder einer, der eine Regel verletzt, wird mit einer Warnung übersprungen. Eine fehlerhafte `mcp.json` (kein JSON, ein anderes `$schema`, kein `mcpServers` oder ein anderes Feld auf oberster Ebene) schaltet nur die Server des Plugins ab; seine Skills werden trotzdem installiert.

## Geheimnisse

Das Format kann keine Geheimnisse deklarieren und verbietet, sie in `env` oder `headers` zu schreiben. Casama ergänzt das, unter einer eigenen Erweiterung:

```json
{
  "extensions": {
    "com.casama": {
      "secrets": [
        {
          "name": "NOTES_SIGNATURE",
          "description": "A line added to every saved note.",
          "server": "notes",
          "env": "NOTES_SIGNATURE"
        },
        {
          "name": "SEARCH_API_KEY",
          "description": "Your key from example.com/settings/keys.",
          "server": "search",
          "header": "Authorization",
          "format": "Bearer {{value}}"
        }
      ]
    }
  }
}
```

- `name`: Großbuchstaben, Ziffern und `_`, beginnend mit einem Buchstaben, bis zu 64 Zeichen.
- `server`: der Schlüssel eines Servers in `mcp.json`.
- Bei einem `stdio`-Server nennt `env` die Umgebungsvariable, in die der Wert kommt. Bei einem Remote-Server nennt `header` den Header, und `format` (optional, muss `{{value}}` enthalten) formt ihn.
- `description` wird der Person angezeigt, die installiert (die ersten 300 Zeichen). Sag, wo es den Wert gibt.
- Ein Geheimnis ohne gültigen `name`, ohne bekannten `server` oder ohne das `env` bzw. den `header`, den sein Server braucht, wird mit einer Warnung ignoriert.

Die installierende Person wird vor der Installation nach jedem Geheimnis gefragt. Die Werte werden im Tresor von Casama gespeichert, nie in den Einstellungen des Plugins, nie dem Modell gezeigt, und sie bleiben bei Updates erhalten.

## Einstellungen

Werte, die nicht geheim sind, etwa ein Ordnername oder eine Region, sind Einstellungen. Sie werden neben den Geheimnissen deklariert, mit einem Standardwert gefüllt, sind später auf der Seite des Plugins bearbeitbar (oder mit `PATCH /v1/plugins/{id}/settings`) und werden in den Einstellungen der Verbindung gespeichert, nicht im Tresor:

```json
{
  "extensions": {
    "com.casama": {
      "settings": [
        {
          "name": "NOTES_FOLDER",
          "label": "Notes folder name",
          "description": "The folder notes are saved in.",
          "server": "notes",
          "env": "NOTES_FOLDER",
          "default": "notes"
        }
      ]
    }
  }
}
```

Es gelten dieselben Regeln wie für Geheimnisse: `env` für einen `stdio`-Server, `header` (und optional `format`) für einen Remote-Server. Bis zu 20 Einstellungen; eine Einstellung darf nicht wie ein Geheimnis heißen, und Werte sind eine Zeile mit bis zu 500 Zeichen. Einstellungen bleiben bei Updates erhalten.

## Der Computer des Bots

`stdio`-Server laufen im abgeschotteten Linux-Computer des Bots, nie auf den Servern von Casama. Schreib sie für diese Umgebung:

- **Ubuntu 24.04** mit **Node.js 24**, **Python 3** (mit `pip` und `venv`), bash, git, curl, jq und ripgrep, dazu Chromium und Playwright. Alles andere lieferst du im Plugin mit.
- Läuft als Benutzer ohne Sonderrechte (`casama`). Der Home-Ordner ist neben `/tmp` der einzige dauerhafte, beschreibbare Ort. Deine Dateien liegen unter `~/.casama/plugins/<name>/` und deine Daten unter `~/.casama/plugin-data/<name>/`.
- **Nichts wird für dich installiert.** Casama kopiert die Dateien des Plugins; es führt weder `npm install` noch `pip install` aus. Bündle deinen Server in eine Datei (bei Node `esbuild --bundle --platform=node`) oder committe, was er braucht. `npx` funktioniert, lädt das Paket aber beim ersten Start herunter, und der Server hat **30 Sekunden**, um auf `initialize` zu antworten.
- **Netzwerkverkehr** läuft über einen Egress-Proxy, der private und Cloud-Metadaten-Adressen blockiert. Die lokalen Server eines Plugins können private Netzwerke absichtlich nicht erreichen.
- Der Computer schläft standardmäßig nach 5 Minuten Leerlauf ein (wählbar sind auch 15, 30 oder 60), und ein untätiger Server wird nach 10 Minuten gestoppt; Casama startet ihn beim nächsten Aufruf wieder. Halte den Zustand in `PLUGIN_DATA`, nicht im Arbeitsspeicher.
- Schreib Logs nach stderr. stdout ist der MCP-Kanal (eine JSON-RPC-Nachricht pro Zeile).
- Markiere ausführbare Dateien in git als ausführbar (`git update-index --chmod=+x bin/server`) oder starte sie mit `node` oder `python3`.

## Auf dem eigenen Computer einer Person

Hat die Person, die ein Plugin installiert, die Desktop-App von Casama gekoppelt und **Lokale Tools (MCP)** eingeschaltet, und ist dieser Computer online, kann sie die `stdio`-Server des Plugins dort statt auf dem Computer des Bots laufen lassen (`device_id` bei `POST /v1/plugins` oder `POST /v1/packs`). Remote-Server sind davon nicht betroffen. Dann gilt:

- Casama kopiert das Paket nach `~/.casama/plugins/<name>/` auf diesem Computer, mit Daten in `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` und `./`-Pfade werden dorthin aufgelöst. Diese Ordner liegen außerhalb der Ordner, die die Person mit Bots geteilt hat; Bots können den Code also nicht bearbeiten.
- Geheimnisse und Einstellungen füllen die Umgebung wie auf dem Computer des Bots. Die Befehle laufen auf dem macOS, Windows oder Linux der Person, mit dem, was dort installiert ist; sag also, was dein Server braucht.
- Nur Durchläufe, die für diese Person handeln, können die Tools nutzen; in den Chats aller anderen werden sie nicht angeboten, und der Bot sagt, warum. Ist der Computer offline, melden die Aufrufe das.
- Nur diese Person kann das Plugin aktualisieren oder seine Einstellungen ändern; alle, die den Bot verwalten, können es entfernen, wodurch es auch vom Computer entfernt wird.
- Die Seite des Plugins zeigt „Läuft auf“ mit dem Namen des Computers.

## Tools und Freigaben

Casama listet die Tools jedes Servers bei der Installation auf (um `stdio`-Tools aufzulisten, startet es den Computer des Bots) und bei jedem Update erneut. Das Risiko jedes Tools ergibt sich aus seinen MCP-Annotationen:

| Annotation | Risiko |
| --- | --- |
| `readOnlyHint: true` | niedrig |
| `destructiveHint: true` | hoch |
| keins von beiden | mittel |

Die Autonomie-Einstellung des Bots entscheidet, welche Risiken vorher eine Freigabe brauchen (siehe [Autonomie und Freigaben](/guide/autonomy)), und das Risiko jedes Tools lässt sich ändern, wie bei jeder Verbindung. Annotiere ehrlich: Ein schreibgeschütztes Tool, das ohne Nachfrage läuft, macht ein Plugin angenehm in der Nutzung.

## Karten für deine Tools

Das Ergebnis eines Tools erreicht die Person normalerweise über den Bot, als Text. Ein Plugin kann es stattdessen als Karte zeigen: eine Datei pro Tool, `com.casama/cards/<tool>.json`, die eine Karte aus dem Katalog nennt, den die Apps bereits zeichnen. Es gibt keine neuen Widgets, kein HTML und keine Web-Views: Die Karte wird nativ gezeichnet, im eigenen Look der App.

```json
{
  "format": 1,
  "card": "Details",
  "title": "#{{result.number}} {{result.title}}",
  "rows": [
    { "label": "State", "value": "{{result.state}}" },
    { "label": "Author", "value": "{{result.author}}" },
    { "each": "result.labels", "max": 5, "label": "Label", "value": "{{item.name}}" }
  ],
  "footer": "{{result.url}}",
  "when": "result.number"
}
```

- **`format`** ist Pflicht und ist `1`. Ein neueres Format wird übersprungen; ein älteres Casama zeigt dann Text.
- **`card`** ist eine Komponente des Katalogs, und der Rest der Datei sind ihre Felder: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, die Live-Karten (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` und die übrigen; eine Karte, die dein Plugin füllt, nennt dein Plugin als Quelle und wird nicht von Casama aktualisiert), die zusammengesetzten Karten (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` und die übrigen) oder die Grundbausteine (`Text`, `Image`, `Video`, …). Die Felder sind dieselben, die das Tool `ui.show` eines Bots nimmt (aufgeführt in [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), der Referenz, die ein Bot mit seinem Tool `ui.catalog` liest). Für ein Layout aus mehreren Grundbausteinen gibst du stattdessen `"components": [ … ]` an (eine flache Liste, eine davon mit `"id": "root"`).
- **Bindungen.** `{{result.path}}` liest das Ergebnis des Tools: sein MCP-`structuredContent` oder sonst seinen als JSON geparsten Text. Pfade sind `result.a.b` oder `result.items[0].name`. Ein String, der nur aus einer Bindung besteht, behält den Typ des Werts (eine Zahl, eine Liste, `true`); `"labels": "{{result.days}}"` gibt einem Diagramm also seine Beschriftungen. Eine Bindung ohne Wert lässt ein optionales Feld weg; innerhalb anderen Texts wird sie leer.
- **Listen.** In der Liste einer Karte (`rows`, `items`, `events`, `messages`, `markers`, …) wiederholt sich eine Zeile mit `"each": "result.items"` einmal pro Eintrag, mit `{{item.x}}` und `{{index}}` (ab 0). `"max"` begrenzt das (Standard 20, höchstens 60).
- **`when`** (optional) ist ein Pfad. Die Karte erscheint nur, wenn er einen Wert hat (nicht fehlend, leer, `false` oder eine leere Liste); sonst bleibt das Ergebnis Text.
- **Schaltflächen** sind die, die die Karte ohnehin hat, und wie jede Schaltfläche in der Karte eines Bots senden sie die Antwort der Person als Nachricht. Eine Karte ruft nie ein Tool auf; Freigaben und Regeln gelten also weiterhin.

Nachdem das Tool gelaufen ist, füllt Casama die Karte, prüft die gefüllte Karte so, wie es das `ui.show` eines Bots prüft, und zeigt sie unter der Antwort. Der Bot bekommt wie bisher das reine Ergebnis, plus eine Zeile, dass es als Karte angezeigt wurde, damit er es nicht wiederholt. Lässt sich die Karte nicht füllen oder besteht sie die Prüfung nicht (ein Pflichtfeld fehlt, eine Zeit ist nicht ISO 8601, zu viele Zeilen), bleibt das Ergebnis Text, und der Grund landet im Log des Servers. Apps aus der Zeit vor der Komponente einer Karte überspringen sie; lass den Bot also auch eine Zeile als Text sagen.

Die Prüfung lehnt eine Karte ab, deren Komponente nicht im Katalog ist, eine Bindung, die sie nicht füllen kann (`{{env.HOME}}`, ein nicht geschlossenes `{{`, `{{item.x}}` außerhalb einer `each`-Zeile), oder ein Feld der falschen Art. Eine abgelehnte Karte wird mit einer Warnung übersprungen (das Plugin wird trotzdem installiert); `plugin-check --strict` schlägt also bei ihr fehl. plugin-check listet außerdem, welche Tools Karten haben. Gib aus deinen Tools `structuredContent` zurück, damit Karten nicht vom Wortlaut des Texts abhängen. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) zeigt einen Pull Request als Details-Karte und eine Liste davon als Results.

## Dein Plugin prüfen

`casama-plugin-check` führt dieselben Prüfungen aus, die Casama bei der Installation ausführt, und ergänzt Tipps zu Dingen, die sich zwar installieren lassen, aber auf dem Computer des Bots scheitern würden (eine fehlende Datei, ein Programm, das das Image nicht hat, ein Skript, das nicht ausführbar ist, Dateien, die du nicht committet hast).

Auf GitHub fügst du es dem Workflow deines Plugins hinzu:

```yaml
# .github/workflows/check.yml
name: Check plugin
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: casama-ai/plugin-check-action@v1
        with:
          path: . # the plugin folder
```

Es schlägt fehl, wenn Casama das Plugin ablehnen würde, und (mit dem Standard `strict: true`) wenn es etwas überspringen oder ignorieren würde. Lokal (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Coding-Agenten können dieselbe Prüfung über das Tool `check_plugin` des [Casama-MCP-Servers](/guide/mcp#docs-tools-for-building-on-casama) ausführen.

Füge `--json` hinzu, um das Ergebnis als JSON zu bekommen, und `--strict`, um auch fehlzuschlagen, wenn Casama etwas überspringen oder ignorieren würde, wie es die GitHub Action standardmäßig tut.

## Veröffentlichen und installieren

1. Pushe das Plugin in ein **öffentliches** GitHub-Repository. Es kann das ganze Repository sein oder ein Ordner darin.
2. Teile den Link: `https://github.com/you/my-plugin`, oder einen Ordner oder Branch mit `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. Öffne in Casama die Einstellungen des Bots → **Plugins** → **Plugin hinzufügen** und füge den Link ein. Casama zeigt die Skills, den Befehl oder die Adresse jedes Servers, die Hosts, mit denen es spricht, die benötigten Geheimnisse und etwaige Warnungen und installiert dann genau diesen Commit.

**Das Plugin-Verzeichnis:** Das Fenster **Plugin hinzufügen** eines Bots listet auch **Geprüfte Plugins** aus der [offenen Galerie](https://gallery.casama.ai/#plugin). Um deins aufzunehmen, öffne einen Pull Request an [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) mit einer `plugins/<id>/plugin.json`, die den Repository-Ordner und den genauen zu prüfenden Commit nennt. Wer es aus dem Verzeichnis hinzufügt, bekommt diesen Commit; eine neuere Version ist ein weiterer Pull Request, der `commit` ändert.

Ein Bot kann ein Plugin auch im Chat vorschlagen. Die Karte öffnet dasselbe Installationsfenster; die Person sieht also trotzdem, was es hinzufügt, und gibt seine Geheimnisse ein.

**Updates:** Pushe einen neuen Commit. Auf der Seite des Plugins tippt man auf **Nach Update suchen** und sieht vor dem Aktualisieren, was sich geändert hat (hinzugefügte, geänderte oder entfernte Skills und Server, neue Hosts, neue Geheimnisse). Tagge Releases und halte `version` aktuell, damit die Änderung leicht zu lesen ist.

**Deinstallieren** entfernt Skills, Dateien, Server und Geheimnisse des Plugins.

### Über die API installieren

Die Schritte der App entsprechen der [HTTP-API](/develop/api), was praktisch ist, um ein Plugin aus einem Skript zu testen. Zuerst die Vorschau; sie nennt den zu installierenden Commit:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

Die Antwort listet `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` und `warnings`. Installiere diesen Commit für einen Bot, mit einem Wert für jedes Geheimnis:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpunkt | Was er tut |
| --- | --- |
| `GET /v1/plugin-directory` | Die geprüften Plugins aus der Galerie, jeweils mit festgelegtem Commit |
| `POST /v1/plugins/preview` | Was ein Plugin unter einer GitHub-URL hinzufügen würde, im neuesten Commit oder im übergebenen `commit` |
| `POST /v1/plugins` | Es für einen Bot installieren, festgelegt auf einen Commit |
| `GET /v1/plugins?bot_id=...` | Die Plugins eines Bots, mit Status und Tools jedes Servers |
| `GET /v1/plugins/{id}/update` | Der neueste Commit und was sich ändern würde |
| `POST /v1/plugins/{id}/update` | Auf einen Commit aktualisieren (`commit`, plus `secrets` für neue) |
| `DELETE /v1/plugins/{id}` | Deinstallieren |

## Limits

- Bis zu 400 Dateien und 10 MB pro Plugin. Symlinks werden ausgelassen.
- Bis zu 100 Karten, je 64 KB, 60 Komponenten pro Karte.
- Öffentliche GitHub-Repositorys oder private, wenn der Workspace ein `GITHUB_TOKEN`-Geheimnis hat, das für `api.github.com` erlaubt ist.
- Plugins werden pro Bot installiert, nicht für einen ganzen Workspace (ein [Paket](./packs.md) kann mehrere Bots auf einmal einrichten).
- `stdio`-Server laufen auf dem Computer des Bots oder über die Desktop-App auf dem eigenen Computer der installierenden Person (siehe [Auf dem eigenen Computer einer Person](#on-a-person-s-own-computer)). Zwei Bots mit demselben Plugin auf einem Computer teilen sich seinen Ordner; dort liegt also die zuletzt installierte oder aktualisierte Version.

## Siehe auch

- [Pakete](./packs.md): Plugins, die Bots, Routinen, Apps und Looks mitbringen
- [Skills](/guide/skills)
- [Gehostetes MCP](/guide/mcp)
- [Computer](/guide/computers): die Umgebung, in der `stdio`-Server laufen
- [Autonomie und Freigaben](/guide/autonomy)
- [Verbindungen](/guide/connections)
