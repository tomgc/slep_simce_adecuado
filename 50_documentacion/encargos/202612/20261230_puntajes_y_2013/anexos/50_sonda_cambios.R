# Sonda del encargo 20261230_puntajes_y_2013. Dice qué cambió entre unas salidas
# guardadas y las de ahora, sin mostrar datos:
#   - de los seis intermedios, cuáles difieren;
#   - del motor, qué bloques del JSON difieren (sin la fecha de generación) y
#     cuántas líneas del resto de la página;
#   - si lo de 2014 en adelante es igual: en los intermedios y en los bloques con
#     año, sin las filas de 2013; en los dos bloques sin año (rbds_por_nivel y
#     rbd_gse), que no falte nada de lo que había;
#   - cuántos resultados cambian el código de su motivo, y de qué año son.
# Uso, desde la raíz del repositorio: Rscript <esta ruta> <carpeta con las guardadas> [--plantar]
#   --plantar   cambia en memoria un dato de 2025 del motor (control positivo)
# Última línea: CAMBIOS: intermedios <lista> | motor <lista> | resto <n> lineas | desde 2014 <igual|distinto> | motivos <n> de <años>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_cambios")
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) >= 1L, dir.exists(args[1]))
INTERMEDIOS <- c("comunas_chile", "establecimientos_chile", "simce_comunal", "simce_rbd",
                 "slep_cc_establecimientos", "sleps_chile")
PATRON <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
antes <- function(f) file.path(args[1], f)
ahora <- function(f) here::here("40_salidas", if (grepl("parquet$", f)) "intermedios" else "", f)
lista <- function(x) if (length(x)) paste(sort(unique(x), method = "radix"), collapse = ",") else "ninguno"
desde_2014 <- function(d) { if ("anio" %in% names(d)) d <- d[d$anio != 2013L, , drop = FALSE]; rownames(d) <- NULL; d }

tabla <- function(ruta) as.data.frame(arrow::read_parquet(ruta))
a_int <- lapply(paste0(INTERMEDIOS, ".parquet"), function(f) tabla(antes(f)))
b_int <- lapply(paste0(INTERMEDIOS, ".parquet"), function(f) tabla(ahora(f)))
dif <- INTERMEDIOS[!mapply(identical, a_int, b_int)]
iguales <- all(mapply(function(a, b) identical(desde_2014(a), desde_2014(b)), a_int, b_int))

leer_motor <- function(ruta) {
  h <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  m <- regmatches(h, gregexpr(PATRON, h))[[1]]
  stopifnot("Se esperaba un bloque de datos en el motor" = length(m) == 1L)
  t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON, "\\1", m)), type = "gzip"))
  Encoding(t) <- "UTF-8"
  j <- jsonlite::fromJSON(t, simplifyVector = FALSE)
  j$meta$fecha_generacion <- NULL
  list(resto = strsplit(sub(m, "", h, fixed = TRUE), "\n", fixed = TRUE)[[1]], j = j)
}
a <- leer_motor(antes("motor_comparacion.html")); b <- leer_motor(ahora("motor_comparacion.html"))
if ("--plantar" %in% args) {
  i <- which(unlist(b$j$datos$anio) == 2025L)[1]
  b$j$datos$pct[[i]] <- b$j$datos$pct[[i]] + 1
}
stopifnot("Cambió la lista de bloques del motor" = identical(names(a$j), names(b$j)),
          "Cambió el número de líneas de la página" = length(a$resto) == length(b$resto))
bloques <- names(a$j)[!vapply(names(a$j), function(k) identical(a$j[[k]], b$j[[k]]), logical(1))]
# Un bloque por columnas, como tabla; un vacío del JSON (NULL) pasa a NA.
columnas <- function(x) {
  as.data.frame(lapply(x[setdiff(names(x), "rows")], function(v) { v[vapply(v, is.null, logical(1))] <- NA; unlist(v) }))
}
un_bloque <- function(k) {
  x <- a$j[[k]]; y <- b$j[[k]]
  if (k == "meta") {
    x$anios <- y$anios <- x$motivos_simbologia <- y$motivos_simbologia <- NULL
    return(identical(x, y))
  }
  if (!is.null(x$anio)) {
    x <- columnas(x); y <- columnas(y)
    if (k == "simbologia") x$cod <- y$cod <- NULL
    return(identical(desde_2014(x), desde_2014(y)))
  }
  if (k %in% c("rbds_por_nivel", "rbd_gse")) {
    junta <- function(z) vapply(z, function(f) paste(unlist(f), collapse = "|"), "")
    return(all(junta(x) %in% junta(y)))
  }
  FALSE
}
bien <- vapply(bloques, un_bloque, logical(1))
if (!all(bien)) cat("bloques con un cambio que no es sumar 2013 ni un motivo:", lista(bloques[!bien]), "\n")

s <- desde_2014(columnas(a$j$simbologia)); t <- desde_2014(columnas(b$j$simbologia))
motivo <- if (nrow(s) == nrow(t)) s$cod != t$cod else rep(TRUE, nrow(t))
cat(sprintf("CAMBIOS: intermedios %s | motor %s | resto %d lineas | desde 2014 %s | motivos %d de %s\n",
            lista(dif), lista(bloques), sum(a$resto != b$resto), if (iguales && all(bien)) "igual" else "distinto",
            sum(motivo), lista(t$anio[motivo])))
