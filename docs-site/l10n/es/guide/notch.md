# Bots en el notch y la barra de menús

En una Mac, Casama te mantiene al tanto desde la parte superior de la pantalla, sin importar qué app esté al frente: el progreso de un bot alrededor de la cámara (el notch) y en la barra de menús. Puedes responder una solicitud, detener un bot o preguntarle algo sin abrir la ventana de Casama.

## Cerrar la ventana

Cerrar la ventana de Casama deja la app funcionando en la barra de menús, así tus bots todavía pueden contactarte. **Cmd+Q** la cierra del todo. Haz clic en el ícono del Dock, el ícono de la barra de menús o el notch para que vuelva la ventana.

## El notch

Mientras un bot trabaja en algo que iniciaste, el notch crece para mostrar su marca y un pequeño indicador. Pasa el cursor por encima (o haz clic) para abrir la lista:

- **Trabajando:** el bot, qué está haciendo en palabras simples (“Buscando en la web”), cuánto tiempo lleva y **Detener**.
- **Necesita tu confirmación:** el notch se abre solo, aunque otra app esté al frente, y muestra lo que el bot pide hacer. **Permitir** y **Denegar** responden ahí mismo; una solicitud de alto riesgo también ofrece **Abrir** para leerla completa primero. Nunca se responde nada sin un clic.
- **Quiere que tomes el control:** **Abrir** te lleva a la computadora del bot.
- **Terminado:** se muestra durante dos segundos y luego el notch vuelve a reposo.

El notch también muestra solicitudes dirigidas a ti desde la ejecución de otra persona, como la rutina de alguien de tu equipo.

### Preguntar desde el notch

Abre el notch y escribe en **Pregunta a un bot…**. Va al último bot al que le preguntaste (elige otro en el menú de al lado), el notch se cierra y la ejecución aparece en el notch como cualquier otra. Si no se puede contactar al bot, se abre la ventana de Casama con tu mensaje.

Arrastra archivos al notch para preguntarle a un bot sobre ellos: **Suelta para preguntar a un bot** abre Pregunta rápida con los archivos adjuntos.

### Una llamada de voz en el notch

Mientras estás en una llamada de voz con un bot, el notch lo muestra: la marca del bot, un medidor de nivel que se mueve con quien esté hablando y cuánto dura la llamada. Pasa el cursor por encima para ver **Silenciar** (o **Activar micrófono**) y **Colgar**, que hacen lo mismo que los botones de la pantalla de llamada. Al colgar, la transcripción se guarda en el chat, como siempre. Haz clic en el nombre del bot para que vuelva la ventana de la llamada.

### Mac sin notch

En una Mac sin notch, o en una pantalla externa, una pequeña píldora lo reemplaza en la parte superior de la pantalla mientras un bot trabaja, y desaparece cuando no pasa nada.

## La barra de menús

El ícono de Casama en la barra de menús tiene un punto mientras algo te necesita. Haz clic en él para ver la misma lista, además de **Pregunta rápida…**, **Abrir Casama**, **Ajustes…** y **Salir**.

## Windows y Linux: la bandeja

Windows y Linux no tienen notch, así que el ícono de Casama en la bandeja muestra la misma lista. Haz clic en él para ver cada bot trabajando y qué está haciendo, con los mismos botones: **Detener** mientras trabaja, **Permitir** y **Denegar** cuando pide un OK, y **Abrir**. Las solicitudes dirigidas a ti desde la ejecución de otra persona (la rutina de alguien de tu equipo) también aparecen aquí. La descripción emergente dice lo más importante, y en Linux el nombre del bot (o **Te necesita**) aparece junto al ícono. **Abrir Casama** y **Pregunta rápida…** están al final.

En GNOME, el ícono necesita una bandeja donde ubicarse. Ubuntu incluye una, la extensión **Ubuntu AppIndicators**, que puede estar desactivada: actívala en la app Extensiones o ejecuta `gnome-extensions enable ubuntu-appindicators@ubuntu.com`. GNOME estándar (Fedora y otros) necesita la extensión AppIndicator and KStatusNotifierItem Support. Sin bandeja, **Te necesita** en la barra lateral de la app tiene la misma lista.

## Ajustes

En **Ajustes → App**, junto a **Abrir al iniciar sesión**:

| Ajuste | Qué hace |
|---|---|
| **Mostrar bots en el notch** | Desactiva el notch para dejar solo el ícono de la barra de menús. Activado de forma predeterminada |
| **Abrir el notch al pasar el cursor** | Desactivado: haz clic en el notch para abrirlo. Activado de forma predeterminada |

## Privacidad

- El notch nunca aparece en capturas de pantalla, grabaciones de pantalla ni al compartir pantalla, así que un bot que mira tu pantalla nunca lee ahí su propia solicitud.
- No necesita permisos nuevos: ni acceso de accesibilidad, ni grabación de pantalla, ni monitoreo de entrada.
- Solo actúa con clics. Otras apps no pueden presionar sus botones.

## Accesibilidad

VoiceOver lee cada fila (bot, qué está haciendo, cuánto tiempo) y cada botón. Con **Reducir movimiento** activado, nada parpadea, y el notch se abre y se cierra con un breve fundido en lugar de un rebote.
