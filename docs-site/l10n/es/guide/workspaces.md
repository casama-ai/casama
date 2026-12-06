# Espacios de trabajo y equipos

Un espacio de trabajo contiene tus bots, sus computadoras, la memoria, las conexiones, los secretos, la facturación y las personas con las que trabajas. Usa espacios de trabajo separados para mantener las cosas aparte, como el trabajo y la casa, o uno por equipo. No se comparte nada entre espacios de trabajo.

## Crear espacios de trabajo y cambiar entre ellos

Tu primer espacio de trabajo se crea para ti la primera vez que inicias sesión, con tu nombre (por ejemplo “Espacio de Ana”). Si más tarde cambias tu nombre en **Ajustes → Sobre ti**, un espacio de trabajo que todavía tiene el nombre que le dio Casama se renombra para que coincida. Un nombre que elegiste tú nunca se cambia.

El selector de espacios de trabajo está en la parte superior de la barra lateral en pantallas grandes, en la barra de navegación en las medianas y en el encabezado en los teléfonos. Un punto en él significa que otro espacio de trabajo tiene aprobaciones pendientes o notificaciones sin leer.

Para crear uno:

1. Abre el selector de espacios de trabajo.
2. Toca **Nuevo espacio de trabajo**.
3. Escribe un **Nombre del espacio de trabajo**, elige un **Ícono** y un **Color**, y confirma.

Te conviertes en el propietario del espacio de trabajo. Para cambiar, abre el selector y elige un espacio de trabajo. La app recuerda tu elección en cada dispositivo.

Desde la CLI:

```sh
casama org create "Anna's team"
casama org list
casama org use <slug>  # the default workspace for other commands
```

Para cambiarle el nombre a un espacio de trabajo o cambiar su aspecto, un propietario o administrador abre **Ajustes → Ajustes del espacio de trabajo**.

## Roles

Cada miembro tiene un rol: **Propietario**, **Administrador** o **Miembro**. Cada rol puede hacer todo lo que puede hacer el rol inferior.

| Rol | Qué puede hacer |
| --- | --- |
| **Miembro** | Crear bots y gestionar los que creó; usar los bots del equipo; responder aprobaciones de los bots que puede usar; ver el uso y el plan; gestionar sus propias horas de silencio, su inicio de sesión en dos pasos y sus datos |
| **Administrador** | Invitar personas (por enlace, código o correo) como miembros o administradores; aprobar solicitudes para unirse; abrir el espacio de trabajo a su dominio de correo; cambiar el nombre y el aspecto del espacio de trabajo; gestionar todos los bots del equipo; agregar reglas de acción del espacio de trabajo; definir la conservación del historial de ejecuciones; exigir el inicio de sesión en dos pasos; gestionar los ajustes del espacio de trabajo, como que los bots hablen entre sí, las llamadas telefónicas, dónde se guardan los secretos y la memoria, las conexiones con apps de IA y los archivos del espacio de trabajo; comprar planes y créditos y crear claves de Casama Link en Casama Cloud |
| **Propietario** | Todo lo anterior, además de activar el cifrado y configurar los pagos |

En un servidor [autoalojado](/self-hosting/), una licencia personal tiene un miembro. Invitar a una segunda persona, y compartir un espacio de trabajo, necesitan una [licencia empresarial](/self-hosting/licenses).

