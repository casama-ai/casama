# Tarjetas en vivo: clima, precios y más

Pregúntale a un bot por el clima, un precio, un tipo de cambio o la hora en algún lugar, y te responde con una **tarjeta con datos reales** y una frase, no con un párrafo armado a partir de resultados de búsqueda. Cada tarjeta dice de dónde salieron sus números y cuándo, y se mantiene actualizada mientras la miras.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Qué muestran los bots como tarjetas

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Pregunta por | Recibes |
|---|---|
| El clima ahora, hoy, mañana, un día de la semana o la semana | Una tarjeta del clima con el cielo tal como está, las próximas horas, la probabilidad de lluvia, el viento, el índice UV y la puesta del sol; cambia entre Ahora, Hoy, Mañana y 7 días |
| Calidad del aire, salida y puesta del sol, la luna | La calidad del aire con su nivel y sus contaminantes; una tarjeta del sol y la luna con la hora dorada y la fase lunar |
| Alertas meteorológicas (EE. UU.) | Las alertas vigentes, con qué hacer |
| Una acción, un índice o una moneda cripto (AAPL, PSEi, Bitcoin) | Una tarjeta de precio con un gráfico que puedes recorrer, rangos de 1 día a 5 años y el rango del día y del año; varias a la vez forman una lista de seguimiento |
| Los que más se mueven, el mercado hoy | Los que más suben, los que más bajan y los más activos; los principales índices, el oro, el petróleo y el bitcoin |
| Cambio de moneda (USD a PHP) | Un conversor en el que puedes escribir e intercambiar las monedas, con la tendencia de 30 días |
| La hora en otros lugares, o una hora de reunión entre zonas horarias | Un reloj mundial que sigue avanzando |
| Días festivos | Los próximos, con los fines de semana largos marcados |
| Sismos, tifones y tormentas | Un mapa y una lista, lo más cercano primero |
| Una palabra, una persona, un lugar o una cosa | Una tarjeta de diccionario (con pronunciación) o un resumen de enciclopedia |
| Un libro | Su portada, autor, año y calificación |
| Precios de vuelos en fechas fijas (“vuelo más barato de Manila a Tokio del 12 al 19 de marzo”) | Una tarjeta de tarifas con precios reales, aerolíneas, horarios y escalas; una franja con los días alrededor de tu fecha; ordenar y filtrar (más barato, más rápido, directo, hora del día, aerolínea, equipaje incluido); toca una tarifa para ver cada vuelo y escala; **Reservar** abre la página de reserva |
| El día más barato para volar (“¿cuándo es más barato ir a Tokio en marzo?”) | Un calendario del mes con el precio más barato de cada día, marcado como bajo, habitual o alto; toca un día para ver sus tarifas |
| A dónde ir (“¿a dónde puedo volar desde Manila por menos de ₱8,000 en marzo?”, “los lugares más baratos de Japón”) | Un mapa y una lista de los lugares más baratos, una tarifa por ciudad; toca un lugar para ver sus fechas |
| Una opción completa (“háblame de la segunda”) | Cada vuelo, las escalas entre ellos, el equipaje y todo lo que conviene revisar dos veces |
| Reservar ahora o esperar (“¿es buen precio para Manila a Tokio en marzo?”) | Una tarjeta de tendencia de precio: la tarifa más barata ahora, el rango habitual de Google Flights para el viaje con la posición del precio de hoy dentro de él, y cómo se ha movido el precio. Cuenta como una búsqueda de Google Flights |
| Tus seguimientos de precio (“¿cómo van mis seguimientos de precio?”) | Cada viaje, hotel o producto seguido con su precio actual, cómo se ha movido, su objetivo y cuándo termina |
| Lugares para alojarte (“hoteles en Shinjuku del 12 al 15 de marzo por menos de ₱8,000”) | Una tarjeta de alojamientos con precios reales de muchos sitios de reservas: foto, estrellas, calificación de huéspedes, distancia, el sitio más barato y sus condiciones; ordenar y filtrar (más barato, mejor calificado, más cercano, cancelación gratis, desayuno), un mapa con marcadores de precio, y comparar hasta cuatro lado a lado |
| Un hotel (“¿cuánto cuesta el Hotel Gracery del 12 al 15 de marzo?”, “háblame del segundo”) | El precio de cada sitio de reservas para ese hotel con sus condiciones (cancelación gratis, desayuno, pago en el hotel), servicios y un mapa. Pide fotos, reseñas o qué hay cerca y se agrega la página de Google del hotel, que cuenta como una búsqueda de Google |
| Cuándo ir (“¿cuándo es más barato Tokio?”) | Los precios de hotel por mes para 3, 4 y 5 estrellas, con el mes más barato marcado. Es un pronóstico, no precios en vivo |
| Cosas para comprar (“audífonos inalámbricos por menos de ₱2,000”) | Una tarjeta de productos de las tiendas de tu país: imagen, precio, descuento si lo hay, calificación y tienda; ordenar y filtrar por tienda; comparar hasta cuatro |
| Dónde está más barato (“¿dónde está más barato el tercero?”) | Un producto con su precio, el costo de envío y el total en cada tienda, del más bajo al más alto, con qué es y qué dicen quienes lo compraron |
| Reservar un alojamiento o comprar algo (“reserva el segundo”, o **Reservar por mí** en la tarjeta de un hotel, **Comprar por mí** en la de un producto) | Antes de pagar nada, una tarjeta **Revisa antes de que pague** con qué es, el vendedor, las fechas o la cantidad y el total. No se paga nada hasta que tocas **Confirmar**; **Cambiar** o **Cancelar** lo detiene. Luego el bot hace la reserva o la compra en su navegador |
| Una reserva o un pedido que hizo, o un correo de confirmación que leyó | Una tarjeta **Tu reserva** (sitio, entrada y salida, el número de confirmación para copiar, lo que se pagó) o una tarjeta de pedido con su número y dónde está: pedido, enviado, en reparto, entregado |
| El número de seguimiento de un paquete | Dónde está, desde DHL o un servicio de rastreo cuando el servidor los tiene; si no, botones **Rastrear en …** para la página de la propia transportista, que el bot también puede abrir en el navegador de su computadora y leer por ti |
| Marcadores y clasificaciones (NBA, EPL, LaLiga, F1 y más) | Los partidos de hoy con marcadores en vivo, o la tabla |
| Un enlace a una receta, un producto, una película o un evento | Una tarjeta con los datos propios de la página: los ingredientes reales de una receta se ajustan a las porciones que elijas |

