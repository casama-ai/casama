# Instalar en un servidor

Ejecuta Casama en un servidor Linux, un servidor doméstico o una Mac con Docker. La versión de autoalojamiento en GitHub contiene todo lo que necesita la instalación: un archivo compose, los ajustes de Caddy, del gateway y de la búsqueda, `install.sh` e `images.env`, que fija cada imagen. No necesitas una cuenta de GitHub ni iniciar sesión en un registro.

Un servidor necesita una licencia antes de hacer cualquier trabajo. La licencia personal es gratis. Consulta [Licencias](/self-hosting/licenses).

<ReelEmbed id="i3" />

## Requisitos

| Qué        | Mínimo                                                                                                    |
| ----------- | ---------------------------------------------------------------------------------------------------------- |
| Sistema operativo          | Linux con Docker Engine. macOS con Docker Desktop sirve para hacer pruebas.                                      |
| Docker      | Docker Engine con Docker Compose v2 (`docker compose`). Tu usuario debe poder ejecutar `docker`.           |
| Herramientas       | `bash`, `openssl`, `curl` y `tar`                                                                        |
| CPU y RAM | 4 vCPU y 8 GB de RAM para unas pocas computadoras a la vez. Calcula unos 2 GB de RAM por computadora en ejecución.             |
| Disco        | 40 GB o más. Las imágenes se descargan como unos 2.5 GB y ocupan unos 10 GB una vez descomprimidas; las carpetas personales y los snapshots ocupan el resto.                      |
| Dominio      | Para un servidor público, un nombre DNS (por ejemplo `casama.example.com`) que apunte a la máquina.               |
| Internet    | HTTPS saliente para descargar las imágenes y para renovar la licencia en `api.casama.ai`.                           |

El instalador avisa cuando la máquina tiene menos de unos 8 GB de memoria, porque puede que las computadoras no arranquen de forma fiable.

### Puertos

| Puerto            | Protocolo  | Se usa para                                                              |
| --------------- | --------- | --------------------------------------------------------------------- |
| 80              | TCP       | HTTP, y las comprobaciones de certificados de Let's Encrypt                            |
| 443             | TCP       | HTTPS: la API y Supabase                                           |
| 3478            | UDP, TCP  | Relé TURN para la vista en vivo                                              |
| 8790            | TCP       | Pages, cuando las sirves en un puerto en lugar de en su propio dominio      |
| 127.0.0.1:3001  | TCP       | Grafana (perfil de monitoreo), solo en la interfaz de loopback          |

Para un servidor público, abre el 80, el 443 y el 3478 (UDP y TCP) en tu firewall. Con `--local`, no hace falta que nada sea accesible desde otras máquinas. Con `--lan`, abre el puerto HTTP (y el 3478 para la vista en vivo) solo a tu red local. Para usar un servidor `--local` desde tu teléfono sin dominio ni puertos abiertos, consulta [Usa tu servidor en tu teléfono](/self-hosting/remote-access).

### Dominio y TLS

Con `--domain`, Caddy pide un certificado para ese nombre la primera vez que arranca. Antes de instalar, asegúrate de que:

- el registro A (o AAAA) del dominio apunta al servidor, y
- los puertos 80 y 443 son accesibles desde internet.

