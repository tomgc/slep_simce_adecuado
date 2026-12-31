# Condición de cartera del catálogo de SLEP (D-C2 del tablero): el código del titular, tal cual.
# Uso, desde la raíz del repositorio: Rscript <esta ruta>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_huella")
d <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
f <- tempfile()
x <- sort(unique(paste(d$cod_slep, d$cod_com_rbd, d$rbd)), method = "radix")
writeBin(charToRaw(paste(x, collapse = "\n")), f)
cat(sprintf("HUELLA: %d %s\n", length(x), unname(tools::md5sum(f))))
