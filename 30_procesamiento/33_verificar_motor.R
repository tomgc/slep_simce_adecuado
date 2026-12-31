# 33_verificar_motor.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Batería de verificación del motor de comparación (paso 33).
#
# Hasta el encargo s35l, lo que las sesiones s35f a s35i midieron en el motor
# (desborde a 375 px, modal, supergrid, tooltip y PNG con gobCL) se midió con
# scripts verificar_*.R que git ignora: una regresión no la detectaba ninguna
# prueba del repositorio. Esta batería convierte esos criterios en pruebas
# versionadas, con la estructura de 36_verificar_trayectorias.R.
#
# Cada prueba lleva su control positivo dentro: pasa solo si el motor cumple su
# regla y si la misma medición detecta un defecto plantado (un valor, un cambio
# en la página abierta o un HTML de control en tempdir()). El detalle de cada
# línea dice las dos cosas.
#
#   M1  Sin carga por red (patrón de I-2 del encargo s35h).
#   M2  Ningún marcador del proyecto sin sustituir; la lista se lee de las
#       fuentes, porque la salida trae __PURE__ y __REACT_DEVTOOLS_GLOBAL_HOOK__.
#   M3  meta$anios es la lista de años de los nombres de archivo de las bases,
#       las de 20_insumos/simce/ y las anteriores (D40-2), desde ANIO_INICIO y sin
#       ANIOS_SIN_SIMCE.
#   M4  Sin desborde horizontal en #comparacion, #panorama y #alertas a 375,
#       768 y 1280 px (I-8 de s35h; #alertas desde D37-9).
#   M5  El modal «Agregar territorio» cabe en la ventana a 375 px en sus 6
#       pestañas (Q-55; M1 de s35h).
#   M6  Con 5 territorios, ningún texto del supergrid sale de su celda a 375,
#       641, 670 y 700 px (Q-34 y Q-66; M2 de s35h y M5 de s35i).
#   M7  A 375 px, el tooltip no tapa el punto en los casos de G3 de s35g (Q-54).
#   M8  El PNG exportado del supergrid usa gobCL-sitio (Q-31; M4 de s35h).
#   M9  SLEP Costa Central, 4° básico, Lectura, 2025: 55 establecimientos y
#       1.194 evaluados con la casilla de simbología adicional desmarcada, 54 y
#       1.184 marcada (D36-1; cifras de la sonda S1 del encargo
#       20261109_inclusion_resultados_simbologia).
#   M10 Con la casilla marcada, el modal en 2025 lista exactamente los
#       establecimientos con simbología de los territorios en pantalla, con su
#       motivo, y ninguno de otro territorio (D36-1).
#   M11 A 375 px, la fila de acciones con la casilla no desborda (criterio de M4).
#   M12 El modal lista exactamente los establecimientos que cuenta el «‡»: en
#       cada comuna, con y sin dependencia, nivel, prueba y año, los RBD de
#       filasSimbologia() son tantos como el n_simb de la serie (D36-13).
#   M13 La nota de la tabla nombra los años de traspaso de todos los SLEP
#       prospectivos del catálogo y dice que administran o administrarán sus
#       establecimientos, y el selector de SLEP y la cabecera del supergrid
#       escriben «1 comuna» en singular (D37-8).
#   M14 La tabla y las tarjetas de Avances y alertas cuadran con las cifras
#       que calcula 10_utils/10_alertas.R en cada territorio y nivel, y una
#       tarjeta filtra la tabla (D37-9).
#   M15 Los textos del resumen de Avances y alertas pasan las pruebas de texto
#       del arnés del lienzo en todos los territorios y niveles (D37-9).
#   M16 El nombre de una fila abre la comparación con ese establecimiento en
#       su nivel, y la descarga CSV trae BOM, punto y coma y todas las filas
#       (D37-9).
#   M17 El catálogo de SLEP del motor es el conjunto común de los tres productos
#       hermanos (Servicio Local, comuna y RBD), sin las comunas que postergaron
#       su traspaso, y cada una sigue en el motor con sus municipales (D39-2).
#       El catálogo llega hasta ANIO_EN_CURSO y no más allá (D39-3).
#   M18 Los resultados con simbología de 2015 dicen que el significado de su
#       código no está publicado, son los de las bases de ese año, y ningún otro
#       año lo dice (D40-3).
#   M19 Los porcentajes se redondean una sola vez, desde el número de estudiantes:
#       los tres niveles de los Servicios Locales, las comunas y el país son los del
#       cálculo hecho aquí desde simce_rbd.parquet (D40-4 y D40-5).
#   M20 El motor muestra, para cada establecimiento, los tres porcentajes que
#       publica la Agencia de Calidad de la Educación, con su decimal (D40-5).
#   M21 Todo porcentaje de los gráficos lleva un decimal, ninguno es más ancho que
#       la barra que lo contiene y ninguno se oculta, a 1280 y 375 px (D40-5).
#   M22 Los resultados con simbología de 2014 son los que la base de la Agencia
#       marca junto al puntaje, y su motivo es el del signo con que la Agencia los
#       muestra (D40-6).
#   M23 Los resultados con simbología de 2° medio de 2018 son los que la ficha de
#       la Agencia muestra con signo, uno por uno, y no contradicen a las bases de
#       2017 y 2022 (D40-7).
#
# Insumos:  40_salidas/motor_comparacion.html (correr antes el paso 33), o la
#           ruta que se pase como primer argumento;
#           20_insumos/simce/{2m,4b}/ (M3, M18, M22 y M23);
#           20_insumos/auxiliares/, el archivo ARCHIVO_MARCAS_2018 (M23);
#           20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv (M17);
#           40_salidas/intermedios/simce_rbd.parquet y sleps_chile.parquet (M19 y M20);
#           30_procesamiento/33_motor_template.html, 33_fragmento_sitio.html y
#           10_utils/10_html.R (M2).
# Requiere: chromote y Chrome (M4 a M16 y M19 a M21 leen el motor en el navegador).
# Salida:   el informe en consola, una línea por prueba. No escribe archivos en
#           el árbol; M7 y M8 escriben un HTML de control en tempdir() y lo
#           borran al leerlo.
#
# Uso:      Rscript 30_procesamiento/33_verificar_motor.R [ruta_del_motor]
#           (código de salida 1 si alguna prueba falla)
# ----------------------------------------------------------------------------

suppressPackageStartupMessages(library(here))
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis), ANIOS_SIN_SIMCE
source(here::here("10_utils", "10_bases_simce.R"))    # MD5_BASES_HISTORICAS, PATRON_BASE_HISTORICA (M3)
source(here::here("10_utils", "10_html.R"))           # PATRON_ANIO_RESTO, PATRON_SITIO_RESTO (M2)

inicio_bateria <- Sys.time()
args <- commandArgs(trailingOnly = TRUE)
RUTA_MOTOR <- if (length(args) >= 1) args[[1]] else
  here::here("40_salidas", "motor_comparacion.html")
if (!file.exists(RUTA_MOTOR)) stop("No existe el motor: ", RUTA_MOTOR)

# ---- Constantes ----------------------------------------------------------------

# M1: los dos patrones de carga por red de I-2 (encargo s35h).
PATRONES_RED <- c(src = "src=[\"']?(https?:)?//", url = "url\\(http")
# M2: fuentes de los marcadores del motor y forma de un marcador.
FUENTES_MARCADORES <- c(here::here("30_procesamiento", "33_motor_template.html"),
                        here::here("30_procesamiento", "33_fragmento_sitio.html"))
PATRON_MARCADOR <- "__[A-Z0-9_]+__"
# M3: nombre de los xlsx Simce (el del paso 31) y el bloque de datos del motor.
CARPETA_SIMCE        <- here::here("20_insumos", "simce")
PATRON_ARCHIVO_SIMCE <- "^simce(2m|4b)(\\d{4})_rbd_(final|preliminar)\\.xlsx$"
PATRON_JSON_MOTOR    <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
# Navegador: alto por omisión, esperas y condiciones de «el motor dibujó».
ALTO_VENTANA           <- 900L
ESPERA_MAX_S           <- 20
# Bajo este ancho los medidores de s35h y s35i esperaban más tras cargar, hasta
# que el supergrid y las sparklines se asientan.
CORTE_ANGOSTA_PX       <- 640L
ESPERA_CARGA_ANGOSTA_S <- 6
ESPERA_CARGA_ANCHA_S   <- 2
ESPERA_CAMBIO_ANCHO_S  <- 0.6
ESPERA_CLIC_S          <- 0.5
TOL_PX                 <- 0.01   # px CSS: ruido de coma flotante de getBoundingClientRect
JS_ESPERA_COMPARACION  <- "document.querySelectorAll('svg.sparkline-svg circle').length > 0"
JS_ESPERA_PANORAMA     <- "!!document.querySelector('.hero-card')"
# M4
ANCHOS_DESBORDE     <- c(375L, 768L, 1280L)
ANCHO_CONTROL_DESBORDE <- 3000L   # ancho del bloque plantado en el control
# M5
ANCHO_MODAL     <- 375L
ALTO_MODAL      <- 740L
PESTANAS_MODAL  <- c("Establecimiento", "Comuna", "SLEP", "Región", "Nacional", "Grupo personalizado")
MIN_ANCHO_MODAL_CONTROL <- "540px"   # el min-width del modal antes de Q-55
# M6
N_TERRITORIOS    <- 5L                # tope del motor (D35-14)
PESTANA_AGREGAR  <- "SLEP"
ANCHOS_SUPERGRID <- c(375L, 641L, 670L, 700L)
ANCHO_CONTROL_SUPERGRID <- 641L       # primer ancho sobre el corte de 640 px de antes de Q-66
# M7
ANCHO_TOOLTIP <- 375L
ALTO_TOOLTIP  <- 740L
MARGEN_TAPA   <- 4       # px: el punto no puede quedar a menos de esto del tooltip (G3 de s35g)
MARGEN_ABAJO  <- 20      # px: la barra «de abajo» queda con su centro a esto del borde inferior
PATRON_TOOLTIP_DIMS <- "TOOLTIP_DIMS = \\{\\s*desplaz:\\s*([0-9.]+),\\s*margen:\\s*([0-9.]+)\\s*\\}"
CASOS_TOOLTIP <- list(   # caso, columna, fila, elemento, ubicación (G3 de s35g)
  list("spark_ult", "ult", "pri", "spark", "centro"),
  list("barra_ult", "ult", "pri", "barra", "centro"),
  list("spark_pri", "pri", "pri", "spark", "centro"),
  list("barra_pri", "pri", "pri", "barra", "centro"),
  list("barra_abajo_pri", "pri", "ult", "barra", "abajo"),
  list("barra_abajo_ult", "ult", "ult", "barra", "abajo"))
CASOS_TOOLTIP_CONTROL <- "barra_pri"   # el caso que tapaba el punto antes de G3
FRAGMENTO_REGLA_G3 <- "if (!cabeDer && !cabeIzq) {"
# M8
ANCHO_PNG <- 1280L
TOL_TINTA_PX <- 2        # px de PNG
FRAGMENTO_FUENTE_PNG <- "new Blob([svgConFuenteSitio(svgStr)]"
ESPERA_EXPORTAR_S <- 20
# M9 a M11 (D36-1). Esperados de la sonda S1 del encargo
# 20261109_inclusion_resultados_simbologia (línea cc_4b_lect_2025: 55 1194 54 1184),
# un recuento sobre los xlsx y el directorio que no pasa por el pipeline.
ANIO_SIMB         <- 2025L
ESPERADO_M9_INCL  <- c(n_estab = 55L, n_eval = 1194L)
ESPERADO_M9_EXCL  <- c(n_estab = 54L, n_eval = 1184L)
ESPERADO_M10_FILAS <- 1L   # 55 - 54: el establecimiento con simbología en Lectura 2025
ANCHO_CASILLA     <- 375L
ANCHO_CONTROL_CASILLA <- "600px"   # ancho mínimo plantado en la etiqueta para el control de M11
# M13 (D37-8): ancho de la ventana y texto fijo de la nota de la tabla, tras su
# rótulo de años.
ANCHO_NOTA_TRASPASO <- 1280L
TEXTO_NOTA_TRASPASO <- paste0(": los SLEP con año de traspaso posterior al último dato disponible se ",
                              "incluyen con los establecimientos que administran o administrarán desde su traspaso.")

# ---- Informe ---------------------------------------------------------------------

resultados <- new.env(parent = emptyenv())
resultados$filas <- list()

comprobar <- function(id, descripcion, condicion, detalle = "") {
  estado <- if (isTRUE(condicion)) "PASA" else "FALLA"
  resultados$filas[[length(resultados$filas) + 1]] <-
    data.frame(id = id, estado = estado, descripcion = descripcion, detalle = detalle)
  cat(sprintf("%-6s %-5s %s%s\n", id, estado, descripcion,
              if (nzchar(detalle)) paste0(" (", detalle, ")") else ""))
  invisible(isTRUE(condicion))
}

intentar <- function(expr) tryCatch(expr, error = function(e) e)
es_error <- function(x) inherits(x, "error")
mensaje  <- function(x) if (es_error(x)) paste("error:", conditionMessage(x)) else ""

leer_texto <- function(ruta) paste(readLines(ruta, encoding = "UTF-8", warn = FALSE), collapse = "\n")
html <- leer_texto(RUTA_MOTOR)
cat(sprintf("Motor: %s (%d caracteres)\n\n", RUTA_MOTOR, nchar(html)))

# Escribe en tempdir() una copia del motor con `buscar` (que debe aparecer una
# sola vez) cambiado por `reemplazo`, y devuelve su ruta.
motor_de_control <- function(buscar, reemplazo) {
  pos <- gregexpr(buscar, html, fixed = TRUE)[[1]]
  if (length(pos) != 1L || pos[1] < 0) {
    stop("el fragmento a cambiar no aparece una sola vez en el motor: ", buscar)
  }
  ruta <- tempfile(fileext = ".html")
  writeBin(charToRaw(enc2utf8(paste0(
    substr(html, 1L, pos - 1L), reemplazo, substr(html, pos + nchar(buscar), nchar(html))
  ))), ruta)
  ruta
}
# Aplica `f` a un motor de control (motor_de_control()) y lo borra al terminar.
con_control <- function(buscar, reemplazo, f) {
  ruta_ctl <- motor_de_control(buscar, reemplazo)
  on.exit(unlink(ruta_ctl), add = TRUE)
  f(ruta_ctl)
}

# ---- Navegador (chromote) ----------------------------------------------------------

