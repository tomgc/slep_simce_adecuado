# Traspaso de cierre v37: slep_simce_adecuado

## 1. Identificación

- **Proyecto:** `slep_simce_adecuado`, motor de comparación interactivo de resultados Simce por estándares de aprendizaje, con la vista de trayectorias de los Servicios Locales.
- **Versión del traspaso:** v37. **Fecha:** 2026-12-18. **Sesión:** 37 (abierta el 2026-12-16 en `estacion_windows`, `d61d3af`).
- **Foco:** SLEP con traspaso 2027 en el motor y olas de la vista desde el directorio de SLEP (D37-1 a D37-6); simbología de 2014 con la marca de estándares y textos de los SLEP por traspasar (D37-7, D37-8); pestaña «Avances y alertas» con sus reglas en R (D37-9). Cuatro expedientes de encargo (fuente: `ls 50_documentacion/encargos/202612/`, sesión 37).
- **Entorno:** Cowork con puente a la estación Windows (lectura y git de solo lectura con `GIT_OPTIONAL_LOCKS=0`); contenedor de la sesión con R, `V8`, `chromote` y `nanoparquet` para simular el pipeline y las baterías; encargos ejecutados por Claude Code en la estación (Git Bash), lanzados con herdr en modo automático de permisos; pushes de Claude Code con OK explícito del titular.
- **Normativos usados:** al abrir, `POLITICA_PROYECTO.md` con encabezado `> **Versión 6.8 — vigente.** Documento maestro único de arquitectura y` y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` con encabezado `> **Versión 53.** Emitida con la POLITICA 6.8 por el encargo` (copias de `50_documentacion/activa/`); al cerrar, el kit trae `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` y `> **Versión 55.** Emitida con la POLITICA 6.9 y el instrumento de cierre`, que `/cierre` sincroniza (fuente: `sed -n 3p` sobre las cuatro copias, sesión 37). Protocolo de encargos v1.16.
- **`main` previo al commit de cierre:** `e38dcde`, publicado; 22 commits de la sesión sobre `d61d3af` (fuente: `git log d61d3af..HEAD`, sesión 37).
- **Archivos principales creados o modificados:** `10_utils/10_alertas.R` (nuevo), `10_utils/10_html.R`, `30_procesamiento/30_construir_auxiliares.R`, `31_leer_normalizar.R`, `33_fragmento_sitio.html`, `33_generar_html.R`, `33_motor_template.html`, `33_verificar_motor.R`, `36_funciones_trayectorias.R`, `36_generar_trayectorias.R`, `36_trayectorias_template.html`, `36_verificar_trayectorias.R`, `README.md`, `docs/index.html`, `docs/trayectorias.html`, `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (nuevo), tres archivos de decisiones nuevos en `activa/decisiones/`.

## 2. Resumen ejecutivo

La sesión llevó al motor los SLEP con traspaso 2027 desde el directorio de SLEP por comuna del 2026-11-26, con el año de `agno_mes_traspaso_educ` para respetar las postergaciones (D37-1, D37-2), y la vista de trayectorias tomó sus olas del mismo directorio (D37-5, D37-6); las cifras publicadas no cambiaron. Corrigió dos defectos publicados: la simbología de 2014 usaba la marca del puntaje y no la de estándares (D37-7), y la nota de la tabla no cubría a los SLEP de 2027 (D37-8, con «1 comuna» en singular). Diseñó con el titular la pestaña «Avances y alertas» (percentil del GSE, foco de apoyo bajo el percentil 20 en las dos pruebas, tres prioridades y tres avances, lenguaje de apoyo sin «peor situación») y la integró con las reglas y cifras calculadas en R (D37-9). Los cuatro encargos cerraron con FASE R aprobada con advertencias, 🔒 en PASA y publicación verificada por hash en Pages. Quedan la ordenación del repositorio y la suite (E2), el popup «ver establecimientos» (E3, D36-14), cuatro dudas registradas y los pendientes heredados.

## 3. Estado al cierre

**Qué funciona.**

- Sitio publicado: Pages sirve `index.html` con md5 `8f4cea2520966d637e9fdca252740859` y `trayectorias.html` con `da46d8aed288b76ccea9a9a89f48dbfd`, iguales a `docs/` en `e38dcde` (fuente: `curl` a la URL pública y `md5sum` por el puente, sesión 37).
- `00_build.R` con código 0; batería del motor 16 de 16 (126 s); batería de la vista 36 de 36; `.tests_agregar_ponderado()` 9 de 9; `.tests_alertas()` 16 de 16 (fuente: log de `20261218_avances_y_alertas`, FASE R, 489 líneas, leído completo).
- «Avances y alertas» en SLEP Costa Central, «Todos»: 60 establecimientos con resultado, 15 con las dos pruebas bajo el percentil 20, 7 fuera del cálculo; tarjetas 8, 1, 2, 3, 13 y 19; país 3.886, 10,4% y 10,6%; la sonda independiente coincide con el motor (fuente: `<ALERTAS r>` del mismo log).
- Revisión visual de la sesión a 1280 px y 375 px sobre las salidas de la estación: resumen marcado, tabla de 46 filas que baja a 8 con la primera tarjeta, encabezado fijo, recuadro del gráfico, CSV con BOM y 47 líneas, ruta del nombre a `#comparacion`, «Básica | Media» y menú en las dos salidas (fuente: `chromote`, sesión 37).

