# 10_alertas.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Reglas de la pestaña «Avances y alertas» del motor (D37-9). Fuente única: el
# motor solo muestra lo que estas funciones calculan.
#
#   percentil_alertas()  posición del % de estudiantes en nivel Adecuado de cada
#                        resultado entre los establecimientos del país del mismo
#                        GSE, año, nivel y prueba, en (0, 1): (rango - 0,5) / n,
#                        con empates promediados.
#   clasificar_alertas() una fila por establecimiento y nivel con resultado en
#                        las dos pruebas el último año: foco de apoyo, prioridad
#                        de la alerta y avance; los excluidos con su motivo; y
#                        el estado, el último año, de los que estaban en foco de
#                        apoyo el año anterior.
#   resumir_alertas()    las cifras del resumen y de las tarjetas para un
#                        conjunto de establecimientos y de niveles.
#   .tests_alertas()     casos sintéticos con el resultado escrito a mano.
#
# Criterios (titular, 2026-12-18; decisión D37-9):
#   - foco de apoyo: Lectura y Matemática bajo el percentil 20 de su GSE
#     (percentil < ALERTAS_P_FOCO);
#   - alertas: crítica (foco de apoyo el último año y el anterior), alta (foco
#     de apoyo el último año, no el anterior) y seguimiento (una sola prueba
#     bajo el percentil 20);
#   - avances, solo sin alerta, excluyentes y en este orden: salió del foco de
#     apoyo (estaba el año anterior), subió en su grupo (ALERTAS_SALTO o más en
#     las dos pruebas frente al año anterior) y sobre su grupo (percentil
#     ALERTAS_P_SOBRE o más en las dos pruebas);
#   - fuera del cálculo: menos de UMBRAL_EVALUADOS evaluados el último año,
#     sin resultado por estándar publicado, resultado en una sola prueba, o
#     resultado el año anterior pero no el último.
# Las comparaciones usan el percentil sin redondear; el motor lo muestra
# truncado a entero (floor), así que el número que se ve es menor que 20 si y
# solo si el resultado está bajo el percentil 20, y es 80 o más si y solo si
# está en el percentil 80 o sobre él.
#
# Requiere 10_utils/10_configuracion.R y 10_utils/10_utils.R
# (fila_con_resultado(), UMBRAL_EVALUADOS), cargados antes.
# ----------------------------------------------------------------------------

ALERTAS_P_FOCO   <- 0.20
ALERTAS_P_SOBRE  <- 0.80
ALERTAS_SALTO    <- 0.25
ALERTAS_NIVELES  <- c("4b", "2m")
ALERTAS_PRUEBAS  <- c("lect", "mate")
ALERTAS_N_SERIE  <- 4L   # años con datos que muestra el recuadro de la tabla
ALERTAS_CLAVES   <- c("salio", "subio", "sobre", "critica", "alta", "seguimiento")
ALERTAS_MOTIVOS  <- c("menos10", "sinest", "una", "sin2025")
ALERTAS_N_COMUNAS <- 5L  # comunas que nombra el resumen; el resto va agrupado

#' Percentil de cada resultado dentro de su GSE.
#'
#' @param simce data frame con anio, nivel, prueba, rbd, cod_grupo y los tres
#'   porcentajes palu_eda_ade, palu_eda_ele y palu_eda_ins.
#' @return las filas con resultado por estándar (fila_con_resultado()), con la
#'   columna pct en (0, 1).
percentil_alertas <- function(simce) {
  valida <- fila_con_resultado(simce$palu_eda_ade, simce$palu_eda_ele, simce$palu_eda_ins)
  simce[valida, , drop = FALSE] |>
    dplyr::mutate(rbd = as.character(.data$rbd)) |>
    dplyr::mutate(pct = (rank(.data$palu_eda_ade, ties.method = "average") - 0.5) / dplyr::n(),
                  .by = c("anio", "nivel", "prueba", "cod_grupo"))
}

