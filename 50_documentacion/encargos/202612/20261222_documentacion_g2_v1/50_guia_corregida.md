# Guía de uso de Motor de comparación Simce (v1)

> **Propuesta en revisión, no aprobada.** El texto puede cambiar. Todavía no corresponde citarlo ni difundirlo.

## 0. En una página

El Motor de comparación Simce es un sitio web público que muestra cómo se distribuyen las y los estudiantes en los niveles de los estándares de aprendizaje, según los resultados del Simce. Tiene dos páginas: una para comparar territorios y otra para seguir a los Servicios Locales de Educación Pública (SLEP) antes y después de su traspaso. <!-- G-190 -->

Esta guía es para equipos del servicio, equipos directivos y docentes. No hace falta tener formación técnica. <!-- G-191 -->

Permite:

- Comparar hasta cinco territorios a lo largo del tiempo, dentro de un mismo grupo socioeconómico (GSE). <!-- G-192 -->
- Mirar un territorio completo, con sus tres niveles de logro. <!-- G-193 -->
- Ver qué establecimientos educacionales avanzaron y cuáles requieren apoyo, según su posición entre los del país de su mismo GSE. <!-- G-194 -->
- Seguir el recorrido de cada SLEP junto a un grupo de referencia municipal. <!-- G-195 -->

No permite:

- Saber por qué ocurrió un resultado. <!-- G-196 -->
- Medir el efecto del traspaso a un SLEP. <!-- G-197 -->
- Calificar a personas ni a establecimientos educacionales. <!-- G-198 -->

Tres signos acompañan a las cifras: «*» señala un dato preliminar; «†», una cifra de un solo establecimiento educacional; y «‡», una cifra que incluye resultados que la Agencia de Calidad de la Educación publica con una advertencia. <!-- G-199 -->

## 1. Presentación y propósito

> Aprobación del equipo: pendiente

El Área de Monitoreo y Seguimiento de Procesos y Resultados Educativos pone esta herramienta a disposición de los equipos del servicio y de las comunidades educativas. <!-- G-003 -->

Su propósito es conocer, en un solo lugar y con criterios comunes, los resultados de aprendizaje de las y los estudiantes: cómo se distribuyen en los niveles de logro que mide el Simce y cómo ha cambiado esa distribución en el tiempo. Con esa información, los equipos pueden reconocer avances e identificar desafíos para orientar el apoyo de manera precisa y pertinente. <!-- G-001 -->

El sitio permite comparar territorios, separados por grupo socioeconómico (GSE), y seguir a los Servicios Locales de Educación Pública (SLEP) antes y después de su traspaso, que es cuando reciben los establecimientos educacionales que administraban los municipios. <!-- G-200 -->

El Área espera que conocer esta distribución permita identificar los avances y los desafíos de las comunidades educativas en el desarrollo de las habilidades que propone el currículum nacional. La sección 9 distingue qué parte de ese aporte está demostrada y qué parte no se ha evaluado. <!-- G-002 -->

El sitio se ha presentado a todas las áreas del servicio, comenzando por las jefaturas de la Subdirección de Apoyo Técnico Pedagógico (SATP) y el equipo de mejora continua. <!-- G-201 -->

La guía se dirige a tres grupos de lectores:

- Nivel territorial: los equipos del servicio que acompañan a los establecimientos educacionales. <!-- G-004 -->
- Nivel institucional: los equipos directivos de un establecimiento educacional. <!-- G-005 -->
- Nivel pedagógico: las y los docentes. <!-- G-006 -->

La guía apoya las decisiones con datos y no es un manual del producto. Se ubica en el tercer ámbito del marco de las Unidades de Monitoreo de la Dirección de Educación Pública, que es fortalecer esas capacidades. Usa los términos y los cuatro pasos del Modelo de uso de datos de la Agencia de Calidad de la Educación. <!-- G-007 -->

## 2. Comprender el proyecto

El proyecto toma los resultados del Simce que publica la Agencia de Calidad de la Educación y los muestra en dos páginas, con una misma regla para decidir cuáles entran. <!-- G-008 -->

```mermaid
flowchart LR
  A["Agencia de Calidad de la Educación: resultados del Simce"] --> P["Motor de comparación Simce"]
  B["Ministerio de Educación: directorios de establecimientos educacionales y de Servicios Locales"] --> P
  C["SLEP Costa Central: características de sus establecimientos educacionales"] --> P
  P --> M["Comparación, panorama territorial y avances y alertas"]
  P --> T["Trayectorias de los Servicios Locales"]
  M --> U["Equipos del servicio y público general"]
  T --> U
```

El Modelo de uso de datos distingue cuatro conjuntos. El sitio trae uno, el de aprendizaje. Faltan los datos de procesos escolares, los demográficos y los de percepciones, que ayudan a comprender las causas de un resultado. <!-- G-009 -->

Antes de que una cifra aparezca en pantalla, el producto ya hizo esto:

- Reunió nueve años de resultados, de 2014 a 2018 y de 2022 a 2025, en 4° básico y 2° medio, en Lectura y Matemática. <!-- G-010 -->
- Dejó solo los resultados que traen los tres niveles de logro. La sección 6 explica la regla. <!-- G-011 -->
- Calculó el porcentaje de cada territorio considerando cuántos estudiantes rindieron la prueba en cada establecimiento educacional. <!-- G-012 -->
- Clasificó cada establecimiento educacional según quién lo administra hoy, y usó esa clasificación en todos los años. <!-- G-013 -->
- Señaló con «‡» las cifras que incluyen resultados que la Agencia publica con una advertencia. <!-- G-014 -->
- Ubicó cada resultado entre los del país de su mismo GSE. <!-- G-015 -->

## 3. Cómo llegó a ser lo que es y hacia dónde va

El proyecto comenzó en mayo de 2026. Su primera versión ya traía nueve años de resultados. <!-- G-016 -->

Estos momentos cambiaron lo que se ve o cómo se lee:

1. Junio de 2026: se publica el motor de comparación. Cualquier persona puede comparar territorios, separados por grupo socioeconómico (GSE). <!-- G-017 -->
2. Agosto de 2026: aparece el panorama territorial. Un territorio se puede mirar completo, con los cinco GSE combinados y las dos pruebas lado a lado. <!-- G-018 -->
3. Septiembre de 2026: aparece la vista de trayectorias. Se puede seguir a cada Servicio Local antes y después de su traspaso, junto a un grupo de referencia municipal. <!-- G-019 -->
4. Noviembre de 2026: entran todos los resultados por nivel de logro que publica la Agencia de Calidad de la Educación. Los que llevan una advertencia se señalan con «‡» y se pueden excluir. <!-- G-020 -->
5. Diciembre de 2026: el calendario de traspasos sale del directorio de Servicios Locales por comuna. El motor suma los que se traspasan en 2027, y la vista cuenta aparte los establecimientos educacionales de las comunas que postergaron su traspaso. <!-- G-021 -->
6. Diciembre de 2026: se agrega «Avances y alertas». Se puede ver qué establecimientos educacionales avanzaron y cuáles requieren apoyo. <!-- G-022 -->

Hoy las dos páginas están vigentes, y los datos llegan hasta el Simce 2025, en su versión final. <!-- G-023 -->

Lo que viene puede cambiar la lectura y no tiene fecha comprometida:

- Los resultados del Simce 2026, cuando la Agencia los publique, junto con un directorio de establecimientos educacionales actualizado. En la vista de trayectorias, ese cambio modifica los grupos por año de traspaso y el grupo de referencia. <!-- G-024 -->
- Una lista de establecimientos educacionales que siga la misma regla que las cifras. Hoy no muestra a los que cerraron. <!-- G-025 -->
- Una casilla en la vista de trayectorias para excluir los resultados con advertencia. <!-- G-026 -->
- Una definición de lo que mostrará la vista cuando ya no queden establecimientos educacionales en el grupo de referencia. <!-- G-027 -->

## 4. Productos y capacidades

El sitio es público y se abre en https://tomgc.github.io/slep_simce_adecuado/. Un menú común lleva a sus cuatro pantallas: las tres primeras forman el motor de comparación, y la última es la vista de trayectorias. <!-- G-028 -->

Se actualiza cuando la Agencia de Calidad de la Educación publica una base nueva. Hoy los resultados llegan hasta 2025, y los de 2026 esperan esa publicación. <!-- G-029 -->

Cada nivel de logro se muestra siempre con el mismo color. El color de un territorio solo sirve para distinguirlo de los demás y no dice nada sobre sus resultados. <!-- G-202 -->

### Comparación entre territorios

- Qué muestra: el porcentaje de estudiantes en nivel Adecuado, año por año, en hasta cinco territorios a la vez y por grupo socioeconómico (GSE). Un territorio puede ser un establecimiento educacional, una comuna, un Servicio Local, una región, el país o un grupo de comunas que arma quien consulta. <!-- G-030 -->
- Qué preguntas permite mirar: ¿cómo ha cambiado ese porcentaje en una comuna? ¿Cómo se ve junto a otra comuna dentro del mismo GSE? <!-- G-031 -->
- Qué se puede descargar: los gráficos como imagen y la tabla en formato CSV, que se abre en una planilla. <!-- G-032 -->

### Panorama territorial

- Qué muestra: un solo territorio, con los tres niveles de logro, las dos pruebas lado a lado y los cinco GSE combinados. <!-- G-033 -->
- Qué preguntas permite mirar: ¿cómo se distribuyen las y los estudiantes en los tres niveles? ¿Esa distribución es distinta en Lectura y en Matemática? <!-- G-034 -->
- Qué se puede descargar: lo mismo que en la comparación. <!-- G-035 -->

### Avances y alertas

