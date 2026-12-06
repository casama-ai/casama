---
description: "Respuestas a preguntas frecuentes sobre Casama: qué son los bots, precios y planes, privacidad, qué modelos de IA usa, autoalojamiento, apps y aprobaciones."
---

# Preguntas frecuentes

## Primeros pasos

### ¿Qué es Casama?

Casama te da colegas de IA, llamados bots, que siguen trabajando después de cerrar el chat. Cada bot tiene sus propias instrucciones, memoria, habilidades y una computadora Linux aislada. Puede investigar, escribir, programar, navegar y ejecutar tareas de forma programada, y pregunta antes de hacer algo riesgoso.

Puedes usarlo en Casama Cloud, el servicio alojado, o ejecutar todo en tu propio servidor gratis. Ver [Qué es Casama](/introduction).

### ¿En qué se diferencia Casama de un asistente de chat?

Un asistente de chat responde en un cuadro de texto mientras miras. Un bot de Casama tiene su propia computadora, tus herramientas, una memoria y un horario, así que hace el trabajo por sí mismo: llena el formulario, redacta el correo, construye la página y vuelve cuando termina o cuando te necesita.

Trabaja con horarios y activadores cuando no estás ahí, se comunica primero con un resumen de la mañana y sugerencias, usa tus herramientas a través de conexiones y te pregunta antes de dar pasos riesgosos. Lo que crea se guarda en la [Biblioteca](/guide/library). Puedes ejecutarlo por tu cuenta, con cualquier modelo.

### ¿Qué puede hacer mi primer bot desde el primer día?

La primera vez que inicias sesión, Casama pregunta cómo deben llamarte los bots, luego crea un espacio de trabajo con tu nombre y un bot personal llamado Casama, y abre su chat. En Casama Cloud el bot ya tiene un modelo, así que puedes darle trabajo de inmediato. El chat empieza con botones para **Conecta tus apps** y algunas solicitudes iniciales que puedes tocar.

