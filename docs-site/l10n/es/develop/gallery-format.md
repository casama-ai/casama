# Formato del catálogo de la galería

La [galería](https://gallery.casama.ai) es una carpeta de elementos a la que cualquiera puede agregar mediante un pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery). Un verificador convierte las carpetas en unos pocos archivos JSON que leen los servidores de Casama, la app y la galería web. Esta página describe las carpetas, cada campo de `item.json`, las pruebas de habilidades, los kits de inicio y los archivos que escribe el verificador. Cualquier carpeta con la misma estructura es un catálogo válido, así que puedes tener el tuyo.

## Carpetas

Cada elemento es una carpeta con el nombre de su id (letras minúsculas, dígitos y guiones):

| Tipo | Carpeta | Archivos junto a `item.json` | Licencias |
| --- | --- | --- | --- |
| Tema | `themes/<id>/` | `theme.json` | CC0-1.0, CC-BY-4.0 |
| Esquema de color | `schemes/<id>/` | `scheme.json` | CC0-1.0, CC-BY-4.0 |
| Fondo de pantalla | `wallpapers/<id>/` | `wallpaper.json` y su imagen | CC0-1.0, CC-BY-4.0 |
| Habilidad | `skills/<id>/` | `SKILL.md`, los archivos que use y, opcionalmente, `tests.json` | MIT, Apache-2.0 |
| App | `apps/<id>/` | `app.json` y, opcionalmente, `logo.svg` | CC0-1.0 |
| Bot de inicio | `bots/<id>/` | `bot.json` | MIT, Apache-2.0, CC0-1.0 o CC-BY-4.0 |
| Idea de rutina | `routines/<id>/` | `routine.json` | MIT, Apache-2.0, CC0-1.0 o CC-BY-4.0 |
| Plugin | `plugins/<id>/` | `plugin.json` | CC0-1.0 |
| Kit de inicio | `sets/<id>/` | `set.json` | CC0-1.0, CC-BY-4.0 |

Los documentos de cada tipo (`theme.json`, `app.json`, `bot.json` y los demás) se describen en el [README](https://github.com/stackwares/casama-gallery#readme) del catálogo.

### Imágenes de portada

Las habilidades, los bots de inicio, las ideas de rutinas, los plugins y los kits de inicio pueden llevar una portada ilustrada opcional, `cover.webp`, junto a `item.json`. Tiene que ser una imagen WebP real, cuadrada, de 256 a 1024 px de lado y de 80 KB como máximo. La portada es solo de presentación: queda fuera de `files`, `sha256` y `size` del elemento, así que agregarla o cambiarla nunca cambia el hash del elemento ni aparece como actualización. Cuando existe, el registro del índice recibe `cover` (por ejemplo `"sets/founder-kit/cover.webp"`, relativo a la raíz del catálogo), y el servidor le entrega a la app una URL absoluta en la propia dirección del catálogo. La app la muestra en las tarjetas de la galería y en sus selectores.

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

| Campo | Forma | Regla |
| --- | --- | --- |
| `name` | cadena | De 1 a 60 caracteres. |
| `author` | `{ name, url?, handle? }` | `name` hasta 80 caracteres, `url` https. `handle` (`[a-z0-9-]`, hasta 39) agrupa los elementos del autor en una sola página de autor; sin él, los elementos se agrupan por un slug del nombre. |
| `license` | cadena | Una de las licencias del tipo indicadas arriba. |
| `tags` | string[] | Hasta 8, cada una `[a-z0-9-]` de hasta 24 caracteres. |
| `category`, `icon` | cadena | La categoría del catálogo de una habilidad (obligatoria para habilidades) y el nombre de un ícono de Lucide. |
| `featured` | booleano | Se muestra como recomendado. |
| `pick` | cadena | Hasta 140 caracteres: por qué se recomienda. Solo con `featured: true`. |
| `retired` | booleano | Se oculta de las listas; quienes ya lo agregaron lo conservan. |
| `replaced_by` | `{ type, id }` | Para un elemento retirado, qué usar en su lugar. Debe existir. |
| `version` | entero | Empieza en 1. Súbelo cuando el elemento cambie de una forma a la que las personas deban actualizarse. |
| `added` | `YYYY-MM-DD` | **Obligatorio.** El día en que entró a la galería. |
| `updated` | `YYYY-MM-DD` | Opcional. Por defecto, la fecha más reciente del historial de cambios o, si no, `added`. |
| `changelog` | `[{ version, date, note, breaking? }]` | Del más reciente al más antiguo, con versiones descendentes, y la primera igual a `version`. Es obligatorio cuando `version` es mayor que 1. `note` hasta 160 caracteres. `breaking: true` hace que la app pregunte antes de actualizar. |
| `examples` | string[] | De 1 a 3 prompts de hasta 160 caracteres que las personas pueden probar. Habilidades, apps y bots. |
| `access` | objeto | A qué puede acceder el elemento. Habilidades, apps, rutinas, bots y plugins. Ver abajo. |
| `needs` | `{ apps?, skills? }` | Lo que una rutina o un bot necesita primero. Ver abajo. |
| `inputs` | question[] | Hasta 6 preguntas que se hacen al agregar una rutina o un bot. Ver abajo. |
| `remix_of` | `{ type, id }` | El elemento de la galería en el que se basa. Debe existir. |
| `min_app`, `min_server` | `x.y.z` | La versión mínima de la app o del servidor que puede usarlo. Las apps más antiguas lo ocultan; los servidores más antiguos lo omiten. |
| `season` | `{ from: "MM-DD", to: "MM-DD" }` | Se muestra en la fila de temporada entre estos días. Puede pasar del fin de año (`12-01` a `01-06`). |

### access

```json
"access": { "reads": ["email", "calendar"], "writes": ["sends email"], "runs_code": false, "computer": false, "credits": "low" }
```

- `reads` y `writes`: hasta 8 frases simples de 40 caracteres como máximo cada una, escritas para quien lo agrega ("files you share", "creates and edits Word files").
- `runs_code` y `computer`: si ejecuta código y si necesita la computadora del bot. Una habilidad que trae scripts (archivos `.py`, `.sh`, `.js` y similares) siempre recibe ambos, y declarar `false` es un error.
- `credits`: `none`, `low`, `medium` o `high`, una guía aproximada de lo que cuesta una ejecución.

Cuando una actualización amplía `access` (una lectura o escritura nueva, o código donde no lo había), la app muestra la diferencia y pregunta antes de actualizar.

### needs

```json
"needs": { "apps": ["google_calendar"], "skills": ["meeting-notes"] }
```

`apps` son ids de apps de la galería o ids de apps integradas (`gmail`, `google_calendar`, `slack`, `github` y las demás). `skills` son ids de habilidades de la galería. Instalar el elemento también instala las habilidades y guía a la persona para conectar cada app.

### inputs

Preguntas que se hacen al agregar una rutina o un bot. Cada respuesta rellena `{{key}}` en las `instructions_md` de una rutina o en `persona` y `starters` de un bot.

| Campo | Regla |
| --- | --- |
| `key` | `^[a-z][a-z0-9_]{0,31}$`, único. |
| `label` | De 1 a 60 caracteres. |
| `type` | `text`, `choice`, `time` (`HH:MM`, formato de 24 horas) o `timezone` (`Europe/Berlin`, `UTC`). |
| `options` | Solo `choice`: de 2 a 8 opciones de 60 caracteres como máximo. |
| `default` | Obligatorio, de 1 a 120 caracteres y acorde con el tipo. El formulario empieza con este valor, y lo usan los servidores anteriores a los inputs. |
| `help` | Opcional, hasta 120 caracteres. |

Un input `time` llamado `time` también puede definir la programación de una rutina:

```json
"schedule_cron": "{{time.minute}} {{time.hour}} * * 1-5"
```

Cada marcador necesita un input, y cada input tiene que usarse. Las respuestas no pueden contener `{` ni `}`.

## Pruebas de habilidades

La carpeta de una habilidad puede contener `tests.json` con de 1 a 5 casos:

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

`prompt` tiene hasta 500 caracteres, y `expect`, una rúbrica en palabras simples, hasta 300. El archivo forma parte de la habilidad como cualquier otro. En el repositorio de Casama, `node scripts/gallery-skill-tests.mts` ejecuta cada prompt con la habilidad cargada y hace que un modelo compruebe la respuesta con `expect` (necesita `OPENROUTER_API_KEY`; `GALLERY_TEST_MODEL` y `GALLERY_JUDGE_MODEL` eligen los modelos). Escribe `tested.json`:

```json
{ "proofread": { "version": 1, "passed": true, "date": "2026-11-16" } }
```

Una habilidad que pasó las pruebas en su versión actual recibe `tested: { version, date }` en su registro, y la app la muestra como **Revisada**.

## Kits de inicio

`sets/<id>/set.json` agrupa elementos que las personas suelen agregar juntos:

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

`description` hasta 200 caracteres, `icon` un nombre de Lucide, y de 2 a 12 elementos de tipo `app`, `skill`, `routine`, `bot`, `theme`, `scheme`, `wallpaper` o `plugin`. Cada uno debe estar en la galería y no estar retirado. Las `tags` de un kit (en `item.json`) también son sus palabras de coincidencia en la bienvenida: se sugiere un kit cuyas etiquetas comparten palabras con lo que alguien dice que quiere hacer. Dale a cada kit al menos tres etiquetas.

## Listas

`lists/<id>.json` contiene contenido que Casama lee en lugar de su copia integrada (D-372). No es un elemento: no tiene carpeta ni `item.json`, solo un `name`, una `version`, una fecha `updated` y los campos de la lista. Una lista que no se puede leer, o un campo omitido, recurre a la copia integrada, y el texto de la galería se muestra en la app solo en inglés.

| Archivo | Contiene |
| --- | --- |
| `search-words.json` | `words`: palabras adicionales con las que también coincide una búsqueda en la galería, `{ "email": ["mail", "inbox"] }`, hasta 12 por clave. Las leen la app, `gallery.search` de los bots y el servidor MCP. |
| `welcome.json` | `focus`: las opciones del chat de bienvenida por id fijo (`email_calendar`, `work_projects`, `coding`, `research`, `sales`, `errands`, `health`, `other`), cada una con `label`, `intro`, `first_task` (`label`, `placeholder`, `prefix`), hasta 4 `starters` (ids de bots) y 4 `apps`. |
| `starters.json` | Sugerencias para pantallas vacías: `library` (hasta 9 con `id`, `label`, `prompt`, `icon` de Lucide, `hue`), `tasks` y `support` (hasta 6 con `id`, `text`). |
| `app-curation.json` | Campos de presentación solo para apps integradas: `apps` (`id` y, opcionalmente, `name`, `description`, `color`, `featured`), `order` y `starter_apps` (hasta 8 ids para un chat vacío). El inicio de sesión, los permisos y las direcciones de servidor se quedan en el código. |

El verificador las escribe en `lists.json` como registros `{ type: "list", id, name, version, updated, document }`. Los servidores leen `lists.json` solo de la galería principal, nunca de un catálogo agregado.

Los 26 bots de inicio integrados en Casama también están en `bots/` con sus propios ids, y la copia de la galería tiene prioridad sobre la integrada.

## Paquetes

Un paquete se lista como cualquier plugin: una entrada `plugins/<id>/plugin.json` fijada a un commit revisado. Cuando la carpeta en ese commit tiene un `com.casama/pack.json`, el servidor lo muestra en la sección **Paquetes** con lo que contiene (calculado a partir de la carpeta y guardado en caché por commit), y los kits de inicio aparecen en la misma sección. Instalar un paquete del directorio cuenta para el uso y las recompensas de la entrada del plugin. Consulta [Paquetes](/develop/packs) para ver el formato.

## Archivos que escribe el verificador

```sh
node check.mjs          # write the files
node check.mjs --check  # fail when an item is wrong or a file is out of date
```

| Archivo | Contiene |
| --- | --- |
| `index.json` | Temas, esquemas de color, fondos de pantalla y habilidades. |
| `apps.json`, `bots.json`, `routines.json`, `plugins.json`, `sets.json` | Los demás tipos, un archivo cada uno. |
| `lists.json` | Las [listas](#lists). |
| `authors.json` | `{ schema: 1, authors: [{ handle, name, url?, items: [{ type, id }] }] }`. |
| `prompts.json` | Los prompts de avisos y de configuración: `{ schema: 1, items: [{ id, version, text }] }` (consulta [Prompts](#prompts)). |
| `prompts/versions.json` | La versión de cada prompt y el sha256 de su texto; un texto modificado recibe la siguiente versión. |
| `manifest.json` | `{ schema: 1, created, files: { "<file>": "<sha256 hex>" } }` sobre todos los archivos anteriores. `created` es la fecha `updated` más reciente del catálogo. |
| `manifest.sig` | Lo escribe la CI con `node sign.mjs`; nunca se hace commit. |

`index.json` solo contiene los cuatro tipos originales, porque las apps y los servidores anteriores a los demás tipos no pueden leerlos; cada tipo nuevo tiene su propio archivo. Cada archivo de lista es `{ "schema": 1, "items": [...] }`, y cada registro tiene este aspecto:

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

Los campos solo aparecen cuando el elemento los tiene: `category`, `icon`, `description`, `requires` (lo que una apariencia necesita de la app), `changelog`, `pick`, `examples`, `access`, `needs`, `inputs`, `remix_of`, `replaced_by`, `min_app`, `min_server`, `season` y `tested`. `document` es lo que una tarjeta o una instalación necesita sin otra solicitud; para una rutina o un bot con inputs, tiene los valores predeterminados rellenados, y `template` conserva los campos con sus marcadores. `sha256` cubre todos los archivos de la carpeta (ruta ordenada, longitud y bytes), y las instalaciones lo comprueban.

## Agentes de código

`coding-agents.json` es la lista de [agentes de código](/guide/coding-agents) que pueden usar los bots. La escribe Casama; los pull requests externos se rechazan, y el verificador la valida pero nunca la reescribe. Un servidor la lee solo de la galería principal, solo cuando el manifiesto firmado la cubre, y si no, usa su lista integrada. Una entrada que el servidor no puede leer, o una con un `min_server` más reciente que el suyo, se omite y se conserva la entrada integrada con ese id.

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

- `command` tiene una plantilla por cada lugar en `where` (`my_computer`, `bot_computer`). Los únicos marcadores son `{task}`, `{folder}` y `{result_file}`, como palabras completas; el servidor pone sus valores entre comillas. Cada comando de una plantilla empieza con `bin`; se permiten comillas, `;`, `&&`, `||`, `|` y redirecciones como `2>&1`, pero no `$`, las comillas invertidas ni otros marcadores.
- `result`: `json_result`, `marker` (con `{result_file}`), `json_field:<name>`, `stream_json` o `tail`.
- Opcionales: `browser` (`claude` o `codex`, los flags de las herramientas del navegador), `commits_for_agent`, `needs_folder`, `install`, `key_name`, `hint`, `exit_messages`, `min_server`.
- Los agentes que no son Claude Code, Codex, Cursor, Pi ni T3 Code necesitan un Permitir en cada computadora.

## Prompts

`prompts/<id>.md` contiene el texto que siguen los bots para los avisos y la entrevista de configuración (D-374). Un servidor lee `prompts.json` de su catálogo principal cada 15 minutos, nunca de una fuente adicional, y usa la copia integrada para cualquier prompt que falte o no pase su comprobación, así que un pull request revisado cambia lo que hacen todos los bots sin un despliegue.

| Id | Se usa para |
| --- | --- |
| `checkin.brief` | El resumen matutino. |
| `checkin.scan` | Las revisiones de los avisos. |
| `checkin.setup_scan` | Se agrega a la primera revisión después de la configuración. |
| `checkin.reason.connection`, `checkin.reason.event` | Se agrega a una revisión que inició una conexión de app o un cambio en una app. |
| `setup.guide` | La entrevista de configuración. |

Las partes que comprueba el código no están en estos archivos ni pueden estarlo: la frase inicial del resumen ("Write my morning brief for today."), la de la revisión ("Check-in scan."), las respuestas "Quiet day" y `NOTHING_NEW` y el "You're all set." del resumen de configuración. El servidor las agrega alrededor del texto, y el verificador rechaza un archivo que las contenga. Los textos tienen de 20 a 8000 caracteres.

`node check.mjs` da a un prompt modificado su siguiente versión; `--check` falla cuando `prompts.json` o `versions.json` están desactualizados. Un pull request que cambia un prompt ejecuta las evaluaciones de prompts contra un modelo real (`packages/evals/src/prompts.ts`, el job `prompts` en `.github/workflows/evals.yml`): un resumen tranquilo sigue empezando con "Quiet day", una revisión vacía sigue respondiendo `NOTHING_NEW` y la entrevista de configuración sigue abriendo con una tarjeta. También se ejecutan cada noche. A mano:

```sh
OPENROUTER_API_KEY=... node packages/evals/src/run.ts --mode live --subset prompts --min-rate 0.75
```

## Firma

Un servidor de Casama comprueba `manifest.sig`, una firma Ed25519 en base64 sobre los bytes exactos de `manifest.json`, con la clave pública del catálogo, y luego comprueba cada archivo JSON que lee con los hashes del manifiesto. Para firmar tu propio catálogo:

```sh
node sign.mjs --gen-key                          # prints a private key (PEM) and a public key
GALLERY_SIGNING_KEY="$(cat key.pem)" node sign.mjs  # writes manifest.sig
node sign.mjs --verify <base64 public key>        # checks it
```

`GALLERY_SIGNING_KEY` es un PEM PKCS8 o una semilla de 32 bytes sin procesar en base64; la clave pública son los 32 bytes sin procesar en base64. Guarda la clave privada en los secretos de tu CI, nunca en el repositorio.

## Relacionado

- [Formato de plantilla de bot](/develop/bot-templates)
- [Plugins](/develop/plugins)
- [Crear con agentes de IA](/develop/agents): la habilidad `casama-gallery` agrega elementos por ti
