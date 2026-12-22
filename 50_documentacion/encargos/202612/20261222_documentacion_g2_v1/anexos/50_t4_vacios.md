# Vacíos para el titular

Commit base `a0403e7`. Cada fila es una pregunta que ningún registro responde. No se repiten las que el titular respondió al aprobar los esquemas.

## Documento técnico

La sección 9 trae su propia lista, con 34 preguntas, una por cada campo no registrado de las 13 decisiones. Aquí van los vacíos de las demás secciones.

| # | sección | qué falta | pregunta |
|---|---|---|---|
| 1 | 0 | El proyecto usa tres nombres: el visible del sitio, el del repositorio y la descripción de su archivo de estado | ¿«Motor de comparación Simce» queda como el único nombre visible del proyecto en todos sus documentos? |
| 2 | 0 | El archivo de estado del proyecto no declara en qué fase está | ¿Se agrega el campo de fase al archivo de estado, y con qué valor? |
| 3 | 1 | No consta a pedido de quién nació el proyecto ni qué necesidad lo originó | ¿El proyecto nació de una iniciativa del Área de Monitoreo y Seguimiento, o lo pidió otra unidad del servicio? |
| 4 | 6 | No consta cada cuánto se actualiza la planilla de caracterización de los establecimientos educacionales de Costa Central | ¿La planilla de caracterización se actualiza una vez al año? |
| 5 | 6 | No consta de dónde ni cada cuánto llega la lista de establecimientos educacionales que no rinden el Simce | ¿Esa lista la elabora el Área y se revisa con cada Simce? |
| 6 | 12 | No consta qué hallazgos de las dos auditorías externas se resolvieron | ¿El triaje de las dos auditorías externas se va a versionar como registro del proyecto? |
| 7 | 12 | No consta la última corrida de la autoprueba del validador de portabilidad | ¿La autoprueba del validador de portabilidad debe correrse y anotarse en cada cierre? |
| 8 | 12 | El histórico de Costa Central no tiene una batería propia | ¿El histórico de Costa Central sigue en uso y necesita una prueba que lo compare con el motor? |
| 9 | 6 | No consta cada cuánto se actualiza el archivo de glosas de las bases Simce | ¿El archivo de glosas se actualiza con cada base nueva de la Agencia? |
| 10 | 9 | D37-2 tiene su razón para el límite de años en el código, y ninguna fuente dice por qué el año en curso se escribe a mano | ¿El año en curso se escribe a mano para que una corrida no cambie de resultado por la fecha del sistema? |

## Guía de uso

| # | sección | qué falta | pregunta |
|---|---|---|---|
| 1 | 1 | No consta qué necesidad del servicio atiende el proyecto | ¿Puede el equipo escribir, en una oración, la necesidad del servicio que atiende el sitio? |
| 2 | 4 | No consta cada cuánto se actualiza el sitio | ¿El sitio se actualiza solo cuando la Agencia de Calidad de la Educación publica una base nueva? |
| 3 | 6 | La decisión sobre avances y alertas no dice por qué los umbrales son el percentil 20, los 25 percentiles de alza y el percentil 80 | ¿Los umbrales de avances y alertas se tomaron de otro producto del Área? |
| 4 | 6 | No consta qué usos no permite cada decisión metodológica | ¿El equipo quiere declarar usos no permitidos de las cifras, por ejemplo, ordenar establecimientos educacionales en una lista de posiciones? |
| 5 | 9 | Ningún registro dice cuánto ni cómo se usa el sitio | ¿Hay algún caso de uso del sitio en una reunión o en un plan que se pueda citar como evidencia? |
| 6 | 7 | Que el producto no se use para calificar lo pide la pauta, y los registros lo dicen solo de la lista de avances y alertas | ¿Adopta el equipo como regla que el producto no se use para calificar a personas ni a establecimientos educacionales? |

## Contradicciones entre fuentes

| # | fuentes | contradicción | pregunta |
|---|---|---|---|
| 1 | `NOTICE` y la decisión sobre nombres de establecimientos educacionales | El primero dice que las condiciones de la Agencia prohíben nombrarlos; la decisión acota esa regla a las bases por estudiante, que el proyecto no usa | ¿Se corrige `NOTICE` para que diga lo mismo que la decisión? |
| 2 | D36-1 y `30_procesamiento/34_historico_pct_adecuado_costa_central.R` | La decisión da por alineado el histórico, y el script no aplica la condición de que los tres porcentajes sumen entre 99 y 101 | ¿El histórico de Costa Central debe aplicar la misma regla de filas que el motor? |
| 3 | `50_documentacion/activa/gobernanza_datos.md` y `50_documentacion/activa/publicacion_github_pages.md` | El primero nombra como producto publicado una sola página; el segundo, dos | ¿Se agrega la vista de trayectorias al documento de gobernanza de datos? |
| 4 | `00_escanear_proyecto.R` y D21-1 | El escáner escribe que todos los datos se versionan, y el directorio oficial dejó de versionarse | ¿Se corrige la nota que escribe el escáner? |
| 5 | `50_documentacion/activa/referencia_glosas_simce.md` y `50_documentacion/activa/manifiesto_insumos.md` | El primero da la base 2025 como preliminar; el segundo, como final | ¿Se actualiza el documento de glosas con la base 2025 final y con la marca de 2014 que fijó D37-7? |
| 6 | D33-2 y `30_procesamiento/36_generar_trayectorias.R` | La decisión nombra un archivo de salida de la vista y el código escribe otro | ¿Se anota en la decisión el nombre que usa el código? |
| 7 | Objetivo del backlog y `README.md` | El objetivo describe un solo archivo HTML, y hoy el producto son dos páginas | ¿Se actualiza el objetivo del backlog para que nombre las dos páginas? |
| 8 | `50_documentacion/activa/publicacion_github_pages.md` y el motor publicado | El documento no menciona «Avances y alertas» entre las pantallas | ¿Se agrega «Avances y alertas» al documento de publicación? |
| 9 | `50_documentacion/activa/50_locale_utf8.md`, apartados 1 a 3 y 5 | Los primeros dicen que la guarda de codificación no existe, y el quinto la instala | ¿Se reescribe ese documento para que describa solo el estado vigente? |
| 10 | D31-1 y `renv.lock` | La decisión dice que dos paquetes todavía no están fijados, y ya lo están | ¿Se anota en la decisión que los dos paquetes ya están fijados? |