js <- function(s, expr, await = TRUE) {
  r <- s$Runtime$evaluate(expr, returnByValue = TRUE, awaitPromise = await)
  if (!is.null(r$exceptionDetails)) {
    stop("JavaScript: ", r$exceptionDetails$exception$description %||% r$exceptionDetails$text)
  }
  r$result$value
}
`%||%` <- function(a, b) if (is.null(a)) b else a
js_json <- function(s, expr) jsonlite::fromJSON(js(s, expr), simplifyVector = TRUE)
cuadro <- function(s) js(s, "new Promise(r => requestAnimationFrame(() => requestAnimationFrame(() => r(true))))")
esperar <- function(s, expr, max_s = ESPERA_MAX_S) {
  t0 <- Sys.time()
  repeat {
    if (isTRUE(tryCatch(js(s, expr), error = function(e) FALSE))) return(invisible(TRUE))
    if (as.numeric(difftime(Sys.time(), t0, units = "secs")) > max_s) stop("tiempo agotado esperando: ", expr)
    Sys.sleep(0.1)
  }
}
# Ventana de `ancho` × `alto` px CSS, escala 1, no móvil y barras de
# desplazamiento ocultas: Chrome sin interfaz reserva 15 px para una barra
# clásica, y macOS usa barras superpuestas, que no restan ancho.
fijar_ventana <- function(s, ancho, alto) {
  s$Emulation$setScrollbarsHidden(hidden = TRUE)
  s$Emulation$setDeviceMetricsOverride(width = as.integer(ancho), height = as.integer(alto),
                                       deviceScaleFactor = 1, mobile = FALSE)
  invisible(s)
}
cambiar_ancho <- function(s, ancho, alto) {
  fijar_ventana(s, ancho, alto); cuadro(s); Sys.sleep(ESPERA_CAMBIO_ANCHO_S); cuadro(s)
}
# Abre `ruta` (con `hash`) a un tamaño dado y espera a que el motor dibuje y
# cargue sus fuentes. Hay que cerrarla con s$close().
abrir_motor <- function(ruta, ancho, alto = ALTO_VENTANA, hash = "", esperar_js = JS_ESPERA_COMPARACION) {
  if (!requireNamespace("chromote", quietly = TRUE)) stop("falta el paquete chromote")
  s <- chromote::ChromoteSession$new(width = as.integer(ancho), height = as.integer(alto))
  ok <- FALSE
  on.exit(if (!ok) try(s$close(), silent = TRUE), add = TRUE)
  fijar_ventana(s, ancho, alto)
  cargada <- s$Page$loadEventFired(wait_ = FALSE)
  s$Page$navigate(paste0("file://", normalizePath(ruta, mustWork = TRUE), hash), wait_ = FALSE)
  s$wait_for(cargada)
  esperar(s, esperar_js)
  js(s, "document.fonts.ready.then(() => true)")
  Sys.sleep(if (ancho <= CORTE_ANGOSTA_PX) ESPERA_CARGA_ANGOSTA_S else ESPERA_CARGA_ANCHA_S)
  cuadro(s)
  ok <- TRUE
  s
}
con_motor <- function(ruta, ancho, alto, f, ...) {
  s <- abrir_motor(ruta, ancho, alto, ...)
  on.exit(try(s$close(), silent = TRUE), add = TRUE)
  f(s)
}
# Clic real (Input.dispatchMouseEvent) en un punto de la ventana.
mover <- function(s, x, y) { s$Input$dispatchMouseEvent(type = "mouseMoved", x = x, y = y); cuadro(s) }
clic <- function(s, x, y) {
  s$Input$dispatchMouseEvent(type = "mouseMoved", x = x, y = y)
  s$Input$dispatchMouseEvent(type = "mousePressed", x = x, y = y, button = "left", clickCount = 1L)
  s$Input$dispatchMouseEvent(type = "mouseReleased", x = x, y = y, button = "left", clickCount = 1L)
  cuadro(s)
}

# ---- M1. Sin carga por red ---------------------------------------------------------

contar_red <- function(texto) {
  vapply(PATRONES_RED, function(p) length(regmatches(texto, gregexpr(p, texto, perl = TRUE))[[1]]), integer(1))
}
m1_real <- contar_red(html)
m1_ctl  <- contar_red(paste0('<script src="https://x.y/z.js"></script>',
                             '<style>a{background:url(http://x.y/f.png)}</style>'))
m1_ok_real <- all(m1_real == 0L)
m1_ctl_detecta <- all(m1_ctl >= 1L)
comprobar(
  "M1", "El motor no carga nada por red",
  m1_ok_real && m1_ctl_detecta,
  sprintf("src=//: %d, url(http: %d; control con un <script src=\"https://…\"> y un url(http://…) plantados: %d y %d, %s",
          m1_real[["src"]], m1_real[["url"]], m1_ctl[["src"]], m1_ctl[["url"]],
          if (m1_ctl_detecta) "FALLA, detectado" else "no detectado")
)

# ---- M2. Ningún marcador del proyecto sin sustituir ---------------------------------

marcadores <- sort(unique(unlist(lapply(FUENTES_MARCADORES, function(r) {
  t <- leer_texto(r); regmatches(t, gregexpr(PATRON_MARCADOR, t))[[1]]
}))))
patrones_resto <- c(PATRON_ANIO_RESTO = PATRON_ANIO_RESTO, PATRON_SITIO_RESTO = PATRON_SITIO_RESTO)
marcadores_en <- function(texto) {
  c(marcadores[vapply(marcadores, function(m) grepl(m, texto, fixed = TRUE), logical(1))],
    names(patrones_resto)[vapply(patrones_resto, function(p) grepl(p, texto), logical(1))])
}
m2_real <- marcadores_en(html)
m2_ctl  <- marcadores_en("__JSON_DATA__ __ANIO_MIN_ __HREF_X__")
ajenos <- table(regmatches(html, gregexpr(PATRON_MARCADOR, html))[[1]])
ajenos <- ajenos[!names(ajenos) %in% marcadores]
m2_ctl_detecta <- all(c("__JSON_DATA__", "PATRON_ANIO_RESTO", "PATRON_SITIO_RESTO") %in% m2_ctl)
comprobar(
  "M2", "Ningún marcador del proyecto queda sin sustituir (lista leída de la plantilla, el fragmento y 10_html.R)",
  length(marcadores) > 0 && length(m2_real) == 0 && m2_ctl_detecta,
  sprintf("%d marcadores de las fuentes y 2 patrones de resto; en el motor: %s; control con __JSON_DATA__, __ANIO_MIN_ y __HREF_X__ plantados: %s; ajenos presentes, fuera de la lista: %s",
          length(marcadores), if (length(m2_real)) paste(m2_real, collapse = ", ") else "ninguno",
          if (m2_ctl_detecta) paste("FALLA, detectados", paste(m2_ctl, collapse = ", ")) else "no detectado",
          if (length(ajenos)) paste(sprintf("%s %d", names(ajenos), as.integer(ajenos)), collapse = ", ") else "ninguno")
)

# ---- M3. meta$anios sale de los nombres de archivo -----------------------------------

extraer_json_motor <- function(texto) {
  m <- regmatches(texto, gregexpr(PATRON_JSON_MOTOR, texto))[[1]]
  if (length(m) != 1L) stop("se esperaba un bloque de datos en el motor; hay ", length(m))
  t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON_JSON_MOTOR, "\\1", m)), type = "gzip"))
  Encoding(t) <- "UTF-8"
  jsonlite::fromJSON(t, simplifyVector = FALSE)
}
# Las bases anteriores a 2014 no están en el repositorio: sus años salen de los
# nombres de MD5_BASES_HISTORICAS (D40-2).
nombres_xlsx <- basename(list.files(CARPETA_SIMCE, pattern = "\\.xlsx$", recursive = TRUE))
anios_archivos <- sort(unique(as.integer(sub(PATRON_ARCHIVO_SIMCE, "\\2",
                                             grep(PATRON_ARCHIVO_SIMCE, nombres_xlsx, value = TRUE)))))
anios_historicos <- as.integer(sub(PATRON_BASE_HISTORICA, "\\2", names(MD5_BASES_HISTORICAS)))
anios_archivos <- sort(union(anios_archivos, anios_historicos[anios_historicos >= ANIO_INICIO]))
anios_esperados <- setdiff(anios_archivos, ANIOS_SIN_SIMCE)
anios_correctos <- function(a) identical(as.integer(a), anios_esperados) && !any(a %in% ANIOS_SIN_SIMCE)
meta_motor <- intentar(extraer_json_motor(html)$meta)
m3_anios <- if (es_error(meta_motor)) integer() else as.integer(unlist(meta_motor$anios))
m3_ctl <- list(sin_simce = sort(c(m3_anios, ANIOS_SIN_SIMCE[1])), falta = utils::head(m3_anios, -1))
m3_ctl_detecta <- !anios_correctos(m3_ctl$sin_simce) && !anios_correctos(m3_ctl$falta)
comprobar(
  "M3", "meta$anios es la lista de años de los nombres de archivo de las bases desde ANIO_INICIO, sin ANIOS_SIN_SIMCE",
  !es_error(meta_motor) && length(anios_esperados) > 0 && anios_correctos(m3_anios) && m3_ctl_detecta,
  sprintf("%d xlsx, años %s; meta$anios %s%s; control con %d agregado y con el último quitado: %s",
          length(nombres_xlsx), paste(anios_esperados, collapse = ", "),
          if (length(m3_anios)) paste(m3_anios, collapse = ", ") else "(vacío)", mensaje(meta_motor),
          ANIOS_SIN_SIMCE[1], if (m3_ctl_detecta) "FALLA, detectado" else "no detectado")
)

# ---- M4. Sin desborde horizontal a 375, 768 y 1280 px --------------------------------

JS_DESBORDE <- paste0("JSON.stringify({sw: document.documentElement.scrollWidth, ",
                      "cw: document.documentElement.clientWidth, vw: window.innerWidth})")
JS_PLANTAR_DESBORDE <- sprintf(paste0(
  "(() => { const d = document.createElement('div'); d.id = 'control-desborde'; ",
  "d.style.cssText = 'width:%dpx;height:1px'; document.body.appendChild(d); return true; })()"),
  ANCHO_CONTROL_DESBORDE)
