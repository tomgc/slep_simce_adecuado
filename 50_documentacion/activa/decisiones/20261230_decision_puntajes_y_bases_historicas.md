# Decisión: producto de puntajes promedio Simce y lugar de las bases de 1998 a 2013

- **Fecha:** 2026-12-30 (sesión 40).
- **Decide:** el titular, sobre propuesta de la sesión redactora.
- **Estado:** vigente. La aplica el encargo `20261230_puntajes_y_2013`.
- **Relación con decisiones anteriores:** responde a P-59a de `slep_ficha_establecimiento` (S23-7 y S24-5 de ese repositorio). Usa el mismo principio de D39-1 (`20261229_decision_directorio_canonico.md`): una base común se lee de su lugar y no se copia.

## Contexto

`slep_ficha_establecimiento` necesita el puntaje promedio Simce de cada establecimiento, con sus diferencias, su significancia y sus marcas, desde la primera evaluación que publica la Agencia de Calidad de la Educación: 1998 en 2° medio y 1999 en 4° básico. Este proyecto ya lee las bases desde 2014. Las 19 anteriores, de 1998 a 2013, las bajó el titular el 2026-12-28 y están en la carpeta de datos de la ficha.

## Decisión D40-1

| Tema | Decisión |
|---|---|
| Producto | El paso 35 escribe `simce_puntaje_rbd.parquet`, una fila por establecimiento, año, nivel y prueba, y su registro con el número de filas y el md5, que la ficha usa al copiarlo. No va al sitio y no toca los resultados por estándar. |
| Regla | Todo sale como lo publica la Agencia. No se calcula ningún promedio, diferencia ni significancia. Se agregan dos cosas: la significancia como -1, 0 o 1, y si la marca es común a las dos pruebas. |
| Bases de 1998 a 2013 | Se leen de la carpeta de datos de `slep_ficha_establecimiento`, sin copiarlas. La ruta sale de `SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT` o de `WORKSPACE_DATA_ROOT`, declarada en `~/.Renviron`. |
| Es provisorio | El titular lo aprobó con esa condición: después, todas las bases se leen de `_canonico`, el espacio común, también las 18 que hoy están en este repositorio. Para las de 1998 a 2013, el cambio es una sola función, `carpeta_bases_historicas()`. |
| Comprobación | Cada base se comprueba con su md5 antes de leerla (`MD5_BASES_HISTORICAS`). Si falta, está dos veces o cambió, el paso se detiene y la nombra. |
| Archivo de texto | De cada base se lee el archivo de texto y no la planilla: en las dos de 2013, la planilla perdió el punto decimal de los estándares. |

**Alternativas descartadas.** Esperar a que las bases estén en `_canonico`: detenía a la ficha. Copiarlas a este repositorio: duplica 19 bases que ya tienen un lugar.

## Efectos medidos

- 387.496 filas de 37 bases (20 de 4° básico y 17 de 2° medio), sin llaves repetidas. Los 15 conteos y sumas de cada base y prueba son los que midió la ficha con dos lectores distintos.
- Quedan fuera 16 casos (15 establecimientos, uno de ellos en dos años) que en 1998, 2001 o 2002 traen más de una fila en el mismo año: la diferencia que la Agencia publica después no sale de ninguna de ellas.
- `simce_rbd.parquet` y las dos páginas no cambian con el paso 35.

## Cómo se lee el producto

- Un promedio 0 es relleno de la fuente y no un puntaje: hay 2.103, en 2017 y 2022.
- Un código de `marca` o de `marcadif` significa cosas distintas según el año: se traduce con la glosa de ese año, y lo hace la ficha.

## Riesgos y cómo se actualiza

- El pipeline necesita esa carpeta, que está en el almacenamiento institucional. Sin ella se detiene y dice qué variable declarar.
- Una base nueva de la Agencia entra al dejarla en `20_insumos/simce/`, igual que hasta ahora.
