# =============================================================================
# 10_leer_canonico.R
# -----------------------------------------------------------------------------
# Propósito: Leer las bases públicas de `_canonico` desde cualquier proyecto,
#            sin rutas fijas y nombrando siempre las columnas.
# Contrato : la fuente vive en herramientas_dev/compartido/datos/ y se copia
#            IDÉNTICA a 10_utils/ de cada proyecto. Nunca se edita por proyecto.
# Diseño   : DB-3, DB-4 y DB-5 de 50_diseno_productos_hermanos_datos_canonicos.md
#
# Funciones:
#   ruta_canonico()                             carpeta `_canonico`
#   catalogo_canonico()                         tabla de lo que hay
#   ruta_parquet_canonico(conjunto, anio)       ruta validada, para consultas SQL
#   leer_canonico(conjunto, anio, columnas)     data.frame con esas columnas
#   reparar_codificacion(x)                     «PeÃ±a» vuelve a ser «Peña»
#
# Una base con un archivo por mes, como asistencia_mensual, pide además el mes:
# leer_canonico("asistencia_mensual", 2025, columnas, periodo = "03").
#
# Todo llega como texto, tal como lo publica la fuente: la coma decimal, el
# espacio de «sin situación final» y el punto de «sin edad» se conservan. Un
# campo vacío del original llega como NA. Cada proyecto convierte lo que usa.
# La única excepción son los nombres que la fuente publica con la ñ y las tildes
# rotas: leer_canonico() los devuelve bien escritos, y el archivo no cambia. Con
# reparar = FALSE llegan como se publicaron.
#
# Este archivo no escribe nada. Solo define funciones: no tiene efectos al
# cargarse.
# =============================================================================

# Una variable de entorno, solo si trae contenido.
.valor_env_canonico <- function(nombre) {
  valor <- trimws(Sys.getenv(nombre, unset = ""))
  if (nzchar(valor)) valor else NULL
}

#' Carpeta `_canonico` de esta estación
#'
#' Precedencia: CANONICO_DATA_ROOT y luego WORKSPACE_DATA_ROOT/_canonico. El
#' mensaje de error no incluye la ruta, porque un error puede terminar en un log.
ruta_canonico <- function() {
  propia <- .valor_env_canonico("CANONICO_DATA_ROOT")
  global <- .valor_env_canonico("WORKSPACE_DATA_ROOT")
  ruta <- if (!is.null(propia)) propia else if (!is.null(global)) file.path(global, "_canonico")
  if (is.null(ruta) || !dir.exists(ruta)) {
    stop(
      "No se encontró la carpeta _canonico en esta estación.\n",
      "Se buscó, en orden:\n",
      "  1. CANONICO_DATA_ROOT\n",
      "  2. WORKSPACE_DATA_ROOT/_canonico\n",
      "Acción: declara una de las dos variables en .Renviron y reinicia R.",
      call. = FALSE
    )
  }
  normalizePath(ruta, winslash = "/")
}

#' Lee un catálogo (separado por punto y coma) con todo como texto
leer_archivo_catalogo <- function(ruta) {
  if (!file.exists(ruta)) stop("No existe el catálogo: ", basename(ruta), call. = FALSE)
  utils::read.table(ruta, sep = ";", header = TRUE, quote = "", comment.char = "",
                    colClasses = "character", na.strings = character(0),
                    encoding = "UTF-8", check.names = FALSE)
}

#' Bases disponibles en `_canonico`
catalogo_canonico <- function() {
  x <- leer_archivo_catalogo(file.path(ruta_canonico(), "catalogo.csv"))
  x[x$estado == "admitido", , drop = FALSE]
}

# Fila única de un conjunto, un año y, si lo hay, un mes; o un error que dice qué hay.
.fila_canonico <- function(conjunto, anio, periodo = NULL) {
  if (length(conjunto) != 1L || length(anio) != 1L) {
    stop("Pide un conjunto y un año por llamada.", call. = FALSE)
  }
  catalogo <- catalogo_canonico()
  fila <- catalogo[catalogo$conjunto == conjunto & catalogo$anio == as.character(anio), , drop = FALSE]
  if (!is.null(periodo)) {
    if (length(periodo) != 1L) stop("Pide un solo mes por llamada.", call. = FALSE)
    if (grepl("^[0-9]{1,2}$", periodo)) periodo <- sprintf("%02d", as.integer(periodo))
    meses <- fila$periodo
    fila <- fila[fila$periodo == periodo, , drop = FALSE]
    if (nrow(fila) == 0L && length(meses) > 0L) {
      stop("No está en _canonico: ", conjunto, " ", anio, ", periodo ", periodo, ".\n",
           "Disponibles: ", paste(sort(meses), collapse = ", "), call. = FALSE)
    }
  }
  if (is.null(periodo) && any(fila$periodo != "anual")) {
    stop(conjunto, " tiene un archivo por mes: indica periodo = \"", sort(fila$periodo)[1], "\", por ejemplo.\n",
         "Meses de ", anio, ": ", paste(sort(fila$periodo), collapse = ", "), call. = FALSE)
  }
  if (nrow(fila) != 1L) {
    anios <- catalogo$anio[catalogo$conjunto == conjunto]
    stop(
      "No está en _canonico: ", conjunto, " ", anio, ".\n",
      if (length(anios) > 0L) paste0("Años disponibles: ", paste(sort(unique(anios)), collapse = ", "))
      else paste0("Conjuntos disponibles: ", paste(unique(catalogo$conjunto), collapse = ", ")),
      call. = FALSE
    )
  }
  fila
}

