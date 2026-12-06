# Apps y conexiones

Las conexiones les dan a tus bots herramientas más allá de su propia computadora: las apps de tu equipo, cualquier servidor MCP o fuente OpenAPI, datos de acceso de un administrador de contraseñas y claves que usan por ti. Cada conexión se guarda cifrada, y cada bot recibe solo las conexiones que le das.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-apps-v2-light.webp" alt="The Apps catalog with Gmail, Google Calendar and Google Drive at the top and a category filter above"><img class="shot-dark" src="/screens/casama-apps-v2-dark.webp" alt=""><figcaption>The Apps catalog.</figcaption></figure>

## Conectar una app

Casama incluye un catálogo de apps que ejecutan sus propios servidores MCP alojados, así que las conectas directamente, sin intermediarios. Los propietarios y administradores conectan apps para el espacio de trabajo.

1. Abre **Ajustes** → **Integraciones**. La pantalla se llama **Apps**. En un teléfono, el botón redondo junto a las pestañas también la abre.
2. Elige la pestaña **Explorar** y luego busca o filtra por categoría.
3. Toca una app. La hoja de conexión muestra lo que los bots pueden hacer con ella.
4. Conéctala de una de estas formas, según la app:
   - **Continuar con** la app: inicio de sesión con un clic. Se abre la página de inicio de sesión del proveedor: en iPhone y Android, en la hoja de inicio de sesión del sistema, que se cierra sola cuando terminas; en computadoras y en la web, en tu navegador. Aprueba el acceso ahí y la hoja se actualiza sola.
   - **Clave de API**: sigue los pasos de la hoja, que enlazan a la página de claves del proveedor. Casama prueba la clave cuando la guardas.
   - Sin inicio de sesión: algunas apps funcionan en cuanto las agregas.
5. En **¿Qué bots pueden usarla?**, elige los bots y toca **Listo**.

La conexión aparece ahora en la pestaña **Conectado**. También puedes darle una conexión a un bot más adelante desde los ajustes del bot: **Perfil del bot** → **Integraciones de este bot**. Sus herramientas aparecen la próxima vez que se ejecute el bot.

### Conectar desde un chat

No tienes que ir a Ajustes. Pídeselo a un bot en cualquier chat (“conecta mi Google”, “¿puedes leer mi bandeja de entrada?”) y, si la app todavía no está conectada, el bot muestra una tarjeta con un botón **Conectar** para cada app que necesita, hasta cuatro, y **Más apps**, que abre el catálogo completo. Toca un botón para iniciar sesión como se explica arriba. Los bots nunca inician sesión por ti, y ningún administrador tiene que habilitar una app antes.

- Pide “Google” y el bot normalmente ofrece Google Calendar y Gmail.
- Las apps que el espacio de trabajo ya tiene no reciben botón. En su lugar, el bot las usa o se las agrega a sí mismo.
- La tarjeta también puede ofrecer apps de la galería.

### Apps que no están en el catálogo

Un bot también puede ofrecer una app que Casama no trae integrada, cuando esa app tiene un servidor MCP. Busca el servidor en el registro público de MCP, o usa una dirección que le des, y muestra la misma tarjeta con un botón **Conectar**.

1. Toca **Conectar**. La hoja muestra la dirección del servidor e indica que Casama no lo ha revisado.
2. Inicia sesión, pega una clave o simplemente conecta. Casama le pregunta al servidor qué necesita, así que no tienes que saberlo. Un servidor que inicia sesión con el navegador también acepta una clave: toca **Usar una clave**.
3. Desactiva las herramientas que no quieras que use ese bot y toca **Listo**.

La conexión pertenece al espacio de trabajo y aparece en **Ajustes** → **Integraciones** como **Agregada en el chat por** ese bot. Al principio solo ese bot la recibe.

- Conecta solo servidores en los que confíes. Cualquiera puede ejecutar uno y publicarlo en el registro público.
- Sus herramientas siempre cuentan como de riesgo medio como mínimo, diga lo que diga el servidor sobre ellas, así que se aplican tus ajustes de aprobación.
- Cuando la dirección contiene su propia clave, el bot no la pone en la tarjeta y tú la escribes en la hoja. Se guarda cifrada y nunca aparece en el chat.
- Un servidor que se ejecuta en tu propia computadora abre el formulario para agregarlo en esa computadora, ya completado. Consulta [Tu propia computadora](/guide/companion).
- Solo los propietarios y administradores pueden conectar un servidor, igual que con las apps.

