# Evaluación: documentacion_g3_v1

(fuente: `50_documentacion/encargos/202701/20270101_documentacion_g3_v1/50_log.md` leído completo, 354 líneas, commit `docs(log)` `72195ce`)

Sesión redactora del 2027-01-01 (sesión 9 de `sistema_documentacion_proyectos`). El encargo cumplió su meta: las tres tareas terminaron, la FASE R dio APROBADO CON ADVERTENCIAS (0/0/2), los seis invariantes pasaron y la ficha validó (fuente: bloque J y FASE R del log). La versión aprobada de la guía de uso y de la documentación técnica está en `main`, y la suite anterior, en `_archivo/20270101/`.

Comprobado por la sesión redactora, aparte del log: los 14 archivos instalados tienen el md5 de la lista (fuente: `md5sum -c` sobre `anexos/50_t2_md5_instalado.txt`, 2027-01-01), y `origin/main` seguía en `73557d7`.

**Sobre el hallazgo de T1.** La medición de datos de personas dio 1 antes del commit de la suite. Era el parche de T2, que todavía estaba en el expediente y trae las líneas que quita. La decisión de seguir fue correcta: el parche nunca se commitea, y la misma medición dio 0 después de T2.

## Corrección posterior al encargo

La duda del log (R-09) era acertada: una frase de la sección 1 decía «esas capacidades» sin nombrar antes ninguna. Al buscar el mismo defecto en toda la guía aparecieron dos frases más. El titular aprobó las tres el 2027-01-01, y entran con el commit de esta evaluación:

| Marca | Sección | Qué se corrige |
|---|---|---|
| G-007 | 1 | Dice de qué capacidades se trata, con las palabras del marco de las Unidades de Monitoreo |
| G-070 | 6 | Nombra la columna de 2014 que se usa. Antes se podía entender que era la otra |
| G-002 | 9 | Dice qué distribución es la que conviene conocer |

Por eso cambiaron tres anexos: el respaldo de la guía, su manifiesto (huellas de las secciones 1, 6 y 9) y su tasa de edición. El encargo, el log y `anexos/50_t2_md5_instalado.txt` quedan como estaban y describen lo que se instaló en `2e872d5`: por eso el modo `instalado` del guion muestra desde ahora una diferencia, la de la guía.

## Pendientes para una sesión del proyecto

- Cambiar el título y el menú del sitio al nombre de la decisión `20261231_decision_documentacion_aprobada.md`, punto 1.
- Revisar en el `.gitignore` las dos líneas de la suite, `assets/` y `fonts/`, cuando se ordene el repositorio.

## Errores

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | cifra_sin_medir | no_aplica | otro | ninguna | se corrigió en el mismo log, con las tres secciones medidas |
