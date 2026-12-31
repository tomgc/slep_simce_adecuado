# Decisión: las marcas de 2018 en 2° medio son las que muestra la Agencia

- **Fecha:** 2026-12-31 (sesión 40).
- **Decide:** el titular, sobre recomendación de la sesión.
- **Estado:** vigente. Publicada en el sitio el 2026-12-31 (`12ddc12`), con la autorización del titular. Precisa el punto 2 de D36-1 para ese año y nivel.

## Contexto

La base de 2° medio de 2018 no trae ninguna marca en los resultados con porcentaje. Es la única: los demás años, niveles y pruebas de la serie sí traen. La Agencia de Calidad de la Educación, en cambio, muestra esos resultados con asterisco en la ficha de cada establecimiento. Por eso 2018 quedaba sin «‡» y la casilla no quitaba nada.

D40-5 dejó escrito que esas marcas no se podían recuperar. Era falso.

## Evidencia

- La base sí dice qué resultados llevan marca en 2018 **o** en la medición anterior: la columna `marcadif_<prueba>2m_rbd`, con el código 3. Son 246 resultados con porcentaje: 118 en Lectura y 128 en Matemática.
- Los 246 se buscaron uno por uno en lo que publica la Agencia. 241 están en la ficha pública (perfil Docente). Los otros 5 son de cuatro establecimientos que ya no tienen ficha, y se leyeron en su Informe de Resultados Educativos 2018, que pone el signo junto al puntaje promedio.
- **120 llevan «*» y 126 no llevan ningún signo.** Ninguno lleva «**».
- El anexo B de ese informe define «*» como causas ajenas a la Agencia y «**» como causas ajenas al establecimiento. Son los códigos 2 y 3 de los demás años.

| Comprobación | Resultado |
|---|---|
| Porcentaje de la ficha igual al de la base | 241 de 241 |
| Lo que deciden las bases de 2017 y 2022, contra lo leído | 212 de 212 |
| Resultados que la base no señala, revisados en la ficha (52 al azar y los 8 con otro código) | 60 de 60 sin signo |

## Decisión D40-7

| Tema | Decisión |
|---|---|
| De dónde sale la marca | De `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv`, con los 246 resultados, el signo y la fuente de cada uno. |
| Qué código llevan | El del signo: 2 para «*» y 3 para «**». |
| Resultados sin porcentaje | Conservan la marca de la base, que dice por qué faltan. |
| Si la Agencia corrige la base | El paso 31 se detiene: ya no hace falta el archivo y hay que retirarlo. |

**Alternativas descartadas.** Deducir las marcas solo con las bases de 2017 y 2022: acierta en todo lo que decide, pero deja 34 resultados sin resolver.

## Efectos medidos

- Cambian 120 filas de `simce_rbd.parquet`, todas de 2° medio de 2018 (52 en Lectura y 68 en Matemática), y solo en `marca`, `simbologia` y `cod_simbologia`. Las filas con simbología pasan de 2.140 a 2.260.
- Ninguna cifra por defecto cambia, ni en el motor ni en la vista de trayectorias.
- Con la casilla marcada, el país pasa en 2018 de 19,1% a 19,2% en Adecuado de Lectura y de 21,1% a 21,3% en Matemática. En Costa Central no cambia nada: ninguno de sus resultados lleva signo.
- La nota de la vista de trayectorias pasa de contar 640 resultados con simbología a 677.
- En la muestra de la auditoría de D40-5, las marcas coinciden en 640 de 640 resultados. Antes eran 638.
- `slep_ficha_establecimiento` copia `simce_rbd.parquet`: su sesión aprueba el archivo nuevo cuando lo tome. `simce_puntaje_rbd.parquet` no cambia y conserva las marcas de la base, sin las de 2018 en 2° medio.

## Cómo se verifica

- **Paso 31:** se detiene si el archivo no cubre exactamente los resultados que señala la base, si repite uno, si un signo no tiene código o si un porcentaje no es el de la base.
- **M23**, en la batería del motor, compara lo que señala el motor con el archivo, y el archivo con las bases de 2017, 2018 y 2022.
- **D14**, en la batería de la vista, exige 2.260 filas con simbología.
