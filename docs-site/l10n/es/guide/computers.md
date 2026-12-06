# Computadoras

<img class="doc-art" src="/art/computers.webp" srcset="/art/computers-800.webp 800w, /art/computers.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A row of small lit cabins along a lane at twilight, each its own little workshop.">

Cada bot trabaja en su propia computadora Linux aislada: una shell, una carpeta personal que se conserva entre chats, un navegador que mantiene las sesiones iniciadas y, en las computadoras con escritorio, una pantalla que puedes ver y controlar. Usa esta página para entender qué hay en una computadora, cómo se duerme y se despierta, y cómo intervenir cuando un bot necesita una mano.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-computer-v2-light.webp" alt="Anna's chat beside her own computer, with the live screen and a Take Control button"><img class="shot-dark" src="/screens/casama-computer-v2-dark.webp" alt=""><figcaption>A bot's computer: watch it work, or take over.</figcaption></figure>

Si ejecutas tu propio servidor, la configuración de proveedores (Docker, gVisor, E2B, Daytona) está en [Computadoras en el autoalojamiento](/self-hosting/computers).

<ReelEmbed id="g3" />

## Computadoras del equipo, privadas y personales

| Tipo | Quién la usa | Se muestra en la app como |
| --- | --- | --- |
| Computadora del equipo | Todos los bots del espacio de trabajo que no tienen computadora propia. Una por espacio de trabajo. | **Computadora del equipo** |
| Computadora privada | Un solo bot. Sus archivos se mantienen separados de la computadora del equipo. | **Computadora de {bot}** |
| Tu propia computadora | Los bots que permitas, a través de la app de escritorio. Es un segundo lugar donde pueden trabajar, no un reemplazo de la suya. Consulta [Tu propia computadora](/guide/companion). | **Este dispositivo** |

