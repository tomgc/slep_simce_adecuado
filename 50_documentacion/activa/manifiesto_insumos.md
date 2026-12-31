# Manifiesto de insumos — slep_simce_adecuado

## Convención canónica de nombres de xlsx SIMCE

Patrón: `simce<nivel><anio>_rbd_<estado>.xlsx`

- `<nivel>`: `2m` o `4b` (siempre minúscula).
- `<anio>`: 4 dígitos.
- `<estado>`:
  - `final` para datos cerrados por la Agencia (hoy, todos los años de `20_insumos/simce/`: desde 2014, sin 2019 a 2021,
    hasta el último cargado).
  - `preliminar` para datos sujetos a revisión. Cuando llega la base final de
    ese año, el preliminar sale de `20_insumos/` (a `_archivo/<fecha>/`,
    fuera de git) y el asterisco desaparece solo, porque el generador lo
    deriva de los archivos leídos. La base final de 2025 (v22025, 2026-06-22)
    no cambió ningún dato respecto de la preliminar (v12025, 2026-04-27):
    comparación celda a celda de la sesión 31.
- Sin tildes, sin mayúsculas, sin variantes (no `_publica_`, no `_público_`).

## Archivos esperados

### 2° Medio (`20_insumos/simce/2m/`)

| Año  | Archivo                          | Estado     |
|------|----------------------------------|------------|
| 2014 | simce2m2014_rbd_final.xlsx       | final      |
| 2015 | simce2m2015_rbd_final.xlsx       | final      |
| 2016 | simce2m2016_rbd_final.xlsx       | final      |
| 2017 | simce2m2017_rbd_final.xlsx       | final      |
| 2018 | simce2m2018_rbd_final.xlsx       | final      |
| 2022 | simce2m2022_rbd_final.xlsx       | final      |
| 2023 | simce2m2023_rbd_final.xlsx       | final      |
| 2024 | simce2m2024_rbd_final.xlsx       | final      |
| 2025 | simce2m2025_rbd_final.xlsx       | final      |

### 4° Básico (`20_insumos/simce/4b/`)

| Año  | Archivo                          | Estado     |
|------|----------------------------------|------------|
| 2014 | simce4b2014_rbd_final.xlsx       | final      |
| 2015 | simce4b2015_rbd_final.xlsx       | final      |
| 2016 | simce4b2016_rbd_final.xlsx       | final      |
| 2017 | simce4b2017_rbd_final.xlsx       | final      |
| 2018 | simce4b2018_rbd_final.xlsx       | final      |
| 2022 | simce4b2022_rbd_final.xlsx       | final      |
| 2023 | simce4b2023_rbd_final.xlsx       | final      |
| 2024 | simce4b2024_rbd_final.xlsx       | final      |
| 2025 | simce4b2025_rbd_final.xlsx       | final      |

### Bases de 1998 a 2013 (fuera del repositorio)

Son 19 y no se copian aquí (D40-1,
`decisiones/20261230_decision_puntajes_y_bases_historicas.md`): se leen de la carpeta
de datos de `slep_ficha_establecimiento`, `20_insumos/publico/simce/`, hasta que
estén en `_canonico`. El nombre es el que les puso la Agencia, y su md5 está en
`MD5_BASES_HISTORICAS` (`10_utils/10_bases_simce.R`).

| Nivel | Años |
|---|---|
| 2° medio | 1998, 2001, 2003, 2006, 2008, 2010, 2012 y 2013 |
| 4° básico | 1999, 2002, 2005 a 2013 |

- **Fuente:** portal de la Agencia
  (`https://informacionestadistica.agenciaeducacion.cl/#/bases`), descargadas por el
  titular el 2026-12-28. Su registro, con bytes y md5, es
  `50_documentacion/activa/50_inventario_fuentes.txt` de ese repositorio.
- **Qué se lee:** el archivo de texto, no la planilla. En las dos de 2013, la planilla
  perdió el punto decimal de los estándares.
- **Quién las usa:** el paso 35, todas (puntajes promedio); el paso 31, las dos de 2013,
  las primeras que traen estándares (D40-2).
