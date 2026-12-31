# Traspaso de cierre v40: slep_simce_adecuado

## 1. Identificación

- **Proyecto:** `slep_simce_adecuado`, motor de comparación interactivo de resultados Simce por estándares de aprendizaje, con la vista de trayectorias de los Servicios Locales.
- **Versión del traspaso:** v40. **Fecha:** 2026-12-31. **Sesión:** 40 (abierta el 2026-12-30 en `estacion_windows`, `bf61d5b`).
- **Foco:** puntajes promedio Simce para la ficha y estándares de 2013 (D40-1 a D40-3); después, a pedido del titular, auditoría de las cifras publicadas contra la página de la Agencia y las correcciones que resultaron (D40-4 a D40-7).
- **Entorno:** sesión de chat con puente a la máquina con Windows (lectura, edición de archivos y git de solo lectura con `GIT_OPTIONAL_LOCKS=0`), el navegador integrado para leer la página de la Agencia y un contenedor con R para simular. Un encargo y los mensajes de cada corrección y publicación corrieron en la consola de la máquina con Windows.
- **Normativos usados:** `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` y `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (fuente: `head -5` en `gobernanza/` del kit, `bb43131`, 2026-12-31; las copias de `activa/` tienen el mismo md5).
- **`main` previo al commit de cierre:** `12ddc12`, publicado (fuente: `git rev-parse HEAD origin/main`, 2026-12-31).
- **Archivos principales creados o modificados:** `10_utils/10_bases_simce.R`, `10_utils/10_puntajes.R` y `30_procesamiento/35_generar_puntajes.R` (nuevos); `10_utils/10_configuracion.R` y `10_utils/10_utils.R`; pasos 31, 33 y 36 con sus plantillas y baterías; `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv` (nuevo); siete decisiones nuevas; `docs/index.html` y `docs/trayectorias.html`.

## 2. Resumen ejecutivo

La sesión abrió con dos pedidos que venían de la ficha de establecimiento: los puntajes promedio Simce desde 1998 y el motivo de las marcas de 2015. En el mismo encargo, los estándares de 2013 entraron al motor y a la vista. Al publicar, el titular pidió contrastar las cifras con la página de la Agencia, porque le preocupaba que el sitio dijera 35% donde la Agencia dice 34%. La auditoría de 50 establecimientos le dio la razón: los rótulos sin decimal partían de un porcentaje ya redondeado y Elemental se calculaba por resta. Desde entonces cada nivel sale del número de estudiantes y se muestra con un decimal. La auditoría destapó además dos vacíos de marcas: las de 2014, que el motor no usaba, y las de 2018 en 2° medio, que la base no trae y se leyeron una por una en lo que publica la Agencia. Las tres correcciones están publicadas, y en los 640 resultados auditados coinciden los tres porcentajes y las marcas. E2, la ordenación del repositorio, no empezó y queda como foco de la próxima sesión.

## 3. Estado al cierre

**Qué funciona.** `00_build.R` terminó con código 0 en la máquina con Windows el 2026-12-31; la batería del motor pasa 23 de 23, la de la vista 38 de 38 y `.tests_agregar_ponderado()` 10 de 10 (fuente: reporte de la consola del 2026-12-31, D40-7). El sitio sirve lo publicado: las dos páginas descargadas tienen el mismo md5 que `docs/index.html` (`f6931e7398a236429266af68ec22ba45`) y `docs/trayectorias.html` (`e617cdf7df4b01c2512cad5b4734a681`) (fuente: el mismo reporte y `md5sum` por el puente). El motor publicado coincide con la ficha de la Agencia en 640 de 640 resultados, en los tres niveles y en las marcas.

**Qué no funciona o queda a medias.**

- En 4° básico, el total del país queda entre 0,2 y 0,9 puntos mejor que el oficial, todos los años. No se puede corregir con las bases, y la nota metodológica lo dice.
- La suite de documentación (`50_documentacion/suite/`) describe la serie desde 2014 y las reglas anteriores de redondeo y de marcas (pendiente 6).
- El build avisa que `renv` está desincronizado (duda 3).
- Con el directorio de establecimientos de 2027, el paso 30 perdería sin aviso a los SLEP de julio (pendiente 3, heredado).
- El paso 34 sigue en el repositorio hasta E2 (D38-2).
- Versionado sin ordenar: 42 desvíos (41 reglas contradictorias y el pdf de glosas por revisar); bloque 6 pendiente e I10 no exigible.
- A 375 px el menú fijo ocupa unos 170 px (heredado).

**Delta respecto de v39.** La serie empieza en 2013 y no en 2014. Los porcentajes van con un decimal en todos los rótulos. Las filas con simbología adicional pasan de 1.699 a 2.260: 132 de 2013, 309 de 2014 y 120 de 2018. La batería del motor pasa de 17 a 23 pruebas y la de la vista, de 36 a 38. Hay un producto nuevo, `simce_puntaje_rbd.parquet`, que no va al sitio.

## 4. Registro detallado de cambios

**4.1 Puntajes promedio Simce desde 1998 (P).** Encargo `20261230_puntajes_y_2013`, commit `e2420b7`. El paso 35 escribe `simce_puntaje_rbd.parquet`, con 387.496 filas de 37 bases, y su registro. Las 19 bases de 1998 a 2013 se leen de la carpeta de datos de `slep_ficha_establecimiento`, comprobadas con su md5, y ese lugar es provisorio. Verificación: los conteos y sumas de cada base son los que midió la ficha con dos lectores.

**4.2 Motivo de las marcas de 2015 (UI).** Commit `f6a69a6`. La Agencia no publicó el significado de los códigos de ese año, y el motor lo dice en vez de usar la tabla de 2025, que los datos contradicen. Lo cuida M18.

**4.3 Estándares de 2013 (P).** Commit `dab4f55`. Entran 15.567 resultados. El referente municipal sigue anclado en 2014. Ninguna cifra desde 2014 cambió con todos los establecimientos; lo cuida D15.

**4.4 Un solo redondeo en el motor (P).** Commit `91a3469` (D40-4). El motor suma numeradores enteros y redondea al mostrar, como la vista. D40-5 reemplazó ese mismo día el origen del numerador, el Elemental por resta y los rótulos sin decimal.

**4.5 Auditoría contra la página de la Agencia (D).** 50 establecimientos sorteados con la semilla 20261231 antes de abrir la página, 640 resultados de 2016 a 2025, y 43 valores de 2013 a 2015 en los informes en PDF. Antes de D40-5: Adecuado igual en 640, Insuficiente en 639 y Elemental en 482; 71 tenían algún rótulo sin decimal corrido un punto. Método y resultados, en `20261231_decision_porcentajes_un_decimal.md`.

**4.6 Porcentajes con un decimal, desde el número de estudiantes (UI, P).** Commit `f41b876` (D40-5). `estudiantes_nivel()` y `afirmar_estudiantes_enteros()` en `10_utils/10_utils.R`. Cada nivel se redondea por su cuenta, y los tres pueden sumar 99,9% o 100,1%. En la línea histórica, el tramo de 2019 a 2021 se dibuja más angosto para que cada cifra quepa sobre su punto. Verificación: 640 de 640 en los tres niveles, y M19 a M21.

**4.7 Marcas de 2014 (D).** Commit `f41b876` (D40-6). Reemplaza a D37-7, cuya premisa era falsa: la Agencia sí marca los estándares de ese año. Cambian 309 filas y ninguna cifra por defecto. Lo cuida M22.

**4.8 Marcas de 2018 en 2° medio (D).** Commit `fb48a47` (D40-7). La base no trae marcas en los resultados. Los 246 que señala su columna `marcadif` se leyeron uno por uno en lo que publica la Agencia: 120 llevan «*» y 126 no llevan signo. Están en `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv`, y `marcas_2018()` detiene el paso 31 si el archivo y la base no calzan. Lo cuida M23.

**4.9 Documentos (DOC).** Commits `0dedf2e`, `acc94da`, `51aa6cd` y `19208f1`: siete decisiones, documentación técnica, guía de uso, manifiesto, glosas, datos autorizados y README.

**4.10 Publicaciones (REPO).** `3be993d` (D40-2 y D40-3), `4850f37` (D40-4), `9925b1e` (D40-5 y D40-6) y `12ddc12` (D40-7), cada una con la revisión y la autorización del titular.

**4.11 Dudas cerradas en los repasos.** Una comuna completa (Quintero, 4° básico, Lectura 2025), sumada desde la ficha, da lo que muestra el motor. El motor y la vista coinciden en las 1.800 combinaciones de Servicio Local, nivel, prueba y año. «Avances y alertas» no cambió con D40-7. El pipeline corre sin el csv del directorio borrado (duda 3 de v39).

## 5. Backlog acumulativo

En `50_documentacion/activa/backlog_acumulativo.md`. Las entradas de la sesión 40 están al final del detalle cronológico.

## 6. Bugs de la sesión

- **Rótulos corridos un punto.** Síntoma: el motor decía 35% donde la Agencia publica 34,5%. Causa raíz: el rótulo sin decimal redondeaba un porcentaje que ya venía redondeado (10 de 29 es 34,48%). Solución: el numerador es el número de estudiantes y todo rótulo lleva un decimal (`10_utils/10_utils.R`, `estudiantes_nivel()`; `30_procesamiento/33_motor_template.html`). Criterio: M20 y M21. Patrón: un porcentaje publicado no es el dato, el dato es el conteo del que salió. Estado: resuelto.
- **Elemental distinto del oficial en 0,1.** Causa raíz: se calculaba por resta para que los tres sumaran 100. Solución: cada nivel se redondea por su cuenta. Criterio: M19. Patrón: forzar una suma exacta traslada el error a una cifra que el lector sí puede comparar. Estado: resuelto.
- **Año sin marcas por una premisa falsa (2014) y por un vacío de la fuente (2018).** Causa raíz: se confió en la columna de marcas sin contrastarla con lo que la Agencia muestra. Solución: D40-6 y D40-7. Criterio: M22 y M23. Patrón: un año, nivel y prueba sin ninguna marca es una señal que hay que revisar. Estado: resuelto.
- **Una cifra oculta en la línea histórica en Windows.** Causa raíz: Chrome de Windows ajusta el ancho de la letra a tamaños chicos y la dibuja más ancha que en Linux. Solución: `text-rendering="geometricPrecision"` y una pausa más angosta. Criterio: M21. Estado: resuelto.

## 7. Aprendizajes y restricciones descubiertas

- **A40-1: una regla de cálculo o de redondeo se contrasta con la página de la Agencia antes de proponerla.** Ejemplo: D40-4 duró unas horas.
- **A40-2: antes de escribir que un dato no existe, se revisan todas las columnas de la base.** Ejemplo: `marcadif` de 2018.
- **A40-3: los builds de este proyecto van con la biblioteca de `renv`,** sin `--no-init-file` ni `RENV_ACTIVATE_PROJECT=FALSE`. Sin ella se usa otra versión de arrow y cambia el md5 de los parquet, con los mismos datos. Esas dos opciones sirven solo para consultas sueltas.
- **A40-4: el ancho de un texto se mide en el navegador de Windows antes de fijar medidas.** Linux lo dibuja más angosto.
- **A40-5: un cambio en `simce_rbd.parquet` se avisa en el tablero antes de lanzarlo,** porque `slep_ficha_establecimiento` lo copia y lo comprueba con su md5.
- **A40-6: un mensaje de consola da margen para resolver lo que no cambia datos, cifras, textos ni decisiones, y se detiene solo en condiciones marcadas.** El titular interviene una vez, para publicar.
- **A40-7: en los informes de la Agencia, «*» son causas ajenas a la Agencia (código 2) y «**», causas ajenas al establecimiento (código 3).** Lo define el anexo de simbología de los informes de 2015 y 2018.

## 8. Decisiones de diseño

- **D40-1** (titular): producto de puntajes promedio para la ficha; las bases de 1998 a 2013 se leen de la carpeta de datos de la ficha hasta que estén en el espacio común. Archivo: `20261230_decision_puntajes_y_bases_historicas.md`.
- **D40-2** (titular): los estándares de 2013 entran al sitio, con el referente anclado en 2014. Archivo: `20261230_decision_estandares_2013.md`.
- **D40-3** (titular): el motor dice que el significado de las marcas de 2015 no está publicado. Archivo: `20261230_decision_marcas_2015.md`.
- **D40-4** (titular; vigente en parte): un solo redondeo en el motor. Archivo: `20261231_decision_redondeo_unico_motor.md`.
- **D40-5** (titular): un decimal en todos los rótulos y cada nivel desde el número de estudiantes. Descartada: rótulos sin decimal bien redondeados. Archivo: `20261231_decision_porcentajes_un_decimal.md`.
- **D40-6** (la sesión, con la instrucción del titular de avanzar de forma autónoma; publicada con su autorización): marcas de 2014. Reemplaza a D37-7. Archivo: `20261231_decision_marcas_2014.md`.
- **D40-7** (titular): marcas de 2018 en 2° medio desde lo que publica la Agencia. Descartada: deducirlas solo con las bases, que dejaba 34 sin resolver. Archivo: `20261231_decision_marcas_2018.md`.

## 9. Constantes y parámetros

| constante | valor anterior | valor nuevo | archivo | motivo |
|---|---|---|---|---|
| `ANIO_INICIO` | 2014 | 2013 | `10_utils/10_configuracion.R` | D40-2 |
| `ANIOS_HISTORICOS` | no existía | 2013 | `10_utils/10_configuracion.R` | D40-2 |
| `ANIO_ANCLA_REFERENTE` | no existía (era el primer año de la serie) | 2014 | `30_procesamiento/36_funciones_trayectorias.R` | D40-2 |
| `ANIO_MARCAS_SIN_GLOSA` | no existía | 2015 | `10_utils/10_configuracion.R` | D40-3 |
| `ESCALA_PCT` | 10, en `36_funciones_trayectorias.R` | 10, común a las dos páginas | `10_utils/10_configuracion.R` | D40-4 |
| `MEDIO_DECIMO_PCT` | no existía | 0,05 | `10_utils/10_configuracion.R` | D40-5 |
| `CODIGOS_LITERALES_2014` | no existía | «Alumnos insuficientes» es el código 3 | `10_utils/10_configuracion.R` | D40-6 |
| `ARCHIVO_MARCAS_2018`, `CODIGO_MARCADIF_2018` y `CODIGOS_SIGNO_AGENCIA` | no existían | el archivo de marcas, «3», y «*» = 2 y «**» = 3 | `10_utils/10_configuracion.R` | D40-7 |
| `ESPERADO_FILAS_VALIDAS` | 142353 | 157920 | `30_procesamiento/36_verificar_trayectorias.R` | D40-2 |
| `ESPERADO_FILAS_SIMB` | 1699 | 2260 | `30_procesamiento/36_verificar_trayectorias.R` | D40-2, D40-6 y D40-7 |

Las demás, sin cambios; vigentes en `10_utils/10_configuracion.R`, `10_utils/10_alertas.R` y los scripts de los pasos 30, 33 y 36.

## 10. Arquitectura de archivos

Nuevos: `10_utils/10_bases_simce.R`, `10_utils/10_puntajes.R`, `30_procesamiento/35_generar_puntajes.R`, `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv`, siete decisiones en `activa/decisiones/`, un expediente en `encargos/202612/` y dos archivos de la sesión en `andamios/`. Censo sobre `12ddc12`: 2 desvíos estructurales y 7 menores, los mismos de v39 (fuente: `95_censar_estructura.R`, 2026-12-31). El escáner lo regenera el ejecutor al cierre.

## 11. Pendientes y ruta sugerida

**Inventario.**

1. **E2: ordenación del repositorio, sin la suite.** Tipo: deuda técnica. Contexto: diseño medido en la sesión 38 y repetido en la 39. Bloque 0: censo inicial, comparando desvíos y no totales. Bloque 1: un traspaso y normativos al día. Bloque 4: copiar `00_escanear_proyecto.R` del kit, que deja de publicar la ruta absoluta de la máquina en `estructura_actual.md`. Bloque 5: fila en `50_excepciones_estructura.md` para `50_documentacion/auditorias_externas/` y retiro de la línea `_archivo/` del `.gitignore`. Bloque 6: líneas `!` en el bloque local para los datos autorizados de `20_insumos/simce/`, `20_insumos/auxiliares/`, el xlsx de `andamios/` y los `.gitkeep`, verificadas con `git check-ignore` (las de `20261229_postergaciones_traspaso_slep.csv` y `20261231_marcas_simce_2m_2018.csv` ya están); el `*.csv` de los datos autorizados, por nombres explícitos; `git mv` de `20_insumos/auxiliares/prototipo_design/` (9 archivos) a `50_documentacion/andamios/diseno/prototipo_design/`; `git rm --cached` de `dim_slep_comunas.csv` (con su fila en autorizados y su cita en `manifiesto_insumos.md`), de `40_salidas/historico_pct_adecuado_costa_central.xlsx` y de `glosas_directorio_oficial_ee.pdf`; resolver una por una las reglas heredadas del bloque local. Tarea aparte: `git mv` del paso 34 a `_archivo/AAAAMMDD/30_procesamiento/` y su línea del `README.md`. Decisión del titular antes de redactarlo: si `CLAUDE.md` se versiona en este repositorio público (los otros dos productos no lo versionan). También del titular: la carpeta de salidas de la aplicación en la raíz, con un `.docx` suyo, que no debe existir. Impacto: medio. Dependencias: árbol limpio y publicado. Complejidad: media. Principios: POLITICA §2 y §3. Precauciones: la ordenación no toca el pipeline; al retirar reglas, otra máquina puede mostrar `_archivo/` y `/verificar_*.R` sin versionar. Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf; I10 PASA.
2. **Correcciones de auditoría.** Tipo: deuda técnica. Contexto: `activa/50_triaje_auditorias.md`; confirmados sin decisión: integridad de d3 y pako y patrones de carga por red (grupo D), CSV de un establecimiento (AUD-014), copia del validador de portabilidad, rama A1 muerta, parquet sin consumidor y textos desactualizados de `referencia_glosas_simce.md`. Decisiones del titular, una por turno: D1 (datos anómalos; recomendación: estricta), D2 (dependencia por año), D4 (fecha del HTML), AUD-011, AUD-028 y la rama `claude/nice-shannon-kmkdc7`. Impacto: medio. Dependencias: E2. Complejidad: media. Precaución: el triaje es anterior a D40-4 y D40-5; repetir en `main` los hallazgos de redondeo. Criterio: cada hallazgo del buzón con estado distinto de `abierto` y su resolución.
3. **Regla de traspaso con mes, antes de cargar el directorio 2027.** Tipo: bug latente. Contexto: si el directorio 2027 trae como municipales las comunas de los SLEP de julio, el paso 30 pierde sin aviso 3 SLEP, 20 comunas y 285 establecimientos (simulado el 2026-12-30). Impacto: alto cuando ocurra; ninguno hoy. Dependencias: la regla común la lleva la sesión del kit, con base en `10_utils/10_traspaso_slep.R` de `slep_idps`; no se prepara otra aquí. Complejidad: baja. Criterio: con un directorio 2027 simulado, en los dos casos, el catálogo conserva los 2.992 establecimientos.
4. **Bases Simce y archivo de postergaciones en el espacio común.** Tipo: deuda técnica. Lo lleva la sesión del kit. Son 37 bases: 19 de 1998 a 2013, en la carpeta de datos de la ficha, y 18 desde 2014, en este repositorio. Aquí cambian `carpeta_bases_historicas()` y la lectura de las 18. Impacto: medio. Complejidad: media. Precaución: el archivo de marcas de 2018 no es una base de la Agencia y sigue aquí. Criterio: `simce_rbd.parquet` y `simce_puntaje_rbd.parquet` con las mismas filas antes y después.
5. **La ficha toma `simce_rbd.parquet`.** Tipo: dependencia externa; lo lleva su sesión. md5 vigente: `72110e7d563d7c18f2122e2a5c30a7f4`. Frente a la versión que usaba, trae 2013 y cambian las marcas de 429 filas de 2014 y 2018, sin cambiar cifras. `simce_puntaje_rbd.parquet` (`5060c9b2f93fcc02db1c66e962707747`) conserva las marcas de la base, sin las de 2018 en 2° medio: si la ficha va a mostrar marcas de puntaje, se decide antes cómo completarlas. Criterio: la sesión de la ficha aprueba los dos md5.
6. **Encargo G3 de documentación.** Tipo: documentación. La suite describe la serie desde 2014, el redondeo y las marcas anteriores, y nombra `directorio_oficial_ee.csv`. La guía de uso y la documentación técnica ya están al día. Impacto: medio, porque la suite es pública. Complejidad: media. Criterio: ninguna afirmación de la suite contradice D39-1 ni D40-1 a D40-7.
7. **`renv` desincronizado.** Tipo: deuda técnica, menor. Ver la duda 3. Criterio: `renv::status()` sin diferencias.
8. **Fila de este proyecto en `compartido/datos/manifiesto.md` del kit,** por la copia de `10_leer_canonico.R`. Documentación; lo lleva la sesión del kit.
9. **E3: popup «ver establecimientos» (D36-14).** Heredado sin cambio; depende del contrato del frente A.
10. **Menú fijo a 375 px.** Mejora visual. Heredado sin cambio.
11. **Simce 2026 con el directorio 2026 (D36-2).** Bloqueado hasta que la Agencia publique. Precaución nueva: comprobar que la base traiga marcas en los dos niveles y las dos pruebas.
12. **Textos de las páginas.** Mejora visual: nombres de comuna en mayúsculas en la comparación y separadores antiguos en la cabecera, la comparación, el panorama y la vista.
13. **Santo Domingo (5606).** Heredado sin cambio: la planilla trae `2035-1` y su observación habla del 1 de julio de 2027.
14. **Heredados sin cambio:** un nombre de establecimiento con un espacio al comienzo; el censo del kit no conoce el buzón `auditorias_externas/` (A38-2); `feat/contrato-contexto` (D35-17), fin del referente y actualización anual del directorio, Q-70, dudas de v30 y v31, Museo Sans en la suite.

**Cerrado en esta sesión:** duda 3 de v39. Los pedidos P-59a y P-76 de la ficha.

**Deuda técnica.** Zonas frágiles: las constantes de año del paso 30 se suben a mano; `ESCALA_PCT` se repite en la plantilla del motor (M19 lo cuida); las 19 bases históricas dependen de la carpeta de datos de otro proyecto. Oportunidad: M20 y M23 sirven de modelo para contrastar un año nuevo con lo que publica la Agencia.

**Auditoría de cierre (5.6).** Pipeline completo: sí, `00_build.R` con código 0 el 2026-12-31. Check por transformación crítica: sí (las dos baterías y los casos de `10_utils/`). Reproducible: sí; la fecha del motor es lo único que cambia entre corridas. Constantes nombradas: sí (§9). Nombres sin tildes: sí. Guarda de locale: sí.

**Insumos (I9).** Ventana declarada: `./20_insumos`. Huella del primer nivel en la máquina con Windows (fuente: `stat` por el puente, 2026-12-31): `auxiliares/`, modificada el 2026-12-31 (se agregó el archivo de marcas de 2018); `simce/`, modificada el 2026-11-06. **La huella es parcial:** quedan fuera el directorio de establecimientos 2025, que se lee de `_canonico`, y las 19 bases Simce de 1998 a 2013, que se leen de la carpeta de datos de `slep_ficha_establecimiento`; las dos fuentes se comprueban con su md5.

### Compuerta de dudas (4 registradas)

| # | supuesto | predicado | medición |
|---|---|---|---|
| 1 | La copia de la máquina con macOS puede abrir la próxima sesión (heredada de v36) y no conserva `directorio_oficial_ee.csv` | `git status --porcelain` está vacío, `HEAD` es ancestro de `origin/main` y el csv no existe en `20_insumos/auxiliares/` | En esa máquina, desde la raíz del repositorio: `git status --porcelain`, `git fetch`, `git merge-base --is-ancestor HEAD origin/main` y `ls 20_insumos/auxiliares` |
| 2 | Calbuco (10102) y Requínoa (6116) traspasan el 1 de enero de 2027, como dice la planilla | No hay una resolución del Ministerio de Educación que acoja su apelación (el plazo venció el 2026-12-29) | Buscar la resolución en la prensa y en el sitio del Ministerio; el 2026-12-31 no se encontró ninguna |
| 3 | El aviso de `renv` no afecta los resultados: los 57 paquetes del lock están en la biblioteca | `renv::status()` nombra solo paquetes que el código menciona y el lock no trae: `DBI` y `duckdb`, en `10_utils/10_leer_canonico.R`, y `nanoparquet`, en dos sondas de encargos | `renv::status()` en la máquina con Windows. Si son esos tres, van a `ignored.packages` en `renv/settings.json` |
| 4 | El total del país que publica la Agencia incluye a los establecimientos con menos de 10 evaluados | Un documento técnico de la Agencia dice con qué establecimientos calcula el porcentaje nacional por estándar | Buscarlo en los informes técnicos del Simce. Hoy hay apoyo indirecto: con ellos, el puntaje promedio calculado es el oficial en 13 de 16 casos, y sin ellos, en 6 de 16 |

**Ruta sugerida.** (1) E2, que tiene diseño y mediciones, con la decisión sobre `CLAUDE.md` primero, porque despeja la deuda que bloquea a I10. (2) El primer encargo de correcciones de auditoría (grupo D y AUD-014), con D1, D2 y D4 una por turno. (3) G3 de la suite, que hoy contradice al sitio. (4) Adoptar la regla de traspaso con mes cuando el kit la publique. Diferir E3, el menú a 375 px y Simce 2026.

## 12. Instrucciones específicas para la próxima sesión

- 🔒 Todas las 🔒 de v35 §12 a v39 §12 siguen vigentes, con una precisión: la marca de 2014 es la de D40-6 y no la de D37-7.
- 🔒 Todo porcentaje por estándar sale del número de estudiantes, se redondea una sola vez y se muestra con un decimal; Elemental no se calcula por resta (D40-5). M19, M20, M21 y D16 no se relajan.
- 🔒 El referente municipal está anclado en 2014, aunque la serie empiece en 2013 (D40-2).
- 🔒 `20261231_marcas_simce_2m_2018.csv` no se edita a mano: si la Agencia publica la base con marcas, se retira (D40-7).
- 🔒 El catálogo de SLEP es el común de los tres productos: `2992 07719a36f9949145de8631d4b5ddd2dd` (M17).
- 🔒 Ningún RBD va en código, documentos ni registros; en el repositorio están solo en los archivos de datos autorizados.
- ✅ AL ABRIR, antes de proponer algo que toque a otro producto, antes de un encargo y antes de publicar, leer el tablero común de los productos SIMCE hermanos y actualizar la columna de este proyecto.
- ✅ ANTES de cambiar `simce_rbd.parquet` o `simce_puntaje_rbd.parquet`, avisar en el tablero: la ficha los copia y comprueba su md5 (A40-5).
- ✅ ANTES de proponer una regla de cálculo, redondeo o marcas, contrastar una muestra con la página de la Agencia, con el perfil Docente (A40-1).
- ✅ ANTES de escribir en el repositorio desde el puente, `git check-ignore` de la ruta (A36-3).
- ✅ ANTES de redactar E2, medir si hay trabajo de otra sesión sin publicar (A38-1).
- ⚠️ NO construir en la máquina con Windows sin la biblioteca de `renv` (A40-3).
- ⚠️ NO fijar medidas de texto sin medirlas en el navegador de Windows (A40-4).
- ⚠️ NO cargar el directorio 2027 sin la regla de traspaso con mes (pendiente 3).
- ⚠️ NO devolver al titular un desvío que no cambia datos, cifras, textos ni decisiones (A40-6).
- ⚠️ NO nombrar la estación ni la carpeta dentro del bloque de lanzamiento: van en la línea «Máquina» que lo antecede.
- ⚠️ NO correr git que escriba desde el puente, tampoco `git fetch --dry-run`, y todo git de lectura con `GIT_OPTIONAL_LOCKS=0`.
- ⚠️ NO pedir purga a GitHub de los commits viejos (D36-12).
- ⚠️ NO borrar la rama remota `claude/nice-shannon-kmkdc7` sin la decisión del titular.

## 13. Fragmentos de código de referencia

```r
# Porcentaje de un nivel desde el número de estudiantes, con un solo redondeo y los
# empates hacia arriba (D40-5). Reproduce la cifra de la Agencia.
porcentaje_nivel <- function(evaluados, pct_publicado) {
  estudiantes <- sum(round(evaluados * pct_publicado / 100))
  total <- sum(evaluados)
  floor((2000 * estudiantes + total) / (2 * total)) / 10
}
porcentaje_nivel(29, 34.5)  # 34.5: 10 de 29 estudiantes
```

Los patrones estables siguen en `CLAUDE.md`, en `10_utils/` y en los scripts de los pasos 33 y 36.

## 14. Síntesis para la apertura

- **Dónde quedó:** la serie empieza en 2013, los porcentajes van con un decimal y salen del número de estudiantes, y las marcas de 2014 y de 2018 son las que muestra la Agencia. Todo está publicado y coincide con su página en los 640 resultados auditados. La ordenación del repositorio (E2) no empezó.
- **Foco propuesto:** E2, ordenación sin la suite y retiro del paso 34 (diseño en el pendiente 1 de §11). Criterio de éxito: censo sin desvíos estructurales; `git ls-files` sin `dim_slep_comunas.csv`, sin el xlsx del paso 34 ni el pdf de glosas; I10 PASA.
- **Acciones al abrir:**
  1. Leer el traspaso v40 completo y el tablero común de los productos hermanos.
  2. Medir que no haya trabajo de otra sesión sin publicar (A38-1).
  3. Presentar la decisión sobre versionar `CLAUDE.md` en este repositorio público.
  4. Redactar el encargo E2, con `renv::status()` entre sus mediciones (duda 3).
- **Contingencias:**
  - si la sesión abre en la máquina con macOS, entonces resolver primero la duda 1;
  - si se publicó una resolución que acoge la apelación de Calbuco o Requínoa, entonces coordinar en el tablero la fila nueva del archivo común antes de E2;
  - si la ficha pide otro cambio en los parquet que copia, entonces resolverlo antes de E2 y avisarlo en el tablero;
  - si el kit ya publicó la regla de traspaso con mes o las bases Simce en el espacio común, entonces adoptarlas en un encargo propio, después de E2.
- **Insumos de la próxima sesión:**
  1. *Normativos* (del kit o de `50_documentacion/activa/`, no se adjuntan): `POLITICA_PROYECTO.md` (`> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`) y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`).
  2. *Opcionales según el foco:* `CLAUDE.md` del proyecto; protocolo de encargos del kit; `prompts/prompt_ordenacion_repositorio_v4.md` del kit, para E2.
  3. *Específicos:* `traspaso_cierre_v40.md`, del disco con la carpeta conectada; si no, adjunto. Para E2, `.gitignore`, `50_documentacion/activa/50_datos_versionados_autorizados.md` y `50_documentacion/activa/50_excepciones_estructura.md`. Para las correcciones, `50_documentacion/activa/50_triaje_auditorias.md`.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en ese momento, debajo del mensaje de apertura.

