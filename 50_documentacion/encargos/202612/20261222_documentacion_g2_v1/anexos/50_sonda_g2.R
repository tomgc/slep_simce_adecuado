# =============================================================================
# 50_sonda_g2.R
# -----------------------------------------------------------------------------
# Propósito: verifica la forma, las citas y la coherencia de los productos del
#            encargo documentacion_g2_v1 (fichas de lectura, documento técnico,
#            guía de uso, respaldos, lotes y manifiestos) y deriva los que
#            salen por comando.
# Insumos:   el repositorio del proyecto; 50_fuentes.txt; los productos
#            aprobados de G1 (libro, etapas y esquemas); los dos documentos.
# Salidas:   salida estándar. Los modos `esqueleto`, `indice`, `respaldo` y
#            `manifiesto` escriben además el archivo que nombran; `lotes`
#            escribe en la carpeta temporal del encargo (variable TMP_G2).
# Uso (desde la raíz del repositorio, solo R base):
#   Rscript --no-init-file <anexos>/50_sonda_g2.R <modo> [argumento]
#   modos: universo, esqueleto, fichas, indice, tecnico, guia, respaldo,
#          respaldo_guia, rutas <salida de la utilidad>, lotes, verificacion,
#          vacios, gobernanza, manifiesto <pauta técnica> <pauta de guía> <habilidad>,
#          resumen, plantar
# Códigos:   0 corrió (los hallazgos se leen en la línea de resumen y en las
#            líneas `hallazgo:`); 2 uso o error.
# Autor:     Área de Monitoreo
# Creado:    2026-12-22
# =============================================================================
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8()

# ---- Constantes ----

RAIZ_ENC <- "50_documentacion/encargos/202612/"
EXP <- paste0(RAIZ_ENC, "20261222_documentacion_g2_v1")
A <- file.path(EXP, "anexos")
G1 <- paste0(RAIZ_ENC, "20261222_documentacion_g1_v1/anexos")
F_BASE <- file.path(A, "50_0_base.txt")
F_FUE <- file.path(A, "50_fuentes.txt")
F_LIB <- file.path(G1, "50_t2_libro_decisiones.md")
F_ETA <- file.path(G1, "50_t3_etapas_hitos.md")
F_ETEC <- file.path(G1, "50_t4_esquema_tecnico.md")
F_EGUI <- file.path(G1, "50_t4_esquema_guia.md")
F_INV <- file.path(G1, "50_t1_inventario_fuentes.md")
F_TEC <- "50_documentacion/activa/documentacion_tecnica_v1.md"
F_GUI <- "50_documentacion/activa/guia_uso_v1.md"
F_BACKLOG <- "50_documentacion/activa/backlog_acumulativo.md"
F_EXC <- "50_documentacion/activa/50_excepciones_estructura.md"
F_RTEC <- file.path(A, "50_t4_respaldo_tecnico.md")
F_RGUI <- file.path(A, "50_t4_respaldo_guia.md")
F_VAC <- file.path(A, "50_t4_vacios.md")
F_VER <- file.path(A, "50_t5_verificacion.md")
F_GOB <- file.path(A, "50_t6_gobernanza.md")
F_MTEC <- file.path(A, "50_t7_manifiesto_tecnico.md")
F_MGUI <- file.path(A, "50_t7_manifiesto_guia.md")
GRUPOS <- c("codigo", "decisiones", "registros")
f_fichas <- function(g) file.path(A, paste0("50_t1_fichas_", g, ".md"))
TMP <- Sys.getenv("TMP_G2", tempdir())
f_lote <- function(n) file.path(TMP, "lotes", sprintf("lote_%d.md", n))

SI <- "s\u{ed}"
P_ID <- "(?<![A-Za-z0-9])(D[0-9]+-[0-9]+|D-[a-z][a-z0-9_]*(-[a-z0-9_]+)*)"
P_FECHA <- "20[0-9]{2}-[0-9]{2}-[0-9]{2}"
CLASES <- c("medido", "extra\u{ed}do", "redactado", "inferencia")
ESTADOS <- c("respaldada", "hip\u{f3}tesis", "sin fuente")
VACIO <- "No registrado"
MARCA_INDICE <- "<!-- indice -->"
MARCA_APROB <- "> Aprobaci\u{f3}n del equipo: pendiente"
MAX_INTRO <- 15L
MIN_REGLAS <- 12L
COL_LIB <- c("id", "archivo", "fecha", "sesion", "tipo", "estado", "reemplaza",
             "reemplazada_por", "vigente_en", "toca", "seleccionada")
COL_DEC <- c("Orden", "Identificador", "Archivo", "Qu\u{e9} cambia de la cifra", "Entra a la gu\u{ed}a")
COL_ETA1 <- c("#", "Etapa propuesta", "Sesiones", "Fechas", "Criterio de corte", "Hitos candidatos y su fuente")
COL_ETA2 <- c("#", "Etapa", "Sesiones", "Fechas", "Qu\u{e9} qued\u{f3} construido", "Decisiones que la marcan")
COL_HEC <- c("#", "Hecho", "Ubicaci\u{f3}n", "Clase", "Secci\u{f3}n destino")
COL_RES <- c("#", "Secci\u{f3}n", "Afirmaci\u{f3}n", "Clase", "Fuente", "Estado")
COL_IND <- c("Identificador", "Fecha", "Tipo", "Estado", "Archivo")
COL_DIS <- c("id", "lote", "secci\u{f3}n", "qu\u{e9} dice el documento", "qu\u{e9} dice la fuente", "veredicto", "destino")
COL_VAC <- c("#", "secci\u{f3}n", "qu\u{e9} falta", "pregunta")
COL_CON <- c("#", "fuentes", "contradicci\u{f3}n", "pregunta")
COL_GOB <- c("regla", "fuente", "c\u{f3}mo se comprob\u{f3}", "resultado")
CAMPOS_FICHA <- c("Prop\u{f3}sito", "Insumos", "Salidas", "Funciones que define", "Constantes que usa", "Paso que lo corre")
PLANTILLAS <- paste0("30_procesamiento/", c("33_fragmento_sitio.html", "33_motor_template.html", "36_trayectorias_template.html"))
CAMPOS_DEC <- c("Identificador, fecha, sesi\u{f3}n y estado", "Qu\u{e9} se decidi\u{f3}",
  "Alternativas descartadas", "Justificaci\u{f3}n", "Evidencia", "Qu\u{e9} se acepta a cambio",
  "D\u{f3}nde vive", "C\u{f3}mo se ajusta", "C\u{f3}mo se verifica", "Qu\u{e9} no autoriza",
  "Antecedentes de la regla", "Presentaci\u{f3}n asociada", "Pendiente derivado")
APART_DATO <- c("C\u{f3}mo se produce y con qu\u{e9} regularidad", "Qu\u{e9} mide",
  "Con qu\u{e9} precisi\u{f3}n y estabilidad", "Para qu\u{e9} problemas sirve", "De d\u{f3}nde sale",
  "A qu\u{e9} conjunto pertenece y con cu\u{e1}les cruzarlo", "Comparaciones previstas y no previstas",
  "Qu\u{e9} prepar\u{f3} el producto")
APART_LECTOR <- c("La pregunta", "Lo que se eligi\u{f3}", "Otras formas correctas que se descartaron",
  "Qu\u{e9} significa al leer una cifra", "Qu\u{e9} cambia con la otra opci\u{f3}n",
  "Lo que no est\u{e1} resuelto", "Detalle t\u{e9}cnico")
GRADOS <- c("lo entrega", "lo permite analizar", "podr\u{ed}a informar", "no evaluado")
UNA_FICHA <- c("D37-1", "D37-2", "D37-5")
SEC_APROB <- c(1L, 6L, 7L, 9L)
TILDES <- c(metodologica = "metodol\u{f3}gica", operacion = "operaci\u{f3}n")
# Rutas que un documento puede citar aunque git no las tenga: salidas
# generadas, archivos ignorados a propósito y los propios documentos.
RUTA_ADMITIDA <- "^(40_salidas(/.*)?|tests|00_run_all\\.R|20_insumos/auxiliares/directorio_oficial_ee\\.csv|directorio_oficial_ee\\.csv|(20_insumos/auxiliares/)?listado_slep_2026\\.xlsx|%/%|CLAUDE\\.md|\\.Renviron|(.*/)?[a-z_]+\\.parquet|50_documentacion/activa/(documentacion_tecnica|guia_uso)_v1\\.md|50_documentacion/suite/.*)$"
# Lotes de verificación, que van a la carpeta temporal porque llevan una
# afirmación alterada a propósito: documento y secciones de cada uno. La
# sección 8 se parte en dos por el orden de sus fichas y la 9, por el de sus
# decisiones. El anexo de paquetes y el índice no van: salen por comando.
LOTES <- list(
  list("T", as.character(0:7)), list("T", "8a"), list("T", "8b"), list("T", "9a"), list("T", "9b"),
  list("T", as.character(10:15)), list("G", as.character(0:5)), list("G", as.character(6:10))
)

