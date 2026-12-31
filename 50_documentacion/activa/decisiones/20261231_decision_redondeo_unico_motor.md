# Decisión: el motor redondea cada porcentaje una sola vez

- **Fecha:** 2026-12-31 (sesión 40).
- **Decide:** el titular, sobre recomendación de la sesión.
- **Estado:** vigente en parte. Publicada en `4850f37`. D40-5 (`20261231_decision_porcentajes_un_decimal.md`) reemplaza el origen del numerador, el cálculo de Elemental y los rótulos sin decimal.
- **Relación con decisiones anteriores:** lleva al motor la regla de D32-3, que hasta ahora solo cumplía la vista de trayectorias, y cierra la advertencia R-05 del encargo `20261230_puntajes_y_2013`.

## Contexto

El motor guardaba cada agregado con dos decimales, lo redondeaba a uno y, en los rótulos sin decimal, volvía a redondear esa cifra. Un 23,46% se mostraba como 23,5% y después como 24%. Además, repartía entre Elemental e Insuficiente lo que faltaba para sumar 100, de modo que el Insuficiente del motor podía no ser el de la vista para el mismo Servicio Local y año.

## Decisión D40-4

| Tema | Decisión |
|---|---|
| Qué se guarda | El numerador entero (evaluados × porcentaje × 10), no el porcentaje. El motor suma numeradores y redondea al mostrar. |
| Adecuado e Insuficiente | Un solo redondeo, con los empates hacia arriba, como en la vista. |
| Elemental | Es lo que falta para 100. Si no hay Elemental y los otros dos redondean hacia arriba, Insuficiente cede el décimo. |
| Rótulos sin decimal | Se redondean desde el valor exacto, no desde la cifra con un decimal. Un 23,46% se ve como 23,5% con un decimal y como 23% sin él. La nota metodológica lo explica. |

**Alternativa descartada.** Dejarlo como estaba: las dos páginas podían mostrar cifras distintas para lo mismo.

## Efectos medidos

Sobre 56.188 cifras del motor (Servicios Locales, comunas y país, por grupo socioeconómico y combinados, en todos los años), comparadas antes y después:

| Nivel | Cambia el decimal | Cambia el entero |
|---|---|---|
| Adecuado | 834, en 0,1 puntos | 2.130 |
| Elemental | 9.609, en 0,1 o 0,2 puntos | 2.314 |
| Insuficiente | 9.247, en 0,1 o 0,2 puntos | 2.330 |

- Un entero cambia, como máximo, en 1. Elemental e Insuficiente cambian más porque ya no se reparten el redondeo.
- No cambian los evaluados, los establecimientos, la simbología, «Avances y alertas» ni la vista de trayectorias (md5 `6aa4590c6768187921087c415ab69e2b`).
- La página del motor crece 2,3%.
- `simce_comunal.parquet` conserva sus columnas. `simce_rbd.parquet`, que copia `slep_ficha_establecimiento`, no cambia.

## Cómo se verifica

La prueba M19 de la batería del motor recalcula 29.933 puntos desde `simce_rbd.parquet`, sin las funciones del pipeline, con la casilla de simbología desmarcada y marcada. El control, con doble redondeo, da diferencias.

## Riesgos y cómo se actualiza

- `ESCALA_PCT` vive en `10_utils/10_configuracion.R`, para las dos páginas, y se repite en la plantilla del motor. Si una cambia sin la otra, M19 falla.
- Si una base nueva trae porcentajes con más decimales, el paso 33 comprueba que el motor recupere el numerador exacto y se detiene si no.
