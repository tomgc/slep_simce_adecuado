# Evaluación · avances_y_alertas

- **Fecha:** 2026-12-18 (sesión redactora 37).
- **Log leído completo:** `50_log.md`, 489 líneas, md5 `462b9c34ec0bfff9a1932067598fd0bd`, commit `docs(log)` `b9e715b` (fuente: `wc -l`, `md5sum` y lectura del archivo en la estación por el puente).
- **Veredicto:** meta cumplida; T1 (`1c217b6`) y T2 (`d5f2ad9`) completadas, con los parches aplicados tal cual; FASE R `APROBADO CON ADVERTENCIAS` (B/R/A 0/0/1); 🔒 4/4 PASA; 69 `esperado:` y 69 `obtenido:`; ningún defecto del encargo (fuente: ficha, bloque J y FASE L paso 7 del log).

## Contraste con lo previsto por la sesión redactora

| Medición | Previsto (§1 y §5 del encargo) | Medido en la estación | Fuente |
|---|---|---|---|
| Parches | `--numstat`, `<BASE T1>`, `<BASE T2>` y md5 de `10_alertas.R` de §1 | iguales | log, FASE 0 y pasos 3 de T1 y T2 |
| Reglas (`<TALERT>`) | 16 casos | 16 casos | log, FASE T1 y FASE R |
| Intermedios (`<MD5S>`) | iguales a FASE 0 | `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` en pre, f0, T1, T2 y r | log, todas las fases |
| Bloques del motor (`<BLOQUES>`) | solo `alertas` nuevo | igual | log, FASE T1 y FASE R |
| Cifras (`<ALERTAS>`) | SLEP Costa Central `60 15 13 3 7 8 1 2 3 13 19`; país `3886 10.4 10.6`; `coinciden TRUE` | igual | log, FASE T1 y FASE R |
| Textos (`<TEXTOS>`) | `motor 0 0 0 0 vista 0 1` → `motor 1 1 2 0 vista 1 0` | igual | log, FASE 0 y FASE T1 |
| Vista | `f8f031324e04e888f4d56c3787b37c10` → `da46d8aed288b76ccea9a9a89f48dbfd` | igual | log, FASE 0 y FASE T1 |
| Baterías | motor 13/13 → 16/16; vista 36/36 | igual (motor en 103 s y 126 s) | log, FASE 0, T1 y FASE R |
| Controles plantados | `indep_cc … 7 1 2 3 13 22|coinciden FALSE`; `bloques_cambiados datos` | iguales, los dos dispararon | log, FASE R paso 6 |

## Revisión visual de la sesión redactora

Sobre las salidas de la estación, copiadas al contenedor y abiertas en Chrome (fuente: `chromote`, sesión redactora; vista con md5 `da46d8aed288b76ccea9a9a89f48dbfd`, motor `8f4cea2520966d637e9fdca252740859`):

- **1280 px.** La franja dice «SLEP Costa Central» con «Todos | Básica | Media». La frase de apoyo está completa. El resumen dice «15 tienen las dos pruebas bajo el percentil 20» y «11 establecimientos tienen un avance», las dos marcadas, y «Quedan fuera del cálculo 7 establecimientos: 5 porque tuvieron menos de 10 estudiantes evaluados en 2025 … y 2 porque tienen resultado en una sola de las dos pruebas». Las tarjetas dicen 8, 1, 2, 3, 13 y 19. La tabla muestra 46 filas (44 establecimientos). Al elegir la primera tarjeta la tabla baja a 8 filas.
- **Bloque fijo.** Al bajar por la tabla quedan fijos el menú, la leyenda y el encabezado de la tabla.
- **Recuadro.** Con el puntero sobre la columna gráfica se abre el recuadro con la serie 2022 a 2025 y el % Adecuado con su signo.
- **Nombre de fila.** Lleva a `#comparacion` con 1 entidad («RBD … · VIÑA DEL MAR») y Básica elegida.
- **Selector y menú.** Panorama muestra «Básica,Media». El menú de las dos salidas incluye «Avances y alertas» (en la vista, `index.html#alertas`).
- **Textos.** La página no tiene ningún «%» con espacio antes ni la expresión «peor situación».
- **375 px.** El ancho de la página es de 360 px, sin desborde. La tabla se desplaza en horizontal dentro de su contenedor. El menú de pantallas, ya fijo antes de este encargo, ocupa unos 170 px de alto: queda como observación para una sesión de diseño, fuera de D37-9.
- **Descarga CSV.** No se revisó a mano. La cubre M16 (BOM y líneas iguales a las filas más una), que pasó.

## Errores

- **EP-01 y EP-02** (ejecución) son de forma: una medición y una lectura, o una edición y una medición, quedaron en la misma tanda. Ninguno cambió un resultado.
- **A-1** (ADVIERTE) es de forma: las lecturas previas a la creación del log quedaron listadas en FASE 0.
- **Premisa imprecisa del encargo, sin efecto.** §4 decía que con T1 la batería del motor tarda «unos 40 s más»; tardó 23 s más (103 s → 126 s). Como no era un esperado, no es un defecto.
- **Re-derivación débil.** R-03 re-deriva el md5 de los depositados con `--check --reverse`, que comprueba que el parche calza pero no recuenta el md5. Queda como observación para el protocolo.

## Para el próximo encargo

- Una premisa de duración va como rango medido en la simulación, o no va.

## Pendientes del titular

- La copia de `40_salidas/motor_comparacion.html` y `40_salidas/trayectorias_traspasos.html` a `docs/`, y el push de los commits locales (`b18146e`, `1c217b6`, `d5f2ad9`, `b9e715b`, más el de esta evaluación y el `deploy(pages)`).
