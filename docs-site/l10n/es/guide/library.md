# La Biblioteca

La **Biblioteca** guarda todo lo que tus bots crean para ti: sitios y juegos, informes, imágenes, videos, sonidos, documentos y otros archivos. Las cosas llegan ahí solas, así que no tienes que volver a buscar en un chat lo que un bot hizo la semana pasada.

Abre **Biblioteca** en la navegación principal. En los teléfonos es la pestaña entre **Chats** y **Tareas**.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-library-v2-light.webp" alt="The Library showing sites, games, documents and images your bots made"><img class="shot-dark" src="/screens/casama-library-v2-dark.webp" alt=""><figcaption>The Library: everything your bots made, with covers.</figcaption></figure>

## Qué llega a la Biblioteca

| Tipo | Qué es | Cómo llega |
| --- | --- | --- |
| **Página** | Un informe, un panel, un sitio o un juego. Consulta [Páginas](/guide/pages). | Cada página que publica un bot. |
| **Imagen**, **Video**, **Audio** | Imágenes, videos y audio hablado que generó un bot. | Cada uno que crea un bot en un chat. |
| **Documento** | Un PDF, o un archivo de Word, PowerPoint o Excel. | Un archivo que el bot enlaza en una respuesta o que guarda a propósito. |
| **Archivo** | Cualquier otra cosa, como un zip, un CSV o una canción. | Igual que los documentos. |

Los bots le ponen a cada cosa una etiqueta corta, como **Sitio**, **Juego**, **Informe** o **Fuente**, que aparece en su mosaico.

### Archivos de la computadora del bot

La Biblioteca solo guarda lo que un bot te entrega, no todo lo que hay en su computadora. Un archivo llega a la Biblioteca cuando:

- **El bot lo enlaza en una respuesta.** Antes de que se guarde la respuesta, Casama copia hasta 8 archivos enlazados, de hasta 50 MB cada uno, desde la computadora del bot.
- **El bot lo guarda a propósito.** Pide “guarda eso en mi Biblioteca” y el bot guarda el archivo sin enlazarlo.

La copia pertenece al servidor, así que se queda aunque la computadora se duerma o se restablezca. Cuando el bot vuelve a entregar el mismo archivo con contenido nuevo, se convierte en una nueva versión del mismo elemento. Casama conserva las últimas 5 versiones.

Los archivos de [tu propia computadora](/guide/companion) se quedan ahí. Nunca se copian a la Biblioteca.

### Documentos

Cuando un archivo guardado es un PDF o un documento de Office, la computadora del bot también genera un PDF de él y una imagen de su primera página. La Biblioteca muestra esa primera página como portada del mosaico. **Abrir** abre el archivo original en tus propias apps. La app no edita documentos.

Para obtener un archivo de Office que puedas editar, pídelo por su nombre: “hazlo un .docx”, “ponlo en una hoja de cálculo” o “conviértelo en diapositivas”.

## Encontrar cosas

La Biblioteca muestra lo más nuevo primero:

- **Proyectos** arriba, una tarjeta por proyecto. Consulta [Proyectos](/guide/projects).
- **Fijado**, las cosas que fijaste.
- Luego todo lo demás en **Hoy**, **Ayer**, **Esta semana** y **Antes**.

Para acotar la búsqueda:

- **Buscar en la Biblioteca** busca coincidencias en títulos y etiquetas.
- **Los chips de tipo** filtran por **Sitios y juegos**, **Imágenes**, **Videos**, **Audio**, **Documentos** o **Archivos**. Solo aparecen los tipos que tiene tu espacio de trabajo. **Todo** quita el filtro.
- **Las cosas de un bot:** abre su **Perfil del bot** y toca **Biblioteca**.
- **Las cosas de un proyecto:** abre el proyecto y toca **Ver todo** junto a **Hecho en este proyecto**.

La búsqueda de la app también tiene un ámbito **Biblioteca** que encuentra las mismas cosas.

Desde un chat, mantén presionada (o haz clic derecho en) una tarjeta de página, una imagen o un video y elige **Mostrar en la Biblioteca**. Después de que un bot publica una página, el botón **Mostrar en la Biblioteca** que aparece debajo abre la Biblioteca en los sitios y juegos de ese bot.

Si la Biblioteca está vacía, sugiere algunas cosas que pedir, como **Un juego pequeño** o **Un sitio de una página**. Toca una para abrir **Pregunta rápida** con la solicitud ya escrita, lista para que la termines y la envíes.

## Abrir algo

Toca un mosaico. En un teléfono se abre en su propia pantalla; en una ventana ancha se abre junto a la cuadrícula. Ves una vista previa, el título, qué bot lo creó, cuándo, su versión y quién puede verlo.

