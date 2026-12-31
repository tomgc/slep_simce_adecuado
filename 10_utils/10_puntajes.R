# 10_puntajes.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Producto de puntajes promedio Simce (D40-1): una fila por establecimiento,
# año, nivel y prueba, con el promedio, sus diferencias, su significancia y sus
# marcas tal como los publica la Agencia de Calidad de la Educación.
#
# No calcula ningún promedio, diferencia ni significancia. Agrega dos cosas: el
# código -1, 0 o 1 de la significancia, que la fuente escribe en palabras hasta
# 2016 (en 2° medio, hasta 2017), y si la marca es común a las dos pruebas.
#
# Funciones:
#   - codigo_significancia(x)               -1, 0, 1 o NA.
#   - puntajes_de_base(d, nivel, anio)      una base en formato largo.
#   - armar_puntajes(bases)                 el producto y los RBD apartados.
#   - .tests_puntajes()                     casos con bases inventadas.
#
# Requiere 10_utils/10_bases_simce.R. Lo usa el paso 35.
# ----------------------------------------------------------------------------

PRUEBAS_PUNTAJE <- c("lect", "mate")

#' Código de la significancia. Un texto desconocido detiene.
codigo_significancia <- function(x) {
  t <- tolower(texto_simce(x))
  y <- rep(NA_integer_, length(t))
  y[t %in% c("-1", "negativa y significativa")] <- -1L
  y[t %in% c("0", "no significativa")] <- 0L
  y[t %in% c("1", "positiva y significativa")] <- 1L
  if (any(is.na(y) & !is.na(t))) {
    stop("Significancia con un texto desconocido: ",
         paste(sort(unique(t[is.na(y) & !is.na(t)])), collapse = " / "), call. = FALSE)
  }
  y
}

#' Formato largo de una base: las dos pruebas, una fila por RBD y prueba
#'
#' @param d Base leída con leer_base_simce().
puntajes_de_base <- function(d, nivel, anio) {
  una <- function(p) {
    propia <- function(que) paste0(que, "_", p, nivel, "_rbd")
    col <- function(nombre) if (nombre %in% names(d)) d[[nombre]] else rep(NA_character_, nrow(d))
    if (!propia("prom") %in% names(d)) {
      stop("La base ", nivel, " ", anio, " no trae el promedio de ", p, ".", call. = FALSE)
    }
    # Hasta 2012, algunas bases traen una sola marca para todo el establecimiento.
    comun <- !propia("marca") %in% names(d) && "marca_prom_rbd" %in% names(d)
    data.frame(
      rbd         = texto_simce(d$rbd),
      anio        = as.integer(anio),
      nivel       = nivel,
      prueba      = p,
      nalu        = as.integer(numero_simce(col(propia("nalu")))),
      prom        = numero_simce(col(propia("prom"))),
      marca       = texto_simce(col(if (comun) "marca_prom_rbd" else propia("marca"))),
      marca_comun = comun,
      dif         = numero_simce(col(propia("dif"))),
      sigdif      = texto_simce(col(propia("sigdif"))),
      sigdif_cod  = codigo_significancia(col(propia("sigdif"))),
      marcadif    = texto_simce(col(if (propia("marcadif") %in% names(d)) propia("marcadif") else "marca_dif_rbd")),
      difgru      = numero_simce(col(propia("difgru"))),
      siggru      = texto_simce(col(propia("siggru"))),
      siggru_cod  = codigo_significancia(col(propia("siggru")))
    )
  }
  do.call(rbind, lapply(PRUEBAS_PUNTAJE, una))
}

#' Junta las bases y aparta los RBD que traen más de una fila en un año
#'
#' En 1998, 2001 y 2002 unos pocos establecimientos traen varias filas (anexos).
#' La diferencia que la Agencia publica después no sale de ninguna de ellas, así
#' que ese año no tienen un promedio único: se apartan y se cuentan.
#' @return Lista con `puntajes` y `apartados`.
armar_puntajes <- function(bases) {
  x <- do.call(rbind, bases)
  llave <- paste(x$nivel, x$anio, x$prueba, x$rbd)
  varias <- llave %in% llave[duplicated(llave)]
  apartados <- unique(x[varias, c("nivel", "anio", "rbd")])
  x <- x[!varias, ]
  contrario <- function(dif, cod) any(cod != 0L & sign(dif) != cod, na.rm = TRUE)
  if (contrario(x$dif, x$sigdif_cod) || contrario(x$difgru, x$siggru_cod)) {
    stop("Una significancia tiene el signo contrario al de su diferencia.", call. = FALSE)
  }
  x <- x[order(x$nivel, x$anio, x$prueba, as.integer(x$rbd)), ]
  rownames(x) <- NULL
  list(puntajes = x, apartados = apartados)
}

