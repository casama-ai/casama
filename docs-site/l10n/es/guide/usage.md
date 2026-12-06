# Uso, presupuestos y planes

Casama registra lo que cada bot gasta en modelos, computadoras en la nube y otros servicios medidos. Usa esta página para ver adónde va el dinero, limitar lo que puede gastar un bot y entender los planes y créditos de Casama Cloud. Si autoalojas, no hay planes de Cloud ni pantallas de pago: les pagas directamente a tus proveedores y defines tus propios límites.

## Ver el uso y el costo

1. Abre **Ajustes**. La fila **Uso** muestra el gasto en modelos de este mes.
2. Toca **Uso**.
3. Elige un periodo: **Hoy**, **Esta semana**, **Este mes** o **Este año**.

Los números se cargan cada vez que abres **Uso**. Para volver a cargarlos mientras está abierto, toca el botón de actualizar arriba o desliza hacia abajo.

En Casama Cloud, un medidor de créditos aparece arriba (consulta [Créditos](#credits)). La pantalla muestra:

| Sección | Qué muestra |
| --- | --- |
| **Gasto**, **Ejecuciones** | Los totales del periodo, en dólares |
| **Gasto por día** | El gasto por día (por mes cuando eliges **Este año**) |
| **Por bot** | El gasto por bot. **Sin bot asignado** cubre el uso que no tiene bot. |
| **Por modelo** | El gasto por modelo. **Computadoras y otros** cubre el uso que no es de modelos. |
| **Por origen** | El gasto y las ejecuciones según de dónde vino el trabajo: **Chats**, **Apps de chat**, **Rutinas**, **API y otros agentes** u **Otros** (uso no ligado a una ejecución) |
| **Por persona** | Solo para administradores del espacio de trabajo: el gasto y las ejecuciones según quién inició el trabajo. **Automático** es el trabajo que nadie inició directamente. |
| **Todo medido** | Cada tipo medido, como **Modelos de IA** (entrada y salida juntas), **Tiempo de computadora en la nube**, **Vista en vivo** y **Leer en voz alta** |

### Filtrar el uso

Debajo del periodo, unos chips acotan todos los números de la pantalla:

- **Todos los bots**: un bot (aparece cuando el espacio de trabajo tiene más de uno).
- **Todos los modelos**: un modelo (aparece cuando se usó más de uno).
- **Todos los orígenes**: chats, apps de chat, rutinas o la API.
- **Todos**: **Solo yo** o, para administradores, cualquier miembro que haya iniciado trabajo.

También puedes tocar una fila en **Por bot**, **Por modelo**, **Por origen** o **Por persona** para filtrar por ella. Los filtros se combinan, por ejemplo las rutinas de un bot en un modelo. Toca **Borrar** para volver a verlo todo. Las exportaciones y **Preguntarle a un bot sobre esto** usan los números filtrados y dicen qué se filtró.

Para guardar una copia, toca **Exportar CSV**. Los recuentos de tokens y **Exportar JSON** están en **Avanzado**.

::: tip
Los costos son estimaciones a partir de los recuentos de tokens y los precios publicados. La factura de tu proveedor de modelos es la que vale.
:::

Desde la CLI:

```sh
casama usage --period day    # or month (the default)
```

Muestra el total y el costo y los tokens de cada bot. Para una salida legible por máquinas, pon `--json` antes del comando: `casama --json usage`.

## Ver cuánto costó cada respuesta

Para ver cuánto cuesta cada respuesta mientras chateas, activa **Ajustes > Mostrar el uso en las respuestas**. Está desactivado de forma predeterminada y se guarda en cada dispositivo.

Con esto activado, aparece una pequeña línea debajo del último mensaje de cada respuesta, por ejemplo `$0.0420 · 18.2K tokens · 32s`. Mientras el bot trabaja, la línea va sumando. Incluye las ejecuciones auxiliares que el bot inició para esa respuesta. Toca la línea para ver:

- lo que salió de tus créditos y lo que gastaron tus propias claves o tu plan de ChatGPT;
- los tokens, cuánto tardó la respuesta y cuántos pasos dio el bot;
- cada elemento medido, como la entrada y la salida de cada modelo, el tiempo de computadora en la nube y las búsquedas web.

**Abrir la ejecución**, desde esa hoja, muestra el historial completo de la respuesta. Cualquiera que pueda ver el chat puede ver sus costos. Los mismos números vienen de `GET /v1/runs/{id}/usage`.

## Preguntarle a un bot por tu uso

1. En la pantalla **Uso**, toca **Preguntarle a un bot sobre esto**.
2. En **¿Qué bot debería revisar esto?**, elige un bot.

Casama inicia un chat nuevo con ese bot y le envía un resumen del periodo. El bot también puede consultar los números en vivo: cada bot tiene una herramienta de uso de solo lectura que informa el gasto del espacio de trabajo en un día, una semana, un mes o un año, por bot, modelo, día y tipo medido. Puedes preguntarle a cualquier bot “¿cuánto gastamos esta semana?” en cualquier momento.

## Presupuestos de los bots

Cada bot tiene dos límites de gasto:

| Límite | Predeterminado | Qué pasa cuando se alcanza |
| --- | --- | --- |
| Por ejecución | $1 | La ejecución se detiene con “This run reached its budget” |
| Por día | $10 | Las ejecuciones del bot se detienen y las nuevas se rechazan hasta el día siguiente (medianoche UTC) |

Defínelos cuando creas un bot con la CLI:

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

O pasa `budget` (`per_run_usd`, `daily_usd`) al crear un bot con la [API](/develop/api).

Un bot que gestiona otros bots puede definir presupuestos para los bots que crea o edita, pero nunca más altos que el suyo. Cuando un bot le pasa trabajo a un subagente, el subagente recibe el 20% de lo que le queda a la ejecución principal (al menos un centavo).

### Otros límites en cada ejecución

| Límite | Valor |
| --- | --- |
| Pasos por ejecución | Según el plan: Gratis 40, Plus 60, Pro 100, Max 150; 100 si es autoalojado (8 para los [avisos](/guide/routines#check-ins)) |
| Tiempo por ejecución | 30 minutos |
| Acciones repetidas | Consulta [la protección contra bucles](/guide/autonomy#the-loop-guard) |

Cuando una ejecución de chat se queda sin pasos o sin tiempo, el bot te dice qué logró hacer y qué falta, y aparece **Continuar** debajo de su respuesta. Tócalo para iniciar una ejecución nueva que retome la tarea desde ahí.

Los proyectos tienen su propio presupuesto y su propia fecha límite. Consulta [Proyectos](/guide/projects). Para ver todos los tiempos de espera, protecciones de llamadas y topes del espacio de trabajo en un solo lugar, consulta [Límites](/guide/limits).

## Cuotas del espacio de trabajo

En un servidor autoalojado, el propietario de la instancia puede ponerle topes a cada espacio de trabajo en la consola de administración:

1. Abre **Ajustes → Consola de administración → Espacios de trabajo**.
2. Busca el espacio de trabajo y toca **Editar cuotas**.
3. Configura **Max bots** y **Límite de gasto mensual (USD)**. Deja un campo vacío para no poner límite.
4. Toca **Guardar**.

El límite mensual cuenta el gasto del espacio de trabajo desde el inicio del mes calendario (UTC). Consulta [Espacios de trabajo y equipos](/guide/workspaces#the-admin-console).

## Cuando una ejecución llega a un límite

Los límites se comprueban al iniciar una ejecución y antes de cada paso del modelo. Una ejecución que llega a uno termina como fallida con un mensaje claro y un código estable (para las llamadas en vivo, consulta [Cuando una llamada en vivo termina por un límite](/guide/limits#when-a-live-call-ends-for-a-limit)):

| Código | Significado |
| --- | --- |
| `budget_exceeded` | La ejecución alcanzó su presupuesto por ejecución |
| `daily_budget_exceeded` | El bot alcanzó su presupuesto diario |
| `quota_exceeded` | El espacio de trabajo alcanzó su límite de gasto mensual |
| `out_of_credits` | A un espacio de trabajo de Casama Cloud no le quedan créditos |
| `cloud_daily_cap` | Un espacio de trabajo de Casama Cloud alcanzó el [límite diario](#daily-limit) de su plan. Se reinicia a medianoche UTC. |
| `computer_hours_exceeded` | Un espacio de trabajo de Casama Cloud usó sus horas de computadora del mes, así que su computadora no puede iniciarse. El chat sigue funcionando con créditos. |
| `plan_limit` | Un espacio de trabajo de Casama Cloud superó un límite del plan, como cuántas computadoras pueden funcionar |
| `max_steps_exceeded` | La ejecución usó todos sus pasos |
| `wall_time_exceeded` | La ejecución se quedó sin tiempo |
| `stuck_looping` | El bot siguió fallando de la misma forma y se detuvo. **Continuar** retoma desde donde se detuvo |
| `no_model_configured` | El bot no tiene modelo. Agrega una clave de modelo y elige un modelo en **Perfil del bot**. |
| `own_provider_required` | Los modelos de Casama no están disponibles en tu plan ahora. Agrega tu propia clave de modelo en **Ajustes → Modelos** o mejora tu plan. |
| `own_provider_limit` | Tu propia clave de modelo llegó a su límite de solicitudes o a su tope de gasto con su proveedor. Revisa tu cuenta con ese proveedor, o activa **Si falla mi proveedor, usar los modelos de Casama** en la clave. |

## Planes y créditos de Casama Cloud

En Casama Cloud, cada espacio de trabajo tiene un plan. Abre **Ajustes → Facturación** para verlo.

- **Tu plan** muestra el plan, cómo se factura (**Facturado en la web**, **Facturado mediante el App Store** o **Facturado mediante Google Play**), cuándo se renueva o termina, tu saldo de **Créditos** y el medidor de créditos.
- **Planes** enumera lo que incluye cada plan: un número de bots, horas de computadora al mes, créditos al mes y direcciones de correo para bots.
- **Créditos** (solo planes de pago) enumera los paquetes de créditos que puedes comprar.
- **Personas adicionales** (Pro y Max, suscripciones en la web) define por cuántas personas pagas además de las que incluye el plan.
- La fila de uso muestra lo que usaron los bots este mes y cuánto costó. Cada cargo, con el servidor del que vino, está en **Avanzado**.

Los propietarios y administradores pueden cambiar de plan y comprar créditos. Los miembros ven el plan y el uso.

### Planes

| Plan | Precio | Créditos al mes | Bots | Computadoras (funcionando a la vez) | Horas de computadora al mes | Personas | Almacenamiento de la Biblioteca |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratis** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 GB |
| **Plus** | $15 al mes o $150 al año | $5 | 10 | 2 (1) | 30 | 1 | 10 GB |
| **Pro** | $49 al mes o $490 al año | $15 | Ilimitados | 5 (2) | 100 | 3 | 50 GB |
| **Max** | $99 al mes o $899 al año | $30 | Ilimitados | 10 (2) | 300 | 10 | 200 GB |

Cada plan también les da a los bots [sus propias direcciones de correo](/guide/bot-email):

| Plan | Direcciones | Correos al día | Correos a personas nuevas al día | Buzón por dirección |
| --- | --- | --- | --- | --- |
| **Gratis** | 1 | 20 | ninguno (respuestas a ti y a las personas que permitas) | 100 MB |
| **Plus** | 2 | 50 | 10 | 500 MB |
| **Pro** | 5 | 150 | 30 | 1 GB |
| **Max** | 15 | 300 | 100 | 2 GB |

Plus, Pro y Max también se pueden pagar por semana ($7.99, $19.99 y $39.99). Un plan semanal tiene los mismos límites que el mensual y recibe una cuarta parte de sus créditos cada semana pagada; no tiene prueba gratis y no se venden personas adicionales con él.

Cada plan también pone un tope a lo que sus bots pueden gastar con la clave de modelos propia de Casama en un día ($0.25 en Gratis, $5 en Plus, $10 en Pro y $25 en Max). Los planes más grandes también tienen computadoras más grandes: 1 vCPU y 1 GB de memoria en Gratis y Plus, 2 en Pro y 4 en Max. Los planes pueden cambiar, así que **Facturación** siempre muestra los actuales.

El almacenamiento de la Biblioteca cuenta lo que los bots guardan en la [Biblioteca](/guide/library). Con [Casama Link](/guide/casama-link), Gratis y Plus conectan un servidor autoalojado, Pro tres y Max diez, y la vista en vivo fuera de casa viene con Plus y superiores.

**Funcionando a la vez:** iniciar otra computadora pone en reposo una que nadie haya usado durante 2 minutos. Si todas están en uso, el inicio se rechaza hasta que se libere una.

**Prueba de Pro:** Pro es gratis durante 7 días, una vez por persona, si nunca tuviste una suscripción. Durante la prueba gratuita el espacio de trabajo recibe $2 en créditos y 10 horas de computadora; el primer pago completa el mes hasta llegar a $15.

**Una vez por persona** significa una vez por bandeja de entrada: las cuentas en la misma bandeja (como `you+work@gmail.com`, o Gmail con puntos) comparten el $1 al mes de Gratis, la prueba y las recompensas por invitación, y eliminar una cuenta y volver a registrarte no los reinicia. Los créditos de Gratis van al primer espacio de trabajo gratis de la primera cuenta de esa bandeja.

Una persona es un miembro del espacio de trabajo. Gratis y Plus tienen una, el propietario, así que invitar a alguien necesita Pro o Max. En la web, Pro y Max pueden agregar más personas a $12 al mes cada una ($120 al año). Una persona puede ser propietaria de hasta cinco espacios de trabajo en Casama Cloud.

### Créditos

Los créditos son dólares: 1 crédito = $1. El medidor de créditos en la parte superior de **Uso** y en la tarjeta del plan en **Facturación** muestra tu saldo (por ejemplo **Créditos: $7.80**), una barra de cuánto usaste de los créditos de este mes y aproximadamente cuántas ejecuciones más alcanzan con tu costo habitual. La barra se vuelve ámbar al 80% y roja cuando no queda nada.

**Historial de créditos**, en **Ajustes → Facturación**, muestra de dónde salió el saldo: los últimos créditos agregados o quitados que no son uso, como los créditos mensuales, un paquete de créditos, una recompensa por invitación o un bono de bienvenida, un reembolso o créditos que vencieron. El costo de cada chat está en **Uso**, no aquí.

Los créditos pagan todo lo que Casama Cloud ejecuta por ti: los modelos de IA con la clave de Casama, el tiempo de computadora en la nube, la vista en vivo, las llamadas en vivo, las imágenes y los videos, la lectura en voz alta y el dictado, y las apps conectadas mediante la cuenta de conectores propia de Casama. El uso se descuenta del saldo cada minuto. Cada ejecución en Casama Cloud necesita créditos, porque hasta una ejecución corta puede usar algo de esto.

Los créditos pertenecen al espacio de trabajo, no a una persona. La mayoría no dura para siempre:

| Créditos | Duran hasta |
| --- | --- |
| Los créditos incluidos de un mes | El final del mes siguiente |
| Los paquetes de créditos comprados en la web o en la app de escritorio, y las recompensas | 12 meses |
| Los paquetes de créditos comprados en App Store o Google Play | Nunca vencen |

Primero se gastan los créditos que vencen antes. Solo tu espacio de trabajo Gratis más antiguo recibe los créditos mensuales de Gratis.

Una ejecución que falla por culpa de Casama o de un proveedor de modelos no cuesta créditos de modelos: su uso de modelos se perdona, o se reembolsa si ya se había descontado. El tiempo de computadora se cobra igual, porque la computadora funcionó. Las ejecuciones que se detienen en un límite, entran en bucle o que detienes tú se cobran como siempre.

Cuando el saldo de un espacio de trabajo baja de $1 después del uso reciente, sus propietarios reciben una notificación, como máximo una vez por semana.

### Límite diario

Cada plan también tiene un límite diario de lo que Casama Cloud gasta por ti en un día: modelos con la clave de Casama, llamadas en vivo, imágenes, lectura en voz alta y apps. El tiempo de computadora no cuenta aquí; tiene sus propias horas mensuales.

| Plan | Límite diario |
| --- | --- |
| Gratis | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

El límite detiene las ejecuciones por su cuenta, aunque queden créditos. Debajo del medidor de créditos, **Límite de hoy** muestra lo que se gastó hoy frente al límite (por ejemplo **$0.10 de $0.25**) y cuándo se reinicia. Se vuelve rojo cuando se alcanza el límite. El día se reinicia a medianoche UTC. Para superarlo, mejora tu plan.

### Pantallas de pago

Cuando a un espacio de trabajo se le acaba algo que incluye su plan, la pantalla de pago se abre encima de lo que estabas haciendo, con el motivo (por ejemplo “Tu plan permite 3 bots. Mejora tu plan para agregar más.”) y los planes de pago lado a lado. Ciérrala para volver a donde estabas, como una hoja de **Nuevo bot** a medio completar. A los miembros se les pide que un propietario o administrador mejore el plan. Esto pasa cuando:

- El saldo de créditos está en cero o por debajo. Las ejecuciones nuevas se rechazan hasta que agregues créditos o cambies de plan.
- El espacio de trabajo usó sus horas de computadora del mes y un bot necesita su computadora. Solo se detiene la computadora; el chat sigue funcionando con créditos. **Uso** muestra las horas debajo de los créditos.
- Crear otro bot u otra computadora, o agregar otro miembro, superaría el límite del plan.
- El trabajo de un bot llega a otro límite del plan, como el límite diario de los modelos de Casama.

Un espacio de trabajo de pago que se queda sin créditos recibe en su lugar una hoja con paquetes de créditos, con **Ver planes** debajo.

En el plan Gratis, **Facturación** también muestra un aviso de **Mejorar a Pro** que abre la pantalla de pago.

### Dónde puedes comprar

| Dónde usas la app | Suscripciones | Paquetes de créditos |
| --- | --- | --- |
| iPhone, iPad y la app de la Mac App Store | Compra dentro de la app. En EE. UU., también un enlace de pago en la web. | Compra dentro de la app |
| Android | Google Play | Google Play |
| Web, Windows, Linux y la app de Mac descargada de la web | Pago en la web | Pago en la web |

Los paquetes de créditos vienen con $10 y $25 en créditos, para espacios de trabajo con un plan de pago. En la web cuestan su valor nominal. En App Store y Google Play cuestan un poco más, porque las tiendas se quedan con una parte.

Para gestionar o cancelar una suscripción, toca **Administrar suscripción**. Casama vuelve a comprobar automáticamente las renovaciones de App Store y Google Play antes de que venza un periodo, así que normalmente no tienes que restaurar después de una renovación o un cambio de plan; **Restaurar compras** sigue disponible como respaldo manual si reinstalaste la app en un teléfono. Cancelar una suscripción de tienda mantiene el acceso hasta el final del periodo pagado; un reembolso lo termina.

Las **compras de prueba** (como las de TestFlight o los testers de licencias de Play) activan las funciones del plan con límites de tester ($3 en créditos al mes, $1 al día, 1 computadora, 5 horas de computadora) y no gastan tu prueba gratis real.

### Cambiar de plan y códigos de descuento

Si ya pagas en la web y cambias de plan en Casama, se abre una hoja de confirmación antes de cobrar a tu tarjeta. Muestra lo que se cobra ahora (con impuestos), cualquier crédito por la parte no usada de tu periodo actual, el precio de renovación y la próxima fecha de facturación, y pide el bloqueo de la app si tienes uno configurado. No se cobra nada hasta que tocas **Confirmar y pagar**.

- Los **nuevos suscriptores** pueden ingresar un código de descuento directamente en la página de pago en la web.
- Los **suscriptores actuales en la web** pueden tocar **¿Tienes un código?** en la hoja de confirmación del cambio de plan para ver el total con descuento y las condiciones de renovación antes de confirmar.
- **Dónde aparece el campo del código:** solo en la app web, en las versiones de escritorio de descarga directa y en las versiones de Android que no son de Play. Las apps de App Store y Google Play nunca muestran un campo de código de descuento ni de regalo; los suscriptores de tiendas cambian de plan y canjean los códigos de oferta en su tienda.

### Invitar amistades

En Casama Cloud, todos tienen un código y un enlace de invitación personales en **Ajustes → Invitar amistades**. Cuando una amistad se registra con tu código y termina su primer chat, cada uno recibe $2 de uso gratis como créditos. Puedes ganar recompensas por hasta 20 amistades. La recompensa aparece en **Uso gratis ganado** en la misma pantalla, y como una línea en **Historial de créditos** en **Ajustes → Facturación**. Toca el botón de actualizar arriba (o desliza hacia abajo) para ver una recompensa nueva.

Una amistad que se registró sin tu enlace todavía puede ingresar tu código en **¿Tienes el código de una amistad?**, dentro de la semana siguiente a registrarse. Los servidores autoalojados no muestran invitaciones.

### Planes gratis de parte de Casama

A veces Casama le da a un espacio de trabajo un plan de pago gratis, durante un número fijo de meses: por correo, o con un código de regalo (`G-XXXXX-XXXXX`, o un enlace casama.ai/g/). **Ajustes → Facturación** dice entonces **Gratis de parte de Casama** y la fecha en que termina. El plan funciona como uno de pago, con sus límites y sus créditos mensuales; no hay nada que gestionar ni cancelar. Un plan gratis se aplica a un espacio de trabajo del que eres propietario: por correo, al más antiguo; con un código, al que elijas.

- **Canjea un código** en la app web o en la app de escritorio descargada de casama.ai: **Ajustes → Facturación → ¿Tienes un código de regalo?**, o abre el enlace. Las apps de App Store y Google Play no aceptan códigos, pero el plan aparece ahí una vez canjeado. Una persona puede canjear un solo código de regalo, en total.
- **En la última semana** recibes un recordatorio, por notificación push y correo, y **Mantener Pro** (o el nombre del plan) en la pantalla de facturación para empezar a pagar antes de que termine. Antes de esa semana no se puede comprar el mismo plan; otro plan sí.
- **Cuándo termina**: el espacio de trabajo vuelve a Gratis. Los créditos ya dados se quedan. Comprar cualquier plan durante uno gratis lo reemplaza.

## Autoalojamiento: sin planes de Cloud

<ReelStrip :ids="['g6', 'g6b']" />

La facturación está desactivada en un servidor autoalojado, salvo que la actives. **Ajustes → Facturación** está oculto, y los límites de los planes de Cloud no se aplican. Lo que permite tu servidor depende de su [licencia](/self-hosting/licenses): una licencia personal cubre a un miembro. Los presupuestos de los bots y cualquier cuota que defina el propietario de la instancia siguen aplicándose.

## Límites

- La app todavía no edita los presupuestos de los bots. Defínelos al crear el bot con la CLI o la API, o pídele a un bot que gestiona bots que los baje. Cambiar el presupuesto de un bot existente no está disponible en la app ni en la CLI.
- `casama usage` solo admite `day` y `month`. Usa la app para semanas y años.
- Los costos de uso son estimaciones, no facturas.
- Los precios solo están en dólares estadounidenses.

## Relacionado

- [Límites](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomía, aprobaciones y reglas de acción](/guide/autonomy)
- [Proyectos](/guide/projects)
- [Espacios de trabajo y equipos](/guide/workspaces)
- [Configuración del autoalojamiento](/self-hosting/configuration)

## Recargas guardadas

Un administrador puede darle a tu espacio de trabajo una recarga única. Consulta [Recargas guardadas](/guide/saved-resets) para ver cómo usarla, su vencimiento y los controles del propietario de la instancia.
