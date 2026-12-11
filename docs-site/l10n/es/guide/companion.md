# Tu propia computadora

La app de escritorio de Casama para macOS, Windows y Linux puede prestarles tu máquina a los bots que elijas. Pueden ejecutar comandos y editar archivos en las carpetas que compartas, usar un navegador en tu máquina, usar apps de escritorio y llegar a servidores MCP que se ejecutan en tu máquina. Úsala cuando un bot necesite tus archivos locales, tus apps o tus inicios de sesión. El bot también conserva su propia [computadora](/guide/computers) aislada, y la tuya es un segundo lugar donde puede trabajar.

Todo lo que hace un bot en tu máquina se ve en pantalla y se puede detener, y no se permite nada hasta que lo actives.

## Actívala

1. En la app de escritorio, abre **Ajustes → Avanzado → Usar esta computadora para bots**.
2. Toca **Usar esta computadora para bots** para vincular esta máquina con tu cuenta. Aparece con su propio nombre (por ejemplo, **Olivers iMac**), que puedes cambiar.
3. En **Qué pueden hacer los bots**, activa solo las capacidades que quieras (consulta abajo).
4. En **Carpetas compartidas**, toca **Agregar carpeta** y elige cada carpeta a la que pueden llegar los bots.
5. En **Bots permitidos**, marca cada bot que puede usar esta computadora.

El interruptor de arriba activa o desactiva toda la función sin desvincular. Su estado dice **Activado: los bots que permitas pueden usar esta computadora**, **Conectando…**, **No se puede contactar a Casama; reintentando** o **Desactivado**.

Permitir un bot le presta esta computadora. El bot conserva su propia computadora, y esta es un segundo lugar donde también puede trabajar. Al desmarcar el bot, le vuelves a quitar tu computadora. La computadora aparece en tus listas de computadoras como **Este dispositivo**, con su sistema (por ejemplo, `macOS 26.2 · This device`) y lo que los bots pueden usar en ella.

## Dónde trabaja un bot

Para cada bot que permitas, eliges dónde trabaja para ti. Este ajuste se llama **Trabaja en**:

- **Automático** (el valor predeterminado): el bot elige en cada paso. Usa su propia computadora salvo que la tarea necesite la tuya: tus archivos y proyectos locales, tus apps o cosas en las que tienes sesión iniciada en tu computadora. La navegación, la investigación, el trabajo provisional y todo lo que instala se quedan en su propia computadora.
- **Solo la computadora del bot**: no se usa tu computadora en absoluto.
- **Solo mi computadora**: todo ocurre en tu computadora, así que tiene que estar encendida. Los archivos que adjuntas en el chat igual van a la propia computadora del bot, y el bot los lee desde ahí.

Para cambiarlo, abre el panel de la computadora del bot desde su chat. Cuando el bot puede trabajar en tu computadora, una barra arriba del panel muestra la computadora que estás viendo y **Trabaja en**. Tócala para cambiar el panel entre la computadora del bot y la tuya (cada una de tus computadoras muestra si está en línea). La misma lista termina con **Trabaja en**. También puedes cambiarlo en el perfil del bot, en la fila **Tu computadora** dentro de **Computadora**. Cambiar qué computadora muestra el panel solo cambia lo que ves. **Trabaja en** decide dónde trabaja el bot.

### Ver dónde ocurrió un paso

En el chat, un paso hecho en tu computadora lleva una pequeña etiqueta con el nombre de esa computadora. Los pasos en la propia computadora del bot no tienen etiqueta. Una aprobación de algo en tu computadora nombra la computadora en su título, por ejemplo “Ejecutar un comando en MacBook Pro de Oliver”.

### Rutas y copia de archivos

Si un bot indica una ruta que está en el otro lugar, el paso se rechaza y al bot se le dice en qué lugar está la ruta. Luego lo reintenta de la forma correcta. No tienes que hacer nada.

Un bot puede copiar un archivo o una carpeta entre su computadora y la tuya, de hasta 50 MB (y 500 archivos en el caso de una carpeta). Copiar un archivo desde tu computadora es la única forma en que tus archivos salen de tu máquina mediante una herramienta, así que pregunta primero en los bots configurados en **Preguntar antes de actuar**, y en los bots con el ajuste predeterminado una vez que han leído contenido externo (una página web, un correo) en ese chat.

### Cuando tu computadora está apagada

En **Automático**, el bot sigue con su propia computadora y te dice qué tuvo que esperar. Nada aparece como roto. En **Solo mi computadora** recibes el aviso de que tu computadora no tiene conexión. Tu propia computadora nunca usa las horas de computadora de tu plan.