- Qué muestra: los establecimientos educacionales del país, de una región, de un Servicio Local o de una comuna que avanzaron o que requieren apoyo, según su posición entre los del país de su mismo GSE. Los nombra, porque su nombre es información pública. <!-- G-036 -->
- Qué preguntas permite mirar: ¿por dónde conviene empezar a mirar? ¿Quiénes dejaron de estar entre los que requieren apoyo? <!-- G-037 -->
- Qué se puede descargar: la lista que está en pantalla, en formato CSV. <!-- G-038 -->

### Trayectorias de los Servicios Locales

- Qué muestra: un plano que avanza año a año. Hacia la derecha crece el porcentaje de estudiantes en nivel Adecuado, y hacia arriba disminuye el porcentaje en nivel Insuficiente. Los Servicios Locales van agrupados por año de traspaso, junto a un grupo de referencia municipal. <!-- G-039 -->
- Qué preguntas permite mirar: ¿cómo han cambiado los resultados de un Servicio Local? ¿Ese recorrido es distinto del que tuvo el grupo de referencia? <!-- G-040 -->
- Qué se puede descargar: nada. Esta vista no ofrece descargas. <!-- G-041 -->

## 5. Comprender la información

### Porcentaje de estudiantes en cada nivel de logro

| Apartado | Contenido |
|---|---|
| Cómo se produce y con qué regularidad | La Agencia de Calidad de la Educación publica los resultados del Simce por establecimiento educacional, año, nivel y prueba. El sitio reúne nueve años; en 2019, 2020 y 2021 no hubo aplicación. <!-- G-042 --> |
| Qué mide | La proporción de estudiantes evaluados en cada nivel de los estándares de aprendizaje. En Adecuado, las y los estudiantes demuestran haber logrado de manera satisfactoria lo que propone el currículum; en Elemental, lo demuestran de manera parcial; en Insuficiente, todavía no logran demostrar de forma consistente los conocimientos y las habilidades más elementales. El nivel describe el resultado en una prueba: no explica sus causas ni define a las y los estudiantes. <!-- G-043 --> |
| Con qué precisión y estabilidad | El proyecto no cuenta con una medida de precisión. En un curso pequeño, el resultado de una sola persona puede cambiar el porcentaje en varios puntos, y por eso conviene leer esas cifras con especial cautela. <!-- G-044 --> |
| Para qué problemas sirve | Para conocer cómo se distribuyen las y los estudiantes en los niveles de logro, seguir esa distribución en el tiempo y comparar territorios dentro de un mismo grupo socioeconómico (GSE). <!-- G-045 --> |
| De dónde sale | De las bases públicas de la Agencia de Calidad de la Educación, que produce el dato. El proyecto lo ordena y calcula el porcentaje de cada territorio. <!-- G-046 --> |
| A qué conjunto pertenece y con cuáles cruzarlo | Al de aprendizaje. Conviene cruzarlo con los otros tres: procesos escolares, demográficos y percepciones. La sección 7 nombra fuentes posibles. <!-- G-047 --> |
| Comparaciones previstas y no previstas | Previstas: un territorio con él mismo en otros años, y territorios distintos dentro del mismo GSE, nivel y prueba. No previstas: mezclar niveles o pruebas fuera de donde el producto ofrece esa combinación, ni atribuir a un Servicio Local lo anterior a su traspaso. <!-- G-048 --> |
| Qué preparó el producto | Dejó los resultados con los tres niveles, consideró cuántos estudiantes rindieron la prueba en cada establecimiento educacional y, donde la pantalla lo indica, combinó los GSE. La sección 6 explica las reglas. <!-- G-049 --> |

### Percentil dentro del grupo socioeconómico

| Apartado | Contenido |
|---|---|
| Cómo se produce y con qué regularidad | Se calcula para cada año con resultados del Simce, desde el porcentaje en nivel Adecuado de cada establecimiento educacional. <!-- G-050 --> |
| Qué mide | La posición de un resultado entre los del país del mismo grupo socioeconómico (GSE), año, nivel y prueba. Bajo el percentil 20 está cerca del 20% con menor proporción en Adecuado. No mide qué tan grande es la distancia con los demás. <!-- G-051 --> |
| Con qué precisión y estabilidad | El proyecto no cuenta con una medida de precisión. Una diferencia de percentil no es una diferencia estadísticamente significativa, y en un curso pequeño el resultado de una sola persona puede cambiar el porcentaje en varios puntos. <!-- G-052 --> |
| Para qué problemas sirve | Para elegir por dónde empezar a mirar, orientar el apoyo y reconocer lo que mejoró. <!-- G-053 --> |
| De dónde sale | Lo calcula este proyecto con las bases públicas de la Agencia de Calidad de la Educación. <!-- G-054 --> |
| A qué conjunto pertenece y con cuáles cruzarlo | Al de aprendizaje. El producto sugiere sumar el Diagnóstico Integral de Aprendizajes (DIA), los resultados por eje, la asistencia y la información del propio establecimiento educacional. <!-- G-055 --> |
| Comparaciones previstas y no previstas | Previstas: con los establecimientos educacionales del mismo GSE, año, nivel y prueba, y con el propio resultado de la evaluación anterior. No previstas: sumar niveles en un porcentaje o promediar las dos pruebas. <!-- G-056 --> |
| Qué preparó el producto | Ubicó cada resultado en su grupo, promedió la posición de los empates y la muestra sin decimales. La sección 6 explica las reglas. <!-- G-057 --> |