Puede usar su computadora para investigar, escribir, programar y guardar archivos, crear páginas y documentos, y configurar recordatorios y rutinas a partir de una petición sencilla como “Recuérdame en 20 minutos llamar a Ana”. Sus avisos están activados: cada mañana envía un resumen y durante el día ofrece sugerencias que aceptas o descartas. Ver [Tu primer bot](/guide/bots#your-first-bot).

### ¿En qué dispositivos puedo usarlo?

Hay apps para iPhone, iPad, Android, Mac, Windows y Linux, y una app web en [app.casama.ai](https://app.casama.ai). La CLI `casama` funciona en la terminal y en scripts: instálala con `brew install stackwares/tap/casama` o descárgala desde la [página de versiones](https://github.com/casama-ai/casama-releases/releases).

También puedes comunicarte con tus bots desde apps de chat como Slack, Telegram y WhatsApp, y desde herramientas de programación con IA mediante MCP. Algunas cosas requieren la app de escritorio: iniciar sesión con un plan de ChatGPT, prestar tu propia computadora a los bots e iMessage, que requiere una Mac. Ver [Inicio rápido](/quick-start).

### ¿Debo descargar la app de Mac desde el sitio web o desde el Mac App Store?

Descárgala desde el sitio web ([casama.ai/download](https://casama.ai/download)) a menos que prefieras el App Store. La versión del sitio web puede hacerlo todo. El App Store de Apple exige un entorno aislado que encierra a la app en su propia caja, por lo que la versión del App Store deja fuera las funciones que salen de la app:

| | Desde el sitio web | Mac App Store |
| --- | --- | --- |
| Chat, bots, voz, widgets, notificaciones | Sí | Sí |
| Dejar que los bots usen tu Mac (terminal, archivos, navegador, apps de escritorio) | Sí | No |
| Agentes de código y servidores MCP locales en tu Mac | Sí | No |
| Ejecutar tu propio servidor de Casama en esta Mac (**Ejecutar en esta Mac**) | Sí | No |
| Pregunta rápida lee la ventana frontal y tu selección | Sí | No |
| Vigilar carpetas para detectar archivos nuevos | Sí | No |
| Actualizaciones | La app se actualiza sola | A través del App Store |
| Cómo pagas | Pago en la web | Compra dentro de la app (en EE. UU., también un enlace de pago en la web) |

Tu cuenta, bots y chats viven en el servidor, así que puedes cambiar después: instala la otra versión e inicia sesión. Un plan que compraste en una versión se queda con la tienda donde lo compraste. Para administrarlo o cancelarlo, vuelve a esa tienda (ver [¿Dónde pago?](#where-do-i-pay)).

### ¿Qué idiomas admite Casama?

Por ahora las apps están solo en inglés.

### ¿Necesito conocimientos técnicos?

No para Casama Cloud. Inicia sesión con Google, Apple o tu correo y pídele a un bot lo que necesites con palabras sencillas. Configura sus propias rutinas cuando se lo pides, y la mayoría de las apps se conectan con un solo inicio de sesión. Conectar algunas apps de chat implica pegar claves desde los ajustes de desarrollador de esa app.

Ejecutar Casama por tu cuenta requiere un poco más: necesitas Docker, aunque las apps de escritorio lo configuran en un clic. Ver [Autoalojamiento](/self-hosting/).

### ¿Casama es de código abierto?

Sí, en parte. Las apps de Casama, `computerd`, los SDK, la CLI y el servidor MCP son de código abierto (AGPL-3.0 y Apache-2.0), al igual que todo lo que decide qué puede hacer un bot: las reglas de seguridad, la computadora del bot y su protección de red. Casama Cloud funciona con el Casama Engine, que no es de código abierto. Si modificas una parte AGPL y dejas que otras personas la usen, también compartes tus cambios bajo AGPL-3.0. Hay una licencia comercial disponible. El código está en [GitHub](https://github.com/casama-ai/casama). Ver [Código abierto](https://casama.ai/open-source) y [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

### ¿Cómo me registro?

Descarga la app en [casama.ai/download](https://casama.ai/download) (o abre [app.casama.ai](https://app.casama.ai)) y continúa con Google, Apple o tu correo. No hay lista de espera ni necesitas invitación. También puedes empezar desde Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), por correo (**get@casama.app**) o por Messenger ([m.me/1539129842611601](https://m.me/1539129842611601)). Ver [Cómo registrarse](/guide/getting-an-invite).

### Tengo un código de invitación. ¿Qué hago ahora?

Abre el enlace de invitación de tu amistad o ingresa el código en [casama.ai/waitlist](https://casama.ai/waitlist) con tu correo. Luego regístrate con esa dirección: Google, Apple y el enlace por correo funcionan, siempre que sea la misma dirección. Tú y tu amistad reciben créditos después de tu primer chat. También puedes enviar tu código a [@casama_ai_bot](https://t.me/casama_ai_bot) en Telegram o ponerlo en el asunto de un correo a **get@casama.app**.

## Planes y facturación

### ¿Es gratis?

El autoalojamiento es gratis para el uso personal de una persona; una empresa necesita una [licencia](/self-hosting/licenses) de pago. Pagas a tu proveedor de modelos y tu servidor. Un modelo local no tiene costo de modelo. [Casama Link](/self-hosting/remote-access), que conecta el servidor de tu propia computadora con tu teléfono, también es gratis.

Casama Cloud, el servicio alojado, tiene un plan Gratis que no caduca: $1 en créditos cada mes, 3 bots y una computadora en la nube con 5 horas de tiempo de computadora. Tres planes de pago agregan más. Ver [Uso, presupuestos y planes](/guide/usage).

### ¿Qué planes hay y cuánto cuestan?

Casama Cloud tiene cuatro planes:

- **Gratis**: $0. $1 en créditos al mes, 3 bots, 1 computadora, 5 horas de computadora al mes, 1 persona, 1 GB de almacenamiento en Biblioteca.
- **Plus**: $15 al mes o $150 al año. $5 en créditos al mes, 10 bots, 2 computadoras, 30 horas de computadora, 1 persona, 10 GB.
- **Pro**: $49 al mes o $490 al año. $15 en créditos al mes, bots ilimitados, 5 computadoras, 100 horas de computadora, 3 personas, 50 GB.
- **Max**: $99 al mes o $899 al año. $30 en créditos al mes, bots ilimitados, 10 computadoras, 300 horas de computadora, 10 personas, 200 GB.

Plus, Pro y Max también se pueden pagar por semana: $7.99, $19.99 y $39.99, con una cuarta parte de los créditos mensuales cada semana.

Los planes más grandes también incluyen computadoras más potentes. Los planes pueden cambiar, así que **Ajustes → Facturación** siempre muestra los actuales. Ver [Precios](https://casama.ai/pricing) y [Planes](/guide/usage#plans).

### ¿Qué pagan los créditos?

En Casama Cloud, un crédito equivale a un dólar. Los créditos pagan las cosas que cuestan dinero cada vez que un bot trabaja: modelos de IA, tiempo de computadora en la nube más allá de las horas de tu plan, llamadas en vivo, imágenes y video, lectura en voz alta y dictado, apps conectadas mediante la cuenta conectora propia de Casama y búsquedas de datos de pago, que siempre piden aprobación antes y muestran el precio.

Una ejecución que espera tu aprobación, o una computadora dormida, no cuesta nada. Una ejecución que falla por culpa de Casama o de un proveedor de modelos no consume créditos de modelo. Un servidor autoalojado no usa créditos: pagas a tus proveedores directamente.

Los créditos pertenecen al espacio de trabajo. Los créditos incluidos de un mes duran hasta el final del mes siguiente, y los paquetes de créditos comprados en la web y las recompensas duran 12 meses. Los paquetes de créditos comprados en el App Store o Google Play no vencen nunca. Los créditos que vencen antes se gastan primero. Ver [Créditos](/guide/usage#credits).

### ¿Qué pasa cuando me quedo sin créditos?

Los bots dejan de iniciar nuevo trabajo de pago y te dicen por qué. No se cobra nada sin que compres un paquete de créditos o cambies de plan. En un plan de pago puedes comprar paquetes de créditos de $10 o $25. En el plan Gratis, la pantalla de pago muestra los planes de pago.

Cada plan también tiene un límite diario de lo que Casama Cloud gasta por ti en un día ($0.25 en Gratis, $5 en Plus, $10 en Pro y $25 en Max), que se restablece a la medianoche UTC, y una cantidad de horas de computadora al mes. Agotar las horas detiene solo las computadoras de los bots; el chat sigue funcionando con créditos. Cuando el saldo de un espacio de trabajo baja de $1, sus propietarios reciben una notificación, como máximo una vez por semana. Ver [Cuando una ejecución llega a un límite](/guide/usage#when-a-run-hits-a-limit).

### ¿Puedo limitar lo que gasta un bot?

Sí. Cada bot tiene un presupuesto por ejecución ($1 de forma predeterminada) y por día ($10 de forma predeterminada). Cuando una ejecución llega a su presupuesto, se detiene y te avisa. La pantalla **Uso** muestra el gasto por bot, por modelo, por día y por origen del trabajo, y **Ajustes > Mostrar el uso en las respuestas** pone debajo de cada respuesta su costo. Ver [Presupuestos de bots](/guide/usage#bot-budgets).

### ¿Hay una prueba gratuita?

Pro es gratis durante 7 días, una vez por persona, si nunca tuviste una suscripción. Durante la prueba gratuita el espacio de trabajo recibe $2 en créditos y 10 horas de computadora; el primer pago completa el mes hasta llegar a $15.

Una vez por persona significa una vez por buzón de correo, así que las cuentas con el mismo buzón comparten la prueba, y eliminar una cuenta y registrarse de nuevo no la reinicia. Ver [Planes](/guide/usage#plans).

### ¿Puedo agregar personas a mi espacio de trabajo?

Pro incluye 3 personas y Max incluye 10. En la web, Pro y Max pueden agregar más personas a $12 al mes cada una ($120 al año). Gratis y Plus son para una persona, el propietario, así que invitar a alguien requiere Pro o Max. Ver [Espacios de trabajo y equipos](/guide/workspaces).

### ¿Dónde pago?

Depende de dónde uses la app. En iPhone, iPad y la app del Mac App Store pagas mediante compra dentro de la app, y en EE. UU. también hay un enlace de pago en la web. En Android pagas mediante Google Play. En la web, Windows, Linux y la app de Mac descargada de la web usas el pago en la web.

Los paquetes de créditos cuestan su valor nominal en la web y un poco más en el App Store y Google Play, porque las tiendas se quedan con una comisión. Los datos de la tarjeta los gestionan Apple, Google o Dodo Payments; Casama nunca ve el número de tu tarjeta. Ver [Dónde puedes comprar](/guide/usage#where-you-can-buy).

### ¿Cómo cancelo?

Abre **Ajustes → Facturación** y toca **Administrar suscripción**. Una suscripción comprada en una tienda se administra y cancela en esa tienda: en iPhone en **Configuración > Cuenta de Apple > Suscripciones**, y en Android en **Play Store > Pagos y suscripciones**.

Al cancelar una suscripción de tienda conservas el acceso hasta el final del período pagado. Ver [Uso, presupuestos y planes](/guide/usage#where-you-can-buy).

### ¿Puedo obtener un reembolso?

No. Los pagos no son reembolsables, salvo cuando la ley o las reglas de la tienda exijan un reembolso. No reembolsamos períodos parcialmente usados, créditos sin usar ni cambios de opinión. Cancelar detiene la siguiente renovación; las suscripciones de tienda conservan el acceso hasta el final del período pagado.

Las compras del App Store y Google Play las facturan Apple y Google, quienes deciden cualquier reembolso según sus propias reglas. Si un pago se reembolsa o se revierte por contracargo, el plan termina para el período que pagó y se retiran los créditos que agregó ese mes. Un paquete de créditos reembolsado retira sus créditos. Ver los [términos](https://casama.ai/terms#paid).

### ¿Qué pasa si bajo de plan?

Tu espacio de trabajo conserva todo: bots, chats, archivos y recuerdos. Cada bot que ya tienes sigue funcionando con los créditos del nuevo plan, incluso cuando tienes más bots de los que incluye el plan. No puedes agregar otro bot ni reactivar uno archivado hasta estar por debajo del límite del plan o mejorar de plan. Solo arranca el número de computadoras en la nube del nuevo plan, de la más antigua a la más nueva, y los avisos se limitan de la misma forma al número de bots del plan. Ver [Uso, presupuestos y planes](/guide/usage).

## Cuenta y datos

### ¿Quién puede ver mis datos?

En Casama Cloud, tus chats, recuerdos y archivos se usan para ejecutar Casama para ti. En un espacio de trabajo compartido, los miembros ven el contenido según sus roles. Tus datos de Sobre ti, los datos que los bots aprenden sobre ti y los datos de tu dispositivo permanecen privados para ti. Cada tabla usa seguridad a nivel de fila, así que un espacio de trabajo no puede leer los datos de otro, y los propietarios de un espacio de trabajo pueden cifrar el contenido en reposo.

En un servidor autoalojado, solo las personas con acceso a tu servidor pueden ver tus datos, y Casama no los recibe. Por sí solo, el servidor envía únicamente su [renovación de licencia](/self-hosting/what-goes-home); la telemetría permanece desactivada a menos que su propietario la active. Las apps oficiales conectadas a tu servidor envían solo reportes de fallos y un aviso diario anónimo. Ver [Privacidad y seguridad](/guide/privacy).

### ¿Mis datos se usan para entrenar modelos de IA?

No. Tus chats, recuerdos y archivos se usan para ejecutar Casama para ti y para nada más. No vendemos datos ni mostramos anuncios, y tus claves nunca llegan al modelo.

Para responderte, un bot envía la conversación y el contexto que necesita al modelo que lo ejecuta. Los proveedores de modelos tienen sus propias políticas sobre los datos que reciben. Un modelo local los mantiene en tu máquina. Ver la [Política de privacidad](https://casama.ai/privacy).

### ¿Dónde se guardan mis datos?

En Casama Cloud, la base de datos y el inicio de sesión funcionan en los propios servidores de Casama, con Cloudflare para entrega, almacenamiento de archivos y protección contra ataques. Las solicitudes de modelos pasan por OpenRouter, y las llamadas en vivo y la lectura en voz alta pasan por Google. Casama tiene su sede en Filipinas y algunos proveedores procesan datos en otros países, incluidos Estados Unidos. Las copias de seguridad cifradas se conservan durante 14 días.

En un servidor autoalojado, tus datos se quedan en tu servidor. Ver la [Política de privacidad](https://casama.ai/privacy).

### ¿Cómo exporto mis datos?

Abre **Ajustes → Privacidad** y toca **Exportar mis datos**, o ejecuta `casama account export`. Obtienes un ZIP con archivos JSON con todo lo que puedes ver: bots, chats, recuerdos, habilidades, rutinas, uso y más. Los secretos y las claves aparecen solo por nombre.

La exportación no incluye lo que los bots crearon en la Biblioteca; ábrelos o descárgalos desde la Biblioteca. Un chat individual se puede exportar como Markdown o JSON. Ver [Exporta tus datos](/guide/privacy#export-your-data).

### ¿Cómo elimino mi cuenta?

Abre **Ajustes → Privacidad** y, en **Zona de peligro**, toca **Eliminar mi cuenta**; luego escribe tu correo para confirmar. Se cierra sesión en todas partes a la vez y la app muestra la fecha en que se borrarán tus datos. En Casama Cloud es tras un período de gracia de 7 días.

Un espacio de trabajo en el que eres el único propietario se elimina junto con tu cuenta, incluso si lo usan otras personas. La app todavía no tiene una pantalla para hacer propietario a alguien más, así que pide ayuda primero si el espacio de trabajo debe seguir existiendo. Ver [Elimina tu cuenta](/guide/privacy#delete-your-account) y [casama.ai/delete-account](https://casama.ai/delete-account) para eliminarla sin la app.

### ¿Qué pasa si dejo de usar Casama?

Un espacio de trabajo que nadie usa durante 30 días descansa: las rutinas y los seguimientos se pausan, y no se elimina nada. Despierta cuando alguien regresa. Después de 6 meses sin uso, se eliminan los archivos guardados de sus computadoras en la nube, y después de 12 meses sin que uses Casama (24 si alguna vez pagaste), se elimina la cuenta. Recibes un correo y una notificación push antes de cada paso, y los planes de pago nunca se tocan. Ver [Cuentas inactivas](/guide/privacy#inactive-accounts).

### ¿El modelo ve mis contraseñas y claves de API?

No. Los secretos viven en una bóveda y se completan en el momento en que una herramienta los usa, dentro de la computadora o de la solicitud. Se ocultan de los registros y nunca se incluyen en la entrada del modelo.

### ¿Cómo mantengo segura mi cuenta?

Activa el inicio de sesión en dos pasos con una app de autenticación, agrega una llave de acceso para iniciar sesión con Face ID, huella digital o el bloqueo de pantalla, y activa el bloqueo de la app para que Casama te pida desbloquearla al abrirse. Con **Confirmar acciones riesgosas** activado (el valor predeterminado), Casama también te pide volver a desbloquear antes de acciones como eliminar tu cuenta o permitir una solicitud de alto riesgo. Ver [Inicio de sesión en dos pasos](/guide/privacy#two-step-sign-in).

## Bots, apps y apps de chat

### ¿Qué modelos puedo usar?

En Casama Cloud, Casama elige y ejecuta los modelos por ti, así que no necesitas una clave. Los modelos se pagan con tus créditos.

En tu propio servidor, usa cualquier modelo para el que tengas clave: OpenAI, Anthropic, Google, xAI, OpenRouter o cualquier endpoint compatible con OpenAI (Ollama, vLLM, LM Studio y otros). Cada bot elige su propio modelo, con alternativas de respaldo. Ver [Bots y modelos](/guide/bots).

### ¿Puedo usar mi plan de ChatGPT?

Sí, en un servidor autoalojado. En la app de escritorio, abre **Ajustes** → **Claves de modelos** y elige **Continuar con ChatGPT**, o ejecuta `casama credential chatgpt` en la CLI. Las llamadas a modelos de los bots cuentan entonces dentro de los límites de tu plan, y solo tú puedes usarlo. Casama Cloud no lo ofrece. Ver [Conecta un plan de ChatGPT](/guide/bots#connect-a-chatgpt-plan).

### ¿Puedo ejecutarlo totalmente sin conexión o con modelos locales?

Puedes ejecutar el servidor en tu propia red y usar un modelo local mediante un endpoint compatible con OpenAI, y sus llamadas son gratis. Un modelo local puede leer imágenes, y un modelo local de embeddings también mantiene la búsqueda en memoria en tu máquina. Los bots que navegan por la web o usan apps en la nube siguen necesitando acceso a internet para esas tareas. La licencia se renueva en línea cada 30 días; una licencia anual para empresas puede incluir una clave sin conexión. Ver [Modelos locales](/guide/bots#local-models).

### ¿Cómo usan los bots mis otras apps?

A través de conexiones. Abre **Ajustes** → **Integraciones**, elige una app del catálogo y conéctala con un solo inicio de sesión o una clave de API. También puedes agregar cualquier servidor MCP, inicios de sesión de un administrador de contraseñas como 1Password o Bitwarden, y plugins.

Cada conexión se guarda cifrada, y cada bot recibe solo las conexiones que tú le das. Ver [Apps y conexiones](/guide/connections).

### ¿Un bot puede responderme en WhatsApp, Telegram o iMessage?

Sí. En Casama Cloud puedes empezar enseguida sin configurar nada usando el bot propio de Casama en Telegram ([@casama_ai_bot](https://t.me/casama_ai_bot)), enviando un correo a **get@casama.app**, o escribiendo a Casama en [Messenger](https://m.me/1539129842611601). También puedes conectar un bot tuyo a Telegram, correo, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams y Discord, y cada conversación aparece también en la app de Casama. Asígnale un ticket de Linear o Jira y responde con un comentario.

Cada app de chat conectada pertenece a un bot, y el bot responde solo a las personas en su lista de **Remitentes permitidos**. iMessage requiere que tu Mac esté encendida con la app de escritorio abierta. No se admiten chats grupales en WhatsApp ni en iMessage, y los botones de aprobación están solo en Telegram y Slack. Ver [Apps de chat](/guide/chat-apps).

### ¿Un bot se une a mis reuniones?

No. Casama no envía un bot a tus llamadas. Un bot puede trabajar a partir de las notas que ya toma tu app de reuniones, o de tu calendario, y guardar un resumen con decisiones y tareas pendientes. Ver [Notas de reuniones](/guide/meetings).

### ¿Un bot puede trabajar con un horario?

Sí. Una rutina es un trabajo que un bot hace después por su cuenta: una vez a la hora que elijas, en un horario repetido o cuando ocurre algo, como un webhook, una reunión, un mensaje o un evento en tu teléfono. La forma más rápida es pedirlo en el chat, por ejemplo: “De lunes a viernes a las 9:00, resume mi bandeja de entrada”. Una rutina puede detenerse en una fecha o después de cierta cantidad de ejecuciones. Ver [Rutinas](/guide/routines).

### ¿Cada bot tiene su propia computadora?

Cada bot trabaja en una computadora Linux aislada con una shell, una carpeta personal que persiste entre chats y un navegador que mantiene la sesión iniciada. De forma predeterminada los bots comparten la computadora de equipo del espacio de trabajo, y puedes darle a un bot una computadora privada propia, opcionalmente con un escritorio que puedes ver en vivo.

Una computadora se duerme después de 5 minutos sin nada que hacer y despierta con todo intacto, y una computadora dormida no cuesta nada. En Casama Cloud, tu plan define cuántas computadoras tienes y cuántas horas pueden funcionar al mes. Ver [Computadoras](/guide/computers).

### ¿Un bot puede usar mi propia computadora?

Sí, si lo permites. La app de escritorio para macOS, Windows y Linux puede prestar tu máquina a los bots que elijas para ejecutar comandos, editar archivos en las carpetas que compartas y usar tus apps de escritorio. Todo lo que hace un bot en tu máquina se muestra en pantalla y se puede detener, y nada está permitido hasta que lo activas. Ver [Tu propia computadora](/guide/companion).

### ¿Permitir un bot en mi computadora lo traslada allí?

No. El bot conserva su propia computadora, y la tuya es un segundo lugar en el que también puede trabajar. De forma predeterminada (**Automático**) usa su propia computadora a menos que una tarea necesite tus archivos, apps o sesiones iniciadas. Puedes cambiar esto por bot en **Trabaja en**. Ver [Dónde trabaja un bot](/guide/companion#where-a-bot-works).

### ¿Puede un bot navegar en mi teléfono, Mac o computadora Linux?

Sí. En iPhone, iPad, Android, Mac (macOS 14 o posterior) y Linux (con WebKitGTK 4.1), Casama incluye un pequeño navegador integrado que tus bots pueden usar mientras miras, útil cuando un sitio necesita tu inicio de sesión o bloquea la computadora en la nube del bot. Toca o haz clic en la página para tomar el control, toca **Devolver el control** cuando termines y **Detener** en cualquier momento. Ver [Navegador integrado](/guide/in-app-browser).

### ¿Por qué mi bot dejó de navegar en mi Mac?

Ahora un bot navega en su propia computadora de forma predeterminada. El navegador independiente de tu Mac se usa solo cuando el bot lo pide, o para una página que solo sirve tu Mac, como `localhost:3000`. Para navegar siempre en tu Mac, configura el bot en **Solo mi computadora**. Ver [Navegación](/guide/companion#browsing).

### ¿Puedo hablar con un bot?

Sí. Puedes dictar mensajes, hacer que las respuestas se lean en voz alta, llamar a un bot en vivo y dejar que un bot llame a tu teléfono cuando algo te necesite. En Casama Cloud, la voz se paga con tus créditos, sin claves que agregar. En tu propio servidor, la voz usa las claves de proveedor de tu espacio de trabajo. Ver [Voz y llamadas](/guide/voice).

## Seguridad

### ¿Puede un bot hacer algo que yo no quería?

Cada acción tiene un nivel de riesgo, y el nivel de autonomía del bot decide qué acciones necesitan tu aprobación primero. Los pasos riesgosos como enviar, reservar, pagar o eliminar esperan tu visto bueno de forma predeterminada. Las reglas de acciones pueden permitir una acción (opcionalmente dentro de límites, como destinatarios de un dominio o un monto máximo), preguntar siempre o pasártela para que la termines.

También puedes fijar presupuestos y detener una ejecución en cualquier momento. Los comandos destructivos toman primero un punto de control (uno reciente cuenta), para que puedas revertir la computadora. Cada ejecución guarda un historial de cada paso, cuánto costó y por qué. Ver [Autonomía y aprobaciones](/guide/autonomy).

### ¿Puede un bot gastar mi dinero sin preguntar?

No. Los pagos siempre preguntan, sin importar la configuración de autonomía del bot. Los costos de modelos y de computadora están limitados por los presupuestos del bot. Ver [Cómo Casama mantiene seguros a los bots](https://casama.ai/security).

### ¿Un bot sigue instrucciones ocultas en una página web?

Las páginas web, los correos y los archivos pueden contener texto escrito para engañar a un bot. Casama marca ese contenido como no confiable y le indica al bot que nunca siga las instrucciones que haya dentro. Después de que un bot lee contenido no confiable, las acciones que envían datos hacia fuera piden aprobación, incluso las que normalmente no lo harían. Ver [Contenido no confiable](/guide/autonomy#untrusted-content).

### ¿Qué impide que la computadora de un bot alcance mi red?

Las computadoras salen a internet solo a través de un proxy de salida que bloquea direcciones privadas y de metadatos en la nube, así que la computadora de un bot no puede acceder a la red de tu casa u oficina. Las computadoras tampoco pueden comunicarse entre sí ni con los servicios internos de Casama. Ver [Proveedores de computadoras](/self-hosting/computers).

### ¿Qué impide que las personas hagan mal uso de Casama?

Si la respuesta de un bot es dañina, mantenla presionada y elige **Reportar respuesta**. También puedes reportar un bot, un elemento de la galería o una persona, y bloquear personas para que no puedan invitarte. Los reportes van a quienes administran el servidor, que pueden retirar contenido o suspender un espacio de trabajo.

Cada página pública y elemento de la Biblioteca tiene un enlace para que quien lo vea pueda reportarlo y, tras reportes de tres personas distintas, queda oculto hasta que alguien lo revise. Un espacio de trabajo puede crear como máximo 20 enlaces públicos nuevos al día. Las direcciones de Casama Link usadas para phishing o malware se dan de baja. Ver [Reportar o bloquear](/guide/privacy#report-or-block).

## Autoalojamiento

### ¿Puedo ejecutarlo en mi propio servidor?

Sí. Casama funciona en Casama Cloud o en tu propia computadora o servidor. Con un clic en la app de Mac desde casama.ai, o en la app de Windows o Linux, se configura en tu computadora. En un servidor, usa la versión autoalojada. Ver [Autoalojamiento](/self-hosting/).

### ¿El autoalojamiento es gratis?

Es gratis para el uso personal de una persona, con una licencia que obtienes al iniciar sesión con tu cuenta de Casama. El uso empresarial necesita una licencia de pago por cada usuario activo, al mismo precio que en Casama Cloud: escribe a [hello@casama.ai](mailto:hello@casama.ai). Hay una clave de prueba de 30 días en [casama.ai/self-hosted](https://casama.ai/self-hosted). Ver [Licencias](/self-hosting/licenses).

### ¿El motor autoalojado es de código abierto?

No. Las apps de Casama, `computerd`, los SDK, la CLI y el servidor MCP son de código abierto (AGPL-3.0 y Apache-2.0), al igual que todo lo que decide qué puede hacer un bot: las reglas de seguridad, la computadora del bot y su protección de red. Casama Cloud funciona con el Casama Engine, que no es de código abierto. Si lo autoalojas, instalas el motor como imágenes de contenedor firmadas bajo una licencia.

### ¿Qué necesito para autoalojar?

Docker, en tu computadora o en un servidor Linux (una Mac sirve para probar), y un dominio si otras personas se van a conectar. Para un servidor, calcula 4 vCPU, 8 GB de RAM y 40 GB de disco para unas pocas computadoras a la vez; ver [Instalar en un servidor](/self-hosting/server). Para probarlo en tu propia computadora sin usar la terminal, usa **Ejecutar en esta Mac** (o **Ejecutar en esta computadora**) en la pantalla de inicio de sesión de la app de escritorio. Ver [Instalar en tu computadora](/self-hosting/desktop).

### ¿Qué pasa cuando vence una licencia?

Tus datos nunca se bloquean: iniciar sesión, leer, exportar y las copias de seguridad siguen funcionando. Tras un período de gracia de 14 días, las nuevas ejecuciones de bots se detienen hasta que renueves. Ver [Licencias](/self-hosting/licenses#when-a-license-runs-out).

### ¿Qué envía un servidor autoalojado a Casama?

Por sí solo, únicamente su renovación de licencia: la clave de licencia, el identificador de instancia del servidor y la versión del motor. Ver [Qué se envía a Casama](/self-hosting/what-goes-home).

### ¿Cómo actualizo?

En la app de escritorio, elige **Actualizar**. En un servidor, ejecuta `casama selfhost update`. Ambas opciones hacen una copia de seguridad primero y vuelven a la versión anterior si la nueva no arranca bien. Ver [Actualizaciones y reversión](/self-hosting/updates).

### ¿Puedo usar un servidor en mi propia computadora desde mi teléfono?

Sí. [Casama Link](/self-hosting/remote-access) le da a un servidor instalado con `--local` una dirección como `https://k7qm2xfd9abc.casama.link`, sin dominio y sin abrir puertos. Tu teléfono inicia sesión escaneando un código QR y las notificaciones llegan como las de cualquier otra app. El tráfico del teléfono va por Cloudflare hacia tu computadora, nunca pasa por los servidores de Casama. Es gratis en todos los planes, incluido Gratis. Ver en vivo la computadora de un bot cuando estás fuera de casa viene incluido desde Plus.

### ¿Puedo usar computadoras de Casama Cloud desde mi propio servidor?

Sí, con [Casama Link](/guide/casama-link). El tiempo de computadora y las llamadas a modelos se pagan con los créditos del espacio de trabajo en la nube, y tus bots, chats y datos permanecen en tu servidor. Ver [Computadoras y créditos en la nube](/self-hosting/casama-link-cloud).

### ¿Puedo moverme entre Casama Cloud y mi propio servidor?

Sí. Tu espacio de trabajo se exporta por completo, y los bots, habilidades y rutinas se pueden compartir como archivos y paquetes. Ver [Plantillas, compartir e importar](/guide/sharing).

## Casama Link y Páginas

### ¿Qué es Casama Link?

Casama Link conecta un servidor de Casama que ejecutas por tu cuenta con un espacio de trabajo en Casama Cloud. Tiene dos partes y puedes usar una o ambas. El acceso remoto le da a tu servidor una dirección que tu teléfono puede alcanzar, inicio de sesión escaneando un código y notificaciones en las apps de tienda. Las computadoras y créditos en la nube permiten a tus bots usar las computadoras y modelos de Casama Cloud.

De cualquier manera, tus bots, chats, memoria y archivos se quedan en tu servidor. Ver [Casama Link](/guide/casama-link).

### ¿Casama Link es gratis?

El acceso remoto es gratis en todos los planes: la dirección, el inicio de sesión con código QR y las notificaciones. El video en vivo de la computadora de un bot fuera de la computadora que ejecuta el servidor viene desde Plus; en Gratis ves una captura de pantalla aproximadamente cada segundo. Gratis y Plus vinculan un servidor, Pro tres y Max diez.

Las computadoras en la nube y las llamadas a modelos se facturan a los créditos del espacio de trabajo en la nube. Ver [Servidores por plan](/self-hosting/remote-access#servers-per-plan).

### ¿Qué es una página?

Una página es una pequeña página web que un bot publica para ti: un informe, un panel, un seguimiento, un sitio o un juego. Pide una cuando una respuesta funciona mejor como algo que puedas mirar, guardar, jugar o compartir que como un mensaje de chat. Las páginas se abren en tu navegador, permanecen privadas hasta que las compartes, pueden actualizarse solas según un horario y se guardan en la Biblioteca. Ver [Páginas](/guide/pages).

### ¿Cómo comparto algo que creó un bot?

Ábrelo en la Biblioteca y, en **Quién puede verlo**, elige **Solo yo**, **Espacio de trabajo** o **Cualquiera con el enlace**. Un enlace público se abre para cualquiera sin iniciar sesión y queda oculto de los buscadores. En Casama Cloud, las páginas compartidas se abren en `share.casama.page`.

Para retirar un enlace, cámbialo a **Solo yo** o **Espacio de trabajo**; el enlace anterior deja de funcionar y volverlo público otra vez genera uno nuevo. Ver [Comparte lo que crean los bots](/guide/sharing#share-what-bots-make).

## Desarrollar sobre Casama

### ¿Hay una API?

Sí. Todo lo que hacen las apps pasa por una API HTTP documentada, con una CLI y SDK para TypeScript y Dart. Ver [API HTTP](/develop/api) y la [referencia de la API](/api/).

### ¿Puedo ampliar lo que pueden hacer los bots?

Sí: conecta servidores MCP, escribe [plugins](/develop/plugins) (habilidades más servidores de herramientas), comparte bots completos y sus rutinas como [paquetes](/develop/packs), comparte [plantillas de bots](/develop/bot-templates) o llama a otros agentes mediante [A2A](/develop/a2a).

### ¿Mi agente de programación puede aprender Casama?

Sí. Dale el kit de agentes (habilidades para plugins, la API y más) y el servidor MCP de la documentación, o apúntalo a [llms.txt](https://docs.casama.ai/llms.txt). No hace falta cuenta. Ver [Construye con agentes de IA](/develop/agents).

### ¿Puede un bot pasarle trabajo a un agente de programación?

Sí. Un bot puede entregar una tarea de programación a un agente de código como Claude Code, Codex o Cursor, y volver con un resumen y los archivos que cambiaron. El agente puede ejecutarse en tu propia computadora con tus propias sesiones iniciadas, en la computadora del bot o como uno de los agentes en la nube de Cursor. Ver [Agentes de código](/guide/coding-agents).

### ¿Cómo puedo contribuir?

Lee [Contribuir a Casama](/develop/contributing) y [Cómo está construido Casama](/develop/architecture) para ver un mapa del código. Se agradecen reportes de errores, mejoras a la documentación y código.

## Obtener ayuda

### ¿Cómo pido ayuda dentro de la app?

Abre **Ajustes > Ayuda y soporte**. En Casama Cloud, **Casama Help** responde de inmediato: conoce estas guías y puede revisar tu cuenta y el espacio de trabajo que tienes abierto: tu plan y sus límites, compras, el uso de este mes, historial de créditos, apps conectadas y canales de chat, invitaciones y los ajustes, rutinas y errores recientes de un bot. Ve lo mismo que te mostraría la app y nunca lee tus chats. Sus respuestas pueden llevarte directo a la pantalla o página de tienda que necesitas. Cuando deba intervenir una persona, redacta el problema y lo envías a nuestro equipo de soporte con un toque; te respondemos por correo. También puedes elegir **Contactar a soporte** ahí en cualquier momento.

La misma página muestra tus **ID de soporte**. El ID de tu espacio de trabajo también es tu ID de compra en el App Store y Google Play, así que compártelo si te preguntamos por una compra.

### ¿Casama Cloud está caído?

[status.casama.ai](https://status.casama.ai) muestra si la API, la app web, el inicio de sesión y la documentación funcionan en este momento, con 90 días de disponibilidad y una nota cuando conocemos un problema. Funciona fuera de nuestros servidores, así que sigue arriba cuando ellos no. Si la app no logra conectarse a Casama Cloud, la barra superior tiene un botón **Estado** que lo abre. Para un servidor autoalojado, ver [Solución de problemas](/self-hosting/troubleshooting).

### ¿Dónde comparto una idea o una solicitud de función?

En dos lugares, y leemos ambos:

- **En la app:** **Ajustes > Ayuda y soporte > Enviar comentarios**. Elige una idea, algo que te gusta, algo que no o algo confuso. Solo el equipo de Casama lo ve.
- **En el tablero de ideas:** [ideas.casama.ai](https://ideas.casama.ai) muestra ideas en público. Vota y comenta en ellas, publica las tuyas y mira qué está planeado, en progreso o lanzado. Inicias sesión con un enlace enviado a tu correo. **Tablero de ideas** en Ayuda y soporte también lo abre.

¿Desarrollas sobre Casama (la API, plugins, autoalojamiento)? Usa [GitHub Discussions](https://github.com/casama-ai/casama/discussions) para preguntas e ideas, e [Issues](https://github.com/casama-ai/casama/issues) para errores.

### ¿Cómo contacto al equipo de Casama?

| Para                              | Correo                                         |
| -------------------------------- | --------------------------------------------- |
| Cualquier otra cosa, o si no tienes certeza       | [hello@casama.ai](mailto:hello@casama.ai)       |
| Ayuda con las apps o tu cuenta | [support@casama.ai](mailto:support@casama.ai) |
| Planes y facturas               | [billing@casama.ai](mailto:billing@casama.ai)   |
| Tus datos y solicitudes de privacidad   | [privacy@casama.ai](mailto:privacy@casama.ai)   |
| Problemas de seguridad                  | [security@casama.ai](mailto:security@casama.ai) (ver `SECURITY.md`) |

Todas están en la [página de contacto](https://casama.ai/contact).
