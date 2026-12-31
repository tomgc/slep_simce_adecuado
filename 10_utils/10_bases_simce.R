# 10_bases_simce.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Dónde están las bases Simce por establecimiento de la Agencia y cómo se leen.
#
# Las de 2014 en adelante viven en 20_insumos/simce/{2m,4b}/. Las 19 de 1998 a
# 2013 no se copian al repositorio (D40-1): se leen de la carpeta de datos de
# slep_ficha_establecimiento, y cada una se comprueba con su md5. Es provisorio:
# cuando estén en _canonico, el espacio común de bases, se leen de ahí, y el
# único cambio es carpeta_bases_historicas().
#
# Funciones:
#   - carpeta_bases_historicas()   dónde están las de 1998 a 2013.
#   - bases_historicas_simce(anios) las de esos años, comprobadas: una fila por
#     base, con ruta, archivo, nivel y anio.
#   - leer_base_simce(ruta)        una base como texto, con los nombres de
#     columna en minúsculas.
#   - texto_simce(x), numero_simce(x)  un valor como texto limpio o como número.
#
# Las usan los pasos 31 (estándares de aprendizaje de 2013) y 35 (puntajes), y
# la batería del motor. Solo define funciones: no tiene efectos al cargarse.
# ----------------------------------------------------------------------------

# Las bases de 1998 a 2013, con el nombre que les puso la Agencia y el md5 del
# archivo de texto que publica. Se usa el texto y no la planilla: en las dos de
# 2013, la planilla perdió el punto decimal de los estándares.
MD5_BASES_HISTORICAS <- c(
  "simce2m1998_rbd_final.txt" = "49bf5b570550da3b4612674fa7f797be",
  "simce4b1999_rbd_publica_final.csv" = "76fa277d7258d69e2a32268d0c2fcb91",
  "simce2m2001_rbd_publica_final.csv" = "8eedeee465ebf6529576c9559532f78a",
  "simce4b2002_rbd_publica_final.csv" = "7f812623fceee3f896855ba0cb4bf1c4",
  "simce2m2003_rbd_publica_final.csv" = "3f3b401a97b8424cc20df0c6cc208ac8",
  "simce4b2005_rbd_publica_final.csv" = "0283ed4205a5b4f0237364eacf81d534",
  "simce2m2006_rbd_publica_final.csv" = "e65445d8605105d300f395997443dac0",
  "simce4b2006_rbd_publica_final.csv" = "8005fc9b84d71e81d3e96c19eb25342d",
  "simce4b2007_rbd_publica_final.csv" = "928c61cedb6085b7c52d6720c97718de",
  "simce2m2008_rbd_publica_final.csv" = "f2884d54941141bacc4ea2beca65076d",
  "simce4b2008_rbd_publica_final.csv" = "76ee5708cbe4c10d84e0ae2e1afd8007",
  "simce4b2009_rbd_publica_final.csv" = "62cd75c7ba01b2d42bec9b6ac81260df",
  "simce2m2010_rbd_publica_final.csv" = "bdf83bebd023f51c20fdee15640dc302",
  "simce4b2010_rbd_publica_final.csv" = "6449c20563b7b975fd9e4b9af8efa7d0",
  "simce4b2011_rbd_publica_final.csv" = "336c8fbcad7eb3b238d0b5b3d5138d00",
  "simce2m2012_rbd_publica_final.csv" = "9d1e259daa6e5feb766bbf17b06a4750",
  "simce4b2012_rbd_publica_final.csv" = "525251c7e5d71f19c37789ed27726349",
  "simce2m2013_rbd_publica_final.csv" = "49ca101a1c433b45d16d521738c96fc7",
  "simce4b2013_rbd_publica_final.csv" = "e320f94bb3da6d5f26ef2d1a55b1e4e6"
)
PATRON_BASE_HISTORICA <- "^simce(2m|4b)([0-9]{4})_rbd[a-z_]*[.](csv|txt)$"

carpeta_bases_historicas <- function() {
  propia <- trimws(Sys.getenv("SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT"))
  comun  <- trimws(Sys.getenv("WORKSPACE_DATA_ROOT"))
  raiz <- if (nzchar(propia)) propia else if (nzchar(comun)) file.path(comun, "slep_ficha_establecimiento") else ""
  carpeta <- file.path(raiz, "20_insumos", "publico", "simce")
  # El mensaje no dice la ruta: un error puede terminar en un log.
  if (!nzchar(raiz) || !dir.exists(carpeta)) {
    stop("No se encontraron las bases Simce de 1998 a 2013 en esta estación (D40-1).\n",
         "Se buscó 20_insumos/publico/simce, en orden, dentro de:\n",
         "  1. SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT\n",
         "  2. WORKSPACE_DATA_ROOT/slep_ficha_establecimiento\n",
         "Acción: declara una de las dos variables en ~/.Renviron, revisa que OneDrive terminó de ",
         "sincronizar y reinicia R.", call. = FALSE)
  }
  carpeta
}

