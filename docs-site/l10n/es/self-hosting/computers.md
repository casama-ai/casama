# Proveedores de computadoras

Cada bot puede tener su propia computadora Linux: una shell, archivos, un navegador y, con la imagen de escritorio, una pantalla que puedes ver en vivo. El supervisor del sandbox crea estas computadoras a través de un **proveedor**. El proveedor predeterminado las ejecuta como contenedores Docker en tu servidor. También puedes ejecutarlas en E2B, Daytona, Novita, Kubernetes, Incus, Boat o Railway, en Casama Cloud a través de Casama Link, o en las propias máquinas de las personas a través de la app complementaria de escritorio.

Esta página cubre la configuración y los ajustes de cada proveedor, las imágenes de computadora, el proxy de salida, el relé TURN para la vista en vivo y los límites de recursos. Para saber qué hacen las computadoras por los bots, consulta [Computadoras](/guide/computers).

## Cómo encajan los proveedores

La API y el worker hablan con un solo supervisor (`SUPERVISOR_URL`, `SUPERVISOR_TOKEN`). El supervisor guarda el almacén de objetos y el secreto del que se derivan los tokens de cada computadora, así que todos los proveedores se ejecutan dentro de él:

- **Docker** se ejecuta en el propio host de Docker del supervisor. Se configura cuando es el proveedor predeterminado.
- **Los proveedores alojados** (E2B, Daytona, Novita, Kubernetes, Incus, Boat, Railway) se activan con sus ajustes en el supervisor. Cada uno inicia la propia imagen de computadora de Casama con `computerd` dentro, así que los archivos, los comandos, los puntos de control, la suspensión y reactivación y la vista en vivo funcionan igual en todas partes.
- **Casama Cloud** (`casama-cloud`) se configura en la API y el worker, no en el supervisor. Consulta [Computadoras de Casama Link](#casama-link-computers).
- **Las propias máquinas de las personas** (`local`) se conectan a través de la app complementaria de escritorio. Está activado de forma predeterminada (`LOCAL_COMPUTERS`). Consulta [Tu propia computadora](/guide/companion).

Cada computadora registra su proveedor al crearse. `DEFAULT_PROVIDER` en el supervisor decide a dónde van las computadoras que piden el predeterminado (`docker`), que es lo que hacen las apps. Una computadora creada con la API puede indicar otro proveedor en su campo `provider`, siempre que ese proveedor esté configurado en el supervisor.

::: warning Los ajustes van en el supervisor
El archivo compose incluido solo pasa los ajustes de Docker al servicio `supervisor`. Para usar un proveedor alojado, añade sus ajustes a `services.supervisor.environment` en el archivo compose de tu carpeta de instalación (consulta [Ajustes avanzados](/self-hosting/configuration#advanced-settings)) y luego ejecuta `casama selfhost up`.
:::

Para enviar cada computadora nueva a un proveedor alojado, configura sus ajustes y `DEFAULT_PROVIDER`, por ejemplo:

```yaml
# the compose file, under services.supervisor.environment
DEFAULT_PROVIDER: e2b
E2B_API_KEY: ${E2B_API_KEY:-}
```

Con un proveedor alojado como predeterminado, el supervisor no configura Docker en absoluto, así que no necesita el socket de Docker. El supervisor no arranca si `DEFAULT_PROVIDER` indica un proveedor que no está configurado.

## Docker

Es el predeterminado. Cada computadora es un contenedor llamado `casama-c-<id>` con su propio volumen para `/home/casama` y su propia red interna de Docker. El supervisor se une a esa red para llegar a `computerd`, el proxy de salida se une para dar acceso a internet a la computadora, y el relé TURN se une a las redes de las computadoras de escritorio para la vista en vivo.

Cada contenedor se ejecuta con:

- el usuario `1000:1000`, un sistema de archivos raíz de solo lectura y `/tmp` como sistema de archivos en memoria de 1 GB;
- todas las capacidades de Linux eliminadas y `no-new-privileges`;
- límites de CPU, memoria (el swap tiene el mismo tope) y 512 procesos;
- `HTTP_PROXY` y `HTTPS_PROXY` apuntando al proxy de salida con credenciales propias de cada computadora.

### gVisor en Linux

Con gVisor (`runsc`), cada computadora tiene un kernel en espacio de usuario entre ella y el host. El instalador configura `SANDBOX_RUNTIME=runsc` en la primera ejecución cuando `docker info` muestra `runsc`. Para añadirlo más tarde, instala gVisor, regístralo en Docker, configura `SANDBOX_RUNTIME=runsc` en `.env` y ejecuta `casama selfhost up`. Las computadoras lo adoptan la próxima vez que arrancan.

### Ajustes de Docker

| Nombre                      | Valor predeterminado en Compose                         | Qué hace                                                                 |
| ------------------------- | --------------------------------------- | ---------------------------------------------------------------------------- |
| `SANDBOX_RUNTIME`         | Lo configura el instalador                    | Runtime de Docker para las computadoras (`runsc` para gVisor). Vacío: el predeterminado de Docker.  |
| `COMPUTER_IMAGE_HEADLESS` | `CASAMA_IMAGE_COMPUTER_HEADLESS` de `images.env` | Imagen para las computadoras sin escritorio.                        |
| `COMPUTER_IMAGE_DESKTOP`  | `CASAMA_IMAGE_COMPUTER_DESKTOP` de `images.env`  | Imagen para las computadoras de escritorio.                          |
| `COMPUTER_MEMORY_MB`      | `2048`                                  | Memoria para cada computadora nueva.                                                |
| `COMPUTER_CPUS`           | `1` (Compose no lo pasa)             | CPU para cada computadora nueva.                                                  |
| `COMPUTER_BURST_CPUS`     | `2`                                     | CPU que una computadora puede usar mientras la máquina las tiene libres; cuando está ocupada, la parte de cada computadora sigue dependiendo de su tamaño. Con 2, el navegador arranca unas tres veces más rápido con gVisor. |
| `WARM_POOL_SIZE`          | `0`                                     | Computadoras sin escritorio ya iniciadas que se mantienen a la espera. Consulta [Escalado](/self-hosting/operations#scaling). |
| `DOCKER_SOCKET`           | `/var/run/docker.sock`                  | El socket de Docker que usa el supervisor.                                       |
| `EGRESS_CONTAINER`        | `casama-selfhost-egress`                         | Nombre del contenedor del proxy de salida.                                          |
| `EGRESS_CONTROL_URL`      | `http://casama-selfhost-egress:3129`             | La API de control del proxy de salida.                                              |
| `EGRESS_CONTROL_TOKEN`    | Generado                               | Token para la API de control.                                                   |
| `TURN_CONTAINER`          | `casama-selfhost-turn`                           | Nombre del contenedor del relé TURN.                                            |
| `SUPERVISOR_CONTAINER`    | `casama-selfhost-supervisor`                     | El nombre del propio contenedor del supervisor, para que pueda unirse a las redes de las computadoras.       |
| `COMPUTER_TOKEN_SECRET`   | Generado                               | Deriva los tokens de cada computadora. No lo cambies en un servidor en funcionamiento.         |

Compose nombra los contenedores del proxy de salida, del relé TURN y del supervisor con un prefijo, `CASAMA_CONTAINER_PREFIX` (predeterminado: `casama-selfhost`), y los contenedores, redes y volúmenes de las computadoras de los bots también lo usan (`NAME_PREFIX` en el supervisor). Para ejecutar dos stacks de Casama en un mismo host de Docker, dale al segundo su propio prefijo y sus propios puertos en su `.env`.

## E2B

Ejecuta las computadoras como sandboxes de E2B a partir de plantillas creadas con las imágenes de Casama.

1. Crea las plantillas de E2B a partir de la imagen sin escritorio (y la imagen de escritorio para la vista en vivo), con `computerd` como comando de inicio. Llámalas `casama-computer-headless` y `casama-computer-desktop`, o configura los nombres de abajo.
2. Añade los ajustes al supervisor y ejecuta `casama selfhost up`.

| Nombre                    | Predeterminado                     | Qué hace                    |
| ----------------------- | --------------------------- | ------------------------------- |
| `E2B_API_KEY`           | (vacío)                     | Activa el proveedor.          |
| `E2B_API_URL`           | `https://api.e2b.app`       | Dirección de la API de E2B.                |
| `E2B_TEMPLATE_HEADLESS` | `casama-computer-headless`  | Plantilla para las computadoras sin escritorio. |
| `E2B_TEMPLATE_DESKTOP`  | `casama-computer-desktop`   | Plantilla para las computadoras de escritorio.  |

## Daytona

Ejecuta las computadoras a partir de snapshots de Daytona creados con las imágenes de Casama.

| Nombre                         | Predeterminado                         | Qué hace                     |
| ---------------------------- | ------------------------------- | -------------------------------- |
| `DAYTONA_API_KEY`            | (vacío)                         | Activa el proveedor.           |
| `DAYTONA_API_URL`            | `https://app.daytona.io/api`    | Dirección de la API de Daytona.             |
| `DAYTONA_ORGANIZATION_ID`    | (vacío)                         | Tu organización de Daytona.       |
| `DAYTONA_SNAPSHOT_HEADLESS`  | `casama-computer-headless`      | Snapshot para las computadoras sin escritorio. |
| `DAYTONA_SNAPSHOT_DESKTOP`   | `casama-computer-desktop`       | Snapshot para las computadoras de escritorio.  |

## Novita

Novita Agent Sandbox es compatible con E2B: crea las plantillas a partir de las imágenes igual que para E2B.

| Nombre                       | Predeterminado                            | Qué hace                     |
| -------------------------- | ---------------------------------- | -------------------------------- |
| `NOVITA_API_KEY`           | (vacío)                            | Activa el proveedor.           |
| `NOVITA_API_URL`           | `https://api.sandbox.novita.ai`    | Dirección de la API de Novita.              |
| `NOVITA_TEMPLATE_HEADLESS` | `casama-computer-headless`         | Plantilla para las computadoras sin escritorio. |
| `NOVITA_TEMPLATE_DESKTOP`  | `casama-computer-desktop`          | Plantilla para las computadoras de escritorio.  |

## Proveedores basados en imágenes

Kubernetes, Incus, Boat y Railway ejecutan las imágenes de computadora directamente desde un registro. Comparten dos ajustes:

| Nombre                    | Predeterminado                                          | Qué hace                    |
| ----------------------- | ------------------------------------------------ | ------------------------------- |
| `HOSTED_IMAGE_HEADLESS` | `ghcr.io/casama-ai/computer-headless:latest`    | Imagen para las computadoras sin escritorio.   |
| `HOSTED_IMAGE_DESKTOP`  | `ghcr.io/casama-ai/computer-desktop:latest`     | Imagen para las computadoras de escritorio.    |

Si creas tus propias imágenes, súbelas a un registro del que estos proveedores puedan descargarlas y configura ambos ajustes.

### Kubernetes

Un pod por computadora, creado en un namespace a través de la API de Kubernetes. Dentro del clúster, el supervisor usa su cuenta de servicio y llega a los pods por IP; desde fuera, usa el proxy de pods del servidor de la API.

| Nombre                     | Predeterminado                         | Qué hace                                                         |
| ------------------------ | ------------------------------- | -------------------------------------------------------------------- |
| `K8S_NAMESPACE`          | (vacío)                         | Activa el proveedor: el namespace para los pods de las computadoras.             |
| `K8S_API_URL`            | El servidor de la API dentro del clúster       | Dirección del servidor de la API, cuando el supervisor se ejecuta fuera del clúster.   |
| `K8S_TOKEN`              | El token de la cuenta de servicio del pod | Token de portador para el servidor de la API.                                    |
| `K8S_CA_FILE`            | La CA de la cuenta de servicio del pod    | Archivo del certificado de la CA para el servidor de la API.                             |
| `K8S_IMAGE_PULL_SECRET`  | (vacío)                         | Secreto para descargar imágenes en los pods de las computadoras.                                |
| `K8S_RUNTIME_CLASS`      | (vacío)                         | Clase de runtime para los pods de las computadoras, por ejemplo gVisor o Kata.        |

El supervisor necesita `create`, `get`, `list` y `delete` sobre los pods, y acceso a `pods/proxy`, en ese namespace.

### Incus

Un contenedor por computadora, descargado de un registro OCI y accesible en la dirección IPv4 de la instancia.

| Nombre                      | Predeterminado             | Qué hace                                                         |
| ------------------------- | ------------------- | -------------------------------------------------------------------- |
| `INCUS_URL`               | (vacío)             | Activa el proveedor: la dirección de la API de Incus, por ejemplo `https://incus.example.com:8443`. |
| `INCUS_TOKEN`             | (vacío)             | Token de portador. O usa un certificado de cliente:                          |
| `INCUS_CLIENT_CERT_FILE`  | (vacío)             | Archivo del certificado de cliente.                                            |
| `INCUS_CLIENT_KEY_FILE`   | (vacío)             | Archivo de la clave de cliente.                                                    |
| `INCUS_CA_FILE`           | (vacío)             | Certificado de la CA para el servidor de Incus.                                |
| `INCUS_REGISTRY`          | `https://ghcr.io`   | Registro del que vienen las imágenes. Se quita la parte `ghcr.io/` de los nombres de las imágenes. |
| `INCUS_PROJECT`           | (vacío)             | Proyecto de Incus.                                                       |

### Boat

Una VM por computadora. Boat no ejecuta imágenes OCI, así que la VM ejecuta la imagen de computadora con Docker.

| Nombre                        | Predeterminado                         | Qué hace                                                                  |
| --------------------------- | ------------------------------- | ----------------------------------------------------------------------------- |
| `BOAT_API_KEY`              | (vacío)                         | Activa el proveedor para el supervisor.                                     |
| `BOAT_API_URL`              | `https://boat.dev/api/v1`       | Dirección de la API de Boat.                                                             |
| `BOAT_SANDBOX_TYPE`         | (vacío)                         | Tipo de sandbox de Boat.                                                            |
| `BOAT_OAUTH_CLIENT_ID`      | (vacío)                         | ID de cliente de la app OAuth de Boat del lado del servidor (activa “Iniciar sesión con Boat” en un clic). |
| `BOAT_OAUTH_CLIENT_SECRET`  | (vacío)                         | Secreto de cliente de la app OAuth de Boat del lado del servidor (se guarda en el servidor de la API y el worker).     |
| `BOAT_OAUTH_REDIRECT_URL`   | `<API>/oauth/boat/callback`     | URI de redirección opcional, registrada en tu app OAuth de Boat, que reemplaza la predeterminada.             |

Para activar **Iniciar sesión con Boat** en Ajustes → Computadoras → Proveedor de sandbox, crea una app OAuth en Boat (`boat app create "Casama" --redirect-uri https://<your-api>/oauth/boat/callback` o en el panel de Boat, en **OAuth apps**) y configura `BOAT_OAUTH_CLIENT_ID` y `BOAT_OAUTH_CLIENT_SECRET` en los servidores de la API y el worker. Casama solo pide los alcances mínimos que necesita (`account.read`, `sandbox.read`, `sandbox.create`, `sandbox.delete-own`, `exec`, `host`) y renueva los tokens de acceso automáticamente.

### Railway

Un servicio de Railway por computadora, en un mismo proyecto y entorno, con un dominio de Railway por puerto.

| Nombre                             | Predeterminado                         | Qué hace                                                                     |
| -------------------------------- | ------------------------------- | -------------------------------------------------------------------------------- |
| `RAILWAY_TOKEN`                  | (vacío)                         | Token de la API de Railway. Junto con los dos siguientes, activa el proveedor para el supervisor.  |
| `RAILWAY_PROJECT_ID`             | (vacío)                         | Proyecto para los servicios de las computadoras.                                                   |
| `RAILWAY_ENVIRONMENT_ID`         | (vacío)                         | Entorno para los servicios de las computadoras.                                               |
| `RAILWAY_TOKEN_KIND`             | (cuenta)                       | `project` cuando `RAILWAY_TOKEN` es un token de proyecto.                               |
| `RAILWAY_OAUTH_CLIENT_ID`        | (vacío)                         | ID de cliente de la app OAuth de Railway del lado del servidor (activa “Iniciar sesión con Railway”).        |
| `RAILWAY_OAUTH_CLIENT_SECRET`    | (vacío)                         | Secreto de cliente de la app OAuth de Railway del lado del servidor (se guarda en el servidor de la API y el worker).     |
| `RAILWAY_OAUTH_REDIRECT_URL`     | `<API>/oauth/railway/callback`  | URI de redirección opcional, registrada en tu app OAuth de Railway, que reemplaza la predeterminada.             |

Para **Iniciar sesión con Railway** en un clic, crea una app OAuth web en los ajustes del espacio de trabajo de Railway → **Developer → New OAuth App** con la URI de redirección `https://<your-api>/oauth/railway/callback` y configura `RAILWAY_OAUTH_CLIENT_ID` y `RAILWAY_OAUTH_CLIENT_SECRET`. Casama detecta automáticamente el proyecto elegido y su entorno `production`.

### DigitalOcean

| Nombre                                | Predeterminado                             | Qué hace                                                                      |
| ----------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------- |
| `DIGITALOCEAN_OAUTH_CLIENT_ID`      | (vacío)                             | ID de cliente de la app OAuth de DigitalOcean del lado del servidor (activa “Iniciar sesión con DigitalOcean”). |
| `DIGITALOCEAN_OAUTH_CLIENT_SECRET`  | (vacío)                             | Secreto de cliente de la app OAuth de DigitalOcean del lado del servidor (se guarda en el servidor de la API y el worker). |
| `DIGITALOCEAN_OAUTH_REDIRECT_URL`   | `<API>/oauth/digitalocean/callback` | URI de redirección opcional, registrada en tu app OAuth de DigitalOcean, que reemplaza la predeterminada.         |

### Qué cambia con los proveedores alojados

- **Acceso a internet.** Las computadoras alojadas usan la propia red del proveedor, así que el bloqueo de rangos privados del proxy de salida no se aplica.
- **La vista en vivo** necesita que el relé TURN sea accesible desde internet. El supervisor les da `TURN_PUBLIC_HOST` y `TURN_PORT` a las computadoras alojadas.
- **Límites de recursos.** `COMPUTER_MEMORY_MB` y `COMPUTER_CPUS` solo se aplican a Docker. Los proveedores alojados fijan la CPU y la memoria solo para una computadora con su propio tamaño; si no, se aplican los valores predeterminados del proveedor.
- **El grupo de computadoras en espera** es solo para Docker.
- Los archivos guardados al suspender siguen yendo al almacén de objetos del supervisor.

## Computadoras de Casama Link

Con `CASAMA_CLOUD_URL` y `CASAMA_CLOUD_KEY` configurados en la API y el worker, las computadoras creadas con el proveedor `casama-cloud` se ejecutan en Casama Cloud, y su tiempo se cobra al espacio de trabajo de Casama Cloud que creó la clave. La clave necesita el alcance `computers`; una clave creada al vincular para el acceso remoto no lo tiene. La vista en vivo y las terminales no están disponibles para estas computadoras. Consulta [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud) y [Configuración](/self-hosting/configuration#casama-link).

## Imágenes

Casama tiene dos imágenes de computadora, ambas creadas a partir de `infra/images/computer/`:

| Imagen                       | Contenido                                                                                   |
| --------------------------- | ------------------------------------------------------------------------------------------ |
| `computer-headless`         | Ubuntu 24.04, `computerd`, herramientas de shell, git, Node.js 24, Python 3, Chromium, agent-browser, LibreOffice, pandoc, Poppler, qpdf y Tesseract |
| `computer-desktop`          | La imagen sin escritorio más un servidor X, un gestor de ventanas, herramientas de accesibilidad, un editor de texto y el streamer WebRTC Neko para la vista en vivo |

La versión fija ambas imágenes en `images.env`, y se crean a partir del código público. Consigue la imagen de escritorio con la opción del instalador `--with-desktop`.

Para crear las tuyas a partir del repositorio público:

```sh
docker build -f infra/images/computer/Dockerfile.headless -t casama/computer-headless:dev .
docker build -f infra/images/computer/Dockerfile.desktop \
  --build-arg BASE=casama/computer-headless:dev -t casama/computer-desktop:dev .
```

Ambas se crean en x86-64 y ARM64. `computerd` escucha en el puerto 7070; la imagen sin escritorio lo inicia con `CMD ["computerd"]`, y la de escritorio con `desktop-start`. Configura `COMPUTER_IMAGE_HEADLESS` y `COMPUTER_IMAGE_DESKTOP` para usarlas.

Una actualización trae imágenes nuevas. Una computadora adopta la imagen nueva la próxima vez que se suspende y se reactiva. Para los proveedores alojados, vuelve a crear también tus plantillas, snapshots o imágenes del registro.

## El proxy de salida

El servicio `egress` es la única ruta de las computadoras Docker a internet. Es un proxy HTTP de reenvío (solicitudes normales y `CONNECT`):

- Cada computadora se autentica con sus propias credenciales, así que el proxy sabe qué computadora hizo cada conexión.
- Resuelve los nombres de host por su cuenta y rechaza la conexión si alguna dirección es privada, de loopback, link-local (metadatos de la nube), CGNAT, multicast o reservada, incluidas las IPv6 mapeadas a IPv4. Después se conecta a la dirección que comprobó, lo que frustra el DNS rebinding.
- El tráfico que no es HTTP, como SSH, no tiene ruta de salida.
- `EGRESS_BLOCKED_CIDRS` en el servicio `egress` añade más rangos que bloquear.
- `EGRESS_ABUSE=on` también rechaza los puertos de correo saliente y el tráfico de minería de criptomonedas, y lo informa. Está desactivado de forma predeterminada en los servidores autoalojados.

Las computadoras no pueden llegar a tu red local a través del proxy. `OUTBOUND_ALLOW_CIDRS` permite que la API y el worker lleguen a servicios de la red local, no las computadoras.

## TURN para la vista en vivo

La vista en vivo transmite la pantalla de una computadora de escritorio por WebRTC a través del servicio `turn` (coturn). Los espectadores siempre usan el relé; el contenido va espectador ↔ relé ↔ computadora, así que la computadora nunca es accesible desde fuera. El relé rechaza todas las direcciones de pares salvo la suya, así que no se puede usar para llegar a otros hosts.

1. Consigue la imagen de escritorio (`./install.sh --with-desktop`).
2. Abre el puerto 3478, UDP y TCP, en el servidor. Compose publica ambos.
3. Asegúrate de que `TURN_PUBLIC_HOST` sea un nombre que los espectadores puedan resolver al servidor. El instalador lo configura con tu dominio, o con `localhost` para `--local`.

El streamer arranca con el primer espectador y se detiene 60 segundos después de que se va el último (`STREAM_IDLE_STOP_MS` en el supervisor). Las credenciales duran poco y se derivan de `TURN_SECRET`. El relé incluido no sirve TLS (`turns:` en el 5349), así que los espectadores en redes que bloquean UDP y el puerto 3478 no pueden conectarse.

Con el acceso remoto de Casama Link activado, los espectadores que no están en la propia computadora del servidor no pueden llegar a este relé. En su lugar reciben credenciales para el relé de Casama Cloud, y el contenedor `turn` reenvía un puerto extra (3479, no publicado) hacia él, así las computadoras de los bots pueden llegar a él sin ninguna otra salida. Consulta [Vista en vivo lejos de la computadora](/self-hosting/remote-access#live-view-away-from-the-computer).

## Límites de recursos

| Límite              | Predeterminado en Docker                    | Se configura con                                     |
| ------------------ | --------------------------------- | -------------------------------------------- |
| Memoria             | 2048 MB (el swap tiene el mismo tope)     | `COMPUTER_MEMORY_MB`                         |
| CPU               | 1                                 | `COMPUTER_CPUS` (añádelo a Compose)          |
| CPU cuando están libres    | 2                                 | `COMPUTER_BURST_CPUS`                        |
| Procesos          | 512                               | Fijo                                        |
| `/tmp`             | 1 GB en memoria                    | Fijo                                        |
| Memoria compartida      | 512 MB                            | Fijo                                        |
| Inactividad antes de suspender  | 5 minutos                         | Fijo                                        |

Las carpetas personales están en un volumen de Docker por computadora, sin un límite de tamaño propio; vigila el uso del disco en el host. Las computadoras de equipo tienen una sola pantalla, así que un administrador del espacio de trabajo decide cuántos bots pueden usar herramientas de escritorio a la vez desde el menú de la computadora de equipo (**Usuarios de escritorio a la vez**).

## Relacionado

- [Computadoras](/guide/computers)
- [Computadoras en la nube y créditos](/self-hosting/casama-link-cloud)
- [App complementaria](/guide/companion)
- [Configuración](/self-hosting/configuration)
- [Operaciones](/self-hosting/operations)
- [Solución de problemas](/self-hosting/troubleshooting)