# ---- Lectura ----

falla <- function(...) { cat("error: ", ..., "\n", sep = ""); quit(save = "no", status = 2L) }

leer <- function(ruta) {
  if (!file.exists(ruta)) falla("no existe ", ruta)
  sub("\r$", "", readLines(ruta, encoding = "UTF-8", warn = FALSE))
}

escribir <- function(x, ruta) {
  con <- file(ruta, open = "wb")
  writeLines(enc2utf8(x), con, useBytes = TRUE)
  close(con)
}

git <- function(...) {
  x <- suppressWarnings(system2("git", c("-c", "core.quotePath=false", ...), stdout = TRUE, stderr = FALSE))
  if (!is.null(attr(x, "status"))) return(character())
  Encoding(x) <- "UTF-8"
  x
}

# Lo que se pide a git se pide una vez por corrida.
memo <- new.env()
una_vez <- function(clave, f) {
  if (is.null(memo[[clave]])) memo[[clave]] <- f()
  memo[[clave]]
}
base_hash <- function() una_vez("base", function() leer(F_BASE)[1])
versionados <- function() una_vez("ver", function() git("ls-tree", "-r", "--name-only", base_hash()))
scripts <- function() {
  v <- grep("\\.R$", versionados(), value = TRUE)
  v[!grepl("^(renv/|50_documentacion/(encargos|andamios)/)", v)]
}
fuentes <- function() una_vez("fue", function() {
  p <- strsplit(leer(F_FUE), "\t", fixed = TRUE)
  d <- as.data.frame(do.call(rbind, p), stringsAsFactors = FALSE)
  names(d) <- c("grupo", "modo", "ruta", "que")
  d
})
ids_de <- function(x) unique(unlist(regmatches(x, gregexpr(P_ID, x, perl = TRUE))))

celdas <- function(linea) {
  t <- sub("\\|[[:space:]]*$", "", sub("^[[:space:]]*\\|", "", linea))
  trimws(strsplit(paste0(t, " "), "|", fixed = TRUE)[[1]])
}
plano <- function(x) trimws(gsub("`|\\*\\*|<!--.*?-->", "", x, perl = TRUE))

# La primera tabla que empieza entre las líneas i y f. NULL si no hay o si sus
# columnas no son las dadas.
tabla_en <- function(x, i, f, nombres) {
  j <- which(startsWith(x, "|") & seq_along(x) >= i & seq_along(x) <= f)
  if (length(j) < 2L) return(NULL)
  k <- j[1]
  while (k < f && startsWith(x[k + 1L], "|")) k <- k + 1L
  if (!identical(plano(celdas(x[j[1]])), nombres)) return(NULL)
  filas <- if (k > j[1] + 1L) lapply(x[(j[1] + 2L):k], celdas) else list()
  if (any(lengths(filas) != length(nombres))) return(NULL)
  d <- if (length(filas)) as.data.frame(do.call(rbind, filas), stringsAsFactors = FALSE)
       else as.data.frame(matrix(character(), 0L, length(nombres)), stringsAsFactors = FALSE)
  names(d) <- nombres
  d
}
tabla <- function(x, seccion, nombres) {
  i <- grep(paste0("^## .*", seccion), x)
  if (!length(i)) return(NULL)
  f <- c(which(grepl("^## ", x) & seq_along(x) > i[1]) - 1L, length(x))[1]
  tabla_en(x, i[1], f, nombres)
}
libro <- function() una_vez("lib", function() {
  d <- tabla(leer(F_LIB), "Libro", COL_LIB)
  if (is.null(d)) falla("el libro no tiene la tabla esperada")
  d
})
sin_registro <- function() {
  l <- grep("^- Con registro:", leer(F_LIB), value = TRUE)[1]
  sort(ids_de(sub("^.*Citados sin registro:", "", l)))
}
equivalentes <- function() ids_de(grep("^- Equivalencias:", leer(F_LIB), value = TRUE))
decisiones <- function(f) una_vez(f, function() {
  d <- tabla(leer(f), "Decisiones metodol", COL_DEC)
  if (is.null(d)) falla("el esquema no tiene la tabla de decisiones: ", f)
  d
})

hallazgos <- character()
anota <- function(que, cuales) {
  if (length(cuales)) hallazgos <<- c(hallazgos, paste0("hallazgo: ", que, ": ", cuales))
  length(cuales)
}
linea <- function(nombre, v) paste0(nombre, ": ", paste(names(v), unlist(v), collapse = ", "))
corto <- function(x, n = 90L) ifelse(nchar(x) > n, paste0(substr(x, 1L, n), "..."), x)

# ---- Unidades de un documento ----

# TRUE en las líneas de un bloque cercado, con o sin sangría.
en_cerca <- function(x) { m <- grepl("^[[:space:]]*```", x); cumsum(m) %% 2L == 1L | m }

# TRUE si un párrafo sin cita ni marca solo introduce lo que sigue: termina en
# dos puntos y es corto.
introduce <- function(t) {
  t <- trimws(gsub("<!--.*?-->", "", t, perl = TRUE))
  endsWith(t, ":") & lengths(strsplit(t, "[[:space:]]+")) <= MAX_INTRO
}

# Parte un documento en unidades: cada fila de tabla, cada viñeta o punto
# numerado (con sus líneas de continuación) y cada párrafo. Devuelve sección
# (número), apartado (encabezado de nivel 3 vigente), linea, tipo, texto y
# contexto (el encabezado de nivel 4 y el párrafo que la introduce). No
# entran los encabezados, los bloques cercados, las líneas de cita (>, que
# `prohibidos` no admite salvo la de aprobación), los
# comentarios solos ni las filas de encabezado de una tabla.
unidades <- function(x) {
  cerca <- en_cerca(x)
  sec <- NA_character_; apa <- ""; cuarto <- ""; intro <- ""; res <- list(); act <- NULL
  ctx <- function() paste(c(cuarto, intro)[nzchar(c(cuarto, intro))], collapse = " > ")
  cerrar <- function() {
    if (is.null(act)) return(invisible())
    if (act[[4]] == "parrafo") intro <<- if (introduce(act[[5]])) sub(":[[:space:]]*$", "", trimws(act[[5]])) else ""
    res[[length(res) + 1L]] <<- act; act <<- NULL
  }
  for (i in seq_along(x)) {
    l <- x[i]
    if (cerca[i] || !nzchar(trimws(l)) || startsWith(l, ">") || grepl("^<!--.*-->$", l) || startsWith(l, "# ")) { cerrar(); next }
    if (startsWith(l, "## ")) { cerrar(); sec <- sub("^## ([0-9]+)\\..*$", "\\1", l); apa <- cuarto <- intro <- ""; next }
    if (startsWith(l, "### ")) { cerrar(); apa <- substring(l, 5L); cuarto <- intro <- ""; next }
    if (grepl("^#{4,6} ", l)) { cerrar(); cuarto <- sub("^#+ ", "", l); intro <- ""; next }
    if (startsWith(l, "|")) {
      cerrar()
      enc <- i < length(x) && grepl("^\\|[-: |]+\\|?$", x[i + 1L])
      if (!enc && !grepl("^\\|[-: |]+\\|?$", l)) res[[length(res) + 1L]] <- list(sec, apa, i, "fila", l, ctx())
      next
    }
    if (grepl("^[[:space:]]*([-*]|[0-9]+\\.) ", l)) { cerrar(); act <- list(sec, apa, i, "punto", trimws(l), ctx()); next }
    # Lo que sigue con sangría a un punto, después de un bloque o de una línea
    # vacía, es parte de ese punto.
    if (is.null(act) && grepl("^[[:space:]]{2,}", l) && length(res) && res[[length(res)]][[4]] == "punto" && identical(res[[length(res)]][[1]], sec)) {
      act <- res[[length(res)]]; res[[length(res)]] <- NULL
    }
    if (is.null(act)) act <- list(sec, apa, i, "parrafo", l, cuarto) else act[[5]] <- paste(act[[5]], trimws(l))
  }
  cerrar()
  if (!length(res)) return(data.frame(sec = character(), apa = character(), linea = integer(), tipo = character(), texto = character(), ctx = character()))
  data.frame(sec = vapply(res, `[[`, "", 1L), apa = vapply(res, `[[`, "", 2L), linea = vapply(res, `[[`, 1L, 3L),
             tipo = vapply(res, `[[`, "", 4L), texto = vapply(res, `[[`, "", 5L), ctx = vapply(res, `[[`, "", 6L), stringsAsFactors = FALSE)
}

# ---- Citas ----

