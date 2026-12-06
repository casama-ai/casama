# Pakete

Ein Paket ist ein [Plugin](./plugins.md), das mehr mitbringt als die Skills und Tools eines Bots: ganze Bots, Routinen, Apps zum Verbinden, Workspace-Skills und Looks, eingerichtet mit einer Installation. Es ist weiterhin ein einzelner Agent-Plugins-1.0-Ordner auf GitHub. Die zusätzlichen Teile liegen in einem Ordner `com.casama/`, den andere Apps, die das Format lesen, ignorieren; ein Paket funktioniert anderswo also weiterhin als normales Plugin.

Pakete findet man im Regal **Pakete** in der Galerie, oder man fügt einen GitHub-Link unter **Galerie > Paket über einen Link hinzufügen** ein. Bevor etwas installiert wird, sieht man jeden Bot, Skill, jede Routine, App und jeden Look, kann abwählen, was man nicht will, beantwortet die Fragen des Pakets und sieht, worauf es zugreifen kann. Casama installiert genau den Commit, der in der Vorschau zu sehen war.

Beginne mit dem Beispiel, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), oder lege ein Gerüst an:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## Der Ordner

```text
my-kit/
├── plugin.json                  the plugin's manifest (name, version, secrets, settings)
├── mcp.json                     optional: tool servers
├── skills/<name>/SKILL.md       skills: a bot's, or the whole workspace's
└── com.casama/
    ├── pack.json                required: what makes it a pack
    ├── cards/<tool>.json        optional: a tool's result as a card (see Plugins)
    ├── bots/<id>.json           up to 5 bots
    ├── routines/<id>.json       up to 20 routines
    ├── apps/<id>/app.json       up to 12 apps (and an optional logo.svg)
    └── looks/
        ├── themes/<id>.json     up to 12 looks in all
        ├── schemes/<id>.json
        └── wallpapers/<id>.json
```

### pack.json

```json
{
  "format": "casama.pack",
  "version": 1,
  "title": "Stand-up kit",
  "icon": "megaphone",
  "summary": "A stand-up bot that writes and saves your daily stand-up, and a Monday recap.",
  "inputs": [
    { "key": "team", "label": "Your team's name", "type": "text", "default": "the team" },
    { "key": "time", "label": "When should the recap arrive?", "type": "time", "default": "09:00" }
  ],
  "needs": { "apps": ["notion"] },
  "includes": [{ "type": "skill", "id": "weekly-report" }],
  "workspace_skills": ["house-style"],
  "examples": ["Write my stand-up for today"]
}
```

| Feld | Was es tut |
|---|---|
| `format`, `version` | Immer `"casama.pack"` und `1`. Eine neuere Version wird von älteren Servern abgelehnt, nicht falsch gelesen |
| `title` | Der angezeigte Name, bis zu 64 Zeichen. Ohne ihn der lesbar gemachte `name` des Plugins (`stand-up-kit` → „Stand up kit“). Der `name` des Plugins bleibt die Identität des Pakets für Updates |
| `icon` | Ein Lucide-Icon-Name für das Regal |
| `summary` | Eine Zeile, bis zu 160 Zeichen |
| `inputs` | Bis zu 6 Fragen bei der Installation, im Format der Galerie (`text`, `number`, `time`, `choice`…). `{{key}}` in Personas, Startnachrichten, Routine-Anweisungen und Zeitplänen wird mit der Antwort gefüllt; eine `time`-Antwort liefert außerdem `{{key.hour}}` und `{{key.minute}}` |
| `needs.apps` | Eingebaute oder Galerie-Apps, mit denen das Paket am besten funktioniert; nach der Installation wird man gebeten, sie zu verbinden |
| `includes` | Bis zu 12 Galerie-Einträge, die mitinstalliert werden (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), oder ein anderes Plugin per `url` und `commit` |
| `workspace_skills` | Skills aus `skills/`, die an den ganzen Workspace statt an einen Bot gehen. Ein Skill, den kein Bot nennt, geht ebenfalls an den Workspace |
| `examples` | Bis zu 3 Dinge, die man fragen kann, im Regal angezeigt |

