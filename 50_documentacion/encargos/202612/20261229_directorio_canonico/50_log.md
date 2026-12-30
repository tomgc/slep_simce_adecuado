---
expediente: 50_documentacion/encargos/202612/20261229_directorio_canonico
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "7ef7f3cd97db992aa46b3c9c02f7de05"
origen: ninguno
inicio: 2026-12-30T09:08:25-03:00
fin: 2026-12-30T09:17:01-03:00
hash_inicial: "cfd3643"
hash_final: "ac36d32"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 1, bloquea: 0, corregir: 9, menor: 12, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 0, advierte: 0, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 0, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 9, espera_humana_min: 0, duracion_activa_min: 9, desvio_estimacion: 0.69}
push: "autorizado"
---

# Log: Encargo autónomo dirigido por meta: el directorio oficial se lee del espacio común de datos

- **Meta:** que el pipeline lea el directorio oficial 2025 de `_canonico` y no del csv local, que las ocho salidas del build queden iguales a las de antes, que la documentación lo diga y que el cambio quede publicado en `main`
- **Repo y rama:** slep_simce_adecuado main
- ENTORNO: la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`. Con red solo para `git fetch`, `pull` y `push`. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 5: C2, C4 y C8); anexo al final
- MARCO: `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- Grafo: T1 → T2

## J. Juicio
- Meta y resultado: que el pipeline lea el directorio oficial 2025 de `_canonico` y no del csv local, que las ocho salidas del build queden iguales a las de antes, que la documentación lo diga y que el cambio quede publicado en `main` → cumplida
- Estado por tarea: T1 completada; T2 completada
- Commits: 2 en cfd3643..ac36d32, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/0/0; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/9/12; MENOR abiertos 0
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas: las ocho salidas del build son iguales a las de antes, y los seis intermedios tambien por contenido, con 0 celdas distintas
- Decisiones autónomas de mayor riesgo: ninguna
- Desviaciones respecto del encargo: FASE 0, Las dos baterias corren a la vez dentro de una sola medicion, con un guion del temporal que repite el paso baterias (mismos scripts, misma linea final), en vez de una despues de otra: se pidio en la sesion acortar los comandos lentos. Ambas solo leen 40_salidas y cada una usa su propio temporal y su propio navegador
- Calidad del encargo: ninguno
- Dudas abiertas: ninguna
- Errores propios: ninguno
- Qué debe verificar el revisor por sí mismo: nada fuera de la auditoría
- No publicado / queda al usuario: El titular borra el csv local, que ya nadie lee, en PowerShell: Remove-Item -LiteralPath .\20_insumos\auxiliares\directorio_oficial_ee.csv; Una sesion del kit agrega este proyecto a la tabla de compartido/datos/manifiesto.md, con destino 10_utils/10_leer_canonico.R
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 9 min (activa 9); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2026-12-30T09:08:25-03:00
dato: partida 61e0573
dato: encargo_md5 7ef7f3cd97db992aa46b3c9c02f7de05
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git status --porcelain --untracked-files=all | grep -v 50_log.md`
esperado: 
obtenido: 
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh premisas | tail -1`
esperado: PREMISAS: 5 DE 5
obtenido: PREMISAS: 5 DE 5
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh entorno | tail -1`
esperado: comparadas: 8 | difieren: 0
obtenido: comparadas: 8 | difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh directorio`
esperado: DIRECTORIO: 16768 filas | 11 columnas | 0 distintas | 0 reservadas | md5 2 de 2
obtenido: DIRECTORIO: 16768 filas | 11 columnas | 0 distintas | 0 reservadas | md5 2 de 2
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh directorio --plantar`
esperado: DIRECTORIO: 16768 filas | 11 columnas | 1 distintas | 0 reservadas | md5 2 de 2
obtenido: DIRECTORIO: 16768 filas | 11 columnas | 1 distintas | 0 reservadas | md5 2 de 2
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh construir`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh guardar`
esperado: GUARDADAS: 8
obtenido: GUARDADAS: 8
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; bash $T/baterias_a_la_vez.sh | tail -1`
esperado: BATERIAS: motor 16 DE 16, vista 36 DE 36
obtenido: BATERIAS: motor 16 DE 16, vista 36 DE 36
Estado: completada
Commits: cfd3643 docs(encargo): directorio_canonico
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 10 rutas en sus commits: 50_documentacion/encargos/202612/20261229_directorio_canonico/50_encargo.md, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_T1_blobs.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_T1_parche.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_T2_blobs.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_T2_parche.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_md5_anexos.txt, 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh y 2 más; árbol limpio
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
dato: fin 2026-12-30T09:12:06-03:00

