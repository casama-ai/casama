# Memoria y conocimiento

<img class="doc-art" src="/art/memory.webp" srcset="/art/memory-800.webp 800w, /art/memory.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="A lamp-lit cabinet of small shelves, each holding a glowing jar with a keepsake inside.">

Los bots recuerdan lo importante de ti y de tu trabajo, para que no tengas que repetirte: algo que le dices a un bot en un chat, lo puede recordar en el siguiente. El conocimiento es otra cosa: son documentos que le das a un bot, como archivos, un sitio web o un repositorio de GitHub, en los que busca y que cita cuando son relevantes.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-memory-v2-light.webp" alt="Anna's memory list: pinned preferences, facts and a past booking"><img class="shot-dark" src="/screens/casama-memory-v2-dark.webp" alt=""><figcaption>What a bot remembers, with the pinned ones on top.</figcaption></figure>

| | Memoria | Conocimiento |
| --- | --- | --- |
| Qué contiene | Notas breves: datos, preferencias, resúmenes de trabajo anterior | Tus documentos, divididos en pasajes |
| De dónde viene | El bot la escribe mientras chateas | Tú agregas fuentes; Casama las lee |
| Cómo la usa el bot | Las notas más relevantes están en cada ejecución | El bot busca en él cuando una pregunta lo requiere y cita la fuente |
| Dónde gestionarlo | **Memoria** | **Perfil del bot** → **Conocimiento** |

## Qué recuerdan los bots

Cada bot tiene su propia memoria; los bots nunca leen la de otros. Un recuerdo es de uno de estos tipos:

| Tipo | Qué es |
| --- | --- |
| **Dato** | Algo cierto sobre ti, tu trabajo o las personas con las que trabajas. |
| **Preferencia** | Cómo te gusta que se hagan las cosas, como un estilo de redacción o un formato. |
| **Episodio** | Un resumen de una parte anterior de una conversación larga. |
| **Resumen** | Un resumen de trabajo anterior. |

Los recuerdos se escriben de tres formas:

- **Después de cada ejecución**, el modelo económico del bot lee el último intercambio y guarda hasta 10 datos y preferencias duraderos. Se omiten la charla trivial y los pedidos puntuales.
- **Cuando lo pides**, el bot guarda un recuerdo por su cuenta (“recuerda que estoy en America/Chicago”). Guardar un recuerdo nunca necesita tu aprobación, sea cual sea la autonomía del bot.
- **Cuando un chat se alarga**, los mensajes más antiguos se resumen una vez que el historial del chat supera unos 16,000 tokens (o el 70% de la ventana de contexto del modelo, si es menor), y el resumen se guarda como un episodio.

Un recuerdo nuevo que dice casi lo mismo que uno existente lo actualiza en lugar de agregar una copia. Sin embeddings, solo se detectan los duplicados exactos.

### Cómo recuerdan los bots

Al inicio de cada ejecución, el bot recibe los 8 recuerdos más relevantes para tu mensaje, además de todos los recuerdos fijados. Casama los encuentra combinando significado y coincidencia de palabras.

Buscar por significado necesita embeddings. Usan la clave de API de OpenAI del espacio de trabajo o, si no, la clave compartida de OpenRouter del servidor (como en Casama Cloud). Sin ninguna de las dos, la memoria solo busca por palabras. Iniciar sesión con un plan de ChatGPT no ofrece embeddings.

## Ver y editar la memoria

1. Abre el chat de un bot, selecciona **Más** (el botón **…**) → **Perfil del bot** y luego **Memoria**.
2. Cada recuerdo muestra su tipo. Escribe en el campo de búsqueda para filtrar la lista: cada palabra que escribas debe coincidir, en cualquier orden.
3. Abre el menú de un recuerdo para:
   - **Fijar** o **Desfijar**: los recuerdos fijados siempre están en el contexto del bot.
   - **Editar**: cambia el texto. El bot usa la nueva versión la próxima vez que sea relevante.
   - **Eliminar**: el recuerdo desaparece para siempre.

### Agregar un recuerdo tú mismo

1. En la pantalla **Memoria**, selecciona **Agregar recuerdo** (el botón **+**).
2. Elige **Dato** o **Preferencia** y escríbelo, por ejemplo “Nuestro año fiscal empieza en abril”.
3. Selecciona **Guardar**.

Se guarda como cualquier recuerdo que haya guardado el bot. Solo quienes gestionan el bot pueden agregar recuerdos aquí. También puedes decírselo al bot en el chat o importar recuerdos (más abajo).

Desde la CLI:

```sh
casama memory list Anna
casama memory list Anna --search "timezone"
```

## Sobre ti

