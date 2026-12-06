# Proyectos y el tablero de tickets

**Tareas** es un tablero de tickets compartido entre personas y bots. Asígnale un ticket a un bot y empieza a trabajar, informa en los comentarios y hace avanzar el ticket. Un **proyecto** mantiene junto un trabajo más grande: su chat, su plan y sus pendientes, sus archivos y todo lo que un bot hizo para él.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-tasks-v2-light.webp" alt="The Tasks board with columns To do, In progress and In review, each card owned by a bot"><img class="shot-dark" src="/screens/casama-tasks-v2-dark.webp" alt=""><figcaption>The ticket board.</figcaption></figure>

Usa tickets para trabajos sueltos. Usa un proyecto para un trabajo que lleva varios archivos o varias sesiones, como un juego, un sitio o un conjunto de informes.

## El tablero de tickets

Abre **Tareas** en la navegación principal. En tabletas y computadoras tiene una columna por estado; en teléfonos, los tickets son una lista agrupada por estado:

| Columna | Significado |
| --- | --- |
| **Por hacer** | Sin empezar. |
| **En curso** | Alguien, o un bot, está trabajando en él. |
| **En revisión** | Un bot terminó y una persona debe revisar el resultado. |
| **Bloqueado** | Atascado. Una ejecución fallida de un bot termina aquí con un comentario que explica por qué. |
| **Listo** | Terminado. |

Filtra el tablero con **Todo**, **Mías** o **Bots**, por **Prioridad** y por proyecto con el selector de proyectos (**Todos los proyectos** o un proyecto). Para cambiar el estado de un ticket, mantenlo presionado y arrástralo a otra columna; en un teléfono, mantenlo presionado y elige a dónde moverlo.

## Crear un ticket

1. En **Tareas**, toca **Nuevo ticket**.
2. Escribe un **Título** y los **Detalles**.
3. Elige una **Prioridad**: **Urgente**, **Alta**, **Media**, **Baja** o **Sin prioridad**.
4. En **Asignado a**, elige un bot o déjalo **Sin asignar**.
5. Activa **Requiere revisión** si una persona debe revisar el trabajo del bot antes de que cuente como terminado.
6. Toca **Nuevo ticket**.

Los bots también pueden crear, actualizar, comentar y enumerar tickets, así que también puedes pedirle a un bot que “planifique este trabajo en el tablero”.

## Cuando un bot trabaja en un ticket

Asignar un bot, al crear un ticket, al reasignarlo o cuando otro bot lo asigna, inicia una ejecución en el hilo propio del ticket con el bot:

1. El ticket pasa a **En curso**.
2. El bot trabaja en él e informa en los comentarios del ticket.
3. Cuando termina la ejecución, un ticket que sigue abierto pasa a **En revisión** si requiere revisión y, si no, a **Listo**. La respuesta del bot se agrega como comentario.
4. Si la ejecución falla, el ticket pasa a **Bloqueado**, el bot comenta por qué y el propietario del ticket recibe una notificación.

Comentar en el ticket de un bot despierta al bot, así que puedes responder sus preguntas o pedir cambios ahí mismo. Mover tickets entre columnas a mano nunca despierta a un bot.

## La hoja del ticket

Toca un ticket para abrirlo. Desde la hoja puedes:

- cambiar su **Estado**, su **Prioridad** y el bot de **Asignado a**,
- asignártelo con **Yo**,
- activar o desactivar **Requiere revisión**,
- leer y agregar **Comentarios**,
- **Abrir el hilo del bot** para ver la conversación completa,
- **Eliminar ticket**.

## Proyectos

Un proyecto solo necesita un nombre y un bot. Contiene:

| Parte | Dónde lo ves |
| --- | --- |
| **Chat del proyecto** | Un tema con el bot. Lo que el bot hace ahí pertenece al proyecto. |
| **Hecho en este proyecto** | Los sitios, juegos, imágenes, videos, documentos y archivos que el bot hizo para él. También están en la [Biblioteca](/guide/library). |
| **Plan** | Las notas del bot sobre lo que está hecho y lo que sigue. |
| **Pendientes** | Los tickets del tablero que pertenecen al proyecto. |
| **Archivos** | Una carpeta en la computadora del bot para archivos de trabajo, como código. |