- **Regla de actualización:** no cambian. Si la Agencia corrige una, el paso se detiene
  y la nombra: se revisa qué cambió antes de anotar el md5 nuevo.
- **Versionado:** no se versiona ninguna.

## Años ausentes (sin SIMCE aplicado o sin datos liberados)

- **2019**: estallido social — SIMCE no aplicado.
- **2020**: pandemia COVID-19 — SIMCE no aplicado.
- **2021**: pandemia COVID-19 — SIMCE no aplicado.

El pipeline trata esta discontinuidad como interrupción metodológica
controlada (ver R2 en `50_documentacion/activa/referencia_glosas_simce.md`),
no como error de carga.

## Glosas oficiales

`20_insumos/auxiliares/glosas_simce_consolidado_simce.xlsx` contiene la
documentación oficial de variables por año y nivel, consolidada por la
Agencia. Es la fuente de verdad para nomenclatura y semántica de columnas.
Su lectura y reglas de negocio derivadas están documentadas en
`50_documentacion/activa/referencia_glosas_simce.md`.

## Catálogo de olas de traspaso

`20_insumos/auxiliares/dim_slep_comunas.csv` es el catálogo público de comunas
por Servicio Local y año de traspaso: una fila por comuna (346 más el
encabezado), separado por `;`, en UTF-8. La vista de trayectorias lo usó para
armar las cohortes de las olas 2027 a 2029 (decisión D35-2,
`decisiones/20260924_decision_referente_traspasos.md`) hasta la sesión 37:
desde D37-5 las olas salen del directorio de SLEP por comuna (sección
siguiente) y este catálogo queda versionado y sin uso, hasta que la ordenación
del repositorio lo retire.

- **Origen:** repositorio `slep_central_datos`, archivo
  `30_procesamiento/catalogo/dim_slep_comunas.csv`, en el commit `d7a8ec6`
  (último que lo modifica).
- **md5:** `fdb3015da12264d370a9d670c6886c0b` (igual en el origen y en la copia).
- **Fecha de copia:** 2026-09-25 (sesión 35).
- **Regla de actualización:** sin uso desde D37-5, no se recopia. Mientras se
  usó, se recopiaba cuando cambiaba el catálogo de origen (POLITICA §5.2).
- **Versionado:** se versiona. Es un catálogo público de territorio e
  institución, sin persona natural, cubierto por la entrada
  `20_insumos/auxiliares/*.csv` de `50_datos_versionados_autorizados.md`.

## Directorio de SLEP por comuna

`20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` es el
directorio público de Servicios Locales por comuna: una hoja (`Sheet 1`),
346 filas SLEP × comuna y 26 columnas en minúsculas. El paso 30 lo lee para
armar `sleps_chile.parquet`; el año de traspaso de cada comuna es el año de
`agno_mes_traspaso_educ`, que registra las postergaciones (D37-1). Reemplaza
a `listado_slep_2026.xlsx` (sesión 37). El paso 36 también lo lee: de él salen
las olas 2027 a 2029 de la vista de trayectorias, y una comuna con traspaso
posterior a 2029 queda como postergada sin fecha (D37-5).

