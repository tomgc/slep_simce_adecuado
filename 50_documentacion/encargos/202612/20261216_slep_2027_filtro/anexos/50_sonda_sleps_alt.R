source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_sleps_alt")
# Sonda del encargo 20261216_slep_2027_filtro. Solo lectura.
# Re-derivacion de FASE R por otro camino que 50_sonda_sleps.R: lee el
# parquet (argumento 1) con dplyr y cuenta, por anio de traspaso, los SLEP,
# las comunas y los RBD distintos. Imprime una linea por anio:
#   alt: <anio> <slep> <comunas> <rbd>
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1L, file.exists(args[1]))
arrow::read_parquet(args[1]) |>
  dplyr::mutate(anio = as.integer(anio_traspaso)) |>
  dplyr::summarise(
    slep = dplyr::n_distinct(cod_slep),
    com  = dplyr::n_distinct(cod_com_rbd),
    rbd  = dplyr::n_distinct(rbd),
    .by  = anio
  ) |>
  dplyr::arrange(anio) |>
  with(cat(sprintf("alt: %d %d %d %d\n", anio, slep, com, rbd), sep = ""))
