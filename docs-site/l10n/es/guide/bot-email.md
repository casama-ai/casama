# Dirección de correo de un bot

Cada bot puede tener su propia dirección de correo, como `ada@example.com`. Dale una y las personas podrán escribirle por correo; lee el correo y responde en el mismo hilo, con archivos. Reenvíale cualquier cosa: facturas, reservas, boletines. Cada hilo también aparece como un chat en la app de Casama.

Este es un servicio de Casama Cloud. Nada que configurar: sin cuenta, sin DNS, sin webhook. (Los servidores autoalojados mantienen la [app de chat de correo propio](/guide/chat-apps), donde la dirección vive en tu propio dominio).

<ReelEmbed id="b8" />

## Reclamar una dirección

Abre el bot, luego **Perfil del bot** → **Dirección de correo** y elige un nombre. O simplemente pídele al bot que obtenga una dirección: propone un nombre y tú apruebas la dirección completa antes de reclamar nada.

Algunas reglas:

- Una dirección por bot. Un espacio de trabajo tiene tantas como permita su plan.
- Los nombres se asignan por orden de llegada en todo Casama Cloud.
- **Un nombre no puede cambiarse después**, y un nombre liberado nunca vuelve a entregarse. Elige con cuidado.
- La dirección es para el bot: no tiene inicio de sesión y no puedes usarla como tu propio buzón.

Justo después de reclamarla, el bot te envía un correo de bienvenida desde su nueva dirección. Respóndele o reenvíale algo y mira cómo el hilo aparece como un chat. Los hilos de correo reciben una respuesta completa por ejecución (con cualquier archivo adjunto) en lugar de actualizaciones paso a paso; si un trabajo tarda más de un minuto, el bot envía un breve correo de “en ello” mientras trabaja.

## Quién recibe respuestas

Un bot solo responde correos tuyos y de las personas en su lista de **Remitentes permitidos**. Los correos de cualquier otra persona se guardan y se muestran, pero no inician nada: ni ejecución, ni respuesta. Agrega personas en **Perfil del bot** → **Dirección de correo** → **Remitentes permitidos**, o toca **Permitir** en su correo dentro de Actividad de la app de chat.

Los remitentes se verifican, no se confía en su palabra. Un correo cuenta como de su remitente solo cuando el dominio del remitente lo confirma; uno que afirma venir de una dirección permitida sin confirmación se trata como desconocido. Si reenvías desde una segunda dirección (una de trabajo, por ejemplo), agrega también esa dirección, o el bot permanecerá en silencio.

Los correos automáticos —rebotes, respuestas de fuera de oficina, listas de correo— nunca se responden.

## Cuando el espacio de trabajo descansa

Un espacio de trabajo que nadie usa durante 30 días descansa. Los correos tuyos y de tus remitentes permitidos cuentan como uso del espacio de trabajo, así que despierta y el bot responde. Los correos de desconocidos no cuentan: mientras el espacio de trabajo descansa se guardan pero no inician nada. Ver [Cuentas inactivas](/guide/privacy#inactive-accounts).

## Pausar, mover y liberar

- **Pausar** detiene al bot para que no responda ni envíe; el correo se sigue recibiendo y guardando.
- **Mover** pasa la dirección y sus correos a otro bot del espacio de trabajo.
- **Liberar** deja de recibir para siempre. Sus correos se eliminan después de 30 días y el nombre nunca vuelve a entregarse. Siempre puedes liberar; un espacio de trabajo puede reclamar como máximo el límite de direcciones de su plan más 3 direcciones al año.

Eliminar el bot retira su dirección de la misma manera.

## Rutinas con correos

<ReelEmbed id="b8b" />

Una rutina con un activador de **Mensajes** puede vigilar la dirección: archivar recibos enviados a `ada+receipts@example.com`, o enviarte un resumen semanal de los boletines. La parte `+tag` es solo una etiqueta: cualquiera puede usar cualquier etiqueta. Las rutinas escuchan solo a remitentes confirmados a menos que les permitas escuchar a todos.

## Escribir a personas nuevas

Pídele al bot que escriba a alguien nuevo y primero te mostrará todo el correo: cada destinatario, el asunto y el texto. Apruebas una vez por correo, en todos los niveles de autonomía. Sus respuestas regresan al mismo chat. Un primer correo a alguien nuevo termina con una línea indicando qué es.

Los correos a personas nuevas tienen límites diarios (ver [Límites](/guide/limits)), y el plan Gratis no puede enviar ninguno. El correo que rebota o se reporta con demasiada frecuencia pausa la dirección automáticamente; el propietario de la instancia puede levantar la pausa desde Admin. Quien responda “stop” o “unsubscribe” no recibirá más correos de esa dirección.

## Registrarse en servicios

<ReelEmbed id="b8c" />

Un bot puede registrarse en servicios con su propia dirección y leer el código de verificación por sí mismo: pídeselo, aprueba el registro y te avisa cuando llega el código. Nunca uses la dirección de un bot como dirección de recuperación para un banco, un registrador de dominios o una cuenta de administración.

## Almacenamiento y eliminación de correos

La pantalla Correo muestra qué tan lleno está el buzón, por ejemplo **312 MB de 500 MB**. Un correo cuenta con su copia original y sus adjuntos. Treinta días después de que llega un correo, su copia original se elimina; el texto y los adjuntos permanecen y el espacio se recupera.

Para liberar espacio, elimina correos tú mismo:

- **Un correo:** ábrelo y toca **Eliminar**.
- **Varios, o hilos completos:** **⋯ → Seleccionar**, elígelos (o mantén presionado un hilo) y luego **Eliminar**.
- **Correos antiguos:** **⋯ → Eliminar correos antiguos**, luego de más de 30 días, 6 meses o un año.

Los correos eliminados desaparecen para siempre. Los archivos que el bot ya puso en un chat permanecen en ese chat. Los bots no pueden eliminar correos. Eliminar no restablece el límite diario de envío.

Recibes un aviso cuando el buzón está al 90% de su capacidad. Cuando está lleno, los correos nuevos se rechazan hasta que elimines algunos o mejores tu plan.

## Límites

| | Gratis | Plus | Pro | Max |
| --- | --- | --- | --- | --- |
| Direcciones por espacio de trabajo | 1 | 2 | 5 | 15 |
| Correos al día | 20 | 50 | 150 | 300 |
| Correos a personas nuevas al día | ninguno | 10 | 30 | 100 |
| Buzón por dirección | 100 MB | 500 MB | 1 GB | 2 GB |

Ver [Límites](/guide/limits) para el resto. Las ejecuciones iniciadas por correo gastan créditos del propietario como cualquier ejecución; el envío en sí no se cobra. Casama Cloud también limita cuánto correo envían todos los espacios de trabajo juntos en un día; cuando se alcanza, el envío falla con “Mail is busy right now” y vuelve a funcionar unas horas más tarde.
