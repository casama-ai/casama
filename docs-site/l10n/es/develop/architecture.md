---
description: "Cómo está construido Casama: un mapa del repositorio, el recorrido de un mensaje de chat desde la app hasta la computadora de un bot y de vuelta, y dónde están los límites de seguridad."
---

# Cómo está construido Casama

Esta página es para quienes quieren leer o cambiar el código de Casama. Traza un mapa del repositorio, sigue un mensaje de chat desde la app hasta una computadora y de vuelta, y muestra dónde están los límites de seguridad. Para preparar una máquina de desarrollo, consulta [Contribuir a Casama](/develop/contributing).

## Las piezas

Un servidor de Casama es un pequeño conjunto de servicios alrededor de una base de datos Postgres:

| Servicio                   | Qué hace                                                                                    |
| ------------------------- | ----------------------------------------------------------------------------------------------- |
| **API**                   | La API HTTP bajo `/v1`, el flujo de ejecuciones en vivo, los webhooks entrantes, A2A y el servidor MCP alojado |
| **Worker**                | Ejecuta los bots: cada ejecución es un flujo de trabajo duradero que sobrevive a un fallo o un reinicio                      |
| **Supabase**              | Postgres, Auth, Realtime y Vault. Todas las tablas tienen seguridad a nivel de fila                          |
| **Supervisor**            | Inicia, detiene y se comunica con las computadoras. Es el único servicio con el socket de Docker             |
| **Computadoras**             | Un contenedor por computadora, con `computerd` dentro                                             |
| **Proxy de salida**          | La vía de cada computadora a internet. Bloquea las direcciones privadas                               |
| **Relé TURN**            | Transporta la vista en vivo de una computadora de escritorio                                                     |
| **Servidor de páginas**          | Sirve las páginas que crean los bots, desde su propio origen                                                   |

La API y el worker son una sola base de código TypeScript. `MODE=api` sirve HTTP y `MODE=worker` ejecuta flujos de trabajo. Casama Cloud ejecuta las fuentes TypeScript directamente con Node.js. Las imágenes para autoalojar contienen el mismo código empaquetado y minificado.

El archivo compose de la versión autoalojada agrega algunos servicios opcionales: `connector` para el [acceso remoto](/self-hosting/remote-access), `backup`, SearXNG para la búsqueda web, un renderizador de PDF, Caddy para HTTPS, y Prometheus y Grafana para la supervisión.

## Mapa del repositorio

