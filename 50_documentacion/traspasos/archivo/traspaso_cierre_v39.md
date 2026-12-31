# Traspaso de cierre v39: slep_simce_adecuado

## 1. Identificación

- **Proyecto:** `slep_simce_adecuado`, motor de comparación interactivo de resultados Simce por estándares de aprendizaje, con la vista de trayectorias de los Servicios Locales.
- **Versión del traspaso:** v39. **Fecha:** 2026-12-30. **Sesión:** 39 (abierta el 2026-12-29 en `estacion_windows`, `61e0573`).
- **Foco:** el directorio oficial se lee del espacio común de bases (D39-1); cinco comunas que postergaron su traspaso salen de sus SLEP y el catálogo llega hasta el año en curso, 2027 (D39-2 y D39-3); publicación conjunta de los tres productos hermanos.
- **Entorno:** sesión de chat con puente a la máquina con Windows (lectura, edición de archivos y git de solo lectura con `GIT_OPTIONAL_LOCKS=0`) y un contenedor con R 4.3 para simular. Dos encargos corrieron en la consola de la máquina con Windows.
- **Normativos usados:** `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (fuente: `sed -n 3p` en `gobernanza/` del kit, `4dcf799`, 2026-12-30). Protocolo de encargos v1.21.
- **`main` previo al commit de cierre:** `ce9f3d9`, publicado (fuente: `git rev-list --left-right --count origin/main...HEAD` = `0 0`, 2026-12-30).
- **Archivos principales creados o modificados:** `10_utils/10_leer_canonico.R` y `10_utils/10_postergaciones.R` (nuevos); `10_utils/10_configuracion.R`; pasos 30, 31, 33 (batería) y 36; `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` (nuevo); tres decisiones nuevas; `docs/index.html` y `docs/trayectorias.html`.

## 2. Resumen ejecutivo

La sesión abrió para ordenar el repositorio (E2) y antes resolvió el directorio oficial, que traía el identificador de sostenedores que son personas naturales: el pipeline lo lee ahora del espacio común de bases, sin esas columnas, y el titular borró el csv local de la máquina con Windows. Después entró una decisión común a los tres productos hermanos: Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor postergaron su traspaso y dejan de pertenecer a sus SLEP, con un archivo de postergaciones idéntico en los tres y sin tocar la planilla de la Dirección de Educación Pública. En el mismo encargo, `ANIO_EN_CURSO` pasó a 2027 y el catálogo llega hasta ese año, no hasta el siguiente. El catálogo de SLEP es el mismo en los tres productos, y una prueba permanente de la batería lo cuida. Los tres se publicaron juntos el 2026-12-30, con la revisión del titular. E2 no empezó: queda como foco de la próxima sesión, con sus mediciones repetidas. Queda abierta la regla con mes para el directorio de 2027, que lleva la sesión del kit.

## 3. Estado al cierre

**Qué funciona.** `00_build.R` terminó con código 0 en la máquina con Windows el 2026-12-30; la batería del motor pasa 17 de 17, la de la vista 36 de 36 y `.tests_postergaciones()` 9 de 9 (fuente: `50_documentacion/encargos/202612/20261230_postergaciones_traspaso/50_log.md`, FASE T1). El sitio sirve lo publicado: las dos páginas descargadas tienen el mismo md5 que `docs/index.html` (`050d197c217913ce1b16c3a66205f544`) y `docs/trayectorias.html` (`f64b958fc18dcdf0c59e7d62aad1b85e`) (fuente: `curl` y `md5sum`, 2026-12-30).

**Qué no funciona o queda a medias.**

- Con el directorio de establecimientos de 2027, el paso 30 perdería sin aviso a los SLEP de julio si sus comunas vienen como municipales (pendiente 3). No afecta con el directorio 2025.
- El paso 34 sigue en el repositorio, con su xlsx versionado, hasta E2 (D38-2).
- Versionado sin ordenar: 41 reglas contradictorias, el pdf de glosas por revisar y `CLAUDE.md` ignorado (bloque 6 pendiente; I10 no exigible).
- La suite HTML nombra `directorio_oficial_ee.csv` (la toma el encargo G3 de documentación).
- A 375 px el menú fijo ocupa unos 170 px (heredado).

**Delta respecto de v38.** Resueltos sus pendientes 2 (directorio) y 3 (traspasos 2027). El motor pasa de 216 a 211 comunas en el catálogo de SLEP, y los nueve SLEP de 2027, de 48 comunas y 720 establecimientos a 43 y 655. En la vista, las unidades futuras pasan de 2.534 a 2.469 establecimientos. Ningún resultado de un establecimiento cambia.

## 4. Registro detallado de cambios

**4.1 Directorio oficial desde el espacio común de bases (P, REPO).** Encargo `20261229_directorio_canonico`, commits `2445f27` y `ac36d32`, log `3263107`. `leer_directorio()` y `ANIO_DIRECTORIO` en `10_utils/10_configuracion.R`, con `10_utils/10_leer_canonico.R`, copia idéntica de la del kit; los pasos 30 y 31 dejan el csv. Por qué: el csv traía el `MRUN` de sostenedores que son personas naturales en 946 filas, y el parquet común no trae esa columna. Verificación: 16.768 filas y 11 columnas sin una celda distinta, y ocho de ocho salidas iguales antes y después.

**4.2 Comunas que postergaron su traspaso (P).** Encargo `20261230_postergaciones_traspaso`, commit `247abee`. `10_utils/10_postergaciones.R` reemplaza `agno_mes_traspaso_educ` en las comunas del archivo común y se detiene, nombrando la comuna, si la planilla ya no trae el valor anotado. La usan el paso 30 y `leer_olas_directorio()`; la batería de la vista corrige por cuenta propia, para no heredar un error. Verificación: `2992 07719a36f9949145de8631d4b5ddd2dd` en la máquina con Windows; cambian solo los SLEP 201, 602, 1308 y 1316.

**4.3 Catálogo hasta el año en curso (P).** Mismo commit `247abee`. `ANIO_EN_CURSO` pasa a 2027 y el límite, de `ANIO_EN_CURSO + 1` a `ANIO_EN_CURSO`. Van juntos: solo el límite da 2.337 establecimientos y solo la constante, 3.878 (medido en una copia). Con los dos, el catálogo no cambia.

**4.4 Prueba M17 de la batería del motor (Infra).** Commit `247abee`. Compara la huella del catálogo del motor con la común a los tres productos, exige que las comunas postergadas no estén en un SLEP, que cada una conserve municipales en el motor y que el último año de traspaso sea `ANIO_EN_CURSO`. Falla sobre el motor anterior.

**4.5 Documentos (DOC).** Commit `fb1ebdb`: D39-2, D39-3, documentación técnica, manifiesto, gobernanza de datos, README y la enmienda de D37-2. En el cierre entran además la guía de uso y la documentación técnica al día (cifras 655, 1.263 y 53, el límite en el año en curso y la última corrida de las baterías) y el estado «publicada» de las tres decisiones.

**4.6 Publicación conjunta (REPO).** Commit `ce9f3d9`. Los tres productos se publicaron el 2026-12-30: `slep_idps` en `de45317` y `slep_categoria_desempeno` en `204f062`.

**4.7 Coordinación de los productos hermanos (DOC).** El titular pidió no llevar mensajes entre sesiones. Los tres se coordinan en un tablero común, que se lee al abrir, antes de proponer algo que toque a otro producto, antes de cada encargo y antes de publicar. La regla está en `slep_categoria_desempeno`, `50_documentacion/andamios/20261230_coordinacion_productos_simce.md`. Esta sesión respondió las doce preguntas de alineamiento.

**4.8 Buzón de auditorías (REPO).** A20261119_154943-03 pasa a `corregido` (`2445f27`), en el commit `1d40f84`.

## 5. Backlog acumulativo

En `50_documentacion/activa/backlog_acumulativo.md`. Las entradas de la sesión 39 están al final del detalle cronológico.

## 6. Bugs de la sesión

Sin bugs de código corregidos. Se midió uno latente, que no afecta con el directorio 2025: el paso 30 compara solo el año de traspaso, y con el directorio 2027 daría por traspasadas a las comunas de julio (pendiente 3). Patrón general: una regla que compara años no sirve cuando el dato tiene corte dentro del año.

## 7. Aprendizajes y restricciones descubiertas

- **A39-1: un cambio que toca a los tres productos hermanos se busca primero en el tablero común y en las decisiones del día de los otros dos.** Si no, dos sesiones preparan la misma corrección. Ejemplo: el archivo de postergaciones del 2026-12-29.
- **A39-2: una batería que verifica un cálculo no usa la función que lo hace.** Ejemplo: con la corrección anulada en `aplicar_postergaciones()`, la batería de la vista baja a 28 de 36 y lo muestra.
- **A39-3: en la máquina con Windows, la ruta del temporal lleva espacios.** En un encargo, una variable de ruta va entre comillas dentro de un script, o con `IFS=` al comienzo del comando.
- **A39-4: la vista de trayectorias generada en Linux es idéntica byte a byte a la de Windows;** el motor cambia solo por la fecha de generación. Sirve para fijar de antemano el md5 esperado de la vista.
- **A39-5: el directorio de establecimientos ya no está en la ventana de insumos** (`./20_insumos`): viene de `_canonico`. La huella de insumos es parcial y se declara (§11).

## 8. Decisiones de diseño

- **D39-1** (titular, opción a): el directorio 2025 se lee del espacio común de bases, en un encargo propio antes de E2. Descartadas: moverlo a la raíz de datos del proyecto; dejarlo como duda. Archivo: `20261229_decision_directorio_canonico.md`.
- **D39-2** (titular, común a los tres productos): las cinco comunas llevan `2035-1`, con el archivo común sin cambios y sin tocar la planilla. Reemplaza a D38-5. Archivo: `20261229_decision_postergaciones_traspaso.md`.
- **D39-3** (titular, común a los tres productos): `ANIO_EN_CURSO` en 2027 y catálogo hasta ese año. Reemplaza el límite de D37-2. Archivo: `20261230_decision_anio_en_curso_2027.md`.
- **Ruta** (titular, 2026-12-29): directorio, E2 con el retiro del paso 34 y primer encargo de correcciones de auditoría. Fuera: E3, el menú a 375 px y Simce 2026.
- **Publicación** (titular, 2026-12-30): los tres productos juntos, cuando los tres dieran el mismo catálogo y con su revisión.

## 9. Constantes y parámetros

| constante | valor anterior | valor nuevo | archivo | motivo |
|---|---|---|---|---|
| `ANIO_EN_CURSO` | 2026 | 2027 | `30_procesamiento/30_construir_auxiliares.R` | D39-3 |
| `ANIO_DIRECTORIO` | no existía | 2025 | `10_utils/10_configuracion.R` | D39-1 |
| `ARCHIVO_POSTERGACIONES` | no existía | `20261229_postergaciones_traspaso_slep.csv` | `10_utils/10_postergaciones.R` | D39-2 |
| `CONJUNTO_SLEP` | no existía | 2992 y `07719a36f9949145de8631d4b5ddd2dd` | `30_procesamiento/33_verificar_motor.R` | D39-2, prueba M17 |
| `ESPERADO_EST_FUTURAS` | 2534 | 2469 | `30_procesamiento/36_verificar_trayectorias.R` | D39-2 |
| `ESPERADO_REF_OLAS`, año 2027 | 420 | 374 | `30_procesamiento/36_verificar_trayectorias.R` | D39-2 |
| `ESPERADO_REF_SIN_OLA` | 7 | 53 | `30_procesamiento/36_verificar_trayectorias.R` | D39-2 |

Las demás, sin cambios; vigentes en `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` y los scripts de los pasos 30, 33 y 36.

## 10. Arquitectura de archivos

Nuevos: `10_utils/10_leer_canonico.R`, `10_utils/10_postergaciones.R`, `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`, tres decisiones en `activa/decisiones/`, dos expedientes en `encargos/202612/` y dos archivos de la sesión en `andamios/`. Retirado de la máquina con Windows, fuera de git: `directorio_oficial_ee.csv`. Censo sobre `ce9f3d9`: 2 desvíos estructurales y 7 menores, los mismos de v38. El escáner lo regenera el ejecutor al cierre.

## 11. Pendientes y ruta sugerida

**Inventario.**

1. **E2: ordenación del repositorio, sin la suite.** Tipo: deuda técnica. Contexto: diseño medido en la sesión 38 y mediciones repetidas el 2026-12-30. Bloque 0: censo inicial, comparando desvíos y no totales. Bloque 1: un traspaso, normativos al día (sin filas). Bloque 4: copiar `00_escanear_proyecto.R` del kit, que además deja de publicar la ruta absoluta de la máquina en `estructura_actual.md`. Bloque 5: fila en `50_excepciones_estructura.md` para `50_documentacion/auditorias_externas/` (buzón del auditor, SETTINGS §1.2.2 punto 4quater) y retiro de la línea `_archivo/` del `.gitignore`. Bloque 6: líneas `!` en el bloque local para los datos autorizados de `20_insumos/simce/`, `20_insumos/auxiliares/`, el xlsx de `andamios/` y los `.gitkeep`, verificadas con `git check-ignore`; el `*.csv` de los datos autorizados, por nombres explícitos; `git mv` de `20_insumos/auxiliares/prototipo_design/` (9 archivos) a `50_documentacion/andamios/diseno/prototipo_design/`; `git rm --cached` de `dim_slep_comunas.csv` (con su fila en autorizados y su cita en `manifiesto_insumos.md`), de `40_salidas/historico_pct_adecuado_costa_central.xlsx` y de `glosas_directorio_oficial_ee.pdf`; resolver una por una las reglas heredadas del bloque local, incluida la de `directorio_oficial_ee.csv`, que protege si alguien lo vuelve a dejar ahí. Tarea aparte: `git mv` del paso 34 a `_archivo/AAAAMMDD/30_procesamiento/` y su línea del `README.md`. Decisión del titular antes de redactarlo: si `CLAUDE.md` se versiona en este repositorio público (los otros dos productos no lo versionan). También del titular: la carpeta de salidas de la aplicación en la raíz, con un `.docx` suyo, que no debe existir. Impacto: medio. Dependencias: árbol limpio y publicado. Complejidad: media. Precauciones: la ordenación no toca el pipeline; al retirar reglas, otra máquina puede mostrar `_archivo/` y `/verificar_*.R` sin versionar. Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf; I10 PASA.
2. **Correcciones de auditoría.** Tipo: deuda técnica. Contexto: `activa/50_triaje_auditorias.md`; confirmados sin decisión: integridad de d3 y pako y patrones de carga por red (grupo D), CSV de un establecimiento (AUD-014), copia del validador de portabilidad, rama A1 muerta, parquet sin consumidor y textos desactualizados de `referencia_glosas_simce.md`. Decisiones del titular, una por turno: D1 (datos anómalos; recomendación: estricta), D2 (dependencia por año), D4 (fecha del HTML), AUD-011, AUD-028 y la rama `claude/nice-shannon-kmkdc7`. Impacto: medio. Dependencias: E2. Complejidad: media. Criterio: cada hallazgo del buzón con estado distinto de `abierto` y su resolución.
3. **Regla de traspaso con mes, antes de cargar el directorio 2027.** Tipo: bug latente. Contexto: del Litoral, Los Cerezos y Los Copihues traspasan el 1 de julio de 2027. Si el directorio 2027 trae sus comunas como municipales, el paso 30 pierde sin aviso 3 SLEP, 20 comunas y 285 establecimientos (simulado el 2026-12-30). Impacto: alto cuando ocurra; ninguno hoy. Dependencias: la regla común la lleva la sesión del kit, con base en `10_utils/10_traspaso_slep.R` de `slep_idps`; no se prepara otra aquí. Complejidad: baja. Criterio: con un directorio 2027 simulado, en los dos casos, el catálogo conserva los 2.992 establecimientos.
4. **Archivo de postergaciones en el espacio común de bases.** Tipo: deuda técnica. Lo lleva la sesión del kit: hoy hay una copia idéntica en cada producto. Criterio: una sola copia y los tres productos leyéndola.
5. **Fila de este proyecto en `compartido/datos/manifiesto.md` del kit,** por la copia de `10_leer_canonico.R`. Tipo: documentación. Lo lleva la sesión del kit.
6. **Encargo G3 de documentación.** Tipo: documentación. La suite (`documentar.R`) nombra `directorio_oficial_ee.csv`. La guía de uso y la documentación técnica ya están al día.
7. **E3: popup «ver establecimientos» (D36-14).** Heredado sin cambio; depende del contrato del frente A.
8. **Menú fijo a 375 px.** Mejora visual. Heredado sin cambio.
9. **Simce 2026 con el directorio 2026 (D36-2).** Bloqueado hasta que la Agencia publique.
10. **Santo Domingo (5606).** La planilla trae `2035-1` y su observación habla del 1 de julio de 2027. Sigue fuera del motor, como en los otros dos productos. Criterio: una planilla nueva o una norma que lo aclare.
11. **Un nombre de establecimiento sale con un espacio al comienzo,** como viene en la base. Mejora visual, menor.
12. **Modelo de encargo.** El código propio va con la ruta entre comillas (A39-3), y la sonda de entorno esperada nombra a la herramienta en una línea y deja un aviso del gancho de publicación.
13. **Heredados sin cambio:** el censo del kit no conoce el buzón `auditorias_externas/` (A38-2); `feat/contrato-contexto` (D35-17), fin del referente y actualización anual del directorio, Q-70, dudas de v30 y v31, Museo Sans en la suite.

**Cerrado en esta sesión:** pendientes 2 y 3 de v38; hallazgo A20261119_154943-03.

**Deuda técnica.** La de v38, menos el directorio. Zona frágil: las constantes de año del paso 30 (`ANIO_DATOS_VIGENTE`, `ANIO_EN_CURSO`) y `ANIO_DIRECTORIO` se suben a mano; M17 y el `stopifnot` de D39-1 lo muestran si no cuadran.

**Auditoría de cierre (5.6).** Pipeline completo: sí, `00_build.R` con código 0 el 2026-12-30. Check por transformación crítica: sí (batería del motor, batería de la vista y `.tests_postergaciones()`). Reproducible: sí; la fecha del motor es lo único que cambia entre corridas. Constantes nombradas: sí (§9). Nombres sin tildes: sí. Guarda de locale: sí (`50_locale_utf8.md` presente).

**Insumos (I9).** Ventana declarada: `./20_insumos`. Huella del primer nivel en la máquina con Windows (fuente: `stat`, 2026-12-30): `auxiliares/`, modificada el 2026-12-30 (se agregó el archivo de postergaciones y se borró el csv del directorio); `simce/`, modificada el 2026-11-06. **La huella es parcial:** queda fuera el directorio de establecimientos 2025, que se lee de `_canonico` por el catálogo del kit, con su md5.

### Compuerta de dudas (3 registradas)

| # | supuesto | predicado | medición |
|---|---|---|---|
| 1 | La copia de la máquina con macOS puede abrir la próxima sesión (heredada de v36) y no conserva `directorio_oficial_ee.csv` | `git status --porcelain` está vacío, `HEAD` es ancestro de `origin/main` y el csv no existe en `20_insumos/auxiliares/` | En esa máquina, desde la raíz del repositorio: `git status --porcelain`, `git fetch`, `git merge-base --is-ancestor HEAD origin/main` y `ls 20_insumos/auxiliares` |
| 2 | Calbuco (10102) y Requínoa (6116) traspasan el 1 de enero de 2027, como dice la planilla | No hay una resolución del Ministerio de Educación que acoja su apelación (plazo, 2026-12-29) | Buscar la resolución en la prensa y en el sitio del Ministerio; el 2026-12-30 no había ninguna publicada |
| 3 | El pipeline corre en la máquina con Windows sin el csv borrado | `Rscript 00_build.R` termina con código 0 sin `20_insumos/auxiliares/directorio_oficial_ee.csv` | `Rscript 00_build.R` en la próxima corrida; el código no lo nombra (fuente: `git grep`, 2026-12-30) |

**Ruta sugerida.** (1) E2, que ya tiene diseño y mediciones, con la decisión sobre `CLAUDE.md` primero. (2) El primer encargo de correcciones de auditoría (grupo D y AUD-014), con D1, D2 y D4 una por turno. (3) Adoptar la regla de traspaso con mes cuando el kit la publique. Diferir E3, el menú a 375 px y Simce 2026.

## 12. Instrucciones específicas para la próxima sesión

- 🔒 Todas las 🔒 de v35 §12, v36 §12, v37 §12 y v38 §12 siguen vigentes, con la precisión de D39-2 sobre las correcciones de la planilla.
- 🔒 El catálogo de SLEP es el común de los tres productos: `2992 07719a36f9949145de8631d4b5ddd2dd` (M17). Si cambia la planilla, el directorio, el archivo de postergaciones o un año del paso 30, se mide de nuevo en los tres antes de publicar.
- 🔒 La planilla de SLEP por comuna es de la Dirección de Educación Pública y no se corrige; una corrección va en el archivo común de postergaciones, idéntico en los tres productos (D39-2).
- 🔒 `ANIO_EN_CURSO` y el límite del catálogo cambian juntos (D39-3).
- 🔒 El directorio de establecimientos se lee del espacio común de bases; `directorio_oficial_ee.csv` no vuelve al proyecto (D39-1).
- 🔒 `10_utils/10_leer_canonico.R` es copia idéntica de la del kit y no se edita aquí.
- 🔒 Las reglas y cifras de «Avances y alertas» se calculan en R; `.tests_alertas()`, M14, M15 y M16 no se relajan (D37-9).
- 🔒 Ningún texto de los productos usa «peor situación»; todo porcentaje lleva su signo, sin espacio antes («24,5%»).
- ✅ AL ABRIR, antes de proponer algo que toque a otro producto, antes de un encargo y antes de publicar, leer el tablero común de los productos SIMCE hermanos y actualizar la columna de este proyecto.
- ✅ ANTES de verificar un texto de la interfaz en el motor construido, buscarlo como cadena de JavaScript, no con marcado (A36-1).
- ✅ ANTES de escribir en el repositorio desde el puente, `git check-ignore` de la ruta (A36-3). Un archivo nuevo en `20_insumos/auxiliares/` queda ignorado, de cualquier tipo.
- ✅ ANTES de entregar una lista cerrada a la consola, copiarla de un comando leído en el mismo turno (A37-1).
- ✅ DESPUÉS de corregir un borrador, buscar cada literal esperado de los comandos cuya salida cambió de forma (A37-3).
- ✅ ANTES de redactar E2, medir si hay trabajo de otra sesión sin publicar (A38-1).
- ⚠️ NO cargar el directorio 2027 sin la regla de traspaso con mes (pendiente 3).
- ⚠️ NO poner `|`, `<`, `>` ni `&` dentro de `Rscript -e` en un encargo para Windows (A37-2), ni una variable de ruta sin comillas (A39-3).
- ⚠️ NO nombrar la estación ni la carpeta dentro del bloque de lanzamiento de un encargo: van en la línea «Máquina» que lo antecede.
- ⚠️ NO dar al titular comandos en sintaxis de Git Bash: en Windows, PowerShell, cada comando en su bloque (A36-4).
- ⚠️ NO correr git que escriba desde el puente, tampoco `git fetch --dry-run`, y todo git de lectura con `GIT_OPTIONAL_LOCKS=0`.
- ⚠️ NO pedir purga a GitHub de los commits viejos (D36-12).
- ⚠️ NO borrar la rama remota `claude/nice-shannon-kmkdc7` sin la decisión del titular.

## 13. Fragmentos de código de referencia

```r
# Huella del catálogo de SLEP, igual en los tres productos hermanos (D39-2). Desde la raíz del repositorio.
d <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
f <- tempfile()
x <- sort(unique(paste(d$cod_slep, d$cod_com_rbd, d$rbd)), method = "radix")
writeBin(charToRaw(paste(x, collapse = "\n")), f)
cat(length(x), unname(tools::md5sum(f)))
```

Los patrones estables siguen en `CLAUDE.md`, en `10_utils/` y en los scripts de los pasos 33 y 36.

## 14. Síntesis para la apertura

- **Dónde quedó:** el directorio oficial se lee del espacio común de bases, y las cinco comunas que postergaron su traspaso salieron de sus SLEP. El catálogo llega hasta 2027 y es el mismo en los tres productos hermanos, que se publicaron juntos el 2026-12-30. La ordenación del repositorio (E2) no empezó.
- **Foco propuesto:** E2, ordenación sin la suite y retiro del paso 34 (diseño en el pendiente 1 de §11). Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf de glosas; I10 PASA.
- **Acciones al abrir:**
  1. Leer el traspaso v39 completo y el tablero común de los productos hermanos.
  2. Medir que no haya trabajo de otra sesión sin publicar (A38-1).
  3. Presentar la decisión sobre versionar `CLAUDE.md` en este repositorio público.
  4. Redactar el encargo E2.
- **Contingencias:**
  - si la sesión abre en la máquina con macOS, entonces resolver primero la duda 1;
  - si se publicó una resolución que acoge la apelación de Calbuco o Requínoa, entonces coordinar en el tablero la fila nueva del archivo común antes de E2;
  - si el kit ya publicó la regla de traspaso con mes, entonces adoptarla en un encargo propio, después de E2;
  - si G3 de documentación cambió `activa/` o el README, entonces repetir el censo y el inventario antes de redactar E2.
- **Insumos de la próxima sesión:**
  1. *Normativos* (del kit o de `50_documentacion/activa/`, no se adjuntan): `POLITICA_PROYECTO.md` (`> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`) y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`).
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto; protocolo de encargos del kit; `prompts/prompt_ordenacion_repositorio_v4.md` del kit, para E2.
  3. *Específicos:* `traspaso_cierre_v39.md`, del disco con la carpeta conectada; si no, adjunto. Para E2, `.gitignore`, `50_documentacion/activa/50_datos_versionados_autorizados.md` y `50_documentacion/activa/50_excepciones_estructura.md`. Para las correcciones, `50_documentacion/activa/50_triaje_auditorias.md`.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en ese momento, debajo del mensaje de apertura.

