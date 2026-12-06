---
description: "Casama en Apple Watch: responde a tus bots, pregúntales algo por voz y mira quién está trabajando. Requiere watchOS 26 y funciona sin tu iPhone cerca."
---

# Casama en Apple Watch

La app del reloj te permite responder a tus bots, preguntarles algo por voz y ver quién está trabajando, desde tu muñeca. Inicia sesión por sí sola, sigue funcionando cuando tu iPhone está fuera de alcance y deja todo lo largo para el teléfono.

Requiere watchOS 26 o posterior. Para relojes Wear OS, ver [Casama en Wear OS](./wear-os).

## Qué puedes hacer

| Pantalla | Qué hace |
|---|---|
| **Ahora** | La primera pantalla. Primero **Te necesita**, luego cada bot que está trabajando con su paso y un reloj, y después lo que sigue. Cuando no hay nada esperando: **Todo al día**. |
| **Te necesita** | Responde una solicitud con **Permitir** o **Denegar**, o una sugerencia con **Hazlo** o **Ahora no**. |
| **Preguntar** | Abre la escucha. Di algo y el bot responde. |
| **Bots** | Hasta ocho bots y cómo va cada uno. Toca uno para ver su último chat. |
| **A continuación** | Rutinas en el orden en que se ejecutan, cada una con **Ejecutar ahora**. |
| **Resumen** | El resumen de esta mañana, con **Leer en voz alta**. |
| **Ajustes** | Quién inició sesión, el bot que usa **Preguntar** y los interruptores de privacidad de abajo. |

Una respuesta se muestra como texto sin formato, hasta una o dos pantallas. Una más larga termina con “Continúa en el iPhone”. Una tarjeta, una página, un archivo o una imagen aparece en una línea con **Abrir en el iPhone**.

**Abrir en el iPhone** lo abre en Casama en el teléfono cuando la app está abierta frente a ti. Si no, deja una notificación en tu teléfono que lo abre cuando la tocas.

## Iniciar sesión

**Desde tu iPhone.** Abre Casama en el reloj con Casama con sesión iniciada en el iPhone. El teléfono inicia sesión en el reloj por ti, y ambos lo confirman. Si la app del iPhone no está abierta, o todavía nadie inició sesión en el teléfono, el reloj dice “Abre Casama en tu iPhone para terminar” e inicia sesión cuando lo hayas hecho. Con el [bloqueo de la app](./privacy) activado, el iPhone pregunta antes de iniciar sesión en el reloj. Si dices que no ahí, el reloj espera hasta que toques **Reintentar**.

**Con un código.** En el reloj, elige **Iniciar sesión con código**. Muestra un código que dura diez minutos. En Casama en tu teléfono o computadora, abre **Ajustes → Reloj → Iniciar sesión en un reloj con un código**, escríbelo, comprueba qué reloj lo pide y toca **Iniciar sesión**. Esto funciona con Casama Cloud. Un servidor [autoalojado](/self-hosting/) inicia sesión en un reloj mediante el iPhone.

El reloj nunca guarda tu contraseña. Crea su propia clave y solo sale la huella de esa clave.

## Responder una solicitud

Cuando un bot necesita tu visto bueno, llega una notificación a tu muñeca con **Permitir** y **Denegar**. El servidor decide qué puede permitir un reloj:

| La solicitud | En el reloj |
|---|---|
| Riesgo bajo | **Permitir** con un toque, o **Denegar** |
| Riesgo medio | **Mantén para permitir**, después de mostrar lo que se enviará o cambiará, o **Denegar** |
| Riesgo alto o un pago | **Revisar en el iPhone**, o **Denegar** |
| Una toma de control, una contraseña, una pregunta de una app conectada, una nueva habilidad | **Abrir en el iPhone** |

**Permitir siempre** no está en el reloj: cambia cómo se comporta un bot de ahí en adelante, y eso es para el teléfono. **Denegar** siempre funciona. Una solicitud que alguien ya respondió dice “Ya respondido”.

El reloj tiene la sesión iniciada en un espacio de trabajo, el mismo en el que está tu iPhone. Una notificación de otro de tus espacios de trabajo sigue llegando a tu muñeca, sin botones: indica que pertenece a otro espacio de trabajo y **Abrir en el iPhone** te lleva hasta ahí. Cambia de espacio de trabajo en el teléfono y el reloj lo sigue.

Si una respuesta desde una notificación no se envía (sin conexión, un problema del servidor), la solicitud se abre en el reloj y explica el motivo, para que puedas intentarlo de nuevo.

**Te necesita** lista lo que el reloj puede responder. Cuando hay más esperando de lo que puede mostrar (una habilidad nueva, una pregunta de una app conectada), indica cuántas más hay en tu teléfono.

En un reloj con Doble toque, un pellizco pulsa **Permitir** en una solicitud de riesgo bajo. Con VoiceOver, **Mantén para permitir** pasa a ser un toque con una pregunta para confirmar.

Para permitir, el reloj debe estar en tu muñeca y desbloqueado. Un reloj sin código puede leer y denegar, no permitir.

Elige cuánto puede permitir un reloj en **Ajustes → Reloj → Permitir desde el reloj**: **Riesgo bajo y medio** (el valor predeterminado), **Solo riesgo bajo** o **Nunca**.

## Preguntar por voz

Toca **Preguntar** y habla. Deja de escuchar tras un instante de silencio o cuando tocas. Lo que escuchó se muestra un momento con **Deshacer**, y luego se envía. Tus propios inicios rápidos están debajo del micrófono, y **Escribir** abre el teclado, la escritura a mano y el dictado del reloj.

