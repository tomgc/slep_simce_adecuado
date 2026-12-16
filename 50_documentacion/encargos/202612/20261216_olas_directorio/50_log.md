---
expediente: 50_documentacion/encargos/202612/20261216_olas_directorio
repo: slep_simce_adecuado
protocolo: "v1.16"             # versión del esquema, entre comillas
encargo_md5: "e3ad01f137debeb75572f0f73eb658f9"
origen: ninguno
inicio: 2026-12-16T16:49:26+00:00
fin: 2026-12-16T17:03:14+00:00
hash_inicial: "0f733d4"
hash_final: "e7eb194"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 2, bloquea: 8, corregir: 25, menor: 44, menor_abiertos: 2, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 3, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 6, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: "C-COD", modelo: "claude-opus-5-5", esfuerzo: "high", orquestacion: "secuencial"}
tiempos: {estimacion_min: "sin_base", duracion_min: 14, espera_humana_min: "no_medible", duracion_activa_min: "no_medible", desvio_estimacion: "no_medible"}
push: "no"
---

# Log · olas_directorio

- **Meta:** que la vista de trayectorias arme sus olas 2027, 2028 y 2029 desde `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` con el año de traspaso del motor (D37-1), en vez de `dim_slep_comunas.csv` (D37-5); las comunas con traspaso posterior a 2029 quedan postergadas sin fecha, sin ola y en el referente, y el rótulo, el tooltip y la nota las nombran aparte (D37-6); la batería espera las cifras nuevas y suma R8; motor e intermedios sin cambio; decisión D37 y evaluación de `<EXP1>` versionadas y textos al día; commits locales, sin push y sin copiar a `docs/`.
- **Fecha:** 2026-12-16.
- **Repo y rama:** `slep_simce_adecuado`, `main` (declarados por el encargo; se miden en H1).
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261216_olas_directorio` · **ORIGEN:** `ninguno`.
- **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`; titular presente de punta a punta, sin FASE −1; sin red (ningún `fetch`, `pull` ni `push`).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0. Orquestación real de la sesión: secuencial, sin subagentes.
- **ESTIMACIÓN:** sin base (n < 5).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, C8); 2 rondas; anexo del encargo.
- **Grafo:** T1 → T2.
- **Plan de concurrencia:** sin subagentes (por contrato).
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R; 1 reintento por comando con falla transitoria (lock de git, arranque de Chrome).

## J. Juicio
- Meta y resultado: que la vista de trayectorias arme sus olas 2027 a 2029 desde el directorio de SLEP por comuna del 2026-11-26 con el año de traspaso del motor y nombre aparte a los postergados sin fecha, con la batería en las cifras nuevas y R8, sin cambiar motor ni intermedios, con la decisión D37 y la evaluación versionadas y los textos al día; commits locales sin push ni `docs/` → cumplida.
- Estado por tarea: T1 completada (e94d2a9) · T2 completada (e7eb194)
- Commits: 2 en 0f733d4..e7eb194 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/3; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 2; BLOQUEA/CORREGIR/MENOR = 8/25/44; MENOR abiertos 2.
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: MD5S de los seis intermedios iguales en pre, FASE 0, T1, T2 y FASE R; MOTOR `motor_igual: TRUE sleps=3057 slep_2027=9`; la vista cambia como estaba previsto: VISTA 9/12/13, vig 1316, olas 420/481/408; TRAY e9233256baa6de8b0d0dab95d9ddaf3f igual a la hipótesis; VTRAY 36/36).
- Decisiones autónomas de mayor riesgo: ninguna (los dos parches se aplicaron tal cual; alternativa descartada: ninguna edición fuera de los parches).
- Desviaciones respecto del encargo: lecturas o pasos agrupados o fuera de orden (EP-01, EP-02, EP-05); aperturas de sección sin su propia llamada a `date` (EP-03); dos mediciones en una tanda al cierre (EP-04); ficha inválida al primer intento por la duración activa (EP-06).
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0; ninguna.
- Errores propios: 6 registrados (EP-01 a EP-06); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: la revisión visual del rótulo, el tooltip y la nota del referente en `40_salidas/trayectorias_traspasos.html` (1280 px y 375 px) y de un SLEP de 2027 en `40_salidas/motor_comparacion.html`.
- No publicado / queda al usuario: push retenido y copia a `docs/` pendiente; revisión visual de las dos salidas.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:14 (ficha; activa no_medible); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log, punto de retorno y línea base

dato: inicio 2026-12-16T16:49:26+00:00
dato: offset `+00:00` de `date` en Git Bash: fricción conocida del encargo, registrada tal cual.
dato: testigo `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37b\n" > "${TMPDIR:-${TEMP:?}}/simce_s37b_testigo.txt" && echo raiz_ok'` → `raiz_ok` (esperado `raiz_ok`) (escrito después: paso 0)
dato: llamada de las rutas corrida (`cygpath -w` de la raíz, del temporal y del kit); salida solo a la terminal; corrió en la misma tanda que el testigo, no en la respuesta siguiente (EP-02) (escrito después: paso 0)
dato: herramientas de lectura, edición (`testigo s37b` → `testigo s37b editado`) y escritura ejercidas sobre `"${TMPDIR:-${TEMP:?}}/simce_s37b_testigo.txt"` y `"${TMPDIR:-${TEMP:?}}/simce_s37b_lecturas.txt"` sin denegación (escrito después: paso 0)
dato: lecturas previas al testigo (`"${TMPDIR:-${TEMP:?}}/simce_s37b_lecturas.txt"`): una llamada de la shell con `ls` del expediente y la lectura del encargo agrupadas (EP-01), y la salida persistida de esa llamada con la herramienta de lectura; `CLAUDE.md` lo cargó el entorno (escrito después: paso 0)
dato: lecturas entre el testigo y la creación del log: encabezados de `<PROT>` con `command grep -nE`, `<PROT>` L1765-2184 (§4 a §4.5) con la herramienta de lectura, L1-140 del log de `<EXP1>` (modelo de forma); una llamada a `date` para la marca de inicio (escrito después: paso 0)

**H1** `bash "${TMPDIR:-${TEMP:?}}/simce_s37b_h1.sh"` (los seis comandos de §4 paso 2, una salida por línea)
esperado: slep_simce_adecuado / 1996d6e / d61d3af / main / 0 / 0

