# Agente a agente (A2A)

[A2A](https://a2a-protocol.org) es un protocolo abierto para que los agentes de IA se pasen tareas entre sí. Casama lo habla en ambas direcciones:

- **Publica un bot** para que agentes externos (el asistente de otra empresa, tu propio framework de agentes, un script) puedan darle tareas.
- **Llama a agentes externos** desde un bot, como una herramienta más.

Casama implementa la versión 1.0 de A2A sobre su enlace JSON-RPC: tarjetas de agente en `/.well-known/agent-card.json`, los métodos `SendMessage`, `GetTask`, `CancelTask` y `ListTasks`, y mensajes de texto. Todavía no se ofrecen streaming ni notificaciones push; la tarjeta de agente lo indica.

## Publicar un bot

La publicación está desactivada hasta que la actives, en dos pasos:

1. **Activa A2A en el espacio de trabajo.** Un propietario o administrador activa **Agente a agente (A2A)** en los ajustes del espacio de trabajo, o define `a2a_enabled` con `PATCH /v1/orgs/{id}/settings`. Si luego lo desactivas, todos los bots dejan de estar publicados.
2. **Publica el bot.** Alguien que administra el bot activa **Publicar como agente A2A** en sus ajustes, o llama a la API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/bots/$BOT/a2a" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"published": true}'
   ```

   ```json
   {
     "workspace_enabled": true,
     "published": true,
     "agent_card_url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80/.well-known/agent-card.json"
   }
   ```

   Publicar mientras el interruptor del espacio de trabajo está desactivado responde 409 `a2a_off`. `GET /v1/bots/{id}/a2a` lee el mismo estado. Las publicaciones y despublicaciones quedan registradas en el registro de auditoría.

### Crear una clave de API del espacio de trabajo

Quienes llaman se autentican con una **clave de API del espacio de trabajo**, las mismas claves `ksk_...` que usa el [endpoint MCP alojado](/guide/mcp). Un propietario o administrador crea una en los ajustes del espacio de trabajo, en **Conectar apps de IA**, o con la API:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/mcp-keys" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"name": "Partner agent"}'
```

La `key` de la respuesta se muestra una sola vez. Revoca una clave con `DELETE /v1/orgs/{id}/mcp-keys/{key_id}`.

Una clave **actúa como la persona que la creó**, solo en ese espacio de trabajo. Así, una tarea enviada con ella se ejecuta como un mensaje de esa persona: con las aprobaciones, presupuestos y reglas de acción habituales del bot, registrada en el registro de auditoría, y solo en los bots que esa persona puede usar. Una clave deja de funcionar cuando su persona sale del espacio de trabajo.

::: tip
Crea las claves desde una cuenta cuyo acceso se ajuste a lo que debe alcanzar quien llama, y da a cada uno su propia clave para poder revocar una sin romper las demás.
:::

### La tarjeta de agente

La tarjeta de un bot publicado es pública (no contiene nada secreto), así que cualquier cliente A2A puede descubrirla:

```sh
curl -s "https://casama.example.com/a2a/$BOT/.well-known/agent-card.json"
```

```json
{
  "name": "Invoicer",
  "description": "You chase unpaid invoices for a small design studio. Be polite and brief...",
  "version": "1.0.0",
  "supportedInterfaces": [
    {
      "url": "https://casama.example.com/a2a/5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
      "protocolBinding": "JSONRPC",
      "protocolVersion": "1.0"
    }
  ],
  "capabilities": { "streaming": false, "pushNotifications": false },
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"],
  "skills": [
    {
      "id": "chat",
      "name": "Ask the bot",
      "description": "Give Invoicer a task in plain language; it works with its own tools and returns the result.",
      "tags": ["assistant"]
    }
  ],
  "securitySchemes": {
    "workspaceKey": {
      "httpAuthSecurityScheme": { "scheme": "Bearer", "bearerFormat": "Casama workspace API key" }
    }
  },
  "securityRequirements": [{ "workspaceKey": [] }]
}
```

La descripción es el comienzo de las instrucciones del bot (hasta 500 caracteres), así que escribe las primeras líneas de sus instrucciones pensando en lectores externos. Un bot que no está publicado responde 404.

## Enviar una tarea a un bot

Cada llamada es un `POST` JSON-RPC 2.0 a `/a2a/{bot id}` con la clave como token bearer. El encabezado `A2A-Version` es opcional; si lo envías, debe ser `1` o `1.x`.

### SendMessage

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" \
  -H "content-type: application/json" \
  -H "a2a-version: 1.0" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "SendMessage",
    "params": {
      "message": {
        "role": "ROLE_USER",
        "messageId": "3e9b6c1a-0f2d-4a8b-9c7e-5d4f3a2b1c0d",
        "parts": [{ "text": "Which invoices from October are still unpaid?" }]
      }
    }
  }'
