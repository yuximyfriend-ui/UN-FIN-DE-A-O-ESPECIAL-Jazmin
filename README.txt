# Un fin de año especial — Para Jazmin

## Qué incluye
- Calendario web adaptable a celulares.
- 24 regalos, con desbloqueo por fecha (1 al 24 de diciembre de 2026).
- Panel de administración con inicio de sesión.
- Edición de título, mensaje, tipo de sorpresa y enlace a imagen/video/cupón.
- Recompensas guardadas en Supabase para que se sincronicen entre dispositivos.

## Antes de publicar
Esta carpeta es un proyecto listo para configurar, pero todavía NO tiene un enlace público. Para que el administrador y Jazmin compartan los mismos regalos necesitás un proyecto online de base de datos y hosting.

1. Crear un proyecto Supabase (si las condiciones de edad del servicio requieren un adulto, pedile ayuda a un adulto responsable).
2. En Supabase, abrir SQL Editor y ejecutar todo el archivo `supabase-setup.sql`.
3. En Authentication > Users, crear el usuario administrador con tu correo y contraseña.
4. Copiar el UUID de ese usuario y ejecutar el INSERT comentado al final del SQL, reemplazando UUID_ADMIN.
5. En Project Settings > API, copiar Project URL y la clave anon/public.
6. Pegarlos en `config.js` (no pongas claves secretas/service_role en el navegador).
7. Publicar `index.html` y `config.js` juntos en un hosting estático HTTPS, por ejemplo Netlify o Cloudflare Pages.
8. Abrir la web, tocar “Acceso administrador”, iniciar sesión y preparar los 24 regalos.
9. Compartir el enlace público con Jazmin.

## Tipos de recompensa
- Mensaje: texto libre.
- Imagen: enlace directo a una imagen.
- Video: enlace directo a un video compatible con el navegador.
- Enlace/cupón: enlace a una sorpresa o premio.

## Importante
- El progreso de regalos abiertos se guarda en el navegador de Jazmin. Si cambia de navegador/dispositivo, ese progreso local no se sincroniza.
- Los regalos y sus contenidos sí se guardan online en Supabase.
- El enlace personalizado con dominio propio es opcional; primero se puede publicar con el enlace gratuito del hosting.
- Antes de compartir, probá los permisos y el calendario en una ventana privada y en otro dispositivo.
