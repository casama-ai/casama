# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link conecta un servidor de Casama que ejecutas tú mismo con un espacio de trabajo de Casama Cloud. Antes se llamaba Casama Connect, y su parte de pago, Cloud Connect.

Tiene dos partes. Puedes usar cualquiera de ellas, o las dos.

| Parte | Qué le da a tu servidor | Costo | Por dónde empezar |
| --- | --- | --- | --- |
| **Acceso remoto** | Una dirección `https://….casama.link` a la que tu teléfono puede llegar sin dominio ni puertos abiertos, inicio de sesión escaneando un código y notificaciones en las apps de la App Store y Google Play | Gratis en todos los planes. El video en vivo lejos de la computadora viene con Plus o superior. | [Usa tu servidor en tu teléfono](/self-hosting/remote-access) |
| **Computadoras en la nube y créditos** | Computadoras de bots que se ejecutan en Casama Cloud y llamadas al modelo pagadas con créditos de Casama Cloud | Se factura al espacio de trabajo en la nube | [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud) |

Casama Link necesita una cuenta de Casama Cloud. Consulta [Registrarse](/guide/getting-an-invite).

Tus bots, chats, memoria y archivos se quedan en tu servidor en cualquier caso. Casama Cloud guarda un registro del servidor vinculado (su nombre, su dirección y cuándo se reportó por última vez) y transmite lo que necesita la parte que usas: notificaciones para el acceso remoto, y comandos de la computadora y llamadas al modelo para la parte de pago.

<ReelEmbed id="i2" />

## ¿Cuál necesito?

- **Mi servidor se ejecuta en mi Mac o PC y quiero usarlo desde mi teléfono.** Acceso remoto. Ejecuta `casama selfhost remote on`, o elige **Usar en tu teléfono** en **Ajustes → Casama Link** en la app de escritorio.
- **Mi servidor tiene su propio dominio, pero las notificaciones no llegan a las apps de las tiendas.** Solo la parte de notificaciones del acceso remoto: `casama selfhost remote link`. Consulta [Vincular sin una dirección](/self-hosting/remote-access#link-without-an-address).
- **No quiero alojar computadoras de bots ni administrar claves de modelos.** Computadoras en la nube y créditos.
- **La máquina de mi servidor no puede ejecutar computadoras de bots.** Las computadoras en la nube les dan a sus bots un lugar donde ejecutarse. Consulta [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud).

## Claves

Cada servidor vinculado tiene una clave (`kcc_…`) en `CASAMA_CLOUD_KEY`. Lo que la clave puede hacer depende de cómo se creó:

| Creada por | Puede | Gasta créditos |
| --- | --- | --- |
| Al vincular (`casama selfhost remote on` o `remote link`, o la app de escritorio) | Mantener una dirección, enviar notificaciones | No |
| **Nueva clave de Casama Link** en la pantalla de Facturación de Casama Cloud | Computadoras en la nube, créditos de modelos | Sí |
| La API (`POST /v1/orgs/{id}/link/keys` con `scopes`) | Cualquier combinación de las cuatro | Si incluye computadoras o modelos |

Los propietarios y administradores del espacio de trabajo ven sus servidores y claves vinculados en Casama Cloud, en **Ajustes → Facturación**, dentro de **Cargos por servidor, servidores de Casama Link y claves**. Revocar una clave impide al instante que ese servidor la use y quita su dirección, si tenía una.

## Relacionado

- [Usa tu servidor en tu teléfono](/self-hosting/remote-access)
- [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud)
- [Autoalojamiento](/self-hosting/)
- [Uso, presupuestos y planes](/guide/usage)
- [Privacidad y seguridad](/guide/privacy)
