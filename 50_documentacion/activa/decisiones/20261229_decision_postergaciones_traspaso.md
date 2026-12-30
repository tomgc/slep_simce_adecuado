# Decisión: comunas que postergaron su traspaso a un Servicio Local

- **Fecha:** 2026-12-29 (sesión 39).
- **Decide:** el titular. Es común a `slep_categoria_desempeno`, `slep_idps` y `slep_simce_adecuado`.
- **Estado:** vigente. Publicada el 2026-12-30 en `ce9f3d9`, junto con los otros dos productos, cuando los tres dieron el mismo conjunto (ver «Condición para publicar»).
- **Relación con decisiones anteriores:** resuelve D38-5 (traspaso v38 §8), que dejaba la corrección para el espacio común de datos: mientras no exista ahí, cada producto lleva una copia idéntica del archivo. Precisa D37-1 (el año sale de `agno_mes_traspaso_educ`) y cambia las cifras de D37-5 y D37-6, no sus reglas. La decisión equivalente en `slep_categoria_desempeno` tiene este mismo nombre de archivo.

## Contexto

La planilla de Servicios Locales por comuna de la Dirección de Educación Pública es del 2026-11-26. El 21 de diciembre, según la prensa, el Ministerio de Educación acogió la postergación de cinco comunas que la planilla trae con traspaso en enero de 2027: Mejillones (2102) y Sierra Gorda (2103), del SLEP Antofagasta; Rengo (6115), de Valle Cachapoal; Ñuñoa (13120), de La Quebrada; y Peñaflor (13605), de Talagante. El motor asignaba a esos cuatro SLEP 65 establecimientos que siguen siendo municipales.

## Decisión D39-2

| Tema | Decisión |
|---|---|
| Planilla | No se modifica. |
| Archivo | `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`, idéntico en los tres productos: una fila por comuna, con el valor de la planilla, el corregido, la norma y la fuente. |
| Año corregido | `2035-1` en las cinco: el plazo máximo de la Ley 21.040 (artículo décimo transitorio) y la forma en que la planilla anota a las postergadas. No es una fecha prevista: la comuna puede traspasar antes. |
| Regla | El año corregido reemplaza al de la planilla. Con `2035-1`, la comuna queda fuera de los SLEP del motor y de las olas de la vista, y sus establecimientos siguen como municipales de su comuna. |
| Aviso | Si la planilla deja de traer el valor anotado, el paso se detiene y nombra la comuna: esa fila sobra. |
| Dónde | `aplicar_postergaciones()`, de `10_utils/10_postergaciones.R`, en el paso 30 y en `leer_olas_directorio()` de `36_funciones_trayectorias.R`. La batería `36_verificar_trayectorias.R` corrige por cuenta propia, para no heredar un error. |

## Condición para publicar

Ninguno de los tres productos se publica hasta que este código, corrido en la raíz de cada uno después de regenerar `sleps_chile.parquet`, da `2992 07719a36f9949145de8631d4b5ddd2dd`:

```r
d <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
f <- tempfile()
x <- sort(unique(paste(d$cod_slep, d$cod_com_rbd, d$rbd)), method = "radix")
writeBin(charToRaw(paste(x, collapse = "\n")), f)
cat(length(x), unname(tools::md5sum(f)))
```

Son 45 SLEP y 211 comunas; con traspaso 2027, 9 SLEP, 43 comunas y 655 establecimientos. En este proyecto la condición queda además como prueba permanente: M17 de la batería del motor.

## Efectos medidos

- **Motor:** cambian el catálogo de SLEP y los resúmenes de «Avances y alertas» de Antofagasta, Valle Cachapoal, La Quebrada y Talagante, en sus tres vistas de nivel. Todo lo demás es idéntico, también el resultado de cada establecimiento.
- **Series de esos cuatro SLEP:** un SLEP reúne a sus establecimientos en toda la serie, así que cambian en todos los años.
- **Vista:** los establecimientos de las unidades futuras pasan de 2.534 a 2.469. El referente sigue en 1.333, con 1.316 presentes en el directorio; de ellos, los que traspasa la ola 2027 pasan de 420 a 374, los que se traspasan entre 2027 y 2029, de 1.309 a 1.263, y los que están en comunas postergadas, de 7 a 53.

## Comprobación

Con los intermedios de la máquina con Windows, el 2026-12-30: `.tests_postergaciones()`, 9 casos de 9; la batería del motor, 17 pruebas de 17; la de la vista, 36 de 36. Sobre el motor anterior falla M17, y solo M17.

## Riesgos y cómo se actualiza

- Las postergaciones se conocen por la prensa: cuando se publiquen las resoluciones, se agregan a la fuente del archivo, en los tres productos a la vez.
- Calbuco y Requínoa podían apelar hasta el 2026-12-29. Al 2026-12-30 no se encontró una resolución publicada (búsqueda en la prensa). Si una apelación se acoge, se agrega su fila, y la condición de arriba y M17 cambian en los tres.
- Cuando `ANIO_EN_CURSO` pase a 2028 entran los SLEP con traspaso 2028 (D39-3, `20261230_decision_anio_en_curso_2027.md`), y las cinco comunas siguen fuera. El conjunto común cambia: se mide de nuevo en los tres productos y se actualiza la condición de arriba y M17. Lo mismo al subir `ANIO_DATOS_VIGENTE`.
- No se carga el directorio de establecimientos de 2027 sin una regla que distinga el mes. Si ese directorio trae todavía como municipales a las comunas que traspasan en julio, el paso 30 pierde sin aviso 3 SLEP, 20 comunas y 285 establecimientos, porque compara solo el año (simulado el 2026-12-30). La regla común la lleva la sesión del kit, con base en `10_utils/10_traspaso_slep.R` de `slep_idps`.
