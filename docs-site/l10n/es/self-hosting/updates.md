# Actualizaciones y reversión

Una nueva versión de autoalojamiento sale junto con las actualizaciones del servidor de Casama Cloud, para que un servidor autoalojado pueda ejecutar lo mismo que Cloud. Cada versión fija todas las imágenes por su digest.

## En la app de escritorio

La app busca una versión nueva cada día. Cuando hay una, elige **Actualizar**. La app:

1. Hace una copia de seguridad del servidor.
2. Descarga las imágenes nuevas.
3. Aplica las migraciones de la base de datos y arranca la nueva versión.
4. Espera a que el servidor informe de que está sano.

Si la comprobación de estado falla, la app vuelve a las imágenes que usabas antes.

## En un servidor

```sh
casama selfhost update
```

Hace lo mismo: copia de seguridad, descarga, migración, arranque, comprobación de estado y, si la comprobación falla, vuelta a las imágenes anteriores. Tus ajustes de `.env` y tus datos se conservan.

Si instalaste a mano y no usas la CLI, haz primero una copia de seguridad, luego descomprime la versión más nueva sobre tu carpeta de instalación y vuelve a ejecutar `./install.sh`. Conserva `.env`. De esta forma no se vuelve sola a la versión anterior.

Las ejecuciones sobreviven al reinicio. Las ejecuciones que esperan una aprobación, una clave o una toma de control continúan, y el tiempo de espera no cuenta para el límite de tiempo de una ejecución.

## Después de una actualización

- Revisa el servidor con `casama selfhost status` y la consola de administración.
- Las computadoras adoptan las nuevas imágenes de computadora, con sus archivos y sesiones iniciadas, la próxima vez que se suspenden y se reactivan o se reinician.

## Si una actualización se revirtió

Tu servidor vuelve a ejecutar la versión anterior. Una reversión restaura las imágenes anteriores, no la base de datos: los cambios que la actualización ya hizo en la base de datos se quedan. Si la versión anterior no arranca con ellos, restaura la copia de seguridad hecha antes de la actualización (ver abajo). Lee los registros, corrige lo que indiquen y vuelve a intentarlo:

```sh
casama selfhost logs migrate api worker
```

La copia de seguridad hecha antes de la actualización se queda en el disco. Para restaurar también los datos, consulta [Restaurar](/self-hosting/operations#restore).

## Versiones

Una versión tiene este aspecto: `2026.11.26-c20edba`, la fecha y el commit a partir del cual se creó. `images.env`, en tu carpeta de instalación, registra la que ejecutas, como `CASAMA_ENGINE_VERSION`. La versión más reciente aparece en `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Relacionado

- [Operaciones](/self-hosting/operations)
- [Licencias](/self-hosting/licenses)
- [Solución de problemas](/self-hosting/troubleshooting)
