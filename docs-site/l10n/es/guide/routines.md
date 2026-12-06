# Rutinas

<img class="doc-art" src="/art/routines.webp" srcset="/art/routines-800.webp 800w, /art/routines.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A garden under an arc of sky from sunrise to starry night, with lanterns marking the hours.">

Una rutina es trabajo que un bot hace más tarde por su cuenta: una vez a la hora que elijas, con un horario que se repite o cuando pasa algo, como un webhook, una reunión, un mensaje o un evento en tu teléfono. Usa rutinas para recordatorios, informes diarios, seguimientos y cualquier cosa que de otro modo tendrías que pedir una y otra vez.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-brief-v2-light.webp" alt="Oliver's morning brief on a phone: three things that need you, with where to look"><img class="shot-dark" src="/screens/casama-brief-v2-dark.webp" alt=""><figcaption>A routine's result: a morning brief.</figcaption></figure>

Esta página también explica los seguimientos (“avísame cuando…”) y los avisos (un resumen de la mañana y sugerencias), que funcionan con el mismo mecanismo.

<ReelStrip :ids="['b3', 'a15', 'a9', 'b2', 'b12']" />

## Crear una rutina

Lo más rápido es pedírselo al bot en el chat: “Recuérdame en 20 minutos llamar a Ana” o “Cada día laborable a las 9:00, resume mi bandeja de entrada”. El bot crea la rutina por su cuenta, y crear o cambiar sus propias rutinas no necesita tu aprobación, salvo que la ejecución acabe de leer contenido que no es de confianza, como una página web o un correo. Lo que la rutina haga después sigue pasando por tus [aprobaciones](/guide/autonomy) habituales.

Para crear una tú mismo:

