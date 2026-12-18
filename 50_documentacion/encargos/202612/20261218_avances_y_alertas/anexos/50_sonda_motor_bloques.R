source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_motor_bloques")
# Sonda del encargo 20261218_avances_y_alertas (D37-9).
# Compara el JSON embebido de dos motores (antes y después de T1), sin la
# fecha de generación, bloque por bloque del primer nivel. Con D37-9 solo se
# agrega el bloque `alertas`: ningún otro bloque cambia.
# Imprime «bloques_nuevos <lista>», «bloques_quitados <lista>» y
# «bloques_cambiados <lista>» («ninguno» si la lista está vacía).
# Uso: Rscript <ruta>/50_sonda_motor_bloques.R <motor_antes.html> <motor_despues.html> [plantar]
# Con «plantar», suma 1 al primer pct de `datos` del segundo motor, en memoria
# (control positivo: bloques_cambiados datos).

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 2L || (length(args) == 3L && args[3] == "plantar"),
          all(file.exists(args[1:2])))
if (!requireNamespace("jsonlite", quietly = TRUE)) stop("Falta el paquete jsonlite")

PATRON <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
leer <- function(ruta) {
  h <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  m <- regmatches(h, gregexpr(PATRON, h))[[1]]
  if (length(m) != 1L) stop("Se esperaba un bloque de datos en ", ruta, "; hay ", length(m))
  t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON, "\\1", m)), type = "gzip"))
  Encoding(t) <- "UTF-8"
  j <- jsonlite::fromJSON(t, simplifyVector = FALSE)
  j$meta$fecha_generacion <- NULL
  j
}
a <- leer(args[1]); b <- leer(args[2])
if (length(args) == 3L) b$datos$pct[[1]] <- b$datos$pct[[1]] + 1

lista <- function(x) if (length(x)) paste(x, collapse = ",") else "ninguno"
comunes <- intersect(names(a), names(b))
cat("bloques_nuevos", lista(setdiff(names(b), names(a))), "\n")
cat("bloques_quitados", lista(setdiff(names(a), names(b))), "\n")
cat("bloques_cambiados", lista(comunes[!vapply(comunes, function(k) identical(a[[k]], b[[k]]), logical(1))]), "\n")
