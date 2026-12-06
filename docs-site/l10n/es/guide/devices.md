# Conexiones del dispositivo y salud

Las conexiones del dispositivo permiten que tus bots usen datos personales de tu teléfono o tu computadora, como tu calendario, tus contactos y tus resúmenes diarios de salud. Úsalas cuando quieras que un bot planifique según tu agenda, busque un contacto o note que dormiste menos de lo habitual. Los datos son solo tuyos: ni siquiera los administradores del espacio de trabajo pueden verlos.

## Compartir datos desde un dispositivo

1. En el dispositivo, abre **Ajustes** → **Avanzado** → **Conexiones del dispositivo**.
2. Activa un tipo de datos. El aviso de permiso del sistema aparece solo en ese momento.
3. Si quieres, configura **Conservar durante** y **Solo modelos privados** (consulta abajo).

Cada tipo está desactivado hasta que lo actives. Activar un tipo todavía no le da acceso a ningún bot.

## Deja que un bot los lea

La primera vez que un bot necesita un tipo de datos, lo pide en el chat: “A Anna le gustaría usar tu calendario”. Toca **Permitir** o **Ahora no**. El bot continúa en cualquier caso.

También puedes permitir un bot antes de que lo pida: en **Conexiones del dispositivo**, abre **Avanzado** y, debajo del tipo, toca **Permitir un bot** y elige uno. Los bots permitidos también aparecen ahí. Toca **×** junto a un bot para quitarle el acceso.

Las reglas:

- Un bot lee los datos de tu dispositivo solo en las ejecuciones que actúan por ti: tus propios chats y tus propias rutinas. Un colega que chatea con el mismo bot no recibe nada.
- Solo puedes permitir los bots a los que tienes acceso.
- Si tu dispositivo estuvo en línea en los últimos 15 minutos, el bot primero le pide una lectura actualizada y espera hasta 10 segundos. Si no, recibe los resúmenes guardados más recientes, con su antigüedad.
- Cada lectura aparece en el historial de la ejecución: qué tipo, cuántos elementos, qué fechas y qué dispositivos.
- Los datos del dispositivo le llegan al bot marcados como no confiables, porque los títulos del calendario y otros textos parecidos vienen de otras personas.

## Cuando el permiso del teléfono está desactivado

Permitir un bot es un interruptor; el permiso propio de tu teléfono es otro. Si Casama no puede leer tu ubicación, tus calendarios, tus contactos o tu salud porque el permiso del teléfono está desactivado, el bot muestra una tarjeta con un botón que abre el aviso del sistema o la página de configuración correcta. Si lo tocas en otro dispositivo, tu teléfono recibe una notificación: tócala ahí para terminar. Ajustes → Permisos muestra todos los permisos que usa Casama en el dispositivo en el que estás.

Tres permisos no funcionan como los demás:

