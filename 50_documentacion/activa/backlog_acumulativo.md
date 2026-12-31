# Backlog histórico acumulativo — slep_simce_adecuado

- **Cobertura:** sesiones 1–40 (traspasos v01–v40). Consolidado v01–v10 el 2026-06-09 (sesión 11); deltas s11–s40 anexados por su traspaso respectivo (s14–s19 reconstruidos en la sesión 20).
- **Propósito:** registro acumulativo único de los cambios del proyecto, numerados correlativamente. Resuelve de forma definitiva la nota de continuidad heredada de v09 ("consolidar backlog v01–v08").
- **Regla de mantenimiento:** este es un documento **vivo**. Cada traspaso de cierre futuro documenta solo su delta y **agrega aquí** sus ítems continuando la numeración. Los traspasos (inmutables) referencian este archivo en su sección 5 en lugar de duplicar el histórico.

---

## Objetivo del proyecto

Motor de comparación interactivo de los resultados del Simce por estándares de
aprendizaje (Adecuado, Elemental, Insuficiente). Produce un archivo HTML
autocontenido, publicado por GitHub Pages, que permite contrastar hasta cinco
territorios (comuna, SLEP, región, nacional, grupo personalizado o
establecimiento) en series históricas segmentadas por grupo socioeconómico.

Se construye con un pipeline en R (Arrow, dplyr, `here`) que normaliza los
insumos públicos de la Agencia de Calidad de la Educación y del MINEDUC, y con
una interfaz React 18 y D3 v7 embebida en un único HTML, con los datos
comprimidos en línea.

Lo usa el Área de Monitoreo y Seguimiento del SLEP Costa Central (Viña del Mar,
Concón, Quintero y Puchuncaví), y su publicación es abierta. En desarrollo desde
mayo de 2026.

## Nota metodológica

**Qué cuenta como cambio.** Una solicitud distinguible del titular, no las
acciones técnicas que la implementan. Un rediseño de la interfaz pedido en una
sesión es una entrada, aunque haya requerido siete commits y tres archivos.

**Qué no cuenta.** Los errores del asistente corregidos de inmediato dentro del
mismo intercambio. Sí cuentan, en cambio, los bugs que el titular reporta: su
detección es una solicitud distinguible.

**Clasificación.** Por intención primaria, no por los archivos tocados. Una
corrección de terminología en el template del motor es documentación si su
propósito era la consistencia del lenguaje, e interfaz si su propósito era lo que
el usuario ve. Cuando una entrada admite dos códigos, se elige el que responde a
por qué se pidió, no a dónde se escribió (D20-3).

**Fuentes del conteo.** El detalle cronológico de este archivo es la fuente
canónica. Las líneas de delta al pie de cada sesión y las filas del resumen
estadístico se derivan de él, nunca al revés: ante una discrepancia, manda el
detalle.

## Clasificación temática

| Código | Categoría | N° | % | Descripción y ejemplos |
|--------|-----------|----|---|------------------------|
| P | Pipeline R | 33 | 10,5% | scripts de lectura, normalización, agregación y salidas intermedias. Ej.: entrada 2 (pipeline completo, 185.378 filas brutas a 32.134 agregaciones comunales) y entrada 131 (histórico ponderado de % Adecuado). |
| UI | Motor HTML / React / D3 | 106 | 33,7% | todo lo que el usuario ve o manipula en el motor. Ej.: entrada 3 (motor de comparación como HTML autocontenido) y entrada 144 (tope de comparación elevado a cinco territorios). |
| D | Datos / Insumos | 17 | 5,4% | anomalías del insumo y auditorías del universo de datos. Ej.: entrada 4 (cuatro anomalías A1-A4 en datos crudos de la Agencia) y entrada 94 (auditoría del universo `depe=4`). |
| DOC | Documentación | 77 | 24,4% | traspasos, decisiones, glosas, suite documental y este backlog. Ej.: entrada 21 (nota metodológica sobre Estándares de Aprendizaje) y entrada 146 (criterios de diseño de ramas de detención). |
| REPO | Gobernanza del repo / Despliegue | 49 | 15,6% | estructura del repositorio, versionado, gobernanza de datos y publicación. Ej.: entrada 1 (creación del repositorio y scaffold) y entrada 152 (despliegues a GitHub Pages). |
| Infra | Infraestructura (escáner, orquestador, CI) | 17 | 5,4% | herramental que sostiene el trabajo sin ser el producto. Ej.: entrada 13 (orquestador `00_build.R`) y entrada 20 (escáner con cuatro salidas). |
| DT | Deuda técnica | 16 | 5,1% | limpieza y refactor sin cambio funcional observable. Ej.: entrada 19 (estado sin uso en el tab de comunas) y entrada 147 (escala tipográfica del SVG a constantes JS con valores preservados). |
| **Total** | | **315** | **100,0%** | |

## Resumen estadístico por sesión

| Sesión | Traspaso | N° de cambios | Modelo | Foco |
|--------|----------|---------------|--------|------|
| 1 | v01 | 4 | no registrado | Scaffold, pipeline y UI inicial |
| 2 | v02 | 4 | no registrado | Dimensión depe2 y rediseño UI |
| 3 | v03 | 4 | no registrado | Bugs UI, CSV y tabla |
| 4 | v04 | 4 | no registrado | Orquestador y entidades nuevas |
| 5 | v05 | 5 | no registrado | Exportación SVG, tooltip y escáner |
| 6 | v06 | 3 | no registrado | Auditoría de agregación y nacional |
| 7 | v07 | 3 | no registrado | Portabilidad cross-OS y deuda técnica |
| 8 | v08 | 4 | no registrado | Bugs UX y warning de pipeline |
| 9 | v09 | 6 | no registrado | Publicación en Pages y gobernanza |
| 10 | v10 | 6 | no registrado | Documentación visual y simplificación UI |
| 11 | v11 | 7 | no registrado | Limpieza CSS, PNG y backlog |
| 12 | v12 | 6 | no registrado | Gzip, SLEP prospectivo y supresión |
| 13 | v13 | 4 | Fable 5 | Auditoría pre-lanzamiento del motor |
| 14 | v14 | 19 | Opus 4.8 | UI/UX y toggle de tres niveles |
| 15 | v15 | 12 | no registrado | Color fijo por nivel, default Adecuado |
| 16 | v16 | 7 | no registrado | Producción, depe4 y licencia Apache |
| 17 | v17 | 3 | no registrado | Segmentación visual pre/post traspaso |
| 18 | v18 | 1 | no registrado | Deploy de la segmentación a Pages |
| 19 | v19 | 3 | no registrado | Gobernanza 4b/depe4 y suite suitedoc |
| 20 | v20 | 4 | no registrado | Decisión 4b/depe4 y reconstrucción del backlog |
| 21 | v21 | 4 | no registrado | Mantenimiento documental y Ley 21.719 |
| 22 | v22 | 3 | no registrado | Suite de documentación standalone offline |
| 23 | v23 | 4 | no registrado | Estado por defecto y auditoría de suite |
| 24 | v24 | 4 | no registrado | Cierre de backlog y pendientes documentales |
| 25 | v25 | 4 | no registrado | Renombrado a territorio y backlog reparado |
| 26 | v26 | 5 | no registrado | Deuda heredada e histórico % Adecuado |
| — | — | 1 | no registrado | Normativos dejan de versionarse |
| 27 | v27 | 4 | no registrado | Terminología de suite y escala tipográfica |
| 28 | v28 | 19 | no registrado | Migración tipográfica, quinto territorio y normalización |
| 29 | v29 | 17 | no registrado | Construcción y publicación del panorama territorial, con la deuda que su construcción fue destapando |
| 30 | v30 | 20 | no registrado | Tercera vista del proyecto: trayectorias de los Servicios Locales tras el traspaso, construida autocontenida y auditada, pendiente de trasladar fuera de andamios |
| 31 | v31 | 7 | no registrado | Apertura de emergencia, motor sin CDN, base Simce 2025 final y rotulado de barras con la regla de slep_idps |
| 32 | v32 | 4 | no registrado | Rama local publicada y vista de trayectorias trasladada al pipeline en R, con redondeo reproducible |
| 33 | v33 | 5 | no registrado | Vista de trayectorias con la regla de filas del motor, su identidad visual compartida y sin los defectos de forma heredados del mockup |
| 34 | v34 | 6 | no registrado | Vista de trayectorias publicada y enlazada desde el motor, con guarda de locale, encabezado común y contraste de las cifras rescatadas |
| 35 | v35 | 37 | no registrado | Referente y cohortes futuras decididos y todos los pendientes de v34 cerrados en encargos autónomos |
| 36 | v36 | 13 | no registrado | Inclusión de los resultados con simbología adicional de la Agencia, modal de simbología igual a las cifras, ordenación y mapa de hashes |
| 37 | v37 | 19 | no registrado | SLEP 2027 en el motor y olas de la vista desde el directorio de SLEP, simbología de 2014 corregida y pestaña «Avances y alertas» con reglas en R |
| 38 | v38 | 5 | no registrado | Triaje de auditorías externas, diseño de la ordenación y revisión de los traspasos 2027 |
| 39 | v39 | 11 | no registrado | Directorio desde el espacio común de bases, cinco comunas postergadas fuera de sus SLEP y publicación conjunta de los tres productos |
| 40 | v40 | 14 | no registrado | Puntajes desde 1998 para la ficha, estándares de 2013 en el sitio y cifras y marcas iguales a las de la Agencia tras auditarlas contra su página |
| **Total** | | **315** | | |

## Detalle cronológico

### Sesión 1 — Scaffold, pipeline de datos y UI v2 (traspaso v01)

1. Creación del repo en GitHub y scaffold completo de directorios. [REPO]
2. Pipeline de datos completo (scripts 30–32): lectura, normalización, auxiliares y agregación comunal; 185.378 filas brutas → 32.134 agregaciones comunales × GSE, 9 años, 2 niveles, 2 pruebas. [P]
3. Motor de comparación como HTML standalone con React + D3 (supergrid entidades × GSE, sparklines, barras de últimas 3 aplicaciones, tabla con heat map), rediseñado sobre el prototipo Claude Design. [UI]
4. Detección y resolución de 4 anomalías en datos crudos de la Agencia (A1–A4), documentadas en `referencia_glosas_simce.md`. [D]

### Sesión 2 — Dimensión depe2, sleps_chile y rediseño UI (traspaso v02)

5. Incorporación de `cod_depe2` a `simce_rbd.parquet` y `simce_comunal.parquet`. [P]
6. Construcción de `sleps_chile.parquet` desde el listado oficial de SLEPs 2026 (cierre de P1); desbloqueó la comparación por SLEP. [P]
7. Rediseño de la UI: flujo comuna + dependencia + nivel/prueba, modal con 3 tabs (Comuna/SLEP/Grupo), heatmap con umbrales fijos, años descendentes, foco por año, filtro GSE, popup de establecimientos. [UI]
8. Renombre del template a prefijo `33_` según convención de auxiliares numerados. [REPO]

### Sesión 3 — Bugs UI, exportación CSV y UX de tabla (traspaso v03)

9. Resolución de B3 (popup de establecimientos): fix de crash, extensión a toda entidad, filtrado por RBD × nivel × prueba con nuevo catálogo `establecimientos_chile.parquet`. [UI]
10. Exportación CSV (cierre de P3) con separador `;` y BOM UTF-8 para Excel chileno. [UI]
11. Resolución parcial de B2: semillas iniciales con `depe2="5"` (SLEP); decisión razonada de no filtrar por `depe2="1"` (comunas Costa Central sin registros municipales post-traspaso). [UI]
12. Mejoras de UX: supergrid con columnas dinámicas, etiquetas de barras arriba, conteo de establecimientos en chip, búsqueda de comuna por input libre, límite de 4 entidades, corrección de leyendas. [UI]

### Sesión 4 — Orquestador y entidades región/establecimiento (traspaso v04)

13. Orquestador `00_build.R` (cierre de P4): ejecuta los 4 scripts del pipeline en orden con timer. [Infra]
14. Entidades tipo región y establecimiento (cierre de P6): tabs en modal, agregación desde `simce_comunal`, buscador 3+ caracteres con datos desde `simce_rbd.parquet`. [UI]
15. Popup de celda GSE (cierre de P7) con nuevo catálogo `rbd_gse` inyectado en el JSON. [UI]
16. Correcciones varias: nombres de región oficiales, nota metodológica de fórmula, texto de objetivo en header, reorden de tabs, bug de establecimiento repetido en GSEs, C stack overflow en R, corte del 100% en SVG. [UI]

