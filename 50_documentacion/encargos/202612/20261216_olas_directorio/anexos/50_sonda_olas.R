source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_olas")
# Sonda del encargo 20261216_olas_directorio. Solo lectura.
# Recuento independiente de las olas de la vista de trayectorias, sin pasar por
# 30_procesamiento/36_*.R. Argumentos:
#   1. carpeta de los intermedios (simce_rbd, establecimientos_chile y
#      sleps_chile .parquet);
#   2. fuente de las olas: un .csv separado por ";" con cod_comuna, cod_slep y
#      anio_traspaso (el catalogo anterior), o el .xlsx del directorio de SLEP
#      por comuna (hoja "Sheet 1"), cuyo anio es el de agno_mes_traspaso_educ.
# Olas: 2027, 2028 y 2029. Una comuna con un anio posterior a 2029 queda sin
# ola (postergada sin fecha, D37-5).
# Imprime tres lineas:
#   olas: unidades <2027>/<2028>/<2029> est_futuras <n>
#   referente: cat <n> presentes <n> con_ola <n> olas <2027>/<2028>/<2029> sin_ola <n>
#   comunas_sin_ola: <n> (<codigos>)
# Argumento 3 opcional, "plantar": mueve en memoria la primera comuna de 2027 a
# 2028 (control positivo: cambian unidades y olas del referente).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 2:3, dir.exists(args[1]), file.exists(args[2]))
OLAS <- c(2027L, 2028L, 2029L)
rp <- function(f) as.data.frame(arrow::read_parquet(file.path(args[1], f)))
if (grepl("\\.xlsx$", args[2])) {
  d <- readxl::read_excel(args[2], sheet = "Sheet 1", col_types = "text")
  olas <- data.frame(cod_comuna = d$cod_com_rbd, cod_slep = d$cod_slep,
                     anio = as.integer(sub("-.*$", "", d$agno_mes_traspaso_educ)))
} else {
  d <- utils::read.csv2(args[2], colClasses = "character", encoding = "UTF-8")
  olas <- data.frame(cod_comuna = d$cod_comuna, cod_slep = d$cod_slep,
                     anio = as.integer(d$anio_traspaso))
}
stopifnot(!anyNA(olas$anio), !anyDuplicated(olas$cod_comuna))
if (length(args) == 3L && args[3] == "plantar") {
  i <- which(olas$anio == 2027L)[1]
  olas$anio[i] <- 2028L
}
fut <- olas[olas$anio %in% OLAS, ]
unid <- unique(fut[, c("cod_slep", "anio")])
u <- vapply(OLAS, function(o) sum(unid$anio == o), integer(1))
est <- rp("establecimientos_chile.parquet")
est$rbd <- as.character(est$rbd); est$cod_com_rbd <- as.character(est$cod_com_rbd)
est_fut <- length(unique(est$rbd[est$cod_depe2 == "1" & est$cod_com_rbd %in% fut$cod_comuna]))
# Referente: municipales en el primer anio, fuera del catalogo de SLEP sin olas.
s <- rp("simce_rbd.parquet")
s <- s[!is.na(s$palu_eda_ade) & !is.na(s$palu_eda_ele) & !is.na(s$palu_eda_ins), ]
suma <- s$palu_eda_ade + s$palu_eda_ele + s$palu_eda_ins
s <- s[suma >= 99 & suma <= 101, ]
s$rbd <- as.character(s$rbd)
sl <- rp("sleps_chile.parquet")
sl <- sl[!as.integer(sl$anio_traspaso) %in% OLAS, ]
ancla <- unique(s$rbd[s$anio == min(s$anio)])
ref <- unique(s$rbd[s$cod_depe2 == "1" & !s$rbd %in% as.character(sl$rbd) & s$rbd %in% ancla])
pres <- unique(est[est$rbd %in% ref, c("rbd", "cod_com_rbd")])
stopifnot(!anyDuplicated(pres$rbd))
pres$ola <- olas$anio[match(pres$cod_com_rbd, olas$cod_comuna)]
con_ola <- pres[!is.na(pres$ola) & pres$ola %in% OLAS, ]
ro <- vapply(OLAS, function(o) sum(con_ola$ola == o), integer(1))
sin_ola <- pres[is.na(pres$ola) | !pres$ola %in% OLAS, ]
com_sin <- sort(unique(sin_ola$cod_com_rbd))
cat(sprintf("olas: unidades %s est_futuras %d\n", paste(u, collapse = "/"), est_fut))
cat(sprintf("referente: cat %d presentes %d con_ola %d olas %s sin_ola %d\n",
            length(ref), nrow(pres), nrow(con_ola), paste(ro, collapse = "/"), nrow(sin_ola)))
cat(sprintf("comunas_sin_ola: %d (%s)\n", length(com_sin),
            if (length(com_sin)) paste(com_sin, collapse = ",") else "ninguna"))
