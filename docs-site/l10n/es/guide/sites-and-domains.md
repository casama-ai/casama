# Sitios y dominios

Un sitio que un bot crea para ti puede estar en la web en una dirección que le darías a alguien: un nombre en el dominio de sitios de Casama con un toque, o tu propio dominio. Los visitantes lo abren como cualquier sitio web, por HTTPS, sin iniciar sesión.

Un sitio es una de tus [páginas](/guide/pages): la misma página de tu [Biblioteca](/guide/library), con las mismas versiones y cambios. Ponerlo en la web hace pública la página.

## Poner un sitio en la web

<ReelEmbed id="e1" />

1. Pídele un sitio a un bot, por ejemplo “Haz un sitio de tres páginas para mi panadería con un formulario de contacto”.
2. Abre el sitio en la **Biblioteca** y toca **Publicar en la web**.
3. Elige el nombre de su dirección. La dirección completa aparece mientras escribes, y Casama comprueba que esté libre.
4. Toca **Publicar**.

La dirección es `https://<name>.<sites domain>`, por ejemplo `https://crumb-bakery.<sites domain>`. Funciona al instante. Una vez en la web, la pantalla del sitio muestra la dirección con **Copiar** y **Abrir**, y:

- **Permitir que lo encuentren los buscadores**: desactivado al principio. Mientras está desactivado, se pide a los buscadores que no muestren el sitio. En el plan Gratis se queda desactivado.
- **Usar tu propio dominio**: pone el sitio en un dominio que tiene tu espacio de trabajo, si el servidor lo ofrece.
- **Dejar de publicar**: quita el sitio de la web. La página pasa a ser privada y la dirección sigue siendo tuya, así que si lo vuelves a publicar regresa a la misma dirección.

Un bot también puede poner en la web una de sus propias páginas con `sites.publish`. Siempre te pregunta primero, porque la página se vuelve pública.

### Nombres de dirección

- De 3 a 40 caracteres: letras de la a a la z, dígitos y guiones, sin empezar ni terminar con un guion.
- Algunos nombres están reservados para Casama (como `www`, `mail`, `api`, `admin`, `login`, `support`), y no se pueden usar nombres que parezcan la página de inicio de sesión de otra empresa (un banco, una empresa de pagos, un sitio grande de correo o de redes sociales).
- Puedes cambiar la dirección de un sitio una vez al día. El nombre anterior se reserva durante 90 días, para que los enlaces viejos nunca muestren el sitio de otra persona. Tu espacio de trabajo puede recuperarlo antes.

### Qué sirve un sitio