Cada pregunta inicia un chat nuevo, igual que Pregunta rápida en el teléfono. **Responder** en la respuesta de un bot continúa ese chat. Si el reloj está sin conexión, la pregunta se guarda y se envía al volver, y la pantalla lo indica. Si el servidor no acepta una pregunta guardada tras varios intentos, el reloj la descarta y te avisa.

El dictado y **Leer en voz alta** usan el mismo servicio de voz que el teléfono y cuestan lo mismo. **Hablar**, una llamada en vivo, sigue iniciándose en el teléfono: las llamadas desde la muñeca aún no están listas.

## En la carátula del reloj

**Complicaciones** que puedes agregar a una carátula:

| Forma | Complicación | Muestra |
|---|---|---|
| En línea | **Casama** | “2 te necesitan”, si no la próxima rutina, si no “Todo al día” |
| Circular | **Te necesita** | La cantidad |
| Circular | **Preguntar** | La cara de un bot; toca para preguntarle |
| Circular | **Créditos** | Cuánto de este período has usado |
| Esquina | **Te necesita** | La cantidad |
| Rectangular | **Te necesita** | Quién necesita qué, con **Permitir** directo para una solicitud de riesgo bajo y **Revisar** para el resto |
| Rectangular | **Bot** | Un bot, cómo va y su paso actual |
| Rectangular | **A continuación** | La próxima rutina y una cuenta regresiva |

**Pila inteligente.** Gira la Digital Crown en la carátula. **Te necesita** aparece cuando algo espera, **Trabajando** mientras un bot que iniciaste está trabajando, **A continuación** poco antes de una rutina y **Resumen** cuando llega.

**Controles** (Centro de control, la Pila inteligente y el botón Acción en el Apple Watch Ultra): **Preguntar a Casama**, **Hablar con un bot**, **Ejecutar una rutina**.

**Siri.** Di “Preguntar a Casama”, “Ejecutar mi resumen de la mañana en Casama” (con el nombre de una rutina) o “Qué me necesita en Casama”.

**Ajustes → Reloj** en Casama en tu iPhone muestra cómo agregar cada uno. Mantén presionada la carátula, toca **Editar** y luego elige Casama.

Las complicaciones se actualizan según el horario del reloj y cada vez que se abre la app del reloj. Una que no pudo actualizarse durante media hora deja de mostrar lo que sabía como si fuera actual: una grande indica de cuándo es (“a las 9:12”) y oculta el reloj en marcha y su botón **Permitir**, y una pequeña muestra la marca de Casama. El servidor todavía no envía actualizaciones en segundo plano a la carátula del reloj.

## Privacidad

- Con la muñeca abajo, las cantidades, los nombres de bots y los relojes se mantienen visibles, y tus palabras se ocultan. Esto es **Ocultar detalles al bajar la muñeca** en los **Ajustes** del reloj, activado de forma predeterminada.
- **Mostrar detalles en el reloj** en Casama en tu iPhone (**Ajustes → Reloj**) desactiva lo que escribieron los bots en todos los relojes: el reloj muestra entonces solo cantidades y nombres de bots. Está desactivado mientras el bloqueo de la app está activo, hasta que lo actives. Si está desactivado, una notificación abierta en el reloj muestra el bot y “Necesita tu confirmación” sin las palabras. El primer vistazo de una notificación que tu iPhone pasa al reloj lo dibuja el sistema a partir de la copia del teléfono, así que oculta también las previsualizaciones de notificaciones en el iPhone.
- **Ocultar texto de la respuesta** (Ajustes → Notificaciones) oculta el texto de la respuesta en el reloj igual que en el teléfono.
- Nada de una grabación se guarda en el reloj. Conserva el último resumen y el último chat que mostró, y borra ambos cuando cierras sesión.

## Quitar un reloj

En Casama en tu iPhone, abre **Ajustes → Reloj**, busca el reloj en **Relojes con sesión iniciada** y toca **Quitar**. Cierra sesión de inmediato. También puedes tocar **Cerrar sesión en este reloj** en el reloj, o cerrar sesión en Casama en el teléfono. Las complicaciones de un reloj quitado dicen “Abre Casama para iniciar sesión”. Un reloj con la sesión cerrada permanece así hasta que toques **Iniciar sesión** en él.

## Autoalojamiento

El reloj habla con tu propio servidor, así que el servidor debe ser accesible desde el reloj. Fuera de casa, usa una dirección de [Casama Link](./casama-link). Inicia sesión a través del iPhone, ya que un reloj no puede descubrir por sí solo la dirección de un servidor. El reloj necesita https, salvo para un servidor en tu red doméstica (una dirección como `192.168.1.20`, un nombre `.local` o un nombre simple), al que también llega por http. Las notificaciones push pasan por el retransmisor de Casama Cloud, igual que en el teléfono; con notificaciones privadas activadas no llevan texto y el reloj descarga el resto por su cuenta.

## Límites

- El reloj no es toda la app. No hay ajustes para bots, ni Biblioteca, ni facturación.
- Las aprobaciones en el reloj todavía no se pueden desactivar para todo un espacio de trabajo. Cada persona configura las suyas.
- Un Apple Watch que siga en watchOS 10 o anterior conserva las notificaciones duplicadas y nada más.
- Esto es nuevo: todavía no se ha probado en todos los relojes.

## Relacionado

- [Casama en Wear OS](./wear-os)
- [Widgets y controles](./widgets)
- [Bots en la pantalla bloqueada](./lock-screen)
- [Notificaciones y atención](./attention)
