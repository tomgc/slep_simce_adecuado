# =============================================================================
# 10_postergaciones.R: comunas que postergaron su traspaso a un Servicio Local
# -----------------------------------------------------------------------------
# La planilla de Servicios Locales por comuna es de la Dirección de Educación
# Pública y no se modifica. Lo que cambió después de su fecha va en un archivo
# aparte, ARCHIVO_POSTERGACIONES: una fila por comuna, con el valor que trae la
# planilla, el corregido, la norma y la fuente (D39-2). Es el mismo archivo, sin
# cambios, en slep_categoria_desempeno, slep_idps y slep_simce_adecuado, hasta que
# exista en el espacio común de datos.
#
# 2035-1 es el plazo máximo de la Ley 21.040 (artículo décimo transitorio) y la
# forma en que la planilla anota a las comunas postergadas: no es una fecha
# prevista.
#
#   leer_postergaciones()            tabla validada
#   aplicar_postergaciones(planilla) la planilla, con el valor corregido
#   .tests_postergaciones()          casos escritos a mano
#
# Lo usan el paso 30 y 36_funciones_trayectorias.R. La batería
# 36_verificar_trayectorias.R hace la corrección por su cuenta, a propósito.
# Solo R base.
# =============================================================================

ARCHIVO_POSTERGACIONES <- "20261229_postergaciones_traspaso_slep.csv"

#' Lee el archivo de postergaciones y se detiene si algo no calza
#'
#' @param ruta Archivo separado por punto y coma, en UTF-8.
#' @return data.frame con todas las columnas como texto.
leer_postergaciones <- function(ruta = here::here("20_insumos", "auxiliares", ARCHIVO_POSTERGACIONES)) {
  if (!file.exists(ruta)) {
    stop("No existe ", basename(ruta), ". Ver manifiesto_insumos.md.", call. = FALSE)
  }
  post <- utils::read.table(ruta, sep = ";", header = TRUE, quote = "", comment.char = "",
                            colClasses = "character", na.strings = "", encoding = "UTF-8",
                            check.names = FALSE)
  requeridas <- c("cod_com_rbd", "nom_comuna", "cod_slep", "agno_mes_planilla",
                  "agno_mes_corregido", "norma", "fuente", "fecha_consulta")
  faltan <- setdiff(requeridas, names(post))
  if (length(faltan) > 0) {
    stop("Postergaciones: faltan las columnas ", paste(faltan, collapse = ", "), call. = FALSE)
  }
  stopifnot(
    "Postergaciones: el archivo no trae filas" = nrow(post) > 0,
    "Postergaciones: hay una celda vacía en una columna obligatoria" = !anyNA(post[requeridas]),
    "Postergaciones: hay una comuna repetida" = !anyDuplicated(post$cod_com_rbd),
    "Postergaciones: agno_mes_corregido no tiene la forma año-mes de la planilla" =
      all(grepl("^[0-9]{4}-([1-9]|1[0-2])$", post$agno_mes_corregido))
  )
  post
}