## 15. Errores del asistente

Resumidos en `50_documentacion/andamios/20261231_errores_asistente_sesion40.md` (A40-1 a A40-9, en el mismo orden). Aquí, con los diez campos.

**ERR-40-01**
- `momento`: corrección de un hallazgo de la revisión del encargo `20261230_puntajes_y_2013`.
- `disparador`: quien ejecutó el encargo lo encontró y lo anotó en el log (FASE R, R-05).
- `que_paso`: la decisión D40-2 afirmó que las dos páginas redondean una sola vez; en el motor era falso.
- `regla_violada`: userPreferences, marcador de fuente.
- `causa_raiz`: la frase se escribió al corregir otro hallazgo, y la corrección no se volvió a revisar.
- `salvaguarda_presente`: userPreferences y protocolo de encargos.
- `patron`: PAT-01, sobre la conducta del código propio.
- `gatillo_observable`: afirmar-sin-leer: una afirmación sobre las dos páginas, medida en una sola.
- `intentos_previos`: 0.
- `costo`: texto falso en `main`, corregido en `85d7868`.

**ERR-40-02**
- `momento`: entrega del encargo `20261230_puntajes_y_2013`.
- `disparador`: asistente lo señaló espontáneamente, al evaluar el encargo.
- `que_paso`: no busqué si la ficha, que copia `simce_rbd.parquet`, tenía un encargo por correr que lo exigiera sin cambios.
- `regla_violada`: tablero común, regla 1: se lee antes de lanzar un encargo que toque a otro producto.
- `causa_raiz`: traté a la ficha como destinataria del producto y no como consumidora del archivo que cambiaba.
- `salvaguarda_presente`: tablero común.
- `patron`: PAT-02, sobre el efecto en otro repositorio.
- `gatillo_observable`: encargos-premisas: un encargo que cambia un archivo que otro repositorio comprueba con su md5.
- `intentos_previos`: 0.
- `costo`: una tarea congelada en `slep_ficha_establecimiento`.

