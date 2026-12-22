# Inventario de fuentes de slep_simce_adecuado

Commit base `0aaabd0`; inventario del 2026-12-22. Clasifica todo lo versionado en ese commit según la pauta técnica, §2; no incluye este expediente.

## Árbol medido

- Commit base: `0aaabd0`, del 2026-12-18 (`git log -1` sobre el commit).
- universo: versionados 333, registros 15, ids_registrados 49, registros_sin_id 4, ids_citados 123 (`50_sonda_g1.R universo`, H8).
- carpetas: 10_utils/ 13, 20_insumos/ 39, 30_procesamiento/ 12, 40_salidas/ 2, 50_documentacion/ 252, docs/ 2, renv/ 3, raiz 10 (`50_sonda_g1.R universo`, H8).
- El árbol del escáner (`50_documentacion/estructura/estructura_actual.md`) es anterior al commit base: se generó el 2026-12-18 a las 15:06:08 (su encabezado), y el commit base es del mismo día a las 15:20:25 (`git log`). Declara 341 archivos porque recorre la carpeta de trabajo, no solo lo versionado.

## Inventario

| ruta | archivos | nivel | vigencia | que_es |
|---|---|---|---|---|
| `.Renviron.example` | 1 | 1 | vigente | Plantilla de la variable de entorno que fija la locale UTF-8; declara que no hay raíz de datos externa |
| `.Rprofile` | 1 | no_fuente | vigente (configuración) | Activa renv al abrir R en el proyecto |
| `.gitignore` | 1 | no_fuente | vigente (configuración) | Bloque común de la cartera y bloque local de exclusiones |
| `00_build.R` | 1 | 1 | vigente | Orquestador del pipeline: corre en orden los pasos de `30_procesamiento/` y produce las dos páginas |
| `00_escanear_proyecto.R` | 1 | 1 | vigente | Escáner de estructura; escribe las fotos fechadas y los alias `estructura_actual` |
| `LICENSE` | 1 | no_fuente | vigente (texto legal) | Texto de la licencia Apache 2.0 |
| `NOTICE` | 1 | 2 | vigente | Aviso de la licencia: cubre solo el código, no los datos ni otros materiales de terceros |
| `README.md` | 1 | 2 | vigente | Presentación del proyecto, productos finales, estructura y ejecución |
| `renv.lock` | 1 | 1 | vigente | Versión de R y de los paquetes fijados |
| `slep_simce_adecuado.Rproj` | 1 | no_fuente | vigente (configuración) | Configuración del proyecto en el editor |
| `10_utils/10_alertas.R` | 1 | 1 | vigente | Reglas de la pestaña «Avances y alertas» del motor: percentil, clasificación y resumen |
| `10_utils/10_configuracion.R` | 1 | 1 | vigente | Punto de arranque común: guarda de locale, acceso a insumos y constantes de la serie, de la regla de inclusión y de la simbología |
| `10_utils/10_html.R` | 1 | 1 | vigente | Utilidades comunes de los generadores de HTML: marcadores, encabezado y menú del sitio, tipografía |
| `10_utils/10_locale.R` | 1 | 1 | vigente (copia idéntica del kit de la cartera) | Guarda de locale UTF-8 |
| `10_utils/10_utils.R` | 1 | 1 | vigente | Regla única de filas con resultado y agregación ponderada por evaluados |
| `10_utils/10_validar_portabilidad.R` | 1 | 1 | vigente (copia idéntica del kit de la cartera) | Verificador de portabilidad entre sistemas operativos |
| `10_utils/babel.min.js` | 1 | no_fuente | biblioteca | Babel, que transpila la aplicación del motor durante el build |
| `10_utils/d3.min.js` | 1 | no_fuente | biblioteca | D3, incrustada en las páginas |
| `10_utils/pako.min.js` | 1 | no_fuente | biblioteca | pako, que descomprime los datos en el navegador |
| `10_utils/react-dom.production.min.js` | 1 | no_fuente | biblioteca | ReactDOM, incrustada en el motor |
| `10_utils/react.production.min.js` | 1 | no_fuente | biblioteca | React, incrustada en el motor |
| `10_utils/fuentes/` | 2 | no_fuente | biblioteca | Tipografía gobCL, en dos pesos |
| `20_insumos/auxiliares/` | 10 | no_fuente | dato | Directorio de Servicios Locales por comuna, caracterización de establecimientos, territorios, olas anteriores y glosas (`manifiesto_insumos.md` los describe) |
| `20_insumos/auxiliares/prototipo_design/` | 9 | no_fuente | historia (prototipo de diseño, clasificado por su ruta) | Prototipo de la interfaz del motor |
| `20_insumos/simce/2m/` | 10 | no_fuente | dato | Bases públicas por establecimiento de 2° medio, con su marcador de carpeta |
| `20_insumos/simce/4b/` | 10 | no_fuente | dato | Bases públicas por establecimiento de 4° básico, con su marcador de carpeta |
| `30_procesamiento/30_construir_auxiliares.R` | 1 | 1 | vigente | Construye los catálogos auxiliares desde los insumos: establecimientos, comunas y Servicios Locales |
| `30_procesamiento/31_leer_normalizar.R` | 1 | 1 | vigente | Lee las bases Simce y emite la tabla única por establecimiento, prueba, año y nivel |
| `30_procesamiento/32_agregar_comunal.R` | 1 | 1 | vigente | Agrega por comuna, grupo socioeconómico, dependencia, prueba, nivel y año |
| `30_procesamiento/33_generar_html.R` | 1 | 1 | vigente | Construye la página del motor de comparación |
| `30_procesamiento/33_verificar_motor.R` | 1 | 1 | vigente | Batería de verificación del motor, con control positivo por prueba |
| `30_procesamiento/34_historico_pct_adecuado_costa_central.R` | 1 | 1 | vigente (fuera del orquestador) | Histórico del porcentaje en nivel Adecuado de un universo de cuatro comunas |
| `30_procesamiento/36_funciones_trayectorias.R` | 1 | 1 | vigente | Funciones y constantes de la vista de trayectorias |
| `30_procesamiento/36_generar_trayectorias.R` | 1 | 1 | vigente | Construye la página de trayectorias de los Servicios Locales |
| `30_procesamiento/36_verificar_trayectorias.R` | 1 | 1 | vigente | Batería de verificación de la vista de trayectorias |
| `30_procesamiento/33_fragmento_sitio.html` | 1 | 1 | vigente | Encabezado y menú del sitio, fuente única para las dos páginas |
| `30_procesamiento/33_motor_template.html` | 1 | 1 | vigente | Plantilla del motor: interfaz, textos y lógica de cliente |
| `30_procesamiento/36_trayectorias_template.html` | 1 | 1 | vigente | Plantilla de la vista de trayectorias |
| `40_salidas/` | 2 | no_fuente | generado | Histórico en planilla que produce el paso 34 y marcador de la carpeta de intermedios |
| `docs/index.html` | 1 | no_fuente | generado (copia publicada) | Página publicada del motor de comparación |
| `docs/trayectorias.html` | 1 | no_fuente | generado (copia publicada) | Página publicada de la vista de trayectorias |
| `renv/` | 3 | no_fuente | biblioteca (activador de renv y su configuración) | Archivos de renv que acompañan a `renv.lock` |
| `50_documentacion/activa/.gitkeep` | 1 | no_fuente | vigente (marcador de carpeta) | Archivo vacío |
| `50_documentacion/activa/50_datos_versionados_autorizados.md` | 1 | 2 | vigente | Lista de datos cuyo versionado está autorizado, y lo que la lista no autoriza |
| `50_documentacion/activa/50_diseno_ramas_deteccion.md` | 1 | 2 | vigente (trata de cómo se redactan encargos, no del producto) | Reglas para diseñar detenciones y verificadores en encargos autónomos |
| `50_documentacion/activa/50_excepciones_estructura.md` | 1 | 2 | vigente | Desvíos declarados de la estructura canónica, con su motivo |
| `50_documentacion/activa/50_locale_utf8.md` | 1 | 2 | vigente (constancia; su sección 5 actualiza a las anteriores) | Estado de la guarda de locale y su instalación en la sesión 34 |
| `50_documentacion/activa/50_ordenacion_repositorio.md` | 1 | 2 | vigente (constancia fechada: describe el 2026-08-27, no la estructura de hoy) | Ordenación estructural de la sesión 28 |
| `50_documentacion/activa/50_revision_safari_trayectorias.md` | 1 | 2 | vigente (constancia fechada: una versión anterior de la vista) | Revisión de la vista en Safari sin red, aprobada el 2026-09-24 |
| `50_documentacion/activa/ESTADO.md` | 1 | 2 | vigente | Estado del proyecto, próximo paso y bloqueantes |
| `50_documentacion/activa/POLITICA_PROYECTO.md` | 1 | no_fuente | copia de norma | Norma de proyectos de la cartera |
| `50_documentacion/activa/SETTINGS_Y_PROMPTS_OPERACIONALES.md` | 1 | no_fuente | copia de norma | Norma operativa de la cartera |
| `50_documentacion/activa/backlog_acumulativo.md` | 1 | 2 | vigente | Objetivo, tabla de sesiones y detalle cronológico de cambios (el detalle se usa como historia, pauta técnica §2) |
| `50_documentacion/activa/gobernanza_datos.md` | 1 | 2 | vigente | Régimen de datos del proyecto |
| `50_documentacion/activa/informe_auditoria_prelanzamiento.md` | 1 | 4 | historia (hallazgos corregidos en la sesión 13; el filtro de filas que instaló ya no rige, D36-1) | Auditoría previa al lanzamiento del motor |
| `50_documentacion/activa/manifiesto_insumos.md` | 1 | 2 | vigente | Convención de nombres, archivos esperados, años ausentes y catálogos auxiliares |
| `50_documentacion/activa/publicacion_github_pages.md` | 1 | 2 | vigente | Qué se publica, dónde y con qué procedimiento |
| `50_documentacion/activa/referencia_glosas_simce.md` | 1 | 2 | vigente (con una regla reemplazada: la opción a de A2, por D36-1) | Variables por año y nivel, reglas de negocio y anomalías de las bases |
| `50_documentacion/activa/resena_slep_simce_adecuado.md` | 1 | 2 | vigente (espejo; declara su fuente canónica fuera del repositorio) | Reseña del producto para el portafolio del Área |
| `50_documentacion/activa/decisiones/20260611_decision_color_por_nivel.md` | 1 | 2 | vigente | Color fijo por nivel de logro en el motor |
| `50_documentacion/activa/decisiones/20260611_decision_licencia_apache.md` | 1 | 2 | vigente | Licencia Apache 2.0 para el código |
| `50_documentacion/activa/decisiones/20260611_decision_nombres_establecimientos.md` | 1 | 2 | vigente | El motor público mantiene los nombres de establecimiento |
| `50_documentacion/activa/decisiones/20260611_decision_repo_publico.md` | 1 | 2 | vigente | El repositorio se mantiene público |
| `50_documentacion/activa/decisiones/20260620_decision_celda_unico_establecimiento.md` | 1 | 2 | vigente | Las celdas con un único establecimiento no se suprimen |
| `50_documentacion/activa/decisiones/20260622_decision_cumplimiento_ley_21719.md` | 1 | 2 | vigente | El directorio oficial crudo deja de versionarse (Ley 21.719) |
| `50_documentacion/activa/decisiones/20260923_decision_transpilacion_en_build.md` | 1 | 2 | vigente | La aplicación del motor se transpila durante el build |
| `50_documentacion/activa/decisiones/20260924_decision_datos_vista_trayectorias.md` | 1 | 2 | vigente (con decisiones ampliadas después) | Universo y redondeo de la vista de trayectorias |
| `50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md` | 1 | 2 | vigente (con enmiendas) | Referente y cohortes futuras de la vista |
| `50_documentacion/activa/decisiones/20260924_decision_regla_filas_y_publicacion_trayectorias.md` | 1 | 2 | vigente (con decisiones reemplazadas después) | Regla de filas, publicación e identidad visual de la vista |
| `50_documentacion/activa/decisiones/20260925_decision_cierre_pendientes_v34.md` | 1 | 2 | vigente (con enmiendas) | Cierre de los pendientes de v34 |
| `50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md` | 1 | 2 | vigente | Inclusión de todos los resultados publicados y simbología adicional |
| `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md` | 1 | 2 | vigente | Directorio de Servicios Locales por comuna y olas de la vista |
| `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md` | 1 | 2 | vigente | Marca de simbología de 2014 y textos del motor |
| `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md` | 1 | 2 | vigente | Pestaña «Avances y alertas» del motor |
| `50_documentacion/andamios/` | 7 | 4 | historia | Plan, brief, instrucción, contexto y maqueta congelada de la vista de trayectorias, con su primera batería y una planilla de filas anómalas |
| `50_documentacion/andamios/logs/` | 8 | 4 | historia | Registros de errores de las sesiones 30 a 35, log de cierres y una reanudación |
| `50_documentacion/auditorias_externas/202611/` | 1 | 3 | vigente (sobre `ba3262c`, anterior a la sesión 37; el repositorio no registra su triaje) | Auditoría externa del 2026-11-19, 27 hallazgos según su encabezado |
| `50_documentacion/auditorias_externas/202612/` | 1 | 3 | vigente (sobre `ba3262c`, anterior a la sesión 37; el repositorio no registra su triaje) | Auditoría externa del 2026-12-01, 30 hallazgos según su encabezado |
| `50_documentacion/encargos/50_indice_encargos.md` | 1 | 4 | generado | Índice de expedientes de encargo, puerta de entrada a la historia |
| `50_documentacion/encargos/202611/20261109_documentacion_s36/` | 7 | 4 | historia | Encargo de documentación de la sesión 36 |
| `50_documentacion/encargos/202611/20261109_inclusion_resultados_simbologia/` | 7 | 4 | historia | Encargo que aplicó D36-1 |
| `50_documentacion/encargos/202611/20261109_mapa_hashes/` | 4 | 4 | historia | Mapa de commits tras las reescrituras del historial |
| `50_documentacion/encargos/202611/20261109_ordenacion_estructura/` | 4 | 4 | historia | Excepciones de la raíz y marcadores de carpeta |
| `50_documentacion/encargos/202611/20261111_modal_simbologia_sin_directorio/` | 6 | 4 | historia | Ubicación de cada resultado en el modal de simbología |
| `50_documentacion/encargos/202611/20261111_pie_y_publicacion/` | 3 | 4 | historia | Pie del modal y publicación, primera emisión |
| `50_documentacion/encargos/202611/20261111_pie_y_publicacion_reemision/` | 3 | 4 | historia | Pie del modal y publicación, reemisión |
| `50_documentacion/encargos/202612/20261216_olas_directorio/` | 11 | 4 | historia | Encargo que aplicó D37-5 y D37-6 |
| `50_documentacion/encargos/202612/20261216_slep_2027_filtro/` | 10 | 4 | historia | Encargo que aplicó D37-1 a D37-4 |
| `50_documentacion/encargos/202612/20261218_avances_y_alertas/` | 10 | 4 | historia | Encargo que aplicó D37-9 |
| `50_documentacion/encargos/202612/20261218_simbologia_2014/` | 11 | 4 | historia | Encargo que aplicó D37-7 y D37-8 |
| `50_documentacion/encargos/historico/50_migracion_rutas.md` | 1 | 4 | historia | Puente entre las rutas antiguas de los encargos y las actuales |
| `50_documentacion/encargos/historico/202606/` | 7 | 4 | historia | Encargos y logs de junio de 2026 |
| `50_documentacion/encargos/historico/202607/` | 2 | 4 | historia | Encargo y log de julio de 2026 |
| `50_documentacion/encargos/historico/202608/` | 19 | 4 | historia | Encargos y logs de agosto de 2026 |
| `50_documentacion/encargos/historico/202609/` | 48 | 4 | historia | Encargos y logs de septiembre de 2026 |
| `50_documentacion/estructura/` | 5 | no_fuente | generado | Fotos fechadas del escáner y alias de texto |
| `50_documentacion/estructura/estructura_actual.md` | 1 | 1 | generado (foto del 2026-12-18) | Árbol del repositorio según el escáner, fuente de la sección 4 del documento técnico |
| `50_documentacion/suite/` | 5 | no_fuente | generado | Cuatro documentos HTML de la suite anterior y su hoja de estilos |
| `50_documentacion/suite/documentar.R` | 1 | 1 | vigente (su código; su prosa es derivada y `ESTADO.md` pide regenerar la suite) | Generador de la suite de documentación, fuera del orquestador |
| `50_documentacion/traspasos/traspaso_cierre_v37.md` | 1 | 2 | vigente | Traspaso de la sesión 37, el vigente según `ESTADO.md` |
| `50_documentacion/traspasos/archivo/` | 36 | 4 | historia | Traspasos v01 a v36 |

