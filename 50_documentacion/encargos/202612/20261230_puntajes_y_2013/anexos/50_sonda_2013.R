# Recuento de los resultados por estándar de 2013, sin pasar por el código del
# pipeline: lee los dos archivos de texto con utils::read.csv2 y aplica por su
# cuenta la regla de filas (los tres porcentajes suman entre 99 y 101).
# Con --bases, solo comprueba que las 19 bases de 1998 a 2013 están y son las que se midieron.
# No imprime ningún RBD ni ninguna ruta. Uso, desde la raíz: Rscript <esta ruta> [--bases]
# Última línea: BASES: <n> DE 19
#           o:  SONDA 2013: <n> con resultado, <n> con simbologia, <n> fuera por su suma | por grupo <lista> | parquet <igual|distinto>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_2013")
ANEXOS <- here::here("50_documentacion", "encargos", "202612", "20261230_puntajes_y_2013", "anexos")
raiz <- Sys.getenv("SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT")
if (!nzchar(raiz)) raiz <- file.path(Sys.getenv("WORKSPACE_DATA_ROOT"), "slep_ficha_establecimiento")
archivos <- list.files(file.path(raiz, "20_insumos", "publico", "simce"), recursive = TRUE, full.names = TRUE)

if ("--bases" %in% commandArgs(trailingOnly = TRUE)) {
  e <- utils::read.table(file.path(ANEXOS, "50_bases_esperadas.txt"), col.names = c("md5", "archivo"))
  bien <- vapply(seq_len(nrow(e)), function(i) {
    r <- archivos[basename(archivos) == e$archivo[i]]
    ok <- length(r) == 1L && identical(unname(tools::md5sum(r)), e$md5[i])
    if (!ok) cat("no calza:", e$archivo[i], "(", length(r), "copias )\n")
    ok
  }, logical(1))
  cat(sprintf("BASES: %d DE %d\n", sum(bien), nrow(e)))
  quit(status = if (all(bien)) 0L else 1L)
}

numero <- function(x) as.numeric(sub(",", ".", trimws(x), fixed = TRUE))
fuera <- 0L  # con porcentajes, pero su suma no llega a 99 o pasa de 101
partes <- lapply(c("2m", "4b"), function(nivel) {
  ruta <- archivos[basename(archivos) == sprintf("simce%s2013_rbd_publica_final.csv", nivel)]
  stopifnot("La base de 2013 no está una sola vez" = length(ruta) == 1L)
  primera <- readLines(ruta, n = 1L, warn = FALSE)
  sep <- if (grepl("|", primera, fixed = TRUE)) "|" else if (grepl(";", primera, fixed = TRUE)) ";" else ","
  d <- utils::read.csv(ruta, sep = sep, colClasses = "character", check.names = FALSE, fileEncoding = "latin1", na.strings = "")
  stopifnot("La lectura perdió filas" = nrow(d) == length(readLines(ruta, warn = FALSE)) - 1L)
  names(d) <- tolower(trimws(names(d)))
  do.call(rbind, lapply(c("lect", "mate"), function(p) {
    col <- function(z) {
      n <- grep(sprintf("^palu_eda_%s_%s(6b|%s)_rbd$", z, p, nivel), names(d), value = TRUE)
      stopifnot("Falta una columna de estándares" = length(n) == 1L); numero(d[[n]])
    }
    s <- col("ade") + col("ele") + col("ins")
    marca <- trimws(d[[sprintf("marca_%s%s_rbd", p, nivel)]])
    v <- !is.na(s) & s >= 99 & s <= 101
    fuera <<- fuera + sum(!is.na(s) & s > 0 & !v)
    data.frame(nivel, prueba = p, rbd = trimws(d$rbd[v]), ade = col("ade")[v], simbologia = (!is.na(marca) & nzchar(marca))[v])
  }))
})
x <- do.call(rbind, partes)
y <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "simce_rbd.parquet")))
s <- y$palu_eda_ade + y$palu_eda_ele + y$palu_eda_ins
y <- y[y$anio == 2013 & !is.na(s) & s >= 99 & s <= 101, ]
orden <- function(d, ade) {
  k <- paste(d$nivel, d$prueba, trimws(d$rbd), format(round(ade, 6), nsmall = 6, trim = TRUE), d$simbologia)
  sort(k, method = "radix")
}
grupos <- table(paste0(x$nivel, " ", x$prueba))
cat(sprintf("SONDA 2013: %d con resultado, %d con simbologia, %d fuera por su suma | por grupo %s | parquet %s\n", nrow(x), sum(x$simbologia), fuera,
            paste(names(grupos), grupos, collapse = ", "),
            if (identical(orden(x, x$ade), orden(y, y$palu_eda_ade))) "igual" else "distinto"))