# Citas de un texto: lo que va entre corchetes y no es un enlace, separado por
# punto y coma. El código en línea y los comentarios no cuentan.
citas_de <- function(t) {
  t <- gsub("<!--.*?-->|`[^`]*`", " ", t, perl = TRUE)
  m <- regmatches(t, gregexpr("\\[[^][]+\\](?!\\()", t, perl = TRUE))[[1]]
  if (!length(m)) return(character())
  trimws(unlist(strsplit(substr(m, 2L, nchar(m) - 1L), ";", fixed = TRUE)))
}

total_backlog <- function() una_vez("tot", function() sum(grepl("^[0-9]+\\. ", leer(F_BACKLOG))))
total_sesiones <- function() una_vez("ses", function() sum(grepl("traspaso_cierre_v[0-9]+\\.md$", versionados())))

# TRUE si una cita tiene una forma conocida y lo que nombra existe.
cita_valida <- function(k, guia = FALSE) {
  num <- function(s) as.integer(unlist(regmatches(s, gregexpr("[0-9]+", s))))
  if (grepl("^backlog [0-9]", k)) return(grepl("^backlog [0-9]+((,| a| y) ?[0-9]+)*$", k) && all(num(k) >= 1L & num(k) <= total_backlog()))
  if (grepl("^backlog, .", k)) return(TRUE)
  if (grepl("^sesi\u{f3}n [0-9]+$", k)) return(num(k) >= 1L && num(k) <= total_sesiones())
  if (grepl("^sin_id:", k)) return(sub("[, ].*$", "", k) %in% libro()$id)
  id <- regmatches(k, regexpr(paste0("^", P_ID), k, perl = TRUE))
  if (length(id)) return(id %in% c(libro()$id, sin_registro(), equivalentes()) && grepl("^($|,| \u{a7})", substr(k, nchar(id) + 1L, nchar(k))))
  if (grepl("^traspaso v[0-9]+($|,| \u{a7})", k)) return(num(k)[1] >= 1L && num(k)[1] <= total_sesiones())
  if (grepl("^encargo 20[0-9]{6}_[a-z0-9_]+$", k)) return(any(grepl(paste0("/", sub("^encargo ", "", k), "/"), versionados(), fixed = TRUE)))
  if (grepl("^commit [0-9a-f]{7,40}$", k)) return(length(git("log", "-1", "--format=%h", sub("^commit ", "", k))) == 1L)
  if (grepl("^(ficha de arranque|libro de decisiones|inventario de fuentes|esquema aprobado|manifiesto)($|,| \u{a7})", k)) return(TRUE)
  if (grepl("^medido: .", k)) return(TRUE)
  par <- "\u{a7}[0-9]+(\\.[0-9]+)?"
  if (grepl(paste0("^", par, "((,| y) ", par, ")*$"), k)) return(all(as.integer(sub("^.", "", regmatches(k, gregexpr("\u{a7}[0-9]+", k))[[1]])) <= 15L))
  if (guia && grepl(paste0("^(t\u{e9}cnico|gu\u{ed}a|pauta de gu\u{ed}a) ", par, "((,| y) ", par, ")*(,|$)"), k)) return(TRUE)
  if (guia && k == "ejemplo ficticio") return(TRUE)
  r <- sub("(,| \u{a7}).*$", "", k)
  v <- c(versionados(), "20_insumos/auxiliares/directorio_oficial_ee.csv")
  # Una función o una constante citada tiene que estar en su archivo.
  if (grepl("\\.(R|html)$", r)) {
    f <- if (r %in% v) r else if (sum(basename(v) == r) == 1L) v[basename(v) == r] else return(FALSE)
    d <- sub("^[^,]*, *", "", k)
    m <- if (grepl(",", k, fixed = TRUE)) regmatches(d, regexpr("^[.A-Za-z_][.A-Za-z0-9_]*(\\(\\))?", d)) else character()
    if (length(m) && (endsWith(m, "()") || grepl("^[A-Z][A-Z0-9_]{2,}$", m))) return(any(grepl(sub("()", "", m, fixed = TRUE), una_vez(f, function() leer(f)), fixed = TRUE)))
    return(TRUE)
  }
  r %in% v || (!grepl("/", r, fixed = TRUE) && sum(basename(v) == r) >= 1L) || any(startsWith(v, paste0(sub("/$", "", r), "/")))
}

# Clase de una unidad del documento técnico, por su marca y sus citas.
clase_de <- function(t, k) {
  if (grepl("(inferencia)", t, fixed = TRUE)) return(CLASES[4])
  if (length(k) && all(grepl("^\u{a7}", k))) return(CLASES[3])
  if (length(k) && all(grepl("^medido: |\\.(R|html)($|,| )|^renv\\.lock", k))) return(CLASES[1])
  CLASES[2]
}

# Unidades del documento técnico con su fuente. La que no trae cita toma la
# del encabezado de su apartado; si este tampoco trae, en la sección 8 la fuente
# por defecto es el script de la ficha; en la 9, su decisión; en 14.2, el
# libro; en la 15, el manifiesto. Las exentas no salen.
u_tecnico <- function(x) {
  u <- unidades(x)
  u <- u[!is.na(u$sec) & !grepl("^Lista de vac", u$apa), ]
  s <- gsub("<!--.*?-->", "", u$texto, perl = TRUE)
  vacio <- grepl(paste0("\\*\\*", VACIO, "\\.\\*\\*"), s) & !nzchar(gsub("[^A-Za-z]", "", sub("^\\|[^|]*\\|", "", gsub(paste0("\\*\\*", VACIO, "\\.\\*\\*"), "", s))))
  k <- lapply(u$texto, citas_de)
  va <- !vacio & !(u$tipo == "parrafo" & lengths(k) == 0L & introduce(s))
  u <- u[va, ]; k <- k[va]
  propia <- ifelse(u$sec == "8", gsub("`", "", u$apa), ifelse(u$sec == "9", sub("\\. .*$", "", u$apa),
    ifelse(u$sec == "14" & startsWith(u$apa, "14.2"), "libro de decisiones", ifelse(u$sec == "15", "manifiesto", ""))))
  # Un encabezado de nivel 3 puede llevar la cita de todo su apartado.
  enc <- lapply(u$apa, citas_de)
  propia <- ifelse(lengths(enc) > 0L, vapply(enc, paste, "", collapse = "; "), propia)
  hereda <- lengths(k) == 0L & nzchar(propia)
  k[hereda] <- strsplit(propia[hereda], "; ", fixed = TRUE)
  u$fuente <- vapply(k, paste, "", collapse = "; ")
  u$clase <- mapply(clase_de, u$texto, k, USE.NAMES = FALSE)
  u$mala <- !vapply(k, function(z) all(vapply(z, cita_valida, TRUE)), TRUE)
  u
}

# ---- Texto prohibido ----

# Lo que ningún documento lleva; `guia` suma lo que la guía no muestra.
prohibidos <- function(x, guia = FALSE) {
  cerca <- en_cerca(x)
  abre <- cummax(ifelse(cerca & !c(FALSE, utils::head(cerca, -1L)), seq_along(x), 0L))
  # El texto de un diagrama sí lo ve el lector; el de otro bloque es código.
  codigo <- cerca & !(abre > 0L & x[pmax(abre, 1L)] == "```mermaid")
  t <- gsub("https?://[^ )<>]+", "", gsub("<!--.*?-->", "", x, perl = TRUE))
  t[codigo | grepl("^[[:space:]]*```", x)] <- ""
  s <- gsub("`[^`]*`", "", t)
  mal <- grepl("\u{2014}|\u{b7}", gsub("\u{ab}[^\u{bb}]*\u{bb}", "", s)) | grepl("(^|[^A-Za-z])EE([^A-Za-z]|$)", s) | grepl("[Cc]olegio", s) |
    grepl("(^|[^A-Za-z0-9])L[0-9]{2,}", s) | grepl("<[a-z\u{e1}-\u{fa}_ ]+>", gsub("\u{ab}[^\u{bb}]*\u{bb}", "", s)) | grepl("por redactar|TODO|XXX", s) |
    grepl("[Cc]laude|[Aa]nthropic", t) | (startsWith(x, ">") & x != MARCA_APROB)
  if (guia) {
    detalle <- grepl("Detalle t\u{e9}cnico", t)
    juicio <- gsub("\u{ab}(prioridad )?cr\u{ed}ticas?\u{bb}", "", tolower(t))
    mal <- mal | grepl("`", t, fixed = TRUE) | grepl("\\.(R|md|html|parquet|xlsx)([^a-z]|$)", t) |
      grepl("sesi\u{f3}n(es)? [0-9]|encargo|backlog|commit|repositorio", t) | (!detalle & grepl(P_ID, t, perl = TRUE)) |
      grepl("cr\u{ed}tic[oa]|deficiente|bajo rendimiento|mal desempe\u{f1}o|peor", juicio)
  }
  which(mal)
}