## 6. Por qué se mide así

> Aprobación del equipo: pendiente

En educación hay varios caminos correctos para medir. Se elige según el objetivo del proyecto, los usos previstos y los límites de los instrumentos. Estas nueve preguntas explican qué se eligió aquí y por qué. <!-- G-058 -->

### ¿Qué resultados entran en cada cifra?

*La pregunta.* La Agencia de Calidad de la Educación acompaña algunos resultados de una marca de advertencia. Había que resolver si esos resultados entran al cálculo. <!-- G-059 -->

*Lo que se eligió.* Entra todo resultado que trae los tres niveles de logro y cuya suma está entre 99% y 101%, con marca o sin ella. <!-- G-060 -->

*Otras formas correctas que se descartaron.* Quitar solo el filtro de la marca y conservar un mínimo de 10 evaluados no servía, porque ese mínimo no excluía ningún resultado válido. Mantener la regla anterior y explicar la diferencia no replicaba las cifras de la Agencia. Mostrar solo una nota se dejó de lado, porque se prefirió un signo con una casilla. <!-- G-061 -->

*Qué significa al leer una cifra.* El signo «‡» indica que la cifra incluye uno o más de esos resultados. En el motor, una casilla los excluye y muestra cuáles son y por qué llevan la marca. <!-- G-062 -->

*Qué cambia con la otra opción.* En Costa Central, en 4° básico, Lectura 2025, la cifra reúne 55 establecimientos educacionales y 1.194 evaluados. Con la casilla marcada reúne 54 y 1.184. <!-- G-063 -->

*Lo que no está resuelto.* La vista de trayectorias todavía no tiene la casilla para excluir estos resultados. <!-- G-064 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D36-1. <!-- G-065 -->

### ¿Qué advertencia de la Agencia se usa en 2014?

*La pregunta.* En 2014 la Agencia de Calidad de la Educación publicó dos marcas: una para el puntaje promedio y otra para los estándares de aprendizaje. Había que elegir cuál se muestra. <!-- G-066 -->

*Lo que se eligió.* Se usa la marca de los estándares, porque es la del resultado que muestra el motor. En los demás años la Agencia publica una sola marca. <!-- G-067 -->

*Otras formas correctas que se descartaron.* Conservar la marca del puntaje mantenía un signo que la Agencia no pone en los estándares. Quitar toda marca en 2014, sin leer la de los estándares, fallaría si una base futura trae las dos. <!-- G-068 -->

*Qué significa al leer una cifra.* Ningún resultado de 2014 trae la marca de los estándares, así que ese año no lleva «‡». <!-- G-069 -->

*Qué cambia con la otra opción.* Con la marca del puntaje, 309 resultados de 2014 llevarían el signo. Las cifras que se ven por defecto serían las mismas. <!-- G-070 -->

*Lo que no está resuelto.* Falta actualizar otros textos del proyecto que explican esta advertencia. <!-- G-071 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D37-7. <!-- G-072 -->

### ¿Cuándo se traspasa cada Servicio Local y cuáles aparecen?

*La pregunta.* El calendario de traspasos cambió durante 2026, y algunas comunas postergaron el suyo. Había que definir de dónde sale el año de traspaso y qué Servicios Locales se muestran. <!-- G-073 -->

*Lo que se eligió.* El año sale del directorio de Servicios Locales por comuna, de la columna que registra las postergaciones. El motor muestra a los ya traspasados y a los que se traspasan hasta el año siguiente al año en curso, porque ya administran sus establecimientos educacionales o están por recibirlos. La vista de trayectorias muestra también a los que se traspasan hasta 2029. Una comuna que postergó sin fecha sigue como municipal. <!-- G-074 -->

*Otras formas correctas que se descartaron.* Se descartó la copia de un catálogo de otro proyecto, porque no se había actualizado y no reflejaba las postergaciones. <!-- G-075 -->

*Qué significa al leer una cifra.* Un Servicio Local por traspasar aparece con los establecimientos educacionales municipales de sus comunas. Sus cifras corresponden a la administración municipal. <!-- G-076 -->

*Qué cambia con la otra opción.* Con la regla anterior, el motor no mostraba a los nueve Servicios Locales que se traspasan en 2027, con 720 establecimientos educacionales municipales. Las cifras ya publicadas no cambiaron. <!-- G-077 -->