### Mencionar una app con `@`

Escribe `@` en cualquier chat para dirigir a un bot directamente a una app conectada; por ejemplo, *“Busca en `@Gmail` facturas de `@Stripe`.”* Casama carga las herramientas de esa app en el primer turno para que el bot no gaste un paso buscándolas.

- **Chats directos:** un `@` solo siempre abre una lista. Muestra las apps asignadas a este bot (incluidas las apps individuales conectadas mediante Composio o Pipedream) y luego apps populares que puedes conectar, así que un bot sin apps también tiene algo que elegir. Los propietarios y administradores del espacio de trabajo también ven **Agregar a este bot** para las apps ya conectadas en otra parte del espacio de trabajo y, después de escribir dos letras, **Conectar** ofrece apps del catálogo que todavía no conectaste.
- **Iniciar un chat grupal desde un chat directo:** la misma lista muestra tus otros bots en **Iniciar un chat grupal**. Elige uno y Casama abre el chat grupal de los dos bots (el existente, si ya lo tienes), con tu borrador y el nombre del bot en él. Consulta [Chats grupales](/guide/group-chats).
- **Chats grupales:** el mismo menú de `@` muestra primero los **Bots** y luego las **Apps** de todos los bots del grupo. Si un bot y una app tienen el mismo nombre, ambas filas llevan la etiqueta **Bot** o **App** para que elijas la que quieres.
- **En el cuadro de redacción:** una mención que va a contar (un bot del grupo o una app que tiene el bot) aparece en negrita y resaltada mientras la escribes. Una `@word` que no coincide con nada se queda como texto normal.
- **Apps de chat:** escribir `@Gmail` o `@Linear` desde Telegram, Slack, Teams o iMessage también funciona cuando el nombre coincide con una de las apps conectadas del bot.
- Se pueden mencionar hasta tres apps por mensaje. Toca cualquier etiqueta `@App` en un mensaje enviado para abrir la página de su conexión.

### Dos cuentas de una misma app

Para conectar una segunda cuenta de la misma app, como un Gmail del trabajo y otro personal, vuelve a tocar la app en la pestaña **Explorar** y conecta la otra cuenta. La segunda conexión recibe el nombre de la primera con un número, como `gmail_2`, y tiene sus propias herramientas (`mcp.gmail_2.…`), así que puedes darle cada cuenta a bots distintos.

Esto funciona con las apps conectadas con su propio inicio de sesión o con una clave de API. Las apps conectadas con **Iniciar sesión con Composio** comparten una sola conexión de Composio por espacio de trabajo, así que tienen una cuenta cada una.

### El catálogo

Cada mosaico de app muestra cómo se conecta: **Un clic**, **Clave de API**, **Sin inicio de sesión** o **Requiere configuración**.

La fila **Populares** empieza con apps de uso diario: Gmail, Google Calendar, Google Drive, Google Docs, Google Sheets, Notion, Slack y Zapier (las apps de Google solo donde este servidor puede conectar Google). Luego vienen las categorías, en este orden:

| Categoría        | Apps                                                                                  |
| --------------- | ------------------------------------------------------------------------------------- |
| Google          | Gmail, Google Calendar, Drive, Docs, Sheets, Slides y Contacts                          |
| Productividad    | Notion, Slack, Asana, monday.com, Box, Jira y Confluence, Zoho, Zoho Mail y Zoho MCP    |
| Datos y búsqueda   | Exa, Airtable y TrustMRR                                                                |
| Automatización      | Zapier, Composio y Pipedream                                                            |
| Diseño          | Figma y Webflow                                                                         |
| Ventas y soporte | HubSpot, Intercom, Zoho CRM y Zoho Desk                                                 |
| Pagos        | Stripe, RevenueCat, Superwall, Adapty y Zoho Books                                      |
| Desarrollo       | GitHub, Linear, Sentry, Vercel, Supabase, Neon, Cloudflare Docs, Context7, PostHog y Hugging Face |

