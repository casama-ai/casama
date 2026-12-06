# Operar tu servidor

Esta página cubre el trabajo diario en un servidor de Casama en funcionamiento: actualizaciones, copias de seguridad, monitoreo, registros, reenvío del registro de auditoría y escalado. Los comandos usan la [CLI de Casama](/develop/cli), que envuelve `docker compose` para tu instalación.

## Comandos de todos los días

Ejecútalos desde tu carpeta de instalación, o pasa `--dir ~/casama` (o configura `CASAMA_SELFHOST_DIR`).

| Tarea          | Comando                                                                       |
| ------------- | ----------------------------------------------------------------------------- |
| Estado        | `casama selfhost status`                                                      |
| Registros          | `casama selfhost logs -f` (api y worker), o indica los servicios: `logs migrate supervisor` |
| Iniciar         | `casama selfhost up`                                                          |
| Detener          | `casama selfhost down` (los datos se conservan)                                         |
| Actualizar        | `casama selfhost update`                                                      |
| Licencia       | `casama selfhost license` (consulta [Licencias](/self-hosting/licenses))            |
| Copia de seguridad       | `casama selfhost backup --out /backups`                                       |
| Restaurar       | `casama selfhost restore /backups/<timestamp>`                                |
| Acceso desde el teléfono  | `casama selfhost remote status` (consulta [Usa tu servidor en tu teléfono](/self-hosting/remote-access)) |

La mayoría equivalen a Compose simple, si lo prefieres. Ejecútalo desde tu carpeta de instalación:

```sh
docker compose --env-file .env --env-file images.env ps
```

`casama selfhost down` detiene el stack, pero no toca las computadoras de los bots en ejecución, porque el supervisor las crea fuera de Compose. Después del siguiente `up`, el worker archiva y detiene las que llevaban 5 minutos inactivas.

::: danger No elimines los volúmenes
`docker compose down -v` elimina la base de datos, los archivos de las computadoras y los certificados. La CLI nunca pasa `-v`.
:::

## Uso de proveedores

Los propietarios de la instancia pueden abrir **Admin → Costs** (costos) para ver lo que gastó el servidor en cualquier periodo, por servicio, por cada una de las claves propias del servidor (se muestran con el nombre del ajuste, nunca con el valor), por app o servidor MCP, por función, modelo y espacio de trabajo, y exportarlo como CSV. Las cifras se marcan como medidas, contadas, fijas o estimadas; los días están en UTC. Cuando un proveedor informa de su propio uso (OpenRouter lo hace, por clave), la pestaña muestra esa cifra junto a la del servidor.

Los propietarios de la instancia pueden abrir **Admin → Vendors** (proveedores) para ver las cuotas de los proveedores, los saldos prepagados y las fechas de renovación. Configura los créditos comprados y las fechas de renovación para que coincidan con tus propias cuentas. El uso contado empieza cuando se instala el monitoreo; no puede recuperar llamadas hechas antes.

Una lectura **Desconocido** significa que la comprobación falló. No significa que al proveedor todavía le quede crédito. Un proveedor sin su credencial de monitoreo necesita configurarse antes de poder informar un saldo. Comprar créditos y cambiar los planes de los proveedores siguen siendo acciones de la página de facturación del proveedor.

Los lectores de uso usan credenciales de monitoreo aparte cuando están disponibles:

| Proveedor | Ajustes |
| --- | --- |
| OpenRouter | `VENDOR_OPENROUTER_MANAGEMENT_KEY` |
| DeepSeek | `DEEPSEEK_SEARCH_API_KEY` existente |
| Twilio | `VENDOR_TWILIO_ACCOUNT_SID`, `VENDOR_TWILIO_AUTH_TOKEN` |
| Name.com | Las credenciales del registrador existentes |
| Google Maps | `GOOGLE_USAGE_SA_JSON`, `GOOGLE_USAGE_TILE_METHOD` |
| MapTiler | `VENDOR_MAPTILER_SERVICE_TOKEN` |
| Composio | `VENDOR_COMPOSIO_ORG_KEY` |
| Cloudflare | `VENDOR_CLOUDFLARE_ACCOUNT_ID`, `VENDOR_CLOUDFLARE_BILLING_TOKEN` |
| HERE | `VENDOR_HERE_KEY_ID`, `VENDOR_HERE_KEY_SECRET`, `VENDOR_HERE_REALM`, `VENDOR_HERE_FEATURE_ID` |

Guarda las credenciales en tu almacén de secretos. Los tokens de servicio de MapTiler dan acceso total a la cuenta; tenlo en cuenta antes de proporcionar uno. El monitoreo de Google Maps debe filtrar el método de teselas que se cobra; contar las solicitudes de sesión o de vista inflaría el uso de teselas. El lector usa de forma predeterminada el método de teselas verificado `maps_api.tas.TileService.GetTileMedia`.

Configura `VENDOR_ALERT_EMAILS` con los destinatarios de las alertas, separados por comas. Sin él, las alertas usan `INSTANCE_ADMIN_EMAILS`, o la primera cuenta de la instancia cuando esa lista está vacía. El envío por correo usa el remitente transaccional configurado y su respaldo. Los recuentos cubren las llamadas hechas a través de este servidor; se excluyen los envíos de ZeptoMail hechos directamente por Supabase Auth.

## Actualizar

```sh
casama selfhost update
```

Hace una copia de seguridad, descarga las imágenes de la nueva versión, aplica las migraciones de la base de datos, arranca la nueva versión y comprueba su estado. Si la comprobación falla, vuelve a las imágenes que usabas antes. Consulta [Actualizaciones y reversión](/self-hosting/updates).

