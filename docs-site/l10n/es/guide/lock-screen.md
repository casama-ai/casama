# Bots en la pantalla bloqueada

Cuando inicias algo con un bot en tu teléfono, su progreso te sigue a la pantalla bloqueada (una Actividad en vivo en iPhone, una notificación en vivo en Android), así que puedes dejar el teléfono y seguir viendo cómo va.

## iPhone: Actividades en vivo

Cada ejecución que inicias recibe una Actividad en vivo:

- **En la pantalla bloqueada** (y en modo Reposo): el bot, lo que está haciendo en palabras sencillas (“Buscando en la web”), cuánto tiempo lleva y cuántos pasos ha dado. **Detener** y **Abrir** están debajo.
- **En la Dynamic Island**: la marca del bot y una pequeña señal de cómo va, con el tiempo transcurrido. Mantenla presionada para ver el bot, su paso y los botones.
- **Necesita tu confirmación**: la actividad se vuelve naranja y ofrece **Permitir**, **Denegar** y **Revisar**. Permitir y Denegar responden ahí mismo, después de Face ID o tu código, sin abrir Casama. Revisar abre la solicitud en Casama para leerla completa. Una solicitud de alto riesgo solo ofrece Revisar, así siempre ves sus detalles primero. La notificación propia de la solicitud sigue vibrando una vez; la actividad nunca hace sonido.
- **Terminó**: se queda en la pantalla bloqueada 15 minutos y luego se va sola. Una ejecución que detuviste se va al instante.

Toca la actividad para abrir el chat del bot. **Detener** detiene al bot ahí mismo, sin abrir Casama (no necesita Face ID: detener siempre es seguro). Si Casama no puede hacerlo ahí, por ejemplo justo después de que el teléfono se reinició, se abre y lo hace en la app. Permitir, Denegar y Detener requieren iOS 17 o posterior.

Se mantiene al día mientras Casama está cerrada: el servidor envía cada paso nuevo (como máximo uno cada pocos segundos) y envía de inmediato cuando el bot te necesita o termina. Si no llega ninguna actualización en dos minutos, la actividad se atenúa y dice **Abre Casama para ver lo más reciente**. Las ejecuciones que siguen en curso cuando abres Casama recuperan su actividad, incluidas las que iOS terminó después de 8 horas.

Se muestran las ejecuciones que iniciaste en este teléfono o que siguen en curso cuando abres la app. También las que inicias en otro dispositivo, como tu Mac o la app web: unos segundos después de que empieza una, el servidor la pone también en tu teléfono (consulta [Bots que inicias en otro lugar](#bots-you-start-elsewhere)). Las rutinas no ocupan tu pantalla bloqueada.

### Desactivarlo

Las Actividades en vivo son un ajuste del iPhone: **Configuración → Casama → Actividades en vivo**. Con ellas desactivadas, la app sigue mostrando cada ejecución dentro de Casama.

## Android: una notificación en vivo

Cada ejecución que inicias recibe una notificación que se queda mientras el bot trabaja:

- **En Android 16 y posterior**, se convierte en una **Actualización en vivo**: un chip en la barra de estado con el tiempo transcurrido (o **Te necesita** mientras el bot te espera), y una tarjeta arriba en el panel de notificaciones y en la pantalla bloqueada.
- **En versiones anteriores de Android**, o con las Actualizaciones en vivo desactivadas para Casama, es una notificación normal que se queda arriba con el bot, su paso y el tiempo transcurrido. Expándela para ver los pasos hasta ahora.
- **Botones:** **Detener** y **Abrir** mientras trabaja. Cuando necesita tu confirmación: **Permitir**, **Denegar** y **Revisar** (una solicitud de alto riesgo solo ofrece Revisar). Detener, Permitir y Denegar funcionan sin traer Casama al frente, una vez desbloqueado el teléfono; si Casama no está en ejecución, la abren donde puedes terminar.
- **Terminó:** deja de estar fijada y se borra sola después de 15 minutos. Una ejecución que detuviste se va al instante. Deslízala para quitarla y no vuelve para esa ejecución.

Nunca hace sonido: la notificación propia de la solicitud es la que te avisa. Se mantiene al día mientras Casama está cerrada, desde el servidor, igual que en un iPhone.

El widget **Bot** muestra el bot en ejecución, su paso y **Detener** mientras algo se ejecuta. Para ver todos los widgets, consulta [Widgets y controles](./widgets). En un reloj, consulta [Casama en Apple Watch](./apple-watch) y [Casama en Wear OS](./wear-os).

### Desactivarlo

Mantén presionada la notificación, o ve a **Configuración → Apps → Casama → Notificaciones**: desactiva **Bots trabajando** para ocultar estas notificaciones, o desactiva las Actualizaciones en vivo para conservar las normales.

## Bots que inicias en otro lugar

Inicia un bot en tu Mac, en la app web o en otro teléfono, y unos segundos después aparece también en la pantalla bloqueada de este teléfono, con las mismas actualizaciones y el mismo Terminó. Un teléfono que ya muestra la ejecución no recibe una segunda. En iPhone esto requiere iOS 17.2 o posterior.

Para que las ejecuciones de otros dispositivos no aparezcan en este teléfono, desactiva **Ajustes → App → Bots que inicias en otro lugar** en Casama. Las ejecuciones que inicias en este teléfono se siguen mostrando. Si compartes un teléfono, sigue a quien haya iniciado sesión en él por última vez, y se detiene cuando cierras sesión.

## Qué aparece en la pantalla bloqueada

En ambos teléfonos: el nombre del bot, su paso en palabras generales y los tiempos. Nunca lo que está buscando, nombres de archivos, sitios, mensajes ni de qué trata una solicitud: eso se queda en la app. En un servidor autoalojado con **Notificaciones privadas** activado, ni siquiera el nombre del bot ni su paso salen de tu servidor (consulta [Usar tu servidor en tu teléfono](/self-hosting/remote-access#notifications)).