### Sesión 5 — Exportación SVG, tooltip interactivo y escáner (traspaso v05)

17. Exportación del supergrid como SVG compuesto vectorial (primera parte de P2). [UI]
18. Tooltip interactivo: hover con datos fijos, clic fija el tooltip y habilita "Ver establecimientos (N) ▸" hacia `EstabPopup` filtrado por entidad × GSE × año. [UI]
19. Limpieza del estado `region`/`setRegion` sin uso en el tab de comunas (D3-cleanup). [DT]
20. Escáner con 4 outputs (cierre de P5): aliases `.md`/`.txt` + snapshots con timestamp. [Infra]
21. Nota metodológica sobre Estándares de Aprendizaje en el motor. [DOC]

### Sesión 6 — Auditoría de agregación y entidad nacional (traspaso v06)

22. Auditoría de reproducibilidad de la agregación comunal desde RBD: diferencia cero en 44.975 filas; valida `simce_comunal` como fuente del cálculo nacional. [P]
23. Entidad nacional "Chile" (cierre de P8) con resolución de 3 bugs encadenados (ramas faltantes en subcharts, guard de `entity.comunas`, orden de filtros en `EstabPopup`). [UI]
24. Commit `b47e1d5` pusheado a main. [REPO]

### Sesión 7 — Portabilidad cross-OS y cierre de deuda técnica (traspaso v07)

25. Portabilidad Windows: xlsx de SIMCE versionados en el repo (datos públicos, 22 MB), `.Rproj` con `Encoding: UTF-8`, pipeline verificado en Windows (R 4.5.1, Positron). [REPO]
26. Cierre de DT6.2: `auditoria_agregacion_comunal.R` movida a `_archivo/`. [DT]
27. Cierre de DT6.1: extracción de `getSeriesForEntity` en `SimceData`, eliminando cinco copias del ternario de despacho por `kind`. Regla arquitectónica vigente. [DT]

### Sesión 8 — Bugs UX del motor y warning de pipeline (traspaso v08)

28. Clamp del tooltip al viewport en `show()` y `pin()` (cierre de B8.1). [UI]
29. Normalización NFD de diacríticos en los 4 buscadores del modal (cierre de B8.2). [UI]
30. Prioridad de matches por nombre sobre matches por región en `filteredComunas` y slice de 30 → 60 (cierre de B8.3). [UI]
31. Eliminación del warning `pivot_wider` en sanity check de `32_agregar_comunal.R` re-agregando ponderadamente antes del pivot (cierre de B8.4). [P]

### Sesión 9 — Publicación y gobernanza (traspaso v09)

32. Cierre en Git del trabajo pendiente de la sesión 8. [REPO]
33. Publicación del motor en GitHub Pages. [REPO]
34. Documentación del procedimiento de publicación. [DOC]
35. Escáner con auto-poda de snapshots. [Infra]
36. Limpieza de artefactos obsoletos. [REPO]
37. Consolidación de `estructura_proyecto.md` en README. [DOC]

### Sesión 10 — Documentación visual/conceptual y simplificación UI (traspaso v10)

38. Diagrama de arquitectura HTML standalone (insumos → 30 → 31 → 32 → 33 → motor), con A1–A4 representadas como normalizaciones resueltas. [DOC]
39. Actualización de `CLAUDE.md` al estado real post-v09. [DOC]
40. Presentación conceptual del proyecto (md + html) para lectores internos. [DOC]
41. Remoción del panel de ajustes del motor (P3): densidad fija "cómoda", `showElemInsuf`/`yScale` hardcodeados. [UI]
42. Eliminación de la franja de leyenda bajo la tabla y contacto al pie de las notas (P4 reformulado). [UI]
43. Deploy a Pages y sincronización de snapshots. [REPO]

### Sesión 11 — Limpieza CSS, POLITICA v4, exportación PNG y consolidación del backlog (traspaso v11)

44. Limpieza quirúrgica de CSS huérfano en `33_motor_template.html` (cierre del pendiente 2 de v10): bloque `TweaksPanel` completo (24 reglas `.twk-*`), 9 reglas `.is-compact`, `.table-legend` (2 reglas), `.dot-prelim` (huérfano adicional detectado) e icono `gear` sin uso. 3.208 → 3.098 líneas. [UI]
45. Verificación y cierre del pendiente 4 de v10 (estado `region` huérfano en tab comuna): ya había sido resuelto en la sesión 5 (ítem 19 de este backlog); el registro de v10 estaba obsoleto. Cerrado sin cambio. [DT]
46. Sustitución de `POLITICA_PROYECTO.md` local por la canónica v4 (cierre del pendiente 1 de v10). [REPO]
47. Exportación de gráficos a PNG (cierre completo de P2): refactor de `exportarGraficos` en `construirSvgGraficos` (constructor puro) + `descargarBlob` + `exportarGraficosSVG` + `exportarGraficosPNG` (rasterización canvas con `PNG_SCALE = 2`); dos botones SVG/PNG en la sección de resultados. [UI]
48. Consolidación del backlog histórico v01–v10 como documento vivo (`50_documentacion/activa/backlog_historico.md`, este archivo), con regla de mantenimiento por delta (cierre del pendiente 6 de v10). [DOC]
49. Exclusión de `_archivo/` en `.gitignore` (alineación con POLITICA §1.6) y versionado del `traspaso_cierre_v10.md` que estaba sin trackear. [REPO]
50. Dos deploys a GitHub Pages: motor sin CSS huérfano (`f0cd824`) y motor con exportación SVG/PNG (`b77eec0`). [REPO]

### Sesión 12 — Compresión gzip, SLEP traspaso 2026 y auditoría de supresión (traspaso v12)

51. Enlace de la documentación nueva (conceptual md/html, arquitectura html, backlog histórico) en la sección "Documentación" del `README.md`, con aclaración de que los `.html` no se publican por Pages (solo `docs/`). [DOC]
52. Migración de la descarga de `exportarCSV` al helper `descargarBlob` (cierre del pendiente DRY de v11): una sola implementación de descarga en el motor; comportamiento del CSV idéntico. [DT]
53. Compresión del JSON embebido con gzip + base64, descomprimido en cliente con pako (`__PAKO_INLINE__`): `33_generar_html.R` comprime (`memCompress` + `base64_enc`, con `gsub` para quitar saltos de línea MIME que rompían el literal JS), `pako.min.js` añadido a `10_utils/`. Peso del HTML de 14.531 KB a ~1.830 KB (13% del original, muy bajo el criterio ≤50% de v11). Cierra el pendiente de optimización de peso. [UI]
54. Inclusión de SLEP con traspaso prospectivo (2026) en `30_construir_auxiliares.R`: rama que incorpora los RBDs municipales (`COD_DEPE ∈ {1,2}`) de las comunas de los 10 SLEP cuyo traspaso es el año siguiente al último dato (constante `ANIO_DATOS_VIGENTE`). Catálogo de 26 a 36 SLEP, +630 RBDs. Marca visual en el motor (badge "traspaso 2026", sufijo en meta-label, nota metodológica) vía helper `slepEsProspectivo` derivado de `max(YEARS)`. [P]
55. Corrección de raíz de la selección de establecimientos por SLEP: el motor reconstruía el universo del SLEP por comuna+`cod_depe2`, lo que (a) vaciaba los SLEP prospectivos (sus RBDs son municipales, no depe 5) y (b) podía incluir RBDs ajenos. `generateSeriesByRbd` reescrita para agregar ponderado por `nalu` sobre `entity.rbds` exactos desde `simce_rbd`; popups, conteos y tooltip migrados a `entity.rbds` como fuente única de verdad. Helper `depe2CodesParaSlep` introducido y luego retirado al volverse innecesario. [UI]
56. Auditoría y corrección de supresión de la Agencia: los popups listaban establecimientos cuyo resultado fue suprimido por confidencialidad (`palu_eda_ade = NA` con `nalu > 0`), porque los catálogos `rbds_por_nivel` y `rbd_gse` se construían con `distinct()` sin filtrar `palu`. Confirmado contra el sitio oficial de la Agencia (RBD 1131 muestra "-" en 2025). Filtro `!is.na(palu_eda_ade)` añadido en `33_generar_html.R` (ambos catálogos) y guard `D2.palu[i] != null` en el popup de celda del motor. Bug latente desde la sesión 4; expuesto (no causado) por la entrada de SLEP rurales con el traspaso 2026. `RBDs×GSE` de 42.134 a 34.255; `RBDs×nivel` de 23.026 a 21.402. [UI]

**Delta del backlog:** 6 entradas nuevas (51–56). Sin reclasificación de taxonomía. La categoría UI sigue dominante; DT y P con presencia por los dos fixes de raíz.

### Sesión 13 — Auditoría pre-lanzamiento (traspaso v13)

57. [P] Filtro completo de producción (palu no-NA,
    nalu >= 10, marca NA) aplicado en 33_generar_html.R a los tres bloques
    que viajan al JSON (simce_rbd, rbd_gse, rbds_por_nivel). Corrige de raíz
    la regresión introducida por el ítem 55 (s12): generateSeriesByRbd
    operaba sobre simce_rbd sin filtros MINEDUC, con divergencias de hasta
    42,6 pp en celdas SLEP. JSON: 185.378 → 140.345 filas. (Resuelve el
    caso A2 del encargo de auditoría.)
58. [Infra] Scripts CDN del template a builds
    production.min con SRI sha384 y crossorigin (React 18.3.1, ReactDOM
    18.3.1, @babel/standalone 7.29.0). (Caso B4, opción 1.)
59. [DT] Removida la función generateSeries legacy del template
    (42 líneas, cero llamadas) y su export en SimceData. (Caso C1.)
60. [DOC] Informe de auditoría pre-lanzamiento +
    decisiones: nombres de establecimiento se mantienen (B2; la prohibición
    citada en POLITICA §6.4 corresponde a bases por estudiante) y repo
    público como excepción justificada por GitHub Pages Free (B3).

**Delta del backlog:** 4 entradas nuevas (57–60). Total acumulado: 60. Modelo: Fable 5 — auditoría pre-lanzamiento.

### Sesión 14 — UI/UX del motor y toggle real de tres niveles (traspaso v14)

