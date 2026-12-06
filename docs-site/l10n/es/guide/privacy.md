# Privacidad y seguridad

Tus chats, recuerdos y archivos te pertenecen. Esta página explica cómo exportar tus datos, eliminar tu cuenta, controlar cuánto tiempo se guarda el historial de ejecuciones, cifrar el contenido del espacio de trabajo y proteger tu inicio de sesión. También explica qué es lo que Casama nunca envía a un modelo ni a ningún otro lugar.

<ReelEmbed id="g7" />

## Tarjetas en vivo

Las tarjetas en vivo del clima, precios, tipos de cambio y otras les piden a servicios de datos públicos solo lo que se consulta (un lugar redondeado a aproximadamente un kilómetro, un símbolo bursátil, una moneda, una palabra; para tarifas de vuelos, los lugares, las fechas y el número de pasajeros; para un envío, su número de seguimiento), nunca tu nombre, tu cuenta ni tu chat. Un seguimiento de precios guarda el viaje y el último precio en el servidor de Casama hasta que termina, y las comprobaciones solo envían el viaje. Cuando una tarjeta de tarifas indica que sus enlaces son de afiliados, **Reservar** abre primero el enlace de la red de afiliados, así que esa red ve el toque antes de que se abra el sitio de reservas. **Comparar en Aviasales** funciona igual: abre el enlace de la red de afiliados con el viaje (lugares, fechas, pasajeros y clase) y luego Aviasales. Tu ciudad para las tarjetas (**Ajustes > Tarjetas**) es una ciudad, no una dirección. Consulta [Tarjetas en vivo](/guide/live-cards).

## Reportar o bloquear

Si la respuesta de un bot es dañina, mantenla presionada (o haz clic derecho en una computadora) y elige **Reportar respuesta**. También puedes reportar un bot compartido con tu equipo desde su perfil, un elemento de la galería desde su página y a una persona desde **Ajustes > Personas**. Los reportes llegan a quienes administran el servidor, que revisan cada uno y pueden retirar contenido o suspender un espacio de trabajo.

Toca a una persona en **Ajustes > Personas** y elige **Bloquear**. Las personas bloqueadas no pueden invitarte a un espacio de trabajo, y reportar a alguien también lo bloquea. Ve y deshaz los bloqueos en **Ajustes > Privacidad > Personas bloqueadas**.

## Exportar tus datos

1. Abre **Ajustes** y, en **Inicio de sesión y seguridad**, toca **Privacidad**.
2. En **Tus datos**, toca **Exportar mis datos**.
3. Guarda o comparte el archivo ZIP. La app muestra **Exportación lista** con su tamaño.

Desde la CLI:

```sh
casama account export              # writes casama-export-<date>.zip
casama account export -o my-data.zip
```

La exportación se crea con tus propios permisos, así que contiene exactamente lo que puedes ver. Contiene `account.json`, `workspaces.json` y una carpeta por espacio de trabajo con archivos JSON de bots, conversaciones, mensajes, adjuntos, ejecuciones y sus eventos, aprobaciones, recuerdos, habilidades, rutinas, tickets, computadoras, puntos de restauración, conexiones, uso, registros de facturación, miembros y el registro de auditoría.

Nunca contiene valores secretos, claves de modelo, hashes de tokens, tokens push de dispositivos, vectores de memoria ni audio de voz. Los secretos y las claves aparecen solo por nombre.

La exportación no incluye lo que los bots crearon en la [Biblioteca](/guide/library), como páginas, imágenes y archivos guardados. Ábrelos o descárgalos desde la Biblioteca. Para conservar un chat, expórtalo por separado como Markdown o JSON (`GET /v1/conversations/{id}/export`).

## Eliminar tu cuenta

1. Abre **Ajustes → Privacidad**.
2. En **Zona de peligro**, toca **Eliminar mi cuenta**.
3. Escribe tu correo para confirmar.

Se cierra tu sesión en todas partes a la vez, tus dispositivos dejan de recibir notificaciones push y la app muestra la fecha en que se borrarán tus datos. Desde la CLI:

```sh
casama account delete --confirm ana@example.com
```

### Qué se elimina

