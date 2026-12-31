# 31_leer_normalizar.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Lee los xlsx de 20_insumos/simce/{4b,2m}/ (hoy 18) y las dos bases de 2013,
# que no están en el repositorio (D40-1 y D40-2), normaliza nombres de
# columnas, los lleva a formato largo (una fila por rbd × prueba × año × nivel)
# y emite el parquet único:
#
#   40_salidas/intermedios/simce_rbd.parquet
#
# Esquema final (17 columnas):
#   anio          integer    los de las bases (hoy 2013-2018, 2022-2025)
#   nivel         character  "4b" | "2m"
#   prueba        character  "lect" | "mate"
#   rbd           character
#   nom_rbd       character  nombre del establecimiento según la base de la Agencia (D36-13)
#   cod_com_rbd   character
#   nom_com_rbd   character
#   cod_grupo     character  GSE "1".."5"
#   cod_depe2     character  dependencia agrupada "1".."5"
#   nalu          integer    n° evaluados
#   palu_eda_ade  double     % en estándar adecuado
#   palu_eda_ele  double     % en estándar elemental
#   palu_eda_ins  double     % en estándar insuficiente
#   marca         character  marca de la Agencia sobre el resultado por estándar,
#                            tal como viene en la base: marca_<prueba><nivel>_rbd o,
#                            si esa fila la trae, marca_eda_<prueba><nivel>_rbd,
#                            que existe solo en 2014 (D40-6). En 2° medio de
#                            2018 la base no la trae: es el código del signo
#                            que muestra la ficha de la Agencia (D40-7)
#   preliminar    logical    TRUE si el año se leyó de un *_preliminar.xlsx (regla R3)
#   simbologia    logical    TRUE si la fila tiene resultado por estándar
#                            (fila_con_resultado()) y marca no vacía: resultado
#                            con simbología adicional (D36-1)
#   cod_simbologia character código de la marca, "1".."4", o NA sin simbología.
#                            Su motivo es MOTIVOS_SIMBOLOGIA[clave_motivo_
#                            simbologia(cod, anio)]: en 2015 el código no
#                            significa lo mismo (D40-3). Un código sin motivo
#                            detiene el build
#
# Anomalía A1 manejada: en simce4b2018, los sufijos vienen como "_2m_"
# en lugar de "_4b_". Se reescriben antes de la normalización general.
#
# Anomalía A5 manejada: en las dos bases de 2013, las columnas de estándares
# vienen con el sufijo "6b", aunque son del nivel de cada base. Se reescriben
# igual. Sus porcentajes traen más de un decimal y se guardan como vienen.
#
# Anomalía A6 manejada: la base de 2° medio de 2018 no trae ninguna marca en los
# resultados. Se toman de 20_insumos/auxiliares/ (ARCHIVO_MARCAS_2018), leídas en la ficha
# pública de la Agencia (D40-7).
#
# Uso:
#   source(here::here("30_procesamiento", "31_leer_normalizar.R"))
#
# Convención: paquetes prefijados. library() solo para here y fs (uso
# intensivo).
# ----------------------------------------------------------------------------

library(here)
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
source(here::here("10_utils", "10_utils.R"))          # fila_con_resultado(), marca_presente() (D36-1)
source(here::here("10_utils", "10_bases_simce.R"))    # bases_historicas_simce(), leer_base_simce() (D40-1)
library(fs)


# ============================================================================
# Bloque 0 — Mapa RBD → cod_com_rbd canónico (para anomalía A3)
# ============================================================================
# Algunos xlsx (2015/2m, 2015/4b y 2017/4b) traen cod_com_rbd con basura:
# códigos de 1-2 dígitos en vez del formato canónico 4-5 dígitos. Se recupera
# el código correcto vía join contra el directorio oficial (corte 2025, D39-1).
# Asunción: un RBD no cambia de comuna entre años (general, no validado).

message("[0] Cargando mapa RBD → cod_com_rbd desde directorio oficial...")

dir_oficial <- leer_directorio(c("rbd", "cod_com_rbd", "cod_depe2"))

mapa_rbd_comuna <- setNames(dir_oficial$cod_com_rbd, dir_oficial$rbd)

# Mapa RBD → COD_DEPE2 (dependencia agrupada):
#   1: Municipal  2: Part. Subvencionado  3: Part. Pagado
#   4: Corp. Admin. Delegada             5: Servicio Local de Educación
mapa_rbd_depe2 <- setNames(dir_oficial$cod_depe2, dir_oficial$rbd)

