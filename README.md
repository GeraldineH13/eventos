# Misión Evento

Herramienta para organizar eventos entre amigas (despedidas, cumpleaños sorpresa, viajes, cenas): asistencia con motivos, decisiones con argumentos a favor y en contra y voto secreto, plata por cabeza, semáforo de presupuesto, termómetro de ganas, tablero de intereses de la homenajeada, temas y agenda.

- Página: `index.html` (un solo archivo). Se entra con link y nombre, sin cuentas.
- Base de datos: Supabase. Correr `supabase.sql` una vez y completar `SUPABASE_URL` y `SUPABASE_KEY` (clave anon/publishable) en `index.html`.
- Sin esos datos funciona en modo prueba, guardando solo en el dispositivo.

Nota: los datos los puede leer cualquiera que tenga el link de la página. El tope de presupuesto y los motivos se muestran ocultos en la interfaz, pero no están cifrados.