JS_QUITAR_DESBORDE <- "(() => { document.getElementById('control-desborde').remove(); return true; })()"
desborda <- function(m) m$sw > m$vw || m$sw > m$cw
m4 <- list(); m4_ctl <- NULL
for (vista in c("comparacion", "panorama", "alertas")) {
  for (ancho in ANCHOS_DESBORDE) {
    r <- intentar(con_motor(RUTA_MOTOR, ancho, ALTO_VENTANA, function(s) {
      m <- js_json(s, JS_DESBORDE)
      if (vista == "comparacion" && ancho == min(ANCHOS_DESBORDE)) {
        js(s, JS_PLANTAR_DESBORDE); cuadro(s)
        m4_ctl <<- js_json(s, JS_DESBORDE)
        js(s, JS_QUITAR_DESBORDE)
      }
      m
    }, hash = switch(vista, panorama = "#panorama", alertas = "#alertas", ""),
       esperar_js = switch(vista, panorama = JS_ESPERA_PANORAMA,
                           alertas = "!!document.querySelector('.aa-res p')", JS_ESPERA_COMPARACION)))
    m4[[length(m4) + 1]] <- list(vista = vista, ancho = ancho, m = r)
  }
}
m4_desc <- vapply(m4, function(x) {
  if (es_error(x$m)) sprintf("%s %d: %s", x$vista, x$ancho, mensaje(x$m))
  else sprintf("%s %d: %d/%d", x$vista, x$ancho, x$m$sw, x$m$vw)
}, character(1))
m4_ok_real <- all(vapply(m4, function(x) !es_error(x$m) && !desborda(x$m), logical(1)))
m4_ctl_detecta <- !is.null(m4_ctl) && desborda(m4_ctl)
comprobar(
  "M4", "Sin desborde horizontal en #comparacion, #panorama y #alertas a 375, 768 y 1280 px (scrollWidth del documento = ancho de la ventana)",
  m4_ok_real && m4_ctl_detecta,
  sprintf("%s; control con un bloque de %d px plantado (comparacion %d): %s",
          paste(m4_desc, collapse = "; "), ANCHO_CONTROL_DESBORDE, min(ANCHOS_DESBORDE),
          if (is.null(m4_ctl)) "sin medida" else sprintf("%d/%d, %s", m4_ctl$sw, m4_ctl$vw,
                                                          if (m4_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M5. El modal cabe en la ventana a 375 px ------------------------------------------

# Elementos del modal (el .modal y sus descendientes con caja) cuya caja visible
# (recortada por los antepasados del modal que recortan su desborde) sale de la
# ventana; una caja recortada del todo (oculta en un contenedor con
# desplazamiento) no cuenta. Pie: «Cancelar» y «Agregar…» dentro del modal y de
# la ventana. Medidor de M1 del encargo s35h.
JS_MODAL <- sprintf("(() => {
  const TOL = %s, vw = window.innerWidth, vh = window.innerHeight;
  const modal = document.querySelector('.modal');
  if (!modal) return JSON.stringify({ modal: false });
  const recorte = (e) => {
    const r = e.getBoundingClientRect(); let x0 = r.left, x1 = r.right, y0 = r.top, y1 = r.bottom;
    for (let p = e.parentElement; p && modal.contains(p); p = p.parentElement) {
      const cs = getComputedStyle(p);
      if (cs.overflowX !== 'visible' || cs.overflowY !== 'visible') {
        const q = p.getBoundingClientRect();
        if (cs.overflowX !== 'visible') { x0 = Math.max(x0, q.left); x1 = Math.min(x1, q.right); }
        if (cs.overflowY !== 'visible') { y0 = Math.max(y0, q.top); y1 = Math.min(y1, q.bottom); }
      }
    }
    return { x0, x1, vacio: x1 - x0 <= 0 || y1 - y0 <= 0 };
  };
  let n = 0, fuera = 0;
  for (const e of [modal, ...modal.querySelectorAll('*')]) {
    const r = e.getBoundingClientRect();
    if ((r.width === 0 && r.height === 0) || getComputedStyle(e).display === 'none') continue;
    n++; const v = recorte(e);
    if (!v.vacio && (v.x0 < -TOL || v.x1 > vw + TOL)) fuera++;
  }
  const m = modal.getBoundingClientRect();
  const pie = Array.from(document.querySelectorAll('.modal-footer .btn')).map(b => { const r = b.getBoundingClientRect();
    return r.left >= m.left - TOL && r.right <= m.right + TOL && r.top >= m.top - TOL && r.bottom <= m.bottom + TOL &&
           r.left >= -TOL && r.right <= vw + TOL && r.top >= -TOL && r.bottom <= vh + TOL; });
  return JSON.stringify({ modal: true, n, fuera, pie_ok: pie.length === 2 && pie.every(x => x),
                          izq: m.left, der: m.right });
})()", TOL_PX)
js_pestana <- function(p) sprintf("Array.from(document.querySelectorAll('.modal .modal-tab')).find(b => b.textContent.trim() === %s)",
                                  jsonlite::toJSON(p, auto_unbox = TRUE))
abrir_modal <- function(s) {
  js(s, "window.scrollTo(0, 0)"); cuadro(s)
  js(s, "document.querySelector('.entities-actions .btn-primary').click()")
  esperar(s, "!!document.querySelector('.modal .modal-tab')", 10)
  Sys.sleep(ESPERA_CLIC_S); cuadro(s)
}
m5_ctl <- NULL
m5 <- intentar(con_motor(RUTA_MOTOR, ANCHO_MODAL, ALTO_MODAL, function(s) {
  abrir_modal(s)
  filas <- lapply(PESTANAS_MODAL, function(p) {
    q <- js_pestana(p)
    js(s, sprintf("%s.scrollIntoView({ block: 'nearest', inline: 'nearest' })", q)); cuadro(s)
    c0 <- js_json(s, sprintf("(() => { const r = %s.getBoundingClientRect(); return JSON.stringify({ x: r.left + r.width / 2, y: r.top + r.height / 2 }); })()", q))
    en_ventana <- c0$x >= 0 && c0$x <= ANCHO_MODAL && c0$y >= 0 && c0$y <= ALTO_MODAL
    if (en_ventana) clic(s, c0$x, c0$y)
    Sys.sleep(ESPERA_CLIC_S); cuadro(s)
    m <- js_json(s, JS_MODAL)
    data.frame(pestana = p, activa = isTRUE(js(s, sprintf("%s.classList.contains('is-active')", q))),
               fuera = m$fuera, pie_ok = isTRUE(m$pie_ok), izq = round(m$izq, 2), der = round(m$der, 2))
  })
  # Control: el min-width de antes de Q-55, plantado en la página abierta.
  js(s, sprintf("document.querySelector('.modal').style.minWidth = '%s'", MIN_ANCHO_MODAL_CONTROL)); cuadro(s)
  m5_ctl <<- js_json(s, JS_MODAL)
  js(s, "document.querySelector('.modal').style.minWidth = ''")
  do.call(rbind, filas)
}))
m5_ok_real <- !es_error(m5) && nrow(m5) == length(PESTANAS_MODAL) &&
  all(m5$activa) && all(m5$fuera == 0) && all(m5$pie_ok)
m5_ctl_detecta <- !is.null(m5_ctl) && isTRUE(m5_ctl$fuera > 0)
comprobar(
  "M5", "El modal «Agregar territorio» cabe en la ventana a 375 px en sus 6 pestañas",
  m5_ok_real && m5_ctl_detecta,
  if (es_error(m5)) mensaje(m5) else sprintf(
    "pestañas activas tras el clic %d/%d; elementos fuera de la ventana %s; pie visible %d/%d; modal de %.2f a %.2f px; control con min-width %s plantado: %s",
    sum(m5$activa), nrow(m5), paste(m5$fuera, collapse = ", "), sum(m5$pie_ok), nrow(m5),
    min(m5$izq), max(m5$der), MIN_ANCHO_MODAL_CONTROL,
    if (is.null(m5_ctl)) "sin medida" else sprintf("%d elementos fuera, %s", m5_ctl$fuera,
                                                    if (m5_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M6. Con 5 territorios, ningún texto del supergrid sale de su celda ------------------

# Nodos de texto HTML del supergrid (fuera de los SVG) con alguna caja de línea
# que sale de su celda (el hijo directo de .supergrid que lo contiene). Medidor
# de M2 del encargo s35h y M5 de s35i.
JS_SUPERGRID <- sprintf("(() => {
  const TOL = %s, sg = document.querySelector('.supergrid');
  const celdaDe = (n) => { let e = n.parentElement; while (e && e.parentElement !== sg) e = e.parentElement; return e; };
  const w = document.createTreeWalker(sg, NodeFilter.SHOW_TEXT); const rg = document.createRange();
  let textos = 0; const fuera = [];
  for (let n = w.nextNode(); n; n = w.nextNode()) {
    if (!n.textContent.trim() || n.parentElement.closest('svg')) continue;
    const c = celdaDe(n); if (!c) continue;
    const cr = c.getBoundingClientRect(); rg.selectNodeContents(n); textos++;
    let sobra = -1e9, sale = false;
    for (const q of Array.from(rg.getClientRects()).filter(q => q.width > 0)) {
      if (q.right > cr.right + TOL || q.left < cr.left - TOL) sale = true;
      sobra = Math.max(sobra, q.right - cr.right);
    }
    if (sale) fuera.push(n.textContent.trim().slice(0, 30) + ' (+' + sobra.toFixed(2) + ')');
  }
  return JSON.stringify({ textos, fuera, vw: innerWidth,
    territorios: document.querySelectorAll('.supergrid-entity-head').length,
    nombres: Array.from(document.querySelectorAll('.sg-ent-name')).map(e => e.textContent).join(' | ') });
})()", TOL_PX)
# Agrega territorios hasta `n` por el modal, pestaña PESTANA_AGREGAR, con las
# primeras casillas habilitadas (el camino de los medidores de s35h y s35i).
fijar_territorios <- function(s, n) {
  n0 <- js(s, "document.querySelectorAll('.supergrid-entity-head').length")
  if (n > n0) {
    abrir_modal(s)
    js(s, sprintf("%s.click()", js_pestana(PESTANA_AGREGAR)))
    esperar(s, "document.querySelectorAll('.modal .check-row input').length > 0", 10); cuadro(s)
    js(s, sprintf("(() => { const c = Array.from(document.querySelectorAll('.modal .check-row input')).filter(i => !i.disabled && !i.checked).slice(0, %d); c.forEach(i => i.click()); return c.length; })()", n - n0))
    cuadro(s); Sys.sleep(ESPERA_CLIC_S)
    js(s, "Array.from(document.querySelectorAll('.modal .btn')).find(b => /Agregar al an/.test(b.textContent)).click()")
    cuadro(s); Sys.sleep(ESPERA_CLIC_S)
  }
  esperar(s, sprintf("document.querySelectorAll('.supergrid-entity-head').length === %d", n), 10)
  Sys.sleep(ESPERA_CARGA_ANCHA_S); cuadro(s)
}
m6_ctl <- NULL
m6 <- intentar(con_motor(RUTA_MOTOR, ANCHOS_SUPERGRID[1], ALTO_VENTANA, function(s) {
  fijar_territorios(s, N_TERRITORIOS)
  filas <- lapply(ANCHOS_SUPERGRID, function(w) {
    cambiar_ancho(s, w, ALTO_VENTANA)
    m <- js_json(s, JS_SUPERGRID)
    if (w == ANCHO_CONTROL_SUPERGRID) {
      # Control: el supergrid sin su ancho mínimo de columna (antes de Q-66, sobre 640 px).
      js(s, "document.documentElement.style.setProperty('--supergrid-col-min', '0px')"); cuadro(s)
      m6_ctl <<- js_json(s, JS_SUPERGRID)
      js(s, "document.documentElement.style.removeProperty('--supergrid-col-min')"); cuadro(s)
    }
    data.frame(ancho = w, vw = m$vw, territorios = m$territorios, textos = m$textos,
               salen = length(m$fuera), fuera = paste(m$fuera, collapse = "; "), nombres = m$nombres)
  })
  do.call(rbind, filas)
}))
m6_ok_real <- !es_error(m6) && nrow(m6) == length(ANCHOS_SUPERGRID) &&
  all(m6$territorios == N_TERRITORIOS) && all(m6$vw == ANCHOS_SUPERGRID) && all(m6$salen == 0)
m6_ctl_detecta <- !is.null(m6_ctl) && length(m6_ctl$fuera) > 0
comprobar(
  "M6", "Con 5 territorios, ningún texto del supergrid sale de su celda a 375, 641, 670 y 700 px",
  m6_ok_real && m6_ctl_detecta,
  if (es_error(m6)) mensaje(m6) else sprintf(
    "%s; territorios %s; control sin ancho mínimo de columna a %d px: %s",
    paste(sprintf("%d px: %d territorios, %d de %d textos fuera%s", m6$ancho, m6$territorios, m6$salen, m6$textos,
                  ifelse(nzchar(m6$fuera), paste0(" [", m6$fuera, "]"), "")), collapse = "; "),
    m6$nombres[1], ANCHO_CONTROL_SUPERGRID,
    if (is.null(m6_ctl)) "sin medida" else sprintf("%d textos fuera (%s), %s", length(m6_ctl$fuera),
                                                    paste(m6_ctl$fuera, collapse = "; "),
                                                    if (m6_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M7. A 375 px, el tooltip no tapa el punto ------------------------------------------

# Casos de G3 del encargo s35g (medidor tt_g3.R): el punto de sparkline y la barra
# más a la derecha de la tarjeta de la primera y de la última columna, y la barra
# de una tarjeta de la última fila puesta junto al borde inferior; en hover y en
# clic. El punto (ptX, ptY) es el del evento que recibe el SVG.
JS_PREP_TOOLTIP <- "(() => {
  window.__TT = { ultimo: null };
  ['mouseover', 'click'].forEach(tipo => document.addEventListener(tipo, e => {
    const svg = e.target && e.target.closest ? e.target.closest('svg') : null;
    if (!svg) return;
    const r = svg.getBoundingClientRect();
    window.__TT.ultimo = { ptX: r.left + (e.offsetX !== undefined ? e.offsetX : e.layerX),
                           ptY: r.top + (e.offsetY !== undefined ? e.offsetY : e.layerY) };
  }, true));
  const celdas = () => {
    const cs = Array.from(document.querySelectorAll('.chart-cell:not(.is-empty)'))
      .filter(c => c.querySelector('svg.sparkline-svg') && c.querySelector('svg.bars-svg'));
    const L = [...new Set(cs.map(c => Math.round(c.getBoundingClientRect().left)))].sort((a, b) => a - b);
    const T = [...new Set(cs.map(c => Math.round(c.getBoundingClientRect().top + scrollY)))].sort((a, b) => a - b);
    return cs.map(c => ({ c, col: L.indexOf(Math.round(c.getBoundingClientRect().left)),
                          fila: T.indexOf(Math.round(c.getBoundingClientRect().top + scrollY)), ncol: L.length }));
  };
  const activos = (celda, tipo) => {
    const sel = tipo === 'spark' ? 'svg.sparkline-svg circle' : 'svg.bars-svg rect';
    return Array.from(celda.querySelectorAll(sel)).filter(e => e.style.cursor === 'pointer')
      .sort((a, b) => a.getBoundingClientRect().left - b.getBoundingClientRect().left ||
                      b.getBoundingClientRect().height - a.getBoundingClientRect().height);
  };
  window.__TTsel = (col, fila, tipo, modo, margenAbajo) => {
    const cs = celdas(); const ci = col === 'pri' ? 0 : cs[0].ncol - 1;
    const filas = cs.filter(x => x.col === ci).map(x => x.fila);
    const fi = fila === 'pri' ? Math.min(...filas) : Math.max(...filas);
    const celda = cs.find(x => x.col === ci && x.fila === fi).c;
    const els = activos(celda, tipo); const el = els[els.length - 1];
    // Desde Q-34 (s35h), bajo 670 px el supergrid se desplaza en horizontal dentro
    // de sí mismo: la celda se trae primero a la vista y después se ubica en vertical.
    if (modo === 'centro') celda.scrollIntoView({ block: 'center' });
    else { celda.scrollIntoView({ block: 'nearest', inline: 'nearest' });
           const r = el.getBoundingClientRect();
           window.scrollBy(0, (r.top + r.height / 2) - (document.documentElement.clientHeight - margenAbajo)); }
    const r = el.getBoundingClientRect(); const x = r.left + r.width / 2, y = r.top + r.height / 2;
    return JSON.stringify({ x, y, hit: document.elementFromPoint(x, y) === el });
  };
  window.__TTleer = () => {
    const t = document.getElementById('global-tooltip'); const r = t.getBoundingClientRect(); const u = window.__TT.ultimo || {};
    return JSON.stringify({ disp: t.style.display, l: r.left, t: r.top, r: r.right, b: r.bottom,
      cw: document.documentElement.clientWidth, ch: document.documentElement.clientHeight,
      ptX: u.ptX ?? null, ptY: u.ptY ?? null });
  };
  return true;
})()"
dims_tooltip <- regmatches(html, regexec(PATRON_TOOLTIP_DIMS, html))[[1]]
MARGEN_TOOLTIP <- if (length(dims_tooltip) == 3L) as.numeric(dims_tooltip[3]) else NA_real_
medir_tooltip <- function(ruta, casos) {
  con_motor(ruta, ANCHO_TOOLTIP, ALTO_TOOLTIP, function(s) {
    js(s, JS_PREP_TOOLTIP)
    filas <- list()
    for (cs in casos) for (accion in c("hover", "clic")) {
      mover(s, 4, ALTO_TOOLTIP / 2)                     # posición neutra: margen izquierdo
      p <- js_json(s, sprintf("window.__TTsel('%s', '%s', '%s', '%s', %d)", cs[[2]], cs[[3]], cs[[4]], cs[[5]], MARGEN_ABAJO))
      cuadro(s)
      if (accion == "hover") mover(s, p$x, p$y) else clic(s, p$x, p$y)
      m <- js_json(s, "window.__TTleer()")
      desfijado <- TRUE
      if (accion == "clic") {                           # desfija con un clic en el velo
        clic(s, 4, ALTO_TOOLTIP / 2); Sys.sleep(ESPERA_CLIC_S / 2)
        desfijado <- !identical(js_json(s, "window.__TTleer()")$disp, "block")
      }
      visible <- identical(m$disp, "block") && !is.null(m$ptX)
      filas[[length(filas) + 1]] <- data.frame(
        caso = cs[[1]], accion = accion, hit = isTRUE(p$hit), visible = visible, desfijado = desfijado,
        dentro = visible && m$l >= MARGEN_TOOLTIP - TOL_PX && m$r <= m$cw - MARGEN_TOOLTIP + TOL_PX &&
          m$t >= MARGEN_TOOLTIP - TOL_PX && m$b <= m$ch - MARGEN_TOOLTIP + TOL_PX,
        tapa = visible && m$ptX >= m$l - MARGEN_TAPA && m$ptX <= m$r + MARGEN_TAPA &&
          m$ptY >= m$t - MARGEN_TAPA && m$ptY <= m$b + MARGEN_TAPA)
    }
    do.call(rbind, filas)
  })
}
m7 <- intentar(medir_tooltip(RUTA_MOTOR, CASOS_TOOLTIP))
m7_ctl <- intentar(con_control(FRAGMENTO_REGLA_G3, "if (false) {", function(r) {
  medir_tooltip(r, Filter(function(cs) cs[[1]] %in% CASOS_TOOLTIP_CONTROL, CASOS_TOOLTIP))
}))
m7_ok_real <- !is.na(MARGEN_TOOLTIP) && !es_error(m7) && nrow(m7) == 2L * length(CASOS_TOOLTIP) &&
  all(m7$hit) && all(m7$visible) && all(m7$desfijado) && all(m7$dentro) && !any(m7$tapa)
m7_ctl_detecta <- !es_error(m7_ctl) && any(m7_ctl$tapa)
comprobar(
  "M7", "A 375 px, el tooltip no tapa el punto en los 12 casos de G3 y queda dentro de la ventana",
  m7_ok_real && m7_ctl_detecta,
  sprintf("%s; control sin la regla de G3 (%s → if (false) {), %s: %s",
          if (es_error(m7)) mensaje(m7) else sprintf(
            "margen de TOOLTIP_DIMS %s; %d casos, con acierto %d, tooltip visible %d, desfijado tras el clic %d, dentro %d, tapan %d%s",
            MARGEN_TOOLTIP, nrow(m7), sum(m7$hit), sum(m7$visible), sum(m7$desfijado), sum(m7$dentro), sum(m7$tapa),
            if (any(m7$tapa)) paste0(" [", paste(m7$caso[m7$tapa], m7$accion[m7$tapa], collapse = ", "), "]") else ""),
          FRAGMENTO_REGLA_G3, CASOS_TOOLTIP_CONTROL,
          if (es_error(m7_ctl)) mensaje(m7_ctl) else sprintf(
            "tapan %d de %d, %s", sum(m7_ctl$tapa), nrow(m7_ctl), if (m7_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M8. El PNG exportado del supergrid usa gobCL-sitio ------------------------------------

# Medidor de M4 del encargo s35h: se guarda cada Blob que crea la página (el SVG
# interno que se rasteriza y el PNG), se rasteriza el SVG interno sin el <text> de
# referencia y la caja de los píxeles distintos es la tinta de ese texto en el PNG;
# se compara con la tinta del mismo texto dibujado en un lienzo con gobCL-sitio y
# con system-ui.
JS_GANCHO <- "(() => { if (window.__blobs) return true; window.__blobs = [];
  const o = URL.createObjectURL.bind(URL);
  URL.createObjectURL = (b) => { window.__blobs.push(b); return o(b); };
  window.__dialogos = []; window.alert = (m) => { window.__dialogos.push(String(m)); };
  return true; })()"
JS_AYUDAS_PNG <- "(() => {
  window.__rasterizar = (svgStr, W, H, esc) => new Promise((res, rej) => {
    const u = URL.createObjectURL(new Blob([svgStr], { type: 'image/svg+xml;charset=utf-8' }));
    const img = new Image();
    img.onload = async () => { try { if (img.decode) await img.decode(); } catch (e) {}
      const c = document.createElement('canvas'); c.width = W * esc; c.height = H * esc;
      const x = c.getContext('2d'); x.scale(esc, esc); x.drawImage(img, 0, 0, W, H);
      res(x.getImageData(0, 0, c.width, c.height)); };
    img.onerror = () => rej('onerror'); img.src = u; });
  window.__pixeles = async (blob) => { const bm = await createImageBitmap(blob);
    const c = document.createElement('canvas'); c.width = bm.width; c.height = bm.height;
    const x = c.getContext('2d'); x.drawImage(bm, 0, 0); return x.getImageData(0, 0, c.width, c.height); };
  window.__cajaDif = (A, B, v) => { let x0 = 1e9, x1 = -1, n = 0; const w = A.width;
    for (let i = 0; i < A.data.length; i += 4) {
      if (A.data[i] !== B.data[i] || A.data[i + 1] !== B.data[i + 1] || A.data[i + 2] !== B.data[i + 2] || A.data[i + 3] !== B.data[i + 3]) {
        const p = i / 4, x = p % w, y = (p - x) / w;
        if (x < v.x0 || x > v.x1 || y < v.y0 || y > v.y1) continue;
        n++; if (x < x0) x0 = x; if (x > x1) x1 = x; } }
    return n ? { n, ancho: x1 - x0 + 1 } : { n: 0 }; };
  window.__tinta = (texto, peso, tam, familia, esc) => {
    const c = document.createElement('canvas'); c.width = Math.ceil(texto.length * tam * 1.2 * esc) + 40; c.height = Math.ceil(tam * 2 * esc);
    const x = c.getContext('2d'); x.fillStyle = '#fff'; x.fillRect(0, 0, c.width, c.height);
    x.scale(esc, esc); x.fillStyle = '#000'; x.font = peso + ' ' + tam + 'px ' + familia; x.textBaseline = 'alphabetic';
    x.fillText(texto, 10, tam * 1.3);
    const d = x.getImageData(0, 0, c.width, c.height).data; let x0 = 1e9, x1 = -1;
    for (let i = 0; i < d.length; i += 4) if (d[i] < 255 || d[i + 1] < 255 || d[i + 2] < 255) { const xx = (i / 4) % c.width; if (xx < x0) x0 = xx; if (xx > x1) x1 = xx; }
    return x1 - x0 + 1; };
  return true; })()"
JS_MEDIR_PNG <- "(async (iPng, iSvg) => {
  const png = window.__blobs[iPng], svgTxt = await window.__blobs[iSvg].text();
  const doc = new DOMParser().parseFromString(svgTxt, 'image/svg+xml'); const raiz = doc.documentElement;
  const W = +raiz.getAttribute('width'), H = +raiz.getAttribute('height');
  const A = await window.__pixeles(png); const esc = A.width / W;
  const textos = Array.from(doc.querySelectorAll('text'));
  const nombres = Array.from(document.querySelectorAll('.sg-ent-name')).map(e => e.textContent);
  const largo = nombres.slice().sort((a, b) => b.length - a.length)[0];
  const ref = { nombre: textos.find(t => t.textContent === largo && t.getAttribute('font-weight') === '800'), titulo: textos[0] };
  const res = [];
  for (const [rol, t] of Object.entries(ref)) {
    if (!t) { res.push({ rol, falta: true }); continue; }
    const tam = +t.getAttribute('font-size'), peso = t.getAttribute('font-weight') || '400', texto = t.textContent;
    const vivo = document.importNode(raiz, true); vivo.style.cssText = 'position:absolute;left:0;top:0;visibility:hidden';
    document.body.appendChild(vivo); const tv = vivo.querySelectorAll('text')[textos.indexOf(t)];
    const bb = tv.getBBox(), ctm = tv.getCTM();
    const ven = { x0: Math.floor((ctm.e + bb.x - tam) * esc), x1: Math.ceil((ctm.e + bb.x + 1.6 * bb.width + tam) * esc),
                  y0: Math.floor((ctm.f + bb.y - tam / 2) * esc), y1: Math.ceil((ctm.f + bb.y + bb.height + tam / 2) * esc) };
    vivo.remove();
    const padre = t.parentNode, sig = t.nextSibling; padre.removeChild(t);
    const B = await window.__rasterizar(new XMLSerializer().serializeToString(doc), W, H, esc);
    padre.insertBefore(t, sig);
    const caja = window.__cajaDif(A, B, ven);
    await document.fonts.load(peso + ' ' + tam + 'px \"gobCL-sitio\"');
    res.push({ rol, texto, png: caja.n ? caja.ancho : null,
               gob: window.__tinta(texto, peso, tam, '\"gobCL-sitio\"', esc), sys: window.__tinta(texto, peso, tam, 'system-ui', esc) });
  }
  return JSON.stringify(res);
})"
tipos_blob <- function(s) unlist(js(s, "window.__blobs.map(b => b.type)"))
medir_png <- function(ruta) {
  con_motor(ruta, ANCHO_PNG, ALTO_VENTANA, function(s) {
    js(s, JS_GANCHO); js(s, JS_AYUDAS_PNG)
    js(s, "document.querySelector('.icon-export[aria-label=\"Exportar PNG\"]').click()")
    t0 <- Sys.time()
    repeat {
      ti <- tipos_blob(s)
      if (any(startsWith(ti, "image/png"))) break
      if (as.numeric(difftime(Sys.time(), t0, units = "secs")) > ESPERA_EXPORTAR_S) stop("sin PNG tras «Exportar PNG»")
      Sys.sleep(0.2)
    }
    ti <- tipos_blob(s)
    i_png <- which(startsWith(ti, "image/png"))[1] - 1L
    i_svg <- which(startsWith(ti, "image/svg"))[1] - 1L
    r <- js_json(s, sprintf("(%s)(%d, %d)", JS_MEDIR_PNG, i_png, i_svg))
    r$dialogos <- length(unlist(js(s, "window.__dialogos")))
    r
  })
}
coincide_gob <- function(r) !is.null(r$png) && all(!is.na(r$png)) &&
  all(abs(r$png - r$gob) <= TOL_TINTA_PX) && all(abs(r$png - r$sys) > TOL_TINTA_PX)
describir_png <- function(r) paste(sprintf("%s «%s»: PNG %s, gobCL-sitio %d, system-ui %d", r$rol, r$texto,
                                           ifelse(is.na(r$png), "sin tinta", as.character(r$png)), r$gob, r$sys), collapse = "; ")
m8 <- intentar(medir_png(RUTA_MOTOR))
m8_ctl <- intentar(con_control(FRAGMENTO_FUENTE_PNG, "new Blob([svgStr]", medir_png))
m8_ok_real <- !es_error(m8) && nrow(m8) == 2L && coincide_gob(m8)
m8_ctl_detecta <- !es_error(m8_ctl) && !coincide_gob(m8_ctl)
comprobar(
  "M8", "El PNG exportado del supergrid usa gobCL-sitio (tinta del nombre más largo y del título)",
  m8_ok_real && m8_ctl_detecta,
  sprintf("%s; control sin la fuente incrustada (new Blob([svgStr]): %s",
          if (es_error(m8)) mensaje(m8) else describir_png(m8),
          if (es_error(m8_ctl)) mensaje(m8_ctl) else paste0(describir_png(m8_ctl), ", ",
                                                            if (m8_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M9. La casilla de simbología adicional cambia las cifras de Costa Central ------------

# Evalúa en la página la serie del panorama del SLEP Costa Central (el territorio
# por defecto del panorama, derivado igual que en el motor) en ANIO_SIMB, con la
# casilla desmarcada y marcada, y deja el estado como estaba.
JS_M9 <- sprintf("(() => {
  const norm = s => String(s).toLowerCase().normalize('NFD').replace(/[\\u0300-\\u036f]/g, '');
  const sl = SimceData.SLEPS.find(x => norm(x.nombre).includes('costa central'));
  if (!sl) return JSON.stringify({ slep: false });
  const ent = { id: 'm9', name: 'SLEP ' + sl.nombre, kind: 'slep', rbds: sl.rbds, comunas: sl.comunas };
  const nv = DATA.meta.niveles['4b'], pr = DATA.meta.pruebas['lect'];
  const leer = () => { const p = SimceData.generateSeriesGseCombinado(ent, nv, pr).find(q => q.year === %d) || {};
                       return { n_estab: p.n_estab, n_eval: p.n_eval, n_simb: p.n_simb }; };
  const antes = SimceData.getExcluirSimb();
  SimceData.setExcluirSimb(false); const incl = leer();
  SimceData.setExcluirSimb(true);  const excl = leer();
  SimceData.setExcluirSimb(antes);
  return JSON.stringify({ slep: true, incl, excl, estado_inicial: antes });
})()", ANIO_SIMB)
m9_cumple <- function(x, esperado) isTRUE(x$n_estab == esperado[["n_estab"]] && x$n_eval == esperado[["n_eval"]])
m9 <- intentar(con_motor(RUTA_MOTOR, ANCHO_PNG, ALTO_VENTANA, function(s) js_json(s, JS_M9)))
m9_ok_real <- !es_error(m9) && isTRUE(m9$slep) && identical(m9$estado_inicial, FALSE) &&
  m9_cumple(m9$incl, ESPERADO_M9_INCL) && m9_cumple(m9$excl, ESPERADO_M9_EXCL)
# Control positivo: la cifra con la casilla desmarcada, cotejada con el esperado
# de la casilla marcada, tiene que no pasar.
m9_ctl_detecta <- !es_error(m9) && isTRUE(m9$slep) && !m9_cumple(m9$incl, ESPERADO_M9_EXCL)
comprobar(
  "M9", sprintf("SLEP Costa Central, 4° básico, Lectura, %d: 55 establecimientos y 1.194 evaluados con la casilla desmarcada; 54 y 1.184 marcada", ANIO_SIMB),
  m9_ok_real && m9_ctl_detecta,
  if (es_error(m9)) mensaje(m9) else sprintf(
    "casilla al cargar: %s; desmarcada %s y %s (con simbología %s); marcada %s y %s; m9_ctl_detecta: %s",
    if (isTRUE(m9$estado_inicial)) "marcada" else "desmarcada",
    m9$incl$n_estab, m9$incl$n_eval, m9$incl$n_simb, m9$excl$n_estab, m9$excl$n_eval,
    if (m9_ctl_detecta) "TRUE (cotejar la cifra desmarcada con 54 y 1.184 FALLA, detectado)" else "FALSE")
)

# ---- M10. El modal lista los establecimientos con simbología de los territorios en pantalla --

# Con los territorios por defecto de la comparación (las comunas de Costa Central
# con dependencia Servicio Local) y el nivel y la prueba por defecto (4° básico,
# Lectura): marca la casilla, elige ANIO_SIMB en el modal y abre la lista. Cada
# fila listada se coteja con DATA: su RBD tiene simbología en ese año, nivel y
# prueba, la comuna y la dependencia de esa fila de DATA.simbologia (las de la
# fila Simce, D36-13) son las de algún territorio en pantalla y su motivo es el
# de meta.motivos_simbologia para su código.
JS_M10_ABRIR <- "(() => {
  document.querySelector('.results-head .casilla-simb input').click();
  return true; })()"
JS_M10_ANIO <- sprintf("(() => {
  const b = Array.from(document.querySelectorAll('.modal-simb .simb-anios button')).find(x => x.textContent.trim().startsWith('%d'));
  if (!b) return false; b.click(); const d = document.querySelector('.modal-simb details'); if (d) d.open = true; return true; })()", ANIO_SIMB)
JS_M10_LEER <- sprintf("(() => {
  const C = DATA.simbologia, M = DATA.meta.motivos_simbologia;
  const filas = Array.from(document.querySelectorAll('.modal-simb .simb-fila')).map(tr => {
    const rbd = tr.dataset.rbd, celdas = Array.from(tr.querySelectorAll('td')).map(td => td.textContent);
    let cod = null, fila = -1;
    for (let i = 0; i < C.rbd.length; i++) if (String(C.rbd[i]) === rbd && C.anio[i] === %d && C.nivel[i] === '4b' && C.prueba[i] === 'lect') { cod = C.cod[i]; fila = i; }
    return { rbd, cod, motivo_ok: cod != null && celdas[celdas.length - 1] === M[cod],
             en_territorio: fila >= 0 && String(C.depe[fila]) === '5' && window.__M10_COMUNAS.includes(String(C.com[fila])) };
  });
  const activo = (document.querySelector('.modal-simb .simb-anios button.is-active') || {}).textContent || '';
  return JSON.stringify({ modal: !!document.querySelector('.modal-simb'), activo, filas,
                          signos: Array.from(document.querySelectorAll('svg tspan')).filter(t => t.textContent === '\\u2021').length });
})()", ANIO_SIMB)
# Comunas de los territorios en pantalla, leídas del estado por defecto del motor.
JS_M10_COMUNAS <- "(() => {
  const norm = s => String(s).toLowerCase().normalize('NFD').replace(/[\\u0300-\\u036f]/g, '');
  const sl = SimceData.SLEPS.find(x => norm(x.nombre).includes('costa central'));
  window.__M10_COMUNAS = sl ? sl.comunas.map(String) : []; return window.__M10_COMUNAS.length; })()"
# Control: una fila de otro territorio plantada en la lista abierta, con el RBD
# de la primera fila de DATA.simbologia de ese año, nivel y prueba cuya comuna
# no es ninguna de esas. Devuelve false si no hay tal fila.
JS_M10_PLANTAR <- sprintf("(() => {
  const C = DATA.simbologia; let ajeno = null;
  for (let i = 0; i < C.rbd.length && ajeno == null; i++) if (C.anio[i] === %d && C.nivel[i] === '4b' && C.prueba[i] === 'lect' && !window.__M10_COMUNAS.includes(String(C.com[i]))) ajeno = String(C.rbd[i]);
  if (ajeno == null) return false;
  const tr = document.querySelector('.modal-simb .simb-fila').cloneNode(true);
  tr.dataset.rbd = ajeno; tr.classList.add('m10-plantada');
  document.querySelector('.modal-simb .simb-fila').parentNode.appendChild(tr); return true; })()", ANIO_SIMB)
m10_eval <- function(m) {
  f <- m$filas
  n <- if (is.null(f) || length(f) == 0) 0L else NROW(f)
  list(n = n, todos_ok = n > 0 && all(f$en_territorio) && all(f$motivo_ok) && all(!is.na(f$cod)))
}
m10_ctl <- NULL; m10_plantada <- FALSE
m10 <- intentar(con_motor(RUTA_MOTOR, ANCHO_PNG, ALTO_VENTANA, function(s) {
  js(s, JS_M10_COMUNAS)
  js(s, JS_M10_ABRIR)
  esperar(s, "!!document.querySelector('.modal-simb')", 10); cuadro(s)
  js(s, JS_M10_ANIO); Sys.sleep(ESPERA_CLIC_S); cuadro(s)
  m <- js_json(s, JS_M10_LEER)
  m10_plantada <<- isTRUE(js(s, JS_M10_PLANTAR)); cuadro(s)
  m10_ctl <<- js_json(s, JS_M10_LEER)
  m
}))
m10_r <- if (es_error(m10)) NULL else m10_eval(m10)
m10_ok_real <- !es_error(m10) && isTRUE(m10$modal) && startsWith(m10$activo, as.character(ANIO_SIMB)) &&
  m10_r$n == ESPERADO_M10_FILAS && m10_r$todos_ok && m10$signos == 0
m10_ctl_detecta <- m10_plantada && !is.null(m10_ctl) && !m10_eval(m10_ctl)$todos_ok
comprobar(
  "M10", sprintf("Con la casilla marcada, el modal en %d lista exactamente el establecimiento con simbología de los territorios en pantalla, con su motivo, y ninguno de otro territorio", ANIO_SIMB),
  m10_ok_real && m10_ctl_detecta,
  if (es_error(m10)) mensaje(m10) else sprintf(
    "modal abierto: %s; año activo «%s»; filas %d (esperado %d); en territorio y con su motivo: %s; signos «‡» en pantalla con la casilla marcada: %d; control con una fila de otro territorio plantada: %s",
    m10$modal, m10$activo, m10_r$n, ESPERADO_M10_FILAS, m10_r$todos_ok, m10$signos,
    if (m10_ctl_detecta) "FALLA, detectado" else "no detectado")
)

# ---- M11. A 375 px, la fila de acciones con la casilla no desborda -------------------------

# Criterio de M4 (scrollWidth del documento igual al ancho de la ventana) más la
# caja de la casilla dentro de la ventana, en #comparacion y en #panorama.
JS_CASILLA <- paste0("JSON.stringify({sw: document.documentElement.scrollWidth, ",
                     "cw: document.documentElement.clientWidth, vw: window.innerWidth, ",
                     "n: document.querySelectorAll('.section-actions .casilla-simb').length, ",
                     "der: Math.max(...Array.from(document.querySelectorAll('.section-actions .casilla-simb')).map(e => e.getBoundingClientRect().right)), ",
                     "izq: Math.min(...Array.from(document.querySelectorAll('.section-actions .casilla-simb')).map(e => e.getBoundingClientRect().left))})")
casilla_desborda <- function(m) desborda(m) || m$der > m$vw + TOL_PX || m$izq < -TOL_PX
m11 <- list(); m11_ctl <- NULL
for (vista in c("comparacion", "panorama")) {
  r <- intentar(con_motor(RUTA_MOTOR, ANCHO_CASILLA, ALTO_VENTANA, function(s) {
    m <- js_json(s, JS_CASILLA)
    if (vista == "comparacion") {
      js(s, sprintf("document.querySelector('.casilla-simb-label').style.cssText = 'white-space:nowrap;min-width:%s'", ANCHO_CONTROL_CASILLA)); cuadro(s)
      m11_ctl <<- js_json(s, JS_CASILLA)
      js(s, "document.querySelector('.casilla-simb-label').style.cssText = ''")
    }
    m
  }, hash = if (vista == "panorama") "#panorama" else "",
     esperar_js = if (vista == "panorama") JS_ESPERA_PANORAMA else JS_ESPERA_COMPARACION))
  m11[[length(m11) + 1]] <- list(vista = vista, m = r)
}
m11_desc <- vapply(m11, function(x) {
  if (es_error(x$m)) sprintf("%s: %s", x$vista, mensaje(x$m))
  else sprintf("%s: %d casilla(s), documento %d/%d, casilla de %.1f a %.1f px", x$vista, x$m$n, x$m$sw, x$m$vw, x$m$izq, x$m$der)
}, character(1))
m11_ok_real <- all(vapply(m11, function(x) !es_error(x$m) && x$m$n == 1L && !casilla_desborda(x$m), logical(1)))
m11_ctl_detecta <- !is.null(m11_ctl) && casilla_desborda(m11_ctl)
comprobar(
  "M11", "A 375 px, la fila de acciones con la casilla de simbología adicional no desborda en #comparacion ni en #panorama",
  m11_ok_real && m11_ctl_detecta,
  sprintf("%s; control con la etiqueta sin envolver y de %s (comparacion): %s",
          paste(m11_desc, collapse = "; "), ANCHO_CONTROL_CASILLA,
          if (is.null(m11_ctl)) "sin medida" else sprintf("documento %d/%d, casilla hasta %.1f px, %s", m11_ctl$sw, m11_ctl$vw, m11_ctl$der,
                                                          if (m11_ctl_detecta) "FALLA, detectado" else "no detectado"))
)

# ---- M12. El modal lista exactamente los establecimientos que cuenta el «‡» ----------------

# Con la casilla desmarcada, para cada comuna de DATA.comunas, sin dependencia y
# con cada dependencia de "1" a "5", cada nivel, cada prueba y cada año de
# SimceData.YEARS: los RBD distintos de filasSimbologia() en ese año se comparan
# con el n_simb de ese año en la serie del panorama (generateSeriesGseCombinado;
# un año sin punto, o con n_simb ausente o nulo, cuenta 0). `casos` son las
# combinaciones con n_simb > 0 o con filas en el modal; `difieren`, las
# distintas. Además: las filas de DATA.simbologia cuyo RBD no está en
# DATA.establecimientos (`sin_directorio`), las que de ellas devuelve
# filasSimbologia() para el territorio de su propia comuna, sin dependencia
# (`sin_directorio_ubicadas`), y la misma comparación para el nacional, solo
# como dato. La medición, el nacional y el control van en llamadas separadas
# para no agotar el tiempo de Runtime.evaluate. El detalle no lleva RBD ni
# nombres.
JS_M12_PREP <- "(() => {
  window.__m12Territorios = cod => [{ kind: 'comuna', comunas: [cod] }]
    .concat(['1', '2', '3', '4', '5'].map(d => ({ kind: 'comuna', comunas: [cod], depe2: d })));
  window.__m12Comparar = territorios => {
    let casos = 0, difieren = 0;
    for (const t of territorios) for (const nv of ['4b', '2m']) for (const pr of ['lect', 'mate']) {
      const modal = new Map();
      for (const f of filasSimbologia([t], nv, [pr])) {
        if (!modal.has(f.anio)) modal.set(f.anio, new Set());
        modal.get(f.anio).add(String(f.rbd));
      }
      const serie = SimceData.generateSeriesGseCombinado(t, DATA.meta.niveles[nv], DATA.meta.pruebas[pr]);
      for (const y of SimceData.YEARS) {
        const p = serie.find(q => q.year === y);
        const nSimb = (p && p.n_simb) || 0, nModal = modal.has(y) ? modal.get(y).size : 0;
        if (nSimb > 0 || nModal > 0) casos++;
        if (nSimb !== nModal) difieren++;
      }
    }
    return { casos, difieren };
  };
  window.__m12Desmarcada = f => { const antes = SimceData.getExcluirSimb(); SimceData.setExcluirSimb(false);
    try { return f(); } finally { SimceData.setExcluirSimb(antes); } };
  return true;
})()"
JS_M12_REAL <- "(() => JSON.stringify(window.__m12Desmarcada(() => {
  const C = DATA.simbologia;
  const r = window.__m12Comparar(DATA.comunas.flatMap(c => window.__m12Territorios(String(c.cod))));
  const directorio = new Set(DATA.establecimientos.map(e => String(e.rbd)));
  let sinDirectorio = 0, ubicadas = 0;
  for (let i = 0; i < C.rbd.length; i++) {
    if (directorio.has(String(C.rbd[i]))) continue;
    sinDirectorio++;
    if (filasSimbologia([{ kind: 'comuna', comunas: [String(C.com[i])] }], C.nivel[i], [C.prueba[i]])
          .some(f => f.rbd === String(C.rbd[i]) && f.anio === C.anio[i])) ubicadas++;
  }
  return { casos: r.casos, difieren: r.difieren, sin_directorio: sinDirectorio, sin_directorio_ubicadas: ubicadas };
})))()"
JS_M12_NACIONAL <- "(() => JSON.stringify(window.__m12Desmarcada(() => window.__m12Comparar([{ kind: 'nacional' }]))))()"
# Control: en la página abierta, la primera fila de DATA.simbologia cuya comuna
# tiene n_simb > 0 en su año, nivel y prueba pasa a otra comuna de DATA.comunas;
# `difieren`, recontado solo para esas dos comunas, tiene que quedar sobre 0 y
# sobre su valor previo; después se restituye la comuna y se recuenta.
JS_M12_CONTROL <- "(() => JSON.stringify(window.__m12Desmarcada(() => {
  const C = DATA.simbologia; let fila = -1;
  for (let i = 0; i < C.rbd.length && fila < 0; i++) {
    if (C.com[i] == null) continue;
    const p = SimceData.generateSeriesGseCombinado({ kind: 'comuna', comunas: [String(C.com[i])] },
      DATA.meta.niveles[C.nivel[i]], DATA.meta.pruebas[C.prueba[i]]).find(q => q.year === C.anio[i]);
    if (p && p.n_simb > 0) fila = i;
  }
  if (fila < 0) return { plantado: false };
  const original = C.com[fila];
  const otra = DATA.comunas.map(c => String(c.cod)).find(c => c !== String(original));
  const terr = window.__m12Territorios(String(original)).concat(window.__m12Territorios(otra));
  const previo = window.__m12Comparar(terr).difieren;
  C.com[fila] = otra;
  const conPlantado = window.__m12Comparar(terr).difieren;
  C.com[fila] = original;
  return { plantado: true, previo, difieren: conPlantado, repuesto: window.__m12Comparar(terr).difieren };
})))()"
m12 <- intentar(con_motor(RUTA_MOTOR, ANCHO_PNG, ALTO_VENTANA, function(s) {
  js(s, JS_M12_PREP)
  list(real = js_json(s, JS_M12_REAL), nacional = js_json(s, JS_M12_NACIONAL),
       control = js_json(s, JS_M12_CONTROL))
}))
m12_ok_real <- !es_error(m12) && isTRUE(m12$real$casos > 0) && isTRUE(m12$real$difieren == 0) &&
  isTRUE(m12$real$sin_directorio == m12$real$sin_directorio_ubicadas)