**ERR-40-03**
- `momento`: pedido de la decisión sobre el redondeo del motor (D40-4).
- `disparador`: asistente lo señaló espontáneamente, antes de publicar.
- `que_paso`: dije que cambiaban 136 enteros; eran 2.130 de Adecuado sobre 56.188 cifras.
- `regla_violada`: userPreferences, marcador de fuente: una cifra se mide.
- `causa_raiz`: conté con una fórmula propia que no reproducía cómo el motor escribe los rótulos.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-13, una cifra que mide un sustituto y no lo que ve el lector.
- `gatillo_observable`: cifras-datos: un conteo de rótulos hecho fuera de la página.
- `intentos_previos`: 0.
- `costo`: el titular aprobó con una cifra menor que la real; se le informó antes de publicar.

**ERR-40-04**
- `momento`: redacción de la decisión D40-4.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: escribí que la página del motor crece 4%; crece 2,3%.
- `regla_violada`: userPreferences, marcador de fuente.
- `causa_raiz`: comparé una página construida en Windows con otra construida en Linux, que comprime distinto.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-13, una comparación entre dos entornos.
- `gatillo_observable`: cifras-datos: dos tamaños de archivo de máquinas distintas.
- `intentos_previos`: 0.
- `costo`: cifra falsa en `acc94da`, corregida en `51aa6cd`.

