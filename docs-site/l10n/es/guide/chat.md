# Chatear con un bot

Un chat es donde le das trabajo a un bot y ves cómo lo hace: sus respuestas, cada paso que da, los archivos que crea y cualquier pregunta que tenga para ti. Cada bot guarda sus propias conversaciones, y lo que aprende en un chat puede recordarlo en los demás.

## Iniciar una conversación

1. Selecciona un bot en la barra lateral (en un teléfono, tócalo en **Chats**).
2. Escribe en el campo de mensaje y envía.

En una computadora, Casama abre el último chat que tenías abierto, listo para escribir.

Al abrir un bot llegas a tu chat **General** con él. Ahí es donde hablan día a día y donde el bot se comunica contigo: ahí llegan los resúmenes de la mañana, los resultados de las rutinas y las sugerencias.

El trabajo que necesita su propio espacio se hace en un **tema**:

- **Hacerlo** en una sugerencia abre un tema donde el bot hace el trabajo y luego publica un resultado de una línea en General con un enlace al tema.
- Para iniciar un tema tú mismo, selecciona **Nuevo tema**.
- Los temas con actividad aparecen como chips arriba de General. Primero va **Te necesita** y luego aquellos en los que está trabajando el bot.
- **Todos los temas** los muestra todos. Los temas inactivos durante una semana pasan a **Anteriores**.
- Dentro de un tema, el chip **General** te lleva de vuelta.

Los temas nuevos reciben un título a partir de sus primeros mensajes. Para renombrar o fijar un tema, abre **Temas** desde el menú **Más** (**…**) del chat y usa el menú de su fila: **Renombrar**, **Fijar** o **Desfijar**. Los temas fijados se quedan cerca de arriba, después de General y de lo que te necesite, y nunca pasan a **Anteriores**. General no se puede renombrar ni fijar.

Los chats largos siguen siendo rápidos y baratos: cuando el historial de un chat pasa de unos 16,000 tokens, el bot conserva la parte más reciente palabra por palabra y un resumen del resto.

Un chat abierto se mantiene en vivo en todos los dispositivos. Un mensaje que envías desde tu teléfono aparece, con la respuesta del bot llegando en tiempo real, en tu laptop con el mismo chat abierto, y lo mismo pasa con un colega en un chat compartido o con una rutina que publica en él. La lista de bots también se actualiza en vivo, así que un bot creado en un dispositivo aparece en los demás.

En el escritorio y la web, **Enter** envía y **Shift+Enter** inicia una nueva línea. En los teléfonos, usa el botón de enviar. Un mensaje que todavía no enviaste se guarda como borrador, también en la web, hasta que lo envíes o cierres sesión.

## Mientras el bot trabaja

Un bot primero dice en una línea breve lo que va a hacer y luego trabaja en silencio mientras cada herramienta que usa (un comando, un archivo, el navegador, una búsqueda web) aparece como un paso en el chat. Las líneas breves de progreso después de la primera se retienen salvo que haya pasado un minuto en silencio (o que la nota sea larga), así el chat se mantiene limpio mientras la lista de pasos muestra el progreso. En las ejecuciones más largas, los pasos anteriores se contraen detrás de **Mostrar … pasos anteriores**.

- **Detener** termina la ejecución actual. Aparece en lugar de **Enviar** mientras el campo de mensaje está vacío. Una solicitud detenida se queda detenida: el bot no la retoma con tu siguiente mensaje salvo que vuelvas a pedirlo.
- **Actividad** (abre el menú **Más** y luego **Perfil del bot** → **Avanzado** → **Actividad**) muestra todas las ejecuciones del bot. Cada ejecución abre un **Historial de ejecuciones** con cada evento, su costo y sus tokens.
- Si una ejecución falla, el chat dice por qué con palabras sencillas, con **Detalles** y **Abrir historial de ejecuciones**.
- Si una ejecución usa todos sus pasos o su tiempo, el bot igual responde con lo que logró hacer, lo que lo bloqueó y lo que sugiere, y aparece **Continuar** debajo de la respuesta para que retomes desde donde se detuvo con un toque.
- Pregúntale a un bot qué está haciendo desde otro chat y sabrá de su trabajo en otros lugares.

