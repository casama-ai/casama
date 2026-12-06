# Pasar de Grok Bot a Casama

Esta guía relaciona las ideas de Grok Bot con las de Casama y explica cómo trasladar tus Bots. Lo más rápido es pegar la configuración de cada Bot en Casama: su nombre, instrucciones, horarios, habilidades y apps se traen, y vuelves a iniciar sesión en sus apps. También puedes recrear un Bot a mano.

Casama no está afiliado a xAI ni a Grok Bot. Grok Bot es una marca registrada de su propietario.

## Qué equivale a qué

| En Grok Bot | En Casama | Leer más |
| --- | --- | --- |
| Un Bot | Un bot, con sus propias instrucciones, modelo, memoria, habilidades, rutinas y computadora | [Bots y modelos](/guide/bots) |
| Una computadora en la nube compartida por todos tus Bots | Una computadora Linux aislada para cada bot | [Computadoras](/guide/computers) |
| Horarios y eventos | Rutinas: una vez, repetidas, reuniones, mensajes, GitHub o un webhook | [Rutinas y activadores](/guide/routines) |
| Plantillas y el mercado de plantillas | La galería abierta, además de Compartir como plantilla e Importar un bot | [Plantillas, compartir e importar](/guide/sharing) |
| Bots de equipo en Slack o Teams | Apps de chat conectadas a un bot, y espacios de trabajo para las personas | [Apps de chat](/guide/chat-apps), [Espacios de trabajo y equipos](/guide/workspaces) |
| Un flujo que grabas una vez | Enseñar mostrando: grábalo en la computadora del bot y se convierte en una habilidad | [Enseñar mostrando](/guide/teach) |
| Reglas de “preguntar primero” | El nivel de autonomía y las reglas de acción de un bot | [Autonomía y aprobaciones](/guide/autonomy) |
| Un fondo de uso semanal y luego cobro al costo de los tokens | Créditos en Casama Cloud con un presupuesto por ejecución y por día, o tus propias claves de modelo si es autoalojado | [Uso, presupuestos y planes](/guide/usage) |

## Antes de empezar

<ReelStrip :ids="['i3b', 'i3', 'g6']" />