La memoria de un bot pertenece a ese bot. **Sobre ti** te pertenece a ti, y todos los bots que usas la leen, en todos los espacios de trabajo. Ábrela desde la tarjeta en la parte superior de **Ajustes**.

Tu foto de perfil también se configura aquí: tócala para **Tomar una foto**, **Elegir una foto** o **Quitar foto**. Si iniciaste sesión con Google, tu foto de Google se copia la primera vez, y **Usar mi foto de Google** la recupera. Tu foto aparece en tu avatar y en la lista de miembros del espacio de trabajo.

| Campo | Dónde la usan los bots |
| --- | --- |
| **¿Cómo deberían llamarte los bots?** | En todas partes. Se completa con el nombre de tu inicio de sesión y se pregunta una vez en el chat de bienvenida. |
| **Pronombres** (opcional) | En todas partes. |
| **Cómo me gustan las respuestas** | En todas partes, por ejemplo “respuestas cortas, sin emojis”. |
| **Sobre mí** | Solo donde se comparte (ver abajo). |
| **Lo que aprendieron los bots** | Solo donde se comparte (ver abajo). |

Cuando un bot aprende algo sobre ti en el chat (tu trabajo, tu familia, tus lugares, tus gustos), lo guarda en Sobre ti en lugar de en su propia memoria, que pueden ver otras personas que usan ese bot. El chat muestra **Guardado en tu perfil** con **Deshacer**. Los datos sobre el trabajo, como proyectos, clientes y herramientas, se quedan en la memoria del bot. Los bots no guardan temas de salud, religión, política, sexualidad ni problemas de dinero salvo que les pidas que lo recuerden. Para que los bots dejen de guardar datos sobre ti, desactiva **Aprender sobre mí en los chats**. Puedes agregar, editar, fijar y eliminar datos tú mismo, e **Importar de ChatGPT o Claude** los completa con la memoria de otro asistente.

**Dónde se comparte:** Sobre mí y los datos aprendidos solo se usan en espacios de trabajo donde eres el único miembro. En un espacio de trabajo de equipo están desactivados hasta que actives **Usar lo que compartí en …** para ese espacio de trabajo, y se desactivan solos cuando alguien más se une a uno de tus espacios de trabajo. Solo tú puedes ver Sobre ti. Está en tu exportación de datos y se elimina con tu cuenta. Mientras pertenezcas a un espacio de trabajo con cifrado en reposo activado, Sobre ti se cifra con una clave propia.

**Sitios para adultos:** desactivado de forma predeterminada. Actívalo en Sobre ti, o selecciona **Permitir** cuando un bot lo pida, y confirma que tienes 18 años o más. Entonces los bots abren sitios web para adultos cuando lo pides y enumeran lo que hay como texto, sin imágenes. Solo funciona cuando lo pides desde Casama en la web, la app de escritorio o la descarga directa para Android (no en las apps de App Store, Google Play ni Mac App Store), y solo en un chat que nadie más lee. Nada que involucre a menores, material no consentido o personas privadas reales, sin importar el ajuste.

## Importar recuerdos de ChatGPT o Claude

Si ChatGPT o Claude ya te conocen, trae eso contigo.

1. Abre la pantalla **Memoria** del bot y selecciona el botón de importar (**Importar recuerdos de ChatGPT o Claude**).
2. **Copia** la instrucción en ChatGPT o Claude, pega su respuesta en **Su respuesta** y selecciona **Siguiente**.
3. Casama convierte la respuesta en datos y preferencias. Desmarca lo que esté mal y selecciona **Guardar**.

Solo quienes gestionan el bot pueden importar recuerdos. Consulta [Plantillas, compartir e importar](/guide/sharing) para importar agentes completos.

## Dónde se guarda la memoria

De forma predeterminada, la memoria vive en tu base de datos de Casama. Los propietarios y administradores del espacio de trabajo pueden guardarla en Honcho o Supermemory, con la cuenta propia del espacio de trabajo. La pantalla de memoria, la exportación de datos y la eliminación de la cuenta funcionan igual en ambos casos.

1. Ve a **Ajustes** → **Ajustes del espacio de trabajo** → **Dónde se guarda la memoria**.
2. Elige **Supermemory** o **Honcho** y pega la **Clave de API**.
3. Opcional: para Honcho, un **Espacio de trabajo de Honcho** (déjalo vacío para usar uno creado para este espacio de trabajo de Casama). Para un Honcho o Supermemory autoalojado, su **Dirección del servidor**.
4. Activa **Copiar recuerdos actuales** para traer los recuerdos de todos los bots, incluidos los fijados.
5. Selecciona **Guardar**. Casama comprueba la conexión antes de guardar.

Para volver, abre la misma hoja y elige **Volver a usar memoria integrada**. Los recuerdos guardados en el proveedor se quedan ahí, y los recuerdos integrados nunca se quitaron.

