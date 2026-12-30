# Triaje de las auditorías externas de slep_simce_adecuado

Sesión 38, 2026-12-18. Contrasta con `main` en `0aaabd0` los 87 hallazgos abiertos de tres auditorías: los 27 de `auditorias_externas/202611/20261119_154943_auditoria.md`, los 30 de `auditorias_externas/202612/20261201_122326_auditoria.md` (el buzón) y los 30 de `auditorias/AUDIT_FINDINGS.csv` de la rama remota `claude/nice-shannon-kmkdc7` (`f619808`, 2026-10-02; duda 4 del traspaso v37).

**Método.** Lectura del código de `main` por el puente, conteos sobre los intermedios de `40_salidas/intermedios/` del último build de la estación (2026-12-18) y lectura de los 18 xlsx de `20_insumos/simce/`. No se corrió el pipeline ni las baterías. Un hallazgo «sin casos hoy» es un defecto del código que los datos actuales no activan (conteo 0). Este archivo propone estados: los del buzón cambian solo cuando se corrige o se descarta cada hallazgo, con su commit o su razón (SETTINGS §1.2.2 punto 4quater).

## Resumen por estado

| Estado propuesto | Hallazgos |
|---|---|
| Abierto, confirmado hoy | 21 |
| Abierto, en parte corregido | 3 |
| Requiere decisión del titular | 8 |
| Abierto, sin casos hoy | 39 |
| Sin verificar | 3 |
| Descartable | 6 |
| Corregido | 7 |
| **Total** | **87** |

## Resumen por grupo

| Grupo | Tema | Hallazgos | Confirmados o parciales | Requieren al titular |
|---|---|---|---|---|
| A | Corregidos en main | 5 | 0 | 0 |
| B | Riesgo aceptado y documentado | 1 | 0 | 0 |
| C | Histórico de Costa Central (paso 34, fuera de 00_build.R) | 9 | 4 | 9 |
| D | Integridad de lo incrustado y carga por red | 8 | 8 | 0 |
| E | Datos anómalos en lectura y agregación (decisión D1 del auditor) | 17 | 1 | 6 |
| F | Dependencia administrativa por año (decisión D2 del auditor) | 4 | 0 | 3 |
| G | Fecha del HTML y reproducibilidad (decisión D4 del auditor) | 3 | 0 | 3 |
| H | Robustez de utilidades, sin casos hoy | 19 | 0 | 0 |
| I | Baterías de verificación | 5 | 2 | 0 |
| J | Interfaz del motor y de la vista | 4 | 1 | 2 |
| K | Gobernanza, documentación y herramientas | 12 | 8 | 0 |

## Detalle

### A. Corregidos en main

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-04 | Buzón | Corregido | stopifnot de anio_traspaso no numérico (30 L300), commit 237785a (D37-1). | No |
| A20261201_122326-04 | Buzón | Corregido | Igual que A20261119_154943-04; el listado que citaba salió del repositorio. | No |
| AUD-008 | Rama | Corregido | marca_presente() con trimws (10_utils.R L44 a L46) y la marca ya no filtra filas, commit 9d190b0 (D36-1). | No |
| AUD-010 | Rama | Corregido | fila_con_resultado() exige los tres niveles (10_utils.R L34 a L37), commit 9d190b0 (D36-1). | No |
| AUD-026 | Rama | Corregido | La marca de 2014 es marca_eda_* (31 L254), commit 06e0378 (D37-7). | No |

### B. Riesgo aceptado y documentado

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| AUD-001 | Rama | Descartable | Riesgo aceptado y documentado en gobernanza_datos.md §8.1 (MRUN en el historial). | No |

### C. Histórico de Costa Central (paso 34, fuera de 00_build.R)

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-14 | Buzón | Abierto, confirmado hoy | 34 no aplica la regla de filas D36-1: 45 de 1.148 filas fuera de la suma 99 a 101, todas con menos de 10 evaluados. | Sí |
| AUD-013 | Rama | Abierto, confirmado hoy | Igual que A20261119_154943-14: 4 de 36 cifras cambian, hasta 2,25 puntos (4° básico Lectura 2023). | Sí |
| A20261119_154943-15 | Buzón | Abierto, confirmado hoy | pct_adecuado se escribe como fracción con 2 decimales (34 L116). | Sí |
| A20261201_122326-16 | Buzón | Abierto, confirmado hoy | Igual que A20261119_154943-15 (formato 0% en la hoja, L137). | Sí |
| A20261119_154943-25 | Buzón | Abierto, sin casos hoy | Subconjunto con índice lógico que puede traer NA (34 L62 a L65); 0 cod_depe2 NA. | Sí |
| A20261201_122326-25 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-25. | Sí |
| A20261201_122326-26 | Buzón | Abierto, sin casos hoy | Denominador cero da NaN y una alerta de rango espuria (34 L99 a L107). | Sí |
| A20261119_154943-26 | Buzón | Abierto, sin casos hoy | 2:(n_filas + 1) aplica el estilo al encabezado si una hoja queda vacía (34 L144). | Sí |
| A20261201_122326-27 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-26. | Sí |

