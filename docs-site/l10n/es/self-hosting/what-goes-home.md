# Qué se envía a casa

Lo que un Casama autoalojado nos envía. Tus chats, archivos y memoria se quedan en tu servidor.

## Tu servidor

Todos los servidores autoalojados, incluido el de la app de escritorio, envían por su cuenta una sola cosa a Casama: una **comprobación diaria de la licencia**. Lleva tu clave de licencia (que identifica tu cuenta de Casama o tu empresa), el id de instancia de tu servidor, la versión del motor y dos números: cuántos miembros y cuántos bots tiene el servidor. Nunca nombres, chats, archivos ni memoria. Va a `api.casama.ai` (`CASAMA_LICENSE_SERVER`) y renueva tu clave. No se puede desactivar mientras el servidor use una clave en línea. Una clave de empresa sin conexión no hace esta comprobación.

Si una comprobación falla porque no tienes conexión, no cambia nada hasta que vence la clave. Si Casama revoca una licencia, la siguiente comprobación pasa el servidor al estado vencido: tus datos se pueden seguir leyendo y exportando, y las nuevas ejecuciones de los bots se detienen.

Todo lo demás que envía el servidor está desactivado salvo que lo actives:

- **Ping de uso:** desactivado de forma predeterminada. Con `TELEMETRY=on`, el servidor envía una vez por semana un id de instancia aleatorio, la versión de Casama y la cantidad de bots y usuarios activos en los últimos 7 días.
- **Analítica de producto y reportes de errores:** desactivados salvo que configures tus propias claves. Van adonde tú los diriges.
- **`DO_NOT_TRACK=1`** desactiva todo lo opcional.

Hay un latido de estado para los servidores de empresa previsto para una versión posterior: versiones, digests de las imágenes, estado de las migraciones y estado de los servicios, nunca chats, archivos ni memoria. Estará activado de forma predeterminada, con un ajuste para desactivarlo.

## Lo que usas

Estos hablan con Casama o con otros solo por lo que hacen:

| Función | Qué sale de tu servidor | Desactivarlo |
| --- | --- | --- |
| La galería | Descarga el catálogo público de `gallery.casama.ai` y los recuentos de uso de `api.casama.ai`. Tus instalaciones no se envían | `GALLERY_URL=off`, `GALLERY_STATS_URL=off` |
| [Casama Link](/self-hosting/remote-access) | El nombre, la dirección y las comprobaciones periódicas del servidor | Desactivado hasta que lo actives |
| Notificaciones del teléfono | Las apps de las tiendas solo pueden recibir notificaciones a través del relé de push de Casama, así que una notificación para tu teléfono pasa por Casama Cloud en el camino. No se guarda nada ahí: ni los tokens de los dispositivos ni el texto | Activa las notificaciones privadas para enviarlas sin el texto |
| [Modelos de Casama Cloud](#casama-cloud-models) | Los prompts y las respuestas de los bots que cambies, de paso | Desactivado hasta que un administrador lo active |
| [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud) | Comandos de computadora y llamadas a modelos | Desactivado hasta que añadas una clave |
| [Moverte a Casama Cloud o desde Casama Cloud](#when-you-move-to-casama-cloud) | Todo el espacio de trabajo, una vez | Solo cuando inicias un traslado |
| Modelos | Tus conversaciones van al proveedor de modelos que elegiste. Un modelo local las mantiene en tu máquina | Tú eliges el modelo |
| Apps y búsqueda web | Lo que un bot envía a los servicios que conectas | Tus conexiones |

Iniciar sesión con tu cuenta de Casama para obtener una licencia es un inicio de sesión normal en Casama Cloud, cubierto por nuestra [política de privacidad](https://casama.ai/privacy).

## Modelos de Casama Cloud

Desactivado hasta que un administrador del servidor lo active en **Ajustes → Modelos → Casama Cloud**. A partir de ahí, para los bots y las tareas que lo usan:

- **Pasa de largo:** los mensajes que un bot envía al modelo, y su respuesta, pasan por Casama Cloud hasta el proveedor del modelo. Casama no los guarda.
- **Se registra:** el nombre del servidor, el modelo, el recuento de tokens y el costo. Aparecen en la factura de Cloud del espacio de trabajo que paga y en la pantalla Uso de tu servidor. Las llamadas hechas para una persona llevan un id opaco, para que pueda funcionar un límite diario por persona.
- **También se envía:** una comprobación diaria del plan, el uso restante y los puestos, y el número de miembros del servidor de la comprobación de la licencia.
- **Se queda en casa:** los bots, los chats, la memoria, los archivos y las computadoras. Las tareas que mantienen tus propias claves, como la voz en vivo, las llamadas telefónicas y el video, nunca van a Casama.

A los miembros de un servidor de empresa o de prueba se les avisa una vez, la primera vez que uno de sus bots responde a través de Casama Cloud. Desactivarlo detiene todo esto al instante. Consulta [Modelos de Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

## Cuando te mueves a Casama Cloud

Solo cuando inicias un traslado, el servidor envía el espacio de trabajo a Casama Cloud, de servidor a servidor, una vez: bots, chats y ejecuciones, memoria, rutinas, archivos, apps y sus datos, plugins, ajustes y la carpeta personal de cada computadora. Las claves de modelos y de apps de chat solo van si **Llevar mis claves** está marcado, selladas para que solo Casama Cloud pueda leerlas. Después, Casama Cloud guarda el espacio de trabajo como cualquier otro espacio de trabajo y lo factura como tal. Volver a tu propio servidor lo envía en sentido contrario. Consulta [Mover a Casama Cloud](/self-hosting/move-to-cloud).

## Las apps oficiales

Las apps de Casama conectadas a tu servidor solo envían informes de fallos y un ping anónimo al día de “la app se usó hoy”. Ni pantallas, ni eventos, ni id de cuenta. Desactivar **Ajustes → Privacidad → Compartir datos de uso** los detiene. Consulta [Privacidad y seguridad](/guide/privacy).

## Relacionado

- [Licencias](/self-hosting/licenses)
- [Mover a Casama Cloud](/self-hosting/move-to-cloud)
- [Configuración](/self-hosting/configuration#telemetry-and-observability)
- [Privacidad y seguridad](/guide/privacy)