Puedes trabajar en un proyecto de dos formas:

- **Juntos, en su chat.** Así empieza todo proyecto nuevo. No pasa nada a menos que lo pidas.
- **Por su cuenta.** El bot redacta un plan para que lo apruebes y luego trabaja en sesiones hasta cumplir el objetivo. Consulta [Dejar que el bot trabaje por su cuenta](#let-the-bot-work-on-it-by-itself).

### Empezar un proyecto

Hay tres formas:

- **Desde un tema.** En un tema, abre el menú **…** del chat y toca **Convertir en proyecto**. El tema se convierte en el chat del proyecto, y lo que el bot ya hizo ahí se archiva en el proyecto. General no puede convertirse en proyecto.
- **Desde la lista.** En **Tareas**, abre el selector de proyectos y toca **Administrar proyectos**, luego **Nuevo proyecto**. Escribe un **Nombre**, elige el **Bot líder** y toca **Crear proyecto**. El proyecto recibe un tema nuevo como chat.
- **Pidiéndoselo al bot.** Pide uno (“empieza un proyecto para esto”), o deja que el bot lo empiece cuando el trabajo claramente lleve varios archivos. En un tema, el tema se convierte en el chat del proyecto. En General, solo lo que el bot hace en esa respuesta se archiva en el proyecto.

Para darle a un proyecto una **Portada** pintada, elige una en **Nuevo proyecto** o en **Portada** en la pantalla del proyecto (**Ninguna** la quita). Aparece en la lista de proyectos, en su tarjeta de la Biblioteca y en la parte superior de la pantalla del proyecto.

### Encontrar un proyecto

- La **Biblioteca** tiene una fila de **Proyectos** arriba, con una tarjeta por proyecto. Toca una tarjeta para abrir el proyecto, o **Ver todo** para ver la lista.
- Un tema que es el chat de un proyecto muestra una etiqueta **Proyecto** arriba, y **Abrir proyecto** en su menú **…**.
- Cualquier cosa de la Biblioteca muestra el proyecto al que pertenece. Tócalo para abrir el proyecto.

Un proyecto no es una carpeta: lo que le pertenece sigue apareciendo en la cuadrícula principal de la Biblioteca. Para ver solo las cosas de un proyecto, abre el proyecto y toca **Ver todo** junto a **Hecho en este proyecto**.

### Mover algo a un proyecto o sacarlo de él

Las cosas se archivan solas: lo que un bot hace en el chat de un proyecto, o mientras trabaja en un proyecto, le pertenece. Para cambiarlo a mano, abre la cosa en la **Biblioteca**, abre su menú **…** y toca **Mover al proyecto**. Elige un proyecto, o **Sin proyecto** para sacarla.

### Archivos y código

El bot guarda los archivos de trabajo de un proyecto en una carpeta de su computadora. **Archivos**, en la pantalla del proyecto, abre esa carpeta. Está vacía hasta que el bot guarda algo ahí.

El código y otros archivos de trabajo se quedan en la computadora. Llegan a la Biblioteca cuando el bot enlaza uno en una respuesta, o guarda la carpeta como un zip con la etiqueta **Origen** (pídeselo si no lo hizo). Guardarla de nuevo crea una versión nueva del mismo elemento. La Biblioteca la guarda el servidor, así que esa copia sobrevive a un reinicio de la computadora. Consulta [Archivos de la computadora del bot](/guide/library#files-from-the-bot-s-computer).

### Terminar un proyecto

En un proyecto en el que trabajan juntos, toca **Marcar como listo**. Toca **Reabrir** para retomarlo.

### Dejar que el bot trabaje por su cuenta

Activa el interruptor **Dejar que Anna trabaje en ello por su cuenta** (lleva el nombre de tu bot) en la pantalla del proyecto o en la hoja **Nuevo proyecto**. Te pide:

1. el **Objetivo**,
2. **Listo cuando**: cómo sabrás que el proyecto está terminado (opcional),
3. un **Presupuesto** en dólares (opcional).

Toca **Empezar a planificar**. El bot redacta un plan en el chat del proyecto: hitos con tickets, quién debería hacer cada uno, qué hitos necesitan tu aprobación y un plan escrito. Recibes una notificación cuando está listo. Hasta que lo apruebes, pedirle al bot que vuelva a planificar reemplaza los tickets propuestos. Nada empieza antes de que lo apruebes.

Desactiva el interruptor para volver a trabajar juntos. No empieza nada más por su cuenta; una sesión que ya está en curso termina. Si lo vuelves a activar más tarde, sigue con el plan que aprobaste.

### Aprobar y seguir el avance

La pantalla del proyecto muestra:

- el estado (**Planificando**, **Activo**, **En pausa**, **Bloqueado**, **Listo** o **Cancelado**) y, si lo hay, el motivo,
- **Aprobar el plan**, mientras un plan te espera,
- **Pausar** o **Reanudar**,
- **Hecho en este proyecto**,
- el **Objetivo** y el gasto frente al **Presupuesto**,
- **Hitos**, con los tickets hechos sobre el total y **Aprobar** donde uno te espera,
- el **Plan**, los **Tickets** y una **Cronología** de cada ejecución,
- **Archivos**,
- **Chat del proyecto**, que abre la conversación con el bot líder.

Toca **Aprobar el plan** para activar el proyecto.

### Cómo avanza un proyecto por su cuenta

Una vez aprobado el plan, Casama revisa cada minuto todos los proyectos activos que trabajan por su cuenta. Cuando no hay nada en curso para uno, hace lo siguiente:

1. **Pausa** el proyecto si llegó a su presupuesto o pasó su fecha límite. Recibes una nota en el chat del proyecto y una notificación.
2. **Cierra los hitos terminados.** Un hito que necesita aprobación espera a que toques **Aprobar**.
3. **Inicia una sesión** con hasta 10 tickets listos del hito actual, primero los de mayor prioridad. En una sesión, el bot líder trabaja en los tickets o los reparte a otros bots, mantiene los estados al día y actualiza el plan.
4. **Cierra.** Cuando todos los tickets están hechos, una última sesión comprueba los criterios de terminado y marca el proyecto como **Listo**. Si no se cumplen los criterios, el proyecto pasa a **Bloqueado** para que decidas.

El bot líder también puede pausar el proyecto y hacerte una pregunta; recibes una notificación y el proyecto muestra **Bloqueado** hasta que respondas en el chat del proyecto y toques **Reanudar**.

Las sesiones son ejecuciones normales, así que se aplican los límites habituales de pasos y tiempo. Cada ejecución del proyecto cuenta para su gasto: sesiones, ejecuciones de tickets, trabajo que un bot delega y tus propios mensajes en el chat del proyecto. El avance se guarda en la base de datos, así que un proyecto sigue donde se quedó después de un reinicio del servidor.

## Quién puede hacer qué

- Un proyecto creado desde la lista lo ve todo el espacio de trabajo.
- Un proyecto que surgió de tu propio chat (creado desde un tema, o iniciado ahí por un bot) lo ven tú y las personas que pueden abrir ese chat.
- Los tickets están en el tablero compartido, así que todo el espacio de trabajo ve los pendientes de un proyecto.
- El propietario del proyecto, los administradores del espacio de trabajo y quienes gestionan el bot líder pueden aprobar el plan, aprobar hitos, pausar, reanudar, terminar el proyecto y activar o desactivar el trabajo por su cuenta.

## Límites

- La app todavía no permite fijar la fecha límite de un proyecto, cambiarle el nombre ni cancelarlo. Las tres cosas están disponibles con la [API](/develop/api) (`PATCH /v1/projects/{id}`), que también cambia el presupuesto y el plan.
- Un proyecto tiene un bot líder, y su chat es con ese bot.
- Las etiquetas y fechas de vencimiento de los tickets existen en la API, pero no se muestran en el tablero.

## Relacionado

- [La Biblioteca](/guide/library)
- [Rutinas](/guide/routines)
- [Bots que trabajan juntos](/guide/bots-together)
- [Uso y presupuestos](/guide/usage)
- [Chats grupales](/guide/group-chats)
- [API](/develop/api)
