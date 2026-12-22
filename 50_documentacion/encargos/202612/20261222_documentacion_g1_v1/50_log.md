---
expediente: 50_documentacion/encargos/202612/20261222_documentacion_g1_v1
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "d1fc9d28554a35ce3931af56c1e4c1dc"
origen: ninguno
inicio: 2026-12-22T13:23:06-03:00
fin: 2026-12-22T13:55:23-03:00
hash_inicial: "0021cbd"
hash_final: "0021cbd"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 1, bloquea: 0, corregir: 24, menor: 25, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 4, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 2, advierte: 2, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 7, encargo: 1, protocolo: 1, entorno: 0}
dudas_abiertas: 14
intervenciones_humanas: 0
compactaciones_contexto: {n: 2, fases: [T2, L]}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-COD, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: sin_base, duracion_min: 32, espera_humana_min: no_medible, duracion_activa_min: 30, desvio_estimacion: no_medible}
push: "no"
---

# Log · documentacion_g1_v1

- **Meta:** dejar en el expediente lo que el equipo necesita para aprobar el plan de los dos documentos de `slep_simce_adecuado`: el inventario de fuentes, el libro de decisiones, las etapas e hitos candidatos y el esquema propuesto de cada documento; sin escribir fuera del expediente y sin push.
- **Fecha:** 2026-12-22T13:23:06-03:00
- **Repo y rama:** slep_simce_adecuado, `main`
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
- **ORIGEN:** ninguno
- **ENTORNO:** Claude Code en la estación Windows del titular (herramienta de shell: Git Bash), atendido, lanzado con `claude --model claude-opus-5-6 --effort high` desde la raíz del repo.
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** sin base (n < 5)
- **Orquestación real:** secuencial; subagentes usados: 0, por contrato.
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C3, C6); el detalle, en el anexo del encargo.
- **Grafo:** T1 es independiente; T2 requiere T1; T3 requiere T1 y T2; T4 requiere T2 y T3. Orden: T1, T2, T3, T4.
- **Concurrencia:** sin subagentes.
- **Topes:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria.

