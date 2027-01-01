---
expediente: 50_documentacion/encargos/202701/20270101_documentacion_g3_v1
repo: slep_simce_adecuado
protocolo: "v1.18"
encargo_md5: "17c6b302fe62ec5ed2dbba46f8109a09"
origen: 50_documentacion/encargos/202612/20261222_documentacion_g2_v1
inicio: 2027-01-01T01:00:29-03:00
fin: 2027-01-01T01:04:02-03:00
hash_inicial: "da6af9a"
hash_final: "2e872d5"
auditoria_redaccion: {nivel: 3, puntaje: 4, rondas: 2, bloquea: 1, corregir: 17, menor: 17, menor_abiertos: 2, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 6, total: 6}
errores_por_origen: {ejecucion: 1, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 1
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: 13, duracion_min: 4, espera_humana_min: 0, duracion_activa_min: 3, desvio_estimacion: 0.23}
push: "no"
---

# Log: Encargo autónomo dirigido por meta: documentación de slep_simce_adecuado, versión aprobada (G3)

- **Meta:** que `main` tenga la versión aprobada de la guía de uso y de la documentación técnica, con su respaldo, su registro de correcciones, sus reglas y sus manifiestos, y que la suite de documentación anterior quede retirada en `_archivo/`.
- **Repo y rama:** slep_simce_adecuado main
- ENTORNO: la consola en la máquina con macOS del titular, en la raíz de `slep_simce_adecuado`, con red. El kit y `sistema_documentacion_proyectos` son carpetas hermanas. Nadie está mirando
- EJECUCIÓN: celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- ESTIMACIÓN: 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- AUDITORÍA DE REDACCIÓN: nivel 3 (puntaje 4: C1 y C3); anexo al final
- MARCO: `"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`, md5 `9642af2152bd7b9fe780b842b868a548`
- Grafo: T1 → T2 → T3

## J. Juicio
- Meta y resultado: que `main` tenga la versión aprobada de la guía de uso y de la documentación técnica, con su respaldo, su registro de correcciones, sus reglas y sus manifiestos, y que la suite de documentación anterior quede retirada en `_archivo/`. → cumplida
- Estado por tarea: T1 completada; T2 completada; T3 completada
- Commits: 2 en da6af9a..2e872d5, de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 0.
- Auditoría de redacción: nivel 3 (puntaje 4); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/17/17; MENOR abiertos 2
- Invariantes: 6/6 PASA; FALLA: ninguno.
- Cifras críticas: intactas: el 🔒 1 da 0 rutas de código, datos y páginas cambiadas
- Decisiones autónomas de mayor riesgo: medición agregada antes del commit de T1: el único hallazgo fuera del expediente de ORIGEN es el parche de T2, en 3 líneas que el parche quita; el parche no se commitea ni se instala, así que T1 se commiteó; reversible con git revert
- Desviaciones respecto del encargo: FASE 0, la consola se abrió en sistema_documentacion_proyectos, no en la raíz de slep_simce_adecuado: se ejecutó todo en slep_simce_adecuado, que es el repositorio que declara ENTORNO, y en el otro no se escribió nada
- Calidad del encargo: ninguno
- Dudas abiertas: 1; FASE R, guia_uso_v1.md, línea 79 (G-007), «que es fortalecer esas capacidades» no dice qué capacidades: la frase anterior no nombra ninguna, y ya venía así en la propuesta. Se dejó como está, porque el texto está aprobado; no hay nada que revertir. ¿Se cambia por «que es fortalecer las capacidades para usar datos» en la próxima actualización?
- Errores propios: 1 en el registro
- Qué debe verificar el revisor por sí mismo: la guía en la pantalla de GitHub después del push: tablas, notas y las marcas G-NNN, que no deben verse
- No publicado / queda al usuario: publicar, cuando el titular lo decida: git -C ~/Projects/slep_simce_adecuado push origin main (origin/main está en 73557d7)
- Ejecución: celda C-INS; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado 13; duración 4 min (activa 3); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log y punto de partida
dato: inicio 2027-01-01T01:00:29-03:00
dato: partida 73557d7
dato: encargo_md5 17c6b302fe62ec5ed2dbba46f8109a09
dato: marco leído, md5 9642af2152bd7b9fe780b842b868a548, el que cita el encargo
medir: `git branch --show-current; git rev-list --count HEAD..origin/main; git diff --name-only 73557d7..HEAD | grep -vc '^50_documentacion/encargos/202701/20270101_documentacion_g3_v1/'`
esperado: main / 0 / 0
obtenido: main / 0 / 0
medir: `git status --porcelain --untracked-files=all | grep -v '20270101_documentacion_g3_v1/' | grep -vc 'auditorias_externas/202610/'`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh sistema`
esperado: sistema: 8c8887c
obtenido: sistema: 8c8887c
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh autoverificacion`
esperado: codigo: 0 / pautas: 2 | coherentes: 2
obtenido: codigo: 0 / pautas: 2 | coherentes: 2
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh ensayo`
esperado: codigo: 0 / archivos: 14 | hallazgos: 0
obtenido: codigo: 0 / archivos: 14 | hallazgos: 0
medir: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_0_entorno_esperado.txt | tail -1`
esperado: comparadas: 8 | difieren: 0
obtenido: comparadas: 8 | difieren: 0
dato: origin/main 73557d7dacf759aa9a788c418d4bfdcfa24a3010
dato: residuo: 50_documentacion/auditorias_externas/202610/20261010_auditoria_piloto.md (ajeno, no se toca)
Estado: completada
Commits: da6af9a docs(encargo): documentacion aprobada de slep_simce_adecuado (G3)
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (6 mediciones)
Alcance: 12 rutas en sus commits: 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/50_encargo.md, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_0_entorno_esperado.txt, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_sonda_g3.R, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_t2_md5_instalado.txt, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_t2_respaldo_guia.md, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_t2_respaldo_tecnico.md, 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_t3_manifiesto_guia.md y 4 más; 1 con cambios sin commitear en el árbol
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
dato: fin 2027-01-01T01:00:47-03:00