Los bots también crean tarjetas a partir de lo que saben o encontraron: recetas, comparaciones, pros y contras, pasos, cronologías, calculadoras de préstamos, ahorro, propinas y unidades, dados y selectores, traducciones, contactos, cuestionarios, etiquetas nutricionales y cuentas regresivas. Esas dicen **Escrito por el bot; puede equivocarse** salvo que indiquen su fuente.

Pide un **resumen de la mañana** o un **viaje de un vistazo** y varias tarjetas aparecen juntas en una cuadrícula. Tu resumen diario de la mañana empieza con una.

Si nombras un sitio específico o le pides al bot que use tu propio navegador (por ejemplo, “con Google Flights” o “ábrelo en mi navegador”), el bot usa lo que pediste en lugar de mostrar una tarjeta en vivo.

## Qué puedes hacer con una tarjeta

- **Actualizar:** las tarjetas en pantalla se actualizan solas (el clima cada media hora, los precios cada minuto mientras los mercados están abiertos). Toca el botón de actualizar para tener lo último ahora. Esto no usa el bot ni tus créditos.
- **Otras vistas:** toca Hoy, Mañana o 7 días en una tarjeta del clima, o de 1D a 5Y en un precio.
- **Menú ⋯:** fija la tarjeta en tus widgets (ahí se sigue actualizando sola), cópiala como texto, compártela como imagen o reporta datos erróneos.

**Las tarifas de vuelos** vienen primero de Kiwi.com y de Google Flights cuando Kiwi no tiene nada. Una búsqueda en Kiwi es gratis. En Casama Cloud, una búsqueda en Google Flights que encuentra tarifas cuesta **$0.05 en créditos** y aparece en el uso de la respuesta; cada plan tiene algunas al día (Gratis 3, Plus 20, Pro 50, Max 100). Las tarifas se vuelven a comprobar en el sitio de reservas antes de que pagues, y Casama no vende boletos.