1. **Elige dónde se ejecuta Casama.** Casama Cloud tiene un plan gratis, y los bots usan modelos que elige Casama. En tu propio servidor pones tu clave de modelo y puedes usar cualquier proveedor, un plan de ChatGPT o modelos locales. Consulta [autoalojamiento](/self-hosting/) y [precios](https://casama.ai/pricing).
2. **Reúne lo que tiene cada Bot.** En Grok Bot, anota las instrucciones de cada Bot, sus horarios, las apps que usa y los canales en los que responde. Si compartiste un Bot como plantilla, tienes su configuración en el enlace de la plantilla.
3. **Quita los secretos de lo que copies.** No pegues claves ni contraseñas en las instrucciones. Casama guarda las credenciales por separado, y nunca viajan dentro de una plantilla.

## Pegar la configuración de un Bot

1. En Casama, selecciona **Agregar**, luego **Importar un agente**, luego **Pegar la configuración de un bot** y elige **Grok Bot**.
2. **Copia** la instrucción y envíasela a tu Grok Bot. Responde con su configuración en un formato fijo.
3. Pega la respuesta completa en Casama y selecciona **Siguiente**.
4. Revisa el nombre, las instrucciones, las rutinas, las habilidades y los recuerdos, desmarca lo que no quieras e importa.

Los horarios se convierten en rutinas. Los eventos no se traen, y una nota indica el activador de Casama más parecido para cada uno. Las líneas que parecen claves o contraseñas se quitan. Consulta [Pegar la configuración de un bot](/guide/sharing#paste-a-bot-s-setup) para ver el formato y en qué se convierte cada cosa.

Si tu Bot no responde en ese formato, pega en su lugar sus instrucciones de Grok Bot: se convierten en las instrucciones del nuevo bot.

## Bots a mano

1. En la barra lateral, selecciona **Agregar** y luego **Nuevo bot**.
2. En **Personalidad**, elige un punto de partida o déjalo en **En blanco**, y pega las instrucciones de Grok Bot en **Instrucciones**. La galería tiene [bots de inicio](https://gallery.casama.ai/#bot) para trabajos comunes.
3. Ponle un nombre y, en un servidor autoalojado, elige una clave de modelo y un modelo en **Avanzado**.
4. Define con qué frecuencia pregunta antes de actuar. Los bots nuevos empiezan en **Preguntar en acciones arriesgadas**.

La diferencia principal: cada bot tiene su propia computadora. En Grok Bot, todos los Bots de una persona comparten una computadora y un conjunto de archivos e inicios de sesión. En Casama, la computadora, los archivos y los inicios de sesión de un bot son de ese bot, y puedes verlo en vivo y tomar el control. Los bots de un espacio de trabajo que no tienen computadora propia usan la computadora del equipo, que es una por espacio de trabajo. Consulta [Computadoras](/guide/computers).

Puedes poner un tope de gasto para cada bot, por ejecución y por día, en su perfil. Consulta [Bots y modelos](/guide/bots#budgets-and-run-limits).

## Los horarios y eventos se convierten en rutinas

Pídeselo al bot en el chat (“Cada día laborable a las 9:00, resume mi bandeja de entrada”) y crea la rutina por su cuenta, o abre el perfil del bot, luego **Rutinas** y luego **Nueva rutina**.

- Un horario se convierte en **Se repite**, o en **Una vez** para una sola vez.
- Un evento se convierte en **Reuniones** o **Mensajes**, o en un activador de webhook o de GitHub en **Avanzado**.
- Puedes hacer que una rutina termine en una fecha o después de cierto número de ejecuciones.

Casama no promete una equivalencia exacta para cada tipo de evento de Grok Bot. Compara cada uno con la lista de activadores en [Rutinas y activadores](/guide/routines). La galería tiene [ideas](https://gallery.casama.ai/#routine) de rutinas, como un plan para la mañana o una revisión semanal.

## Las plantillas se convierten en la galería

Grok Bot comparte un Bot como un enlace que otra persona agrega como copia. Casama hace lo mismo con **Perfil del bot**, luego **Avanzado** y luego **Compartir como plantilla**: guarda un archivo o copia un enlace, válido durante 30 días. Quien lo recibe ve lo que incluye y luego lo importa. Las claves y los inicios de sesión nunca van en una plantilla.

Para empezar con un bot, una rutina, una habilidad o una app ya hechos, explora la [galería](https://gallery.casama.ai). Los elementos equivalentes a las plantillas de Grok Bot aparecen en [Plantillas de Grok Bot y sus equivalentes en Casama](https://casama.ai/compare/grok-bot-templates).

## Los Bots de equipo en Slack o Teams se convierten en apps de chat

En Casama, una app de chat conecta un bot con una herramienta de mensajería: Telegram, correo, SMS, Slack, WhatsApp, Messenger, Feishu, iMessage, Microsoft Teams o Discord.

1. Abre el bot, luego **Perfil del bot**, **Avanzado**, **Apps de chat**, **Conectar una app de chat**.
2. Elige Slack o Microsoft Teams y pega las credenciales de tu app de Slack o de tu bot de Azure. La app de chat muestra una dirección de webhook para pegar de vuelta en la herramienta.
3. En **Remitentes permitidos**, agrega a las personas que pueden hablar con el bot. Hasta que lo hagas, no le responde a nadie.

La app de Slack o de Teams la creas tú, porque Casama no instala una por ti. Cada hilo se convierte en una conversación que las personas del espacio de trabajo también ven en la app de Casama. Para que varias personas compartan un bot dentro de Casama, invítalas a un [espacio de trabajo](/guide/workspaces): de forma predeterminada, todos ahí pueden chatear con un bot, y puedes hacer que un bot sea privado para las personas que elijas. Los roles son Propietario, Administrador y Miembro. También puedes poner varios bots en un [chat grupal](/guide/group-chats).

## Los flujos grabados se convierten en enseñar

Grok Bot puede aprender un flujo de una grabación. Casama también, en un bot con computadora de escritorio:

1. Abre la computadora del bot, luego **Abrir vista en vivo** y luego **Tomar el control**.
2. Abre **Más**, luego **Enseñar una tarea**, y haz la tarea una vez. Marca como secreto todo lo que sea sensible.
3. Toca **Detener**. El bot redacta una habilidad a partir de tus pasos, y tú la revisas, la guardas y la pruebas.

También puedes guardar los pasos como una repetición que se ejecuta sin el modelo. Consulta [Enseñar mostrando](/guide/teach).

## La dirección de correo de un Bot se convierte en la dirección de correo de un bot

Grok Bot le da a cada cuenta una sola dirección que comparten todos sus Bots. Casama le da a cada bot la suya: abre el bot, luego **Perfil del bot** → **Dirección de correo**, y elige un nombre. Tus correos llegan como un mensaje de chat que el bot responde; los de desconocidos se guardan, pero no inician nada. Las direcciones con signo más (`ada+shop@`) le dan a cada trabajo su propio canal, y las rutinas pueden vigilarlas. Consulta [Dirección de correo de un bot](/guide/bot-email).

## Qué cambia

- **Modelos.** En Casama Cloud, Casama elige el modelo. En un servidor autoalojado lo eliges tú, para cada bot.
- **Alojamiento.** Grok Bot solo funciona en la nube de xAI. Casama funciona en Casama Cloud, o en tu propia computadora o servidor (gratis para uso personal; una licencia de pago para empresas).
- **Gasto.** Casama muestra cuánto costó cada respuesta, y una ejecución se detiene cuando llega a su presupuesto.
- **Madurez.** Casama es nuevo y tiene una comunidad más pequeña que Grok Bot.

## Siguiente

- Precios lado a lado: [Precios de Grok Bot](https://casama.ai/compare/grok-bot-pricing) y [¿Grok Bot es gratis?](https://casama.ai/compare/is-grok-bot-free)
- La comparación completa: [Casama vs. Grok Bot](https://casama.ai/compare/casama-vs-grok-bot)
