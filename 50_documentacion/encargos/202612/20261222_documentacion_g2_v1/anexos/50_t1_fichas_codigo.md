# Fichas de lectura: codigo

Commit base `a0403e7`. Una ficha por documento, con la forma de la plantilla del sistema.

## `00_build.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 2fe6798670f200444dd65ae8baeee0b1
- Leído: 50 de 50 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Orquestador: corre con `source()` cinco pasos en orden: 30, 31, 32, 33 y 36 | cuerpo, después de `t0` | medido | T4, T7, T8 |
| 2 | Productos finales que declara: `40_salidas/motor_comparacion.html` y `40_salidas/trayectorias_traspasos.html` | encabezado | medido | T7, T10 |
| 3 | Antes de los pasos carga `10_configuracion.R` (guarda de locale), `10_utils.R` y `10_validar_portabilidad.R` | cuerpo, primeras líneas | medido | T7, T8 |
| 4 | Llama a `validar_portabilidad(detener_si_falla = TRUE)`: una falla crítica detiene el build antes de leer insumos, con Rscript y con `source()` interactivo (D35-13) | comentario y llamada a `validar_portabilidad()` | medido | T7, T8, T12 |
| 5 | Uso declarado: `source("00_build.R")`; no define funciones ni constantes; informa los segundos que tardó | encabezado y última línea | medido | T8, T11 |
| 6 | Los pasos 33_verificar, 34 y 36_verificar no los corre el orquestador | cuerpo, lista de `source()` | medido | T7, T12 |

- Contradicciones: ninguna
- Vacíos: no mide ni registra cuánto tarda una corrida normal

## `00_escanear_proyecto.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (encabezado, constantes, funciones que define (firma y comentario), qué lee y qué escribe)
- Huella: 082bdcb0b845c257dc80c4d4da2d3b13
- Leído: 103 de 240 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Genera una foto navegable de la estructura del repositorio (.txt y .md con sello de fecha) y mantiene los alias `estructura_actual` | encabezado, «Proposito» | medido | T4, T8 |
| 2 | Lee la raíz del proyecto (`ruta_raiz`) y escribe en `50_documentacion/estructura/` (`ruta_estructura`) | «Rutas» | medido | T8 |
| 3 | `RETENER_SNAPSHOTS` conserva las 2 fotos más recientes; `EXCLUIR_ARCHIVO` y `DIRS_EXCLUIR` dejan fuera `.git`, `renv`, `.Rproj.user` y `_archivo` | «Constantes y parametros» | medido | T8 |
| 4 | Funciones: `recolectar_rutas()`, `construir_arbol()`, `contar_extensiones()`, `escribir_atomico()` y `podar_snapshots()` | «Funciones» | medido | T8 |
| 5 | Usa los paquetes `here` y `fs`, y los instala si faltan | «Verificacion e instalacion de paquetes» | medido | T5, T8 |
| 6 | No lo corre el orquestador | `00_build.R`, lista de `source()` | medido | T8 |

- Contradicciones: su nota dice que todos los datos son públicos y se versionan dentro del repositorio («Constantes y parametros»), y D21-1 dejó sin versionar el directorio oficial crudo
- Vacíos: ninguno

