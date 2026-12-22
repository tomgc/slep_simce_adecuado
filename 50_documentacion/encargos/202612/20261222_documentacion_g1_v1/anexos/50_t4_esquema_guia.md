# Esquema de la guía de uso de slep_simce_adecuado

Commit base `0aaabd0`; propuesta del 2026-12-22. Nada se redacta sobre este esquema hasta que el equipo lo apruebe (sección 5). La guía se genera después de la documentación técnica y se apoya en ella (pauta de guía, §2).

## 1. Identificación

- Proyecto: slep_simce_adecuado · Documento: guia_uso · Versión que se generará: v1
- Pauta usada: `pauta_guia_uso.md`, «**Versión 0.1.** Emitida el 2026-11-18 (sesión 2 de `sistema_documentacion_proyectos`); revisada el 2026-11-26 (sesión 3: nombre y lugar de la guía, DS3-6).»
- Tipo de proyecto (de la ficha de arranque): producto analitico, que la pauta (§3) llama «Producto analítico con lectores fuera del equipo autor» y al que exige la guía completa
- Lectores (de la ficha de arranque): territorial, institucional y pedagogico
- Producto documentado (de la ficha de arranque): «Reporte interactivo». Supuesto por confirmar: ese nombre cubre el sitio publicado completo, con sus dos páginas (el motor de comparación, que trae el panorama territorial y la pestaña «Avances y alertas», y la vista de trayectorias), y deja fuera el histórico de Costa Central. ¿Lo confirma el equipo, sí o no?

## 2. Secciones activas

| # | Sección | Exigida por el tipo | Predicado | Medición | Activa |
|---|---|---|---|---|---|
| 0 | En una página: qué es, para quién, qué permite y qué no | sí | Siempre | Sale de las secciones 1 a 8 de la guía; se redacta al final | sí |
| 1 | Presentación y propósito | sí | Siempre | Ficha de arranque, objetivo del backlog y `README.md`, presentes; ninguno declara la necesidad del servicio que atiende | sí |
| 2 | Comprender el proyecto | sí | Siempre | Técnico, secciones 1, 3 y 6, activas; el conjunto de datos es el de aprendizaje, por el objetivo del backlog, y los que faltan los nombra en parte el panel «Cómo usar esta lista» de `33_motor_template.html` | sí |
| 3 | Cómo llegó a ser lo que es y hacia dónde va | sí | Siempre | Técnico, sección 2, activa; seis momentos en `50_t3_etapas_hitos.md` | sí |
| 4 | Productos y capacidades | sí | Siempre | Técnico, sección 10, activa; exportables CSV, SVG y PNG en `33_motor_template.html`; la frecuencia de actualización consta para el directorio oficial, anual (`gobernanza_datos.md`, §6), y no para las dos páginas en `README.md`, `ESTADO.md` ni el traspaso v37 | sí |
| 5 | Comprender la información: ficha del dato | sí | Si el proyecto entrega indicadores | Se cumple: porcentaje por nivel de logro y percentil dentro del grupo (`README.md`, «Reglas de cálculo»); precisión y estabilidad, sin fuente: 0 líneas de `git grep -iE "psicom, error de medici, confiabilidad, validez"`, un patrón por término, en `README.md` y `activa/` | sí |
| 6 | Por qué se mide así: decisiones metodológicas | sí | Si el técnico tiene sección 9 activa | Se cumple: la sección 9 del técnico está activa (`50_t4_esquema_tecnico.md`) y 11 de sus 13 decisiones entran aquí | sí |
| 7 | Usar el proyecto | sí | Siempre | Ficha de arranque y técnico, sección 10, presentes; el Modelo de uso de datos no está en el repositorio, solo su resumen en cuatro pasos en el panel «Cómo usar esta lista» de `33_motor_template.html` | sí |
| 8 | Alcances y limitaciones | sí | Siempre | Técnico, secciones 3 y 13, activas; cláusulas «no autoriza» en las decisiones: 0 líneas (`git grep -iE "no autoriza"`), y las de `50_datos_versionados_autorizados.md` tratan del versionado de datos, no del uso; cautelas presentes en el producto (panel «Cómo usar esta lista») y en `README.md`, «Reglas de cálculo» | sí |
| 9 | Cadena de contribución | sí | Si la ficha de arranque declara una pregunta de aporte | Se cumple: `50_ficha_arranque.md` trae `pregunta_aporte`; ningún registro trae evidencia de sus eslabones | sí |
| 10 | Preguntas frecuentes, qué cambió en esta versión y referencias | sí | Siempre | Manifiesto (se crea en la generación) y técnico; «Primera versión», porque no hay guía previa (`50_t1_inventario_fuentes.md`) | sí |