m12_ctl_detecta <- !es_error(m12) && isTRUE(m12$control$plantado) &&
  isTRUE(m12$control$difieren > 0) && isTRUE(m12$control$difieren > m12$control$previo) &&
  isTRUE(m12$control$repuesto == m12$control$previo)
comprobar(
  "M12", "El modal lista exactamente los establecimientos que cuenta el «‡» en cada comuna, con y sin dependencia, nivel, prueba y año",
  m12_ok_real && m12_ctl_detecta,
  if (es_error(m12)) mensaje(m12) else sprintf(
    "m12: casos=%d difieren=%d sin_directorio=%d sin_directorio_ubicadas=%d nacional_difieren=%d control=%s",
    m12$real$casos, m12$real$difieren, m12$real$sin_directorio, m12$real$sin_directorio_ubicadas,
    m12$nacional$difieren, if (m12_ctl_detecta) "detectado" else "no_detectado")
)

# ---- M13. Nota de los traspasos prospectivos y «comuna» en singular (D37-8) ----------
# Recuento independiente desde el JSON del motor: los años de traspaso de los
# SLEP del catálogo posteriores al último año con datos, en orden, y el rótulo
# que les corresponde («Traspaso A» o «Traspasos A, B y C»); el SLEP con una
# sola comuna, si hay alguno. En el navegador: el texto del párrafo de la nota
# de la tabla; en la pestaña SLEP del modal «Agregar territorio», la etiqueta
# de cada SLEP; y, tras agregar el primer SLEP de una comuna, su cabecera en el
# supergrid. Control positivo: el rótulo con un año de más no calza con la
# nota, y la etiqueta y la cabecera en plural («1 comunas»), plantadas en la
# página abierta, se detectan.
rotulo_traspaso <- function(a) {
  if (length(a) == 1L) paste("Traspaso", a) else
    paste0("Traspasos ", paste(utils::head(a, -1), collapse = ", "), " y ", utils::tail(a, 1))
}
m13 <- intentar({
  J <- extraer_json_motor(html)
  sl <- do.call(rbind, lapply(J$sleps, function(r) data.frame(
    cod = r$cod_slep, nom = r$nombre_slep, anio = as.integer(r$anio_traspaso %||% NA), com = r$cod_com_rbd)))
  ult <- max(as.integer(unlist(J$meta$anios)))
  anios_prosp <- sort(unique(sl$anio[!is.na(sl$anio) & sl$anio > ult]))
  if (length(anios_prosp) == 0L) stop("el catálogo no trae SLEP prospectivos")
  ncom <- tapply(sl$com, sl$nom, function(x) length(unique(x)))
  uno <- names(ncom)[ncom == 1L]
  esperado <- paste0(rotulo_traspaso(anios_prosp), TEXTO_NOTA_TRASPASO)
  ctl_nota <- paste0(rotulo_traspaso(c(anios_prosp, max(anios_prosp) + 1L)), TEXTO_NOTA_TRASPASO)
  con_motor(RUTA_MOTOR, ANCHO_NOTA_TRASPASO, ALTO_VENTANA, function(s) {
    nota <- js(s, paste0("(() => { const p = Array.from(document.querySelectorAll('p')).find(e => ",
                         "e.textContent.includes('posterior al último dato disponible')); ",
                         "return p ? p.textContent.replace(/\\s+/g, ' ').trim() : ''; })()"))
    abrir_modal(s)
    js(s, sprintf("%s.click()", js_pestana(PESTANA_AGREGAR))); Sys.sleep(ESPERA_CLIC_S); cuadro(s)
    JS_ETIQUETAS <- paste0("JSON.stringify(Array.from(document.querySelectorAll('.modal .check-row')).map(l => ",
                           "({ nom: (l.querySelector('.check-name') || {}).textContent || '', ",
                           "reg: ((l.querySelector('.check-region') || {}).textContent || '').replace(/\\s+/g, ' ').trim() })))")
    et <- js_json(s, JS_ETIQUETAS)
    # Control: la etiqueta del primer SLEP de una comuna, en plural.
    js(s, sprintf(paste0("(() => { const l = Array.from(document.querySelectorAll('.modal .check-row')).find(x => ",
                         "(x.querySelector('.check-name') || {}).textContent === %s); ",
                         "const r = l.querySelector('.check-region'); ",
                         "const t = Array.from(r.childNodes).find(n => n.nodeType === 3 && n.textContent.startsWith('1 comuna')); ",
                         "t.textContent = t.textContent.replace('1 comuna', '1 comunas'); return true; })()"),
                  jsonlite::toJSON(uno[1], auto_unbox = TRUE)))
    et_ctl <- js_json(s, JS_ETIQUETAS)
    # Agrega el primer SLEP de una comuna y lee su cabecera en el supergrid.
    nom_js <- jsonlite::toJSON(uno[1], auto_unbox = TRUE)
    js(s, sprintf(paste0("(() => { const l = Array.from(document.querySelectorAll('.modal .check-row')).find(x => ",
                         "(x.querySelector('.check-name') || {}).textContent === %s); ",
                         "const i = l.querySelector('input'); if (!i.checked) i.click(); return true; })()"), nom_js))
    cuadro(s); Sys.sleep(ESPERA_CLIC_S)
    js(s, "Array.from(document.querySelectorAll('.modal .btn')).find(b => /Agregar al an/.test(b.textContent)).click()")
    JS_CABECERA <- sprintf(paste0("(() => { const h = Array.from(document.querySelectorAll('.supergrid-entity-head')).find(e => ",
                                  "((e.querySelector('.sg-ent-name') || {}).textContent || '').endsWith(%s)); ",
                                  "return h ? h.querySelector('.sg-ent-meta').textContent.replace(/\\s+/g, ' ').trim() : ''; })()"), nom_js)
    esperar(s, sprintf("%s !== ''", JS_CABECERA), 10); cuadro(s)
    cab <- js(s, JS_CABECERA)
    # Control: la misma cabecera, en plural.
    js(s, sprintf(paste0("(() => { const h = Array.from(document.querySelectorAll('.supergrid-entity-head')).find(e => ",
                         "((e.querySelector('.sg-ent-name') || {}).textContent || '').endsWith(%s)); ",
                         "const m = h.querySelector('.sg-ent-meta'); m.textContent = m.textContent.replace('1 comuna', '1 comunas'); ",
                         "return true; })()"), nom_js))
    cab_ctl <- js(s, JS_CABECERA)
    list(nota = nota, esperado = esperado, ctl_nota = ctl_nota, uno = uno, et = et, et_ctl = et_ctl,
         ncom = ncom, cab = cab, cab_ctl = cab_ctl)
  })
})
singular_ok <- function(et, uno, ncom) {
  all(vapply(uno, function(n) any(et$nom == n & startsWith(et$reg, "1 comuna ·")), logical(1))) &&
    all(vapply(setdiff(names(ncom), uno), function(n) any(et$nom == n &
      startsWith(et$reg, paste0(ncom[[n]], " comunas ·"))), logical(1)))
}
m13_ok_real <- !es_error(m13) && startsWith(m13$nota, m13$esperado) && length(m13$uno) > 0 &&
  singular_ok(m13$et, m13$uno, m13$ncom) && identical(m13$cab, "SLEP · 1 comuna")
