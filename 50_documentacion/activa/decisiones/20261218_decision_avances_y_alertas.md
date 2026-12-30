# Decisión: pestaña «Avances y alertas» del motor

- **Fecha:** 2026-12-18 (sesión 37).
- **Decide:** el titular, sobre propuestas de la sesión redactora y el diseño común de los productos SIMCE hermanos.
- **Estado:** vigente. La aplica el encargo `20261218_avances_y_alertas`.
- **Relación con decisiones anteriores:** sigue el diseño común de «Avances y alertas» (implementación de referencia en `slep_categoria_desempeno`, encargo `20261217_avances_y_alertas`; el diseño y la línea editorial comunes están en `50_documentacion/andamios/` de ese repositorio, `20261218_diseno_avances_y_alertas.md` y `20261217_linea_editorial_alertas.md`) con los ajustes aprobados en el lienzo de `slep_idps`. Las filas que entran al cálculo son las de D36-1 y D37-7. Hace dos excepciones a la regla de no mezclar niveles ni pruebas (README, «Reglas de cálculo»).

## Contexto

El titular pidió una sección que oriente el apoyo y reconozca lo que mejoró, con la misma línea editorial en los tres productos SIMCE hermanos. Lo aprobó el 2026-12-18 sobre un lienzo con la identidad gráfica del motor y las cifras reales de Costa Central.

## Decisión D37-9

| Tema | Decisión |
|---|---|
| Percentil | Posición del % de estudiantes en nivel Adecuado de un resultado entre los establecimientos del país del mismo grupo socioeconómico (GSE), año, nivel y prueba: (rango − 0,5) / n, con empates promediados. Entran los resultados con los tres niveles de logro publicados (D36-1). Las reglas comparan el percentil sin redondear. «Bajo el percentil 20» es estricto (menor que 0,20) y «percentil 80 o más», mayor o igual que 0,80. El motor muestra el percentil truncado a entero, así que el número que se ve es menor que 20 si y solo si el resultado está bajo el percentil 20. |
| Foco de apoyo | Lectura y Matemática bajo el percentil 20 de su GSE. Nunca se usa «peor situación». |
| Alertas | Crítica: foco de apoyo el último año y el anterior. Alta: foco de apoyo el último año, pero no el anterior. Seguimiento: una sola prueba bajo el percentil 20. |
| Avances | Solo en filas sin alerta, excluyentes y en este orden: salió del foco de apoyo (estaba el año anterior); subió en su grupo (25 percentiles o más en las dos pruebas frente al año anterior); sobre su grupo (percentil 80 o más en las dos). |
| Años | El último año con datos y el anterior (hoy 2025 y 2024); los dos niveles son anuales desde 2022. El recuadro de la tabla muestra los cuatro últimos años con datos. |
| Fuera del cálculo | Menos de 10 evaluados el último año; sin resultado por estándar publicado; resultado en una sola prueba; resultado el año anterior, pero no el último. Se nombran con su motivo y nada más. |
| Territorios | El país, una región, un SLEP o una comuna. La comuna, la región y el país cuentan todas las dependencias; un SLEP, los establecimientos de su lista. La comuna de cada establecimiento es la de su fila Simce más reciente. |
| Excepciones a la regla de niveles y pruebas | «Todos» junta niveles solo en conteos de establecimientos, siempre con su desglose por nivel, y la referencia nacional va por nivel. El criterio usa las dos pruebas solo como condición, sin promediarlas. |
| Cálculo | Las reglas y las cifras del resumen se calculan en R, en `10_utils/10_alertas.R`, con su prueba `.tests_alertas()`, y viajan en el bloque `alertas` del JSON del motor. El motor solo las muestra. |
| Diseño | Pestaña «Avances y alertas» del menú del sitio (`#alertas`), con franja de territorio y nivel («Todos», «Básica», «Media»), resumen en párrafos con marcador #FFF3C4, tarjetas de avances y de alertas que filtran la tabla, bloque fijo bajo la barra de pantallas, columna gráfica (opción A: regla de 0 a 100 con la franja bajo el percentil 20, círculo vacío el año anterior y lleno el último, flecha si cambia más de 3 puntos), descarga CSV y el panel «Cómo usar esta lista». El selector de nivel usa «Básica» y «Media» en las tres pantallas del motor (Comparación, Panorama y Avances y alertas); la vista de trayectorias conserva su selector de prueba y nivel. |
| Ruta del establecimiento | El nombre de una fila abre la comparación con ese establecimiento solo, en el nivel de la fila: `#comparacion?rbd=<rbd>&nivel=<4b o 2m>`. La ruta se consume una vez y la dirección queda en `#comparacion`, para que volver atrás no deshaga lo que se cambió después. |
| Lenguaje | Frase de apoyo: «Esta lista sirve para orientar el apoyo y reconocer lo que mejoró. El % de estudiantes en nivel Adecuado es un punto de partida para la conversación con el equipo, no un juicio sobre el establecimiento.». Todo porcentaje con su signo y sin espacio antes. El marcador cubre la frase con sentido. Sin mayúsculas sostenidas ni « · ». |

## Efectos medidos (sesión redactora, simulación completa en el contenedor)

- **Costa Central, Simce 2025:** 15 de los 60 establecimientos con resultado en Lectura y Matemática están en foco de apoyo (13 en 4° básico y 3 en 2° medio; 1 en los dos niveles); 24,5% y 25,0% por nivel, frente a 10,4% y 10,6% en el país. Tarjetas: salió 8, subió 1, sobre su grupo 2, crítica 3, alta 13 y seguimiento 19. Quedan fuera del cálculo 7.
- **País:** 3.886 filas con avance o alerta; 1.221 combinaciones de territorio y nivel (el país, 16 regiones, 45 SLEP y 345 comunas, por tres niveles).
- **Pruebas:** `.tests_alertas()` con 16 casos escritos a mano, que detectan las 20 mutaciones de las reglas que probó la revisión técnica; en la batería del motor, M14 (la tabla y las tarjetas cuadran con R en las 1.221 combinaciones), M15 (los textos del resumen y los títulos pasan las pruebas de texto en todos los territorios, y la página también) y M16 (la ruta del nombre y la descarga CSV, sin guardar el archivo), y M4 mide además `#alertas`. Los textos pasaron además 200.000 combinaciones sintéticas.

## Riesgos

- La lista compara posiciones dentro del GSE; no mide diferencias estadísticamente significativas. El panel «Cómo usar esta lista» lo advierte.
- Los Estándares de Aprendizaje de 4° básico se actualizaron en 2019 (DS 129/2019): falta verificar el primer año aplicado si una trayectoria cruza ese cambio.
- El bloque agrega unos 0,2 MB al motor.