**Qué no funciona o queda a medias.**

- A 375 px el menú de pantallas fijo ocupa unos 170 px de alto, una fila más con la pestaña nueva (fuente: captura de la ventana, sesión 37).
- El recuadro del gráfico no se probó con toque en iOS (duda 1).
- El CSV de «Avances y alertas» escribe los porcentajes como números sin signo, igual que el CSV existente del motor (duda 2).
- La rama remota `origin/claude/nice-shannon-kmkdc7` trae desde el 2026-10-02 una auditoría integral con 30 hallazgos que no está en `main` ni declarada en ningún traspaso (duda 4).

**Delta respecto de v36.** El motor tiene 9 SLEP más (traspaso 2027, 48 comunas); la vista arma las olas 2027/2028/2029 con 9/12/13 unidades (antes 13/11/13) y nombra a los postergados; la simbología de 2014 pasa de 309 filas a 0 y la total de 2.008 a 1.699; el motor tiene una cuarta pantalla, «Avances y alertas», y su JSON un bloque `alertas`; la batería del motor pasa de 12 a 16 pruebas y la de la vista de 35 a 36.

## 4. Registro detallado de cambios

Cada bloque cita su expediente en `50_documentacion/encargos/202612/`; los hashes salen de `git log d61d3af..HEAD` (sesión 37).

**4.1 Apertura (REPO).** Pages estaba apagado porque el repositorio había pasado a privado; el titular lo volvió público y reactivó Pages. El inventario de versionado falló en la estación porque `bash` resuelve al de WSL (pendiente del kit, §11).

**4.2 SLEP 2027 en el filtro del motor (P, REPO; `20261216_slep_2027_filtro`).** `5ed5957` (el catálogo de la vista excluye las olas por traspasar, D37-3) y `237785a` (directorio de SLEP por comuna como fuente, `ANIO_EN_CURSO`, rama prospectiva, `git rm` del listado y alta del directorio, D37-1, D37-2, D37-4). Verificación: 9 SLEP de 2027, 48 comunas y 720 establecimientos; cifras publicadas sin cambio (log, FASE R). Auditoría de redacción nivel 3, 2 rondas.

**4.3 Olas de la vista desde el directorio (P, UI, DOC; `20261216_olas_directorio`).** `e94d2a9` (olas desde el directorio; el referente nombra a los 7 postergados) y `e7eb194` (decisión y textos). Verificación: olas 9/12/13, rótulo «1.309 se traspasan entre 2027 y 2029 · 7 en comunas con traspaso postergado» (D37-5, D37-6). Publicado en `bd83b49`, sha256 de Pages igual a `docs/`.

**4.4 Simbología de 2014 y textos de los SLEP por traspasar (P, UI, Infra, DOC; `20261218_simbologia_2014`).** `06e0378` (marca `marca_eda_*` en 2014, nota «Traspasos 2026 y 2027 … administran o administrarán», «1 comuna», M13) y `ce66696` (decisión y README). Verificación: `simb 2008 simb2014 309` → `simb 1699 simb2014 0`; motor 13/13; vista 36/36 (log de 536 líneas, leído completo). Publicado en `64e3fdb`.

**4.5 Línea editorial y diseño de las alertas (DOC, fuera del repositorio hasta D37-9).** Orientación de uso común con los productos hermanos, corte del foco de apoyo (opción a, percentil 20 del GSE en las dos pruebas), avances, columna gráfica (opción A) y lienzo v8, aprobados por el titular en documentos del Project; lo aplicado quedó en `<DEC>` de D37-9.

**4.6 Pestaña «Avances y alertas» (UI, P, Infra, DOC; `20261218_avances_y_alertas`).** `1c217b6` (`10_alertas.R`, bloque `alertas`, `AlertasSection`, `#alertas`, ruta `#comparacion?rbd=&nivel=`, modal de territorios, «Básica»/«Media», M14 a M16, «94%») y `d5f2ad9` (decisión y README). Verificación: `<ALERTAS>` `coinciden TRUE`, `<BLOQUES>` solo `alertas` nuevo, intermedios iguales, motor 16/16, vista 36/36; controles plantados dispararon. Simulado completo antes de depositar (VMOTOR, VTRAY, 200.000 combinaciones sintéticas de textos sin fallas). Publicado en `e38dcde`, md5 de Pages igual a `docs/`.

**4.7 Compuerta de dudas previa al cierre.** Ver §11; 4 registradas. Resuelta en sesión: la descarga CSV (BOM y 47 líneas, fuente: `chromote`, sesión 37).

## 5. Backlog acumulativo

En `50_documentacion/activa/backlog_acumulativo.md`. Esta sesión agrega 19 entradas.

## 6. Bugs de la sesión