## `10_utils/10_configuracion.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 2e41ac27d461029e7c19f0e9eb500ef7
- Leído: 67 de 67 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Punto de arranque común: lo carga todo proceso de R del pipeline antes de su primera lectura o escritura | encabezado | medido | T4, T8 |
| 2 | Instala la guarda de locale con `asegurar_locale_utf8("10_configuracion")` como primera acción | primera instrucción | medido | T5, T8 |
| 3 | `ruta_insumos()` resuelve `20_insumos/` dentro del repositorio: raíz unificada, sin raíz de datos externa ni variable `DATA_ROOT` | `ruta_insumos()` | medido | T4, T6, T8 |
| 4 | La serie empieza en `ANIO_INICIO` (2014) y no tiene aplicación en `ANIOS_SIN_SIMCE` (2019, 2020 y 2021); los demás años salen de los nombres de archivo | `ANIO_INICIO`, `ANIOS_SIN_SIMCE` | medido | T6, T8, G5, G8 |
| 5 | Regla de inclusión D36-1: los tres porcentajes existen y suman entre 99 y 101, con o sin marca de la Agencia | `SUMA_NIVELES_MIN`, `SUMA_NIVELES_MAX` | medido | T8, T9, G5, G6 |
| 6 | El umbral de 10 evaluados no filtra: es una aserción, y el build se detiene si una fila válida trae menos | `UMBRAL_EVALUADOS` | medido | T9, T12 |
| 7 | Motivos de la simbología adicional por código 1 a 4; un código sin motivo detiene el build | `MOTIVOS_SIMBOLOGIA` | medido | T9, T14 |
| 8 | Las bases antiguas traen el motivo como texto literal, y esta tabla lo lleva a su código | `CODIGOS_LITERALES_SIMBOLOGIA` | medido | T9 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `10_utils/10_utils.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: b19e0d0133bd54d00ff091283bdc73e1
- Leído: 322 de 322 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | `fila_con_resultado(ade, ele, ins)` devuelve TRUE si los tres porcentajes existen y su suma cae entre `SUMA_NIVELES_MIN` y `SUMA_NIVELES_MAX`: la regla única de filas del motor y de la vista | `fila_con_resultado()` | medido | T8, T9 |
| 2 | `marca_presente(marca)` devuelve TRUE si la marca de la Agencia no es NA ni vacía; con resultado, define la simbología adicional | `marca_presente()` | medido | T8, T9 |
| 3 | `afirmar_umbral_evaluados(nalu, valida, origen)` detiene con `stop()` si una fila con resultado trae menos de `UMBRAL_EVALUADOS` evaluados o no los trae | `afirmar_umbral_evaluados()` | medido | T8, T9 |
| 4 | `agregar_ponderado(df, group_vars)` suma evaluados por porcentaje sobre 100, divide por la suma de evaluados y devuelve `n_estab`, `n_evaluados`, los tres porcentajes y los subtotales con simbología adicional (`n_estab_simb`, `n_evaluados_simb`, `num_ade_simb`, `num_ele_simb`, `num_ins_simb`) | `agregar_ponderado()` | medido | T8, T9, T14, G5 |
| 5 | `.tests_agregar_ponderado()` trae nueve casos: uno y dos establecimientos, ponderación, menos de 10 evaluados que detiene (casos 4 y 6), marca que no excluye y cuenta aparte (5), grupo como dimensión (7), fila en ceros excluida (8) y resultado vacío con su esquema (9) | `.tests_agregar_ponderado()` | medido | T9, T12 |
| 6 | La prueba se corre a mano desde la consola, después de cargar `10_configuracion.R` | encabezado y comentario de las pruebas | medido | T12 |
| 7 | Usa las constantes de `10_utils/10_configuracion.R` y los paquetes `dplyr` y `tibble` con prefijo, sin `library()` | encabezado, «Convención» | medido | T5, T8 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `10_utils/10_alertas.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 028cda8aafda02596fdb9b1465c54036
- Leído: 408 de 408 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Fuente única de las reglas de la pestaña «Avances y alertas» (D37-9): el motor solo muestra lo que calculan estas funciones | encabezado | medido | T8, T9 |
| 2 | Percentil: posición del porcentaje en Adecuado entre los establecimientos del país del mismo grupo socioeconómico, año, nivel y prueba; (rango menos 0,5) dividido por n, con empates promediados | `percentil_alertas()` | medido | T8, T9, T14, G5, G6 |
| 3 | Foco de apoyo: Lectura y Matemática bajo el percentil 20 (`ALERTAS_P_FOCO` 0,20, comparación estricta) | `ALERTAS_P_FOCO`, `clasificar_alertas()` | medido | T9, G5, G6 |
| 4 | Prioridades: crítica (en foco el último año y el anterior), alta (en foco el último año y no el anterior) y seguimiento (una sola prueba bajo el percentil 20) | `clasificar_alertas()` | medido | T9, G4, G6 |
| 5 | Avances, solo sin alerta, excluyentes y en este orden: salió del foco, subió en su grupo (25 percentiles o más en las dos pruebas, `ALERTAS_SALTO`) y sobre su grupo (percentil 80 o más en las dos, `ALERTAS_P_SOBRE`) | `clasificar_alertas()` | medido | T9, G4, G6 |
| 6 | Fuera del cálculo, con su motivo: menos de 10 evaluados, sin resultado por estándar, resultado en una sola prueba, y con resultado el año anterior pero sin fila el último | `ALERTAS_MOTIVOS`, `clasificar_alertas()` | medido | T9, G5, G8 |
| 7 | Las comparaciones usan el percentil sin redondear, y el motor lo muestra truncado a entero | encabezado; `armar_alertas()` | medido | T9, T14, G5 |
| 8 | `resumir_alertas()` devuelve las cifras del resumen y de las tarjetas por territorio y niveles; nombra las 5 comunas con más casos (`ALERTAS_N_COMUNAS`) | `resumir_alertas()` | medido | T8 |
| 9 | `armar_alertas()` compone el bloque `alertas` del JSON: último año y anterior con datos, serie de 4 años (`ALERTAS_N_SERIE`), filas con avance o alerta y cifras por país, región, SLEP y comuna | `armar_alertas()` | medido | T8, T10 |
| 10 | La comuna de cada establecimiento es la de su fila más reciente | `armar_alertas()` | medido | T8 |
| 11 | `referencia_nacional()`: porcentaje de establecimientos en foco en el país, por nivel, nunca sumando niveles, con un decimal | `referencia_nacional()` | medido | T8, T14 |
| 12 | `.tests_alertas()`, 16 casos: T1 a T4 comprueban el percentil; T5 a T9 la clasificación, los excluidos y el cambio frente al año anterior; T10 a T16 el resumen por nivel y con los dos niveles | `.tests_alertas()` | medido | T9, T12 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `10_utils/10_html.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: a8528a435bca2eae1aaa92e779e5c970
- Leído: 238 de 238 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Utilidades comunes de los generadores de las dos páginas (pasos 33 y 36) | encabezado | medido | T4, T8 |
| 2 | `reemplazar_literal()` cambia la única aparición de un marcador y se detiene si no aparece exactamente una vez | `reemplazar_literal()` | medido | T8 |
| 3 | `enumerar_anios()` escribe años enumerados con «y» o «ni»; `tramo_anios()` devuelve los extremos y se detiene si no son consecutivos | `enumerar_anios()`, `tramo_anios()` | medido | T8 |
| 4 | `sustituir_anios()` escribe en las páginas el primer y el último año de los datos y los años sin Simce, y se detiene si queda un marcador sin sustituir | `sustituir_anios()` | medido | T8, T13 |
| 5 | `bloque_fragmento()` extrae el bloque CSS o HTML del fragmento del sitio | `bloque_fragmento()` | medido | T8 |
| 6 | `css_fuentes_gobcl()` incrusta en base64 las dos fuentes gobCL como familia `gobCL-sitio` y se detiene si falta un archivo o si su md5 no es el declarado | `css_fuentes_gobcl()`, `FUENTES_GOBCL` | medido | T5, T8 |
| 7 | `insertar_sitio(plantilla, pagina)` pone el encabezado, el menú con la entrada activa y la tipografía | `insertar_sitio()`, `SITIO_PAGINAS` | medido | T8, T10 |
| 8 | El menú tiene tres entradas del motor (`#comparacion`, `#panorama`, `#alertas`) y la vista; desde la vista abren `index.html` | `SITIO_PAGINAS` | medido | T10, G4 |
| 9 | Lee `30_procesamiento/33_fragmento_sitio.html` y `10_utils/fuentes/` | `RUTA_FRAGMENTO_SITIO`, `CARPETA_FUENTES` | medido | T8 |

- Contradicciones: el comentario de `SITIO_PAGINAS` habla de «las dos primeras entradas del menú» y de una tercera que abre la vista; el código define tres entradas del motor además de la vista
- Vacíos: ninguno

## `10_utils/10_locale.R`

- Nivel de autoridad: 1
- Vigencia: vigente (copia idéntica del kit de la cartera)
- Modo: parte (encabezado y, por función, firma y comentario)
- Huella: dc900c1b0d2d252c9e5730875be5d632
- Leído: 96 de 220 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Garantiza que ningún proceso de R corra con una locale que no sea UTF-8, ni lance procesos hijos que lo hagan | encabezado, «Proposito» | medido | T5, T8 |
| 2 | Es copia idéntica de la plantilla de la cartera: no se edita por proyecto | encabezado, «Contrato» | medido | T4, T8, T13 |
| 3 | `asegurar_locale_utf8(contexto)` devuelve TRUE si la locale queda UTF-8 y aborta con `stop()` si no se pudo; prohibido envolverla en `try()` o `suppressWarnings()` | `asegurar_locale_utf8()`; encabezado, «Diseno» | medido | T8 |
| 4 | Fija la locale y además exporta LANG y LC_CTYPE para los procesos hijos, sin pisar lo que el usuario fijó | encabezado, «Por que el helper EXPORTA»; `.exportar_locale_al_entorno()` | medido | T8 |
| 5 | `.motivo_sin_exportar()` nombra la causa cuando la exportación no ocurre | `.motivo_sin_exportar()` | medido | T8 |
| 6 | Cero dependencias de paquetes y solo ASCII | encabezado | medido | T5, T8 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `10_utils/10_validar_portabilidad.R`

