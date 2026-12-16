source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_motor_igual")
# Sonda del encargo 20261216_olas_directorio. Solo lectura.
# Compara el JSON completo de dos motores (argumento 1, antes; argumento 2,
# despues), sin meta$fecha_generacion. Imprime una linea:
#   motor_igual: <TRUE|FALSE> sleps=<n> slep_2027=<n>
# (sleps y slep_2027 son del segundo motor: filas del catalogo y SLEP distintos
# con anio_traspaso 2027).
# Argumento 3 opcional, "plantar": suma 1 al primer n_estab de `datos` del
# segundo motor, en memoria (control positivo: motor_igual FALSE).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 2:3, all(file.exists(args[1:2])))
leer <- function(ruta) {
  html <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  b64 <- regmatches(html, regexpr('atob\\("[A-Za-z0-9+/=]+"\\)', html))
  stopifnot(length(b64) == 1L)
  b64 <- sub('^atob\\("', "", sub('"\\)$', "", b64))
  J <- jsonlite::fromJSON(rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip")),
                          simplifyVector = FALSE)
  stopifnot(length(J$sleps) > 0L, length(J$datos$n_estab) > 0L)
  J$meta$fecha_generacion <- NULL
  J
}
a <- leer(args[1]); b <- leer(args[2])
if (length(args) == 3L && args[3] == "plantar") {
  b$datos$n_estab[[1]] <- b$datos$n_estab[[1]] + 1
}
s27 <- Filter(function(r) as.integer(r$anio_traspaso) == 2027L, b$sleps)
cat(sprintf("motor_igual: %s sleps=%d slep_2027=%d\n", identical(a, b), length(b$sleps),
            length(unique(vapply(s27, function(r) as.character(r$cod_slep), character(1))))))