# Encabezados de nivel 3 de una sección, con su rango de líneas.
apartados <- function(x, n) {
  i <- grep(sprintf("^## %d\\. ", n), x)
  if (length(i) != 1L) return(data.frame(titulo = character(), i = integer(), f = integer()))
  fin <- c(which(grepl("^## ", x) & seq_along(x) > i) - 1L, length(x))[1]
  j <- which(grepl("^### ", x) & seq_along(x) > i & seq_along(x) <= fin)
  if (!length(j)) return(data.frame(titulo = character(), i = integer(), f = integer()))
  data.frame(titulo = sub("^### ", "", x[j]), i = j, f = c(j[-1] - 1L, fin), stringsAsFactors = FALSE)
}
rango <- function(x, n) {
  i <- grep(sprintf("^## %d\\. ", n), x)[1]
  if (is.na(i)) return(integer())
  i:c(which(grepl("^## ", x) & seq_along(x) > i) - 1L, length(x))[1]
}
# Secciones y apartados de nivel 3 sin ningún contenido.
vacias <- function(x) {
  u <- unidades(x); n <- n_secciones(x)
  a <- do.call(rbind, lapply(n, function(k) { d <- apartados(x, k); if (nrow(d)) data.frame(sec = as.character(k), titulo = d$titulo) }))
  k <- n[!as.character(n) %in% u$sec]
  c(if (length(k)) paste("secci\u{f3}n", k), if (!is.null(a)) a$titulo[!paste(a$sec, a$titulo) %in% paste(u$sec, u$apa)])
}
n_secciones <- function(x) as.integer(sub("^## ([0-9]+)\\..*$", "\\1", grep("^## [0-9]+\\. ", x, value = TRUE)))

# ---- Universo ----

m_universo <- function() {
  l <- libro(); f <- fuentes()
  ap <- function(r) { z <- grep("^- Estado: ", leer(r), value = TRUE); if (length(z)) sub(",.*$", "", sub("^- Estado: ", "", z[1])) else "falta" }
  c(linea("universo", list(scripts = length(scripts()), fuentes = nrow(f), fuentes_sin_archivo = sum(!f$ruta %in% versionados()),
      libro = nrow(l), sin_registro = length(sin_registro()), seleccionadas = nrow(decisiones(F_ETEC)),
      en_la_guia = nrow(decisiones(F_EGUI)), cambios = total_backlog(), sesiones = total_sesiones())),
    paste0("aprobacion: libro ", ap(F_LIB), "; t\u{e9}cnico ", ap(F_ETEC), "; gu\u{ed}a ", ap(F_EGUI)))
}

# ---- Fichas de lectura ----

n_lineas <- function(ruta) length(readLines(ruta, warn = FALSE))

m_esqueleto <- function() {
  f <- fuentes()
  inv <- tabla(leer(F_INV), "Inventario", c("ruta", "archivos", "nivel", "vigencia", "que_es"))
  hechas <- 0L
  for (g in GRUPOS) {
    if (file.exists(f_fichas(g))) next
    d <- f[f$grupo == g, ]
    x <- c(paste0("# Fichas de lectura: ", g), "",
      paste0("Commit base `", substr(base_hash(), 1, 7), "`. Una ficha por documento, con la forma de la plantilla del sistema."), "")
    for (i in seq_len(nrow(d))) {
      k <- match(d$ruta[i], plano(inv$ruta))
      x <- c(x, paste0("## `", d$ruta[i], "`"), "",
        paste0("- Nivel de autoridad: ", if (is.na(k)) "3" else inv$nivel[k]),
        paste0("- Vigencia: ", if (is.na(k)) "vigente" else inv$vigencia[k]),
        paste0("- Modo: ", d$modo[i], " (", d$que[i], ")"),
        paste0("- Huella: ", unname(tools::md5sum(d$ruta[i]))),
        paste0("- Le\u{ed}do: 0 de ", n_lineas(d$ruta[i]), " l\u{ed}neas"),
        "- Enmiendas o anexos al final que cambian el cuerpo: pendiente", "",
        paste0("| ", paste(COL_HEC, collapse = " | "), " |"), "|---|---|---|---|---|", "",
        "- Contradicciones: pendiente", "- Vac\u{ed}os: pendiente", "")
    }
    escribir(x, f_fichas(g)); hechas <- hechas + 1L
  }
  linea("esqueleto", list(archivos_creados = hechas, fichas = nrow(f)))
}

# Huella de una fuente. Las filas que T3 agrega al archivo de excepciones no
# cuentan: la ficha describe el archivo como estaba al leerlo.
huella <- function(ruta) {
  if (ruta != F_EXC) return(unname(tools::md5sum(ruta)))
  b <- readBin(ruta, "raw", file.size(ruta)); fin <- which(b == as.raw(10L)); ini <- c(1L, utils::head(fin, -1L) + 1L)
  suya <- vapply(seq_along(fin), function(i) grepl("^\\| `50_documentacion/activa/(documentacion_tecnica|guia_uso)_v1[.]md` ", rawToChar(b[ini[i]:fin[i]]), useBytes = TRUE), TRUE)
  tmp <- tempfile(); writeBin(b[unlist(Map(seq, ini[!suya], fin[!suya]))], tmp)
  unname(tools::md5sum(tmp))
}

m_fichas <- function(rutas = vapply(GRUPOS, f_fichas, "")) {
  f <- fuentes(); r <- list()
  for (p in rutas) {
    x <- leer(p); i <- grep("^## `", x)
    for (j in seq_along(i)) {
      fin <- c(i[-1] - 1L, length(x))[j]
      r[[length(r) + 1L]] <- list(ruta = gsub("^## `|`$", "", x[i[j]]), x = x[i[j]:fin])
    }
  }
  ru <- vapply(r, `[[`, "", "ruta")
  campo <- function(z, p) { l <- grep(paste0("^- ", p, ": "), z$x, value = TRUE); if (length(l)) sub(paste0("^- ", p, ": "), "", l[1]) else "" }
  leido <- lapply(r, function(z) as.integer(regmatches(campo(z, "Le\u{ed}do"), gregexpr("[0-9]+", campo(z, "Le\u{ed}do")))[[1]]))
  h <- lapply(r, function(z) tabla_en(z$x, 1L, length(z$x), COL_HEC))
  modo <- f$modo[match(ru, f$ruta)]
  mal_h <- vapply(h, function(d) is.null(d) || nrow(d) == 0L, TRUE)
  mal_f <- unlist(lapply(which(!mal_h), function(k) { d <- h[[k]]
    if (any(d == "") || any(!d$Clase %in% CLASES[1:2]) || any(!grepl("^[TG][0-9]+(, [TG][0-9]+)*$", d[[5]]))) ru[k] }))
  linea("fichas", list(
    fichas = length(ru), sin_ficha = anota("fuente sin ficha", setdiff(f$ruta, ru)),
    repetidas = anota("ficha repetida o ajena", c(ru[duplicated(ru)], setdiff(ru, f$ruta))),
    huella_distinta = anota("huella distinta", ru[vapply(r, function(z) !identical(campo(z, "Huella"), huella(z$ruta)), TRUE)]),
    lectura_incompleta = anota("lectura incompleta", ru[mapply(function(n, m) length(n) != 2L || n[1] < 1L || n[1] > n[2] || (m %in% "entera" && n[1] != n[2]), leido, modo)]),
    pendientes = anota("campo pendiente", ru[vapply(r, function(z) any(grepl(": pendiente$", z$x)), TRUE)]),
    sin_hechos = anota("ficha sin hechos, o tabla con otras columnas", ru[mal_h]),
    hecho_invalido = anota("celda vac\u{ed}a, clase o destino fuera de lista", mal_f)))
}

# ---- Índice de decisiones (sección 14.2) ----

con_tilde <- function(x) ifelse(x %in% names(TILDES), TILDES[x], x)
# Traspaso que cita una decisión sin registro: el de su propia sesión si la
# trae; si no, el primero que la nombra; si ninguno, el backlog.
donde_citada <- function(id) {
  t <- una_vez("cit", function() {
    f <- grep("traspaso_cierre_v[0-9]+\\.md$", versionados(), value = TRUE)
    n <- as.integer(sub("^.*_v0*([0-9]+)\\.md$", "\\1", f))
    z <- lapply(f[order(n)], function(r) ids_de(leer(r))); names(z) <- sort(n); z
  })
  n <- names(t)[vapply(t, function(z) id %in% z, TRUE)]
  propia <- sub("^D-?s?([0-9]+)-.*$", "\\1", id)
  if (!length(n)) return("backlog")
  sprintf("traspaso v%02d", as.integer(if (propia %in% n) propia else n[1]))
}
filas_indice <- function() {
  l <- libro(); s <- sin_registro()
  c(sprintf("| %s | %s | %s | %s | %s |", l$id, l$fecha, con_tilde(l$tipo), l$estado, l$archivo),
    sprintf("| %s | no registrada | no registrado | no registrado | sin registro; citada en %s |", s, vapply(s, donde_citada, "")))
}
m_indice <- function() {
  x <- leer(F_TEC); i <- which(x == MARCA_INDICE)
  if (length(i) != 1L) return("indice: el documento no tiene una sola l\u{ed}nea <!-- indice -->")
  t <- c(paste0("| ", paste(COL_IND, collapse = " | "), " |"), "|---|---|---|---|---|", filas_indice())
  escribir(append(x[-i], t, i - 1L), F_TEC)
  linea("indice", list(filas = nrow(libro()) + length(sin_registro()), con_registro = nrow(libro()), sin_registro = length(sin_registro())))
}