- Nivel de autoridad: 1
- Vigencia: vigente (copia idéntica del kit de la cartera)
- Modo: parte (encabezado y, por función, firma y comentario; qué comprueba y su autoprueba)
- Huella: 39dd4c9e014b235d69e6044ef2f33b9d
- Leído: 247 de 388 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Verificador permanente de portabilidad entre macOS y Windows, copia idéntica de la plantilla de la cartera; solo R base y `here` | encabezado | medido | T4, T8 |
| 2 | Escanea los archivos `.R`, `.Rmd`, `.qmd` y YAML del repositorio, sin `renv`, `_archivo` ni los andamios | `.vp_extensiones`, `.vp_exclusiones_dir` | medido | T8 |
| 3 | Fallas críticas: rutas de usuario, letras de unidad, volúmenes, el nombre del servicio de nube, carpeta personal como raíz, `setwd()` y espacios duros; advertencias: separador manual, llamadas a shell y `getwd()` | `.vp_patrones()` | medido | T8, T12 |
| 4 | Revisa además el entorno, incluida la raíz de datos resuelta y la presencia de `10_configuracion.R` | `.vp_validar_entorno()` | medido | T8, T12 |
| 5 | `validar_portabilidad(detener_si_falla)` informa hallazgos, revisiones de entorno y excepciones declaradas, y con el argumento en TRUE se detiene ante una falla crítica | `validar_portabilidad()` | medido | T8, T12 |
| 6 | Una línea se exceptúa con el comentario `# portabilidad: excepcion`, y el reporte la lista | `.vp_marcador_excepcion` | medido | T8 |
| 7 | `validar_portabilidad_autotest()` siembra una violación en un archivo temporal, comprueba que se detecta, la borra y comprueba que el proyecto vuelve a quedar limpio | `validar_portabilidad_autotest()` | medido | T12 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `30_procesamiento/30_construir_auxiliares.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 2fd5ef8de28bf00151a107c08caf443e
- Leído: 478 de 478 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Construye cuatro parquets en `40_salidas/intermedios/`: `slep_cc_establecimientos`, `comunas_chile`, `sleps_chile` y `establecimientos_chile` | encabezado | medido | T7, T8, T14 |
| 2 | Lee de `20_insumos/auxiliares/`: `anexo_indicadores_simce.xlsx` (hoja `00_RBDs_no_SIMCE`), `caracterizacion_establecimientos.xlsx`, `directorio_oficial_ee.csv` y `20261126_directorio_slep_total_comuna.xlsx` (hoja `Sheet 1`) | Bloques 0, 1, 2 y 4.1 | medido | T6, T8 |
| 3 | Se detiene si la lista de establecimientos que no rinden Simce no es la esperada, si faltan columnas en un insumo o si el año de traspaso no es numérico | `stopifnot()` de los bloques 0, 1, 2 y 4.1 | medido | T8, T12 |
| 4 | El año de traspaso sale de la columna `agno_mes_traspaso_educ`, que registra las postergaciones (D37-1) | Bloque 4.1 | medido | T9, G6 |
| 5 | `ANIO_DATOS_VIGENTE` (2025): último año con datos; los SLEP con traspaso hasta ese año toman sus establecimientos con dependencia Servicio Local en el directorio oficial | `ANIO_DATOS_VIGENTE`, Bloque 4.2 | medido | T8, T9 |
| 6 | `ANIO_EN_CURSO` (2026) se actualiza a mano cada año; la fecha del sistema solo avisa con `warning()`, no filtra (D37-2) | `ANIO_EN_CURSO` | medido | T8, T9, T13 |
| 7 | Rama prospectiva: los SLEP con traspaso después de `ANIO_DATOS_VIGENTE` y hasta `ANIO_EN_CURSO` más 1 entran con sus establecimientos municipales; los posteriores no entran | Bloque 4.2 | medido | T9, G6 |
| 8 | `sleps_chile.parquet` trae siete columnas: `cod_slep`, `nombre_slep`, `anio_traspaso`, `cod_com_rbd`, `nom_com_rbd`, `rbd` y `nom_rbd` | Bloque 4, «Esquema del parquet resultante» | medido | T14 |
| 9 | `establecimientos_chile.parquet` trae cinco columnas (`rbd`, `nom_rbd`, `cod_com_rbd`, `nom_com_rbd`, `cod_depe2`); alimenta el popup «ver establecimientos» y la vista | Bloque 5 | medido | T8, T14 |
| 10 | Establecimientos operativos con matrícula: `ESTADO_ESTAB` igual a 1 y `MATRICULA` igual a 1 | Bloques 3, 4.2 y 5 | medido | T8 |
| 11 | No define funciones; usa `readxl`, `readr`, `dplyr`, `arrow` y `fs` con prefijo, y `library(here)` | encabezado, «Convención» | medido | T5, T8 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `30_procesamiento/31_leer_normalizar.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 70ce426117cc97684efc1f3b61f6927c
- Leído: 537 de 537 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Lee los xlsx de `20_insumos/simce/2m/` y `4b/` (hoy 18) y escribe `40_salidas/intermedios/simce_rbd.parquet`, una fila por establecimiento, prueba, año y nivel | encabezado | medido | T6, T7, T8 |
| 2 | Esquema de 17 columnas: `anio`, `nivel`, `prueba`, `rbd`, `nom_rbd`, `cod_com_rbd`, `nom_com_rbd`, `cod_grupo`, `cod_depe2`, `nalu`, `palu_eda_ade`, `palu_eda_ele`, `palu_eda_ins`, `marca`, `preliminar`, `simbologia` y `cod_simbologia` | encabezado, «Esquema final» | medido | T14 |
| 3 | Los años salen de los nombres de archivo `simce<nivel><anio>_rbd_<estado>.xlsx`; el build se detiene si hay años repetidos, inesperados, faltantes, distintos entre niveles o si la serie no empieza en `ANIO_INICIO` (D35-19) | Bloque 1 | medido | T6, T8, T12, T13 |
| 4 | La marca es `marca_eda_<prueba><nivel>_rbd` si la base la trae (solo 2014) y si no `marca_<prueba><nivel>_rbd` (D37-7) | `extraer_prueba()` | medido | T8, T9, G6 |
| 5 | `simbologia` es TRUE si la fila tiene resultado por estándar y marca no vacía; un código sin motivo en `MOTIVOS_SIMBOLOGIA` detiene el build | `leer_un_xlsx()`, `codigo_simbologia()` | medido | T8, T9, T12 |
| 6 | Corrige anomalías de las bases: sufijos de 2018 en 4° básico (A1), códigos de comuna no canónicos desde el directorio oficial (A3) y comunas de Ñuble con sus códigos actuales en todos los años (A4) | `leer_un_xlsx()`, `mapa_pre_nuble` | medido | T6, T8, T9 |
| 7 | Los literales del grupo socioeconómico de años antiguos pasan a los códigos 1 a 5 | `leer_un_xlsx()` | medido | T8 |
| 8 | La dependencia de cada establecimiento es la del directorio oficial de 2025, aplicada a todos los años; sin coincidencia queda vacía | `mapa_rbd_depe2`, `leer_un_xlsx()` | medido | T8, T13, G8 |
| 9 | Funciones: `extraer_prueba()`, `codigo_simbologia()` y `leer_un_xlsx()` | Bloques 2 y 3 | medido | T8 |
| 10 | Validaciones finales con aviso: grupo fuera de rango y establecimientos sin sus dos filas; informa los vacíos por columna | Bloque 5 | medido | T12 |
| 11 | Lee también `directorio_oficial_ee.csv` para los mapas de comuna y dependencia | Bloque 0 | medido | T6, T8 |