### FASE T1: el codigo lee _canonico
dato: inicio 2026-12-30T09:12:06-03:00
dato: partida cfd3643
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh aplicar T1`
esperado: APLICADO: T1, 4 archivos
obtenido: APLICADO: T1, 4 archivos
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh blobs T1`
esperado: BLOBS: 4 DE 4
obtenido: BLOBS: 4 DE 4
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh construir`
esperado: BUILD: rc 0
obtenido: BUILD: rc 0
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh comparar | tail -1`
esperado: SALIDAS: 8 DE 8 IGUALES
obtenido: SALIDAS: 8 DE 8 IGUALES
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh comparar --plantar | tail -1`
esperado: SALIDAS: 7 DE 8 IGUALES
obtenido: SALIDAS: 7 DE 8 IGUALES
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh referencias`
esperado: REFERENCIAS: 0
obtenido: REFERENCIAS: 0
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh referencias --plantar`
esperado: REFERENCIAS: 3
obtenido: REFERENCIAS: 3
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; bash $T/baterias_a_la_vez.sh | tail -1`
esperado: BATERIAS: motor 16 DE 16, vista 36 DE 36
obtenido: BATERIAS: motor 16 DE 16, vista 36 DE 36
Estado: completada
Commits: 2445f27 feat(directorio): lee el directorio oficial del espacio comun de datos (D39-1)
Cambios sustantivos: Los pasos 30 y 31 leen el directorio con leer_directorio(), del parquet de _canonico, y ya no del csv local: el csv trae un dato personal que el proyecto no usa. El paso 30 se detiene si el directorio no es del ano ANIO_DATOS_VIGENTE
Verificación: los tripletes de arriba (8 mediciones)
Alcance: 4 rutas en sus commits: 10_utils/10_configuracion.R, 10_utils/10_leer_canonico.R, 30_procesamiento/30_construir_auxiliares.R, 30_procesamiento/31_leer_normalizar.R; árbol limpio
dato: md5 del encargo igual al de la ficha
Regresión: build con codigo 0; 8 de 8 salidas iguales; motor 16 de 16 y vista 36 de 36, igual que antes del cambio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2026-12-30T09:15:15-03:00

### FASE T2: la documentacion lo dice
dato: inicio 2026-12-30T09:15:15-03:00
dato: partida 2445f27
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh aplicar T2`
esperado: APLICADO: T2, 9 archivos
obtenido: APLICADO: T2, 9 archivos
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh blobs T2`
esperado: BLOBS: 9 DE 9
obtenido: BLOBS: 9 DE 9
dato: Recuento propio en R de las cifras de los documentos: triaje 87 hallazgos (21, 3, 39, 7, 6, 8 y 3 por estado), indice 128 filas (54 con archivo y 74 sin el), 946 filas con MRUN y 14819 con RUT de sostenedor: calzan
Estado: completada
Commits: ac36d32 docs(directorio): decision D39-1 y documentos al dia
Cambios sustantivos: Decision D39-1 y ocho documentos al dia; nombres de funciones, constantes, variables de entorno y ano contrastados con el codigo de T1
Verificación: los tripletes de arriba (2 mediciones)
Alcance: 9 rutas en sus commits: .Renviron.example, 50_documentacion/activa/50_datos_versionados_autorizados.md, 50_documentacion/activa/50_triaje_auditorias.md, 50_documentacion/activa/decisiones/20261229_decision_directorio_canonico.md, 50_documentacion/activa/documentacion_tecnica_v1.md, 50_documentacion/activa/gobernanza_datos.md, 50_documentacion/activa/manifiesto_insumos.md, 50_documentacion/activa/referencia_glosas_simce.md y 1 más; árbol limpio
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
dato: fin 2026-12-30T09:15:59-03:00