# ---- Documento técnico ----

m_tecnico <- function(ruta = F_TEC) {
  x <- leer(ruta)
  u <- u_tecnico(x)
  e1 <- tabla(leer(F_ETA), "Etapas", COL_ETA1)
  ap2 <- apartados(x, 2L)
  k <- which(startsWith(ap2$titulo, "2.2 "))
  e2 <- if (length(k) == 1L) tabla_en(x, ap2$i[k], ap2$f[k], COL_ETA2) else NULL
  ap8 <- gsub("`", "", apartados(x, 8L)$titulo)
  a8 <- apartados(x, 8L); a8$titulo <- ap8
  mal8 <- a8$titulo[vapply(seq_len(nrow(a8)), function(j) { d <- tabla_en(x, a8$i[j], a8$f[j], c("Campo", "Contenido")); is.null(d) || !identical(plano(d$Campo), CAMPOS_FICHA) || any(d$Contenido == "") }, TRUE)]
  a9 <- apartados(x, 9L)
  d9 <- a9[grepl(paste0("^", P_ID, "\\. "), a9$titulo, perl = TRUE), ]
  id9 <- sub("\\. .*$", "", d9$titulo)
  campos <- lapply(seq_len(nrow(d9)), function(j) tabla_en(x, d9$i[j], d9$f[j], c("Campo", "Contenido")))
  mal9 <- vapply(campos, function(d) is.null(d) || !identical(plano(d$Campo), CAMPOS_DEC) || any(d$Contenido == ""), TRUE)
  v <- a9[startsWith(a9$titulo, "Lista de vac"), ]
  vac <- if (nrow(v) == 1L) grep("^- ", x[v$i:v$f], value = TRUE) else character()
  de <- sub(paste0("^- (", sub("(?<![A-Za-z0-9])", "", P_ID, fixed = TRUE), "), \u{ab}([^\u{bb}]+)\u{bb}: .*\\?$"), "\\1 \\4", vac, perl = TRUE)
  hay <- unlist(lapply(seq_len(nrow(d9)), function(j) if (!is.null(campos[[j]])) paste(id9[j], plano(campos[[j]]$Campo))[grepl(VACIO, campos[[j]]$Contenido, fixed = TRUE)]))
  a14 <- apartados(x, 14L); z <- which(startsWith(a14$titulo, "14.2 "))
  ind <- if (length(z) == 1L) tabla_en(x, a14$i[z], a14$f[z], COL_IND) else NULL
  merm <- vapply(c(3L, 7L), function(n) sum(x[rango(x, n)] == "```mermaid"), 1L)
  linea("tecnico", list(
    secciones = if (identical(n_secciones(x), 0:15)) "0 a 15" else "otras",
    vacias = anota("secci\u{f3}n o apartado sin contenido", vacias(x)),
    anexos = sum(vapply(1:5, function(k) any(startsWith(a14$titulo, sprintf("14.%d ", k))), TRUE)),
    etapas = if (!is.null(e2) && identical(unname(as.list(plano(unlist(e2[1:4])))), unname(as.list(plano(unlist(e1[1:4])))))) "iguales" else "distintas",
    bloques_linea_de_tiempo = sum(vapply(c("2.1 ", "2.2 ", "2.3 ", "2.4 "), function(p) any(startsWith(ap2$titulo, p)), TRUE)),
    diagramas = if (all(merm == 1L)) "uno en 3 y uno en 7" else "otros",
    scripts_sin_ficha = anota("script sin ficha en la secci\u{f3}n 8", setdiff(c(scripts(), PLANTILLAS), ap8)),
    fichas_sin_tabla = anota("ficha de la secci\u{f3}n 8 sin sus seis campos en orden", mal8),
    fichas_de_mas = anota("ficha de la secci\u{f3}n 8 sin script", setdiff(grep("\\.R$", ap8, value = TRUE), scripts())),
    decisiones = if (identical(id9, decisiones(F_ETEC)$Identificador)) "iguales" else "distintas",
    ficha_incompleta = anota("ficha de decisi\u{f3}n sin los trece campos en orden", id9[mal9]),
    vacios = { fv <- setdiff(hay, de); sv <- setdiff(de, hay)
      anota("lista de vac\u{ed}os", c(if (length(fv)) paste("falta", fv), if (length(sv)) paste("sobra", sv)))
      if (length(fv) || length(sv) || anyDuplicated(de) || length(de) != length(vac)) "distintos" else "iguales" },
    indice = if (!is.null(ind) && identical(do.call(sprintf, c("| %s | %s | %s | %s | %s |", unname(as.list(ind)))), filas_indice())) "igual" else "distinto",
    sin_cita = anota("unidad sin cita", sprintf("l\u{ed}nea %d (secci\u{f3}n %s): %s", u$linea, u$sec, corto(u$texto))[!nzchar(u$fuente)]),
    cita_invalida = anota("cita que no resuelve", sprintf("l\u{ed}nea %d: %s", u$linea, u$fuente)[u$mala]),
    prohibidos = anota("texto que el documento no lleva", { w <- prohibidos(x); if (length(w)) sprintf("l\u{ed}nea %d: %s", w, corto(x[w])) })))
}

# ---- Guía ----

marcas_de <- function(t) unlist(regmatches(t, gregexpr("(?<=<!-- )G-[0-9]{3}(?= -->)", t, perl = TRUE)))

# Unidades de la guía con su marca; un párrafo corto que termina en dos puntos
# introduce lo que sigue y no la lleva.
u_guia <- function(x) {
  u <- unidades(x)
  u <- u[!is.na(u$sec), ]
  limpio <- trimws(gsub("<!--.*?-->", "", u$texto, perl = TRUE))
  m <- lapply(u$texto, marcas_de)
  u$intro <- u$tipo == "parrafo" & introduce(limpio) & lengths(m) == 0L
  u$marca <- vapply(m, function(z) if (length(z) == 1L) z else "", "")
  u$texto <- limpio
  u[!u$intro, ]
}

m_guia <- function(ruta = F_GUI) {
  x <- leer(ruta)
  u <- u_guia(x)
  todas <- marcas_de(paste(x, collapse = "\n"))
  apr <- which(x == MARCA_APROB)
  donde <- vapply(apr, function(i) as.integer(sub("^## ([0-9]+)\\..*$", "\\1", utils::tail(grep("^## ", x[seq_len(i)], value = TRUE), 1L))), 1L)
  a5 <- apartados(x, 5L); a6 <- apartados(x, 6L); a7 <- apartados(x, 7L); a10 <- apartados(x, 10L)
  mal5 <- vapply(seq_len(nrow(a5)), function(j) { d <- tabla_en(x, a5$i[j], a5$f[j], c("Apartado", "Contenido")); is.null(d) || !identical(plano(d$Apartado), APART_DATO) || any(plano(d$Contenido) == "") }, TRUE)
  mal6 <- vapply(seq_len(nrow(a6)), function(j) {
    p <- grep("^\\*[^*]+\\.\\*", x[a6$i[j]:a6$f[j]], value = TRUE)
    !endsWith(a6$titulo[j], "?") || !identical(sub("^\\*([^*]+)\\.\\*.*$", "\\1", p), APART_LECTOR)
  }, TRUE)
  id6 <- lapply(seq_len(nrow(a6)), function(j) ids_de(grep("^\\*Detalle t\u{e9}cnico\\.\\*", x[a6$i[j]:a6$f[j]], value = TRUE)))
  g <- decisiones(F_EGUI)$Identificador
  esperado <- lapply(g[!g %in% UNA_FICHA[-1]], function(k) if (k == UNA_FICHA[1]) UNA_FICHA else k)
  r9 <- rango(x, 9L)
  d9 <- if (length(r9)) tabla_en(x, r9[1], r9[length(r9)], c("Eslab\u{f3}n", "Supuesto", "Factores externos", "Evidencia de hoy", "Grado")) else NULL
  linea("guia", list(
    secciones = if (identical(n_secciones(x), 0:10)) "0 a 10" else "otras",
    vacias = anota("secci\u{f3}n o apartado sin contenido", vacias(x)),
    aprobaciones = if (identical(donde, SEC_APROB)) "1, 6, 7 y 9" else "otras",
    diagramas = if (sum(x == "```mermaid") == 1L && any(x[rango(x, 2L)] == "```mermaid")) "uno en 2" else "otros",
    momentos = sum(grepl("^[0-9]+\\. ", x[rango(x, 3L)])),
    fichas_del_dato = nrow(a5), dato_incompleto = anota("ficha del dato sin los ocho apartados en orden", a5$titulo[mal5]),
    fichas_de_decision = nrow(a6), decision_incompleta = anota("ficha del lector sin su pregunta o sus siete apartados", a6$titulo[mal6]),
    decisiones = if (identical(lapply(id6, sort), lapply(esperado, sort))) "iguales" else "distintas",
    apartados_de_uso = sum(vapply(1:7, function(n) any(startsWith(a7$titulo, sprintf("7.%d ", n))), TRUE)),
    ejemplo = if (any(grepl("ficticio", x[rango(x, 7L)]))) "rotulado" else "sin_rotulo",
    eslabones = if (is.null(d9)) "sin tabla" else if (all(plano(d9$Grado) %in% GRADOS) && nrow(d9) >= 3L) "con grado" else "sin grado",
    apartados_finales = sum(vapply(1:3, function(n) any(startsWith(a10$titulo, sprintf("10.%d ", n))), TRUE)),
    sin_marca = anota("unidad sin su marca", sprintf("l\u{ed}nea %d: %s", u$linea, corto(u$texto))[!nzchar(u$marca)]),
    marca_repetida = anota("marca repetida", todas[duplicated(todas)]),
    prohibidos = anota("texto que la gu\u{ed}a no lleva", { w <- prohibidos(x, TRUE); if (length(w)) sprintf("l\u{ed}nea %d: %s", w, corto(x[w])) })))
}

