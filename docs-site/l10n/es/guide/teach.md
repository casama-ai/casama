# Enseñar mostrando

En lugar de escribir instrucciones, puedes mostrarle a un bot cómo hacer una tarea. Hazla tú una vez en la computadora de escritorio del bot mientras Casama graba cada paso, y el bot convierte la grabación en una [habilidad](/guide/skills) que puede reutilizar. También puedes guardar los pasos como una repetición que se ejecuta sin el modelo, lo que es más rápido y barato para tareas que no cambian.

## Antes de empezar

- El bot necesita una [computadora](/guide/computers) de escritorio. En una computadora sin interfaz gráfica, usa primero **Cambiar a Escritorio**.
- La enseñanza ocurre en la vista en vivo, y solo mientras tienes el control.

## Enseñar una tarea

1. Abre la computadora del bot y toca **Abrir vista en vivo**.
2. Toca **Tomar el control**.
3. Abre **Más** (**⋯**) y toca **Enseñar una tarea**. En una computadora del equipo, elige **¿Qué bot debería aprender esto?**
4. Aparece un aviso rojo de **Grabando**. Haz la tarea como lo harías normalmente. El aviso muestra el último paso que guardó.
5. Si escribes algo sensible que no está en un campo de contraseña, toca **Marcar como secreto** justo después de escribirlo, dale un **Nombre** como `EMPLOYEE_ID` y toca **Guardar**.
6. Toca **Detener** cuando termines.

Luego el bot redacta una habilidad a partir de tu grabación en un chat nuevo llamado “Teach: draft a skill”, y la app abre la pantalla **Nueva habilidad** mientras trabaja (“Escribiendo una habilidad a partir de tu grabación…”).

## Revisar y guardar la habilidad

La pantalla **Nueva habilidad** muestra el borrador del bot:

- **Nombre (minúsculas, guiones)** y **Descripción en una línea**,
- **Instrucciones**, con una sección de entradas y una sección de comprobaciones de éxito,
- **Lo que mostraste**: los pasos grabados, con los secretos mostrados solo por nombre.

Revisa los pasos, las entradas y las comprobaciones de éxito, y luego elige:

| Botón | Qué hace |
| --- | --- |
| **Guardar** | Agrega la habilidad al bot. |
| **Guardar y probar** | Agrega la habilidad y abre un chat que le pide al bot usarla ahora. |
| **Guardar también como repetición** | También guarda la grabación como repetición (ver abajo). |
| **Descartar** | Elimina la grabación: cada paso, instantánea y captura de pantalla que tomó. |

Si el bot no pudo redactar un borrador, la pantalla lo indica. Aun así puedes escribir la habilidad tú mismo a partir de los pasos grabados, o descartarla.

## Qué se graba

| Lo que haces | Se graba como |
| --- | --- |
| Clic | Un paso, en esa posición. |
| Escribir | Un paso, hasta que haces clic, presionas una tecla especial o haces una pausa de 1.5 segundos. |
| Desplazarse | Agrupado en un solo paso, igual que al escribir. |
| Teclas especiales y atajos | Su propio paso, como `Tab` o `Ctrl+c`. |

Después de cada paso, Casama captura cómo se ve la pantalla: la instantánea de accesibilidad del escritorio (o del navegador del bot), la dirección del navegador y una captura de pantalla. Lo que no puede capturar se omite.

## Privacidad y secretos

La vista en vivo normalmente mantiene todo lo que haces fuera del alcance del bot. Enseñar es la única excepción, y Casama lo deja claro:

- La grabación solo funciona mientras tienes el control, y cada paso lo vuelve a comprobar. Si pierdes el control, la grabación se detiene.
- El aviso rojo de **Grabando** con **Detener** se queda en pantalla todo el tiempo.
- El texto escrito en un campo de contraseña nunca se guarda. El paso se convierte en un marcador con nombre como `{{secret:PASSWORD}}`, y el bot pide el valor cuando usa la habilidad.
- **Marcar como secreto** elimina de la grabación el último texto que escribiste y lo convierte en una entrada secreta con nombre. Solo puedes marcar secretos antes de **Detener**, porque **Detener** envía la grabación al modelo.
- Solo tú puedes ver tus grabaciones. Iniciar una grabación queda escrito en el registro de auditoría del espacio de trabajo.
- Una grabación a la vez por computadora.

El bot recibe la grabación como texto: los pasos agrupados por dirección de página, cada uno con el inicio de la instantánea de pantalla posterior. Las capturas de pantalla se guardan para ti, pero no se envían al modelo.

## Repeticiones

Una repetición es un conjunto grabado de pasos en el navegador o el escritorio que el bot ejecuta tal cual, sin llamar al modelo. Es más rápido y barato que hacer que el bot resuelva la tarea cada vez. Si un paso ya no funciona, el bot toma el control desde ese paso y puede actualizar la repetición.

Cada paso puede llevar:

- **Parámetros** para valores que cambian entre ejecuciones, con valores predeterminados.
- **Secretos** como marcadores `{{secret:NAME}}`, cada uno limitado al sitio al que pertenece.
- **Objetivos** encontrados por el rol y la etiqueta de un elemento en lugar de por su posición, para que el paso siga funcionando cuando la página se recarga.
- **Comprobaciones**, como “la dirección contiene…” o “la pantalla muestra…”.

### Guardar una repetición

- **Desde una grabación de enseñanza:** toca **Guardar también como repetición** en la pantalla **Nueva habilidad**. Los clics se convierten en clics en la posición grabada, el texto escrito se convierte en un parámetro con lo que escribiste como valor predeterminado (los secretos siguen siendo marcadores) y cada dirección de página se convierte en una comprobación.
- **Desde un chat:** después de que el bot haga una tarea en el navegador o el escritorio, pídele que guarde como repetición los pasos que siguió. Guarda los pasos con objetivos, comprobaciones y parámetros, y se niega a guardar texto sin cifrar escrito en campos de contraseña.

### Ejecutar una repetición

1. Abre **Perfil del bot → Avanzado → Repeticiones**.
2. Toca **Ejecutar** en la repetición.
3. Revisa los valores que completa y ejecútala. Se abre el chat de la ejecución.

El bot también puede ejecutar una repetición por su cuenta durante un chat. Cada repetición muestra cuántos pasos tiene, cuántas veces se ejecutó y cuántas ejecuciones necesitaron ayuda.

### Cuando falla un paso

Un elemento que falta, una comprobación fallida o un error de una herramienta detienen la repetición en ese paso. El bot recibe dónde y por qué se detuvo, además de lo que ya se hizo, y sigue desde ahí con el modelo. Luego puede ofrecerse a actualizar la repetición. Una ejecución de repetición igual pasa por tus reglas de aprobación como siempre.

Para eliminar una repetición, usa **Eliminar** en **Perfil del bot → Avanzado → Repeticiones**.

## Límites

- Enseñar necesita una computadora de escritorio y la vista en vivo.
- Los clics de una grabación de enseñanza son posiciones en pantalla, no elementos, así que suelen ser lo primero que necesita la ayuda del bot cuando cambia una pantalla. Las repeticiones que el bot guarda desde un chat usan elementos.
- Las capturas de pantalla de una grabación todavía no se envían al modelo.
- Los elementos de administradores de contraseñas en las repeticiones todavía no son compatibles.

## Relacionado

- [Habilidades](/guide/skills)
- [Computadoras](/guide/computers)
- [Autonomía y aprobaciones](/guide/autonomy)
- [Rutinas](/guide/routines)
