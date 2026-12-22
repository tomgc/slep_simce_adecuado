# Etapas, hitos y momentos de slep_simce_adecuado

Commit base `0aaabd0`; propuesta del 2026-12-22. Las fechas de cada etapa salen de `50_t3_fechas.md` (fecha del traspaso de cierre) y el foco de cada sesión, de la tabla de sesiones del backlog. El nombre de las etapas y su agrupación son una propuesta que el equipo aprueba.

## Etapas

| # | Etapa propuesta | Sesiones | Fechas | Criterio de corte | Hitos candidatos y su fuente |
|---|---|---|---|---|---|
| 1 | Construcción del pipeline y del motor de comparación | 1 a 8 | 2026-05-27 a 2026-06-08 | Empieza con la creación del repositorio (backlog 1) y termina antes de la sesión que publica el motor; focos «Scaffold, pipeline y UI inicial» a «Bugs UX y warning de pipeline» (tabla de sesiones del backlog, sesiones 1 y 8) | Inicio del proyecto (traspaso v01); pipeline completo y motor (backlog 2 y 3); entidad nacional (backlog 23) |
| 2 | Publicación y consolidación del motor | 9 a 18 | 2026-06-09 a 2026-06-12 | Primera publicación de un producto (backlog 33); focos «Publicación en Pages y gobernanza» a «Deploy de la segmentación a Pages» (sesiones 9 y 18) | Primera publicación del motor (commit b0352dd; backlog 33); cifras corregidas tras la auditoría previa al lanzamiento (commit fa08819; backlog 57); tres niveles de logro (backlog 78 y 79); corte de traspaso en el gráfico (backlog 99) |
| 3 | Gobernanza de datos y documentación | 19 a 26 | 2026-06-19 a 2026-07-01 | El foco pasa de la interfaz a la gobernanza y la documentación: «Gobernanza 4b/depe4 y suite suitedoc», «Mantenimiento documental y Ley 21.719» (sesiones 19 y 21). La entrada 134 del backlog, sin sesión y del 2026-08-24, cae al final de esta etapa, entre las sesiones 26 y 27 | Decisión sobre las celdas de un solo establecimiento (backlog 106); directorio oficial fuera del control de versiones (D21-1; backlog 112); histórico de Costa Central, fuera del orquestador (backlog 131) |
| 4 | Ampliación del motor: quinto territorio y panorama territorial | 27 a 29 | 2026-08-26 a 2026-08-29 | Vuelve el trabajo sobre el motor tras casi dos meses sin sesiones (`50_t3_fechas.md`, sesiones 26 y 27) y se publica una segunda pantalla; focos «Migración tipográfica, quinto territorio y normalización» y «Construcción y publicación del panorama territorial» (sesiones 28 y 29) | Tope de cinco territorios (backlog 144); primera publicación del panorama (commit 838e265; backlog 159 y 163) |
| 5 | Vista de trayectorias de los Servicios Locales | 30 a 35 | 2026-09-23 a 2026-09-26 | Nace y se publica un segundo producto; focos «Tercera vista del proyecto: trayectorias de los Servicios Locales tras el traspaso» a «Referente y cohortes futuras decididos» (sesiones 30 y 35) | Base Simce 2025 final (commit e7ec530; backlog 199 y 200); traslado de la vista al pipeline (backlog 204); primera publicación de la vista (commit c5b748b; backlog 212); cohortes futuras (D35-2; backlog 220); baterías de las dos páginas (backlog 240 y 241) |
| 6 | Regla de inclusión, directorio de SLEP y avances y alertas | 36 a 37 | 2026-11-11 a 2026-12-18 | Una decisión cambia qué resultados entran en cada cifra publicada (D36-1); focos «Inclusión de los resultados con simbología adicional de la Agencia» y «SLEP 2027 en el motor y olas de la vista desde el directorio de SLEP» (sesiones 36 y 37) | Inclusión de todos los resultados publicados (D36-1; backlog 254); olas desde el directorio de SLEP (D37-5; backlog 270); simbología de 2014 (D37-7; backlog 274); pestaña «Avances y alertas» (D37-9; commit e38dcde; backlog 279) |

