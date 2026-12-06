# Contribuir a Casama

Casama es de código abierto, y los reportes de errores, las correcciones de la documentación, las pruebas y las funciones son bienvenidos. Esta página pone en marcha una máquina de desarrollo, muestra cómo ejecutar las comprobaciones y explica cómo entra un cambio. Para un mapa del código, lee primero [Cómo está construido Casama](/develop/architecture).

- ¿Encontraste un error? [Abre un issue](https://github.com/casama-ai/casama/issues/new/choose) con los pasos para reproducirlo.
- ¿Planeas un cambio grande? Inicia primero una [discusión](https://github.com/casama-ai/casama/discussions), para acordar el enfoque antes de escribirlo.
- ¿Encontraste un problema de seguridad? No abras un issue. Sigue [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- ¿Quieres algo pequeño para empezar? Busca un [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) y avisa que lo tomas.

## Qué hay en el repositorio

[`casama-ai/casama`](https://github.com/casama-ai/casama) contiene las partes abiertas de Casama: las apps (`client/`, con las apps de Apple Watch y Wear OS), la extensión del navegador (`apps/extension`), `computerd`, la CLI y los SDK (`dart/`, `packages/client`), el servidor MCP y el verificador de plugins, los esquemas de la API (`packages/contracts`), las reglas de seguridad (`packages/safety`), la imagen de la computadora del bot y la protección de red (`infra/`), el kit para construir sobre Casama y esta documentación. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) lista todas las carpetas.

Casama Engine (la API, el worker, el agente y la base de datos detrás de Casama Cloud) no es de código abierto y no está en el repositorio, así que no se le pueden enviar cambios como pull requests. Cuéntanos lo que necesitas en un issue. Las apps y la CLI funcionan con Casama Cloud.

## Lo que necesitas

| Herramienta    | Versión                                  | Se usa para                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 o posterior (consulta `.nvmrc`)               | Los paquetes de TypeScript y la extensión  |
| pnpm    | 12 (`packageManager` en `package.json`)  | Dependencias de JavaScript                    |
| Dart    | 3 (estable)                               | La CLI, los SDK y `computerd`              |
| Flutter | 3.50                                     | Las apps                                   |

En macOS: `brew install node pnpm` y luego instala Flutter. En Ubuntu y Debian: `npm install -g pnpm@12` (o `corepack enable`) y luego Flutter. Para la app de escritorio de Linux, instala también sus paquetes de compilación:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` es opcional: sin él, compartir pantalla desde la app de Linux no incluye el audio del sistema.

Después, clona el repositorio e instala las dependencias de JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Ejecutar la app

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Si prefieres, usa `-d linux`, `-d chrome`, un simulador de iOS o un emulador de Android en lugar de `macos`. La app obtiene todo lo demás que necesita de la API, así que la dirección de la API es el único ajuste. Inicia sesión con tu cuenta de Casama. Las compilaciones oficiales de las tiendas las hace Stackwares.

### Tarjetas de mapa

Los mapas que dibujan los bots en un chat cargan sus mosaicos de una de cuatro fuentes, probadas en este orden: Google Map Tiles, MapTiler, HERE y OpenStreetMap. Una fuente sin clave se omite. Cuando una falla (rechazo, límite de frecuencia, sin conexión), todos los mapas posteriores de esa sesión de la app pasan a la siguiente.

Pasa las claves al compilar la app, con `--dart-define` o con un archivo indicado en `--dart-define-from-file`:

| Ajuste | Fuente |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Sin claves, los mapas usan los mosaicos públicos de OpenStreetMap. Ponle una cuota diaria a una clave de Google para que el tráfico extra reciba un rechazo, que pasa a la siguiente fuente, y no un cargo. HERE tiene alertas pero no un límite de gasto estricto, así que deja su clave vacía a menos que vigiles el uso.

## Ejecutar la CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Consulta [CLI](/develop/cli) para ver todos los comandos.

## Ejecutar la documentación

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Ejecutar las comprobaciones

Antes de hacer push, ejecuta lo que corresponda a tu cambio. La CI del repositorio lo ejecuta todo en cada pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Para un solo paquete, usa su nombre: `pnpm --filter @casama/safety test`. Para un solo archivo de pruebas de la app: `(cd client && flutter test test/<file>_test.dart)`.

- **Ninguna prueba llama a un modelo real ni a Casama Cloud.** Las pruebas de la app se ejecutan contra un backend falso, y las pruebas de extremo a extremo de la CLI se omiten a menos que `CASAMA_E2E_API` apunte a un servidor.
- **En Windows, el primer `flutter test` tarda minutos.** Los hooks de compilación nativa de Flutter (sqlite3, flutter_soloud, cnativeapi y otros) se recompilan cada vez que cambia `PATH`, así que pasar de PowerShell a Git Bash o a otra terminal cuesta unos 2,5 minutos una vez. Además, la primera compilación se queda en "loading" de 2 a 3 minutos mientras Windows Defender analiza la caché de paquetes. Después, un archivo de pruebas tarda unos 15 segundos. Para que sea más rápido, ejecuta las pruebas desde un solo tipo de shell y agrega exclusiones de Defender (como administrador) para el checkout, `%LOCALAPPDATA%\Pub\Cache` y el SDK de Flutter, o ponlos en una Dev Drive.
- **Compilaciones de Android en Windows:** el JDK, el SDK, los emuladores y las herramientas de lanzamiento se configuran como en [Compilaciones de Android en Windows](./android-windows.md).

## Reglas para cada cambio

1. **Solo carpetas abiertas.** Cambia las carpetas que lista `LICENSING.md`. El `package.json` raíz, `pnpm-workspace.yaml`, `pnpm-lock.yaml` y los demás archivos de configuración raíz los escribe la sincronización; si tu cambio necesita modificar alguno, indícalo en el pull request.
2. **Primero los contratos.** Cambia las rutas y los esquemas en `packages/contracts`, ejecuta `pnpm gen` y haz commit de lo que escribe. Nunca edites a mano el cliente de Dart generado (`dart/casama_api`).
3. **Sin secretos** en el código, los registros, los fixtures ni la salida de las pruebas.
4. **Pruebas con cada cambio.** Si una prueba falla, corrige la causa; no omitas la prueba.
5. **Los textos de la app** van en `client/lib/l10n/app_en.arb`.
6. **Las dependencias nuevas**, en su última versión compatible y compatibles con la licencia de la carpeta. Pon las actualizaciones en su propio commit.
7. **La documentación cambia junto con el comportamiento** que describe. La documentación para usuarios está en `docs-site/`.
8. **Formatea solo lo que tocas.** Ejecuta `npx biome check --write <files>` en el TypeScript que cambiaste y `dart format <files>` en los archivos de Dart que creaste. El código existente de la app no está al ancho de `dart format`, así que edita a mano los archivos de Dart existentes. No reformatees carpetas enteras.

## Enviar un cambio

1. Haz un fork del repositorio y crea una rama desde `main`.
2. Haz tu cambio en commits pequeños y enfocados, con pruebas.
3. Firma cada commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Esto agrega una línea `Signed-off-by` que certifica el [Developer Certificate of Origin](https://developercertificate.org/): que escribiste el cambio o tienes derecho a enviarlo.
4. Abre un pull request en `casama-ai/casama` y completa la plantilla: qué cambió, por qué y cómo lo probaste.
5. Firma una sola vez el [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) comentando en tu primer pull request: "I have read the Casama CLA (CLA.md) and I agree to it."

Una persona del equipo de mantenimiento lo revisa, normalmente en unos pocos días. Los pull requests pequeños se revisan más rápido.

**Qué pasa cuando lo aceptamos:** el repositorio público es una copia del repositorio privado de Casama, actualizada con un commit de sincronización cada vez. Una persona del equipo de mantenimiento copia tu pull request al repositorio privado, contigo como coautor, y ejecuta allí todas las comprobaciones. Tu cambio llega luego en el siguiente commit de sincronización, y cerramos tu pull request con un enlace a ese commit. Así que el pull request aparece como cerrado, no como fusionado, pero el cambio y tu crédito llegan al repositorio.

## Licencias

Las apps, `computerd` y las reglas de seguridad (las reglas sobre cuándo un bot debe preguntar antes, qué no puede hacer nunca en sitios web, quién puede hacer qué en un espacio de trabajo, las horas de silencio y cómo se ocultan los secretos), la imagen de la computadora del bot y la protección de red están bajo AGPL-3.0. Los SDK, la CLI, el servidor MCP, el kit de plugins, los ejemplos y esta documentación están bajo Apache-2.0, así que lo que construyas sobre Casama puede usar cualquier licencia. Casama Cloud funciona con Casama Engine, que no es de código abierto. Tu contribución se publica bajo la licencia de la carpeta que cambias, y toda contribución necesita el [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md), que se firma una sola vez. [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) tiene los detalles, y [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) cubre el nombre Casama en los forks.