#' Bases de 1998 a 2013, comprobadas con su md5
#'
#' @param anios Años pedidos; por omisión, todos.
#' @param carpeta,md5 Solo los cambian las pruebas.
#' @return data.frame con ruta, archivo, nivel y anio, una fila por base, en el
#'   orden de `md5`. Se detiene, nombrando el archivo, si una base falta, está
#'   dos veces o no es la que se midió.
bases_historicas_simce <- function(anios = NULL, carpeta = carpeta_bases_historicas(),
                                   md5 = MD5_BASES_HISTORICAS) {
  partes <- regmatches(names(md5), regexec(PATRON_BASE_HISTORICA, names(md5)))
  d <- data.frame(archivo = names(md5),
                  nivel = vapply(partes, `[`, "", 2L),
                  anio  = as.integer(vapply(partes, `[`, "", 3L)))
  if (!is.null(anios)) {
    sin_base <- setdiff(anios, d$anio)
    if (length(sin_base) > 0L) {
      stop("No hay bases Simce anteriores a 2014 para: ", paste(sin_base, collapse = ", "), call. = FALSE)
    }
    d <- d[d$anio %in% anios, ]
  }
  rutas <- list.files(carpeta, pattern = PATRON_BASE_HISTORICA, recursive = TRUE, full.names = TRUE)
  veces <- vapply(d$archivo, function(a) sum(basename(rutas) == a), integer(1))
  if (any(veces != 1L)) {
    stop("Bases Simce que no están una sola vez en la carpeta de datos: ",
         paste(sprintf("%s (%d)", d$archivo[veces != 1L], veces[veces != 1L]), collapse = ", "), call. = FALSE)
  }
  d$ruta <- rutas[match(d$archivo, basename(rutas))]
  distintas <- unname(tools::md5sum(d$ruta)) != unname(md5[d$archivo])
  if (anyNA(distintas) || any(distintas)) {
    stop("Bases Simce que no son las que se midieron (md5 distinto): ",
         paste(d$archivo[is.na(distintas) | distintas], collapse = ", "), call. = FALSE)
  }
  rownames(d) <- NULL
  d[, c("ruta", "archivo", "nivel", "anio")]
}

texto_simce <- function(x) {
  x <- trimws(enc2utf8(as.character(x)))
  x[!is.na(x) & !nzchar(x)] <- NA_character_
  sub("^(-?[0-9]+)[.]0+$", "\\1", x)
}

numero_simce <- function(x) {
  x <- sub(",", ".", texto_simce(x), fixed = TRUE)
  n <- suppressWarnings(as.numeric(x))
  if (any(is.na(n) & !is.na(x))) stop("Una columna numérica trae un valor que no es un número.", call. = FALSE)
  n
}

#' Una base como texto, con los nombres de columna en minúsculas y sin las filas
#' que no traen RBD
leer_base_simce <- function(ruta) {
  if (grepl("[.]xlsx$", ruta)) {
    d <- as.data.frame(readxl::read_excel(ruta, sheet = 1L, col_types = "text", .name_repair = "minimal"))
  } else {
    lineas <- readLines(ruta, warn = FALSE)
    separadores <- c("|", ";", "\t", ",")
    cuantos <- vapply(separadores, function(s) sum(gregexpr(s, lineas[1], fixed = TRUE)[[1]] > 0L), integer(1))
    # El .txt de 1998 trae comillas sueltas en los nombres: con comillas se
    # perderían filas. Los .csv sí las usan, para encerrar un separador.
    d <- utils::read.table(ruta, sep = separadores[which.max(cuantos)], header = TRUE, colClasses = "character",
                           quote = if (grepl("[.]txt$", ruta)) "" else "\"", comment.char = "", fill = FALSE,
                           na.strings = "", encoding = if (all(validUTF8(lineas))) "UTF-8" else "latin1",
                           check.names = FALSE)
    if (nrow(d) != length(lineas) - 1L) {
      stop("La lectura de ", basename(ruta), " perdió filas.", call. = FALSE)
    }
  }
  names(d) <- tolower(trimws(sub("^\ufeff", "", enc2utf8(names(d)))))
  d[!is.na(texto_simce(d$rbd)), , drop = FALSE]
}