- Contradicciones: ninguna
- Vacíos: la asunción de que un establecimiento no cambia de comuna está declarada como no validada (Bloque 0)

## `30_procesamiento/32_agregar_comunal.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 9eb6c0a52652a2dc6dcd2c0703e7515d
- Leído: 227 de 227 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Agrega por comuna, grupo socioeconómico, dependencia, prueba, nivel y año, desde `simce_rbd.parquet` y `comunas_chile.parquet`, y escribe `40_salidas/intermedios/simce_comunal.parquet` | encabezado | medido | T7, T8 |
| 2 | Esquema de 19 columnas: `anio`, `nivel`, `prueba`, `cod_com_rbd`, `nom_com_rbd`, `cod_reg_rbd`, `nom_reg_rbd`, `cod_grupo`, `cod_depe2`, `pct_adecuado`, `pct_elemental`, `pct_insuficiente`, `n_evaluados`, `n_estab`, `n_estab_simb`, `n_evaluados_simb`, `num_ade_simb`, `num_ele_simb` y `num_ins_simb` | encabezado, «Esquema final» | medido | T14 |
| 3 | Las filas sin grupo socioeconómico quedan fuera de la agregación | Bloque 2 | medido | T8, T13, G8 |
| 4 | Aplica la regla de filas de `agregar_ponderado()` (D36-1) | Bloque 2 | medido | T8, T9 |
| 5 | Los numeradores con simbología adicional permiten que el motor reste su aporte cuando se marca la casilla | encabezado, «Esquema final» | medido | T8, T9 |
| 6 | Validaciones con aviso: comunas sin coincidencia, comuna vacía y duplicados en la llave | Bloques 3 y 4 | medido | T12 |
| 7 | La tabla de revisión de Costa Central agrupa por código de comuna, porque el nombre no es una clave (D35-3) | Bloque 6 | medido | T8 |
| 8 | No define funciones ni constantes propias; usa `dplyr`, `tidyr`, `arrow` y `fs` con prefijo | encabezado, «Convención» | medido | T5, T8 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `30_procesamiento/33_generar_html.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 8d7b3c98580fc397a91e767ea4329d49
- Leído: 590 de 590 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Construye `40_salidas/motor_comparacion.html`, una página autónoma que no carga nada por red | encabezado | medido | T7, T8, T10 |
| 2 | Lee los parquets `simce_comunal`, `comunas_chile`, `sleps_chile`, `establecimientos_chile` y `simce_rbd`, la plantilla `33_motor_template.html` y las bibliotecas de `10_utils/` | Bloques 1, 2 y 3 | medido | T7, T8 |
| 3 | El JSON trae `meta`, regiones, comunas, datos agregados, SLEP, establecimientos, catálogos por nivel, prueba y grupo, `simce_rbd`, `simbologia` y `alertas`; viaja comprimido con gzip y base64, y el navegador lo descomprime con pako | Bloque 2 | medido | T7, T8 |
| 4 | Verifica el sha384 de React, ReactDOM y Babel contra el declarado y se detiene si difiere (`VENDOR_JS`) | `verificar_vendor()` | medido | T5, T8, T12 |
| 5 | Transpila la aplicación (JSX) con Babel dentro de V8 durante el build, con el runtime clásico (D31-1) | `transpilar_jsx()`, `OPCIONES_BABEL` | medido | T4, T5, T8 |
| 6 | `leer_simce_con_resultado()` aplica una vez la regla de filas de D36-1 a los catálogos y a la tabla por establecimiento, y la aserción del umbral | `leer_simce_con_resultado()` | medido | T8, T9 |
| 7 | La casilla de exclusión resta los subtotales con simbología adicional; `simb` marca las filas por establecimiento | Bloque 2, comentarios de `datos_lst` y `df_simce_rbd` | medido | T9, G6 |
| 8 | El catálogo de simbología ubica cada resultado con la comuna, la dependencia, el grupo y el nombre de su fila Simce (D36-13) | `simbologia_lst` | medido | T8 |
| 9 | Los años preliminares salen de la columna `preliminar`: el asterisco desaparece solo cuando la Agencia publica la base final | `anios_preliminar` | medido | T8, T10 |
| 10 | Las cifras de «Avances y alertas» se calculan en R con `armar_alertas()`; el motor solo las muestra | Bloque 2, «Avances y alertas» | medido | T7, T8, T9 |
| 11 | El catálogo de establecimientos del popup sale del directorio oficial, para cualquier territorio | `establecimientos_lst` | medido | T8, T13 |
| 12 | Funciones: `leer_texto()`, `verificar_vendor()`, `transpilar_jsx()`, `nom_de()` y `leer_simce_con_resultado()` | Bloques 0 y 2 | medido | T8 |
| 13 | Etiquetas que ve el lector: grupos Bajo, Medio bajo, Medio, Medio alto y Alto; dependencias Municipal, Particular Subvencionado, Particular Pagado, Corp. Admin. Delegada y Servicio Local | `meta` | medido | T14, G4 |

- Contradicciones: el encabezado dice que lee dos parquets (punto 1 del flujo) y el código lee cinco
- Vacíos: ninguno

## `30_procesamiento/33_verificar_motor.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (encabezado, qué lee, umbrales, nombre y propósito de cada prueba, control positivo y código de salida; sus funciones internas no llevan apartado)
- Huella: b62d64fef73c746d5fac0a0c22bad53d
- Leído: 194 de 1280 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Batería del motor: 16 pruebas (M1 a M16), cada una con su control positivo dentro (pasa solo si la misma medición detecta un defecto plantado) | encabezado | medido | T8, T12 |
| 2 | M1 sin carga por red; M2 ningún marcador sin sustituir; M3 los años del motor son los de los archivos Simce sin `ANIOS_SIN_SIMCE` | encabezado, M1 a M3 | medido | T12 |
| 3 | M4 sin desborde horizontal en las tres pantallas a 375, 768 y 1280 px; M5 el modal «Agregar territorio» cabe a 375 px; M6 el supergrid con 5 territorios; M7 el tooltip no tapa el punto; M8 el PNG exportado usa gobCL | encabezado, M4 a M8 | medido | T12 |
| 4 | M9: cifras de Costa Central, 4° básico, Lectura 2025, con y sin la casilla de simbología adicional: 55 establecimientos y 1.194 evaluados contra 54 y 1.184 (D36-1) | `ESPERADO_M9_INCL`, `ESPERADO_M9_EXCL` | medido | T9, T12 |
| 5 | M10 a M12: el modal de simbología lista los establecimientos que corresponden, la casilla no desborda y el modal cuadra con el «‡» (D36-1, D36-13) | encabezado, M10 a M12 | medido | T9, T12 |
| 6 | M13: la nota nombra los años de traspaso de los SLEP por traspasar y el selector escribe «1 comuna» en singular (D37-8) | encabezado, M13 | medido | T9, T12 |
| 7 | M14 a M16: la tabla y las tarjetas de «Avances y alertas» cuadran con `10_alertas.R`, los textos del resumen, la comparación desde el nombre y la descarga CSV con BOM y punto y coma (D37-9) | encabezado, M14 a M16 | medido | T9, T10, T12 |
| 8 | Lee `40_salidas/motor_comparacion.html` (o la ruta que se le pase), `20_insumos/simce/`, la plantilla, el fragmento y `10_html.R`; necesita `chromote` y Chrome | encabezado, «Insumos» y «Requiere» | medido | T5, T8, T12 |
| 9 | Termina con código 1 si alguna prueba falla y no escribe en el árbol; la corre a mano quien la necesita, no el orquestador | encabezado, «Uso»; última instrucción | medido | T8, T12 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `30_procesamiento/34_historico_pct_adecuado_costa_central.R`

