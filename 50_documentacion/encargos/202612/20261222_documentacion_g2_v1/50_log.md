---
expediente: 50_documentacion/encargos/202612/20261222_documentacion_g2_v1
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "3c7a90089c748e8707acb4b575cfbf80"
origen: 50_documentacion/encargos/202612/20261222_documentacion_g1_v1
inicio: 2026-12-22T14:56:01-03:00
fin: 2026-12-22T17:27:57-03:00
hash_inicial: "5339672"
hash_final: "1af7c30"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 2, bloquea: 2, corregir: 41, menor: 18, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 7, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 43, advierte: 2, reparados: 1}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 21, encargo: 1, protocolo: 2, entorno: 1}
dudas_abiertas: 1
intervenciones_humanas: 0
compactaciones_contexto: {n: 7, fases: [T1, T1, T2, T2, T5, T5, R]}
subagentes: {opus: 8, intermedios: 0}
ejecucion: {celda: C-COD, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 152, espera_humana_min: no_medible, duracion_activa_min: no_medible, desvio_estimacion: no_medible}
push: "no"
---

# Log · documentacion_g2_v1

- **Meta:** entregar la propuesta base de la documentación técnica y de la guía de uso de `slep_simce_adecuado`, según los esquemas aprobados el 2026-12-22, con su respaldo, su lista de vacíos, su verificación independiente y su manifiesto; sin tocar registros ni código y sin push.
- **Fecha:** 2026-12-22T14:56:01-03:00
- **Repo y rama:** slep_simce_adecuado, `main`
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261222_documentacion_g2_v1`
- **ORIGEN:** `50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
- **ENTORNO:** Claude Code en la estación Windows del titular (herramienta de shell: Git Bash), atendido, lanzado con `claude --model claude-opus-5-6 --effort high` desde la raíz del repo.
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes tope 4 simultáneos (0 que escriben), total 10; juicio claude-opus-5-6 high; mecánicos claude-opus-5-6 high
- **ESTIMACIÓN:** sin base (n < 5)
- **Orquestación real:** secuencial; 8 subagentes usados, de 10, todos de lectura en T5
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C3, C6); el detalle, en el anexo del encargo.
- **Grafo:** T1 es independiente; T2 requiere T1; T3 requiere T2; T4 requiere T2 y T3; T5 requiere T4; T6 requiere T3; T7 requiere T5 y T6. Orden: T1 a T7.
- **Concurrencia:** subagentes solo en T5, de lectura, en dos olas de 4.
- **Topes:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria.

## J. Juicio
- Meta y resultado: entregar la propuesta base de la documentación técnica y de la guía de uso, con respaldo, vacíos, verificación y manifiesto → cumplida.
- Estado por tarea: T1 completada (56 fichas); T2 completada (3a6e8fb); T3 completada (ad8b755); T4 completada (respaldo y vacíos); T5 completada (8 lotes revisados); T6 completada (12 reglas); T7 completada (2 manifiestos).
- Commits: 3 en 5339672..1af7c30 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 1 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/43/2; reparados 1 (43 hallazgos); abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 2; BLOQUEA/CORREGIR/MENOR = 2/41/18; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: técnico, 1439 líneas, 781 afirmaciones, 5 inferencias, 18 scripts y 13 decisiones con ficha, 34 vacíos; guía, 449 líneas, 199 afirmaciones, 0 inferencias, 2 fichas del dato, 9 fichas de decisión; verificación, 8 lotes, 49 discrepancias, 39 confirmadas.
- Decisiones autónomas de mayor riesgo: la frase de la guía sobre no usar el producto para calificar va como pregunta al equipo (alternativa: quitarla); solo las funciones compartidas y las que implementan una decisión llevan apartado propio (alternativa: uno por función); la guía cita directamente las páginas del producto donde el técnico no trae la cautela (alternativa: dejarla fuera).
- Desviaciones respecto del encargo: seis relecturas tardías después de una compactación (EP-04, EP-05, EP-09, EP-15, EP-16 y EP-20); dos escrituras en el log desde la shell (EP-02 y EP-14); lecturas agrupadas (EP-01, EP-06 y EP-08).
- Calidad del encargo: 1 defecto (texto_instalado_impreciso); escapo_a: tecnico (DE-01).
- Dudas abiertas: 1, que reúne 60 preguntas; las 3 más bloqueantes: ¿adopta el equipo como regla que el producto no se use para calificar a personas ni a establecimientos educacionales?; ¿el histórico de Costa Central debe aplicar la misma regla de filas que el motor?; ¿puede el equipo escribir, en una oración, la necesidad del servicio que atiende el sitio?
- Errores propios: 21 registrados (4.1); los que costaron más de un turno: EP-09, EP-11, EP-12, EP-18, EP-19 y EP-21.
- Qué debe verificar el revisor por sí mismo: las 43 correcciones de FASE R, que revisó solo quien las escribió, porque los revisores independientes leyeron la versión anterior; y si la guía se entiende para un lector del servicio.
- No publicado / queda al usuario: push de los commits; revisar los dos documentos; `<TMP>`.
- Ejecución: celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes Opus 8, intermedios 0 (de 10, de lectura); estimado sin base; duración 02:32 (ficha; activa no_medible); compactaciones de contexto 7.

