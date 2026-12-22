# =============================================================================
# 50_sonda_g1.R
# -----------------------------------------------------------------------------
# Propósito: mide el universo y verifica la forma y la coherencia de los
#            productos del encargo documentacion_g1_v1 (inventario, libro de
#            decisiones, etapas e hitos y los dos esquemas).
# Insumos:   el repositorio del proyecto en el commit base (primera línea de
#            anexos/50_0_base.txt), los productos de anexos/ y, para los
#            esquemas, las pautas del sistema de documentación.
# Salidas:   salida estándar; `citados` y `fechas` escriben además su tabla
#            en anexos/. Ningún otro modo escribe fuera de tempdir().
# Uso (desde la raíz del repositorio, solo R base):
#   Rscript --no-init-file <anexos>/50_sonda_g1.R <modo> [ruta de una pauta]
#   modos: universo, citados, fechas, inventario, libro, etapas,
#          esquema_tecnico <pauta>, esquema_guia <pauta>,
#          resumen, plantar <pauta técnica> <pauta de guía>
# Códigos:   0 corrió (los hallazgos se leen en la línea de resumen y en las
#            líneas `hallazgo:`); 2 uso o error.
# Autor:     Área de Monitoreo
# Creado:    2026-12-22
# =============================================================================
source(file.path("10_utils", "10_locale.R"))
asegurar_locale_utf8()

# ---- Constantes ----

EXP <- "50_documentacion/encargos/202612/20261222_documentacion_g1_v1"
A <- file.path(EXP, "anexos")
F_BASE <- file.path(A, "50_0_base.txt")
F_INV <- file.path(A, "50_t1_inventario_fuentes.md")
F_LIB <- file.path(A, "50_t2_libro_decisiones.md")
F_CIT <- file.path(A, "50_t2_citados.md")
F_FEC <- file.path(A, "50_t3_fechas.md")
F_ETA <- file.path(A, "50_t3_etapas_hitos.md")
F_TEC <- file.path(A, "50_t4_esquema_tecnico.md")
F_GUI <- file.path(A, "50_t4_esquema_guia.md")

DIR_DEC <- "50_documentacion/activa/decisiones/"
F_BACKLOG <- "50_documentacion/activa/backlog_acumulativo.md"

VIGENCIAS <- "^(vigente|historia|copia de norma|dato|biblioteca|generado)($|[ ,;.(])"
NIVELES <- c("1", "2", "3", "4", "no_fuente")
TIPOS <- c("metodologica", "gobernanza", "arquitectura", "interfaz", "operacion")
ESTADOS <- c("vigente", "enmendada", "superada en parte", "superada")
COL_INV <- c("ruta", "archivos", "nivel", "vigencia", "que_es")
COL_LIB <- c("id", "archivo", "fecha", "sesion", "tipo", "estado", "reemplaza",
             "reemplazada_por", "vigente_en", "toca", "seleccionada")
COL_ETA <- c("#", "Etapa propuesta", "Sesiones", "Fechas", "Criterio de corte",
             "Hitos candidatos y su fuente")
COL_HIT <- c("fecha", "hito", "registro", "sesion")
COL_MOM <- c("#", "Momento", "Qu\u{e9} cambia para el lector", "Fuente")
COL_SEC <- c("#", "Secci\u{f3}n", "Exigida por el tipo", "Predicado", "Medici\u{f3}n", "Activa")
COL_DEC <- c("Orden", "Identificador", "Archivo", "Qu\u{e9} cambia de la cifra", "Entra a la gu\u{ed}a")
MIN_ETAPAS <- 3L
MAX_ETAPAS <- 8L
SI <- "s\u{ed}"
NO <- "no"

P_ID <- "(?<![A-Za-z0-9])(D[0-9]+-[0-9]+|D-[a-z][a-z0-9_]*(-[a-z0-9_]+)*)"
P_FECHA <- "20[0-9]{2}-[0-9]{2}-[0-9]{2}"

# Nivel que la pauta técnica (§2) fija sin margen de juicio: patrón y nivel.
NIVEL_FIJO <- list(
  c("^00_build\\.R$", "1"), c("^renv\\.lock$", "1"),
  c("^30_procesamiento/.*\\.R$", "1"), c("^10_utils/.*\\.R$", "1"),
  c("^50_documentacion/activa/decisiones/", "2"),
  c("^50_documentacion/activa/(ESTADO|backlog_acumulativo)\\.md$", "2"),
  c("^50_documentacion/traspasos/traspaso_cierre_v[0-9]+\\.md$", "2"),
  c("^README\\.md$", "2"),
  c("^50_documentacion/encargos/", "4"),
  c("^50_documentacion/traspasos/archivo/", "4"),
  c("^50_documentacion/activa/(POLITICA_PROYECTO|SETTINGS_Y_PROMPTS_OPERACIONALES)\\.md$", "no_fuente")
)

