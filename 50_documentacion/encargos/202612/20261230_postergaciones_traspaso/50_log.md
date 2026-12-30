---
expediente: 50_documentacion/encargos/202612/20261230_postergaciones_traspaso
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "43618ab52d432c3931ab2f4f2e573b1f"
origen: ninguno
inicio: 2026-12-30T10:11:07-03:00
fin: 2026-12-30T10:17:50-03:00
hash_inicial: "6df2f1e"
hash_final: "1d40f84"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 2, bloquea: 0, corregir: 8, menor: 10, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 3, total: 3}
errores_por_origen: {ejecucion: 2, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 7, espera_humana_min: 0, duracion_activa_min: 6, desvio_estimacion: 0.46}
push: "no"
---

# Log: Encargo autónomo dirigido por meta: comunas que postergaron su traspaso y catálogo de SLEP hasta 2027

- **Meta:** que el motor y la vista de trayectorias apliquen el archivo común de postergaciones, que el catálogo llegue hasta `ANIO_EN_CURSO` en 2027, las dos cosas con su prueba, que `sleps_chile.parquet` dé `2992 07719a36f9949145de8631d4b5ddd2dd`, que no cambie nada fuera de los cuatro SLEP previstos y que todo quede en commits locales de `main`, sin publicar
- **Repo y rama:** slep_simce_adecuado main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`; `slep_categoria_desempeno` y `slep_idps` son carpetas hermanas (`..`). Con red solo para `git fetch` y `git pull`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 2 (puntaje 3: C1 y C8); anexo al final
- MARCO: `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- Grafo: T1 → T2; T3 no depende de ninguna