Moverte por una tarjeta de vuelos no espera al bot. Toca otro día en la franja de una tarjeta de tarifas, un día o las flechas de un calendario, o un lugar en la tarjeta del mapa, y la app le pregunta directamente al servidor. Es gratis y tarda alrededor de un segundo. Esto siempre usa Kiwi.com, nunca Google Flights. **Abrir en el chat** en la hoja le pide al bot esa búsqueda, así obtienes una tarjeta de tarifas a la que puedes darle seguimiento.

Un calendario sirve para un viaje de ida, o para uno de ida y vuelta de duración fija (“por 5 noches”): el precio de cada día es para salir ese día. Los precios de un calendario se conservan hasta 6 horas; las tarifas del día en sí son recientes.

Explorar funciona para “cualquier lugar” (puedes decir solo al extranjero o solo dentro de tu país, y dar un presupuesto) o para un país. No se admiten regiones como “Europa”.

Una tarifa puede llevar advertencias: **Tickets separados** (aerolíneas distintas en un mismo trayecto de una tarifa de Kiwi.com, así que una conexión perdida podría no estar cubierta; pide “sin tickets separados” para dejarlas fuera), una escala de noche, un cambio de aeropuerto y una escala de menos de una hora o de más de 8 horas.

Cuando pides vuelos sin decir a dónde ni cuándo, el bot muestra un formulario corto: lugares con búsqueda de aeropuertos (o **Cualquier lugar**), fechas o **Todo el mes**, viajeros y cabina. **Editar búsqueda** en cualquier tarjeta de vuelos abre el mismo formulario ya completado. También puedes pedir un presupuesto, solo ciertas aerolíneas o excluirlas, una hora del día para salir, una maleta documentada incluida en el precio o una duración máxima del viaje.

Cuando respondió Google Flights, la tarjeta de tarifas también muestra el historial de precios de Google para la ruta en un gráfico pequeño.

**Los paquetes** se consultan con el servicio propio de DHL para los números de DHL, que es gratis. Para otras transportistas, Casama Cloud le pregunta a un servicio de rastreo: una consulta que encuentra el paquete cuesta **$0.02 en créditos**, una que no encuentra nada es gratis, y volver a preguntar dentro de la hora o actualizar la tarjeta no cuesta nada. Cada plan tiene algunas consultas pagadas al día (Gratis 3, Plus 15, Pro 40, Max 80). Cuando eso no está disponible, la tarjeta enlaza la página de rastreo de la propia transportista.

**Seguir un precio:** toca **Seguir precio** en una tarjeta de tarifas, en la tarjeta de un hotel o en la de un producto, o pídele al bot que lo siga. Puedes fijar un precio que esperar, o dejarlo vacío para cualquier bajada grande (10% o más). Casama revisa el viaje cada pocas horas, gratis, y te envía una notificación cuando el precio baja, como máximo una vez al día. Un seguimiento se detiene después de la fecha de salida o a los 60 días; detenlo antes en la tarjeta o en **Ajustes > Tarjetas**. Los hoteles y los productos se revisan dos veces al día. Un producto se sigue en Shopify o en la página de su propia tienda; cuando esa página no se puede leer, la tarjeta dice que no se puede seguir. Un espacio de trabajo puede seguir 10 precios a la vez. La fila de seguimiento de la tarjeta y la tarjeta de seguimientos muestran cómo se ha movido la tarifa desde que empezaste a seguirla. Cada persona ve solo sus propios seguimientos, también en un chat compartido.

Algunos enlaces de reserva pueden ser enlaces de afiliado. Cuando lo son, la tarjeta dice que Casama puede ganar una comisión; el precio que pagas es el mismo.

Los precios de los mercados de valores tienen un retraso de unos 15 minutos, y las tarjetas lo indican. Nada en una tarjeta es asesoría financiera, y ninguna tarjeta compra ni vende nada.

## Ciudad de origen y unidades

Abre **Ajustes > Tarjetas**:

- **Ciudad de origen** se usa cuando preguntas sin nombrar un lugar (“¿va a llover más tarde?”). Solo se guarda una ciudad, nunca tu dirección. Sin una, los bots usan la ciudad principal de tu zona horaria.
- **Unidades** para temperatura, viento, lluvia y distancia. Hasta que elijas, siguen tu zona horaria.
- **Rojo significa suba** muestra las subidas de precio en rojo, como en los mercados de China, Japón y Corea.
- **Fuentes de datos** lista los servicios detrás de las tarjetas, con sus créditos.

