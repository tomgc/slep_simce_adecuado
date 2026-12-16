# Evaluación · olas_directorio

- **Fecha:** 2026-12-16 (sesión redactora 37).
- **Log leído completo:** `50_log.md`, 502 líneas, commit `docs(log)` `4e3f5e1` (fuente: lectura del archivo copiado desde la estación).
- **Veredicto:** meta cumplida; FASE R `APROBADO CON ADVERTENCIAS` (B/R/A 0/0/3); 🔒 4/4 PASA; 73 `esperado:` y 73 `obtenido:`, sin FALLA de datos ni de baterías (fuente: log L44-46 y L499).

## Contraste con lo previsto por la sesión redactora

| Medición | Previsto (§1 del encargo) | Medido en la estación | Fuente |
|---|---|---|---|
| Vista escrita tras T1 | `e9233256baa6de8b0d0dab95d9ddaf3f` | igual | log L211 |
| Vista | `futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408` | igual | log L207 |
| Textos nuevos | `js 1 nota 1` | igual | log L208 |
| Batería de la vista | 36/36 | 36/36, R6 y R7 en Chrome incluidas | log L209 |
| Mensaje del directorio | 1 línea, `346 comunas; 3 postergadas ... 2035` | 1 | log L206 |
| Intermedios y motor | sin cambio | MD5S iguales en cinco mediciones; `motor_igual: TRUE` | log L132, L210, L212, L360-362 |
| Parches | md5 y `--numstat` de §1 | iguales | log L203-204, L272-273 |

La simulación del contenedor anticipó cada cifra y el md5 exacto de la vista; los únicos datos que solo la estación podía dar (R6, R7 y D10 en Chrome, el build completo) también pasaron.

## Errores de ejecución (EP-01 a EP-06)

Los seis son de forma y ninguno cambió un resultado (fuente: log L473-478). EP-06 es el único que costó una llamada: la ficha no validó al primer intento porque T1, T2 y FASE R abrieron con `dato: inicio <marca> (texto)` en vez de la marca sola (EP-03), y la duración activa quedó `no_medible`. EP-01 repite el EP-01 de `<EXP1>` pese a la regla explícita de §0.3.

## Para el próximo encargo

- Dar el literal de apertura de sección (`dato: inicio <marca>`, nada más en la línea) junto al `date` de §5, porque el validador no lee una marca con texto detrás (EP-03 y EP-06).
- EP-01 reincide en dos encargos seguidos: la primera instrucción del encargo podría ser «la primera llamada es la herramienta de lectura sobre este archivo; ninguna llamada a la shell antes».

## Pendientes del titular

- Revisión visual de `40_salidas/trayectorias_traspasos.html` (rótulo del referente, más largo, a 1280 px y 375 px; tooltip; nota del referente; cohorte 2027 con 9 unidades) y de `40_salidas/motor_comparacion.html` (un SLEP de 2027 en el filtro).
- Después, copia de las dos salidas a `docs/` y push de `0f733d4..4e3f5e1` junto con los commits de `<EXP1>`.
