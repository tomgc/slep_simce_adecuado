# =============================================================================
# 50_sonda_g3.R
# -----------------------------------------------------------------------------
# Propósito: comprobar lo que instala el encargo documentacion_g3_v1. Solo lee.
# Insumos:   los anexos del encargo y los archivos que nombra cada modo.
# Salidas:   una línea de resumen por modo, y una línea `hallazgo:` por cada
#            problema, sin copiar el texto que calzó.
# Uso, desde la raíz del repositorio (R base y git):
#   Rscript --no-init-file <anexos>/50_sonda_g3.R <modo> [argumentos]
#     md5 <lista>                 md5 de cada archivo de la lista
#     rutas <salida>              rutas que faltan y no estaban previstas
#     tasa <salida> <anexo>       tasa por sección contra la del anexo
#     registro                    secciones con cambios sin fila en el registro
#     privacidad <ruta>...        datos personales, rutas de una estación,
#                                 nombres de personas y textos vetados
#     plantar                     cada modo, con un defecto plantado
# Códigos:   0 corrió; 2 uso o error.
# Autor:     Área de Monitoreo
# Creado:    2026-12-31
# =============================================================================
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8()

# ---- Constantes ----

ANEXOS <- "50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos"
REGISTRO <- file.path(ANEXOS, "50_t3_registro_correcciones.md")
TASAS <- c(guia = file.path(ANEXOS, "50_t3_tasa_edicion_guia.md"),
           tecnico = file.path(ANEXOS, "50_t3_tasa_edicion_tecnico.md"))
CORTE_TASA <- "| numero |"
# Rutas que la documentación técnica nombra y git no guarda: las salidas del
# pipeline, un insumo retirado, la carpeta que dice que no existe y el nombre
# habitual de un orquestador, que aquí es otro.
RUTA_ADMITIDA <- "^(00_run_all[.]R|40_salidas/.*|tests/?|20_insumos/auxiliares/(listado_slep_2026[.]xlsx|directorio_oficial_ee[.]csv))$"

# Patrones armados por partes, para que este archivo no calce consigo mismo.
PATRONES <- c(
  rut = "[0-9]{1,2}[.]?[0-9]{3}[.]?[0-9]{3}-[0-9kK]($|[^0-9A-Za-z])",
  correo = "[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+([.][A-Za-z0-9-]+)*[.][A-Za-z]{2,}",
  ruta = paste0("/", "Users", "/|", "/var/", "folders/|One", "Drive - |[A-Za-z]:[\\\\/]+[Uu]", "sers"),
  rbd = paste0("(^|[^A-Za-z_])R", "BD[^A-Za-z0-9(,]{0,3}[0-9]{2,5}([^0-9.]|$)"),
  recuperar = paste0("git ", "show [0-9a-f]{7,40}:"),
  vetado = paste0("SA", "TP|iniciat", "iva prop|a pedi", "do de|le dio ", "origen")
)
PLANTADOS <- c(rut = paste0("12.345", ".678-9"), correo = paste0("x", "@", "y.cl"), ruta = paste0("/", "Users", "/x"),
               rbd = paste0("R", "BD 9999"), recuperar = paste0("git ", "show 0123456:x"), vetado = paste0("SA", "TP"))

# ---- Funciones ----

falla <- function(...) { cat("error: ", ..., "\n", sep = ""); quit(save = "no", status = 2L) }

leer <- function(ruta) {
  if (!file.exists(ruta)) falla("no existe ", ruta)
  sub("\r$", "", readLines(ruta, encoding = "UTF-8", warn = FALSE))
}

git <- function(...) {
  x <- suppressWarnings(system2("git", c("-c", "core.quotePath=false", ...), stdout = TRUE, stderr = FALSE))
  Encoding(x) <- "UTF-8"
  x
}

celdas <- function(l) trimws(strsplit(sub("[|][[:space:]]*$", "", sub("^[|]", "", l)), "|", fixed = TRUE)[[1]])