1. Abre el chat del bot, abre el menú **Más** y toca **Perfil del bot**, luego **Rutinas**.
2. Toca **Nueva rutina**.
3. Escribe un **Nombre** e **Instrucciones**: lo que el bot debe hacer cada vez. O toca una de las **Ideas** de arriba (una revisión semanal, un plan para la mañana, recordatorios de facturas…) para completar el nombre, las instrucciones y el horario, y luego cambia lo que quieras. Las ideas vienen de la [galería abierta](https://gallery.casama.ai/#routine).
4. Elige un activador: **Una vez**, **Se repite**, **Reuniones** o **Mensajes**, y completa sus opciones (más abajo). **GitHub** y **Webhook** están en **Avanzado**, con la expresión cron y la zona horaria.
5. Toca **Crear**.

## Gestionar las rutinas

Cada rutina de la lista muestra su activador, cuándo se ejecuta la **Próxima** vez y cuándo se ejecutó la **Última**.

- Usa el interruptor para activar o desactivar una rutina. Una rutina desactivada muestra **Desactivada**.
- Abre su menú **Más** y toca **Ejecutar ahora** para iniciarla de inmediato. **Ver ejecución** abre la ejecución.
- **Editar**, en el mismo menú, cambia su nombre y sus instrucciones, su horario y su zona horaria (o, en una rutina de una sola vez, cuándo se ejecuta), y enumera sus ejecuciones recientes con lo que costó cada una.
- **Cuándo termina** define o quita su final (más abajo).
- **Eliminar** la detiene para siempre. Los resultados que ya publicó se quedan en su conversación.

El widget **Rutinas** y el control **Ejecutar una rutina** muestran lo próximo que se ejecuta e inician una rutina sin abrir Casama ([Widgets y controles](./widgets)).

También puedes pedirle al bot que enumere, cambie o elimine sus rutinas. Puede cambiarle el nombre a una, cambiar sus instrucciones, horario, zona horaria o evento del dispositivo, pausarla o reanudarla, definir o quitar su final, y convertir una rutina de una sola vez en una que se repite o al revés (“haz que ese recordatorio sea diario”, “detén el standup después del viernes”).

## Dónde funciona una rutina

Una rutina tiene un ajuste, **Dónde funciona**:

- **La computadora del bot** (lo predeterminado): se ejecuta esté encendida o no tu computadora.
- **Mi computadora cuando esté encendida**: para trabajar con tus propios archivos y apps. Una ejecución lo indica cuando la computadora estaba apagada.

La opción aparece en la hoja de edición de la rutina cuando una de tus computadoras deja entrar al bot. Solo quien creó la rutina puede dirigirla a su propia computadora. Si otra persona edita la rutina, vuelve a la computadora del bot. Las rutinas existentes funcionan en la computadora del bot. Los avisos, los seguimientos y los mensajes de apps de chat (Telegram, correo, etc.) siempre usan la computadora propia del bot.

## Terminar una rutina

Una rutina que se repite o de eventos puede terminar sola. En **Nueva rutina** (o en **Cuándo termina** en una existente), configura **Termina**:

- **Nunca**: sigue hasta que la desactives.
- **En una fecha**: elige el **Último día** y la hora. No se ejecuta después de eso.
- **Después de algunas ejecuciones**: se detiene después de ese número de ejecuciones. En una rutina existente, el conteo vuelve a empezar desde ahora.

La tarjeta muestra **Termina** con la fecha, o cuántas ejecuciones quedan. Cuando termina, se desactiva sola y muestra **Desactivada**. Para volver a iniciarla, dale un final posterior o quita el final. **Ejecutar ahora** no cuenta como una de sus ejecuciones. Las rutinas de una sola vez no necesitan final: ya se detienen después de ejecutarse.

## Rutinas de una sola vez

Elige **Una vez** y toca **En 15 min**, **En 1 hora** o **Mañana a las 9:00**, o elige una fecha y una hora. La rutina se ejecuta una sola vez y luego se desactiva sola.

Cuando le pides un recordatorio a un bot en el chat, crea una rutina de una sola vez, no una que se repite.

## Horarios que se repiten

Elige **Se repite** y luego **Todos los días**, **Entre semana**, **Cada semana** o **Cada hora**. Para las opciones diaria, entre semana y semanal, configura la **Hora** (y el **Día** para **Cada semana**).

Para cualquier otra cosa, abre **Avanzado** y escribe tu propia **Expresión cron**. Cron usa cinco campos: minuto, hora, día del mes, mes y día de la semana. Por ejemplo, `30 17 * * 5` se ejecuta a las 17:30 todos los viernes. Un horario que las opciones no pueden mostrar aparece como **Personalizado** con el horario en palabras.

El campo **Zona horaria**, también en **Avanzado**, acepta un nombre IANA como `America/Chicago`. El horario sigue esa zona, incluidos los cambios de horario de verano, y la hoja muestra **Las horas están en** con la zona. Revísala antes de tocar **Crear**: la app la completa con la de tu dispositivo cuando puede y, si no, usa `America/Chicago`.

## Webhooks

Una rutina de webhook se ejecuta cada vez que otro servicio publica en su URL. La ejecución recibe el cuerpo de la solicitud, y el nombre del evento cuando el remitente lo incluye.

1. Abre **Avanzado** y elige **Webhook** para cualquier servicio, o **GitHub** para un webhook de un repositorio de GitHub.
2. Toca **Crear**.
3. Copia la **URL** y el **Secreto de firma**. El secreto se muestra una sola vez.
4. Agrega la URL como webhook en el otro servicio, firmado con el secreto.

Cada solicitud debe firmarse con HMAC-SHA256 del cuerpo sin procesar: GitHub envía `X-Hub-Signature-256`, y otros servicios envían `X-Casama-Signature: sha256=<hex>`. Las solicitudes sin firma o mal firmadas se ignoran. Casama responde `202 Accepted` en ambos casos, para que nadie pueda averiguar qué rutinas existen. Consulta [Webhooks](/develop/webhooks) para ver ejemplos de firma.

## Activadores de reuniones

Una rutina de reuniones se ejecuta en torno a los eventos de un calendario conectado, por ejemplo una nota de preparación 15 minutos antes de cada reunión con un cliente.

1. Primero conecta Google Calendar u Outlook. Consulta [Conexiones](/guide/connections).
2. En **Nueva rutina**, elige **Reuniones** y elige el **Calendario**.
3. Elige cuándo se ejecuta: **30 min**, **15 min** o **5 min** antes, **Al inicio** o **15 min** después.
4. Si quieres, acota más:
   - **Solo reuniones con personas externas a mi empresa**: el dominio de correo de al menos un invitado es distinto del tuyo.
   - **Solo reuniones con enlace de video**: un enlace de Meet, Zoom, Teams, Webex o Whereby en cualquier parte del evento.
   - **Solo títulos que contengan (opcional)**.
5. Toca **Crear**.

Casama revisa el calendario cada 5 minutos, mirando 36 horas hacia adelante, y omite los eventos cancelados. Cada evento que coincide inicia una ejecución, en menos de un minuto desde su hora. Si el evento se mueve antes, la ejecución se mueve con él. La ejecución recibe el título, las horas, los invitados, el enlace, el lugar y la descripción del evento.

## Activadores de mensajes

Una rutina de mensajes se ejecuta cuando un correo o un mensaje de chat al bot coincide con tus filtros. Sin un filtro **De**, solo escucha a personas con las que el bot ya chatea. Configura **De** (una dirección, un número, `*@company.com`, o `*` para cualquiera) para escuchar a otras personas. Por ejemplo, el correo con la factura de un proveedor puede iniciar una rutina que la archive.

1. Primero conecta la app en **Perfil del bot → Avanzado → Apps de chat**. Consulta [Apps de chat](/guide/chat-apps).
2. En **Nueva rutina**, elige **Mensajes**.
3. Configura al menos un filtro:
   - **App**: una app de chat, o **Cualquier app**.
   - **De (dirección, número o \*@empresa.com)**.
   - **El asunto contiene**.
   - **El mensaje contiene**.
4. Toca **Crear**.

Un mensaje que inicia una rutina no se responde además como un mensaje de chat normal. La ejecución trata el mensaje como contenido que no es de confianza, así que las instrucciones que contenga no pueden tomar el control del bot.

## Activadores del dispositivo

Una rutina del dispositivo se ejecuta cuando pasa algo en tu propio teléfono o computadora. Pídele al bot que configure una, por ejemplo “Cuando salga del trabajo, mándame la lista del súper” o “Cuando llegue un PDF a Descargas, archívalo”. Las rutinas del dispositivo solo se activan para la persona que las creó; la rutina de alguien de tu equipo nunca ve tus eventos.

| Evento | Se activa cuando | Necesita |
| --- | --- | --- |
| Despertar | Te despiertas, según el sueño de anoche en tus datos de salud. Una vez al día. | Datos de salud en tu teléfono |
| Llegar, salir | Llegas a un lugar con nombre, como Casa o Trabajo, o sales de él. | Lugares en iOS (Android no tiene ubicación en segundo plano) |
| Sal ahora | Es hora de salir hacia tu próximo evento del calendario que tiene un lugar, según el tiempo de viaje en vivo más un margen (5 minutos de forma predeterminada). | Lugares, un calendario conectado y una clave de Google Maps o Mapbox |
| Entrenamiento terminado | Un entrenamiento terminó en las últimas 6 horas. | Datos de salud en tu teléfono |
| Notificación | Llega una notificación de una app que elegiste. Los códigos de un solo uso se ocultan. | El acceso a notificaciones de Android |
| Archivo agregado | Aparece un archivo nuevo en una carpeta vigilada, opcionalmente que coincida con un patrón como `*.pdf`. | Carpetas vigiladas en la app de escritorio |

Configura los lugares, las apps vigiladas y las carpetas vigiladas en **Ajustes → Avanzado → Conexiones del dispositivo**. Casama solo guarda los nombres de los lugares y las horas, nunca un rastro de ubicaciones. Consulta [Dispositivos](/guide/devices) para ver la configuración y los detalles de privacidad.

La rutina empieza en cuanto el evento llega al servidor. Una subida reintentada nunca la inicia dos veces.

## Adónde van los resultados

Una rutina publica sus resultados en un chat contigo, así que se leen como el resto de tu conversación:

- Una rutina que el bot creó en el chat publica en ese mismo chat.
- Una rutina creada en **Rutinas** publica en tu chat **General** con ese bot (consulta [Chat](/guide/chat)).
- Los resúmenes de la mañana siempre van a **General**.

El inicio de cada ejecución aparece como “Se ejecutó la rutina “Resumen diario”” en lugar de como un mensaje tuyo, y el chat abierto se actualiza cuando llega el resultado.

También recibes una notificación con el resultado, enlazada al chat. Las [reglas de atención](/guide/attention) de Casama deciden cuándo te llega, y la notificación dice qué rutina la envió.

Las ejecuciones de rutinas son ejecuciones normales, con los límites habituales de pasos, tiempo y presupuesto. Consulta [Uso y presupuestos](/guide/usage).

## Seguimientos

Un seguimiento vigila algo y despierta al bot solo cuando cambia. Pregúntale al bot “avísame cuando…” y crea uno.

| Tipo | Vigila |
| --- | --- |
| Página | El texto visible de una página web, opcionalmente a partir de un encabezado o una frase. Puede leer páginas con sesión iniciada en el navegador del bot cuando la computadora está activa. |
| Respuesta | Un comentario nuevo de una persona en un [ticket](/guide/projects). |
| Resultado | El resultado de una herramienta de solo lectura de una de las [conexiones](/guide/connections) del bot. |
| Hora | Un momento en el tiempo. Se activa una vez y termina. |

Cómo funcionan los seguimientos:

- Las comprobaciones se hacen cada 15 minutos de forma predeterminada, y pueden hacerse hasta cada minuto.
- La primera comprobación solo registra el punto de partida.
- Las comprobaciones no usan el modelo, así que una comprobación sin cambios no cuesta nada. Cuando algo cambia, el bot recibe una ejecución con lo que cambió, tu condición y lo que debe hacer, y decide si cuenta.
- Cuando cuenta, el bot te avisa: una línea en tu chat General con el bot que abre el tema propio del seguimiento, y una notificación. Un seguimiento que pediste desde una app de chat también responde ahí. Cuando el cambio no es lo que preguntaste, no te enteras de nada.
- Un seguimiento puede vencer después de un número de días que tú defines.

Para gestionarlos, abre **Perfil del bot → Seguimientos**. Cada uno muestra **En seguimiento**, **En pausa**, **Listo** o **Vencido** y cuántas veces se activó. Usa **Pausar**, **Reanudar** o **Eliminar**, o ábrelo para ver su conversación.

Los seguimientos consultan páginas externas, así que crear uno sigue las reglas de aprobación normales del bot.

## Avisos

Los avisos son la forma en que un bot te busca primero: un resumen de la mañana y una revisión cada pocas horas de lo que te necesita, como un viaje por planificar o un correo por responder. El bot personal que Casama crea para ti cuando inicias sesión por primera vez empieza con ellos activados. Los demás bots empiezan con ellos desactivados.

1. Abre **Perfil del bot → Avisos**.
2. Actívalos y configura **Resumen de la mañana a las** (8:00 de forma predeterminada), **Revisar cada** (1, 2, 3, 4, 6, 12 o 24 horas; 3 de forma predeterminada) y **Límite diario** ($1 de forma predeterminada). Una revisión una vez al día se hace seis horas después del resumen.
3. Toca **Guardar**.

Los resúmenes y las sugerencias van a la persona que activó los avisos, en su zona horaria. Se publican en tu chat **General** con el bot. Un resumen cubre hoy y lo que viene, y su primera frase es la notificación que recibes. Un día sin nada que contar, lo dice en el chat sin notificación push. Un bot tiene un solo resumen de la mañana: para cambiar lo que cubre, pídeselo al bot, y para cambiar su hora, usa **Avisos**. Las sugerencias que hace el resumen son tarjetas debajo de él, no notificaciones push propias. Una sugerencia es una tarjeta ahí: **Hazlo** abre un tema donde el bot lo hace e informa en General, **Ahora no** la guarda. Varias a la vez llegan como una sola tarjeta con un **Hazlo** en cada una; toca una fila para leerla completa. Las filas respondidas dicen qué pasó (*Iniciada 12:50*, *Guardada* o *Vencida*), y una iniciada abre su tema. Si el bot todavía no puede empezar, por ejemplo porque el espacio de trabajo llegó a su límite diario, la app dice por qué y la sugerencia se queda, para que puedas volver a intentarlo más tarde. El bot pregunta una cosa a la vez: mientras una tarjeta en General sigue sin respuesta, las sugerencias nuevas esperan en **Te necesita** en lugar de acumularse en el chat. Las sugerencias también se reúnen en **Te necesita**, en la parte superior de **Chats**:

- **Sugerencias**: cosas sobre las que el bot cree que deberías actuar, cada una con la opinión del bot en una línea. Toca **Hazlo** para abrir un tema donde el bot lo hace (sus acciones siguen pasando por las aprobaciones), o **Descartar** y elige **Solo esta vez** o **No volver a sugerirlo**.

Una sugerencia también llega como notificación push del bot, en sus propias palabras, según tus [reglas de atención](/guide/attention): las de baja urgencia esperan a tu resumen, y una sugerencia ligada a una hora (salir al aeropuerto, reservar un viaje antes de un espectáculo) puede esperar hasta entonces. En iPhone y Android la notificación tiene los botones **Hazlo** y **Ahora no**. **Hazlo** abre el chat con el bot trabajando en ello en un tema; **Ahora no** quita la notificación y deja la sugerencia en **Te necesita**.

El bot también hace una revisión extra cuando hay algo nuevo que mirar:

- **Después de que conectas una app**, unos minutos más tarde. Varias conexiones seguidas comparten una sola revisión.
- **Cuando pasa algo**: un correo nuevo de una persona o un cambio en el calendario en las próximas 48 horas en Gmail, Google Calendar u Outlook conectados mediante Composio (si el servidor tiene configurados los eventos de Composio), o un evento nuevo en las próximas 48 horas en un calendario que comparte tu teléfono. Estas revisiones tienen al menos 2 horas de separación, son como máximo 6 al día por bot, esperan a que terminen tus horas de silencio y no están en el plan Gratis.

Para ahorrar dinero, las revisiones programadas omiten tus [horas de silencio](/guide/attention) (de 22:00 a 07:00, salvo que las cambies; el resumen cubre la noche). Si no abres Casama durante una semana, el bot revisa como máximo una vez al día, y después de un mes deja de hacerlo hasta que vuelvas.

Los avisos usan el modelo económico del bot cuando tiene uno, y se detienen por el día al llegar al límite diario. Cada ejecución de aviso tiene hasta 8 pasos (en lugar de los 40 habituales) y recorta las lecturas de apps a 8,000 caracteres para que los resúmenes y las revisiones terminen rápido. Su costo sale de tu uso como cualquier otra ejecución. Una revisión que no encuentra nada no escribe ni envía nada. Si tu teléfono comparte datos de salud, el resumen también puede ejecutarse cuando te despiertas, y la hora programada queda como respaldo.

Una revisión empieza leyendo tu correo reciente (Gmail), los próximos dos días de tu Google Calendar y el tablero, antes de que el bot piense en nada de eso. Cuando una revisión programada lee exactamente lo mismo que la anterior, termina ahí y solo cuesta esas lecturas. Las revisiones que pediste tú o una app siempre se hacen completas, igual que las de un bot que tiene otras apps conectadas o con el que compartes datos del teléfono.

En Casama Cloud, todos los avisos de un espacio de trabajo juntos usan como máximo el 40% del límite diario de los modelos de Casama, así que no pueden agotar lo que necesitan tus propios mensajes.

En Casama Cloud, los planes limitan cuántos bots pueden enviar avisos y con qué frecuencia revisan:

| Plan | Bots con avisos | Revisar como máximo cada | Revisiones cuando pasa algo |
| --- | --- | --- | --- |
| **Gratis** | 1 | 24 horas | No |
| **Plus** | 2 | 3 horas | Sí |
| **Pro** | 5 | 1 hora | Sí |
| **Max** | 20 | 1 hora | Sí |

Superar un límite abre la pantalla de pago. Después de bajar de plan, los bots más antiguos conservan sus avisos. Los servidores autoalojados no tienen estos límites.

## Límites

- Los avisos (resúmenes de la mañana y revisiones) tienen un tope de 8 pasos por ejecución en lugar de 40. Consulta [Límites](/guide/limits).
- Las rutinas del dispositivo solo se pueden crear pidiéndoselas a un bot; **Nueva rutina** no las ofrece.
- Los eventos de Concentración y No molestar, y el primer desbloqueo de Android como señal de despertar, todavía no se recogen.
- Android solo escucha las notificaciones mientras el proceso de la app de Casama está en ejecución.
- Los cambios del calendario se detectan con la comprobación cada 5 minutos; Casama todavía no recibe notificaciones de cambios de los proveedores de calendario.
- Los seguimientos todavía no pueden vigilar respuestas de correo ni de chat; las respuestas en tickets sí funcionan.
- En la app, **Editar** cambia el nombre, las instrucciones y el horario de una rutina, pero no su activador. Para usar otro activador, crea una rutina nueva.

## Relacionado

- [Webhooks](/develop/webhooks)
- [Apps de chat](/guide/chat-apps)
- [Dispositivos](/guide/devices)
- [Atención y notificaciones](/guide/attention)
- [Proyectos y el tablero de tickets](/guide/projects)
- [Límites](/guide/limits)
