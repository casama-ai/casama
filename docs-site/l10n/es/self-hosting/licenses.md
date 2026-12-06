# Licencias

Un servidor de Casama autoalojado funciona con una clave de licencia. Hay tres tipos.

| | Personal | Prueba | Empresa |
| --- | --- | --- | --- |
| **Para quién es** | Una persona, uso personal, en tu propia computadora o servidor | Evaluar Casama para una empresa | Trabajo y empresas |
| **Precio** | Gratis | Gratis | $29 por usuario activo al mes, o $24 al mes con facturación anual. [Contáctanos](mailto:partners@casama.ai) |
| **Cómo se obtiene** | Inicia sesión con tu cuenta de Casama | Pídela en [casama.ai/self-hosted](https://casama.ai/self-hosted); la clave llega por correo | Escribe a [partners@casama.ai](mailto:partners@casama.ai); la clave llega por correo |
| **Duración** | 30 días, se renueva sola en línea | 30 días | Según lo acordado |
| **Personas** | Un miembro | Lo fija la clave | Usuarios activos hasta los puestos |

## Personal

La licencia personal es gratis. Es para una persona y para uso personal, no para trabajo ni para una empresa. Cubre tu propia computadora o tu propio servidor.

Incluye lo que tiene un usuario de Casama Cloud Pro, sin los modelos de Casama Cloud: un miembro, tantos bots como pueda ejecutar tu máquina, tus propias claves de proveedores y endpoints compatibles con OpenAI (incluidos los locales), y una dirección de [Casama Link](/self-hosting/remote-access).

Los espacios de trabajo compartidos, el inicio de sesión único y la exportación de auditoría necesitan una licencia de empresa. Invitar a una segunda persona te pide una.

**Para obtenerla**, inicia sesión con tu cuenta de Casama cuando tu servidor te lo pida. En la app de escritorio, es un paso de la configuración. En un servidor, usa la app de Casama conectada a él o ejecuta `casama selfhost license personal`. Si todavía no tienes una cuenta de Casama, puedes crearla en el mismo paso: pedir una licencia personal deja pasar tu dirección de correo aunque no esté en la lista de invitaciones.

## Empresa

Una empresa necesita una licencia de pago por cada usuario activo: $29 por usuario activo al mes, o $24 al mes con facturación anual. Un usuario activo es un miembro que usó el servidor ese mes. Escribe a [partners@casama.ai](mailto:partners@casama.ai). Una licencia anual puede añadir el inicio de sesión único, el reenvío del registro de auditoría y una clave sin conexión.

### Pruébalo primero

Escribe tu dirección de correo en [casama.ai/self-hosted](https://casama.ai/self-hosted) y te enviamos por correo una clave de prueba de 30 días. La clave se vincula a tu servidor la primera vez que se renueva.

### Puestos

Una licencia de empresa cuenta los usuarios activos. Cuando todos los puestos están ocupados, añadir un miembro falla con `license_seats` hasta que tengas más puestos o quites a alguien.

### Claves sin conexión

Una clave sin conexión, que forma parte de una licencia anual, no se renueva en línea. Escríbela como cualquier otra clave. Pide una nueva antes de que caduque.

## Escribir una clave

Haz una de estas cosas:

- Abre la app de Casama conectada a tu servidor y elige escribir una clave de empresa.
- Ejecuta `casama selfhost license` en el servidor.
- Ponla en `.env` como `CASAMA_LICENSE_KEY` y luego ejecuta `casama selfhost up`.

Mientras un servidor no tiene licencia, cualquiera que pueda llegar a él puede escribir la primera. Después, solo un propietario de la instancia puede cambiarla. Una clave que configures en la app o con la CLI se guarda en la base de datos y tiene prioridad sobre la de `.env` cuando es más reciente.

## Renovación

Las claves personales y de prueba duran 30 días. A partir del día 20, el servidor las renueva en segundo plano en `api.casama.ai`. Necesita HTTPS saliente de vez en cuando. La renovación solo envía lo que aparece en [Qué se envía a casa](/self-hosting/what-goes-home).

## Cuando vence una licencia

Tus datos nunca se bloquean. Iniciar sesión, leer, exportar y las copias de seguridad siguen funcionando.

| Cuándo | Qué pasa |
| --- | --- |
| Antes de que venza | Todo funciona |
| 14 días después de que vence (periodo de gracia) | Todo funciona, y un aviso indica cómo renovarla |
| Después del periodo de gracia | Las nuevas ejecuciones de los bots se detienen con `license_expired`. Leer, exportar y las copias de seguridad siguen funcionando |

Renueva o escribe una clave nueva y los bots vuelven a funcionar.

## Pasar a una computadora nueva

Recibes una licencia personal por cuenta. Para cambiarte, instala Casama en la computadora o el servidor nuevo e inicia sesión con la misma cuenta de Casama. La licencia pasa ahí, y el servidor anterior deja de renovarla. La clave del servidor anterior dura hasta que vence, y luego se aplica el periodo de gracia.

Para llevarte tus datos, [haz una copia de seguridad](/self-hosting/operations#back-up-your-server) del servidor anterior y restáurala en el nuevo.

## Consultar tu licencia

La app muestra el estado de la licencia. `casama selfhost license` lo muestra en una terminal. El servidor también responde sin iniciar sesión:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Devuelve el estado (`setup`, `active`, `grace` o `expired`), la edición, cuándo caduca la clave, cuándo termina el periodo de gracia, los miembros y los puestos, y la versión del motor.

## Condiciones

La licencia no permite quitar ni saltarse la comprobación de licencia, compartir una clave ni ofrecer el motor a otros como servicio alojado. Las condiciones completas vienen con la licencia, y [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) indica qué es de código abierto.

## Relacionado

- [Autoalojamiento](/self-hosting/)
- [Actualizaciones y reversión](/self-hosting/updates)
- [Qué se envía a casa](/self-hosting/what-goes-home)