## Registro por fase

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-22T14:56:01-03:00
dato: versión de Claude Code 2.1.355, criterio 2.1.354 o posterior: cumple (escrito después: arranque)
dato: llamada del testigo: tmp_nuevo: 0 / slep_simce_adecuado / raiz: 0 (escrito después: arranque)
dato: testigo de permisos: escrito, leído y editado en <TMP>; la habilidad de <SISTEMA> se leyó entera, 135 líneas (escrito después: arranque)
dato: lecturas previas: un `ls -laR` de la carpeta del expediente seguido del `cat` del encargo, en una sola llamada y antes de conocer la regla de una orden por llamada (escrito después: arranque)
dato: 50_crear_log.sh: log: creado / repo: slep_simce_adecuado (escrito después: arranque)
medir: `cat 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_contrato_verificador.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_crear_log.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_fuentes.txt 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_log_plantilla.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_medir.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_rederivar.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_g2.R 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_partida.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_verificar_log.sh | md5sum | cut -c1-32`
esperado: 390c559d0232ee03f74d2b49128b7d27
obtenido: 390c559d0232ee03f74d2b49128b7d27
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_partida.sh`
esperado: g1_en_la_historia: si / cambios_desde_g1: 0 / detras_de_origin: 0 / rama: main / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / documentos_previos: 0 / datos_versionados: 28
obtenido: g1_en_la_historia: si / cambios_desde_g1: 0 / detras_de_origin: 0 / rama: main / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / documentos_previos: 0 / datos_versionados: 28
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4 / g1: iguales 7 de 7
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4 / g1: iguales 7 de 7
medir: `basename "$(git remote get-url origin)" .git`
esperado: slep_simce_adecuado
obtenido: slep_simce_adecuado
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno_esperado.txt 2>&1 | tr -d "\r" > 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno.txt; grep -E "^(difiere|comparadas)" 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno.txt`
esperado: comparadas: 10 | difieren: 0
obtenido: comparadas: 10 | difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh autoverificacion`
esperado: codigo: 0 / pautas: 2 | coherentes: 2
obtenido: codigo: 0 / pautas: 2 | coherentes: 2
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh universo`
esperado: universo: scripts 18, fuentes 56, fuentes_sin_archivo 0, libro 53, sin_registro 74, seleccionadas 13, en_la_guia 11, cambios 285, sesiones 37 / aprobacion: libro confirmado con cambios; técnico aprobado por el titular; guía aprobado por el titular
obtenido: universo: scripts 18, fuentes 56, fuentes_sin_archivo 0, libro 53, sin_registro 74, seleccionadas 13, en_la_guia 11, cambios 285, sesiones 37 / aprobacion: libro confirmado con cambios; técnico aprobado por el titular; guía aprobado por el titular
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `git diff --cached --name-only | wc -l | tr -d " "`
esperado: 22
obtenido: 22
medir: `git log -1 --format=%s`
esperado: docs(encargo): documentacion_g2_v1
obtenido: docs(encargo): documentacion_g2_v1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh atribucion`
esperado: c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si
obtenido: c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si
dato: claude: 2.1.355; var.CLAUDE_CODE_SUBAGENT_MODEL: ausente (de anexos/50_0_entorno.txt)
dato: encargo_md5 3c7a90089c748e8707acb4b575cfbf80 (md5sum de 50_encargo.md)
dato: hash_inicial 5339672 (git rev-parse --short HEAD)
Estado: completada
Commits: 5339672 docs(encargo): documentacion_g2_v1
Cambios sustantivos: se commitearon el encargo, las quince piezas, los dos archivos de esta fase y los cuatro de G1 que la sesión redactora dejó sin commitear
Verificación: H1 a H7 coinciden; privacidad en 0 con calibraciones 6 de 6; 22 archivos en el commit; sin atribución
Alcance: encargo con md5 3c7a90089c748e8707acb4b575cfbf80; el control de alcance corre desde T1
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01, EP-02
- EP-01 (lectura_agrupada): el listado de la carpeta y la lectura del encargo fueron en una sola llamada, antes de conocer la regla.
- EP-02 (edicion_del_log): dos claves de la ficha se completaron con `sed` y no con la herramienta de edición.
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T14:57:32-03:00

### FASE T1: lectura, una ficha por fuente

dato: inicio 2026-12-22T14:57:47-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas g1`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / g1: iguales 7 de 7
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / g1: iguales 7 de 7
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh esqueleto`
esperado: esqueleto: archivos_creados 3, fichas 56
obtenido: esqueleto: archivos_creados 3, fichas 56
dato: compactación de contexto n.º 1, con once fichas escritas; §0, §2, §3, §7.1, T1 y el final del log se releyeron después
dato: EP-03 (lectura_fuera_de_insumos): un recuento de líneas sobre los `.md` de la carpeta activa contó también las del archivo de la otra sesión; no se leyó su contenido ni se modificó
dato: EP-04 (relectura_tarde): tras la compactación se escribieron las fichas 12 a 16 antes de releer el encargo; la relectura no encontró nada que las cambie
dato: compactación de contexto n.º 2, con 41 fichas escritas; §0, §2, §3, §7.1, T1 y el final del log se releyeron después de la ficha 48
dato: EP-05 (relectura_tarde, reincidencia de EP-04): tras la compactación n.º 2 se escribieron las fichas 42 a 48 antes de releer el encargo; la relectura no encontró nada que las cambie
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh fichas`
esperado: fichas: fichas 56, sin_ficha 0, repetidas 0, huella_distinta 0, lectura_incompleta 0, pendientes 0, sin_hechos 0, hecho_invalido 0
obtenido: fichas: fichas 56, sin_ficha 0, repetidas 0, huella_distinta 0, lectura_incompleta 0, pendientes 0, sin_hechos 0, hecho_invalido 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: sin_cambio / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: sin_cambio / c1_calibracion: 1
dato: EP-06 (fichas_agrupadas): las fuentes 51 y 52 se leyeron en llamadas paralelas y sus fichas se escribieron después de las dos lecturas
dato: EP-07 (lectura_de_mas): el tramo leído de la primera auditoría externa pasó de su encabezado e incluyó un grupo de decisión; no se transcribió nada de él

Estado: completada
Commits: ninguno
Cambios sustantivos: 56 fuentes leídas según su modo y una ficha por fuente, en tres archivos de `anexos/`, con sus contradicciones y vacíos
Verificación: la sonda `fichas` coincide (56 completas, sin huella distinta ni lectura incompleta)
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-03, EP-04, EP-05, EP-06, EP-07
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: las contradicciones entre registros quedan en las fichas y pasan a la lista de vacíos (T4) las que tiene que resolver el titular
dato: fin 2026-12-22T15:10:00-03:00

### FASE T2: documentación técnica

dato: inicio 2026-12-22T15:10:00-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad g1`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7
dato: compactación de contexto n.º 3, sin ninguna línea del documento técnico escrita; §0, §2, §3, §7.1, T2 y el final del log se releyeron antes de escribir
dato: compactación de contexto n.º 4, con las secciones 1 a 7 escritas; §0, §2, §3, §7.1, T2 y el final del log se releyeron después de escribir las secciones 8 a 15 y la 0
dato: EP-08 (lectura_agrupada, reincidencia de EP-01): varias lecturas del código y dos sondas fueron encadenadas en una sola llamada
dato: EP-09 (relectura_tarde, reincidencia de EP-04 y EP-05): tras la compactación n.º 4 se escribieron las secciones 8 a 15 y la 0 antes de releer el encargo; la relectura encontró dos cosas que corregir, y se corrigieron: el número de hallazgos de las dos auditorías, que §2 (g) no admite, y la fecha de las cifras de composición de D35-1
dato: EP-10 (temporal_fuera_de_lugar): una comparación de la lista de paquetes dejó dos archivos en la carpeta temporal general y no en la del encargo; traen solo nombres y versiones de paquetes, y no se borraron
dato: medido `git ls-files tests`: sin líneas
dato: medido `git log -1 --format=%h a0403e7`: a0403e7
dato: medido `git grep -niE exportar -- 30_procesamiento/36_trayectorias_template.html`: sin líneas
dato: medido `git grep -niE descargar -- 30_procesamiento/36_trayectorias_template.html`: sin líneas
dato: medido `git grep -nE glosas_simce_consolidado -- 10_utils 30_procesamiento`: sin líneas
dato: medido `git grep -niE "a pedido de" -- 50_documentacion/activa 10_utils 30_procesamiento README.md`: 1 línea, el punto 118 del backlog, que trata de la suite y no del origen del proyecto
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh indice`
esperado: indice: filas 127, con_registro 53, sin_registro 74
obtenido: indice: filas 127, con_registro 53, sin_registro 74
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh tecnico`
esperado: tecnico: secciones 0 a 15, vacias 0, anexos 5, etapas iguales, bloques_linea_de_tiempo 4, diagramas uno en 3 y uno en 7, scripts_sin_ficha 0, fichas_sin_tabla 0, fichas_de_mas 0, decisiones iguales, ficha_incompleta 0, vacios iguales, indice igual, sin_cita 0, cita_invalida 0, prohibidos 0
obtenido: tecnico: secciones 0 a 15, vacias 0, anexos 5, etapas iguales, bloques_linea_de_tiempo 4, diagramas uno en 3 y uno en 7, scripts_sin_ficha 0, fichas_sin_tabla 0, fichas_de_mas 0, decisiones iguales, ficha_incompleta 0, vacios iguales, indice igual, sin_cita 0, cita_invalida 0, prohibidos 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh secciones_tecnico`
esperado: codigo: 0 / exigidas: 16 | presentes: 16 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
obtenido: codigo: 0 / exigidas: 16 | presentes: 16 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh rutas`
esperado: rutas: citadas <n>, faltan_sin_explicar 0
obtenido: rutas: citadas 122, faltan_sin_explicar 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/activa/documentacion_tecnica_v1.md`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: sin_cambio / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: sin_cambio / c1_calibracion: 1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh rutas`
esperado: rutas: citadas 122, faltan_sin_explicar 0
obtenido: rutas: citadas 122, faltan_sin_explicar 0
medir: `git diff --cached --name-only`
esperado: 50_documentacion/activa/documentacion_tecnica_v1.md
obtenido: 50_documentacion/activa/documentacion_tecnica_v1.md
medir: `git log -1 --format=%s`
esperado: docs(documentacion): propuesta base de la documentacion tecnica v1
obtenido: docs(documentacion): propuesta base de la documentacion tecnica v1
dato: EP-11 (esperado_sin_valor): la primera medición de `rutas` llevó el marcador de la plantilla en vez del número y no coincidió; se repitió con el valor que da la pieza, como pide §0.1
dato: EP-12 (pauta_no_releida): antes de las secciones 8 a 15 no se releyó su apartado de la §5 de la pauta; se releyó después del commit y ninguna sección quedó sin su contenido mínimo

Estado: completada
Commits: 3a6e8fb docs(documentacion): propuesta base de la documentacion tecnica v1
Cambios sustantivos: documento técnico v1 completo, con sus 16 secciones, 21 fichas de scripts y plantillas, 13 fichas de decisión, su lista de vacíos y el índice de 127 decisiones
Verificación: índice, forma y citas, secciones, rutas (122 citadas) y privacidad coinciden; la primera medición de rutas no coincidió por EP-11
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: apartado propio solo para las funciones compartidas y las que implementan una decisión; las internas se listan en la tabla de su script (alternativa: un apartado por función; reversible)
Errores propios: EP-08, EP-09, EP-10, EP-11, EP-12
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: los campos no registrados de la sección 9 quedan como preguntas en su lista de vacíos y pasan a T4
dato: fin 2026-12-22T15:22:40-03:00

### FASE T3: guía de uso

dato: inicio 2026-12-22T15:23:03-03:00
dato: EP-13 (seccion_abierta_tarde): la medición de insumos de T3 corrió antes de abrir su sección; el encabezado se puso después, delante de ella, sin cambiar sus líneas
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad g1`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh guia`
esperado: guia: secciones 0 a 10, vacias 0, aprobaciones 1, 6, 7 y 9, diagramas uno en 2, momentos 6, fichas_del_dato 2, dato_incompleto 0, fichas_de_decision 9, decision_incompleta 0, decisiones iguales, apartados_de_uso 7, ejemplo rotulado, eslabones con grado, apartados_finales 3, sin_marca 0, marca_repetida 0, prohibidos 0
obtenido: guia: secciones 0 a 10, vacias 0, aprobaciones 1, 6, 7 y 9, diagramas uno en 2, momentos 6, fichas_del_dato 2, dato_incompleto 0, fichas_de_decision 9, decision_incompleta 0, decisiones iguales, apartados_de_uso 7, ejemplo rotulado, eslabones con grado, apartados_finales 3, sin_marca 0, marca_repetida 0, prohibidos 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh secciones_guia`
esperado: codigo: 0 / exigidas: 11 | presentes: 11 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
obtenido: codigo: 0 / exigidas: 11 | presentes: 11 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo_guia`
esperado: respaldo_guia: filas 199, marcas_sin_fila 0, filas_sin_marca 0, repetidas 0, seccion_distinta 0, fuera_de_lista 0, inferencia_con_una_fuente 0, fuente_invalida 0, inferencias 0, sin_fuente 0
obtenido: respaldo_guia: filas 199, marcas_sin_fila 0, filas_sin_marca 0, repetidas 0, seccion_distinta 0, fuera_de_lista 0, inferencia_con_una_fuente 0, fuente_invalida 0, inferencias 0, sin_fuente 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/activa/guia_uso_v1.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_t4_respaldo_guia.md`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
medir: `git diff --cached --name-only`
esperado: 50_documentacion/activa/50_excepciones_estructura.md / 50_documentacion/activa/guia_uso_v1.md
obtenido: 50_documentacion/activa/50_excepciones_estructura.md / 50_documentacion/activa/guia_uso_v1.md
medir: `git log -1 --format=%s`
esperado: docs(documentacion): propuesta base de la guia de uso v1
obtenido: docs(documentacion): propuesta base de la guia de uso v1

