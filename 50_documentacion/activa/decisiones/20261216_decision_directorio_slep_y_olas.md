# Decisión: directorio de SLEP por comuna, SLEP de 2027 en el motor y olas de la vista

- **Fecha:** 2026-12-16 (sesión 37).
- **Decide:** el titular, sobre propuestas de la sesión redactora.
- **Estado:** vigente. D37-1 a D37-4 están aplicadas por el encargo `20261216_slep_2027_filtro` (commits `5ed5957` y `237785a`); D37-5 y D37-6, por el encargo `20261216_olas_directorio`. Desde D39-2 (`20261229_decision_postergaciones_traspaso.md`), cinco comunas más quedan como postergadas y cambian las cifras de la ola 2027. D39-3 (`20261230_decision_anio_en_curso_2027.md`) reemplaza el límite de D37-2: el catálogo llega hasta el año en curso, y ya no hasta el siguiente.
- **Relación con decisiones anteriores:** reemplaza la fuente del catálogo de olas de D35-2 (`20260924_decision_referente_traspasos.md`) y precisa cómo nombra la vista a los presentes de su enmienda D35-4. La regla del referente (D35-1) y la de filas (D36-1) no cambian.

## Contexto

El filtro SLEP del motor no mostraba los SLEP que asumen la educación en 2027: la rama prospectiva tomaba solo el año siguiente al del directorio oficial (2026). Además, el calendario de traspasos cambió durante 2026. Según el propio directorio de SLEP por comuna del 2026-11-26:

- Chacabuco y Los Viñedos pasan a enero de 2028, con la postergación «pendiente de confirmación normativa».
- Del Litoral, Los Cerezos y Los Copihues traspasan el 1 de julio de 2027.
- Zapallar, El Carmen y Santo Domingo siguen con administración municipal sin fecha. El directorio les pone `2035-1`, que funciona como marcador y no como año.

## Decisiones

| Id | Decisión |
|---|---|
| D37-1 | La fuente canónica de SLEP × comuna es `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (hoja `Sheet 1`). El año de traspaso de cada comuna es el año de `agno_mes_traspaso_educ`, porque esa columna registra las postergaciones. Regla del titular: una comuna que postergó su traspaso sigue con administración municipal y no se asocia a un SLEP hasta nuevo aviso. |
| D37-2 | `ANIO_EN_CURSO <- 2026L` en `30_construir_auxiliares.R`. Entran con `COD_DEPE` 6 los SLEP con `anio_traspaso <= ANIO_DATOS_VIGENTE`, y con `COD_DEPE` 1 o 2 los SLEP con `ANIO_DATOS_VIGENTE < anio_traspaso <= ANIO_EN_CURSO + 1`. Un aviso si el año del sistema no es `ANIO_EN_CURSO`; la fecha del sistema no filtra. |
| D37-3 | El paso 36 y su batería excluyen del catálogo de Servicios Locales (`sleps_chile.parquet`) los años de las olas por traspasar (2027 a 2029), porque desde D37-2 ese catálogo trae los SLEP de 2027. Sigue vigente con D37-5: la vista arma esas olas desde el directorio, no desde el catálogo del motor. |
| D37-4 | `listado_slep_2026.xlsx` se retira con `git rm` (queda en la historia), y el directorio entra con `git add -f`, con su fila en `50_datos_versionados_autorizados.md` y su sección en `manifiesto_insumos.md`. |
| D37-5 | La vista de trayectorias toma sus olas del mismo directorio, con el año de D37-1, y deja de leer la copia de `dim_slep_comunas.csv` de `slep_central_datos`. Una comuna con traspaso posterior a la última ola (hoy, las tres con `2035-1`) es «postergada sin fecha»: no forma ola y sus establecimientos siguen en el referente municipal. `dim_slep_comunas.csv` queda versionado y sin uso hasta que la ordenación lo retire. |
| D37-6 | El `vig` del referente sigue contando los presentes en el directorio (D35-4), postergados incluidos, y de él se descuenta cada ola en «aún municipales». La vista nombra aparte a los postergados: el rótulo dice «1.309 se traspasan entre 2027 y 2029 · 7 en comunas con traspaso postergado», el tooltip agrega «7 en comunas con traspaso postergado» antes de «17 cerraron antes de su traspaso», y la nota metodológica agrega una cláusula. La cifra de «se traspasan» es la suma de las olas. Sin postergados, los textos quedan como antes. Opción (a) de la sesión redactora, aprobada por el titular; se descartaron cambiar `vig` a 1.309 con un campo nuevo para los cerrados (mismo texto visible, más código) y dejar «1.316 se traspasan» (sobra en 7). |

## Efectos medidos

- **Motor (D37-1, D37-2):** entran 9 SLEP con traspaso 2027, en 48 comunas y con 720 establecimientos municipales. Las cifras ya publicadas no cambian (fuente: log del encargo `20261216_slep_2027_filtro`, FASE R).
- **Vista (D37-5), medida por la sesión redactora con `50_sonda_olas.R` sobre los intermedios del 2026-12-16:** las unidades por ola 2027/2028/2029 pasan de 13/11/13 a 9/12/13, y los establecimientos municipales de las unidades futuras, de 2.564 a 2.534. El referente sigue en 1.333; los presentes en el directorio siguen en 1.316 y los cerrados en 17; los que se traspasan entre 2027 y 2029 pasan de 1.316 a 1.309 (420, 481 y 408 por ola). Los 7 restantes están en las tres comunas postergadas sin fecha (D37-6).

## Por qué no la copia de `slep_central_datos`

En `slep_central_datos`, la actualización del catálogo desde este directorio (T3 del encargo E3c) no se ejecutó, y el encargo E3d está pendiente. Además, esa tarea toma el año de `agno_traspaso_educ`, que deja a Chacabuco y Los Viñedos en 2027. Leer el directorio en este repositorio deja al motor y a la vista con una sola fuente. La regla D37-1 y la consulta sobre Santo Domingo quedan para la próxima sesión de `slep_central_datos`.

## Riesgos y cómo se actualiza

- El directorio es del 2026-11-26. Los municipios podían pedir postergar el traspaso del 1 de enero de 2027 hasta un mes antes, y la postergación de Chacabuco y Los Viñedos espera confirmación normativa. Con un directorio nuevo se copia el xlsx con su nombre fechado y se cambia ese nombre en los tres lugares que lo fijan (`30_construir_auxiliares.R`, `ARCHIVO_OLAS` de `36_funciones_trayectorias.R` y `36_verificar_trayectorias.R`); el motor y la vista lo toman sin otro cambio de código. Las pruebas que fijan las olas (C1, C5, R3 a R6 y R8 de `36_verificar_trayectorias.R`) cambian sus esperados, que se recalculan con una sonda independiente.
- Santo Domingo es incoherente dentro del directorio: `agno_traspaso_educ` 2029, `agno_mes_traspaso_educ` 2035-1, y la observación de Del Litoral, que habla de julio de 2027. Con D37-1 queda fuera del motor y de las olas. Hay que confirmarlo con quien mantiene el directorio.
- Todo año posterior a 2029 queda como postergación sin fecha, también una ola real de 2030 si el directorio la trajera. El build lo informa con los años en el mensaje del directorio; ante un año que no sea el marcador `2035`, hay que decidir si `OLAS_FUTURAS` suma esa ola.
- `ANIO_EN_CURSO` se actualiza a mano cada año.