61. [UI] Empty state inicial: el motor arranca con cero entidades (`useState([])`); sin entidades se ocultan resultados y tabla y se muestra un recuadro guía. `buildInitialEntities()` eliminada (huérfana); el botón limpiar vacía a `[]`.
62. [UI] Texto guía del empty state: una sola línea a 16px, color `--fg-2`. Clase `.empty-board` (renombrada desde `.empty-state` para no colisionar con el empty-state del modal).
63. [UI] Botón "limpiar" (icono `rotate-ccw`) movido del `entities-head` al final de `entities-list`, junto a la última tarjeta.
64. [UI] Toggle "Elem. + Insuf.": bug de salto al desmarcar resuelto reservando el ancho del chip condicional de `ChartHints` (`visibility:hidden` en vez de desmontar).
65. [UI] Tarjetas de entidad: crecen en alto antes de pasar a 2 filas (`max-width:340px`, `align-items:flex-start`, nota SLEP con `white-space:normal`).
66. [UI] Sticky de Nivel/Prueba: `controls-bar` con `position:sticky; top:0` y `border-top:4px coral` (la línea naranja viaja con el sticky); borde coral del header removido para no duplicar.
67. [UI] Default de dependencia en pestañas Comuna/Región/Nacional: de "Servicio Local de Educación" (cod 5) a "Todas las dependencias" (`""`). Resuelve de raíz el síntoma de "comuna sin datos" (p. ej. Petorca), que se guardaba con dependencia SLEP y salía vacía.
68. [UI] Texto "Resultados por GSE" → "Resultados segmentados por grupo socioeconómico (GSE)".
69. [UI] Multi-selección por checkbox de SLEP y de regiones: arrays `selectedSleps`/`selectedRegions`, helper `toggleSel` con límite dinámico `maxSel = slotsLibres` (no supera el tope de 4 entidades); `saveEntities()` agrega en lote con colores distintos. En edición vuelve a radio (selección única).
70. [UI] Favicon inline (data-URI SVG, fondo ocean + tres barras) en `<head>`; elimina el 404 en GitHub Pages.
71. [UI] Notas metodológicas en masonry de 3 columnas (`columns: 3 280px`, `break-inside: avoid`). Orden: Estándares → SLEP → Fórmula → GSE → Gap → Preliminares.
72. [UI] Componente `SlepDisclaimer` + helper `SimceData.entidadDependeSlep(entity)` (`kind==="slep"` o `depe2==="5"`): disclaimer permanente en pestaña SLEP, condicional en Región/Comuna/Nacional, nota en tarjetas con dependencia SLEP y nota larga en las notas metodológicas. La dependencia es la actual y aplica a toda la serie; las cifras previas al traspaso son de gestión municipal, no atribuibles al SLEP.
73. [UI] Label de la dependencia 5 normalizado a "Servicio Local de Educación Pública (SLEP)" en `DEPE2_LABELS` (sobreescribe lo que traiga el JSON).
74. [P] `31_leer_normalizar.R`: lee `palu_eda_ele` y `palu_eda_ins` (espejo de `palu_eda_ade`), las valida como requeridas y las incluye en el esquema (12 → 14 columnas de `simce_rbd.parquet`).
75. [P] `10_utils/10_utils.R`: `agregar_ponderado()` calcula además `pct_elemental` y `pct_insuficiente` con la misma ponderación por `nalu` y los mismos filtros, condicional a que existan las columnas. El % Adecuado es idéntico exista o no ele/ins (lo gobierna `palu_eda_ade`).
76. [P] `32_agregar_comunal.R`: propaga `pct_elemental`/`pct_insuficiente` al `select` final de `simce_comunal.parquet` (12 → 14 columnas).
77. [P] `33_generar_html.R`: `depe2_labels` corregido a "Servicio Local de Educación Pública (SLEP)"; `pct_ele`/`pct_ins` embebidos en el bloque comunal (`datos_lst`); `palu_ele`/`palu_ins` crudos en el bloque por establecimiento (`simce_rbd_lst`).
78. [UI] Las 5 funciones `generateSeriesBy*` acumulan `num_ele`/`num_ins` y devuelven `pct_ele`/`pct_ins` vía helper `mkPunto()`, que normaliza los tres niveles a 100 (Adecuado exacto; Elem+Insuf reescalados para sumar 100−Adecuado, absorbiendo el ±0,1 de redondeo de la fuente).
79. [UI] `RecentBarsSubchart`: el rectángulo blanco "resto" se reemplaza por dos segmentos apilados con color fijo (Elemental `#D8C98E`, Insuficiente `#B9A9A0`) cuando el toggle está activo. Leyenda (`ChartHints`) y tooltip actualizados a tres niveles; dos selectores CSS huérfanos removidos.

**Delta del backlog:** 19 entradas nuevas (61–79). Total acumulado: 79. Modelo: Opus 4.8 — UI/UX + toggle de tres niveles.

### Sesión 15 — Ajustes finos de UI: color fijo por nivel y default Adecuado (traspaso v15)

80. [UI] Default del toggle a solo-Adecuado: `showElemInsuf` inicia en `false`; el motor abre mostrando solo el % Adecuado y el desglose es opt-in.
81. [UI] Renombre del botón "Elem. + Insuf." → "Mostrar niveles Elemental e Insuficiente".
82. [UI] Texto de la nota del gap 2019-2021 reescrito a la redacción del usuario.
83. [UI] "SIMCE" → "Simce" en el motor (nota de gap + fuente) y en toda la documentación; identificadores de código (`SimceData`) intactos.
84. [UI] Tres niveles con color fijo por nivel (decisión de diseño 8.1): Adecuado #0C4682, Elemental #6BA0CE, Insuficiente #79204F, iguales en todas las entidades; los puntos que usaban `entity.color` para Adecuado pasan a `COLOR_ADEC`. `entity.color` queda solo como identidad (swatch de tarjeta, encabezado, export, borde de ficha).
85. [UI] Colores distintos en alta múltiple (causa raíz): `handleSave` fijaba un único color en las ramas region/slep; fix: dejan `color: undefined` en alta múltiple y `saveEntities` asigna un color por índice desde `ENTITY_PALETTE`.
86. [UI] Borde de color por entidad en la ficha del gráfico (1px rodeando la ficha) y color de entidad en la línea bajo el nombre en el encabezado del supergrid.
87. [UI] Reorganización de la leyenda: sale de `section-actions` a una fila propia bajo el título; "2025 preliminar" eliminado (ya está en notas); orden Baja repr. · Adecuado · Elemental · Insuficiente.
88. [UI] Sin líneas entre segmentos apilados: removido `stroke #C8BDA0`/`stroke-width 0.5` y el inset de 0.5px; los segmentos se pegan sin gap.
89. [UI] Etiquetas blancas en segmentos apilados: cada segmento (Elemental, Insuficiente) muestra su % en blanco a la base si el alto ≥16px; en modo solo-Adecuado la etiqueta se mantiene encima en azul.
90. [UI] Tipografía del sparkline ampliada (etiqueta % 8.5→10.5, año 8→9.5, asterisco 9→10.5, radio de punto 2.2→2.6).
91. [DOC] Documentación actualizada al estado actual (md+html de presentación, arquitectura.html, README): "Simce", colores fijos por nivel, default solo-Adecuado, desglose de tres niveles.

**Delta del backlog:** 12 entradas nuevas (80–91). Sin reclasificación de taxonomía. Total acumulado: 91.

### Sesión 16 — Cierre en producción, auditoría depe4 y licencia Apache 2.0 (traspaso v16)