Estado: completada
Commits: ad8b755 docs(documentacion): propuesta base de la guia de uso v1
Cambios sustantivos: guía de uso v1 completa, con sus 11 secciones, dos fichas del dato, nueve fichas de decisión y un ejemplo ficticio; su respaldo, con 199 filas; y dos filas en el archivo de excepciones de estructura
Verificación: forma y texto, secciones, respaldo y privacidad coinciden a la primera
Alcance: el control de alcance coincide, con las dos filas agregadas; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: la guía cita la cautela y las fuentes de triangulación directamente de las páginas del producto cuando el documento técnico no las trae, como admite §5, T3, sección 8 (alternativa: dejarlas fuera; reversible)
Errores propios: EP-13
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: el documento técnico cuenta tres excepciones de estructura, que son las del commit base; con las dos filas de esta tarea el archivo trae cinco, y se resuelve en FASE R
dato: fin 2026-12-22T15:28:43-03:00

### FASE T4: respaldo del documento técnico y vacíos

dato: inicio 2026-12-22T15:28:43-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh plantillas`
esperado: plantillas: iguales 3 de 3
obtenido: plantillas: iguales 3 de 3
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo`
esperado: respaldo: filas 774, inferencias 5, hipotesis 0, sin_fuente 0
obtenido: respaldo: filas 774, inferencias 5, hipotesis 0, sin_fuente 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh vacios`
esperado: vacios: apartados 3, preguntas 23, celda_vacia 0, sin_pregunta 0
obtenido: vacios: apartados 3, preguntas 23, celda_vacia 0, sin_pregunta 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
dato: antes de fijar el respaldo se corrigieron en el documento técnico cuatro unidades que unían dos registros sin decirlo (ahora llevan «(inferencia)») y una a la que le faltaba la cita del objetivo del backlog; entran al inventario de FASE R como REPARA ya corregido

Estado: completada
Commits: ninguno
Cambios sustantivos: respaldo del técnico derivado de sus citas (774 filas) y lista de vacíos con 23 preguntas, además de las 42 de la sección 9; cinco correcciones en el documento técnico, que viajan en el commit de FASE R
Verificación: respaldo y vacíos coinciden; la sonda del técnico, repetida tras las correcciones, da el mismo resultado que en T2
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: las contradicciones que el código resuelve por sí solo (un comentario desfasado) no van a la lista, para que el titular reciba solo las que piden decidir (alternativa: listarlas todas; reversible)
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T15:29:59-03:00

### FASE T5: verificación independiente

dato: inicio 2026-12-22T15:29:59-03:00
dato: EP-14 (edicion_del_log, reincidencia de EP-02): el cierre de T4 y la apertura de T5 se anexaron con una orden de la shell y no con la herramienta de edición; el texto quedó completo y al final
medir: `md5sum 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_t4_respaldo_tecnico.md | cut -c1-32`
esperado: huella del respaldo que se verifica
obtenido: ae26943ae3f8d78ff7cee7f4b070a180
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh lotes`
esperado: ocho lotes, sus filas y sus plantados
obtenido: lotes: lotes 8, filas 824, plantados 7 / tamaños: 105, 87, 90, 91, 94, 158, 67, 132
dato: compactación de contexto n.º 5, con los ocho lotes generados y ningún revisor lanzado
dato: EP-15 (relectura_tarde, reincidencia de EP-04, EP-05 y EP-09): las dos olas de revisores se lanzaron, y las lecturas de T6 se empezaron, antes de releer §0, §2, §3, §7.1 y T5; al releerlas, el tipo de revisor, el texto entregado y el tamaño de las olas son los que pide la tarea
dato: primera ola terminada (lotes 1 a 4), con sus respuestas guardadas literales antes de lanzar la segunda (lotes 5 a 8)
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh verificacion`
esperado: verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias 49, fuera_de_lista 0, confirmadas 39
obtenido: verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias 49, fuera_de_lista 0, confirmadas 39
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
dato: segunda ola terminada (lotes 5 a 8), con sus respuestas guardadas literales; los siete revisores con una afirmación plantada la vieron, y ninguno necesitó reintento
dato: DE-01 (contrato_nombra_un_solo_esquema): el contrato de los revisores dice que «esquema aprobado» es el del técnico, y en la guía es el de la guía; de ahí salen ocho de las diez discrepancias descartadas
dato: FE-01 (limite_de_uso): el límite de uso de la cuenta interrumpió la sesión entre las dos olas; el trabajo siguió donde estaba, sin perder respuestas

Estado: completada
Commits: ninguno
Cambios sustantivos: informe de verificación con 49 discrepancias, 39 confirmadas y 10 descartadas; 38 van a FASE R y una al equipo
Verificación: la sonda del informe coincide; plantado_no_visto 0
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 8 (lectura, claude-opus-5-6 heredado del orquestador, esfuerzo heredado, sin declararlos), en dos olas de cuatro
Bugs: ninguno
Decisiones autónomas: G-151 va al equipo y no a FASE R, porque adoptar una regla de uso del producto pide criterio (alternativa: quitar la frase; reversible)
Errores propios: EP-14, EP-15
Defectos del encargo: DE-01
Fricciones de entorno: FE-01
Intervenciones humanas: ninguna
Dudas: ¿adopta el equipo como regla que el producto no se use para calificar a personas ni a establecimientos educacionales?
dato: fin 2026-12-22T17:16:25-03:00

### FASE T6: control de gobernanza

dato: inicio 2026-12-22T17:16:25-03:00
dato: la lectura de la política, del documento de gobernanza y de los dos documentos completos se hizo mientras corrían los revisores de T5
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh gobernanza`
esperado: gobernanza: reglas 12 o más, celda_vacia 0, fuera_de_lista 0, hallazgos 2
obtenido: gobernanza: reglas 12 o más, celda_vacia 0, fuera_de_lista 0, hallazgos 2
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1

