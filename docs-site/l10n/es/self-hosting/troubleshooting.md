# Solución de problemas

Problemas con los que te puedes encontrar al ejecutar tu propio servidor de Casama, cada uno con su síntoma, su causa y su solución. La mayoría empiezan con los mismos dos comandos:

```sh
casama selfhost status
casama selfhost logs migrate api worker auth
```

Los propietarios de la instancia también pueden consultar el estado de cada servicio en Ajustes → Consola de administración.

## Licencia

### “license_required”

**Causa:** El servidor todavía no tiene licencia, así que está en modo de configuración.

**Solución:** Inicia sesión con tu cuenta de Casama en la app conectada al servidor para obtener una licencia personal, o escribe una clave de empresa. En el servidor, ejecuta `casama selfhost license personal` para obtener una personal. Consulta [Licencias](/self-hosting/licenses).

### “license_expired”

**Causa:** La licencia venció hace más de 14 días, así que las nuevas ejecuciones de los bots se detienen. Tus datos siguen ahí para leerlos, exportarlos y hacer copias de seguridad.

**Solución:** Asegúrate de que el servidor pueda llegar a `api.casama.ai` para que una clave personal o de prueba se pueda renovar, o escribe una clave nueva.

### “license_seats”

**Causa:** Añadir otro miembro necesita más puestos. Una licencia personal tiene un solo miembro.

