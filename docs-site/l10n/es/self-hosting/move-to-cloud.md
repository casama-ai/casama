# Mover a Casama Cloud

Mueve un espacio de trabajo entero de tu propio servidor a Casama Cloud, o al revés. Tus bots, chats, memoria, rutinas, archivos y computadoras vienen contigo. No cambia nada hasta que confirmas una pantalla que dice qué va a cambiar, y el lado anterior queda intacto hasta que termina el traslado.

Si solo quieres los modelos de Casama y prefieres conservar tu servidor, consulta [Modelos de Casama Cloud](/self-hosting/casama-link-cloud#use-casama-cloud-models).

Solo el propietario del espacio de trabajo puede moverlo.

## Mover a Casama Cloud

1. Abre **Ajustes** y elige **Mover a Casama Cloud**.
2. Elige **Mover a Casama Cloud**, inicia sesión con tu cuenta de Casama y elige el destino:
   - **Un espacio de trabajo nuevo** empieza vacío en Casama Cloud, con tu nombre.
   - **Un espacio de trabajo que ya tienes** recibe los elementos movidos junto a lo que ya hay. No se sobrescribe nada, y a los nombres repetidos se les agrega “(moved)”. El espacio de trabajo que ya paga los modelos de Cloud es una buena opción.
3. Lee la pantalla de comprobación. Es gratis, no cambia nada y tarda menos de 30 segundos.
4. Elige **Iniciar traslado**.
5. Sigue el progreso o cierra la app. El traslado continúa sin ella, y recibes una notificación cuando termina o te necesita.

El traslado va de tu servidor a Casama Cloud, nunca a través de tu teléfono.

### La pantalla de comprobación

- **Listo para mover** muestra el tamaño, cuánto tarda más o menos y cuánto tiempo se pausan tus bots cerca del final. Si la pausa es larga, lo dice, y puedes elegir un momento tranquilo.
- **Qué viene contigo** cuenta los bots, chats, recuerdos, rutinas, archivos, computadoras y personas.
- **Qué te necesitará después** muestra lo que tienes que hacer del otro lado (ver abajo).
- **Este espacio de trabajo no cabe en el plan de allá** muestra qué se pasa del límite y qué plan cabe: personas, bots, computadoras o almacenamiento. Elige el plan en Casama Cloud y luego **Comprobar de nuevo**.
- **Actualiza primero este servidor** aparece cuando tu servidor es anterior al servidor al que te mueves. Actualízalo (`casama selfhost update`, o la app de escritorio) y vuelve a comprobar.
- **Llevar mis claves** está activado de forma predeterminada. Ver abajo.

### Qué pasa durante un traslado

1. **Copia.** Los archivos y las carpetas personales de las computadoras se copian mientras todo sigue funcionando.
2. **Pausa.** Los bots, las rutinas y los canales se pausan un rato, y el chat pasa a solo lectura. Se copian los últimos cambios y luego todo se cambia al nuevo lado. Suelen ser unos 2 minutos para un servidor personal.
3. **Importación.** Casama Cloud lo importa y la app se cambia sola a Cloud.

A quien llame a los webhooks de tu servidor anterior durante la pausa se le pide que lo intente más tarde.

## Qué se mueve y qué no

| Viene contigo | Te necesitará después |
| --- | --- |
| Bots, chats, ejecuciones y eventos | Conexiones de apps (Google, Slack y similares): vuelve a iniciar sesión en ellas. Pertenecen a los registros de apps propios de tu servidor y no se pueden mover |
| Memoria (se puede buscar por palabras al instante; **La memoria se está poniendo al día** hasta que termina de reindexarse, en unos minutos) | Planes de ChatGPT vinculados a una persona: vuelve a iniciar sesión en ChatGPT |
| Rutinas, archivos, apps y sus datos, plugins, ajustes | Personas: los miembros se emparejan con cuentas de Casama por correo. Los demás reciben una invitación por correo y aparecen como “(con invitación)” hasta que la aceptan |
| La carpeta personal de cada computadora | Las computadoras empiezan desde cero, con la carpeta personal restaurada. Los paquetes que instalaste en el sistema no están |
| Claves de modelos y de apps de chat, con **Llevar mis claves** | Las aprobaciones, el acceso total y el acceso al dispositivo empiezan con los valores predeterminados del nuevo servidor. Revísalos en cada bot |

Los plugins y las apps pasan por las mismas comprobaciones que una instalación desde la galería cuando llegan.

### Llevar mis claves

Con **Llevar mis claves** activado, tus claves de modelos y de apps de chat (Telegram, Slack, etc.) viajan de servidor a servidor, selladas para que solo el nuevo servidor pueda leerlas. Un bot de Telegram se redirige a su nuevo hogar cuando su clave viene contigo. Si está desactivado, vuelves a añadir las claves del otro lado. La pantalla de comprobación dice cuántas claves se van.

## La pausa

Para un servidor personal típico, la pausa dura menos de 5 minutos, y la pantalla de comprobación te dice antes la cifra real. Mientras dura, los bots, las rutinas y los canales esperan, y el chat es de solo lectura. Quien llame a tus webhooks durante la pausa recibe una respuesta de “inténtalo más tarde” y lo vuelve a intentar. Nada se ejecuta dos veces: después del cambio, solo un servidor ejecuta tus rutinas y canales.

## El servidor anterior después

- Pasa a ser de **solo lectura**, con “Este espacio de trabajo se movió” y un botón para iniciar sesión en Casama Cloud o para **Ver la copia anterior**.
- Sus rutinas, canales y modelos de Casama Cloud están desactivados.
- Durante 30 días **reenvía los webhooks entrantes** a Casama Cloud, siempre que siga en marcha. Dale a cada remitente la nueva dirección del webhook cuando puedas; la lista de tareas los muestra.
- Los demás dispositivos con sesión iniciada en él ven **Este espacio de trabajo se movió**, con un toque para cambiarse.
- Después de 30 días, quítalo. En la app de escritorio es un solo toque.
- Las apps demasiado antiguas para saber de traslados siguen mostrando un mensaje sencillo: “This workspace moved. Update the app or sign in at casama.ai”.

Un espacio de trabajo se mueve una sola vez. Si vuelves a iniciar el mismo traslado, te dice cuándo se movió en lugar de crear una copia.

## Cuando algo sale mal

Si un traslado se detiene, la pantalla dice **El traslado se detuvo** y “No cambió nada aquí: este espacio de trabajo sigue funcionando.” Tu servidor anterior sigue por su cuenta, la copia a medias del otro lado se elimina y no se cobra nada. Elige **Reintentar**: retoma desde donde se detuvo y conserva lo que ya llegó. Si el código de traslado caducó, te pide uno nuevo.

## Mover a mi propio servidor

Para quienes quieren dejar Casama Cloud, o moverse entre dos servidores propios.

1. En el servidor que va a recibir el espacio de trabajo, abre **Ajustes** y elige **Traer un espacio de trabajo aquí**. Muestra la dirección del servidor y un código de traslado. El código funciona una sola vez, hasta la hora indicada. ¿Todavía no tienes servidor? En las apps de escritorio que pueden instalar uno (la app para Mac de casama.ai, Windows y Linux), elige primero **Instalar Servidor Casama**. Las apps de Mac App Store, iOS, Android y la web solo aceptan la dirección de un servidor que ya está en marcha.
2. En el espacio de trabajo que vas a mover, abre **Ajustes** y elige **Mover a mi propio servidor**.
3. Escribe la dirección y el código de traslado y luego elige **Comprobar**.
4. Lee la pantalla de comprobación como se explicó arriba y luego elige **Iniciar traslado**.

Se ejecutan la misma comprobación, la misma pausa y el mismo cambio, en la dirección contraria. Después:

- El espacio de trabajo de Casama Cloud pasa a ser de solo lectura durante 30 días y luego sigue el periodo de gracia habitual antes de eliminarse. Consulta [Privacidad y seguridad](/guide/privacy).

## Suscripciones

Los planes se quedan donde están. Un traslado nunca mueve un pago.

- **Al moverte a Casama Cloud:** tus bots funcionan con el plan de Cloud del espacio de trabajo. Si pagaste una licencia de empresa para el servidor anterior, cancélala cuando ya no la necesites. Consulta [Licencias](/self-hosting/licenses).
- **Al volver a tu propio servidor:** tu plan de Casama Cloud se sigue renovando. Elige **Administrar plan** en la pantalla final y cancélalo cuando ya estés instalado. Si quieres los modelos de Casama en tu servidor, consérvalo y activa los modelos de Casama Cloud.
- **Los planes comprados en una tienda de apps** no los puede cancelar Casama. **Administrar plan** abre la página de suscripciones de la tienda.

## Relacionado

- [Modelos, computadoras y créditos de Casama Cloud](/self-hosting/casama-link-cloud)
- [Qué se envía a casa](/self-hosting/what-goes-home#when-you-move-to-casama-cloud)
- [Licencias](/self-hosting/licenses)
- [Actualizaciones y reversión](/self-hosting/updates)
- [Operaciones](/self-hosting/operations)