- Nivel de autoridad: 1
- Vigencia: vigente (fuera del orquestador)
- Modo: parte (encabezado, constantes, su función, qué lee y qué escribe)
- Huella: 0bcc8b665d24fe5497c9adf8ac98695e
- Leído: 162 de 162 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Histórico del porcentaje en Adecuado de las cuatro comunas de Costa Central con dependencia Servicio Local, con los grupos socioeconómicos combinados y las pruebas por separado | encabezado | medido | T8, T10 |
| 2 | Lee `40_salidas/intermedios/simce_rbd.parquet` y escribe `40_salidas/historico_pct_adecuado_costa_central.xlsx`, con cuatro hojas (una por nivel y prueba) | encabezado, «Insumo» y «Salida» | medido | T8 |
| 3 | Pondera por evaluados e incluye las filas con marca | encabezado, «Metodología» | medido | T8 |
| 4 | La dependencia es la de 2025 aplicada a todos los años | encabezado, «Nota sobre dependencia» | medido | T8, T13 |
| 5 | Constantes `COMUNAS_COSTA_CENTRAL_COD` y `DEPE2_SLEP`; función `extraer_hoja()`; usa `openxlsx` | cuerpo | medido | T5, T8 |
| 6 | No lo corre el orquestador ni entra a las dos páginas | `00_build.R`, lista de `source()` | medido | T7, T8 |

- Contradicciones: filtra solo por porcentaje y evaluados no vacíos, sin `fila_con_resultado()`, así que no aplica la suma entre 99 y 101 de D36-1; D33-1 solo registra que incluye las filas marcadas
- Vacíos: si el histórico tiene que seguir la regla de inclusión de D36-1

## `30_procesamiento/36_funciones_trayectorias.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 4aa44630e25bbe6f4df367e877a77987
- Leído: 825 de 825 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Funciones y constantes de la vista; no se ejecuta sola: la cargan `36_generar_trayectorias.R` y `36_verificar_trayectorias.R` | encabezado | medido | T8 |
| 2 | Lee `simce_rbd`, `sleps_chile`, `comunas_chile` y `establecimientos_chile` en parquet, y `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` | `leer_insumos_trayectorias()`, `leer_olas_directorio()` | medido | T6, T7, T8 |
| 3 | `leer_olas_directorio()`: una fila por comuna con el año de `agno_mes_traspaso_educ`; deja fuera del catálogo de olas a las comunas con traspaso posterior a la última ola y se detiene si faltan columnas, hay comunas vacías o repetidas o el año no es numérico (D37-5) | `leer_olas_directorio()`, `ARCHIVO_OLAS`, `COLUMNAS_OLAS` | medido | T8, T9, T12 |
| 4 | `base_valida()` aplica la regla de filas de D36-1 y la aserción del umbral | `base_valida()` | medido | T8, T9 |
| 5 | Redondeo en aritmética entera, con los empates hacia arriba y un decimal (D32-3) | `redondear_exacto()`, `ESCALA_PCT`, `DECIMALES_PCT` | medido | T8, T9, T14 |
| 6 | `filas_referente()`: municipales en cada fila, fuera del catálogo de Servicios Locales y con resultado en el primer año de la serie (D32-2) | `filas_referente()`, `DEPE_MUNICIPAL` | medido | T8, T9, G6 |
| 7 | Un establecimiento del referente que se traspasa deja de ser municipal, y sus filas siguientes salen solas | comentario de `filas_referente()` | medido | T9, G6 |
| 8 | `referente_en_directorio()` y `olas_referente()`: los presentes en el directorio y cuántos traspasa cada ola según la comuna que el directorio les registra (D35-4) | `referente_en_directorio()`, `olas_referente()` | medido | T8, T9 |
| 9 | `marcas_ola()`: por cada ola con establecimientos del referente, el primer año de la serie igual o posterior; vacía mientras la serie no llegue a una ola (D35-1) | `marcas_ola()` | medido | T8, T9, G6 |
| 10 | `unidades_futuras()`: una por Servicio Local y año de traspaso de `OLAS_FUTURAS` (2027, 2028 y 2029), con los municipales del directorio en sus comunas; se detiene si el catálogo no cuadra (D35-2) | `unidades_futuras()`, `OLAS_FUTURAS` | medido | T8, T9, G6 |
| 11 | Las series de una unidad futura toman filas de cualquier dependencia, como las de los Servicios Locales | encabezado, «Universos» | medido | T9 |
| 12 | El catálogo del motor trae los SLEP de la rama prospectiva, y la vista los deja como olas y no como cohortes (D37-3) | `leer_insumos_trayectorias()` | medido | T8, T9 |
| 13 | `ORDEN_SLEP` lista los 36 Servicios Locales vigentes de norte a sur; el build se detiene si no coincide con el catálogo | `ORDEN_SLEP`, `construir_datos_trayectorias()` | medido | T8, T13 |
| 14 | `construir_datos_trayectorias()` arma la lista de datos de la página: años, fichas, nacional, datos, nube y comunas; `panel_fijo()` da la serie completa (establecimientos con resultado en todos los años) | `construir_datos_trayectorias()`, `panel_fijo()` | medido | T8, T14 |
| 15 | `cifras_notas()` calcula las cifras de las notas, que se insertan en marcadores (D33-6); `REF_SIN_OLA` nombra a los presentes en comunas postergadas sin fecha (D37-6) | `cifras_notas()` | medido | T8, T9 |
| 16 | La serie consolidada «todo» combina los dos niveles y las dos pruebas | `NP_TODO`, `con_todo()` | medido | T8, T14, G5 |
| 17 | Otras funciones: `leer_intermedio()`, `agregar_trayectorias()`, `total_y_grupos()`, `filas_datos()`, `orden_gse()`, `datos_a_json()`, `fmt_entero()`, `fmt_decimal()` y `cambios_anuales()` | cuerpo | medido | T8 |