message(sprintf("    OK: %d RBDs en el mapa (comuna + depe2).", length(mapa_rbd_comuna)))


# ============================================================================
# Bloque 0b — Mapping pre-Ñuble (anomalía A4)
# ============================================================================
# Antes de septiembre 2017 (Ley 21.033), las 21 comunas de la actual
# Región de Ñuble (16) eran parte de la Región del Bío Bío (8) con
# códigos 8401-8421. Desde 2018 se identifican como 16101-16207.
# Las bases Simce de 2013, 2014, 2016 y 2017 traen los códigos antiguos.
# Decisión metodológica (A4): retroaplicar el código nuevo en todos los
# años para preservar series históricas sin saltos.

mapa_pre_nuble <- c(
  "8401" = "16101",  # CHILLÁN
  "8402" = "16102",  # BULNES
  "8403" = "16202",  # COBQUECURA
  "8404" = "16203",  # COELEMU
  "8405" = "16302",  # COIHUECO
  "8406" = "16103",  # CHILLÁN VIEJO
  "8407" = "16104",  # EL CARMEN
  "8408" = "16204",  # NINHUE
  "8409" = "16303",  # ÑIQUÉN
  "8410" = "16105",  # PEMUCO
  "8411" = "16106",  # PINTO
  "8412" = "16205",  # PORTEZUELO
  "8413" = "16107",  # QUILLÓN
  "8414" = "16201",  # QUIRIHUE
  "8415" = "16206",  # RANQUIL (era RÁNQUIL pre-2018)
  "8416" = "16301",  # SAN CARLOS
  "8417" = "16304",  # SAN FABIÁN
  "8418" = "16108",  # SAN IGNACIO
  "8419" = "16305",  # SAN NICOLÁS
  "8420" = "16207",  # TREHUACO (era TREGUACO pre-2018)
  "8421" = "16109"   # YUNGAY
)

message(sprintf("    Mapa pre-Ñuble cargado: %d comunas.", length(mapa_pre_nuble)))


# ============================================================================
# Bloque 1 — Manifiesto de archivos esperados
# ============================================================================

message("[1] Construyendo manifiesto de bases...")

niveles <- c("2m", "4b")

# Los años no son un literal: salen de los nombres de archivo de cada nivel
# (D35-19), para que una base nueva de la Agencia entre sin editar código. La
# serie empieza en ANIO_INICIO y no tiene aplicación en ANIOS_SIN_SIMCE, las dos
# constantes de 10_utils/10_configuracion.R (encargo s35l, Q-75); la validación
# de abajo detiene el build si los años de los archivos no forman una serie
# coherente.

# Patrón de nombre: simce<nivel><anio>_rbd_<estado>.xlsx
patron_archivo <- "^simce(2m|4b)(\\d{4})_rbd_(final|preliminar)\\.xlsx$"

manifiesto <- purrr::map_dfr(niveles, function(nv) {
  paths <- fs::dir_ls(
    here::here("20_insumos", "simce", nv),
    glob = "*.xlsx"
  )
  nombres <- basename(paths)
  m <- regmatches(nombres, regexec(patron_archivo, nombres))

  tibble::tibble(
    path    = as.character(paths),
    archivo = nombres,
    nivel   = vapply(m, function(x) if (length(x) >= 2) x[2] else NA_character_,
                     character(1)),
    anio    = vapply(m, function(x) if (length(x) >= 3) as.integer(x[3]) else NA_integer_,
                     integer(1)),
    estado  = vapply(m, function(x) if (length(x) >= 4) x[4] else NA_character_,
                     character(1))
  )
})

# Validar que parse fue exitoso para todos.
stopifnot(
  "Algún xlsx no cumple el patrón simce<nivel><anio>_rbd_<estado>.xlsx" =
    !any(is.na(manifiesto$nivel) | is.na(manifiesto$anio))
)

# Las bases de ANIOS_HISTORICOS (D40-2), comprobadas con su md5. Son finales.
manifiesto <- dplyr::bind_rows(
  bases_historicas_simce(ANIOS_HISTORICOS) |>
    dplyr::transmute(path = .data$ruta, .data$archivo, .data$nivel, .data$anio, estado = "final"),
  manifiesto
)