## Fuentes de primer nivel

| fuente esperada | estado | cuál la cumple |
|---|---|---|
| Orquestador `00_run_all.R` | ausente con ese nombre | `00_build.R`; las secciones 4 y 7 del documento técnico se miden desde él |
| `README.md` | presente | `README.md` (secciones 0, 1 y 11) |
| `ESTADO.md` | presente | `50_documentacion/activa/ESTADO.md` (secciones 0 y 2) |
| Traspaso vigente | presente | `50_documentacion/traspasos/traspaso_cierre_v37.md` (secciones 2 y 13) |
| Backlog | presente | `50_documentacion/activa/backlog_acumulativo.md` (secciones 0, 1 y 2) |
| Registros de decisión | presente | 15 archivos en `50_documentacion/activa/decisiones/` (secciones 2, 3, 9 y 14) |
| Escáner | presente | `50_documentacion/estructura/estructura_actual.md` (sección 4), anterior al commit base |
| `gobernanza_datos.md` | presente | `50_documentacion/activa/gobernanza_datos.md` (sección 3) |
| `CLAUDE.md` del proyecto | ausente en lo versionado | ninguno: la sección 3 se apoya en `gobernanza_datos.md` y en las decisiones (ver «Fuera de lo versionado») |
| `renv.lock` | presente | `renv.lock` (sección 5) |
| Manifiesto de insumos | presente | `50_documentacion/activa/manifiesto_insumos.md` (sección 6) |
| `tests/` | ausente | la sección 12 se apoya en las dos baterías, `33_verificar_motor.R` y `36_verificar_trayectorias.R`, y en los logs de auditoría |
| Registro de pendientes | ausente como archivo propio | la sección 13 se apoya en el traspaso vigente |
| Documentos previos (`documentacion_tecnica_v*`, `guia_uso_v*`) | ausentes | ninguno: esta es la primera generación (v1) |
| Reglas de documentación del proyecto | ausente | ninguna: rigen las pautas del sistema |