# ---- Respaldos ----

celda <- function(t) trimws(gsub("[[:space:]]+", " ", gsub("|", "/", gsub("<!--.*?-->", "", t, perl = TRUE), fixed = TRUE)))
cuenta_res <- function(cl, es) sprintf("- Afirmaciones: %d. Inferencias: %d. Hip\u{f3}tesis: %d. Sin fuente: %d.", length(cl), sum(cl == CLASES[4]), sum(es == ESTADOS[2]), sum(es == ESTADOS[3]))

# Dónde está una unidad, para que se entienda fuera del documento: apartado,
# subapartado y frase que la introduce.
situar <- function(u) {
  z <- paste0(ifelse(nzchar(u$apa), u$apa, ""), ifelse(nzchar(u$apa) & nzchar(u$ctx), " > ", ""), u$ctx)
  z <- celda(gsub("`|\\[[^][]*\\]", "", z))
  ifelse(nzchar(z), paste0(z, ": "), "")
}

m_respaldo <- function(ruta = F_TEC, escribe = TRUE) {
  u <- u_tecnico(leer(ruta))
  es <- ifelse(!nzchar(u$fuente), ESTADOS[3], ifelse(grepl("(hip\u{f3}tesis)", u$texto, fixed = TRUE), ESTADOS[2], ESTADOS[1]))
  if (escribe) escribir(c("# Informe de respaldo de la documentaci\u{f3}n t\u{e9}cnica", "",
    paste0("Derivado por `50_sonda_g2.R respaldo` desde las citas del propio documento; commit base `", substr(base_hash(), 1, 7),
           "`. Una fila por unidad (p\u{e1}rrafo, vi\u{f1}eta o fila de tabla)."), "",
    paste0("| ", paste(COL_RES, collapse = " | "), " |"), "|---|---|---|---|---|---|",
    sprintf("| T-%04d | %s | %s%s | %s | %s | %s |", seq_len(nrow(u)), u$sec, situar(u),
            celda(u$texto), u$clase, ifelse(nzchar(u$fuente), celda(u$fuente), "ninguna"), es), "",
    "## Resumen", "", cuenta_res(u$clase, es)), F_RTEC)
  linea("respaldo", list(filas = nrow(u), inferencias = sum(u$clase == CLASES[4]), hipotesis = sum(es == ESTADOS[2]), sin_fuente = sum(es == ESTADOS[3])))
}

m_respaldo_guia <- function(ruta = F_RGUI, guia = F_GUI) {
  x <- leer(ruta)
  d <- tabla_en(x, 1L, length(x), COL_RES)
  if (is.null(d)) return("respaldo_guia: sin tabla o con otras columnas")
  u <- u_guia(leer(guia)); u <- u[nzchar(u$marca), ]
  names(d) <- c("id", "sec", "afi", "cl", "fu", "es")
  k <- lapply(d$fu, function(t) trimws(strsplit(gsub("[][`]", "", t), ";", fixed = TRUE)[[1]]))
  linea("respaldo_guia", list(
    filas = nrow(d), marcas_sin_fila = anota("marca sin fila", setdiff(u$marca, d$id)),
    filas_sin_marca = anota("fila sin marca en la gu\u{ed}a", setdiff(d$id, u$marca)),
    repetidas = anota("fila repetida", d$id[duplicated(d$id)]),
    seccion_distinta = anota("secci\u{f3}n distinta", d$id[!is.na(match(d$id, u$marca)) & d$sec != u$sec[match(d$id, u$marca)]]),
    fuera_de_lista = anota("clase o estado fuera de lista, o celda vac\u{ed}a", d$id[!d$cl %in% CLASES | !d$es %in% ESTADOS | d$afi == "" | d$fu == ""]),
    inferencia_con_una_fuente = anota("inferencia con una sola fuente", d$id[d$cl == CLASES[4] & lengths(k) < 2L]),
    fuente_invalida = anota("fuente que no resuelve", sprintf("%s: %s", d$id, d$fu)[!vapply(k, function(z) length(z) > 0L && all(vapply(z, cita_valida, TRUE, guia = TRUE)), TRUE)]),
    inferencias = sum(d$cl == CLASES[4]), sin_fuente = sum(d$es == ESTADOS[3])))
}

# ---- Rutas citadas ----

m_rutas <- function(salida) {
  x <- leer(salida)
  d <- lapply(grep("^\\|", x, value = TRUE)[-(1:2)], celdas)
  r <- vapply(d, `[`, "", 2L); e <- vapply(d, `[`, "", 3L)
  linea("rutas", list(citadas = length(r), faltan_sin_explicar = anota("ruta citada que no existe", unique(r[e == "falta" & !grepl(RUTA_ADMITIDA, sub("/$", "", r))]))))
}

# ---- Lotes de verificación ----

SUSTANTIVOS <- "(a\u{f1}os|archivos|cambios|columnas|comunas|constantes|decisiones|entradas|establecimientos|estudiantes|evaluados|filas|funciones|niveles|paquetes|pasos|percentiles|pruebas|puntos|sesiones|scripts|unidades)"
m_lotes <- function() {
  t <- tabla_en(leer(F_RTEC), 1L, length(leer(F_RTEC)), COL_RES)
  g <- tabla_en(leer(F_RGUI), 1L, length(leer(F_RGUI)), COL_RES)
  names(t) <- names(g) <- c("id", "sec", "afi", "cl", "fu", "es")
  # De la guía se revisa su texto, no la frase que lo resume en el respaldo.
  u <- u_guia(leer(F_GUI)); g$afi <- paste0(situar(u), celda(u$texto))[match(g$id, u$marca)]
  t <- t[!(t$sec == "14" & t$fu %in% c("libro de decisiones", "renv.lock")) & t$fu != "manifiesto", ]
  mitad <- function(k) k %in% utils::head(unique(k), ceiling(length(unique(k)) / 2))
  ocho <- t$sec == "8"; nueve <- t$sec == "9"
  t$sec[ocho] <- ifelse(mitad(sub("( > |: ).*$", "", t$afi[ocho])), "8a", "8b")
  t$sec[nueve] <- ifelse(mitad(sub("\\. .*$", "", t$afi[nueve])), "9a", "9b")
  # Un campo «No registrado» también es una afirmación: que la fuente no lo dice.
  x <- leer(F_TEC); a9 <- apartados(x, 9L); a9 <- a9[grepl(paste0("^", P_ID, "\\. "), a9$titulo, perl = TRUE), ]
  v <- do.call(rbind, lapply(seq_len(nrow(a9)), function(j) {
    d <- tabla_en(x, a9$i[j], a9$f[j], c("Campo", "Contenido")); k <- plano(d$Campo)[grepl(VACIO, d$Contenido, fixed = TRUE)]
    if (length(k)) data.frame(id = "", sec = "9", afi = paste0(sub("\\. .*$", "", a9$titulo[j]), ": ning\u{fa}n registro ni el c\u{f3}digo dice \u{ab}", k, "\u{bb}"), cl = "", fu = sub("\\. .*$", "", a9$titulo[j]), es = "", stringsAsFactors = FALSE)
  }))
  if (!is.null(v)) { v$id <- sprintf("V-%03d", seq_len(nrow(v))); v$sec <- ifelse(v$fu %in% utils::head(sub("\\. .*$", "", a9$titulo), ceiling(nrow(a9) / 2)), "9a", "9b"); t <- rbind(t, v) }
  for (d in c("lotes", "control")) dir.create(file.path(TMP, d), showWarnings = FALSE)
  plantados <- character(); tam <- integer()
  for (n in seq_along(LOTES)) {
    d <- if (LOTES[[n]][[1]] == "T") t else g
    d <- d[d$sec %in% LOTES[[n]][[2]], ]
    p <- paste0("(?<![-0-9.,v])[0-9]{1,3}(?= ", SUSTANTIVOS, "\\b)")
    j <- which(grepl(p, d$afi, perl = TRUE))
    if (length(j)) {
      j <- j[ceiling(length(j) / 2)]
      m <- regexpr(p, d$afi[j], perl = TRUE); viejo <- regmatches(d$afi[j], m)
      nuevo <- as.character(as.integer(viejo) + 7L)
      regmatches(d$afi[j], m) <- nuevo
      plantados <- c(plantados, sprintf("lote %d: %s, %s por %s", n, d$id[j], nuevo, viejo))
    } else plantados <- c(plantados, sprintf("lote %d: sin_plantar", n))
    escribir(c(sprintf("# Lote %d de verificaci\u{f3}n", n), "",
      "| id | afirmaci\u{f3}n | fuente |", "|---|---|---|", sprintf("| %s | %s | %s |", d$id, d$afi, d$fu)), f_lote(n))
    tam <- c(tam, nrow(d))
  }
  escribir(plantados, file.path(TMP, "control", "plantados.txt"))
  c(linea("lotes", list(lotes = length(LOTES), filas = sum(tam), plantados = sum(!grepl("sin_plantar", plantados)))),
    paste0("tama\u{f1}os: ", paste(tam, collapse = ", ")))
}

