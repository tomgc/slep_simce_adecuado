# Traspaso de cierre v38: slep_simce_adecuado

## 1. Identificación

- **Proyecto:** `slep_simce_adecuado`, motor de comparación interactivo de resultados Simce por estándares de aprendizaje, con la vista de trayectorias de los Servicios Locales.
- **Versión del traspaso:** v38. **Fecha:** 2026-12-29. **Sesión:** 38 (abierta el 2026-12-18 en `estacion_windows`, `0aaabd0`; con pausas hasta el 2026-12-29).
- **Foco:** triaje de las auditorías externas (buzón y rama remota, duda 4 de v37), diseño de E2 (ordenación sin la suite) con el censo y el inventario de versionado medidos, y revisión de los traspasos 2027 tras la Ley 21.859 y las postergaciones. Sin cambios de código.
- **Entorno:** Cowork con puente a la estación Windows (lectura, edición de archivos y git de solo lectura con `GIT_OPTIONAL_LOCKS=0`); contenedor de la sesión con R 4.x y Python como medios (conteos, censo reproducido, clasificación del inventario). Ningún encargo en la consola en esta sesión.
- **Normativos usados:** al abrir, `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` y `> **Versión 55.** Emitida con la POLITICA 6.9 y el instrumento de cierre` (kit `e1551c7`); al cerrar, el kit trae la misma POLITICA y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (kit `32de4ee`; fuente: `sed -n 3p` en `gobernanza/`, 2026-12-29). Protocolo de encargos v1.18 (no se usó).
- **`main` previo al commit de cierre:** `16982a7`, con 7 commits locales sin publicar de la sesión de documentación (fuente: `git rev-list --left-right --count origin/main...HEAD` = `0 7`, 2026-12-29); ningún commit propio de la sesión 38 salvo el de apertura `0aaabd0`.
- **Archivos principales creados o modificados:** `50_documentacion/activa/50_triaje_auditorias.md` (nuevo); `50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md` y `202612/20261201_122326_auditoria.md` (estado de dos hallazgos). Además entran con este cierre cuatro archivos de la sesión de documentación en `50_documentacion/encargos/202612/20261222_documentacion_g2_v1/` (ver 4.4).

## 2. Resumen ejecutivo

La sesión contrastó con `main` los 87 hallazgos abiertos de tres auditorías (27 y 30 del buzón, que ningún traspaso había procesado, y 30 de la rama `claude/nice-shannon-kmkdc7`) y dejó el triaje en `activa/50_triaje_auditorias.md`: 22 confirmados, 2 en parte corregidos, 8 que requieren decisión del titular, 41 sin casos hoy, 3 sin verificar, 6 descartables y 5 ya corregidos. El único con cifras erróneas hoy es el paso 34 (histórico de Costa Central), que el titular decidió retirar. Por la aparición de la sesión de documentación en el mismo repositorio (encargos G1 y G2 del 2026-12-22), E2 se redujo a la ordenación, sin la suite, y se diseñó con el censo y el inventario de versionado medidos. Al final se revisó el efecto de la Ley 21.859 y de las postergaciones aceptadas por el Mineduc: cinco comunas siguen con 2027 en el directorio y meten 65 establecimientos en los SLEP de 2027; queda como pendiente de cartera. No hubo cambios de código ni de cifras publicadas.

## 3. Estado al cierre

**Qué funciona.** Lo mismo que en v37: el sitio publicado sirve lo de `docs/` en `e38dcde` (no se tocó), y las baterías y `00_build.R` no se corrieron en esta sesión (sin cambios de código; última corrida en v37, código 0).

**Qué no funciona o queda a medias.**

- Cinco comunas con traspaso postergado a 2028 siguen con `2027-1` en el directorio (ver 8, D38-5 y pendiente 3).
- El paso 34 sigue en el repositorio, con su xlsx versionado, hasta E2 (D38-2).
- 41 archivos versionados que el `.gitignore` ignora, `CLAUDE.md` ignorado y el pdf de glosas versionado: desvíos del criterio único de versionado (bloque 6 pendiente; I10 no exigible).
- A 375 px el menú fijo ocupa unos 170 px (heredado).

