# Apps de chat

Las apps de chat permiten que las personas lleguen a un bot desde las herramientas de mensajería que ya usan: Telegram, correo, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams y Discord. El bot responde en el mismo hilo, y cada conversación también aparece en la app de Casama. Linear y Jira funcionan igual: asígnale una incidencia al bot y responde con un comentario (consulta [Dale a un bot una incidencia de Linear o Jira](#give-a-bot-a-linear-or-jira-issue)).

## El bot de Telegram de Casama

En Casama Cloud no necesitas tu propio bot de Telegram. Casama ejecuta uno para todos, y lo conectas con un toque:

1. Abre **Ajustes** → **Apps de chat** → **Conectar Telegram**, o abre un bot y luego **Perfil del bot** → **Avanzado** → **Apps de chat** → **Usar el bot de Telegram de Casama**.
2. Se abre Telegram. Pulsa **Iniciar**. Hazlo en tu propia cuenta de Telegram: el enlace te conecta con el Telegram que lo abra, sea cual sea.
3. La app muestra **Telegram está conectado**.

O empieza en Telegram: envíale a [@casama_ai_bot](https://t.me/casama_ai_bot) el correo de tu cuenta de Casama. Casama envía un enlace a esa dirección; ábrelo y toca **Conectar** antes de 15 minutos. El bot da la misma respuesta tenga o no cuenta esa dirección.

### ¿Eres nuevo en Casama?

Puedes registrarte desde Telegram. No necesitas la app antes.

1. Escríbele a [@casama_ai_bot](https://t.me/casama_ai_bot) y envía tu dirección de correo.
2. El bot dice que acaba de enviar un enlace a tu dirección. El enlace conecta este Telegram con tu cuenta de Casama, o crea una si eres nuevo, y funciona durante 15 minutos. El bot dice lo mismo tenga o no cuenta esa dirección.
3. Abre el enlace del correo. Si eres nuevo, la página muestra lo que va a pasar. Toca **Configurar mi cuenta**.
4. Casama crea tu cuenta, un primer espacio de trabajo (“espacio de Ana”) y un primer bot llamado Casama, y conecta este Telegram contigo. Empieza a chatear en Telegram enseguida.

Solo abrir el enlace no cambia nada, así que un escáner de correo no puede configurar nada. Para usar las apps más adelante, inicia sesión con la misma dirección de correo ([casama.ai/download](https://casama.ai/download)).

Mientras la lista de espera de Casama Cloud esté activa, tocar el enlace sin una invitación pone tu dirección en la [lista de espera](/guide/getting-an-invite). El bot te avisa: “Estás en la lista de espera de Casama.” Cuando te den acceso, te escribe en Telegram. Envía tu correo de nuevo y te configura la cuenta.

¿Tienes un código de invitación? Envíaselo al bot como mensaje (el código de 6 caracteres de una amistad, un código como SHOWHN-DEC8 o un código de un solo uso `XXXX-XXXX`), o abre un enlace `t.me/casama_ai_bot?start=CODE`. El bot dice “Código de invitación aceptado”. Luego envía tu correo. El código se guarda durante un día. Un código agotado igual te pone cerca del principio de la lista de espera.

Puedes pedir 3 correos por hora desde una cuenta de Telegram y 3 al día para una misma dirección. Las direcciones de correo desechables no reciben correo.

Después de eso:

- Tus mensajes van a tu chat **General** con el bot, el mismo chat que en la app, así que puedes seguir en cualquiera de los dos lugares. Las respuestas vuelven a Telegram solo para los mensajes que enviaste desde Telegram.
- Los botones **Aprobar** y **Denegar** aparecen en Telegram cuando el bot necesita tu OK. Las ejecuciones iniciadas desde Telegram siempre preguntan como de costumbre, incluso cuando el espacio de trabajo tiene activado el acceso total.
- Las fotos, los archivos y las notas de voz funcionan en ambos sentidos.
- Con más de un bot, empieza un mensaje con **@Nombre** para enviárselo una vez a otro bot, o envía **/bots** para cambiar. Cada respuesta empieza entonces con el nombre del bot.
- **/stop** detiene lo que está haciendo el bot. **/help** muestra los comandos. **/disconnect** (o **Ajustes** → **Apps de chat** → **Desconectar Telegram**) lo desconecta; tu historial de chat se queda.
- Una cuenta de Telegram pertenece a una cuenta de Casama. Si la conectas de nuevo desde otra cuenta o espacio de trabajo, se mueve.
- Las personas que no se han conectado reciben una nota breve sobre cómo conectarse o registrarse, y nada más.

Los servidores autoalojados pueden ejecutar su propio bot compartido, con el mismo flujo de registro bajo las reglas de ese servidor (`SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY`; `DISABLE_SIGNUP` lo desactiva). Crea un bot con @BotFather y configura `TELEGRAM_HOSTED_BOT_TOKEN` y `TELEGRAM_HOSTED_WEBHOOK_SECRET` (cualquier cadena aleatoria de 16 caracteres o más). Sin ellos, conecta tu propio bot para cada bot como se explica abajo.

## Escríbele a Casama: get@casama.app

En Casama Cloud también puedes empezar por correo. Escribe a **get@casama.app** sobre lo que sea, desde cualquier app de correo. No hay nada que instalar.

1. Casama responde una vez, en el mismo hilo, con un botón **Configurar mi cuenta**.
2. Tócalo y luego toca **Configurar mi cuenta** en la página que se abre. Casama crea tu cuenta, un primer espacio de trabajo y un bot llamado Casama, y luego responde el correo que enviaste.
3. Después de eso, escribe a get@casama.app cuando quieras. El correo desde tu dirección va a tu chat General con Casama, el mismo chat que en la app, y la respuesta vuelve por correo. Los archivos que adjuntes llegan también, y los archivos que crea el bot se adjuntan a su respuesta.

¿Ya tienes una cuenta de Casama? Escribe desde su dirección de correo. Casama responde en cambio con un botón **Conectar**; tócalo una vez y esa dirección queda conectada.

- **Otro bot:** empieza el asunto o la primera línea con su nombre, como `@Max what's on today?`.
- **Aprobaciones:** cuando un bot necesita tu OK, la solicitud espera en la app. Responder “sí” por correo no aprueba nada.
- **Quién recibe respuesta:** Casama solo responde al correo cuyo dominio de envío lo confirma (SPF, DKIM o DMARC), nunca a respuestas automáticas ni a listas de correo, y envía como máximo un correo de configuración al día (tres a la semana) a una dirección. Nadie puede hacer que Casama envíe correo a una dirección que solo escribió.
- **Lista de espera:** mientras la lista de espera de Casama Cloud esté activa, el toque pone una dirección nueva en la lista de espera. Casama le envía un enlace nuevo cuando te den acceso. Pon un código de invitación en el asunto de tu primer correo para saltarte la fila.
- **Detener:** responde `stop` a cualquier correo de Casama, o escribe a soporte para desconectar la dirección.

Los servidores autoalojados con correo alojado pueden ofrecer lo mismo: configura `EMAIL_SIGNUP_NAME` (por ejemplo, `get`) y, si quieres, `EMAIL_SIGNUP_DAILY_MAX` (correos de configuración al día, 300 de forma predeterminada).

## WhatsApp (agente personal)

Conecta tu propia cuenta de WhatsApp a un bot con la función nativa **Agentes de terceros** de WhatsApp ([Ayuda de WhatsApp](https://faq.whatsapp.com/1022679690578731/)). No necesitas una cuenta de Meta Business, un ID de número de teléfono ni una URL pública de webhook:

1. En WhatsApp, ve a **Ajustes** → **Agentes** → **Agregar un agente**, ponle un nombre (y una foto, si quieres) y toca **Agregar**. *(Disponible en los países compatibles; hasta 5 agentes por cuenta de WhatsApp.)*
2. Abre el chat del nuevo agente, toca **Información del chat** → **Clave de API** y copia la clave.
3. En Casama, abre el bot → **Perfil del bot** → **Avanzado** → **Apps de chat** → **Conectar WhatsApp**, pega la clave de API y toca **Conectar WhatsApp**.
4. Envía un mensaje a tu nuevo agente en WhatsApp.

Después:

- Solo tú puedes escribirle a tu agente (chat 1:1, sin grupos). Tus mensajes llegan al chat **General** del bot, y las respuestas vuelven a WhatsApp solo para los mensajes que enviaste desde WhatsApp.
- Las fotos, el audio, los videos y los documentos funcionan en ambos sentidos (hasta 5 MB para imágenes y 16 MB para otros archivos).
- Cuando un paso necesita tu aprobación, Casama te envía una notificación push y una nota breve en WhatsApp para que la revises en la app.
- Si regeneras la clave en WhatsApp o reinstalas WhatsApp, abre el canal de WhatsApp en **Apps de chat** y toca **Actualizar clave de API**.
- **Nota de privacidad:** Meta administra las conversaciones con agentes de terceros en nombre del agente, y no tienen cifrado de extremo a extremo.

¿Necesitas un número de empresa para varios clientes? Toca **+** en **Apps de chat**, elige **WhatsApp** y cambia a **Business Cloud API (webhook)**.

## Casama en Messenger

En Casama Cloud también puedes escribirle a la página de Facebook de Casama en Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Casama dice que es un asistente de IA y te pide tu dirección de correo.

1. Envía tu dirección de correo en el chat. Casama te envía un enlace que funciona durante 15 minutos: **Configurar mi cuenta** para una dirección nueva, **Conectar** para una que ya tiene cuenta. La respuesta en el chat es la misma en ambos casos.
2. Toca el botón en la página que abre el enlace. Casama crea la cuenta si hace falta y conecta tu cuenta de Messenger.
3. A partir de ahí, tus mensajes van a tu chat General con tu bot, y sus respuestas vuelven a Messenger. Las fotos y los archivos funcionan en ambos sentidos.

- Empieza un mensaje con **@Nombre** para enviárselo una vez a otro bot.
- Las aprobaciones esperan en la app. Envía **stop** o **disconnect** para desconectarte.
- Messenger solo deja que una página responda dentro de las 24 horas siguientes a tu último mensaje, así que los avisos y las alertas no van a Messenger.
- Una cuenta de Messenger pertenece a una cuenta de Casama. Si la conectas desde otra cuenta, se mueve.

Los servidores autoalojados pueden ejecutar su propio bot de página: crea una app de Meta con el producto Messenger, conecta una página y configura `MESSENGER_HOSTED_PAGE_TOKEN`, `MESSENGER_HOSTED_APP_SECRET` y `MESSENGER_HOSTED_VERIFY_TOKEN` (cualquier cadena aleatoria de 16 caracteres o más). Apunta el webhook de la app a `https://<your server>/hooks/messenger/hosted` con ese token de verificación, suscrito a `messages` y `messaging_postbacks`.

## Cómo funciona

- Cada app de chat está conectada a un bot.
- Un bot solo responde a las personas de la lista **Remitentes permitidos** de la app de chat. Los mensajes de cualquier otra persona no reciben respuesta y se registran en la **Actividad** de la app de chat como “Ignorado: no está en la lista de permitidos”.
- Cada hilo externo se convierte en una conversación de Casama, titulada con la app y el remitente o el asunto, como “Telegram: Ana”. Los mensajes siguientes en ese hilo continúan la misma conversación.
- Cada mensaje le llega al bot con un prefijo que indica de dónde vino, como `(Telegram, from Ana)`, e inicia una ejecución. Cuando el bot dice algo antes de empezar a trabajar (“Voy, recortando ahora.”), esa línea va al hilo enseguida; cuando la ejecución termina, le sigue su respuesta final. Los hilos de correo son la excepción: el correo recibe solo la respuesta final completa (con los archivos adjuntos), más un breve correo de “en eso estoy” si un trabajo dura más de 60 segundos.
- Si una app entrega el mismo mensaje dos veces (Slack reintenta después de unos segundos, por ejemplo), el bot lo responde una sola vez.
- La conversación pertenece a la persona que conectó la app de chat, y las ejecuciones actúan en su nombre. Esa persona ve estos chats en la app.

## Conectar una app de chat

Necesitas administrar el bot para conectar una app de chat.

1. Abre el bot y luego **Perfil del bot** → **Avanzado** → **Apps de chat**.
2. Toca **Conectar una app de chat**.
3. Elige la **App** y ponle un **Nombre** a la conexión.
4. Pega las credenciales desde los ajustes de desarrollador de la app (consulta la tabla de abajo). Se guardan cifradas y nunca se vuelven a mostrar.
5. En **Remitentes permitidos**, agrega uno por línea: direcciones de correo (o `*@example.com` para todo un dominio), números de teléfono o ids de usuario. Puedes dejarlo vacío y agregar personas después; hasta entonces el bot no le responde a nadie.
6. Toca **Agregar**.
7. Casama muestra la **Dirección de webhook**. Pégala en los ajustes de webhook de la app. Telegram es la excepción: Casama configura su webhook por ti.

| App       | Qué pegas                                                                  | A dónde va el webhook                                     |
| --------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Telegram  | **Token del bot** de @BotFather                                                   | Se configura automáticamente                                          |
| Correo     | **Dirección de correo**, la **Clave de API** de Resend y el **Secreto de firma** del webhook     | Un webhook de entrada de Resend para el correo recibido                |
| SMS       | **Número de teléfono**, **SID de la cuenta** y **Token de autenticación** de Twilio                     | El webhook de mensajes entrantes del número en Twilio            |
| Slack     | **Token del bot** y **Secreto de firma**                                            | URL de solicitud de Event Subscriptions, suscrita a `message.im`, `app_mention`, `reaction_added` y `reaction_removed` |
| WhatsApp  | **ID del número de teléfono**, **Token de acceso** y **Secreto de la app** de la Cloud API      | URL de callback del webhook de Meta, con el **Token de verificación**       |
| Messenger | **Token de acceso de página** y **Secreto de la app**                                        | URL de callback del webhook de Meta, con el **Token de verificación**       |
| Feishu    | **ID de la app**, **Secreto de la app**, **Clave de cifrado** y **Token de verificación**          | La URL de solicitud de la suscripción a eventos de la app                   |
| iMessage  | Nada; elige tu **Mac**                                                      | Ninguno                                                       |
| Microsoft Teams | El **ID de la app** del bot de Azure y su secreto de cliente (**Secreto de la app**)             | El endpoint de mensajería del bot de Azure                         |
| Discord   | **ID de la app** (id de la aplicación), **Clave pública** y **Token del bot**                   | La Interactions Endpoint URL de la aplicación                |
| Linear    | **ID de usuario del bot en el gestor de incidencias**, una **Clave de API** y el **Secreto de firma** del webhook | Un webhook de Linear para incidencias y comentarios           |
| Jira      | **Dirección del sitio (https://…)**, **Correo de la cuenta**, **ID de usuario del bot en el gestor de incidencias**, una **Clave de API** (token de API) y el **Secreto de firma** del webhook | Un webhook de Jira para incidencia creada, incidencia actualizada y comentario creado |

Para WhatsApp y Messenger, Casama genera un **Token de verificación** para la configuración de Meta y lo muestra una sola vez, justo después de conectar. Cópialo en ese momento.

Las solicitudes de cada app se comprueban antes de que pase nada: el token secreto de Telegram, la firma al estilo Svix en el correo, la firma de Twilio en los SMS, las solicitudes firmadas de Slack, el `X-Hub-Signature-256` de Meta, la firma de solicitud de Feishu, el token firmado de Microsoft en Teams, la firma Ed25519 de Discord, `Linear-Signature` y el `X-Hub-Signature` de Jira. Una solicitud que no pasa la comprobación se rechaza. Feishu debe tener configurada una clave de cifrado; Casama descifra sus mensajes.

::: tip
¿No sabes cómo es el id de un remitente? Conecta con **Remitentes permitidos** vacío y pídele a esa persona que le escriba al bot. El mensaje aparece en **Actividad** como ignorado, con su id. Toca **Permitir** en él para agregarla a **Remitentes permitidos**.
:::

## Remitentes permitidos

La coincidencia es exacta y no distingue mayúsculas de minúsculas. `*@example.com` coincide con cualquier dirección de correo de ese dominio.

| App       | Usa                                                                    |
| --------- | ---------------------------------------------------------------------- |
| Telegram  | El id numérico de usuario de Telegram de la persona                                  |
| Correo     | Su dirección de correo, o `*@example.com`                                |
| SMS       | Su número de teléfono en formato internacional, como `+13125550123`     |
| Slack     | Su id de usuario de Slack                                                    |
| WhatsApp  | Su número de WhatsApp tal como lo envía Meta: solo dígitos, sin `+`            |
| Messenger | Su id de remitente con alcance de página                                            |
| Feishu    | Su open id                                                          |
| iMessage  | El número de teléfono o la dirección de correo desde la que escribe                    |
| Microsoft Teams | Su id de objeto de Microsoft Entra                                  |
| Discord   | Su id de usuario de Discord                                                  |
| Linear    | Su id de usuario de Linear                                                   |
| Jira      | Su id de cuenta de Atlassian                                             |

Para cambiar la lista más adelante, toca la app de chat en la pantalla **Apps de chat**, edita **Remitentes permitidos** y toca **Guardar**.

En una app de chat de correo propio, los remitentes permitidos se comparan con la línea De. El webhook de Resend no trae resultados de verificación del remitente, así que Casama lee los resultados que informa su API de correo recibido al obtener el cuerpo, y el bot indica en Actividad cuando no se pudo confirmar el dominio del remitente. La [dirección alojada](/guide/bot-email) de un bot rechaza el correo no confirmado en lugar de solo marcarlo.

## Hilos y respuestas

| App       | Una conversación por                                         | Cómo vuelve la respuesta                       |
| --------- | ------------------------------------------------------------ | --------------------------------------------- |
| Telegram  | Chat, o cada tema en un grupo con temas                   | Un mensaje en el mismo chat, en el mismo tema |
| Correo     | Remitente más asunto (se ignoran `Re:` y `Fwd:`)           | Un correo de respuesta con `Re:` y encabezados de hilo |
| SMS       | Número de teléfono                                                 | Un mensaje de texto                                |
| Slack     | Hilo de Slack                                                 | Una respuesta en ese hilo                        |
| WhatsApp  | Número de teléfono                                                 | Un mensaje de WhatsApp                            |
| Messenger | Remitente                                                       | Un mensaje de Messenger                           |
| Feishu    | Chat                                                         | Un mensaje en el mismo chat                    |
| iMessage  | Identificador                                                       | Un iMessage desde tu Mac                     |
| Microsoft Teams | Chat de Teams o conversación de canal                     | Una respuesta en la misma conversación              |
| Discord   | Canal                                                      | Una respuesta al comando `/ask`, o un mensaje en el canal pasados 15 minutos |
| Linear    | Incidencia                                                        | Un comentario en la incidencia                        |
| Jira      | Incidencia                                                        | Un comentario en la incidencia                        |

Las respuestas se envían en el formato propio de cada app, así que las negritas, los enlaces, las listas y el código se ven bien en lugar de mostrar `**` y `#` sin procesar: Telegram y el correo reciben texto enriquecido, Slack y WhatsApp sus propias marcas, Jira su formato de documento, y SMS, iMessage, Messenger y Feishu texto plano limpio con los enlaces escritos como “texto (url)”. Discord, Teams y Linear muestran el Markdown tal cual. Las tablas se convierten en texto alineado donde la app no tiene tablas.

Mientras el bot trabaja, Telegram y Messenger muestran que está escribiendo. En Telegram, una reacción 👀 en tu mensaje indica que llegó (Slack hace lo mismo con una reacción de ojos).

Las respuestas largas se envían en partes, cortadas en un párrafo, una línea, una oración o una palabra, para que no se corte nada. Cada parte cabe en el límite de la app: 1,600 caracteres en SMS, 2,000 en Messenger y Discord, 4,096 en Telegram y WhatsApp, 10,000 en Feishu, 25,000 en Teams, 39,000 en Slack, 30,000 en Jira y 50,000 en Linear.

## Archivos, fotos y notas de voz

Los archivos van en ambos sentidos, como en la app de Casama.

- **Del bot:** las imágenes, los videos, el audio y los archivos que trae una respuesta llegan al chat después del texto, como fotos, videos y documentos donde la app los admite. Eso incluye los medios que crea el bot y los archivos de su computadora a los que enlaza la respuesta. Con un solo archivo y una respuesta corta, el texto va como pie del archivo. Una respuesta envía hasta 10 archivos.
- **Cuando una app no acepta un archivo** (demasiado grande, un tipo que rechaza o más de 10), el bot envía en su lugar un enlace, con su nombre y tamaño. Los SMS envían imágenes de hasta 5 MB por MMS y todo lo demás como enlace. Teams muestra imágenes de hasta 1 MB en el chat y envía los demás archivos como enlaces.
- **Al bot:** las fotos, los archivos y las notas de voz que envían las personas se guardan como adjuntos en la app, para que el bot pueda ver una imagen o leer un PDF. Cada archivo puede pesar hasta 25 MB (el límite propio de Telegram para bots es de 20 MB), hasta 10 por mensaje, y cuentan para la cuota diaria de adjuntos (300 archivos y 1 GB) de la persona que conectó la app de chat. Un archivo que no puede pasar igual le llega al bot como una nota que dice qué archivo y por qué. Los stickers, las ubicaciones y los contactos todavía no se transmiten.
- **Las notas de voz** también se convierten en texto cuando el espacio de trabajo puede transcribir, así que el bot responde a lo que se dijo.
- **En Discord**, dale al comando de barra una opción opcional de adjunto para enviarle un archivo al bot.

Al bot se le indica en qué app de chat está y que sus archivos se entregan ahí.

**Sobre los enlaces:** un enlace a un archivo funciona para cualquiera que lo tenga, sin iniciar sesión, durante 7 días. Solo se envía al chat para el que se creó. Si eliminas el archivo en Casama, sus enlaces dejan de funcionar.

Si no se puede enviar una respuesta, el error aparece en la app de chat en la lista y en su **Actividad**.

## Reacciones

Las reacciones van en ambos sentidos en Telegram, Slack y WhatsApp:

- **Entrantes:** cuando alguien de la lista de permitidos reacciona a un mensaje en la app de chat, la reacción aparece en ese mensaje en el chat de Casama, con su nombre en la app de chat. El bot la ve la próxima vez que trabaja en el chat. Si la quitan ahí, también se quita en Casama. Las reacciones a mensajes enviados antes de que llegara esta función no se emparejan.
- **Salientes:** cuando el bot reacciona a un mensaje, la reacción se agrega al mismo mensaje en la app de chat. Telegram solo permite su propio conjunto de emojis de reacción: 😂 se envía como 🤣 y 😮 como 😱, y un emoji sin nada parecido no se envía ahí (igual se ve en Casama).

Notas para cada app:

- **Telegram:** en los grupos, las reacciones le llegan al bot solo cuando es administrador. Las apps de chat conectadas antes de que existieran las reacciones se actualizan la próxima vez que llega un mensaje.
- **Slack:** tu propia app de Slack necesita el alcance `reactions:read` y los eventos de bot `reaction_added` y `reaction_removed`. La app de Slack de Casama los pide; los espacios de trabajo que la instalaron antes tienen que volver a instalarla.
- **WhatsApp:** las reacciones llegan como mensajes de reacción de WhatsApp; no hay nada que configurar.

Discord, Messenger, Teams, Feishu, iMessage, el correo, SMS, Linear y Jira no transmiten reacciones.

## Bots que escriben primero

Un bot puede iniciar un mensaje nuevo a través de una de sus apps de chat, por ejemplo para avisarte que terminó un trabajo largo. Solo puede escribirles a personas de la lista de permitidos de esa app de chat, y enviar es una acción de alto riesgo, así que con la autonomía predeterminada te pregunta primero. Consulta [Autonomía y aprobaciones](/guide/autonomy).

## Rutinas con mensajes

Una rutina puede empezar cuando llega un mensaje que coincide. Filtra por app de chat, remitente (`*@example.com` funciona), asunto o texto del mensaje. Sin un filtro de remitente, una rutina solo escucha a las personas de la lista de permitidos de la app de chat. Con uno, también escucha a ese remitente aunque no esté en la lista: por ejemplo, una rutina puede archivar cada factura que envía por correo un proveedor, aunque el proveedor no pueda chatear con el bot. Un mensaje que inicia una rutina no se responde además. En la hoja de la rutina, elige **Mensajes**. Consulta [Rutinas](/guide/routines).

## Aprobaciones en el chat

Cuando una ejecución iniciada desde Telegram, Slack o Discord necesita tu aprobación, la solicitud también se publica en el chat con los botones **Aprobar** y **Denegar**. Solo las personas de la lista de permitidos de la app de chat pueden pulsarlos; la decisión cuenta como tomada por la persona que conectó la app de chat, y los botones se reemplazan por quién la aprobó o la denegó. La notificación habitual y la tarjeta en la app siguen funcionando. En Telegram no hay nada que configurar: Casama le pide a Telegram las pulsaciones de botones por su cuenta. En Discord, las pulsaciones llegan a la misma Interactions Endpoint URL que los comandos.

## Slack

En Slack, las personas pueden escribirle al bot directamente o @mencionarlo en un canal. La mención se quita antes de que el bot lea el mensaje. Una reacción de ojos en el mensaje indica que llegó.

Cuando una ejecución iniciada desde un hilo de Slack necesita tu aprobación, la solicitud también se publica en ese hilo con los botones **Aprobar** y **Denegar**. Solo las personas de la lista de permitidos de la app de chat pueden pulsarlos; la decisión cuenta como tomada por la persona que conectó la app de chat, y el mensaje indica entonces quién la aprobó o la denegó. La notificación habitual y la tarjeta en la app siguen funcionando. Si en cambio decides en la app de Casama (o la solicitud se queda sin tiempo), el hilo recibe una línea que lo dice, como “Aprobado en Casama por Oliver.” Los pasos de alto riesgo nunca tienen botones en una app de chat: se deciden en Casama.

Las apps de chat no pueden mostrar las tarjetas que dibuja un bot en la app de Casama. Cuando la respuesta de un bot tiene una ahí, la app de chat recibe sus palabras en su lugar: la pregunta, las opciones con letras y qué responder.

Para usar los botones con tu propia app de Slack, activa **Interactivity** en los ajustes de la app de Slack y pon como su URL de solicitud la **Dirección de webhook** seguida de `/interact`. Dale al token del bot los alcances `app_mentions:read`, `chat:write`, `files:read`, `files:write`, `im:history`, `im:read`, `reactions:read` y `reactions:write`, y suscríbete a los eventos de bot `app_mention`, `message.im`, `reaction_added` y `reaction_removed`.

### Instalar la app de Slack de Casama

Un servidor puede ejecutar su propia app de Slack, para que las personas conecten Slack con un clic en lugar de pegar un token de bot. Quien administra el servidor registra la app de Slack y configura `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET` y `SLACK_SIGNING_SECRET`. Las direcciones de la app de Slack son, en la dirección pública de la API del servidor:

| Ajuste de Slack              | Dirección                |
| -------------------------- | ---------------------- |
| URL de redirección de OAuth         | `/hooks/slack/oauth`   |
| Event Subscriptions        | `/hooks/slack/events`  |
| URL de solicitud de Interactivity  | `/hooks/slack/interact` |

`GET /v1/channels/slack/install?bot_id=…` devuelve la dirección de inicio de sesión de Slack. Cuando lo apruebas en Slack, la app de chat se crea para ese bot, contigo en su lista de permitidos. Cada espacio de trabajo de Slack habla con un bot de Casama a través de la app del servidor; instalarla de nuevo para otro de tus bots la mueve. Si el espacio de trabajo ya habla con el bot de otra persona (otra cuenta o un colega), la instalación se rechaza y nada cambia: esa persona primero tiene que quitar Slack de las apps de chat de su bot. Sin esos ajustes, la solicitud responde que el servidor no tiene app de Slack, y conectas tu propia app de Slack con un token de bot como se explica arriba. En la app, es **Agregar a Slack** arriba de las **Apps de chat** de un bot. En el repositorio hay un manifiesto de app de Slack listo para usar en `infra/slack/`.

Al principio solo tú puedes hablar con el bot. Agrega los ids de usuario de Slack de tus colegas a la lista de permitidos, o abre la app de chat y activa **Cualquiera en este espacio de trabajo de Slack**: así todos en ese espacio de trabajo de Slack pueden hablar con él, pero no los invitados de otros espacios de trabajo en un canal compartido (Slack Connect). Los botones de aprobación siguen funcionando solo para las personas de la lista de permitidos.

## Microsoft Teams

Las personas le escriben al bot en chats y canales de Teams. En un canal, @menciónalo; la mención se quita antes de que el bot lea el mensaje.

1. En Azure, crea un bot de Azure y un secreto de cliente para él.
2. En Casama, conecta **Microsoft Teams** con el **ID de la app** del bot y el secreto de cliente como **Secreto de la app**.
3. Pega la **Dirección de webhook** como endpoint de mensajería del bot de Azure, y agrega el canal de Teams al bot de Azure.

## Discord

### El bot de Discord de Casama

En Casama Cloud no necesitas tu propia aplicación de Discord. Casama ejecuta una para todos.

1. Abre **Ajustes** → **Apps de chat** → **Conectar Discord**, o las **Apps de chat** de un bot → **Usar el bot de Discord de Casama**.
2. El inicio de sesión de Discord se abre en tu navegador. Permite el acceso a Casama. Esto agrega los comandos de Casama a tu cuenta de Discord; no agrega el bot a ningún servidor.
3. El bot de Casama te envía un mensaje directo. Responde ahí como le responderías a una persona.

O empieza en Discord: agrega Casama a tu cuenta de Discord con su [enlace de instalación](https://discord.com/oauth2/authorize?client_id=1575022225692827819) (o **Add App** en el perfil del bot de Casama) y luego envíale al bot el correo de tu cuenta de Casama, en un mensaje directo o como la pregunta de `/ask`. Casama envía un enlace a esa dirección; ábrelo y toca **Conectar** antes de 15 minutos. El bot da la misma respuesta tenga o no cuenta esa dirección.

#### ¿Eres nuevo en Casama?

Puedes registrarte desde Discord sin la app. Envíale al bot de Casama tu dirección de correo de la misma forma. El enlace que te envía Casama configura tu cuenta: toca **Configurar mi cuenta** y Casama crea tu cuenta, un primer espacio de trabajo y un primer bot llamado Casama, y conecta esta cuenta de Discord contigo. Mientras la lista de espera de Casama Cloud esté activa, el enlace sin una invitación agrega tu dirección a la [lista de espera](https://casama.ai/waitlist); Casama te escribe cuando tengas acceso, y entonces le envías tu correo al bot otra vez. El bot envía como máximo 3 correos por hora a una cuenta de Discord y 3 al día a una dirección, y ninguno a direcciones desechables.

Tus mensajes van a tu chat **General**, el mismo chat que en la app. También puedes usar **/ask** en cualquier lugar de Discord (un servidor, otro MD): solo tú ves la respuesta, salvo que actives su opción **share**. Empieza un mensaje con **@Nombre** para enviárselo una vez a otro bot. **/bots** elige con qué bot hablas, **/stop** detiene lo que está haciendo, **/help** muestra los comandos y **/disconnect** desconecta Discord. Cuando un bot necesita tu OK, aparecen los botones **Aprobar** y **Denegar** en el MD. Las ejecuciones iniciadas desde Discord siempre preguntan, incluso cuando el espacio de trabajo tiene activado el acceso total.

Una cuenta de Discord pertenece a una cuenta de Casama; si la conectas de nuevo desde otra cuenta, se mueve. Si Discord no deja que el bot te escriba primero (a veces hace falta un servidor en común), `/ask` sigue funcionando, y agregar Casama a tu cuenta con el enlace de instalación permite que el bot te escriba.

Para ofrecer lo mismo en tu propio servidor, registra una aplicación de Discord (los pasos están en `infra/discord/` en el repositorio) y configura `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY` y `DISCORD_BOT_TOKEN` en la API y el worker. El worker mantiene abierta una conexión al Gateway para los mensajes directos; con varios workers, solo uno la mantiene.

### Tu propia aplicación de Discord

Discord solo entrega mensajes normales a los bots que mantienen abierta una conexión en vivo, algo que un servidor de webhooks no hace. Por eso, las personas hablan con tu propio bot mediante un comando de barra, como `/ask`, con una opción de texto para la pregunta.

1. En el Discord Developer Portal, copia el **Application ID** y la **Public key** de la aplicación, y el token del bot.
2. En Casama, conecta **Discord** con esos datos como **ID de la app**, **Clave pública** y **Token del bot**.
3. Pega la **Dirección de webhook** como la **Interactions Endpoint URL** de la aplicación.
4. Registra un comando de barra para la aplicación con una opción de tipo texto.

Discord muestra “thinking…” mientras el bot trabaja. La respuesta contesta al comando si está lista en 15 minutos; si no, llega como un mensaje en el canal.

## Dale a un bot una incidencia de Linear o Jira

Conecta Linear o Jira como app de chat y podrás pasarle una incidencia a un bot como se la pasarías a un colega.

- **Asigna una incidencia** al usuario del gestor que representa al bot, o créala ya asignada. El bot empieza a trabajar con el título y la descripción de la incidencia.
- **Comenta** en una incidencia que tiene el bot para continuar la conversación. Cada incidencia es una conversación de Casama, así que el bot conserva el contexto.
- **La respuesta del bot** se publica como comentario en la incidencia. Los cambios que hace el propio bot se ignoran, así que no responde a sus propios comentarios.

Las personas que asignan incidencias o comentan tienen que estar en la lista de **Remitentes permitidos**, con su id de usuario de Linear o su id de cuenta de Atlassian.

### Linear

1. Crea un usuario de Linear para el bot y copia su id de usuario. Crea una **Clave de API** personal para ese usuario; el bot comenta con ella.
2. En los ajustes de Linear, agrega un webhook para **Issues** y **Comments** que apunte a la **Dirección de webhook**, y copia su secreto de firma.
3. En Casama, conecta **Linear** con el **ID de usuario del bot en el gestor de incidencias**, la **Clave de API** y el **Secreto de firma**.

### Jira Cloud

1. Crea una cuenta de Atlassian para el bot y un token de API para ella.
2. En Casama, conecta **Jira** con tu **Dirección del sitio (https://…)**, el **Correo de la cuenta** de la cuenta del bot, su id de cuenta como **ID de usuario del bot en el gestor de incidencias**, el token de API como **Clave de API** y un **Secreto de firma** que tú inventes.
3. En los ajustes del sistema de Jira, agrega un webhook a la **Dirección de webhook** con ese secreto, para incidencia creada, incidencia actualizada y comentario creado.

El bot no cambia el estado de la incidencia mientras trabaja; indica cómo van las cosas en su comentario.

Para que un bot use Linear o Jira como herramienta (buscar incidencias, crear nuevas), conecta la app desde [Apps y conexiones](/guide/connections).

## iMessage

iMessage no tiene API para bots, así que tu propia Mac hace el trabajo a través de la app de escritorio.

1. En tu Mac, abre la app de escritorio y activa **Usar esta computadora para bots**.
2. En **Qué pueden hacer los bots**, permite **Mensajes (iMessage)**.
3. Dale a la app de escritorio acceso total al disco en la Configuración del Sistema de macOS, para que pueda leer Mensajes.
4. En las **Apps de chat** del bot, conecta **iMessage** y elige tu **Mac**.

Tu Mac lee los mensajes nuevos y envía las respuestas a través de Mensajes. Casama busca mensajes nuevos cada minuto. La primera comprobación solo toma un punto de partida, así que nunca se responden mensajes viejos. Solo se leen los mensajes individuales; los chats grupales se dejan en paz. Solo el propietario de la Mac puede conectarla, y solo los bots permitidos en esa Mac pueden usarla. Las fotos y los archivos van en ambos sentidos cuando la Mac tiene la app de escritorio más reciente; hasta entonces, los archivos del bot llegan como enlaces. Consulta [Tu propia computadora](/guide/companion).

## Administrar una app de chat

En la pantalla **Apps de chat**:

- Usa el interruptor junto a una app de chat para desactivarla y activarla.
- Toca una app de chat para ver su **Dirección de webhook**, editar **Remitentes permitidos** y leer su **Actividad**: respondido, enviado, inició una rutina, ignorado o fallido. Toca **Permitir** en un mensaje ignorado para dejar entrar a ese remitente.
- Toca **Desconectar** para quitarla. Sus credenciales guardadas se eliminan.

## Límites

- Feishu no tiene instalación con un clic. Slack la tiene solo en los servidores que ejecutan su propia app de Slack, y por ahora solo a través de la API.
- Los botones de aprobación están solo en Telegram y Slack. En otros lugares, las aprobaciones llegan a la app como de costumbre.
- En Discord, el bot solo escucha su comando de barra, no los mensajes normales.
- No se admiten los chats grupales en WhatsApp ni en iMessage.
- iMessage necesita que tu Mac esté encendida, con la app de escritorio abierta.
- Los adaptadores siguen la documentación pública de cada proveedor y se probaron con sustitutos, todavía no con cada proveedor real. Teams y Discord solo se probaron con solicitudes de prueba firmadas.
- Si tu servidor está detrás de un proxy, configura `PUBLIC_API_URL` para que las firmas y las direcciones de webhook usen tu dirección pública. Consulta [Configuración](/self-hosting/configuration).

## Relacionado

- [Dirección de correo de un bot](/guide/bot-email)
- [Chat](/guide/chat)
- [Rutinas](/guide/routines)
- [Tu propia computadora](/guide/companion)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Voz y llamadas](/guide/voice)