Estado: completada
Commits: ninguno
Cambios sustantivos: control de gobernanza con doce reglas; diez se cumplen y dos traen un hallazgo de forma, que va a FASE R
Verificación: la sonda del control coincide; ningún dato personal expuesto en los dos documentos
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: el nombre de un botón del producto, citado entre comillas, no cuenta como primera mención incompleta del término (alternativa: contarlo; reversible)
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T17:17:19-03:00

### FASE T7: manifiestos de la propuesta base

dato: inicio 2026-12-22T17:17:19-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas utilidad`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh manifiesto`
esperado: manifiesto: tecnico 60 fuentes, guia 4 fuentes
obtenido: manifiesto: tecnico 60 fuentes, guia 4 fuentes
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_tecnico`
esperado: codigo: 0 / fuentes: 60 | iguales: 60 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 60 | iguales: 60 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_guia`
esperado: codigo: 0 / fuentes: 4 | iguales: 4 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 4 | iguales: 4 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1

Estado: completada
Commits: ninguno
Cambios sustantivos: los dos manifiestos, con 60 fuentes el técnico y 4 la guía; se vuelven a escribir en FASE R si cambia un documento
Verificación: los insumos, la escritura y las huellas de los dos manifiestos coinciden
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T17:17:47-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-22T17:17:47-03:00
dato: inventario `50_r_inventario.txt`, 80 filas, md5 cddd73d4284eaa99e5ddba278508ef9b, escrito antes de auditar
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_rederivar.sh`
esperado: fichas_y_fuentes: 56 56 / scripts_y_fichas: 18 18 / decisiones_y_fichas: 13 13 / campos_no_registrados_y_preguntas: 42 42 / indice: 127 / marcas_y_filas: 199 199 / decisiones_en_la_guia: 11 / aprobaciones: 4
obtenido: fichas_y_fuentes: 56 56 / scripts_y_fichas: 18 18 / decisiones_y_fichas: 13 13 / campos_no_registrados_y_preguntas: 42 42 / indice: 127 / marcas_y_filas: 199 199 / decisiones_en_la_guia: 11 / aprobaciones: 4
dato: compactación de contexto n.º 6, ocurrida en T5, con las ocho respuestas guardadas y el informe sin escribir
dato: EP-16 (relectura_tarde, reincidencia de EP-04, EP-05, EP-09 y EP-15): después de la compactación n.º 6 se cerraron T5, T6 y T7 y se abrió FASE R sin releer §0, §2, §3 y §7.1; se releyeron al empezar la auditoría de las decisiones, y lo escrito en esas tres tareas cumple lo que piden
dato: EP-17 (reporte_adelantado): en T5 se informó al titular que los dos documentos ya estaban releídos para gobernanza cuando faltaba parte del técnico; se corrigió en el mismo turno y la lectura se completó antes de escribir T6
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh tecnico`
esperado: tecnico: secciones 0 a 15, vacias 0, anexos 5, etapas iguales, bloques_linea_de_tiempo 4, diagramas uno en 3 y uno en 7, scripts_sin_ficha 0, fichas_sin_tabla 0, fichas_de_mas 0, decisiones iguales, ficha_incompleta 0, vacios iguales, indice igual, sin_cita 0, cita_invalida 0, prohibidos 0
obtenido: tecnico: secciones 0 a 15, vacias 0, anexos 5, etapas iguales, bloques_linea_de_tiempo 4, diagramas uno en 3 y uno en 7, scripts_sin_ficha 0, fichas_sin_tabla 0, fichas_de_mas 0, decisiones iguales, ficha_incompleta 0, vacios iguales, indice igual, sin_cita 0, cita_invalida 0, prohibidos 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh rutas`
esperado: rutas: citadas 124, faltan_sin_explicar 0
obtenido: rutas: citadas 124, faltan_sin_explicar 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo`
esperado: respaldo: filas 781, inferencias 5, hipotesis 0, sin_fuente 0
obtenido: respaldo: filas 781, inferencias 5, hipotesis 0, sin_fuente 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh guia`
esperado: guia: secciones 0 a 10, vacias 0, aprobaciones 1, 6, 7 y 9, diagramas uno en 2, momentos 6, fichas_del_dato 2, dato_incompleto 0, fichas_de_decision 9, decision_incompleta 0, decisiones iguales, apartados_de_uso 7, ejemplo rotulado, eslabones con grado, apartados_finales 3, sin_marca 0, marca_repetida 0, prohibidos 0
obtenido: guia: secciones 0 a 10, vacias 0, aprobaciones 1, 6, 7 y 9, diagramas uno en 2, momentos 6, fichas_del_dato 2, dato_incompleto 0, fichas_de_decision 9, decision_incompleta 0, decisiones iguales, apartados_de_uso 7, ejemplo rotulado, eslabones con grado, apartados_finales 3, sin_marca 0, marca_repetida 0, prohibidos 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo_guia`
esperado: respaldo_guia: filas 199, marcas_sin_fila 0, filas_sin_marca 0, repetidas 0, seccion_distinta 0, fuera_de_lista 0, inferencia_con_una_fuente 0, fuente_invalida 0, inferencias 0, sin_fuente 0
obtenido: respaldo_guia: filas 199, marcas_sin_fila 0, filas_sin_marca 0, repetidas 0, seccion_distinta 0, fuera_de_lista 0, inferencia_con_una_fuente 0, fuente_invalida 0, inferencias 0, sin_fuente 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh vacios`
esperado: vacios: apartados 3, preguntas 26, celda_vacia 0, sin_pregunta 0
obtenido: vacios: apartados 3, preguntas 26, celda_vacia 0, sin_pregunta 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh manifiesto`
esperado: manifiesto: tecnico 60 fuentes, guia 4 fuentes
obtenido: manifiesto: tecnico 60 fuentes, guia 4 fuentes
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_tecnico`
esperado: codigo: 0 / fuentes: 60 | iguales: 60 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 60 | iguales: 60 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_guia`
esperado: codigo: 0 / fuentes: 4 | iguales: 4 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 4 | iguales: 4 | distintas: 0 | ausentes: 0 / secciones: 0 | iguales: 0 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_rederivar.sh`
esperado: fichas_y_fuentes: 56 56 / scripts_y_fichas: 18 18 / decisiones_y_fichas: 13 13 / campos_no_registrados_y_preguntas: 34 34 / indice: 127 / marcas_y_filas: 199 199 / decisiones_en_la_guia: 11 / aprobaciones: 4
obtenido: fichas_y_fuentes: 56 56 / scripts_y_fichas: 18 18 / decisiones_y_fichas: 13 13 / campos_no_registrados_y_preguntas: 34 34 / indice: 127 / marcas_y_filas: 199 199 / decisiones_en_la_guia: 11 / aprobaciones: 4
medir: `a=0; for n in 1.333 1.612 1.316 1.309 1.194 1.184 309 720 "1,2" "1,8" "1,1"; do for f in documentacion_tecnica_v1 guia_uso_v1; do grep -qF -- "$n" 50_documentacion/activa/$f.md || a=$((a+1)); done; done; echo "ausentes: $a"`
esperado: ausentes: 0
obtenido: ausentes: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 50_documentacion/activa/documentacion_tecnica_v1.md 50_documentacion/activa/guia_uso_v1.md`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 2 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 50_documentacion/activa/documentacion_tecnica_v1.md 50_documentacion/activa/guia_uso_v1.md`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `git diff --cached --name-only`
esperado: 50_documentacion/activa/documentacion_tecnica_v1.md / 50_documentacion/activa/guia_uso_v1.md
obtenido: 50_documentacion/activa/documentacion_tecnica_v1.md / 50_documentacion/activa/guia_uso_v1.md
medir: `git log -1 --format=%s`
esperado: fix(auditoria): correcciones de la verificacion en los dos documentos
obtenido: fix(auditoria): correcciones de la verificacion en los dos documentos
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4 / g1: iguales 7 de 7
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4 / g1: iguales 7 de 7
medir: `md5sum 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_encargo.md | cut -c1-32`
esperado: 3c7a90089c748e8707acb4b575cfbf80
obtenido: 3c7a90089c748e8707acb4b575cfbf80
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh fichas`
esperado: fichas: fichas 56, sin_ficha 0, repetidas 0, huella_distinta 0, lectura_incompleta 0, pendientes 0, sin_hechos 0, hecho_invalido 0
obtenido: fichas: fichas 56, sin_ficha 0, repetidas 0, huella_distinta 0, lectura_incompleta 0, pendientes 0, sin_hechos 0, hecho_invalido 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh verificacion`
esperado: verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias 49, fuera_de_lista 0, confirmadas 39
obtenido: verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias 49, fuera_de_lista 0, confirmadas 39
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh gobernanza`
esperado: gobernanza: reglas 12 o más, celda_vacia 0, fuera_de_lista 0, hallazgos 2
obtenido: gobernanza: reglas 12 o más, celda_vacia 0, fuera_de_lista 0, hallazgos 2
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh resumen`
esperado: dos líneas de conteos
obtenido: técnico: 1439 líneas; 781 afirmaciones, 5 inferencias; 18 scripts con ficha; 13 decisiones con ficha; 34 vacíos / guía: 449 líneas; 199 afirmaciones, 0 inferencias; 2 fichas del dato; 9 fichas de decisión
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh plantar`
esperado: plantados: 40, disparan 40
obtenido: plantados: 40, disparan 40
medir: `grep -cE "tres desvíos|contrato de datos con otros proyectos|Sin condición declarada|por la misma razón|con la huella de cada biblioteca|Una biblioteca JavaScript o una fuente|revisaron el repositorio completo|que aplica el Simce|aplica el Simce y publica|que tenga un avance o una alerta|que comparan la tabla|La alerta es crítica|las mismas reglas en todos los años|nombra aparte a las comunas|mueve el calendario|ni si quedó algo pendiente|por qué el límite del motor|qué se hará cuando|una medición que haya sostenido|El sitio trae una sola|quién las usa|saber de estadística" 50_documentacion/activa/documentacion_tecnica_v1.md 50_documentacion/activa/guia_uso_v1.md | cut -d: -f2 | paste -sd+ | bc | sed "s/^/quedan: /"`
esperado: quedan: 0
obtenido: bash: line 1: bc: command not found
medir: `cat 50_documentacion/activa/documentacion_tecnica_v1.md 50_documentacion/activa/guia_uso_v1.md | grep -cE "tres desvíos|contrato de datos con otros proyectos|Sin condición declarada|por la misma razón|con la huella de cada biblioteca|Una biblioteca JavaScript o una fuente|revisaron el repositorio completo|que aplica el Simce|aplica el Simce y publica|que tenga un avance o una alerta|que comparan la tabla|La alerta es crítica|las mismas reglas en todos los años|nombra aparte a las comunas|mueve el calendario|ni si quedó algo pendiente|por qué el límite del motor|qué se hará cuando|una medición que haya sostenido|El sitio trae una sola|quién las usa|saber de estadística" | sed "s/^/quedan: /"`
esperado: quedan: 0
obtenido: quedan: 0
dato: EP-18 (nombre_de_servicio_en_ficha): dos fichas de T1 nombraban el servicio de nube y la sonda de privacidad las contó como ruta; no había ninguna ruta; se escribieron de otra forma antes de todo commit y la segunda medición dio 0
dato: EP-19 (orden_no_disponible): la primera comprobación de las frases corregidas usó una orden que no está en la estación; se repitió con otra
dato: las 13 decisiones se compararon con sus cinco registros abiertos en esta fase, y «Dónde vive», con `git grep` de sus constantes y funciones: todas existen donde dice la ficha
dato: el diagrama de la sección 7 trae los cinco pasos de `00_build.R` en su orden, y el 34 fuera de él; los de contexto dicen lo que dice la sección 3
dato: lectura final de la guía: dos frases que un lector sin contexto no entendería, qué es el traspaso y qué pantallas forman el motor; se aclararon

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 a R-10 | cifras de FASE 0 a T4 | `50_rederivar.sh`, `50_sonda_insumos.sh` y las sondas de los productos | las del inventario | coinciden; tras corregir, 781 filas, 124 rutas, 34 campos no registrados y 26 preguntas | ninguna | ninguna | ninguno | regresión completa, coincide |
| R-11 a R-16 | cifras de T5 a T7, alcance e invariantes 1 y 2 | `50_g2.sh`, `50_utilidad.sh`, `50_sonda_invariantes.sh` y `md5sum` del encargo | las del inventario | coinciden | ninguna | ninguna | ninguno | regresión completa, coincide |
| R-17 | sin datos personales ni forma de recuperar el directorio | `50_sonda_privacidad.sh` | 0 en cada línea | 0 | ninguna | ninguna | ninguno | segunda medición, 0 |
| R-18 | sin rutas ni nombres de la estación | `50_sonda_privacidad.sh` | 0 en cada línea | 2 en `ruta_sistema`, en dos fichas de T1: el nombre de un servicio y no una ruta | REPARA | escrito de otra forma | viaja en docs(log) | segunda medición, 0 |
| R-19 a R-22 | invariantes 5 a 8 | `50_sonda_invariantes.sh` y `50_sonda_insumos.sh` | los de §3 | coinciden | ninguna | ninguna | ninguno | no aplica |
| R-23 | unidades que unían dos registros sin decirlo | lectura de las inferencias en T4 | dicho en el texto | cuatro sin la marca y una sin cita | REPARA | marca y cita agregadas | 1af7c30 | sondas `tecnico` y `respaldo`; relectura del cambio |
| R-24 | T-0016, cita de las fechas | lectura del esquema y de las etapas | la fuente lo dice | lo dice otra fuente | REPARA | cita cambiada | 1af7c30 | sondas `tecnico` y `rutas`; relectura del cambio |
| R-25 | T-0017, territorios de la etapa 1 | lectura del backlog | la cita los cubre | faltaban dos entradas | REPARA | entradas 6 y 14 agregadas | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-26 | T-0024, productos sin versión | lectura del esquema y de las etapas | la fuente lo dice | lo dice otra fuente | REPARA | cita cambiada | 1af7c30 | sondas `tecnico` y `rutas`; relectura del cambio |
| R-27 | T-0030, dependencia de la lista | lectura del traspaso v37 | lo que dice el traspaso | el documento agregaba una explicación | REPARA | frase del traspaso, citada | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-28 | T-0031, menú en teléfonos | lectura del traspaso v37 | la condición que trae | una sesión de diseño | REPARA | condición escrita | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-29 | T-0044, celdas de un solo establecimiento educacional | lectura del registro | su razón | era otra | REPARA | razón del registro | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-30 | T-0053, desvíos de estructura | lectura del archivo de excepciones | cinco filas | el documento decía tres | REPARA | cinco, con los dos nuevos | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-31 | T-0090, archivo de glosas | lectura del manifiesto de insumos | su frecuencia | no la declara | REPARA | No registrado, y pregunta en los vacíos | 1af7c30 | sondas `tecnico` y `vacios` |
| R-32 | T-0154, filtro del paso 30 | `grep` del filtro en el script | en las cuatro salidas | en tres | REPARA | alcance corregido | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-33 | T-0177, constantes del paso 33 | `grep` de la constante en el script | todas | faltaba una, y la huella es de tres bibliotecas | REPARA | fila corregida | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-34 | T-0321, límite de D37-2 | lectura del comentario del paso 30 | sin razón registrada | la razón está en el código | REPARA | razón en los dos documentos y pregunta más acotada | 1af7c30 | sondas `tecnico`, `guia` y `vacios`; frase vieja ausente |
| R-37 | V-010, límite de D37-2 | lectura del comentario del paso 30 | sin razón registrada | la razón está en el código | REPARA | la misma de R-34 | 1af7c30 | la misma de R-34 |
| R-56 | G-078, límite de D37-2 | lectura del comentario del paso 30 | sin razón registrada | la razón está en el código | REPARA | la misma de R-34 | 1af7c30 | la misma de R-34 |
| R-35 | V-006, pendiente de D37-7 | lectura del traspaso v37 | no registrado | lo registra | REPARA | pendiente escrito, también en la guía | 1af7c30 | sondas `tecnico` y `guia`; frase vieja ausente |
| R-36 | V-007, alternativas de D37-1 | lectura del registro | no registrado | dos, con su razón | REPARA | escritas, también en la guía | 1af7c30 | sondas `tecnico` y `guia`; relectura del cambio |
| R-38 | V-011, qué no autoriza D37-2 | lectura de la plantilla del motor | no registrado | el registro no lo trae y el producto advierte | REPARA | se mantiene No registrado y se agrega lo que consta | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-39 | V-015, pendiente de D32-2 | lectura de los traspasos v33 y v34 | no registrado | hubo uno, cerrado por D35-1 | REPARA | escrito | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-40 | V-018, alternativas de D35-4 | lectura del registro | no registrado | dos, con su razón | REPARA | escritas | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-42 | T-0354, alternativas de D35-4 | lectura del registro | no registrado | dos, con su razón | REPARA | la misma de R-40 | 1af7c30 | la misma de R-40 |
| R-41 | V-022, pendiente de D35-4 | lectura del traspaso v35 | no registrado | dos | REPARA | escritos | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-43 | T-0421, pruebas M14 a M16 | lectura del registro de D37-9 | las tres comparan con R | solo M14 | REPARA | una función por prueba | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-44 | V-030, evidencia de D35-6 | lectura del comentario de la constante | no registrada | hay una medición de contraste | REPARA | escrita en los dos documentos | 1af7c30 | sondas `tecnico` y `guia`; frase vieja ausente |
| R-58 | G-113, evidencia de D35-6 | lectura del comentario de la constante | no registrada | hay una medición de contraste | REPARA | la misma de R-44 | 1af7c30 | la misma de R-44 |
| R-45 | T-0443, histórico versionado | lectura de la lista de datos versionados | la fuente lo dice | lo dice otra fuente | REPARA | cita cambiada | 1af7c30 | sonda `tecnico`; relectura del cambio |
| R-46 | T-0472, huella de las bibliotecas | `grep` de la huella en el paso 33 | todas | tres de cinco | REPARA | dicho cuáles sí y cuáles no | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-47 | T-0479, alcance de la primera auditoría | lectura de su encabezado | repositorio completo | no lo declara | REPARA | dicho que no lo declara | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-48 | T-0480, alcance de la segunda auditoría | lectura de su encabezado | repositorio completo | no lo declara | REPARA | dicho que no lo declara | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-49 | T-0503, qué hace la Agencia | lectura de las fuentes citadas | aplica y publica | consta que publica | REPARA | corregido en los dos documentos | 1af7c30 | sondas `tecnico` y `guia`; frase vieja ausente |
| R-50 | T-0670, filas del CSV | lectura de la función que descarga | todas | las del filtro activo | REPARA | corregido | 1af7c30 | sonda `tecnico`; frase vieja ausente |
| R-51 | G-008, misma regla | lectura del técnico | entre años | entre páginas | REPARA | corregido | 1af7c30 | sonda `guia`; frase vieja ausente |
| R-52 | G-021, qué se cuenta aparte | lectura de D37-6 | comunas | establecimientos educacionales | REPARA | corregido | 1af7c30 | sonda `guia`; frase vieja ausente |
| R-53 | G-024, qué mueve el directorio | lectura de D36-2 | el calendario | los grupos de la vista | REPARA | corregido | 1af7c30 | sonda `guia`; frase vieja ausente |
| R-54 | G-190, cita | lectura de las secciones citadas | la fuente lo dice | faltaba la que lo dice | REPARA | fuente agregada en el respaldo | viaja en docs(log) | sonda `respaldo_guia` |
| R-55 | G-191, cita | lectura de las secciones citadas | la fuente lo dice | faltaba la que lo dice | REPARA | fuente agregada, y dicho como la pauta | 1af7c30 (el respaldo, en docs(log)) | sondas `guia` y `respaldo_guia` |
| R-59 | G-130, cita | lectura de las secciones citadas | la fuente lo dice | faltaba la que lo dice | REPARA | fuente agregada en el respaldo | viaja en docs(log) | sonda `respaldo_guia` |
| R-57 | G-106, comuna que recibe fecha | lectura de los riesgos del registro | no registrado | lo dice | REPARA | escrito en los dos documentos | 1af7c30 | sondas `tecnico` y `guia`; frase vieja ausente |
| R-60 | G-134, una sola fuente | lectura del esquema de la guía | una fuente | un conjunto de datos | REPARA | corregido | 1af7c30 | sonda `guia`; frase vieja ausente |
| R-61 | G-151, uso para calificar | lectura de la pauta y de D37-9 | regla del proyecto | la pide la pauta | ADVIERTE | pregunta al equipo | ninguno | sonda `vacios` |
| R-62 | G-178, quién usa las pantallas | lectura del objetivo del backlog | no registrado | consta quién, no cuánto | REPARA | corregido, también en los vacíos | 1af7c30 | sondas `guia` y `vacios`; frase vieja ausente |
| R-63 | regla 8, prioridad sin comillas | `grep` del término | entre comillas | sin ellas en una ficha | REPARA | comillas | 1af7c30 | frase vieja ausente; relectura del cambio |
| R-64 | regla 10, término completo | búsqueda de la primera mención por línea | completo | cinco lugares del técnico y uno de la guía | REPARA | completado | 1af7c30 | la misma búsqueda: quedan solo archivos, columnas y rótulos citados |
| R-65 a R-77 | las 13 decisiones | registros abiertos y `git grep` de cada constante y función | lo que dicen los documentos | coincide, con las correcciones de arriba | ninguna | ninguna | ninguno | no aplica |
| R-78 | diagramas | `grep` de los pasos en `00_build.R` | los mismos pasos | coincide | ninguna | ninguna | ninguno | no aplica |
| R-79 | coherencia entre los dos | búsqueda de once cifras en los dos documentos | ausentes: 0 | ausentes: 0 | ninguna | ninguna | ninguno | no aplica |
| R-80 | la guía se entiende de corrido | lectura completa como el lector | todo claro | dos frases sin contexto | REPARA | aclaradas en G-001 y G-028 | 1af7c30 | sondas `guia` y `respaldo_guia` |
| arranque | lecturas previas | lectura del log de FASE 0 | una orden por llamada | un listado y una lectura en una llamada (EP-01) | ADVIERTE | ninguna: ya ocurrió | ninguno | no aplica |

