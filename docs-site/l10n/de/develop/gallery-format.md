# Format des Galerie-Katalogs

Die [Galerie](https://gallery.casama.ai) ist ein Ordner mit Einträgen, den alle per Pull Request an [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) erweitern können. Eine Prüfung macht aus den Ordnern ein paar JSON-Dateien, die Casama-Server, die App und die Web-Galerie lesen. Diese Seite beschreibt die Ordner, jedes Feld von `item.json`, Skill-Tests, Starter-Sets und die Dateien, die die Prüfung schreibt. Jeder Ordner mit demselben Aufbau ist ein gültiger Katalog, du kannst also deinen eigenen betreiben.

## Ordner

Jeder Eintrag ist ein nach seiner ID benannter Ordner (Kleinbuchstaben, Ziffern und Bindestriche):

| Art | Ordner | Dateien neben `item.json` | Lizenzen |
| --- | --- | --- | --- |
| Theme | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Farbschema | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Hintergrundbild | `wallpapers/<id>/` | `wallpaper.json`, sein Bild | CC0-1.0, CC-BY-4.0 |
| Skill | `skills/<id>/` | `SKILL.md`, alle Dateien, die er nutzt, optional `tests.json` | MIT, Apache-2.0 |
| App | `apps/<id>/` | `app.json`, optional `logo.svg` | CC0-1.0 |
| Starter-Bot | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 oder CC-BY-4.0 |
| Routine-Idee | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 oder CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Starter-Set | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Die Dokumente für jede Art (`theme.json`, `app.json`, `bot.json` und die übrigen) sind in der [README](https://github.com/stackwares/casama-gallery#readme) des Katalogs beschrieben.

### Titelbilder

Skills, Starter-Bots, Routine-Ideen, Plugins und Starter-Sets können neben `item.json` ein optionales gemaltes Titelbild haben, `cover.webp`. Es muss ein echtes WebP-Bild sein, quadratisch, 256 bis 1024 px Kantenlänge und höchstens 80 KB groß. Das Titelbild dient nur der Darstellung: Es gehört nicht zu `files`, `sha256` und `size` des Eintrags; Hinzufügen oder Ändern ändert also nie den Hash des Eintrags und erscheint nicht als Update. Ist es vorhanden, bekommt der Index-Eintrag `cover` (zum Beispiel `"sets/founder-kit/cover.webp"`, relativ zum Stamm des Katalogs), und der Server gibt der App eine absolute URL unter der Adresse des Katalogs. Die App zeigt es auf Galerie-Karten und in ihren Auswahllisten.

## item.json

```json
{
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "version": 1,
  "added": "2026-11-13",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [
    { "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" },
    { "key": "city", "label": "Your city, for the weather", "type": "text", "default": "my city" }
  ]
}
```

| Feld | Form | Regel |
| --- | --- | --- |
| `name` | String | 1 bis 60 Zeichen. |
| `author` | `{ name, url?, handle? }` | `name` bis zu 80 Zeichen, `url` mit https. `handle` (`[a-z0-9-]`, bis zu 39) fasst die Einträge des Autors auf einer Autorenseite zusammen; ohne `handle` werden Einträge nach einem Slug des Namens gruppiert. |
| `license` | String | Eine der oben genannten Lizenzen der Art. |
| `tags` | string[] | Bis zu 8, jeweils `[a-z0-9-]` mit bis zu 24 Zeichen. |
| `category`, `icon` | String | Die Katalogkategorie eines Skills (Pflicht bei Skills) und ein Lucide-Icon-Name. |
| `featured` | Boolean | Als Empfehlung angezeigt. |
| `pick` | String | Bis zu 140 Zeichen: warum es eine Empfehlung ist. Nur mit `featured: true`. |
| `retired` | Boolean | In Listen ausgeblendet; wer ihn hinzugefügt hat, behält ihn. |
| `replaced_by` | `{ type, id }` | Bei einem eingestellten Eintrag, was man stattdessen nutzen soll. Muss existieren. |
| `version` | Integer | Beginnt bei 1. Erhöhe ihn, wenn sich der Eintrag so ändert, dass man aktualisieren sollte. |
| `added` | `YYYY-MM-DD` | **Pflicht.** Der Tag, an dem er in die Galerie kam. |
| `updated` | `YYYY-MM-DD` | Optional. Standard ist das neueste Datum im Changelog, sonst `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Neueste zuerst, Versionen absteigend, die oberste gleich `version`. Pflicht, sobald `version` größer als 1 ist. `note` bis zu 160 Zeichen. `breaking: true` lässt die App vor dem Aktualisieren nachfragen. |
| `examples` | string[] | 1 bis 3 Prompts mit bis zu 160 Zeichen, die man ausprobieren kann. Skills, Apps und Bots. |
| `access` | Objekt | Worauf der Eintrag zugreifen kann. Skills, Apps, Routinen, Bots und Plugins. Siehe unten. |
| `needs` | `{ apps?, skills? }` | Was eine Routine oder ein Bot vorher braucht. Siehe unten. |
| `inputs` | question[] | Bis zu 6 Fragen, die beim Hinzufügen einer Routine oder eines Bots gestellt werden. Siehe unten. |
| `remix_of` | `{ type, id }` | Der Galerie-Eintrag, auf dem er basiert. Muss existieren. |
| `min_app`, `min_server` | `x.y.z` | Niedrigste App- oder Serverversion, die ihn nutzen kann. Ältere Apps blenden ihn aus; ältere Server lassen ihn weg. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Zwischen diesen Tagen in der saisonalen Reihe angezeigt. Darf über den Jahreswechsel gehen (`12-01` bis `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` und `writes`: bis zu 8 einfache Formulierungen mit höchstens 40 Zeichen, geschrieben für die Person, die ihn hinzufügt („files you share“, „creates and edits Word files“).
- `runs_code` und `computer`: ob er Code ausführt und den Computer des Bots braucht. Ein Skill, der Skripte mitbringt (`.py`, `.sh`, `.js` und ähnliche Dateien), bekommt immer beides, und `false` anzugeben ist ein Fehler.
- `credits`: `none`, `low`, `medium` oder `high`, ein grober Richtwert dafür, was ein Durchlauf kostet.

Erweitert ein Update `access` (ein neuer Lese- oder Schreibzugriff, oder Code, wo vorher keiner war), zeigt die App den Unterschied und fragt vor dem Aktualisieren nach.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` sind Galerie-App-IDs oder IDs eingebauter Apps (`gmail`, `google_calendar`, `slack`, `github` und die übrigen). `skills` sind Galerie-Skill-IDs. Beim Installieren des Eintrags werden die Skills mitinstalliert, und die Person wird durch das Verbinden jeder App geführt.

### inputs

Fragen, die beim Hinzufügen einer Routine oder eines Bots gestellt werden. Jede Antwort füllt `{{key}}` in den `instructions_md` einer Routine oder in `persona` und `starters` eines Bots.

| Feld | Regel |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, eindeutig. |
| `label` | 1 bis 60 Zeichen. |
| `type` | `text`, `choice`, `time` (`HH:MM`, 24-Stunden-Format) oder `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Nur bei `choice`: 2 bis 8 Optionen mit höchstens 60 Zeichen. |
| `default` | Pflicht, 1 bis 120 Zeichen, passend zum Typ. Das Formular beginnt damit, und Server aus der Zeit vor den Eingaben nutzen ihn. |
| `help` | Optional, bis zu 120 Zeichen. |

Eine `time`-Eingabe namens `time` kann auch den Zeitplan einer Routine festlegen:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Jeder Platzhalter braucht eine Eingabe, und jede Eingabe muss verwendet werden. Antworten dürfen kein `{` oder `}` enthalten.

## Skill-Tests

Ein Skill-Ordner kann `tests.json` mit 1 bis 5 Fällen enthalten:

```json
{
  "cases": [
    {
      "prompt": "Proofread this: 'Their going to the meeting tomorow.'",
      "expect": "Fixes they're and tomorrow, keeps the meaning and voice, and lists what changed."
    }
  ]
}
```

`prompt` hat bis zu 500 Zeichen und `expect`, ein Bewertungsmaßstab in einfachen Worten, bis zu 300. Die Datei gehört zum Skill wie jede andere. Im Casama-Repo führt `node scripts/gallery-skill-tests.mts` jeden Prompt mit geladenem Skill aus und lässt ein Modell die Antwort gegen `expect` prüfen (es braucht `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` und `GALLERY_JUDGE_MODEL` wählen die Modelle). Es schreibt `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Ein Skill, der in seiner aktuellen Version bestanden hat, bekommt `tested: { version, date }` in seinem Eintrag, den die App als **Geprüft** anzeigt.

## Starter-Sets

`sets/<id>/set.json` bündelt Einträge, die oft zusammen hinzugefügt werden:

```json
{
  "description": "Decide, plan and report without a chief of staff.",
  "icon": "rocket",
  "items": [
    { "type": "skill", "id": "decision-memo" },
    { "type": "routine", "id": "weekly-review" },
    { "type": "app", "id": "todoist" }
  ]
}
```

`description` bis zu 200 Zeichen, `icon` ein Lucide-Name und 2 bis 12 Einträge vom Typ `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` oder `plugin`. Jeder muss in der Galerie sein und darf nicht eingestellt sein. Die `tags` eines Sets (in `item.json`) sind beim Onboarding auch seine Suchwörter: Ein Set, dessen Tags Wörter mit dem teilen, was jemand vorhat, wird vorgeschlagen. Gib einem Set mindestens drei Tags.

## Listen

`lists/<id>.json` enthält Inhalte, die Casama statt seiner eingebauten Fassung liest (D-372). Das ist kein Eintrag: kein Ordner und keine `item.json`, nur ein `name`, eine `version`, ein `updated`-Datum und die Felder der Liste. Eine Liste, die nicht gelesen werden kann, oder ein weggelassenes Feld fällt auf die eingebaute Fassung zurück, und Galerie-Texte erscheinen in der App nur auf Englisch.

| Datei | Enthält |
| --- | --- |
| `search-words.json` | `words`: zusätzliche Wörter, auf die eine Galerie-Suche auch anspricht, `{ "email": ["mail", "inbox"] }`, bis zu 12 pro Schlüssel. Gelesen von der App, `gallery.search` der Bots und dem MCP-Server. |
| `welcome.json` | `focus`: die Auswahlmöglichkeiten des Begrüßungschats nach fester ID (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), jeweils mit `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), bis zu 4 `starters` (Bot-IDs) und 4 `apps`. |
| `starters.json` | Vorschläge für leere Bildschirme: `library` (bis zu 9 aus `id`, `label`, `prompt`, Lucide-`icon`, `hue`), `tasks` und `support` (bis zu 6 aus `id`, `text`). |
| `app-curation.json` | Anzeigefelder nur für eingebaute Apps: `apps` (`id`, optional `name`, `description`, `color`, `featured`), `order` und `starter_apps` (bis zu 8 IDs für einen leeren Chat). Anmeldung, Scopes und Serveradressen bleiben im Code. |

Die Prüfung schreibt sie als `{ type: "list", id, name, version, updated, document }`-Einträge nach `lists.json`. Server lesen `lists.json` nur aus der Hauptgalerie, nie aus einem hinzugefügten Katalog.

Die 26 in Casama eingebauten Starter-Bots liegen auch in `bots/` unter ihren eigenen IDs, und die Fassung aus der Galerie hat Vorrang vor der eingebauten.

## Pakete

Ein Paket wird wie jedes Plugin gelistet: ein `plugins/<id>/plugin.json`-Eintrag, festgelegt auf einen geprüften Commit. Hat der Ordner in diesem Commit eine `com.casama/pack.json`, zeigt der Server es im Regal **Pakete** mit seinem Inhalt (aus dem Ordner ermittelt, pro Commit zwischengespeichert), und Starter-Sets erscheinen im selben Regal. Die Installation eines Pakets aus dem Verzeichnis zählt zur Nutzung und zu den Belohnungen des Plugin-Eintrags. Das Format steht unter [Pakete](/develop/packs).

## Dateien, die die Prüfung schreibt

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Datei | Enthält |
| --- | --- |
| `index.json` | Themes, Farbschemata, Hintergrundbilder und Skills. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Die anderen Arten, je eine Datei. |
| `lists.json` | Die [Listen](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Die Prompts für Meldungen und Einrichtung: `{ schema: 1, items: [{ id, version, text }] }` (siehe [Prompts](#prompts)). |
| `prompts/versions.json` | Die Version jedes Prompts und der sha256 seines Texts; ein geänderter Text bekommt die nächste Version. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` über alle Dateien oben. `created` ist das neueste `updated`-Datum im Katalog. |
| `manifest.sig` | In der CI von `node sign.mjs` geschrieben, nie committet. |

`index.json` enthält immer nur die vier ursprünglichen Typen, weil Apps und Server aus der Zeit vor den anderen Arten diese nicht lesen können; jede neue Art bekommt eine eigene Datei. Jede Listendatei ist `{ "schema": 1, "items": [...] }`, und jeder Eintrag sieht so aus:

```json
{
  "id": "morning-plan",
  "type": "routine",
  "name": "Morning plan",
  "author": { "name": "Casama", "url": "https://casama.ai", "handle": "casama" },
  "license": "Apache-2.0",
  "tags": ["planning", "calendar"],
  "featured": true,
  "retired": false,
  "version": 1,
  "added": "2026-11-13",
  "updated": "2026-11-13",
  "sha256": "…",
  "size": 1343,
  "description": "Each weekday morning: today's meetings, deadlines and the one thing to get done first.",
  "pick": "Five lines each morning: meetings, deadlines, weather, and where to start.",
  "access": { "reads": ["calendar", "tickets", "memory", "the web"], "credits": "low" },
  "inputs": [{ "key": "time", "label": "What time should it arrive?", "type": "time", "default": "07:30" }],
  "document": { "instructions_md": "… today's weather in my city …", "schedule_cron": "30 7 * * 1-5" },
  "template": { "instructions_md": "… today's weather in {{city}} …", "schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5" },
  "files": ["routines/morning-plan/item.json", "routines/morning-plan/routine.json"]
}
```

Felder erscheinen nur, wenn der Eintrag sie hat: `category`, `icon`, `description`, `requires` (was ein Look von der App braucht), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` und `tested`. `document` ist das, was eine Karte oder Installation ohne weitere Anfrage braucht; bei einer Routine oder einem Bot mit Eingaben sind die Standardwerte eingesetzt, und `template` behält die Felder mit ihren Platzhaltern. `sha256` deckt jede Datei im Ordner ab (sortierter Pfad, Länge und Bytes), und Installationen prüfen ihn.

## Coding-Agenten

`coding-agents.json` ist die Liste der [Coding-Agents](/guide/coding-agents), die Bots nutzen können. Casama schreibt sie; Pull Requests von außen werden abgelehnt, und die Prüfung validiert sie, schreibt sie aber nie um. Ein Server liest sie nur aus der Hauptgalerie, nur wenn das signierte Manifest sie abdeckt, und nutzt sonst seine eingebaute Liste. Ein Eintrag, den der Server nicht lesen kann, oder einer mit einem neueren `min_server`, wird übersprungen, und der eingebaute Eintrag mit dieser ID bleibt.

```json
{
  "id": "kimi",
  "label": "Kimi Code",
  "bin": "kimi",
  "where": ["my_computer"],
  "command": { "my_computer": "kimi -p {task} --output-format stream-json" },
  "result": "stream_json"
}
```

- `command` hat eine Vorlage pro Ort in `where` (`my_computer`, `bot_computer`). Die einzigen Platzhalter sind `{task}`, `{folder}` und `{result_file}`, als ganze Wörter; der Server setzt ihre Werte in Anführungszeichen. Jeder Befehl in einer Vorlage beginnt mit `bin`; Anführungszeichen, `;`, `&&`, `||`, `|` und Umleitungen wie `2>&1` sind erlaubt, `$`, Backticks und andere Platzhalter nicht.
- `result`: `json_result`, `marker` (mit `{result_file}`), `json_field:<name>`, `stream_json` oder `tail`.
- Optional: `browser` (`claude` oder `codex`, die Flags der Browser-Tools), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Andere Agenten als Claude Code, Codex, Cursor, Pi und T3 Code brauchen auf jedem Computer ein einmaliges Erlauben.

## Prompts

`prompts/<id>.md` enthält den Text, dem Bots bei Meldungen und beim Einrichtungsgespräch folgen (D-374). Ein Server liest `prompts.json` alle 15 Minuten aus seinem Hauptkatalog, nie aus einer zusätzlichen Quelle, und nutzt die eingebaute Fassung für jeden Prompt, der fehlt oder seine Prüfung nicht besteht. Ein geprüfter Pull Request ändert also, was jeder Bot tut, ohne Deploy.

| ID | Verwendet für |
| --- | --- |
| `checkin.brief` | Das Morgen-Briefing. |
| `checkin.scan` | Scans für Meldungen. |
| `checkin.setup_scan` | Wird dem ersten Scan nach der Einrichtung hinzugefügt. |
| `checkin.reason.connection`, `checkin.reason.event` | Wird einem Scan hinzugefügt, den eine App-Verbindung oder eine App-Änderung ausgelöst hat. |
| `setup.guide` | Das Einrichtungsgespräch. |

Die Teile, auf die der Code prüft, stehen nicht in diesen Dateien und dürfen dort auch nicht stehen: die Eröffnungszeile des Briefings („Write my morning brief for today.“), die des Scans („Check-in scan.“), die Antworten „Quiet day“ und `NOTHING_NEW` sowie das „You're all set.“ der Einrichtungszusammenfassung. Der Server fügt sie um den Text herum hinzu, und die Prüfung lehnt eine Datei ab, die sie enthält. Texte haben 20 bis 8000 Zeichen.

`node check.mjs` gibt einem geänderten Prompt die nächste Version; `--check` schlägt fehl, wenn `prompts.json` oder `versions.json` veraltet ist. Ein Pull Request, der einen Prompt ändert, führt die Prompt-Evals gegen ein echtes Modell aus (`packages/evals/src/prompts.ts`, der Job `prompts` in `.github/workflows/evals.yml`): Ein ruhiges Briefing beginnt weiterhin mit „Quiet day“, ein leerer Scan antwortet weiterhin mit `NOTHING_NEW`, und das Einrichtungsgespräch beginnt weiterhin mit einer Karte. Sie laufen auch jede Nacht. Von Hand:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Signierung

Ein Casama-Server prüft `manifest.sig`, eine Base64-Ed25519-Signatur über die exakten Bytes von `manifest.json`, mit dem öffentlichen Schlüssel des Katalogs und prüft dann jede JSON-Datei, die er liest, gegen die Hashes im Manifest. So signierst du deinen eigenen Katalog:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` ist ein PKCS8-PEM oder ein Base64-codierter roher 32-Byte-Seed; der öffentliche Schlüssel sind die Base64-codierten rohen 32 Bytes. Bewahre den privaten Schlüssel in den Secrets deiner CI auf, nie im Repository.

## Siehe auch

- [Format für Bot-Vorlagen](/develop/bot-templates)
- [Plugins](/develop/plugins)
- [Mit KI-Agenten entwickeln](/develop/agents): Der Skill `casama-gallery` fügt Einträge für dich hinzu
