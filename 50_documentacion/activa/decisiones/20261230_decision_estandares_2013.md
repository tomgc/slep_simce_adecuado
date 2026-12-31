# Decisión: los estándares de aprendizaje de 2013 entran al sitio

- **Fecha:** 2026-12-30 (sesión 40).
- **Decide:** el titular, sobre propuesta de la sesión redactora.
- **Estado:** vigente. La aplica el encargo `20261230_puntajes_y_2013`. El sitio cambia cuando el titular lo revisa y autoriza la publicación.
- **Relación con decisiones anteriores:** cambia el inicio de la serie, que era 2014 (D35-19). Mantiene D32-2 y D35-1: el referente municipal sigue anclado en 2014. Aplica a 2013 la regla de filas de D36-1 y la marca de D37-7.

## Contexto

2013 es el primer año en que la base por establecimiento de la Agencia trae los porcentajes por estándar, en 4° básico y en 2° medio. El titular pidió para la ficha de establecimiento la serie más extensa de cada fuente, y los estándares tienen una sola fuente: este proyecto.

La vista de trayectorias armaba el referente con el primer año de la serie. Con 2013 en ella, el grupo habría pasado de 1.333 a 1.356 establecimientos sin que nadie lo decidiera.

## Decisión D40-2

| Tema | Decisión |
|---|---|
| Serie | `ANIO_INICIO` pasa a 2013. Los años que no están en `20_insumos/simce/` se declaran en `ANIOS_HISTORICOS` y se leen con `bases_historicas_simce()` (D40-1). |
| Referente y nube | Siguen anclados en 2014: `ANIO_ANCLA_REFERENTE`. El rótulo, el tooltip y la nota dicen 2014. |
| Nombres de columna | Las dos bases de 2013 traen los estándares con el sufijo `6b`, un error de la fuente: son del nivel de cada base. El paso 31 lo corrige sin tocar el archivo. |
| Decimales | 2013 viene con más de un decimal, y los demás años con uno. Cada uno es un número entero de estudiantes sobre los evaluados. Los porcentajes se guardan como vienen. La vista suma estudiantes y redondea una sola vez, al final. El motor también suma sin redondear por establecimiento, pero guarda cada cifra con dos decimales y la muestra con menos, igual que en los demás años: 1.274 de sus 50.297 cifras (158 de 4.922 en 2013) quedan a un décimo de la que da un solo redondeo (medido en la FASE R del encargo `20261230_puntajes_y_2013`). |
| Marca | 2013 trae una sola marca, que se usa con la regla de D37-7. |

**Alternativas descartadas.** Sumar 2013 en un encargo aparte: el titular habría revisado y publicado el sitio dos veces. Dejar la serie desde 2014: la ficha no tendría de dónde tomar los estándares de 2013. Mover el referente a 2013: cambia el grupo que D35-1 fijó.

## Efectos medidos

- Entran 15.567 resultados, 132 de ellos con simbología adicional. Las filas con resultado pasan de 142.353 a 157.920 y las que llevan simbología, de 1.699 a 1.831.
- Queda fuera un resultado de 2013, de 2° medio en Matemática: sus tres porcentajes suman 98,39 y la regla de D36-1 pide entre 99 y 101. Es el único resultado publicado que la regla excluye en toda la serie; lo demás que deja fuera son filas en ceros. Las notas de las dos páginas lo dicen.
- **Ninguna cifra desde 2014 cambia** con todos los establecimientos, en el motor ni en la vista. En la batería de la vista lo cuida D15.
- **Sí cambia la opción «Solo establecimientos con serie completa» de la vista,** porque pide resultado en diez años y no en nueve. En 4° básico, Lectura, los Servicios Locales ya traspasados pasan de 834 a 828 establecimientos.
- **Cambian cifras de las notas de la vista,** que se calculan sobre toda la serie: la mediana del movimiento anual pasa de 2,1 a 2,0 puntos, y la correlación con el cambio nacional, de 0,52 a 0,51. También los conteos de filas: entran 30.036 de 44.334, antes 27.064 de 39.914.
- El porcentaje nacional en Adecuado, ponderado por evaluados, no muestra un salto entre 2013 y 2014: 37,8% y 37,3% en 4° básico Lectura; 24,6% y 23,0% en Matemática; 25,6% y 23,4% en 2° medio Lectura; 23,7% en los dos años en Matemática.
- «Avances y alertas» no cambia: usa los dos últimos años.

## Riesgos y cómo se actualiza

- La página del motor y la de la vista crecen cerca de un 7% y un 10%.
- Quien usa `simce_rbd.parquet` recibe un año más: `slep_ficha_establecimiento` lo toma en su próxima copia. El paso 34, que se corre a mano, también: el histórico de Costa Central sumará 2013 la próxima vez que se genere.