Veredicto global: APROBADO CON ADVERTENCIAS. BLOQUEA 0, REPARA 43 (43 reparados en un ciclo), ADVIERTE 2.

- 🔒1: PASA. 🔒2: PASA. 🔒3: PASA. 🔒4: PASA, tras corregir dos fichas todavía sin commitear. 🔒5: PASA. 🔒6: PASA. 🔒7: PASA. 🔒8: PASA.

Estado: completada
Commits: 1af7c30 fix(auditoria): correcciones de la verificacion en los dos documentos
Cambios sustantivos: 43 reparaciones en los dos documentos y sus anexos; los campos no registrados de la sección 9 pasan de 42 a 34 y la lista de vacíos, de 23 a 26 preguntas
Verificación: re-derivación, regresión completa e invariantes coinciden; control positivo, 40 plantados y 40 disparan
Alcance: el control de alcance coincide; encargo con md5 3c7a90089c748e8707acb4b575cfbf80
Regresión: las sondas de T1 a T7, completas y después de corregir
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: la pregunta sobre por qué el año en curso se escribe a mano pasa de la lista de la sección 9 a la de vacíos, porque el campo ya tiene justificación (alternativa: dejar el campo como No registrado; reversible)
Errores propios: EP-16, EP-17, EP-18, EP-19
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna nueva
dato: fin 2026-12-22T17:25:27-03:00