| Qué | Cuándo |
| --- | --- |
| Tus sesiones, dispositivos push y datos compartidos de dispositivos | De inmediato |
| Las renovaciones de los planes que pagas en la web | De inmediato (consulta [Planes de pago](#paid-plans)) |
| Los espacios de trabajo donde eres el único propietario, con sus bots, chats y computadoras (incluidas las instantáneas de las computadoras) | Después del periodo de gracia |
| Tu cuenta | Después del periodo de gracia |
| Tu membresía en espacios de trabajo que tienen otro propietario | Después del periodo de gracia; el espacio de trabajo y sus datos se quedan |

El periodo de gracia lo define el servidor con `ACCOUNT_DELETION_GRACE_DAYS` (de 0 a 30 días, 7 de forma predeterminada). La pantalla de confirmación muestra la fecha exacta.

::: warning
Un espacio de trabajo en el que eres el único propietario se elimina con tu cuenta, aunque otras personas lo usen. Todavía no hay una pantalla para hacer propietario a otra persona, así que pide ayuda antes si el espacio de trabajo debe quedarse.
:::

### Planes de pago

- **Los planes comprados en la web se cancelan por ti.** Esto incluye los espacios de trabajo de los que solo tú eres propietario y cualquier otro plan facturado a tu dirección de correo. El plan no se renovará, y una prueba gratis no se convertirá en un cobro. Los pagos ya hechos no se reembolsan. Un pago que todavía está fallando o en espera se cancela de inmediato.
- **Los planes comprados en App Store o Google Play siguen cobrándose hasta que los canceles ahí.** Solo tú puedes cancelarlos. Al eliminar tu cuenta se te indica cuáles siguen renovándose, con un enlace, y el correo de confirmación lo repite: [suscripciones de App Store](https://apps.apple.com/account/subscriptions) o [suscripciones de Google Play](https://play.google.com/store/account/subscriptions?package=ai.casama.app). Esta lista incluye los espacios de trabajo de los que solo tú eres propietario, así que si compraste un plan para un espacio de trabajo compartido, revisa también tu tienda.

Recibes un correo que confirma la eliminación, con la fecha en que se borrarán tus datos.

## Imágenes

Las fotos de perfil y las imágenes de los bots se recortan en tu dispositivo. El servidor quita sus metadatos (la cámara, el lugar donde se tomó una foto) antes de guardarlas, y solo las sirve en una dirección que cambia con cada imagen nueva y que solo se da a las personas que pueden ver el perfil o el bot. Un bot conserva sus últimas cinco imágenes y las copias sin recortar de las dos más recientes (para **Volver a recortar**); se eliminan con el bot. Consulta [Ponle una imagen a tu bot](/guide/bots#give-your-bot-a-picture).

## Cuentas inactivas

Un espacio de trabajo que nadie ha usado durante 30 días entra en reposo: sus rutinas, seguimientos, sincronizaciones programadas y ejecuciones activadas por correo se pausan, y no se elimina nada. Se reactiva cuando un miembro abre Casama, alguien le escribe al bot en una app de chat conectada o se usa la clave de API del espacio de trabajo. Las rutinas siguen desde su próxima hora, sin ejecuciones para ponerse al día. El correo a la dirección de un bot cuenta como uso cuando viene de los remitentes permitidos del bot y el dominio del remitente lo confirma, la misma comprobación que decide si el bot responde. El correo desde la dirección de tu propia cuenta cuenta como que tú usas Casama. El correo de desconocidos, o el correo sin confirmar, nunca cuenta; mientras un espacio de trabajo está en reposo, se guarda pero no inicia nada.

Dos pasos posteriores eliminan datos. Después de 6 meses sin uso, se quitan los archivos guardados de las computadoras del espacio de trabajo (la computadora sigue ahí y empieza de cero). Después de 12 meses sin que la persona use Casama (24 meses si alguna vez pagó), la cuenta se elimina mediante la eliminación de cuenta normal, seguida de un periodo de gracia de 7 días en el que iniciar sesión la cancela.

En un servidor autoalojado todo está en **Off** de forma predeterminada. El propietario de la instancia pone cada paso en **Off**, **Report** u **On** en **Admin → Overview → Inactive accounts**. **Report** solo cuenta lo que pasaría, y la tarjeta muestra los números. **Admin → Users** muestra el estado de cada cuenta y tiene un interruptor **Keep**. Un paso en **On** solo actúa 14 días después de que el propietario presione **Email everyone about the rule**. La tarea se ejecuta todos los días a las 04:05 UTC.

Nunca se tocan los espacios de trabajo de pago, las concesiones activas del plan Gratis, los créditos comprados sin vencer, las cuentas que tienen un dominio comprado a través de Casama, los administradores de la instancia, las cuentas marcadas con **Keep**, los autores de elementos de la galería ni los espacios de trabajo con un reporte de contenido abierto.

## Conservación del historial de ejecuciones

Cada ejecución guarda un historial de eventos: llamadas a herramientas, salidas y errores. Los propietarios y administradores del espacio de trabajo eligen cuánto tiempo conservarlo.

1. Abre **Ajustes → Privacidad**.
2. En **Espacio de trabajo**, configura **Conservar historial de ejecuciones durante**: 30, 90, 180, 365 o 730 días.

El valor predeterminado es 180 días. Los eventos de ejecución más antiguos se eliminan automáticamente cada día. Con la API puedes poner cualquier valor de 7 a 3650 días (`run_event_retention_days`).

El correo a la [dirección de correo](/guide/bot-email) de un bot se guarda como el contenido de los chats: sellado de la misma forma, eliminado con el espacio de trabajo y nunca usado para analíticas. El correo de desconocidos vence a los 30 días. Liberar una dirección elimina su correo después de 30 días, y eliminar el bot, el espacio de trabajo o la cuenta lo elimina junto con el resto de los datos.

## Cifrar el contenido del espacio de trabajo

Los propietarios del espacio de trabajo pueden cifrar el contenido antes de que se guarde en la base de datos, con una clave que pertenece al espacio de trabajo.

1. Abre **Ajustes → Ajustes del espacio de trabajo**.
2. En **Cifrar contenido**, toca **Activar** y confirma.

El estado muestra **Activando: cifrando lo que ya está guardado** mientras el contenido existente se cifra en segundo plano, y luego **Activado, con la clave del servidor** o **Activado, con AWS KMS**. Al desactivarlo, todo se descifra de la misma forma y luego se elimina la clave cuando ya nada la usa.

Qué se cifra: mensajes, detalles de los eventos de ejecución, recuerdos, resúmenes de conversaciones, tickets y sus comentarios, páginas (con sus versiones) y el texto del conocimiento.

Qué cambia cuando está activado:

- La búsqueda por palabras exactas ya no encuentra texto dentro del contenido cifrado. Los títulos y nombres siguen coincidiendo, y la búsqueda en la memoria y el conocimiento sigue funcionando por significado.
- Si se elimina el espacio de trabajo, su clave se destruye y el contenido no se puede recuperar.
- No tienes que guardar ni copiar ninguna clave. Casama crea la clave del espacio de trabajo y la envuelve con la clave del servidor.

Para rotarla, toca **Rotar clave**. Esto vuelve a envolver la clave del espacio de trabajo con la clave actual del servidor; el contenido sigue siendo legible y no se vuelve a cifrar nada.

Si crees que se filtró una copia de la base de datos, rotar no basta: quien tenga la copia y la clave anterior del servidor todavía podría abrirla. En su lugar, un propietario puede reemplazar la clave del espacio de trabajo con la API (`POST /v1/orgs/{id}/encryption/replace-key`). El contenido nuevo usa la clave nueva al instante, y el existente pasa a ella en segundo plano; todo sigue siendo legible mientras tanto. Esto también reemplaza las claves de Sobre ti de los miembros del espacio de trabajo. En un servidor autoalojado, el propietario de la instancia puede reemplazar todas las claves del servidor a la vez. Todavía no hay un botón para esto en la app.

::: tip Autoalojamiento
El cifrado necesita `CONTENT_ENCRYPTION_KEY` (32 bytes, base64) o una clave de AWS KMS en el servidor. `install.sh` genera la clave en las instalaciones nuevas y la agrega en las anteriores la próxima vez que se ejecuta. Sin ella, el ajuste dice **No disponible: este servidor no tiene ninguna clave de cifrado configurada**. Consulta [Configuración](/self-hosting/configuration).
:::

## Inicio de sesión en dos pasos

El inicio de sesión en dos pasos pide un código de 6 dígitos de una app de autenticación cada vez que inicias sesión.

1. Abre **Ajustes → Inicio de sesión en dos pasos**.
2. Toca **Configurar una app de autenticación**.
3. Escanea el código QR con una app de autenticación (como 1Password, Google Authenticator o Authy), o escribe la **Clave de configuración**.
4. Ingresa el **Código de 6 dígitos** y toca **Verificar**.

Puedes agregar más de un autenticador con **Agregar otro autenticador**, y cambiar el nombre de cada uno o quitarlo. Si quitas tu único autenticador, se desactiva el inicio de sesión en dos pasos.

Después de ingresar tu contraseña, la app pide **Ingresa tu código** antes que nada. La CLI también pide el código, o lo toma de `casama login --code` o de la variable de entorno `CASAMA_2FA_CODE`.

Los espacios de trabajo pueden exigir el inicio de sesión en dos pasos a propietarios y administradores. Consulta [Espacios de trabajo y equipos](/guide/workspaces#require-two-step-sign-in-for-admins).

## Llaves de acceso

Una llave de acceso te permite iniciar sesión con Face ID, una huella digital o el bloqueo de pantalla, sin contraseña ni correo.

1. Abre **Ajustes** y, en **Inicio de sesión y seguridad**, toca **Llaves de acceso**.
2. Toca **Agregar llave de acceso** y sigue las indicaciones de tu dispositivo.

Cada teléfono, computadora o administrador de contraseñas guarda su propia llave de acceso. Agrega más con **Agregar otra llave de acceso**, y cambia el nombre de cada una o quítala.

## Bloqueo de la app

El bloqueo de la app te pide desbloquear Casama al abrirla y después de un tiempo sin usarla, para que nadie que tenga tu teléfono desbloqueado o esté frente a tu computadora pueda leer tus chats.

1. Abre **Ajustes** y, en **Inicio de sesión y seguridad**, toca **Bloqueo de la app**.
2. Activa **Bloquear Casama** y pasa la comprobación una vez.

Lo que la desbloquea depende del dispositivo:

| Dispositivo | Se desbloquea con |
| --- | --- |
| iPhone y iPad | Face ID, Touch ID o tu código |
| Android (9 y posteriores) | Tu huella digital, rostro o bloqueo de pantalla |
| Mac | Touch ID o la contraseña de tu Mac |
| Windows | Windows Hello |
| Linux, Android 8 y dispositivos sin bloqueo de pantalla | Un PIN de 6 dígitos que eliges tú |
| Web | Una de tus [llaves de acceso](#passkeys) (Casama te ofrece agregar una) |

**Bloquear después de** define cuánto tiempo puede estar Casama sin usarse antes de volver a pedirlo: **De inmediato**, 1, 5 o 15 minutos, o 1 hora. Sin usarse significa en segundo plano o minimizada y, en una computadora, también detrás de otras apps o mientras la computadora está en reposo o con la pantalla bloqueada.

Mientras el bloqueo está activado:

- El selector de apps muestra una portada simple en lugar de tus chats. En Android 13 y posteriores, Recientes también. En Android también puedes activar **Bloquear capturas de pantalla**, que deja a Casama fuera de las capturas de pantalla, las grabaciones de pantalla y al compartir pantalla.
- Tu inicio de sesión se guarda en el llavero del dispositivo en lugar del archivo de ajustes de la app.
- Los enlaces, lo que compartes y los toques en notificaciones siguen abriendo su página, que aparece cuando desbloqueas. Las llamadas siguen sonando, y la pantalla de bloqueo indica cuando hay una esperando.
- El notch de la Mac, la barra de menús y la bandeja de Windows y Linux no envían nada ni responden solicitudes. **Permitir**, **Denegar** y preguntarle a un bot abren Casama en su lugar. **Detener** sigue funcionando.
- Permitir y Denegar en la pantalla bloqueada de un teléfono y en las notificaciones siguen necesitando Face ID, tu código o el bloqueo de pantalla, como antes.
- Los [widgets](./widgets) solo muestran recuentos, nombres de bots y horas, y sus botones abren Casama, salvo que actives **Mostrar detalles en widgets** en Ajustes → Widgets. Un widget de **Lienzo** solo muestra el nombre y el bot de cada lienzo.
- Tu [reloj](./apple-watch) solo muestra recuentos y nombres de bots, no lo que escribieron los bots, hasta que actives **Mostrar detalles en el reloj** en Ajustes → Reloj. Un reloj tiene su propia clave, que puede responder solicitudes de riesgo bajo y medio, y nada por encima; quítala en Ajustes → Reloj.

Si no se puede desbloquear (quitaste el código del dispositivo o escribiste mal el PIN cinco veces), toca **Cerrar sesión** en la pantalla de bloqueo y vuelve a iniciar sesión. Cerrar sesión desde la pantalla de bloqueo desactiva el bloqueo en ese dispositivo. El bloqueo pertenece a una cuenta en un dispositivo: si otra persona inicia sesión en el mismo dispositivo, empieza con el bloqueo desactivado.

El bloqueo protege Casama en ese dispositivo. No cifra la copia sin conexión de tus chats que guarda la app, ni reemplaza el bloqueo de pantalla de tu dispositivo.

### Confirmar acciones riesgosas

Con **Confirmar acciones riesgosas** activado (lo predeterminado, con o sin bloqueo de la app), Casama te pide volver a desbloquear antes de:

- eliminar tu cuenta o exportar tus datos,
- crear una clave de app de IA, una clave de Casama Link o un enlace de bot,
- abrir el portal de facturación o cambiar los puestos adicionales,
- rotar la clave de cifrado del espacio de trabajo,
- permitir una solicitud de alto riesgo (denegar nunca lo pide),
- tomar el control de una computadora.

Si el dispositivo no tiene con qué pedirlo (sin bloqueo de pantalla, sin PIN, sin llave de acceso en la web), estas acciones siguen adelante sin comprobación. Una solicitud de alto riesgo permitida desde el notch de la Mac o la bandeja se abre en Casama, así que la comprobación ocurre ahí.

### Ocultar texto de la respuesta

**Ocultar texto de la respuesta**, en la misma página, hace que las notificaciones de respuesta digan qué bot respondió, sin sus palabras. Es el mismo interruptor que en **Ajustes → Notificaciones** y se aplica a todos tus dispositivos.

Los espacios de trabajo pueden exigir el bloqueo de la app. Consulta [Espacios de trabajo y equipos](/guide/workspaces#require-the-app-lock).

## Siri y Spotlight

**Llega en la próxima actualización de la app.** Las apps de las tiendas todavía no tienen Siri ni Spotlight.

En un iPhone o una Mac, Siri puede preguntarle a un bot, ejecutar una rutina y decir qué necesita tu atención (consulta [Chat](/guide/chat#siri)). En iOS 27 y macOS 27 también puede enviar o redactar un mensaje para un bot, buscar en Casama y abrir un chat. Lo que Siri lee en voz alta sale de Casama: Siri y Apple Intelligence de Apple tratan la respuesta del bot como tratan cualquier cosa que dice Siri. Siri te pide desbloquear el dispositivo primero.

- Un mensaje que envías por voz le llega al bot como cualquier mensaje que escribes.
- Con el bloqueo de la app activado, u **Ocultar texto de la respuesta** activado, Siri dice qué bot respondió, nunca lo que dijo. Con el bloqueo de la app activado, Siri no envía nada: Casama se abre detrás de su pantalla de bloqueo.
- **Ajustes → Privacidad → Mostrar en Spotlight y Siri** (activado de forma predeterminada) permite que Spotlight y Siri encuentren tus bots, rutinas y chats por nombre en este dispositivo. Solo se incluyen los nombres de los bots, los nombres de las rutinas y los títulos de los chats, nunca lo que se dice en un chat. No se incluye nada mientras el bloqueo de la app está activado, así que Siri no puede encontrar tus bots para enviarles un mensaje por voz. La lista se vacía cuando cierras sesión, cambias de espacio de trabajo o desactivas el interruptor.

## Enlaces públicos

Cualquier cosa que compartas con un enlace público la puede abrir quien tenga el enlace, sin iniciar sesión. Eso incluye los elementos de la Biblioteca, las páginas y los enlaces de chat de solo lectura. Un enlace de chat público muestra el chat como lo vio quien lo inició, y enumera los adjuntos por nombre sin servirlos. Un chat que contiene datos personales de tu dispositivo no se puede hacer público.

En los elementos de la Biblioteca y los chats, volver a hacer pública una cosa da un enlace nuevo, y el anterior deja de funcionar. Las páginas públicas y los elementos de la Biblioteca permiten que cualquiera los reporte. Después de reportes de tres personas distintas, el elemento se oculta hasta que el propietario de la instancia del servidor lo revise. Consulta [Compartir](/guide/sharing) y la [Biblioteca](/guide/library).

## Lo que los modelos nunca ven

- **Secretos.** Los bots se refieren a los secretos con marcadores de posición como `{{secret:NAME}}`. Casama escribe el valor real solo cuando una solicitud va a un host que el secreto permite, después de que el modelo escribió la llamada. Las semillas de dos pasos solo producen códigos. Los valores secretos conocidos se reemplazan por `[secret:NAME]` antes de que algo llegue al modelo, al historial de la ejecución o a los registros.
- **Claves de modelo y tokens de conexión.** Se quedan en la bóveda del servidor y los usa el servidor, no el bot.

Consulta [Autonomía, aprobaciones y reglas de acción](/guide/autonomy#untrusted-content) para ver cómo trata Casama el contenido que no es de confianza.

## Rastreo de ejecuciones

Cada ejecución recibe un id de rastreo, que se muestra en el historial de la ejecución con **Copiar**. Si el servidor ejecuta un colector de OpenTelemetry, cada ejecución, paso del modelo y llamada a herramienta se convierte en un span con el modelo, los recuentos de tokens, el costo, el nombre de la herramienta, el riesgo y el resultado. Los spans nunca llevan instrucciones, mensajes, argumentos ni resultados.

Un servidor autoalojado también puede enviar las llamadas al modelo a Langfuse para depurar. Estas incluyen la entrada y la salida del modelo, sin secretos ni claves de modelo. Los espacios de trabajo pueden excluirse con el ajuste `llm_tracing` del espacio de trabajo a través de la [API](/develop/api).

## Telemetría y analíticas de uso

- **Ping de uso:** desactivado de forma predeterminada. Un servidor autoalojado solo envía su [renovación de licencia](/self-hosting/what-goes-home), salvo que su propietario configure `TELEMETRY=on`. Entonces, una vez por semana, también envía un id de instancia aleatorio, la versión de Casama y el número de bots y usuarios activos en los últimos 7 días. Nada más. La consola de administración muestra si está activado.
- **Analíticas de producto:** en Casama Cloud, la app oficial y el servidor registran métricas de uso (vistas de pantallas, hitos completados, resúmenes de actividad diaria) en PostHog, y los mismos eventos (sin los resúmenes por espacio de trabajo) en Google Analytics 4, para mejorar la app. Google Analytics funciona sin ids de publicidad, sin Google Signals y sin personalización de anuncios. Un solo interruptor cubre ambos: puedes excluirte en cualquier momento en **Ajustes → Privacidad → Compartir datos de uso**. En los servidores autoalojados, las analíticas de producto están completamente desactivadas, salvo que el propietario del servidor configure explícitamente `PRODUCT_ANALYTICS=on` y proporcione claves de PostHog o de Google Analytics (`ANALYTICS_PROVIDERS` elige cuáles).
- **A quién se cuenta:** una persona se identifica solo por el id de su cuenta, solo en Casama Cloud y solo mientras su interruptor está activado. Los administradores del espacio de trabajo también pueden desactivar los datos de uso para todo un espacio de trabajo en **Ajustes → Privacidad → Datos de uso de este espacio de trabajo**. El trabajo automatizado (rutinas, seguimientos, apps de chat) se cuenta por espacio de trabajo, nunca como una persona activa. Eliminar tu cuenta también elimina tus analíticas.
- **En el servidor de otra persona:** la app oficial conectada a un servidor autoalojado envía informes de fallos y un ping anónimo de “la app se usó hoy” al día. Ni pantallas, ni eventos, ni id de cuenta.
- **Informes de errores:** una app envía informes de fallos a un solo servicio a la vez: Sentry, PostHog o, en las apps oficiales de iOS, Android, Wear OS y macOS, Firebase Crashlytics (Apple Watch y la extensión del navegador usan Sentry, y la extensión también puede usar PostHog). Cuál se usa puede cambiar sin actualizar la app; los informes son los mismos, sin el id de tu cuenta. Los informes nunca llevan texto de mensajes, instrucciones, secretos, datos personales del dispositivo, URL de páginas del navegador ni direcciones de correo. Desactivar **Compartir datos de uso** (o **Compartir informes de fallos** en tu reloj o en la extensión del navegador) también detiene los informes de fallos y elimina los informes de Crashlytics que aún no se enviaron. Las compilaciones que haces tú no envían nada, salvo que configures tus propias claves.
- **Los sitios web de Casama:** casama.ai, esta documentación, la galería y la página de la app web envían errores de script a Sentry: el error, la dirección de la página sin su consulta y tu navegador. No se carga nada hasta que una página falla, no se guarda nada en tu dispositivo y no se envía nada cuando tu navegador envía Do Not Track o Global Privacy Control.

## Medir nuestros anuncios

Casama se anuncia en Facebook e Instagram de Meta. Casama nunca muestra anuncios dentro de Casama. Para saber qué anuncios funcionan, el servidor de Casama Cloud le avisa a Meta cuando alguien que llegó desde uno de esos anuncios se une a la lista de espera, crea una cuenta, empieza a usar Casama, inicia una prueba o paga. Las reglas completas están en la [política de privacidad](https://casama.ai/privacy#ads).

- **Lo que recibe Meta:** el nombre y la hora del paso, y en un pago su monto y moneda. En una visita al sitio web, también el id de clic del anuncio (`fbclid`), la dirección IP y el navegador. En las apps de iPhone, iPad y Android, el id anónimo de Meta para la app y datos de la app y del dispositivo; en Android también el referente de instalación de Google Play y, mientras el interruptor está activado, el ID de publicidad a través del SDK de Meta; en iPhone y iPad, el identificador de publicidad a través del SDK de Meta solo después de que permitas el rastreo.
- **El SDK de Meta** en las apps de iPhone, iPad y Android solo informa las instalaciones y las aperturas de la app.
- **iPhone y iPad preguntan primero.** Una vez, después de las primeras pantallas de configuración, la app muestra el aviso de rastreo de Apple. Solo después de **Permitir** se ejecuta el SDK de Meta y el servidor le informa a Meta sobre tus pasos. Después de **Pedir a la app que no rastree** (o sin respuesta), no le llega nada sobre ti a Meta por ninguna vía. La app igual informa su instalación a SKAdNetwork de Apple, que solo da totales anónimos. Cambia la respuesta en la app Configuración (Casama → Permitir rastreo); **Ajustes → Privacidad → Permitir rastreo** en Casama la muestra.
- **Lo que Meta nunca recibe:** nombres, direcciones de correo (con hash o sin él), chats, archivos, contenido de bots o espacios de trabajo, datos del dispositivo, datos de salud ni datos de usuario de Google.
- **Cuándo no se envía nada a Meta:** en el EEE, el Reino Unido y Suiza; desde la app de iPhone y iPad sin Permitir; desde las apps de Mac, Windows, Linux y reloj y la extensión del navegador; desde servidores autoalojados y compilaciones de la comunidad; cuando un navegador envía Global Privacy Control o Do Not Track.
- **El interruptor:** **Ajustes → Privacidad → Ayudar a medir nuestros anuncios**, activado de forma predeterminada donde la ley lo permite. Desactivar **Compartir datos de uso** también lo desactiva, igual que si un administrador del espacio de trabajo desactiva los datos de uso para el espacio de trabajo.
- **casama.ai** sigue sin poner cookies y sin ejecutar scripts de anuncios ni de rastreo: no hay Meta Pixel. El sitio guarda las etiquetas con las que llegó una visita (`utm_*`, `fbclid`) y el nombre del host del sitio de referencia en el almacenamiento de sesión de la pestaña, y las pasa cuando te unes a la lista de espera o abres la app.

## Límites

- La app no tiene una pantalla para cambiar los roles de los miembros, así que todavía no es posible hacer propietario a otra persona en la app antes de eliminar tu cuenta.
- Una eliminación no se puede deshacer desde la app una vez solicitada.
- La exclusión de `llm_tracing` no tiene interruptor en la app.

## Prevención de abusos del plan gratis

Casama Cloud guarda hashes con clave de direcciones de correo normalizadas, dominios de correo propios, identificadores de instalación de la app e identificadores de cuentas OAuth para evitar reclamos gratis repetidos y autorreferidos. Guarda direcciones IP y prefijos de red con hash hasta por 30 días. Los hashes de reclamos pueden conservarse después de eliminar la cuenta para evitar reclamos duplicados. Los servidores autoalojados no ejecutan estas comprobaciones de Cloud.

## Preguntas sobre tus datos

Escribe a [privacy@casama.ai](mailto:privacy@casama.ai) para preguntas o solicitudes de privacidad sobre los datos que guarda Casama Cloud. En un servidor autoalojado, pregúntale a quien lo administra.

## Relacionado

- [Espacios de trabajo y equipos](/guide/workspaces)
- [Autonomía, aprobaciones y reglas de acción](/guide/autonomy)
- [Memoria](/guide/memory)
- [Configuración del autoalojamiento](/self-hosting/configuration)
- [Operaciones](/self-hosting/operations)