**Solución:** Consigue una [licencia de empresa](/self-hosting/licenses#business) con suficientes puestos, o quita a un miembro.

### La licencia dejó de renovarse

**Causa:** El servidor no puede llegar a `api.casama.ai`, o la licencia se movió: iniciaste sesión para obtener una licencia personal en otra computadora.

**Solución:** Comprueba el HTTPS saliente. Para volver a usar este servidor, obtén una licencia personal en él; la licencia vuelve aquí.

## Instalación

### “Docker is not running (or this user cannot use it)”: Docker no está en marcha

**Causa:** El daemon de Docker no está en marcha, o tu usuario no tiene permiso para usarlo.

**Solución:** Inicia Docker (`sudo systemctl start docker`, o abre Docker Desktop). En Linux, añade tu usuario al grupo `docker` (`sudo usermod -aG docker $USER`), cierra la sesión y vuelve a entrar, y ejecuta `docker info` para comprobarlo.

**En la configuración guiada de la app para Mac** (Configurar Casama en esta Mac), el paso de Docker espera hasta que `docker info` responde. Si espera más de un minuto:

- Busca la ballena de Docker en la barra de menús. Docker está listo cuando la ballena deja de moverse.
- Si Docker muestra una ventana que te pide aceptar sus condiciones, termina eso primero. Iniciar sesión en Docker es opcional.
- Ejecuta `docker info` en Terminal. Si muestra una versión del servidor, pulsa **Comprobar de nuevo** en la app. Si muestra un error, sal de Docker desde su menú, vuelve a abrirlo y espera a la ballena.
- OrbStack y Colima también funcionan: inícialos y asegúrate de que `docker info` responde.

### “Docker Compose v2 is needed”: falta Docker Compose v2

**Causa:** Solo está instalado el antiguo `docker-compose` (v1), o no hay ningún Compose.

**Solución:** Instala el plugin de Docker Compose para que `docker compose version` funcione y luego vuelve a ejecutar el instalador.

### “Couldn't pull the images”: no se pudieron descargar las imágenes

**Causa:** No hay acceso a internet, o el registro limitó las descargas anónimas. Las imágenes de Supabase vienen de `public.ecr.aws`, que solo permite unas pocas descargas anónimas a la vez. El instalador ya descarga dos a la vez y reintenta cinco veces.

**Solución:** Espera unos minutos y vuelve a ejecutar la instalación. Las imágenes que terminaron de descargarse se conservan.

### “Warning: less than 8 GB of memory”: menos de 8 GB de memoria

**Causa:** La máquina tiene menos memoria de la que Casama necesita para unas pocas computadoras.

**Solución:** La instalación continúa, pero puede que las computadoras no arranquen. Usa una máquina más grande, baja `COMPUTER_MEMORY_MB` o ejecuta las computadoras en otro lugar (consulta [Proveedores de computadoras](/self-hosting/computers)).

### “The API did not become ready”: la API no llegó a estar lista

**Causa:** Algo del stack no arrancó en tres minutos. Los sospechosos habituales: el servicio `migrate`, Supabase Auth o la API cayéndose por un ajuste incorrecto.

**Solución:**

1. Comprueba qué servicios no funcionan: `casama selfhost status`.
2. Lee sus registros: `casama selfhost logs migrate api auth`.
3. Si `api` registra `Invalid environment: <NAME>: ...`, corrige ese ajuste en `.env` y ejecuta `casama selfhost up`.
4. Si `migrate` registra `Auth/Realtime schemas did not appear`, consulta la siguiente entrada.

### Las migraciones esperan y luego fallan con “Auth/Realtime schemas did not appear”

**Causa:** `migrate` espera hasta cuatro minutos a que Supabase Auth y Realtime creen sus esquemas en la base de datos antes de aplicar las migraciones de Casama. Si Auth o Realtime se caen una y otra vez, nunca aparecen.

**Solución:** Lee `casama selfhost logs auth realtime` y corrige lo que indiquen (la siguiente entrada cubre el caso más común). Luego ejecuta `casama selfhost up`; `migrate` se vuelve a ejecutar y solo aplica las migraciones que todavía no aplicó (registradas en `public.casama_migrations`).

### Supabase Auth no arranca

**Síntoma:** `auth` se reinicia una y otra vez; el inicio de sesión falla con un error de gateway.

**Causa:** Normalmente, una de estas:

- `SIGNUP_HOOK_URI` es una dirección `http://` simple. Supabase Auth solo acepta URL de hooks con `https://` (http simple solo en localhost y `host.docker.internal`), y si no, no arranca, aunque el hook esté desactivado.
- `SAML_PRIVATE_KEY` está en formato PKCS#8. Auth necesita PKCS#1. Los instaladores anteriores a noviembre de 2026 escribían PKCS#8.

**Solución:** Vuelve a ejecutar `./install.sh`: convierte la clave SAML y no toca el resto de `.env`. Configura `SIGNUP_HOOK_URI` vacío (el instalador lo rellena) o con `https://<your domain>/hooks/auth/before-user-created`. Luego ejecuta `casama selfhost up`.

### Volví a ejecutar el instalador con `--domain`, pero la dirección no cambió

**Causa:** Cuando `.env` ya existe, el instalador lo conserva. `--domain`, `--local` y `--http-port` solo se aplican en la primera ejecución.

**Solución:** Edita tú los ajustes de la dirección en `.env`. Consulta [Núcleo y URL](/self-hosting/configuration#core-and-urls).

### Caddy no consigue un certificado

**Síntoma:** El navegador muestra un error de TLS; `casama selfhost logs caddy` muestra errores de ACME.

**Causa:** El dominio todavía no apunta al servidor, o los puertos 80 y 443 no son accesibles desde internet.

**Solución:** Comprueba el registro DNS (`dig +short casama.example.com`) y tu firewall, y luego ejecuta `docker compose --env-file .env --env-file images.env restart caddy`. Detrás de otro proxy que termina el TLS, configura `CASAMA_SITE=:80` (consulta [Detrás de otro proxy](/self-hosting/configuration#behind-another-proxy)).

## Comprobaciones de estado

### La página raíz dice “Casama is running”, pero la app no puede iniciar sesión

**Causa:** Esa nota significa que Caddy está en marcha pero la app web no está instalada; solo responde a la página raíz. Las demás rutas muestran el estado real.

**Solución:** Comprueba la API directamente:

```sh
curl -i https://casama.example.com/readyz
```

`200` con `"status":"ok"` significa que la API y la base de datos están bien. Un `503` con `"degraded"` significa que la API no puede llegar a la base de datos: revisa `casama selfhost logs db api`. Un `502` con “Casama isn't ready yet” significa que Caddy no puede llegar a ese servicio.

## Inicio de sesión y correo

### Los correos de confirmación y de inicio de sesión nunca llegan

**Causa:** Supabase Auth solo envía correos por SMTP, y un servidor nuevo no tiene. Las cuentas nuevas se confirman automáticamente (`EMAIL_AUTOCONFIRM=true`), así que las contraseñas funcionan, pero los enlaces de inicio de sesión, los códigos y los restablecimientos de contraseña por correo no.

**Solución:** Configura `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS` y `SMTP_ADMIN_EMAIL` (consulta [Correo electrónico](/self-hosting/configuration#email)) y luego ejecuta `casama selfhost up`. Revisa los problemas de envío en `casama selfhost logs auth`.

### Los enlaces de los correos abren una página que no existe

**Causa:** Los archivos compose antiguos armaban los enlaces de Auth como `<address>/verify`, pero Auth se sirve en `/auth/v1`. O los enlaces llevan a la dirección de la API cuando esperabas tu app web.

**Solución:** Actualiza: el archivo compose incluido ahora envía los enlaces a `<address>/auth/v1/verify`. Para que las personas lleguen a tu app web después de abrir un enlace, configura `AUTH_SITE_URL` con su dirección (consulta [Correo electrónico](/self-hosting/configuration#email)) y luego ejecuta `casama selfhost up`.

### Las invitaciones muestran un código en lugar de enviar un correo

**Causa:** No está configurado ni SMTP (`SMTP_HOST`) ni Resend (`RESEND_API_KEY`), así que Casama no puede enviar correos.

**Solución:** Comparte el código con la persona, o configura los ajustes de SMTP (o `RESEND_API_KEY`) y `EMAIL_FROM`, y luego reinicia.

### Todos los registros se rechazan con “limited to approved email addresses”

**Causa:** `SIGNUP_ALLOWED_EMAILS` no incluye ese correo ni su dominio. Si nadie puede registrarse en absoluto, falta `AUTH_HOOK_SECRET` o no coincide entre Auth y la API; sin un secreto válido, una lista de permitidos rechaza a todo el mundo.

**Solución:** Revisa la lista y que `SIGNUP_HOOK_ENABLED=true` y `AUTH_HOOK_SECRET=v1,whsec_...` estén configurados, y luego ejecuta `casama selfhost up`.

### Nadie tiene la consola de administración

**Causa:** El propietario de la instancia es la primera cuenta, salvo que `INSTANCE_ADMIN_EMAILS` esté configurado. Si lo está, solo esos correos son propietarios.

**Solución:** Configura `INSTANCE_ADMIN_EMAILS=you@example.com` y ejecuta `casama selfhost up`.

## La app no puede llegar al servidor

### “No se pudo conectar” en la app o la CLI

**Causa:** La app o la CLI apuntan a una dirección equivocada, o el servidor no es accesible desde ese dispositivo. Los servidores `--local` solo responden en la máquina donde se ejecutan; instala con `--lan` para llegar a uno desde otros dispositivos de tu red (consulta [Acceder desde tu red local](/self-hosting/server#reach-it-from-your-local-network-lan)).

**Solución:**

1. En la app, toca **Más opciones** → la etiqueta **Servidor** (o **Usar otro servidor**) y revisa la dirección, incluido `https://`.
2. En la CLI, revisa `casama config` y configúrala con `casama config --api-url <address>`.
3. Desde el dispositivo, abre `<address>/healthz` en un navegador. Debería devolver `{"status":"ok"}`.

### La app web en otro dominio recibe errores de CORS

**Causa:** En producción, la API solo permite llamadas desde el navegador desde su dirección pública y los orígenes de `CORS_ORIGINS`.

**Solución:** Añade el origen de la app web, por ejemplo `CORS_ORIGINS=https://app.example.com`, y luego ejecuta `casama selfhost up`. Las apps nativas y la CLI no lo necesitan.

### Los enlaces a las páginas de los bots apuntan a `localhost:8790`

**Causa:** Pages se sirve desde su propio origen, y `CASAMA_PAGES_URL` es `http://localhost:8790` de forma predeterminada.

**Solución:** Dale a Pages su propio dominio con `CASAMA_PAGES_SITE` y `CASAMA_PAGES_URL` (consulta [Núcleo y URL](/self-hosting/configuration#core-and-urls)).

### Las conexiones OAuth, el MCP alojado o las llamadas entre agentes devuelven 502 o la app web

**Causa:** Caddy solo reenvía a la API las rutas del matcher `@api` del `Caddyfile` de tu carpeta de instalación; todo lo demás va a la app web. Los Caddyfile antiguos dejaban fuera algunas de `/oauth/*` (el destino de redirección de las conexiones de apps), `/mcp`, `/a2a/*`, `/links/*`, `/link/*` y `/telephony/*`.

**Solución:** Actualiza (`casama selfhost update`), o añade tú las rutas que faltan al matcher `@api`, por ejemplo `/oauth/* /mcp /mcp/* /a2a/* /links/* /link/* /telephony/*`. Luego reinicia Caddy: `docker compose --env-file .env --env-file images.env restart caddy`.

### Las solicitudes sin sesión iniciada reciben “rate_limited” detrás de un túnel

**Causa:** Detrás de un túnel en la misma máquina (Cloudflare Tunnel, por ejemplo), cada solicitud llega a Caddy desde la dirección del túnel, así que todos los clientes sin sesión iniciada comparten un mismo límite de frecuencia.

**Solución:** Configura `TRUSTED_CLIENT_IP_HEADER` con el encabezado que lleva la dirección real de quien llama (`cf-connecting-ip` para Cloudflare) y luego ejecuta `casama selfhost up`.

## Computadoras

### Los bots dicen que no tienen computadora

**Causa:** La API o el worker no pueden llegar al supervisor, o no está configurado. La consola de administración muestra “Sandbox supervisor: Not configured” o que no está sano.

**Solución:** Revisa `casama selfhost logs supervisor`. El supervisor no arranca sin `SUPERVISOR_TOKEN` (16 caracteres o más), `COMPUTER_TOKEN_SECRET` y `EGRESS_CONTROL_TOKEN`; vuelve a ejecutar `./install.sh` para añadir los ajustes generados que falten. Si registra `DEFAULT_PROVIDER=<name> isn't configured on this supervisor`, añade los ajustes de ese proveedor o quita `DEFAULT_PROVIDER`.

### Una computadora no arranca

**Causa:** Las más comunes:

- Falta la imagen de computadora. La instalación descarga la imagen sin escritorio; la de escritorio, solo con `--with-desktop`.
- `SANDBOX_RUNTIME=runsc` está configurado, pero gVisor no está instalado o no está registrado en Docker.
- El host se quedó sin memoria o sin disco.

**Solución:**

1. Revisa las imágenes: `docker images | grep computer-`. Consigue la de escritorio con `./install.sh --with-desktop`.
2. Revisa `docker info | grep -i runsc`. Si no aparece, configura `SANDBOX_RUNTIME=` (vacío) y ejecuta `casama selfhost up`, o instala gVisor.
3. Revisa `free -h` y `df -h`, y los registros del supervisor.

### “No se pudo llegar a la computadora”

**Causa:** La API responde `503` con `computer_unavailable` cuando no puede llegar a una computadora, por ejemplo mientras se detiene, se reinicia o se reactiva, o cuando el supervisor no funciona. Una computadora personal cuya app de escritorio no está conectada responde en cambio `409` con `device_offline`.

**Solución:** Espera un momento y vuelve a intentarlo. Si sigue pasando, revisa `casama selfhost logs supervisor` y `docker ps --filter name=casama-c-`.

### Una computadora no puede llegar a un sitio web

**Causa:** El proxy de salida bloquea las direcciones privadas, de loopback, link-local, CGNAT y reservadas, además de todo lo que haya en `EGRESS_BLOCKED_CIDRS`. El tráfico que no es HTTP (SSH, por ejemplo) no tiene ruta de salida.

**Solución:** Revisa `casama selfhost logs egress`, que registra cada conexión rechazada. Los servicios de tu red local no son accesibles desde las computadoras por diseño; `OUTBOUND_ALLOW_CIDRS` solo se aplica a la API y al worker.

### Los bots no pueden llegar a Ollama ni a otro servicio de mi red

**Causa:** Las llamadas salientes del servidor bloquean las direcciones privadas salvo que las permitas. En Linux, `host.docker.internal` no se resuelve dentro de los contenedores de forma predeterminada.

**Solución:** Configura `OUTBOUND_ALLOW_CIDRS` con la red (por ejemplo `192.168.1.0/24`), ejecuta `casama selfhost up` y usa la dirección de red local del host en la URL base de la credencial.

### Los servidores de los plugins no arrancan en la computadora

**Síntoma:** Instalar un plugin con servidores locales (stdio) falla, o sus herramientas nunca aparecen.

**Causa:** Los servidores de los plugins se ejecutan dentro de la computadora del bot, iniciados por `computerd`. Una computadora que sigue con una imagen anterior a tu actualización tiene un `computerd` antiguo que no puede ejecutarlos. Las plantillas y los snapshots alojados creados a partir de imágenes antiguas tienen el mismo problema.

**Solución:** Ejecuta `casama selfhost update` para que las imágenes de computadora coincidan con tu servidor, y luego deja que la computadora se suspenda y se reactive, o reiníciala desde la app. Para los proveedores alojados, vuelve a crear tus plantillas o snapshots a partir de las imágenes nuevas.

### Siguen en marcha muchos contenedores antiguos de computadoras

**Causa:** El supervisor crea las computadoras fuera de Compose, así que `casama selfhost down` las deja en marcha. El worker detiene las computadoras inactivas después de 5 minutos, pero solo mientras está en marcha.

**Solución:** Vuelve a iniciar el stack con `casama selfhost up`. Para verlas: `docker ps --filter name=casama-c-`.

## Vista en vivo

### La vista en vivo se queda en “conectando”

**Causa:** Los espectadores solo llegan a la pantalla de la computadora a través del relé TURN en el puerto 3478. Normalmente lo bloquea un firewall, o `TURN_PUBLIC_HOST` indica un host al que los espectadores no pueden llegar (por ejemplo `localhost` en un servidor).

**Solución:**

1. Abre el 3478, UDP y TCP, en el firewall del servidor y en cualquier grupo de seguridad de la nube.
2. Comprueba que `TURN_PUBLIC_HOST` en `.env` se resuelve al servidor desde el dispositivo del espectador.
3. Revisa la línea “Live view relay” de la consola de administración, y `casama selfhost logs turn`.
4. Asegúrate de que la computadora usa la imagen de escritorio.

Las redes que bloquean tanto UDP como el puerto 3478 no pueden usar la vista en vivo: el relé incluido no sirve TLS en el 5349. Para los proveedores alojados, el relé debe ser accesible desde internet.

### Fuera de casa, la vista en vivo muestra capturas de pantalla

**Causa:** El servidor está en tu propia computadora y llegaste a él a través de su dirección de Casama Link. El relé del servidor está detrás de tu router, así que el video en vivo fuera de casa pasa por un relé de Casama Cloud, que viene con el plan Plus y superiores. Sin él, ves la pantalla más o menos una vez por segundo.

**Solución:**

1. Ejecuta `casama selfhost remote status`, o abre **Ajustes → Casama Link**. Indica si la vista en vivo lejos de la computadora está incluida.
2. Si está incluida y sigues viendo capturas, reinicia el stack una vez (`casama selfhost up`), para que el contenedor `turn` empiece a reenviar al relé, y busca “forwarding port 3479” en `casama selfhost logs turn`.
3. La computadora de un bot que ya estaba transmitiendo se reinicia con el relé la primera vez que alguien la mira desde fuera. Cierra la vista en vivo y vuelve a abrirla.

## Acceso remoto (Casama Link)

Empieza con:

```sh
casama selfhost remote status
```

Comprueba el camino que sigue la solicitud de un teléfono, desde el extremo lejano hacia atrás: el registro de tu servidor en Casama Cloud, el `connector` en tu computadora y la dirección tal como la ve el mundo exterior. La pantalla de Casama Link de la app muestra lo mismo, con **Comprobar de nuevo**.

### “Primero crea tu cuenta en este servidor”

**Causa:** El acceso remoto cierra los registros, y mientras no exista una cuenta, la primera persona que se registre será la propietaria del servidor.

**Solución:** Abre la app en la computadora, regístrate en tu servidor y luego activa el acceso remoto.

### “El servidor no está en marcha”

**Causa:** `remote on` comprueba primero las cuentas del servidor en su base de datos, y el stack está detenido.

**Solución:** `casama selfhost up` y luego vuelve a intentarlo.

### “Este servidor ya tiene una dirección pública”

**Causa:** El `CASAMA_PUBLIC_URL` del servidor es una dirección `https://` que no es esta máquina: un dominio o un túnel propio. Las direcciones de Casama Link son para los servidores que no tienen una.

**Solución:** No hay nada que hacer para llegar a él. Para recibir notificaciones en las apps de las tiendas, ejecuta `casama selfhost remote link`.

### “This Casama Cloud does not give out addresses”: este Casama Cloud no da direcciones

**Causa:** El Casama Cloud al que se vincula el servidor (`CASAMA_CLOUD_URL`, `--cloud` o `https://api.casama.ai`) no ofrece las direcciones de Casama Link.

**Solución:** Revisa la dirección que pasaste. Un Casama Cloud que ejecutes tú necesita los ajustes `CASAMA_LINK_*` que aparecen en [Ajustes que solo usa Casama Cloud](/self-hosting/configuration#settings-only-casama-cloud-uses).

### “La clave de Casama Cloud de este servidor no puede tener una dirección”

**Causa:** `CASAMA_CLOUD_KEY` es una clave para computadoras en la nube y créditos, creada en la pantalla Facturación de Casama Cloud. No tiene el alcance `remote_access`.

**Solución:** Ejecuta `casama selfhost remote on --relink` para obtener una clave vinculada. Eso reemplaza la clave anterior, así que, para conservar también las computadoras en la nube y los créditos, usa una sola clave con los cuatro alcances. Consulta [Una clave por servidor](/self-hosting/casama-link-cloud#_2-configure-your-server).

### “Ese código venció antes de que se aprobara”

**Causa:** Un código de vinculación funciona durante 15 minutos.

**Solución:** Vuelve a ejecutar el comando (o vuelve a elegir **Usar en tu teléfono**) y aprueba el código nuevo. Solo un propietario o administrador del espacio de trabajo de Casama Cloud puede aprobarlo.

### “Tu plan conecta 1 servidor”

**Causa:** El espacio de trabajo de Casama Cloud ya tiene vinculados tantos servidores como permite su plan.

**Solución:** Quita un servidor que ya no uses en ese espacio de trabajo (**Ajustes → Facturación**, luego **Cargos por servidor, servidores de Casama Link y claves** y luego **Servidores vinculados**), o vincula este a otro espacio de trabajo con `casama selfhost remote on --relink`.

### El conector no está conectado

**Síntoma:** “La dirección está configurada, pero el conector de este servidor todavía no ha llegado a ella”, o la app dice “Esta red bloquea la conexión.”

**Causa:** El contenedor `connector` llega a Cloudflare por el puerto de salida 7844, TCP y UDP. Una VPN, una red de empresa o un firewall estricto suelen bloquearlo.

**Solución:**

1. `casama selfhost logs connector` muestra lo que intentó.
2. Desactiva la VPN, o permite la salida por el 7844, y espera un minuto.
3. Si los registros dicen que está esperando el secreto del túnel, busca líneas `casama link:` en `casama selfhost logs api`. La API obtiene el secreto de Casama Cloud al arrancar y se reporta cada hora.

### “El conector no se está ejecutando”

**Causa:** El contenedor `connector` no está, normalmente porque el stack se inició sin el perfil `link`.

**Solución:** Inícialo con `casama selfhost up` (que añade el perfil mientras el acceso remoto está activado), o vuelve a ejecutar `./install.sh`. Con Compose simple, añade `--profile link`.

### El conector está conectado, pero la dirección no responde

**Causa:** Una dirección nueva puede tardar un minuto. Después de eso, normalmente es que Caddy o la API no están en marcha.

**Solución:** `casama selfhost status` y luego `casama selfhost logs caddy api`.

### “La dirección de este servidor cambió”

**Causa:** Casama Cloud le dio al servidor una dirección distinta de la de su `.env`. El servidor no mantiene el túnel para una dirección que no usan sus enlaces de inicio de sesión ni sus webhooks.

**Solución:** Vuelve a ejecutar `casama selfhost remote on`, para que el stack se configure con la dirección nueva.

### El teléfono dice “Tu servidor está sin conexión” o “No se puede contactar a tu servidor de Casama”

**Causa:** “Tu servidor está sin conexión” significa que Cloudflare respondió, pero la computadora detrás de la dirección no: está suspendida, apagada o sin internet, o el stack está detenido. “No se puede contactar a tu servidor de Casama” significa que no respondió nada, a menudo porque el propio teléfono no tiene conexión.

**Solución:** Reactiva la computadora y revisa `casama selfhost status`. La app vuelve a comprobar cada 10 segundos y se reconecta sola. En una Mac, activa **Mantener esta Mac activa mientras esté conectada** en la pantalla de Casama Link.

### La app de la computadora cerró mi sesión después de activarlo

**Causa:** La app en la propia computadora del servidor debería seguir usando la dirección local. Para eso hace falta `CASAMA_LOCAL_URL` en `.env`, que configura `casama selfhost remote on`.

**Solución:** Comprueba que `CASAMA_LOCAL_URL` está configurado (por ejemplo `http://localhost:8080`) y que el servidor de la app es esa dirección, no la pública.

### Las notificaciones no llegan al teléfono

**Causa:** Solo los servidores vinculados pueden llegar a las apps de las tiendas, y solo cuando el servidor no tiene una clave de Firebase propia: un `FCM_SERVICE_ACCOUNT` de otro proyecto de Firebase no puede llegar a ellas. Un servidor cuya clave rechazó Casama Cloud deja de enviar a través de él hasta que el servidor se reinicia.

**Solución:** Revisa la pantalla de Casama Link: las notificaciones pasan por Casama Cloud cuando ahí se ofrece **Notificaciones privadas**. Vacía `FCM_SERVICE_ACCOUNT` si tiene una clave de otro proyecto, ejecuta `casama selfhost up` y busca líneas `push relay` en `casama selfhost logs worker`.

### Casama Cloud desactivó el acceso remoto

**Causa:** Se quitó el servidor de su espacio de trabajo, se revocó su clave o se suspendió la dirección tras un reporte.

**Solución:** `casama selfhost remote status` dice cuál de estos casos es. Si se quitó o se revocó: ejecuta `casama selfhost remote on --relink`. Si se suspendió: escribe a `security@casama.ai`.

## Copias de seguridad y restauraciones

### “age is not installed”: age no está instalado

**Solución:** Instala age (`apt install age` o `brew install age`) en la máquina que hace la copia de seguridad o la restauración.

### “This backup is encrypted; pass --identity with your age key file”: la copia de seguridad está cifrada

**Solución:** Ejecuta `casama selfhost restore <folder> --identity backup.key` con la clave privada que corresponde a uno de los destinatarios con los que se cifró la copia de seguridad. “age could not decrypt ... (wrong identity?)” significa que la clave no coincide.

### `pg_restore` muestra muchas advertencias durante una restauración

**Causa:** Supabase es propietario de algunos objetos de la base de datos que `pg_restore --clean` no puede eliminar ni volver a crear.

**Solución:** No hace falta ninguna: los datos se restauran. Compruébalo iniciando sesión cuando el stack vuelva a estar en marcha.

### Después de restaurar en una máquina nueva, falla el inicio de sesión o el contenido cifrado

**Causa:** `restore` no restaura `.env`. Una instalación nueva generó claves nuevas, así que los tokens, el secreto JWT o `CONTENT_ENCRYPTION_KEY` ya no coinciden con los datos.

**Solución:** Pon el archivo `env` de la copia de seguridad como `.env`, ejecuta `./install.sh` (conserva ese archivo) y luego vuelve a restaurar. Consulta [Restaurar](/self-hosting/operations#restore).

### Faltan los archivos de la Biblioteca después de una restauración

**Causa:** `casama selfhost backup` no archiva el volumen `library`, y `restore` no descomprime el `library.tar.gz` del contenedor de copias de seguridad programadas.

**Solución:** Extrae tú `library.tar.gz` en el volumen `library`, por ejemplo con un contenedor de un solo uso que lo monte. Consulta [Haz una copia de seguridad de tu servidor](/self-hosting/operations#back-up-your-server).

### “No install.sh in ...”: falta install.sh

**Causa:** Los comandos `casama selfhost` necesitan tu carpeta de instalación. Buscan en `--dir`, luego en `CASAMA_SELFHOST_DIR` y luego en la carpeta actual.

**Solución:** Pasa `--dir /path/to/casama` o configura `CASAMA_SELFHOST_DIR`.

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Configuración](/self-hosting/configuration)
- [Operaciones](/self-hosting/operations)
- [Proveedores de computadoras](/self-hosting/computers)
- [Preguntas frecuentes](/faq)
