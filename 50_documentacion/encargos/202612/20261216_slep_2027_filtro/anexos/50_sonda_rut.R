source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8("50_sonda_rut")
# Sonda del encargo 20261216_slep_2027_filtro. Solo lectura.
# Mide en un xlsx (argumento 1), en todas sus hojas leidas como texto:
#   celdas: celdas no vacias; calces: celdas con el patron de RUT de R3 del
#   gancho pre-push del kit (con limite de digito); columnas_id: columnas cuyo
#   nombre es MRUN, RUN o RUT (sin distinguir mayusculas).
# Imprime: rut: hojas=<n> celdas=<n> calces=<n> columnas_id=<n>
# Argumento 2 opcional, "plantar": agrega en memoria una celda con un RUT
# armado por piezas (control positivo: calces sube en 1).
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) %in% 1:2, file.exists(args[1]))
patron <- "(^|[^0-9])[0-9]{1,2}\\.?[0-9]{3}\\.?[0-9]{3}-[0-9kK]([^0-9]|$)"
hojas <- readxl::excel_sheets(args[1])
celdas <- character(0); cols <- character(0)
for (h in hojas) {
  d <- readxl::read_excel(args[1], sheet = h, col_types = "text", col_names = TRUE)
  cols <- c(cols, names(d))
  v <- unlist(d, use.names = FALSE)
  celdas <- c(celdas, v[!is.na(v) & nzchar(v)])
}
if (length(args) == 2L && args[2] == "plantar") {
  celdas <- c(celdas, paste0("12.", "345.", "678", "-", "5"))
}
cat(sprintf("rut: hojas=%d celdas=%d calces=%d columnas_id=%d\n",
            length(hojas), length(celdas), sum(grepl(patron, celdas)),
            sum(toupper(cols) %in% c("MRUN", "RUN", "RUT"))))
