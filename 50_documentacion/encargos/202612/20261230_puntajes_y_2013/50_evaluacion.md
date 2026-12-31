# Evaluación: puntajes promedio Simce, marcas de 2015 y estándares de 2013

(fuente: 50_documentacion/encargos/202612/20261230_puntajes_y_2013/50_log.md leído completo, 368 líneas)

- **Fecha:** 2026-12-31 (sesión 40).
- **Veredicto:** meta cumplida. T1 (`e2420b7`), T2 (`f6a69a6`), T3 (`dab4f55`) y T4 (`0dedf2e`) completadas; FASE R en APROBADO CON ADVERTENCIAS (2 ADVIERTE); 4 de 4 candados en PASA. Código y documentos publicados en `main`; el sitio, sin tocar.
- **Contraste con la sesión redactora:** los datos y el resto de la página del motor que dejó la estación son idénticos a los de la simulación, salvo la fecha de generación, y la vista tiene el md5 previsto, `6aa4590c6768187921087c415ab69e2b`. La comparación, el panorama y las trayectorias se abrieron y se ven bien.
- **Advertencia R-05 (redondeo):** la decisión D40-2 decía que las dos páginas redondean una sola vez, y en el motor no es así. Se corrigió la fila «Decimales» de esa decisión. Que el motor adopte el redondeo de la vista (D32-3) queda como pendiente para el titular, porque mueve cifras publicadas de todos los años.
- **Advertencia R-08 (suite):** `50_documentacion/suite/` todavía dice que la serie empieza en 2014. Queda como pendiente: se regenera completa, con su propio encargo.
- **Desviaciones aceptadas:** ninguna.
- **Tiempo:** 16 minutos, contra 13 estimados, dentro del rango.
- **Efecto en otro repositorio:** el encargo `20261230_e9d_ficha_aprobada` de `slep_ficha_establecimiento` se lanzó en el mismo minuto y exigía el `simce_rbd.parquet` anterior (md5 `943b2de6bfaa34da3dcbef83101cc91f`). T3 lo cambió a `4bc80f25454847a45c8529d99a227fd2`, y ese encargo congeló su T2. No se perdió ni se dañó nada: su copia local sigue siendo la aprobada. Lo resuelve la sesión de la ficha.
- **Queda al titular:** revisar las dos páginas y autorizar la publicación del sitio.

## Pendientes que deja esta evaluación

1. Redondeo del motor: guardar las cifras de modo que se redondeen una sola vez, como en la vista. Cambia en un décimo 1.274 de 50.297 cifras. Requiere la decisión del titular.
2. Suite de documentación al día con 2013, los puntajes y las marcas de 2015.
3. P-59b, en la ficha: el producto está en `40_salidas/intermedios/simce_puntaje_rbd.parquet`, con su registro.
4. Las 37 bases Simce en `_canonico` (sesión del kit) y, después, `carpeta_bases_historicas()` y la lectura de las 18 del repositorio.

## Registro de errores

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | guion_propio | no_aplica | otro | ninguna | la primera revisión de alcance no leyó los mensajes de commit; quien ejecuta lo detectó y la repitió |
| DE-01 | corrige | encargo | texto_instalado_impreciso | segunda_ronda | otro | checklist | D40-2 afirmó sin medir que el motor redondea una sola vez. La frase se escribió al corregir un hallazgo de la revisión, y esa corrección no se volvió a revisar |
| DE-02 | corrige | encargo | premisa_refutada | ninguna_capa_lo_cubre | otro | checklist | antes de entregar no se buscó si la ficha, que consume `simce_rbd.parquet`, tenía un encargo por correr que exigiera el archivo sin cambios. Costó una tarea congelada en ese repositorio |
