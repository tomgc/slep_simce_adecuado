# =============================================================================
# 10_html.R — Utilidades comunes de los generadores de HTML (pasos 33 y 36)
# -----------------------------------------------------------------------------
# Las cargan 33_generar_html.R y 36_generar_trayectorias.R. Reúne lo que antes
# estaba copiado en ambos: el reemplazo literal de marcadores y la inserción del
# encabezado y el menú de vistas del sitio desde 30_procesamiento/
# 33_fragmento_sitio.html, su fuente única (deuda técnica de v33). Desde el
# encargo pendientes s35b también incrusta la tipografía gobCL (D33-4), con la
# familia propia "gobCL-sitio" desde el encargo pendientes s35c (D35-9). Desde el
# encargo s35k sustituye los marcadores del rango de años (D35-19); desde el
# s35l, el de los años sin Simce de la vista, y desde el s35m (Q-80), sus formas
# con «ni» y de rango, en la vista y en el motor.
# =============================================================================

RUTA_FRAGMENTO_SITIO <- here::here("30_procesamiento", "33_fragmento_sitio.html")
MARCADOR_SITIO_CSS   <- "/*__SITIO_CSS__*/"
MARCADOR_SITIO_HTML  <- "<!--__SITIO_HTML__-->"
MARCADOR_FUENTES     <- "/*__FUENTES__*/"
PATRON_SITIO_RESTO   <- "__SITIO_[A-Z]+__|__HREF_[A-Z]+__|__FUENTES__"

# Rango de años del sitio (D35-19): el fragmento y las plantillas escriben el
# primer y el último año de los datos con estos marcadores, que cada generador
# sustituye con los años de su página (meta$anios del motor, DATA$anios de la
# vista). Así, una base Simce nueva cambia el rango sin editar las plantillas.
MARCADOR_ANIO_MIN <- "__ANIO_MIN__"
MARCADOR_ANIO_MAX <- "__ANIO_MAX__"
# Años sin Simce (encargo s35l, R-41; s35m, Q-80): las dos páginas los escriben
# con estos marcadores, que cada generador sustituye con ANIOS_SIN_SIMCE de
# 10_configuracion.R. Hay uno por forma: la enumeración con «y» («2019, 2020 y
# 2021»), la enumeración con «ni» («2019, 2020 ni 2021») y los dos extremos del
# rango, cuyo conector queda en la plantilla («2019 a 2021», «2019–2021»), como
# en el rango de los datos. Llevan el prefijo __ANIO_ para que el patrón de
# resto también detenga una versión mal escrita.
MARCADOR_ANIOS_SIN_SIMCE       <- "__ANIO_SIN_SIMCE__"
MARCADOR_ANIOS_SIN_SIMCE_NI    <- "__ANIO_SIN_SIMCE_NI__"
MARCADOR_ANIOS_SIN_SIMCE_DESDE <- "__ANIO_SIN_SIMCE_DESDE__"
MARCADOR_ANIOS_SIN_SIMCE_HASTA <- "__ANIO_SIN_SIMCE_HASTA__"
# Resto: cualquier texto con el prefijo, para detener también un marcador mal
# escrito (p. ej. "__ANIO_MIN_"). Ninguna biblioteca de 10_utils lo contiene.
PATRON_ANIO_RESTO <- "__ANIO_[A-Za-z_]*"

# Tipografía del sitio (D33-4, pendiente 3 de v34; D35-9): dos .otf de gobCL,
# Regular (400) y Bold (700), vendorizados de terceros en 10_utils/fuentes/ con
# su nombre original. Los pesos 800 y 900 de las reglas caen en la Bold. Cada
# uno se incrusta en base64 como una regla @font-face de la familia propia
# "gobCL-sitio" con su peso: el nombre propio impide que una gobCL instalada en
# el equipo sustituya a la incrustada u oculte una falla de la incrustación.
# insertar_sitio() se detiene si el md5 de un archivo no coincide con el
# declarado aquí (un .otf cambiado o corrupto no llega a las páginas).
CARPETA_FUENTES <- here::here("10_utils", "fuentes")
FUENTES_GOBCL <- data.frame(
  archivo = c("gobCL_Regular.otf", "gobCL_Bold.otf"),
  peso    = c(400L, 700L),
  md5     = c("0257bb4b62d5ec557627aa0136f1e1dc",
              "a7407ed6a70160cdb96021f83808a94c"),
  stringsAsFactors = FALSE
)
# Regla @font-face de cada archivo (peso, base64), terminada en salto de línea.
FORMATO_FONT_FACE <- paste0(
  '@font-face { font-family: "gobCL-sitio"; font-style: normal; font-weight: %d;\n',
  '  font-display: swap; src: url(data:font/otf;base64,%s) format("opentype"); }\n'
)

# Enlaces de las dos primeras entradas del menú según la página. En el motor
# cambian la dirección de la misma página; en la vista de trayectorias abren el
# motor (D33-2). La tercera entrada siempre abre trayectorias.html.
SITIO_PAGINAS <- list(
  motor = list(
    activa = "comparacion",
    hrefs  = c(COMPARACION = "#comparacion", PANORAMA = "#panorama", ALERTAS = "#alertas")
  ),
  trayectorias = list(
    activa = "trayectorias",
    hrefs  = c(COMPARACION = "index.html", PANORAMA = "index.html#panorama", ALERTAS = "index.html#alertas")
  )
)

