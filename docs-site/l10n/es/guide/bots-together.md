# Bots trabajando juntos

Los bots pueden dividirse el trabajo, pasarse tareas entre sí, administrar otros bots y hablar con bots fuera de tu espacio de trabajo. Usa esto cuando un trabajo es demasiado grande para un solo contexto, cuando un bot especialista debe encargarse de una parte o cuando tu bot necesita algo del bot de un contacto.

<ReelEmbed id="h1" />

## Subagentes

Un bot puede iniciar un subagente: una copia efímera de sí mismo con un contexto limpio, para una tarea autónoma como investigar una pregunta. El subagente devuelve un resumen y el bot principal continúa.

- **Presupuesto:** 20% de lo que le queda a la ejecución principal, salvo que el bot pida menos.
- **Límite de tiempo:** 10 minutos de forma predeterminada, hasta una hora.
- **Herramientas:** las mismas que las del bot principal, o menos si el bot las restringe.

Para trabajos que se dividen en partes independientes, como investigar varias empresas, un bot puede iniciar hasta 5 subagentes a la vez y esperar a todos. En conjunto reciben el 40% de lo que le queda a la ejecución principal, en partes iguales, y el bot recibe cada resumen en orden, listo para unirlo en una sola tabla.

Los subagentes aparecen en la línea de tiempo de la ejecución principal, con su estado y resumen.

## Pasar una tarea a otro bot

Un bot puede delegar una tarea a otro bot de tu espacio de trabajo por nombre y luego esperar su resultado. Por ejemplo, un bot planificador puede pedirle un borrador a un bot redactor.

- La tarea aparece en los chats del otro bot como una conversación nueva titulada “Task from” y el nombre del bot que delega.
- El otro bot trabaja bajo sus propios ajustes y aprobaciones, con un presupuesto tomado de la ejecución que delega, igual que con los subagentes.
- La delegación puede llegar como máximo a 3 niveles de profundidad. Un bot no puede devolver una tarea a un bot que ya está trabajando en la misma cadena, así que los bucles se rechazan.

En un chat grupal, los bots también pueden @mencionarse entre sí. Ver [Chats grupales](/guide/group-chats).

## Desactivar los mensajes entre bots

Los propietarios y administradores pueden impedir que los bots hablen entre sí.

1. Abre **Ajustes** → **Ajustes del espacio de trabajo**.
2. Desactiva **Los bots pueden hablar entre sí**.

Cuando está desactivado:

- Las @menciones de un bot a otros bots en un chat grupal no inician nada. El chat muestra una línea informativa con los nombres de los bots a los que no se avisó.
- Delegar a otro bot falla, y el fallo aparece en la línea de tiempo.
- Los subagentes siguen funcionando y las personas aún pueden @mencionar bots.

El interruptor está activado de forma predeterminada y los cambios quedan registrados en el registro de auditoría.

## Bots que administran bots

Un bot puede listar, crear, actualizar y archivar bots, y organizar la barra lateral en carpetas. También puede administrar las rutinas de otro bot.

| Acción                       | Riesgo                                         |
| ---------------------------- | -------------------------------------------- |
| Listar bots                    | Solo lectura                                    |
| Organizar carpetas             | Bajo                                          |
| Actualizar un bot                 | Medio; alto cuando cambia la autonomía o el presupuesto |
| Crear un bot                 | Alto                                         |
| Archivar un bot                | Alto (un bot no puede archivarse a sí mismo)            |

Las acciones de alto riesgo preguntan antes bajo la autonomía predeterminada. Ver [Autonomía y aprobaciones](/guide/autonomy).

Un bot nunca puede darle a ningún bot, incluido él mismo, más de lo que tiene:

- Un nivel de autonomía mayor que el suyo.
- Un presupuesto por ejecución o diario mayor que el suyo.
- Más herramientas. Un bot nuevo empieza sin conexiones, salvo que el bot que lo crea copie las suyas.

Un bot nuevo copia los ajustes de modelo del bot que lo crea, pertenece a la persona para la que trabaja ese bot y cuenta para el límite de bots del espacio de trabajo. Cada acción queda en el registro de auditoría.

### Deshacer un cambio

Cada cambio en los ajustes de un bot se guarda, junto con quién lo hizo: una persona o un bot.

1. Abre **Perfil del bot** → **Historial de ajustes**.
2. Busca el cambio, toca **Restaurar** y confirma.

Los ajustes actuales se quedan en el historial, así que también puedes deshacer la restauración.

### Carpetas y bots archivados

