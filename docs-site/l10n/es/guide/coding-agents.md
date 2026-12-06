# Agentes de código

Un bot puede pasarle una tarea de programación a un agente de código dedicado (Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code o [uno que agregues tú](#add-your-own-agent)) y luego informarte con un resumen, los archivos que cambiaron y, para los agentes en la nube, un enlace a un pull request. Úsalo cuando una tarea sea trabajo de software de verdad, como corregir un error en todo un repositorio, y prefieras que lo haga un agente de código en lugar de las herramientas generales del bot.

## Dónde se ejecuta el agente

Eliges dónde pidiéndoselo al bot (“usa Claude Code en mi computadora para…”). Hay tres lugares. Esto no depende de **Trabaja en**, salvo que con **Solo la computadora del bot** elegido, no se usan los agentes de código de tu computadora (consulta [Dónde trabaja un bot](/guide/companion#where-a-bot-works)):

| Dónde | Qué usa | Claves e inicios de sesión | Agentes |
| --- | --- | --- | --- |
| Tu computadora | Tu propia máquina, a través de la [app de escritorio](/guide/companion) | Tus propios inicios de sesión; no se pasan claves | Claude Code, Codex, Cursor, Pi, T3 Code, Kimi Code, el tuyo |
| La computadora del bot | La [computadora](/guide/computers) aislada del bot | Una clave de API de un secreto con nombre | Claude Code, Codex y Cursor |
| Nube | Los agentes en la nube de Cursor, trabajando en un repositorio de GitHub | Secreto `CURSOR_API_KEY` | Cursor |

## Usar un agente de código en tu computadora

El agente trabaja en tus carpetas compartidas con tus propios inicios de sesión, y la capa en pantalla muestra que está trabajando.

1. Instala la herramienta de línea de comandos del agente en tu computadora e inicia sesión en ella: `claude`, `codex`, `cursor-agent`, `pi`, `t3` de T3 Code o `kimi`.
2. En la app de escritorio, abre **Ajustes → Avanzado → Usar esta computadora para bots**, permite el bot en **Bots permitidos** y comparte la carpeta del proyecto en **Carpetas compartidas**.
3. En **Agentes de código**, comprueba que tu agente aparezca. Si ves “Los agentes de código se ejecutan como comandos, así que necesitan que Ejecutar comandos esté activado.”, toca **Activar**.
4. Si el agente tiene **Permitir** al lado, tócalo una vez. Consulta [Los agentes nuevos necesitan un Permitir](#new-agents-need-one-allow).
5. Pídeselo al bot, por ejemplo: “Usa Claude Code en mi computadora para arreglar las pruebas que fallan en `~/code/app`.”

La app busca los agentes en tu `PATH` y en las carpetas de instalación habituales, como `/opt/homebrew/bin`, `/usr/local/bin`, `~/.local/bin` y `~/.npm-global/bin`.

### T3 Code

T3 Code ejecuta la tarea como un hilo nuevo en la app de T3 Code, así que puedes verla e intervenir ahí. Mantén T3 Code abierto mientras el bot trabaja. La tarea usa el modelo y los permisos predeterminados del proyecto en T3 Code. Indica la carpeta en tu solicitud: si todavía no forma parte de un proyecto de T3 Code, se agrega como uno. Si T3 Code se detiene para hacer una pregunta, el bot te avisa y respondes en ese hilo.

### Kimi Code

Kimi Code se ejecuta con `kimi -p <task> --output-format stream-json` y tu propio inicio de sesión de Kimi, solo en tu computadora. Edita archivos y ejecuta comandos sin preguntar, como Cursor y Pi, así que lo que lo limita son tus carpetas compartidas y **Ejecutar comandos**. Necesita un Permitir en cada computadora.

### Los agentes nuevos necesitan un Permitir

La lista de agentes de código de Casama viene de su galería firmada ([formato](/develop/gallery-format#coding-agents)), así que pueden aparecer agentes nuevos sin actualizar la app. Claude Code, Codex, Cursor, Pi y T3 Code se ejecutan siempre que **Ejecutar comandos** esté activado. Cualquier otro agente, como Kimi Code, también necesita un **Permitir** en cada computadora antes de que un bot pueda usarlo ahí: abre **Agentes de código** y toca **Permitir** junto a él. Hasta entonces, a un bot que lo pida se le indica que te pida tocar Permitir.

## Agregar tu propio agente

Si usas un agente de código que Casama no tiene en la lista, agrégalo en **Agentes de código → Agregar el tuyo**:

| Campo | Qué poner |
| --- | --- |
| Nombre | Cómo lo llaman tú y el bot, por ejemplo “Aider”. |
| Nombre del comando | El programa, como `aider`. Solo el nombre, nunca una ruta. |
| Comando | El comando completo, con `{task}` donde va la tarea, por ejemplo `aider --message {task} --yes`. Casama entrecomilla la tarea. Cada comando que contiene empieza con el nombre del comando. También puedes usar `{folder}`, y `{result_file}` cuando el agente escribe su respuesta en un archivo. |
| Lectura de la respuesta | El final de su salida; una línea JSON con un campo `result`; un flujo de líneas JSON; un campo JSON que indiques; o escrita en un archivo. |
| Límite de tiempo | De 1 a 120 minutos. El valor predeterminado es 30. |

Toca **Probar** antes de guardar. Le pide al agente que responda solo con la palabra pong en esta computadora y muestra lo que imprimió, para que compruebes que el comando y el ajuste de la respuesta funcionan.

Tus propios agentes aparecen con la etiqueta **Tuyo**. Estos agentes:

- solo se ejecutan en la computadora en la que los agregaste, y solo para ti;
- nadie más en el espacio de trabajo puede verlos ni cambiarlos, ni siquiera los administradores;
- no necesitan Permitir (los agregaste tú), pero sí necesitan **Ejecutar comandos** activado.

## Usar un agente de código en la computadora del bot

La primera vez, el bot instala la herramienta de línea de comandos del agente en su computadora. Le pasa la clave de API solo a ese comando, y la clave se oculta en la salida como cualquier secreto.

1. Abre **Ajustes → Avanzado → Secretos** y agrega un secreto que el bot pueda usar, con el nombre del agente:

   | Agente | Nombre del secreto |
   | --- | --- |
   | Claude Code | `ANTHROPIC_API_KEY` |
   | Codex | `OPENAI_API_KEY` |
   | Cursor | `CURSOR_API_KEY` |

2. Pídeselo al bot, por ejemplo: “Clona `https://github.com/example/app` y haz que Codex agregue validación de datos al formulario de registro.”

Si falta el secreto, al bot se le indica cuál agregar.

## Usar un agente en la nube de Cursor

Los agentes en la nube de Cursor trabajan en un repositorio de GitHub en la nube de Cursor y pueden abrir un pull request al terminar.

1. Agrega un secreto llamado `CURSOR_API_KEY` en **Ajustes → Avanzado → Secretos**.
2. Pídeselo al bot con la URL del repositorio, por ejemplo: “Haz que un agente en la nube de Cursor corrija la incidencia 42 en `https://github.com/example/app` y abra un pull request.”

## Qué recibes

La salida del agente llega en tiempo real al historial de la ejecución mientras trabaja. Cuando termina, el bot recibe:

- el resumen del agente (su resultado final cuando informa uno; si no, el final de su salida),
- los archivos cambiados desde que empezó, según `git diff --stat`, incluido lo que confirmó,
- los archivos nuevos que creó y no confirmó,
- la rama en la que trabajó, si se indicó una,
- para los agentes en la nube, el enlace al pull request.

Cancelar la ejecución detiene al agente, incluido un agente en la nube. En una computadora, el proceso del agente se termina, así que no sigue trabajando después de que detienes la ejecución.

## Opciones que puede configurar el bot

| Opción | Significado |
| --- | --- |
| Carpeta | La carpeta del proyecto. En tu computadora tiene que estar dentro de una carpeta compartida. |
| Rama | Una rama en la que trabajar. Una rama existente se usa tal como está; una que no existe se crea. Para Codex en tu computadora, sus cambios se confirman en esta rama por él. |
| Repositorio | Solo en la nube: la URL del repositorio de GitHub. Obligatoria para los agentes en la nube. |
| Abrir un pull request | Solo en la nube: abrir un pull request al terminar. |
| Tiempo de espera | De 1 a 120 minutos. El valor predeterminado es 30 minutos en una computadora y 60 minutos en la nube. |

## Aprobaciones y seguridad

Pasar una tarea de programación es una acción de riesgo medio, y de alto riesgo cuando puede abrir un pull request, así que sigue los ajustes de [autonomía](/guide/autonomy) y aprobación de tu bot.

Cuánto puede hacer cada agente por su cuenta depende de dónde se ejecuta:

- En tu computadora, Claude Code se ejecuta con `--permission-mode acceptEdits` y su propio sandbox activado, así que puede editar archivos y ejecutar comandos (pruebas, git) sin preguntar, mientras el sandbox mantiene sus escrituras dentro de la carpeta del proyecto. Codex se ejecuta con `--sandbox workspace-write`, que hace lo mismo salvo que deja `.git` en solo lectura, así que Codex no puede confirmar cambios. Cuando se indica una rama, Casama confirma en ella los cambios de Codex cuando Codex termina, solo los archivos que cambió Codex; los archivos que ya habías cambiado antes de que empezara se quedan como estaban. Cursor se ejecuta con `--force`, y Pi tal cual: ninguno mantiene los comandos dentro del proyecto, así que pueden ejecutar cualquier comando con el acceso de tu usuario. Tus carpetas compartidas y el permiso **Ejecutar comandos** de la app de escritorio siguen aplicando, y las acciones de alto riesgo en tu computadora siempre preguntan.
- En la computadora del bot, Claude Code se ejecuta con `--dangerously-skip-permissions` y Codex con `--dangerously-bypass-approvals-and-sandbox`, porque la computadora es un sandbox.

## Límites

- Los comandos auxiliares de configuración y de git que rodean a un agente de código (como instalar su CLI o comprobar `git diff`) agotan su tiempo a los 2 minutos. La ejecución del agente de código en sí usa el tiempo de espera de 1 a 120 minutos de arriba (30 minutos de forma predeterminada en una computadora, 60 en la nube).
- Pi, T3 Code, Kimi Code y tus propios agentes solo se ejecutan en tu computadora, con tus propios inicios de sesión. Todavía no se pueden configurar en la computadora del bot.
- Gemini CLI, OpenCode y Cline todavía no están en la lista: no han pasado una ejecución real.
- Los agentes en la nube son solo de Cursor. Se pueden agregar otros agentes cuando publiquen una API para iniciar una tarea.
- Codex en la computadora del bot necesita una `OPENAI_API_KEY`; todavía no se admite iniciar sesión ahí con un plan de ChatGPT.
- Solo los agentes en la nube abren pull requests. En una computadora, el agente trabaja en una rama, y tú o el bot la suben.
- La compatibilidad con los agentes en la nube de Cursor se creó a partir de la documentación pública de Cursor y se probó con un servicio sustituto, todavía no con Cursor en sí.

## Relacionado

- [Tu propia computadora](/guide/companion)
- [Computadoras](/guide/computers)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Proyectos y el tablero de tickets](/guide/projects)
- [Límites](/guide/limits)