## Cierre
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1
dato: compactación de contexto n.º 7, ocurrida en FASE R, con las correcciones escritas y sin commitear; se anota aquí porque la sección de FASE R ya estaba cerrada
dato: EP-20 (relectura_tarde, reincidencia de EP-04, EP-05, EP-09, EP-15 y EP-16): después de la compactación n.º 7 se midió, se hizo el commit fix(auditoria), se cerró FASE R y se abrió este cierre antes de releer §0, §2, §3, §7.1 y FASE R; se releyeron después, y nada de lo hecho hubo que cambiarlo. Es de FASE R y no figura en sus «Errores propios»

1. **Resumen de la sesión.** Las siete tareas terminaron: 56 fuentes con su ficha de lectura, la documentación técnica (16 secciones, 5 anexos) y la guía de uso (11 secciones), con su respaldo, 60 preguntas para el titular y el equipo, y sus manifiestos. Ocho revisores independientes encontraron 39 discrepancias confirmadas: 38 se corrigieron y una va al equipo.
2. **Inventario de commits.** `git log 5339672..HEAD --oneline`, antes de `docs(log)`; `docs(encargo)` es 5339672.
   - 1af7c30 fix(auditoria): correcciones de la verificacion en los dos documentos
   - ad8b755 docs(documentacion): propuesta base de la guia de uso v1
   - 3a6e8fb docs(documentacion): propuesta base de la documentacion tecnica v1
