# Páginas

Una página es una pequeña página web que un bot publica para ti: un informe, un panel, un registro de seguimiento, un sitio o un juego. Pide una cuando una respuesta funcione mejor como algo para ver, guardar, jugar o compartir que como un mensaje de chat: un resumen semanal de ventas, un seguimiento de proyecto, un itinerario de viaje, un formulario de registro, un pequeño juego para el navegador. Las páginas se abren en tu navegador, son privadas hasta que las compartes y se guardan en la [Biblioteca](/guide/library).

## Pedirle una página a un bot

<ReelStrip :ids="['e1', 'e2']" />

Pídela en el chat, por ejemplo: “Haz una página que siga nuestros errores abiertos por gravedad y actualízala cada mañana”.

El bot escribe la página y la publica. La respuesta muestra una tarjeta de página (**Página · Toca para abrir**). Tócala para abrir la página. Debajo del paso de publicación del bot, **Mostrar en la Biblioteca** abre la Biblioteca en los sitios y juegos de ese bot. Si más tarde pides una página existente en un chat, el bot te la vuelve a dar como una tarjeta que se abre con un toque.

Una página nueva es privada, salvo que se le haya pedido al bot compartirla con el espacio de trabajo.

Una página puede actualizarse sola según un horario. El bot vincula una rutina que actualiza los datos de la página mientras el diseño se mantiene igual.

Para cambiar una página, pídeselo al bot, o ábrela en la Biblioteca y toca **Cambiarlo**. El bot puede reemplazar el diseño, actualizar solo los datos o cambiar quién puede verla. Los bots solo pueden cambiar sus propias páginas.

## Sitios y juegos

Para un sitio o un juego con sus propias imágenes, sonidos, scripts y estilos, el bot crea una carpeta en su computadora con un `index.html` y publica la carpeta completa. Pide “un juego pequeño que pueda jugar en el navegador” o “un sitio de una página para mi negocio”.

- Un sitio o juego puede tener hasta 300 archivos y 25 MB en total.
- Sus archivos solo se cargan desde la dirección de páginas de Casama. No se puede cargar nada de otros sitios.
- En la Biblioteca, el botón principal de un juego es **Reproducir**; las demás páginas muestran **Abrir**.
- Si la página se vuelve a publicar como un solo archivo HTML, se pierden sus archivos.

Para poner un sitio en la web en una dirección que la gente pueda escribir, como `crumb-bakery.<sites domain>`, o en tu propio dominio, usa **Publicar en la web**. Consulta [Sitios y dominios](/guide/sites-and-domains).