| Carpeta                  | Qué contiene                                                                                                       |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `apps/server`           | La API (`src/api`, con las rutas del reloj en `src/api/routes/watch.ts`) y el worker (`src/worker`), la facturación, Casama Link (`src/link`) y el servidor de páginas (`src/pages`) |
| `apps/supervisor`       | La API HTTP del supervisor y el proxy de terminal                                                                       |
| `packages/contracts`    | Todas las rutas y esquemas (Zod), incluidos los del reloj (`src/watch.ts`, `src/routes/watch.ts`). El documento OpenAPI y el cliente de Dart se generan a partir de ellos |
| `packages/agent`        | El runtime del agente: el bucle de ejecución, la construcción del contexto, la memoria, las herramientas, el gateway de modelos y las integraciones; los textos y las instantáneas del reloj (`src/watch.ts`) |
| `packages/db`           | El esquema de Drizzle extraído de las migraciones, el cliente de la base de datos, `withUserSession` y utilidades para pruebas           |
| `packages/domain`       | Lógica pura sin E/S: roles, aprobaciones, presupuestos, límites y qué riesgos puede permitir un reloj (`src/watch.ts`)     |
| `packages/formats`      | Los formatos para creadores y sus comprobaciones: habilidades, Agent Plugins, paquetes, tarjetas de plugin y tarjetas en vivo, los documentos de la galería, las imágenes de los bots (Apache-2.0) |
| `packages/safety`       | Las reglas de seguridad: aprobaciones, reglas de acción, lo que un bot nunca puede hacer en sitios web, roles, horas de silencio, ocultación de secretos |
| `packages/sandbox`      | La interfaz del proveedor de computadoras, el proveedor de Docker, el cliente de `computerd` y los almacenes de objetos                    |
| `packages/mcp`          | `@casama/mcp`, el servidor MCP que permite a las herramientas de programación manejar tus bots                                               |
| `packages/plugin-check` | `casama-plugin-check`, el verificador de plugins, que también se ejecuta como GitHub Action                                              |
| `packages/evals`        | Evaluaciones de agentes y sus tareas                                                                                  |
| `packages/observability`| Registros, OpenTelemetry y reporte de errores                                                                         |
| `client`                | La app de Flutter para iOS, Android, macOS, Windows, Linux y la web                                                |
| `client/ios/CasamaWatch` | La app de Apple Watch (SwiftUI, watchOS 26). `CasamaWatchWidgets`, a su lado, contiene sus complicaciones, widgets de la Pila inteligente y controles; `Shared` contiene lo que usan ambos (cliente de la API, modelos, almacén de claves, textos) |
| `client/wear`           | La app de Wear OS: su propio proyecto de Gradle, así que las compilaciones del teléfono nunca la compilan. Pantallas de Compose, tiles, complicaciones, notificaciones |
| `client/lib/features/watch` | La parte de los relojes en el teléfono: el puente que inicia sesión en un reloj, y Ajustes → Reloj                           |
| `dart/casama_api`       | El cliente REST de Dart generado. No lo edites a mano                                                              |
| `dart/casama_sdk`       | El [SDK de Dart](/develop/sdk): inicio de sesión, eventos de ejecución tipados, seguimiento de ejecuciones en vivo                                         |
| `dart/cli`              | La [CLI `casama`](/develop/cli)                                                                                   |
| `dart/computerd`        | El agente dentro de cada computadora, y en tu propia máquina en el modo de compañero de escritorio                                 |
| `supabase`              | Las migraciones (la fuente de verdad del esquema) y las pruebas pgTAP en `supabase/tests`. Las claves de reloj están en `20270207100001_watch_keys.sql` |
| `infra`                 | Archivos compose, imágenes de computadoras, el proxy de salida, TURN, el conector de acceso remoto, copias de seguridad, Helm, supervisión    |
| `ee`                    | Funciones empresariales con una licencia aparte: exportación del registro de auditoría e inicio de sesión único SAML                            |
| `skills`                | Las habilidades incluidas en cada servidor                                                                               |
| `gallery`               | El sitio de la galería: temas, fondos de pantalla, habilidades, apps, bots de inicio, ideas de rutinas y plugins                       |
| `site`                  | El sitio web casama.ai                                                                                              |
| `link-site`             | La página propia de casama.link: qué es una dirección de Casama Link y cómo denunciar una (D-317)                              |
| `docs-site`             | Esta documentación (VitePress)                                                                                             |
| `deploy`                | Plantillas de despliegue con un clic para plataformas de hosting                                                                   |
| `examples`              | Un plugin de ejemplo y una app de ejemplo con el SDK                                                                               |
| `scripts`               | Scripts de desarrollo, pruebas y empaquetado. Para las apps de reloj: `package-wear.sh`, `test-watch-swift.sh`, `test-wear-kotlin.sh` |
| `docs`                  | Registros del proyecto: notas de arquitectura y el registro de decisiones                                                          |

## Un mensaje de chat, de principio a fin

