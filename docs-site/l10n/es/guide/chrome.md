# Casama para Chrome

Casama para Chrome conecta tu navegador con tus bots de Casama. Pregúntale a un bot sobre la página en la que estás, envíale cosas para guardar o para trabajar, y responde a lo que necesitan tus bots sin abrir la app. Funciona en Chrome y en los navegadores que instalan desde la Chrome Web Store (Brave, Arc, Vivaldi, Opera). También está disponible para [Edge y Firefox](#edge-and-firefox).

Solo lee una página cuando se lo pides: cuando empiezas un mensaje sobre ella, activas un chip, usas su menú o un atajo, o la guardas. Cambiar de pestaña solo actualiza los chips con la dirección y el título de la nueva pestaña. No se lee nada en segundo plano, y nada sale de tu navegador hasta que envías o guardas.

## Instalar e iniciar sesión

1. Instala **Casama** desde la [Chrome Web Store](https://casama.ai/get/chrome) (o desde [Edge Add-ons](https://casama.ai/get/edge) en Microsoft Edge) y luego fíjala en la barra de herramientas desde el menú de la pieza de rompecabezas.
2. Se abren los ajustes de la extensión. Lee lo que envía y toca **Agree and continue**.
3. Elige dónde puede leer páginas (consulta [Acceso a sitios](#site-access)). Se recomienda **On all sites**.
4. Inicia sesión de una de estas tres formas:
   - **Con la app web**: en [app.casama.ai](https://app.casama.ai), abre **Iniciar sesión en otro dispositivo** y toca **Conectar Chrome**. La app web le pasa el inicio de sesión a la extensión.
   - **Con un enlace de inicio de sesión**: en la app, toca **Iniciar sesión en otro dispositivo**, copia el enlace y pégalo en la extensión.
   - **Con un código por correo**: escribe tu dirección de correo y luego el código de seis dígitos.

Para usar un servidor autoalojado, toca **Change** junto al servidor antes de iniciar sesión y escribe su dirección. Más adelante puedes agregar más cuentas y servidores desde el menú **Account**, y también cambiar de espacio de trabajo ahí.

## El panel lateral

Haz clic en el botón de Casama de la barra de herramientas, o presiona <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, para abrir el panel lateral. Tiene cuatro pestañas.

### Chat

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Elige un bot o un chat grupal y una conversación arriba, escribe y presiona <kbd>Enter</kbd>. También puedes cambiar de espacio de trabajo desde el encabezado del panel. La respuesta llega en tiempo real con un historial de herramientas plegable (que incluye qué lugar de computadora usó el bot), tarjetas de datos enriquecidas y en vivo (clima, vuelos con seguimiento de precios, alojamientos, productos, envíos, gráficos, tablas, listas de verificación, pedidos y más), y tarjetas integradas de Takeover / Share Login, de secretos y de MCP en el chat. **Stop** termina una respuesta. Debajo de una respuesta, **Copy** la copia, **Read aloud** la reproduce (con un botón Stop), y puedes **Edit**, **Regenerate**, **Branch**, **Delete** o **Report** los mensajes. Pasa el cursor sobre un mensaje y haz clic en la carita para reaccionar con uno de seis emojis; haz clic en un chip de reacción para agregarla, o en el tuyo para quitarla (consulta [Reacciones](/guide/chat#reactions)). Mientras un bot usa la pantalla de una computadora en la nube, aparece sobre el chat una **Screen Card** plegable con un cursor de bot animado.

Encima del cuadro, los chips muestran lo que va con tu mensaje:

| Chip | Qué envía | Activado de forma predeterminada |
|---|---|---|
| **Page** | La dirección y el título de la pestaña | Sí |
| **Selection** | El texto que seleccionaste, hasta 8,000 caracteres | Sí |
| **Page text** | El texto legible de la página, hasta 60,000 caracteres. En un PDF es **PDF text**; en un video de YouTube es **Transcript**, con el punto del video en el que estás | No |
| **Screenshot** | Lo que se ve en la pestaña | No |

Toca un chip para activarlo o desactivarlo en este mensaje; cambia los valores predeterminados en Settings. Cuando empiezas a escribir, cada chip muestra su tamaño, porque una página larga es mucho para que lea un bot y usa más créditos. El chip de selección también aparece en ese momento, si seleccionaste algo.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Agrega archivos con **Attach**, pegando una imagen o soltando archivos o imágenes de la página en el panel. **Region** te permite arrastrar un recuadro sobre la página para enviar solo esa parte. **Mic** transcribe lo que dices (Settings pide acceso al micrófono una vez).

Debajo de cada mensaje que enviaste, **What was sent** muestra exactamente lo que se envió con él y enlaza al historial de la ejecución en la app.

Más en el cuadro:

- Escribe **/** para ver tus [comandos de página](#page-commands) y las habilidades del bot; elige uno para completar el cuadro.
- Escribe **@** para mencionar una app conectada (`@App`), un bot (`@Bot` en chats grupales), o agregar al mensaje otra pestaña abierta o un grupo de pestañas. Chrome pide una vez permiso para que Casama vea los títulos de tus pestañas; una pestaña solo se lee cuando la eliges.
- **Point** te permite hacer clic en una tabla, un botón o una parte de la página para decir “esto”.
- Cuando seleccionaste texto y el modelo de IA integrado de Chrome está en tu computadora, **On this computer** ofrece Summarize, Explain y Translate. La respuesta se genera en tu computadora y no se envía nada. Sin el modelo, estas opciones no aparecen.
- **Send less of long pages** (activado de forma predeterminada en Settings) recorta una página larga, en tu computadora, a las partes que coinciden con tu pregunta antes de enviarla. “What was sent” indica cuándo lo hizo.

**Call**, arriba, inicia una llamada en vivo con el bot mientras miras la página. El bot conoce la dirección y el título de la página (cuando el chip Page está activado), y lo que se dijo se guarda en la conversación al colgar.

Cuando vuelves a una página sobre la que chateaste o que resaltaste, **This page before** te lo indica. Toca **Show** para ver esos chats y resaltados; solo entonces el panel consulta a tu servidor.

### Buzón

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtra por **All**, **Needs you**, **Briefs** o **Updates**. El resumen de hoy va arriba, seguido de todo lo que te espera: solicitudes de toma de control (con **Share Login**), pasos que esperan aprobación (con vistas previas de argumentos con datos ocultos y distintivos del lugar de la computadora: **Approve**, **Deny** o **Always allow**), secretos que pidieron los bots, propuestas de habilidades, sugerencias (con vencimiento y **Don't suggest again**), novedades con estado de lectura y ejecuciones en curso con **Stop**. El distintivo del botón de la barra de herramientas cuenta lo que está esperando.

### Biblioteca

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Guarda la página en la [Biblioteca](/guide/library) como **Markdown**, **PDF** o **Screenshot**, dentro de un proyecto si eliges uno. Un PDF es una copia limpia y legible del texto de la página; las imágenes se quedan como enlaces. Explora lo que creaste con búsqueda, filtros por tipo (**Images**, **Docs**, **Notes**, **Files**), miniaturas de portada, eliminación y tareas abiertas que puedes marcar ahí mismo. Debajo, envía la página a un bot: **Add page to knowledge**, **Add whole site** o **Make a task**. Lo que guardas sin conexión espera y se envía cuando vuelves a tener conexión.

### Más

**Esta página:** **Translate the page** (ahí mismo, en tu computadora, cuando Chrome puede; si no, el bot la traduce en el chat), **Read the page aloud** con la voz de tu computadora, **Watch part of this page** (haz clic en la parte, como un precio, y el bot te avisa cuando cambia; tu servidor revisa las páginas públicas, sin tus cookies, así que una página que requiere iniciar sesión no se puede seguir de esta forma; un seguimiento se detiene solo después de 90 días, puedes tener hasta 25 a la vez, y puedes pausar o detener los que creaste desde los seguimientos del bot), **Read it for me later** (el bot lo resume en tu próximo resumen) y **Send these tabs** (el grupo de pestañas en el que estás, o las pestañas de esta ventana, van con tu próximo mensaje).

Debajo: busca en tus conversaciones, ejecuta o pausa rutinas, mira la computadora en la nube de un bot (**Live view**: **Watch** aquí, **Pop out** en una ventana pequeña con video WebRTC en vivo opcional en computadoras de escritorio, o **Take over in Casama**), consulta tus créditos, la cuenta regresiva del tope diario, **Use Reset** con un clic, las horas de computadora y las claves de proveedores propios conectadas, y abre Settings.

**Record**, en el cuadro de chat, graba la pestaña en la que estás, con su sonido, durante hasta dos minutos (vuelve a presionarlo para detener). Chrome indica que la pestaña se está compartiendo mientras graba; el video va con tu próximo mensaje. Cerrar el panel detiene la grabación.

## En las páginas

Con acceso a sitios en todos los sitios o en los que elijas, Casama puede agregar algunas cosas a las páginas. Cada una tiene su propio interruptor en Settings, en **On pages**, y ninguna lee nada hasta que la tocas.

- **Selection bar** (desactivada hasta que la actives): selecciona texto y una pequeña barra ofrece Ask, Explain, Summarize, Translate, Highlight y tus primeros comandos de página.
- **Write button** (desactivado hasta que lo actives): en un cuadro de texto, el botón redondo **C** ofrece Draft, Rewrite, Shorten y Reply in my voice. El texto del bot se pone en el cuadro para que lo revises y lo envíes tú. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> en un cuadro de texto hace lo mismo.
- **Site helpers**: en videos de YouTube (resumen, capítulos), hilos de Gmail (resumen, borrador de respuesta), pull requests e incidencias de GitHub (resumen, notas de revisión), resultados de búsqueda (una respuesta), hilos largos en X, LinkedIn y Reddit, y páginas de compras (comparar, seguir el precio). Si un sitio cambia su página y un asistente no encuentra su lugar, el asistente se oculta.
- **Highlights**: **Highlight** en la barra de selección guarda el texto. Vuelve a aparecer en tu próxima visita, y tus bots pueden encontrarlo cuando preguntas por algo que leíste.

## Comandos de página

Prompts guardados que ejecutas con **/** en el panel, como “tldr: Resume esta página en tres viñetas para mi equipo”. Agrégalos y elimínalos en Settings, en **Page commands**. Se guardan en tu cuenta, así que todos los navegadores en los que inicias sesión los tienen.

El menú del clic derecho también tiene **Send this link's file to the bot's computer** (solo archivos públicos, a la propia computadora de ese bot), **Read it for me (in my next brief)** y **Watch part of this page for changes**.

## Clic derecho, atajos y barra de direcciones

Haz clic derecho en una selección, un enlace, una imagen o la página para ver las acciones de **Casama**: preguntar, explicar, resumir, traducir o reescribir una selección; recordarla; guardar una nota, un enlace, una imagen o la página en la Biblioteca; agregar la página al conocimiento de un bot; crear una tarea.

| Atajo | Hace |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Abrir el panel lateral |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Preguntar sobre la selección |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Capturar una parte de la página |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Guardar la página en la Biblioteca |

Cámbialos en `chrome://extensions/shortcuts`.

En la barra de direcciones, escribe `ca`, un espacio y luego tu pregunta para preguntarle al último bot que usaste.

## Notificaciones

Cuando un bot te necesita o termina, Chrome muestra una notificación. Una aprobación tiene los botones **Approve** y **Deny** en la propia notificación; haz clic en cualquier otra parte para abrir el panel. Desactiva las notificaciones en los ajustes de la extensión. Tu navegador aparece en la lista de dispositivos en Ajustes, donde **Cerrar sesión en todas partes** cierra la sesión en todos los navegadores y dispositivos a la vez.

## Acceso a sitios

Chrome solo permite que una extensión lea una pestaña con tu permiso. Elige una opción en Settings:

- **On all sites** (recomendado): el panel te sigue de pestaña en pestaña y puede leer la pestaña en la que estás cuando se lo pides.
- **On sites you pick**: lo mismo, pero solo en los sitios de tu lista.
- **When you click**: la extensión solo puede leer una pestaña después de que haces clic en su botón, o usas su menú o un atajo en ella. Cuando no puede, el panel muestra **Allow on this site**.

Elijas lo que elijas, solo lee cuando se lo pides.

## Páginas que nunca lee

- Las páginas propias de Casama, incluida la dirección de tu propio servidor si lo autoalojas.
- Cualquier página con un campo de contraseña o de tarjeta. Las capturas y los guardados también las omiten.
- Sitios de bancos y pagos, salud, administradores de contraseñas e identificación oficial, de forma predeterminada.
- Los sitios de tu **never-list** en Settings, uno por línea.

En esas páginas, los chips dicen por qué no se envía nada.

## Privacidad

Lo que envías pasa a formar parte de la conversación en tu servidor de Casama, como cualquier mensaje. La extensión guarda tu inicio de sesión y tus ajustes solo en este navegador y nunca los sincroniza con tus otras computadoras. Consulta [Privacidad y seguridad](/guide/privacy) y la [política de privacidad](https://casama.ai/privacy#chrome).

## Bots en tu navegador

Los bots que elijas pueden abrir páginas y actuar en este navegador, donde ya tienes la sesión iniciada en tus sitios, así que nunca necesitan tus contraseñas.

**Vincúlalo.** En el panel, abre **More**, elige los bots en **Your browser** y presiona **Let bots use this browser**. Entonces el navegador aparece en la app en Ajustes, Conexiones del dispositivo, donde también puedes desvincularlo. Un propietario del espacio de trabajo puede desactivar esto para todos en los ajustes del espacio de trabajo.

**Qué navegador usa un bot.** Un chat que inicias desde la extensión usa tu navegador mientras está en línea; los demás chats usan la propia computadora del bot. Di “en mi navegador” para pedir el tuyo. Una rutina o un seguimiento de página se pueden configurar para usar tu navegador y esperarlo (o usar la computadora del bot) cuando no está en línea. Solo la persona que creó una rutina puede dirigirla a su propio navegador: si otra persona la edita, vuelve a la computadora del bot. Un seguimiento de página se ejecuta por su cuenta, así que solo lee los sitios que configuraste en **Always allow** y nunca pregunta.

**Lo que ves.**

- Cada bot trabaja en su propio grupo de pestañas, con su nombre, normalmente contraído mientras navegas. Solo ve las pestañas de ese grupo: arrastra una pestaña adentro para compartirla y sácala para recuperarla.
- Una pestaña en la que trabaja un bot tiene un marco de color y un banner con **Stop**.
- Chrome muestra una barra que dice que Casama empezó a depurar este navegador. Así es como los bots hacen clic y escriben. Su botón **Cancel** también detiene al bot.
- La pestaña **More** del panel muestra los pasos de cada bot a medida que avanza, con **Stop**.

**Tomar el control.** Haz clic o escribe en la pestaña y el bot se pausa (“You took over”). Presiona **Hand back** en el banner o en el panel cuando termines.

**Lo que te pregunta primero.** Una pequeña ventana de Casama (y una notificación) pregunta antes de que:

- un bot use un sitio por primera vez: **Allow this once**, **Always allow** o **Never**;
- un clic envíe, elimine, publique, comparta o inicie sesión, o la tecla Enter de un formulario lo haga;
- presione Enter (o Ctrl o Cmd con Enter) en un cuadro de texto que no sea de búsqueda, porque los cuadros de chat y de comentarios envían así;
- escriba en otro sitio un texto que leyó en un sitio;
- ponga un archivo en el campo de carga de una página.

Si no hay respuesta en 5 minutos, cuenta como un no.

**Lo que los bots nunca hacen.** Las compras, los cambios de contraseña, los campos de contraseña, los números de tarjeta y los códigos de un solo uso te los pasan a ti: el bot se detiene y dice qué falta. Las páginas propias de Casama siempre están bloqueadas, así que un bot no puede aprobar sus propios pasos. Los sitios de bancos y pagos, salud, administradores de contraseñas e identificación oficial también están bloqueados; puedes dejar que los bots pidan usar un tipo en **Settings**, en **Your browser**, donde también indicas los sitios que pueden usar sin preguntar y los que nunca pueden usar. Tu lista de sitios bloqueados también se aplica a los bots. El texto que una página oculta a las personas (invisible, fuera de la página, diminuto) se excluye de lo que lee el bot.

**Qué más puede hacer.** Leer la página, completar formularios (con Sobre ti, la memoria o un archivo), copiar tablas a un CSV, descargar archivos con tu sesión iniciada a la Biblioteca, poner archivos de la Biblioteca en campos de carga, responder a los diálogos de la página y, para desarrolladores, leer la consola y las solicitudes de red de la pestaña.

**Detener.** Cualquiera de estas acciones detiene al instante el trabajo del bot en tu navegador y cancela su tarea: **Stop** en el banner, **Stop** en el panel, **Cancel** de Chrome, cerrar el grupo de pestañas del bot o desvincular. Si el navegador pierde la conexión, el paso en curso termina y el bot continúa cuando vuelve la conexión.

**Enseña con el ejemplo.** En **Your browser**, elige un bot y presiona **Teach in this tab**, y luego haz la tarea una vez. Casama graba las páginas que abres por su dirección, en qué haces clic y lo que escribes (nunca contraseñas) y escribe una habilidad; **Save skill** la guarda. Los pasos se repiten en tu navegador sin el modelo.

**Para administradores.** Las políticas empresariales de Chrome pueden configurar `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` y `ExtensionDisabled` para Casama para Chrome.

Inyección de prompts: una página puede intentar convencer a un bot de hacer algo. Las preguntas de arriba, el filtro de texto oculto y los lugares bloqueados lo hacen mucho más difícil, pero no imposible, así que vigila lo que hace un bot en los sitios importantes.

## Este navegador como dispositivo

Los bots que permitas pueden preguntarle algunas cosas a este navegador desde cualquier lugar: Telegram, tu teléfono, una rutina. Cada una está desactivada hasta que la actives en **Settings**, en **This browser as a device**, y en ese momento Chrome pide su permiso.

- **La pestaña al frente:** para “¿qué estoy viendo?”. Su dirección, su título, tu selección y, con acceso a sitios, su texto. Se lee solo cuando un bot lo pide y nunca se guarda. La pregunta rápida de la app de escritorio en Windows y Linux también lo usa, para saber en qué pestaña estás.
- **Historial y marcadores:** para “el artículo que leí la semana pasada”. Solo se envían las páginas que coinciden con la búsqueda, como máximo 50; nunca se guardan.
- **Iniciar rutinas:** una rutina puede empezar cuando abres un sitio que menciona, termina una descarga o agregas un marcador. Solo se envían esos eventos, y solo cuando una de tus rutinas empieza con ellos. Los sitios de bancos, salud, administradores de contraseñas e identificación oficial, y los propios de Casama, nunca inician rutinas.
- **Resumen de actividad:** minutos por sitio, por hora (solo nombres de sitios, nunca páginas ni títulos), para los resúmenes de fin de día. Se guarda 30 días.

Qué bots pueden preguntar está en la app, en Ajustes, Conexiones del dispositivo, donde puedes impedir que un bot pregunte. **Private models only** envía lo que comparte este navegador, y el contenido de páginas que envías desde el panel, solo a los bots cuyos modelos se ejecutan todos de forma privada; si no, el modelo integrado de Chrome responde en esta computadora cuando puede (“Nothing was sent”), o no se envía nada.

**Bring in your bookmarks** pone tus marcadores (y tu lista de lectura) en el conocimiento de un bot como una sola lista de títulos y direcciones, una vez. Después de eso no se sincroniza nada.

**Notas de reuniones a partir de los subtítulos**, donde tu espacio de trabajo lo tenga: en una llamada de Google Meet, abre la pestaña **More** del panel y presiona **Take notes from captions** después de avisarles a los demás (hay una nota para pegar en el chat de Meet). Mientras funciona, aparece un banner en tu pantalla. Activa primero los subtítulos en Meet: las notas salen de ellos y no se graba audio. **Stop and write notes** envía la transcripción al bot; **Stop without sending** no envía nada. Grabar lo que dicen otras personas puede requerir su consentimiento donde estés.

## Agentes de programación en tu navegador

Cuando un bot ejecuta Claude Code o Codex en tu computadora y este navegador está vinculado y le da acceso a ese bot, el agente de programación puede abrir páginas en tu navegador para revisar su trabajo, incluidas direcciones locales como `http://localhost:3000`. Trabaja en el grupo de pestañas del bot con las mismas reglas que el bot: las mismas preguntas, los mismos sitios bloqueados y el mismo Stop. Su acceso termina cuando termina la tarea del bot.

## Edge y Firefox

**Edge**: instala **Casama** desde [Edge Add-ons](https://casama.ai/get/edge). Es la misma extensión, con el panel lateral y todo lo de esta página. Dos diferencias: Edge no tiene servicio de notificaciones push para extensiones, así que las notificaciones de aprobación llegan en menos de un minuto en lugar de al instante, y las demás novedades (el resultado de una rutina, el mensaje de un bot) aparecen en el panel y en el distintivo de la barra de herramientas sin notificación; y las respuestas rápidas en tu computadora usan el modelo integrado propio de Edge cuando tu Edge lo tiene.

**Firefox** (140 o posterior): instala **Casama** desde Firefox Add-ons. Permite preguntar sobre páginas, guardar, comandos de página, el menú del clic derecho, atajos y el Buzón. No tiene [bots en tu navegador](#bots-in-your-browser) (Firefox no tiene una interfaz para ello), [este navegador como dispositivo](#this-browser-as-a-device), la grabación de pestañas, las notas de reuniones ni los asistentes [en las páginas](#on-pages) (la barra de selección, el botón de escritura, los asistentes de sitios y los resaltados): Firefox no puede mantener el inicio de sesión de la extensión fuera del alcance de los scripts que se ejecutan en las páginas. Además:

- El panel es la barra lateral de Firefox. El botón de la barra de herramientas y <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> la abren.
- Inicia sesión con un enlace de inicio de sesión o un código por correo. No hay paso de **Conectar Chrome**: Firefox no deja que una página web le pase un inicio de sesión a la extensión.
- Las notificaciones de aprobación no tienen los botones **Approve** y **Deny**. Al hacer clic en una, se abre la aprobación en la app web, y llegan en menos de un minuto. Las demás novedades aparecen en la barra lateral y en el distintivo.
- **Read aloud** se reproduce en la barra lateral, así que se detiene cuando la cierras.
- Al instalarla, Firefox muestra lo que la extensión envía a tu servidor de Casama: tu inicio de sesión, tus mensajes y el contenido de páginas que envías. Importar marcadores pide permiso por separado.