# Archivos que llevan su propia fila en el inventario.
FILA_PROPIA <- "^([^/]+|50_documentacion/activa/([^/]+|decisiones/[^/]+)|(30_procesamiento|10_utils)/[^/]+\\.R)$"

# Secciones de nivel 2 que lleva cada producto, por el comienzo de su título.
SECCIONES <- list(
  inventario = c("\u{c1}rbol medido", "Inventario", "Fuentes de primer nivel", "Fuera de lo versionado", "Hallazgos"),
  libro = c("Libro", "Cobertura", "Decisiones citadas sin registro que cambian una cifra", "Confirmaci\u{f3}n del equipo", "Hallazgos"),
  etapas = c("Etapas", "Hitos", "Momentos para el lector", "Estado actual y proyecci\u{f3}n", "Hallazgos"),
  esquema = c("1. Identificaci\u{f3}n", "2. Secciones activas", "3. Decisiones metodol\u{f3}gicas seleccionadas", "4. Etapas e hitos candidatos", "5. Aprobaci\u{f3}n del equipo", "Hallazgos")
)

# ---- Lectura ----

falla <- function(...) { cat("error: ", ..., "\n", sep = ""); quit(save = "no", status = 2L) }

leer <- function(ruta) {
  if (!file.exists(ruta)) falla("no existe ", ruta)
  x <- readLines(ruta, encoding = "UTF-8", warn = FALSE)
  bytes <- readBin(ruta, "raw", file.size(ruta))
  n <- sum(bytes == as.raw(10L)) + as.integer(length(bytes) > 0L && bytes[length(bytes)] != as.raw(10L))
  if (length(x) != n) falla("lectura incompleta de ", ruta)
  sub("\r$", "", x)
}

git <- function(...) {
  x <- suppressWarnings(system2("git", c("-c", "core.quotePath=false", ...), stdout = TRUE, stderr = FALSE))
  if (!is.null(attr(x, "status"))) return(character())
  Encoding(x) <- "UTF-8"
  x
}

base_hash <- function() leer(F_BASE)[1]
sesiones <- function() grep("^50_documentacion/traspasos/(archivo/)?traspaso_cierre_v[0-9]+\\.md$", versionados(), value = TRUE)
versionados <- function() git("ls-tree", "-r", "--name-only", base_hash())

ids_de <- function(x) unique(unlist(regmatches(x, gregexpr(P_ID, x, perl = TRUE))))

celdas <- function(linea) {
  t <- sub("\\|[[:space:]]*$", "", sub("^[[:space:]]*\\|", "", linea))
  p <- strsplit(paste0(t, " "), "(?<!\\\\)\\|", perl = TRUE)[[1]]
  trimws(gsub("\\|", "|", gsub("`|\\*\\*", "", p), fixed = TRUE))
}

# La primera tabla de la sección cuyo encabezado de nivel 2 calza con el
# patrón. Devuelve un data.frame de texto con los nombres dados, o NULL si no
# hay tabla o su número de columnas no es el esperado.
tabla <- function(x, seccion, nombres) {
  i <- grep(paste0("^## .*", seccion), x)
  if (!length(i)) return(NULL)
  fin <- c(which(grepl("^## ", x) & seq_along(x) > i[1]) - 1L, length(x))[1]
  j <- which(startsWith(x, "|") & seq_along(x) > i[1] & seq_along(x) <= fin)
  if (length(j) < 2L) return(NULL)
  k <- j[1]
  while (k < fin && startsWith(x[k + 1L], "|")) k <- k + 1L
  if (length(celdas(x[j[1]])) != length(nombres)) return(NULL)
  filas <- lapply(x[seq_len(k)][-seq_len(j[1] + 1L)], celdas)
  if (!length(filas)) return(NULL)
  if (any(lengths(filas) != length(nombres))) return(NULL)
  d <- as.data.frame(do.call(rbind, filas), stringsAsFactors = FALSE)
  names(d) <- nombres
  d
}

hallazgos <- character()
anota <- function(que, cuales) {
  if (length(cuales)) hallazgos <<- c(hallazgos, paste0("hallazgo: ", que, ": ", cuales))
  length(cuales)
}
linea <- function(nombre, v) paste0(nombre, ": ", paste(names(v), unlist(v), collapse = ", "))

