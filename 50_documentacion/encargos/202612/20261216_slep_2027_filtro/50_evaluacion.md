# Evaluación de la sesión redactora · slep_2027_filtro

- **Fecha:** 2026-12-16 (sesión 37).
- **Log leído completo:** `50_log.md`, 476 líneas, commit `docs(log)` `1996d6e` (fuente: lectura del archivo completo por el puente; `git log --oneline -6`).
- **Veredicto de la sesión redactora:** meta cumplida. Se confirma el `APROBADO CON ADVERTENCIAS` de FASE R.

## Verificación propia, independiente del log

- Árbol limpio y `main` local cuatro commits por delante de `origin/main` (`d61d3af`), sin push (fuente: `git status --porcelain` = 0 líneas; `git rev-parse --short origin/main`).
- El motor construido trae los 9 SLEP de 2027 con sus comunas y establecimientos municipales: Antofagasta 4 comunas y 65 RBD; Hanga Roa 1 y 2; La Quebrada 3 y 58; Los Cerezos 11 y 162; Los Copihues 3 y 75; Talagante 5 y 41; Valle Cachapoal 7 y 77; del Litoral 6 y 48; del Reloncaví 8 y 192. Total: 48 comunas y 720 RBD, igual a `<SLEPS r>` (fuente: JSON descomprimido de `40_salidas/motor_comparacion.html` con Python, en el puente).
- Chacabuco y Los Viñedos no aparecen, y del Litoral entra sin Santo Domingo, como pide D37-1 (fuente: misma lectura).

## Sobre la ejecución

- Los 7 errores propios (EP-01 a EP-07) son todos de forma: tandas que juntan dos mediciones, o una medición y una edición del log. Ninguno cambió un resultado, porque los esperados venían literales del encargo. Son de los tipos `medicion_en_tanda` y `lectura_agrupada`: 7 eventos en 4 fases.
- DP-01 (una llamada por cada hipótesis de una línea cuesta 8 llamadas extra) es razonable. Va a la sesión del kit como propuesta para el protocolo; no se corrige en este proyecto.
- La decisión autónoma de re-derivar el aviso de `ANIO_EN_CURSO` con el año del sistema en R es correcta: la salida del build no está versionada.

## Calidad del encargo

- `escapo_a` ninguno y 0 defectos: se confirman. Las premisas de §1 coincidieron con lo medido (2337 filas, 36 SLEP, md5 del xlsx, `celdas=8720`, 12 y 35 pruebas).
- Una omisión de redacción que el log detectó (R-28): T2 no mandaba reescribir el comentario del inciso (b) de 4.2 de `30_construir_auxiliares.R`, que sigue diciendo «administran sus establecimientos desde este año» y ya no describe a los SLEP de 2027. Es un defecto de alcance de la sesión redactora (`alcance_insuficiente`, que debió detectar la capa 2, revisor técnico) y no del ejecutor.

## Dudas del log

- R-28 (comentario del inciso (b)): **sí**. Se corrige en el próximo encargo de la sesión 37, junto con el cambio de olas de la vista (D37-5), con el texto: los SLEP con traspaso entre `ANIO_DATOS_VIGENTE + 1` y `ANIO_EN_CURSO + 1` ya administran sus establecimientos o están por recibirlos, y en el directorio aún figuran como municipales.

## Para el titular

- La revisión visual del filtro en `40_salidas/motor_comparacion.html` sigue pendiente; los datos del JSON ya están verificados arriba.
- Riesgo de vigencia: el directorio es del 2026-11-26. Los municipios podían pedir postergar su traspaso del 1 de enero de 2027 hasta un mes antes de esa fecha, así que el listado de 2027 (por ejemplo, las comunas de La Quebrada) puede cambiar con un directorio posterior. Si llega una versión nueva, basta con reemplazar el xlsx: el motor y, después de D37-5, también la vista, la toman sin cambiar código.