- **B37-1. Simbología de 2014 con la marca del puntaje (publicado).** Síntoma: el modal decía «6 o menos» evaluados en filas con 10 o más (61 filas de código 1 en 2014 y 2015). Causa raíz: en 2014 la Agencia publica dos marcas y `31_leer_normalizar.R` leía `marca_<prueba><nivel>_rbd`, la del puntaje. Solución: `06e0378` (D37-7). Verificación: `simb2014 0`. Patrón: la marca que califica un resultado es la de ese resultado, no la de otro indicador de la misma base. Estado: resuelto y publicado.
- **B37-2. Nota de la tabla que no cubría a los SLEP de 2027 (publicado).** Causa raíz: el rótulo salía de `ANIO_DATOS_MAX + 1` en la plantilla del motor. Solución: `06e0378` (D37-8), con los años desde el catálogo. Estado: resuelto y publicado.
- **B37-3. «1 comunas» en el selector (Hanga Roa).** Solución: singular en `06e0378`. Estado: resuelto y publicado.

## 7. Aprendizajes y restricciones descubiertas

- **A37-1: toda lista cerrada para Claude Code se copia de un comando leído en el mismo turno** (`git diff --name-only`, `git status --porcelain`), nunca de memoria ni desde el filtro de un invariante. Ejemplo: ERR-37-09.
- **A37-2: en un encargo para la estación Windows, ninguna expresión de `Rscript -e` lleva `|`, `<`, `>` ni `&`**: va como script en `<A>` o en `<TMP>`. Ejemplo: ERR-37-08.
- **A37-3: tras corregir un borrador después de la capa 2, se busca cada literal esperado de los comandos cuya salida cambió de forma, también los de la base.** Ejemplo: ERR-37-07.
- **A37-4: Pages exige el repositorio público**; si el repositorio pasa a privado, GitHub apaga Pages sin aviso en el sitio.
- **A37-5: en `chromote`, la captura de página completa dibuja los elementos fijos en la posición del desplazamiento**; para revisar un bloque fijo se captura solo la ventana (`captureBeyondViewport = FALSE`).
- **A37-6: el año de traspaso de una comuna es el de `agno_mes_traspaso_educ`**, que registra las postergaciones; `agno_traspaso_educ` deja a Chacabuco y Los Viñedos en 2027 (D37-1).

## 8. Decisiones de diseño

Las de peso viven en `activa/decisiones/20261216_decision_directorio_slep_y_olas.md` (D37-1 a D37-6), `20261217_decision_simbologia_2014.md` (D37-7, D37-8) y `20261218_decision_avances_y_alertas.md` (D37-9). Resumen:

- **D37-1** (titular): fuente canónica SLEP × comuna, el directorio del 2026-11-26; año de traspaso desde `agno_mes_traspaso_educ`.
- **D37-2**: `ANIO_EN_CURSO <- 2026L` y rama prospectiva hasta `ANIO_EN_CURSO + 1`.
- **D37-3**: el catálogo de la vista excluye las olas por traspasar.
- **D37-4**: `git rm` del listado y `git add -f` del directorio, con sus filas.
- **D37-5** (titular): la vista toma sus olas del mismo directorio; lo posterior a la última ola es «postergado sin fecha».
- **D37-6** (titular, opción a): `vig` sigue contando los presentes; la vista nombra aparte a los postergados.
- **D37-7** (titular, opción c): la marca de simbología es la de estándares (`marca_eda_*` si existe).
- **D37-8**: la nota de la tabla nombra los años de traspaso desde el catálogo.
- **D37-9** (titular): pestaña «Avances y alertas»: percentil del GSE, foco de apoyo bajo el percentil 20 (estricto) en las dos pruebas, prioridades crítica, alta y seguimiento, avances solo sin alerta, territorios país, región, SLEP y comuna, «Todos» solo en conteos, cálculo en R, lenguaje de apoyo. Descartadas: cálculo en el navegador; «peor situación».

## 9. Constantes y parámetros

| Constante | Antes | Después | Archivo | Motivo |
|---|---|---|---|---|
| `ANIO_EN_CURSO` | no existía | `2026L` | `30_construir_auxiliares.R` | D37-2 |
| `ALERTAS_P_FOCO` | no existía | `0.20` (estricto) | `10_utils/10_alertas.R` | D37-9 |
| `ALERTAS_P_SOBRE` | no existía | `0.80` | `10_utils/10_alertas.R` | D37-9 |
| `ALERTAS_SALTO` | no existía | `0.25` | `10_utils/10_alertas.R` | D37-9 |
| `ALERTAS_NIVELES`, `ALERTAS_N_SERIE`, `ALERTAS_CLAVES`, `ALERTAS_MOTIVOS`, `ALERTAS_N_COMUNAS` | no existían | declaradas | `10_utils/10_alertas.R` | D37-9 |

Fuente canónica de las vigentes: `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` y los scripts de los pasos 30, 33 y 36.

## 10. Arquitectura de archivos

