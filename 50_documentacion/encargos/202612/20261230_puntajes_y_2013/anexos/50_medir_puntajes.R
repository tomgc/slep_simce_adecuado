# Resumen del producto de puntajes por nivel, año y prueba, contra el que midió
# slep_ficha_establecimiento con dos lectores distintos (50_esperado_puntajes.txt).
# No imprime ningún RBD. Uso, desde la raíz: Rscript <esta ruta>
# Última línea: PUNTAJES: <filas> filas, <n> llaves repetidas, <n> grupos | esperado <igual|distinto> | registro <calza|no calza>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_medir_puntajes")
ANEXOS <- here::here("50_documentacion", "encargos", "202612", "20261230_puntajes_y_2013", "anexos")
ruta <- here::here("40_salidas", "intermedios", "simce_puntaje_rbd.parquet")
y <- as.data.frame(arrow::read_parquet(ruta))
suma <- function(v) sum(v, na.rm = TRUE)
r <- lapply(split(y, list(y$prueba, y$anio, y$nivel), drop = TRUE), function(d) {
  data.frame(nivel = d$nivel[1], anio = d$anio[1], prueba = d$prueba[1], filas = nrow(d), nalu = suma(d$nalu),
             con_prom = suma(d$prom > 0), prom_0 = suma(d$prom == 0), suma_prom = suma(d$prom),
             con_dif = sum(!is.na(d$dif)), suma_dif = suma(d$dif), con_difgru = sum(!is.na(d$difgru)), suma_difgru = suma(d$difgru),
             sigdif_neg = suma(d$sigdif_cod == -1L), sigdif_pos = suma(d$sigdif_cod == 1L),
             siggru_neg = suma(d$siggru_cod == -1L), siggru_pos = suma(d$siggru_cod == 1L),
             con_marca = sum(!is.na(d$marca)), con_marcadif = sum(!is.na(d$marcadif)))
})
r <- do.call(rbind, r)
r <- r[order(r$nivel, r$anio, r$prueba), ]
obtenido <- utils::capture.output(utils::write.table(r, sep = "\t", row.names = FALSE, quote = FALSE))
esperado <- readLines(file.path(ANEXOS, "50_esperado_puntajes.txt"))
otras <- which(obtenido != esperado[seq_along(obtenido)])
if (length(otras)) cat("líneas distintas:", length(otras), "; la primera es de", sub("^(\\S+)\\s(\\S+)\\s(\\S+).*", "\\1 \\2 \\3", obtenido[otras[1]]), "\n")
g <- utils::read.csv(here::here("40_salidas", "intermedios", "simce_puntaje_rbd_registro.csv"))
registro <- identical(as.integer(g$filas), nrow(y)) && identical(g$md5, unname(tools::md5sum(ruta))) &&
  identical(as.integer(g$bases), 37L)
cat(sprintf("PUNTAJES: %d filas, %d llaves repetidas, %d grupos | esperado %s | registro %s\n", nrow(y),
            sum(duplicated(y[c("rbd", "anio", "nivel", "prueba")])), nrow(r),
            if (identical(obtenido, esperado)) "igual" else "distinto", if (registro) "calza" else "no calza"))