```

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "task": {
      "id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d",
      "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
      "status": {
        "state": "TASK_STATE_COMPLETED",
        "timestamp": "2026-11-11T21:04:05.000Z",
        "message": {
          "role": "ROLE_AGENT",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }],
          "messageId": "...",
          "contextId": "f0e1d2c3-b4a5-4968-8776-655443322110",
          "taskId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"
        }
      },
      "artifacts": [
        {
          "artifactId": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d-answer",
          "name": "answer",
          "parts": [{ "text": "Three are unpaid: #1031, #1036 and #1040..." }]
        }
      ]
    }
  }
}
```

- El mensaje necesita `role: "ROLE_USER"` y al menos una parte con `text`. Las partes de texto se unen; los demás tipos de partes se ignoran.
- La tarea se convierte en una ejecución dentro de una conversación con el bot, creada por la persona de la clave, así que aparece en la app como cualquier otro chat.
- **Bloqueante por defecto.** La llamada espera hasta 55 segundos a que el bot termine o necesite una aprobación. Si sigue trabajando, recibes la tarea en su estado actual; consulta `GetTask` periódicamente. Pasa `"configuration": {"returnImmediately": true}` en `params` para recibir la tarea al instante.
- **Seguimientos.** Envía el `contextId` de una tarea (debe ser un UUID) en tu siguiente mensaje para continuar la misma conversación, así el bot recuerda lo que hablaron. O envía un `taskId` para continuar la conversación de esa tarea.

### GetTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 2, "method": "GetTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

El resultado es la tarea. La respuesta llega como un artefacto llamado `answer` y como el mensaje de estado final, cuando el estado es `TASK_STATE_COMPLETED`.

| Estado de la ejecución en Casama | Estado de la tarea |
| --- | --- |
| En cola | `TASK_STATE_SUBMITTED` |
| En curso, esperando aprobación, esperando a que una persona tome el control | `TASK_STATE_WORKING` |
| Completada | `TASK_STATE_COMPLETED` |
| Fallida | `TASK_STATE_FAILED` |
| Cancelada | `TASK_STATE_CANCELED` |

Mientras el bot espera a que su propietario apruebe un paso, el estado sigue siendo `TASK_STATE_WORKING` con el mensaje de estado "Waiting for the bot's owner to approve a step." Las aprobaciones ocurren en Casama, no por A2A.

### CancelTask

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 3, "method": "CancelTask",
       "params": {"id": "b7a1c2d3-e4f5-4a6b-8c7d-9e0f1a2b3c4d"}}'
```

Cancela la ejecución y devuelve la tarea como `TASK_STATE_CANCELED`. Una tarea que ya terminó responde con el error `-32002`.

### ListTasks

```sh
curl -s -X POST "https://casama.example.com/a2a/$BOT" \
  -H "authorization: Bearer $CASAMA_KEY" -H "content-type: application/json" \
  -d '{"jsonrpc": "2.0", "id": 4, "method": "ListTasks",
       "params": {"contextId": "f0e1d2c3-b4a5-4968-8776-655443322110", "pageSize": 20}}'