Si otro proxy ya termina el TLS delante de la máquina, consulta [Detrás de otro proxy](/self-hosting/configuration#behind-another-proxy).

## Instalar con la CLI

Instala la [CLI de `casama`](/develop/cli) y luego ejecuta uno de estos:

```sh
casama selfhost install --domain casama.example.com   # a public server with automatic HTTPS
casama selfhost install --local                       # this machine only, plain HTTP
casama selfhost install --lan                         # this machine and your local network, plain HTTP
```

El comando descarga la versión más reciente, la comprueba, escribe `.env` con secretos nuevos e `images.env` con las imágenes fijadas, descarga las imágenes, arranca el stack y espera a que responda. No necesitas una copia de ningún código fuente.

### Acceder desde tu red local (`--lan`)

Un servidor `--local` solo responde en la máquina donde se ejecuta. Para usarlo desde otros dispositivos de la misma red (un teléfono, otra computadora), instálalo con `--lan`, o vuelve a ejecutarlo con `--lan` sobre una instalación `--local` existente:

```sh
casama selfhost install --lan                              # finds this machine's LAN address
casama selfhost install --lan --lan-address 192.168.1.20   # or name it (an IP or imac.local)
```

Así, el servidor escucha en todas las interfaces de red, y su dirección pasa a ser `http://<LAN address>[:port]`, que el comando muestra al terminar. Escribe esa dirección en la app de los otros dispositivos. Tus claves y tus datos se quedan como estaban.

::: warning HTTP simple
`--lan` sirve HTTP simple en tu red local: cualquiera en la misma red puede llegar a la página de inicio de sesión, y el tráfico no está cifrado. Úsalo en una red de confianza. Para todo lo demás, usa un dominio (`--domain`) o el [acceso remoto](/self-hosting/remote-access).
:::

`--lan` es una opción de la CLI. No se puede combinar con `--domain`, y no funciona en un servidor que ya tiene una dirección https.

## Instalar con install.sh

La versión más reciente siempre aparece en un archivo: `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`. Indica la versión, la dirección del paquete (`bundle_url`) y su SHA-256 (`bundle_sha256`).

1. Lee el manifiesto:

   ```sh
   curl -fsSL https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json
   ```

2. Descarga el archivo de `bundle_url`, llamado `casama-selfhost-<version>.tar.gz`:

   ```sh
   curl -fLO "<bundle_url>"
   ```

3. Comprueba que esto muestra el mismo valor que `bundle_sha256`:

   ```sh
   sha256sum casama-selfhost-<version>.tar.gz      # macOS: shasum -a 256
   ```

4. Descomprímelo, entra en la nueva carpeta y ejecuta el instalador:

   ```sh
   tar -xzf casama-selfhost-<version>.tar.gz && cd casama-selfhost-<version>
   ./install.sh --domain casama.example.com        # or: ./install.sh --local
   ```

Conserva esa carpeta. Su `.env` guarda las claves de tu servidor, e `images.env` registra la versión que ejecutas.

::: warning Haz una copia de seguridad de `.env`
`.env` incluye la clave del servidor para el cifrado en reposo (`CONTENT_ENCRYPTION_KEY`, salvo que AWS KMS esté configurado) y el id de instancia de tu servidor. Los datos cifrados no se pueden leer sin la clave.
:::

| Opción | Qué hace |
| --- | --- |
| `--domain <name>` | Un servidor público en `https://<name>` con HTTPS automático |
| `--local` | Solo esta máquina, con HTTP simple |
| `--http-port <n>` | El puerto del host para HTTP (predeterminado: `80`) |
| `--license-key <key>` | Una clave de licencia para empezar. Sin ella, el servidor arranca en modo de configuración |
| `--with-desktop` | También descarga la imagen de computadora de escritorio, necesaria para la vista en vivo. Ocupa más |
| `--monitoring` | Añade Prometheus y Grafana |
| `--search` | Añade SearXNG, para que los bots puedan buscar en la web sin una clave de búsqueda |
| `--backups` | Añade una copia de seguridad externa cifrada diaria. Consulta [Operación](/self-hosting/operations#off-site-backups) |
| `--behind-proxy` | El TLS termina en un túnel o en otro proxy. Necesita `--domain` |
| `--turn-host <name>` | El nombre o la IP que se usa para la vista en vivo, cuando es distinto de `--domain` |
| `--admin-email <list>` | Correos de los administradores de la instancia, separados por comas |
| `--settings <file>` | Combina en `.env` las líneas `KEY=VALUE` de un archivo |
| `--no-start` | Escribe `.env` y descarga las imágenes sin arrancar |

`./install.sh --help` también las muestra. Volver a ejecutarlo conserva `.env`, así que tus datos, tus claves y tu id de instancia se mantienen.

### `--local` frente a `--domain`

|                     | `--local`                               | `--domain casama.example.com`                 |
| ------------------- | --------------------------------------- | --------------------------------------------- |
| Dirección             | `http://localhost[:port]`               | `https://casama.example.com`                  |
| TLS                 | Ninguno                                    | Automático (Let's Encrypt a través de Caddy)       |
| Quién puede acceder    | Esta máquina                            | Cualquiera que pueda llegar al dominio               |
| Lista de permitidos para registrarse   | Disponible (el hook funciona a través de la red de Docker) | Disponible                             |
| Host TURN de la vista en vivo | `localhost`                             | El dominio                                    |

## Verificar las imágenes

Cada imagen está firmada con [cosign](https://docs.sigstore.dev). `images.env` fija cada una por digest, así que el stack ejecuta exactamente lo que indica la versión.

## El primer inicio de sesión y el propietario de la instancia

La primera cuenta creada en un servidor nuevo pasa a ser el **propietario de la instancia**. Los propietarios tienen la consola de administración en Ajustes, donde pueden ver el estado de cada servicio, gestionar los espacios de trabajo y buscar actualizaciones.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-overview-v2-light.webp" alt="The admin console Overview: a Needs attention list, then tiles for users, workspaces, bots, spend and runs"><img class="shot-dark" src="/screens/admin-overview-v2-dark.webp" alt=""><figcaption>The Overview: what needs attention, then the numbers.</figcaption></figure>

La consola de administración se bloquea después de cinco minutos sin actividad, cuando la app pasa a segundo plano y cuando sales de ella. **Bloquear ahora** la bloquea al instante. Desbloquéala con la contraseña de tu cuenta o con un código de un solo uso enviado por correo (los códigos por correo necesitan SMTP); una cuenta con inicio de sesión en dos pasos también escribe el código de su autenticador. El resto de la app mantiene la sesión iniciada. Los cambios de administración te piden confirmar con un inicio de sesión reciente, como máximo una vez cada 45 segundos.

<figure class="casama-shot"><img class="shot-light" src="/screens/admin-lock-v2-light.webp" alt="The locked admin console: a Password and Email switcher, a password field and a Verify button"><img class="shot-dark" src="/screens/admin-lock-v2-dark.webp" alt=""><figcaption>The locked console. Unlock with your password or an emailed code.</figcaption></figure>

Además de tu contraseña, hay tres formas de desbloquear la consola y confirmar un cambio:

- **Bloqueo de pantalla** en las apps para iPhone, iPad y Android, y en la app para Mac descargada de casama.ai o de Mac App Store. Después de desbloquear con una llave de acceso o tu contraseña, la app ofrece configurarlo (o usa **Administración → Seguridad**). El dispositivo crea una clave en su chip seguro que solo funciona después de Face ID, Touch ID, una huella o el código o la contraseña del dispositivo; firma un desafío de un solo uso de tu servidor, que lo comprueba con la mitad pública de la clave. La clave privada nunca sale del dispositivo. Los dispositivos aparecen, y se pueden quitar, en **Administración → Seguridad**. Una app para Mac que compiles tú sin la firma de Apple no puede guardar una clave así, así que no ofrece esta opción.
- **Verificar con una llave de acceso** donde la app puede usar tus llaves de acceso (la web, y las apps para iPhone y Android en servidores cuyas llaves de acceso son para `casama.ai`): una sola solicitud de Face ID, huella o código del dispositivo.
- **Un PIN de administración** de 6 dígitos, que se configura en **Administración → Seguridad**. Se guarda en tu servidor como hash con sal, nunca en el dispositivo, y solo confirma un dispositivo que ya tiene la sesión iniciada. Se rechazan los PIN obvios (000000, 123456, 121212 y similares). Cinco PIN incorrectos seguidos lo desactivan y te envían un correo; después, configura uno nuevo. Configurar, cambiar o quitar el PIN, o añadir un teléfono, requiere Face ID en un teléfono ya configurado, una llave de acceso o tu contraseña, nunca el PIN.

Cada una de estas cuenta como ambos pasos, también en una cuenta con autenticador. El servidor registra la comprobación en la sesión con la que iniciaste sesión (`POST /v1/admin/checks/device`, `/v1/admin/checks/passkey` y `/v1/admin/checks/pin`), y cuenta como un inicio de sesión reciente solo para esa sesión. Tu contraseña es la alternativa, seguida del código del autenticador cuando la cuenta tiene inicio de sesión en dos pasos.

La API exige por su cuenta un inicio de sesión de los últimos cinco minutos para las lecturas de administración y del último minuto para los cambios, y el código del segundo paso cuando la cuenta tiene un autenticador. Renovar el token no amplía estos plazos, así que incluso una consola activa te pide de vez en cuando que vuelvas a verificar. La misma comprobación de un minuto se aplica a aprobar las acciones del bot de administración, a crear un código para escanear e iniciar sesión como propietario de la instancia y a cambiar una solicitud de la galería. Quienes llaman desde la API y la CLI deben volver a autenticarse cuando reciben `admin_reauthentication_required` o `admin_confirmation_required` (HTTP 403). Los hooks de autenticación personalizados deben conservar los métodos de autenticación `amr` firmados y sus marcas de tiempo, y el claim `aal`; si falta la prueba, se rechaza, aunque el token se acabe de emitir. El resumen solo para el propietario que sirve para descubrir la consola en Ajustes sigue disponible con la sesión normal; sus recuentos agregados de la instancia siguen visibles sin desbloquear.

1. Abre la app de Casama y dirígela a tu servidor (consulta la siguiente sección).
2. Crea una cuenta con correo y contraseña.
3. Obtén tu licencia: consulta [Obtener tu licencia](#get-your-license).
4. Añade una clave de modelo (o un endpoint de un modelo local) y crea tu primer bot.

Un servidor nuevo no envía correos, así que empieza con una contraseña: los enlaces de inicio de sesión por correo necesitan [SMTP](/self-hosting/configuration#email). Las cuentas nuevas se confirman automáticamente hasta que actives la confirmación por correo.

Para indicar los propietarios de forma explícita, configura `INSTANCE_ADMIN_EMAILS` con una lista de correos separados por comas en `.env`, en tu carpeta de instalación, y luego ejecuta `casama selfhost up`.

## Obtener tu licencia

Hasta que tiene una licencia, un servidor nuevo está en modo de configuración: puedes iniciar sesión, consultar su estado y escribir una licencia. Nada más funciona todavía.

- **Personal:** abre la app de Casama conectada a tu servidor e inicia sesión con tu cuenta de Casama cuando te pida tu licencia personal gratuita, o ejecuta `casama selfhost license personal` en el servidor.
- **Empresa o prueba:** escribe la clave que te enviaron.

Consulta [Licencias](/self-hosting/licenses).

## Conectar las apps y la CLI

**En la app** (iOS, iPadOS, Android, macOS, Windows, Linux):

1. En la pantalla de inicio de sesión, toca **Más opciones**.
2. Toca la etiqueta **Servidor**, que muestra el servidor actual.
3. Escribe la dirección de tu servidor, por ejemplo `https://casama.example.com`, y toca **Conectar**.

La app recuerda la dirección. Si no puede llegar a un servidor, la pantalla de error también ofrece **Usar otro servidor**.

**Con la CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com     # or: casama login --email you@example.com
```

También puedes pasar la dirección para un solo comando con la opción global `--api` (`casama --api https://casama.example.com login --email you@example.com`) o configurar `CASAMA_API_URL`.

## Refuerzo para producción

### Usar gVisor para las computadoras

gVisor (`runsc`) le da a cada computadora su propio límite de kernel. Instálalo en el host Linux y regístralo en Docker (consulta la documentación de gVisor), y luego comprueba que Docker lo muestra:

```sh
docker info | grep -i runsc
```

Una primera instalación lo adopta automáticamente. En una instalación existente, configúralo tú:

1. En `.env`, en tu carpeta de instalación, configura `SANDBOX_RUNTIME=runsc`.
2. Ejecuta `casama selfhost up`.

Las computadoras nuevas arrancan con gVisor. Las computadoras en ejecución conservan su runtime hasta que se suspenden y se reactivan.

Sin gVisor, las computadoras usan el runtime predeterminado de Docker (runc) junto con los demás controles: un usuario que no es root, un sistema de archivos raíz de solo lectura, sin capacidades, `no-new-privileges`, redes propias de cada computadora, el proxy de salida y límites de recursos.

### Ejecutar las computadoras en un segundo host

En los servidores públicos, mantén el código no confiable y el socket de Docker fuera de la máquina que guarda tus datos. Ejecuta el supervisor, el proxy de salida y el relé TURN en un segundo host, y apunta la API y el worker hacia él por una red privada o WireGuard. Consulta [Ejecutar las computadoras en otro host](/self-hosting/operations#run-computers-on-a-separate-host).

### Firewall

- Permite solo las conexiones entrantes a 80/tcp, 443/tcp y 3478 (UDP y TCP). Permite 8790/tcp solo si sirves Pages en un puerto.
- Mantén Grafana en la interfaz de loopback y accede a él por un túnel SSH.
- Nunca expongas a internet el supervisor (8788), el puerto interno de la API (8787) ni Postgres.
- Los puertos que publica Docker se saltan algunos firewalls del host (ufw, por ejemplo). Comprueba desde otra máquina que solo responden los puertos de arriba.

### Otras comprobaciones

- Sirve Pages desde su propio dominio, para que las páginas de los bots nunca compartan origen con Casama. Consulta [Pages](/self-hosting/configuration#core-and-urls).
- Activa la confirmación por correo y configura [SMTP](/self-hosting/configuration#email).
- Limita quién puede registrarse con `DISABLE_SIGNUP` o con la [lista de permitidos para registrarse](/self-hosting/configuration#sign-ups-and-allowlists).
- Configura [copias de seguridad cifradas](/self-hosting/operations#back-up-your-server) y cópialas fuera de la máquina.
- Plantéate usar el [cifrado en reposo](/self-hosting/configuration#encryption-keys) para el contenido de los espacios de trabajo.
- Mantén `COMPUTER_HOST_MEMORY_GB` en una cifra que la máquina pueda soportar. Consulta [Capacidad del servidor](/self-hosting/operations#server-capacity).

## No incluido en esta versión

Hay un chart de Helm para Kubernetes previsto para una versión posterior. Hoy, la instalación en servidor es con Docker Compose.

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Licencias](/self-hosting/licenses)
- [Actualizaciones y reversión](/self-hosting/updates)
- [Configuración](/self-hosting/configuration)
- [Operaciones](/self-hosting/operations)
- [Solución de problemas](/self-hosting/troubleshooting)
