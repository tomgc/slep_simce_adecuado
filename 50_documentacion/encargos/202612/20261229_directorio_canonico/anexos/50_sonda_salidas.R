# Sonda del encargo 20261229_directorio_canonico (D39-1).
# Compara las ocho salidas del build con las guardadas antes del cambio: los seis
# intermedios y la vista, byte a byte; el motor también, y si difiere, sin su fecha
# de generación (por si la corrida cruza la medianoche).
# Uso, desde la raíz del repositorio: Rscript <esta ruta> <carpeta con las de antes> [--plantar]
#   --plantar   compara contra una copia con un byte más en un intermedio (control positivo)
# Última línea: SALIDAS: <n> DE 8 IGUALES
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_salidas")
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) >= 1L, dir.exists(args[1]))
ARCHIVOS <- c(file.path("intermedios", c("comunas_chile.parquet", "establecimientos_chile.parquet",
                                         "simce_comunal.parquet", "simce_rbd.parquet",
                                         "slep_cc_establecimientos.parquet", "sleps_chile.parquet")),
              "motor_comparacion.html", "trayectorias_traspasos.html")
antes <- file.path(args[1], basename(ARCHIVOS))
despues <- here::here("40_salidas", ARCHIVOS)
stopifnot("Falta una salida" = all(file.exists(antes)), "Falta una salida nueva" = all(file.exists(despues)))

if ("--plantar" %in% args) {
  copia <- tempfile(); file.copy(despues[2], copia)
  con <- file(copia, "ab"); writeBin(as.raw(0L), con); close(con); despues[2] <- copia
}
PATRON <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
sin_fecha <- function(ruta) {
  h <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  m <- regmatches(h, gregexpr(PATRON, h))[[1]]
  stopifnot("Se esperaba un bloque de datos en el motor" = length(m) == 1L)
  t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON, "\\1", m)), type = "gzip"))
  j <- jsonlite::fromJSON(t, simplifyVector = FALSE); j$meta$fecha_generacion <- NULL
  list(marco = sub(m, "", h, fixed = TRUE), datos = j)
}
igual <- unname(tools::md5sum(antes)) == unname(tools::md5sum(despues))
if (!igual[7]) {
  igual[7] <- identical(sin_fecha(antes[7]), sin_fecha(despues[7]))
  if (igual[7]) cat("motor: igual, salvo la fecha de generacion\n")
}
for (i in which(!igual)) cat("distinta:", ARCHIVOS[i], "\n")
cat(sprintf("SALIDAS: %d DE %d IGUALES\n", sum(igual), length(ARCHIVOS)))