### Mantenla despierta, incluso con la tapa cerrada

Para los bots, una computadora suspendida es una computadora apagada. En **Ajustes → Usar esta computadora para bots → Mantener despierta esta computadora**, elige:

- **Desactivado** (predeterminado): tu computadora se suspende como siempre.
- **Conectada a la corriente**: no se suspende sola mientras esté conectada a la corriente. La pantalla sí puede apagarse. Si cierras la tapa, se suspende igualmente.
- **Tapa cerrada** (laptops): también sigue funcionando con la tapa cerrada mientras esté conectada a la corriente.

Solo funciona mientras **Usar esta computadora** (o un servidor de Casama en esta computadora) esté activado, y solo con corriente eléctrica: si la desconectas, se suspende como de costumbre. Cierra Casama y todo vuelve a la normalidad.

- **Mac:** la primera vez que eliges **Tapa cerrada**, macOS te pide que permitas el asistente de Casama en **Ajustes del Sistema → General → Ítems de inicio de sesión**. El asistente solo desactiva la suspensión mientras Casama está en ejecución, la Mac está conectada a la corriente y no se está calentando de más. La versión de la Mac App Store no puede usar tu Mac para bots, así que no tiene este ajuste.
- **Windows:** Casama cambia los valores de tu plan de energía para cuando está conectada a la corriente (suspender después de, hibernar después de, acción al cerrar la tapa) y restaura tus propios valores cuando termina.
- **Linux:** Casama le pide a systemd que no suspenda el equipo, ni siquiera al cerrar la tapa, mientras Casama esté en ejecución.

Deja una laptop cerrada en un lugar donde se mantenga fresca, no dentro de una mochila.

### Bots que antes estaban en tu computadora

Los bots que se habían movido a tu computadora antes de esta actualización vuelven a estar en su propia computadora, en **Automático**, y siguen permitidos en la tuya. El bot te lo dice una vez en su chat. Los archivos que creó en tu computadora siguen ahí, y los archivos de su propia computadora vuelven a estar accesibles.

### Horas de computadora

Un bot en **Automático** inicia su propia computadora cuando la necesita, y eso usa horas de computadora (el plan Gratis tiene 5 al mes). **Solo mi computadora** lo evita. En un servidor autoalojado sin computadoras en la nube, tu computadora es el único lugar que tiene el bot, así que se comporta como **Solo mi computadora**.

### En la app

Desde cualquiera de tus dispositivos, el panel de la computadora muestra **Conectado** o **Sin conexión** en lugar de activa o dormida. Mientras está conectada, ves una captura de pantalla que se actualiza cada 5 segundos, y **Archivos** para tus carpetas compartidas. Ahí puedes abrir, reproducir y listar archivos tú mismo, sin un bot; para cambiar archivos sigue haciendo falta un bot que hayas permitido. El panel solo ofrece lo que funciona en tu propia computadora, así que no hay vista en vivo, terminal, puntos de restauración ni suspensión. Cuando no tiene conexión, te indica que abras Casama en esa computadora y actives el ajuste.

Para dejar de usarla definitivamente, toca **Dejar de usar esta computadora y desvincularla** al final de la pantalla.

::: tip
La app tiene que estar abierta y en línea para que los bots lleguen a tu computadora. Tu computadora nunca se duerme como lo hace una computadora aislada. Cuando no tiene conexión, un bot en **Automático** sigue con su propia computadora, y un bot en **Solo mi computadora** recibe un error claro.
:::

## Capacidades

Cada capacidad está desactivada hasta que la apruebes.