- **Origen:** repositorio `slep_categoria_desempeno`, archivo
  `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, en el
  commit `5c03e19` (último que lo modifica).
- **md5:** `52602cd9bc9b5acddeffe8c02589e6f7` (igual en el origen y en la copia).
- **Fecha de copia:** 2026-12-16 (sesión 37).
- **Regla de actualización:** se recopia cuando cambie el directorio de
  origen, y se actualizan aquí el commit, el md5 y la fecha.
- **Versionado:** se versiona, con su fila en
  `50_datos_versionados_autorizados.md` (D37-4).

## Comunas que postergaron su traspaso

`20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` corrige el año
de traspaso de las comunas que lo postergaron después de la fecha del directorio
de SLEP (D39-2, `decisiones/20261229_decision_postergaciones_traspaso.md`): cinco
filas más el encabezado, separado por `;`, en UTF-8 y con fin de línea LF. Lo
aplican el paso 30 y el paso 36.

- **Origen:** repositorio `slep_categoria_desempeno`, archivo del mismo nombre y
  ruta, en el commit `d0ea765`.
- **md5:** `51d5af3c958762831a74cd84c10af6bc` (igual en el origen y en la copia).
- **Fecha de copia:** 2026-12-30 (sesión 39).
- **Regla de actualización:** es el mismo archivo en los tres productos hermanos
  y no se edita en uno solo. Si el directorio de SLEP deja de traer el valor
  anotado, el build se detiene y nombra la comuna: esa fila se retira en los tres.
  Cuando exista en el espacio común de datos, se lee de ahí.
- **Versionado:** se versiona, con su fila en
  `50_datos_versionados_autorizados.md`.

## Marcas de 2018 en 2° medio

`20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv` trae el signo con que la
Agencia muestra los resultados de 2° medio de 2018 que su base no marca (D40-7,
`decisiones/20261231_decision_marcas_2018.md`): 246 filas más el encabezado, separado
por `;`, en UTF-8 y con fin de línea LF. Lo aplica el paso 31.

- **Columnas:** `rbd`; `prueba` (`lect` o `mate`); `signo` (`*`, `**` o `ninguno`);
  `pct_adecuado`, el porcentaje de la base, con punto decimal; `fuente` (`ficha` o
  `informe 2018`) y `fecha_consulta`.
- **Origen:** la ficha pública de cada establecimiento en `https://www.simce.cl`
  (perfil Docente) y, para los que ya no tienen ficha, su Informe de Resultados
  Educativos 2018 de Educación Media, en el mismo sitio.
- **Fecha de consulta:** 2026-12-31 (sesión 40).
- **md5:** `34466e8b53dfe16a70f2b0f703aacb07`.
- **Regla de actualización:** no cambia. Si la Agencia publica la base de 2018 con
  las marcas, el paso 31 se detiene: se usa la base y este archivo se retira.
- **Versionado:** se versiona, con su fila en
  `50_datos_versionados_autorizados.md`.

## Directorio oficial de establecimientos

No está en `20_insumos/`: los pasos 30 y 31 lo leen de `_canonico`, el espacio
común de bases públicas del Área de Monitoreo, con `leer_directorio()` (D39-1,
`decisiones/20261229_decision_directorio_canonico.md`).

- **Fuente:** Ministerio de Educación, portal de datos abiertos, «Directorio
  Oficial EE 2025». Conjunto `directorio_ee`, año 2025, edición 1 del catálogo
  de `_canonico`.
- **Fecha de corte:** 2025-04-30. **Descarga registrada:** 2026-10-30.
- **Periodicidad:** una vez al año, con corte al 30 de abril.
- **Original:** `20250926_Directorio_Oficial_EE_2025_20250430_WEB.csv`,
  3.778.137 bytes, md5 `80be2b37bf1879dd47875422641bd297`. Es el mismo archivo que
  el proyecto usó como `directorio_oficial_ee.csv` hasta el 2026-12-29.
- **Lo que se lee:** `directorio_ee_2025.parquet`, md5
  `085b4915f3aa4de461ff8c430d81a6f2`: 16.768 establecimientos, sin `mrun` ni
  `rut_sostenedor`.
- **Columnas que usa el proyecto:** `agno`, `rbd`, `nom_rbd`, `cod_com_rbd`,
  `nom_com_rbd`, `cod_reg_rbd`, `nom_reg_rbd_a`, `cod_depe`, `cod_depe2`,
  `matricula` y `estado_estab`.
- **Regla de actualización:** cambia con `ANIO_DIRECTORIO`
  (`10_utils/10_configuracion.R`), y se actualizan aquí el corte y los md5, que
  están en el catálogo de `_canonico`.
- **Versionado:** no se versiona ningún archivo del directorio.

## Política de versionado

- Los 18 xlsx SIMCE crudos (`20_insumos/simce/{2m,4b}/`) **sí** se versionan:
  están autorizados en `50_datos_versionados_autorizados.md` (L25 y L26).
  Desde el encargo s35k (D35-19), el paso 31 deriva los años de sus nombres:
  un año nuevo entra con sus dos xlsx (uno por nivel), sin editar código.
- El xlsx de glosas **sí** se versiona — es metadata estable y pequeña.
- Este manifiesto se versiona. Actualizarlo cuando se agregue un año
  nuevo o cambie la convención.
