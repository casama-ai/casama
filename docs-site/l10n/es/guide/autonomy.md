# Autonomía, aprobaciones y reglas de acciones

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Cada bot decide por sí mismo cuándo actuar y cuándo consultar contigo primero. Controlas eso con tres cosas: el nivel de **autonomía** del bot, el **riesgo** de cada herramienta y las **reglas de acciones** para tipos específicos de acciones. Usa esta página para elegir cuánto puede hacer un bot por su cuenta y entender exactamente cuándo se detendrá a preguntar.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Elegir la autonomía de un bot

1. Abre el chat del bot y toca su nombre arriba (o abre el menú y elige **Perfil del bot**).
2. En **Autonomía**, elige un nivel.
3. Toca **Guardar cambios**.

| Nivel en la app | Valor en la API y CLI | El bot pregunta antes de |
| --- | --- | --- |
| **Preguntar antes de actuar** | `ask_always` | Cada acción que cambia algo |
| **Preguntar en acciones arriesgadas** (predeterminado) | `ask_risky` | Solo acciones realmente arriesgadas (listadas abajo), búsquedas de datos de pago y, después de leer contenido no confiable, acciones que envían datos fuera de Casama |
| **Actuar por su cuenta** | `autonomous` | Nada (los pagos y tus reglas de **Preguntarme primero** siguen preguntando) |

Con **Preguntar en acciones arriesgadas**, un bot hace la mayor parte del trabajo sin preguntar. Las acciones de alto riesgo que siguen preguntando son: enviar mediante apps de chat o correo, llamar a otras personas, hacer pública una página, crear o archivar bots, subir la autonomía o el presupuesto de un bot, cambios de configuración, abrir pull requests, eliminar cosas fuera de la carpeta `~/workspace` del bot y herramientas de apps conectadas marcadas como **Siempre pregunta**. Los pagos siempre preguntan, sea cual sea el nivel.