# Validar los años de los archivos (D35-19). En cada nivel: un archivo por año,
# ningún año anterior a ANIO_INICIO ni de ANIOS_SIN_SIMCE, y ningún hueco entre
# el primer y el último año fuera de ANIOS_SIN_SIMCE. Después, entre niveles:
# los mismos años en los dos. Por último, la serie de cada nivel empieza en
# ANIO_INICIO (Q-74).
anios_por_nivel <- lapply(
  setNames(niveles, niveles),
  function(nv) sort(manifiesto$anio[manifiesto$nivel == nv])
)
if (length(unlist(anios_por_nivel)) == 0L) {
  stop("No hay xlsx Simce en 20_insumos/simce/{2m,4b}/")
}
for (nv in niveles) {
  anios_nv <- anios_por_nivel[[nv]]
  repetidos <- unique(anios_nv[duplicated(anios_nv)])
  if (length(repetidos) > 0) {
    stop(sprintf("Nivel %s: más de un archivo para los años %s (%s)",
                 nv, paste(repetidos, collapse = ", "),
                 paste(manifiesto$archivo[manifiesto$nivel == nv &
                                            manifiesto$anio %in% repetidos],
                       collapse = ", ")))
  }
  sobran <- anios_nv[anios_nv < ANIO_INICIO | anios_nv %in% ANIOS_SIN_SIMCE]
  if (length(sobran) > 0) {
    stop(sprintf("Nivel %s: años inesperados %s",
                 nv, paste(sobran, collapse = ", ")))
  }
  if (length(anios_nv) > 0) {
    faltan <- setdiff(seq(min(anios_nv), max(anios_nv)),
                      c(anios_nv, ANIOS_SIN_SIMCE))
    if (length(faltan) > 0) {
      stop(sprintf("Nivel %s: faltan años %s",
                   nv, paste(faltan, collapse = ", ")))
    }
  }
}
for (nv in niveles) {
  otros <- setdiff(niveles, nv)
  faltan <- setdiff(unlist(anios_por_nivel[otros]), anios_por_nivel[[nv]])
  if (length(faltan) > 0) {
    stop(sprintf("Nivel %s: faltan años %s, que tiene el nivel %s",
                 nv, paste(sort(unique(faltan)), collapse = ", "),
                 paste(otros, collapse = ", ")))
  }
}
# Inicio de la serie (Q-74): sin esta regla, si faltaran los primeros años en los
# dos niveles, el build pasaría con un rango más corto (sin 2014, 2015–2025). Va
# después de la comparación entre niveles, para que un año que falta en un solo
# nivel conserve el mensaje de esa regla.
for (nv in niveles) {
  anios_nv <- anios_por_nivel[[nv]]
  faltan <- setdiff(seq(ANIO_INICIO, min(anios_nv)),
                    c(anios_nv, ANIOS_SIN_SIMCE))
  if (length(faltan) > 0) {
    stop(sprintf("Nivel %s: la serie empieza en %d y no en ANIO_INICIO (%d); faltan años %s",
                 nv, min(anios_nv), ANIO_INICIO, paste(faltan, collapse = ", ")))
  }
}

message(sprintf("    OK: %d archivos detectados (%d por nivel), años %s.",
                nrow(manifiesto), nrow(manifiesto) / length(niveles),
                paste(anios_por_nivel[[1]], collapse = ", ")))


# ============================================================================
# Bloque 2 — Helper: extraer formato largo para una prueba
# ============================================================================

