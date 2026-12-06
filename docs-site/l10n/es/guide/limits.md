# Límites

Todos los límites, tiempos de espera, presupuestos y topes predeterminados de Casama, qué pasa cuando una ejecución o una llamada llega a ellos y si puedes cambiarlos. Para saber qué pasa cuando una ejecución en segundo plano o de chat termina por un límite, consulta [Cuando una ejecución llega a un límite](/guide/usage#when-a-run-hits-a-limit); para las llamadas en vivo, consulta [Cuando una llamada en vivo termina por un límite](#when-a-live-call-ends-for-a-limit).

## Ejecuciones, avisos y presupuestos

| Límite | Predeterminado | Al alcanzarlo | ¿Puedes cambiarlo? | Detalles |
| --- | --- | --- | --- | --- |
| Pasos por ejecución | Según el plan: Gratis 40, Plus 60, Pro 100, Max 150; 100 en servidores autoalojados | El bot dice hasta dónde llegó, y la ejecución termina con `max_steps_exceeded`; toca **Continuar** para seguir | Con tu plan | [Uso](/guide/usage#other-limits-on-every-run) |
| Pasos por aviso (resúmenes y revisiones) | 8 (más 8,000 caracteres por lectura de app) | El aviso termina con `max_steps_exceeded`; los resultados largos de las apps se recortan | No (fijo) | [Rutinas](/guide/routines#check-ins) |
| Tiempo por ejecución | 30 minutos | La ejecución termina con `wall_time_exceeded` | No (fijo) | [Uso](/guide/usage#other-limits-on-every-run) |
| Presupuesto por ejecución del bot | $1 | La ejecución termina con `budget_exceeded` | Sí (CLI, API o un bot que administra bots) | [Uso](/guide/usage#bot-budgets) |
| Presupuesto diario del bot | $10 (día UTC) | Las ejecuciones activas se detienen y las nuevas se rechazan (`daily_budget_exceeded`) hasta la medianoche UTC | Sí (CLI, API o un bot que administra bots) | [Uso](/guide/usage#bot-budgets) |
| Llamadas de pago a apps por ejecución (cuenta de Composio del servidor) | 40 llamadas | Las llamadas siguientes se detienen y el bot pregunta antes de continuar; tu siguiente mensaje recibe un margen nuevo. El trabajo masivo usa herramientas por lotes | No (fijo) | [Conexiones](/guide/connections#composio-and-pipedream) |
| Presupuesto y tiempo de los subagentes | 20% del presupuesto restante del principal (mín. $0.01); 10 min de forma predeterminada (hasta 1 h) | El subagente se detiene y le devuelve su estado al principal | El bot principal puede pedir menos presupuesto o fijar un tiempo de hasta 1 h | [Bots juntos](/guide/bots-together#subagents) |
| Subagentes en paralelo | Hasta 5 a la vez (compartiendo el 40% del presupuesto restante) | El bot espera al lote antes de iniciar más | No (fijo) | [Bots juntos](/guide/bots-together#subagents) |
| Profundidad de delegación entre bots | 3 niveles de profundidad | Se rechazan las delegaciones más profundas o los ciclos de vuelta a un bot que ya está en la cadena | No (fijo) | [Bots juntos](/guide/bots-together#hand-a-task-to-another-bot) |
| Protección contra bucles | Se bloquea el 3.er paso de cambio idéntico seguido; 5 pasos fallidos seguidos terminan la ejecución | La ejecución se detiene con `stuck_looping`, dice lo que logró hacer y ofrece Continuar | No (fijo) | [Autonomía](/guide/autonomy#the-loop-guard) |
| Aprobación pendiente o toma de control de la pantalla | 24 horas | La solicitud vence y cuenta como denegada o descartada | No (fijo) | [Autonomía](/guide/autonomy#approvals) |
| Espera de una app de IA conectada (`ask_bot`) y de un agente A2A externo | 10 minutos | Quien llama recibe `waiting_approval` o un estado de tiempo agotado | No (fijo) | [MCP](/guide/mcp), [Bots juntos](/guide/bots-together) |
| Ejecuciones simultáneas por espacio de trabajo | 5 ejecuciones activas (20 por worker) | Las ejecuciones adicionales esperan en la cola hasta que se libera un lugar | Autoalojado: `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Configuración](/self-hosting/configuration#models-and-ai-gateway) |

## Herramientas, agentes de código y computadoras

| Límite | Predeterminado | Al alcanzarlo | ¿Puedes cambiarlo? | Detalles |
| --- | --- | --- | --- | --- |
| Tiempo de espera de un comando de shell | 10 minutos (el bot puede pedir hasta 1 hora) | El comando se detiene y devuelve un error de tiempo agotado a la ejecución | El bot puede indicar hasta 3,600 s por comando | [Computadoras](/guide/computers#limits) |
| Tiempo de espera de una acción del navegador | 90 segundos | El paso falla con un error del navegador | No (fijo) | [Computadoras](/guide/computers#the-browser-and-sign-ins) |
| Espera del navegador bloqueado entre chats | 90 segundos | El segundo chat o bot sigue sin el navegador o te dice que está esperando | No (fijo) | [Computadoras](/guide/computers#the-browser-and-sign-ins) |
| Tiempo de espera de una acción del escritorio | 60 segundos | El paso falla con un error del escritorio | No (fijo) | [Computadoras](/guide/computers#limits) |
| Ejecución de un agente de código | 30 min en una computadora; 60 min en la nube | Se detiene el proceso del agente o la tarea en la nube | El bot o un agente personalizado puede fijar de 1 a 120 min | [Agentes de código](/guide/coding-agents#options-the-bot-can-set) |
| Comandos auxiliares de las herramientas de código (instalación, git diff) | 2 minutos | El paso auxiliar falla con un error de tiempo agotado | No (fijo) | [Agentes de código](/guide/coding-agents#limits) |
| Suspensión de la computadora por inactividad | 5 minutos sin uso | Se guarda la carpeta de inicio y la computadora se detiene | Sí, por computadora: 5, 15, 30 o 60 min | [Computadoras](/guide/computers#sleep-and-wake) |
| Pausa automática de la vista en vivo | 5 minutos sin interacción ni trabajo del bot | Pregunta **¿Sigues viendo?** y luego pausa la transmisión para que la computadora pueda suspenderse | No (fijo) | [Computadoras](/guide/computers#live-view) |
| Devolución del control en la vista en vivo | 15 minutos sin interacción | El control vuelve al bot automáticamente | No (fijo) | [Computadoras](/guide/computers#take-control-and-hand-back) |
| Reconexión de la vista en vivo | ~45 segundos | Pasa a capturas de pantalla con **Reintentar** | No (fijo) | [Computadoras](/guide/computers#live-view) |
| Puntos de restauración | Los automáticos, cada 10 min; se conservan los últimos 20 o 7 días | Las eliminaciones rápidas omiten puntos automáticos adicionales; se eliminan los puntos más antiguos | El bot o una persona puede guardar un punto de restauración manual en cualquier momento | [Computadoras](/guide/computers#restore-points) |
| Zip de Descargar todos los archivos | 1 GB (`~/workspace`) | Las carpetas más grandes no se pueden comprimir en una sola descarga | No (fijo) | [Computadoras](/guide/computers#manage-a-computer) |
| Tiempo de espera de un comando o una pregunta de la computadora local | 10 minutos esperando tu respuesta | La pregunta vence y se trata como rechazada | No (fijo) | [Tu propia computadora](/guide/companion) |

## Voz, llamadas en vivo y timbres de los bots

Quienes administran un servidor autoalojado pueden cambiar los límites de llamadas y de timbres en **Admin console → Services → Call limits** (o `GET`/`PUT /v1/admin/call-limits`).

| Límite | Predeterminado | Al alcanzarlo | ¿Puedes cambiarlo? | Detalles |
| --- | --- | --- | --- | --- |
| Colgar una llamada en silencio | 60 segundos sin voz | La app cuelga (se pausa mientras se ejecuta una tarea o la llamada está en espera) | Admin console: `silence_seconds` (20–900 s) | [Voz](/guide/voice#the-call-screen) |
| Llamada en vivo más larga | 60 minutos | El bot avisa antes del final, se despide y la llamada se cierra | Admin console: `max_call_minutes` (5–240 min) | [Voz](/guide/voice#the-call-screen) |
| Aviso previo al límite | ~60 segundos antes del límite de duración o de gasto | El bot avisa en una frase corta antes de cerrar | Admin console: `warning_seconds` (15–300 s, como máximo la mitad de la duración de la llamada) | [Voz](/guide/voice#the-call-screen) |
| Limpieza de llamadas abandonadas | 60 segundos sin señal de vida de la app | El servidor termina la llamada y liquida el cobro (`heartbeat_seconds` 15 s, 5–60 s) | Admin console: `abandoned_seconds` (60–900 s) | [Voz](/guide/voice#the-call-screen) |
| Llamadas en vivo facturables simultáneas por espacio de trabajo | 3 llamadas abiertas | La llamada nueva se rechaza con `429 too_many_calls` | No (fijo) | [Voz](/guide/voice) |
| Reserva para iniciar una llamada en vivo (Casama Cloud) | Al menos 2 minutos de créditos | La llamada se rechaza (`out_of_credits`) antes de conectarse | Agrega créditos o mejora tu plan | [Voz](/guide/voice) |
| Tiempo de timbre de un bot | 45 segundos | Deja de sonar y envía una notificación de llamada perdida | No (fijo) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Tope diario de timbres de los bots | 3 timbres al día entre todos los bots | Deja de sonar, envía una notificación y le dice al bot por qué. Los timbres que no llegaron a ningún dispositivo no cuentan | Admin console: `ring_daily_cap` (0–20; `0` desactiva los timbres) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Pausa entre timbres por bot | 30 minutos entre timbres | El mismo bot espera antes de volver a llamar; en su lugar envía una notificación. Los timbres que no llegaron a ningún dispositivo no cuentan | Admin console: `ring_cooldown_minutes` (0–1440 min) | [Voz](/guide/voice#when-a-bot-calls-you) |
| Paso de herramientas de voz al chat | ~12 segundos | Las herramientas que tardan más pasan al chat y el bot te avisa cuando están listas | No (fijo) | [Voz](/guide/voice#the-call-screen) |
| Contexto y personalidad de la llamada | Los primeros 1,500 caracteres de las instrucciones; hasta 20 turnos previos (~600 tokens); ventana móvil en vivo de ~5 min | Se recortan los turnos en vivo más antiguos (8,000 → 3,000 tokens); todo queda guardado en el chat | Autoalojado: `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Voz](/guide/voice#the-call-screen), [Configuración](/self-hosting/configuration#advanced-settings) |
| Clip de lectura en voz alta | 4,000 caracteres | Las respuestas más largas se leen hasta el tope | No (fijo) | [Voz](/guide/voice) |

## Cuando una llamada en vivo termina por un límite

A diferencia de las ejecuciones de chat y de rutinas (que terminan al instante con un código de ejecución fallida en [Cuando una ejecución llega a un límite](/guide/usage#when-a-run-hits-a-limit)), una llamada en vivo intenta cerrar con calma para que no te corte a mitad de una frase.

### Antes de que empiece una llamada

En Casama Cloud (o en cualquier servidor que aplique cobros o cuotas), al iniciar una llamada se comprueba el margen disponible antes de abrir la sesión. Si ya se alcanzó un límite, la llamada no empieza:

- **Sin créditos** (`out_of_credits`): al espacio de trabajo le quedan menos de 2 minutos de reserva para llamadas; la app abre la hoja de créditos o de planes.
- **Límite diario del plan** (`cloud_daily_cap`): el espacio de trabajo de Casama Cloud alcanzó su tope diario de gasto en modelos y voz (se restablece a la medianoche UTC).
- **Cuota mensual del espacio de trabajo** (`quota_exceeded`): el espacio de trabajo autoalojado alcanzó su límite de gasto mensual.
- **Presupuesto diario del bot** (`daily_budget_exceeded`): el bot alcanzó su presupuesto diario del día UTC.
- **Demasiadas llamadas abiertas** (`too_many_calls`): ya hay 3 llamadas facturables activas en el espacio de trabajo.

### Durante la llamada

En las llamadas retransmitidas (Casama Cloud, o autoalojado con `LIVE_CALL_RELAY=on`), el servidor comprueba el tiempo y el margen restantes cada 20 segundos:

1. **Aviso (quedan ~60 segundos):** el bot recibe una indicación para avisarte en una frase corta que la llamada está por llegar a su límite.
2. **Despedida y cierre limpio:** cuando se alcanza el límite (o quedan menos de 20 segundos de margen), el bot se despide en 1 o 2 frases cortas, explica por qué y aclara que todo lo que ya empezó sigue en el chat. Cuando termina la reproducción (como máximo 30 segundos), el servidor cierra la llamada de forma limpia (la app no se reconecta sola), liquida el uso y publica la tarjeta de resumen de la llamada en el chat.

| Motivo del final (`end_reason`) | Por qué terminó la llamada |
| --- | --- |
| `max_length` | Se alcanzó el límite de duración de llamada (60 minutos de forma predeterminada) |
| `credits` | El espacio de trabajo se quedó sin créditos |
| `daily_cap` | El plan de Casama Cloud alcanzó su límite de gasto diario (se restablece a la medianoche UTC) |
| `quota` | El espacio de trabajo alcanzó su cuota de gasto mensual |
| `bot_budget` | El bot alcanzó su presupuesto diario (se restablece a la medianoche UTC) |
| `silent` | Se colgó una llamada en silencio por inactividad (60 s sin voz ni tareas en curso) o por la limpieza de llamadas abandonadas (60 s sin señales de vida de la app) |
| `hung_up` | Tú (u otra llamada que la reemplazó) terminaste la llamada |

En las llamadas conectadas directamente a Gemini con tu propia clave de Google AI (`LIVE_CALL_RELAY=off`), el servidor no está en el camino del audio, así que la app aplica por sí misma el corte por silencio y el cierre de la llamada más larga, y la limpieza de llamadas abandonadas del servidor se encarga de las apps que se desconectan.

## Notificaciones, espacios de trabajo y planes de Casama Cloud

| Límite | Predeterminado | Al alcanzarlo | ¿Puedes cambiarlo? | Detalles |
| --- | --- | --- | --- | --- |
| Notificaciones proactivas no urgentes | 5 por bot al día (zona horaria de la persona; sin contar el resumen) | Las notificaciones adicionales de urgencia normal esperan en tu buzón hasta el siguiente resumen de la mañana | No (las notificaciones urgentes y las respuestas no cuentan) | [Atención](/guide/attention#attention-rules-when-youre-busy) |
| Horas de silencio | De 22:00 a 07:00 | Las notificaciones no urgentes y los avisos programados esperan hasta que terminen las horas de silencio | Sí, en Ajustes o por bot | [Atención](/guide/attention#set-quiet-hours) |
| Parte del límite diario para avisos (Casama Cloud) | 40% entre todos los avisos | Los avisos se detienen por ese día para que tus propios chats conserven margen | No (fijo) | [Rutinas](/guide/routines#check-ins) |
| Códigos y enlaces de invitación al espacio de trabajo | Código: 48 horas; invitación por correo: 7 días; enlace personalizado: 1, 7 o 30 días o nunca (1, 5 o 25 usos o ilimitados) | Las invitaciones vencidas se rechazan; los intentos de invitación incorrectos se bloquean tras 10 intentos en 10 minutos | Los administradores eligen el vencimiento y los usos de los enlaces personalizados | [Espacios de trabajo](/guide/workspaces#invite-people) |
| Espacios de trabajo de Casama Cloud por persona | Hasta 5 espacios de trabajo propios | Se bloquea la creación de otro espacio de trabajo | No (fijo) | [Uso](/guide/usage#plans) |
| Recompensas por invitar amistades | Hasta 20 amistades con recompensa ($2 en créditos cada una); el código se ingresa dentro de los 7 días posteriores al registro | Las invitaciones adicionales no dan créditos de recompensa | No (fijo) | [Uso](/guide/usage#invite-friends) |
| Cuotas de los espacios de trabajo autoalojados | Ilimitadas salvo que se fijen | Bloquea bots o ejecuciones nuevos al pasar el gasto mensual (`quota_exceeded`) | Admin console → **Workspaces** → **Editar cuotas** | [Uso](/guide/usage#workspace-quotas) |
| Direcciones de correo de los bots | Gratis 1, Plus 2, Pro 5, Max 15 por espacio de trabajo; solicitudes al año: ese número más 3 | Se bloquea solicitar otra | Mejora tu plan o libera una | [Dirección de correo de un bot](/guide/bot-email) |
| Correo enviado por los bots | Gratis 20, Plus 50, Pro 150, Max 300 al día; a personas nuevas, ninguno en Gratis y luego 10, 30 y 100 | El envío se detiene por ese día. Eliminar correo enviado no lo restablece | No (fijo) | [Dirección de correo de un bot](/guide/bot-email#writing-to-new-people) |
| Tamaño del buzón de un bot | Gratis 100 MB, Plus 500 MB, Pro 1 GB, Max 2 GB por dirección, contando el original de cada correo y sus archivos | Un aviso al 90%; cuando está lleno, el correo nuevo se rechaza con “mailbox full” | Elimina correo antiguo o mejora tu plan | [Dirección de correo de un bot](/guide/bot-email#limits) |
| Correo de desconocidos conservado | 30 días | Se elimina automáticamente | No (fijo) | [Dirección de correo de un bot](/guide/bot-email) |
| El original de un correo (`.eml`) | 30 días | Se elimina automáticamente; el texto y los archivos se quedan | No (fijo) | [Dirección de correo de un bot](/guide/bot-email#storage-and-deleting-mail) |

### Topes de los planes de Casama Cloud

| Plan | Bots | Computadoras (encendidas a la vez) | Horas de computadora al mes | Límite diario de modelos y voz | Personas | Almacenamiento de la Biblioteca | Servidores de Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 GB | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 GB | 1 |
| **Pro** | Ilimitados | 5 (2) | 100 | $10 | 3 (+ extras de pago) | 50 GB | 3 |
| **Max** | Ilimitados | 10 (2) | 300 | $25 | 10 (+ extras de pago) | 200 GB | 10 |

Consulta [Planes y créditos de Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) para ver todas las reglas de los planes, lo incluido en la prueba y los topes de frecuencia de los avisos.

## Relacionado

- [Uso, presupuestos y planes](/guide/usage)
- [Voz y llamadas](/guide/voice)
- [Computadoras](/guide/computers)
- [Agentes de código](/guide/coding-agents)
- [Rutinas y disparadores](/guide/routines)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Configuración del autoalojamiento](/self-hosting/configuration)