*Lo que no está resuelto.* Falta confirmar los datos de una comuna, Santo Domingo. El directorio es de una fecha, y el calendario puede volver a cambiar. <!-- G-078 -->

*Detalle técnico.* Documentación técnica, sección 9, decisiones D37-1, D37-2 y D37-5. <!-- G-079 -->

### ¿Con quién se comparan los Servicios Locales en la vista de trayectorias?

*La pregunta.* La vista acompaña a los Servicios Locales con un grupo de referencia municipal. Había que decidir qué establecimientos educacionales lo forman. <!-- G-080 -->

*Lo que se eligió.* Un grupo fijo: los establecimientos educacionales municipales con resultado en 2014 que no están en un Servicio Local ya traspasado. Son 1.333. <!-- G-081 -->

*Otras formas correctas que se descartaron.* Se descartó un grupo sin ese punto de partida, porque cambiaría de composición año a año, que es lo que la vista promete controlar. <!-- G-082 -->

*Qué significa al leer una cifra.* La referencia sigue siempre al mismo grupo. Un establecimiento educacional municipal sin resultado en 2014 no está en él. <!-- G-083 -->

*Qué cambia con la otra opción.* Sin el punto de partida, el grupo subía a 1.612 establecimientos educacionales, según una medición de septiembre de 2026. <!-- G-084 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D32-2. <!-- G-086 -->

### ¿Qué pasa con el grupo de referencia cuando sus comunas se traspasan?

*La pregunta.* El grupo de referencia pierde establecimientos educacionales con cada traspaso. Había que mostrarlo sin que parezca un cambio en el aprendizaje. <!-- G-087 -->

*Lo que se eligió.* El grupo se mantiene. La leyenda dice cuántos establecimientos educacionales lo forman y cuántos tienen resultado en el año elegido, y una línea señala el año en que salen comunas del grupo. <!-- G-088 -->

*Otras formas correctas que se descartaron.* Se descartó un grupo que se actualiza cada año, porque cambia de composición todos los años y eso, por sí solo, altera su resultado entre 1,2 y 1,8 puntos. <!-- G-089 -->

*Qué significa al leer una cifra.* Con datos hasta 2025 todavía no aparece ninguna línea, porque ningún establecimiento educacional del grupo se ha traspasado. <!-- G-090 -->

*Qué cambia con la otra opción.* Sin la línea, el salto de un traspaso se leería como un cambio en el aprendizaje. En una medición de septiembre de 2026, el grupo que queda tras los traspasos de 2027 difería hasta 1,1 puntos del grupo completo. <!-- G-091 -->

*Lo que no está resuelto.* No está decidido qué mostrará la vista cuando el grupo de referencia ya no tenga establecimientos educacionales, después de los traspasos de 2029. <!-- G-092 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D35-1. <!-- G-093 -->

### ¿Por qué aparecen Servicios Locales que todavía no funcionan?

*La pregunta.* La vista de trayectorias mostraba solo a los Servicios Locales ya traspasados. Había que decidir si incluir a los que se traspasan entre 2027 y 2029. <!-- G-094 -->

*Lo que se eligió.* Se incluyen, agrupados por año de traspaso, y todo su recorrido se muestra como anterior al traspaso. La razón es que sus establecimientos educacionales ya existen y tienen resultados. <!-- G-095 -->

*Otras formas correctas que se descartaron.* Se descartó sumarlos en ese momento a la lista de territorios del motor, porque, con el calendario de ese momento, le agregaba 37 territorios que no formaban parte de lo solicitado. <!-- G-096 -->

*Qué significa al leer una cifra.* Su recorrido aparece como «aún no traspasado». Sus cifras describen a establecimientos educacionales que administran los municipios. <!-- G-097 -->

*Qué cambia con la otra opción.* Sin ellos no se vería el punto de partida de 34 grupos: 9 que se traspasan en 2027, 12 en 2028 y 13 en 2029. <!-- G-098 -->

*Lo que no está resuelto.* La lista depende de un directorio que se actualiza una vez al año. <!-- G-099 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D35-2. <!-- G-100 -->

### ¿Dónde quedan las comunas que postergaron su traspaso?

*La pregunta.* Siete establecimientos educacionales del grupo de referencia están en comunas que postergaron su traspaso y no tienen fecha. Había que nombrarlos sin decir que se traspasan. <!-- G-101 -->

*Lo que se eligió.* Siguen en el grupo de referencia, y la vista los cuenta aparte. <!-- G-102 -->

*Otras formas correctas que se descartaron.* Se descartó un conteo separado para los que cerraron, porque daba el mismo texto con más trabajo. También se descartó decir que se traspasan los 1.316 que siguen en el directorio, porque 7 de ellos están en comunas sin fecha de traspaso. <!-- G-103 -->

*Qué significa al leer una cifra.* La leyenda separa a los que se traspasan, 1.309, de los que están en comunas con traspaso postergado, 7. <!-- G-104 -->