## Privacidad

Cuando se crea o actualiza una tarjeta, el servicio de datos recibe solo lo que se consulta: un lugar redondeado a alrededor de un kilómetro, un símbolo bursátil, una moneda, una palabra, un viaje (lugares, fechas, cuántos viajeros), un alojamiento (el lugar, las fechas, los huéspedes) o lo que estás buscando comprar y tu país. Nunca recibe tu nombre, tu cuenta ni tu chat. Consulta [Privacidad y seguridad](/guide/privacy).

## Autoalojamiento

Las tarjetas en vivo funcionan sin claves: el clima, los tipos de cambio, las criptomonedas, los sismos, las tormentas, los días festivos y las consultas de referencia vienen de servicios públicos gratuitos. Los servidores que cobran a las personas necesitan sus propias claves para algunos de ellos, porque algunos servicios gratuitos son solo para uso no comercial. Consulta `LIVE_*` en `.env.example`.

Las tarifas de vuelos funcionan sin clave a través del servidor MCP de Kiwi.com. Para agregar Google Flights, configura `LIVE_SERPAPI_KEY` (una clave de SerpApi) y mantén `LIVE_SERPAPI_MONTHLY_CAP` por debajo de tu plan de SerpApi; `LIVE_FARES=off` desactiva las tarifas. Los seguimientos de precio no necesitan nada más; solo usan Kiwi.com. Para ganar con las reservas, configura `LIVE_FARES_AFFILIATE_URL` con el enlace de tu red de afiliados, con `{url}` donde va la página de reserva (`LIVE_FARES_AFFILIATE_HOSTS` lista los sitios de reserva a los que se aplica; el predeterminado es `kiwi.com`). Para un botón **Compare on Aviasales** debajo de cada tarjeta de tarifas, configura `LIVE_FARES_COMPARE_URL` con tu enlace de afiliado, con `{url}` donde va la página de búsqueda de Aviasales, por ejemplo un enlace de Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Los precios de hoteles funcionan sin clave a través del servidor MCP de trivago, y los precios de productos a través del catálogo de Shopify. Con `LIVE_SERPAPI_KEY` configurada, Google Hotels responde cuando trivago no puede, y Google Shopping responde primero las búsquedas de productos (es la única fuente con todas las tiendas de un país); cada búsqueda de Google cuenta para `LIVE_SERPAPI_MONTHLY_CAP` y, en los servidores que cobran, le cuesta créditos al espacio de trabajo como una búsqueda de Google Flights. `LIVE_STAYS=off` y `LIVE_PRODUCTS=off` los desactivan; `LIVE_STAYS_ORDER` y `LIVE_PRODUCTS_ORDER` fijan el orden (`trivago`, `google`, `shopify`). Shopify pregunta quién llama: `LIVE_SHOPIFY_PROFILE_URL` indica un archivo público que lo dice (el de Casama de forma predeterminada). Los seguimientos de precio de hoteles y productos solo usan las fuentes gratuitas. Para ganar con los enlaces, configura `LIVE_STAYS_COMPARE_URL` (un enlace **Compare on Booking.com**, un enlace de afiliado con `{url}`) o `LIVE_PRODUCTS_AFFILIATE` (enlaces de tiendas por host, como JSON); las tarjetas que tienen uno lo indican.

El calendario, la tarjeta de lugares, la franja de días y los toques en ellos necesitan Kiwi.com (el predeterminado). Un servidor configurado con `LIVE_FARES_ORDER=serpapi` conserva solo la tarjeta de tarifas y sus detalles. No hay nada nuevo que configurar.

El rastreo de paquetes funciona sin clave: la tarjeta enlaza la página de rastreo de la transportista. Para el estado en vivo, configura `LIVE_DHL_KEY` (la API gratuita Shipment Tracking de DHL en developer.dhl.com, 250 llamadas al día, para números de DHL), `LIVE_SHIP24_KEY` (Ship24, cualquier transportista; su plan gratuito es de 100 llamadas al mes, así que mantén `LIVE_SHIP24_MONTHLY_CAP` por debajo de tu plan) o `LIVE_17TRACK_KEY` (17TRACK, de pago, cualquier transportista). Los bots también pueden ofrecer el servidor MCP de rastreo gratuito de AfterShip para uso personal.