# Secciones que faltan en un producto, y su primera línea con <BASE>.
faltan <- function(x, producto) {
  s <- SECCIONES[[producto]]
  n <- s[!vapply(s, function(k) any(startsWith(x, paste0("## ", k))), TRUE)]
  if (!any(grepl(substr(base_hash(), 1, 7), utils::head(x, 6L), fixed = TRUE))) n <- c(n, "la l\u{ed}nea con el commit base")
  anota("secci\u{f3}n que falta", n)
}

# ---- Universo ----

# Identificadores que un archivo de decisiones registra: el primero de cada
# encabezado de nivel 2 o más, el de una línea **ID:**, la primera celda de
# una fila de tabla y el de un párrafo que abre en negrita con «(D..-..)».
ids_registrados <- function() {
  f <- sort(grep(paste0("^", DIR_DEC), versionados(), value = TRUE))
  do.call(rbind, lapply(f, function(r) {
    x <- leer(r)
    enc <- grep("^#{2,6} ", x, value = TRUE)
    a <- unlist(lapply(enc, function(e) ids_de(e)[1]))
    b <- unlist(lapply(grep("\\*\\*ID:\\*\\*", x, value = TRUE), function(e) ids_de(e)[1]))
    c1 <- unlist(lapply(grep("^\\|[[:space:]]*D[0-9]+-[0-9]+[[:space:]]*\\|", x, value = TRUE), function(e) ids_de(e)[1]))
    d <- unlist(lapply(grep("^\\*\\*[^*]*\\(D[0-9]+-[0-9]+\\)\\.\\*\\*", x, value = TRUE), function(e) ids_de(sub("\\*\\* .*$", "", e))[1]))
    ids <- unique(c(a, b, c1, d))
    ids <- ids[!is.na(ids)]
    data.frame(archivo = basename(r), id = if (length(ids)) ids else NA_character_, stringsAsFactors = FALSE)
  }))
}

citados <- function() {
  v <- versionados()
  f <- c(F_BACKLOG, grep("^50_documentacion/traspasos/.*\\.md$", v, value = TRUE))
  sort(unique(unlist(lapply(f, function(r) ids_de(leer(r))))))
}

m_universo <- function() {
  v <- versionados()
  r <- ids_registrados()
  c(
    linea("universo", list(versionados = length(v), registros = length(unique(r$archivo)),
      ids_registrados = sum(!is.na(r$id)), registros_sin_id = sum(is.na(r$id)), ids_citados = length(citados()))),
    paste0("carpetas: ", paste(names(table(sub("/.*$", "/", v[grepl("/", v)]))), table(sub("/.*$", "/", v[grepl("/", v)])), collapse = ", "),
           ", raiz ", sum(!grepl("/", v)))
  )
}

m_citados <- function() {
  r <- ids_registrados()
  ci <- citados()
  a <- r$archivo[match(ci, r$id)]
  x <- c("# Identificadores de decisi\u{f3}n citados en el backlog y en los traspasos", "",
         paste0("Generado por `50_sonda_g1.R citados` en el commit base ", substr(base_hash(), 1, 7), "."), "",
         "| id | registro en decisiones/ |", "|---|---|",
         sprintf("| %s | %s |", ci, ifelse(is.na(a), "sin registro con ese id", a)), "",
         "## Registros sin identificador propio", "", paste0("- ", r$archivo[is.na(r$id)]), "",
         "## Identificadores registrados que ni el backlog ni los traspasos citan", "",
         { n <- setdiff(r$id[!is.na(r$id)], ci); if (length(n)) paste0("- ", n) else "- ninguno" })
  escribir(x, F_CIT)
  linea("citados", list(ids = length(ci), con_ese_id = sum(!is.na(a)), sin_ese_id = sum(is.na(a))))
}

escribir <- function(x, ruta) {
  con <- file(ruta, open = "wb")
  writeLines(enc2utf8(x), con, useBytes = TRUE)
  close(con)
}

# ---- Fechas ----