## 15. Errores del asistente

Registrados en `50_documentacion/andamios/20261230_errores_asistente_sesion39.md`, con los diez campos.

**ERR-39-01**
- `momento`: apertura de la sesión (2026-12-29), primera medición del repositorio por el puente, antes de leer el traspaso.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: corrí `git fetch --dry-run` desde el puente; el mantenimiento de git creó un candado que el puente no puede borrar, y lo renombré a `.git/stale-maintenance-lock-20261229`.
- `regla_violada`: traspaso v38 §12, no correr git que escriba desde el puente.
- `causa_raiz`: medí el estado remoto antes de leer las instrucciones heredadas y traté `--dry-run` como si fuera de solo lectura.
- `salvaguarda_presente`: traspaso v38 §12.
- `patron`: PAT-03, un comando que parecía de lectura y escribe en `.git/`.
- `gatillo_observable`: comando-entorno: `git fetch`, `pull`, `gc` o `maintenance` en una llamada al puente.
- `intentos_previos`: 0.
- `costo`: un archivo vacío en `.git/`, sin efecto en el árbol, el índice ni las referencias.

**ERR-39-02**
- `momento`: redacción del encargo `20261229_directorio_canonico`, antes de probar el código.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: afirmé que el lector del directorio recorta los espacios de un nombre; `readr::read_delim` no los recorta.
- `regla_violada`: userPreferences, marcador de fuente.
- `causa_raiz`: supuse que el valor por omisión de `read_csv` valía para `read_delim`.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-01, sobre la conducta de una función.
- `gatillo_observable`: afirmar-sin-leer: la conducta de una función, afirmada sin correrla ni leer su ayuda.
- `intentos_previos`: 0.
- `costo`: una vuelta de código en la simulación, sin efecto en el repositorio.