Ein Platzhalter ohne passende Frage führt zur Ablehnung des Pakets; eine Frage, die nichts nutzt, ist eine Warnung. Kartendateien (`com.casama/cards/`) werden bei der Installation nicht gefüllt: Ihre `{{result…}}`-Bindungen werden bei jedem Lauf eines Tools aus dessen Ergebnis gefüllt ([Karten für deine Tools](./plugins.md#cards-for-your-tools)).

### Bots

`com.casama/bots/<id>.json` ist das Bot-Format der Galerie plus das, was der Bot aus dem Paket bekommt:

```json
{
  "name": "Stand-up",
  "description": "Writes your daily stand-up and recaps the week on Monday.",
  "category": "work",
  "icon": "megaphone",
  "mascot": "focused",
  "persona": "You help {{team}} with their daily stand-up...",
  "starters": ["Write my stand-up for today"],
  "autonomy": "ask_risky",
  "skills": ["team-standup"],
  "routines": ["monday-recap"],
  "tools": ["notes"],
  "rules": [{ "match_kind": "category", "match_value": "send", "rule": "ask" }],
  "knowledge": [{ "kind": "website", "name": "Handbook", "url": "https://handbook.example.com", "max_pages": 30 }]
}
```

- `skills` nennt Ordner unter `skills/`, `routines` nennt Dateien unter `com.casama/routines/`, und `tools` nennt Server in `mcp.json`. Die Bots, die Tools nennen, bekommen die Server des Plugins; nennt kein Bot welche, bekommt jeder Bot des Pakets sie.
- `autonomy` ist `ask_always` oder `ask_risky`. Ein Bot aus einem Paket startet nie voll autonom: `autonomous` wird mit einer Warnung auf `ask_risky` herabgesetzt.
- `rules` schränken nur ein, was der Bot tun darf: `ask` (vorher fragen) oder `hand_off` (eine Person erledigt es), zugeordnet über `tool`, `group` oder `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Regeln, die etwas erlauben, werden übersprungen. Bis zu 20.
- `knowledge` sind bis zu 5 Quellen, die der Bot liest: `website` (eine `https`-Adresse, `max_pages` bis 200, standardmäßig 20) oder `github` (ein Repository auf `github.com`). Sie werden täglich synchronisiert, was etwas kostet; die Vorschau zählt deshalb die Seiten.

### Routinen

```json
{
  "name": "Monday recap",
  "description": "Every Monday: last week's stand-ups in five lines.",
  "category": "work",
  "icon": "calendar-check",
  "instructions_md": "Read last week's stand-ups and write a recap for {{team}}...",
  "schedule_cron": "{{time.minute}} {{time.hour}} * * 1"
}
```

Eine Routine läuft auf dem Bot, der sie auflistet, sonst auf dem Bot, den die Person wählt, sonst auf dem ersten Bot des Pakets. Routinen aus einem Paket, das Casama nicht geprüft hat, starten ausgeschaltet.

### Apps und Looks

`com.casama/apps/<id>/app.json` ist das App-Format der Galerie plus ein `name`. Die App eines Pakets kommt als `<pack>.<id>` in die App-Liste dieses Workspace. Eine App kann nicht den Namen einer eingebauten oder Galerie-App verwenden, die mit einem anderen Host spricht.

Looks sind die Theme-, Schema- und Hintergrunddateien der Galerie plus ein `name`. Sie werden nach der Installation auf dem Gerät angeboten; sie ändern nie von selbst den Look von irgendwem.

## Worauf es zugreifen kann

Die Vorschau und `plugin-check` ermitteln aus den Dateien, nicht aus den Angaben des Autors:

- ob es Code ausführt, und auf den Computern wie vieler Bots;
- jeden Host, mit dem seine Server, Apps und Wissensquellen sprechen;
- die Geheimnisse und Einstellungen, nach denen es fragt;
- wie viele geplante Durchläufe pro Woche seine Routinen mit den Standardantworten auslösen;
- wie viele Wissensquellen und Seiten seine Bots lesen.

Ein Update, das weiter reicht (neue Hosts, Geheimnisse oder Server), fragt vor der Installation erneut nach.

## Installieren, aktualisieren, entfernen

- **Beim Installieren** entstehen ganz normale Bots, Skills, Routinen und Verbindungen. Bots durchlaufen dieselben Limits und Modellrichtlinien wie ein Bot, den du selbst erstellst. Workspace-Skills brauchen einen Admin; für alle anderen werden sie mit einem Hinweis übersprungen. Die Galerie-Regeln des Workspace (**Einstellungen > Galerie**) gelten: für ein Paket aus dem Verzeichnis über seinen Plugin-Eintrag (`plugin/<id>`), für einen Link über sein Repository (`repo/<owner>:<repo>`), für eine Datei oder einen Link zum Teilen über seinen Namen (`pack/<name>`). Wird die Freigabe eines Admins gebraucht, wartet die ganze Anfrage darauf.
- **Beim Aktualisieren** siehst du einen Diff jedes Bots, Skills, jeder Routine, App, jedes Looks und Servers. Was du bearbeitet hast, bleibt deins, außer du wählst die Fassung des Pakets; was die neuere Version weggelassen hat, bleibt bei dir.
- **Beim Entfernen** gehen die Tools des Pakets und die Einträge, die du nicht geändert hast. Bots bleiben, außer du willst, dass sie gehen, und dasselbe gilt für alles, was du bearbeitet hast.

## Als Paket teilen

Alle können Bots in ein Paket verwandeln: mit **Als Paket teilen** in der App, `casama packs export` oder `POST /v1/orgs/{id}/packs/export`. Das schreibt die Personas der Bots, ihre Skills (mit Dateien), geplante Routinen, die Apps, die sie nutzen (nach Namen, nie ihre Anmeldungen), ihre Plugins (per Link und Commit) und auf Wunsch den Look dieses Geräts. Erinnerungen, Chats, Dateien und Geheimnisse kommen nie hinein. Vor dem Teilen wird jede Datei nach Dingen durchsucht, die wie Schlüssel aussehen, und nach den eigenen Geheimniswerten des Workspace.

Ein Link zum Teilen (`POST /v1/orgs/{id}/packs/share`) funktioniert 30 Tage lang für alle Angemeldeten und kann vorzeitig beendet oder gemeldet werden.

## Prüfen

```sh
npx @casama/plugin-check my-kit --strict
```

Es gibt die Bots, Skills, Routinen, Apps, Looks, Regeln, Fragen und die Reichweite des Pakets aus und schlägt bei allem fehl, was Casama ablehnen würde. Der GitHub-Workflow aus `casama init` führt dieselbe Prüfung bei jedem Push aus.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Was ein Paket mitbringt: gib `url` (und `commit`), `gallery_id`, `share_token` oder `files` an |
| `POST /v1/packs` | Installieren: dieselbe Quelle plus `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 installiert, 202 wartet auf einen Admin |
| `GET /v1/packs?org_id=` | Installierte Pakete, mit jedem Eintrag und ob du ihn bearbeitet hast |
| `GET`/`POST /v1/packs/{id}/update` | Die neuere Version als Diff; anwenden mit `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Entfernen |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Als Paket teilen |
| `GET`/`DELETE /v1/pack-shares/{token}` | Vorschau eines Links zum Teilen; Link beenden |
| `GET /v1/gallery/packs` | Das Regal „Pakete“ |

Außerdem: `casama packs preview|install|list|update|remove|export` in der [CLI](./cli.md), `client.packs` im [TypeScript-Client](./typescript.md), `client.packs` im [Dart SDK](./sdk.md) sowie `list_packs`, `preview_pack` und `install_pack` über MCP.

## Limits

5 Bots, 30 Skills, 20 Routinen, 12 Apps, 12 Looks, 12 eingebundene Einträge, 6 Fragen, 20 Regeln und 5 Wissensquellen pro Bot; die Plugin-Limits (400 Dateien, 10 MB) gelten für den ganzen Ordner.