m_fechas <- function() {
  t <- sesiones()
  n <- as.integer(sub("^.*_v0*([0-9]+)\\.md$", "\\1", t))
  t <- t[order(n)]; n <- sort(n)
  b <- leer(F_BACKLOG)
  primera <- function(x) { m <- regmatches(x, regexpr(P_FECHA, x)); if (length(m)) m[1] else NA_character_ }
  ft <- vapply(t, function(r) { x <- leer(r); primera(sub("^.*?Fecha:", "", grep("Fecha:", x, value = TRUE)[1], perl = TRUE)) }, "")
  fc <- vapply(t, function(r) { x <- git("log", "--follow", "--diff-filter=A", "--format=%ad", "--date=short", base_hash(), "--", r); if (length(x)) x[length(x)] else NA_character_ }, "")
  fb <- vapply(n, function(k) primera(grep(sprintf("^### Sesi\u{f3}n %d([^0-9]|$)", k), b, value = TRUE)[1]), "")
  dif <- ifelse(ft == fc & (is.na(fb) | fb == ft), NO, SI)
  g <- function(x) ifelse(is.na(x), "-", x)
  escribir(c("# Fechas de cierre por sesi\u{f3}n", "",
    paste0("Generado por `50_sonda_g1.R fechas` en el commit base ", substr(base_hash(), 1, 7),
           ". La fecha de una sesi\u{f3}n es la que declara su traspaso; las otras dos la contrastan."), "",
    "| sesion | traspaso | fecha_traspaso | fecha_commit | fecha_backlog | difieren |", "|---|---|---|---|---|---|",
    sprintf("| %d | %s | %s | %s | %s | %s |", n, basename(t), g(ft), g(fc), g(fb), dif)), F_FEC)
  linea("fechas", list(sesiones = length(n), sin_fecha = sum(is.na(ft)), sin_commit = sum(is.na(fc)),
    difieren = sum(dif == SI), difiere_backlog = sum(!is.na(fb) & fb != ft)))
}

fechas <- function() {
  x <- leer(F_FEC)
  d <- lapply(grep("^\\| [0-9]+ \\|", x, value = TRUE), celdas)
  stats::setNames(vapply(d, `[`, "", 3L), vapply(d, `[`, "", 1L))
}

# ---- Inventario ----

m_inventario <- function(ruta = F_INV) {
  x <- leer(ruta)
  d <- tabla(x, "Inventario", COL_INV)
  if (is.null(d)) return("inventario: sin tabla o con otras columnas")
  v <- versionados()
  largo <- nchar(d$ruta)
  dueno <- vapply(v, function(p) {
    ok <- which(d$ruta == p | (endsWith(d$ruta, "/") & startsWith(p, d$ruta)))
    if (length(ok)) ok[which.max(largo[ok])] else NA_integer_
  }, 1L)
  n <- tabulate(dueno[!is.na(dueno)], nbins = nrow(d))
  fijo <- rep(NA_character_, length(v))
  for (r in NIVEL_FIJO) fijo[grepl(r[1], v)] <- r[2]
  mal <- !is.na(dueno) & !is.na(fijo) & d$nivel[dueno] != fijo
  linea("inventario", list(
    versionados = length(v), cubiertos = sum(!is.na(dueno)),
    sin_fila = anota("sin fila", v[is.na(dueno)]),
    ruta_repetida = anota("ruta repetida", d$ruta[duplicated(d$ruta)]),
    fila_sin_archivo = anota("fila sin archivo versionado", d$ruta[n == 0L]),
    conteo_distinto = anota("conteo distinto", sprintf("%s dice %s, son %d", d$ruta, d$archivos, n)[d$archivos != as.character(n)]),
    nivel_invalido = anota("nivel fuera de lista", d$ruta[!d$nivel %in% NIVELES]),
    sin_fila_propia = anota("sin fila propia", v[grepl(FILA_PROPIA, v) & !v %in% d$ruta]),
    vigencia_invalida = anota("vigencia fuera de lista", d$ruta[!grepl(VIGENCIAS, d$vigencia)]),
    nivel_contra_pauta = anota("nivel distinto del que fija la pauta", v[mal]),
    celda_vacia = anota("celda vac\u{ed}a", d$ruta[d$vigencia == "" | d$que_es == ""]),
    secciones_faltantes = faltan(x, "inventario")
  ))
}

# ---- Libro ----

libro <- function(ruta) tabla(leer(ruta), "Libro", COL_LIB)

