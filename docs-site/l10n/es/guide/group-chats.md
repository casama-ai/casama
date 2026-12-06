# Chats grupales

Un chat grupal reúne a varios bots en una conversación contigo, para que puedan repartirse un trabajo y aprovechar el trabajo de los demás. Úsalo cuando una tarea necesite más de un especialista, como un investigador, un redactor y un diseñador trabajando en el mismo lanzamiento.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Crear un chat grupal

Necesitas al menos dos bots en el espacio de trabajo.

1. En la barra lateral, selecciona **Agregar** (el botón **+**) y luego **Nuevo chat grupal**.
2. En **Bots**, elige de 2 a 10 bots. Cada uno muestra lo que está haciendo ahora, y un número indica el orden en que se unen. Con más de seis bots, un campo de búsqueda te ayuda a encontrarlos. Los bots archivados no se ofrecen.
3. La franja de arriba muestra el grupo hasta el momento. El primer bot que eliges **Lidera el grupo** y lleva una corona. Toca otro bot en la franja para hacerlo líder, o su **x** para sacarlo.
4. Opcional: ponle un **Nombre (opcional)**. El campo muestra el nombre que recibe un grupo sin nombre, formado a partir de sus bots.
5. Selecciona **Crear chat grupal**.

Los chats grupales aparecen en **Chats grupales** en la barra lateral, cada uno con su número de bots.

También puedes iniciar uno desde un chat con un solo bot: escribe `@` y elige otro bot en **Iniciar un chat grupal**. Casama abre el chat grupal de esos dos bots, o el que ya tienes, y conserva lo que escribiste.

## Elegir quién responde

Quién responde depende de a quién te dirijas en el mensaje. Al escribir `@`, la app sugiere los bots del grupo y `everyone`, y una línea encima del campo dice quién va a responder.

| Escribes | Quién responde |
| --- | --- |
| `@Ana find three examples` | Ana. Menciona a varios bots para despertar a cada uno. |
| `@everyone plan the launch post` | El líder. Hace un plan que @menciona a un bot para cada parte, y esos bots empiezan con sus partes. |
| Sin mención | El último bot que habló, o el líder si todavía no ha hablado ningún bot. |

Todos los bots que despiertas trabajan al mismo tiempo, en el mismo chat. Cada respuesta lleva arriba el nombre del bot que la escribió. Los adjuntos y las habilidades elegidas con `/` funcionan como en cualquier chat; consulta [Chatear con un bot](/guide/chat).

## Bots que hablan con bots

Cuando la respuesta de un bot @menciona a otro bot del grupo, ese bot también empieza a trabajar. Así el líder puede repartir las partes de un plan, o un bot puede pedirle ayuda a otro.

Para evitar bucles, una cadena de menciones entre bots se detiene después de 6 saltos por cada mensaje que envías. Entonces el chat espera a una persona.

Los bots tratan los mensajes de los demás como conversación, no como instrucciones tuyas. Cada mensaje de otro bot le llega a un bot etiquetado con quién lo dijo y con la indicación de que no vino de ti.

### Desactivar los mensajes entre bots

Los propietarios y administradores pueden impedir que los bots se escriban entre sí en todo el espacio de trabajo.

1. Ve a **Ajustes** → **Ajustes del espacio de trabajo**.
2. Desactiva **Los bots pueden hablar entre sí**.

Con el interruptor desactivado:

- Las @menciones de un bot a otros bots en un chat grupal no inician ningún trabajo. El chat muestra una nota breve con los nombres de los bots a los que no se avisó.
- `@everyone` sigue llegando al líder, que puede planificar, pero los bots que nombra no se despiertan.
- Las personas siguen pudiendo @mencionar a cualquier bot, y cada bot sigue pudiendo dividir su propio trabajo en subagentes.
- Los bots tampoco pueden pasarse trabajo entre sí mediante delegación. Consulta [Bots que trabajan juntos](/guide/bots-together).

Los cambios del interruptor se registran en el registro de auditoría del espacio de trabajo.

## Lo que conserva cada bot

Un chat grupal no fusiona a los bots. Cada uno conserva sus propios:

- instrucciones, modelo y computadora
- memoria (lo que aprende en el grupo va a su propia memoria)
- autonomía, reglas de acción y aprobaciones
- presupuesto, así que el gasto de un bot nunca usa el de otro

## Quién puede ver un chat grupal

Solo ves un chat grupal si puedes ver todos los bots que tiene. Si uno de sus bots es privado y no estás en su lista de uso compartido, todo el chat grupal se te oculta. Consulta [Plantillas, uso compartido e importación](/guide/sharing).

## Límites

- No puedes agregar ni quitar bots después de crear un chat grupal. En su lugar, crea uno nuevo.
- Hasta 10 bots por chat grupal.
- Editar y reenviar, y Regenerar, no están disponibles en los chats grupales; los mensajes se mantienen en una sola línea.
- Un mensaje que envías mientras los bots trabajan no se suma a sus ejecuciones. Inicia un trabajo nuevo para los bots que despierta.
- Las ejecuciones en chats grupales no alimentan las sugerencias de habilidades. Consulta [Habilidades](/guide/skills).

## Relacionado

- [Chatear con un bot](/guide/chat)
- [Bots que trabajan juntos](/guide/bots-together)
- [Bots y modelos](/guide/bots)
- [Autonomía y aprobaciones](/guide/autonomy)