| Capacidad | Lo que pueden hacer los bots |
| --- | --- |
| **Ejecutar comandos (dentro de carpetas compartidas)** | Ejecutar comandos de shell. La carpeta de trabajo tiene que estar dentro de una carpeta compartida. |
| **Leer y editar archivos en carpetas compartidas** | Leer, escribir y buscar archivos, solo dentro de las carpetas compartidas. |
| **Usar un navegador (el suyo propio, separado del tuyo)** | Manejar una sesión de navegador propia en tu computadora. Nunca toca tus otras sesiones de navegador. Consulta [Navegación](#browsing). |
| **Usar apps de escritorio** | Abrir y manejar apps en tu escritorio. |
| **Herramientas locales (MCP)** | Llamar a los servidores MCP que agregues en esta computadora. |
| **Mensajes (iMessage)** | Solo en Mac. Leer y enviar iMessages para una app de chat de iMessage conectada. |

Las acciones de alto riesgo en tu propia computadora, como eliminar archivos fuera del espacio del bot, piden tu aprobación con **Preguntar antes de actuar** y **Preguntar en acciones arriesgadas**. Se ejecutan sin preguntar cuando el bot está configurado en **Actuar por su cuenta**, cuando tocaste **Permitir siempre** para esa herramienta o cuando el espacio de trabajo tiene activado el [acceso total](/guide/autonomy#full-access).

## Navegación

De forma predeterminada, un bot navega en su propia computadora. Tu propio Chrome (Casama para Chrome) no cambia. El navegador separado en tu computadora, el que está detrás de **Usar un navegador**, solo se usa cuando:

- el bot lo pide por su nombre, por ejemplo para un sitio que bloquea su propia computadora, o
- una página solo la sirve tu computadora (una dirección como `localhost:3000`, o una de tu red doméstica) y el bot ya trabajó en tu computadora en ese chat, por ejemplo después de iniciar ahí un servidor de desarrollo.

Con **Solo mi computadora**, toda la navegación ocurre en ese navegador separado de tu computadora.

## Carpetas compartidas

Los bots solo pueden llegar a las carpetas que compartes. Las rutas de archivos y las carpetas de trabajo se comprueban con ellas, con los enlaces simbólicos resueltos, así que un enlace no puede llevar a un bot fuera de una carpeta compartida. Quita una carpeta con la **x** que tiene al lado.

## La capa en pantalla y Detener

Mientras un bot actúa en tu computadora, una barra se queda encima de tus ventanas: “{bot} está trabajando en esta computadora: {action}”. Toca **Detener** para cancelar de inmediato la ejecución de ese bot. Solo tus propios chats llegan a tu computadora: el chat de un colega con el mismo bot nunca lo hace. El ícono de la bandeja (Windows y Linux) muestra cada bot que está trabajando, con **Detener**, **Permitir** y **Denegar** (consulta [Windows y Linux: la bandeja](/guide/notch#windows-and-linux-the-tray)). En una Mac, lo muestran en su lugar el notch y la barra de menús: consulta [Bots en el notch y la barra de menús](/guide/notch).

## Servidores MCP locales

Los bots pueden usar servidores MCP que se ejecutan en tu máquina, como herramientas para una app de diseño o un agente de código, sin exponerlos a internet. Los tokens y los valores de entorno se quedan en tu computadora.

1. Activa **Herramientas locales (MCP)** en **Qué pueden hacer los bots**.
2. En **Herramientas locales (MCP)**, toca **Agregar un servidor MCP local**.
3. Escribe un **Nombre** y elige cómo llegar al servidor:
   - **Un comando**: el **Comando** que lo inicia, por ejemplo `npx -y @example/mcp-server`. Puedes elegir una **Carpeta de trabajo (opcional)** dentro de una carpeta compartida y agregar valores de **Entorno**, un `KEY=value` por línea.
   - **Una dirección**: una **Dirección** como `http://127.0.0.1:3845/mcp` y luego cómo inicia sesión (consulta abajo).
4. Toca **Agregar un servidor MCP local**.

### Iniciar sesión en una dirección

En **Inicio de sesión**, elige lo que pide el servidor:

- **Ninguno**: no necesita nada.
- **Token**: pega el token. Se envía como `Authorization: Bearer <token>`.
- **Encabezado**: un nombre y un valor de encabezado, como `X-API-Key`.
- **Navegador**: Casama abre tu navegador para que inicies sesión y lo apruebes, como funcionan T3 Code y muchos servidores alojados. Casama renueva el inicio de sesión por su cuenta. Si se vence, la fila dice **Requiere inicio de sesión** y un bot que intenta usar el servidor muestra una tarjeta en el chat. Toca **Iniciar sesión** en la fila, o en la tarjeta en esta computadora.

Los tokens, los valores de encabezado y los inicios de sesión se quedan en el almacenamiento seguro de la app en esta computadora. Tu espacio de trabajo solo sabe qué tipo de inicio de sesión usa un servidor.

### Direcciones en tu red

Una dirección en esta computadora (`127.0.0.1`, `localhost`, `::1`) funciona tal cual. También puedes agregar un servidor en otro lugar de tu red, como `http://192.168.1.20:8080/mcp`, o una dirección `https` en cualquier lugar. El formulario te avisa primero: los bots que pueden usar esta computadora podrán llegar a ese servidor a través de ella. El `http` simple solo se acepta para direcciones de la red local.

Los servidores que solo hablan el transporte HTTP+SSE más antiguo (a menudo con una dirección que termina en `/sse`) también funcionan.

### Agregar desde otras apps

Toca el ícono de descarga (**Agregar desde otras apps**) junto a **Agregar** para encontrar los servidores que ya configuraste en T3 Code, Claude Code, Claude Desktop, Cursor, VS Code, Codex o Windsurf. Elige los que quieras agregar. Si esos ajustes solo hacen referencia a un valor, como `${GITHUB_TOKEN}`, y no está configurado, escríbelo. Los servidores en internet no se eligen de forma predeterminada: suelen funcionar mejor como conexión del espacio de trabajo. T3 Code se agrega con inicio de sesión en el navegador y, si su dirección cambia, Casama la sigue.

### Preguntas de un servidor

Algunos servidores te preguntan algo en medio de una tarea, como en qué entorno desplegar. La pregunta aparece como una tarjeta en el chat con el formulario del servidor. Responde con **Enviar** o elige **Rechazar**. La llamada del bot espera hasta 10 minutos; después de eso, o si la ejecución se detiene, la pregunta se cierra. Solo la persona que inició el chat o un administrador del espacio de trabajo puede responder. Tu respuesta va al servidor y no se guarda. Esto también funciona con las conexiones MCP alojadas.

Cómo funciona:

- Un servidor basado en un comando se inicia la primera vez que un bot lo usa y se detiene tras 10 minutos de inactividad.
- Los servidores nuevos se asignan a los bots que permite esta computadora. Solo tú puedes asignarlos a otros bots.
- Funcionan igual sin importar en qué computadora esté configurado para trabajar un bot.
- El comando es visible para tu espacio de trabajo. Los valores de entorno se guardan en el almacenamiento seguro de la app y nunca salen de tu máquina.
- Una llamada puede durar hasta 30 minutos de forma predeterminada y sigue activa mientras el servidor informe progreso. El progreso aparece en el historial del bot, y cancelar la ejecución cancela la llamada.
- Si tu computadora no tiene conexión, el bot recibe un error claro y el servidor sigue conectado para la próxima vez.
- Los bots pueden usar servidores MCP locales desde cualquier dispositivo, incluidos los teléfonos y la web, mientras esta computadora esté en línea. Agregar uno solo funciona en la app de escritorio.

Para los servidores MCP alojados y para conectar apps de IA a Casama, consulta [MCP](/guide/mcp).

## Agentes de código

La sección **Agentes de código** muestra los agentes de código que la app encuentra en esta computadora: Claude Code (`claude`), Codex (`codex`), el agente de línea de comandos de Cursor (`cursor-agent`), Pi (`pi`), T3 Code (`t3`), Kimi Code (`kimi`) y cualquier otro de la lista de Casama, que viene del servidor, así que los agentes nuevos aparecen sin actualizar la app. Los bots pueden pasarles tareas de programación, y se ejecutan con tus propios inicios de sesión en tus carpetas compartidas.

Los agentes de código se ejecutan como comandos, así que necesitan **Ejecutar comandos** activado. Si está desactivado, toca **Activar** en esta sección. Un agente con **Permitir** al lado todavía no se ha ejecutado en esta computadora: tócalo una vez y los bots podrán pasarle tareas.

**Agregar el tuyo** agrega un agente que Casama no tiene en la lista: un nombre, el comando con `{task}`, cómo leer su respuesta y un límite de tiempo, con un botón **Probar** que le pide responder “pong”. Tus propios agentes muestran la etiqueta **Tuyo**, se ejecutan solo en esta computadora y solo para ti, y nadie más en el espacio de trabajo puede verlos ni cambiarlos. Consulta [Agentes de código](/guide/coding-agents).

## Contexto del escritorio en Pregunta rápida

Presiona Cmd+Shift+K en macOS o Ctrl+Shift+K en Windows y Linux para abrir **Pregunta rápida** desde cualquier lugar. Justo antes de que la ventana de Casama pase al frente, la app lee lo que estabas mirando:

- la app y el título de la ventana al frente,
- el texto que tenías seleccionado (**Texto seleccionado**),
- el título y la dirección de la pestaña actual del navegador.

Cada parte aparece como un chip que puedes desactivar antes de enviar. Las partes que conservas se agregan después de tu mensaje. Toca **Agregar una captura de pantalla** para incluir una imagen de tu pantalla; la ventana de Casama se aparta mientras se toma, y la imagen se sube a la computadora del bot como un adjunto del chat.

El contexto solo se lee cuando presionas el atajo y se usa una vez. Si faltan herramientas o permisos, hay menos contexto, pero no un error.

| Plataforma | De dónde lee |
| --- | --- |
| macOS | System Events para la app y la ventana, la selección de Accesibilidad, y Chrome, Arc, Brave, Edge, Vivaldi, Opera o Safari para la pestaña |
| Windows | La ventana en primer plano, y UI Automation para la selección |
| Linux | `xdotool` y la selección primaria |

En macOS, la selección y el título de la ventana necesitan el permiso de Accesibilidad, la pestaña del navegador necesita permiso para controlar el navegador (Automatización) y las capturas de pantalla necesitan el permiso de Grabación de pantalla.

## Activar permisos

Cuando un bot necesita un permiso que no has activado, como Accesibilidad o Grabación de pantalla en una Mac, muestra una tarjeta en el chat con un botón para cada uno. Toca un botón y Casama muestra el aviso del sistema, o abre la página exacta de Configuración del Sistema con el interruptor. Siempre eres tú quien activa el interruptor; nada puede activar un permiso por ti. Cada fila cambia a Activado en cuanto la computadora detecta el cambio. Grabación de pantalla se aplica después de reiniciar Casama, así que su fila ofrece un botón Reiniciar. Cuando todo está activado, Continuar le dice al bot que siga.

La tarjeta funciona desde cualquiera de tus dispositivos: tócala en tu teléfono y la página se abre en tu Mac. Ahora no hace que ese bot deje de pedir el mismo permiso en esa computadora durante un día. Puedes ver y cambiar todos los permisos del dispositivo en el que estás en Ajustes → Permisos.

## Buscar archivos en tu computadora

Cuando un bot trabaja en tu computadora, puede buscar archivos, solo dentro de tus carpetas compartidas. Usa Spotlight en macOS, el índice de Windows Search en Windows y `locate` (o `find`) en Linux. Los resultados se vuelven a filtrar por tus carpetas compartidas en el servidor antes de que el bot los vea.

## Carpetas observadas y actividad

Hay dos funciones relacionadas en **Ajustes → Avanzado → Conexiones del dispositivo**:

- **Carpetas observadas**: un archivo nuevo en una carpeta que elijas puede iniciar una rutina, como “archivar los PDF nuevos de Descargas”. La app espera a que el archivo deje de crecer y omite las descargas parciales y los archivos ocultos. Solo se comparten los nombres de la carpeta y del archivo. Consulta [Rutinas](/guide/routines#device-triggers).
- **Actividad en la computadora** (desactivada de forma predeterminada): un resumen por hora de qué apps usaste y durante cuánto tiempo, para los resúmenes de fin de día y el registro de tiempo. Nunca incluye selecciones, capturas de pantalla ni pulsaciones de teclas. Consulta [Dispositivos](/guide/devices).

## iMessage

iMessage no tiene API para bots, así que tu propia Mac hace el trabajo.

1. En tu Mac, en **Ajustes → Avanzado → Usar esta computadora para bots**, activa **Mensajes (iMessage)**.
2. Dale a Casama acceso total al disco en la Configuración del Sistema de macOS, para que pueda leer tu historial de Mensajes.
3. Conecta una app de chat de iMessage en el bot. Consulta [Apps de chat](/guide/chat-apps).

Casama busca mensajes nuevos cada minuto a través de tu Mac y envía las respuestas con AppleScript. La primera comprobación solo registra desde dónde empezar, así que nunca se responden mensajes viejos. Solo el propietario de la Mac puede conectarla, y solo para un bot permitido en esa Mac.

## Límites

- Tu propia computadora no tiene vista en vivo, terminal, puntos de control ni suspensión. Para eso hace falta una computadora aislada.
- iMessage es solo texto (sin adjuntos ni imágenes), y no se admiten los chats grupales.
- Los agentes de código y los servidores MCP locales necesitan la app de escritorio abierta y en línea. Con **Solo la computadora del bot**, tampoco se usan los agentes de código de tu computadora.
- En una Mac, esto necesita la app de [casama.ai/download](https://casama.ai/download). La versión de la Mac App Store se ejecuta en el sandbox de Apple, que no permite ejecutar comandos ni iniciar un navegador fuera de la app, así que no puede prestarles tu Mac a los bots. Consulta [qué app para Mac conseguir](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- Todavía no: la pestaña del navegador de Windows en el contexto de Pregunta rápida, ni Calendario y Recordatorios de macOS.

## Relacionado

- [Computadoras](/guide/computers)
- [Agentes de código](/guide/coding-agents)
- [MCP](/guide/mcp)
- [Apps de chat](/guide/chat-apps)
- [Dispositivos](/guide/devices)