m_verificacion <- function(ruta = F_VER) {
  x <- leer(ruta)
  l <- tabla(x, "Lotes", c("lote", "filas", "revisadas", "discrepancias", "plantado"))
  d <- tabla(x, "Discrepancias", COL_DIS)
  if (is.null(l) || is.null(d)) return("verificacion: falta la tabla de lotes o la de discrepancias, o tiene otras columnas")
  tam <- vapply(seq_along(LOTES), function(n) if (file.exists(f_lote(n))) length(grep("^\\| [TGV]-", leer(f_lote(n)))) else 0L, 1L)
  linea("verificacion", list(
    lotes = nrow(l), sin_revisar = anota("lote revisado a medias", l$lote[l$revisadas != l$filas | l$filas != as.character(tam[seq_len(nrow(l))])]),
    plantado_no_visto = anota("afirmaci\u{f3}n plantada que el lote no vio", l$lote[!l$plantado %in% c("visto", "sin_plantar")]),
    discrepancias = nrow(d),
    fuera_de_lista = anota("veredicto o destino fuera de lista", d$id[!d$veredicto %in% c("confirmada", "descartada") | !d$destino %in% c("FASE R", "equipo", "ninguno") |
      (d$veredicto == "confirmada") == (d$destino == "ninguno")]),
    confirmadas = sum(d$veredicto == "confirmada")))
}

m_vacios <- function(ruta = F_VAC) {
  x <- leer(ruta)
  s <- list(c("Documento t\u{e9}cnico"), c("Gu\u{ed}a de uso"), c("Contradicciones entre fuentes"))
  d <- lapply(seq_along(s), function(i) {
    r <- grep(paste0("^## ", s[[i]], "$"), x)
    if (length(r) != 1L) return("falta")
    t <- tabla(x, s[[i]], if (i == 3L) COL_CON else COL_VAC)
    f <- c(which(grepl("^## ", x) & seq_along(x) > r) - 1L, length(x))[1]
    if (is.null(t)) { if (any(grepl("^Ninguna?\\.$", x[r:f]))) data.frame(p = character()) else "sin_tabla" } else t
  })
  mal <- vapply(d, is.character, TRUE)
  t <- d[!mal & vapply(d, function(z) !is.character(z) && nrow(z) > 0L, TRUE)]
  linea("vacios", list(apartados = sum(!mal), preguntas = sum(vapply(t, nrow, 1L)),
    celda_vacia = sum(vapply(t, function(z) sum(z == ""), 1L)),
    sin_pregunta = anota("fila sin pregunta", unlist(lapply(t, function(z) z[[4]][!endsWith(z[[4]], "?")])))))
}

m_gobernanza <- function(ruta = F_GOB) {
  x <- leer(ruta)
  d <- tabla(x, "Control", COL_GOB)
  if (is.null(d)) return("gobernanza: sin tabla o con otras columnas")
  linea("gobernanza", list(reglas = if (nrow(d) >= MIN_REGLAS) "12 o m\u{e1}s" else "menos de 12",
    celda_vacia = anota("celda vac\u{ed}a", d$regla[rowSums(d == "") > 0L]),
    fuera_de_lista = anota("resultado fuera de lista", d$regla[!grepl("^(cumple|hallazgo)($|[ ,:;(])", d$resultado)]),
    hallazgos = sum(grepl("^hallazgo", d$resultado))))
}

# ---- Manifiestos ----

m_manifiesto <- function(pt, pg, hab) {
  ver <- function(p) { l <- grep("^> \\*\\*Versi\u{f3}n", leer(p), value = TRUE)[1]; sub("\\*\\*.*$", "", sub("^> \\*\\*", "", l)) }
  cab <- function(doc, p) c("```text", paste0("documento: ", doc), "version: 1.0", paste0("fecha: ", format(Sys.Date())),
    paste0("commit_repositorio: ", substr(base_hash(), 1, 7)), paste0("pauta: ", basename(p), ", ", ver(p)),
    paste0("habilidad: documentar_proyecto, ", ver(hab)), "modelo: claude-opus-5-6", "esfuerzo: high", "via: A interactiva",
    "costo_informado: no informado", paste0("encargo: ", EXP), "```")
  hue <- function(r) sprintf("| %s | %s |", r, unname(tools::md5sum(r)))
  cola <- function(cob) c("", "## Secciones aprobadas", "", "| Secci\u{f3}n | md5 del texto aprobado | Fecha de aprobaci\u{f3}n |", "|---|---|---|", "",
    "## Cobertura", "", "| Medida | Valor |", "|---|---|", cob, "", "## Tasa de edici\u{f3}n", "", "Se mide al aprobar.")
  fu <- c("", "## Fuentes usadas", "", "| Ruta | md5 |", "|---|---|")
  x <- leer(F_TEC); g <- leer(F_GUI); a9 <- apartados(x, 9L)$titulo
  comunes <- file.path(G1, "50_ficha_arranque.md")
  ft <- c(fuentes()$ruta, F_LIB, F_ETA, F_ETEC, comunes); fg <- c(F_TEC, F_EGUI, F_ETA, comunes)
  l <- libro(); ci <- total_citados()
  escribir(c("# Manifiesto: documentaci\u{f3}n t\u{e9}cnica, propuesta base", "", cab("documentacion_tecnica", pt), fu, hue(ft), cola(c(
    sprintf("| Secciones presentes / exigidas | %d / 16 |", length(n_secciones(x))),
    sprintf("| Scripts con ficha / existentes | %d / %d |", length(intersect(scripts(), gsub("`", "", apartados(x, 8L)$titulo))), length(scripts())),
    sprintf("| Decisiones metodol\u{f3}gicas con ficha / seleccionadas | %d / %d |", sum(grepl(paste0("^", P_ID, "\\. "), a9, perl = TRUE)), nrow(decisiones(F_ETEC))),
    sprintf("| Identificadores del \u{ed}ndice con registro / citados | %d / %d |", ci - length(sin_registro()), ci)))), F_MTEC)
  escribir(c("# Manifiesto: gu\u{ed}a de uso, propuesta base", "", cab("guia_uso", pg), fu, hue(fg), cola(c(
    sprintf("| Secciones presentes / exigidas | %d / 11 |", length(n_secciones(g))),
    sprintf("| Decisiones con ficha / seleccionadas | %d / %d |", length(ids_de(grep("^\\*Detalle t\u{e9}cnico", g, value = TRUE))), nrow(decisiones(F_EGUI)))))), F_MGUI)
  linea("manifiesto", list(tecnico = paste(length(ft), "fuentes"), guia = paste(length(fg), "fuentes")))
}
total_citados <- function() as.integer(sub("^.*: *", "", grep("^- Identificadores citados en el backlog", leer(F_LIB), value = TRUE)[1]))

m_resumen <- function() {
  x <- leer(F_TEC); g <- leer(F_GUI); u <- u_tecnico(x)
  d <- tabla_en(leer(F_RGUI), 1L, length(leer(F_RGUI)), COL_RES)
  a9 <- apartados(x, 9L); v <- a9[startsWith(a9$titulo, "Lista de vac"), ]
  c(sprintf("t\u{e9}cnico: %d l\u{ed}neas; %d afirmaciones, %d inferencias; %d scripts con ficha; %d decisiones con ficha; %d vac\u{ed}os", length(x), nrow(u),
      sum(u$clase == CLASES[4]), length(intersect(scripts(), gsub("`", "", apartados(x, 8L)$titulo))), sum(grepl(paste0("^", P_ID, "\\. "), a9$titulo, perl = TRUE)), sum(grepl("^- ", x[v$i:v$f]))),
    sprintf("gu\u{ed}a: %d l\u{ed}neas; %d afirmaciones, %d inferencias; %d fichas del dato; %d fichas de decisi\u{f3}n", length(g), nrow(d),
      sum(d$Clase == CLASES[4]), nrow(apartados(g, 5L)), nrow(apartados(g, 6L))))
}

