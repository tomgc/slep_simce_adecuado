# Decisión: el directorio oficial se lee del espacio común de datos

- **Fecha:** 2026-12-29 (sesión 39).
- **Decide:** el titular, sobre propuesta de la sesión redactora.
- **Estado:** vigente. La aplicó el encargo `20261229_directorio_canonico`. El titular borró el csv local el 2026-12-30.
- **Relación con decisiones anteriores:** completa D21-1 (`20260622_decision_cumplimiento_ley_21719.md`), que sacó el directorio del control de versiones y lo dejó en el disco de cada máquina. No cambia D36-2: el proyecto sigue con el corte 2025 hasta que la Agencia publique el Simce 2026. Modifica Q-90 (D35-25) y Q-95 (D35-26) de `20260925_decision_cierre_pendientes_v34.md`, que dejaron `.Renviron.example` sin raíz de datos porque no había ninguna que declarar: ahora hay una carpeta externa, solo para el directorio. Mantiene Q-98 (D35-26): una columna que falte, también `cod_depe`, detiene la lectura.

## Contexto

`20_insumos/auxiliares/directorio_oficial_ee.csv` trae, en 946 filas, el identificador (`MRUN`) de sostenedores que son personas naturales. El proyecto no lo usa y Git ignora el archivo, pero la política de la cartera pide que un dato personal viva en la raíz de datos y no dentro del repositorio detrás de una regla de ignore (POLITICA §3, B-P).

El 2026-12-29 el directorio de 2011 a 2026 quedó disponible en `_canonico`, el espacio común de bases públicas de la cartera. El original de 2025 es el mismo archivo que usaba este proyecto (md5 `80be2b37bf1879dd47875422641bd297`), y su parquet no trae el RUT ni el identificador del sostenedor.

## Decisión D39-1

| Tema | Decisión |
|---|---|
| Fuente | Los pasos 30 y 31 leen el directorio del parquet de `_canonico`, con `leer_directorio()` de `10_utils/10_configuracion.R`, que nombra siempre las columnas que usa. |
| Año | `ANIO_DIRECTORIO`, en `10_utils/10_configuracion.R` (hoy 2025). El paso 30 se detiene si las filas no son del año `ANIO_DATOS_VIGENTE`. |
| Ruta | La resuelve `10_utils/10_leer_canonico.R`, copia idéntica de la función común, con `CANONICO_DATA_ROOT` o `WORKSPACE_DATA_ROOT`, declarada en `~/.Renviron`. Ninguna ruta queda escrita en el código. |
| Lector | `arrow`, que ya está en `renv.lock`. `leer_canonico()` pide además `duckdb`, que el proyecto no tiene. |
| Textos | Llegan tal como los publica la fuente, igual que antes. |
| Archivo local | `directorio_oficial_ee.csv` deja de usarse. El titular lo borró el 2026-12-30, después de comprobar el cambio. |

**Alternativas descartadas.** Mover el csv a la raíz de datos del proyecto: también cambia el código, y deja otra copia con el dato personal. Dejarlo como estaba: el repositorio seguiría con un desvío del criterio único de versionado.

## Efectos

- Las cifras no cambian: el encargo exige que los seis intermedios y las dos páginas queden iguales antes y después.
- El pipeline necesita la carpeta `_canonico`, que está en el almacenamiento institucional del Servicio Local. Sin ella se detiene en el paso 30 y dice qué variable declarar. Quien no es del equipo puede leer el código y usar las páginas publicadas, pero no volver a generarlas sin adaptar `leer_directorio()`.

## Riesgos y cómo se actualiza

- Para pasar a otro año se cambian juntos `ANIO_DIRECTORIO` y `ANIO_DATOS_VIGENTE`; si solo cambia uno, el paso 30 se detiene.
- Si la fuente publica otra edición de un año, el espacio común la reemplaza sin que cambie el código: antes de publicar, se comparan las salidas con las anteriores.
- Un nombre de establecimiento viene de la fuente con un espacio al comienzo, y así llega al motor, como hasta ahora.
