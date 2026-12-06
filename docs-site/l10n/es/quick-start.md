# Inicio rápido

Inicia sesión y dale una tarea a tu primer bot. Unos 15 minutos.

Casama funciona en Casama Cloud o en tu propia computadora o servidor. La mayoría empieza con Casama Cloud.

Obtén [Casama Cloud](https://casama.ai/download) en la app o en [app.casama.ai](https://app.casama.ai), y salta al [paso 5](#_5-meet-your-first-bot). También puedes empezar sin instalar nada escribiéndole a [@casama_ai_bot](https://t.me/casama_ai_bot) en Telegram, enviando un correo a **get@casama.app** o escribiéndole a Casama en [Messenger](https://m.me/1539129842611601). Consulta [Apps de chat](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. O ejecuta tu propio servidor

Gratis para el uso personal de una persona; el uso empresarial necesita una [licencia](/self-hosting/licenses). Elige una opción:

- **En tu computadora:** en la app de Mac de casama.ai, o en la app de Windows o Linux, elige **Ejecutar en esta Mac** (**Ejecutar en esta computadora**) en la pantalla de inicio de sesión. Consulta [Instalar en tu computadora](/self-hosting/desktop). La configuración cubre los pasos 2 a 4.
- **En un servidor:** ejecuta `casama selfhost install --domain casama.example.com` (o `--local`). Consulta [Instalar en un servidor](/self-hosting/server).

## 2. Instala un cliente

- **Apps**: iOS, iPadOS, Android, macOS, Windows, Linux y la web. En una Mac, descarga la app de [casama.ai/download](https://casama.ai/download) en lugar de la Mac App Store si quieres que los bots usen tu Mac o ejecutar un servidor en ella; consulta [qué app de Mac descargar](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, o descarga un binario desde la [página de versiones](https://github.com/casama-ai/casama-releases/releases). Consulta [CLI](/develop/cli).

## 3. Inicia sesión en tu servidor

**En la app:**

1. Toca **Empecemos**.
2. Toca **Más opciones** y luego el botón que muestra el servidor actual (**Servidor:** seguido de una dirección). Escribe la dirección de tu servidor (por ejemplo `https://casama.example.com`, o la dirección que mostró `--local`) y toca **Conectar**.
3. Toca **Continuar con correo** → **Usar contraseña** → **¿Primera vez aquí? Crea una cuenta**, y escribe un correo y una contraseña.

La primera cuenta de un servidor se convierte en su propietaria.

::: info Enlaces por correo, Google y Apple
Iniciar sesión con un enlace por correo necesita que el servidor envíe correos, y el inicio de sesión con Google y Apple necesita que estén configurados en el servidor. Un servidor nuevo no tiene ninguno de los dos, así que empieza con una contraseña. Consulta [Configuración](/self-hosting/configuration).
:::

**Con la CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Agrega un modelo

Los bots necesitan un modelo. En Casama Cloud ya tienen uno. En tu propio servidor, abre **Ajustes** → **Claves de modelos** y elige una de estas opciones:

- **Continuar con ChatGPT** para usar un plan de ChatGPT que ya pagas. Necesita la app de escritorio, o `casama credential chatgpt` en la CLI.
- **Agregar clave** para OpenRouter, OpenAI, Anthropic, Google o xAI.
- **Agregar clave** → **Servidor compatible con OpenAI** para un modelo local servido por Ollama, LM Studio o vLLM. Usa una dirección a la que el servidor pueda llegar: en un servidor autoalojado, es la dirección de red de la máquina del modelo en lugar de `localhost`, permitida con `OUTBOUND_ALLOW_CIDRS` (consulta [Configuración](/self-hosting/configuration)). Las llamadas a un modelo local no cuestan nada.

Con la CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Conoce a tu primer bot

La primera vez que inicias sesión, la app pregunta **¿Cómo deberían llamarte los bots?**, luego crea un espacio de trabajo con tu nombre y un bot personal llamado Casama, y abre su chat. Es la conversación **General** del bot, donde llegan las preguntas rápidas, los resúmenes y sus sugerencias. El chat empieza vacío, con tarjetas para **Conecta tus apps** y algunas solicitudes iniciales que puedes tocar. ¿Prefieres configurarlo todo tú? Elige **Configurar manualmente** mientras se crea el espacio de trabajo.

Tu primer bot tiene los avisos activados: cada mañana envía un resumen y, durante el día, busca cosas en las que podría ayudar y te las ofrece como sugerencias que aceptas o descartas. Consulta [Rutinas y activadores](/guide/routines#check-ins).

Con la CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Dale trabajo real

Prueba una tarea que necesite su computadora:

> Encuentra los cinco frameworks web de Rust con más estrellas en GitHub, compara sus últimas versiones y guarda una tabla en `frameworks.md`.

Abre la computadora del bot para verlo trabajar. Cuando quiera hacer algo riesgoso, aparece una aprobación en el chat y como notificación. Lo que crea, como la tabla anterior, informes, imágenes y sitios, se guarda en la [Biblioteca](/guide/library).

::: tip ¿Te está sirviendo?
Casama es de código abierto. Si te resulta útil, una [estrella en GitHub](https://github.com/casama-ai/casama) ayuda a que otras personas lo encuentren.
:::

## Próximos pasos

- Conecta tus herramientas: [Apps y conexiones](/guide/connections)
- Ponlo en un horario: [Rutinas y activadores](/guide/routines)
- Decide qué puede hacer por su cuenta: [Autonomía y aprobaciones](/guide/autonomy)
- Invita a tu equipo: [Espacios de trabajo y equipos](/guide/workspaces)
- Accede desde Slack, Teams, Telegram y más: [Apps de chat](/guide/chat-apps)
- Úsalo desde tu herramienta de programación: [Conectar apps de IA](/guide/mcp)