**Qué notan las personas durante una actualización.** Muy poco. Mientras la API se reinicia, Caddy retiene las solicitudes nuevas (hasta 30 segundos) y las pasa en cuanto responde, así que la app espera un momento en lugar de mostrar un error; solo falla una subida de más de 4 MiB enviada en esos segundos. La API que se detiene deja terminar las solicitudes que está respondiendo (`API_DRAIN_SECONDS`) y avisa a las vistas en vivo, las terminales, las apps de escritorio y las llamadas de voz de que se está reiniciando, para que se vuelvan a conectar solas. El worker termina el paso en el que está cada bot (`WORKER_DRAIN_SECONDS`) y el nuevo worker continúa cada ejecución desde ahí. Una ejecución que estaba esperando a alguien cuando cambió el código la retoma una nueva ejecución en el mismo chat. Las llamadas telefónicas a través de Twilio terminan cuando la API se reinicia.

Notas:

- Las migraciones se ejecutan automáticamente en el servicio de un solo uso `migrate` en cada arranque, una vez cada una, en orden. Se registran en `public.casama_migrations`.
- Las computadoras en ejecución conservan la imagen con la que arrancaron. Al suspenderse, se archiva la carpeta personal de la computadora y se elimina su contenedor, y al reactivarse se crea un contenedor nuevo a partir de la imagen actual, así que cada computadora adopta la imagen nueva, con sus archivos, sesiones iniciadas y ajustes, la próxima vez que se suspende y se reactiva o se reinicia. Así es también como se mantienen al día las herramientas de dentro (agent-browser, Playwright y las demás): están fijadas en las imágenes y llegan con una nueva versión, nunca con actualizaciones dentro de las computadoras en ejecución. Una computadora que nunca está inactiva durante 5 minutos conserva la imagen anterior hasta que se reinicia. Las computadoras del grupo en espera con una imagen anterior se reemplazan en menos de un minuto.
- Las ejecuciones sobreviven a los reinicios. Las ejecuciones que esperan una aprobación, una clave o una toma de control continúan después de la actualización, y el tiempo de espera no cuenta para el límite de 30 minutos de una ejecución. Una ejecución cuyos pasos registrados ya no coinciden con el código nuevo termina con “Casama was updated while this was waiting”. Una acción que estaba a medio ejecutarse cuando se detuvo el worker no se repite a ciegas: las consultas y las herramientas de bajo riesgo se vuelven a ejecutar, y para todo lo demás se le dice al bot que Casama se reinició mientras se ejecutaba, para que lo compruebe primero. Una ejecución que sigue marcada como en curso dos minutos después de que terminó su flujo se marca como fallida.
- Con el acceso remoto activado, la actualización mantiene en marcha el `connector`: lee `CASAMA_REMOTE_ACCESS` de `.env`.

### Imágenes

Cada versión fija sus imágenes por digest en `images.env`. Son públicas, están firmadas con cosign, se crean para `linux/amd64` y `linux/arm64`, y no necesitan iniciar sesión en ningún registro:

| Imagen | Qué es |
| --- | --- |
| `ghcr.io/casama-ai/engine-server` | La API y el worker (Casama Engine) |
| `ghcr.io/casama-ai/engine-supervisor` | El supervisor del sandbox (Casama Engine) |
| `ghcr.io/casama-ai/engine-migrate` | Migraciones de la base de datos (Casama Engine) |
| `ghcr.io/casama-ai/egress-proxy` | La única salida de las computadoras a internet |
| `ghcr.io/casama-ai/turn` | El relé de la vista en vivo |
| `ghcr.io/casama-ai/connector` | El conector de Casama Link (acceso remoto) |
| `ghcr.io/casama-ai/backup` | El contenedor de copias de seguridad programadas |
| `ghcr.io/casama-ai/computer-headless`, `computer-desktop` | Computadoras de los bots |

Cada una lleva la etiqueta de la versión (como `2026.11.26-c20edba`) y `latest`.

## Haz una copia de seguridad de tu servidor

```sh
casama selfhost backup --out /backups
```

Cada ejecución escribe una carpeta con marca de tiempo, por ejemplo `/backups/2026-11-11T09-30-00`, con:

| Archivo              | Contenido                                                       |
| ----------------- | -------------------------------------------------------------- |
| `postgres.dump`   | Toda la base de datos (formato personalizado de `pg_dump`)                    |
| `objects.tar.gz`  | Archivos y puntos de control de las computadoras del volumen `objects`     |
| `library.tar.gz`  | Los archivos guardados de la Biblioteca y las imágenes, videos y sonidos de los chats, del volumen `library` (se omite cuando está vacío) |
| `env`             | Una copia de `.env`, con todas las claves                               |
| `vault-key`       | La clave raíz del Vault de la base de datos. Sin ella, los secretos guardados en el volcado (claves de modelos, inicios de sesión de apps) no se pueden leer en otra máquina |

`--out` usa de forma predeterminada `casama-backups` en la carpeta actual. Con almacenamiento de objetos S3, los archivos solo cubren los volúmenes locales, así que haz la copia de seguridad del bucket con las herramientas de tu proveedor.