m_libro <- function(ruta = F_LIB) {
  x <- leer(ruta)
  d <- libro(ruta)
  if (is.null(d)) return("libro: sin tabla o con otras columnas")
  r <- ids_registrados()
  reg <- r[!is.na(r$id), ]
  clave <- paste(d$id, d$archivo)
  sin_id <- r$archivo[is.na(r$id)]
  propios <- paste(reg$id, reg$archivo)
  # Reciprocidad: si A dice que reemplaza a B, y B está en el libro, B nombra a A.
  par <- function(de, a) unlist(lapply(seq_len(nrow(d)), function(i) {
    o <- intersect(ids_de(d[[de]][i]), d$id)
    o[!vapply(o, function(k) d$id[i] %in% ids_de(paste(d[[a]][d$id == k], collapse = " ")), TRUE)] |>
      (\(k) if (length(k)) paste(d$id[i], de, k) else character())()
  }))
  sin_reciproca <- c(par("reemplaza", "reemplazada_por"), par("reemplazada_por", "reemplaza"))
  ci <- citados()
  uno <- function(p) { l <- grep(p, x, value = TRUE); if (length(l)) l[1] else "" }
  eq <- gsub("`", "", uno("^- Equivalencias:"), fixed = TRUE)
  partes <- regmatches(eq, gregexpr("(D[0-9]+-[0-9]+|D-[a-z0-9_-]+) = (D[0-9]+-[0-9]+|D-[a-z0-9_-]+|sin_id:[a-z0-9_]+)", eq, perl = TRUE))[[1]]
  equiv <- if (length(partes)) sub(" = .*$", "", partes)[sub("^.* = ", "", partes) %in% d$id] else character()
  con <- ci %in% c(d$id, equiv)
  num <- function(l, p) { m <- regmatches(l, regexec(p, l))[[1]]; if (length(m) == 2L) m[2] else "" }
  l1 <- uno("^- Identificadores citados en el backlog y en los traspasos:")
  l2 <- uno("^- Con registro:")
  decl <- sort(ids_de(sub("^.*Citados sin registro:", "", l2)))
  cobertura <- num(l1, "traspasos: *([0-9]+)") == as.character(length(ci)) &&
    num(l2, "Con registro: *([0-9]+)") == as.character(sum(con)) && identical(decl, sort(ci[!con]))
  linea("libro", list(
    filas = nrow(d),
    ids_repetidos = anota("id repetido", d$id[duplicated(d$id)]),
    ids_sin_fila = anota("id registrado sin fila", propios[!propios %in% clave]),
    registros_sin_fila = anota("registro sin fila", sin_id[!sin_id %in% d$archivo]),
    filas_sin_registro = anota("fila que ning\u{fa}n registro sostiene", clave[!clave %in% propios & !d$archivo %in% sin_id]),
    fuera_de_lista = anota("tipo, estado, selecci\u{f3}n, fecha o sesi\u{f3}n fuera de forma",
      d$id[!d$tipo %in% TIPOS | !d$estado %in% ESTADOS | !d$seleccionada %in% c(SI, NO) |
             !grepl(paste0("^", P_FECHA, "$"), d$fecha) | !grepl("^([0-9]+|no registrada)$", d$sesion)]),
    fecha_sin_registro = anota("fecha que el registro no trae, o sesi\u{f3}n que no existe",
      d$id[!vapply(seq_len(nrow(d)), function(i) {
        f <- paste0(DIR_DEC, d$archivo[i])
        n <- suppressWarnings(as.integer(d$sesion[i]))
        f %in% versionados() && (grepl(gsub("-", "", d$fecha[i]), f, fixed = TRUE) || any(grepl(d$fecha[i], leer(f), fixed = TRUE))) &&
          (is.na(n) || (n >= 1L && n <= length(sesiones())))
      }, TRUE)]),
    celda_vacia = anota("celda vac\u{ed}a", d$id[rowSums(d == "") > 0L]),
    estado_sin_reemplazo = anota("estado distinto de vigente sin reemplazada_por, o al rev\u{e9}s",
      d$id[(d$estado == "vigente") != (d$reemplazada_por == "ninguno")]),
    sin_reciproca = anota("relaci\u{f3}n sin su rec\u{ed}proca", sin_reciproca),
    seleccion_invalida = anota("seleccionada sin ser metodol\u{f3}gica, o superada", d$id[d$seleccionada == SI & (d$tipo != "metodologica" | d$estado == "superada")]),
    fuera_sin_razon = {
      l <- uno("^- Metodol\u{f3}gicas no seleccionadas:")
      anota("metodol\u{f3}gica no seleccionada sin raz\u{f3}n escrita", { q <- d$id[d$tipo == "metodologica" & d$seleccionada == NO]; q[!q %in% c(ids_de(l), unlist(regmatches(l, gregexpr("sin_id:[a-z0-9_]+", l))))] })
    },
    cobertura = if (cobertura) "igual" else { anota("cobertura", sprintf("medido: citados %d, con registro %d, sin registro %s", length(ci), sum(con), paste(ci[!con], collapse = ", "))); "distinta" },
    confirmacion = if (any(grepl("^- Estado: pendiente", x))) "pendiente" else "otra",
    secciones_faltantes = faltan(x, "libro")
  ))
}

# ---- Etapas, hitos y momentos ----

fuente_valida <- function(f, total) {
  n <- as.integer(unlist(regmatches(f, gregexpr("(?<=backlog )[0-9]+", f, perl = TRUE))))
  (length(n) || length(ids_de(f))) && all(n >= 1L & n <= total)
}