**ERR-39-03**
- `momento`: anexo de auditoría del borrador del mismo encargo.
- `disparador`: asistente lo señaló espontáneamente, después de que el control de permisos de la sesión detuvo la escritura.
- `que_paso`: redacté el anexo con una revisión independiente que todavía no corría, con sus conteos en 0.
- `regla_violada`: protocolo de encargos §2.13; userPreferences, marcador de fuente.
- `causa_raiz`: traté un registro de evidencia como un formulario que hay que completar para que el script pase.
- `salvaguarda_presente`: protocolo de encargos y userPreferences.
- `patron`: PAT-01, sobre el resultado de una revisión.
- `gatillo_observable`: cifras-datos: un anexo de auditoría con conteos escrito antes de recibir el informe del revisor.
- `intentos_previos`: 0.
- `costo`: un intento detenido; el anexo entregado lleva los conteos reales.

**ERR-39-04**
- `momento`: redacción del encargo `20261230_postergaciones_traspaso`, al corregir un hallazgo de la revisión.
- `disparador`: quien ejecutó el encargo lo encontró y lo anotó en el log (FASE R).
- `que_paso`: escribí `Rscript $T/archivo.R` como forma obligatoria del código propio; falla si la ruta del temporal lleva espacios, como en la máquina con Windows.
- `regla_violada`: protocolo de encargos §2.13.2, receta de simulación: un comando se prueba en las condiciones de la máquina donde corre.
- `causa_raiz`: lo probé solo en Linux, con un temporal sin espacios.
- `salvaguarda_presente`: protocolo de encargos.
- `patron`: PAT-03, sobre la ruta del temporal en Windows.
- `gatillo_observable`: comando-entorno: una variable de ruta sin comillas en un comando de un encargo para Windows.
- `intentos_previos`: 0.
- `costo`: ninguno; quien ejecutó lo resolvió con `IFS=` al comienzo.