### Envía más mientras trabaja

No tienes que esperar. En un chat con un bot, empieza a escribir mientras trabaja y **Detener** se convierte en **Enviar**. Tu mensaje se suma a la ejecución en curso: antes de su siguiente paso, el bot lo lee, marcado como enviado mientras trabajaba, y decide si incorporarlo, cambiar a él o terminar primero. Si la ejecución termina antes de que vea tu mensaje, el mensaje tiene su propia ejecución de seguimiento.

Los chats grupales funcionan distinto: cada mensaje ahí inicia nuevas ejecuciones para los bots que despierta. Consulta [Chats grupales](/guide/group-chats).

## Adjuntar archivos

1. Selecciona **Adjuntar** y luego **Archivos**, **Fototeca** o **Tomar foto**. En el escritorio y la web también puedes soltar archivos en el chat, o pegar una imagen con **Cmd+V** (macOS) o **Ctrl+V**. En Android, puedes compartir una imagen, un video o un archivo con Casama desde otra app.
2. Los archivos se suben de inmediato a `~/workspace/uploads` en la computadora del bot. Enviar espera hasta que terminen.
3. Escribe tu mensaje y envía.

| Regla | Límite |
| --- | --- |
| Archivos por mensaje | 10 |
| Tamaño de un archivo | 25 MB |
| Imágenes que también se muestran a los modelos con visión | Las primeras 4, de hasta 5 MB cada una |

Todos los modelos ven la lista de archivos adjuntos (ruta, nombre, tipo y tamaño) y pueden abrirlos en su computadora. **Fototeca** está disponible en móviles y macOS, y **Tomar foto** en móviles. Un bot sin computadora no puede recibir adjuntos. Los archivos van a la computadora predeterminada del bot, o si no a su propia computadora, o si no a la computadora del equipo; nunca a otra computadora del espacio de trabajo.

## Archivos que comparte el bot

Cuando un bot crea un archivo, lo enlaza por su ruta en la computadora del bot, como `[report.md](workspace/report.md)`. Esos archivos aparecen debajo de la respuesta: las imágenes (PNG, JPEG, GIF, WebP) como miniaturas, y los documentos, datos, código, archivos comprimidos, audio y video como tarjetas de archivo, hasta 8 por respuesta.

Las imágenes y los videos que genera un bot aparecen solos debajo de su respuesta, incluso cuando el bot no tiene computadora. Los videos en la computadora de un bot muestran un primer fotograma y su duración cuando la computadora está activa; mirarlos nunca despierta una computadora dormida.

Casama revisa por su cuenta cada solicitud de imagen y video antes de crearla, sin importar qué clave o modelo use el bot: no crea contenido sexual que involucre a menores, imágenes sexuales o de desnudos de personas reales (tampoco a partir de una foto que envíes), ni violencia gráfica o sangrienta, y el bot te dice por qué.

Toca un archivo para abrir la vista previa y luego elige **Abrir**, **Guardar** o **Compartir**. Los archivos sin vista previa igual se pueden abrir o guardar. Todo lo que un bot crea en su computadora también se queda en sus **Archivos**; consulta [Computadoras](/guide/computers). Los archivos a los que enlaza una respuesta también se guardan en la [Biblioteca](/guide/library). Si la respuesta de un bot enlaza a un archivo que no existe, Casama hace que el bot corrija la respuesta antes de que la veas.

## Editar imágenes y documentos sin computadora

Un bot puede trabajar en una imagen o un documento desde el chat incluso cuando no tiene computadora, o cuando usa tu propia computadora y no compartiste ninguna carpeta. La nueva copia aparece debajo de su respuesta, y el original queda como estaba.