**Árbol** `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`
esperado: exactamente las 10 líneas `??` de §4 paso 2: la decisión `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`; del expediente `50_encargo.md`, `50_log.md`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_motor_igual.R`, `anexos/50_sonda_olas.R`, `anexos/50_sonda_vista.R`; y `50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md`

**H3** `bash "${TMPDIR:-${TEMP:?}}/simce_s37b_h3.sh"` (las dos líneas de §4 paso 2)
esperado: `81b4deb1d12c0718cc29d6bdf328d3e0 af935ff44f7f8133a61b55024fabf28c 7bfd8e067f10c8e654048bbe1b5c8269 d5a2ab076ee69d21a9f776131a50b6ce a8cd520f8160f57a9b4f4e1309732cc5 5949c4577d29e71e2662ac957292de2a` / `840499bfdf63cdddc2ee5adc05302729 312e4cb19730f8d11f5dffe83febc248`

**H2** (dos llamadas) `<MD5 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx>`; `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
esperado: 52602cd9bc9b5acddeffe8c02589e6f7 / 0 (el segundo, distinto, va como duda y no detiene)

**BASE f0** `bash "${TMPDIR:-${TEMP:?}}/simce_s37b_base.sh"`
esperado: `d263549ba32f34c86234619e0d220812 1f4acf3bdc93b9235f383447ba6d8980 b66c59e82856245c151d2a78693319f0 2b423fbb4f9d2c08aa86afe7b260a929` / `295ba2f8ad94b4816a2ce6b5488be0c5 b8d11e35c7b356c3ed014c21ad3e6302 f88dc64ce5d424d224a5def5b0a38c6b e50abf8183acb847d43eeb813bef4467 c7143b1b8739ebe7a311dd1ff5836b96`

**Parches** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Entorno** `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno.txt | tr -d "\r"'`
esperado: rc 0 y `comparadas: 8 | difieren: 0` (distinto va como duda con la clave que difiere; no detiene)

**Indexador** (dos llamadas, solo `dato:`, ejercen el permiso) `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md > /dev/null 2>&1; echo "rc $?"'`; ídem con `--resumen=`

**Línea base** (una llamada por comando, en este orden)
`<MD5S pre>` (solo `dato:`)
`<TRAY pre>`
esperado: e0681b9e486428a6ab3cc38e2c531cfc (distinto va como duda; no detiene)
`<BUILD f0>`
esperado: rc 0
`<TAGREG f0>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<MD5S f0>` (solo `dato:`; línea base de 🔒1; distinto de `<MD5S pre>` va además como duda)
`<TRAY f0>` (solo `dato:`; línea base de T1)
`bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f0.html" && echo ok'`
esperado: ok
`<MOTOR f0>`
esperado: motor_igual: TRUE sleps=3057 slep_2027=9
`<OLAS_CSV>`
esperado: olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)
`<OLAS f0>`
esperado: olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)
`<VISTA f0>`
esperado: vista: futuras 13/11/13 ref cat 1333 vig 1316 olas 491/417/408
`<TEXTOS f0>` (`bash "${TMPDIR:-${TEMP:?}}/simce_s37b_textos.sh"`)
esperado: js 0 nota 0
`<VMOTOR f0>` (no detiene; línea base)
esperado: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY f0>`
esperado: rc 0 y `Resultado: 35 pruebas, 35 pasan, 0 fallan`

obtenido: H1 `slep_simce_adecuado` / `1996d6e` / `d61d3af` / `main` / `0` / `0` → PASA
obtenido: árbol, las 10 líneas `??` esperadas, ninguna otra → PASA
obtenido: H3 `81b4deb1d12c0718cc29d6bdf328d3e0 af935ff44f7f8133a61b55024fabf28c 7bfd8e067f10c8e654048bbe1b5c8269 d5a2ab076ee69d21a9f776131a50b6ce a8cd520f8160f57a9b4f4e1309732cc5 5949c4577d29e71e2662ac957292de2a` / `840499bfdf63cdddc2ee5adc05302729 312e4cb19730f8d11f5dffe83febc248` → PASA
obtenido: H2 `52602cd9bc9b5acddeffe8c02589e6f7` / `0` → PASA
obtenido: BASE f0 `d263549ba32f34c86234619e0d220812 1f4acf3bdc93b9235f383447ba6d8980 b66c59e82856245c151d2a78693319f0 2b423fbb4f9d2c08aa86afe7b260a929` / `295ba2f8ad94b4816a2ce6b5488be0c5 b8d11e35c7b356c3ed014c21ad3e6302 f88dc64ce5d424d224a5def5b0a38c6b e50abf8183acb847d43eeb813bef4467 c7143b1b8739ebe7a311dd1ff5836b96` → PASA
obtenido: parches `rc 0` / `rc 0` → PASA
obtenido: entorno `rc 0` / `comparadas: 8 | difieren: 0` → PASA
dato: `claude: 2.1.348`; `var.CLAUDE_CODE_SUBAGENT_MODEL: ausente` (`command grep -E` sobre `anexos/50_0_entorno.txt`)
dato: indexador `--validar` `rc 0`; `--resumen` `rc 0`
dato: MD5S pre `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
obtenido: TRAY pre `e0681b9e486428a6ab3cc38e2c531cfc` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37b_tray_pre.html"`)
obtenido: BUILD f0 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 74 entidades, 25197 filas en datos, 21504 en nube, 180 comunas (2.1 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.26 MB)` / `` / `=== 00_build.R: OK en 13 segundos ===` → PASA
obtenido: TAGREG f0 `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
dato: MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (igual a MD5S pre; línea base de 🔒1)
dato: TRAY f0 `e0681b9e486428a6ab3cc38e2c531cfc` (línea base de T1; copia `"${TMPDIR:-${TEMP:?}}/simce_s37b_tray_f0.html"`)
obtenido: copia del motor `ok` → PASA
obtenido: MOTOR f0 `motor_igual: TRUE sleps=3057 slep_2027=9` → PASA
obtenido: OLAS_CSV `olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)` → PASA
obtenido: OLAS f0 `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)` → PASA
obtenido: VISTA f0 `vista: futuras 13/11/13 ref cat 1333 vig 1316 olas 491/417/408` → PASA
obtenido: TEXTOS f0 `js 0 nota 0` → PASA
obtenido: VMOTOR f0 `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 98 segundos)` → PASA
obtenido: VTRAY f0 `rc 0` / `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
dato: la sonda de entorno no corrió hasta después del árbol (orden de §4 paso 2); `<MOTOR f0>` repite la copia del motor que hizo la llamada anterior, tal como lo escribe §0.0.

**Paso 3** `bash -c 'md5sum "50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md" | cut -d" " -f1'` → `encargo_md5` (`dato:`)

**Paso 4** (una llamada por comando) `git add -- <las 9 rutas>`; `<STAGED>`; `git commit -m "docs(encargo): olas_directorio" -- <las 9 rutas>`; `git rev-parse --short HEAD` (`hash_inicial`); `<ARBOL>`
esperado: STAGED, una por línea, `A 50_documentacion/encargos/202612/20261216_olas_directorio/` + `50_encargo.md`, `anexos/50_0_entorno.txt`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_motor_igual.R`, `anexos/50_sonda_olas.R`, `anexos/50_sonda_vista.R`, y `A 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md`; commit rc 0; ARBOL 1 (la decisión, que entra en T2)
dato: encargo_md5 `e3ad01f137debeb75572f0f73eb658f9`; `auditoria_redaccion` copiada del anexo a la ficha (nivel 2, puntaje 3, rondas 2; BLOQUEA 8+0 = 8, CORREGIR 18+7 = 25, MENOR 19+25 = 44; MENOR abiertos 2; condición completa)
obtenido: STAGED = las 9 líneas `A` esperadas; commit `rc 0`, `[main 0f733d4] docs(encargo): olas_directorio`, 9 archivos, 1898 inserciones; `hash_inicial` `0f733d4`; ARBOL `1` → PASA
dato: fin 2026-12-16T16:54:36+00:00

