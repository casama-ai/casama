# API HTTP

Todo lo que hacen las apps de Casama pasa por una sola API HTTP, y tú también puedes llamarla: desde un script de shell, un servicio de backend o tu propia app. Esta página cubre lo que todas las solicitudes tienen en común (autenticación, errores, límites de frecuencia, idempotencia) y cómo seguir el trabajo de un bot en vivo. Para cada endpoint y esquema, consulta la [referencia de la API](/api/).

Las rutas se definen una sola vez, como esquemas Zod en `packages/contracts`, y el documento OpenAPI se genera a partir de ellos. Así, la referencia, el cliente de Dart y el servidor no pueden desincronizarse.

## URL base y versiones

Usa la dirección de la API de tu servidor, por ejemplo `https://casama.example.com`. Todas las rutas están bajo `/v1`:

```sh
curl https://casama.example.com/v1/config
```

| Ruta | Qué es |
| --- | --- |
| `/v1/...` | La API |
| `/openapi.json` | El documento OpenAPI 3.1 de este servidor |
| `/docs` | Una referencia interactiva generada a partir de ese documento |
| `/healthz` | `{"status":"ok"}` mientras el proceso está activo |
| `/readyz` | 200 cuando la base de datos y las demás dependencias responden, 503 cuando no |

El prefijo `/v1` solo cambia con cambios incompatibles. Dentro de `/v1` pueden aparecer en cualquier momento campos, endpoints y tipos de evento nuevos, así que ignora los campos que no conozcas. La versión del servidor está en `api_version` de `GET /v1/config` y en `info.version` de `/openapi.json`.

## Configuración pública

`GET /v1/config` no necesita iniciar sesión. Le dice a un cliente todo lo que necesita además de la dirección de la API:

```sh
curl -s https://casama.example.com/v1/config
```

```json
{
  "product_name": "Casama",
  "api_version": "0.1.0",
  "supabase_url": "https://auth.casama.example.com",
  "supabase_anon_key": "eyJhbGciOi...",
  "billing_enabled": false,
  "default_models": { "openrouter": "...", "openai": "..." },
  "default_reasoning_effort": "medium"
}
```

| Campo | Significado |
| --- | --- |
| `supabase_url`, `supabase_anon_key` | Dónde y cómo iniciar sesión (ver abajo) |
| `billing_enabled` | Si los planes y los muros de pago se aplican en este servidor |
| `default_models` | El id del modelo predeterminado de cada proveedor de modelos |
| `default_reasoning_effort` | `none`, `low`, `medium`, `high`, `xhigh` o `max` |
| `signup_proofs` | Las pruebas que debe presentar una cuenta nueva, si las hay: `app_check`, `pow` |
| `chatgpt_sign_in` | Si aquí se puede conectar un plan de ChatGPT |
| `wallpapers_enabled` | Si está disponible la búsqueda de fotos para fondos de pantalla |
| `trace_url_template` | Dónde se abre la traza de una ejecución, con `{trace_id}` dentro, o `null` |
| `server_voice` | Funciones de voz que cubren las propias claves del servidor: `live`, `read_aloud`, `dictation` |
| `google_client_ids` | Los ids de cliente de Google que acepta Auth, para la hoja de inicio de sesión propia de Google en las apps |
| `sign_in_codes` | Si este servidor genera códigos para iniciar sesión escaneándolos (ver abajo) |
| `signups_open` | `false` cuando aquí no se pueden crear cuentas nuevas, así que un cliente solo debe ofrecer iniciar sesión |
| `signups_by_invitation` | Si las cuentas nuevas son solo para direcciones de correo que alguien de este servidor invitó. También es `true` mientras el filtro de registro de Casama Cloud está activo |
| `signup_gate` | Solo mientras el filtro de Casama Cloud está activo: `{ "mode": "invite_only", "waitlist_url": "…" }`. Ausente en otro caso |

Los campos posteriores a `default_reasoning_effort` son opcionales y pueden faltar en algunos servidores.

## Autenticación

La API acepta un **token de acceso de Supabase** (un JWT) como token bearer:

```http
Authorization: Bearer eyJhbGciOi...
```

Lo obtienes al iniciar sesión en el servidor de Supabase Auth indicado en `/v1/config`. Casama no tiene su propio endpoint de inicio de sesión; verifica la firma del token y exige `aud=authenticated` y `role=authenticated`.

### Iniciar sesión con correo y contraseña

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}'
```

La respuesta contiene `access_token`, `refresh_token` y `expires_in` (segundos). Envía el token de acceso a Casama. Antes de que caduque, cambia el token de actualización por un par nuevo:

```sh
curl -s "$SUPABASE_URL/auth/v1/token?grant_type=refresh_token" \
  -H "apikey: $ANON_KEY" \
  -H "content-type: application/json" \
  -d '{"refresh_token": "..."}'