# Reemplaza la única aparición de `marcador` por `valor`, sin interpretar
# barras invertidas ni expresiones regulares en `valor` (el código minificado
# las contiene). Se detiene si el marcador no aparece exactamente una vez.
reemplazar_literal <- function(texto, marcador, valor) {
  pos <- gregexpr(marcador, texto, fixed = TRUE)[[1]]
  if (length(pos) != 1L || pos[1] < 0) {
    stop("El marcador debe aparecer exactamente una vez: ", marcador,
         " (apariciones: ", sum(pos > 0), ")")
  }
  paste0(substr(texto, 1L, pos - 1L), valor,
         substr(texto, pos + nchar(marcador), nchar(texto)))
}

# Enumera años en castellano con `conjuncion` antes del último: «2019»,
# «2019 y 2020», «2019, 2020 y 2021»; con "ni", «2019, 2020 ni 2021».
enumerar_anios <- function(anios, conjuncion = "y") {
  anios <- as.character(sort(as.integer(anios)))
  n <- length(anios)
  if (n <= 1L) return(paste(anios, collapse = ""))
  paste(paste(anios[-n], collapse = ", "), conjuncion, anios[[n]])
}

# Devuelve el primer y el último año de `anios`, para escribirlos como rango
# («2019 a 2021», «2019–2021»). Se detiene si no son un tramo consecutivo:
# el rango nombraría años que no están. `nombre` identifica los años en el
# mensaje (p. ej., "ANIOS_SIN_SIMCE").
tramo_anios <- function(anios, nombre) {
  anios <- sort(unique(as.integer(anios)))
  if (!identical(anios, seq(anios[[1L]], anios[[length(anios)]]))) {
    stop(nombre, " no es un tramo consecutivo (", paste(anios, collapse = ", "),
         "): no puede escribirse como rango")
  }
  as.character(anios[c(1L, length(anios))])
}

# Reemplaza todas las apariciones de MARCADOR_ANIO_MIN y MARCADOR_ANIO_MAX en
# `texto` por el primer y el último año de `anios` y, si se pasa
# `anios_sin_simce` (ANIOS_SIN_SIMCE), las de cada marcador de años sin Simce
# que la página trae por su forma: MARCADOR_ANIOS_SIN_SIMCE y _NI por esos años
# enumerados con «y» y con «ni», y _DESDE y _HASTA por los extremos del tramo
# (tramo_anios(), que se detiene si no es consecutivo). Se detiene si `anios`
# no trae años, si falta MARCADOR_ANIO_MIN o MARCADOR_ANIO_MAX, si con
# `anios_sin_simce` la página no trae ningún marcador de años sin Simce o trae
# un solo extremo del tramo, o si queda algún texto con el prefijo __ANIO_ sin
# sustituir (como un marcador de datos sin reemplazar).
sustituir_anios <- function(texto, anios, anios_sin_simce = NULL) {
  anios <- as.integer(unlist(anios))
  if (length(anios) == 0L || anyNA(anios)) {
    stop("No hay años para sustituir los marcadores de rango")
  }
  valores <- list(as.character(min(anios)), as.character(max(anios)))
  names(valores) <- c(MARCADOR_ANIO_MIN, MARCADOR_ANIO_MAX)
  if (!is.null(anios_sin_simce)) {
    anios_sin_simce <- as.integer(unlist(anios_sin_simce))
    if (length(anios_sin_simce) == 0L || anyNA(anios_sin_simce)) {
      stop("No hay años sin Simce para sustituir sus marcadores")
    }
    formas <- c(MARCADOR_ANIOS_SIN_SIMCE, MARCADOR_ANIOS_SIN_SIMCE_NI,
                MARCADOR_ANIOS_SIN_SIMCE_DESDE, MARCADOR_ANIOS_SIN_SIMCE_HASTA)
    presentes <- formas[vapply(formas, grepl, logical(1), x = texto, fixed = TRUE)]
    if (length(presentes) == 0L) {
      stop("La página no trae ningún marcador de años sin Simce (",
           paste(formas, collapse = ", "), ")")
    }
    if (MARCADOR_ANIOS_SIN_SIMCE %in% presentes) {
      valores[[MARCADOR_ANIOS_SIN_SIMCE]] <- enumerar_anios(anios_sin_simce)
    }
    if (MARCADOR_ANIOS_SIN_SIMCE_NI %in% presentes) {
      valores[[MARCADOR_ANIOS_SIN_SIMCE_NI]] <- enumerar_anios(anios_sin_simce, "ni")
    }
    extremos <- c(MARCADOR_ANIOS_SIN_SIMCE_DESDE, MARCADOR_ANIOS_SIN_SIMCE_HASTA)
    if (any(extremos %in% presentes)) {
      if (!all(extremos %in% presentes)) {
        stop("La página trae un solo extremo del tramo de años sin Simce: ",
             intersect(extremos, presentes), " sin ", setdiff(extremos, presentes))
      }
      valores[extremos] <- as.list(tramo_anios(anios_sin_simce, "ANIOS_SIN_SIMCE"))
    }
  }
  for (marcador in names(valores)) {
    if (!grepl(marcador, texto, fixed = TRUE)) {
      stop("La página no trae el marcador ", marcador)
    }
    texto <- gsub(marcador, valores[[marcador]], texto, fixed = TRUE)
  }
  if (grepl(PATRON_ANIO_RESTO, texto)) {
    stop("Quedaron marcadores de años sin sustituir: ",
         paste(unique(regmatches(texto, gregexpr(PATRON_ANIO_RESTO, texto))[[1]]),
               collapse = ", "))
  }
  texto
}

