# Un navegador que tus bots pueden usar en tu teléfono, tu Mac o tu computadora con Linux

Tus bots ya navegan en su propia computadora. En iPhone, iPad, Android, Mac (macOS 14 y posterior) y Linux (con WebKitGTK 4.1, 2.40 o más reciente), también pueden usar un pequeño navegador dentro de Casama mientras tú miras.

<ReelStrip :ids="['a1', 'a11', 'a16', 'b9']" />

## Cuándo se usa

Para la investigación normal y las rutinas en segundo plano, los bots siguen usando su propia computadora para poder trabajar mientras haces otras cosas. Casama usa u ofrece el navegador de tu dispositivo cuando ayuda:

- **Lo pides tú.** Di “abre booking.com en mi teléfono”, “en mi Mac”, “en mi computadora” o “aquí”.
- **Un sitio necesita que inicies sesión o bloquea la computadora del bot.** Casama muestra una tarjeta de **Elección de navegador** en el chat: **En este teléfono / En esta Mac / En esta computadora**, **En tu Chrome** (si Casama para Chrome está en línea) o **En la computadora de tu bot**, con **Recordar para este sitio**. Incluso cuando un sitio usa una página de bloqueo que Casama no reconoció automáticamente, el bot ofrece esta tarjeta para que decidas tú.
- **Un sitio que recordaste para este dispositivo.** Cuando eliges “Recordar para este sitio” (o agregas un sitio en Ajustes), tus bots lo abren ahí directamente sin preguntar.
- **Elegiste “Siempre este dispositivo”.** Entonces cada página que un bot abre en un chat que tienes abierto va a este navegador, así que ves todo lo que hace. Su propia computadora solo se usa cuando la pides, para lo que este navegador no puede hacer o cuando no estás en el chat (las rutinas siguen ejecutándose ahí).

## El botón del navegador

Hay un **botón con un globo** en la barra superior del chat de un bot, junto al botón de llamada, siempre que el navegador de este dispositivo esté listo. Tócalo para abrir el navegador: la página que está usando un bot o, si no, tu propia navegación con un campo de dirección. Mantenlo presionado (clic derecho en una computadora) para ver **Los bots navegan aquí**, el mismo interruptor que **Siempre este dispositivo** en Ajustes. El botón se colorea mientras está activado.

Si tienes el mismo chat abierto en más de un dispositivo (por ejemplo, tu teléfono y tu Mac o tu computadora con Linux), Casama abre el navegador integrado en el dispositivo desde el que enviaste tu último mensaje.

## Configuración y ajustes

No hay un paso manual de vinculación: en cuanto inicias sesión en un teléfono, una Mac o una computadora con Linux compatibles, queda listo para todos tus bots. Puedes ajustarlo en cualquier momento en **Ajustes → Conexiones del dispositivo → Navegador en este teléfono** (o **Navegador en esta Mac** / **Navegador en esta computadora**):

- **Cuando un bot necesita un navegador:** **Siempre este dispositivo**, **Preguntar cuando ayude** (predeterminado), **Siempre la computadora del bot** o **Preferir este dispositivo** (solo inicios de sesión y sitios bloqueados).
- **Bots que pueden usarlo:** **Todos tus bots** (predeterminado), o desactívalo para elegir bots individuales.
- **Sitios:** ver y quitar los sitios recordados (**Siempre**, **Computadora del bot (no preguntar)** o **Nunca**).
- **Iniciar sesión en un sitio:** abre un sitio tú mismo, inicia sesión y toca **Permitir que mis bots usen este sitio**. Nada de lo que navegas por tu cuenta se envía a ningún lado.
- **Borrar datos de navegación:** cierra la sesión de este navegador en todos los sitios.

## Mientras un bot trabaja ahí

