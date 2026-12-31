# =============================================================================
# 10_configuracion.R — Punto de arranque común de slep_simce_adecuado
# -----------------------------------------------------------------------------
# Todo proceso de R del pipeline lo carga antes de su primera lectura o
# escritura: 00_build.R y cada script de 30_procesamiento/ que se corre suelto
# con Rscript. Instala la guarda de locale UTF-8 (POLITICA 5.2bis), declara
# el accesor ruta_insumos() (los insumos propios viven en el repositorio,
# ./20_insumos), leer_directorio() para el directorio oficial, que se lee del
# espacio común de datos (D39-1), las constantes de la serie Simce, ANIO_INICIO,
# ANIOS_HISTORICOS y ANIOS_SIN_SIMCE, y las de la regla de inclusión y la simbología
# adicional de D36-1.
# =============================================================================

# Guarda de locale UTF-8: va ANTES que todo. Un proceso en locale C (cron, CI,
# shells no interactivos) escribe texto acentuado escapado como <c3><a1> sin
# error visible (medido en este proyecto en la sesión 34: el JSON del motor
# salió con «Educaci<c3><b3>n»). El helper aborta si no puede corregirlo.
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("10_configuracion")

# Accesor de insumos. La raíz de datos es el propio repositorio (POLITICA
# §6.2, raíz unificada): no hay <PROYECTO>_DATA_ROOT que declarar. El
# validador de portabilidad (10_validar_portabilidad.R) sondea este accesor y
# toma dirname() de su valor, es decir, la raíz del repositorio.
ruta_insumos <- function(...) here::here("20_insumos", ...)

# Directorio oficial de establecimientos del Mineduc (D39-1). No vive en el
# repositorio: se lee del parquet de `_canonico`, el espacio común de datos, que
# no trae el RUT ni el identificador del sostenedor. La ruta sale de
# CANONICO_DATA_ROOT o de WORKSPACE_DATA_ROOT, declarada en ~/.Renviron.
# 10_leer_canonico.R es copia idéntica de la de herramientas_dev: no se edita.
source(here::here("10_utils", "10_leer_canonico.R"))

# Año del corte del directorio (30 de abril). Cambia junto con
# ANIO_DATOS_VIGENTE (paso 30), que lo comprueba.
ANIO_DIRECTORIO <- 2025L

# Lee del directorio las columnas pedidas, en minúsculas y todas como texto, tal
# como las publica la fuente. Se usa arrow, que el proyecto ya tiene, y no
# leer_canonico(), que pide duckdb.
leer_directorio <- function(columnas) {
  arrow::read_parquet(
    ruta_parquet_canonico("directorio_ee", ANIO_DIRECTORIO),
    col_select = dplyr::all_of(columnas)
  )
}

# Serie Simce (D35-19). Los años de los datos no son un literal: salen de los
# nombres de archivo de 20_insumos/simce/{2m,4b}/, más los de ANIOS_HISTORICOS,
# que se leen de bases_historicas_simce() (D40-2). 2013 es el primer año con
# estándares en la base por establecimiento. La serie empieza en ANIO_INICIO y no
# tiene aplicación en ANIOS_SIN_SIMCE (2019, estallido social; 2020 y 2021,
# pandemia; ver manifiesto_insumos.md). El paso 31 valida con ellas
# los años de los archivos y el paso 33 publica ANIOS_SIN_SIMCE en
# meta$anios_sin_simce. Viven aquí desde el encargo s35l (Q-75): antes estaban en
# el paso 31 y, como literal, en el paso 33.
ANIO_INICIO      <- 2013L
ANIOS_HISTORICOS <- 2013L
ANIOS_SIN_SIMCE  <- c(2019L, 2020L, 2021L)

# Regla de inclusión de filas (D36-1, decisiones/20261109_decision_inclusion_
# resultados_simbologia.md). Una fila establecimiento x prueba entra al cálculo
# si Adecuado + Elemental + Insuficiente existen y suman entre SUMA_NIVELES_MIN y
# SUMA_NIVELES_MAX, con o sin marca de la Agencia; fuera de ese rango es una
# celda sin resultado (los tres en 0) o un redondeo anómalo. UMBRAL_EVALUADOS ya
# no filtra: es una aserción, y el build se detiene si una fila válida trae menos
# evaluados. Las usan el motor (pasos 31 a 33) y la vista (paso 36).
SUMA_NIVELES_MIN <- 99
SUMA_NIVELES_MAX <- 101
UMBRAL_EVALUADOS <- 10

