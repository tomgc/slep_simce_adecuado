# Esquema de la documentación técnica de slep_simce_adecuado

Commit base `0aaabd0`; propuesta del 2026-12-22. Nada se redacta sobre este esquema hasta que el equipo lo apruebe (sección 5).

## 1. Identificación

- Proyecto: slep_simce_adecuado · Documento: documentacion_tecnica · Versión que se generará: v1
- Pauta usada: `pauta_documentacion_tecnica.md`, «**Versión 0.1.** Emitida el 2026-11-18 (sesión 2 de `sistema_documentacion_proyectos`); revisada el 2026-11-26 (sesión 3: lugar de los compuestos, DS3-6).»
- Tipo de proyecto (de la ficha de arranque): producto analitico, que la pauta (§3) llama «Producto analítico con lectores fuera del equipo autor» y al que exige todas las secciones
- Lectores: quien mantiene o reproduce el proyecto. Los lectores de la ficha (territorial, institucional, pedagogico) son los de la guía de uso
- Producto documentado (de la ficha de arranque): «Reporte interactivo». Supuesto por confirmar: ese nombre cubre el sitio publicado completo, con sus dos páginas (el motor de comparación, que trae el panorama territorial y la pestaña «Avances y alertas», y la vista de trayectorias), y deja fuera el histórico de Costa Central, que sale de un paso fuera del orquestador. ¿Lo confirma el equipo, sí o no?

## 2. Secciones activas

| # | Sección | Exigida por el tipo | Predicado | Medición | Activa |
|---|---|---|---|---|---|
| 0 | Ficha del proyecto | sí | Siempre | `ESTADO.md`, `README.md` y el objetivo del backlog, los tres presentes; `ESTADO.md` trae `semaforo` y `maneja_sensibles`, y no trae `fase` | sí |
| 1 | Identificación y antecedentes | sí | Siempre | `README.md` y backlog («Objetivo del proyecto»), presentes; ninguno dice a pedido de quién nació el proyecto | sí |
| 2 | Trayectoria del proyecto: línea de tiempo | sí | Siempre | Tabla de sesiones, traspasos, índice de encargos, libro y `ESTADO.md`, presentes; 37 sesiones con fecha (`50_g1.sh fechas`) | sí |
| 3 | Contexto, alcance y restricciones | sí | Siempre | `gobernanza_datos.md`, presente; `CLAUDE.md` falta en lo versionado; cláusulas «no autoriza» en las decisiones: 0 líneas (`git grep -iE "no autoriza"`); sobre el versionado de datos las trae `50_datos_versionados_autorizados.md`, «Lo que esta lista NO autoriza» | sí |
| 4 | Arquitectura y organización | sí | Siempre | `estructura_actual.md` (foto del 2026-12-18) y `00_build.R`, presentes | sí |
| 5 | Entorno y dependencias | sí | Siempre | `renv.lock`, presente, con 57 paquetes (`grep -c` de sus entradas `"Package"`) | sí |
| 6 | Fuentes de datos e insumos | sí | Si el proyecto lee datos | Se cumple: los pasos 30, 31 y 36 leen archivos de insumos (`README.md`, «Responsabilidades por archivo») y `manifiesto_insumos.md` está presente | sí |
| 7 | Flujo de procesamiento | sí | Siempre | `00_build.R` corre cinco pasos en orden: 30, 31, 32, 33 y 36 (lectura del archivo) | sí |
| 8 | Scripts, módulos y funciones | sí | Siempre | 17 scripts de R en la raíz, `10_utils/` y `30_procesamiento/`, y `documentar.R` de la suite (`git ls-files "*.R"`) | sí |
| 9 | Decisiones metodológicas y su justificación | sí | Si hay decisiones metodológicas | Se cumple: 13 seleccionadas en `50_t2_libro_decisiones.md` | sí |
| 10 | Productos y salidas | sí | Siempre | Código de exportación presente: `exportarCSV`, `exportarGraficosSVG` y `exportarGraficosPNG` en `33_motor_template.html`; dos páginas en `docs/`; ningún contrato vigente en `main` | sí |
| 11 | Instalación, configuración y ejecución | sí | Siempre | `README.md` («Cómo correr en una máquina nueva») y `.Renviron.example`, presentes | sí |
| 12 | Validaciones y pruebas | sí | Si existen pruebas, baterías o auditorías | Se cumple: `33_verificar_motor.R`, `36_verificar_trayectorias.R`, `.tests_agregar_ponderado()`, `.tests_alertas()` y logs de auditoría; falta `tests/` | sí |
| 13 | Limitaciones, deuda y mantenimiento | sí | Siempre | Traspaso v37 (§11), presente; falta un registro de pendientes propio | sí |
| 14 | Anexos | sí | Glosario e índice de decisiones siempre; el resto condicional | Glosario e índice, desde el libro (53 filas); diccionario de datos, se cumple: CSV exportables y esquemas en `README.md`; catálogo de indicadores, se cumple: porcentaje por nivel de logro y percentil (`README.md`, «Reglas de cálculo»); paquetes, si la sección 5 remite aquí | sí |
| 15 | Sello de la generación y cobertura | sí | Siempre | El manifiesto se crea en la generación; la cobertura sale del inventario y del libro | sí |

