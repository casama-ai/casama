# Bots y modelos

Un bot es un colega de IA con sus propias instrucciones, modelo, memoria, habilidades, rutinas y computadora. Crea un bot para cada tipo de trabajo que delegues, como un asistente de correo, un investigador o un programador, y dale a cada uno el modelo y los límites que mejor se ajusten al trabajo.

<ReelStrip :ids="['g6', 'g6b']" />

## Qué tiene un bot

| Parte | Qué es |
| --- | --- |
| Nombre e imagen | Una imagen propia, una mascota de nube o iniciales, que se muestra en la barra lateral, en cada respuesta, en las llamadas, en los widgets y en el reloj. |
| Instrucciones | Instrucciones permanentes (su prompt de sistema): su rol, cómo trabaja, su estilo y sus límites. |
| Modelo | Una clave de modelo de tu espacio de trabajo más un id de modelo. Un bot también puede tener modelos de respaldo y un modelo más barato para los pasos internos. En Casama Cloud, Casama elige el modelo y no necesitas una clave. |
| Autonomía | Con qué frecuencia pregunta antes de actuar. Consulta [Autonomía y aprobaciones](/guide/autonomy). |
| Presupuesto | Un tope de gasto por ejecución y por día. Consulta [Presupuestos y límites de ejecución](#budgets-and-run-limits). |
| Computadora | Donde ejecuta comandos, navega y guarda archivos. Consulta [Computadoras](/guide/computers). |
| Memoria, habilidades, rutinas | Lo que recuerda, las instrucciones que puede cargar y el trabajo que hace por su cuenta más adelante. |

## Crear un bot

En Casama Cloud, los bots usan los modelos propios de Casama, así que no hay nada que configurar antes. En un servidor autoalojado necesitas una clave de modelo; si tu espacio de trabajo no tiene ninguna, la hoja **Nuevo bot** muestra ahí mismo el formulario para agregar una clave.

1. En la barra lateral, selecciona **Agregar** (el botón **+**) y luego **Nuevo bot**.
2. En **Personalidad**, toca una de las opciones rápidas, o **Ver todo** para ver todas las personalidades (consulta [Personalidades y bots de inicio](#personas-and-starter-bots)). Déjalo en **En blanco** para empezar desde cero. La tarjeta debajo de las opciones muestra la personalidad y contiene sus **Instrucciones**; edítalas como quieras.
3. En **Nombre e ícono**, escribe un **Nombre del bot** y elige **Imagen** (una tuya), una mascota de nube o **Iniciales**. Si dejas el nombre vacío, el bot se llama Chief.
4. Solo en servidores autoalojados: la clave de modelo y el modelo que Casama eligió por ti están en **Avanzado**. Cámbialos ahí si quieres.
5. Selecciona **Crear**. Se abre el chat del bot, listo para tu primer mensaje.

Los bots nuevos empiezan con la autonomía **Preguntar en acciones arriesgadas** (salvo que una personalidad fije otro nivel), son visibles para todos en el espacio de trabajo y tienen un presupuesto de $1 por ejecución y $10 por día.

Desde la CLI, `casama bot create` acepta las mismas opciones y algunas más que la app no muestra:

```sh
casama credential list
casama bot create "Anna" --credential <key-id> \
  --fallback anthropic/claude-sonnet-5.5 \
  --cheap-model google/gemini-3.8-flash \
  --run-budget 2 --daily-budget 20 --private
```

Omite `--model` para usar el modelo predeterminado del servidor para el proveedor de la clave. Consulta [CLI](/develop/cli) para ver todas las opciones.

## Agregar una clave de modelo

En un servidor autoalojado, los bots piensan con tus propias claves de proveedores de modelos. Las claves pertenecen a un espacio de trabajo, se guardan cifradas y nunca se vuelven a mostrar después de guardarlas.

En Casama Cloud esta pantalla se llama **Modelos** (o **Claves de servicio** cuando los proveedores de modelos propios están desactivados). En **Quién ejecuta tus bots**, los administradores del espacio de trabajo pueden mantener **Casama** (incluido en tu plan, con los [créditos](/guide/usage#credits) del espacio de trabajo) o cambiar el valor predeterminado del espacio de trabajo a **Tu propio proveedor** para que los bots usen tu propia clave de API sin gastar créditos. Cada bot puede seguir el valor predeterminado del espacio de trabajo, quedarse en Casama o usar una clave específica.

1. Ve a **Ajustes** → **Claves de modelos** (**Modelos** en Casama Cloud).
2. En **Agregar clave**, elige un **Proveedor**, ponle una **Etiqueta** a la clave y pega la **Clave de API**. Para tu propio servidor, escribe también su **URL base**, por ejemplo `http://localhost:11434/v1`.
3. Selecciona **Agregar clave**.
4. Para comprobarla, abre el menú **Más** de la clave y elige **Probar clave**. Casama hace una llamada de un token y muestra **La clave funciona** con el modelo y el tiempo que tardó.

Cada clave muestra **Funciona**, **Con errores** o **Sin probar**. **Quitar** borra una clave; los bots que la usan dejan de funcionar hasta que les des otra clave.

Estos proveedores pueden ejecutar un bot:

| Proveedor | Notas |
| --- | --- |
| OpenRouter | Recomendado. Con una sola clave accedes a modelos de muchos proveedores. |
| OpenAI | Su primera clave de OpenAI también le da al espacio de trabajo embeddings para buscar en la memoria y el conocimiento. |
| Anthropic | |
| Google Gemini | |
| xAI | |
| Servidor compatible con OpenAI | Ollama, LM Studio, vLLM o cualquier servidor con una API al estilo de OpenAI. Necesita una **URL base**. Sus llamadas se registran en Uso a $0. Consulta [Modelos locales](#local-models). |
| ChatGPT | Tu plan de ChatGPT, conectado iniciando sesión en lugar de con una clave. Consulta más abajo. |

La misma pantalla también acepta claves que les dan a los bots otras capacidades, pero que no pueden ejecutar un bot: Brave Search, Tavily, Parallel y Serper (búsqueda web; primero se prueba tu propia clave y luego la búsqueda del servidor), Treg (datos de pago), y Google Maps y Mapbox (tiempos de viaje). Las imágenes usan una clave de OpenRouter, igual que el video, la lectura en voz alta y el dictado. Una clave de IA de Google sirve solo para las llamadas en vivo.

Desde la CLI: `casama credential add --provider openrouter --label Default`.

## Modelos locales

Un modelo en tu propia computadora o red (Ollama, LM Studio, vLLM) ejecuta tus bots gratis, en un servidor autoalojado. Agrégalo como **Servidor compatible con OpenAI** con su URL base, por ejemplo `http://127.0.0.1:11434/v1` para Ollama en la misma máquina.

- **Imágenes:** los modelos abiertos que leen imágenes se reconocen por su nombre (Gemma 3 y 4, LLaVA, Qwen-VL, Llama 3.2 Vision, Llama 4, MiniCPM-V, Moondream, Pixtral y otros), así que las imágenes que envías les llegan. Marca cualquier otro en su clave: `casama credential set <id> --vision-model my-model`.
- **Búsqueda en la memoria:** descarga un modelo de embeddings e indícalo en la clave, y la búsqueda en la memoria y el conocimiento encontrará coincidencias por significado en tu propia máquina: `ollama pull embeddinggemma`, luego `casama credential set <id> --embedding-model embeddinggemma`. Sin uno, la búsqueda compara palabras.
- **Lo que aún necesita internet u otra clave:** páginas web y búsqueda, apps en la nube, apps de chat, notificaciones a tu teléfono, crear imágenes y video, lectura en voz alta y dictado (una clave de OpenRouter), y llamadas en vivo (una clave de IA de Google).
- **Velocidad:** cada respuesta envía las instrucciones y herramientas del bot, unos cuantos miles de tokens. En una laptop, un modelo de 12B tarda un minuto o más por respuesta.

## Conectar un plan de ChatGPT

Con un plan de ChatGPT compatible puedes ejecutar tus bots con el plan en lugar de una clave de API. Sus llamadas al modelo cuentan para los límites de tu plan y solo tú puedes usarlo.

1. Abre la app de escritorio (macOS, Windows o Linux).
2. Ve a **Ajustes** → **Claves de modelos** y selecciona **Continuar con ChatGPT**.
3. Inicia sesión en ChatGPT en tu navegador y permite el uso del plan. La clave aparece como **Plan de ChatGPT**.

Desde la CLI, ejecuta `casama credential chatgpt` en su lugar. Los teléfonos y la app web no pueden iniciar el inicio de sesión, porque OpenAI solo regresa a una dirección en la misma computadora; te remiten a la app de escritorio o a la CLI.

Cómo funciona un plan de ChatGPT en Casama:

- **Solo tú puedes usarlo.** Una ejecución usa tu plan solo cuando actúa por ti: un mensaje que enviaste, una rutina que creaste o un trabajo iniciado desde alguno de ellos. En las ejecuciones de cualquier otra persona, el bot pasa a su siguiente modelo, o la ejecución falla con un mensaje que dice que el plan no es suyo.
- **Límites del plan.** Cuando llegas al límite de tu plan, la ejecución se detiene. Para continuar con el siguiente modelo del bot (que puede costar dinero), activa **Usar el siguiente modelo del bot al llegar al límite de mi plan** en el menú de la clave. Cuando eso pasa, el chat muestra “Se cambió al siguiente modelo”.
- **Costo.** El uso del plan se registra en Uso a $0.
- **Estado.** La clave muestra **Conectado**, **Uso del plan desactivado** (iniciaste sesión pero no permitiste el uso del plan) o **Iniciar sesión de nuevo** (el inicio de sesión dejó de funcionar; usa **Reconectar** desde la app de escritorio).
- **Administrar uso** abre tus ajustes de ChatGPT. **Quitar** también revoca el inicio de sesión.
- El plan no ofrece embeddings. Sin una clave de API de OpenAI (o una clave compatible con OpenAI con un modelo de embeddings configurado a través de la API), la búsqueda en la memoria y el conocimiento solo usa coincidencias de texto completo, salvo que el servidor tenga una clave de OpenRouter compartida.

Los servidores autoalojados ofrecen el inicio de sesión con ChatGPT de forma predeterminada; los servidores con facturación activada, no. El administrador del servidor lo controla con `CHATGPT_SIGN_IN` (consulta [Configuración](/self-hosting/configuration)).

## Elegir un modelo

En un servidor autoalojado, el campo **Modelo** abre **Elige un modelo**, una lista con búsqueda de los modelos que puede usar la clave seleccionada. Casama Cloud no muestra campos de modelo.

- Primero aparecen los modelos **Recomendados** y luego **Todos los modelos**.
- La lista llega en vivo del proveedor: el catálogo de OpenRouter; las listas de modelos de OpenAI, xAI, Anthropic y Google; o `<base URL>/models` en un servidor compatible con OpenAI. Se excluyen los modelos de embeddings, imagen, audio y por lotes. Las listas se guardan en caché durante 10 minutos.
- Si no se puede contactar al proveedor, verás “Mostrando modelos sugeridos” con el motivo.
- Siempre puedes escribir cualquier id de modelo y elegir **Usar “…”**.

Para cambiar más adelante el modelo de un bot, abre su perfil y cambia **Clave de modelo** o **Modelo**, y luego selecciona **Guardar cambios**.

### El modelo predeterminado

Siempre que Casama sugiere un modelo, usa:

| Clave | Modelo predeterminado | Id del modelo |
| --- | --- | --- |
| OpenRouter | DeepSeek V4.1 Flash 1017 | `deepseek/deepseek-v4.1-flash-1017` |
| OpenAI | GPT-6 Luna | `gpt-6-luna` |

Los demás proveedores no tienen un modelo predeterminado, así que tú eliges uno. Casama nunca reemplaza un modelo que elegiste. Un administrador del servidor puede cambiar las sugerencias con `DEFAULT_MODEL_OPENROUTER` y `DEFAULT_MODEL_OPENAI`.

Estos valores predeterminados integrados usan un esfuerzo de razonamiento **medio**, salvo que el bot indique otro. A través de la API, cada elección de modelo acepta un `reasoning_effort` opcional: `none`, `low`, `medium`, `high`, `xhigh` o `max`.

### Modelos de respaldo y modelos baratos

Cada bot tiene un modelo principal, hasta cinco modelos de respaldo en orden y un modelo barato opcional.

- **Los modelos de respaldo** toman el relevo cuando una llamada al modelo falla con un error que vale la pena reintentar (límites de frecuencia, errores del proveedor o ninguna respuesta en 60 segundos) antes de que empiece cualquier respuesta.
- **El modelo barato** se encarga de los pasos internos: extracción de recuerdos, resúmenes de conversaciones y títulos. Sin uno, Casama usa el modelo pequeño del mismo proveedor, con el modelo principal como respaldo: DeepSeek V4.1 Flash 1017 en OpenRouter, GPT-6 Luna en OpenAI, Claude Haiku 5.5 en Anthropic y Gemini 3.5 Flash-Lite en Google. Los demás proveedores usan el modelo principal.

Configura los modelos de respaldo y el modelo barato con `casama bot create` o con la API (`model_policy`).

## Personalidades y bots de inicio

Una personalidad completa el nombre, la mascota y las instrucciones de un bot con un solo toque. Puedes editarlo todo antes y después de crear el bot. Algunas personalidades también traen habilidades o rutinas.

1. En la hoja **Nuevo bot**, toca una opción rápida en **Personalidad**, o **Ver todo**.
2. En **Elige una personalidad**, busca o explora por grupo, y selecciona **Vista previa** para leer las **Instrucciones** de una personalidad y qué **Prueba preguntar**.
3. Selecciona **Usar …**.

Para cambiar las instrucciones de un bot existente, abre su perfil y selecciona **Cargar una personalidad**. Solo cambian las instrucciones; las habilidades y las rutinas se quedan como están.

| Grupo | Personalidades |
| --- | --- |
| Trabajo | Asistente personal (Casama), Asistente, Resumen (rutina de resumen de la mañana), Soporte, Ventas, Producto, Operaciones (rutina de revisión de estado cada hora), Clasificación del buzón (rutina de buzón las mañanas entre semana), Prospección de clientes, Filtro de candidatos, Coordinador |
| Investigación | Investigador (habilidad research-report), Analista, Tutor |
| Desarrollo | Programador (habilidad code-change), QA, Diseñador, Clasificación de errores |
| Crear | Escritor, Marketing, Redes sociales (rutina de plan de contenido semanal), Traductor |
| Vida | Viajes, Presupuesto, Coach, Chef, Conciliador de gastos |

**Asistente personal** aparece primero en todas partes: es Casama en sí, el asistente todo en uno para correo y calendario, investigación, encargos, planes y cosas que crear, y el bot que crea se llama Casama. Cada una de las demás personalidades pone un nombre de persona propio, como Anna para Asistente o Rome para Viajes, y no hay dos personalidades de Casama que compartan uno.

El Coordinador planifica trabajos más grandes, los divide en tickets y se los pasa a otros bots. Consulta [Bots que trabajan juntos](/guide/bots-together).

Hay más personalidades en la [galería abierta](https://gallery.casama.ai/#bot), como Compañero de estudio y Organizador del hogar, y muestran **De** quien las haya creado. Las nuevas aparecen sin actualizar la app. Cualquiera puede proponer una mediante un pull request a [stackwares/casama-gallery](https://github.com/stackwares/casama-gallery); una personalidad de la galería pregunta antes de actuar, al menos antes de las acciones arriesgadas.

## Tu primer bot

Cuando inicias sesión por primera vez y todavía no perteneces a un espacio de trabajo, Casama primero pregunta **¿Cómo deberían llamarte los bots?** Luego crea un espacio de trabajo con tu nombre (“espacio de &lt;tu nombre&gt;”) y un bot privado llamado Casama, y abre su chat. Empieza con las instrucciones de la personalidad **Asistente personal**, que puedes editar como las de cualquier bot. Quienes se unen por invitación se saltan este paso. Para crear o unirte a un espacio de trabajo y agregar una clave paso a paso, elige **Configurar manualmente** mientras se crea el espacio.

El chat se abre vacío, igual que el de un bot nuevo: “Saluda a Casama.”, mosaicos para **Conecta tus apps** y algunas solicitudes iniciales que puedes tocar. Este chat es la conversación [General](/guide/chat) de tu bot, donde también llegan sus resúmenes y sugerencias.

- En Casama Cloud el bot ya tiene un modelo. En un servidor autoalojado usa la primera clave que tenga un modelo predeterminado. Si todavía no tienes una clave, agrega una primero en **Ajustes** → **Claves de modelos**; si no, tu primer mensaje falla con un botón **Agregar una clave de modelo**.
- El primer bot empieza con los [avisos](/guide/routines#check-ins) activados, para que pueda escribirte cuando algo te necesite.
- Haz la [entrevista de configuración](#the-setup-interview) cuando quieras para que el bot proponga sus propias instrucciones, rutinas y conexiones.

## La entrevista de configuración

La entrevista de configuración son unas pocas preguntas rápidas, después de las cuales el bot propone sus propias instrucciones, rutinas y las cuentas que conviene conectar. Un bot nuevo se abre directamente en un chat vacío, así que puedes empezar a escribir sin más; haz la entrevista cuando quieras.

1. Abre el perfil del bot y selecciona **Ejecutar configuración de nuevo** (en **Avanzado**).
2. Responde de tres a seis preguntas en tarjetas interactivas: el trabajo, cómo te gusta que se escriban las cosas, las herramientas y cuentas que debe usar y cualquier horario.
3. Revisa la propuesta en su tarjeta de aprobación: nuevas instrucciones, hasta cinco recuerdos, hasta cinco rutinas (programadas en tu zona horaria) y las conexiones que hay que agregar.
4. Apruébala. El bot no puede iniciar sesión en cuentas por ti, así que te dice cuáles conectar.

Puedes hacerla tantas veces como quieras. Los bots creados por otros bots también empiezan con la configuración pendiente.

::: tip
La propuesta es de alto riesgo, así que te espera con **Preguntar antes de actuar** y **Preguntar en acciones arriesgadas**. Un bot configurado en **Actuar por su cuenta** la aplica sin preguntar.
:::

## Perfil del bot

Abre el chat de un bot y toca su nombre, o selecciona **Más** (el botón **…**) y luego **Perfil del bot**. Cambia el nombre, el ícono, las instrucciones, el modelo (solo en servidores autoalojados) o la autonomía, y luego selecciona **Guardar cambios**.

### Ponle una imagen a tu bot

Un bot puede usar cualquier imagen: una foto, el logo de tu equipo, un personaje que dibujaste o una que Casama dibuje para él.

1. En el perfil del bot, toca su imagen grande arriba (tiene una insignia de cámara), o toca **Imagen**, la primera opción en **Ícono**.
2. Elige **Tomar una foto** (teléfonos), **Elegir una foto**, **Pegar imagen** (cuando hay una en el portapapeles) o **Crear una con IA**.
3. Mueve y ajusta el tamaño de la imagen bajo el marco. Arrastra para moverla; pellizca, desplázate o usa el control deslizante para hacer zoom; toca dos veces para acercar un punto. **Rotar** y **Reflejar** están en la barra de herramientas, y **Restablecer** la deja como estaba. Las vistas previas pequeñas muestran cómo se ve en la barra lateral, en modo claro y oscuro, mientras la mueves.
4. Selecciona **Listo**. La nueva imagen aparece al instante; **Deshacer** en el mensaje vuelve a poner la anterior.

Más formas de hacerlo:

- **Arrastra una imagen** desde tu escritorio a la imagen del bot (Mac, Windows, Linux, la app web y iPad).
- **Pegar**: toca la imagen del bot y luego presiona Cmd+V (Ctrl+V en Windows y Linux).
- **Desde un chat o la Biblioteca**: abre una imagen y selecciona **Usar como imagen de Ada** (o **Usar como imagen de un bot** para elegir el bot).
- **Pídeselo al bot**: “usa esta imagen como tu imagen” con una imagen en el chat, o “dibújate una imagen nueva”. Solo puede hacerlo para alguien que lo administra, y “deshacer” vuelve atrás.

La hoja también muestra las imágenes **Recientes** del bot (con un toque vuelves a una), **Volver a recortar** (abre la imagen como estaba antes de recortarla, donde dejaste el marco) y **Quitar imagen**, que vuelve a la mascota que tenía antes o a sus iniciales.

Las imágenes con partes transparentes, como los logos, pueden verse más pequeñas dentro del marco. En **Fondo**, elige **Ninguno** (sin mosaico, como una mascota), el color propio del bot, **Blanco** o **Negro**.

**Crear una con IA** ofrece estilos como **Casama Cloud** (una nueva mascota de nube), **3D suave**, **Acuarela**, **Ícono plano**, **Pixel art**, **Dibujo lineal** y **Foto**. Describe lo que muestra, o déjalo vacío y Casama lo deduce del nombre y las instrucciones del bot. Cada toque dibuja dos; cada una cuesta los mismos créditos de imagen que cualquier imagen que crea Casama, tras la misma revisión de seguridad.

Los colores del bot (en el chat, en las llamadas, en los widgets) salen de su imagen. La imagen de un bot se queda en su espacio de trabajo: una plantilla, un paquete o una tarjeta A2A del bot usa en su lugar la mascota que tenía antes. Hasta 20 imágenes nuevas al día por bot.

Los mosaicos de arriba abren la **Computadora**, la **Memoria**, las **Rutinas** y las **Apps** del bot (qué integraciones del espacio de trabajo puede usar), y su **Biblioteca** (todo lo que creó; consulta [Biblioteca](/guide/library)). Debajo de ellos:

| Fila | Qué hace |
| --- | --- |
| **Carpeta** | Agrupa bots en la barra lateral. |
| **Uso compartido** | Quién puede chatear con él, editarlo o administrarlo. Consulta [Plantillas, uso compartido e importación](/guide/sharing). |
| **Computadora** | Qué computadora usa el bot. **Automático** significa su computadora privada si tiene una; si no, la computadora del equipo. |
| **Voz** | Su voz de lectura en voz alta y las herramientas que tiene en las llamadas. Consulta [Voz y llamadas](/guide/voice). |
| **Conocimiento** | Documentos en los que puede buscar y que puede citar. Consulta [Memoria y conocimiento](/guide/memory). |
| **Avisos**, **Notificaciones de este bot** | Su resumen de la mañana, sus sugerencias y sus horas de silencio. |

En **Avanzado**:

| Fila | Qué hace |
| --- | --- |
| **Reglas de acción**, **Seguimientos** | Lo que puede hacer sin preguntar y lo que vigila. |
| **Plugins** | Habilidades y herramientas de paquetes de plugins. Consulta [Plugins](/develop/plugins). |
| **Apps de chat**, **Bots vinculados**, **Publicar como agente A2A** | Apps de chat externas, bots de contactos de confianza y agentes externos. |
| **Compartir como plantilla** | Un archivo o enlace con sus instrucciones, habilidades y rutinas. |
| **Actividad** | Cada ejecución, paso a paso. |
| **Repeticiones** | Pasos grabados que ejecuta sin pensar. Consulta [Enseña con el ejemplo](/guide/teach#replays). |
| **Historial de ajustes** | Cada cambio en sus ajustes y quién lo hizo, con **Restaurar estos ajustes**. |
| **Ejecutar configuración de nuevo** | Inicia una nueva entrevista de configuración. |

Al final:

| Fila | Qué hace |
| --- | --- |
| **Eliminar todos los chats** | Elimina todos los chats con el bot que puedes eliminar. Los chats grupales y los chats en los que está trabajando se quedan, igual que sus recuerdos, sus registros de uso y lo que creó. Consulta [Eliminar un chat](/guide/chat#delete-a-chat). |
| **Archivar bot** | Lo quita de la barra lateral y deja de ejecutarse. Sus chats e historial se conservan; recupéralo desde **Agregar** → **Bots archivados**. |

## Presupuestos y límites de ejecución

Cada ejecución se compara con sus límites al empezar y de nuevo antes de cada paso del modelo. Una ejecución que llega a un límite se detiene, falla con un mensaje claro y conserva todo lo que hizo hasta ese momento.

| Límite | Predeterminado | Código de error |
| --- | --- | --- |
| Costo de una ejecución | $1 | `budget_exceeded` |
| Costo diario de un bot (UTC) | $10 | `daily_budget_exceeded` |
| Cuota mensual de costo del espacio de trabajo | Ninguna | `quota_exceeded` |
| Pasos del modelo en una ejecución | Según el plan (Gratis 40, Plus 60, Pro 100, Max 150; 100 en servidores autoalojados) | `max_steps_exceeded` |
| Tiempo de una ejecución | 30 minutos | `wall_time_exceeded` |
| Sin modelo configurado | | `no_model_configured` |

En los planes alojados, una ejecución también puede detenerse con `out_of_credits` o `computer_hours_exceeded`. Consulta [Uso, presupuestos y planes](/guide/usage) para ver las cuotas y el gasto.

Cuando una ejecución de chat se queda sin pasos o sin tiempo, el bot no se queda callado: responde una vez más, sin herramientas, con lo que logró hacer, lo que lo bloqueó y lo que sugiere.

El tiempo que pasa esperándote (una aprobación, un secreto o una toma de control) no cuenta para los 30 minutos. Como la comprobación se hace entre pasos, un paso puede llevar una ejecución un poco más allá de su tope. El costo de hoy de un bot aparece en su tarjeta en la lista de bots.

## Cómo cargan las herramientas los bots

Un bot con muchas integraciones puede tener cientos de herramientas. Enviar todas las definiciones en cada llamada cuesta tokens, así que cuando un bot tiene más de 30 herramientas disponibles, empieza con sus herramientas básicas (memoria, habilidades, tareas, notificaciones, tarjetas y configuración) más un índice de una línea de los demás grupos de herramientas. Carga un grupo cuando lo necesita y lo conserva el resto de la ejecución.

Puede que veas esto como un paso en el chat. Nada más cambia: el bot puede seguir usando cualquier herramienta que tenga permitida. Los administradores del servidor pueden cambiar el umbral con `LAZY_TOOLS_THRESHOLD` (`0` lo desactiva).

## Bots que cambian su propia configuración

Pídele a un bot una nueva capacidad y muchas veces puede configurarla él mismo. Todo lo que le permite llegar a más siempre te muestra primero una tarjeta de aprobación, sin importar su autonomía o sus reglas. Todo lo que solo lo hace más cuidadoso o más silencioso ocurre de inmediato.

| Un bot puede | Cómo pregunta |
| --- | --- |
| Agregar un servidor MCP para sí mismo: uno remoto por su dirección https, o uno que ejecuta en su propia computadora con un comando como `npx -y some-mcp-server` | Siempre pregunta |
| Ofrecer una app que no viene integrada, mediante su servidor MCP (puede buscar uno en el registro público de MCP) | Muestra una tarjeta con **Conectar**. Ahí inicias sesión o pegas una clave. Consulta [Apps que no están en el catálogo](/guide/connections#apps-that-aren-t-in-the-catalog) |
| Empezar a usar una de las conexiones del espacio de trabajo, si quieres solo algunas de sus herramientas | Siempre pregunta |
| Sugerir un plugin | Muestra una tarjeta que abre la pantalla de instalación del plugin, donde lo revisas y escribes las claves que haga falta |
| Sugerir un nuevo aspecto para la app (un tema, colores, fuentes, claro u oscuro) | Muestra una tarjeta. **Aplicar** cambia el aspecto solo en ese dispositivo, con **Deshacer** |
| Agregar una regla de acción para sí mismo | **Preguntarme primero** y **Pásamelo a mí** se aplican al instante. Las reglas de **Seguir adelante** siempre preguntan, y nunca pueden permitir pagos ni inicios de sesión |
| Agregar un sitio web o un repositorio de GitHub a su conocimiento | Como cualquier otra acción de riesgo medio |
| Dejar de notificarte o fijar sus propias horas de silencio | Lo más silencioso se aplica al instante. Volver a tu horario habitual pregunta |
| Quitar un servidor que agregó, dejar de usar una conexión, quitar su propio conocimiento | Nunca pregunta |

Una clave para un servidor se pone como `{{secret:NAME}}` desde **Ajustes** → **Avanzado** → **Secretos**. Si el secreto todavía no existe, el bot primero te lo pide en el chat, y debe estar permitido para el host del servidor. Las nuevas herramientas llegan a partir del siguiente mensaje del bot.

Los bots no pueden cambiar la facturación, los miembros, las claves de cifrado, los secretos, el uso compartido ni su propia autonomía o presupuesto.

## Límites

- Un bot guarda su propia copia de una clave que le da a un servidor. Si cambias el secreto más adelante, quita el servidor y deja que el bot lo vuelva a agregar.
- Un servidor que un bot ejecuta en su computadora solo acepta ajustes simples, no secretos. Para uno que necesita una clave, usa un plugin.
- La app no tiene campos para presupuestos, modelos de respaldo, el modelo barato ni el esfuerzo de razonamiento. Configúralos con `casama bot create` al crear el bot, o a través de la API. Un bot también puede cambiar el presupuesto de otro bot con su herramienta `bots.update`, pero nunca por encima del suyo.
- El inicio de sesión con ChatGPT solo funciona desde la app de escritorio o la CLI. Casama alojado necesita la aprobación de OpenAI antes de poder ofrecerlo.

## Relacionado

- [Chatear con un bot](/guide/chat)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Uso, presupuestos y planes](/guide/usage)
- [Plantillas, uso compartido e importación](/guide/sharing)
- [CLI](/develop/cli)