92. [REPO] Push de 6 commits a origin/main (los 5 de v15 + el commit del traspaso v15, `28f0bf3`); push `87a9f5d..28f0bf3`. Pages reconstruye desde `docs/`; sitio 200.
93. [Infra] Script de auditoría efímero `verificar_depe4.R` (raíz, read-only sobre `directorio_oficial_ee.csv`, `simce_rbd.parquet` y `simce_comunal.parquet`): reconstruye el universo depe4, mide presencia en el parquet largo, calcula el embudo de filtros por año×nivel×prueba y contrasta `n_final` vs `n_estab`. No toca pipeline ni UI.
94. [D] Auditoría depe=4 resuelta: universo = 70 EE depe4 nacionales (33 RM, 8 Bío Bío, 6 Valparaíso y O'Higgins); los 70 aparecen en `simce_rbd` (0 ausentes, 0 extra). 70 EE en 2m, solo 1 en 4b. Pérdida por filtros 1278→1254 RBD-instancias (~1.9%, toda por marca; `nalu>=10` no elimina ninguna). Delta 0 vs comunal en las 36 combinaciones. Conclusión: conteo bajo = real.
95. [DOC] Archivo de decisión D15-1 `20260611_decision_color_por_nivel.md` en `decisiones/` (replica la decisión de color fijo por nivel: alternativas, justificación, tensión resuelta). Commit `ffe14ef`.
96. [REPO] Licencia Apache 2.0 (en lugar del MIT que sugería la política §10): `LICENSE` (201 líneas, copyright Tomás Ignacio González Cifuentes — SLEP Costa Central), `NOTICE` (alcance solo-código + terceros: D3 BSD-3, pako MIT/zlib, React MIT) y `20260611_decision_licencia_apache.md`. Commit `a8e344e`.
97. [REPO] Encabezado Apache en los 6 scripts del pipeline (bloque de 6 líneas tras el banner); en `00_escanear_proyecto.R` además `Autor: Tomas` → nombre completo. Commit `a6c4c23`.
98. [DOC] Sección "Licencia" en el README: alcance código-vs-datos explícito (código Apache 2.0; datos bajo Condiciones de Uso de la Agencia de Calidad). Commit `a6c4c23`.

**Delta del backlog:** 7 entradas nuevas (92–98). Posible categoría nueva LEGAL (licencia/uso), absorbible en DOC/Infra; sin reclasificación. Total acumulado: 98.

### Sesión 17 — Segmentación visual pre/post traspaso (traspaso v17)

99. [UI] Feature: segmentación visual pre/post traspaso (`33_motor_template.html`). Helper `SimceData.anioCorteTraspaso(entity)` que devuelve el año de traspaso solo para `kind==="slep"` con `anio_traspaso ≤ ANIO_DATOS_MAX`, y `null` en los demás casos. En `SparklineSubchart`: marcador vertical punteado "traspaso" en el año de corte; los tramos del gap 2019-2021 (`pre≤2018`/`post≥2022`) se subdividen para aplicar línea dasheada (`3,2`) + opacidad 0.4 al tramo previo. Respeta el color por nivel (solo modula opacidad/estilo, no toca `COLOR_ADEC`). Commit `4197d39`.
100. [Infra] Fix: ruta del listado SLEP al nombre canónico (`30_construir_auxiliares.R`): el insumo fue renombrado a `listado_slep_2026.xlsx` (snake_case, política §2) pero el código apuntaba a `202602_Listado_SLEP_2026_vf.xlsx` y el build fallaba en el paso [4]. Actualizadas las 4 referencias; la ocurrencia en `_archivo/` no se tocó. Build OK (70 SLEP, 346 combinaciones). Commit `2b08eb6`.
101. [DOC] Política v6, §10 reconoce Apache 2.0 (`POLITICA_PROYECTO.md`): bullet `LICENSE` reescrito (MIT por defecto; Apache 2.0 con NOTICE para publicación institucional), cláusula de alcance solo-código. Cierra D16-1. Commit `32b090d`. Acción manual pendiente: reemplazar también la copia en la knowledge base del Project.

**Delta del backlog:** 3 entradas nuevas (99–101). Sin refinamientos de taxonomía ni reclasificaciones. Total acumulado: 101.

### Sesión 18 — Deploy de la segmentación a GitHub Pages (traspaso v18)

102. [REPO] Deploy: motor con segmentación a GitHub Pages (`docs/index.html`). Se regeneró el HTML con `00_build.R` (el motor de v17 no se había commiteado), se copió `40_salidas/motor_comparacion.html` (2513 KB) a `docs/index.html` y se publicó. `git status` mostró solo `docs/index.html` en stage (gobernanza OK, sin datos sensibles). Commit `39e56ef`, push `614dada..39e56ef`.

**Delta del backlog:** 1 entrada nueva (102). Sin refinamientos de taxonomía ni reclasificaciones. Total acumulado: 102.

### Sesión 19 — Gobernanza 4b/depe4 y suite suitedoc (traspaso v19)

103. [REPO] Evaluación y cierre del pendiente 4b/depe4: se constató que `cod_depe2` es eje de segmentación real (selector "Dependencia" + `generateSeriesByDepe`) y que todo punto con `n_estab===1` ya expone el RBD (tooltip "un solo establecimiento (RBD …)") y el nombre (popup "Ver establecimientos"), lo cual es deliberado y fundado en la decisión D-nombres. Conclusión: no implementar supresión. Sin cambios de código.
104. [DOC] Implementación de la suite `suitedoc` (`documentar.R` + 4 HTML): reverse-engineering de la API de `suitedoc` 0.3.0 desde el `documentar.R` del proyecto hermano; `cfg` poblada desde el escáner, el README, los scripts 30–33, el traspaso v18 y la decisión de nombres; contenido invertido donde difiere (agregación ponderada por evaluados, GSE inviolable); runtime/deploy verificados contra el código real (React/ReactDOM/Babel por CDN unpkg con SRI, D3/pako inline; deploy a `docs/` manual). `here::i_am()` añadido para correr vía `Rscript`.
105. [DOC] Auditoría de la suite, ajuste y versionado: auditados los 4 HTML (fieles, sin residuos del ejemplo de fábrica, terminología SLEP correcta); único ajuste de contenido: se quitaron dos referencias al "proyecto hermano" en las decisiones de Agregación ponderada y GSE inviolable (autocontención del manual). Regenerada y versionada (`git add` de `.gitignore` + `documentar.R` + 4 HTML + `suite_estilos.css`; `fonts/` y `assets/` al `.gitignore`). Commit `e9b251d`, push `0bb504c..e9b251d`.

**Delta del backlog:** 3 entradas nuevas (103–105). Sin reclasificaciones. Total acumulado: 105.

### Sesión 20 — Documentación y gobernanza: decisión 4b/depe4, marcas de suite y reconstrucción del backlog (traspaso v20)

106. [DOC] Archivo de decisión `20260620_decision_celda_unico_establecimiento.md` (D20-1, corolario de D-nombres): formaliza que las celdas con `n_estab=1` no se suprimen, porque la exposición de establecimientos individuales es general y deliberada en el motor y la restricción de §6.4 aplica solo a microdatos por estudiante. Documenta las dos alternativas descartadas (colapsar `depe2`; suprimir por `n_estab < k`) con su porqué. Commit `e0d4438`.
107. [DOC] Corrección de las marcas `# REVISAR (decisión)` del `documentar.R` de la suite: las "2 marcas" anunciadas en v19 eran temas de contenido mal rotulados; se hallaron 3 marcas reales. Se corrigió una imprecisión real (el bloque de color atribuía el color "al periodo", algo que la decisión de color s15 no contempla; añadido el mecanismo de identidad por nombre/swatch/borde que la fuente sí especifica) y se confirmaron las otras dos (item A2 del diccionario y glosario de marca) fieles al backlog #57. Suite regenerada (4 HTML) y versionada. Commits `e14048f` (suite), `2488a2f` (log).
108. [DOC] Reconstrucción del backlog histórico 61–105: se descubrió que el archivo vivo estaba congelado en la entrada 60 / sesión 13; las entradas 61–102 vivían solo en los §4 de los traspasos v14–v18, nunca anexadas. Se reconstruyeron las 45 entradas faltantes (61–105) desde el §4 de cada traspaso (no el §5, que es puntero), respetando la numeración global declarada en cada §5. Backlog en 1–105 / 19 sesiones, entradas 1–60 intactas. Commit `409b861`.
109. [DOC] Cotejo de las 19 categorías inferidas (entradas 80–98) contra el texto verbatim de los §4 de v15/v16, que no asignan categoría por entrada; retiradas las marcas `# REVISAR (categoría)`. Único cambio real de categoría: entrada 83 (DOC/UI → UI/DOC). Incluido en el commit `409b861`.

**Delta del backlog:** 4 entradas nuevas (106–109). Sin reclasificación de taxonomía (tags compuestos conservados, D20-3). Total acumulado: 109.

### Sesión 21 — Mantenimiento documental y cumplimiento Ley 21.719 (traspaso v21)

110. [DOC] Anexo del delta de la sesión 20 al backlog (entradas 106–109) y actualización de cobertura a 1–20. Commit `0e9d275`.
111. [REPO] Auditoría Ley 21.719: producto publicado verificado limpio por dos caminos (código + panel adversarial); hallazgo `MRUN` (946 filas, persona natural) en insumo versionado. Sin cambios de código.
112. [REPO] Mitigación: de-versionado de `directorio_oficial_ee.csv` going-forward (`git rm --cached` + `.gitignore` + README), residual de historial aceptado. Commit `1edc787`.
113. [DOC] `gobernanza_datos.md` (primer archivo de gobernanza del proyecto) + decisión 21.719. Commit `1edc787`.

**Delta del backlog:** 4 entradas nuevas (110–113). Sin reclasificación (tags compuestos, D20-3). Total acumulado: 113.

### Sesión 22 — Suite de documentación standalone offline (traspaso v22)

114. [P] Saneamiento del encargo de suite standalone: recorte a solo Fase B (Fase A obsoleta, backlog ya en 1–113) y verificación de la API real de `suitedoc` antes de redactar (firma `standalone=`, lucide 1.21.0). Sin commit de código (trabajo de análisis); materializado en el encargo versionado.
115. [DOC] Actualización de la cfg del `documentar.R`: gobernanza Ley 21.719 + 6 decisiones formales (con `id`/`por_que` del archivo, +D20-1 +D21-1) + directorio marcado no versionado. Commit `6f94729`.
116. [DOC] Regeneración de la suite como standalone offline (4 `*_standalone.html`, 0 red verificado) + versionado del encargo saneado y el log. Commits `6f94729`, `c5b6a17`.

**Delta del backlog:** 3 entradas nuevas (114–116). Sin reclasificación (D20-3). Total acumulado: 116.

### Sesión 23 — Estado por defecto del motor y auditoría de suite standalone (traspaso v23)

117. [UI] Estado por defecto del motor = 4 comunas del SLEP Costa Central con dependencia Servicio Local (depe2="5"), en montaje y reset; derivación en runtime sin hardcodear códigos (`entidadesPorDefecto()`). Commit `4d647df`.
118. [DOC] Regeneración de la suite standalone offline a pedido del titular; resultó determinista byte-idéntica (no-op de versionado, sin commit).
119. [DOC] Auditoría minuciosa de los 4 `*_standalone.html`: red real 0 verificada, `946` en general identificado como falso positivo (base64 de fuente), `MRUN` en general confirmado heredado/aceptado. Sin commit (análisis).
120. [DOC] README: subtítulo sin "comunal" (el motor compara entidades de todo nivel). Commit `f87a3f7`.

**Delta del backlog:** 4 entradas nuevas (117–120). Sin reclasificación (D20-3). Total acumulado: 120.

### Sesión 24 — Cierre de backlog y pendientes de documentación (traspaso v24)

121. [DOC] Anexo del delta de la sesión 23 al backlog (entradas 117–120) y actualización de cobertura a 1–23. Commit `8944c2e`.
122. [DOC] Reseña final versionada como espejo verbatim del bloque `orden: 3` de `data.js` del portafolio del Área. Commit `d4051d0`.
123. [DOC] Retiro de 7 marcas `# REVISAR (voz)` de `documentar.R` (6 inline + nota de L23); la marca `# REVISAR (decisión)` restante se conservó. Commit `ef2aded`.
124. [DOC] Normalización de todos los tags del detalle cronológico a la taxonomía canónica de 7 códigos (D20-3): entradas 1–56 de `— CÓDIGO` a `[CÓDIGO]`; tags compuestos libres mapeados por intención primaria. Commit `572324a`. **Nota de bug (A-s25-1):** este mismo commit truncó por error las secciones de sesión 23–24 (entradas 117–120) del archivo; reparado en la sesión 25 (ver entrada 126).

**Delta del backlog:** 4 entradas nuevas (121–124). Sin reclasificación adicional de taxonomía. Total acumulado: 124.

### Sesión 25 — Renombrado UI "entidad" → "territorio" y reparación de backlog truncado (traspaso v25)

125. [UI] Renombrado del concepto de UI "entidad" a "territorio" en 33 líneas de texto visible, comentarios y header CSV exportado de `33_motor_template.html`; identificadores de código (`entidadDependeSlep`, `entidadesPorDefecto`, `MAX_ENTIDADES`, `entities`/`entity`) intocables por decisión explícita. Encargo autónomo ejecutado por Claude Code, verificación de conteos exacta. Commit `0c70db0`.
126. [DOC] Reparación del bug A-s25-1: el commit `572324a` (entrada 124) truncó las secciones de sesión 23 y 24 (entradas 117–120) al normalizar tags; reinsertadas desde `8944c2e` con tags ya en formato canónico `[CÓDIGO]`.
127. [DOC] `POLITICA_PROYECTO.md` versionado por primera vez (antes untracked). Commit `c9841d8`.
128. [REPO] Regeneración y deploy de `docs/index.html` con el cambio de renombrado; solo `docs/index.html` en stage (gobernanza OK). Commit `98d489f`.

**Delta del backlog:** 4 entradas nuevas (125–128). Total acumulado: 128.

### Sesión 26 — Auditoría de deuda heredada y sidequest histórico % Adecuado (traspaso v26)

129. [REPO] Auditoría A-s25-4: `POLITICA_PROYECTO.md` duplicado en raíz identificado como v6 obsoleta (commit `32b090d`, 2026-06-12), anterior a la vigente `50_documentacion/activa/` v5.2 (commit `c9841d8`, 2026-07-01) pese a autodeclararse "vigente y definitiva"; eliminado de raíz. Commit `7ec8461`.
130. [DOC] Cierre A-s25-3: `backlog_historico.md` renombrado a `backlog_acumulativo.md` (nombre canónico POLITICA §10); referencia actualizada en `README.md`. Commits `34d681d`, `7af874c`.
131. [P] Sidequest: script `34_historico_pct_adecuado_costa_central.R` — histórico ponderado por `nalu` del % de estudiantes en nivel Adecuado, todos los GSE combinados, universo Costa Central (4 comunas + depe2="5"), 4 hojas por nivel × prueba (4b-lect, 4b-mate, 2m-lect, 2m-mate), formato porcentaje sin decimales. Verificado en R por el titular contra fuente externa. Commit `6a13f3e`.
132. [DOC] `ESTADO.md` actualizado v24→v26 (Fase 2 del orquestador de cartera). Commit `98c3f6a`.
133. [DT] Aprendizaje A-s26-1 (vigencia de documentos duplicados se determina por fecha de commit real, no por autodeclaración del texto) y A-s26-2 (verificar `git status --short` tras `mv`+`add` encadenado) registrados en traspaso v26.

**Delta del backlog:** 5 entradas nuevas (129–133). Total acumulado: 133.

### Entre sesiones 26 y 27 — cambio sin traspaso (registrado retroactivamente en s28)

134. [REPO] Los documentos normativos (`POLITICA_PROYECTO.md`, `SETTINGS_Y_PROMPTS_OPERACIONALES.md`) dejan de versionarse en el repositorio del proyecto y pasan a copia local vía `.gitignore`. Commit `65302c6` (2026-08-24). No pertenece a ninguna sesión con traspaso: se registra retroactivamente al abrir la sesión 28, y explica la discrepancia de tamaños que el traspaso v27 §9 dejó declarada sin investigar.

**Delta del backlog:** 1 entrada nueva (134). Total acumulado: 134.

### Sesión 27 — Terminología de la suite y escala tipográfica del motor (traspaso v27)

135. [DOC] Auditoría de "entidad" en `documentar.R`: inventario sobre el archivo completo y corrección de 2 residuos de texto UI en los bloques `doc_s2_intro`/`doc_s2_cierre` ("entre distintas entidades" → "entre distintos territorios"; "Para cualquier entidad" → "Para cualquier territorio"). Identificadores de código (`entidades_tec`, `entidades_gen`) y la prosa analítica de la decisión `D-color-nivel` quedan intactos por la regla vigente. Auditoría extendida a los 4 HTML standalone ya generados: 0 referencias de red, iconos como SVG embebido, fuentes como `data:font`. Commit `6a1c8b6`.
136. [UI] Migración de la escala tipográfica de `33_motor_template.html` a 7 variables CSS en `:root` (`--fs-overline` 12px hasta `--fs-h2` 28px) con piso tipográfico de 12px: 77 declaraciones CSS declarativas y `fontSize` inline React sustituidas, de 96 inventariadas. Overrides declarados: `.app-title` (30px) mapeado por rol a `--fs-h2`, y 9 valores bajo 12px elevados al piso. Commit `d1d04f6`.
137. [DT] Deuda declarada: las 19 declaraciones de tamaño en D3 SVG (`.attr("font-size")`) y en objetos JS no migran a las variables CSS, excluidas por decisión D-s27-1 (decimales atípicos sin variable exacta y valores bajo 12px por diseño en gráficos compactos). Sin commit.
138. [DT] Aprendizaje A-s27-1: un `git commit` que retorna "nothing to commit" tras una edición reportada como lista es señal de reemplazo manual no ejecutado. Nunca se asume commit exitoso porque el comando no falló: se verifica el hash resultante antes de dar la tarea por cerrada.

**Delta del backlog:** 4 entradas nuevas (135–138). Sin reclasificación de taxonomía (D20-3). Total acumulado: 138.

### Sesión 28 — Cierre de la migración tipográfica, quinto territorio y normalización del backlog (traspaso v28)

139. [DOC] Anexo del delta de la sesión 27 al backlog (entradas 134-138), con una entrada retroactiva para el commit `65302c6` (los normativos dejan de versionarse), que explica la discrepancia de tamaños declarada sin investigar en v27 §9. `ESTADO.md` destilado con los seis campos de candado de SETTINGS §2.1bis, que hasta entonces no tenía ninguno. Commits `31e35d7`, `1ccb4d9`.
140. [UI] Cierre de la migración tipográfica de s27: el bloque `:root` estaba duplicado (las 10 definiciones preexistían y `d1d04f6` añadió siete idénticas), se consolidó al preexistente; `.app-title` volvió de 28px a 30px vía `--fs-h1`, corrigiendo D-s27-2, que había mapeado a `--fs-h2` bajo la premisa falsa de que no existía nivel display; y se migraron los 8 literales `fontSize` inline React que el censo de s27 nunca inventarió. Commit `7826f8e`.
141. [UI] Eliminación de la duplicación de la etiqueta de dependencia en el nombre del territorio (cuatro construcciones) y rama `region` en el `meta` de `EntityChip`, que antes caía al `else` y perdía el tipo. Commit `d2f75ee`.
142. [UI] Homogeneidad tipográfica: `.entities-count` alineada a `.section-eyebrow`, `.sg-gse-name` de `--fs-h4` a `--fs-body`, y `.hint-muted` sin overrides de tamaño ni color. Commit `712a9e5`.
143. [UI] Recorte del nombre del territorio en la tabla comparativa, que desbordaba sobre las columnas sticky vecinas, y truncado de cabeceras en la exportación SVG con constantes nombradas calibradas a `CELL_W = 340`. Commit `c69335c`.
144. [UI] Tope de comparación de 4 a 5 territorios: `MAX_ENTIDADES`, mensaje del tope interpolado, `supergrid` a `entities.length` y tarjeta a 250px. Commit `51ed157`.
145. [UI] Eliminación de las celdas de relleno del supergrid (Bug s28-1): obsoletas con la grilla dinámica, inyectaban filas vacías con menos de cuatro territorios. La corrección propuesta inicialmente (cambiar el 4 por `MAX_ENTIDADES`) habría empeorado el defecto. Commit `9e8ecdd`.
146. [DOC] `50_diseno_ramas_deteccion.md`: cuatro aprendizajes (A-s28-1 a A-s28-4) sobre diseño de ramas de detención y verificadores en encargos autónomos, bajo una causa común: el verificador midió el síntoma, no la afirmación. Commit `41f7026`.
147. [DT] Escala tipográfica del SVG migrada a 17 constantes JS nombradas (`FS_SVG`, tres sub-objetos), cubriendo las 18 declaraciones de D3 y objetos JS con los valores preservados exactos, verificado por igualdad de multiconjunto. Eliminación de `depe2Label` y de `--fs-display-1/-2`, sin uso. Commits `df52516`, `89d2ac9`.
148. [REPO] Ordenación del repositorio: `Motor SIMCE.html` renombrado a `motor_simce.html`; constancias `50_ordenacion_repositorio.md` y `50_locale_utf8.md`. Los tres `verificar_*.R` no se movieron: resultaron no versionados (`.gitignore` línea 28, patrón anclado a la raíz), de modo que moverlos habría sido un cambio de política de versionado disfrazado de ordenación. Commits `0871488`, `ec101b7`, `a340758`.
149. [UI] Correcciones D1-D3: el enlace de establecimientos separa rótulo y flecha, recorta con elipsis y protege la flecha con `flex-shrink: 0` (Bug s28-2); `exportarGraficosPNG` gana `try/catch` y guarda de superficie; `entidadesPorDefecto()` advierte por consola si el SLEP excede el tope. Commits `8503745`, `a8386e6`, `72372b0`.
150. [DOC] Medición de insumos para el panorama territorial: no existe N publicado por nivel de logro, la supresión viene como tres ceros y no como `NA`, `nom_com_rbd` tiene 1.018 nombres para 346 códigos con etiquetas de otra comuna, y el motor ya define los tres colores y ya apila. Commits `2ecad9d`, `c1ed238`.
151. [DT] Corrección del universo utilizable: el filtro `is.na(marca)` de `10_utils.R:67` deja 140.345 filas, no 142.353. El panorama territorial resulta construible sin tocar el pipeline ni el payload, porque los dos payloads ya embeben los tres niveles y `mkPunto` ya normaliza a 100 exacto para apilado.
152. [REPO] Tres despliegues verificados byte a byte con `cmp`: quinto territorio y correcciones visuales, escala tipográfica del SVG, y correcciones D1-D3. Commits `a433839`, `dbd729b`, `64bab61`.
153. [DOC] Encargos y logs pasan a versionarse siempre, por instrucción permanente del titular (D-s28-5). Commits `06d6586`, `c79a6ea`, `9d28b5d`, `12b7434`, `f1ace49`, `c71d2dc`.
154. [P] Encargo de entorno `renv` y suite standalone detenido por causa externa: `suitedoc` 0.5.1 no existe en ningún remoto y `herramientas_dev` tiene 20 commits sin publicar. Ningún encargo con permisos sobre este repositorio puede resolverlo.
155. [REPO] `50_datos_versionados_autorizados.md`: seis entradas que cubren las 27 rutas de datos versionadas, exigido por el invariante I8 de la compuerta de repositorio. Las 27 se inspeccionaron una a una, incluidas 16 hojas adicionales de los SIMCE crudos; ninguna contiene persona natural. Commit `c7fb2ee`.
156. [DOC] Normalización de `backlog_acumulativo.md` a las cinco secciones de POLITICA §10, tras detenerse el instrumento de cierre en su fase F2. Faltaban tres secciones (Objetivo del proyecto, Nota metodológica, Resumen estadístico por sesión), la Clasificación temática vivía como `## Taxonomía vigente` reducida a dos columnas, y el Detalle cronológico existía sin sección contenedora con sus bloques en `##`. Se agregaron las tres ausentes, se amplió la clasificación a cinco columnas con N°, porcentaje y descripciones con ejemplos, se construyó el resumen con 28 filas contadas del propio detalle, y los bloques bajaron a `###`. Ninguna entrada cambió: verificado por igualdad de md5 de la huella de las 138 entradas y de las 17 líneas de delta. Commits `a441c98`, `542088c`.
157. [DT] La desviación de taxonomía del backlog resultó triple, no simple: `D` al 1,4% queda bajo el 2% que SETTINGS §2.2.5 marca para absorción, y `UI` al 37,7% y `DOC` al 25,4% superan el 25% que marca subdivisión. No se ajustó nada: reclasificar 138 entradas ya tageadas choca con el invariante append-only y es decisión del titular.

**Delta del backlog:** 19 entradas nuevas (139–157). Sin cambios de taxonomía; desviación triple registrada en la entrada 157, no ajustada. Total acumulado: 157. Sesión de saldo de deuda: casi todo lo ejecutado corrige o completa trabajo de sesiones previas, y cuatro encargos descubrieron que su propia premisa era falsa. El movimiento temático real es hacia la gobernanza del proceso, con tres documentos nuevos que nacen de errores medidos en esta misma sesión. El cierre fue el primer verificador que midió el archivo contra su propia norma, y encontró 28 sesiones de desviación.

### Sesión 29 — 2026-08-29

158. [DOC] Corrección de `commit_cierre` en `ESTADO.md`, que apuntaba dos commits antes del cierre real de la sesión 28. Commit `6de714a`.
159. [UI] Construcción del panorama territorial: segunda vista con los cinco GSE combinados, distribución de los tres niveles de logro por año y las dos pruebas del nivel activo lado a lado. Commit `b93e9eb`.
160. [UI] Encabezado del panorama alineado al patrón del motor IDPS: pestañas blancas pegajosas, banner oscuro de identidad del territorio con el selector de nivel, y picker de territorio tipo select. Commit `b93e9eb`.
161. [DT] Eliminación del cómputo muerto de `const sembradas` fuera del aviso. Commit `cab5b47`.
162. [DT] Rótulos escritos en su caja tipográfica y `text-transform` eliminado de `.badge-traspaso` y `.hero-card-control-label`. Commit `b56f75e`.
163. [REPO] Publicación del panorama territorial en `docs/index.html`. Commit `1793619`.
164. [DOC] Incorporación de A-s28-6 a `50_diseno_ramas_deteccion.md`, con su sección propia, regla 9 y línea de comprobación. Commit `2e75100`.
165. [DOC] Declaración del identificador `D-color-nivel` en su archivo de decisión y corrección del tope de 4 a 5 con el valor medido en el código. Commit `4f68d4b`.
166. [DOC] Verificación de cuatro dudas abiertas por encargo de solo lectura: Pages al día, franjas sin rótulo, patrón de `xmlns` duplicado y dependencia de CDN.
167. [UI] Rescate bajo el eje del porcentaje de las franjas demasiado delgadas para llevarlo adentro, con la inicial del nivel y un decimal. Commit `3b256e6`.
168. [REPO] Publicación del rescate de rótulos. Commit `abf98c6`.
169. [DOC] Auditoría de solo lectura del precedente C3 en `slep_categoria_desempeno`: mecanismo de eliminación de Babel reconstruido con archivo y línea, y traducción a este proyecto con riesgo MEDIO.
170. [DOC] Incorporación de las reglas 10 y 11 a `50_diseno_ramas_deteccion.md` y registro de las dos reincidencias de la sesión 29. Commit `4e8f946`.
171. [UI] Corrección de las dependencias de los dos `useMemo` del panorama, que conservaban los valores del territorio anterior al cambiar de territorio. Commit `04d9523`.
172. [UI] Corrección de la selección única en el modal de territorio: elegir otro reemplaza en vez de quedar bloqueado. Commit `d4e3017`.
173. [UI] Reorden del selector de territorio sobre el banner de identidad, y eliminación de mayúsculas sostenidas con conversión a nombre propio de los nombres que la fuente entrega en mayúsculas. Commit `d4e3017`.
174. [REPO] Publicación del reorden, los nombres propios y la selección única. Commit `3b17b9b`.

**Delta del backlog:** 17 entradas nuevas (158–174). Sin cambios de taxonomía. Total acumulado: 174. La sesión más larga del proyecto en volumen de entradas, y la primera en que una medición cambió el producto dos veces: el rótulo mudo pasó de limitación declarada a defecto corregido, y la auditoría de referencias de red convirtió una duda de consola en un bloqueante técnico documentado. Cuatro de las diecisiete entradas son publicaciones, lo que refleja el ciclo corto de gate visual y despliegue que se consolidó en esta sesión.

### Sesión 30 — 2026-09-23

175. [DOC] Corrección de `commit_cierre` en `ESTADO.md`, que apuntaba a `3b17b9b` cuando el cierre real de la sesión 29 fue `f7279eb`, más `ultima_actividad` y la marca `sesion_abierta: true`. Primer acto de la sesión, instruido por el traspaso v29. Commit delegado: el puente de Cowork no tiene identidad de Git ni credenciales.
176. [DOC] Plan de la vista de trayectorias (`20260909_plan_spinoff_trayectoria_traspasos.md`): cuatro decisiones de diseño cerradas (eje en años calendario con el traspaso marcado, referente municipal no traspasado en el mismo plano, los 36 Servicios Locales con marca de madurez, cero dependencias de red) sobre una base medida en los parquet intermedios (36 Servicios con 2.337 establecimientos, nueve años con medición, hueco 2019-2021, seis cohortes, 11 de 36 con cuatro o más años posteriores a su traspaso). El plan proponía repositorio aparte; el titular lo descartó al cierre (entrada 194).
177. [UI] Construcción de la vista de trayectorias como archivo HTML autocontenido: SVG y JavaScript escritos a mano, sin librerías, sin CDN, y las tres caras de gobCL incrustadas como `data:` URI. Se trabajó en el chat después de que un intento de delegar el diseño a Claude Design resultara inservible. Nace resuelta en lo que el motor sigue debiendo desde la entrada 166.
178. [UI] Selector de cohorte con estelas: al elegir una cohorte se dibuja solo esa cohorte. Tres botones de velocidad y eliminación de la codificación por color de madurez, que agregaba ruido sin haberse pedido.
179. [DOC] Encargo de diseño `20260911_brief_diseno_spinoff.md`, corregido dos veces dentro de la sesión al descubrirse que dos de sus premisas eran falsas: la cadena de pérdida de filas no era aditiva y el denominador de la cobertura no existía.
180. [D] Diagnóstico de filas anómalas del insumo en `20260911_filas_anomalas_simce_rbd.xlsx`, tres hojas: resumen, 1.524 filas sin `nalu` y 1.073 con `nalu` en cero, sobre columnas que el insumo declara obligatorias. Sin fórmulas, porque LibreOffice agotó el tiempo de recálculo de forma repetida; los conteos van como valores documentados con una nota en celda que explica por qué.
181. [UI] Tarjeta lateral de la vista: casilla por entidad con su número, el conteo de establecimientos que sostienen cada cifra y el desglose por grupo socioeconómico plegado por omisión. La cobertura se declara en pantalla, no en una nota al pie.
182. [UI] Panel de serie completa como control de rigor: interruptor que restringe a los establecimientos presentes en todos los años, para separar cambio de composición de cambio de resultado. Retiro del año preliminar de la vista.
183. [UI] Nube de contexto de 180 sostenedores municipales como puntos semitransparentes sin estela, con interruptor propio; con la nube encendida los dos ejes quedan fijos de 0 a 100 por ciento, porque el sistema de cuadrantes solo tiene sentido sobre escala completa.
184. [UI] Referente de sostenedores municipales no traspasados como círculo gris punteado, agregado congelado de esa misma nube, con su marca fuera de la escala de área y eso declarado. Se había eliminado por una lectura equivocada de una instrucción del titular y se restituyó; la primera restitución, una cruz de ejes, fue rechazada.
185. [UI] Retiro del margen de error binomial y del interruptor de descuento de la tendencia nacional, dos controles construidos y eliminados enteros: el primero porque Simce es censo de quienes rindieron y no muestra, el segundo porque nunca estuvo entre las sugerencias aprobadas.
186. [UI] Disciplina tipográfica y de color: tres tamaños de letra (21, 15 y 13 píxeles) más el año en 42, gobCL incrustada en sus tres caras, y la línea de tiempo en azul institucional oscuro en lugar de naranjo.
187. [UI] Burbujas legibles: radio mínimo de 12 píxeles para que el número quepa adentro, techo de 46, y orden de dibujo que pone las chicas sobre las grandes.
188. [UI] Modo presentación con el control de salida movido desde su posición flotante a la barra del reproductor, como icono de 40×40; medido en modo presentación: borde derecho a ras del panel del gráfico, centrado vertical exacto, 17 píxeles de margen interior, y oculto fuera del modo.
189. [P] Batería de verificación `verificar_trayectorias.R` sobre los parquet de `40_salidas/intermedios/`: ocho pruebas (D1 a D8) con `|>`, `.by=` y `here::here()`, salida a CSV en `logs/` y código de salida 1 ante fallo. D8 es el control positivo: altera una cifra en 0,5 puntos y exige exactamente un hallazgo. Es el primer verificador del proyecto que nace junto con lo que verifica y no después.
190. [DOC] Auditoría de la vista de trayectorias: 28 pruebas en cuatro familias (capa de datos, invariantes del motor, coherencia entre tabla y gráfico, presentación). Resultado tras las correcciones: 28 pasan, 0 fallan. Dos de las pruebas resultaron defectuosas y se acotaron antes de tocar el producto: una contaba los rótulos de los ejes como números fuera de burbuja, y otra contaba el número escalado por geometría como un quinto tamaño tipográfico.
191. [UI] Dos correcciones que destapó la auditoría: una burbuja desmarcada seguía respondiendo al cursor, porque `display:none` oculta pero no anula el radio; y el tooltip atribuía al año en curso cifras que venían de la última medición disponible, detectado por el titular en Huasco.
192. [D] Hallazgo sobre la asignación del grupo socioeconómico: la Agencia lo asigna por nivel y no por establecimiento, de modo que 6.461 de 53.329 pares escuela-año pertenecen a grupos distintos en 4° básico y en 2° medio. Consecuencia para todo el proyecto: cualquier vista que combine niveles y segmente por grupo no cuadra con su total, y se declara en vez de forzarse.
193. [DOC] Instrucción de apertura `20260917_instruccion_spinoff_trayectorias.md` para replicar la vista en los proyectos de asistencia y de matrícula, que sí son repositorios distintos: sección común (qué se copia tal cual, las seis decisiones de dominio a rehacer, los invariantes, el orden de trabajo) más una variante por dominio. Los nombres de los repositorios de destino van declarados como hipótesis, porque no se pudieron verificar desde esta sesión.
194. [REPO] Decisión del titular al cierre: la vista de trayectorias es parte de este proyecto y no un repositorio aparte, porque un repositorio propio habría duplicado la capa de datos, el escáner, el protocolo de cierre y la gobernanza para consumir exactamente los mismos insumos. En consecuencia queda pendiente sacarla de `50_documentacion/andamios/`, que la política §1.2 congela, y llevarla al patrón que ya usa el motor (plantilla más script generador en `30_procesamiento/`, salida publicable en `docs/`), sin integrarla como pestaña de `33_motor_template.html`, que ya tiene 4.582 líneas y depende de red mientras esta vista no.

**Delta del backlog:** 20 entradas nuevas (175–194). Sin cambios de taxonomía. Total acumulado: 194. El proyecto gana una tercera vista sin tocar el motor ni el pipeline, lo que explica que el delta sea casi todo interfaz y que la categoría de datos, la más pequeña del proyecto, duplique su población histórica: construir un instrumento nuevo obligó a mirar el insumo con más cuidado que consumirlo durante veintinueve sesiones. Es también la primera sesión en que una auditoría propia, y no el titular, encuentra defectos del producto, y la primera en que dos de las propias pruebas de auditoría resultan ser el defecto. La desviación de taxonomía que la entrada 157 dejó declarada empeora con este delta: interfaz sigue muy por encima del umbral de subdivisión, y sigue sin ajustarse porque reclasificar choca con el invariante append-only y es decisión del titular.

### Sesión 31 — 2026-09-23

195. [REPO] Apertura de emergencia: el cierre v30 no había corrido (paquete sin versionar, `ESTADO.md` en el índice, `.git/index.lock` huérfano del 2026-09-09). Se corrigió el paquete (`settings_version` a la v38, `patron` de ERR-30-02, autorización del xlsx de filas anómalas en `50_datos_versionados_autorizados.md`), se restauró `ESTADO.md`, se retiraron los candados a `_archivo/` y el cierre v30 corrió (`24cff4e`).
196. [DOC] Regla 12 y A29-4 en `50_diseno_ramas_deteccion.md`: el alcance del instrumento iguala el alcance de la afirmación, con su línea de comprobación. Resuelve el pendiente 5 de v29. Commit `2ab9927`.
197. [UI] Retiro de `unpkg.com`: React, ReactDOM y Babel standalone vendorizados en `10_utils/` con sha384 verificado, y el JSX de la plantilla transpilado en el build con Babel dentro de V8 (opción C, decisión `20260923_decision_transpilacion_en_build.md`). El motor abre sin red y el titular sigue editando JSX. Commits `65e5e4a` y `02daaf7`, publicado en `232960c`. Resuelve el pendiente 1 de v29.
198. [D] Diagnóstico del grupo 5 en la vista de trayectorias: el script de ensamblado descartó el grupo antes de agregar, así que el total `T` de la nube y del referente lo excluye (Las Condes, 4° básico Lectura 2023: 271 contra 344). En el catálogo SLEP, el grupo 5 cae completo por el filtro de supresión. Corrección pendiente en el traslado.
199. [D] Bases Simce 2025 finales (v22025, 2026-06-22) en lugar de las preliminares: comparación celda a celda sin ninguna diferencia en las 40 columnas de datos; las preliminares se movieron a `_archivo/20260923/` fuera de git, con md5 verificado. Commit `9bad097`.
200. [UI] El año preliminar se deriva de los insumos y deja de estar fijo en 2025; la leyenda del mapa de calor y la nota metodológica aparecen solo si hay algún año preliminar. 2025 queda sin asteriscos y con cifras idénticas. Commit `44dfb07`, publicado en `7e7b294`.
201. [UI] Rotulado de las barras de «Últimas 3 aplicaciones» con la regla de `slep_idps`: cada cifra va dentro de su franja solo si cabe; si no, baja bajo el año con la inicial del nivel. Cifras encimadas: de 56 a 0. `RECENT_DIMS` pasa a ser la fuente única de medidas para pantalla y exportación, y se corrigió la celda del SVG exportado, que cortaba el segundo renglón. Commits `cdae5b8` y `88dc7af`, publicado en `5608f9b`.

**Delta del backlog:** 7 entradas nuevas (195–201). Sin cambios de taxonomía. Total acumulado: 201. Sesión de cierre de deuda del motor más que de construcción: tres de las siete entradas resuelven pendientes heredados (CDN, regla 12, rótulos) y la categoría de datos sigue creciendo porque los insumos nuevos se revisaron antes de usarse. Interfaz continúa sobre el umbral de subdivisión, sin ajustarse por la misma razón declarada en la entrada 157.

### Sesión 32 — 2026-09-24

202. [REPO] Rama local `feat/contrato-contexto` medida y publicada sin integrar (D32-1): de sus 9 commits fuera de `main`, 6 ya tenían parche equivalente (incluido el cierre de la sesión 26) y solo 2 son trabajo propio para `slep_minuta_buenas_senales`. El hook pre-push rechazó el primer push por el parquet sin autorizar; la autorización se escribió en `main` (`760ce01`), porque el hook lee la lista del árbol de trabajo, y la rama quedó en `origin` en `31befa2`. Resuelve el pendiente 1 de v31.
203. [D] Diagnóstico de B31-4 corregido: el mockup de la vista de trayectorias nunca excluyó el grupo 5; el referente y la nube se anclan a los municipales con resultado en 2014, y el único municipal fuera de los Servicios Locales con grupo alto no tiene resultado ese año. El titular mantuvo el ancla (D32-2): Las Condes, 4° básico Lectura 2023, da 271 y no 344. Decisión en `20260924_decision_datos_vista_trayectorias.md`.
204. [P] Vista de trayectorias trasladada al paso 36: generador en R (`36_funciones_trayectorias.R`, `36_generar_trayectorias.R`), plantilla con el literal de datos reemplazado por un marcador y batería trasladada y ampliada a 17 pruebas con controles positivos (`36_verificar_trayectorias.R`); `00_build.R` gana el paso y la salida queda ignorada. Sin red, fiel al mockup y sin regresiones de forma en 332 estados recorridos. Commit `7768383`, publicado en `4c5cc3a`. Resuelve el pendiente 2 de v31.
205. [P] Redondeo de la vista de trayectorias en aritmética entera, con los empates hacia arriba (D32-3): la coma flotante resolvía 655 empates según la plataforma y el orden de las filas; ahora el HTML es idéntico byte a byte en x86_64 y en la estación aarch64, y 316 cifras quedan un décimo arriba del mockup, todas empates exactos.

**Delta del backlog:** 4 entradas nuevas (202–205). Sin cambios de taxonomía. Total acumulado: 205. Pipeline R vuelve a crecer porque la vista de trayectorias entra al pipeline. Datos suma un diagnóstico que corrige una afirmación del traspaso anterior en vez de agregar un hallazgo nuevo.

### Sesión 33 — 2026-09-24

206. [D] Regla de filas de la vista de trayectorias alineada con la del motor (D33-1): se excluyen las filas con marca de la Agencia y las de menos de 10 evaluados. En la base de la vista el umbral no descarta ninguna fila; las marcadas son 2.008 en el país y 610 en los Servicios Locales (2,1% de sus evaluados), y el referente pasa de 1.333 a 1.299 establecimientos. Las cifras de las notas metodológicas pasan a calcularse desde los datos (`cifras_notas()`, D33-6). Batería de 17 a 19 pruebas. Commit `498981b`. Resuelve el pendiente 4 de v32.
207. [UI] La vista de trayectorias adopta la identidad visual del motor (D33-3): encabezado y menú de vistas compartidos, con «Trayectorias de los Servicios Locales» como tercera entrada; paleta, componentes y fuente del sistema del motor; sin tema oscuro ni gobCL incrustada. Commit `3de223d`.
208. [UI] Corregidos los nueve defectos de forma heredados del mockup y la leyenda del referente (errata, coma decimal, aviso de grupo sin datos, cifras superpuestas y burbujas fuera del plano, referente tapado, contraste, texto del SVG que escalaba con el ancho, tabla lateral, notas), con mediciones antes y después en Chromium sin red. Commit `1d6c4ce`. Resuelve el pendiente 1 de v32.
209. [UI] Los menús de grupo socioeconómico y de nivel desactivan, con «(sin datos)», las opciones sin datos para la cohorte y la cobertura elegidas, y vuelven a una opción con datos cuando la elegida se vacía; ninguna combinación elegible deja el plano vacío. Commit `1d6c4ce`.
210. [DOC] Decisiones de la sesión 33 registradas en `20260924_decision_regla_filas_y_publicacion_trayectorias.md` (regla de filas, publicación como tercera entrada del menú del motor, identidad visual, migración a gobCL, revisión en Safari posterior, cifras de las notas desde los datos) y lista de revisión en Safari de 14 puntos en `50_revision_safari_trayectorias.md`. Resuelve el pendiente 3 de v32 en su parte de decisión.

**Delta del backlog:** 5 entradas nuevas (206–210). Sin cambios de taxonomía. Total acumulado: 210. La interfaz vuelve a concentrar el trabajo, ahora en la vista de trayectorias; Datos suma una regla de universo que iguala la vista al motor en vez de un hallazgo sobre el insumo.

### Sesión 34 — 2026-09-24

211. [DOC] Revisión de la vista de trayectorias en Safari sin red registrada en `50_revision_safari_trayectorias.md`: 14 de 14 puntos aprobados por el titular sobre el HTML `ebee5acf…`. Cierra la duda 1 de la compuerta de v33 y resuelve el pendiente 1 de v33. Commit `f47374c`.
212. [REPO] Vista de trayectorias publicada en `docs/trayectorias.html` y enlazada como tercera entrada del menú del motor, que abre el panorama con `#panorama` (D33-2); `publicacion_github_pages.md` declara los dos archivos expuestos y el paso 36. Enlaces de ida y vuelta verificados en Chromium y en Safari sobre Pages. Commits `f47374c` y `cc7fd64`. Resuelve el pendiente 2 de v33.
213. [Infra] Guarda de locale UTF-8 instalada (D34-1): `10_utils/10_locale.R` copiado idéntico del kit y `10_utils/10_configuracion.R` como punto de arranque común, invocado por `00_build.R` y los ocho scripts ejecutables. Motivo medido: en locale C el JSON del motor salía con tildes escapadas. Verificador del kit con V1-V4 en OK y vista fallar. Commit `8b919df`.
214. [DT] Encabezado y menú de vistas desde un fragmento común (`33_fragmento_sitio.html`) que los generadores 33 y 36 insertan con `insertar_sitio()` de `10_utils/10_html.R`, que también reúne `reemplazar_literal()`; en el motor, el menú pasa a marcado estático con enlaces `#comparacion` y `#panorama`. 0 píxeles distintos frente a lo publicado de 768 a 1920 px. Commits `b919acf` y `a095a50`. Resuelve la deuda técnica de v33.
215. [UI] Las cifras de Elemental rescatadas bajo el año usan una tinta propia (`#3874A9`): contraste de 2,78:1 a 4,95:1 sobre blanco, con las franjas sin cambio de color. Commits `07b860c` y `50323ab`. Resuelve el pendiente 4 de v33.
216. [D] Diagnóstico del conteo del referente pedido por el titular: el grupo es fijo (1.299 municipales que se traspasan entre 2027 y 2029) y solo pierde por cierres; el número de la leyenda sube y baja con la publicación de resultados de la Agencia (en 4° básico Lectura, entre 994 y 1.124). El titular mantiene el referente y difiere el rótulo a la sesión de futuros traspasos (D34-4).

**Delta del backlog:** 6 entradas nuevas (211–216). Sin cambios de taxonomía. Total acumulado: 216. Sesión repartida en seis categorías, una entrada por cada una: la publicación cierra el ciclo de la vista iniciado en la sesión 30, y el resto es infraestructura y deuda que la publicación hizo visibles. Datos suma un diagnóstico sin cambio de cifras.

### Sesión 35 — 2026-09-26

217. [D] Referente de la vista de trayectorias decidido con una página de contexto medida (D35-1): se mantiene el grupo anclado en 2014, se descarta el referente dinámico y se agregan rótulo y marca de ola. Decisiones en `20260924_decision_referente_traspasos.md`. Commit `f4bd59e`. Resuelve el pendiente 1 de v34.
218. [UI] Rótulo del referente con el tamaño del grupo, los que se traspasan y los que tienen resultado en el año elegido, y marca de ola en la serie. Commits `291093f` y `f8e7870`.
219. [D] El referente se cuenta por ola con el directorio oficial (475, 406 y 401) y corrige un reparto atribuido al universo equivocado (D35-4). Commit `f8e7870`.
220. [P] Las 37 unidades de las olas 2027 a 2029 entran a la vista con su itinerario previo al traspaso, desde una copia versionada del catálogo de `slep_central_datos` (D35-2). Commits `6d7c757` y `34c6553`.
221. [REPO] `_archivo/` sale del índice. Commit `00a8cdd`. Resuelve el pendiente 11 de v34.
222. [UI] Un solo establecimiento se marca con «†» en barras y sparkline, sin atenuar, porque «*» ya marca el dato preliminar (D35-6). Commits `5a0ec3f` y `b346b40`. Resuelve el pendiente 2 de v34.
223. [UI] Notas metodológicas del motor sin columna vacía. Commit `5c0994b`. Resuelve el pendiente 5 de v34.
224. [UI] Panorama del motor sin desborde bajo 540 px. Commit `84860ea`. Resuelve el pendiente 6 de v34.
225. [DT] Quita el CSS sin uso de la cabecera antigua del motor. Commit `dd7fe76`.
226. [P] El diagnóstico de Costa Central agrupa por código de comuna (D35-3). Commit `eb77b28`.
227. [Infra] El build valida la portabilidad al inicio y se detiene ante una falla también en modo interactivo. Commits `7cdedfc` y `90542fb`. Resuelve el pendiente 9 de v34.
228. [UI] La cifra dentro de la franja Elemental usa tinta oscura `#2E2230` (D35-5). Commit `01cdee0`.
229. [UI] La vista de trayectorias no desborda bajo 680 px, el plano no colapsa en ventanas bajas ni entre 680 y 800 px y la tabla de cohortes futuras cabe. Commits `df88fab`, `86319b6`, `77017cd` y `7765547`. Resuelve el pendiente 4 de v34.
230. [UI] Tipografía gobCL incrustada en el motor y la vista, con dos caras en la familia propia `gobCL-sitio`, también en el PNG exportado (D33-4, D35-9). Commits `271c04f`, `41de233` y `206cb3a`. Resuelve el pendiente 3 de v34.
231. [REPO] NOTICE declara que las fuentes gobCL no están cubiertas por Apache 2.0, su origen y su criterio de uso (D35-7). Commit `d900bb1`.
232. [UI] Las cifras de la sparkline conservan el orden de sus valores y se ocultan con respaldo en el tooltip si chocan (D35-8). Commit `674522d`.
233. [UI] Cifras rescatadas de las barras apiladas y de la sparkline sin choques con gobCL. Commits `7273760`, `b0f952d` y `5e54b61`.
234. [UI] Textos de la vista de trayectorias desde los datos: tooltip del referente, año del ancla en las notas y botones de cohorte. Commits `28caa7f`, `f3c20cf` y `ba1b4be`.
235. [UI] El tooltip del motor se ubica dentro de la ventana y no tapa el punto a 375 px; defecto publicado que reportó el titular. Commits `476b1e1`, `6f74d70` y `c8964b6`.
236. [UI] Centrado óptico del texto de los controles con `text-box`, dentro de `@supports`, en controles, pestañas, campo, exportar y tooltip. Commits `fa89e7c`, `50bb730` y `52bab39`.
237. [UI] Motor legible a 375 px: modal de territorio y supergrid con ancho mínimo bajo 670 px (D35-16). Commits `df73a45`, `a653259` y `0ec0d41`.
238. [UI] La tarjeta de la vista se mide igual al cambiar el ancho o la cohorte y pasa a una columna al dejar el plano angosto. Commits `1458285`, `0f06bc8` y `0e4b544`.
239. [REPO] Publicaciones de la sesión en GitHub Pages, revisadas por el titular en Safari y en un teléfono (D35-23). Commits `41cd636`, `2a719b1`, `9ef4f2b`, `78abd6b` y `823e3d3`.
240. [Infra] La batería de la vista cubre las cuatro familias de la auditoría de la sesión 30, con controles positivos. Commit `14c9fb3`.
241. [Infra] Batería versionada del motor (`33_verificar_motor.R`, M1 a M8) con control positivo. Commits `611852a` y `7ceccdb`.
242. [REPO] Ramas: se rescatan a `main` el log del contrato de contexto y la suite standalone, y se borran tres ramas de respaldo y gobernanza con bundle local (D35-17). Commit `1c1cd18`. Resuelve el pendiente 10 de v34.
243. [Infra] `renv.lock` registra los paquetes de CRAN que faltaban, incluidos `V8` y `openssl`, y deja `suitedoc` fuera (D35-18). Commit `03c8c6a`. Resuelve el pendiente 8 de v34.
244. [P] Años y rangos derivados de los insumos, serie obligada a empezar en `ANIO_INICIO` y años sin Simce en `ANIOS_SIN_SIMCE`, sin literales en los textos visibles (D35-19). Commits `184208a`, `29947ce`, `6efefc5`, `e41ee1e` y `3cbb42c`.
245. [DOC] `manifiesto_insumos.md` dice que los 18 xlsx Simce se versionan. Commit `4ac0433`.
246. [DOC] Suite de documentación regenerada con el pipeline actual y 2025 como base final, legible a 375 px. Commits `f40bbfb`, `ba3671d`, `9652cfc`, `aa2a5f0` y `88edc0f`.
247. [DOC] README y comentarios de código al día con el pipeline, sin enlaces a documentos archivados. Commits `60ba5e2`, `9d8aa9e`, `00a1b4b` y `d8ba99d`.
248. [DOC] `publicacion_github_pages.md` con la regla del GSE acotada y las dos baterías antes de publicar; los tres documentos de junio que la suite reemplaza pasan a `_archivo/`. Commits `8dc85dc` y `0836a50`.
249. [DOC] `.Renviron.example` sin la raíz de datos que el proyecto no usa. Commit `43aede2`.
250. [P] El paso 30 valida la columna `COD_DEPE` del directorio. Commit `a238458`.
251. [REPO] Datos autorizados con el alcance de sus globs y `gobCL_Bold.otf` sin modo ejecutable. Commits `276a447` y `d16ef6e`.
252. [Infra] `CLAUDE.md` local e ignorado con las reglas de los encargos y la lista de sus últimos cambios (D35-20, D35-22, D35-24).
253. [DOC] Decisiones D35-1 a D35-27, registro de 29 errores del asistente y 16 encargos con sus logs versionados.

**Delta del backlog:** 37 entradas nuevas (217–253). Sin cambios de taxonomía. Total acumulado: 253. La interfaz concentra la sesión por las pantallas angostas y la tipografía; Infra crece con las dos baterías y el lock, que hacen verificable lo publicado. Pipeline R suma la derivación de años, que deja la actualización anual sin literales.

### Sesión 36 — 2026-11-11

254. [P] Entra al cálculo todo resultado por estándar que publica la Agencia, también con simbología adicional; el umbral de 10 evaluados pasa de filtro a aserción (D36-1). Commits `9d190b0` y `c36ae35`. Resuelve el reporte del titular: Costa Central 4° básico Lectura 2025 pasa de 54 y 1.184 a 55 y 1.194, como la Agencia.
255. [UI] Signo «‡» en las cifras con resultados con simbología adicional, casilla para excluirlos a la derecha de «Exportar PNG», modal por año con su motivo, columnas `n_estab_simbologia` y `excluye_simbologia` en los CSV y nota metodológica (D36-1). Commit `f0b8ba5`.
256. [DOC] Decisión D36-1, README y glosas al día con la regla de inclusión. Commit `e4652b6`.
257. [D] Concordancia de las cifras del motor con las bases de la Agencia verificada por tres caminos (por RBD, agregados comunales y series del motor en el navegador), 0 diferencias.
258. [REPO] Publicación de D36-1 en GitHub Pages. Commit `338e64f`.
259. [DOC] README con el paso de `LANG` y la remisión a `herramientas_dev` aclarada; D35-7 a D35-27 en su propio archivo de decisiones (D36-5 a D36-7). Commit `317040d`. Resuelve los pendientes 2 y 3 de v35.
260. [REPO] Excepciones de estructura para `00_build.R`, `docs/` y `NOTICE`, y retiro de `traspasos/.gitkeep`: el censo queda sin desvíos estructurales (D36-8 a D36-10). Commit `da56d29`.
261. [DOC] Mapa de hashes de las reescrituras de `main` del 2026-08-24 y del 2026-11-04, verificado contra `HEAD` (D36-11). Commit `08d54d9`.
262. [UI] El modal de simbología ubica cada resultado con la comuna, la dependencia y el GSE de su fila Simce y lo nombra con la base de la Agencia si el directorio no lo trae (D36-13). Commits `d32d433` y `248ff75`. Resuelve R-30.
263. [Infra] Batería del motor con M12 (el modal lista lo que cuenta el «‡») y M10 adaptada; pasa de 11 a 12 pruebas. Commit `248ff75`.
264. [UI] Pie del modal con la base de la Agencia como fuente de nombres y dos comentarios del esquema al día (D36-15). Commit `1223816`.
265. [REPO] Publicación de D36-13 y D36-15 en GitHub Pages, verificada por md5 en la URL pública. Commit `1e6e707`.
266. [D] Cortes 2025 y 2026 del directorio oficial, su estructura y sus frecuencias, renombrados con prefijo de fecha en la carpeta de insumos de `slep_directorio_territorio`; este proyecto sigue con el corte 2025 (D36-2).

**Delta del backlog:** 13 entradas nuevas (254–266). Sin cambios de taxonomía. Total acumulado: 266. La sesión se reparte entre una regla de datos con efecto visible (P, UI) y la higiene del repositorio (REPO, DOC); Infra crece con la prueba que fija la regla del modal.

### Sesión 37 — 2026-12-18

267. [P] El directorio de SLEP por comuna del 2026-11-26 es la fuente canónica del año de traspaso (año de `agno_mes_traspaso_educ`) y la rama prospectiva llega hasta `ANIO_EN_CURSO + 1`: el motor suma los 9 SLEP con traspaso 2027 sin cambiar las cifras publicadas (D37-1, D37-2). Commit `237785a`.
268. [P] El catálogo de Servicios Locales de la vista excluye las olas por traspasar, para que el cambio del motor no la altere (D37-3). Commit `5ed5957`.
269. [REPO] `listado_slep_2026.xlsx` sale del repositorio con `git rm` y el directorio entra con su fila en datos autorizados y su sección en el manifiesto (D37-4). Commit `237785a`.
270. [P] Las olas de la vista salen del mismo directorio: las unidades por ola 2027, 2028 y 2029 pasan de 13, 11 y 13 a 9, 12 y 13 (D37-5). Commit `e94d2a9`.
271. [UI] La vista nombra aparte a los postergados en el rótulo, el tooltip y la nota del referente (D37-6). Commit `e94d2a9`.
272. [DOC] Decisión D37-1 a D37-6, README, manifiesto y suite al día con el directorio de SLEP. Commit `e7eb194`.
273. [REPO] Publicación de D37-1, D37-5 y D37-6 en GitHub Pages, verificada por sha256 en la URL pública. Commit `bd83b49`.
274. [P] La simbología adicional de 2014 usa la marca de estándares (`marca_eda_*`): la simbología total baja de 2.008 a 1.699 filas y solo cambia 2014 (D37-7). Commit `06e0378`.
275. [UI] La nota de la tabla nombra los años de traspaso desde el catálogo («Traspasos 2026 y 2027 … administran o administrarán») y el selector dice «1 comuna» (D37-8). Commit `06e0378`.
276. [Infra] Batería del motor con M13 para D37-7 y D37-8; pasa de 12 a 13 pruebas. Commit `06e0378`.
277. [DOC] Decisión D37-7 y D37-8 y README al día. Commit `ce66696`.
278. [REPO] Publicación de D37-7 y D37-8 en GitHub Pages. Commit `64e3fdb`.
279. [UI] Pestaña «Avances y alertas» del motor: resumen por territorio y nivel, tarjetas de avances y alertas que filtran la tabla, columna gráfica de la posición en el grupo, descarga CSV, panel de uso y nombre que abre la comparación (D37-9). Commit `1c217b6`.
280. [P] Las reglas y cifras de «Avances y alertas» se calculan en R (`10_utils/10_alertas.R`, bloque `alertas` del JSON del motor) con `.tests_alertas()` de 16 casos (D37-9). Commit `1c217b6`.
281. [UI] El selector de nivel dice «Básica» y «Media» en las tres pantallas del motor (D37-9). Commit `1c217b6`.
282. [Infra] Batería del motor con M14 a M16 (tabla y tarjetas iguales a R en 1.221 combinaciones, textos del resumen, ruta del nombre y CSV) y M4 sobre `#alertas`; pasa de 13 a 16 pruebas. Commit `1c217b6`.
283. [DOC] Decisión D37-9 y README al día. Commit `d5f2ad9`.
284. [REPO] Publicación de D37-9 en GitHub Pages, verificada por md5 en la URL pública. Commit `e38dcde`.
285. [DOC] Cuatro encargos con sus logs y evaluaciones versionados, y registro de 10 errores del asistente en el traspaso v37.

**Delta del backlog:** 19 entradas nuevas (267–285). Sin cambios de taxonomía. Total acumulado: 285. Pipeline R y la interfaz se reparten la sesión: el directorio de SLEP y las reglas de alertas pasan a R, y la pestaña nueva es la mayor adición visible desde la vista de trayectorias. REPO crece con tres publicaciones verificadas por hash.

### Sesión 38 — 2026-12-29

286. [DOC] Triaje de los 87 hallazgos abiertos de las auditorías externas (27 y 30 del buzón, 30 de la rama `claude/nice-shannon-kmkdc7`) contra `main`, en `50_documentacion/activa/50_triaje_auditorias.md`: 22 confirmados, 2 en parte corregidos, 8 que requieren al titular, 41 sin casos hoy, 3 sin verificar, 6 descartables y 5 corregidos (duda 4 de v37).
287. [REPO] Hallazgos del buzón al backlog (SETTINGS §1.2.2 punto 4quater): siguen abiertos A20261119_154943-01 a -03 y -05 a -27, y A20261201_122326-01 a -03 y -05 a -30, con su estado propuesto en el triaje; A20261119_154943-04 y A20261201_122326-04 pasan a `corregido` (`237785a`).
288. [REPO] Diseño de E2, la ordenación del repositorio sin la suite (D38-4), con el censo y el inventario de versionado medidos en la sesión, y la decisión de retirar el paso 34 y su xlsx (D38-2); los CSV siguen sin signo «%» (D38-3).
289. [D] Revisión de los traspasos 2027 tras la Ley 21.859 y las postergaciones del 2026-12-21: cinco comunas con `2027-1` en el directorio meten 65 de 720 RBD en los SLEP 2027 (D38-5); la corrección queda para el repositorio común de bases.
290. [DOC] Publicación, con este cierre, del trabajo de la sesión de documentación (encargos G1 y G2 del 2026-12-22): 7 commits y cuatro archivos de revisión del expediente de G2.

**Delta del backlog:** 5 entradas nuevas (286–290). Sin cambios de taxonomía. Total acumulado: 290. Sesión sin código: documentación y gobernanza del repositorio, con una entrada de datos por un cambio normativo externo.

### Sesión 39 — 2026-12-30

291. [P] El directorio oficial de establecimientos 2025 se lee del espacio común de bases (`leer_directorio()`, `ANIO_DIRECTORIO` y `10_utils/10_leer_canonico.R`), sin el identificador de personas naturales que traía el csv; las ocho salidas del pipeline quedan iguales (D39-1). Commit `2445f27`. Resuelve el pendiente 2 de v38.
292. [DOC] Decisión D39-1, documentación técnica, manifiesto, gobernanza de datos y README al día con la lectura del directorio. Commit `ac36d32`.
293. [REPO] `directorio_oficial_ee.csv` sale de la máquina con Windows (lo borró el titular el 2026-12-30), y el hallazgo A20261119_154943-03 del buzón pasa a `corregido`. Commit `1d40f84`.
294. [P] Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor, que postergaron su traspaso, salen de sus SLEP y de la ola 2027 con un archivo común a los tres productos hermanos, sin tocar la planilla; el paso se detiene si la planilla deja de traer el valor anotado (D39-2). Commit `247abee`. Resuelve el pendiente 3 de v38.
295. [P] `ANIO_EN_CURSO` pasa a 2027 y el catálogo de SLEP llega hasta el año en curso, no hasta el siguiente (D39-3). Commit `247abee`.
296. [Infra] Batería del motor con M17, que cuida el catálogo común de los tres productos (2.992 establecimientos) y el límite en el año en curso; pasa de 16 a 17 pruebas. Se agrega `.tests_postergaciones()`, con 9 casos, y la batería de la vista corrige las postergaciones por su cuenta. Commit `247abee`.
297. [DOC] Decisiones D39-2 y D39-3, enmienda de D37-2 y documentos al día con las cinco comunas y el límite del catálogo. Commit `fb1ebdb`.
298. [REPO] Publicación conjunta de los tres productos SIMCE hermanos con el mismo catálogo de SLEP; en este repositorio, D39-2 y D39-3 en GitHub Pages, verificada por md5 en la URL pública. Commit `ce9f3d9`.
299. [DOC] Los encargos `20261229_directorio_canonico` y `20261230_postergaciones_traspaso`, con sus logs y evaluaciones versionados. Commits `3263107`, `1d40f84`, `981d4e7` y `092de4f`.
300. [DOC] Coordinación de los tres productos hermanos en un tablero común, con la respuesta de este proyecto a las doce preguntas de alineamiento; el titular deja de llevar mensajes entre sesiones.
301. [DOC] Repaso de la sesión: guía de uso y documentación técnica al día (655, 1.263 y 53 establecimientos, y el límite en 2027), decisiones con su publicación, y notas y errores de la sesión en `50_documentacion/andamios/`.

**Delta del backlog:** 11 entradas nuevas (291–301). Sin cambios de taxonomía. Total acumulado: 301. Crece Pipeline R, con tres cambios de datos de referencia (directorio, postergaciones y límite del catálogo), y Documentación, por las decisiones y el repaso. Sin cambios de interfaz.

### Sesión 40 — 2026-12-31

302. [P] El paso 35 escribe los puntajes promedio Simce por establecimiento desde 1998 (`simce_puntaje_rbd.parquet`, 387.496 filas de 37 bases) para `slep_ficha_establecimiento`; las 19 bases de 1998 a 2013 se leen de su carpeta de datos, comprobadas con md5, hasta que estén en el espacio común (D40-1). Commit `e2420b7`.
303. [UI] La lista de excluidos dice que el significado de las marcas de 2015 no está publicado, en vez de usar la tabla de 2025, que los datos contradicen (D40-3). Commit `f6a69a6`.
304. [P] Los estándares de 2013 entran al motor y a la vista, con 15.567 resultados y el referente municipal anclado en 2014; ninguna cifra desde 2014 cambia con todos los establecimientos (D40-2). Commit `dab4f55`.
305. [DOC] Encargo `20261230_puntajes_y_2013` con su log y su evaluación, decisiones D40-1 a D40-3 y documentos al día. Commits `129a49b`, `0dedf2e`, `2c0a9f6` y `85d7868`.
306. [P] El motor suma numeradores enteros y redondea una sola vez, como la vista (D40-4, vigente en parte). Commit `91a3469`.
307. [D] Auditoría de las cifras publicadas contra la página de la Agencia: 50 establecimientos y 640 resultados; los rótulos sin decimal se corrían un punto y Elemental quedaba a 0,1 del oficial en 158 resultados.
308. [UI] Todo porcentaje por estándar se muestra con un decimal y cada nivel sale del número de estudiantes; la línea histórica dibuja más angosto el tramo de 2019 a 2021 (D40-5). Los tres niveles coinciden con la Agencia en 640 de 640. Commit `f41b876`.
309. [D] Las marcas de 2014 son las que muestra la Agencia: 309 resultados recuperan su simbología (D40-6). Corrige la entrada 274, cuya premisa era falsa. Commit `f41b876`.
310. [D] Las marcas de 2018 en 2° medio, que la base no trae, se leyeron una por una en lo que publica la Agencia: 246 resultados, 120 con «*» (D40-7). Commit `fb48a47`.
311. [Infra] Baterías con las pruebas nuevas: el motor pasa de 17 a 23 (M18 a M23: marcas de 2015, 2014 y 2018, redondeo, cifras de cada establecimiento y rótulos) y la vista, de 36 a 38 (D15 y D16). Commits `f6a69a6`, `dab4f55`, `91a3469`, `f41b876` y `fb48a47`.
312. [DOC] Decisiones D40-4 a D40-7, documentación técnica, guía de uso, glosas, manifiesto y README al día. Commits `acc94da`, `51aa6cd` y `19208f1`.
313. [REPO] El archivo de marcas de 2018 entra a los datos versionados autorizados, con su excepción en `.gitignore` y su sección en el manifiesto. Commit `fb48a47`.
314. [REPO] Cuatro publicaciones en GitHub Pages, cada una con la revisión del titular y las páginas servidas iguales a `docs/`. Commits `3be993d`, `4850f37`, `9925b1e` y `12ddc12`.
315. [DOC] Repasos de la sesión: el motor y la vista coinciden en las 1.800 combinaciones de Servicio Local, una comuna sumada desde la ficha da lo que muestra el motor, y pendientes y errores en `50_documentacion/andamios/`.

**Delta del backlog:** 14 entradas nuevas (302–315). Sin cambios de taxonomía. Total acumulado: 315. Crece Datos, por la auditoría contra la fuente oficial y las marcas de dos años que el motor no mostraba. Pipeline R suma un producto nuevo y un año a la serie. Infra acompaña cada corrección con una prueba que la cuida.
