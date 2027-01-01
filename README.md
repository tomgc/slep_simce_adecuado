# slep_simce_adecuado

Motor de comparación de resultados Simce por estándares de aprendizaje,
con foco en el % ponderado de estudiantes en nivel **Adecuado**, con opción de
desglosar la barra en los tres estándares (Adecuado / Elemental / Insuficiente).

Productos finales: dos archivos HTML standalone (JSON embebido, sin carga por
red) que el pipeline escribe en `40_salidas/` y que se publican en `docs/`:

- `motor_comparacion.html` (publicado como `docs/index.html`): el motor, que
  permite comparar entre comunas, SLEPs, regiones, establecimientos y el nivel
  nacional, y que trae la pestaña «Avances y alertas» del país, de una región,
  de un SLEP o de una comuna (D37-9).
- `trayectorias_traspasos.html` (publicado como `docs/trayectorias.html`): la
  vista de trayectorias de los Servicios Locales.

GitHub Pages sirve `docs/` en https://tomgc.github.io/slep_simce_adecuado/.

Además, el pipeline produce los puntajes promedio Simce por establecimiento
desde 1998 (`simce_puntaje_rbd.parquet`), que copia el proyecto
`slep_ficha_establecimiento`. No van al sitio (D40-1).

## Stack

- R (Positron como entorno), con los paquetes fijados en `renv.lock` (`renv`).
- Lectura de xlsx: `readxl`.
- Almacenamiento intermedio: `arrow` (parquet).
- Manipulación: `dplyr`, `tidyr`, `purrr`.
- Rutas: `here`.
- JSON: `jsonlite`.
- Páginas: React y ReactDOM 18.3.1, D3 v7.9.0 y pako 2.1.0, vendorizados en
  `10_utils/` e incrustados en el motor. El JSX del motor se transpila en el
  build con Babel 7.29.0 dentro de `V8`, y `openssl` verifica el sha384 de
  React, ReactDOM y Babel. Las dos páginas incrustan la tipografía gobCL (ver
  `NOTICE`).
- Baterías de verificación: `chromote` con Google Chrome.

## Estructura

```
00_build.R                       # Orquestador del pipeline
00_escanear_proyecto.R           # Escáner canónico de estructura
10_utils/
  10_configuracion.R             # Guarda de locale, insumos, directorio oficial y años de la serie
  10_leer_canonico.R             # Ruta del espacio común de datos (copia de herramientas_dev)
  10_locale.R                    # Guarda de locale UTF-8
  10_utils.R                     # Funciones reutilizables
  10_html.R                      # Utilidades de los generadores de HTML (pasos 33 y 36)
  10_postergaciones.R            # Comunas que postergaron su traspaso a un SLEP (D39-2)
  10_bases_simce.R               # Dónde están las bases Simce de 1998 a 2013 y cómo se leen (D40-1)
  10_puntajes.R                  # Puntajes promedio para la ficha de establecimiento (D40-1)
  10_alertas.R                   # Reglas y cifras de «Avances y alertas» (D37-9)
  10_validar_portabilidad.R      # Validador de portabilidad (lo corre 00_build.R)
  d3.min.js                      # D3 v7 minificado (incrustado en el motor)
  pako.min.js                    # pako (descomprime el JSON del motor)
  react.production.min.js        # React 18 (incrustado en el motor)
  react-dom.production.min.js    # ReactDOM 18 (incrustado en el motor)
  babel.min.js                   # Babel (transpila el JSX en el build)
  fuentes/                       # Tipografía gobCL (ver NOTICE)
20_insumos/
  simce/4b/                      # xlsx por año (4° Básico)
  simce/2m/                      # xlsx por año (2° Medio)
  auxiliares/                    # directorio de SLEP, marcas de 2018, caracterización, glosas, etc.
30_procesamiento/
  30_construir_auxiliares.R      # Insumos auxiliares -> parquets de catálogo
  31_leer_normalizar.R           # Bases Simce -> simce_rbd.parquet
  32_agregar_comunal.R           # Agregación comuna × GSE × dependencia × prueba × nivel × año
  33_generar_html.R              # JSON + motor_comparacion.html
  33_motor_template.html         # Plantilla React/D3 del motor
  33_fragmento_sitio.html        # Encabezado y menú comunes de las dos páginas
  33_verificar_motor.R           # Batería del motor
  34_historico_pct_adecuado_costa_central.R  # Histórico de Costa Central (no lo corre 00_build.R)
  35_generar_puntajes.R          # Bases Simce -> simce_puntaje_rbd.parquet, para la ficha (D40-1)
  36_funciones_trayectorias.R    # Funciones de la vista de trayectorias
  36_generar_trayectorias.R      # Datos + trayectorias_traspasos.html
  36_trayectorias_template.html  # Plantilla de la vista
  36_verificar_trayectorias.R    # Batería de la vista
40_salidas/
  intermedios/                   # parquets generados (no versionados)
  motor_comparacion.html         # Producto final (no versionado)
  trayectorias_traspasos.html    # Producto final de la vista (no versionado)
  historico_pct_adecuado_costa_central.xlsx  # Salida del paso 34
50_documentacion/
docs/                            # Lo publicado en GitHub Pages
  index.html                     # Copia de 40_salidas/motor_comparacion.html
  trayectorias.html              # Copia de 40_salidas/trayectorias_traspasos.html
```

