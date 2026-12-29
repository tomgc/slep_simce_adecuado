# Evaluación: documentacion_g2_v1

(fuente: `50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md` leído completo, 659 líneas, commit `docs(log)` `16982a7`; los dos documentos, los vacíos, la verificación y el control de gobernanza, leídos completos)

Sesión redactora del 2026-12-23 (sesión 8 de `sistema_documentacion_proyectos`). El encargo se cumplió: las siete tareas terminaron, FASE R dio APROBADO CON ADVERTENCIAS (0/43/2, con los 43 REPARA corregidos), los ocho invariantes pasaron y la ficha validó en el segundo intento (fuente: bloque J y FASE R del log). La propuesta base está lista para que la revise el equipo, y nada se publicó.

**Las correcciones de FASE R, que el log pide verificar.** Se abrió la fuente de una muestra: la razón del límite de D37-2 está en los comentarios del paso 30; el contraste de 2,14:1 de D35-6, en la plantilla del motor; M14, M15 y M16 comprueban lo que ahora dice el documento; las alternativas de D35-4 y D37-1 están en sus registros; la huella se comprueba en `VENDOR_JS`, y D3 y pako se leen sin ella; y el archivo de excepciones trae cinco filas. Todas coinciden. El resto de las 43 no se volvió a abrir.

**Lo que el log no vio.**

- La pregunta sobre los umbrales de «Avances y alertas» tiene parte de su respuesta en D37-9: sigue el diseño común de los tres productos Simce del Área, con su implementación de referencia en `slep_categoria_desempeno`. Es otro vacío declarado de más. Por qué son 20, 25 y 80 sí queda sin registro.
- La pregunta sobre el histórico de Costa Central tiene respuesta medida: sin la regla de D36-1 entran 45 de sus 1.148 filas con los tres porcentajes en 0, y cambian 4 de 36 cifras de 4° básico (2023: Lectura de 30,5% a 32,7% y Matemática de 13,2% a 14,0%; 2024: Lectura de 34,4% a 36,3% y Matemática de 14,4% a 15,2%) (fuente: recuento sobre `simce_rbd.parquet` en esta sesión). Coincide con la medición del grupo C de `50_triaje_auditorias.md`, de la sesión 38, que ya lo tiene abierto.
- La guía dice que sumar los Servicios Locales por traspasar agregaba 37 territorios al motor y, dos líneas después, que son 34. Las dos cifras son correctas en su fecha, y el lector no tiene cómo saberlo.
- Sesenta preguntas sueltas son demasiadas para quien revisa. Se agrupan en once, cada una con su respuesta recomendada, en `50_revision_equipo.md`.

**Prueba con los bancos de preguntas** (`sistema/bancos_preguntas/`, 0.1). La hizo la sesión redactora, que conoce el proyecto: no reemplaza a un lector de fuera.

- Documento técnico: `preguntas: 17 | responde: 14 | a_medias: 2 | no_consta: 1 | no_responde: 0 | no_aplica: 0`. A medias, T-07 (no trae la dirección de descarga del directorio oficial) y T-13 (dice cómo sumar un año, y no un indicador). No consta, T-10 (cómo se ajusta la mayoría de las decisiones).
- Guía: `preguntas: 19 | responde: 13 | a_medias: 2 | no_consta: 4 | no_responde: 0 | entendio_otra_cosa: 0 | no_aplica: 0`. A medias, L-01 (dice para quién es, sin una situación concreta) y L-05 (no explica los colores). No consta, L-02 (cada cuánto se actualiza), L-07 (qué tamaño de cambio importa), L-14 y L-16 (qué decide cada nivel).

**Defectos del encargo.** DE-01 es del redactor: el contrato de los revisores nombraba un solo esquema. EP-18 también: ninguna tarea medía la privacidad de los anexos que creaba, y la falla se vio recién en FASE R. Y los ocho campos «No registrado» de más nacen de T1, que pedía anotar lo que «el registro no trae» sin pedir que se buscara en los traspasos ni en los comentarios del código. Las seis relecturas tardías tienen su regla escrita en el encargo, y no bastó: hace falta que la primera acción después de una compactación sea esa relectura.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DE-01 | confirma | encargo | texto_instalado_impreciso | tecnico | otro | checklist | cada término del contrato nombra su archivo, y los lotes de la guía llevan su esquema |
| DP-01 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | el control de alcance basta antes de cada commit y en FASE R |
| DP-02 | confirma | protocolo | costo_desproporcionado | no_aplica | otro | revision_regla | los insumos bastan en FASE 0 y en FASE R si ninguna otra sesión los escribe |
| EP-18 | corrige | encargo | costo_desproporcionado | simulacion | otro | checklist | la privacidad de un anexo se mide en la tarea que lo crea |
