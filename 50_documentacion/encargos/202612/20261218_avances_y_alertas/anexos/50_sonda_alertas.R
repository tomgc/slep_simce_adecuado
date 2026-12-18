source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_alertas")
# Sonda del encargo 20261218_avances_y_alertas (D37-9).
# Recuento independiente de las cifras de «Avances y alertas», en R base y sin
# 10_utils/10_alertas.R, desde 40_salidas/intermedios/simce_rbd.parquet y
# sleps_chile.parquet, para el SLEP Costa Central (los dos niveles) y el país;
# y las mismas cifras leídas del bloque `alertas` del JSON del motor. Cubre
# esos dos territorios; las 1.221 combinaciones de territorio y nivel las
# recorre M14 de la batería del motor.
# Imprime cuatro líneas con el formato «clave valores» y, al final,
# «coinciden TRUE» o «coinciden FALSE».
# Uso, desde la raíz: Rscript <ruta>/50_sonda_alertas.R <motor.html> [plantar]
# Con «plantar», el recuento independiente usa el percentil 21 en lugar del 20
# (control positivo: coinciden FALSE).

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1L || (length(args) == 2L && args[2] == "plantar"), file.exists(args[1]))
for (p in c("here", "jsonlite")) if (!requireNamespace(p, quietly = TRUE)) stop("Falta el paquete ", p)
leer <- if (requireNamespace("arrow", quietly = TRUE)) {
  function(n) as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", n)))
} else {
  function(n) as.data.frame(nanoparquet::read_parquet(here::here("40_salidas", "intermedios", n)))
}
CORTE <- if (length(args) == 2L) 0.21 else 0.20

s <- leer("simce_rbd.parquet"); s$rbd <- as.character(s$rbd)
sl <- leer("sleps_chile.parquet"); sl$rbd <- as.character(sl$rbd)
stopifnot(nrow(s) > 0, nrow(sl) > 0, any(grepl("Costa Central", sl$nombre_slep)))
ult <- max(s$anio); ant <- max(s$anio[s$anio < ult])
suma <- s$palu_eda_ade + s$palu_eda_ele + s$palu_eda_ins
s$ok <- !is.na(suma) & suma >= 99 & suma <= 101
v <- s[s$ok & s$anio %in% c(ant, ult), ]
g <- paste(v$anio, v$nivel, v$prueba, v$cod_grupo)
v$pct <- (ave(v$palu_eda_ade, g, FUN = function(x) rank(x, ties.method = "average")) - 0.5) /
  ave(v$palu_eda_ade, g, FUN = length)
# Una fila por año, nivel y rbd: pruebas con resultado y percentiles.
k <- paste(v$anio, v$nivel, v$rbd)
w <- data.frame(k = unique(k))
w$anio <- v$anio[match(w$k, k)]; w$nivel <- v$nivel[match(w$k, k)]; w$rbd <- v$rbd[match(w$k, k)]
pl <- tapply(ifelse(v$prueba == "lect", v$pct, NA), k, function(x) x[!is.na(x)][1])
pm <- tapply(ifelse(v$prueba == "mate", v$pct, NA), k, function(x) x[!is.na(x)][1])
w$pl <- as.numeric(pl[w$k]); w$pm <- as.numeric(pm[w$k])
w$dos <- !is.na(w$pl) & !is.na(w$pm)
w$foco <- w$dos & w$pl < CORTE & w$pm < CORTE
a1 <- w[w$anio == ult & w$dos, ]
a0 <- w[w$anio == ant & w$dos, ]
i0 <- match(paste(a1$nivel, a1$rbd), paste(a0$nivel, a0$rbd))
a1$foco0 <- !is.na(i0) & a0$foco[i0] %in% TRUE
a1$pl0 <- a0$pl[i0]; a1$pm0 <- a0$pm[i0]
una <- (a1$pl < CORTE) != (a1$pm < CORTE)
a1$clave <- ifelse(a1$foco & a1$foco0, "critica", ifelse(a1$foco, "alta", ifelse(una, "seguimiento",
  ifelse(a1$foco0, "salio", ifelse(!is.na(a1$pl0) & a1$pl - a1$pl0 >= 0.25 & a1$pm - a1$pm0 >= 0.25, "subio",
  ifelse(a1$pl >= 0.80 & a1$pm >= 0.80, "sobre", NA))))))
CL <- c("salio", "subio", "sobre", "critica", "alta", "seguimiento")
cc <- unique(sl$rbd[grepl("Costa Central", sl$nombre_slep)])
x <- a1[a1$rbd %in% cc, ]
# Excluidos del territorio en «Todos»: un rbd con filas del último año y sin
# resultado en las dos pruebas en ningún nivel, o con resultado el año anterior
# y sin filas el último.
f1 <- s[s$anio == ult & s$rbd %in% cc, ]
nok <- tapply(f1$ok, paste(f1$nivel, f1$rbd), sum)
sin_dos <- unique(sub("^\\S+ ", "", names(nok)[nok < 2]))
con0 <- unique(a0$rbd[a0$rbd %in% cc & !paste(a0$nivel, a0$rbd) %in% paste(f1$nivel, f1$rbd)])
excl <- length(setdiff(union(sin_dos, con0), x$rbd))
cnt <- function(d) as.integer(table(factor(d$clave, CL)))
indep_cc <- c(den = length(unique(x$rbd)), ins = length(unique(x$rbd[x$foco])),
              nb = sum(x$foco & x$nivel == "4b"), nm = sum(x$foco & x$nivel == "2m"), excl = excl, cnt(x))
indep_pais <- c(filas = sum(!is.na(a1$clave)), ref4b = round(100 * mean(a1$foco[a1$nivel == "4b"]), 1),
                ref2m = round(100 * mean(a1$foco[a1$nivel == "2m"]), 1))

# Lo mismo, desde el bloque `alertas` del motor.
h <- paste(readLines(args[1], warn = FALSE, encoding = "UTF-8"), collapse = "\n")
PATRON <- 'Uint8Array\\.from\\(atob\\("([A-Za-z0-9+/=]+)"\\)'
m <- regmatches(h, gregexpr(PATRON, h))[[1]]
if (length(m) != 1L) stop("Se esperaba un bloque de datos en el motor; hay ", length(m))
t <- rawToChar(memDecompress(jsonlite::base64_dec(sub(PATRON, "\\1", m)), type = "gzip"))
Encoding(t) <- "UTF-8"
A <- jsonlite::fromJSON(t, simplifyVector = FALSE)$alertas
if (is.null(A)) stop("El motor no trae el bloque alertas")
cod_cc <- unique(sl$cod_slep[grepl("Costa Central", sl$nombre_slep)])
S <- A$terr[[paste0("slep:", cod_cc, "|todos")]]
stopifnot(length(cod_cc) == 1L, !is.null(S))
motor_cc <- c(den = S$den, ins = S$ins, nb = S$nb, nm = S$nm, excl = sum(unlist(S$excl)),
              vapply(CL, function(c) as.integer(S$tarjetas[[c]]), integer(1)))
motor_pais <- c(filas = A$filas$rows, ref4b = A$pais[["4b"]], ref2m = A$pais[["2m"]])

cat("indep_cc", indep_cc, "\n")
cat("motor_cc", motor_cc, "\n")
cat("indep_pais", indep_pais, "\n")
cat("motor_pais", motor_pais, "\n")
cat("coinciden", isTRUE(all.equal(unname(as.numeric(indep_cc)), unname(as.numeric(motor_cc)))) &&
      isTRUE(all.equal(unname(as.numeric(indep_pais)), unname(as.numeric(motor_pais)))), "\n")