### FASE R: auditoria y reparacion
dato: inicio 2026-12-30T09:15:59-03:00
dato: partida ac36d32
medir: `git rev-list --count HEAD..origin/main`
esperado: 0
obtenido: 0
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; Rscript $T/contenido.R 2>/dev/null | tail -1`
esperado: CONTENIDO: 6 de 6 iguales, 0 celdas distintas, mismos archivos si
obtenido: CONTENIDO: 6 de 6 iguales, 0 celdas distintas, mismos archivos si
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; Rscript $T/contenido.R --plantar 2>/dev/null | tail -1`
esperado: CONTENIDO: 5 de 6 iguales, 1 celdas distintas, mismos archivos si
obtenido: CONTENIDO: 5 de 6 iguales, 1 celdas distintas, mismos archivos si
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; Rscript $T/lectores.R 2>/dev/null | tail -1`
esperado: LECTORES: 17 archivos de codigo, 5 rutas en auxiliares, 0 nombran el directorio local
obtenido: LECTORES: 17 archivos de codigo, 5 rutas en auxiliares, 0 nombran el directorio local
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; tail -1 $T/lectores_antes.txt`
esperado: LECTORES: 16 archivos de codigo, 7 rutas en auxiliares, 5 nombran el directorio local
obtenido: LECTORES: 16 archivos de codigo, 7 rutas en auxiliares, 5 nombran el directorio local
medir: `IFS=; . ${TMPDIR:-/tmp}/directorio_canonico.env; Rscript $T/30_malo.R 2>&1 | grep -c 'El directorio oficial no es del a.*o ANIO_DATOS_VIGENTE'`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh candado 1`
esperado: CANDADO 1: 0 rutas cambiadas
obtenido: CANDADO 1: 0 rutas cambiadas
medir: `git diff --name-only 61e0573 -- 10_utils | wc -l | tr -d " "`
esperado: 2
obtenido: 2
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh candado 2`
esperado: CANDADO 2: 8 DE 8 IGUALES
obtenido: CANDADO 2: 8 DE 8 IGUALES
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh comparar --plantar | tail -1`
esperado: SALIDAS: 7 DE 8 IGUALES
obtenido: SALIDAS: 7 DE 8 IGUALES
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh candado 3`
esperado: CANDADO 3: 0 lecturas del dato personal, control si
obtenido: CANDADO 3: 0 lecturas del dato personal, control si
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh candado 4`
esperado: CANDADO 4: csv intacto, 0 versionados
obtenido: CANDADO 4: csv intacto, 0 versionados
medir: `git diff --name-only 2445f27 HEAD -- 00_build.R 10_utils 30_procesamiento`
esperado: 
obtenido: 
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh blobs T1`
esperado: BLOBS: 4 DE 4
obtenido: BLOBS: 4 DE 4
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh blobs T2`
esperado: BLOBS: 9 DE 9
obtenido: BLOBS: 9 DE 9
medir: `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh ensayo_push | tail -1`
esperado: PUSH: rc 0
obtenido: PUSH: rc 0

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | ninguna cifra cambia | codigo propio en R que lee los seis intermedios de antes y de ahora y compara celda por celda | 6 de 6 iguales, 0 celdas distintas | 6 de 6 iguales, 0 celdas distintas | ninguna | ninguna | no aplica | con una celda plantada da 5 de 6 |
| R-02 | nada lee el csv local | codigo propio en R que recorre el codigo analizado y lista las rutas en auxiliares | 0 nombran el directorio local | 0 de 5 rutas | ninguna | ninguna | no aplica | el mismo guion sobre el codigo anterior da 5 menciones |
| R-03 | el paso 30 se detiene si el directorio es de otro ano | copia temporal del paso 30 con ANIO_DATOS_VIGENTE en 2026 | se detiene con su mensaje | se detiene con su mensaje | ninguna | ninguna | no aplica | las ocho salidas siguen iguales despues |
| R-04 | las cifras de los documentos son ciertas | recuento propio en R del triaje, del indice de decisiones y de las filas con MRUN y RUT de sostenedor | las cifras escritas | todas calzan | ninguna | ninguna | no aplica | lectura del diff de los nueve documentos contra el codigo |
| R-05 | alcance y datos personales | git diff --name-only 61e0573..HEAD, y busqueda de RUT, correo, ruta personal y firma en lo agregado | solo rutas del ALCANCE, 0 datos personales, 0 firmas | trece rutas de las tareas, el encargo y sus nueve anexos; 0 y 0 | ninguna | ninguna | no aplica | patron de RUT con control plantado, y lectura del diff |
| R-06 | las PRUEBAS valen para el estado final | git diff --name-only 2445f27 HEAD sobre 00_build.R, 10_utils y 30_procesamiento | sin rutas | sin rutas | ninguna | ninguna | no aplica | el codigo es el del commit que paso las tres PRUEBAS; no se repitieron |
| R-07 | el push se puede hacer | 50_pasos.sh ensayo_push | PUSH: rc 0 | PUSH: rc 0 | ninguna | ninguna | no aplica | 0 commits ajenos en el remoto |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (16 mediciones)
Alcance: ninguna ruta versionada; árbol limpio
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
dato: fin 2026-12-30T09:17:00-03:00

## Cierre

1. **Resumen:** meta cumplida; 2 de 2 tareas completadas; auditoría: aprobado.
2. **Inventario de commits** (de `git log`):
   - 2445f27 feat(directorio): lee el directorio oficial del espacio comun de datos (D39-1)
   - ac36d32 docs(directorio): decision D39-1 y documentos al dia
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, lo publicado y los insumos no cambian: PASA (0 rutas cambiadas; control, 2 rutas en 10_utils)
   - 🔒 2, las ocho salidas son las de antes: PASA (8 de 8 iguales; control, 7 de 8)
   - 🔒 3, el codigo no lee el dato personal: PASA (0 lecturas, control si)
   - 🔒 4, el csv local sigue intacto y sin versionar: PASA (csv intacto, 0 versionados)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: las ocho salidas del build son iguales a las de antes, y los seis intermedios tambien por contenido, con 0 celdas distintas
7. **Dudas y pendientes consolidados:** ninguno
8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ninguno |  |  |  |  |  |  |  |  |  |  |  |

9. **Notas para el revisor:** ninguna
10. **Estado de cierre:** El titular borra el csv local, que ya nadie lee, en PowerShell: Remove-Item -LiteralPath .\20_insumos\auxiliares\directorio_oficial_ee.csv; Una sesion del kit agrega este proyecto a la tabla de compartido/datos/manifiesto.md, con destino 10_utils/10_leer_canonico.R
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2026-12-30T09:08:25-03:00, fin 2026-12-30T09:17:01-03:00.

dato: mediciones 34, sin medir.R 0, con resultado 34