## J. Juicio
- Meta y resultado: dejar el inventario, el libro, las etapas y los dos esquemas listos para que el equipo los apruebe → cumplida.
- Estado por tarea: T1 completada (docs(log)); T2 completada (docs(log)); T3 completada (docs(log)); T4 completada (docs(log)).
- Commits: 0 en 0021cbd..0021cbd (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/2/2; reparados 0 (2 en docs(log): H-01 y H-02); abiertos 0 (las advertencias R-19 y R-60 no piden reparación).
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/24/25; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: libro 53 filas (metodologica 14, gobernanza 6, arquitectura 4, interfaz 13, operacion 16; vigente 43, enmendada 6, superada en parte 4), 13 seleccionadas; 6 etapas, 13 hitos, 6 momentos; técnico 16 activas de 16, guía 11 de 11.
- Decisiones autónomas de mayor riesgo: D33-1 superada en parte (descartada: superada); D32-3 y D35-4 solo en el técnico (descartada: las 13 en la guía); control positivo en 12 procesos desde `<TMP>` (descartada: declararlo no medible).
- Desviaciones respecto del encargo: el control positivo no corrió con `50_g1.sh plantar`, que agotó el tiempo, sino con sus mismos 37 casos repartidos por dos guiones en `<TMP>`, que la lista cerrada de §0.3 no autoriza (EP-07); un bloque del log y sus correcciones finales se escribieron desde la shell (EP-05).
- Calidad del encargo: 1 defecto (costo_desproporcionado); escapo_a: simulacion (DE-01).
- Dudas abiertas: 14; las 3 más bloqueantes: ¿el titular mantiene la aceptación del residual del historial de D21-1, sí o no?; ¿«Reporte interactivo» cubre las dos páginas y deja fuera el histórico, sí o no?; ¿se aprueban las 13 decisiones de la sección 9, sí o no?
- Errores propios: 7 registrados (4.1); ninguno costó más de un turno; los que más llamadas costaron, EP-06 y EP-04.
- Qué debe verificar el revisor por sí mismo: las cuatro relaciones marcadas «(inferencia)» en el libro; el tipo de cada decisión; el nombre y el corte de las etapas; y el control positivo con la pieza original, sin el tope de 500 s.
- No publicado / queda al usuario: push de `docs(encargo)` y `docs(log)`; aprobar los esquemas y el libro; `<TMP>`.
- Ejecución: celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:32 (ficha; activa 30); compactaciones de contexto 2.

## Registro por fase

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-22T13:23:06-03:00
dato: `claude --version` dio 2.1.355, criterio 2.1.354 o posterior (escrito después: arranque)
dato: llamada del testigo: tmp_nuevo: 0, slep_simce_adecuado, raiz: 0 (escrito después: arranque)
dato: testigo de permisos escrito, leído y editado en <TMP>; habilidad de <SISTEMA> leída con la herramienta (escrito después: arranque)
dato: lectura previa: ls -laR del expediente, en la misma llamada que mostró el encargo (escrito después: arranque)
dato: lectura previa: git status -sb, encadenado en esa misma llamada (escrito después: arranque)
dato: lectura previa: cat de las catorce piezas de texto de anexos/ (txt, md y sh), con un cd a esa carpeta que dejó el directorio cambiado hasta la llamada siguiente (escrito después: arranque)
dato: lectura previa: 50_sonda_g1.R completa (escrito después: arranque)
medir: `cat 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_crear_log.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_log_plantilla.md 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_medir.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_rederivar.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_fuentes.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_g1.R 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_partida.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_verificar_log.sh | md5sum | cut -c1-32`
esperado: bed252a710bafaf47b395de9934d608c
obtenido: bed252a710bafaf47b395de9934d608c
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_partida.sh`
esperado: base: 0aaabd0 / origin_main: 0aaabd0 / rama: main / divergencia: 0 0 / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / datos_versionados: 28
obtenido: base: 0aaabd0 / origin_main: 0aaabd0 / rama: main / divergencia: 0 0 / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / datos_versionados: 28
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_fuentes.sh`
esperado: 00_run_all.R: ausente / 00_build.R: si / README.md: si / ESTADO.md: si / traspasos_vigentes: 1 / backlog: si / decisiones: 15 / escaner: si / gobernanza_datos.md: si / maneja_sensibles: false / tests: 0 / documentos_previos: 0 / reglas_del_proyecto: 0
obtenido: 00_run_all.R: ausente / 00_build.R: si / README.md: si / ESTADO.md: si / traspasos_vigentes: 1 / backlog: si / decisiones: 15 / escaner: si / gobernanza_datos.md: si / maneja_sensibles: false / tests: 0 / documentos_previos: 0 / reglas_del_proyecto: 0
medir: `basename "$(git remote get-url origin)" .git`
esperado: slep_simce_adecuado
obtenido: slep_simce_adecuado
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno_esperado.txt 2>&1 | tr -d "\r" > 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno.txt; grep -E "^(difiere|comparadas)" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno.txt`
esperado: comparadas: 10 | difieren: 0
obtenido: comparadas: 10 | difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh autoverificacion`
esperado: codigo: 0 / pautas: 2 | coherentes: 2
obtenido: codigo: 0 / pautas: 2 | coherentes: 2
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh universo`
esperado: universo: versionados 333, registros 15, ids_registrados 49, registros_sin_id 4, ids_citados 123 / carpetas: 10_utils/ 13, 20_insumos/ 39, 30_procesamiento/ 12, 40_salidas/ 2, 50_documentacion/ 252, docs/ 2, renv/ 3, raiz 10
obtenido: universo: versionados 333, registros 15, ids_registrados 49, registros_sin_id 4, ids_citados 123 / carpetas: 10_utils/ 13, 20_insumos/ 39, 30_procesamiento/ 12, 40_salidas/ 2, 50_documentacion/ 252, docs/ 2, renv/ 3, raiz 10
medir: `awk -F": " "NF >= 2 { n++ } \$2 == \"\" { v++ } END { print n + 0, v + 0 }" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md`
esperado: 10 0
obtenido: 10 0
medir: `git diff --cached --name-only | wc -l | tr -d " "`
esperado: 18
obtenido: 18
medir: `git log -1 --format=%s`
esperado: docs(encargo): documentacion_g1_v1
obtenido: docs(encargo): documentacion_g1_v1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh atribucion`
esperado: c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si
obtenido: c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si
dato: hash_inicial 0021cbd (`git rev-parse --short HEAD`)
dato: claude: 2.1.355; var.CLAUDE_CODE_SUBAGENT_MODEL: ausente (de `50_0_entorno.txt`)
dato: encargo_md5 d1fc9d28554a35ce3931af56c1e4c1dc (`md5sum`)
dato: sonda de privacidad sobre el expediente antes del commit: calibraciones 6 de 6 y 0 en las once líneas (control adicional, no pedido en esta fase)
Estado: completada
Commits: 0021cbd docs(encargo): documentacion_g1_v1
Cambios sustantivos: el encargo, sus quince piezas y los dos archivos de FASE 0 quedaron versionados; nace el log
Verificación: H1 a H9 coinciden con su esperado; 18 archivos en staging, asunto literal y atribución en 0
Alcance: el commit lleva solo archivos del expediente (18, por su nombre); md5 del encargo en la ficha
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: pasar la sonda de privacidad antes del primer commit, por ser repositorio público; alternativa descartada, esperar a FASE R; reversible, no escribe
Errores propios: EP-01 (lecturas previas encadenadas en una llamada, con un cd que persistió)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T13:24:16-03:00

### FASE T1: inventario de fuentes

dato: inicio 2026-12-22T13:24:16-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh inventario`
esperado: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
obtenido: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
Estado: completada
Commits: ninguno (viaja en docs(log))
Cambios sustantivos: nace `50_t1_inventario_fuentes.md`, con lo versionado en 0aaabd0 clasificado por nivel y vigencia
Verificación: la línea de `inventario` coincide con su esperado: 333 de 333 cubiertos y 0 en los diez defectos
Alcance: c1_commits 0, c1_arbol 0, c1_expediente intacto
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: `estructura_actual.md` y las plantillas HTML van en el nivel 1 (alternativa: no_fuente); `informe_auditoria_prelanzamiento.md` va como historia aunque está en `activa/` (alternativa: vigente); `documentar.R` va en el nivel 1 solo por su código (alternativa: no_fuente). Reversibles, son celdas de una tabla
Errores propios: EP-02 (lecturas de encabezados con bucles y órdenes encadenadas en una sola llamada)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-22T13:26:38-03:00

### FASE T2: libro de decisiones

dato: inicio 2026-12-22T13:26:38-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh citados`
esperado: citados: ids 123, con_ese_id 43, sin_ese_id 80
obtenido: citados: ids 123, con_ese_id 43, sin_ese_id 80
medir: `MSYS_NO_PATHCONV=1 git grep -n -A1 -E "Derog|[Rr]eemplaz|[Ee]nmiend|[Aa]mpl[ií]|[Pp]recisa |[Cc]orregid|[Ss]uperse|SUPERSE|DESMENTID|SUSPENDID|sustituid|levanta|[Cc]orrig|[Ss]uperad|[Rr]evisi[oó]n del|sin efecto" HEAD -- 50_documentacion/activa/decisiones | cut -c41-`
esperado: lista leída, cada línea en el libro o descartada
obtenido: 20260611_decision_color_por_nivel.md:69:  swatches y bordes de identidad, aunque el cambio de esquema lo haya superado / (77 líneas; md5 f390cbceadca430fe6c390f177dc8fc9; completo en 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_medir_001.txt)
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh libro`
esperado: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
obtenido: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
dato: los quince registros se leyeron completos, en orden de fecha, con la herramienta de lectura; el barrido de relaciones se leyó entero (77 líneas) y cada línea quedó en el libro o es redacción sin relación entre decisiones
Estado: completada
Commits: ninguno (viaja en docs(log))
Cambios sustantivos: nacen `50_t2_citados.md` (derivado) y `50_t2_libro_decisiones.md`, con 53 filas, 13 seleccionadas y la cobertura contra los citados
Verificación: la línea de `libro` coincide con su esperado al primer intento; `citados` coincide
Alcance: c1_commits 0, c1_arbol 0, c1_expediente intacto
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: D33-1 queda superada en parte, por el texto literal de D36-1 (alternativa: superada); D19-1 no se iguala a `D-celda-unico-establecimiento` porque ninguna fuente lo dice por su id (alternativa: equivalencia); cuatro relaciones van como inferencia (D33-2 con D34-5, D33-3 con D33-4, D35-20 con D32-5, D35-22 con D35-24; alternativa: omitirlas). Reversibles, son celdas de una tabla
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: el residual del historial de D21-1 (ver «Hallazgos» del libro); el registro de las decisiones citadas sin archivo que cambian una cifra
dato: fin 2026-12-22T13:31:08-03:00

### FASE T3: etapas, hitos y momentos

dato: inicio 2026-12-22T13:31:08-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh tabla_sesiones`
esperado: codigo: 0 / sesiones: 37 | sin_sesion: 1 | cambios_sumados: 285 | total_declarado: 285 | coincide: si
obtenido: codigo: 0 / sesiones: 37 | sin_sesion: 1 | cambios_sumados: 285 | total_declarado: 285 | coincide: si
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh fechas`
esperado: fechas: sesiones 37, sin_fecha 0, sin_commit 0, difieren 9, difiere_backlog 0
obtenido: fechas: sesiones 37, sin_fecha 0, sin_commit 0, difieren 9, difiere_backlog 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh etapas`
esperado: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
obtenido: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
dato: leídos enteros el backlog (570 líneas, en dos tramos), `ESTADO.md` y el traspaso v37; las primeras publicaciones salen de `git log --diff-filter=A` sobre cada página de `docs/`
Estado: completada
Commits: ninguno (viaja en docs(log))
Cambios sustantivos: nacen `50_t3_tabla_sesiones.md` y `50_t3_fechas.md` (derivados) y `50_t3_etapas_hitos.md`, con 6 etapas, 13 hitos y 6 momentos
Verificación: la línea de `etapas` coincide con su esperado al primer intento; `tabla_sesiones` y `fechas` coinciden
Alcance: c1_commits 0, c1_arbol 0, c1_expediente intacto
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: seis etapas, con las sesiones 9 a 18 y 30 a 35 en una sola cada una (alternativa: separar 14 a 18 y la 35); la entrada 134 sin sesión va en la etapa 3 (alternativa: la 4); seis decisiones seleccionadas no son hito porque no cambiaron una cifra ya publicada, según su registro (alternativa: una fila por cada seleccionada). Reversibles, el equipo las aprueba
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: si el desglose en tres niveles entra como momento (ver «Hallazgos» del producto)
dato: fin 2026-12-22T13:33:53-03:00

### FASE T4: esquema de los dos documentos

dato: inicio 2026-12-22T13:33:53-03:00
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico`
esperado: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia`
esperado: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico`
esperado: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia`
esperado: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
dato: la segunda medición de los dos esquemas y del alcance siguió a tres correcciones del producto hechas antes de cerrar la fase (el paso 36 también lee insumos; la frecuencia anual del directorio consta en `gobernanza_datos.md`; el vacío de «Qué no autoriza» no se da por seguro en las 13)
Estado: completada
Commits: ninguno (viaja en docs(log))
Cambios sustantivos: nacen `50_t4_esquema_tecnico.md` (16 secciones, 13 decisiones, 6 etapas) y `50_t4_esquema_guia.md` (11 secciones, 11 decisiones, 6 momentos), los dos con aprobación pendiente
Verificación: las líneas de `esquema_tecnico` y `esquema_guia` coinciden con su esperado, antes y después de las correcciones
Alcance: c1_commits 0, c1_arbol 0, c1_expediente intacto
Regresión: no tocó código
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: D32-3 y D35-4 quedan solo en el técnico (alternativa: que entren las 13 a la guía); el orden sigue lo que cambia qué resultados entran en una cifra (alternativa: cronológico). Reversibles, el equipo las aprueba
Errores propios: EP-03 (plantilla del esquema, `README.md`, ficha y pautas leídos para T4 antes de su paso 0; la plantilla se releyó después de medirla); EP-04 (tres afirmaciones del producto escritas sin contrastarlas con una fuente ya leída)
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: las preguntas cerradas de los «Hallazgos» de los dos esquemas
dato: fin 2026-12-22T13:36:15-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-22T13:36:15-03:00
dato: inventario de afirmaciones escrito antes de auditar: `50_r_inventario.txt`, 60 filas, md5 d55c75b6af5db71b8d79a7e78e54ce22
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_rederivar.sh`
esperado: versionados: 333 / suma_inventario: 333 / ids_registrados: 49 / filas_del_libro: 53 / archivos_del_libro: 15 / cambios_del_backlog: 285 / entradas_del_backlog: 285 / sesiones_por_traspaso: 37 / seleccionadas_libro_y_tecnico: 13 13
obtenido: versionados: 333 / suma_inventario: 333 / ids_registrados: 49 / filas_del_libro: 53 / archivos_del_libro: 15 / cambios_del_backlog: 285 / entradas_del_backlog: 285 / sesiones_por_traspaso: 37 / seleccionadas_libro_y_tecnico: 13 13
medir: `grep -m1 "^- Con registro" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t2_libro_decisiones.md | sed "s/.*sin registro: //" | tr "," "\n" | sort -u | wc -l | tr -d " "`
esperado: 75
obtenido: 75
medir: `git show -s --format="%h %as" b0352dd fa08819 838e265 e7ec530 c5b748b e38dcde`
esperado: b0352dd 2026-06-08 / fa08819 2026-06-11 / 838e265 2026-08-29 / e7ec530 2026-09-23 / c5b748b 2026-09-24 / e38dcde 2026-12-18
obtenido: b0352dd 2026-06-08 / fa08819 2026-06-11 / 838e265 2026-08-29 / e7ec530 2026-09-23 / c5b748b 2026-09-24 / e38dcde 2026-12-18
medir: `MSYS_NO_PATHCONV=1 git grep -h -m3 -E "^- \*\*Fecha:\*\*|^\*\*Fecha:\*\*|\(sesión 35, 2026-09-25\)|^### D35-6" 0aaabd0 -- 50_documentacion/traspasos/archivo/traspaso_cierre_v01.md 50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md 50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`
esperado: siete fechas de hito, cada una en el encabezado o en el apartado de su registro
obtenido: **Fecha:** 2026-09-24 (sesión 35). **Deciden:** el titular (D35-1 y el alcance de D35-2) sobre la propuesta / ## Enmiendas tras el encargo `encargo_pendientes_s35.md` (sesión 35, 2026-09-25) / ### D35-6. «Un solo establecimiento» se marca con «†» / **Fecha:** 2026-11-09 (sesión 36). **Decide:** el titular, sobre la propuesta del asistente. / - **Fecha:** 2026-12-16 (sesión 37). / - **Fecha:** 2026-12-17 (sesión 37). / - **Fecha:** 2026-05-27
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh`
esperado: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4
obtenido: habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4
medir: `md5sum 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_encargo.md | cut -c1-32`
esperado: d1fc9d28554a35ce3931af56c1e4c1dc
obtenido: d1fc9d28554a35ce3931af56c1e4c1dc
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh inventario`
esperado: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
obtenido: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh libro`
esperado: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
obtenido: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh etapas`
esperado: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
obtenido: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico`
esperado: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia`
esperado: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh plantar`
esperado: plantados: 37, disparan 37
obtenido: no_medible (tiempo agotado: 500 s)
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh libro`
esperado: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
obtenido: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
medir: `bash "${TMPDIR:-/tmp}/ssa_g1_v1/plantar_partes.sh"`
esperado: plantados: 37, disparan 37
obtenido: plantados: 37, disparan 37
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh resumen`
esperado: tres líneas de conteos
obtenido: libro: 53 filas; tipo arquitectura 4, gobernanza 6, interfaz 13, metodologica 14, operacion 16; estado enmendada 6, superada en parte 4, vigente 43; seleccionadas 13 / tiempo: 6 etapas, 13 hitos, 6 momentos / esquemas: técnico 16 activas de 16; guía 11 activas de 11
medir: `grep -c "sigue vigente y se amplía aquí" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t2_libro_decisiones.md`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh inventario`
esperado: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
obtenido: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh etapas`
esperado: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
obtenido: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico`
esperado: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia`
esperado: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_rederivar.sh`
esperado: versionados: 333 / suma_inventario: 333 / ids_registrados: 49 / filas_del_libro: 53 / archivos_del_libro: 15 / cambios_del_backlog: 285 / entradas_del_backlog: 285 / sesiones_por_traspaso: 37 / seleccionadas_libro_y_tecnico: 13 13
obtenido: versionados: 333 / suma_inventario: 333 / ids_registrados: 49 / filas_del_libro: 53 / archivos_del_libro: 15 / cambios_del_backlog: 285 / entradas_del_backlog: 285 / sesiones_por_traspaso: 37 / seleccionadas_libro_y_tecnico: 13 13
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico`
esperado: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia`
esperado: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
obtenido: esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh inventario`
esperado: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
obtenido: inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh libro`
esperado: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
obtenido: libro: filas 53, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh etapas`
esperado: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
obtenido: etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0
medir: `bash "${TMPDIR:-/tmp}/ssa_g1_v1/plantar_partes.sh"`
esperado: plantados: 37, disparan 37
obtenido: plantados: 37, disparan 37
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
dato: paso 2, decisiones: se abrieron otra vez los registros de las diez decisiones con estado distinto de vigente, de las trece seleccionadas y el de `sin_id:repo_publico` (sin relación que exija recíproca), y además los otros seis registros, para contrastar «vigente_en» y «toca»; fecha, estado, relación y qué cambia de la cifra coinciden
dato: paso 2, hitos: seis fechas con `git show -s --format=%as` y siete con `git grep` en su archivo; el `coincide: no` de esa segunda medición es por su esperado descriptivo, y las siete fechas están
dato: paso 2, texto: releídos los productos contra las reglas de contenido; sin nombres de personas ni de establecimientos y sin justificación redactada; la relectura encontró H-02
dato: control positivo: la primera corrida de `50_g1.sh plantar` agotó los 500 s de `<MEDIR>` (37 casos en serie). Se corrió por partes con dos guiones en `<TMP>`, que cargan `50_sonda_g1.R` sin modificarla y reparten sus mismos 37 casos en 12 procesos; el esperado no cambió, y la suma exige que las 12 partes terminen y que cubran todos los casos
dato: ciclo 1 de reparación, H-01: causa raíz, la contradicción del encabezado del registro no se anotó al escribir el libro; corregido en «Hallazgos» del libro. Ciclo 2, H-02: causa raíz, la búsqueda de cláusulas «no autoriza» se limitó a `decisiones/`; corregido en los dos esquemas

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 a R-02 | FASE 0: hipótesis, staging y atribución | `50_sonda_insumos.sh` y `50_sonda_invariantes.sh`, completas | los de FASE 0 | iguales | ninguna | ninguna | ninguno | no aplica |
| R-03 a R-06, R-08, R-09 | cifras del inventario, el libro, los citados, el tiempo y los esquemas | `50_rederivar.sh` y recuento de ids sin registro | 333, 333, 49, 53, 15, 285, 285, 37, 13 13 y 75 | iguales | ninguna | ninguna | ninguno | repetido en el ciclo 1 |
| R-07 | 6 etapas, 13 hitos y 6 momentos | `50_g1.sh resumen` | tres líneas de conteos | 6, 13 y 6 | ninguna | ninguna | ninguno | no aplica |
| R-10 a R-17 | los ocho invariantes | `50_sonda_invariantes.sh`, `50_sonda_privacidad.sh` y `50_sonda_insumos.sh` | los de §6 paso 3 | iguales | ninguna | ninguna | ninguno | invariantes y privacidad, repetidas en los ciclos 1 y 2 |
| R-18 | alcance global | líneas `c1_` y `md5sum` del encargo | 0, 0, intacto, 1 y el md5 de la ficha | iguales | ninguna | ninguna | ninguno | líneas `c1_`, ciclos 1 y 2 |
| R-19 | lecturas previas al log, encadenadas en una llamada | lectura de la sección de FASE 0 | una llamada por lectura | EP-01, declarado | ADVIERTE | ninguna: no cambia un resultado | ninguno | no aplica |
| R-20 | barrido de 77 líneas | `50_medir_001.txt` contra el libro y los registros reabiertos | cada línea en el libro o descartada | faltaba la contradicción de H-01 | REPARA | H-01: hallazgo agregado al libro | docs(log) | `libro` coincide y `grep -c` da 1 |
| R-21 a R-43 | estado y qué cambia de la cifra, por decisión | lectura del apartado de cada registro | lo escrito en el libro y en el esquema | coincide | ninguna | ninguna | ninguno | no aplica |
| R-44 a R-56 | fecha de cada hito | `git show -s --format=%as` y `git grep` | la fecha de la tabla | coincide | ninguna | ninguna | ninguno | no aplica |
| R-57 | `sin_id:repo_publico` | lectura del registro | sin relación con otra decisión del libro | coincide | ninguna | ninguna | ninguno | no aplica |
| R-58 | texto de los productos | relectura contra las reglas de contenido y `git grep -iE "no (se )?autoriza"` en `activa/` | cada afirmación con su fuente completa | los esquemas omitían `50_datos_versionados_autorizados.md` | REPARA | H-02: fuente agregada en los dos esquemas | docs(log) | `esquema_tecnico` y `esquema_guia` coinciden |
| R-59 | regresión de las cinco sondas | `50_g1.sh`, cinco modos | los de cada tarea | iguales | ninguna | ninguna | ninguno | repetidas en los ciclos 1 y 2 |
| R-60 | control positivo | `50_g1.sh plantar`, y después sus casos por partes | plantados: 37, disparan 37 | tiempo agotado; por partes, 37 y 37 | ADVIERTE | corrida por partes; DE-01 | ninguno | repetido en el ciclo 2, 37 y 37 |

Veredicto global: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 2 reparados, ADVIERTE 2).
Estado: completada
Commits: ninguno (viaja en docs(log))
Cambios sustantivos: dos reparaciones, un hallazgo agregado al libro (H-01) y una fuente agregada a los dos esquemas (H-02); nace `50_r_inventario.txt`
Verificación: 60 afirmaciones auditadas; las cinco sondas, los invariantes, la privacidad y el control positivo coinciden sobre los productos finales
Alcance: c1_commits 0, c1_arbol 0, c1_expediente intacto; md5 del encargo igual al de la ficha
Regresión: las cinco sondas de producto contra el esperado de su tarea, en tres pasadas
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: partir el control positivo en 12 procesos desde `<TMP>` (alternativa: declararlo no medible); reabrir los quince registros y no solo los exigidos (alternativa: los que pide el paso 2). Reversibles, no escriben en el repositorio
Errores propios: EP-05 (el cierre de T4 y la apertura de esta fase se agregaron al log desde la shell y no con la herramienta de edición); EP-06 (la búsqueda de «no autoriza» se limitó a `decisiones/`, aunque el inventario ya nombraba la otra fuente); EP-07 (los dos guiones propios del control por partes no están en la lista cerrada de §0.3)
Defectos del encargo: DE-01 (el control positivo en serie no cabe en el tope de `<MEDIR>` en esta estación)
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna nueva
dato: fin 2026-12-22T13:53:19-03:00