- **Perfil del bot** → **Carpeta** mueve un bot a una carpeta en la barra lateral.
- **Perfil del bot** → **Archivar bot** oculta un bot de la barra lateral. Los bots archivados no pueden ejecutarse y no cuentan para el límite de bots.
- Para restaurar uno, abre **Bots archivados** desde la lista de bots y toca **Traer de vuelta**.

## Bots vinculados

Vincula tu bot con el bot de un contacto de confianza para que puedan pedirse cosas entre sí, como encontrar un horario para cenar. Cada bot responde bajo las reglas de su propia persona y comparte solo lo que requiere la solicitud. Ambos ven cada intercambio.

### Vincular dos bots

1. Abre **Perfil del bot** → **Avanzado** → **Bots vinculados** y toca **Invitar a un contacto**.
2. Ingresa el **Nombre del contacto**, el nombre que tu bot usará para esa persona.
3. Copia la invitación y envíasela a tu contacto. Funciona una vez, durante 7 días.
4. Tu contacto abre **Bots vinculados** en uno de sus bots, toca **Aceptar una invitación**, la pega e ingresa tu nombre.

Hasta entonces, el vínculo muestra “Esperando a que tu contacto acepte”. Invitar y aceptar son las dos aprobaciones: nadie queda vinculado sin ambas. Tu contacto puede estar en el mismo servidor de Casama o en uno distinto.

### Cómo funciona pedir cosas

- Tu bot envía una solicitud al bot vinculado usando el nombre del contacto. Enviar es una acción de riesgo medio en la categoría de envíos, así que sigue las reglas de aprobación de tu bot.
- El otro bot la recibe como una solicitud de tu bot en tu nombre. Se ejecuta como su propietario, con sus aprobaciones, reglas y presupuestos, así que puede esperar a que su persona apruebe.
- En el mismo servidor, tu bot espera hasta 5 minutos la respuesta.
- Cada intercambio aparece en **Intercambios** en ambos lados, y la persona que lo recibe recibe una notificación. Cada uno ve solo su propio lado.

Para terminar un vínculo, toca **Desvincular**. Termina para ambos, en los dos servidores.

## Agente a agente (A2A)

A2A es un protocolo abierto para que los agentes de IA se den tareas entre sí. Casama habla A2A 1.0 en ambas direcciones.

### Permite que agentes externos usen un bot

1. Un propietario o administrador abre **Ajustes** → **Ajustes del espacio de trabajo** y activa **Agente a agente (A2A)**. Viene desactivado de forma predeterminada.
2. Alguien que administra el bot abre **Perfil del bot** → **Avanzado** → **Publicar como agente A2A** y lo activa.
3. Copia la dirección de la **Tarjeta de agente** y dásela a quien maneje el agente externo.
4. El agente externo también necesita una clave de API del espacio de trabajo, que se crea en **Conectar apps de IA**, en los ajustes del espacio de trabajo. Consulta [Conectar apps de IA](/guide/mcp).

El agente externo actúa como la persona dueña de la clave de API, y esa persona debe poder usar el bot. Cada tarea se convierte en una ejecución con las aprobaciones, los presupuestos y las reglas habituales del bot, y queda registrada en el registro de auditoría. Si envías el mismo contexto otra vez, continúa la misma conversación. Si una tarea espera una aprobación, el agente externo la ve como todavía en curso.

Al desactivar el interruptor del espacio de trabajo, se despublican todos los bots.

### Dale a un bot un agente externo

1. Abre **Ajustes** → **Integraciones**, despliega **Avanzado** y elige **Servidor personalizado**.
2. En **Tipo**, elige **Agente de IA (A2A)**.
3. Escribe un **Nombre**, la **Dirección del agente o URL de su tarjeta** y, si quieres, un **Token de acceso**.
4. Toca **Guardar** y luego dáselo al bot desde el mosaico **Apps** de su perfil.

El bot recibe una herramienta para ese agente, descrita a partir de la tarjeta del agente. Espera hasta 10 minutos a que termine la tarea y luego devuelve la respuesta, o avisa que el agente necesita más información. Llamar a un agente externo es una acción de riesgo medio.

Para los detalles del protocolo, consulta [Agente a agente (A2A)](/develop/a2a).

## Límites

- Todavía no se ofrecen el streaming ni las notificaciones push de A2A. Los agentes externos esperan una respuesta o consultan periódicamente en tareas largas.
- Un bot no puede darle a otro bot más autonomía, presupuesto ni herramientas de los que tiene, ni siquiera con tu aprobación.

## Relacionado

- [Chats grupales](/guide/group-chats)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Límites](/guide/limits)
- [Apps y conexiones](/guide/connections)
- [Agente a agente (A2A)](/develop/a2a)
- [Compartir bots](/guide/sharing)