m13_ctl_detecta <- !es_error(m13) && !startsWith(m13$nota, m13$ctl_nota) &&
  !singular_ok(m13$et_ctl, m13$uno, m13$ncom) && !identical(m13$cab_ctl, "SLEP · 1 comuna")
comprobar(
  "M13", "La nota de la tabla nombra los años de traspaso de los SLEP prospectivos, y el selector y el supergrid escriben «1 comuna» en singular (D37-8)",
  m13_ok_real && m13_ctl_detecta,
  if (es_error(m13)) mensaje(m13) else sprintf(
    "nota «%s» (empieza como la esperada: %s); SLEP con una comuna: %s; etiquetas leídas %d; cabecera del supergrid «%s»; control con un año de más y con «1 comunas» plantado: %s",
    m13$nota, startsWith(m13$nota, m13$esperado), paste(m13$uno, collapse = ", "), nrow(m13$et), m13$cab,
    if (m13_ctl_detecta) "detectado" else "no_detectado")
)

# ---- M14. La tabla y las tarjetas de Avances y alertas cuadran con R (D37-9) ----------
# En el navegador, para cada territorio y nivel de DATA.alertas.terr (las cifras
# que calcula 10_utils/10_alertas.R): las filas de la tabla que el motor
# selecciona con filaEnTerritorio() son tantas como S.filas, y por tarjeta,
# tantas como S.tarjetas. En la página: la pestaña abre en el SLEP Costa Central
# con «Todos»; las tarjetas muestran S.tarjetas, el estado cuenta S.filas, y una
# tarjeta filtra la tabla. Control positivo: una fila movida de comuna en
# memoria descuadra al menos un territorio.
JS_ESPERA_ALERTAS <- "!!document.querySelector('.aa-res p')"
JS_M14_CUADRE <- "(() => {
  const claves = ['salio','subio','sobre','critica','alta','seguimiento'];
  const entidad = (k) => {
    if (k === 'pais') return { kind: 'nacional' };
    const [t, id] = k.split(':');
    if (t === 'region') return { kind: 'region', cod_reg: id };
    if (t === 'comuna') return { kind: 'comuna', comunas: [id] };
    const s = SimceData.SLEPS.find(x => String(x.cod_slep) === id);
    return { kind: 'slep', rbds: s ? s.rbds : [] };
  };
  let n = 0, malos = [];
  for (const [clave, S] of Object.entries(ALERTAS.terr)) {
    const [k, nv] = clave.split('|');
    const e = entidad(k), rb = new Set((e.rbds || []).map(String));
    const f = ALERTAS_FILAS.filter(x => ALERTAS_SEL[nv].includes(x.nivel) && filaEnTerritorio(x, e, rb));
    const ok = f.length === S.filas && claves.every(c => f.filter(x => x.clave === c).length === S.tarjetas[c]);
    n++; if (!ok) malos.push(clave);
  }
  return JSON.stringify({ n, malos: malos.length, ej: malos.slice(0, 3).join(', ') });
})()"
# Control: la primera fila del SLEP Costa Central pasa a otra comuna, en memoria.
JS_M14_PLANTAR <- "(() => {
  const s = SimceData.SLEPS.find(x => /costa central/i.test(x.nombre));
  const f = ALERTAS_FILAS.find(x => s.rbds.map(String).includes(x.rbd));
  f.com_original = f.com; f.com = '99999'; return true;
})()"
JS_M14_PAGINA <- "(() => {
  const S = ALERTAS.terr['slep:' + SimceData.SLEPS.find(x => /costa central/i.test(x.nombre)).cod_slep + '|todos'];
  const tarj = Object.fromEntries(Array.from(document.querySelectorAll('.aa-card')).map(c =>
    [c.dataset.clave, Number(c.querySelector('.aa-card-n').textContent.replace(/\\./g, ''))]));
  return JSON.stringify({ titulo: document.querySelector('.aa-titulo').textContent,
    activo: (document.querySelector('.aa-franja .segmented-btn.is-active') || {}).textContent,
    tarj, esperado: S.tarjetas, filasS: S.filas,
    estado: document.querySelector('.aa-estado').textContent,
    filas: document.querySelectorAll('.aa-tb > tbody > tr').length });
})()"
m14 <- intentar(con_motor(RUTA_MOTOR, ANCHO_NOTA_TRASPASO, ALTO_VENTANA, function(s) {
  pag <- js_json(s, JS_M14_PAGINA)
  cuadre <- js_json(s, JS_M14_CUADRE)
  # Filtro: la tarjeta de prioridad alta deja solo sus filas en la tabla.
  js(s, "document.querySelector('.aa-card[data-clave=\"alta\"]').click()"); cuadro(s); Sys.sleep(ESPERA_CLIC_S)
  filtro <- js_json(s, paste0("JSON.stringify({ filas: Array.from(document.querySelectorAll('.aa-tb > tbody > tr'))",
                              ".map(t => t.dataset.clave), estado: document.querySelector('.aa-estado').textContent })"))
  js(s, JS_M14_PLANTAR)
  ctl <- js_json(s, JS_M14_CUADRE)
  list(pag = pag, cuadre = cuadre, filtro = filtro, ctl = ctl)
}, hash = "#alertas", esperar_js = JS_ESPERA_ALERTAS))
m14_pag_ok <- function(p) {
  startsWith(p$titulo, "Avances y alertas en SLEP") && identical(p$activo, "Todos") &&
    all(vapply(names(p$esperado), function(k) identical(as.integer(p$tarj[[k]]), as.integer(p$esperado[[k]])), logical(1))) &&
    grepl(paste0("\\b", p$filasS, " filas\\b|\\b", p$filasS, " establecimientos\\b"), p$estado) &&
    p$filas == min(p$filasS, 50L)
}
m14_ok_real <- !es_error(m14) && m14$cuadre$n > 0 && m14$cuadre$malos == 0 && m14_pag_ok(m14$pag) &&
  length(m14$filtro$filas) == m14$pag$esperado$alta && all(m14$filtro$filas == "alta") &&
  grepl("de esta tarjeta", m14$filtro$estado, fixed = TRUE)