| Tipo | Botón principal | Qué pasa |
| --- | --- | --- |
| Página | **Abrir**, o **Jugar** para un juego | Se abre en tu navegador, igual que en [Páginas](/guide/pages#find-and-open-pages). |
| Imagen, video, sonido | **Ver** | Se abre en el visor o el reproductor de la app. |
| Documento, archivo | **Abrir** | Se abre con las apps de tu dispositivo. |

Debajo:

- **Proyecto** abre el proyecto al que pertenece, si tiene uno.
- **De tu chat con** el bot vuelve a la conversación de la que salió.
- **Detalles** muestra el tipo, el tamaño y las dimensiones.
- **Hecho junto con** muestra las otras cosas creadas en la misma ejecución del bot.

## Cambiar algo

Toca **Cambiarlo**. Se abre el chat del que salió (o el chat General del bot, si ese chat ya no existe) con `About “Title”: ` escrito. Termina la frase y envíala. El bot encuentra el elemento y hace el cambio, y una página o un archivo guardado recibe una nueva versión.

El menú **…** tiene el resto:

| Elemento | Qué hace |
| --- | --- |
| **Renombrar** | Cambia el título. También puedes tocar el título. |
| **Fijar** / **Desfijar** | Lo mantiene en tu estante **Fijado**. Lo que fijas es solo tuyo. |
| **Quién puede verlo** | Consulta [Compartir algo](#share-something). |
| **Mover al proyecto** | Lo archiva en un proyecto, o en **Sin proyecto** para sacarlo. Consulta [Proyectos](/guide/projects#move-something-into-or-out-of-a-project). |
| **Exportar PDF** | Solo páginas. Consulta [Exportar un PDF](/guide/pages#export-a-pdf). |
| **Eliminar** | Consulta [Eliminar algo](#delete-something). |

**Renombrar**, **Quién puede verlo**, **Mover al proyecto** y **Eliminar** solo aparecen para la persona para la que se creó, las personas que administran el bot y los administradores del espacio de trabajo.

## Compartir algo

Todo lo que hay en la Biblioteca tiene uno de tres niveles:

| Nivel | Quién puede abrirlo |
| --- | --- |
| **Solo yo** | Para una página, la persona para la que se creó y las personas que administran el bot. Para cualquier otra cosa, las personas que pueden abrir el chat en el que se creó (un chat privado sigue siendo privado). Sin chat, la persona para la que se creó y quienes administran el bot. |
| **Espacio de trabajo** | Todos en el espacio de trabajo. Una página llega a todos los que pueden ver el bot. |
| **Cualquiera con el enlace** | Cualquiera que tenga el enlace público, haya iniciado sesión o no. |

Para hacer algo público:

1. Ábrelo y luego abre el menú **…** → **Quién puede verlo** → **Cualquiera con el enlace**.
2. Confirma **Hacer pública**. Aparece el **Enlace público** y se copia por ti.

El enlace se muestra solo esta vez. Los enlaces públicos se ocultan a los motores de búsqueda.

Un sitio o un juego también puede publicarse en la web en su propia dirección con **Publicar en la web**. Consulta [Sitios y dominios](/guide/sites-and-domains).

Lo que muestra un enlace público:

- **Las imágenes, los videos y los sonidos** se reproducen en una página sencilla.
- **Los documentos** tienen un enlace para abrirlos, como PDF cuando Casama generó uno.
- **Los demás archivos** se descargan en lugar de abrirse en el navegador.
- **Las páginas** se abren como la página. Consulta [Compartir una página](/guide/pages#share-a-page).

**Para desactivar un enlace**, vuelve a ponerlo en **Solo yo** o **Espacio de trabajo**. El enlace anterior deja de funcionar al instante. Si lo vuelves a hacer público, se crea un enlace nuevo.

Un espacio de trabajo puede crear hasta 20 enlaces públicos al día desde la Biblioteca.

### Denuncias

Todo enlace público tiene una forma de que quienes lo ven lo denuncien. Cuando tres personas distintas denuncian el mismo enlace, se oculta hasta que el propietario del servidor lo revise. En un servidor autoalojado, el propietario revisa las denuncias a través de la API (`GET /v1/admin/reports`, y `POST /v1/admin/creations/{id}/takedown` para retirar uno).

## Eliminar algo

Abre el menú **…** y toca **Eliminar**. Desaparece de la Biblioteca al instante, y **Deshacer** lo trae de vuelta. Después de 30 días se quita definitivamente, junto con sus archivos guardados.

::: warning El enlace público de una página eliminada
Eliminar una página de la Biblioteca la oculta, pero su enlace público sigue funcionando hasta que se quita definitivamente. Para desactivar el enlace al instante, primero pon la página en **Solo yo** y luego elimínala.
:::

**Eliminar un chat** conserva lo que se creó en él. Esas cosas se quedan en la Biblioteca, visibles para la persona para la que se crearon. Para eliminarlas junto con el chat, marca **Eliminar también las N cosas creadas aquí** al eliminar el chat.

## Copias

La API puede copiar cualquier cosa de la Biblioteca (`POST /v1/creations/{id}/duplicate`). La copia es privada para ti y se titula “Copia de …”. Una página se copia con su diseño, sus datos y sus archivos. La app todavía no tiene un botón para copiar.

Una copia comparte los bytes guardados con el original en lugar de guardarlos dos veces, pero su tamaño igual cuenta para el almacenamiento. Los bytes guardados solo se eliminan cuando ya nada en la Biblioteca los usa.

## Almacenamiento

En Casama Cloud, cada plan incluye almacenamiento de Biblioteca para el espacio de trabajo:

| Plan | Almacenamiento |
| --- | --- |
| Gratis | 1 GB |
| Plus | 10 GB |
| Pro | 50 GB |
| Max | 200 GB |

Cuentan las páginas, los archivos de un sitio, las imágenes, los videos y los sonidos generados, y los archivos guardados. Cuando la Biblioteca está llena, se rechazan las páginas y los archivos guardados nuevos, y el bot te lo dice. Las imágenes, los videos y los sonidos nuevos se quedan en la computadora del bot, pero no se agregan al chat ni a la Biblioteca. Nunca se elimina nada para hacer espacio. Elimina lo que no necesites, o pasa a un plan más grande. Consulta [Uso y presupuestos](/guide/usage).

Los servidores autoalojados no tienen tope de almacenamiento.

## Para quienes autoalojan

La API y el worker guardan los archivos de la Biblioteca, y las imágenes, los videos y los sonidos generados nuevos, en un almacén de objetos. Los medios más antiguos se sacan de la base de datos poco a poco, así que las copias de seguridad de la base de datos dejan de crecer con los medios.

De forma predeterminada, el almacén es el volumen de Docker `library` en `/data/library`, y las [copias de seguridad](/self-hosting/operations#back-up-your-server) lo incluyen como `library.tar.gz`.

Para usar en su lugar un almacenamiento compatible con S3, configura esto en tu `.env`:

| Nombre | Predeterminado | Qué hace |
| --- | --- | --- |
| `LIBRARY_OBJECT_STORE` | (sistema de archivos) | `s3` para usar almacenamiento compatible con S3. |
| `LIBRARY_OBJECT_DIR` | `/data/library` | Carpeta para el almacén en el sistema de archivos. |
| `LIBRARY_S3_BUCKET` | (vacío) | Nombre del bucket. |
| `LIBRARY_S3_ENDPOINT` | (AWS) | Endpoint, por ejemplo `https://<account>.r2.cloudflarestorage.com`. |
| `LIBRARY_S3_REGION` | `auto` | Región. |
| `LIBRARY_S3_ACCESS_KEY_ID` | (vacío) | Clave de acceso. |
| `LIBRARY_S3_SECRET_ACCESS_KEY` | (vacío) | Clave secreta. |
| `LIBRARY_S3_PREFIX` | `library/` | Prefijo de las claves dentro del bucket. |

Con S3, no se genera `library.tar.gz`; haz la copia de seguridad del bucket con las herramientas de tu proveedor de almacenamiento.

Los enlaces públicos y las páginas se sirven desde la dirección de páginas (`PAGES_URL`), nunca desde la dirección propia de la app. Consulta [Páginas para quienes autoalojan](/guide/pages#for-self-hosters).

## Para desarrolladores

La Biblioteca está en la [API](/develop/api), en `/v1/creations`:

| Ruta | Qué hace |
| --- | --- |
| `GET /v1/creations` | Lista los elementos. Filtros: `kind`, `bot_id`, `conversation_id`, `project_id`, `pinned`, `q`, `sort` (`new` u `opened`) y `deleted=true` para lo eliminado en los últimos 30 días. |
| `GET /v1/creations/{id}` | Un elemento, con lo que se creó junto con él. |
| `PATCH /v1/creations/{id}` | Cambia `title`, `label`, `pinned`, `visibility` (con `expires_in_days` opcional para un enlace público) o `project_id`. |
| `DELETE /v1/creations/{id}` | Lo elimina. `POST /v1/creations/{id}/restore` lo deshace. |
| `GET /v1/creations/{id}/content` | Los bytes. |
| `GET /v1/creations/{id}/cover` | La imagen de portada. |
| `GET /v1/creations/{id}/preview` | El PDF de un documento. |
| `POST /v1/creations/{id}/duplicate` | Una copia privada. |

La CLI todavía no tiene comandos para la Biblioteca.

## Límites

- La app no puede copiar elementos, fijar un vencimiento para un enlace público ni mostrar versiones anteriores. Las copias y el vencimiento están disponibles a través de la API.
- La app no muestra la vista previa del PDF de un documento; **Abrir** abre el archivo original.
- Las páginas todavía no tienen una imagen de portada. La app dibuja una a partir del título y el tipo.
- La Biblioteca no se actualiza en vivo. Se actualiza cuando la abres o deslizas hacia abajo.
- Los espacios de trabajo todavía no pueden ver en la app cuánto almacenamiento han usado.

## Relacionado

- [Páginas](/guide/pages)
- [Proyectos y el tablero de tickets](/guide/projects)
- [Chatear con un bot](/guide/chat)
- [Computadoras](/guide/computers)
- [Uso y presupuestos](/guide/usage)
- [API](/develop/api)