# Extrae las columnas base (rbd, nom_rbd, comuna y GSE) y las de la prueba, y asigna prueba="lect" o "mate".
# La marca es la que la Agencia muestra junto al resultado por estándar (D40-6). En
# 2014 la base trae dos columnas: marca_eda_<prueba><nivel>_rbd, que solo dice por
# qué falta un resultado, y marca_<prueba><nivel>_rbd, que en los informes de la
# Agencia acompaña al puntaje y también a los estándares. Se usa la primera si la
# fila la trae y, si no, la segunda, que es la única desde 2015.
extraer_prueba <- function(df_raw, nivel, prueba) {
  sufijo <- paste0(prueba, nivel)  # p. ej. "lect2m" o "mate4b"

  col_nalu  <- paste0("nalu_",         sufijo, "_rbd")
  col_ade   <- paste0("palu_eda_ade_", sufijo, "_rbd")
  col_ele   <- paste0("palu_eda_ele_", sufijo, "_rbd")
  col_ins   <- paste0("palu_eda_ins_", sufijo, "_rbd")
  col_marca <- paste0("marca_",        sufijo, "_rbd")
  col_marca_eda <- paste0("marca_eda_", sufijo, "_rbd")
  marca <- as.character(df_raw[[col_marca]])
  if (col_marca_eda %in% names(df_raw)) {
    marca <- dplyr::coalesce(as.character(df_raw[[col_marca_eda]]), marca)
  }

  # Coerción defensiva: si el valor viene con coma decimal, normalizar
  # antes de as.numeric/as.integer.
  to_num <- function(x) {
    suppressWarnings(as.numeric(gsub(",", ".", as.character(x), fixed = TRUE)))
  }

  tibble::tibble(
    rbd          = as.character(df_raw$rbd),
    nom_rbd      = as.character(df_raw$nom_rbd),
    cod_com_rbd  = as.character(df_raw$cod_com_rbd),
    nom_com_rbd  = as.character(df_raw$nom_com_rbd),
    cod_grupo    = as.character(df_raw$cod_grupo),
    nalu         = as.integer(to_num(df_raw[[col_nalu]])),
    palu_eda_ade = to_num(df_raw[[col_ade]]),
    palu_eda_ele = to_num(df_raw[[col_ele]]),
    palu_eda_ins = to_num(df_raw[[col_ins]]),
    marca        = marca,
    prueba       = prueba
  )
}


# Código del motivo de simbología a partir de la marca (D36-1 punto 2). Un
# código numérico leído como "2.0" pasa a "2"; los textos literales de las
# bases antiguas pasan a su código con CODIGOS_LITERALES_SIMBOLOGIA y, en 2014,
# con lo que cambia CODIGOS_LITERALES_2014 (D40-6).
codigo_simbologia <- function(marca, anio) {
  m <- sub("^([0-9]+)\\.0+$", "\\1", trimws(as.character(marca)))
  literales <- CODIGOS_LITERALES_SIMBOLOGIA
  if (anio == 2014L) literales[names(CODIGOS_LITERALES_2014)] <- CODIGOS_LITERALES_2014
  literal <- unname(literales[m])
  ifelse(is.na(literal), m, literal)
}


# Marcas de 2° medio de 2018 (D40-7). La base no las trae: salen de
# ARCHIVO_MARCAS_2018, con el signo que la ficha de la Agencia pone a cada
# resultado que la base señala en marcadif_<prueba>2m_rbd. Recibe la base cruda y
# su formato largo, y devuelve la marca de cada fila. Las filas sin resultado
# conservan la de la base, que dice por qué falta. Se detiene si la base trae marcas
# en un resultado, si el archivo no cubre exactamente los que señala la base, si un
# signo no tiene código o si el porcentaje leído no es el de la base.
marcas_2018 <- function(df_raw, df_largo,
                        ruta = here::here("20_insumos", "auxiliares", ARCHIVO_MARCAS_2018)) {
  if (!file.exists(ruta)) stop("No existe ", basename(ruta), ". Ver manifiesto_insumos.md.")
  leidas <- utils::read.table(ruta, sep = ";", header = TRUE, quote = "", comment.char = "", encoding = "UTF-8",
                              colClasses = c(pct_adecuado = "numeric", rbd = "character", prueba = "character",
                                             signo = "character", fuente = "character"))
  llave <- paste(df_largo$rbd, df_largo$prueba)
  llave_leida <- paste(leidas$rbd, leidas$prueba)
  marcadif <- c(as.character(df_raw$marcadif_lect2m_rbd), as.character(df_raw$marcadif_mate2m_rbd))
  con_resultado <- fila_con_resultado(df_largo$palu_eda_ade, df_largo$palu_eda_ele, df_largo$palu_eda_ins)
  senalada <- con_resultado & marcadif %in% CODIGO_MARCADIF_2018
  fila <- match(llave_leida, llave)
  problemas <- c(
    "la base de 2018 de 2° medio trae marcas en resultados" = any(con_resultado & marca_presente(df_largo$marca)),
    "hay resultados repetidos" = anyDuplicated(llave_leida) > 0,
    "no cubre exactamente los resultados que señala la base" = !setequal(llave_leida, llave[senalada]),
    "hay un signo sin código" = !all(leidas$signo %in% names(CODIGOS_SIGNO_AGENCIA)),
    "un porcentaje no es el de la base" = !isTRUE(all(abs(leidas$pct_adecuado - df_largo$palu_eda_ade[fila]) < MEDIO_DECIMO_PCT))
  )
  if (any(problemas)) {
    stop(sprintf("%s: %s", ARCHIVO_MARCAS_2018, paste(names(problemas)[problemas], collapse = "; ")))
  }
  marca <- df_largo$marca
  marca[fila] <- unname(CODIGOS_SIGNO_AGENCIA[leidas$signo])
  marca
}