- **Estado:** completada.
- **Commits:** `0f733d4` docs(encargo): olas_directorio.
- **Cambios sustantivos:** ninguno sobre código; el log creado, la línea base tomada y el punto de retorno fijado.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** el log, `anexos/50_0_entorno.txt`, archivos `simce_s37b_` del temporal y el commit `docs(encargo)` de las 9 rutas; el build escribió en `40_salidas/` (ignorado; `<ARBOL>` `1`, la decisión). ⊆ ALCANCE de FASE 0. md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` (ficha).
- **Regresión:** línea base tomada (BUILD rc 0, TAGREG 9/9, MOTOR igual 3057/9, OLAS_CSV y OLAS f0 iguales a §1, VISTA 13/11/13, TEXTOS 0/0, VMOTOR 12/12, VTRAY 35/35).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:**
  - EP-01 la primera lectura del encargo agrupó `ls` del expediente y `cat` del encargo en una llamada de la shell (contrato de arranque §0.3); costo ninguno.
  - EP-02 la llamada de las rutas corrió en la misma tanda que el testigo, no en la respuesta siguiente (§0.3 Directorio); costo ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T1: la vista lee sus olas del directorio y nombra a los postergados sin fecha

dato: inicio 2026-12-16T16:54:36+00:00 (la marca de fin de FASE 0)

**Paso 0** `bash -c 'git status --porcelain -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_generar_trayectorias.R 30_procesamiento/36_trayectorias_template.html 30_procesamiento/36_verificar_trayectorias.R | wc -l | tr -d " "'`
esperado: 0

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0
obtenido: paso 0 `0` → PASA
dato: paso 1, `anexos/50_T1_parche.txt` leído completo con la herramienta de lectura (654 líneas), entre el paso 0 y el `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA

**Paso 3** `bash "${TMPDIR:-${TEMP:?}}/simce_s37b_base.sh"`; después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
esperado: BASE T1 `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0` / `295ba2f8ad94b4816a2ce6b5488be0c5 b8d11e35c7b356c3ed014c21ad3e6302 f88dc64ce5d424d224a5def5b0a38c6b e50abf8183acb847d43eeb813bef4467 c7143b1b8739ebe7a311dd1ff5836b96`
esperado: numstat `77 39 30_procesamiento/36_funciones_trayectorias.R#5 5 30_procesamiento/36_generar_trayectorias.R#38 20 30_procesamiento/36_trayectorias_template.html#122 49 30_procesamiento/36_verificar_trayectorias.R`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T1>`
esperado: rc 0
`bash -c 'command grep -c "20261126_directorio_slep_total_comuna.xlsx: 346 comunas; 3 postergadas sin fecha (traspaso posterior a 2029: 2035), sin ola (D37-5)." "${TMPDIR:-${TEMP:?}}/simce_s37b_build_T1.txt" | tr -d " "'`
esperado: 1
`<VISTA T1>`
esperado: vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408
`<TEXTOS T1>`
esperado: js 1 nota 1
`<VTRAY T1>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`
`<MD5S T1>`
esperado: igual a MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY T1>`
esperado: distinto de TRAY f0 `e0681b9e486428a6ab3cc38e2c531cfc`; hipótesis `e9233256baa6de8b0d0dab95d9ddaf3f` (distinto de la hipótesis va como duda; no detiene)
`<MOTOR T1>`
esperado: motor_igual: TRUE sleps=3057 slep_2027=9
obtenido: BASE T1 `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0` / `295ba2f8ad94b4816a2ce6b5488be0c5 b8d11e35c7b356c3ed014c21ad3e6302 f88dc64ce5d424d224a5def5b0a38c6b e50abf8183acb847d43eeb813bef4467 c7143b1b8739ebe7a311dd1ff5836b96` → PASA
obtenido: numstat `77 39 30_procesamiento/36_funciones_trayectorias.R#5 5 30_procesamiento/36_generar_trayectorias.R#38 20 30_procesamiento/36_trayectorias_template.html#122 49 30_procesamiento/36_verificar_trayectorias.R` → PASA
obtenido: BUILD T1 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 12 segundos ===` → PASA
obtenido: mensaje del directorio `1` → PASA
obtenido: VISTA T1 `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408` → PASA
obtenido: TEXTOS T1 `js 1 nota 1` → PASA
obtenido: VTRAY T1 `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
obtenido: MD5S T1 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (igual a MD5S f0) → PASA
obtenido: TRAY T1 `e9233256baa6de8b0d0dab95d9ddaf3f` (distinto de TRAY f0 e igual a la hipótesis) → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37b_tray_T1.html"`)
obtenido: MOTOR T1 `motor_igual: TRUE sleps=3057 slep_2027=9` → PASA

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md>`; `git add -- <los cuatro archivos de T1>`; `<STAGED>`; `git commit -m "feat(trayectorias): las olas salen del directorio de SLEP y la vista nombra a los postergados (D37-5, D37-6)" -- <los cuatro archivos>`; `<ARBOL>`
esperado: PRECOMMIT `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_generar_trayectorias.R 30_procesamiento/36_trayectorias_template.html 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`
esperado: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` (igual a `encargo_md5`)
esperado: STAGED, una por línea, `M 30_procesamiento/36_funciones_trayectorias.R`, `M 30_procesamiento/36_generar_trayectorias.R`, `M 30_procesamiento/36_trayectorias_template.html`, `M 30_procesamiento/36_verificar_trayectorias.R`; commit rc 0
esperado: ARBOL 1 (la decisión)
obtenido: PRECOMMIT `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_generar_trayectorias.R 30_procesamiento/36_trayectorias_template.html 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md` → PASA
obtenido: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` → PASA
obtenido: STAGED = las 4 líneas `M` esperadas; commit `rc 0`, `[main e94d2a9] feat(trayectorias): las olas salen del directorio de SLEP y la vista nombra a los postergados (D37-5, D37-6)`, 4 archivos, 242 inserciones, 113 borrados → PASA
obtenido: ARBOL `1` → PASA
dato: fin 2026-12-16T16:56:58+00:00

- **Estado:** completada.
- **Commits:** `e94d2a9` feat(trayectorias): las olas salen del directorio de SLEP y la vista nombra a los postergados (D37-5, D37-6).
- **Cambios sustantivos:** los del parche `anexos/50_T1_parche.txt`, aplicado tal cual: `leer_olas_directorio()` lee el directorio de Servicios Locales por comuna con el año de `agno_mes_traspaso_educ` (D37-1) y deja fuera las 3 comunas con traspaso en 2035 (D37-5); la plantilla nombra aparte a los 7 presentes sin ola (D37-6); la batería espera 9/12/13, 2.534 y 420/481/408 y suma R8.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** los cuatro archivos de T1 (`--numstat`), `40_salidas/` ignorado y archivos `simce_s37b_` del temporal. ⊆ ALCANCE de T1. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0; VTRAY 36/36; MD5S igual a f0; MOTOR igual.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T2: decisión versionada, comentario del inciso (b) y documentación al día

dato: inicio 2026-12-16T16:56:58+00:00 (la marca de fin de T1)

**Paso 0** `bash -c 'git status --porcelain -- 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R README.md 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md | wc -l | tr -d " "'`
esperado: 1

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0 (T2)
obtenido: paso 0 `1` → PASA
dato: paso 1, `anexos/50_T2_parche.txt` leído completo con la herramienta de lectura, entre el paso 0 y el `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA

**Paso 3** `bash "${TMPDIR:-${TEMP:?}}/simce_s37b_base.sh"`; después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
esperado: BASE T2 `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0` / `2fd5ef8de28bf00151a107c08caf443e 65596e7843d6fc54dda0706426d1fb86 67fb6e6fe6d9fcec44bd258210d371dc 76965f2500d96ac62aaf087f223210e3 679b0d6e4805cf22bbe6db4e6cb283cb`
esperado: numstat `4 4 30_procesamiento/30_construir_auxiliares.R#1 1 50_documentacion/activa/backlog_acumulativo.md#10 6 50_documentacion/activa/manifiesto_insumos.md#3 3 50_documentacion/suite/documentar.R#4 2 README.md`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T2>`
esperado: rc 0
`<MD5S T2>`
esperado: igual a MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY T2>`
esperado: igual a TRAY T1 `e9233256baa6de8b0d0dab95d9ddaf3f`
`<VISTA T2>`
esperado: igual a VISTA T1 `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408`

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md>`; `git add -- <las seis rutas>`; `<STAGED>`; `git commit -m "docs(olas): decision D37 y textos al dia con el directorio de SLEP (D37-5)" -- <las seis rutas>`; `<ARBOL>`
esperado: PRECOMMIT `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R README.md`
esperado: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` (igual a `encargo_md5`) (T2)
esperado: STAGED, una por línea, `A 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`, `M 30_procesamiento/30_construir_auxiliares.R`, `M 50_documentacion/activa/backlog_acumulativo.md`, `M 50_documentacion/activa/manifiesto_insumos.md`, `M 50_documentacion/suite/documentar.R`, `M README.md`; commit rc 0
esperado: ARBOL 0
obtenido: BASE T2 `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0` / `2fd5ef8de28bf00151a107c08caf443e 65596e7843d6fc54dda0706426d1fb86 67fb6e6fe6d9fcec44bd258210d371dc 76965f2500d96ac62aaf087f223210e3 679b0d6e4805cf22bbe6db4e6cb283cb` → PASA
obtenido: numstat `4 4 30_procesamiento/30_construir_auxiliares.R#1 1 50_documentacion/activa/backlog_acumulativo.md#10 6 50_documentacion/activa/manifiesto_insumos.md#3 3 50_documentacion/suite/documentar.R#4 2 README.md` → PASA
obtenido: BUILD T2 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 10 segundos ===` → PASA
obtenido: MD5S T2 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY T2 `e9233256baa6de8b0d0dab95d9ddaf3f` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37b_tray_T2.html"`)
obtenido: VISTA T2 `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408` → PASA
obtenido: PRECOMMIT `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R README.md` → PASA
obtenido: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` → PASA
obtenido: STAGED = la línea `A` y las 5 líneas `M` esperadas; commit `rc 0`, `[main e7eb194] docs(olas): decision D37 y textos al dia con el directorio de SLEP (D37-5)`, 6 archivos, 63 inserciones, 16 borrados → PASA
obtenido: ARBOL `0` → PASA
dato: fin 2026-12-16T16:58:07+00:00

- **Estado:** completada.
- **Commits:** `e7eb194` docs(olas): decision D37 y textos al dia con el directorio de SLEP (D37-5).
- **Cambios sustantivos:** los del parche `anexos/50_T2_parche.txt`, aplicado tal cual (comentario del inciso (b) de 4.2 de `30_construir_auxiliares.R`, R-28; fila 36 del backlog con mayúscula, foco 3; manifiesto, `documentar.R` y `README.md` nombran el directorio como fuente de las olas, D37-5), y el alta de la decisión D37, que ya estaba en disco y no se editó.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** los cinco archivos de T2 (`--numstat`) y la decisión; `40_salidas/` ignorado y archivos `simce_s37b_` del temporal. ⊆ ALCANCE de T2. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0; MD5S igual a f0; TRAY y VISTA iguales a T1.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE R: auditoría y reparación

dato: inicio 2026-12-16T16:58:07+00:00 (la marca de fin de T2)

**Paso 1** inventario en `anexos/50_R_inventario.txt` (herramienta de escritura); `<MD5 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_R_inventario.txt>` y `bash -c 'wc -l < 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_R_inventario.txt | tr -d " "'` (dos llamadas; solo `dato:`)

**Paso 2** regresión (una llamada por comando, en este orden; T1 y T2 commiteadas: los esperados de T1)
`<BUILD r>`
esperado: rc 0
`<TAGREG r>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<VMOTOR r>`
esperado: igual a VMOTOR f0: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY r>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`
`<MD5S r>`
esperado: igual a MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY r>`
esperado: igual a TRAY T1 `e9233256baa6de8b0d0dab95d9ddaf3f`
`<MOTOR r>`
esperado: motor_igual: TRUE sleps=3057 slep_2027=9
`<OLAS r>`
esperado: igual a OLAS f0 `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)`
`<VISTA r>`
esperado: igual a VISTA T1 `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408`
`<TEXTOS r>`
esperado: js 1 nota 1
re-derivación: `<OLAS_CSV>`
esperado: igual al de FASE 0 `olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)`
re-derivación: `bash -c 'Rscript -e "cat(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))), sep = \"\n\")" | tr -d "\r" | cut -c1-12 | paste -sd " " -'`
esperado: f09b1d799354 d750db61bace (primera y última columna de MD5S f0)
re-derivación: `bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0 (los dos parches aplicados)