## 3. Decisiones metodológicas seleccionadas

Criterio de la pauta técnica (§5, sección 9). El orden es el propuesto para el lector: primero lo que cambia qué resultados entran en una cifra.

| Orden | Identificador | Archivo | Qué cambia de la cifra | Entra a la guía |
|---|---|---|---|---|
| 1 | D36-1 | 20261109_decision_inclusion_resultados_simbologia.md | Universo: entra todo resultado cuyos tres porcentajes existen y suman entre 99 y 101, con o sin marca de la Agencia; el umbral de 10 evaluados pasa de filtro a aserción | sí |
| 2 | D37-7 | 20261217_decision_simbologia_2014.md | Clasificación: qué resultados de 2014 cuentan como simbología adicional, y con eso el «‡» y lo que quita la casilla; las cifras por defecto no cambian | sí |
| 3 | D37-1 | 20261216_decision_directorio_slep_y_olas.md | Clasificación: el año de traspaso de cada comuna sale de la columna que registra las postergaciones, y la comuna que postergó no se asocia a un SLEP | sí |
| 4 | D37-2 | 20261216_decision_directorio_slep_y_olas.md | Población: entran al motor los SLEP que se traspasan hasta el año siguiente al año en curso, con sus establecimientos municipales | sí |
| 5 | D32-2 | 20260924_decision_datos_vista_trayectorias.md | Universo: el referente y la nube de la vista son los municipales, fuera del catálogo de Servicios Locales, con resultado en 2014 | sí |
| 6 | D35-1 | 20260924_decision_referente_traspasos.md | Presentación: el rótulo dice el tamaño del referente y cuántos tienen resultado, y una marca señala el año en que sale una ola; el universo no cambia | sí |
| 7 | D35-4 | 20260924_decision_referente_traspasos.md | Clasificación: cada establecimiento del referente se cuenta en su ola según el directorio, y los que cerraron se descuentan aparte | no |
| 8 | D35-2 | 20260924_decision_referente_traspasos.md | Población: la vista suma los Servicios Locales de las olas 2027 a 2029, con todo su itinerario previo al traspaso | sí |
| 9 | D37-5 | 20261216_decision_directorio_slep_y_olas.md | Clasificación: las olas de la vista salen del directorio de SLEP por comuna; una comuna posterior a la última ola no forma ola y sigue en el referente | sí |
| 10 | D37-6 | 20261216_decision_directorio_slep_y_olas.md | Presentación: la vista nombra aparte a los establecimientos en comunas con traspaso postergado; el conteo de presentes no cambia | sí |
| 11 | D35-6 | 20260924_decision_referente_traspasos.md | Presentación: una cifra de un solo establecimiento se marca con «†» y no se atenúa | sí |
| 12 | D32-3 | 20260924_decision_datos_vista_trayectorias.md | Definición: los porcentajes de la vista se redondean en aritmética entera, con los empates hacia arriba | no |
| 13 | D37-9 | 20261218_decision_avances_y_alertas.md | Definición y umbral: percentil del % Adecuado dentro del grupo socioeconómico, año, nivel y prueba; foco de apoyo bajo el percentil 20 en las dos pruebas | sí |

- Quedan fuera: D33-1 (su regla de filas la derogó D36-1, que la reemplaza en la vista)

## 4. Etapas e hitos candidatos

