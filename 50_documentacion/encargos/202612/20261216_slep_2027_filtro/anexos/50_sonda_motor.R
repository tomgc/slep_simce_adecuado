source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_motor")
# Sonda del encargo 20261216_slep_2027_filtro. Solo lectura.
# Compara el JSON de dos motores (argumento 1, antes; argumento 2, despues).
# Sin `sleps` ni meta$fecha_generacion, el resto tiene que ser identico
# (resto_igual). Del catalogo `sleps` del segundo, las filas con
# anio_traspaso <= 2026, en su orden, tienen que ser identicas a las del
# primero (sleps_previos_igual). Imprime una linea:
#   motor: resto_igual=<TRUE|FALSE> sleps_previos_igual=<TRUE|FALSE>
#          previos=<n> nuevos_slep=<n> nuevos_rbd=<n>
# Argumento 3 opcional, "plantar": suma 1 al primer n_estab de `datos` y agrega
# una "x" al nom_rbd de la primera fila previa del segundo motor, en memoria
# (control positivo: las dos comparaciones dan FALSE).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 2:3, all(file.exists(args[1:2])))
leer <- function(ruta) {
  html <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  b64 <- regmatches(html, regexpr('atob\\("[A-Za-z0-9+/=]+"\\)', html))
  stopifnot(length(b64) == 1L)
  b64 <- sub('^atob\\("', "", sub('"\\)$', "", b64))
  J <- jsonlite::fromJSON(rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip")),
                          simplifyVector = FALSE)
  J$meta$fecha_generacion <- NULL
  J
}
a <- leer(args[1]); b <- leer(args[2])
anio <- function(r) as.integer(r$anio_traspaso)
prev_a <- Filter(function(r) anio(r) <= 2026L, a$sleps)
prev_b <- Filter(function(r) anio(r) <= 2026L, b$sleps)
nue_b  <- Filter(function(r) anio(r) == 2027L, b$sleps)
stopifnot(length(prev_a) == length(a$sleps))
if (length(args) == 3L && args[3] == "plantar") {
  b$datos$n_estab[[1]] <- b$datos$n_estab[[1]] + 1
  prev_b[[1]]$nom_rbd <- paste0(prev_b[[1]]$nom_rbd, "x")
}
a$sleps <- NULL; b$sleps <- NULL
cat(sprintf(
  "motor: resto_igual=%s sleps_previos_igual=%s previos=%d nuevos_slep=%d nuevos_rbd=%d\n",
  identical(a, b), identical(prev_a, prev_b), length(prev_b),
  length(unique(vapply(nue_b, function(r) as.character(r$cod_slep), character(1)))),
  length(unique(vapply(nue_b, function(r) as.character(r$rbd), character(1))))
))