**Paso 3** invariantes (una llamada por comando)
🔒1: `<MD5S r>` y `<MOTOR r>` del paso 2
esperado: 🔒1 `<MD5S r>` igual a `<MD5S f0>` y `<MOTOR r>` `motor_igual: TRUE sleps=3057 slep_2027=9`
🔒2: `<ATRIB>`
esperado: 0 0
🔒3: `bash -c 'git -c core.quotePath=false diff --no-renames --name-status 1996d6e HEAD | tr "\t" " " | command grep -v " 50_documentacion/encargos/" | LC_ALL=C sort | paste -sd "#" -'`
esperado: A 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md#M 30_procesamiento/30_construir_auxiliares.R#M 30_procesamiento/36_funciones_trayectorias.R#M 30_procesamiento/36_generar_trayectorias.R#M 30_procesamiento/36_trayectorias_template.html#M 30_procesamiento/36_verificar_trayectorias.R#M 50_documentacion/activa/backlog_acumulativo.md#M 50_documentacion/activa/manifiesto_insumos.md#M 50_documentacion/suite/documentar.R#M README.md
🔒4: `bash -c 'git diff --name-only 1996d6e HEAD -- docs 20_insumos | wc -l | tr -d " "; git status --porcelain -- docs 20_insumos | wc -l | tr -d " "'`
esperado: 0 / 0

**Paso 4** alcance global: 🔒3 del paso 3; `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/" | wc -l | tr -d " "'`; `<MD5 50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md>`
esperado: 0 (sin residuo: T1 y T2 commiteadas)
esperado: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` (FASE R)

**Paso 6** control positivo (una llamada por comando)
`bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R 40_salidas/intermedios 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx plantar 2>&1 | tr -d "\r" | command grep -E "^(olas|referente): " | paste -sd "|" -'`
esperado: olas: unidades 9/13/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 378/523/408 sin_ola 7
`bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_vista.R 40_salidas/trayectorias_traspasos.html plantar 2>&1 | tr -d "\r" | command grep -E "^vista: "'`
esperado: vista: futuras 9/12/13 ref cat 1333 vig 1317 olas 420/481/408
`bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_motor_igual.R "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^motor_igual: "'`
esperado: motor_igual: FALSE sleps=3057 slep_2027=9

dato: inventario `anexos/50_R_inventario.txt`, md5 `6f2ec20c316b44fc81b71fd3371a5f74`, 27 líneas (no pasa de 30: copia abajo)
obtenido: BUILD r `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 10 segundos ===` → PASA
obtenido: TAGREG r `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
obtenido: VMOTOR r `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 96 segundos)` → PASA
obtenido: VTRAY r `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
obtenido: MD5S r `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY r `e9233256baa6de8b0d0dab95d9ddaf3f` → PASA
obtenido: MOTOR r `motor_igual: TRUE sleps=3057 slep_2027=9` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37b_motor_r.html"`)
obtenido: OLAS r `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)` → PASA
obtenido: VISTA r `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408` → PASA
obtenido: TEXTOS r `js 1 nota 1` → PASA
obtenido: OLAS_CSV (re-derivación) `olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)` → PASA
obtenido: md5 por `tools::md5sum` `f09b1d799354 d750db61bace` → PASA
obtenido: `--check --reverse` `rc 0` / `rc 0` → PASA
obtenido: 🔒1 MD5S r igual a MD5S f0 y MOTOR r `motor_igual: TRUE sleps=3057 slep_2027=9` → PASA
obtenido: 🔒2 `0 0` → PASA
obtenido: 🔒3 `A 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md#M 30_procesamiento/30_construir_auxiliares.R#M 30_procesamiento/36_funciones_trayectorias.R#M 30_procesamiento/36_generar_trayectorias.R#M 30_procesamiento/36_trayectorias_template.html#M 30_procesamiento/36_verificar_trayectorias.R#M 50_documentacion/activa/backlog_acumulativo.md#M 50_documentacion/activa/manifiesto_insumos.md#M 50_documentacion/suite/documentar.R#M README.md` → PASA
obtenido: 🔒4 `0` / `0` → PASA
obtenido: alcance global `0` → PASA
obtenido: md5 del encargo `e3ad01f137debeb75572f0f73eb658f9` → PASA
obtenido: control olas `olas: unidades 9/13/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 378/523/408 sin_ola 7` → PASA (dispara)
obtenido: control vista `vista: futuras 9/12/13 ref cat 1333 vig 1317 olas 420/481/408` → PASA (dispara)
obtenido: control motor `motor_igual: FALSE sleps=3057 slep_2027=9` → PASA (dispara)