- **Imágenes:** recortar a un recuadro o una forma (cuadrado, 16:9, 4:5, etc.), cambiar el tamaño, rotar, voltear, convertir entre PNG, JPEG y WebP, o hacer un archivo más pequeño. Los datos de ubicación y de la cámara se quitan de la copia.
- **Documentos:** leer el texto de un PDF, un archivo de Word (.docx), CSV, Markdown, HTML o de texto. Los PDF escaneados no tienen texto que leer.
- **PDF:** combinar PDF y fotos en un solo PDF (recibos, escaneos), conservar, reordenar o quitar páginas, rotar páginas o dividir un PDF en partes.
- **Nuevos archivos PDF y de Word:** pide algo “como PDF” o “como documento de Word” y el bot lo escribe: títulos, listas, tablas, citas, código e imágenes del chat, con números de página. El chino, el japonés y el coreano también funcionan.
- **Códigos QR:** crear uno para un enlace, un texto o una red Wi-Fi, o leer el de una foto.

Cada archivo puede pesar hasta 50 MB, y las imágenes hasta unos 50 megapíxeles. Las fotos HEIC del iPhone necesitan la computadora del bot. Los cambios en videos también necesitan su computadora.

Un bot también puede crear audio hablado, como una locución, que se reproduce debajo de su respuesta. Consulta [Voz y llamadas](/guide/voice#bots-that-make-spoken-audio).

## Tarjetas interactivas

Para elecciones y formularios cortos, un bot puede mostrar una tarjeta interactiva en el chat en lugar de pedirte que escribas: botones, chips de opciones, algunos campos. La entrevista de configuración y el chat de bienvenida las usan.

- Toca un botón o completa los campos y envía. Tu respuesta se envía como un mensaje normal que resume lo que elegiste.
- Una lista de respuestas lleva letras (A, B, C…). Una tarjeta con dos o más preguntas las hace de una en una: responde y toca **Siguiente**, u **Omitir**; el último paso tiene el botón propio de la tarjeta.
- Una tarjeta respondida se queda en el hilo, atenuada y marcada como **Enviado**.
- Un bot muestra una tarjeta a la vez y espera tu respuesta antes de seguir.
- El botón de enviar de un formulario puede quedar desactivado hasta que los campos que necesita estén bien completados, como un nombre o un correo válido. Pasa el cursor por encima o mantenlo presionado para ver qué falta.
- Una tarjeta puede mostrar un mapa o reproducir un video o un clip de audio con un botón de reproducir.
- Los bots no piden contraseñas ni claves en una tarjeta, porque lo que envías se queda en el chat. En su lugar, las piden con una tarjeta protegida que guarda el valor en tus secretos.
- Los enlaces de una tarjeta se abren en tu navegador, y solo si son direcciones web.
- Si una tarjeta no se puede dibujar, verás “No se pudo mostrar esta parte de la respuesta.”

Las tarjetas usan el protocolo abierto A2UI y la app las dibuja de forma nativa, con su propio tema. Mostrar una tarjeta nunca necesita tu aprobación.

## Usar una habilidad con /

Para asegurarte de que un bot siga una habilidad en particular, adjúntala a tu mensaje.

1. Escribe `/` en un campo de mensaje vacío. Las habilidades activadas del bot aparecen en **Adjuntar una habilidad**.
2. Sigue escribiendo para filtrar y luego elige una habilidad. Aparece como un chip encima del campo.
3. Escribe tu mensaje y envía.

El bot carga las instrucciones de la habilidad antes de empezar. Puedes adjuntar hasta cinco habilidades a un mensaje. Consulta [Habilidades](/guide/skills).

## Editar y reenviar

Puedes cambiar un mensaje que enviaste y volver a ejecutar la conversación desde ese punto.

1. Mantén presionado tu mensaje (o haz clic derecho con un mouse) y elige **Editar**.
2. Cambia el texto y envía. El bot responde a la nueva versión.

La versión original y sus respuestas se conservan. Los mensajes con más de una versión muestran flechas (**Versión anterior**, **Versión siguiente**) para cambiar entre ellas. Los adjuntos y las habilidades del original se mantienen. Solo la versión que se muestra le llega al modelo.

Editar funciona con tus propios mensajes en chats con un bot, y no mientras hay una ejecución en curso.

## Acciones de mensaje

Con un mouse, pasa el cursor sobre un mensaje para ver sus acciones en una pequeña barra debajo. El clic derecho las agrega al menú de texto. En una pantalla táctil, mantén presionado un mensaje: la burbuja se encoge un poco mientras lo mantienes y luego se abre el menú.

| Acción | Qué hace |
| --- | --- |
| **Copiar** | Copia el texto. |
| **Editar** | Solo tus propios mensajes; consulta arriba. |
| **Leer en voz alta** | Lee una respuesta con la voz del bot. Consulta [Voz y llamadas](/guide/voice). |
| **Seleccionar texto** | Abre el texto para que selecciones una parte (solo en el menú). |
| **Compartir** | Abre la hoja de compartir de tu sistema. |
| **Regenerar** | En la respuesta de un bot: vuelve a hacer la misma pregunta. La respuesta anterior queda a una flecha de distancia, como en una edición. Solo en chats con un bot. |
| **Eliminar mensaje** | Quita un mensaje para todos en el chat. Los mensajes de alrededor se quedan. |

Regenerar y Eliminar mensaje se ocultan mientras el bot está trabajando. Puedes eliminar tus propios mensajes; la persona que inició el chat y quienes administran el bot pueden eliminar cualquier mensaje en él.

## Cuándo se enviaron los mensajes

El chat pone una pequeña etiqueta donde cambia el día (“Hoy · 15:42”, “Ayer · 9:05”, “lun, 16 nov · 8:15”) y, dentro de un mismo día, la hora después de una pausa de una hora o más. La hora de cada mensaje está en su menú: arriba cuando lo mantienes presionado, o al final de la barra que aparece al pasar el cursor con un mouse (pasa el cursor sobre la hora para ver la fecha completa). Los lectores de pantalla leen la hora después de cada mensaje.

## Reacciones

Reacciona a cualquier mensaje, tuyo o del bot, con un emoji:

- **Táctil:** mantén presionado un mensaje y toca uno de 👍 ❤️ 😂 😮 😢 👎 en la parte de arriba del menú, o **+** para cualquier emoji. Toca dos veces un mensaje para enviar ❤️.
- **Mouse:** pasa el cursor sobre un mensaje y haz clic en la carita de su barra, o haz clic derecho y elige **Reaccionar**.

Cada emoji aparece como un chip debajo del mensaje con cuántas personas reaccionaron; el tuyo tiene contorno. Toca un chip para agregar esa reacción, o toca el tuyo para quitarla. Mantén presionado un chip (clic derecho con un mouse) para ver quién reaccionó, con una pestaña por emoji; toca tu propia fila ahí para quitar la tuya.

Tienes una reacción por mensaje: si eliges otro emoji, la reemplaza. Todos en el chat ven las reacciones en el momento, en todos los dispositivos. Las reacciones no envían notificaciones.

**El bot las ve.** Una reacción nunca inicia una ejecución; la próxima vez que el bot trabaja en ese chat, su historial anota las reacciones en los mensajes anteriores. Un 👍 o un ❤️ le dice que una respuesta funcionó; un 👎 o un 😢 cuenta como una corrección, y en una respuesta que usó una habilidad puede llevar al bot a proponer una versión mejor de la habilidad (consulta [Habilidades](/guide/skills)).

**El bot también reacciona de vez en cuando.** Cuando tu mensaje lleva un sentimiento (una buena noticia, un chiste, algo amable, algo difícil), el bot puede ponerle un emoji y aun así escribir su respuesta. Elige el emoji que encaje, no solo los seis rápidos. Un mensaje que no necesita respuesta, como “gracias”, puede recibir solo un 👍. La mayoría de los mensajes no reciben reacción: después de reaccionar a uno de tus mensajes, el bot deja en paz los tres siguientes. Dile al bot que deje de reaccionar y lo hará, y lo recordará en chats futuros. En los chats que vienen de una app de chat, la reacción del bot también aparece ahí (consulta [Apps de chat](/guide/chat-apps#reactions)).

## Buscar en un chat

Abre el menú **Más** (**…**) y elige **Buscar en el chat**, o presiona **Cmd+F** (macOS) o **Ctrl+F**. Escribe para ver las coincidencias y recorrerlas. La búsqueda revisa los mensajes cargados hasta el momento; desplázate hacia arriba para cargar los más antiguos.

## Eliminar un chat

1. En el chat, abre el menú **Más** (**…**) y elige **Eliminar chat**. También puedes eliminar un chat desde **Temas**: usa el menú de su fila. Si eliminas General, tu tema más reciente pasa a ser General.
2. Si el bot creó cosas en este chat, la confirmación las cuenta y ofrece **Eliminar también las N cosas creadas aquí**. Está desactivado salvo que lo marques.
3. Confirma.

Los mensajes, fotos y archivos del chat se eliminan para todos los que pueden verlo. Los registros de uso se quedan, y lo que el bot recordó del chat se queda en su memoria. Un chat eliminado con un bot empieza de cero; un chat grupal eliminado te lleva de vuelta a tus chats. No puedes eliminar un chat mientras el bot está trabajando en él.

Puedes eliminar los chats que iniciaste. Quienes administran un bot pueden eliminar cualquier chat con él. Para borrar todo de una vez, abre el perfil del bot y elige **Eliminar todos los chats**; los chats grupales y los chats en los que el bot está ocupado se dejan en paz. Para quitar un solo mensaje, usa **Eliminar mensaje** (consulta [Acciones de mensaje](#message-actions)).

## Exportar o compartir un chat

Por ahora esto funciona a través de la [API](/develop/api); la app todavía no tiene un botón para hacerlo.

- **Exportar:** `GET /v1/conversations/{id}/export` descarga el chat como Markdown, o como JSON con `?format=json`. Cada mensaje tiene su autor, hora, texto y los nombres de los archivos adjuntos. Contiene solo la versión del chat que se muestra, y solo lo que tú puedes ver.
- **Enlace de solo lectura:** `POST /v1/conversations/{id}/share` con `{"public": true}` devuelve un enlace que muestra el chat en modo de solo lectura a cualquiera que lo tenga. Los adjuntos aparecen por su nombre, no se comparten. Compartir de nuevo genera un enlace nuevo y desactiva el anterior; `{"public": false}` deja de compartir.

Solo la persona que inició el chat y quienes administran el bot pueden compartirlo. Un chat privado que contiene datos personales de tus dispositivos no se puede compartir.

## Rutinas en tu chat

Cuando le pides a un bot en el chat que haga algo más tarde (“recuérdamelo en una hora”, “cada día entre semana a las 9”), crea una rutina sin preguntarte primero. Los resultados de la rutina vuelven a ese mismo chat, con una notificación. En el hilo, una ejecución iniciada por una rutina aparece como **Se ejecutó la rutina “…”** en lugar de como un mensaje tuyo.

Las rutinas creadas en Ajustes y los resúmenes de la mañana se publican en tu chat **General** con ese bot. Consulta [Rutinas](/guide/routines).

## Búsqueda

La búsqueda encuentra mensajes, chats, recuerdos, habilidades, rutinas, tickets y archivos en todo el espacio de trabajo.

- **Escritorio y web:** presiona **Cmd+K** (macOS) o **Ctrl+K**, o usa el botón de búsqueda de la barra lateral.
- **Teléfonos:** el botón de búsqueda en el encabezado de **Chats**, junto a **+**.

Antes de que escribas, la búsqueda sugiere a dónde ir: búsquedas **Recientes** (guardadas en este dispositivo), **Retomar** con los últimos bots con los que hablaste, **Te necesita** cuando algo te está esperando, e **Ir a** para Pregunta rápida, Tareas, Habilidades y Ajustes.

Desde la primera letra, los bots y lugares que coinciden aparecen en **Principales resultados**. Desde dos letras, se suman los resultados del servidor, agrupados por tipo. Toca un chip debajo del campo (**Todo**, **Chats**, **Recuerdos**, **Habilidades**, **Rutinas**, **Tickets** o **Archivos**) para buscar solo ese tipo; cada chip muestra cuántos encontró. Si nada coincide, **Preguntar a … sobre “…”** inicia una Pregunta rápida con el último bot con el que hablaste.

Los resultados abren el elemento en sí: un mensaje abre su chat desplazado hasta él, un recuerdo abre su editor, una rutina se resalta en su lista, un ticket abre su hoja y los archivos se abren en la vista previa. En una tablet o computadora, usa las flechas y **Enter** para abrir un resultado, y **Esc** para borrar o cerrar. La búsqueda solo cubre los bots y chats que puedes ver.

La búsqueda de archivos revisa los nombres y el contenido dentro de `~/workspace` en hasta tres computadoras que estén activas. Las computadoras dormidas no se despiertan para una búsqueda; inicia una para incluir sus archivos. Con el cifrado en reposo activado, la búsqueda coincide con títulos y significado, no con palabras exactas en el texto cifrado. Consulta [Privacidad y seguridad](/guide/privacy).

## Atajos

| Atajo | Dónde | Qué hace |
| --- | --- | --- |
| **Cmd+K** / **Ctrl+K** | App de escritorio y web | Abre la búsqueda. |
| **Cmd+F** / **Ctrl+F** | En un chat, app de escritorio y web | Buscar en el chat. |
| **Cmd+V** / **Ctrl+V** | En un chat, app de escritorio y web | Adjunta una imagen del portapapeles. |
| **Cmd+Shift+K** o **Ctrl+Shift+K** | App de escritorio, en cualquier parte de la computadora | Abre **Pregunta rápida**: una solicitud rápida que inicia un chat nuevo con el bot que elijas. |
| **Preguntar a un bot**, **Ejecutar una rutina**, **Qué me necesita** | Siri, Spotlight y Atajos en iOS 16 y macOS 13 o posterior. Enviar, Borrador, Buscar y Abrir un chat necesitan iOS 27 o macOS 27. | Consulta [Siri](#siri). |
| **Pregunta rápida**, **Preguntar a …**, **Ejecutar …** | Mantén presionado el ícono de la app en Android | Pregunta rápida, preguntar a uno de tus dos primeros bots o ejecutar tu primera rutina. |

## Siri

**Llega en la próxima actualización de la app.** Las apps de las tiendas todavía no tienen estas acciones de Siri.

En un iPhone o una Mac, di “Pregunta a Casama”, “Ejecuta una rutina en Casama” o “Qué necesita mi atención en Casama”, o usa las mismas acciones en Atajos y Spotlight. Siri te pide que desbloquees primero.

En un iPhone, Siri necesita que esté instalada la app **Atajos** de Apple. Si la eliminaste, Siri no conoce las acciones de Casama: vuelve a instalarla desde la App Store. La primera vez, iOS pregunta “¿Activar los atajos de Casama con Siri?”: toca **Activar**.

- **Preguntar a un bot** inicia un chat nuevo con el bot que nombres, o con el último con el que hablaste (Siri dice cuál respondió), y lee la respuesta sin abrir la app. Una respuesta que tarda más sigue en curso: Siri dice que el bot todavía está trabajando y recibes una notificación cuando termina.
- Preguntar lleva dos pasos en el nuevo Siri: di “Ask Casama”, espera a que Siri te pregunte qué quieres preguntar y luego di tu pregunta. Si lo dices todo de corrido, Siri a menudo responde por su cuenta o usa otra app (para “envíame por correo …”, Mail).
- **Ejecutar una rutina** la inicia al instante; el resultado llega igual que cuando se ejecuta por su cuenta.
- **Qué me necesita** dice cuántas solicitudes, tomas de control y sugerencias te esperan.
- Si el bot necesita tu OK primero, Siri te lo dice: respóndelo en la app.
- Con el bloqueo de la app u **Ocultar texto de la respuesta** activado, Siri no lee las respuestas en voz alta. Consulta [Privacidad](/guide/privacy#siri-and-spotlight).

En iOS 27 y macOS 27, Siri también usa las acciones de mensajes y búsqueda de Apple con Casama:

- **Enviar un mensaje**: di “Tell Milo in Casama to check the weather” (usa el nombre de cualquier bot). Siri muestra una vista previa con tus palabras, **Cancelar** y **Enviar**. Después de **Enviar**, Siri dice que se envió. Inicia un chat nuevo con ese bot. La respuesta llega a la app y como notificación; Siri no la espera. Por voz solo se envía texto: agrega fotos, archivos, lugares y envíos programados en la app.
- **Redactar un mensaje**: di “Draft a message to Milo in Casama saying …”. Siri muestra la misma vista previa. En iOS 27, Siri lo envía cuando tocas **Enviar**.
- **Buscar**: di “Search Casama for invoices” para abrir la búsqueda de Casama con esas palabras.
- **Abrir un chat**: Siri puede abrir uno de tus chats por su título.
- Para encontrar un bot por su nombre, Siri usa los nombres que Casama pone en Spotlight. Por eso, enviar por voz necesita **Mostrar en Spotlight y Siri** activado y el bloqueo de la app desactivado. Con el bloqueo de la app activado, no se comparte nada con Spotlight ni con Siri, y Siri no puede encontrar tus bots por su nombre: puede elegir un contacto con un nombre parecido y decir que algo salió mal.

En iOS 18 y macOS 15 o posterior, tus bots, rutinas y títulos de chats aparecen en Spotlight. En iOS 27 y macOS 27, cada bot y cada chat aparece una sola vez. Tocar un bot abre su chat, tocar una rutina abre la pantalla **Rutinas** de su bot y tocar el título de un chat abre ese chat. **Ajustes → Privacidad → Mostrar en Spotlight y Siri** lo desactiva.

## Sin conexión

Las apps móviles y de escritorio guardan una copia de lo que te han mostrado: tus espacios de trabajo, tus bots y los últimos 100 mensajes de cada chat que abriste. Los chats se abren al instante desde esta copia y se actualizan desde el servidor.

Cuando no tienes conexión, la app igual se abre y mantiene la sesión iniciada. Los bots y mensajes guardados siguen visibles, y el chat muestra **Sin conexión. Mostrando mensajes guardados.** con **Reintentar**. Las tarjetas interactivas no se guardan. La copia se elimina cuando cierras sesión.

## Límites

- La app web no guarda una copia sin conexión, solo tus borradores sin enviar.
- Editar y reenviar, y Regenerar, solo funcionan en chats con un bot. En los chats grupales, los mensajes se mantienen en una sola línea.
- Compartir archivos con Casama desde otra app pasa archivos en Android. En iOS solo pasa texto.
- La exportación y los enlaces de solo lectura todavía no están en la app; usa la API.
- Las habilidades que eliges con `/` no se incluyen en un mensaje que envías mientras el bot está trabajando.
- Las reacciones no aparecen en la búsqueda, las exportaciones ni los enlaces de solo lectura.
- Un resumen de conversación hecho antes de una edición (los chats largos se resumen a medida que crecen) puede seguir mencionando la otra versión.
- Las frases de Siri necesitan iOS 16 o macOS 13; los sistemas más antiguos no las ofrecen. Spotlight necesita iOS 18 o macOS 15.
- **Preguntar a un bot** y **Enviar un mensaje** de Siri inician un chat nuevo cada vez; todavía no pueden continuar un chat existente.
- Siri espera unos 20 segundos una respuesta a **Preguntar a un bot**; las más largas llegan como notificación.

## Relacionado

- [Bots y modelos](/guide/bots)
- [Chats grupales](/guide/group-chats)
- [Habilidades](/guide/skills)
- [Rutinas](/guide/routines)
- [Autonomía y aprobaciones](/guide/autonomy)
