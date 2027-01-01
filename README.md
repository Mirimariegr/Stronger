# Cuerpo de bombero

App de entrenamiento para definir y ganar músculo, sin fecha de fin: las semanas siguen contando (13, 14, 15...) y cada 12 sube la carga. Web estática, sin compilación. Login, base de datos y fotos en Supabase.

## Puesta en marcha

1. **Supabase, base de datos.** Crea un proyecto o usa uno que ya tengas (todo va con el prefijo `stronger` y no toca lo demás). En *SQL Editor* pega todo `supabase/instalar.sql` y pulsa *Run*.
2. **Supabase, usuario.** En *Authentication > Users > Add user > Create new user* pon correo y contraseña y marca *Auto Confirm User*. En *Authentication > Sign In / Providers* desactiva *Allow new users to sign up*, solo si el proyecto es exclusivo de esta app. Si lo comparte con otra, déjalo como esté: cada usuario ve únicamente sus datos.
3. **Claves.** En *Settings > API Keys* copia la clave *publishable*, y la URL del proyecto. Ponlas en `config.js`. La clave *secret* nunca va aquí.
4. **Publicar.** En GitHub, *Settings > Pages > Deploy from a branch*, rama `main`, carpeta `/ (root)`. Con el plan gratuito el repositorio tiene que ser público; no contiene datos personales. Cada cambio en `main` se publica solo.

## Datos y permisos

- Tabla `public.stronger_registros`: una fila por elemento (`state`, sesiones `c1w1d0`, medidas `m2027-01-01`, fichas de foto `p...`). Las reglas RLS solo dejan leer y escribir las filas propias.
- Almacén privado `stronger-fotos`: `<id de usuario>/<foto>.jpg`, JPEG de menos de 1 MB. Mismas reglas.
- El navegador guarda una copia para entrenar sin cobertura y sube los cambios al volver. Al cerrar sesión se borra.

## Contraseña olvidada

El correo incluido en Supabase solo envía a miembros del proyecto, así que la app no ofrece recuperación por correo. La cambia quien administra, en *SQL Editor*:

```sql
update auth.users
set encrypted_password = extensions.crypt('CONTRASEÑA-NUEVA', extensions.gen_salt('bf'))
where email = 'correo@ejemplo.com';
```

Desde la app, con la sesión abierta, se cambia en *Progreso > Tu cuenta*.

## Archivos

- `index.html`: la app. Sin `config.js` funciona también como artifact de Claude, con su propia base de datos.
- `config.js`: URL y clave pública de Supabase.
- `vendor/supabase.js`: supabase-js 2.121.0 (licencia MIT).
- `marcas.js`: opcional y fuera del repositorio, marcas de partida.