**ERR-40-05**
- `momento`: propuesta y publicación de D40-4.
- `disparador`: usuario lo señaló sin nombrarlo error, al pedir que se verificara con la página de la Agencia.
- `que_paso`: propuse una regla de redondeo sin contrastarla con la cifra oficial; los rótulos partían de un porcentaje ya redondeado y Elemental quedaba a 0,1 en 158 de 640 resultados.
- `regla_violada`: POLITICA, verificación de cada transformación crítica.
- `causa_raiz`: comprobé que las dos páginas propias coincidieran entre sí y tomé eso como prueba de que eran correctas.
- `salvaguarda_presente`: POLITICA.
- `patron`: PAT-13, coherencia interna en lugar de la fuente oficial.
- `gatillo_observable`: cifras-datos: una regla de cifras publicadas sin una muestra de la fuente oficial.
- `intentos_previos`: 0.
- `costo`: rótulos corridos un punto en la página publicada, desde antes de la sesión, y una publicación más.

**ERR-40-06**
- `momento`: mensaje de consola de D40-5.
- `disparador`: quien ejecutó el mensaje lo encontró y se detuvo.
- `que_paso`: mandé construir sin la biblioteca de `renv` y exigí el md5 que da esa biblioteca.
- `regla_violada`: protocolo de encargos §2.13: un comando se prueba en las condiciones de la máquina donde corre.
- `causa_raiz`: apliqué a un build las opciones que sirven para consultas sueltas en esa máquina.
- `salvaguarda_presente`: protocolo de encargos.
- `patron`: PAT-03, sobre la biblioteca de paquetes.
- `gatillo_observable`: comando-entorno: `RENV_ACTIVATE_PROJECT=FALSE` en un build con md5 esperado.
- `intentos_previos`: 0.
- `costo`: una corrida detenida, sin commits.