m_etapas <- function(ruta = F_ETA) {
  x <- leer(ruta)
  e <- tabla(x, "Etapas", COL_ETA); h <- tabla(x, "Hitos", COL_HIT); m <- tabla(x, "Momentos", COL_MOM)
  if (is.null(e) || is.null(h) || is.null(m)) return("etapas: falta una de las tres tablas o tiene otras columnas")
  fe <- fechas()
  r <- lapply(regmatches(e$Sesiones, gregexpr("[0-9]+", e$Sesiones)), as.integer)
  ini <- vapply(r, function(k) if (length(k)) k[1] else NA_integer_, 1L)
  fin <- vapply(r, function(k) if (length(k)) k[length(k)] else NA_integer_, 1L)
  continuas <- !anyNA(ini) && ini[1] == 1L && fin[length(fin)] == length(fe) &&
    all(fin >= ini) && all(ini[-1] == fin[-length(fin)] + 1L)
  esperada <- ifelse(ini == fin, fe[as.character(ini)], paste(fe[as.character(ini)], "a", fe[as.character(fin)]))
  mal_f <- is.na(esperada) | e$Fechas != esperada
  v <- versionados()
  total <- sum(grepl("^[0-9]+\\. ", leer(F_BACKLOG)))
  hito_ok <- vapply(seq_len(nrow(h)), function(i) {
    g <- h$registro[i]
    if (!grepl(paste0("^", P_FECHA, "$"), h$fecha[i])) return(FALSE)
    if (grepl("^commit [0-9a-f]{7,40}$", g))
      return(identical(git("log", "-1", "--format=%ad", "--date=short", sub("^commit ", "", g)), h$fecha[i]))
    if (!g %in% v) return(FALSE)
    any(grepl(h$fecha[i], leer(g), fixed = TRUE)) || grepl(gsub("-", "", h$fecha[i]), g, fixed = TRUE)
  }, TRUE)
  linea("etapas", list(
    etapas = if (nrow(e) >= MIN_ETAPAS && nrow(e) <= MAX_ETAPAS) "en_rango" else "fuera_de_rango",
    sesiones = if (continuas) "continuas" else "con_huecos",
    fechas_distintas = anota("fechas de la etapa distintas de 50_t3_fechas.md", paste(e[["Etapa propuesta"]], "esperado", esperada)[mal_f]),
    celda_vacia = anota("celda vac\u{ed}a", c(e[[2]][rowSums(e == "") > 0L], h$hito[rowSums(h == "") > 0L], m$Momento[rowSums(m == "") > 0L])),
    hitos_sin_registro = anota("hito cuya fecha no est\u{e1} en su registro", h$hito[!hito_ok]),
    momentos_sin_fuente = anota("momento sin fuente v\u{e1}lida", m$Momento[!vapply(m$Fuente, fuente_valida, TRUE, total = total)]),
    secciones_faltantes = faltan(x, "etapas")
  ))
}

# ---- Esquemas ----

secciones_pauta <- function(pauta) {
  x <- leer(pauta)
  i <- grep("^## 4\\. Secciones exigidas", x)[1]; f <- grep("^## 5\\.", x)[1]
  j <- grep("^\\|", x); j <- j[j > i & j < f]
  col <- celdas(x[j[1]])
  d <- do.call(rbind, lapply(x[j[-(1:2)]], celdas))
  data.frame(n = d[, 1], nombre = d[, which(col == "Secci\u{f3}n")], aplica = d[, which(col == "Aplica")], stringsAsFactors = FALSE)
}

igual_tabla <- function(a, b) !is.null(a) && !is.null(b) && nrow(a) == nrow(b) && all(unlist(a) == unlist(b))

