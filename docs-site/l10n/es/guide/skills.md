# Habilidades

Una habilidad es un conjunto de instrucciones que un bot carga cuando una tarea lo requiere, como el estilo de tu empresa para los informes o los pasos para limpiar una hoja de cálculo. Las habilidades mantienen cortas las instrucciones permanentes de un bot: el bot siempre sabe qué habilidades tiene y lee el texto completo solo cuando necesita una.

## Cómo funcionan las habilidades

En cada ejecución, un bot ve el nombre y la descripción de una línea de cada habilidad activada que puede usar. Cuando una tarea coincide con una descripción, el bot carga las instrucciones completas de esa habilidad. El chat lo muestra como **Habilidad cargada: …**. Los archivos que vienen con la habilidad se copian en `~/skills/<name>/` en la computadora del bot, para que sus scripts se puedan ejecutar ahí.

Una habilidad pertenece a todo el espacio de trabajo, para que todos los bots puedan usarla, o a un solo bot.

También puedes asegurarte de que un bot use una habilidad: escribe `/` en el campo de mensaje y elígela. Consulta [Chatear con un bot](/guide/chat).

## El formato de las habilidades

Casama usa la estructura abierta Agent Skills, así que las habilidades escritas para otras apps que la leen también funcionan aquí. Una habilidad es una carpeta con un archivo `SKILL.md` y, opcionalmente, otros archivos:

```text
weekly-report/
├── SKILL.md
├── template.md
└── scripts/
    └── build.py
```

`SKILL.md` empieza con un encabezado de metadatos (front matter) y luego las instrucciones en Markdown:

```markdown
---
name: weekly-report
description: Turn the week's notes into a one-page report for the team.
---

# Steps

1. Read the notes in ~/workspace/notes from the last 7 days.
2. Fill in template.md: wins, problems, next week.
3. Keep it under one page.
```

| Campo o regla | Requisito |
| --- | --- |
| `name` | Letras minúsculas, dígitos, `-` y `_`, empezando con una letra o un dígito, hasta 63 caracteres. |
| `description` | Una línea. Los bots la leen para decidir cuándo aplica la habilidad, así que di cuándo usarla. |
| Archivos adicionales | Hasta 60 archivos, de 1 MB cada uno y 5 MB en total. |
| Scripts | Solo se ejecutan en la computadora de un bot, nunca en el servidor. |

## Crear una habilidad

1. Ve a **Ajustes** → **Habilidades** y selecciona **Nueva habilidad**.
2. Completa **Nombre (minúsculas, guiones)**, **Descripción en una línea** e **Instrucciones (Markdown)**.
3. Selecciona **Guardar**.

Las habilidades creadas aquí pertenecen a todo el espacio de trabajo. Usa el interruptor junto a una habilidad para desactivarla para todos los bots sin eliminarla. Para cambiar o quitar una habilidad, selecciónala y luego **Guardar** o **Eliminar habilidad**.

También puedes enseñarle una habilidad a un bot haciendo la tarea una vez mientras observa. Consulta [Enseñar mostrando](/guide/teach).

## Instalar desde el catálogo

Casama incluye un catálogo de habilidades ya hechas en siete categorías: Trabajo (notas de reuniones, preparación de reuniones, informe semanal, borradores de correo, clasificación de la bandeja de entrada, memorandos de decisiones, un resumen diario, especificaciones de funciones, PDF, Word y PowerPoint), Escritura (corrección, cambios de tono, publicaciones para redes sociales, esquemas de artículos), Investigación (informes de investigación, comparaciones, verificación de datos, resúmenes de documentos, una segunda revisión de afirmaciones, informes de la competencia), Datos (limpieza de CSV con un script de limpieza, fórmulas de hojas de cálculo, gráficos, Excel, un panel en HTML), Dinero (revisión de presupuestos, revisión de facturas), Desarrollo (revisión de código, reportes de errores, SQL, revisión de apps web, depuración sistemática) y Vida (viajes, comidas, regalos, entrenamientos, enseñar un tema).