m14_ctl_detecta <- !es_error(m14) && m14$ctl$malos > 0
comprobar(
  "M14", "La tabla y las tarjetas de Avances y alertas cuadran con las cifras de R en cada territorio y nivel, y una tarjeta filtra la tabla (D37-9)",
  m14_ok_real && m14_ctl_detecta,
  if (es_error(m14)) mensaje(m14) else sprintf(
    "territorios y niveles %d, descuadrados %d; página: «%s», nivel «%s», tarjetas %s, estado «%s», %d filas; tarjeta alta: %d filas; control con una fila movida de comuna: %d descuadrados, %s",
    m14$cuadre$n, m14$cuadre$malos, m14$pag$titulo, m14$pag$activo,
    paste(names(m14$pag$tarj), unlist(m14$pag$tarj), collapse = " "), m14$pag$estado, m14$pag$filas,
    length(m14$filtro$filas), m14$ctl$malos, if (m14_ctl_detecta) "detectado" else "no_detectado")
)

# ---- M15. Textos del resumen en todos los territorios y niveles (D37-9) ----------------
# resumenAlertas() sobre cada territorio y nivel de DATA.alertas.terr, con las
# pruebas de texto del arnés del lienzo aprobado (2026-12-18): sin undefined,
# NaN ni null; concordancia de número en 0, 1 y más; sin espacio entre cifra y
# «%»; punto de miles; sin « · », raya larga, «peor situación» ni mayúsculas
# sostenidas; sin lista de comunas en una comuna ni comparación con el país en
# el país; al menos dos párrafos con datos; ninguna marca vacía. Además, el
# título de cada territorio y el texto de la página abierta, sin mayúsculas
# sostenidas ni las marcas prohibidas. Control positivo: las mismas pruebas
# sobre un texto con «1 establecimientos» y «24,5 %» y un título en
# mayúsculas plantados.
JS_M15 <- "(() => {
  const P = [
    ['undefined/NaN/null', t => /undefined|NaN|null|\\[object/.test(t)],
    ['espacio doble o antes de signo', t => /  | [,.;:]/.test(t)],
    ['punto doble', t => /\\.\\./.test(t)],
    ['1 + plural', t => /(^|[^\\d.,])1 (establecimientos|tienen|están|siguen|salieron|quedan)(?![a-záéíóúñ])/.test(t)],
    ['plural con singular', t => /(^|[^\\d.,])([2-9]|\\d{2,}) (establecimiento|tiene|está|sigue)(?![a-záéíóúñ])/.test(t)],
    ['verbo plural con 1', t => /(Quedan|tienen|están) [a-z ]*?\\b1 establecimiento\\b/.test(t) || /Quedan fuera del cálculo 1 /.test(t)],
    ['espacio entre cifra y %', t => /\\d[ \\u00a0]%/.test(t)],
    ['separador punto medio', t => / · /.test(t)],
    ['raya larga', t => /\\u2014/.test(t)],
    ['peor situación', t => /peor situaci/i.test(t)],
    ['número sin punto de miles', t => /\\b\\d{4,}\\b/.test(t.replace(/\\b(20[0-9]{2})\\b/g, ''))],
    ['mayúsculas sostenidas', t => /\\b[A-ZÁÉÍÓÚÑ]{4,}\\b/.test(t.replace(/\\b(GSE|SLEP|PME)\\b/g, ''))],
    ['minúscula al inicio de párrafo', t => t.split('\\n').some(p => /^[a-záéíóú]/.test(p))]
  ];
  const fallas = {}; let n = 0;
  const marca = (k, id) => { fallas[k] = fallas[k] || { n: 0, ej: id }; fallas[k].n++; };
  for (const [clave, S] of Object.entries(ALERTAS.terr)) {
    const [k, nv] = clave.split('|'), kind = k === 'pais' ? 'pais' : k.split(':')[0];
    const fr = resumenAlertas(S, nv, kind, ALERTAS.pais, ALERTAS.anio, ALERTAS.anterior);
    const t = fr.map(f => f.seg.map(s => s.t).join('')).join('\\n');
    n++;
    for (const [nom, f] of P) if (f(t)) marca(nom, clave);
    if (kind === 'comuna' && /De esos|están en [A-Z]|está en [A-Z]/.test(t)) marca('lista de comunas en una comuna', clave);
    if (kind === 'pais' && /en el país/.test(t)) marca('comparación con el país en el país', clave);
    if (fr.length < 2 && S.den > 0) marca('menos de dos párrafos', clave);
    if (fr.some(f => f.seg.some(s => s.cls && !s.t.trim()))) marca('marca vacía', clave);
  }
  // Títulos de la pestaña para cada territorio, y el texto completo de la
  // página abierta (SLEP Costa Central, «Todos»), sin los RBD.
  const nombre = (k) => {
    if (k === 'pais') return { kind: 'nacional', name: 'Chile' };
    const [t, id] = k.split(':');
    if (t === 'region') { const r = SimceData.REGIONES.find(x => String(x.cod_reg) === id); return { kind: 'region', cod_reg: id, name: r ? r.nombre : id }; }
    if (t === 'comuna') { const c = SimceData.COMUNA_BY_COD.get(id); return { kind: 'comuna', comunas: [id], name: c ? c.nom : id }; }
    const s = SimceData.SLEPS.find(x => String(x.cod_slep) === id); return { kind: 'slep', cod_slep: id, name: 'SLEP ' + (s ? s.nombre : id) };
  };
  const PG = P.filter(([k]) => ['undefined/NaN/null', 'espacio entre cifra y %', 'separador punto medio', 'raya larga', 'peor situación'].includes(k));
  const MAY = t => /\\b[A-ZÁÉÍÓÚÑ]{4,}\\b/.test(t.replace(/\\b(GSE|SLEP|PME|CSV|RBD|DIA)\\b/g, ''));
  let nt = 0;
  for (const k of new Set(Object.keys(ALERTAS.terr).map(c => c.split('|')[0]))) {
    const t = tituloAlertas(nombre(k)); nt++;
    if (MAY(t) || PG.some(([, f]) => f(t))) marca('título', k + ': ' + t);
  }
  const pag = document.querySelector('.aa').innerText.replace(/RBD \\d+/g, 'RBD');
  if (MAY(pag)) marca('mayúsculas sostenidas en la página', (pag.match(/\\b[A-ZÁÉÍÓÚÑ]{4,}\\b/g) || []).filter(w => !/^(GSE|SLEP|PME|CSV|RBD|DIA)$/.test(w)).slice(0, 3).join(' '));
  for (const [nom, f] of PG) if (f(pag)) marca(nom + ' en la página', 'SLEP Costa Central');
  const plantado = 'En el Simce, 1 establecimientos tienen el 24,5 % de los casos.';
  const ctl = P.filter(([, f]) => f(plantado)).map(([k]) => k).concat(MAY('Avances y alertas en VIÑA DEL MAR') ? ['título en mayúsculas'] : []);
  return JSON.stringify({ n, nt, fallas: Object.entries(fallas).map(([k, v]) => k + ' ' + v.n + ' (' + v.ej + ')'), ctl });
})()"
m15 <- intentar(con_motor(RUTA_MOTOR, ANCHO_NOTA_TRASPASO, ALTO_VENTANA, function(s) js_json(s, JS_M15),
                         hash = "#alertas", esperar_js = JS_ESPERA_ALERTAS))
m15_ok_real <- !es_error(m15) && m15$n > 0 && length(m15$fallas) == 0
m15_ctl_detecta <- !es_error(m15) && all(c("1 + plural", "espacio entre cifra y %", "título en mayúsculas") %in% m15$ctl)
comprobar(
  "M15", "Los textos del resumen y los títulos de Avances y alertas pasan las pruebas de texto en todos los territorios y niveles, y la página también (D37-9)",
  m15_ok_real && m15_ctl_detecta,
  if (es_error(m15)) mensaje(m15) else sprintf(
    "territorios y niveles %d, títulos %d; fallas: %s; control con «1 establecimientos», «24,5 %%» y un título en mayúsculas plantados: %s, %s",
    m15$n, m15$nt, if (length(m15$fallas)) paste(m15$fallas, collapse = "; ") else "ninguna",
    paste(m15$ctl, collapse = ", "), if (m15_ctl_detecta) "detectado" else "no_detectado")
)

# ---- M16. El nombre abre la comparación y la descarga CSV (D37-9) -------------------
# El nombre de la primera fila de la tabla abre la comparación con ese
# establecimiento solo (su cabecera dice «RBD <rbd>»), en el nivel de la fila
# («Básica» o «Media» activo), y la dirección queda en #comparacion (la ruta
# #comparacion?rbd=…&nivel=… se consume una vez). La descarga CSV lleva BOM,
# separador punto y coma y una línea por fila del territorio (S.filas de
# R) más el encabezado; el navegador no guarda el archivo. Control positivo:
# el mismo cotejo sobre el CSV con una línea quitada.
JS_M16_CAPTURA <- "(() => { window.__csv = null; const o = URL.createObjectURL;
  URL.createObjectURL = (b) => { b.arrayBuffer().then(x => {
    window.__csv = new TextDecoder('utf-8', { ignoreBOM: true }).decode(new Uint8Array(x)); }); return o.call(URL, b); };
  return true; })()"