Nuevos: `10_utils/10_alertas.R`, `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, tres archivos en `activa/decisiones/` y cuatro expedientes en `50_documentacion/encargos/202612/`. Retirado: `20_insumos/auxiliares/listado_slep_2026.xlsx`. Sigue versionado `20_insumos/auxiliares/dim_slep_comunas.csv`, sin uso desde D37-5 (retiro en E2). Escáner regenerado por el ejecutor al cierre.

## 11. Pendientes y ruta sugerida

**Inventario.**

1. **E2: ordenación del repositorio y suite.** Tipo: deuda técnica. Contexto: `dim_slep_comunas.csv` sin uso desde D37-5, con su fila en `50_datos_versionados_autorizados.md`; textos de la suite sobre la marca de la Agencia desactualizados por D36-1 y D37-7 (`50_documentacion/suite/documentar.R` L142, L158 y L176) y el glosario (Q-89). Impacto: medio (documentación pública inexacta). Dependencias: ninguna. Complejidad: media. Principios: fuente única, documentación al día. Precauciones: la suite se regenera con el pipeline actual; el retiro va con `git rm` y su fila. Enfoque: un encargo con la ordenación (bloques del protocolo de ordenación) y la regeneración de la suite. Criterio de éxito: `git ls-files | grep dim_slep_comunas` vacío, la suite regenerada sin «supresión» para la marca y el censo sin desvíos nuevos.
2. **E3: popup «ver establecimientos» con la regla de pertenencia de las cifras (D36-14).** Tipo: funcionalidad. Contexto: hoy usa el directorio vigente y no muestra un establecimiento cerrado que cuenta en las cifras. Dependencias: el contrato del frente A. Complejidad: media. Criterio: el popup lista lo mismo que cuentan las cifras, con una prueba nueva en la batería del motor.
3. **Menú fijo a 375 px.** Tipo: mejora visual. Contexto: unos 170 px de alto con cuatro pestañas apiladas. Complejidad: baja. Enfoque: menú horizontal desplazable o compacto bajo 640 px. Criterio: el menú fijo ocupa menos de 60 px a 375 px y las cuatro pantallas siguen accesibles.
4. **Dudas 1 a 4 de la compuerta** (abajo).
5. **Simce 2026 con el directorio 2026 (D36-2).** Bloqueado hasta que la Agencia publique. Criterio: build con 2026, las dos baterías y `.tests_alertas()` en PASA; «Avances y alertas» pasa a 2026 frente a 2025.
6. **Santo Domingo (5606).** Tipo: datos. Incoherente en el directorio (2029, 2035-1 y la observación de julio de 2027); consultarlo a quien mantiene el directorio. Criterio: una fila coherente en el directorio.
7. **Fuera de este repositorio:** `slep_central_datos` debe llevar la regla D37-1 al E3d (T3); los productos hermanos (`slep_idps`, Categoría) aplican la línea editorial de alertas en sus sesiones.
8. **Pendientes del kit** (sesión del kit): `95_inventariar_versionado.R` resuelve `bash` al de WSL en Windows (usar la forma de `bash_estacion()` de `medir.R` v1.1); la capa 1 no compara el número de campos de un esperado con el `echo` de su bloque (ERR-37-07); la re-derivación de md5 de depositados por `--check --reverse` no recuenta el md5 (evaluación de `avances_y_alertas`); los de v36 §11 punto 5.
9. **Heredados sin cambio:** `feat/contrato-contexto` (D35-17), fin del referente y actualización anual del directorio, Q-70, dudas de v30 y v31, Museo Sans en la suite.

**Cerrado en esta sesión:** pendiente 1 de v36 (pie del modal, mirado a 1280 y 375 px), H37-1, H37-2, H37-4 y el comentario «94 %» de la vista.

**Deuda técnica.** El popup «ver establecimientos» sigue con el directorio vigente (D36-14). Las baterías siguen siendo manuales antes de publicar (D35-21) y la del motor tarda 126 s.

**Auditoría de cierre (5.6).** Datos crudos aislados: sí. Pipeline de cero: sí (`00_build.R` código 0 en FASE R). Check por transformación crítica: sí (M9 a M16, 36 pruebas de la vista, 9 casos de `agregar_ponderado`, 16 de `.tests_alertas()`). Reproducible: sí. Constantes nombradas: sí (§9). Nombres sin tildes: sí. Estructura conforme: sí. Guarda de locale: sí. Sin atribución: sí (`<ATRIB>` `0 0` en cada encargo).

### Compuerta de dudas (4 registradas)

| # | supuesto | predicado | medición |
|---|---|---|---|
| 1 | El recuadro del gráfico de «Avances y alertas» se abre con un toque en iOS | En Safari de iPhone, tocar la columna gráfica de una fila abre el recuadro con la serie y tocar fuera lo cierra | El titular abre https://tomgc.github.io/slep_simce_adecuado/#alertas en su teléfono y toca dos filas |
| 2 | La regla del signo «%» no rige para los CSV descargables, que llevan números para calcular | El titular confirma que los CSV del motor y de «Avances y alertas» escriben porcentajes sin signo | El titular abre `avances_y_alertas_slep_costa_central_2025.csv` en Excel y decide; si exige el signo, cambia el CSV de las dos pantallas en un encargo |
| 3 | El clon del Mac puede abrir la próxima sesión (heredada de v36) | `git -C ~/Projects/slep_simce_adecuado status --porcelain` está vacío y `HEAD` es ancestro de `origin/main` | En el Mac: `git -C ~/Projects/slep_simce_adecuado status --porcelain; git -C ~/Projects/slep_simce_adecuado fetch && git -C ~/Projects/slep_simce_adecuado merge-base --is-ancestor HEAD origin/main && echo ok` |
| 4 | La auditoría integral de la rama remota `origin/claude/nice-shannon-kmkdc7` (`f619808`, 2026-10-02, 30 hallazgos) no trae hallazgos vigentes | Ninguno de los 30 hallazgos de `auditorias/AUDIT_FINDINGS.csv` sigue abierto en `main` | `git show origin/claude/nice-shannon-kmkdc7:auditorias/AUDIT_FINDINGS.csv` y contraste de cada hallazgo con `main`; después, decisión del titular sobre la rama (incorporarla al buzón de auditorías externas o retirarla) |

**Ruta sugerida.** (1) E2, ordenación y suite: deuda técnica con documentación pública inexacta, sin dependencias. (2) Dudas 1 y 2 al abrir, en minutos y con el titular. (3) Duda 4 antes de E3, porque puede traer hallazgos sobre el motor. (4) E3 cuando esté el contrato del frente A. Diferir el menú a 375 px hasta una sesión de diseño, y Simce 2026 hasta que haya datos.

## 12. Instrucciones específicas para la próxima sesión

- 🔒 Todas las 🔒 de v35 §12 y v36 §12 siguen vigentes.
- 🔒 Las reglas y cifras de «Avances y alertas» se calculan en R (`10_utils/10_alertas.R`); `.tests_alertas()`, M14, M15 y M16 no se relajan (D37-9).
- 🔒 El año de traspaso de una comuna sale de `agno_mes_traspaso_educ` del directorio de SLEP (D37-1); el motor y la vista leen el mismo directorio (D37-5).
- 🔒 Ningún texto de los productos usa «peor situación»; todo porcentaje lleva su signo, sin espacio antes («24,5%»), también en celdas de tablas.
- ✅ ANTES de verificar un texto de la interfaz en el motor construido, buscarlo como cadena de JavaScript, no con marcado (A36-1).
- ✅ ANTES de escribir en el repo desde el puente, `git check-ignore` de la ruta (A36-3).
- ✅ ANTES de entregar una lista cerrada a Claude Code (rutas a publicar, insumos, staging), copiarla de un comando leído en el mismo turno (A37-1).
- ✅ DESPUÉS de corregir un borrador tras la capa 2, buscar cada literal esperado de los comandos cuya salida cambió de forma (A37-3).
- ⚠️ NO poner `|`, `<`, `>` ni `&` dentro de `Rscript -e` en un encargo para la estación Windows (A37-2).
- ⚠️ NO nombrar la estación ni la carpeta en el mensaje de lanzamiento de un encargo: el titular abre herdr en el repo (reemplaza A36-5); la estación y la carpeta siguen en §0 ENTORNO de cada encargo.
- ⚠️ NO dar al titular comandos en sintaxis de Git Bash: en Windows, PowerShell (A36-4).
- ⚠️ NO correr git que escriba desde el puente, y todo git de lectura con `GIT_OPTIONAL_LOCKS=0`.
- ⚠️ NO pedir purga a GitHub de los commits viejos (D36-12).
- ⚠️ NO borrar la rama remota `claude/nice-shannon-kmkdc7` sin la decisión del titular (duda 4).

## 13. Fragmentos de código de referencia

```r
# Revisar un bloque fijo con chromote: capturar solo la ventana (A37-5).
library(chromote)
b <- ChromoteSession$new(width = 1280, height = 900)
invisible(b$Page$navigate("file:///ruta/al/motor_comparacion.html#alertas")); Sys.sleep(7)
b$Runtime$evaluate("window.scrollTo(0, document.querySelector('.aa-tb').getBoundingClientRect().top + window.scrollY + 700)")
r <- b$Page$captureScreenshot(format = "png", captureBeyondViewport = FALSE)
writeBin(jsonlite::base64_dec(r$data), "ventana.png")
```

```bash
# Lista cerrada de rutas a publicar, copiada del rango real (A37-1), desde la raíz del repo.
git -c core.quotePath=false diff --name-only origin/main..HEAD
```

Los patrones estables siguen en `CLAUDE.md` (local), en `10_utils/` y en los scripts de los pasos 33 y 36.

## 14. Síntesis para la apertura

- **Dónde quedó:** el motor tiene los SLEP con traspaso 2027, la simbología de 2014 corregida y la pestaña «Avances y alertas» con sus reglas en R; todo está publicado y Pages sirve lo mismo que `docs/` (`e38dcde`). Quedan la ordenación del repositorio y la suite, el popup de D36-14 y cuatro dudas registradas.
- **Foco propuesto:** E2, ordenación del repositorio y suite: retirar `dim_slep_comunas.csv` con su fila y regenerar la suite con los textos de la marca al día (`documentar.R` L142, L158 y L176; Q-89). Criterio de éxito: `git ls-files | grep dim_slep_comunas` vacío, la suite sin «supresión» para la marca y el censo sin desvíos nuevos.
- **Acciones al abrir:**
  1. Leer el traspaso v37 completo.
  2. Resolver con el titular las dudas 1 (toque en iOS) y 2 (signo «%» en los CSV).
  3. Leer `auditorias/AUDIT_FINDINGS.csv` de la rama remota (duda 4) antes de redactar encargos sobre el motor.
  4. Redactar el encargo E2.
- **Contingencias:**
  - si la sesión abre en el Mac, entonces resolver primero la duda 3 (clon atrasado) antes de trabajar;
  - si la duda 4 trae hallazgos abiertos sobre el motor, entonces priorizarlos sobre E2;
  - si el titular exige el signo «%» en los CSV, entonces sumarlo a E2 para las dos pantallas.
- **Insumos de la próxima sesión:**
  1. *Normativos* (del kit o de `50_documentacion/activa/`, no se adjuntan): `POLITICA_PROYECTO.md` (`> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`) y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 55.** Emitida con la POLITICA 6.9 y el instrumento de cierre`).
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto (encargos a Claude Code); protocolo de encargos del kit; protocolo de ordenación (`prompts/prompt_ordenacion_repositorio_v4.md`) para E2.
  3. *Específicos:* `traspaso_cierre_v37.md`, del disco con la carpeta conectada; si no, adjunto. Para E2, `50_documentacion/suite/documentar.R` y `50_documentacion/activa/50_datos_versionados_autorizados.md`.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en ese momento, debajo del mensaje de apertura.