- La página es la página de inicio, en `/`. Los demás archivos del sitio están en sus propias rutas: `/about.html`, `/img/logo.png`. Un enlace a `/about` abre `about.html` (o `about/index.html`).
- Un `404.html` en los archivos del sitio se muestra para las direcciones que no existen.
- `robots.txt` y `sitemap.xml` se crean por ti, salvo que el sitio tenga los suyos. Mientras los buscadores no están permitidos, `robots.txt` les pide que no entren.
- Los formularios funcionan en todas las páginas de un sitio que recibe datos. Las respuestas van a Casama, nunca a otro servidor. Consulta [Páginas que reciben datos](/guide/pages#pages-that-take-input).
- Un sitio solo carga sus propios archivos. Los scripts, estilos, fuentes e imágenes de otros sitios no se cargan; los enlaces normales a otros sitios sí funcionan.
- Las páginas se actualizan para los visitantes en menos de un minuto después de un cambio.

### Pedirle a un bot un buen sitio

Los bots saben cómo crear un sitio para la web: un `index.html`, enlaces relativos, un título y una descripción en cada página, un `favicon.ico` y su propio `404.html` si quieres uno. Para demostrar que eres propietario ante Google Search Console, pídele al bot que agregue la metaetiqueta o el archivo que te da Google.

### La insignia y los reportes

Cada sitio en una dirección de Casama muestra un pequeño enlace **Made with Casama · Report** en una esquina. Los visitantes usan **Report** para avisarle a Casama de phishing, malware o cualquier cosa ilegal. Cuando tres personas distintas reportan un sitio, se desconecta en todas sus direcciones a la vez hasta que alguien lo revise. La propia página del dominio de sitios también acepta reportes por dirección.

## Usar tu propio dominio

Un sitio también puede abrirse en un dominio que tiene tu espacio de trabajo, como `www.crumbbakery.com`. Los administradores del espacio de trabajo conectan dominios en **Ajustes** → **Dominios**, o desde la pantalla de un sitio con **Usar tu propio dominio**.

1. Toca **Conectar un dominio propio** y escribe el dominio: `crumbbakery.com`, `www.crumbbakery.com` o un subdominio como `shop.crumbbakery.com`. Elige el sitio que debe mostrar.
2. Casama muestra los registros DNS que debes agregar, cada uno con **Copiar**. Agrégalos donde se administra el DNS de tu dominio (a menudo, la empresa donde lo compraste). Cuando Casama conoce esa empresa, los pasos están escritos para ella.
3. Casama lo comprueba solo: cada minuto durante la primera hora y luego cada hora. **Comprobar de nuevo** lo revisa ahora. Junto a cada registro ves si Casama ya puede encontrarlo.
4. Una vez encontrados los registros, el dominio recibe su certificado (normalmente en unos minutos) y luego muestra **Activo**. A partir de entonces, los visitantes de la dirección de Casama del sitio se envían a tu dominio.

### `www` y el dominio sin subdominio

Escribir `crumbbakery.com` o `www.crumbbakery.com` conecta ambos. `www` siempre funciona: es un registro CNAME. Que `crumbbakery.com` pueda abrir el sitio depende de tu empresa de DNS:

| Tu DNS | Qué agregas para `crumbbakery.com` |
|---|---|
| Cloudflare | Un CNAME en la raíz (Cloudflare lo aplana), configurado como **DNS only**, además del registro TXT |
| Cualquier otro | Activa el **reenvío** de `crumbbakery.com` a `https://www.crumbbakery.com` en tu registrador |

La pantalla del dominio dice qué caso aplica. Un host es el **principal**; todos los demás hosts del sitio envían a los visitantes ahí. **Hacer principal** lo cambia.

### Mantenerlo conectado

- Los registros deben quedarse mientras el dominio muestre tu sitio. Casama comprueba una vez al día que sigan ahí. Si faltan 7 días seguidos, el dominio queda **desconectado** y recibes un correo. Vuelve a ponerlos y toca **Comprobar de nuevo**.
- Si los registros nunca se encuentran, se deja de buscarlos después de 7 días, y si el certificado nunca llega, después de 72 horas; el dominio muestra **Requiere atención** y el motivo. **Comprobar de nuevo** vuelve a empezar.
- Un dominio pertenece a un espacio de trabajo a la vez. Si otro espacio de trabajo empezó a conectarlo pero nunca agregó los registros, puedes quedártelo después de una hora. Si otro espacio de trabajo demostró que es suyo, Casama muestra un registro TXT para agregar que demuestra que es tuyo, y luego lo traslada.
- **Desconectar** quita un dominio conectado de Casama. Quita también sus registros en tu empresa de DNS.

Un bot puede dirigir uno de sus propios sitios a un dominio que el espacio de trabajo ya tiene con `domains.connect`. Siempre pregunta primero. Los bots no pueden conectar, comprar ni trasladar dominios.

## Comprar un dominio

En Casama Cloud, los administradores del espacio de trabajo con un plan de pago pueden comprar un dominio para un sitio sin tocar el DNS.

1. En **Ajustes** → **Dominios**, toca **Buscar un dominio** y escribe un nombre o algunas palabras. Casama muestra nombres con cada terminación que vende (.com .net .org .co .io .app .dev .xyz .me .info), con el precio del primer año y el de renovación. Los nombres ocupados y premium aparecen en gris.
2. Toca **Comprar**. La primera vez, completa los datos del titular: la persona o empresa a cuyo nombre se registra el dominio. El correo empieza siendo el de tu cuenta. Marca que aceptas los [términos de dominios](/guide/domain-terms).
3. Paga en el navegador. Con **Renovar automáticamente** activado, el pago también guarda tu método de pago para las renovaciones, y las compras posteriores se cargan a él sin pasar por el navegador.
4. Casama registra el dominio, configura su DNS y lo dirige al sitio que elegiste. Queda activo en unos minutos, sin que tengas que agregar nada.

Lo que debes saber:

- **Los precios no incluyen impuestos**; el proveedor de pagos agrega los impuestos donde correspondan. El precio de renovación se calcula a partir del costo del registrador ese día y se muestra en la pantalla del dominio y en el aviso de un mes antes.
- **Las ventas son definitivas una vez registrado el dominio.** Si un dominio pagado no se puede registrar (alguien lo consiguió antes, su precio subió o el registrador lo rechazó), Casama te reembolsa el total por su cuenta y te avisa.
- **Confirma el correo del titular.** En un plazo de 15 días, el registrador envía un correo a la dirección del titular; ábrelo y confirma. Las reglas de dominios lo exigen, y el dominio deja de funcionar hasta que se haga. La pantalla del dominio muestra el paso hasta que esté hecho.
- Un dominio se registra por un año a la vez y se renueva cada año. Los datos de registro son privados: el registrador los oculta de las consultas públicas sin costo.
- Un espacio de trabajo puede comprar 3 dominios en sus primeros 30 días y 10 al mes después. Casama revisa la primera compra de un espacio de trabajo nuevo antes de registrarla, lo que puede tardar unas horas.
- La compra y la renovación aparecen en la web, en la app de escritorio y en las apps de iPhone, iPad y Mac de la App Store de EE. UU. En la app de Android, y en las apps de App Store de otros países, puedes ver, conectar y gestionar tus dominios y desactivar la renovación automática; cómpralos o renuévalos desde Casama en la web o en la app de escritorio.

Los bots pueden consultar nombres y precios con `domains.search`, y su respuesta enlaza a **Buscar un dominio**. Solo una persona puede comprar un dominio.

## Conservar un dominio comprado

Todo sobre un dominio comprado está en su pantalla, en **Ajustes** → **Dominios**.

### Renovación

- **Renovar automáticamente** (activado de forma predeterminada) cobra al método de pago guardado en la compra unas dos semanas antes de que venza el dominio, al precio de renovación de ese día. Si el cobro falla, Casama te avisa y lo vuelve a intentar 10, 7 y 3 días antes.
- Recibes un aviso y un correo un mes antes (con el precio y si se cobrará), una semana antes y el día anterior. Son avisos obligatorios sobre algo que te pertenece, así que llegan aunque los demás correos estén desactivados.
- **Renovar ahora** renueva por un año en cualquier momento, en el navegador. Renovar antes nunca hace perder días: el año se suma a la fecha de vencimiento actual.
- Con **Renovar automáticamente** desactivado, sigues recibiendo todos los avisos y no se cobra nada.

### Si vence

- En su fecha de vencimiento el dominio deja de funcionar, y también el sitio que tiene.
- Durante los 25 días siguientes, todavía se puede renovar al precio normal con **Renovar ahora**. Recibes un recordatorio 3 días y 20 días después.
- Después, el registrador lo recupera. Puede que todavía se pueda restaurar durante un tiempo, con una tarifa de restauración, escribiendo a soporte; eso no está garantizado.

### Registros DNS

**Registros DNS** muestra los registros del dominio, leídos en vivo del registrador. Agrega, cambia o elimina registros A, AAAA, CNAME, MX, TXT y SRV: para correo en otro proveedor (MX, SPF, DKIM, DMARC), un subdominio que apunta a otro lugar o un registro de verificación de sitio. Los registros que usa tu sitio de Casama están marcados y bloqueados; se quitan al desconectar el sitio.

Mostrar otro sitio en un subdominio (`shop.bakery.com`) no necesita registros: conéctalo y Casama agrega su registro por su cuenta.

### Datos de contacto y correo del titular

**Datos de contacto** cambia los datos del titular de todos los dominios que compró el espacio de trabajo. Un correo cambiado se tiene que volver a confirmar: el registrador envía un correo a la nueva dirección. Hasta que se confirme el correo del titular, la pantalla del dominio muestra el paso, con **Enviar de nuevo**, y Casama te lo recuerda 3, 7 y 12 días después de la compra.

### Trasladar un dominio a otro registrador

1. En la pantalla del dominio, toca **Trasladar a otro registrador**. Un dominio nuevo no se puede trasladar durante 60 días después de la compra (una regla de dominios); la pantalla indica la fecha.
2. El propietario del espacio de trabajo escribe el nombre del dominio para confirmar. Puede que se te pida volver a iniciar sesión.
3. Casama desbloquea el dominio y muestra su código de transferencia una vez. Dáselo al nuevo registrador. El propietario recibe un correo avisando que se emitió un código, y los administradores, un aviso.
4. **Bloquear de nuevo** lo vuelve a bloquear si cambias de opinión; Casama lo vuelve a bloquear después de 14 días si no empezó ningún traslado.

Cuando termina el traslado, el dominio aparece como conectado: el sitio sigue funcionando mientras el DNS del dominio en el nuevo registrador siga apuntando aquí.

### Eliminar un espacio de trabajo con dominios comprados

Los dominios siguen registrados a nombre de su titular hasta que vencen, pero dejan de renovarse y sus sitios se desconectan. El titular recibe un correo que lo indica y puede pedirle a soporte el código de transferencia para trasladarlos.

## Límites

| | Gratis | Plus | Pro | Max |
|---|---|---|---|---|
| Sitios activos | 1 | 3 | 10 | 50 |
| Dominios (conectados o comprados) | 0 | 1 | 5 | 20 |
| Los buscadores pueden mostrar un sitio | No | Sí | Sí | Sí |

Cuando llegas al límite, deja de publicar un sitio antes de publicar otro, o mejora tu plan. Los servidores autoalojados no tienen límites.

Si tu plan cambia y tu espacio de trabajo tiene más dominios de los que incluye, no cambia nada durante 14 días; recibes un aviso el primer día y el décimo. Luego, los dominios más nuevos que superan el límite quedan **en pausa**: los visitantes se envían a la dirección de Casama propia del sitio, que sigue funcionando. No se elimina nada, y mejorar tu plan los recupera en menos de una hora.

Un sitio deja de servirse al instante cuando su página se hace privada, se elimina de la Biblioteca, se retira después de reportes o cuando su espacio de trabajo se suspende. Deshacer una eliminación lo recupera.

## Quién puede publicar

Cualquiera que pueda cambiar la página: la persona para quien se hizo y quienes gestionan el bot. En Casama Cloud tienes que haber confirmado tu dirección de correo.

## Servidores autoalojados

Las direcciones de sitios están desactivadas hasta que el servidor tenga un dominio de sitios, y los dominios conectados necesitan que el servidor cree certificados para ellos. Consulta [Configuración](/self-hosting/configuration#sites-and-domains). En un servidor autoalojado, el registro TXT siempre es obligatorio.