## J. Juicio
- Meta y resultado: que el motor y la vista de trayectorias apliquen el archivo común de postergaciones, que el catálogo llegue hasta `ANIO_EN_CURSO` en 2027, las dos cosas con su prueba, que `sleps_chile.parquet` dé `2992 07719a36f9949145de8631d4b5ddd2dd`, que no cambie nada fuera de los cuatro SLEP previstos y que todo quede en commits locales de `main`, sin publicar → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 3 en 6df2f1e..1d40f84, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 2; BLOQUEA/CORREGIR/MENOR = 0/8/10; MENOR abiertos 0
- Invariantes: 3/3 PASA; FALLA: ninguno.
- Cifras críticas: intactas: ningun resultado de un establecimiento cambia (candado 3 y R-02); cambian solo el catalogo de SLEP y los resumenes de los cuatro SLEP previstos
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: FASE 0, H4, H5 y H6 se midieron a la vez, no una después de otra: son lecturas independientes, y el resultado es el mismo; en T1 van juntas las mediciones que no dependen entre sí, para acortar la espera; FASE R, baterias y motor_de_antes corrieron a la vez, y las lecturas independientes de T1 y de la FASE R tambien, para acortar la espera; todas dieron lo esperado salvo las dos ya anotadas
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: 2 en el registro
- Qué debe verificar el revisor por sí mismo: con la nueva regla de .gitignore, todo archivo nuevo en 20_insumos/auxiliares/ queda ignorado, de cualquier tipo; los ya versionados siguen versionados
- No publicado / queda al usuario: decidir la publicacion de los tres productos cuando los tres den 2992 07719a36f9949145de8631d4b5ddd2dd; aqui ya lo da, y main queda con los commits locales. Para publicar este: git push origin main, y despues la copia a docs/ con su revision
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 7 min (activa 6); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-30T10:11:07-03:00
dato: partida 3263107
dato: encargo_md5 43618ab52d432c3931ab2f4f2e573b1f
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md`
esperado: 
obtenido: 
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh premisas | tail -1`
esperado: PREMISAS: 5 DE 5
obtenido: PREMISAS: 5 DE 5
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh entorno | tail -1`
esperado: comparadas: 8 | difieren: 0
obtenido: comparadas: 8 | difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh construir`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh vista`
esperado: VISTA: da46d8aed288b76ccea9a9a89f48dbfd
obtenido: VISTA: da46d8aed288b76ccea9a9a89f48dbfd
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh guardar`
esperado: GUARDADAS: 8
obtenido: GUARDADAS: 8
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh huella`
esperado: HUELLA: 3057 d7aeb820bbdb5eec0f8218e8d99e09eb | 45 SLEP, 216 comunas | 2027: 9 SLEP, 48 comunas, 720 establecimientos
obtenido: HUELLA: 3057 d7aeb820bbdb5eec0f8218e8d99e09eb | 45 SLEP, 216 comunas | 2027: 9 SLEP, 48 comunas, 720 establecimientos
Estado: completada
Commits: 6df2f1e docs(encargo): postergaciones_traspaso
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 12 rutas en sus commits: 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/50_encargo.md, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T1_blobs.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T1_parche.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T2_blobs.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T2_parche.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T3_blobs.txt, 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_T3_parche.txt y 4 más; árbol limpio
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
dato: fin 2026-12-30T10:12:14-03:00

### FASE T1: el motor y la vista aplican el archivo comun
dato: inicio 2026-12-30T10:12:15-03:00
dato: partida 6df2f1e
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh aplicar T1`
esperado: APLICADO: T1, 9 archivos
obtenido: APLICADO: T1, 9 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh blobs T1`
esperado: BLOBS: 9 DE 9
obtenido: BLOBS: 9 DE 9
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh construir`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh baterias | tail -1`
esperado: BATERIAS: motor 17 DE 17, vista 36 DE 36
obtenido: BATERIAS: motor 17 DE 17, vista 36 DE 36
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh motor_de_antes`
esperado: MOTOR DE ANTES: fallan M17
obtenido: MOTOR DE ANTES: fallan M17
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh casos`
esperado: CASOS: 9, rc 0
obtenido: CASOS: 9, rc 0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh cambios | tail -1`
esperado: CAMBIOS: intermedios sleps_chile | motor alertas,sleps | resto igual si | SLEP 1308,1316,201,602 | comunas 13120,13605,2102,2103,6115 | filas -65 +0
obtenido: CAMBIOS: intermedios sleps_chile | motor alertas,sleps | resto igual si | SLEP 1308,1316,201,602 | comunas 13120,13605,2102,2103,6115 | filas -65 +0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh cambios --plantar | tail -1`
esperado: CAMBIOS: intermedios sleps_chile | motor alertas,datos,sleps | resto igual si | SLEP 1308,1316,201,602 | comunas 13120,13605,2102,2103,6115 | filas -65 +0
obtenido: CAMBIOS: intermedios sleps_chile | motor alertas,datos,sleps | resto igual si | SLEP 1308,1316,201,602 | comunas 13120,13605,2102,2103,6115 | filas -65 +0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh huella`
esperado: HUELLA: 2992 07719a36f9949145de8631d4b5ddd2dd | 45 SLEP, 211 comunas | 2027: 9 SLEP, 43 comunas, 655 establecimientos
obtenido: HUELLA: 2992 07719a36f9949145de8631d4b5ddd2dd | 45 SLEP, 211 comunas | 2027: 9 SLEP, 43 comunas, 655 establecimientos
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh vista`
esperado: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
obtenido: VISTA: f64b958fc18dcdf0c59e7d62aad1b85e
Estado: completada
Commits: 247abee feat(slep): cinco comunas que postergaron su traspaso salen de sus SLEP y el catalogo llega hasta 2027 (D39-2 y D39-3)
Cambios sustantivos: el paso 30 y leer_olas_directorio() aplican el archivo comun de postergaciones; ANIO_EN_CURSO queda en 2027 y el catalogo llega hasta ese año, en el mismo commit; la bateria de la vista corrige por su cuenta y M17 cuida el conjunto comun
Verificación: los tripletes de arriba (10 mediciones)
Alcance: 9 rutas en sus commits: .gitignore, 10_utils/10_postergaciones.R, 20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv, 30_procesamiento/30_construir_auxiliares.R, 30_procesamiento/33_verificar_motor.R, 30_procesamiento/36_funciones_trayectorias.R, 30_procesamiento/36_generar_trayectorias.R, 30_procesamiento/36_verificar_trayectorias.R y 1 más; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: construir rc 0, casos 9 de 9, huella esperada, motor 17 de 17, vista 36 de 36; sobre el motor de antes falla solo M17
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T10:15:25-03:00

### FASE T2: la documentacion lo dice
dato: inicio 2026-12-30T10:15:26-03:00
dato: partida 247abee
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh aplicar T2`
esperado: APLICADO: T2, 7 archivos
obtenido: APLICADO: T2, 7 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh blobs T2`
esperado: BLOBS: 7 DE 7
obtenido: BLOBS: 7 DE 7
Estado: completada
Commits: fb1ebdb docs(slep): decisiones D39-2 y D39-3 y documentos al dia
Cambios sustantivos: dos decisiones nuevas (D39-2 y D39-3), la enmienda de D37-2 y las cifras y fichas de la documentacion al dia; contrastadas con el codigo de T1 y con huella y cambios
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 7 rutas en sus commits: 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md, 50_documentacion/activa/decisiones/20261229_decision_postergaciones_traspaso.md, 50_documentacion/activa/decisiones/20261230_decision_anio_en_curso_2027.md, 50_documentacion/activa/documentacion_tecnica_v1.md, 50_documentacion/activa/gobernanza_datos.md, 50_documentacion/activa/manifiesto_insumos.md, README.md; árbol limpio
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
dato: fin 2026-12-30T10:15:45-03:00

### FASE T3: la evaluacion del encargo anterior
dato: inicio 2026-12-30T10:15:46-03:00
dato: partida fb1ebdb
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh aplicar T3`
esperado: APLICADO: T3, 2 archivos
obtenido: APLICADO: T3, 2 archivos
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh blobs T3`
esperado: BLOBS: 2 DE 2
obtenido: BLOBS: 2 DE 2
Estado: completada
Commits: 1d40f84 docs(evaluacion): directorio_canonico
Cambios sustantivos: evaluacion del encargo directorio_canonico y su hallazgo de auditoria marcado como corregido por 2445f27
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 2 rutas en sus commits: 50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md, 50_documentacion/encargos/202612/20261229_directorio_canonico/50_evaluacion.md; árbol limpio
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
dato: fin 2026-12-30T10:15:51-03:00

### FASE R: auditoria y reparacion
dato: inicio 2026-12-30T10:16:03-03:00
dato: partida 1d40f84
medir: `IFS=; . ${TMPDIR:-/tmp}/postergaciones.env; Rscript $T/r1.R | tail -1`
esperado: R1: iguales TRUE, quitadas 65, quedan 2992, control detecta
obtenido: R1: iguales TRUE, quitadas 65, quedan 2992, control detecta
medir: `IFS=; . ${TMPDIR:-/tmp}/postergaciones.env; Rscript $T/r3.R | tail -1`
esperado: R3: valor previo 2027-1, comunas del catalogo iguales TRUE, olas 2027 a 2029 2469, ola 2027 655, comunas posteriores a 2029 8
obtenido: R3: valor previo 2027-1, comunas del catalogo iguales FALSE, olas 2027 a 2029 2469, ola 2027 655, comunas posteriores a 2029 8
medir: `IFS=; . ${TMPDIR:-/tmp}/postergaciones.env; Rscript $T/r2.R | tail -1`
esperado: R2: 65 establecimientos, ficha igual TRUE, municipales 65, en un SLEP hoy 0, resultados iguales TRUE en 1199 filas, control detecta
obtenido: R2: 65 establecimientos, ficha igual TRUE, municipales 65, en un SLEP hoy 0, resultados iguales TRUE en 975 filas, control detecta
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh candado 2`
esperado: CANDADO 2: planilla intacta, archivo comun intacto
obtenido: CANDADO 2: planilla intacta, archivo comun intacto
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh candado 1`
esperado: CANDADO 1: 0 rutas cambiadas, commits publicados 0
obtenido: CANDADO 1: 0 rutas cambiadas, commits publicados 0
medir: `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh candado 3`
esperado: CANDADO 3: sleps_chile; alertas,sleps; resto igual si
obtenido: CANDADO 3: sleps_chile; alertas,sleps; resto igual si
medir: `IFS=; . ${TMPDIR:-/tmp}/postergaciones.env; Rscript $T/r3.R | tail -1`
esperado: R3: valor previo 2027-1, comunas del catalogo iguales TRUE, olas 2027 a 2029 2469, ola 2027 655, comunas posteriores a 2029 8
obtenido: R3: valor previo 2027-1, comunas del catalogo iguales TRUE, olas 2027 a 2029 2469, ola 2027 655, comunas posteriores a 2029 8
medir: `git diff --name-only 247abee..HEAD -- 00_build.R 10_utils 20_insumos 30_procesamiento renv.lock .gitignore | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
dato: R2, resultado que vale: ficha y resultados identicos en las 975 filas de los 65 establecimientos, antes y despues; el conteo no era una afirmacion del encargo
dato: R3: la comuna 12202 esta en la planilla con traspaso 2024 y no tiene establecimientos en el directorio, tampoco antes del cambio; por eso son 211 comunas y no 212
dato: la forma del encargo para el codigo propio falla aqui porque la ruta del temporal lleva espacios; se corrio igual con IFS vacio al comienzo

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | el catalogo nuevo es el de antes menos las cinco comunas | r1.R, con todas las columnas | iguales, 65 quitadas, 2992 quedan | igual | ninguna | ninguna | 247abee | control con una fila menos detectado |
| R-02 | los 65 establecimientos conservan comuna, dependencia y resultados en el motor | r2.R | ficha y resultados iguales, 65 municipales, 0 en un SLEP | igual, en 975 filas | ninguna | ninguna | 247abee | control con un resultado cambiado detectado |
| R-03 | comunas del catalogo, 655 de la ola 2027 y 2469 de las tres olas, desde la planilla | r3.R | iguales, 655 y 2469 | igual, con la correccion del guion | ninguna | ninguna | 247abee | la bateria de la vista cuenta lo mismo por su cuenta |
| R-04 | el indice de decisiones tiene 130 filas, 56 con registro y 74 sin el | recuento con awk del indice | 130, 56 y 74 | 130, 56 y 74 | ninguna | ninguna | fb1ebdb | no aplica |
| R-05 | la documentacion dice lo que hace el codigo | lectura del diff completo de T1, T2 y T3 | sin contradicciones | la fila de la bateria M1 a M17 conserva el ultimo resultado fechado, 16 de 16 el 2026-12-18; D39-2 trae el nuevo, 17 de 17 | ADVIERTE | se registra | fb1ebdb | no aplica |
| R-06 | alcance, datos personales y firmas | git diff y git status contra las rutas de las tareas; patron de RUT; autor y mensaje de los commits | 0 rutas fuera, 0 calces, 0 firmas | igual | ninguna | ninguna | 1d40f84 | no aplica |
| R-07 | las pruebas valen para el estado final | git diff de 247abee a HEAD en codigo, insumos y renv.lock | 0 archivos | 0 | ninguna | ninguna | 1d40f84 | no aplica |
| R-08 | la revision ve un caso malo | motor_de_antes, medido en T1 | falla M17 | falla solo M17 | ninguna | ninguna | 247abee | controles de R-01 y R-02 |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (8 mediciones, 2 con salida distinta de su esperado literal)
Alcance: ninguna ruta versionada; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01; EP-02
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T10:17:45-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - 247abee feat(slep): cinco comunas que postergaron su traspaso salen de sus SLEP y el catalogo llega hasta 2027 (D39-2 y D39-3)
   - fb1ebdb docs(slep): decisiones D39-2 y D39-3 y documentos al dia
   - 1d40f84 docs(evaluacion): directorio_canonico
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, nada se publica: PASA (CANDADO 1: 0 rutas cambiadas, commits publicados 0)
   - 🔒 2, planilla y archivo comun: PASA (CANDADO 2: planilla intacta, archivo comun intacto)
   - 🔒 3, solo cambia el catalogo: PASA (CANDADO 3: sleps_chile; alertas,sleps; resto igual si)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: ningun resultado de un establecimiento cambia (candado 3 y R-02); cambian solo el catalogo de SLEP y los resumenes de los cuatro SLEP previstos
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | cifra_sin_medir | FASE R | sin cita | el esperado de R2 llevaba 1199 filas, una cifra sin fuente; se obtuvieron 975 | dejar el conteo fuera del esperado, porque ninguna medicion previa lo daba | ninguno | no_aplica | otro | se quiso completar la linea esperada | un conteo sin fuente no entra al esperado |
| EP-02 | ejecucion | guion_propio | FASE R | sin cita | R3 comparaba las comunas del catalogo con todas las de la planilla, y dio FALSE por la comuna 12202 | comparar solo las comunas con algun establecimiento en el directorio | llamadas_extra 2 | no_aplica | otro | la planilla trae una comuna sin establecimientos en funcionamiento | antes de comparar conjuntos, ver que las dos fuentes tengan el mismo universo |

9. **Notas para el revisor:** con la nueva regla de .gitignore, todo archivo nuevo en 20_insumos/auxiliares/ queda ignorado, de cualquier tipo; los ya versionados siguen versionados
10. **Estado de cierre:** decidir la publicacion de los tres productos cuando los tres den 2992 07719a36f9949145de8631d4b5ddd2dd; aqui ya lo da, y main queda con los commits locales. Para publicar este: git push origin main, y despues la copia a docs/ con su revision
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-30T10:11:07-03:00, fin 2026-12-30T10:17:50-03:00.

dato: mediciones 29, sin medir.R 0, con resultado 29