## 15. Errores del asistente

10 errores, registrados en el momento en `claude/errores_s37.md` del Project. Van con los diez campos.

**ERR-37-01**
- `momento`: primera respuesta de la sesión 37 (acuse de apertura y mensaje para Claude Code), 2026-12-16.
- `disparador`: Claude Code lo señaló al recibir el texto equivocado («ese mensaje no venía en lo que pegaste»).
- `que_paso`: entregué el acuse de apertura dentro de un bloque de código y, más abajo, el mensaje para Claude Code en otro bloque; el titular copió el bloque del acuse y Claude Code repitió la pregunta sin recibir la instrucción.
- `regla_violada`: preferencia del Project «cuando el asistente tiene toda la información, la entrega completa en un solo texto» y formato «→ Claude Code:» (un solo bloque copiable por destinatario); el acuse va como texto en pantalla.
- `causa_raiz`: di forma de bloque copiable a un texto que no se reenvía; dos bloques copiables en la misma respuesta hacen ambiguo cuál va a Claude Code.
- `salvaguarda_presente`: userPreferences (formato de mensajes a Claude Code) y memoria del Project (preferencias de entrega).
- `patron`: PAT-07, preferencia leída no propagada a la forma del entregable.
- `gatillo_observable`: restriccion-no-propagada: más de un bloque de código copiable en una respuesta que contiene un mensaje para Claude Code.
- `intentos_previos`: 0.
- `costo`: un turno del titular y uno de Claude Code; el comando del paso 4bis tampoco llevaba `RENV_ACTIVATE_PROJECT=FALSE`, corregido en la reemisión.