#' Casos con el resultado escrito a mano, sobre bases inventadas
.tests_puntajes <- function() {
  carpeta <- tempfile("bases_simce_"); dir.create(carpeta)
  on.exit(unlink(carpeta, recursive = TRUE))
  escribir <- function(archivo, lineas) {
    con <- file(file.path(carpeta, archivo), "wb"); on.exit(close(con))
    writeBin(charToRaw(paste0(paste(lineas, collapse = "\n"), "\n")), con)
  }
  detiene <- function(expr, texto) {
    grepl(texto, tryCatch({ expr; "" }, error = conditionMessage), fixed = TRUE)
  }
  que <- c("nalu", "prom", "dif", "sigdif", "difgru", "siggru", "marca", "marcadif")
  cabecera <- c("rbd", as.vector(outer(que, c("lect4b_rbd", "mate4b_rbd"), paste, sep = "_")))
  fila <- function(rbd, ...) paste(c(rbd, rep(c(...), 2L)), collapse = "|")
  A <- "simce4b2013_rbd_final.csv"; B <- "simce2m1998_rbd_final.txt"
  escribir(A, c(
    paste(cabecera, collapse = "|"),
    fila("1", "20", "250", "-5", "No significativa", "3", "Positiva y significativa", "", ""),
    fila("2", "5", "", "", "", "", "", "Alumnos insuficientes", "12"),
    fila("3.0", "9", "0", "0", "", "", "", "", ""),
    fila("4", "9", "200", "", "", "", "", "", ""),
    fila("4", "8", "210", "", "", "", "", "", "")
  ))
  escribir(B, c(
    "agno\trbd\tnom_rbd\tprom_lect2m_rbd\tprom_mate2m_rbd\tdif_lect2m_rbd\tdif_mate2m_rbd",
    "1998\t7\tLICEO \"A\t240\t245\t3\t-2",
    "1998\t8\tCOLEGIO B\"\t230\t235\t1\t2"
  ))
  huellas <- unname(tools::md5sum(file.path(carpeta, c(A, B))))
  md5 <- stats::setNames(huellas, c(A, B))
  leer <- function(...) bases_historicas_simce(carpeta = carpeta, ...)
  i <- leer(md5 = md5)
  una <- function(k) puntajes_de_base(leer_base_simce(i$ruta[k]), i$nivel[k], i$anio[k])
  r <- armar_puntajes(lapply(1:2, una))
  x <- r$puntajes
  m <- x[x$nivel == "4b" & x$prueba == "mate", ]
  mala <- una(1L); mala$dif[1] <- 5; mala$sigdif_cod[1] <- -1L
  stopifnot(
    "B1: el índice trae las dos bases, con su nivel y su año" =
      identical(i$anio, c(2013L, 1998L)) && identical(i$nivel, c("4b", "2m")),
    "B2: solo los años pedidos" = identical(leer(anios = 1998L, md5 = md5)$archivo, B),
    "B3: una base que cambió detiene y se nombra" =
      detiene(leer(md5 = stats::setNames(rev(huellas), c(A, B))), A),
    "B4: una base que falta detiene y se nombra" =
      detiene(leer(md5 = c(md5, "simce2m2001_rbd_final.csv" = "x")), "simce2m2001_rbd_final.csv (0)"),
    "B5: un año sin base detiene" = detiene(leer(anios = 2004L, md5 = md5), "2004"),
    "P1: una fila por RBD y prueba, sin el RBD con dos filas" =
      nrow(x) == 10L && identical(m$rbd, c("1", "2", "3")) && identical(r$apartados$rbd, "4"),
    "P2: el promedio queda como viene, también el 0" = identical(m$prom, c(250, NA, 0)),
    "P3: las marcas quedan como vienen" =
      identical(m$marca, c(NA, "Alumnos insuficientes", NA)) && identical(m$marcadif, c(NA, "12", NA)),
    "P4: la significancia en palabras pasa a código" =
      identical(m$sigdif_cod, c(0L, NA, NA)) && identical(m$siggru_cod, c(1L, NA, NA)),
    "P5: las comillas sueltas del texto de 1998 no pierden filas" = sum(x$nivel == "2m") == 4L,
    "P6: los códigos de la significancia" =
      identical(codigo_significancia(c("-1", "0", "1", "1.0", " ", NA, "Negativa y significativa")),
                c(-1L, 0L, 1L, 1L, NA, NA, -1L)),
    "P7: un texto de significancia desconocido detiene" =
      detiene(codigo_significancia("Sin comparacion"), "desconocido"),
    "P8: un valor que no es número detiene" = detiene(numero_simce("2x"), "no es un número"),
    "P9: una significancia de signo contrario detiene" = detiene(armar_puntajes(list(mala)), "signo contrario")
  )
  message("OK: 14 casos de .tests_puntajes() pasaron.")
  invisible(TRUE)
}