Cloudflare Docs funciona sin iniciar sesión. Hugging Face, Context7, Exa y TrustMRR funcionan sin iniciar sesión y también aceptan una clave de API opcional.

### Zoho

**Zoho** conecta Zoho Mail, CRM, Desk y Books con un solo inicio de sesión: inicias sesión en Zoho, apruebas y Casama detecta cuáles de los cuatro tiene tu cuenta. Los bots reciben herramientas solo para esos: buscar, leer, enviar y archivar correo; buscar, crear y actualizar registros y notas del CRM; listar, actualizar y responder tickets de Desk; listar facturas, facturas de proveedores y clientes en Books, crear clientes y borradores de facturas, y enviar facturas. Enviar correo, responder a un cliente y enviar una factura siempre te preguntan primero. Si tu cuenta no tiene alguna de las apps, Zoho te pide marcar “I understand I cannot grant all permissions” antes de aprobar; es lo esperado. Funciona cualquier centro de datos de Zoho (EE. UU., UE, India, Australia, Japón, Reino Unido, Canadá, Arabia Saudita, EAU, Singapur); China todavía no. Se aplican los límites diarios de API propios de Zoho (Zoho Books: 1,000 llamadas al día en su plan gratuito). Para cortar el acceso, quita la conexión en Casama o revoca Casama en **Connected Apps** de tu cuenta de Zoho.

En un servidor sin su propio cliente de Zoho, las mismas cuatro apps aparecen como **Zoho Mail, Zoho CRM, Zoho Desk y Zoho Books**, una por una, con el inicio de sesión de Composio (en servidores cuyo administrador agregó una clave de Composio).

