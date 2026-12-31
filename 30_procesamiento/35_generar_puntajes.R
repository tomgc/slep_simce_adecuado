# 35_generar_puntajes.R
# Copyright 2026 Tomás Ignacio González Cifuentes — SLEP Costa Central
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#     http://www.apache.org/licenses/LICENSE-2.0
#
# ----------------------------------------------------------------------------
# Producto de puntajes promedio Simce por establecimiento, para
# slep_ficha_establecimiento (D40-1). No va al sitio, y no lee ni escribe los
# resultados por estándar de aprendizaje (simce_rbd.parquet).
#
# Insumos: las bases por establecimiento de la Agencia. Las de 1998 a 2013, de
# bases_historicas_simce(); las de 2014 en adelante, de 20_insumos/simce/.
#
# Salidas, en 40_salidas/intermedios/:
#   simce_puntaje_rbd.parquet        una fila por rbd × anio × nivel × prueba
#   simce_puntaje_rbd_registro.csv   filas, bases, apartados y md5 del parquet,
#                                    para la copia verificada de la ficha
#
# Esquema (15 columnas; todo como lo publica la Agencia, salvo las tres con *):
#   rbd, nivel, prueba  character  la llave, con anio; nivel "4b" o "2m"
#   anio                integer
#   nalu                integer    evaluados; NA hasta 2003, que no se publican
#   prom                double     promedio. Un 0 es relleno, no un puntaje
#   marca               character  marca del promedio: el texto o el código del año
#   marca_comun *       logical    TRUE si la base trae una sola marca para las
#                                  dos pruebas
#   dif, difgru         double     diferencia con la evaluación anterior y con el
#                                  mismo grupo socioeconómico
#   sigdif, siggru      character  su significancia, en palabras o en código
#   sigdif_cod *, siggru_cod *  integer  la misma, como -1, 0 o 1
#   marcadif            character  marca de la diferencia con la evaluación anterior
#
# Uso:
#   source(here::here("30_procesamiento", "35_generar_puntajes.R"))
# ----------------------------------------------------------------------------

library(here)
source(here::here("10_utils", "10_configuracion.R"))  # guarda de locale UTF-8 (POLITICA 5.2bis)
source(here::here("10_utils", "10_bases_simce.R"))
source(here::here("10_utils", "10_puntajes.R"))

message("[1] Bases Simce por establecimiento...")

# Las del repositorio, con el mismo patrón de nombre del paso 31.
PATRON_BASE_PROPIA <- "^simce(2m|4b)([0-9]{4})_rbd_(final|preliminar)[.]xlsx$"
rutas_propias <- list.files(here::here("20_insumos", "simce"), pattern = PATRON_BASE_PROPIA,
                            recursive = TRUE, full.names = TRUE)
bases_simce <- rbind(
  bases_historicas_simce(),
  data.frame(ruta = rutas_propias, archivo = basename(rutas_propias),
             nivel = sub(PATRON_BASE_PROPIA, "\\1", basename(rutas_propias)),
             anio  = as.integer(sub(PATRON_BASE_PROPIA, "\\2", basename(rutas_propias))))
)
stopifnot(
  "No hay bases en 20_insumos/simce/" = length(rutas_propias) > 0L,
  "Hay más de una base para el mismo nivel y año" =
    anyDuplicated(bases_simce[c("nivel", "anio")]) == 0L
)
message(sprintf("    OK: %d bases, de %d a %d.", nrow(bases_simce), min(bases_simce$anio), max(bases_simce$anio)))

message("[2] Armando los puntajes...")

puntajes <- armar_puntajes(lapply(seq_len(nrow(bases_simce)), function(i) {
  puntajes_de_base(leer_base_simce(bases_simce$ruta[i]), bases_simce$nivel[i], bases_simce$anio[i])
}))

message("[3] Escribiendo simce_puntaje_rbd.parquet y su registro...")

ruta_puntajes <- here::here("40_salidas", "intermedios", "simce_puntaje_rbd.parquet")
arrow::write_parquet(puntajes$puntajes, ruta_puntajes)
utils::write.csv(
  data.frame(archivo = basename(ruta_puntajes), filas = nrow(puntajes$puntajes), bases = nrow(bases_simce),
             apartados = nrow(puntajes$apartados), md5 = unname(tools::md5sum(ruta_puntajes))),
  here::here("40_salidas", "intermedios", "simce_puntaje_rbd_registro.csv"),
  row.names = FALSE, quote = FALSE
)

message(sprintf(
  "35_generar_puntajes.R: OK. %d filas de %d bases; %d establecimientos y año apartados por traer varias filas.",
  nrow(puntajes$puntajes), nrow(bases_simce), nrow(puntajes$apartados)
))