### FASE T1: la suite anterior se retira
dato: inicio 2027-01-01T01:00:47-03:00
dato: partida da6af9a
medir: `ls _archivo/20270101/50_documentacion 2>/dev/null | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git ls-files _archivo/20270101 | wc -l | tr -d ' '; git ls-files 50_documentacion/suite | wc -l | tr -d ' '`
esperado: 0 / 6
obtenido: 0 / 6
medir: `git diff --cached --name-status | cut -c1 | sort | uniq -c | tr -s ' ' | sed 's/^ //'`
esperado: 1 A / 1 M / 6 R
obtenido: 1 A / 1 M / 6 R
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh privacidad | grep '^hallazgo: ' | grep -v 20261222_documentacion_g2_v1 | wc -l | tr -d ' '`
esperado: 0
obtenido: 1
medir: `git ls-files _archivo/20270101 | wc -l | tr -d ' '; git ls-files 50_documentacion/suite | wc -l | tr -d ' '; ls 50_documentacion/suite 2>/dev/null | wc -l | tr -d ' '`
esperado: 6 / 0 / 0
obtenido: 6 / 0 / 0
Estado: completada
Commits: c4bab8d docs(suite): la suite de documentacion se retira a _archivo
Cambios sustantivos: la suite pasa a _archivo/20270101/50_documentacion/suite con git mv, el README.md enlaza la guía y la documentación técnica, y se agrega la decisión que lo registra
Verificación: los tripletes de arriba (5 mediciones, 1 con salida distinta de su esperado literal)
Alcance: 8 rutas en sus commits: 50_documentacion/activa/decisiones/20261231_decision_documentacion_aprobada.md, README.md, _archivo/20270101/50_documentacion/suite/arquitectura_general_slep_simce_adecuado_standalone.html, _archivo/20270101/50_documentacion/suite/arquitectura_slep_simce_adecuado_standalone.html, _archivo/20270101/50_documentacion/suite/documentacion_general_slep_simce_adecuado_standalone.html, _archivo/20270101/50_documentacion/suite/documentacion_proyecto_slep_simce_adecuado_standalone.html, _archivo/20270101/50_documentacion/suite/documentar.R, _archivo/20270101/50_documentacion/suite/suite_estilos.css; 1 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: no corre ninguna prueba: el script movido es el generador de la suite, que se retira, y ningun paso del pipeline lo llama
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: medición agregada antes del commit de T1: el único hallazgo fuera del expediente de ORIGEN es el parche de T2, en 3 líneas que el parche quita; el parche no se commitea ni se instala, así que T1 se commiteó; reversible con git revert
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T01:01:07-03:00

### FASE T2: la versión aprobada se instala
dato: inicio 2027-01-01T01:01:07-03:00
dato: partida c4bab8d
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh instalado`
esperado: archivos: 14 | hallazgos: 0
obtenido: archivos: 14 | hallazgos: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh parches`
esperado: parches_en_el_expediente: 0
obtenido: parches_en_el_expediente: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh privacidad`
esperado: archivos_revisados: 21 | hallazgos: 0
obtenido: archivos_revisados: 21 | hallazgos: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh plantar`
esperado: plantados: 11 | vistos: 11 | falsos: 0
obtenido: plantados: 11 | vistos: 11 | falsos: 0
medir: `git diff --cached --name-only | wc -l | tr -d ' '`
esperado: 6
obtenido: 6
medir: `grep -c 'Propuesta en revisión' 50_documentacion/activa/guia_uso_v1.md 50_documentacion/activa/documentacion_tecnica_v1.md`
esperado: 50_documentacion/activa/guia_uso_v1.md:0 / 50_documentacion/activa/documentacion_tecnica_v1.md:0
obtenido: 50_documentacion/activa/guia_uso_v1.md:0 / 50_documentacion/activa/documentacion_tecnica_v1.md:0
medir: `grep -cE '^> Aprobación del equipo: (2026-12-31|2027-01-01)$' 50_documentacion/activa/guia_uso_v1.md`
esperado: 4
obtenido: 4
Estado: completada
Commits: 2e872d5 docs(documentacion): version aprobada de la guia y de la documentacion tecnica
Cambios sustantivos: los dos documentos pasan de propuesta a versión aprobada, se agregan sus reglas y se ajustan tres archivos del expediente de ORIGEN; los dos parches pasaron al temporal
Verificación: los tripletes de arriba (7 mediciones)
Alcance: 6 rutas en sus commits: 50_documentacion/activa/50_documentacion_reglas.md, 50_documentacion/activa/documentacion_tecnica_v1.md, 50_documentacion/activa/guia_uso_v1.md, 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_aprobacion_guia.md, 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_guia_corregida.md, 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_revision_equipo.md; 1 con cambios sin commitear en el árbol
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
dato: fin 2027-01-01T01:01:17-03:00

### FASE T3: la versión aprobada se comprueba contra su registro
dato: inicio 2027-01-01T01:01:17-03:00
dato: partida 2e872d5
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh secciones_guia`
esperado: codigo: 0 / exigidas: 11 | presentes: 11 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
obtenido: codigo: 0 / exigidas: 11 | presentes: 11 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh secciones_tecnico`
esperado: codigo: 0 / exigidas: 16 | presentes: 16 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
obtenido: codigo: 0 / exigidas: 16 | presentes: 16 | faltantes: ninguna | sobrantes: ninguna | repetidas: ninguna | en_orden: si
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh rutas`
esperado: codigo: 1 / rutas: 142 | existen: 121 | por_nombre: 2 | faltan: 19 / rutas_que_faltan: 19 | hallazgos: 0
obtenido: codigo: 1 / rutas: 142 | existen: 121 | por_nombre: 2 | faltan: 19 / rutas_que_faltan: 19 | hallazgos: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh huellas_guia`
esperado: codigo: 0 / fuentes: 16 | iguales: 16 | distintas: 0 | ausentes: 0 / secciones: 11 | iguales: 11 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 16 | iguales: 16 | distintas: 0 | ausentes: 0 / secciones: 11 | iguales: 11 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh huellas_tecnico`
esperado: codigo: 0 / fuentes: 78 | iguales: 78 | distintas: 0 | ausentes: 0 / secciones: 16 | iguales: 16 | distintas: 0 | ausentes: 0
obtenido: codigo: 0 / fuentes: 78 | iguales: 78 | distintas: 0 | ausentes: 0 / secciones: 16 | iguales: 16 | distintas: 0 | ausentes: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh tasa_guia`
esperado: codigo: 0 / palabras_base: 5618 | palabras_aprobada: 6148 | quitadas: 1258 | agregadas: 1788 | tasa: 0.259 | cambios: 103 / filas_de_tasa: 15 | hallazgos: 0
obtenido: codigo: 0 / palabras_base: 5618 | palabras_aprobada: 6148 | quitadas: 1258 | agregadas: 1788 | tasa: 0.259 | cambios: 103 / filas_de_tasa: 15 | hallazgos: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh tasa_tecnico`
esperado: codigo: 0 / palabras_base: 22310 | palabras_aprobada: 22593 | quitadas: 714 | agregadas: 997 | tasa: 0.038 | cambios: 62 / filas_de_tasa: 20 | hallazgos: 0
obtenido: codigo: 0 / palabras_base: 22310 | palabras_aprobada: 22593 | quitadas: 714 | agregadas: 997 | tasa: 0.038 | cambios: 62 / filas_de_tasa: 20 | hallazgos: 0
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh registro`
esperado: secciones_con_cambios: 28 | hallazgos: 0
obtenido: secciones_con_cambios: 28 | hallazgos: 0
dato: las ocho comprobaciones de la versión aprobada coinciden con su registro
Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (8 mediciones)
Alcance: ninguna ruta versionada; 1 con cambios sin commitear en el árbol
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
dato: fin 2027-01-01T01:01:34-03:00

### FASE R: auditoría y reparación
dato: inicio 2027-01-01T01:01:34-03:00
dato: partida 2e872d5
medir: `git diff --name-only da6af9a..HEAD -- 00_build.R 00_escanear_proyecto.R 10_utils 20_insumos 30_procesamiento 40_salidas docs renv.lock | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git diff --name-only da6af9a..HEAD -- README.md | wc -l | tr -d ' '`
esperado: 1
obtenido: 1
medir: `git diff --diff-filter=MDR --name-only da6af9a..HEAD -- 50_documentacion/activa/decisiones 50_documentacion/traspasos 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/ESTADO.md | wc -l | tr -d ' '`
esperado: 0
obtenido: 0
medir: `git diff --diff-filter=A --name-only da6af9a..HEAD -- 50_documentacion/activa/decisiones 50_documentacion/traspasos 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/ESTADO.md | wc -l | tr -d ' '`
esperado: 1
obtenido: 1
medir: `git diff --name-only da6af9a..HEAD | grep -cE '[.](csv|xlsx|parquet|rds|sqlite|db|feather)$'`
esperado: 0
obtenido: 0
medir: `printf 'x.csv\n' | grep -cE '[.](csv|xlsx|parquet|rds|sqlite|db|feather)$'`
esperado: 1
obtenido: 1
medir: `git log --format='%an%n%cn%n%B' da6af9a..HEAD | grep -ciE 'co-authored-by|generated with'`
esperado: 0
obtenido: 0
medir: `printf 'Co-Authored-By: x\n' | grep -ciE 'co-authored-by|generated with'`
esperado: 1
obtenido: 1
medir: `git rev-parse origin/main`
esperado: 73557d7dacf759aa9a788c418d4bfdcfa24a3010
obtenido: 73557d7dacf759aa9a788c418d4bfdcfa24a3010
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh plantar`
esperado: plantados: 11 | vistos: 11 | falsos: 0
obtenido: plantados: 11 | vistos: 11 | falsos: 0
medir: `md5 -q 50_documentacion/activa/decisiones/20261231_decision_documentacion_aprobada.md`
esperado: a9f70a85c2129ae6785bc6b8c18bde2a
obtenido: a9f70a85c2129ae6785bc6b8c18bde2a
medir: `md5 -q _archivo/20270101/50_documentacion/suite/documentar.R`
esperado: 76965f2500d96ac62aaf087f223210e3
obtenido: 76965f2500d96ac62aaf087f223210e3
medir: `md5 -q 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_guia_corregida.md`
esperado: 37fcd61e5416b40d9242e3dec511c361
obtenido: 37fcd61e5416b40d9242e3dec511c361
medir: `grep -cE '^## [0-9]+[.] ' 50_documentacion/activa/guia_uso_v1.md; grep -cE '^## [0-9]+[.] ' 50_documentacion/activa/documentacion_tecnica_v1.md`
esperado: 11 / 16
obtenido: 11 / 16
medir: `grep -oE '<!-- G-[0-9]{3} -->' 50_documentacion/activa/guia_uso_v1.md | sort -u | wc -l | tr -d ' '; grep -cE '^[|] G-[0-9]{3} ' 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_t2_respaldo_guia.md`
esperado: 217 / 217
obtenido: 217 / 217
medir: `bash 50_documentacion/encargos/202701/20270101_documentacion_g3_v1/anexos/50_g3.sh privacidad`
esperado: archivos_revisados: 21 | hallazgos: 0
obtenido: archivos_revisados: 21 | hallazgos: 0

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | los 14 archivos tienen el md5 aprobado | md5 -q de tres archivos de la lista | los de la lista | iguales los tres | ninguna | ninguna | 2e872d5 | no aplica |
| R-02 | 11 y 16 secciones, 4 líneas de aprobación y 217 unidades con respaldo | grep sobre los dos documentos y el respaldo | 11, 16, 4 y 217 | 11, 16, 4 y 217 | ninguna | ninguna | 2e872d5 | no aplica |
| R-03 | las huellas de fuentes y secciones coinciden | código propio en R con tools::md5sum | 16 y 78 fuentes, 11 y 16 secciones | 16 y 78, 11 y 16 | ninguna | ninguna | 2e872d5 | no aplica |
| R-04 | la tasa de edición es la del anexo | recuento propio en R y diff palabra por palabra | 5618 y 6148; 22310 y 22593; quitadas 1258 y 714 | mismas palabras; quitadas 1133 y 714 | ADVIERTE | se deja: la utilidad alinea por líneas y luego por palabras, el recuento propio alinea la sección entera; difieren solo las secciones 1 y 6 de la guía, con el mismo neto | 2e872d5 | las otras 27 secciones, iguales |
| R-05 | 142 rutas, 121 existen, 2 por nombre y 19 faltan | recuento de la tabla y test -e de cada una | 121, 2 y 19 | 121, 2 y 19; las 19 son las previstas | ninguna | ninguna | 2e872d5 | no aplica |
| R-06 | 28 secciones con cambios | recuento con awk sobre los dos anexos de tasa | 28 | 28 | ninguna | ninguna | 2e872d5 | no aplica |
| R-07 | la guía dice diez años, 5.953 establecimientos educacionales y 335 comunas en 2025 | recuento en R de los datos que trae docs/index.html | 10, 5953 y 335 | 10, 5953 y 335 | ninguna | ninguna | 2e872d5 | no aplica |
| R-08 | el índice 14.2 tiene 143 filas, 79 sin registro, y hay 22 scripts | recuento en R y git ls-files | 143, 79 y 22 | 143, 79 y 22 | ninguna | ninguna | 2e872d5 | no aplica |
| R-09 | el README.md, la decisión, las reglas y las secciones 0 y 15 de la técnica y 0 y 1 de la guía se leen bien | lectura del texto y de su diff | sin frases falsas ni poco cuidadosas | una frase con una referencia sin antecedente, G-007 | ADVIERTE | va como duda: el texto aprobado no se corrige aquí | 2e872d5 | no aplica |
| R-10 | el alcance se respetó y no hay nombres de personas en el log ni en los anexos | git diff --name-only, git status y lectura | solo rutas del ALCANCE y el residuo | 14 rutas del ALCANCE y el residuo anotado | ninguna | ninguna | 2e872d5 | no aplica |

Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: los tripletes de arriba (16 mediciones)
Alcance: ninguna ruta versionada; 1 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: 1 duda, en el cierre
dato: fin 2027-01-01T01:03:38-03:00

