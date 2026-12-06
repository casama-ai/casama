# Formato de plantilla de bot

Una plantilla de bot es un archivo JSON que describe un bot que otras personas pueden importar: sus instrucciones, habilidades, rutinas y los servicios con los que trabaja. Nunca lleva claves, secretos ni chats, así que se puede compartir en público sin riesgo. Los archivos usan la extensión `.casama-bot.json`, y el formato se llama `casama.bot`, versión 1.

## De dónde salen las plantillas

- **Exportar desde la app.** En los ajustes de un bot, **Compartir como plantilla** guarda el archivo o copia un enlace para compartir. Tú eliges si incluir los recuerdos del bot.
- **Exportar desde la API.** `GET /v1/bots/{id}/export` devuelve la plantilla de cualquier bot que puedas ver. Agrega `?memories=true` para incluir los recuerdos; eso solo tiene efecto para quienes administran el bot.
- **Escribir una a mano.** Es JSON simple; el ejemplo completo de abajo es un buen punto de partida.

```sh
curl -s "https://casama.example.com/v1/bots/$BOT/export" \
  -H "authorization: Bearer $TOKEN" > invoicer.casama-bot.json
```

## Un ejemplo completo

```json
{
  "format": "casama.bot",
  "version": 1,
  "name": "Invoicer",
  "description": "Chases unpaid invoices politely.",
  "persona_md": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "autonomy": "ask_risky",
  "avatar": "mascot:cool",
  "skills": [
    {
      "name": "dunning",
      "description": "Follow-up cadence for overdue invoices. Use when an invoice is past due.",
      "body_md": "1. Day 7: a friendly reminder.\n2. Day 14: a firmer note with the invoice attached.\n3. Day 30: tell me before sending anything else.",
      "files": [
        {
          "path": "templates/reminder.md",
          "content_base64": "SGkge25hbWV9LCBqdXN0IGEgcmVtaW5kZXIuLi4=",
          "executable": false
        },
        {
          "path": "scripts/overdue.sh",
          "content_base64": "IyEvYmluL2Jhc2gKZWNobyAiY2hlY2tpbmcuLi4iCg==",
          "executable": true
        }
      ]
    }
  ],
  "routines": [
    {
      "name": "Weekly chase",
      "instructions_md": "Check for overdue invoices and follow the dunning skill.",
      "schedule_cron": "0 9 * * 1"
    }
  ],
  "connections": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ],
  "memories": [
    { "kind": "preference", "content": "Invoices go out from billing@example.com." }
  ]
}
```

## Campos