3. **Tabla de auditoría.** En FASE R, con su inventario en `50_r_inventario.txt`.
4. **Verificación de invariantes.**
- 🔒1 registros, código y expediente intactos: PASA (`c1_commits: 0`, `c1_arbol: 0`, `c1_expediente: intacto`, `c1_excepciones: filas_agregadas`)
- 🔒2 ningún dato versionado de más: PASA (`c2_datos: igual`, `c2_calibracion: 1`)
- 🔒3 sin datos personales ni forma de recuperar el directorio: PASA (0 en las cinco líneas; T6 leyó los dos documentos)
- 🔒4 sin rutas ni nombres de la estación: PASA (0 en las seis líneas, en la segunda medición; EP-18)
- 🔒5 sin atribución a la herramienta: PASA (`c5_trailers: 0`, `c5_identidad: 0`, `c5_una_linea: si`, `atribucion: 0`)
- 🔒6 nada se publicó ni llegó de fuera: PASA (`c6_origin_main: igual`)
- 🔒7 el archivo de la otra sesión no cambió: PASA (`c7_triaje: igual`)
- 🔒8 el sistema, el kit y lo aprobado de G1 no cambiaron: PASA (`50_sonda_insumos.sh` igual a H3)
5. **Decisiones del usuario registradas.** Ninguna durante la corrida; rigen las del encargo.
6. **Estado de cifras/datos críticos.**
   - técnico: 1439 líneas; 781 afirmaciones, 5 inferencias; 18 scripts con ficha; 13 decisiones con ficha; 34 vacíos
   - guía: 449 líneas; 199 afirmaciones, 0 inferencias; 2 fichas del dato; 9 fichas de decisión
   - lotes: lotes 8, filas 824, plantados 7; tamaños 105, 87, 90, 91, 94, 158, 67, 132
   - verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias 49, fuera_de_lista 0, confirmadas 39
7. **Dudas y pendientes consolidados.**

- duda: hay 60 preguntas que ningún registro responde, 34 en la lista de la sección 9 del documento técnico y 26 en `50_t4_vacios.md`. ¿Las responden el titular y el equipo antes de que la guía circule, sí o no?