*Qué cambia con la otra opción.* Sin esa separación, la vista diría que se traspasan 7 establecimientos educacionales más de los que tienen fecha. <!-- G-105 -->

*Lo que no está resuelto.* Cuando una comuna postergada reciba una fecha, un directorio nuevo la ubicará en ese año. Si el año es posterior a 2029, habrá que decidir si se suma un grupo a la vista. <!-- G-106 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D37-6. <!-- G-107 -->

### ¿Qué significa el signo «†» junto a una cifra?

*La pregunta.* Algunas cifras vienen de un solo establecimiento educacional. El asterisco que las señalaba ya marcaba también un dato preliminar. <!-- G-108 -->

*Lo que se eligió.* Esas cifras llevan el signo «†» y se muestran con la misma intensidad que las demás. Antes se atenuaban, y quedaban con poco contraste. <!-- G-109 -->

*Qué significa al leer una cifra.* El «†» advierte que la cifra tiene baja representatividad: describe a un solo establecimiento educacional y no a un conjunto. <!-- G-111 -->

*Qué cambia con la otra opción.* Con el asterisco, un mismo signo tendría dos significados: dato preliminar y un solo establecimiento educacional. <!-- G-112 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D35-6. <!-- G-114 -->

### ¿Cuándo un establecimiento educacional aparece en avances o en alertas?

*La pregunta.* Había que definir qué resultados orientan el apoyo y cuáles se reconocen como un avance. La definición sigue el diseño común de los productos del Área que usan resultados del Simce. <!-- G-115 -->

*Lo que se eligió.* Cada resultado se ubica entre los del país de su mismo grupo socioeconómico, año, nivel y prueba. Un establecimiento educacional está en foco de apoyo si queda bajo el percentil 20 en Lectura y en Matemática. La prioridad es «crítica» si también lo estaba en la evaluación anterior, alta si no lo estaba, y de seguimiento si queda bajo ese percentil en una sola prueba. Aparece en avances el que no tiene alerta y salió del foco de apoyo, subió 25 percentiles o más en las dos pruebas, o está en el percentil 80 o más en las dos. <!-- G-116 -->

*Qué significa al leer una cifra.* Una alerta es un punto de partida para conversar con el equipo del establecimiento educacional. No es un juicio sobre él. <!-- G-118 -->

*Qué cambia con la otra opción.* Con otros umbrales cambiaría qué establecimientos educacionales aparecen en la lista. Con los vigentes, 15 de los 60 de Costa Central con resultado en las dos pruebas están en foco de apoyo en 2025. <!-- G-119 -->

*Lo que no está resuelto.* Falta documentar por qué los umbrales son 20, 25 y 80, y verificar desde qué año se aplicaron los estándares de 4° básico actualizados en 2019, algo que importa si una trayectoria cruza ese cambio. <!-- G-120 -->

*Detalle técnico.* Documentación técnica, sección 9, decisión D37-9. <!-- G-121 -->

## 7. Usar el proyecto

> Aprobación del equipo: pendiente

### 7.1 Los cuatro momentos del Modelo

El aporte del sitio es distinto en cada momento:

- Definir el problema y sus posibles causas: aporta. Las cuatro pantallas ayudan a precisar qué resultado llama la atención, dónde y desde cuándo. <!-- G-122 -->
- Seleccionar datos válidos y relevantes: aporta en parte. Entrega datos de aprendizaje y explica sus límites; los demás conjuntos se buscan en otras fuentes. <!-- G-123 -->
- Analizar e interpretar para comprender las causas: aporta en parte. La comparación y las trayectorias ayudan a contrastar una hipótesis, y ninguna pantalla entrega la causa. <!-- G-124 -->
- Decidir, planificar y monitorear las acciones: aporta poco. La lista de «Avances y alertas» sirve de insumo para un diagnóstico, y el sitio no dice qué acción tomar. <!-- G-125 -->

### 7.2 Preguntas que ayuda a responder y preguntas que no responde

Ayuda a responder, según la pantalla:

- Comparación: ¿cómo ha cambiado el porcentaje de estudiantes en nivel Adecuado? ¿Cómo se ve un territorio junto a otro dentro del mismo grupo socioeconómico? <!-- G-126 -->
- Panorama territorial: ¿cómo se distribuyen las y los estudiantes en cada nivel, en Lectura y en Matemática? <!-- G-127 -->
- «Avances y alertas»: ¿por dónde conviene empezar a mirar? ¿Quiénes salieron del foco de apoyo? <!-- G-128 -->
- Trayectorias: ¿cómo han cambiado los resultados de un Servicio Local antes y después de su traspaso? <!-- G-129 -->

Ninguna pantalla responde:

- ¿Por qué ocurrió un resultado? <!-- G-130 -->
- ¿Qué efecto tuvo el traspaso? <!-- G-131 -->
- ¿Qué aprendió o qué necesita una o un estudiante en particular? <!-- G-132 -->