## Hitos

| fecha | hito | registro | sesion |
|---|---|---|---|
| 2026-05-27 | Inicio del proyecto: repositorio, pipeline de datos y primera versión del motor | `50_documentacion/traspasos/archivo/traspaso_cierre_v01.md` | 1 |
| 2026-06-08 | Primera publicación del motor de comparación (`docs/index.html`) | commit b0352dd | 9 |
| 2026-06-11 | El motor publicado corrige sus cifras tras la auditoría previa al lanzamiento | commit fa08819 | 13 |
| 2026-08-29 | Primera publicación del panorama territorial, dentro del motor | commit 838e265 | 29 |
| 2026-09-23 | El motor publicado pasa a la base Simce 2025 final | commit e7ec530 | 31 |
| 2026-09-24 | Primera publicación de la vista de trayectorias (`docs/trayectorias.html`) | commit c5b748b | 34 |
| 2026-09-24 | D35-2: los Servicios Locales de las olas 2027 a 2029 entran a la vista | `50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md` | 35 |
| 2026-09-25 | D35-6: la cifra de un solo establecimiento se marca con «†» | `50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md` | 35 |
| 2026-11-09 | D36-1: entra al cálculo todo resultado por estándar que publica la Agencia | `50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md` | 36 |
| 2026-12-16 | D37-5: las olas de la vista salen del directorio de SLEP por comuna | `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md` | 37 |
| 2026-12-16 | D37-6: la vista nombra aparte a los establecimientos en comunas con traspaso postergado | `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md` | 37 |
| 2026-12-17 | D37-7: la simbología adicional de 2014 usa la marca de los estándares | `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md` | 37 |
| 2026-12-18 | Primera publicación de la pestaña «Avances y alertas», dentro del motor | commit e38dcde | 37 |

## Momentos para el lector

| # | Momento | Qué cambia para el lector | Fuente |
|---|---|---|---|
| 1 | El motor de comparación queda publicado | Cualquier persona puede comparar los resultados Simce por estándares de aprendizaje entre territorios, separados por grupo socioeconómico | [backlog 33] |
| 2 | Aparece el panorama territorial | Un territorio se puede mirar completo, con los cinco grupos socioeconómicos combinados y las dos pruebas lado a lado | [backlog 159] |
| 3 | Aparece la vista de trayectorias de los Servicios Locales | Se puede seguir a cada Servicio Local antes y después de su traspaso, junto a un referente de establecimientos municipales | [backlog 212] |
| 4 | Entran todos los resultados que publica la Agencia | Las cifras incluyen los resultados que la Agencia acompaña de simbología adicional, señalados con «‡», y el motor permite excluirlos | D36-1 [backlog 254] |
| 5 | El calendario de traspasos sale del directorio de Servicios Locales por comuna | El motor suma los Servicios Locales con traspaso en 2027, y la vista de trayectorias agrupa a los siguientes por año de traspaso y nombra aparte a las comunas que lo postergaron | D37-1, D37-5 y D37-6 [backlog 267] |
| 6 | Se agrega la pestaña «Avances y alertas» | Se puede ver qué establecimientos avanzaron y cuáles requieren apoyo, según su posición entre los del país de su mismo grupo socioeconómico | D37-9 [backlog 279] |

## Estado actual y proyección

Para el bloque 2.3, estado actual:

