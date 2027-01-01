# Cuerpo de bombero

App de entrenamiento para definir y ganar músculo, sin fecha de fin: las semanas siguen contando (13, 14, 15...) y cada 12 sube la carga. Un solo archivo, `index.html`, sin compilación ni dependencias (solo las tipografías de Google Fonts).

## Qué hace

- Calcula los pesos a partir de las marcas y registra series, con cronómetro de descanso.
- Cada 12 semanas mide la fuerza, sube las marcas, renueva accesorios y deja elegir objetivo: definir, ganar músculo o mantener.
- Guarda peso, cintura y fotos (frente, perfil, espalda) para comparar antes y ahora.

## Datos

| Dónde se abre | Dónde se guarda |
| --- | --- |
| Como artifact de Claude | Base de datos del artifact, en el espacio privado de cada usuario, más copia local |
| En cualquier otro sitio | Solo en el navegador (`localStorage` y, para las fotos, IndexedDB) |

Rutas en la base de datos, todas bajo `data/users/<id>/`:

- `state`: marcas, objetivo, ciclo actual e historial de ciclos
- `c<ciclo>w<semana>d<día>`: una sesión
- `m<fecha>`: peso y cintura de un día
- `p<marca de tiempo>`: ficha de una foto (fecha, postura)
- `fotos/img/p<marca de tiempo>`: la imagen, reducida a JPEG de menos de 180 KB

Este repositorio solo contiene código: ningún dato personal ni foto.

`marcas.js` (opcional, fuera del repositorio) define `window.MARCAS` con peso, altura, objetivo y marcas de partida. Sin él, la app usa valores de ejemplo.