## Fuera de lo versionado

- `CLAUDE.md`: está en la raíz sin versionar, a propósito (D35-20); es la copia del contrato general de la cartera, no una fuente del proyecto.
- `50_documentacion/activa/50_triaje_auditorias.md`: material sin versionar de la sesión abierta del proyecto. No se leyó.

## Hallazgos

- El orquestador se llama `00_build.R` y la pauta técnica (§5, sección 7) nombra `00_run_all.R`; el desvío está declarado (`50_excepciones_estructura.md`, tabla).
- La pauta técnica (§4, sección 13) espera un registro de pendientes y el proyecto no tiene ese archivo: los pendientes viven en el traspaso vigente (`git ls-tree` sobre el commit base).
- Las dos auditorías externas revisaron el mismo commit, `ba3262c` (encabezado de cada una), del 2026-11-11 y anterior a la sesión 37: antes de usar un hallazgo como limitación hay que contrastarlo con el código.
- `publicacion_github_pages.md` y `50_revision_safari_trayectorias.md` traen rutas propias de una estación en sus instrucciones; los documentos nuevos no las copian (pauta técnica, §1, regla 9).
- La pauta no dice en qué nivel van las salidas del escáner, las plantillas HTML, los generadores de documentación ni las constancias fechadas de `activa/`: aquí el árbol vigente y las plantillas van en el nivel 1, y las constancias, en el 2 con su límite entre paréntesis.
- `informe_auditoria_prelanzamiento.md` está en `activa/`, pero describe un filtro de filas que D36-1 reemplazó: se clasifica como historia aunque la regla general de `activa/` lo daría por vigente (habilidad, §4.1, paso 1).