**ERR-37-02**
- `momento`: redacción del encargo `20261216_slep_2027_filtro`, T2 paso 2; detectado al leer su log (R-28 de FASE R).
- `disparador`: Claude Code lo señaló (ADVIERTE R-28 y duda del log).
- `que_paso`: el encargo cambió la regla de la rama prospectiva (D37-2) pero no mandó reescribir el comentario del inciso (b) de 4.2 de `30_construir_auxiliares.R`, que seguía diciendo que esos SLEP «administran sus establecimientos desde este año».
- `regla_violada`: protocolo de encargos §2.13.2 (el revisor técnico busca textos que la tarea deja falsos) y propiedad de la meta.
- `causa_raiz`: listé las ediciones de comentarios por número de línea del bloque 4 sin releer cada comentario de la rama (b) contra la regla nueva.
- `salvaguarda_presente`: capa 2 de la auditoría (revisor técnico) y la ronda 2.
- `patron`: PAT-07, cambio de regla no propagado a su documentación en el código.
- `gatillo_observable`: restriccion-no-propagada: un encargo que cambia una condición de filtro sin una búsqueda de los comentarios que la describen.
- `intentos_previos`: 0.
- `costo`: ninguno sobre cifras; un comentario desfasado en `237785a`, corregido en el encargo siguiente.

