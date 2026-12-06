# Notas de reuniones

Casama no manda un bot a tus llamadas. En cambio, un bot trabaja con las notas que tu app de reuniones ya toma, o con tu calendario, y las convierte en un resumen, decisiones y tareas pendientes que puedes encontrar después.

## Conectar una app de notas

Conecta la app que graba o transcribe tus reuniones y luego dásela al bot. Estas vienen de la [galería abierta](https://gallery.casama.ai/#app) y se conectan con un clic:

| App | Qué puede leer un bot |
| --- | --- |
| Fireflies | Transcripciones y resúmenes de reuniones |
| Granola | Notas y transcripciones de reuniones |
| Circleback | Notas de reuniones y tareas pendientes |
| Otter | Transcripciones y resúmenes de reuniones |
| Fathom | Grabaciones, notas y resúmenes |
| tl;dv | Grabaciones y notas |
| MeetGeek | Grabaciones y resúmenes |
| Krisp | Notas y transcripciones de reuniones |
| Plaud | Grabaciones, transcripciones y resúmenes |

1. Abre **Ajustes** → **Integraciones**, elige la pestaña **Explorar** y busca tu app.
2. Conéctala y elige qué bots pueden usarla. Consulta [Apps y conexiones](/guide/connections).

También puedes pedirle a un bot en el chat que la conecte; te muestra un botón **Conectar**.

Sin una app de notas, un bot puede trabajar igual con los eventos de tu calendario y con las notas que le envíes.

## Archivar las notas del día cada tarde

La idea de rutina **Notas de reuniones** lo hace por ti cada día laborable a las 6 p. m.:

- Reúne las notas del día de tu app de notas conectada o, si no, de los eventos de hoy en tu calendario y de lo que le hayas enviado al bot.
- Para cada reunión escribe un resumen de tres líneas, las decisiones y las tareas pendientes con responsables y fechas.
- Guarda un archivo Markdown por reunión en la carpeta del equipo, `shared/meetings/`, y los enlaza en su respuesta.
- Te pregunta antes de enviarle algo a alguien.

Para configurarla:

1. Abre el chat del bot, abre el menú **Más** y toca **Perfil del bot**, luego **Rutinas**.
2. Toca **Nueva rutina** y luego **Notas de reuniones** en **Ideas**.
3. Cambia las instrucciones o la hora si quieres y toca **Crear**.

Consulta [Rutinas](/guide/routines) para editar, pausar y terminar rutinas.

## Justo después de cada reunión

Una rutina de reuniones también puede ejecutarse un tiempo fijo después de que termina cada reunión, como “5 minutos después de que termine cada standup”, para que las notas estén listas mientras la reunión está fresca.

En la app, las rutinas de **Reuniones** cuentan desde el inicio de la reunión (hasta **15 min** después). Para contar desde el final, crea la rutina con la [API](/develop/api) con `anchor: "end"` en su activador de calendario:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Envíala a `POST /v1/routines`. `offset_minutes` cuenta desde el final, así que `5` son cinco minutos después de que termina la reunión. Los demás filtros de calendario funcionan como en la app. Consulta [Activadores de reuniones](/guide/routines#meeting-triggers).

## Límites

- Casama no tiene un bot de reuniones que entre a las llamadas y las grabe. Usa una app de notas para eso.
- Contar desde el final de una reunión solo se configura con la API; la app todavía no lo ofrece.
- Las conexiones con apps de notas siguen la documentación pública de cada proveedor y no todas se han probado con cuentas reales.

## Relacionado

- [Rutinas](/guide/routines)
- [Apps y conexiones](/guide/connections)
- [Computadoras](/guide/computers)
- [Biblioteca](/guide/library)
