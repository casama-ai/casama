# Paquetes

Un paquete es un [plugin](./plugins.md) que trae más que las habilidades y herramientas de un bot: bots completos, rutinas, apps para conectar, habilidades del espacio de trabajo y apariencias, configurados en una sola instalación. Sigue siendo una carpeta de Agent Plugins 1.0 en GitHub. Las partes adicionales están en una carpeta `com.casama/` que ignoran las demás apps que leen el formato, así que un paquete sigue funcionando como un plugin normal en otros lugares.

Las personas encuentran los paquetes en la sección **Paquetes** de la galería, o pegan un enlace de GitHub en **Galería > Agregar un paquete desde un enlace**. Antes de instalar nada, ven cada bot, habilidad, rutina, app y apariencia, pueden desmarcar lo que no quieran, responder las preguntas del paquete y ver a qué puede acceder. Casama instala exactamente el commit que vieron en la vista previa.

Empieza desde el ejemplo, [`examples/hello-pack`](https://github.com/casama-ai/casama/tree/main/examples/hello-pack), o crea la estructura de uno:

```sh
casama init pack my-kit
npx @casama/plugin-check my-kit --strict
```

## La carpeta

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

| Campo | Qué hace |
|---|---|
| `format`, `version` | Siempre `"casama.pack"` y `1`. Los servidores más antiguos rechazan una versión más reciente en lugar de leerla mal |
| `title` | El nombre que ven las personas, hasta 64 caracteres. Sin él, el `name` del plugin hecho legible (`stand-up-kit` → "Stand up kit"). El `name` del plugin sigue siendo la identidad del paquete para las actualizaciones |
| `icon` | El nombre de un ícono de Lucide para la sección |
| `summary` | Una línea, hasta 160 caracteres |
| `inputs` | Hasta 6 preguntas que se hacen al instalar, en el formato de la galería (`text`, `number`, `time`, `choice`...). `{{key}}` en las personalidades, las sugerencias iniciales, las instrucciones de las rutinas y las programaciones se rellena con la respuesta; una respuesta `time` también da `{{key.hour}}` y `{{key.minute}}` |
| `needs.apps` | Apps integradas o de la galería con las que el paquete funciona mejor; se pide a las personas que las conecten después de instalarlo |
| `includes` | Hasta 12 elementos de la galería que se instalan junto con él (`skill`, `app`, `routine`, `bot`, `theme`, `scheme`, `wallpaper`, `plugin`), u otro plugin por `url` y `commit` |
| `workspace_skills` | Habilidades de `skills/` que van a todo el espacio de trabajo en lugar de a un bot. Una habilidad que ningún bot nombra también va al espacio de trabajo |
| `examples` | Hasta 3 cosas que pedir, mostradas en la sección |

Un marcador sin una pregunta correspondiente hace que se rechace el paquete; una pregunta que nada usa genera una advertencia. Los archivos de tarjetas (`com.casama/cards/`) no se rellenan al instalar: sus vínculos `{{result…}}` se rellenan con el resultado de una herramienta cada vez que se ejecuta ([Tarjetas para tus herramientas](./plugins.md#cards-for-your-tools)).

### Bots

`com.casama/bots/<id>.json` es el formato de bot de la galería más lo que el bot recibe del paquete:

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

- `skills` nombra carpetas de `skills/`, `routines` nombra archivos de `com.casama/routines/` y `tools` nombra servidores de `mcp.json`. Los bots que nombran herramientas reciben los servidores del plugin; cuando ningún bot nombra ninguna, todos los bots del paquete los reciben.
- `autonomy` es `ask_always` o `ask_risky`. Un bot de un paquete nunca empieza siendo totalmente autónomo: `autonomous` se baja a `ask_risky` con una advertencia.
- `rules` solo restringen lo que puede hacer el bot: `ask` (preguntar antes) o `hand_off` (lo hace una persona), por coincidencia de `tool`, `group` o `category` (`send`, `pay`, `delete`, `publish`, `share`, `sign_in`). Las reglas que permiten se omiten. Hasta 20.
- `knowledge` son hasta 5 fuentes que lee el bot: `website` (una dirección `https`, `max_pages` hasta 200, 20 por defecto) o `github` (un repositorio de `github.com`). Se sincronizan a diario, lo que cuesta un poco, así que la vista previa cuenta las páginas.

### Rutinas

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

Una rutina se ejecuta en el bot que la lista o, si no, en el bot que elija la persona o, si no, en el primer bot del paquete. Las rutinas de un paquete que Casama no revisó empiezan desactivadas.

### Apps y apariencias

`com.casama/apps/<id>/app.json` es el formato de app de la galería más un `name`. La app de un paquete se suma a la lista de apps de ese espacio de trabajo como `<pack>.<id>`. Una app no puede usar el nombre de una app integrada o de la galería que se comunica con otro host.

Las apariencias son los archivos de tema, esquema y fondo de pantalla de la galería más un `name`. Se ofrecen en el dispositivo después de instalar; nunca cambian la apariencia de nadie por sí solas.

## A qué puede acceder

La vista previa y `plugin-check` calculan, a partir de los archivos y no de la palabra del autor:

- si ejecuta código, y en las computadoras de cuántos bots;
- cada host con el que se comunican sus servidores, apps y conocimiento;
- los secretos y ajustes que pide;
- cuántas ejecuciones programadas por semana generan sus rutinas, con las respuestas predeterminadas;
- cuántas fuentes de conocimiento y páginas leen sus bots.

Una actualización que llega más lejos (hosts, secretos o servidores nuevos) vuelve a preguntar antes de instalarse.

## Instalar, actualizar, quitar

- **Instalar** crea bots, habilidades, rutinas y conexiones normales. Los bots pasan por los mismos límites y la misma política de modelos que un bot que creas tú. Las habilidades del espacio de trabajo necesitan un administrador; para cualquier otra persona se omiten con una nota. Se aplican las reglas de la galería del espacio de trabajo (**Ajustes > Galería**): un paquete del directorio por su entrada de plugin (`plugin/<id>`), un enlace por su repositorio (`repo/<owner>:<repo>`), un archivo o enlace para compartir por su nombre (`pack/<name>`). Cuando se necesita la aprobación de un administrador, toda la solicitud espera por ella.
- **Actualizar** muestra un diff de cada bot, habilidad, rutina, app, apariencia y servidor. Lo que editaste sigue siendo tuyo a menos que elijas la versión del paquete; lo que la versión más reciente quitó se queda contigo.
- **Quitar** se lleva las herramientas del paquete y los elementos que no cambiaste. Los bots se quedan a menos que pidas que se eliminen, y lo mismo pasa con todo lo que editaste.

## Compartir como paquete

Cualquiera puede convertir bots en un paquete: **Compartir como paquete** en la app, `casama packs export` o `POST /v1/orgs/{id}/packs/export`. Escribe las personalidades de los bots, sus habilidades (con sus archivos), sus rutinas programadas, las apps que usan (por nombre, nunca sus inicios de sesión), sus plugins (por enlace y commit) y, opcionalmente, la apariencia de este dispositivo. Los recuerdos, los chats, los archivos y los secretos nunca se incluyen. Antes de compartir, se analizan todos los archivos en busca de cosas que parezcan claves y de los valores secretos del propio espacio de trabajo.

Un enlace para compartir (`POST /v1/orgs/{id}/packs/share`) funciona durante 30 días para cualquier persona con sesión iniciada, y se puede terminar antes o denunciar.

## Comprobarlo

```sh
npx @casama/plugin-check my-kit --strict
```

Imprime los bots, habilidades, rutinas, apps, apariencias, reglas, preguntas y alcance del paquete, y falla con cualquier cosa que Casama rechazaría. El workflow de GitHub de `casama init` ejecuta la misma comprobación en cada push.

## API

| | |
|---|---|
| `POST /v1/packs/preview` | Lo que trae un paquete: indica `url` (y `commit`), `gallery_id`, `share_token` o `files` |
| `POST /v1/packs` | Instalar: la misma fuente más `skip`, `inputs`, `secrets`, `settings`, `bot_id`, `routines_on`. 201 instalado, 202 esperando a un administrador |
| `GET /v1/packs?org_id=` | Los paquetes instalados, con cada elemento y si lo editaste |
| `GET`/`POST /v1/packs/{id}/update` | La versión más reciente como diff; aplícala con `commit`, `take_theirs`, `confirm_reach` |
| `DELETE /v1/packs/{id}?bots=keep\|delete` | Quitar |
| `POST /v1/orgs/{id}/packs/export`, `.../share` | Compartir como paquete |
| `GET`/`DELETE /v1/pack-shares/{token}` | La vista previa de un enlace para compartir; terminarlo |
| `GET /v1/gallery/packs` | La sección Paquetes |

También: `casama packs preview|install|list|update|remove|export` en la [CLI](./cli.md), `client.packs` en el [cliente de TypeScript](./typescript.md), `client.packs` en el [SDK de Dart](./sdk.md), y `list_packs`, `preview_pack` e `install_pack` por MCP.

## Límites

5 bots, 30 habilidades, 20 rutinas, 12 apps, 12 apariencias, 12 inclusiones, 6 preguntas, 20 reglas y 5 fuentes de conocimiento por bot; los límites de los plugins (400 archivos, 10 MB) se aplican a toda la carpeta.