**Delta respecto de v37.** Triaje de 87 hallazgos externos; dos hallazgos del buzón pasan a `corregido`; el diseño de E2; el trabajo de la sesión de documentación (G1 y G2) queda publicado con este cierre.

## 4. Registro detallado de cambios

**4.1 Apertura y verificación (REPO).** `/apertura` publicó `0aaabd0`. El inventario de versionado no se midió en la apertura (bash de WSL); el kit lo corrigió después en `95_inventariar_versionado.R` v1.3 (D-220). El acuse encontró el buzón de auditorías con 57 hallazgos abiertos sin procesar (fuente: `grep estado:` sobre los dos archivos, 2026-12-18).

**4.2 Triaje de las auditorías externas (DOC, REPO).** `50_documentacion/activa/50_triaje_auditorias.md` (md5 `da480904ff918439458f5723403ecd7a`, fuente: `md5sum` por el puente, 2026-12-29). Método: lectura del código de `main`, conteos sobre los intermedios del build del 2026-12-18 y lectura de los 18 xlsx de `20_insumos/simce/`; agrupado en once grupos (A a K). Medición clave: con la regla D36-1, el paso 34 cambia 4 de 36 cifras, hasta 2,25 puntos (4° básico Lectura 2023). La sesión hizo el triaje sin encargo, por ser lectura y conteo, y se declaró en el chat.

**4.3 Estados del buzón (REPO).** A20261119_154943-04 y A20261201_122326-04 pasan a `estado: corregido`, `resolucion: 237785a`, `fecha_resolucion: 2026-12-16` (el `stopifnot` del año de traspaso, D37-1). Los demás siguen `abierto` hasta su corrección o descarte.

**4.4 Trabajo de la sesión de documentación (DOC).** La sesión 8 de `sistema_documentacion_proyectos` corrió en este repositorio los encargos `20261222_documentacion_g1_v1` y `20261222_documentacion_g2_v1` (7 commits locales, de `0021cbd` a `16982a7`) y dejó cuatro archivos sin versionar en el expediente de G2 (`50_aprobacion_guia.md`, `50_evaluacion.md`, `50_guia_corregida.md` y `50_revision_equipo.md`; 0 RUT y 0 correos, fuente: `grep` por el puente, 2026-12-29). Esa sesión está cerrada (titular, 2026-12-29) y este cierre los commitea y publica, a petición del titular. Entraron también `activa/documentacion_tecnica_v1.md`, `activa/guia_uso_v1.md` y dos filas en `activa/50_excepciones_estructura.md`. Falta G3.

**4.5 Diseño de E2 (REPO).** Ver §11, pendiente 1. Mediciones de la sesión: censo reproducido sobre la lista de `git ls-files` (395 versionados; estructurales 2, menores 7); inventario v1.3 con el recolector corrido en la estación y clasificado en el contenedor (regla_contradictoria 41, ignorado_indebido 2, revisar 1, sin_commitear 5). El escáner del proyecto no excluye `node_modules`, `packrat` ni `venv`; la plantilla del kit sí (md5 `e69548d32d03a2e468a3c832467d0655`).

**4.6 Traspasos 2027 (D).** Insumo del titular (memo de la sesión 12 de `slep_central_datos`, 2026-12-29). Medido en el directorio y en `sleps_chile.parquet`: ver §8, D38-5.

## 5. Backlog acumulativo

En `50_documentacion/activa/backlog_acumulativo.md`. Esta sesión agrega 5 entradas.

## 6. Bugs de la sesión

Sin bugs de código en esta sesión (no hubo cambios de código). El dato incorrecto de traspasos 2027 es del insumo, no del código: se registra en §8 y §11.

## 7. Aprendizajes y restricciones descubiertas