- Publicados: el motor, con sus pantallas de comparación, panorama y «Avances y alertas», y la vista de trayectorias; las dos páginas publicadas son iguales a las del repositorio en `e38dcde`, del 2026-12-18 (traspaso v37, §3; `ESTADO.md`, «En que vamos»).
- Datos hasta Simce 2025, en su base final (backlog 199 y 200).
- 285 cambios en 37 sesiones, con una entrada sin sesión (`50_t3_tabla_sesiones.md`; tabla de sesiones del backlog).
- Batería del motor, 16 de 16; batería de la vista, 36 de 36; pruebas de las alertas, 16 de 16 (traspaso v37, §3).
- Sin bloqueantes (`ESTADO.md`, «Bloqueantes»).

Para el bloque 2.4, proyección, sin fechas comprometidas:

- Ordenación del repositorio y regeneración de la suite de documentación, con los textos de la marca de la Agencia al día (traspaso v37, §11, punto 1; `ESTADO.md`, «Proximo paso»).
- Popup «ver establecimientos» con la misma regla de pertenencia que las cifras; depende del contrato de contexto (traspaso v37, §11, punto 2).
- Menú de pantallas más bajo en teléfonos (traspaso v37, §11, punto 3).
- Simce 2026 junto con el directorio oficial 2026, cuando la Agencia publique (traspaso v37, §11, punto 5; `ESTADO.md`, «Bloqueantes»; D36-2).
- Confirmación de la fila de Santo Domingo con quien mantiene el directorio de SLEP (traspaso v37, §11, punto 6; `20261216_decision_directorio_slep_y_olas.md`, «Riesgos»).
- Qué muestra la vista cuando se acabe el referente municipal, y la actualización anual del directorio (traspaso v37, §11, punto 9; `20260924_decision_referente_traspasos.md`, «Pendientes derivados»).
- Casilla para excluir resultados con simbología adicional en la vista de trayectorias, segunda fase de D36-1 (`20261109_decision_inclusion_resultados_simbologia.md`, D36-1, punto 7); el traspaso vigente no la lista.

## Hallazgos

- La fecha del commit del traspaso difiere de la que declara el traspaso en nueve sesiones: 3, 6, 7, 11, 19, 20, 22, 29 y 31 (`50_t3_fechas.md`). Las etapas usan la del traspaso. La mayor distancia es la de la sesión 29: 2026-08-29 en el traspaso y 2026-09-23 en el commit.
- El motor se publicó el 2026-06-08 (commit b0352dd) y la sesión 9, que lo registra, cerró el 2026-06-09 (traspaso v09): el hito lleva la fecha del commit.
- D37-7 lleva la fecha de su registro, 2026-12-17; sus cifras se publicaron el 2026-12-18 (commit 64e3fdb). D35-2 y D35-6 se publicaron el 2026-09-25 (commit 077dd0b).
- Las decisiones seleccionadas que no son hito: D32-2 y D32-3, anteriores a la primera publicación de la vista; D35-1 y D35-4, que declaran que ninguna cifra publicada ni de aprendizaje cambia; D37-1 y D37-2, cuyas cifras publicadas no cambian según `20261216_decision_directorio_slep_y_olas.md`, «Efectos medidos». D37-9 figura por su publicación.
- Los commits de publicación que cita el backlog hasta la sesión 35 no son los de hoy, porque el historial de `main` se reescribió dos veces (backlog 261): los hitos usan los del árbol actual, medidos con `git log`.
- La sesión 30 cerró el 2026-09-23, y el plan de la vista que registra lleva la fecha 2026-09-09 en su nombre (backlog 176): la fecha de cierre no muestra cuándo empezó la vista.
- La tabla de sesiones no trae fechas; la columna de fechas de la etapa depende del traspaso de cada sesión (`backlog_acumulativo.md`, «Resumen estadístico por sesión»).
- El desglose en tres niveles de logro (backlog 78 y 79) quedó fuera de los momentos para no pasar de seis; la pauta de guía orienta a unos cinco. Pregunta para el equipo: ¿entra como momento, sí o no?
- La pauta técnica (§5, sección 2) pide la «versión de cada producto» en el estado actual, y los productos de este proyecto no llevan número de versión: se identifican por su commit de publicación.
