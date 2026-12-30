# Sonda del encargo 20261229_directorio_canonico (D39-1).
# Compara, celda por celda, las 11 columnas que usa el proyecto entre el csv local
# del directorio 2025 y el parquet de `_canonico`. Las demás columnas del csv no se
# leen (colClasses "NULL"), tampoco MRUN ni RUT_SOSTENEDOR. Imprime solo conteos.
# Usa el lector del kit (HERRAMIENTAS_DEV_PATH) y arrow, como el código nuevo.
# Uso, desde la raíz del repositorio: Rscript <esta ruta> [--plantar]
#   --plantar   cambia una celda en memoria (control positivo: 1 distinta)
#   --md5=<csv>,<parquet>   otros md5 esperados (solo para la simulación)
# Última línea: DIRECTORIO: <filas> filas | <columnas> columnas | <n> distintas | <n> reservadas | md5 <n> de 2
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_directorio")
args <- commandArgs(trailingOnly = TRUE)
MD5 <- c("80be2b37bf1879dd47875422641bd297", "085b4915f3aa4de461ff8c430d81a6f2")
otros <- sub("^--md5=", "", grep("^--md5=", args, value = TRUE))
if (length(otros)) MD5 <- strsplit(otros, ",", fixed = TRUE)[[1]]
COLUMNAS <- c("agno", "rbd", "nom_rbd", "cod_com_rbd", "nom_com_rbd", "cod_reg_rbd",
              "nom_reg_rbd_a", "cod_depe", "cod_depe2", "matricula", "estado_estab")

source(file.path(Sys.getenv("HERRAMIENTAS_DEV_PATH"), "compartido", "datos", "10_leer_canonico.R"))
csv <- here::here("20_insumos", "auxiliares", "directorio_oficial_ee.csv")
parquet <- ruta_parquet_canonico("directorio_ee", 2025L)

cabecera <- readLines(csv, n = 1L, warn = FALSE, encoding = "UTF-8")
nombres <- tolower(strsplit(sub("^\u{FEFF}", "", cabecera), ";", fixed = TRUE)[[1]])
stopifnot("Faltan columnas en el csv" = all(COLUMNAS %in% nombres))
a <- utils::read.table(csv, sep = ";", quote = "", comment.char = "", skip = 1L, header = FALSE,
                       colClasses = ifelse(nombres %in% COLUMNAS, "character", "NULL"),
                       na.strings = "", encoding = "UTF-8", strip.white = FALSE)
names(a) <- nombres[nombres %in% COLUMNAS]
stopifnot("Lectura truncada del csv" = nrow(a) == length(readLines(csv, warn = FALSE)) - 1L)
b <- as.data.frame(arrow::read_parquet(parquet, col_select = dplyr::all_of(COLUMNAS)))
if ("--plantar" %in% args) b$cod_depe2[1] <- "9"

stopifnot("RBD repetido" = !anyDuplicated(a$rbd) && !anyDuplicated(b$rbd))
distintas <- if (nrow(a) != nrow(b)) NA else {
  sum(vapply(COLUMNAS, function(k) {
    x <- enc2utf8(a[[k]]); y <- enc2utf8(b[[k]])
    sum(is.na(x) != is.na(y) | (!is.na(x) & !is.na(y) & x != y))
  }, integer(1)))
}
todas <- names(arrow::open_dataset(parquet)$schema)
reservadas <- sum(c("mrun", "rut_sostenedor") %in% tolower(todas))
iguales <- sum(unname(tools::md5sum(c(csv, parquet))) == MD5)
cat(sprintf("DIRECTORIO: %d filas | %d columnas | %s distintas | %d reservadas | md5 %d de 2\n",
            nrow(b), length(COLUMNAS), distintas, reservadas, iguales))
