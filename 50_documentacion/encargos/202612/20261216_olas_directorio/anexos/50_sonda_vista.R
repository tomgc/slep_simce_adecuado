source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_vista")
# Sonda del encargo 20261216_olas_directorio. Solo lectura.
# Lee el DATA incrustado en una vista de trayectorias escrita (argumento 1),
# sin pasar por 30_procesamiento/36_*.R, y cuenta:
#   futuras: unidades de META con tras en 2027, 2028 y 2029;
#   ref: cat, vig y olas (2027/2028/2029) de la ficha del referente.
# Imprime: vista: futuras <a>/<b>/<c> ref cat <n> vig <n> olas <a>/<b>/<c>
# Argumento 2 opcional, "plantar": suma 1 al vig del referente en memoria
# (control positivo: la linea cambia).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 1:2, file.exists(args[1]))
html <- paste(readLines(args[1], encoding = "UTF-8", warn = FALSE), collapse = "\n")
ini <- regexpr("var DATA=", html, fixed = TRUE)
stopifnot(ini > 0)
resto <- substr(html, ini + nchar("var DATA="), nchar(html))
fin <- regexpr(";\n</script>", resto, fixed = TRUE)
stopifnot(fin > 0)
D <- jsonlite::fromJSON(substr(resto, 1L, fin - 1L), simplifyVector = FALSE)
meta <- D$meta
tras <- vapply(meta, function(m) if (is.null(m$tras)) NA_integer_ else as.integer(m$tras), integer(1))
OLAS <- c(2027L, 2028L, 2029L)
fut <- vapply(OLAS, function(o) sum(tras == o, na.rm = TRUE), integer(1))
ref <- Filter(function(m) !is.null(m$vig), meta)
stopifnot(length(ref) == 1L)
ref <- ref[[1]]
if (length(args) == 2L && args[2] == "plantar") ref$vig <- as.integer(ref$vig) + 1L
olas <- vapply(as.character(OLAS), function(o) {
  v <- ref$olas[[o]]
  if (is.null(v)) 0L else as.integer(v)
}, integer(1))
cat(sprintf("vista: futuras %s ref cat %d vig %d olas %s\n", paste(fut, collapse = "/"),
            as.integer(ref$cat), as.integer(ref$vig), paste(olas, collapse = "/")))