Los datos del sitio sirven para contrastar hipótesis. Una hipótesis con evidencia débil no se descarta todavía: se busca otro dato que ayude a revisarla. <!-- G-133 -->

### 7.3 Con qué otras fuentes se triangula

Triangular es contrastar una hipótesis con más de una fuente. El sitio trae un solo conjunto de datos, el de aprendizaje, y estas otras fuentes pueden sumarse. <!-- G-134 -->

- El Diagnóstico Integral de Aprendizajes (DIA) y los resultados por eje. <!-- G-135 -->
- Los Indicadores de Desarrollo Personal y Social (IDPS). <!-- G-136 -->
- La asistencia y la información del propio establecimiento educacional. <!-- G-137 -->

### 7.4 Qué puede decidir cada nivel y dónde se recoge

Cada equipo define qué decide con esta información. Estos son los instrumentos donde esas decisiones pueden quedar recogidas. <!-- G-138 -->

- Nivel territorial: la planificación estratégica local y el plan anual. <!-- G-139 -->
- Nivel institucional: el Proyecto Educativo Institucional (PEI) y el Plan de Mejoramiento Educativo (PME). <!-- G-140 -->
- Nivel pedagógico: la planificación de clases. <!-- G-141 -->

### 7.5 Preguntas para la conversación

Cada persona las piensa primero por su cuenta, y después se conversan en grupo. <!-- G-142 -->

- ¿Qué muestran estos resultados, antes de explicarlos? <!-- G-143 -->
- ¿Qué sorprende y qué confirma lo que ya se sabía? <!-- G-144 -->
- ¿Qué hipótesis hay, y qué dato haría cambiar de opinión? <!-- G-145 -->
- ¿Qué parte de la respuesta depende de quienes están en la conversación? <!-- G-146 -->

Cinco condiciones ayudan: responsabilidad compartida; desacuerdo sano; confianza y no sospecha; orientación a soluciones, sin elegir datos a conveniencia; y claridad sobre lo que se busca. <!-- G-147 -->

### 7.6 Nota para usarlo en una reunión

- Reservar un tiempo protegido y acordar quién facilita. <!-- G-148 -->
- Empezar por el análisis individual y seguir con el colectivo. <!-- G-149 -->
- Tener a la vista las cautelas de la sección 8. <!-- G-150 -->

Las cifras de este sitio no se usan para calificar a personas ni a establecimientos educacionales, para ordenarlos en una lista de posiciones ni para atribuir a un Servicio Local resultados anteriores a su traspaso. <!-- G-151 -->

### 7.7 Un ejemplo resuelto con datos ficticios

*Situación.* Un equipo territorial mira la Comuna Ejemplo, un territorio ficticio con ocho establecimientos educacionales. Todas las cifras que siguen son inventadas. <!-- G-152 -->

*Problema.* En este caso ficticio, el porcentaje de estudiantes en nivel Adecuado en Matemática de 4° básico bajó de 40% a 31% entre dos evaluaciones, y en Lectura se mantuvo en 45%. <!-- G-153 -->

El equipo del ejemplo escribe tres hipótesis:

- Hipótesis 1: cambió el conjunto de establecimientos educacionales con resultado. <!-- G-154 -->
- Hipótesis 2: bajó la asistencia de los cursos evaluados. <!-- G-155 -->
- Hipótesis 3: un eje de Matemática se trabajó menos de lo planificado. <!-- G-156 -->

Qué dicen los datos, todos ficticios:

| Hipótesis | Dato ficticio | De dónde sale | Qué dice |
|---|---|---|---|
| 1 | Los mismos ocho establecimientos educacionales tienen resultado en las dos evaluaciones (ficticio) | El sitio | No la apoya <!-- G-157 --> |
| 2 | La asistencia promedio pasó de 91% a 84% (ficticio) | Los registros de asistencia | La apoya en parte <!-- G-158 --> |
| 3 | En cinco de los ocho establecimientos educacionales se trabajó la mitad de lo planificado en Geometría (ficticio) | Las planificaciones y los resultados por eje | La apoya <!-- G-159 --> |

*Causa raíz.* En el ejemplo ficticio, el equipo acuerda que el menor trabajo en Geometría es la causa que, si se corrige, más cambiaría el resultado. <!-- G-160 -->

*Causa contribuyente.* En el ejemplo ficticio, la baja de la asistencia agrava el problema y no lo explica por sí sola. <!-- G-161 -->

*Acciones y monitoreo.* En el ejemplo ficticio, los equipos ajustan la planificación de Geometría y revisan cada dos meses lo trabajado y la asistencia. El Simce siguiente sirve para contrastar, junto con las demás fuentes. <!-- G-162 -->

## 8. Alcances y limitaciones

Lo que el proyecto no cubre:

- No trae resultados individuales de estudiantes. <!-- G-163 -->
- No mide el efecto del traspaso. La vista de trayectorias describe un recorrido y no explica por qué ocurrió. <!-- G-164 -->
- No trae datos de 2019, 2020 ni 2021, porque no hubo Simce, y no los reemplaza por estimaciones. <!-- G-165 -->

Comparaciones que no son válidas:

- Atribuir a un Servicio Local las cifras anteriores a su traspaso, que corresponden a la administración municipal. <!-- G-166 -->
- Leer la distancia entre dos percentiles como una diferencia estadísticamente significativa. <!-- G-167 -->
- Sumar niveles en un porcentaje o promediar las dos pruebas para definir una alerta. <!-- G-168 -->

Cautelas al leer una cifra:

- El conjunto de establecimientos educacionales con resultado cambia entre años. La vista de trayectorias permite mirar solo a los que tienen la serie completa. <!-- G-169 -->
- En un curso pequeño, el resultado de una sola persona puede cambiar el porcentaje en varios puntos. <!-- G-170 -->
- Un avance que se apoya en una sola evaluación puede ser una variación puntual. Conviene confirmarlo en el próximo Simce. <!-- G-171 -->
- Cada establecimiento educacional se clasifica según quién lo administra hoy, también en los años anteriores. <!-- G-172 -->
- La lista de establecimientos educacionales de un territorio no muestra a los que cerraron, aunque sus resultados cuenten en las cifras. <!-- G-173 -->
- Los resultados sin grupo socioeconómico no entran en las cifras por comuna. <!-- G-174 -->

Lo que dice esta sección se suma a la regla de uso de la sección 7: las cifras no sirven para calificar a personas ni a establecimientos educacionales. <!-- G-175 -->

## 9. Cadena de contribución

> Aprobación del equipo: pendiente

Esta cadena va desde el sitio hasta la mejora de los aprendizajes. Cada eslabón dice cuánto está demostrado hoy. Los tres últimos todavía no se han evaluado. <!-- G-176 -->

| Eslabón | Supuesto | Factores externos | Evidencia de hoy | Grado |
|---|---|---|---|---|
| Los equipos conocen cómo se distribuyen las y los estudiantes en cada nivel de logro | El sitio se conoce y se abre | La Agencia de Calidad de la Educación sigue publicando sus bases | El sitio está publicado, con datos hasta 2025, y se ha presentado a todas las áreas del servicio | lo entrega <!-- G-177 --> |
| Los equipos identifican avances y desafíos de un territorio | Las cifras se leen con sus cautelas | Cambia el conjunto de establecimientos educacionales con resultado | Las pantallas comparan años, territorios y grupos; todavía no se ha evaluado cuánto ni cómo se usan | lo permite analizar <!-- G-178 --> |
| Los equipos conversan sobre los resultados y contrastan hipótesis con otras fuentes | Hay tiempo protegido y otras fuentes a mano | La carga de trabajo de los equipos | Sin evaluar todavía | no evaluado <!-- G-179 --> |
| Las decisiones y los planes recogen esa conversación | Quienes conversan participan en la planificación | Los plazos de cada instrumento | Sin evaluar todavía | no evaluado <!-- G-180 --> |
| Mejoran los aprendizajes de las y los estudiantes | Las acciones son pertinentes y se sostienen en el tiempo | Las condiciones de cada comunidad educativa | Sin evaluar todavía | no evaluado <!-- G-181 --> |

## 10. Preguntas frecuentes, qué cambió en esta versión y referencias

### 10.1 Preguntas frecuentes

**¿Por qué una cifra lleva «‡»?** Porque incluye uno o más resultados que la Agencia de Calidad de la Educación publica con una advertencia. En el motor, una casilla los excluye y muestra el motivo de cada uno. <!-- G-182 -->

**¿Por qué no hay datos entre 2019 y 2021?** Porque en esos años no se aplicó el Simce, por el estallido social y la pandemia. <!-- G-183 -->

**¿Por qué aparece un Servicio Local que todavía no funciona?** Porque sus establecimientos educacionales ya existen y tienen resultados. Todo su recorrido se muestra como anterior al traspaso. <!-- G-184 -->

**¿Una prioridad «crítica» es un juicio sobre el establecimiento educacional?** No. Dice que sus resultados quedaron bajo el percentil 20 de su grupo socioeconómico en las dos pruebas y en dos evaluaciones seguidas. Es un punto de partida para conversar. <!-- G-185 -->

**¿Se pueden descargar los datos?** Sí, desde las tres pantallas del motor. La vista de trayectorias no ofrece descargas. <!-- G-186 -->

### 10.2 Qué cambió en esta versión

Primera versión. <!-- G-187 -->

### 10.3 Referencias

- Agencia de Calidad de la Educación. Bases de resultados del Simce, 2014 a 2018 y 2022 a 2025. <!-- G-188 -->
- Agencia de Calidad de la Educación (2021). Modelo de uso de datos para el mejoramiento escolar. <!-- G-189 -->