#' Clasificación por establecimiento y nivel.
#'
#' @param simce data frame de simce_rbd.parquet (todas las filas, con y sin
#'   resultado).
#' @param anio último año con datos; `anterior`, el año con datos anterior.
#' @param pct salida de percentil_alertas(simce); las pruebas la pasan escrita
#'   a mano.
#' @return lista con `filas` (una por nivel y rbd con resultado en las dos
#'   pruebas en `anio`), `excluidos` (nivel, rbd, motivo) y `cambio` (nivel,
#'   rbd y estado en `anio` de los que estaban en foco de apoyo en
#'   `anterior`: siguen, salieron o sindato), más `pct`, las filas con
#'   percentil.
clasificar_alertas <- function(simce, anio, anterior, pct = percentil_alertas(simce)) {
  por_rbd <- pct |>
    dplyr::filter(.data$anio %in% c(!!anio, !!anterior)) |>
    dplyr::summarise(
      np  = dplyr::n(),
      k20 = sum(.data$pct < ALERTAS_P_FOCO),
      pl  = .data$pct[.data$prueba == "lect"][1],
      pm  = .data$pct[.data$prueba == "mate"][1],
      .by = c("anio", "nivel", "rbd")
    )
  ult <- por_rbd |> dplyr::filter(.data$anio == !!anio)
  ant <- por_rbd |> dplyr::filter(.data$anio == !!anterior, .data$np == 2L) |>
    dplyr::transmute(.data$nivel, .data$rbd, foco0 = .data$k20 == 2L, pl0 = .data$pl, pm0 = .data$pm)

  filas <- ult |>
    dplyr::filter(.data$np == 2L) |>
    dplyr::left_join(ant, by = c("nivel", "rbd")) |>
    dplyr::mutate(
      foco  = .data$k20 == 2L,
      foco0 = .data$foco0 %in% TRUE,
      prio  = dplyr::case_when(
        .data$foco & .data$foco0 ~ "critica",
        .data$foco ~ "alta",
        .data$k20 == 1L ~ "seguimiento",
        .default = NA_character_
      ),
      avance = dplyr::case_when(
        !is.na(.data$prio) ~ NA_character_,
        .data$foco0 ~ "salio",
        !is.na(.data$pl0) & .data$pl - .data$pl0 >= ALERTAS_SALTO &
          .data$pm - .data$pm0 >= ALERTAS_SALTO ~ "subio",
        .data$pl >= ALERTAS_P_SOBRE & .data$pm >= ALERTAS_P_SOBRE ~ "sobre",
        .default = NA_character_
      ),
      clave = dplyr::coalesce(.data$avance, .data$prio)
    ) |>
    dplyr::select(-"anio")

  # Excluidos: una fila por nivel y rbd, con el motivo del último año.
  simce_ult <- simce[simce$anio == anio, , drop = FALSE]
  ok_ult <- fila_con_resultado(simce_ult$palu_eda_ade, simce_ult$palu_eda_ele, simce_ult$palu_eda_ins)
  f_ult <- simce_ult |>
    dplyr::mutate(rbd = as.character(.data$rbd), ok = ok_ult) |>
    dplyr::summarise(
      nok   = sum(.data$ok),
      bajo  = all(.data$nalu[!.data$ok] < UMBRAL_EVALUADOS, na.rm = TRUE),
      .by = c("nivel", "rbd")
    )
  excluidos <- dplyr::bind_rows(
    f_ult |> dplyr::filter(.data$nok == 0L) |>
      dplyr::transmute(.data$nivel, .data$rbd, motivo = ifelse(.data$bajo, "menos10", "sinest")),
    f_ult |> dplyr::filter(.data$nok == 1L) |>
      dplyr::transmute(.data$nivel, .data$rbd, motivo = "una"),
    ant |> dplyr::anti_join(f_ult, by = c("nivel", "rbd")) |>
      dplyr::transmute(.data$nivel, .data$rbd, motivo = "sin2025")
  )

  cambio <- ant |> dplyr::filter(.data$foco0) |>
    dplyr::select("nivel", "rbd") |>
    dplyr::left_join(ult |> dplyr::select("nivel", "rbd", np1 = "np", k1 = "k20"), by = c("nivel", "rbd")) |>
    dplyr::mutate(est = dplyr::case_when(
      .data$np1 %in% 2L & .data$k1 %in% 2L ~ "siguen",
      .data$np1 %in% 2L ~ "salieron",
      .default = "sindato"
    )) |>
    dplyr::select("nivel", "rbd", "est")

  list(filas = filas, excluidos = excluidos, cambio = cambio, pct = pct,
       anio = as.integer(anio), anterior = as.integer(anterior))
}