- **A38-1: antes de redactar una ordenación, verificar si otra sesión dejó trabajo sin publicar en el repositorio** (`git rev-list --left-right --count origin/main...HEAD` y `git status --porcelain`): la precondición de §4.7.1 falla y el cierre lo arrastra. Ejemplo: la sesión de documentación del 2026-12-22.
- **A38-2: el censo del kit marca `50_documentacion/auditorias_externas/` como subcarpeta no canónica**, aunque es el buzón de SETTINGS §1.2.2 punto 4quater: se resuelve con una fila de excepción y queda como pendiente del kit.
- **A38-3: este proyecto lee `agno_mes_traspaso_educ`**, no `agno_traspaso_educ`; una nota de otra sesión que habla de «la planilla» puede referirse a la otra columna. Ejemplo: Los Viñedos y Chacabuco, que aquí ya salen en 2028.

## 8. Decisiones de diseño

- **D38-1** (titular): ruta de la sesión: triaje de auditorías, luego E2, luego correcciones.
- **D38-2** (titular, opción a): el paso 34 (`30_procesamiento/34_historico_pct_adecuado_costa_central.R`) y su xlsx se retiran; la pantalla «Panorama territorial» del motor ya muestra esa serie con la regla vigente. Descartadas: corregirlo; marcarlo obsoleto.
- **D38-3** (titular, duda 2, opción a): los CSV del motor y de «Avances y alertas» siguen con números sin signo «%», con la unidad en el encabezado. Descartada: escribir «24,5%» en el CSV.
- **D38-4** (titular, opción a): la suite sale de E2; los textos de la marca los toma G3 de la documentación. E2 se lanza con el árbol limpio y publicado.
- **D38-5** (hallazgo, sin decisión): Mejillones 2102, Sierra Gorda 2103, Rengo 6115, Ñuñoa 13120 y Peñaflor 13605 traen `2027-1` en `agno_mes_traspaso_educ` (fuente: lectura del xlsx, 2026-12-29) y se postergaron a 2028 (Mineduc, 2026-12-21). En `sleps_chile.parquet` del build del 2026-12-18 son 65 de 720 RBD de los SLEP 2027 y 5 de 48 comunas: Antofagasta 7 de 65, Valle Cachapoal 27 de 77, La Quebrada 18 de 58 y Talagante 13 de 41 (fuente: conteo de la sesión). Afecta el catálogo y las series prospectivas de esos SLEP en el motor, el conteo de comunas y la ola 2027 de la vista. No cambian las cifras de 2026 ni anteriores, ni los 9 SLEP de 2027. El titular dejó la corrección para el repositorio común de bases de toda la cartera.

## 9. Constantes y parámetros

Sin cambios; vigentes en `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` y los scripts de los pasos 30, 33 y 36.

## 10. Arquitectura de archivos

Nuevo: `50_documentacion/activa/50_triaje_auditorias.md`. Desde la sesión de documentación: `activa/documentacion_tecnica_v1.md`, `activa/guia_uso_v1.md` y dos expedientes en `encargos/202612/`. Escáner regenerado por el ejecutor al cierre.

## 11. Pendientes y ruta sugerida

**Inventario.**

