# Usa tu servidor en tu teléfono (Casama Link)

Un servidor de Casama en tu propia Mac o PC normalmente solo responde en esa computadora. Casama Link le da una dirección `https://` a la que tu teléfono puede llegar desde cualquier lugar, sin dominio, sin ajustes en el router y sin puertos abiertos. Inicias sesión en el teléfono escaneando un código, y las notificaciones llegan a las apps de Casama de App Store y Google Play.

Esta página te lleva desde un servidor en tu computadora hasta tu teléfono con la sesión iniciada en él, y luego explica qué va adónde, cuánto cuesta y cómo desactivarlo. Casama Link también puede darle a un servidor autoalojado las computadoras y los créditos de modelos de Casama Cloud; esa parte se cobra y tiene su propia página: [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Antes de empezar

Necesitas:

- **Un servidor en esta computadora**, iniciado con la configuración **Ejecutar en esta Mac** de la app de escritorio o instalado con `--local`. Consulta [Instalar en tu computadora](/self-hosting/desktop) e [Instalar en un servidor](/self-hosting/server).
- **Tu cuenta en ese servidor.** El acceso remoto no se activa mientras nadie se haya registrado, porque cierra los registros y, si no, la primera cuenta sería de quien encuentre primero la dirección.
- **Una cuenta gratuita de Casama Cloud** en la que seas propietario o administrador de un espacio de trabajo. Puedes crearla mientras apruebas la vinculación: consulta [Registrarse](/guide/getting-an-invite).
- **El puerto de salida 7844, TCP y UDP.** El contenedor `connector` se conecta por él a Cloudflare. La mayoría de las redes domésticas lo permiten. Algunas redes de empresas y VPN no.
- **Un Casama Cloud que dé direcciones.** La CLI y la app usan `https://api.casama.ai`. Si ese cloud no da direcciones, la vinculación se detiene con “This Casama Cloud does not give out addresses.”

Un servidor que ya tiene su propio dominio `https://` no necesita una dirección. Aun así, puede [vincularse solo para las notificaciones](#link-without-an-address).

## Configurarlo

### 1. Activa el acceso remoto

**En la app de escritorio**, en la computadora que ejecuta el servidor:

1. Abre **Ajustes** y luego **Casama Link** (en Conexiones). La fila solo aparece para el propietario de la instancia del servidor.
2. Elige **Usar en tu teléfono**.
3. Tu navegador abre la página **Vincular un servidor** de Casama Cloud. Inicia sesión si te lo pide, comprueba que muestra el mismo código que la app, elige el espacio de trabajo y luego **Vincular**.
4. La app pasa por **Vincular este servidor**, **Obtener una dirección**, **Reiniciar el servidor** y **Conectar**. El reinicio tarda alrededor de un minuto.
5. Cuando termina, la app muestra un código QR para tu teléfono.

El botón **Usar en tu teléfono** solo aparece cuando la app está conectada al servidor que instaló ella misma. Para un servidor que instalaste de otra forma, la pantalla muestra el comando de abajo.

**En una terminal**, desde la carpeta de instalación del servidor:

```sh
casama selfhost remote on
```

Muestra un código y un enlace, y abre el enlace en un navegador. Aprueba el código ahí (funciona durante 15 minutos). Después, el comando obtiene la dirección, reinicia el stack con ella, espera hasta tres minutos al conector y muestra la dirección.

| Opción            | Qué hace                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Cómo se llamará este servidor en Casama Cloud. Predeterminado: el nombre de la máquina.              |
| `--invites`       | Permite que las personas que invites por correo creen una cuenta. Consulta [Quién puede registrarse](#who-can-sign-up). |
| `--no-invites`    | Vuelve a cerrar los registros.                                                               |
| `--relink`        | Vuelve a vincular aunque el servidor tenga una clave, por ejemplo después de que se revocara.         |
| `--no-browser`    | Solo muestra el enlace. Útil por SSH.                                               |
| `--cloud <url>`   | Usa otro Casama Cloud (predeterminado: `CASAMA_CLOUD_URL` y, si no, `https://api.casama.ai`). |
| `-v`, `--verbose` | Muestra la salida del instalador mientras se reinicia el servidor.                              |

Compruébalo cuando quieras:

```sh
casama selfhost remote status
```

Dice si la dirección responde desde fuera y, cuando no, dónde se detiene: el registro de Casama Cloud, el conector o la propia dirección.

### 2. Activa el inicio de sesión en dos pasos

La dirección es accesible desde todo internet. Activa el inicio de sesión en dos pasos para tu cuenta en **Ajustes → Inicio de sesión en dos pasos**, para que adivinar la contraseña no baste. La pantalla de Casama Link te lo recuerda hasta que lo hagas.

### 3. Inicia sesión en tu teléfono

1. Instala Casama desde App Store o Google Play.
2. Escanea el código:
   - con la cámara del teléfono y luego abre el enlace, o
   - en la pantalla de inicio de sesión de la app, elige **Escanear un código desde tu computadora**.
3. La app pregunta si quieres **iniciar sesión en** la dirección de tu servidor. Elige **Iniciar sesión**.

El código contiene la dirección del servidor y un código de inicio de sesión de un solo uso. Funciona una vez, durante cinco minutos, y mostrar un código nuevo anula el anterior. Cualquiera que lo escanee inicia sesión como tú, así que no compartas una foto de él. Cada vez que se usa un código, tu cuenta recibe un aviso de “Nuevo inicio de sesión”. Si tu cuenta tiene el inicio de sesión en dos pasos, el teléfono sigue pidiendo el segundo paso.

Para volver a mostrar un código:

- en la app: **Ajustes → Iniciar sesión en otro dispositivo**, o **Mostrar código de inicio de sesión** en la pantalla de Casama Link, o
- en una terminal donde la CLI tenga la sesión iniciada: `casama pair`.

Ambas formas funcionan en cualquier servidor de Casama, incluido Casama Cloud. También puedes escribir la dirección a mano: en la pantalla de inicio de sesión del teléfono, elige **Más opciones** y luego **Servidor**.

### 4. Mantén la computadora activa

Los teléfonos solo llegan al servidor mientras la computadora está encendida, activa y conectada. En una Mac, activa **Mantener esta Mac activa mientras esté conectada** en la pantalla de Casama Link. Mantiene la Mac activa mientras Casama está abierto y el cargador conectado. En otros sistemas, cambia los ajustes de energía de la propia computadora.

## Cómo funciona

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **Vinculación.** Tu servidor le pide un código a Casama Cloud. Un propietario o administrador del espacio de trabajo lo aprueba, y el servidor recoge una clave (`kcc_…`) una sola vez. Esa clave puede tener una dirección y enviar notificaciones. No puede gastar los créditos del espacio de trabajo.
2. **La dirección.** Casama Cloud crea un túnel de Cloudflare para tu servidor y dos nombres en `casama.link`: `https://<12 random characters>.casama.link` para la app, y el mismo nombre con `-p` añadido para las [Pages](/guide/pages) de los bots, que se quedan en su propio origen.
3. **El conector.** El contenedor `connector` (`cloudflared` de Cloudflare, con versión fija) mantiene abierto el túnel. Solo se conecta hacia fuera, y nada de tu computadora se publica en la red. La API obtiene el secreto del túnel de Casama Cloud y se lo pasa al conector a través de un volumen privado de Docker.
4. **El tráfico de tu teléfono** va al borde de Cloudflare y baja por el túnel hasta tu computadora. Nunca pasa por los servidores de Casama.
5. **Avisos.** Cada hora, el servidor le dice a Casama Cloud que sigue ahí. Si el túnel de Cloudflare se volvió a crear, el servidor obtiene el secreto nuevo. Si el conector sigue desconectado durante cinco minutos, el servidor vuelve a pedir el túnel. Perder el contacto con Casama Cloud nunca deja sin servicio una dirección que funciona: el secreto guardado mantiene en marcha el conector.
6. **La app en la propia computadora del servidor** sigue usando la dirección local (`CASAMA_LOCAL_URL`, por ejemplo `http://localhost:8080`). Mantiene la sesión iniciada y funciona sin internet. Solo los demás dispositivos usan la dirección pública.

### Quién puede ver qué

| Parte                     | Quién puede verlo                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Tus chats, archivos y llamadas a la API | Tu servidor, y Cloudflare en tránsito: el TLS termina en el borde de Cloudflare, como en cualquier sitio con proxy de Cloudflare, y el túnel hasta tu computadora se vuelve a cifrar. Los servidores de Casama nunca lo transportan ni lo guardan. |
| Códigos de inicio de sesión            | Solo tu servidor. El código va en la parte del enlace después de `#`, que los navegadores no envían a `casama.ai`, y el teléfono lo canjea en tu servidor. Casama Cloud no puede iniciar sesión en tu servidor. |
| Notificaciones            | Casama Cloud las pasa a Firebase y Apple, con su texto, salvo que **Notificaciones privadas** esté activado. No guarda el texto ni los tokens de los dispositivos. |
| Video en vivo a distancia     | El relé transmite un video que no puede leer: WebRTC lo cifra entre la computadora del bot y tu teléfono. |
| El registro de tu servidor     | Casama Cloud guarda el espacio de trabajo al que está vinculado, su nombre y su id, su dirección, la plataforma y la versión que informa, y cuándo se reportó por última vez. |

Lo que puede hacer Casama Cloud: gestiona los túneles y los nombres de `casama.link` en su propia cuenta de Cloudflare, así que puede dar de baja una dirección o dirigirla a otro lugar. No puede leer lo que pasa por el túnel. Si no quieres a ningún tercero en el camino, dale al servidor tu propio dominio o usa una red privada, como una VPN.

## Quién puede registrarse

Activar el acceso remoto configura `DISABLE_SIGNUP=true`, porque cualquiera que conozca la dirección puede llegar a la pantalla de inicio de sesión. Las personas que ya tienen una cuenta inician sesión como antes; a todas las demás la app les dice “Este servidor no acepta cuentas nuevas.”

Para dejar entrar a más personas, activa **Permitir registro a personas invitadas** en la pantalla de Casama Link (o ejecuta `casama selfhost remote on --invites`). Así, solo una dirección de correo con una invitación pendiente a un espacio de trabajo de tu servidor puede crear una cuenta. El hook de registro del servidor lo comprueba antes de crear la cuenta, y rechaza el registro si la comprobación no puede ejecutarse. El servidor se reinicia para cambiar este ajuste.

## Notificaciones

Las apps de App Store y Google Play solo aceptan las notificaciones enviadas con la propia clave de Firebase de Casama, y los tonos de llamada en iPhone con la propia clave de Apple de Casama. Así que un servidor vinculado sin una clave de Firebase propia (`FCM_SERVICE_ACCOUNT`) le pasa sus notificaciones y tonos de llamada a Casama Cloud, que los reenvía.

**Notificaciones privadas** (en la pantalla de Casama Link, solo para el propietario de la instancia) mantiene el texto en tu servidor. Así, el teléfono muestra “Actividad nueva”, los tonos de llamada muestran “Casama” en lugar del nombre del bot, y la app carga el resto desde tu servidor cuando la abres. El interruptor se aplica en segundos, sin reiniciar.

El progreso de un bot en la pantalla bloqueada (una Actividad en vivo de iPhone, o la notificación en vivo de Android) va por el mismo camino, así que se mantiene al día con la app cerrada. Con Notificaciones privadas activado, Casama Cloud solo recibe si el bot está trabajando, te necesita o terminó: el teléfono lo muestra con sus propias palabras, sin el nombre ni el paso del bot. Un servidor que no puede enviar push en absoluto sigue actualizando la pantalla bloqueada mientras la app está abierta.

Sin vincular, un servidor autoalojado sigue llenando el buzón de la app; solo que no puede enviar push a las apps de las tiendas.

## Vista en vivo lejos de la computadora

La vista en vivo del escritorio de un bot es video a través de un relé. El relé propio de tu servidor solo escucha en tu computadora, así que:

| Dónde miras                           | Qué obtienes                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| En la computadora que ejecuta el servidor       | Video en vivo, como siempre. No necesita internet.                         |
| En cualquier otro lugar, con un plan Plus o superior de Casama Cloud | Video en vivo a través del relé de Casama Cloud, y puedes tomar el control. |
| En cualquier otro lugar, con el plan Gratis                   | La pantalla como captura, más o menos una vez por segundo.                    |

“En cualquier otro lugar” incluye un teléfono en la misma red Wi-Fi: también llega al servidor a través de la dirección pública. El plan es el del espacio de trabajo de Casama Cloud al que está vinculado el servidor. La pantalla de Casama Link (**Vista en vivo fuera de casa**) y `casama selfhost remote status` dicen cuál se aplica.

Cómo se llega al relé: tu teléfono se conecta a él directamente. La computadora de un bot no tiene ninguna ruta a internet salvo el proxy de salida, así que, con el acceso remoto activado, el contenedor `turn` reenvía un puerto más (3479, nunca publicado) a ese relé y a ningún otro lugar. El relé solo acepta credenciales temporales que tu servidor obtiene de Casama Cloud. Duran hasta 12 horas, y un servidor puede pedirlas como máximo 24 veces al día.

## Cuando el teléfono no puede llegar al servidor

Si el servidor deja de responder mientras la app está abierta, una barra sobre la app dice **No se puede contactar a tu servidor de Casama**, o **Tu servidor está sin conexión** cuando Cloudflare respondió pero tu computadora no (la computadora está suspendida, apagada o sin internet). La app vuelve a comprobar cada 10 segundos y cuando la traes al primer plano, y se recarga sola en cuanto el servidor responde. **Reintentar** comprueba al instante.

## Servidores por plan

Un espacio de trabajo de Casama Cloud puede vincular esta cantidad de servidores a la vez:

| Plan | Servidores | Video en vivo lejos de la computadora |
| ---- | ------- | --------------------------------- |
| Gratis | 1       | No (capturas de pantalla)                  |
| Plus | 1       | Sí                               |
| Pro  | 3       | Sí                               |
| Max  | 10      | Sí                               |

La dirección, el inicio de sesión con código QR y las notificaciones son gratis en todos los planes. Consulta [Uso, presupuestos y planes](/guide/usage).

## Límites

- Las subidas a través de la dirección tienen un límite de 100 MB cada una, y una respuesta debe empezar en menos de 100 segundos. Son los límites de Cloudflare.
- La dirección es aleatoria, pero no es secreta. Trata el servidor como público: una buena contraseña y el inicio de sesión en dos pasos.
- Las notificaciones a través de Casama Cloud tienen un tope de 2,000 dispositivos por hora por servidor.
- A un servidor que no se ha reportado en 14 días se le puede guardar el túnel. La dirección se mantiene, y el túnel vuelve en menos de un minuto cuando el servidor arranca de nuevo.
- Una dirección que desactivaste, o un servidor que se quitó, mantiene su nombre reservado durante 90 días.
- Las direcciones usadas para phishing o malware se dan de baja. Reporta una en [casama.link](https://casama.link/#report) o a `security@casama.ai`.

## Desactivarlo

En la app: **Ajustes → Casama Link → Desactivar**. En una terminal:

```sh
casama selfhost remote off
```

La dirección deja de responder, el conector se detiene y el servidor vuelve a responder solo en esta computadora. Cada ajuste que cambió el acceso remoto vuelve a como estaba, incluidos los registros. El servidor sigue vinculado: si lo vuelves a activar, recibe la misma dirección.

Para desvincularlo por completo, quita el servidor en tu espacio de trabajo de Casama Cloud: **Ajustes → Facturación**, abre **Cargos por servidor, servidores de Casama Link y claves**, búscalo en **Servidores vinculados** y elige **Quitar**. Así se libera su lugar en el plan, también cuando el servidor está sin conexión o ya no existe.

## Vincular sin una dirección

Un servidor con su propio dominio ya tiene una dirección, pero sin una clave de Firebase propia no puede enviar notificaciones a las apps de las tiendas. Vincúlalo a Casama Cloud solo para las notificaciones y los tonos de llamada:

```sh
casama selfhost remote link
```

Muestra un código para aprobar, guarda la clave y reinicia el servidor. No cambia nada sobre quién puede llegar al servidor: sin dirección, sin túnel, y los registros se quedan como están. **Notificaciones privadas** funciona igual. `remote link` acepta `--name`, `--cloud`, `--relink`, `--no-browser` y `--verbose`.

## Qué se configura

`casama selfhost remote on` y la app de escritorio escriben esto en `.env` y luego vuelven a ejecutar el instalador, que arranca el contenedor `connector` (perfil de Compose `link`). No deberías tener que editarlos a mano.

| Nombre                     | Qué guarda                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` u `off`. `on` arranca el conector y el reenvío del relé.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | La vinculación con Casama Cloud. Una clave vinculada tiene una dirección y envía notificaciones. No puede gastar dinero. |
| `CASAMA_INSTANCE_ID`     | El id de este servidor en Casama Cloud. El mismo id recupera la misma dirección.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | La dirección pública, y la de las páginas de los bots.               |
| `CASAMA_LOCAL_URL`       | La dirección en esta computadora, que su propia app sigue usando.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Quién puede crear una cuenta. Consulta [Quién puede registrarse](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, para que los límites de frecuencia cuenten a quien llama de verdad. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Los valores de antes, para que al desactivarlo se restauren exactamente.            |

`casama selfhost up`, `down` y `logs` añaden el perfil `link` por su cuenta mientras el acceso remoto está activado.

## Solución de problemas

Empieza con `casama selfhost remote status` y luego consulta [Acceso remoto](/self-hosting/troubleshooting#remote-access-casama-link) en Solución de problemas. Sigue el camino de la solicitud: el teléfono, Cloudflare, el conector y Casama Cloud.

## Relacionado

- [Descripción general de Casama Link](/guide/casama-link)
- [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud)
- [Autoalojamiento](/self-hosting/)
- [Configuración](/self-hosting/configuration#casama-link)
- [Solución de problemas](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
