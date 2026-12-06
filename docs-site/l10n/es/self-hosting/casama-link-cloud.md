# Modelos, computadoras y créditos de Casama Cloud

Ejecuta tu propio servidor de Casama y deja que Casama Cloud pague las llamadas a los modelos, aloje las computadoras de los bots, o ambas cosas. Tus bots, chats, memoria y archivos se quedan en tu servidor.

Hay dos formas de hacerlo:

- **[Con un solo interruptor](#use-casama-cloud-models):** activa **Casama Cloud** en **Ajustes → Modelos**. No hay claves que copiar. Es la primera mitad de esta página.
- **[Con una clave manual](#the-manual-way-a-casama-link-key):** crea una clave de Casama Link a mano. La necesitas para las computadoras en la nube, y también sirve para los modelos. Es la segunda mitad.

Esta es la mitad de pago de Casama Link. La mitad gratuita, una dirección a la que tu teléfono puede llegar más las notificaciones, está en [Usa tu servidor en tu teléfono](/self-hosting/remote-access). Consulta la [descripción general de Casama Link](/guide/casama-link) para ver cómo encajan las dos.

¿Prefieres dejar de ejecutar un servidor? Consulta [Mover a Casama Cloud](/self-hosting/move-to-cloud).

## Usar los modelos de Casama Cloud

Con un solo interruptor, tus bots usan los modelos de Casama, pagados con un plan de Casama Cloud. Puedes activarlo o desactivarlo cuando quieras.

1. Abre **Ajustes → Modelos** y elige **Casama Cloud**. Solo los administradores del servidor ven el interruptor. Las demás personas ven quién paga.
2. Inicia sesión con tu cuenta de Casama. Si ya iniciaste sesión para tu licencia, este paso se omite.
3. Elige quién paga. Elige un espacio de trabajo de Casama Cloud que te pertenezca o que administres. Si no tienes ninguno, elige **Crear uno**.
4. Elige un plan, salvo que el espacio de trabajo ya tenga uno que cubra esto. O elige **Pruébalo primero**.
5. Revisa la pantalla de resumen y luego elige **Activar Casama Cloud**.

Desde una terminal, para un servidor sin ninguna app abierta:

```sh
casama selfhost cloud-models on --workspace "My workspace"
casama selfhost cloud-models status
casama selfhost cloud-models off
```

`on` inicia sesión en Casama Cloud con tu cuenta y le entrega al servidor un código de un solo uso, así tu sesión de Cloud nunca llega al servidor. La CLI también debe tener la sesión iniciada en el servidor como su administrador. Consulta [CLI](/develop/cli).

### Quién paga

Paga el espacio de trabajo de Casama Cloud que elijas, nunca tu licencia. Una licencia personal, de prueba o de empresa no influye en esto. El plan, el uso incluido y el límite diario del espacio de trabajo se comparten con todo lo demás que usa en Cloud y con cada servidor que paga. No hay un precio aparte para el autoalojamiento. Los planes gratuitos de Cloud no cuentan: hace falta un plan de pago o créditos comprados.

### Uso gratuito para probar

**Pruébalo primero** da unos $0.50 de uso gratuito, una vez por cuenta de Casama: varios cientos de mensajes. No requiere ninguna compra. Cuando se acaba, la pantalla te pide elegir un plan.

### Qué se comprueba

Cada llamada se comprueba en Casama Cloud antes de ejecutarse:

- **Plan.** El espacio de trabajo tiene un plan de pago, créditos comprados o uso gratuito disponible.
- **Puestos.** En un servidor de empresa o de prueba, las personas que usan el servidor se cuentan como puestos en Cloud. Por encima de los puestos del plan, cada persona extra se cobra al precio por persona extra de Cloud. La pantalla de resumen dice cuánto cuesta antes de que confirmes.
- **Límite diario.** Cloud y cada servidor que paga el espacio de trabajo comparten un mismo límite diario, así que usarlo en dos lugares no permite gastar más que el límite.
- Los **créditos** alcanzan para la llamada.

### Facturación

Las llamadas se cobran al precio de Casama Cloud, primero del uso incluido del espacio de trabajo y después de sus créditos. Esas mismas llamadas aparecen en la pantalla **Facturación** del espacio de trabajo con el nombre de tu servidor, y en la pantalla **Uso** de tu servidor, con el uso incluido que queda y el gasto de hoy frente al límite.

### Qué cambia la pantalla de resumen

- **El chat y el trabajo en segundo plano** cambian para los bots que elijas. De forma predeterminada, son los bots sin una clave que funcione. Cada bot muestra qué usaba antes y qué usa ahora, y te avisa cuando el nuevo modelo puede responder de forma más breve o con menos cuidado. Si tienes dudas, prueba primero con un bot.
- **La búsqueda en la memoria, las imágenes, la lectura en voz alta y el dictado** cambian solo donde ninguna de tus propias claves cubre la tarea. La memoria es una opción aparte: se vuelve a indexar en segundo plano y la búsqueda sigue funcionando por palabras mientras se pone al día.
- **La voz en vivo, las llamadas telefónicas y el video** siguen usando tus propias claves.

Casama elige el modelo para cada tarea, y puede cambiarlo a medida que salen otros mejores. No tienes nada que actualizar.

### Miembros en un servidor de empresa o de prueba

Los administradores eligen quién puede usar Casama Cloud (todo el mundo o personas concretas) y pueden fijar un límite diario por persona. Las personas ven **Casama Cloud, pagado por** y el nombre del espacio de trabajo en el modelo de un bot, y reciben un aviso la primera vez que uno de sus bots responde a través de él.

### Tu propia clave como respaldo

Activa **Si Casama Cloud se agota o no responde, usar mi propia clave** para que tus bots respondan con tu propia clave cuando Cloud no pueda. Cada una de esas respuestas indica que vino de tu propia clave. Está desactivado de forma predeterminada y solo aparece cuando tienes una clave que funciona. Un respaldo en la otra dirección (tu propia clave falla y responde Cloud) se configura en **Cuando Casama Cloud no pueda responder**.

### Desactivarlo

Elige **Desactivar** en la misma pantalla. Muestra cada bot y la clave a la que vuelve: su clave anterior si todavía funciona; si no, la clave predeterminada del espacio de trabajo; si no, **Necesita una clave**. Confirma y los modelos de Casama Cloud se detienen al instante. No cambia nada más y puedes volver a activarlo cuando quieras.

### Cuando se detiene

Nada falla en silencio. Los bots responden una vez con palabras sencillas, y las rutinas esperan y continúan solas cuando se resuelve la causa. Mientras espera, el servidor comprueba Casama Cloud cada 15 minutos.

| Qué pasó | Qué ven las personas | Qué hacer |
| --- | --- | --- |
| Uso incluido o créditos agotados | “No queda uso de Casama Cloud para este mes.” | **Recargar** o **Usar mi propia clave** |
| Límite diario alcanzado | “Se agotó el límite de hoy de Casama Cloud.” Indica cuándo se restablece | Esperar o **Usar mi propia clave** |
| Sin plan de pago | “Casama Cloud necesita un plan en” el espacio de trabajo | **Ver planes** |
| El plan terminó | “El plan de Casama Cloud en” el espacio de trabajo “terminó.” Recibes avisos 3 días y 1 día antes | **Renovar** o **Usar mi propia clave** |
| El plan no cubre a todos | “El plan en” el espacio de trabajo “no cubre a todas las personas que usan Casama Cloud aquí.” | Administrador: añadir puestos o cambiar el plan |
| Una persona alcanzó su límite | “Alcanzaste el límite de hoy de Casama Cloud en este servidor.” | **Pedir a un administrador** o esperar a que se restablezca |
| Una persona no tiene permiso | “Tu administrador aún no activó Casama Cloud para ti.” | **Pedir a un administrador** |
| Servidor desconectado o clave revocada | “Se desconectó Casama Cloud de este servidor.” | Administrador: **Reconectar** |
| No se puede conectar con Casama Cloud | El servidor lo intenta tres veces sin avisar y luego muestra “No se puede conectar con Casama Cloud ahora mismo. Volviendo a intentarlo.” | **Usar mi propia clave** o esperar |
| Licencia del servidor vencida | La pantalla de la licencia, como siempre | Renovar la licencia |

Con el respaldo activado, cada uno de estos casos se responde con tu propia clave, y lo indica una vez al día. Antes de alcanzar un límite, al 80% del uso incluido o del límite diario, recibes un aviso en pantalla y una notificación con **Recargar** o **Usar mi propia clave**.

Qué se envía a Casama Cloud: consulta [Qué se envía a casa](/self-hosting/what-goes-home#casama-cloud-models).

## La forma manual: una clave de Casama Link

Usa una clave que crees a mano para las computadoras en la nube, o para los modelos en un servidor que no tiene una app donde activar el interruptor. Se factura igual que lo anterior.

### 1. Crea una clave en Casama Cloud

Tienes que ser propietario o administrador del espacio de trabajo en la nube.

1. En la app de Casama Cloud, abre **Ajustes → Facturación**.
2. Abre **Cargos por servidor, servidores de Casama Link y claves**.
3. En **Casama Link**, elige **Nueva clave de Casama Link**.
4. Escribe un **Nombre del servidor**, como `home-server`, y elige **Crear**.
5. Copia la clave. Empieza por `kcc_` y solo se muestra una vez.

Una clave creada desde la app puede usar tanto computadoras como modelos. Con la API puedes elegir qué puede hacer una clave con `scopes` en `POST /v1/orgs/{id}/link/keys`:

| Alcance           | Permite al servidor                                  | Gasta créditos |
| --------------- | ------------------------------------------------ | -------------- |
| `computers`     | Crear y usar computadoras en Casama Cloud         | Sí            |
| `models`        | Llamar a modelos a través de Casama Cloud                 | Sí            |
| `remote_access` | Tener una dirección `casama.link`                     | No             |
| `push`          | Enviar notificaciones a las apps de las tiendas             | No             |

Una clave creada al vincular (`casama selfhost remote on`, o **Usar en tu teléfono** en la app) solo tiene `remote_access` y `push`.

### 2. Configura tu servidor

Añade los dos valores a `.env`:

```sh
CASAMA_CLOUD_URL=https://api.casama.ai
CASAMA_CLOUD_KEY=kcc_...
```

Luego ejecuta `casama selfhost up`. La API y el worker ofrecen ahora un proveedor de computadoras llamado `casama-cloud`.

::: tip Una clave por servidor
Un servidor guarda un solo `CASAMA_CLOUD_KEY`. Para usar a la vez computadoras en la nube o créditos y el acceso remoto, crea la clave con la API con los cuatro alcances, ponla en `.env` y luego ejecuta `casama selfhost remote on`, que conserva una clave que ya puede tener una dirección. Si vuelves a vincular, la clave se reemplaza por una que no puede gastar créditos.
:::

### 3. Usa computadoras en la nube

Crea una computadora con el proveedor `casama-cloud` a través de la API:

```http
POST /v1/computers
Content-Type: application/json

{ "org_id": "<workspace id>", "name": "Cloud computer", "kind": "team", "provider": "casama-cloud" }
```

La computadora se ejecuta en Casama Cloud, y los bots la usan como cualquier otra: shell, archivos, navegador, suspender y reactivar. Si el servidor no tiene `CASAMA_CLOUD_KEY`, la solicitud falla con `link_cloud_off`. Si la clave no tiene el alcance `computers`, Casama Cloud la rechaza con `computers_unavailable`. Consulta [API](/develop/api) y [Computadoras](/guide/computers).

### 4. Usa la clave para los modelos

Con la clave en `.env`, el servidor la lee cuando la necesita. Si usaste la forma con un solo interruptor, sáltate este paso: el servidor ya tiene una clave. Para usar la clave como una clave de modelo normal, añade una clave de modelo de OpenRouter que apunte a Casama Cloud, con la clave de Casama Link como clave de API:

```sh
casama credential add --provider openrouter --label "Casama Cloud" \
  --base-url https://api.casama.ai/link/v1/models \
  --key kcc_...
```

Luego elige esa clave y un modelo en los ajustes de un bot. Casama Cloud pasa las llamadas a su propio proveedor de modelos (OpenRouter de forma predeterminada) y cobra el costo que informa ese proveedor. Una llamada puede pedir como máximo 32,768 tokens de salida (lo que pase de eso se recorta), y necesita créditos suficientes para su prompt y esa salida. Una llamada en streaming que detengas antes de tiempo se cobra por su prompt y lo que se generó, razonamiento incluido.

### Facturación de computadoras y claves

| Qué                | Cómo se cobra                                              |
| ------------------- | ------------------------------------------------------------ |
| Tiempo de computadora en la nube | Por hora, desde que se crea o se reactiva hasta que se suspende o se elimina          |
| Llamadas a modelos         | El costo que informa el proveedor, con el margen de Casama Cloud     |

El uso aparece en la pantalla **Facturación** del espacio de trabajo en la nube con el nombre de tu servidor, y se descuenta de sus créditos. Cuando se acaban los créditos, las computadoras nuevas, las reactivaciones, los comandos y las llamadas a modelos se rechazan con `out_of_credits` hasta que se añadan créditos. Las llamadas a modelos también se detienen por el resto del día cuando el espacio de trabajo alcanza su límite diario de créditos para modelos. Consulta [Uso, presupuestos y planes](/guide/usage).

Las computadoras en la nube siguen el plan del espacio de trabajo en la nube y se cuentan junto con sus propias computadoras alojadas: cuántas computadoras puede tener y ejecutar a la vez (`plan_limit`), sus horas de computadora del mes (`computer_hours_exceeded`) y el tamaño de sus computadoras (si se pide un tamaño mayor, se reduce al del plan). Cuando el espacio de trabajo se queda sin créditos o sin horas de computadora, Casama Cloud suspende por su cuenta las computadoras en ejecución, y la siguiente reactivación las restaura desde esa suspensión.

### Revocar una clave

1. En Casama Cloud, abre **Ajustes → Facturación** y luego **Cargos por servidor, servidores de Casama Link y claves**.
2. En **Casama Link**, elige el icono de eliminar junto al servidor.
3. Confirma con **Revocar**.

Ese servidor deja de usar computadoras en la nube y créditos de inmediato. Si la clave también tenía una dirección, la dirección también se elimina.

### Límites

- La vista en vivo y las terminales de las computadoras en la nube no están disponibles a través de Casama Link. Los bots pueden seguir usando la computadora.
- La app no tiene una opción para elegir el proveedor `casama-cloud` al crear una computadora. Usa la API.
- Una computadora en la nube pertenece al espacio de trabajo en la nube que la creó primero. Otros espacios de trabajo en la nube no pueden usarla.

## Relacionado

- [Mover a Casama Cloud](/self-hosting/move-to-cloud)
- [Qué se envía a casa](/self-hosting/what-goes-home)
- [Descripción general de Casama Link](/guide/casama-link)
- [Usa tu servidor en tu teléfono](/self-hosting/remote-access)
- [Proveedores de computadoras](/self-hosting/computers#casama-link-computers)
- [Configuración](/self-hosting/configuration#casama-link)
- [Uso, presupuestos y planes](/guide/usage)
- [CLI](/develop/cli)