Un espacio de trabajo siempre tiene al menos un propietario. Solo un propietario puede hacer propietario a otra persona, y todavía no hay una pantalla para eso (consulta [Límites](#limits)). Los bots privados solo los ven la persona que los creó y las personas con las que los comparte. Consulta [Compartir](/guide/sharing).

## Invitar personas

Los propietarios y administradores invitan personas desde **Ajustes → Personas**. El selector de espacios de trabajo tiene un atajo, **Invitar personas**. Los miembros también pueden abrir **Personas** para ver quién está en el espacio de trabajo.

### El enlace de invitación

Cada espacio de trabajo tiene un enlace de invitación permanente. Cualquiera que lo abra puede unirse como miembro.

1. Abre **Ajustes → Personas**.
2. En **Enlace de invitación**, toca **Copiar enlace** o **Compartir**. Para invitar a alguien que está contigo, o para pasar de tu computadora a tu teléfono, toca **Código QR** y deja que lo escanee.

El enlace no cambia, así que puedes volver a copiarlo cuando lo necesites. Para que deje de funcionar, toca **Restablecer enlace**. El enlace anterior deja de funcionar al instante y recibes uno nuevo; las personas que ya están siguen dentro.

Activa **Preguntarme antes de que la gente se una** para que el enlace sea seguro de publicar en un lugar semipúblico. Quienes lo usen piden unirse, y su solicitud espera en **Esperando para unirse**, donde un propietario o administrador toca **Aprobar** o **Rechazar**. Los administradores reciben una notificación por cada solicitud.

### Un código de invitación

Para leerlo en voz alta en una llamada o escribirlo en otro dispositivo, toca **Obtener un código**. Recibes un código corto como `7F3Q-9XWD`. Funciona durante 48 horas y no es exigente con cómo se escribe: minúsculas, espacios o la letra O en lugar de un cero funcionan. Los códigos omiten las letras que se parecen.

### Por correo

1. En **Invitar por correo**, pega una o más direcciones, separadas por comas o saltos de línea.
2. Activa **Invitar como administradores** si deben ser administradores.
3. Toca **Enviar invitación** (o **Enviar 3 invitaciones**).

Lo que pasa después depende de si el servidor puede enviar correos:

- **Con el correo configurado**, cada persona recibe un correo con un enlace. Funciona durante 7 días, solo para la dirección a la que se envió.
- **Sin correo**, la app enumera a cada persona con su enlace. Cópialo y envíaselo tú.

Las invitaciones que no se aceptaron aparecen en **Invitaciones aún sin aceptar**. Abre el menú junto a una para **Enviar de nuevo** (un enlace nuevo, válido 7 días más) o **Cancelar invitación**.

Desde la CLI:

```sh
casama org invite ada@example.com --role admin   # the default workspace, or --org <slug>
```

### Unirse por dominio de correo

Si iniciaste sesión con un correo de trabajo verificado, activa **Cualquier persona con un correo verificado @example.com puede unirse** en **Unirse por dominio de correo**. Las personas con una dirección verificada en ese dominio ven el espacio de trabajo sin invitación: a las personas nuevas se les ofrece antes de crear su primer espacio de trabajo, y todos los demás lo encuentran en **Espacios de trabajo a los que puedes unirte**, en el selector de espacios de trabajo. Los administradores reciben una notificación cuando alguien se une de esta forma.

Solo puedes abrir un espacio de trabajo a tu propio dominio, y nunca a dominios compartidos como gmail.com u outlook.com.

### Enlaces personalizados

En **Enlaces personalizados**, crea un enlace con su propio **Rol** (**Miembro** o **Administrador**), **Vence** (1, 7 o 30 días, o **Nunca**) y **Usos** (1, 5, 25 o **Ilimitados**). Cópialo o compártelo de inmediato: por seguridad, un enlace personalizado no se vuelve a mostrar. La lista muestra cada enlace y código con su rol, sus usos y si está **Revocado**; toca **Revocar** para detener uno.

### Unirse

Abre el enlace. Casama muestra primero el espacio de trabajo: su nombre, quién te invitó, cuántos miembros tiene y el rol que tendrías. Toca **Unirse** (o **Pedir unirse** cuando un administrador aprueba a las personas nuevas). Después de unirte, llegas a una página de bienvenida con los bots del espacio de trabajo.

- **Si todavía no iniciaste sesión:** toca **Inicia sesión para unirte**. Casama recuerda la invitación y la vuelve a mostrar después de que inicias sesión, aunque la app se haya reiniciado.
- **Si recibiste un código o un enlace en un mensaje:** abre el selector de espacios de trabajo, toca **Unirse con enlace o código** y pégalo o escríbelo. En los teléfonos también puedes escanear el código QR. En Android y en el escritorio, un enlace que copiaste se completa solo.
- **Si el enlace es de otro servidor:** la app ofrece cambiar a él.

La persona que creó la invitación recibe una notificación cuando te unes.

**Abrir enlaces en la app.** Cuando la app está instalada, un enlace de invitación la abre directamente una vez que el servidor publica los archivos de enlaces de la app (consulta [Configuración](/self-hosting/configuration)). Si no, el enlace abre una página en el navegador con **Abrir en Casama**. En un servidor autoalojado sin la app web, esa página la sirve la API.

## Exigir el inicio de sesión en dos pasos a los administradores

Los propietarios y administradores pueden exigir el inicio de sesión en dos pasos a todos los que tienen permisos de administrador en el espacio de trabajo.

1. Primero configura el inicio de sesión en dos pasos para ti. Consulta [Privacidad y seguridad](/guide/privacy#two-step-sign-in).
2. Abre **Ajustes → Inicio de sesión en dos pasos**.
3. En **Espacio de trabajo**, activa **Exigir inicio de sesión en dos pasos a propietarios y administradores**.

Solo puedes activarlo desde una sesión en la que iniciaste sesión con tu código, así que no puedes dejarte fuera. Una vez activado:

- Los propietarios y administradores que no iniciaron sesión con un código solo conservan acceso de miembro. Ajustes les indica que configuren el inicio de sesión en dos pasos o que vuelvan a iniciar sesión con su código.
- Los miembros no se ven afectados.

## Exigir el bloqueo de la app

Los propietarios y administradores pueden exigir el [bloqueo de la app](/guide/privacy#app-lock) en todos los dispositivos que abren Casama con el espacio de trabajo.

1. Primero activa el bloqueo de la app en tu propio dispositivo.
2. Abre **Ajustes → Bloqueo de la app**.
3. En **Espacio de trabajo**, activa **Exigir el bloqueo de la app**.

Una vez activado, un miembro cuyo dispositivo no tiene el bloqueo activado ve **Activar el bloqueo de la app** antes que cualquier otra cosa, y no puede desactivar el bloqueo mientras esté en el espacio de trabajo. Los miembros en la web necesitan una llave de acceso, así que un servidor sin llaves de acceso no se puede usar desde un navegador mientras el requisito esté activado.

El requisito lo comprueba la app. Mantiene bloqueados los dispositivos de cada miembro; no puede detener a alguien que use la API o una app más antigua.

## Inicio de sesión único empresarial (SAML)

El inicio de sesión único SAML es una función empresarial. Necesita una licencia que lo incluya (una licencia empresarial anual; en un servidor autoalojado, la clave va en `CASAMA_LICENSE_KEY` o en la app) y, al autoalojar, `SUPABASE_SERVICE_ROLE_KEY` con SAML activado en el servicio de autenticación. Sin una clave válida, los endpoints empresariales responden `402 license_required`; el resto de Casama funciona como siempre.

Los propietarios y administradores lo configuran mediante la API:

1. Obtén un registro de verificación para cada dominio de correo: `GET /v1/orgs/{id}/sso/verification?domain=example.com`.
2. Agrega el registro TXT devuelto (`casama-verification=...`) al DNS de ese dominio.
3. Registra tu proveedor de identidad con su URL de metadatos (o XML) y tus dominios:

   ```http
   POST /v1/orgs/{id}/sso
   Content-Type: application/json

   { "metadata_url": "https://idp.example.com/metadata", "domains": ["example.com"] }
   ```

4. Las personas inician sesión tocando **Continuar con SSO** en la pantalla de inicio de sesión y escribiendo su correo de trabajo. Casama las envía a tu proveedor de identidad.

`GET /v1/orgs/{id}/sso` muestra la configuración y `DELETE` la elimina. Un dominio solo puede pertenecer al SSO de un espacio de trabajo.

Con la misma licencia, los propietarios y administradores también pueden descargar el registro de auditoría del espacio de trabajo como CSV o JSON (`GET /v1/orgs/{id}/audit-log/export`, con `from`, `to` y `format=json` opcionales; los últimos 90 días de forma predeterminada).

## La consola de administración

En un servidor autoalojado, el propietario de la instancia tiene una consola de administración para todo el servidor. El propietario de la instancia es cualquier persona que figure en `INSTANCE_ADMIN_EMAILS`, o la primera persona que se registra cuando no está definida.

Abre **Ajustes → Admin console**. La consola se bloquea sola tras un breve periodo de inactividad (lo indica la cuenta regresiva) y se desbloquea con un método a la vez: el bloqueo de pantalla de tu dispositivo (incluidos Face ID, la huella digital o Touch ID / la contraseña de la Mac en las versiones firmadas para Mac), una llave de acceso, un PIN, una contraseña o un código por correo.

Las secciones se agrupan en **Dinero**, **Personas** y **Sistema** (una lista lateral con insignias de atención en pantallas anchas, o una página de inicio de resumen en los teléfonos; presiona **Cmd+K** / **Ctrl+K** para ir directo a una sección):

| Grupo | Secciones y lo que puedes hacer |
| --- | --- |
| **Overview** | Totales como bots, **Computadoras activas** y **Computadoras personales en línea**; elementos que necesitan atención; controles de cuentas inactivas; capacidad del servidor; la versión de Casama y los avisos de actualización |
| **Crecimiento** | Registros y personas activas por día, ejecuciones de bots por tipo con sus fallos, primeros pasos de las personas nuevas (crearon un bot, enviaron un mensaje, obtuvieron un resultado útil, volvieron), grupos semanales de regreso, suscriptores de pago e ingresos mensuales a precio de lista, por qué fallaron las ejecuciones y la velocidad de respuesta, en 7, 30 o 90 días. Las cuentas marcadas con **Count as team** en **Users** (y los propietarios del servidor) quedan fuera |
| **Dinero** | **Pricing** (nombres de planes, precios, límites, productos de las tiendas, paquetes de créditos y valores predeterminados del muro de pago), **Costs** (gasto por servicio, clave, app, modelo y espacio de trabajo, con exportación a CSV), **Vendors** (saldos, cuotas y fechas de renovación de los proveedores), **Resets** ([recargas guardadas](/guide/saved-resets)), **Free plans** (cortesías y códigos de regalo) y **Domains** (pedidos y renovaciones de dominios) |
| **Personas** | **Users** (cuentas, espacios de trabajo, último inicio de sesión, estado inactivo, **Keep** y **Count as team**), **Espacios de trabajo** (miembros, bots, **Editar cuotas**, **Suspender** / **Levantar suspensión**), **Lista de espera** (cola e invitaciones), **Soporte** (tickets abiertos), **Reports** (denuncias de contenido) y **Abuse** (actividad sospechosa) |
| **Sistema** | **Servicios** (estado de los servicios opcionales, **App settings** para versiones mínimas, mantenimiento, anuncios, banderas de funciones y enlaces, **Email words** para los textos de bienvenida y del resumen por correo, y límites de llamadas) |

Los avisos de actualización solo aparecen cuando el servidor define `UPDATE_CHECK_URL`; si no, el servidor nunca busca actualizaciones.

### El bot de administración

El propietario de la instancia puede dejar que uno de sus propios bots le ayude a administrar el servidor desde un chat: buscar cuentas y la lista de espera, dejar entrar a personas, bloquear y desbloquear cuentas, suspender o reactivar espacios de trabajo, gestionar las [recargas guardadas](./saved-resets.md) y dar planes gratuitos. El bot solo propone; **cada cambio espera la aprobación del propietario en la app**, digan lo que digan la autonomía del bot, el Acceso total o las reglas de acción.

Solo funciona cuando se cumple todo esto:

- `INSTANCE_ADMIN_EMAILS` está definido (la alternativa de “la primera persona que se registra” no cuenta) y el correo del propietario está confirmado;
- el propietario lo activó para ese bot (`PUT /v1/admin/admin-bot` con `{"enabled": true, "bot_id": "..."}`, o `scripts/admin-bot.sh on BOT_ID`);
- todos los miembros del espacio de trabajo del bot son propietarios de la instancia;
- es el chat individual del propietario con el bot en la app de Casama: no una rutina, un aviso, un chat de grupo, una llamada ni una app de chat como Telegram o Slack.

Las aprobaciones de administración no se pueden responder desde un reloj, un widget, una notificación, una app de chat ni un cliente MCP, y no se pueden “permitir siempre”. Cada acción vuelve a comprobar su aprobación al ejecutarse, con un máximo de 25 personas por acción y 60 acciones por hora. Cada acción queda en el registro de auditoría como `admin_bot.<action>`.

Un bloqueo de cuenta impide iniciar sesión, cierra las sesiones de la persona y suspende los espacios de trabajo de los que es la única propietaria. Los espacios de trabajo que comparte siguen funcionando para todos los demás. Desbloquearla levanta el bloqueo y esas suspensiones.

Para las recargas guardadas, el bot puede, sin preguntar, mostrar si están activadas y cada campaña con sus recuentos, las recargas y el historial de un espacio de trabajo, el registro y una vista previa de a quién llegaría un reparto y cuánto podría costar. Cada cambio muestra primero una tarjeta de aprobación: activar o desactivar las recargas guardadas y sus límites, crear una campaña (siempre con un presupuesto total), editar, programar, pausar, reanudar, cancelar o eliminar una, dar una recarga a un espacio de trabajo, y retirar o deshacer una recarga. Siguen las mismas reglas que Admin → Resets, y el registro de recargas guardadas indica qué propietario aprobó.

Para los planes gratuitos (Casama Cloud), el bot puede, sin preguntar, mostrar el interruptor, los planes gratuitos en curso y los códigos de regalo. Dar un plan, alargarlo, terminarlo, crear un código de regalo y desactivarlo o reactivarlo muestran primero una tarjeta de aprobación. Un código de regalo nuevo aparece una sola vez, en el resultado dentro del propio chat del propietario.

## Limitar quién puede registrarse

En un servidor autoalojado puedes cerrar los registros o permitir solo a ciertas personas:

- `DISABLE_SIGNUP=true` hace que el servidor funcione solo con invitación una vez que existen las primeras cuentas.
- `SIGNUP_ALLOWED_EMAILS` permite solo los correos o dominios de la lista (por ejemplo `ana@example.com,@example.com`). Se aplica a todos los métodos de inicio de sesión, incluido Google. Necesita que el hook de registro esté configurado; sin él, los registros se rechazan en lugar de quedar abiertos para todos.

Consulta [Configuración](/self-hosting/configuration).

## Límites

- **Personas** enumera a los miembros, pero cambiar el rol de alguien, quitar a un miembro o salir de un espacio de trabajo todavía no está disponible en la app ni en la CLI.
- Unirse por dominio de correo necesita una dirección de correo verificada y solo admite miembros.
- Las invitaciones incorrectas se limitan a 10 intentos en 10 minutos por persona (o por dirección, sin sesión iniciada).
- En Casama Cloud, los puestos del plan limitan cuántas personas puede tener un espacio de trabajo. Free y Plus tienen un puesto, el del propietario; Pro y Max pueden comprar más. Consulta [Uso, presupuestos y planes](/guide/usage#plans).
- En Casama Cloud, una persona puede ser propietaria de hasta cinco espacios de trabajo.
- Iniciar sesión con SSO no agrega a nadie a un espacio de trabajo. Invita a las personas como siempre.
- La configuración de SSO y la exportación del registro de auditoría no tienen pantallas en la app; usa la API.

## Relacionado

- [Privacidad y seguridad](/guide/privacy)
- [Compartir](/guide/sharing)
- [Uso, presupuestos y planes](/guide/usage)
- [Configuración del autoalojamiento](/self-hosting/configuration)
- [API](/develop/api)