#' Reemplaza en la planilla el año y mes de las comunas que postergaron
#'
#' Se detiene, y nombra la comuna, si la planilla ya no trae el valor anotado: la
#' fila sobra y hay que retirarla. También si la comuna no está en la planilla una
#' sola vez o está en otro Servicio Local.
#' @param planilla Tabla con cod_com_rbd, cod_slep y agno_mes_traspaso_educ, como texto.
#' @param post Tabla de leer_postergaciones().
#' @return La planilla con agno_mes_traspaso_educ corregido en esas comunas.
aplicar_postergaciones <- function(planilla, post = leer_postergaciones()) {
  veces <- vapply(post$cod_com_rbd, function(k) sum(planilla$cod_com_rbd %in% k), integer(1))
  if (any(veces != 1L)) {
    stop("Postergaciones: la planilla no trae una sola vez a ",
         paste(post$nom_comuna[veces != 1L], collapse = ", "), call. = FALSE)
  }
  fila <- match(post$cod_com_rbd, planilla$cod_com_rbd)
  otro <- !(planilla$cod_slep[fila] %in% post$cod_slep) | planilla$cod_slep[fila] != post$cod_slep
  if (any(otro)) {
    stop("Postergaciones: la planilla trae otro Servicio Local para ",
         paste(post$nom_comuna[otro], collapse = ", "), call. = FALSE)
  }
  hoy <- planilla$agno_mes_traspaso_educ[fila]
  sobra <- is.na(hoy) | hoy != post$agno_mes_planilla
  if (any(sobra)) {
    stop("Postergaciones: la planilla ya no trae el valor anotado para ",
         paste(sprintf("%s (anotado %s, hoy %s)", post$nom_comuna[sobra],
                       post$agno_mes_planilla[sobra], hoy[sobra]), collapse = "; "),
         ". Esa fila sobra en ", ARCHIVO_POSTERGACIONES, ": revísala y retírala.", call. = FALSE)
  }
  planilla$agno_mes_traspaso_educ[fila] <- post$agno_mes_corregido
  message(sprintf("    Postergaciones: %d comunas con el año corregido (%s).",
                  nrow(post), paste(post$nom_comuna, collapse = ", ")))
  planilla
}

#' Casos con el resultado escrito a mano
.tests_postergaciones <- function() {
  planilla <- data.frame(
    cod_com_rbd = c("10", "11", "20"), cod_slep = c("1", "1", "2"),
    agno_mes_traspaso_educ = c("2027-1", "2027-1", "2026-1")
  )
  post <- data.frame(
    cod_com_rbd = "11", nom_comuna = "Comuna B", cod_slep = "1", agno_mes_planilla = "2027-1",
    agno_mes_corregido = "2035-1", norma = "ley", fuente = "enlace", fecha_consulta = "2026-12-29"
  )
  aplicar <- function(p, q = post) {
    tryCatch(suppressMessages(aplicar_postergaciones(p, q)), error = conditionMessage)
  }
  cambiar <- function(d, columna, fila, valor) { d[[columna]][fila] <- valor; d }
  leer <- function(d) {
    f <- tempfile(fileext = ".csv"); on.exit(unlink(f))
    utils::write.table(d, f, sep = ";", quote = FALSE, row.names = FALSE, na = "", fileEncoding = "UTF-8")
    tryCatch(leer_postergaciones(f), error = conditionMessage)
  }
  detiene <- function(r, texto) is.character(r) && grepl(texto, r, fixed = TRUE)
  stopifnot(
    "P1: cambia solo la comuna que postergó" =
      identical(aplicar(planilla), cambiar(planilla, "agno_mes_traspaso_educ", 2, "2035-1")),
    "P2: la planilla trae otro valor: se detiene y nombra la comuna" =
      detiene(aplicar(cambiar(planilla, "agno_mes_traspaso_educ", 2, "2028-1")), "Comuna B (anotado 2027-1, hoy 2028-1)"),
    "P3: la planilla ya trae el valor corregido: también se detiene" =
      detiene(aplicar(cambiar(planilla, "agno_mes_traspaso_educ", 2, "2035-1")), "Esa fila sobra"),
    "P4: la comuna no está en la planilla" =
      detiene(aplicar(planilla[-2, ]), "no trae una sola vez a Comuna B"),
    "P5: la comuna está en otro Servicio Local" =
      detiene(aplicar(cambiar(planilla, "cod_slep", 2, "2")), "otro Servicio Local para Comuna B"),
    "P6: el archivo se lee como texto" = identical(leer(post), post),
    "P7: una fila sin fuente detiene" = detiene(leer(cambiar(post, "fuente", 1, NA)), "celda vacía"),
    "P8: una comuna repetida detiene" = detiene(leer(rbind(post, post)), "comuna repetida"),
    "P9: un valor corregido sin mes detiene" =
      detiene(leer(cambiar(post, "agno_mes_corregido", 1, "2035")), "forma año-mes")
  )
  message("OK: 9 casos de .tests_postergaciones() pasaron.")
  invisible(TRUE)
}