Para darle a un servidor autoalojado la app de Zoho con un solo inicio de sesión, crea un cliente **Server-based Applications** en [api-console.zoho.com](https://api-console.zoho.com) con `<your API address>/oauth/callback` como URI de redirección. En **Settings**, activa *Use the same OAuth credentials for all data centers* y todos los centros de datos. Luego configura `ZOHO_OAUTH_CLIENT_ID` y `ZOHO_OAUTH_CLIENT_SECRET`.

Para cualquier otra app de Zoho, o en un servidor sin Composio, **Zoho MCP** se conecta a través de tu propio servidor MCP de Zoho, que es gratis con una cuenta de Zoho. Abre [mcp.zoho.com](https://mcp.zoho.com), crea un servidor y agrega las herramientas que el bot puede usar de Zoho Mail, CRM, Desk, Projects, Books y otras apps de Zoho. Luego copia la URL de MCP de la página **Connect** del servidor y pégala en Casama. La URL contiene tu clave, así que Casama la guarda como secreto y nunca la vuelve a mostrar. La primera vez que un bot usa una herramienta de Zoho, Zoho puede responder con un enlace para iniciar sesión en esa app. Para cambiar qué herramientas tiene el bot, edita el servidor en mcp.zoho.com; para cortar el acceso, regenera la clave ahí.

Hay más apps en la [galería abierta](https://gallery.casama.ai/#app), como Canva y DeepWiki. Están en la misma lista, con los mismos mosaicos, y las nuevas aparecen sin actualizar la app.

### Agregar una app al catálogo

Cualquiera puede proponer el servidor MCP alojado de un proveedor para el catálogo de todos:

1. Haz un fork de [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery).
2. Agrega una carpeta dentro de `apps/` con `item.json`, `app.json` y, si quieres, el `logo.svg` de un solo color del proveedor. El README de la galería muestra todos los campos.
3. Ejecuta `node check.mjs` y luego abre un pull request.

Casama compara el servidor con la documentación del propio proveedor antes de fusionarlo. Una vez fusionado, la app aparece en Conexiones para todos en unos 15 minutos. Solo se aceptan servidores que ejecuta el propio proveedor; para cualquier otro servidor, usa [un servidor personalizado](#add-a-custom-server).

### Cuando una app dice “Requiere configuración”

Algunos proveedores no dejan que las apps se registren solas para el inicio de sesión con un clic. Para esos, quien administra tu servidor de Casama registra una vez un cliente OAuth con el proveedor. La hoja de conexión lo indica y muestra la dirección de redirección que hay que registrar, que es `<your API address>/oauth/callback`.

| App                                          | Qué necesita el servidor                                     |
| -------------------------------------------- | --------------------------------------------------------- |
| Gmail, Calendar, Drive, Docs, Sheets, Slides y Contacts | `GOOGLE_OAUTH_CLIENT_ID` y `GOOGLE_OAUTH_CLIENT_SECRET` |
| GitHub, Slack, Asana, HubSpot, Box y Figma    | Una entrada en `MCP_OAUTH_CLIENTS`                           |
| Zoho (Mail, CRM, Desk y Books en uno)         | `ZOHO_OAUTH_CLIENT_ID` y `ZOHO_OAUTH_CLIENT_SECRET` ([Zoho](#zoho)) |

Hasta que eso esté hecho, hay otras dos formas de entrar:

- **El servidor tiene una clave de Composio** (`COMPOSIO_API_KEY`, como en Casama Cloud): estas apps muestran **Iniciar sesión con Composio**. Un clic, e inicias sesión en la propia app; Composio gestiona la conexión con la cuenta del servidor, y el bot recibe las herramientas de la app.
- **Sin clave de Composio:** la hoja de conexión ofrece **Composio**, **Pipedream** o **Zapier** con un clic (inicia sesión ahí con tu propia cuenta); luego pídele a tu bot que use la app a través de ese servicio.

Los proveedores solo devuelven a las personas a direcciones `https` o `localhost`. Un servidor con una dirección de red privada sobre `http` (desarrollo local) usa `http://localhost:<port>/oauth/callback`, así que termina el inicio de sesión en un navegador de esa máquina. Configura `OAUTH_REDIRECT_URL` para usar otra dirección.

`MCP_OAUTH_CLIENTS` es un JSON indexado por id de app:

```json
{ "slack": { "client_id": "123.456", "client_secret": "your-client-secret" } }
```

GitHub también acepta un token de acceso personal detallado, así que funciona sin esta configuración. Consulta [Configuración](/self-hosting/configuration) para saber dónde van los ajustes del servidor.

## Administrar una conexión

Toca una conexión en la pestaña **Conectado** para abrir su página. Desde ahí puedes:

- Ver su estado (**Lista** o **Requiere atención**) y **Probar conexión**, que también actualiza su lista de herramientas.
- **Reconectar** cuando un inicio de sesión venció o se revocó.
- Cambiar **Bots con acceso**.
- Configurar el nivel de aprobación de cada herramienta en **Herramientas**:

| Nivel             | Qué pasa                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| **Solo lectura**     | Se ejecuta por su cuenta.                                                                    |
| **Hace cambios** | Con la autonomía predeterminada, se ejecuta por su cuenta, pero pregunta primero después de que el bot leyó algo no confiable, porque podría enviar datos hacia afuera. Pregunta cada vez con **Preguntar antes de actuar**. |
| **Siempre pregunta**   | Te espera cada vez.                                                           |

- **Desconectar**. Los bots pierden sus herramientas enseguida y se elimina el inicio de sesión guardado.

Las conexiones con inicio de sesión renuevan sus tokens automáticamente poco antes de que venzan.

En el historial de una ejecución, las herramientas de una conexión llevan su nombre, como `mcp.github.create_issue`.

## Permisos de Google

Casama usa los propios servidores MCP de Google y pide lo mínimo posible:

| Conexión          | Alcances de Google                                               | Qué puede hacer un bot                                  |
| ------------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **Gmail**           | `gmail.modify`, `gmail.compose`                             | Buscar y leer correos, redactar borradores de respuesta, etiquetar hilos |
| **Google Calendar** | `calendar.events`, `calendar.calendarlist.readonly`, `calendar.events.freebusy` | Ver tu agenda, crear y mover eventos, encontrar tiempo libre |
| **Google Drive**    | `drive.file`                                                | Solo los archivos que elijas o que cree el bot        |
| **Google Docs**     | `documents`                                                 | Leer y editar documentos                            |
| **Google Sheets**   | `spreadsheets`                                              | Leer y actualizar hojas de cálculo                       |
| **Google Slides**   | `presentations`                                             | Leer y editar presentaciones                        |
| **Google Contacts** | `contacts.readonly`, `directory.readonly`                   | Buscar personas                                     |

El servidor de Gmail de Google no puede enviar correos: el bot escribe borradores y tú los envías desde Gmail. Cada app de Google es su propia conexión, con su propio consentimiento.

::: warning Developer Preview de Google
Los servidores MCP de Google están en Developer Preview. Las llamadas a herramientas solo funcionan cuando el proyecto de Google Cloud de tu servidor está inscrito en el [Workspace Developer Preview Program](https://developers.google.com/workspace/preview), que necesita una cuenta de Google Workspace. Al configurar el cliente de Google, activa **Use this client for an AI-powered agent**, habilita la API y la API de MCP de cada producto (por ejemplo, `gmail.googleapis.com` y `gmailmcp.googleapis.com`) y agrega tu dirección de redirección.
:::

En Casama Cloud, Gmail se conecta mediante el inicio de sesión con Google de Composio hasta que los servidores de Google estén disponibles para todos.

## Composio y Pipedream

Composio y Pipedream inician sesión por ti en cientos o miles de apps, así que nunca manejas las claves de esas apps. La forma más rápida es el mosaico **Composio** o **Pipedream** del catálogo: un clic, inicias sesión ahí con tu cuenta y cada app se conecta la primera vez que un bot la necesita.

Si prefieres usar tu propia clave de API o tu proyecto de Pipedream Connect:

1. Abre **Ajustes** → **Integraciones** → **Explorar** y desplázate hasta **Más formas de conectar**.
2. Toca **Composio** o **Pipedream**.
3. Toca **Obtén una clave gratis** para abrir el sitio del proveedor y luego pega tu clave. Pipedream necesita un **ID de proyecto**, un **ID de cliente** y un **Secreto de cliente**.
4. Toca **Conectar**.
5. Toca **Agregar una app**, busca en el directorio del proveedor y toca **Conectar** junto a una app. Se abre la página de inicio de sesión del propio proveedor.

Las cuentas conectadas aparecen con su estado: conectada, pendiente o con error.

Para trabajo masivo en apps conectadas mediante la cuenta de Composio del servidor (como limpiar muchos correos), los bots usan herramientas por lotes cuando las hay y se detienen a preguntar después de 40 llamadas de pago a apps en una misma ejecución, para que un bucle no acumule cargos sin que te des cuenta. Tu siguiente mensaje empieza un nuevo margen.

## Agregar un servidor personalizado

Conecta cualquier servidor MCP, una especificación OpenAPI u otro agente de IA.

1. Abre **Ajustes** → **Integraciones** y toca **Servidor personalizado**.
2. Elige un **Tipo**:

| Tipo               | Lo que completas                                                                    |
| ------------------ | ------------------------------------------------------------------------------ |
| **Servidor MCP**     | **URL del servidor** y, si quieres, un **Authorization header**                       |
| **OpenAPI**        | **URL de especificación OpenAPI**, una **URL base** opcional y, si quieres, el nombre de un secreto  |
| **Agente de IA (A2A)** | **Dirección del agente o URL de su tarjeta** y, si quieres, un **Token de acceso**          |
| Composio           | Conjuntos de herramientas, como `github, gmail`, y una clave de API                              |
| Pipedream Connect  | ID de proyecto, ID de cliente, secreto de cliente y apps                                  |

3. Ponle un **Nombre**: letras minúsculas, números y guiones bajos. Sus herramientas llevan ese nombre.
4. Toca **Guardar** y luego dáselo a los bots desde su página o desde **Integraciones de este bot**.

Los servidores MCP pueden usar Streamable HTTP o el SSE heredado. Para OpenAPI, el nombre del secreto hace referencia a un secreto de **Ajustes** → **Avanzado** → **Secretos** y se envía como token bearer.

Un bot también puede agregar un servidor MCP para sí mismo; consulta [Bots que cambian su propia configuración](/guide/bots#bots-that-change-their-own-setup).

Los servidores MCP que se ejecutan en tu propia computadora se agregan desde la app de escritorio. Consulta [Tu propia computadora](/guide/companion). Para los agentes, consulta [Bots que trabajan juntos](/guide/bots-together).

## Secretos

Un secreto es un token o una contraseña que un bot puede poner en una solicitud sin verlo nunca. Cada secreto se envía solo a los hosts que permitas.

1. Abre **Ajustes** → **Avanzado** → **Secretos** y toca **Agregar secreto**.
2. Elige **Clave o contraseña**.
3. Escribe un **Nombre** en mayúsculas, como `GITHUB_TOKEN`, y el **Valor**.
4. En **Hosts permitidos**, indica a dónde puede ir, separados por comas, como `api.github.com`.
5. Toca **Guardar**.

Los bots escriben `{{secret:GITHUB_TOKEN}}` en una solicitud. Casama completa el valor real solo cuando la solicitud va a un host permitido o a uno de sus subdominios, y la rechaza en otro caso. Los secretos se pueden usar en `http.request` (encabezados o cuerpo) y escribir en páginas web con `browser.fill`. Los valores completados se borran de la salida de las herramientas, así que nunca llegan al modelo ni al historial.

Los propietarios y administradores agregan secretos. Los administradores también pueden guardar los secretos en el propio proyecto de Infisical del espacio de trabajo: **Ajustes** → **Ajustes del espacio de trabajo** → **Dónde se guardan los secretos**.

### Cuando un bot pide un secreto

Si un bot necesita una clave que no guardaste, puede pedirla en el chat. Aparece una tarjeta protegida: “Anna necesita una clave de Stripe”, con los hosts para los que es y el motivo del bot.

1. Pega el valor en el campo oculto. El campo nunca sugiere, autocorrige ni aprende.
2. Toca **Guardar** o **Rechazar**.

El valor va directo a la bóveda, limitado a ese bot y a esos hosts. El bot solo se entera de que se guardó el secreto y de cómo usarlo. La ejecución espera una respuesta hasta 24 horas.

Puede responder la persona que inició la ejecución o un administrador. Un bot solo puede pedir hosts de un mismo dominio, como `api.stripe.com` y `files.stripe.com`. Si ya existe un secreto con ese nombre, solo un administrador puede reemplazarlo.

## Códigos de inicio de sesión

Los bots pueden iniciar sesión en sitios que usan códigos de dos pasos, sin tener la clave de dos pasos.

1. Abre **Ajustes** → **Avanzado** → **Secretos** → **Agregar secreto** y elige **Código de inicio de sesión**.
2. Pega la clave de dos pasos o el enlace otpauth:// del sitio en **Clave de configuración, enlace otpauth:// o el código que ves ahora**. En un teléfono, toca **Escanear código QR**. El nombre se sugiere a partir del sitio.
3. Agrega los **Hosts permitidos** y toca **Guardar**.

Los bots escriben `{{totp:NAME}}` y reciben el código actual en el momento en que se ejecuta la herramienta, solo en los hosts permitidos. La clave en sí nunca sale de la bóveda: `{{secret:NAME}}` sobre un código de inicio de sesión se rechaza. Un bot también puede pedir un código de inicio de sesión en el chat, con la misma tarjeta.

Ante una solicitud de dos pasos, el bot muestra una tarjeta de código, nunca una toma de control. Pega la clave de configuración (para que el bot pueda generar todos los códigos siguientes) o el código que ves ahora. Un mensaje que es solo un código de 6 a 8 dígitos, enviado mientras hay una tarjeta de código abierta o mientras el bot está iniciando sesión, también la responde, y el chat muestra puntos en lugar de los dígitos. Los códigos de un solo uso se eliminan cuando termina la ejecución.

Los códigos que un sitio envía por correo durante un registro funcionan igual: el bot busca en su propio buzón, en tu Gmail u Outlook conectado (una búsqueda de ese remitente desde que empezó la ejecución) y en el chat, y solo recibe un marcador. Casama escribe el código solo en el sitio que lo envió (el mismo dominio, como `sitegpt.ai` para `app.sitegpt.ai`), una vez, durante esa ejecución.

Casama admite códigos basados en tiempo: SHA-1, SHA-256 o SHA-512, de 6 a 8 dígitos, con periodos de 10 a 300 segundos.

## Administradores de contraseñas

Los bots pueden iniciar sesión con datos de acceso de 1Password o Bitwarden. Nunca ven una contraseña.

1. Abre **Ajustes** → **Ajustes del espacio de trabajo** → **Administradores de contraseñas**.
2. Toca **Conectar un administrador de contraseñas** y elige uno:
   - **1Password**: tu **Dirección del servidor Connect** y el **Token de Connect** de una cuenta de servicio.
   - **Bitwarden**: tu **Dirección de bw serve** y, si quieres, un **Token de acceso**. Usa la Vault Management API de Bitwarden para las colecciones de tu organización.
3. Elige **Solo yo** o, si eres administrador, **Para todo el espacio de trabajo**.
4. En **Bóvedas que los bots pueden usar**, marca las bóvedas o colecciones. No hay nada disponible hasta que lo hagas.

Casama comprueba el token antes de guardarlo y nunca lo vuelve a mostrar.

Cómo usan los bots los datos de acceso:

- Un bot lista los datos de acceso por nombre, con los sitios de cada uno y si tienen códigos de un solo uso.
- Escribe `{{login:Name:username}}`, `{{login:Name:password}}` o `{{login:Name:otp}}` en `browser.fill`.
- Casama completa el valor solo cuando la página está en uno de los propios sitios de esos datos de acceso o en sus subdominios. En cualquier otro lugar lo rechaza e indica los sitios de esos datos de acceso.
- Los valores completados se borran de la salida.

Un administrador de contraseñas de **Solo yo** funciona solo en las ejecuciones que actúan por ti, como tus propios chats y tus propias rutinas.

## Servicios de datos de pago

Los bots pueden comprar llamadas individuales a API de datos de pago (lugares, correos, SEO y más) a través del catálogo de Treg.

1. Abre **Ajustes** → **Claves de modelos** (**Claves de servicio** en Casama Cloud) → **Agregar clave**.
2. Elige **Treg** como **Proveedor** y pega tu clave de Treg.

Un bot busca en el catálogo, y cada resultado muestra su precio. Comprar una llamada pregunta primero con la autonomía predeterminada, con el servicio y el precio en la tarjeta de aprobación, como “for $0.0040 per call”. Treg cobra directamente a tu propia cuenta, sin recargo de Casama, y cada llamada aparece en [Uso](/guide/usage). Una llamada no puede costar mucho más que el precio aprobado, y las llamadas fallidas no se cobran.

## Plugins

Un plugin agrupa habilidades y herramientas MCP en una sola instalación desde GitHub. Abre **Perfil del bot** → **Plugins** para agregar uno. Los servidores de plugins se ejecutan en la computadora del bot, nunca en los servidores de Casama. Para crear uno, consulta [Crear plugins](/develop/plugins).

## Límites

- Las conexiones de Composio y Pipedream siguen la documentación pública de la API de esos proveedores y todavía no se han comprobado con cuentas reales.
- La conexión de Treg sigue las guías públicas de Treg y todavía no se ha comprobado con una cuenta real. No se ofrece comprar llamadas de datos con créditos de Casama Cloud.
- Las apps de la galería no pueden usar el inicio de sesión de Google, un cliente de inicio de sesión registrado por el propietario del servidor ni Composio. Esas apps vienen integradas.
- Un espacio de trabajo admite hasta 25 servidores agregados desde chats. Quita uno para agregar otro.
- Un servidor que se ofrece en un chat y que inicia sesión con el navegador tiene que permitir que las apps nuevas se registren solas (la mayoría lo permite). Uno que no lo permite se conecta con una clave.
- No se admite Bitwarden Secrets Manager. Usa secretos con nombre para los secretos de clave y valor.
- En la app, un secreto está disponible para todos los bots del espacio de trabajo. Limitar un secreto a ciertos bots solo es posible a través de la API.

## Relacionado

- [Autonomía y aprobaciones](/guide/autonomy)
- [Tu propia computadora](/guide/companion)
- [Bots que trabajan juntos](/guide/bots-together)
- [Crear plugins](/develop/plugins)
- [Privacidad y datos](/guide/privacy)