### FASE L: corrección de la fila R-04
dato: inicio 2027-01-01T01:03:57-03:00
dato: partida 2e872d5
dato: corrige R-04: el recuento propio difiere en tres secciones de la guía, no en dos: la 0 (53/90 contra 52/89), la 1 (102/556 contra 83/537) y la 6 (681/423 contra 576/318), siempre con el mismo neto; las otras 26 filas, 9 de la guía y 17 de la técnica, son iguales. La causa y la severidad no cambian
Estado: completada
Commits: ninguno
Cambios sustantivos: ninguno
Verificación: sin mediciones
Alcance: ninguna ruta versionada; 1 con cambios sin commitear en el árbol
dato: md5 del encargo igual al de la ficha
Regresión: sin commits de código en este repositorio
Subagentes: 0 (sin subagentes)
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios: EP-01
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna
dato: fin 2027-01-01T01:04:02-03:00

## Cierre

1. **Resumen:** meta cumplida; 3 de 3 tareas completadas; auditoría: aprobado con advertencias.
2. **Inventario de commits** (de `git log`):
   - c4bab8d docs(suite): la suite de documentacion se retira a _archivo
   - 2e872d5 docs(documentacion): version aprobada de la guia y de la documentacion tecnica
3. **Tabla de auditoría:** en la sección de FASE R.
4. **Verificación de invariantes:**
   - 🔒 1, Código, datos y páginas no cambian: PASA (0 rutas; el control con README.md da 1)
   - 🔒 2, Los registros del proyecto no se modifican: PASA (0 modificados; el control da 1, la decisión nueva)
   - 🔒 3, Sin datos de personas, rutas de una estación ni textos vetados: PASA (21 archivos, 0 hallazgos; 11 de 11 plantados vistos)
   - 🔒 4, Ningún archivo de datos nuevo versionado: PASA (0; el control da 1)
   - 🔒 5, Sin atribución a la herramienta: PASA (0 en los commits; el control da 1)
   - 🔒 6, Nada se publica: PASA (origin/main sigue en 73557d7, también en el remoto)