```

Devuelve `{"tasks": [...], "nextPageToken": ""}`: las tareas que la persona de tu clave envió a este bot, de la más reciente a la más antigua, opcionalmente solo las de un `contextId`. `pageSize` va de 1 a 100 (50 por defecto). No hay más páginas.

### Errores

Los errores se devuelven como errores JSON-RPC:

| Código | Estado HTTP | Significado |
| --- | --- | --- |
| `-32600` | 404 | No hay ningún bot publicado con ese id |
| `-32600` | 401 | Clave ausente, revocada o incorrecta, o una clave de otro espacio de trabajo |
| `-32600` | 403 | La persona de la clave no puede usar este bot |
| `-32600` | 200 | No es una solicitud JSON-RPC válida |
| `-32700` | 200 | El cuerpo no es JSON |
| `-32601` | 200 | Método desconocido |
| `-32602` | 200 | Parámetros incorrectos, como un mensaje sin `ROLE_USER` o sin texto |
| `-32001` | 200 | Tarea no encontrada (o no es tuya) |
| `-32002` | 200 | La tarea ya terminó y no se puede cancelar |
| `-32009` | 200 | `A2A-Version` no compatible |
| `-32603` | 200 | Algo falló en el servidor |

## Llamar a agentes externos desde un bot

Cualquier agente que publique una tarjeta de agente A2A 1.0 con una interfaz JSON-RPC puede convertirse en una herramienta para tus bots, incluidos los bots de otro servidor de Casama.

**En la app:** agrega una conexión del tipo **Agente de IA (A2A)**, escribe la dirección del agente o la URL de su tarjeta de agente, y su token de acceso si lo necesita. Luego vincula la conexión a los bots que deban usarla.

**Con la API:** crea una integración con `kind: "a2a"` y luego vincúlala a un bot:

```sh
curl -s -X POST "https://casama.example.com/v1/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "org_id": "'"$ORG"'",
    "kind": "a2a",
    "name": "travel_agent",
    "config": { "url": "https://agents.example.com/travel" },
    "secret": "the-agent-access-token"
  }'

curl -s -X POST "https://casama.example.com/v1/bots/$BOT/integrations" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"integration_id": "<id from the first response>"}'
```

| Campo | Significado |
| --- | --- |
| `name` | Letras minúsculas, dígitos y `_`, empezando con una letra, hasta 40 caracteres |
| `config.url` | La dirección del agente (Casama agrega `/.well-known/agent-card.json`) o la URL completa de su tarjeta de agente (terminada en `.json`) |
| `secret` | Opcional. Se envía como `Authorization: Bearer <secret>`. Se guarda en la bóveda y nunca se devuelve. |

Solo los propietarios y administradores agregan integraciones. Casama lee la tarjeta de agente de inmediato para comprobar la conexión.

### Qué recibe el bot

Una herramienta, `a2a.<name>.send`, descrita a partir de la descripción y las habilidades de la tarjeta de agente, con estas entradas:

| Entrada | Significado |
| --- | --- |
| `task` | Qué hacer, con todo lo que el agente necesita (obligatorio) |
| `context_id` | Continuar una conversación anterior con este agente |
| `task_id` | Responder a una tarea que pidió más información |

La herramienta envía la tarea y luego la revisa cada 1,5 segundos hasta que termina, necesita información o pasan 10 minutos. Devuelve la respuesta del agente (sus artefactos o su último mensaje de estado) y el `context_id` para seguimientos, e indica cuando el agente necesita más información, falló o se negó.

La herramienta es de **riesgo medio**, así que con la autonomía predeterminada el bot puede preguntar antes de usarla, por ejemplo después de leer contenido no confiable. Puedes cambiar su riesgo como el de cualquier herramienta de una conexión. Consulta [Autonomía y aprobaciones](/guide/autonomy).

### Conectar dos servidores de Casama

Para que un bot de un servidor use un bot de otro:

1. En el otro servidor, publica el bot y crea una clave de API del espacio de trabajo.
2. En el tuyo, agrega una conexión A2A con la dirección del bot publicado (`https://other.example.com/a2a/<bot id>`) y la clave como token de acceso.

Para dos personas que confían entre sí, los [bots vinculados](/guide/bots-together#linked-bots) son más sencillos: cada lado invita o acepta en la app, sin publicar ni usar claves. Un vínculo también habla A2A internamente, con su propio token por vínculo en lugar de una clave de API del espacio de trabajo, así que un bot vinculado responde en la misma dirección `/a2a/{bot id}` esté publicado o no.

## Límites

| Qué | Límite |
| --- | --- |
| Espera de `SendMessage` | 55 segundos; después, consulta `GetTask` |
| Tamaño de página de `ListTasks` | 100 (50 por defecto) |
| Descripción de la tarjeta | 500 caracteres |
| Espera de la herramienta de agente externo | 10 minutos |
| Descripción de herramienta a partir de una tarjeta | 1.024 caracteres |
| Partes del mensaje | Solo texto, de entrada y de salida |

## Relacionado

- [MCP alojado](/guide/mcp): la otra forma de usar bots desde fuera, con las mismas claves
- [Conexiones](/guide/connections): agregar y vincular conexiones
- [Autonomía y aprobaciones](/guide/autonomy)
- [Bots que trabajan juntos](/guide/bots-together)
- [API HTTP](/develop/api)
