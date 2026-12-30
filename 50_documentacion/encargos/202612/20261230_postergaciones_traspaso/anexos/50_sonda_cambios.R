# Sonda del encargo 20261230_postergaciones_traspaso (D39-2).
# Dice qué cambió entre las salidas de antes y las de ahora, sin mostrar datos:
#   - de los seis intermedios, cuáles difieren;
#   - del motor, qué bloques del JSON difieren (sin la fecha de generación), si el
#     resto de la página es igual, y qué territorios cambian en «Avances y alertas»;
#   - del catálogo de SLEP, en qué Servicios Locales y comunas hay filas de menos o de más.
# Uso, desde la raíz del repositorio: Rscript <esta ruta> <carpeta con las de antes> [--plantar]
#   --plantar   cambia un dato del motor en memoria (control positivo: aparece el bloque datos)
# Última línea: CAMBIOS: intermedios <lista> | motor <lista> | resto igual <si|no> | SLEP <lista> | comunas <lista> | filas -<n> +<n>
source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_cambios")
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) >= 1L, dir.exists(args[1]))
INTERMEDIOS <- c("comunas_chile", "establecimientos_chile", "simce_comunal", "simce_rbd",
                 "slep_cc_establecimientos", "sleps_chile")
PATRON <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
antes <- function(f) file.path(args[1], f)
ahora <- function(f) here::here("40_salidas", if (grepl("parquet$", f)) "intermedios" else "", f)
lista <- function(x) if (length(x)) paste(sort(unique(x), method = "radix"), collapse = ",") else "ninguno"

tabla <- function(ruta) as.data.frame(arrow::read_parquet(ruta))
dif <- INTERMEDIOS[!vapply(paste0(INTERMEDIOS, ".parquet"),
                           function(f) identical(tabla(antes(f)), tabla(ahora(f))), logical(1))]

leer_motor <- function(ruta) {
  h <- paste(readLines(ruta, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  m <- regmatches(h, gregexpr(PATRON, h))[[1]]
  stopifnot("Se esperaba un bloque de datos en el motor" = length(m) == 1L)
  t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON, "\\1", m)), type = "gzip"))
  Encoding(t) <- "UTF-8"
  j <- jsonlite::fromJSON(t, simplifyVector = FALSE)
  j$meta$fecha_generacion <- NULL
  list(resto = sub(m, "", h, fixed = TRUE), j = j)
}
a <- leer_motor(antes("motor_comparacion.html")); b <- leer_motor(ahora("motor_comparacion.html"))
if ("--plantar" %in% args) b$j$datos$pct[[1]] <- b$j$datos$pct[[1]] + 1
claves <- union(names(a$j), names(b$j))
bloques <- claves[!vapply(claves, function(k) identical(a$j[[k]], b$j[[k]]), logical(1))]
stopifnot("Cambió la lista de territorios" = identical(names(a$j$alertas$terr), names(b$j$alertas$terr)))
otros <- setdiff(names(a$j$alertas), "terr")
stopifnot("Cambió otra parte de alertas" = identical(a$j$alertas[otros], b$j$alertas[otros]))
terr <- names(a$j$alertas$terr)[!mapply(identical, a$j$alertas$terr, b$j$alertas$terr)]
en_alertas <- sub("^slep:([0-9]+)\\|.*$", "\\1", terr)

clave <- function(d) paste(d$cod_slep, d$cod_com_rbd, d$rbd)
x <- tabla(antes("sleps_chile.parquet")); y <- tabla(ahora("sleps_chile.parquet"))
menos <- x[!clave(x) %in% clave(y), ]; mas <- y[!clave(y) %in% clave(x), ]
cat("territorios en alertas:", lista(en_alertas), "\n")
stopifnot("Los SLEP del catálogo y los de alertas no son los mismos" =
            setequal(en_alertas, c(menos$cod_slep, mas$cod_slep)))
cat(sprintf("CAMBIOS: intermedios %s | motor %s | resto igual %s | SLEP %s | comunas %s | filas -%d +%d\n",
            lista(dif), lista(bloques), if (identical(a$resto, b$resto)) "si" else "no",
            lista(c(menos$cod_slep, mas$cod_slep)), lista(c(menos$cod_com_rbd, mas$cod_com_rbd)),
            nrow(menos), nrow(mas)))