**ERR-40-07**
- `momento`: diseño de la línea histórica con un decimal.
- `disparador`: la prueba M21 falló en la máquina con Windows.
- `que_paso`: medí el ancho de las cifras solo en Linux; en Windows una quedaba oculta.
- `regla_violada`: protocolo de encargos §2.13, simulación en las condiciones de la máquina de destino.
- `causa_raiz`: supuse que la misma letra incrustada mide lo mismo en los dos sistemas.
- `salvaguarda_presente`: protocolo de encargos.
- `patron`: PAT-03, sobre el dibujo del texto en Chrome de Windows.
- `gatillo_observable`: comando-entorno: una medida de texto tomada en un solo sistema.
- `intentos_previos`: 0.
- `costo`: una corrida detenida y una vuelta de código.

**ERR-40-08**
- `momento`: mensajes de consola de D40-5 y D40-6.
- `disparador`: usuario lo corrigió («la idea cuando digo que operes de manera autonoma es que no me interrumpas a cada rato»).
- `que_paso`: los mensajes se detenían ante cualquier desvío y le devolvían la decisión, dos veces seguidas.
- `regla_violada`: userPreferences, autonomía: interrumpir solo por decisiones vitales o datos que faltan.
- `causa_raiz`: puse condiciones de detención por el md5 y por la prueba, sin distinguir lo que cambia datos de lo que no.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-04, iniciativa cedida en un detalle técnico.
- `gatillo_observable`: confirmacion-redundante: un mensaje de consola en que toda diferencia detiene.
- `intentos_previos`: 1: el primer mensaje se detuvo por el md5 y el segundo conservó la misma forma.
- `costo`: dos interrupciones al titular.

