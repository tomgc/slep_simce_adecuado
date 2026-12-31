# Decisión: las marcas de 2014 son las que muestra la Agencia

- **Fecha:** 2026-12-31 (sesión 40).
- **Decide:** la sesión, con la instrucción del titular de avanzar de forma autónoma. Publicada en el sitio el 2026-12-31 (`9925b1e`), con la autorización del titular.
- **Estado:** vigente. Reemplaza a D37-7 (`20261217_decision_simbologia_2014.md`).

## Contexto

La base de 2014 trae dos columnas de marcas por prueba: una junto al puntaje promedio y otra junto a los estándares de aprendizaje. D37-7 eligió la segunda porque suponía que la Agencia de Calidad de la Educación no marca los estándares de ese año. Como ninguna fila con resultado la trae, 2014 quedó sin «‡».

La auditoría contra la página de la Agencia (D40-5) mostró que la premisa era falsa.

## Evidencia

- Los informes de resultados 2015 de cada establecimiento muestran también los estándares de 2014. En 8 informes revisados, los 13 resultados que la base marca junto al puntaje llevan un signo, y los 3 que no marca no llevan ninguno.
- El signo depende del texto de la base: «*» para «Ajenas a la Agencia: Resultados no representativos» y «**» para «Alumnos insuficientes».
- El anexo de simbología de esos informes define «*» como causas ajenas a la Agencia y «**» como causas ajenas al establecimiento. En los dos casos, los resultados no son representativos.
- La columna de los estándares solo trae marca en filas sin resultado: dice por qué falta.

## Decisión D40-6

| Tema | Decisión |
|---|---|
| Qué marca se usa | La de los estándares en las filas que la traen y, en las demás, la que acompaña al puntaje, que es la que la Agencia muestra. |
| «Alumnos insuficientes» en 2014 | Con resultado, es el código 3 (causas ajenas al establecimiento) y no el 1 (6 o menos evaluados): esas filas tienen entre 13 y 296 evaluados. |
| 2015 | No cambia. El anexo define los signos, pero el código de la base no permite saber cuál corresponde: el código 1 aparece con «*» en unos informes y con «**» en otros, y el 4, con un signo que el anexo no define. D40-3 sigue vigente. |

## Efectos medidos

- Cambian 309 filas de `simce_rbd.parquet`, todas de 2014, y solo en `marca`, `simbologia` y `cod_simbologia`: 265 con el código 2 y 44 con el 3. Las filas con simbología pasan de 1.831 a 2.140.
- Ninguna cifra por defecto cambia. Cambian el «‡» de 2014 y lo que quita la casilla ese año.
- La nota de la vista de trayectorias pasa de contar 520 resultados con simbología a 640.
- `slep_ficha_establecimiento` copia `simce_rbd.parquet`: la copia de 2014 en adelante deja de ser igual en esas 309 filas, y su sesión aprueba el archivo nuevo cuando lo tome.

## Cómo se verifica

- **M22**, en la batería del motor, recuenta las marcas sobre las dos bases de 2014, sin pasar por el paso 31.
- **D14**, en la batería de la vista, exige 2.140 filas con simbología. Desde D40-7 son 2.260, con las de 2018 en 2° medio.