# ============================================================================
# Bloque 3 — Función principal: leer y normalizar una base
# ============================================================================

leer_una_base <- function(path, nivel, anio, estado, archivo) {

  df_raw <- if (anio %in% ANIOS_HISTORICOS) leer_base_simce(path) else readxl::read_excel(path)

  # Normalizar nombres: minúsculas + trim. Los nombres SIMCE son ASCII puros,
  # no hay problema de encoding.
  names(df_raw) <- trimws(tolower(names(df_raw)))

  # --- Anomalía A1: 2018/4b usa sufijos _2m_ en lugar de _4b_ ---
  if (anio == 2018L && nivel == "4b") {
    names(df_raw) <- gsub("_2m_", "_4b_", names(df_raw), fixed = TRUE)
  }

  # --- Anomalía A5: 2013 trae los estándares con el sufijo 6b en los dos niveles ---
  if (anio == 2013L) {
    names(df_raw) <- sub("^(palu_eda_(ade|ele|ins)_(lect|mate))6b_rbd$", paste0("\\1", nivel, "_rbd"), names(df_raw))
  }

  # --- Validación de columnas requeridas para este nivel ---
  cols_base <- c("rbd", "nom_rbd", "cod_com_rbd", "nom_com_rbd", "cod_grupo")
  cols_por_prueba <- c(
    paste0("nalu_lect", nivel, "_rbd"),
    paste0("nalu_mate", nivel, "_rbd"),
    paste0("palu_eda_ade_lect", nivel, "_rbd"),
    paste0("palu_eda_ade_mate", nivel, "_rbd"),
    paste0("palu_eda_ele_lect", nivel, "_rbd"),
    paste0("palu_eda_ele_mate", nivel, "_rbd"),
    paste0("palu_eda_ins_lect", nivel, "_rbd"),
    paste0("palu_eda_ins_mate", nivel, "_rbd"),
    paste0("marca_lect", nivel, "_rbd"),
    paste0("marca_mate", nivel, "_rbd")
  )
  cols_requeridas <- c(cols_base, cols_por_prueba)
  faltan <- setdiff(cols_requeridas, names(df_raw))
  if (length(faltan) > 0) {
    stop(sprintf(
      "Faltan columnas en %s: %s",
      archivo, paste(faltan, collapse = ", ")
    ))
  }

  # --- Normalizar cod_grupo a códigos "1".."5" ---
  # Años antiguos (2013-2017 según nivel) traen literales "Bajo".."Alto".
  # Mapeo al código numérico canónico para preservar comparabilidad
  # longitudinal (regla R1: GSE indexado a [anio + nivel + rbd]).
  cod_grupo_chr <- as.character(df_raw$cod_grupo)
  df_raw$cod_grupo <- dplyr::case_when(
    cod_grupo_chr == "Bajo"       ~ "1",
    cod_grupo_chr == "Medio bajo" ~ "2",
    cod_grupo_chr == "Medio"      ~ "3",
    cod_grupo_chr == "Medio alto" ~ "4",
    cod_grupo_chr == "Alto"       ~ "5",
    TRUE                          ~ cod_grupo_chr
  )

  # --- Anomalía A3: cod_com_rbd con formato no canónico ---
  # En 2015/2m, 2015/4b y 2017/4b la columna trae valores de 1-2 dígitos
  # en lugar de los códigos canónicos de 4-5 dígitos. Se recupera desde el
  # mapa RBD → comuna del directorio oficial 2025.
  cod_com_chr <- as.character(df_raw$cod_com_rbd)
  prop_cortos <- mean(nchar(cod_com_chr) < 4, na.rm = TRUE)
  if (!is.nan(prop_cortos) && prop_cortos > 0.5) {
    rbd_chr <- as.character(df_raw$rbd)
    cod_com_recuperado <- unname(mapa_rbd_comuna[rbd_chr])
    n_recuperados <- sum(!is.na(cod_com_recuperado))
    message(sprintf(
      "    A3: %s tiene cod_com_rbd anómalo (%.0f%% < 4 dígitos). Recuperados %d/%d (%.1f%%) desde directorio.",
      archivo, 100 * prop_cortos,
      n_recuperados, nrow(df_raw),
      100 * n_recuperados / nrow(df_raw)
    ))
    df_raw$cod_com_rbd <- cod_com_recuperado
  }

  # --- Anomalía A4: cod_com_rbd pre-Ñuble ---
  # Códigos 8401-8421 (Ñuble cuando era provincia de Bío Bío) se remapean
  # a 16101-16207 para coherencia con la geografía actual.
  # Importante: cod_com_rbd viene como double desde readxl. Convertir a
  # character antes de indexar el mapa nombrado (sino R indexa por posición
  # y devuelve NA).
  cod_com_chr_a4 <- as.character(df_raw$cod_com_rbd)
  cod_com_pre_nuble <- cod_com_chr_a4 %in% names(mapa_pre_nuble)
  n_pre_nuble <- sum(cod_com_pre_nuble, na.rm = TRUE)
  if (n_pre_nuble > 0) {
    message(sprintf(
      "    A4: %s tiene %d RBDs con cod_com_rbd pre-Ñuble. Remapeando a 16xxx.",
      archivo, n_pre_nuble
    ))
    # Asignación: si df_raw$cod_com_rbd es numérico, la coerción implícita
    # convertirá el vector a character (los códigos quedarán como string).
    df_raw$cod_com_rbd <- cod_com_chr_a4
    df_raw$cod_com_rbd[cod_com_pre_nuble] <- unname(
      mapa_pre_nuble[cod_com_chr_a4[cod_com_pre_nuble]]
    )
  }

  # --- Cross-check: año interno vs año del nombre de archivo ---
  if ("agno" %in% names(df_raw)) {
    agnos_internos <- unique(as.integer(df_raw$agno))
    agnos_internos <- agnos_internos[!is.na(agnos_internos)]
    if (length(agnos_internos) == 1 && agnos_internos != anio) {
      warning(sprintf(
        "%s: año interno (%d) difiere del nombre (%d).",
        archivo, agnos_internos, anio
      ))
    }
  }

  # --- Construir formato largo: lect + mate ---
  df_lect <- extraer_prueba(df_raw, nivel, "lect")
  df_mate <- extraer_prueba(df_raw, nivel, "mate")
  df_largo <- dplyr::bind_rows(df_lect, df_mate)

  # --- Anomalía A6: 2018/2m no trae las marcas de la Agencia (D40-7) ---
  if (anio == 2018L && nivel == "2m") df_largo$marca <- marcas_2018(df_raw, df_largo)

  # --- Columnas constantes del archivo ---
  df_largo$anio       <- as.integer(anio)
  df_largo$nivel      <- nivel
  df_largo$preliminar <- (estado == "preliminar")

  # --- cod_depe2: join desde mapa RBD → dependencia agrupada ---
  # El directorio 2025 es la fuente de verdad; RBDs sin match quedan NA.
  df_largo$cod_depe2 <- unname(mapa_rbd_depe2[df_largo$rbd])

  # --- Simbología adicional (D36-1) ---
  # Fila con resultado por estándar y marca de la Agencia. El código tiene que
  # tener su motivo en MOTIVOS_SIMBOLOGIA, el de su año (D40-3): uno nuevo
  # detiene el build.
  df_largo$simbologia <- fila_con_resultado(
    df_largo$palu_eda_ade, df_largo$palu_eda_ele, df_largo$palu_eda_ins
  ) & marca_presente(df_largo$marca)
  df_largo$cod_simbologia <- ifelse(
    df_largo$simbologia, codigo_simbologia(df_largo$marca, anio), NA_character_
  )
  sin_motivo <- setdiff(
    unique(clave_motivo_simbologia(df_largo$cod_simbologia, anio)[df_largo$simbologia]),
    names(MOTIVOS_SIMBOLOGIA)
  )
  if (length(sin_motivo) > 0) {
    stop(sprintf(
      "%s: código(s) de simbología sin motivo en MOTIVOS_SIMBOLOGIA (10_configuracion.R): %s",
      archivo, paste(sin_motivo, collapse = ", ")
    ))
  }

  # Orden de columnas final.
  df_largo <- df_largo[, c(
    "anio", "nivel", "prueba", "rbd", "nom_rbd",
    "cod_com_rbd", "nom_com_rbd", "cod_grupo", "cod_depe2",
    "nalu", "palu_eda_ade", "palu_eda_ele", "palu_eda_ins", "marca", "preliminar",
    "simbologia", "cod_simbologia"
  )]

  df_largo
}