m_esquema <- function(ruta, pauta, guia, lib = F_LIB, eta = F_ETA, tec = F_TEC) {
  x <- leer(ruta)
  s <- tabla(x, "Secciones activas", COL_SEC)
  d <- tabla(x, "Decisiones metodol", COL_DEC)
  if (is.null(s) || is.null(d)) return("esquema: falta la tabla de secciones o la de decisiones, o tiene otras columnas")
  p <- secciones_pauta(pauta)
  l <- libro(lib)
  sel <- l$id[l$seleccionada == SI]
  if (guia) { t <- tabla(leer(tec), "Decisiones metodol", COL_DEC); sel <- t$Identificador[t[[5]] == SI] }
  y <- leer(eta)
  linea(if (guia) "esquema_guia" else "esquema_tecnico", list(
    secciones = nrow(s),
    distintas_de_la_pauta = if (nrow(s) == nrow(p)) anota("n\u{fa}mero, nombre o predicado distinto de la pauta", s[[2]][s[[1]] != p$n | s[[2]] != p$nombre | s[[4]] != p$aplica]) else "otro_largo",
    sin_medicion = anota("secci\u{f3}n sin medici\u{f3}n del predicado", s[[2]][nchar(s[[5]]) < 3L]),
    activa_invalida = anota("activa fuera de lista, o siempre y no activa", s[[2]][!s[[6]] %in% c(SI, "no aplica") | (s[[4]] == "Siempre" & s[[6]] != SI)]),
    no_exigida = anota("el tipo exige todas las secciones", s[[2]][s[[3]] != SI]),
    decisiones = if (setequal(d$Identificador, sel) && !anyDuplicated(d$Identificador)) "iguales" else { anota("decisiones", sprintf("faltan %s; sobran %s", paste(setdiff(sel, d$Identificador), collapse = " "), paste(setdiff(d$Identificador, sel), collapse = " "))); "distintas" },
    entra_invalida = anota("Entra a la gu\u{ed}a fuera de lista", d$Identificador[!d[[5]] %in% c(SI, NO)]),
    linea_de_tiempo = if (guia) { if (igual_tabla(tabla(x, "Etapas", COL_MOM), tabla(y, "Momentos", COL_MOM))) "igual_a_t3" else "distinta" }
      else { if (igual_tabla(tabla(x, "Etapas", COL_ETA), tabla(y, "Etapas", COL_ETA))) "igual_a_t3" else "distinta" },
    aprobacion = if (any(grepl("^- Estado: pendiente$", x))) "pendiente" else "otra",
    secciones_faltantes = faltan(x, "esquema")
  ))
}

m_resumen <- function() {
  l <- libro(F_LIB); y <- leer(F_ETA)
  t <- function(x) paste(names(table(x)), table(x), collapse = ", ")
  s <- function(f) { d <- tabla(leer(f), "Secciones activas", COL_SEC); sprintf("%d activas de %d", sum(d[[6]] == SI), nrow(d)) }
  c(paste0("libro: ", nrow(l), " filas; tipo ", t(l$tipo), "; estado ", t(l$estado), "; seleccionadas ", sum(l$seleccionada == SI)),
    paste0("tiempo: ", nrow(tabla(y, "Etapas", COL_ETA)), " etapas, ", nrow(tabla(y, "Hitos", COL_HIT)), " hitos, ", nrow(tabla(y, "Momentos", COL_MOM)), " momentos"),
    paste0("esquemas: t\u{e9}cnico ", s(F_TEC), "; gu\u{ed}a ", s(F_GUI)))
}

# ---- Control positivo ----

