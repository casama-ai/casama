# Notificaciones y atención

Los bots te avisan cuando necesitan una decisión, cuando terminan un trabajo y cuando notan algo. Casama decide con qué intensidad avisarte: una notificación push ahora, un push después o una nota silenciosa en tu Buzón que espera tu próximo resumen. Usa esta página para definir horas de silencio, elegir qué bots pueden interrumpirte y entender por qué un mensaje hizo sonar o no tu teléfono.

## A dónde van las notificaciones

Cada notificación llega a uno de tres lugares en la parte superior de **Chats**:

| Dónde | Qué contiene |
| --- | --- |
| El chat de un bot | Lo que un bot te dice: resúmenes, resultados de rutinas, sugerencias y sus respuestas llegan a tu chat **General** con él (o al tema al que pertenecen). Abrir el chat los marca como leídos. |
| **Te necesita** | Aprobaciones, solicitudes de toma de control y de secretos, sugerencias e ideas de habilidades, de todos tus bots. Solo aparece mientras haya algo esperando. Ver [Autonomía y aprobaciones](/guide/autonomy). |
| **Actualizaciones** | Avisos del espacio de trabajo que no pertenecen a ningún chat (alguien se unió, llamadas perdidas, referidos, alertas del servidor) y las páginas que publicaron tus bots. Todo lo que crean los bots también está en la [Biblioteca](/guide/library). |

En **Actualizaciones**, toca **Marcar todo como leído** para limpiar su contador de no leídos. Las aprobaciones, solicitudes de toma de control y solicitudes de secretos se marcan como leídas automáticamente en cuanto alguien las responde, y abrir el chat de un bot marca sus resultados como leídos.

Si perteneces a varios espacios de trabajo, el selector de espacios de trabajo muestra un punto cuando otro espacio de trabajo tiene aprobaciones pendientes o notificaciones sin leer.

## Activar notificaciones push

La primera vez que la app tiene algo importante que contarte, muestra **Activa las notificaciones**.

1. Toca **Activar**.
2. Permite las notificaciones en el aviso de tu sistema.

Toca **Ahora no** para omitirlo; la app vuelve a ofrecerlo más adelante.

Las notificaciones push funcionan en las apps de iOS, Android y macOS, y en la app web cuando la compilación del servidor incluye push web. Las apps de Windows y Linux muestran notificaciones del sistema mientras Casama está abierto, en su ventana o en la bandeja. No tienen servicio push, así que no llega nada mientras la app está cerrada.

Las notificaciones van a la cuenta con sesión iniciada en el teléfono. Cuando cierras sesión, ese teléfono deja de recibir las notificaciones de la cuenta anterior; cuando alguien inicia sesión, empieza a recibir las suyas de inmediato, sin reiniciar la app.

Mientras la app está abierta frente a ti, nada suena. En su lugar, un banner en la parte superior de la app muestra lo que llegó, con **Revisar** para algo que te necesita y **Abrir** para una respuesta.

## Cuando un bot responde

Pregúntale algo a un bot, sal del chat o bloquea tu teléfono, y recibirás una notificación cuando la respuesta esté lista. Muestra el inicio de la respuesta, y tocarla abre el chat. Si el bot no pudo terminar, la notificación dice **No se pudo terminar** y por qué.

- Solo para cosas que preguntaste en un chat (o mencionando a un bot), y solo cuando el bot tardó al menos 10 segundos. Una respuesta rápida llega mientras sigues mirando.
- Nunca para el chat que tienes abierto, en ninguno de tus dispositivos. Si el chat está abierto en tu Mac, tu teléfono también permanece en silencio.
- Una notificación por chat: una respuesta más nueva reemplaza a la anterior, y abrir el chat la limpia.
- Las respuestas no cuentan para el límite diario de un bot, ya que tú las pediste. Las horas de silencio sí las retienen, y una respuesta que ya leíste para entonces no envía notificación.
- En un chat compartido, solo quien preguntó recibe la notificación.
- Las respuestas en apps de chat como Telegram o Slack llegan desde esas apps, no desde Casama.

Para mantener el texto de la respuesta fuera de tu pantalla bloqueada, activa **Ocultar texto de la respuesta** (ver más abajo). Entonces la notificación solo dice qué bot respondió.

## Elige qué envía notificación