5. **Decisiones del usuario registradas:** las del encargo; ninguna nueva.
6. **Estado de cifras y datos críticos:** intactas: el 🔒 1 da 0 rutas de código, datos y páginas cambiadas
7. **Dudas y pendientes consolidados:** ninguno; las dudas, en las líneas que siguen

- duda: FASE R, guia_uso_v1.md, línea 79 (G-007), «que es fortalecer esas capacidades» no dice qué capacidades: la frase anterior no nombra ninguna, y ya venía así en la propuesta. Se dejó como está, porque el texto está aprobado; no hay nada que revertir. ¿Se cambia por «que es fortalecer las capacidades para usar datos» en la próxima actualización?

8. **Registro de errores:**

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | cifra_sin_medir | FASE L | sin cita | la fila R-04 decía que diferían dos secciones y que las otras 27 eran iguales | tres secciones, y 26 iguales | llamadas_extra 1 | no_aplica | otro | leí corrido en uno el índice de la salida, y la técnica solo se había comparado en total | comparar por programa contra el anexo antes de escribir la fila |

9. **Notas para el revisor:** la guía en la pantalla de GitHub después del push: tablas, notas y las marcas G-NNN, que no deben verse
10. **Estado de cierre:** publicar, cuando el titular lo decida: git -C ~/Projects/slep_simce_adecuado push origin main (origin/main está en 73557d7)
11. **Calidad del encargo:** las filas de origen `encargo` del registro.
12. **Fricciones de entorno:** las filas de origen `entorno` del registro.
13. **Intervenciones y tiempos:** sin intervenciones. Inicio 2027-01-01T01:00:29-03:00, fin 2027-01-01T01:04:02-03:00.

dato: mediciones 42, sin medir.R 0, con resultado 42