**ERR-37-03**
- `momento`: redacción del encargo `20261216_olas_directorio`, §1 (premisa de la simulación de T1); detectado en la capa 2.
- `disparador`: el revisor técnico (TA-01, BLOQUEA): con `vig = sum(olas_ref)`, `cifras_notas()` se detiene porque 1.309 + 17 ≠ 1.333.
- `que_paso`: escribí en §1 que la simulación «armó la vista sin detenerse», cuando solo había corrido `construir_datos_trayectorias()`.
- `regla_violada`: marcador de fuente («una premisa marcada como medida debe nombrar lo que se midió») y protocolo de encargos §2.13.
- `causa_raiz`: generalicé el alcance de una simulación parcial al paso completo, y cambié el significado de `vig` sin buscar a todos sus consumidores.
- `salvaguarda_presente`: capa 2 de la auditoría (revisor técnico).
- `patron`: PAT-07, cambio de semántica no propagado a sus consumidores.
- `gatillo_observable`: restriccion-no-propagada: un encargo que cambia el valor de un campo de `meta` sin listar cada lectura de ese campo en R y en la plantilla.
- `intentos_previos`: 0.
- `costo`: una ronda de corrección del borrador; sin efecto en el repositorio.

**ERR-37-04**
- `momento`: redacción del encargo `20261216_olas_directorio`, definición de `<MOTOR>` en §0.0; detectado en la capa 2.
- `disparador`: el revisor de simulación (B1, BLOQUEA): la sonda heredada exige que el primer motor no tenga SLEP de 2027, y el motor de `1996d6e` ya los trae.
- `que_paso`: reutilicé una sonda escrita para otro caso fuera de su precondición y cité como evidencia una corrida que no probaba el caso nuevo.
- `regla_violada`: protocolo de encargos §2.6 (los controles se prueban sobre el caso que el encargo va a medir) y marcador de fuente.
- `causa_raiz`: no releí el código de la sonda heredada antes de reutilizarla.
- `salvaguarda_presente`: capa 2 (revisor de simulación).
- `patron`: PAT-07, artefacto reutilizado sin verificar sus supuestos en el estado nuevo.
- `gatillo_observable`: restriccion-no-propagada: un comando con nombre que corre un anexo de otro expediente sin una medición de la sesión redactora sobre el estado de partida actual.
- `intentos_previos`: 0.
- `costo`: una sonda nueva; sin efecto en el repositorio.

**ERR-37-05**
- `momento`: lienzo «Avances y alertas», versiones 1 y 2 (2026-12-18), columnas de porcentaje de la tabla.
- `disparador`: usuario lo corrigió («si reportas porcentajes, lo escribes con signo de porcentaje»).
- `que_paso`: las celdas mostraban porcentajes sin el signo, porque confié en que el encabezado «% Adecuado» bastaba.
- `regla_violada`: regla canónica del titular: todo porcentaje reportado se escribe con su signo «%», también dentro de una tabla cuyo encabezado lo nombra.
- `causa_raiz`: copié el patrón de columnas numéricas de Categoría (conteos, sin unidad) a columnas de porcentaje.
- `salvaguarda_presente`: ninguna para unidades en el arnés de textos.
- `patron`: PAT-07, patrón heredado de otro producto sin verificar su unidad en el caso nuevo.
- `gatillo_observable`: restriccion-no-propagada: una celda con una cifra de porcentaje cuyo texto no termina en «%».
- `intentos_previos`: 0.
- `costo`: un turno del titular y una versión del lienzo.

**ERR-37-06**
- `momento`: lienzo «Avances y alertas», versiones 1 a 4, y respuestas y documentos del Project (2026-12-18).
- `disparador`: usuario lo corrigió («no hay espacio entre cifra y %, regla canónica»).
- `que_paso`: escribí los porcentajes con un espacio antes del signo, aunque el motor publicado los escribe sin espacio (`fmtPct`).
- `regla_violada`: regla canónica del titular: la cifra y el signo «%» van juntos.
- `causa_raiz`: apliqué la norma tipográfica general en vez de la convención del producto, que no consulté.
- `salvaguarda_presente`: ninguna en el arnés de textos (hoy tiene la prueba).
- `patron`: PAT-07, convención del producto no consultada antes de producir texto nuevo.
- `gatillo_observable`: restriccion-no-propagada: una cifra seguida de un espacio y de «%».
- `intentos_previos`: 0.
- `costo`: un turno del titular y una versión del lienzo.

**ERR-37-07**
- `momento`: corrección de capa 2 del encargo `20261218_simbologia_2014`, al ampliar `<TEXTOS>`; detectado al leer su log (DE-01).
- `disparador`: Claude Code lo señaló (DE-01; ADVIERTE R-15).
- `que_paso`: dejé en §4 paso 2 el esperado anterior de `<TEXTOS f0>`, que el bloque nuevo no puede producir.
- `regla_violada`: protocolo de encargos (todo esperado debe ser un literal que el comando pueda producir).
- `causa_raiz`: reemplacé los literales buscando la cadena nueva de T1, no la vieja de la base; no hubo ronda 2 sobre las correcciones.
- `salvaguarda_presente`: capa 1, que no lo cubre; el pre-registro de Claude Code, que lo contuvo.
- `patron`: PAT-07, cambio no propagado a todas sus apariciones.
- `gatillo_observable`: restriccion-no-propagada: un comando con nombre cuya salida cambia de forma sin un `grep` de todos sus literales esperados en el borrador.
- `intentos_previos`: 0.
- `costo`: ninguno sobre el repositorio; una decisión autónoma de Claude Code.