Abre **Ajustes** y, en **App**, toca **Notificaciones**. Cada tipo tiene un interruptor. Un tipo desactivado igual llega a la app; simplemente no suena.

| Tipo | Qué incluye |
| --- | --- |
| **Respuestas** | Respuesta lista y no se pudo terminar |
| **Te necesita** | Aprobaciones, contraseñas y tomas de control que esperan tus bots, y llamadas perdidas. Con esto desactivado, los bots esperan hasta que abras la app. |
| **Rutinas y resúmenes** | Resultados de rutinas, tu resumen de la mañana y mensajes que te envía un bot |
| **Sugerencias y avisos** | Lo que tus bots ofrecen hacer |
| **Cuenta** | Créditos por agotarse, proyectos, Casama Link y tu servidor |

En Android cada tipo es también su propio canal de notificaciones, así que puedes cambiar su sonido o importancia en la configuración del sistema.

## Aprobar desde la notificación

Las notificaciones de aprobación tienen botones **Aprobar** y **Denegar** en iPhone, Mac y Android. Primero debes desbloquear el dispositivo. La app se abre en la aprobación y muestra la respuesta. Las aprobaciones de alto riesgo solo tienen **Revisar**, que las abre para que leas todo primero.

En un reloj, los botones son **Permitir** y **Denegar** y funcionan sin el teléfono: ver [Casama en Apple Watch](./apple-watch) y [Casama en Wear OS](./wear-os).

::: tip Autoalojamiento
Las notificaciones push requieren un proyecto de Firebase: el servidor necesita su cuenta de servicio y las apps deben compilarse con el mismo proyecto. Sin eso, el Buzón dentro de la app sigue funcionando. Ver [Configuración](/self-hosting/configuration).
:::

## Configurar horas de silencio

Las horas de silencio retienen las notificaciones push durante la noche (o cuando elijas). La app igual se actualiza; las notificaciones llegan cuando termina la ventana. Están **activadas de forma predeterminada, de 22:00 a 07:00** en tu zona horaria, que sigue a tu teléfono. Los bots tampoco ejecutan sus avisos programados durante ese horario; tu resumen de la mañana cubre la noche.

Para cambiarlas:

1. Abre **Ajustes** y, en **App**, toca **Horas de silencio**.
2. Activa o desactiva las horas de silencio.
3. Define **Desde** y **Hasta**. La ventana puede cruzar la medianoche, por ejemplo de 22:00 a 07:00.
4. Toca **Guardar**.

Cuando terminan las horas de silencio, Casama envía las notificaciones push que estaban esperando, salvo las que ya leíste en la app.

### Elegir por bot

1. Abre el chat del bot, toca su nombre y toca **Notificaciones de este bot**. También puedes pedirle al bot que guarde silencio; volverse más silencioso ocurre al instante, pero volver a tu horario habitual te pregunta primero.
2. Elige una:

| Opción | Qué hace |
| --- | --- |
| **Seguir mis horas de silencio** (predeterminado) | Usa tus horas de silencio de Ajustes |
| **Notificarme siempre** | Este bot envía notificaciones incluso durante tus horas de silencio |
| **Sus propias horas de silencio** | Este bot usa su propia ventana en lugar de la tuya |

Estos ajustes son solo tuyos. Las demás personas del espacio de trabajo configuran los suyos.

## Qué te interrumpe y cuándo

Las notificaciones se dividen en tres grupos.

**Las urgentes se envían de inmediato**, incluso durante las horas de silencio:

- Aprobaciones de un chat o una llamada de voz, porque hay alguien esperando en la conversación.
- Llamadas perdidas de un bot.
- Mensajes proactivos que un bot marcó como urgentes, como una sugerencia urgente.

**Las actualizaciones directas siguen las horas de silencio**: aprobaciones de rutinas y otro trabajo en segundo plano, mensajes que te envía un bot, solicitudes de toma de control y de secretos, y similares. Se envían ahora, o cuando terminan tus horas de silencio.

**Los mensajes proactivos siguen reglas de atención.** Son mensajes que no pediste en el momento: resultados de rutinas, sugerencias de avisos y similares. La notificación push de una sugerencia viene del bot, con sus propias palabras (“¿Quieres que reserve un viaje al espectáculo a las 7?”), y algunos esperan hasta el momento en que importan, como una hora antes de un evento. Cada uno tiene una urgencia:

| Urgencia | Qué pasa |
| --- | --- |
| Urgente | Envía notificación ahora, incluso durante las horas de silencio |
| Normal | Envía notificación, salvo que estés ocupado (ver más abajo). Durante las horas de silencio, espera a que termine la ventana. |
| Baja | Nunca envía notificación. Espera en tu Buzón hasta tu próximo resumen. |

## Reglas de atención: cuando estás ocupado

Un mensaje proactivo de urgencia normal no envía notificación mientras alguna de estas condiciones sea cierta. En su lugar va a tu Buzón y espera tu próximo resumen.

| Estás ocupado cuando | Cómo lo sabe Casama |
| --- | --- |
| Enfoque está activado | El último evento de Enfoque de tus dispositivos en las últimas 12 horas es “activado” |
| Estás manejando | El último evento de conducción en las últimas 3 horas es “activado” |
| Estás en una reunión | Un evento con horario en el calendario que compartes desde tus dispositivos está ocurriendo ahora |
| El bot ya dijo suficiente hoy | Ese bot ya envió 5 notificaciones no urgentes hoy, en tu zona horaria (el resumen de la mañana no cuenta) |

Los datos de Enfoque, conducción y calendario provienen de lo que compartes en **Ajustes → Avanzado → Conexiones del dispositivo**. Ver [Tus dispositivos](/guide/devices). El límite diario cuenta por bot, así que un bot muy conversador no agota el límite de otro.

### Tu resumen lleva lo que esperó

Tu resumen de la mañana viene de los **Avisos** de un bot (en su **Perfil del bot**). Cuando se ejecuta un resumen, incluye los mensajes que esperaron en las últimas 36 horas, cada uno con el motivo por el que esperó, para que nada se pierda. Ver [Rutinas](/guide/routines).

## ¿Por qué veo esto?

Los mensajes proactivos en el Buzón tienen un botón de información. Tócalo para abrir **¿Por qué veo esto?**, que muestra:

- La regla que lo envió: una rutina y su activador en palabras (por ejemplo “cuando llegas a Casa”), tu resumen de la mañana o una sugerencia de un aviso.
- **Usado:** los tipos de datos del dispositivo que miró el bot, si hubo alguno.
- **Urgencia:** baja, normal o urgente.
- Por qué esperó, si es que esperó. Por ejemplo: “Esperó mientras estabas en una reunión y llegó con tu resumen”.

Para recibir menos mensajes así de un bot, toca **Menos como esto**. El bot guarda una preferencia fijada para enviar estos solo cuando realmente importan, o integrarlos en tu resumen. Solo tú puedes hacer esto para tus propias notificaciones.

## El correo mensual de Casama

En Casama Cloud puedes recibir como máximo un correo al mes con las novedades y lo que viene en Casama. Está desactivado a menos que lo actives.

1. Abre **Ajustes** y, en **App**, busca **El correo mensual de Casama**.
2. Actívalo o desactívalo.

También puedes marcar la casilla al crear una cuenta o responder la pequeña tarjeta encima de tus chats. Cada correo tiene un enlace para cancelar la suscripción, y cancelarla ahí también desactiva el interruptor en la app. Eliminar tu cuenta te quita de la lista. Los servidores autoalojados no muestran esta opción.

## Límites

- Las horas de silencio siguen la zona horaria que reportan tus dispositivos. La app la guarda después de iniciar sesión y cada vez que vuelves a ella, así que después de viajar, abre la app una vez para mover tus horas de silencio, resumen y rutinas de tu zona anterior a la nueva.
- Los mensajes que esperan un resumen solo se entregan en un resumen. Si ningún bot tiene **Avisos** activado, se quedan en tu Buzón sin notificación push.
- Enfoque y conducción necesitan un dispositivo que los reporte. Ver [Tus dispositivos](/guide/devices) para saber qué plataformas lo hacen.
- En Windows y Linux, las notificaciones solo se muestran mientras Casama está abierto (en su ventana o en la bandeja). No tienen botones Aprobar ni Denegar.
- El globo del ícono de la app (iPhone y Mac) cuenta lo que te espera: aprobaciones, tomas de control y notificaciones sin leer.

## Relacionado

- [Autonomía, aprobaciones y reglas de acciones](/guide/autonomy)
- [Rutinas](/guide/routines)
- [Tus dispositivos](/guide/devices)
- [Voz](/guide/voice)