# (ignoreBOM: el decodificador conserva el BOM, que es lo que se mide.)
m16 <- intentar(con_motor(RUTA_MOTOR, ANCHO_NOTA_TRASPASO, ALTO_VENTANA, function(s) {
  s$Browser$setDownloadBehavior(behavior = "deny")
  fila <- js_json(s, paste0("(() => { const t = document.querySelector('.aa-tb > tbody > tr'); ",
                            "const cod = SimceData.SLEPS.find(x => /costa central/i.test(x.nombre)).cod_slep; ",
                            "return JSON.stringify({ rbd: t.dataset.rbd, nivel: t.querySelectorAll('td')[1].textContent, ",
                            "filas: ALERTAS.terr['slep:' + cod + '|todos'].filas }); })()"))
  js(s, JS_M16_CAPTURA)
  js(s, "document.querySelector('.aa-csv').click()")
  esperar(s, "window.__csv !== null", 10)
  csv <- js(s, "window.__csv")
  js(s, "document.querySelector('.aa-tb > tbody > tr .aa-lnk').click()")
  esperar(s, "document.querySelectorAll('.supergrid-entity-head').length === 1", 15)
  Sys.sleep(ESPERA_CARGA_ANCHA_S); cuadro(s)
  ruta <- js_json(s, paste0("JSON.stringify({ hash: location.hash, ",
                            "meta: Array.from(document.querySelectorAll('.sg-ent-meta')).map(e => e.textContent.trim()), ",
                            "nivel: (document.querySelector('.controls-bar .segmented-btn.is-active') || {}).textContent })"))
  list(fila = fila, csv = csv, ruta = ruta)
}, hash = "#alertas", esperar_js = JS_ESPERA_ALERTAS))
m16_lineas <- function(csv) strsplit(sub("\r\n$", "", csv), "\r\n", fixed = FALSE)[[1]]
m16_csv_ok <- function(csv, n) {
  startsWith(csv, "\ufeff") && grepl("^\ufeffEstablecimiento;RBD;Comuna;Nivel;Prioridad;", csv) &&
    length(m16_lineas(csv)) == n + 1L
}
if (!es_error(m16)) {
  nivel_fila <- if (startsWith(m16$fila$nivel, "4")) "4b" else "2m"
  lin <- m16_lineas(m16$csv)
  csv_ctl <- paste0(paste(lin[-length(lin)], collapse = "\r\n"), "\r\n")
}
m16_ok_real <- !es_error(m16) && identical(m16$ruta$hash, "#comparacion") &&
  length(m16$ruta$meta) == 1L && startsWith(m16$ruta$meta, paste0("RBD ", m16$fila$rbd, " ")) &&
  identical(m16$ruta$nivel, if (nivel_fila == "4b") "Básica" else "Media") &&
  m16_csv_ok(m16$csv, m16$fila$filas)
m16_ctl_detecta <- !es_error(m16) && !m16_csv_ok(csv_ctl, m16$fila$filas)
comprobar(
  "M16", "El nombre de una fila abre la comparación con ese establecimiento en su nivel, y la descarga CSV trae BOM, punto y coma y todas las filas (D37-9)",
  m16_ok_real && m16_ctl_detecta,
  if (es_error(m16)) mensaje(m16) else sprintf(
    "dirección «%s»; territorios en la comparación %d, cabecera con el RBD de la fila: %s; nivel activo «%s»; CSV con %d líneas para %d filas de R, BOM %s; control con una línea quitada: %s",
    m16$ruta$hash, length(m16$ruta$meta), length(m16$ruta$meta) == 1L && startsWith(m16$ruta$meta, paste0("RBD ", m16$fila$rbd, " ")),
    m16$ruta$nivel, length(m16_lineas(m16$csv)), m16$fila$filas,
    startsWith(m16$csv, "\ufeff"), if (m16_ctl_detecta) "detectado" else "no_detectado")
)

# Cierra el navegador que abrió chromote para M4 a M16.
if (requireNamespace("chromote", quietly = TRUE) && chromote::has_default_chromote_object()) {
  try(chromote::default_chromote_object()$close(), silent = TRUE)
}

# ---- M17. El catálogo de SLEP es el común de los tres productos (D39-2) -------------
# Condición de cartera: slep_categoria_desempeno, slep_idps y slep_simce_adecuado
# agrupan los mismos establecimientos en cada Servicio Local. La huella es el md5 de
# las líneas «SLEP comuna RBD» en orden de bytes. Cambia con otra planilla, otro
# directorio, otro archivo de postergaciones o al subir los años del paso 30
# (ANIO_DATOS_VIGENTE y ANIO_EN_CURSO): entonces se mide de nuevo en los tres y se
# actualiza aquí. Se mide sobre el JSON del motor, que es lo que se publica.
# También cuida D39-3: ANIO_EN_CURSO en 2027 y el límite en ese año van juntos. Con
# la constante en 2026 faltan los SLEP de 2027, y con el límite en el año siguiente
# sobran los de 2028; en los dos casos la huella es otra.

CONJUNTO_SLEP <- list(n = 2992L, md5 = "07719a36f9949145de8631d4b5ddd2dd")
huella_slep <- function(lineas) {
  f <- tempfile(); on.exit(unlink(f))
  x <- sort(unique(lineas), method = "radix")
  writeBin(charToRaw(paste(x, collapse = "\n")), f)
  list(n = length(x), md5 = unname(tools::md5sum(f)))
}
m17 <- intentar({
  j <- extraer_json_motor(html)
  campo <- function(filas, k) vapply(filas, function(f) as.character(f[[k]]), character(1))
  lineas <- paste(campo(j$sleps, "cod_slep"), campo(j$sleps, "cod_com_rbd"), campo(j$sleps, "rbd"))
  p <- utils::read.csv2(
    here::here("20_insumos", "auxiliares", "20261229_postergaciones_traspaso_slep.csv"),
    colClasses = "character", quote = "", encoding = "UTF-8"
  )
  municipal <- campo(j$establecimientos, "cod_depe2") == "1"
  por_comuna <- vapply(p$cod_com_rbd, function(k) {
    sum(municipal & campo(j$establecimientos, "cod_com_rbd") == k)
  }, integer(1))
  # ANIO_EN_CURSO se lee del paso 30, sin correrlo.
  paso_30 <- readLines(here::here("30_procesamiento", "30_construir_auxiliares.R"), encoding = "UTF-8", warn = FALSE)
  en_curso <- as.integer(sub("^ANIO_EN_CURSO <- ([0-9]{4})L.*$", "\\1", grep("^ANIO_EN_CURSO <- [0-9]{4}L", paso_30, value = TRUE)))
  stopifnot("Se esperaba una sola asignación de ANIO_EN_CURSO en el paso 30" = length(en_curso) == 1L)
  list(en_curso = en_curso, ultimo = max(as.integer(campo(j$sleps, "anio_traspaso"))),
       real = huella_slep(lineas), ctl = huella_slep(lineas[-1]), comunas = nrow(p),
       en_slep = sum(campo(j$sleps, "cod_com_rbd") %in% p$cod_com_rbd), municipales = sum(por_comuna),
       sin_municipales = sum(por_comuna == 0L))
})
m17_ok <- !es_error(m17) && identical(m17$real, CONJUNTO_SLEP) && m17$comunas > 0 &&
  m17$en_slep == 0 && m17$sin_municipales == 0 && m17$ultimo == m17$en_curso
m17_ctl_detecta <- !es_error(m17) && !identical(m17$ctl, CONJUNTO_SLEP)
comprobar(
  "M17", "El catálogo de SLEP es el conjunto común de los tres productos, sin las comunas que postergaron su traspaso y hasta el año en curso",
  m17_ok && m17_ctl_detecta,
  if (es_error(m17)) mensaje(m17) else sprintf(
    "%d líneas, md5 %s (esperado %d y %s); %d comunas postergadas, %d filas suyas en un SLEP, %d establecimientos municipales en el motor y %d comunas sin ninguno; último año de traspaso %d, ANIO_EN_CURSO %d; control con una línea menos: %s",
    m17$real$n, m17$real$md5, CONJUNTO_SLEP$n, CONJUNTO_SLEP$md5, m17$comunas, m17$en_slep, m17$municipales,
    m17$sin_municipales, m17$ultimo, m17$en_curso,
    if (m17_ctl_detecta) "detectado" else "no detectado")
)

# ---- M18. Los motivos de 2015 dicen que el código no tiene significado publicado (D40-3) ----

# Sobre el JSON del motor: en ANIO_MARCAS_SIN_GLOSA, todo resultado con simbología
# lleva la clave «<año>-<código>», cuyo texto nombra ese código y dice que su
# significado no está publicado; en los demás años, ninguno. Cuántos hay de cada
# código se recuenta sobre las dos bases de ese año, sin pasar por el paso 31.
TEXTO_SIN_GLOSA <- "cuyo significado no está publicado"
m18_evaluar <- function(anio, cod, motivos) {
  de_2015 <- anio == ANIO_MARCAS_SIN_GLOSA
  numero <- sub("^.*-", "", cod)
  texto <- unname(motivos[cod])
  propio <- grepl(TEXTO_SIN_GLOSA, texto, fixed = TRUE) & startsWith(cod, paste0(ANIO_MARCAS_SIN_GLOSA, "-")) &
    mapply(grepl, sprintf("(código %s)", numero), texto, MoreArgs = list(fixed = TRUE))
  list(ok = !anyNA(texto) && any(de_2015) && identical(unname(propio), de_2015), por_codigo = c(table(numero[de_2015])))
}
m18 <- intentar({
  j <- extraer_json_motor(html)
  anio <- as.integer(unlist(j$simbologia$anio)); cod <- as.character(unlist(j$simbologia$cod))
  motivos <- unlist(j$meta$motivos_simbologia)
  marcas <- unlist(lapply(c("2m", "4b"), function(nv) {
    d <- readxl::read_excel(file.path(CARPETA_SIMCE, nv, sprintf("simce%s%d_rbd_final.xlsx", nv, ANIO_MARCAS_SIN_GLOSA)),
                            col_types = "text")
    names(d) <- tolower(names(d))
    unlist(lapply(c("lect", "mate"), function(p) {
      s <- rowSums(sapply(c("ade", "ele", "ins"), function(z) as.numeric(d[[sprintf("palu_eda_%s_%s%s_rbd", z, p, nv)]])))
      m <- sub("[.]0+$", "", trimws(d[[sprintf("marca_%s%s_rbd", p, nv)]]))
      m[!is.na(s) & s >= SUMA_NIVELES_MIN & s <= SUMA_NIVELES_MAX & !is.na(m) & nzchar(m)]
    }))
  }))
  ctl <- cod; ctl[which(anio == ANIO_MARCAS_SIN_GLOSA)[1]] <- "1"
  list(real = m18_evaluar(anio, cod, motivos), ctl = m18_evaluar(anio, ctl, motivos), base = c(table(marcas)))
})
m18_ok <- !es_error(m18) && m18$real$ok && identical(m18$real$por_codigo, m18$base)
m18_ctl_detecta <- !es_error(m18) && !m18$ctl$ok
comprobar(
  "M18", sprintf("Los resultados con simbología de %d dicen que el significado de su código no está publicado, y los de los demás años, su motivo", ANIO_MARCAS_SIN_GLOSA),
  m18_ok && m18_ctl_detecta,
  if (es_error(m18)) mensaje(m18) else sprintf(
    "por código en el motor %s y en las bases %s; control con el motivo de 2025 en una fila de %d: %s",
    paste(names(m18$real$por_codigo), m18$real$por_codigo, sep = ": ", collapse = ", "),
    paste(names(m18$base), m18$base, sep = ": ", collapse = ", "), ANIO_MARCAS_SIN_GLOSA,
    if (m18_ctl_detecta) "detectado" else "no detectado")
)

# ---- M19. Cada porcentaje se redondea una sola vez (D40-4 y D40-5) ----

# Para cada Servicio Local, cada comuna y el país, en cada nivel, prueba y año,
# con la casilla de simbología desmarcada y marcada: los tres porcentajes y los
# estudiantes evaluados que entrega el motor, contra el cálculo hecho aquí desde
# simce_rbd.parquet, sin pasar por 10_utils.R. Los tres niveles suman entre 99,9 y
# 100,1. Controles: con el porcentaje publicado en lugar de los estudiantes, y con
# Elemental calculado por resta (las dos reglas de D40-4 que reemplaza D40-5),
# tiene que haber diferencias.
HOLGURA_SUMA_NIVELES <- 0.1
JS_M19 <- "(() => { const antes = SimceData.getExcluirSimb(); const filas = [];
  const T = SimceData.SLEPS.map(e => ['S' + e.cod_slep, { kind: 'slep', rbds: e.rbds }])
    .concat(DATA.comunas.map(c => ['C' + c.cod, { kind: 'comuna', comunas: [String(c.cod)] }]))
    .concat([['N', { kind: 'nacional' }]]);
  for (const ex of [false, true]) { SimceData.setExcluirSimb(ex);
    for (const [id, t] of T) for (const nv of ['4b', '2m']) for (const pr of ['lect', 'mate'])
      for (const p of SimceData.generateSeriesGseCombinado(t, DATA.meta.niveles[nv], DATA.meta.pruebas[pr]))
        if (p.pct != null) filas.push([id, +ex, nv, pr, p.year, p.n_eval, p.pct, p.pct_ele, p.pct_ins].join(','));
  }
  SimceData.setExcluirSimb(antes); return filas.join('\\n'); })()"
# Filas con resultado por estándar (D36-1), escritas aquí por cuenta propia.
filas_con_resultado_propias <- function() {
  d <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "simce_rbd.parquet")))
  suma <- d$palu_eda_ade + d$palu_eda_ele + d$palu_eda_ins
  d[!is.na(suma) & suma >= SUMA_NIVELES_MIN & suma <= SUMA_NIVELES_MAX & !is.na(d$cod_grupo), ]
}
# Décimos de punto de `parte` sobre `total`, enteros, con los empates hacia arriba.
decimos <- function(parte, total) floor((2000 * parte + total) / (2 * total))
distinto <- function(v, w) sum(is.na(v) | abs(v - w) > 1e-6)
m19 <- intentar({
  d <- filas_con_resultado_propias()
  d$a <- round(d$nalu * d$palu_eda_ade / 100)
  d$e <- round(d$nalu * d$palu_eda_ele / 100)
  d$i <- round(d$nalu * d$palu_eda_ins / 100)
  d$a_publicado <- round(d$nalu * d$palu_eda_ade * 10)   # milésimos de estudiante
  sl <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet")))
  d$slep <- sl$cod_slep[match(as.character(d$rbd), as.character(sl$rbd))]
  unidades <- rbind(cbind(d, id = paste0("C", d$cod_com_rbd)), cbind(d, id = "N"),
                    cbind(d[!is.na(d$slep), ], id = paste0("S", d$slep[!is.na(d$slep)])))
  propio <- do.call(rbind, lapply(0:1, function(ex) {
    u <- if (ex == 1L) unidades[!unidades$simbologia, ] else unidades
    g <- stats::aggregate(u[c("nalu", "a", "e", "i", "a_publicado")], u[c("id", "nivel", "prueba", "anio")], sum)
    g$ex <- ex; g
  }))
  propio$llave <- paste(propio$id, propio$ex, propio$nivel, propio$prueba, propio$anio)
  motor <- utils::read.csv(text = con_motor(RUTA_MOTOR, ANCHO_PNG, ALTO_VENTANA, function(s) js(s, JS_M19)), header = FALSE,
                           col.names = c("id", "ex", "nivel", "prueba", "anio", "n", "ade", "ele", "ins"),
                           colClasses = c("character", "integer", "character", "character", rep("numeric", 5)))
  x <- merge(transform(motor, llave = paste(id, ex, nivel, prueba, anio))[c("llave", "n", "ade", "ele", "ins")],
             propio[c("llave", "nalu", "a", "e", "i", "a_publicado")], by = "llave")
  suma <- x$ade + x$ele + x$ins
  list(filas = nrow(x), motor = nrow(motor), propio = nrow(propio), n = distinto(x$n, x$nalu),
       ade = distinto(x$ade * 10, decimos(x$a, x$nalu)), ele = distinto(x$ele * 10, decimos(x$e, x$nalu)),
       ins = distinto(x$ins * 10, decimos(x$i, x$nalu)),
       suma = sum(abs(suma - 100) > HOLGURA_SUMA_NIVELES + 1e-6), no_cien = sum(abs(suma - 100) > 1e-6),
       ctl_publicado = distinto(decimos(x$a_publicado / 1000, x$nalu), decimos(x$a, x$nalu)),
       ctl_resta = distinto(1000 - decimos(x$a, x$nalu) - decimos(x$i, x$nalu), decimos(x$e, x$nalu)))
})
comprobar(
  "M19", "Los tres niveles se redondean una sola vez, desde el número de estudiantes, en los Servicios Locales, las comunas y el país",
  !es_error(m19) && m19$filas > 0 && m19$filas == m19$motor && m19$filas == m19$propio && m19$n == 0 &&
    m19$ade == 0 && m19$ele == 0 && m19$ins == 0 && m19$suma == 0 && m19$ctl_publicado > 0 && m19$ctl_resta > 0,
  if (es_error(m19)) mensaje(m19) else sprintf(
    "%d puntos (motor %d, cálculo propio %d); distintos: evaluados %d, Adecuado %d, Elemental %d, Insuficiente %d; suman 99,9 o 100,1: %d, fuera de eso: %d; controles: con el porcentaje publicado %d, con Elemental por resta %d",
    m19$filas, m19$motor, m19$propio, m19$n, m19$ade, m19$ele, m19$ins, m19$no_cien, m19$suma, m19$ctl_publicado, m19$ctl_resta)
)

