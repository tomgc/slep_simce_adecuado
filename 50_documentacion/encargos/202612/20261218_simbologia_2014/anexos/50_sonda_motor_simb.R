source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_motor_simb")
# Sonda del encargo 20261218_simbologia_2014 (D37-7).
# Compara el JSON embebido de dos motores (antes y después de T1) y lista qué
# cambia. Con D37-7 solo deben cambiar las cifras de simbología:
#   datos: n_estab_simb, n_evaluados_simb, num_ade_simb, num_ele_simb, num_ins_simb;
#   simce_rbd: simb;  simbologia: sus filas.
# Imprime "difiere <bloque> <campo>" por cada diferencia (el bloque simbologia, una vez),
# "n_diferencias <n>", "filas_simbologia <a> <b>"
# y, al final, "solo_simbologia TRUE" o "solo_simbologia FALSE".
# Uso: Rscript <ruta>/50_sonda_motor_simb.R <motor_antes.html> <motor_despues.html> [plantar]
# Con "plantar", suma 1 al año de traspaso del primer SLEP del segundo motor, en memoria
# (control positivo: solo_simbologia FALSE).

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
if (length(args) == 3L) b$sleps[[1]]$anio_traspaso <- b$sleps[[1]]$anio_traspaso + 1

PERMITIDO <- c("datos/n_estab_simb", "datos/n_evaluados_simb", "datos/num_ade_simb",
               "datos/num_ele_simb", "datos/num_ins_simb", "simce_rbd/simb", "simbologia")
dif <- character(0)
for (k in union(names(a), names(b))) {
  x <- a[[k]]; y <- b[[k]]
  if (identical(x, y)) next
  if (is.list(x) && !is.null(names(x)) && is.list(y) && !is.null(names(y))) {
    for (kk in union(names(x), names(y))) if (!identical(x[[kk]], y[[kk]])) dif <- c(dif, paste0(k, "/", kk))
  } else dif <- c(dif, k)
}
dif <- unique(sub("^simbologia/.*$", "simbologia", dif))
for (d in dif) cat("difiere", sub("/", " ", d), "\n")
cat("n_diferencias", length(dif), "\n")
filas <- function(s) if (is.list(s) && !is.null(s$rows)) s$rows else length(s)
cat("filas_simbologia", filas(a$simbologia), filas(b$simbologia), "\n")
cat("solo_simbologia", length(dif) > 0 && all(dif %in% PERMITIDO), "\n")