# ---- Control positivo ----

# Copia cada producto a tempdir() con un defecto y comprueba que la línea de
# resumen cambia; una copia sin defecto tiene que dar la línea del original.
# Todo corre en este proceso, con lo de git ya leído.
m_plantar <- function() {
  res <- character(); gemelo <- list()
  probar <- function(nombre, f, ruta, cambio) {
    x <- leer(ruta); y <- cambio(x)
    if (is.null(gemelo[[ruta]])) { c0 <- tempfile(); escribir(x, c0); gemelo[[ruta]] <<- c(f(ruta), f(c0)) }
    c1 <- tempfile(); escribir(y, c1)
    b <- tryCatch(f(c1), error = function(e) "error")
    a <- gemelo[[ruta]]
    res <<- c(res, paste0(nombre, " ", if (identical(x, y)) "sin_cambio" else if (a[1] == a[2] && !identical(a[1], b)) "dispara" else "no_dispara"))
  }
  s1 <- function(p, r) function(x) { i <- grep(p, x, perl = TRUE)[1]; if (is.na(i)) return(x); x[i] <- sub(p, r, x[i], perl = TRUE); x }
  q1 <- function(p) function(x) { i <- grep(p, x, perl = TRUE)[1]; if (is.na(i)) x else x[-i] }
  tras <- function(p, t) function(x) { i <- grep(p, x, perl = TRUE)[1]; append(x, c("", t), i) }
  te <- function(r) m_tecnico(r); gu <- function(r) m_guia(r); fi <- function(r) m_fichas(r); rg <- function(r) m_respaldo_guia(r)
  fd <- f_fichas("decisiones")
  probar("fichas:huella", fi, fd, s1("^- Huella: .", "- Huella: x"))
  probar("fichas:lectura", fi, fd, s1("^- Le\u{ed}do: [0-9]+", "- Le\u{ed}do: 1"))
  probar("fichas:pendiente", fi, fd, s1("^- Vac\u{ed}os: .*$", "- Vac\u{ed}os: pendiente"))
  probar("fichas:destino", fi, fd, s1("\\| [TG][0-9]+(, [TG][0-9]+)* \\|$", "| otra |"))
  probar("tecnico:seccion", te, F_TEC, q1("^## 13\\. "))
  probar("tecnico:etapa", te, F_TEC, s1("^\\| 1 \\| [^|]+", "| 1 | otra "))
  probar("tecnico:diagrama", te, F_TEC, s1("^```mermaid$", "```text"))
  probar("tecnico:script", te, F_TEC, s1("^### `?10_utils/10_alertas\\.R`?$", "### otra"))
  probar("tecnico:decision", te, F_TEC, s1("^### D37-7\\. ", "### D37-8. "))
  probar("tecnico:campo", te, F_TEC, q1("^\\| \\**Evidencia"))
  probar("tecnico:vacio", te, F_TEC, s1("^(\\| \\**Evidencia\\**) \\|.*$", "\\1 | **No registrado.** |"))
  probar("tecnico:indice", te, F_TEC, q1("^\\| D16-1 \\|"))
  probar("tecnico:sin_cita", te, F_TEC, tras("^## 13\\. ", "Una afirmaci\u{f3}n sin su fuente."))
  probar("tecnico:cita", te, F_TEC, tras("^## 13\\. ", "Una afirmaci\u{f3}n con una fuente falsa [backlog 9999]."))
  probar("tecnico:cita_archivo", te, F_TEC, tras("^## 13\\. ", "Otra con un archivo que no existe [10_utils/10_nada.R, nada()]."))
  probar("tecnico:raya", te, F_TEC, tras("^## 13\\. ", "Una raya \u{2014} larga [backlog 1]."))
  probar("tecnico:herramienta", te, F_TEC, tras("^## 13\\. ", "Lo hizo Claude [backlog 1]."))
  probar("tecnico:bloque_de_cita", te, F_TEC, tras("^## 13\\. ", "> Una frase suelta."))
  probar("tecnico:introduccion", te, F_TEC, tras("^## 13\\. ", paste0(paste(rep("palabra", 20L), collapse = " "), ":")))
  probar("tecnico:funcion", te, F_TEC, tras("^## 13\\. ", "Una funci\u{f3}n que no existe [10_utils/10_utils.R, no_existe()]."))
  probar("guia:diagrama", gu, F_GUI, function(x) { i <- which(x == "```mermaid")[1]; append(x, "C[Un colegio]", i) })
  probar("tecnico:linea", te, F_TEC, tras("^## 13\\. ", "Un n\u{fa}mero de l\u{ed}nea, L142 [backlog 1]."))
  probar("guia:seccion", gu, F_GUI, q1("^## 8\\. "))
  probar("guia:aprobacion", gu, F_GUI, q1("^> Aprobaci\u{f3}n del equipo: pendiente$"))
  probar("guia:momento", gu, F_GUI, function(x) x[-intersect(grep("^[0-9]+\\. ", x), rango(x, 3L))[1]])
  sin_texto <- function(n) function(x) { r <- rango(x, n); x[-r[-1]] }
  probar("tecnico:vacia", te, F_TEC, sin_texto(13L))
  probar("tecnico:ficha", te, F_TEC, q1("^\\| \\**Insumos"))
  probar("guia:vacia", gu, F_GUI, sin_texto(8L))
  probar("guia:dato", gu, F_GUI, q1("^\\| \\**Qu\u{e9} mide"))
  probar("guia:apartado", gu, F_GUI, s1("^\\*Lo que se eligi\u{f3}\\.\\*", "*Otra cosa.*"))
  probar("guia:decision", gu, F_GUI, s1("D37-9", "D37-8"))
  probar("guia:marca", gu, F_GUI, s1(" *<!-- G-[0-9]{3} -->", ""))
  probar("guia:repetida", gu, F_GUI, function(x) { i <- grep("<!-- G-[0-9]{3} -->", x)[1]; append(x, c("", x[i]), i) })
  probar("guia:archivo", gu, F_GUI, tras("^## 8\\. ", "Lo hace `10_utils.R`. <!-- G-999 -->"))
  probar("guia:juicio", gu, F_GUI, tras("^## 8\\. ", "Un resultado cr\u{ed}tico. <!-- G-999 -->"))
  probar("guia:colegio", gu, F_GUI, tras("^## 8\\. ", "Un colegio. <!-- G-999 -->"))
  probar("guia:grado", gu, F_GUI, function(x) { i <- which(startsWith(x, "|") & seq_along(x) %in% rango(x, 9L))[3]; x[i] <- sub("\\| [^|]+\\|$", "| seguro |", x[i]); x })
  probar("respaldo_guia:fila", rg, F_RGUI, q1("^\\| G-"))
  probar("respaldo_guia:clase", rg, F_RGUI, function(x) { i <- grep("^\\| G-", x)[1]; p <- celdas(x[i]); p[4] <- "otra"; x[i] <- paste0("| ", paste(p, collapse = " | "), " |"); x })
  probar("respaldo_guia:fuente", rg, F_RGUI, function(x) { i <- grep("^\\| G-", x)[1]; p <- celdas(x[i]); p[5] <- "backlog 9999"; x[i] <- paste0("| ", paste(p, collapse = " | "), " |"); x })
  hallazgos <<- character()
  c(paste0("plantados: ", length(res), ", disparan ", sum(grepl(" dispara$", res))), res[!grepl(" dispara$", res)])
}

# ---- Flujo ----

args <- commandArgs(trailingOnly = TRUE)
modo <- if (length(args)) args[1] else ""
out <- switch(modo,
  universo = m_universo(), esqueleto = m_esqueleto(), fichas = m_fichas(), indice = m_indice(),
  tecnico = m_tecnico(), guia = m_guia(), respaldo = m_respaldo(), respaldo_guia = m_respaldo_guia(),
  rutas = m_rutas(args[2]), lotes = m_lotes(), verificacion = m_verificacion(), gobernanza = m_gobernanza(), vacios = m_vacios(),
  manifiesto = m_manifiesto(args[2], args[3], args[4]), resumen = m_resumen(), plantar = m_plantar(),
  falla("modo desconocido: ", modo))
writeLines(enc2utf8(c(out, utils::head(unique(hallazgos), 25L))), con = stdout(), useBytes = TRUE)
if (length(unique(hallazgos)) > 25L) cat("hallazgo: y", length(unique(hallazgos)) - 25L, "m\u{e1}s\n")
