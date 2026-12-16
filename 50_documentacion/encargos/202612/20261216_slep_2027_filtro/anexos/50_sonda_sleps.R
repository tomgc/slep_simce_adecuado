source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_sleps")
# Sonda del encargo 20261216_slep_2027_filtro. Solo lectura.
# Lee un sleps_chile.parquet (argumento 1) e imprime una linea:
#   sleps: filas=<n> slep=<n> previos_md5=<md5> nuevos_slep=<n> nuevos_com=<n>
#          nuevos_rbd=<n> nuevos_cod=<codigos> anios=<anios>
# "previos" son las filas con anio_traspaso <= 2026 (las que el motor ya
# publica), ordenadas por todas sus columnas y serializadas a CSV; su md5 tiene
# que ser igual antes y despues del encargo. "nuevos" son las filas de 2027.
# Argumento 2 opcional, "plantar": agrega una "x" al nombre del SLEP de la
# primera fila previa, en memoria (control positivo: previos_md5 cambia).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 1:2, file.exists(args[1]))
cols <- c("cod_slep", "nombre_slep", "anio_traspaso", "cod_com_rbd",
          "nom_com_rbd", "rbd", "nom_rbd")
s <- as.data.frame(arrow::read_parquet(args[1]))
stopifnot(identical(names(s), cols), nrow(s) > 0)
s[] <- lapply(s, as.character)
anio <- as.integer(s$anio_traspaso)
stopifnot(!anyNA(anio))
prev <- s[anio <= 2026L, , drop = FALSE]
if (length(args) == 2L && args[2] == "plantar") {
  prev$nombre_slep[1] <- paste0(prev$nombre_slep[1], "x")
}
prev <- prev[do.call(order, unname(as.list(prev))), , drop = FALSE]
tmp <- tempfile(fileext = ".csv")
utils::write.csv(prev, tmp, row.names = FALSE, fileEncoding = "UTF-8")
nue <- s[anio == 2027L, , drop = FALSE]
cod_nue <- sort(as.integer(unique(nue$cod_slep)))
cat(sprintf(
  "sleps: filas=%d slep=%d previos_md5=%s nuevos_slep=%d nuevos_com=%d nuevos_rbd=%d nuevos_cod=%s anios=%s\n",
  nrow(s), length(unique(s$cod_slep)), unname(tools::md5sum(tmp)),
  length(cod_nue), length(unique(nue$cod_com_rbd)), length(unique(nue$rbd)),
  if (length(cod_nue) == 0L) "ninguno" else paste(cod_nue, collapse = ","),
  paste(sort(unique(anio)), collapse = ",")
))