- **Salud en iPhone:** iOS muestra su hoja de Salud solo una vez y nunca le dice a una app qué lecturas se rechazaron. Después de eso, **Abrir Salud** abre la app Salud: toca tu foto, luego **Apps**, luego **Casama**, y activa lo que pueden leer tus bots. La fila aparece como activada en cuanto Casama puede leer tus pasos.
- **Salud en Android:** la app de Google Play todavía no tiene Salud (consulta [Datos de salud](#health-data)). En una compilación hecha con esta función, la fila comprueba lo que Health Connect realmente concedió y ofrece instalar Health Connect cuando falta.
- **Ubicación siempre en iPhone:** la fila pide **Siempre** además de **Mientras se usa**. iOS ofrece esa mejora una vez; después, la fila abre Configuración.

## Qué comparte cada plataforma

| Tipo              | iOS | Android | macOS | Windows | Linux | Qué se comparte                                        |
| ----------------- | --- | ------- | ----- | ------- | ----- | ---------------------------------------------------- |
| Calendario          | Sí | Sí     |       |         |       | Un resumen por día, desde ayer hasta dentro de 30 días |
| Contactos          | Sí | Sí     | Sí   |         |       | Nombres, números de teléfono y direcciones de correo             |
| Datos de salud       | Sí | Sí     |       |         |       | Resúmenes diarios y de entrenamientos (consulta abajo)              |
| Lugares            | Sí | Sí     |       |         |       | Llegadas y salidas de lugares con nombre (iOS); en qué lugar con nombre estás mientras Casama está abierto (Android) |
| Notificaciones     |     | Sí     |       |         |       | Notificaciones de las apps que elijas                     |
| Actividad en la computadora |     |         | Sí   | Sí     | Sí   | Minutos por app y principales títulos de ventana, por hora      |

La app web no comparte datos del dispositivo. Los resúmenes del calendario contienen hasta 100 eventos al día. Los datos se actualizan cuando la app se abre o vuelve al primer plano.

Los lugares y las notificaciones sirven sobre todo para los disparadores del dispositivo, como “cuando salga del trabajo”. Consulta [Rutinas](/guide/routines). La actividad en la computadora forma parte del contexto del escritorio. Consulta [Tu propia computadora](/guide/companion).

## Bots que agregan eventos

Un bot puede agregar un evento a tu calendario. Con la autonomía predeterminada lo hace sin preguntar; configura el bot en **Preguntar antes de actuar** si quieres aprobar cada uno. El evento va al calendario predeterminado con permiso de escritura del dispositivo visto más recientemente. Si ese dispositivo no responde en 20 segundos, al bot se le dice que se hará cuando el dispositivo vuelva a estar en línea.

## Datos de salud

Salud se conecta con Apple Health en iPhone y iPad. En Android lee Health Connect, pero la app de Google Play lo deja fuera por ahora y volverá en una versión posterior; una compilación que hagas tú lo activa con `CASAMA_ANDROID_HEALTH=1 scripts/package-android.sh`. Solo comparte resúmenes, nunca lecturas sin procesar como una serie de frecuencia cardíaca o los segmentos de sueño. El servidor rechaza todo lo demás.

| Resumen | Qué contiene                                                                                                      |
| ------- | ------------------------------------------------------------------------------------------------------------------ |
| Día     | Inicio, fin, minutos y minutos por fase del sueño; pasos; energía activa; número de entrenamientos; frecuencia cardíaca en reposo; variabilidad de la frecuencia cardíaca; peso |
| Entrenamiento | Actividad, inicio, fin, minutos, energía, distancia y frecuencia cardíaca promedio                                             |

Tu dispositivo crea estos resúmenes por su cuenta. El sueño cuenta para la mañana en que termina. Las subidas cubren los últimos 7 días cada vez que la app se abre o vuelve al primer plano, así que una mañana perdida se recupera.

**Seguimiento del ciclo**, **Glucosa en sangre** y **Presión arterial** son interruptores aparte dentro de Salud, desactivados de forma predeterminada. Sus permisos del sistema solo se piden cuando los activas, y el servidor los descarta salvo que lo hayas hecho.

Cuando un bot lee datos de salud, cada día se compara con tus propios 30 días anteriores (con al menos 5 días previos), en palabras sencillas: “más bajo de lo habitual”, “cerca de lo habitual” o “más alto de lo habitual”. Los bots nunca dan consejos médicos.

::: warning Datos de salud y cifrado
En Casama Cloud, los datos de salud solo se guardan cuando el cifrado en reposo está activado en un espacio de trabajo del que eres propietario. Si no, la subida se rechaza con “Los datos de salud requieren cifrado en reposo”. Los servidores autoalojados lo deciden con `HEALTH_REQUIRES_ENCRYPTION` (`auto`, `on` u `off`; `auto` lo exige cuando la facturación está activada). Consulta [Privacidad y datos](/guide/privacy).
:::

## Ajustes de privacidad por tipo

| Ajuste                  | Qué hace                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------------- |
| **Conservar durante**             | Cuánto tiempo se conservan las lecturas: **Solo en vivo**, 7, 30 o 90 días, o un año donde ese es el valor predeterminado |
| **Solo modelos privados**  | Solo pueden leerlo los bots cuyos modelos se ejecutan todos en esta máquina o en una red privada            |

Los valores predeterminados son un año para el calendario, los contactos y la salud, y 90 días para los lugares y las notificaciones. Con **Solo en vivo**, una lectura actualizada va al bot sin guardarse.

**Solo modelos privados** cuenta todos los modelos de la configuración del bot, incluidos los de respaldo. Cada uno tiene que usar una clave cuya dirección sea local o privada, como `localhost`, un rango de IP privado o un nombre `.local` o `.internal`.

## Desactivar y olvidar

- Al desactivar un tipo, se eliminan sus lecturas guardadas.
- **Olvidar este dispositivo**, en **Tus otros dispositivos**, elimina todo lo que compartió ese dispositivo.
- Las lecturas vencidas se eliminan automáticamente.
- Una exportación de privacidad incluye tus dispositivos, lecturas y permisos de bots, y eliminar tu cuenta quita los datos del dispositivo de inmediato.

Cada lectura de dispositivo se cifra en reposo con la clave del espacio de trabajo más antiguo del que eres propietario y que tiene el cifrado activado, cuando hay uno.

## Límites

- Los recordatorios y las fotos todavía no tienen un recolector en la app, así que no aparecen en **Conexiones del dispositivo**. Un bot que pide agregar un recordatorio no puede completarlo.
- El calendario en macOS, Windows y Linux todavía no se recopila.
- No hay actualización en segundo plano para el calendario, los contactos y la salud. Los datos se actualizan cuando abres la app.
- Todavía no se han comprobado todos los recolectores en teléfonos reales.

## Relacionado

- [Rutinas](/guide/routines)
- [Tu propia computadora](/guide/companion)
- [Privacidad y datos](/guide/privacy)
- [Autonomía y aprobaciones](/guide/autonomy)