## 3. Decisiones metodológicas seleccionadas

Las que el esquema técnico marca con «sí» en «Entra a la guía», en el orden propuesto para el lector. Cada una se encabezará con una pregunta en lenguaje llano.

| Orden | Identificador | Archivo | Qué cambia de la cifra | Entra a la guía |
|---|---|---|---|---|
| 1 | D36-1 | 20261109_decision_inclusion_resultados_simbologia.md | Universo: entra todo resultado cuyos tres porcentajes existen y suman entre 99 y 101, con o sin marca de la Agencia | sí |
| 2 | D37-7 | 20261217_decision_simbologia_2014.md | Clasificación: qué resultados de 2014 llevan el «‡» y cuáles quita la casilla | sí |
| 3 | D37-1 | 20261216_decision_directorio_slep_y_olas.md | Clasificación: a qué año de traspaso pertenece cada comuna, con las postergaciones incluidas | sí |
| 4 | D37-2 | 20261216_decision_directorio_slep_y_olas.md | Población: qué SLEP por traspasar aparecen en el motor | sí |
| 5 | D32-2 | 20260924_decision_datos_vista_trayectorias.md | Universo: qué establecimientos municipales forman el referente de la vista | sí |
| 6 | D35-1 | 20260924_decision_referente_traspasos.md | Presentación: el rótulo del referente dice su tamaño y cuántos tienen resultado, y una marca señala el año en que sale una ola | sí |
| 7 | D35-2 | 20260924_decision_referente_traspasos.md | Población: la vista suma los Servicios Locales de las olas 2027 a 2029, con itinerario previo al traspaso | sí |
| 8 | D37-5 | 20261216_decision_directorio_slep_y_olas.md | Clasificación: de dónde sale la ola de cada Servicio Local por traspasar | sí |
| 9 | D37-6 | 20261216_decision_directorio_slep_y_olas.md | Presentación: los establecimientos en comunas con traspaso postergado se nombran aparte | sí |
| 10 | D35-6 | 20260924_decision_referente_traspasos.md | Presentación: el signo «†» de una cifra de un solo establecimiento | sí |
| 11 | D37-9 | 20261218_decision_avances_y_alertas.md | Definición y umbral: percentil dentro del grupo socioeconómico y foco de apoyo bajo el percentil 20 en las dos pruebas | sí |

## 4. Etapas e hitos candidatos

Momentos candidatos para la línea de tiempo del lector, copiados de `50_t3_etapas_hitos.md`.

| # | Momento | Qué cambia para el lector | Fuente |
|---|---|---|---|
| 1 | El motor de comparación queda publicado | Cualquier persona puede comparar los resultados Simce por estándares de aprendizaje entre territorios, separados por grupo socioeconómico | [backlog 33] |
| 2 | Aparece el panorama territorial | Un territorio se puede mirar completo, con los cinco grupos socioeconómicos combinados y las dos pruebas lado a lado | [backlog 159] |
| 3 | Aparece la vista de trayectorias de los Servicios Locales | Se puede seguir a cada Servicio Local antes y después de su traspaso, junto a un referente de establecimientos municipales | [backlog 212] |
| 4 | Entran todos los resultados que publica la Agencia | Las cifras incluyen los resultados que la Agencia acompaña de simbología adicional, señalados con «‡», y el motor permite excluirlos | D36-1 [backlog 254] |
| 5 | El calendario de traspasos sale del directorio de Servicios Locales por comuna | El motor suma los Servicios Locales con traspaso en 2027, y la vista de trayectorias agrupa a los siguientes por año de traspaso y nombra aparte a las comunas que lo postergaron | D37-1, D37-5 y D37-6 [backlog 267] |
| 6 | Se agrega la pestaña «Avances y alertas» | Se puede ver qué establecimientos avanzaron y cuáles requieren apoyo, según su posición entre los del país de su mismo grupo socioeconómico | D37-9 [backlog 279] |

