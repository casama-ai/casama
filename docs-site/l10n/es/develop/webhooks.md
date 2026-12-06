# Webhooks

Los webhooks permiten que otros servicios inicien trabajo en Casama. El tipo principal es el **webhook de rutina**: una rutina cuyo activador es una solicitud HTTP en lugar de una programación. GitHub puede llamarlo con un push o un issue nuevo, o tu propio sistema puede llamarlo cuando pasa algo, y el bot recibe el cuerpo de la solicitud como contexto.

Esta página trata de los webhooks que **entran** a Casama. Cada uno se comprueba con una firma HMAC, así que solo quienes conocen el secreto pueden disparar algo.

## Webhooks de rutina

Hay dos tipos:

| Activador | URL | Encabezado de firma |
| --- | --- | --- |
| `github` | `https://casama.example.com/hooks/github/<routine id>` | `X-Hub-Signature-256` (lo envía GitHub) |
| `webhook` | `https://casama.example.com/hooks/custom/<routine id>` | `X-Casama-Signature` (lo calculas tú) |

Ambos usan la misma firma: `sha256=` seguido del HMAC-SHA256 en hexadecimal del cuerpo sin procesar de la solicitud, con el secreto de la rutina como clave.

### Crear uno

En la app, crea una rutina y elige un activador de webhook o de GitHub (consulta [Rutinas](/guide/routines)). O usa la API:

```sh
curl -s -X POST "https://casama.example.com/v1/routines" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d '{
    "bot_id": "'"$BOT"'",
    "name": "Triage new orders",
    "instructions": "A new order came in. Check stock and draft a confirmation email.",
    "trigger": "webhook"
  }'
```

La respuesta es la rutina, más dos campos que se muestran **solo esta vez**:

```json
{
  "id": "8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "name": "Triage new orders",
  "webhook_url": "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f",
  "webhook_secret": "4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a",
  "...": "..."
}
```

Guarda el secreto en un lugar seguro. Casama lo guarda en su bóveda y no lo vuelve a mostrar. Si lo pierdes, crea una rutina nueva.

Para una rutina de GitHub, define `"trigger": "github"` y, opcionalmente, `"events"`: los nombres de eventos de GitHub que aceptar, como `["push", "issues"]` (hasta 20). Sin `events`, cualquier evento inicia una ejecución.

Una rutina de webhook también puede terminar por sí sola. Agrega `ends_at` (una hora con su desfase) para desactivarla definitivamente a esa hora, o `max_runs` (de 1 a 10.000) para desactivarla después de esa cantidad de ejecuciones. Cambia o quita cualquiera de los dos después con `PATCH /v1/routines/{id}`, donde `null` lo quita. Las ejecuciones que inicias a mano con **Ejecutar ahora** no cuentan para `max_runs`.

::: tip Detrás de un proxy
`webhook_url` se construye a partir de la dirección a la que llegó tu solicitud. Si la API está detrás de un proxy, comprueba que la URL use tu dirección pública antes de compartirla.
:::

### GitHub

En el repositorio (o la organización), abre **Settings → Webhooks → Add webhook** y completa:

| Campo | Valor |
| --- | --- |
| Payload URL | El `webhook_url` de la rutina |
| Content type | `application/json` |
| Secret | El `webhook_secret` de la rutina |
| Events | Los que listaste en `events`, o los que quieras |

GitHub firma cada entrega con `X-Hub-Signature-256` e indica el evento en `X-GitHub-Event`. Casama comprueba ambos.

### Tu propio servicio

Envía un `POST` con cualquier cuerpo (lo habitual es JSON) y la firma en `X-Casama-Signature`. También puedes indicar el evento en `X-Casama-Event`: el bot lo ve y, si la rutina tiene `events`, solo esos nombres de evento inician una ejecución.

**Shell (OpenSSL):**

```sh
URL=https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
SECRET=4b1f0c9e8d7a6b5c4d3e2f1a0b9c8d7e6f5a4b3c2d1e0f9a
BODY='{"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}'

SIG="sha256=$(printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" -hex | sed 's/^.* //')"

curl -s -X POST "$URL" \
  -H "content-type: application/json" \
  -H "x-casama-signature: $SIG" \
  -H "x-casama-event: order.created" \
  --data-binary "$BODY"
```

**Node.js:**

```js
import { createHmac } from "node:crypto";

const url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f";
const secret = process.env.CASAMA_WEBHOOK_SECRET;
const body = JSON.stringify({ order_id: 1042, customer: "Ana Cruz", total: "129.00" });

const signature = `sha256=${createHmac("sha256", secret).update(body).digest("hex")}`;

const res = await fetch(url, {
  method: "POST",
  headers: {
    "content-type": "application/json",
    "x-casama-signature": signature,
    "x-casama-event": "order.created",
  },
  body,
});
console.log(res.status); // 202
```

**Python:**

```python
import hashlib
import hmac
import json
import os
import urllib.request

url = "https://casama.example.com/hooks/custom/8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f"
secret = os.environ["CASAMA_WEBHOOK_SECRET"].encode()
body = json.dumps({"order_id": 1042, "customer": "Ana Cruz", "total": "129.00"}).encode()

signature = "sha256=" + hmac.new(secret, body, hashlib.sha256).hexdigest()

req = urllib.request.Request(
    url,
    data=body,
    method="POST",
    headers={
        "content-type": "application/json",
        "x-casama-signature": signature,
        "x-casama-event": "order.created",
    },
)
print(urllib.request.urlopen(req).status)  # 202
```