```

Son endpoints estándar de Supabase Auth, así que cualquier biblioteca cliente de Supabase también funciona. El [SDK de Dart](/develop/sdk) y la [CLI](/develop/cli) se encargan del inicio de sesión y la actualización por ti, incluidos los códigos de enlace mágico y el inicio de sesión en dos pasos.

::: tip Inicio de sesión en dos pasos
Un espacio de trabajo puede exigir el inicio de sesión en dos pasos a sus propietarios y administradores. Un token de un inicio de sesión solo con contraseña sigue sirviendo para todo lo demás, pero las acciones de administración en ese espacio de trabajo responden 403 con el código `mfa_required` hasta que verifiques un segundo factor (una sesión `aal2`).
:::

### ¿Y las claves de API del espacio de trabajo?

Las claves de API del espacio de trabajo (`ksk_...`, que los administradores crean en los ajustes del espacio de trabajo) no funcionan en `/v1`. Son para el [endpoint MCP alojado](/guide/mcp) y para las llamadas [de agente a agente](/develop/a2a). Para scripts que llaman a la API REST, inicia sesión como una persona (una cuenta dedicada funciona bien) y actualiza el token como se muestra arriba.

### Endpoints sin token

Algunos endpoints no necesitan token bearer:

- `GET /v1/config`, `GET /v1/app-config` (los [ajustes remotos de la app](/self-hosting/operations#remote-app-settings) del propietario) y `GET /v1/signup/challenge`
- `GET /v1/join/preview` y `GET /v1/referral/preview`, que muestran qué abre una invitación antes de unirte
- las [rutas de la lista de espera](#the-waitlist-casama-cloud)
- `POST /v1/auth/pairing-codes/redeem`, que cambia un código de inicio de sesión escaneado por un token de inicio de sesión de un solo uso
- `/healthz` y `/readyz`
- los [webhooks](/develop/webhooks) entrantes bajo `/hooks/`, que comprueban una firma en su lugar

Dos endpoints WebSocket llevan sus propios tokens en lugar de un token bearer: la vista en vivo de una computadora (`GET /v1/computers/{id}/stream`, con el token de `POST /v1/computers/{id}/stream-session`) y la conexión de la computadora de la app de escritorio (`GET /v1/local-computer/connect`).

### Iniciar sesión en otro dispositivo con un código

Cuando `sign_in_codes` es `true` en `/v1/config`, un cliente con la sesión iniciada puede crear un código de un solo uso con `POST /v1/auth/pairing-codes` y mostrarlo como código QR. El otro dispositivo envía el código escaneado a `POST /v1/auth/pairing-codes/redeem` y recibe un token de inicio de sesión de un solo uso. Las apps usan esto para iniciar sesión en un teléfono en un servidor al que se llega a través de [Casama Link](/guide/casama-link).

## La lista de espera (Casama Cloud)

Casama Cloud puede aceptar cuentas nuevas solo por invitación. Las rutas de abajo solo existen allí. Un servidor sin lista de espera, como uno autoalojado, responde a todas ellas con 404 `waitlist_off`. Mientras el filtro está activo, `GET /v1/config` incluye `signup_gate` y `signups_by_invitation: true`.

Sin sesión iniciada. Las dos primeras necesitan un desafío de registro resuelto (consulta `GET /v1/signup/challenge`):

| Ruta | Qué hace | Errores |
| --- | --- | --- |
| `POST /v1/waitlist` | Agrega una dirección de correo a la lista de espera. No envía ningún correo. Responde igual para cualquier dirección | 400 `bad_email`, 400 `disposable_email`, 403 `proof_required`, 404 `waitlist_off`, 429 `too_many_attempts` |
| `POST /v1/waitlist/redeem` | Canjea un código de invitación para una dirección de correo, que después puede registrarse con cualquier método de inicio de sesión. Acepta `email`, o en su lugar un token de ID de Apple o Google (abajo) | 400 `bad_email`, 400 `disposable_email`, 400 `bad_id_token`, 400 `provider_off`, 403 `proof_required`, 404 `invite_not_found`, 404 `waitlist_off`, 429 `too_many_attempts`, 503 cuando no se pueden obtener las claves de Apple o de Google |
| `GET /v1/invites/preview?code=` | Indica qué es un código de invitación y si le queda alguna invitación | 404, 429 |
| `POST /v1/waitlist/leave` | Quita una dirección de la lista de espera, con el token de su correo "You're in" | 400, 404, 429 |

Un código es el código de 6 caracteres de un miembro, un código de campaña, el código de un solo uso de un correo "You're in" (`XXXX-XXXX`, válido para una dirección más) o un enlace de invitación. `kind` en la respuesta es `personal`, `campaign` o `one_time`.

**Con un token de ID.** Para Iniciar sesión con Apple y la hoja de inicio de sesión propia de Google, envía el token de ID en lugar de `email`, y se deja entrar a la dirección que contiene. Así es como una dirección de "Ocultar mi correo" de Apple obtiene una invitación. Después, inicia sesión con el mismo token.

```json
{
  "code": "SHOWHN-DEC8",
  "id_token": "<the ID token>",
  "provider": "apple",
  "token_nonce": "<the raw nonce the token was requested with>",
  "proof": { "challenge": "…", "nonce": "…" },
  "source": "app_ios"
}
```

El servidor comprueba la firma del token con las claves publicadas de Apple o de Google, su emisor, su caducidad y su audiencia (uno de los ids de cliente que acepta Auth: `APPLE_SIGNIN_APP_ID` y `APPLE_SIGNIN_SERVICES_ID` para Apple, `GOOGLE_AUTH_CLIENT_ID` para Google). Cuando el token lleva un claim `nonce`, envía el nonce sin procesar como `token_nonce`: el claim debe ser su SHA-256 en hexadecimal, tal como lo comprueba Auth. Una dirección de Google debe estar verificada.

**Al registrarse.** Un registro puede llevar el código en sus metadatos de usuario, y el hook de registro lo canjea en el momento para la dirección del registro, de la misma forma. Con supabase-js o supabase_flutter es `options.data.invite_code` (`data: { "invite_code": "SHOWHN-DEC8" }`). Un código agotado pone la dirección en la lista de espera y el registro se rechaza con la frase habitual. Un registro por correo sigue necesitando su `signup_proof`, y la prueba se comprueba antes de usar el código.

Solo para propietarios de la instancia:

| Ruta | Qué hace | Errores |
| --- | --- | --- |
| `GET /v1/admin/waitlist` | Cifras, el filtro, el último día del lote diario (`stats.last_batch`) y una página de entradas | 401, 403, 404 |
| `POST /v1/admin/waitlist/admit` | Deja entrar a las entradas elegidas, o a las N siguientes. Entran a medida que se envían sus correos "You're in", nunca más que el número del día | 400, 401, 403, 404 |
| `POST /v1/admin/waitlist/entries` | Deja entrar direcciones a mano | 400, 401, 403, 404 |
| `DELETE /v1/admin/waitlist/entries/{id}` | Elimina una entrada. Una dirección eliminada ya no puede registrarse | 401, 403, 404 |
| `GET /v1/admin/signup-gate` | Lee el filtro de registro | 401, 403, 404 |
| `PUT /v1/admin/signup-gate` | Activa o desactiva el filtro y define su hora de apertura y sus cifras. Los campos omitidos conservan su valor. Surte efecto en 15 segundos | 400, 401, 403, 404 |

**El lote diario.** Con `daily_admit` mayor que 0, una vez al día a partir de `batch_hour_utc` (UTC, 15 por defecto), el worker elige hasta `daily_admit` personas de la lista de espera, nunca más de las que caben en los correos "You're in" del día (`daily_emails_max`). Se salta el día y envía una notificación a los propietarios de la instancia cuando el día anterior fue intenso: en su pico, las computadoras usaron 7/9 de la memoria reservada para ellas (`COMPUTER_HOST_MEMORY_GB`), o el gasto en modelos con la clave de Casama superó el 60% de `OPENROUTER_DAILY_CAP_USD` (50 por defecto). Los propietarios pueden seguir dejando entrar a personas a mano. | `GET /v1/admin/invite-campaigns` | Lista los códigos de invitación de campaña | 401, 403, 404 | | `POST /v1/admin/invite-campaigns` | Crea un código de campaña con un total | 400 `bad_code`, 401, 403, 404, 409 cuando el código ya existe | | `PATCH /v1/admin/invite-campaigns/{code}` | Cambia el total, las fechas o el nombre de un código, o lo desactiva | 400, 401, 403, 404 |

## Errores

Los errores usan detalles de problema [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457), con el tipo de contenido `application/problem+json` y un `code` estable con el que puedes comparar:

```json
{
  "type": "https://casama.ai/problems/validation_failed",
  "title": "Bad Request",
  "status": 400,
  "code": "validation_failed",
  "detail": "Request validation failed",
  "instance": "/v1/conversations",
  "errors": [{ "path": "bot_id", "message": "Invalid UUID" }]
}
```

| Campo | Significado |
| --- | --- |
| `code` | Estable y legible por máquinas. Compara con este, no con `title` ni `detail`. |
| `status` | El estado HTTP, repetido |
| `title` | El nombre estándar del estado |
| `detail` | Una frase para personas. Puede cambiar. |
| `instance` | La ruta de la solicitud |
| `errors` | Para `validation_failed`: una entrada por cada campo incorrecto, con su `path` con puntos |

Códigos comunes:

| Estado | Código | Cuándo |
| --- | --- | --- |
| 400 | `validation_failed` | El cuerpo, la consulta o la ruta no coincidían con el esquema |
| 401 | `unauthorized` | No hay token bearer en una ruta que lo necesita |
| 401 | `invalid_token` | El token está mal formado, caducado o no es un token de usuario |
| 402 | `plan_limit`, `workspace_limit`, `paid_plan_required` | Se alcanzó un límite del plan (solo cuando la facturación está activa) |
| 402 | `out_of_credits` | El espacio de trabajo se quedó sin créditos, así que no arranca una computadora (solo cuando la facturación está activa) |
| 403 | `forbidden` | Tienes la sesión iniciada, pero no puedes hacer esto |
| 403 | `mfa_required` | El espacio de trabajo exige el inicio de sesión en dos pasos para esto |
| 403 | `email_unverified` | Confirma tu dirección de correo antes de iniciar una computadora |
| 403 | `workspace_suspended` | El propietario de la instancia suspendió este espacio de trabajo |
| 403 | `computer_forbidden` | Los archivos de una computadora personal son solo para su propietario y los bots a los que dio permiso |
| 404 | `not_found` | No existe esa ruta |
| 404 | `bot_not_found`, `org_not_found`, `conversation_not_found`, ... | El elemento no existe o no puedes verlo |
| 409 | `run_finished` | Intentaste cancelar una ejecución que ya terminó |
| 409 | `device_offline` | La app de escritorio de una computadora personal no está conectada |
| 409 | `chat_private` | Un chat que contiene datos de un dispositivo personal no se puede compartir públicamente |
| 422 | `idempotency_key_reused` | El `Idempotency-Key` se usó para otra solicitud |
| 429 | `rate_limited` | Demasiadas solicitudes; consulta `Retry-After` |
| 429 | `too_many_links` | El espacio de trabajo alcanzó su número diario de enlaces públicos de la Biblioteca |
| 500 | `internal_error` | Un error del servidor. Vuelve a intentarlo más tarde; el servidor lo registró. |
| 503 | `computer_unavailable` | No se pudo llegar a la computadora del bot (se está deteniendo, despertando o reiniciando). Vuelve a intentarlo en un momento. |
| 503 | `capacity_full` | El servidor no tiene espacio para iniciar otra computadora ahora mismo. Vuelve a intentarlo en unos minutos. |

Cada respuesta lleva un encabezado `x-request-id`. Envía tu propio `x-request-id` para relacionar una solicitud con tus registros, e inclúyelo cuando reportes un problema.

## Límites de frecuencia

Las solicitudes a `/v1/*` y `/hooks/*` se limitan por minuto, por usuario con sesión iniciada (o por dirección IP del cliente si no hay token). El valor predeterminado es 120 solicitudes por minuto; quienes autoalojan lo cambian con `RATE_LIMIT_PER_MINUTE`.

Por encima del límite, la API responde 429 con el código `rate_limited` y un encabezado `Retry-After` en segundos. Espera ese tiempo y vuelve a intentarlo.

La ventana es un minuto fijo que se guarda en la memoria del proceso de la API, así que un servidor que ejecuta varios procesos de la API cuenta cada uno por separado. Las rutas de [Casama Link](/guide/casama-link) bajo `/link/`, a las que llaman los servidores autoalojados, tienen diez veces el límite.

## Claves de idempotencia

Los errores de red ocurren. Para reintentar un `POST`, `PUT`, `PATCH` o `DELETE` sin hacerlo dos veces, envía un encabezado `Idempotency-Key` con un valor que generes una vez por acción (un UUID funciona bien):

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -H "idempotency-key: 6f1c2b7e-4c1a-4f0e-9a43-2b8d0f7c9e11" \
  -d '{"text": "Draft the weekly update"}'
```

- Se guarda la primera respuesta que no sea un error del servidor (estado inferior a 500), y un reintento con la misma clave recibe el mismo estado y cuerpo, con el encabezado `idempotent-replayed: true`.
- Las claves pertenecen al usuario con sesión iniciada y se guardan durante 24 horas.
- Reutilizar una clave para otro método u otra ruta responde 422 `idempotency_key_reused`.
- Las claves tienen hasta 255 caracteres; una más larga responde 400 `validation_failed`. Las solicitudes sin token y las solicitudes `GET` ignoran el encabezado.

## Listas y paginación

La mayoría de los endpoints de listas devuelven todo lo que puedes ver en una sola respuesta, dentro de un objeto:

```json
{ "items": [ { "id": "..." } ] }
```

Algunas listas van paginadas, cada una de la forma que mejor le conviene:

| Lista | Cómo paginar |
| --- | --- |
| Eventos de una ejecución (`GET /v1/runs/{id}/events`) | Por número de secuencia: `after_seq` y `limit` (ver [abajo](#read-events-after-the-fact)) |
| La Biblioteca (`GET /v1/creations`) | Por cursor: devuelve el `next_cursor` de la respuesta como `cursor` hasta que sea `null` |
| Los mensajes de un chat (`GET /v1/conversations/{id}/thread`) | Sin `limit`, toda la rama. Con `limit` (hasta 500), los mensajes más recientes; agrega `before=<message id>` para la página anterior |

La [referencia de la API](/api/) lista los parámetros de cada endpoint.

## Ejecuciones y eventos en vivo

Cuando envías un mensaje, el bot inicia una **ejecución**: una pieza de trabajo, desde leer tu mensaje hasta su respuesta final. Cada paso de una ejecución es un **evento**, guardado en orden. Puedes leerlos después o recibirlos en streaming mientras la ejecución avanza.

### El sobre del evento

```json
{
  "v": 1,
  "run_id": "0b9e7c52-1f0a-4a4e-9d2c-6f3f1b0d8a11",
  "seq": 7,
  "ts": "2026-11-11T21:04:05.123Z",
  "bot_id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80",
  "type": "message.delta",
  "payload": { "message_id": "c1f9...", "text": "Here's the draft" }
}
```

| Campo | Significado |
| --- | --- |
| `v` | Versión del protocolo, actualmente `1` |
| `run_id`, `bot_id` | Qué ejecución, qué bot |
| `seq` | 1, 2, 3, ... por ejecución, sin huecos |
| `ts` | Cuándo ocurrió |
| `type` | El tipo de evento |
| `payload` | Depende de `type` |

Ignora los tipos de evento que no conozcas: se agregan nuevos sin cambiar de versión.

### Tipos de evento

Los que importan a la mayoría de los clientes:

| Tipo | Contenido | Significado |
| --- | --- | --- |
| `run.started` | `trigger`, `model`, `computer_id` | Empezó la ejecución |
| `message.delta` | `message_id`, `text` | Un fragmento de la respuesta del bot; agrega `text` al final |
| `message.completed` | `message_id`, `content` | La respuesta está completa; `content` es la lista completa de partes |
| `tool.started` | `call_id`, `tool`, `args_redacted` | El bot empezó a usar una herramienta |
| `tool.output` | `call_id`, `chunk` | Salida de una herramienta en curso, como un comando de shell |
| `tool.completed` | `call_id`, `result_preview`, `artifact_path`, `duration_ms` | La herramienta terminó |
| `tool.failed` | `call_id`, `error_code`, `message` | La herramienta falló; la ejecución normalmente continúa |
| `approval.requested` | `approval_id`, `tool`, `args_redacted`, `risk`, `expires_at` | El bot espera a que alguien apruebe un paso |
| `approval.resolved` | `approval_id`, `decision`, `decided_by` | `approved`, `denied` o `expired` |
| `usage` | `tokens_in`, `tokens_out`, `cost_usd` | Totales acumulados de la ejecución |
| `notice` | `code`, `message` | Algo que la persona debería saber sobre la ejecución |
| `run.completed` | `final_message_id` | Terminada. El último evento. |
| `run.failed` | `error_code`, `message` | Fallida. El último evento. |
| `run.cancelled` | `cancelled_by` | Cancelada. El último evento. |

Otros que puedes ver: `secret.requested` y `secret.resolved` (el bot pidió un secreto), `takeover.requested` y `takeover.resolved` (el bot pidió a una persona que tome el control de su computadora), `lease.changed`, `computer.state`, `checkpoint.created`, `subrun.started` y `subrun.completed` (trabajo delegado a un ayudante), `memory.written`, `skill.loaded`, `model.fallback`, `device.access_requested`, `device.data_used`, `local_mcp.sign_in_needed` (un servidor en la computadora de la persona necesita que inicie sesión), `mcp.question` y `mcp.question_resolved` (un servidor MCP conectado le preguntó algo a la persona; responde con `POST /v1/mcp-questions/{id}/answer`), `ui.shown` (una tarjeta interactiva en el chat) y `screen.pointer` (dónde va a hacer clic o escribir el bot en la pantalla de su propia computadora: `x` e `y` en una imagen de `width` por `height`, enviado justo antes del paso, para dibujar un cursor sobre la pantalla). La [referencia de la API](/api/) tiene cada contenido como esquema (`RunEvent`).

### Leer los eventos después

```sh
curl -s "$API/v1/runs/$RUN/events?after_seq=0&limit=500" \
  -H "authorization: Bearer $TOKEN"
```

```json
{ "items": [ { "v": 1, "seq": 1, "type": "run.started", "...": "..." } ], "run_status": "running" }
```

`after_seq` (0 por defecto) devuelve los eventos con un `seq` mayor. `limit` va de 1 a 1000 (500 por defecto). Para paginar, vuelve a llamar con `after_seq` igual al último `seq` que recibiste. `run_status` es el estado actual de la ejecución: `queued`, `running`, `waiting_approval`, `waiting_takeover`, `completed`, `failed` o `cancelled`.

### Recibir eventos en vivo (SSE)

Envía `Accept: text/event-stream` al mismo endpoint para recibir un flujo de [eventos enviados por el servidor](https://html.spec.whatwg.org/multipage/server-sent-events.html):

```sh
curl -sN "$API/v1/runs/$RUN/events" \
  -H "authorization: Bearer $TOKEN" \
  -H "accept: text/event-stream"
```

```text
event: run_event
data: {"v":1,"run_id":"0b9e...","seq":1,"ts":"...","bot_id":"5d0c...","type":"run.started","payload":{...}}
id: 1

event: run_event
data: {"v":1,"run_id":"0b9e...","seq":2,"ts":"...","bot_id":"5d0c...","type":"message.delta","payload":{...}}
id: 2

event: ping
data: {}
```

- El flujo envía primero todos los eventos guardados después de `after_seq` y luego los eventos en vivo a medida que ocurren.
- Cada `run_event` tiene el `seq` del evento como su `id` de SSE.
- Mientras no pasa nada, llega un evento `ping` cada 15 segundos. Ignóralo.
- El servidor cierra el flujo después de `run.completed`, `run.failed` o `run.cancelled`. Si la ejecución ya había terminado, recibes los eventos guardados y luego el flujo se cierra.

**Reconexión.** Si la conexión se cae, vuelve a conectarte con el encabezado `Last-Event-ID` igual al último `seq` que procesaste (o con `?after_seq=`). Recibes exactamente los eventos que te perdiste. Los eventos se guardan antes de enviarse, así que no se pierde nada ni se envía nada dos veces si llevas la cuenta de `seq`. `watchRun` del SDK de Dart lo hace por ti, con reintentos espaciados.

::: details Apps: Supabase Realtime
La app de Casama recibe los eventos en vivo mediante Supabase Realtime (tema privado `run:<run id>`) y rellena los huecos con `GET /v1/runs/{id}/events?after_seq=`. SSE es la opción más sencilla para scripts y servidores.
:::

### Aprobaciones

Cuando una ejecución espera en un evento `approval.requested`, una persona con acceso la aprueba o la rechaza:

```sh
curl -s -X POST "$API/v1/approvals/$APPROVAL/decision" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"decision": "approved"}'
```

`decision` es `approved` o `denied`; agrega `"always_allow": true` para dejar de preguntar por esta herramienta en este bot. Rechazar hace fallar solo ese paso, y el bot sigue adelante. Las aprobaciones del bot de administración (herramientas llamadas `admin.*`) requieren una sesión normal iniciada de un propietario de la instancia y no se pueden permitir siempre ([el bot de administración](/guide/workspaces#the-admin-bot)); `GET` y `PUT /v1/admin/admin-bot` leen y definen qué bot es. `GET /v1/approvals?org_id=...&status=pending` lista lo que está pendiente. Consulta [Autonomía y aprobaciones](/guide/autonomy) para ver cómo el riesgo decide qué pide aprobación.

### Cancelar una ejecución

```sh
curl -s -X POST "$API/v1/runs/$RUN/cancel" -H "authorization: Bearer $TOKEN"
```

La API responde 202 con la ejecución, y el worker la detiene (junto con las ejecuciones de ayudantes que haya iniciado) en unos dos segundos. Después, la ejecución termina con un evento `run.cancelled`. Cancelar una ejecución que ya terminó responde 409 `run_finished`.

## La Biblioteca

Todo lo que crean los bots y que puedes volver a abrir (páginas, imágenes, videos, sonidos, documentos y archivos guardados) es una **creación**, y aparece en la Biblioteca. Lista las creaciones de un espacio de trabajo, de la más reciente a la más antigua:

```sh
curl -s "$API/v1/creations?org_id=$ORG&kind=document&limit=20" -H "authorization: Bearer $TOKEN" |
  jq '{next_cursor, items: [.items[] | {id, kind, title, bot_name}]}'
```

Filtra con `kind` (`page`, `image`, `video`, `audio`, `document` o `file`), `bot_id`, `conversation_id`, `project_id`, `pinned=true` o un término de búsqueda en `q`. `sort=opened` lista lo que abriste más recientemente. `limit` va de 1 a 100 (40 por defecto).

Lee una con `GET /v1/creations/{id}`. Sus bytes vienen de `GET /v1/creations/{id}/content` (imágenes, videos y sonido; admite un rango de bytes), su imagen de tarjeta de `/cover` cuando `has_cover` es true, y el PDF de un documento de `/preview` cuando `has_preview` es true.

Cambia quién puede verla con `PATCH`:

```sh
curl -s -X PATCH "$API/v1/creations/$CREATION" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{"visibility": "public"}' | jq -r .public_url
```

`visibility` es `private`, `workspace` (todos los miembros) o `public` (cualquiera con el enlace). El enlace público aparece en `public_url` solo en esta respuesta; volver a hacerla pública da un enlace nuevo y el anterior deja de funcionar. El mismo `PATCH` le cambia el nombre (`title`), la fija (`pinned`) o la archiva en un proyecto (`project_id`). `DELETE` la oculta de inmediato, y `POST /v1/creations/{id}/restore` la recupera dentro de 30 días.

Un enlace público abre un visor de solo lectura en la dirección de páginas del servidor, sin scripts. Las imágenes, videos, sonidos y PDF se muestran en la página; cualquier otro archivo se descarga.

## Exportar o compartir un chat

Descarga un chat como Markdown (predeterminado) o JSON. Solo contiene lo que puedes ver:

```sh
curl -s "$API/v1/conversations/$CONVERSATION/export?format=json" \
  -H "authorization: Bearer $TOKEN" -o chat.json
```

Crea un enlace público de solo lectura:

```sh
curl -s -X POST "$API/v1/conversations/$CONVERSATION/share" -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" -d '{"public": true}'
```

```json
{ "url": "https://pages.casama.example.com/t/..." }
```

Solo la persona que inició el chat, o alguien que administra su bot, puede compartirlo. Compartirlo de nuevo da un enlace nuevo; `{"public": false}` desactiva el enlace y devuelve `{"url": null}`. Un chat que contiene datos personales de un dispositivo responde 409 `chat_private`.

## Reacciones

Reacciona a un mensaje con un emoji, como lo hace la app. Una reacción por persona y mensaje: otro emoji reemplaza el tuyo.

```sh
curl -s -X PUT "$API/v1/conversations/$CONVERSATION/messages/$MESSAGE/reaction" \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" -d '{"emoji": "👍"}'
```

```json
{ "message_id": "…", "reactions": [{ "emoji": "👍", "count": 2, "mine": true, "users": ["…"], "bots": [] }] }
```

`DELETE` en la misma ruta quita la tuya. `GET …/messages/$MESSAGE/reactions` lista todas las reacciones con el nombre y la imagen de la persona o del bot. Cada mensaje de `GET /v1/conversations/{id}/thread` incluye sus `reactions`, agrupadas por emoji, de la más usada a la menos; `users` contiene las primeras 20 personas.

Una reacción nunca inicia una ejecución; el bot la ve la próxima vez que trabaja en el chat. Errores: 400 `invalid_emoji` cuando el texto no es exactamente un emoji, 400 `not_reactable` para pasos de herramientas y otros mensajes que las personas no leen, 404 `message_not_found` y 429 `rate_limited` a partir de 60 cambios por minuto. Las apps que siguen un chat reciben una difusión `message_reaction` en su tema de Realtime.

## Orientarte

La [referencia de la API](/api/) agrupa los endpoints por etiqueta. Los grupos principales:

| Área | Rutas |
| --- | --- |
| Espacios de trabajo, miembros, invitaciones, ajustes | `/v1/orgs`, `/v1/orgs/{id}/...`, `/v1/join`, `/v1/me` |
| Los bots y su memoria | `/v1/bots`, `/v1/bots/{id}/...` |
| Chats y ejecuciones | `/v1/conversations`, `/v1/runs`, `/v1/approvals`, `/v1/search` |
| Rutinas, tickets, seguimientos | `/v1/routines`, `/v1/tasks`, `/v1/watchers` |
| Computadoras | `/v1/computers`, `/v1/local-devices` |
| La Biblioteca y las páginas | `/v1/creations`, `/v1/pages`, `/v1/projects` |
| Conexiones y claves de modelos | `/v1/integrations`, `/v1/apps`, `/v1/credentials` |
| Habilidades y plugins | `/v1/skills`, `/v1/plugins` |
| Uso y facturación | `/v1/usage`, `/v1/orgs/{id}/billing` |
| Casama Link | `/v1/orgs/{id}/link/...`, `/v1/admin/remote-access` |
| Propietario de la instancia | `/v1/admin/...` |

## Recorrido: chatear con un bot desde la shell

Esto lo junta todo con `curl` y `jq`. Necesitas una cuenta en el servidor y un bot que puedas usar.

**1. Inicia sesión.**

```sh
API=https://casama.example.com
CONFIG=$(curl -s "$API/v1/config")
SUPABASE_URL=$(echo "$CONFIG" | jq -r .supabase_url)
ANON_KEY=$(echo "$CONFIG" | jq -r .supabase_anon_key)

TOKEN=$(curl -s "$SUPABASE_URL/auth/v1/token?grant_type=password" \
  -H "apikey: $ANON_KEY" -H "content-type: application/json" \
  -d '{"email": "ana@example.com", "password": "correct-horse-battery"}' | jq -r .access_token)
AUTH="authorization: Bearer $TOKEN"
```

**2. Busca tu espacio de trabajo y tu bot.**

```sh
ORG=$(curl -s "$API/v1/orgs" -H "$AUTH" | jq -r '.items[0].id')
curl -s "$API/v1/bots?org_id=$ORG" -H "$AUTH" | jq -r '.items[] | "\(.id)  \(.name)"'
BOT=5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80   # pick one from the list
```

**3. Inicia una conversación.**

```sh
CONVERSATION=$(curl -s -X POST "$API/v1/conversations" -H "$AUTH" \
  -H "content-type: application/json" \
  -d "{\"bot_id\": \"$BOT\", \"title\": \"From the shell\"}" | jq -r .id)
```

**4. Envía un mensaje.** La API responde 202 con la ejecución que inició.

```sh
RUN=$(curl -s -X POST "$API/v1/conversations/$CONVERSATION/messages" -H "$AUTH" \
  -H "content-type: application/json" \
  -H "idempotency-key: $(uuidgen)" \
  -d '{"text": "What can you do for me? Answer in three bullets."}' | jq -r .run_id)
```

La respuesta también tiene `message_id` y `conversation_id`. Si el bot ya estaba trabajando en esta conversación, `joined` es `true` y `run_id` es esa ejecución: lee tu mensaje antes de su siguiente paso.

**5. Recibe la ejecución en streaming** e imprime la respuesta a medida que llega:

```sh
curl -sN "$API/v1/runs/$RUN/events" -H "$AUTH" -H "accept: text/event-stream" |
  while IFS= read -r line; do
    case "$line" in
      data:*)
        json=${line#data: }
        case $(echo "$json" | jq -r '.type // empty') in
          message.delta) printf '%s' "$(echo "$json" | jq -r .payload.text)" ;;
          tool.started)  echo; echo "[tool] $(echo "$json" | jq -r .payload.tool)" ;;
          run.failed)    echo; echo "failed: $(echo "$json" | jq -r .payload.message)" ;;
          run.completed) echo ;;
        esac ;;
    esac
  done
```

**6. Revisa el resultado.** `GET /v1/runs/{id}` devuelve el estado, los tokens, el costo y cualquier error de la ejecución; `GET /v1/conversations/{id}/thread` devuelve los mensajes de la conversación, del más antiguo al más reciente.

```sh
curl -s "$API/v1/runs/$RUN" -H "$AUTH" | jq '{status, tokens_in, tokens_out, cost_usd, error}'
```

## Límites

| Qué | Límite |
| --- | --- |
| Solicitudes | 120 por minuto por usuario o dirección IP de forma predeterminada (`RATE_LIMIT_PER_MINUTE`) |
| `Idempotency-Key` | 255 caracteres; se guarda 24 horas |
| `text` del mensaje | 100.000 caracteres |
| Adjuntos por mensaje | 10 |
| Eventos de ejecución por página | 1.000 (500 por defecto) |
| Elementos de la Biblioteca por página | 100 (40 por defecto) |
| Mensajes de chat por página | 500 |
| Enlaces públicos nuevos de la Biblioteca | 20 por espacio de trabajo al día |
| Bots en un chat grupal | 10 |

## Relacionado

- [Referencia de la API](/api/): todos los endpoints y esquemas
- [SDK de Dart](/develop/sdk): un cliente tipado con inicio de sesión y `watchRun`
- [CLI](/develop/cli): la misma API desde tu terminal
- [Webhooks](/develop/webhooks): inicia rutinas desde otros servicios
- [Agente a agente (A2A)](/develop/a2a): llama a bots con claves de API del espacio de trabajo
- [MCP alojado](/guide/mcp): usa bots desde apps de IA
