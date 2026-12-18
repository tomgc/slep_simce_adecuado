source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_marcas")
# Sonda del encargo 20261218_simbologia_2014 (D37-7).
# Cuenta, directo sobre las 18 bases de la Agencia y sin pasar por el paso 31,
# las filas por prueba, las que tienen resultado por estándar (tres porcentajes
# que suman entre 99 y 101) y, entre estas, las que llevan simbología adicional
# con cada regla:
#   antigua: marca_<prueba><nivel>_rbd (la del puntaje, en todos los años);
#   nueva:   marca_eda_<prueba><nivel>_rbd si la base la trae (solo 2014),
#            si no marca_<prueba><nivel>_rbd.
# Imprime una línea por cifra, con el formato "clave valor".
# Uso, desde la raíz del repo: Rscript <ruta>/50_sonda_marcas.R [plantar]
# Con "plantar", suma 1 a simb_nueva en memoria (control positivo de FASE R).

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 0L || identical(args, "plantar"))

for (p in c("here", "readxl")) {
  if (!requireNamespace(p, quietly = TRUE)) stop("Falta el paquete ", p)
}

patron <- "^simce(2m|4b)(\\d{4})_rbd_(final|preliminar)\\.xlsx$"
archivos <- unlist(lapply(c("2m", "4b"), function(nv) {
  list.files(here::here("20_insumos", "simce", nv), pattern = patron, full.names = TRUE)
}))

num <- function(x) suppressWarnings(as.numeric(gsub(",", ".", as.character(x), fixed = TRUE)))
vacia <- function(x) is.na(x) | trimws(as.character(x)) == ""

tot <- c(archivos = length(archivos), filas = 0, con_resultado = 0,
         simb_antigua = 0, simb_nueva = 0, simb_antigua_2014 = 0, simb_nueva_2014 = 0)
for (a in archivos) {
  m <- regmatches(basename(a), regexec(patron, basename(a)))[[1]]
  nivel <- m[2]; anio <- as.integer(m[3])
  df <- readxl::read_excel(a)
  names(df) <- trimws(tolower(names(df)))
  # Anomalía A1 del paso 31: 2018/4b trae sufijos _2m_ en vez de _4b_
  suf_nivel <- if (anio == 2018 && nivel == "4b" && !any(grepl("_lect4b_", names(df)))) "2m" else nivel
  for (pr in c("lect", "mate")) {
    s <- paste0(pr, suf_nivel)
    ade <- num(df[[paste0("palu_eda_ade_", s, "_rbd")]])
    ele <- num(df[[paste0("palu_eda_ele_", s, "_rbd")]])
    ins <- num(df[[paste0("palu_eda_ins_", s, "_rbd")]])
    if (is.null(df[[paste0("palu_eda_ade_", s, "_rbd")]])) next
    suma <- ade + ele + ins
    ok <- !is.na(ade) & !is.na(ele) & !is.na(ins) & suma >= 99 & suma <= 101
    m_pun <- df[[paste0("marca_", s, "_rbd")]]
    m_eda <- df[[paste0("marca_eda_", s, "_rbd")]]
    m_nva <- if (is.null(m_eda)) m_pun else m_eda
    ant <- sum(ok & !vacia(m_pun)); nva <- sum(ok & !vacia(m_nva))
    tot["filas"] <- tot["filas"] + nrow(df)
    tot["con_resultado"] <- tot["con_resultado"] + sum(ok)
    tot["simb_antigua"] <- tot["simb_antigua"] + ant
    tot["simb_nueva"] <- tot["simb_nueva"] + nva
    if (anio == 2014) {
      tot["simb_antigua_2014"] <- tot["simb_antigua_2014"] + ant
      tot["simb_nueva_2014"] <- tot["simb_nueva_2014"] + nva
    }
  }
}
if (length(args) == 1L) tot["simb_nueva"] <- tot["simb_nueva"] + 1
for (k in names(tot)) cat(k, format(tot[[k]], scientific = FALSE), "\n")