::: warning Eliminaciones en Honcho
Honcho no puede eliminar un solo mensaje, así que eliminar un recuerdo ahí lo oculta en lugar de borrarlo. Eliminar tu cuenta elimina toda la sesión de Honcho de cada bot.
:::

## Agregar conocimiento

Dale a un bot documentos para buscar y responderá a partir de ellos citando la fuente.

1. Abre **Perfil del bot** → **Conocimiento** y luego **Agregar conocimiento**.
2. Elige qué agregar:
   - **Archivos**: selecciona **Elegir archivos** y elige archivos PDF, Word (`.docx`), Markdown, HTML, CSV o de texto, hasta 50 a la vez.
   - **Sitio web**: escribe la **Dirección del sitio web**. Casama lee hasta 50 páginas del mismo sitio.
   - **GitHub**: pega un **Enlace de GitHub** a un repositorio. Casama lee hasta 300 de sus archivos Markdown, de texto, HTML y CSV.
3. Los propietarios y administradores del espacio de trabajo pueden activar **Compartir con cada bot del espacio de trabajo**.
4. Selecciona **Agregar**.

Las fuentes se leen en aproximadamente un minuto. Cada una muestra **Esperando lectura**, **Leyendo…**, el número de documentos y pasajes, o por qué no se pudo leer. Usa **Sincronizar ahora** para volver a leer una fuente, o **Eliminar** para quitarla.

Los PDF se leen página por página, y se usa el título propio del PDF cuando lo tiene. Un PDF escaneado no tiene texto que leer, así que falla con “This PDF has no text to read, probably because it's a scan” en lugar de agregarse vacío. Sube una versión con texto seleccionable.

Las lecturas de sitios web siguen el `robots.txt` del sitio y se identifican como `CasamaBot`. Los repositorios privados usan el secreto `GITHUB_TOKEN` del espacio de trabajo (permitido para `api.github.com`). Consulta [Apps y conexiones](/guide/connections).

### Cómo se mantiene al día el conocimiento

- Los archivos subidos se leen una vez.
- Los sitios web, repositorios y fuentes de conexiones se actualizan cada 24 horas. Con la API puedes elegir cualquier intervalo de 1 a 168 horas al agregar una fuente (`sync_every_hours`).
- Una actualización solo vuelve a generar los embeddings de los pasajes que cambiaron, y una fuente sin cambios no se reescribe en absoluto, así que actualizar seguido un sitio que casi no cambia no cuesta casi nada.
- Una fuente que falla se reintenta en 6 horas. Un archivo ilegible se informa sin detener el resto.

### Cómo usan los bots el conocimiento

Cuando una pregunta lo requiere, el bot busca en sus propias fuentes y en las compartidas del espacio de trabajo, con la misma búsqueda por significado y palabras que la memoria. Los resultados llegan como pasajes numerados con el documento, en qué parte está (un encabezado, una página o filas de un CSV) y un enlace, y se le pide al bot que los cite. En el chat, el paso de búsqueda enumera las fuentes que usó.

Todos los que pueden chatear con un bot comparten su conocimiento, porque las fuentes pertenecen al bot o al espacio de trabajo, no a una persona. Solo quienes gestionan el bot pueden cambiar sus fuentes, y solo los administradores pueden cambiar las compartidas.

## Cifrado

Con el cifrado en reposo activado, los recuerdos y los pasajes de conocimiento se cifran antes de guardarse. La búsqueda entonces coincide por significado, no por palabras exactas en el texto cifrado. Consulta [Privacidad y seguridad](/guide/privacy).

## Límites

- Los **PDF escaneados** no se pueden leer: el reconocimiento de texto (OCR) no está disponible.
- Las **fuentes de conexiones** (indexar lo que devuelve una app conectada como Notion o Google Drive) solo funcionan con la API (`POST /v1/knowledge-sources` con `kind: connection`). Los cambios en la app se recogen en la siguiente actualización, no al instante.
- La app no puede cambiar la frecuencia con que se actualiza una fuente, y el intervalo no se puede cambiar después de agregar una fuente.
- La app no puede cambiar el límite de páginas de un sitio web. Con la API, `max_pages` llega hasta 200.
- Honcho y Supermemory solo detectan recuerdos duplicados exactos, no casi duplicados. Los recuerdos no se pueden devolver de un proveedor a la memoria integrada.
- La búsqueda en el chat muestra las fuentes en el paso de búsqueda, no como una lista aparte bajo la respuesta.

## Relacionado

- [Chatear con un bot](/guide/chat)
- [Plantillas, compartir e importar](/guide/sharing)
- [Privacidad y seguridad](/guide/privacy)
- [Bots y modelos](/guide/bots)