resumen <- function(nombre, mirados, malos) {
  if (length(malos)) cat(paste0("hallazgo: ", nombre, ": ", malos), sep = "\n")
  cat(sprintf("%s: %d | hallazgos: %d\n", nombre, mirados, length(malos)))
  invisible(length(malos))
}

# Recibe la ruta de una lista `md5  ruta`. Cada archivo tiene que existir y
# tener ese md5.
m_md5 <- function(lista) {
  l <- leer(lista); l <- l[nzchar(l)]
  esperado <- substr(l, 1L, 32L); ruta <- substring(l, 35L)
  actual <- unname(tools::md5sum(ruta))
  resumen("archivos", length(ruta), ruta[is.na(actual) | actual != esperado])
}

m_rutas <- function(salida) {
  f <- grep("[|] falta [|]$", leer(salida), value = TRUE)
  r <- vapply(f, function(l) celdas(l)[2], "", USE.NAMES = FALSE)
  resumen("rutas_que_faltan", length(r), unique(r[!grepl(RUTA_ADMITIDA, r)]))
}

# La tabla por sección y la línea de resumen, sin la lista de cambios.
recortar <- function(x) {
  i <- which(startsWith(x, CORTE_TASA))
  if (length(i) != 1L) falla("la salida de la tasa no trae su lista de cambios")
  c(x[seq_len(i - 2L)], "", utils::tail(x[nzchar(x)], 1L))
}

tabla_tasa <- function(x) x[startsWith(x, "|") | startsWith(x, "palabras_base:")]

m_tasa <- function(salida, anexo) {
  a <- tabla_tasa(recortar(leer(salida))); b <- tabla_tasa(leer(anexo))
  resumen("filas_de_tasa", length(a), if (!identical(a, b)) "no es la del anexo")
}

# Secciones (o `inicio`) que una fila del registro cubre para un documento. Una
# celda que nombra los dos documentos los separa con punto y coma.
secciones_de <- function(documento, celda, cual) {
  plano <- function(t) chartr("\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}", "aeiou", tolower(t))
  if (!grepl(cual, plano(documento), fixed = TRUE)) return(character())
  partes <- trimws(strsplit(plano(celda), ";", fixed = TRUE)[[1]])
  if (length(partes) > 1L) partes <- grep(paste0("^", cual), partes, value = TRUE)
  n <- regmatches(partes, gregexpr("[0-9]+ a [0-9]+|[0-9]+|inicio", partes))
  unlist(lapply(unlist(n), function(z) {
    if (grepl(" a ", z)) { k <- as.integer(strsplit(z, " a ")[[1]]); as.character(k[1]:k[2]) } else z
  }))
}

m_registro <- function(registro = REGISTRO) {
  f <- lapply(grep("^[|] [0-9]+ [|]", leer(registro), value = TRUE), celdas)
  mirados <- 0L; malos <- character()
  for (cual in names(TASAS)) {
    t <- lapply(grep("^[|] (inicio|[0-9]+) [|]", leer(TASAS[[cual]]), value = TRUE), celdas)
    con <- vapply(t, `[`, "", 1L)[vapply(t, function(z) as.numeric(z[6]) > 0, TRUE)]
    hay <- unique(unlist(lapply(f, function(z) secciones_de(z[2], z[3], cual))))
    mirados <- mirados + length(con)
    malos <- c(malos, sprintf("%s, secci\u{f3}n %s sin fila", cual, setdiff(con, hay)))
  }
  resumen("secciones_con_cambios", mirados, malos[!grepl("secci\u{f3}n  sin", malos)])
}

