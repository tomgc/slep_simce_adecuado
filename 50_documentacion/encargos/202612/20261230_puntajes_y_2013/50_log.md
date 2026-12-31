---
expediente: 50_documentacion/encargos/202612/20261230_puntajes_y_2013
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "e5d35cb74fc9316608e7d440a9cc583b"
origen: ninguno
inicio: 2026-12-31T08:41:09-03:00
fin: 2026-12-31T08:57:11-03:00
hash_inicial: "129a49b"
hash_final: "0dedf2e"
auditoria_redaccion: {nivel: 3, puntaje: 6, rondas: 1, bloquea: 0, corregir: 9, menor: 11, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 4, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 1, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 2
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 16, espera_humana_min: 0, duracion_activa_min: 16, desvio_estimacion: 1.23}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: puntajes promedio Simce, marcas de 2015 y estándares de 2013

- **Meta:** que el pipeline escriba `simce_puntaje_rbd.parquet` igual a lo que midió la ficha, que el motor diga que el significado de las marcas de 2015 no está publicado, que el motor y la vista sumen 2013 sin mover ninguna cifra desde 2014, y que el código y los documentos queden publicados en `main`, con el sitio (`docs/`) sin tocar
- **Repo y rama:** slep_simce_adecuado main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`. Con red solo para `git fetch`, `git pull` y el push. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 6: C1, C4, C6 y C8); anexo al final
- MARCO: `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- PEDIDOS: P-59a de `slep_ficha_establecimiento` y P-76
- Grafo: T1 y T2 no dependen de ninguna; T3 depende de T1 y T2; T4 depende de T3

## J. Juicio
- Meta y resultado: que el pipeline escriba `simce_puntaje_rbd.parquet` igual a lo que midió la ficha, que el motor diga que el significado de las marcas de 2015 no está publicado, que el motor y la vista sumen 2013 sin mover ninguna cifra desde 2014, y que el código y los documentos queden publicados en `main`, con el sitio (`docs/`) sin tocar → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada; T4 completada
- Commits: 4 en 129a49b..0dedf2e, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 6); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/9/11; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas desde 2014: candado 3 PASA, y D15 de la bateria de la vista; 2013 se suma
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: ninguna
- Calidad del encargo: ninguno
- Dudas abiertas: 2; T4, La decision D40-2 (fila Decimales) dice que las dos paginas suman estudiantes y redondean una sola vez. Es cierto en la vista; el motor guarda cada cifra con dos decimales y muestra uno, en todos los anos y desde antes de este encargo, y 1.274 de sus 50.297 celdas se corren un decimo por eso (158 de 4.922 en 2013, 131 de 4.910 en 2014). No toque el motor, porque moveria cifras publicadas desde 2014, ni el texto de la decision. Pregunta: se corrige la frase de D40-2 (si) o se pide que el motor tambien redondee una sola vez (no)?; T4, La suite de documentacion (50_documentacion/suite/documentar.R y sus HTML) todavia dice que la serie empieza en 2014. No esta en el ALCANCE y generarla pide red, asi que no se toco. Pregunta: se actualiza en un encargo aparte, si o no?
- Errores propios: 1 en el registro
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: Revisar 40_salidas/motor_comparacion.html y 40_salidas/trayectorias_traspasos.html, y autorizar la publicacion del sitio (docs/), que este encargo no toca
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 16 min (activa 16); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-31T08:41:09-03:00
dato: partida bf61d5b
dato: encargo_md5 e5d35cb74fc9316608e7d440a9cc583b
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md`
esperado: 
obtenido: 
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh premisas | tail -1`
esperado: PREMISAS: 4 DE 4
obtenido: PREMISAS: 4 DE 4
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh bases | tail -1`
esperado: BASES: 19 DE 19
obtenido: BASES: 19 DE 19
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh entorno | tail -1`
esperado: comparadas: 7 | difieren: 0
obtenido: comparadas: 7 | difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh construir | tail -1`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh vista | tail -1`
esperado: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
obtenido: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh guardar partida | tail -1`
esperado: GUARDADAS: 8
obtenido: GUARDADAS: 8
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh candado 2 | tail -1`
esperado: CANDADO 2: catalogo 2992 07719a36f9949145de8631d4b5ddd2dd, planilla intacta, postergaciones intacto
obtenido: CANDADO 2: catalogo 2992 07719a36f9949145de8631d4b5ddd2dd, planilla intacta, postergaciones intacto
dato: H0 a H7 calzan con lo esperado; la consola es la version 2.1.358 (minimo 2.1.354). Las baterias no se corren aqui, como dice el encargo
Estado: completada
Commits: 129a49b docs(encargo): puntajes_y_2013
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 18 rutas en sus commits: 50_documentacion/encargos/202612/20261230_puntajes_y_2013/50_encargo.md, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T1_blobs.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T1_parche.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T2_blobs.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T2_parche.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T3_blobs.txt, 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_T3_parche.txt y 10 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:42:33-03:00

