---
description: "Qué es Casama: colegas de IA de código abierto (bots) con sus propias computadoras Linux aisladas, memoria y horarios, que preguntan antes de cualquier cosa riesgosa."
---

# Qué es Casama

Casama te da colegas de IA, llamados bots, que siguen trabajando después de que cierras el chat. Cada bot tiene sus propias instrucciones, memoria, habilidades y una computadora Linux aislada. Puede investigar, escribir, programar, navegar y ejecutar tareas con un horario, y pregunta antes de hacer cualquier cosa riesgosa. Úsalo en Casama Cloud, o ejecútalo en tu propia computadora o servidor con tus propias claves de modelos, y accede a tus bots desde apps en todas las plataformas, la terminal, apps de chat o tus herramientas de IA para programar.

Esta página explica las ideas principales. Para probarlo, ve al [Inicio rápido](/quick-start), o explora el [directorio completo de funciones con búsqueda](https://casama.ai/features).

<figure class="casama-video"><div class="casama-video-frame"><iframe src="https://www.youtube-nocookie.com/embed/QCdp2VIByDs?rel=0" title="Casama walkthrough" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe></div></figure>

## Las ideas principales

<ReelStrip :ids="['k1', 'i3b', 'h1']" />

### Espacios de trabajo

Un **espacio de trabajo** contiene tus bots, chats, conexiones y claves de modelos. Puedes pertenecer a varios, como uno personal y otro para tu equipo. Cada persona en un espacio de trabajo tiene un rol (propietario, administrador o miembro) que decide qué puede cambiar. Consulta [Espacios de trabajo y equipos](/guide/workspaces).

### Bots

Un **bot** es un colega con:

- **Instrucciones**: quién es y cómo trabaja, escritas por ti, a partir de una personalidad, o propuestas por el propio bot en una breve entrevista de configuración.
- **Un modelo**: cualquier modelo para el que tengas una clave (incluido un modelo local o un plan de ChatGPT), con alternativas por si uno no está disponible. En Casama Cloud, Casama elige el modelo.
- **Memoria**: datos y preferencias que guarda mientras trabaja y recuerda en chats posteriores.
- **Habilidades**: instrucciones reutilizables para tareas que hace a menudo, que se cargan cuando son relevantes.
- **Una computadora**: su propia máquina aislada para archivos, código y la web.
- **Límites**: un nivel de autonomía, presupuestos y las herramientas que puede usar.

Consulta [Bots y modelos](/guide/bots).

### Chats y ejecuciones

Hablas con un bot en un **chat**. Cada bot tiene una conversación principal contigo, llamada **General**, donde llegan las preguntas rápidas, los resúmenes matutinos, los resultados de las rutinas y sus sugerencias. Los trabajos más grandes tienen sus propios **temas**, que publican un resultado de una línea en General cuando terminan. Consulta [Chatear con un bot](/guide/chat).

Cada vez que un bot trabaja en algo, a partir de un mensaje, un horario o un webhook, inicia una **ejecución**. Una ejecución es una secuencia de pasos: el modelo piensa, llama a herramientas, lee los resultados y responde. Cada paso queda registrado en el historial de la ejecución, así que puedes ver qué hizo el bot, cuánto costó y por qué. Las ejecuciones sobreviven a los reinicios: si el servidor se detiene a mitad de una ejecución, esta continúa desde su último paso terminado.

### Herramientas y riesgo

Los bots actúan mediante **herramientas**: comandos de terminal, archivos, el navegador, la memoria, conexiones con apps, servidores MCP y más. Cada herramienta tiene un nivel de riesgo (bajo, medio o alto). El ajuste de **autonomía** del bot decide qué acciones hace por su cuenta y cuáles esperan tu **aprobación**. Las aprobaciones te llegan en la app, con una notificación push, y en Telegram y Slack como botones en el chat. Consulta [Autonomía y aprobaciones](/guide/autonomy).

### Computadoras

Cada bot trabaja en una **computadora**: una máquina Linux aislada con terminal, archivos y navegador, y opcionalmente un escritorio completo. Las computadoras se suspenden cuando están inactivas y se reactivan con todo intacto. Puedes ver una en vivo, tomar el control y volver a un punto de restauración creado antes de un comando destructivo. Los bots también pueden navegar dentro de la app de Casama en tu teléfono, Mac o computadora Linux mientras miras, o trabajar en tu propia máquina mediante la app de escritorio. Consulta [Computadoras](/guide/computers), [Navegador integrado](/guide/in-app-browser) y [Tu propia computadora](/guide/companion).

### Rutinas y avisos

Una **rutina** inicia una ejecución sin ti: con un horario, cuando llega un webhook, antes o después de una reunión, cuando entra un mensaje o cuando tu teléfono indica que llegaste a algún lugar. Una rutina puede detenerse en una fecha o después de un número de ejecuciones.

Los **avisos** permiten que un bot dé el primer paso. Envía un resumen matutino, revisa tu correo y tu calendario conectados durante el día, y ofrece lo que podría hacer como sugerencias con los botones **Hazlo** y **Ahora no**. Tu primer bot los tiene activados, y las notificaciones no urgentes esperan a que terminen las horas de silencio (de 22:00 a 07:00 de forma predeterminada). Consulta [Rutinas y activadores](/guide/routines) y [Notificaciones y atención](/guide/attention).

### La Biblioteca y los proyectos

Todo lo que un bot te entrega, como sitios y juegos, informes, documentos, imágenes, videos y sonidos, se guarda en la **Biblioteca**, con versiones, búsqueda y enlaces para compartir. Un **proyecto** mantiene junto un trabajo: su chat, su plan, sus pendientes y lo que se creó para él. Un sitio de la Biblioteca puede publicarse en la web con su propia dirección, en el dominio de sitios de Casama o en el tuyo. Consulta [La Biblioteca](/guide/library), [Proyectos y tickets](/guide/projects) y [Sitios y dominios](/guide/sites-and-domains).

### Lejos de la app

No necesitas tener la ventana de Casama delante para saber qué está haciendo un bot. Una notificación push te avisa cuando una respuesta está lista. Un bot trabajando aparece en el notch y la barra de menús de tu Mac, y en la pantalla bloqueada de tu teléfono como una Actividad en vivo o una notificación en vivo de Android, donde puedes detenerlo o responder una solicitud. Casama para Chrome lleva tus bots a la página en la que estás. Consulta [Notificaciones y atención](/guide/attention), [Bots en el notch y la barra de menús](/guide/notch), [Bots en la pantalla bloqueada](/guide/lock-screen) y [Casama para Chrome](/guide/chrome).

### Conexiones

Las **Conexiones** permiten que un bot use tus otras herramientas: apps integradas como GitHub, Notion, Slack y Google, apps de notas de reuniones, cualquier servidor MCP, plugins, apps de chat, administradores de contraseñas y tus dispositivos. Los secretos se guardan en una bóveda y nunca se muestran al modelo. Consulta [Apps y conexiones](/guide/connections).

## Formas de ejecutar Casama

| Opción | Qué es |
| --- | --- |
| **Autoalojado** | Todo el sistema en tu propia computadora o servidor. Gratis para el uso personal de una persona; una licencia de pago para uso empresarial. El motor es cerrado y se instala como imágenes de contenedor firmadas. Consulta [Autoalojamiento](/self-hosting/). |
| **Casama Cloud** | El servicio alojado en [casama.ai](https://casama.ai). Un plan gratuito y luego Plus ($15 al mes), Pro ($49) y Max ($99), pagados con créditos. Opcional. Consulta [Uso, presupuestos y planes](/guide/usage). |
| **Casama Link** | Vincula un servidor autoalojado a una cuenta de Casama Cloud. Gratis: una dirección como `https://k7qm2xfd9abc.casama.link` a la que tu teléfono puede llegar sin dominio ni puertos abiertos, inicio de sesión escaneando un código QR y notificaciones en las apps de las tiendas. De pago: las computadoras y los créditos de modelos de Casama Cloud para tu servidor. Consulta [Usar tu servidor en el teléfono](/self-hosting/remote-access) y [Casama Link](/guide/casama-link). |

## Dónde lo usas

- **Apps** para iOS, iPadOS, Android, macOS, Windows, Linux y la web.
- La **CLI `casama`** para la terminal y los scripts. Consulta [CLI](/develop/cli).
- **Apps de chat**: Slack, Microsoft Teams, Discord, Telegram, WhatsApp, Messenger, Feishu, iMessage, correo y SMS. Asígnale a un bot una incidencia de Linear o Jira y trabajará en ella. Consulta [Apps de chat](/guide/chat-apps).
- **Voz**: llamadas en vivo en la app y llamadas telefónicas. Consulta [Voz y llamadas](/guide/voice).
- **Apps de IA y herramientas de programación** mediante MCP. Consulta [Conectar apps de IA](/guide/mcp).
- La **API HTTP** y el **SDK de Dart** para tu propio software. Consulta [API HTTP](/develop/api).

## Cómo encaja todo

```text
 Apps, CLI, chat apps, MCP clients
              │
              ▼
          API server ──── enqueues runs ────▶ Worker (runs the agent loop)
              │                                  │
              ▼                                  ▼
   Postgres (row-level security on        Sandbox supervisor ──▶ Bot computers
   every table) + Auth + Realtime                                 (via egress proxy)
```

- La **API** gestiona las solicitudes, comprueba quién eres y pone el trabajo en cola.
- El **worker** ejecuta los bots: llama a los modelos, ejecuta herramientas y registra cada paso. Las ejecuciones son duraderas, así que tras un fallo se reanudan en el último paso terminado.
- **Postgres** lo guarda todo, con seguridad a nivel de fila en cada tabla, así que un espacio de trabajo nunca puede leer los datos de otro. Las actualizaciones en vivo llegan a las apps mediante Realtime.
- El **supervisor del sandbox** inicia y detiene las computadoras. Es la única parte con acceso a Docker (u otro proveedor de computadoras). Las computadoras solo llegan a internet a través de un proxy de salida que bloquea las direcciones privadas y de metadatos de la nube.

Para ver el panorama completo, consulta [Cómo está construido Casama](/develop/architecture).

## Código abierto

Casama es de código abierto. Las apps de Casama, `computerd`, los SDK, la CLI y el servidor MCP son de código abierto (AGPL-3.0 y Apache-2.0), igual que todo lo que decide qué puede hacer un bot: las reglas de seguridad, la computadora del bot y su protección de red. Casama Cloud funciona con el Casama Engine, que no es de código abierto. El código está en [GitHub](https://github.com/casama-ai/casama), y las contribuciones son bienvenidas.

## Relacionado

- [Inicio rápido](/quick-start)
- [Autoalojamiento](/self-hosting/)
- [Contribuir a Casama](/develop/contributing)
- [Preguntas frecuentes](/faq)