#' Cifras del resumen para un conjunto de establecimientos y niveles.
#'
#' @param cl salida de clasificar_alertas().
#' @param rbds establecimientos del territorio (character).
#' @param niveles subconjunto de ALERTAS_NIVELES.
#' @param comuna_de vector con nombre: el código de comuna de cada rbd.
#' @return lista con ins, den, nb, nm, dos, cambio, comunas (los
#'   ALERTAS_N_COMUNAS con más casos, como pares código y conteo), resto_n,
#'   resto_c, excl, nAv, nAl, filas, tarjetas y ref (por nivel, % en foco de
#'   apoyo con un decimal, o NA sin datos, que el JSON escribe null).
resumir_alertas <- function(cl, rbds, niveles, comuna_de) {
  ww  <- cl$filas[cl$filas$rbd %in% rbds & cl$filas$nivel %in% niveles, , drop = FALSE]
  foc <- ww[ww$foco, , drop = FALSE]
  nb  <- sum(foc$nivel == "4b"); nm <- sum(foc$nivel == "2m")
  ins <- dplyr::n_distinct(foc$rbd)
  cambio <- lapply(niveles, function(g) {
    c0 <- cl$cambio[cl$cambio$rbd %in% rbds & cl$cambio$nivel == g, , drop = FALSE]
    list(g = g, anio = cl$anterior, antes = nrow(c0),
         siguen = sum(c0$est == "siguen"), salieron = sum(c0$est == "salieron"),
         sindato = sum(c0$est == "sindato"),
         entraron = sum(ww$nivel == g & ww$prio %in% "alta"))
  })
  com <- table(factor(unname(comuna_de[unique(foc$rbd)])))
  n_com <- as.integer(com); c_com <- as.character(names(com))
  o <- order(-n_com, c_com)
  n_com <- n_com[o]; c_com <- c_com[o]
  vis <- seq_len(min(length(n_com), ALERTAS_N_COMUNAS))
  ex <- cl$excluidos[cl$excluidos$rbd %in% rbds & cl$excluidos$nivel %in% niveles, , drop = FALSE]
  if (length(niveles) > 1L) {
    ex <- ex[!ex$rbd %in% ww$rbd, , drop = FALSE]
    ex <- ex[!duplicated(ex$rbd), , drop = FALSE]
  }
  ref <- stats::setNames(lapply(niveles, function(g) {
    d <- ww$foco[ww$nivel == g]
    if (length(d) == 0L) NA_real_ else round(100 * mean(d), 1)
  }), niveles)
  list(
    ins = ins, den = dplyr::n_distinct(ww$rbd), nb = nb, nm = nm, dos = nb + nm - ins,
    cambio = cambio,
    comunas = lapply(vis, function(i) list(c_com[i], n_com[i])),
    resto_n = sum(n_com[-vis]), resto_c = length(n_com) - length(vis),
    excl = as.list(table(factor(ex$motivo, ALERTAS_MOTIVOS))),
    nAv = dplyr::n_distinct(ww$rbd[!is.na(ww$avance)]),
    nAl = dplyr::n_distinct(ww$rbd[!is.na(ww$prio)]),
    filas = sum(!is.na(ww$clave)),
    tarjetas = as.list(table(factor(ww$clave, ALERTAS_CLAVES))),
    ref = ref
  )
}