Inventario (copia de `anexos/50_R_inventario.txt`):

```text
Inventario de afirmaciones auditables (FASE R, encargo 20261216_olas_directorio)
R-01 FASE 0: H1, arbol, H3, H2 y BASE f0 iguales a lo esperado (repo, HEAD 1996d6e, origin d61d3af, anexos y archivos base)
R-02 FASE 0: los dos parches pasan git apply --check sobre 1996d6e
R-03 FASE 0: linea base BUILD rc 0, TAGREG 9/9, VMOTOR 12/12, VTRAY 35/35
R-04 FASE 0: OLAS_CSV reproduce las cifras viejas (13/11/13, 2564, 491/417/408, sin ola 0)
R-05 FASE 0: OLAS f0 da las cifras nuevas (9/12/13, 2534, 420/481/408, sin ola 7, 3 comunas)
R-06 FASE 0: VISTA f0 13/11/13 vig 1316 y TEXTOS f0 js 0 nota 0; TRAY f0 e0681b9e...
R-07 FASE 0: commit docs(encargo) 0f733d4 con 9 rutas; ARBOL 1
R-08 T1: parche aplicado tal cual (BASE T1 y numstat iguales a los de la sesion redactora)
R-09 T1: el build imprime el mensaje del directorio (346 comunas; 3 postergadas, 2035)
R-10 T1: VISTA T1 9/12/13 vig 1316 olas 420/481/408; TEXTOS T1 js 1 nota 1
R-11 T1: VTRAY T1 36/36 con R8
R-12 T1: TRAY T1 e9233256... distinta de f0 e igual a la hipotesis
R-13 T1: commit e94d2a9 con los 4 archivos; ARBOL 1
R-14 T2: parche aplicado tal cual (BASE T2 y numstat iguales a los de la sesion redactora)
R-15 T2: BUILD rc 0; TRAY y VISTA iguales a T1 (T2 no cambia la vista)
R-16 T2: commit e7eb194 con 6 rutas (decision incluida); ARBOL 0
R-17 Cifra: las olas del referente suman 1309 y vig es 1316 (7 sin ola, 17 cerrados)
R-18 Cifra: los intermedios no cambian en ninguna fase (MD5S iguales a f0)
R-19 Invariante 1: motor e intermedios sin cambio (MD5S r, MOTOR r)
R-20 Invariante 2: sin atribucion a la herramienta en 1996d6e..HEAD
R-21 Invariante 3: solo cambian los archivos de T1 y T2, la decision y el expediente
R-22 Invariante 4: docs/ y 20_insumos/ intactos
R-23 Alcance global: arbol limpio fuera del log y anexos; md5 del encargo sin cambio
R-24 Re-derivacion: las cifras viejas siguen saliendo del catalogo viejo (OLAS_CSV)
R-25 Re-derivacion: md5 de simce_rbd y sleps_chile por tools::md5sum
R-26 Re-derivacion: el arbol contiene ambos parches enteros (--check --reverse)
```

Tabla de auditoría (paso 10):

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01..R-07 | línea base de FASE 0 | regresión del paso 2 (`<BUILD r>`, `<TAGREG r>`, `<VMOTOR r>`) | rc 0; 9/9; 12/12 | rc 0; 9/9; 12/12 | sin hallazgo | ninguna | ninguno | PASA |
| R-08, R-14, R-26 | parches aplicados tal cual | `git apply --check --reverse` de los dos parches | rc 0 / rc 0 | rc 0 / rc 0 | sin hallazgo | ninguna | ninguno | PASA |
| R-09..R-12 | vista nueva | `<VISTA r>`, `<TEXTOS r>`, `<VTRAY r>`, `<TRAY r>` | iguales a T1 | iguales a T1 | sin hallazgo | ninguna | ninguno | PASA |
| R-05, R-17 | cifras nuevas de olas y referente | `<OLAS r>` | igual a OLAS f0 | igual | sin hallazgo | ninguna | ninguno | PASA |
| R-04, R-24 | el cambio está en la fuente, no en los intermedios | `<OLAS_CSV>` | igual a FASE 0 | igual | sin hallazgo | ninguna | ninguno | PASA |
| R-18, R-19, R-25 | intermedios y motor intactos (🔒1) | `<MD5S r>`, `<MOTOR r>`, `tools::md5sum` | iguales a f0 | iguales | sin hallazgo | ninguna | ninguno | PASA |
| R-20 | 🔒2 | `<ATRIB>` | 0 0 | 0 0 | sin hallazgo | ninguna | ninguno | PASA |
| R-21, R-23 | 🔒3 y alcance global | 🔒3; status filtrado; md5 del encargo | lista completa; 0; e3ad01f1... | iguales | sin hallazgo | ninguna | ninguno | PASA |
| R-22 | 🔒4 | 🔒4 | 0 / 0 | 0 / 0 | sin hallazgo | ninguna | ninguno | PASA |
| A-1 | lecturas previas al testigo según §0.3 | `"${TMPDIR:-${TEMP:?}}/simce_s37b_lecturas.txt"` (FASE 0) | lecturas de una llamada cada una | `ls` y lectura del encargo agrupados (EP-01) | ADVIERTE | registrada | ninguno | sin efecto sobre la meta |
| A-2 | llamada de rutas en otra respuesta | registro de FASE 0 | respuesta siguiente al testigo | misma tanda (EP-02) | ADVIERTE | registrada | ninguno | sin efecto sobre la meta |
| A-3 | `dato: inicio` de T1, T2 y FASE R con su propia llamada a `date` | registro de las secciones | una llamada por sección | marca de fin de la sección anterior reutilizada (EP-03) | ADVIERTE | registrada | ninguno | sin efecto sobre la meta (duración activa contigua) |