# Escala de los numeradores de las dos páginas (D32-3, D40-4 y D40-5). Cada
# porcentaje que publica la Agencia es un número entero de estudiantes sobre los
# evaluados, redondeado a un decimal (en 2013, con más decimales). El numerador se
# arma con ese número de estudiantes y no con el porcentaje: así el redondeo se
# decide una sola vez, en aritmética entera, igual en toda estación y en todo
# orden de suma, y da la cifra de la Agencia. Un estudiante vale 100 × ESCALA_PCT,
# de modo que numerador / evaluados = porcentaje × ESCALA_PCT.
ESCALA_PCT <- 10L
# Lo más que el redondeo a un decimal aleja un porcentaje publicado del exacto. Con
# él, afirmar_estudiantes_enteros() comprueba que cada porcentaje corresponda a un
# número entero de estudiantes (D40-5).
MEDIO_DECIMO_PCT <- 0.05

# Simbología adicional (D36-1 punto 2): una fila válida con marca es un resultado
# con simbología adicional, y su motivo es el texto de su código. Código "2": el
# texto del sitio de la Agencia (D36-1a); "1", "3" y "4": la tabla «Marca:
# Observaciones al puntaje» de la glosa 2025. Las bases antiguas traen el motivo
# como texto literal; CODIGOS_LITERALES_SIMBOLOGIA lo lleva a su código. Un
# código sin motivo detiene el build (paso 31).
#
# ANIO_MARCAS_SIN_GLOSA (D40-3): en 2015 las bases traen códigos y la Agencia no
# publicó su tabla. La de 2025 no sirve: los datos la contradicen. Los códigos 1,
# 2 y 4 de ese año llevan su propio motivo, con la clave "2015-<código>" que arma
# clave_motivo_simbologia() (10_utils.R). El 3 no tiene clave: ningún resultado
# lo trae, y uno que lo trajera detendría el build.
ANIO_MARCAS_SIN_GLOSA <- 2015L
MOTIVO_SIN_GLOSA <- paste0("La Agencia de Calidad de la Educaci\u00f3n asign\u00f3 a este resultado una marca ",
                           "(c\u00f3digo %s) cuyo significado no est\u00e1 publicado.")
MOTIVOS_SIMBOLOGIA <- c(
  "1" = "No es posible reportar resultados, porque la cantidad de estudiantes evaluados es insuficiente. (6 o menos)",
  "2" = paste0("Por causas ajenas a la Agencia de Calidad de la Educación, los resultados ",
               "de aprendizaje o las respuestas entregadas en los Cuestionarios de Calidad ",
               "y Contexto de la Educación no son representativos."),
  "3" = "Por causas ajenas al establecimiento, los resultados no son representativos del desempeño de los estudiantes",
  "4" = "La aplicación de la prueba extendida no permite evaluar esta asignatura.",
  "2015-1" = sprintf(MOTIVO_SIN_GLOSA, "1"),
  "2015-2" = sprintf(MOTIVO_SIN_GLOSA, "2"),
  "2015-4" = sprintf(MOTIVO_SIN_GLOSA, "4")
)
# Los textos llevan escapes \u en lugar de tildes literales: así el objeto queda
# marcado UTF-8 aunque el archivo se lea en otra locale (sesión 34).
CODIGOS_LITERALES_SIMBOLOGIA <- c(
  "Alumnos insuficientes" = "1",
  "Ajenas a la Agencia: Resultados no representativos" = "2",
  "Ajenas al Establecimiento: Resultados no representativos" = "3"
)
# En 2014, la base escribe «Alumnos insuficientes» en resultados con porcentaje y
# con 13 a 296 evaluados. La Agencia los muestra con «**», el signo de las causas
# ajenas al establecimiento: es el código 3 y no el 1 (D40-6).
CODIGOS_LITERALES_2014 <- c("Alumnos insuficientes" = "3")
# La base de 2° medio de 2018 no trae marcas, aunque la Agencia sí las muestra en
# la ficha de cada establecimiento. Solo dice, en marcadif_<prueba>2m_rbd, qué
# resultados llevan marca ese año o en la medición anterior: el código 3. Esos se
# leyeron uno por uno en la ficha y están en ARCHIVO_MARCAS_2018, con el signo que
# la Agencia les pone o "ninguno" (D40-7). El paso 31 los toma de ahí.
ARCHIVO_MARCAS_2018 <- "20261231_marcas_simce_2m_2018.csv"
CODIGO_MARCADIF_2018 <- "3"
CODIGOS_SIGNO_AGENCIA <- c("*" = "2", "**" = "3", "ninguno" = NA)