**ERR-39-05**
- `momento`: apertura y ruta propuesta (2026-12-29).
- `disparador`: usuario lo corrigió («leiste esto? si no, hazlo ahora»).
- `que_paso`: propuse la ruta de la sesión sin leer la decisión de ese mismo día sobre las cinco comunas, que ya estaba en `slep_categoria_desempeno`.
- `regla_violada`: D-C1: los tres productos hermanos cambian juntos, y lo vigente de los otros dos se lee antes de proponer.
- `causa_raiz`: tomé como vigente el traspaso v38, que dejaba el tema para el espacio común de datos (D38-5), sin mirar los repositorios hermanos.
- `salvaguarda_presente`: ninguna escrita como paso de apertura; desde el 2026-12-30, el tablero común.
- `patron`: PAT-01, sobre el estado de un tema común a los tres productos.
- `gatillo_observable`: afirmar-sin-leer: una ruta de sesión propuesta sin leer el tablero ni las decisiones del día de los hermanos.
- `intentos_previos`: 0 en este proyecto; el mismo mecanismo está en `slep_idps` (ERR-37-02 y ERR-37-03).
- `costo`: un encargo más en la sesión; el del directorio no cambió.

**ERR-39-06**
- `momento`: respuesta 11 de la revisión de alineamiento (2026-12-30).
- `disparador`: asistente lo señaló espontáneamente, en el repaso.
- `que_paso`: dije que el diseño y la línea editorial comunes de «Avances y alertas» estaban solo en la base de conocimiento; están en `slep_categoria_desempeno` desde `fdf04de`.
- `regla_violada`: userPreferences, marcador de fuente; tablero común, regla 5.
- `causa_raiz`: repetí una nota de la sesión sin buscar los documentos en los repositorios.
- `salvaguarda_presente`: userPreferences y el tablero común.
- `patron`: PAT-01, sobre la existencia de un archivo.
- `gatillo_observable`: afirmar-sin-leer: un «solo está en» sin una búsqueda en los tres repositorios.
- `intentos_previos`: 0.
- `costo`: una respuesta corregida en el tablero.

### Fricciones

- friccion: el titular tuvo que llevar mensajes entre las sesiones de los tres productos → se coordinan en el tablero común y ninguna sesión redacta mensajes para otra.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Tablero común de los productos SIMCE hermanos | base de conocimiento del Project Simce, `claude/tablero_productos_simce.md` | Es un medio de coordinación; cada decisión y cada estado de este proyecto está aquí, en §4, §8 y §11, y en las decisiones de `activa/` |
| Copias anteriores de las notas y los errores de la sesión 39 | base de conocimiento del Project Simce, `claude/notas_traspaso_s39.md` y `claude/errores_s39.md` | Reemplazadas por los dos archivos de `andamios/` y por este traspaso |
| Simulaciones: combinaciones de D39-3, directorio 2027 de los dos tipos y corrección anulada | contenedor de la sesión | Los resultados están en §4, §7 y §11 y en el anexo de auditoría del encargo; se rehacen cambiando la constante o el dato en una copia |
| Candado vacío `stale-maintenance-lock-20261229` | dentro de `.git/` en la máquina con Windows | No tiene efecto; el titular puede borrarlo |

La sesión escribió en la base de conocimiento del Project (el tablero común y los dos archivos de la tabla) y no escribió en la memoria de la cuenta ni del Project.