### D. Integridad de lo incrustado y carga por red

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-12 | Buzón | Abierto, confirmado hoy | d3.min.js se incrusta sin sha384 (33 L449; VENDOR_JS solo trae react, reactdom y babel). | No |
| A20261119_154943-13 | Buzón | Abierto, confirmado hoy | pako.min.js se incrusta sin sha384 (33 L450). | No |
| A20261201_122326-14 | Buzón | Abierto, confirmado hoy | Igual que A20261119_154943-12. | No |
| A20261201_122326-15 | Buzón | Abierto, confirmado hoy | Igual que A20261119_154943-13. | No |
| AUD-006 | Rama | Abierto, confirmado hoy | Igual que A20261119_154943-12 y -13. | No |
| AUD-005 | Rama | Abierto, confirmado hoy | PATRONES_RED de M1 solo reconoce src y url( (33_verificar_motor.R L86); no href, fetch ni import. | No |
| A20261119_154943-19 | Buzón | Abierto, confirmado hoy | PATRON_RED de la vista (36_generar_trayectorias.R L71) no reconoce comillas simples, URL sin esquema ni url(http; la batería 33 sí. | No |
| A20261201_122326-19 | Buzón | Abierto, confirmado hoy | Igual que A20261119_154943-19, más @import. | No |

### E. Datos anómalos en lectura y agregación (decisión D1 del auditor)

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-03 | Buzón | Corregido | El paso 30 se detiene si el directorio no es del año ANIO_DATOS_VIGENTE (D39-1, encargo 20261229_directorio_canonico). | No |
| AUD-024 | Rama | Abierto, en parte corregido | El año ya se compara, como en A20261119_154943-03; sigue el dominio de cod_depe sin validar. | No |
| A20261201_122326-03 | Buzón | Abierto, sin casos hoy | distinct() sobre cuatro columnas (30 L230); comunas_chile.parquet: 345 filas, 0 códigos repetidos. | No |
| A20261201_122326-05 | Buzón | Abierto, sin casos hoy | left_join sin control de multiplicidad (30 L369); sleps_chile.parquet: 0 RBD en más de un SLEP. | No |
| A20261119_154943-05 | Buzón | Abierto, sin casos hoy | read_excel() sin col_types (31 L294); en los 18 xlsx, 0 columnas marca con texto después de una ventana de 1.000 filas solo numérica (lectura de los xlsx, sesión 38). | No |
| A20261119_154943-06 | Buzón | Abierto, sin casos hoy | A3 deja NA los RBD sin coincidencia (31 L350 a L360); simce_rbd.parquet: 0 cod_com_rbd NA. | No |
| A20261201_122326-06 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-06. | No |
| A20261119_154943-07 | Buzón | Abierto, sin casos hoy | El cotejo del año interno solo advierte y se omite con más de un año (31 L384 a L390). | No |
| A20261201_122326-08 | Buzón | Abierto, sin casos hoy | cod_grupo fuera de rango solo advierte (31 L468 a L482); valores medidos: 1 a 5 y NA. | Sí |
| A20261201_122326-09 | Buzón | Abierto, sin casos hoy | Duplicados (anio, nivel, rbd) solo advierten (31 L487 a L489); 0 duplicados de (anio, nivel, prueba, rbd). | Sí |
| AUD-009 | Rama | Abierto, sin casos hoy | Validaciones de 31 y 32 como warning() y sin validación de rango; grupo D1 del auditor. | Sí |
| A20261201_122326-10 | Buzón | Abierto, sin casos hoy | Agregación sin filtrar NA en cod_depe2 y cod_com_rbd (32 L105); 0 NA en los dos. | Sí |
| A20261119_154943-09 | Buzón | Abierto, sin casos hoy | Duplicados en la llave de agregación solo advierten (32 L151 a L160). | Sí |
| A20261201_122326-21 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-09. | Sí |
| A20261201_122326-11 | Buzón | Abierto, sin casos hoy | left_join con comunas_chile sin validar unicidad (32 L119); 0 códigos repetidos. | No |
| A20261119_154943-22 | Buzón | Abierto, sin casos hoy | Filas con cod_com_rbd NA se escriben igual (32 L143 a L147); simce_comunal.parquet: 0 NA. | No |
| A20261119_154943-21 | Buzón | Abierto, sin casos hoy | ive_2026 no numérico pasa a NA sin aviso (30 L128). | No |

### F. Dependencia administrativa por año (decisión D2 del auditor)

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-08 | Buzón | Requiere decisión del titular | cod_depe2 del directorio 2025 para todos los años (31 L407); grupo D2 del auditor. | Sí |
| A20261201_122326-07 | Buzón | Requiere decisión del titular | Igual que A20261119_154943-08. | Sí |
| AUD-007 | Rama | Requiere decisión del titular | Referente reescrito hacia atrás cuando llegue un directorio posterior al traspaso; misma regla de D2. | Sí |
| AUD-029 | Rama | Descartable | El auditor lo verificó conforme a lo declarado (dependencia vigente en toda la serie, README). | No |

### G. Fecha del HTML y reproducibilidad (decisión D4 del auditor)

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-10 | Buzón | Requiere decisión del titular | fecha_generacion = Sys.Date() (33 L205); grupo D4 del auditor. | Sí |
| A20261201_122326-30 | Buzón | Requiere decisión del titular | Igual que A20261119_154943-10. | Sí |
| AUD-017 | Rama | Requiere decisión del titular | Igual que A20261119_154943-10, más los empates de redondeo entre entornos. | Sí |

### H. Robustez de utilidades, sin casos hoy

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-01 | Buzón | Abierto, sin casos hoy | Tildes literales en MOTIVOS_SIMBOLOGIA (L55, L57 a L59) contra el comentario de L61; sin efecto con la guarda de locale. | No |
| A20261201_122326-01 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-01 (L59). | No |
| A20261119_154943-02 | Buzón | Abierto, sin casos hoy | enumerar_anios() sin unique() (10_html.R L94); ANIOS_SIN_SIMCE = 2019, 2020, 2021, sin duplicados ni NA. | No |
| A20261201_122326-02 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-02. | No |
| A20261201_122326-29 | Buzón | Abierto, sin casos hoy | tramo_anios() con vector vacío falla con error poco claro; hoy recibe 3 años. | No |
| A20261119_154943-23 | Buzón | Descartable | na.rm asimétrico en el resumen que 32 imprime en consola (L214 a L215); no escribe salida. | No |
| A20261201_122326-22 | Buzón | Descartable | Igual que A20261119_154943-23. | No |
| A20261119_154943-11 | Buzón | Abierto, sin casos hoy | Tablas por establecimiento no excluyen cod_grupo NA (33); las 2.330 filas con cod_grupo NA no tienen resultado y fila_con_resultado() las excluye. | No |
| A20261201_122326-12 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-11. | No |
| AUD-019 | Rama | Abierto, sin casos hoy | Igual que A20261119_154943-11 (dos universos del GSE combinado, 0 filas afectadas). | No |
| A20261201_122326-13 | Buzón | Abierto, sin casos hoy | auto_unbox convierte un vector de largo 1 en escalar (33 L413); anios_preliminar va con I(), anios_sin_simce no. | No |
| A20261119_154943-16 | Buzón | Abierto, sin casos hoy | first() de nombre y año sin verificar unicidad (36 L540 a L541); 45 SLEP, 0 con más de un nombre o año. | No |
| A20261119_154943-17 | Buzón | Abierto, sin casos hoy | cambios_anuales() compara con el año medido anterior aunque falte uno en la serie de la unidad (36 L680). | No |
| A20261119_154943-18 | Buzón | Abierto, sin casos hoy | pct_simb sin protección ante denominador cero (36 L728). | No |
| A20261201_122326-17 | Buzón | Abierto, sin casos hoy | Un NA en simbologia vuelve NA la nota; simce_rbd.parquet: 0 NA en simbologia. | No |
| A20261201_122326-18 | Buzón | Abierto, sin casos hoy | Una correlación NA se escribe como texto NA en el HTML (36 L803). | No |
| A20261119_154943-27 | Buzón | Abierto, sin casos hoy | Conexión y temporal sin limpieza ante error de escritura (36_generar_trayectorias.R L162 a L166). | No |
| A20261201_122326-28 | Buzón | Abierto, sin casos hoy | Igual que A20261119_154943-27. | No |
| AUD-016 | Rama | Abierto, sin casos hoy | La vista no lee la condición preliminar (0 menciones de prelim en sus tres archivos); hoy no hay años preliminares. | No |

### I. Baterías de verificación

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261201_122326-23 | Buzón | Abierto, sin casos hoy | URL file:// con ruta de Windows sin barras normalizadas (33_verificar_motor.R L239); las baterías pasan en la estación Windows. | No |
| A20261201_122326-24 | Buzón | Abierto, sin casos hoy | El control de M3 usa ANIOS_SIN_SIMCE[1] y falla si queda vacío. | No |
| A20261119_154943-24 | Buzón | Abierto, confirmado hoy | m9_ctl_detecta (33_verificar_motor.R L757) coteja la cifra real con el otro esperado: pasa por construcción y no planta un defecto. | No |
| AUD-003 | Rama | Abierto, en parte corregido | M9, M12 y M14 ya cotejan cifras (16 pruebas); queda medir si detectan las mutaciones ADV01, ADV02, ADV07, ADV08 y ADV10. | No |
| AUD-004 | Rama | Sin verificar | Batería de la vista sin cotejo XLSX contra simce_rbd; D14 y siguientes no se revisaron en este triaje. | No |

### J. Interfaz del motor y de la vista

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| AUD-011 | Rama | Requiere decisión del titular | La advertencia de no atribución al SLEP no está visible por defecto en el motor ni en la vista. | Sí |
| AUD-014 | Rama | Abierto, confirmado hoy | exportarCSV recorre los 5 GSE y generateSeriesByEstab ignora el GSE: 5 series iguales para un establecimiento (plantilla L1758 y L3483). | No |
| AUD-015 | Rama | Sin verificar | El tooltip lee dataset con valores interpolados (vista L703 a L708, L727); requiere probarlo en el navegador. | No |
| AUD-028 | Rama | Requiere decisión del titular | El pie arma el correo nominativo del titular (plantilla L6086). | Sí |

### K. Gobernanza, documentación y herramientas

| Hallazgo | Fuente | Estado propuesto | Evidencia en main | Requiere al titular |
|---|---|---|---|---|
| A20261119_154943-20 | Buzón | Abierto, confirmado hoy | 10_utils/10_validar_portabilidad.R distinto de plantillas/10_validar_portabilidad.R del kit. | No |
| A20261201_122326-20 | Buzón | Abierto, confirmado hoy | Igual que A20261119_154943-20. | No |
| AUD-020 | Rama | Abierto, confirmado hoy | El validador no escanea HTML ni JS y su detalle confunde; misma copia del kit. | No |
| AUD-002 | Rama | Corregido | El manifiesto registra la fuente, el corte y los md5 del directorio oficial, que desde D39-1 se lee de `_canonico` (encargo 20261229_directorio_canonico). | No |
| AUD-012 | Rama | Abierto, en parte corregido | ANIO_DATOS_MAX del motor ya sale de los datos (plantilla L1966); siguen ANIO_DATOS_VIGENTE, ANIO_DIRECTORIO y ANIO_EN_CURSO como constantes a editar cada año. | No |
| AUD-018 | Rama | Sin verificar | Diferencias de regla entre motor y vista no declaradas en README; no se revisaron en este triaje. | No |
| AUD-021 | Rama | Descartable | Informacional: renv necesita red en el primer arranque; no es un defecto del producto. | No |
| AUD-022 | Rama | Abierto, confirmado hoy | Publicación manual sin control automático de baterías ni hashes (deuda declarada D35-21). | No |
| AUD-023 | Rama | Abierto, confirmado hoy | referencia_glosas_simce.md L106 a L110 sigue diciendo que 2025 es preliminar; NOTICE sin Babel (0 menciones). | No |
| AUD-025 | Rama | Abierto, confirmado hoy | Rama A1 de 31 (L300 a L302) sin efecto: 0 columnas _2m_ en simce4b2018_rbd_final.xlsx. | No |
| AUD-027 | Rama | Abierto, confirmado hoy | slep_cc_establecimientos.parquet sin consumidor fuera de 30_construir_auxiliares.R. | No |
| AUD-030 | Rama | Descartable | La poda de snapshots del escáner es su diseño (00_escanear_proyecto.R L44 a L47). | No |

## Notas

- Las rutas abreviadas son de `30_procesamiento/`: «30» es `30_construir_auxiliares.R`, «31» `31_leer_normalizar.R`, «32» `32_agregar_comunal.R`, «33» `33_generar_html.R`, «34» `34_historico_pct_adecuado_costa_central.R` y «36» `36_funciones_trayectorias.R`; «plantilla» es `33_motor_template.html` y «vista» `36_trayectorias_template.html`.
- Grupo C, medición: con la regla de filas D36-1 aplicada al universo del paso 34 (Costa Central, dependencia 5), cambian 4 de 36 cifras: 4° básico 2023 Lectura 2,25 y Matemática 0,76 puntos, y 2024 Lectura 1,96 y Matemática 0,73 puntos (recuento de la sesión 38 sobre `simce_rbd.parquet`). La salida del paso 34 está versionada (`40_salidas/historico_pct_adecuado_costa_central.xlsx`) aunque `40_salidas/` está ignorada y no figura en `50_datos_versionados_autorizados.md`. La pantalla «Panorama territorial» del motor ya muestra esa serie (todos los GSE, `generateSeriesGseCombinado`) con la regla vigente.
- La rama no se borra sin la decisión del titular (instrucción heredada de v37 §12).