El catálogo viene de la [galería abierta](https://gallery.casama.ai/#skill), así que las habilidades nuevas y mejoradas llegan sin actualizar la app, y cualquiera puede proponer una con un pull request. Cuando no se puede acceder a la galería, se muestra la copia que viene con Casama.

1. Ve a **Ajustes** → **Habilidades** y selecciona **Catálogo de habilidades**. El catálogo se abre en su propia página.
2. Busca o filtra por categoría. Selecciona una habilidad para leer sus instrucciones completas.
3. Selecciona **Instalar** y elige **Todo el espacio de trabajo** o un bot. Si todavía no hay bots, se instala de inmediato para todo el espacio de trabajo. Las habilidades instaladas muestran una marca de verificación.

Los propietarios y administradores del espacio de trabajo pueden instalar para todo el espacio de trabajo. Quienes gestionan un bot pueden instalar para ese bot.

## Importar desde GitHub

1. Ve a **Ajustes** → **Habilidades** y selecciona **Importar desde GitHub**.
2. Pega un enlace a una carpeta que contenga un `SKILL.md` y selecciona **Vista previa**.
3. Revisa `SKILL.md` y cada archivo de la carpeta. Los archivos binarios están marcados como tales.
4. En **Instalar para**, elige **Todo el espacio de trabajo** o un bot y selecciona **Instalar**.

Casama instala exactamente el commit que revisaste en la vista previa, así que un cambio publicado después de tu revisión nunca se cuela. La habilidad lleva la etiqueta de su repositorio.

Los repositorios privados necesitan un secreto del espacio de trabajo llamado `GITHUB_TOKEN` que esté permitido para `api.github.com`. Consulta [Apps y conexiones](/guide/connections).

### Actualizar una habilidad de GitHub

1. En **Ajustes** → **Habilidades**, selecciona **Buscar actualizaciones** en la habilidad.
2. Si hay un commit más reciente, revisa los cambios línea por línea en `SKILL.md` y los archivos **Agregados**, **Cambiados** y **Quitados**.
3. Selecciona **Actualizar**. Si no hay cambios, ves **Ya está actualizada.**

## Habilidades que escriben los bots

Un bot puede guardar una habilidad para sí mismo, por ejemplo después de que lo guíes en una tarea, y mejorar las habilidades que guardó. Las habilidades que guarda un bot pertenecen a ese bot y muestran **Guardada por un bot**.

- Un bot solo puede cambiar sus propias habilidades. Las habilidades del espacio de trabajo las cambian los administradores.
- Guardar o cambiar una habilidad es una acción de riesgo medio. Cuando necesita tu aprobación (consulta [Autonomía y aprobaciones](/guide/autonomy)), la tarjeta de aprobación muestra todo el `SKILL.md` en una habilidad nueva, o una comparación línea por línea en un cambio.

## Ideas de habilidades a partir del trabajo del propio bot

Los bots también aprenden de cómo salen sus ejecuciones y te sugieren habilidades para que las apruebes.

- **Una habilidad nueva.** Cuando un bot completa con éxito una tarea usando al menos dos herramientas y ninguna habilidad, y ya hizo tareas parecidas con éxito al menos dos veces, redacta una habilidad a partir de hasta cuatro de esas ejecuciones: un nombre, una descripción, los pasos y las herramientas que usó. Sugiere cada idea una sola vez.
- **Una habilidad mejor.** Cuando falla una ejecución que usó una habilidad, corriges al bot en tu siguiente mensaje (“no…”, “en realidad…”, “eso está mal”) o reaccionas a su respuesta con 👎, 😢 u otro emoji de descontento, el bot reescribe la habilidad y dice qué cambió. Un 👍 o ❤️ en una respuesta significa que funcionó, así que un “no” después no se toma como corrección de esa respuesta.

Para revisar las ideas:

1. Recibes una notificación. Toca **Te necesita**, en la parte superior de **Chats**. Las ideas aparecen como tarjetas, por ejemplo “Anna sugiere una habilidad: weekly-report” o “Anna sugiere mejorar weekly-report”.
2. Lee los pasos, las herramientas que **Usa** o el cambio línea por línea.
3. Selecciona **Guardar habilidad** o **Aplicar cambio**, o **Descartar**.

Las ideas esperan al propietario del bot. Para aplicarlas sin preguntar, agrega una regla de acción que permita `skills.create` o `skills.update` del bot. Consulta [Autonomía y aprobaciones](/guide/autonomy).

Las habilidades de plugins nunca se cambian de esta forma.

## Ver cómo va una habilidad

En **Ajustes** → **Habilidades**, selecciona **Cómo va** en una habilidad para ver cuántas veces se usó, con qué frecuencia salió bien, los fallos, las correcciones, el último problema y las **Versiones anteriores**. Cada cambio en una habilidad, de una persona o de un bot, conserva el texto anterior.

## Habilidades como archivos

Cada habilidad (y rutina) se puede exportar como archivos Markdown, editar en cualquier lugar y volver a importar, o mantener sincronizada con un repositorio de GitHub. Consulta [Archivos del espacio de trabajo](/develop/workspace-files).

## Límites

- Las ideas de habilidades aparecen en **Te necesita** y como notificación, no como una tarjeta en el chat.
- El aprendizaje solo cuenta las ejecuciones desde que la función llegó a tu servidor; el historial anterior no cuenta.
- Las ejecuciones en chats grupales no generan ideas de habilidades.
- Sin embeddings (una clave de API de OpenAI, o la clave compartida de OpenRouter del servidor), las ejecuciones parecidas solo se comparan por palabras en común.
- Las habilidades de plugins se gestionan con el plugin. Consulta [Plugins](/develop/plugins).

## Relacionado

- [Chatear con un bot](/guide/chat)
- [Enseñar mostrando](/guide/teach)
- [Archivos del espacio de trabajo](/develop/workspace-files)
- [Plugins](/develop/plugins)
- [Autonomía y aprobaciones](/guide/autonomy)
