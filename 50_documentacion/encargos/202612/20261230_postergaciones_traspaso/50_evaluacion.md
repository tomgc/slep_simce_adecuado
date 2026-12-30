# Evaluación: comunas que postergaron su traspaso y catálogo de SLEP hasta 2027

(fuente: 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/50_log.md leído completo, 288 líneas)

- **Fecha:** 2026-12-30 (sesión 39).
- **Veredicto:** meta cumplida. T1 (`247abee`), T2 (`fb1ebdb`) y T3 (`1d40f84`) completadas; FASE R en APROBADO CON ADVERTENCIAS (1 ADVIERTE); 3 de 3 candados en PASA. Sin publicar, como se pidió.
- **Contraste con la sesión redactora:** sobre los archivos que dejó la estación, el catálogo da `2992 07719a36f9949145de8631d4b5ddd2dd`. Frente al sitio publicado, en el motor cambian solo el catálogo de SLEP, los resúmenes de «Avances y alertas» de Antofagasta, Valle Cachapoal, La Quebrada y Talagante, y la fecha de generación; el resto de la página es idéntico. La vista tiene el md5 previsto, `f64b958fc18dcdf0c59e7d62aad1b85e`. Las dos páginas se abrieron y se ven bien.
- **La advertencia (R-05):** en la documentación técnica, la fila de la batería del motor conserva su último resultado fechado, 16 de 16 el 2026-12-18. D39-2 trae el nuevo, 17 de 17. La fila se actualiza en el encargo G3.
- **Desviaciones aceptadas:** mediciones independientes a la vez, para acortar la espera.
- **Tiempo:** 7 minutos, contra 13 estimados.
- **Queda al titular:** revisar las dos páginas y autorizar la publicación conjunta de los tres productos (D-C4).

## Pendiente que confirma esta evaluación

Cuando llegue el directorio de establecimientos de 2027, el paso 30 pierde sin aviso a los SLEP de julio si el directorio trae sus comunas todavía como municipales. En una simulación quedan fuera 3 SLEP, 20 comunas y 285 establecimientos (2.707 en vez de 2.992). Si las trae como SLEP, el catálogo queda completo. No afecta con el directorio 2025. La regla común la lleva la sesión del kit, con base en `10_utils/10_traspaso_slep.R` de `slep_idps`.

## Registro de errores

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | cifra_sin_medir | no_aplica | otro | ninguna | conteo sin fuente en un esperado; sin efecto en el resultado |
| EP-02 | confirma | ejecucion | guion_propio | no_aplica | otro | ninguna | la planilla trae una comuna sin establecimientos, 12202; sin efecto en el resultado |
| DE-01 | corrige | encargo | paso_inejecutable | simulacion | otro | checklist | la forma escrita para el código propio, `Rscript $T/<archivo>.R`, falla si la ruta del temporal lleva espacios, como en esta máquina; quien ejecuta lo resolvió. El log lo anota como dato y no como error del encargo |
