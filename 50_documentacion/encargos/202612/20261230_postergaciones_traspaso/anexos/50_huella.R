# Condición de cartera para publicar (D39-2): el código del titular, tal cual.
# Uso, desde la raíz del repositorio: Rscript <esta ruta>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_huella")
d <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
f <- tempfile()
x <- sort(unique(paste(d$cod_slep, d$cod_com_rbd, d$rbd)), method = "radix")
writeBin(charToRaw(paste(x, collapse = "\n")), f)
p <- d$anio_traspaso == 2027
cat(sprintf("HUELLA: %d %s | %d SLEP, %d comunas | 2027: %d SLEP, %d comunas, %d establecimientos\n",
            length(x), unname(tools::md5sum(f)), length(unique(d$cod_slep)), length(unique(d$cod_com_rbd)),
            length(unique(d$cod_slep[p])), length(unique(d$cod_com_rbd[p])), length(unique(d$rbd[p]))))