| # | Etapa propuesta | Sesiones | Fechas | Criterio de corte | Hitos candidatos y su fuente |
|---|---|---|---|---|---|
| 1 | Construcción del pipeline y del motor de comparación | 1 a 8 | 2026-05-27 a 2026-06-08 | Empieza con la creación del repositorio (backlog 1) y termina antes de la sesión que publica el motor; focos «Scaffold, pipeline y UI inicial» a «Bugs UX y warning de pipeline» (tabla de sesiones del backlog, sesiones 1 y 8) | Inicio del proyecto (traspaso v01); pipeline completo y motor (backlog 2 y 3); entidad nacional (backlog 23) |
| 2 | Publicación y consolidación del motor | 9 a 18 | 2026-06-09 a 2026-06-12 | Primera publicación de un producto (backlog 33); focos «Publicación en Pages y gobernanza» a «Deploy de la segmentación a Pages» (sesiones 9 y 18) | Primera publicación del motor (commit b0352dd; backlog 33); cifras corregidas tras la auditoría previa al lanzamiento (commit fa08819; backlog 57); tres niveles de logro (backlog 78 y 79); corte de traspaso en el gráfico (backlog 99) |
| 3 | Gobernanza de datos y documentación | 19 a 26 | 2026-06-19 a 2026-07-01 | El foco pasa de la interfaz a la gobernanza y la documentación: «Gobernanza 4b/depe4 y suite suitedoc», «Mantenimiento documental y Ley 21.719» (sesiones 19 y 21). La entrada 134 del backlog, sin sesión y del 2026-08-24, cae al final de esta etapa, entre las sesiones 26 y 27 | Decisión sobre las celdas de un solo establecimiento (backlog 106); directorio oficial fuera del control de versiones (D21-1; backlog 112); histórico de Costa Central, fuera del orquestador (backlog 131) |
| 4 | Ampliación del motor: quinto territorio y panorama territorial | 27 a 29 | 2026-08-26 a 2026-08-29 | Vuelve el trabajo sobre el motor tras casi dos meses sin sesiones (`50_t3_fechas.md`, sesiones 26 y 27) y se publica una segunda pantalla; focos «Migración tipográfica, quinto territorio y normalización» y «Construcción y publicación del panorama territorial» (sesiones 28 y 29) | Tope de cinco territorios (backlog 144); primera publicación del panorama (commit 838e265; backlog 159 y 163) |
| 5 | Vista de trayectorias de los Servicios Locales | 30 a 35 | 2026-09-23 a 2026-09-26 | Nace y se publica un segundo producto; focos «Tercera vista del proyecto: trayectorias de los Servicios Locales tras el traspaso» a «Referente y cohortes futuras decididos» (sesiones 30 y 35) | Base Simce 2025 final (commit e7ec530; backlog 199 y 200); traslado de la vista al pipeline (backlog 204); primera publicación de la vista (commit c5b748b; backlog 212); cohortes futuras (D35-2; backlog 220); baterías de las dos páginas (backlog 240 y 241) |
| 6 | Regla de inclusión, directorio de SLEP y avances y alertas | 36 a 37 | 2026-11-11 a 2026-12-18 | Una decisión cambia qué resultados entran en cada cifra publicada (D36-1); focos «Inclusión de los resultados con simbología adicional de la Agencia» y «SLEP 2027 en el motor y olas de la vista desde el directorio de SLEP» (sesiones 36 y 37) | Inclusión de todos los resultados publicados (D36-1; backlog 254); olas desde el directorio de SLEP (D37-5; backlog 270); simbología de 2014 (D37-7; backlog 274); pestaña «Avances y alertas» (D37-9; commit e38dcde; backlog 279) |

Los hitos, con su fecha y su registro, están en `50_t3_etapas_hitos.md`, «Hitos».

## 5. Aprobación del equipo

- Estado: aprobado por el titular
- Fecha y cambios pedidos: 2026-12-22, con estas respuestas a las preguntas de «Hallazgos»:
  - «Reporte interactivo» cubre las dos páginas del sitio y deja fuera el histórico de Costa Central: sí.
  - Las 13 decisiones de la sección 9, en el orden propuesto: sí.
  - `D-celda-unico-establecimiento` queda como gobernanza, fuera de la sección 9: sí.
  - Las seis etapas, con sus nombres y cortes: sí.
  - Las decisiones citadas sin registro que cambian una cifra van solo en el índice de la sección 14, citadas desde su traspaso: sí.

## Hallazgos

Secciones que saldrán débiles por falta de fuente:

- Sección 1: ningún registro dice a pedido de quién nació el proyecto (`README.md`; `backlog_acumulativo.md`, «Objetivo del proyecto»); el documento lo declararía.
- Sección 3: las decisiones no traen cláusulas «no autoriza» (0 líneas) y `CLAUDE.md` no se versiona (D35-20); los límites escritos cubren el versionado de datos (`50_datos_versionados_autorizados.md`) y no el uso de los productos; el alcance sale de `gobernanza_datos.md`, que describe solo una de las dos páginas publicadas (§1.2 y §4).
- Sección 9: por la misma causa, el campo «Qué no autoriza» de la ficha saldrá como «No registrado» en toda decisión cuyo registro no traiga un límite de uso con otras palabras.
- Sección 12: `tests/` no existe; la cobertura de lo que no se prueba solo consta en los traspasos.
- Sección 13: no hay registro de pendientes propio, y las dos auditorías externas revisaron un commit anterior a la sesión 37 sin que el repositorio registre su triaje (`50_t1_inventario_fuentes.md`).

Preguntas cerradas para el equipo al aprobar:

- ¿«Reporte interactivo» cubre las dos páginas del sitio y deja fuera el histórico de Costa Central, sí o no?
- ¿Se aprueban las 13 decisiones de la sección 9, sí o no? Si no, ¿cuál sale o entra?
- ¿`D-celda-unico-establecimiento` queda como gobernanza, fuera de la sección 9, sí o no? Decide que esas celdas no se suprimen (`20260620_decision_celda_unico_establecimiento.md`).
- ¿Se aprueban las seis etapas con sus nombres y cortes, sí o no?
- ¿Las decisiones citadas sin registro que cambian una cifra (`50_t2_libro_decisiones.md`) van solo en el índice de la sección 14, sí o no?

Lo que la pauta o la plantilla no previeron:

- La pauta pide el campo `fase` de `ESTADO.md` «si existe» (§5, sección 0); este proyecto no lo tiene, y no dice qué poner en su lugar.
- La sección 7 de la pauta nombra `00_run_all.R`; aquí el orquestador es `00_build.R` (`50_excepciones_estructura.md`).