1. **La app lo envía.** La app llama a `POST /v1/conversations/{id}/messages`. Las lecturas y ediciones simples van directo a Supabase con seguridad a nivel de fila; todo lo que hace trabajo pasa por la API.
2. **La API lo registra.** Dentro de la sesión de base de datos de la persona, la API guarda el mensaje, crea una ejecución en cola y pone en cola un flujo de trabajo `agentRun`, con el id de la ejecución como id del flujo. Responde de inmediato con el id de la ejecución.
3. **El worker lo ejecuta.** Un worker toma el flujo de trabajo. Comprueba que la ejecución esté permitida (presupuesto, cuota, un modelo configurado), recupera recuerdos y construye el contexto.
4. **El modelo responde.** Las llamadas al modelo pasan por el gateway de modelos, que recurre al siguiente modelo ante límites de frecuencia, errores del servidor y tiempos de espera agotados. Cada llamada al modelo y cada llamada a una herramienta es su propio paso duradero, así que un worker que falla se reanuda en el último paso terminado en lugar de empezar de cero.
5. **Las herramientas tocan una computadora.** Cuando una herramienta necesita una computadora (`shell.exec`, archivos, el navegador), el worker le pide al supervisor que inicie o despierte la computadora del bot y luego envía el comando a `computerd` dentro de ella. Todo lo que la computadora descarga de internet pasa por el proxy de salida. Una ejecución puede tener un segundo lugar donde trabajar: la computadora propia de la persona por la que actúa, cuando esa persona deja entrar a ese bot (la app de escritorio ejecuta `computerd` allí y la API abre un túnel hacia ella). `packages/agent/src/places.ts` determina los lugares de una ejecución, cada llamada a una herramienta de computadora indica uno con `where` o usa el predeterminado de la ejecución, y la propia computadora del bot es siempre ese predeterminado salvo que la persona elija otra cosa.
6. **Las aprobaciones la pausan.** Si una llamada a una herramienta necesita la aprobación de una persona, la ejecución emite `approval.requested` y espera, de forma duradera, el tiempo que haga falta.
7. **Los eventos vuelven en streaming.** Cada paso agrega un evento de ejecución numerado en una sola transacción. Un trigger de la base de datos lo difunde por Supabase Realtime, que la app escucha, y por `NOTIFY` de Postgres, que la API reenvía al flujo de eventos enviados por el servidor en `/v1/runs/{id}/events` que usan la CLI y el SDK. Los clientes que se pierden eventos se ponen al día por número de secuencia.
8. **La ejecución termina.** El worker guarda la respuesta, extrae recuerdos nuevos, registra el uso y emite `run.completed`. Una solicitud de cancelación se detecta en menos de medio segundo durante el streaming, o en el siguiente paso.

Las rutinas, los webhooks, las apps de chat, las llamadas A2A y los activadores de dispositivos inician ejecuciones de la misma forma: crean una ejecución y ponen en cola el mismo flujo de trabajo.

## Lo esencial del modelo de datos

El esquema está en `supabase/migrations`. Las tablas con las que te encontrarás primero:

- **`organizations`** (espacios de trabajo), **`memberships`** con un rol (owner, admin, member) y **`profiles`**. Casi todas las demás filas llevan un `org_id`.
- **`bots`**, con sus instrucciones, modelo, nivel de autonomía y computadora predeterminada.
- **`conversations`** y **`messages`**: los chats. Una conversación puede incluir más de un bot.
- **`runs`** y **`run_events`**: una ejecución por cada pieza de trabajo de un bot, y su registro de eventos sin huecos.
- **`computers`** y **`checkpoints`**: la computadora de un bot y sus estados guardados.
- **`memories`**, **`skills`**, **`routines`**, **`tasks`**, **`approvals`**, **`integrations`**, **`secrets`** y **`model_credentials`**.
- **`creations`**: la Biblioteca, una fila por cada cosa que creó un bot (páginas, imágenes, archivos).
- **`usage_ledger`**: cada llamada a un modelo y cada segundo de tiempo de computadora, con su costo.
- **`watch_keys`**: una fila por cada reloj con sesión iniciada (solo la huella de la clave), con **`watch_key_requests`** para los códigos de inicio de sesión y **`watch_prefs`** para lo que pueden hacer los relojes de una persona.

Las claves de modelos y los secretos con nombre están en Supabase Vault. Las tablas solo guardan una referencia a ellos.

## Límites de seguridad