# ============================================================================
# Bloque 4 — Iterar sobre los archivos del manifiesto
# ============================================================================

message(sprintf("[2] Procesando %d bases...", nrow(manifiesto)))

df_simce_rbd <- purrr::pmap_dfr(
  manifiesto,
  function(path, archivo, nivel, anio, estado) {
    df <- leer_una_base(path, nivel, anio, estado, archivo)
    message(sprintf(
      "    %s%d/%s — %d filas (%d rbds × 2 pruebas)",
      ifelse(estado == "preliminar", "*", " "),
      anio, nivel, nrow(df), nrow(df) / 2L
    ))
    df
  }
)


# ============================================================================
# Bloque 5 — Validaciones globales
# ============================================================================

message("[3] Validaciones globales...")

# 5.1 — cod_grupo dentro del rango esperado.
valores_gse <- unique(df_simce_rbd$cod_grupo)
valores_gse_validos <- c("1", "2", "3", "4", "5", NA)
valores_anomalos <- setdiff(valores_gse, valores_gse_validos)
if (length(valores_anomalos) > 0) {
  warning(sprintf(
    "cod_grupo con valores inesperados: %s (esperados: 1-5 o NA).",
    paste(valores_anomalos, collapse = ", ")
  ))
  tbl_anomalos <- dplyr::count(
    df_simce_rbd[df_simce_rbd$cod_grupo %in% valores_anomalos, ],
    anio, nivel, cod_grupo
  )
  message("    Detalle de cod_grupo anómalos:")
  print(tbl_anomalos)
} else {
  message("    OK: cod_grupo ∈ {1..5, NA}.")
}

