# Voz y llamadas

Habla con tus bots en lugar de escribir. Dicta mensajes, haz que te lean las respuestas en voz alta, llama a un bot en vivo y deja que un bot te llame al teléfono cuando algo te necesite. Los bots también pueden crear audio hablado para ti, como una locución.

En Casama Cloud, la voz funciona con las claves propias de Casama y se paga con tus [créditos](/guide/usage#credits), así que no hay claves que agregar ni proveedores de voz que elegir. Si te quedas sin créditos, el dictado usa el reconocimiento de voz de tu dispositivo. El resto de esta sección es para servidores autoalojados, donde la voz funciona con las claves de proveedor de tu espacio de trabajo (o con claves que el administrador del servidor configuró para todos).

## Qué claves necesitas

Agrega claves en **Ajustes** → **Claves de modelos** → **Agregar clave**.

| Función                      | Necesita                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Dictado                    | Una clave de OpenRouter, o la compartida del servidor                                      |
| Leer en voz alta                   | Una clave de OpenRouter, o la compartida del servidor                                      |
| Audio hablado que crea un bot     | Una clave de OpenRouter, o la compartida del servidor                                      |
| Llamadas en vivo                   | Una clave de Google AI (Gemini), usada solo para las llamadas. Incluida en Casama Cloud y en los servidores cuyo administrador configuró una clave para todo el servidor |
| Un bot te llama al teléfono         | Una clave de Google AI para la llamada, además de notificaciones push configuradas en el servidor para iOS y Android |
| Palabra de activación                    | Sin clave: funciona en tu dispositivo                                                     |

Cada minuto, segundo o carácter de voz queda registrado en [Uso](/guide/usage). Con tus propias claves, el proveedor le cobra a tu propia cuenta.

## Dictar un mensaje

1. En un chat, toca **Dictar** en el cuadro de mensaje. La primera vez, permite el acceso al micrófono.
2. Habla y luego toca **Detener y transcribir**.
3. El texto aparece en el cuadro de mensaje. Edítalo si quieres y luego envíalo.

El dictado usa Whisper Large V3 Turbo en OpenRouter: la clave de OpenRouter del espacio de trabajo, o la compartida del servidor cuando el espacio de trabajo no tiene una.

Si el servicio de dictado falla o no está disponible, la app usa el reconocimiento de voz de tu dispositivo, si el dispositivo tiene uno.

## Escuchar una respuesta en voz alta

Abre las acciones de un mensaje del bot y elige **Leer en voz alta**. Usa Gemini 3.8 Flash-Lite TTS en OpenRouter, con la clave de OpenRouter del espacio de trabajo o la compartida del servidor. El audio se guarda por mensaje y voz, así que volver a reproducirlo no llama otra vez al proveedor.

## Elegir la voz de un bot

La lectura en voz alta y las llamadas siempre usan voces de Gemini, y el dictado siempre usa Whisper, así que no hay servicio que elegir.

1. Abre **Perfil del bot** → **Voz**.
2. Si quieres, escribe un **ID de voz**: una de las voces integradas de Gemini, como Kore o Puck. Déjalo vacío para usar Kore.
3. Toca **Guardar**.

## Bots que crean audio hablado

Pídele a un bot una narración, una locución, la introducción de un pódcast o un mensaje leído con una voz, y puede crear el audio por su cuenta.

- Convierte hasta 4,000 caracteres en voz por clip, con una voz de Gemini como Kore, Puck o Charon. Para piezas más largas crea varios clips y los une en su computadora.
- El audio se reproduce debajo de la respuesta del bot. Se guarda en la computadora del bot cuando tiene una, y se conserva en la [Biblioteca](/guide/library).
- Con la autonomía predeterminada, el bot te pregunta antes de crear audio.
- Usa el mismo servicio de voz que la lectura en voz alta (Gemini 3.8 Flash-Lite TTS en OpenRouter) y se cuenta de la misma forma en [Uso](/guide/usage). En Casama Cloud se paga con créditos.

La música y los efectos de sonido no son compatibles.

## Llamar a un bot en vivo

Las llamadas en vivo y las telefónicas usan **Gemini Live**, con la clave de Google AI del espacio de trabajo, o la clave de Google propia del servidor cuando el espacio de trabajo no tiene una. La voz del bot es una de las voces integradas de Gemini (Kore de forma predeterminada).

1. En un chat, toca **Iniciar una llamada de voz** (el ícono de teléfono en el encabezado).
2. El bot contesta y habla primero, como alguien que atiende el teléfono: te saluda, por tu nombre si lo sabe, y te pregunta qué puede hacer. Luego habla. Usa **Silenciar** y **Colgar** como en una llamada telefónica.

En Casama Cloud, las llamadas están incluidas y se pagan con créditos; un espacio de trabajo sin créditos ve la pantalla de pago en su lugar. En un servidor autoalojado sin clave para llamadas en vivo, la pantalla de llamada lo indica, con **Obtén una clave gratis de Google** (Google AI Studio) y **Agregar una clave de IA de Google** (abre **Claves de modelos** con Google elegido). Solo los propietarios y administradores pueden agregar claves.

### Seguir en la llamada mientras usas la app

Una llamada sigue cuando sales de la pantalla de llamada. Vuelve atrás, cambia de pestaña, abre otro chat o toca un enlace, y la llamada continúa.

- **En los teléfonos**, la llamada se reduce a una burbuja con la cara del bot que flota sobre todas las pantallas. Un anillo a su alrededor late con la voz del bot, y el temporizador de la llamada aparece debajo.
  - Arrástrala a donde quieras. Se ajusta al lado más cercano y lo recuerda.
  - Tócala para volver a la llamada.
  - Mantenla presionada para ver **Silenciar** y **Finalizar llamada**.
  - Una insignia de micrófono apagado significa que estás silenciado. Un punto ámbar significa que el bot necesita tu OK para algo.
- **En ventanas anchas** (Mac, web y tabletas en horizontal con la barra lateral), la llamada se acopla al final de la barra lateral: el bot, el temporizador, **Silenciar** y **Finalizar llamada**. Haz clic en ella para abrir la llamada.
- La pantalla de llamada tiene un botón **Minimizar** en el encabezado, que hace lo mismo que volver atrás.
- El chat al que pertenece la llamada muestra una barra arriba: “En llamada con Ava, toca para volver”.
- Mientras la pantalla de llamada está abierta en un teléfono, la pantalla se mantiene encendida.

Puedes estar en una sola llamada a la vez. Llamar a un segundo bot pregunta **¿Terminar la llamada con Ava y llamar a Max?**: **Terminar y llamar** guarda la primera llamada e inicia la segunda. Volver a llamar al mismo bot solo abre su llamada. Si un bot te llama durante una llamada, contestar termina primero la llamada actual; en el escritorio, el botón de contestar del aviso dice **Finalizar y contestar**.

### Cuando el bot trabaja en algo durante una llamada

Pide algo más grande en una llamada (“reserva el dentista”, “busca un vuelo para el viernes”) y el bot lo inicia como tarea en el chat y sigue hablando contigo.

- Una tarjeta **Trabajando en ello** y una franja debajo del nombre del bot (“Trabajando en: buscar un vuelo · 0:42”) se quedan mientras se ejecuta. Toca la franja para verlo.
- La llamada no se cuelga por silencio mientras una tarea se ejecuta o te espera.
- Cuando la tarea termina, falla o te necesita, el bot te lo dice, esperando a que nadie esté hablando. Si necesita tu OK, **Permitir** y **Ahora no** están en su tarjeta.
- **Verlo trabajar:** cuando la tarea usa la computadora del bot, aparece en la llamada una pequeña imagen en vivo de su pantalla (junto a la llamada en ventanas anchas). Tócala para ver la pantalla en tamaño completo y tomar el control; la llamada sigue en la burbuja, y tocar la burbuja te devuelve. La imagen pequeña se actualiza una vez por segundo; el video solo empieza cuando la abres en tamaño completo.
- Di **“detén eso”** para detener lo que el bot inició en esta llamada, o **“muéstrame”** para ver su pantalla.
- Después de colgar, la tarjeta de la llamada enumera lo que se inició en ella, cada cosa con un enlace a lo que hizo.

### Después de una llamada

Una llamada aparece en su chat como una sola tarjeta en lugar de una burbuja por cada frase:

- **De qué se trató:** un resumen de una a tres frases, que el bot escribe unos segundos después de que cuelgas. Las llamadas de menos de 30 segundos no tienen.
- **Próximos pasos:** cosas que se dijo que pasarían después. **Hazlo** le pasa una al bot como una solicitud normal de chat; la ✕ la guarda. No empieza nada hasta que tocas.
- **Hecho en la llamada:** las tareas que inició el bot y las cosas rápidas que hizo mientras hablaban, como recordar un dato, configurar un recordatorio o buscar algo. Toca una para abrirla.
- **Transcripción:** toca **Transcripción** para leer la llamada palabra por palabra dentro de la tarjeta. Las llamadas largas se abren en una hoja donde puedes buscar y copiar.
- **Volver a llamar** llama de nuevo al bot en el mismo chat, así que recuerda de qué acaban de hablar. Es el botón principal cuando la llamada se cortó o perdiste la llamada del bot.
- **⋯** copia o comparte toda la llamada, o la elimina (la tarjeta y su transcripción).

Mientras hay una llamada en curso, su tarjeta muestra **En una llamada** con lo último que se dijo y **Volver a la llamada**. Una llamada perdida del bot deja una tarjeta con el motivo de la llamada.

El resumen usa un poco del modelo pequeño del bot, como las sugerencias de inicio en un chat vacío. Para desactivarlo en un bot: ajustes del bot > **Voz** > **Resumir llamadas**.

### Llamadas con la pantalla apagada

Una llamada sigue como una llamada telefónica cuando bloqueas el teléfono o cambias de app.

- **iPhone:** la llamada aparece en la píldora verde y en la pantalla bloqueada, como cualquier llamada. Silénciala o termínala desde ahí, o con los botones de tus AirPods o auriculares. (En China continental, donde Apple no lo permite, la llamada sigue en segundo plano sin los controles de la pantalla bloqueada.)
- **Android:** una notificación de llamada muestra el bot, la duración de la llamada, **Silenciar** y **Finalizar llamada**. Tócala para volver a la llamada.
- **Pantalla bloqueada y Dynamic Island del iPhone:** la llamada también aparece ahí con el bot, el temporizador y en qué está trabajando el bot. En iOS 17 y posteriores tiene **Silenciar** y **Finalizar llamada**; tócala para volver a la llamada.
- **Barra de menús de la Mac:** la barra de menús muestra el nombre del bot y la duración de la llamada. Su menú tiene la llamada arriba, con **Silenciar**, **Finalizar llamada** y **Mostrar llamada**.
- **Entra otra llamada** (una llamada telefónica, FaceTime, Siri o una alarma): tu llamada queda en espera. El bot espera en silencio y, cuando vuelves, continúa. Mientras tanto, el temporizador dice “En espera”.
- **Desconectar los auriculares** pasa la llamada al altavoz; no la detiene.
- **Cambiar de red** (salir del Wi-Fi) muestra “Reconectando” un momento y luego la llamada sigue.
- **En la web**, la llamada sigue en una pestaña en segundo plano, y el título de la pestaña muestra “En llamada” con el tiempo.
- Cerrar la app deslizándola termina la llamada. Lo que se dijo ya está guardado.

Una llamada en un chat existente sabe cómo iba ese chat: el bot escucha sus últimos mensajes (escritos o hablados; hasta 20, unos 600 tokens, los largos recortados) antes de contestar, así que puedes seguir donde lo dejaste.

### La pantalla de llamada

El bot aparece como su mascota de nube de Casama, animada para la llamada. Los bots sin ícono de mascota aparecen como la nube lavanda de Casama.

- Mientras hablas, escucha: una sonrisa suave, parpadeos, miradas y un asentimiento.
- Mientras habla, mueve la boca, rebota un poco y su esfera late. Crece un poco con su voz.
- Se atenúa cuando silencias, y se vuelve gris si la llamada se corta.
- En los teléfonos, las llamadas suenan por el altavoz. Toca el botón de audio (**Altavoz**) para pasar al auricular del teléfono (**Teléfono**). Con auriculares Bluetooth o con cable conectados, los muestra para que elijas.
- **Subtítulos** muestra las últimas líneas de la conversación debajo de la esfera. Desactívalos para ver solo la esfera; la elección se recuerda en el dispositivo.
- Con la reducción de movimiento activada en los ajustes de tu sistema, la mascota se queda quieta.

Lo que debes saber:

- Antes de usar una herramienta, el bot lo dice (“Déjame revisarlo”), para que la llamada no se quede en silencio. Una herramienta que tarda más de unos 12 segundos pasa su resultado al chat, y el bot te avisa.
- Cada herramienta aparece como una tarjeta encima de los subtítulos, en palabras simples con de qué se trata (“Buscando en la web”, “mejor momento para trasplantar un helecho”). Gira mientras se ejecuta, muestra una marca de verificación cuando termina y luego se pliega. Las tarjetas que tardan cuentan los segundos.
- Cuando una acción necesita tu OK, su tarjeta lo pide ahí mismo: toca **Permitir** o **Ahora no** sin salir de la llamada. El bot escucha tu respuesta y continúa.
- El bot conserva el inicio de su personalidad (los primeros 1,500 caracteres) y un pequeño conjunto de herramientas adecuadas para hablar: memoria, conocimiento, búsqueda web, notas para ti, recordatorios y rutinas, tickets, uso y los datos de tu dispositivo. Cada llamada a una herramienta funciona con las aprobaciones normales del bot. Si una acción necesita tu aprobación, el bot te lo dice y la apruebas en la app.
- Para trabajos más grandes, cualquier cosa que necesite su computadora, archivos, el navegador o apps conectadas, el bot inicia la tarea en el chat y te lo dice. Se ejecuta en segundo plano con todas las herramientas del bot, y el resultado aparece en la conversación. Cambiar o eliminar una rutina y vigilar algo para detectar cambios funcionan igual.
- En una llamada larga, el bot tiene presentes los últimos minutos: después de unos cinco minutos de conversación, se descarta la parte más antigua. Todo lo que se dice se sigue guardando en el chat.
- Para que el bot use herramientas concretas de apps conectadas en vivo, como crear un issue de GitHub mientras hablas, abre los ajustes del bot → **Voz** → **Herramientas en llamadas** y márcalas. Cada herramienta que agregas va en todas las llamadas, así que suma un poco al costo de cada una; elige solo las que vayas a usar por voz.
- Una llamada sin que nadie hable durante un minuto termina sola, para que una llamada olvidada no siga funcionando. Espera mientras una tarea que inició sigue en curso.
- Una llamada dura como máximo una hora. Más o menos un minuto antes, el bot te avisa que pronto tendrá que colgar; a la hora se despide, la llamada se cierra sin reconectar y el resumen habitual llega al chat.
- En una llamada que se paga con los créditos de tu espacio de trabajo (o sujeta a cuotas o presupuestos), el servidor comprueba antes de empezar (y limita un espacio de trabajo a 3 llamadas facturables abiertas a la vez) y luego vigila el margen cada 20 segundos durante la llamada. Más o menos un minuto antes de que se agoten los créditos, el límite de gasto diario o mensual del espacio de trabajo o el presupuesto diario del bot, el bot te avisa; al llegar al límite, se despide brevemente explicando por qué, cierra limpiamente sin reconectar y publica el resumen en el chat. Consulta [Cuando una llamada en vivo termina por un límite](/guide/limits#when-a-live-call-ends-for-a-limit).
- El bot también puede colgar: despídete o di “eso es todo” y se despide y termina la llamada cuando acaba de hablar. Una versión anterior de la app no puede, así que el bot te pide que toques **Finalizar llamada**.
- En Gemini Live, **Uso** registra lo que realmente costó la llamada, según los recuentos de tokens que informa Gemini; las demás llamadas se estiman por minuto.
- Puedes interrumpir. Cuando empiezas a hablar, el bot deja de hablar y escucha.
- La transcripción de la llamada se guarda en la conversación mientras hablas, turno por turno, así que no se pierde nada si la app se cierra o falla. Si la app desaparece en plena llamada (cerrada, sin batería, sin red definitivamente), el servidor termina la llamada después de un minuto y registra su duración real.
- Las herramientas de pantalla, como hacer clic en el escritorio del bot, no se ofrecen durante una llamada.

## Iniciar una llamada con una palabra de activación

En el escritorio y en Android, di una frase para iniciar una llamada en vivo con un bot que elijas.

1. Abre **Ajustes** → **Palabra de activación**.
2. Activa **Escuchar la palabra de activación**.
3. Define la **Frase**: dos o tres palabras, como “hey casama”.
4. Elige **Llamar a este bot**.

La primera vez, la app descarga un modelo de código abierto que funciona en el dispositivo, de unos 18 MB. La escucha ocurre solo en tu dispositivo mientras Casama está abierta. No se envía nada a ningún lado hasta que empieza la llamada. La palabra de activación deja de escuchar mientras estás en una llamada y vuelve a empezar cuando termina.

## Cuando un bot te llama

<ReelEmbed id="c3" />

Un bot puede llamarte cuando algo vale la pena para interrumpirte y hablar es mejor que un mensaje. Tu dispositivo suena como una llamada normal, con el nombre del bot y el motivo.

| Dispositivo            | Cómo suena                                                      |
| ----------------- | ----------------------------------------------------------------- |
| iPhone            | La pantalla de llamada del sistema (CallKit), aunque la app esté cerrada     |
| Android           | Una pantalla de llamada a pantalla completa, aunque la app esté cerrada         |
| Escritorio y web   | Un aviso de llamada sobre todas las pantallas, con **Contestar** y **Rechazar** |

Cuando contestas, la llamada en vivo se abre en la misma conversación y el bot habla primero. Las reglas:

- Suena durante 45 segundos. Si no contestas, recibes una notificación con el motivo.
- Se aplican tus horas de silencio. Durante las horas de silencio no suena nada, y recibes una notificación con el motivo cuando terminan. Consulta [Atención y notificaciones](/guide/attention).
- Solo suena una llamada para ti a la vez.
- Suena en todos tus dispositivos. Cuando contestas o rechazas en uno, los demás dejan de sonar. Un iPhone solo deja de sonar mientras Casama está en segundo plano; si no, su timbre se agota solo.
- En Android, **Llamadas en la pantalla bloqueada** aparece en Ajustes → App cuando Android tiene desactivados los timbres a pantalla completa. Sin eso, una llamada aparece como notificación; **Contestar** en ella sigue abriendo la llamada.
- El bot solo puede llamar a la persona para la que trabaja.
- Los bots pueden llamarte como máximo 3 veces al día en total, y el mismo bot espera 30 minutos antes de volver a llamarte. Pasado cualquiera de los dos límites no suena nada: recibes una notificación con el motivo, y al bot se le dice por qué no pudo llamar.
- Una llamada que no llegó a ninguno de tus dispositivos (ningún teléfono configurado para llamadas y ninguna computadora o navegador abiertos para el aviso) no cuenta para ninguno de los dos límites. Al bot se le dice que no tienes nada configurado para sonar, para que pueda decirlo, y aun así recibes la notificación de llamada perdida.
- Las llamadas y las notificaciones van a la cuenta con sesión iniciada en el teléfono. Si cierras sesión, ese teléfono deja de recibir las llamadas de la cuenta anterior; si inicias sesión con otra cuenta, empieza a recibir las de la nueva de inmediato, sin reiniciar la app.
- Para que un bot no te llame nunca, abre los ajustes del bot y desactiva **Puede llamarme**. Entonces envía una notificación en su lugar.

El propietario del servidor puede cambiar los límites de llamadas y timbres en la consola de administración (**Servicios** → **Call limits**); consulta [Configuración](/self-hosting/configuration).

### Configurar el servidor para que suenen los teléfonos

Si autoalojas, los teléfonos necesitan credenciales de notificaciones push en el servidor:

| Plataforma | Ajustes                                                                                         |
| -------- | ------------------------------------------------------------------------------------------------ |
| iOS      | `APNS_KEY_P8` (la clave `.p8`, en línea o como ruta de archivo), `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_VOIP_TOPIC` |
| Android  | `FCM_SERVICE_ACCOUNT` (una cuenta de servicio de Firebase, como texto JSON o ruta de archivo)                     |

`APNS_VOIP_TOPIC` es `ai.casama.app.voip` de forma predeterminada. Sin estas credenciales, el escritorio y la web siguen sonando con el aviso mientras la app está abierta. Consulta [Configuración](/self-hosting/configuration).

## Límites

- Las llamadas en vivo solo funcionan con Gemini Live; no se admiten otros proveedores de voz en tiempo real.
- En Gemini Live, usa auriculares en las computadoras de escritorio si parece que el bot se escucha a sí mismo: la cancelación de eco depende del dispositivo.
- La palabra de activación no está disponible en iOS ni en la web, y en Android solo escucha mientras la app está abierta.
- Los bots todavía no pueden llamar a otros números, como el de un negocio.
- Las conexiones con proveedores siguen la documentación pública de cada uno y se probaron con sustitutos, todavía no con todos los proveedores reales.

## Relacionado

- [Chat](/guide/chat)
- [Atención y notificaciones](/guide/attention)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Uso y presupuestos](/guide/usage)
- [Límites](/guide/limits)
- [Apps de chat](/guide/chat-apps)
