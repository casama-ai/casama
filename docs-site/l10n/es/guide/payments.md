# Pagos con aprobación

Un bot puede pagarle a un comercio por ti, por ejemplo al finalizar un pedido en un sitio web, con una tarjeta virtual de un solo uso que apruebas cada vez. Las tarjetas vienen de la cuenta de Stripe Issuing de tu propio espacio de trabajo, y el bot nunca ve el número de la tarjeta.

## Configurar los pagos

Los propietarios del espacio de trabajo conectan los pagos una sola vez.

1. En Stripe, asegúrate de que tu cuenta tenga Issuing.
2. En Casama, abre **Ajustes** → **Ajustes del espacio de trabajo** → **Pagos**.
3. Ingresa tu **Clave secreta de Stripe (con Issuing)**.
4. En Stripe, agrega un webhook que apunte a la dirección que aparece en **Apunta un webhook de Stripe aquí**, para los eventos `issuing_authorization.request` e `issuing_authorization.created`. Pega su **Secreto de firma de webhook** en Casama.
5. Completa los datos del titular de la tarjeta: **Nombre en las tarjetas**, correo, dirección y país.
6. Define los límites (ver abajo) y toca **Guardar**.

Casama comprueba la clave antes de guardar, guarda la clave y el secreto de firma cifrados, y crea el titular de la tarjeta en tu cuenta de Stripe.

## Límites de gasto

| Límite                                 | Predeterminado | Qué limita                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Límite del espacio de trabajo por mes (USD)**   | $500    | Los montos aprobados de todos los bots este mes   |
| **Límite por bot al mes (USD)**     | $200    | Los montos aprobados de cada bot este mes      |

Los límites cuentan los montos de las tarjetas emitidas y usadas en el mes calendario actual. Una solicitud que superaría un límite se rechaza antes de que exista una tarjeta. La fila **Pagos** muestra cuánto se ha gastado este mes.

## Cómo funciona un pago

1. El bot pide pagar, con el comercio, el monto, la moneda y el motivo.
2. Recibes una tarjeta de aprobación que muestra el monto y el comercio, como “por $89.50”. La apruebas o la rechazas.
3. Cuando la apruebas, Casama emite una tarjeta virtual para esa única compra.
4. El bot completa el formulario de pago. Recibe marcadores de posición, no los datos de la tarjeta, y Casama escribe en la página el número real, la fecha de vencimiento y el código de seguridad.
5. Cuando el comercio cobra la tarjeta, Stripe le pide a Casama que lo apruebe en tiempo real. Casama aprueba solo el cargo correcto y luego cancela la tarjeta.

::: warning Los pagos siempre preguntan
Cada pago te pregunta primero, sea cual sea el nivel de autonomía del bot, los permisos de “permitir siempre” o las reglas de acción. Elegir “permitir siempre” en una aprobación de pago no tiene efecto.
:::

## Reglas de las tarjetas

Cada tarjeta:

- **Es de un solo uso.** Después del primer cargo aprobado, la tarjeta se cancela.
- **Está limitada al monto más un 5%**, para cubrir impuestos o pequeñas diferencias.
- **Dura como máximo una hora.** Las tarjetas sin usar se cancelan automáticamente.
- **Está ligada al comercio.** Un cargo solo se aprueba si una palabra distintiva del nombre del comercio aprobado aparece en el nombre del comercio del cargo, la moneda coincide, el monto está dentro del 5% y la tarjeta sigue siendo válida.

Algunas compras nunca se permiten, y ninguna regla puede flexibilizarlo. Casama las rechaza antes de que exista una tarjeta, según el comercio y el motivo:

- Valores, acciones y casas de bolsa
- Cripto
- Tarjetas de regalo y tarjetas prepagadas
- Transferencias de dinero y giros
- Apps de pago usadas para pagar a particulares

Como respaldo, cada tarjeta también bloquea estas categorías de comercio: corredores de valores, giros postales, recargas de saldo y tarjetas de regalo, transferencias bancarias, instituciones financieras, retiros de efectivo y apuestas.

## Mantener privados los datos de la tarjeta

El bot solo maneja marcadores de posición. Casama los completa solo:

- en herramientas que aceptan secretos, como completar un formulario web o hacer una solicitud HTTP,
- para la tarjeta emitida para esa misma ejecución, mientras siga siendo válida.

Los valores completados se borran de la salida de las herramientas, así que los datos de la tarjeta nunca llegan al modelo, al historial ni a los registros.

## Revisar los pagos

La sección **Pagos** en los ajustes del espacio de trabajo enumera las cinco tarjetas más recientes, con el monto, el comercio, el estado y el motivo. Los estados incluyen emitida, usada, rechazada, vencida y cancelada.

## Límites

- Los pagos solo funcionan con tu propia cuenta de Stripe Issuing. No se ofrecen tarjetas emitidas por Casama en Casama Cloud.
- Solo los propietarios pueden configurar los pagos y cambiar los límites.
- El límite por bot se aplica a todos los bots. Todavía no hay un ajuste para darle a un bot un límite distinto.
- Los límites mensuales se definen en dólares estadounidenses y se comparan con el monto de cada tarjeta tal como se pidió, sin conversión de moneda.
- La conexión con Stripe sigue la documentación pública de la API de Stripe y se probó con un sustituto, todavía no con una cuenta real de Issuing.

## Relacionado

- [Autonomía y aprobaciones](/guide/autonomy)
- [Apps y conexiones](/guide/connections)
- [Uso y presupuestos](/guide/usage)
- [Privacidad y datos](/guide/privacy)