## Datos de entrada

Los xlsx de Simce provienen del portal
[informacionestadistica.agenciaeducacion.cl](https://informacionestadistica.agenciaeducacion.cl)
y, desde 2014, se versionan en el repo junto al código (son datos públicos,
< 25 MB en total).

Las bases de **1998 a 2013** no están en el repositorio: se leen de la carpeta de
datos de `slep_ficha_establecimiento`, donde ya están, y cada una se comprueba con su
md5 (`10_utils/10_bases_simce.R`, decisión D40-1,
[`20261230_decision_puntajes_y_bases_historicas.md`](50_documentacion/activa/decisiones/20261230_decision_puntajes_y_bases_historicas.md)).
Las dos de 2013 traen los estándares y entran a las páginas (D40-2); todas entran a
los puntajes. Es provisorio: cuando estén en `_canonico`, se leen de ahí. Fuera del
equipo se bajan del mismo portal.

El **directorio oficial MINEDUC** no está en el repositorio: el archivo que se
publica trae la columna MRUN (RUN enmascarado de sostenedores persona natural), un
dato personal según la Ley 21.719 que el pipeline no utiliza. Los pasos 30 y 31 lo
leen de `_canonico`, el espacio común de bases públicas del Área de Monitoreo, en un
parquet que no trae esa columna ni el RUT del sostenedor (decisión D39-1,
[`20261229_decision_directorio_canonico.md`](50_documentacion/activa/decisiones/20261229_decision_directorio_canonico.md)).
`_canonico` está en el almacenamiento institucional del Servicio Local: fuera del
equipo se puede leer el código y usar las páginas publicadas, y para volver a
generarlas hay que descargar el directorio del portal de datos abiertos de MINEDUC y
adaptar `leer_directorio()` (`10_utils/10_configuracion.R`). Detalle en
[`50_documentacion/activa/gobernanza_datos.md`](50_documentacion/activa/gobernanza_datos.md).

## Cómo correr en una máquina nueva

1. Clonar el repo:
   ```bash
   git clone <url-del-repo>
   cd slep_simce_adecuado
   ```
2. Abrir `slep_simce_adecuado.Rproj` en Positron. Esto ancla `here::here()`
   a la raíz del proyecto automáticamente.
   Antes de la primera corrida, copiar la línea `LANG` de `.Renviron.example`
   al `.Renviron` que lee R (su ruta la da `path.expand("~/.Renviron")` en la
   consola de R; en Windows suele estar en la carpeta Documentos) y reiniciar R,
   para que arranque con locale UTF-8 (ver "Portabilidad cross-OS").
3. Declarar en ese mismo `.Renviron` la variable `WORKSPACE_DATA_ROOT`, con la
   carpeta que contiene `_canonico` (o `CANONICO_DATA_ROOT`, con la propia
   `_canonico`), y reiniciar R. Sin ella, el paso 30 se detiene (ver "Datos de
   entrada"). De la misma carpeta salen las bases Simce de 1998 a 2013, en
   `slep_ficha_establecimiento`; si están en otra parte, o si solo se declaró
   `CANONICO_DATA_ROOT`, se declara `SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT`.
4. Restaurar los paquetes de `renv.lock` (una sola vez; ver "Portabilidad
   cross-OS"):
   ```r
   renv::restore()
   ```
5. Correr el pipeline:
   ```r
   source("00_build.R")
   ```
6. Las dos salidas quedan en `40_salidas/motor_comparacion.html` y
   `40_salidas/trayectorias_traspasos.html`.
7. Verificarlas con las dos baterías, que terminan con código 0 solo si todas
   sus pruebas pasan (necesitan Google Chrome):
   ```bash
   Rscript 30_procesamiento/33_verificar_motor.R
   Rscript 30_procesamiento/36_verificar_trayectorias.R
   ```
8. Publicar: correr antes las dos baterías (decisión D35-21 en
   `50_documentacion/activa/decisiones/20260925_decision_cierre_pendientes_v34.md`)
   y copiar las dos salidas, íntegras, a `docs/index.html` y
   `docs/trayectorias.html` (procedimiento en
   `50_documentacion/activa/publicacion_github_pages.md`).

## Reglas de cálculo

- **Indicador principal:** % ponderado de estudiantes en nivel Adecuado.
- **Desglose opcional:** el motor puede mostrar los tres estándares apilados
  (Adecuado / Elemental / Insuficiente) mediante un toggle. Cada nivel se
  agrega con la misma ponderación y se redondea una sola vez, por su cuenta, desde
  el número de estudiantes: los tres pueden sumar 99,9% o 100,1%. Todo porcentaje
  se muestra con un decimal, como en la Agencia (D40-4 y D40-5,
  [`decisiones/20261231_decision_porcentajes_un_decimal.md`](50_documentacion/activa/decisiones/20261231_decision_porcentajes_un_decimal.md)).
- **Fórmula de agregación** (idéntica para los tres niveles):
  ```
  % nivel = sum(round(nalu * palu_eda_<nivel> / 100)) / sum(nalu) * 100
  ```
  donde `<nivel>` es `ade` (adecuado), `ele` (elemental) o `ins` (insuficiente).
- **Regla de inclusión (D36-1,
  [`decisiones/20261109_decision_inclusion_resultados_simbologia.md`](50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md)):**
  - Entra todo resultado por estándar que publica la Agencia: una fila
    establecimiento × prueba cuyos tres porcentajes existen y suman entre
    `SUMA_NIVELES_MIN` y `SUMA_NIVELES_MAX` (99 y 101,
    `10_utils/10_configuracion.R`), con o sin marca de la Agencia. Las
    filas con los tres porcentajes en 0 no son resultados y quedan fuera.
    También queda fuera un resultado de 2013, de 2° medio en Matemática,
    que suma 98,39 (D40-2).
  - La `marca` es la que la Agencia muestra junto al resultado por estándar
    (D40-6, [`decisiones/20261231_decision_marcas_2014.md`](50_documentacion/activa/decisiones/20261231_decision_marcas_2014.md)):
    `marca_eda_<prueba><nivel>_rbd` si esa fila la trae (existe solo en 2014) y,
    si no, `marca_<prueba><nivel>_rbd`. La base de 2° medio de 2018 no la trae:
    es el código del signo que muestra la Agencia, leído en su página (D40-7,
    [`decisiones/20261231_decision_marcas_2018.md`](50_documentacion/activa/decisiones/20261231_decision_marcas_2018.md)).
  - Una fila con resultado y `marca` es un **resultado con simbología
    adicional**: entra al cálculo, el motor la señala con «‡» y la casilla
    «Excluir resultados con simbología adicional» la quita y muestra su motivo
    (`MOTIVOS_SIMBOLOGIA`). En 2015 la Agencia no publicó el significado de sus
    códigos, y el motivo lo dice (D40-3,
    [`decisiones/20261230_decision_marcas_2015.md`](50_documentacion/activa/decisiones/20261230_decision_marcas_2015.md)).
  - El umbral de 10 evaluados (`UMBRAL_EVALUADOS`) es una aserción, no un
    filtro: el build se detiene si una fila con resultado trae menos.
  - La regla gobierna las filas para los tres niveles por igual, de modo que
    el % Adecuado es idéntico exista o no el desglose Elem/Insuf. La usan el
    motor y la vista de trayectorias.
- **Segmentación por GSE:** en la vista de comparación del motor, todo
  resultado se reporta por GSE (Bajo / Medio bajo / Medio / Medio alto / Alto).
  El panorama territorial del motor combina los cinco grupos en una sola
  distribución ("GSE combinado") y la vista de trayectorias ofrece, junto a cada
  grupo, "Todos los grupos"; las dos pantallas lo indican.
- **No se mezclan** pruebas (Lectura / Matemática) ni niveles (4B / 2M)
  entre sí en el motor. La vista de trayectorias ofrece además una serie que
  los combina ("Todas las pruebas y niveles"). Dos excepciones en «Avances y
  alertas» (D37-9): «Todos» junta niveles solo en conteos de establecimientos,
  siempre con su desglose por nivel, y la referencia nacional va por nivel; y el
  criterio usa las dos pruebas solo como condición (las dos bajo el percentil
  20), sin promediarlas.
- **Avances y alertas (D37-9):** el percentil es la posición del % Adecuado de
  un resultado entre los establecimientos del país de su mismo GSE, año, nivel
  y prueba. Foco de apoyo: Lectura y Matemática bajo el percentil 20. Alertas:
  crítica (foco de apoyo el último año y el anterior), alta (solo el último) y
  seguimiento (una prueba bajo el percentil 20). Avances, solo sin alerta y en
  este orden: salió del foco de apoyo, subió en su grupo (25 percentiles o más
  en las dos pruebas) y sobre su grupo (percentil 80 o más en las dos). La
  comuna, la región y el país cuentan todas las dependencias; un SLEP, los
  establecimientos de su lista. Las reglas y las cifras del resumen las calcula
  `10_utils/10_alertas.R` (prueba: `.tests_alertas()`); el motor solo las
  muestra. Detalle en
  [`decisiones/20261218_decision_avances_y_alertas.md`](50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md).
- **Vista de trayectorias:** usa la misma fórmula y los mismos filtros, y solo
  toma filas con los tres niveles publicados y una suma de niveles entre 99 y
  101. El referente municipal son los establecimientos con resultado en 2014,
  aunque la serie empiece en 2013 (D40-2,
  [`decisiones/20261230_decision_estandares_2013.md`](50_documentacion/activa/decisiones/20261230_decision_estandares_2013.md)).
- **Clasificación de dependencia (importante).** La dependencia de cada
  establecimiento es la **vigente** (del directorio oficial) y se aplica a toda
  la serie histórica. Un Servicio Local de Educación Pública (SLEP) agrupa a sus
  establecimientos también en los años previos a su traspaso, cuando la gestión
  era municipal; por eso las cifras anteriores al año de traspaso no son
  atribuibles a la gestión del SLEP. El motor lo advierte con un disclaimer en
  cada punto donde se selecciona dependencia SLEP.

## Responsabilidades por archivo

- **`00_build.R`**: orquesta el pipeline completo. Carga `10_configuracion.R`
  (guarda de locale) y `10_utils.R`, corre `validar_portabilidad()` (una falla
  crítica detiene el build) e invoca en orden los pasos 30, 31, 32, 33, 36 y 35 de
  `30_procesamiento/`.
- **`00_escanear_proyecto.R`**: genera el snapshot de estructura en
  `50_documentacion/estructura/` y auto-poda los snapshots antiguos (retiene 2).
- **`10_utils/10_configuracion.R`**: guarda de locale UTF-8, `ruta_insumos()`
  (los insumos propios viven en el repositorio), `leer_directorio()` con
  `ANIO_DIRECTORIO` (el directorio oficial, D39-1) y las constantes `ANIO_INICIO`,
  `ANIOS_HISTORICOS` y `ANIOS_SIN_SIMCE`. Lo cargan `00_build.R` y cada paso.
- **`10_utils/10_leer_canonico.R`**: resuelve la ruta de una base de `_canonico`
  desde su catálogo. Es copia idéntica de la de `herramientas_dev` y no se edita.
- **`10_utils/10_postergaciones.R`**: `aplicar_postergaciones()` corrige el año de
  traspaso de las comunas que lo postergaron después de la fecha del directorio de
  SLEP (D39-2) y se detiene si una fila sobra; `.tests_postergaciones()` lo prueba
  con casos escritos a mano. Lo usan los pasos 30 y 36.
- **`10_utils/10_bases_simce.R`**: `bases_historicas_simce()` encuentra las bases de
  1998 a 2013 y comprueba su md5, y `leer_base_simce()` lee una base como texto
  (D40-1). Lo usan los pasos 31 y 35 y la batería del motor.
- **`10_utils/10_puntajes.R`**: `armar_puntajes()` arma el producto de puntajes sin
  calcular ninguna diferencia ni significancia; `.tests_puntajes()` lo prueba con
  bases inventadas (D40-1). Lo usa el paso 35.
- **`10_utils/10_alertas.R`**: `armar_alertas()` arma el bloque `alertas` del
  JSON del motor con `clasificar_alertas()` y `resumir_alertas()`;
  `.tests_alertas()` prueba las reglas con casos escritos a mano (D37-9).
- **`10_utils/10_utils.R`**: `agregar_ponderado(df, group_vars)` aplica filtros
  MINEDUC y agrega el % ponderado por nº de evaluados. Devuelve `pct_adecuado`
  siempre, y `pct_elemental`/`pct_insuficiente` cuando las columnas
  `palu_eda_ele`/`palu_eda_ins` están presentes en `df`.
- **`30_construir_auxiliares.R`**: insumos auxiliares (xlsx y el directorio
  oficial) → parquets de catálogo (comunas, establecimientos, SLEPs).
- **`31_leer_normalizar.R`**: lee las bases por nivel/año (los xlsx desde 2014 y las
  dos de texto de 2013), normaliza, valida columnas y emite `simce_rbd.parquet` (formato largo: una fila por
  establecimiento × prueba × año × nivel).
- **`32_agregar_comunal.R`**: agrega `simce_rbd.parquet` a
  `comuna × GSE × dependencia × prueba × nivel × año` con `agregar_ponderado()`.
  Salida: `simce_comunal.parquet`.
- **`33_generar_html.R`**: construye el JSON consolidado, con el bloque de
  «Avances y alertas» de `10_alertas.R`, y lo embebe en
  `33_motor_template.html` para producir el motor final.
- **`35_generar_puntajes.R`**: escribe `simce_puntaje_rbd.parquet` y su registro
  (filas y md5) para `slep_ficha_establecimiento`. No lee ni cambia los demás
  intermedios (D40-1).
- **`36_generar_trayectorias.R`**: calcula los datos de la vista con
  `36_funciones_trayectorias.R`, a partir de los intermedios y del directorio
  de Servicios Locales por comuna
  (`20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, D37-5),
  del que salen las olas de traspaso; los inserta en
  `36_trayectorias_template.html` y escribe `40_salidas/trayectorias_traspasos.html`.
- **`33_verificar_motor.R`** y **`36_verificar_trayectorias.R`**: baterías del
  motor y de la vista. Leen las salidas de `40_salidas/` (las pruebas de
  navegador, con `chromote`) y terminan con código 0 solo si todas sus pruebas
  pasan. Se corren antes de cada copia a `docs/` (D35-21).

## Esquemas de datos

### simce_rbd.parquet (formato largo)

| Columna       | Tipo      | Notas                                |
|---------------|-----------|--------------------------------------|
| anio          | integer   | 2013–2018, 2022–2025                 |
| nivel         | character | "4b" o "2m"                          |
| prueba        | character | "lect" o "mate"                      |
| rbd           | character | ID establecimiento                   |
| nom_rbd       | character | Nombre del establecimiento en la base de la Agencia (D36-13) |
| cod_com_rbd   | character | Código comuna                        |
| nom_com_rbd   | character | Nombre comuna                        |
| cod_grupo     | character | "1".."5" (GSE)                       |
| cod_depe2     | character | Dependencia agrupada (1..5, actual)  |
| nalu          | integer   | N° evaluados                         |
| palu_eda_ade  | double    | % en estándar adecuado               |
| palu_eda_ele  | double    | % en estándar elemental              |
| palu_eda_ins  | double    | % en estándar insuficiente           |
| marca         | character | Marca de la Agencia del resultado por estándar (D40-6 y, en 2° medio de 2018, D40-7; NA sin marca); con resultado, simbología adicional (D36-1) |
| preliminar    | logical   | TRUE si viene de un `_preliminar`    |
| simbologia    | logical   | TRUE si la fila tiene resultado y marca (D36-1) |
| cod_simbologia | character | Código de la marca, "1".."4", o NA; su motivo depende también del año (D40-3) |

### simce_comunal.parquet

| Columna       | Tipo      | Notas                                |
|---------------|-----------|--------------------------------------|
| anio          | integer   |                                      |
| nivel         | character |                                      |
| prueba        | character |                                      |
| cod_com_rbd   | character |                                      |
| nom_com_rbd   | character |                                      |
| cod_reg_rbd   | character | Código región                        |
| nom_reg_rbd   | character | Nombre región                        |
| cod_grupo     | character |                                      |
| cod_depe2     | character | Dependencia agrupada (1..5, actual)  |
| pct_adecuado  | double    | % ponderado agregado, adecuado       |
| pct_elemental | double    | % ponderado agregado, elemental      |
| pct_insuficiente | double | % ponderado agregado, insuficiente   |
| n_evaluados   | integer   | sum(nalu) de las filas con resultado (D36-1) |
| n_estab       | integer   | N° establecimientos en la agregación |
| n_estab_simb, n_evaluados_simb | integer | De ellos, con simbología adicional (D36-1) |
| num_ade_simb, num_ele_simb, num_ins_simb | double | Numeradores en estudiantes de esos establecimientos |

### simce_puntaje_rbd.parquet (puntajes promedio, D40-1)

Una fila por `rbd` × `anio` × `nivel` × `prueba`, de 1998 a 2025. Todo como lo
publica la Agencia, salvo las tres columnas con (*).

| Columna       | Tipo      | Notas                                |
|---------------|-----------|--------------------------------------|
| rbd, nivel, prueba | character | Con `anio`, la llave            |
| anio          | integer   | 4B: 1999, 2002, 2005–2018, 2022–2025; 2M: 1998, 2001, 2003, 2006, 2008, 2010, 2012–2018, 2022–2025 |
| nalu          | integer   | N° evaluados; NA hasta 2003          |
| prom          | double    | Puntaje promedio; un 0 es relleno, no un puntaje |
| marca         | character | Marca del promedio: el texto o el código de ese año |
| marca_comun (*) | logical | TRUE si la base trae una sola marca para las dos pruebas |
| dif, sigdif   | double, character | Diferencia con la evaluación anterior y su significancia |
| marcadif      | character | Marca de esa diferencia              |
| difgru, siggru | double, character | Diferencia con el mismo grupo socioeconómico y su significancia |
| sigdif_cod, siggru_cod (*) | integer | La significancia como -1, 0 o 1 |

`simce_puntaje_rbd_registro.csv` trae el número de filas, de bases y de
establecimientos apartados, y el md5 del parquet.

## Documentación

- La política del proyecto y sus convenciones canónicas no se versionan: viven
  fuera del repositorio (ver `.gitignore`).
- [`50_documentacion/activa/guia_uso_v1.md`](50_documentacion/activa/guia_uso_v1.md):
  guía de uso, para quien consulta el sitio: qué muestra, cómo se lee cada
  cifra y cómo usarla en una conversación.
- [`50_documentacion/activa/documentacion_tecnica_v1.md`](50_documentacion/activa/documentacion_tecnica_v1.md):
  documentación técnica, para quien mantiene o reproduce el proyecto.
- [`50_documentacion/activa/publicacion_github_pages.md`](50_documentacion/activa/publicacion_github_pages.md):
  cómo se publican las dos páginas en GitHub Pages.
- [`50_documentacion/activa/backlog_acumulativo.md`](50_documentacion/activa/backlog_acumulativo.md):
  registro acumulativo de cambios del proyecto (documento vivo).
- Estructura del repo y esquemas de datos: ver secciones "Responsabilidades por
  archivo" y "Esquemas de datos" más arriba. Snapshot autogenerado del árbol en
  `50_documentacion/estructura/estructura_actual.md` (vía `00_escanear_proyecto.R`).

## Licencia

El **código** de este proyecto (scripts R, pipeline, plantilla HTML/JS/CSS,
documentación técnica) está licenciado bajo la
[Apache License 2.0](LICENSE) (SPDX: `Apache-2.0`).

Los **datos** (resultados Simce e indicadores) provienen de la Agencia de
Calidad de la Educación de Chile y se rigen por sus Condiciones de Uso de Bases
de Datos, **no** por esta licencia. Quien reutilice este código debe obtener los
datos directamente de la fuente oficial
([agenciaeducacion.cl](https://www.agenciaeducacion.cl)) bajo sus propias
condiciones. Ver [`NOTICE`](NOTICE) para el alcance completo y los componentes
de terceros.

<!-- portabilidad-cross-os: bloque que se mantiene a mano desde s35o (2026-09-26) -->

## Portabilidad cross-OS

Este proyecto se clona, configura y ejecuta igual en macOS y en Windows. El contrato completo está en `gobernanza/protocolo_portabilidad_cross_os.md` de `herramientas_dev`, repositorio privado del Área de Monitoreo. No hace falta para clonar, configurar ni correr este proyecto: bastan los pasos de abajo.

### Configuración de una máquina nueva

1. Instalar Git, R y Positron.
2. Clonar el repositorio **fuera de OneDrive** (por ejemplo `~/Projects/slep_simce_adecuado`).
3. Los insumos propios viven en el repositorio (`ruta_insumos()` de `10_utils/10_configuracion.R`). Copiar a `~/.Renviron` la línea `LANG` de `.Renviron.example`, para que R arranque con locale UTF-8, y reiniciar R. Si la locale no es UTF-8, la guarda de `10_utils/10_locale.R` intenta corregirla y, si no puede, detiene el proceso.
4. Declarar en `~/.Renviron` la carpeta del espacio común de datos, `WORKSPACE_DATA_ROOT`, o `CANONICO_DATA_ROOT` junto con `SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT` (ver "Datos de entrada" y `.Renviron.example`).
5. Restaurar el entorno de paquetes:

   ```r
   renv::restore()
   ```

   `renv.lock` es la única fuente de verdad de paquetes y versiones. No instalar con `install.packages()` a mano.

### Validación del entorno

Antes de ejecutar nada, con la sesión de R abierta en la raíz del repo:

```r
source(here::here("10_utils", "10_validar_portabilidad.R"))
validar_portabilidad()
```

Debe quedar sin fallas críticas. Comprueba el ancla de `here`, la locale UTF-8, `renv.lock`, que `.Renviron` no esté versionado, que `.Renviron.example` exista, y que la raíz de datos resuelva y sea escribible. Para comprobar que el propio verificador detecta violaciones: `validar_portabilidad_autotest()`.

`00_build.R` corre esta misma validación al comenzar y se detiene si encuentra una falla crítica.

### Ejecutar el proyecto

```r
source(here::here("00_build.R"))
```

### Matriz de dependencias de sistema

Lo que `renv` no resuelve se instala en la máquina antes de ejecutar el pipeline.

| Dependencia | macOS | Windows | Necesaria |
|---|---|---|---|
| Git | sí | sí | sí |
| R (4.5; `renv.lock` registra 4.5.2) | sí | sí | sí |
| Positron | sí | sí | recomendado |
| Google Chrome | sí | sí | para las dos baterías (`chromote`) |

Si el proyecto necesita binarios externos (ODBC, Java, Ghostscript, LibreOffice, Quarto, Typst), declararlos en esta tabla con su versión: el protocolo prohíbe depender de que un comando esté "casualmente" en el `PATH`.