1. **E2: ordenación del repositorio, sin la suite.** Tipo: deuda técnica. Contexto: diseño medido en la sesión 38. Bloque 0: censo inicial, comparando desvíos y no totales. Bloque 1: un traspaso, normativos al día (sin filas). Bloque 4: copiar `00_escanear_proyecto.R` del kit. Bloque 5: fila en `50_excepciones_estructura.md` para `50_documentacion/auditorias_externas/` (buzón del auditor, SETTINGS §1.2.2 punto 4quater) y retiro de la línea `_archivo/` del `.gitignore` (no existe `_archivo/`). Bloque 6: líneas `!` en el bloque local para los datos autorizados de `20_insumos/simce/`, `20_insumos/auxiliares/`, el xlsx de `andamios/` y los `.gitkeep`, verificadas con `git check-ignore`; `git mv` de `20_insumos/auxiliares/prototipo_design/` (9 archivos, B6 y B7) a `50_documentacion/andamios/diseno/prototipo_design/`; `git rm --cached` de `dim_slep_comunas.csv` (con su fila en autorizados y su cita en `manifiesto_insumos.md`), de `40_salidas/historico_pct_adecuado_costa_central.xlsx` y de `glosas_directorio_oficial_ee.pdf` (B14; sin citas vivas); versionar `CLAUDE.md` (V3; 0 RUT, 0 correos y 0 rutas de usuario, fuente: `grep`, 2026-12-23) y retirar su regla; resolver una por una las reglas heredadas del bloque local. Tarea aparte: `git mv` del paso 34 a `_archivo/AAAAMMDD/30_procesamiento/` y su línea de `README.md` L64. Impacto: medio. Dependencias: árbol limpio y publicado; G3 de documentación (si cambia `activa/` o el README, re-medir el censo). Complejidad: media. Precauciones: la ordenación no toca el pipeline; cada cita viva se clasifica por la tabla de §4.7.2. Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf; I10 PASA salvo `directorio_oficial_ee.csv`, declarado como duda.
2. **`directorio_oficial_ee.csv` a la raíz de datos.** Tipo: deuda técnica (privacidad). Contexto: trae MRUN; B-P de POLITICA §3 pide raíz de datos, no una regla de ignore; exige cambiar la ruta en los pasos 30 y 31. Recomendación del asistente: duda abierta en E2 y encargo propio después. Criterio: el archivo fuera del repositorio y `00_build.R` con código 0.
3. **Traspasos 2027 (cartera).** Tipo: datos. Contexto: D38-5; el titular lo lleva al repositorio común de bases de toda la cartera, con un archivo de correcciones (comuna, año de la planilla, año correcto, norma y fuente) que no toca la planilla de la DEP y avisa cuando llegue una al día. Fuentes del memo: Ley 21.859 (https://www.bcn.cl/leychile/navegar?idNorma=1231832), resumen con los traspasos de julio (vilasradio.cl), postergaciones (latercera.com) y Los Viñedos y Chacabuco (presupuestokast.cl/minuta24nov), consultadas el 2026-12-29. Criterio: los SLEP 2027 del motor con 43 comunas y sin los 65 RBD de las cinco comunas postergadas, sin cambio en 2026 ni antes.
4. **Correcciones de auditoría.** Tipo: deuda técnica. Contexto: `activa/50_triaje_auditorias.md`; confirmados sin decisión: integridad de d3 y pako y patrones de carga por red (grupo D), CSV de un establecimiento (AUD-014), copia del validador de portabilidad, rama A1 muerta, parquet sin consumidor, manifiesto sin md5 del directorio, textos desactualizados de `referencia_glosas_simce.md`. Decisiones del titular: D1 (datos anómalos; recomendación: estricta), D2 (dependencia por año), D4 (fecha del HTML), AUD-011 (no atribución visible) y AUD-028 (correo del pie), y qué hacer con la rama `claude/nice-shannon-kmkdc7`. Criterio: cada hallazgo del buzón con estado distinto de `abierto` y su resolución.
5. **E3: popup «ver establecimientos» (D36-14).** Heredado sin cambio; depende del contrato del frente A.
6. **Menú fijo a 375 px.** Heredado sin cambio.
7. **Simce 2026 con el directorio 2026 (D36-2).** Bloqueado hasta que la Agencia publique.
8. **Datos 2027: SLEP de julio.** Tipo: datos. Contexto: del Litoral, Los Cerezos y Los Copihues traspasan el 1 de julio de 2027 y siguen municipales al 30 de abril; la rama de traspasados (`anio_traspaso <= ANIO_DATOS_VIGENTE` con COD_DEPE 6) los daría por traspasados o los dejaría vacíos. Criterio: con datos 2027, esos SLEP siguen en la rama prospectiva.
9. **Santo Domingo (5606) y los postergados sin fecha.** Zapallar, El Carmen y Santo Domingo traen `2035-1`; la vista los nombra «postergados sin fecha» (D37-5), y el memo de la cartera les da 2029. Sin error hoy; se resuelve con el pendiente 3.
10. **Pendientes del kit:** el censo no conoce el buzón `auditorias_externas/` (A38-2); los de v37 §11 punto 8 salvo el inventario en Windows, ya corregido en v1.3.
11. **Heredados sin cambio:** `feat/contrato-contexto` (D35-17), fin del referente y actualización anual del directorio, Q-70, dudas de v30 y v31, Museo Sans en la suite.

**Cerrado en esta sesión:** dudas 1 (toque en iOS: el titular lo dio por bueno), 2 (D38-3) y 4 (triaje); hallazgos A20261119_154943-04 y A20261201_122326-04.

**Deuda técnica.** La de v37, más el bloque 6 sin registrar (I10 no exigible) y los hallazgos confirmados del triaje.

**Auditoría de cierre (5.6).** Pipeline de cero: sin cambios de código en la sesión; última corrida `00_build.R` código 0 en v37. Check por transformación crítica: sin cambios. Reproducible: sin cambios. Constantes nombradas: sin cambios. Nombres sin tildes: sí (archivo nuevo `50_triaje_auditorias.md`). Guarda de locale: sí (`50_locale_utf8.md` presente).

### Compuerta de dudas (2 registradas)

| # | supuesto | predicado | medición |
|---|---|---|---|
| 1 | El clon del Mac puede abrir la próxima sesión (heredada de v36 y v37) | `git -C ~/Projects/slep_simce_adecuado status --porcelain` está vacío y `HEAD` es ancestro de `origin/main` | En el Mac: `git -C ~/Projects/slep_simce_adecuado status --porcelain; git -C ~/Projects/slep_simce_adecuado fetch && git -C ~/Projects/slep_simce_adecuado merge-base --is-ancestor HEAD origin/main && echo ok` |
| 2 | Calbuco (10102) y Requínoa (6116) traspasan el 1 de enero de 2027, como dice el directorio | No hay resolución del Mineduc que acoja su apelación (plazo 2026-12-29) | Buscar la resolución de las apelaciones en el sitio del Mineduc o de la DEP antes de corregir los SLEP 2027 |

**Ruta sugerida.** (1) E2, con el árbol limpio y G3 de documentación sin correr en el repositorio. (2) La decisión sobre `directorio_oficial_ee.csv`. (3) El primer encargo de correcciones de auditoría (grupo D y AUD-014), con las decisiones D1, D2 y D4 una por turno. (4) Adoptar el archivo de correcciones de traspasos cuando el repositorio común lo publique. Diferir E3, el menú a 375 px y Simce 2026.

## 12. Instrucciones específicas para la próxima sesión

- 🔒 Todas las 🔒 de v35 §12, v36 §12 y v37 §12 siguen vigentes.
- 🔒 Las reglas y cifras de «Avances y alertas» se calculan en R (`10_utils/10_alertas.R`); `.tests_alertas()`, M14, M15 y M16 no se relajan (D37-9).
- 🔒 El año de traspaso de una comuna sale de `agno_mes_traspaso_educ` del directorio de SLEP (D37-1); el motor y la vista leen el mismo directorio (D37-5).
- 🔒 Ningún texto de los productos usa «peor situación»; todo porcentaje lleva su signo, sin espacio antes («24,5%»), también en celdas de tablas.
- 🔒 La planilla del directorio de SLEP es de la DEP y no se corrige; una corrección va en un archivo aparte, del repositorio común de bases (D38-5).
- ✅ ANTES de verificar un texto de la interfaz en el motor construido, buscarlo como cadena de JavaScript, no con marcado (A36-1).
- ✅ ANTES de escribir en el repo desde el puente, `git check-ignore` de la ruta (A36-3).
- ✅ ANTES de entregar una lista cerrada a la consola (rutas a publicar, insumos, staging), copiarla de un comando leído en el mismo turno (A37-1).
- ✅ DESPUÉS de corregir un borrador tras la capa 2, buscar cada literal esperado de los comandos cuya salida cambió de forma (A37-3).
- ✅ ANTES de redactar E2 o cualquier ordenación, medir si hay trabajo de otra sesión sin publicar (A38-1).
- ✅ ANTES de usar datos 2027, separar los SLEP de julio, que siguen municipales al 30 de abril (pendiente 8).
- ⚠️ NO poner `|`, `<`, `>` ni `&` dentro de `Rscript -e` en un encargo para la estación Windows (A37-2).
- ⚠️ NO nombrar la estación ni la carpeta en el mensaje de lanzamiento de un encargo: el titular abre herdr en el repo; la estación y la carpeta siguen en §0 ENTORNO de cada encargo.
- ⚠️ NO dar al titular comandos en sintaxis de Git Bash: en Windows, PowerShell (A36-4).
- ⚠️ NO correr git que escriba desde el puente, y todo git de lectura con `GIT_OPTIONAL_LOCKS=0`.
- ⚠️ NO pedir purga a GitHub de los commits viejos (D36-12).
- ⚠️ NO borrar la rama remota `claude/nice-shannon-kmkdc7` sin la decisión del titular.
- ⚠️ NO decidir aquí el archivo de correcciones de traspasos: va al repositorio común de bases (titular, 2026-12-29).

## 13. Fragmentos de código de referencia

```bash
# Trabajo de otra sesión sin publicar, antes de una ordenación o un cierre (A38-1), desde la raíz del repo.
GIT_OPTIONAL_LOCKS=0 git rev-list --left-right --count origin/main...HEAD
GIT_OPTIONAL_LOCKS=0 git status --porcelain --untracked-files=all
```

Los patrones estables siguen en `CLAUDE.md`, en `10_utils/` y en los scripts de los pasos 33 y 36.

## 14. Síntesis para la apertura

- **Dónde quedó:** el triaje de las 87 auditorías externas está en `activa/50_triaje_auditorias.md` y E2 quedó diseñado con el censo y el inventario medidos. El trabajo de la sesión de documentación (G1 y G2) se publicó con este cierre. Cinco comunas postergadas a 2028 siguen con 2027 en el directorio, y su corrección va al repositorio común de bases.
- **Foco propuesto:** E2, ordenación sin la suite (diseño en el pendiente 1 de §11): bloques 0, 4, 5 y 6 y el retiro del paso 34. Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf de glosas; I10 PASA salvo `directorio_oficial_ee.csv`, declarado como duda.
- **Acciones al abrir:**
  1. Leer el traspaso v38 completo.
  2. Medir que no haya trabajo de otra sesión sin publicar (A38-1).
  3. Presentar la decisión sobre `directorio_oficial_ee.csv`.
  4. Redactar el encargo E2.
- **Contingencias:**
  - si la sesión abre en el Mac, entonces resolver primero la duda 1 (clon atrasado);
  - si G3 de documentación cambió `activa/` o el README, entonces re-medir el censo y el inventario antes de redactar E2;
  - si el repositorio común de bases ya publicó el archivo de correcciones de traspasos, entonces adoptarlo antes de E2.
- **Insumos de la próxima sesión:**
  1. *Normativos* (del kit o de `50_documentacion/activa/`, no se adjuntan): `POLITICA_PROYECTO.md` (`> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`) y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`).
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto (encargos en la consola); protocolo de encargos del kit; protocolo de ordenación (`prompts/prompt_ordenacion_repositorio_v4.md`) para E2.
  3. *Específicos:* `traspaso_cierre_v38.md`, del disco con la carpeta conectada; si no, adjunto. Para E2, `50_documentacion/activa/50_triaje_auditorias.md`, `.gitignore` y `50_documentacion/activa/50_datos_versionados_autorizados.md`.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en ese momento, debajo del mensaje de apertura.

## 15. Errores del asistente

2 errores, registrados en el momento en `claude/errores_s38.md` del Project. Van con los diez campos.

**ERR-38-01**
- `momento`: triaje de las auditorías (segundo turno de la sesión 38, 2026-12-18), tabla `50_documentacion/activa/50_triaje_auditorias.md` entregada al titular.
- `disparador`: asistente lo detectó en la revisión de recomendaciones que pidió el titular.
- `que_paso`: en la evidencia de A20261119_154943-19 escribí un patrón («fetch») que el hallazgo no nombra, y dejé A20261119_154943-24 como «sin verificar» sin leer la línea que lo confirma (`33_verificar_motor.R` L757); además, seis números de línea se escribieron sin leerlos y se corrigieron antes del primer depósito.
- `regla_violada`: marcador de fuente (contenido de un archivo no leído en la sesión es hipótesis) y userPreferences.
- `causa_raiz`: redacté la evidencia de los hallazgos que no abrí a partir de su título, no de su descripción ni del código.
- `salvaguarda_presente`: userPreferences (marcador de fuente).
- `patron`: PAT-01, afirmación sin una fuente leída que la sostenga.
- `gatillo_observable`: premisa-sin-fuente: una celda de evidencia escrita sin haber leído la descripción del hallazgo ni la línea citada.
- `intentos_previos`: 1 (ERR-37-03).
- `costo`: dos celdas inexactas en el archivo entregado; corregidas en el depósito siguiente, sin efecto en el repositorio.

**ERR-38-02**
- `momento`: paquete de cierre v38 (2026-12-29), §1, §12 y §14 del traspaso.
- `disparador`: el instrumento de cierre lo detuvo en F5 (I6, `revisar_nombre.sh`).
- `que_paso`: escribí el nombre de la herramienta de consola en tres líneas del traspaso; el cierre se detuvo sin commits ni push y el paquete se reemitió.
- `regla_violada`: SETTINGS §1.2.6 (sin atribución a la herramienta en lo que se versiona) e I6 del cierre.
- `causa_raiz`: copié la forma de los traspasos anteriores sin pasar el paquete por el patrón de nombres antes de entregarlo.
- `salvaguarda_presente`: I6 del instrumento de cierre v21, que lo detuvo.
- `patron`: PAT-07, regla vigente no propagada a un texto nuevo.
- `gatillo_observable`: restriccion-no-propagada: un texto versionable que nombra la herramienta de consola.
- `intentos_previos`: 0.
- `costo`: una corrida de `/cierre` detenida y una reemisión del paquete.

### Fricciones

- friccion: el titular no entendió el pedido de que la sesión de documentación publicara primero («no entiendo que quieres que haga») → cuando una condición depende de otra sesión, decir el paso concreto o resolverlo en el cierre.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Notas de traspaso y registro de errores de la sesión 38 | `claude/notas_traspaso_s38.md` y `claude/errores_s38.md` del Project Simce | Transcritos en §4, §8, §11 y §15 de este traspaso |
| Recolección del inventario de versionado y censo reproducido | temporal de la sesión (contenedor y carpeta de la sesión en la estación, fuera de las carpetas conectadas) | Se rehacen con `95_inventariar_versionado.R` y `95_censar_estructura.R` del kit; los resultados están en §4.5 y §11 |
| Memo de traspasos 2027 de la sesión 12 de `slep_central_datos` | mensaje del titular en el chat (2026-12-29) | Transcrito en §8 (D38-5) y §11 (pendientes 3, 8 y 9), con sus fuentes; su fuente es `slep_central_datos` |

La sesión escribió en la base de conocimiento del Project (`claude/notas_traspaso_s38.md` y `claude/errores_s38.md`) y no escribió en la memoria de la cuenta ni del Project.
