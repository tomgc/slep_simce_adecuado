# Decisión: el catálogo de SLEP llega hasta el año en curso

- **Fecha:** 2026-12-30 (sesión 39).
- **Decide:** el titular. Es común a `slep_categoria_desempeno`, `slep_idps` y `slep_simce_adecuado`.
- **Estado:** vigente. Publicada el 2026-12-30 en `ce9f3d9`, junto con D39-2 y con los otros dos productos (`20261229_decision_postergaciones_traspaso.md`, «Condición para publicar»).
- **Relación con decisiones anteriores:** reemplaza el límite de D37-2 (`20261216_decision_directorio_slep_y_olas.md`), que llegaba al año siguiente al año en curso. El resto de D37-2 no cambia. La decisión equivalente en `slep_categoria_desempeno` tiene este mismo nombre de archivo; en `slep_idps` está en `20261229_decision_traspaso_slep.md`, sección 1.

## Contexto

El motor muestra a los Servicios Locales que ya administran sus establecimientos y a los que están por recibirlos. Con el límite en el año siguiente, al actualizar `ANIO_EN_CURSO` a 2027 habrían entrado los doce SLEP que la planilla de la Dirección de Educación Pública pone en 2028. Ese calendario todavía puede cambiar: la Ley 21.859 (artículo único, número 2) permite postergar un traspaso por decreto fundado, hasta cuatro meses antes de su fecha.

## Decisión D39-3

| Tema | Decisión |
|---|---|
| Constante | `ANIO_EN_CURSO` pasa a 2027. |
| Límite | Entran los SLEP por traspasar hasta el año en curso, incluido: `anio_traspaso <= ANIO_EN_CURSO`, y ya no `ANIO_EN_CURSO + 1`. |
| Juntos | Los dos cambios van en el mismo commit. Con el límite nuevo y la constante en 2026 desaparecerían los nueve SLEP con traspaso 2027. |
| SLEP de 2028 | Entran cuando la constante pase a 2028. |

## Efectos medidos

- **El catálogo no cambia:** con D39-2 aplicada, `sleps_chile.parquet` da `2992 07719a36f9949145de8631d4b5ddd2dd` antes y después. Tampoco cambian el motor ni la vista.
- **Prueba:** M17 de la batería del motor falla si se cambia una cosa sin la otra, o si el último año de traspaso del catálogo no es `ANIO_EN_CURSO`.
- **Aviso:** el 30 y el 31 de diciembre de 2026 el paso 30 avisa que el año del sistema es otro. Es lo previsto.

## Alcance

La vista de trayectorias no usa `ANIO_EN_CURSO`: sus olas de 2027, 2028 y 2029 salen de la planilla (D37-5) y no cambian con esta decisión.

## Riesgos y cómo se actualiza

- Cada enero se sube `ANIO_EN_CURSO` a mano. Entran los SLEP de ese año y el conjunto común cambia: se mide de nuevo en los tres productos y se actualiza M17.

## Fuente

Ley 21.859: <https://www.bcn.cl/leychile/navegar?idNorma=1231832> (la leyó la sesión de `slep_categoria_desempeno` el 2026-12-30).
