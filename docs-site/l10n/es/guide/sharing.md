# Plantillas, compartir e importar

Puedes pasar un bot de dos formas: compartir una copia como plantilla que cualquiera puede importar en su propio espacio de trabajo, o darles a personas de tu espacio de trabajo acceso al propio bot. También puedes traer un bot desde otra app de agentes.

| Quieres | Usa |
| --- | --- |
| Darle a alguien una copia de un bot para que la configure como suya | [Compartir como plantilla](#share-a-bot-as-a-template) |
| Dejar que otras personas de tu equipo chateen con uno de tus bots, lo editen o lo administren | [Compartir](#share-a-bot-with-people) |
| Trasladar un agente desde OpenClaw o Hermes Agent | [Importar un agente](#import-an-agent) |
| Trasladar un bot desde Grok Bot, Muse, ChatGPT Dots, Claude Duet, Hark o Instinct | [Pegar la configuración de un bot](#paste-a-bot-s-setup) |
| Traer lo que ChatGPT o Claude saben de ti | [Importar recuerdos](#import-memories-from-chatgpt-or-claude) |
| Compartir una página, imagen, documento o archivo que hizo un bot | [Compartir lo que hacen los bots](#share-what-bots-make) |
| Compartir un chat | [Compartir o exportar un chat](#share-or-export-a-chat) |

## Compartir un bot como plantilla

Una plantilla es una copia de la configuración de un bot: sus instrucciones, habilidades, rutinas y los servicios que usa. Nunca contiene claves, secretos ni inicios de sesión.

1. Abre **Perfil del bot** → **Avanzado** → **Compartir como plantilla**.
2. Opcional: marca **Incluir recuerdos**. Déjalo sin marcar salvo que confíes en quien recibe la plantilla, porque lleva lo que el bot aprendió sobre ti y tu trabajo.
3. Elige cómo compartirla:
   - **Guardar como archivo** guarda un archivo `.casama-bot.json`.
   - **Copiar enlace** crea un enlace y lo copia. Los enlaces funcionan durante 30 días.

Cualquiera que pueda ver el bot puede guardarlo como archivo. Crear un enlace e incluir recuerdos les corresponde a quienes gestionan el bot. Cada vez que se comparte queda registrado en el registro de auditoría.

Lo que lleva una plantilla:

| Incluido | Nunca incluido |
| --- | --- |
| Nombre, descripción e instrucciones | Las claves de modelo y la elección de modelo |
| Nivel de autonomía | Secretos y contraseñas |
| Su mascota integrada | Inicios de sesión en apps (tokens OAuth) |
| Las habilidades propias del bot, con sus archivos | Habilidades del espacio de trabajo |
| Sus rutinas que se repiten | Rutinas de una sola vez |
| Las apps y los servicios que usa, solo por nombre | |
| Los recuerdos, solo si marcaste **Incluir recuerdos** | |

Las plantillas usan el formato abierto `casama.bot`, que es también el que acepta el repositorio de plantillas de la comunidad. Consulta [Plantillas de bots](/develop/bot-templates) para ver el formato de archivo.

## Importar un bot

1. Abre la plantilla:
   - **Un archivo:** selecciona **Agregar** (el botón **+**) → **Importar un bot** y elige el archivo.
   - **Un enlace:** ábrelo. Funciona para cualquiera que haya iniciado sesión en Casama, en cualquier espacio de trabajo.
2. Revisa **Qué incluye**: las instrucciones, las habilidades, las rutinas, las apps para **Conectar después de importar** y cuántos recuerdos tiene.
3. Elige si quieres **Programar sus rutinas** y **Conservar sus recuerdos**.
4. En un servidor autoalojado, en **Modelo**, elige una **Clave de modelo** de tu espacio de trabajo y un **Modelo**. Se completa el modelo predeterminado de la clave. Casama Cloud elige el modelo por ti y omite este paso.
5. Selecciona **Importar un bot**.

El nuevo bot te pertenece, y sus rutinas se ejecutan en tu zona horaria. Casama no puede iniciar sesión en apps por ti, así que si la plantilla usa alguna, ves en Integraciones cuáles conectar. Importar cuenta para el límite de bots de tu espacio de trabajo.

## Compartir un bot con personas

De forma predeterminada, todos en el espacio de trabajo pueden chatear con un bot. Hazlo privado para elegir exactamente quién puede verlo, o agrega a las personas que deberían poder cambiarlo.

1. Abre **Perfil del bot** → **Uso compartido**.
2. Activa **Privado** para ocultar el bot a todos excepto a ti y a las personas que agregues.
3. En **Personas**, agrega miembros del espacio de trabajo. Cada uno empieza con **Puede chatear**.
4. Cambia el acceso de cada persona, o quítala con **×**.
5. Selecciona **Guardar**.

| Acceso | Qué puede hacer |
| --- | --- |
| **Puede chatear** | Ver el bot y chatear con él. |
| **Puede editar** | Además, cambiar sus ajustes, memoria, conocimiento y otras cosas que pueden cambiar quienes gestionan un bot. |
| **Puede administrar** | Además, cambiar quién tiene acceso. |

El creador del bot y los administradores del espacio de trabajo siempre pueden cambiar el uso compartido. Solo se pueden agregar miembros del espacio de trabajo, y cada cambio queda registrado en el registro de auditoría. También se puede dar acceso a todo un rol (por ejemplo, a todos los que son administradores o más) con la API; esas entradas aparecen como **Todos los que son …**.

Desde la CLI, `casama bot create --private` crea un bot que solo tú puedes ver.

### Un bot que trabaja para alguien solo usa lo de esa persona

Cuando varias personas usan un bot, actúa para quien inició el trabajo y solo usa lo que esa persona puede usar:

- Las herramientas locales (servidores MCP) en la propia computadora de alguien solo se ofrecen en sus ejecuciones.
- Un bot cuya computadora es la computadora personal de alguien no la usa en las ejecuciones de otras personas.
- Los administradores de contraseñas personales y los planes de ChatGPT funcionan igual.

El conocimiento pertenece al bot o al espacio de trabajo, así que todos los que pueden chatear con el bot lo comparten.

## Importar un agente

Trae un agente desde OpenClaw o Hermes Agent: su personalidad, habilidades, horarios y recuerdos. Revisas todo antes de que se cree el bot, y nunca se leen claves ni archivos de configuración.

1. Selecciona **Agregar** (el botón **+**) → **Importar un agente**.
2. En la app de escritorio, elige **Elegir su carpeta**. En cualquier lugar, puedes elegir **Subir un ZIP de su carpeta** (sirve tanto un ZIP de toda la carpeta de inicio como uno solo de su carpeta de trabajo).
3. Revisa lo que se encontró. Edita el **Nombre**, lee la personalidad y desmarca cualquier habilidad, rutina o recuerdo que no quieras. Los archivos que no se importaron aparecen con el motivo.
4. En un servidor autoalojado, elige una **Clave de modelo** y un **Modelo**. Luego selecciona **Importar un agente**.

En qué se convierte cada cosa:

| De | OpenClaw | Hermes Agent |
| --- | --- | --- |
| Personalidad | `SOUL.md` y `AGENTS.md`; `IDENTITY.md` da el nombre | `SOUL.md`, además de `AGENTS.md` o `.hermes.md` |
| Datos | `MEMORY.md` | `memories/MEMORY.md` |
| Preferencias | `USER.md` | `memories/USER.md` |
| Episodios | Las 60 notas diarias más recientes en `memory/` | |
| Habilidades | `skills/<name>/SKILL.md` | `skills/<category>/<name>/SKILL.md` |
| Rutinas | Tareas programadas en `cron/jobs.json` | Tareas programadas en `cron/jobs.json` |

En el proceso:

- **Nunca se leen:** `.env`, `auth.json`, `credentials/`, `openclaw.json`, `config.yaml`, bases de datos, sesiones, registros ni el historial de ejecuciones.
- **No se convierten en rutinas, con una nota:** las tareas en pausa, únicas, terminadas e ilegibles. Las tareas se ejecutan en tu zona horaria.
- **Se corrigen:** los nombres de habilidades no válidos se renombran, así que `Weekly Report` se convierte en `weekly-report`.
- Los **otros archivos** (como `HEARTBEAT.md` o notas) se pueden copiar en `~/imported/openclaw/` o `~/imported/hermes/` en la computadora del nuevo bot. Marca **Copiar … otros archivos** para hacerlo.

La importación pasa por la misma revisión y los mismos límites que una plantilla, así que hay una sola forma de crear un bot desde fuera de Casama.

## Pegar la configuración de un bot

Trae un bot desde Grok Bot, Meta Muse, ChatGPT Dots, Claude Duet o Cowork, Hark Pro, Instinct o cualquier otra app cuyo bot pueda describirse a sí mismo. Tu bot anterior responde a una instrucción con su configuración, y tú pegas la respuesta en Casama. No se lee nada de los servidores de la otra app.

1. Selecciona **Agregar** (el botón **+**) → **Importar un agente** → **Pegar la configuración de un bot**.
2. Elige dónde está tu bot ahora. **Copia** la instrucción y envíasela a tu bot anterior.
3. Pega su respuesta completa en **2. Pega su respuesta** y selecciona **Siguiente**.
4. Revisa lo que se encontró, desmarca lo que no quieras y selecciona **Importar un agente**.

La instrucción pide un formato fijo:

```
NAME: Inbox Chief
ABOUT: Keeps my inbox under control
INSTRUCTIONS:
"""
You are Inbox Chief. Triage email every morning.
"""
SCHEDULE: weekdays 08:30 | Summarize unread email
EVENT: New email from my boss | Flag it and ping me
SKILL: weekly-report | Builds the Friday report
"""
1. Open the sent folder
2. Write a short report
"""
APP: Gmail
ASK_FIRST: Sending an email
MEMORY: Works at Stackwares
PREFERENCE: Likes short answers
```

En qué se convierte cada cosa:

| En la respuesta | En Casama |
| --- | --- |
| `NAME`, `ABOUT` | El nombre y la descripción del bot |
| `INSTRUCTIONS` | Sus instrucciones |
| `ASK_FIRST` | Una lista de “Consúltame antes de” en sus instrucciones; una regla como “cualquier cosa” hace que pregunte siempre |
| `SCHEDULE` | Rutinas. Las horas pueden ser `daily 09:00`, `weekdays 09:00`, `weekly mon 08:00`, `monthly 1 09:00`, `every 2 hours` o `every 30 minutes`, y se ejecutan en tu zona horaria |
| `EVENT` | No se convierten en rutinas. Una nota indica el activador más parecido: Reuniones, Mensajes, GitHub o un webhook |
| `SKILL` | Habilidades, con los pasos como instrucciones de la habilidad |
| `APP` | Se muestran como apps para conectar después de importar |
| `MEMORY`, `PREFERENCE` | Recuerdos |

En el proceso:

- **Las claves se quitan.** Las líneas que parecen claves, tokens, contraseñas o números de tarjeta se descartan antes de leer nada, con una nota que dice cuántas.
- **Markdown sirve.** Las etiquetas en negrita, los encabezados como `## Schedules`, las listas con viñetas y los bloques de código funcionan.
- **Sirve cualquier texto.** Si lo que pegas no sigue el formato, por ejemplo texto copiado de una página de ajustes, todo se convierte en las instrucciones del bot, con una nota.
- **Lo que no se trae:** la computadora, los archivos y los inicios de sesión de la otra app. Vuelve a iniciar sesión en las apps del bot en Integraciones.
- **ChatGPT Dots** no tiene horarios, y no puedes enumerar sus recuerdos uno por uno, así que una importación de Dots son sobre todo sus instrucciones.
- **Hark Pro** no tiene memoria en el EEE, el Reino Unido ni Suiza, así que una importación desde ahí no trae recuerdos.
- **Instinct** funciona por mensajes de texto, así que su instrucción es corta y pide líneas simples sin formato. Si su respuesta llega en varios mensajes, pégalos todos juntos en el cuadro.

Se aplican la misma revisión y los mismos límites que en una plantilla.

## Importar recuerdos de ChatGPT o Claude

1. Abre la pantalla **Memoria** del bot y selecciona el botón de importar.
2. **Copia** la instrucción en ChatGPT o Claude, pega su respuesta en **Su respuesta** y selecciona **Siguiente**.
3. Desmarca lo que esté mal y selecciona **Guardar**.

Consulta [Memoria y conocimiento](/guide/memory).

## Compartir lo que hacen los bots

Las páginas, imágenes, videos, sonidos, documentos y archivos que hace un bot se guardan en la [Biblioteca](/guide/library), y cada uno se puede compartir por separado.

1. Abre el elemento en la Biblioteca.
2. En **Quién puede verlo**, elige **Solo yo**, **Espacio de trabajo** o **Cualquiera con el enlace**.

**Cualquiera con el enlace** da un enlace público que cualquiera puede abrir sin iniciar sesión. Volver a hacerlo público da un enlace nuevo, y el anterior deja de funcionar. Un espacio de trabajo puede crear como máximo 20 enlaces públicos nuevos al día, y cada elemento público tiene un enlace para que quien lo ve lo reporte. Consulta [Biblioteca](/guide/library) para ver los detalles.

Para poner un sitio en la web en una dirección propia, o en tu propio dominio, consulta [Sitios y dominios](/guide/sites-and-domains).

## Compartir o exportar un chat

Con la [API HTTP](/develop/api), puedes:

- **Exportar un chat** como Markdown o JSON (`GET /v1/conversations/{id}/export`). La exportación solo contiene lo que puedes ver.
- **Compartir un enlace de solo lectura** a un chat (`POST /v1/conversations/{id}/share` con `public: true`). El enlace muestra el chat como lo vio quien lo inició, con los adjuntos enumerados solo por nombre. Compartir de nuevo da un enlace nuevo; `public: false` lo desactiva. Solo quien inició el chat o quienes gestionan el bot pueden compartirlo, y un chat que contiene datos personales de un dispositivo no se puede hacer público.

La app todavía no tiene botones para esto.

## Límites

- Una plantilla contiene como máximo 30 habilidades, 20 rutinas, 200 recuerdos y 20,000 caracteres de instrucciones. Las importaciones de agentes que superan estos límites se recortan, con una nota.
- Las subidas de agentes pueden ocupar hasta 50 MB y 3,000 archivos.
- Los enlaces para compartir plantillas no se pueden revocar desde la app; vencen después de 30 días.
- La app solo comparte un bot con miembros individuales. El acceso por rol necesita la API (`PUT /v1/bots/{id}/access`).
- Las versiones más recientes de OpenClaw guardan las tareas programadas en una base de datos, que no se lee, así que esas tareas no se traen.
- Los otros archivos se conservan un día después de importar un agente. Si el nuevo bot todavía no tiene computadora, no se pueden copiar; dale una computadora y vuelve a importar.

## Relacionado

- [Paquetes](/guide/packs): comparte varios bots con sus habilidades y rutinas en un solo enlace
- [Plantillas de bots](/develop/bot-templates)
- [Bots y modelos](/guide/bots)
- [Memoria y conocimiento](/guide/memory)
- [Espacios de trabajo y equipos](/guide/workspaces)