# Nombres de personas: los autores de git y el titular de los derechos del
# código, enteros y como nombre y primer apellido.
personas <- function() {
  a <- unique(git("log", "--format=%an")); a <- a[!grepl("[bot]", a, fixed = TRUE)]
  d <- grep("^# Copyright", leer("00_build.R"), value = TRUE)
  d <- sub("[[:space:]]*\u{2014}.*$", "", sub("^[0-9 (cC)-]*", "", sub("^# Copyright *", "", d)))
  p <- c(a, d)
  w <- strsplit(p[nzchar(p)], "[[:space:]]+")
  unique(c(p[lengths(strsplit(p, "[[:space:]]+")) > 1L], unlist(lapply(w, function(z) if (length(z) >= 3L) paste(z[1], z[length(z) - 1L])))))
}

m_privacidad <- function(rutas) {
  # Si T2 no corrió, lo que iba a instalar no está: se revisa el resto.
  rutas <- rutas[file.exists(rutas)]
  ar <- unlist(lapply(rutas, function(r) if (dir.exists(r)) list.files(r, recursive = TRUE, full.names = TRUE) else r))
  quien <- tolower(personas()); malos <- character()
  for (a in ar) {
    x <- leer(a)
    for (p in names(PATRONES)) {
      n <- sum(grepl(PATRONES[[p]], x))
      if (n > 0L) malos <- c(malos, sprintf("%s, %s en %d l\u{ed}neas", a, p, n))
    }
    n <- sum(vapply(quien, function(q) sum(grepl(q, tolower(x), fixed = TRUE)), 1L))
    if (n > 0L) malos <- c(malos, sprintf("%s, persona en %d l\u{ed}neas", a, n))
  }
  resumen("archivos_revisados", length(ar), malos)
}

# Cada modo tiene que ver el defecto que se le planta en una copia temporal.
m_plantar <- function() {
  tmp <- tempfile("g3_"); dir.create(tmp); ve <- c()
  prueba <- function(nombre, expr) { n <- NULL; utils::capture.output(n <- expr); ve[nombre] <<- n > 0L }
  f <- file.path(tmp, "md5.txt"); writeLines(paste0(strrep("0", 32L), "  README.md"), f); prueba("md5", m_md5(f))
  f <- file.path(tmp, "rutas.txt"); writeLines("| 1 | 10_utils/no_existe.R | falta |", f); prueba("rutas", m_rutas(f))
  b <- leer(TASAS[[1]]); i <- grep("^[|] 1 [|]", b); b2 <- b; b2[i] <- sub("[|] [0-9]+ [|]", "| 9999 |", b2[i])
  f <- file.path(tmp, "tasa.txt"); writeLines(c(b2[startsWith(b2, "|")], "", CORTE_TASA, "|---|", "", utils::tail(b2[nzchar(b2)], 1L)), f)
  prueba("tasa", m_tasa(f, TASAS[[1]]))
  r <- leer(REGISTRO); f <- file.path(tmp, "registro.md"); writeLines(r[!grepl("^[|] (10|16) [|]", r)], f); prueba("registro", m_registro(f))
  for (p in names(PLANTADOS)) { f <- file.path(tmp, paste0(p, ".md")); writeLines(PLANTADOS[[p]], f); prueba(p, m_privacidad(f)) }
  f <- file.path(tmp, "persona.md"); writeLines(personas()[1], f); prueba("persona", m_privacidad(f))
  f <- file.path(tmp, "limpio.md"); writeLines("Un texto sin nada que buscar.", f); n <- NULL; utils::capture.output(n <- m_privacidad(f))
  if (length(w <- names(ve)[!ve])) cat(paste("hallazgo: no ve", w), sep = "\n")
  cat(sprintf("plantados: %d | vistos: %d | falsos: %d\n", length(ve), sum(ve), n))
}

# ---- Ejecución ----

args <- commandArgs(trailingOnly = TRUE)
uso <- "uso: md5 <lista> | rutas <salida> | tasa <salida> <anexo> | registro | privacidad <ruta>... | plantar"
if (!length(args)) falla(uso)
invisible(switch(args[1],
  md5 = m_md5(args[2]), rutas = m_rutas(args[2]), tasa = m_tasa(args[2], args[3]), registro = m_registro(),
  privacidad = m_privacidad(args[-1]), plantar = m_plantar(), falla(uso)))
