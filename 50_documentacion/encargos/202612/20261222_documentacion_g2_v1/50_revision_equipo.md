# Revisión del equipo: propuesta base de la documentación

Documentos: `50_documentacion/activa/documentacion_tecnica_v1.md` y `50_documentacion/activa/guia_uso_v1.md`, del commit
`1af7c30`. Preparada por la sesión redactora el 2026-12-23. Lo que se responda aquí lo aplica el encargo G3.

## 1. Cómo revisar

1. **La guía, entera.** Es lo que leerán personas de otros equipos. Las secciones 1, 6, 7 y 9 necesitan tu aprobación.
2. **Del documento técnico, las secciones 2 y 9.** Son la historia del proyecto y las razones de cada decisión, que nadie más
   puede confirmar. Las demás salen del código y ya tienen verificación independiente.
3. **Las preguntas del apartado 2.** Puedes responder «apruebo las recomendaciones» y nombrar solo las que cambian.

Al leer la guía, fíjate en cuatro cosas: si alguna frase se puede entender mal, si sobra detalle, si el tono es el del Área y si
falta algo que un equipo directivo preguntaría. Marca los cambios en el chat o edita el Markdown sin tocar los
comentarios `<!-- G-... -->` del final de cada frase.

## 2. Preguntas

Reúnen las 60 preguntas que dejó G2: 34 de la sección 9 del documento técnico y 26 de `anexos/50_t4_vacios.md`.

| # | Pregunta | Recomendación | Qué cubre |
|---|---|---|---|
| 1 | ¿Adopta el equipo esta regla para todo el sitio? «Las cifras no se usan para calificar a personas ni a establecimientos educacionales, para ordenarlos en una lista de posiciones ni para atribuir a un Servicio Local resultados anteriores a su traspaso» | Sí. Hoy lo dicen los registros solo para la lista de avances y alertas y para el traspaso | Los 12 campos «Qué no autoriza» y las preguntas 4 y 6 de la guía |
| 2 | ¿Esta frase dice la necesidad que atiende el sitio? «Ver en un solo lugar, y con las mismas reglas, cómo se reparten los estudiantes entre los niveles de logro del Simce, para reconocer avances y desafíos y orientar el apoyo» | Sí, o la frase que tú escribas. Es una propuesta: ningún registro la trae | Pregunta 1 de la guía |
| 3 | ¿El proyecto nació por iniciativa del Área de Monitoreo y Seguimiento? | Solo tú lo sabes. Sin respuesta, queda «No registrado» | Pregunta 3 del técnico |
| 4 | ¿Decimos que los umbrales de avances y alertas siguen el diseño común de los tres productos Simce del Área, y que no consta por qué son 20, 25 y 80? | Sí. Lo primero está en D37-9 | La justificación de D37-9 y la pregunta 3 de la guía |
| 5 | ¿Los otros 21 campos «No registrado» de las decisiones quedan así en el documento técnico, y se completan cuando se vuelva a tocar cada decisión? | Sí. No impiden usar ni mantener el proyecto | 8 «Cómo se ajusta», 5 «Qué se acepta a cambio», 3 «Alternativas descartadas», 3 «Pendiente derivado», 1 «Cómo se verifica» y 1 «Presentación asociada» |
| 6 | En la guía, ¿el apartado «Lo que no está resuelto» queda solo con lo que cambia la lectura de una cifra, sin las frases «No está registrado…»? | Sí. A un equipo directivo no le sirve saber qué falta en nuestros registros, y el documento técnico lo conserva | Pregunta 5 de las muestras de formato |
| 7 | ¿Son ciertas estas cinco? a) El sitio se actualiza cuando la Agencia publica una base nueva. b) La caracterización de Costa Central se actualiza una vez al año. c) La lista de los que no rinden el Simce la hace el Área y se revisa con cada Simce. d) El archivo de glosas se actualiza con cada base. e) El año en curso se escribe a mano para que una corrida no cambie según la fecha | Sí a la a) y a la e), que calzan con lo que hace el código. Las otras tres las sabes tú | Pregunta 2 de la guía y 4, 5, 9 y 10 del técnico |
| 8 | ¿«Motor de comparación Simce» es el único nombre visible, y `ESTADO.md` sigue sin fase? | Sí a las dos | Preguntas 1 y 2 del técnico |
| 9 | ¿Los otros documentos que contradicen al código se corrigen en una sesión de `slep_simce_adecuado`, y no en G3? | Sí. Son nueve textos por poner al día, y el histórico de Costa Central va con el grupo C de su triaje de auditorías, que ya lo tiene abierto y medido. La autoprueba del validador se corre solo cuando cambia el validador | Las 10 contradicciones y las preguntas 6, 7 y 8 del técnico |
| 10 | ¿Hay un caso real de uso del sitio que se pueda citar, por ejemplo en una reunión o en un plan? | Si no lo hay, la guía sigue diciendo que no está evaluado | Pregunta 5 de la guía |
| 11 | ¿Esperas a G3 para hacer push de `main`? | Sí. El repositorio es público: el push publica la guía sin aprobar. Ninguna otra sesión del proyecto debería hacer push antes | Publicación |

## 3. Correcciones que propone la sesión redactora

Entran a G3 si no dices lo contrario.

| # | Documento y sección | Cambio | Por qué |
|---|---|---|---|
| 1 | Guía, 6, «¿Por qué aparecen Servicios Locales que todavía no funcionan?» | «…porque le agregaba 37 territorios que nadie había pedido» pasa a «…porque, con el calendario de ese momento, le agregaba 37 territorios que nadie había pedido» | Dos líneas después la guía dice 34, que es la cifra de hoy |
| 2 | Guía, 4 | Agregar que cada nivel de logro lleva siempre el mismo color, y que el color de un territorio solo lo identifica | La guía no explica los colores; consta en D-color-nivel |
| 3 | Guía, 1 | El párrafo «Ningún documento del proyecto dice qué necesidad del servicio le dio origen…» se reemplaza por la respuesta 2 | Habla de nuestros registros y no del producto |
| 4 | Técnico, 9, D37-9, «Justificación» | Decir que sigue el diseño común de los tres productos Simce del Área | Está en el registro de la decisión y el documento lo daba por no registrado |
| 5 | Técnico, 8 y 13, histórico de Costa Central | Agregar el efecto medido: cambian 4 de 36 cifras de 4° básico, hasta 2,2 puntos | Hoy dice que falta la regla, y no cuánto importa |

## 4. Respuestas

Respondidas por el titular el 2026-12-23. No objetó las recomendaciones de las preguntas 1, 4, 5, 6, 8, 9 y 11; se aplican y las
confirma al aprobar `50_aprobacion_guia.md`.

| # | Respuesta |
|---|---|
| 2 | Con cambios: «se reparten» no es una forma respetuosa de hablar de las y los estudiantes. Pide «se distribuyen» como mínimo, una mejor redacción y que termine en «reconocer avances e identificar desafíos para orientar el apoyo de manera precisa y pertinente» |
| 3 | Iniciativa del Área, a partir de la demanda de otros equipos, que antes pedían esta información suelta |
| 7 | a) y e), sin objeción. c) La lista se desprende de los resultados que informa la Agencia: un establecimiento educacional que no viene es porque no rinde. d) Las glosas dependen de la Agencia. b) Sin respuesta: queda «No registrado» |
| 10 | Se presentó a todas las áreas del servicio, partiendo por las jefaturas de SATP y el equipo de mejora continua |