### FASE T1: El producto de puntajes promedio
dato: inicio 2026-12-31T08:42:34-03:00
dato: partida 129a49b
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh aplicar T1 | tail -1`
esperado: APLICADO: T1, 5 archivos
obtenido: APLICADO: T1, 5 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh blobs T1 | tail -1`
esperado: BLOBS: 5 DE 5
obtenido: BLOBS: 5 DE 5
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh construir | tail -1`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh casos | tail -1`
esperado: CASOS: 14, rc 0
obtenido: CASOS: 14, rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh puntajes | tail -1`
esperado: PUNTAJES: 387496 filas, 0 llaves repetidas, 74 grupos | esperado igual | registro calza
obtenido: PUNTAJES: 387496 filas, 0 llaves repetidas, 74 grupos | esperado igual | registro calza
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh cambios partida | tail -1`
esperado: CAMBIOS: intermedios ninguno | motor ninguno | resto 0 lineas | desde 2014 igual | motivos 0 de ninguno
obtenido: CAMBIOS: intermedios ninguno | motor ninguno | resto 0 lineas | desde 2014 igual | motivos 0 de ninguno
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh vista | tail -1`
esperado: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
obtenido: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
Estado: completada
Commits: e2420b7 feat(puntajes): el paso 35 escribe los puntajes promedio Simce desde 1998 para la ficha (D40-1)
Cambios sustantivos: El paso 35 escribe simce_puntaje_rbd.parquet y su registro; las 19 bases de 1998 a 2013 se leen de la carpeta de datos de la ficha con su md5 (D40-1). Diff leido completo
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 5 rutas en sus commits: .Renviron.example, 00_build.R, 10_utils/10_bases_simce.R, 10_utils/10_puntajes.R, 30_procesamiento/35_generar_puntajes.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: construir rc 0, casos 14, puntajes igual a lo que midio la ficha; intermedios, motor y vista sin ningun cambio. Las baterias no se corren en esta tarea, como dice el encargo
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:43:59-03:00

### FASE T2: Las marcas de 2015
dato: inicio 2026-12-31T08:44:00-03:00
dato: partida e2420b7
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh aplicar T2 | tail -1`
esperado: APLICADO: T2, 6 archivos
obtenido: APLICADO: T2, 6 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh blobs T2 | tail -1`
esperado: BLOBS: 6 DE 6
obtenido: BLOBS: 6 DE 6
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh construir | tail -1`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh cambios partida | tail -1`
esperado: CAMBIOS: intermedios ninguno | motor meta,simbologia | resto 1 lineas | desde 2014 igual | motivos 136 de 2015
obtenido: CAMBIOS: intermedios ninguno | motor meta,simbologia | resto 1 lineas | desde 2014 igual | motivos 136 de 2015
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh vista | tail -1`
esperado: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
obtenido: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh guardar T2 | tail -1`
esperado: GUARDADAS: 8
obtenido: GUARDADAS: 8
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh baterias | tail -1`
esperado: BATERIAS: motor 18 DE 18, vista 36 DE 36
obtenido: BATERIAS: motor 18 DE 18, vista 36 DE 36
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh motor_de_antes partida | tail -1`
esperado: MOTOR DE ANTES: fallan M18
obtenido: MOTOR DE ANTES: fallan M18
Estado: completada
Commits: f6a69a6 fix(simbologia): las marcas de 2015 dicen que su significado no esta publicado (D40-3)
Cambios sustantivos: Los codigos 1, 2 y 4 de 2015 llevan un motivo propio que dice que su significado no esta publicado; el motivo lo elige el codigo junto con el ano (D40-3). cod_simbologia no cambia. Diff leido completo
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 6 rutas en sus commits: 10_utils/10_configuracion.R, 10_utils/10_utils.R, 30_procesamiento/31_leer_normalizar.R, 30_procesamiento/33_generar_html.R, 30_procesamiento/33_motor_template.html, 30_procesamiento/33_verificar_motor.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: construir rc 0; cambian solo 136 motivos de 2015 y una linea de texto; motor 18 de 18, vista 36 de 36; el motor de la partida falla solo M18
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:49:52-03:00

### FASE T3: Los estandares de 2013
dato: inicio 2026-12-31T08:49:53-03:00
dato: partida f6a69a6
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh aplicar T3 | tail -1`
esperado: APLICADO: T3, 7 archivos
obtenido: APLICADO: T3, 7 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh blobs T3 | tail -1`
esperado: BLOBS: 7 DE 7
obtenido: BLOBS: 7 DE 7
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh construir | tail -1`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh casos | tail -1`
esperado: CASOS: 14, rc 0
obtenido: CASOS: 14, rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh puntajes | tail -1`
esperado: PUNTAJES: 387496 filas, 0 llaves repetidas, 74 grupos | esperado igual | registro calza
obtenido: PUNTAJES: 387496 filas, 0 llaves repetidas, 74 grupos | esperado igual | registro calza
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh cambios T2 | tail -1`
esperado: CAMBIOS: intermedios simce_comunal,simce_rbd | motor datos,meta,rbd_gse,rbds_por_nivel,simbologia,simce_rbd | resto 6 lineas | desde 2014 igual | motivos 0 de ninguno
obtenido: CAMBIOS: intermedios simce_comunal,simce_rbd | motor datos,meta,rbd_gse,rbds_por_nivel,simbologia,simce_rbd | resto 6 lineas | desde 2014 igual | motivos 0 de ninguno
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh cambios T2 --plantar | tail -1`
esperado: CAMBIOS: intermedios simce_comunal,simce_rbd | motor datos,meta,rbd_gse,rbds_por_nivel,simbologia,simce_rbd | resto 6 lineas | desde 2014 distinto | motivos 0 de ninguno
obtenido: CAMBIOS: intermedios simce_comunal,simce_rbd | motor datos,meta,rbd_gse,rbds_por_nivel,simbologia,simce_rbd | resto 6 lineas | desde 2014 distinto | motivos 0 de ninguno
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh vista | tail -1`
esperado: VISTA: 6aa4590c6768187921087c415ab69e2b
obtenido: VISTA: 6aa4590c6768187921087c415ab69e2b
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh sonda_2013 | tail -1`
esperado: SONDA 2013: 15567 con resultado, 132 con simbologia, 1 fuera por su suma | por grupo 2m lect 2748, 2m mate 2741, 4b lect 5039, 4b mate 5039 | parquet igual
obtenido: SONDA 2013: 15567 con resultado, 132 con simbologia, 1 fuera por su suma | por grupo 2m lect 2748, 2m mate 2741, 4b lect 5039, 4b mate 5039 | parquet igual
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh baterias | tail -1`
esperado: BATERIAS: motor 18 DE 18, vista 38 DE 38
obtenido: BATERIAS: motor 18 DE 18, vista 38 DE 38
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh motor_de_antes T2 | tail -1`
esperado: MOTOR DE ANTES: fallan M3
obtenido: MOTOR DE ANTES: fallan M3
Estado: completada
Commits: dab4f55 feat(serie): el motor y la vista suman los estandares de 2013, con el referente fijo en 2014 (D40-2)
Cambios sustantivos: La serie empieza en 2013 con las dos bases de texto de ese ano; el referente queda anclado en 2014 y la vista redondea una sola vez tambien en 2013 (D40-2). Diff leido completo
Verificación: los tripletes de arriba (11 mediciones)
Alcance: 7 rutas en sus commits: 10_utils/10_configuracion.R, 30_procesamiento/31_leer_normalizar.R, 30_procesamiento/33_motor_template.html, 30_procesamiento/33_verificar_motor.R, 30_procesamiento/36_funciones_trayectorias.R, 30_procesamiento/36_trayectorias_template.html, 30_procesamiento/36_verificar_trayectorias.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: construir rc 0, casos 14, puntajes igual, sonda 2013 igual al parquet, desde 2014 igual (y distinto con el dato plantado); motor 18 de 18, vista 38 de 38; el motor de T2 falla solo M3
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:55:34-03:00

