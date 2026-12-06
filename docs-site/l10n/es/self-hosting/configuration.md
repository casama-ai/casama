# Configuración

Todos los ajustes de una instalación con Compose están en un solo archivo: `.env`. El instalador lo escribe en la primera ejecución con secretos generados y algunos valores predeterminados. Esta página muestra todos los ajustes que puedes poner ahí, agrupados por tema, con su valor predeterminado y lo que hace.

`images.env`, a su lado, fija las imágenes de la versión que ejecutas; lo escriben el instalador y las actualizaciones. Consulta [Base de datos y autenticación](#database-and-auth) para ver los ajustes que Compose configura por ti.

## Cambiar un ajuste

1. Edita `.env`. Usa un `NAME=value` por línea. Un valor vacío cuenta como no configurado.
2. Aplícalo:

   ```sh
   casama selfhost up
   ```

   O, sin la CLI:

   ```sh
   docker compose --env-file .env --env-file images.env up -d
   ```

Compose vuelve a crear cada servicio cuyos ajustes cambiaron. Todos los servicios de Casama leen sus ajustes solo al arrancar, así que cada cambio necesita este paso. `docker compose restart` no basta: reinicia los contenedores con sus ajustes anteriores.

::: tip Perfiles opcionales
`casama selfhost up` no indica ningún perfil de Compose salvo `link`, que añade mientras el acceso remoto está activado. Si cambiaste un ajuste de monitoreo, búsqueda, PDF de páginas o copias de seguridad, añade el perfil: `docker compose ... --profile monitoring up -d`. Docker Compose también lee `COMPOSE_PROFILES` del archivo env, así que `COMPOSE_PROFILES=monitoring,web` en `.env` los mantiene activados en cada comando. Volver a ejecutar `./install.sh` añade el perfil `backup` por su cuenta si instalaste con `--backups`.
:::

Algunos ajustes los lee el servidor, pero el archivo compose incluido no los pasa. Aparecen en [Ajustes avanzados](#advanced-settings), con cómo añadirlos.

## Núcleo y URL

| Nombre                     | Predeterminado                         | Qué hace                                                                                                                          |
| ------------------------ | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `CASAMA_SITE`            | Lo configura el instalador            | Lo que sirve Caddy: un dominio (`casama.example.com`, HTTPS automático) o `:80` (HTTP simple, para `--local` o detrás de otro proxy).      |
| `CASAMA_PUBLIC_URL`      | Lo configura el instalador            | La dirección pública, por ejemplo `https://casama.example.com`. Se usa como dirección de la API, de la app y de Supabase, y para las redirecciones de autenticación.       |
| `CASAMA_APP_URL`         | `CASAMA_PUBLIC_URL`             | La dirección de la app web, cuando se sirve en su propio host (por ejemplo `https://app.example.com`). Los enlaces de los correos y las invitaciones van ahí, salvo que se configure `CASAMA_OPEN_URL`. |
| `CASAMA_OPEN_URL`        | (vacío)                         | Una página que abre los enlaces en la app instalada o, si no, en la app web (Casama Cloud usa `https://casama.ai/open`). Vacío: los enlaces van a la app web. |
| `HTTP_PORT`              | `80`                            | Puerto del host en el que Caddy escucha HTTP.                                                                                                  |
| `HTTPS_PORT`             | `443`                           | Puerto del host en el que Caddy escucha HTTPS.                                                                                                 |
| `CASAMA_PAGES_SITE`      | `:8790`                         | Dónde sirve Caddy Pages: un dominio propio (`pages.example.com`, HTTPS automático) o un puerto.                                     |
| `CASAMA_PAGES_URL`       | `http://localhost:8790`         | La dirección pública de Pages, que se usa en los enlaces a las páginas de los bots. Configúrala para que coincida con `CASAMA_PAGES_SITE`.                                        |
| `PAGES_PORT`             | `8790`                          | Puerto del host que Caddy publica para Pages.                                                                                                  |
| `CORS_ORIGINS`           | (vacío)                         | Orígenes web extra, separados por comas, que pueden llamar a la API desde un navegador. La dirección pública siempre está permitida.                       |
| `CHROME_EXTENSION_IDS`   | El id de Casama para Chrome         | Ids de extensiones que pueden llamar a la API desde Chrome o Edge, separados por comas. El valor predeterminado deja entrar a Casama para Chrome. Añade un id para permitir tu propia compilación. |
| `FIREFOX_EXTENSIONS`     | `true`                          | Permite que Casama para Firefox llame a la API. Firefox da a cada instalación su propia dirección, así que no se puede indicar por id; `false` la deja fuera. |
| `RATE_LIMIT_PER_MINUTE`  | `120`                           | Solicitudes por minuto a la API y los webhooks, por usuario con sesión iniciada o, si no, por dirección IP. Los endpoints de Casama Link tienen diez veces más. |
| `UPDATE_CHECK_URL`       | (vacío: sin buscar actualizaciones)       | Dónde busca la consola de administración nuevas versiones, con la forma de la API de última versión de GitHub.                                         |
| `CASAMA_IMAGE_SERVER` y los demás `CASAMA_IMAGE_*` | De la versión, en `images.env` | La imagen exacta que ejecuta cada servicio, fijada por digest. Las actualizaciones los reescriben. |
| `CASAMA_ENGINE_VERSION`  | De la versión, en `images.env` | La versión del motor que ejecutas.                                                                          |
| `API_DRAIN_SECONDS`      | `30`                            | Cuánto tiempo deja una API que se está deteniendo para que terminen las solicitudes que está respondiendo antes de salir.                                                       |
| `CALL_HANDOVER_SECONDS`  | `600`                           | Cuando un despliegue inicia primero la nueva API y le pasa el relevo (SIGUSR2), cuánto tiempo sigue la anterior atendiendo las llamadas de voz y telefónicas.              |
| `WORKER_DRAIN_SECONDS`   | `45`                            | Cuánto tiempo deja un worker que se está deteniendo para que termine el paso en el que está cada bot; las ejecuciones continúan en el siguiente worker.                                      |
| `HTTP_BIND`              | `0.0.0.0`                       | La dirección en la que escuchan los puertos HTTP, HTTPS y de Pages de Caddy. `--behind-proxy` y `--local` configuran `127.0.0.1`; `--lan` configura `0.0.0.0`.                              |
| `TRUSTED_CLIENT_IP_HEADER` | (vacío: `X-Forwarded-For`)    | Un encabezado que tu borde de red configura con la dirección de quien llama, para los límites de frecuencia de las solicitudes sin sesión iniciada. Detrás de Cloudflare, `cf-connecting-ip`.      |
| `AUTH_RATE_LIMIT_HEADER` | (vacío: el predeterminado de Auth)         | Lo mismo para los límites de inicio de sesión por cliente de Supabase Auth. Detrás de Cloudflare, `cf-connecting-ip`.                                         |
| `CASAMA_CONTAINER_PREFIX` | `casama`                       | Prefijo de los nombres fijos de los contenedores y de los contenedores, redes y volúmenes de las computadoras de los bots. Cámbialo para ejecutar dos stacks en una misma máquina. |
| `PAIR_LINK_URL`          | `https://casama.ai/pair`        | La página que abre un código QR de inicio de sesión, que le pasa el código a la app. El código va después de `#`, así que la página nunca lo recibe.           |

**Pages en su propio dominio.** Las páginas web de los bots se sirven desde un origen aparte para que los scripts de una página nunca compartan origen con Casama. En un servidor público, dales su propio nombre:

```sh
CASAMA_PAGES_SITE=pages.casama.example.com
CASAMA_PAGES_URL=https://pages.casama.example.com
```

Apunta el DNS del nombre al servidor; Caddy obtiene su certificado automáticamente.

**Cambiar la dirección después de instalar.** Volver a ejecutar el instalador no cambia la dirección. Edita estos ajustes juntos y luego ejecuta `casama selfhost up`:

```sh
CASAMA_SITE=casama.example.com
CASAMA_PUBLIC_URL=https://casama.example.com
TURN_PUBLIC_HOST=casama.example.com
SIGNUP_HOOK_URI=http://host.docker.internal:8787/hooks/auth/before-user-created
SIGNUP_HOOK_ENABLED=true
```

### Detrás de otro proxy

Si un balanceador de carga u otro proxy inverso termina el TLS:

1. Configura `CASAMA_SITE=:80` para que Caddy sirva HTTP simple. `./install.sh --behind-proxy --domain <name>` lo hace por ti.
2. Mantén `CASAMA_PUBLIC_URL` en la dirección pública `https://`.
3. Dirige tu proxy al puerto HTTP de Caddy (`HTTP_PORT`), incluidas las actualizaciones a WebSocket.
4. Configura `HTTP_BIND=127.0.0.1` (el instalador lo hace con `--behind-proxy`). Los puertos publicados por Docker se saltan el firewall del host, así que `0.0.0.0` serviría HTTP simple a cualquiera que pueda llegar a la IP del servidor.
5. Mantén el puerto 3478 (UDP y TCP) accesible directamente para la vista en vivo, y configura `TURN_PUBLIC_HOST` (`--turn-host`) con un nombre que apunte al servidor solo por DNS, no a través del proxy HTTP. El contenido se queda dentro de coturn, así que el rango del relé 49160–49260 no necesita estar abierto.
6. Si el proxy es un túnel en la misma máquina (Cloudflare Tunnel, por ejemplo), cada solicitud llega a Caddy desde la propia dirección del túnel. Configura `TRUSTED_CLIENT_IP_HEADER` con el encabezado que lleva la dirección real (`cf-connecting-ip` para Cloudflare); si no, todos los clientes sin sesión iniciada comparten un mismo límite de frecuencia.

## Licencia

| Nombre | Predeterminado | Qué hace |
| --- | --- | --- |
| `CASAMA_SELFHOST_LICENSING` | `on` en el archivo compose de autoalojamiento | Activa las comprobaciones de licencia. |
| `CASAMA_INSTANCE_ID` | Generado | Un id aleatorio para este servidor. El instalador lo escribe una vez; consérvalo. Tu licencia está ligada a él. |
| `CASAMA_LICENSE_KEY` | (vacío) | Una clave de licencia. La app de escritorio escribe aquí tu clave personal. Una clave configurada después en la app o con `casama selfhost license` se guarda en la base de datos y tiene prioridad si es más reciente. |
| `CASAMA_LICENSE_SERVER` | `https://api.casama.ai` | Dónde renueva el servidor su licencia. |

Consulta [Licencias](/self-hosting/licenses).

## Secretos generados

El instalador los genera en la primera ejecución. No los edites en un servidor en funcionamiento salvo que la tabla diga que es seguro: varios están integrados en la base de datos o dependen unos de otros.

| Nombre                     | Qué es                                                                     | ¿Se puede cambiar?                                                        |
| ------------------------ | ------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| `POSTGRES_PASSWORD`      | Contraseña de Postgres y de los roles de servicio de Supabase                           | No. Postgres conserva la contraseña con la que arrancó la primera vez.              |
| `WORKER_DB_PASSWORD`     | Contraseña de `casama_worker`, el rol de base de datos con privilegios mínimos del worker       | Sí. El servicio `migrate` la vuelve a configurar en cada arranque.                |
| `AUTH_HOOK_SECRET`       | Secreto compartido del hook de registro (`v1,whsec_…`), en Auth y la API         | Sí, si lo cambias en ambos lugares y reinicias Auth y la API.      |
| `JWT_SECRET`             | Firma los tokens de Supabase                                                          | No. `ANON_KEY` y `SERVICE_ROLE_KEY` están firmados con él.               |
| `ANON_KEY`               | Clave anónima de Supabase (un JWT)                                                      | No                                                                     |
| `SERVICE_ROLE_KEY`       | Clave del rol de servicio de Supabase (un JWT)                                              | No                                                                     |
| `SECRET_KEY_BASE`        | El secreto de Supabase Realtime                                                     | No                                                                     |
| `REALTIME_ENC_KEY`       | La clave de cifrado de Supabase Realtime                                             | No                                                                     |
| `SAML_PRIVATE_KEY`       | La clave de firma SAML de Supabase Auth (RSA, PKCS#1, DER en base64)                     | No                                                                     |
| `SUPERVISOR_TOKEN`       | El token de la API y el worker para el supervisor (16 caracteres o más)                 | Sí, con un `casama selfhost up` completo                                   |
| `COMPUTER_TOKEN_SECRET`  | Deriva los tokens propios de cada computadora                                             | No. Las computadoras existentes dejarían de responder.                            |
| `EGRESS_CONTROL_TOKEN`   | El token del supervisor para la API de control del proxy de salida                      | Sí, con un `casama selfhost up` completo                                   |
| `INTERNAL_TOKEN`         | Secreto compartido para los endpoints internos de la API (32 caracteres o más)                | Sí, con un `casama selfhost up` completo                                   |
| `TURN_SECRET`            | El secreto compartido de coturn para las credenciales temporales de la vista en vivo (16 caracteres o más)   | Sí, con un `casama selfhost up` completo                                   |
| `SEARXNG_SECRET`         | El secreto propio de SearXNG (perfil de búsqueda)                                          | Sí, con un `casama selfhost up` completo                                   |
| `METRICS_TOKEN`          | Token de portador para `/metrics` (16 caracteres o más)                                   | Sí. Prometheus lo adopta cuando se reinicia.                           |
| `GRAFANA_ADMIN_PASSWORD` | La contraseña de `admin` de Grafana (perfil de monitoreo)                                | Solo antes del primer arranque de Grafana; después, cámbiala en Grafana.     |

El instalador también genera `CONTENT_ENCRYPTION_KEY`, salvo que uses AWS KMS. Consulta [Claves de cifrado](#encryption-keys): no se puede cambiar como las demás.

## Base de datos y autenticación

Compose los configura para la API y el worker a partir de los secretos generados. Configúralos tú solo en una instalación personalizada.

| Nombre                        | Predeterminado                       | Qué hace                                                                                                   |
| --------------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `MODE`                      | `api`                         | `api` o `worker`. La API y el worker usan la misma imagen.                                                     |
| `PORT`                      | `8787`                        | El puerto HTTP de la API.                                                                                          |
| `NODE_ENV`                  | `development`                 | Configura `production` en producción (Compose lo hace).                                                                |
| `DATABASE_URL`              | Obligatorio                      | URL de Postgres con acceso total, para la API.                                                                    |
| `WORKER_DATABASE_URL`       | Si no, usa `DATABASE_URL`  | La URL con privilegios mínimos del worker (`casama_worker`). Compose la arma a partir de `WORKER_DB_PASSWORD`.               |
| `SUPABASE_URL`              | Obligatorio                      | La dirección pública de Supabase. Compose usa `CASAMA_PUBLIC_URL`, ya que Caddy enruta `/auth/v1` y similares.        |
| `SUPABASE_ANON_KEY`         | Obligatorio                      | Clave anónima de Supabase. Las apps la obtienen del servidor.                                                            |
| `SUPABASE_JWT_SECRET`       | (vacío: se verifica con JWKS)     | El secreto HS256 de Supabase. Si no está configurado, los tokens se comprueban con el JWKS del proyecto.                           |
| `SUPABASE_SERVICE_ROLE_KEY` | (vacío)                       | Necesario para administrar el SSO con SAML y para los códigos de inicio de sesión (escanear para iniciar sesión).                                    |
| `SUPABASE_INTERNAL_URL`     | `SUPABASE_URL`                | Cómo llega el servidor a Supabase. Compose usa `http://kong:8000`, ya que la dirección pública puede no responder desde dentro del stack. |
| `PUBLIC_APP_URL`            | `http://localhost:3000`       | La dirección pública de la app. Siempre está permitida por CORS.                                                              |
| `PUBLIC_OPEN_URL`           | `PUBLIC_APP_URL`              | Dónde empiezan los enlaces de los correos, las invitaciones y los elementos compartidos, cuando una página debe pasarlos a la app instalada (D-326). Compose usa `CASAMA_OPEN_URL`. |
| `PUBLIC_API_URL`            | El origen de la solicitud          | La dirección pública de la API, que se usa en las redirecciones de OAuth, los webhooks de llamadas telefónicas y la vista en vivo.                          |
| `PAGES_URL`                 | `http://localhost:8790`       | Dirección pública de Pages. Compose la configura a partir de `CASAMA_PAGES_URL`.                                              |
| `PAGES_PORT`                | (sin configurar: Pages no se sirve)     | Puerto en el que el proceso de la API sirve Pages. Compose usa `8790` dentro del stack.                                    |
| `API_INTERNAL_URL`          | `http://127.0.0.1:$PORT`      | Cómo llega el worker a los endpoints internos de la API.                                                           |
| `INTERNAL_TOKEN`            | Derivado de `DATABASE_URL`   | Secreto compartido para los endpoints internos. Configura siempre un valor aleatorio; el servidor avisa en producción si no lo tiene.  |
| `SERVER_ALARM_TOKEN`        | (sin configurar: ruta desactivada)            | Token de portador para `POST /hooks/server-alarm`: el propio script de monitoreo de un host lo usa para lanzar una alerta al propietario.      |
| `SUPERVISOR_URL`            | (sin configurar: sin computadoras)         | La dirección del supervisor del sandbox. Compose usa `http://casama-selfhost-supervisor:8788`.                               |
| `SUPERVISOR_TOKEN`          | (sin configurar)                       | Token para el supervisor.                                                                                      |

## PDF de páginas

**Exportar PDF** en una página la imprime con Chromium sin interfaz. Chromium no puede mantener su propio sandbox dentro de un contenedor normal, así que se ejecuta en un contenedor propio (Gotenberg, unos 500 MB) que no guarda secretos y está en una red privada donde solo está la API: sin internet ni base de datos. Las páginas se imprimen a partir de lo que envía la API; las URL externas y otros archivos están bloqueados.

1. Añade `pdf` a `COMPOSE_PROFILES` en `.env` (o pasa `--profile pdf`).
2. Configura `PDF_RENDERER_URL=http://pdf:3000` en el mismo archivo.
3. Ejecuta `docker compose --env-file .env --env-file images.env up -d`.

| Nombre               | Predeterminado                 | Qué hace                                          |
| ------------------ | ----------------------- | ----------------------------------------------------- |
| `PDF_RENDERER_URL` | (vacío: exportar a PDF desactivado) | La dirección del contenedor auxiliar de PDF. Compose: `http://pdf:3000`. |

### Los PDF y archivos de Word que crean los bots

Los bots crean archivos PDF y de Word a partir de texto en el propio worker, sin contenedor auxiliar ni computadora. La imagen del servidor incluye Noto Sans CJK para chino, japonés y coreano, así que no hay nada que configurar. Si ejecutas el worker fuera de la imagen, instala Noto Sans CJK (`NotoSansCJK-Regular.ttc` y `NotoSansCJK-Bold.ttc`) y apunta `CJK_FONT_DIR` a su carpeta. Sin ellas, los PDF en esos idiomas se rechazan con un mensaje claro; todo lo demás sigue funcionando.

| Nombre           | Predeterminado                          | Qué hace                                    |
| -------------- | -------------------------------- | ----------------------------------------------- |
| `CJK_FONT_DIR` | `/usr/share/fonts/opentype/noto` | Carpeta con las colecciones de Noto Sans CJK.      |

## Enlaces de invitación

Los enlaces de invitación son `<PUBLIC_APP_URL>/join/<token>`. Con la app web en marcha, muestra la invitación; sin ella, Caddy envía `/join/*` a una pequeña página de la API con **Abrir en Casama**. Para que los enlaces abran directamente las apps instaladas, publica los archivos de enlaces de la app:

| Nombre                  | Predeterminado            | Qué hace                                                                                     |
| --------------------- | ------------------ | ------------------------------------------------------------------------------------------------ |
| `APPLE_APP_IDS`       | (vacío: sin archivo)   | Ids de la app de iOS (`TEAMID.ai.casama.app`, separados por comas) para `/.well-known/apple-app-site-association`. |
| `ANDROID_APP_PACKAGE` | `ai.casama.app`   | Paquete de Android para `/.well-known/assetlinks.json`.                                              |
| `ANDROID_CERT_SHA256` | (vacío: sin archivo)   | Huellas SHA-256 de los certificados de firma de Android, separadas por comas.                       |
| `APP_STORE_URL`       | (vacío)            | Página de App Store enlazada desde la página de invitación.                                                      |
| `PLAY_STORE_URL`      | (vacío)            | Página de Google Play enlazada desde la página de invitación.                                                    |

Las apps solo reclaman enlaces de un dominio integrado en ellas, así que en tu propio dominio los enlaces abren la página de invitación, cuyo botón **Abrir en Casama** abre la app y la dirige a tu servidor.

## Correo electrónico

Supabase Auth envía los enlaces de inicio de sesión, las confirmaciones y los restablecimientos de contraseña por SMTP. Casama envía las invitaciones por el mismo servidor SMTP, o por Resend cuando `RESEND_API_KEY` está configurado. El correo es opcional: sin él, las personas inician sesión con contraseña y las invitaciones devuelven un código para compartir.

| Nombre                | Predeterminado                        | Qué hace                                                                                          |
| ------------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `SMTP_HOST`         | (vacío: Auth no envía correos)   | Tu servidor SMTP.                                                                                     |
| `SMTP_PORT`         | `587`                          | Puerto SMTP. `465` usa TLS desde el principio; los demás puertos necesitan STARTTLS.                                  |
| `SMTP_USER`         | (vacío)                        | Nombre de usuario de SMTP.                                                                                       |
| `SMTP_PASS`         | (vacío)                        | Contraseña de SMTP.                                                                                        |
| `SMTP_ADMIN_EMAIL`  | (vacío)                        | La dirección desde la que llegan los correos de Auth.                                                                    |
| `EMAIL_AUTOCONFIRM` | `true`                         | Confirma las cuentas nuevas sin correo. Configura `false` cuando SMTP funcione.                                   |
| `RESEND_API_KEY`    | (vacío)                        | Clave de Resend para los correos de invitación, que se usa en lugar de SMTP. Sin ninguno de los dos, una invitación devuelve un código para compartir.  |
| `EMAIL_FROM`        | `Casama <no-reply@localhost>`  | Remitente de los correos propios de Casama.                                                                       |
| `EMAIL_BACKUP_RESEND_API_KEY` | (vacío)              | Clave de Resend que usan como respaldo los correos propios de Casama cuando falla el servidor SMTP o `RESEND_API_KEY`. Los correos de Auth no tienen respaldo. |
| `EMAIL_BACKUP_FROM` | `EMAIL_FROM`                   | Remitente del respaldo. Su dominio debe estar verificado en Resend.                                         |
| `AUTH_SITE_URL`     | `CASAMA_PUBLIC_URL`            | Adónde llevan los enlaces de los correos de Auth cuando la app no pidió un lugar. Configúralo con la dirección de tu app web.  |
| `EMAIL_TEMPLATE_*`  | Las plantillas con la marca de Casama     | URL de las plantillas de correo de Auth (`_MAGIC_LINK`, `_CONFIRMATION`, `_INVITE`, `_RECOVERY`, `_EMAIL_CHANGE`, `_REAUTHENTICATION`). Reemplaza una para usar la tuya. |

Los enlaces de los correos de Auth van a `<CASAMA_PUBLIC_URL>/auth/v1/verify`, que Caddy envía a Auth.

Para activar la confirmación por correo y los enlaces de inicio de sesión:

```sh
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=casama@example.com
SMTP_PASS=your-smtp-password
SMTP_ADMIN_EMAIL=casama@example.com
EMAIL_AUTOCONFIRM=false
```

## Registros y listas de permitidos

| Nombre                     | Predeterminado                          | Qué hace                                                                                                                             |
| ------------------------ | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `INSTANCE_ADMIN_EMAILS`  | (vacío: la primera cuenta)       | Correos de los propietarios de la instancia, separados por comas, que tienen acceso a la consola de administración.                                                                    |
| `DISABLE_SIGNUP`         | `false`                          | `true` desactiva los registros nuevos en Supabase Auth.                                                                                          |
| `SIGNUP_ALLOWED_EMAILS`  | (vacío: cualquiera)                  | Solo estos correos o dominios pueden registrarse, separados por comas: `ana@example.com,@example.org` (`example.org` también sirve para un dominio).       |
| `SIGNUP_HOOK_ENABLED`    | `false` (el instalador configura `true`) | `true` hace que Supabase Auth llame al hook de registro de Casama. Es necesario para la lista de permitidos y reserva los puestos de la licencia al registrarse. |
| `SIGNUP_WAITLIST`        | `auto`                           | La lista de espera y el filtro de invitaciones de Casama Cloud. `auto` significa solo donde la facturación está activada, que es Casama Cloud. Un servidor autoalojado no lo toca y no cambia nada. Tus propios interruptores son `SIGNUP_ALLOWED_EMAILS`, `SIGNUP_INVITED_ONLY` y `DISABLE_SIGNUP`. |
| `WAITLIST_URL`           | `https://casama.ai/waitlist`     | Adónde envían las apps y los rechazos de registro a las personas para unirse a la lista de espera o escribir un código. Solo se usa donde existe la lista de espera.               |
| `OPENROUTER_DAILY_CAP_USD` | `50`                           | El tope de gasto diario configurado en la clave de OpenRouter de Casama Cloud, reflejado aquí. El lote diario de la lista de espera se salta un día después de uno que pasó del 60% de ese tope. Solo se usa donde existe la lista de espera. |
| `AUTH_HOOK_SECRET`       | (vacío)                          | El secreto de firma del hook, `v1,whsec_<base64>`. Lo comparten Auth y la API.                                                              |
| `SIGNUP_HOOK_URI`        | Lo configura el instalador             | Dónde llama Auth al hook: `http://host.docker.internal:8787/hooks/auth/before-user-created`, la API en la red privada `signup-hook` de Docker, en todas las instalaciones (los servidores anteriores a esa red usaban `https://<domain>/hooks/auth/before-user-created`; `selfhost update` los cambia). |
| `ADDITIONAL_REDIRECT_URLS` | `casama://app/login-callback,http://127.0.0.1:*/auth/callback` | URL de redirección que Supabase Auth acepta después de iniciar sesión, separadas por comas. Mantén el valor predeterminado para las apps: iPhone, Mac y Android vuelven por `casama://`, y Windows y Linux por un listener en `127.0.0.1`. |
| `SAML_ENABLED`           | `true`                           | SSO con SAML en Supabase Auth. Los espacios de trabajo registran su proveedor de identidad a través de la API (necesita una licencia de empresa que lo incluya).                    |
| `ABUSE_CONTROLS`         | `auto` (desactivado en autoalojamiento)    | `auto`, `on` u `off`. Pruebas al registrarse, correo verificado antes de que arranquen las computadoras y suspensión por abuso de salida. Pensado para Casama Cloud.    |
| `EGRESS_ABUSE`           | `off`                            | `on` hace que el proxy de salida rechace el tráfico de correo y de minería de criptomonedas de las computadoras y lo informe.                                          |

Para limitar los registros a tu equipo:

1. Genera un secreto:

   ```sh
   echo "v1,whsec_$(openssl rand -base64 32)"
   ```

2. Añade a `.env`:

   ```sh
   SIGNUP_ALLOWED_EMAILS=@example.com,ana@example.org
   SIGNUP_HOOK_ENABLED=true
   AUTH_HOOK_SECRET=v1,whsec_...
   ```

3. Ejecuta `casama selfhost up`.

La lista de permitidos se aplica a todos los métodos de inicio de sesión, incluidos Google y Apple. Las demás personas ven “limited to approved email addresses”. Una lista de permitidos sin secreto del hook rechaza todos los registros en lugar de permitir a todo el mundo.

::: warning
`SIGNUP_HOOK_URI` debe estar vacío, ser una dirección `https://` o la dirección `http://host.docker.internal:8787/…` del instalador. Cualquier otra dirección `http://` simple impide que Supabase Auth arranque, incluso con el hook desactivado.
:::

## Inicio de sesión con Apple y Google

La pantalla de inicio de sesión ofrece **Continuar con Apple** y **Continuar con Google**. Un servidor nuevo tiene ambos desactivados, así que las personas inician sesión con correo hasta que configures estos ajustes. Son las cuentas que las personas usan para entrar en Casama. Un cliente de Google para Gmail, Calendar y Drive es otra configuración distinta, en [Integraciones](#integrations) más abajo.

| Nombre                     | Predeterminado | Qué hace                                                                                                                                                          |
| ------------------------ | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `APPLE_AUTH_ENABLED`     | `false` | `true` activa Continuar con Apple.                                                                                                                                  |
| `APPLE_AUTH_CLIENT_IDS`  | (vacío) | Separados por comas. Primero el Services ID y luego el id de la app `ai.casama.app`. El primero es para el flujo en el navegador. El id de la app es para la hoja del sistema en iPhone y Mac.           |
| `APPLE_AUTH_SECRET`      | (vacío) | El secreto de cliente de Apple, un token firmado. Caduca en un máximo de seis meses. Crea uno nuevo con la misma clave antes de que caduque o el inicio de sesión en el navegador empezará a fallar.             |
| `GOOGLE_AUTH_ENABLED`    | `false` | `true` activa Continuar con Google.                                                                                                                                 |
| `GOOGLE_AUTH_CLIENT_ID`  | (vacío) | El id del cliente web de Google Cloud. Para que tu propia compilación de la app use la hoja de inicio de sesión de Google en iPhone y Mac, añade su id de cliente de iOS después de una coma.           |
| `GOOGLE_AUTH_SECRET`     | (vacío) | El secreto de ese cliente.                                                                                                                                                 |

Apple y Google devuelven a las personas a `https://<your domain>/auth/v1/callback`. Registra exactamente esa dirección. En Apple es la URL de retorno del Services ID. En Google es un URI de redirección autorizado del cliente web. Si Apple y Google llegan a Auth con otro nombre distinto de `CASAMA_PUBLIC_URL`, configura esa dirección completa en `AUTH_CALLBACK_URL`.

1. En la cuenta de Apple Developer, activa Sign in with Apple para el id de la app `ai.casama.app`. Crea un Services ID y una clave. Pon el Services ID primero en `APPLE_AUTH_CLIENT_IDS` y luego `ai.casama.app`.
2. En Google Cloud, crea un cliente OAuth web (no un cliente de iOS ni de Android) y copia su id y su secreto.
3. Añade los valores a `.env` y ejecuta `casama selfhost up`.

Apple pide a las apps con Sign in with Apple que revoquen los tokens de Apple de una persona cuando elimina su cuenta. Dale al servidor la misma clave de Sign in with Apple y lo hará: la app le pasa lo que Apple devolvió al iniciar sesión, y al eliminar la cuenta se revoca con Apple.

| Nombre                       | Predeterminado                | Qué hace                                                    |
| -------------------------- | ---------------------- | --------------------------------------------------------------- |
| `APPLE_SIGNIN_KEY_P8`      | (vacío)                | La clave de Sign in with Apple: el contenido del archivo `.p8`, o una ruta. |
| `APPLE_SIGNIN_KEY_ID`      | (vacío)                | El id de la clave.                                                   |
| `APPLE_SIGNIN_TEAM_ID`     | (vacío)                | El id de tu equipo de Apple.                                             |
| `APPLE_SIGNIN_APP_ID`      | `ai.casama.app`        | El id de la app con el que inicia sesión la hoja del sistema.                      |
| `APPLE_SIGNIN_SERVICES_ID` | `ai.casama.app.signin` | El Services ID que usa el inicio de sesión en el navegador.                       |

## Llaves de acceso

Las personas pueden iniciar sesión con una llave de acceso (Face ID, una huella o el bloqueo de pantalla) después de añadir una en Ajustes → Llaves de acceso. En tu propio servidor esto funciona en el navegador, con tu dominio. Las apps de App Store y Google Play están ligadas a `casama.ai`, así que ocultan las llaves de acceso cuando se conectan a otro servidor.

| Nombre                 | Predeterminado               | Qué hace                                                                            |
| -------------------- | --------------------- | --------------------------------------------------------------------------------------- |
| `PASSKEYS_ENABLED`   | `false`               | `true` activa las llaves de acceso.                                                               |
| `PASSKEY_RP_ID`      | (vacío)               | Tu dominio sin `https://`, por ejemplo `casama.example.com`. Obligatorio si está activado.     |
| `PASSKEY_RP_ORIGINS` | `CASAMA_PUBLIC_URL`   | Direcciones desde las que se sirve la app web, separadas por comas, si hay más aparte de la dirección pública. |

Una llave de acceso pertenece a su dominio. Si cambias `PASSKEY_RP_ID` más adelante, todo el mundo tendrá que volver a añadir la suya.

iPhone y Mac usan la hoja del sistema de Apple, así que necesitan `ai.casama.app` en la lista de ids de cliente. Android, Windows, Linux y la web abren el navegador, y para eso sirve el secreto. Mantén `casama://app/login-callback` (Android) y `http://127.0.0.1:*/auth/callback` (Windows y Linux) en `ADDITIONAL_REDIRECT_URLS`. Si la app web se sirve desde otra dirección, añádela también.

## Modelos y AI Gateway

Las personas añaden sus propias claves de modelos en la app (Ajustes → Claves de modelos) o con `casama credential add`. Funciona cualquier endpoint compatible con OpenAI, incluido un Ollama local. Estos ajustes cambian los valores predeterminados de todo el servidor.

| Nombre                        | Predeterminado            | Qué hace                                                                                                                     |
| --------------------------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `DEFAULT_MODEL_OPENROUTER`  | `deepseek/deepseek-v4.1-flash-1017` | Modelo predeterminado para los bots nuevos en OpenRouter.                                                                                        |
| `DEFAULT_MODEL_OPENAI`      | `gpt-6-luna`       | Modelo predeterminado para los bots nuevos en OpenAI.                                                                                            |
| `DEFAULT_REASONING_EFFORT`  | `medium`           | `none`, `low`, `medium`, `high`, `xhigh` o `max`.                                                                               |
| `LAZY_TOOLS_THRESHOLD`      | `30`               | Los bots con más herramientas que esta cantidad cargan el resto cuando las necesitan. `0` lo desactiva.                                                       |
| `CHATGPT_SIGN_IN`           | `auto` (activado)        | `auto`, `on` u `off`. Permite que las personas usen su plan de ChatGPT en lugar de una clave de API. Cada plan solo sirve a su propietario. `auto` está activado salvo que la facturación esté activada. Consulta [Conectar un plan de ChatGPT](/guide/bots#connect-a-chatgpt-plan). |
| `RUN_CONCURRENCY`           | `20`               | Cuántas ejecuciones procesa un worker a la vez. Consulta [Escalado](/self-hosting/operations#scaling).                                    |
| `RUN_WORKSPACE_CONCURRENCY` | `5`               | Cuántas de esas ejecuciones puede tener en marcha a la vez un espacio de trabajo; sus demás ejecuciones esperan su turno. `0` desactiva el límite. |
| `AI_GATEWAY_URL`            | (vacío)            | Envía las llamadas a los modelos a través de Cloudflare AI Gateway: `https://gateway.ai.cloudflare.com/v1/<account>/<gateway>`.                     |
| `AI_GATEWAY_TOKEN`          | (vacío)            | Token para un gateway con autenticación, enviado como `cf-aig-authorization`.                                                              |
| `GOOGLE_AI_API_KEY`         | (vacío)            | Una clave de IA de Google para todo el servidor: la usan las llamadas en vivo de los espacios de trabajo que no tienen su propia clave de Gemini u OpenAI. Esas llamadas se las pagas tú a Google. |
| `LIVE_CALL_RELAY`           | `on`               | `on` u `off`. Con la facturación activada, las llamadas en vivo pagadas con créditos pasan por la API (`PUBLIC_API_URL`), que cobra lo que informa Gemini en lugar de lo que informa la app. Sin facturación, o con `off`, la app habla directamente con Gemini. |

Con `AI_GATEWAY_URL` configurado, las llamadas de las claves de OpenAI, Anthropic, Google, xAI y OpenRouter pasan por el gateway, para caché, registros y límites de frecuencia. Una credencial con su propia URL base la conserva.

**Modelos locales.** Para usar Ollama ejecutándose en el servidor, permite que el servidor llegue a él con [`OUTBOUND_ALLOW_CIDRS`](#network-and-egress) y luego añádelo como credencial compatible con OpenAI con la dirección a la que puede llegar el contenedor del worker. En Docker Desktop es `host.docker.internal`:

```sh
casama credential add --provider openai_compatible --base-url http://host.docker.internal:11434/v1
```

En Linux, usa la dirección de red local del host (por ejemplo `http://192.168.1.20:11434/v1`).

Añade `--embedding-model embeddinggemma` (después de `ollama pull embeddinggemma`) para que la búsqueda en la memoria también se ejecute en local, y `--vision-model <name>` para un modelo que lee imágenes pero no se reconoce por su nombre. [Modelos locales](/guide/bots#local-models) tiene los detalles.

## Almacenamiento de objetos

Las carpetas personales de las computadoras se archivan en el almacenamiento de objetos cuando se suspenden, y los puntos de control también se guardan ahí. De forma predeterminada, el supervisor los guarda en el volumen de Docker `objects`, que no necesita nada más en un solo host.

Para un almacenamiento compatible con S3 (SeaweedFS del perfil `s3`, Cloudflare R2, AWS S3 y otros), el supervisor lee estos ajustes:

| Nombre                    | Predeterminado                | Qué hace                                                         |
| ----------------------- | ---------------------- | -------------------------------------------------------------------- |
| `OBJECT_STORE`          | (sistema de archivos)           | `s3` para usar un almacenamiento compatible con S3.                                   |
| `OBJECT_STORE_DIR`      | `/data/objects`        | Carpeta del almacén en el sistema de archivos.                                     |
| `S3_BUCKET`             | Obligatorio con `s3`     | Nombre del bucket.                                                         |
| `S3_ENDPOINT`           | (AWS)                  | Endpoint, por ejemplo `http://casama-s3:8333` o `https://<account>.r2.cloudflarestorage.com`. |
| `S3_REGION`             | (vacío)                | Región, por ejemplo `auto` para R2.                                   |
| `S3_ACCESS_KEY_ID`      | (vacío)                | Clave de acceso. El perfil `s3` también crea con ella el usuario de SeaweedFS.  |
| `S3_SECRET_ACCESS_KEY`  | (vacío)                | Clave secreta.                                                          |
| `S3_PREFIX`             | (vacío)                | Prefijo de las claves dentro del bucket.                                        |
| `S3_CREATE_BUCKET`      | (desactivado)                  | `true` crea el bucket al arrancar.                                  |

::: warning El archivo compose incluido no se los pasa al supervisor
Solo `S3_ACCESS_KEY_ID` y `S3_SECRET_ACCESS_KEY` llegan al servicio `s3`. Para pasar el supervisor a S3, añade los ajustes al `environment:` del servicio `supervisor` en el archivo compose, como se muestra en [Ajustes avanzados](#advanced-settings). Cambiar de almacén no mueve los archivos existentes, así que hazlo antes de que las computadoras se hayan suspendido, o copia tú el contenido del volumen `objects` al bucket.
:::

Con SeaweedFS en el mismo host:

```sh
# .env
S3_ACCESS_KEY_ID=casama
S3_SECRET_ACCESS_KEY=a-long-random-secret
```

```yaml
# the compose file, under services.supervisor.environment
OBJECT_STORE: s3
S3_ENDPOINT: http://casama-s3:8333
S3_BUCKET: casama
S3_CREATE_BUCKET: "true"
S3_ACCESS_KEY_ID: ${S3_ACCESS_KEY_ID:-}
S3_SECRET_ACCESS_KEY: ${S3_SECRET_ACCESS_KEY:-}
```

Luego inícialo con el perfil:

```sh
docker compose --env-file .env --env-file images.env --profile s3 up -d
```

`casama selfhost backup` solo archiva el volumen `objects`. Con S3, haz la copia de seguridad del bucket con las herramientas de tu proveedor de almacenamiento.

### Los archivos de la Biblioteca

La API y el worker tienen un segundo almacén: los archivos que los bots entregan en sus respuestas, que la Biblioteca guarda con sus versiones, y las imágenes, videos y sonidos de los chats. De forma predeterminada es el volumen de Docker `library`, montado en `/data/library`. Para guardarlo en un almacenamiento compatible con S3, configura estos ajustes en `.env`; Compose se los pasa a la API y al worker:

| Nombre                            | Predeterminado         | Qué hace                                       |
| ------------------------------- | --------------- | -------------------------------------------------- |
| `LIBRARY_OBJECT_STORE`          | (sistema de archivos)    | `s3` para usar un almacenamiento compatible con S3.                 |
| `LIBRARY_OBJECT_DIR`            | `/data/library` | Carpeta del almacén en el sistema de archivos.                   |
| `LIBRARY_S3_BUCKET`             | Obligatorio con `s3` | Nombre del bucket.                                    |
| `LIBRARY_S3_ENDPOINT`           | (AWS)           | Endpoint, por ejemplo una dirección de R2.               |
| `LIBRARY_S3_REGION`             | `auto`          | Región.                                            |
| `LIBRARY_S3_ACCESS_KEY_ID`      | (vacío)         | Clave de acceso.                                        |
| `LIBRARY_S3_SECRET_ACCESS_KEY`  | (vacío)         | Clave secreta.                                        |
| `LIBRARY_S3_PREFIX`             | `library/`      | Prefijo de las claves dentro del bucket.                      |

El contenedor programado `backup` incluye el volumen `library` (`library.tar.gz`). `casama selfhost backup` no lo incluye; consulta [Haz una copia de seguridad de tu servidor](/self-hosting/operations#back-up-your-server).

## Computadoras y sandbox

Estos van al supervisor. Los proveedores alojados y sus ajustes están en [Proveedores de computadoras](/self-hosting/computers).

| Nombre                 | Predeterminado                 | Qué hace                                                                                                         |
| -------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `COMPUTER_MEMORY_MB` | `2048`                  | Memoria para cada computadora nueva, en MB. El swap tiene el mismo tope. La API también cuenta con esta cantidad para una computadora sin tamaño registrado. |
| `COMPUTER_HOST_MEMORY_GB` | Lo configura el instalador | Memoria que pueden usar entre todas las computadoras alojadas, en GB. Un arranque que la supere espera con `capacity_full`. El instalador configura la memoria de la máquina menos 4 GB (como mínimo 2). `0` significa sin límite. Consulta [Capacidad del servidor](/self-hosting/operations#server-capacity). |
| `WARM_POOL_SIZE`     | `0` (desactivado)               | Cuántas computadoras sin escritorio ya iniciadas se mantienen a la espera, para que una computadora nueva arranque al instante. Solo con el proveedor Docker.         |
| `SANDBOX_RUNTIME`    | Lo configura el instalador    | El runtime de Docker para las computadoras: `runsc` para gVisor, o vacío para el predeterminado de Docker.                                 |

## Red y salida

| Nombre                    | Predeterminado           | Qué hace                                                                                                                                   |
| ----------------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| `OUTBOUND_ALLOW_CIDRS`  | (vacío)           | Redes privadas a las que pueden llamar la API y el worker, en CIDR separados por comas, por ejemplo `192.168.1.0/24`. Si no, todo lo privado está bloqueado.     |
| `TURN_PUBLIC_HOST`      | Lo configura el instalador | El nombre de host que usan los espectadores para llegar al relé TURN. El dominio, `localhost` para `--local` o la dirección de la red local para `--lan`.                                                 |
| `TURN_HOST_PORT`        | `3478`            | Puerto del host en el que se publica el relé TURN, y el puerto que reciben los espectadores. “Ejecutar Casama en esta computadora” lo cambia cuando el 3478 está ocupado.              |
| `TURN_BIND`             | `0.0.0.0`         | La dirección en la que escucha el puerto TURN. `--local` configura `127.0.0.1`; `--lan` configura `0.0.0.0`.                                                                            |

`OUTBOUND_ALLOW_CIDRS` cubre las llamadas que hace el servidor para los bots y las personas: endpoints de modelos como Ollama, administradores de contraseñas como Vaultwarden, conexiones, servidores MCP y backends de memoria. No cambia a qué pueden llegar las computadoras. El proxy de salida siempre bloquea para las computadoras las direcciones privadas, de loopback, link-local (metadatos de la nube), CGNAT, multicast y reservadas.

## Llamadas de voz y telefónicas

Las llamadas de los bots a otros números a través de la propia cuenta de Twilio de un espacio de trabajo ya están hechas, pero por ahora están desactivadas. Para probarlas, configura `PHONE_CALLS=true` en el servidor (los bots reciben la herramienta `voice.call`) y compila la app con `--dart-define=PHONE_CALLS=true` (los administradores ven **Ajustes del espacio de trabajo** → **Llamadas telefónicas**). Necesita una dirección `https://` pública, porque Twilio vuelve a llamar a `PUBLIC_API_URL` (Compose lo configura con `CASAMA_PUBLIC_URL`).

Para hacer sonar los iPhone con llamadas a través de PushKit, y para actualizar los widgets de iPhone y Mac en cuanto algo cambia, el servidor necesita una clave de token de APNs para el bundle de la app:

| Nombre            | Predeterminado   | Qué hace                                       |
| --------------- | --------- | -------------------------------------------------- |
| `APNS_KEY_P8`   | (vacío)   | La clave de token de APNs: el contenido del archivo `.p8`.     |
| `APNS_KEY_ID`   | (vacío)   | El id de la clave.                                      |
| `APNS_TEAM_ID`  | (vacío)   | El id de tu equipo de Apple.                                |
| `APNS_VOIP_TOPIC` | `ai.casama.app.voip` | El tema de push VoIP de la app.              |
| `APNS_TOPIC_APP` | `ai.casama.app` | El bundle id de la app. Los push de los widgets van a `<bundle id>.push-type.widgets`. |

Sin una clave, un servidor vinculado a Casama Cloud envía los push de actualización de widgets a través del relé de Casama Cloud, igual que sus demás notificaciones. El push solo dice que algo cambió: después el widget obtiene de tu servidor lo que muestra. Sin vincular y sin clave, los widgets de iPhone y Mac se siguen actualizando según su propio horario; los widgets de Android se actualizan a través de `FCM_SERVICE_ACCOUNT`.

Las apps de reloj (Apple Watch y Wear OS) llegan a tu servidor con una clave propia e inician sesión a través de la app del teléfono, ya que un reloj no puede saber la dirección de tu servidor. Sus push pasan por el mismo relé. Consulta [Casama en Apple Watch](/guide/apple-watch).

## Notificaciones push

| Nombre                   | Predeterminado   | Qué hace                                                                                                      |
| ---------------------- | --------- | ----------------------------------------------------------------------------------------------------------------- |
| `FCM_SERVICE_ACCOUNT`  | (vacío)   | Un JSON de cuenta de servicio de Firebase, en una sola línea, del proyecto de Firebase con el que se compilan las apps. Sin configurar: sin push. |
| `FCM_SENDER_ID`        | (vacío)   | El número de ese proyecto de Firebase (su sender id). Casama para Chrome se registra para los push con él; si no está configurado, la extensión comprueba cada minuto mientras Chrome está abierto. |

Los push solo llegan a las apps compiladas con el mismo proyecto de Firebase que la cuenta de servicio. Sin push, el buzón de la app sigue mostrando todas las notificaciones.

Las apps de App Store y Google Play se compilan con el proyecto de Firebase de Casama, así que tu propia clave no puede llegar a ellas. En su lugar, vincula el servidor a Casama Cloud y, mientras `FCM_SERVICE_ACCOUNT` esté vacío, sus notificaciones y tonos de llamada pasan por ahí, gratis: `casama selfhost remote on` para un servidor en tu propia computadora, o `casama selfhost remote link` para uno con su propio dominio. Con **Notificaciones privadas** activado, no llevan texto. Consulta [Usa tu servidor en tu teléfono](/self-hosting/remote-access#notifications).

## Integraciones

| Nombre                          | Predeterminado   | Qué hace                                                                                                                                                   |
| ----------------------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GOOGLE_OAUTH_CLIENT_ID`      | (vacío)   | Tu cliente OAuth de Google, para las conexiones de Gmail, Calendar y Drive.                                                                                            |
| `GOOGLE_OAUTH_CLIENT_SECRET`  | (vacío)   | Su secreto.                                                                                                                                                     |
| `ZOHO_OAUTH_CLIENT_ID`        | (vacío)   | Tu cliente OAuth de Zoho, para la app de Zoho con un solo inicio de sesión (Mail, CRM, Desk, Books). Consulta [Conexiones](/guide/connections#zoho).                          |
| `ZOHO_OAUTH_CLIENT_SECRET`    | (vacío)   | Su secreto.                                                                                                                                                     |
| `MCP_OAUTH_CLIENTS`           | (vacío)   | Clientes OAuth para las apps que no admiten el registro automático, en JSON por id de app: `{"slack":{"client_id":"...","client_secret":"..."}}`.                     |
| `COMPOSIO_API_KEY`            | (vacío)   | Una clave de Composio para todo el servidor. Las apps cuyo propio inicio de sesión necesita un cliente que el servidor no tiene (GitHub, Slack, Asana, las apps de Google sin un cliente de Google, y otras) ofrecen entonces **Iniciar sesión con Composio**. La pestaña Servicios de la consola de administración puede volver a las cuentas propias de las personas. |
| `OAUTH_REDIRECT_URL`          | `<PUBLIC_API_URL>/oauth/callback` | Adónde envían los proveedores a las personas después de iniciar sesión en una app. Cámbialo solo si los proveedores deben usar otra dirección.                                 |
| `SEARXNG_URL`                 | (vacío)   | Una instancia de SearXNG para la búsqueda web en los espacios de trabajo sin su propia clave de búsqueda (Brave Search, Tavily, Parallel o Serper). Gratis: `./install.sh --search` ejecuta una (`http://searxng:8080`). Sus ajustes deben permitir resultados en JSON. Siempre se prueba en último lugar. |
| `SEARCH_PROVIDER_ORDER`       | `parallel,serper,searxng` | La búsqueda web propia del servidor para los espacios de trabajo sin clave, en el orden en que se prueba; si una falla o no encuentra nada, responde la siguiente. Nombres: `parallel`, `serper`, `deepseek`, `searxng`. Un proveedor sin su clave se omite. Las respuestas se guardan 6 horas por espacio de trabajo. |
| `PARALLEL_API_KEY`            | (vacío)   | La clave de búsqueda de [Parallel](https://parallel.ai) del servidor ($1 por cada 1,000 búsquedas). Paga el servidor; el uso muestra el costo de cada búsqueda. |
| `SERPER_API_KEY`              | (vacío)   | La clave de [Serper](https://serper.dev) del servidor, con resultados de Google ($1 por cada 1,000 búsquedas). |
| `DEEPSEEK_SEARCH_API_KEY`     | (vacío)   | Una clave de API de DeepSeek para la Search API de DeepSeek ($0.75 por cada 1,000). Solo se usa cuando `deepseek` está en `SEARCH_PROVIDER_ORDER`: entonces las búsquedas van a los servidores de DeepSeek en China. |
| `UNSPLASH_ACCESS_KEY`         | (vacío)   | Búsqueda de fotos de fondo de pantalla en Apariencia. Sin ella, la app ofrece sus propios patrones y fotos.                                                                   |
| `GALLERY_URL`                 | `https://gallery.casama.ai` | La galería abierta de temas, esquemas de color, fondos de pantalla, habilidades, apps, bots de inicio, ideas de rutinas y plugins revisados. Configúralo en `off` para desactivarla; un fork puede apuntar aquí a otro lugar. Cuando no se puede conectar, se mantienen los estilos, habilidades, apps y bots integrados. |
| `GITHUB_API_TOKEN`            | (vacío)                     | Un token de GitHub para obtener plugins, paquetes y habilidades de GitHub. Sin él, GitHub le permite al servidor 60 llamadas a la API por hora (Casama lee los archivos públicos de raw.githubusercontent.com, así que una descarga son pocas llamadas); con él, 5,000. Basta con un token detallado con acceso a repositorios públicos (solo lectura). El secreto `GITHUB_TOKEN` propio de un espacio de trabajo sigue abriendo sus repositorios privados. |
| `TELEGRAM_HOSTED_BOT_TOKEN`   | (vacío)                     | Token de bot de @BotFather para un bot de Telegram compartido en todo el servidor (conexión y registro desde Telegram con un toque). Consulta [Apps de chat](/guide/chat-apps#casama-s-telegram-bot). |
| `TELEGRAM_HOSTED_WEBHOOK_SECRET` | (vacío)                  | Secreto aleatorio (16 caracteres o más) que verifica las llamadas al webhook de Telegram para el bot alojado. |
| `DISCORD_CLIENT_ID`, `DISCORD_CLIENT_SECRET`, `DISCORD_PUBLIC_KEY`, `DISCORD_BOT_TOKEN` | (vacío) | Una app de Discord compartida en todo el servidor: las personas inician sesión con Discord una vez y luego le escriben al bot por mensaje directo o usan `/ask`. Se configura en la API y en el worker; el worker mantiene una conexión con el Gateway. Consulta [Apps de chat](/guide/chat-apps#casama-s-discord-bot) e `infra/discord/`. |
| `DISCORD_SERVER_INVITE_URL` | (vacío)                  | Una invitación a tu servidor de Discord, que se ofrece cuando el bot no puede abrir un mensaje directo con alguien que no comparte ningún servidor con él. |
| `EMAIL_SIGNUP_NAME`           | (vacío)                     | Parte local (por ejemplo `get`) en tu dominio de correo alojado para empezar y chatear por correo. Consulta [Escríbele a Casama por correo](/guide/chat-apps#email-casama-get-casama-app). |
| `EMAIL_SIGNUP_DAILY_MAX`      | `300`                       | Máximo de correos de configuración o conexión enviados al día desde la dirección `EMAIL_SIGNUP_NAME`. |
| `MESSENGER_HOSTED_PAGE_TOKEN` | (vacío)                     | Token de acceso de una página de Facebook para un bot de Messenger compartido en todo el servidor en `/hooks/messenger/hosted`. Consulta [Casama en Messenger](/guide/chat-apps#casama-in-messenger). |
| `MESSENGER_HOSTED_APP_SECRET` | (vacío)                     | Secreto de la app de Meta que verifica `X-Hub-Signature-256` en los webhooks de Messenger alojados. |
| `MESSENGER_HOSTED_VERIFY_TOKEN` | (vacío)                   | Token de verificación aleatorio (16 caracteres o más) para el handshake del webhook de Meta en `/hooks/messenger/hosted`. |

Las tarjetas de mapa del chat usan claves de la app definidas al compilar, no ajustes del servidor; consulta [Tarjetas de mapa](/develop/contributing#map-cards).

Registra `https://casama.example.com/oauth/callback` como URI de redirección en cada app OAuth. Consulta [Conexiones](/guide/connections).

### Galería

Los ajustes de la galería además de `GALLERY_URL`. Los valores predeterminados sirven para casi cualquier servidor.

| Nombre                   | Predeterminado                                    | Qué hace |
| ---------------------- | ------------------------------------------ | ------------ |
| `GALLERY_SIGNATURE`    | `optional`                                 | Si la galería debe estar firmada. `required`: el servidor solo confía en un catálogo cuyo `manifest.sig` se verifica con la clave pública y, si no, muestra la galería como no disponible. `optional`: comprueba la firma cuando el catálogo tiene una (una firma que no se verifica también la deja no disponible). `off`: nunca se comprueba. Sin clave pública, está desactivado. |
| `GALLERY_PUBLIC_KEY`   | (vacío)                                    | La clave pública Ed25519 del catálogo, en base64 de los 32 bytes sin procesar. Vacío: la clave propia de Casama para el `GALLERY_URL` predeterminado, ninguna para cualquier otra dirección. Configúrala cuando firmes tu propio catálogo (`GALLERY_SIGNING_KEY` en su CI). |
| `GALLERY_SOURCES`      | (vacío)                                    | Más catálogos junto al principal, separados por comas: `url`, `name=url` o `name=url#<base64 public key>`. Sus elementos aparecen con ids como `team:weekly-review`. Cada carpeta se organiza como la de la galería y se comprueba con el mismo `node gallery/check.mjs`. Si no se puede conectar con uno, solo faltan sus elementos. |
| `GALLERY_STATS_URL`    | `https://api.casama.ai/v1/gallery/stats`   | De dónde vienen las cifras de “Usado por 120 personas” en los elementos de la galería. Son los recuentos públicos y agregados de Casama (no se muestra nada por debajo de 10 personas). `off` los oculta. Las instalaciones de tu propio servidor no se envían a ningún lado. |
| `GALLERY_SUBMIT_REPO`  | `stackwares/casama-gallery`                | Dónde abre pull requests **Enviar a la galería** (`owner/repo`). |
| `GALLERY_SUBMIT_TOKEN` | (vacío)                                    | Un token de GitHub que puede subir ramas y abrir pull requests en ese repositorio. Vacío: **Enviar a la galería** está desactivado en este servidor. |
| `GALLERY_REWARDS`      | `{"50":10,"250":25,"1000":75}`             | Solo Casama Cloud (con facturación activada): créditos para las personas cuyo elemento enviado alcanza esa cantidad de usuarios activos, en JSON (usuarios activos → créditos). Cada elemento gana cada recompensa una sola vez. `off` desactiva las recompensas. Solo cuentan las personas con un correo confirmado, una cuenta de al menos 7 días y una ejecución con el elemento que haya salido bien (el autor del elemento nunca cuenta), y a cada colaborador se le paga como máximo $110 por mes calendario (UTC); el resto se registra y se paga el mes siguiente. |

Un servidor sin conexión puede leer una copia local: apunta `GALLERY_URL` a una carpeta que sirvas, creada con `casama gallery mirror <dir>`, que comprueba la firma mientras descarga.

## Facturación

La facturación es para Casama Cloud. El archivo compose incluido configura `BILLING_ENABLED=false` para la API y el worker, así que no hay planes de Cloud, muro de pago ni límites de créditos, y no se aplica ninguno de los ajustes de pago. Lo que permite tu servidor viene de su [licencia](/self-hosting/licenses). Los ajustes cuyo `auto` sigue a la facturación mantienen su comportamiento de autoalojamiento: `ABUSE_CONTROLS`, `HEALTH_REQUIRES_ENCRYPTION` y `REFERRALS` siguen desactivados, y `CHATGPT_SIGN_IN` sigue activado.

Los planes gratuitos y los códigos de regalo (`scripts/comps.sh`, las rutas `/v1/admin/comps`) también forman parte de la facturación: están desactivados hasta que el propietario de la instancia los activa, y un servidor sin facturación no tiene nada que regalar. `COMP_LINK_BASE` (predeterminado: `https://casama.ai/g`) es adonde apunta el enlace de un código de regalo nuevo.

El tiempo de computadora se registra a lo que le cuesta a quien la ejecuta: E2B y Daytona a sus precios publicados, Docker a una parte del servidor. Cambia los precios con `COMPUTER_RATES`, en JSON por proveedor (`docker`, `e2b`, `daytona`, `local`, `casama-cloud`), en USD por vCPU-hora y por GB-hora: `{"docker":{"cpu_hour":0.003,"gb_hour":0.005}}`. Las tarifas guardadas en las tablas de costos de la consola de administración tienen prioridad sobre `COMPUTER_RATES` (ver abajo).

### Modelos, precios y listas en la consola de administración

El propietario de la instancia puede cambiarlos en la consola de administración sin una nueva versión ni un reinicio (D-373, D-374). Cada uno se abre como JSON con los valores integrados al lado para copiarlos; al guardar se comprueba cada fila y, si algo está mal, se rechaza el valor entero con una lista de los problemas, y cada proceso adopta un valor guardado en menos de un minuto. Un valor vacío significa el integrado. Una fila que un servidor más nuevo o más antiguo no puede leer se omite y se usa el valor integrado en su lugar.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-models-v2-light.webp" alt="The Models group in the admin console: Cloud Models and Model access, with App Connections and App settings below"><img class="shot-dark" src="/screens/admin-models-v2-dark.webp" alt=""><figcaption>Services: Models, connections and app settings.</figcaption></figure>

| Dónde | Qué | Tiene prioridad sobre |
| --- | --- | --- |
| Servicios > Catálogo de modelos | Modelos predeterminados, pequeños, de prueba y destacados por proveedor; filas de precios y capacidades (un id exacto o una regex `pattern`); precios de imágenes para los modelos de OpenRouter. Los precios son en USD por millón de tokens (por imagen en los precios de imágenes) y se rechazan valores de más de $1,000 ($5 por imagen). | Las filas del código. Los precios que informa la lista de precios en vivo de un proveedor siguen teniendo prioridad sobre una fila; `DEFAULT_MODEL_OPENROUTER` y `DEFAULT_MODEL_OPENAI` siguen teniendo prioridad sobre el predeterminado del catálogo. |
| Precios > Tablas de costos | Voz (voz a texto por minuto, voz de Gemini por cada mil caracteres, Gemini Live por minuto), precios por token de Gemini Live, tarifas de computadoras por proveedor, multimedia (por imagen, video por segundo); y las terminaciones de dominio a la venta y los topes de compra (3 en el primer mes de un espacio de trabajo, 10 al mes después). | Los valores del código; `COMPUTER_RATES` para las computadoras y `CASAMA_DOMAINS_TLDS` para las terminaciones (ambos se usan cuando no hay nada guardado). Guarda `"domain_tlds": null` para volver a ellos. |
| Servicios > Sitios de la protección del navegador | Hosts añadidos a las categorías desactivadas de forma predeterminada de la protección: `banking`, `health`, `passwords`, `government`. | Nada: solo añaden. Las listas del código siempre se comprueban, y las personas pueden volver a activar una categoría. La extensión de Chrome las lee de `GET /v1/browser-guard` una vez por hora. |
| Servicios > Límites de llamadas | Llamadas en vivo y llamadas de los bots (D-426): `silence_seconds` (60; 20–900) antes de que se cuelgue una llamada en silencio, `heartbeat_seconds` (15; 5–60), `abandoned_seconds` (60; 60–900) antes de que el servidor termine una llamada cuya app dejó de enviar latidos, `max_call_minutes` (60; 5–240), `warning_seconds` (60; 15–300) antes de un límite, cuando el bot avisa a la persona, `ring_daily_cap` (3; 0–20, 0 significa que los bots nunca llaman) llamadas que recibe una persona al día, `ring_cooldown_minutes` (30; 0–1440) antes de que un bot vuelva a llamar a la misma persona. También `GET`/`PUT /v1/admin/call-limits` con `{"limits": {...}}`. | Los valores predeterminados del código. Los valores fuera de rango se rechazan al guardar; el latido se mantiene como máximo en un tercio de `abandoned_seconds`, y el aviso como máximo en la mitad de la llamada más larga. Las apps toman el límite de silencio y el latido de la siguiente llamada que inician. |

Cambiar un precio cambia lo que cuesta el uso a partir de ese momento, no lo que ya se cobró. Los proveedores de la pantalla de claves de modelos (cuáles se ofrecen para el chat y cuáles como otras claves, en qué orden y con qué pista) vienen del `/v1/config` del servidor como `key_providers`; las apps más antiguas mantienen su propia lista.

Los prompts de los avisos y de la configuración no están en la consola de administración: son contenido de la galería, que se cambia con un pull request revisado, con el texto integrado como respaldo. Consulta [Formato del listado de la galería](/develop/gallery-format#prompts).

### Ajustes que solo usa Casama Cloud

El servidor los lee, y el archivo compose pasa la mayoría, pero solo hacen algo con `BILLING_ENABLED=true`. Déjalos vacíos en tu propio servidor.

| Nombres | Para qué sirven |
| --- | --- |
| `DODO_*`, `REVENUECAT_*` | Pagos en la web, en App Store y en Google Play |
| `REFERRALS`, `REFERRAL_REWARD_USD`, `REFERRAL_WELCOME_USD`, `REFERRAL_REWARD_CAP`, `REFERRAL_REDEEM_DAYS`, `REFERRAL_LINK_BASE` | Créditos por invitar a amigos |
| `PARTNERS`, `PARTNER_RATE`, `PARTNER_HOLD_DAYS`, `PARTNER_CLAIM_DAYS`, `PARTNER_WINDOW_MONTHS`, `PARTNER_LINK_BASE`, `TOLT_API_KEY`, `TOLT_PROGRAM_ID`, `TOLT_API_URL` | Casama Partners: códigos de creadores y comisiones (activado con la facturación; Tolt para los pagos) |
| `SIGNUP_PROOFS`, `SIGNUP_POW_DIFFICULTY`, `APP_CHECK_PROJECT_NUMBER` | Controles contra el abuso en los registros |
| `CASAMA_LINK_CLOUD` | Ofrecer Casama Link a otros servidores (activado de forma predeterminada cuando la facturación está activada) |
| `CLOUD_MODEL_UPSTREAM_URL`, `CLOUD_MODEL_UPSTREAM_KEY`, `CLOUD_MODEL_MARKUP`, `CLOUD_COMPUTER_USD_PER_HOUR` | A dónde van y cuánto cuestan las llamadas a modelos y las computadoras de los servidores vinculados |
| `CLOUD_MODEL_PROVIDER_SORT`, `CLOUD_MODEL_PROVIDERS` | Qué proveedores de OpenRouter atienden las llamadas con `CLOUD_MODEL_UPSTREAM_KEY`. Un mismo modelo lo venden muchos proveedores a precios que llegan a ser varias veces distintos, y cada uno mantiene su propia caché de prompts. `price` (el predeterminado) prueba primero el más barato, `throughput` y `latency` los ordenan por velocidad, y `off` deja el reparto propio de OpenRouter entre proveedores. `CLOUD_MODEL_PROVIDERS` es una lista de etiquetas de proveedores, separadas por comas, que se prueban antes que el resto, en orden (por ejemplo `wafer,deepinfra/fp8`). No afecta a la propia clave de OpenRouter de un espacio de trabajo |
| `CLOUD_MODEL_CHAT_SORT` | Otro orden (`price`, `throughput` o `latency`) para los pasos de modelo de los chats en los que una persona está esperando. En nuestra prueba, `throughput` respondió unas 2.4 veces más rápido a unas 3 veces el precio. Las rutinas, los avisos y el trabajo en segundo plano mantienen `CLOUD_MODEL_PROVIDER_SORT`. Sin configurar de forma predeterminada: los chats también usan ese orden |
| `CLOUD_MODEL_CHAT_QUANTIZATIONS` | Las precisiones con las que OpenRouter puede servir esos pasos del chat. Sin configurar, quedan fuera los hosts de 4 y 6 bits (int4, fp4, mxfp4, nvfp4, fp6), cuyas llamadas a herramientas no hemos probado, y se mantienen los hosts que no lo indican. Una lista separada por comas (por ejemplo `fp8,bf16`) lo reemplaza; `off` permite cualquiera. No afecta a las rutinas ni al trabajo en segundo plano |
| `CLOUD_MODEL_SMART` | Un modelo más potente para una sola llamada cuando una ejecución se atasca: el mismo paso falló dos veces seguidas, o dos pasos seguidos tuvieron que pasarse a la persona. Después, la ejecución vuelve a su propio modelo. Solo lo usan las ejecuciones con la clave compartida de OpenRouter del servidor y el modelo predeterminado, nunca la propia clave de un espacio de trabajo ni un modelo elegido. El modelo debe estar permitido en esa clave de OpenRouter (una clave con una lista de modelos permitidos lo rechaza, y la llamada vuelve al modelo propio de la ejecución). Sin configurar de forma predeterminada: desactivado |
| `CASAMA_LINK_ZONE`, `CASAMA_LINK_CF_ACCOUNT_ID`, `CASAMA_LINK_CF_ZONE_ID`, `CASAMA_LINK_CF_API_TOKEN` | La zona y la cuenta de Cloudflare que guardan las direcciones y los túneles de los servidores vinculados |
| `CASAMA_LINK_SIGN_IN_URL` | Dónde aprueba un administrador del espacio de trabajo un código de vinculación (predeterminado: `<PUBLIC_APP_URL>/link`) |
| `CASAMA_LINK_PARKING`, `CASAMA_LINK_PARK_AFTER_DAYS` | Quitar los túneles de los servidores que dejaron de reportarse (`off`, `dry-run` u `on`; después de 14 días) |
| `CASAMA_LINK_TUNNEL_ALERT`, `CASAMA_LINK_RECORD_LIMIT` | Cuándo se avisa a los propietarios de la instancia sobre la cantidad de túneles y registros DNS (700 túneles, 200 registros) |
| `CASAMA_LINK_TURN_KEY_ID`, `CASAMA_LINK_TURN_API_TOKEN` | El relé para la vista en vivo lejos de la computadora (el servicio TURN de Cloudflare) |
| `TREG_API_KEY`, `TREG_RESALE` | Reventa de datos de pago a través de Treg |
| `SUPPORT_INBOX`, `SUPPORT_ASSISTANT`, `SUPPORT_MODEL`, `SUPPORT_DAILY_USD`, `SUPPORT_MESSAGES_PER_DAY`, `DOCS_URL` | Ayuda y soporte: adónde van los mensajes de la app (predeterminado: support@casama.ai, enviados con tus ajustes de correo) y el asistente de soporte gratuito, que funciona con `CLOUD_MODEL_UPSTREAM_KEY` (modelo, tope de gasto diario de $10, 60 mensajes por persona al día, documentación de la que se actualiza) |
| `SUPPORT_WEB`, `SUPPORT_WEB_UPSTREAM_KEY`, `SUPPORT_WEB_MODEL`, `SUPPORT_WEB_DAILY_USD`, `SUPPORT_WEB_MESSAGES_PER_DAY`, `SUPPORT_WEB_ORIGINS`, `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Ayuda de Casama en las páginas web públicas, para visitantes sin sesión iniciada: responde a partir de la documentación y no ve ninguna cuenta. En producción solo funciona con las claves de Cloudflare Turnstile, así que está desactivado salvo que las configures. Su propia clave de modelo (si no, `CLOUD_MODEL_UPSTREAM_KEY`), modelo, tope de gasto diario ($5), mensajes que puede enviar al día la dirección de un visitante (20) y las páginas que pueden llamarlo |
| `ABUSE_INBOX` | Adónde se envían por correo los reportes desde dentro de la app (predeterminado: abuse@casama.ai); también aparecen en Consola de administración > Reportes |
| `WEB_RISK_API_KEY` | Una clave de API de Google Cloud con la Web Risk API activada. Así, las páginas y sitios públicos también se comprueban con las listas de malware y phishing de Google cuando son nuevos o cambian, y de nuevo cada semana; una página incluida en las listas se retiene (“This page is under review”) hasta que la apruebes o la retires en Admin console > Reports (consola de administración > reportes). Gratis las primeras 100,000 consultas al mes (luego $0.50 por cada 1,000); el worker se detiene en 95,000 al mes. Sin configurar: solo se ejecuta la comprobación de patrones de phishing integrada (un campo de contraseña o de tarjeta en una página de menos de 7 días, o el nombre de una gran marca con una palabra de inicio de sesión en el título de una página) |
| `ACCOUNT_EMAILS`, `EMAIL_POSTAL_ADDRESS` | Correos sobre planes y compras (fin de la prueba, pago fallido, plan terminado, pocos créditos) y una breve serie de bienvenida. Los correos de bienvenida y de consejos solo se envían cuando `EMAIL_POSTAL_ADDRESS` está configurado, y cada uno tiene una opción para darse de baja con un clic |

## Casama Link

Casama Link conecta tu servidor con un espacio de trabajo de Casama Cloud. Consulta la [descripción general de Casama Link](/guide/casama-link).

| Nombre                | Predeterminado   | Qué hace                                                                 |
| ------------------- | --------- | ---------------------------------------------------------------------------- |
| `CASAMA_CLOUD_URL`  | (vacío)   | La dirección de Casama Cloud: `https://api.casama.ai`.                             |
| `CASAMA_CLOUD_KEY`  | (vacío)   | La clave de Casama Link del servidor (`kcc_...`). Vacío: Casama Link está desactivado. El servidor la guarda una vez en su Vault y después la lee de ahí. |

Los modelos de Casama Cloud no necesitan estos dos. **Ajustes → Modelos → Casama Cloud** (o `casama selfhost cloud-models on`) guarda la clave directamente en el Vault y nunca reinicia el servidor. Sin `CASAMA_CLOUD_URL`, el servidor usa `CASAMA_LICENSE_SERVER` (`https://api.casama.ai` de forma predeterminada) como dirección de Casama Cloud.

Con ambos configurados:

- las notificaciones pasan por Casama Cloud cuando la clave puede enviarlas y `FCM_SERVICE_ACCOUNT` está vacío;
- el proveedor de computadoras `casama-cloud` está disponible, si la clave tiene el alcance `computers`;
- un espacio de trabajo puede añadir una clave de modelo de OpenRouter cuya URL base es `<cloud>/link/v1/models` y cuya clave es la clave de Casama Link, si la clave tiene el alcance `models`.

Consulta [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud).

**Acceso remoto.** `casama selfhost remote on` (o **Usar en tu teléfono** en la app de escritorio) escribe los ajustes de abajo junto con los dos anteriores, y cambia la dirección y los ajustes de registro. No los configures a mano; consulta [Qué se configura](/self-hosting/remote-access#what-gets-set).

| Nombre                     | Predeterminado   | Qué hace                                                            |
| ------------------------ | --------- | ----------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `off`     | `on`: el servidor mantiene una dirección pública a través de Casama Link, se ejecuta el contenedor `connector` (perfil de Compose `link`) y el contenedor `turn` reenvía al relé de Casama Cloud. |
| `CASAMA_INSTANCE_ID`     | (vacío)   | El id de este servidor en Casama Cloud. El mismo id recibe la misma dirección.    |
| `CASAMA_LOCAL_URL`       | (vacío)   | La dirección en la propia computadora del servidor, que su propia app sigue usando. |
| `SIGNUP_INVITED_ONLY`    | (vacío)   | `true`: solo una dirección de correo con una invitación pendiente a un espacio de trabajo puede crear una cuenta. Necesita el hook de registro. |
| `CASAMA_LINK_RELAY_UPSTREAM` | `turn.cloudflare.com:3478` | Adónde reenvía el contenedor `turn` las computadoras de los bots para la vista en vivo lejos de la computadora. Debe coincidir con el relé de Casama Cloud. |

Compose también configura `CASAMA_LINK_TOKEN_FILE` (`/link/token`, donde la API guarda el secreto del conector en el volumen `link`) y `CONNECTOR_URL` (`http://connector:2000`, la comprobación de disponibilidad del conector) para la API.

## Sitios y dominios

Un sitio es una página publicada en la web con una dirección propia (consulta [Sitios y dominios](/guide/sites-and-domains)). Los sitios los sirve el puerto de páginas (`PAGES_PORT`, 8790 en Compose), el mismo proceso que sirve `PAGES_URL`, según el nombre de host de la solicitud.

Las direcciones de los sitios están desactivadas hasta que configures un dominio para sitios:

1. Elige un dominio que se use solo para sitios, nunca el dominio de tu app o de tu API: un sitio ahí podría leer las cookies de la app. Por ejemplo `sites.example.com`, o un dominio propio.
2. Apunta un registro comodín al puerto de páginas: `*.sites.example.com` y `sites.example.com` al servidor (o a tu túnel o proxy que los reenvía al puerto 8790), con un certificado comodín. Detrás de Cloudflare Tunnel, una sola regla de entrada general hacia `http://api:8790` cubre todas las direcciones.
3. Configura `CASAMA_SITES_ZONE=sites.example.com` y reinicia la API.

| Nombre                | Predeterminado            | Qué hace                                                         |
| ------------------- | ------------------ | -------------------------------------------------------------------- |
| `CASAMA_SITES_ZONE` | (vacío: sitios desactivados) | El dominio de los sitios. Cada sitio recibe `https://<name>.<zone>`.            |
| `CASAMA_SITES_SERVER_IPV4` | (vacío)     | La dirección a la que las personas apuntan un dominio raíz (`example.com`) cuando conectan su propio dominio. |
| `CASAMA_SITES_SERVER_IPV6` | (vacío)     | Lo mismo para IPv6.                                                    |
| `CASAMA_SITES_APEX` | `forward`          | `forward`: el registro de un dominio raíz apunta al servidor y el dominio se redirige a `www`. `aname`: el proveedor de DNS de la persona aplana un CNAME en el dominio raíz (ALIAS/ANAME), y el dominio raíz se sirve directamente. |
| `CASAMA_SITES_DOH_URLS` | Cloudflare y Google | Resolvedores de DNS sobre HTTPS que se usan para comprobar los registros de un dominio conectado, separados por comas. |

Un sitio no puede usar los nombres `www`, `mail`, `api` ni otros nombres reservados para el servidor; tampoco los nombres que empiezan por `d-` seguido de 16 caracteres, reservados para los dominios conectados.

### Dominios conectados

Las personas pueden poner un sitio en su propio dominio cuando tu servidor puede crear certificados para cualquier nombre de host. Elige una opción:

- **Tu propio borde** (`CASAMA_SITES_OWN_EDGE=true`): el Caddy del stack crea un certificado la primera vez que se abre un nombre, después de preguntarle a la API (`http://api:8787/internal/tls-ask`), que solo dice que sí a una dirección de sitio activa o a un host de dominio del que tiene prueba. El mismo interruptor activa el sitio general de Caddy (`sites-edge-true.caddy`), así que esto también sirve las direcciones de tu dominio de sitios. Los puertos 80 y 443 deben llegar directamente a Caddy, no a través de un túnel. Las personas añaden un registro `A`/`AAAA` a `CASAMA_SITES_SERVER_IPV4`/`IPV6` (o un CNAME a tu host de páginas) y un registro `TXT` que demuestra que el dominio es suyo.
- **Cloudflare for SaaS** (los tres ajustes `CASAMA_SITES_CF_*`): Cloudflare crea los certificados para los nombres de host personalizados en la zona de tu dominio de sitios, y sigues usando un túnel.

| Nombre                      | Predeterminado   | Qué hace                                                         |
| ------------------------- | --------- | -------------------------------------------------------------------- |
| `CASAMA_SITES_OWN_EDGE`   | `false`   | `true`: tu propio Caddy crea los certificados (TLS bajo demanda).        |
| `CASAMA_SITES_CF_ZONE_ID` | (vacío)   | La zona de Cloudflare del dominio de sitios, con Cloudflare for SaaS activado.      |
| `CASAMA_SITES_CF_API_TOKEN` | (vacío) | Un token con SSL and Certificates: Edit solo en esa zona.            |
| `CASAMA_SITES_CF_API_URL` | La API de Cloudflare | Solo para pruebas.                                                 |

Sin ninguna de las dos, no se ofrece **Usar tu propio dominio**. Comprar dominios a través de Casama es solo para Casama Cloud y sigue desactivado en los servidores autoalojados, salvo que configures una cuenta de registrador (consulta `docs/DOMAINS-RUNBOOK.md` en el repositorio).

## Telemetría y observabilidad

| Nombre                           | Predeterminado                                   | Qué hace                                                                                                         |
| ------------------------------ | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `TELEMETRY`                    | `off`                                     | `on` envía recuentos anónimos una vez por semana (ver abajo).                                                                 |
| `TELEMETRY_URL`                | `https://telemetry.casama.ai/v1/ping`    | Adónde va la telemetría.                                                                                                |
| `ERROR_REPORTING`              | `auto`                                    | `auto` (Sentry si `SENTRY_DSN` está configurado; si no, PostHog si `POSTHOG_API_KEY` está configurado; si no, nada), `sentry`, `posthog` o `none`. |
| `SENTRY_DSN`                   | (vacío)                                   | Un DSN con el protocolo de Sentry: sentry.io, Sentry autoalojado o GlitchTip.                                                   |
| `POSTHOG_API_KEY`              | (vacío)                                   | Clave de proyecto de PostHog para los reportes de errores (y para la analítica de producto cuando `PRODUCT_ANALYTICS=on`).                       |
| `PRODUCT_ANALYTICS`            | `off`                                     | `on` envía eventos de producto y resúmenes diarios a tu herramienta de analítica: PostHog, Google Analytics 4 o ambas (Casama Cloud lo activa). Necesita las claves de al menos una. Se omiten las personas y los espacios de trabajo que se dieron de baja. |
| `ANALYTICS_PROVIDERS`          | (todos los proveedores con claves)                | Qué proveedores reciben los eventos de producto: `posthog`, `ga4`, `posthog,ga4` o `none`. Déjalo vacío para usar cada proveedor que tenga sus claves configuradas. |
| `GA4_MEASUREMENT_ID`           | (vacío)                                   | Google Analytics 4 (gratis): el id de medición (`G-…`) de un flujo de datos web para los eventos del servidor.                       |
| `GA4_API_SECRET`               | (vacío)                                   | Un secreto de la API de Measurement Protocol para ese flujo (Admin → Data streams → el flujo → Measurement Protocol API secrets). |
| `GA4_PROPERTY_ID`              | (vacío)                                   | Opcional. El id numérico de la propiedad de GA4: con el ajuste de abajo, una cuenta purgada también se elimina de GA4.            |
| `GA4_SERVICE_ACCOUNT_JSON`     | (vacío)                                   | La clave JSON de una cuenta de servicio de Google con rol de Editor en esa propiedad, para esas eliminaciones.                              |
| `ANALYTICS_ENVIRONMENT`        | (`NODE_ENV`)                              | La etiqueta `environment` en los eventos de analítica y de errores: `production`, `staging` o `development`.                       |
| `INTERNAL_EMAILS`              | (vacío)                                   | Direcciones de correo de tus propias cuentas y de las de prueba, separadas por comas. Sus eventos se marcan como internos (`is_internal` en PostHog, `traffic_type=internal` en Google Analytics) para que puedas filtrarlos. Las direcciones nunca se envían a ninguno de los dos servicios. |
| `INTERNAL_EMAIL_DOMAINS`       | (vacío)                                   | Lo mismo, para dominios enteros (`example.com`). No distingue mayúsculas de minúsculas.                                           |
| `POSTHOG_PERSONAL_API_KEY`     | (vacío)                                   | Opcional. Una clave de API personal de PostHog con permiso de escritura de personas: cuando se purga una cuenta, también se eliminan su persona y sus eventos en PostHog. |
| `POSTHOG_PROJECT_ID`           | (vacío)                                   | El proyecto de PostHog al que pertenece la clave anterior.                                                                        |
| `POSTHOG_APP_HOST`             | `https://us.posthog.com`                  | La dirección de la app de PostHog para eliminar personas (la dirección de tu región o la autoalojada).                                      |
| `POSTHOG_HOST`                 | `https://us.i.posthog.com`                | La dirección de ingesta de PostHog, para otra región o un PostHog autoalojado.                                               |
| `LOG_LEVEL`                    | `info`                                    | El nivel de detalle de los registros de la API y el worker: `debug`, `info`, `warn` o `error`.                                                 |
| `OTEL_EXPORTER_OTLP_ENDPOINT`  | (vacío)                                   | Envía trazas a un colector de OpenTelemetry.                                                                           |
| `LANGFUSE_BASE_URL`            | (vacío)                                   | Dirección de Langfuse. Con los tres ajustes de Langfuse, las ejecuciones envían trazas de LLM (los espacios de trabajo pueden excluirse).                   |
| `LANGFUSE_PUBLIC_KEY`          | (vacío)                                   | Clave pública de Langfuse.                                                                                                 |
| `LANGFUSE_SECRET_KEY`          | (vacío)                                   | Clave secreta de Langfuse.                                                                                                 |
| `METRICS_TOKEN`                | Generado                                 | Token de portador para las métricas de Prometheus en `/metrics`. Sin él, `/metrics` está desactivado en producción.                     |

**La telemetría** está desactivada salvo que la actives. Con `TELEMETRY=on`, el worker envía una vez por semana un id de instancia aleatorio, la versión de Casama y dos números: los bots y los usuarios activos en los últimos 7 días. Nada más: ni nombres, ni correos, ni contenido, ni claves, ni direcciones.

**La analítica de producto** solo va adonde tú la diriges. Cada proveedor se activa cuando sus claves están configuradas; `ANALYTICS_PROVIDERS` elige entre ellos en una línea (por ejemplo `ga4` para usar solo Google Analytics, o `none` para detenerlos todos sin quitar las claves). GA4 solo recibe eventos ligados a una persona: los eventos a nivel de espacio de trabajo y los resúmenes diarios se quedan en PostHog. Las apps que compilas tú solo envían analítica cuando su `client/config/telemetry.json` indica un proveedor (consulta el README del cliente).

**Los reportes de errores** se limpian antes de salir: se eliminan los cuerpos de las solicitudes, los encabezados, las cookies y los usuarios, y se ocultan los valores que parecen secretos y los correos. Las apps que compilas tú también pueden reportar a tu propio Firebase Crashlytics con `CRASHLYTICS_ENABLED=true` en `client/config/telemetry.json` (iOS, Android y macOS); sigue el interruptor “Compartir datos de uso e informes de fallos” de la app.

### Qué reportero de fallos se ejecuta

Una app ejecuta un solo reportero de fallos a la vez (D-417): Sentry, Firebase Crashlytics o el seguimiento de errores de PostHog, o ninguno. Dos a la vez se pelearían por las señales de fallo nativas y repartirían el mismo fallo entre dos paneles. La compilación de tus apps decide qué pueden ejecutar: Sentry necesita `SENTRY_DSN`, PostHog necesita `POSTHOG_API_KEY`, Crashlytics necesita `CRASHLYTICS_ENABLED=true` y un proyecto de Firebase y solo se ejecuta en iOS, Android y macOS, y `ERROR_REPORTING=none` los descarta todos.

Puedes cambiar cuál se ejecuta sin una nueva compilación, desde los ajustes remotos de la app en Admin → App settings ([Ajustes remotos de la app](/self-hosting/operations#remote-app-settings)):

```json
{ "crash_reporter": { "default": "sentry", "android": "crashlytics", "ios": "crashlytics" } }
```

Las claves son `default` y las plataformas `ios`, `android`, `macos`, `windows`, `linux` y `web`; los valores son `sentry`, `crashlytics`, `posthog` o `none`. En cada inicio, antes de que arranque cualquier reportero, la app elige:

1. el valor de esta plataforma o, si no, `default`, de los ajustes que guardó en su última comprobación;
2. si no está configurado, o la compilación no puede ejecutarlo en esta plataforma, el `ERROR_REPORTING` propio de la compilación (`auto` significa Sentry cuando hay un DSN y, si no, PostHog cuando hay una clave);
3. si la compilación tampoco puede ejecutar ese, ninguno.

`none` siempre desactiva los reportes de fallos. Un cambio llega a una app en menos de media hora y se aplica la próxima vez que arranca; las apps que no conocen el ajuste lo ignoran. El interruptor “Compartir datos de uso e informes de fallos” sigue desactivando el reportero elegido. La analítica de producto de PostHog no depende de este ajuste. Las compilaciones oficiales suben los símbolos de los fallos a todos los reporteros para los que están configuradas (scripts/upload-symbols.sh), así que un cambio nunca deja fallos ilegibles. Los detalles de soporte (Ajustes → Ayuda) muestran el reportero en uso.

## Copias de seguridad y alertas

Estos los leen los perfiles opcionales `backup` y `monitoring`, no el servidor. Se explican en Operaciones.

| Nombre | Qué hace |
| --- | --- |
| `CASAMA_BACKUPS` | `on` si instalaste con `--backups`, para que volver a ejecutar el instalador mantenga el perfil `backup`. |
| `BACKUP_*` | Adónde y cuándo sube el contenedor `backup`. Consulta [Copias de seguridad externas](/self-hosting/operations#off-site-backups). |
| `ALERT_EMAIL` | Adónde envía Alertmanager las alertas por correo, a través de los ajustes de SMTP de arriba. Consulta [Alertas](/self-hosting/operations#alerts). |
| `CASAMA_BACKUP_RECIPIENTS` | Lo lee `casama selfhost backup` de tu shell, no de `.env`: los destinatarios de age para `--encrypt`. |

## Almacén de secretos

Los secretos con nombre de los bots se guardan de forma predeterminada en Supabase Vault, en tu base de datos. Un administrador del espacio de trabajo puede guardarlos en Infisical, en los ajustes del espacio de trabajo → **Dónde se guardan los secretos**, con el id de cliente y el secreto de una identidad de máquina. No hay ningún ajuste del servidor para esto. Las demás credenciales de Casama (claves de modelos, tokens de conexiones) se quedan en Vault en cualquier caso.

## Claves de cifrado

El cifrado en reposo sella en Postgres el contenido de los mensajes, los eventos de las ejecuciones, los recuerdos, los resúmenes, el texto de los tickets, las páginas y el conocimiento. Está desactivado de forma predeterminada y lo activan los propietarios de cada espacio de trabajo, cuando el servidor tiene una clave.

| Nombre                               | Predeterminado         | Qué hace                                                                                                    |
| ---------------------------------- | --------------- | --------------------------------------------------------------------------------------------------------------- |
| `CONTENT_ENCRYPTION_KEY`           | (generado)     | La clave del servidor que envuelve las claves de los espacios de trabajo: 32 bytes, en base64. `install.sh` crea una salvo que KMS esté configurado; haz una copia de seguridad. |
| `CONTENT_ENCRYPTION_KEY_PREVIOUS`  | (vacío)         | Claves anteriores durante una rotación, separadas por comas.                                                                  |
| `CONTENT_KMS_KEY_ID`               | (vacío)         | Usa AWS KMS en su lugar: el id o el ARN de la clave.                                                                       |
| `CONTENT_KMS_REGION`               | (vacío)         | La región de la clave de KMS.                                                                                           |
| `AWS_ACCESS_KEY_ID`                | (vacío)         | Credenciales de AWS para KMS.                                                                                        |
| `AWS_SECRET_ACCESS_KEY`            | (vacío)         | Credenciales de AWS para KMS.                                                                                        |
| `AWS_SESSION_TOKEN`                | (vacío)         | Token de sesión opcional para credenciales temporales.                                                               |
| `HEALTH_REQUIRES_ENCRYPTION`       | `auto` (desactivado)    | `on` solo guarda datos de salud en los espacios de trabajo con el cifrado en reposo activado.                                         |

::: danger Haz una copia de seguridad de la clave
Sin la clave, el contenido cifrado no se puede leer. Guarda una copia en un lugar que no sea el servidor.
:::

**Rotar la clave del servidor:**

1. Genera una clave nueva con `openssl rand -base64 32`.
2. Pasa el valor actual a `CONTENT_ENCRYPTION_KEY_PREVIOUS` y pon la clave nueva en `CONTENT_ENCRYPTION_KEY`.
3. Ejecuta `casama selfhost up`.
4. Espera al menos una hora. El mantenimiento horario del worker vuelve a envolver cada clave de espacio de trabajo que todavía usa la clave anterior del servidor. Los propietarios también pueden rotar su espacio de trabajo al instante desde los ajustes del espacio de trabajo.
5. Quita `CONTENT_ENCRYPTION_KEY_PREVIOUS` y vuelve a ejecutar `casama selfhost up`.

La rotación vuelve a envolver las claves de los espacios de trabajo y las claves de Sobre ti de las personas; no reescribe las filas. La búsqueda no puede mirar dentro del texto sellado: la búsqueda en la memoria y en el conocimiento solo usa embeddings, que no se cifran.

**Si se filtró la base de datos:** rotar la clave del servidor no basta, porque una copia de la base de datos más la clave anterior del servidor sigue abriendo las claves de datos antiguas. Reemplaza también las claves de datos:

1. Rota la clave del servidor como se explicó arriba.
2. Como propietario de la instancia, llama a `POST /v1/admin/encryption/replace-keys`. Reemplaza la clave de datos de cada espacio de trabajo y la clave de Sobre ti de cada persona. El propietario de un espacio de trabajo puede hacer lo mismo para un solo espacio de trabajo con `POST /v1/orgs/{id}/encryption/replace-key`.
3. El worker vuelve a cifrar cada fila con las claves nuevas en segundo plano, 500 filas por columna por minuto. Las filas se descifran y se vuelven a cifrar en el servidor, nunca en Postgres, y se siguen leyendo con normalidad todo el tiempo. El estado de cifrado del espacio de trabajo muestra `rekeying: true` hasta que termina.
4. Una clave antigua se elimina 15 minutos después de que se mueve su última fila, cuando ya nada en la base de datos guarda un valor cifrado con ella.

El contenido de la copia filtrada sigue siendo legible para quien la tenga; reemplazar las claves protege todo a partir de ese momento.

## Reenvío de auditoría y funciones para empresas

El inicio de sesión único con SAML, la exportación del registro de auditoría y el reenvío del registro de auditoría necesitan una licencia de empresa que los incluya (las licencias anuales añaden el inicio de sesión único y el reenvío de auditoría). La clave va en `CASAMA_LICENSE_KEY` o se introduce en la app; consulta [Licencias](/self-hosting/licenses). Consulta [Reenvío del registro de auditoría](/self-hosting/operations#audit-log-forwarding).

## Privacidad y retención

| Nombre                           | Predeterminado   | Qué hace                                                                                                 |
| ------------------------------ | --------- | ------------------------------------------------------------------------------------------------------------ |
| `ACCOUNT_DELETION_GRACE_DAYS`  | `7`       | Días entre la solicitud de eliminación de una cuenta y la purga (de 0 a 30).                                            |

Las cuentas eliminadas se purgan junto con los espacios de trabajo de los que son únicas propietarias y sus snapshots de computadora. Los eventos de las ejecuciones se guardan según el ajuste de retención de cada espacio de trabajo (180 días de forma predeterminada). Consulta [Privacidad](/guide/privacy).

## Ajustes avanzados

El servidor y el supervisor los leen, pero el archivo compose incluido no los pasa. Añádelos al `environment:` del servicio en el archivo compose de tu carpeta de instalación. Una actualización reemplaza ese archivo, así que anota tus cambios. La API y el worker comparten el bloque `x-casama` de arriba del todo:

```yaml
x-casama: &casama
  # ...
  environment: &casama-env
    # ...
    EMBEDDINGS: ${EMBEDDINGS:-auto}
```

Luego configura el valor en `.env` y ejecuta `casama selfhost up`. Una actualización reemplaza el archivo compose, así que vuelve a aplicar tu cambio después.

**API y worker:**

| Nombre                       | Predeterminado             | Qué hace                                                                                  |
| -------------------------- | ------------------- | --------------------------------------------------------------------------------------------- |
| `LOCAL_COMPUTERS`          | `true`              | Las propias máquinas de las personas como computadoras de los bots, a través de la app complementaria de escritorio.                         |
| `EMBEDDINGS`               | `auto`              | `auto` genera los embeddings de los recuerdos con la clave de OpenAI del espacio de trabajo cuando tiene una; `none` solo usa la búsqueda de texto completo. |
| `AI_GATEWAY_PROVIDERS`     | (todos)               | Limita AI Gateway a algunos proveedores, separados por comas: `openai`, `anthropic`, `google`, `xai`, `openrouter`. |
| `TRACE_URL_TEMPLATE`       | (vacío)             | Un enlace a un visor de trazas que contiene `{trace_id}`, que se muestra en las líneas de tiempo de las ejecuciones.                          |
| `TURN_TLS_PORT`            | (vacío)             | Ofrece también una dirección `turns:` en este puerto. El relé incluido no sirve TLS.              |
| `CONTENT_KMS_ENDPOINT`     | (el de AWS)             | Un endpoint de KMS personalizado, por ejemplo un endpoint de VPC.                                            |
| `MODEL_PRICES_URL`         | La lista de modelos de OpenRouter | Dónde lee el worker los precios de los modelos una vez al día, para el costo que se muestra en las ejecuciones y los presupuestos. `off` solo usa la tabla integrada. |
| `GEMINI_LIVE_MODEL`        | `gemini-3.8-live`   | El modelo de Gemini Live para las llamadas en vivo (se usa cuando un espacio de trabajo tiene una clave de IA de Google).   |
| `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | `8000`, `3000` | Cuándo se recorta una llamada en vivo: cuando la conversación supera el umbral, se quitan sus turnos más antiguos hasta que queda el objetivo. Una conversación en ambos sentidos son unos 1,500 tokens por minuto, así que los valores predeterminados recortan después de unos cinco minutos de conversación y conservan los dos últimos. Gemini Live cobra cada turno por toda la llamada hasta ese momento, así que con números más bajos las llamadas largas salen más baratas y con números más altos el bot recuerda más de la llamada. Las instrucciones y las herramientas del bot no cuentan; van en cada turno de todas formas. Ambos deben ser al menos `1000`, y el objetivo debe estar por debajo del umbral. |
| `PDF_CHROMIUM_PATH`        | (vacío: exportar a PDF desactivado) | Un binario de Chromium en la propia imagen de la API, que se usa cuando `PDF_RENDERER_URL` está vacío. Chromium no puede mantener su sandbox en un contenedor normal, así que es preferible [el contenedor auxiliar](#page-pdfs). |
| `COMPOSIO_WEBHOOK_SECRET`  | (vacío)             | El secreto de firma de una suscripción de webhook de Composio a `<PUBLIC_API_URL>/hooks/composio`. Con él, el correo nuevo y los cambios de calendario en las apps conectadas con Composio inician antes la revisión de avisos de un bot; sin él, las revisiones siguen su horario. |
| `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, `SLACK_SIGNING_SECRET` | (vacío: pega un token de bot) | Una app de Slack propia para instalar bots en espacios de trabajo de Slack con un clic (manifiesto en `infra/slack/`). Sin ellos, las personas conectan Slack con un token de bot. Consulta [Apps de chat](/guide/chat-apps). |

**Supervisor:**

| Nombre                   | Predeterminado         | Qué hace                                                                              |
| ---------------------- | --------------- | ----------------------------------------------------------------------------------------- |
| `COMPUTER_CPUS`        | `1`             | CPU para cada computadora nueva.                                                               |
| `COMPUTER_BURST_CPUS`  | `2`             | CPU que una computadora puede usar mientras la máquina las tiene libres; su parte de una máquina ocupada sigue dependiendo de su tamaño. |
| `DEFAULT_PROVIDER`     | `docker`        | El proveedor para las computadoras que piden el predeterminado. Consulta [Proveedores de computadoras](/self-hosting/computers). |
| `STREAM_IDLE_STOP_MS`  | `60000`         | Cuánto tiempo sigue funcionando el streamer de la vista en vivo después de que se va el último espectador.               |
| `OBJECT_STORE`, `S3_*` | Sistema de archivos      | Consulta [Almacenamiento de objetos](#object-storage).                                                    |
| Ajustes del proveedor      | (ninguno)          | Consulta [Proveedores de computadoras](/self-hosting/computers).                                        |

**Proxy de salida:**

| Nombre                    | Predeterminado   | Qué hace                                                                     |
| ----------------------- | --------- | -------------------------------------------------------------------------------- |
| `EGRESS_BLOCKED_CIDRS`  | (vacío)   | Más rangos de direcciones que bloquear para las computadoras, además de los rangos privados integrados. |
| `EGRESS_FLOOD_PER_HOST_PER_MINUTE` | `300` | Con `EGRESS_ABUSE=on`: conexiones nuevas por minuto que una computadora puede abrir hacia un mismo host. Por encima, el proxy responde 429 (`X-Casama-Egress: flood`) e informa de una avalancha; tres en una hora suspenden el espacio de trabajo. `0` lo desactiva. |
| `EGRESS_UPLOAD_MBPS`    | `50`      | Con `EGRESS_ABUSE=on`: el tope de subida de cada computadora en Mbit/s, como promedio de alrededor de un minuto (una ráfaga equivalente a 10 segundos va a toda velocidad). Por encima, el proxy lee más despacio de la computadora en lugar de cortarla. Las descargas no tienen límite. `0` lo desactiva. |

**Solo para pruebas y desarrollo.** El servidor también lee nombres que lo dirigen a servicios simulados o que graban las llamadas a los modelos. Nunca los configures en un servidor real: `APP_CHECK_JWKS_URL`, `APP_CHECK_ISSUER_BASE`, `APNS_URL`, `CASAMA_LICENSE_PUBLIC_KEY`, `CASAMA_LINK_CF_API_URL`, `CASAMA_LINK_TURN_API_URL`, `CASAMA_MAX_OUTPUT_TOKENS`, `CASAMA_MODEL_FIXTURES`, `CASAMA_MODEL_RECORD`, `CHATGPT_API_URL`, `CHATGPT_AUTH_URL`, `COMPOSIO_API_URL`, `DODO_API_URL`, `GITHUB_API_URL`, `REVENUECAT_API_URL`, `SLACK_API_BASE`, `DISCORD_API_BASE`, `DISCORD_GATEWAY_URL`, `STRIPE_API_URL`, `TREG_API_URL`, `TWILIO_API_URL` y `UNSPLASH_API_URL`. `FFMPEG_PATH`, `SKILLS_CATALOG_DIR` y los `EGRESS_PROXY_PORT` y `NAME_PREFIX` del supervisor se configuran dentro de las imágenes o los configura Compose; no los toques.

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Operaciones](/self-hosting/operations)
- [Proveedores de computadoras](/self-hosting/computers)
- [Solución de problemas](/self-hosting/troubleshooting)
- [Privacidad](/guide/privacy)
- [Casama Link](/guide/casama-link)
- [Usa tu servidor en tu teléfono](/self-hosting/remote-access)
