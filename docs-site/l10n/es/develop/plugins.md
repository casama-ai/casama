# Plugins

Un plugin le da a un bot habilidades y herramientas nuevas en una sola instalación. Casama lee el formato abierto [Agent Plugins 1.0](https://agent-plugins.org), así que un plugin es una carpeta en GitHub con un `plugin.json` y, opcionalmente, un `mcp.json` (servidores de herramientas) y una carpeta `skills/`. Un plugin escrito para otra app que lee el formato también funciona en Casama.

Las personas instalan un plugin pegando su enlace de GitHub en los ajustes de un bot, en **Plugins**. Ven lo que agrega antes de que se ejecute nada, y Casama instala exactamente el commit que revisaron.

Un plugin también puede llevar bots completos, rutinas, apps y apariencias a un espacio de trabajo: eso es un [paquete](./packs.md), la misma carpeta con una carpeta `com.casama/` agregada.

La forma más rápida de empezar es el ejemplo, [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin): una habilidad de reunión diaria más un pequeño servidor de notas con un secreto.

## Qué contiene un plugin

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

- `$schema` debe ser la dirección 1.0.0 de arriba. Las demás versiones se rechazan.
- `name`: letras minúsculas, dígitos, puntos y guiones, hasta 64 caracteres, empezando y terminando con una letra o un dígito, sin `--` ni `..`. No puede cambiar entre versiones: una actualización con un nombre nuevo se rechaza.
- `version`, `description`, `homepage`, `repository` y `license` son cadenas; `keywords` es una lista de cadenas; `author` solo tiene `name`, `email` y `url`.
- Los demás campos de primer nivel se ignoran, con una advertencia. Pon los ajustes específicos de cada app en `extensions`.

### Habilidades

Cada carpeta directa de `skills/` que contiene un `SKILL.md` es una habilidad, con la estructura abierta de [Agent Skills](https://agentskills.io):

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report.
---

1. Read the notes with `list_notes` and `read_note`...
```

- `name`: letras minúsculas, dígitos, `-` y `_`, hasta 63 caracteres. Usa el nombre de la carpeta.
- `description` es obligatoria; Casama conserva los primeros 300 caracteres. El bot la ve al elegir una habilidad, así que di cuándo usarla.
- Los demás archivos de la habilidad van con ella a la computadora del bot (`~/skills/<name>/`), conservando el bit de ejecución. Hasta 60 archivos, 1 MB cada uno y 5 MB en total, con nombres formados por letras, dígitos, `.`, `_`, `-` y `/`.
- Una habilidad defectuosa se omite con una advertencia; el resto del plugin se instala igual.

### Servidores MCP (mcp.json)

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

Dos tipos de servidor:

| Tipo | Dónde se ejecuta | Campos |
| --- | --- | --- |
| `stdio` | Dentro de la computadora del bot, iniciado por Casama | `command`, `args`, `env`, `cwd` |
| `streamable-http` o `sse` | Tu propio servidor, al que llama Casama | `url`, `headers` |

Reglas para los servidores `stdio`:

- `command` es un programa (`node`, `python3`) o una ruta dentro del plugin que empieza con `./` (`./bin/server`). Sin líneas de shell ni espacios.
- `${PLUGIN_ROOT}` (donde están los archivos del plugin) y `${PLUGIN_DATA}` (una carpeta que sobrevive a las actualizaciones) se rellenan solo en `args`, en los valores de `env` y en `cwd`. El servidor también los recibe como las variables de entorno `PLUGIN_ROOT` y `PLUGIN_DATA`; `env` no puede definir esas dos por su cuenta.
- `cwd` se queda dentro del plugin o de su carpeta de datos. Si no se indica, el servidor se inicia en `PLUGIN_ROOT`.

Reglas para los servidores remotos:

- `url` usa https (http simple solo para `localhost`, `127.x` y `::1`), sin nombre de usuario, contraseña ni `#fragment`.
- Los nombres de los encabezados deben ser válidos y no repetirse.

Un servidor con cualquier otro campo, o que incumple una regla, se omite con una advertencia. Un `mcp.json` defectuoso (no es JSON, tiene otro `$schema`, no tiene `mcpServers` o tiene otro campo de primer nivel) solo desactiva los servidores del plugin; sus habilidades se instalan igual.

## Secretos

El formato no tiene forma de declarar secretos y prohíbe ponerlos en `env` o `headers`. Casama agrega una, con su propia extensión:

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

- `name`: letras mayúsculas, dígitos y `_`, empezando con una letra, hasta 64 caracteres.
- `server`: la clave de un servidor en `mcp.json`.
- Para un servidor `stdio`, `env` indica la variable de entorno en la que va el valor. Para un servidor remoto, `header` indica el encabezado, y `format` (opcional, debe contener `{{value}}`) le da forma.
- `description` se muestra a quien instala (los primeros 300 caracteres). Indica dónde conseguir el valor.
- Un secreto sin un `name` válido, un `server` conocido o el `env` o `header` que necesita su servidor se ignora con una advertencia.

A quien instala se le piden todos los secretos antes de la instalación. Los valores se guardan en la bóveda de Casama, nunca en los ajustes del plugin ni se le muestran al modelo, y se mantienen en las actualizaciones.

## Ajustes

Los valores que no son secretos, como el nombre de una carpeta o una región, son ajustes. Se declaran junto a los secretos, se rellenan con un valor predeterminado, se pueden editar después en la página del plugin (o con `PATCH /v1/plugins/{id}/settings`) y se guardan en los ajustes de la conexión, no en la bóveda:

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

Las reglas son las mismas que para los secretos: `env` para un servidor `stdio`, `header` (y un `format` opcional) para uno remoto. Hasta 20 ajustes; un ajuste no puede compartir el nombre de un secreto, y los valores son una línea de hasta 500 caracteres. Los ajustes se mantienen en las actualizaciones.

## La computadora del bot

Los servidores `stdio` se ejecutan dentro de la computadora Linux aislada del bot, nunca en los servidores de Casama. Escríbelos para este entorno:

- **Ubuntu 24.04** con **Node.js 24**, **Python 3** (con `pip` y `venv`), bash, git, curl, jq y ripgrep, además de Chromium y Playwright. Cualquier otra cosa, inclúyela dentro del plugin.
- Se ejecuta como un usuario sin privilegios (`casama`). La carpeta personal es el único lugar duradero en el que se puede escribir, además de `/tmp`. Tus archivos están en `~/.casama/plugins/<name>/` y tus datos en `~/.casama/plugin-data/<name>/`.
- **No se instala nada por ti.** Casama copia los archivos del plugin; no ejecuta `npm install` ni `pip install`. Empaqueta tu servidor en un solo archivo (para Node, `esbuild --bundle --platform=node`) o haz commit de lo que necesita. `npx` funciona, pero descarga el paquete en el primer inicio, y el servidor tiene **30 segundos** para responder a `initialize`.
- **La red** pasa por un proxy de salida que bloquea las direcciones privadas y de metadatos de la nube. Los servidores locales de un plugin no pueden llegar a redes privadas, por diseño.
- La computadora se duerme tras 5 minutos de inactividad por defecto (las personas pueden elegir 15, 30 o 60), y un servidor inactivo se detiene a los 10 minutos; Casama lo vuelve a iniciar en la siguiente llamada. Guarda el estado en `PLUGIN_DATA`, no en memoria.
- Escribe los registros en stderr. stdout es el canal MCP (un mensaje JSON-RPC por línea).
- Marca como ejecutables en git los archivos ejecutables (`git update-index --chmod=+x bin/server`), o inícialos con `node` o `python3`.

## En la computadora propia de una persona

Cuando quien instala un plugin tiene la app de escritorio de Casama vinculada con **Herramientas locales (MCP)** activado, y esa computadora está en línea, puede elegir ejecutar allí los servidores `stdio` del plugin en lugar de en la computadora del bot (`device_id` en `POST /v1/plugins` o `POST /v1/packs`). Los servidores remotos no se ven afectados. Entonces:

- Casama copia el paquete a `~/.casama/plugins/<name>/` en esa computadora, con los datos en `~/.casama/plugin-data/<name>/`; `${PLUGIN_ROOT}`, `${PLUGIN_DATA}` y las rutas `./` se resuelven allí. Estas carpetas están fuera de las carpetas que la persona compartió con los bots, así que los bots no pueden editar el código.
- Los secretos y los ajustes rellenan el entorno igual que en la computadora del bot. Los comandos se ejecutan en el macOS, Windows o Linux de la persona con lo que tenga instalado, así que indica qué necesita tu servidor.
- Solo las ejecuciones que actúan por esa persona pueden usar las herramientas; en los chats de cualquier otra persona no se ofrecen, y el bot explica por qué. Cuando la computadora está sin conexión, las llamadas lo indican.
- Solo esa persona puede actualizar el plugin o cambiar sus ajustes; cualquiera que administre el bot puede quitarlo, lo que también lo quita de la computadora.
- La página del plugin muestra "Se ejecuta en" con el nombre de la computadora.

## Herramientas y aprobaciones

Casama lista las herramientas de cada servidor al instalar (inicia la computadora del bot para listar las herramientas `stdio`) y de nuevo en cada actualización. El riesgo de cada herramienta viene de sus anotaciones MCP:

| Anotación | Riesgo |
| --- | --- |
| `readOnlyHint: true` | bajo |
| `destructiveHint: true` | alto |
| ninguna de las dos | medio |

El ajuste de autonomía del bot decide qué riesgos necesitan antes la aprobación de alguien (consulta [Autonomía y aprobaciones](/guide/autonomy)), y las personas pueden cambiar el riesgo de cualquier herramienta, como con cualquier conexión. Anota con honestidad: una herramienta de solo lectura que se ejecuta sin preguntar hace que un plugin sea agradable de usar.

## Tarjetas para tus herramientas

El resultado de una herramienta normalmente le llega a la persona a través del bot, como texto. Un plugin puede mostrarlo como una tarjeta: un archivo por herramienta, `com.casama/cards/<tool>.json`, que nombra una tarjeta del catálogo que las apps ya dibujan. No hay widgets nuevos, ni HTML, ni vistas web: la tarjeta se dibuja de forma nativa, con la apariencia de la propia app.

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

- **`format`** es obligatorio y vale `1`. Un formato más reciente se omite, así que una versión anterior de Casama muestra texto.
- **`card`** es un componente del catálogo, y el resto del archivo son sus campos: `Details`, `Checklist`, `Event`, `Agenda`, `Schedule`, `Results`, `MessageList`, `Stats`, `Map`, `PersonPicker`, `MessageDraft`, las tarjetas en vivo (`Weather`, `Quote`, `Watchlist`, `Currency`, `Score`, `Flight`, `Parcel` y las demás; una tarjeta que rellena tu plugin nombra a tu plugin como su fuente y Casama no la actualiza), las tarjetas compuestas (`Recipe`, `Summary`, `Media`, `Comparison`, `Status`, `Timeline` y las demás) o las básicas (`Text`, `Image`, `Video`, …). Los campos son los que acepta la herramienta `ui.show` de un bot (listados en [`packages/agent/src/tools/ui-catalog.ts`](https://github.com/casama-ai/casama/blob/main/packages/agent/src/tools/ui-catalog.ts), la referencia que un bot lee con su herramienta `ui.catalog`). Para un diseño con varios componentes básicos, indica en su lugar `"components": [ … ]` (una lista plana, con uno que tenga `"id": "root"`).
- **Vínculos.** `{{result.path}}` lee el resultado de la herramienta: su `structuredContent` de MCP o, si no, su texto interpretado como JSON. Las rutas son `result.a.b` o `result.items[0].name`. Una cadena que es solo un vínculo conserva el tipo del valor (un número, una lista, `true`), así que `"labels": "{{result.days}}"` le da sus etiquetas a un gráfico. Un vínculo sin valor omite un campo opcional; dentro de otro texto queda vacío.
- **Listas.** En la lista de una tarjeta (`rows`, `items`, `events`, `messages`, `markers`, …), una fila con `"each": "result.items"` se repite una vez por elemento, con `{{item.x}}` y `{{index}}` (desde 0). `"max"` la limita (20 por defecto, 60 como máximo).
- **`when`** (opcional) es una ruta. La tarjeta solo se muestra cuando tiene un valor (que no falte ni esté vacío, ni sea `false` ni una lista vacía); si no, el resultado se queda como texto.
- **Los botones** son los que la tarjeta ya tiene y, como todos los botones de la tarjeta de un bot, envían la respuesta de la persona como un mensaje. Una tarjeta nunca llama a una herramienta, así que las aprobaciones y las reglas se siguen aplicando.

Después de que se ejecuta la herramienta, Casama rellena la tarjeta, la comprueba igual que comprueba el `ui.show` de un bot y la muestra debajo de la respuesta. El bot recibe el resultado simple como antes, más una línea que dice que se mostró como tarjeta, para que no lo repita. Si la tarjeta no se rellena o no pasa la comprobación (falta un campo obligatorio, una hora no está en ISO 8601, hay demasiadas filas), el resultado se queda como texto y el motivo va al registro del servidor. Las apps anteriores al componente de una tarjeta la omiten, así que haz que el bot diga también una línea en texto.

El verificador rechaza una tarjeta cuyo componente no está en el catálogo, un vínculo que no puede rellenar (`{{env.HOME}}`, un `{{` sin cerrar, `{{item.x}}` fuera de una fila `each`) o un campo del tipo incorrecto. Una tarjeta rechazada se omite con una advertencia (el plugin se instala igual), así que `plugin-check --strict` falla con ella; plugin-check también lista qué herramientas tienen tarjetas. Devuelve `structuredContent` desde tus herramientas para que las tarjetas no dependan de la redacción del texto. [`packs/dev-kit`](https://github.com/casama-ai/casama/tree/main/packs/dev-kit) muestra un pull request como una tarjeta Details y una lista de ellos como Results.

## Comprobar tu plugin

`casama-plugin-check` ejecuta las mismas comprobaciones que hace Casama al instalar, y agrega consejos sobre cosas que se instalan bien pero fallarían en la computadora del bot (un archivo que falta, un programa que la imagen no tiene, un script que no es ejecutable, archivos de los que no hiciste commit).

En GitHub, agrégalo al workflow de tu plugin:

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

Falla cuando Casama rechazaría el plugin y (con el `strict: true` predeterminado) cuando omitiría o ignoraría algo. En local (Node 20+):

```sh
npx @casama/plugin-check ../my-plugin
```

Los agentes de código pueden ejecutar la misma comprobación con la herramienta `check_plugin` del [servidor MCP de Casama](/guide/mcp#docs-tools-for-building-on-casama).

Agrega `--json` para obtener el resultado como JSON, y `--strict` para que también falle cuando Casama omitiría o ignoraría algo, como hace la GitHub Action por defecto.

## Publicar e instalar

1. Sube el plugin a un repositorio **público** de GitHub. Puede ser todo el repositorio o una carpeta dentro de él.
2. Comparte el enlace: `https://github.com/you/my-plugin`, o una carpeta o rama con `https://github.com/you/repo/tree/main/plugins/my-plugin`.
3. En Casama, abre los ajustes del bot → **Plugins** → **Agregar un plugin** y pega el enlace. Casama muestra las habilidades, el comando o la dirección de cada servidor, los hosts con los que se comunica, los secretos que necesita y las advertencias, y luego instala ese commit exacto.

**El directorio de plugins:** la hoja **Agregar un plugin** de un bot también lista **Plugins revisados** de la [galería abierta](https://gallery.casama.ai/#plugin). Para listar el tuyo, abre un pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery) con `plugins/<id>/plugin.json` que indique la carpeta del repositorio y el commit exacto que revisar. Quienes lo agregan desde el directorio reciben ese commit; una versión más reciente es otro pull request que cambia `commit`.

Un bot también puede sugerir un plugin en el chat. La tarjeta abre la misma hoja de instalación, así que la persona sigue viendo lo que agrega e ingresa sus secretos.

**Actualizaciones:** sube un commit nuevo. Las personas pulsan **Buscar actualización** en la página del plugin y ven qué cambió (habilidades y servidores agregados, cambiados o quitados, hosts nuevos, secretos nuevos) antes de actualizar. Etiqueta las versiones y mantén `version` al día para que el cambio sea fácil de leer.

**Desinstalar** quita las habilidades, los archivos, los servidores y los secretos del plugin.

### Instalar con la API

Los pasos de la app corresponden a la [API HTTP](/develop/api), que es práctica para probar un plugin desde un script. Primero, la vista previa; la vista previa indica el commit que instalar:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins/preview" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "url": "https://github.com/you/my-plugin"}'
```

La respuesta lista `name`, `version`, `description`, `repo`, `path`, `commit`, `skills`, `servers`, `secrets`, `hosts` y `warnings`. Instala ese commit para un bot, con un valor para cada secreto:

```sh
curl -s -X POST "https://casama.example.com/v1/plugins" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"org_id": "'"$ORG"'", "bot_id": "'"$BOT"'", "url": "https://github.com/you/my-plugin",
       "commit": "<40-character commit from the preview>",
       "secrets": {"NOTES_SIGNATURE": "Ana"}}'
```

| Endpoint | Qué hace |
| --- | --- |
| `GET /v1/plugin-directory` | Los plugins revisados de la galería, cada uno con su commit fijado |
| `POST /v1/plugins/preview` | Lo que agregaría un plugin de una URL de GitHub, en el último commit o en el `commit` que pases |
| `POST /v1/plugins` | Lo instala para un bot, fijado a un commit |
| `GET /v1/plugins?bot_id=...` | Los plugins de un bot, con el estado y las herramientas de cada servidor |
| `GET /v1/plugins/{id}/update` | El último commit y lo que cambiaría |
| `POST /v1/plugins/{id}/update` | Actualiza a un commit (`commit`, más `secrets` para los nuevos) |
| `DELETE /v1/plugins/{id}` | Desinstalar |

## Límites

- Hasta 400 archivos y 10 MB por plugin. Los enlaces simbólicos se omiten.
- Hasta 100 tarjetas, de 64 KB cada una, y 60 componentes en una tarjeta.
- Repositorios públicos de GitHub, o privados cuando el espacio de trabajo tiene un secreto `GITHUB_TOKEN` permitido para `api.github.com`.
- Los plugins se instalan por bot, no para todo un espacio de trabajo (un [paquete](./packs.md) puede configurar varios bots a la vez).
- Los servidores `stdio` se ejecutan en la computadora del bot, o en la computadora propia de quien instala mediante la app de escritorio (consulta [En la computadora propia de una persona](#on-a-person-s-own-computer)). Dos bots con el mismo plugin en una computadora comparten su carpeta, así que la versión que queda es la última instalada o actualizada.

## Relacionado

- [Paquetes](./packs.md): plugins que traen bots, rutinas, apps y apariencias
- [Habilidades](/guide/skills)
- [MCP alojado](/guide/mcp)
- [Computadoras](/guide/computers): el entorno en el que se ejecutan los servidores `stdio`
- [Autonomía y aprobaciones](/guide/autonomy)
- [Conexiones](/guide/connections)
