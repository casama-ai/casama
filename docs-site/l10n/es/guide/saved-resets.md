# Recargas guardadas

Una recarga guardada vuelve a llenar los créditos incluidos de tu espacio de trabajo. El administrador de tu servidor puede darte una después de una interrupción del servicio o como gesto de buena voluntad. No se puede comprar ni ganar.

Búscala debajo del medidor de créditos en **Uso** o **Facturación**. El mensaje muestra el vencimiento exacto en tu hora local. Los propietarios del espacio de trabajo pueden elegir **Usar recarga** y revisar el monto de la recarga antes de confirmar. Los demás miembros del espacio de trabajo pueden ver la recarga, pero no usarla.

Una recarga completa el saldo incluido; usarla cuando está casi lleno da poco crédito. Nunca recarga más de lo que el periodo realmente otorgó, como el monto menor de una prueba, y un segundo espacio de trabajo gratis que no recibe créditos gratis tampoco recibe ninguno de una recarga. No toca el crédito comprado. Con un saldo negativo, parte de la recarga paga primero lo que se debe. El crédito recargado vence al final del periodo de facturación actual. Una recarga también puede quitar el tope diario de modelos o recargar las horas de computadora del mes, si el administrador incluyó esas opciones. Quitar el tope diario vale en todas partes: chat, llamadas de voz, Casama Link y avisos. El propietario del espacio de trabajo no puede deshacer la confirmación.

Una campaña en pausa, un presupuesto de campaña agotado, el saldo del periodo del espacio de trabajo o que todavía no haya nada que recargar pueden hacer que una recarga no esté disponible por un tiempo; la fila debajo del medidor dice cuál es el motivo. Su vencimiento sigue corriendo. Si hay varias recargas guardadas, primero se usa la disponible que vence antes.

## Para propietarios de instancias

Abre **Admin → Resets**. Activa las recargas guardadas, define el saldo del periodo y el límite de recargas acumuladas, y luego crea una campaña. Elige el público, el inicio y el vencimiento, el porcentaje de recarga, un tope por uso opcional, un presupuesto total opcional y las notificaciones de llegada y recordatorio. Revisa el número de destinatarios y la exposición máxima de crédito antes de guardar. Las campañas nuevas son borradores; elige **Schedule** para lanzarlas.

Los filtros de público se combinan. Las listas vacías de planes o de espacios de trabajo dejan esos filtros sin restricción. La lista de espacios de trabajo se fija cuando empieza la campaña. Se omiten los espacios de trabajo que ya tienen el número máximo. No se agrega ninguna recarga a un espacio de trabajo que se suscribe después del lanzamiento.

Las campañas en borrador y programadas se pueden editar por completo. Después del lanzamiento, el público y los ajustes de recarga quedan fijos. Pausar detiene el canje mientras el vencimiento sigue corriendo. Cancelar detiene todas las recargas sin usar. Solo se pueden eliminar los borradores. Para cambiar el público de una campaña lanzada, cancélala y crea otra.

Mientras las recargas guardadas están desactivadas, no se entrega nada: una campaña programada espera y se lanza cuando se activan (si no venció), y una recarga individual se rechaza.

Usa el campo de ID del espacio de trabajo para dar una recarga individual, cargar el historial, retirar una recarga sin usar o deshacer la parte no gastada de una recarga usada. **Copy CSV** copia todo el historial de auditoría filtrado. El historial se conserva después de eliminar un borrador o un espacio de trabajo.

Los desarrolladores usan `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` con `CASAMA_API_URL` y `CASAMA_ACCESS_TOKEN_FILE` apuntando a un archivo con un token de propietario de la instancia. Esto usa la misma autorización y el mismo registro de auditoría que la app. No pongas el token en un argumento del comando. El endpoint `/v1/admin/limit-resets/events.csv` transmite todo el registro filtrado. El endpoint de eventos JSON acepta los filtros `campaign_id`, `org_id` y `limit` para exportar un historial más acotado.

El [bot de administración](./workspaces.md#the-admin-bot) del propietario de la instancia también puede hacer todo esto desde un chat. Lee sin preguntar; cada cambio espera la aprobación del propietario, y una campaña que propone siempre tiene un presupuesto total.

Las recargas guardadas se ocultan en los servidores con la facturación desactivada.
