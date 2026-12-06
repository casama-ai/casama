# Autoalojamiento

::: info Disponible a partir de la próxima versión
El autoalojamiento vuelve con la próxima versión. Hasta que salga, las descargas, los comandos y los botones de la app de estas páginas todavía no están disponibles.
:::

Casama funciona en Casama Cloud, o en tu propia computadora o servidor. Autoalojado, una sola máquina con Docker ejecuta todo el stack: Supabase (Postgres, Auth, REST y Realtime), la API y el worker de Casama, el supervisor del sandbox y el proxy de salida para las computadoras de los bots, el relé TURN para la vista en vivo y Caddy para HTTPS. Tú pones tus propias claves de modelos o un modelo que ejecutes tú.

## Personal y para empresas

| | Personal | Empresa |
| --- | --- | --- |
| **Para** | Una persona, uso personal. No para trabajo ni para una empresa | Trabajo y empresas |
| **Precio** | Gratis | $29 por usuario activo al mes, o $24 al mes con facturación anual. [Contáctanos](mailto:partners@casama.ai) |
| **Cómo se obtiene** | Inicia sesión con tu cuenta de Casama | Una clave de empresa. Una clave de prueba de 30 días se obtiene en [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Personas** | Un miembro | Usuarios activos hasta los puestos de la licencia |
| **Bots** | Tantos como pueda ejecutar tu máquina | Tantos como pueda ejecutar tu máquina |
| **Modelos** | Tus propias claves de proveedores y endpoints compatibles con OpenAI, incluidos los locales, gratis. O los [modelos de Casama Cloud](/self-hosting/casama-link-cloud) con cualquier plan de Cloud | Tus propias claves de proveedores y endpoints compatibles con OpenAI, gratis. O los [modelos de Casama Cloud](/self-hosting/casama-link-cloud) con cualquier plan de Cloud |
| **Espacios de trabajo compartidos, SSO, exportación de auditoría** | No | Empresa. El SSO y el reenvío de auditoría vienen con las licencias anuales |

La licencia personal incluye una dirección de [Casama Link](/self-hosting/remote-access) para tu teléfono. Una licencia se renueva sola en línea. Cuando vence, tus datos siguen siendo tuyos para leerlos y exportarlos. Consulta [Licencias](/self-hosting/licenses).

## Qué es abierto y qué es cerrado

Las apps de Casama, `computerd`, los SDK, la CLI y el servidor MCP son de código abierto (AGPL-3.0 y Apache-2.0), igual que todo lo que decide qué puede hacer un bot: las reglas de seguridad, la computadora del bot y su protección de red. Casama Cloud funciona con Casama Engine, que no es de código abierto.

Para ejecutar tú el motor, lo instalas como imágenes de contenedor firmadas bajo una licencia. Las imágenes no necesitan iniciar sesión en ningún registro. Las partes abiertas, incluidas las imágenes de computadora y el proxy de salida, se crean a partir del código público. Consulta [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Dos formas de instalar

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[En tu computadora](/self-hosting/desktop):** un clic en la app para Mac descargada de casama.ai, o en la app de escritorio para Windows o Linux.
- **[En un servidor](/self-hosting/server):** la versión de autoalojamiento de GitHub, instalada con `install.sh` o `casama selfhost install`.

Luego consulta [Actualizaciones y reversión](/self-hosting/updates), [Qué se envía a casa](/self-hosting/what-goes-home), [Configuración](/self-hosting/configuration) y [Operaciones](/self-hosting/operations).

## Qué obtienes

La instalación arranca estos servicios con Docker Compose (proyecto `casama-selfhost`, para que nunca choque con otro stack de Casama en la misma máquina):

| Servicio         | Qué hace                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | La única dirección pública. Obtiene los certificados TLS automáticamente y dirige las solicitudes a la API, a Supabase o a la app web. |
| `api`           | La API de Casama (puerto 8787 dentro del stack), más Pages en el puerto 8790.                                         |
| `worker`        | Ejecuta los bots: chats, rutinas, memoria, conexiones y tareas programadas.                                          |
| `db`            | Supabase Postgres 17. Guarda todos los datos, incluidos los secretos cifrados en Supabase Vault.                         |
| `auth`          | Supabase Auth (cuentas, inicio de sesión, inicio de sesión en dos pasos, SSO con SAML).                                               |
| `rest`          | PostgREST, que usan las apps para las lecturas.                                                                       |
| `realtime`      | Supabase Realtime, que transmite a las apps las actualizaciones de los chats y las ejecuciones.                                           |
| `kong`          | El gateway de Supabase delante de Auth, REST y Realtime.                                                    |
| `migrate`       | Se ejecuta una vez en cada arranque. Espera a Auth y Realtime y luego aplica las migraciones de la base de datos de Casama.             |
| `supervisor`    | Crea, suspende y reactiva las computadoras de los bots. Es el único servicio con acceso al socket de Docker.                   |
| `egress`        | La única ruta de las computadoras a internet. Bloquea las direcciones privadas, de loopback y de metadatos de la nube.        |
| `turn`          | Un relé coturn para la vista en vivo de las computadoras de escritorio.                                                           |

Los perfiles opcionales de Compose añaden más:

| Perfil      | Servicios                                   | Se activa con                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter y Grafana      | La opción del instalador `--monitoring`                |
| `search`     | SearXNG, búsqueda web gratuita para los bots          | La opción del instalador `--search`                            |
| `backup`     | Copias de seguridad externas diarias                     | La opción del instalador `--backups`                           |
| `link`       | `connector`: el túnel de Casama Link, una dirección pública sin dominio | `casama selfhost remote on`; consulta [Usa tu servidor en tu teléfono](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, para **Exportar PDF** en las páginas     | Consulta [PDF de páginas](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, almacenamiento de objetos compatible con S3    | Consulta [Almacenamiento de objetos](/self-hosting/configuration#object-storage) |

Cómo fluye una solicitud:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Las computadoras de los bots son contenedores Docker llamados `casama-c-<id>`. Se ejecutan con un usuario que no es root, con un sistema de archivos raíz de solo lectura, sin capacidades de Linux, con límites de CPU, memoria y procesos, y con una red privada cuya única salida es el proxy de salida. Consulta [Proveedores de computadoras](/self-hosting/computers) para ver los detalles y cómo ejecutar computadoras en E2B, Daytona, Kubernetes y otros.

## Relacionado

- [Instalar en tu computadora](/self-hosting/desktop)
- [Instalar en un servidor](/self-hosting/server)
- [Licencias](/self-hosting/licenses)
- [Actualizaciones y reversión](/self-hosting/updates)
- [Qué se envía a casa](/self-hosting/what-goes-home)
- [Configuración](/self-hosting/configuration)
- [Operaciones](/self-hosting/operations)
- [Proveedores de computadoras](/self-hosting/computers)
- [Usa tu servidor en tu teléfono](/self-hosting/remote-access)
- [Modelos, computadoras y créditos de Casama Cloud](/self-hosting/casama-link-cloud)
- [Mover a Casama Cloud](/self-hosting/move-to-cloud)
- [Solución de problemas](/self-hosting/troubleshooting)
- [Inicio rápido](/quick-start)
- [CLI](/develop/cli)
- [Agente de IA autoalojado con Docker, paso a paso](https://casama.ai/learn/how-to-self-host-an-ai-agent) (en casama.ai)