**ERR-37-08**
- `momento`: corrección de capa 2 del encargo `20261218_simbologia_2014`, re-derivación de FASE R paso 2; detectado al leer su log (DE-02).
- `disparador`: Claude Code lo señaló (DE-02; `rc 255` en la estación).
- `que_paso`: el patrón `(final|preliminar)` quedó dentro de `Rscript -e`; en Windows el `|` corta la expresión. Lo probé solo en Linux.
- `regla_violada`: el encargo se escribe para la estación Windows (§0 ENTORNO).
- `causa_raiz`: introduje un metacarácter de shell en `Rscript -e` al corregir otro hallazgo.
- `salvaguarda_presente`: capa 2 (simulación en Linux, que no lo detecta).
- `patron`: PAT-07, supuesto de entorno no verificado en el caso nuevo.
- `gatillo_observable`: comando-entorno: un `Rscript -e` con `|`, `<`, `>` o `&` en un encargo para la estación Windows.
- `intentos_previos`: 0.
- `costo`: cuatro llamadas extra de Claude Code.

**ERR-37-09**
- `momento`: mensaje de publicación del encargo `20261218_simbologia_2014`, lista de rutas permitidas.
- `disparador`: Claude Code se detuvo antes del push; el titular lo señaló como reincidencia («no es primera vez que pasa»).
- `que_paso`: armé la lista de rutas publicables desde 🔒3, que filtra `50_documentacion/encargos/`, y olvidé `50_indice_encargos.md`.
- `regla_violada`: la lista cerrada de un mensaje a Claude Code debe derivarse del `git diff --name-only` real del rango que se publica.
- `causa_raiz`: reutilicé la forma de 🔒3 sin quitar su filtro y no corrí el `git diff` por el puente, que tenía abierto.
- `salvaguarda_presente`: el propio paso 5 del mensaje, que detuvo el push.
- `patron`: PAT-07, artefacto reutilizado fuera de su supuesto.
- `gatillo_observable`: restriccion-no-propagada: una lista de rutas para un push escrita sin el `git diff --name-only` del rango, leído en el mismo turno.
- `intentos_previos`: 2 del mismo patrón (ERR-36-06 y ERR-37-07).
- `costo`: un turno del titular y uno de Claude Code; push hecho después (`bd83b49..64e3fdb`).

**ERR-37-10**
- `momento`: redacción del encargo `20261218_avances_y_alertas`, duración de `<VMOTOR f0>`; detectado al evaluar su log.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: escribí que con T1 la batería del motor tarda «unos 40 s más»; el aumento real fue de 23 s (103 s → 126 s). La cifra restaba duraciones de dos máquinas distintas.
- `regla_violada`: marcador de fuente, tipo 3 (toda cifra se cuenta programáticamente sobre una misma base).
- `causa_raiz`: armé una diferencia con dos mediciones de entornos distintos y la marqué con una sola fuente.
- `salvaguarda_presente`: userPreferences y SETTINGS §1.2.6.
- `patron`: PAT-01, cifra sin fuente que la sostenga sobre una misma base.
- `gatillo_observable`: cifras-datos: una diferencia de duraciones cuyos dos términos vienen de máquinas distintas.
- `intentos_previos`: 0.
- `costo`: ninguno (no era un esperado).

### Fricciones

- friccion: lista de rutas para el push que omitió el índice de encargos, por segunda vez en el patrón («no es primera vez que pasa») → listas cerradas copiadas de un comando del mismo turno (A37-1).
- friccion: «peor situación» en un texto de alertas («extremadamente insensible») → lenguaje de apoyo que describe el criterio, registrado como regla del titular.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Notas de traspaso y registro de errores de la sesión 37 | `claude/notas_traspaso_s37.md` y `claude/errores_s37.md` del Project Simce | Transcritos en §4 y §15 de este traspaso |
| Propuesta y diseño de «Avances y alertas» (corte, avances, columna gráfica, orientación de uso) | `claude/propuesta_alertas_simce_adecuado.md` y `claude/diseno_avances_y_alertas.md` del Project | Lo aprobado está en `activa/decisiones/20261218_decision_avances_y_alertas.md` (D37-9) y en la plantilla del motor |
| Línea editorial común de alertas y propuesta para `slep_idps` | `claude/linea_editorial_alertas.md` y `claude/propuesta_alertas_idps.md` del Project | Para este proyecto, aplicada en D37-9; para los hermanos, su traslado a cada repositorio lo hace la sesión de cada uno |
| Lienzo v8 de la pestaña | artefacto https://claude.ai/artifact/KMGuYGk5SUQAch9ndznBa7 | Reemplazado por la pestaña publicada (`docs/index.html#alertas`) |
| Simulaciones, arneses de textos y capturas | contenedor de la sesión (`/tmp`) | Lo necesario quedó como M14 a M16, `.tests_alertas()` y las sondas en `anexos/` de cada expediente; el resto se rehace con esas piezas |

La sesión escribió en la base de conocimiento del Project (los seis documentos de la tabla) y en la memoria del Project (preferencias: «peor situación», el signo «%» sin espacio, el mensaje de lanzamiento sin estación ni carpeta; decisiones de diseño visual).