# ---- M20. Cada establecimiento muestra las cifras de la Agencia (D40-5) ----

# En el motor se leen los establecimientos del Servicio Local Costa Central y una
# muestra fija del país (leerlos todos recorrería la tabla miles de veces): los
# tres porcentajes de generateSeriesByEstab() contra los de la base de la Agencia,
# con un decimal. En R se cubren todas las filas: redondear una vez desde el número
# de estudiantes devuelve el porcentaje publicado. Ningún RBD va al informe.
# Control: con Elemental calculado por resta tiene que haber diferencias.
SEMILLA_M20    <- 20261231L
N_MUESTRA_M20  <- 200L   # establecimientos del resto del país
COD_SLEP_M20   <- 503L   # SLEP Costa Central
m20 <- intentar({
  d <- filas_con_resultado_propias()
  pub <- function(x) floor(x * 10 + 0.5 + 1e-6)   # la base trae un decimal; 2013, más
  todas <- c(ade = distinto(decimos(round(d$nalu * d$palu_eda_ade / 100), d$nalu), pub(d$palu_eda_ade)),
             ele = distinto(decimos(round(d$nalu * d$palu_eda_ele / 100), d$nalu), pub(d$palu_eda_ele)),
             ins = distinto(decimos(round(d$nalu * d$palu_eda_ins / 100), d$nalu), pub(d$palu_eda_ins)))
  sl <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet")))
  propios <- intersect(as.character(sl$rbd[as.integer(sl$cod_slep) == COD_SLEP_M20]), as.character(d$rbd))
  otros <- sort(setdiff(unique(as.character(d$rbd)), propios))
  set.seed(SEMILLA_M20); elegidos <- c(propios, sample(otros, N_MUESTRA_M20))
  expr <- sprintf("(() => { const o = []; for (const rbd of %s) for (const nv of ['4b', '2m']) for (const pr of ['lect', 'mate'])
    for (const p of SimceData.generateSeriesByEstab({ rbd, nivel: DATA.meta.niveles[nv], prueba: DATA.meta.pruebas[pr] }))
      if (p.pct != null) o.push([rbd, nv, pr, p.year, p.pct, p.pct_ele, p.pct_ins].join(',')); return o.join('\\n'); })()",
    jsonlite::toJSON(elegidos))
  motor <- utils::read.csv(text = con_motor(RUTA_MOTOR, ANCHO_PNG, ALTO_VENTANA, function(s) js(s, expr)), header = FALSE,
                           col.names = c("rbd", "nivel", "prueba", "anio", "m_ade", "m_ele", "m_ins"),
                           colClasses = c("character", "character", "character", rep("numeric", 4)))
  d$rbd <- as.character(d$rbd)
  base <- d[d$rbd %in% elegidos, ]
  x <- merge(motor, base, by = c("rbd", "nivel", "prueba", "anio"))
  list(propios = length(propios), filas = nrow(x), motor = nrow(motor), base = nrow(base), total = nrow(d), todas = sum(todas),
       ade = distinto(x$m_ade * 10, pub(x$palu_eda_ade)), ele = distinto(x$m_ele * 10, pub(x$palu_eda_ele)),
       ins = distinto(x$m_ins * 10, pub(x$palu_eda_ins)),
       ctl = distinto(1000 - pub(x$palu_eda_ade) - pub(x$palu_eda_ins), pub(x$palu_eda_ele)))
})
comprobar(
  "M20", "Cada establecimiento muestra los tres porcentajes que publica la Agencia de Calidad de la Educación, con su decimal",
  !es_error(m20) && m20$propios > 0 && m20$filas > 0 && m20$filas == m20$motor && m20$filas == m20$base && m20$todas == 0 &&
    m20$ade == 0 && m20$ele == 0 && m20$ins == 0 && m20$ctl > 0,
  if (es_error(m20)) mensaje(m20) else sprintf(
    "%d resultados de %d establecimientos en el motor; distintos: Adecuado %d, Elemental %d, Insuficiente %d; en las %d filas de la base, distintos %d; control con Elemental por resta: %d",
    m20$filas, m20$propios + N_MUESTRA_M20, m20$ade, m20$ele, m20$ins, m20$total, m20$todas, m20$ctl)
)

# ---- M21. Los porcentajes de los gráficos llevan un decimal y caben (D40-5) ----

# Lee los rótulos de la comparación (con los tres niveles a la vista) y del
# panorama. Los de los ejes quedan fuera: son las marcas de 0 a 100. Control: un
# rótulo sin decimal plantado tiene que contarse.
ANCHOS_M21 <- c(1280L, 375L)
JS_M21 <- "(() => { const r = { n: 0, sin_decimal: 0, anchos: 0, ocultos: document.querySelectorAll('svg [data-oculta]').length };
  document.querySelectorAll('svg.sparkline-svg, svg.bars-svg, svg.panorama-svg').forEach(s => {
    const cajas = [...s.querySelectorAll('rect')].map(q => q.getBBox());
    [...s.querySelectorAll('text')].filter(t => /%/.test(t.textContent) && !t.closest('.tick')).forEach(t => {
      r.n++; if (!/^([AEI] )?\\d{1,3},\\d%[^\\d%]*$/.test(t.textContent)) r.sin_decimal++;
      const b = t.getBBox(), cx = b.x + b.width / 2, cy = b.y + b.height / 2;
      const q = cajas.find(c => cx > c.x && cx < c.x + c.width && cy > c.y && cy < c.y + c.height);
      if (q && !s.classList.contains('sparkline-svg') && b.width > q.width) r.anchos++;
    }); }); return JSON.stringify(r); })()"
JS_TRES_NIVELES <- "[...document.querySelectorAll('button')].find(b => b.innerText.trim().startsWith('Mostrar niveles')).click()"
JS_PLANTAR_ENTERO <- "(() => { const t = [...document.querySelectorAll('svg.sparkline-svg text')].find(x => /%/.test(x.textContent)); t.dataset.antes = t.textContent; t.textContent = '35%'; })()"
m21 <- intentar(do.call(rbind, lapply(ANCHOS_M21, function(ancho) {
  comp <- con_motor(RUTA_MOTOR, ancho, ALTO_VENTANA, function(s) {
    js(s, JS_TRES_NIVELES); Sys.sleep(ESPERA_CLIC_S); cuadro(s)
    m <- js_json(s, JS_M21); js(s, JS_PLANTAR_ENTERO)
    c(m, ctl = js_json(s, JS_M21)$sin_decimal - m$sin_decimal)
  })
  pano <- con_motor(RUTA_MOTOR, ancho, ALTO_VENTANA, function(s) c(js_json(s, JS_M21), ctl = 1),
                    hash = "#panorama", esperar_js = JS_ESPERA_PANORAMA)
  rbind(data.frame(vista = "comparación", ancho = ancho, comp), data.frame(vista = "panorama", ancho = ancho, pano))
})))
comprobar(
  "M21", "Todo porcentaje de los gráficos lleva un decimal, cabe en su barra y ninguno se oculta, a 1280 y 375 px",
  !es_error(m21) && all(m21$n > 0) && all(m21$sin_decimal == 0) && all(m21$anchos == 0) && all(m21$ocultos == 0) && all(m21$ctl == 1),
  if (es_error(m21)) mensaje(m21) else paste(sprintf("%s %d: %d rótulos, sin decimal %d, más anchos que su barra %d, ocultos %d, control %d",
    m21$vista, m21$ancho, m21$n, m21$sin_decimal, m21$anchos, m21$ocultos, m21$ctl), collapse = "; ")
)

# ---- M22. Las marcas de 2014 son las que muestra la Agencia (D40-6) ----

# Sobre el JSON del motor y las dos bases de 2014, sin pasar por el paso 31: los
# resultados con simbología de ese año son los que traen porcentaje y marca junto
# al puntaje. El texto de la base decide el código: 2 para las causas ajenas a la
# Agencia (que ella muestra con «*») y 3 para «Alumnos insuficientes» (con «**»).
# Control: con el código 1 para «Alumnos insuficientes» tiene que haber diferencia.
SIGNO_2014 <- c("Ajenas a la Agencia: Resultados no representativos" = "2", "Alumnos insuficientes" = "3")
m22 <- intentar({
  j <- extraer_json_motor(html)
  cod <- as.character(unlist(j$simbologia$cod))[as.integer(unlist(j$simbologia$anio)) == 2014L]
  marcas <- unlist(lapply(c("2m", "4b"), function(nv) {
    d <- readxl::read_excel(file.path(CARPETA_SIMCE, nv, sprintf("simce%s2014_rbd_final.xlsx", nv)), col_types = "text")
    names(d) <- tolower(names(d))
    unlist(lapply(c("lect", "mate"), function(p) {
      s <- rowSums(sapply(c("ade", "ele", "ins"), function(z) as.numeric(d[[sprintf("palu_eda_%s_%s%s_rbd", z, p, nv)]])))
      m <- trimws(d[[sprintf("marca_%s%s_rbd", p, nv)]])
      m[!is.na(s) & s >= SUMA_NIVELES_MIN & s <= SUMA_NIVELES_MAX & !is.na(m) & nzchar(m)]
    }))
  }))
  con_uno <- replace(SIGNO_2014, "Alumnos insuficientes", "1")
  list(motor = c(table(cod)), base = c(table(unname(SIGNO_2014[marcas]), useNA = "ifany")),
       ctl = c(table(unname(con_uno[marcas]), useNA = "ifany")))
})
comprobar(
  "M22", "Los resultados con simbología de 2014 son los que la Agencia marca, con el motivo del signo que muestra",
  !es_error(m22) && length(m22$motor) > 0 && identical(m22$motor, m22$base) && !identical(m22$motor, m22$ctl),
  if (es_error(m22)) mensaje(m22) else sprintf(
    "por código en el motor %s y en las bases %s; control con el código 1: %s",
    paste(names(m22$motor), m22$motor, sep = ": ", collapse = ", "), paste(names(m22$base), m22$base, sep = ": ", collapse = ", "),
    if (!identical(m22$motor, m22$ctl)) "detectado" else "no detectado")
)

# ---- M23. Las marcas de 2° medio de 2018 son las que muestra la Agencia (D40-7) ----

# Sobre el JSON del motor, el archivo de lo leído en la ficha y las bases de 2017,
# 2018 y 2022, sin pasar por el paso 31. Tres cotejos:
# - el motor señala exactamente los resultados que la ficha muestra con signo, cada
#   uno con su código (2 para «*» y 3 para «**»);
# - el archivo cubre todos los resultados que la base de 2018 señala con el código 3
#   de marcadif, que dice que hay marca ese año o en la medición anterior;
# - lo leído no contradice a las bases vecinas. Si en 2017 el resultado no llevaba
#   marca, la de marcadif es la de 2018. Y si en 2022 no la lleva y su marcadif dice
#   que la hay, también es la de 2018; si no lo dice, en 2018 no la había.
# Control: con un resultado de menos en el motor y con un signo invertido en lo
# leído tiene que haber diferencias.
m23 <- intentar({
  base_2m <- function(anio) {
    d <- readxl::read_excel(file.path(CARPETA_SIMCE, "2m", sprintf("simce2m%d_rbd_final.xlsx", anio)), col_types = "text")
    names(d) <- tolower(names(d))
    do.call(rbind, lapply(c("lect", "mate"), function(p) {
      col <- function(x) d[[sprintf("%s_%s2m_rbd", x, p)]]
      s <- rowSums(sapply(c("ade", "ele", "ins"), function(z) as.numeric(col(paste0("palu_eda_", z)))))
      data.frame(llave = paste(d$rbd, p), con = !is.na(s) & s >= SUMA_NIVELES_MIN & s <= SUMA_NIVELES_MAX,
                 marca = !is.na(col("marca")) & nzchar(trimws(col("marca"))), dif = col("marcadif"))
    }))
  }
  de_2017 <- base_2m(2017L); de_2018 <- base_2m(2018L); de_2022 <- base_2m(2022L)
  leidas <- utils::read.csv2(here::here("20_insumos", "auxiliares", ARCHIVO_MARCAS_2018), quote = "",
                             colClasses = "character")
  leidas$llave <- paste(leidas$rbd, leidas$prueba)
  con_signo <- leidas[leidas$signo != "ninguno", ]
  ficha <- sort(paste(con_signo$llave, ifelse(con_signo$signo == "*", "2", "3")))
  j <- extraer_json_motor(html)$simbologia
  es <- as.integer(unlist(j$anio)) == 2018L & unlist(j$nivel) == "2m"
  motor <- sort(paste(unlist(j$rbd), unlist(j$prueba), unlist(j$cod))[es])
  senaladas <- de_2018$llave[de_2018$con & de_2018$dif %in% CODIGO_MARCADIF_2018]
  a <- de_2017[match(leidas$llave, de_2017$llave), ]
  b <- de_2022[match(leidas$llave, de_2022$llave), ]
  si <- function(x) !is.na(x) & x
  regla <- ifelse(si(a$con) & !si(a$marca), TRUE,
                  ifelse(si(b$con) & !si(b$marca), b$dif %in% CODIGO_MARCADIF_2018, NA))
  contradice <- function(marcado) sum(!is.na(regla) & regla != marcado)
  marcado <- leidas$signo != "ninguno"
  volteado <- marcado; k <- which(!is.na(regla))[1]; volteado[k] <- !volteado[k]
  list(motor = length(motor), ficha = length(ficha), iguales = identical(motor, ficha),
       cubre = setequal(leidas$llave, senaladas), leidas = nrow(leidas), decide = sum(!is.na(regla)),
       contradice = contradice(marcado), marca_base = sum(de_2018$marca & de_2018$con),
       ctl = !identical(motor[-1], ficha) && contradice(volteado) == contradice(marcado) + 1L)
})
comprobar(
  "M23", "Los resultados con simbología de 2° medio de 2018 son los que la ficha de la Agencia muestra con signo",
  !es_error(m23) && m23$motor > 0 && m23$iguales && m23$cubre && m23$contradice == 0 && m23$marca_base == 0 && m23$ctl,
  if (es_error(m23)) mensaje(m23) else sprintf(
    "en el motor %d y en la fuente %d, iguales: %s; leídos %d, todos los que señala la base: %s; las bases de 2017 y 2022 deciden %d y contradicen %d; marcas propias de la base: %d; control con uno de menos y con un signo invertido: %s",
    m23$motor, m23$ficha, m23$iguales, m23$leidas, m23$cubre, m23$decide, m23$contradice, m23$marca_base,
    if (m23$ctl) "detectado" else "no detectado")
)

# ---- Salida ----------------------------------------------------------------

tabla <- do.call(rbind, resultados$filas)
fallan <- sum(tabla$estado == "FALLA")

cat("\n")
cat(sprintf("Resultado: %d pruebas, %d pasan, %d fallan (en %.0f segundos)\n",
            nrow(tabla), sum(tabla$estado == "PASA"), fallan,
            as.numeric(difftime(Sys.time(), inicio_bateria, units = "secs"))))

if (fallan > 0) quit(status = 1)