- **Postgres impone el aislamiento entre espacios de trabajo.** La API ejecuta cada solicitud dentro de `withUserSession`, que cambia la transacción al rol `authenticated` con los claims del JWT de quien llama. Las políticas de seguridad a nivel de fila, construidas sobre funciones como `is_member`, `has_role` y `can_access_bot`, deciden qué puede ver esa persona. Un error en una ruta no puede leer las filas de otro espacio de trabajo.
- **El worker no es superusuario.** Se conecta con su propio rol de base de datos, con políticas explícitas por tabla y sin forma de saltarse la seguridad a nivel de fila. Las tablas nuevas le dan acceso con `public.allow_worker`.
- **Los secretos nunca llegan al modelo.** Las claves se escriben en Vault a través de la API y nunca se devuelven. Las herramientas escriben `{{secret:NAME}}`, y el worker pone el valor solo cuando el host de destino está en la lista de permitidos de ese secreto. Cada evento, mensaje y resultado de herramienta pasa por un filtro que conoce los secretos de la ejecución y los oculta.
- **El contenido no confiable va marcado.** Las páginas web, los archivos y la salida de las herramientas se envuelven como no confiables en el contexto del modelo, y el HTTP saliente de las herramientas rechaza las direcciones privadas, de loopback y de metadatos de la nube después de la resolución DNS.
- **Las computadoras están blindadas.** Cada computadora se ejecuta como el usuario 1000 con un sistema de archivos raíz de solo lectura, sin ninguna capacidad de Linux, con `no-new-privileges` y un límite de procesos, en su propia red interna. Su única salida es el proxy de salida, con credenciales por computadora. Solo el supervisor tiene el socket de Docker.
- **El filtro de registro de Casama Cloud está en un solo lugar.** El hook "before user created" de Supabase Auth contiene una regla que solo deja crear una cuenta nueva a una dirección que esté en `waitlist_entries` (admitida por un lote, un código de invitación o a mano), o con una invitación vigente a un espacio de trabajo y un puesto libre. Los códigos de campaña están en `invite_campaigns`, el interruptor es el ajuste `signup_gate`, y un bucle del worker envía los correos "You're in" y vincula los registros con sus entradas. Solo existe donde la facturación está activa, así que un servidor autoalojado nunca se lo encuentra.
- **Las acciones riesgosas necesitan a una persona.** Las reglas de aprobación de `packages/safety` combinan el nivel de autonomía del bot, el riesgo de cada herramienta y los permisos permanentes de "permitir siempre".
- **La computadora propia de una persona se presta, nunca se asigna.** La computadora de un bot es siempre una de las computadoras en la nube del espacio de trabajo (un trigger de la base de datos impide que `bots.default_computer_id` apunte a una personal). La computadora de una persona es un lugar solo en las ejecuciones que actúan por esa persona, solo para los bots de su lista de permitidos y nunca en ejecuciones en segundo plano (apps de chat, seguimientos, webhooks); una rutina llega a ella solo cuando quien la creó la configuró así. El túnel vuelve a comprobar la lista de permitidos en cada llamada.
- **Las páginas de los bots tienen su propio origen.** Las páginas que publican los bots se sirven desde otra dirección con una política de seguridad de contenido estricta, así que una página no puede llegar a la sesión de la app.
- **El contenido se puede cifrar en reposo** por espacio de trabajo, con claves envueltas localmente o con AWS KMS.

## Código generado

`packages/contracts` es la única fuente de la API. `pnpm gen` escribe `packages/contracts/openapi.json` (servido como la [referencia de la API](/api/)) y regenera `dart/casama_api` y los archivos generados del SDK. `pnpm --filter @casama/db pull` regenera el esquema de Drizzle a partir de la base de datos. La CI falla si algún archivo generado está desactualizado.

## Por qué las cosas son como son

`docs/DECISIONS.md` en el repositorio registra cada decisión de diseño con su razonamiento, numeradas desde `D-001`. `docs/ARCHITECTURE.md` es el mapa detallado de lo construido, con los archivos detrás de cada función. Busca en ambos antes de cambiar algo que parezca intencional.