### FASE T4: La documentacion lo dice
dato: inicio 2026-12-31T08:55:35-03:00
dato: partida dab4f55
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh aplicar T4 | tail -1`
esperado: APLICADO: T4, 12 archivos
obtenido: APLICADO: T4, 12 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh blobs T4 | tail -1`
esperado: BLOBS: 12 DE 12
obtenido: BLOBS: 12 DE 12
Estado: completada
Commits: 0dedf2e docs(simce): decisiones D40-1, D40-2 y D40-3 y documentos al dia
Cambios sustantivos: Tres decisiones nuevas, una nota en tres decisiones anteriores y seis documentos vigentes. Diff leido y contrastado con el codigo y con un recuento propio de sus cifras (FASE R)
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 12 rutas en sus commits: 50_documentacion/activa/decisiones/20260924_decision_datos_vista_trayectorias.md, 50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md, 50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md, 50_documentacion/activa/decisiones/20261230_decision_estandares_2013.md, 50_documentacion/activa/decisiones/20261230_decision_marcas_2015.md, 50_documentacion/activa/decisiones/20261230_decision_puntajes_y_bases_historicas.md, 50_documentacion/activa/documentacion_tecnica_v1.md, 50_documentacion/activa/gobernanza_datos.md y 4 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: 2 dudas, en el cierre
dato: fin 2026-12-31T08:55:41-03:00