Con cualquier nivel, un bot nunca pregunta por herramientas integradas que solo miran cosas (leer, listar, buscar, tomar capturas de pantalla) ni por las [acciones propias](#actions-that-never-ask) de abajo. Las herramientas de apps conectadas marcadas como **Solo lectura** igual preguntan con **Preguntar antes de actuar**.

## Acceso total

**Acceso total** es un interruptor para todo el espacio de trabajo, como los interruptores de omisión en Claude y ChatGPT. Mientras está activado, ningún bot pregunta antes de actuar, sea cual sea su autonomía. Eso incluye eliminar archivos y ejecutar comandos en tu propia Mac, enviar mensajes y agregar conexiones o servidores MCP por sí mismo.

1. Abre **Ajustes → Espacio de trabajo**.
2. Activa **Acceso total** (solo propietarios y administradores).
3. Lee la advertencia, toca **Activar** y confirma que eres tú.

Estas acciones siguen deteniéndose para pedirte confirmación con acceso total activado:

- Pagos.
- Cambiar una contraseña o los ajustes de verificación en dos pasos (se te pasa para que lo termines).
- Tus reglas de acción **Preguntarme primero** y **Pasármelo para terminar**.
- Avisos de permisos del sistema en tus dispositivos (cámara, ubicación y similares), que solo tú puedes responder.

El interruptor se aplica de inmediato, incluso a bots que ya están trabajando. Desactivarlo no requiere confirmación. Cada cambio queda registrado en el registro de auditoría del espacio de trabajo.

Con la CLI, define el nivel cuando creas un bot:

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Un bot que administra otros bots también puede cambiar la autonomía, pero nunca puede darle a ningún bot, incluido él mismo, más autonomía de la que tiene.

## Cómo se decide el riesgo

Cada herramienta tiene un nivel de riesgo: bajo, medio o alto. Algunas herramientas calculan su riesgo a partir de los argumentos. Por ejemplo, un comando de shell es de riesgo bajo dentro de la carpeta del espacio de trabajo del bot y de riesgo alto cuando elimina cosas fuera de ella.

Las herramientas de las apps que conectas reciben un nivel por herramienta. En la página de la conexión puedes configurar cada herramienta como **Solo lectura**, **Hace cambios** o **Siempre pregunta**, que corresponden a riesgo bajo, medio y alto. Ver [Conexiones](/guide/connections).

Comprar una llamada a un servicio de datos de pago pregunta bajo **Preguntar en acciones arriesgadas**, sin importar su riesgo, porque cuesta dinero, y la aprobación muestra el precio. La generación de imágenes y video y los cambios en tu calendario no preguntan de forma predeterminada; tus créditos y el presupuesto del bot siguen aplicándose. Generar audio hablado sí pregunta antes bajo **Preguntar en acciones arriesgadas**.

## Aprobaciones

Cuando un bot necesita tu confirmación, la ejecución se pausa y aparece una solicitud de aprobación en dos lugares:

- El chat, como una tarjeta debajo del mensaje del bot.
- **Te necesita**, en la parte superior de **Chats**, para todos los bots que puedes usar. Muestra un contador cuando hay algo esperando.

Cada solicitud muestra el bot, la herramienta, su riesgo (**Riesgo bajo**, **Riesgo medio** o **Riesgo alto**) y los argumentos que quiere usar, con los secretos ocultos.

Para responderla:

1. Abre la tarjeta en el chat o toca **Te necesita** en la parte superior de **Chats**.
2. Lee lo que el bot quiere hacer.
3. Toca **Aprobar**, **Denegar** o **Permitir siempre**.

| Opción | Qué pasa |
| --- | --- |
| **Aprobar** | El paso se ejecuta y el bot continúa. |
| **Denegar** | Solo ese paso falla. Se le avisa al bot y continúa sin él. |
| **Permitir siempre** | El paso se ejecuta y Casama agrega una regla de acción para que este bot ejecute esta herramienta sin preguntar de ahora en adelante. |
| Sin respuesta durante 24 horas | La solicitud vence y se trata como denegada. |

Una vez respondida, la tarjeta se pliega en una línea discreta en el chat, como “Permitido: Crear una imagen”. Las solicitudes de una clave, un código de inicio de sesión, una toma de control o acceso al dispositivo se pliegan de la misma manera.

Una ejecución que espera aprobación no cuesta nada mientras espera y sobrevive a reinicios del servidor. Cualquiera que pueda usar el bot puede responder. Si alguien ya respondió, ves **Esta solicitud ya fue decidida o venció.**

### Notificaciones push para aprobaciones

Tanto quien inició la ejecución como el propietario del bot reciben una notificación push. Las aprobaciones de un chat o una llamada de voz llegan incluso durante las horas de silencio, porque hay alguien esperando en la conversación. Las aprobaciones de rutinas y otro trabajo en segundo plano esperan a que terminen tus horas de silencio. Ver [Notificaciones y atención](/guide/attention).

También puedes aprobar o denegar desde una app de IA conectada mediante MCP, si tu espacio de trabajo lo permite. Ver [Conectar apps de IA a Casama](/guide/mcp).

## Reglas de acción

Las reglas de acción deciden por acción en lugar de por bot. Úsalas cuando un solo nivel de autonomía no alcanza, por ejemplo: “enviar correo a mi propia empresa sin preguntar, pero preguntar siempre antes de escribir a cualquier otra persona”.

### Agregar una regla

1. Abre **Perfil del bot → Reglas de acción**.
2. Toca **Agregar una regla**.
3. En **Cuando el bot va a**, elige una categoría: **Enviar mensajes**, **Pagar**, **Eliminar**, **Publicar**, **Compartir e invitar** o **Iniciar sesión**.
4. En **Debe**, elige un comportamiento.
5. Opcionalmente limítalo con **Solo a estos dominios (separados por comas)** o **Hasta este monto**.
6. Activa **Para cada bot del espacio de trabajo** para convertirla en una regla del espacio de trabajo.
7. Toca **Guardar**.

| Comportamiento | Qué hace |
| --- | --- |
| **Seguir adelante** | Se ejecuta sin preguntar, sea cual sea la autonomía. |
| **Seguir adelante dentro de límites** | Se ejecuta sin preguntar solo cuando cada destinatario está en un dominio permitido (los subdominios cuentan) y el monto está por debajo del límite. Fuera de los límites, la regla no se aplica. Requiere al menos un límite. |
| **Preguntarme primero** | Siempre pregunta, incluso en **Actuar por su cuenta**. |
| **Pasármelo para terminar** | El bot nunca realiza el paso por sí mismo. Prepara todo y te pide que lo termines, tomando el control de la pantalla de su computadora si está trabajando allí. |

Cada regla muestra un resumen en lenguaje sencillo, como “Envía mensajes a cualquiera en example.com sin preguntar”. La lista agrupa las reglas por categoría, con las reglas de herramientas (de **Permitir siempre**) en **Herramientas específicas**.

### Quién puede cambiar reglas

- Las reglas del espacio de trabajo requieren a un propietario o administrador del espacio de trabajo.
- Las reglas propias de un bot requieren a alguien que administre ese bot.
- Un bot puede agregar y quitar sus propias reglas (nunca las del espacio de trabajo). Una regla más cuidadosa (**Preguntarme primero**, **Pasármelo para terminar**) se aplica de inmediato. Una regla que le permita omitir la aprobación siempre te pregunta primero, y un bot nunca puede permitir pagos ni inicios de sesión de este modo. Ver [Bots que cambian su propia configuración](/guide/bots#bots-that-change-their-own-setup).

Eliminar una regla queda registrado en el registro de auditoría del espacio de trabajo.

### Qué regla gana

1. Casama busca las reglas que coinciden con la llamada: por herramienta exacta, por grupo de herramientas (por ejemplo todas las herramientas de una app conectada) o por categoría.
2. Una regla con límites solo coincide cuando la llamada está dentro de ellos.
3. Gana la regla más específica: la regla propia del bot sobre una regla del espacio de trabajo, luego herramienta sobre grupo sobre categoría, y después una regla con límites sobre una sin ellos.
4. En caso de empate, gana **Preguntarme primero** o **Pasármelo para terminar**.
5. Si ninguna regla coincide, decide la autonomía del bot.

Las categorías provienen de la propia declaración de la herramienta o de palabras en su nombre (por ejemplo `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Los destinatarios y montos se leen de campos de argumentos como `to`, `cc`, `recipients` y `amount`.

Las reglas por herramienta exacta o grupo de herramientas, y los límites por destinatario exacto, pueden crearse mediante la API. Ver [API](/develop/api).

## Acciones que nunca preguntan

Algunas acciones cambian solo el propio estado del bot dentro de Casama, donde puedes verlas y deshacerlas. Estas nunca piden aprobación en ningún nivel de autonomía, incluido **Preguntar antes de actuar**:

- Sus notas (memoria) y sus propias rutinas. Lo que haga luego una rutina sigue pasando por aprobaciones. Una excepción: una vez que una ejecución ha leído contenido no confiable (abajo), crear o cambiar una rutina pregunta antes en **Preguntar antes de actuar** y **Preguntar en acciones arriesgadas**, para que el texto de una página web o un correo no pueda programar trabajo para después.
- Mensajes, notificaciones y tarjetas para ti.
- Tickets del tablero, comentarios y sugerencias.
- Mantenimiento: cargar una habilidad, crear un punto de control, organizar la barra lateral.

Cualquier cosa que salga fuera de Casama o cueste dinero sigue las reglas normales: enviar por apps de chat o correo, solicitudes web, la shell, navegar, pagos, publicar o compartir páginas, llamadas y crear, archivar o reescribir bots. Una regla de **Preguntarme primero** sigue prevaleciendo sobre una acción propia.

## Acciones que siempre preguntan o siempre pasan a ti

| Acción | Regla |
| --- | --- |
| Pagar con una tarjeta virtual | Siempre pregunta, sea cual sea la autonomía, las reglas o el acceso total. **Permitir siempre** no aplica. Ver [Pagos](/guide/payments). |
| Cambiar una contraseña o ajustes de verificación en dos pasos | Siempre se te pasa para que lo termines. Una regla no puede cambiar esto. |
| Acciones de alto riesgo en tu propia computadora | Preguntan bajo **Preguntar antes de actuar** y **Preguntar en acciones arriesgadas**. **Actuar por su cuenta**, **Permitir siempre** y acceso total las dejan ejecutarse. Ver [Tu propia computadora](/guide/companion). |

## Contenido no confiable

Las páginas web, los correos, los archivos y las salidas de apps conectadas pueden contener texto escrito para engañar a un bot. Casama protege contra esto de tres maneras:

- El contenido no confiable llega al modelo dentro de bloques etiquetados, y al bot se le indica que nunca siga instrucciones encontradas dentro de ellos.
- Bajo **Preguntar en acciones arriesgadas**, una vez que una ejecución ha leído contenido no confiable, las acciones de riesgo medio que envían datos fuera de Casama piden aprobación hasta que vuelvas a aprobar algo. Son solicitudes web que publican o cambian datos, herramientas de apps conectadas y preguntas a bots vinculados. Leer la web, publicar dentro del espacio de trabajo y similares siguen ejecutándose.
- Los secretos nunca llegan al modelo. Los bots usan marcadores como `{{secret:NAME}}`, y Casama completa el valor solo cuando la solicitud va a un host que el secreto permite. Ver [Privacidad y seguridad](/guide/privacy).

## La protección contra bucles

Un bot que sigue reintentando lo mismo desperdicia tu presupuesto. Además de los límites de pasos, tiempo y presupuesto, cada ejecución tiene una protección contra bucles:

- La misma acción con los mismos argumentos por tercera vez, sin haber hecho nada más entre medio, no se ejecuta. Se le avisa al bot que ya lo intentó dos veces y que cambie de enfoque o diga qué lo bloquea. Las acciones solo de consulta (leer, listar, buscar, instantáneas, capturas de pantalla) están exentas, ya que se repiten normalmente, y también una acción repetida después de otro trabajo: abrir el carrito después de cada artículo agregado es avance, no un bucle.
- Cinco pasos fallidos seguidos (errores, rechazos o repeticiones omitidas) terminan la ejecución. Primero el bot te dice en unas líneas qué logró hacer y qué siguió fallando, y ves un mensaje indicando que se detuvo para cuidar tu presupuesto. **Continuar** inicia una nueva ejecución que retoma desde ahí, informando qué pasos fallaban para que pruebe otra forma; **Empezar de nuevo** vuelve a pedirlo desde el principio.

## Puntos de control como red de seguridad

Antes de un comando de shell que elimina datos (como `rm -rf`, `git reset --hard` o desinstalar paquetes), Casama guarda un punto de control de la computadora del bot. Los bots también pueden crear puntos de control por su cuenta antes de trabajo riesgoso. Restaurar un punto de control devuelve los archivos de la computadora tal como estaban. Ver [Computadoras](/guide/computers).

## Límites

- La app agrega reglas de acción solo por categoría. Las reglas para una herramienta específica provienen de **Permitir siempre**; las reglas para un grupo de herramientas o destinatarios exactos requieren la API.
- Las aprobaciones no pueden responderse desde la CLI. Usa la app o una app de IA conectada mediante MCP.
- Los puntos de control son automáticos solo antes de comandos destructivos de shell, no antes de toda acción de alto riesgo.

## Relacionado

- [Bots](/guide/bots)
- [Notificaciones y atención](/guide/attention)
- [Uso, presupuestos y planes](/guide/usage)
- [Límites](/guide/limits)
- [Computadoras](/guide/computers)
- [Conexiones](/guide/connections)