#' Bloque `alertas` del JSON del motor.
#'
#' @param simce data frame de simce_rbd.parquet.
#' @param sleps data frame de sleps_chile.parquet (cod_slep y rbd).
#' @param comunas data frame de comunas_chile.parquet (cod_com_rbd y
#'   cod_reg_rbd).
#' @return lista con anio, anterior, anios_serie, pais (% en foco de apoyo
#'   por nivel), filas (las que tienen avance o alerta, en columnas) y terr
#'   (las cifras de resumir_alertas() por territorio y nivel, con claves
#'   «pais», «region:<cod>», «slep:<cod>» y «comuna:<cod>», seguidas de
#'   «|todos», «|basica» o «|media»).
armar_alertas <- function(simce, sleps, comunas) {
  anios <- sort(unique(as.integer(simce$anio)))
  anio <- max(anios); anterior <- max(anios[anios < anio])
  serie <- utils::tail(anios, ALERTAS_N_SERIE)
  cl <- clasificar_alertas(simce, anio, anterior)

  # Comuna de cada establecimiento: la de su fila más reciente.
  ult <- simce |>
    dplyr::mutate(rbd = as.character(.data$rbd)) |>
    dplyr::arrange(dplyr::desc(.data$anio)) |>
    dplyr::distinct(.data$rbd, .keep_all = TRUE)
  comuna_de <- stats::setNames(as.character(ult$cod_com_rbd), ult$rbd)
  nom_de    <- stats::setNames(as.character(ult$nom_rbd), ult$rbd)
  region_de <- stats::setNames(as.character(comunas$cod_reg_rbd), as.character(comunas$cod_com_rbd))
  reg_rbd   <- stats::setNames(unname(region_de[comuna_de]), names(comuna_de))

  # Filas con avance o alerta, con el percentil redondeado y la serie.
  f <- cl$filas[!is.na(cl$filas$clave), , drop = FALSE]
  f <- f[order(match(f$clave, ALERTAS_CLAVES), f$nivel != "4b", nom_de[f$rbd], f$rbd, method = "radix"), , drop = FALSE]
  px <- cl$pct |> dplyr::filter(.data$anio %in% serie)
  dato <- function(a, pr, col, nv, rbd) {
    d <- px[px$anio == a & px$prueba == pr, c("nivel", "rbd", col)]
    unname(d[[col]][match(paste(nv, rbd), paste(d$nivel, d$rbd))])
  }
  r100 <- function(x) as.integer(floor(100 * x))
  s_l <- lapply(serie, function(a) r100(dato(a, "lect", "pct", f$nivel, f$rbd)))
  s_m <- lapply(serie, function(a) r100(dato(a, "mate", "pct", f$nivel, f$rbd)))
  simb_l <- dato(anio, "lect", "simbologia", f$nivel, f$rbd)
  simb_m <- dato(anio, "mate", "simbologia", f$nivel, f$rbd)
  filas <- list(
    rows  = nrow(f),
    rbd   = f$rbd,
    nom   = unname(nom_de[f$rbd]),
    com   = unname(comuna_de[f$rbd]),
    nivel = f$nivel,
    clave = f$clave,
    # Serie de percentiles por año de anios_serie, Lectura y Matemática.
    sl    = do.call(cbind, s_l), sm = do.call(cbind, s_m),
    ade_l = round(dato(anio, "lect", "palu_eda_ade", f$nivel, f$rbd), 1),
    ade_m = round(dato(anio, "mate", "palu_eda_ade", f$nivel, f$rbd), 1),
    ins_l = round(dato(anio, "lect", "palu_eda_ins", f$nivel, f$rbd), 1),
    ins_m = round(dato(anio, "mate", "palu_eda_ins", f$nivel, f$rbd), 1),
    ev_l  = as.integer(dato(anio, "lect", "nalu", f$nivel, f$rbd)),
    ev_m  = as.integer(dato(anio, "mate", "nalu", f$nivel, f$rbd)),
    simb  = as.integer(simb_l %in% TRUE | simb_m %in% TRUE)
  )

  todos_rbd <- unique(c(names(comuna_de)))
  terr <- c(list(pais = todos_rbd),
            stats::setNames(lapply(sort(unique(region_de)), function(r) names(reg_rbd)[reg_rbd %in% r]),
                            paste0("region:", sort(unique(region_de)))),
            stats::setNames(lapply(sort(unique(as.character(sleps$cod_slep))), function(k)
                              unique(as.character(sleps$rbd[sleps$cod_slep == k]))),
                            paste0("slep:", sort(unique(as.character(sleps$cod_slep))))),
            stats::setNames(lapply(sort(unique(as.character(comunas$cod_com_rbd))), function(k)
                              names(comuna_de)[comuna_de %in% k]),
                            paste0("comuna:", sort(unique(as.character(comunas$cod_com_rbd))))))
  NIVELES_SEL <- list(todos = ALERTAS_NIVELES, basica = "4b", media = "2m")
  S <- list()
  for (k in names(terr)) for (nv in names(NIVELES_SEL)) {
    S[[paste0(k, "|", nv)]] <- resumir_alertas(cl, terr[[k]], NIVELES_SEL[[nv]], comuna_de)
  }
  list(anio = anio, anterior = anterior, anios_serie = serie, pais = referencia_nacional(cl), filas = filas, terr = S)
}