### FASE R: Auditoria y reparacion
dato: inicio 2026-12-31T08:56:02-03:00
dato: partida 0dedf2e
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh candado 1 | tail -1`
esperado: CANDADO 1: 0 rutas cambiadas
obtenido: CANDADO 1: 0 rutas cambiadas
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh candado 3 | tail -1`
esperado: CANDADO 3: desde 2014 igual, motivos 136 de 2015
obtenido: CANDADO 3: desde 2014 igual, motivos 136 de 2015
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh candado 4 | tail -1`
esperado: CANDADO 4: 0 archivos de datos nuevos o cambiados, BASES: 19 DE 19
obtenido: CANDADO 4: 0 archivos de datos nuevos o cambiados, BASES: 19 DE 19
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r8.R | tail -1`
esperado: ALCANCE: 0 rutas de tareas sin tocar, 0 ajenas | rut 0, correo 0, ruta 0, firma 0 | control detectado
obtenido: ALCANCE: 0 rutas de tareas sin tocar, 0 ajenas | rut 0, correo 0, ruta 0, firma 0 | control detectado
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh candado 2 | tail -1`
esperado: CANDADO 2: catalogo 2992 07719a36f9949145de8631d4b5ddd2dd, planilla intacta, postergaciones intacto
obtenido: CANDADO 2: catalogo 2992 07719a36f9949145de8631d4b5ddd2dd, planilla intacta, postergaciones intacto
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r3.R | tail -1`
esperado: REFERENTE: ancla 2014 1333, ancla 2013 1356
obtenido: REFERENTE: ancla 2014 1333, ancla 2013 1356
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r1.R | tail -1`
esperado: PROMEDIOS: 4b 1999 5468 1336754 5468 1343326 | 2m 2010 2629 687217 2628 678609 | igual
obtenido: PROMEDIOS: 4b 1999 5468 1336754 5468 1343326 | 2m 2010 2629 687217 2628 678609 | igual
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r6.R | tail -1`
esperado: MOTOR PAGINA: 50297 celdas, evaluados iguales, alejadas mas de 0.005 0 | un decimal corrido: 2013 158 de 4922, 2014 131 de 4910, 2025 123 de 5157, toda la serie 1274 de 50297
obtenido: MOTOR PAGINA: 50297 celdas, evaluados iguales, alejadas mas de 0.005 0 | un decimal corrido: 2013 158 de 4922, 2014 131 de 4910, 2025 123 de 5157, toda la serie 1274 de 50297
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r2.R | tail -1`
esperado: ESTANDARES 2014 2m: lect 2673 y 2673, mate 2690 y 2690 | igual
obtenido: ESTANDARES 2014 2m: lect 2673 y 2673, mate 2690 y 2690 | igual
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh ensayo_push | tail -1`
esperado: ENSAYO: rc 0
obtenido: ENSAYO: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh propio r8.R | tail -1`
esperado: ALCANCE: 5 mensajes, 0 rutas de tareas sin tocar, 0 ajenas | rut 0, correo 0, ruta 0, firma 0 | control detectado
obtenido: ALCANCE: 5 mensajes, 0 rutas de tareas sin tocar, 0 ajenas | rut 0, correo 0, ruta 0, firma 0 | control detectado

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | El producto trae los promedios de la Agencia | propio r1.R, lectura con strsplit de 4b 1999 y 2m 2010 | mismas filas y sumas que las bases | iguales en las 4 pruebas | ninguna | ninguna | e2420b7 | no aplica |
| R-02 | Los estandares de 2014 en 2m salen de su xlsx sin cambios | propio r2.R, fila a fila | iguales | 2673 y 2690 filas, iguales | ninguna | ninguna | dab4f55 | no aplica |
| R-03 | El grupo de referencia tiene 1.333 establecimientos | propio r3.R, sin los Servicios Locales de 2027, que son ola por traspasar (D39-3) | 1333 con ancla 2014 | 1333, y 1356 con ancla 2013 | ninguna | ninguna | dab4f55 | no aplica |
| R-04 | Las celdas del motor salen de los resultados por establecimiento, tambien en 2013 | propio r6.R, sobre el JSON de la pagina | ninguna alejada mas de 0,005 | 0 de 50297 | ninguna | ninguna | dab4f55 | no aplica |
| R-05 | D40-2 dice que las dos paginas redondean una sola vez | propio r6.R | 0 celdas corridas un decimo en el motor | 1274 de 50297, en todos los anos, desde antes del encargo | ADVIERTE | duda anotada en T4; no se toca el motor ni la decision | 0dedf2e | no aplica |
| R-06 | Las cifras de las tres decisiones y de los documentos son las medidas | propio r7.R y lectura de las notas de la vista | 157920 y 1831 filas; 828 y 834; 30036 de 44334; 80 y 335 de Nuble; 2103 promedios en 0; 17, 82 y 37 marcas de 2015; mediana 2,0; correlacion 0,51 | las mismas | ninguna | ninguna | 0dedf2e | no aplica |
| R-07 | Alcance, datos personales y firmas | propio r8.R, con control plantado | 0 rutas ajenas y 0 hallazgos en 5 commits y el log | 0 y 0; control detectado | ninguna | ninguna | 0dedf2e | medido de nuevo tras corregir el script |
| R-08 | Los diffs de T1 a T4 no contradicen el resto del repositorio | lectura completa y git grep de los anos de la serie | sin textos vigentes con el inicio en 2014 | la suite de documentacion lo conserva | ADVIERTE | duda anotada en T4 | 0dedf2e | no aplica |
| R-09 | La revision ve un caso malo | motor_de_antes partida y T2; cambios T2 --plantar | fallan M18 y M3; desde 2014 distinto | lo mismo | ninguna | ninguna | dab4f55 | no aplica |
| R-10 | El push pasa su gancho | ensayo_push, con el remoto sin commits nuevos | rc 0 | rc 0 | ninguna | ninguna | 0dedf2e | no aplica |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (11 mediciones)
Alcance: ninguna ruta versionada; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: T4 no toca codigo y no hubo reparaciones: valen las PRUEBAS de T3 (build rc 0, casos 14, puntajes igual, motor 18 de 18, vista 38 de 38)
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-31T08:57:07-03:00

## Cierre

1. **Resumen:** meta cumplida; 4 de 4 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - e2420b7 feat(puntajes): el paso 35 escribe los puntajes promedio Simce desde 1998 para la ficha (D40-1)
   - f6a69a6 fix(simbologia): las marcas de 2015 dicen que su significado no esta publicado (D40-3)
   - dab4f55 feat(serie): el motor y la vista suman los estandares de 2013, con el referente fijo en 2014 (D40-2)
   - 0dedf2e docs(simce): decisiones D40-1, D40-2 y D40-3 y documentos al dia
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, el sitio no cambia: PASA (0 rutas cambiadas en docs, renv.lock y 40_salidas)
   - 🔒 2, catalogo de SLEP, planilla y postergaciones: PASA (2992 07719a36f9949145de8631d4b5ddd2dd, intacta, intacto)
   - 🔒 3, ninguna cifra desde 2014 cambia: PASA (desde 2014 igual, motivos 136 de 2015)
   - 🔒 4, ninguna base entra al repositorio: PASA (0 archivos de datos nuevos, 19 de 19 bases intactas)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas desde 2014: candado 3 PASA, y D15 de la bateria de la vista; 2013 se suma
7. **Dudas y pendientes consolidados:** ninguno; las dudas, en las líneas que siguen

- duda: T4, La decision D40-2 (fila Decimales) dice que las dos paginas suman estudiantes y redondean una sola vez. Es cierto en la vista; el motor guarda cada cifra con dos decimales y muestra uno, en todos los anos y desde antes de este encargo, y 1.274 de sus 50.297 celdas se corren un decimo por eso (158 de 4.922 en 2013, 131 de 4.910 en 2014). No toque el motor, porque moveria cifras publicadas desde 2014, ni el texto de la decision. Pregunta: se corrige la frase de D40-2 (si) o se pide que el motor tambien redondee una sola vez (no)?
- duda: T4, La suite de documentacion (50_documentacion/suite/documentar.R y sus HTML) todavia dice que la serie empieza en 2014. No esta en el ALCANCE y generarla pide red, asi que no se toco. Pregunta: se actualiza en un encargo aparte, si o no?

8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | guion_propio | FASE R | sin cita | la primera revision de alcance no leyo los mensajes de commit: el formato de git log llevaba espacios y el comando fallo sin detener el script | detenerse si no hay mensajes | llamadas_extra 1 | no_aplica | otro | system2 parte los argumentos con espacios | comprobar que la entrada de una revision no este vacia |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** Revisar 40_salidas/motor_comparacion.html y 40_salidas/trayectorias_traspasos.html, y autorizar la publicacion del sitio (docs/), que este encargo no toca
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-31T08:41:09-03:00, fin 2026-12-31T08:57:11-03:00.

dato: mediciones 47, sin medir.R 0, con resultado 47