- Contradicciones: el comentario del encabezado cita entre comillas «los 1.333 establecimientos que en 2014 eran municipales»; la nota de la página toma la cifra de los datos (`N_REFERENTE`), así que el número del comentario puede no ser el vigente
- Vacíos: ninguno

## `30_procesamiento/36_generar_trayectorias.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: e8257d1f713899ec00dc0ac0e1539860
- Leído: 173 de 173 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Construye `40_salidas/trayectorias_traspasos.html`, autocontenida y sin carga por red | encabezado; `RUTA_SALIDA_TRAY` | medido | T7, T8, T10 |
| 2 | Lee cuatro parquets intermedios y el directorio de Servicios Locales por comuna, con las funciones de `36_funciones_trayectorias.R`, y la plantilla `36_trayectorias_template.html` | encabezado, «Flujo» | medido | T7, T8 |
| 3 | Inserta el rango de años, los años sin Simce, los botones de cohorte, las cifras de las notas y los datos; se detiene si queda un marcador o si el HTML carga algo por red | Bloque 2, `PATRON_RED`, `PATRON_NOTA` | medido | T8, T12 |
| 4 | `botones_cohortes()`: un botón por año de traspaso con su número de unidades, separados en grupos | `botones_cohortes()`, `SALTO_GRUPO_COHORTES` | medido | T8 |
| 5 | Escribe el archivo de forma atómica: temporal y renombre | Bloque 3 | medido | T8 |
| 6 | Constantes: `RUTA_PLANTILLA_TRAY`, `RUTA_SALIDA_TRAY`, `MARCADOR_DATA_TRAY`, `PREFIJO_NOTA`, `PATRON_NOTA`, `MARCADOR_COHORTES`, `SALTO_GRUPO_COHORTES` y `PATRON_RED` | Bloque 0 | medido | T8 |

- Contradicciones: D33-2 nombra la salida `40_salidas/trayectorias.html` y el código escribe `40_salidas/trayectorias_traspasos.html`; vale el código
- Vacíos: ninguno

