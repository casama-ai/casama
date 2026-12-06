---
description: "Casama en Wear OS: responde a tus bots, pregúntales por voz y mira quién está trabajando desde un Pixel Watch o un Galaxy Watch. Necesita Wear OS 3 o posterior."
---

# Casama en Wear OS

La app del reloj te permite responder a tus bots, preguntarles algo por voz y ver quién está trabajando, desde tu muñeca. Inicia sesión por sí sola, sigue funcionando cuando tu teléfono está fuera de alcance y deja todo lo largo para el teléfono.

Necesita Wear OS 3 o posterior (un reloj de 2021 o más reciente, como un Pixel Watch o un Galaxy Watch). Para Apple Watch, consulta [Casama en Apple Watch](./apple-watch).

## Qué puedes hacer

| Pantalla | Qué hace |
|---|---|
| **Ahora** | La primera pantalla. Primero **Te necesita**, luego cada bot que está trabajando con su paso y un reloj, y luego lo que se ejecuta a continuación. Si no hay nada pendiente: **Todo al día**. |
| **Te necesita** | Responde una solicitud con **Permitir** o **Denegar**, o una sugerencia con **Hazlo** o **Ahora no**. |
| **Preguntar** | Empieza a escuchar. Di una cosa y el bot responde. |
| **Bots** | Hasta ocho bots y en qué está cada uno. Toca uno para ver su último chat. |
| **A continuación** | Las rutinas en el orden en que se ejecutan, cada una con **Ejecutar ahora**. |
| **Resumen** | El resumen de esta mañana, con **Leer en voz alta**. |
| **Ajustes** | Quién tiene la sesión iniciada, el bot que usa **Preguntar** y los interruptores de privacidad de abajo. |

Una respuesta se muestra como texto sin formato, hasta una o dos pantallas. Una más larga termina con “Continúa en el teléfono”. Una tarjeta, una página, un archivo o una imagen aparece en una línea con **Abrir en el teléfono**. Desliza hacia la derecha para cerrar cualquier pantalla.

**Abrir en el teléfono** abre esa pantalla en Casama en tu teléfono. Si Casama no está abierta ahí, deja una notificación en el teléfono; tócala para ir al mismo lugar.

## Iniciar sesión

**Desde tu teléfono.** Abre Casama en el reloj con Casama con la sesión iniciada en el teléfono. El teléfono inicia la sesión del reloj por ti, y ambos lo indican. Si la app del teléfono no está en ejecución, el reloj dice “Abre Casama en tu teléfono para terminar”; ábrela en menos de quince minutos, o toca **Reintentar** en el reloj. Con el [bloqueo de la app](./privacy) activado, el teléfono pregunta antes de iniciar la sesión del reloj.

Un reloj nuevo se lo pide al teléfono por su cuenta. Un reloj en el que se cerró la sesión no lo hace: toca **Iniciar sesión** en él cuando quieras recuperarlo.

**Con un código.** En el reloj, elige **Iniciar sesión con código**. Muestra un código que dura diez minutos. En Casama en tu teléfono o computadora, abre **Ajustes → Reloj → Iniciar sesión en un reloj con un código**, escríbelo, comprueba qué reloj lo pide y toca **Iniciar sesión**. Esto funciona con Casama Cloud. Un servidor [autoalojado](/self-hosting/) inicia sesión en un reloj mediante el teléfono.

El reloj nunca guarda tu contraseña. Crea su propia clave, la guarda cifrada en el reloj, y solo sale la huella de esa clave.

## Responder una solicitud

Cuando un bot necesita tu OK, el reloj muestra su propia notificación con **Permitir** y **Denegar**. El servidor decide qué puede permitir un reloj:

| La solicitud | En el reloj |
|---|---|
| Riesgo bajo | **Permitir** con un toque, o **Denegar** |
| Riesgo medio | **Mantén para permitir**, después de mostrar lo que se enviará o cambiará, o **Denegar** |
| Riesgo alto, o un pago | **Revisar en el teléfono**, o **Denegar** |
| Una toma de control, una contraseña, una pregunta de una app conectada, una habilidad nueva | **Abrir en el teléfono** |

**Permitir siempre** no está en el reloj: cambia cómo se comporta un bot de ahí en adelante, y eso le corresponde al teléfono. **Denegar** siempre funciona. Una solicitud que alguien ya respondió dice “Ya respondido”. Con TalkBack, **Mantén para permitir** se convierte en un toque con una pregunta de confirmación.

**Hazlo** en una sugerencia la inicia. Si no puede iniciarse, la sugerencia se queda: sin créditos, el reloj dice “Sin créditos”, y por cualquier otro motivo ofrece **Abrir en el teléfono**, donde Casama explica por qué.

Elige cuánto puede permitir un reloj en **Ajustes → Reloj → Permitir desde el reloj**: **Riesgo bajo y medio** (lo predeterminado), **Solo riesgo bajo** o **Nunca**.

Cuando la app del reloj tiene sus propias notificaciones, Casama le indica al sistema que no muestre en el reloj la copia del teléfono, así que una solicitud aparece una sola vez. Si desactivas las notificaciones de Casama en el reloj, las copias del teléfono vuelven a aparecer en el reloj.

El reloj tiene la sesión iniciada en un espacio de trabajo, el que tenía seleccionado tu teléfono. Una solicitud, sugerencia o respuesta de otro de tus espacios de trabajo igual aparece en el reloj, con **Abrir en el teléfono** y ningún otro botón: respóndela en el teléfono.

