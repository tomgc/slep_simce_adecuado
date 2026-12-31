# Decisión: los porcentajes van con un decimal y salen del número de estudiantes

- **Fecha:** 2026-12-31 (sesión 40).
- **Decide:** el titular, sobre recomendación de la sesión.
- **Estado:** vigente. Publicada en el sitio el 2026-12-31 (`9925b1e`), con la autorización del titular.
- **Relación con decisiones anteriores:** reemplaza en D40-4 el origen del numerador, el Elemental calculado por resta y los rótulos sin decimal. Lo demás de D40-4 (un solo redondeo, en aritmética entera y con los empates hacia arriba) sigue vigente.

## Contexto

El titular pidió comparar las cifras publicadas con la página oficial de la Agencia de Calidad de la Educación antes de cerrar la sesión. Le preocupaba que el producto dijera 35% donde la Agencia dice 34%, solo por redondeo. La auditoría le dio la razón: la Agencia publica 34,5% para 10 de 29 estudiantes, que son 34,48%, y el rótulo sin decimal del producto decía 35%.

## La auditoría

- **Muestra.** 50 establecimientos sorteados con una semilla fija antes de abrir la página: 10 de Costa Central, 30 del país por nivel y grupo socioeconómico, y 10 con marca de la Agencia. Este documento no los nombra.
- **Lectura.** La ficha pública de cada uno (perfil Docente), en Lectura y Matemática, de 2016 a 2025. Los años 2013 a 2015 no están en la ficha: se leyó Insuficiente en los informes en PDF de 9 de ellos.
- **Contra qué.** Lo que calcula la página publicada en `4850f37`.

| Cifra | Igual a la de la Agencia |
|---|---|
| Adecuado, con un decimal | 640 de 640 |
| Insuficiente, con un decimal | 639 de 640 |
| Elemental, con un decimal | 482 de 640; los demás, a 0,1, por calcularlo por resta |
| Rótulos sin decimal frente al valor exacto | 569 de 640 resultados |
| Puntaje promedio | 679 de 679 |
| Insuficiente de 2013 a 2015 | 43 de 43 |

La Agencia escribe los porcentajes por estándar con un decimal en la ficha y en los informes revisados (2015, 2018, 2022 y 2024), y advierte que pueden no sumar 100%.

En las 157.920 filas con resultado de 2013 a 2025, los tres porcentajes son un número entero de estudiantes sobre los evaluados. Redondear una vez desde ese número da la cifra de la Agencia en las 157.920.

## Decisión D40-5

| Tema | Decisión |
|---|---|
| De dónde sale el numerador | Del número de estudiantes de cada nivel, `round(evaluados × porcentaje / 100)`, y no del porcentaje publicado, que ya viene redondeado. Rige en el motor y en la vista de trayectorias. |
| Los tres niveles | Cada uno se redondea por su cuenta. Elemental ya no se calcula por resta. Los tres pueden sumar 99,9% o 100,1%, y las notas lo dicen. |
| Rótulos | Todo porcentaje por estándar se muestra con un decimal, también dentro de los gráficos. |
| Trayectoria histórica | El tramo sin Simce, de 2019 a 2021, se dibuja más angosto que los años que abarca, para que cada cifra quepa sobre su punto. La banda sombreada se conserva y las notas lo dicen. |

**Alternativas descartadas.**

- Rótulos sin decimal, bien redondeados: dirían 34% donde la Agencia dice 34,5%, y quien compara no vería la misma cifra.
- Agregar el decimal sin tocar el eje: 155 de 292 cifras de la trayectoria histórica quedaban corridas de su punto, contra 36 antes. Con el tramo angosto son 33 en Chrome de Windows y 32 en Linux, y ninguna queda oculta, tanto en una ventana ancha como en una de 375 píxeles. Las cifras llevan `text-rendering: geometricPrecision`, para que midan lo mismo a cualquier tamaño de tarjeta.

## Efectos medidos

| Página | Cifras comparadas | Cambia Adecuado | Cambia Elemental | Cambia Insuficiente |
|---|---|---|---|---|
| Motor (Servicios Locales, comunas y país, por grupo y combinados) | 56.188 | 4.258, en 0,1 | 15.354, en 0,1 o 0,2 | 4.289, en 0,1 |
| Vista, Servicios Locales, referente y cohortes | 26.991 | 1.958, en 0,1 | no se muestra | 1.959, en 0,1 |
| Vista, nube de comunas | 23.857 | 1.773, en 0,1 | no se muestra | 1.779, en 0,1 |

- Los tres niveles suman 99,9% o 100,1% en 13.804 de las 56.188 cifras del motor.
- No cambian los evaluados, los establecimientos, la simbología ni «Avances y alertas».
- `simce_rbd.parquet`, que copia `slep_ficha_establecimiento`, no cambia. `simce_comunal.parquet` conserva sus columnas y cambian sus porcentajes.

## Cómo se verifica

- **M19** recalcula los tres niveles desde el número de estudiantes, en Servicios Locales, comunas y país.
- **M20** compara cada nivel de los establecimientos con el porcentaje de la base de la Agencia, en todas las filas en R y en una muestra dentro del motor.
- **M21** revisa que ningún rótulo de los gráficos vaya sin decimal, se salga de su barra o quede oculto.
- **D16**, en la batería de la vista, recalcula las cifras de todos los años. D10 sigue comparando con la maqueta de la sesión 30, con el numerador que usaba la maqueta.
- `.tests_agregar_ponderado()` suma un caso con 10 de 29 estudiantes.

## Riesgos y cómo se actualiza

- Si una base nueva trae un porcentaje que no corresponde a un número entero de estudiantes, `afirmar_estudiantes_enteros()` detiene los pasos 33 y 36.
- El paso 34 no se toca: su retiro ya está decidido (D38-2).
- Los HTML de `50_documentacion/suite/` todavía describen la regla anterior.

## Qué más encontró la auditoría

- **Marcas de 2014.** La Agencia sí marca los estándares de ese año. Lo corrige D40-6 (`20261231_decision_marcas_2014.md`).
- **Marcas de 2018 en 2° medio.** La ficha marca resultados que la base no marca. Esta decisión decía que no se podían recuperar, y era falso: lo corrige D40-7 (`20261231_decision_marcas_2018.md`), con los signos leídos en la página de la Agencia.
- **Total del país en 4° básico.** El del producto queda entre 0,2 y 0,9 puntos mejor que el oficial todos los años. No es redondeo. El oficial parece incluir a los establecimientos con menos de 10 evaluados, cuyo porcentaje la base no trae: con ellos, el puntaje promedio calculado es el oficial en 13 de 16 casos, y sin ellos, en 6 de 16. En 2° medio, donde casi no los hay, la diferencia máxima es 0,1 en las dos pruebas. No se corrige, porque los datos no están; la nota metodológica lo dice.