`library.tar.gz` es el mismo archivo que escribe la [copia de seguridad externa](#off-site-backups) programada, así que `casama selfhost restore` acepta cualquiera de los dos. Las copias de seguridad hechas antes de que se incluyera se restauran como antes, sin los archivos de la Biblioteca.

### Cifrar las copias de seguridad y conservar un número fijo

Las copias de seguridad contienen todas las claves de tu servidor, así que cífralas antes de que salgan de la máquina. Casama usa [age](https://age-encryption.org).

1. Instala age (`apt install age` o `brew install age`).
2. En otra máquina, crea un par de claves:

   ```sh
   age-keygen -o backup.key
   ```

   Muestra la clave pública (`age1...`). Mantén `backup.key` fuera del servidor.

3. Haz la copia de seguridad con cifrado y retención:

   ```sh
   casama selfhost backup --out /backups --encrypt --recipient age1... --keep 14 --keep-days 30
   ```

| Opción                 | Qué hace                                                                                       |
| ---------------------- | -------------------------------------------------------------------------------------------------- |
| `--out <folder>`       | Dónde van las carpetas de las copias de seguridad (predeterminado: `casama-backups`).                                               |
| `--encrypt`            | Cifra cada archivo con age (`postgres.dump.age`, etc.) y quita el texto sin cifrar.             |
| `--recipient <key>`    | Una clave pública de age (`age1...`) o una clave pública SSH con la que cifrar. Repítelo para añadir más.                    |
| `--keep <n>`           | Conserva solo las n copias de seguridad más recientes en `--out`.                                                         |
| `--keep-days <n>`      | Quita las copias de seguridad de más de n días. Si también usas `--keep`, una copia solo se quita cuando queda fuera de ambos.    |

`CASAMA_BACKUP_RECIPIENTS` (separados por comas) puede reemplazar a `--recipient`. La retención solo quita las carpetas con marca de tiempo que escribió la propia CLI.

### Programar las copias de seguridad

Ejecuta la copia de seguridad a diario con cron y copia la carpeta fuera de la máquina. Por ejemplo, en el crontab de un usuario que puede ejecutar Docker:

```text
30 3 * * * casama selfhost backup --dir /opt/casama --out /backups --encrypt --recipient age1... --keep 14 >> /var/log/casama-backup.log 2>&1
```

Luego sincroniza `/backups` con otro almacenamiento con tu herramienta de siempre.

### Copias de seguridad externas

La opción del instalador `--backups` arranca un contenedor `backup` que hace esto cada día, sin cron. Vuelca la base de datos, los archivos de la Biblioteca y, si quieres, los archivos de las computadoras, cifra cada archivo con age y sube la carpeta a cualquier bucket compatible con S3 (Cloudflare R2, AWS S3, Backblaze B2, MinIO). El `.env` y la clave del Vault (`vault-key`) solo se incluyen cuando `BACKUP_AGE_RECIPIENTS` está configurado, así que configúralo: sin la clave del Vault, una restauración en otra máquina pierde todos los secretos guardados. Si el cifrado falla, la carpeta se elimina y no se sube nada.

| Ajuste | Qué hace |
| --- | --- |
| `BACKUP_S3_BUCKET` | Nombre del bucket. Vacío: las copias de seguridad solo se guardan en el volumen local `backups`. |
| `BACKUP_S3_ENDPOINT` | `https://<account>.r2.cloudflarestorage.com` para R2. Vacío para AWS. |
| `BACKUP_S3_REGION` | `auto` para R2. La región del bucket para AWS. |
| `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY` | La clave del bucket. |
| `BACKUP_S3_PREFIX` | Carpeta dentro del bucket (predeterminado: `casama`). |
| `BACKUP_TIME` | `HH:MM` en UTC (predeterminado: `03:30`). |
| `BACKUP_KEEP_DAYS` | Elimina las copias de seguridad con más de esta cantidad de días (predeterminado: `30`). |
| `BACKUP_AGE_RECIPIENTS` | Claves públicas de age (`age1…`) o claves públicas SSH, separadas por comas. |
| `BACKUP_OBJECTS` | `true` para incluir los archivos de las computadoras (incrementales en un bucket, ver abajo). |
| `BACKUP_PING_URL` | Se llama después de cada copia correcta. Después de un fallo se añade `/fail`. |

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup now
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm backup list
```

**Los archivos de las computadoras son incrementales en un bucket.** Un archivo nunca cambia una vez escrito, así que cada uno se sube una sola vez, cifrado por separado, a `<prefix>/objects/`. La carpeta de cada noche guarda en su lugar `objects-manifest.txt`, con los nombres de los archivos que existían esa noche. Un archivo eliminado en el servidor pasa a `<prefix>/objects-deleted/<date>/` y se borra después de `BACKUP_KEEP_DAYS`, así que cada noche conservada se puede volver a reconstruir. Sin un bucket, cada copia de seguridad local guarda un `objects.tar.gz` completo.

Para leer una de vuelta, `fetch` descarga una noche en una carpeta que acepta [Restaurar](#restore). Con tu clave de age, descifra cada archivo y empaqueta los archivos de las computadoras en `objects.tar.gz`:

```sh
docker compose --env-file .env --env-file images.env \
  --profile backup run --rm -v "$PWD:/out" -v "$PWD/backup.key:/key:ro" backup \
  fetch 2026-11-24T03-30-00Z /out/restore --identity /key
casama selfhost restore ./restore
```

Para comprobar un volcado a mano: `age -d -i backup.key -o postgres.dump postgres.dump.age` y luego `pg_restore --list postgres.dump`.

### Restaurar

`restore` reemplaza los datos actuales por la copia de seguridad.

```sh
casama selfhost restore /backups/2026-11-11T09-30-00
# encrypted backup:
casama selfhost restore /backups/2026-11-11T09-30-00 --identity backup.key
```

Detiene la API y el worker, pone en su sitio la clave del Vault de la copia de seguridad y reinicia la base de datos para cargarla, restaura la base de datos con `pg_restore --clean` como usuario administrador de la base de datos (para que las cuentas de inicio de sesión y los secretos guardados vuelvan con sus propietarios), descomprime los archivos de las computadoras en el volumen `objects` y los archivos de la Biblioteca (`library.tar.gz`, de cualquiera de los dos tipos de copia) en el volumen `library`, y vuelve a arrancar el stack.

Si las [claves de cifrado](/self-hosting/configuration#encryption-keys) del servidor cambiaron desde la copia de seguridad, vuelve a poner el `CONTENT_ENCRYPTION_KEY` de la copia (o mantenlo en `CONTENT_ENCRYPTION_KEY_PREVIOUS`); si no, el contenido sellado seguirá siendo ilegible.

Una copia de seguridad hecha antes de que se añadiera `vault-key` no tiene clave. Se restaura bien en la máquina de la que vino; en una máquina nueva, los secretos guardados (claves de modelos, inicios de sesión de apps) tienen que volver a escribirse.

`restore` no toca `.env`. Para restaurar en una máquina nueva:

1. Instala la misma versión en la máquina nueva (consulta [Instalar en un servidor](/self-hosting/server)).
2. Copia el archivo `env` de la copia de seguridad a `.env` (descífralo primero con `age -d -i backup.key -o .env env.age` si está cifrado).
3. Ejecuta `./install.sh` en la carpeta de instalación. Conserva ese `.env`, así que el nuevo stack usa las mismas claves. Tu licencia se va contigo a la máquina nueva: consulta [Pasar a una computadora nueva](/self-hosting/licenses#moving-to-a-new-computer).
4. Ejecuta `casama selfhost restore <backup-folder>`.

::: warning Prueba tus restauraciones
La copia de seguridad contiene la base de datos, los archivos de las computadoras y `.env`. No incluye los demás volúmenes de Docker (por ejemplo `db-config`, que guarda la propia configuración de la base de datos, o los certificados de Caddy). De vez en cuando, restaura en una máquina de repuesto y comprueba que puedes iniciar sesión, que los bots responden con sus claves de modelos guardadas y que una computadora se reactiva con sus archivos.
:::

## Monitoreo

El perfil `monitoring` añade Prometheus, node-exporter y un panel de Grafana.

1. Actívalo:

   ```sh
   ./install.sh --monitoring
   ```

   O añade el perfil a un stack en marcha:

   ```sh
   docker compose --env-file .env --env-file images.env --profile monitoring up -d
   ```

2. Grafana escucha en `127.0.0.1:3001` en el servidor. Desde tu computadora, abre un túnel SSH:

   ```sh
   ssh -L 3001:127.0.0.1:3001 you@casama.example.com
   ```

3. Abre `http://localhost:3001` e inicia sesión como `admin` con el `GRAFANA_ADMIN_PASSWORD` de `.env`. El panel **Casama overview** ya viene preparado.

Prometheus guarda 30 días de datos y no se publica en el host. Recoge las métricas de `/metrics` de la API dentro del stack con `METRICS_TOKEN`, y de node-exporter para las métricas del host.

### Métricas

La API sirve las métricas de Prometheus en `/metrics` con un token de portador (`METRICS_TOKEN`). Caddy no enruta `/metrics`, así que solo es accesible dentro del stack. Los valores se calculan a partir de Postgres en cada recogida.

| Métrica                                  | Qué mide                                        |
| --------------------------------------- | ------------------------------------------------------- |
| `casama_runs_15m`                       | Ejecuciones creadas en los últimos 15 minutos, por estado          |
| `casama_run_failure_ratio_15m`          | Ejecuciones fallidas sobre las ejecuciones terminadas, últimos 15 minutos       |
| `casama_time_to_first_token_seconds`    | Del inicio de la ejecución al primer token del modelo, p50 y p95, última hora  |
| `casama_computer_start_seconds`         | Tiempo de arranque o reactivación de las computadoras, p50 y p95, última hora     |
| `casama_computers`                      | Computadoras por estado                                      |
| `casama_cost_per_run_usd`               | Costo promedio de las ejecuciones completadas, última hora               |
| `casama_queue_depth`                    | Flujos en cola y en ejecución, por cola                  |
| `casama_http_requests_total`            | Respuestas de la API por estado                                 |
| `casama_http_request_seconds_sum`, `_count` | Tiempo total de respuesta de la API y respuestas cronometradas         |

### Alertas

Las reglas de alerta del perfil:

| Alerta                          | Se dispara cuando                                                         | Gravedad |
| ------------------------------ | ------------------------------------------------------------------ | -------- |
| `CasamaRunFailuresHigh`        | Más del 5% de las ejecuciones fallaron en 15 minutos (al menos 20 terminadas), durante 5 minutos | page (urgente)     |
| `CasamaSandboxMemoryHigh`      | Un host está por encima del 85% de memoria durante 10 minutos                          | page (urgente)     |
| `CasamaTimeToFirstTokenSlow`   | El p95 del tiempo hasta el primer token está por encima de 3 segundos durante 15 minutos          | warn (advertencia)     |
| `CasamaQueueBacklog`           | Hay más de 200 ejecuciones esperando, durante 10 minutos                     | warn (advertencia)     |
| `CasamaApiDown`                | Prometheus no puede recoger las métricas de la API durante 2 minutos                      | page (urgente)     |
| `CasamaDiskFilling`            | Un disco está lleno en más del 85% durante 15 minutos                             | page (urgente)     |

El perfil incluye Alertmanager. Configura `ALERT_EMAIL` en `.env` y las alertas se envían ahí por correo, a través del mismo servidor SMTP que los correos de inicio de sesión (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`, enviados desde `SMTP_ADMIN_EMAIL`). Sin `ALERT_EMAIL`, las alertas solo aparecen en Prometheus.

### Límites que mantienen el servidor en pie

- **Memoria de las computadoras de los bots:** el instalador configura `COMPUTER_HOST_MEMORY_GB` con la memoria de la máquina menos 4 GB (como mínimo 2 GB), si todavía no está configurado. Por encima, una computadora espera para arrancar con `capacity_full` en lugar de dejar sin recursos a la base de datos. Cambia el número en `.env`; una computadora sin tamaño registrado cuenta como `COMPUTER_MEMORY_MB` (2,048 de forma predeterminada). Consulta [Capacidad del servidor](#server-capacity).
- **Registros:** cada contenedor de Casama guarda como máximo 5 archivos de registro de 20 MB, y cada computadora de bot 3 de 10 MB.
- **El estado del worker:** el contenedor del worker no está sano cuando su tic de cada minuto lleva 3 minutos sin ejecutarse; `casama selfhost status` lo muestra.
- **Disco por computadora:** sin tope en el almacenamiento normal de Docker. Un límite estricto necesita cuotas de proyecto de XFS en el host del sandbox; `CasamaDiskFilling` avisa antes de que el disco se llene.

### Capacidad del servidor

El worker toma muestras del host cada 5 minutos: memoria libre, carga, uso del disco y la memoria que ocupan las computadoras de los bots en ejecución. Las muestras se guardan 90 días.

En **Ajustes → Consola de administración**, la tarjeta **Capacidad del servidor** muestra la memoria de las computadoras frente a `COMPUTER_HOST_MEMORY_GB`, la memoria libre, el disco y la carga, el pico diario de los últimos 30 días, los arranques de computadoras rechazados y cuántas semanas faltan para que se llene con la tendencia actual. Sin presupuesto, dice “Set COMPUTER_HOST_MEMORY_GB on the server to measure computers against its room.”

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-capacity-v2-light.webp" alt="The Server capacity card: computers memory against the budget, free memory, disk and load, and a 30-day daily peak chart"><img class="shot-dark" src="/screens/admin-capacity-v2-dark.webp" alt=""><figcaption>The Server capacity card.</figcaption></figure>

Los propietarios de la instancia (`INSTANCE_ADMIN_EMAILS` o, si no, la primera cuenta) reciben alertas en el buzón de la app, por push y por correo (Resend o SMTP), cada tipo como máximo una vez al día:

| Alerta          | Cuándo                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| Aviso anticipado  | El pico diario de las computadoras superó el 60% del presupuesto en 3 de los últimos 7 días |
| Lleno           | Se rechazó el arranque de una computadora porque el presupuesto estaba lleno                 |
| Poca memoria     | Memoria libre del host por debajo de 1.5 GB durante 10 minutos                             |
| Disco           | El disco está lleno en más del 80%                                                |

Estas alertas no necesitan el perfil de monitoreo. Para recibirlas por push hace falta el propio `FCM_SERVICE_ACCOUNT` del servidor; en un servidor vinculado con Casama Link pero sin él, solo llegan al buzón y por correo.

### La consola de administración

Los propietarios de la instancia ven un resumen del estado en **Ajustes → Consola de administración**: la base de datos, el worker, el supervisor del sandbox, el relé de la vista en vivo, las computadoras personales, el correo, el reporte de errores, la licencia y la telemetría, cada uno con si está configurado y funciona bien, más la tarjeta [Capacidad del servidor](#server-capacity).

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-health-v2-light.webp" alt="The Services health list: database, worker, sandbox supervisor, live view relay, email and error reporting, each marked OK"><img class="shot-dark" src="/screens/admin-health-v2-dark.webp" alt=""><figcaption>Services, Health: each part of the server and whether it is running.</figcaption></figure>

La tarjeta **Usage margin** (margen de uso) es para un servidor que cobra créditos por sus propias claves (`BILLING_ENABLED`). Para 7, 30 o 90 días, muestra lo que se cobró, lo que los proveedores le cobraron al servidor (incluida la comisión del 5.5% de OpenRouter) y el margen. Lo desglosa por tipo y para los 20 espacios de trabajo principales. El tiempo de computadora cuenta a la tarifa del proveedor de `COMPUTER_RATES` (en tu propio host de Docker, configúrala con lo que te cuesta la máquina; Admin → Pricing (precios) solo cambia lo que se cobra a los espacios de trabajo). La búsqueda web con los proveedores propios del servidor y el uso devuelto por ejecuciones fallidas cuentan como costo aunque no se cobre nada por ellos. Todo lo cobrado sin un costo registrado (filas antiguas) aparece aparte y queda fuera del margen. Las mismas cifras se obtienen con `GET /v1/admin/margin?days=30`.

Con **Ajustes > Mostrar el uso en las respuestas** activado, el desglose de una respuesta para un propietario de la instancia también muestra el costo del servidor y el margen de esa respuesta, también en cada línea. Nadie más recibe estas cifras: la API las omite, y los miembros no pueden leer la columna de costo de la tabla de uso.

### Modelos de decisión

Un modelo de decisión no escribe; responde comprobaciones cortas de sí o no en mucho menos de un segundo, y Casama puede consultarlo junto a sus propias reglas (D-454). Cada uso está **desactivado** hasta que lo configures, y no cambia nada para nadie mientras esté desactivado o en modo sombra. Necesita la clave compartida de OpenRouter del servidor (`CLOUD_MODEL_UPSTREAM_KEY`); sin ella, sigue desactivado.

| Uso | Qué hace cuando está activado |
|---|---|
| `scan_gate` | Termina una revisión de avisos sin el modelo cuando el correo, el calendario y los elementos del tablero nuevos claramente no tienen nada que valga la pena contar (como máximo 3 seguidas por bot) |
| `reply_check` | Envía la respuesta de una ejecución corta a la comprobación existente de “¿dice que hizo más de lo que hizo?” cuando parece que sí; se salta el paso de memoria cuando claramente no hay nada que recordar; cuenta un “eso está mal” claro como corrección para el aprendizaje de habilidades |
| `push_score` | Guarda para el siguiente resumen una sugerencia normal que probablemente la persona no quiera ver ahora. Las urgentes nunca se guardan |
| `tool_gate` | Convierte en una solicitud de aprobación una acción saliente que no coincide con lo que pidió la persona. Solo añade solicitudes, y no toca el acceso total |
| `long_run` | Le dice a una ejecución que se repite una y otra vez que entregue lo que tiene, antes de tiempo |
| `effort` | Permite que un mensaje de chat sencillo piense con poco esfuerzo |
| `watcher_gate` | No inicia ninguna ejecución para un cambio de un seguimiento que claramente no cumple su condición |

Cada uso está en `off`, `shadow` (se consulta a los modelos en sombra y sus respuestas se registran junto a lo que pasó de verdad, sin que nada actúe según ellas) u `on` (actúan las respuestas seguras del modelo elegido). Configúralos con `GET` y `PUT /v1/admin/decisions` (solo el propietario); `GET /v1/admin/decisions/results?days=14` muestra, por modelo y por umbral de 0.05 a 0.95, sobre cuántos habría actuado y cuántos de esos estaban mal. El registro guarda las respuestas como números, nunca el contenido, durante 90 días.

Primero añade cada modelo que uses a la lista de permitidos de tu clave de OpenRouter, si tiene una. Las llamadas en sombra se registran sin costo para los espacios de trabajo; las llamadas de un uso activado se cobran como las demás llamadas en segundo plano cuando `BILLING_ENABLED` está configurado.

### Testimonios

En **Ajustes → Consola de administración → Testimonios**, el propietario de la instancia guarda citas cortas de personas reales sobre el servicio del servidor, cada una con lo que la persona aceptó, palabra por palabra. Una cita solo se muestra cuando está **Publicada**, y solo donde tú elijas: la pantalla de inicio de sesión y la pantalla de planes de la app (al menos dos citas publicadas, o no se muestra nada), y cualquier sitio web que crees a partir del `GET /v1/testimonials` público (sin iniciar sesión, en caché durante una hora; devuelve la cita, el nombre y el cargo que se muestran, las estrellas, de dónde viene y una etiqueta, nunca correos, cuentas ni el registro del consentimiento).

- Una cita no se puede publicar sin el texto del consentimiento, ni mientras sus palabras empiecen por `[PLACEHOLDER`.
- **Retirado** la quita y conserva el registro del consentimiento (la copia de la app se actualiza en menos de un día); Eliminar la quita para siempre. Una cita retirada solo vuelve con un nuevo consentimiento, y nunca mientras se elimina su cuenta. Eliminar una cuenta retira al instante las citas ligadas a ella.
- Quien haya recibido algo a cambio de una cita (meses gratis, un descuento ligado a la reseña) recibe una etiqueta, como “Recibió un descuento”.
- La app también puede preguntarles a las personas “¿Te gusta Casama? Cuéntanoslo en una frase.” después de un buen momento. Está desactivado hasta que actives la marca remota `testimonial_ask` en [Ajustes remotos de la app](#remote-app-settings). Lo que envían las personas llega como borrador (uno por persona cada 90 días) y nunca se muestra por sí solo.

### Ajustes remotos de la app

En Ajustes → Consola de administración → **Ajustes de la app**, el propietario de la instancia puede cambiar todas las apps instaladas sin publicar una versión. Los ajustes están en JSON:

```json
{
  "min_versions": { "ios": "0.9.0", "android": "0.9.0" },
  "update_urls": { "ios": "https://apps.apple.com/app/…", "android": "https://play.google.com/store/apps/details?id=…" },
  "maintenance": null,
  "announcements": [
    { "id": "spring-update", "title": "New: routine ideas", "body": "Start a routine from an idea.", "level": "info",
      "url": "https://casama.ai/changelog", "ends_at": "2026-12-01T00:00:00Z", "platforms": ["ios", "android"] }
  ],
  "flags": { "new_home": true }
}
```

- `min_versions`: las apps más antiguas que esta versión en una plataforma muestran **Hora de actualizar Casama** en lugar de la app, con un botón **Actualizar** que lleva a `update_urls` de esa plataforma. Plataformas: `ios`, `android`, `macos`, `windows`, `linux`, `web`.
- `maintenance`: `{ "message": "Back at 3 pm UTC." }` cubre todas las apps con ese mensaje hasta que vuelva a ser `null`.
- `announcements`: hasta 10 avisos. Cada uno tiene un `id`, un `title`, un `body` opcional, `url`, `level` (`info` o `warning`), un intervalo de tiempo, `platforms` y `min_version` / `max_version`. Un aviso descartado sigue descartado en ese dispositivo.
- `flags`: interruptores de activado/desactivado que la app lee por nombre.
- `links` (D-372): reemplaza por nombre un enlace que abre la app. Los valores deben ser `https://`; un nombre que no incluyas conserva el enlace propio de la app. Nombres: `status`, `docs`, `terms`, `privacy`, `domain_terms`, `chatgpt_usage`, `openrouter_keys`, `gemini_keys`, `composio_keys`, `pipedream_keys`, `manage_subscription_app_store`, `manage_subscription_play`, `docker_linux`, `docker_mac_arm64`, `docker_mac_amd64`, y el video de introducción (D-459): `intro_video` (el video en 16:9), `intro_video_vertical` (la versión en 9:16 para teléfonos en vertical; sin ella, los teléfonos reproducen `intro_video`), e `intro_video_youtube` / `intro_video_youtube_vertical` (**Ver en YouTube** en el reproductor). Un enlace de video que termina en `.mp4`, `.m4v`, `.mov`, `.webm` o `.m3u8` se reproduce en el reproductor propio de la app; cualquier otro enlace, como una página de YouTube, se abre en el navegador. La marca `intro_video` configurada en `false` oculta la fila del video en los chats nuevos.
- `prompts` (D-372): los prompts listos para usar de la extensión de Chrome, por nombre: `selection.explain`, `selection.summarize`, `selection.translate`, `selection.rewrite` (el menú del clic derecho) y `write.draft`, `write.rewrite`, `write.shorten`, `write.reply` (al escribir en un cuadro de texto). Hasta 40, de 1 a 1,000 caracteres cada uno.
- `quick_reactions` (D-372): los 1 a 8 emojis que se ofrecen primero al reaccionar a un mensaje.
- `crash_reporter` (D-417): qué reportero de fallos ejecutan las apps, `sentry`, `crashlytics`, `posthog` o `none`, como `default` y por plataforma, por ejemplo `{ "default": "sentry", "android": "crashlytics" }`. Las apps lo adoptan en su siguiente inicio. Consulta [Qué reportero de fallos se ejecuta](/self-hosting/configuration#which-crash-reporter-runs).

El servidor añade `names` (nombres visibles para las apps de las llamadas a herramientas y los proveedores de DNS) a lo que envía; no es algo que configures tú. Las apps más antiguas ignoran todos los campos que no conocen.

**Textos de los correos** (D-372), junto a Ajustes de la app, cambia el texto de los correos de bienvenida (`welcome`, `first_bot_nudge`, `week_one_tips`, `come_back`) y del resumen de la galería (`gallery_digest`): por tipo, un `subject` opcional, `preheader` (`{count}` es la cantidad de elementos nuevos en un resumen), `title`, `intro` (de 1 a 8 párrafos, después del saludo “Hi …,”) y `button`. La hoja se abre con el texto integrado; un campo que quites vuelve a él. Los enlaces, el saludo, la lista de elementos de un resumen y los correos de facturación y de dominios se quedan como los escribe Casama.

Las apps leen los ajustes sin iniciar sesión (`GET /v1/app-config`), cada media hora y cada vez que vuelven a primer plano, y guardan la última copia para cuando no tienen conexión.

### Endpoints de estado

| Endpoint    | Qué comprueba                                                     |
| ----------- | ------------------------------------------------------------------ |
| `/healthz`  | El proceso de la API responde. Siempre `200` mientras está en marcha.               |
| `/readyz`   | La API puede llegar a la base de datos. Si no, `503` con `"degraded"`. |

El supervisor tiene su propio `/healthz` en el puerto 8788, dentro del stack.

## Registros

```sh
casama selfhost logs -f                       # api and worker
casama selfhost logs migrate                  # database migrations
casama selfhost logs -f supervisor egress     # computers and their internet access
casama selfhost logs auth                     # Supabase Auth: sign-in and email
```

`logs` muestra las últimas 200 líneas de cada servicio; `-f` las sigue. La API, el worker, el supervisor y el proxy de salida escriben líneas JSON, un evento cada una. El proxy de salida registra cada conexión saliente que hace una computadora.

Para ver las computadoras de los bots, que se ejecutan fuera de Compose:

```sh
docker ps --filter name=casama-c-
```

Configura el nivel de detalle de la API y el worker con `LOG_LEVEL` (consulta [Telemetría y observabilidad](/self-hosting/configuration#telemetry-and-observability)). Para las trazas a nivel de ejecución, usa Langfuse o un colector de OpenTelemetry (consulta [Telemetría y observabilidad](/self-hosting/configuration#telemetry-and-observability)).

## Reenvío del registro de auditoría

El reenvío del registro de auditoría transmite el registro de auditoría de cada espacio de trabajo a tus propios sistemas. Es una función para empresas: necesita una clave de licencia que incluya `audit_forwarding`. Sin ella, los endpoints responden `402`.

Los propietarios y administradores de un espacio de trabajo gestionan los reenvíos a través de la API en `/v1/orgs/{id}/audit-forwarders` (`GET` para listarlos, `POST` para añadir uno, `DELETE /{forwarder_id}` para quitarlo). Cada reenvío envía a un destino:

| `kind`    | `config`                                                         | `secret`                                                         |
| --------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `webhook` | `url`                                                            | Obligatorio: el secreto de firma                                     |
| `otlp`    | `url` (Casama hace POST a `<url>/v1/logs`)                          | Opcional: JSON con encabezados extra, por ejemplo un token de autenticación       |
| `s3`      | `bucket`; opcionales `endpoint`, `region` (predeterminado: `us-east-1`), `prefix` (predeterminado: `casama-audit`) | Obligatorio: `{"access_key_id":"...","secret_access_key":"..."}` |

Por ejemplo, un webhook firmado:

```sh
curl -X POST https://casama.example.com/v1/orgs/$ORG_ID/audit-forwarders \
  -H "authorization: Bearer $TOKEN" -H "content-type: application/json" \
  -d '{"kind":"webhook","config":{"url":"https://siem.example.com/casama"},"secret":"a-long-random-secret"}'
```

`$TOKEN` es el token de acceso de un administrador con sesión iniciada (consulta [API](/develop/api)). Añade `"from":"start"` para enviar todo el historial en lugar de empezar desde ahora.

Cómo funciona el envío:

- El worker hace una pasada cada minuto y envía las filas nuevas en orden, en lotes de hasta 500.
- **Webhook:** JSON `{forwarder_id, events}` con un encabezado `X-Casama-Signature: t=<unix>,v1=<hex>`, el HMAC-SHA256 de `<t>.<body>` con tu secreto.
- **OTLP:** cada fila se convierte en un registro de log bajo `service.name=casama`, con el ámbito `casama.audit`.
- **S3:** un objeto JSON Lines por lote en `<prefix>/<workspace>/YYYY/MM/DD/<ms>-<first id>.jsonl`, con estilo de ruta, así que funcionan AWS S3, R2 y MinIO.
- El envío es de al menos una vez. Un lote fallido se queda donde está (el `last_error` del reenvío dice por qué) y se vuelve a enviar en la siguiente pasada.

Los secretos se guardan en Supabase Vault.

## Escalado

**Concurrencia del worker.** `RUN_CONCURRENCY` (predeterminado: `20`) es cuántas ejecuciones procesa un worker a la vez. Súbelo en una máquina más grande y luego ejecuta `casama selfhost up`. El worker abre hasta `RUN_CONCURRENCY + 5` conexiones a la base de datos. Vigila `casama_queue_depth` y la alerta `CasamaQueueBacklog` para saber cuándo necesitas más.

**Tamaño de las computadoras.** `COMPUTER_MEMORY_MB` (predeterminado: `2048`) fija la memoria de cada computadora nueva. Cada computadora también recibe 1 CPU, 512 procesos, un `/tmp` de 1 GB y 512 MB de memoria compartida. Calcula la memoria del host como unos 2 GB por computadora en ejecución, más el propio stack.

**Grupo en espera.** `WARM_POOL_SIZE` mantiene esa cantidad de computadoras sin escritorio iniciadas y sin asignar, para que una computadora nueva arranque en segundos en lugar de tener que iniciarse desde cero. Una computadora nueva con el tamaño predeterminado toma una, y el grupo se vuelve a llenar después de cada asignación y cada minuto. Las computadoras de escritorio y las de tamaño personalizado siempre arrancan en frío. Cada miembro del grupo usa memoria mientras espera. Solo funciona con el proveedor Docker.

**Computadoras inactivas.** El worker suspende las computadoras después de 5 minutos sin actividad, así que solo las computadoras en uso ocupan memoria y CPU. Las terminales abiertas, los comandos en ejecución y los espectadores en vivo mantienen activa una computadora. Con el proveedor Docker, una computadora suspendida conserva su carpeta personal en el disco durante 24 horas (`COMPUTER_WARM_HOURS`), así que se reactiva en pocos segundos; después de eso, o antes si el disco tiene menos del 25% libre, su carpeta personal se archiva en el almacenamiento de objetos y se elimina. Con menos del 10% libre, las suspensiones archivan de inmediato. `COMPUTER_WARM_SLEEP=off` archiva en cada suspensión, como antes.

### Ejecutar las computadoras en otro host

En un servidor público, mantén el código no confiable y el socket de Docker fuera de la máquina que tiene tus datos. El supervisor, el proxy de salida y el relé TURN deben ejecutarse juntos en el host de las computadoras: el supervisor conecta el proxy y el relé a la red de cada computadora por el nombre del contenedor.

1. En el host de las computadoras, descomprime la misma versión y copia `.env` e `images.env` del host de la app.
2. En el archivo compose del host de las computadoras, publica el puerto del supervisor solo en la interfaz privada, por ejemplo en `services.supervisor`:

   ```yaml
   ports:
     - "10.0.0.2:8788:8788"
   ```

3. Descarga y arranca solo esos servicios:

   ```sh
   docker compose --env-file .env --env-file images.env pull supervisor egress turn
   docker compose --env-file .env --env-file images.env up -d supervisor egress turn
   ```

4. En ambos hosts, configura `TURN_PUBLIC_HOST` con un nombre que apunte al host de las computadoras, y abre ahí el 3478 (UDP y TCP).
5. En el host de la app, el archivo compose configura `SUPERVISOR_URL: http://casama-selfhost-supervisor:8788` en el bloque compartido `x-casama`. Cámbialo por la dirección privada del host de las computadoras (`http://10.0.0.2:8788`) y luego detén y quita los servicios locales `supervisor`, `egress` y `turn`.
6. Conecta los dos hosts por una red privada o WireGuard. El supervisor comprueba `SUPERVISOR_TOKEN` en cada llamada, pero nunca debería ser accesible desde internet.

Con las computadoras en otro host, sus archivos están en el volumen `objects` de ese host. Haz la copia de seguridad ahí, o cambia a [almacenamiento de objetos S3](/self-hosting/configuration#object-storage) para que ambos hosts vean el mismo almacén. Añade el node-exporter del host de las computadoras a tus ajustes de Prometheus para recibir sus alertas de memoria.

## Kubernetes

Hay un chart de Helm previsto para una versión posterior. Hoy, un servidor autoalojado funciona con Docker Compose.

## Cuentas inactivas

**Administración → Resumen → Cuentas inactivas** configura cada paso de la regla de cuentas sin uso en **Desactivado**, **Reportar** o **Activado**. Todo está en **Desactivado** de forma predeterminada. **Reportar** solo cuenta lo que pasaría. **Activado** actúa 14 días después de que pulses **Enviar un correo a todos sobre la regla**. La tarea se ejecuta a diario a las 04:05 UTC. Una limpieza diaria de los archivos de las computadoras también quita las subidas a medio escribir y los archivos sin referencias; se niega a ejecutarse si fuera a eliminar más de la mitad del almacén. Consulta [Cuentas inactivas](/guide/privacy#inactive-accounts) para ver la regla.

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Configuración](/self-hosting/configuration)
- [Proveedores de computadoras](/self-hosting/computers)
- [Solución de problemas](/self-hosting/troubleshooting)
- [CLI](/develop/cli)
- [API](/develop/api)