## 5. Aprobación del equipo

- Estado: aprobado por el titular
- Fecha y cambios pedidos: 2026-12-22, con estas respuestas a las preguntas de «Hallazgos»:
  - «Reporte interactivo» cubre las dos páginas del sitio y deja fuera el histórico de Costa Central: sí.
  - Las 11 decisiones de la sección 6 y su orden: sí.
  - D37-1, D37-2 y D37-5 van en una sola ficha del lector, en el lugar de D37-1: sí. La sección 6 queda con 9 fichas para las 11 decisiones.
  - El desglose en tres niveles de logro como séptimo momento: no. Quedan los seis momentos.
  - Fuente sobre la precisión del Simce para la sección 5: el equipo no la aporta en esta versión; el apartado dice que no está registrada.
  - Qué decide cada nivel y en qué instrumento: el equipo no lo aporta en esta versión; la sección 7 usa lo que ofrece la pauta como ejemplo.
  - La guía cita «crítica» entre comillas, como nombre propio de una prioridad del producto: sí.

## Hallazgos

Secciones que saldrán débiles por falta de fuente:

- Sección 1: la ficha y el `README.md` dicen qué hace el producto, y no qué necesidad del servicio atiende.
- Sección 5: ningún registro del proyecto trata la precisión ni la estabilidad del indicador; la única cautela escrita es la del panel «Cómo usar esta lista» (posición dentro del grupo, no diferencia significativa; cursos pequeños). `20261218_decision_avances_y_alertas.md`, «Riesgos», deja además sin verificar el primer año de los estándares de 4° básico actualizados en 2019.
- Sección 7: qué puede decidir cada nivel y en qué instrumento se recoge no está en ningún registro; el panel del producto nombra solo el PME y la planificación del Servicio. El libro del Modelo tampoco está en la carpeta de referencias del sistema (pauta de guía, encabezado).
- Sección 9: la pregunta de aporte está declarada, pero ningún registro trae evidencia: los eslabones que no se demuestren saldrán como «no evaluado».

Preguntas cerradas para el equipo al aprobar:

- ¿«Reporte interactivo» cubre las dos páginas del sitio y deja fuera el histórico de Costa Central, sí o no?
- ¿Se aprueban las 11 decisiones de la sección 6 y su orden, sí o no? Quedan solo en el técnico D32-3 (redondeo) y D35-4 (conteo por ola, que el lector ve a través de D37-6).
- ¿Pueden D37-1, D37-2 y D37-5 ir en una sola ficha del lector («¿Cuándo se traspasa cada Servicio Local?»), sí o no? La pauta pide una ficha por decisión y las tres comparten fuente.
- ¿Entra el desglose en tres niveles de logro como séptimo momento, sí o no?
- ¿Aporta el equipo un texto o una fuente sobre la precisión del Simce para la sección 5, sí o no? Si no, el apartado dirá que no está registrado.
- ¿Aporta el equipo qué decide cada nivel (territorial, institucional, pedagógico) y en qué instrumento, sí o no? Si no, la sección 7 usa solo lo que ofrece la pauta como ejemplo.

Lo que la pauta o la plantilla no previeron:

- La pauta de guía prohíbe los rótulos de juicio como «crítico» (§1, regla 4), y el producto publicado llama «crítica» a una de sus prioridades de alerta (D37-9). La guía tendrá que nombrarla como la ve el lector: ¿la cita como nombre propio del producto, sí o no?
- La pauta (§1, regla 2) no deja nombrar establecimientos, y la pestaña «Avances y alertas» los lista por su nombre (D-nombres): la guía la describe sin mostrar una lista real.
- La plantilla prevé los momentos como lista dentro del esquema técnico; aquí van en el esquema de la guía como tabla.
