# Evaluación: documentacion_g1_v1

(fuente: `50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md` leído completo, 491 líneas, commit `docs(log)` `a0403e7`; los cinco productos de `anexos/` leídos completos)

Sesión redactora del 2026-12-22 (sesión 8 de `sistema_documentacion_proyectos`). El encargo se cumplió: las cuatro tareas terminaron, FASE R dio APROBADO CON ADVERTENCIAS (0/2/2, con los dos REPARA corregidos), los ocho invariantes pasaron y la ficha validó (fuente: bloque J y FASE R del log). Las hipótesis H1 a H9 dieron su esperado en la estación, así que las piezas que solo habían corrido en Linux funcionan en Git Bash y en R para Windows, salvo `plantar`, que no cupo en el tope de tiempo. La meta queda a la espera de la aprobación del equipo.

Comprobado por la sesión redactora contra los registros, aparte del log: D36-1 deroga D33-1 solo «en lo que toca a la regla de filas», así que «superada en parte» es correcto; el traspaso v19 dice de D19-1 que «falta formalizarlo en `decisiones/`», y `D-celda-unico-establecimiento` dice que formaliza ese cierre, así que son la misma decisión; las cuatro relaciones marcadas «(inferencia)» se sostienen en el texto de los dos registros de cada una; y el archivo de D21-1 sigue alcanzable desde `main` y desde otras dos ramas remotas (fuente: `git log` y `git branch -r --contains`).

Correcciones: EP-06 y DP-01 son defectos del encargo. El encargo decía en §3 que los registros no traen cláusulas «no autoriza» que sumar y declaraba su alcance (`decisiones/` y `gobernanza_datos.md`), pero ese alcance era corto: `50_datos_versionados_autorizados.md` las trae, y la búsqueda de la tarea lo heredó. Y el protocolo, §2.7 paso 8, pide repetir los controles «sobre lo tocado»: repetir las cinco sondas lo agregó el encargo.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| EP-01 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | gancho | se repite pese a estar escrito; la prevención es mecánica |
| EP-02 | confirma | ejecucion | lectura_agrupada | no_aplica | otro | gancho | igual que EP-01; clasificar 333 archivos con una llamada por lectura tampoco es razonable: G2 autoriza una forma para leer encabezados en grupo |
| EP-03 | confirma | ejecucion | orden_de_pasos | no_aplica | otro | ninguna | la plantilla se releyó después de medirla |
| EP-04 | confirma | ejecucion | otro | no_aplica | otro | ninguna | corregido antes de cerrar la tarea |
| EP-05 | confirma | ejecucion | edicion_del_log | no_aplica | otro | gancho | sin efecto en el contenido |
| EP-06 | corrige | encargo | premisa_refutada | conformidad | PAT-01 | checklist | el alcance corto venía de §3 del encargo; una ausencia se busca en todo `activa/` |
| EP-07 | confirma | ejecucion | guion_propio | no_aplica | otro | ninguna | desviación declarada y sin cambio de criterio; nace de DE-01 |
| DE-01 | confirma | encargo | costo_desproporcionado | simulacion | otro | checklist | la sonda vuelve a listar git en cada caso; en G2 lo hace una vez y el tiempo se mide en la estación |
| DP-01 | corrige | encargo | costo_desproporcionado | conformidad | otro | checklist | el protocolo ya acota la repetición a lo tocado |