Veredicto global: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 3; reparados 0). Control positivo: los tres casos plantados disparan (olas `9/13/13` y `378/523/408`; vista `vig 1317`; motor `motor_igual: FALSE`).
dato: fin 2026-12-16T17:02:33+00:00

- **Estado:** completada.
- **Commits:** ninguno.
- **Cambios sustantivos:** ninguno; auditoría sin reparación (0 ciclos por contrato).
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** el log y `anexos/50_R_inventario.txt`; `40_salidas/` ignorado; archivos `simce_s37b_` del temporal. ⊆ ALCANCE de FASE R. md5 del encargo igual a la ficha.
- **Regresión:** completa en el paso 2, todo PASA.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:**
  - EP-03 las secciones de T1, T2 y FASE R abren con la marca de fin de la sección anterior, sin su propia llamada a `date`; costo ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

## Cierre

**Paso 1** `<ARBOL>`
esperado: 0
obtenido: 0 → PASA
dato: `hash_final` `git rev-parse --short HEAD` → `e7eb194`; `fin` `bash -c 'TZ=America/Santiago date -Iseconds'` → `2026-12-16T17:03:14+00:00` (escrito después: FASE L)

1. **Resumen de la sesión:** entró el encargo `olas_directorio` (la vista de trayectorias toma sus olas 2027 a 2029 del directorio de SLEP por comuna del 2026-11-26 y nombra aparte a los postergados sin fecha). Cuatro secciones de fase (FASE 0, T1, T2, FASE R) más FASE L. T1 completada (`e94d2a9`): parche aplicado tal cual; la vista pasa a 9/12/13 unidades, 2.534 establecimientos y olas del referente 420/481/408, con 7 presentes en comunas postergadas y la batería en 36/36. T2 completada (`e7eb194`): decisión D37 versionada, comentario del inciso (b), backlog, manifiesto, `documentar.R` y `README.md` al día. FASE R: `APROBADO CON ADVERTENCIAS`. (escrito después: FASE L)
2. **Inventario de commits** (`git log 0f733d4..HEAD --oneline`, más el punto de retorno) (escrito después: FASE L):
   - `0f733d4` docs(encargo): olas_directorio (FASE 0, hash_inicial)
   - `e94d2a9` feat(trayectorias): las olas salen del directorio de SLEP y la vista nombra a los postergados (D37-5, D37-6) (T1)
   - `e7eb194` docs(olas): decision D37 y textos al dia con el directorio de SLEP (D37-5) (T2)
   - ningún `fix(auditoria)`; el commit `docs(log)` de este log se anota en el reporte.
3. **Auditoría (FASE R):** tabla en la sección de FASE R (paso 10), referenciada y no copiada; veredicto `APROBADO CON ADVERTENCIAS`; BLOQUEA 0, REPARA 0, ADVIERTE 3 (A-1, A-2, A-3); reparados 0; abiertos 0; los controles positivos de OLAS, VISTA y MOTOR dispararon.
4. Verificación de invariantes (FASE R):
   - 🔒1 el motor y los intermedios no cambian: PASA (MD5S r `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` igual a MD5S f0; MOTOR r `motor_igual: TRUE sleps=3057 slep_2027=9`)
   - 🔒2 sin atribución: PASA (`0 0`)
   - 🔒3 solo cambian los archivos de T1 y T2, el expediente, la evaluación de `<EXP1>` y el índice: PASA (las 10 rutas completas de §3)
   - 🔒4 `docs/` y `20_insumos/` intactos: PASA (`0` y `0`)
5. **Decisiones del usuario:** D37-1 (año de `agno_mes_traspaso_educ`), D37-5 (olas desde el directorio; postergadas sin fecha fuera de las olas y en el referente; `dim_slep_comunas.csv` versionado y sin uso), D37-6 (`vig` en 1.316; rótulo, tooltip y nota nombran aparte a los 7 postergados), R-28 (comentario del inciso (b)) y el foco 3 (fila 36 del backlog con mayúscula), aplicadas por los parches de T1 y T2. Ningún gate nuevo durante la sesión.
6. **Cifras críticas:** MD5S `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` en pre, FASE 0, T1, T2 y FASE R. MOTOR `motor_igual: TRUE sleps=3057 slep_2027=9` en FASE 0, T1 y FASE R. OLAS antes y después `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)` (la fuente no cambia; OLAS_CSV sigue dando 13/11/13 y 491/417/408). VISTA antes `vista: futuras 13/11/13 ref cat 1333 vig 1316 olas 491/417/408`, después `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408`. TEXTOS antes `js 0 nota 0`, después `js 1 nota 1`. TRAY antes `e0681b9e486428a6ab3cc38e2c531cfc`, después `e9233256baa6de8b0d0dab95d9ddaf3f`.
7. **Dudas y pendientes:** ninguna duda abierta; ningún BLOQUEA ni REPARA abierto.
8. **Registro de errores** (escrito después: FASE L; EP-04 y EP-05 se registran solo aquí):

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | FASE 0 | §0.3 «sin agrupar `ls` con la lectura del encargo (EP-01 de `<EXP1>`)» | la primera llamada de la sesión agrupó `ls` del expediente y `cat` del encargo | leer el encargo con la herramienta de lectura, sin `ls` | ninguno | no_aplica | otro | primera llamada de la sesión | leer el encargo con la herramienta de lectura antes de cualquier llamada a la shell |
| EP-02 | ejecucion | orden_de_pasos | FASE 0 | §0.3 «la siguiente, en otra respuesta, imprime a la terminal» | la llamada de las rutas corrió en la misma tanda que el testigo | las rutas en la respuesta siguiente al testigo | ninguno | no_aplica | otro | testigo y rutas seguidos | correr el testigo solo y las rutas en la respuesta siguiente |
| EP-03 | ejecucion | comando_fuera_de_forma | FASE T1 | §5 Forma común «abre con `dato: inicio <marca>` (la salida de `bash -c 'TZ=America/Santiago date -Iseconds'`, sola)» | T1, T2 y FASE R abrieron con la marca de fin de la sección anterior, sin su propia llamada a `date` | una llamada a `date` por apertura | ninguno | no_aplica | otro | cierre y apertura de sección en una edición | medir `date` para la apertura aunque coincida con el cierre anterior |
| EP-04 | ejecucion | medicion_en_tanda | FASE L | §0 ENTORNO «una llamada por medición» | `git log 0f733d4..HEAD --oneline` y el `date` de `fin` en la misma tanda | una medición por tanda | ninguno | no_aplica | otro | dos lecturas cortas de cierre seguidas | una medición por respuesta de la herramienta |
| EP-05 | ejecucion | orden_de_pasos | FASE L | §7 paso 7 (forma del log, después del paso 6) | el conteo de `^esperado:` y `^obtenido:` del log corrió antes del paso 1 de FASE L, para planear la paridad | el conteo solo en el paso 7 | llamadas_extra 1 | no_aplica | otro | revisión de paridad antes de escribir `## Cierre` | no anticipar mediciones de FASE L |
| EP-06 | ejecucion | ficha_invalida | FASE L | §7 paso 5 (validar la ficha, esperado `rc 0`) | la ficha no validó al primer intento: `tiempos.duracion_activa_min` 13 con aperturas de sección que el validador no lee (EP-03) | `duracion_activa_min: "no_medible"` o aperturas con la marca sola | llamadas_extra 1 | no_aplica | otro | `dato: inicio` con texto después de la marca | escribir `dato: inicio <marca>` sin nada más en la línea |