## `30_procesamiento/36_verificar_trayectorias.R`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (encabezado, qué lee, umbrales, nombre y propósito de cada prueba, control positivo y código de salida; sus funciones internas no llevan apartado)
- Huella: ddd2b1f88c4461120fdfa89bebc4dcbb
- Leído: 220 de 1389 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Batería de la vista de trayectorias, en cuatro familias: A capa de datos, B lo que la vista dibuja desde los datos, C coherencia entre tabla y gráfico, D presentación del HTML | encabezado, «Familias» | medido | T8, T12 |
| 2 | D1 a D8 recalculan los agregados por cuenta propia sobre el parquet, con una tolerancia de 0,15 puntos por redondeo | encabezado; `TOL` | medido | T12 |
| 3 | D9 a D13 comprueban los datos del generador y el HTML escrito; D10 los coteja con el mockup auditado de la sesión 30; D12 comprueba que el HTML no depende de la red | encabezado; bloques D9 a D13 | medido | T12 |
| 4 | D14 comprueba la regla de filas de D36-1: espera 142.353 filas válidas y 1.699 con simbología adicional | `ESPERADO_FILAS_VALIDAS`, `ESPERADO_FILAS_SIMB` | medido | T9, T12 |
| 5 | C1 a C6 comprueban las cohortes por traspasar (D35-2): 34 unidades futuras (9, 12 y 13 por ola) con 2.534 establecimientos, sin cambiar las filas de las 36 vigentes ni del referente | `ESPERADO_POR_OLA`, `ESPERADO_EST_FUTURAS`; bloques C1 a C6 | medido | T9, T12, G6 |
| 6 | R1 a R8 comprueban el referente (D35-1, D35-4, D37-5): 1.333 establecimientos, 1.316 en el directorio, 420, 481 y 408 por ola y 7 sin ola | `ESPERADO_REF_CAT`, `ESPERADO_REF_VIG`, `ESPERADO_REF_OLAS`, `ESPERADO_REF_SIN_OLA` | medido | T9, T12, G6 |
| 7 | FC1 y FC2 comprueban que la tabla de la tarjeta y el plano dicen lo mismo | encabezado, familia C | medido | T12 |
| 8 | Las pruebas de ausencia llevan control positivo | encabezado | medido | T12 |
| 9 | Lee tres parquets intermedios, el directorio de Servicios Locales por comuna, el HTML de la vista y el mockup; necesita `chromote` y Chrome para seis pruebas | encabezado, «Insumos» y «Requiere» | medido | T5, T8, T12 |
| 10 | Termina con código 1 si alguna prueba falla y no escribe en el árbol; se corre a mano, después del paso 36 | encabezado, «Uso»; última instrucción | medido | T8, T12 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/suite/documentar.R`

- Nivel de autoridad: 1
- Vigencia: vigente (su código; su prosa es derivada y `ESTADO.md` pide regenerar la suite)
- Modo: parte (encabezado, qué lee, qué escribe y nombres de sus funciones; su prosa no es fuente)
- Huella: 76965f2500d96ac62aaf087f223210e3
- Leído: 73 de 450 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Genera cuatro HTML de documentación en `50_documentacion/suite/`: dos de arquitectura (técnica y general) y dos de documentación (manual del proyecto y guía sin tecnicismos) | encabezado | medido | T4, T8 |
| 2 | Usa el paquete `suitedoc` 0.5.1 de la biblioteca de renv, que queda fuera de `renv.lock` (D35-18) | encabezado, «Versión» | medido | T5, T8 |
| 3 | Generar la suite necesita npm y red para los íconos; los HTML que produce no cargan nada por red | encabezado, «Versión» | medido | T5, T8 |
| 4 | Corre con `verificar = FALSE` de forma permanente, porque el verificador del paquete toma por residuo términos legítimos del proyecto | encabezado | medido | T8 |
| 5 | No define funciones: arma la lista `cfg` y llama al paquete; ningún paso del orquestador la corre | búsqueda de funciones y de `source()` | medido | T8 |

- Contradicciones: ninguna en lo leído (la prosa de `cfg` no es fuente)
- Vacíos: parte de los «por qué» de su prosa están inferidos y marcados para revisar; no se usan

## `30_procesamiento/33_fragmento_sitio.html`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 8cf07c5f167df6d8e90119bb0408beb1
- Leído: 99 de 99 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Encabezado y menú comunes de las dos páginas; no es una página: los generadores toman sus dos bloques con `insertar_sitio()` | comentario inicial | medido | T3, T8 |
| 2 | Nombre visible: «Motor de comparación Simce», con el subtítulo «proporción de estudiantes en nivel Adecuado» | bloque HTML, título | medido | T0, G0 |
| 3 | Menú de cuatro entradas, en este orden: Comparación entre territorios, Panorama territorial, Trayectorias de los Servicios Locales, Avances y alertas; la de trayectorias abre la otra página y las demás cambian la dirección dentro del motor | bloque HTML, menú | medido | T3, T10, G4 |
| 4 | Objetivo declarado: visualizar la proporción de estudiantes en nivel Adecuado de los Estándares de Aprendizaje y comparar territorios (establecimientos, comunas, SLEP o regiones), siempre por grupo socioeconómico | bloque HTML, párrafo del objetivo | medido | T1, G1 |
| 5 | El propio sitio se presenta como herramienta de análisis interno del SLEP Costa Central | bloque HTML, párrafo del objetivo | medido | T1, G1, G8 |
| 6 | La tipografía gobCL va incrustada con la familia propia «gobCL-sitio» y md5 verificado en cada build (D33-4, D35-9) | comentario del bloque CSS | medido | T4, T8 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `30_procesamiento/33_motor_template.html`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (por búsqueda: textos que ve el lector, signos, casilla, exportables, notas y el panel «Cómo usar esta lista»)
- Huella: af642b068ae647374b3b33efa80116ea
- Leído: 1901 de 6185 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Una página con tres pantallas: Comparación entre territorios, Panorama territorial y Avances y alertas; la dirección decide cuál se ve | `App()` | medido | T8, T10, G4 |
| 2 | Comparación: hasta cinco territorios a la vez (`MAX_ENTIDADES`), con botones de Nivel (Básica, Media) y Prueba; abre con las comunas del SLEP Costa Central y un botón restablece los territorios iniciales | `ControlsBar()`, `EntitiesBar()`, `App()` | medido | T9, G4, G5 |
| 3 | Un territorio puede ser un establecimiento, una comuna, un SLEP, una región, el país o un grupo personalizado de comunas | `AddEntityModal()` | medido | T10, G4 |
| 4 | Cada fila de gráficos es un grupo socioeconómico; el botón «Mostrar niveles Elemental e Insuficiente» agrega los otros dos niveles | `App()`, `ChartHints()` | medido | G4, G5 |
| 5 | Signos: «†» un solo establecimiento, «‡» incluye simbología adicional de la Agencia, «*» dato preliminar | `ChartHints()`, `ASTERISCO_UNICO`, `ASTERISCO_SIMB`, `HeatLegend()` | medido | T9, G4, G6 |
| 6 | El recuadro de un punto dice los tres niveles, los evaluados, los establecimientos y, si corresponde, «Baja representatividad — un solo establecimiento» y cuántos llevan simbología adicional; al fijarlo con un clic ofrece «Ver establecimientos» | `makeTooltip()` | medido | T9, G4, G6 |
| 7 | Casilla «Excluir resultados con simbología adicional»: desmarcada al cargar; al marcarla recalcula, quita «‡», abre la lista de excluidos con su motivo y muestra el enlace «ver lista» | `CasillaSimb()`, `ModalSimbologia()`, `alternarSimb()` | medido | T9, G4, G6 |
| 8 | Tabla de resultados: territorio, grupo y año, con filtro por grupo y colores por tramos fijos del porcentaje en Adecuado (hasta 25%, 26% a 50%, 51% a 70% y más de 70%); entre paréntesis va el número de estudiantes a los que corresponde el porcentaje | `HeatLegend()`, `HEAT_THRESHOLDS` | medido | G4, G5 |
| 9 | La tabla nombra los años de traspaso posteriores al último dato: esos SLEP van con los establecimientos que administran o administrarán, y sus resultados son de la administración municipal previa (D37-8) | `rotuloTraspasoProspectivo()`, `HeatLegend()` | medido | T9, G4, G6 |
| 10 | Panorama: un solo territorio, los tres niveles que suman 100% por año, con los cinco grupos socioeconómicos combinados y ponderados por evaluados; el número por nivel del CSV es derivado del porcentaje, no un recuento de la fuente | `PanoramaSection()` | medido | T9, G4, G5 |
| 11 | Panorama y Avances y alertas abren con el SLEP Costa Central y tienen su propia selección de territorio | `App()` | medido | G4 |
| 12 | Avances y alertas admite el país, una región, un SLEP o una comuna; no un establecimiento ni un grupo personalizado, y su nivel puede ser Todos, Básica o Media | `claveTerritorioAlertas()`, `ALERTAS_OPCIONES` | medido | T9, G4, G7 |
| 13 | Tarjetas de avance: «Salió del foco de apoyo», «Subió en su grupo» (25 percentiles o más en las dos pruebas) y «Sobre su grupo» (percentil 80 o más en las dos); de alerta: «Prioridad crítica», «Prioridad alta» y «Seguimiento» | `ALERTAS_K` | medido | T9, G6, G7 |
| 14 | La pestaña declara que la lista orienta el apoyo y reconoce lo que mejoró, y que el porcentaje es un punto de partida para la conversación con el equipo, no un juicio sobre el establecimiento | `AlertasSection()`, texto de cabecera | medido | T9, G7, G8 |
| 15 | «Cómo usar esta lista»: cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia (2021): definir el problema, seleccionar datos, analizar las causas en equipo, y decidir y planificar con seguimiento | `AlertasSection()`, panel de uso | medido | T9, G7 |
| 16 | Cautelas de la pestaña: el percentil no es una diferencia estadísticamente significativa; en cursos pequeños un estudiante mueve el porcentaje varios puntos; un avance apoyado en una sola evaluación puede ser una variación puntual y conviene confirmarlo | `AlertasSection()`, panel de uso y cautela | medido | T9, G6, G7, G8 |
| 17 | La casilla de exclusión no cambia la lista de Avances y alertas; en «Todos» solo hay conteos, nunca porcentajes que sumen niveles | `AlertasSection()`, notas | medido | T9, G4 |
| 18 | El nombre de una fila abre la comparación con ese establecimiento en su nivel | `AlertasSection()`, `App()` | medido | G4, G7 |
| 19 | Exportables: SVG y PNG de los gráficos y CSV de la tabla; CSV, SVG y PNG del panorama; CSV de la lista de avances y alertas; los CSV llevan punto y coma, coma decimal y BOM | `exportarCSV()`, `exportarPanoramaCSV()`, `descargarCsvAlertas()`, `IconExport()` | medido | T10, G4, G10 |
| 20 | Los CSV de comparación y panorama publican el número de establecimientos con simbología y el estado de la casilla | `exportarCSV()`, `exportarPanoramaCSV()` | medido | T9, T10 |
| 21 | Los establecimientos se clasifican por su dependencia actual en toda la serie; las cifras previas al año de traspaso no son atribuibles al SLEP | `SlepDisclaimer()`, notas metodológicas | medido | T13, G5, G6, G8 |
| 22 | Notas metodológicas: definición de los tres niveles, fórmula ponderada, grupo socioeconómico del año sin imputar, años sin Simce por el estallido social y la pandemia, y datos preliminares sujetos a revisión | `App()`, notas metodológicas | medido | T14, G5, G8 |
| 23 | Las notas citan la Ley 21.040 y dicen que cada SLEP recibe sus establecimientos en un año de traspaso | `App()`, notas metodológicas | medido | T14, G9 |
| 24 | El pie nombra el área de Monitoreo y Seguimiento de Procesos y Resultados Educativos como contacto | `App()`, fuentes de las notas | medido | G10 |

- Contradicciones: un comentario de `App()` habla de dos primeras entradas que cambian la dirección, y `10_html.R` y la propia `App()` definen tres
- Vacíos: ninguno

## `30_procesamiento/36_trayectorias_template.html`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (por búsqueda: textos que ve el lector, rótulos, notas y marcas)
- Huella: 893107e8f2b7b84587221344e6a33e63
- Leído: 390 de 1281 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Plano animado por año: horizontal, porcentaje en Adecuado; vertical, porcentaje en Insuficiente, que disminuye hacia arriba; avanzar es moverse hacia la esquina superior derecha; el área de cada círculo equivale a los estudiantes evaluados | notas, «Cómo leer el plano»; `chrome()` | medido | T8, G4 |
| 2 | Controles: cohorte de traspaso, nivel y asignatura (con «Todas las pruebas y niveles»), grupo socioeconómico, «Solo establecimientos con serie completa», «Sostenedores municipales», notas metodológicas, velocidad y modo presentación | marcado de los controles | medido | T8, G4 |
| 3 | La tarjeta lista los Servicios Locales de la cohorte con sus establecimientos con resultado, y un botón abre el desglose por grupo socioeconómico | `tarjeta()` | medido | G4 |
| 4 | Declara que describe trayectorias y no mide el efecto del traspaso: atribuirlo exigiría un contrafactual que los datos no contienen | notas, «Qué muestra y qué no» | medido | T13, G1, G6, G8 |
| 5 | Cohortes por traspasar: unidades formadas por las comunas que se traspasan cada año según el directorio público, con los establecimientos municipales del directorio oficial; todo su itinerario es previo al traspaso | notas, «Cohortes por traspasar» | medido | T9, G6 |
| 6 | Referente municipal: conjunto fijo de los establecimientos municipales en el primer año de la serie que no figuran en el catálogo de Servicios Locales; el rótulo dice cuántos se traspasan, cuántos están en comunas con traspaso postergado y cuántos tienen resultado en el año | `rotuloReferente()`, `descripcionReferente()`; notas | medido | T9, G4, G6 |
| 7 | Marca de ola: línea punteada en el año de la pista donde el referente pierde una ola, con el rótulo «sale la ola»; hoy no se dibuja ninguna, porque la serie no llega a la primera ola | `marcasOla()`, `MARCA_OLA`; `36_verificar_trayectorias.R`, C4 | medido | T9, G6 |
| 8 | El movimiento habitual entre dos años no es cero, y parte del cambio de un Servicio Local es el del país: un desplazamiento pequeño no es una señal | notas, «El movimiento habitual no es cero» | medido | G8 |
| 9 | El conjunto de establecimientos con resultado varía entre años; el interruptor de serie completa fija el conjunto | notas, «La composición cambia entre años» | medido | T14, G4, G8 |
| 10 | Usa la misma regla de filas que el motor (todos los resultados por estándar que publica la Agencia) | notas, «Qué queda fuera y qué entra» | medido | T9, G6 |
| 11 | En la vista combinada el desglose por grupo no suma el total, porque la Agencia clasifica el grupo por nivel | notas; `tarjeta()` | medido | G5, G8 |
| 12 | No hay medición en los años sin Simce y no se interpola | notas, «Años sin medición» | medido | T14, G5 |
| 13 | No ofrece archivos para exportar | búsqueda de «Exportar» y «Descargar» en la plantilla, sin resultados | medido | T10, G4 |

- Contradicciones: el código dice «sale la ola» y ningún texto de la página lo explica fuera de las notas; la duración de la serie («los nueve años») va escrita en la plantilla y no sale de los datos
- Vacíos: ninguno