**ERR-40-09**
- `momento`: redacción de D40-5, sección de hallazgos de la auditoría.
- `disparador`: asistente lo señaló espontáneamente, en el repaso.
- `que_paso`: escribí que las marcas de 2018 en 2° medio no se podían recuperar; una columna de la misma base señala dónde buscarlas.
- `regla_violada`: userPreferences, marcador de fuente.
- `causa_raiz`: miré la columna de marcas y no las demás.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-01, sobre la inexistencia de un dato.
- `gatillo_observable`: afirmar-sin-leer: un «no se puede» sin haber revisado todas las columnas.
- `intentos_previos`: 0.
- `costo`: texto falso en `51aa6cd`, corregido en `19208f1`.

### Fricciones

- friccion: el titular respondió tres veces a la consola por cosas que no eran decisiones → los mensajes traen condiciones de detención marcadas y una sola intervención, para publicar.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Tablero común de los productos SIMCE hermanos | base de conocimiento del Project Simce, `claude/tablero_productos_simce.md` | Es un medio de coordinación; cada decisión y cada estado de este proyecto está en §4, §8 y §11 y en `activa/decisiones/` |
| Copias anteriores de las notas, los errores y la auditoría de la sesión 40 | base de conocimiento del Project Simce, `claude/notas_traspaso_s40.md`, `claude/errores_s40.md` y `claude/auditoria_agencia_s40.md` | Solo dicen dónde está la versión vigente en el repositorio |
| Libro de la auditoría, con los 50 establecimientos y sus cifras | entregado al titular como `auditoria_simce_agencia.xlsx` | Nombra establecimientos y por eso no se versiona; el método, la semilla y los resultados están en `20261231_decision_porcentajes_un_decimal.md` y en `andamios/`, y las bases se pueden contrastar de nuevo con la página de la Agencia |
| Simulaciones, maqueta de los gráficos y comparaciones entre versiones | contenedor de la sesión | Los resultados están en §4 y en las decisiones; el código probado es el que está en `main` |

La sesión escribió en la base de conocimiento del Project (el tablero común y los tres archivos de la tabla). La memoria del Project guarda además tres reglas del titular de esta sesión: el perfil Docente para contrastar con la Agencia (§12), los porcentajes con un decimal (D40-5) y que todas las bases se leerán del espacio común (D40-1); las tres están en el repositorio.