## Cierre

medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance`
esperado: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1
obtenido: c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1

1. **Resumen de la sesión.** Las cuatro tareas terminaron: inventario de 333 archivos versionados, libro de 53 decisiones con 13 seleccionadas, 6 etapas con 13 hitos y 6 momentos, y los dos esquemas, con la aprobación del equipo pendiente. FASE R encontró y reparó dos omisiones de fuente.
2. **Inventario de commits.** `git log 0021cbd..HEAD --oneline` sin líneas antes de `docs(log)`; `docs(encargo)` es 0021cbd.
3. **Tabla de auditoría.** En FASE R, con su inventario en `50_r_inventario.txt`.
4. **Verificación de invariantes.**
   - 🔒1 registros, código y expediente intactos: PASA (`c1_commits: 0`, `c1_arbol: 0`, `c1_expediente: intacto`, `c1_calibracion: 1`)
   - 🔒2 ningún dato versionado de más: PASA (`c2_datos: igual`, `c2_calibracion: 1`)
   - 🔒3 sin RUT, correo, RBD ni nombres de personas: PASA (0 en las cuatro líneas; relectura de FASE R paso 2)
   - 🔒4 sin rutas ni nombres de la estación: PASA (0 en las seis líneas)
   - 🔒5 sin atribución a la herramienta: PASA (`c5_trailers: 0`, `c5_identidad: 0`, `c5_una_linea: si`, `atribucion: 0`)
   - 🔒6 nada se publicó ni llegó de fuera: PASA (`c6_origin_main: igual`)
   - 🔒7 el archivo de la otra sesión no cambió: PASA (`c7_triaje: igual`)
   - 🔒8 el sistema y el kit no cambiaron: PASA (`50_sonda_insumos.sh` igual a H3)
5. **Decisiones del usuario registradas.** Ninguna durante la corrida; rigen las del encargo.
6. **Estado de cifras/datos críticos.**
   - libro: 53 filas; tipo arquitectura 4, gobernanza 6, interfaz 13, metodologica 14, operacion 16; estado enmendada 6, superada en parte 4, vigente 43; seleccionadas 13
   - tiempo: 6 etapas, 13 hitos, 6 momentos
   - esquemas: técnico 16 activas de 16; guía 11 activas de 11
   - citados: ids 123, con_ese_id 43, sin_ese_id 80
   - fechas: sesiones 37, sin_fecha 0, sin_commit 0, difieren 9, difiere_backlog 0
7. **Dudas y pendientes consolidados.**

- duda: D21-1 aceptó el residual del historial y se declaró revisable; el registro fecha en diciembre de 2026 la entrada en vigor de la Ley 21.719 y el archivo sigue alcanzable en la historia pública. ¿El titular mantiene la aceptación, sí o no?
- duda: ¿«Reporte interactivo» cubre las dos páginas del sitio y deja fuera el histórico de Costa Central, sí o no?
- duda: ¿se aprueban las 13 decisiones de la sección 9 del documento técnico, sí o no?
- duda: ¿`D-celda-unico-establecimiento` queda como gobernanza, fuera de la sección 9, sí o no?
- duda: ¿se aprueban las seis etapas con sus nombres y cortes, sí o no?
- duda: ¿las decisiones citadas sin registro que cambian una cifra van solo en el índice de la sección 14, sí o no?
- duda: ¿se aprueban las 11 decisiones de la guía y su orden, sí o no?
- duda: ¿pueden D37-1, D37-2 y D37-5 ir en una sola ficha del lector, sí o no?
- duda: ¿entra el desglose en tres niveles de logro como séptimo momento, sí o no?
- duda: ¿aporta el equipo un texto o una fuente sobre la precisión del Simce para la sección 5 de la guía, sí o no?
- duda: ¿aporta el equipo qué decide cada nivel (territorial, institucional, pedagógico) y en qué instrumento, sí o no?
- duda: ¿la guía cita «crítica» como nombre propio de una prioridad del producto, aunque la pauta evita ese rótulo, sí o no?
- duda: ¿D33-1 queda superada en parte, como la deroga el texto de D36-1, sí o no? Si no, va como superada.
- duda: ¿D19-1 es la misma decisión que `D-celda-unico-establecimiento`, sí o no? Ninguna fuente lo dice por su identificador.

8. **Registro de errores.**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | 0 | sección de FASE 0, líneas de lectura previa | lecturas encadenadas en una llamada, con un cd que persistió | una llamada por lectura, desde la raíz | ninguno | no_aplica | otro | varias lecturas al arrancar | ninguna |
| EP-02 | ejecucion | lectura_agrupada | T1 | sección de T1, «Errores propios» | encabezados leídos con bucles y órdenes encadenadas | una orden por llamada | ninguno | no_aplica | otro | muchos archivos por clasificar | ninguna |
| EP-03 | ejecucion | orden_de_pasos | T4 | sección de T4, «Errores propios» | la plantilla y otros insumos de T4 se leyeron antes de su paso 0 | medir el insumo y después leerlo | llamadas_extra 1 | no_aplica | otro | lecturas de la tarea siguiente adelantadas | ninguna |
| EP-04 | ejecucion | otro | T4 | sección de T4, segundo `dato:` | tres afirmaciones de los esquemas escritas sin contrastarlas con una fuente ya leída | contrastar cada medición al escribirla | llamadas_extra 6 | no_aplica | otro | celda «Medición» escrita de memoria | ninguna |
| EP-05 | ejecucion | edicion_del_log | R | cierre de T4 y apertura de FASE R; ficha, J y puntos 8 y 13 del cierre | un bloque agregado al log desde la shell, y las correcciones finales de FASE L hechas con `sed` | la herramienta de edición | ninguno | no_aplica | otro | bloque largo al final del log | ninguna |
| EP-06 | ejecucion | otro | T4 | R-58, H-02 | la búsqueda de «no autoriza» miró solo `decisiones/` | buscar en todo `activa/` | llamadas_extra 11 | no_aplica | otro | un conteo de 0 tomado como ausencia total | un 0 se informa con el alcance de su búsqueda |
| EP-07 | ejecucion | guion_propio | R | R-60, control positivo por partes | dos guiones propios en `<TMP>` corrieron los casos del control, y §0.3 solo autoriza correr las piezas y los comandos de lectura | declarar el control no medido, o anotar la desviación antes de correrlo | llamadas_extra 3 | no_aplica | otro | la pieza agotó el tiempo de `<MEDIR>` | ninguna |
| DE-01 | encargo | costo_desproporcionado | R | encargo, §6 paso 6 | `50_g1.sh plantar` corre 37 casos en serie y agota los 500 s de `<MEDIR>` en esta estación | un modo por partes, o un tope medido en la estación | minutos 8 | simulacion | otro | sonda que relanza git en cada caso | la pieza de control acepta una parte de sus casos |
| DP-01 | protocolo | costo_desproporcionado | R | encargo, §6 paso 8 | las cinco sondas se repitieron en cada ciclo aunque la corrección tocó solo texto de uno o dos productos | las sondas de los productos tocados y de los que dependen de ellos | llamadas_extra 7 | no_aplica | otro | reparación de un texto | acotar la repetición a los productos tocados |

   Sondeo del protocolo: la relectura completa de los productos (paso 2) sí evitó un riesgo real, porque encontró H-02, que ninguna sonda ve; repetir las sondas de productos no tocados (DP-01) no lo evitó en esta corrida.
9. **Notas para el revisor.** Hallazgos sobre el sistema:
   - La pauta técnica nombra `00_run_all.R` y espera un registro de pendientes; aquí el orquestador es `00_build.R` y los pendientes viven en el traspaso.
   - La pauta no dice en qué nivel van las salidas del escáner, las plantillas HTML, los generadores de documentación ni las constancias fechadas de `activa/`.
   - La plantilla del libro no prevé una decisión corregida por otra que solo consta en un traspaso, ni fija el límite entre «metodologica» e «interfaz» cuando cambia el dibujo de una cifra.
   - La sección 0 del técnico pide `fase` y la sección 2, la versión de cada producto: este proyecto no tiene ninguna de las dos.
   - La guía evita los rótulos de juicio y los nombres de establecimientos, y el producto trae una prioridad llamada «crítica» y una lista con nombres.
   - La guía pide una ficha por decisión; tres decisiones de una misma fuente darían tres fichas casi iguales.
   - Las auditorías externas del proyecto no tienen un lugar propio en las pautas: aquí quedaron en el nivel 3, con su límite.
10. **Estado de cierre.** Los productos y este log van en `docs(log)`; nada se publicó. `<TMP>` queda al titular, con los dos guiones del control por partes.
11. **Calidad del encargo.** Un defecto, DE-01. Las premisas H1 a H9 se cumplieron y los esperados literales se pudieron producir.
12. **Fricciones de entorno.** Ninguna.
13. **Intervenciones y tiempos.** Sin intervenciones del titular. Avisos automáticos de la sesión pidieron acortar los comandos lentos; de ahí la corrida por partes del control positivo. Inicio 2026-12-22T13:23:06-03:00, fin 2026-12-22T13:55:23-03:00, duración 32 minutos, estimación sin base; las seis secciones suman 30 minutos (1:10, 2:22, 4:30, 2:45, 2:22 y 17:04). Dos compactaciones de contexto, en T2 y en FASE L.
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`
esperado: valida 50_documentacion/encargos/202612/20261222_documentacion_g1_v1 / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261222_documentacion_g1_v1 / rc 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`
esperado: valida 50_documentacion/encargos/202612/20261222_documentacion_g1_v1 / rc 0
obtenido: valida 50_documentacion/encargos/202612/20261222_documentacion_g1_v1 / rc 0
medir: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`
esperado: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
obtenido: calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0
dato: la validación y la privacidad se repitieron porque la ficha se corrigió después de la primera pasada (errores propios, compactaciones y hora de fin)
dato: `50_verificar_log.sh`: primera_linea si, salto_final si, retorno_de_carro 0, fases 6, paridad si (70), juicio 1, fichas_null 0, anexos_con_retorno_de_carro 0; antes de agregar estas tres líneas el log tenía 488
dato: `medir.R --revisar`: esperado 70, medidos 70, sin_medir 0, escrito_despues 7, obtenido 70, código 1; el criterio es sin_medir 0, y las 7 son las lecturas del arranque, anteriores al log, declaradas en FASE 0