# 5.2 — Cada (anio, nivel, rbd) debe tener exactamente 2 filas (lect+mate).
filas_por_rbd <- dplyr::count(df_simce_rbd, anio, nivel, rbd, name = "n_filas")
rbds_anomalos <- filas_por_rbd[filas_por_rbd$n_filas != 2L, ]
if (nrow(rbds_anomalos) > 0) {
  warning(sprintf(
    "%d (anio,nivel,rbd) con != 2 filas. Muestra:",
    nrow(rbds_anomalos)
  ))
  print(utils::head(rbds_anomalos, 10))
} else {
  message("    OK: cada (anio, nivel, rbd) tiene exactamente 2 filas (lect+mate).")
}

# 5.3 — Conteo de NAs en columnas críticas.
message("    NAs por columna crítica:")
for (col in c("nalu", "palu_eda_ade", "marca", "cod_grupo", "cod_depe2")) {
  n_na <- sum(is.na(df_simce_rbd[[col]]))
  message(sprintf("      %-15s %6d NAs (%.1f%%)",
                  col, n_na, 100 * n_na / nrow(df_simce_rbd)))
}


# ============================================================================
# Bloque 6 — Escritura del parquet
# ============================================================================

message("[4] Escribiendo simce_rbd.parquet...")

ruta_salida <- here::here("40_salidas", "intermedios", "simce_rbd.parquet")
arrow::write_parquet(df_simce_rbd, ruta_salida)

message(sprintf("    OK: %d filas escritas en %s.",
                nrow(df_simce_rbd),
                fs::path_rel(ruta_salida, here::here())))


# ============================================================================
# Bloque 7 — Resumen final
# ============================================================================

message("")
message("=== Resumen filas por (anio × nivel × prueba) ===")
resumen <- df_simce_rbd |>
  dplyr::count(anio, nivel, prueba, name = "n_rbds") |>
  dplyr::arrange(nivel, anio, prueba)
print(resumen, n = Inf)

message("")
message(sprintf(
  "31_leer_normalizar.R: OK. Total %d filas en simce_rbd.parquet (17 columnas).",
  nrow(df_simce_rbd)
))
