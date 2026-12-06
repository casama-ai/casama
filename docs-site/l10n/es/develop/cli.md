# CLI

`casama` es el cliente de línea de comandos de Casama. Se comunica con cualquier servidor de Casama: inicia sesión, administra espacios de trabajo y sus personas, claves de modelos y bots, chatea con un bot y míralo trabajar, lee y administra conversaciones, aprobaciones, rutinas, tareas, seguimientos, memoria, habilidades, plugins, apps, secretos, conocimiento, canales, proyectos, la Biblioteca y la facturación, accede a la computadora de un bot, mueve rutinas y habilidades como archivos y ejecuta tu propio servidor. Todos los comandos pueden imprimir JSON para scripts.

## Instalar

### Homebrew (macOS y Linux)

```sh
brew install stackwares/tap/casama
```

### Binarios de las versiones

Cada versión de la CLI en [GitHub](https://github.com/casama-ai/casama-releases/releases) (con la etiqueta `cli-v<version>`) tiene un binario nativo para cada plataforma, con un archivo de suma de comprobación SHA-256 al lado:

| Plataforma | Archivo |
| --- | --- |
| macOS, Apple silicon | `casama-<version>-darwin-arm64.tar.gz` |
| macOS, Intel | `casama-<version>-darwin-x64.tar.gz` |
| Linux, x64 | `casama-<version>-linux-x64.tar.gz` |
| Linux, ARM64 | `casama-<version>-linux-arm64.tar.gz` |
| Windows, x64 | `casama-<version>-windows-x64.zip` |

```sh
v=0.1.5
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz"
curl -LO "https://casama.ai/get/cli/$v/casama-$v-linux-x64.tar.gz.sha256"
shasum -a 256 -c "casama-$v-linux-x64.tar.gz.sha256"
tar xzf "casama-$v-linux-x64.tar.gz"
sudo mv casama /usr/local/bin/
casama --version
```

El binario es autónomo: no necesita el runtime de Dart.

### Desde el código fuente

Con el [SDK de Dart](https://dart.dev/get-dart) 3.13 o posterior y un clon del repositorio:

```sh
cd dart && dart pub get && cd cli
dart compile exe bin/casama.dart -o casama
```

## Conectar e iniciar sesión

La CLI se comunica con Casama Cloud (`https://api.casama.ai`) hasta que la apuntes a otro lugar. Para tu propio servidor, guarda su dirección una vez y luego inicia sesión:

```sh
casama config --api-url https://casama.example.com
casama login --email ana@example.com
```

`login` te pide la contraseña (o lee `CASAMA_PASSWORD`). Si tu cuenta tiene inicio de sesión en dos pasos, te pide el código de tu app de autenticación (o acepta `--code` o `CASAMA_2FA_CODE`). Con `--magic-link`, te envía por correo un código de un solo uso y te pide que lo escribas, en lugar de usar una contraseña. En un script, inicia sesión con un código en dos ejecuciones: `casama login -e <email> --magic-link </dev/null` envía el correo y se detiene (no hay código en su entrada), y luego `casama login -e <email> --magic-code <code>` inicia sesión sin enviar otro.

La mayoría de los comandos trabajan en un espacio de trabajo. Define uno predeterminado para no tener que pasar `--org` cada vez:

```sh
casama org list
casama org use acme
```

### Dónde se guardan los ajustes

| Archivo | Qué contiene |
| --- | --- |
| `~/.config/casama/config.json` | La `api_url` guardada y la `org` predeterminada |
| `~/.config/casama/session.json` | Tu sesión (tokens de acceso y de actualización), que solo tú puedes leer |

En Windows, la carpeta es `%APPDATA%\casama`. Define `CASAMA_CONFIG_DIR` para usar otra carpeta, por ejemplo una por servidor. La CLI actualiza la sesión por sí sola; `casama logout` la elimina.

La dirección de la API se toma, en este orden, de: `--api`, `CASAMA_API_URL`, la `api_url` guardada y, por último, `https://api.casama.ai` (Casama Cloud). `casama config` muestra la que está en uso.

## Opciones globales

| Opción | Significado |
| --- | --- |
| `--api <url>` | URL base de la API para este comando |
| `--json` | Imprimir JSON en lugar de texto (consulta [Scripts](#scripting-with-json)) |
| `--version` | Imprimir la versión de la CLI |
| `-h`, `--help` | Ayuda de cualquier comando, también `casama help <command>` |

Pon las opciones globales antes del comando: `casama --json bot list`.

Muchos comandos aceptan `--org` (`-o`): el slug o el id de un espacio de trabajo. Sin esta opción, usan el predeterminado de `casama org use`. Los bots se pueden indicar por id o por nombre (sin distinguir mayúsculas y minúsculas).

Los comandos que eliminan, revocan, restablecen o gastan dinero solo dicen lo que harían, a menos que pases `--yes` (`-y`). Con `--json` imprimen `{"would": ..., "confirm": "--yes"}`. Las opciones de texto largo (`--persona`, `--instructions`, `--notes` y similares) aceptan `@file` para leer el texto de un archivo.

## Comandos

### Cuenta e inicio de sesión

| Comando | Qué hace |
| --- | --- |
| `casama config [--api-url <url>]` | Muestra la dirección de la API y la carpeta de configuración; con `--api-url`, guarda la dirección |
| `casama signup --email <email> [--password <pw>]` | Crea una cuenta. Si el servidor envía un correo de confirmación, confírmalo y luego inicia sesión. |
| `casama login --email <email> [--password <pw>] [--code <code>] [--magic-link] [--magic-code <code>]` | Inicia sesión. `-e` es la forma corta de `--email`. `--code` es el código del inicio de sesión en dos pasos; `--magic-code` es el código de un solo uso enviado por correo. |
| `casama logout` | Olvida la sesión guardada |
| `casama whoami` | Tu correo y tus espacios de trabajo, con tu rol en cada uno |
| `casama pair` | Muestra un código QR que inicia sesión en un teléfono con tu cuenta, en el servidor al que apunta esta CLI. Funciona una sola vez, durante cinco minutos. No lo compartas: quien lo escanee inicia sesión como tú. |
| `casama account export [-o <file.zip>]` | Descarga todo lo que puedes ver como un ZIP de archivos JSON (`casama-export-<date>.zip` por defecto) |
| `casama account delete [--confirm <email>]` | Elimina tu cuenta y los espacios de trabajo de los que eres el único propietario, después de un período de gracia. Te pide escribir tu correo a menos que pases `--confirm`. |

`--email` también puede venir de `CASAMA_EMAIL`, y `--password` de `CASAMA_PASSWORD`.

`pair` funciona con cualquier servidor, Casama Cloud incluido. Si el servidor solo responde en tu propia computadora o red, `pair` te lo dice: un teléfono en otro lugar necesita primero el [acceso remoto](#self-hosting-selfhost) (`casama selfhost remote on`).

### Espacios de trabajo: `org` e `invite`

| Comando | Qué hace |
| --- | --- |
| `casama org list` | Tus espacios de trabajo: slug, nombre y rol |
| `casama org create <name> [--slug <slug>]` | Crea un espacio de trabajo; tú pasas a ser su propietario |
| `casama org use <slug or id>` | Define el espacio de trabajo predeterminado para los demás comandos |
| `casama org invite <email> [--org <slug>] [--role member\|admin]` | Invita a alguien al espacio de trabajo predeterminado, o al de `--org` (el rol es `member` por defecto) |
| `casama invite accept <token>` | Únete a un espacio de trabajo con un token de invitación |
| `casama org members` | Las personas del espacio de trabajo y sus roles |
| `casama org invites` | Invitaciones por correo pendientes |
| `casama org invite-resend <invite id>` | Vuelve a enviar el correo de una invitación pendiente |
| `casama org invite-revoke <invite id> [--yes]` | Cancela una invitación pendiente |
| `casama org invite-batch <file> [--role member\|admin]` | Invita a muchas personas desde un archivo de direcciones de correo |
| `casama org invite-links` | Enlaces de invitación con los que las personas pueden unirse |
| `casama org invite-link-create [--role member\|admin] [--expires-in-days <n>] [--max-uses <n>] [--[no-]requires-approval]` | Crea un enlace de invitación |
| `casama org invite-link-delete <link id> [--yes]` | Desactiva un enlace de invitación |
| `casama org requests` | Personas que esperan unirse con un enlace que necesita aprobación |
| `casama org request <request id> approve\|deny` | Aprueba o rechaza una solicitud para unirse |
| `casama org rename <new name>` | Cambia el nombre del espacio de trabajo |
| `casama org settings [key=value ...]` | Muestra los ajustes del espacio de trabajo, o cambia algunos |
| `casama org mcp-keys` | Claves que usan otras herramientas para llegar al espacio de trabajo por MCP |
| `casama org mcp-key-create <name>` | Crea una clave MCP. La clave se muestra una sola vez. |
| `casama org mcp-key-delete <key id> [--yes]` | Revoca una clave MCP; las herramientas que la usan dejan de funcionar |
| `casama org git-sync` | Muestra la sincronización con Git de los archivos del espacio de trabajo |
| `casama org git-sync-set <repo> [--branch <b>] [--path <p>] [--[no-]enabled]` | Define o cambia el repositorio de Git con el que se sincronizan los archivos del espacio de trabajo |
| `casama org git-sync-run` | Sincroniza con Git ahora |
| `casama org git-sync-off [--yes]` | Elimina la configuración de sincronización con Git |
| `casama org encryption` | Muestra el estado del cifrado del espacio de trabajo. Los cambios de clave solo se hacen por la API. |

Todos los comandos `org`, salvo `list`, `create` y `use`, aceptan `--org`. Cuando el servidor no tiene proveedor de correo, `org invite` imprime la línea `casama invite accept <token>` para que se la envíes tú a la persona.

### Claves de modelos: `credential`

Las claves de modelos se guardan en la bóveda del servidor y no se vuelven a mostrar. `key` es un alias de `credential`.

| Comando | Qué hace |
| --- | --- |
| `casama credential add --provider <id> [--label <name>] [--key <key>] [--base-url <url>]` | Agrega una clave. Te la pide (o lee `CASAMA_MODEL_KEY`) cuando falta `--key`. `--label` es `Default` por defecto. |
| `casama credential list` | Claves del espacio de trabajo: id, proveedor, etiqueta, últimos 4 caracteres y estado de la prueba. Un plan de ChatGPT muestra en su lugar su cuenta y su estado. |
| `casama credential test <id> [--model <model>]` | Comprueba una clave con una llamada de un token. Termina con código 1 si falla. |
| `casama credential chatgpt [--reconnect <id>] [--no-browser]` | Conecta tu plan de ChatGPT en el navegador para que tus bots funcionen con él en lugar de con una clave de API. Solo tú puedes usar el plan. `--no-browser` solo imprime el enlace. |
| `casama credential remove <id>` | Elimina una clave (antes se revoca un inicio de sesión de ChatGPT) |

`add`, `list` y `chatgpt` aceptan `--org`. `--provider` es uno de: `openai`, `anthropic`, `google`, `xai`, `openrouter`, `openai_compatible`, `brave_search`, `tavily`, `parallel`, `serper`, `chatgpt`, `treg`, `google_maps`, `mapbox`. Para `openai_compatible`, pasa `--base-url` (por ejemplo `http://localhost:11434/v1`); la clave es opcional. Conecta `chatgpt` con `credential chatgpt`, no con `credential add`.

```sh
casama credential add --provider openrouter --label Main
casama credential test 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b
```

### Bots: `bot`

| Comando | Qué hace |
| --- | --- |
| `casama bot list` | Los bots que puedes usar: id, nombre, estado, modelo principal y visibilidad |
| `casama bot create <name> --credential <id> [options]` | Crea un bot |
| `casama bot show <bot>` | El modelo, la autonomía, el presupuesto, la visibilidad y la personalidad de un bot |
| `casama bot export <bot> [--out <file>] [--memories]` | El bot como un archivo para compartir. No tiene claves, y solo incluye los recuerdos con `--memories`. Lo imprime a menos que se indique `--out`. |
| `casama bot import <file> --credential <id> [--model <model>] [--no-memories] [--no-routines]` | Crea un bot a partir de un archivo hecho con `bot export`. Los recuerdos y las rutinas vienen incluidos a menos que los desactives. |
| `casama bot share <bot> [--memories] [--expires-in-days <n>]` | Crea un enlace que permite a otra persona agregar una copia del bot. Funciona 30 días por defecto (de 1 a 365). |
| `casama bot checkins <bot> [--on\|--off] [--brief-time HH:MM] [--every <hours>] [--daily-cap <usd>]` | Muestra los avisos proactivos del bot, o los cambia: la hora del resumen diario, cada cuánto revisar (de 1 a 24 horas) y lo máximo que puede gastar por día (hasta 100) |
| `casama bot starters <bot>` | Los primeros mensajes sugeridos para el chat vacío del bot |

Opciones de `bot create`:

| Opción | Significado |
| --- | --- |
| `-k`, `--credential <id>` | La clave de modelo para los modelos del bot (obligatoria) |
| `-m`, `--model <model>` | Modelo principal. Por defecto, el predeterminado del servidor para el proveedor de la clave o, si no hay ninguno (un plan de ChatGPT, un endpoint personalizado), el primer modelo que lista la clave. |
| `--fallback <model>` | Un modelo de respaldo con la misma clave; repítelo para agregar más, en orden |
| `--cheap-model <model>` | Un modelo más barato para resúmenes, memoria y avisos. Sin él, los resúmenes y la memoria usan el modelo pequeño del proveedor (con el principal como respaldo) y los avisos usan el principal. |
| `--persona <text>` | Instrucciones, o `@file.md` para leerlas de un archivo |
| `--autonomy <level>` | `ask_always`, `ask_risky` (predeterminado) o `autonomous` |
| `--private` | Solo tú puedes ver y usar el bot |
| `--run-budget <usd>` | Lo máximo que puede gastar una sola ejecución |
| `--daily-budget <usd>` | Lo máximo que puede gastar el bot en un día |

```sh
casama bot create "Invoicer" --credential 3f2a9c1e-7b6d-4e5f-8a9b-0c1d2e3f4a5b \
  --persona @invoicer.md --daily-budget 2
```

### Chat: `chat`

```sh
casama chat <bot> [message] [--conversation <id>]
```

Con un mensaje, `chat` lo envía, muestra la ejecución en streaming y termina. Sin mensaje, inicia un chat interactivo; una línea vacía, `/exit` o `/quit` lo terminan. Cada llamada inicia una conversación nueva e imprime su id; pasa `-c <id>` (`--conversation`) para continuar una.

La respuesta va a stdout. Los pasos de herramientas (`→ tool`, `✓ result`, `✗ error`), los recuerdos, las habilidades y el resumen de costos van a stderr, así que puedes canalizar solo la respuesta:

```sh
casama chat Invoicer "List overdue invoices as CSV" > overdue.csv
```

En una terminal, pulsa Ctrl+C una vez para cancelar la ejecución y dos veces para salir. (En Windows, Ctrl+C cierra la CLI sin cancelar la ejecución; usa `casama runs cancel`.)

### Conversaciones: `chats`

| Comando | Qué hace |
| --- | --- |
| `casama chats list <bot>` | Las conversaciones de un bot, de la más reciente a la más antigua |
| `casama chats show <conversation id> [--limit <n>]` | Imprime una conversación: quién, cuándo y qué se dijo. `-n` es la forma corta de `--limit`: solo los últimos `n` mensajes. |
| `casama chats export <conversation id> [--format markdown\|json] [--out <file>]` | Descarga una conversación (Markdown por defecto). La imprime a menos que se indique `--out`. |
| `casama chats rename <conversation id> <title>` | Da un título nuevo a una conversación |
| `casama chats share <conversation id> [--stop]` | Crea un enlace público de solo lectura; `--stop` hace que el enlace deje de funcionar |
| `casama chats message-edit <conversation id> <message id> <text \| @file>` | Edita un mensaje enviado. La conversación se bifurca en ese punto y el bot vuelve a responder. |
| `casama chats branch <conversation id> --from <message id>` | Cambia a la rama que contiene un mensaje (creada al editar un mensaje) |
| `casama chats message-delete <conversation id> <message id> --yes` | Elimina un mensaje |
| `casama chats delete <conversation id> --yes` | Elimina una conversación |
| `casama chats clear <bot> --yes` | Elimina todas las conversaciones de un bot |

`list` y `clear` aceptan `--org`.

```sh
casama chats list Invoicer
casama chats export 8d1e... --out invoices.md
```

### Ejecuciones: `runs`

| Comando | Qué hace |
| --- | --- |
| `casama runs watch <run id> [--after <seq>]` | Muestra en streaming los eventos de una ejecución hasta que termina, a partir de `seq` (0 por defecto) |
| `casama runs cancel <run id>` | Cancela una ejecución y las ejecuciones de ayudantes que inició |
| `casama runs show <run id>` | Una ejecución: estado, bot, tiempos y costo |
| `casama runs usage <run id>` | Lo que usó una ejecución y lo que costó |

`runs watch` se pone al día con los eventos que te perdiste, luego sigue en vivo y se reconecta solo si la conexión se cae.

### Aprobaciones: `approvals`

| Comando | Qué hace |
| --- | --- |
| `casama approvals list [--status pending\|approved\|denied\|expired]` | Las aprobaciones que piden los bots (`pending` por defecto) |
| `casama approvals approve <approval id> [--always]` | Permite lo que un bot pide hacer; `--always` también permite esa herramienta de ahora en adelante |
| `casama approvals deny <approval id>` | La rechaza |

### Rutinas: `routines`

| Comando | Qué hace |
| --- | --- |
| `casama routines list [--bot <bot>]` | Las rutinas del espacio de trabajo, o las de un bot |
| `casama routines show <routine id>` | Una rutina: programación, estado e instrucciones |
| `casama routines create <bot> --name <name> --schedule <cron> --instructions <text\|@file> [options]` | Crea una rutina para un bot |
| `casama routines edit <routine id> [options]` | Cambia una rutina. Solo cambian las opciones que pases. |
| `casama routines run <routine id> [--watch]` | Ejecuta una rutina ahora; `-w` muestra la ejecución en streaming hasta que termina |
| `casama routines delete <routine id> --yes` | Elimina una rutina |

Opciones de `routines create` y `routines edit`:

| Opción | Significado |
| --- | --- |
| `--name <name>` | Nombre de la rutina |
| `--schedule <cron>` | Programación cron, como `"0 9 * * 1-5"` (días laborables a las 9) |
| `--at <time>` | En su lugar, ejecutar una sola vez a esta hora, como `2026-12-31T09:00:00Z` |
| `--instructions <text>` | Lo que debe hacer el bot, o `@file` |
| `--timezone <zone>` | Zona IANA, como `Europe/Berlin` |
| `--ends-at <date>` | Detenerse después de esta fecha |
| `--max-runs <n>` | Detenerse después de esta cantidad de ejecuciones |
| `--notify`, `--no-notify` | Avisarte cuando termine |
| `--enable`, `--disable` | Solo `edit`: activar o desactivar la rutina |

```sh
casama routines create Invoicer --name "Overdue check" --schedule "0 9 * * 1-5" \
  --instructions @overdue.md --timezone Europe/Berlin
```

### Tareas: `tasks`

| Comando | Qué hace |
| --- | --- |
| `casama tasks list [--status <status>] [--bot <bot>] [--all]` | Las tareas del espacio de trabajo. Las tareas hechas se ocultan a menos que pases `--all`. `-s` es la forma corta de `--status`. |
| `casama tasks add <title> [options]` | Agrega una tarea |
| `casama tasks edit <id> [options]` | Cambia una tarea. Solo cambian las opciones que pases. |
| `casama tasks done <id>` | Marca una tarea como hecha |
| `casama tasks comment <id> <text>` | Agrega un comentario |
| `casama tasks comments <id>` | Muestra los comentarios de una tarea |
| `casama tasks delete <id> --yes` | Elimina una tarea y sus comentarios |

Opciones de `tasks add` y `tasks edit`:

| Opción | Significado |
| --- | --- |
| `--title <title>` | Solo `edit`: título nuevo |
| `--bot <bot>` | Asignar la tarea a este bot (nombre o id) |
| `--due <date>` | Fecha límite, como `2026-12-01` |
| `--notes <text>` | Detalles, o `@file` |
| `--status <status>` | `todo` (predeterminado para `add`), `in_progress`, `in_review`, `blocked` o `done` |
| `--priority <level>` | `urgent`, `high`, `medium`, `low` o `none` |
| `--label <label>` | Solo `add`: una etiqueta; repítela para agregar más |
| `--done` | Solo `edit`: marcarla como hecha |

### Seguimientos: `watchers`

Un seguimiento revisa una página y despierta a un bot cuando cambia.

| Comando | Qué hace |
| --- | --- |
| `casama watchers list <bot>` | Los seguimientos de un bot |
| `casama watchers add <bot> <url> [options]` | Sigue una página |
| `casama watchers edit <id> --pause\|--resume` | Deja de revisar por ahora, o vuelve a empezar |
| `casama watchers delete <id> --yes` | Detiene y elimina un seguimiento |

Opciones de `watchers add`:

| Opción | Significado |
| --- | --- |
| `--name <name>` | Un nombre para el seguimiento (por defecto: la dirección) |
| `--anchor <text>` | Comparar a partir de este texto (una etiqueta justo antes de la parte que importa) |
| `--chars <n>` | Cuántos caracteres después del ancla comparar |
| `--condition <words>` | Qué cuenta como un cambio que merece despertar al bot, en palabras |
| `--every <minutes>` | Revisar cada esta cantidad de minutos |
| `--where server\|mine` | `server` lee páginas públicas; `mine` lee páginas con sesión iniciada en tu propio navegador |

```sh
casama watchers add Shopper https://example.com/shoes --condition "price drops" --every 60
```

### Memoria: `memory`

| Comando | Qué hace |
| --- | --- |
| `casama memory list <bot> [--search <words>]` | Los recuerdos de un bot, primero los fijados (marcados con `*`). `-s` es la forma corta de `--search`. |
| `casama memory edit <bot> <memory id> [--content <text\|@file>] [--pin\|--unpin]` | Cambia el texto de un recuerdo o fíjalo para que se recuerde siempre |
| `casama memory delete <bot> <memory id> --yes` | Hace que un bot olvide un recuerdo |
| `casama memory import <bot> <file or -> [--dry-run]` | Guarda recuerdos a partir de la respuesta que otro asistente dio a `import-prompt`; `-` lee la entrada estándar. `--dry-run` muestra lo que se guardaría y no guarda nada. |
| `casama memory import-prompt` | Imprime un prompt para pegar en otro asistente (ChatGPT, Claude) para que liste lo que sabe de ti |

### Uso: `usage`

| Comando | Qué hace |
| --- | --- |
| `casama usage [--period day\|month]` | Costo y tokens por bot desde el inicio del día o del mes (`month` por defecto). El tiempo de computadora en el que no se ejecutó ningún bot aparece en su propia línea. |

### Computadoras: `computer`

Todos los comandos `computer`, salvo `status`, actúan sobre una computadora: `--computer <id>` (`-c`), o la computadora del equipo del espacio de trabajo si lo omites. Todos aceptan `--org`.

| Comando | Qué hace |
| --- | --- |
| `casama computer status` | Las computadoras del espacio de trabajo: id, nombre, estado, perfil y última actividad |
| `casama computer start` | Inicia la computadora, o la despierta |
| `casama computer stop` | Guarda sus archivos en el almacenamiento y la pone a dormir |
| `casama computer shell` | Abre una terminal interactiva en ella; escribe `exit` para salir |
| `casama computer files ls [path]` | Lista una carpeta |
| `casama computer files get <path> [-O <local file>]` | Descarga un archivo a stdout, o a un archivo con `-O` (`--output`) |
| `casama computer files put <local file> <path>` | Sube un archivo |
| `casama computer files rm <path>` | Elimina un archivo |
| `casama computer checkpoints` | Puntos para deshacer, del más reciente al más antiguo |
| `casama computer restore <checkpoint id>` | Vuelve a un punto de control. Esto reemplaza los archivos de la computadora. |
| `casama computer checkpoint [--label <name>]` | Crea ahora un punto para deshacer (etiqueta predeterminada `Saved from the CLI`) |
| `casama computer restart` | La pone a dormir y la vuelve a iniciar. Los archivos se conservan. |
| `casama computer reset [--erase] [--no-checkpoint] [--yes]` | Restablece el sistema a uno limpio y conserva tus archivos. `--erase` también vacía la carpeta personal, como una computadora nueva. Antes se guarda un punto de restauración, salvo con `--no-checkpoint`. |
| `casama computer update [--force] [--yes]` | Reinicia ahora con el sistema más reciente. Los archivos se conservan; las ventanas y los programas abiertos se cierran. `--force` reinicia incluso mientras se ejecuta un comando. |
| `casama computer processes` | Los programas que se ejecutan en la computadora |
| `casama computer kill <pid>` | Detiene un programa por su PID (consulta `processes`) |
| `casama computer screenshot [-O <file>]` | Guarda una imagen de la pantalla (`screenshot.png` por defecto) |
| `casama computer vitals` | Uso de CPU, memoria y disco en este momento |
| `casama computer storage` | Espacio en disco usado, por categoría |
| `casama computer storage-clean [--yes]` | Libera espacio eliminando cachés y archivos temporales (nunca `~/workspace`) |
| `casama computer history` | Lo que le pasó a la computadora, de lo más reciente a lo más antiguo |
| `casama computer usage` | Tiempo y costo de computadora este mes |

```sh
casama computer files put ./report.csv data/report.csv
casama computer files get data/summary.md -O summary.md
```

Consulta [Computadoras](/guide/computers) para saber qué es la computadora de un bot.

### Habilidades: `skills`

| Comando | Qué hace |
| --- | --- |
| `casama skills catalog [query]` | Habilidades que puedes instalar; agrega palabras para buscar |
| `casama skills install <catalog id \| github url> [--bot <bot>] [--gallery] [--yes]` | Instala una habilidad del catálogo, o una habilidad desde una URL de GitHub. `--bot` la instala solo para un bot; `--gallery` indica que el id es un id de la galería. Una habilidad de GitHub muestra primero una vista previa; `--yes` la instala. |
| `casama skills stats <skill id>` | Con qué frecuencia se usa una habilidad y con qué frecuencia funciona |
| `casama skills update <skill id> [--yes]` | Muestra la actualización pendiente de una habilidad; `--yes` la aplica |

### Plugins: `plugins`

Los plugins ponen en un bot habilidades y herramientas de un repositorio de Git. Consulta [Plugins](/develop/plugins).

| Comando | Qué hace |
| --- | --- |
| `casama plugins list --bot <bot>` | Los plugins instalados en un bot |
| `casama plugins preview <git url> [--commit <sha>]` | Lo que instalaría un plugin y a qué puede acceder |
| `casama plugins install <git url> --bot <bot> [--commit <sha>] [--secret NAME=VALUE] [--setting NAME=VALUE] [--device <id>] [--yes]` | Instala un plugin. Primero muestra la vista previa; `--yes` lo instala. Un `--secret NAME` sin valor te pide el valor. `--device` lo ejecuta en tu propia computadora. |
| `casama plugins update <plugin id> [--secret NAME=VALUE] [--setting NAME=VALUE] [--yes]` | Muestra lo que cambia una actualización; `--yes` la aplica |
| `casama plugins settings <plugin id> key=value...` | Cambia los ajustes de un plugin |
| `casama plugins remove <plugin id> --yes` | Quita un plugin de su bot |

### Apps: `apps`

| Comando | Qué hace |
| --- | --- |
| `casama apps list [--connected]` | Las apps que puedes conectar (Slack, GitHub, ...) y cuáles están conectadas; `--connected` muestra solo tus conexiones, con sus ids |
| `casama apps connect <app id> [--method oauth\|api_key\|none\|managed] [--api-key <key>] [--no-wait] [--no-browser]` | Conecta una app. El inicio de sesión se abre en tu navegador y el comando lo espera hasta 3 minutos. El método predeterminado es el mejor que ofrece la app; sin `--api-key`, te la pide. |
| `casama apps test <connection id \| app id \| name>` | Comprueba que una conexión funciona y lista sus herramientas |
| `casama apps edit <connection> --risk <tool>=low\|medium\|high` | Cambia el riesgo de una herramienta, para que los bots pregunten antes; repite `--risk` para agregar más |
| `casama apps remove <connection> --yes` | Desconecta una app |

### Secretos: `secrets`

Los secretos son claves de API y contraseñas que pueden usar los bots. La CLI nunca muestra sus valores.

| Comando | Qué hace |
| --- | --- |
| `casama secrets list` | Los nombres de los secretos y dónde se pueden usar |
| `casama secrets add <name> --host <host> [--bot <bot>] [--kind value\|totp] [--value <secret>]` | Guarda un secreto. `--host` es un host al que se puede enviar; repítelo para agregar más. `--bot` lo limita a un bot (por defecto: todos); repítelo para agregar más. `--kind totp` guarda una semilla de dos pasos. Sin `--value`, te lo pide, y no se muestra nada en pantalla. |
| `casama secrets remove <id \| name> --yes` | Elimina un secreto |
| `casama secrets requests [--all]` | Los secretos que te piden los bots; `--all` incluye las solicitudes respondidas y caducadas |
| `casama secrets fulfill <request id> [--value <secret>]` | Da a un bot el secreto que pidió. Sin `--value`, te lo pide. |
| `casama secrets decline <request id>` | Le dice que no a un bot |

### Conocimiento: `knowledge`

Las fuentes de conocimiento son sitios web, repositorios y archivos en los que pueden buscar los bots.

| Comando | Qué hace |
| --- | --- |
| `casama knowledge list [--bot <bot>]` | Las fuentes de conocimiento del espacio de trabajo, o las de un bot |
| `casama knowledge add <name> (--url <url> \| --repo <url> \| --file <file> \| --integration <id> --documents <json>) [options]` | Agrega una fuente |
| `casama knowledge sync <id>` | Vuelve a leer una fuente ahora |
| `casama knowledge remove <id> --yes` | Elimina una fuente y lo que se leyó de ella |

Opciones de `knowledge add`:

| Opción | Significado |
| --- | --- |
| `-b`, `--bot <bot>` | Dar la fuente a un solo bot (por defecto: todo el espacio de trabajo) |
| `--url <url>` | Un sitio web para leer |
| `--max-pages <n>` | Páginas que leer del sitio web |
| `--repo <url>` | La URL de un repositorio de GitHub |
| `--sync-every-hours <n>` | Volver a leer el repositorio con esta frecuencia |
| `-f`, `--file <file>` | Un archivo para subir; repítelo para agregar más |
| `--integration <id>` | El id de una conexión de la que leer, usado con `--documents` |
| `--documents <json>` | Una lista JSON de `{tool, args, title}`, o `@file` |

### Canales: `channels`

Los canales son los lugares donde se puede contactar a un bot.

| Comando | Qué hace |
| --- | --- |
| `casama channels list --bot <bot>` | Los canales de un bot |
| `casama channels add <kind> <name> --bot <bot> [--config key=value] [--secret key=value] [--allow <sender>]` | Agrega un canal. `<kind>` es `telegram`, `email`, `sms`, `slack`, `whatsapp`, `messenger`, `feishu`, `imessage`, `teams`, `discord`, `linear` o `jira`. Cada opción se puede repetir; un `--secret key` sin valor te pide el valor. Para Slack, usa `channels slack`. |
| `casama channels slack --bot <bot> [--no-browser]` | Conecta un bot a Slack. Abre la página de instalación de Slack. |
| `casama channels edit <id> [--name <name>] [--allow <sender>] [--enabled\|--no-enabled]` | Cambia el nombre de un canal, reemplaza los remitentes permitidos o lo activa o desactiva |
| `casama channels events <id>` | Los mensajes recientes que entran y salen de un canal |
| `casama channels remove <id> --yes` | Elimina un canal |

### Proyectos: `projects`

Un proyecto tiene un objetivo, un plan e hitos que un bot responsable va cumpliendo.

| Comando | Qué hace |
| --- | --- |
| `casama projects list` | Los proyectos del espacio de trabajo |
| `casama projects show <project id>` | Un proyecto con su plan y sus hitos |
| `casama projects create <name> --bot <bot> [options]` | Inicia un proyecto dirigido por un bot |
| `casama projects edit <project id> [options]` | Cambia un proyecto. Solo cambian las opciones que pases. |
| `casama projects approve-plan <project id>` | Aprueba el plan propuesto para que el bot empiece a trabajar |
| `casama projects signoff <project id> <milestone id>` | Da por bueno un hito terminado |

Opciones de `projects create` y `projects edit`:

| Opción | Significado |
| --- | --- |
| `--title <title>` | Solo `edit`: nombre nuevo |
| `--status <status>` | Solo `edit`: `active`, `paused`, `cancelled` o `done` |
| `--goal <text>` | Para qué es el proyecto, o `@file` |
| `--done <text>` | Cuándo se considera terminado, o `@file` |
| `--plan <markdown>` | Solo `edit`: el plan, o `@file` |
| `--budget <usd>` | Límite de gasto en USD |
| `--deadline <date>` | Fecha límite, como `2026-12-31` |
| `--autonomous`, `--no-autonomous` | Dejar que el bot siga trabajando sin preguntar |

### Biblioteca: `library`

La Biblioteca guarda los archivos y las páginas que crearon tus bots.

| Comando | Qué hace |
| --- | --- |
| `casama library list [options]` | Los archivos y las páginas que crearon los bots |
| `casama library show <id>` | Los detalles de un archivo o una página |
| `casama library download <id> [--out <path>]` | Guarda un archivo o una página en esta computadora. `-O` es la forma corta de `--out`: un archivo o una carpeta (por defecto: el nombre del elemento, en la carpeta actual). |
| `casama library duplicate <id>` | Crea una copia |
| `casama library rename <id> <new title>` | Le da un título nuevo |
| `casama library delete <id> --yes` | Lo elimina. Se puede restaurar durante 30 días; después, desaparece. |
| `casama library restore <id>` | Recupera algo eliminado en los últimos 30 días (consulta `list --deleted`) |

Opciones de `library list`:

| Opción | Significado |
| --- | --- |
| `--project <id>` | Solo este proyecto |
| `--kind <kind>` | `page`, `image`, `video`, `audio`, `document` o `file` |
| `-s`, `--search <words>` | Buscar en los títulos |
| `--bot <bot>` | Solo lo que creó este bot |
| `--deleted` | Mostrar lo que se eliminó en los últimos 30 días |
| `--limit <n>` | Cuántos, de 1 a 100 |

### Facturación: `billing`

| Comando | Qué hace |
| --- | --- |
| `casama billing show` | Plan, período, puestos y créditos |
| `casama billing usage` | El uso facturable de este mes y los movimientos de créditos recientes |
| `casama billing upgrade --plan plus\|pro\|max [--period monthly\|yearly] [--yes] [--no-browser]` | Inicia el pago de un plan (el período es `monthly` por defecto). Un cambio de plan puede generar un cobro, así que sin `--yes` solo dice lo que pasaría. Abre la página de pago a menos que uses `--no-browser`. |
| `casama billing portal [--no-browser]` | Abre la página para administrar los métodos de pago y las facturas. Con `--no-browser` solo imprime el enlace. |

```sh
casama billing upgrade --plan pro --period yearly
casama billing upgrade --plan pro --period yearly --yes
```

### Rutinas y habilidades como archivos: `files`

| Comando | Qué hace |
| --- | --- |
| `casama files export <folder>` | Escribe las rutinas y habilidades del espacio de trabajo en una carpeta |
| `casama files import <folder> [--dry-run]` | Crea y actualiza rutinas y habilidades a partir de una carpeta. Termina con código 1 si algún archivo tuvo un error. |

Ambos son para administradores del espacio de trabajo. `import` omite los archivos y carpetas cuyo nombre empieza por `.` (así `.git` no corre riesgo), nunca elimina nada e imprime `+` para lo creado, `~` para lo actualizado y `!` para los errores. Consulta [Rutinas y habilidades como archivos](/develop/workspace-files) para ver el formato.

```sh
casama files export ./casama-files
# edit, commit, review...
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

### Sitios y dominios: `sites` y `domains`

| Comando | Qué hace |
| --- | --- |
| `casama sites list` | Los sitios publicados del espacio de trabajo |
| `casama sites publish <page id> [--name crumb] [--indexable]` | Publica una página en la web en `<name>.<sites zone>`; la página pasa a ser pública |
| `casama sites unpublish <page id>` | La retira de la web; la página vuelve a ser privada |
| `casama domains list` | Los dominios y sus estados |
| `casama domains show <domain>` | Hosts, estados y los registros DNS que agregar, con lo que muestra el DNS ahora |
| `casama domains connect <name> [--page <page id>]` | Conecta un dominio que tienes (administradores) e imprime los registros que agregar |
| `casama domains check <domain>` | Comprueba ahora el DNS y el certificado |
| `casama domains disconnect <domain>` | Lo desconecta; un dominio comprado sigue registrado |

`<domain>` es un nombre o un id. Comprar, renovar y transferir un dominio se hace en la app. Consulta [Sitios y dominios](/guide/sites-and-domains).

```sh
casama sites publish 3f0c... --name crumb
casama domains connect bakery.com --page 3f0c...
casama domains check bakery.com
```

### Autoalojamiento: `selfhost`

`selfhost` instala y ejecuta un servidor [autoalojado](/self-hosting/) con Docker Compose. No necesita el código fuente: `install` descarga la versión publicada. Ejecuta los demás comandos desde tu carpeta de instalación, o apunta a ella con `--dir <path>` (o `CASAMA_SELFHOST_DIR`). `--dir` va justo después de `selfhost`: `casama selfhost --dir /srv/casama status`. Cuando el acceso remoto está activado, `up`, `down`, `status` y `logs` incluyen el conector de Casama Link (su servicio es `connector`).

| Comando | Qué hace |
| --- | --- |
| `casama selfhost install [--local \| --domain <domain>]` | Descarga la versión más reciente, escribe sus ajustes y secretos, descarga las imágenes e inicia el servidor |
| `casama selfhost update` | Hace una copia de seguridad, instala la versión más reciente y comprueba su estado; vuelve a las imágenes anteriores si la comprobación falla |
| `casama selfhost license` | Muestra la licencia del servidor, o le da una. Consulta [Licencias](/self-hosting/licenses) |
| `casama selfhost license personal` | Obtén la licencia personal gratuita con tu cuenta de Casama |
| `casama selfhost cloud-models on [--workspace <name>]` | Ejecuta los bots del servidor con los modelos de Casama Cloud, pagados por uno de tus espacios de trabajo de Casama. Necesita que la CLI tenga la sesión iniciada en el servidor como su administrador |
| `casama selfhost cloud-models status` / `off` | Si el servidor usa los modelos de Casama Cloud y quién paga; `off` devuelve cada bot a la clave que usaba antes |
| `casama selfhost up` | Inicia el stack |
| `casama selfhost down` | Detiene el stack; los datos se conservan |
| `casama selfhost status` | Los servicios y su estado |
| `casama selfhost logs [service...] [-f]` | Las últimas 200 líneas de registro (servicios predeterminados: `api` y `worker`); `-f` las sigue |
| `casama selfhost backup [options]` | Hace una copia de seguridad de la base de datos, su clave de Vault, los archivos de las computadoras, los archivos de la Biblioteca y `.env` en una carpeta con marca de tiempo |
| `casama selfhost restore <backup folder> [--identity <key file>]` | Restaura una copia de seguridad. Esto reemplaza los datos actuales. |
| `casama selfhost remote on [options]` | Da a un servidor en tu propia computadora una dirección a la que tu teléfono puede llegar, mediante Casama Link: sin dominio y sin abrir puertos. Aprueba un código en un navegador; el stack se reinicia con la dirección. |
| `casama selfhost remote off [-v]` | Vuelve a funcionar solo en esta computadora. El vínculo y la dirección se conservan para la próxima vez. |
| `casama selfhost remote status` | La dirección, si responde desde fuera y, si no, dónde se detiene |
| `casama selfhost remote link [options]` | Vincula a Casama Cloud un servidor que tiene su propio dominio, para que sus notificaciones lleguen a las apps de la App Store y Google Play. No se crea ninguna dirección. |

Opciones de `remote on` y `remote link`:

| Opción | Significado |
| --- | --- |
| `--name <name>` | Cómo llamar a este servidor en Casama Cloud (por defecto: el nombre de esta máquina) |
| `--relink` | Volver a vincular aunque este servidor ya tenga una clave |
| `--no-browser` | Solo imprimir el enlace; no intentar abrir un navegador |
| `-v`, `--verbose` | Mostrar la salida del instalador mientras el servidor se reinicia |
| `--cloud <url>` | La dirección de Casama Cloud, para una nube que ejecutas tú (o `CASAMA_CLOUD_URL`) |
| `--invites`, `--no-invites` | Solo `remote on`. Permite que las personas que invitaste creen una cuenta mientras el acceso remoto está activado, o cierra los registros. Si se omite: cerrado para una dirección nueva y sin cambios para una que ya está activada. |

`remote on` necesita el stack en marcha y tu propia cuenta ya creada en el servidor: el acceso remoto cierra los registros, y hasta entonces la primera cuenta que se registra es la propietaria del servidor. Créala primero en la app o con `casama signup`. Consulta [Usar tu servidor en el teléfono](/self-hosting/remote-access) para más información.

Opciones de `install`: `--domain` (dominio público con HTTPS automático) o `--local` (solo esta máquina, HTTP simple). Consulta [Instalar en un servidor](/self-hosting/server).

Opciones de `backup`:

| Opción | Significado |
| --- | --- |
| `--out <folder>` | Dónde van las copias de seguridad (`casama-backups` por defecto) |
| `--encrypt` | Cifrar cada archivo con [age](https://age-encryption.org) |
| `--recipient <key>` | Una clave pública de age (`age1...`) o una clave pública SSH para la que cifrar; repítelo para agregar más. También se lee de `CASAMA_BACKUP_RECIPIENTS` (separadas por comas). |
| `--keep <n>` | Conservar solo las `n` copias más recientes en `--out` |
| `--keep-days <n>` | Eliminar las copias de más de `n` días. Si también usas `--keep`, una copia se elimina solo cuando queda fuera de ambos. |

El cifrado necesita tener instalado el programa `age`. Una copia cifrada necesita `--identity` (tu archivo de identidad de age) para restaurarse. Una copia sin su clave de Vault se restaura, pero los secretos guardados (claves de modelos, inicios de sesión de apps) hay que volver a ingresarlos, salvo que la máquina nueva ya tenga la clave original. Consulta [Operaciones](/self-hosting/operations) para ver las programaciones de copias de seguridad y las actualizaciones.

### Empezar un proyecto: `init`

`init` crea la estructura de un proyecto para construir sobre Casama, con un `AGENTS.md` que le indica a tu agente de programación las reglas y los límites del formato, cómo comprobar su trabajo y dónde está la documentación. Funciona sin conexión y no necesita iniciar sesión.

| Comando | Qué crea |
| --- | --- |
| `casama init plugin [folder]` | Un plugin de [Agent Plugins 1.0](/develop/plugins): `plugin.json`, `mcp.json` con un servidor MCP de Node sin dependencias en `server/`, una habilidad en `skills/<name>/`, un `README.md` y un workflow de GitHub que ejecuta la comprobación del plugin |
| `casama init pack [folder]` | Un [paquete](/develop/packs): el plugin anterior más `com.casama/` con un bot, una rutina semanal y una pregunta |
| `casama init skill [folder]` | Una [habilidad](/guide/skills): la carpeta con un `SKILL.md` con su mismo nombre |
| `casama init bot [folder]` | Una [plantilla de bot](/develop/bot-templates), `<name>.casama-bot.json`, con una habilidad y una rutina de ejemplo |
| `casama init routine [folder]` | Un [archivo de rutina](/develop/workspace-files#routine-files), `<name>.md`, para `casama files import` |

La carpeta predeterminada es la actual, y el nombre, el de la carpeta en minúsculas y con guiones (`My Plugin` pasa a ser `my-plugin`). `--name <name>` (`-n`) lo define en su lugar: para un plugin o una habilidad debe ser ya un nombre válido; para un bot o una rutina es el nombre visible, y el archivo se llama como él. `init` nunca sobrescribe un archivo a menos que pases `--force`; si no, no escribe nada y termina con código 1. Imprime los archivos que escribió y qué hacer después.

```sh
casama init plugin acme-weather
cd acme-weather
npx @casama/plugin-check . --strict
```

Cada `AGENTS.md` apunta a [llms.txt](https://docs.casama.ai/llms.txt), la versión `.md` de la página correspondiente, el kit para agentes de Casama para Claude Code (`/plugin marketplace add casama-ai/casama` y luego `/plugin install casama-dev@casama`) y el servidor MCP de documentación en `https://api.casama.ai/mcp/docs`.

### Empezar desde la galería: `init --from-gallery`

`casama init --from-gallery bot/<id> [folder]` escribe un bot de inicio de la galería como [plantilla de bot](/develop/bot-templates) (`<id>.casama-bot.json` y un `AGENTS.md`), con cada pregunta de configuración respondida con su valor predeterminado. `casama init --from-gallery plugin/<id> [folder]` copia desde GitHub la carpeta de un plugin revisado de la galería en el commit exacto que revisó la galería. La carpeta predeterminada es el id del elemento. Como los demás comandos `init`, nunca sobrescribe un archivo a menos que pases `--force`. Busca los ids con `casama gallery search`.

```sh
casama init --from-gallery bot/home-organizer
casama init --from-gallery plugin/hello-casama my-plugin
```

### Paquetes: `packs`

Los [paquetes](/develop/packs) llevan bots, habilidades, rutinas, apps y apariencias a un espacio de trabajo en una sola instalación.

| Comando | Qué hace |
| --- | --- |
| `casama packs preview <github link \| folder> [--gallery <id>]` | Muestra lo que trae un paquete: bots, habilidades, rutinas, apps, apariencias, herramientas, preguntas, secretos y a qué puede acceder |
| `casama packs install <github link \| folder> [--input k=v] [--secret K=v] [--setting K=v] [--skip kind:id] [--bot <id>] [--no-routines]` | Lo instala. Un enlace instala el commit que muestra su vista previa; una carpeta de esta computadora se envía como archivos. Responde 202 cuando un administrador aprueba los paquetes en ese espacio de trabajo |
| `casama packs list` | Los paquetes instalados |
| `casama packs update <pack id> [--yes] [--take kind:id]` | Muestra la versión más reciente como diff; `--yes` la aplica. Lo que editaste sigue siendo tuyo a menos que `--take` lo indique |
| `casama packs remove <pack id> [--delete-bots]` | Lo quita; sus bots y lo que editaste se quedan a menos que indiques lo contrario |
| `casama packs export --bot <id> --name <name> --summary <line> (--out <folder> \| --share)` | Convierte bots en una carpeta de paquete, o en un enlace para compartir de 30 días. Las líneas que parecen claves se listan; `--share` las rechaza salvo con `--ignore-findings` |

Todos aceptan `--org` como los demás comandos del espacio de trabajo.

```sh
casama packs preview https://github.com/casama-ai/casama/tree/main/packs/dev-kit
casama packs install ./my-kit --input team="Platform"
```

### La galería: `gallery`

| Comando | Qué hace |
| --- | --- |
| `casama gallery search <words> [--type <kind>] [--limit 10]` | Busca en la [galería](https://gallery.casama.ai) habilidades, apps, rutinas, bots, plugins, kits y apariencias. `--type` (`-t`) se puede indicar más de una vez: `skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`. Imprime el tipo y el id, la descripción y la página de cada coincidencia. |
| `casama gallery mirror <folder> [--public-key <base64>] [--json-only]` | Descarga una copia de la galería para un servidor sin internet: todos los archivos del catálogo, `manifest.json`, `manifest.sig` y los archivos de cada elemento. |

`mirror` comprueba cada archivo del catálogo con el SHA-256 de `manifest.json`, y los archivos de cada elemento con el hash de su registro en el catálogo, antes de escribir nada. Con una clave pública (`--public-key`, o `CASAMA_GALLERY_PUBLIC_KEY`) también comprueba `manifest.sig`, la firma Ed25519 del catálogo, y rechaza una que falte o sea incorrecta. Sin clave, avisa de que no se comprobó la firma de la copia. `--json-only` omite los archivos de los elementos. Sirve la carpeta por HTTP y define `GALLERY_URL` del servidor con su dirección (consulta [Configuración](/self-hosting/configuration)).

```sh
casama gallery search "summarize unread email" --type skill --type routine
casama gallery mirror ./gallery-copy --public-key "$GALLERY_PUBLIC_KEY"
```

Ninguno de los dos comandos necesita iniciar sesión. `--gallery <url>` (o `CASAMA_GALLERY_URL`) los apunta, igual que `init --from-gallery`, a otro catálogo con la misma estructura.

## Scripts con JSON

Con `--json`, un comando imprime su resultado como JSON en stdout, normalmente el propio cuerpo de respuesta de la API:

```sh
casama --json bot list | jq -r '.items[] | select(.status == "idle") | .name'
```

- `chat` y `runs watch` imprimen un sobre de evento de ejecución por línea (JSON Lines), con la misma forma que los [eventos de la API HTTP](/develop/api#the-event-envelope):

  ```sh
  casama --json chat Invoicer "Summarize this week" |
    jq -rj 'select(.type == "message.delta") | .payload.text'
  ```

- Los errores van a stderr como `{"error": "<code>", "message": "..."}`. El código es el código de problema de la API cuando lo hay (`forbidden`, `run_finished`, ...), o uno propio de la CLI: `not_logged_in`, `org_required`, `org_not_found`, `bot_not_found`, `no_computer`, `auth_failed`, `two_step_failed`, `network_error` y `http_<status>` (por ejemplo `http_502`: el servidor respondió con un error que no era un cuerpo de problema, a menudo un proxy o una dirección incorrecta). Los comandos más nuevos agregan `file_not_found` (un `@file` o un argumento de archivo que no existe), `not_found`, `routine_not_found`, `app_not_found`, `connection_not_found`, `secret_not_found`, `no_emails` (`org invite-batch` no encontró direcciones), `bad_bot_file` (`bot import`), `connect_failed`, `connect_timeout` y `connect_expired` (`apps connect`). `selfhost` agrega `not_a_checkout`, `backup_failed`, `identity_required`, `not_a_backup`, `restore_failed`, `not_running` y `no_account`, y `selfhost remote` transmite los códigos de Casama Cloud (`plan_limit`, `suspended`, `link_expired`, `unreachable`, ...). `init` agrega `file_exists`. `gallery` e `init --from-gallery` agregan `gallery_unavailable`, `gallery_item_not_found`, `gallery_item_retired`, `manifest_invalid`, `hash_mismatch`, `signature_missing`, `signature_invalid`, `plugin_source` y `plugin_too_big`.
- Las preguntas (contraseña, código de dos pasos) leen primero las variables de entorno, así los scripts nunca esperan una entrada: `CASAMA_EMAIL`, `CASAMA_PASSWORD`, `CASAMA_2FA_CODE`, `CASAMA_MODEL_KEY`.

### Variables de entorno

| Variable | Se usa para |
| --- | --- |
| `CASAMA_API_URL` | La dirección de la API, cuando no se indica `--api` |
| `CASAMA_CONFIG_DIR` | La carpeta de configuración en lugar de `~/.config/casama` |
| `CASAMA_EMAIL` | `--email` para `login` y `signup` |
| `CASAMA_PASSWORD` | La contraseña para `login` y `signup` |
| `CASAMA_2FA_CODE` | El código de inicio de sesión en dos pasos para `login` |
| `CASAMA_MODEL_KEY` | La clave para `credential add` |
| `CASAMA_APP_KEY` | La clave de API para `apps connect --method api_key`, cuando no se indica `--api-key` |
| `CASAMA_SECRET_VALUE` | El valor para `secrets add` y `secrets fulfill`, cuando no se indica `--value` |
| `CASAMA_SELFHOST_DIR` | El checkout para `selfhost` |
| `CASAMA_BACKUP_RECIPIENTS` | Los destinatarios de age para `selfhost backup --encrypt` |
| `CASAMA_CLOUD_URL` | La dirección de Casama Cloud para `selfhost remote`, cuando no se indica `--cloud` |
| `CASAMA_GALLERY_URL` | La dirección de la galería para `gallery` e `init --from-gallery`, cuando no se indica `--gallery` |
| `CASAMA_GALLERY_PUBLIC_KEY` | La clave pública con la que `gallery mirror` comprueba `manifest.sig`, cuando no se indica `--public-key` |

## Códigos de salida

| Código | Significado |
| --- | --- |
| 0 | Éxito |
| 1 | Un error (impreso en stderr), una ejecución que falló (`chat`, `runs watch`), una clave que falla (`credential test`) o archivos con errores (`files import`) |
| 64 | Uso incorrecto: falta un argumento o hay una opción desconocida |
| 130 | Pulsaste Ctrl+C dos veces durante una ejecución |

La mayoría de los comandos `selfhost` terminan con el código del programa que ejecutaron (`docker`).

## Relacionado

- [API HTTP](/develop/api): lo que llama la CLI
- [SDK de Dart](/develop/sdk): la biblioteca sobre la que está construida la CLI
- [Rutinas y habilidades como archivos](/develop/workspace-files)
- [Autoalojamiento](/self-hosting/)
- [Computadoras](/guide/computers)
