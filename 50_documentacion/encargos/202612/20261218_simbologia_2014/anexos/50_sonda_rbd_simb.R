source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_rbd_simb")
# Sonda del encargo 20261218_simbologia_2014 (D37-7).
# Compara dos copias de simce_rbd.parquet (antes y después de T1), fila por fila
# con la llave anio + nivel + prueba + rbd, y cuenta las diferencias por columna.
# Con D37-7 solo pueden cambiar marca, simbologia y cod_simbologia, y solo en 2014.
# Imprime una línea:
#   rbd_simb: filas <a> <b> sin_par <n> marca <n> simbologia <n> cod_simbologia <n> otras <n> anios <lista>
# Uso: Rscript <ruta>/50_sonda_rbd_simb.R <antes.parquet> <despues.parquet> [plantar]
# Con "plantar", suma 1 al nalu de la primera fila con nalu del segundo archivo, en memoria
# (control positivo: otras 1).

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 2L || (length(args) == 3L && args[3] == "plantar"),
          all(file.exists(args[1:2])))
leer <- if (requireNamespace("arrow", quietly = TRUE)) {
  function(p) as.data.frame(arrow::read_parquet(p))
} else {
  function(p) as.data.frame(nanoparquet::read_parquet(p))
}
a <- leer(args[1]); b <- leer(args[2])
if (length(args) == 3L) {
  i <- which(!is.na(b$nalu))[1]
  b$nalu[i] <- b$nalu[i] + 1L
}
stopifnot(all(c("anio", "nivel", "prueba", "rbd") %in% names(a)), identical(sort(names(a)), sort(names(b))))
llave <- function(d) paste(d$anio, d$nivel, d$prueba, d$rbd)
m <- match(llave(a), llave(b))
sin_par <- sum(is.na(m)) + (nrow(b) - sum(!is.na(m)))
distinto <- function(x, y) !((is.na(x) & is.na(y)) | (!is.na(x) & !is.na(y) & as.character(x) == as.character(y)))
ok <- !is.na(m)
cuenta <- vapply(names(a), function(cn) sum(distinto(a[[cn]][ok], b[[cn]][m[ok]])), integer(1))
SIMB <- c("marca", "simbologia", "cod_simbologia")
filas_dif <- Reduce(`|`, lapply(names(a), function(cn) distinto(a[[cn]][ok], b[[cn]][m[ok]])))
anios <- sort(unique(a$anio[ok][filas_dif]))
cat("rbd_simb: filas", nrow(a), nrow(b), "sin_par", sin_par,
    "marca", cuenta[["marca"]], "simbologia", cuenta[["simbologia"]], "cod_simbologia", cuenta[["cod_simbologia"]],
    "otras", sum(cuenta[setdiff(names(cuenta), SIMB)]),
    "anios", if (length(anios)) paste(anios, collapse = ",") else "ninguno", "\n")
