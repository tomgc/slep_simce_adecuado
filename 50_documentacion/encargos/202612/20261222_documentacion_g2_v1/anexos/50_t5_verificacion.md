# Verificación independiente de los dos documentos

Commit base `a0403e7`. Ocho revisores leyeron las afirmaciones contra su fuente, sin conocer la redacción ni las fichas. Cada discrepancia se volvió a abrir en su fuente antes de darla por buena.

## Lotes

| lote | filas | revisadas | discrepancias | plantado |
|---|---|---|---|---|
| 1 | 105 | 105 | 8 | visto |
| 2 | 87 | 87 | 2 | visto |
| 3 | 90 | 90 | 0 | visto |
| 4 | 91 | 91 | 8 | visto |
| 5 | 94 | 94 | 5 | visto |
| 6 | 158 | 158 | 6 | visto |
| 7 | 67 | 67 | 13 | sin_plantar |
| 8 | 132 | 132 | 7 | visto |

## Discrepancias

| id | lote | sección | qué dice el documento | qué dice la fuente | veredicto | destino |
|---|---|---|---|---|---|---|
| T-0016 | 1 | técnico 2.2 | Las fechas de las etapas son las del cierre de su primera y su última sesión, según el esquema aprobado | El esquema trae las fechas sin decir de dónde salen; la regla está en `50_t3_etapas_hitos.md` | confirmada | FASE R |
| T-0017 | 1 | técnico 2.2 | La etapa 1 dejó comunas, SLEP, regiones y el país como territorios, con cita a las entradas 2, 3 y 23 del backlog | Los SLEP están en la entrada 6 y las regiones en la 14, que faltan en la cita | confirmada | FASE R |
| T-0024 | 1 | técnico 2.3 | Los productos no llevan número de versión, según el esquema aprobado | El esquema no trata el tema; lo dice `50_t3_etapas_hitos.md`, en sus hallazgos | confirmada | FASE R |
| T-0030 | 1 | técnico 2.4 | La lista «Ver establecimientos» depende de un contrato de datos con otros proyectos | El traspaso v37 dice solo «el contrato del frente A», sin explicar qué es ni con quién | confirmada | FASE R |
| T-0031 | 1 | técnico 2.4 | El menú más bajo en teléfonos no tiene condición declarada | El traspaso v37, en su ruta sugerida, lo difiere hasta una sesión de diseño | confirmada | FASE R |
| T-0044 | 1 | técnico 3 | Una celda con un solo establecimiento educacional no se suprime por la misma razón que se muestran los nombres: no es un dato personal | El registro da otra razón: la restricción de la Agencia rige para las bases por estudiante, y suprimir sería incoherente con el resto del motor | confirmada | FASE R |
| T-0053 | 1 | técnico 4 | El proyecto declara tres desvíos de estructura, los tres en la raíz | El archivo de excepciones trae cinco filas, porque esta generación agregó las de los dos documentos | confirmada | FASE R |
| T-0090 | 1 | técnico 6 | El archivo de glosas llega con cada base | El manifiesto de insumos no declara ninguna frecuencia para ese archivo | confirmada | FASE R |
| T-0154 | 2 | técnico 8 | El paso 30 toma solo establecimientos educacionales en funcionamiento y con matrícula | Tres de sus cuatro salidas aplican ese filtro; la de Costa Central sale de la caracterización, sin él | confirmada | FASE R |
| T-0177 | 2 | técnico 8 | Las constantes que usa el paso 33 incluyen `ANIOS_SIN_SIMCE` como única de la configuración | El script usa también `MOTIVOS_SIMBOLOGIA`, y la huella se declara solo para React, ReactDOM y Babel | confirmada | FASE R |
| T-0321 | 4 | técnico 9, D37-2 | No consta por qué el límite es el año en curso más uno | El código lo dice en dos comentarios del paso 30: hasta ese año el SLEP ya administra o está por administrar sus establecimientos, y después el traspaso es demasiado futuro | confirmada | FASE R |
| V-006 | 4 | técnico 9, D37-7 | El pendiente derivado de D37-7 no está registrado | El traspaso v37 deja pendiente corregir los textos de la suite que D37-7 dejó desactualizados | confirmada | FASE R |
| V-007 | 4 | técnico 9, D37-1 | Las alternativas descartadas de D37-1 no están registradas | El mismo registro descarta el catálogo de otro proyecto y la columna que ese catálogo usa, con su razón | confirmada | FASE R |
| V-010 | 4 | técnico 9, D37-2 | La justificación de D37-2 no está registrada | Es el mismo hallazgo que T-0321: la razón del límite está en el código | confirmada | FASE R |
| V-011 | 4 | técnico 9, D37-2 | Qué no autoriza D37-2 no está registrado | El código y las notas del motor dicen que los resultados de un SLEP por traspasar corresponden a la administración municipal previa | confirmada | FASE R |
| V-015 | 4 | técnico 9, D32-2 | El pendiente derivado de D32-2 no está registrado | Los traspasos v33 y v34 dejaron pendiente un referente que la reemplazara, y D35-1 lo cerró | confirmada | FASE R |
| V-018 | 4 | técnico 9, D35-4 | Las alternativas descartadas de D35-4 no están registradas | El registro descarta contar los municipales en el directorio y da la razón | confirmada | FASE R |
| V-022 | 4 | técnico 9, D35-4 | El pendiente derivado de D35-4 no está registrado | El traspaso v35 nombra el fin del referente y la actualización anual del directorio como pendientes derivados de D35-2 y D35-4 | confirmada | FASE R |
| T-0354 | 5 | técnico 9, D35-4 | De D35-4 consta la regla que reemplaza y no otras opciones evaluadas | Es el mismo hallazgo que V-018 | confirmada | FASE R |
| T-0421 | 5 | técnico 9, D37-9 | Las pruebas M14 a M16 comparan la tabla y las tarjetas con el cálculo en R | Eso lo hace solo M14; M15 revisa los textos y M16, la ruta del nombre y la descarga | confirmada | FASE R |
| V-029 | 5 | técnico 9, D35-6 | Las alternativas descartadas de D35-6 no están registradas | La alternativa que nombra el revisor es de D35-8, posterior: quitar el signo de un gráfico; D35-6 no trae ninguna | descartada | ninguno |
| V-030 | 5 | técnico 9, D35-6 | La evidencia de D35-6 no está registrada | El comentario de la constante, en la plantilla del motor, registra el contraste que daba la atenuación, 2,14:1, bajo 4,5:1 | confirmada | FASE R |
| V-040 | 5 | técnico 9, D37-9 | Las alternativas descartadas de D37-9 no están registradas | El documento ya dice que el traspaso nombra dos sin dar la razón; el lote no mostraba esa parte del campo | descartada | ninguno |
| T-0443 | 6 | técnico 10.3 | El histórico de Costa Central se versiona, con cita al script y al esquema | Ninguno de los dos lo dice; lo respalda la lista de datos versionados | confirmada | FASE R |
| T-0472 | 6 | técnico 12 | El pipeline se detiene si una biblioteca JavaScript no tiene la huella esperada | La huella se comprueba en React, ReactDOM y Babel, y no en D3 ni en pako | confirmada | FASE R |
| T-0479 | 6 | técnico 12 | La auditoría del 2026-11-19 revisó el repositorio completo | Su archivo declara el commit y no dice qué partes abarcó | confirmada | FASE R |
| T-0480 | 6 | técnico 12 | La auditoría del 2026-12-01 revisó el repositorio completo | Su archivo declara el commit y no dice qué partes abarcó | confirmada | FASE R |
| T-0503 | 6 | técnico 14.1 | La Agencia aplica el Simce y publica sus bases | Las fuentes citadas dicen que publica los resultados y no que aplique la prueba | confirmada | FASE R |
| T-0670 | 6 | técnico 14.3 | El CSV de avances y alertas trae una fila por establecimiento educacional y nivel con un avance o una alerta | Trae solo las filas del filtro activo | confirmada | FASE R |
| G-008 | 7 | guía 2 | El proyecto aplica las mismas reglas en todos los años | El técnico dice que las dos páginas usan la misma regla; no habla de los años | confirmada | FASE R |
| G-009 | 7 | guía 2 | El sitio trae el conjunto de aprendizaje y le faltan los otros tres | El esquema aprobado de la guía lo dice en su sección 2; el revisor abrió el esquema técnico | descartada | ninguno |
| G-018 | 7 | guía 3 | El panorama muestra las dos pruebas lado a lado | El esquema aprobado de la guía lo dice en su momento 2; el revisor abrió el esquema técnico | descartada | ninguno |
| G-021 | 7 | guía 3 | La vista nombra aparte a las comunas que postergaron su traspaso | La vista cuenta aparte los establecimientos educacionales de esas comunas, y no nombra ninguna | confirmada | FASE R |
| G-024 | 7 | guía 3 | Un directorio de establecimientos educacionales nuevo mueve el calendario de traspasos | D36-2 dice que cambia las olas y el referente de la vista; el calendario sale de otro directorio | confirmada | FASE R |
| G-029 | 7 | guía 4 | No está registrado cada cuánto se actualiza el sitio | El esquema aprobado de la guía declara ese vacío en su sección 2, fila 4 | descartada | ninguno |
| G-033 | 7 | guía 4 | El panorama muestra las dos pruebas lado a lado | El esquema aprobado de la guía lo dice en su momento 2 | descartada | ninguno |
| G-044 | 7 | guía 5 | El proyecto no registra la precisión del porcentaje | El esquema aprobado de la guía declara ese vacío en su sección 2, fila 5, y en la aprobación | descartada | ninguno |
| G-047 | 7 | guía 5 | El porcentaje pertenece al conjunto de aprendizaje | El esquema aprobado de la guía lo dice en su sección 2, fila 2 | descartada | ninguno |
| G-052 | 7 | guía 5 | El proyecto no registra la precisión del percentil | El esquema aprobado de la guía declara ese vacío en su sección 2, fila 5 | descartada | ninguno |
| G-055 | 7 | guía 5 | El percentil pertenece al conjunto de aprendizaje | El esquema aprobado de la guía clasifica así el conjunto de datos del sitio | descartada | ninguno |
| G-190 | 7 | guía 0 | El sitio tiene dos páginas, con cita a las secciones 1 y 4 | El dato está en la sección 2 de la guía, que falta en la cita | confirmada | FASE R |
| G-191 | 7 | guía 0 | No hace falta saber de estadística ni de programación, con cita a la sección 1 | La sección 1 no lo dice; la pauta de guía, §0, define a un lector que no es técnico | confirmada | FASE R |
| G-078 | 8 | guía 6 | No está registrado por qué el límite del motor es el año siguiente al año en curso | Es el mismo hallazgo que T-0321: la razón está en el código | confirmada | FASE R |
| G-106 | 8 | guía 6 | No está registrado qué se hará cuando una comuna postergada reciba una fecha | El registro dice cómo entra un directorio nuevo y qué hay que decidir si la fecha es posterior a 2029 | confirmada | FASE R |
| G-113 | 8 | guía 6 | No está registrada una medición que haya sostenido el cambio de signo | Es el mismo hallazgo que V-030: hay una medición del contraste de las cifras atenuadas | confirmada | FASE R |
| G-130 | 8 | guía 7 | Ninguna pantalla dice por qué ocurrió un resultado, con cita solo a la pauta | El hecho es del producto y le falta una fuente del proyecto | confirmada | FASE R |
| G-134 | 8 | guía 7 | El sitio trae una sola fuente | El proyecto recibe datos de tres fuentes; lo que trae es un solo conjunto de datos, el de aprendizaje | confirmada | FASE R |
| G-151 | 8 | guía 7 | El producto no se usa para calificar a personas ni a establecimientos educacionales | La frase la pide la pauta; los registros solo la respaldan para la lista de avances y alertas | confirmada | equipo |
| G-178 | 8 | guía 9 | No se registra quién usa las pantallas | El objetivo del backlog nombra al Área que las usa; lo que no consta es una medición de ese uso | confirmada | FASE R |

## Hallazgos

- **Vacíos declarados de más.** Es la clase más repetida: ocho campos «No registrado» de la sección 9 del técnico y tres frases de la sección 6 de la guía tenían respuesta en otra parte del mismo registro, en un traspaso o en un comentario del código. La búsqueda se había hecho en el apartado de cada decisión.
- **Citas que no enuncian el hecho.** El hecho es correcto y la fuente citada no lo dice: secciones 2, 10 y 14 del técnico, y 0 y 7 de la guía.
- **Alcance más ancho que el de la fuente.** Un «solo», un «todas» o un «completo» que la fuente no sostiene: secciones 8, 9 y 12 del técnico, y 2, 3 y 7 de la guía.
- **«Esquema aprobado» nombra dos archivos.** En la guía es `50_t4_esquema_guia.md`, y el contrato de los revisores nombra solo el técnico: de ahí salen ocho de las diez descartadas.
- **Pregunta para el equipo.** ¿Adopta el equipo como regla del producto que no se use para calificar a personas ni a establecimientos educacionales, sí o no? (G-151)