#' % de establecimientos en foco de apoyo en el país, por nivel (nunca sumando
#' niveles), con un decimal.
referencia_nacional <- function(cl) {
  stats::setNames(lapply(ALERTAS_NIVELES, function(g) {
    d <- cl$filas$foco[cl$filas$nivel == g]
    if (length(d) == 0L) NA_real_ else round(100 * mean(d), 1)
  }), ALERTAS_NIVELES)
}
#' Casos sintéticos con resultado escrito a mano. Detiene con stopifnot si uno
#' falla; si pasan, imprime «OK: 16 casos de .tests_alertas() pasaron.».
.tests_alertas <- function() {
  # Percentil: 5 resultados de un GSE; (1 - 0,5) / 5 = 0,1 queda bajo 0,2 y
  # (2 - 0,5) / 5 = 0,3 no; dos valores iguales comparten el rango promedio.
  u <- data.frame(anio = 2025L, nivel = "2m", prueba = "lect", rbd = paste0("P", 1:5),
                  cod_grupo = "3", palu_eda_ade = c(10, 20, 30, 30, 50),
                  palu_eda_ele = 30, palu_eda_ins = c(60, 50, 40, 40, 20))
  pu <- percentil_alertas(u)
  # Otros valores en otro GSE y en otro año forman sus propios grupos: dentro
  # de cada uno, los mismos percentiles.
  u2 <- rbind(u, transform(u, cod_grupo = "4", rbd = paste0("Q", 1:5), palu_eda_ade = palu_eda_ade + 40, palu_eda_ins = palu_eda_ins - 40),
              transform(u, anio = 2024L, palu_eda_ade = palu_eda_ade + 40, palu_eda_ins = palu_eda_ins - 40))
  pu2 <- percentil_alertas(u2)
  stopifnot(
    "T1: (r - 0,5) / n" = isTRUE(all.equal(pu$pct, c(0.1, 0.3, 0.6, 0.6, 0.9))),
    "T2: bajo el percentil 20 es estricto (0,2 no queda bajo)" =
      identical(c(pu$pct, 0.2) < ALERTAS_P_FOCO, c(TRUE, FALSE, FALSE, FALSE, FALSE, FALSE)),
    "T3: fila sin resultado por estándar fuera" =
      nrow(percentil_alertas(transform(u, palu_eda_ade = c(NA, 20, 30, 30, 50)))) == 4L,
    "T4: el percentil se calcula por GSE y por año" =
      isTRUE(all.equal(pu2$pct, rep(c(0.1, 0.3, 0.6, 0.6, 0.9), 3)))
  )
  # Clasificación, con el percentil escrito a mano: c(Lectura y Matemática
  # 2024, Lectura y Matemática 2025).
  p4 <- list(
    A = c(0.10, 0.15, 0.05, 0.19),  # foco de apoyo en los dos años: crítica
    B = c(0.50, 0.50, 0.10, 0.10),  # foco de apoyo solo en 2025: alta
    C = c(0.10, 0.10, 0.60, 0.55),  # salió del foco de apoyo
    D = c(0.25, 0.25, 0.50, 0.50),  # subió justo 25 percentiles en las dos: subió
    E = c(0.70, 0.90, 0.85, 0.80),  # percentil 80 en las dos, sin subir 25: sobre
    F = c(0.60, 0.60, 0.15, 0.70),  # solo Lectura bajo 20: seguimiento
    G = c(0.60, 0.60, 0.84, 0.79),  # subió 24 y una bajo 80: nada
    H = c(NA, NA, 0.90, 0.90),      # sin 2024: sobre su grupo
    I = c(0.10, 0.30, 0.21, 0.50),  # en 2024 solo Lectura bajo 20 (no era foco): nada
    J = c(NA, NA, 0.05, 0.05),      # sin 2024 y en foco: alta
    S = c(0.30, 0.40, 0.60, 0.50),  # subió 25 solo en Lectura: nada
    T = c(0.50, 0.50, 0.85, 0.85)   # subió y queda sobre 80: subió (va antes)
  )
  p2 <- list(
    A = c(0.50, 0.50, 0.10, 0.10),  # también en 2° medio: alta (A en los dos niveles)
    C = c(0.10, 0.10, 0.50, 0.50),  # salió también en 2° medio
    K = c(NA, NA, 0.60, 0.60),      # excluido en 4° básico, calculado en 2° medio
    R = c(NA, NA, 0.90, 0.20),      # Matemática justo en 0,20: no queda bajo
    U = c(NA, NA, 0.15, 0.10)       # alta
  )
  hacer <- function(p, nivel) do.call(rbind, lapply(names(p), function(id) {
    x <- p[[id]]
    d <- data.frame(anio = rep(c(2024L, 2025L), each = 2), nivel = nivel,
                    prueba = rep(c("lect", "mate"), 2), rbd = id, pct = x)
    d[!is.na(d$pct), ]
  }))
  # L: una sola prueba con resultado en 2025; M: las dos en 2024 y ninguna
  # fila en 2025; W: las dos en 2024 y filas sin resultado en 2025.
  pct <- rbind(hacer(p4, "4b"), hacer(p2, "2m"),
               data.frame(anio = 2025L, nivel = "4b", prueba = "lect", rbd = "L", pct = 0.5),
               data.frame(anio = 2024L, nivel = "4b", prueba = c("lect", "mate"), rbd = "M", pct = 0.1),
               data.frame(anio = 2024L, nivel = "4b", prueba = c("lect", "mate"), rbd = "W", pct = 0.5))
  # simce: filas del último año. En 4° básico, sin resultado: K con 8
  # evaluados, N con 25 y Q con 8 en una prueba y 25 en la otra; L con una
  # sola prueba.
  fs <- function(rbd, prueba, ade, nalu, nivel = "4b") {
    data.frame(anio = 2025L, nivel = nivel, prueba = prueba, rbd = rbd, cod_grupo = "3", nalu = nalu,
               palu_eda_ade = ade, palu_eda_ele = ifelse(is.na(ade), NA, 30),
               palu_eda_ins = ifelse(is.na(ade), NA, 70 - ade))
  }
  con <- function(ids, nivel) lapply(ids, function(id) rbind(fs(id, "lect", 40, 30L, nivel), fs(id, "mate", 40, 30L, nivel)))
  simce <- do.call(rbind, c(
    con(names(p4), "4b"), con(names(p2), "2m"),
    list(fs("K", "lect", NA, 8L), fs("K", "mate", NA, 8L), fs("L", "lect", 40, 30L), fs("L", "mate", NA, 8L),
         fs("N", "lect", NA, 25L), fs("N", "mate", NA, 25L), fs("Q", "lect", NA, 8L), fs("Q", "mate", NA, 25L),
         fs("W", "lect", NA, 8L), fs("W", "mate", NA, 8L))))
  cl <- clasificar_alertas(simce, 2025L, 2024L, pct = pct)
  f4 <- cl$filas[cl$filas$nivel == "4b", ]; f2 <- cl$filas[cl$filas$nivel == "2m", ]
  cla4 <- stats::setNames(f4$clave, f4$rbd); cla2 <- stats::setNames(f2$clave, f2$rbd)
  ex  <- cl$excluidos[cl$excluidos$nivel == "4b", ]
  ex  <- stats::setNames(ex$motivo, ex$rbd)
  esp4 <- c(A = "critica", B = "alta", C = "salio", D = "subio", E = "sobre", F = "seguimiento",
            G = NA, H = "sobre", I = NA, J = "alta", S = NA, T = "subio")
  esp2 <- c(A = "alta", C = "salio", K = NA, R = NA, U = "alta")
  stopifnot(
    "T5: filas con resultado en las dos pruebas (12 y 5)" = nrow(f4) == 12L && nrow(f2) == 5L,
    "T6: avance o alerta en 4° básico" = identical(unname(cla4[names(esp4)]), unname(esp4)),
    "T7: avance o alerta en 2° medio" = identical(unname(cla2[names(esp2)]), unname(esp2)),
    "T8: excluidos y su motivo, uno por establecimiento" = identical(ex[order(names(ex))],
      c(K = "menos10", L = "una", M = "sin2025", N = "sinest", Q = "sinest", W = "menos10")),
    "T9: cambio frente a 2024 (A sigue, C salió, M sin dato)" =
      identical(stats::setNames(cl$cambio$est[cl$cambio$nivel == "4b"], cl$cambio$rbd[cl$cambio$nivel == "4b"])[c("A", "C", "M")],
                c(A = "siguen", C = "salieron", M = "sindato"))
  )
  todos <- c(LETTERS, "AA")
  com <- stats::setNames(rep("100", length(todos)), todos)
  com[c("B", "J")] <- "200"
  S4 <- resumir_alertas(cl, todos, "4b", com)
  stopifnot(
    "T10: un nivel: foco, denominador, proporción y comunas" =
      S4$ins == 3L && S4$den == 12L && S4$nb == 3L && S4$nm == 0L && identical(S4$ref[["4b"]], 25) &&
      identical(S4$comunas, list(list("200", 2L), list("100", 1L))) && S4$resto_n == 0L,
    "T11: un nivel: cambio (antes 3, siguen 1, salieron 1, sin dato 1, entraron 2)" =
      S4$cambio[[1]]$antes == 3L && S4$cambio[[1]]$siguen == 1L && S4$cambio[[1]]$salieron == 1L &&
      S4$cambio[[1]]$sindato == 1L && S4$cambio[[1]]$entraron == 2L,
    "T12: un nivel: tarjetas, avances y alertas por establecimiento, excluidos" =
      identical(unname(unlist(S4$tarjetas)), c(1L, 2L, 2L, 1L, 2L, 1L)) &&
      S4$nAv == 5L && S4$nAl == 4L && S4$filas == 9L && identical(unname(unlist(S4$excl)), c(2L, 2L, 1L, 1L))
  )
  St <- resumir_alertas(cl, todos, ALERTAS_NIVELES, com)
  stopifnot(
    "T13: Todos: establecimientos distintos y el que está en los dos niveles" =
      St$den == 15L && St$ins == 4L && St$nb == 3L && St$nm == 2L && St$dos == 1L,
    "T14: Todos: proporción por nivel, nunca sumando niveles" =
      identical(St$ref, list("4b" = 25, "2m" = 40)) && identical(referencia_nacional(cl), list("4b" = 25, "2m" = 40)),
    "T15: Todos: avances y alertas por establecimiento, filas por nivel" =
      St$nAv == 5L && St$nAl == 5L && St$filas == 12L &&
      identical(unname(unlist(St$tarjetas)), c(2L, 2L, 2L, 1L, 4L, 1L)) &&
      St$cambio[[2]]$antes == 1L && St$cambio[[2]]$salieron == 1L && St$cambio[[2]]$entraron == 2L,
    "T16: Todos: excluido en un nivel y calculado en el otro no queda fuera" =
      identical(unname(unlist(St$excl)), c(1L, 2L, 1L, 1L))
  )
  message("OK: 16 casos de .tests_alertas() pasaron.")
  invisible(TRUE)
}