#' Ruta de un parquet que el catálogo nombra, para usarla en una consulta SQL
ruta_parquet_canonico <- function(conjunto, anio, periodo = NULL) {
  fila <- .fila_canonico(conjunto, anio, periodo)
  ruta <- file.path(ruta_canonico(), fila$carpeta, "parquet", fila$parquet)
  if (!file.exists(ruta)) {
    stop("El catálogo nombra ", conjunto, " ", anio, ", pero su parquet no está en esta estación. ",
         "Revisa la sincronización de OneDrive.", call. = FALSE)
  }
  ruta
}

#' Arregla un texto guardado dos veces con codificaciones distintas
#'
#' Va letra por letra, y solo cambia la que, leída de nuevo como utf-8, es válida: lo
#' demás queda igual. Es la regla R2 de los nombres de slep_seguimiento_trayectorias, que
#' además reconoce las mayúsculas con tilde y los signos que pasaron por la codificación
#' de Windows, y los nombres que mezclan letras rotas con otras sanas.
reparar_codificacion <- function(x) {
  roto <- "([\u00c2\u00c3]|\u00e2\u20ac)[^ -~]"
  textos <- unique(grep(roto, x, value = TRUE, perl = TRUE))
  arreglados <- textos
  letras <- gregexpr(roto, textos, perl = TRUE)
  regmatches(arreglados, letras) <- lapply(regmatches(textos, letras), .leer_de_nuevo)
  cual <- match(x, textos)
  x[!is.na(cual)] <- arreglados[cual[!is.na(cual)]]
  x
}

# Un texto en otra codificación, o NA si no cabe en ella. En Windows, iconv() no rechaza
# lo que no cabe: pone algo parecido («–» queda en «-», y «▒» en «¦»). Por eso solo vale
# lo que, de vuelta, da el mismo texto.
.convertir_exacto <- function(x, destino) {
  convertido <- iconv(enc2utf8(x), from = "UTF-8", to = destino)
  de_vuelta <- iconv(convertido, from = destino, to = "UTF-8")
  convertido[is.na(de_vuelta) | de_vuelta != enc2utf8(x)] <- NA_character_
  convertido
}

# Cada texto, leído de nuevo como utf-8 si así es válido; si no, queda igual.
.leer_de_nuevo <- function(x) {
  for (origen in c("CP1252", "latin1")) {
    leido <- .convertir_exacto(x, origen)
    Encoding(leido) <- "UTF-8"
    valido <- !is.na(leido) & validUTF8(leido)
    x[valido] <- leido[valido]
  }
  x
}

#' Lee columnas de una base canónica
#'
#' @param conjunto Nombre del conjunto, por ejemplo "rendimiento_estudiante".
#' @param anio Un año.
#' @param columnas Nombres de las columnas, sin distinguir mayúsculas. Es
#'   obligatorio: estas bases traen datos de personas y cada proyecto declara
#'   en su código cuáles usa.
#' @param periodo El mes, de "01" a "12", en las bases con un archivo por mes.
#' @param reparar Si es TRUE, los nombres que la fuente publica con la ñ y las
#'   tildes rotas llegan bien escritos.
#' @return data.frame con esas columnas, en ese orden, todas de texto.
leer_canonico <- function(conjunto, anio, columnas, periodo = NULL, reparar = TRUE) {
  if (missing(columnas) || length(columnas) == 0L || anyNA(columnas) || any(!nzchar(columnas))) {
    stop("Indica las columnas que necesitas: leer_canonico(conjunto, anio, columnas = c(...)).",
         call. = FALSE)
  }
  ruta <- ruta_parquet_canonico(conjunto, anio, periodo)
  con <- DBI::dbConnect(suppressMessages(duckdb::duckdb()))
  on.exit(DBI::dbDisconnect(con, shutdown = TRUE), add = TRUE)
  origen <- sprintf("read_parquet(%s)", DBI::dbQuoteString(con, ruta))
  existentes <- DBI::dbGetQuery(con, paste("DESCRIBE SELECT * FROM", origen))$column_name
  columnas <- tolower(columnas)
  faltan <- setdiff(columnas, existentes)
  fuera <- strsplit(.fila_canonico(conjunto, anio, periodo)$fuera_del_parquet, " ", fixed = TRUE)[[1]]
  reservadas <- intersect(faltan, fuera)
  if (length(reservadas) > 0L) {
    stop("Queda solo en el original, por ser un dato reservado: ",
         paste(reservadas, collapse = ", "), ".", call. = FALSE)
  }
  if (length(faltan) > 0L) {
    stop(conjunto, " ", anio, " no trae: ", paste(faltan, collapse = ", "),
         ". Las columnas cambian según el año.", call. = FALSE)
  }
  elegidas <- vapply(unique(columnas), function(x) as.character(DBI::dbQuoteIdentifier(con, x)), character(1))
  datos <- DBI::dbGetQuery(con, sprintf("SELECT %s FROM %s", paste(elegidas, collapse = ", "), origen))
  if (reparar) datos[] <- lapply(datos, reparar_codificacion)
  datos
}