- En los teléfonos y las ventanas estrechas, una pequeña tarjeta en el chat muestra la página; tócala para verla completa. En las pantallas anchas (tablets, Mac y Linux), el navegador se abre en el panel lateral junto al chat, con botones de ícono para **Tomar el control**, **Devolver el control** y **Detener**.
- Mientras un bot maneja la página, un marco luminoso del color de tu marca rodea la página y el cursor del bot muestra dónde hace clic y escribe. Cuando el bot se detiene para preguntar o cederte el control, el marco se vuelve ámbar fijo. (Con Reducir movimiento activado, el marco se queda fijo).
- **Toca o haz clic en la página y el bot se pausa.** Toca **Devolver el control** cuando termines.
- Antes de un paso que envía, publica, elimina, comparte o inicia sesión, el bot pregunta. Cuando tu mensaje le pidió registrarte o iniciar sesión (“regístrame en sitegpt.ai”), eso cuenta como tu sí para el botón de registro o de inicio de sesión del sitio que abrió para eso, solo en esa ejecución; todo lo demás sigue preguntando.
- **Inicio de sesión:** cuando un sitio pide datos de acceso, el bot muestra una tarjeta de inicio de sesión con **Iniciar sesión en la página** (tomas el control y los escribes tú) o **Compartir inicio de sesión** (se guardan en la bóveda para ese bot y ese sitio, y Casama los completa solo en el host de ese sitio; el bot nunca ve la contraseña). Google, Apple, Microsoft y PayPal siempre te piden que inicies sesión en la página tú mismo.
- Las compras y los cambios de contraseña los terminas tú: el bot se detiene y te dice qué falta.
- Los números de tarjeta los escribes tú. **Códigos por correo:** cuando un sitio envía por correo un código de un solo uso mientras el bot te registra, el bot puede encontrarlo en su propio buzón, en tu Gmail u Outlook conectado o en un código que escribiste en el chat. Casama lo completa en el sitio que lo envió, una vez, durante esa ejecución; nunca va a otro sitio, y el bot nunca lo ve. Cualquier otro campo de código lo escribes tú.
- **Tu turno:** cuando un paso te necesita, el bot primero dice en el chat qué hacer (por ejemplo, “Escribe en el recuadro el código de tu correo y luego toca Devolver el control”), la página muestra la misma línea y el bot espera a **Devolver el control**. Te pide cada campo una sola vez.
- Un bot nunca ve contraseñas, números de tarjeta ni códigos. En sus respuestas, el correo y el teléfono de tu propia cuenta aparecen como “tu correo” y “tu teléfono”.
- **Detener** lo termina al instante.

## Bueno saber

- **Teléfonos:** funciona mientras ese chat está abierto en pantalla, y mantiene encendida la pantalla de tu teléfono mientras el bot trabaja. Si tu conexión se cae un momento o cambias de app un instante, Casama espera hasta 30 segundos a que vuelva el dispositivo antes de detenerse.
- **Mac y Linux:** funciona mientras la ventana de Casama está abierta, aunque esté detrás de otra app. Cerrar o minimizar la ventana, o salir de la app, lo detiene. Mac requiere **macOS 14 o posterior**; Linux usa **WebKitGTK 4.1 (2.40 o más reciente)** de la computadora y arranca normalmente sin él (Ajustes → Conexiones del dispositivo muestra el comando de instalación para tu distribución si no está instalado). En Linux con X11, la página en vivo se muestra integrada con un cursor nativo; en Wayland, la vista muestra capturas en vivo y abre una ventana aparte cuando tomas el control o inicias sesión.
- **Windows:** usa [Casama para Chrome](/guide/chrome) para tu propio navegador con sesión iniciada.
- Los inicios de sesión se quedan en el almacén de cookies propio de Casama en tu dispositivo; no se comparten los inicios de sesión de Safari ni de Chrome.
- Los sitios de bancos, salud, administradores de contraseñas e identificación oficial siguen bloqueados salvo que actives un tipo, y entonces cada visita pregunta.
- Al cerrar sesión, tu dispositivo se desvincula automáticamente. Los administradores del espacio de trabajo pueden desactivar la función en **Ajustes del espacio de trabajo → Privacidad**.

## Relacionado

- [Computadoras](/guide/computers)
- [Tu propia computadora](/guide/companion)
- [Casama para Chrome](/guide/chrome)
- [Privacidad y seguridad](/guide/privacy)