# Copia cada producto a tempdir() con un defecto y comprueba que la línea de
# resumen cambia; el gemelo, una copia sin defecto, tiene que dar la misma
# línea que el producto.
m_plantar <- function(pt, pg) {
  res <- character()
  probar <- function(nombre, f, ruta, cambio) {
    x <- leer(ruta); y <- cambio(x)
    c0 <- tempfile(); c1 <- tempfile()
    escribir(x, c0); escribir(y, c1)
    a <- f(ruta); g <- f(c0); b <- tryCatch(f(c1), error = function(e) "error")
    res <<- c(res, paste0(nombre, " ", if (identical(x, y)) "sin_cambio" else if (identical(a, g) && !identical(a, b)) "dispara" else "no_dispara"))
  }
  fila <- function(x, sec, k = 1L) { i <- grep(paste0("^## .*", sec), x)[1]; j <- which(startsWith(x, "|") & seq_along(x) > i); j[2L + k] }
  quitar <- function(sec) function(x) x[-fila(x, sec)]
  celda <- function(sec, col, valor, k = 1L) function(x) {
    i <- fila(x, sec, k); p <- strsplit(sub("\\|[[:space:]]*$", "", sub("^\\|", "", x[i])), "(?<!\\\\)\\|", perl = TRUE)[[1]]
    p[col] <- paste0(" ", valor, " "); x[i] <- paste0("|", paste(p, collapse = "|"), "|"); x
  }
  sub1 <- function(p, r) function(x) { i <- grep(p, x)[1]; x[i] <- sub(p, r, x[i]); x }
  et <- function(r) m_esquema(r, pt, FALSE); eg <- function(r) m_esquema(r, pg, TRUE)
  probar("inventario:fila", m_inventario, F_INV, quitar("Inventario"))
  probar("inventario:conteo", m_inventario, F_INV, celda("Inventario", 2L, "999"))
  probar("inventario:nivel", m_inventario, F_INV, celda("Inventario", 3L, "9"))
  probar("inventario:contra_pauta", m_inventario, F_INV, function(x) { i <- grep("^\\| *`?README\\.md`? *\\|", x)[1]; x[i] <- sub("\\| *2 *\\|", "| 4 |", x[i]); x })
  probar("inventario:vigencia", m_inventario, F_INV, celda("Inventario", 4L, "otra"))
  probar("inventario:repetida", m_inventario, F_INV, function(x) { i <- fila(x, "Inventario"); append(x, x[i], i) })
  probar("inventario:propia", m_inventario, F_INV, celda("Inventario", 1L, "no_existe/"))
  probar("inventario:seccion", m_inventario, F_INV, sub1("^## Hallazgos", "## Otro"))
  probar("libro:fecha", m_libro, F_LIB, celda("Libro", 3L, "2099-12-31"))
  probar("libro:repetido", m_libro, F_LIB, function(x) { i <- fila(x, "Libro"); append(x, x[i], i) })
  probar("libro:vacia", m_libro, F_LIB, celda("Libro", 10L, ""))
  probar("libro:seleccion", m_libro, F_LIB, function(x) { d <- libro(F_LIB); celda("Libro", 11L, SI, which(d$tipo != "metodologica")[1])(x) })
  probar("libro:sin_razon", m_libro, F_LIB, function(x) { d <- libro(F_LIB); celda("Libro", 11L, NO, which(d$seleccionada == SI)[1])(x) })
  probar("libro:confirmacion", m_libro, F_LIB, sub1("^- Estado: pendiente", "- Estado: confirmado"))
  probar("libro:fila", m_libro, F_LIB, quitar("Libro"))
  probar("libro:tipo", m_libro, F_LIB, celda("Libro", 5L, "otro"))
  probar("libro:estado", m_libro, F_LIB, function(x) { d <- libro(F_LIB); k <- which(d$estado == "vigente")[1]; celda("Libro", 6L, "superada", k)(x) })
  probar("libro:reciproca", m_libro, F_LIB, function(x) { d <- libro(F_LIB); k <- which(d$estado == "vigente")[1]; o <- d$id[d$id != d$id[k]][1]; celda("Libro", 7L, o, k)(x) })
  probar("libro:cobertura", m_libro, F_LIB, sub1("^- Con registro: *[0-9]+", "- Con registro: 0"))
  probar("etapas:sesiones", m_etapas, F_ETA, quitar("Etapas"))
  probar("etapas:fechas", m_etapas, F_ETA, celda("Etapas", 4L, "2020-01-01 a 2020-01-02"))
  probar("etapas:hito", m_etapas, F_ETA, celda("Hitos", 1L, "2020-01-01"))
  probar("etapas:momento", m_etapas, F_ETA, celda("Momentos", 4L, "sin fuente"))
  probar("tecnico:medicion", et, F_TEC, celda("Secciones activas", 5L, "-"))
  probar("tecnico:activa", et, F_TEC, celda("Secciones activas", 6L, "no aplica"))
  probar("tecnico:exigida", et, F_TEC, celda("Secciones activas", 3L, "no"))
  probar("tecnico:entra", et, F_TEC, celda("Decisiones metodol", 5L, "tal vez"))
  probar("guia:predicado", eg, F_GUI, celda("Secciones activas", 4L, "otro"))
  probar("guia:aprobacion", eg, F_GUI, sub1("^- Estado: pendiente$", "- Estado: aprobado"))
  probar("tecnico:seccion", et, F_TEC, quitar("Secciones activas"))
  probar("tecnico:predicado", et, F_TEC, celda("Secciones activas", 4L, "otro"))
  probar("tecnico:decision", et, F_TEC, quitar("Decisiones metodol"))
  probar("tecnico:etapa", et, F_TEC, celda("Etapas", 2L, "otra"))
  probar("tecnico:aprobacion", et, F_TEC, sub1("^- Estado: pendiente$", "- Estado: aprobado"))
  probar("guia:seccion", eg, F_GUI, quitar("Secciones activas"))
  probar("guia:decision", eg, F_GUI, quitar("Decisiones metodol"))
  probar("guia:momento", eg, F_GUI, celda("Etapas", 2L, "otro"))
  hallazgos <<- character()
  si <- sum(grepl(" dispara$", res))
  c(paste0("plantados: ", length(res), ", disparan ", si), res[!grepl(" dispara$", res)])
}

# ---- Flujo ----

args <- commandArgs(trailingOnly = TRUE)
modo <- if (length(args)) args[1] else ""
out <- switch(modo,
  universo = m_universo(), citados = m_citados(), fechas = m_fechas(),
  inventario = m_inventario(), libro = m_libro(), etapas = m_etapas(),
  esquema_tecnico = m_esquema(F_TEC, args[2], FALSE),
  esquema_guia = m_esquema(F_GUI, args[2], TRUE),
  resumen = m_resumen(), plantar = m_plantar(args[2], args[3]),
  falla("modo desconocido: ", modo))
writeLines(enc2utf8(c(out, hallazgos)), con = stdout(), useBytes = TRUE)