Si hay más cosas pendientes de las que el reloj puede mostrar (una habilidad nueva, una pregunta de una app conectada), la lista **Te necesita** dice cuántas más hay en tu teléfono.

## Preguntar por voz

Toca **Preguntar** y habla. Deja de escuchar tras un instante de silencio o cuando tocas. Lo que escuchó se muestra un momento con **Deshacer**, y luego se envía. Tus propios inicios rápidos están debajo del micrófono, y **Escribir** abre la entrada por voz y el teclado del reloj.

Cada pregunta inicia un chat nuevo, como la pregunta rápida en el teléfono. **Responder**, en una notificación o en la respuesta de un bot, continúa ese chat. Si el reloj está sin conexión, la pregunta o la respuesta se guarda y se envía cuando vuelve la conexión, y la pantalla lo indica. Si no se escuchó nada, dice “No te entendí” y no envía nada. Una pregunta guardada que el servidor no acepta se quita, y el reloj dice cuál.

El dictado y **Leer en voz alta** usan el mismo servicio de voz que el teléfono y cuestan lo mismo. **Hablar**, una llamada en vivo, sigue empezando en el teléfono: todavía no hay llamadas en la muñeca.

## Tarjetas y complicaciones

**Tarjetas.** Desliza hacia la izquierda desde la carátula del reloj y toca **+** para agregar una:

| Tarjeta | Muestra | Botón |
|---|---|---|
| **Te necesita** | El número y la primera solicitud | **Permitir** para riesgo bajo, **Abrir en el teléfono** para lo que solo el teléfono puede responder y, si no, **Revisar** |
| **Preguntar** | La cara de un bot y dos inicios rápidos | **Hablar** |
| **A continuación** | La próxima rutina y la siguiente | **Ejecutar ahora** |
| **Bot** | Un bot, en qué está y su última línea | **Preguntar** |

**Complicaciones.** Mantén presionada la carátula del reloj para agregar una:

- **Te necesita**: el número (texto corto) o la primera solicitud (texto largo).
- **Créditos**: cuánto has usado de este periodo.
- **Preguntar**: la cara de un bot; toca para preguntarle.

**Ajustes → Reloj** en Casama en tu teléfono muestra cómo agregar cada una.

Un bot que iniciaste desde el reloj también aparece en la carátula mientras trabaja, y desaparece cuando termina. En Wear OS 7 es una Live Update.

Las tarjetas y complicaciones se actualizan con un temporizador y cada vez que se ejecuta la app del reloj. Una que no pudo actualizarse indica qué tan antigua es. Los Wear Widgets todavía no están disponibles; las tarjetas funcionan en todos los relojes compatibles. El servidor todavía no envía actualizaciones a una tarjeta ni a una complicación.

## Privacidad

- Con la muñeca abajo, los recuentos, los nombres de los bots y los relojes se quedan, y tus palabras se ocultan. Es **Ocultar detalles al bajar la muñeca** en los **Ajustes** del reloj, activado de forma predeterminada.
- **Mostrar detalles en el reloj** en Casama en tu teléfono (**Ajustes → Reloj**) controla si se ve lo que escribieron los bots en todos los relojes: desactivado, el reloj solo muestra recuentos y nombres de bots. Está desactivado mientras el bloqueo de la app está activado, hasta que lo actives.
- **Ocultar texto de la respuesta** (Ajustes → Notificaciones) oculta el texto de las respuestas en el reloj, igual que en el teléfono.
- No se guarda nada de una grabación en el reloj. Guarda el último resumen y el último chat que mostró, y borra ambos cuando cierras su sesión.

## Quitar un reloj

En Casama en tu teléfono, abre **Ajustes → Reloj**, busca el reloj en **Relojes con sesión iniciada** y toca **Quitar**. Cierra sesión de inmediato. También puedes tocar **Cerrar sesión en este reloj** en el reloj, o cerrar sesión en Casama en el teléfono. Las tarjetas y complicaciones de un reloj quitado dicen “Abre Casama para iniciar sesión”. Permanece con la sesión cerrada hasta que toques **Iniciar sesión** en el reloj.

## Autoalojamiento

Un reloj se comunica con tu propio servidor, así que el servidor debe ser accesible desde el reloj. Fuera de casa, usa una dirección de [Casama Link](./casama-link). Inicia sesión a través del teléfono, porque un reloj no puede averiguar por sí solo la dirección de un servidor. La dirección debe empezar con `https`, o ser `http` simple en tu red doméstica (`localhost`, un nombre `.local` o una dirección como `192.168.1.10`); con cualquier otra dirección, el reloj dice que no puede llegar a tu servidor en lugar de iniciar sesión. Las notificaciones push pasan por el relé de Casama Cloud, igual que en el teléfono; con las notificaciones privadas activadas no llevan palabras y el reloj obtiene el resto por su cuenta.

## Límites

- El reloj no es la app completa. No hay ajustes de bots, ni Biblioteca, ni facturación.
- Las aprobaciones desde el reloj todavía no se pueden desactivar para todo un espacio de trabajo. Cada persona define las suyas.
- Esto es nuevo: todavía no se ha probado en todos los relojes.

## Relacionado

- [Casama en Apple Watch](./apple-watch)
- [Widgets y controles](./widgets)
- [Bots en la pantalla bloqueada](./lock-screen)
- [Notificaciones y atención](./attention)