| Campo | Tipo | Obligatorio | Reglas |
| --- | --- | --- | --- |
| `format` | cadena | sí | Siempre `"casama.bot"` |
| `version` | entero | sí | Siempre `1` |
| `name` | cadena | sí | De 1 a 80 caracteres |
| `description` | cadena | no | Hasta 300 caracteres. Un resumen de una línea para quienes exploran plantillas. |
| `persona_md` | cadena | sí | Las instrucciones del bot, en Markdown. Hasta 20.000 caracteres (puede estar vacío). |
| `autonomy` | cadena | sí | `ask_always`, `ask_risky` o `autonomous` |
| `avatar` | cadena o null | no | Una mascota integrada, `mascot:<name>`, o `null` |
| `skills` | array | no | Hasta 30. Consulta [Habilidades](#skills). |
| `routines` | array | no | Hasta 20. Consulta [Rutinas](#routines). |
| `connections` | array | no | Hasta 30. Consulta [Conexiones](#connections). |
| `memories` | array | no | Hasta 200. Consulta [Recuerdos](#memories). |

Las listas opcionales se pueden omitir; una lista ausente significa ninguno.

### `autonomy`

Cuánto puede hacer el bot sin preguntar. Consulta [Autonomía y aprobaciones](/guide/autonomy).

| Valor | Significado |
| --- | --- |
| `ask_always` | Pregunta antes de cualquier acción con efectos secundarios |
| `ask_risky` | El predeterminado. Pregunta antes de acciones de alto riesgo, consultas de datos de pago y pagos, y antes de una acción de riesgo medio que envía datos fuera después de leer contenido externo |
| `autonomous` | Solo pregunta antes de acciones de alto riesgo en computadoras personales |

### `avatar`

Una de las mascotas integradas: `mascot:cool`, `mascot:focused`, `mascot:giggly`, `mascot:lovey`, `mascot:shy`, `mascot:sleepy`, `mascot:starry`, `mascot:thinker`, `mascot:winky` o `mascot:wow`. Todo lo que no empiece por `mascot:` se descarta al importar, y las imágenes subidas nunca se exportan.

### Habilidades

Las habilidades propias del bot, con la forma abierta de [Agent Skills](https://agentskills.io). Consulta [Habilidades](/guide/skills).

| Campo | Tipo | Obligatorio | Reglas |
| --- | --- | --- | --- |
| `name` | cadena | sí | Letras minúsculas, dígitos, `-` y `_`, empezando con una letra o un dígito; hasta 63 caracteres |
| `description` | cadena | sí | De 1 a 300 caracteres. El bot la lee al elegir una habilidad, así que di cuándo usarla. |
| `body_md` | cadena | sí | Las instrucciones de la habilidad, hasta 50.000 caracteres |
| `files` | array | no | Archivos que usa la habilidad, hasta 60 |

Cada archivo:

| Campo | Tipo | Obligatorio | Reglas |
| --- | --- | --- | --- |
| `path` | cadena | sí | Una ruta relativa de letras, dígitos, `.`, `_`, `-` y `/`, sin `..` |
| `content_base64` | cadena | sí | Los bytes del archivo, codificados en base64. Hasta 1 MB por archivo una vez decodificado. |
| `executable` | booleano | no | Conservar el bit de ejecución (`false` por defecto) |

Los archivos de una habilidad pueden sumar hasta 5 MB. Los scripts de una habilidad solo se ejecutan en la computadora aislada del propio bot, nunca en el servidor de Casama.

### Rutinas

Programaciones que se repiten. Consulta [Rutinas](/guide/routines).

| Campo | Tipo | Obligatorio | Reglas |
| --- | --- | --- | --- |
| `name` | cadena | sí | De 1 a 120 caracteres |
| `instructions_md` | cadena | sí | Qué hacer cada vez, de 1 a 20.000 caracteres |
| `schedule_cron` | cadena | sí | Una expresión cron estándar de 5 campos, como `0 9 * * 1` (los lunes a las 9:00) |

El archivo no incluye zona horaria: las rutinas se ejecutan en la zona horaria de quien importa. Un final (`ends_at` o `max_runs`) tampoco viaja, así que las rutinas importadas se repiten hasta que alguien defina uno.

Una exportación incluye todas las rutinas con una programación cron, también las pausadas, salvo los avisos, que pertenecen a los ajustes de avisos del bot. Las rutinas importadas empiezan activadas.

### Conexiones

Los servicios con los que trabaja el bot, para que quien importa sepa qué conectar. Solo nombres: nunca viajan credenciales, tokens ni direcciones.

| Campo | Tipo | Reglas |
| --- | --- | --- |
| `kind` | cadena | El tipo de conexión, como `mcp`, `openapi`, `composio` o `a2a`. Hasta 40 caracteres. |
| `name` | cadena | El nombre de la conexión en el espacio de trabajo que exporta. Hasta 120 caracteres. |

### Recuerdos

Solo aparecen cuando quien exporta eligió incluirlos.

| Campo | Tipo | Reglas |
| --- | --- | --- |
| `kind` | cadena | `fact`, `episode`, `summary` o `preference` |
| `content` | cadena | De 1 a 8.000 caracteres |

Una exportación incluye hasta 200 recuerdos, primero los fijados y los más importantes.

## Nunca en una plantilla

Casama nunca escribe esto en una plantilla, y la importación no lo lee:

- claves de modelos, secretos, tokens de OAuth o cualquier otra credencial
- la elección del modelo (quien importa elige una clave y un modelo)
- los chats y el historial de conversaciones
- archivos de la computadora del bot
- imágenes de avatar subidas
- habilidades compartidas por todo el espacio de trabajo, habilidades desactivadas y rutinas que no tienen una programación que se repite (webhook, una sola vez y otros activadores)

## Importar una plantilla

En la app, abre **Bots → Importar un bot** y elige el archivo, o abre un enlace para compartir (`https://<your app>/import/<token>`). Casama muestra una vista previa de las instrucciones, habilidades, rutinas, conexiones y la cantidad de recuerdos, y tú eliges una clave de modelo y un modelo, y si traer las rutinas y los recuerdos.

Desde la API, `POST /v1/bots/import`:

```sh
jq -n --slurpfile t invoicer.casama-bot.json \
  --arg org "$ORG" --arg key "$CREDENTIAL" --arg model "$MODEL" \
  '{org_id: $org, template: $t[0], credential_id: $key, model: $model,
    include_routines: true, include_memories: false}' |
curl -s -X POST "https://casama.example.com/v1/bots/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Obligatorio | Significado |
| --- | --- | --- |
| `org_id` | sí | El espacio de trabajo donde crear el bot |
| `template` | sí | El contenido del archivo de plantilla |
| `credential_id` | sí | Una clave de modelo de ese espacio de trabajo |
| `model` | sí | El id del modelo que usa el bot con esa clave |

En Casama Cloud, y en cualquier servidor donde estén activados la facturación y el proveedor de modelos propio de Casama, el bot nuevo usa en su lugar el modelo en la nube y los créditos del servidor: `credential_id` y `model` siguen siendo obligatorios, pero se reemplazan. | `include_routines` | no | Crear las rutinas (`true` por defecto) | | `include_memories` | no | Agregar los recuerdos (`true` por defecto) |

Responde `201 Created`:

```json
{
  "bot_id": "2a7d4c1e-9b8f-4e6a-8c5d-3f2e1a0b9c8d",
  "skills": 1,
  "routines": 1,
  "memories": 0,
  "connections_to_add": [
    { "kind": "composio", "name": "gmail" },
    { "kind": "mcp", "name": "accounting" }
  ]
}
```

Qué hace la importación:

- **Primero comprueba.** El archivo debe coincidir con el esquema de arriba (`validation_failed` lista lo que está mal), los archivos de cada habilidad se comprueban contra los límites y se valida la programación cron de cada rutina. Un problema detiene la importación sin crear nada (`skill_too_large`, `skill_bad_path` o `invalid_cron`).
- **Crea un bot nuevo** del que eres propietario, con el nombre, las instrucciones, la autonomía y la mascota de la plantilla, y la clave y el modelo que elegiste. Cuenta para el límite de bots de tu plan cuando la facturación está activa.
- **Agrega las habilidades** con sus archivos y bits de ejecución.
- **Agrega las rutinas** (si `include_routines`) en la zona horaria de tu perfil, o en UTC si no definiste una.
- **Agrega los recuerdos** (si `include_memories`).
- **No conecta nada.** `connections_to_add` lista los servicios que debes conectar tú; consulta [Conexiones](/guide/connections).

Importar siempre crea un bot nuevo; nunca cambia uno existente. Errores comunes: `forbidden` (no puedes crear bots en ese espacio de trabajo), `credential_not_found` (la clave no está en ese espacio de trabajo) y el límite de bots del plan.

## Convertir un agente de OpenClaw o Hermes Agent

`POST /v1/agent-imports` lee una carpeta de OpenClaw o Hermes Agent y devuelve una plantilla `casama.bot` para que la revises. Todavía no se crea nada. Envía la carpeta como ZIP o como lista de archivos, hasta 50 MB y 3.000 archivos:

```sh
jq -n --arg org "$ORG" --arg zip "$(base64 < openclaw.zip | tr -d '\n')" \
  '{org_id: $org, zip_base64: $zip}' |
curl -s -X POST "https://casama.example.com/v1/agent-imports" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo de la respuesta | Significado |
| --- | --- |
| `id` | La importación, para copiar después los archivos sobrantes |
| `kind` | `openclaw` o `hermes` |
| `template` | Una plantilla `casama.bot`, lista para `POST /v1/bots/import` |
| `sources` | De dónde vino cada habilidad, rutina y recuerdo, en el mismo orden que la plantilla |
| `leftovers` | Archivos que no se asignaron a nada, con su tamaño |
| `skipped` | Archivos que nunca se leyeron (claves, ajustes, sesiones, registros), con el motivo |
| `notes` | Lo que se omitió o se recortó, como tareas pausadas o una personalidad de más de 20.000 caracteres |

Quita de `template` lo que no quieras y envíala a `POST /v1/bots/import` como arriba. Para copiar los sobrantes a `~/imported/openclaw/` o `~/imported/hermes/` en la computadora del bot nuevo, llama a `POST /v1/agent-imports/{id}/files` con `{"bot_id": "..."}` (para quienes administran el bot). Responde `409` mientras el bot todavía no tiene computadora. Las subidas se guardan un día. Consulta [Importar un agente](/guide/sharing#import-an-agent) para ver a qué corresponde cada tipo.

## Convertir una configuración pegada de Grok Bot, Muse, Dots, Duet, Hark o Instinct

`GET /v1/bot-imports/paste/prompt?source=grok_bot` devuelve `{prompt, version}`: el prompt que hay que enviar al bot anterior para que describa su propia configuración. `source` es `grok_bot`, `muse`, `dots`, `duet`, `hark`, `instinct` u `other`. Envía la respuesta del bot a `POST /v1/bot-imports/paste`:

```sh
jq -n --arg org "$ORG" --rawfile text reply.txt \
  '{org_id: $org, source: "grok_bot", text: $text}' |
curl -s -X POST "https://casama.example.com/v1/bot-imports/paste" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

Responde con los mismos campos que una importación de agente, con `kind` igual a la fuente, sin `leftovers` y sin archivos `skipped`. No se guarda nada, y `id` es solo un marcador. Un texto de hasta 100.000 caracteres se lee sin llamar a ningún modelo. Primero se eliminan las líneas que parecen claves, y el texto que no sigue el formato pasa a ser el `persona_md` de la plantilla. Responde `400 import_empty` cuando no hay nada que importar. Consulta [Pegar la configuración de un bot](/guide/sharing#paste-a-bot-s-setup) para ver el formato.

## Enlaces para compartir

`POST /v1/bots/{id}/share` (para quienes administran el bot) guarda una instantánea de la plantilla y devuelve un enlace:

```sh
curl -s -X POST "https://casama.example.com/v1/bots/$BOT/share" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"include_memories": false, "expires_in_days": 30}'
```

```json
{
  "token": "q3V9...",
  "url": "https://app.casama.example.com/import/q3V9...",
  "expires_at": "2026-12-11T15:00:00.000Z"
}
```

`expires_in_days` va de 1 a 365 (30 por defecto), o `null` para un enlace que no caduca. Cualquier persona con sesión iniciada en el mismo servidor de Casama, en cualquier espacio de trabajo, puede abrir el enlace para ver e importar la instantánea; `GET /v1/bot-shares/{token}` la devuelve. La instantánea no cambia cuando editas el bot después: vuelve a compartir para obtener una nueva.

## Límites

| Qué | Límite |
| --- | --- |
| Nombre | 80 caracteres |
| Descripción | 300 caracteres |
| Instrucciones (`persona_md`) | 20.000 caracteres |
| Habilidades | 30 por plantilla |
| Cuerpo de la habilidad | 50.000 caracteres |
| Archivos por habilidad | 60 |
| Tamaño de archivo | 1 MB cada uno, 5 MB por habilidad |
| Rutinas | 20 por plantilla |
| Conexiones | 30 por plantilla |
| Recuerdos | 200 por plantilla, 8.000 caracteres cada uno |
| Caducidad del enlace para compartir | De 1 a 365 días, o nunca |

## Relacionado

- [Bots](/guide/bots)
- [Habilidades](/guide/skills)
- [Rutinas](/guide/routines)
- [Compartir](/guide/sharing)
- [Rutinas y habilidades como archivos](/develop/workspace-files): las rutinas y habilidades de un espacio de trabajo como archivos Markdown