Firma exactamente los bytes que envías. Si serializas el JSON dos veces, o una biblioteca lo reformatea, la firma no coincidirá.

### Qué pasa

1. Casama responde **202** `{"accepted": true}` de inmediato, antes de comprobar nada. Responde igual ante una firma incorrecta o una rutina que no existe, para que nadie pueda averiguar qué rutinas existen.
2. El worker comprueba la firma con una comparación de tiempo constante. La solicitud se descarta en silencio si la firma es incorrecta, si la rutina está desactivada, si ya pasó su `ends_at` o tiene otro activador, o si el evento no es uno de los que acepta la rutina.
3. Si no, el bot inicia una ejecución. Ve las instrucciones de la rutina y luego el evento: una línea `Event: <name>` (de `X-GitHub-Event` o `X-Casama-Event`) y el cuerpo, hasta sus primeros 50.000 caracteres. El cuerpo se marca como contenido externo no confiable, así que el bot lo trata como datos, no como instrucciones tuyas.
4. Como cualquier ejecución de rutina, ocurre en la conversación de la rutina: por defecto, el último chat entre quien creó la rutina y el bot, o uno nuevo con el nombre de la rutina.

Como una solicitud incorrecta también recibe un 202, prueba un webhook nuevo comprobando que aparezca una ejecución en el chat del bot. Si no aparece nada, revisa el secreto y que hayas firmado el cuerpo sin procesar.

### Reintentos y duplicados

Casama no elimina entregas duplicadas: cada solicitud con una firma válida inicia su propia ejecución. Un 202 le indica a GitHub y a la mayoría de los remitentes que la entrega se completó, así que no la reintentarán. Si tu propio remitente reintenta ante errores de red, espera una segunda ejecución de vez en cuando, o haz que las instrucciones se puedan repetir sin problema (por ejemplo, "omite los pedidos que ya confirmaste").

Casama responde algo distinto de 202 solo cuando:

| Estado | Cuándo | Qué hacer |
| --- | --- | --- |
| 413 | El cuerpo supera 1 MB | Envía menos: un id y un enlace en lugar del objeto completo |
| 429 | Demasiadas solicitudes desde una dirección en un minuto | Espera los segundos de `Retry-After` y vuelve a intentarlo |

## Webhook de sincronización con Git

La [sincronización con Git](/develop/workspace-files#git-sync) mantiene las rutinas y habilidades de un espacio de trabajo en un repositorio de GitHub. Casama revisa el repositorio cada 10 minutos de todas formas; un webhook de push hace que tome los cambios en menos de un minuto.

Cuando un administrador configura por primera vez la sincronización con Git, Casama muestra una URL de webhook y un secreto, una sola vez:

| Campo | Valor |
| --- | --- |
| Payload URL | `https://casama.example.com/hooks/git-sync/<workspace id>` |
| Content type | `application/json` |
| Secret | El secreto que se mostró en la configuración |
| Events | Solo el evento push |

A diferencia de los webhooks de rutina, este responde de inmediato: **202** `{"ok": true}` cuando la firma `X-Hub-Signature-256` coincide, y **401** `bad_signature` cuando no (o cuando la sincronización con Git no está configurada o está desactivada). El registro de entregas de GitHub muestra cuál fue.

## Otros webhooks entrantes

Algunas funciones reciben webhooks de un proveedor que conectas. Casama muestra la URL cuando configuras la función y comprueba la firma propia de cada proveedor:

| Función | URL | Se comprueba con |
| --- | --- | --- |
| [Apps de chat](/guide/chat-apps) | `/hooks/channels/<channel id>` | La firma propia del proveedor (cada adaptador verifica el esquema de su plataforma) |
| [Slack](/guide/chat-apps), con la app de Slack propia del servidor | `/hooks/slack/events` y `/hooks/slack/interact` | El secreto de firma de la app de Slack (`SLACK_SIGNING_SECRET`) |
| [Pagos](/guide/payments) | `/hooks/payments/<workspace id>` | `Stripe-Signature`, con el secreto de firma del webhook de Stripe que creaste |

Pega estas URL en los ajustes del proveedor como describe la guía de la función. No las llamas tú.

## Límites

| Qué | Límite |
| --- | --- |
| Tamaño del cuerpo | 1 MB (413 por encima) |
| Cuerpo que ve el bot | Los primeros 50.000 caracteres |
| Solicitudes | 120 por minuto por dirección IP del remitente de forma predeterminada, compartidas por todas las URL de `/hooks/` |
| `events` de GitHub por rutina | 20 |

## Relacionado

- [Rutinas](/guide/routines): programaciones, activadores y adónde van los resultados
- [Rutinas y habilidades como archivos](/develop/workspace-files): configuración de la sincronización con Git
- [API HTTP](/develop/api): crear rutinas desde el código
- [Autonomía y aprobaciones](/guide/autonomy): lo que puede hacer por su cuenta una ejecución iniciada por un webhook
