# Rutinas y habilidades como archivos

Cada rutina y habilidad de un espacio de trabajo puede existir como un archivo Markdown. Expórtalas a una carpeta, edítalas en cualquier editor, revisa los cambios en pull requests y vuelve a importarlas. O conecta un repositorio de GitHub y deja que Casama mantenga ambos lados sincronizados.

Exportar, importar y sincronizar con Git es para los propietarios y administradores del espacio de trabajo, porque los archivos abarcan todos los bots del espacio de trabajo.

## La estructura de carpetas

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Las carpetas de los bots llevan el nombre del bot (en minúsculas y con guiones). `workspace/` está reservada para las habilidades que comparte todo el espacio de trabajo.

### casama.json

El índice que vincula las carpetas con los bots:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Al importar, una carpeta coincide con un bot por el `id` de `casama.json`. Si no hay coincidencia ahí (o no existe `casama.json`), Casama compara el nombre de la carpeta con los nombres de los bots. Cambiar el nombre de un bot en la app no rompe el vínculo, siempre que `casama.json` conserve su id.

### Archivos de rutina

`<bot>/routines/<name>.md`: front matter entre líneas `---` y luego las instrucciones.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Campo | Obligatorio | Significado |
| --- | --- | --- |
| `id` | no | El id de la rutina. Casama lo escribe al exportar; omítelo para una rutina nueva. |
| `name` | sí | Hasta 120 caracteres |
| `schedule` | para activadores `schedule` | Una expresión cron de 5 campos; `null` para otros activadores |
| `run_at` | para activadores `once` | Cuándo se ejecuta una rutina de una sola vez, como `2027-01-15T09:00:00.000Z`. Consulta [Rutinas de una sola vez](#one-time-routines). |
| `timezone` | no | Una zona horaria IANA, como `America/Chicago`. `UTC` por defecto. |
| `trigger` | no | `schedule` (predeterminado), `once`, `webhook`, `github`, `calendar_event`, `message` o `device` |
| `calendar`, `message`, `device` | para esos activadores | Los ajustes del activador. Consulta [Activadores por eventos](#event-triggers). |
| `enabled` | no | `true` (predeterminado) o `false` |
| `notify` | no | Si se te avisa cuando se ejecuta: `true` (predeterminado) o `false` |
| `ends_at` | no | Cuándo se desactiva la rutina por sí sola, o `null` para nunca. No para `once`. |
| `max_runs` | no | Cuántas ejecuciones más antes de desactivarse por sí sola (de 1 a 10.000), o `null` para no tener límite. No para `once`. |

El cuerpo después del front matter son las instrucciones: obligatorias, hasta 20.000 caracteres.

#### Rutinas de una sola vez

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

La exportación escribe la ejecución pendiente como `run_at`, y `null` cuando la rutina ya se ejecutó. Al importar, un `run_at` mueve la ejecución; un `run_at` ausente (o `null`) conserva la ejecución pendiente de la rutina, así que editar las instrucciones no la cancela. Activar una rutina de una sola vez necesita un `run_at` en el futuro. Cambiar `trigger` entre `schedule` y `once` hace que la rutina pase de repetirse a ejecutarse una sola vez, como en la app.

#### Activadores por eventos

Las rutinas de calendario, mensaje y dispositivo guardan sus ajustes en una clave con el nombre del activador: `calendar` para `calendar_event`, `message` y `device`. La exportación los escribe como una línea de JSON (que también es YAML); los campos son los mismos que los [campos `calendar`, `message` y `device` de la API](/develop/api):

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

A mano, también funciona un mapa con sangría:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

La importación los comprueba igual que la API: una rutina de mensaje necesita al menos un filtro, llegar y salir necesitan un `place`, las rutinas de notificación necesitan una `app`, las rutinas de archivos necesitan una `folder`, y el `integration_id` de una rutina de calendario debe ser un calendario conectado en este espacio de trabajo (así que hay que cambiar primero el id de una rutina de calendario de otro espacio de trabajo). La sincronización con Git no puede crear rutinas de dispositivo, porque siguen el teléfono o la computadora de una persona: impórtalas desde la app o la CLI.

#### Cuándo termina una rutina

`ends_at` y `max_runs` funcionan como **Cuándo termina** en la app y como `PATCH /v1/routines/{id}`:

- La exportación escribe ambos en todas las rutinas salvo en `once`, con `null` cuando no hay final.
- Al importar, `null` quita el final y una clave ausente lo deja como está (los archivos de antes de que existieran los finales no los incluyen).
- Un `max_runs` cambiado cuenta desde la importación, así que `max_runs: 3` significa tres ejecuciones más. Uno sin cambios sigue contando.
- Una rutina no se puede activar (`enabled: true`) después de su `ends_at` ni después de haberse ejecutado `max_runs` veces. El archivo se reporta en `errors` y la rutina sigue desactivada hasta que el archivo mueva el final, aumente las ejecuciones o los quite. Una rutina pausada puede conservar un `ends_at` pasado, así que las exportaciones de rutinas terminadas se vuelven a importar tal como están.

::: warning Activadores de webhook y de GitHub
Un archivo no puede crear una rutina de webhook o de GitHub, ni cambiar una rutina a uno de esos tipos, porque necesitan un secreto que solo muestra la app. Créalas en la app o con la API (consulta [Webhooks](/develop/webhooks)); después, sus archivos pueden actualizar el nombre, las instrucciones y los demás campos como en cualquier rutina.
:::

::: tip Cambiar el activador
Un archivo puede cambiar una rutina entre `schedule` y `once`. Las rutinas de calendario, mensaje, dispositivo, webhook y GitHub conservan su tipo de activador (sus ajustes sí pueden cambiar); para cambiar el tipo, crea una rutina nueva.
:::

### Archivos de habilidad

`<bot>/skills/<name>/SKILL.md` para la habilidad de un bot, o `workspace/skills/<name>/SKILL.md` para una habilidad que tienen todos los bots del espacio de trabajo. Es un `SKILL.md` normal de [Agent Skills](https://agentskills.io), más el `id` y el `enabled` de Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Campo | Obligatorio | Significado |
| --- | --- | --- |
| `name` | sí | Letras minúsculas, dígitos, `-` y `_`, hasta 63 caracteres. Debe coincidir con el nombre de la carpeta. |
| `description` | sí | Cuándo usar la habilidad. Casama conserva los primeros 300 caracteres. |
| `id` | no | Se escribe al exportar |
| `enabled` | no | `true` (predeterminado) o `false` |

El cuerpo son las instrucciones de la habilidad (hasta 50.000 caracteres). Todos los demás archivos de la carpeta de la habilidad van con ella, así que el bot los encuentra en su computadora. Los archivos importados de esta forma no se marcan como ejecutables, así que inicia los scripts con su intérprete (`bash scripts/check.sh`, `python3 tool.py`). Consulta [Habilidades](/guide/skills).

### Lo que se omite

La exportación omite las habilidades instaladas por [plugins](/develop/plugins) (cambia el plugin en su lugar) y las rutinas de avisos, que Casama administra por ti. Los bots archivados no se exportan.

Los archivos de rutina no incluyen el recuento de ejecuciones de una rutina (cuántas veces se ejecutó para `max_runs`), el secreto de un webhook ni la lista de eventos de una rutina de GitHub; eso se queda como está.

## Exportar

**En la app:** Ajustes del espacio de trabajo → **Rutinas y habilidades como archivos** → **Exportar como archivos** guarda un ZIP.

**Con la CLI:**

```sh
casama files export ./casama-files --org acme
```

**Con la API:** `POST /v1/orgs/{id}/files/export` devuelve los mismos archivos como un solo ZIP y también uno por uno, codificados en base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Importar

**En la app:** Ajustes del espacio de trabajo → **Rutinas y habilidades como archivos** → **Importar archivos**, elige un ZIP, revisa la vista previa (nuevos, cambiados y sin cambios) y luego pulsa **Aplicar**.

**Con la CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

La CLI omite los archivos y carpetas cuyo nombre empieza por `.`, como `.git`.

**Con la API:** `POST /v1/orgs/{id}/files/import` acepta un ZIP o una lista de archivos:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Significado |
| --- | --- |
| `zip_base64` | Un ZIP de la carpeta, codificado en base64. También funciona un ZIP cuyos archivos estén todos en una carpeta superior con `casama.json` dentro. |
| `files` | En lugar de un ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` para ver qué cambiaría sin cambiar nada |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Cómo decide la importación

- **Coincidencias.** Una rutina coincide por su `id` o, si no, por bot y nombre. Una habilidad coincide por bot y nombre.
- **Cambios.** Un archivo modificado actualiza su rutina o habilidad; un archivo nuevo crea una. Cambiar una programación o una zona horaria mueve la siguiente ejecución.
- **No se elimina nada.** Quitar un archivo e importar deja la rutina o la habilidad donde está. Elimínala en la app. (La sincronización con Git es distinta; consulta abajo).
- **Los archivos incorrectos se omiten.** Se comprueba cada archivo: el front matter, el cron, la zona horaria, los nombres, los ajustes del activador, los finales (como arriba) y que la carpeta de una habilidad coincida con su nombre. Los problemas se listan en `errors`, y los demás archivos se aplican igual. La CLI termina con código 1 cuando hay errores.
- **Las habilidades de plugins se quedan como están.** Un archivo de una habilidad que vino de un plugin se reporta como error.

## Sincronización con Git

La sincronización con Git mantiene las rutinas y habilidades de un espacio de trabajo en un repositorio de GitHub, en ambas direcciones. Edita una rutina en la app y Casama hace commit del cambio; sube un cambio al repositorio y Casama lo aplica.

### Configurarla

1. **Agrega un token de GitHub.** En los secretos del espacio de trabajo, agrega un secreto llamado `GITHUB_TOKEN`, permitido para el host `api.github.com`, con un token que pueda hacer push al repositorio y abrir pull requests.
2. **Conecta el repositorio.** En Ajustes del espacio de trabajo → **Rutinas y habilidades como archivos** → **Sincronización con Git**, escribe el repositorio (`owner/name`), la rama (`main` por defecto) y, opcionalmente, una carpeta dentro del repositorio. O usa la API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Agrega el webhook.** La primera configuración devuelve un `webhook_url` y un `webhook_secret`, que se muestran solo esta vez. En **Settings → Webhooks** del repositorio, agrega un webhook para los eventos push con esa payload URL y ese secreto, y el content type `application/json`. Consulta [Webhook de sincronización con Git](/develop/webhooks#git-sync-webhook).

El webhook es opcional, pero hace que los cambios del repositorio lleguen en menos de un minuto en lugar de en menos de 10 minutos.

### Cómo funciona la sincronización

Cada sincronización compara tres versiones de cada archivo: lo que se sincronizó la última vez, lo que Casama tiene ahora y lo que la rama tiene ahora.

| Cambiado en | Resultado |
| --- | --- |
| Solo Casama | Casama hace commit del cambio en la rama |
| Solo el repositorio | Casama comprueba el archivo y lo aplica. Un archivo incorrecto se reporta y se vuelve a intentar una vez corregido. |
| Ambos | Casama conserva su versión y abre con ella un pull request en una rama `casama/sync-...`. Fusionarlo hace que ambos lados coincidan. |

- **Cuándo.** Los cambios en Casama se sincronizan en aproximadamente un minuto. Casama también revisa el repositorio cada 10 minutos, y un webhook de push hace que lo revise en el minuto siguiente. **Sincronizar ahora** en la app (o `POST /v1/orgs/{id}/git-sync/run`) hace lo mismo.
- **Las mismas reglas que la importación.** La sincronización con Git aplica los archivos del repositorio con las comprobaciones de arriba, así que un push tampoco puede activar una rutina después de su final o sin ejecuciones restantes.
- **Eliminaciones.** A diferencia de la importación, la sincronización con Git elimina una rutina o habilidad cuando quitas su archivo del repositorio (solo los archivos que llevan un `id`).
- **Cambios de ubicación.** Cambiar el repositorio, la rama o la carpeta empieza de cero, como si se sincronizara por primera vez.

`GET /v1/orgs/{id}/git-sync` muestra el estado: `last_synced_at`, `last_commit`, `last_error` (archivos incorrectos y otros problemas) y `open_pr_url` cuando hay un pull request esperándote. `has_token` te indica si el secreto `GITHUB_TOKEN` está configurado. `DELETE /v1/orgs/{id}/git-sync` detiene la sincronización y deja el repositorio como está.

## Límites

| Qué | Límite |
| --- | --- |
| Nombre de la rutina | 120 caracteres |
| Instrucciones de la rutina | 20.000 caracteres |
| Nombre de la habilidad | 63 caracteres |
| Descripción de la habilidad | Se conservan 300 caracteres |
| Cuerpo de la habilidad | Se conservan 50.000 caracteres |
| Archivos en la lista `files` de una importación por la API | 5,000 |
| Quién | Propietarios y administradores del espacio de trabajo |

## Relacionado

- [Rutinas](/guide/routines)
- [Habilidades](/guide/skills)
- [Webhooks](/develop/webhooks)
- [Formato de plantilla de bot](/develop/bot-templates): un bot como archivo para compartir
- [CLI](/develop/cli#routines-and-skills-as-files-files)