8. **Registro de errores.**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | 0 | sección de FASE 0, «Errores propios» | listado y lectura del encargo en una llamada | una orden por llamada | ninguno | no_aplica | otro | primera lectura, antes de conocer la regla | ninguna |
| EP-02 | ejecucion | edicion_del_log | 0 | sección de FASE 0, «Errores propios» | dos claves de la ficha completadas con `sed` | la herramienta de edición | ninguno | no_aplica | otro | cambio de una línea | ninguna |
| EP-03 | ejecucion | lectura_fuera_de_insumos | T1 | sección de T1, `dato:` de EP-03 | un recuento de líneas incluyó el archivo de la otra sesión, sin leer su contenido | nombrar los archivos uno por uno | ninguno | no_aplica | otro | patrón de todos los `.md` de una carpeta | ninguna |
| EP-04 | ejecucion | orden_de_pasos | T1 | sección de T1, `dato:` de EP-04 | cinco fichas escritas tras la compactación n.º 1 sin releer | releer antes de escribir | ninguno | no_aplica | PAT-NUEVO-relectura-tarde | compactación con trabajo a medias | la de EP-20 |
| EP-05 | ejecucion | orden_de_pasos | T1 | sección de T1, `dato:` de EP-05 | siete fichas escritas tras la compactación n.º 2 sin releer | releer antes de escribir | ninguno | no_aplica | PAT-NUEVO-relectura-tarde | compactación con trabajo a medias | la de EP-20 |
| EP-06 | ejecucion | lectura_agrupada | T1 | sección de T1, `dato:` de EP-06 | dos fuentes leídas antes de escribir sus fichas | una ficha después de cada lectura | ninguno | no_aplica | otro | lecturas paralelas | ninguna |
| EP-07 | ejecucion | lectura_fuera_de_insumos | T1 | sección de T1, `dato:` de EP-07 | el tramo leído de una auditoría pasó de su encabezado; nada se transcribió | leer solo la parte que pide la lista de fuentes | ninguno | no_aplica | otro | tramo elegido sin conocer dónde terminaba | ninguna |
| EP-08 | ejecucion | lectura_agrupada | T2 | sección de T2, `dato:` de EP-08 | lecturas y dos sondas encadenadas en una llamada | una orden por llamada | ninguno | no_aplica | otro | muchas consultas cortas al código | ninguna |
| EP-09 | ejecucion | orden_de_pasos | T2 | sección de T2, `dato:` de EP-09 | nueve secciones escritas tras la compactación n.º 4 sin releer; había dos cosas que corregir | releer antes de escribir | rehecho | no_aplica | PAT-NUEVO-relectura-tarde | compactación con trabajo a medias | la de EP-20 |
| EP-10 | ejecucion | otro | T2 | sección de T2, `dato:` de EP-10 | dos archivos temporales quedaron fuera de la carpeta del encargo | escribirlos en ella | ninguno | no_aplica | otro | comparación rápida de dos listas | ninguna |
| EP-11 | ejecucion | esperado_mal_transcrito | T2 | sección de T2, `dato:` de EP-11 | un esperado con el marcador en vez del número | correr la pieza antes y usar su valor | llamadas_extra 1 | no_aplica | otro | esperado con una letra | ninguna |
| EP-12 | ejecucion | orden_de_pasos | T2 | sección de T2, `dato:` de EP-12 | el apartado de la pauta para las secciones 8 a 15 se releyó después del commit | releerlo antes de escribirlas | llamadas_extra 1 | no_aplica | otro | compactación entre dos bloques de secciones | ninguna |
| EP-13 | ejecucion | orden_de_pasos | T3 | sección de T3, `dato:` de EP-13 | una medición corrió antes de abrir su sección | abrir la sección primero | ninguno | no_aplica | otro | paso de una tarea a la siguiente | ninguna |
| EP-14 | ejecucion | edicion_del_log | T5 | sección de T5, `dato:` de EP-14 | el cierre de T4 y la apertura de T5 anexados desde la shell | la herramienta de edición | ninguno | no_aplica | otro | bloque largo al final del log | ninguna |
| EP-15 | ejecucion | orden_de_pasos | T5 | sección de T5, `dato:` de EP-15 | revisores lanzados tras la compactación n.º 5 sin releer | releer antes de lanzar | ninguno | no_aplica | PAT-NUEVO-relectura-tarde | compactación con trabajo a medias | la de EP-20 |
| EP-16 | ejecucion | orden_de_pasos | R | sección de FASE R, `dato:` de EP-16 | T5 a T7 cerradas tras la compactación n.º 6 sin releer | releer antes de cerrar | ninguno | no_aplica | PAT-NUEVO-relectura-tarde | compactación con trabajo a medias | la de EP-20 |
| EP-17 | ejecucion | otro | T5 | sección de FASE R, `dato:` de EP-17 | se informó al titular una lectura completa cuando faltaba una parte | informar solo lo terminado | ninguno | no_aplica | otro | mensaje de avance mientras corrían los revisores | ninguna |
| EP-18 | ejecucion | otro | T1 | sección de FASE R, `dato:` de EP-18 | dos fichas nombraban el servicio de nube, y se vio recién en FASE R | describirlo sin su nombre | llamadas_extra 13 | no_aplica | otro | T1 no mide la privacidad de las fichas | medir la privacidad de los anexos en la tarea que los crea |
| EP-19 | ejecucion | otro | R | sección de FASE R, `dato:` de EP-19 | una comprobación usó una orden que no está en la estación | probarla directo a la terminal antes de medir | llamadas_extra 1 | no_aplica | otro | comando escrito sin probar | ninguna |
| EP-20 | ejecucion | orden_de_pasos | R | `## Cierre`, `dato:` de EP-20 | commit y cierre de FASE R tras la compactación n.º 7 sin releer ni anotarla | releer y anotarla antes de seguir | ninguno | no_aplica | PAT-NUEVO-relectura-tarde | el resumen de la compactación trae el paso siguiente ya escrito | la primera llamada después de una compactación es la relectura, y su `dato:` la abre |
| EP-21 | ejecucion | ficha_invalida | L | `## Cierre`, primera validación | la tabla de FASE R agrupaba hallazgos REPARA, y la ficha no validó: 43 contra 36 filas; las filas se separaron sin cambiar su contenido | una fila por hallazgo, como pide §6 paso 10 | llamadas_extra 11 | no_aplica | otro | hallazgos con la misma causa | ninguna |
| DE-01 | encargo | texto_instalado_impreciso | T5 | `50_contrato_verificador.md`, «esquema aprobado» | el contrato dice que es el esquema del técnico, y en la guía es el de la guía; ocho de las diez discrepancias descartadas salen de ahí | un esquema por documento | ninguno | tecnico | otro | un término con dos referentes | el contrato nombra el archivo de cada término |
| DP-01 | protocolo | costo_desproporcionado | T1 a T7 | §7.1, rótulo «Alcance» | el control de alcance corrió al cierre de cada una de las siete tareas y nunca encontró nada | medirlo antes de cada commit y en FASE R | llamadas_extra 7 | no_aplica | otro | tareas sin commit | acotar el control a las fases con commit |
| DP-02 | protocolo | costo_desproporcionado | T1 a T7 | §0.2, punto 3 | los insumos se midieron antes de cada uso en cinco tareas y nunca cambiaron | medirlos en FASE 0 y en FASE R | llamadas_extra 5 | no_aplica | otro | ninguna otra sesión escribía en ellos | acotar la medición a las corridas con otra sesión activa |
| FE-01 | entorno | pausa | T5 | sección de T5, `dato:` de FE-01 | el límite de uso de la cuenta interrumpió la sesión entre las dos olas de revisores | no aplica | ninguno | no_aplica | otro | límite de uso de la cuenta | ninguna |

   Sondeo del protocolo: la relectura después de una compactación sí evitó un riesgo real (EP-09 encontró dos cosas que corregir); la sonda de privacidad sobre los anexos, también (EP-18); los revisores independientes encontraron 39 errores que ninguna sonda vio. El control de alcance por tarea (DP-01) y la medición repetida de insumos (DP-02) no evitaron nada en esta corrida.
9. **Notas para el revisor.** Hallazgos sobre el sistema:
   - Ocho campos de la sección 9 decían «No registrado» y el registro sí los traía, en un apartado con otro nombre, en un traspaso o en un comentario del código. La pauta podría pedir una búsqueda anotada antes de escribir esa frase.
   - Dos justificaciones o evidencias (D37-2 y D35-6) viven solo en comentarios del código: la ficha de una decisión tiene que mirar también ahí.
   - La plantilla del respaldo numera por orden de aparición: al corregir el documento, los ids cambian y el informe de verificación ya no calza con el respaldo final. Hace falta un id estable.
   - La sección 9 del técnico y la lista de vacíos son dos lugares para preguntas al titular; una pregunta sobre un campo que ya tiene respuesta parcial no calza en el primero.
   - Los lotes de los revisores ven afirmaciones sueltas: ninguno podía ver los hallazgos de T6 ni los de la lectura de corrido de FASE R, que son dos comprobaciones aparte.
   - Lectura: 56 fichas en 12:13. Redacción: el técnico en 12:40 y la guía en 5:40. Respaldo y vacíos: 1:16. Verificación: 49 discrepancias en 824 filas, 39 confirmadas; T5 abarca 1:46:26, con la pausa de FE-01 dentro. Reparación: 7:40.
   - Siete compactaciones: leer 56 fuentes y redactar los dos documentos no cabe en un solo contexto. Las fichas en el disco permitieron seguir; el costo fue la relectura tardía, seis veces.
10. **Estado de cierre.** Los dos documentos están commiteados; los anexos y este log van en `docs(log)`; nada se publicó. `<TMP>` queda al titular, con los lotes, las respuestas de los revisores y las afirmaciones plantadas, que no van al repositorio.
11. **Calidad del encargo.** Un defecto, DE-01. Las premisas H1 a H7 se cumplieron y los esperados literales se pudieron producir.
12. **Fricciones de entorno.** Una, FE-01.
13. **Intervenciones y tiempos.** Sin intervenciones del titular durante el trabajo. Inicio 2026-12-22T14:56:01-03:00, fin 2026-12-22T17:27:57-03:00, duración 152 minutos, estimación sin base; las nueve secciones suman 149 minutos (1:31, 12:13, 12:40, 5:40, 1:16, 1:46:26, 0:54, 0:28 y 7:40), con la pausa de FE-01 dentro de T5, sin medir por separado. Siete compactaciones de contexto: n.º 1 y 2 en T1, 3 y 4 en T2, 5 y 6 en T5, y 7 en FASE R.
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`
esperado: valida 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 / rc 0
obtenido: invalida 50_documentacion/encargos/202612/20261222_documentacion_g2_v1: fase_r.repara /   - fase_r.repara: '43' distinto de la tabla de FASE R (36) / rc 1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`
esperado: valida 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 / rc 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
dato: la validación y la privacidad se repitieron porque la primera validación no pasó (EP-21); la hora de fin de la ficha es anterior a esa corrección
dato: `50_verificar_log.sh`: primera_linea si, salto_final si, retorno_de_carro 0, fases 9, paridad si (79), juicio 1, fichas_null 0, anexos_con_retorno_de_carro 0; antes de agregar estas tres líneas el log tenía 656
dato: `medir.R --revisar`: esperado 79, medidos 79, sin_medir 0, escrito_despues 5, obtenido 79, código 1; el criterio es sin_medir 0, y las 5 son las del arranque, anteriores al log