# Devuelve el texto entre los comentarios SITIO_<bloque>_INICIO y _FIN del
# fragmento, sin las líneas de los propios comentarios.
bloque_fragmento <- function(fragmento, bloque) {
  ini <- paste0("<!-- SITIO_", bloque, "_INICIO -->\n")
  fin <- paste0("\n<!-- SITIO_", bloque, "_FIN -->")
  p_ini <- gregexpr(ini, fragmento, fixed = TRUE)[[1]]
  p_fin <- gregexpr(fin, fragmento, fixed = TRUE)[[1]]
  if (length(p_ini) != 1L || p_ini[1] < 0 || length(p_fin) != 1L || p_fin[1] < p_ini[1]) {
    stop("El fragmento del sitio no trae una sola vez el bloque ", bloque)
  }
  substr(fragmento, p_ini + nchar(ini), p_fin - 1L)
}

# Devuelve las reglas @font-face de `fuentes` (por omisión FUENTES_GOBCL), una
# por archivo, con el .otf incrustado como data:font/otf;base64 en una sola
# línea. Se detiene, nombrando el archivo, si falta o si su md5 no coincide.
css_fuentes_gobcl <- function(carpeta = CARPETA_FUENTES, fuentes = FUENTES_GOBCL) {
  reglas <- vapply(seq_len(nrow(fuentes)), function(i) {
    archivo <- fuentes$archivo[[i]]
    ruta <- file.path(carpeta, archivo)
    if (!file.exists(ruta)) stop("Falta la fuente ", archivo, " en ", carpeta)
    md5 <- unname(tools::md5sum(ruta))
    if (!identical(md5, fuentes$md5[[i]])) {
      stop("md5 inesperado en la fuente ", archivo, ": ", md5,
           " (se esperaba ", fuentes$md5[[i]], ")")
    }
    # jsonlite::base64_enc() parte el resultado en líneas: se unen, y se
    # comprueba que solo quede el alfabeto base64.
    b64 <- gsub("[\r\n]", "", jsonlite::base64_enc(readBin(ruta, "raw", file.size(ruta))))
    if (grepl("[^A-Za-z0-9+/=]", b64)) stop("base64 inválido para la fuente ", archivo)
    sprintf(FORMATO_FONT_FACE, fuentes$peso[[i]], b64)
  }, character(1))
  paste(reglas, collapse = "")
}

# Inserta el estilo y el marcado del encabezado y del menú en `plantilla`,
# con los enlaces y la entrada activa de `pagina` ("motor" o "trayectorias"),
# y la tipografía gobCL (familia "gobCL-sitio") en el marcador de fuentes del
# bloque CSS. Se detiene si falta un marcador, si queda alguno sin reemplazar
# o si una fuente no pasa la verificación de md5.
insertar_sitio <- function(plantilla, pagina) {
  cfg <- SITIO_PAGINAS[[pagina]]
  if (is.null(cfg)) stop("Página desconocida para el fragmento del sitio: ", pagina)

  fragmento <- paste(readLines(RUTA_FRAGMENTO_SITIO, encoding = "UTF-8", warn = FALSE),
                     collapse = "\n")
  css      <- bloque_fragmento(fragmento, "CSS")
  marcado  <- bloque_fragmento(fragmento, "HTML")
  css      <- reemplazar_literal(css, MARCADOR_FUENTES, css_fuentes_gobcl())

  for (nombre in names(cfg$hrefs)) {
    marcado <- reemplazar_literal(marcado, paste0("__HREF_", nombre, "__"), cfg$hrefs[[nombre]])
  }
  marcado <- reemplazar_literal(
    marcado,
    sprintf('class="view-tab" data-vista="%s"', cfg$activa),
    sprintf('class="view-tab is-active" aria-current="page" data-vista="%s"', cfg$activa)
  )

  html <- reemplazar_literal(plantilla, MARCADOR_SITIO_CSS, css)
  html <- reemplazar_literal(html, MARCADOR_SITIO_HTML, marcado)
  if (grepl(PATRON_SITIO_RESTO, html)) {
    stop("Quedaron marcadores del sitio sin reemplazar: ",
         paste(unique(regmatches(html, gregexpr(PATRON_SITIO_RESTO, html))[[1]]),
               collapse = ", "))
  }
  html
}
