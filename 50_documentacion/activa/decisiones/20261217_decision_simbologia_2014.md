# Decisión: marca de simbología de 2014 y textos del motor para los SLEP por traspasar

- **Fecha:** 2026-12-17 (sesión 37).
- **Decide:** el titular, sobre propuestas de la sesión redactora.
- **Estado:** D37-7, reemplazada por D40-6 (`20261231_decision_marcas_2014.md`), porque su premisa era falsa: la Agencia sí marca los estándares de 2014. D37-8, vigente, salvo la frase de la nota metodológica sobre las dos marcas de 2014. Las aplicó el encargo `20261218_simbologia_2014`.
- **Relación con decisiones anteriores:** precisa qué marca define la «simbología adicional» de D36-1 punto 2. Las filas que entran al cálculo no cambian: siguen siendo las que tienen resultado por estándar (D36-1). D37-8 corrige textos del motor que D37-1 y D37-2 dejaron desactualizados.

## Contexto

En 2014 la Agencia publicó dos marcas por prueba: `marca_<prueba><nivel>_rbd`, la del puntaje promedio, y `marca_eda_<prueba><nivel>_rbd`, la de los estándares de aprendizaje. Desde 2015 publica solo la primera. El paso 31 leía siempre la del puntaje, así que en 2014 marcaba con «‡» resultados por estándar que la Agencia no marca. La sonda `50_sonda_marcas.R`, que lee directamente las 18 bases, mide en 2014 309 filas con resultado por estándar que llevan la marca del puntaje y 0 con la de estándares. Por eso el modal decía «6 o menos evaluados» en filas con 13 evaluados.

Además, la nota de la tabla del motor decía «Traspaso 2026: … los establecimientos que administran desde su traspaso». Ese rótulo salía de `ANIO_DATOS_MAX + 1` y no cubre a los SLEP de 2027, que todavía no administran sus establecimientos. La nota metodológica «SLEP» decía que esos SLEP se incluyen con los establecimientos «que administrarán», aunque los de 2026 ya los administran. El selector y la cabecera del supergrid decían «1 comunas».

## Decisiones

| Id | Decisión |
|---|---|
| D37-7 | La marca de simbología adicional es la del resultado que muestra el motor, es decir, la de los estándares: `marca_eda_<prueba><nivel>_rbd` si la base la trae (solo 2014) y, si no, `marca_<prueba><nivel>_rbd`. Opción (c) de la sesión redactora, aprobada por el titular. Se descartaron dejar la marca del puntaje (mantiene un «‡» que la Agencia no pone en los estándares) y quitar toda marca en 2014 sin leer `marca_eda` (no resiste una base futura que traiga las dos). |
| D37-8 | La nota de la tabla nombra los años de traspaso de los SLEP posteriores al último dato, sacados del catálogo («Traspasos 2026 y 2027»), y dice «administran o administrarán desde su traspaso»; la nota metodológica «SLEP» dice lo mismo. Sin SLEP por traspasar, la nota de la tabla no se dibuja. Todo texto del motor que cuenta las comunas de un SLEP o de un grupo dice «1 comuna» en singular. La nota metodológica «Resultados con simbología adicional» explica que en 2014 el motor usa la marca de los estándares. |

## Efectos medidos (sesión redactora, simulación completa en el contenedor)

- **Intermedios:** las filas con simbología adicional pasan de 2.008 a 1.699, y solo cambia 2014, con 309 filas menos (fuente: `50_sonda_marcas.R`). En `simce_rbd` cambian la columna `marca` y las derivadas de simbología de 2014. Las demás columnas y años quedan idénticos.
- **Motor:** en el JSON embebido cambian solo las cifras de simbología: `datos` (`n_estab_simb`, `n_evaluados_simb`, `num_ade_simb`, `num_ele_simb`, `num_ins_simb`), `simce_rbd.simb` y el bloque `simbologia` (fuente: `50_sonda_motor_simb.R`). Las cifras por defecto no cambian, porque D36-1 incluye esas filas. Lo que cambia es el «‡» y lo que excluye la casilla en 2014.
- **Vista de trayectorias:** el JSON no cambia. La nota pasa de contar 610 resultados con simbología adicional, que suman el 2,1% de los estudiantes evaluados, a contar 490, que suman el 1,6%.
- **Baterías:** motor 13 de 13, con la prueba nueva M13 de la nota y del singular en el selector y en el supergrid; vista 36 de 36, con D14 en 1.699.

## Riesgos

- Una base futura con las dos marcas usa la de estándares sin cambio de código. Una base sin `marca_eda` sigue con la del puntaje, que desde 2015 es la única que publica la Agencia.
- Las cifras de simbología publicadas antes de este cambio, para 2014, quedan reemplazadas. El historial de git conserva las anteriores.
