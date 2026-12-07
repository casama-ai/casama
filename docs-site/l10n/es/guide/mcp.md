# Conectar apps de IA a Casama (MCP)

Casama es un servidor MCP, así que apps de IA como Claude, ChatGPT, Gemini CLI, Cursor y otros clientes MCP pueden listar tus bots, darles tareas y leer los resultados. Úsalo cuando trabajas en otra app de IA y quieres que un bot de Casama, con su propia computadora, memoria y herramientas, haga parte del trabajo.

Hay dos formas de conectarse:

| | Alojado, por URL | Local, por stdio |
| --- | --- | --- |
| Dirección | `https://<your Casama API>/mcp` (HTTP con streaming) | El comando `casama-mcp` de `@casama/mcp` |
| Ideal para | Apps que solo aceptan una URL: apps de IA web y móviles, conectores personalizados | Herramientas de programación de escritorio |
| Inicio de sesión | OAuth, o una clave de API del espacio de trabajo | Tu sesión de `casama login`, o `CASAMA_TOKEN` |
| Alcance | Un espacio de trabajo | Todos los espacios de trabajo a los que perteneces |

Ambas ofrecen las mismas herramientas, y las aprobaciones, las reglas de acciones y los presupuestos de tus bots se aplican en los dos casos.

¿Estás creando algo sobre Casama? Las [herramientas de documentación](#docs-tools-for-building-on-casama) permiten que un agente de código busque en esta documentación y en la referencia de la API, sin iniciar sesión.

Esta página trata de las apps de IA que usan Casama. Para que tus bots usen otros servidores MCP como herramientas, consulta [Conexiones](/guide/connections).

<ReelEmbed id="i1" />

## Encontrar tu dirección

1. Abre **Ajustes → Ajustes del espacio de trabajo** y abre **Avanzado**.
2. En **Conectar apps de IA**, copia la dirección.

Es la dirección de tu API seguida de `/mcp`, por ejemplo `https://api.example.com/mcp`. Quienes autoalojan pueden fijar la dirección anunciada con `PUBLIC_API_URL`; si no, Casama usa la dirección por la que llegó la solicitud.

## Agregar Casama a tu app de IA

En Casama Cloud la dirección es `https://api.casama.ai/mcp`. En tu propio servidor, usa [tu dirección](#find-your-address). Cada app de abajo inicia sesión con OAuth: eliges el espacio de trabajo y tocas **Permitir** en Casama, como en [Alojado con OAuth](#hosted-with-oauth-recommended).

| App | Dónde agregarlo |
| --- | --- |
| Claude (claude.ai y la app de escritorio) | **Settings → Connectors → Add custom connector**. Ponle un nombre (Casama) y la dirección, y luego **Connect**. |
| ChatGPT | Activa el modo de desarrollador en **Settings → Apps → Advanced settings** y luego crea una app con la dirección y el inicio de sesión con OAuth. |
| Gemini (la app de Gemini) | Activa **Developer Mode** en los ajustes de la app de Gemini y luego agrega un servidor MCP remoto con la dirección. Consulta [Usar Casama en Gemini](#use-casama-in-gemini). |
| Gemini CLI | `gemini extensions install https://github.com/casama-ai/casama-gemini`, o `gemini mcp add --transport http casama https://api.casama.ai/mcp`. Luego `/mcp auth casama`. |
| Claude Code | `claude mcp add --transport http casama https://api.casama.ai/mcp` y luego `/mcp` para iniciar sesión. |
| VS Code (Copilot) | `code --add-mcp '{"name":"casama","type":"http","url":"https://api.casama.ai/mcp"}'` |
| Cursor | Agrega la dirección en `mcpServers` dentro de `~/.cursor/mcp.json` como `"url"`. |

Los nombres de los menús cambian a medida que estas apps se actualizan; busca “connectors”, “apps” o “MCP servers”. Las apps que no pueden iniciar sesión con OAuth pueden usar una [clave de API](#hosted-with-an-api-key).

Pruébalo con una solicitud como:

- “Lista mis bots de Casama.”
- “Pídele a mi bot de investigación que compare tres CRM para una panadería de cinco personas y me dé una tabla.”
- “¿Alguno de mis bots de Casama tiene pasos esperando mi aprobación?”

## Alojado con OAuth (recomendado)

1. En tu app de IA, agrega un conector personalizado o un servidor MCP remoto y dale la dirección:

   ```text
   https://api.example.com/mcp
   ```

2. La app encuentra sola el inicio de sesión de Casama, se registra y abre Casama en tu navegador.
3. En la pantalla que dice que la app quiere usar Casama, elige el **Espacio de trabajo** y toca **Permitir** (o **Rechazar**).
4. Cuando veas **Listo. Ya puedes volver a la app de IA.**, vuelve a la app.

La app actúa como tú, solo en ese espacio de trabajo. Su token de acceso dura una hora. La app lo renueva con un token de actualización que dura 60 días y se reemplaza cada vez que se usa. Las conexiones se registran en el registro de auditoría del espacio de trabajo.

## Alojado con una clave de API

Usa una clave para las apps que no admiten OAuth, o para scripts. Los propietarios y administradores crean las claves.

1. Abre **Ajustes → Ajustes del espacio de trabajo → Avanzado → Conectar apps de IA**.
2. Toca **Nueva clave de API**, escribe un **Nombre** y toca **Crear**.
3. Copia la clave (empieza con `ksk_`). No se vuelve a mostrar.

La clave actúa como la persona que la creó, solo en ese espacio de trabajo. Revócala ahí en cualquier momento. Una clave o una conexión OAuth también deja de funcionar si esa persona sale del espacio de trabajo.

Cursor (`~/.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "casama": {
      "url": "https://api.example.com/mcp",
      "headers": { "Authorization": "Bearer ksk_..." }
    }
  }
}
```

Claude Code:

```sh
claude mcp add --transport http casama https://api.example.com/mcp \
  --header "Authorization: Bearer ksk_..."
```

Cualquier cliente que admita HTTP con streaming y encabezados personalizados funciona igual.

## Local por stdio

El servidor local se ejecuta en tu máquina y usa el mismo inicio de sesión que la CLI de Casama. `@casama/mcp` también aparece en el MCP Registry oficial como `ai.casama/casama`, así que las herramientas que exploran el registro pueden agregarlo desde ahí.

1. Inicia sesión con la CLI:

   ```sh
   casama login
   ```

2. Agrega el servidor a tu herramienta. Claude Code:

   ```sh
   claude mcp add casama -- npx -y @casama/mcp
   ```

   Cualquier herramienta que acepte una configuración JSON:

   ```json
   {
     "mcpServers": {
       "casama": { "command": "npx", "args": ["-y", "@casama/mcp"] }
     }
   }
   ```

| Variable de entorno | Qué hace |
| --- | --- |
| `CASAMA_API_URL` | Tu API de Casama. Predeterminado: la dirección de `casama config` o, si no, `https://api.casama.ai`. |
| `CASAMA_TOKEN` | Un token de acceso para usar en lugar de la sesión guardada de la CLI |
| `CASAMA_CONFIG_DIR` | Dónde encontrar la sesión guardada y la configuración de la CLI |
| `CASAMA_DOCS_URL` | Dónde leen la documentación las herramientas de documentación. Predeterminado: `https://docs.casama.ai` |

Con la sesión de la CLI, el servidor renueva tu inicio de sesión cuando hace falta. Consulta [CLI](/develop/cli).

## Herramientas

**Lee** significa que la herramienta solo lee. **Cambia** significa que puede cambiar algo en Casama, y **Actúa** significa que puede dar lugar a acciones fuera de Casama. Cada herramienta le dice a la app de IA de cuál se trata, así las apps pueden preguntarte antes de llamar a una que cambia o actúa.

| Herramienta | Tipo | Qué hace |
| --- | --- | --- |
| `list_workspaces` | Lee | Los espacios de trabajo a los que perteneces, con tu rol |
| `list_bots` | Lee | Los bots de un espacio de trabajo, con su estado. Acepta opcionalmente el slug, el nombre o el id de un espacio de trabajo. |
| `ask_bot` | Actúa | Envía un mensaje a un bot (por nombre o id) y espera a que la ejecución termine, falle o necesite aprobación. Devuelve la respuesta, las herramientas usadas, el costo y los ids de la conversación y de la ejecución. Pasa `conversation_id` para continuar un hilo, y `wait_seconds` (5–120) para esperar menos: un bot que sigue trabajando responde entonces “still working” con el id de la ejecución, y recibes una notificación cuando termina. El bot puede usar su computadora y las apps conectadas; los pasos arriesgados esperan aprobación. |
| `get_run` | Lee | El estado y el costo de una ejecución, y sus eventos recientes: llamadas a herramientas, salidas y errores |
| `react_to_message` | Cambia | Reacciona a un mensaje con un emoji, o retira tu reacción (`remove`). Sin `message_id`, reacciona a la última respuesta del bot en la conversación. Un 👍 o un 👎 le dice al bot si la respuesta funcionó. |
| `what_needs_me` | Lee | Lo que te está esperando: aprobaciones, tomas de control y sugerencias, cada una con un enlace que la abre en Casama |
| `list_approvals` | Lee | Las acciones que esperan aprobación en un espacio de trabajo |
| `decide_approval` | Actúa | Aprueba o deniega una acción pendiente. El bot continúa, u omite el paso, de inmediato. Gemini nunca decide: en su lugar recibe el enlace de la aprobación ([por qué](#use-casama-in-gemini)). |
| `list_routines` | Lee | Las rutinas de tus bots, con su horario y su próxima ejecución. Acepta opcionalmente un bot. |
| `run_routine` | Actúa | Inicia una rutina ahora, por nombre o id. Pasa `request_id` para que un reintento dentro de un minuto no la inicie dos veces. El resultado llega a Casama, como el de una ejecución programada. |
| `list_sites` | Lee | Las páginas publicadas en la web en su propia dirección, con sus hosts y estados |
| `list_domains`, `get_domain` | Lee | Los dominios conectados y comprados: el sitio que muestra cada uno, su estado y los registros DNS que hay que agregar junto con lo que muestra el DNS ahora |
| `check_domain` | Cambia | Comprueba ahora el DNS y el certificado de un dominio (administradores) |
| `connect_domain` | Cambia | Conecta un dominio que el espacio de trabajo posee, opcionalmente a un sitio publicado; responde con los registros que hay que agregar (administradores) |
| `search_domains` | Lee | Nombres con su disponibilidad y precios. Solo una persona puede comprar uno, en la app. |
| `list_packs` | Lee | Los paquetes instalados en el espacio de trabajo |
| `preview_pack` | Lee | Lo que agregaría un paquete de GitHub o del directorio de plugins, y el commit que se instalaría |
| `install_pack` | Cambia | Instala un paquete en el commit de la vista previa. Los secretos se agregan en la app, nunca por MCP. |

Ambos servidores tienen además las [herramientas de documentación](#docs-tools-for-building-on-casama), y el local tiene `check_plugin` y `gallery_search`.

`ask_bot` espera hasta 10 minutos, salvo que pases `wait_seconds`. Si el bot necesita una aprobación, el resultado dice `waiting_approval`; apruébala en la app de Casama, o con `decide_approval` si tu espacio de trabajo lo permite.

## Herramientas de documentación para desarrollar sobre Casama

Para quienes desarrollan sobre Casama, y sus agentes de código, hay un servidor solo de documentación en `https://api.casama.ai/mcp/docs`. No necesita inicio de sesión y no puede ver ninguna cuenta. Un servidor autoalojado también tiene uno, en `/mcp/docs`, que lee la documentación incluida con ese servidor.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

| Herramienta | Qué hace |
| --- | --- |
| `search_docs` | Busca en esta documentación por palabra clave y devuelve las secciones que mejor coinciden, con su dirección |
| `read_doc` | Una página en markdown, por ruta (`/develop/plugins`) o dirección. Pasa `section` para una sola sección. |
| `list_doc_pages` | Todas las páginas, con su título y dirección |
| `get_api_operation` | Busca en la [API HTTP](/develop/api) por operationId (`sendMessage`), `METHOD /path` o palabras clave, y muestra los parámetros, el cuerpo de la solicitud y las respuestas como tipos |
| `check_plugin` | Solo en el servidor local: revisa una carpeta de [plugin](/develop/plugins) igual que lo hace Casama al instalarla |
| `gallery_search` | Solo en el servidor local: busca en la [galería](https://gallery.casama.ai) habilidades, apps, rutinas, bots, plugins, kits de inicio y estilos ya hechos, para que un agente reutilice uno antes de crearlo |

El servidor local también tiene estas herramientas. Para ejecutar solo esas, sin iniciar sesión:

```sh
claude mcp add casama-docs -- npx -y @casama/mcp --docs-only
```

Consulta [Crear con agentes de IA](/develop/agents) para ver otras formas en que los agentes pueden aprender Casama.

## Permitir aprobaciones desde apps de IA

De forma predeterminada, las apps conectadas no pueden aprobar ni rechazar las acciones de tus bots, así que un bot no puede conseguir que la misma app que pidió un paso arriesgado lo apruebe.

Para cambiarlo, un propietario o administrador abre **Ajustes → Ajustes del espacio de trabajo → Avanzado → Conectar apps de IA** y activa **Permitir aprobaciones desde apps de IA**.

| Conexión | Puede usar `decide_approval` |
| --- | --- |
| OAuth o clave de API | Solo si **Permitir aprobaciones desde apps de IA** está activado |
| stdio local con tu propio inicio de sesión | Sí, como la app |
| Gemini (inicio de sesión de Connected Apps de Google) | Nunca. Recibe un enlace a la aprobación en Casama |

En cualquier caso, un paso de alto riesgo se detiene y espera una decisión. Consulta [Autonomía, aprobaciones y reglas de acción](/guide/autonomy).

## Usar Casama en Gemini

Gemini inicia sesión en Casama con OAuth, como las apps de arriba. El inicio de sesión de Google vuelve por sus propias direcciones de Connected Apps (`oauth-redirect.googleusercontent.com`), y Casama muestra Gemini como una app conocida en la pantalla **Permitir**. Hoy puedes agregar Casama tú mismo con el **Modo de desarrollador** de la app de Gemini:

1. Activa el Modo de desarrollador en los ajustes de la app de Gemini.
2. Agrega un servidor MCP remoto con la dirección `https://api.casama.ai/mcp` (o [la tuya](#find-your-address)).
3. Inicia sesión en Casama cuando Gemini lo pida, elige el espacio de trabajo y toca **Permitir**.

Luego pide, por ejemplo:

- “@Casama pregúntale a Research qué falta en la lista del lanzamiento”
- “@Casama ¿qué necesita mi atención?”
- “Ejecuta mi resumen de la mañana en Casama”

Las aprobaciones se quedan en Casama. Gemini puede listar lo que te espera, pero `decide_approval` nunca decide por Gemini, aunque [Permitir aprobaciones desde apps de IA](#allow-approvals-from-ai-apps) esté activado: responde con un enlace que abre la aprobación en Casama, donde la revisas. Gemini se desconecta como cualquier otra app, en [apps conectadas](#see-and-disconnect-connected-apps).

## Qué puede ver una app conectada

Una app conectada actúa en tu nombre, en un espacio de trabajo, y solo a través de las [herramientas](#tools) de arriba. Sigue las mismas reglas que la app de Casama, así que solo llega a lo que tú puedes ver ahí. Ninguna herramienta lee los secretos de tus conexiones, compra nada ni cambia la facturación, y `decide_approval` se rechaza salvo que un propietario o administrador [lo permita](#allow-approvals-from-ai-apps). Lo que la app hace con lo que lee se rige por la política de privacidad de esa app. Consulta [Privacidad y seguridad](/guide/privacy) y [casama.ai/privacy](https://casama.ai/privacy).

## Ver y desconectar apps conectadas

Abre **Ajustes → Ajustes del espacio de trabajo**, abre **Avanzado** y busca **Apps de IA conectadas**. Ahí aparece cada app que conectaste al iniciar sesión, con la última vez que se usó. Los propietarios y administradores ven las apps conectadas de todas las personas del espacio de trabajo, con quién conectó cada una.

Toca **Desconectar** junto a una app. Pierde el acceso al espacio de trabajo al instante: su siguiente solicitud se rechaza y no puede renovar su inicio de sesión. Para volver a usarla, conéctala de nuevo desde la app. Quitar Casama dentro de la app también termina su acceso.

Una clave de API deja de funcionar en cuanto se revoca en **Conectar apps de IA**, y salir del espacio de trabajo corta todas las conexiones que hiciste con él. Preguntas: [support@casama.ai](mailto:support@casama.ai).

## Límites

- El servidor local necesita Node.js 20 o posterior.
- Las conexiones OAuth y las claves de API no cuentan como inicio de sesión en dos pasos. En un espacio de trabajo que exige inicio de sesión en dos pasos para administradores, estos solo obtienen acceso de miembro.
- La sección **Conectar apps de IA** solo se muestra a propietarios y administradores.
- El inicio de sesión con OAuth solo acepta apps cuya dirección de redirección sea `https` o `localhost`.

## Directorios

Casama está en el [registro oficial de MCP](https://registry.modelcontextprotocol.io/) como `ai.casama/casama`, y en los directorios que leen de él:

<a href="https://serverdex.io/server/ai-casama-casama?utm_source=badge"><img src="https://serverdex.io/brand/badge.svg" alt="Casama — listed on Serverdex" width="123" height="40" loading="lazy"></a> <a href="https://glama.ai/mcp/connectors/ai.casama/casama"><img src="https://glama.ai/mcp/connectors/ai.casama/casama/badges/score.svg" alt="Casama — MCP connector on Glama" width="110" height="20" loading="lazy"></a>

## Relacionado

- [Conexiones](/guide/connections)
- [Autonomía, aprobaciones y reglas de acción](/guide/autonomy)
- [CLI](/develop/cli)
- [API](/develop/api)
- [Crear con agentes de IA](/develop/agents)
- [Hablar con agentes externos (A2A)](/develop/a2a)