9. **Notas para el revisor:** (a) falta la revisión visual de `40_salidas/trayectorias_traspasos.html` (rótulo del referente con «1.309 se traspasan entre 2027 y 2029 · 7 en comunas con traspaso postergado» a 1280 px y a 375 px; tooltip; nota del referente; cohorte 2027 con 9 unidades) y de `40_salidas/motor_comparacion.html` (un SLEP de 2027 en el filtro): esta sesión midió el DATA, las cadenas y la batería con Chrome (R6, R7), no la mirada. (b) Los dos parches se aplicaron tal cual; sus md5 y `--numstat` coinciden con los de la sesión redactora. (c) `dim_slep_comunas.csv` sigue versionado y sin uso (D37-5). (escrito después: FASE L)
10. **Estado de cierre:** commiteados en local `0f733d4`, `e94d2a9` y `e7eb194`, más `docs(log)` (su hash va en el reporte). No se publica: sin push y sin copia a `docs/`. Queda al titular la revisión visual, la copia a `docs/` y el push.
11. **Calidad del encargo:** ninguna fila de origen `encargo` en el registro.
12. **Fricciones de entorno:** ninguna fila de origen `entorno` en el registro (el offset `+00:00` de `date` es la fricción conocida del encargo, registrada como `dato:`).
13. **Intervenciones y tiempos:** ninguna denegación ni mensaje del titular durante la ejecución (los diálogos aprobados no son observables; hubo avisos automáticos del entorno pidiendo estado, que no son del titular); `espera_humana_min` `no_medible`. Inicio `2026-12-16T16:49:26+00:00`, fin `2026-12-16T17:03:14+00:00`, duración 14 min; estimación sin base. Suma de las secciones: FASE 0 5 min 10 s, T1 2 min 22 s, T2 1 min 9 s, FASE R 4 min 26 s; total 13 min 7 s (duración activa 13 min; sin fila `entorno` de tipo `pausa`). Compactaciones de contexto: 0. Sondeo del protocolo: ninguna regla costó más de una llamada extra sin evitar un riesgo (H1 y H3 ya iban en un `.sh` cada uno, DP-01 de `<EXP1>`); la tanda aparte del pre-registro no costó llamadas extra porque cada `obtenido:` compartió edición con el `esperado:` siguiente. (escrito después: FASE L)

**FASE L, paso 5** `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md; echo "rc $?"'`
esperado: rc 0
obtenido: `invalida 50_documentacion/encargos/202612/20261216_olas_directorio: tiempos.duracion_activa_min` / `  - tiempos.duracion_activa_min: sin fases medibles debe ser no_medible` / `rc 1` → FALLA (EP-06)
dato: causa: las líneas `dato: inicio` de T1, T2 y FASE R llevan un paréntesis tras la marca (EP-03), y el validador no las lee como marca; la ficha y el campo «Ejecución» del J pasan a `no_medible` en la duración activa y el desvío sigue `no_medible`. El punto 13 de arriba dice «duración activa 13 min»: esa cifra es la suma de las marcas, y la ficha lleva `no_medible` porque el validador no la puede derivar. (escrito después: FASE L)
esperado: rc 0 (reintento, el único que admite §7 paso 5)
obtenido: `valida 50_documentacion/encargos/202612/20261216_olas_directorio` / `rc 0` → PASA (reintento)

**FASE L, paso 6** `<PRIVACIDAD>`
esperado: rc 1 y rc 1
obtenido: `rc 1` / `rc 1` → PASA (sin rutas personales, raya larga ni RUT en el log ni en los anexos `.txt`)
dato: lectura del log y de `anexos/50_R_inventario.txt`: sin filas de datos, RBD ni nombres de personas o establecimientos; solo nombres y códigos de SLEP y de comuna (escrito después: FASE L)

**FASE L, paso 7** (exento de pre-registro; medido después de anexar el `obtenido:` del paso 6 y antes de este bloque)
dato: permisos `-rw-r--r--`; `wc -l` 496; `head -1` `---`; termina en salto de línea `1`; `^### FASE` 4 (FASE 0, T1, T2, FASE R); `^esperado:` 73 más `^- faltante: esperado de` 0, igual a `^obtenido:` 73; `^## J` 1. Sin faltantes.
dato: `medir.R --revisar` → `esperado: 73 | medidos: 0 | sin_medir: 73 | escrito_despues: 13 | obtenido: 73`, `rc 1` (los 73 `sin_medir` son la excepción declarada en §0 PRE-REGISTRO: el encargo no usa `medir.R` para medir)

**FASE L, paso 8** `git add --` del log y de `anexos/50_R_inventario.txt`; `98_indexar_encargos.R --repo=. --escribir`; `git add --` del índice si cambió; `<STAGED>`; `git commit -m "docs(log): olas_directorio" -- <lista>` (una llamada por comando); sus mediciones van solo al reporte.