El código y otros archivos de trabajo se quedan en la computadora del bot. Para guardar una copia que dure más que la computadora, pídele al bot que guarde la carpeta en tu Biblioteca. Consulta [Proyectos](/guide/projects#files-and-code).

## Páginas que reciben datos

Una página puede recoger respuestas, como una hoja de inscripción, una confirmación de asistencia, un formulario de comentarios o un cuestionario. Pídela y di qué debe pasar con cada respuesta: “Haz una página para confirmar asistencia a la cena del sábado y avísame cada vez que alguien responda”.

- Las respuestas solo van a la dirección de la propia página, nunca a otro sitio.
- Cada respuesta puede ocupar hasta 64 KB. En una página pública, cada visitante puede enviar hasta 20 respuestas por hora.
- El bot lee las respuestas cuando lo pides (“¿quién se ha inscrito hasta ahora?”). Si le dijiste qué hacer con cada respuesta, una rutina inicia una ejecución por cada respuesta nueva. Consulta [Rutinas](/guide/routines).
- Pueden leer las respuestas, a través del bot, la persona para quien se hizo la página y quienes gestionan el bot. En un espacio de trabajo que cifra su contenido, se cifran como el resto del contenido. Consulta [Privacidad](/guide/privacy#encrypt-workspace-content).

Los bots tienen indicado no pedir nunca contraseñas, números de tarjeta ni otros secretos en una página. Trata las respuestas de una página pública como si vinieran de desconocidos.

Una página solo recibe datos cuando el bot la publica así. Las demás páginas no pueden enviar nada.

## Encontrar y abrir páginas

- **Todas las páginas:** abre **Biblioteca** y elige **Sitios y juegos**.
- **Las páginas de un bot:** abre su **Perfil del bot** → **Biblioteca**.
- **Desde un chat:** toca la tarjeta de la página, o mantenla presionada (o haz clic derecho) y elige **Mostrar en la Biblioteca**.

Las páginas se abren en el navegador, nunca dentro de las pantallas de la propia app:

| Plataforma | Dónde se abre una página |
| --- | --- |
| iOS | Safari View Controller, dentro de la app |
| Android | Chrome Custom Tabs, dentro de la app |
| macOS, Windows, Linux | Tu navegador predeterminado |
| Web | Una pestaña nueva |

Para las páginas privadas y del espacio de trabajo, la app recibe un enlace de un solo uso que funciona durante 60 segundos y solo para ti. Después, tu navegador mantiene el acceso a esa página durante 30 minutos. El acceso se vuelve a comprobar en cada carga, así que quitarle el acceso a alguien funciona al instante.

## Compartir una página

Cada página tiene uno de tres niveles de visibilidad:

| Visibilidad | Quién puede abrirla |
| --- | --- |
| **Solo yo** | La persona para quien se hizo la página, además de quienes gestionan el bot. |
| **Espacio de trabajo** | Todos los que pueden ver el bot. |
| **Cualquiera con el enlace** | Cualquiera con el enlace público, haya iniciado sesión o no. |

Para hacer pública una página:

1. Abre la página en la **Biblioteca**, luego abre el menú **…** → **Quién puede verlo** → **Cualquiera con el enlace**.
2. Confirma **Hacer pública**. Aparece el **Enlace público** y se copia por ti.

Los enlaces públicos no aparecen en los buscadores, y cada página pública tiene una forma de que quien la ve la reporte. Para retirar un enlace, cambia la página a **Solo yo** o **Espacio de trabajo**; el enlace anterior deja de funcionar. Si la vuelves a hacer pública, se crea un enlace nuevo.

Un bot también puede compartir una página. Hacer pública una página es una acción de alto riesgo, y compartirla con el espacio de trabajo es de riesgo medio. Ambas siguen la autonomía del bot y cualquier regla de acción de **Compartir e invitar**. Consulta [Autonomía y aprobaciones](/guide/autonomy).

Cualquiera que pueda abrir una página puede exportarla. Cambiar su visibilidad o eliminarla les corresponde a la persona para quien se hizo, a quienes gestionan el bot y a los administradores del espacio de trabajo. Hacer pública una página, o retirarla, queda registrado en el registro de auditoría.

Consulta [Compartir algo](/guide/library#share-something) para los enlaces públicos y los reportes.

## Exportar un PDF

Abre la página en la **Biblioteca**, luego abre el menú **…** → **Exportar PDF**. El PDF es la misma página, impresa por el servidor, y se abre donde se abren las páginas.

## Eliminar una página

Abre la página en la **Biblioteca**, luego abre el menú **…** → **Eliminar**. Sale de la Biblioteca al instante, y **Deshacer** la recupera. Después de 30 días se elimina para siempre.

Hasta entonces, un enlace público a ella sigue funcionando y su rutina de actualización se sigue ejecutando. Para detenerlos al instante, cambia la página a **Solo yo** y desactiva la rutina en **Rutinas** antes de eliminarla.

## Qué puede y qué no puede hacer una página

Una página es un documento HTML con un bloque de datos JSON, además de sus propios archivos en el caso de un sitio o un juego. La misma página sirve para la app, los enlaces públicos y la exportación a PDF.

- **Sin solicitudes externas.** Las páginas no pueden cargar scripts, estilos, imágenes ni datos de otros sitios. Una página de un solo archivo debe incluir sus imágenes y fuentes; un sitio o un juego las carga de sus propios archivos. Solo las [páginas que reciben datos](#pages-that-take-input) pueden enviar algo, y solo a su propia dirección.
- **Sin acciones de Casama.** Los botones de una página no pueden llamar a Casama ni al bot. Para actuar sobre lo que ves, vuelve al chat.
- **Tema.** Las páginas no toman el tema de tu app. Se les pide a los bots que usen los colores claros y oscuros que ofrece Casama, así que las páginas siguen el modo claro u oscuro de tu sistema.
- **Tamaño.** El HTML puede ocupar hasta 2 MB y los datos hasta 1 MB. Los archivos de un sitio o un juego pueden sumar hasta 25 MB más.
- **Versiones.** Casama guarda las últimas 20 versiones de cada página.
- **Almacenamiento.** Las páginas cuentan para el almacenamiento de la Biblioteca del espacio de trabajo en Casama Cloud. Consulta [Almacenamiento](/guide/library#storage).

## Para quienes autoalojan

Las páginas se sirven desde su propia dirección, separada de la app, así que una página nunca puede tocar tu sesión de Casama. Configura `PAGES_URL` con su dirección pública y `PAGES_PORT` para servirla desde el proceso de la API. Los archivos de un sitio o un juego se guardan en el almacén de objetos de la Biblioteca; consulta [La Biblioteca para quienes autoalojan](/guide/library#for-self-hosters). La exportación a PDF se ejecuta en un contenedor aparte: activa el perfil `pdf` de Compose y configura `PDF_RENDERER_URL=http://pdf:3000`. Consulta [PDF de páginas](/self-hosting/configuration#page-pdfs).

## Límites

- En un servidor autoalojado, **Exportar PDF** falla hasta que el administrador del servidor active el perfil `pdf`.
- La app no pone fecha de vencimiento a los enlaces públicos, no restaura versiones anteriores ni enumera las respuestas de una página. El vencimiento y las versiones anteriores están disponibles con la API (`PATCH /v1/pages/{id}` con `expires_in_days`, y `POST /v1/pages/{id}/revert`); pídele las respuestas al bot.
- Los sitios no pueden ejecutar código en un servidor. Para dominios propios, consulta [Sitios y dominios](/guide/sites-and-domains).
- Cuando un sitio se vuelve a publicar, los archivos de sus versiones anteriores siguen guardados hasta que se elimina la página.

## Relacionado

- [La Biblioteca](/guide/library)
- [Chatear con un bot](/guide/chat)
- [Rutinas](/guide/routines)
- [Autonomía y aprobaciones](/guide/autonomy)
- [API](/develop/api)
