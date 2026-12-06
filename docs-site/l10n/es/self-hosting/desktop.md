# Instalar en tu computadora

La app de escritorio de Casama puede ejecutar un servidor en tu propia computadora con un clic. No necesitas una terminal. La licencia personal es gratis para el uso personal de una persona; el uso para trabajo necesita una [licencia de empresa](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Qué apps pueden hacerlo

| App | Ejecutar en esta computadora |
| --- | --- |
| Mac, descargada de [casama.ai/download](https://casama.ai/download) | Sí |
| App de escritorio para Windows | Sí |
| App de escritorio para Linux | Sí |
| Mac App Store | No |
| iPhone, iPad, Android, web | No. Se conectan a tu servidor; consulta [Usa tu servidor en tu teléfono](/self-hosting/remote-access) |

## Qué necesitas

- **Docker.** Docker Desktop en una Mac o en Windows (Windows usa WSL 2), o Docker con Compose v2 en Linux. La app te ayuda a instalarlo.
- **Unos 10 GB libres en el disco.** La primera descarga son unos 2.5 GB; con lo que se descomprime, las imágenes ocupan unos 10 GB. Los archivos de tus bots ocupan más con el tiempo.
- **8 GB de memoria o más.** Calcula unos 2 GB por cada computadora en ejecución.
- **Una cuenta de Casama**, para tu licencia personal gratuita.
- **Un modelo:** tu propia clave de un proveedor, o un modelo que ejecutes tú, como uno en Ollama.

## Configurarlo

1. Abre la app. En la pantalla de inicio de sesión, elige **Ejecutar en esta Mac** (**Ejecutar en esta computadora** en Windows y Linux).
2. **Docker.** La app busca Docker. Si no está, te lleva al instalador. La configuración continúa cuando Docker está en marcha.
3. **Servidor.** La app descarga la versión más reciente de autoalojamiento, escribe los ajustes y los secretos nuevos, descarga las imágenes y arranca el servidor. El primer arranque tarda unos minutos.
4. **Licencia.** Inicia sesión con tu cuenta de Casama para obtener tu licencia personal gratuita. Si tienes una clave de empresa, escríbela en su lugar.
5. **Cuenta y modelo.** Crea la cuenta que usarás en este servidor y luego añade una clave de modelo o la dirección de un modelo local.
6. **Teléfono (opcional).** Activa [Casama Link](/self-hosting/remote-access) y escanea el código con tu teléfono.

El servidor solo escucha en esta computadora. Si un puerto que necesita está ocupado, la app elige otro.

En Linux, si Docker está en marcha pero tu usuario no puede usarlo, ejecuta `sudo usermod -aG docker $USER` y luego cierra la sesión y vuelve a entrar.

## Ejecutarlo desde la terminal

La CLI instala la misma versión:

```sh
casama selfhost install --local
```

Consulta [Instalar en un servidor](/self-hosting/server) para ver todos los pasos.

## Mantenerlo al día

La app busca una versión nueva cada día. **Actualizar** hace una copia de seguridad, instala la versión nueva y vuelve a la anterior si la nueva no arranca bien. Consulta [Actualizaciones y reversión](/self-hosting/updates).

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Licencias](/self-hosting/licenses)
- [Usa tu servidor en tu teléfono](/self-hosting/remote-access)
- [Qué se envía a casa](/self-hosting/what-goes-home)
- [Solución de problemas](/self-hosting/troubleshooting)