Un bot sin ajuste usa su computadora privada si tiene una; si no, la computadora del equipo. Para elegir otra, abre **Perfil del bot → Computadora** y elige **Automático** o una computadora específica. Esa lista muestra solo las computadoras que pueden ser propias del bot. Tu propia computadora no aparece ahí: tiene su propia fila, **Tu computadora**, donde eliges dónde trabaja el bot para ti. Consulta [Dónde trabaja un bot](/guide/companion#where-a-bot-works).

Los administradores del espacio de trabajo administran la computadora del equipo. Quien administra un bot administra su computadora privada. Los bots nunca comparten una computadora entre espacios de trabajo.

## Crear una computadora privada

1. Abre **Ajustes → Avanzado → Computadoras**.
2. Toca **Nueva computadora**.
3. Elige el bot en **Para bot** y ponle un **Nombre** a la computadora.
4. Activa **Con escritorio** si quieres una pantalla que puedas ver en vivo. Usa más memoria.
5. Toca **Crear**.

La tarjeta de cada computadora dice qué máquina es: de quién es, su sistema y su tamaño (por ejemplo, `Ubuntu 24.04 · 1 CPU · 1 GB RAM · 10 GB disk`), una etiqueta **Guardada** cuando sus archivos se conservan mientras está detenida, y cuándo se usó por última vez. Desde la misma lista, el menú **Más** de cada computadora ofrece **Administrar**, **Reiniciar**, **Restablecer…**, **Vista en vivo** (computadoras con escritorio), **Cambiar a Escritorio** o **Cambiar a Sin escritorio**, **Renombrar** y **Eliminar**. Eliminar una computadora también elimina sus archivos, instantáneas y puntos de restauración. La computadora del equipo no tiene la opción **Eliminar**.

## Qué hay en una computadora

Cada computadora parte de la imagen de Casama, basada en Ubuntu 24.04:

| Área | Incluido |
| --- | --- |
| Shell y herramientas | bash, git, curl, wget, jq, ripgrep, zip y unzip, nano, vim, cliente OpenSSH, ffmpeg, herramientas de compilación |
| Lenguajes | Node.js 24, Python 3 con pip y venv |
| Documentos | LibreOffice, pandoc, Poppler, qpdf y Tesseract, para las habilidades de PDF, Word, Excel y PowerPoint |
| Navegador | Chromium, que el bot maneja a través de agent-browser |
| Solo computadoras con escritorio | Un escritorio con barra de tareas (**Navegador**, **Terminal**, **Editor de texto**), herramientas de accesibilidad para que el bot pueda usar apps, y el transmisor de la vista en vivo |

El bot trabaja como un usuario sin privilegios llamado `casama`, y su carpeta personal es el único lugar que se conserva. En el proveedor Docker predeterminado, el resto del sistema de archivos es de solo lectura, así que instala las herramientas adicionales en la carpeta personal: `pip install` instala para el usuario, y `npm install -g` instala en `~/.npm-global`. `/tmp` es un espacio temporal de 1 GB que se borra cuando la computadora se duerme.

De forma predeterminada, una computadora en el proveedor Docker tiene 1 CPU y 1 GB de memoria. Quien opera tu servidor puede cambiar estos valores predeterminados.

En Casama Cloud, tu plan fija el tamaño de cada computadora y cuántas pueden ejecutarse a la vez:

| Plan | Tamaño de cada computadora | En ejecución a la vez |
| --- | --- | --- |
| **Gratis** | 1 CPU, 1 GB | 1 |
| **Plus** | 1 CPU, 1 GB | 1 |
| **Pro** | 2 CPU, 2 GB | 2 |
| **Max** | 4 CPU, 4 GB | 2 |

Cuando llegas al límite y algo necesita otra computadora, Casama pone a dormir una que nadie haya usado en 2 minutos. Si todas las computadoras en ejecución están en uso, la nueva no se inicia y la app ofrece un plan más grande. Consulta [Uso y planes](/guide/usage). Los servidores autoalojados no tienen estos límites.

## Computadoras sin escritorio y con escritorio

Las computadoras nuevas son **Sin escritorio** salvo que actives un escritorio. Una computadora sin escritorio tiene una shell, archivos y un navegador, pero no pantalla. Su pestaña **Pantalla** muestra la página abierta en el navegador del bot, actualizada cada 5 segundos, y se queda en blanco hasta que el bot abre una página.

Mientras un bot trabaja en su computadora en un chat que tienes abierto, un **cursor** del color del bot muestra dónde está a punto de hacer clic o escribir: se desliza hasta el lugar, hace un anillo al hacer clic y muestra tres puntos mientras se escribe texto. Lo ves en la pestaña Pantalla, en la vista en vivo y en la pequeña tarjeta de pantalla del chat. La app lo dibuja sobre la imagen; no es el puntero real del mouse de la computadora y nunca muestra lo que se está escribiendo. Desaparece cuando el bot termina o cuando tomas el control. Con Reducir movimiento activado, no se desliza.

Una computadora con **Escritorio** agrega una pantalla real que puedes ver y controlar en vivo, y el bot puede usar apps de escritorio. En una computadora con escritorio, el navegador del bot se ejecuta como una ventana visible, así que cuando tomas el control ves exactamente lo que ve el bot.

Para cambiar, toca **Cambiar a Escritorio** en la pestaña Pantalla, o usa **Cambiar a Escritorio** o **Cambiar a Sin escritorio** en el menú **Más** de la computadora. Una computadora en ejecución se reinicia con el nuevo perfil y conserva sus archivos.

Si un bot en una computadora sin escritorio te pide tomar el control, por ejemplo para iniciar sesión, Casama cambia esa computadora al perfil de escritorio por ti y vuelve a abrir la página actual del bot en una ventana visible. La próxima vez que se duerma después de la toma de control, vuelve a ser sin escritorio, porque un escritorio usa más memoria. Un escritorio que elegiste tú se queda como escritorio.

## El panel de la computadora

Abre la computadora de un bot de cualquiera de estas formas:

- En un chat en una pantalla ancha, toca **Mostrar computadora** en el extremo derecho del encabezado. El panel se abre junto al chat.
- En un chat en un teléfono o una ventana estrecha, abre el menú **Más** y toca **Computadora**. Mientras el bot trabaja en su computadora, también aparece en el encabezado del chat un botón de computadora con un punto en vivo.
- Desde **Ajustes → Avanzado → Computadoras**, elige **Administrar** en el menú de una computadora.

El panel muestra el nombre y el estado de la computadora, con **Suspender** o **Despertar**, y cuatro pestañas: **Pantalla**, **Terminal**, **Archivos** y **Administrar**. Mientras la computadora está encendida, el encabezado muestra pequeños medidores de CPU, memoria y disco; el disco se pone ámbar al 80% y rojo al 90%, y al tocar un medidor se abre **Administrar**.

En las pantallas anchas puedes cambiar el tamaño del panel lateral: arrastra su borde izquierdo. Se mantiene entre 360 px y el 60% de la ventana, y el chat siempre conserva al menos 420 px. Haz doble clic en el borde para restablecerlo. El ancho se recuerda en este dispositivo.

### Estados que verás

El estado que se muestra se comprueba con el sandbox cada vez que la app lista las computadoras, así que una computadora que dice **En ejecución** realmente está en ejecución. El panel se actualiza solo mientras está visible: cada 3 segundos mientras la computadora se despierta, si no cada 10 segundos, y de nuevo cuando vuelves a la app.

| Estado | Significado |
| --- | --- |
| **Configurando** | La computadora se está creando por primera vez. |
| **Iniciando** | Se está despertando y restaurando sus archivos. |
| **En ejecución** / **Inactivo** | Está activa y lista. |
| **Entrando en reposo** | Se están guardando sus archivos antes de que se detenga. |
| **En reposo** | Sus archivos están guardados y no está en ejecución. Se despierta cuando hace falta. |
| **Detenida** | Se detuvo. |
| **Error** | Algo salió mal. El panel muestra el error, y **Reintentar** lo vuelve a intentar. |

## Dormir y despertar

Una computadora se duerme después de 5 minutos sin ningún bot trabajando en ella, sin comandos en ejecución y sin que nadie la use. Usarla significa escribir o hacer clic en la terminal o en la vista en vivo mientras estás en la app; una vista en vivo o una terminal abierta en segundo plano no cuenta. Para elegir una espera más larga (15, 30 o 60 minutos) para una computadora, configura **Entra en reposo después de** en **Administrar**. Una espera más larga cuesta más. Al dormirse, se guarda la carpeta personal (tus archivos, el espacio de trabajo del bot y su perfil de navegador) y la computadora se detiene, así que mantener una computadora dormida no cuesta nada.

Se despierta sola la próxima vez que un bot la necesita o que abres la vista en vivo. También puedes tocar **Despertar** en el panel, o **Suspender** para dormirla ahora. Todo lo de la carpeta personal vuelve, incluidas las sesiones iniciadas en el navegador.

### Actualizaciones

Cuando hay un sistema más nuevo listo (herramientas nuevas y correcciones), una computadora en ejecución muestra **Actualización disponible** debajo de su encabezado, y el menú **⋯** de la vista en vivo tiene **Actualizar computadora**. Actualizar reinicia la computadora: tus archivos se quedan, y las ventanas abiertas y los programas en ejecución se cierran. Tú eliges el momento: **Actualizar ahora**, o **Más tarde** para ocultar la tarjeta durante un día. Si un bot está trabajando en la computadora, o un comando sigue en ejecución, la app lo indica y pregunta antes de continuar. Una computadora también se actualiza sola cada vez que se duerme y se despierta, así que la mayoría nunca muestra la tarjeta por mucho tiempo. Nada actualiza una computadora mientras tú o un bot la están usando.

## Archivos

La pestaña **Archivos** recorre la carpeta personal de la computadora. Puedes abrir carpetas, volver a la carpeta superior con **Subir**, **Descargar** un archivo, subir archivos desde tu dispositivo con **Subir** y **Eliminar** archivos. Aquí aparecen tanto los archivos que crean tus bots como los que subes.

Los archivos que adjuntas en un chat se suben a `~/workspace/uploads` en la computadora del bot. Cuando un bot enlaza un archivo que creó, como `[report.md](workspace/report.md)`, toca el enlace para verlo en vista previa y abrirlo, guardarlo o compartirlo. Consulta [Chat](/guide/chat).

La pestaña **Terminal** abre una shell en la misma computadora que usan los bots, para que veas y corrijas lo que hicieron. Toca **Conectar** para iniciar una sesión.

### Archivos guardados de un espacio de trabajo sin uso

Si nadie ha usado el espacio de trabajo en 6 meses, se eliminan los archivos guardados de sus computadoras en la nube (la carpeta personal guardada y los puntos de restauración). Recibes un correo y una notificación push 14 días y 3 días antes. La computadora se queda y empieza de cero, con una nota que explica lo que pasó. Para conservar tus archivos, descárgalos antes: en una computadora dormida, abre **Administrar → Tus datos** y toca **Descargar archivos guardados** para obtener un `.tar.gz` de la carpeta personal. No despierta la computadora. Consulta [Cuentas inactivas](/guide/privacy#inactive-accounts).

## El navegador y los inicios de sesión

El navegador del bot guarda su perfil en la carpeta personal, así que las cookies y las sesiones iniciadas sobreviven al dormir, al despertar y a las restauraciones. Inicia sesión una vez y el bot mantiene la sesión iniciada.

Una computadora tiene un navegador y una pantalla, así que solo una tarea puede usarlos a la vez. Cuando el bot trabaja en dos chats a la vez y ambos necesitan el navegador, el segundo espera hasta un minuto y medio al primero; si el navegador sigue en uso, el bot continúa con lo que no lo necesita, o te dice que está esperando. En una computadora del equipo pasa lo mismo entre bots.

Cuando un sitio te necesita, por ejemplo para un CAPTCHA, una llave de acceso o una aprobación en tu teléfono, el bot puede pedirte que tomes el control. Lo haces tú en la vista en vivo, y nada de lo que escribes le llega al bot. En iPhone, iPad, Android, Mac y Linux, un bot también puede ofrecerte abrir el sitio en el [navegador integrado](/guide/in-app-browser) de Casama directamente en tu dispositivo. Un código de dos pasos es distinto: el bot muestra en su lugar una tarjeta de código, nunca una toma de control (consulta [Códigos de inicio de sesión](./connections.md#sign-in-codes)). Más información en [Tomar el control](#take-control-and-hand-back).

## Administrar una computadora

La pestaña **Administrar** es donde arreglas una computadora, ves lo que cuesta y lo que contiene, y configuras cuándo se duerme. Mirarla nunca despierta la computadora ni la mantiene activa; algunas partes solo se completan mientras está encendida.

| Sección | Qué hace |
| --- | --- |
| **¿No funciona bien?** | Soluciones para probar en orden: **Reiniciar** (unos 20 segundos, no se pierde nada), **Restablecer sistema** (un sistema nuevo; `~/workspace` se queda) y **Borrar todo** (como nueva). |
| **Puntos de restauración** | Copias guardadas de la carpeta personal. Toca **Restaurar** en una, o **Guardar un punto de restauración ahora**. |
| **Almacenamiento** | Qué llena el disco: tus archivos, apps y herramientas, cachés, el navegador y otros. **Liberar espacio** solo quita cachés, nunca tus archivos, herramientas, ajustes ni sesiones iniciadas. |
| **En ejecución ahora** | Los programas de la computadora, los más ocupados primero. **Detener** termina uno; las partes propias de la computadora no se pueden detener. |
| **Entra en reposo después de** | 5, 15, 30 o 60 minutos sin uso. |
| **Este mes** | Cuánto tiempo estuvo encendida la computadora, cuánto costó y una barra por día. |
| **Usada por** | Los bots que usan esta computadora. En la página de una computadora personal, la misma lista se titula **Bots permitidos**. |
| **Historial** | Lo que pasó, en frases: se despertó, se durmió, se reinició, se restableció, se guardó un punto de restauración, y quién lo hizo. |
| **Descargar todos los archivos** | Un zip de `~/workspace`, de hasta 1 GB. |

Un bot conserva su propia computadora en la nube, incluso cuando le das acceso a la tuya. Activa un bot en **Bots permitidos** y también podrá trabajar en tu computadora, pero solo en las tareas que inicies tú. Abre el bot y elige **Trabaja en**: **Automático** (su propia computadora, salvo que una tarea necesite la tuya), **Solo la computadora del bot** o **Solo mi computadora**. Para la última, tu computadora tiene que estar encendida.

Un restablecimiento guarda primero un punto de restauración “Antes de restablecer” (activado de forma predeterminada) y muestra lo que se conserva y lo que se quita. Para borrar todo, también se te pide escribir el nombre de la computadora. El restablecimiento se hace en segundo plano y muestra sus pasos; cuando termina, **Deshacer** devuelve todo desde ese punto de restauración. Solo las personas que administran el bot (o los administradores, en el caso de la computadora del equipo) pueden restablecerla.

Cuando una computadora falla, el chat muestra **Reiniciar** y otras soluciones. Un bot también puede reiniciar su propia computadora si se atasca.

## Puntos de restauración

Un punto de restauración (también llamado punto de control) guarda la carpeta personal de la computadora para que puedas deshacer un cambio. El bot guarda uno automáticamente antes de los comandos que destruyen datos, como `rm -r` o `rm -f`, `git reset --hard`, `git clean -f`, los force push, las desinstalaciones de paquetes, `dd`, `mkfs` y `truncate -s 0`. Los bots también pueden guardar uno a propósito antes de un trabajo arriesgado.

Guardar uno copia toda la carpeta personal, así que los puntos de restauración automáticos están separados por al menos diez minutos, y más en una computadora con una carpeta personal grande. Un comando que elimina algo poco después de que se guardó uno se ejecuta sin guardar otro. Los puntos de restauración que pides tú o el bot siempre se guardan.

Para restaurar uno:

1. Abre el panel de la computadora y ve a **Administrar**.
2. En **Puntos de restauración**, toca **Restaurar** junto al que quieras.
3. Confirma. Los archivos que cambiaron desde entonces se reemplazan.

Los puntos de control también aparecen en el chat y en el historial de la ejecución con un botón **Restaurar**.

Cada computadora conserva sus últimos 20 puntos de restauración o los de los últimos 7 días, lo que sea menor. Los más antiguos se eliminan.

## Vista en vivo

La vista en vivo transmite la pantalla de una computadora con escritorio a la app mediante WebRTC. Ábrela desde la pestaña **Pantalla** (**Abrir vista en vivo**, o **Despertar y ver en vivo** si está dormida), desde **Vista en vivo** en el menú de una computadora o desde la solicitud de ayuda de un bot. Al abrirla se despierta una computadora dormida.

La pantalla de la computadora va primero. Un chip de estado en el encabezado muestra **En vivo**, **Capturas**, **Conectando…**, **Reconectando…** o **En pausa**, con la latencia mientras está en vivo; tócalo para ver los detalles. En las pantallas anchas, la vista en vivo se reproduce dentro del panel lateral. Toca **Pantalla completa** para ampliarla y **Volver al panel lateral** para regresar. Pon el teléfono de lado para ver una pantalla más grande: los controles pasan a las barras negras de los costados.

Si tu red bloquea el video en vivo, la vista pasa a **Capturas**, que se actualizan más o menos una vez por segundo.

Si el video en vivo se corta después de haber empezado (el servidor se reinicia por una actualización o hay una falla momentánea de la red), el chip muestra **Reconectando…** y la vista lo vuelve a intentar durante unos 45 segundos, con capturas mientras tanto. Si no puede volver, se queda en capturas con **Reintentar**. Si tenías el control, lo recuperas.

Después de 5 minutos sin actividad, y sin ningún bot trabajando en la computadora, la vista en vivo pregunta **¿Sigues viendo?**. Si no hay respuesta, muestra **En pausa para ahorrar energía**, para que la computadora pueda dormirse; **Reanudar** la despierta de nuevo. La transmisión también se pausa mientras la app está en segundo plano.

### La barra de controles

Los controles están en una barra en la parte de abajo, al alcance de tu pulgar. Mientras miras, muestra quién tiene la pantalla y **Tomar el control**. Mientras tienes el control:

| Acción | Qué hace |
| --- | --- |
| **Teclado** | Abre el teclado de tu teléfono. Enter escribe Return en la computadora. Solo en pantallas táctiles. |
| **Clic derecho al siguiente toque** | Hace que tu siguiente toque sea un clic derecho. Solo en pantallas táctiles. |
| **Pegar** | Envía el portapapeles de tu dispositivo a la computadora y presiona Ctrl+V. |
| **Copiar** | Presiona Ctrl+C en la computadora y pone el texto copiado en el portapapeles de tu dispositivo. |
| **Terminal y archivos** | Permite que el bot siga usando su terminal y sus archivos mientras tú tienes la pantalla. Desactivado hasta que lo actives. |
| **Devolver el control** | Le devuelve el control al bot. |

**Más** (**⋯**) contiene **Guardar captura**, y **Enseñar una tarea** mientras tienes el control.

## Tomar el control y devolverlo

En cualquier momento puedes quitarle el mouse y el teclado al bot.

1. En la vista en vivo, toca **Tomar el control**. El estado cambia a **Tú tienes el control**.
2. Haz lo que necesites, como iniciar sesión.
3. Toca **Devolver el control**. Si quieres, agrega una **Nota para el bot**, por ejemplo “Inicié sesión, continúa”.
4. Confirma con **Devolver el control**.

Mientras tienes el control, el bot está en pausa. Sus acciones en el navegador y el escritorio esperan, igual que sus comandos de shell y de archivos. Nada de lo que escribes o ves se le envía al bot. Cuando le devuelves el control, el bot lee tu nota y vuelve a mirar la pantalla antes de continuar. Mientras espera, el chat dice **Esperando a que devuelvas el control de la pantalla**.

Si el bot tiene trabajo de terminal o de archivos que podría hacer mientras tanto, toca **Terminal y archivos** en la barra de controles. Sigue con eso, y el chat lo indica, mientras sus acciones en el navegador y el escritorio siguen esperándote. Déjalo desactivado cuando escribas algo privado: desde una terminal, un bot podría mirar la pantalla.

El control vuelve solo al bot después de 15 minutos sin actividad tuya. Solo una persona puede tener el control a la vez. Las demás ven **Alguien más tiene el control** y solo pueden mirar.

### Cuando un bot pide ayuda

Un bot puede pedirte que tomes el control, por ejemplo en una página de inicio de sesión o un CAPTCHA. Recibes una notificación, y el chat muestra la solicitud con **Tomar el control**. La vista en vivo muestra “El bot pregunta: …” con el motivo. Toma el control y devuélvelo como se explica arriba, o toca **Descartar** para rechazarla. Una solicitud que nadie responde vence a las 24 horas.

En una página de inicio de sesión normal (un correo o nombre de usuario y una contraseña), la tarjeta también muestra **Compartir inicio de sesión**. Tócalo, escribe los datos de acceso en la tarjeta y toca **Guardar e iniciar sesión**. Luego el bot inicia sesión por su cuenta:

- Los datos de acceso van a la bóveda. El bot nunca los ve; solo escribe un marcador, que se completa en ese sitio y sus subdominios, nunca en ningún otro lugar.
- **Recordar para la próxima vez** está activado al principio, para que el bot pueda volver a usar los datos de acceso más adelante. Si lo desactivas, los datos de acceso se eliminan cuando termina esta tarea. Unos datos de acceso guardados aparecen con tus otros secretos en los ajustes del espacio de trabajo, donde puedes eliminarlos.
- Solo el bot que los pidió puede usarlos.
- Unos datos de acceso que elegiste recordar se pueden volver a usar en una tarea posterior, y solo en ese sitio.
- Si luego el sitio muestra un CAPTCHA, una página de verificación o pide un código, el bot te pide que tomes el control de todas formas.

Google, Apple, Microsoft, los bancos y los CAPTCHA simples solo ofrecen **Tomar el control**: bloquean los inicios de sesión automatizados o piden comprobaciones que solo tú puedes hacer.

## Carpetas de la computadora del equipo

En una computadora del equipo, cada bot trabaja en su propia carpeta, `~/workspace/bots/<name>`, y `~/workspace/shared` contiene lo que comparten los bots. Ambas se crean la primera vez que el bot las necesita.

- El nombre de la carpeta sale del nombre del bot, como `research-bot`, con `-2`, `-3`, etc. si dos bots coincidieran. Se conserva cuando cambias el nombre del bot, así que sus archivos no se mueven.
- Los comandos del bot empiezan en su propia carpeta. Las rutas que empiezan con `shared/` o `bots/` apuntan al espacio de trabajo, así que todos los bots llegan a la carpeta compartida de la misma forma.
- Esto es una convención, no un muro. Los bots en una computadora del equipo comparten un mismo usuario de Linux y técnicamente pueden llegar a las carpetas de los demás. Dale a un bot una computadora privada cuando necesite una separación real.

### Usuarios de escritorio a la vez

Una computadora del equipo tiene una sola pantalla. **Usuarios de escritorio a la vez** (de 1 a 10, 1 de forma predeterminada) limita cuántos bots usan herramientas de escritorio al mismo tiempo. Cuando la pantalla está en uso, los demás bots siguen trabajando con la shell, los archivos y el navegador. Los administradores lo cambian desde el menú **Más** de la computadora del equipo en **Ajustes → Avanzado → Computadoras**.

## Red y salida

En el proveedor Docker predeterminado, una computadora no tiene una ruta directa a internet. Todo su tráfico pasa por el proxy de salida de Casama, que:

- Permite HTTP y HTTPS salientes hacia direcciones públicas.
- Rechaza las direcciones privadas, de loopback, de enlace local (incluidos los metadatos de la nube), CGNAT, multicast y reservadas. Comprueba la dirección a la que realmente se conecta, así que los trucos de DNS no pueden evitarlo.
- No tiene ruta para otro tráfico. SSH y otros protocolos que no son HTTP no pueden llegar a internet, así que clona los repositorios por HTTPS.
- Aplica límites de conexiones y de ancho de banda por computadora.

Las computadoras no pueden comunicarse entre sí ni con los servicios internos de Casama.

## Usar computadoras desde la CLI

La [CLI](/develop/cli) trabaja con la computadora del equipo de forma predeterminada, o con otra usando `--computer`:

```sh
casama computer status                 # list computers and their state
casama computer start                  # wake (restore) the computer
casama computer stop                   # save files and sleep
casama computer shell                  # interactive terminal
casama computer files ls workspace     # also get, put and rm
casama computer checkpoints            # list undo points
casama computer restore <checkpoint-id>
```

## Límites

- Los comandos de shell agotan su tiempo a los 10 minutos de forma predeterminada; un bot puede pedir hasta 1 hora para un comando.
- Las acciones del navegador agotan su tiempo a los 90 segundos, y las acciones de escritorio a los 60 segundos.
- El tamaño de disco de 10 GB todavía no se aplica en el proveedor Docker.
- Los puntos de restauración guardan toda la carpeta personal cada vez en lugar de solo lo que cambió.
- Las computadoras personales (la tuya, a través de la app de escritorio) no tienen la pestaña **Administrar**. Consulta [Tu propia computadora](/guide/companion).
- Los bots trabajan sobre todo con el árbol de accesibilidad de la pantalla y las instantáneas de las páginas. Las capturas de pantalla que toman se guardan como archivos, y los modelos que leen imágenes también ven las dos más recientes de una ejecución.
- En E2B y Daytona, las computadoras tienen su propio acceso a internet, así que ahí no se aplica el bloqueo de rangos privados del proxy de salida.
- No hay un ajuste en la app para listas de dominios permitidos o bloqueados por espacio de trabajo.

Para ver todos los tiempos de espera y topes de Casama, consulta [Límites](/guide/limits).

## Relacionado

- [Tu propia computadora](/guide/companion)
- [Navegador integrado](/guide/in-app-browser)
- [Enseña con el ejemplo](/guide/teach)
- [Agentes de código](/guide/coding-agents)
- [Computadoras en el autoalojamiento](/self-hosting/computers)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Límites](/guide/limits)
- [Agentes que usan la computadora y que puedes ver y controlar](https://casama.ai/learn/what-is-a-computer-use-agent) (en casama.ai)
